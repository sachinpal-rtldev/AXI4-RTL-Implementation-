------------------------------------------------------------------------------------
---- Company: 
---- Engineer: 
---- 
---- Create Date: 03.07.2025 12:09:56
---- Design Name: 
---- Module Name: axi_master - Behavioral
---- Project Name: 
---- Target Devices: 
---- Tool Versions: 
---- Description: 
---- 
---- Dependencies: 
---- 
---- Revision:
---- Revision 0.01 - File Created
---- Additional Comments:
---- 
------------------------------------------------------------------------------------


--library IEEE;
--use IEEE.STD_LOGIC_1164.ALL;
--use IEEE.NUMERIC_STD.ALL; --  For arithmetic calculations, signed and unsigned types.

---- Uncomment the following library declaration if instantiating
---- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

--entity axi_master is
--  generic (
--  constant length : std_logic_vector(7 downto 0) := x"10"
--  );
  
--  PORT (
    
--    -- Misc signals
--    resp_err: out std_logic;
    
--    --  Global signals
--    s_aclk : IN STD_LOGIC;
--    s_aresetn : IN STD_LOGIC;
    
--    -- Write address channels
--    m_axi_awaddr : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
--    m_axi_awlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
--    m_axi_awsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
--    m_axi_awburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
--    m_axi_awlock : OUT STD_LOGIC_VECTOR(0 DOWNTO 0):= (others => '0');
--    m_axi_awcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
--    m_axi_awprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
--    m_axi_awqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
--    m_axi_awregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
--    m_axi_awvalid : OUT STD_LOGIC;
--    m_axi_awready : IN STD_LOGIC;
    
    
--    --  Write data channels
--    m_axi_wdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
--    m_axi_wstrb : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
--    m_axi_wlast : OUT STD_LOGIC;
--    m_axi_wvalid : OUT STD_LOGIC;
--    m_axi_wready : IN STD_LOGIC;
    
--    --  Write response channels
--    m_axi_bresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
--    m_axi_bvalid : IN STD_LOGIC;
--    m_axi_bready : OUT STD_LOGIC;
    
--    -- Read address channels
--    m_axi_araddr : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
--    m_axi_arlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
--    m_axi_arsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
--    m_axi_arburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
--    m_axi_arlock : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
--    m_axi_arcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
--    m_axi_arprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
--    m_axi_arqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
--    m_axi_arregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
--    m_axi_arvalid : OUT STD_LOGIC;
--    m_axi_arready : IN STD_LOGIC;
    
--    -- Read data channels 
--    m_axi_rdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
--    m_axi_rresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
--    m_axi_rlast : IN STD_LOGIC;
--    m_axi_rvalid : IN STD_LOGIC;
--    m_axi_rready : OUT STD_LOGIC
--  );
--end axi_master;

--architecture Behavioral of axi_master is

--ATTRIBUTE X_INTERFACE_INFO : STRING;
--ATTRIBUTE X_INTERFACE_MODE : STRING;
--ATTRIBUTE X_INTERFACE_PARAMETER : STRING;

--ATTRIBUTE X_INTERFACE_INFO OF s_aclk: SIGNAL IS "xilinx.com:signal:clock:1.0 master_aclk CLK";
--ATTRIBUTE X_INTERFACE_MODE OF s_aclk: SIGNAL IS "master master_aclk";
--ATTRIBUTE X_INTERFACE_PARAMETER OF s_aclk: SIGNAL IS "XIL_INTERFACENAME master_aclk, ASSOCIATED_BUSIF M_AXIS:M_AXI, ASSOCIATED_RESET s_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";

---- Write state machine
--TYPE state_type IS (IDLE, DATA, RESP);
--TYPE state_type_1 IS (IDLE, ADDR, DONE);
--SIGNAL write_state : state_type := IDLE;
--SIGNAL addr_state  : state_type_1 := IDLE;

----  write channel signals
--SIGNAL write_addr_valid: std_logic;
--SIGNAL write_data_valid: std_logic;
--SIGNAL bready: std_logic;
--SIGNAL data_count: integer:= 0;
--signal write_done: std_logic:= '0'; 

--begin

--m_axi_wlast   <= '1' when data_count >= 16 else '0';
    
---- Connect internal signals to output ports
--m_axi_awvalid <= write_addr_valid;
--m_axi_wvalid <= write_data_valid;
--m_axi_bready <= bready;
 
---- Write process   
--    process (s_aclk)
        
