/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Over
public import TopologyByExample.Forcing.Cichon.Renumber.Successor
public import TopologyByExample.Forcing.Cichon.Shift.Countable
public import TopologyByExample.Forcing.PowerFunction.PowerAleph1

/-!
# Prescribing the ground for the Cichoń diagram

Collapse the old continuum to the first uncountable cardinal.
Countable closure preserves that cardinal and the size of the forcing
protects every larger ground cardinal above the old continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {θ κ : ZFSet.{u}}

/-- A later continuum admits every ordinal injected into the earlier one. -/
theorem ContinuumIn.compare (h : ContinuumIn M θ) (hs : M ⊆ N)
    (hk : HasInjectionIn N (powersetIn N omega) κ) (hm : κ ∈ N) : HasInjectionIn N θ κ := by
  have hp := powersetIn_mem (M := M) omega_mem
  have hp' := powersetIn_mem (M := N) omega_mem
  exact hasInjectionIn_trans (hs h.1) hp' hm
    (hasInjectionIn_trans (hs h.1) (hs hp) hp' (h.2.2.1.in_larger_model hs)
      (hasInjectionIn_old_powerset hs omega_mem)) hk

theorem ContinuumIn.le (h : ContinuumIn M θ) (hs : M ⊆ N) (hθ : IsCardinalIn N θ)
    (hk : ContinuumIn N κ) : θ ⊆ κ := by
  rcases hk.2.1.1.mem_trichotomous hθ.1 with hlt | he | hgt
  · exact (hθ.2 κ hlt (h.compare hs hk.2.2.2 hk.1)).elim
  · rw [he]
  · exact hk.2.1.1.isTransitive _ hgt

theorem ContinuumIn.renumber {W : CTM.{u}} (h : ContinuumIn W.carrier θ) (hw : omega ∈ θ)
    {H : Set ZFSet.{u}} (hh : IsGeneric (collapsePoset W.carrier) H) (n : ℕ) :
    (cardSuccIn W.carrier)^[n + 1] θ =
      alephNatIn (W.extend (collapsePoset W.carrier) hh).carrier (n + 2) :=
  Reflection.renumber W _ h.1 h.2.1 hw (h.collapse_bound (h.2.1.1.isTransitive _ hw)) hh
    (sigmaClosed_aleph1In_eq W _ collapsePoset_isSigmaClosed hh)
    (h.compare hh.base_subset (collapsePoset_CH W hh) aleph1In_mem) n

end TopologyByExample.Forcing.Reflection
