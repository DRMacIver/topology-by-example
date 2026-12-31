/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Definable
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Countable searches with an output table

A search allows choices depending on the current stage and state. Each state contributes
entries of a binary table. The search can be encoded by the directed graph in the splitting
instructions by recording the stage as part of the vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

/-- Data for a countable search. -/
structure Search (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The possible states of the search. -/
  states : ZFSet.{u}
  mem : states ∈ V
  count : IsCountableIn V states
  /-- The initial state. -/
  start : ZFSet.{u}
  first : start ∈ states
  /-- Permitted transitions at a specified step. -/
  next : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  step : Definable3 V next
  /-- The triples recorded by a state. -/
  mark : ZFSet.{u} → ZFSet.{u} → Prop
  bits : Definable2 V mark

namespace Search

variable {V : Set ZFSet.{u}} [TransitiveModel V] (D : Search V)
  {a x y n m i j e f t : ZFSet.{u}}

/-- A legal run. -/
structure Run (f : ZFSet.{u}) : Prop where
  mem : f ∈ V
  func : ZFSet.IsFunc ZFSet.omega D.states f
  first : apply f ∅ = D.start
  step : ∀ n ∈ ZFSet.omega, D.next n (apply f n) (apply f (insert n n))

/-- The table collected by the run. -/
def table (a f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ n ∈ ZFSet.omega, D.mark (apply f n) t) (triples a)

theorem mem_table : t ∈ D.table a f ↔ t ∈ triples a ∧ ∃ n ∈ ZFSet.omega, D.mark (apply f n) t :=
  ZFSet.mem_sep

theorem table_mem (ha : a ∈ V) (hf : f ∈ V) : D.table a f ∈ V :=
  sep_mem_of_definable (by zfdef [D.bits]) (triples_mem ha)

theorem Run.state {D : Search V} (h : D.Run f) (hn : n ∈ ZFSet.omega) :
    apply f n ∈ D.states := apply_mem_codomain h.func hn

theorem Run.graph {D : Search V} (h : D.Run f) (z : ZFSet.{u}) :
    z ∈ f ↔ ∃ n : ℕ, z = ZFSet.pair (zfNat n) (apply f (zfNat n)) := by
  have hh := isFunction_of_isFunc h.func
  constructor
  · intro hz
    obtain ⟨i, hi, x, _, rfl⟩ := ZFSet.mem_prod.mp (h.func.1 hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    exact ⟨n, congrArg (ZFSet.pair _) (apply_eq_of_mem hh hz).symm⟩
  · rintro ⟨n, rfl⟩
    exact pair_apply_mem hh ((dom_eq_of_isFunc h.func).symm ▸ zfNat_mem_omega n)

/-- Number the initial vertex by zero. Other vertices have positive numbers. -/
def Tag (e n x i : ZFSet.{u}) : Prop :=
  (n = ∅ ∧ x = D.start ∧ i = ∅) ∨ (n ≠ ∅ ∧
    i = insert (apply e (ZFSet.pair n x)) (apply e (ZFSet.pair n x)))

theorem definable_tag (he : e ∈ V) : Definable3 V (D.Tag e) := by
  have h := trans D.mem D.first
  unfold Tag
  zfdef

theorem Tag.unique {D : Search V}
    (he : IsInjection (ZFSet.prod ZFSet.omega D.states) ZFSet.omega e)
    (hn : n ∈ ZFSet.omega) (hx : x ∈ D.states) (ht : D.Tag e n x i)
    (hm : m ∈ ZFSet.omega) (hy : y ∈ D.states) (hu : D.Tag e m y i) : n = m ∧ x = y := by
  have hs (z : ZFSet.{u}) : (∅ : ZFSet.{u}) ≠ insert z z :=
    fun h ↦ ZFSet.notMem_empty z (h.symm ▸ ZFSet.mem_insert z z)
  rcases ht with ⟨rfl, rfl, rfl⟩ | ⟨_, rfl⟩ <;> rcases hu with ⟨rfl, rfl, h⟩ | ⟨_, h⟩
  · exact ⟨rfl, rfl⟩
  · exact (hs _ h).elim
  · exact (hs _ h.symm).elim
  exact ZFSet.pair_inj.mp (he.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hm, hy⟩) (insert_self_inj h))

/-- The possible transitions between vertex numbers. -/
def Edge (e i j : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ x ∈ D.states, ∃ y ∈ D.states,
    D.Tag e n x i ∧ D.Tag e (insert n n) y j ∧ D.next n x y

/-- The contributions of a numbered vertex. -/
def Contributes (e i t : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ x ∈ D.states, D.Tag e n x i ∧ D.mark x t

/-- A code for the search. -/
def code (e a : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pairSep (D.Edge e) ZFSet.omega ZFSet.omega)
    (ZFSet.pairSep (D.Contributes e) ZFSet.omega (triples a))

theorem mem_code (he : e ∈ V) (ha : a ∈ V) : D.code e a ∈ codes V a := by
  have hs := D.mem
  have hw := omega_mem (M := V)
  have h₁ : Definable2 V (D.Edge e) := by
    unfold Edge
    zfdef [D.definable_tag he, D.step]
  have h₂ : Definable2 V (D.Contributes e) := by
    unfold Contributes
    zfdef [D.definable_tag he, D.bits]
  exact ZFSet.pair_mem_prod.mpr
    ⟨(mem_powersetIn (prod_mem hw hw)).mpr ⟨pairSep_mem h₁ hw hw, Filling.pairSep_subset⟩,
      (mem_powersetIn (prod_mem hw (triples_mem ha))).mpr
        ⟨pairSep_mem h₂ hw (triples_mem ha), Filling.pairSep_subset⟩⟩

theorem mem_edge : ZFSet.pair i j ∈ fst (D.code e a) ↔
    i ∈ ZFSet.omega ∧ j ∈ ZFSet.omega ∧ D.Edge e i j := by
  rw [code, fst_pair, pair_mem_pairSep]

theorem mem_contributes : ZFSet.pair i t ∈ snd (D.code e a) ↔
    i ∈ ZFSet.omega ∧ t ∈ triples a ∧ D.Contributes e i t := by
  rw [code, snd_pair, pair_mem_pairSep]

end Search
end TopologyByExample.Forcing.SplittingLimit
