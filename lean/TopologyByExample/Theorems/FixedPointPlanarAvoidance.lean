/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLineTranslation
public import TopologyByExample.Theorems.FixedPointFaceApprox
import TopologyByExample.Theorems.FixedPointAffineApprox

/-!
# Approximating maps on a planar compactum away from a line

First approximate one scalar coordinate so that its zeros lie on
finitely many lines in the domain. On those lines a piecewise affine
approximation of all the other coordinates has image in finitely many
lines. A small translation then removes the remaining intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)
local notation "D" => (Fin 2 → ℝ)

/-- In dimension two a union of coordinate hyperplanes is a union of lines. -/
theorem OnFaces.planar {K : Set D} (h : OnFaces K) : OnLines K := by
  obtain ⟨S, hs⟩ := h
  have hpair : ∀ i : Fin 2, ∃ k : Fin 2, ∀ j, j ≠ i → j = k := by decide
  let a (p : Fin 2 × ℝ) : D := fun j ↦ if j = p.1 then p.2 else 0
  let b (p : Fin 2 × ℝ) : D := fun j ↦ if j = p.1 then 0 else 1
  refine ⟨_, S.finite_toSet.image (fun p ↦ (a p, b p)), fun x hx ↦ ?_⟩
  obtain ⟨p, hp, he⟩ := hs x hx
  obtain ⟨k, hk⟩ := hpair p.1
  refine ⟨(a p, b p), ⟨p, hp, rfl⟩, x k, funext fun j ↦ ?_⟩
  by_cases h : j = p.1
  · subst j
    simp [a, b, he]
  simpa [a, b, h] using congrArg x (hk j h)

private theorem affine_image {K : Set D} (h : OnLines K)
    {f : D → V} (hf : AffineAlongLines f) : OnLines (f '' K) := by
  obtain ⟨S, hs, hS⟩ := h.graph hf
  let π (p : (D × V) × (D × V)) := (p.1.2, p.2.2)
  refine ⟨_, hs.image π, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨p, hp, t, he⟩ := hS _ (mem_image_of_mem _ hx)
  exact ⟨π p, mem_image_of_mem _ hp, t, congrArg Prod.snd he⟩

/-- A map on a compact planar set can be approximated by a map
avoiding a line contained in a coordinate hyperplane. -/
theorem approximate_plane_off_line (hm : 4 ≤ m) {v : V} {i : Fin m} (hv : v i = 0)
    {K : Set D} (hk : IsCompact K) {f : D → V} (hf : Continuous f)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ q : D → V, Continuous q ∧ (∀ x ∈ K, dist (q x) (f x) < ε) ∧
      ∀ x (t : ℝ), q x ≠ t • v := by
  obtain ⟨p, hp, hp', hF⟩ := approximate_onFaces hk (continuous_pi_iff.mp hf i) hε
  obtain ⟨b, hb, hb', hb''⟩ := approximate_affine hk hf.continuousOn (half_pos hε)
  let w : V := fun j ↦ if j = i then 1 else 0
  obtain ⟨d, hd, hd'⟩ := (affine_image hF.planar hb').translate_off_plane hm v w (half_pos hε)
  let q (x : D) : V := fun j ↦ if j = i then p x else (b x + d) j
  refine ⟨q, continuous_pi fun j ↦ ?_, fun x hx ↦ ?_, fun x t h ↦ ?_⟩
  · unfold q
    split_ifs
    · exact hp
    · exact continuous_pi_iff.mp (hb.add continuous_const) j
  · have hd' : dist (b x + d) (b x) < ε / 2 := by
      rw [dist_eq_norm, add_sub_cancel_left]
      exact hd
    have h : dist (b x + d) (f x) < ε := (dist_triangle _ _ _).trans_lt
      ((add_lt_add hd' (hb'' x hx).2).trans_eq (add_halves ε))
    rw [dist_pi_lt_iff hε]
    intro j
    by_cases hj : j = i
    · subst j
      change dist (if i = i then p x else _) (f x i) < _
      rw [ite_eq_left rfl, dist_comm, Real.dist_eq]
      exact hp' x hx
    unfold q
    rw [ite_eq_right hj]
    exact (dist_le_pi_dist _ _ j).trans_lt h
  · have hi : p x = 0 := by simpa [q, hv] using congrFun h i
    have he : b x + d = t • v + (b x + d) i • w := by
      ext j
      by_cases hj : j = i
      · subst j
        simp [w, hv]
      simpa [q, w, hj] using congrFun h j
    apply hd' _ (mem_image_of_mem _ hi)
    rw [he]
    apply Submodule.add_mem <;> apply Submodule.smul_mem <;>
      apply Submodule.subset_span <;> simp

end TopologyByExample.FixedPointIndex
