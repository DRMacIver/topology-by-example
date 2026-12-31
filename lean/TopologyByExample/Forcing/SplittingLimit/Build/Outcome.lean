/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Recursion
public import TopologyByExample.Forcing.SplittingLimit.Build.Calendar

/-!
# Reading the completed tables

Every task recorded at a successor state applies to the final tables. Each
point eventually has two lifts, and the perfect sets in the register continue
to have perfect lifts at all later levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

/-- The complete table of levels. -/
abbrev table (V : Set ZFSet.{u}) [TransitiveModel V] (L : ZFSet.{u}) :=
  diagonal V (aleph1In V) L

/-- The complete register. -/
abbrev directory (V : Set ZFSet.{u}) [TransitiveModel V] (L : ZFSet.{u}) :=
  registrations V (aleph1In V) L

/-- The requests made over the entire construction. -/
abbrev logged (V : Set ZFSet.{u}) [TransitiveModel V] (L : ZFSet.{u}) :=
  requests V (aleph1In V) L

/-- An entire run of the construction. -/
structure Outcome (V : Set ZFSet.{u}) [TransitiveModel V] (T g L : ZFSet.{u}) : Prop where
  calendar : Calendar V g
  chain : Chain V (aleph1In V) L
  done : ∀ a ∈ aleph1In V, Done V a (apply T a) (apply g a) (apply L a)

namespace Outcome

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T g L a b x j : ZFSet.{u}}
  (h : Outcome V T g L)

include h

theorem agree (ha : a ∈ aleph1In V) :
    Agreement (insert a a) (treeOf (apply L a)) (registry (apply L a))
      (table V L) (directory V L) :=
  h.chain.agreement (fun _ _ ↦ rfl) ha (succ_mem_aleph1 ha)

theorem reg : Register V (aleph1In V) (table V L) (logged V L) (directory V L) :=
  h.chain.reg (fun _ _ ↦ rfl)

theorem subset (a) (ha : a ∈ aleph1In V) (x) (hx : x ∈ apply (table V L) a) : x ⊆ a :=
  ((mem_powersetIn (trans aleph1In_mem ha)).mp ((h.chain.closed a ha).1 hx)).2

theorem bound (ha : a ∈ aleph1In V) {D : ZFSet.{u}} (hd : D ∈ V)
    (hs : D ⊆ apply (table V L) a) : D ∈ levels V :=
  level_of_subset ha hd (fun _ hx ↦ (h.chain.closed a ha).1 (hs hx))

theorem split (a) (ha : a ∈ aleph1In V) (x) (hx : x ∈ apply (table V L) a) :
    ∃ b ∈ aleph1In V, a ⊆ b ∧ Fork (apply (table V L) b) a x := by
  obtain ⟨b, hb, hl, he⟩ := h.calendar.point _ ha _ ((h.chain.closed a ha).1 hx)
  have hd := (h.done b hb).split
  rw [SplitTask, he, fst_pair, snd_pair] at hd
  have hg := h.agree hb
  have hm := before_last (before_last hl)
  rw [hg.same _ hm] at hx
  refine ⟨_, succ_mem_aleph1 hb, fun _ hi ↦ before_last
    ((isOrdinal_aleph1In.mem hb).subset_of_mem hl hi), ?_⟩
  rw [hg.same _ (last _)]
  exact hd hl hx

theorem lifted (hj : j ∈ directory V L) (hb : b ∈ aleph1In V) (hl : fst j ⊆ b) :
    Perfect V b (lift (table V L) b j) := by
  have hh := h.chain.state b hb
  have hp := h.reg.plate _ hj
  have hr := mem_up_to (h.chain.ord.mem hb) (h.chain.ord.mem hp.rank) hl
  rw [lift_congr _ ((h.agree hb).same b (own_level b))]
  exact hh.reg.lifted hh.work (h.chain.prior hb hj hr) (own_level b) hl

theorem listed (ha : a ∈ aleph1In V) :
    Listed V (table V L) (directory V L) a (apply g a) :=
  (h.done _ ha).listed.copy (h.agree ha).drop

theorem tests (ha : a ∈ aleph1In V) :
    Tests V a (table V L) (directory V L) (apply T a) (apply g a) (logged V L) :=
  ((h.done _ ha).tests.copy (h.chain.ord.mem ha) (h.agree ha).drop
    (h.chain.state _ ha).reg.mem h.chain.jm).mono (h.chain.qs ha)

end Outcome

end TopologyByExample.Forcing.SplittingLimit.Build
