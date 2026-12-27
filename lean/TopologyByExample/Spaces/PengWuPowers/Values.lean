/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.PowerCardinals

/-!
# The square and cube of the group of threshold two

Density, network weight and weight agree with cardinality on both
sides of the change in covering properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PengWuPowers

open Set Cardinal Topology TopologicalSpace

open Cardinals

/-- Size of the hereditarily Lindelöf square. -/
theorem size_square : #(Power 2 2) = ℵ₁ := cardinality_power 2 (by decide)

/-- Size of the nonnormal cube. -/
theorem size_cube : #(Power 2 3) = ℵ₁ := cardinality_power 2 (by decide)

/-- Density of the square. -/
theorem density_square : density (Power 2 2) = ℵ₁ := density_power (by decide)

/-- Density of the cube. -/
theorem density_cube : density (Power 2 3) = ℵ₁ := density_power (by decide)

/-- Network weight of the square. -/
theorem networkWeight_square : networkWeight (Power 2 2) = ℵ₁ := networkWeight_power (by decide)

/-- Network weight of the cube. -/
theorem networkWeight_cube : networkWeight (Power 2 3) = ℵ₁ := networkWeight_power (by decide)

/-- Weight of the square. -/
theorem weight_square : weight (Power 2 2) = ℵ₁ := weight_power (by decide)

/-- Weight of the cube. -/
theorem weight_cube : weight (Power 2 3) = ℵ₁ := weight_power (by decide)

end TopologyByExample.PengWuPowers
