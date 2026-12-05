import LeanVerify.Correctness
namespace LeanVerify
def kaushaltrust_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (kaushaltrust_aiExecute kaushaltrust_aiInitNode 101 5 true).isSome = true := by decide
example : kaushaltrust_aiExecute kaushaltrust_aiInitNode 101 5 false = none := by decide
example : kaushaltrust_aiExecute { kaushaltrust_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
