-- trureturing-ref: 6249a973776f791ad37508d19405cdb8bb8b7b9a
import Target
import D5.S3.Quantum.Matrix.StolarskyMean.Result

open D5.S3.Quantum.Matrix.StolarskyMean

theorem wishpool_solution : wishpool_target_prop := by
  change
    (∀ γ : ℝ, 2 ≤ γ → ∀ (n : ℕ) (a : Fin (n + 1) → ℝ),
      (∀ i, 0 < a i) → Defs.InClassA (Defs.stolarskyMatrix γ a)) ∧
    (∀ γ : ℝ, 0 ≤ γ → γ < 2 → ∃ (n : ℕ) (a : Fin (n + 1) → ℝ),
      (∀ i, 0 < a i) ∧ ¬ Defs.InClassA (Defs.stolarskyMatrix γ a))
  constructor
  · exact Result.result.1
  · intro γ hγ hγ2
    obtain ⟨z, _, hcount⟩ := ThreePoint.exists_threePoint hγ hγ2
    refine ⟨2, ![Real.exp (-2 * z), 1, Real.exp (2 * z)], ?_, ?_⟩
    · intro i
      fin_cases i <;> simp [Real.exp_pos]
    · intro hA
      rw [hA.2] at hcount
      omega
