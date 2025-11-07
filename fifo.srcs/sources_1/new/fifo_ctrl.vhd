----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04.11.2025 12:54:32
-- Design Name: 
-- Module Name: fifo_ctrl - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity fifo_ctrl is
    Port ( rd : in STD_LOGIC;
           wr : in STD_LOGIC;
           clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           empty : out STD_LOGIC;
           full : out STD_LOGIC;
           rdinc : out STD_LOGIC;
           wrinc : out STD_LOGIC);
end fifo_ctrl;

architecture Behavioral of fifo_ctrl is
signal wrptr_aux : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
signal rdptr_aux : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
signal s_full : STD_LOGIC := '0';
signal s_empty : STD_LOGIC := '1';
begin

process(clk, rst)
begin
    if rst = '1' then
        wrptr_aux <= (others => '0');
        rdptr_aux <= (others => '0');
    elsif rising_edge(clk) then
        if wr = '1' and s_full = '0' then
            wrptr_aux <= wrptr_aux + 1;
        end if;
        if rd = '1' and s_empty = '0' then
             rdptr_aux <= rdptr_aux + 1;
        end if;
     end if;
end process;

process(wrptr_aux, rdptr_aux)
begin
    if wrptr_aux = rdptr_aux then
        s_empty <= '1';
    else
        s_empty <= '0';
    end if;
    if (wrptr_aux(2 downto 0) = rdptr_aux(2 downto 0)) and (wrptr_aux(3) /= rdptr_aux(3)) then
        s_full <= '1';
    else
        s_full <= '0';
    end if;
end process;

wrinc <= wr and (not s_full);
rdinc <= rd and (not s_empty);

full <= s_full;
empty <= s_empty;

end Behavioral;
