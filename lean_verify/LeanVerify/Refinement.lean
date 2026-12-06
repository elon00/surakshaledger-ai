import LeanVerify.Correctness
namespace LeanVerify
def surakshaledger_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (surakshaledger_aiExecute surakshaledger_aiInitNode 101 5 true).isSome = true := by decide
example : surakshaledger_aiExecute surakshaledger_aiInitNode 101 5 false = none := by decide
example : surakshaledger_aiExecute { surakshaledger_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
