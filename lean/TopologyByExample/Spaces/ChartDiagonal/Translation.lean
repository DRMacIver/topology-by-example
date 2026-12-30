/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.BundleTranslation
public import TopologyByExample.Spaces.ChartDiagonal.Lindelof
public import TopologyByExample.Spaces.RudinDiagonal.Twisted

/-!
# A fixed-point-free automorphism of the twisted ray manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChartDiagonal

noncomputable section

open Cardinal

/-- Adding one to each label is a homeomorphism without fixed points. -/
theorem twisted_no_fixed (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ HomeomorphismFixedPointProperty (Space h) := by
  let _ := (seed h).space
  exact ((family h).bundle rfl).no_homeomorphism_fixed_point (t := topology h) rfl

end

end TopologyByExample.ChartDiagonal
