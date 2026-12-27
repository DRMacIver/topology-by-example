/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SphereTogether

/-!
# Moving the obstruction along joint labellings

For comparable labellings with a common missing ordinal on
each flag, the simplicial interpolation stays in the boundary.
Comparison with their pointwise maximum removes the order
hypothesis.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Sphere

variable {P Q : Type} [PartialOrder P] [PartialOrder Q] {m : ℕ}

namespace Together

variable {a b : P →o Fin (m + 2)} {T : Adams.Tower m}

theorem interpolate (h : Together a b) (e : a ≤ b) {k : SimplexCategoryᵒᵖ}
    (t : Vtx k →o Fin 2) (x : Vtx k →o P) :
    ∃ j, ∀ i, Flags.interpolate a b e t x i ≠ j := by
  obtain ⟨j, hj⟩ := h k x
  refine ⟨j, fun i ↦ ?_⟩
  change (if t i = 0 then a (x i) else b (x i)) ≠ j
  split
  · exact (hj i).1
  · exact (hj i).2

/-- Interpolate inside the sphere. -/
def track (h : Together a b) (e : a ≤ b) : Track h.left.build h.right.build where
  hom :=
    { app k := ↾fun z ↦ missing (k := k)
        (Flags.interpolate a b e (SSet.stdSimplex.objEquiv z.1).toOrderHom z.2)
        (h.interpolate e _ _)
      naturality _ _ _ := rfl }
  start := rfl
  finish := rfl

theorem move (h : Together a b) (hm : 2 ≤ m) (hf : T.Essential h.left.build) :
    T.Essential h.right.build := by
  have hs := hf.move hm (h.sup_left.track le_sup_left)
  have hz : Moves T.target := fun _ ↦ T.point_simplex hm _ _
  obtain ⟨w⟩ := Track.reverse hz ((h.sup_right.track le_sup_right).post T.sphere.desc)
  rintro ⟨v⟩
  exact hs (Track.compose hz w v)

end Together

end Sphere

end TopologyByExample.CellLike
