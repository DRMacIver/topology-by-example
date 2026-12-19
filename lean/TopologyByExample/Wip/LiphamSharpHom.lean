/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamConeCorkscrew
public import TopologyByExample.Wip.LiphamSeparationWitnesses
public import TopologyByExample.Wip.LiphamSharpWitnesses
public import TopologyByExample.Wip.LiphamAmalgamWitnesses
import Mathlib.Tactic.TypeStar

/-!
# Inhomogeneity of the sharp bouquets over the Arens square and the corkscrew

A sharp bouquet whose fibre has a point with no metrizable open neighbourhood is not homogeneous
(`LiphamSharp.not_homogeneousSpace_of_notMem`). Two fibres have such a point:

* the Arens square, at a point of the middle line, which has no regular open neighbourhood
  (`LiphamConeSums.arensSquare_exists_not_metrizableSpace`);
* the deleted rational Bernstein–Niemytzki corkscrew, at its top point, which has no completely
  regular open neighbourhood (`LiphamConeCorkscrew.corkscrew_not_metrizableSpace_of_mem`, the
  localised Jones argument).

This settles homogeneity for the six sharp bouquets over these fibres, over the complete metric
amalgam and over the countable and uniform metric bridge trees.

## Main results

* `LiphamAmalgam.AmalgamArens.not_homogeneousSpace`,
  `LiphamSharp.CountableArens.not_homogeneousSpace`,
  `LiphamSharp.UniformArens.not_homogeneousSpace`: the Arens-square bouquets are not homogeneous.
* `LiphamAmalgam.AmalgamRatCorkscrew.not_homogeneousSpace`,
  `LiphamSharp.CountableRatCorkscrew.not_homogeneousSpace`,
  `LiphamSharp.UniformRatCorkscrew.not_homogeneousSpace`: the corkscrew bouquets are not
  homogeneous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample

open LiphamConeSums LiphamConeCorkscrew

namespace LiphamAmalgam

/-- The sharp amalgam bouquet over the Arens square is not homogeneous. -/
theorem AmalgamArens.not_homogeneousSpace : ¬HomogeneousSpace AmalgamArens :=
  LiphamAmalgam.not_homogeneousSpace _ arensSquare_exists_not_metrizableSpace.choose_spec

/-- The sharp amalgam bouquet over the deleted rational Bernstein–Niemytzki corkscrew is not
homogeneous. -/
theorem AmalgamRatCorkscrew.not_homogeneousSpace : ¬HomogeneousSpace AmalgamRatCorkscrew :=
  LiphamAmalgam.not_homogeneousSpace _ (b := corkscrewTop) corkscrew_not_metrizableSpace_of_mem

end LiphamAmalgam

namespace LiphamSharp

/-- The sharp countable metric bridge bouquet over the Arens square is not homogeneous. -/
theorem CountableArens.not_homogeneousSpace : ¬HomogeneousSpace CountableArens :=
  LiphamSharp.not_homogeneousSpace _ arensSquare_exists_not_metrizableSpace.choose_spec

/-- The sharp uniform metric bridge bouquet over the Arens square is not homogeneous. -/
theorem UniformArens.not_homogeneousSpace : ¬HomogeneousSpace UniformArens :=
  LiphamSharp.not_homogeneousSpace _ arensSquare_exists_not_metrizableSpace.choose_spec

/-- The sharp countable metric bridge bouquet over the deleted rational Bernstein–Niemytzki
corkscrew is not homogeneous. -/
theorem CountableRatCorkscrew.not_homogeneousSpace : ¬HomogeneousSpace CountableRatCorkscrew :=
  LiphamSharp.not_homogeneousSpace _ (b := corkscrewTop) corkscrew_not_metrizableSpace_of_mem

/-- The sharp uniform metric bridge bouquet over the deleted rational Bernstein–Niemytzki
corkscrew is not homogeneous. -/
theorem UniformRatCorkscrew.not_homogeneousSpace : ¬HomogeneousSpace UniformRatCorkscrew :=
  LiphamSharp.not_homogeneousSpace _ (b := corkscrewTop) corkscrew_not_metrizableSpace_of_mem

end LiphamSharp

end TopologyByExample
