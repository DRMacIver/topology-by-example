/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Order
public import TopologyByExample.Forcing.Capture.Iteration.Basic.PatternFormula
public import TopologyByExample.Forcing.Model.Elements

/-!
# Recovering the forcing order at the current cut

The previously chosen rows determine the order on the prefix. The
preparation filter determines which conditions are allowed. Both can
be referred to from a test over the preparation extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns

open CaptureIteration TreePoset

/-- The two codes of the order for this prefix of the construction. -/
def Current (V : Set ZFSet.{u}) [TransitiveModel V] (f G A L : ZFSet.{u}) : Prop :=
  (∀ p ∈ V, p ∈ A ↔ InPool V (dom f) (ZFSet.sUnion G) p) ∧
  ∀ z ∈ V, z ∈ L ↔ ∃ p ∈ A, ∃ q ∈ A, z = ZFSet.pair p q ∧ Extends f p q

theorem uniform_current : Uniform.{u} fun V _ ρ ↦ Current V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Current
  uform_auto [uniform_inPool, uniform_extends]

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V true} {i f G A L : ZFSet.{u}}

theorem current_iff (I : C.Iter f i) (hd : dom f = i) (hi : C.κ = i)
    (hb : C.B = ZFSet.sUnion G) (ha : A ∈ V) (hl : L ∈ V) :
    Current V f G A L ↔ A = I.poset.P ∧ L = I.poset.le := by
  have hp (p) (h : p ∈ V) : p ∈ I.poset.P ↔ InPool V (dom f) (ZFSet.sUnion G) p := by
    rw [I.mem_iff, hd, ← hb]
    exact ⟨fun v ↦ ⟨hi ▸ v.sub, v.fn, v.bound, hi ▸ v.pattern⟩,
      fun v ↦ ⟨h, hi.symm ▸ v.1, v.2.1, v.2.2.1, hi.symm ▸ v.2.2.2⟩⟩
  have he (z) : z ∈ I.poset.le ↔ ∃ p ∈ I.poset.P, ∃ q ∈ I.poset.P,
      z = ZFSet.pair p q ∧ Extends f p q := ZFSet.mem_pairSep
  constructor
  · rintro ⟨h, k⟩
    have ea := (eq_iff_forall_mem ha I.poset.P_mem).mpr fun p hv ↦ (h p hv).trans (hp p hv).symm
    rw [ea] at k
    exact ⟨ea, (eq_iff_forall_mem hl I.poset.le_mem).mpr fun z hz ↦ (k z hz).trans (he z).symm⟩
  rintro ⟨rfl, rfl⟩
  exact ⟨hp, fun z _ ↦ he z⟩

end TopologyByExample.Forcing.CaptureWide
