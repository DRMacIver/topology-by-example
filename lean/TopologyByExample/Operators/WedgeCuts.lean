/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeCutPoint
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.CountableCompactSubsets
import TopologyByExample.Theorems.LeafBundle025

/-!
# Cuts and compact subsets of wedges

Collapsing one summand leaves single-point fibres away from the wedge point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem cut_of_single_fibre {r : X → Y} (hr : Continuous r) (hs : Surjective r)
    {x : X} {y : Y} (hf : r ⁻¹' {y} = {x}) (hy : ¬IsPreconnected ({y}ᶜ : Set Y)) :
    ¬IsPreconnected ({x}ᶜ : Set X) := by
  intro h
  apply hy
  rw [← hf, ← preimage_compl] at h
  simpa only [image_preimage_eq _ hs] using h.image _ hr.continuousOn

/-- If each summand is connected and its only possible non-cut point is the
chosen closed point, every point of the wedge is a cut point. -/
theorem WedgeAt.cutPointSpace {a : X} {b : Y} [Nontrivial X] [Nontrivial Y]
    [PreconnectedSpace X] [PreconnectedSpace Y] (ha : IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set Y)) (hx : ∀ x ≠ a, ¬IsPreconnected ({x}ᶜ : Set X))
    (hy : ∀ y ≠ b, ¬IsPreconnected ({y}ᶜ : Set Y)) : CutPointSpace (WedgeAt X Y a b) where
  toPreconnectedSpace := preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  toNonempty := ⟨glue⟩
  cut := by
    rintro (_ | x | y)
    · exact not_isPreconnected_compl_glue ha hb
    · refine cut_of_single_fibre continuous_retractLeft (fun u ↦ ⟨inl u, retractLeft_inl u⟩)
        ?_ (hx x x.property)
      ext z
      cases z <;> simp [retractLeft, Ne.symm x.property, Subtype.ext_iff]
    · refine cut_of_single_fibre continuous_retractRight (fun u ↦ ⟨inr u, retractRight_inr u⟩)
        ?_ (hy y y.property)
      ext z
      cases z <;> simp [retractRight, Ne.symm y.property, Subtype.ext_iff]

private theorem cut_nontrivial [CutPointSpace X] : Nontrivial X := by
  obtain ⟨p⟩ := (inferInstance : Nonempty X)
  refine not_subsingleton_iff_nontrivial.mp fun h ↦ CutPointSpace.cut p ?_
  have he : ({p}ᶜ : Set X) = ∅ := eq_empty_iff_forall_notMem.mpr fun x hx ↦ hx (h.elim x p)
  rw [he]
  exact isPreconnected_empty

/-- The closed-point wedge preserves the cut-point property. -/
theorem ClosedPointWedge.cutPointSpace [CutPointSpace X] [CutPointSpace Y] :
    CutPointSpace (ClosedPointWedge X Y) := by
  have hx : HasClosedPoint X := CutPointSpace.hasClosedPoint
  have hy : HasClosedPoint Y := CutPointSpace.hasClosedPoint
  have : Nontrivial X := cut_nontrivial
  have : Nontrivial Y := cut_nontrivial
  apply (Homeomorph.cutPointSpace_iff ClosedPointWedge.equivWedgeAt).mpr
  exact WedgeAt.cutPointSpace (ClosedPointWedge.isClosed_canonicalBasepoint hx)
    (ClosedPointWedge.isClosed_canonicalBasepoint hy) (fun x _ ↦ CutPointSpace.cut x)
    (fun y _ ↦ CutPointSpace.cut y)

universe u

/-- Countability of compact subsets is equivalent to the same condition
on both members of a two-set closed cover. -/
theorem Factors.ClosedCover.compactSetsCountable_iff {A B Z : Type u}
    [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace Z]
    (c : Factors.ClosedCover A B Z) :
    CompactSetsCountable Z ↔ CompactSetsCountable A ∧ CompactSetsCountable B := by
  refine ⟨fun h ↦ ⟨h.of_injective c.left.continuous c.left.injective,
      h.of_injective c.right.continuous c.right.injective⟩, ?_⟩
  rintro ⟨ha, hb⟩ K hk
  rw [c.split K]
  exact ((ha _ (c.left.isCompact_preimage hk)).image _).union
    ((hb _ (c.right.isCompact_preimage hk)).image _)

end TopologyByExample
