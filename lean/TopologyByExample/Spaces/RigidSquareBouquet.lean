/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PuncturedRigidSquareSum
public import TopologyByExample.Theorems.RigidMetricBouquet

/-!
# A connected nonseparable rigid metric space

Glue one rigid square for each point on the left edge, using that point as
the centre of the corresponding copy. The complement of the centre is the
sum of the punctured rigid squares.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace unitInterval

namespace TopologyByExample.RigidSquareBouquet

open PuncturedRigidSquareSum (puncture)

/-- The copies of the rigid square meet along their distinct marked points. -/
def Space := MetricBouquet.Space puncture

local instance : MetrizableSpace RigidSquare := RigidSquare.metrizableSpace
/-- A compatible metric on the rigid square for defining the uniform distance. -/
local instance squareMetric : MetricSpace RigidSquare := metrizableSpaceMetric RigidSquare
/-- The uniformity induced by the chosen compatible metric. -/
local instance : UniformSpace RigidSquare := squareMetric.toUniformSpace

instance : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (MetricBouquet.Space puncture))

instance : Nonempty Space := ⟨MetricBouquet.centre puncture⟩

/-- The topology is inherited from the uniform metric on functions into the rigid square. -/
theorem metrizableSpace : MetrizableSpace Space :=
  inferInstanceAs (MetrizableSpace (MetricBouquet.Space puncture))

/-- The bouquet is a union of connected copies of the rigid square with a common point. -/
theorem preconnectedSpace : PreconnectedSpace Space := by
  let := RigidSquare.preconnectedSpace
  exact MetricBouquet.preconnectedSpace puncture

/-- The open sum of punctured squares is nonseparable. -/
theorem not_separableSpace : ¬SeparableSpace Space := by
  intro h
  let : SeparableSpace (MetricBouquet.Space puncture) := h
  exact PuncturedRigidSquareSum.not_separableSpace (MetricBouquet.embedding puncture).separableSpace

/-- The centre is fixed, and its complement is rigid. -/
theorem rigidSpace : RigidSpace Space := by
  let := RigidSquare.separableSpace
  let : Uncountable I := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
    exact Cardinal.aleph0_lt_continuum
  exact MetricBouquet.rigidSpace puncture
    (fun i ho ↦ RigidSquare.not_hasIsolatedPoint ⟨puncture i, ho⟩)
    PuncturedRigidSquareSum.rigidSpace

end TopologyByExample.RigidSquareBouquet
