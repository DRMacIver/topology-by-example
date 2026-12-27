/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.InfiniteSum
public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Characters
import Mathlib.Tactic.Linarith

/-!
# Walsh polynomials in an arbitrary set of signs

Bounds on degree and on all finite sums of absolute coefficients pass to
pointwise limits. The corresponding expansions are absolutely summable
uniformly over all assignments of signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology

/-- An assignment of real coefficients to the square-free monomials. -/
abbrev Series (ι : Type*) := Finset ι → ℝ

/-- The value at a given assignment of signs. -/
def value {ι : Type*} (f : Series ι) (z : ι → Bool) := ∑' a, f a * char a z

/-- Bounds on degree and total weight, using just finite tests. -/
structure Weight {ι : Type*} (f : Series ι) (d : ℕ) (C : ℝ) : Prop where
  /-- No high degree terms. -/
  degree : ∀ a, d < a.card → f a = 0
  /-- A bound on every finite sum of absolute coefficients. -/
  cost : ∀ s : Finset (Finset ι), ∑ a ∈ s, |f a| ≤ C

variable {ι κ : Type*} {d e : ℕ} {C D : ℝ} {f g : Series ι}

namespace Weight

theorem nonneg (h : Weight f d C) : 0 ≤ C := by simpa using h.cost ∅

theorem mono (h : Weight f d C) (hd : d ≤ e) (hc : C ≤ D) : Weight f e D :=
  ⟨fun a ha ↦ h.degree a (hd.trans_lt ha), fun s ↦ (h.cost s).trans hc⟩

theorem abs_le (h : Weight f d C) (a : Finset ι) : |f a| ≤ C := by
  simpa using h.cost {a}

theorem summable (h : Weight f d C) : Summable fun a ↦ |f a| :=
  summable_of_sum_le (fun _ ↦ abs_nonneg _) h.cost

theorem total (h : Weight f d C) : ∑' a, |f a| ≤ C :=
  h.summable.tsum_le_of_sum_le h.cost

theorem support (h : Weight f d C) : (Function.support f).Countable :=
  h.summable.of_abs.countable_support

theorem eval_sum (h : Weight f d C) (z : ι → Bool) :
    Summable fun a ↦ f a * char a z := by
  apply Summable.of_abs
  simpa only [abs_mul, abs_char, mul_one] using h.summable

theorem bound (h : Weight f d C) (z : ι → Bool) : |value f z| ≤ C := by
  have hs : Summable (fun a ↦ ‖f a * char a z‖) := by
    simpa only [Real.norm_eq_abs, abs_mul, abs_char, mul_one] using h.summable
  have ht := norm_tsum_le_tsum_norm hs
  simp only [Real.norm_eq_abs, abs_mul, abs_char, mul_one] at ht
  exact ht.trans h.total

theorem sub (hf : Weight f d C) (hg : Weight g d D) :
    Weight (fun a ↦ f a - g a) d (C + D) := by
  refine ⟨fun a ha ↦ by rw [hf.degree a ha, hg.degree a ha, sub_self], fun s ↦ ?_⟩
  refine le_trans ?_ (add_le_add (hf.cost s) (hg.cost s))
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun _ _ ↦ abs_sub _ _

theorem value_sub (hf : Weight f d C) (hg : Weight g e D) (z : ι → Bool) :
    value (fun a ↦ f a - g a) z = value f z - value g z := by
  simp only [value, sub_mul, (hf.eval_sum z).tsum_sub (hg.eval_sum z)]

theorem scale (h : Weight f d C) (r : ℝ) :
    Weight (fun a ↦ r * f a) d (|r| * C) := by
  refine ⟨fun a ha ↦ by rw [h.degree a ha, mul_zero], fun s ↦ ?_⟩
  simp only [abs_mul, ← Finset.mul_sum]
  exact mul_le_mul_of_nonneg_left (h.cost s) (abs_nonneg _)

theorem lim {F : κ → Series ι} {l : Filter κ} [l.NeBot]
    (h : ∀ᶠ k in l, Weight (F k) d C) (hl : ∀ a, Tendsto (fun k ↦ F k a) l (𝓝 (f a))) :
    Weight f d C := by
  refine ⟨fun a ha ↦ tendsto_nhds_unique_of_eventuallyEq (hl a) tendsto_const_nhds
    (h.mono fun _ hu ↦ hu.degree a ha), fun s ↦ ?_⟩
  have hs : Tendsto (fun k ↦ ∑ a ∈ s, |F k a|) l (𝓝 (∑ a ∈ s, |f a|)) :=
    tendsto_finsetSum _ fun a _ ↦ (hl a).abs
  exact le_of_tendsto hs (h.mono fun _ hu ↦ hu.cost s)

end Weight

theorem value_scale (f : Series ι) (r : ℝ) (z : ι → Bool) :
    value (fun a ↦ r * f a) z = r * value f z := by
  simp only [value, mul_assoc, tsum_mul_left]

theorem value_zero (z : ι → Bool) : value (fun _ ↦ 0) z = 0 := by simp [value]

end Walsh

end TopologyByExample.Forcing.CaptureSmall
