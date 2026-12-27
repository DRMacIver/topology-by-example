/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.GehrB
public import MLC.ParamFacts

public section

/-! # The top theorem without `ParamFacts.HybHol`

Compared with `mlc₄₉`: that a hybrid equivalence is holomorphic in the interior of the filled Julia set is proved (`Gehr.hybHol`), from Gehring's theorem that the metric definition of
quasiconformality implies the analytic one (`Gehr.MQc.hasWeakFDerivOn`), and Weyl's lemma.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex MeasureTheory

namespace MLC.Gehr

/-- **A hybrid equivalence is holomorphic in the interior of the filled Julia set.** Only the continuity, the injectivity, the metric condition and the last clause of `HybVia` are used. -/
theorem hybHol : ParamFacts.HybHol := by
  rintro ψ g K y ⟨N, H, h1, h2, h3, h4, h5, -, -, -, h6⟩
  exact MQc.holomorphic' ⟨h1, h3, h4, h5⟩ isOpen_interior (interior_subset.trans h2) (ae_restrict_of_ae_restrict_of_subset interior_subset h6)

end MLC.Gehr

namespace MLC
open scoped Real
open MLC.Primitive MLC.SatFam MLC.Prim

end MLC
