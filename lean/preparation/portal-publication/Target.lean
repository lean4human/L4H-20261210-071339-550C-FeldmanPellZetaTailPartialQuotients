import Mathlib

open scoped BigOperators

/-- Feldman's companion Pell numbers. -/
def feldmanCompanionPell : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | n + 2 => 2 * feldmanCompanionPell (n + 1) + feldmanCompanionPell n

def feldmanPellIndex (k : ℕ) : ℕ :=
  (feldmanCompanionPell (2 * k + 1) - 1) / 2

noncomputable def feldmanZetaTailSqrt (N : ℕ) : ℝ :=
  Real.sqrt (((riemannZeta 3).re - ∑ j ∈ Finset.Icc 1 N, 1 / ((j : ℝ) ^ 3)) / 2)

/-- The first two positive-index partial quotients in Feldman's Open Problem 1. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    let cf := GenContFract.of (feldmanZetaTailSqrt (feldmanPellIndex k))
    cf.s.get? 0 = some ⟨1, (feldmanCompanionPell (2 * k + 1) : ℝ)⟩ ∧
      cf.s.get? 1 = some ⟨1, 2 * (feldmanCompanionPell (2 * k + 1) : ℝ)⟩
