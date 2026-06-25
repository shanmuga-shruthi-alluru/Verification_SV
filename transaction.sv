class transaction; //packet class
  rand bit a;
  rand bit b;
  rand bit cin; 
  //outputs no need to randomize;
  bit sum;
  bit cout; 
  function void display(string name); //just to display value showing how mailbox tranfsers the data;
    $display("-----------------%s------------",name);
    $display("a=%b,b=%b,cin=%b,sum=%b,cout=%b",a,b,cin,sum,cout);
    $display(".............................");
  endfunction
endclass


    