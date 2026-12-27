/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPDegree
public import TopologyByExample.Spaces.RankedPHeights
public import TopologyByExample.Spaces.RankedPRows

/-!
# A bound on closed discrete subspaces of spaces of small supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {I : Type} {F : Set (Set I)} {D : Set (Row F)}

/-- A trace of a point of the family on a set of coordinates. -/
def Matches (K : Set I) (S : Set K) (x : Row F) : Prop :=
  ∀ i : K, i.val ∈ x.val ↔ i ∈ S

theorem one_or_two {K : Set I} {S : Set K} (h : ∃ x ∈ D, Matches K S x) :
    ∃ x ∈ D, ∃ y ∈ D, Matches K S x ∧ Matches K S y ∧
      (x = y → ∀ z ∈ D, Matches K S z → z = x) := by
  obtain ⟨x, hx, hxs⟩ := h
  by_cases he : ∀ z ∈ D, Matches K S z → z = x
  · exact ⟨x, hx, x, hx, hxs, hxs, fun _ ↦ he⟩
  push Not at he
  obtain ⟨y, hy, hys, hn⟩ := he
  exact ⟨x, hx, y, hy, hxs, hys, fun h ↦ (hn h.symm).elim⟩

/-- Retain a pair, with all its coordinates, for each trace realized at least twice. -/
theorem pair_stage (D : Set (Row F)) (hs : ∀ x : Row F, #x.val ≤ 𝔠)
    (K : Set I) (hk : K.Countable) :
    ∃ C : Set I, #C ≤ 𝔠 ∧ ∀ S, (∃ x ∈ D, Matches K S x) →
      ∃ x ∈ D, ∃ y ∈ D, x.val ⊆ C ∧ y.val ⊆ C ∧ Matches K S x ∧ Matches K S y ∧
        (x = y → ∀ z ∈ D, Matches K S z → z = x) := by
  let T := {S : Set K | ∃ x ∈ D, Matches K S x}
  have hT : #T ≤ 𝔠 := by
    apply (mk_set_le T).trans
    rw [mk_set]
    exact (power_le_power_left two_ne_zero
      (le_aleph0_iff_set_countable.mpr hk)).trans_eq two_power_aleph0
  choose x hx y hy ht using fun t : T ↦ one_or_two t.property
  refine ⟨⋃ t, (x t).val ∪ (y t).val, family_le hT (fun _ ↦ union_le (hs _) (hs _)), ?_⟩
  intro S h
  let t : T := ⟨S, h⟩
  exact ⟨x t, hx t, y t, hy t,
    subset_union_left.trans (subset_iUnion (fun s ↦ (x s).val ∪ (y s).val) t),
    subset_union_right.trans (subset_iUnion (fun s ↦ (x s).val ∪ (y s).val) t), ht t⟩

/-- A set of coordinates captures all points of a closed discrete subset. -/
theorem discrete_capture (hs : ∀ x : Row F, #x.val ≤ 𝔠)
    (ht : ∀ S ∈ F, ∀ M, S ∩ M ∈ F)
    (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ M : Set I, #M ≤ 𝔠 ∧ ∀ x ∈ D, x.val ⊆ M := by
  choose! f hf hw using pair_stage D hs
  obtain ⟨M, hm, hcl⟩ := closed_hull f hf
  refine ⟨M, hm, fun x hx ↦ ?_⟩
  let z : Row F := ⟨x.val ∩ M, ht _ x.mem M⟩
  obtain ⟨V, hv, hz, hi⟩ := isolation hc hd z
  obtain ⟨K, hk, hK⟩ := isOpen_iff.mp hv _ hz
  let S : Set (K ∩ M : Set I) := {i | i.val ∈ x.val}
  obtain ⟨u, hu, v, hv, hus, hvs, hsu, hsv, hh⟩ :=
    hw _ (hk.mono inter_subset_left) S ⟨x, hx, fun _ ↦ Iff.rfl⟩
  have hsub := hcl (K ∩ M) ⟨hk.mono inter_subset_left, inter_subset_right⟩
  have hmem (y : Row F) (hy : y.val ⊆ M) (ha : Matches _ S y) : y ∈ V := by
    apply hK
    intro i hik
    exact ⟨fun h ↦ ⟨(ha ⟨i, hik, hy h⟩).mp h, hy h⟩, fun h ↦
      (ha ⟨i, hik, h.2⟩).mpr h.1⟩
  have he := (hi u hu (hmem _ (hus.trans hsub) hsu)).trans
    (hi v hv (hmem _ (hvs.trans hsub) hsv)).symm
  rw [hh he x hx (fun _ ↦ Iff.rfl)]
  exact hus.trans hsub

end TopologyByExample.RankedP
