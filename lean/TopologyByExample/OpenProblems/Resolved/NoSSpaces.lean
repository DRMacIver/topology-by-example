/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Theorems.SpreadLindelofPFA
import TopologyByExample.Theorems.QuotientCoverProperties
import TopologyByExample.Theorems.QuotientPseudoNormal
import TopologyByExample.Theorems.Metacompactness

/-!
# Hereditarily separable regular spaces under the Proper Forcing Axiom

Under the Proper Forcing Axiom every regular space of countable spread is hereditarily Lindelöf, a
theorem of Todorčević which is formalised in the library. A regular Lindelöf space is completely
regular and paracompact, with no separation axiom needed, since both properties can be checked in
the quotient by indistinguishability. So a hereditarily separable regular space is then completely
regular and countably paracompact. Realcompact spaces and topological groups are regular. This gives
the consistency of the negations of five existence statements.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.NoSSpaces

open SetTheory

variable {X : Type} [TopologicalSpace X]

private theorem lindelof (h : PFA) [RegularSpace X] [HereditarilySeparableSpace X] :
    LindelofSpace X := by
  have : CountableSpread X := countableSpread_of_hereditarilySeparable
  have : HereditarilyLindelofSpace X := NoS.pfa_regular h
  infer_instance

private theorem countablyParacompact (h : PFA) [RegularSpace X] [HereditarilySeparableSpace X] :
    CountablyParacompactSpace X := by
  have := lindelof (X := X) h
  have : LindelofSpace (SeparationQuotient X) :=
    .of_continuous_surjective SeparationQuotient.continuous_mk SeparationQuotient.surjective_mk
  have : RegularSpace (SeparationQuotient X) := inferInstance
  have : ParacompactSpace (SeparationQuotient X) := inferInstance
  exact KolmogorovQuotient.countablyParacompactSpace_iff.mp inferInstance

private theorem regular_of_realcompact [RealcompactSpace X] : RegularSpace X :=
  RealcompactSpace.isClosedEmbedding_realEvaluation.isEmbedding.isInducing.regularSpace

private theorem regular_of_group (h : AdmitsTopologicalGroupStructure X) : RegularSpace X := by
  obtain ⟨_, _⟩ := h.out
  infer_instance

/-- Under the Proper Forcing Axiom every hereditarily separable realcompact space is countably
metacompact. -/
public theorem op7612_not (h : PFA) : ¬ FrontierMined.Curated100Frontier7612 := by
  rintro ⟨X, _, _, _, hn⟩
  have := regular_of_realcompact (X := X)
  have := countablyParacompact (X := X) h
  exact hn inferInstance

/-- Under the Proper Forcing Axiom every hereditarily separable realcompact space is countably
paracompact. -/
public theorem op7614_not (h : PFA) : ¬ FrontierMined.Curated100Frontier7614 := by
  rintro ⟨X, _, _, _, hn⟩
  have := regular_of_realcompact (X := X)
  exact hn (countablyParacompact h)

/-- Under the Proper Forcing Axiom every hereditarily separable topological group is countably
paracompact. -/
public theorem op7628_not (h : PFA) : ¬ FrontierMined.Curated100Frontier7628 := by
  rintro ⟨X, _, hg, _, hn⟩
  have := regular_of_group hg
  exact hn (countablyParacompact h)

/-- Under the Proper Forcing Axiom every hereditarily separable topological group is countably
metacompact. -/
public theorem op7761_not (h : PFA) : ¬ FrontierMined.Curated100Frontier7761 := by
  rintro ⟨X, _, hg, _, hn⟩
  have := regular_of_group hg
  have := countablyParacompact (X := X) h
  exact hn inferInstance

/-- Under the Proper Forcing Axiom every hereditarily separable regular space is completely
regular. -/
public theorem op9213_not (h : PFA) : ¬ FrontierMined.Curated100Frontier9213 := by
  rintro ⟨X, _, _, _, hn⟩
  have := lindelof (X := X) h
  have : NormalSpace X := inferInstance
  exact hn inferInstance

end TopologyByExample.OpenProblems.Resolved.NoSSpaces
