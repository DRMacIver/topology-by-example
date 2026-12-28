/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Columns

/-!
# Reading an ordinal and a countable graph from a single sequence

Fix an injection of the square of the natural numbers into the natural
numbers in the ground. Use its first three columns for a distinguished
value and the two projections of an enumerated graph.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open StageReflection

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {m x a b n i κ A f K δ : ZFSet.{u}}

/-- A choice of positions for the data. -/
def Slots (m : ZFSet.{u}) := IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega m

/-- Reading entry n of column k. -/
def Reads (m x : ZFSet.{u}) (k : ℕ) (n a : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair (zfNat k) n) i ∈ m ∧ ZFSet.pair i a ∈ x

/-- Pair the second and third columns at the same position. -/
def Entry (m x a b : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, Reads m x 1 n a ∧ Reads m x 2 n b

/-- A sequence encodes the ordinal a and the graph f, with both projections in K. -/
def Packed (m K x a f : ZFSet.{u}) : Prop :=
  Reads m x 0 (zfNat 0) a ∧
    (∀ z ∈ f, ∃ i ∈ K, ∃ b ∈ K, z = ZFSet.pair i b ∧ Entry m x i b) ∧
    ∀ i ∈ K, ∀ b ∈ K, Entry m x i b → ZFSet.pair i b ∈ f

/-- The packing relation is definable with the injection as parameter. -/
theorem def_packed (hm : m ∈ V) (hk : K ∈ V) : Definable3 V (Packed m K) := by
  unfold Packed Entry Reads
  have h0 : zfNat 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  zfdef

/-- Read values lie in the range type of the sequence. -/
theorem Reads.bound {k : ℕ} (h : Reads m x k n a) (hx : ZFSet.IsFunc ZFSet.omega κ x) :
    a ∈ κ := by
  obtain ⟨_, _, _, he⟩ := h
  exact (ZFSet.pair_mem_prod.mp (hx.1 he)).2

/-- The read at a given position is unique. -/
theorem Reads.unique {k : ℕ} (ha : Reads m x k n a) (hb : Reads m x k n b)
    (hs : Slots m) (hx : ZFSet.IsFunc ZFSet.omega κ x) : a = b := by
  obtain ⟨_, _, hi, ha⟩ := ha
  obtain ⟨_, _, hj, hb⟩ := hb
  obtain rfl := (isFunction_of_isFunc hs.1).2 _ _ _ hi hj
  exact (isFunction_of_isFunc hx).2 _ _ _ ha hb

/-- The decoded graph is obtained by separation inside any smaller bound
containing the sequence values. -/
theorem Packed.eq (h : Packed m K x a f) (hx : ZFSet.IsFunc ZFSet.omega κ x) (hs : κ ⊆ K) :
    f = ZFSet.pairSep (Entry m x) κ κ := by
  ext z
  constructor
  · intro hz
    obtain ⟨i, _, b, _, he, ht⟩ := h.2.1 _ hz
    obtain ⟨n, hn, hi, hb⟩ := ht
    exact ZFSet.mem_pairSep.mpr ⟨_, hi.bound hx, _, hb.bound hx, he, n, hn, hi, hb⟩
  intro hz
  obtain ⟨_, hi, _, hb, rfl, ht⟩ := ZFSet.mem_pairSep.mp hz
  exact h.2.2 _ (hs hi) _ (hs hb) ht

/-- Decoding in a transitive model. -/
theorem Packed.mem (h : Packed m K x a f) (hm : m ∈ V) (hk : κ ∈ V)
    (hxm : x ∈ V) (hx : ZFSet.IsFunc ZFSet.omega κ x) (hs : κ ⊆ K) : a ∈ κ ∧ f ∈ V := by
  refine ⟨h.1.bound hx, ?_⟩
  rw [h.eq hx hs]
  apply pairSep_mem _ hk hk
  unfold Entry Reads
  have h0 : zfNat 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  zfdef

/-- Decoding is independent of the choice of an upper bound. -/
theorem Packed.unique {y g : ZFSet.{u}} (h : Packed m κ x a f) (h' : Packed m K x y g)
    (hm : Slots m) (hx : ZFSet.IsFunc ZFSet.omega κ x) (hs : κ ⊆ K) : a = y ∧ f = g :=
  ⟨h.1.unique h'.1 hm hx, (h.eq hx (fun _ h ↦ h)).trans (h'.eq hx hs).symm⟩

end TopologyByExample.Forcing.IncidenceTable
