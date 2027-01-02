/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Extremes.Patterns
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.CompactPoints.Internal
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.ThinSets.Sentence
public import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Sentence

/-!
# Joint set-theoretic hypotheses for the two frontiers

Read the thirteen exact signs off the proposed answer set. Outside CH we arrange
continuum ℵ₂. For perfect normality in the absence of Martin's axiom we also
arrange three principles about free sequences, points and thin sets. All these
requirements are tested by a single sentence in the same model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.TopologicalExtremes

open Forcing Question

/-- The thirteen questions with exact translations, in the order of the forcing library. -/
def profile (s : Answers) : UniverseProfile where
  ch := decide (BN ∈ s)
  largePower := decide (X ∈ s)
  smallSplitting := decide (D ∈ s)
  largeTower := decide (C ∈ s)
  largeBounding := decide (Hu ∈ s)
  largeDominating := decide (Me ∈ s)
  largeCovering := decide (R ∈ s)
  largeUniformity := decide (M ∈ s)
  noQSet := decide (E ∈ s)
  borel := decide (Z ∈ s)
  martin := decide (Co ∈ s)
  souslinHypothesis := decide (O ∈ s)
  closedPartition := decide (Pa ∈ s)

/-- Sufficient hypotheses for each of the nine sets. The conditions on the additional
hypotheses depend only on the proposed answer set. -/
def Hypotheses (s : Answers) (N : Set ZFSet.{0}) [TransitiveModel N] : Prop :=
  (profile s).Holds N ∧
    (BN ∉ s → ContinuumEqAleph2In N) ∧
    (Hu ∈ s → Co ∉ s →
      SplittingFarHasFreeSequenceIn N ∧ SeqCompactPointsFullIn N ∧ ThinSetPrincipleIn N)

/-- The hypotheses hold together in one countable transitive model. -/
def Witnessed (s : Answers) : Prop :=
  ∃ N : CTM.{0}, Hypotheses s N.carrier

/-- A fixed sentence for each set, correct in every transitive model. -/
noncomputable def sentence (s : Answers) : SentenceFor (Hypotheses s) := by
  let continuum : SentenceFor.{0} (fun M _ => ContinuumEqAleph2In M) :=
    ⟨continuumEqAleph2Sentence, isSentence_continuumEqAleph2Sentence,
      fun _ _ ↦ satisfies_continuumEqAleph2Sentence_iff⟩
  let free : SentenceFor SplittingFarHasFreeSequenceIn :=
    .ofExists SplittingFarHasFreeSequenceIn.exists_sentence
  let points : SentenceFor SeqCompactPointsFullIn :=
    .ofExists SeqCompactPointsFullIn.exists_sentence
  let thin : SentenceFor ThinSetPrincipleIn := .ofExists ThinSetPrincipleIn.exists_sentence
  let add {φ ψ : ModelAssertion.{0}} (a : SentenceFor φ) (p : Prop) (b : SentenceFor ψ) :
      SentenceFor (fun N _ ↦ φ N ∧ (p → ψ N)) := by
    by_cases h : p
    · exact (a.and b).congr fun _ _ ↦ by simp [h]
    · exact a.congr fun _ _ ↦ by simp [h]
  exact (add (add (profile s).sentence (BN ∉ s) continuum) (Hu ∈ s ∧ Co ∉ s)
    (free.and (points.and thin))).congr fun _ _ ↦ by simp only [Hypotheses, and_assoc, and_imp]

/-- The certificate is for the hypotheses. Their topological consequences are proved
separately in the ambient theory. -/
noncomputable def Witnessed.consistent {s : Answers} (h : Witnessed s) :
    ConsistentWithZFC (Hypotheses s Set.univ) where
  sentence := (sentence s).formula
  isSentence := (sentence s).closed
  faithful := (sentence s).correct _
  model := h.imp fun N hN ↦ ((sentence s).correct N.carrier).mpr hN

end TopologyByExample.TopologicalExtremes
