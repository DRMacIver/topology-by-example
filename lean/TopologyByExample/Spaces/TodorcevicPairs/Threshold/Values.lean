/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Threshold.Lower

/-!
# Cardinal functions of the three-sheet example

Here the threshold occurs between the square and the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs.Threshold

/-- There are three points for each rank in the scale. -/
theorem cardinality_two : #(Space 2) = boundingNumber := cardinality 2

/-- Isolating the closed discrete diagonal requires large networks. -/
theorem networkWeight_two : Cardinals.networkWeight (Space 2) = boundingNumber := networkWeight 2

/-- The coordinate tests generate an optimal base. -/
theorem weight_two : Cardinals.weight (Space 2) = boundingNumber := weight 2

/-- The density is strictly smaller than the weight. -/
theorem density_two : Cardinals.density (Space 2) < boundingNumber := density (by decide)

end TopologyByExample.TodorcevicPairs.Threshold
