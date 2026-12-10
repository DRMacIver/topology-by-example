/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0932.MetricCone
import Mathlib.Topology.MetricSpace.Closeds
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# Increasing diameter for continua crossing fibers

For a continuous decomposition into compact fibers, add a small capped multiple of the
Hausdorff distance between the fibers to the original metric. Diameters within a single
fiber stay fixed. In a connected union of distinct fibers, a nearby whole fiber supplies a
point whose distance from the opposite endpoint of the smaller continuum has increased.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

private theorem exists_close_point {Y : Type*} [MetricSpace Y] (P Q : NonemptyCompacts Y)
    {u : Y} (hu : u ∈ P) : ∃ v ∈ Q, dist u v ≤ dist P Q := by
  obtain ⟨v, hv, heq⟩ := Q.isCompact.exists_infDist_eq_dist Q.nonempty u
  exact ⟨v, hv, heq ▸ Metric.infDist_le_hausdorffDist_of_mem hu (edist_ne_top P Q)⟩

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y]

private theorem capped_dist_triangle (u v z : Y) {r : ℝ} (hr : 0 ≤ r) :
    min r (dist u z) ≤ min r (dist u v) + min r (dist v z) := by
  rcases le_total r (dist u v) with huv | huv
  · rw [min_eq_left huv]
    exact (min_le_left _ _).trans (le_add_of_nonneg_right (le_min hr dist_nonneg))
  rw [min_eq_right huv]
  rcases le_total r (dist v z) with hvz | hvz
  · rw [min_eq_left hvz]
    exact (min_le_left _ _).trans (le_add_of_nonneg_left dist_nonneg)
  rw [min_eq_right hvz]
  exact (min_le_right _ _).trans (dist_triangle _ _ _)

private theorem exists_diameter_gain (e : X ≃ₜ Y)
    (q : X → NonemptyCompacts X) (hq : Continuous q) (hmem : ∀ x, x ∈ q x)
    (hfib : ∀ x z, z ∈ q x → q z = q x) {r : ℝ} (hr : 0 < r)
    (B : NonemptyCompacts X) (hB : IsConnected (B : Set X))
    (hsub : ∀ b ∈ B, q b ≤ B) (hne : ∃ a ∈ B, ∃ b ∈ B, q a ≠ q b)
    {x y : X} (hx : x ∈ B) (hxy : q x = q y) :
    ∃ z ∈ B, dist (e x) (e y) <
      dist (e z) (e y) + 2 * min r (dist ((q z).map e e.continuous)
        ((q y).map e e.continuous)) := by
  let F (a : X) := (q a).map e e.continuous
  have hF : Continuous F := e.continuous.nonemptyCompacts_map.comp hq
  have hsep : ∃ b ∈ B, F x ≠ F b := by
    by_contra! h
    obtain ⟨a, ha, b, hb, hab⟩ := hne
    exact hab (NonemptyCompacts.map_injective e.continuous e.injective
      ((h a ha).symm.trans (h b hb)))
  obtain ⟨b, hb, hxb⟩ := hsep
  let ρ := min r (dist (F x) (F b))
  have hρ : 0 < ρ := lt_min hr (dist_pos.mpr hxb)
  have hρr : ρ ≤ r := min_le_left _ _
  obtain ⟨c, hc, hcρ⟩ := hB.2.intermediate_value hx hb
    ((continuous_const.dist hF).continuousOn) (show ρ ∈ Icc (dist (F x) (F x))
      (dist (F x) (F b)) from ⟨by simpa using hρ.le, min_le_right _ _⟩)
  obtain ⟨_, ⟨z, hz, rfl⟩, hclose⟩ := exists_close_point (F x) (F c)
    (show e x ∈ F x from mem_image_of_mem e (hmem x))
  have hzx : F z = F c := congrArg (NonemptyCompacts.map e e.continuous) (hfib c z hz)
  have hyx : F y = F x := congrArg (NonemptyCompacts.map e e.continuous) hxy.symm
  refine ⟨z, hsub c hc hz, ?_⟩
  change dist (e x) (e y) < dist (e z) (e y) + 2 * min r (dist (F z) (F y))
  change dist (F x) (F c) = ρ at hcρ
  rw [hzx, hyx, dist_comm (F c), hcρ, min_eq_right hρr]
  rw [hcρ] at hclose
  linarith [dist_triangle (e x) (e z) (e y)]

