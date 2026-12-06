import LeanVerify.Correctness
namespace LeanVerify
def rita_levi_montalcini_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (rita_levi_montalcini_aiDisburse rita_levi_montalcini_aiInitReserve 7 200).isSome = true := by decide
example : rita_levi_montalcini_aiDisburse rita_levi_montalcini_aiInitReserve 9 200 = none := by decide
example : rita_levi_montalcini_aiDisburse rita_levi_montalcini_aiInitReserve 7 600 = none := by decide
end LeanVerify
