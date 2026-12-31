/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.View
public import TopologyByExample.Forcing.FreeQSet.Blockers

/-!
# A presentation over a fixed ordinal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

/-- A stage presentation over the common ordinal `O`. -/
structure Presentation (V : Set ZFSet.{u}) [TransitiveModel V] (O R z : ZFSet.{u}) where
  ordinal : aleph1In V = O
  mem : R ∈ V
  pre : Hechler.IsPre O R
  /-- A nonzero tag marks a separation order. -/
  n : ZFSet.{u}
  /-- The thin relation or the set of allowed reals, empty in the Hechler case. -/
  S : ZFSet.{u}
  /-- The enumeration of the conditions by countable ordinals. -/
  e : ZFSet.{u}
  /-- The possible stems. -/
  A : ZFSet.{u}
  /-- The range allowed for the second part of a condition. -/
  P : ZFSet.{u}
  /-- The ground decision table for the designated reals. -/
  table : ZFSet.{u}
  /-- The prefix filter used to read the table. -/
  filter : ZFSet.{u}
  hn : n ∈ V
  hs : S ∈ V
  he : e ∈ V
  ha : A ∈ V
  hp : P ∈ V
  eq : z = encode n S e A P
  format : Format V table filter R n S e A P

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {O R R' z z' δ p q t : ZFSet.{u}}

theorem Describes.presentation {T g : ZFSet.{u}} (h : Describes V T g R z)
    (ho : aleph1In V = O) (hr : R ∈ V) (pre : Hechler.IsPre O R) :
    ∃ d : Presentation V O R z, d.table = T ∧ d.filter = g := by
  obtain ⟨n, hn, S, hs, e, he, A, ha, P, hp, hz, hf⟩ := h
  exact ⟨⟨ho, hr, pre, n, S, e, A, P, T, g, hn, hs, he, ha, hp, hz, hf⟩, rfl, rfl⟩

namespace Presentation

variable (d : Presentation V O R z)

theorem describes : Describes V d.table d.filter R z :=
  ⟨_, d.hn, _, d.hs, _, d.he, _, d.ha, _, d.hp, d.eq, d.format⟩

include d in
theorem ordinal_mem : O ∈ V := d.ordinal ▸ aleph1In_mem

include d in
theorem view (hp : p ∈ O) (hd : δ ∈ V) : ∃ t, View V z δ p t := by
  obtain ⟨t, _, ht⟩ := d.describes.view rfl hd (d.ordinal.symm ▸ hp)
  exact ⟨t, ht⟩

include d in
theorem unique {t' : ZFSet.{u}} (hp : p ∈ O)
    (h : View V z δ p t) (h' : View V z δ p t') : t = t' :=
  d.describes.unique (by rw [d.ordinal]; exact d.pre) (by rwa [d.ordinal]) h h'

theorem view_iff : View V z δ p t ↔ ∃ a ∈ d.A, ∃ F ∈ d.P,
    ZFSet.pair p (ZFSet.pair a F) ∈ d.e ∧ t = cut d.n d.S δ a := by
  have hd := d.describes
  simp only [d.eq] at hd
  conv_lhs => rw [d.eq]
  exact hd.view_iff

/-- A Hechler stage. -/
@[expose] def H : Prop := d.n = ∅ ∧ d.S = ∅

/-- A free set stage. -/
@[expose] def F : Prop := d.n = ∅ ∧ d.S ≠ ∅

/-- A separation stage for the designated family. -/
@[expose] def Q : Prop := d.n ≠ ∅

theorem cases : d.H ∨ d.F ∨ d.Q := by
  by_cases hn : d.n = ∅
  · exact (em (d.S = ∅)).imp (And.intro hn) (fun hs ↦ .inl ⟨hn, hs⟩)
  exact .inr (.inr hn)

theorem hechler (h : d.H) : d.A = Hechler.FS ∧ d.P = funsIn V Hechler.FS ZFSet.omega ∧
    Hechler.IsCopy V R O d.e := by
  obtain ⟨-, -, ha, hp, h⟩ := d.format.resolve_right
    (fun e ↦ e.elim (fun a ↦ a.2.1 h.2) (fun a ↦ a.1 h.1))
  rw [d.ordinal] at h
  exact ⟨ha, hp, h⟩

theorem free (h : d.F) : FreePoset.Thin V d.S ∧ d.A = FreePoset.freeParts V d.S ∧
    d.P = FreePoset.promises V d.S ∧
    FreePoset.IsCopy (FreePoset.freeParts V d.S) (FreePoset.promises V d.S) R O d.e := by
  obtain ⟨-, -, hs, ha, hp, hf⟩ := (d.format.resolve_left
    (fun a ↦ h.2 a.2.1)).resolve_right (fun a ↦ a.1 h.1)
  rw [ha, hp, d.ordinal] at hf
  exact ⟨hs, ha, hp, hf⟩

theorem separate (h : d.Q) : Allowed V d.table d.filter d.S ∧
    d.A = sepA V ∧ d.P = sepB V d.S ∧ Copy V d.S R d.e :=
  ((d.format.resolve_left (fun a ↦ h a.1)).resolve_left (fun a ↦ h a.1)).2

/-- The extra hypothesis used for dense sets at a separation stage. -/
@[expose] def Reflects : Prop :=
  d.Q → ∃ U ∈ V, NoBlockers V U ∧ cantorRealsIn V \ U ⊆ d.S

end Presentation

end TopologyByExample.Forcing.FreeQSet
