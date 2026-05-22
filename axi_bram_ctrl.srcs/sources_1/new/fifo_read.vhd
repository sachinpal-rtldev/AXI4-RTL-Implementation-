
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_unsigned.ALL;
use IEEE.NUMERIC_STD.ALL;

entity fifo_read is
  generic (data_width : integer := 128;
          m_axi_awaddr_width  : integer := 32;
          m_axi_awid_width    : integer := 0;
          m_axi_awlen_width   : integer := 8;
          m_axi_awsize_width  : integer := 3;
          m_axi_awburst_width : integer := 2;
          m_axi_awcache_width : integer := 4;
          m_axi_awprot_width  : integer := 3;
          m_axi_awqos_width   : integer := 4;
          
          m_axi_wdata_width   : integer := 64;
          m_axi_wstrb_width   : integer := 8;--m_axi_wdata_width/8
          
          m_axi_bid_width     : integer := 0;
          m_axi_bresp_width   : integer := 2;
          
          m_axi_arlen_width   : integer := 8;
          m_axi_arsize_width  : integer := 3;
          m_axi_arburst_width : integer := 2;
          m_axi_arcache_width : integer := 4;
          m_axi_arprot_Width  : integer := 3;
          m_axi_arqos_width   : integer := 4;
          m_axi_arid_width    : integer := 0;
          m_axi_araddr_width  : integer := 32;
          
          m_axi_rid_width     : integer := 0;
          m_axi_rdata_width   : integer := 64;
          m_axi_rresp_width   : integer := 2;
          data_count_width : integer := 32;
          base_addr       : std_logic_vector(31 downto 0):= x"00000080";
          base_addr_slot2 : std_logic_vector(31 downto 0):= x"007E9880"
         
          );
  Port (
            clk : in std_logic;
            arstn : in std_logic;
            data_in : in std_logic_vector(data_width-1 downto 0);
            resolution_in : in std_logic_vector(1 downto 0);
            rd_en : out std_logic;
            empty : in std_logic;
            data_count : in std_logic_vector(data_count_width-1 downto 0);
--            cascade_o : out std_logic;
--            cascade_i : in  std_logic;
            
            M_AXI_AWID    : out std_logic_vector(m_axi_awid_width   -1 downto 0); -- identification tag for write address group
            M_AXI_AWADDR  : out std_logic_vector(m_axi_awaddr_width -1 downto 0); -- write adderss
            M_AXI_AWLEN   : out std_logic_vector(m_axi_awlen_width  -1 downto 0); -- burst length , no. of bursts/beats
            M_AXI_AWSIZE  : out std_logic_vector(m_axi_awsize_width -1 downto 0); -- size of each burst ,i.e., 4 Bytes
            M_AXI_AWBURST : out std_logic_vector(m_axi_awburst_width-1 downto 0); -- corresponds to how address for each data is calculated, INCRement burst is this case
            M_AXI_AWLOCK	 : out std_logic;                                        -- '0', locked transaction is not supported in AXI4, to ensure that the master can access the targeted slave only
            M_AXI_AWCACHE : out std_logic_vector(m_axi_awcache_width-1 downto 0); -- indicates memory type 
            M_AXI_AWPROT  : out std_logic_vector(m_axi_awprot_width -1 downto 0); -- privilage and security level of transaction 
            M_AXI_AWQOS   : out std_logic_vector(m_axi_awqos_width  -1 downto 0); -- quality of service identifier, should be used to indicate higher priority data
            M_AXI_AWVALID : out std_logic;                                        -- validity of data with ready HIGH
            M_AXI_AWREADY : in  std_logic;                                          
            M_AXI_WDATA   : out std_logic_Vector(m_axi_wdata_width-1 downto 0);   -- write data
            M_AXI_WSTRB   : out std_logic_vector(m_axi_wstrb_width-1 downto 0);   -- write data strobe 
            M_AXI_WLAST	 : out std_logic;                                        -- last data of burst
            M_AXI_WVALID	 : out std_logic;                                        -- 
            M_AXI_WREADY	 : in  std_logic;                                          
            M_AXI_BRESP   : in  std_logic_Vector(m_axi_bresp_width-1 downto 0);   -- indicate whether data received is OK  
            M_AXI_BID     : in  std_logic_Vector(m_axi_bid_width  -1 downto 0);   -- indetifier for corresponding data
            M_AXI_BVALID	 : in  std_logic;                                        --
            M_AXI_BREADY	 : out std_logic;                                           
            M_AXI_ARID    : out std_logic_vector(M_AXI_ARID_width   -1 downto 0); --
            M_AXI_ARADDR  : out std_logic_vector(M_AXI_ARADDR_width -1 downto 0); --
            M_AXI_ARLEN   : out std_logic_vector(M_AXI_ARLEN_width  -1 downto 0); --
            M_AXI_ARSIZE	 : out std_logic_vector(M_AXI_ARSIZE_width -1 downto 0); --
            M_AXI_ARBURST : out std_logic_vector(M_AXI_ARBURST_width-1 downto 0); --
            M_AXI_ARLOCK  : out std_logic;                                        --
            M_AXI_ARCACHE : out std_logic_vector(M_AXI_ARCACHE_width-1 downto 0); --
            M_AXI_ARPROT	 : out std_logic_vector(M_AXI_ARPROT_width -1 downto 0); --
            M_AXI_ARQOS   : out std_logic_vector(M_AXI_ARQOS_width  -1 downto 0); --
            M_AXI_ARVALID : out std_logic;                                        --
            M_AXI_ARREADY : in  std_logic;                                          
            M_AXI_RID     : in  std_logic_vector(m_axi_rid_width  -1 downto 0);   --
            M_AXI_RDATA   : in  std_logic_vector(M_AXI_RDATA_width-1 downto 0);   --
            M_AXI_RRESP   : in  std_logic_vector(M_AXI_RRESP_width-1 downto 0);   --
            M_AXI_RLAST	 : in  std_logic;                                        --
            M_AXI_RVALID	 : in  std_logic;                                        --
            M_AXI_RREADY  : out std_logic;
            
            space_aval_pc: out std_logic 
        );
