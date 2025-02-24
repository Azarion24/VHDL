library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity uM is
    Port ( Z : in STD_LOGIC;
           CLK : in STD_LOGIC;
           RESET : in STD_LOGIC;
           GPIO : out STD_LOGIC_VECTOR (7 downto 0));
end uM;

architecture Behavioral of uM is
    
    type state_t is (S_FETCH,S_EX);
    signal IR: std_logic_vector(15 downto 0);
    signal state: state_t := S_FETCH;
    signal PC: std_logic_vector(7 downto 0) := x"00";
    
    signal IOADR: std_logic_vector(7 downto 0) := x"00";
    signal IOOUT: std_logic_vector(7 downto 0) := x"00";
    signal IOIN: std_logic_vector(7 downto 0) := x"00";
    signal IOWR: std_logic := '0';
    signal IORD: std_logic := '0';
    
    --Stos do obsługi podprogramów
    type stack_t is array (0 to 15) of std_logic_vector(7 downto 0);
    signal STACK: stack_t := (others => x"00");
    signal SPTR: integer range 0 to 15 := 0;
    
    --Obsluga przerwan
    signal INT: std_logic;
    signal SREGM: std_logic_vector(7 downto 0); 
    
    --Aliasy 
    alias OPCODE: std_logic_vector(7 downto 0) is IR(15 downto 8);
    alias ARG: std_logic_vector(7 downto 0) is IR(7 downto 0);
    
    --Typ I
    alias IOPCODE:std_logic_vector(4 downto 0) is IR(15 downto 11);
    alias ID:std_logic_vector(2 downto 0) is IR(10 downto 8);
    alias IK:std_logic_vector(7 downto 0) is IR(7 downto 0);
    
    --Typ R
    alias ROPCODE:std_logic_vector(9 downto 0) is IR(15 downto 6);
    alias RD:std_logic_vector(2 downto 0) is IR(5 downto 3);
    alias RS:std_logic_vector(2 downto 0) is IR(2 downto 0);
    
    --Rozkazy
--------------------Lab 7--------------------      
--    constant C_NOP: std_logic_vector(7 downto 0) := "10000000"; 
--    constant C_OUTP: std_logic_vector(7 downto 0) := "11000001"; 
--    constant C_B: std_logic_vector(7 downto 0) := "10101010"; 
--    constant C_BZ: std_logic_vector(7 downto 0) := "11100000"; 
    
--------------------Lab 8--------------------    
    constant MC_MOV: std_logic_vector(15 downto 0) := "1100000000------";
    constant C_MOV: std_logic_vector(9 downto 0) := "1100000000"; 
    constant MC_LDI: std_logic_vector(15 downto 0) := "10000-----------";
    constant C_LDI: std_logic_vector(4 downto 0) := "10000";
    constant MC_LD: std_logic_vector(15 downto 0) := "1100000001------";
    constant C_LD: std_logic_vector(9 downto 0) := "1100000001"; 
    constant MC_LDS: std_logic_vector(15 downto 0) := "10001-----------";
    constant C_LDS: std_logic_vector(4 downto 0) := "10001";
    constant MC_ST: std_logic_vector(15 downto 0) := "1100000010------";
    constant C_ST: std_logic_vector(9 downto 0) := "1100000010";
    constant MC_STS: std_logic_vector(15 downto 0) := "10010-----------";
    constant C_STS: std_logic_vector(4 downto 0) := "10010";
    
