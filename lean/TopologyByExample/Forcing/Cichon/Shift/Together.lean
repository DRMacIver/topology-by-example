/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Shift.Ground
public import TopologyByExample.Forcing.Cichon.SmallChange.Aleph
public import TopologyByExample.Forcing.Cichon.System.Exchange

/-!
# The effect of the same collapse in two grounds

Let θ be the continuum of the first model. A second model with the
same size continuum may have many additional reals. If the old
collapse adds no further reals there and the first uncountable
cardinal is unchanged, the continuum becomes ℵ₁ in both models.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet TransitiveModel Cichon

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {θ : ZFSet.{u}}

theorem SameReals.ch_of_injection (hr : SameReals M N) (h : ContinuumIn M θ)
    (hi : HasInjectionIn N θ (aleph1In N)) : CHIn N := by
  have hp := powersetIn_mem (M := M) omega_mem
  have hb : omegaFunsIn M ∈ M := omegaFunsIn_mem
  have he : HasInjectionIn M (omegaFunsIn M) θ :=
    hasInjectionIn_trans hb hp h.1 baire_to_power h.2.2.2
  have he' := he.in_larger_model hr.subset
  rw [hr.space] at he'
  have hw := powersetIn_mem (M := N) omega_mem
  exact hasInjectionIn_trans hw (hr.subset h.1) aleph1In_mem
    (hasInjectionIn_trans hw omegaFunsIn_mem (hr.subset h.1) power_to_baire he') hi

variable {W : CTM.{u}} {P : ForcingPoset W.carrier} {G H : Set ZFSet.{u}}

theorem ContinuumIn.collapse_over (ht : ContinuumIn W.carrier θ)
    (hg : IsGeneric P G)
    (hh : IsGeneric (collapsePoset W.carrier) H)
    (hk : IsGeneric ((collapsePoset W.carrier).over hg.base_subset) H)
    (ha : aleph1In ((W.extend P hg).extend _ hk).carrier =
      aleph1In (W.extend (collapsePoset W.carrier) hh).carrier) :
    HasInjectionIn ((W.extend P hg).extend _ hk).carrier θ
      (aleph1In ((W.extend P hg).extend _ hk).carrier) := by
  rw [ha]
  exact (ht.compare hh.base_subset (collapsePoset_CH W hh) aleph1In_mem).in_larger_model
    (genericExtension_subset_over hg.base_subset (collapsePoset W.carrier) H)

end TopologyByExample.Forcing.Reflection
