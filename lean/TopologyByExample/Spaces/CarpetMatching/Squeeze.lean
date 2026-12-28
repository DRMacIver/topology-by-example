/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Patches
import Mathlib.Tactic.Linarith

/-!
# Uniformly shrinking all remaining ambient holes

Shrink the finitely many large native squares individually and combine the
contractions in disjoint collars. Relative separation controls all smaller squares
at the same time. Uniform continuity transfers the result to ambient coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

namespace Native

variable {M : Set P} {A : Native M} {H : P ≃ₜ P} {ε δ η : ℝ}

private theorem single (hs : A.Small H ε) (hε : 0 < ε) (hδ : 0 < δ)
    {D : Square} (hD : D ∈ A.todo) :
    ∃ (d : ℝ) (g : P ≃ₜ P), 0 < d ∧ d < δ / 128 ∧ d < D.r / 16 ∧
      collar D d ⊆ A.region ∧ (∀ x ∈ collar D d, ∀ y ∈ collar D d, dist (H x) (H y) ≤ 2 * ε) ∧
      Regular g ∧ Supported (collar D d) g ∧
      (∀ x ∈ D.disk, ∀ y ∈ D.disk, dist (g x) (g y) < δ) ∧
      ∀ x y, D.r + dist x y ≤ dist x D.c → D.r + dist x y ≤ dist y D.c →
        dist (g x) (g y) < δ / 8 + 5 * dist x y := by
  obtain ⟨d, hd, hd', hr, hu, hv⟩ :=
    small_collar hs hε hD (by linarith : 0 < δ / 128)
  let b := min (D.r / 2) (δ / 8)
  have hb : 0 < b := lt_min (half_pos D.positive) (by linarith)
  have hb' : b < D.r := (min_le_left _ _).trans_lt (half_lt_self D.positive)
  obtain ⟨g, hg, hgs, hgi, hgc⟩ := contract D.c hb hb' hd
    (by linarith [D.positive]) (by linarith : 0 < δ / 8)
  refine ⟨d, g, hd, hd', hr, hu, hv, hg, hgs, ?_, hgc⟩
  have he : g '' D.disk = closedBall D.c b := by
    rw [← D.closure_hole, g.image_closure, Square.hole, hgi, closure_ball _ hb.ne']
  have h (x) (hx : x ∈ D.disk) : dist (g x) D.c ≤ b :=
    mem_closedBall.mp (he ▸ mem_image_of_mem g hx)
  intro x hx y hy
  have hb'' : b ≤ δ / 8 := min_le_right _ _
  linarith [h x hx, h y hy, dist_triangle (g x) D.c (g y), dist_comm D.c (g y)]

/-- Precompose with a supported regular homeomorphism to reduce the maximal
remaining ambient diameter to any positive target. -/
theorem squeeze (hs : A.Small H ε) (hε : 0 < ε) (hη : 0 < η) :
    ∃ k : P ≃ₜ P, Regular k ∧ Supported A.region k ∧
      (∀ x, Walk A.todo x (k x)) ∧ (∀ x, dist (H x) (H (k x)) ≤ 2 * ε) ∧
      A.Small (k.trans H) η := by
  obtain ⟨δ, hδ, hprec⟩ := Metric.uniformContinuousOn_iff.mp
    (outer.compact_disk.uniformContinuousOn_of_continuous H.continuous.continuousOn) η hη
  let S := {D ∈ A.todo | δ / 32 ≤ 2 * D.r}
  have hS : S.Finite := (finite_large (by linarith : 0 < δ / 32)).subset
    fun _ h ↦ ⟨h.1.1, h.2⟩
  let := hS.to_subtype
  choose d g hd hd' hr hu hv hg hgs hgc hgw using fun D : S ↦ single hs hε hδ D.property.1
  let U (D : S) := collar D.val (d D)
  have hdis (D E : S) (hne : D ≠ E) : Disjoint (U D) (U E) :=
    disjoint_collars D.property.1.1 E.property.1.1 (mt Subtype.ext hne)
      D.property.2 E.property.2 (hd D) (hd E) (by linarith [hd' D, hd' E])
  obtain ⟨k, hk, he, hm, hclose⟩ := simultaneous U g hdis hg hgs
  have hsup : Supported A.region k := by
    intro x hx
    rcases hm x with h | ⟨i, hi, _⟩
    · exact h
    exact (hx (hu i hi)).elim
  refine ⟨k, hk, hsup, ?_, ?_, ?_⟩
  · intro x
    rcases hm x with h | ⟨i, _, h⟩
    · rw [h]
      exact .refl _
    rw [h]
    exact support_walk i.property.1 (hr i).le (hgs i) x
  · intro x
    rcases hm x with h | ⟨i, hi, h⟩
    · rw [h, dist_self]
      linarith
    rw [h]
    exact hv i _ hi _ ((hgs i).maps hi)
  · intro D hD x hx y hy
    have inside (z) (hz : z ∈ D.disk) : k z ∈ outer.disk :=
      A.subset (A.region_subset (hsup.maps (A.free hD hz)))
    apply le_of_lt
    apply hprec _ (inside _ hx) _ (inside _ hy)
    by_cases h : D ∈ S
    · let i : S := ⟨D, h⟩
      rw [he i (disk_in_collar D (hd i) hx), he i (disk_in_collar D (hd i) hy)]
      exact hgc i _ hx _ hy
    have h₀ : 2 * D.r < δ / 32 := lt_of_not_ge fun h' ↦ h ⟨hD, h'⟩
    have h₁ := (D.diameter hx hy).trans_lt h₀
    apply hclose _ _ _ (by linarith)
    intro i
    have hn : D ≠ i.val := fun he ↦ h (he.symm ▸ i.property)
    have hle := (h₀.trans_le i.property.2).le
    have gx := radial_gap i.property.1.1 hD.1 hn hle hx hy
    have gy := radial_gap i.property.1.1 hD.1 hn hle hy hx
    rw [dist_comm y x] at gy
    linarith [hgw i x y gx gy]

end Native

end TopologyByExample.CarpetMatching
