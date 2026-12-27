/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5RestorationBasic

/-!
# Detecting nonsmall subspaces by pairs in the core

If a core disperses a subspace, each nonsmall subspace has a component
meeting the core infinitely often. Applying this again after punctures
gives a characterization by pairs of core points. A finite dispersion
set can be replaced by at most one point in a T₁ biconnected ambient
space, which gives the converse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open Conj5Restoration

variable {X : Type*} [TopologicalSpace X] {D Y : Set X}

/-- Two different core points belonging to one component of a subspace. -/
def WitnessPair (D Y : Set X) : Prop :=
  ∃ i j : D, i ≠ j ∧ j.val ∈ connectedComponentIn Y i.val

theorem WitnessPair.not_totally_disconnected (h : WitnessPair D Y) :
    ¬ IsTotallyDisconnected Y := by
  obtain ⟨i, j, hn, hj⟩ := h
  have hi : i.val ∈ Y := connectedComponentIn_nonempty_iff.mp ⟨j.val, hj⟩
  intro ht
  exact hn (Subtype.ext (ht _ (connectedComponentIn_subset Y i.val)
    isPreconnected_connectedComponentIn (mem_connectedComponentIn hi) hj))

variable [T1Space X] [BiconnectedSpace X]

theorem infinite_component_trace (ht : IsTotallyDisconnected (Y \ D))
    (hn : ¬ Conj5Restoration.Small Y) :
    ∃ C : Set X, C ⊆ Y ∧ IsPreconnected C ∧ (C ∩ D).Infinite := by
  obtain ⟨C, hc, hp, hn', _, hm⟩ :=
    exists_maximal_component (fun h ↦ hn (small_of_totallyDisconnected h))
  refine ⟨C, hc, hp, ?_⟩
  intro hf
  have hs : Conj5Restoration.Small C := by
    refine ⟨C ∩ D, hf, totallyDisconnected_mono ht ?_⟩
    exact fun _ h ↦ ⟨hc h.1, fun hd ↦ h.2 ⟨h.1, hd⟩⟩
  obtain ⟨p, _, htd⟩ := (hasDispersionPoint_iff_exists hp).mp
    (hasDispersionPoint_of_small hp hn' hs)
  exact hn ⟨{p}, finite_singleton _, totallyDisconnected_diff_of_maximal hm htd⟩

theorem witness_of_not_small (ht : IsTotallyDisconnected (Y \ D))
    (hn : ¬ Conj5Restoration.Small Y) :
    WitnessPair D Y := by
  obtain ⟨C, hc, hp, hd⟩ := infinite_component_trace ht hn
  obtain ⟨x, hx, y, hy, hne⟩ := hd.nontrivial
  exact ⟨⟨x, hx.2⟩, ⟨y, hy.2⟩, fun he ↦ hne (congrArg Subtype.val he),
    hp.subset_connectedComponentIn hx.1 hc hy.1⟩

theorem not_small_iff_pairs (ht : IsTotallyDisconnected (Y \ D)) :
    ¬ Conj5Restoration.Small Y ↔ WitnessPair D Y ∧ ∀ x, WitnessPair D (Y \ {x}) := by
  constructor
  · intro hn
    refine ⟨witness_of_not_small ht hn, fun x ↦ witness_of_not_small
      (totallyDisconnected_mono ht (sdiff_subset_sdiff_left sdiff_subset)) ?_⟩
    exact fun hs ↦ hn ((small_diff_finite_iff (finite_singleton x)).mp hs)
  rintro ⟨h, hp⟩ hs
  obtain ⟨F, hf, htd⟩ := small_iff_subsingleton_dispersion.mp hs
  rcases F.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact h.not_totally_disconnected (by simpa using htd)
  have he : F = {x} := subset_antisymm (fun _ hy ↦ hf hy hx) (singleton_subset_iff.mpr hx)
  exact (hp x).not_totally_disconnected (he ▸ htd)

end Components

end TopologyByExample.ConnectedCuts
