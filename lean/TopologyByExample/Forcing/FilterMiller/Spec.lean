/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Poset
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.Iterand.Described
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# The iteration of the forcing with big families

Conditions are coded by sets of finite sequences, and the order is given by a bounded formula. So
there is a countable support iteration of length `ω₂` whose iterand at each stage is the forcing
with big families of the extension by that stage (`FilterMiller.iterSpec`,
`FilterMiller.iterStageQ_eval`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel

/-- The forcing with big families in all transitive models, with the formula for its order. The
variables `9` and `10` of the formula are renamed, since the iteration reserves them. -/
def described (M : Set ZFSet.{u}) [TransitiveModel M] : Iterand.Described M where
  form _ ρ := OrderOn fun n ↦ ρ (match n with | n + 9 => n + 11 | n => n)
  par := fun | n + 11 => par (n + 7) | n => par (n - 2)
  X := finSeqs ZFSet.omega
  one := cd topPre
  pure := (orderOn_pure.reindex _).toPureFormula
  par_mem n := by split <;> exact par_mem _
  X_mem := natSeqs_mem
  one_mem := realP_top.cd
  one_subset := cd_subset _
  poset N _ _ _ _ _ _ := fmPoset N
  poset_one _ _ _ _ _ _ _ := rfl
  poset_subset _ _ _ _ _ _ _ _ hp := by
    obtain ⟨q, o, -, -, rfl⟩ := mem_fmP.mp hp
    exact cd_subset q
  form_iff _ _ _ _ _ _ _ σ hσ τ hτ := by
    refine Iff.trans (Iff.of_eq (congrArg OrderOn ?_)) (pair_mem_fmLe_iff hσ hτ).symm
    funext n
    rcases n with _ | _ | _ | _ | _ | _ | _ | _ | _ | n <;> rfl

variable (M : CTM.{u})

/-- The countable support iteration of length `ω₂` of the forcing with big families. -/
def iterSpec : CSIterSpec M (aleph2In M.carrier) := (described M.carrier).spec (empty_mem _)

/-- The iteration as a poset. -/
def iterPoset : ForcingPoset M.carrier :=
  csIterPoset M (iterSpec M) (ZFSet.mem_insert _ _)

/-- Every iterand is the forcing with big families of the preceding extension. -/
theorem iterStageQ_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (iterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (iterSpec M) hγ).eval hK = fmPoset (M.extend _ hK).carrier :=
  (described M.carrier).stage_eval_eq _ hγ hK

/-- The iterands are invariant under the isomorphisms used for the chain condition. -/
theorem iterSpec_isoFixed : CSIterStageIsoFixed M (iterSpec M) :=
  (described M.carrier).isoFixed _ fun _ ↦ id

end TopologyByExample.Forcing.FilterMiller
