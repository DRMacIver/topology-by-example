/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraInfiniteInterval
public import TopologyByExample.Theorems.DeltaPytkeev

/-!
# The Pytkeev property of left deletion lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

theorem pytkeev (I : Rule) : PytkeevSpace (Line I) := by
  constructor
  intro A x hx hn
  obtain ⟨u, _, hu, ht⟩ := exists_seq_strictAnti_tendsto x.val
  by_cases h : ∀ n, (A ∩ val ⁻¹' Ico x.val (u n)).Infinite
  · refine ⟨_, fun n ↦ ⟨inter_subset_left, h n⟩, fun U ho hp ↦ ?_⟩
    obtain ⟨b, hb, hs⟩ := right (ho.mem_nhds hp)
    obtain ⟨n, hn'⟩ := (ht.eventually (gt_mem_nhds hb)).exists
    exact ⟨n, inter_subset_right.trans
      ((preimage_mono (Ico_subset_Ico_right hn'.le)).trans hs)⟩
  obtain ⟨n, hf⟩ := not_forall.mp h
  have hc : (val '' (A ∩ val ⁻¹' Ico x.val (u n)))ᶜ ∈ 𝓝 x.val := by
    refine ((not_infinite.mp hf).image val).isClosed.isOpen_compl.mem_nhds ?_
    rintro ⟨y, hy, he⟩
    exact hn ((Line.ext he : y = x) ▸ hy.1)
  obtain ⟨a, b, ⟨ha, hb⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp hc
  have hm (y : Line I) (hy : y ∈ A) (h : y.val < min b (u n)) : y.val < x.val := by
    apply lt_of_not_ge
    intro he
    exact hs ⟨ha.trans_le he, (lt_min_iff.mp h).1⟩
      ⟨y, ⟨hy, he, (lt_min_iff.mp h).2⟩, rfl⟩
  obtain ⟨B, hc', _, hB⟩ := exists_countable_basis ℝ
  obtain ⟨V, hv, hv', _⟩ := many_in_interval (lt_min hb (hu n)) hm hx hc' hB
    (U := univ) univ_mem
  obtain ⟨s, hs'⟩ := (hc'.mono (sep_subset B
    (fun W ↦ (A ∩ val ⁻¹' W).Infinite))).exists_eq_range ⟨V, hv, hv'⟩
  refine ⟨fun i ↦ A ∩ val ⁻¹' s i, fun i ↦ ⟨inter_subset_left, ?_⟩, ?_⟩
  · exact (show s i ∈ {W ∈ B | (A ∩ val ⁻¹' W).Infinite} by rw [hs']; exact mem_range_self _).2
  intro U ho hp
  obtain ⟨W, hW, hi, he⟩ := many_in_interval (lt_min hb (hu n)) hm hx hc' hB (ho.mem_nhds hp)
  obtain ⟨i, rfl⟩ := (show W ∈ range s by rw [← hs']; exact ⟨hW, hi⟩)
  exact ⟨i, inter_subset_right.trans he⟩

end TopologyByExample.LeftDeletion.Line
