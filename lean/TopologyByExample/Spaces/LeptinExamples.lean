/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinProfiles
public import TopologyByExample.Spaces.LeptinSizes
public import TopologyByExample.Spaces.LeptinGames
public import TopologyByExample.Spaces.LeptinTwo
public import TopologyByExample.Spaces.LeptinReal
public import TopologyByExample.Spaces.LeptinStability
public import TopologyByExample.Spaces.LeptinCentres
public import TopologyByExample.Spaces.LeptinCellularity
public import TopologyByExample.Spaces.LeptinBidual
public import TopologyByExample.Theorems.SigmaStabilityProduct

/-!
# Examples of Leptin powers at two cardinal scales

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open Cardinals

variable {I J : Type}

/-- The canonical evaluation identifies the underlying sets of
a power and its bidual. It is discontinuous already in one row. -/
theorem duality [Nonempty J] [Uncountable I] :
    Function.Bijective (evaluation (I := I) (J := J)) ∧
    ¬Continuous (evaluation (I := I) (J := J)) ∧
    (Finite J → DiscreteTopology (Bidual I J)) :=
  ⟨evaluation_bijective, not_continuous, fun _ ↦ bidual_discrete⟩

/-- The column set in the large examples. -/
def Large : Type := Set ℝ

theorem two_c : #Large = 2 ^ 𝔠 := by rw [Large, mk_set, mk_real]

instance : Uncountable Large :=
  aleph0_lt_mk_iff.mp ((aleph0_lt_continuum.trans (cantor 𝔠)).trans_eq two_c.symm)

variable [Uncountable I] [Nonempty J] [Countable J]

omit [Uncountable I] in
theorem first_weight_value (hi : #I = ℵ₁) : WeightAtMostContinuum (Power I J) :=
  ⟨(weight_le_iff aleph0_le_continuum).mp
    ((first_weight hi).trans_le aleph_one_le_continuum)⟩

theorem first_density_value (hi : #I = ℵ₁) : density (Power I J) ≤ 𝔠 :=
  (size_profile I J).2.1.trans_le (hi.trans_le aleph_one_le_continuum)

theorem large_density_value (hi : #I = 2 ^ 𝔠) : ¬ density (Power I J) ≤ 𝔠 :=
  ((cantor 𝔠).trans_eq ((size_profile I J).2.1.trans hi).symm).not_ge

theorem large_weight_value (hi : #I = 2 ^ 𝔠) : ¬ WeightAtMostContinuum (Power I J) :=
  fun h ↦ large_density_value hi ((density_le_weight _).trans
    ((weight_le_iff aleph0_le_continuum).mpr h.out))

omit [Uncountable I] [Countable J] in
theorem large_not_complete (hi : #I = 2 ^ 𝔠) : ¬CompletelyNormalSpace (Power I J) :=
  not_complete_columns (aleph_one_le_continuum.trans_lt ((cantor 𝔠).trans_eq hi.symm))

omit [Countable J] in
theorem first_finite_size [Finite J] (hi : #I = ℵ₁) : #(Power I J) = ℵ₁ :=
  finite_size.trans hi

theorem counts (I J : Type) [Uncountable I] [Nonempty J] [Countable J] :
    tightness (Power I J) = ℵ₁ ∧ cellularity (Power I J) = ℵ₁ :=
  ⟨tightness_value, cellularity_value⟩

theorem weight_profile (I J : Type) [Uncountable I] [Nonempty J] [Countable J] :
    (#I = ℵ₁ → Cardinals.weight (Power I J) = ℵ₁) ∧
    (#I = 2 ^ 𝔠 → Cardinals.weight (Power I J) = 2 ^ 𝔠) :=
  ⟨first_weight, large_weight⟩

end TopologyByExample.Leptin
