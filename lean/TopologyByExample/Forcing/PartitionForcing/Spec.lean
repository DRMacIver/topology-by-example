/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.Iterand.Described
public import TopologyByExample.Forcing.PartitionForcing.Test

/-!
# The iteration of the forcings with thin trees

Let `b` be a function on `ω₂` which belongs to the ground model. At the stage `β` of a countable
support iteration of length `ω₂` we use the forcing with thin trees for the family of `ℵ₁` closed
sets which the generic filter of the earlier stages decodes from the set `b β`
(`PartitionForcing.spec`, `PartitionForcing.stage_eval`). The iteration is proper, and over a model
of the continuum hypothesis it has the `ℵ₂`-chain condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

/-- The forcing with thin trees for the family which `g` decodes from `c`, in all transitive models,
with the formula for its order. -/
def thinDescribed (M : Set ZFSet.{u}) [TransitiveModel M] : Iterand.Described M where
  form := OrderOn
  par := constants (aleph1In M)
  X := finSeqs ZFSet.omega
  one := rndBinSeqs
  pure := pure_orderOn
  par_mem := constants_mem aleph1In_mem
  X_mem := finSeqs_mem_of_mem omega_mem
  one_mem := rndBinSeqs_mem
  one_subset := rndBinSeqs_subset_finSeqs
  poset N _ hN _ _ hc hg := thinPoset N (hN aleph1In_mem) (decode_mem (hN aleph1In_mem) hc hg)
  poset_one _ _ _ _ _ _ _ := rfl
  poset_subset _ _ _ _ _ _ _ _ hp _ hx :=
    rndBinSeqs_subset_finSeqs ((thinPoset_mem.mp hp).subset hx)
  form_iff _ _ _ _ _ _ _ _ hσ _ hτ := orderOn_iff hσ hτ fun i h h' ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | i <;> first | rfl | omega

section

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) {b β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The family used at stage `β`. -/
def family (b β : ZFSet.{u}) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  decode (aleph1In M.carrier) (entry b β) (genericSet P G)

variable (hG : IsGeneric P G) (hb : b ∈ M.carrier) (hβ : β ∈ M.carrier)

include hG hb hβ in
/-- The family used at stage `β` belongs to the extension at that stage. -/
theorem family_mem : family M P b β G ∈ (M.extend P hG).carrier :=
  decode_mem (subset_genericExtension P hG.one_mem aleph1In_mem)
    (subset_genericExtension P hG.one_mem (entry_mem hb hβ))
    (genericSet_mem_genericExtension P hG.toIsFilter)

/-- The forcing used at stage `β`. -/
abbrev stagePoset : ForcingPoset (M.extend P hG).carrier :=
  thinPoset (M.extend P hG).carrier (subset_genericExtension P hG.one_mem aleph1In_mem)
    (family_mem M P hG hb hβ)

end

variable (M : CTM.{u}) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iteration of length `ω₂` with bookkeeping function `b`. -/
def spec : CSIterSpec M (aleph2In M.carrier) := (thinDescribed M.carrier).spec hb

/-- Every iterand is the forcing for the family given by the bookkeeping. -/
theorem stage_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (spec M hb) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (spec M hb) hγ).eval hK =
      stagePoset M _ hK hb (trans aleph2In_mem hγ) :=
  (thinDescribed M.carrier).stage_eval_eq hb hγ hK

/-- All iterands are finitely decisive. -/
theorem spec_finitelyDecisive (γ) (hγ : γ ∈ aleph2In M.carrier) (K)
    (hK : IsGeneric (csIterPoset M (spec M hb) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    FinitelyDecisive (M.extend _ hK).carrier ((csIterStageQ M (spec M hb) hγ).eval hK) := by
  rw [stage_eval M hb hγ hK]
  exact thinPoset_finitelyDecisive _ _

/-- All iterands are proper. -/
theorem spec_proper : CSIterAllProper M (spec M hb) := fun γ hγ K hK ↦
  (spec_finitelyDecisive M hb γ hγ K hK).isProper

/-- The iterands consist of sets of finite sequences, so isomorphisms fix them. -/
theorem spec_isoFixed : CSIterStageIsoFixed M (spec M hb) :=
  (thinDescribed M.carrier).isoFixed hb fun _ ↦ id

/-- The iteration as a poset. -/
abbrev iter : ForcingPoset M.carrier := csIterPoset M (spec M hb) (ZFSet.mem_insert _ _)

/-- The iteration is proper. -/
theorem iter_proper : IsProperIn M.carrier (iter M hb) := csIter_isProper _ (spec_proper M hb)

/-- Under the continuum hypothesis the iteration has the `ℵ₂`-chain condition. -/
theorem iter_cc (hCH : CHIn M.carrier) : HasAleph2CC M.carrier (iter M hb) :=
  (hasKappaCC_aleph2In_iff _).mp
    (csIter_hasAleph2CC_of_ch _ hCH (spec_proper M hb) (spec_isoFixed M hb))

end TopologyByExample.Forcing.PartitionForcing
