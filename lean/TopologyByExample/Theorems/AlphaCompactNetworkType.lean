/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneCoverStrict
public import TopologyByExample.Theorems.AlphaOneExactNetworks
public import TopologyByExample.Theorems.AlphaOmega
import TopologyByExample.Theorems.AlphaTypeThreeCompact
import TopologyByExample.Theorems.StrongFrechetUrysohn
import all TopologyByExample.Theorems.TightAlmostP

/-!
# First countability on the compact tests of a space of pointwise countable type

For k₁-Hausdorff spaces the compact tests suffice for countable
pseudocharacter and α₁. With compact coherence they also give strict
Fréchet selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AlphaNetwork

open CompactTests Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Local countable networks make all subsets of every compact set Lindelöf. -/
theorem local_hl [h : LocallyCountableNetwork X] (K : Set X) (hk : IsCompact K)
    (S : Set X) (hs : S ⊆ K) : IsLindelof S := by
  have := OnePointTests.hl_of_network (.inl h) K hk
  exact CapturesLimits.lindelof_of_subset hs

/-- First countability for preregular spaces of pointwise countable type. -/
theorem first_local [R1Space X] [LocallyCountableNetwork X] (ht : PointwiseCountableType X) :
    FirstCountableTopology X :=
  first_of_type ht local_hl

/-- Isolate a point inside its compact witness and then lift to the ambient space. -/
theorem points_of_first [T1Space X] (ht : PointwiseCountableType X)
    (h : ∀ K : Set X, IsCompact K → FirstCountableTopology K)
    (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨K, hx, hk, hb⟩ := ht x
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  have he : K = ⋂ n, B n := by
    refine Subset.antisymm (subset_iInter fun n ↦ (ho n).2) ?_
    intro y hy
    by_contra hn
    obtain ⟨n, hs⟩ := hh.mem_iff.mp
      (isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr (subset_compl_singleton_iff.mpr hn))
    exact hs (mem_iInter.mp hy n) rfl
  have hg : IsGδ K := he.symm ▸ IsGδ.iInter_of_isOpen (fun n ↦ (ho n).1)
  have := h K hk
  simpa only [image_singleton] using
    AlmostPSpace.gdelta_image hg (IsGδ.singleton (⟨x, hx⟩ : K))

variable [KOneHausdorff X]

/-- Three hypotheses ensuring countable pseudocharacter on each compact witness. -/
theorem points (ht : PointwiseCountableType X)
    (h : HereditarilyLindelofSpace X ∨ SigmaLocallyFiniteNetwork X ∨ LocallyCountableNetwork X)
    (x : X) : IsGδ ({x} : Set X) := by
  have := k1h_kc (X := X)
  have : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  refine points_of_first ht (first_on_compact (.inr ?_)) x
  rcases h with hl | hs | hn
  · exact compactHL (.inl hl)
  · exact compactHL (.inr (.inl hs))
  exact local_hl

/-- First countability on compacta gives α₁ with no compact coherence assumption. -/
theorem one (ht : PointwiseCountableType X) (hp : ∀ x : X, IsGδ ({x} : Set X)) :
    Space .one X := by
  refine of_pointwise_compact ht fun K hk ↦ ?_
  have := first_on_compact (.inl hp) K hk
  exact firstCountable

/-- The corresponding strict selection property follows under compact coherence. -/
theorem strict [CompactlyCoherentSpace X] (ht : PointwiseCountableType X)
    (hp : ∀ x : X, IsGδ ({x} : Set X)) : StrictlyFrechetUrysohn X := by
  refine strict_of_pointwise_compact ht fun K hk ↦ ?_
  have := first_on_compact (.inl hp) K hk
  exact StrictlyFrechetUrysohn.of_firstCountable

end TopologyByExample.AlphaNetwork
