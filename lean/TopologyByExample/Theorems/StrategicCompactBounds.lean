/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlephOneSequences
public import TopologyByExample.Theorems.CompactCoherenceStrategies
public import TopologyByExample.Theorems.CompactTraceChoices
import all TopologyByExample.Theorems.CompactGameBounds
import TopologyByExample.Theorems.CoverPairs
import Mathlib.Tactic.TypeStar

/-!
# Compact upper bounds from the k-Menger game

The strategy supplies both a compact bound for sequences with tall compact
traces and the countable k-subcover needed to pass from sequences to arbitrary
subsets. Apply these bounds to compact neighbourhoods, compact covers and
cofinal compact families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoverGames.StrategicBounds

variable {X : Type*} [TopologicalSpace X]

/-- Compact coherence supplies the tall compact traces in relatively compact sets. -/
theorem of_kOne [CompactlyCoherentSpace X] (h : Wins .compact .fin .history X) :
    CompactBounds X := by
  intro B hb
  exact compact_of_sequence_bounds h.selection.countable fun f hf ↦
    compact_of_tall_traces_menger h f (compactTraces.tall_kOne hf hb)

/-- Subsequences converging in the ambient space suffice for compact bounds. -/
theorem of_subsequences (h : Wins .compact .fin .history X)
    (hs : ∀ B : Set X, WayBelowOpen B univ → ∀ u : ℕ → X, (∀ n, u n ∈ B) →
      ∃ x : X, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x)) :
    CompactBounds X := by
  intro B hb
  exact compact_of_sequence_bounds h.selection.countable fun f hf ↦
    compact_of_tall_traces_menger h f (compactTraces.tall hf (hs _ hb))

/-- Pseudoradiality supplies convergent subsequences in relatively compact sets. -/
theorem of_pseudoradial [RadialMore.Pseudo X] (h : Wins .compact .fin .history X) :
    CompactBounds X := by
  apply of_subsequences h
  intro B hb u hu
  obtain ⟨x, _, hs⟩ :=
    RadialMore.Pseudo.subsequence_of_wayBelow hb isOpen_univ (Eventually.of_forall hu)
  exact ⟨x, hs⟩

/-- At cardinality ℵ₁ use Lindelöfness and thinning through countable ordinals. -/
theorem of_alephOne (hs : Cardinal.mk X = Cardinal.aleph 1)
    (h : Wins .compact .fin .history X) : CompactBounds X := by
  have : LindelofSpace X := menger_lindelof h.selection.point_finite
  exact of_subsequences h fun _ hb _ ↦ SequenceLimits.subsequence_of_alephOne hs hb

/-- A strategically k-Menger k₁-space is σ-compact. -/
theorem sigma_of_kOne [CompactlyCoherentSpace X] (h : Wins .compact .fin .history X) :
    SigmaCompactSpace X := by
  have := sigmaRelative_of_kOne h
  exact (of_kOne h).sigma

/-- Enlarge the relatively compact pieces of a pseudoradial space. -/
theorem sigma_of_pseudoradial [RadialMore.Pseudo X] [SigmaRelative X]
    (h : Wins .compact .fin .history X) : SigmaCompactSpace X :=
  (of_pseudoradial h).sigma

/-- Countable tightness supplies the relative cover in the pseudoradial case. -/
theorem sigma_of_tight_pseudoradial [RadialMore.Pseudo X] [CountablyTightSpace X]
    (h : Wins .compact .fin .history X) : SigmaCompactSpace X := by
  have := sigmaRelative_of_tight_pseudo h
  exact sigma_of_pseudoradial h

/-- Enlarge the relatively compact pieces of a space of size ℵ₁. -/
theorem sigma_of_alephOne [SigmaRelative X] (hs : Cardinal.mk X = Cardinal.aleph 1)
    (h : Wins .compact .fin .history X) : SigmaCompactSpace X :=
  (of_alephOne hs h).sigma

/-- A Markov k-Menger k₁-space is hemicompact. -/
theorem hemi_of_kOne [CompactlyCoherentSpace X] (h : Wins .compact .fin .current X) :
    CompactTests.Hemicompact X :=
  (of_kOne h.strategic).hemi h

/-- A pseudoradial Markov k-Menger space is hemicompact. -/
theorem hemi_of_pseudoradial [RadialMore.Pseudo X] (h : Wins .compact .fin .current X) :
    CompactTests.Hemicompact X :=
  (of_pseudoradial h.strategic).hemi h

/-- A Markov k-Menger space of size ℵ₁ is hemicompact. -/
theorem hemi_of_alephOne (hs : Cardinal.mk X = Cardinal.aleph 1)
    (h : Wins .compact .fin .current X) : CompactTests.Hemicompact X :=
  (of_alephOne hs h.strategic).hemi h

/-- The strategy supplies compact neighbourhoods under the Fréchet–Urysohn
and α₄ conditions. -/
theorem weaklyLocallyCompact_of_frechet_alphaFour [FrechetUrysohnSpace X] [Alpha.Space .four X]
    (h : Wins .compact .fin .history X) : WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨V, hv, hw⟩ := relative_at_of_frechet_alphaFour h x
  obtain ⟨K, hk, hs⟩ := of_kOne h V hw
  exact ⟨K, hk, mem_of_superset hv hs⟩

variable [CoreCompactSpace X]

/-- Compact neighbourhoods in a core-compact k₁-space. -/
theorem core_of_kOne [CompactlyCoherentSpace X] (h : Wins .compact .fin .history X) :
    WeaklyLocallyCompactSpace X :=
  (of_kOne h).localCompact

/-- Compact neighbourhoods in a core-compact pseudoradial space. -/
theorem core_of_pseudoradial [RadialMore.Pseudo X] (h : Wins .compact .fin .history X) :
    WeaklyLocallyCompactSpace X :=
  (of_pseudoradial h).localCompact

/-- Compact neighbourhoods in a core-compact space of size ℵ₁. -/
theorem core_of_alephOne (hs : Cardinal.mk X = Cardinal.aleph 1)
    (h : Wins .compact .fin .history X) : WeaklyLocallyCompactSpace X :=
  (of_alephOne hs h).localCompact

end TopologyByExample.CoverGames.StrategicBounds
