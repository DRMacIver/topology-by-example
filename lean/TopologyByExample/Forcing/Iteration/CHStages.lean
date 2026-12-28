/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CH

/-!
# Proper iterations with the continuum hypothesis at the stages

The three properties of a countable support iteration of length `ω₂` from which the values of the
cardinals in its last model are computed: the iterands are proper, the iteration has the
`ℵ₂`-chain condition, and it forces the continuum hypothesis at every stage before the last. They
hold over a model of the continuum hypothesis if the iterands satisfy an isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)}

/-- An iteration of length `ω₂` with proper iterands and the `ℵ₂`-chain condition which forces the
continuum hypothesis at every stage before the last. -/
structure CHStages (spec : CSIterSpec M (aleph2In M.carrier)) : Prop where
  /-- The iterands are proper. -/
  proper : CSIterAllProper M spec
  /-- The iteration has the `ℵ₂`-chain condition. -/
  aleph2CC : HasAleph2CC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _))
  /-- The continuum hypothesis holds at every stage before the last. -/
  ch : ∀ {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) G),
      CHIn (M.extend _ hG).carrier

/-- Every stage is proper. -/
theorem CHStages.isProper_stage (h : CHStages spec) {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    IsProperIn M.carrier (csIterPoset M spec hα) :=
  csIter_isProper_of_shelahIH spec hα (csIter_shelah_extension spec h.proper hα)

/-- An iteration whose iterands are proper and have isomorphic stages, over a model of the continuum
hypothesis. -/
theorem _root_.TopologyByExample.Forcing.csIter_chStages
    (spec : CSIterSpec M (aleph2In M.carrier)) (hCH : CHIn M.carrier)
    (hp : CSIterAllProper M spec) (hi : CSIterStageIsoFixed M spec) : CHStages spec :=
  ⟨hp, (hasKappaCC_aleph2In_iff _).mp (csIter_hasAleph2CC_of_ch spec hCH hp hi),
    csIter_ch spec hCH hp hi⟩

end TopologyByExample.Forcing.ProperIteration
