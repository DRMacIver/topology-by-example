/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.UrysohnsLemma

/-!
# The fixed-point property and paths in overlaps

If two paths join the same endpoints in the respective members of a two-set open
cover, the fixed-point property forces another such path in the intersection.
Otherwise, interchange the two paths, parametrizing them by a Urysohn function
that separates the endpoints on a closed shrinking of the overlap.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.CWFirstHomology

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The complement of a path component relative to an open set is open. -/
theorem open_diff_component [LocallyPathConnectedSpace X] {U : Set X}
    (hU : IsOpen U) (x : X) : IsOpen (U \ pathComponentIn U x) := by
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦
    mem_of_superset ((hU.pathComponentIn y).mem_nhds (mem_pathComponentIn_self hy.1)) ?_
  intro z hz
  exact ⟨pathComponentIn_subset hz, fun h ↦ hy.2 (JoinedIn.trans h (JoinedIn.symm hz))⟩

/-- The path intersection condition for two-set open covers. -/
def PathOverlap (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ {U V : Set X}, IsOpen U → IsOpen V → U ∪ V = univ →
    ∀ {x y : X}, JoinedIn U x y → JoinedIn V x y → JoinedIn (U ∩ V) x y

variable [T2Space X] [NormalSpace X] [LocallyPathConnectedSpace X] [FixedPointProperty X]

/-- In a two-set open cover, endpoints joinable in both members can be joined in
their intersection. Neither member has to be connected. -/
theorem joinedIn_inter_of_cover {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) {x y : X} (p : JoinedIn U x y) (q : JoinedIn V x y) :
    JoinedIn (U ∩ V) x y := by
  classical
  by_contra h
  have hx : x ∈ U ∩ V := ⟨p.source_mem, q.source_mem⟩
  obtain ⟨α, hα⟩ := p
  obtain ⟨β, hβ⟩ := q
  obtain ⟨W, hW, hw, hw'⟩ := normal_exists_closure_subset hV.isClosed_compl hU
    (by intro z hz; exact (show z ∈ U ∪ V by rw [hUV]; trivial).resolve_right hz)
  let A := closure W ∪ range α
  let B := Wᶜ ∪ range β
  have hA : IsClosed A := isClosed_closure.union (isCompact_range α.continuous).isClosed
  have hB : IsClosed B := hW.isClosed_compl.union (isCompact_range β.continuous).isClosed
  have hAB : A ∪ B = univ := by
    ext z
    by_cases hz : z ∈ W
    · exact iff_of_true (.inl (.inl (subset_closure hz))) trivial
    · exact iff_of_true (.inr (.inl hz)) trivial
  have hs : A ∩ B ⊆ U ∩ V := by
    rintro z ⟨hz, hz'⟩
    refine ⟨hz.elim (fun h ↦ hw' h) (range_subset_iff.mpr hα ·),
      hz'.elim (fun h ↦ by_contra fun hn ↦ h (hw hn)) (range_subset_iff.mpr hβ ·)⟩
  let C := pathComponentIn (U ∩ V) x
  have hC : IsOpen C := (hU.inter hV).pathComponentIn x
  have hD := open_diff_component (hU.inter hV) x
  obtain ⟨f, h0, h1, hI⟩ := exists_continuous_zero_one_of_isClosed
    ((hA.inter hB).sdiff hC) ((hA.inter hB).sdiff hD)
    (disjoint_left.mpr fun z hz hz' ↦ hz'.2 ⟨hs hz.1, hz.2⟩)
  let t : X → I := fun z ↦ ⟨f z, hI z⟩
  have ht : Continuous t := f.continuous.subtype_mk _
  have both : ∀ z ∈ A ∩ B, β (t z) = α (t z) ∧ α (t z) ≠ z := by
    intro z hz
    by_cases hc : z ∈ C
    · have ht1 : t z = 1 := Subtype.ext (h1 ⟨hz, fun hd ↦ hd.2 hc⟩)
      rw [ht1, α.target, β.target]
      exact ⟨rfl, fun e ↦ h (e.symm ▸ hc : y ∈ C)⟩
    · have ht0 : t z = 0 := Subtype.ext (h0 ⟨hz, hc⟩)
      rw [ht0, α.source, β.source]
      exact ⟨rfl, fun e ↦ hc (e ▸ mem_pathComponentIn_self hx)⟩
  let g : X → X := fun z ↦ if z ∈ A then β (t z) else α (t z)
  have ga : EqOn g (β ∘ t) A := fun z hz ↦ ite_eq_left hz
  have gb : EqOn g (α ∘ t) B := by
    intro z hz
    by_cases ha : z ∈ A
    · exact (ga ha).trans (both z ⟨ha, hz⟩).1
    · exact ite_eq_right ha
  have hg : Continuous g := by
    rw [← continuousOn_univ, ← hAB]
    exact ((β.continuous.comp ht).continuousOn.congr ga).union_of_isClosed
      ((α.continuous.comp ht).continuousOn.congr gb) hA hB
  obtain ⟨z, hz⟩ := FixedPointProperty.out g hg
  have hzAB : z ∈ A ∩ B := by
    rcases (show z ∈ A ∪ B by rw [hAB]; trivial) with ha | hb
    · exact ⟨ha, .inr ⟨t z, (ga ha).symm.trans hz⟩⟩
    · exact ⟨.inr ⟨t z, (gb hb).symm.trans hz⟩, hb⟩
  exact (both z hzAB).2 ((gb hzAB.2).symm.trans hz)

end TopologyByExample.CWFirstHomology
