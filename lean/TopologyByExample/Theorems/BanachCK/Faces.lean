/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Norming
public import TopologyByExample.Theorems.BanachCK.Values
import TopologyByExample.Theorems.BanachCK.LocalAtoms
import Mathlib.Tactic.Linarith

/-!
# Evaluation faces of the unit ball of C₀

The face at a point x consists of the functions in the closed unit
ball taking value one at x. Scalar cutoffs in these faces distinguish
points and recover the topology of every locally compact Hausdorff
domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The face of the closed unit ball on which evaluation at x is one. -/
def evalFace (x : X) : Set C₀(X, ℝ) := {f | ‖f‖ ≤ 1 ∧ f x = 1}

/-- The evaluation face is contained in the unit sphere. -/
theorem norm_eq_one_of_mem_evalFace {x : X} {f : C₀(X, ℝ)} (hf : f ∈ evalFace x) :
    ‖f‖ = 1 :=
  le_antisymm hf.1 (by simpa [hf.2] using norm_apply_le f x)

/-- Evaluation faces are closed under midpoints. -/
theorem midpoint_mem_evalFace {x : X} {f g : C₀(X, ℝ)} (hf : f ∈ evalFace x)
    (hg : g ∈ evalFace x) : (1 / 2 : ℝ) • (f + g) ∈ evalFace x := by
  constructor
  · rw [norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2)]
    linarith only [norm_add_le f g, hf.1, hg.1]
  change (1 / 2 : ℝ) * (f x + g x) = 1
  rw [hf.2, hg.2]
  norm_num

variable [T2Space X] [WeaklyLocallyCompactSpace X]

/-- A face contains a nonnegative function vanishing outside any prescribed
open neighbourhood of its point. -/
theorem exists_evalFace_cutoff {U : Set X} (hu : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ f ∈ evalFace x, (∀ z ∉ U, f z = 0) ∧ ∀ z, 0 ≤ f z := by
  obtain ⟨g, h₀, h₁, hb⟩ := exists_cutoff (OnePoint.isOpenMap_coe U hu)
    (isCompact_singleton (x := (x : OnePoint X)))
    (singleton_subset_iff.mpr (mem_image_of_mem _ hx))
  have hz : g ∞ = 0 := h₀ _ (by simp)
  let f := based (𝕜 := ℝ) g
  have he (z : X) : f z = g z := by simp [f, hz]
  refine ⟨f, ⟨(norm_le zero_le_one).mpr fun z ↦ ?_, (he x).trans (h₁ _ (mem_singleton _))⟩,
    fun z hn ↦ ?_, fun z ↦ (hb z).1.trans_eq (he z).symm⟩
  · rw [he, Real.norm_eq_abs, abs_of_nonneg (hb z).1]
    exact (hb z).2
  exact (he z).trans (h₀ _ (by simpa using hn))

/-- The face is always nonempty on a locally compact Hausdorff domain. -/
theorem nonempty_evalFace (x : X) : (evalFace x).Nonempty := by
  obtain ⟨f, hf, hx⟩ := exists_norm_one_apply_one x
  exact ⟨f, hf.le, hx⟩

/-- Absolute values of scalar functions vanishing at infinity separate points. -/
theorem eq_of_forall_norm_apply_eq {x z : X}
    (h : ∀ f : C₀(X, ℝ), ‖f x‖ = ‖f z‖) : x = z := by
  by_contra hn
  obtain ⟨f, hf, h₀, -⟩ := exists_evalFace_cutoff (isOpen_compl_singleton (x := z)) hn
  have he := h f
  rw [hf.2, h₀ z (by simp), norm_zero, norm_one] at he
  exact one_ne_zero he

/-- The absolute values of scalar functions vanishing at infinity also
determine continuity of maps into the domain. -/
theorem continuous_of_forall_norm_apply {h : Y → X}
    (hh : ∀ f : C₀(X, ℝ), Continuous fun y ↦ ‖f (h y)‖) : Continuous h := by
  refine continuous_iff_continuousAt.mpr fun y ↦ tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
  obtain ⟨f, hf, hz, -⟩ := exists_evalFace_cutoff ho hy
  have hp : 0 < ‖f (h y)‖ := by rw [hf.2, norm_one]; exact zero_lt_one
  filter_upwards [(hh f).continuousAt.eventually (lt_mem_nhds hp)] with z hpos
  refine hv (by_contra fun hn ↦ ?_)
  exact (norm_pos_iff.mp hpos) (hz _ hn)

end TopologyByExample.BanachCK.C0
