----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04.11.2025 14:36:20
-- Design Name: 
-- Module Name: main - Behavioral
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

entity main is
    Port ( data_in : in STD_LOGIC_VECTOR (7 downto 0);
           btn_rd : in STD_LOGIC;
           btn_wr : in STD_LOGIC;
           clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           empty : out STD_LOGIC;
           full : out STD_LOGIC;
           ssd_an : out STD_LOGIC_VECTOR (3 downto 0);
           ssd_cat : out STD_LOGIC_VECTOR (6 downto 0));
end main;

architecture Behavioral of main is
signal rd_deb : std_logic;
signal wr_deb : std_logic;
signal rdinc_ctrl : std_logic;
signal wrinc_ctrl : std_logic;
signal data_out_fifo : std_logic_vector(7 downto 0);
signal data_in_aux: std_logic_vector(7 downto 0);
signal final: std_logic_vector(15 downto 0);
component debouncer is
Port(
    btn: in std_logic;
    clk: in std_logic;
    rst: in std_logic;
    ENABLE: out std_logic
);
end component;

component ssd is
Port ( input : in STD_LOGIC_VECTOR (15 downto 0);
           clk : in STD_LOGIC;
           an : out STD_LOGIC_VECTOR (3 downto 0);
           cat : out STD_LOGIC_VECTOR (6 downto 0));
end component;

component fifo_ctrl is
Port ( rd : in STD_LOGIC;
           wr : in STD_LOGIC;
           clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           empty : out STD_LOGIC;
           full : out STD_LOGIC;
           rdinc : out STD_LOGIC;
           wrinc : out STD_LOGIC);
end component; 

component fifo_reg is
Port ( data_in : in STD_LOGIC_VECTOR (7 downto 0);
           rd : in STD_LOGIC;
           wr : in STD_LOGIC;
           rst : in STD_LOGIC;
           clk : in STD_LOGIC;
           wrinc : in STD_LOGIC;
           rdinc : in STD_LOGIC;
           data_out : out STD_LOGIC_VECTOR (7 downto 0));
end component;

begin
data_in_aux <= data_in;
deb_rd: debouncer port map(clk=> clk, rst=>rst, btn=> btn_rd, ENABLE => rd_deb);
deb_wr: debouncer port map(clk=> clk, rst=>rst, btn=> btn_wr, ENABLE => wr_deb);
fifo_control: fifo_ctrl port map(clk=> clk, rst=> rst, wr=> wr_deb, rd=> rd_deb, wrinc=> wrinc_ctrl, rdinc=> rdinc_ctrl, full=> full, empty=> empty);
fifo_register: fifo_reg port map(clk=> clk, rst=> rst, data_in => data_in, wr=> wr_deb, rd=> rd_deb, wrinc=> wrinc_ctrl, rdinc=> rdinc_ctrl, data_out=> data_out_fifo);
final <= data_in_aux & data_out_fifo;
display: ssd port map(clk=> clk, input=> final, an=>ssd_an, cat=>ssd_cat);


end Behavioral;
