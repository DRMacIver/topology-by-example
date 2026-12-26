/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Domain
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Finite expressions for configurations

An expression is a label or a finite set of subexpressions, presented by
an enumeration. Evaluation need not preserve the number of elements at
a node, since two different children may have equal values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

universe v w

/-- Enumerate a finite set, allowing the empty set. -/
theorem enumerate {α : Type v} {H : Set α} (h : H.Finite) :
    ∃ n : ℕ, ∃ f : Fin n → α, Function.Injective f ∧ Set.range f = H := by
  let := h.fintype
  let e := (Fintype.equivFin H).symm
  refine ⟨_, fun i ↦ (e i).val, Subtype.val_injective.comp e.injective, ?_⟩
  ext x
  refine ⟨?_, fun hx ↦ ⟨e.symm ⟨x, hx⟩, by simp⟩⟩
  rintro ⟨i, rfl⟩
  exact (e i).property

/-- Enumerate a finite set in the set universe. -/
theorem enumerate_set {a : ZFSet.{u}} (h : {x | x ∈ a}.Finite) :
    ∃ n : ℕ, ∃ f : Fin n → ZFSet.{u}, Function.Injective f ∧
      (∀ i, f i ∈ a) ∧ ZFSet.range f = a := by
  obtain ⟨n, f, hi, he⟩ := enumerate h
  refine ⟨_, f, hi, fun i ↦ show f i ∈ {x | x ∈ a} from he ▸ Set.mem_range_self i, ?_⟩
  exact ZFSet.ext fun x ↦ ZFSet.mem_range.trans
    (show x ∈ Set.range f ↔ x ∈ {x | x ∈ a} from he ▸ Iff.rfl)

/-- Finite set expressions with arbitrary labels. -/
inductive Form (α : Type v) where
  | label (a : α)
  | node (n : ℕ) (f : Fin n → Form α)

namespace Form

variable {α : Type v} {β : Type w}

/-- Labels used by the expression. -/
def labels : Form α → Set α
  | .label a => {a}
  | .node _ f => ⋃ i, (f i).labels

/-- The label set is finite. -/
theorem finite (e : Form α) : e.labels.Finite := by
  induction e with
  | label a => exact Set.finite_singleton a
  | node _ _ ih => exact Set.finite_iUnion ih

/-- Evaluate by replacing each label with a set. -/
def eval : Form α → (α → ZFSet.{u}) → ZFSet.{u}
  | .label a, g => g a
  | .node _ f, g => ZFSet.range fun i ↦ (f i).eval g

/-- Evaluating a node produces exactly the values of its children. -/
theorem mem_eval {n : ℕ} {f : Fin n → Form α} {g : α → ZFSet.{u}} {y : ZFSet.{u}} :
    y ∈ (node n f).eval g ↔ ∃ i, (f i).eval g = y := by
  rw [eval, ZFSet.mem_range]

/-- The value of a node is finite and belongs to the domain whenever
all the child values do. -/
theorem small_eval {n : ℕ} {f : Fin n → Form α} {g : α → ZFSet.{u}} {S : ZFSet.{u}}
    (h : ∀ i, (f i).eval g ∈ S) : Small S ((node n f).eval g) := by
  refine ⟨(Set.finite_range (fun i ↦ (f i).eval g)).subset (fun _ he ↦ mem_eval.mp he), ?_⟩
  intro y he
  obtain ⟨i, rfl⟩ := mem_eval.mp he
  exact h i

/-- Evaluating in a domain produces another configuration. -/
theorem mem (e : Form α) {g : α → ZFSet.{u}} {S : ZFSet.{u}} (d : Domain S)
    (h : ∀ i ∈ e.labels, g i ∈ S) : e.eval g ∈ S := by
  induction e with
  | label i => exact h i (Set.mem_singleton i)
  | node n f ih =>
    exact (small_eval fun i ↦ ih i fun a ha ↦ h a (Set.mem_iUnion.mpr ⟨i, ha⟩)).mem d

/-- Relabel an expression. Only its actual labels need new values. -/
def assign : (e : Form α) → (∀ a ∈ e.labels, β) → Form β
  | .label a, k => .label (k a (Set.mem_singleton a))
  | .node n f, k =>
    .node n fun i ↦ (f i).assign fun a ha ↦ k a (Set.mem_iUnion.mpr ⟨i, ha⟩)

/-- Matching the labels preserves the value. -/
theorem eval_assign (e : Form α) (k : ∀ a ∈ e.labels, β)
    {g : α → ZFSet.{u}} {h : β → ZFSet.{u}} (he : ∀ a ha, h (k a ha) = g a) :
    (e.assign k).eval h = e.eval g := by
  induction e with
  | label a => exact he a (Set.mem_singleton a)
  | node n f ih =>
    rw [assign, eval, eval]
    exact congrArg ZFSet.range (funext fun i ↦ ih i _ fun _ _ ↦ he _ _)

/-- Evaluation depends only on the labels used. -/
theorem congr (e : Form α) {g h : α → ZFSet.{u}} (he : ∀ a ∈ e.labels, g a = h a) :
    e.eval g = e.eval h := by
  induction e with
  | label a => exact he a (Set.mem_singleton a)
  | node n f ih =>
    rw [eval, eval]
    exact congrArg ZFSet.range (funext fun i ↦ ih i fun a ha ↦ he a (Set.mem_iUnion.mpr ⟨i, ha⟩))

/-- The empty expression. -/
def empty : Form α := node 0 Fin.elim0

/-- Empty evaluation. -/
theorem eval_empty (g : α → ZFSet.{u}) : empty.eval g = ∅ := by
  ext y
  rw [empty, mem_eval]
  exact iff_of_false (fun ⟨i, _⟩ ↦ Fin.elim0 i) (ZFSet.notMem_empty _)

/-- An unordered pair of expressions. -/
def both (e d : Form α) : Form α := node 2 fun i ↦ if i = 0 then e else d

/-- Unordered pairing commutes with evaluation. -/
theorem eval_both (e d : Form α) (g : α → ZFSet.{u}) :
    (both e d).eval g = {e.eval g, d.eval g} := by
  ext y
  rw [both, mem_eval, ZFSet.mem_pair]
  constructor
  · rintro ⟨i, rfl⟩
    split <;> simp
  rintro (rfl | rfl)
  · exact ⟨0, by simp⟩
  exact ⟨1, by simp⟩

/-- Ordered pairing of expressions. -/
def pair (e d : Form α) : Form α := both (both e e) (both e d)

/-- Ordered pairing commutes with evaluation. -/
theorem eval_pair (e d : Form α) (g : α → ZFSet.{u}) :
    (pair e d).eval g = ZFSet.pair (e.eval g) (d.eval g) := by
  simp only [pair, eval_both, ZFSet.pair, ZFSet.pair_eq_singleton]

end Form

end TopologyByExample.Forcing.CaptureFrame
