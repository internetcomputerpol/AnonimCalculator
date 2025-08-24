import Error "mo:base/Error";
import Float "mo:base/Float";

persistent actor AnonimCalculator {

  type Operation = {
    #Plus;
    #Minus;
    #Multiply;
    #Divide;
  };

  private func calculateNumbers(f : (Float, Float) -> async Float, num_a : Float, num_b : Float) : async Float {
    return await f(num_a, num_b);
  };

  transient let add_numbers = func(a : Float, b : Float) : async Float { a + b };
  transient let sub_numbers = func(a : Float, b : Float) : async Float { a - b };
  transient let mul_numbers = func(a : Float, b : Float) : async Float { a * b };
  transient let div_numbers = func(a : Float, b : Float) : async Float { a / b };

  public func calculateTwoNumbers(first_number : Float, operation : Operation, second_number : Float) : async Float {
    switch (operation) {
      case (#Plus) {
        return await calculateNumbers(add_numbers, first_number, second_number);
      };
      case (#Minus) {
        return await calculateNumbers(sub_numbers, first_number, second_number);
      };
      case (#Multiply) {
        return await calculateNumbers(mul_numbers, first_number, second_number);
      };
      case (#Divide) {
        if ((first_number != 0) and (second_number != 0)) {
          return await calculateNumbers(div_numbers, first_number, second_number);
        } else {
          throw Error.reject("Division by zero");
          return 0;
        };

      };
      case (_) { return 0 };
    };
  };

};