--------------------Lab 9-------------------- 
    constant MC_BSET: std_logic_vector(15 downto 0) := "11110111--------";
    constant C_BSET: std_logic_vector(7 downto 0) := "11110111"; 
    constant MC_BCLR: std_logic_vector(15 downto 0) := "11100111--------";
    constant C_BCLR: std_logic_vector(7 downto 0) := "11100111";  
    constant MC_ADC: std_logic_vector(15 downto 0) := "1001100010------";
    constant C_ADC: std_logic_vector(9 downto 0) := "1001100010"; 
    constant MC_ADCI: std_logic_vector(15 downto 0) := "11101-----------";
    constant C_ADCI: std_logic_vector(4 downto 0) := "11101"; 
    constant MC_SBC: std_logic_vector(15 downto 0) := "0001000100------";
    constant C_SBC: std_logic_vector(9 downto 0) := "0001000100"; 
    constant MC_SBCI: std_logic_vector(15 downto 0) := "11000-----------";
    constant C_SBCI: std_logic_vector(4 downto 0) := "11000"; 
    constant MC_MUL: std_logic_vector(15 downto 0) := "0001000110------";
    constant C_MUL: std_logic_vector(9 downto 0) := "0001000110";
    constant MC_MULS: std_logic_vector(15 downto 0) := "0001000111------";
    constant C_MULS: std_logic_vector(9 downto 0) := "0001000111";
    constant MC_AND: std_logic_vector(15 downto 0) := "0001001000------";
    constant C_AND: std_logic_vector(9 downto 0) := "0001001000";
    constant MC_ANDI: std_logic_vector(15 downto 0) := "10101-----------";
    constant C_ANDI: std_logic_vector(4 downto 0) := "10101";
    constant MC_OR: std_logic_vector(15 downto 0) := "0001001010------";
    constant C_OR: std_logic_vector(9 downto 0) := "0001001010";
    constant MC_ORI: std_logic_vector(15 downto 0) := "10111-----------";
    constant C_ORI: std_logic_vector(4 downto 0) := "10111";
    constant MC_XOR: std_logic_vector(15 downto 0) := "0001001100------";
    constant C_XOR: std_logic_vector(9 downto 0) := "0001001100"; 
    constant MC_XORI: std_logic_vector(15 downto 0) := "01001-----------";
    constant C_XORI: std_logic_vector(4 downto 0) := "01001";
    
--------------------Lab 10--------------------     
    constant MC_CP: std_logic_vector(15 downto 0) := "0101010101------";
    constant C_CP: std_logic_vector(9 downto 0) := "0101010101";
    constant MC_CPI: std_logic_vector(15 downto 0) := "01011-----------";
    constant C_CPI: std_logic_vector(4 downto 0) := "01011";
    constant MC_BRBS: std_logic_vector(15 downto 0) := "01010-----------";
    constant C_BRBS: std_logic_vector(4 downto 0) := "01010";
    constant MC_BRBC: std_logic_vector(15 downto 0) := "11010-----------";
    constant C_BRBC: std_logic_vector(4 downto 0) := "11010";
    
--------------------Lab 11--------------------
    constant MC_OUTP: std_logic_vector(15 downto 0) := "11001-----------";
    constant C_OUTP: std_logic_vector(4 downto 0) := "11001";    
    constant MC_INP: std_logic_vector(15 downto 0) := "11110-----------";
    constant C_INP: std_logic_vector(4 downto 0) := "11110";
    
    --ROM
    type rom_t is array (0 to 31) of std_logic_vector(15 downto 0); --32 komorki po 16b
    
    --RAM 
    type ram_array is array (0 to 31) of std_logic_vector(7 downto 0); --32 komorki po 8b
    signal RAM: ram_array := (others => x"00");
    
    --Rejestr ogolnego przeznaczenia 
    type reg_array is array (0 to 7) of std_logic_vector(7 downto 0); --8 komorek po 8b
    signal R: reg_array := (others => x"00"); 
    
    --Rejestr statusowy
    signal SREG: std_logic_vector(7 downto 0) := x"00"; --1 komorka po 8b
    alias SREG_C: std_logic is SREG(0); --Flaga C (Przeniesienie)
    alias SREG_Z: std_logic is SREG(1); --Flaga Z (Zero)
    
    constant ROM: rom_t := (
        C_LDI & "000" & x"02", -- Załaduj 2 do R0
        C_LDI & "001" & x"05", -- Załaduj 5 do R1
        C_OUTP & "000" & x"55", -- Wyślij R0 pod adres 55
        C_INP & "010" & x"55", -- Odczytaj z adresu 55 do R2
--        C_CALL & x"08", -- Wywołaj podprogram pod adresem 8
--        C_RET & x"00", -- Powrót z podprogramu
--        C_RCALL & x"02", -- Relatywne wywołanie podprogramu
--        C_RETI & x"00", -- Powrót z przerwania
    others => x"0000");
    

