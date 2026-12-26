/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpOrdinalBase

/-!
# Stability of finite threshold patterns

For functions that avoid the chosen thresholds by a fixed margin, comparisons
are locally constant in either argument. The margin condition itself is closed.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalCover

private theorem evaluation (x : OnePoint OmegaOne) : Continuous (fun f : Z ↦ f.val x) := by
  have hi : IsInducing (Subtype.val : Z → OnePoint OmegaOne → ℝ) := ⟨rfl⟩
  exact (continuous_apply x).comp hi.continuous

/-- A fixed margin specifies a closed subspace. -/
public theorem safe_closed (Γ : Finset ℚ) (n : ℕ) : IsClosed {f : Z | Safe Γ n f} := by
  simp only [Safe, ofPred_forall]
  exact isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_le continuous_const ((evaluation x).sub continuous_const).abs

private theorem stable {A : Type} [TopologicalSpace A] {x : A} {u : A → ℝ}
    (hu : Continuous u) {r : ℝ} {n : ℕ} (h : 1 / (n + 1 : ℝ) ≤ |u x - r|) :
    ∀ᶠ y in 𝓝 x, decide (r < u y) = decide (r < u x) := by
  have hn : u x ≠ r := sub_ne_zero.mp (abs_pos.mp (Nat.one_div_pos_of_nat.trans_le h))
  rcases hn.lt_or_gt with hl | hr
  · filter_upwards [(hu.tendsto x).eventually_lt_const hl] with y hy
    exact decide_eq_decide.mpr (iff_of_false hy.not_gt hl.not_gt)
  · filter_upwards [(hu.tendsto x).eventually_const_lt hr] with y hy
    exact decide_eq_decide.mpr (iff_of_true hy hr)

/-- The pattern varies continuously with the ordinal. -/
public theorem safe_continuous {Γ : Finset ℚ} {n : ℕ} {f : Z} (h : Safe Γ n f) :
    Continuous (code Γ f) := by
  refine continuous_pi fun r ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_
  refine tendsto_const_nhds.congr' ?_
  exact (stable (x := x) (f.property.comp e.continuous) (h (e x) r.val r.property)).mono
    fun _ h ↦ h.symm

/-- At fixed coordinates, a small pointwise perturbation keeps the pattern. -/
public theorem safe_eventually {Γ : Finset ℚ} {n : ℕ} {f : Z} (h : Safe Γ n f)
    (x : K) : ∀ᶠ g in 𝓝 f, code Γ g x = code Γ f x := by
  simp only [funext_iff]
  exact eventually_all.mpr fun r ↦ stable (x := f) (evaluation (e x))
    (h (e x) r.val r.property)

end TopologyByExample.OpenProblems.Resolved.CpOrdinalCover
