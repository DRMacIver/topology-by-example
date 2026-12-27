/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionMatch
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Increasing bi-Lipschitz matches on the line

The residual extends by the real-valued Lipschitz extension theorem.
Adding the midpoint slope back gives a homeomorphism with both
Lipschitz constants at most two.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open scoped NNReal

variable {D E : Set ℝ}

/-- Every compatible relation between countable dense subsets yields
a real-valued extension with secant slopes between one half and two. -/
theorem slope_extension (hc : D.Countable) (hd : Dense D)
    (hc' : E.Countable) (he : Dense E) :
    ∃ f : ℝ → ℝ, f '' D = E ∧
      ∀ x y, x ≤ y → (y - x) / 2 ≤ f y - f x ∧ f y - f x ≤ 2 * (y - x) := by
  classical
  obtain ⟨R, hr, hs, ht⟩ := relation hc hd hc' he
  choose! g hg hm using hs
  let p (x : ℝ) := g x - 5 / 4 * x
  have hp : LipschitzOnWith (3 / 4) p D := by
    rw [lipschitzOnWith_iff_dist_le_mul]
    intro x hx y hy
    rw [Real.dist_eq, Real.dist_eq]
    norm_num
    rcases hr _ (hm x hx) _ (hm y hy) with h | h
    · have hxy : x = y := congrArg Prod.fst h
      rw [hxy]
      simp
    · exact h.le
  obtain ⟨r, hl, heq⟩ := hp.extend_real
  let f (x : ℝ) := r x + 5 / 4 * x
  have hf {x} (hx : x ∈ D) : f x = g x := by
    unfold f
    rw [← heq hx]
    exact sub_add_cancel _ _
  refine ⟨f, Subset.antisymm ?_ ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    rw [hf hx]
    exact hg x hx
  · intro y hy
    obtain ⟨x, hx, hxy⟩ := ht y hy
    exact ⟨x, hx, (hf hx).trans (congrArg Prod.snd ((hr _ (hm x hx) _ hxy).left rfl))⟩
  · intro x y hxy
    have h := hl.dist_le_mul y x
    rw [Real.dist_eq, Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hxy)] at h
    norm_num at h
    unfold f
    constructor <;> linarith [abs_le.mp h]

/-- The two Lipschitz estimates imply continuity on the entire real line. -/
private theorem estimates {f : ℝ → ℝ}
    (hf : ∀ x y, x ≤ y → (y - x) / 2 ≤ f y - f x ∧ f y - f x ≤ 2 * (y - x)) :
    StrictMono f ∧ LipschitzWith 2 f ∧
      ∀ x y : ℝ, dist x y ≤ 2 * dist (f x) (f y) := by
  have hm : StrictMono f := by
    intro x y hxy
    linarith [(hf x y hxy.le).1]
  have est (x y : ℝ) (h : x ≤ y) :
      dist x y ≤ 2 * dist (f x) (f y) ∧ dist (f x) (f y) ≤ 2 * dist x y := by
    rw [Real.dist_eq, Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr h),
      abs_of_nonpos (sub_nonpos.mpr (hm.monotone h))]
    constructor <;> linarith [hf x y h]
  have ha (x y : ℝ) :
      dist x y ≤ 2 * dist (f x) (f y) ∧ dist (f x) (f y) ≤ 2 * dist x y := by
    rcases le_total x y with h | h
    · exact est x y h
    rw [dist_comm x y, dist_comm (f x) (f y)]
    exact est y x h
  exact ⟨hm, lipschitzWith_iff_dist_le_mul.mpr
    (fun x y ↦ by norm_num; exact (ha x y).2), fun x y ↦ (ha x y).1⟩

/-- Any two countable dense subsets of the line can be matched by an
increasing homeomorphism with both Lipschitz constants at most two. -/
theorem bilipschitz (hc : D.Countable) (hd : Dense D)
    (hc' : E.Countable) (he : Dense E) :
    ∃ h : ℝ ≃ₜ ℝ, StrictMono h ∧ LipschitzWith 2 h ∧
      LipschitzWith 2 h.symm ∧ h '' D = E := by
  obtain ⟨f, heq, hf⟩ := slope_extension hc hd hc' he
  obtain ⟨hm, hl, hi⟩ := estimates hf
  have hs : Surjective f := by
    intro z
    obtain ⟨u, hu, hu'⟩ := he.inter_open_nonempty (Iio z) isOpen_Iio nonempty_Iio
    obtain ⟨v, hv, hv'⟩ := he.inter_open_nonempty (Ioi z) isOpen_Ioi nonempty_Ioi
    rw [← heq] at hu' hv'
    obtain ⟨x, -, rfl⟩ := hu'
    obtain ⟨y, -, rfl⟩ := hv'
    exact intermediate_value_univ x y hl.continuous ⟨le_of_lt hu, le_of_lt hv⟩
  let e := Equiv.ofBijective f ⟨hm.injective, hs⟩
  have hinv : LipschitzWith 2 e.symm := by
    rw [lipschitzWith_iff_dist_le_mul]
    intro x y
    have h : dist (e.symm x) (e.symm y) ≤
        2 * dist (e (e.symm x)) (e (e.symm y)) := hi _ _
    simpa using h
  exact ⟨⟨e, hl.continuous, hinv.continuous⟩, hm, hl, hinv, heq⟩

end TopologyByExample.LeftDeletion
