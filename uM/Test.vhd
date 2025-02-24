library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Test is
--  Port ( );
end Test;

architecture Behavioral of Test is

component uM is
    Port ( Z : in STD_LOGIC;
        CLK : in STD_LOGIC;
        RESET : in STD_LOGIC;
        GPIO : out STD_LOGIC_VECTOR (7 downto 0));
end component;

signal CLK:std_logic := '0';
signal RESET:std_logic := '1';
signal Z:std_logic := '0';
signal GPIO:std_logic_vector(7 downto 0) := x"00";
constant clk_period:time := 10 ns;

begin

    uut:uM port map(CLK => CLK, RESET => RESET, Z => Z, GPIO => GPIO);
    
    CLK_process: process
        begin
        CLK <= '0';
        wait for clk_period/2;
        CLK <= '1';
        wait for clk_period/2;
    end process;
    
    stimproc: process 
        begin
            RESET <= '1';
            Z <= '0';
            wait for clk_period;
            RESET <= '0';
            Z <= '1';
            wait for 10 * clk_period;
            Z <= '0'; 
            wait;
    end process;            

end Behavioral;
