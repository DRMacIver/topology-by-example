/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Core
public import TopologyByExample.Forcing.Capture.Signs.Small.Pack
public import TopologyByExample.Forcing.Capture.Signs.Small.Paint
public import TopologyByExample.Forcing.Capture.Signs.Small.Pool

/-!
# Partial assignments of tests to slots

A sketch assigns a Boolean test to each of a finite set of slots.
All labels in a slot are evaluated by this one test.
A sketch can be enlarged by placing a single further test in any
finite set of previously unoccupied slots.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

variable {x y z W v : ZFSet.{u}} {l : ℕ → ZFSet.{u}}

variable {R C : ZFSet.{u}} {s : Finset ℕ} {u : ℕ → ZFSet.{u}}

/-- Functionality for assignments to slots. -/
def Unique (W p : ZFSet.{u}) := ∀ i ∈ ZFSet.omega, ∀ y ∈ W, ∀ z ∈ W,
  ZFSet.pair i y ∈ p → ZFSet.pair i z ∈ p → y = z

/-- A finite partial assignment of tests. -/
def Sketch (W p : ZFSet.{u}) :=
  Small (ZFSet.prod ZFSet.omega W) p ∧ Unique W p

/-- The set of all partial assignments. -/
def sketches (W : ZFSet.{u}) :=
  ZFSet.sep (Unique W) (pool (ZFSet.prod ZFSet.omega W))

theorem mem_sketches : p ∈ sketches W ↔ Sketch W p := by
  rw [sketches, ZFSet.mem_sep, mem_pool]
  rfl

theorem empty_sketch : ∅ ∈ sketches W := mem_sketches.mpr
  ⟨Small.empty, fun _ _ _ _ _ _ hh ↦ (ZFSet.notMem_empty _ hh).elim⟩

theorem sketches_mem (hw : W ∈ V) : sketches W ∈ V :=
  sep_mem_of_definable (by unfold Unique; zfdef) (pool_mem (prod_mem omega_mem hw))

omit [TransitiveModel V] in
theorem sketches_sub (f : Frame V S X B) : sketches (core f) ⊆ core f := by
  intro p hp
  have hh := (mem_sketches.mp hp).1
  refine (Core.domain f).finite hh.1 fun z hz ↦ ?_
  obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hh.2 hz)
  exact (Core.domain f).pair ((Core.domain f).nat hi) hy

theorem sketches_test (f : Frame V S X B) (hs : Stored V S B) :
    sketches (core f) ∈ B :=
  Core.subset_test f hs (sketches_mem (Core.internal f hs)) (sketches_sub f)

theorem sketches_count (f : Frame V S X B) (hs : Stored V S B) :
    IsCountableIn V (sketches (core f)) :=
  isCountableIn_of_subset (sketches_mem (Core.internal f hs)) (Core.internal f hs)
    (sketches_sub f) (Core.countable f hs)

theorem Sketch.occupied (h : Sketch W p) : {i | i ∈ dom p}.Finite := by
  refine (h.1.1.image (fun z ↦ (unpack z).1)).subset fun i hi ↦ ?_
  obtain ⟨y, hy⟩ := mem_dom.mp hi
  exact ⟨_, hy, by simp only [unpack_pair]⟩

/-- Extension of a sketch, using one test for every indicated slot
which is still free. -/
theorem Sketch.add (h : Sketch W p) (hy : y ∈ W) (s : Finset ℕ)
    (hu : ∀ i, u i ∈ ZFSet.omega) :
    ∃ q, Sketch W q ∧ p ⊆ q ∧ ∀ i ∈ s, u i ∉ dom p → ZFSet.pair (u i) y ∈ q := by
  classical
  let A := pack (fun i ↦ ZFSet.pair (u i) y) (s.filter fun i ↦ u i ∉ dom p)
  have ha : Small (ZFSet.prod ZFSet.omega W) A := by
    refine ⟨pack_finite _ _, fun z hz ↦ ?_⟩
    obtain ⟨i, -, rfl⟩ := mem_pack.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hu i, hy⟩
  have hv i z (he : ZFSet.pair i z ∈ A) : i ∉ dom p ∧ y = z := by
    obtain ⟨j, hj, he⟩ := mem_pack.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨(Finset.mem_filter.mp hj).2, rfl⟩
  refine ⟨p ∪ A, ⟨h.1.union ha, ?_⟩, fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx),
    fun i hi hu ↦ ZFSet.mem_union.mpr (.inr (mem_pack_of_mem _ (Finset.mem_filter.mpr
      ⟨hi, hu⟩)))⟩
  intro i hi b hb c hc he hf
  rcases ZFSet.mem_union.mp he with he | he <;> rcases ZFSet.mem_union.mp hf with hf | hf
  · exact h.2 _ hi _ hb _ hc he hf
  · exact ((hv _ _ hf).1 (mem_dom.mpr ⟨_, he⟩)).elim
  · exact ((hv _ _ he).1 (mem_dom.mpr ⟨_, hf⟩)).elim
  exact (hv _ _ he).2.symm.trans (hv _ _ hf).2

end Origin

end TopologyByExample.Forcing.CaptureSmall
