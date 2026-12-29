/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Tent
public import TopologyByExample.Theorems.FixedPointCancellation.Side
public import Mathlib.Analysis.Convex.Segment
import Mathlib.Tactic.Linarith

/-!
# A thin affine strip between two fixed points

A closed segment disjoint from a finite obstacle set can be thickened
in a transverse coordinate. This gives a single affine frame in which
the whole cancellation strip misses every other fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {n : ℕ} {S : Set (D n)} {x y : D n}

/-- An automorphism taking one prescribed nonzero vector to another. -/
theorem send_vector {E : Type} [AddCommGroup E] [Module ℝ E] {u v : E}
    (hu : u ≠ 0) (hv : v ≠ 0) :
    ∃ L : E ≃ₗ[ℝ] E, L u = v := by
  let p := LinearEquiv.toSpanNonzeroSingleton ℝ E u hu
  let q := LinearEquiv.toSpanNonzeroSingleton ℝ E v hv
  obtain ⟨L, hL⟩ := Submodule.exists_linearEquiv_restrict_eq (p.symm.trans q)
  refine ⟨L, ?_⟩
  have h := hL (p 1)
  rw [LinearEquiv.trans_apply, p.symm_apply_apply] at h
  simpa [p, q] using h.symm

private theorem misses (hd : Disjoint (openSegment ℝ x y) S)
    {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) : x + s • (y - x) ∉ S \ {x, y} := by
  rintro ⟨h, h'⟩
  rcases hs.1.eq_or_lt with h₀ | h₀
  · exact h' (by simp [← h₀])
  rcases hs.2.eq_or_lt with h₁ | h₁
  · exact h' (by simp [h₁])
  exact disjoint_left.mp hd (by
    rw [openSegment_eq_image']
    exact ⟨s, ⟨h₀, h₁⟩, rfl⟩) h

private theorem tube (hf : S.Finite) (hd : Disjoint (openSegment ℝ x y) S)
    (L : D n ≃L[ℝ] D n) (hL : L ((1, 0), 0) = y - x) :
    ∃ r : ℝ, 0 < r ∧ ∀ s ∈ Icc (0 : ℝ) 1, ∀ z ∈ Icc 0 (tent s),
      x + L ((s, r * z), 0) ∉ S \ {x, y} := by
  let g (u : ℝ × ℝ) := x + L (u, 0)
  have hg : Continuous g := by unfold g; fun_prop
  have ho := (hf.sdiff (t := {x, y})).isClosed.isOpen_compl.preimage hg
  have hs : Icc (0 : ℝ) 1 ×ˢ {0} ⊆ g ⁻¹' (S \ {x, y})ᶜ := by
    rintro ⟨s, z⟩ ⟨hs, hz : z = 0⟩
    subst z
    change x + L ((s, 0), 0) ∉ _
    rw [show (((s, 0), 0) : D n) = s • (((1, 0), 0) : D n) by simp,
      map_smul, hL]
    exact misses hd hs
  obtain ⟨_, _, _, hv, hu', hv', hsub⟩ :=
    generalized_tube_lemma isCompact_Icc isCompact_singleton ho hs
  obtain ⟨r, hr, hr'⟩ := nhds_basis_closedBall.mem_iff.mp (hv.mem_nhds (hv' rfl))
  refine ⟨r, hr, fun s hs z hz ↦ @hsub (s, r * z) ⟨hu' hs, hr' ?_⟩⟩
  rw [mem_closedBall_zero_iff, Real.norm_eq_abs, abs_of_nonneg (mul_nonneg hr.le hz.1)]
  exact mul_le_of_le_one_right hr.le (hz.2.trans (tent_le_one hs.2))

/-- Choose the affine frame and scale the height to miss the other points. -/
theorem thin_frame (hf : S.Finite) (hn : x ≠ y) (hd : Disjoint (openSegment ℝ x y) S) :
    ∃ (T : D n ≃ₜ D n) (L : D n ≃ₗ[ℝ] D n),
      (∀ p q, T p - T q = L (p - q)) ∧ T 0 = x ∧ T ((1, 0), 0) = y ∧
      (∀ s : ℝ, T ((s, 0), 0) = x + s • (y - x)) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, ∀ z ∈ Icc 0 (tent s), T ((s, z), 0) ∉ S \ {x, y} := by
  obtain ⟨P, hp⟩ := send_vector (show (((1, 0), 0) : D n) ≠ 0 by
    intro h
    exact one_ne_zero (congrArg (fun p : D n ↦ p.1.1) h))
    (sub_ne_zero.mpr hn.symm)
  obtain ⟨r, hr, hs⟩ := tube hf hd P.toContinuousLinearEquiv hp
  let Q := ((LinearEquiv.refl ℝ ℝ).prodCongr (LinearEquiv.smulOfNeZero ℝ ℝ r hr.ne')).prodCongr
    (LinearEquiv.refl ℝ (Sweep.V n))
  let L := Q.trans P
  let T := L.toContinuousLinearEquiv.toHomeomorph.trans (Homeomorph.addLeft x)
  have ht (p) : T p = x + L p := rfl
  have he (s : ℝ) : T ((s, 0), 0) = x + s • (y - x) := by
    change x + P ((s, r * 0), 0) = _
    rw [mul_zero, show (((s, 0), 0) : D n) = s • (((1, 0), 0) : D n) by simp,
      map_smul, hp]
  exact ⟨T, L, fun p q ↦ by rw [ht, ht, add_sub_add_left_eq_sub, map_sub],
    by rw [ht, map_zero, add_zero], by rw [he, one_smul, add_sub_cancel], he, hs⟩

end TopologyByExample.FixedPointIndex.Cancellation
