module questiontwo (Clock, Resetn, w, z,y,Y);

	input Clock, Resetn, w;
	output reg z;
    output reg [2:1] y, Y;

	parameter A = 2'b00, B = 2'b01, C= 2'b10, D= 2'b11;
	
	// Define the next state and output "combinational" circuits
	always @(w, y)
	case (y)
	
		A: 	if (w)
			begin
			z = 0;
			Y = B;
			end
			
			else
			begin
			z = 0;
			Y = A;
			end
	B: 	if (w)
		
			begin
			z = 0;
			Y = B;
			end
			
			else
			begin
			z = 0;
			Y = C;
			end
	C: 	if (w)
		
			begin
			z = 0;
			Y = D;
			end
			
			else
			begin
			z = 0;
			Y = A;
			end
	D: 	if (w)
		
			begin
			z = 1;
			Y = A;
			end
			
			else
			begin
			z = 0;
			Y = C;
			end
		
	endcase
	
	
	// Define the sequential block
	always @(negedge Resetn, posedge Clock) begin
	if (Resetn == 0)
y <= A;
	else 
y <= Y;
	
	end

endmodule 
