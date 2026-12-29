/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.EssentialCC.Branches
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Countable compactness via a simultaneous approximation filter

Pass to a subsequence on which the countable array of coefficients
converges. The tail tests furnish a filter on its indices along which
the corresponding coordinates converge off a countable set. A cluster
point in the ambient product must agree there, and so lies in the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.EssentialCC

variable {X : OmegaOne → Dual}

private theorem weaker {χ : Dual} {s : Array} {r t n : ℕ}
    (h : Pass χ s t n) (hrt : r ≤ t) : Pass χ s r n := by
  intro j hj
  exact (h j (hj.trans hrt)).trans_le
    (one_div_le_one_div_of_le (by positivity) (add_le_add_left (by exact_mod_cast hrt) _))

private theorem array_filter (hX : Good X) {s : Array} (hs : Null s) :
    ∃ (β : OmegaOne) (F : Filter ℕ), F.NeBot ∧ F ≤ atTop ∧
      ∀ i ≥ β, ∀ j, Tendsto (fun n ↦ char (X i) (s n j)) F (𝓝 0) := by
  classical
  obtain ⟨β, hb⟩ := hX.arrays s hs
  let T (a : Finset OmegaOne) (r : ℕ) := {n : ℕ | r ≤ n ∧ ∀ i ∈ a, Pass (X i) s r n}
  let F : Filter ℕ := {
    sets := {S | ∃ (a : Finset OmegaOne) (r : ℕ), (∀ i ∈ a, β ≤ i) ∧ T a r ⊆ S}
    univ_sets := ⟨∅, 0, by simp, subset_univ _⟩
    sets_of_superset := by
      rintro _ _ ⟨a, r, ha, h⟩ h'
      exact ⟨a, r, ha, h.trans h'⟩
    inter_sets := by
      rintro _ _ ⟨a, r, ha, h⟩ ⟨b, t, hb, h'⟩
      refine ⟨a ∪ b, max r t, fun i hi ↦ (Finset.mem_union.mp hi).elim (ha i) (hb i), ?_⟩
      rintro n ⟨hn, ht⟩
      exact ⟨h ⟨(le_max_left _ _).trans hn, fun i hi ↦
        weaker (ht _ (Finset.mem_union_left _ hi)) (le_max_left _ _)⟩,
        h' ⟨(le_max_right _ _).trans hn, fun i hi ↦
          weaker (ht _ (Finset.mem_union_right _ hi)) (le_max_right _ _)⟩⟩ }
  refine ⟨β, F, ?_, ?_, ?_⟩
  · rw [Filter.neBot_iff, Ne, ← empty_mem_iff_bot]
    rintro ⟨a, r, ha, h⟩
    obtain ⟨n, hn, hg⟩ := (hb a ha r).exists_gt r
    exact h ⟨hg.le, hn⟩
  · have h : Tendsto id F atTop := tendsto_atTop.mpr fun r ↦
      ⟨∅, r, by simp, fun _ hh ↦ hh.1⟩
    exact tendsto_id'.mp h
  · intro i hi j
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨k, hk⟩ := eventually_atTop.mp
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds hε))
    refine ⟨{i}, max j k, by simpa using hi, ?_⟩
    intro n hn
    change dist (char (X i) (s n j)) 0 < ε
    rw [dist_zero_right]
    exact (hn.2 i (by simp) j (le_max_left _ _)).trans (hk _ (le_max_right _ _))

private theorem cell_limit {u : ℕ → B} {b : B} (hu : Tendsto u atTop (𝓝 b))
    {F : Filter ℕ} (hf : F ≤ atTop) {i : OmegaOne}
    (hc : Tendsto (fun n ↦ char (X i) (u n - b)) F (𝓝 0)) :
    Tendsto (fun n ↦ cell X i (u n)) F (𝓝 (cell X i b)) := by
  have h1 : Tendsto (fun n ↦ char (X i) (u n)) F (𝓝 (char (X i) b)) := by
    simpa only [map_sub, sub_add_cancel, zero_add] using hc.add
      (tendsto_const_nhds (x := char (X i) b))
  exact h1.prodMk_nhds ((continuous_bit.tendsto b).comp (hu.mono_left hf))

/-- Every sequence in the group has a cluster point in the group. -/
theorem countablyCompact (L : Family) (hX : Good X) : CountablyCompactSpace (group L X) := by
  apply isCountablyCompact_univ_iff.mp
  refine IsCountablyCompact.of_seq_clusterPt fun x _ ↦ ?_
  obtain ⟨p, s, E, he, hx, hmem⟩ := code_sequence L X x
  have : FirstCountableTopology B :=
    (IsEmbedding.subtypeVal (p := (· ∈ base))).firstCountableTopology
  obtain ⟨b, φ, hφ, hb⟩ := CompactSpace.tendsto_subseq s
  have ht (j) : Tendsto (fun n ↦ s (φ n) j) atTop (𝓝 (b j)) :=
    tendsto_pi_nhds.mp hb j
  have hs : Null (fun n j ↦ s (φ n) j - b j) := fun j ↦ by
    simpa using (ht j).sub (tendsto_const_nhds (x := b j))
  obtain ⟨β, F, hf, htop, hh⟩ := array_filter hX hs
  let z (n : ℕ) : K := (x (φ n)).val
  obtain ⟨y, -, hy⟩ := isCompact_univ.exists_mapClusterPt (f := F) (u := z)
    (by simp)
  have hg : y ∈ group L X := by
    apply hmem b
    apply (he.union (OmegaOne.countable_Iio β)).mono
    intro i hi
    by_contra hn
    have hie : i ∉ E := fun h ↦ hn (.inl h)
    have hib : β ≤ i := le_of_not_gt fun h ↦ hn (.inr h)
    have hcell : Tendsto (fun n ↦ z n i) F (𝓝 (cell X i (b (p i)))) :=
      (cell_limit (ht (p i)) htop (hh i hib (p i))).congr
        (fun n ↦ (hx _ _ hie).symm)
    exact hi (eq_of_nhds_neBot
      (((hy.continuousAt_comp (continuous_apply i).continuousAt).clusterPt.mono hcell).neBot))
  refine ⟨⟨y, hg⟩, mem_univ _, ?_⟩
  apply IsInducing.subtypeVal.mapClusterPt_iff.mp
  unfold MapClusterPt
  rw [map_map]
  exact MapClusterPt.of_comp hφ.tendsto_atTop (hy.mono htop)

end TopologyByExample.OpenProblems.Resolved.EssentialCC
