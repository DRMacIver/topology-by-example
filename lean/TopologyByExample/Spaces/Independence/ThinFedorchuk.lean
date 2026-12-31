/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Independence.FedorchukFibres
public import TopologyByExample.Theorems.Independence.ThinTrace
public import TopologyByExample.Theorems.Independence.Cocountable
public import TopologyByExample.Theorems.Independence.PointFamilies
public import TopologyByExample.Theorems.CoreCompactStrongFan
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# A perfectly normal scattered subspace of Fedorchuk's compactum

The trace determined by first exits has only countable and cocountable
closed sets. It inherits the absence of injective convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace ThinFedorchuk

open OrdinalCombinatorics

/-- The first-exit construction works around any point of the compactum. -/
theorem exists_space {d : Diamond} (p : Fedorchuk.Space d) :
    ∃ S : Set (Fedorchuk.Space d), #S = ℵ₁ ∧ p ∉ S ∧ LocallyCountableSpace S ∧
      ScatteredSpace S ∧ ClosedSizes S ∧
      ∃ E, Captures p E ∧ (∀ i, 2 ^ 𝔠 ≤ #(E i)) ∧ IsExitTrace E S := by
  obtain ⟨E, h, he⟩ := fedorchuk_fibres p
  obtain ⟨S, hc, hp, hl, hs, ht, hd⟩ := h.trace
  exact ⟨S, hc, hp, hl, hs, hd, E, h, he, ht⟩

variable (d : Diamond)

/-- A first-exit trace in Fedorchuk's compactum. -/
def carrier : Set (Fedorchuk.Space d) :=
  (exists_space (Classical.arbitrary (Fedorchuk.Space d))).choose

/-- The chosen trace with the subspace topology. -/
abbrev Space := ↥(carrier d)

/-- The trace has the cardinality of the continuum under diamond. -/
theorem cardinality : #(Space d) = 𝔠 :=
  (exists_space (Classical.arbitrary (Fedorchuk.Space d))).choose_spec.1.trans
    (Diamond.continuum_hypothesis d).symm

/-- The trace has continuum many points. -/
instance : Uncountable (Space d) :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq (cardinality d).symm)

/-- Initial segments are countable neighbourhoods. -/
theorem locallyCountable : LocallyCountableSpace (Space d) :=
  (exists_space (Classical.arbitrary (Fedorchuk.Space d))).choose_spec.2.2.1

/-- Every nonempty subset has an isolated first point. -/
theorem scattered : ScatteredSpace (Space d) :=
  (exists_space (Classical.arbitrary (Fedorchuk.Space d))).choose_spec.2.2.2.1

/-- Every closed set is countable or cocountable. -/
theorem closedSizes : ClosedSizes (Space d) :=
  (exists_space (Classical.arbitrary (Fedorchuk.Space d))).choose_spec.2.2.2.2.1

/-- Normality is inherited from the completely normal compactum. -/
theorem perfectlyNormal : PerfectlyNormalSpace (Space d) :=
  have : CompletelyNormalSpace (Space d) := IsInducing.subtypeVal.completelyNormalSpace
  have := locallyCountable d
  (closedSizes d).perfectlyNormal

/-- There is no injective convergent sequence, even in the ambient space. -/
theorem no_sequence : ¬ HasNontrivialConvergentSequence (Space d) := by
  rintro ⟨⟨f, x, hf, ht⟩⟩
  exact Fedorchuk.not_hasNontrivialConvergentSequence
    ⟨⟨Subtype.val ∘ f, x.val, Subtype.val_injective.comp hf,
      (continuous_subtypeVal.tendsto x).comp ht⟩⟩

/-- Strong fan tightness passes down from the compactum. -/
theorem strongFan : FanTightness .one (Space d) := by
  have := Fedorchuk.countablyTightSpace d
  have : CoreCompactSpace (Fedorchuk.Space d) := coreCompactSpace_of_locallyCompactSpace
  exact FanTightness.of_isEmbedding IsEmbedding.subtypeVal CoreCompactSpace.strongFanTightness

/-- The trace inherits Pytkeev families from the compactum. -/
theorem pytkeev : PytkeevSpace (Space d) :=
  have := Fedorchuk.countablyTightSpace d
  pytkeev_compact_subtype _

/-- Each real-valued continuous map has countable range. -/
theorem functionallyCountable : FunctionallyCountable (Space d) :=
  (closedSizes d).functionallyCountable

/-- The cocountable filter is Cauchy but cannot converge. -/
theorem not_dieudonneComplete : ¬ DieudonneCompleteSpace (Space d) :=
  have : SeparableSpace (Space d) := HereditarilySeparableSpace.out _
  have := locallyCountable d
  (closedSizes d).not_dieudonneComplete

/-- Decreasing uncountable tails cannot be expanded to open sets with
empty intersection. -/
theorem not_delta : ¬ DeltaSetSpace (Space d) := (closedSizes d).not_delta

end ThinFedorchuk

end TopologyByExample.Independence
