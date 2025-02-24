library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Test_bench is
--  Port ( );
end Test_bench;

architecture Behavioral of Test_bench is

   component twoprocess_1010_detector is
      Port (
         I      : in  STD_LOGIC;
         CLK    : in  STD_LOGIC;
         RESET  : in  STD_LOGIC;
         O      : out STD_LOGIC);
   end component;

   signal RESET:std_logic := '0';
   signal CLK:std_logic := '0';
   signal I:std_logic := '0';
   signal O:std_logic;

   constant CLK_period:time := 10 ns;

begin

   uut:twoprocess_1010_detector port map(
      RESET => RESET,
      CLK => CLK,
      I => I,
      O => O
   );

   --Zegar
   CLK_process: process
   begin
      CLK <= '0';
      wait for CLK_period/2;
      CLK <= '1';
      wait for CLK_period/2;
   end process;

   --Generacja sygnalu
   stim_proces: process
   begin
      RESET <= '1';
      wait for 20 ns;
      RESET <= '0';

      I <= '0';
      wait for CLK_period;
      I <= '1';
      wait for CLK_period;
      
      --podpucha
      I <= '1';
      wait for CLK_period;
      I <= '0';
      wait for CLK_period;
      I <= '0';
      wait for CLK_period;
      
      --faktyczna sekwencja
      I <= '1';
      wait for CLK_period;
      I <= '0';
      wait for CLK_period;
      I <= '1';
      wait for CLK_period;
      I <= '0';
      wait for CLK_period;
      
      I <= '1';
      wait for CLK_period;
      I <= '0';
      wait for CLK_period;
      
      wait for CLK_period;
      wait for 5 * CLK_period;
      wait;
   end process;

end Behavioral;