/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LoopExact
public import TopologyByExample.Theorems.CellLike.FunctionalLift
public import TopologyByExample.Theorems.CellLike.Stable

/-!
# Complexes of free systems

Loop a complex any number of times. If its homology at each
position vanishes in sufficiently high internal degrees, the
same remains true after looping. Consequently every functional
vanishing on the incoming boundaries descends through the
outgoing map, for every iterated loop of this complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

/-- A nonnegative complex, with an extra term at the bottom
and zero differential into that extra term. -/
structure FreeComplex where
  /-- The first ordinary term occurs at index one. -/
  obj : ℕ → Generators
  /-- Differential on the generators and hence on all operations. -/
  delta : ∀ i, (obj (i + 1)).Map (obj i)
  bottom : delta 0 = 0
  consecutive : ∀ i, (delta i).comp (delta (i + 1)) = 0

namespace FreeComplex

variable (C : FreeComplex)

/-- Apply the loop operation once. -/
def loop : FreeComplex where
  obj i := (C.obj i).loop
  delta i := (C.delta i).loop
  bottom := by rw [C.bottom, Map.loop_zero]
  consecutive i := by rw [← Map.loop_comp, C.consecutive, Map.loop_zero]

/-- Loop a complex l times. -/
def iter : ℕ → FreeComplex
  | 0 => C
  | l + 1 => (iter l).loop

theorem iter_zero : C.iter 0 = C := rfl

theorem iter_succ (l : ℕ) : C.iter (l + 1) = (C.iter l).loop := rfl

/-- Vanishing homology above a bound which may depend on the position. -/
def EventuallyExact : Prop := ∀ i, Bounded (C.delta (i + 1)) (C.delta i)

/-- Exactness at a single position in all internal degrees. -/
def ExactAt (i : ℕ) : Prop := ∀ n, Fills (C.delta (i + 1)) (C.delta i) n

theorem eventually_loop (h : C.EventuallyExact) : C.loop.EventuallyExact := by
  intro i
  cases i with
  | zero => exact (h 0).loop_bottom C.bottom
  | succ i => exact (h (i + 1)).loop (h i) (C.consecutive i)

theorem eventually_iter (h : C.EventuallyExact) (l : ℕ) : (C.iter l).EventuallyExact := by
  induction l with
  | zero => exact h
  | succ l ih => exact (C.iter l).eventually_loop ih

theorem exact_loop {i : ℕ} (h : C.ExactAt (i + 1)) (h' : C.ExactAt i) :
    C.loop.ExactAt (i + 1) := by
  intro n
  exact (h _).loop (C.consecutive i) (fun _ _ ↦ h' _)

theorem exact_iter (h : ∀ i, 0 < i → C.ExactAt i) (l i : ℕ) (hi : l < i) :
    (C.iter l).ExactAt i := by
  induction l generalizing i with
  | zero => exact h _ hi
  | succ l ih =>
    cases i with
    | zero => omega
    | succ i => exact (C.iter l).exact_loop (ih _ (by omega)) (ih _ (by omega))

theorem functional_lift (h : C.EventuallyExact) (l i : ℕ)
    {f : ((C.iter l).obj (i + 1)).Functional}
    (hf : Kills f ((C.iter l).delta (i + 1))) :
    ∃ g : ((C.iter l).obj i).Functional, ∀ p x,
      g.form p (((C.iter l).delta i).atDegree p x) = f.form p x :=
  Functional.lift (C.eventually_iter h l i) hf

theorem start_iter {m i : ℕ} (h : (C.obj i).Starts m) (l : ℕ) :
    ((C.iter l).obj i).Starts (m - l) := by
  induction l with
  | zero => exact h
  | succ l ih =>
    intro j
    change m - (l + 1) ≤ ((C.iter l).obj i).loop.deg j
    have he := loop_deg (P := (C.iter l).obj i) j
    have := ih j.val
    omega

end FreeComplex

end TopologyByExample.CellLike
