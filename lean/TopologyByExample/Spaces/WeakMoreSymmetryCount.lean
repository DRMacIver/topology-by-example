/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMorePermutations
public import TopologyByExample.Spaces.WeakMoreCardinals
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SparseTwin022

/-!
# The number of homeomorphisms of a mixed weak power

For a separable group the upper bound from a dense set is attained by
permuting coordinates with the same activity at the centre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

open Cardinal Cardinals

variable {I G : Type} [One G] [TopologicalSpace G] {L : Set I} [Infinite I]

theorem many_homeomorphisms : 2 ^ #I ≤ #(Mixed G L ≃ₜ Mixed G L) := by
  obtain ⟨c⟩ := coordinates (L := L) (le_refl #I)
  exact mk_perm_eq_two_power.symm.trans_le (mk_le_of_injective (c.perm_injective (G := G)))

theorem not_countable_homeomorphism_group : ¬CountableHomeomorphismGroup (Mixed G L) := by
  intro h
  exact (cantor #I).not_ge
    (many_homeomorphisms.trans ((mk_le_aleph0_iff.mpr h.out).trans (aleph0_le_mk I)))

theorem homeomorphism_count [MetrizableSpace G] [Nontrivial G] [SeparableSpace G] :
    #(Mixed G L ≃ₜ Mixed G L) = 2 ^ #I := by
  have := factor_metrizable (G := G)
  have := factor_separable (G := G)
  let := pseudoMetrizableSpaceUniformity (Factor G)
  have := pseudoMetrizableSpaceUniformity_countably_generated (Factor G)
  have := UniformSpace.secondCountable_of_separable (Factor G)
  obtain ⟨D, hd, hk⟩ := exists_dense_mk_le_density (Mixed G L)
  let r (f : Mixed G L ≃ₜ Mixed G L) (p : D × I) := (f p.1.val).val p.2
  have hi : Function.Injective r := by
    intro f g h
    have he : (f : Mixed G L → Mixed G L) ∘ Subtype.val (p := (· ∈ D)) =
        (g : Mixed G L → Mixed G L) ∘ Subtype.val :=
      funext fun d ↦ Subtype.ext (funext fun i ↦ congrFun h (d, i))
    exact Homeomorph.ext fun x ↦ congrFun
      (hd.denseRange_subtypeVal.equalizer f.continuous g.continuous he) x
  refine le_antisymm ((mk_le_of_injective hi).trans ?_) many_homeomorphisms
  have hh : #D ≤ #I := hk.trans_eq (cardinal_profile (G := G) (L := L)).1
  rw [mk_arrow, lift_id, lift_id, mk_prod, lift_id, lift_id]
  apply (power_le_power_right cardinal_mk_le_continuum_of_secondCountable_t0).trans
  apply (power_le_power_left continuum_ne_zero
    ((mul_le_mul' hh (le_refl #I)).trans_eq (mul_eq_self (aleph0_le_mk I)))).trans
  rw [← two_power_aleph0, ← power_mul, aleph0_mul_mk_eq]

end TopologyByExample.WeakProduct.Switch
