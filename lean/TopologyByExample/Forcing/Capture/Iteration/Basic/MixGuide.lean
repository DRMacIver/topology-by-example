/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Built
public import TopologyByExample.Forcing.Capture.Iteration.Basic.MixEntry
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Select

/-!
# Mixing over the support of a guide

At each coordinate, a task selects an entry under some prefix. The
prefixes can be different at different coordinates. One internal
condition with the given guide fulfils every task.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X : ZFSet.{u}}

open CapturePatterns

/-- A family of instructions at a fixed pattern. Compatible prefixes at a
coordinate must select the same entry. -/
structure Instructions (I : C.Iter f i) (s : ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  graph : Definable3 M.carrier A
  labels : ∀ j n, ZFSet.pair j n ∈ s → ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier wide,
    A j u e → ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ
  unique : ∀ j, ∀ hj : j ∈ i, j ∈ dom s → ∀ u ∈ C.pool j, ∀ v ∈ C.pool j,
    (I.stage j hj).poset.Compat u v → ∀ e ∈ entries M.carrier wide, ∀ e' ∈ entries M.carrier wide,
      A j u e → A j v e' → e = e'

/-- The condition fulfils all instructions on the specified domain. -/
def Fulfils (C : Plan M.carrier wide) (f s p : ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :=
  ∀ j ∈ dom s, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier wide, A j u e →
    Test f j u (apply p j) e ∧ Test f j u e (apply p j)

/-- One row admits simultaneous mixing at any fixed guide. -/
def Mixes (I : C.Iter f j) : Prop :=
  ∀ n ∈ C.indices, ∀ A : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 M.carrier A →
    (∀ p ∈ I.poset.P, ∀ e ∈ entries M.carrier wide, A p e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ) →
    (∀ p ∈ I.poset.P, ∀ q ∈ I.poset.P, I.poset.Compat p q →
      ∀ e ∈ entries M.carrier wide, ∀ e' ∈ entries M.carrier wide, A p e → A q e' → e = e') →
    ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ I.poset.P, ∀ e ∈ entries M.carrier wide, A p e →
      Test f j p (ZFSet.pair n ξ) e ∧ Test f j p e (ZFSet.pair n ξ)

/-- The table of names for a fan allows mixing. -/
theorem Mixes.of_fan {I : C.Iter f j} (L : Table I.poset m U X wide)
    (he : apply f j = row M.carrier I.poset.P I.poset.le X wide) : Mixes I := by
  intro n hn A hr hnum huniq
  obtain ⟨ξ, hξ, h⟩ := L.mix hn hr hnum huniq
  have hx := mem_entries.mpr ⟨hn, hξ⟩
  refine ⟨ξ, hξ, fun u hu e he' hat ↦ ?_⟩
  rw [Test, Test, he, L.row_iff hu hx he', L.row_iff hu he' hx]
  exact ⟨fun G hG hug ↦ by rw [h u hu e he' hat G hG hug],
    fun G hG hug ↦ by rw [h u hu e he' hat G hG hug]⟩

/-- All rows admit mixing. -/
def Mixing (I : C.Iter f i) := ∀ j, ∀ hj : j ∈ i, Mixes (I.stage j hj)

/-- Given mixing at each row we can fulfil all requests at the prescribed guide. -/
theorem Mixing.mix_guide {I : C.Iter f i} (mix : Mixing I) {s : ZFSet.{u}}
    (hs : s ∈ (C.sys.poset I.mem).P)
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hA : Instructions I s A) :
    ∃ p, C.Valid i p ∧ guide p C.indices = s ∧ C.Fulfils f s p A := by
  let GoodEntry (j b : ZFSet.{u}) := ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier wide, A j u e →
    Test f j u b e ∧ Test f j u e b
  have hf := I.book
  have he := entries_mem (V := M.carrier) wide
  have hd : Definable2 M.carrier GoodEntry := by
    unfold GoodEntry Test
    zfdef [C.pool_def, C.pool_internal, hA.graph, apply_def (V := M.carrier),
      apply_internal (V := M.carrier)]
  have h (j n) (hn : ZFSet.pair j n ∈ s) :
      ∃ ξ ∈ aleph1In M.carrier, GoodEntry j (ZFSet.pair n ξ) := by
    have hj := mem_dom.mpr ⟨n, hn⟩
    have hji := (System.mem_poset.mp hs).2 hj
    have hjm := trans I.mem hji
    have hn' := C.sys.value (System.mem_poset.mp hs).1 hn
    have hr : Definable2 M.carrier (A j) := by zfdef [hA.graph]
    exact mix j hji _ hn' _ hr (hA.labels j n hn) (hA.unique j hji hj)
  obtain ⟨p, hp, he, hw⟩ := C.select hs hd h
  exact ⟨p, hp, he, fun j hj ↦ hw j (by rw [← hp.dom_eq, he]; exact hj)⟩

/-- An iteration fulfilling fan requests admits simultaneous mixing at any guide. -/
theorem Built.mixing {C : Plan M.carrier} (B : C.Built R Z d f i) : Mixing B.iter := by
  intro j hj
  obtain ⟨m, U, X, -, L, he⟩ := B.next j hj
  exact Mixes.of_fan L he

/-- Every requested entry agrees in both directions under its prescribed prefix. -/
theorem Built.mix_guide {C : Plan M.carrier} (B : C.Built R Z d f i) {s : ZFSet.{u}}
    (hs : s ∈ (C.sys.poset B.iter.mem).P)
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hA : Instructions B.iter s A) :
    ∃ p, C.Valid i p ∧ guide p = s ∧ C.Fulfils f s p A :=
  B.mixing.mix_guide hs hA

end Plan

end TopologyByExample.Forcing.CaptureIteration
