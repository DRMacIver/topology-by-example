/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Action
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Maps freezing or repeating coordinates

The exceptional part of a Borel test is covered by countably many images
of lower powers. For the descent in arity we need these maps to compose
and to remain measurable in forcing extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X m n l f g t D σ : ZFSet.{u}}

/-- Each output coordinate is a fixed vertex or an input coordinate. -/
structure Map (V : Set ZFSet.{u}) [TransitiveModel V] (X m n f : ZFSet.{u}) : Prop where
  /-- The graph belongs to the model. -/
  mem : f ∈ V
  /-- The map goes from the power of arity `n` to that of arity `m`. -/
  func : ZFSet.IsFunc (tuples V X n) (tuples V X m) f
  /-- Only repetitions and constants are allowed. -/
  coord : ∀ i ∈ m, (∃ j ∈ n, ∀ t ∈ tuples V X n, apply (apply f t) i = apply t j) ∨
    (∃ x ∈ X, ∀ t ∈ tuples V X n, apply (apply f t) i = x)

namespace Map

/-- The indicated maps remain maps in extensions. -/
theorem mono (h : Map V X m n f) (hvw : V ⊆ W) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) : Map W X m n f := by
  have hm' := (tuples_eq (hvw hx) hm).trans (tuples_eq hx hm).symm
  have hn' := (tuples_eq (hvw hx) hn).trans (tuples_eq hx hn).symm
  constructor
  · exact hvw h.mem
  · rw [hm', hn']
    exact h.func
  · rw [hn']
    exact h.coord

/-- Substitutions preserve coordinate tests. -/
theorem readable (h : Map V X m n f) (hx : X ∈ V) (hn : n ∈ V) :
    Readable V X m n f := by
  intro i hi j hj k hk
  rcases h.coord _ hi with ⟨a, ha, he⟩ | ⟨x, -, he⟩
  · exact (coordinate hx hn ha hj hk).of_iff fun _ ht ↦ by rw [he _ ht]
  exact (Test.const hx hn (apply x j = k)).of_iff fun _ ht ↦ by rw [he _ ht]

/-- Pull back a Borel test. -/
theorem pull (h : Map V X m n f) (hx : X ∈ V) (hm : m ∈ V) (hn : n ∈ V)
    {P : ZFSet.{u} → Prop} (hp : Test V X m P) :
    Test V X n fun t ↦ P (apply f t) :=
  hp.pull hx hm hn h.mem h.func (h.readable hx hn)

/-- The identity substitution. -/
theorem identity (hx : X ∈ V) (hm : m ∈ V) :
    Map V X m m (idFunc (tuples V X m)) := by
  have hf := (isBijection_idFunc (tuples V X m)).1.1
  refine ⟨idFunc_mem (tuples_mem _ hx _ hm), hf, fun i hi ↦ .inl ⟨_, hi, fun t ht ↦ ?_⟩⟩
  rw [← (pair_mem_idFunc.mp (pair_apply_mem_of_isFunc hf ht)).2]

/-- A map evaluated from a pattern is a substitution. -/
theorem of_acts (hn : n ∈ V) (hs : D ⊆ X) (hσ : σ ∈ patterns m n D)
    (hf : f ∈ V) (ha : Acts V X m n σ f) : Map V X m n f := by
  refine ⟨hf, ha.1, fun i hi ↦ ?_⟩
  rcases mem_symbols.mp (apply_mem_codomain (ZFSet.mem_funs.mp hσ) hi) with
    ⟨j, hj, he⟩ | ⟨x, hx, he⟩
  · refine .inl ⟨_, hj, fun t ht ↦ ?_⟩
    have hh := ha.2 _ ht _ hi
    rw [he, reads_slot (trans hn hj)] at hh
    exact hh
  · refine .inr ⟨_, hs hx, fun t ht ↦ ?_⟩
    have hh := ha.2 _ ht _ hi
    rw [he, reads_literal] at hh
    exact hh

/-- Substitutions are closed under composition. -/
theorem comp (hf : Map V X m n f) (hg : Map V X n l g)
    (hx : X ∈ V) (hm : m ∈ V) (hl : l ∈ V) :
    ∃ h, Map V X m l h ∧ ∀ t ∈ tuples V X l, apply h t = apply f (apply g t) := by
  have hfv := hf.mem
  have hgv := hg.mem
  have hr : Definable2 V fun t y ↦ y = apply f (apply g t) := by zfdef
  obtain ⟨h, hh, hhf, he⟩ := exists_selector_of_definable (tuples_mem _ hx _ hl)
    (tuples_mem _ hx _ hm) hr
    fun _ ht ↦ ⟨_, apply_mem_codomain hf.func (apply_mem_codomain hg.func ht), rfl⟩
  refine ⟨_, ⟨hh, hhf, fun i hi ↦ ?_⟩, he⟩
  rcases hf.coord _ hi with ⟨j, hj, h⟩ | ⟨x, hx, h⟩
  · rcases hg.coord _ hj with ⟨k, hk, h'⟩ | ⟨x, hx, h'⟩
    · exact .inl ⟨_, hk, fun _ ht ↦ by rw [he _ ht, h _ (apply_mem_codomain hg.func ht), h' _ ht]⟩
    · exact .inr ⟨_, hx, fun _ ht ↦ by rw [he _ ht, h _ (apply_mem_codomain hg.func ht), h' _ ht]⟩
  · exact .inr ⟨_, hx, fun _ ht ↦ by rw [he _ ht, h _ (apply_mem_codomain hg.func ht)]⟩

end Map

end TopologyByExample.Forcing.CaptureRank
