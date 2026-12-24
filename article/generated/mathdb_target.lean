def HasMeromorphicContinuation {K : Type*} [Field K] [NumberField K] (E : WeierstrassCurve K)
    (L : ℂ → ℂ) : Prop :=
  Meromorphic L ∧ ∀ s : ℂ, 3 / 2 < s.re → L s = E.LSeries s

/-- The weak Birch and Swinnerton-Dyer conjecture for a number field `K`: for every elliptic
curve `E` over `K`, a meromorphic continuation of its L-series has order `rank E(K)` at `s = 1`.
The rank is `AddCommGroup.freeRank`, which needs `E(K)` finitely generated; that is the
Mordell–Weil theorem, which Mathlib does not have, so it appears as a hypothesis. -/
def Weak (K : Type*) [Field K] [NumberField K] [DecidableEq K] : Prop :=
  ∀ (E : WeierstrassCurve K) [E.IsElliptic] [AddGroup.FG E.toAffine.Point] (L : ℂ → ℂ),
    HasMeromorphicContinuation E L →
      meromorphicOrderAt L 1 = AddCommGroup.freeRank E.toAffine.Point

/-- The weak Birch and Swinnerton-Dyer conjecture over `ℚ`, a Clay Millennium Prize problem. -/
abbrev Target : Prop :=
  Weak ℚ

