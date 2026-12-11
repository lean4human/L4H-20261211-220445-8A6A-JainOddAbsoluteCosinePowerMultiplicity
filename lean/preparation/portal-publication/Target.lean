import Mathlib

def wishpool_target_prop : Prop := (
∀ (m : ℕ) (r μ : ℝ), 1 ≤ m → 0 < r →
  let θ : ℝ := Real.pi / (2 * (m : ℝ) + 1)
  let A : Matrix (Fin (2 * m + 1)) (Fin (2 * m + 1)) ℝ :=
    fun a b => abs (Real.cos ((((a : ℕ) : ℝ) - ((b : ℕ) : ℝ)) * θ)) ^ r
  let top : ℝ := 1 + 2 * Finset.sum (Finset.Icc 1 m)
    (fun l => Real.cos ((l : ℝ) * θ) ^ r)
  A.charpoly.IsRoot μ → μ ≠ 0 → μ ≠ top → A.charpoly.rootMultiplicity μ = 2

)
