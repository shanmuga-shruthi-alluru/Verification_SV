class scoreboard;
  mailbox mon2scb;
  function new(mailbox mon2scb);
    this.mon2scb=mon2scb;
  endfunction
  task main();
    transaction trans;
    repeat(10)
      begin
        mon2scb.get(trans);
        //reference model or golden model
        if(((trans.a^trans.b^trans.cin)==trans.sum)&&(((trans.a&trans.b)|(trans.b&trans.cin)|(trans.cin&trans.a))==trans.cout))
          $display("test passed");
        else
          $display("test cases failed");
        $display("done");
      end
  endtask
endclass
