/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmall.Parameters

/-!
# The initial and final numerical conditions

Each condition on a letter is first order over its transitive model.
Hence basic largeness of its set of letters can also be tested there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Check

open Germ Program CaptureFrame CaptureVertices Filter

variable {E W g v e A H c t f l a b n m r d k Z α δ ξ q I u : ZFSet.{u}}
  {P J : Size.{u}} {K : Columns.{u}} {D : Device.{u}}

/-- Pool for the variable names. -/
def scope (u : ZFSet.{u}) := (unpack (unpack (unpack u).1).1).1

/-- Test on the earlier requests. -/
def older (u : ZFSet.{u}) := (unpack (unpack (unpack u).1).1).2

/-- Moving variable names. -/
def atoms (u : ZFSet.{u}) := (unpack (unpack (unpack u).1).2).1

/-- Names prescribed to take the positive sign. -/
def yes (u : ZFSet.{u}) := (unpack (unpack (unpack u).1).2).2

/-- Bases paired with the corresponding fields. -/
def fields (u : ZFSet.{u}) := (unpack (unpack (unpack u).2).1).1

/-- Earlier additional columns. -/
def low (u : ZFSet.{u}) := (unpack (unpack (unpack u).2).1).2

/-- Degree and weight bound. -/
def bound (u : ZFSet.{u}) := (unpack (unpack (unpack u).2).2).1

/-- Numerical tolerance index. -/
def tolerance (u : ZFSet.{u}) := (unpack (unpack (unpack (unpack u).2).2).2).1

/-- Maximum number of further columns. -/
def quota (u : ZFSet.{u}) := (unpack (unpack (unpack (unpack u).2).2).2).2

/-- The codes have the right form. -/
def Suitable (S B u : ZFSet.{u}) :=
  ZFSet.omega ⊆ scope u ∧
  (∀ f ∈ atoms u, f ∈ arrays S B) ∧
  ∀ z ∈ fields u, BasisAt S B (scope u) (unpack z).1

/-- Named variables must always be in the pool. -/
def Allowed (u t : ZFSet.{u}) :=
  ∀ f ∈ atoms u, ∀ l ∈ ZFSet.omega, atLetter f t l ∈ scope u

/-- The common prior restriction. -/
def Earlier (K : Columns.{u}) (u t l : ZFSet.{u}) :=
  l ∈ ZFSet.omega ∧ row (older u) t l ∧ K (low u) l

/-- The letter works for one threshold on the numerical coefficients. -/
def Screen (D : Device.{u}) (q : ZFSet.{u}) (K : Columns.{u}) (u t m l : ZFSet.{u}) :=
  Earlier K u t l ∧
    (∀ f ∈ atoms u, ∀ g ∈ atoms u, atLetter f t l = atLetter g t l → f = g) ∧
    (∀ z ∈ fields u, D.bounded q (unpack z).2 t l (bound u)) ∧
    (∀ f ∈ atoms u, ∀ g ∈ atoms u, ∀ i ∈ m, atLetter f t l ≠ atLetter g t i) ∧
    ∀ z ∈ fields u, D.faint q (unpack z).2 t l m

/-- The letter works for the given row of signs and additional columns. -/
def Works (D : Device.{u}) (q : ZFSet.{u}) (K : Columns.{u}) (u t Z b l : ZFSet.{u}) :=
  Earlier K u t l ∧ (∀ f ∈ atoms u, atLetter f t l ∈ Z ↔ f ∈ yes u) ∧
    (∀ z ∈ fields u, D.pass q (unpack z).2 t (unpack z).1 Z l (tolerance u)) ∧ K b l

theorem suitable_def (hs : Stored V S B) : Definable1 V (Suitable S B) := by
  have hω := omega_mem (M := V)
  have ha := arrays_mem hs
  unfold Suitable scope atoms fields
  zfdef [basis_def hs,
    internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]

theorem allowed_def : Definable2 V Allowed := by
  have hω := omega_mem (M := V)
  unfold Allowed atoms atLetter scope
  zfdef [def_app, app_mem,
    internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]

theorem earlier_def (hd : Definable2 V K) : Definable3 V (Earlier K) := by
  have hω := omega_mem (M := V)
  unfold Earlier older low row
  zfdef [hd, internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]

theorem screen_def (D : Device.{u}) (hq : q ∈ V) (hd : Definable2 V K) :
    Definable2 V fun x ↦ Screen D q K (unpack x).1 (unpack (unpack x).2).1
      (unpack (unpack x).2).2 := by
  unfold Screen atLetter atoms fields Device.bounded Device.faint bound input
  zfdef [earlier_def hd, D.first.defn (V := V), D.second.defn (V := V), def_app, app_mem,
    internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]

theorem works_def (D : Device.{u}) (hq : q ∈ V) (hd : Definable2 V K) :
    Definable2 V fun x ↦ Works D q K (unpack (unpack x).1).1 (unpack (unpack x).1).2
      (unpack (unpack x).2).1 (unpack (unpack x).2).2 := by
  unfold Works atoms atLetter yes fields Device.pass tolerance input
  zfdef [earlier_def hd, hd, D.third.defn (V := V), def_app, app_mem,
    internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]

theorem basic_def (hr : Reserve V P J K) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 V R) : Definable1 V fun x ↦ J (R x) := by
  obtain ⟨I, hi⟩ := hr.internal
  have hm := hi.mem
  have hω := omega_mem (M := V)
  have h : Definable1 V fun x ↦ ∃ d ∈ I, d ⊆ ZFSet.omega ∧
      ∀ l ∈ ZFSet.omega, l ∈ d ↔ R x l := by zfdef [hd]
  refine h.of_iff fun ρ hρ ↦ ?_
  have h₀ := hρ 0
  have hR : ZFSet.sep (R (ρ 0)) ZFSet.omega ∈ V := sep_mem_of_definable (by zfdef [hd]) hω
  beta_reduce
  rw [hi.iff _ hR]
  constructor
  · rintro ⟨d, hd, hs, he⟩
    have hh : d = ZFSet.sep (R (ρ 0)) ZFSet.omega := by
      ext l
      rw [ZFSet.mem_sep]
      exact ⟨fun h ↦ ⟨hs h, (he l (hs h)).mp h⟩, fun h ↦ (he l h.1).mpr h.2⟩
    exact hh ▸ hd
  exact fun h ↦ ⟨_, h, ZFSet.sep_subset, fun _ hl ↦ ZFSet.mem_sep.trans (and_iff_right hl)⟩

end Check

end TopologyByExample.Forcing.CaptureSmall
