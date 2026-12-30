/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Realcompact
public import TopologyByExample.Spaces.ChartDiagonal.Construction

/-!
# Realcompactness of the twisted ray manifold

Over any fixed abscissa all points appear in a single lifted chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open TopologicalSpace ChartDiagonal NormalSurface

-- Both topologies are determined by the plan and its chosen translations.
set_option linter.concreteInstances false in
private theorem bundle_realcompact [t : TopologicalSpace Point] {e : Plan} (ht : t = e.space)
    (A : Atlas e) [u : TopologicalSpace (Total Point)] (hu : u = (A.bundle ht).space) :
    RealcompactSpace (Total Point) := by
  have := A.hausdorff ht hu
  have := A.perfect ht hu
  have hf := ((e.continuous_collapse ht).comp ((A.bundle ht).continuous_base hu)).fst
  refine realcompact_from_charts hf fun x ↦ ?_
  let U : Set (Total Point) := Total.base ⁻¹' (e.row (e.rank x)).domain
  have : SecondCountableTopology U := (A.embedding ht hu _).secondCountableTopology
  refine ⟨U, IsLindelof.of_coe, fun z hz ↦ ?_⟩
  change z.base.x = x at hz
  change z.base ∈ (e.row (e.rank x)).domain
  rw [(e.entry _).domain]
  exact Or.inr (congrArg e.rank hz).le

open scoped Cardinal

/-- The twisted ray manifold is realcompact. -/
theorem twisted_realcompact (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    RealcompactSpace (ChartDiagonal.Space h) :=
  @bundle_realcompact (seed h).space (seed h) rfl (family h) (ChartDiagonal.topology h) rfl

end TopologyByExample.RudinDiagonal