begin
    process(RESET, CLK)
    
    variable src1, src2: signed(7 downto 0);
    variable res: signed(8 downto 0);
    variable src1u, src2u: unsigned(7 downto 0);
    variable resu: unsigned(15 downto 0);
    variable res_s: signed(15 downto 0);
    
        begin
            if RESET = '1' then
            state <= S_FETCH;
            GPIO <= x"00";
        elsif rising_edge(CLK) then
            case state is          
                when S_FETCH =>
                    IR <= ROM(to_integer(unsigned(PC)));
                    state <= S_EX;
                when S_EX =>
                
--------------------Lab 7--------------------                
--                    if OPCODE = C_NOP then
--                        PC <= std_logic_vector(unsigned(PC) + 1 );
--                        state <= S_FETCH; 
--                    elsif OPCODE = C_OUTP then
--                        GPIO <= ARG;
--                        PC <= std_logic_vector(unsigned(PC) + 1);
--                        state <= S_FETCH;  
--                    elsif OPCODE = C_B then
--                        PC <= ARG;
--                        state <= S_FETCH; 
--                    elsif OPCODE = C_BZ then
--                        if Z = '1' then
--                            PC <= ARG;
--                            state <= S_FETCH;
--                        else     
--                            PC <= std_logic_vector(unsigned(PC) + 1);
--                            state <= S_FETCH;
--                        end if;
                        
--------------------Lab 8--------------------
                    if std_match(IR, MC_MOV) then
                        R(to_integer(unsigned(RD))) <= R(to_integer(unsigned(RS)));
                        PC <= std_logic_vector(unsigned(PC) +1);
                        state <= S_FETCH;
                        
                    elsif std_match(IR, MC_LDI) then
                        R(to_integer(unsigned(ID))) <= IK;
                        PC <= std_logic_vector(unsigned(PC) +1);
                        state <= S_FETCH;
                        
                    elsif std_match(IR, MC_LD) then
                        R(to_integer(unsigned(RD))) <= RAM(to_integer(unsigned(RS)));
                        PC <= std_logic_vector(unsigned(PC) +1);
                        state <= S_FETCH;
                        
                    elsif std_match(IR, MC_LDS) then
                        R(to_integer(unsigned(ID))) <= RAM(to_integer(unsigned(IK)));
                        PC <= std_logic_vector(unsigned(PC) +1);
                        state <= S_FETCH;
                        
                    elsif std_match(IR, MC_ST) then
                        RAM(to_integer(unsigned(RD))) <= R(to_integer(unsigned(RS)));
                        PC <= std_logic_vector(unsigned(PC) +1);
                        state <= S_FETCH;
                        
                    --Dlaczego kod się zatrzymywał pomimo nie krozystania z tej funckji  
                    elsif std_match(IR, MC_STS) then
                        RAM(to_integer(unsigned(IK))) <= R(to_integer(unsigned(ID)));
                        PC <= std_logic_vector(unsigned(PC) +1);
                        state <= S_FETCH;
                          
