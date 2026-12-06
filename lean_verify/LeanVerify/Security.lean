import LeanVerify.Invariants
namespace LeanVerify
theorem surakshaledger_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : surakshaledger_aiExecute st n c sig = none := by
  simp [surakshaledger_aiExecute, hP]

theorem surakshaledger_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    surakshaledger_aiExecute st n c false = none := by
  simp [surakshaledger_aiExecute]

theorem surakshaledger_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : surakshaledger_aiExecute st n c sig = none := by
  unfold surakshaledger_aiExecute
  rw [hSeen]
  simp
end LeanVerify
