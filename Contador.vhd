LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

ENTITY contador IS
	port (
		SW : IN std_logic_vector(9 downto 0);
		MAX10_CLK1_50 : in std_logic;
		HEX0 : out std_logic_vector(7 downto 0);
		HEX1 : out std_logic_vector(7 downto 0);
		HEX2 : out std_logic_vector(7 downto 0);
		HEX3 : out std_logic_vector(7 downto 0);
		HEX4 : out std_logic_vector(7 downto 0);
		HEX5 : out std_logic_vector(7 downto 0)
	);
end contador;

architecture arch_contador of contador is
	signal clk_div : std_logic;
	signal cont_binario0, cont_binario1, cont_binario2,
			cont_binario3, cont_binario4, cont_binario5 : std_logic_vector(3 downto 0):="0000";

	component divisor_clk
		port (
			clk : in std_logic;
			clk_div : out std_logic
		);
	end component;

	component dec_hex
		port (
			entrada : in std_logic_vector(3 downto 0);
			saida : out std_logic_vector(7 downto 0)
		);
	end component;

	begin
		comp_divisor: divisor_clk
			port map (
				clk => MAX10_CLK1_50,
				clk_div => clk_div
			);
		comp_dec_hex0: dec_hex
			port map (
				entrada => cont_binario0,
				saida => HEX0
			);
		comp_dec_hex1: dec_hex
			port map (
				entrada => cont_binario1,
				saida => HEX1
			);
		comp_dec_hex2: dec_hex
			port map (
				entrada => cont_binario2,
				saida => HEX2
			);
		comp_dec_hex3: dec_hex
			port map (
				entrada => cont_binario3,
				saida => HEX3
			);
		comp_dec_hex4: dec_hex
			port map (
				entrada => cont_binario4,
				saida => HEX4
			);
		comp_dec_hex5: dec_hex
			port map (
				entrada => cont_binario5,
				saida => HEX5
			);
		process(clk_div)
		begin
			if clk_div'event and clk_div='1' then
				if SW(0) = '0' then
					if cont_binario0 = "1001" then -- 9
						cont_binario0 <= "0000";
						
						if cont_binario1 = "0101" then -- 5
							cont_binario1 <= "0000";

							if cont_binario2 = "1001" then -- 9
								cont_binario2 <= "0000";
						
								if cont_binario3 = "0101" then -- 5
									cont_binario3 <= "0000";
									
									if cont_binario4 = "0011" then -- 3
										cont_binario4 <= "0000";
										
										if cont_binario5  = "0010" then -- 2
											cont_binario5 <= "0000";
										else
											cont_binario5 <= cont_binario5 + 1;
										end if;
									else
										cont_binario4  <= cont_binario4 + 1;
									end if;
								else
									cont_binario3 <= cont_binario3 + 1;
								end if;
							else
								cont_binario2 <= cont_binario2 + 1;
							end if;
						else
							cont_binario1 <= cont_binario1 + 1;
						end if;
				else
					cont_binario0 <= cont_binario0 + 1;
				end if;
			
		  elsif SW(1) = '1' then
		   cont_binario0 <= "0000";
		   cont_binario1 <= "0000";
		   cont_binario2 <= "0000";
		   cont_binario3 <= "0000";
		   cont_binario4 <= "0000";
		   cont_binario5 <= "0000";
	 	end if;
		
		
		
		
		end if;
	end process;
end arch_contador;

--LIBRARY ieee;
--USE ieee.std_logic_1164.all;
--USE ieee.std_logic_unsigned.all;
--
--entity contador is
--	port (
--		MAX10_CLK1_50 : in std_logic;
--		LEDR : out std_logic_vector(9 downto 0);
--		HEX0 : out std_logic_vector(7 downto 0);
--		HEX1 : out std_logic_vector(7 downto 0)
--	);
--end contador;
--
--architecture arch_contador of contador is
--	signal clk_div : std_logic := '0';
--	signal cont_binario : integer range 0 to 50000000 := 0;
--	signal saida_binaria : std_logic_vector(7 downto 0) := "00000000";
--
--	component divisor_clk is
--		port(
--			clk : in std_logic;
--			clk_div : out std_logic
--		);
--	end component;
--	
--	component contador_binario is
--		port(
--			clk : in std_logic;
--			saida_binaria : out std_logic_vector(7 downto 0)
--		);
--	end component;
--	
--	component dec_hex is
--		port (
--			entrada : in std_logic_vector(3 downto 0);
--			saida : out std_logic_vector(7 downto 0)
--		);
--	end component;
--begin
--	dividir: divisor_clk port map ( clk => MAX10_CLK1_50, clk_div => clk_div );
--	contar: contador_binario port map ( clk => clk_div, saida_binaria => saida_binaria );
--	decode1: dec_hex port map ( entrada => saida_binaria(3 downto 0), saida => HEX0 );
--	decode2: dec_hex port map ( entrada => saida_binaria(7 downto 4), saida => HEX1 );
--
--	LEDR(7 downto 0) <= saida_binaria ;
--	--LEDR(8 downto 4) <= "00000";
--	LEDR(9) <= clk_div;
--end arch_contador;