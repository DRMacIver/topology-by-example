/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteThreshold
public import TopologyByExample.Spaces.MartinPowerAlpha
public import TopologyByExample.Spaces.MartinPowerCube
public import TopologyByExample.Spaces.SplitPowerStudy

/-!
# The bounding number in split and ordinary cubes

The same condition decides all five α-properties, including
at the first uncountable power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal CardinalCharacteristics SplitPower OpenProblems.Solutions.TbeOp0149
open scoped Ordinal

variable (A : SplitSet) (I : Type)

theorem split_alpha (k : Alpha.Kind) :
    Alpha.Space k (I → A.Point) ↔ #I < boundingNumber := by
  have := A.nontrivial
  have : FirstCountableTopology A.Point :=
    ⟨fun p ↦ (nhds_basis_N p).isCountablyGenerated⟩
  exact WideDiscrete.alpha_iff k

theorem split_yes_alpha (hi : #I = ℵ₁) (k : Alpha.Kind) (hb : boundingNumber ≠ ℵ₁) :
    Alpha.Space k (I → A.Point) :=
  (split_alpha A I k).mpr (hi.trans_lt (lt_of_le_of_ne aleph_one_le_boundingNumber hb.symm))

theorem split_no_alpha (hi : #I = ℵ₁) (k : Alpha.Kind) (hb : boundingNumber = ℵ₁) :
    ¬Alpha.Space k (I → A.Point) :=
  fun h ↦ ((split_alpha A I k).mp h).ne (hi.trans hb.symm)

theorem split_no_four (hi : 𝔠 ≤ #I) : ¬Alpha.Space .four (I → A.Point) :=
  fun h ↦ ((split_alpha A I .four).mp h).not_ge (boundingNumber_le_continuum.trans hi)

end TopologyByExample.MartinPower
