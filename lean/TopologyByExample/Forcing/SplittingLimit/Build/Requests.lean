/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Seeds

/-!
# Families of requests and active records

One request may address many points of a lower level, or one particular lift.
Only countably many centres have split at a countable level. Those centres have
active records. For the others we retain stock at the original rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b H H' R Q t q z x y : ZFSet.{u}}

/-- Specialise a request to one of its designated points. -/
def focus (q z : ZFSet.{u}) := pack (low q) (high q) z (book q)

/-- Every block of the request chooses from a family of sets of points. -/
def books (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.prod ZFSet.omega (powersetIn V (levels V))

/-- Syntactic conditions on requests. The last clause permits the exceptional
case in which we specify a single lift at a later level. -/
def Form (V : Set ZFSet.{u}) [TransitiveModel V] (a H q : ZFSet.{u}) : Prop :=
  q = pack (low q) (high q) (pin q) (book q) ∧ book q ⊆ books V ∧
    low q ∈ insert a a ∧ high q ∈ insert a a ∧ low q ⊆ high q ∧
    pin q ⊆ apply H (high q) ∧ (low q = high q ∨ ∀ x ∈ pin q, ∀ y ∈ pin q, x = y)

/-- A request already in the register. -/
def Valid (V : Set ZFSet.{u}) [TransitiveModel V] (a H q : ZFSet.{u}) : Prop :=
  Form V a H q ∧ ∀ z ∈ pin q, Seed V H (focus q z)

/-- A request ready to be added to the register. -/
def Fresh (V : Set ZFSet.{u}) [TransitiveModel V] (a H R q : ZFSet.{u}) : Prop :=
  Form V a H q ∧ ∀ z ∈ pin q, Stock V a (apply H a) R (focus q z)

/-- Every requested point whose projection has split already has its record. -/
def Served (K R Q : ZFSet.{u}) : Prop :=
  ∀ q ∈ Q, ∀ z ∈ pin q, Fork K (low q) (z ∩ low q) →
    ∃ r ∈ R, Supplies r (focus q z)

@[simp] theorem low_focus : low (focus q z) = low q := low_pack
@[simp] theorem high_focus : high (focus q z) = high q := high_pack
@[simp] theorem pin_focus : pin (focus q z) = z := pin_pack
@[simp] theorem book_focus : book (focus q z) = book q := book_pack
@[simp] theorem centre_focus : centre (focus q z) = z ∩ low q := centre_pack

theorem books_mem : books V ∈ V := prod_mem omega_mem (powersetIn_mem levels_mem)

theorem focus_mem (hq : q ∈ V) (hz : z ∈ V) : focus q z ∈ V :=
  pack_mem (low_mem hq) (high_mem hq) hz (book_mem hq)

namespace Form

theorem lo (h : Form V a H q) : low q ∈ insert a a := h.2.2.1
theorem hi (h : Form V a H q) : high q ∈ insert a a := h.2.2.2.1
theorem le (h : Form V a H q) : low q ⊆ high q := h.2.2.2.2.1
theorem sub (h : Form V a H q) : pin q ⊆ apply H (high q) := h.2.2.2.2.2.1
theorem simple (h : Form V a H q) :
    low q = high q ∨ ∀ x ∈ pin q, ∀ y ∈ pin q, x = y := h.2.2.2.2.2.2

theorem present (h : Form V a H q) (hz : z ∈ pin q) : Present a H (focus q z) := by
  simp only [Present, low_focus, high_focus, pin_focus]
  exact ⟨h.lo, h.hi, h.le, h.sub hz⟩

theorem inj (h : Form V a H q) (hf : Frame V a H)
    (hx : x ∈ pin q) (hy : y ∈ pin q) (he : x ∩ low q = y ∩ low q) : x = y := by
  rcases h.simple with hl | hs
  · rwa [hl, cut_self (hf.subset h.hi (h.sub hx)), cut_self (hf.subset h.hi (h.sub hy))] at he
  exact hs _ hx _ hy

theorem mono (h : Form V a H q) (hle : insert a a ⊆ insert b b)
    (he : ∀ c ∈ insert a a, apply H c = apply H' c) : Form V b H' q := by
  refine ⟨h.1, h.2.1, hle h.lo, hle h.hi, h.le, ?_, h.simple⟩
  rw [← he _ h.hi]
  exact h.sub

end Form

theorem Fresh.valid (h : Fresh V a H R q) (hf : Frame V a H) (hr : R ∈ V) :
    Valid V a H q :=
  ⟨h.1, fun z hz ↦ (h.2 z hz).seed hf (h.1.present hz) hr⟩

theorem Valid.mono (h : Valid V a H q) (hle : insert a a ⊆ insert b b)
    (he : ∀ c ∈ insert a a, apply H c = apply H' c) : Valid V b H' q := by
  refine ⟨h.1.mono hle he, fun z hz ↦ (h.2 z hz).congr ?_⟩
  rw [low_focus, he _ h.1.lo]

theorem Valid.stock (h : Valid V a H q) (hf : Frame V a H) (hr : R ∈ V)
    (he : Engaged (apply H a) R) (hz : z ∈ pin q)
    (hu : ¬ Fork (apply H a) (low q) (z ∩ low q)) :
    Stock V a (apply H a) R (focus q z) := by
  apply (h.2 z hz).stock hf (h.1.present hz) hr he
  rwa [low_focus, centre_focus]

theorem form_definable : Definable3 V (Form V) := by
  have hb := books_mem (V := V)
  unfold Form
  zfdef

theorem valid_definable : Definable3 V (Valid V) := by
  unfold Valid focus
  zfdef [form_definable, seed_definable]

theorem served_definable : Definable3 V Served := by
  unfold Served focus
  zfdef

end TopologyByExample.Forcing.SplittingLimit.Build
