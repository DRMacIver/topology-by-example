/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Promises
public import TopologyByExample.OpenProblems.Resolved.TightModel.Masters

/-!
# Anchored promises on cones of a fixed tree

We adapt the system in CccIncidence.Promises, following the promise method of
Eisworth, Nyikos and Shelah. Each promise must retain a set of successful
rows dense on a specified cone. The full list of legal rows for a
pattern may have several different omissions at the same node.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A scheme whose row indices are nodes of a tree ordered by extension. -/
structure Table (V : Set ZFSet.{u}) [TransitiveModel V] extends Scheme V where
  /-- The fixed tree. -/
  T : ZFSet.{u}
  /-- The tree belongs to the model. -/
  tree : T ∈ V

namespace Table

variable (D : Table V) {p q t a b z f u x y d g v r i : ZFSet.{u}}

/-- Rows consist of the reading node and the forbidden set. -/
def testsAt := ZFSet.prod D.T D.toScheme.sets

/-- The space of possible lists. -/
def families := powersetIn V D.testsAt

/-- The row space belongs to the model. -/
theorem testsAt_mem : D.testsAt ∈ V := prod_mem D.tree D.toScheme.sets_mem

/-- The list space belongs to the model. -/
theorem families_mem : D.families ∈ V := powersetIn_mem D.testsAt_mem

/-- A list covers the cone above b. -/
def Full (b f : ZFSet.{u}) : Prop :=
  ∀ x ∈ D.T, b ⊆ x → ∃ d ∈ D.T, x ⊆ d ∧
    ∃ z ∈ D.toScheme.sets, ZFSet.pair d z ∈ f

/-- Successful rows, with the old positives a exempt from the test. -/
def Live (b f a p : ZFSet.{u}) : Prop :=
  ∀ x ∈ D.T, b ⊆ x → ∃ d ∈ D.T, x ⊆ d ∧
    ∃ z ∈ D.toScheme.sets, ZFSet.pair d z ∈ f ∧ Avoid a p z

/-- A new promise is live at issuance. -/
theorem at_start (hf : D.Full b f) (p : ZFSet.{u}) : D.Live b f (p ∩ D.X) p := by
  intro x hx hb
  obtain ⟨d, hd, hs, z, hz, hr⟩ := hf x hx hb
  exact ⟨d, hd, hs, z, hz, hr, fun _ ht h ↦
    ZFSet.mem_inter.mpr ⟨ht, (D.toScheme.mem_sets.mp hz).2 h⟩⟩

/-- Removing positive entries preserves the promise. -/
theorem restrict (h : D.Live b f a q) (hs : ∀ y ∈ p, y ∈ D.X → y ∈ q) :
    D.Live b f a p := by
  intro x hx hb
  obtain ⟨d, hd, hxd, z, hz, hr, ht⟩ := h x hx hb
  exact ⟨d, hd, hxd, z, hz, hr, fun y hy hyz ↦
    ht y (hs y hy ((D.toScheme.mem_sets.mp hz).2 hyz)) hyz⟩

/-- The code records the cone root together with the pattern. -/
def ticket (b u f a : ZFSet.{u}) :=
  D.toScheme.promise (ZFSet.pair b u) f a

/-- The two kinds of entries are disjoint. -/
theorem ticket_not_point : D.ticket b u f a ∉ D.X := D.toScheme.promise_not_point

/-- All possible entries. -/
def universeOf := D.X ∪ ZFSet.prod {D.X} (ZFSet.prod {D.tag}
  (ZFSet.prod (ZFSet.prod (ZFSet.prod D.T D.U) D.families) D.toScheme.sets))

/-- The entry space belongs to the model. -/
theorem universeOf_mem : D.universeOf ∈ V := union_mem D.points
  (prod_mem (singleton_mem D.points) (prod_mem (singleton_mem D.data)
    (prod_mem (prod_mem (prod_mem D.tree D.supports) D.families_mem) D.toScheme.sets_mem)))

/-- A positive entry enforces smallness and a ticket enforces coverage. -/
def Admit (t p : ZFSet.{u}) : Prop :=
  (t ∈ D.X ∧ D.small t p) ∨ ∃ b ∈ D.T, ∃ u ∈ D.U, ∃ f ∈ D.families,
    ∃ a ∈ D.toScheme.sets, t = D.ticket b u f a ∧ D.toScheme.Legal u f ∧ D.Live b f a p

/-- Test for a positive entry. -/
theorem positive (ht : t ∈ D.X) : D.Admit t p ↔ D.small t p := by
  refine ⟨?_, fun h ↦ .inl ⟨ht, h⟩⟩
  rintro (⟨-, h⟩ | ⟨_, -, _, -, _, -, _, -, rfl, -⟩)
  · exact h
  exact (D.ticket_not_point ht).elim

/-- Test for a ticket. -/
theorem issued : D.Admit (D.ticket b u f a) p ↔
    b ∈ D.T ∧ u ∈ D.U ∧ f ∈ D.families ∧ a ∈ D.toScheme.sets ∧
      D.toScheme.Legal u f ∧ D.Live b f a p := by
  constructor
  · rintro (⟨h, -⟩ | ⟨x, hx, v, hv, g, hg, y, hy, he, hl⟩)
    · exact (D.ticket_not_point h).elim
    obtain ⟨h, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2
    obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    exact ⟨hx, hv, hg, hy, hl⟩
  · rintro ⟨hb, hu, hf, ha, hl⟩
    exact .inr ⟨b, hb, u, hu, f, hf, a, ha, rfl, hl⟩

/-- All quantifiers in the promise clause are bounded. -/
theorem admission : Definable2 V D.Admit := by
  have hx := D.points
  have hu := D.supports
  have hf := D.families_mem
  have hs := D.toScheme.sets_mem
  have hr := D.tests
  have ht := D.data
  have hT := D.tree
  have he : Definable2 V D.toScheme.Legal := by unfold Scheme.Legal; zfdef
  have hA : Definable3 V Avoid := by unfold Avoid; zfdef
  unfold Admit ticket Scheme.promise Live
  zfdef [D.formula, hA, he]

/-- The countable forcing ordered by adding entries. -/
def forcing : System V where
  base := D.universeOf
  mem := D.universeOf_mem
  test := D.Admit
  formula := D.admission
  mono := by
    intro t p q hp hq hs ht h
    rcases h with ⟨hx, h⟩ | ⟨b, hb, u, hu, f, hf, a, ha, he, hl, h⟩
    · exact .inl ⟨hx, D.mono hp hq (fun _ h _ ↦ hs h) ht hx h⟩
    exact .inr ⟨b, hb, u, hu, f, hf, a, ha, he, hl, D.restrict h (fun _ h _ ↦ hs h)⟩

end Table

end TopologyByExample.Forcing.TreePromises
