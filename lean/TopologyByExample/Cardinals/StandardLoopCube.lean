/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCubeValues
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The continuum cube with a loop, duplicate point and natural extension

The wedge with a circle remains separable and regular. The cube
embeds throughout, forcing large tightness and spread. A coordinate
restriction avoiding the wedge point gives an open subspace with
π-character continuum, which transfers along the remaining maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open TopologicalSpace

/-- Restrict a local π-base to the members inside the open subspace. -/
theorem piCharacter_le_openEmbedding {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (he : IsOpenEmbedding f) : piCharacter X ≤ piCharacter Y := by
  rw [piCharacter_le_iff (aleph0_le_piCharacter Y)]
  intro x
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff
    (X := Y) (aleph0_le_piCharacter Y)).mp le_rfl (f x)
  let C := {U ∈ B | U ⊆ range f}
  refine ⟨preimage f '' C, ⟨?_, ?_⟩,
    mk_image_le.trans ((mk_le_mk_of_subset (show C ⊆ B from fun _ h ↦ h.1)).trans hb)⟩
  · rintro _ ⟨U, ⟨hU, hs⟩, rfl⟩
    obtain ⟨y, hy⟩ := (ho _ hU).2
    obtain ⟨z, rfl⟩ := hs hy
    exact ⟨(ho _ hU).1.preimage he.continuous, z, hy⟩
  intro U hU hx
  obtain ⟨V, hv, hs⟩ := hr _ (he.isOpenMap _ hU) (mem_image_of_mem f hx)
  exact ⟨_, mem_image_of_mem _ (show V ∈ C from ⟨hv, hs.trans (image_subset_range _ _)⟩),
    fun _ h ↦ he.injective.mem_set_image.mp (hs h)⟩

