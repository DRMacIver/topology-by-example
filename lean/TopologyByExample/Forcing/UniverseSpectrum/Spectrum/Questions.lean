/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lottery.Sentence
public import TopologyByExample.Forcing.CountablyClosed.LargePower
public import TopologyByExample.Forcing.MartinAxiom.Formulas
public import TopologyByExample.Forcing.MartinAxiom.Models
public import TopologyByExample.Forcing.MartinAxiom.Sentences
public import TopologyByExample.Forcing.Principles.BorelConjecture
public import TopologyByExample.Forcing.Principles.Meagre
public import TopologyByExample.Forcing.Principles.Sentences
public import TopologyByExample.Forcing.Sentences.Cardinals
public import TopologyByExample.Forcing.Sentences.Reals
public import TopologyByExample.Forcing.UniverseSpectrum.TreeSentences.Sentences

/-!
# Closed questions for thirteen model predicates

Use one sentence for each field of the universe profile. Negative
fields have the polarity of the profile, so the same Boolean vector
works for the predicates of the profile and the comparisons with the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.UniverseProfile

universe u

namespace Test

/-- The continuum hypothesis. -/
def ch : SentenceFor.{u} (fun M _ => CHIn M) :=
  ⟨chSentence, isSentence_chSentence, fun _ _ => satisfies_chSentence_iff⟩

/-- The power of the first uncountable cardinal is larger than the continuum. -/
def power : SentenceFor.{u} (fun N _ => ¬ PowerAleph1EqContinuumIn N) :=
  SentenceFor.neg (φ := PowerAleph1EqContinuumIn)
    ⟨powerAleph1EqContinuumSentence, isSentence_powerAleph1EqContinuumSentence,
      fun _ _ => satisfies_powerAleph1EqContinuumSentence_iff⟩

/-- The splitting number is the first uncountable cardinal. -/
def splitting : SentenceFor.{u} SplittingNumberEqAleph1In :=
  ⟨splittingNumberEqAleph1Sentence, isSentence_splittingNumberEqAleph1Sentence,
    fun _ _ => satisfies_splittingNumberEqAleph1Sentence_iff⟩

/-- The tower number exceeds the first uncountable cardinal. -/
def tower : SentenceFor.{u} (fun N _ => ¬ TowerNumberEqAleph1In N) :=
  SentenceFor.neg (φ := TowerNumberEqAleph1In)
    ⟨towerNumberEqAleph1Sentence, isSentence_towerNumberEqAleph1Sentence,
      fun _ _ => satisfies_towerNumberEqAleph1Sentence_iff⟩

/-- The bounding number exceeds the first uncountable cardinal. -/
def bounding : SentenceFor.{u} (fun N _ => ¬ BoundingNumberEqAleph1In N) :=
  SentenceFor.neg (φ := BoundingNumberEqAleph1In)
    ⟨boundingNumberEqAleph1Sentence, isSentence_boundingNumberEqAleph1Sentence,
      fun _ _ => satisfies_boundingNumberEqAleph1Sentence_iff⟩

/-- The dominating number exceeds the first uncountable cardinal. -/
def dominating : SentenceFor.{u} (fun N _ => ¬ DominatingNumberEqAleph1In N) :=
  SentenceFor.neg (φ := DominatingNumberEqAleph1In)
    ⟨dominatingNumberEqAleph1Sentence, isSentence_dominatingNumberEqAleph1Sentence,
      fun _ _ => satisfies_dominatingNumberEqAleph1Sentence_iff⟩

/-- The meagre covering number exceeds the first uncountable cardinal. -/
def covering : SentenceFor.{u} (fun N _ => ¬ MeagreCoveringEqAleph1In N) :=
  (SentenceFor.ofExists (φ := MeagreCoveringEqAleph1In)
    (HasSentence.of_uniform uniform_meagreCovering)).neg

/-- The meagre uniformity number exceeds the first uncountable cardinal. -/
def uniformity : SentenceFor.{u} (fun N _ => ¬ MeagreUniformityEqAleph1In N) :=
  (SentenceFor.ofExists (φ := MeagreUniformityEqAleph1In)
    (HasSentence.of_uniform uniform_meagreUniformity)).neg

/-- All Q-sets are countable. -/
def noQSet : SentenceFor.{u} (fun N _ => ¬ ExistsQSetIn N) :=
  (SentenceFor.ofExists (φ := ExistsQSetIn) existsQSet_sentence).neg

/-- The library's internal Borel principle. -/
def borel : SentenceFor.{u} BorelIn := .ofExists (HasSentence.of_uniform BorelIn.uniform)

/-- Martin's axiom for the first uncountable cardinal. -/
def martin : SentenceFor.{u} MartinAxiomAleph1In :=
  ⟨martinAxiomAleph1Sentence, isSentence_martinAxiomAleph1Sentence,
    fun _ _ => satisfies_martinAxiomAleph1Sentence_iff⟩

/-- Souslin's hypothesis. -/
def souslin : SentenceFor.{u} (fun N _ => ¬ ExistsBinarySouslinTreeIn N) :=
  SentenceFor.neg (φ := ExistsBinarySouslinTreeIn)
    ⟨existsBinarySouslinTreeSentence, isSentence_existsBinarySouslinTreeSentence,
      fun _ _ => satisfies_existsBinarySouslinTreeSentence_iff⟩

/-- The closed partition property. -/
def partition : SentenceFor.{u} ClosedPartitionIn := .ofExists closedPartition_sentence

end Test

end TopologyByExample.Forcing.UniverseProfile
