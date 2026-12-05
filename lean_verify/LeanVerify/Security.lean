import LeanVerify.Invariants
namespace LeanVerify
theorem kaushaltrust_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : kaushaltrust_aiExecute st n c sig = none := by
  simp [kaushaltrust_aiExecute, hP]

theorem kaushaltrust_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    kaushaltrust_aiExecute st n c false = none := by
  simp [kaushaltrust_aiExecute]

theorem kaushaltrust_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : kaushaltrust_aiExecute st n c sig = none := by
  unfold kaushaltrust_aiExecute
  rw [hSeen]
  simp
end LeanVerify
