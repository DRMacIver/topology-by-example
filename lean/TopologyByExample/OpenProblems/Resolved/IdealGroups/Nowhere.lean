/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Diag
public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Source
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Obstruction

/-!
# Capture by nowhere dense sets

Failure of capture gives property (C) at every point by translation.
The obstruction for subgroups from the sequential order argument
would then force metrizability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  [Countable G] [SequentialSpace G]

open FrechetGroups AnalyticGroups

/-- The nonmetrizable case supplies a countable family of closed nowhere
dense sets capturing sequences at the identity. -/
theorem thin_capture (h : StrongDichotomy) (hn : ¬ MetrizableSpace G) :
    Captures (1 : G) (fun P ↦ IsClosed P ∧ Thin P) := by
  have hc : Captures (1 : G) IsNowhereDense := by
    by_contra hc
    let H := (⊤ : Subgroup G)
    let e : H ≃ₜ G := Homeomorph.Set.univ G
    have ha : OrderTwo.Avoidance H := by
      intro x N hs
      let v : G ≃ₜ H := e.symm.trans (Homeomorph.mulLeft x)
      have hv : v 1 = x := mul_one x
      obtain ⟨u, hu, ht, he⟩ := diagonal (Nowhere.singleton hn 1)
        (fun _ h _ k ↦ h.union k) hc (fun i ↦ v.symm '' N i)
        fun i ↦ v.symm.isEmbedding.isInducing.isNowhereDense_image (hs i)
      refine ⟨v ∘ u, fun n h ↦ hu n (v.injective (h.trans hv.symm)), ?_, fun i ↦ ?_⟩
      · simpa only [hv] using (v.continuous.tendsto 1).comp ht
      · exact (he i).mono fun n hn hm ↦ hn ⟨_, hm, v.symm_apply_apply _⟩
    have : MetrizableSpace H := ha.metrizable h
    exact hn e.symm.isEmbedding.metrizableSpace
  obtain ⟨P, hp, ht⟩ := hc
  refine ⟨fun i ↦ closure (P i), fun i ↦ ⟨isClosed_closure, ?_⟩, fun s hs ↦ ?_⟩
  · intro F hf hsub
    have hd := interior_eq_empty_iff_dense_compl.mp (hp i)
    exact eq_univ_of_forall fun x ↦ closure_minimal hsub hf.isClosed (hd x)
  obtain ⟨i, hi⟩ := ht s hs
  exact ⟨i, hi.mono fun _ h ↦ subset_closure h⟩

end TopologyByExample.OpenProblems.Resolved.IdealGroups
