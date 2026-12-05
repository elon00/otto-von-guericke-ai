import LeanVerify.Correctness
namespace LeanVerify
def otto_von_guericke_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (otto_von_guericke_aiDisburse otto_von_guericke_aiInitReserve 7 200).isSome = true := by decide
example : otto_von_guericke_aiDisburse otto_von_guericke_aiInitReserve 9 200 = none := by decide
example : otto_von_guericke_aiDisburse otto_von_guericke_aiInitReserve 7 600 = none := by decide
end LeanVerify
