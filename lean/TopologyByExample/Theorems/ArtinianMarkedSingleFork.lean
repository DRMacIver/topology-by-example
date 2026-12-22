/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianForkProducts

/-!
# A single fork on a rigid product

The tips of the two arms are the only closed points. They share a
generisation, and any cut needed can be taken away from the tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open TopologyByExample.MarkedFibres.InfiniteBase (HasIsolatedCut)

namespace TopologyByExample.ChainAttachment

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

/-- A rigid extension with two closed points and an optional cut when
the product is preconnected. Both closed points share a generisation. -/
theorem single_fork [Finite F] [T0Space F] [Nonempty F] [T0Space Y]
    [Infinite Y] [ArtinianSpace Y] [RigidSpace (F × Y)]
    (m : Fin 3) (hm : m < ⊤) (hk : ¬HasCutPoint (F × Y))
    (hn : ¬HasClosedPoint Y) (hg : HasGenericPoint Y)
    (hu : UltraconnectedSpace Y ∨ ¬DimAtMostOneSpace (F × Y)) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, Agreement E (F × Y) ∧
      (∃ d e z : E, d ≠ e ∧ z ⤳ d ∧ z ⤳ e ∧
        ∀ x : E, IsClosed ({x} : Set E) ↔ x = d ∨ x = e) ∧
      ¬ CollectionwiseHausdorffSpace E ∧ ¬ PseudonormalSpace E ∧ ¬ ExtremallyDisconnected E ∧
      (HasCutPoint E ↔ PreconnectedSpace (F × Y) ∧ m = 0) ∧
      (HasCutPoint E → HasIsolatedCut E) ∧
      (DimAtMostOneSpace E ↔ DimAtMostOneSpace (F × Y)) := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  obtain ⟨i⟩ := finite_closed_nonempty (F := F)
  obtain ⟨b, hb⟩ := hg.out
  let a : PUnit.{u+1} → F × Y := fun _ ↦ mark b i
  let E := ForkArms.Space a m
  have hc : ¬HasClosedPoint (F × Y) := product_no_closed hn
  have hr : Agreement E (F × Y) :=
    ForkArms.agreement hc hm (fun _ _ _ ↦ Subsingleton.elim _ _)
      fun f ↦ ⟨Equiv.refl _, fun j ↦ DFunLike.congr_fun (RigidSpace.out f) (a j)⟩
  refine ⟨E, inferInstance, hr, ?_, ForkArms.not_collectionwise hc hm, not_pseudonormal hm,
    ForkArms.not_extremal, ?_, ?_, ?_⟩
  · have he := ForkArms.common (a := a) (m := m) PUnit.unit
    refine ⟨old (arm PUnit.unit 3), arm PUnit.unit 2, arm PUnit.unit 0,
      by simp, he.1, he.2, fun x ↦ ?_⟩
    rw [ForkArms.closed_iff hc hm]
    constructor
    · rintro (⟨⟨⟩, h⟩ | ⟨⟨⟩, h⟩)
      · exact Or.inl h
      exact Or.inr h
    exact Or.imp (fun h ↦ ⟨PUnit.unit, h⟩) (fun h ↦ ⟨PUnit.unit, h⟩)
  · constructor
    · intro h
      have := hr.algebraic.connected.mp h.toPreconnectedSpace
      exact ⟨this, (ForkArms.has_cut_iff hc hk).mp h⟩
    rintro ⟨hp, h⟩
    exact (ForkArms.has_cut_iff hc hk).mpr h
  · intro h
    have := hr.algebraic.connected.mp h.toPreconnectedSpace
    exact (ForkArms.isolated hc hk).hasIsolatedCut h
  refine ⟨fun hd ↦ ⟨dimension_restrict ((ForkArms.dimension le_rfl).mp hd.out)⟩,
    fun hd ↦ ?_⟩
  have := hu.resolve_right (not_not.mpr hd)
  exact ⟨(ForkArms.dimension le_rfl).mpr ((dimension_iff_of_marks (a := a)
    (fun j k h ↦ (h (Subsingleton.elim j k)).elim) (fun _ ↦ marks_ultra hb i) le_rfl).mpr hd.out)⟩

end TopologyByExample.ChainAttachment
