/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Bump
public import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.TypeStar

/-!
# Controlled functions and nonnegative series

The strict superlevel condition passes to nonnegative convergent series
by approximation from below. It thus holds for any weighted series of
controlled bumps with one term removed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B : Set X} {𝓑 : Set (Set X)}

variable {ι : Type*} {f g : X → ℝ}

theorem controlled_const (c : ℝ) : Controlled (fun _ : X ↦ c) :=
  fun _ _ h ↦ ⟨univ, OpenSide.univ, trivial, fun _ _ ↦ h⟩

theorem Controlled.add (hf : Controlled f) (hg : Controlled g) :
    Controlled (fun x ↦ f x + g x) := by
  intro x r hr
  obtain ⟨a, ha, hb⟩ := exists_between (sub_lt_iff_lt_add.mpr hr)
  obtain ⟨U, hu, hxu, hn⟩ := hf x a hb
  obtain ⟨V, hv, hxv, hm⟩ := hg x (r - a) (sub_lt_comm.mp ha)
  refine ⟨U ∩ V, hu.inter hv, ⟨hxu, hxv⟩, fun y hy ↦ ?_⟩
  exact (sub_lt_iff_lt_add'.mp (hm y hy.2)).trans (add_lt_add_left (hn y hy.1) _)

theorem Controlled.mul (hf : Controlled f) {a : ℝ} (ha : 0 < a) :
    Controlled (fun x ↦ a * f x) := by
  intro x r hr
  obtain ⟨U, hu, hx, hn⟩ := hf x (r / a) ((div_lt_iff₀' ha).mpr hr)
  exact ⟨U, hu, hx, fun y hy ↦ (div_lt_iff₀' ha).mp (hn y hy)⟩

variable {u : ι → X → ℝ}

theorem controlled_sum (hu : ∀ i, Controlled (u i)) (F : Finset ι) :
    Controlled (fun x ↦ ∑ i ∈ F, u i x) := by
  classical
  induction F using Finset.induction_on with
  | empty => simpa using (controlled_const (X := X) 0)
  | insert i s h ih =>
    simp only [Finset.sum_insert h]
    exact (hu i).add ih

theorem controlled_tsum (hu : ∀ i, Controlled (u i)) (hp : ∀ i x, 0 ≤ u i x)
    (hs : ∀ x, Summable (fun i ↦ u i x)) : Controlled (fun x ↦ ∑' i, u i x) := by
  intro x r hr
  obtain ⟨F, hF⟩ := ((hs x).hasSum.eventually (lt_mem_nhds hr)).exists
  obtain ⟨U, hv, hx, hn⟩ := controlled_sum hu F x r hF
  exact ⟨U, hv, hx, fun y hy ↦
    (hn y hy).trans_le ((hs y).sum_le_tsum F (fun i _ ↦ hp i y))⟩

private theorem omitted [DecidableEq ι] (hu : ∀ i, Controlled (u i)) (hp : ∀ i x, 0 ≤ u i x)
    (hs : ∀ x, Summable (fun i ↦ u i x)) (j : ι) :
    Controlled (fun x ↦ ∑' i, if i = j then 0 else u i x) := by
  let v (i : ι) (x : X) := if i = j then (0 : ℝ) else u i x
  have hv (i : ι) : Controlled (v i) := by
    by_cases hi : i = j
    · simpa [v, hi] using (controlled_const (X := X) 0)
    · simpa [v, hi] using hu i
  have hvp : ∀ i x, 0 ≤ v i x := fun i x ↦ by
    unfold v
    split <;> first | exact le_rfl | exact hp _ _
  refine controlled_tsum hv hvp fun x ↦ .of_nonneg_of_le (fun i ↦ hvp i x) ?_ (hs x)
  intro i
  split <;> first | exact le_rfl | exact hp _ _

/-- Decrease a nonnegative series by its jth term. -/
theorem controlled_without (hu : ∀ i, Controlled (u i)) (hp : ∀ i x, 0 ≤ u i x)
    (hs : ∀ x, Summable (fun i ↦ u i x)) (j : ι) :
    Controlled (fun x ↦ (∑' i, u i x) - u j x) := by
  classical
  have he (x : X) : (∑' i, u i x) - u j x = ∑' i, if i = j then 0 else u i x := by
    rw [(hs x).tsum_eq_add_tsum_ite j, add_sub_cancel_left]
  simp_rw [he]
  exact omitted hu hp hs j

end TopologyByExample.HlcDimension
