import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.LinearAlgebra.Matrix.PosDef

open Matrix Finset

/-- The determinantal polynomial in the setting of Theorem 2.3, arXiv:2207.07603v2, p. 9. -/
noncomputable def AbdesselamPGG.P {n q : ℕ} (A : Fin n → Matrix (Fin q) (Fin q) ℝ)
    (x : Fin n → ℝ) : ℝ := (∑ j, x j • A j).det

/-- A natural multi-index is even when its integer cast lies in the kernel of the parity
homomorphism (arXiv:2207.07603v2, p. 5). -/
def AbdesselamPGG.evenIndex {n L : ℕ} (ρ : (Fin n → ℤ) →+ (Fin L → ZMod 2))
    (a : Fin n → ℕ) : Prop := ρ (fun j => (a j : ℤ)) = 0

/-- The PGG sum of Theorem 2.3 with exponent `η`. The binary vector `α` indexes each pair
`α + β = 1` exactly once, with `β_i = 1 - α_i`. -/
noncomputable def AbdesselamPGG.pggSum {n q L m : ℕ}
    (A : Fin n → Matrix (Fin q) (Fin q) ℝ)
    (ρ : (Fin n → ℤ) →+ (Fin L → ZMod 2)) (V : Fin m → Fin n → ℕ)
    (ε : Fin m → ℤ) (u : Fin n → ℕ) (η : ℝ) : ℝ := by
  classical
  exact ∑ α : Fin m → Fin 2,
    (if AbdesselamPGG.evenIndex ρ (Matrix.vecMul (fun i => (α i).val) V) then 1 else 0 : ℝ) *
    (∏ i, (ε i : ℝ) ^ (1 - (α i).val)) *
    (AbdesselamPGG.P A (fun j => ((u j + Matrix.vecMul (fun i => (α i).val) V j : ℕ) : ℝ))) ^ (-η) *
    (AbdesselamPGG.P A (fun j => ((u j + Matrix.vecMul (fun i => 1 - (α i).val) V j : ℕ) : ℝ))) ^ (-η)

/-- Problem 3 asks whether all the PGG inequalities of Theorem 2.3 remain valid for every
positive real exponent, with the same matrix, parity, sign and padding hypotheses. -/
def wishpool_target_prop : Prop :=
  ∀ η : ℝ, 0 < η → ∀ (n q L : ℕ) (A : Fin n → Matrix (Fin q) (Fin q) ℝ)
    (ρ : (Fin n → ℤ) →+ (Fin L → ZMod 2)),
    0 < q → (∀ j, (A j).PosSemidef) → (∑ j, A j).PosDef →
    ∀ (m : ℕ) (V : Fin m → Fin n → ℕ) (ε : Fin m → ℤ) (u : Fin n → ℕ),
      AbdesselamPGG.evenIndex ρ (Matrix.vecMul (fun _ => 1) V) → (∀ i, ε i = 1 ∨ ε i = -1) →
      (∀ j, 0 < u j) → AbdesselamPGG.evenIndex ρ u → 0 ≤ AbdesselamPGG.pggSum A ρ V ε u η