--------------------Lab 9-------------------- 
                    elsif std_match(IR, MC_BSET) then
                        SREG <= SREG or IK;
                        PC <= std_logic_vector(unsigned(PC) +1);
                        state <= S_FETCH;   
                        
                    elsif std_match(IR, MC_BCLR) then
                        SREG <= SREG and not IK;
                        PC <= std_logic_vector(unsigned(PC) +1);
                        state <= S_FETCH;     
                        
                    elsif std_match(IR,MC_ADC)  then
                        src1 := signed(R(to_integer(unsigned(RD))));
                        src2 := signed(R(to_integer(unsigned(RS))));
                        res := "00000000" & SREG_C;
                        res := res + ('0' & src1) + ('0' & src2);
                        SREG_C <= res(8); -- Flaga Carry
                        if res(7 downto 0) = x"00" then
                            SREG_Z <= '1';
                        else
                            SREG_Z <= '0';
                        end if;
                        R(to_integer(unsigned(RD))) <= std_logic_vector(res(7 downto 0));
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH; 
                          
                    elsif std_match(IR,MC_ADCI)  then
                        src1 := signed(R(to_integer(unsigned(ID))));
                        res := "00000000" & SREG_C;
                        res := res + ('0' & src1) + ('0' & signed(IK));
                        SREG_C <= res(8);
                        if res(7 downto 0) = "00000000" then
                             SREG_Z <= '1';
                        else
                             SREG_Z <= '0';
                        end if;
                        R(to_integer(unsigned(ID))) <= std_logic_vector(res(7 downto 0));
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH; 
                        
                    elsif std_match(IR, MC_SBC) then 
                        src1 := signed(R(to_integer(unsigned(RD))));
                        src2 := signed(R(to_integer(unsigned(RS))));
                        res := "00000000" & SREG_C;
                        res := res + ('0' & src1) - ('0' & src2);
                        SREG_C <= res(8);
                        if res(7 downto 0) = "00000000" then
                             SREG_Z <= '1';
                        else
                             SREG_Z <= '0';
                        end if;
                        R(to_integer(unsigned(RD))) <= std_logic_vector(res(7 downto 0));
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH; 
                        
                    elsif std_match(IR, MC_SBCI) then
                        src1 := signed(R(to_integer(unsigned(ID))));
                        res := "00000000" & SREG_C;
                        res := ('0' & src1) - ('0' & signed(IK)) - res; --Tutaj bit najbardziej znaczacy powinien byc powielony
                        SREG_C <= res(8);
                        if res(7 downto 0) = "00000000" then
                              SREG_Z <= '1';
                        else
                              SREG_Z <= '0';
                        end if;
                        R(to_integer(unsigned(ID))) <= std_logic_vector(res(7 downto 0));
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH;     
                           
                    elsif std_match(IR, MC_MUL) then
                        src1u := unsigned(R(to_integer(unsigned(RD))));
                        src2u := unsigned(R(to_integer(unsigned(RS))));
                        resu := x"0000";
                        resu := src1u * src2u;
                        R(to_integer(unsigned(RD))) <= std_logic_vector(resu(7 downto 0)); 
                        R(to_integer(unsigned(unsigned(RD) + 1))) <= std_logic_vector(resu(15 downto 8)); 
                        if resu(15 downto 0) = x"0000" then
                              SREG_Z <= '1';
                        else
                              SREG_Z <= '0';
                        end if;
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH; 
                        
                    elsif std_match(IR, MC_MULS) then
                        src1 := signed(R(to_integer(unsigned(RD))));
                        src2 := signed(R(to_integer(unsigned(RS))));
                        res_s := x"0000";
                        res_s := src1 * src2;
                        R(to_integer(unsigned(RD))) <= std_logic_vector(res_s(7 downto 0));
                        R(to_integer(unsigned(unsigned(RD) + 1))) <= std_logic_vector(res_s(15 downto 8));
                        if res_s(15 downto 0) = x"0000" then
                            SREG_Z <= '1';
                        else
                            SREG_Z <= '0';
                        end if;
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH;       
                        
                    elsif std_match(IR, MC_AND) then 
                        R(to_integer(unsigned(RD))) <= R(to_integer(unsigned(RD))) and R(to_integer(unsigned(RS)));   
                        if R(to_integer(unsigned(RD))) = "00000000" then 
                            SREG_Z <= '1';
                        else
                            SREG_Z <= '0';
                        end if; 
                        PC <= std_logic_vector(unsigned(PC)+1);
                        state <= S_FETCH;           
                                            
                    elsif std_match(IR, MC_ANDI) then
                        R(to_integer(unsigned(ID))) <= R(to_integer(unsigned(ID))) and IK;
                        If R(to_integer(unsigned(ID))) = "00000000" then  
                            SREG_Z <= '1';
                        else
                            SREG_Z <= '0';
                        end if; 
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH;    
                        
                    elsif std_match(IR, MC_OR) then
                        R(to_integer(unsigned(RD))) <= R(to_integer(unsigned(RD))) or R(to_integer(unsigned(RS)));
                        If R(to_integer(unsigned(RD))) = "00000000" then 
                            SREG_Z <= '1';
                        else
                            SREG_Z <= '0';
                        end if; 
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH;
                        
                    elsif std_match(IR, MC_ORI) then
                        R(to_integer(unsigned(ID))) <= R(to_integer(unsigned(ID))) or IK;
                        If R(to_integer(unsigned(ID))) = "00000000" then 
                            SREG_Z <= '1';
                        else
                            SREG_Z <= '0';
                        end if; 
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH;  
                        
                    elsif std_match(IR, MC_XOR) then
                        R(to_integer(unsigned(RD))) <= R(to_integer(unsigned(RD))) xor R(to_integer(unsigned(RS)));
                        If R(to_integer(unsigned(RD))) = "00000000" then 
                            SREG_Z <= '1';
                        else
                            SREG_Z <= '0';
                        end if; 
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH;                            
               
                    elsif std_match(IR, MC_XORI) then
                        R(to_integer(unsigned(ID))) <= R(to_integer(unsigned(ID))) xor IK;
                        If R(to_integer(unsigned(ID))) = "00000000" then 
                            SREG_Z <= '1';
                        else
                            SREG_Z <= '0';
                        end if; 
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH;  
                                                        
