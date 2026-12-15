/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.GoodManifoldPairs
import TopologyByExample.Theorems.PuncturedPlane

/-!
# Strong local homogeneity from Euclidean charts

The homeomorphisms fixing the exterior of an open region act with
open orbits in that region. For a ball there is only one orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Metric

namespace TopologyByExample.LocalModels

open CWComplexes

variable {n : ℕ}

local notation "E" => (Fin n → ℝ)

private theorem small_shift {x y : E} {r : ℝ} (hr : 0 < r)
    (hy : y ∈ ball x (r / 2)) :
    ∃ h : E ≃ₜ E, h x = y ∧ ∀ z ∉ ball x r, h z = z := by
  have ha : ‖y - x‖ ≤ r / 2 := by simpa [mem_ball, dist_eq_norm] using
    (show dist y x ≤ r / 2 from (mem_ball.mp hy).le)
  let t := _root_.Homeomorph.addRight (-x)
  let g := euclideanBallShift (y - x) hr ha
  refine ⟨t.trans (g.trans t.symm), ?_, fun z hz ↦ ?_⟩
  · change t.symm (g (t x)) = y
    apply t.symm_apply_eq.mpr
    have he : t x = 0 := by simp [t]
    rw [he, euclideanBallShift_zero]
    simp [t, sub_eq_add_neg]
  · change t.symm (g (t z)) = z
    apply t.symm_apply_eq.mpr
    apply euclideanBallShift_eq_self
    simpa [t, sub_eq_add_neg, dist_eq_norm] using (not_lt.mp (mt mem_ball.mpr hz))

private theorem supported_orbit {U : Set E} (hu : IsOpen U) (hc : IsPreconnected U)
    (a : E) (ha : a ∈ U) (b : E) (hb : b ∈ U) :
    ∃ h : E ≃ₜ E, h a = b ∧ ∀ z ∉ U, h z = z := by
  let V := {x ∈ U | ∃ f : E ≃ₜ E, f a = x ∧ ∀ z ∉ U, f z = z}
  have step (x : E) (hx : x ∈ U) :
      ∃ r > 0, ∀ y ∈ ball x r, y ∈ U ∧ (x ∈ V ↔ y ∈ V) := by
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hu x hx
    refine ⟨r / 2, half_pos hr, fun y hy ↦ ?_⟩
    have hyu := hsub (ball_subset_ball (half_le_self hr.le) hy)
    obtain ⟨g, hg, hg'⟩ := small_shift hr hy
    have hfix (z : E) (hz : z ∉ U) : g z = z := hg' z (mt (@hsub z) hz)
    refine ⟨hyu, ?_, ?_⟩
    · rintro ⟨_, f, hf, hf'⟩
      exact ⟨hyu, f.trans g, by simp [hf, hg], fun z hz ↦ by simp [hf' z hz, hfix z hz]⟩
    · rintro ⟨_, f, hf, hf'⟩
      refine ⟨hx, f.trans g.symm, ?_, fun z hz ↦ ?_⟩
      · simp [hf, ← hg]
      · simp [hf' z hz, g.symm_apply_eq.mpr (hfix z hz).symm]
  have ho : IsOpen V := by
    apply Metric.isOpen_iff.mpr
    intro x hx
    obtain ⟨r, hr, h⟩ := step x hx.1
    exact ⟨r, hr, fun y hy ↦ (h y hy).2.mp hx⟩
  have hw : IsOpen (U \ V) := by
    apply Metric.isOpen_iff.mpr
    intro x hx
    obtain ⟨r, hr, h⟩ := step x hx.1
    exact ⟨r, hr, fun y hy ↦ ⟨(h y hy).1, mt (h y hy).2.mpr hx.2⟩⟩
  have hv : a ∈ V := ⟨ha, _root_.Homeomorph.refl _, rfl, fun _ _ ↦ rfl⟩
  have hs : U ⊆ V ∪ (U \ V) := by grind
  have hd : Disjoint V (U \ V) := disjoint_left.mpr fun _ hx hy ↦ hy.2 hx
  exact (hc.subset_left_of_subset_union ho hw hd hs ⟨a, ha, hv⟩ hb).2

/-- Finite-dimensional Euclidean spaces admit local homeomorphisms moving points
transitively in every open ball and fixing its complement. -/
theorem euclidean_slh (n : ℕ) : StronglyLocallyHomogeneousSpace (Fin n → ℝ) := by
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp hw x hx
  exact ⟨ball x r, isOpen_ball, mem_ball_self hr, hs,
    supported_orbit isOpen_ball (convex_ball x r).isPreconnected⟩

/-- Regular locally Euclidean spaces are strongly locally homogeneous. -/
theorem slh {X : Type*} [TopologicalSpace X] [RegularSpace X] (h : Variable false X) :
    StronglyLocallyHomogeneousSpace X := by
  apply StronglyLocallyHomogeneousSpace.of_open_cover
  intro x
  obtain ⟨m, hm⟩ := h.out x
  obtain ⟨e, he⟩ := (show At x (Fin m → ℝ) from hm)
  have := euclidean_slh m
  exact ⟨e.source, e.open_source, he,
    (Homeomorph.stronglyLocallyHomogeneousSpace_iff e.toHomeomorphSourceTarget).mpr
      (HomeoGroups.slh_open e.open_target)⟩

/-- A common chart dimension and an isolated point force all charts to have
dimension zero, even if boundary points are allowed. -/
theorem discrete_of_isolated {X : Type*} [TopologicalSpace X] (h : Fixed true X)
    [hi : HasIsolatedPoint X] : DiscreteTopology X := by
  obtain ⟨n, hn⟩ := h.out
  cases n with
  | zero =>
    rw [discreteTopology_iff_isOpen_singleton]
    intro z
    obtain ⟨e, hz⟩ := (show At z (Fin 0 → ℝ) from hn z)
    have he : e.source = {z} := by
      ext y
      exact ⟨fun hy ↦ e.injOn hy hz (Subsingleton.elim _ _),
        fun hy ↦ (show y = z from hy).symm ▸ hz⟩
    rw [← he]
    exact e.open_source
  | succ m =>
    obtain ⟨x, hx⟩ := hi
    obtain ⟨e, he⟩ := (show At x ((Fin m → ℝ) × Ici (0 : ℝ)) from hn x)
    have ho := isOpenMap_snd _ (e.isOpen_image_of_subset_source hx (singleton_subset_iff.mpr he))
    rw [image_singleton, image_singleton] at ho
    exact (not_isOpen_singleton _ ho).elim

end TopologyByExample.LocalModels
