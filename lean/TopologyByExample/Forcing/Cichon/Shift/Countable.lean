/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Continuum
public import TopologyByExample.Forcing.Cichon.Families.Small
public import TopologyByExample.Forcing.Cichon.Renumber.Countable
public import TopologyByExample.Forcing.Collapse.CH

/-!
# The size of the CH collapse

A sequence of elements of the continuum can be coded by a subset
of ω × ω. The collapse consists of countable partial functions
between two sets of size at most the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {θ X : ZFSet.{u}}

theorem ContinuumIn.sequences (h : ContinuumIn M θ) (hx : Small M θ X) :
    Small M θ (funsIn M omega X) := by
  have hw : omega ∈ M := omega_mem
  have hp := powersetIn_mem hw
  have hw2 := prod_mem hw hw
  have hi := hasInjectionIn_trans hx.1 h.1 hp hx.2 h.2.2.1
  have h₁ := hasInjectionIn_funsIn_of_codomain hw hx.1 hp hi
  have h₂ := hasInjectionIn_funsIn_powersetIn hw hw
  have h₃ := hasInjectionIn_powersetIn_of_hasInjectionIn hw2 hw hasInjectionIn_omega_prod_omega
  have hm := funsIn_mem hw hx.1
  refine ⟨hm, hasInjectionIn_trans hm hp h.1 ?_ h.2.2.2⟩
  exact hasInjectionIn_trans hm (funsIn_mem hw hp) hp h₁
    (hasInjectionIn_trans (funsIn_mem hw hp) (powersetIn_mem hw2) hp h₂ h₃)

theorem ContinuumIn.collapse_bound (h : ContinuumIn M θ) (ho : omega ⊆ θ) :
    HasInjectionIn M (collapsePoset M).P θ := by
  have hw : omega ∈ M := omega_mem
  have hp := powersetIn_mem hw
  have ht := h.sequences (X := θ) ⟨h.1, hasInjectionIn_of_subset h.1 (fun _ hx => hx)⟩
  exact countable_partials_size h.1 h.2.1 ho ht.2 aleph1In_mem hp
    (hasInjectionIn_trans aleph1In_mem hp h.1 (hasInjectionIn_cardSuccIn_powersetIn hw)
      h.2.2.2) h.2.2.2

end TopologyByExample.Forcing.Reflection
