/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Patches
public import TopologyByExample.Theorems.DendriteC2.Combine
public import TopologyByExample.Theorems.DendriteC2.Low

/-!
# Five-cubes near members meeting the closure of branching

Each finite list of Vietoris tests is met by the unions of pairs from
two continuously varying families. If there is no need to visit a second
component of the upper condition, the two-cube can be placed in the
unused part of the first component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] {x : X} {K : Member X} {O : Set X}

private theorem cover_by_two (h : K.val ⊆ O) (hx : x ∈ K.val) :
    ∃ y ∈ K.val, K.val ⊆ connectedComponentIn O x ∪ connectedComponentIn O y := by
  obtain ⟨A, B, -, ha, -, hb, he⟩ := K.parts
  have hs : A ∪ B ⊆ O := he.symm.subset.trans h
  rcases he.subset hx with hx | hx
  · obtain ⟨y, hy⟩ := hb.nonempty
    exact ⟨y, he.symm.subset (.inr hy), he.subset.trans (union_subset_union
      (ha.isPreconnected.subset_connectedComponentIn hx (subset_union_left.trans hs))
      (hb.isPreconnected.subset_connectedComponentIn hy (subset_union_right.trans hs)))⟩
  · obtain ⟨y, hy⟩ := ha.nonempty
    exact ⟨y, he.symm.subset (.inl hy), (he.trans (union_comm _ _)).subset.trans
      (union_subset_union (hb.isPreconnected.subset_connectedComponentIn hx
        (subset_union_right.trans hs))
      (ha.isPreconnected.subset_connectedComponentIn hy (subset_union_left.trans hs)))⟩

variable [ClosedEnds X] [Nontrivial X]

private theorem fill_second {S : Set (Set X)} (ho : IsOpen O) (hk : K.val ⊆ O)
    (hx : x ∈ K.val) (hs : S.Finite) (hu : ∀ U ∈ S, IsOpen U ∧ (K.val ∩ U).Nonempty)
    (F : Cube 3 → Set X) (hf : Family F) (hF : ∀ p, F p ⊆ connectedComponentIn O x)
    (hn : ∃ z ∈ connectedComponentIn O x, z ∉ sweep F univ) :
    ∃ G : Cube 2 → Set X, Family G ∧ Injective G ∧ (∀ q, G q ⊆ O) ∧
      (∀ p q, Disjoint (F p) (G q)) ∧
      ∀ q, ∀ U ∈ S, (connectedComponentIn O x ∩ U).Nonempty ∨ (G q ∩ U).Nonempty := by
  let V := connectedComponentIn O x
  have hvo : IsOpen V := ho.connectedComponentIn
  have hvs : V ⊆ O := connectedComponentIn_subset _ _
  by_cases h : K.val ⊆ V
  · obtain ⟨z, hz, hz'⟩ := hn
    have hw : IsOpen (V \ sweep F univ) :=
      hvo.sdiff (hf.compact_sweep isCompact_univ).isClosed
    obtain ⟨W, hwv, hwo, -, hwc⟩ := connected_inside hw (show z ∈ V \ sweep F univ from ⟨hz, hz'⟩)
    obtain ⟨G, hg⟩ := two_patch hwo hwc finite_empty (by simp)
    refine ⟨G, hg.toFamily, hg.injective, fun q ↦
      (hg.subset q).trans (hwv.trans (sdiff_subset.trans hvs)), ?_, fun _ U hU ↦
      .inl ((hu U hU).2.mono (inter_subset_inter h subset_rfl))⟩
    exact fun p q ↦ disjoint_left.mpr fun _ hp hq ↦
      (hwv (hg.subset q hq)).2 ⟨p, mem_univ _, hp⟩
  obtain ⟨y, hy, hcov⟩ := cover_by_two hk hx
  let W := connectedComponentIn O y
  have hd : Disjoint V W := by
    refine disjoint_left.mpr fun z hv hw ↦ ?_
    have he : V = W := (connectedComponentIn_eq hv).trans (connectedComponentIn_eq hw).symm
    exact h (hcov.trans (union_subset subset_rfl he.symm.subset))
  have hwo : IsOpen W := ho.connectedComponentIn
  have hwc : IsConnected W := isConnected_connectedComponentIn_iff.mpr (hk hy)
  obtain ⟨G, hg⟩ := two_patch hwo hwc (hs.inter_of_left {U | (W ∩ U).Nonempty})
    fun U hU ↦ ⟨(hu U hU.1).1, hU.2⟩
  refine ⟨G, hg.toFamily, hg.injective, fun q ↦ (hg.subset q).trans
    (connectedComponentIn_subset _ _), fun p q ↦ hd.mono (hF p) (hg.subset q), ?_⟩
  intro q U hU
  obtain ⟨z, hz, hz'⟩ := (hu U hU).2
  rcases hcov hz with h | h
  · exact .inl ⟨z, h, hz'⟩
  · exact .inr (hg.hits q U ⟨hU, z, h, hz'⟩)

/-- A member touching the closed branch set has a five-cube in every neighborhood. -/
theorem branching_high (hx : x ∈ K.val) (hc : x ∈ closure (branches X)) :
    K ∉ low (Member X) := by
  rintro ⟨N, hN, hn, hno⟩
  obtain ⟨O, ho, hk, s, hu, h⟩ := Member.basis hN hn
  let V := connectedComponentIn O x
  have hvo : IsOpen V := ho.connectedComponentIn
  have hvc : IsConnected V := isConnected_connectedComponentIn_iff.mpr (hk hx)
  obtain ⟨p, hp, hb⟩ := mem_closure_iff.mp hc V hvo (mem_connectedComponentIn (hk hx))
  obtain ⟨F, hf, hn⟩ := three_patch hvo hvc
    (s.finite_toSet.inter_of_left {U | (V ∩ U).Nonempty})
    (fun U hU ↦ ⟨(hu U hU.1).1, hU.2⟩) hp hb
  obtain ⟨G, hg, hi, hs, hd, ht⟩ := fill_second ho hk hx s.finite_toSet hu F
    hf.toFamily hf.subset hn
  obtain ⟨f, hfo, hfi, he⟩ := combine_five hf.toFamily hg hf.injective hi hd
  refine hno ⟨f, hfo, hfi, fun t ↦ ?_⟩
  obtain ⟨a, b, hab⟩ := he t
  apply h
  · exact hab.subset.trans (union_subset ((hf.subset a).trans
      (connectedComponentIn_subset _ _)) (hs b))
  intro U hU
  rw [hab]
  rcases ht b U hU with hv | hg
  · exact (hf.hits a U ⟨hU, hv⟩).mono (inter_subset_inter subset_union_left subset_rfl)
  · exact hg.mono (inter_subset_inter subset_union_right subset_rfl)

/-- Intrinsic recognition of the regular members. -/
theorem low_regular (K : Member X) : K ∈ low (Member X) ↔ K.val ⊆ regular X :=
  ⟨fun h _ hx hy ↦ branching_high hx hy h, regular_low⟩

end TopologyByExample.DendriteC2
