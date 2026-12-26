/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Reindex
public import TopologyByExample.Forcing.Capture.Signs.Small.Uniform

/-!
# Combining a finite list of formulas

A finite family of arithmetic predicates can be supplied as a
single predicate with a further argument giving the family index.
The corresponding assertion for series follows on each lower cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

open Walsh

/-- Finite conjunctions of arithmetic predicates. -/
theorem Arith.finite {ι : Type*} {P : ι → ZFSet.{u} → Oracle.{u} → α → Prop}
    {s : Set ι} (hs : s.Finite) (h : ∀ i ∈ s, m.Arith (P i)) :
    m.Arith fun t f a ↦ ∀ i ∈ s, P i t f a := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    exact (Arith.eq (Fn.id (m := m) (α := α)) Fn.id).of_iff fun _ _ _ _ _ ↦ by simp
  | @insert i s hi hs ih =>
    refine ((h i (Set.mem_insert _ _)).and (ih fun j hj ↦ h _ (Set.mem_insert_of_mem _ hj))).of_iff
      fun _ _ _ _ _ ↦ ?_
    simp

/-- An extra argument may be used to select an arithmetic test from a
finite list. -/
theorem Arith.pick [Finite β] {P : β → ZFSet.{u} → Oracle.{u} → α → Prop}
    (h : ∀ i, m.Arith (P i)) {g : ZFSet.{u} → Oracle.{u} → α → β} (hg : m.Fn g) :
    m.Arith fun t f a ↦ P (g t f a) t f a := by
  have hp (i : β) : m.Arith fun t f a ↦ g t f a = i → P i t f a :=
    (Arith.eq hg (Fn.const i)).imp (h i)
  exact (Arith.finite (Set.finite_univ) (fun i _ ↦ hp i)).of_iff fun _ _ _ _ _ ↦ by simp

theorem Fn.pieces [Finite β] {g : ZFSet.{u} → α → β → γ}
    (h : ∀ i, m.Fn fun t _ a ↦ g t a i) :
    m.Fn fun t _ (p : α × β) ↦ g t p.1 p.2 := by
  apply Arith.pick (P := fun i t _ (p : (α × β) × γ) ↦ g t p.1.1 i = p.2)
    _ Simple.id.fst.snd.fn
  exact fun i ↦ Arith.pull (h i) (Simple.id.fst.fst.pair Simple.id.snd)

theorem Expansion.pieces [Finite β] {g : ZFSet.{u} → α → β → Series γ}
    (h : ∀ i, m.Expansion fun t _ a ↦ g t a i) :
    m.Expansion fun t _ (p : α × β) ↦ g t p.1 p.2 := by
  apply Arith.pick (P := fun i t _ (p : ((α × β) × Finset γ) × Fraction) ↦
    fraction p.2 < g t p.1.1.1 i p.1.2) _ Simple.id.fst.fst.snd.fn
  exact fun i ↦ Arith.pull (h i)
    ((Simple.id.fst.fst.fst.pair Simple.id.fst.snd).pair Simple.id.snd)

end Language

/-- A finite tuple is kept as a list ending with the empty set. -/
def tuple : {n : ℕ} → (Fin n → ZFSet.{u}) → ZFSet.{u}
  | 0, _ => ∅
  | n+1, x => ZFSet.pair (x 0) (tuple fun i : Fin n ↦ x i.succ)

/-- Project out one component of a tuple. -/
def coord : ℕ → ZFSet.{u} → ZFSet.{u}
  | 0, p => (unpack p).1
  | i+1, p => coord i (unpack p).2

theorem coord_term (S : ZFSet.{u}) (n : ℕ) {s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hs : Term S s) : Term S fun ρ ↦ coord n (s ρ) := by
  induction n generalizing s with
  | zero => exact hs.left
  | succ i ih => exact ih hs.right

variable {n : ℕ} {x : Fin n → ZFSet.{u}}

theorem coord_tuple (x : Fin n → ZFSet.{u}) (i : Fin n) :
    coord i.val (tuple x) = x i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · simp [coord, tuple]
    simp only [Fin.val_succ, coord, tuple, unpack_pair]
    exact ih _ _

theorem tuple_mem (a : Domain S) (h : ∀ i, x i ∈ S) : tuple x ∈ S := by
  induction n with
  | zero => exact a.empty
  | succ n ih => exact a.pair (h 0) (ih fun i ↦ h i.succ)

omit [TransitiveModel V] in
theorem tuple_supp (D : Frame V S X B) (h : ∀ i, x i ∈ S) (i : Fin n) :
    D.supp (x i) ⊆ D.supp (tuple x) := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    have ht : ∀ i : Fin n, x i.succ ∈ S := fun i ↦ h _
    rw [tuple, D.pair (h 0) (tuple_mem D.alg.toDomain ht)]
    refine Fin.cases Set.subset_union_left (fun j ↦ ?_) i
    exact (ih ht j).trans Set.subset_union_right

end TopologyByExample.Forcing.CaptureSmall
