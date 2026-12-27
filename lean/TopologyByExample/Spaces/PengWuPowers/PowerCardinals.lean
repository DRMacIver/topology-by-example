/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Products
public import TopologyByExample.Cardinals.StandardOrdinals

/-!
# Density and weight of the finite powers

An uncountable lower bound on density and the product base give all three equalities.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PengWuPowers

open Set Cardinal Topology TopologicalSpace

open Cardinals

variable {n k : ℕ}

theorem density_lower (hk : 0 < k) : ℵ₁ ≤ density (Power n k) := by
  rw [aleph_one_le_iff]
  exact lt_of_le_of_ne (aleph0_le_density _) fun he ↦
    not_separable_finite hk (density_eq_aleph0_iff.mp he.symm)

theorem weight_upper : weight (Power n k) ≤ ℵ₁ := by
  apply Standard.weight_power_le (mk_lt_aleph0.le.trans aleph0_lt_aleph_one.le)
  refine (weight_subtype_le (subgroup n : Set (OmegaOne → ℝ))).trans ?_
  exact Standard.weight_power_le mk_omegaOne.le
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le)

theorem density_power (hk : 0 < k) : density (Power n k) = ℵ₁ :=
  le_antisymm ((density_le_networkWeight _).trans
    ((networkWeight_le_weight _).trans weight_upper)) (density_lower hk)

theorem networkWeight_power (hk : 0 < k) : networkWeight (Power n k) = ℵ₁ :=
  le_antisymm ((networkWeight_le_weight _).trans weight_upper)
    ((density_lower hk).trans (density_le_networkWeight _))

theorem weight_power (hk : 0 < k) : weight (Power n k) = ℵ₁ :=
  le_antisymm weight_upper
    ((networkWeight_power hk).symm.trans_le (networkWeight_le_weight _))

end TopologyByExample.PengWuPowers
