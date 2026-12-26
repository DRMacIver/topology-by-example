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

end TopologyByExample.Forcing.CaptureSmall
