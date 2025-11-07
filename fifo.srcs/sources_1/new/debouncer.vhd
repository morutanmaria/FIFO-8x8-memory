library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity debouncer is
port(
    btn: in std_logic;
    clk: in std_logic;
    rst: in std_logic;
    ENABLE: out std_logic
);
end debouncer;

architecture Behavioral of debouncer is

signal clk_counter: std_logic_vector(15 downto 0);
signal Q1: std_logic;
signal Q2: std_logic;
signal Q3: std_logic;
signal sample_en : std_logic; 

begin

cnt:process(clk)
begin
    if clk='1' AND clk'EVENT then
        clk_counter <= clk_counter + 1;
    end if;
end process;

sample_en <= '1' when clk_counter = X"FFFF" else '0';

Debounce:process(clk, rst)
begin
if rst = '1' then 
    Q1 <= '0';
    Q2 <= '0';
    Q3 <= '0';
elsif rising_edge(clk) then
    if sample_en = '1' then
        Q1 <= btn; 
    end if;
        Q2 <= Q1;
        Q3 <= Q2;
end if;
end process;

ENABLE <= Q2 AND (NOT Q3);

end Behavioral;