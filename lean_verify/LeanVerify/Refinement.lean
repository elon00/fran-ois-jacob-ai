import LeanVerify.Correctness
namespace LeanVerify
def fran_ois_jacob_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (fran_ois_jacob_aiDisburse fran_ois_jacob_aiInitReserve 7 200).isSome = true := by decide
example : fran_ois_jacob_aiDisburse fran_ois_jacob_aiInitReserve 9 200 = none := by decide
example : fran_ois_jacob_aiDisburse fran_ois_jacob_aiInitReserve 7 600 = none := by decide
end LeanVerify