variable {T : Type} [MetricSpace T] [CompactSpace T]

/-- Perturb a compatible distance kernel so that every continuum lying in one fiber
has smaller diameter than a containing continuum made up of multiple whole fibers. -/
theorem improve_kernel (d : MetricKernel T) {ε : ℝ} (hε : 0 < ε)
    (q : T → NonemptyCompacts T) (hq : Continuous q) (hmem : ∀ x, x ∈ q x)
    (hfib : ∀ x z, z ∈ q x → q z = q x) :
    ∃ d' : MetricKernel T, dist d' d < ε ∧
      ∀ A B : NonemptyCompacts T, IsConnected (B : Set T) → A ≤ B →
        (∀ x ∈ A, ∀ y ∈ A, q x = q y) → (∀ y ∈ B, q y ≤ B) →
        (∃ x ∈ B, ∃ y ∈ B, q x ≠ q y) → kernelDiam d' A < kernelDiam d' B := by
  obtain ⟨Y, m, e, he⟩ := kernel_realization d
  let F (x : T) := (q x).map e e.continuous
  have hF : Continuous F := e.continuous.nonemptyCompacts_map.comp hq
  let r := ε / 4
  have hr : 0 < r := by dsimp [r]; positivity
  let k : C(T × T, ℝ) := ⟨fun p ↦ d.val p + 2 * min r (dist (F p.1) (F p.2)),
    d.val.continuous.add (continuous_const.mul
      (continuous_const.min ((hF.comp continuous_fst).dist (hF.comp continuous_snd))))⟩
  have hk : ∀ x y, k (x, y) = d.val (x, y) + 2 * min r (dist (F x) (F y)) := fun _ _ ↦ rfl
  let d' : MetricKernel T := ⟨k, by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro x
      simp [hk, d.property.1, hr.le]
    · intro x y
      rw [hk, hk, d.property.2.1 x y, dist_comm]
    · intro x y z
      simp only [hk]
      linarith [d.property.2.2.1 x y z, capped_dist_triangle (F x) (F y) (F z) hr.le]
    · intro x y
      rw [hk]
      linarith [d.property.2.2.2 x y, le_min hr.le (dist_nonneg (x := F x) (y := F y))]⟩
  refine ⟨d', ?_, ?_⟩
  · change dist k d.val < ε
    apply (ContinuousMap.dist_lt_iff hε).mpr
    rintro ⟨x, y⟩
    rw [Real.dist_eq, hk, add_sub_cancel_left, abs_of_nonneg (by positivity)]
    linarith [show min r (dist (F x) (F y)) ≤ ε / 4 from min_le_left _ _]
  · intro A B hB hAB hconst hwhole hmany
    obtain ⟨x, hx, y, hy, hxy⟩ := kernelDiam_attained d' A
    have hqxy := hconst x hx y hy
    have hFxy : F x = F y := congrArg (NonemptyCompacts.map e e.continuous) hqxy
    change k (x, y) = kernelDiam d' A at hxy
    rw [hk, hFxy, dist_self, min_eq_right hr.le, mul_zero, add_zero] at hxy
    obtain ⟨z, hz, hgain⟩ :=
      exists_diameter_gain e q hq hmem hfib hr B hB hwhole hmany (hAB hx) hqxy
    rw [he, he] at hgain
    have hgain' : d.val (x, y) < k (z, y) := hgain
    exact hxy ▸ hgain'.trans_le (le_kernelDiam d' B hz (hAB hy))

end TopologyByExample.OpenProblems.Solutions.TbeOp0932
