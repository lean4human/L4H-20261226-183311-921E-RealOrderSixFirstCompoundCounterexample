import Mathlib.Analysis.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Permanent

open scoped BigOperators

/-- The first weighted permanental compound. -/
noncomputable def bapatSunderFirstCompound (A : Matrix (Fin 6) (Fin 6) ℝ) :
    Matrix (Fin 6) (Fin 6) ℝ :=
  Matrix.of fun i j => A i j * (A.submatrix i.succAbove j.succAbove).permanent

/-- Lavi, Hexagon 2612.07578v2, §5, second Bapat–Sunder question. -/
def wishpool_target_prop : Prop :=
  ∃ (A : Matrix (Fin 6) (Fin 6) ℝ) (x : Fin 6 → ℝ),
    A.PosSemidef ∧
    (∑ i, ∑ j, x i * bapatSunderFirstCompound A i j * x j) >
      A.permanent * ∑ i, (x i) ^ 2
