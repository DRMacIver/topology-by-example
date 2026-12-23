/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.CaptureEvents.Interpret
public import TopologyByExample.Forcing.CaptureIteration.BookDef

/-!
# Complete suborders with literal inclusions

The vertical orders of the mixed iteration will retain earlier
conditions as elements. The reduction property is phrased using
only bounded quantifiers over the two orders, so it continues to
hold in a later horizontal generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCuts

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r s t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- A common extension, with all quantifiers bounded by the order. -/
theorem def_compat (P : ForcingPoset V) : Definable2 V P.Compat := by
  have hp := P.P_mem
  unfold ForcingPoset.Compat
  zfdef [definable_le P]

/-- A reduction in the smaller forcing of a condition of the larger. -/
def Reduces (P Q : ForcingPoset V) (p q : ZFSet.{u}) : Prop :=
  ∀ r ∈ P.P, P.Le r p → Q.Compat r q

/-- A complete suborder, presented with the same top and the induced preorder. -/
structure Cut (P Q : ForcingPoset V) : Prop where
  /-- Conditions persist. -/
  sub : P.P ⊆ Q.P
  /-- The greatest element is fixed. -/
  top : P.one = Q.one
  /-- The old order is the restriction. -/
  le : ∀ ⦃p q⦄, p ∈ P.P → q ∈ P.P → (Q.Le p q ↔ P.Le p q)
  /-- No old incompatibility is lost. -/
  reflect : ∀ ⦃p q⦄, p ∈ P.P → q ∈ P.P → Q.Compat p q → P.Compat p q
  /-- Each condition has a reduction. -/
  reduce : ∀ q ∈ Q.P, ∃ p ∈ P.P, Reduces P Q p q

/-- Strengthening the reduction still works. -/
theorem Reduces.mono (h : Reduces P Q p q) (hr : P.Le r p) : Reduces P Q r q :=
  fun _ hx hv ↦ h _ hx (hv.trans hr)

/-- Weakening the target still works. -/
theorem Reduces.weaken (h : Reduces P Q p q) (hl : Q.Le q s) : Reduces P Q p s := by
  intro _ hx hv
  obtain ⟨w, hw, hwx, hwq⟩ := h _ hx hv
  exact ⟨w, hw, hwx, hwq.trans hl⟩

namespace Cut

/-- The identity inclusion. -/
theorem refl (P : ForcingPoset V) : Cut P P :=
  ⟨fun _ h ↦ h, rfl, fun _ _ _ _ ↦ Iff.rfl, fun _ _ _ _ h ↦ h,
    fun q h ↦ ⟨q, h, fun r hr h ↦ ⟨r, hr, .refl hr, h⟩⟩⟩

variable (h : Cut P Q)
include h

/-- Conditions are still ordered at the later cut. -/
theorem mono (hl : P.Le p q) : Q.Le p q := (h.le hl.mem_left hl.mem_right).mpr hl

/-- Old compatibility is unchanged. -/
theorem compat (hp : p ∈ P.P) (hq : q ∈ P.P) : Q.Compat p q ↔ P.Compat p q := by
  refine ⟨h.reflect hp hq, ?_⟩
  rintro ⟨r, hr, hrp, hrq⟩
  exact ⟨_, h.sub hr, h.mono hrp, h.mono hrq⟩

/-- Reductions may be taken below any compatible old condition. -/
theorem below (hp : p ∈ P.P) (hc : Q.Compat p q) :
    ∃ r ∈ P.P, P.Le r p ∧ Reduces P Q r q := by
  obtain ⟨s, hs, hsp, hsq⟩ := hc
  obtain ⟨a, ha, hr⟩ := h.reduce _ hs
  obtain ⟨r, hv, hra, hrp⟩ := h.reflect ha hp ((hr.weaken hsp) a ha (.refl ha))
  exact ⟨_, hv, hrp, (hr.mono hra).weaken hsq⟩

/-- Composing complete suborders. -/
theorem trans (g : Cut Q R) : Cut P R := by
  refine ⟨fun _ hp ↦ g.sub (h.sub hp), h.top.trans g.top, fun _ _ hp hq ↦
    (g.le (h.sub hp) (h.sub hq)).trans (h.le hp hq), fun _ _ hp hq hc ↦
      h.reflect hp hq (g.reflect (h.sub hp) (h.sub hq) hc), fun r hr ↦ ?_⟩
  obtain ⟨q, hq, hv⟩ := g.reduce _ hr
  obtain ⟨p, hp, hu⟩ := h.reduce _ hq
  refine ⟨_, hp, fun s hs hsp ↦ ?_⟩
  obtain ⟨v, hv', hvs, hvq⟩ := hu _ hs hsp
  obtain ⟨w, hw, hwv, hwr⟩ := hv _ hv' hvq
  exact ⟨_, hw, hwv.trans (g.mono hvs), hwr⟩

end Cut

/-- An order with the same underlying sets in a larger model. -/
def later (P : ForcingPoset V) (h : V ⊆ W) : ForcingPoset W where
  P := P.P
  le := P.le
  one := P.one
  P_mem := h P.P_mem
  le_mem := h P.le_mem
  one_mem := h P.one_mem
  one_mem_P := P.one_mem_P
  le_subset := P.le_subset
  le_refl := P.le_refl
  le_trans := P.le_trans
  le_one := P.le_one

/-- A complete suborder remains complete for the fixed orders in an extension. -/
theorem Cut.later (h : Cut P Q) (hw : V ⊆ W) :
    Cut (later P hw) (later Q hw) := ⟨h.sub, h.top, h.le, h.reflect, h.reduce⟩

end TopologyByExample.Forcing.CaptureCuts

