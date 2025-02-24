library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity twoprocess_1010_detector is
    Port ( I : in STD_LOGIC;
           RESET : in STD_LOGIC;
           CLK : in STD_LOGIC;
           O : out STD_LOGIC);
end twoprocess_1010_detector;

architecture Behavioral of twoprocess_1010_detector is

--typ wyliczeniowy dla dwoch procesow
type state_t is (S0, S1, S2, S3, S4);
signal state, nstate: state_t; 

begin

process(RESET, CLK)
begin 
    if RESET = '1' then 
        state <= S0;
    elsif rising_edge(CLK) then 
        state <= nstate; 
    end if;
end process;

process(I, state)
begin
    case state is 
        when S0 => 
            if I = '0' then 
                nstate <= S0;
            else 
                nstate <= S1;
            end if;
            O <= '0';
        when S1 => 
            if I = '0' then 
                nstate <= S2;
            else 
                nstate <= S1;
            end if;
            O <= '0';
        when S2 => 
            if I = '0' then 
                nstate <= S0;
            else 
                nstate <= S3;
            end if;
            O <= '0';
        when S3 => 
            if I = '0' then 
                nstate <= S4;
            else 
                nstate <= S1;
            end if;
            O <= '0';
        when S4 => 
            if I = '0' then 
                nstate <= S0;
            else 
                nstate <= S1;
            end if;
            O <= '1';   
        end case;         
end process;

end Behavioral;
