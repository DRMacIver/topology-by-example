/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Stages
import all TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.SmallFamilies
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# The continuum after the iteration

Over a model of the continuum hypothesis, let the iterands of a countable support iteration of
length `ω₂` satisfy the isomorphism condition. Then `𝔠 ≤ ℵ₂` in the last model, and `𝔠 = ℵ₂` if
cofinally many iterands add reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

section CHStages

variable {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hAll : CHStages spec) (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hAll

/-- If cofinally many iterands add reals, then `𝔠 = ℵ₂` in the last model. -/
theorem CHStages.continuumEqAleph2In
    (hr : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ AddsRealAt spec β) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
    (hAll.not_chIn hG hr), hAll.continuum_le hG⟩

/-- If `2^ℵ₁ > ℵ₂` in the ground model, then `2^ℵ₁ > 𝔠` in
the last model. -/
theorem CHStages.not_powerAleph1EqContinuumIn (h : ¬ HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier := fun hi ↦
  hAll.not_powerset_aleph1_le hG h (hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
    (powersetIn_mem omega_mem) aleph2In_mem hi (hAll.continuum_le hG))

end CHStages

section AllPic

variable {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hAll : AllPic spec) (hCH : CHIn M.carrier)
  (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hAll hCH

/-- The iteration gives `𝔠 ≤ ℵ₂`. -/
theorem AllPic.continuum_le :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (aleph2In (M.extend _ hG).carrier) :=
  (hAll.chStages hCH).continuum_le hG

/-- If cofinally many iterands add reals, then `𝔠 = ℵ₂` in the last model. -/
theorem AllPic.continuumEqAleph2In
    (hr : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ AddsRealAt spec β) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  (hAll.chStages hCH).continuumEqAleph2In hG hr

/-- If `2^ℵ₁ > ℵ₂` in the ground model, then `2^ℵ₁ > 𝔠` in
the last model. -/
theorem AllPic.not_powerAleph1EqContinuumIn (h : ¬ HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_powerAleph1EqContinuumIn hG h

end AllPic

end TopologyByExample.Forcing.ProperIteration
