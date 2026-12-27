/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerBases
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Cardinals.Inequalities

/-!
# Exact weight of split Cantor powers

The independent lower bounds from factors and split bases are
simultaneously sharp by the embedding into a binary cube.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149 Cardinal Cardinals

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem factor_upper : weight A.Point ≤ #A.Y := by
  refine (weight_subtype_le {p : Coord A.Y → Bool | IsPt A.Y p}).trans
    (Standard.weight_power_le ?_ ?_)
  · change #(ℕ ⊕ A.Y) ≤ #A.Y
    rw [mk_sum, lift_id, lift_id, mk_nat, add_eq_right A.many.le A.many.le]
  exact (weight_eq_aleph0_iff.mpr inferInstance).trans_le A.many.le

theorem weight_eq [Nonempty I] : weight (I → A.Point) = max #I #A.Y :=
  (Standard.weight_power_le (le_max_left _ _) (A.factor_upper.trans (le_max_right _ _))).antisymm
    (max_le (A.factors_weight I) (A.bases_weight I))

theorem weight_countable [Nonempty I] [Countable I] : weight (I → A.Point) = #A.Y :=
  (A.weight_eq I).trans (max_eq_right (mk_le_aleph0.trans A.many.le))

theorem weight_bound [Nonempty I] [Countable I] : WeightAtMostContinuum (I → A.Point) :=
  weight_le_continuum_iff.mp
    ((A.weight_countable I).trans_le ((mk_set_le A.Y).trans_eq cantor_card))

end SplitSet

theorem minimal_weight (I : Type) [Nonempty I] [Countable I] :
    weight (I → minimal.Point) = ℵ₁ :=
  (minimal.weight_countable I).trans minimal_card

end TopologyByExample.SplitPower
