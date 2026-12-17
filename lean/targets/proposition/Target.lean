import Mathlib

open EuclideanGeometry

abbrev Erdos506Plane := EuclideanSpace ℝ (Fin 2)

noncomputable def erdos506CircleCount (P : Set Erdos506Plane) : ℕ :=
  Set.ncard {circle : Sphere Erdos506Plane |
    3 ≤ {p : Erdos506Plane | p ∈ P ∧ p ∈ circle}.ncard}

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    IsLeast {k : ℕ | ∃ P : Finset Erdos506Plane,
      P.card = n ∧ ¬ Cospherical (P : Set Erdos506Plane) ∧
      erdos506CircleCount (P : Set Erdos506Plane) = k} 0
