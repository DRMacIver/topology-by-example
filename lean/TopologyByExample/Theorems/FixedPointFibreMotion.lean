/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Realising bounded monotone fibre maps by isotopies

Blending a nondecreasing scalar map with a small positive proportion
of the identity gives a strictly increasing map. The displacement
bound guarantees surjectivity on the line and joint continuity of
the inverses in the resulting family of homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {Z : Type} [MetricSpace Z] {g : ℝ × Z → ℝ} {a : ℝ}

private theorem fibre_bijection {u : ℝ × Z → ℝ} (hu : Continuous u)
    (hm : ∀ z, StrictMono (fun r ↦ u (r, z))) (ha : 0 < a)
    (hd : ∀ p, dist (u p) p.1 ≤ a) :
    Function.Bijective (fun p : ℝ × Z ↦ (u p, p.2)) := by
  constructor
  · rintro ⟨x, z⟩ ⟨y, w⟩ h
    obtain rfl : z = w := congrArg Prod.snd h
    exact Prod.ext ((hm z).injective (congrArg Prod.fst h)) rfl
  rintro ⟨y, z⟩
  let f r := u (r, z)
  have hf : Continuous f := hu.comp (continuous_id.prodMk continuous_const)
  have hb (r) : -a ≤ f r - r ∧ f r - r ≤ a := by
    simpa only [Real.dist_eq, abs_le, f] using hd (r, z)
  have hy : y ∈ Icc (f (y - a)) (f (y + a)) := by
    constructor
    · linarith only [(hb (y - a)).2]
    · linarith only [(hb (y + a)).1]
  obtain ⟨x, -, hx⟩ := intermediate_value_Icc (by linarith : y - a ≤ y + a) hf.continuousOn hy
  exact ⟨(x, z), Prod.ext hx rfl⟩

/-- Approximate a bounded nondecreasing change in the first coordinate
by an isotopy with the same displacement bound and fixed points. -/
theorem fibre_motion [ProperSpace Z] [Nonempty Z] (hg : Continuous g)
    (hmono : ∀ z, Monotone (fun r ↦ g (r, z))) (ha : 0 < a)
    (hd : ∀ p, dist (g p) p.1 ≤ a) {δ : ℝ} (hδ : 0 < δ) :
    ∃ H : Isotopy (ℝ × Z), (∀ t p, (H.map t p).2 = p.2) ∧
      (∀ t p, dist (H.map t p) p ≤ a) ∧
      (∀ t p, g p = p.1 → H.map t p = p) ∧
      ∀ p, dist (H.map 1 p).1 (g p) < δ := by
  obtain ⟨τ, hτ, h⟩ := exists_between (lt_min zero_lt_one (div_pos hδ ha))
  obtain ⟨hτ', hτδ⟩ := lt_min_iff.mp h
  let s (t : I) := (t : ℝ) * (1 - τ)
  have hs (t) : 0 ≤ s t := mul_nonneg t.property.1 (sub_nonneg.mpr hτ'.le)
  have ht (t) : s t < 1 :=
    lt_of_le_of_lt (mul_le_of_le_one_left (sub_nonneg.mpr hτ'.le) t.property.2)
      (sub_lt_self _ hτ)
  let u (t : I) (p : ℝ × Z) := (1 - s t) * p.1 + s t * g p
  have hu (t) : Continuous (u t) := by unfold u; fun_prop
  have hm (t z) : StrictMono (fun r ↦ u t (r, z)) := by
    intro x y hxy
    exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left hxy (sub_pos.mpr (ht t)))
      (mul_le_mul_of_nonneg_left (hmono z hxy.le) (hs t))
  have hv (t p) : dist (u t p) p.1 ≤ a := by
    rw [Real.dist_eq, show u t p - p.1 = s t * (g p - p.1) by unfold u; ring,
      abs_mul, abs_of_nonneg (hs t), ← Real.dist_eq]
    exact (mul_le_of_le_one_left dist_nonneg (ht t).le).trans (hd p)
  let f t p := (u t p, p.2)
  have hf : Continuous fun p : I × (ℝ × Z) ↦ f p.1 p.2 := by unfold f u s; fun_prop
  have h₀ (p) : f 0 p = p := by simp [f, u, s]
  have hb (t) : Function.Bijective (f t) := fibre_bijection (hu t) (hm t) ha (hv t)
  have hk (t p) : dist (f t p) p ≤ a := by
    rw [Prod.dist_eq]
    exact max_le (hv t p) ((dist_self p.2).trans_le ha.le)
  obtain ⟨H, hH⟩ := Isotopy.exists_of_bounded f hf h₀ hb hk
  refine ⟨H, fun t p ↦ by rw [hH], fun t p ↦ by rw [hH]; exact hk t p,
    fun t p hp ↦ ?_, fun p ↦ ?_⟩
  · rw [hH]
    exact Prod.ext (by change u t p = p.1; unfold u; rw [hp]; ring) rfl
  rw [hH]
  change dist (u 1 p) (g p) < δ
  rw [Real.dist_eq, show u 1 p - g p = τ * (p.1 - g p) by simp [u, s]; ring,
    abs_mul, abs_of_pos hτ, ← Real.dist_eq, dist_comm]
  exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left (hd p) hτ.le) ((lt_div_iff₀ ha).mp hτδ)

end TopologyByExample.FixedPointIndex
