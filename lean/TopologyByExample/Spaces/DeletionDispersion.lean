/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionMetric
public import TopologyByExample.Theorems.CountableDeletionTransfer
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import TopologyByExample.Theorems.TinyBundle010
import Mathlib.Topology.Connected.LocallyConnected

/-!
# Connected sets and countable dispersion sets

Every connected set of a Tychonoff space stays connected under
countable deletions. A countable dispersion set gives a totally
disconnected open subspace of the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open Theorems.DispersionSetOnlyMainClosures

variable {X : Type} [TopologicalSpace X]

/-- A countable dispersion set stays a dispersion set after refinement. -/
theorem dispersion [h : HasCountableDispersionSet X] :
    HasCountableDispersionSet (CountableDeletion X) :=
  hasCountableDispersionSet_of_continuous_injective continuousOut bijective_out.1 h

/-- A connected set of a Tychonoff space stays connected. -/
theorem preconnected_subset [CompletelyRegularSpace X] [T1Space X] {S : Set X}
    (hs : IsPreconnected S) : IsPreconnected (out ⁻¹' S) := by
  by_cases h : S.Subsingleton
  · exact (show (out ⁻¹' S).Subsingleton from fun _ hx _ hy ↦
      bijective_out.1 (h hx hy)).isPreconnected
  obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp h
  have he : (out ⁻¹' S) = range fun z : CountableDeletion S ↦ mk (out z).val := by
    ext p
    refine ⟨fun hp ↦ ⟨mk ⟨out p, hp⟩, rfl⟩, ?_⟩
    rintro ⟨z, rfl⟩
    exact (out z).property
  rw [he]
  exact CountableDeletionTransfer.isPreconnectedOut hs hx hy hxy

/-- If a Tychonoff space becomes biconnected, it was already biconnected. -/
theorem biconnected_original [CompletelyRegularSpace X] [T1Space X]
    [h : BiconnectedSpace (CountableDeletion X)] : BiconnectedSpace X := by
  have : PreconnectedSpace X := preconnectedSpace_iff_univ.mpr
    ((bijective_out (X := X)).2.range_eq ▸ isPreconnected_range continuousOut)
  refine ⟨fun S T hs ht hd he ↦ ?_⟩
  have hu : out ⁻¹' S ∪ out ⁻¹' T = univ := by rw [← preimage_union, he, preimage_univ]
  rcases h.partition_subsingleton _ _ (preconnected_subset hs) (preconnected_subset ht)
    (hd.preimage out) hu with hS | hT
  · exact .inl fun x hx y hy ↦ congrArg out (hS (show mk x ∈ out ⁻¹' S from hx) hy)
  exact .inr fun x hx y hy ↦ congrArg out (hT (show mk x ∈ out ⁻¹' T from hx) hy)

/-- Countable deletions on a nontrivial compact Hausdorff space do not give
a biconnected space. -/
theorem not_biconnected [CompactSpace X] [T2Space X] [Uncountable X] :
    ¬BiconnectedSpace (CountableDeletion X) := by
  intro _
  have := biconnected_original (X := X)
  exact not_subsingleton X subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace

/-- An open totally disconnected complement has an isolated point under local connectedness. -/
theorem not_locallyConnected [Uncountable X] [HasCountableDispersionSet X]
    (hn : ¬HasIsolatedPoint (CountableDeletion X)) :
    ¬LocallyConnectedSpace (CountableDeletion X) := by
  intro h
  obtain ⟨D, hd, ht⟩ := (dispersion (X := X)).exists_set
  obtain ⟨p, hp⟩ := Set.nonempty_compl.mpr (fun he ↦
    not_countable_refined (X := X) (countable_univ_iff.mp (he ▸ hd)))
  obtain ⟨V, hs, hv, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h p _
    ((isClosedOfCountable hd).isOpen_compl.mem_nhds hp)
  have he : V = {p} := (ht _ hs hc.isPreconnected).eq_singleton_of_mem hx
  exact hn ⟨p, he ▸ hv⟩

/-- The rational points form a countable dispersion set of the interval. -/
theorem interval_dispersion : HasCountableDispersionSet unitInterval :=
  hasCountableDispersionSet_of_continuous_injective continuous_subtypeVal
    Subtype.val_injective hasCountableDispersionSet_real

/-- The countable-deletion interval has a countable dispersion set. -/
theorem refined_interval_dispersion : HasCountableDispersionSet (CountableDeletion unitInterval) :=
  have := interval_dispersion
  dispersion

/-- The countable-deletion interval is not locally connected. -/
theorem interval_not_locallyConnected : ¬LocallyConnectedSpace (CountableDeletion unitInterval) :=
  have := interval_dispersion
  have := uncountable interval_crowded
  not_locallyConnected (no_isolated interval_crowded)

end TopologyByExample.CountableDeletion
