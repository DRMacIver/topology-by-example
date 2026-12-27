/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Frechet
public import TopologyByExample.Theorems.CountableHulls

/-!
# Fréchet–Urysohn spaces from C-closedness and complete normality

A countably compact C-closed space has countable tightness. A closure point outside a
set can be approached by a nontrivial sequence in its closure by considering the
punctured closure. Complete normality and the Hausdorff axiom allow us to choose the
original sequence inside the given set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff

open FreeTower

variable {X : Type*} [TopologicalSpace X] [CountablyCompactSpace X] [StronglyKCSpace X]

/-- A point in the closure of a set but outside the set is the limit of a nontrivial
sequence in that closure, in every countably compact strongly KC space. -/
theorem exists_tendsto_punctured_closure {D : Set X} {x : X} (hx : x ∈ closure D)
    (hn : x ∉ D) :
    ∃ u : ℕ → X, (∀ i, u i ∈ closure D) ∧ x ∉ range u ∧ Tendsto u atTop (𝓝 x) := by
  let K := closure D \ {x}
  have hnK : ¬IsCountablyCompact K := by
    intro h
    have hsub : D ⊆ K := fun y hy ↦ ⟨subset_closure hy, fun e ↦ hn ((mem_singleton_iff.mp e) ▸ hy)⟩
    exact (closure_minimal hsub (StronglyKCSpace.out _ h) hx).2 rfl
  rw [isCountablyCompact_iff_forall_seq_clusterPt] at hnK
  push Not at hnK
  obtain ⟨u, hu, hn⟩ := hnK
  refine ⟨u, fun i ↦ (hu i).1, fun ⟨i, he⟩ ↦ (hu i).2 he,
    tendsto_of_clusterSet u Function.injective_id ?_⟩
  intro y hy
  have h : MapClusterPt y atTop u := by
    refine mapClusterPt_iff_frequently.mpr fun s hs ↦ ?_
    obtain ⟨U, hUs, hU, hyU⟩ := mem_nhds_iff.mp hs
    refine Nat.frequently_atTop_iff_infinite.mpr (Set.Infinite.mono ?_ (hy U hU hyU))
    exact fun i hi ↦ hUs hi.2
  by_contra hne
  exact hn y ⟨isClosed_closure.mem_of_mapClusterPt h
    (Eventually.of_forall fun i ↦ (hu i).1), hne⟩ h

/-- A countably compact completely normal Hausdorff space is Fréchet–Urysohn as soon
as every countably compact subset is closed. -/
theorem frechetUrysohn_of_countablyCompact_t5_stronglyKC [T2Space X]
    [CompletelyNormalSpace X] : FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  by_cases hn : x ∈ A
  · exact subset_seqClosure hn
  have : CountablyTightSpace X := countablyTight_of_countablyCompact_stronglyKC
  obtain ⟨D, hD, hc, hxD⟩ := CountablyTightSpace.out A x hx
  obtain ⟨u, hu, hxu, ht⟩ := exists_tendsto_punctured_closure hxD (fun h ↦ hn (hD h))
  exact seqClosure_mono hD (mem_seqClosure_of_tendsto_countablyCompact_t5 hc hu hxu ht)

end TopologyByExample.CompactHausdorff
