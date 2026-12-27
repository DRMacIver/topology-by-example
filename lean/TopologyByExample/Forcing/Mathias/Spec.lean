/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Described
public import TopologyByExample.Forcing.Iteration.SequenceIterands
public import TopologyByExample.Forcing.Mathias.Pieces

/-!
# The countable support iteration of Mathias forcing

Conditions of Mathias forcing are coded by sets of finite sequences, and the order is given by a
bounded formula. So there is a countable support iteration of length `ω₂` whose iterand at each
stage is Mathias forcing of the extension by that stage (`mathiasIterSpec`,
`mathiasIterStageQ_eval`). The iteration is proper, and over a model of CH all its initial segments
have the `ℵ₂`-chain condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Mathias

/-- Mathias forcing in all transitive models, with the formula for its order. -/
def mathiasDescribed (M : Set ZFSet.{u}) [TransitiveModel M] : Iterand.Described M where
  form _ ρ := OrderOn (ρ 0) (ρ 1) (ρ 2) (ρ 3)
  par := fun | 2 => finSeqs ZFSet.omega | _ => ZFSet.omega
  X := finSeqs ZFSet.omega
  one := code ∅ ZFSet.omega
  pure := (delta0_orderOn 0 1 2 3).toPureFormula
  par_mem i := by
    split
    exacts [finSeqs_mem_of_mem omega_mem, omega_mem]
  X_mem := finSeqs_mem_of_mem omega_mem
  one_mem := code_mem (empty_mem M) omega_mem
  one_subset := ZFSet.sep_subset
  poset N _ _ _ _ _ _ := mathiasPoset N
  poset_one _ _ _ _ _ _ _ := rfl
  poset_subset _ _ _ _ _ _ _ _ hp := by
    obtain ⟨s, A, -, rfl⟩ := mem_mathiasP.mp hp
    exact ZFSet.sep_subset
  form_iff _ _ _ _ _ _ _ _ hσ _ hτ := (orderOn_iff hσ hτ).trans mem_mathiasLe.symm

variable (M : CTM.{u})

/-- The countable support iteration of Mathias forcing of length `ω₂`. -/
def mathiasIterSpec : CSIterSpec M (aleph2In M.carrier) :=
  (mathiasDescribed M.carrier).spec (empty_mem _)

/-- The poset of the countable support iteration of Mathias forcing of length `ω₂`. -/
def mathiasIterPoset : ForcingPoset M.carrier :=
  csIterPoset M (mathiasIterSpec M) (ZFSet.mem_insert _ _)

/-- Every iterand is Mathias forcing of the preceding extension. -/
theorem mathiasIterStageQ_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (mathiasIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (mathiasIterSpec M) hγ).eval hK = mathiasPoset (M.extend _ hK).carrier :=
  (mathiasDescribed M.carrier).stage_eval_eq _ hγ hK

/-- All iterands of the Mathias iteration are proper. -/
theorem mathiasIterSpec_allProper : CSIterAllProper M (mathiasIterSpec M) :=
  (mathiasDescribed M.carrier).allProper _ fun _ _ _ _ _ _ ↦ mathiasPoset_isProper

/-- The iteration of Mathias forcing is proper. -/
theorem mathiasIterPoset_isProper : IsProperIn M.carrier (mathiasIterPoset M) :=
  csIter_isProper _ (mathiasIterSpec_allProper M)

/-- The iterands are invariant under the isomorphisms used for the chain condition. -/
theorem mathiasIterSpec_isoFixed : CSIterStageIsoFixed M (mathiasIterSpec M) :=
  (mathiasDescribed M.carrier).isoFixed _ fun _ ↦ id

/-- Over a model of CH, the iteration of Mathias forcing has the `ℵ₂`-chain condition. -/
theorem mathiasIterPoset_hasAleph2CC (hCH : CHIn M.carrier) :
    HasAleph2CC M.carrier (mathiasIterPoset M) :=
  (hasKappaCC_aleph2In_iff _).mp
    (csIter_hasAleph2CC_of_ch _ hCH (mathiasIterSpec_allProper M) (mathiasIterSpec_isoFixed M))

/-- Over CH, all initial segments of the iteration satisfy the `ℵ₂`-chain condition. -/
theorem mathiasIter_stage_hasAleph2CC (hCH : CHIn M.carrier)
    {γ : ZFSet.{u}} (hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasAleph2CC M.carrier (csIterPoset M (mathiasIterSpec M) hγ) :=
  csIter_stage_hasAleph2CC _ (mathiasIterPoset_hasAleph2CC M hCH) hγ

end TopologyByExample.Forcing
