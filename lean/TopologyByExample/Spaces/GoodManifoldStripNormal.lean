/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalRealProduct
public import TopologyByExample.Theorems.SeparatedRealSubsets
public import TopologyByExample.Spaces.GoodManifoldCarrier

/-!
# Normality of the open long strip and its lower bands

The open long strip is homeomorphic to the open long ray times the real line.
Normality follows from countable paracompactness of the open long ray. Its lower
height bands are closed subspaces and hence normal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample
namespace GoodManifold

/-- The open long strip is normal. -/
theorem normalSpace_strip : NormalSpace Strip := by
  let : NormalSpace (OpenLongRay × ℝ) := normalSpace_prod_real_of_countablyParacompactSpace
  exact ((Homeomorph.refl OpenLongRay).prodCongr
    (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one)).isClosedEmbedding.normalSpace

/-- Every closed lower height band of the open long strip is normal. -/
theorem normalSpace_strip_lower_band (c : ℝ) :
    NormalSpace {p : Strip // (p.2 : ℝ) ≤ c} := by
  let := normalSpace_strip
  have h : IsClosed {p : Strip | (p.2 : ℝ) ≤ c} :=
    isClosed_le (continuous_subtypeVal.comp continuous_snd) continuous_const
  exact h.isClosedEmbedding_subtypeVal.normalSpace

end GoodManifold

end TopologyByExample
