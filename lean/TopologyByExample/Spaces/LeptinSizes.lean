/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinInitial
public import TopologyByExample.Spaces.LeptinGroup
public import TopologyByExample.Spaces.RankedPSizes

/-!
# Cardinalities for the first and large column sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open Cardinals

variable {I J : Type}

theorem finite_size [Infinite I] [Nonempty J] [Finite J] :
    #(Power I J) = #I :=
  (size I J).trans (Cardinal.pow_eq (aleph0_le_mk I)
    (Cardinal.one_le_iff_ne_zero.mpr (mk_ne_zero J)) mk_lt_aleph0)

theorem first_infinite_size [Uncountable I] [Countable J] [Infinite J] (hi : #I = ℵ₁) :
    #(Power I J) = 𝔠 := by
  rw [size, hi, mk_eq_aleph0 J]
  apply le_antisymm
  · exact (power_le_power_right aleph_one_le_continuum).trans_eq continuum_power_aleph0
  exact two_power_aleph0.symm.trans_le
    (power_le_power_right ((show 2 ≤ ℵ₀ by simp).trans aleph0_lt_aleph_one.le))

theorem large_infinite_size [Uncountable I] [Countable J] [Infinite J] (hi : #I = 2 ^ 𝔠) :
    #(Power I J) = 2 ^ 𝔠 := by
  rw [size, hi, mk_eq_aleph0 J, ← power_mul, continuum_mul_aleph0]

theorem large_size [Uncountable I] [Countable J] [Nonempty J] (hi : #I = 2 ^ 𝔠) :
    #(Power I J) = 2 ^ 𝔠 := by
  cases finite_or_infinite J
  · exact finite_size.trans hi
  exact large_infinite_size hi

theorem large_weight [Uncountable I] [Countable J] [Nonempty J] (hi : #I = 2 ^ 𝔠) :
    Cardinals.weight (Power I J) = 2 ^ 𝔠 := by
  have hk := (aleph0_le_mk I).trans_eq hi
  have hs : #(RankedP.parts (Set.univ : Set I)) ≤ 2 ^ 𝔠 := by
    apply (RankedP.parts_bound ((mk_univ (α := I)).trans hi).le hk).trans
    rw [← power_mul, continuum_mul_aleph0]
  have hc : CofinalTests (RankedP.parts (Set.univ : Set I)) :=
    ⟨fun _ h ↦ h.1, fun K h ↦ ⟨K, ⟨h, subset_univ _⟩, Subset.rfl⟩⟩
  exact le_antisymm (weight_upper _ hk hc hs) (hi.symm.trans_le
    (density_lower.trans (density_le_weight _)))

theorem group (I J : Type) : AdmitsTopologicalGroupStructure (Power I J) :=
  ⟨inferInstance, inferInstance⟩

end TopologyByExample.Leptin
