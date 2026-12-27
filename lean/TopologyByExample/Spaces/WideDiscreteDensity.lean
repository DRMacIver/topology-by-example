/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.CpExtraDensity

/-!
# Separability and cardinality of powers of second countable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal

variable {I X : Type} [TopologicalSpace X] [SecondCountableTopology X]

/-- Distinct coordinate projections have distinct restrictions to any
dense sequence. -/
theorem small [Nontrivial X] [T2Space X] (h : SeparableSpace (I → X)) : #I ≤ 𝔠 := by
  classical
  obtain ⟨u, hu⟩ := exists_dense_seq (I → X)
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have hin : Injective (fun i n ↦ u n i) := by
    intro i j e
    by_contra ne
    have he := hu.equalizer (continuous_apply i) (continuous_apply j) e
    exact hab (by simpa [Ne.symm ne] using congrFun he (fun k ↦ if k = i then a else b))
  refine (mk_le_of_injective hin).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right cardinal_mk_le_continuum_of_secondCountable_t0).trans_eq
    continuum_power_aleph0

/-- The Hewitt–Marczewski–Pondiczery bound. -/
theorem separable [Nonempty X] (h : #I ≤ 𝔠) : SeparableSpace (I → X) := by
  have he : #I ≤ #(ℕ → Bool) := by
    simpa only [mk_arrow, lift_uzero, mk_nat, mk_bool, two_power_aleph0] using h
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp he
  exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

theorem large [Nontrivial X] [T2Space X] (h : 𝔠 < #I) : ¬SeparableSpace (I → X) :=
  fun hs ↦ h.not_ge (small hs)

theorem card [Nontrivial X] [T0Space X] [Infinite I] : #(I → X) = 2 ^ #I := by
  rw [mk_arrow, lift_id, lift_id]
  refine le_antisymm ((power_le_power_right
    (cardinal_mk_le_continuum_of_secondCountable_t0 (X := X))).trans_eq ?_)
    (power_le_power_right (two_le_iff.mpr (exists_pair_ne X)))
  rw [← two_power_aleph0, ← power_mul, aleph0_mul_mk_eq]

end TopologyByExample.WideDiscrete
