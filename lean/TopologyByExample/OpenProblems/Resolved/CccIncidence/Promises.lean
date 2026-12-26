/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Avoid

/-!
# Simultaneous forcing with anchored promises

In the forcings of Eisworth, Nyikos and Shelah, *Gently killing S-spaces*,
one test at an ordinal specifies a set of forbidden points. A promise
retains an unbounded set of successful tests. Recording the positive set
at issuance as an anchor removes the need to store all restrictions of
the promise. A multivalued list is allowed, since a single surviving
test at a given ordinal suffices.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Common parameters for a system of promises. -/
structure Scheme (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The possible positive points. -/
  X : ZFSet.{u}
  /-- The supports for the promises. -/
  U : ZFSet.{u}
  /-- The triples of support, ordinal and forbidden set which are allowed. -/
  rules : ZFSet.{u}
  /-- Auxiliary parameters recorded with every promise. -/
  tag : ZFSet.{u}
  /-- The points form a set of the model. -/
  points : X ∈ V
  /-- The supports form a set of the model. -/
  supports : U ∈ V
  /-- The tests belong to the model. -/
  tests : rules ∈ V
  /-- The auxiliary data belong to the model. -/
  data : tag ∈ V
  /-- The local smallness requirement for each positive point. -/
  small : ZFSet.{u} → ZFSet.{u} → Prop
  /-- Smallness is first order over the model. -/
  formula : Definable2 V small
  /-- Smallness concerns only the positive points and is inherited by subsets. -/
  mono : ∀ ⦃x p q⦄, p ∈ V → q ∈ V → (∀ y ∈ p, y ∈ X → y ∈ q) → x ∈ p → x ∈ X →
    small x q → small x p

namespace Scheme

variable (D : Scheme V) {p q t a b z f u α β : ZFSet.{u}}

/-- Possible sets of forbidden points. -/
def sets := powersetIn V D.X

/-- All pairs of an ordinal and a possible forbidden set. -/
def rows := ZFSet.prod (aleph1In V) D.sets

/-- All internal lists of tests, before checking legality on a support. -/
def lists := powersetIn V D.rows

/-- The possible forbidden sets belong to the model. -/
theorem sets_mem : D.sets ∈ V := powersetIn_mem D.points

/-- The row space belongs to the model. -/
theorem rows_mem : D.rows ∈ V := prod_mem aleph1In_mem D.sets_mem

/-- The internal lists form a set in the model. -/
theorem lists_mem : D.lists ∈ V := powersetIn_mem D.rows_mem

/-- Membership in the allowed sets. -/
theorem mem_sets : z ∈ D.sets ↔ z ∈ V ∧ z ⊆ D.X := mem_powersetIn D.points

/-- For a support u, only tests allowed on that support may be listed. -/
def Legal (u f : ZFSet.{u}) : Prop := ∀ r ∈ f, ZFSet.pair u r ∈ D.rules

/-- The promise still has unboundedly many rows admitting the positive points added since a. -/
def Live (f a p : ZFSet.{u}) : Prop :=
  ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, α ∈ β ∧
    ∃ z ∈ D.sets, ZFSet.pair β z ∈ f ∧ Avoid a p z

/-- A list has tests at unboundedly many ordinals. -/
def Cofinal (f : ZFSet.{u}) : Prop :=
  ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, α ∈ β ∧ ∃ z ∈ D.sets, ZFSet.pair β z ∈ f

/-- An unbounded list accepts a condition at the moment the promise is made. -/
theorem live_start (hf : D.Cofinal f) (p : ZFSet.{u}) : D.Live f (p ∩ D.X) p := by
  intro α hα
  obtain ⟨β, hβ, hab, z, hz, hr⟩ := hf α hα
  exact ⟨β, hβ, hab, z, hz, hr, fun _ hx h ↦
    ZFSet.mem_inter.mpr ⟨hx, (D.mem_sets.mp hz).2 h⟩⟩

/-- Only additions of positive points can interfere with a promise. -/
theorem live_mono (h : D.Live f a q) (hs : ∀ y ∈ p, y ∈ D.X → y ∈ q) : D.Live f a p := by
  intro α hα
  obtain ⟨β, hβ, hab, z, hz, hr, ht⟩ := h α hα
  exact ⟨β, hβ, hab, z, hz, hr, fun y hy hyz ↦
    ht y (hs y hy ((D.mem_sets.mp hz).2 hyz)) hyz⟩

/-- The recorded promise has support u, list f and anchor a. -/
def promise (u f a : ZFSet.{u}) :=
  ZFSet.pair D.X (ZFSet.pair D.tag (ZFSet.pair (ZFSet.pair u f) a))

/-- No promise can itself be a positive point, by foundation. -/
theorem promise_not_point : D.promise u f a ∉ D.X := by
  have h₁ : D.X ∈ ({D.X} : ZFSet.{u}) := by simp
  have h₂ : ({D.X} : ZFSet.{u}) ∈ D.promise u f a := ZFSet.mem_pair.mpr (.inl rfl)
  exact fun h ↦ (lt_irrefl D.X.rank) ((ZFSet.rank_lt_of_mem h₁).trans
    ((ZFSet.rank_lt_of_mem h₂).trans (ZFSet.rank_lt_of_mem h)))

/-- The space of entries is the disjoint union of points and promise codes. -/
def entries := D.X ∪ ZFSet.prod {D.X}
  (ZFSet.prod {D.tag} (ZFSet.prod (ZFSet.prod D.U D.lists) D.sets))

/-- The test for an entry has one clause for each kind of entry. -/
def Test (t p : ZFSet.{u}) : Prop :=
  (t ∈ D.X ∧ D.small t p) ∨
  ∃ u ∈ D.U, ∃ f ∈ D.lists, ∃ a ∈ D.sets, t = D.promise u f a ∧ D.Legal u f ∧ D.Live f a p

/-- The positive clause. -/
theorem point_iff (ht : t ∈ D.X) : D.Test t p ↔ D.small t p := by
  refine ⟨?_, fun h ↦ .inl ⟨ht, h⟩⟩
  rintro (⟨-, h⟩ | ⟨_, -, _, -, _, -, rfl, -⟩)
  · exact h
  exact (D.promise_not_point ht).elim

/-- The clause for a promise. -/
theorem promise_iff : D.Test (D.promise u f a) p ↔
    u ∈ D.U ∧ f ∈ D.lists ∧ a ∈ D.sets ∧ D.Legal u f ∧ D.Live f a p := by
  constructor
  · rintro (⟨h, -⟩ | ⟨v, hv, g, hg, b, hb, he, hl⟩)
    · exact (D.promise_not_point h).elim
    obtain ⟨h, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨hv, hg, hb, hl⟩
  · rintro ⟨hu, hf, ha, hl⟩
    exact .inr ⟨u, hu, f, hf, a, ha, rfl, hl⟩

/-- The promise tests are first order. -/
theorem test_def : Definable2 V D.Test := by
  have hx := D.points
  have hu := D.supports
  have hf := D.lists_mem
  have hs := D.sets_mem
  have hr := D.tests
  have ht := D.data
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hl : Definable3 V D.Live := by
    unfold Live Avoid
    zfdef
  have he : Definable2 V D.Legal := by
    unfold Legal
    zfdef
  unfold Test promise
  zfdef [D.formula, hl, he]

/-- The promises and local smallness requirements as a single system of tests. -/
def system : System V where
  base := D.entries
  mem := union_mem D.points (prod_mem (singleton_mem D.points) (prod_mem (singleton_mem D.data)
    (prod_mem (prod_mem D.supports D.lists_mem) D.sets_mem)))
  test := D.Test
  formula := D.test_def
  mono := by
    intro t p q hp hq hs ht h
    rcases h with ⟨hx, h⟩ | ⟨u, hu, f, hf, a, ha, he, hl, h⟩
    · exact .inl ⟨hx, D.mono hp hq (fun _ h _ ↦ hs h) ht hx h⟩
    exact .inr ⟨u, hu, f, hf, a, ha, he, hl, D.live_mono h (fun _ h _ ↦ hs h)⟩

end Scheme

end TopologyByExample.Forcing.ENS
