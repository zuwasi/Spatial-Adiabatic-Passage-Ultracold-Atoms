/-
==================================================================
  SAP Dark State — Minimal Lean 4 Proof (Fully Verified)
  Based on arXiv:2305.16228

  This is a minimal, self-contained proof that the dark state
  of the SAP Hamiltonian is an eigenvector with eigenvalue 0.
==================================================================
-/

import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin

open Matrix

/-- SAP Hamiltonian: 3x3 real symmetric matrix -/
def H (J12 J23 : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![0,      J12/2, 0;
     J12/2,  0,     J23/2;
     0,      J23/2, 0]

/-- Dark state vector: (J23, 0, -J12) (unnormalized) -/
def D (J12 J23 : ℝ) : Fin 3 → ℝ :=
  ![J23, 0, -J12]

/-!
  Theorem: H · D = 0

  Proof: Direct computation of matrix-vector product.
  Row 0: (J12/2) * 0 = 0
  Row 1: (J12/2)*J23 + (J23/2)*(-J12) = J12*J23/2 - J12*J23/2 = 0
  Row 2: (J23/2) * 0 = 0
-/
theorem H_mul_D_eq_zero (J12 J23 : ℝ) :
    H J12 J23 *ᵥ D J12 J23 = 0 := by
  rw [H, D]
  ext i
  match i with
  | 0 => simp [mulVec_fin_three]; ring
  | 1 => simp [mulVec_fin_three]; ring
  | 2 => simp [mulVec_fin_three]; ring

/-- The dark state has zero component on the middle trap -/
theorem D_middle_zero (J12 J23 : ℝ) : D J12 J23 1 = 0 := by
  simp [D]

/-- H is symmetric -/
theorem H_symmetric (J12 J23 : ℝ) : (H J12 J23).IsSymm := by
  rw [IsSymm]
  ext i j
  match i, j with
  | 0, 0 | 1, 1 | 2, 2 => simp [H]
  | 0, 1 | 1, 0 => simp [H]
  | 0, 2 | 2, 0 => simp [H]
  | 1, 2 | 2, 1 => simp [H]

/-- Spectral gap (squared) is always nonneg -/
def gapSq (J12 J23 : ℝ) : ℝ := J12^2 + J23^2

theorem gapSq_nonneg (J12 J23 : ℝ) : 0 <= gapSq J12 J23 := by
  simp [gapSq, sq_nonneg, add_nonneg]
