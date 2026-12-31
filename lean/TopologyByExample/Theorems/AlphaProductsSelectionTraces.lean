/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Recovering continuity from countable traces

Suppose that a real function agrees with a continuous function on
every countable subset, and that countably many continuous functions
determine its value. We give five tests for continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.SemitopologicalGroups

/-- Alternative hypotheses for the countable trace argument. -/
def TraceHypothesis (X : Type*) [TopologicalSpace X] : Prop :=
  SeparableSpace X ∨ CountablyTightSpace X ∨ CountablyCompactSpace X ∨
    CompactlyCoherentSpace X ∨ RadialMore.Pseudo X

variable {X : Type*} [TopologicalSpace X]

/-- Countable sets suffice in a separable space by uniqueness of continuous
extensions. For the other cases we use closed preimages. -/
theorem continuous_of_countable_traces (h : TraceHypothesis X)
    {g : X → ℝ} (hg : ∀ D : Set X, D.Countable → ∃ f : X → ℝ, Continuous f ∧ EqOn g f D)
    {e : X → ℕ → ℝ} (he : Continuous e)
    (heq : ∀ x y, e x = e y → g x = g y) : Continuous g := by
  rcases h with h | h
  · obtain ⟨D, hd, hD⟩ := h.exists_countable_dense
    obtain ⟨f, hf, hfg⟩ := hg D hd
    suffices g = f from this.symm ▸ hf
    funext x
    obtain ⟨k, hk, hkg⟩ := hg _ (hd.insert x)
    have hx : k x = f x := closure_minimal (s := D)
      (fun y hy ↦ (hkg (mem_insert_of_mem _ hy)).symm.trans (hfg hy))
      (isClosed_eq hk hf) (hD x)
    exact (hkg (mem_insert _ _)).trans hx
  refine continuous_iff_isClosed.mpr fun F hF ↦ ?_
  let A := g ⁻¹' F
  have small (D : Set X) (hd : D ⊆ A) (hc : D.Countable) : closure D ⊆ A := by
    intro x hx
    obtain ⟨k, hk, hkg⟩ := hg _ (hc.insert x)
    change g x ∈ F
    rw [hkg (mem_insert _ _)]
    refine closure_minimal ?_ (hF.preimage hk) hx
    intro y hy
    change k y ∈ F
    rw [← hkg (mem_insert_of_mem _ hy)]
    exact hd hy
  have bounded {K : Set X} (hk : IsCountablyCompact K) {D : Set X}
      (hD : D ⊆ K) (hd : D ⊆ A) : closure D ⊆ A := by
    intro x hx
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (mem_closure_image he.continuousAt hx)
    choose z hz hez using hu
    obtain ⟨c, -, hc⟩ := hk.seq_clusterPt z (Eventually.of_forall fun n ↦ hD (hz n))
    have ec : e c = e x := by
      by_contra hn
      obtain ⟨V, W, hv, hw, hv', hw', hd⟩ := t2_separation hn
      have hf : ∃ᶠ n in atTop, e (z n) ∈ V := mapClusterPt_iff_frequently.mp hc _
        (he.continuousAt.preimage_mem_nhds (hv.mem_nhds hv'))
      obtain ⟨n, hn, hn'⟩ := (hf.and_eventually (ht.eventually_mem (hw.mem_nhds hw'))).exists
      exact disjoint_left.mp hd hn ((hez n).symm ▸ hn')
    change g x ∈ F
    rw [← heq c x ec]
    exact small _ ((range_subset_iff.mpr hz).trans hd) (countable_range z)
      (mapClusterPt_atTop_iff_forall_mem_closure.mp hc 0 |>
        closure_mono (image_subset_range _ _))
  rcases h with h | h | h | h
  · refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨D, hd, hc, hD⟩ := CountablyTightSpace.out _ _ hx
    exact small D hd hc hD
  · exact isClosed_of_closure_subset
      (bounded h.isCountablyCompact_univ (subset_univ A) Subset.rfl)
  · refine (CompactlyCoherentSpace.isClosed_iff A).mpr fun K hk ↦
      isClosed_of_closure_subset fun x hx ↦ ?_
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image] at hx
    exact bounded hk.isCountablyCompact (image_subset_iff.mpr fun y _ ↦ y.property)
      (image_preimage_subset _ _) hx
  apply h.out
  intro S _ _ _ hs x ht
  obtain ⟨V, hv, heV⟩ := (isClosed_singleton (x := e x)).isGδ.eq_iInter_nat
  choose i hi using fun n ↦ eventually_atTop.mp
    ((he.continuousAt.tendsto.comp ht).eventually_mem ((hv n).mem_nhds
      (mem_iInter.mp (heV.subset (mem_singleton _)) n)))
  by_cases hb : BddAbove (range i)
  · obtain ⟨j, hj⟩ := hb
    have hm : e j.val = e x := heV.symm.subset (mem_iInter.mpr fun n ↦
      hi n j (hj (mem_range_self n)))
    change g x ∈ F
    rw [← heq _ _ hm]
    exact hs j.property
  refine small _ (range_subset_iff.mpr fun n ↦ hs (i n).property)
    (countable_range (fun n ↦ (i n).val)) (mem_closure_iff_nhds.mpr fun W hw ↦ ?_)
  obtain ⟨k, hk⟩ := eventually_atTop.mp (ht.eventually_mem hw)
  obtain ⟨n, hn⟩ : ∃ n, k ≤ i n := by
    by_contra! hn
    exact hb ⟨k, forall_mem_range.mpr fun n ↦ (hn n).le⟩
  exact ⟨_, hk _ hn, mem_range_self _⟩

end TopologyByExample.Alpha.SemitopologicalGroups
