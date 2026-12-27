/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPStages
public import TopologyByExample.Spaces.OmegaOne

/-!
# The rank bound and a closure lemma

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

/-- Ranks are ordinals below the successor of the continuum. -/
abbrev Height := (Order.succ (𝔠 : Cardinal.{0})).ord.ToType

theorem height_card : #Height = Order.succ 𝔠 := by
  rw [Height, mk_toType, card_ord]

theorem height_segment (r : Height) : #(Iio r) ≤ 𝔠 := by
  have h := mk_Iio_lt r (by rw [height_card]; exact (Ordinal.type_toType _).symm)
  rwa [height_card, Order.lt_succ_iff] at h

theorem bound_height {I : Type} (h : #I ≤ 𝔠) (g : I → Height) :
    ∃ r, ∀ i, g i < r := by
  by_contra! hn
  have hc : IsCofinal (range g) := by
    intro r
    obtain ⟨i, hi⟩ := hn r
    exact ⟨_, mem_range_self i, hi⟩
  have hle := (Order.cof_le hc).trans (mk_range_le.trans h)
  rw [Ordinal.cof_toType, (isRegular_succ aleph0_le_continuum).cof_ord] at hle
  exact (Order.lt_succ 𝔠).not_ge hle

theorem omegaOne_le : #OmegaOne ≤ 𝔠 := by
  change #((Ordinal.omega 1 : Ordinal.{0}).ToType) ≤ _
  rw [mk_toType, Ordinal.card_omega]
  exact aleph_one_le_continuum

theorem bound_countable {I : Type} [Countable I] (g : I → OmegaOne) :
    ∃ r, ∀ i, g i < r := by
  obtain ⟨s, hs⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
  obtain ⟨r, hr⟩ := exists_gt s
  exact ⟨r, fun i ↦ (hs (mem_range_self i)).trans_lt hr⟩

theorem closed_hull {I : Type} (f : Set I → Set I)
    (hf : ∀ K : Set I, K.Countable → #(f K) ≤ 𝔠) :
    ∃ M : Set I, #M ≤ 𝔠 ∧ ∀ K ∈ parts M, f K ⊆ M := by
  let g (S : Set I) := ⋃ K ∈ parts S, f K
  have hg (S : Set I) (hs : #S ≤ 𝔠) : #(g S) ≤ 𝔠 :=
    indexed_le (parts_le hs) fun K h ↦ hf K h.1
  refine ⟨⋃ r : OmegaOne, stage g r, family_le omegaOne_le
    (stage_bound (fun r ↦ countable_le (OmegaOne.countable_Iio r)) hg), ?_⟩
  rintro K ⟨hc, hs⟩
  have := hc.to_subtype
  obtain ⟨r, hr⟩ := stage_capture hs bound_countable
  intro i hi
  apply mem_iUnion.mpr
  refine ⟨r, ?_⟩
  rw [stage_eq]
  exact Or.inr (mem_biUnion ⟨hc, hr⟩ hi)

end TopologyByExample.RankedP
