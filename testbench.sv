`include "test.sv"
`include "Interface.sv"
module testbench;
  intf intff();   //interface
  test tst(intff);    //test
  
  fulladder faa(    //DUT
    .a(intff.a), 
    .b(intff.b),
    .cin(intff.cin),
    .sum(intff.sum),
    .cout(intff.cout)
  );
  initial begin
    $dumpfile("dump.vcd");      // to get waveform;
    $dumpvars;
  end
endmodule
