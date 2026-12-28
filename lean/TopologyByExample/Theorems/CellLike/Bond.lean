/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CarriedPoly
public import TopologyByExample.Theorems.CellLike.FineRefinement

/-!
# Bonding maps between consecutive polyhedral stages

Subdivide the new complex. Use the actual subdivision for
the map between full realizations and its last-vertex
approximation to map the three-dimensional skeleton to the
two-dimensional skeleton. The resulting values lie in a
common face.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- Data connecting two stages of the inverse system. -/
structure Bond (Q P : Type) [PartialOrder Q] [Fintype Q] [PartialOrder P] [Fintype P] where
  /-- The map of geometric realizations. -/
  a : Poly Q → Poly P
  /-- The map to the two-skeleton, used only on the three-skeleton. -/
  b : Poly Q → Poly P
  /-- A monotone approximation to the map a. -/
  order : Q →o P
  bary : Bary a
  inside : ∀ x, support (Realization.map order x) ⊆ support (a x)
  cont : ContinuousOn b (skel Q 4)
  mem : ∀ x ∈ skel Q 4, b x ∈ skel P 3
  common : ∀ x ∈ skel Q 4, Common (a x) (b x)

namespace Bond

/-- Bound on the images of all closed vertex stars. -/
def Small (B : Bond Q P) (d : ℝ) : Prop :=
  ∀ p : Q, ∀ x ∈ star p, ∀ y ∈ star p, gap (B.a x) (B.a y) < d

variable {D : TriangleStep P R} {f : Weights R → Weights P}

/-- Combine a triangle step and a subdivision of its source. -/
def make (h : D.Carried 4 f) (E : Refinement Q R) : Bond Q P where
  a := Realization.map D.map ∘ E.homeo
  b := h.geom ∘ Realization.map E.order
  order := D.map.comp E.order
  bary := (Bary.order D.map).comp E.bary
  inside := by
    intro x
    rw [Realization.map_comp]
    exact support_order_mono _ (E.inside _)
  cont := h.continuous_geom.comp (Realization.map E.order).continuous.continuousOn
    fun _ hx ↦ order_skel _ hx
  mem := fun _ hx ↦ h.geom_mem (order_skel _ hx)
  common := fun _ hx ↦ h.together (order_skel _ hx) (E.inside _)

theorem small_make (h : D.Carried 4 f) (E : Refinement Q R) {d : ℝ}
    (he : ∀ p : Q, ∀ x ∈ star p, ∀ y ∈ star p, gap (E.homeo x) (E.homeo y) < d) :
    (make h E).Small d :=
  fun p x hx y hy ↦ ((Bary.order D.map).nonexpanding _ _).trans_lt (he p x hx y hy)

end Bond

end Poly

end TopologyByExample.CellLike
