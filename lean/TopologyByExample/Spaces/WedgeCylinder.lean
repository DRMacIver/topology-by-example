/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
import TopologyByExample.Operators.RegularAttachments
import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.CompactRetractLayers
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# The cylinder on the wedge with Sierpiński space

The extra interval specializes pointwise to the vertical interval at
the point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open WedgeAt

private theorem basepoint_eq_false (h : HasClosedPoint Prop) :
    ClosedPointWedge.canonicalBasepoint h = False := by
  have hc := ClosedPointWedge.isClosed_canonicalBasepoint h
  apply eq_false
  intro ht
  have hs : True ⤳ False := by rw [Specializes, nhds_false]; exact le_top
  rw [eq_true ht] at hc
  exact (Eq.mp (hs.mem_closed hc (mem_singleton True)).symm True.intro)

/-- No point of the interval is isolated, so the attached point has a
regular open singleton neighbourhood. -/
theorem interval_sierpinski_semiregular :
    SemiregularSpace (ClosedPointWedge unitInterval Prop) := by
  let : HasClosedPoint unitInterval := hasClosedPoint_of_t1Space
  let h : HasClosedPoint Prop := hasClosedPoint_of_compactSpace_t0Space
  apply (Homeomorph.semiregularSpace_iff ClosedPointWedge.equivWedgeAt).mpr
  rw [basepoint_eq_false h]
  exact WedgeAt.semiregular_sierpinski _ (not_isOpen_singleton _)

private theorem pair {X Y : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] [CompactSpace Y] (a : X) (hf : IsClosed {False}) :
    CompactOpenHomeoGroup (WedgeAt X Prop a False × Y) := by
  let i : X × Y → WedgeAt X Prop a False × Y := Prod.map inl id
  let j : Y → WedgeAt X Prop a False × Y := fun y ↦ (inr True, y)
  let r : WedgeAt X Prop a False × Y → X × Y := Prod.map retractLeft id
  have hi : IsClosedEmbedding i := (isClosedEmbedding_inl hf).prodMap IsClosedEmbedding.id
  have hj : IsEmbedding j :=
    .of_comp (continuous_const.prodMk continuous_id) continuous_snd .id
  have hr : Continuous r := (continuous_retractLeft.comp continuous_fst).prodMk continuous_snd
  have cases' (z : WedgeAt X Prop a False) :
      z ∈ range inl ∨ z = inr True := by
    have hz : z ∈ range inl ∪ range inr := by
      rw [WedgeAt.range_inl_union_range_inr]
      trivial
    rcases hz with h | ⟨p, rfl⟩
    · exact .inl h
    by_cases ht : p
    · exact .inr (congrArg inr (eq_true ht))
    · exact .inl ⟨a, inl_eq_inr_iff.mpr ⟨rfl, eq_false ht⟩⟩
  have hc : range j = (range i)ᶜ := by
    ext ⟨z, y⟩
    constructor
    · rintro ⟨u, h⟩ ⟨⟨x, v⟩, h'⟩
      have he := (inl_eq_inr_iff.mp (congrArg Prod.fst (h'.trans h.symm))).2
      exact (Eq.mp he True.intro)
    intro h
    rcases cases' z with ⟨x, rfl⟩ | rfl
    · exact (h ⟨(x, y), rfl⟩).elim
    exact ⟨y, rfl⟩
  refine (coherent_compactOpen_of_layers hi hj hc hr ?_ ?_ ?_).2
  · rintro ⟨x, y⟩
    simp [i, r]
  · intro u v h
    exact congrArg Prod.snd h
  rintro ⟨z, y⟩
  rcases cases' z with ⟨x, rfl⟩ | rfl
  · change (inl (x₀ := a) (y₀ := False) x, y) ⤳ (inl (retractLeft (i (x, y)).1), y)
    unfold i
    simp only [Prod.map_fst, retractLeft_inl]
    exact specializes_rfl
  have hs : True ⤳ False := by rw [Specializes, nhds_false]; exact le_top
  simpa [i, r] using (hs.map (continuous_inr (X := X) (x₀ := a) (y₀ := False))).prod
    (specializes_refl y)

/-- The compact-open group property for the cylinder on a Sierpiński wedge. -/
theorem wedge_sierpinski_prod_compactOpen (X Y : Type) [TopologicalSpace X]
    [T2Space X] [CompactSpace X] [Nonempty X] [TopologicalSpace Y] [T2Space Y] [CompactSpace Y] :
    CompactOpenHomeoGroup (ClosedPointWedge X Prop × Y) := by
  let : HasClosedPoint X := hasClosedPoint_of_t1Space
  let h : HasClosedPoint Prop := hasClosedPoint_of_compactSpace_t0Space
  have hc := ClosedPointWedge.isClosed_canonicalBasepoint h
  apply (Homeomorph.compactOpenHomeoGroup_iff
    (ClosedPointWedge.equivWedgeAt.prodCongr (Homeomorph.refl Y))).mpr
  rw [basepoint_eq_false h] at hc ⊢
  exact pair _ hc

end TopologyByExample
