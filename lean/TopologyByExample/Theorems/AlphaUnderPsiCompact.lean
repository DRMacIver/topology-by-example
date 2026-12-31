/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaUnderSet
public import TopologyByExample.Theorems.AlphaUnderPsiFacts
import all TopologyByExample.Theorems.AlphaInjection

/-!
# A compact test with a focal point for every α-implication

Adjoin a focal point below a Ψ-space with a point below its tips.
All five selection problems are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha.UnderPsi

open UnderSet UnderSet.Point

/-- The compact extension of the model for an almost disjoint family. -/
abbrev CompactModel (A : Set (Set ℕ)) := Point (univ : Set (Model A))

variable {A : Set (Set ℕ)} {k l : Kind}

theorem compact_iff : Space k (CompactModel A) ↔ Space k (Model A) := focal_iff

theorem compact_weak : RadialMore.Weak (CompactModel A) := by
  have : RadialMore.Weak (Model A) := weak
  exact UnderSet.weak

theorem compact_frechet : FrechetUrysohnSpace (CompactModel A) := by
  have : FrechetUrysohnSpace (Model A) := frechet
  exact UnderSet.frechet

theorem compact_rank : FiniteCantorBendixsonRankSpace (CompactModel A) :=
  ⟨4, UnderSet.rank third⟩

theorem compact_coherent (ha : IsAlmostDisjointFamily A) : CoherentSpace (CompactModel A) := by
  have : CoherentSpace (Model A) := coherent ha
  exact focal_coherent

theorem compact_dispersion : HasCountableDispersionSet (CompactModel A) := by
  have : HasCountableDispersionSet (Model A) := dispersion
  exact countable_dispersion

theorem compact_separable (ha : IsAlmostDisjointFamily A) : SeparableSpace (CompactModel A) := by
  have : SeparableSpace (PsiSpace A) := PsiSpace.separableSpace ha.infinite_members
  have : SeparableSpace (Model A) := UnderSet.separable
  exact UnderSet.separable

/-- The implication test restricted to compact weakly first countable spaces
with a focal point. -/
theorem universal :
    (∀ (Y : Type) [TopologicalSpace Y], Space k Y → Space l Y) ↔
      (∀ (Y : Type) [TopologicalSpace Y] [HasFocalPoint Y] [RadialMore.Weak Y]
        [FrechetUrysohnSpace Y] [SeparableSpace Y] [FiniteCantorBendixsonRankSpace Y]
        [CoherentSpace Y] [HasCountableDispersionSet Y], Space k Y → Space l Y) := by
  refine ⟨fun h Y _ _ _ _ _ _ _ _ ↦ h Y, fun h ↦ test_iff.mpr ?_⟩
  intro B hb hk
  exact compact_iff.mp (@h (CompactModel B) _ focal compact_weak compact_frechet
    (compact_separable hb) compact_rank (compact_coherent hb) compact_dispersion
    (compact_iff.mpr hk))

/-- A prescribed local test can be realised simultaneously at all five levels. -/
theorem local_model {X : Type} [TopologicalSpace X] [Countable X] [Infinite X] (x : X) :
    ∃ B : Set (Set ℕ), IsAlmostDisjointFamily B ∧
      ∀ m, Space m (CompactModel B) ↔ Selects m x := by
  obtain ⟨A, ha, he⟩ := Psi.represent x
  obtain ⟨B, hb, he'⟩ := agreement ha
  exact ⟨B, hb, fun m ↦ compact_iff.trans ((he' m).trans (he m))⟩

end TopologyByExample.Alpha.UnderPsi
