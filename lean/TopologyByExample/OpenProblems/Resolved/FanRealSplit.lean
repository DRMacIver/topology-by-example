/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanContract
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Splitting a null-sequence factor off the pointwise function space of the real line

Sample a function at the reciprocals of the positive integers and subtract its value
at zero. A continuous extension of null sequences gives a splitting by subtracting
the extension of the samples. The remainder is constant on the convergent sequence
together with its limit. The extension need not be linear.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.FanRealSplit

open Carry

/-- The functions constant on the reciprocal sequence and its limit. -/
abbrev Z := {f : CpSpace ℝ // ∀ n : ℕ, f.val (1 / ((n : ℝ) + 1)) = f.val 0}

/-- Read the differences along the convergent sequence. -/
def sample (f : CpSpace ℝ) : Null :=
  ⟨fun n ↦ f.val (1 / ((n : ℝ) + 1)) - f.val 0, by
    have ht := (f.property.tendsto 0).comp
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
    simpa only [Function.comp_def, sub_self] using ht.sub (tendsto_const_nhds (x := f.val 0))⟩

theorem ev (x : ℝ) : Continuous (fun f : CpSpace ℝ ↦ f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

theorem continuous_sample : Continuous sample := by
  apply Continuous.subtype_mk
  exact continuous_pi fun n ↦ (ev (1 / ((n : ℝ) + 1))).sub (ev 0)

/-- A continuous extension vanishing at zero splits off the pointwise null sequences. -/
def split (s : Null → CpSpace ℝ) (hs : Continuous s) (h₀ : ∀ a, (s a).val 0 = 0)
    (hpt : ∀ a (n : ℕ), (s a).val (1 / ((n : ℝ) + 1)) = a.val n) :
    CpSpace ℝ ≃ₜ Z × Null := by
  let F (f : CpSpace ℝ) : Z × Null :=
    (⟨⟨fun x ↦ f.val x - (s (sample f)).val x, f.property.sub (s (sample f)).property⟩, by
      intro n
      change f.val (1 / ((n : ℝ) + 1)) - (s (sample f)).val (1 / ((n : ℝ) + 1)) =
        f.val 0 - (s (sample f)).val 0
      rw [hpt, h₀, sub_zero]
      exact sub_sub_cancel _ _⟩, sample f)
  let G (p : Z × Null) : CpSpace ℝ :=
    ⟨fun x ↦ p.1.val.val x + (s p.2).val x, p.1.val.property.add (s p.2).property⟩
  have hsample (p : Z × Null) : sample (G p) = p.2 := by
    apply Subtype.ext
    funext n
    change (p.1.val.val (1 / ((n : ℝ) + 1)) + (s p.2).val (1 / ((n : ℝ) + 1))) -
      (p.1.val.val 0 + (s p.2).val 0) = p.2.val n
    rw [p.1.property n, hpt, h₀, add_zero, add_sub_cancel_left]
  refine { toFun := F
           invFun := G
           left_inv := ?_
           right_inv := ?_
           continuous_toFun := ?_
           continuous_invFun := ?_ }
  · intro f
    apply Subtype.ext
    funext x
    exact sub_add_cancel (f.val x) ((s (sample f)).val x)
  · intro p
    refine Prod.ext ?_ (hsample p)
    refine Subtype.ext (Subtype.ext ?_)
    funext x
    change p.1.val.val x + (s p.2).val x - (s (sample (G p))).val x = p.1.val.val x
    rw [hsample, add_sub_cancel_right]
  · refine Continuous.prodMk ?_ continuous_sample
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    exact continuous_pi fun x ↦ (ev x).sub ((ev x).comp (hs.comp continuous_sample))
  · apply Continuous.subtype_mk
    have he : Continuous (fun p : Z × Null ↦ p.1.val) :=
      continuous_subtypeVal.comp continuous_fst
    exact continuous_pi fun x ↦ ((ev x).comp he).add ((ev x).comp (hs.comp continuous_snd))

end TopologyByExample.OpenProblems.Solutions.FanRealSplit