--    begin
--        if rising_edge (s_aclk) then
--            if (s_aresetn = '0') then
--                write_state <= IDLE;
                                
--                -- write data channel
--                m_axi_wdata <= (others => '0');
--                m_axi_wstrb <= (others => '0');
--                write_data_valid <= '0';
                
--                -- write response channel
--                bready <= '0';
            
--            ELSE
--                CASE write_state IS
--                    WHEN IDLE =>
--                        write_done <= '0';
--                        write_state <= DATA;      
--                        data_count <= 0;
--                        resp_err <= '1';                       
                        
--                        -- write data channel
--                        m_axi_wdata <= (others => '0');
--                        m_axi_wstrb <= (others => '0');
--                        write_data_valid <= '0';
                        
--                        -- write response channel
--                        bready <= '0';
                               
                
--                    WHEN DATA =>
--                        write_data_valid <= '1'; -- sending write data valid 
--                        m_axi_wdata <= x"00000012";     --                        
--                        m_axi_wstrb <= "1111";       
                            
--                        IF(m_axi_wready = '0') THEN
--                            write_data_valid <= '0';
--                            data_count <= 0;
--                            write_state <= RESP;                           
--                        ELSE 
--                            data_count <= data_count + 1;
--                        END IF; 
                    
--                    WHEN RESP =>
--                        bready <= '1';
--                        IF (m_axi_bvalid = '0') THEN -- checking for write response valid and ready
--                            write_state <= IDLE;
--                            resp_err <= '0'; 
--                            bready <= '0';
--                            write_done <= '1';
--                        END IF; 
--                END CASE;
--            end if;
--        end if;
--    end process;


----  Write address channel
--process (s_aclk)
--    begin
--        if rising_edge (s_aclk) then
--            if (s_aresetn = '0') then
            
--                -- write address channel
--                write_addr_valid <= '0';
--                m_axi_awaddr <= x"00000000";
--                m_axi_awlen <= length;
--                m_axi_awsize <= (others => '0');
--                m_axi_awburst <= "00";

--            ELSE
--                CASE addr_state IS
--                    WHEN IDLE =>
--                        addr_state <= ADDR;
                        
--                        -- write address channel
--                        write_addr_valid <= '0';
--                        m_axi_awaddr <= x"00000000";
--                        m_axi_awlen <= length;
--                        m_axi_awsize <= (others => '0');
--                        m_axi_awburst <= "00";
                                                 
--                    WHEN ADDR =>
--                        write_addr_valid <= '1';
--                        -- Accept write address
--                        m_axi_awaddr <= x"a0001000";                            
--                        m_axi_awsize <= "010"; -- 4 bytes of data transfer
--                        m_axi_awlen <= length;
--                        m_axi_awburst <= "01";
                        
--                        IF(m_axi_awready = '1') THEN -- checkinng for write address valid and ready
--                            write_addr_valid <= '0';
--                            m_axi_awaddr <= x"00000000";
--                            m_axi_awlen <= length;
--                            m_axi_awsize <= (others => '0');
--                            m_axi_awburst <= "00";
--                            addr_state <= DONE;                                                       
--                        END IF;    
                    
--                    WHEN DONE =>
--                        IF(write_done = '1') THEN
--                            addr_state <= IDLE;
--                        END IF;
                    
--                END CASE;
                
--            end if;
--        end if;  
--end process;


--end Behavioral;


-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.07.2025 12:09:56
-- Design Name: 
-- Module Name: axi_master - Behavioral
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
use IEEE.NUMERIC_STD.ALL; --  For arithmetic calculations, signed and unsigned types.
use IEEE.std_logic_unsigned.ALL; 
-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
library UNISIM;
use UNISIM.VComponents.all;

entity axi_master is
  generic (
  constant length : std_logic_vector(7 downto 0) := x"00"
  );
  
  PORT (
    
    -- Misc signals
    idle_in: in std_logic;
    
    --  Global signals
    s_aclk : IN STD_LOGIC;
    s_aresetn : IN STD_LOGIC;
    
    -- Write address channels
    m_axi_awaddr : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_awlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    m_axi_awsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_awburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_awlock : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_awcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_awprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_awqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_awregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_awvalid : OUT STD_LOGIC;
    m_axi_awready : IN STD_LOGIC;
    
    
    --  Write data channels
    m_axi_wdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_wstrb : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_wlast : OUT STD_LOGIC;
    m_axi_wvalid : OUT STD_LOGIC;
    m_axi_wready : IN STD_LOGIC;
    
    --  Write response channels
    m_axi_bresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_bvalid : IN STD_LOGIC;
    m_axi_bready : OUT STD_LOGIC;
    
    -- Read address channels
    m_axi_araddr : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_arlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    m_axi_arsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_arburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_arlock : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_arcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_arprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_arqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_arregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_arvalid : OUT STD_LOGIC;
    m_axi_arready : IN STD_LOGIC;
    
    -- Read data channels 
    m_axi_rdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_rresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_rlast : IN STD_LOGIC;
    m_axi_rvalid : IN STD_LOGIC;
    m_axi_rready : OUT STD_LOGIC;
    
    -- state status 
    state_stat: OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    
  );
