/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailSmallLevels

/-!
# The first large initial segment forces large tightness

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

theorem thick (h : ¬ Slim I) : ∃ b : I, ∀ S ⊆ Iio b, #S ≤ ℵ₁ →
    ∃ d < b, ∀ a ∈ S, a < d := by
  let B := {b : I | ℵ₁ < #(Iio b)}
  have hb : B.Nonempty := by unfold Slim at h; push Not at h; exact h
  let b := wellFounded_lt.min B hb
  have he : ℵ₁ < #(Iio b) := wellFounded_lt.min_mem B hb
  refine ⟨b, fun S hs hc ↦ ?_⟩
  by_contra! hn
  have ht : Iio b ⊆ ⋃ a : S, Iic a.val := by
    intro i hi
    obtain ⟨a, ha, he⟩ := hn i hi
    exact mem_iUnion.mpr ⟨⟨a, ha⟩, he⟩
  apply he.not_ge
  refine (mk_le_mk_of_subset ht).trans ((mk_iUnion_le _).trans
    (mul_le_of_le aleph0_lt_aleph_one.le hc (ciSup_le' fun a ↦ ?_)))
  have ha : #(Iio a.val) ≤ ℵ₁ :=
    le_of_not_gt fun h' ↦ wellFounded_lt.not_lt_min B h' (hs a.property)
  rw [← Iio_union_right]
  exact (mk_union_le _ _).trans ((add_le_add ha
    ((countable_singleton _).le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
      (add_eq_self aleph0_lt_aleph_one.le))

theorem thick_tightness (h : ¬ Slim I) : ℵ₁ < tightness (Space I) := by
  obtain ⟨b, hb⟩ := thick h
  let D := point '' Iio b
  have hx : point b ∈ closure D := by
    refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    obtain ⟨K, hk, hs⟩ := basic (hu.mem_nhds hx)
    let S := ((↑) ⁻¹' K : Set I) ∩ Iio b
    have hc : S.Countable := (hk.preimage WithTop.coe_injective).mono inter_subset_left
    obtain ⟨d, hd, hh⟩ := hb S inter_subset_right (hc.le_aleph0.trans aleph0_lt_aleph_one.le)
    refine ⟨_, hs ?_, mem_image_of_mem point (mem_Iio.mpr hd)⟩
    change Agree (tail d) (tail b) K
    by_contra hn
    obtain ⟨i, hi, ht, he⟩ := missed hd.le hn
    exact (hh i ⟨hi, ht⟩).not_ge he
  by_contra! hn
  obtain ⟨S, hs, hc, ht⟩ := (tightness_le_iff aleph0_lt_aleph_one.le).mp hn D _ hx
  choose f hf he using fun x : S ↦ hs x.property
  obtain ⟨d, hd, hh⟩ := hb _ (range_subset_iff.mpr hf) (mk_range_le.trans hc)
  have hm : point b ∈ {x : Space I | (d : WithTop I) ∈ x.val}ᶜ :=
    fun h' ↦ hd.not_ge (mem_tail.mp h')
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp ht _ (test_clopen _).isClosed.isOpen_compl hm
  apply hx
  rw [← show point (f ⟨x, hx'⟩) = x from he ⟨x, hx'⟩]
  exact mem_tail.mpr (hh _ (mem_range_self (⟨x, hx'⟩ : S))).le

end TopologyByExample.OrdinalTail
