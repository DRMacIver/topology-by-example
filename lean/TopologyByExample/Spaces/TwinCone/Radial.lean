/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Arms
public import TopologyByExample.Spaces.TwinCone.Paths
public import TopologyByExample.Spaces.TwinCone.Local
import TopologyByExample.Operators.Sum

/-!
# The radial projection off the tip

Maps from connected second-countable spaces into a cone that miss the
tip and meet the central segment have image in that segment. The two
cones together are locally connected by the quotient description.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.TwinCone

/-- Inclusion of the first cone. -/
def left (x : Arm) : Space := ⟨(x, foot), Or.inr rfl⟩

/-- Inclusion of the second cone. -/
def right (x : Arm) : Space := ⟨(foot, x), Or.inl rfl⟩

/-- The inclusion along the first axis is continuous. -/
theorem continuous_left : Continuous left :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The inclusion along the second axis is continuous. -/
theorem continuous_right : Continuous right :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- The two cones are a quotient of the disjoint sum of locally connected spaces. -/
theorem locallyConnected : LocallyConnectedSpace Space := by
  have : LocallyConnectedSpace Disk := diskLocal
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : LocallyConnectedSpace Arm := quotient_q.isCoinducing.locallyConnectedSpace
  let j := Sum.elim left right
  have hj : Continuous j := continuous_sum_dom.mpr ⟨continuous_left, continuous_right⟩
  have hs : Function.Surjective j := by
    rintro ⟨⟨x, y⟩, (h|h)⟩
    · change x = foot at h
      subst x
      exact ⟨Sum.inr y, rfl⟩
    · change y = foot at h
      subst y
      exact ⟨Sum.inl x, rfl⟩
  exact (hj.isClosedMap.isQuotientMap hj hs).isCoinducing.locallyConnectedSpace

/-- The central segment is closed. -/
theorem closed_axis : IsClosed (range axis) := (isCompact_range continuous_axis).isClosed

/-- The tip lies on the central segment. -/
theorem tip_axis : tip ∈ range axis := ⟨0, rfl⟩

/-- The base centre lies on the central segment. -/
theorem foot_axis : foot ∈ range axis := ⟨1, rfl⟩

/-- The cone has two distinct ends. -/
theorem foot_ne_tip : foot ≠ tip := fun h ↦ one_ne_zero (α := I) (congrArg radius h)

/-- Parametrisation of the central segment by the radius. -/
theorem axis_radius {y : Arm} (hy : y ∈ range axis) : axis (radius y) = y := by
  obtain ⟨s, rfl⟩ := hy
  rfl

/-- A point of the base lies on the central segment only above the origin. -/
theorem on_axis {x : Disk} : q (x, 1) ∈ range axis ↔ x = origin := by
  constructor
  · rintro ⟨t, ht⟩
    obtain h | h := (q_eq (origin, t) (x, 1)).mp ht
    · exact (congrArg Prod.fst h).symm
    exact (one_ne_zero h.2).elim
  · rintro rfl
    exact foot_axis

/-- A connected second-countable set cannot leave the central segment
without meeting the tip. -/
theorem stays_on_axis {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z]
    [PreconnectedSpace Z] {f : Z → Arm} (hf : Continuous f) (h : ∀ z, f z ≠ tip)
    {z : Z} (hz : f z ∈ range axis) (w : Z) : f w ∈ range axis := by
  choose g hg using fun u ↦ onto_q (f u)
  have unique (u) (y : Disk × I) (he : q y = f u) : y = g u := by
    obtain eq | hd := (q_eq _ _).mp (he.trans (hg u).symm)
    · exact eq
    exact (h u (radius_zero.mp (by rw [← he]; exact hd.1))).elim
  have hc : Continuous (Prod.fst ∘ g) := by
    apply continuous_iff_isClosed.mpr
    intro A ha
    have he : (Prod.fst ∘ g) ⁻¹' A = f ⁻¹' (q '' (Prod.fst ⁻¹' A)) := by
      ext u
      constructor
      · exact fun hu ↦ ⟨g u, hu, hg u⟩
      · rintro ⟨y, hy, he⟩
        rwa [unique u y he] at hy
    rw [he]
    exact (continuous_q.isClosedMap _ (ha.preimage continuous_fst)).preimage hf
  obtain ⟨s, hs⟩ := hz
  have ho : (Prod.fst ∘ g) z = origin := congrArg Prod.fst (unique z (origin, s) hs).symm
  have hw : (g w).1 = origin := diskConstant hc ho w
  refine ⟨(g w).2, ?_⟩
  change q (origin, _) = _
  rw [← hw]
  exact hg w

end TopologyByExample.TwinCone
