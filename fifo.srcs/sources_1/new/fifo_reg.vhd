----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 31.10.2025 10:25:47
-- Design Name: 
-- Module Name: fifo_reg - Behavioral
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
use IEEE.STD_LOGIC_Unsigned.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity fifo_reg is
    Port ( data_in : in STD_LOGIC_VECTOR (7 downto 0);
           rd : in STD_LOGIC;
           wr : in STD_LOGIC;
           rst : in STD_LOGIC;
           clk : in STD_LOGIC;
           wrinc : in STD_LOGIC;
           rdinc : in STD_LOGIC;
           data_out : out STD_LOGIC_VECTOR (7 downto 0));
end fifo_reg;
 
architecture Behavioral of fifo_reg is
signal wrptr: STD_LOGIC_VECTOR(2 downto 0) := (others => '0');
signal rdptr: STD_LOGIC_VECTOR(2 downto 0) := (others => '0');
signal enables_out: STD_LOGIC_VECTOR(7 downto 0);
signal enable: STD_LOGIC_VECTOR(7 downto 0);
signal fifo_out7: STD_LOGIC_VECTOR(7 downto 0);
signal fifo_out6: STD_LOGIC_VECTOR(7 downto 0);
signal fifo_out5: STD_LOGIC_VECTOR(7 downto 0);
signal fifo_out4: STD_LOGIC_VECTOR(7 downto 0);
signal fifo_out3: STD_LOGIC_VECTOR(7 downto 0);
signal fifo_out2: STD_LOGIC_VECTOR(7 downto 0);
signal fifo_out1: STD_LOGIC_VECTOR(7 downto 0);
signal fifo_out0: STD_LOGIC_VECTOR(7 downto 0);
signal mux_out: STD_LOGIC_VECTOR(7 downto 0);
signal data_out_reg: STD_LOGIC_VECTOR(7 downto 0) := (others => '0');

component counter is
    Port ( en : in STD_LOGIC;
           clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           q : out STD_LOGIC_VECTOR (2 downto 0));
end component;

component dff is
    Port ( d : in STD_LOGIC_VECTOR(7 downto 0);
           en : in STD_LOGIC;
           rst : in STD_LOGIC;
           clk : in STD_LOGIC;
           q : out STD_LOGIC_VECTOR(7 downto 0));
end component; 

begin
write: counter port map(en => wrinc, clk => clk, rst => rst, q => wrptr);
read: counter port map(en => rdinc, clk => clk, rst => rst, q => rdptr);

process(wrptr)
begin
enables_out <= (others => '0');
case wrptr is 
    when "000" => enables_out(0) <= '1';
    when "001" => enables_out(1) <= '1';
    when "010" => enables_out(2) <= '1';
    when "011" => enables_out(3) <= '1';
    when "100" => enables_out(4) <= '1';
    when "101" => enables_out(5) <= '1';
    when "110" => enables_out(6) <= '1';
    when "111" => enables_out(7) <= '1';
end case;
end process;

enable(7) <= enables_out(7) and wr;
enable(6) <= enables_out(6) and wr;
enable(5) <= enables_out(5) and wr;
enable(4) <= enables_out(4) and wr;
enable(3) <= enables_out(3) and wr;
enable(2) <= enables_out(2) and wr;
enable(1) <= enables_out(1) and wr;
enable(0) <= enables_out(0) and wr;

reg7: dff port map(d => data_in, en => enable(7), rst => rst, clk => clk, q => fifo_out7);  
reg6: dff port map(d => data_in, en => enable(6), rst => rst, clk => clk, q => fifo_out6);
reg5: dff port map(d => data_in, en => enable(5), rst => rst, clk => clk, q => fifo_out5);
reg4: dff port map(d => data_in, en => enable(4), rst => rst, clk => clk, q => fifo_out4);
reg3: dff port map(d => data_in, en => enable(3), rst => rst, clk => clk, q => fifo_out3);
reg2: dff port map(d => data_in, en => enable(2), rst => rst, clk => clk, q => fifo_out2);
reg1: dff port map(d => data_in, en => enable(1), rst => rst, clk => clk, q => fifo_out1); 
reg0: dff port map(d => data_in, en => enable(0), rst => rst, clk => clk, q => fifo_out0);

with rdptr select mux_out <=
    fifo_out0 when "000",
    fifo_out1 when "001",
    fifo_out2 when "010",
    fifo_out3 when "011",
    fifo_out4 when "100",
    fifo_out5 when "101",
    fifo_out6 when "110",
    fifo_out7 when "111";

process(clk, rst)
begin
    if rst = '1' then
        data_out_reg <= (others => '0');
    elsif rising_edge(clk) then
        if rdinc = '1' then
            data_out_reg <= mux_out;
        end if;
    end if;
end process;

data_out <= data_out_reg;
end Behavioral;
