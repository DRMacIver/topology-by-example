/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.DiscreteSum
public import TopologyByExample.Theorems.ConnectedCuts.BooleanCube

/-!
# The discrete moment vectors

A bounded-degree moment vector at one stage has only finitely many
potentially nonzero entries. Over all stages the resulting table has
finite support precisely for eventual simultaneous vanishing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

open Filter Topology

/-- Monomials of degree at most k. -/
abbrev Test (k : ℕ) := {s : Finset ℕ // s.card ≤ k}

/-- One discrete moment vector. -/
abbrev StageData (k : ℕ) := DiscreteSum (Test k)

/-- An eventually zero sequence of discrete, finitely supported moment
vectors, indexed by stage and monomial together. -/
abbrev Track (k : ℕ) := DiscreteSum (ℕ × Test k)

theorem possible_finite (k n : ℕ) :
    {s : Test k | s.val ⊆ Finset.range n}.Finite := by
  refine ((Finset.range n).powerset.finite_toSet.preimage
    (f := (Subtype.val : Test k → Finset ℕ)) Subtype.val_injective.injOn).subset ?_
  exact fun _ h ↦ Finset.mem_powerset.mpr h

theorem stage_finite (k n : ℕ) (f : Full) :
    (support (fun s : Test k ↦ atStage n s.val f)).Finite :=
  (possible_finite k n).subset fun _ h ↦
    Classical.byContradiction fun hn ↦ h (stage_outside hn f)

/-- The entire vector of bounded-degree moments at one stage. -/
def stageData (k n : ℕ) : Full →+ StageData k where
  toFun f := DiscreteSum.pack _ (stage_finite k n f)
  map_zero' := DiscreteSum.ext fun i ↦ (map_zero (atStage n i.val)).trans
    (map_zero (DiscreteSum.atIndex i)).symm
  map_add' := fun f g ↦ DiscreteSum.ext fun i ↦ map_add (atStage n i.val) f g

theorem stageData_apply (k n : ℕ) (f : Full) (s : Test k) :
    DiscreteSum.atIndex s (stageData k n f) = atStage n s.val f := rfl

theorem continuous_stageData (k n : ℕ) : Continuous (stageData k n) := by
  apply continuous_iff_continuousAt.mpr
  intro f
  apply Filter.EventuallyEq.continuousAt (y := stageData k n f)
  have h : ∀ᶠ g : Full in 𝓝 f, ∀ x ∈ (initial n).property.toFinset, g x = f x :=
    (eventually_all_finset _).mpr fun x _ ↦
      (show ContinuousAt (fun g : Full ↦ g x) f from (continuous_apply x).continuousAt)
        |>.eventually_mem ((isOpen_discrete ({f x} : Set Scalar)).mem_nhds rfl)
  exact h.mono fun _ hg ↦ DiscreteSum.ext fun s ↦ Finset.sum_congr rfl
    fun x hx ↦ congrArg (· * mono s.val x) (hg x hx)

/-- The flattened sequence of bounded-degree moment vectors. -/
def table (k : ℕ) (f : Full) (z : ℕ × Test k) : Scalar := atStage z.1 z.2.val f

theorem table_finite_iff (k : ℕ) (f : Full) :
    (support (table k f)).Finite ↔ ∃ N, ∀ n ≥ N, Vanish f k n := by
  constructor
  · intro h
    obtain ⟨N, hN⟩ := (h.image Prod.fst).bddAbove
    refine ⟨N + 1, fun n hn s hs ↦ ?_⟩
    by_contra he
    exact (show N < n from hn).not_ge (hN (mem_image_of_mem _ (show (n, (⟨s, hs⟩ : Test k)) ∈
      support (table k f) from he)))
  · rintro ⟨N, hN⟩
    refine ((Set.finite_Iio N).prod (possible_finite k N)).subset ?_
    rintro ⟨n, s⟩ h
    have hn : n < N := lt_of_not_ge fun he ↦ h (hN n he s.val s.property)
    have hs : s.val ⊆ Finset.range n :=
      Classical.byContradiction fun he ↦ h (stage_outside he f)
    exact ⟨hn, hs.trans (Finset.range_mono hn.le)⟩

end Moment

end TopologyByExample.ConnectedCuts.Boolean
