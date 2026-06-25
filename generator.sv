class generator;
  transaction trans;
  mailbox gen2drv_mb; // mailbox b/w generator to driver;
  function new(mailbox gen2drv_mb); //new is aconstructor, when u call constructor it creates a memory for generator class and allocate memory for variables and initialise with defacult values.
    this.gen2drv_mb=gen2drv_mb;
  endfunction
  task main();
    repeat(10)
      begin
        trans=new();//creating object for transcation class
        trans.randomize();
        gen2drv_mb.put(trans); //put the transaction data into mailbox;
      end
  endtask
endclass