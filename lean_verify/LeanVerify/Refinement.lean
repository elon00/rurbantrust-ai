import LeanVerify.Correctness
namespace LeanVerify
def rurbantrust_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (rurbantrust_aiExecute rurbantrust_aiInitNode 101 5 true).isSome = true := by decide
example : rurbantrust_aiExecute rurbantrust_aiInitNode 101 5 false = none := by decide
example : rurbantrust_aiExecute { rurbantrust_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
