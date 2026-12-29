/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWPointedContraction
import TopologyByExample.Theorems.WedgeHSpaceSummand

/-!
# H-space structures on compact CW summands

A union of two closed subspaces meeting in a single point is a wedge.
For compact CW summands, the intersection point has an open neighbourhood
contracting to it in each summand. Thus no condition on its position
in the two cell structures is needed when transferring the multiplication.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample

namespace WedgeAt

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Each compact CW summand of a path-connected wedge inherits the H-space property. -/
theorem cw_summands [CWComplexSpace X] [CWComplexSpace Y] [CompactSpace X]
    [CompactSpace Y] {x : X} {y : Y} [PathConnectedSpace X] [PathConnectedSpace Y]
    (h : AdmitsHSpaceStructure (WedgeAt X Y x y)) :
    AdmitsHSpaceStructure X ∧ AdmitsHSpaceStructure Y := by
  have : T2Space X := CWComplexSpace.t2
  have : T2Space Y := CWComplexSpace.t2
  obtain ⟨A, hA, hx, ⟨cA⟩⟩ := CWComplexes.exists_pointedContraction X x
  obtain ⟨B, hB, hy, ⟨cB⟩⟩ := CWComplexes.exists_pointedContraction Y y
  exact ⟨admitsHSpaceStructure_left hA hx cA h,
    admitsHSpaceStructure_left hB hy cB ((Homeomorph.admitsHSpaceStructure_iff
      swapHomeomorph).mp h)⟩

/-- A compact Hausdorff space covered by two closed sets that meet at one
point is their wedge, with the shared point as basepoint. -/
def ofClosedCover [T2Space X] [CompactSpace X] {A B : Set X} (ha : IsClosed A)
    (hb : IsClosed B) (hc : A ∪ B = univ) {x : X} (hx : x ∈ A) (hy : x ∈ B)
    (hi : ∀ z ∈ A, z ∈ B → z = x) : WedgeAt A B ⟨x, hx⟩ ⟨x, hy⟩ ≃ₜ X := by
  let a : A := ⟨x, hx⟩
  let b : B := ⟨x, hy⟩
  let W := WedgeAt A B a b
  let p : W → X := paste Subtype.val Subtype.val
  have hp : Continuous p := continuous_paste continuous_subtypeVal continuous_subtypeVal rfl
  have hu (z : W) : (∃ l, inl l = z) ∨ ∃ r, inr r = z := by
    change z ∈ range inl ∪ range inr
    rw [range_inl_union_range_inr]
    trivial
  have hi' (l : A) (r : B) (h : p (inl l) = p (inr r)) : (inl l : W) = inr r := by
    have hv : l.val = r.val := (paste_inl _ _ _).symm.trans
      (h.trans (paste_inr _ _ (show a.val = b.val from rfl) r))
    have he := hi _ l.property (hv.symm ▸ r.property)
    exact inl_eq_inr_iff.mpr ⟨Subtype.ext he, Subtype.ext (hv.symm.trans he)⟩
  have hinj : Function.Injective p := by
    intro z w h
    rcases hu z with ⟨l, rfl⟩ | ⟨r, rfl⟩ <;> rcases hu w with ⟨l', rfl⟩ | ⟨r', rfl⟩
    · simp only [p, paste_inl] at h
      exact congrArg inl (Subtype.ext h)
    · exact hi' l r' h
    · exact (hi' l' r h.symm).symm
    · simp only [p, paste_inr _ _ (show a.val = b.val from rfl)] at h
      exact congrArg inr (Subtype.ext h)
  have hsur : Function.Surjective p := by
    intro z
    have hm : z ∈ A ∪ B := hc.symm ▸ mem_univ z
    rcases hm with hl | hr
    · exact ⟨inl ⟨z, hl⟩, paste_inl _ _ _⟩
    exact ⟨inr ⟨z, hr⟩, paste_inr _ _ (show a.val = b.val from rfl) _⟩
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  have : CompactSpace B := isCompact_iff_compactSpace.mp hb.isCompact
  have : CompactSpace W := by
    constructor
    rw [← range_inl_union_range_inr (x₀ := a) (y₀ := b)]
    exact (isCompact_range continuous_inl).union (isCompact_range continuous_inr)
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective p ⟨hinj, hsur⟩) hp

end WedgeAt

end TopologyByExample
