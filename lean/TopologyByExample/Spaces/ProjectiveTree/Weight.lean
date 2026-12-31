/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveTree.ProductValues
public import TopologyByExample.Theorems.ProjectiveTree.DenseGdelta
public import TopologyByExample.Cardinals.Inequalities

/-!
# Weight and local cardinal invariants of a coloured tree

The finite-coordinate rectangles give weight at most aleph one.
Even a local π-base has to be uncountable, since each nonempty
open set contains more than one point and countable sets are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Cardinal hiding univ
open Cardinals

namespace Data

variable {Y : Type} (D : Data Y) [TopologicalSpace Y]

/-- Every local π-base is uncountable. -/
theorem lower_pi_character (x : D.Space) : ℵ₁ ≤ localPiCharacter D.Space x := by
  obtain ⟨A,ha,hd⟩ := D.dense_gdelta
  obtain ⟨W,ho,hw,hc⟩ := exists_nhds_basis_mk_eq_localCharacter x
  have hn (U : Set D.Space) (hu : IsOpen U) (hne : U.Nonempty) :
      ∃ y ∈ U, y ≠ x := by
    obtain ⟨y,hy,hy'⟩ := (ha 0).1.exists_mem_open hu hne
    obtain ⟨z,hz,hz'⟩ := (ha 1).1.exists_mem_open hu hne
    by_cases h : y = x
    · exact ⟨z,hz',fun he ↦ disjoint_left.mp (hd zero_ne_one) hy ((he.trans h.symm) ▸ hz)⟩
    exact ⟨y,hy',h⟩
  refine le_csInf ⟨#W,W,fun U h ↦ ⟨(ho U h).1,x,(ho U h).2⟩,hw,rfl⟩ ?_
  rintro _ ⟨B,hb,hr,rfl⟩
  apply aleph_one_le_iff.mpr
  by_contra! h
  have := mk_le_aleph0_iff.mp h
  choose f hf hn' using fun b : B ↦ hn b.val (hb _ b.property).1 (hb _ b.property).2
  have hc' := (D.countable_closed.out _ (countable_range f)).isOpen_compl
  obtain ⟨U,hu,hs⟩ := hr _ hc' (show x ∉ range f from by rintro ⟨b,hb⟩; exact hn' b hb)
  exact hs (hf ⟨U,hu⟩) (mem_range_self _)

variable [SecondCountableTopology Y]

/-- Finite bit tests together with a countable basis of colours give
a basis with at most aleph one members. -/
theorem weight_upper : weight D.Space ≤ ℵ₁ := by
  obtain ⟨B,hb,-,ht⟩ := exists_countable_basis Y
  let U (p : D.Space × Finset OmegaOne × B) :=
    (⋂ i ∈ p.2.1, (fun x ↦ D.code x i) ⁻¹' {D.code p.1 i}) ∩ D.colour ⁻¹' p.2.2.val
  refine (weight_le_iff aleph0_lt_aleph_one.le).mpr
    ⟨range U,isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,mk_range_le.trans ?_⟩
  · rintro _ ⟨p,rfl⟩
    refine IsOpen.inter (isOpen_biInter_finset fun i _ ↦ ?_)
      ((ht.isOpen p.2.2.property).preimage D.continuous_colour)
    exact (isOpen_discrete _).preimage ((continuous_apply i).comp D.continuous_code)
  · intro x W hx ho
    obtain ⟨F,V,hv,hm,hs⟩ := D.rectangle ho hx
    obtain ⟨A,ha,hm',hs'⟩ := ht.exists_subset_of_mem_open hm hv
    refine ⟨_,mem_range_self (f := U) (x,F,⟨A,ha⟩),
      ⟨mem_iInter₂.mpr fun _ _ ↦ rfl,hm'⟩,fun y hy ↦ ?_⟩
    exact hs y (mem_iInter₂.mp hy.1) (hs' hy.2)
  rw [mk_prod,mk_prod,lift_id,lift_id,lift_id,lift_id,D.cardinality,
    mk_finset_of_infinite,mk_height]
  have h := (le_aleph0_iff_set_countable.mpr hb).trans aleph0_lt_aleph_one.le
  exact (mul_le_mul' le_rfl
    ((mul_le_mul' le_rfl h).trans_eq (mul_eq_self aleph0_lt_aleph_one.le))).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le)

/-- The weight and both local character invariants are exactly aleph one. -/
theorem characters (x : D.Space) : weight D.Space = ℵ₁ ∧
    localCharacter D.Space x = ℵ₁ ∧ localPiCharacter D.Space x = ℵ₁ := by
  obtain ⟨B,ho,hb,hc⟩ := exists_nhds_basis_mk_eq_localCharacter x
  have h : localPiCharacter D.Space x ≤ localCharacter D.Space x :=
    csInf_le (OrderBot.bddBelow _)
      ⟨B,fun b h ↦ ⟨(ho b h).1,x,(ho b h).2⟩,hb,hc⟩
  have h' := (localCharacter_le_character x).trans (character_le_weight _)
  have hw := D.weight_upper
  have hp := D.lower_pi_character x
  exact ⟨le_antisymm hw (hp.trans (h.trans h')),le_antisymm (h'.trans hw) (hp.trans h),
    le_antisymm (h.trans (h'.trans hw)) hp⟩

/-- In particular, the weight is at most the continuum. -/
theorem weight_bound : WeightAtMostContinuum D.Space :=
  weight_le_continuum_iff.mp (D.weight_upper.trans (aleph_one_le_iff.mpr aleph0_lt_continuum))

end Data

end TopologyByExample.ProjectiveTree
