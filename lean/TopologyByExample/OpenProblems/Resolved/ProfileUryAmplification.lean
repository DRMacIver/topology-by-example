/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileUryEscape
import Mathlib.Tactic

/-!
# Amplifying displacements

First move one point without decreasing any of finitely many cross
distances. Next displace a whole finite set, and finally double the
separation repeatedly.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.UrysohnIsometries

@[expose] public noncomputable section

open RecentProgress3Part1

variable {U G : Type} [MetricSpace U] [Group G]


namespace Model

variable (M : Model U G)

/-- Truncated distance to a finite set. -/
def radius (D : Set U) (c : ℝ) (x : U) := min c (Metric.infDist x D)

theorem full_radius {D : Set U} {c : ℝ} {x : U} (hd : D.Nonempty)
    (h : ∀ y ∈ D, c ≤ dist x y) : radius D c x = c :=
  min_eq_left ((Metric.le_infDist hd).mpr fun _ hy ↦ h _ hy)

theorem anchored {D A : Set U} (hd : D.Finite) (ha : A.Finite) {c : ℝ} (hc : 0 ≤ c) :
    ∃ k, (∀ x ∈ D, M.act k x = x) ∧ ∀ x ∈ A, ∀ y ∈ A,
      dist (M.act k x) y = max (dist x y) (radius D c x + radius D c y) := by
  have hr (x y : U) : radius D c x ≤ dist x y + radius D c y := by
    unfold radius
    rw [add_min]
    refine le_min (min_le_of_left_le (le_add_of_nonneg_left dist_nonneg)) ?_
    rw [add_comm]
    exact min_le_of_right_le Metric.infDist_le_infDist_add_dist
  obtain ⟨k, hk⟩ := M.copies (hd.union ha) _ hr
  refine ⟨k, fun x hx ↦ ?_, fun x hx y hy ↦ hk x (.inr hx) y (.inr hy)⟩
  rw [← dist_eq_zero, hk x (.inl hx) x (.inl hx)]
  simp [radius, Metric.infDist_zero_of_mem hx, min_eq_right hc]


variable [t : TopologicalSpace G] [IsTopologicalGroup G]

variable (hle : TopologicalSpace.induced M.act inferInstance ≤ t)
  {c : ℝ} (hc : 0 < c) (he : ∀ x, M.Escape x c)

include hle hc he

theorem single (x : U) {A : Set U} (ha : A.Finite) {V : Set G} (hv : V ∈ 𝓝 1) :
    ∃ k ∈ V, c + c ≤ dist (M.act k x) x ∧
      ∀ a ∈ A, ∀ b ∈ A, dist a b ≤ dist (M.act k a) b := by
  obtain ⟨W, hw, _, hww⟩ := narrow hv (fun q ↦ q.1⁻¹ * q.2 * q.1) (by fun_prop) (by simp)
  obtain ⟨D, hd, hfix⟩ := M.small hle hw
  obtain ⟨g, hg, hfar⟩ := he x _ hw _ (hd.insert x)
  obtain ⟨k, hk, hh⟩ := M.anchored (hd.insert x) ((ha.insert x).image (M.act g)) hc.le
  have hk' : k ∈ W := hfix k fun y hy ↦ hk y (mem_insert_of_mem _ hy)
  refine ⟨g⁻¹ * k * g, hww g hg k hk', ?_, fun a ha b hb ↦ ?_⟩
  · have hm := mem_image_of_mem (M.act g) (mem_insert x A)
    rw [M.mul, M.mul, M.inverse_dist, hh _ hm _ hm, full_radius (insert_nonempty _ _) hfar]
    exact le_max_right _ _
  rw [M.mul, M.mul, M.inverse_dist,
    hh _ (mem_image_of_mem _ (mem_insert_of_mem _ ha)) _
      (mem_image_of_mem _ (mem_insert_of_mem _ hb)), (M.iso g).dist_eq]
  exact le_max_left _ _

theorem displace {A : Set U} (ha : A.Finite) {V : Set G} (hv : V ∈ 𝓝 1) :
    ∃ k ∈ V, (∀ x ∈ A, c ≤ dist (M.act k x) x) ∧
      ∀ a ∈ A, ∀ b ∈ A, dist a b ≤ dist (M.act k a) b := by
  suffices ∀ B : Set U, B.Finite → ∀ V ∈ 𝓝 (1 : G),
      ∃ k ∈ V, (∀ x ∈ B, c ≤ dist (M.act k x) x) ∧
        ∀ a ∈ A, ∀ b ∈ A, dist a b ≤ dist (M.act k a) b from this _ ha _ hv
  intro B hb
  induction B, hb using Set.Finite.induction_on with
  | empty =>
    intro V hv
    exact ⟨1, mem_of_mem_nhds hv, by simp, by simp [M.one]⟩
  | @insert x B _ hB ih =>
    intro V hv
    obtain ⟨W, hw, _, hww⟩ := narrow hv (fun q ↦ q.1 * q.2) (by fun_prop) (by simp)
    obtain ⟨k, hk, hk₁, hk₂⟩ := ih _ hw
    let E := insert x (B ∪ A)
    have hE : E.Finite := (hB.union ha).insert _
    obtain ⟨r, hr, hr₁, hr₂⟩ := M.single hle hc he x (hE.union (hE.image (M.act k))) hw
    have h (a b : U) (ha : a ∈ E) (hb : b ∈ E) :
        dist (M.act k a) b ≤ dist (M.act (r * k) a) b := by
      rw [M.mul]
      exact hr₂ _ (.inr (mem_image_of_mem _ ha)) b (.inl hb)
    refine ⟨r * k, hww r hr k hk, ?_, fun a ha b hb ↦
      (hk₂ a ha b hb).trans (h a b (by exact .inr (.inr ha)) (by exact .inr (.inr hb)))⟩
    rintro a (rfl | ha)
    · rcases le_total c (dist (M.act k a) a) with h' | h'
      · exact h'.trans (h a a (mem_insert _ _) (mem_insert _ _))
      rw [M.mul]
      have ht := dist_triangle (M.act r a) (M.act r (M.act k a)) a
      rw [(M.iso r).dist_eq, dist_comm a (M.act k a)] at ht
      linarith
    exact (hk₁ a ha).trans (h a a (by exact .inr (.inl ha)) (by exact .inr (.inl ha)))

end Model

end

end TopologyByExample.OpenProblems.Resolved.UrysohnIsometries
