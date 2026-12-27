/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveImplications
import TopologyByExample.Theorems.FunctionallyCountableProducts
import Mathlib.Data.Nat.Pairing
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Projective covering properties on countable powers

A real image of the factor has Menger countable power, hence is compact.
Apply this twice to see that a projectively Menger countable power is itself
pseudocompact. For projective Rothberger selection the factor must even be
strongly connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A separable metrizable projectively σ-compact space is σ-compact. -/
theorem ProjectivelySigmaCompact.sigmaCompact [SeparableSpace X] [MetrizableSpace X]
    (h : ProjectivelySigmaCompact X) : SigmaCompactSpace X := by
  let := metrizableSpaceMetric X
  obtain ⟨f, hf⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  have hk : SigmaCompactSpace (range f) := h.range_image hf.continuous
  rw [← isSigmaCompact_univ_iff, hf.isInducing.isSigmaCompact_iff, image_univ]
  exact isSigmaCompact_iff_sigmaCompactSpace.mpr hk

/-- Pairing coordinates gives a surjection onto another countable power. -/
theorem Projectively.paired_power {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}
    (h : Projectively P (ℕ → X)) : Projectively P (ℕ → ℕ → X) := by
  refine h.image (p := fun x i j ↦ x (Nat.pair i j))
    (continuous_pi fun i ↦ continuous_pi fun j ↦ continuous_apply _) fun y ↦ ?_
  exact ⟨fun n ↦ y n.unpair.1 n.unpair.2, funext fun i ↦ funext fun j ↦ by simp⟩

/-- Each real image of the factor has Menger countable power and is compact. -/
theorem ProjectivelyMenger.pseudocompact_factor (h : ProjectivelyMenger (ℕ → X)) :
    PseudocompactSpace X := by
  constructor
  intro f
  let p (u : ℕ → X) (n : ℕ) := rangeFactorization f (u n)
  have hp : Continuous p := continuous_pi fun n ↦
    f.continuous.rangeFactorization.comp (continuous_apply n)
  have hs : Surjective p := by
    intro y
    choose a ha using fun n ↦ rangeFactorization_surjective (f := f) (y n)
    exact ⟨a, funext ha⟩
  have hk : IsCompact (range f) :=
    isCompact_iff_compactSpace.mpr (CoverGames.compact_of_power (h _ p hp hs))
  exact ⟨hk.bddAbove, hk.bddBelow⟩

/-- A projectively Menger countable power is itself pseudocompact. -/
theorem ProjectivelyMenger.pseudocompact_power (h : ProjectivelyMenger (ℕ → X)) :
    PseudocompactSpace (ℕ → X) :=
  pseudocompact_factor h.paired_power

/-- A countable power is projectively Rothberger exactly when its factor is strongly connected. -/
theorem ProjectivelyRothberger.power_iff :
    ProjectivelyRothberger (ℕ → X) ↔ StronglyConnectedSpace X := by
  constructor
  · intro h
    have := h.menger.pseudocompact_power
    exact FunctionallyCountable.power_iff.mp
      (FunctionallyCountable.of_projectivelySigmaCompact_rothberger
        ProjectivelySigmaCompact.of_pseudocompact h)
  exact fun h ↦ (FunctionallyCountable.power_iff.mpr h).projectivelyGamma.rothberger

end TopologyByExample