end fifo_read;

architecture Behavioral of fifo_read is
    
    constant buffer_depth_1080 : integer                      := 4147200*2;
    constant buffer_depth_720  : integer                      := 1843200*2;
    constant addr_offset       : integer                      := 2048;
    constant load_len          : std_logic_vector(7 downto 0) := x"7f";
    
    signal buffer_depth : integer :=0;
    signal depth        : integer :=0;
    signal depth_slot2  : integer :=0;
    signal len          : integer :=0;
    
    signal addr           : std_logic_vector(M_AXI_AWADDR'range) := (others=>'0');
    signal data_count_reg : std_logic_vector(data_count'range)   := (others=>'0');
    signal resolution_reg : std_logic_vector(resolution_in'range):= (others=>'0');
    
    type machine is (idle, aw, aw_wait, w, b, chk, restart);
    signal state : machine := idle;
    
    SIGNAL S_RD_EN          : STD_LOGIC:='0';
    signal m_axi_wvalid_reg : std_logic:='0';
    signal space_avalable   : std_logic:='0';
    signal first_read       : std_logic:='0';
    
begin

buffer_depth <= buffer_depth_720 when resolution_in = "01" else
                buffer_depth_1080 when resolution_in = "10" or resolution_in = "11" else
                buffer_depth_720;
                
depth          <= to_integer(unsigned(base_addr))       + buffer_depth; 
depth_slot2    <= to_integer(unsigned(base_addr_slot2)) + buffer_depth;

M_AXI_AWID    <= (others=>'0');
M_AXI_AWSIZE  <= "100"; --16 Bytes
M_AXI_AWBURST <= "01";  --address INCR
M_AXI_AWLOCK  <= '0';
M_AXI_AWCACHE <= x"3";
M_AXI_AWPROT  <= "000";
M_AXI_AWQOS   <= x"0";

M_AXI_ARID    <= (others=>'0');
M_AXI_ARSIZE  <= "100";	
M_AXI_ARBURST <= "01";
M_AXI_ARLOCK  <= '0';
M_AXI_ARCACHE <= x"3";
M_AXI_ARPROT  <= "000";	
M_AXI_ARQOS   <= x"0";

m_axi_wlast   <= '1' when len = load_len else '0';
m_axi_wstrb   <= (others=>'1') when m_axi_wvalid_reg = '1' else (others=>'0');
m_axi_wdata   <= data_in(127 downto 120) & data_in(  7 downto 0 ) & data_in(111 downto 104) & data_in( 23 downto 16 )&
                 data_in( 95 downto 88 ) & data_in( 39 downto 32) & data_in( 79 downto 72 ) & data_in( 55 downto 48 )&
                 data_in( 63 downto 56 ) & data_in( 71 downto 64) & data_in( 47 downto 40 ) & data_in( 87 downto 80 )&
                 data_in( 31 downto 24 ) & data_in(103 downto 96) & data_in( 15 downto 8  ) & data_in(119 downto 112);
m_axi_wvalid  <= m_axi_wvalid_reg;

m_axi_rready  <= m_axi_rvalid;

process(clk)
begin
    if rising_Edge(clk) then
        data_count_reg <= data_count;
    end if; 
end process;

process(clk, arstn)
begin
    if arstn = '0' then
        state <= idle;
        M_AXI_AWADDR  <= (others=>'0');
        M_AXI_AWLEN   <= load_len;
        M_AXI_AWVALID <= '0';
        M_AXI_ArADDR  <= (others=>'0');
        M_AXI_ArLEN   <= (others=>'0');
        M_AXI_ArVALID <= '0';
        m_axi_bready  <= '0';
        len <= 0;
        addr <= base_addr;
        space_aval_pc<='0';
        
    elsif rising_Edge(clk) then
        case state is

        when idle =>
            M_AXI_AWADDR  <= (others=>'0');
            M_AXI_AWLEN   <= load_len;
            M_AXI_AWVALID <= '0';
            M_AXI_ArADDR  <= (others=>'0');
            M_AXI_ArLEN   <= (others=>'0');
            M_AXI_ArVALID <= '0';
            m_axi_bready  <= '0';
            len <= 0;
            if empty = '0' and (data_count_reg >= 127) then
                state <= aw;
                first_read <= '1';
            else
                first_read <= '0';
                state <= idle;
            end if;
        
        when restart =>
            M_AXI_AWADDR  <= (others=>'0');
            M_AXI_AWLEN   <= load_len;
            M_AXI_AWVALID <= '0';
            M_AXI_ArADDR  <= (others=>'0');
            M_AXI_ArLEN   <= (others=>'0');
            M_AXI_ArVALID <= '0';
            m_axi_bready  <= '0';
            len <= 0;
              if empty = '0' and (data_count_reg > 128) then
                state <= aw;
              else
                state <= restart;
              end if;
        
        when aw => -- only manipulating aw signals  
            state         <= aw_wait;
            m_axi_awvalid <= '1';
            m_axi_Awaddr  <= addr;  -- address value from counter 
            M_AXI_AWLEN   <= load_len;--data_count_reg(7 downto 0); -- 8 transfers of 8 bytes 
            first_read <= '0';
            
        when aw_wait =>-- bringing awvalid down and wvalid high
          if M_axi_awready = '1' then
            m_axi_awvalid <= '0';
            state <= w;
            m_axi_wvalid_reg  <= '1';
          end if;
          
        when w =>-- ready to recieve response and send wdata
          m_axi_bready <= '1';
          if m_axi_wready = '1' then
            if len = load_len then
              state <= b;
              len   <= 0;
              m_axi_wvalid_reg <= '0';
            else
              state <= w;
              len   <= len + 1;
            end if;
          else
            state <= w;
          end if;
        when b =>               
           if m_axi_bvalid = '1' then
                state <= chk;
                addr  <= addr + addr_offset; -- 2048;
                m_axi_bready <= '0';
              else
                state <= b;
              end if;
            when chk =>
                   if (addr = depth or addr = depth_slot2) then
                            if space_avalable='1' then                         
                                addr <= base_addr;
                                space_avalable<='0';
                                space_aval_pc<='1'; 
                                state <= restart;
                            else
                                state <= restart;
                                space_avalable<='1';
                                space_aval_pc<='0';    --it will be opposite of space avalabel 
                                addr<=base_addr_slot2;
                            end if ;
                    else
                        state <= restart;
                    end if;          
            when others =>
                state <= idle;                 
        end case;
    end if;
end process;

s_rd_en <= (m_axi_wvalid_reg and m_axi_wready) or first_read;
rd_en <= s_rd_en;

end Behavioral;
