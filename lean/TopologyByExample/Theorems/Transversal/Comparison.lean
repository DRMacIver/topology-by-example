/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryCardinality
public import TopologyByExample.Theorems.PointwiseCountableType
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.LeafBundle024
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.TinyBundle062
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.FortSpaces

/-!
# Comparing two sufficient conditions for the partial transversal dichotomy

On hereditarily paracompact k-omega spaces with Hausdorff stages, the
hereditarily realcompact game criterion is equivalent to the cardinal
bound below measurable cardinals. One-point compactifications of discrete
spaces detect the precise set-theoretic strength of the comparison.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

open CompactTests CoverGames

universe u

/-- Compare the two tests on a given space. -/
theorem realcompact_game_iff {X : Type u} [TopologicalSpace X]
    [HereditarilyParacompactSpace X] (h : KOmega true X) :
    HereditarilyRealcompactSpace X ∧ Wins .compact .fin .history X ↔
      BelowMeasurable X := by
  have : T2Space X := SatA.omega_t2 h
  refine ⟨fun ⟨_, _⟩ ↦ belowMeasurable_of_hereditarilyRealcompact, fun _ ↦ ?_⟩
  exact ⟨PiReal4.para_real, wins_of_hemicompact
    (omega_hemi_of_arbitrary (omega_weaken h)) _ _⟩

/-- The universal comparison is equivalent to the absence of measurable
cardinals in the given universe. -/
theorem comparison_iff :
    (∀ (X : Type u) [TopologicalSpace X], HereditarilyParacompactSpace X →
      KOmega true X → HereditarilyRealcompactSpace X ∧ Wins .compact .fin .history X) ↔
      ∀ Y : Type u, BelowMeasurable Y := by
  refine ⟨fun h Y ↦ ?_, fun h X _ _ hk ↦ (realcompact_game_iff hk).mpr (h X)⟩
  let Z := Y ⊕ ℕ
  let : TopologicalSpace Z := ⊥
  have : DiscreteTopology Z := ⟨rfl⟩
  have : Infinite Z := Infinite.of_injective (Sum.inr : ℕ → Z) Sum.inr_injective
  have : AlmostDiscreteSpace (OnePoint Z) := FortSpaces.almostDiscreteSpace
  have hp : HereditarilyParacompactSpace (OnePoint Z) :=
    SizeTwoGapResolutions.hereditarilyParacompactSpace_of_almostDiscrete
  have : KOneHausdorff (OnePoint Z) := t2_k1h
  have hk : KOmega true (OnePoint Z) := omega_strong compact_omega
  exact BelowMeasurable.of_injective
    (OnePoint.coe_injective.comp (Sum.inl_injective : Injective (Sum.inl : Y → Z)))
    ((realcompact_game_iff hk).mp (h _ hp hk))

end TopologyByExample.Alpha.Transversal
