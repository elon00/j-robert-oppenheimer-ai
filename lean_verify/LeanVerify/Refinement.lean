import LeanVerify.Correctness
namespace LeanVerify
def j_robert_oppenheimer_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (j_robert_oppenheimer_aiDisburse j_robert_oppenheimer_aiInitReserve 7 200).isSome = true := by decide
example : j_robert_oppenheimer_aiDisburse j_robert_oppenheimer_aiInitReserve 9 200 = none := by decide
example : j_robert_oppenheimer_aiDisburse j_robert_oppenheimer_aiInitReserve 7 600 = none := by decide
end LeanVerify
