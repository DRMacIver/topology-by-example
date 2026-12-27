/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteBitTables
public import TopologyByExample.Spaces.WideDiscreteInvariants
public import TopologyByExample.Cardinals.MapMonotonicity

/-!
# Density of an infinite power of a separable metrizable space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal Cardinals

variable {I X : Type} [Infinite I] [TopologicalSpace X] {μ : Cardinal.{0}}

/-- Read finite binary blocks in a dense family of size at most μ. -/
theorem dense_nat (hm : ℵ₀ ≤ μ) (hi : #I ≤ 2 ^ μ) : density (I → ℕ) ≤ μ := by
  have he : (I × ℕ → Bool) ≃ₜ CantorCube #(I × ℕ) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) Cardinal.outMkEquiv.symm
  have hb : density (I × ℕ → Bool) ≤ μ := by
    rw [density_homeomorph he]
    apply CantorCube.density_le_of_le_two_pow hm
    rwa [mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq]
  obtain ⟨D, hd, hs⟩ := (density_le_iff hm).mp hb
  rw [density_le_iff hm]
  refine ⟨_, coded_dense hd, mk_range_le.trans ?_⟩
  rw [mk_prod, lift_id, lift_id, mk_nat]
  exact (mul_le_mul' hm hs).trans_eq (mul_eq_self hm)

/-- A dense sequence in each factor transfers the binary coding bound. -/
theorem dense_of_small [Nonempty X] [SeparableSpace X] (hm : ℵ₀ ≤ μ) (hi : #I ≤ 2 ^ μ) :
    density (I → X) ≤ μ := by
  obtain ⟨d, hd⟩ := exists_dense_seq X
  have hc : Continuous (fun t : I → ℕ ↦ fun i ↦ d (t i)) :=
    continuous_pi fun i ↦ continuous_of_discreteTopology.comp (continuous_apply i)
  have hg : DenseRange (fun t : I → ℕ ↦ fun i ↦ d (t i)) := DenseRange.piMap fun _ ↦ hd
  exact (density_le_of_denseRange hc hg).trans (dense_nat hm hi)

/-- Density is the least infinite cardinal whose power set has
at least as many elements as the set of positions. -/
theorem density_iff [SecondCountableTopology X] [T2Space X] [Nontrivial X] (hm : ℵ₀ ≤ μ) :
    density (I → X) ≤ μ ↔ #I ≤ 2 ^ μ := by
  refine ⟨fun h ↦ ?_, dense_of_small hm⟩
  classical
  obtain ⟨D, hd, hs⟩ := (density_le_iff hm).mp h
  have hr : DenseRange (Subtype.val : D → I → X) := denseRange_subtypeVal.mpr hd
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have hin : Injective (fun i (x : D) ↦ x.val i) := by
    intro i j e
    by_contra ne
    have he := hr.equalizer (continuous_apply i) (continuous_apply j) e
    exact hab (by simpa [Ne.symm ne] using congrFun he (fun k ↦ if k = i then a else b))
  refine (mk_le_of_injective hin).trans ?_
  rw [mk_arrow, lift_id, lift_id]
  apply (power_le_power_right cardinal_mk_le_continuum_of_secondCountable_t0).trans
  apply (power_le_power_left continuum_ne_zero hs).trans
  rw [← two_power_aleph0, ← power_mul, aleph0_mul_eq hm]

end TopologyByExample.WideDiscrete
