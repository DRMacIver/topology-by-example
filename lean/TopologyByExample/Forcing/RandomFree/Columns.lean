/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Slots
public import TopologyByExample.Forcing.RandomFree.Ultra
public import TopologyByExample.Forcing.Model.Sections

/-!
# Countably supported limits of columns

A column records the slots forbidden at a point. A relation is
approximated if every finite subset lies in a single column. We work
with triangular arrays for which each approximated relation in the
model has bounded support. This condition passes to smaller models
with the same first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

/-- A column records forbidden pairs of points and slots. -/
abbrev column (V : Set ZFSet.{u}) [TransitiveModel V] (T β : ZFSet.{u}) : ZFSet.{u} :=
  sectionIn T (ZFSet.prod (aleph1In V) ZFSet.omega) β

/-- Every finite subset of the relation is included in some column. -/
def Approximated (V : Set ZFSet.{u}) [TransitiveModel V] (T d : ZFSet.{u}) : Prop :=
  d ∈ V ∧ d ⊆ ZFSet.prod (aleph1In V) ZFSet.omega ∧
    ∀ s ∈ finSubsetsIn V (ZFSet.prod (aleph1In V) ZFSet.omega), s ⊆ d →
      ∃ β ∈ aleph1In V, ∀ z ∈ s, ZFSet.pair β z ∈ T

/-- Triangular array with only countably supported approximated relations. -/
structure Sparse (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : Prop where
  /-- The table belongs to the model. -/
  mem : T ∈ V
  /-- Each forbidden slot comes from an earlier point. -/
  lt : ∀ β ∈ aleph1In V, ∀ x ∈ aleph1In V, ∀ n ∈ ZFSet.omega,
    ZFSet.pair β (ZFSet.pair x n) ∈ T → x ∈ β
  /-- Approximated relations are supported on a bounded set of points. -/
  bound : ∀ d, Approximated V T d → ∃ γ ∈ aleph1In V, ∀ x ∈ aleph1In V,
    ∀ n ∈ ZFSet.omega, ZFSet.pair x n ∈ d → x ∈ γ

/-- A finite set admits assignments for every column it names. -/
def Good (V : Set ZFSet.{u}) [TransitiveModel V] (T s : ZFSet.{u}) : Prop :=
  ∀ β ∈ s, Fits s (column V T β) ∅ ∅ ZFSet.omega

variable {T d s : ZFSet.{u}}

/-- Each column is approximated. -/
theorem approximated_column (hT : T ∈ V) {β} (hb : β ∈ W) :
    Approximated V T (column V T β) :=
  ⟨sectionIn_mem hT (prod_mem aleph1In_mem omega_mem) (trans aleph1In_mem hb),
    ZFSet.sep_subset, fun _ _ hs ↦ ⟨β, hb, fun _ hz ↦ (mem_sectionIn.mp (hs hz)).2⟩⟩

/-- The empty relation is approximated. -/
theorem approximated_empty : Approximated V T ∅ :=
  ⟨empty_mem V, ZFSet.empty_subset _, fun _ _ hs ↦
    ⟨_, omega_mem_aleph1In, fun _ hx ↦ (ZFSet.notMem_empty _ (hs hx)).elim⟩⟩

/-- Finite subsets of a good set are good. -/
theorem Good.mono (hs : Good V T s) {r} (hr : r ⊆ s) : Good V T r :=
  fun _ hb ↦ (hs _ (hr hb)).mono hr

/-- Sparsity is inherited when passing to an earlier stage of a ccc iteration. -/
theorem Sparse.anti {N : Set ZFSet.{u}} [TransitiveModel N] (h : Sparse V T) (hn : N ⊆ V)
    (he : aleph1In N = W) (ht : T ∈ N) : Sparse N T := by
  refine ⟨ht, ?_, ?_⟩
  · rw [he]
    exact h.lt
  · intro d hd
    unfold Approximated at hd
    rw [he] at hd ⊢
    refine h.bound d ⟨hn hd.1, hd.2.1, fun s hs ↦ hd.2.2 s ?_⟩
    rw [mem_finSubsetsIn_iff (prod_mem (he ▸ aleph1In_mem (M := N)) omega_mem)]
    exact (mem_finSubsetsIn_iff (prod_mem aleph1In_mem omega_mem)).mp hs

/-- The family of approximated relations on point-slot pairs. -/
def relations (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Approximated V T)
    (powersetIn V (ZFSet.prod (aleph1In V) ZFSet.omega))

/-- Membership in the family of approximated relations. -/
theorem mem_relations : d ∈ relations V T ↔ Approximated V T d :=
  ZFSet.mem_sep.trans ⟨And.right, fun hd ↦
    ⟨(mem_powersetIn (prod_mem aleph1In_mem omega_mem)).mpr ⟨hd.1, hd.2.1⟩, hd⟩⟩

/-- The family of approximated relations belongs to the model. -/
theorem relations_mem (ht : T ∈ V) : relations V T ∈ V := by
  let A := ZFSet.prod W ZFSet.omega
  have hw := aleph1In_mem (M := V)
  have ha : A ∈ V := prod_mem hw omega_mem
  have hf := finSubsetsIn_mem ha
  let P (d : ZFSet.{u}) := ∀ s ∈ finSubsetsIn V A, s ⊆ d → ∃ β ∈ W, ∀ z ∈ s, ZFSet.pair β z ∈ T
  have hp : ZFSet.sep P (powersetIn V A) ∈ V := by
    refine sep_mem_of_definable ?_ (powersetIn_mem ha)
    unfold P
    zfdef
  suffices relations V T = ZFSet.sep P (powersetIn V A) by rwa [this]
  ext d
  rw [mem_relations, ZFSet.mem_sep, mem_powersetIn ha]
  exact and_assoc.symm

end TopologyByExample.Forcing.RandomFree
