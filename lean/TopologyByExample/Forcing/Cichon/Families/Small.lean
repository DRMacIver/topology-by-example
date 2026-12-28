/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Range
import TopologyByExample.Forcing.Definability.Choice

/-!
# Bounded internal choices preserve cardinal bounds

When every element of a small set has a possible partner in a second
set and the relation is definable, an internal selector gives a small
set of partners. Each member of either set is related to some member
of the other.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

/-- The model contains d and an injection of d into K. -/
def Small (N : Set ZFSet.{u}) (K d : ZFSet.{u}) : Prop :=
  d ∈ N ∧ HasInjectionIn N d K

/-- The two sets are matched in both directions by R, with no uniqueness requirement. -/
def Matched (D F : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  (∀ d ∈ D, ∃ f ∈ F, R d f) ∧ ∀ f ∈ F, ∃ d ∈ D, R d f

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K D Y : ZFSet.{u}}
variable {R : ZFSet.{u} → ZFSet.{u} → Prop}

theorem Small.matching (hD : Small N K D) (hK : K ∈ N) (hY : Y ∈ N) (hr : Definable2 N R)
    (h : ∀ d ∈ D, ∃ y ∈ Y, R d y) :
    ∃ F, Small N K F ∧ F ⊆ Y ∧ Matched D F R := by
  obtain ⟨U, hU, hf, hu⟩ := exists_selector_of_definable hD.1 hY hr h
  have hm := ran_mem hU
  have hi := hasInjectionIn_of_hasSurjectionIn hm hD.1 ⟨U, hU, surjection_ran hf⟩
  refine ⟨ran U, ⟨hm, hasInjectionIn_trans hm hD.1 hK hi hD.2⟩, ?_, ?_, ?_⟩
  · intro y hy
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (pair_mem_prod.mp (hf.1 hx)).2
  · intro d hd
    have hp := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hd)
    exact ⟨_, mem_ran.mpr ⟨d, hp⟩, hu d hd⟩
  · intro y hy
    obtain ⟨d, hd⟩ := mem_ran.mp hy
    have he := (pair_mem_prod.mp (hf.1 hd)).1
    exact ⟨d, he, apply_eq_of_mem (isFunction_of_isFunc hf) hd ▸ hu d he⟩

end TopologyByExample.Forcing.Reflection
