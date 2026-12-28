/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Frame

/-!
# Coding Boolean predicates by ground relations

Pair an entry with the positive condition equal to its Boolean value.
After collapsing this relation, separate the entries paired with a member
of the generic filter. The resulting set belongs to the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open BooleanForcing

variable {B : Type u} [CompleteBooleanAlgebra B]

open Classical in
/-- A condition code for a Boolean value, with a default at zero. -/
def condition (b : B) : ZFSet.{u} :=
  if h : b ≠ ⊥ then code (B := B) ⟨b, h⟩ else ∅

theorem condition_eq (q : Positive B) : condition (BooleanForcing.val q) = code q := by
  rw [condition, dite_eq_left (val_ne_bot q)]
  rfl

variable [Nontrivial B]

/-- Pair every possible entry of X with its exact positive truth value. -/
def traceSet (F : ZFSet.{u} → B) (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z p => ∃ q : Positive B, p = code q ∧ BooleanForcing.val q = F z)
    X (poset B).P

theorem mem_traceSet {F : ZFSet.{u} → B} {X z : ZFSet.{u}} {q : Positive B} (hz : z ∈ X) :
    ZFSet.pair z (code q) ∈ traceSet F X ↔ BooleanForcing.val q = F z := by
  rw [traceSet, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x, _, p, _, he, r, hp, hr⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := code_injective hp
    exact hr
  · exact fun h => ⟨z, hz, code q, code_mem q, rfl, q, rfl, h⟩

/-- Sections of V selected by the generic filter, formed in the extension. -/
def accepted (t : Frame B) (V : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ p ∈ genericSet t.P t.G, ZFSet.pair z p ∈ V) (dom V)

theorem mem_accepted {t : Frame B} {V z : ZFSet.{u}} :
    z ∈ accepted t V ↔ ∃ p ∈ t.G, ZFSet.pair z p ∈ V := by
  rw [accepted, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, p, hp, h⟩
    exact ⟨p, (mem_genericSet t.generic.subset).mp hp, h⟩
  · rintro ⟨p, hp, h⟩
    exact ⟨mem_dom.mpr ⟨p, h⟩, p, (mem_genericSet t.generic.subset).mpr hp, h⟩

theorem accepted_mem (t : Frame B) {V : ZFSet.{u}} (hV : V ∈ t.N) :
    accepted t V ∈ t.N := by
  have hG : genericSet t.P t.G ∈ t.N := genericSet_mem_genericExtension t.P t.generic.toIsFilter
  have ht := TransitiveModel.trans (M := t.N)
  have hn := TransitiveModel.nonempty (M := t.N)
  have h : Definable1 t.N (fun z => ∃ p ∈ genericSet t.P t.G, ZFSet.pair z p ∈ V) :=
    (Delta0Pred.bex_const ht hG (Delta0Pred.pair_mem_const ht hn hV 1 0)).toDefinable
  exact TransitiveModel.sep_mem_of_definable h (dom_mem hV)

end TopologyByExample.Forcing.Reflection
