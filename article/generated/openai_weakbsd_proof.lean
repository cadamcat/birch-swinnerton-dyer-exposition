
/-- The **weak Birch and Swinnerton-Dyer conjecture** over `ℚ`, a Clay Millennium Prize Problem. -/
theorem weakBSD : NumberField.WeakBSD E := by
  obtain ⟨hex, hrank⟩ := OAI.NumberTheory.BSD.RADCOM.main E inferInstance
  obtain ⟨L, hL, _⟩ := hex
  obtain ⟨a, ha, hr⟩ := hrank L hL
  refine ⟨L, ⟨fun z => (hL.1.analyticAt z).meromorphicAt, OAI.NumberTheory.BSD.lSeries_eq E hL⟩, ?_⟩
  change Module.rank ℤ E.Point = (a : Cardinal) at hr
  have hf := Module.finrank_eq_of_rank_eq hr
  rw [(hL.1.analyticAt 1).meromorphicOrderAt_eq, ha, ENat.map_natCast, hf]
  rfl