/-- Initial segments account for all the extra basic open sets. -/
theorem weight_openNat_le (X : Type) [TopologicalSpace X] :
    weight (OpenNatExtension X) ≤ weight X := by
  open OpenNatExtension in
    have hi := aleph0_le_weight X
    rw [weight_le_iff hi]
    obtain ⟨B, hB, hb⟩ := exists_basis_mk_le_weight X
    refine ⟨(image inl '' B) ∪ range upTo, ?_, (mk_union_le _ _).trans
      ((add_le_add (mk_image_le.trans hb)
        (mk_range_le.trans (mk_nat.trans_le hi))).trans_eq (add_eq_self hi))⟩
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ (⟨U, hu, rfl⟩ | ⟨n, rfl⟩)
      · exact isOpenEmbedding_inl.isOpenMap _ (hB.isOpen hu)
      exact isOpen_upTo _
    rintro (x | n) U hx ho
    · have hU : IsOpen (inl ⁻¹' U) := ho.preimage OpenNatExtension.continuous_inl
      obtain ⟨V, hv, hm, hs⟩ := hB.exists_subset_of_mem_open hx hU
      exact ⟨_, Or.inl (mem_image_of_mem _ hv), ⟨x, hm, rfl⟩, image_subset_iff.mpr hs⟩
    refine ⟨_, Or.inr (mem_range_self n), show n ≤ n from le_rfl, ?_⟩
    rintro (b | m) hm
    · exact ho.2.2 ⟨n, hx⟩ b
    exact ho.2.1 n m hm hx

namespace LoopCube

local instance : HasClosedPoint ContinuumCube := ⟨fun _ ↦ 0, isClosed_singleton⟩

private abbrev base := ClosedPointWedge.canonicalBasepoint (X := ContinuumCube) inferInstance
private abbrev W := WedgeAt ContinuumCube Circle base 1
private abbrev dup := PointBlowUp W (WedgeAt.inr (-1 : Circle))

private theorem weight_wedge : weight W ≤ 𝔠 := by
  have : RegularSpace W := (WedgeAt.regularSpace_iff isClosed_singleton
    isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
  have : SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  let f : ContinuumCube ⊕ Circle → W := Sum.elim WedgeAt.inl WedgeAt.inr
  have hf : Continuous f := WedgeAt.continuous_inl.sumElim WedgeAt.continuous_inr
  have hs : Function.Surjective f := by
    intro y
    have hy : y ∈ range WedgeAt.inl ∪ range WedgeAt.inr := by
      rw [WedgeAt.range_inl_union_range_inr]; exact mem_univ _
    rcases hy with ⟨x, rfl⟩ | ⟨z, rfl⟩
    · exact ⟨.inl x, rfl⟩
    exact ⟨.inr z, rfl⟩
  exact (weight_le_two_pow_density _).trans_eq (by
    rw [density_eq_aleph0_iff.mpr (hs.denseRange.separableSpace hf), two_power_aleph0])

private theorem embed : ∃ f : ContinuumCube → OpenNatIndiscreteLoopCube, IsEmbedding f := by
  have h : IsEmbedding (WedgeAt.inl : ContinuumCube → W) :=
    (WedgeAt.isClosedEmbedding_inl isClosed_singleton).isEmbedding
  have hd : IsEmbedding (PointBlowUp.of : W → dup) := PointBlowUp.isEmbedding_of
  exact ⟨_, OpenNatExtension.isOpenEmbedding_inl.isEmbedding.comp
    (IndiscreteLoopBlowUp.equivBlowUp.symm.isEmbedding.comp (hd.comp h))⟩

theorem size : #OpenNatIndiscreteLoopCube = 2 ^ 𝔠 := by
  have ht : T2Space W := (WedgeAt.t2Space_iff isClosed_singleton
    isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
  have hw : #W ≤ 2 ^ 𝔠 := (mk_le_card W).trans
    ((card_le_two_pow_weight _).trans (power_le_power_left two_ne_zero weight_wedge))
  have hk := aleph0_le_continuum.trans (cantor 𝔠).le
  apply le_antisymm
  · let f : Option W → dup := (Option.elim · PointBlowUp.dup PointBlowUp.of)
    have hs : Function.Surjective f := by
      rintro (_ | y)
      · exact ⟨none, rfl⟩
      exact ⟨some y, rfl⟩
    have hd : #dup ≤ 2 ^ 𝔠 := (mk_le_of_surjective hs).trans (by
      rw [mk_option]
      exact (add_le_add hw (one_le_aleph0.trans hk)).trans_eq (add_eq_self hk))
    change #(IndiscreteLoopBlowUp ContinuumCube ⊕ ℕ) ≤ _
    rw [mk_sum, lift_id, lift_id, mk_nat, mk_congr IndiscreteLoopBlowUp.equivBlowUp.toEquiv]
    exact (add_le_add hd hk).trans_eq (add_eq_self hk)
  obtain ⟨_, he⟩ := embed
  exact ContinuumCube.cardinality.ge.trans (mk_le_of_injective he.injective)

theorem weight_le : weight OpenNatIndiscreteLoopCube ≤ 𝔠 := by
  refine (weight_openNat_le _).trans
    ((weight_homeomorph IndiscreteLoopBlowUp.equivBlowUp).trans_le ?_)
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_le_continuum).mp weight_wedge
  rw [weight_le_iff aleph0_le_continuum]
  exact ⟨_, PointBlowUp.isInducing_retract.isTopologicalBasis hb, mk_image_le.trans hs⟩

theorem spread_le : 𝔠 ≤ spread OpenNatIndiscreteLoopCube := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_spread.trans (spread_le_of_isEmbedding he)

theorem tightness_le : 𝔠 ≤ tightness OpenNatIndiscreteLoopCube := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_tightness.trans (tightness_le_of_isEmbedding he)

private theorem pi_wedge : 𝔠 ≤ piCharacter W := by
  let U : Set ContinuumCube := {f | f 0 ≠ base 0}
  have hu : IsOpen U := isClosed_singleton.isOpen_compl.preimage
    (continuous_apply 0 : Continuous fun f : ContinuumCube ↦ f 0)
  have he : IsOpenEmbedding (fun x : U ↦ (WedgeAt.inl x.val : W)) := by
    refine IsOpenEmbedding.of_continuous_injective_isOpenMap
      (WedgeAt.continuous_inl.comp continuous_subtypeVal)
      (WedgeAt.inl_injective.comp Subtype.val_injective) ?_
    intro V hv
    rw [show (fun x : U ↦ (WedgeAt.inl x.val : W)) = WedgeAt.inl ∘ Subtype.val from rfl,
      image_comp]
    apply WedgeAt.isOpen_image_inl_of_notMem (hu.isOpenEmbedding_subtypeVal.isOpenMap _ hv)
    rintro ⟨x, _, hx⟩
    exact x.property (congrFun hx 0)
  refine le_trans ?_ (piCharacter_le_openEmbedding he)
  classical
  obtain ⟨a, _, ha⟩ := infinite_univ.exists_notMem_finite (finite_singleton (base 0))
  obtain ⟨b, _, hb⟩ := infinite_univ.exists_notMem_finite ((finite_singleton (base 0)).insert a)
  have hab : a ≠ b := fun h ↦ hb (Or.inl h.symm)
  let x : U := ⟨fun _ ↦ a, ha⟩
  have hm : ∀ z : U, ∀ i, ∃ w : U, w.val i = b ∧ ∀ j, j ≠ i → w.val j = z.val j := by
    intro z i
    refine ⟨⟨Function.update z.val i b, ?_⟩, Function.update_self _ _ _,
      fun _ h ↦ Function.update_of_ne h _ _⟩
    change Function.update z.val i b 0 ≠ base 0
    by_cases h : 0 = i
    · rw [h, Function.update_self, ← h]
      exact fun e ↦ hb (Or.inr e)
    rw [Function.update_of_ne h]
    exact z.property
  exact mk_unitInterval.ge.trans
    (coords_le IsInducing.subtypeVal x b (fun _ ↦ hab) hm).2.1

theorem piCharacter_le : 𝔠 ≤ piCharacter OpenNatIndiscreteLoopCube := by
  refine le_trans ?_ (piCharacter_le_openEmbedding OpenNatExtension.isOpenEmbedding_inl)
  rw [piCharacter_homeomorph IndiscreteLoopBlowUp.equivBlowUp]
  exact pi_wedge.trans (piCharacter_le_of_isOpenMap
    (PointBlowUp.isInducing_retract.isOpenMap
      (by rw [PointBlowUp.retract_surjective.range_eq]; exact isOpen_univ))
    PointBlowUp.continuous_retract PointBlowUp.retract_surjective)

assert_standard_axioms size
assert_standard_axioms weight_le
assert_standard_axioms piCharacter_le

end LoopCube

end TopologyByExample.Cardinals.Standard