--------------------Lab 10--------------------     
                    elsif std_match(IR, MC_CP) then
                        src1 := signed(R(to_integer(unsigned(RD))));
                        src2 := signed(R(to_integer(unsigned(RS))));
                        if src1 - src2 = 0 then
                            SREG_Z <= '1';
                        else
                            SREG_Z <= '0';
                        end if;
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH;     
                            
                    elsif std_match(IR, MC_CPI) then
                        src1 := signed(R(to_integer(unsigned(ID))));
                        src2 := signed(IK);
                        if src1 - src2 = 0 then
                            SREG_Z <= '1';
                        else
                            SREG_Z <= '0';
                        end if;
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH;
                          
                    elsif std_match(IR, MC_BRBS) then 
                        if SREG(to_integer(unsigned(ID))) = '1' then
                            PC <= std_logic_vector(signed(PC) + signed(IK));
                        else
                            PC <= std_logic_vector(unsigned(PC) + 1);
                        end if;
                        state <= S_FETCH;    
                        
                    elsif std_match(IR, MC_BRBC) then 
                        if SREG(to_integer(unsigned(ID))) = '0' then
                            PC <= std_logic_vector(signed(PC) + signed(IK));
                        else
                            PC <= std_logic_vector(unsigned(PC) + 1);                  
                        end if;
                        state <= S_FETCH;  

--------------------Lab 11--------------------                            
                    elsif std_match(IR, MC_OUTP) then 
                        IOADR <= IK;
                        IOOUT <= R(to_integer(unsigned(ID)));
                        IOWR <= '1';
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH;        
                        
                    elsif std_match(IR, MC_INP) then
                        IOADR <= IK;
                        IORD <= '1';
                        R(to_integer(unsigned(ID))) <= IOIN;
                        PC <= std_logic_vector(unsigned(PC) + 1);
                        state <= S_FETCH;
                        
--                    elsif std_match(IR, MC_CALL) then
--                        STACK(SPTR) <= std_logic_vector(unsigned(PC) + 1);
--                        SPTR <= SPTR + 1;
--                        PC <= ARG;
--                        state <= S_FETCH;
                    
--                    elsif std_match(IR, MC_RCALL) then
--                        STACK(SPTR) <= std_logic_vector(unsigned(PC) + 1);
--                        SPTR <= SPTR + 1;
--                        PC <= std_logic_vector(signed(PC) + signed(ARG));
--                        state <= S_FETCH;
                    
--                    elsif std_match(IR, MC_RET) then
--                        SPTR <= SPTR - 1;
--                        PC <= STACK(SPTR);
--                        state <= S_FETCH;
                    
--                    elsif std_match(IR, MC_RETI) then
--                        SPTR <= SPTR - 1;
--                        PC <= STACK(SPTR);
--                        SREG <= SREGM;
--                        state <= S_FETCH;                 
                                        
                    end if;            
            end case;                  
        end if;                 
    end process;
end Behavioral;
