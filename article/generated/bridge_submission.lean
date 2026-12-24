namespace Submission

theorem solution : Problem.Target := by
  unfold Problem.Target Problem.Weak
  intro E _ _ L hL
  exact BSDBridge.weakBSD_forall E L hL.1 hL.2

end Submission
