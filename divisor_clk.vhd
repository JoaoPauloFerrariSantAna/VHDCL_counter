LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

entity divisor_clk is
port (
		clk : in std_logic;
		clk_div : out std_logic
	);
end divisor_clk;

architecture arch_divisor_clk of divisor_clk is
	signal cont_int : integer range 0 to 50000 := 0;
begin
	process(clk)
	begin
		if clk'event and clk = '1' then
			if cont_int <= 25000 then
				clk_div <= '1';
			else
				clk_div <= '0';
			end if;
			if cont_int = 50000 then
				cont_int <= 0;
			else
				cont_int <= cont_int + 1;
			end if;
		end if;
	end process;
end arch_divisor_clk;