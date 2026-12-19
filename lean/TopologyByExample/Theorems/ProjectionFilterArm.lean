/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanRigid
public import TopologyByExample.Spaces.OmegaOne

/-!
# Arms with a height and a radius

The radius vanishes at the root and nowhere else. The height vanishes
on a larger closed set with empty interior. The contraction may decrease
the height once the point lies within its original height of the root.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.IndependentProjection.Bands

/-- Data on an arm used in the star with bands at the centre. -/
structure Arm (X : Type) [TopologicalSpace X] where
  /-- Attachment point. -/
  o : X
  /-- Radius from the attachment point. -/
  r : X → ℝ
  /-- Height above the spine. -/
  h : X → ℝ
  /-- Radius is continuous. -/
  cr : Continuous r
  /-- Height is continuous. -/
  ch : Continuous h
  /-- Height is nonnegative. -/
  hn : ∀ x, 0 ≤ h x
  /-- Height is bounded by radius. -/
  hr : ∀ x, h x ≤ r x
  /-- Only the attachment point has radius zero. -/
  zero : ∀ x, r x = 0 ↔ x = o
  /-- A second point of the spine. -/
  tip : ∃ x, h x = 0 ∧ 0 < r x
  /-- The spine has empty interior. -/
  dense : Dense {x | 0 < h x}
  /-- A stationary contraction to the root. -/
  H : Tag.Contraction o
  /-- Contraction does not increase radius. -/
  rad : ∀ t x, r (H (t, x)) ≤ r x
  /-- Contraction does not increase height. -/
  low : ∀ t x, h (H (t, x)) ≤ h x
  /-- A change of height places the point near the root. -/
  keep : ∀ t x, h (H (t, x)) = h x ∨ r (H (t, x)) ≤ h x

end TopologyByExample.IndependentProjection.Bands
