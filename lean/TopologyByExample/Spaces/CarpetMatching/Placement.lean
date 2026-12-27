/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Advance
import Mathlib.Tactic.Linarith

/-!
# A common parameter square for the next pair of holes

The current ambient realisations need only have a common open parameter region.
Any specified native hole on one side has a partner on the other with overlapping
open images and elementary germs above the same parameter point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

variable {M N Z : Set P} {n : ℕ} {A : Level M n} {B : Level N n}
    {D E : Square} {F G : P → P}

/-- Coordinates for one side of the matching over an open parameter region.
Only the inverse coordinates must have a dense set of elementary germs. -/
structure Placement (A : Level M n) (Z : Set P) (F : P → P) where
  /-- Change to parameter coordinates. -/
  back : P → P
  inverse : ∀ x ∈ A.region, F (back (A.H x)) = A.H x
  regular : RegularOn (back ∘ A.H) A.region
  continuous : ContinuousOn (back ∘ A.H) A.region
  image : (back ∘ A.H) '' A.region = Z

namespace Placement

variable (L : Placement A Z F) (R : Placement B Z G)

theorem pair (hd : D ∈ A.todo) :
    ∃ E ∈ B.todo, ∃ x ∈ D.hole, ∃ y ∈ E.hole,
      SimpleAt (L.back ∘ A.H) x ∧ SimpleAt (R.back ∘ B.H) y ∧
      L.back (A.H x) = R.back (B.H y) ∧ L.back (A.H x) ∈ Z := by
  obtain ⟨U, hu, hn, hs, g, hg, he⟩ := L.regular.patch D.open_hole
    ⟨_, D.centre⟩ (D.hole_subset.trans (A.free hd))
  have hZ : g '' U ⊆ Z := by
    rw [← L.image, ← he.image_eq]
    exact image_mono (hs.trans (D.hole_subset.trans (A.free hd)))
  let V := B.region ∩ (R.back ∘ B.H) ⁻¹' (g '' U)
  have hv : IsOpen V := R.continuous.isOpen_inter_preimage B.open_region (g.isOpenMap _ hu)
  have hn' : V.Nonempty := by
    obtain ⟨z, hz⟩ := hn.image g
    obtain ⟨y, hy, he'⟩ := (show z ∈ (R.back ∘ B.H) '' B.region from
      R.image.symm ▸ hZ hz)
    exact ⟨y, hy, show (R.back ∘ B.H) y ∈ g '' U by rwa [he']⟩
  obtain ⟨E, hE, hne⟩ := B.meets hv hn' inter_subset_left
  obtain ⟨y, ⟨hy, hy', x, hx, he'⟩, hr⟩ := R.regular _ (E.open_hole.inter hv)
    hne ((inter_subset_right.trans inter_subset_left) : E.hole ∩ V ⊆ B.region)
  refine ⟨E, hE, x, hs hx, y, hy, ⟨g, hg, he.eventuallyEq_of_mem (hu.mem_nhds hx)⟩,
    hr, (he hx).trans he', ?_⟩
  exact hZ ⟨x, hx, (he hx).symm⟩

include L R

/-- Both sides advance at once, identifying the prescribed hole and its partner
with images of the same arbitrarily small square. -/
theorem match_left (ho : IsOpen Z) (hd : D ∈ A.todo) {τ : ℝ} (hτ : 0 < τ) :
    ∃ (C E : Square) (A' : Level M (n + 1)) (B' : Level N (n + 1)),
      C.disk ⊆ Z ∧ C.r < τ ∧ A.Progress A' D ∧ B.Progress B' E ∧
      A'.image = A.image \ F '' C.hole ∧ B'.image = B.image \ G '' C.hole := by
  obtain ⟨E, he, x, hx, y, hy, h₁, h₂, heq, hz⟩ := L.pair R hd
  obtain ⟨η, hη, hs⟩ := A.match_square hd hx L.inverse h₁
  obtain ⟨δ, hδ, ht⟩ := B.match_square he hy R.inverse h₂
  obtain ⟨r, hr, hv⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds hz)
  let b := min (min η δ) (min τ r) / 2
  have hp := lt_min (lt_min hη hδ) (lt_min hτ hr)
  have hb : 0 < b := half_pos hp
  obtain ⟨h₃, h₄⟩ := lt_min_iff.mp (half_lt_self hp)
  obtain ⟨A', ha, hm⟩ := hs b hb (lt_min_iff.mp h₃).1
  obtain ⟨B', hb', hn⟩ := ht b hb (lt_min_iff.mp h₃).2
  rw [← heq] at hn
  exact ⟨⟨L.back (A.H x), b, hb⟩, E, A', B', (closedBall_subset_ball (lt_min_iff.mp h₄).2).trans hv,
    (lt_min_iff.mp h₄).1, ha, hb', by rw [ha.updated, hm]; rfl, by rw [hb'.updated, hn]; rfl⟩

end Placement

end TopologyByExample.CarpetMatching
