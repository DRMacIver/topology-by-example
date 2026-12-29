/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGrid
public import TopologyByExample.Theorems.FixedPointFaceApprox
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Translating a grid off prescribed coordinate levels

Choose one small common shift of all coordinate axes, avoiding finitely
many forbidden coordinate values. The open cubes still cover the compact
set except at a finite list of new wall levels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
/-- Coordinates in a three-dimensional chart. -/
abbrev Space := Fin 3 → ℝ

variable {K O : Set Space} {B : Set ℝ} {δ : ℝ}

private theorem shifted_levels {A : Set ℝ} (ha : A.Finite) (hb : B.Finite) (hd : 0 < δ) :
    ∃ t ∈ Ioo (0 : ℝ) δ, Disjoint ((· + t) '' A) B := by
  have h := (hb.prod ha).image (fun p ↦ p.1 - p.2)
  obtain ⟨t, ht, hn⟩ := not_subset_iff_exists_mem_notMem.mp
    (fun hsub ↦ Ioo_infinite hd (h.subset hsub))
  refine ⟨t, ht, disjoint_left.mpr ?_⟩
  rintro _ ⟨x, hx, rfl⟩ hy
  exact hn ⟨(x + t, x), ⟨hy, hx⟩, add_sub_cancel_left _ _⟩

private theorem levels (s : Finset Space) (r : ℝ) :
    ∃ A : Set ℝ, A.Finite ∧ ∀ p ∈ s, ∀ x ∈ sphere p r, ∃ i, x i ∈ A := by
  choose u h using fun p : Space ↦ onFaces_sphere p r
  refine ⟨_, s.finite_toSet.biUnion (fun p _ ↦ (u p).finite_toSet.image Prod.snd), ?_⟩
  intro p hp x hx
  obtain ⟨q, hq, he⟩ := h p x hx
  exact ⟨q.1, mem_iUnion₂.mpr ⟨p, hp, q, hq, he.symm⟩⟩

/-- An open union of disjoint small boxes in the given neighbourhood,
missing the compact set only at some fresh coordinate levels. -/
theorem fresh_grid (hk : IsCompact K) (ho : IsOpen O) (hu : K ⊆ O)
    (hb : B.Finite) (hd : 0 < δ) :
    ∃ (A : Set ℝ) (s : Finset Space) (r : ℝ), A.Finite ∧ Disjoint A B ∧
      0 < r ∧ r < δ ∧ (∀ p ∈ s, ball p r ⊆ O) ∧
      (s : Set Space).PairwiseDisjoint (fun p ↦ ball p r) ∧
      ∀ x ∈ K, x ∉ ⋃ p ∈ s, ball p r → ∃ i, x i ∈ A := by
  classical
  obtain ⟨r, hr, hr', s, hs, hs', hp⟩ := finite_grid hk ho hu hd
  let W := ⋃ p ∈ s, closedBall p r
  have hw : IsCompact W := s.finite_toSet.isCompact_biUnion fun p _ ↦ isCompact_closedBall _ _
  obtain ⟨a, ha, ha'⟩ := hk.exists_cthickening_subset_open isOpen_interior hs
  obtain ⟨b, h₁, h₂⟩ := hw.exists_cthickening_subset_open ho (iUnion₂_subset hs')
  obtain ⟨A, hA, h⟩ := levels s r
  obtain ⟨t, ht, ht'⟩ := shifted_levels hA hb (lt_min ha h₁)
  let v : Space := fun _ ↦ t
  have nv : ‖v‖ = t := by
    rw [show v = (fun _ : Fin 3 ↦ t) from rfl, pi_norm_const, Real.norm_eq_abs, abs_of_pos ht.1]
  let u (x : Space) := x + v
  have hv (x p : Space) : dist (x - v) p = dist x (u p) := by
    rw [dist_eq_norm, dist_eq_norm, sub_right_comm, sub_sub]
  refine ⟨_, s.image u, r, hA.image _, ht', hr, hr', ?_, ?_, ?_⟩
  · intro p hq x hx
    obtain ⟨p, hps, rfl⟩ := Finset.mem_image.mp hq
    have hxp : x - v ∈ closedBall p r := ball_subset_closedBall
      (by rw [mem_ball, hv]; exact hx)
    apply h₂
    refine mem_cthickening_of_dist_le _ (x - v) _ _ (mem_iUnion₂.mpr ⟨p, hps, hxp⟩) ?_
    rw [dist_eq_norm, sub_sub_cancel, nv]
    exact (lt_min_iff.mp ht.2).2.le
  · intro p hq q hq' hne
    obtain ⟨p, hps, rfl⟩ := Finset.mem_image.mp hq
    obtain ⟨q, hqs, rfl⟩ := Finset.mem_image.mp hq'
    refine disjoint_left.mpr fun x hx hy ↦ disjoint_left.mp (hp hps hqs
      (fun he ↦ hne (congrArg u he))) (show x - v ∈ ball p r from ?_) ?_
    · rw [mem_ball, hv]
      exact hx
    rw [mem_ball, hv]
    exact hy
  intro x hx hn
  have hw' : x - v ∈ W := interior_subset (ha' (mem_cthickening_of_dist_le _ x _ _ hx (by
    rw [dist_eq_norm, sub_right_comm, sub_self, zero_sub, norm_neg, nv]
    exact (lt_min_iff.mp ht.2).1.le)))
  obtain ⟨p, hq, hxp⟩ := mem_iUnion₂.mp hw'
  have he : x - v ∈ sphere p r := mem_sphere.mpr ((mem_closedBall.mp hxp).eq_or_lt.resolve_right
    fun hlt ↦ hn (mem_iUnion₂.mpr ⟨u p, Finset.mem_image_of_mem _ hq,
      by rw [hv] at hlt; exact hlt⟩))
  obtain ⟨i, hi⟩ := h p hq _ he
  exact ⟨i, (x - v) i, hi, sub_add_cancel (x i) t⟩

end TopologyByExample.FixedPointIndex.PlaneReturns
