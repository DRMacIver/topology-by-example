/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerBoxes
public import TopologyByExample.Spaces.SplitPowerCriterion
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Set.Countable

/-!
# A criterion for countable dense homogeneity in powers

Protect the first finitely many factors at each stage, using one
schedule on the whole countable set of projected matching points.
The argument works for both finite and countable products of a
single compact space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

namespace Tests

variable {X J : Type} [TopologicalSpace X] (T : Tests X J)

/-- Coordinate tests separating all the points of a power. -/
def power (I : Type) : Tests (I → X) (I × J) where
  read x k := T.read (x k.1) k.2
  continuous := continuous_pi fun k ↦ (T.at_bit k.2).comp (continuous_apply _)
  injective := by
    intro x y h
    exact funext fun i ↦ T.injective (funext fun j ↦ congrFun h (i, j))

/-- A countable set may be enlarged to a set with local and global
moves, on which each initial segment of tests is jointly locally constant. -/
def Schedulable : Prop :=
  ∀ S : Set X, S.Countable → ∃ (H : Set X) (time : J → ℕ), S ⊆ H ∧ Rich H ∧
    ∀ x ∈ H, ∀ n : ℕ, ∀ᶠ y in 𝓝 x, ∀ j, time j ≤ n → T.read y j = T.read x j

variable {T} {I : Type} [Countable I]

theorem Schedulable.control (h : T.Schedulable)
    {A : Set (I → X)} (ha : A.Countable) :
    ∃ c : Control (T.power I), A ⊆ c.H := by
  obtain ⟨l, hl⟩ := Countable.exists_injective_nat I
  let S := ⋃ i, (fun x : I → X ↦ x i) '' A
  have hs : S.Countable := countable_iUnion fun _ ↦ ha.image _
  obtain ⟨H, t, hh, hr, ht⟩ := h S hs
  refine ⟨⟨fun k ↦ max (l k.1) (t k.2), allIn H I, hr.power I, ?_⟩,
    fun x hx i ↦ hh (mem_iUnion.mpr ⟨i, x, hx, rfl⟩)⟩
  intro x hx n
  have hf : (l ⁻¹' Iic n).Finite := (finite_Iic n).preimage hl.injOn
  have hu : ∀ᶠ y in 𝓝 x, ∀ i ∈ l ⁻¹' Iic n, ∀ j, t j ≤ n →
      T.read (y i) j = T.read (x i) j :=
    hf.eventually_all.mpr fun i _ ↦ ((continuous_apply i).tendsto x).eventually
      (ht _ (hx i) n)
  filter_upwards [hu] with y hy k hk
  exact hy k.1 (max_le_iff.mp hk).1 k.2 (max_le_iff.mp hk).2

/-- All countable powers, including finite powers, admit matches. -/
theorem Schedulable.cdh [CompactSpace X] [T2Space X] (h : T.Schedulable)
    (I : Type) [Countable I] : CountableDenseHomogeneousSpace (I → X) := by
  constructor
  intro D E hD hd hE he
  obtain ⟨c, hc⟩ := h.control (hD.union hE)
  exact c.match_dense (subset_union_left.trans hc) (subset_union_right.trans hc) hd he hD hE

end Tests

end TopologyByExample.SplitPower
