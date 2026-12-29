/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Edges
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Positive decisions for cuts and the conditions on an initial segment

A table at coordinate `c` consists of pairs `(a,t)`. It names the cut
containing exactly those `a` for which a condition `t` in the generic
filter is listed. Agreement of strings on their common domain will imply
compatibility, so incompatibility with all the listed conditions is our
negative decision.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q r a c e B v : ZFSet.{u}}

/-- The entry at coordinate c and argument a has value v. -/
abbrev mark (c a v : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair (ZFSet.pair c a) v

/-- A positive decision uses one of the listed conditions. -/
def Yes (B c p a : ZFSet.{u}) : Prop := ∃ t ∈ ran (apply B c),
    ZFSet.pair a t ∈ apply B c ∧ t ⊆ p

/-- A negative decision rules out all the listed conditions. -/
def No (B c p a : ZFSet.{u}) : Prop :=
  ∀ t ∈ ran (apply B c), ZFSet.pair a t ∈ apply B c → ¬ IsFunction (p ∪ t)

/-- The two endpoints are forced onto the same side. -/
def Same (B c p e a : ZFSet.{u}) : Prop :=
  (Yes B c p e ∧ Yes B c p a) ∨ (No B c p e ∧ No B c p a)

theorem sub_function (hq : IsFunction q) (h : p ⊆ q) : IsFunction p :=
  ⟨fun _ hx ↦ hq.1 _ (h hx), fun _ _ _ h₁ h₂ ↦ hq.2 _ _ _ (h h₁) (h h₂)⟩

theorem Yes.mono (h : Yes B c p a) (hs : p ⊆ q) : Yes B c q a := by
  obtain ⟨t, hm, ht, hp⟩ := h
  exact ⟨_, hm, ht, fun _ h ↦ hs (hp h)⟩

theorem No.mono (h : No B c p a) (hs : p ⊆ q) : No B c q a := by
  intro t hm ht hf
  exact h _ hm ht (sub_function hf fun _ hu ↦ ZFSet.mem_union.mpr
    ((ZFSet.mem_union.mp hu).imp (fun h ↦ hs h) id))

theorem Same.mono (h : Same B c p e a) (hs : p ⊆ q) : Same B c q e a :=
  h.imp (fun h ↦ ⟨h.1.mono hs, h.2.mono hs⟩) (fun h ↦ ⟨h.1.mono hs, h.2.mono hs⟩)

/-- The set in which entries below b take their values. -/
def entries (V : Set ZFSet.{u}) [TransitiveModel V] (b : ZFSet.{u}) :=
  ZFSet.prod (ZFSet.prod b (aleph1In V)) ZFSet.omega

variable {b : ZFSet.{u}}

theorem entries_mem (hb : b ∈ V) : entries V b ∈ V :=
  prod_mem (prod_mem hb aleph1In_mem) omega_mem

theorem mem_entries : mark c a v ∈ entries V b ↔ (c ∈ b ∧ a ∈ aleph1In V) ∧ v ∈ ZFSet.omega := by
  rw [mark, entries, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]

namespace Edges

variable (D : Edges.{u})

/-- Every assigned value at a sufficiently late position either clears
the threshold or is accompanied by a decision of colour agreement. -/
def Obeys (B p c e : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i → ∀ v ∈ ZFSet.omega,
    mark c (D.tip e i) v ∈ p → D.cut e i ∈ v ∨ Same B c p e (D.tip e i)

/-- A condition on an initial segment. -/
structure Legal (V : Set ZFSet.{u}) [TransitiveModel V] (B b p : ZFSet.{u}) : Prop where
  /-- The condition is in the model. -/
  mem : p ∈ V
  /-- The triples have the designated types. -/
  sub : p ⊆ entries V b
  /-- There are only countably many assigned values. -/
  count : IsCountableIn V p
  /-- Each argument has at most one assigned value. -/
  fn : IsFunction p
  /-- Late edges crossing the cut have high values at the lower tip. -/
  obeys : ∀ c ∈ b, ∀ e ∈ D.E, D.Obeys B p c e

/-- The set of conditions. -/
def pool (V : Set ZFSet.{u}) [TransitiveModel V] (B b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ IsFunction p ∧ ∀ c ∈ b, ∀ e ∈ D.E, D.Obeys B p c e)
    (cntSubsetsIn V (entries V b))

variable {D}

theorem mem_pool (hb : b ∈ V) : p ∈ D.pool V B b ↔ D.Legal V B b p := by
  rw [pool, ZFSet.mem_sep, mem_cntSubsetsIn (entries_mem hb)]
  exact ⟨fun ⟨⟨h, h₁, h₂⟩, f, o⟩ ↦ ⟨h, h₁, h₂, f, o⟩,
    fun h ↦ ⟨⟨h.mem, h.sub, h.count⟩, h.fn, h.obeys⟩⟩

theorem def_fn : Definable1 V IsFunction :=
  (Delta0Pred.isFunction trans nonempty 0).toDefinable

theorem Valid.pool_mem (h : D.Valid V) (hB : B ∈ V) (hb : b ∈ V) : D.pool V B b ∈ V := by
  apply sep_mem_of_definable _ (cntSubsetsIn_mem (entries_mem hb))
  have hE := h.index_mem
  have hL := h.ladder_mem
  have hF := h.cuts
  unfold Obeys tip cut Same Yes No
  zfdef [def_fn]

end Edges

end TopologyByExample.Forcing.VariableLadders
