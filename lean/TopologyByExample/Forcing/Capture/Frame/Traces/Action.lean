/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Inverse
public import TopologyByExample.Forcing.Capture.Frame.Traces.Symbols
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Substitution maps on powers

Each pattern gives a unique map from the tuples of arguments to the tuples
read by the pattern. Its inverse images preserve Borel sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X H m n σ i a t x y u v f : ZFSet.{u}}

/-- A function on a fixed domain is determined by its entries. -/
theorem func_ext {Y : ZFSet.{u}} (hu : ZFSet.IsFunc m X u) (hv : ZFSet.IsFunc m Y v)
    (he : ∀ i ∈ m, apply u i = apply v i) : u = v := by
  ext z
  constructor
  · intro h
    obtain ⟨i, hi, x, -, rfl⟩ := ZFSet.mem_prod.mp (hu.1 h)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hu) h, he i hi]
    exact pair_apply_mem_of_isFunc hv hi
  intro h
  obtain ⟨i, hi, x, -, rfl⟩ := ZFSet.mem_prod.mp (hv.1 h)
  rw [← apply_eq_of_mem (isFunction_of_isFunc hv) h, ← he i hi]
  exact pair_apply_mem_of_isFunc hu hi

omit [TransitiveModel V] in
/-- The value of a symbol is unique. -/
theorem Reads.unique (h : Reads V a t x) (h' : Reads V a t y) : x = y := by
  rcases h with ⟨i, hi, rfl, rfl⟩ | rfl
  · exact ((reads_slot hi).mp h').symm
  exact (reads_literal.mp h').symm

omit [TransitiveModel V] in
/-- Pattern evaluation is unique on tuples. -/
theorem Fills.unique (h : Fills V m σ t u) (h' : Fills V m σ t v)
    (hu : ZFSet.IsFunc m X u) (hv : ZFSet.IsFunc m X v) : u = v :=
  func_ext hu hv fun _ hi ↦ (h _ hi).unique (h' _ hi)

/-- The value of an allowed symbol exists. -/
theorem read_exists (hn : n ∈ V) (hs : H ⊆ X) (ha : a ∈ symbols n H)
    (ht : ZFSet.IsFunc n X t) : ∃ y ∈ X, Reads V a t y := by
  rcases mem_symbols.mp ha with ⟨i, hi, rfl⟩ | ⟨y, hy, rfl⟩
  · exact ⟨_, apply_mem_codomain ht hi, (reads_slot (trans hn hi)).mpr rfl⟩
  exact ⟨_, hs hy, reads_literal.mpr rfl⟩

/-- Every pattern can be evaluated on its input tuples. -/
theorem fills_exists (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hs : H ⊆ X) (hσ : σ ∈ patterns m n H) (ht : t ∈ tuples V X n) :
    ∃ u ∈ tuples V X m, Fills V m σ t u := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  have hv := trans (omega_mem (M := V)) hn
  choose g hg h using fun i : Fin l ↦ read_exists hv hs
    (apply_mem_codomain (ZFSet.mem_funs.mp hσ) (index_mem i)) ((mem_tuples hx hn).mp ht)
  refine ⟨_, (mem_tuples hx hm).mpr (tuple_func hg), fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  rw [tuple_apply]
  exact h i

/-- The internal graph `f` interprets the pattern `σ`. -/
def Acts (V : Set ZFSet.{u}) [TransitiveModel V] (X m n σ f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (tuples V X n) (tuples V X m) f ∧
    ∀ t ∈ tuples V X n, Fills V m σ t (apply f t)

/-- The action is definable. -/
theorem def_acts (hx : X ∈ V) (hm : m ∈ V) (hn : n ∈ V) :
    Definable2 V (Acts V X m n) := by
  have hu := tuples_mem _ hx _ hm
  have ht := tuples_mem _ hx _ hn
  unfold Acts
  zfdef [def_fills hm]

/-- Every pattern has an internal interpretation. -/
theorem acts_exists (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hh : H ∈ V) (hs : H ⊆ X) (hσ : σ ∈ patterns m n H) :
    ∃ f ∈ V, Acts V X m n σ f := by
  have hv := trans (omega_mem (M := V)) hm
  have hσv := trans (patterns_mem hm hn hh) hσ
  have hd : Definable2 V (Fills V m σ) := by zfdef [def_fills hv]
  obtain ⟨f, hf, h⟩ := exists_selector_of_definable (tuples_mem _ hx _ (trans omega_mem hn))
    (tuples_mem _ hx _ hv) hd fun _ ht ↦ fills_exists hx hm hn hs hσ ht
  exact ⟨_, hf, h⟩

/-- A tuple read from an input is the value of the internal map there. -/
theorem Acts.eq (h : Acts V X m n σ f) (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (ht : t ∈ tuples V X n) (hu : u ∈ tuples V X m) (he : Fills V m σ t u) :
    apply f t = u :=
  (h.2 _ ht).unique he ((mem_tuples hx hm).mp (apply_mem_codomain h.1 ht))
    ((mem_tuples hx hm).mp hu)

/-- A variable projection or a constant passes the coordinate tests. -/
theorem Acts.readable (h : Acts V X m n σ f) (hx : X ∈ V) (hn : n ∈ V)
    (hσ : σ ∈ patterns m n H) : Readable V X m n f := by
  intro i hi j hj k hk
  have hr := apply_mem_codomain (ZFSet.mem_funs.mp hσ) hi
  rcases mem_symbols.mp hr with ⟨a, ha, he⟩ | ⟨x, -, he⟩
  · refine (coordinate hx hn ha hj hk).of_iff fun t ht ↦ ?_
    have he' := h.2 _ ht _ hi
    rw [he, reads_slot (trans hn ha)] at he'
    rw [he']
  refine (Test.const hx hn (apply x j = k)).of_iff fun t ht ↦ ?_
  have he' := h.2 _ ht _ hi
  rw [he, reads_literal] at he'
  rw [he']

/-- Substituting variables and constants preserves Borel predicates. -/
theorem Acts.pull (h : Acts V X m n σ f) (hx : X ∈ V) (hm : m ∈ V) (hn : n ∈ V)
    (hσ : σ ∈ patterns m n H) (hf : f ∈ V) {P : ZFSet.{u} → Prop} (hp : Test V X m P) :
    Test V X n fun t ↦ P (apply f t) := hp.pull hx hm hn hf h.1 (h.readable hx hn hσ)

end TopologyByExample.Forcing.CaptureTraces
