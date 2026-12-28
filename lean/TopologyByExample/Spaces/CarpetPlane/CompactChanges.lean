/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Generated
public import Mathlib.Topology.MetricSpace.ProperSpace
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Compactly supported changes of coordinates

A continuous bijection of the plane fixing everything outside a ball is a homeomorphism.
For continuous vertical changes supported in a ball, strict increase on each fibre
suffices for bijectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

open Metric

theorem dist_eq_max (x y : P) :
    dist x y = max |x.1 - y.1| |x.2 - y.2| := by
  change max (dist x.1 y.1) (dist x.2 y.2) = _
  rw [Real.dist_eq, Real.dist_eq]

theorem fst_bound (x y : P) : |x.1 - y.1| ≤ dist x y := by
  rw [dist_eq_max]
  exact le_max_left _ _

theorem snd_bound (x y : P) : |x.2 - y.2| ≤ dist x y := by
  rw [dist_eq_max]
  exact le_max_right _ _

theorem dist_vertical (a x y : ℝ) : dist ((a, x) : P) (a, y) = |x - y| := by
  simp [Real.dist_eq]

theorem dist_horizontal (a x y : ℝ) : dist ((x, a) : P) (y, a) = |x - y| := by
  simp [Real.dist_eq]

variable {c : P} {r : ℝ}

/-- A continuous map which is the identity outside a ball takes closed sets to
closed sets. -/
theorem closed_of_supported {f : P → P} (hf : Continuous f)
    (hs : ∀ z, z ∉ ball c r → f z = z) : IsClosedMap f := by
  intro A hA
  have he : f '' A = f '' (closedBall c r ∩ A) ∪ (A \ ball c r) := by
    ext z
    constructor
    · rintro ⟨x, hx, rfl⟩
      by_cases h : x ∈ ball c r
      · exact Or.inl ⟨x, ⟨ball_subset_closedBall h, hx⟩, rfl⟩
      · rw [hs x h]
        exact Or.inr ⟨hx, h⟩
    · rintro (⟨x, ⟨_, hx⟩, rfl⟩ | ⟨hx, hz⟩)
      · exact mem_image_of_mem _ hx
      · exact ⟨z, hx, hs z hz⟩
  rw [he]
  exact (((isCompact_closedBall c r).inter_right hA).image hf).isClosed.union
    (hA.sdiff isOpen_ball)

/-- A compactly supported continuous strict change along each line gives a vertical
homeomorphism of the plane. -/
theorem vertical_of_continuous (f : P → ℝ) (hf : Continuous f)
    (hm : ∀ a, StrictMono fun y : ℝ ↦ f (a, y))
    (hs : ∀ z, z ∉ ball c r → f z = z.2) :
    ∃ g : P ≃ₜ P, Vertical g ∧ ∀ z, g z = (z.1, f z) := by
  let F (x : P) : P := (x.1, f x)
  have hc : Continuous F := continuous_fst.prodMk hf
  have hb : Bijective F := by
    constructor
    · rintro ⟨a, b⟩ ⟨d, e⟩ h
      obtain rfl : a = d := congrArg Prod.fst h
      exact Prod.ext rfl ((hm a).injective (congrArg Prod.snd h))
    · rintro ⟨a, b⟩
      have key (t : ℝ) (h : r ≤ |t - c.2|) : f (a, t) = t :=
        hs _ (not_lt.mpr (h.trans (snd_bound (a, t) c)))
      have h₁ : ∃ t, f (a, t) ≤ b := by
        refine ⟨min b (c.2 - r), ?_⟩
        rw [key]
        · exact min_le_left _ _
        · exact le_trans (by linarith [min_le_right b (c.2 - r)])
            (neg_le_abs (min b (c.2 - r) - c.2))
      have h₂ : ∃ t, b ≤ f (a, t) := by
        refine ⟨max b (c.2 + r), ?_⟩
        rw [key]
        · exact le_max_left _ _
        · exact le_trans (by linarith [le_max_right b (c.2 + r)])
            (le_abs_self (max b (c.2 + r) - c.2))
      obtain ⟨t, ht⟩ := mem_range_of_exists_le_of_exists_ge
        (show Continuous fun t ↦ f (a, t) from
          hf.comp (continuous_const.prodMk continuous_id)) h₁ h₂
      exact ⟨(a, t), Prod.ext rfl ht⟩
  have hs' : ∀ z, z ∉ ball c r → F z = z := fun _ h ↦ Prod.ext rfl (hs _ h)
  exact ⟨(Equiv.ofBijective F hb).toHomeomorphOfContinuousClosed hc
    (closed_of_supported hc hs'), ⟨fun _ ↦ rfl, hm⟩, fun _ ↦ rfl⟩

end TopologyByExample.CarpetPlane
