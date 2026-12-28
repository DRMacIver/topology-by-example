/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Connectives
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
public import TopologyByExample.Forcing.Definability.Operations

/-!
# Events at countably many orders

Each cut in a countable cofinal sequence comes with its own forcing
order. Store a sequence of relations on these orders as a single set
of triples, with one common domain of parameters. Definability of the
orders lets us code the sequence of all Boolean differences as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRecurrence

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I T A E F z p q t n α : ZFSet.{u}}

/-- A countable sequence of forcing orders with definable underlying
sets and order relations. -/
structure Orders (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- Order at an index. -/
  poset : ∀ n ∈ ZFSet.omega.{u}, ForcingPoset V
  /-- Underlying domains, extended to arbitrary arguments. -/
  pool : ZFSet.{u} → ZFSet.{u}
  /-- The pool operation is internal. -/
  mem : ∀ n ∈ V, pool n ∈ V
  /-- A uniform definition. -/
  def_pool : Definable2 V fun Y n ↦ Y = pool n
  /-- The pool at a natural number is the set of conditions. -/
  eq : ∀ n, ∀ hn : n ∈ ZFSet.omega, pool n = (poset n hn).P
  /-- The order relation, extended to arbitrary arguments. -/
  le : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- A uniform definition. -/
  def_le : Definable3 V le
  /-- This defines the order on each poset. -/
  iff : ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ p q, le n p q ↔ (poset n hn).Le p q

namespace Orders

variable (L : Orders V)

/-- An ambient set of indices containing all conditions tagged by the cut. -/
theorem indices : ∃ I ∈ V, ∀ n ∈ ZFSet.omega, ∀ p ∈ L.pool n, ZFSet.pair n p ∈ I := by
  have hd : Definable2 V fun n Y ↦ Y = L.pool n := by zfdef [L.def_pool]
  obtain ⟨a, ha, h⟩ := collection_of_definable hd omega_mem
    fun _ hn ↦ ⟨_, L.mem _ (trans omega_mem hn), rfl⟩
  refine ⟨_, prod_mem omega_mem (sUnion_mem ha), fun n hn p hp ↦ ZFSet.pair_mem_prod.mpr
    ⟨hn, ZFSet.mem_sUnion.mpr ?_⟩⟩
  obtain ⟨_, hx, rfl⟩ := h n hn
  exact ⟨_, hx, hp⟩

/-- Read the relation at a single cut. -/
def layer (T A n : ZFSet.{u}) :=
  ZFSet.pairSep (fun p t ↦ ZFSet.pair (ZFSet.pair n p) t ∈ A) (L.pool n) T

/-- The layers are internal. -/
theorem layer_mem (ht : T ∈ V) : ∀ A ∈ V, ∀ n ∈ V, L.layer T A n ∈ V :=
  fun _ ha _ hn ↦ pairSep_mem (by zfdef) (L.mem _ hn) ht

/-- Their uniform definition. -/
theorem def_layer (ht : T ∈ V) :
    Definable3 V fun Y A n ↦ Y = L.layer T A n := by
  refine definable3_operation _ (L.layer_mem ht) ?_
  have h : Definable3 V fun z A n ↦ ∃ p ∈ L.pool n, ∃ t ∈ T,
      z = ZFSet.pair p t ∧ ZFSet.pair (ZFSet.pair n p) t ∈ A := by zfdef [L.def_pool, L.mem]
  exact h.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

/-- Read an instance in a layer. -/
theorem at_layer (hn : n ∈ ZFSet.omega) :
    At (L.layer T A n) p t ↔ p ∈ (L.poset n hn).P ∧ t ∈ T ∧ ZFSet.pair (ZFSet.pair n p) t ∈ A := by
  rw [← L.eq _ hn]
  exact pair_mem_pairSep

/-- A code for the new part of `E` over `F`, at the indicated cut. -/
def difference (T n E F : ZFSet.{u}) :=
  E ∩ ZFSet.pairSep (fun p t ↦ ∀ q ∈ L.pool n, L.le n q p → ¬ At F q t) (L.pool n) T

/-- This is a Boolean difference. -/
theorem difference_eq (hn : n ∈ ZFSet.omega) :
    L.difference T n E F = E ∩ opposite (L.poset n hn) T F := by
  unfold difference opposite Refutes
  simp only [L.eq _ hn, L.iff _ hn]

/-- A sequence of difference codes is internal. -/
theorem diff_mem (ht : T ∈ V) (he : E ∈ V) (hf : F ∈ V) (hn : n ∈ V) :
    L.difference T n E F ∈ V := by
  have hp := L.mem _ hn
  exact inter_mem he (pairSep_mem (by zfdef [L.def_le, def_at]) hp ht)

/-- The difference of two definable sequences is definable, uniformly
in one additional argument such as the rank of approximation. -/
theorem def_diff (ht : T ∈ V) {a b : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (ha : Definable3 V fun Y α n ↦ Y = a α n) (hma : ∀ α ∈ V, ∀ n ∈ V, a α n ∈ V)
    (hb : Definable3 V fun Y α n ↦ Y = b α n) (hmb : ∀ α ∈ V, ∀ n ∈ V, b α n ∈ V) :
    Definable3 V fun Y α n ↦ Y = L.difference T n (a α n) (b α n) := by
  refine definable3_operation _ (fun α hα n hn ↦ L.diff_mem ht (hma α hα n hn) (hmb α hα n hn) hn)
    ?_
  have h : Definable3 V fun z α n ↦ z ∈ a α n ∧ ∃ p ∈ L.pool n, ∃ t ∈ T, z = ZFSet.pair p t ∧
      ∀ q ∈ L.pool n, L.le n q p → ¬ At (b α n) q t := by
    zfdef [ha, hma, hb, hmb, L.def_pool, L.mem, L.def_le, def_at]
  exact h.of_iff fun _ _ ↦ by simp only [difference, ZFSet.mem_inter, ZFSet.mem_pairSep]

end Orders

end TopologyByExample.Forcing.CaptureRecurrence
