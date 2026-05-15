LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY tb_divisor is
END tb_divisor;

ARCHITECTURE tb_divisor_arch OF tb_divisor is
	component divisor_clk is
		port (
			clk : in std_logic;
			clk_div : out std_logic
		);
	end component;
	
	signal clk : std_logic := '0';
	signal clk_div : std_logic;
	begin
		dut: divisor_clk port map (
			clk => clk,
			clk_div => clk_div
		);

		process
		begin
			clk <= '0';
			wait for 10 ns;
			clk <= '1';
			wait for 10 ns;
		end process;
end tb_divisor_arch;