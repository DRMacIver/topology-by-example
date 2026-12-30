/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.StageTopology
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Clopen coordinate tests at each stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

variable (a : I → X → Bool) (f : J → X → Bool) (L : Set J)

/-- Any answer to a single active test defines an open set. -/
theorem coordinate_open (k : I ⊕ J) (hk : k ∈ active L) (b : Bool) :
    IsOpen[stage a f L] {x | Sum.elim a f k x = b} := by
  intro x hx
  refine ⟨{(k,b)},countable_singleton _,?_,?_,?_⟩
  · rintro q (rfl : q = _)
    exact hk
  · rintro q (rfl : q = _)
    exact hx
  exact fun y hy ↦ hy (k,b) (mem_singleton _)

/-- Activated tests define clopen cuts. -/
theorem coordinate_clopen (j : J) (hj : j ∈ L) :
    @IsClopen X (stage a f L) {x | f j x = true} := by
  let := stage a f L
  have ho (b : Bool) : IsOpen {x | f j x = b} := coordinate_open a f L (.inr j) hj b
  refine ⟨isOpen_compl_iff.mp ?_,ho _⟩
  simpa only [compl_ofPred, Bool.not_eq_true] using ho false

/-- Initial coordinates separating points make each topology Hausdorff. -/
theorem stage_t2 (ha : Injective fun x ↦ fun i ↦ a i x) :
    @T2Space X (stage a f L) := by
  let := stage a f L
  refine (t2Space_iff X).mpr ?_
  intro x y hxy
  obtain ⟨i,hi⟩ := not_forall.mp (show ¬ ∀ i, a i x = a i y from
    fun h ↦ hxy (ha (funext h)))
  refine ⟨_,_,coordinate_open a f L (.inl i) True.intro (a i x),
    coordinate_open a f L (.inl i) True.intro (a i y),rfl,rfl,?_⟩
  exact disjoint_left.mpr fun z hx hy ↦ hi
    ((show a i z = a i x from hx).symm.trans hy)

/-- Every countable cylinder on active coordinates is closed. -/
theorem box_closed {P : Pattern I J} (hl : Uses P L) :
    @IsClosed X (stage a f L) (box a f P) := by
  let := stage a f L
  apply isOpen_compl_iff.mp
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  change ¬ ∀ q ∈ P, Sum.elim a f q.1 x = q.2 at hx
  push Not at hx
  obtain ⟨q,hq,hx⟩ := hx
  exact ⟨_,fun y hy hh ↦ hx
    ((show Sum.elim a f q.1 y = Sum.elim a f q.1 x from hy).symm.trans (hh q hq)),
    coordinate_open a f L q.1 (hl q hq) (Sum.elim a f q.1 x),rfl⟩

end TopologyByExample.ColourGraph
