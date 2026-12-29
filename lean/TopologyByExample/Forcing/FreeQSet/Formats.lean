/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Uniform
public import TopologyByExample.Forcing.FreeQSet.Order
public import TopologyByExample.Forcing.FreeHechler.Local
import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Presentations for an iteration with a Q-set

We record the kind of order together with the enumeration. The code includes enough
information to read a stem by the same formula in all three cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel TreePoset CaptureFormula Book

/-- The type of order, its parameter, the enumeration, and the domains of the two parts. -/
@[expose] def encode (n S e A P : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair (ZFSet.pair n S) e) (ZFSet.pair A P)

/-- The three possible meanings of a code at a stage after the initial Cohen forcing. -/
@[expose] def Format (V : Set ZFSet.{u}) [TransitiveModel V]
    (T g R n S e A P : ZFSet.{u}) : Prop :=
  (n = ∅ ∧ S = ∅ ∧ A = Hechler.FS ∧ P = funsIn V Hechler.FS ZFSet.omega ∧
    Hechler.IsCopy V R (aleph1In V) e) ∨
  (n = ∅ ∧ S ≠ ∅ ∧ FreePoset.Thin V S ∧ A = FreePoset.freeParts V S ∧
    P = FreePoset.promises V S ∧ FreePoset.IsCopy A P R (aleph1In V) e) ∨
  (n ≠ ∅ ∧ Allowed V T g S ∧ A = sepA V ∧ P = sepB V S ∧ Copy V S R e)

/-- A name for one presentation, including its type. -/
@[expose] def Describes (V : Set ZFSet.{u}) [TransitiveModel V] (T g R z : ZFSet.{u}) : Prop :=
  ∃ n ∈ V, ∃ S ∈ V, ∃ e ∈ V, ∃ A ∈ V, ∃ P ∈ V,
    z = encode n S e A P ∧ Format V T g R n S e A P

theorem uniform_describes : Uniform.{u} fun V _ ρ ↦
    Describes V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Describes encode Format Hechler.FS FreePoset.promises sepA sepB rndBinSeqs
  uform_auto [Hechler.uniform_isCopy, FreePoset.uniform_isCopy, FreePoset.uniform_thin,
    FreePoset.term_free, FreePoset.term_bounded, CaptureIteration.words_term,
    uniform_copy, uniform_allowed]

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T g R n S e A P z : ZFSet.{u}}

/-- The equality of codes determines every field. -/
@[simp] theorem encode_inj {n' S' e' A' P' : ZFSet.{u}} :
    encode n S e A P = encode n' S' e' A' P' ↔
      n = n' ∧ S = S' ∧ e = e' ∧ A = A' ∧ P = P' := by
  simp only [encode, ZFSet.pair_inj, and_assoc]

theorem encode_mem (hn : n ∈ V) (hs : S ∈ V) (he : e ∈ V) (ha : A ∈ V) (hp : P ∈ V) :
    encode n S e A P ∈ V := pair_mem (pair_mem (pair_mem hn hs) he) (pair_mem ha hp)

/-- Each later stage has a presentation in its intermediate model. -/
theorem Stages.describes {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}}
    (hs : Stages B R T) (hβ : β ∈ aleph2In M.carrier) (hb : ∅ ∈ β)
    {G : Set ZFSet.{u}} (hg : IsGeneric (B.poset (B.index_lt hβ)) G) :
    ∃ z ∈ (M.extend _ hg).carrier, Describes (M.extend _ hg).carrier T (B.gset β G)
      (B.rel hβ G) z := by
  let N := (M.extend _ hg).carrier
  have h0 := empty_mem N
  rcases hs.later β hβ hb G hg with ⟨S, ⟨hne, hS⟩, e, he, hc⟩ | ⟨e, he, hc⟩ |
    ⟨Y, hY, hsy, hy, e, he, hc⟩
  · have ha := FreePoset.freeParts_mem hS.mem
    have hp := FreePoset.promises_mem hS.mem
    exact ⟨_, encode_mem h0 hS.mem he ha hp, _, h0, _, hS.mem, _, he, _, ha, _, hp, rfl,
      .inr (.inl ⟨rfl, hne, hS, rfl, rfl, hc⟩)⟩
  · have ha := Hechler.FS_mem (N := N)
    have hp := funsIn_mem ha omega_mem
    rw [← B.aleph1_stage _ hg] at hc
    exact ⟨_, encode_mem h0 h0 he ha hp, _, h0, _, h0, _, he, _, ha, _, hp, rfl,
      .inl ⟨rfl, rfl, rfl, rfl, hc⟩⟩
  · have hn := trans (omega_mem (M := N)) (zfNat_mem_omega 1)
    have hp := sepB_mem hY
    exact ⟨_, encode_mem hn hY he sepA_mem hp, _, hn, _, hY, _, he, _, sepA_mem, _, hp,
      rfl, .inr (.inr ⟨zfNat_one_ne_empty, ⟨hsy, hy⟩, rfl, rfl, hc⟩)⟩

end TopologyByExample.Forcing.FreeQSet
