public theorem weakBSD_forall (E : WeierstrassCurve ℚ) [E.IsElliptic] [AddGroup.FG E.toAffine.Point]
    (L : ℂ → ℂ) (hL : Meromorphic L) (hLs : ∀ s : ℂ, 3 / 2 < s.re → L s = E.LSeries s) :
    meromorphicOrderAt L 1 = AddCommGroup.freeRank E.toAffine.Point :=
  order_eq_freeRank E (WeierstrassCurve.Affine.Rat.weakBSD E) hL hLs

