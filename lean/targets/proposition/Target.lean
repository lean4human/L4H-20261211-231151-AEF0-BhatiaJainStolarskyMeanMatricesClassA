import Mathlib

def wishpool_target_prop : Prop :=
  let stolarsky (γ a b : ℝ) : ℝ :=
    if a = b then a
    else if γ = 0 then (a - b) / (Real.log a - Real.log b)
    else if γ = 1 then Real.exp ((a * Real.log a - b * Real.log b) / (a - b) - 1)
    else ((a ^ γ - b ^ γ) / (γ * (a - b))) ^ (1 / (γ - 1))
  let stolarskyMatrix (γ : ℝ) (n : ℕ) (a : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
    fun i j => stolarsky γ (a i) (a j)
  let numPosEig (n : ℕ) (M : Matrix (Fin n) (Fin n) ℝ) : ℕ :=
    if h : M.IsHermitian then
      (Finset.univ.filter fun i => 0 < h.eigenvalues i).card
    else 0
  let inClassA (n : ℕ) (M : Matrix (Fin n) (Fin n) ℝ) : Prop :=
    (∀ i j, 0 < M i j) ∧ numPosEig n M = 1
  (∀ γ : ℝ, 2 ≤ γ → ∀ (n : ℕ) (a : Fin (n + 1) → ℝ),
    (∀ i, 0 < a i) → inClassA (n + 1) (stolarskyMatrix γ (n + 1) a)) ∧
  (∀ γ : ℝ, 0 ≤ γ → γ < 2 → ∃ (n : ℕ) (a : Fin (n + 1) → ℝ),
    (∀ i, 0 < a i) ∧ ¬ inClassA (n + 1) (stolarskyMatrix γ (n + 1) a))
