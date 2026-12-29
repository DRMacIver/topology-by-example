/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
public import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Isotopies acting independently on parallel lines

A continuous family of increasing real functions with a common
displacement bound acts by a homeomorphism on the product. Linear
interpolation gives an isotopy with the same bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {E : Type} [MetricSpace E] {f : ℝ × E → ℝ} {D : ℝ}

/-- Bounded displacement ensures surjectivity along each real line. -/
theorem axis_surjective (hf : Continuous f) (hd : ∀ x, |f x - x.1| ≤ D) :
    Function.Surjective (fun x ↦ (f x, x.2)) := by
  rintro ⟨s, z⟩
  have hn := (abs_nonneg _).trans (hd (s, z))
  have h₁ : f (s - D, z) - (s - D) ≤ D := (abs_le.mp (hd _)).2
  have h₂ : -D ≤ f (s + D, z) - (s + D) := (abs_le.mp (hd _)).1
  have hc : Continuous fun u ↦ f (u, z) := hf.comp (continuous_id.prodMk continuous_const)
  have hm : s ∈ Icc (f (s - D, z)) (f (s + D, z)) := ⟨by linarith, by linarith⟩
  obtain ⟨x, -, hx⟩ := intermediate_value_Icc (by linarith : s - D ≤ s + D) hc.continuousOn hm
  exact ⟨(x, z), Prod.ext hx rfl⟩

omit [MetricSpace E] in
theorem axis_injective (hs : ∀ z, StrictMono fun s ↦ f (s, z)) :
    Function.Injective (fun x ↦ (f x, x.2)) := by
  rintro ⟨s, z⟩ ⟨t, w⟩ heq
  obtain rfl : z = w := congrArg Prod.snd heq
  exact Prod.ext ((hs z).injective (congrArg Prod.fst heq)) rfl

omit [MetricSpace E] in
theorem strictMono_blend {a b : ℝ → ℝ} (ha : StrictMono a) (hb : StrictMono b) (t : I) :
    StrictMono (fun s ↦ a s + t.val * (b s - a s)) := by
  intro s u h
  have h₁ := mul_nonneg (sub_nonneg.mpr t.property.2) (sub_nonneg.mpr (ha h).le)
  rcases t.property.1.eq_or_lt with ht | ht
  · simpa only [← ht, zero_mul, add_zero] using ha h
  have h₂ := mul_pos ht (sub_pos.mpr (hb h))
  dsimp only
  linarith

/-- Isotope the identity to a prescribed increasing map on each
horizontal line. The formula fixes every point at which the given
map is the identity. -/
theorem axis_isotopy [ProperSpace E] [Nonempty E] (hf : Continuous f)
    (hs : ∀ z, StrictMono fun s ↦ f (s, z)) (hd : ∀ x, |f x - x.1| ≤ D) :
    ∃ H : Isotopy (ℝ × E), (∀ x, H.map 1 x = (f x, x.2)) ∧
      ∀ t x, f x = x.1 → H.map t x = x := by
  let g (t : I) (x : ℝ × E) := x.1 + t.val * (f x - x.1)
  have hc : Continuous fun p : I × (ℝ × E) ↦ g p.1 p.2 := by unfold g; fun_prop
  have hb (t x) : |g t x - x.1| ≤ D := by
    unfold g
    rw [add_sub_cancel_left, abs_mul, abs_of_nonneg t.property.1]
    exact (mul_le_of_le_one_left (abs_nonneg _) t.property.2).trans (hd x)
  have hi (t) : Function.Bijective fun x ↦ (g t x, x.2) :=
    ⟨axis_injective fun z ↦ strictMono_blend strictMono_id (hs z) t,
      axis_surjective (hc.comp (continuous_const.prodMk continuous_id)) (hb t)⟩
  have hdist (t x) : dist (g t x, x.2) x ≤ D := by
    rw [Prod.dist_eq, Real.dist_eq]
    exact max_le (hb t x) ((dist_self _).trans_le ((abs_nonneg _).trans (hd x)))
  obtain ⟨H, he⟩ := Isotopy.exists_of_bounded _ (hc.prodMk continuous_snd.snd)
    (fun x ↦ by simp [g]) hi hdist
  exact ⟨H, fun x ↦ by rw [he]; simp [g], fun t x h ↦ by rw [he]; simp [g, h]⟩

end TopologyByExample.FixedPointIndex
