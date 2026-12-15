/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Slices.FiniteT0.MapSearchExamples
public import TopologyByExample.Slices.FiniteT0.Stong

/-!
# A finite non-contractible space with the fixed-point property (TBE-OP-10459)

There is a finite space with the fixed-point property that is not contractible; being finite, it
is Noetherian.

The witness is the fourteen-point finite model of the circle `circleFppCode` of the finite-space
study, with the topology of upper sets. Its fixed-point property is the checked search
certificate `circleFpp_fpp`. A direct check shows that it has no beat points, so by Stong's
theorem it is not contractible. A finite space is Noetherian.

The lemmas on the model are in the namespace
`TopologyByExample.OpenProblems.Solutions.TbeOp10459.CircleModel`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologyByExample.FinitePoset TopologyByExample.FinitePoset.MapSearch.Examples

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10459

namespace CircleModel

section

attribute [local instance] decidableLTOfDecidableLE

/-- The circle model has no beat points. -/
theorem not_isBeatPoint : ∀ x : circleFppCode.Space, ¬ IsBeatPoint x := by
  decide +kernel

end

theorem fixedPointProperty : FixedPointProperty circleFppCode.Space :=
  fixedPointProperty_iff.2 circleFpp_fpp

theorem nontrivial : Nontrivial circleFppCode.Space := by
  rw [← Finite.one_lt_card_iff_nontrivial, Nat.card_eq_fintype_card]
  decide +kernel

theorem not_contractibleSpace : ¬ ContractibleSpace circleFppCode.Space := by
  have := nontrivial
  exact not_contractibleSpace_of_nontrivial not_isBeatPoint

theorem scatteredSpace : ScatteredSpace circleFppCode.Space := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  obtain ⟨a, ha⟩ := s.toFinite.exists_maximal hs
  refine ⟨a, ha.prop, Ici a, ?_, fun x hx ↦ ha.eq_of_ge hx.2 hx.1⟩
  exact (IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici a)).mem_nhds self_mem_Ici

end CircleModel

/-- TBE-OP-10459: a fourteen-point finite model of the circle has the fixed-point property, is
Noetherian, and is not contractible. -/
theorem curated100Frontier10459 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10459 :=
  ⟨circleFppCode.Space, inferInstance, CircleModel.fixedPointProperty, inferInstance,
    CircleModel.not_contractibleSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10459
