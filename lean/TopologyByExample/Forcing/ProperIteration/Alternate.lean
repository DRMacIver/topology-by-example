/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Mix
public import TopologyByExample.Forcing.ProperIteration.Continuum
public import TopologyByExample.Forcing.ProperIteration.Souslin

/-!
# The alternating iteration and Souslin's hypothesis

Over a model of the continuum hypothesis, let two iterands satisfy the isomorphism condition, let
the first add reals and let the second destroy all Souslin trees. Then the last model of the
iteration which alternates them has the same alephs as the ground model, `𝔠 = ℵ₂` and no Souslin
tree, and `2^ℵ₁ > 𝔠` if `2^ℵ₁ > ℵ₂` in the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}}

/-- If both iterands satisfy the isomorphism condition, then so do all iterands of the
iteration. -/
theorem allPic_mix {κ S : ZFSet.{u}} {A B : CSIterSpec M κ} (hS : S ∈ M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) : AllPic (mix A B hS) := by
  intro γ hγ G hG
  by_cases hs : γ ∈ S
  exacts [mix_of_mem hS hA hγ hs hG, mix_of_notMem hS hB hγ hs hG]

variable {A B : CSIterSpec M (aleph2In M.carrier)}

/-- If both iterands satisfy the isomorphism condition, then so do all iterands of the alternating
iteration. -/
theorem allPic_alternate (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) : AllPic (alternate A B) :=
  allPic_mix _ hA hB

/-- **The alternating iteration.** Over a model of the continuum hypothesis, let two iterands
satisfy the isomorphism condition, let the first add reals and let the second destroy all Souslin
trees of the models with the same `ω₁` as the ground model. The countable support iteration of
length `ω₂` which alternates them preserves alephs and forces `𝔠 = ℵ₂` and that there is no Souslin
tree. If `2^ℵ₁ > ℵ₂` in the ground model, then `2^ℵ₁ > 𝔠` in the last model. -/
theorem alternate_spec (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hAr : Supplies A AddsReal)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hBd : Supplies B fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier → DestroysSouslinTrees N Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M (alternate A B) (ZFSet.mem_insert _ _)) G) :
    (∀ n, alephNatIn (M.extend _ hG).carrier n = alephNatIn M.carrier n) ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier ∧
      (¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
          (aleph2In M.carrier) → ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier) := by
  have h := allPic_alternate hA hB
  refine ⟨h.alephNatIn_eq hCH hG, h.continuumEqAleph2In hCH hG fun α hα ↦ ?_,
    h.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ ?_, h.not_powerAleph1EqContinuumIn hCH hG⟩
  · obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).1
    exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ mix_of_mem _ hAr hβ he hK⟩
  · obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).2
    exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ mix_of_notMem _ hBd hβ he hK
      (iter_aleph1 h.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩

end TopologyByExample.Forcing.ProperIteration
