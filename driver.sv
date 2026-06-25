class driver;
  virtual intf vif; //virtual interface : interface is static, class is dynamic, so virtual keyword;
  mailbox gen2drv_mb;
  function new(virtual intf vif, mailbox gen2drv_mb);
    this.vif=vif;
    this.gen2drv_mb=gen2drv_mb;
  endfunction
  task main();
    repeat(10)
      begin
        transaction trans;
        gen2drv_mb.get(trans);
        vif.a<=trans.a;
        vif.b<=trans.b;
        vif.cin<=trans.cin;
        #1;
      end
  endtask
endclass