end axi_master;

architecture Behavioral of axi_master is

ATTRIBUTE X_INTERFACE_INFO : STRING;
ATTRIBUTE X_INTERFACE_MODE : STRING;
ATTRIBUTE X_INTERFACE_PARAMETER : STRING;

ATTRIBUTE X_INTERFACE_INFO OF s_aclk: SIGNAL IS "xilinx.com:signal:clock:1.0 master_aclk CLK";
ATTRIBUTE X_INTERFACE_MODE OF s_aclk: SIGNAL IS "master master_aclk";
ATTRIBUTE X_INTERFACE_PARAMETER OF s_aclk: SIGNAL IS "XIL_INTERFACENAME master_aclk, ASSOCIATED_BUSIF M_AXIS:M_AXI, ASSOCIATED_RESET s_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";

-- Write state machine
TYPE state_type IS (IDLE, ADDR, DATA, RESP, DONE);
SIGNAL write_state : state_type := IDLE;


begin
    
state_stat <= x"1" when write_state = IDLE else
              x"2" when write_state = ADDR else
              x"3" when write_state = DATA else
              x"4" when write_state = RESP else
              x"5" when write_state = DONE else
              x"0";
                   
 
    process (s_aclk)
    begin
        if rising_edge (s_aclk) then
            if (s_aresetn = '0') then
                write_state <= IDLE;
                        
                -- write address channel
                m_axi_awvalid <= '0';
                m_axi_awaddr <= x"C0000004";
                m_axi_awlen <= length;
                m_axi_awsize <= "000";
                m_axi_awburst <= "01";
                m_axi_awlock <= (others => '0');
                m_axi_awcache <= "0010";
                m_axi_awprot <= "001";
                m_axi_awqos <= (others => '0');
                m_axi_awregion <= (others => '0');
                
                -- write data channel
                m_axi_wdata <= x"00000012";
                m_axi_wstrb <= x"f";
                m_axi_wvalid <= '0';
                m_axi_wlast <= '0';
                
                -- write response channel
                m_axi_bready <= '0';
            
            ELSE
                CASE write_state IS
                    WHEN IDLE =>
                        write_state <= ADDR;                   
                        
                        -- write address channel
                        m_axi_awvalid <= '0';
                        m_axi_awaddr <= x"C0000004";
                        
                        -- write data channel
                        m_axi_wdata <= x"00000012";
                        m_axi_wvalid <= '0';
                        
                        -- write response channel
                        m_axi_bready <= '1';
                               
                
                    WHEN ADDR =>
                        m_axi_awvalid <= '1';
                        m_axi_awaddr <= x"C0000004";       
                       
                        IF(m_axi_awready = '1') THEN -- checkinng for write address valid and ready
                            write_state <= DATA;
                            m_axi_awvalid <= '0';   
                            m_axi_wvalid <= '1'; -- sending write data valid 
                            m_axi_wlast <= '1';                                                                                                                
                        END IF; 
                    
                    WHEN DATA =>                        
                        m_axi_wvalid <= '1'; -- sending write data valid 
                        m_axi_wlast <= '1';
                        m_axi_wdata <= x"00000012";                                                   
                            
                        IF(m_axi_wready = '1') THEN
                            m_axi_wvalid <= '0';
                            m_axi_wlast <= '0'; 
                            write_state <= RESP;                      
                        END IF; 
                    
                    WHEN RESP =>
                        m_axi_bready <= '1';
                        
                        IF (m_axi_bvalid = '1') THEN -- checking for write response valid and ready
                            m_axi_bready <= '0';
                            write_state <= DONE;
                        END IF; 
                   
                    WHEN DONE =>
                        IF (idle_in = '1') THEN -- checking for write response valid and ready
                            write_state <= IDLE;
                        END IF;                
                
                    WHEN OTHERS => null;
                END CASE;
            end if;
        end if;
    end process;

end Behavioral;
