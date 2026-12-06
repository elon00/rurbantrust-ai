import LeanVerify.Invariants
namespace LeanVerify
theorem rurbantrust_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : rurbantrust_aiExecute st n c sig = none := by
  simp [rurbantrust_aiExecute, hP]

theorem rurbantrust_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    rurbantrust_aiExecute st n c false = none := by
  simp [rurbantrust_aiExecute]

theorem rurbantrust_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : rurbantrust_aiExecute st n c sig = none := by
  unfold rurbantrust_aiExecute
  rw [hSeen]
  simp
end LeanVerify
