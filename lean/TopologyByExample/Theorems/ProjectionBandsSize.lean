/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFilterTopology
public import TopologyByExample.Theorems.ProjectionFanRigid
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import all TopologyByExample.Operators.GapTransfers
import TopologyByExample.Spaces.Sphere

/-!
# Cardinal bounds for the star with bands

The real and ordinal parameters of a central neighbourhood, together
with a finite set of exceptions, cost at most continuum many choices.
Every discrete subspace meets each of the compact metrizable pieces in
at most countably many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection.Bands

open WedgeAt Space CompactHausdorff

variable {X : Type} [TopologicalSpace X] {a : OmegaOne → Arm X} {s : Tag.S}

local notation "Y" => WedgeAt Tag.S (Space a) s hub

private theorem covered (z : Space a) : ∃ i x, arm i x = z := by
  cases z with
  | hub => exact ⟨Classical.arbitrary OmegaOne, _, arm_root _⟩
  | pt i x => exact ⟨i, x.val, arm_ne i x.prop⟩

variable [SecondCountableTopology X]

private theorem discrete_count {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z]
    {D : Set Z} (h : IsDiscrete D) : #D ≤ ℵ₀ := by
  have := h.to_subtype
  have := (separableSpace_iff_countable (α := D)).mp inferInstance
  exact mk_le_aleph0

theorem extent (h : aleph.{0} 1 < 𝔠) :
    ¬ ∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨D, -, hd, hD⟩
  let f (i : OmegaOne) (y : X) := (inr (arm i y) : Y)
  let g := (inl : Tag.S → Y)
  have hc : D ⊆ (g '' (g ⁻¹' D)) ∪ ⋃ i, f i '' (f i ⁻¹' D) := by
    intro z hz
    rcases Tag.parts z with ⟨b, rfl⟩ | ⟨b, rfl⟩
    · exact .inl ⟨b, hz, rfl⟩
    obtain ⟨i, y, rfl⟩ := covered b
    exact .inr (mem_iUnion.mpr ⟨i, y, hz, rfl⟩)
  apply (Fan.mk_omega.trans_lt h).not_ge
  refine hD.trans ((mk_le_mk_of_subset hc).trans ((mk_union_le _ _).trans
    ((add_le_add ?_ ?_).trans_eq (Cardinal.add_eq_self (aleph0_le_mk OmegaOne)))))
  · exact mk_image_le.trans ((discrete_count
      (hd.preimage WedgeAt.continuous_inl.continuousOn inl_injective)).trans (aleph0_le_mk _))
  refine (mk_iUnion_le _).trans ((mul_le_mul' le_rfl (ciSup_le' fun i ↦ ?_)).trans_eq
    (Cardinal.mul_eq_self (aleph0_le_mk OmegaOne)))
  have hi : Function.Injective (f i) :=
    inr_injective.comp (Function.LeftInverse.injective (g := retract i) (retract_arm i))
  exact mk_image_le.trans ((discrete_count (hd.preimage
    (WedgeAt.continuous_inr.comp (continuous_arm i)).continuousOn hi)).trans (aleph0_le_mk _))

variable [T2Space X]

theorem size : #Y ≤ 𝔠 := by
  have hs : Function.Surjective (Sum.elim (inl : Tag.S → Y)
      (fun p : OmegaOne × X ↦ inr (arm p.1 p.2))) := by
    intro z
    rcases Tag.parts z with ⟨b, rfl⟩ | ⟨b, rfl⟩
    · exact ⟨Sum.inl b, rfl⟩
    obtain ⟨i, x, rfl⟩ := covered b
    exact ⟨Sum.inr (i, x), rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id]
  refine (add_le_add secondCountable_t0_cardinalityAtMostContinuum ?_).trans_eq
    (Cardinal.add_eq_self aleph0_le_continuum)
  exact (mul_le_mul' (Fan.mk_omega.le.trans aleph_one_le_continuum)
    secondCountable_t0_cardinalityAtMostContinuum).trans_eq continuum_mul_self

private theorem weight_space : WeightAtMostContinuum (Space a) := by
  classical
  choose V hv hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let C (p : ℝ × OmegaOne × Finset OmegaOne) : Set (Space a) :=
    if 0 < p.1 then ball p.1 p.2.1 p.2.2 else univ
  let B (p : OmegaOne × X × ℕ) : Set (Space a) :=
    arm p.1 '' (V p.2.1 p.2.2 \ {(a p.1).o})
  refine ⟨range C ∪ range B, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨⟨d, b, E⟩, rfl⟩ | ⟨⟨i, x, n⟩, rfl⟩)
    · dsimp only [C]
      split
      · next h => exact ball_open h b E.finite_toSet
      exact isOpen_univ
    exact open_arm i ((hv x n).2.sdiff isClosed_singleton) (by simp)
  · rintro (_ | ⟨i, y⟩) U hz hu
    · obtain ⟨d, hd, b, E, hf, hs⟩ := hu.2 hz
      refine ⟨_, .inl (mem_range_self (f := C) (d, b, hf.toFinset)), ?_, ?_⟩
      · simp only [C, ite_eq_left hd, ball]
        trivial
      simpa only [C, ite_eq_left hd, hf.coe_toFinset] using hs
    obtain ⟨n, hn⟩ := (hb y.val).mem_iff.mp
      ((hu.1 i).mem_nhds (show y.val ∈ arm i ⁻¹' U by rwa [mem_preimage, arm_ne i y.prop]))
    exact ⟨_, .inr (mem_range_self (f := B) (i, y.val, n)),
      ⟨y.val, ⟨(hv _ _).1, y.prop⟩, arm_ne _ y.prop⟩, image_subset_iff.mpr
        (sdiff_subset.trans hn)⟩
  have hx : #X ≤ 𝔠 := secondCountable_t0_cardinalityAtMostContinuum
  have hi := Fan.mk_omega.le.trans aleph_one_le_continuum
  refine (mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans ?_) (mk_range_le.trans ?_)).trans_eq
      (Cardinal.add_eq_self aleph0_le_continuum))
  · rw [mk_prod, lift_id, lift_id, mk_real, mk_prod, lift_id, lift_id, mk_finset_of_infinite]
    exact (mul_le_mul' le_rfl ((mul_le_mul' hi hi).trans_eq continuum_mul_self)).trans_eq
      continuum_mul_self
  rw [mk_prod, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_nat]
  exact (mul_le_mul' hi ((mul_le_mul' hx aleph0_le_continuum).trans_eq continuum_mul_self)).trans_eq
    continuum_mul_self

theorem weight [T2Space (Space a)] : WeightAtMostContinuum Y := by
  have : WeightAtMostContinuum (Space a) := weight_space
  have : WeightAtMostContinuum Tag.S := secondCountable_weightAtMostContinuum
  have : WeightAtMostContinuum (Tag.S × Space a) := weightAtMostContinuum_prod
  exact GapTransfers.weightAtMostContinuum_of_isEmbedding Tag.axes.isEmbedding

end TopologyByExample.IndependentProjection.Bands
