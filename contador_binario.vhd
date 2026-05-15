LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

entity contador_binario is
	port (
		clk : in std_logic;
		saida_binaria : out std_logic_vector(7 downto 0)
	);
end contador_binario;

architecture arch_contador_binario of contador_binario is
	signal cont_binario : std_logic_vector(7 downto 0) := "00000000";
begin
	process(clk)
	begin
		if clk'event and clk = '1' then
			cont_binario <= cont_binario + 1;
		end if;
	end process;
	saida_binaria <= cont_binario;
end arch_contador_binario;