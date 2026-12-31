/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Thick
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Obstruction
import Mathlib.Data.Finset.Range

/-!
# Avoidance in precompact subgroups of sequential groups

A sequence in a subgroup can converge to a point outside the subgroup.
Differences of pairs of its terms stay in the subgroup and converge to the
identity. By choosing the later term far enough along the sequence we
can avoid a finite union of forbidden translates at each step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  [SequentialSpace G] {H : Subgroup G} [Countable H]

/-- A countable nonmetrizable precompact subgroup of a Hausdorff sequential
group satisfies property (C). -/
theorem avoidance_of_precompact (hp : IsPrecompactGroup H) (hm : ¬ MetrizableSpace H) :
    Avoidance H := by
  intro x N hn
  obtain ⟨f, hf⟩ := exists_surjective_nat (H × ℕ)
  let M := fun i ↦ (Homeomorph.mulLeft (f i).1) '' N (f i).2
  have hM (i : ℕ) : IsNowhereDense (M i) :=
    (Homeomorph.mulLeft (f i).1).isEmbedding.isInducing.isNowhereDense_image (hn _)
  obtain ⟨E, hc, h1, he⟩ := thick_avoiding hp hm M hM
  have hfin (a : H) (j : ℕ) : (E ∩ (Homeomorph.mulLeft a) '' N j).Finite := by
    obtain ⟨i, hi⟩ := hf (a, j)
    simpa only [M, hi] using he i
  have hnc : ¬ IsSeqClosed ((Subtype.val : H → G) '' E) := by
    intro h
    obtain ⟨a, ha, heq⟩ := h.isClosed.closure_subset (closure_subtype.mp hc)
    exact h1 (Subtype.val_injective heq ▸ ha)
  unfold IsSeqClosed at hnc
  push Not at hnc
  obtain ⟨u, y, hu, ht, hy⟩ := hnc
  choose s hs hs' using hu
  have hst : Tendsto (fun n ↦ (s n : G)) atTop (𝓝 y) := by
    simpa only [hs'] using ht
  let B (n : ℕ) := {s n} ∪ ⋃ j ∈ Finset.range (n + 1),
    E ∩ (Homeomorph.mulLeft (s n * x⁻¹)) '' N j
  have hb (n) : (B n).Finite :=
    (finite_singleton _).union ((Finset.range (n + 1)).finite_toSet.biUnion fun _ _ ↦ hfin _ _)
  have hsub (n) : B n ⊆ E := by
    rintro a (h | h)
    · exact (show a = s n from h).symm ▸ hs n
    · obtain ⟨j, _, h⟩ := mem_iUnion₂.mp h
      exact h.1
  have h (n : ℕ) : ∃ m ≥ n, s m ∉ B n := by
    have hn : y ∉ (Subtype.val : H → G) '' B n := fun h ↦ hy (image_mono (hsub n) h)
    have ho := ((hb n).image (Subtype.val : H → G)).isClosed.isOpen_compl
    obtain ⟨m, hmn, hm⟩ := ((eventually_ge_atTop n).and
      (hst.eventually (ho.eventually_mem hn))).exists
    exact ⟨m, hmn, fun h ↦ hm (mem_image_of_mem _ h)⟩
  choose m hmn hbad using h
  let v := fun n ↦ x * ((s n)⁻¹ * s (m n))
  have heq (n) : s n * x⁻¹ * v n = s (m n) := by simp [v, mul_assoc]
  refine ⟨v, fun n hv ↦ hbad n (.inl ?_), tendsto_subtype_rng.mpr ?_, fun j ↦ ?_⟩
  · exact (heq n).symm.trans (by simp [hv, mul_assoc])
  · have hm' : Tendsto m atTop atTop := tendsto_atTop_mono hmn tendsto_id
    simpa only [v, Subgroup.coe_mul, Subgroup.coe_inv, comp_apply, inv_mul_cancel, mul_one]
      using (tendsto_const_nhds (x := (x : G))).mul (hst.inv.mul (hst.comp hm'))
  · filter_upwards [eventually_ge_atTop j] with n hj hv
    exact hbad n (.inr (mem_biUnion (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))
      ⟨hs _, v n, hv, heq n⟩))

/-- The index-test dichotomy metrizes every countable precompact subgroup
of a sequential Hausdorff group. -/
theorem metrizable_of_precompact (h : StrongDichotomy) (hp : IsPrecompactGroup H) :
    MetrizableSpace H := by
  by_contra hm
  exact hm ((avoidance_of_precompact hp hm).metrizable h)

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
