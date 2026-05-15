LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY tb_contador is
END tb_contador;

ARCHITECTURE tb_contador_arch OF tb_contador is
	component Contador is
		port (
			clk: in std_logic;
			saida : out integer range 0 to 50
		);
	end component;
	signal clk : std_logic := '0';
	signal saida : integer range 0 to 50 := 0;

begin
	dut: contador port map (
		clk => clk,
		saida => saida
	);
	
	process
		begin
			clk <= '0';
			wait for 10 ns;
			clk <= '1';
			wait for 10 ns;
	end process;
end tb_contador_arch;