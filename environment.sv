//environment class
//include all lower classes subclasses
`include "transaction.sv"
`include "generator.sv"
`include "monitor.sv"
`include "driver.sv"
`include "scoreboard.sv"

class environment;
  generator gen;
  driver drv;
  monitor mon;
  scoreboard scb;
  
  mailbox gen2drv_mb;
  mailbox mon2scb;
  
  virtual intf vif;
  
  function new(virtual intf vif);
    this.vif=vif;
    
    gen2drv_mb=new();
    mon2scb=new();
    gen=new(gen2drv_mb);
    drv=new(vif,gen2drv_mb);
    mon=new(vif,mon2scb);
    scb=new(mon2scb);
   
  endfunction
  
  task test_run();
    fork // start all at same time
      gen.main();
      mon.main();
      drv.main();
      scb.main();
    join
  endtask
endclass

  