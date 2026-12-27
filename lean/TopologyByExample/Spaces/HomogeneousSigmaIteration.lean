/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaOrder

/-!
# Fixed points from stabilization of the iterates

Starting at the least tuple, each coordinate can change at most once.
The resulting fixed-point theorem applies even to uncountable powers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} {p : X}

/-- A sequence increasing for the coordinate order is eventually constant
in each coordinate. -/
theorem stabilizes {u : ℕ → A → X} (hu : ∀ n, Extends p (u n) (u (n + 1)))
    (i : A) : ∃ a, ∀ᶠ n in atTop, u n i = a := by
  by_cases h : ∀ n, u n i = p
  · exact ⟨p, .of_forall h⟩
  obtain ⟨k, hk⟩ := not_forall.mp h
  refine ⟨u k i, eventually_atTop.mpr ⟨k, fun n hn ↦ ?_⟩⟩
  induction n, hn using Nat.le_induction with
  | base => rfl
  | succ n _ ih => exact (hu n i (ih.trans_ne hk)).trans ih

variable [TopologicalSpace X] [T1Space X]

/-- If every continuous selfmap moving p is constant then every power has
the fixed-point property. -/
theorem fixed_power (hp : ConstantIfMoved p) (A : Type*) : FixedPointProperty (A → X) := by
  constructor
  intro f hf
  let u (n : ℕ) := f^[n] (fun _ ↦ p)
  have he (n : ℕ) : u (n + 1) = f (u n) := Function.iterate_succ_apply' _ _ _
  have hu (n : ℕ) : Extends p (u n) (u (n + 1)) := by
    induction n with
    | zero => exact fun _ hn ↦ (hn rfl).elim
    | succ n ih =>
      rw [he (n + 1), he n]
      rw [he n] at ih
      exact fun i hn ↦ preserved hp ((continuous_apply i).comp hf) ih hn
  choose z hz using stabilizes hu
  have ht : Tendsto u atTop (𝓝 z) :=
    tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ((hz i).mono fun _ he ↦ he.symm)
  refine ⟨z, funext fun i ↦ ?_⟩
  have hlim : Tendsto (fun n ↦ f (u n) i) atTop (𝓝 (f z i)) :=
    (((continuous_apply i).comp hf).tendsto z).comp ht
  refine isClosed_singleton.mem_of_tendsto hlim ?_
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hz i)
  filter_upwards [eventually_ge_atTop k] with n hn
  exact (congrFun (he n).symm i).trans (hk _ (Nat.le_succ_of_le hn))

end TopologyByExample.HomogeneousSigma
