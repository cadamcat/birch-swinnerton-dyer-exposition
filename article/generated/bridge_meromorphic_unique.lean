theorem eventuallyEq_of_eqOn_halfPlane {f g : ℂ → ℂ} (hf : Meromorphic f) (hg : Meromorphic g) (σ : ℝ)
    (h : ∀ s : ℂ, σ < s.re → f s = g s) (x : ℂ) : f =ᶠ[𝓝[≠] x] g := by
  have hsub : Meromorphic (f - g) := hf.sub hg
  have hre : σ < (((σ + 1 : ℝ) : ℂ)).re := by
    rw [Complex.ofReal_re]
    exact lt_add_one σ
  have hev : ∀ᶠ s in 𝓝 (((σ + 1 : ℝ) : ℂ)), σ < s.re :=
    (Complex.continuous_re.tendsto _).eventually_const_lt hre
  have htop : meromorphicOrderAt (f - g) (((σ + 1 : ℝ) : ℂ)) = ⊤ := by
    rw [meromorphicOrderAt_eq_top_iff]
    exact (hev.filter_mono nhdsWithin_le_nhds).mono fun s hs => sub_eq_zero.mpr (h s hs)
  have key : meromorphicOrderAt (f - g) x = ⊤ := by
    by_contra hx
    exact hsub.exists_meromorphicOrderAt_ne_top_iff_forall.mp ⟨x, hx⟩ _ htop
  exact (meromorphicOrderAt_eq_top_iff.mp key).mono fun s hs => sub_eq_zero.mp hs
