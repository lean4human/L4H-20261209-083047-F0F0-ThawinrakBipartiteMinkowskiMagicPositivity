import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Algebra.Group.Pointwise.Set.BigOperators
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
import Mathlib.SetTheory.Cardinal.NatCard

open scoped BigOperators Pointwise

/-- The convex hull of zero and the coordinate vectors indexed by `I`. -/
def thawinrakTrimmedSimplex {n : ℕ} (I : Finset (Fin n)) : Set (Fin n → ℝ) :=
  convexHull ℝ (insert 0 ((fun j => Pi.single j (1 : ℝ)) '' (I : Set (Fin n))))

/-- The weighted Minkowski sum of the simplices for the left neighborhoods. -/
noncomputable def thawinrakPolytope {m n : ℕ}
    (G : Fin m → Finset (Fin n)) (w : Fin m → ℕ) : Set (Fin n → ℝ) :=
  ∑ i, (w i : ℝ) • thawinrakTrimmedSimplex (G i)

/-- The affine dimension of the polytope. -/
noncomputable def thawinrakDimension {n : ℕ} (P : Set (Fin n → ℝ)) : ℕ :=
  Module.finrank ℝ (affineSpan ℝ P).direction

/-- The lattice-point count in the `t`-th dilate. -/
noncomputable def thawinrakEhrhart {n : ℕ} (P : Set (Fin n → ℝ)) (t : ℕ) : ℕ :=
  Nat.card {z : Fin n → ℤ // (fun j => (z j : ℝ)) ∈ (t : ℝ) • P}

/-- Evaluation of the degree-`d` magic-basis expansion. -/
def thawinrakMagicEval {d : ℕ} (c : Fin (d + 1) → ℚ) (t : ℚ) : ℚ :=
  ∑ i : Fin (d + 1), c i * (t ^ i.val * (1 + t) ^ (d - i.val))

/-- Thawinrak, arXiv:2612.13314v1, Conjecture 6.1 on p. 24. -/
def wishpool_target_prop : Prop :=
  ∀ (m n : ℕ) (G : Fin m → Finset (Fin n)),
    (1 : Fin n → ℝ) ∈ thawinrakPolytope G (fun _ => 1) →
    ∀ (w : Fin m → ℕ), (∀ i, 1 ≤ w i) →
      ∃ c : Fin (thawinrakDimension (thawinrakPolytope G w) + 1) → ℚ,
        (∀ i, 0 ≤ c i) ∧ ∀ t : ℕ,
          thawinrakMagicEval c t = thawinrakEhrhart (thawinrakPolytope G w) t
