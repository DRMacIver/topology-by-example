/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.RectFactC
public import MLC.UzD

public section

/-!
# `CoverFacts.PlaneUnif`

`planeUnif`: a plane domain that omits two points is covered by the disk. PROVED in `MLC/UzD.lean`; the two hypotheses are proved and not used.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Function Metric
open scoped Manifold ContDiff

noncomputable section
namespace MLC.Unif
open MLC.SCov MLC.RectF
open MLC.Harnack (differentiableOn_of_lift)

/-- **PlaneUniformization of plane domains.** -/
theorem planeUnif (_ : CovFact) (_ : PlaneUniformization) : CoverFacts.PlaneUnif := Uz.planeUnif

end MLC.Unif
