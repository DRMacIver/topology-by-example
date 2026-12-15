/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardMixedProducts
public import TopologyByExample.Spaces.RigidContinuumCube
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The rigid continuum cube has countable π-weight

The compact attachment is a closed subspace of the product with a
Hilbert cube. The original continuum cube embeds in the base. Outside
the base, countably many closed metrizable fibres suffice to cover a
dense open set, so Baire's theorem gives countable π-weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open TopologicalSpace

/-- A dense union of countably many second-countable open subspaces
gives a countable π-base. -/
theorem piWeight_le_of_dense_countable_cover {X : Type} [TopologicalSpace X]
    (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n)) (hs : ∀ n, SecondCountableTopology (U n))
    (hd : Dense (⋃ n, U n)) : piWeight X ≤ ℵ₀ := by
  choose B hB hb using fun n ↦ (piWeight_le_iff le_rfl).mp
    ((piWeight_le_weight _).trans_eq (weight_eq_aleph0_iff.mpr (hs n)))
  let C (n : ℕ) := image (Subtype.val : U n → X) '' B n
  rw [piWeight_le_iff le_rfl]
  refine ⟨⋃ n, C n, ⟨?_, ?_⟩, (mk_iUnion_le _).trans ?_⟩
  · intro V hv
    obtain ⟨n, S, hm, rfl⟩ := mem_iUnion.mp hv
    exact ⟨(ho n).isOpenMap_subtypeVal _ ((hB n).1 S hm).1, ((hB n).1 S hm).2.image _⟩
  · intro V hv hn
    obtain ⟨x, hx, hx'⟩ := hd.inter_open_nonempty _ hv hn
    obtain ⟨n, hu⟩ := mem_iUnion.mp hx'
    obtain ⟨S, hS, hsub⟩ := (hB n).2 _ (hv.preimage continuous_subtypeVal) ⟨⟨x, hu⟩, hx⟩
    exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hS⟩, image_subset_iff.mpr hsub⟩
  exact (mul_le_mul' mk_nat.le (ciSup_le' fun n ↦ mk_image_le.trans (hb n))).trans_eq
    (mul_eq_self le_rfl)

namespace RigidCube

variable {K : Type} [TopologicalSpace K] {d : ℕ → K}

private def branch (d : ℕ → K) (n : ℕ) (z : RigidSubtree n) : RigidAttachment K d :=
  ⟨(d n, z.val), Or.inr ⟨n, rfl, z.property⟩⟩

private theorem continuous_branch (n : ℕ) : Continuous (branch d n) :=
  (continuous_const.prodMk continuous_subtypeVal).subtype_mk _

private theorem dense_off_base (hd : Dense (range d)) :
    Dense {x : RigidAttachment K d | x.val.2 ≠ 0} := by
  rw [dense_iff_inter_open]
  intro U ho ⟨z, hz⟩
  by_cases h : z.val.2 = 0
  · have hm : z.val.1 ∈ RigidAttachment.baseIncl ⁻¹' U := by
      have he : RigidAttachment.baseIncl (d := d) z.val.1 = z :=
        Subtype.ext (Prod.ext rfl h.symm)
      rw [mem_preimage, he]
      exact hz
    obtain ⟨_, ha, n, rfl⟩ := hd.inter_open_nonempty _
      (ho.preimage RigidAttachment.isClosedEmbedding_baseIncl.continuous) ⟨_, hm⟩
    let V := branch d n ⁻¹' U
    have hv : IsOpen V := ho.preimage (continuous_branch _)
    have hr : RigidSubtree.root n ∈ V := ha
    obtain ⟨y, hy, hn⟩ : ∃ y ∈ V, y ≠ RigidSubtree.root n := by
      by_contra! he
      have hs : V = {RigidSubtree.root n} :=
        Subset.antisymm (fun y hy ↦ he y hy) (singleton_subset_iff.mpr hr)
      have hall := (show IsClopen V from ⟨hs.symm ▸ isClosed_singleton, hv⟩).eq_univ ⟨_, hr⟩
      obtain ⟨w, hw⟩ := exists_ne (RigidSubtree.root n)
      exact hw (he w (hall.symm ▸ mem_univ _))
    exact ⟨_, hy, fun h ↦ hn (Subtype.ext h)⟩
  exact ⟨z, hz, h⟩

/-- The fibres over the countable attaching set contain a dense open set. -/
theorem piWeight_attachment [T2Space K] [CompactSpace K] (hd : Dense (range d)) :
    piWeight (RigidAttachment K d) ≤ ℵ₀ := by
  have : CompactSpace (RigidAttachment K d) := RigidAttachment.compactSpace
  let F (n : ℕ) := {x : RigidAttachment K d | x.val.1 = d n}
  have hc (n : ℕ) : IsClosed (F n) :=
    isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  have ho : IsOpen {x : RigidAttachment K d | x.val.2 ≠ 0} :=
    (isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const).isOpen_compl
  have hu : {x : RigidAttachment K d | x.val.2 ≠ 0} ⊆ ⋃ n, F n := by
    intro x hx
    obtain ⟨n, hn, _⟩ := x.property.resolve_left hx
    exact mem_iUnion.mpr ⟨n, hn⟩
  refine piWeight_le_of_dense_countable_cover (fun n ↦ interior (F n))
    (fun _ ↦ isOpen_interior) ?_ (ho.isGδ.dense_iUnion_interior_of_closed (dense_off_base hd) hc hu)
  intro n
  let f : interior (F n) → ℕ → unitInterval := fun x ↦ x.val.val.2
  let g (t : ℕ → unitInterval) := (d n, t)
  have he : g ∘ f = (fun x : interior (F n) ↦ x.val.val) :=
    funext fun x ↦ Prod.ext (show x.val.val.1 = d n from interior_subset x.property).symm rfl
  have hi : IsInducing f := by
    apply IsInducing.of_comp (g := g)
      (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      (continuous_const.prodMk continuous_id)
    change IsInducing (g ∘ f)
    rw [he]
    exact (IsInducing.subtypeVal (t := {x | RigidAttachmentsConstruction.IsRigidAttachmentPoint
      d x})).comp (IsInducing.subtypeVal (t := interior (F n)))
  exact hi.secondCountableTopology

open Spaces.RigidContinuumCube

theorem piWeight_le : piWeight Space ≤ ℵ₀ :=
  piWeight_attachment continuumCubeProdDenseSeq_dense

private theorem embed : ∃ f : ContinuumCube → Space, IsEmbedding f := by
  have he : IsEmbedding (fun x : ContinuumCube ↦ (x, (0 : unitInterval))) :=
    IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id
  exact ⟨_, RigidAttachment.isClosedEmbedding_baseIncl.isEmbedding.comp he⟩

theorem weight_le : weight Space ≤ 𝔠 := by
  refine (weight_subtype_le {x | RigidAttachmentsConstruction.IsRigidAttachmentPoint
    continuumCubeProdDenseSeq x}).trans ?_
  rw [weight_prod, weight_prod]
  exact max_le (max_le continuumCube_weight
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum))
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum)

theorem size : #Space = 2 ^ 𝔠 := by
  obtain ⟨_, he⟩ := embed
  exact le_antisymm ((mk_le_card Space).trans
    ((card_le_two_pow_weight _).trans (power_le_power_left two_ne_zero weight_le)))
    (ContinuumCube.cardinality.ge.trans (mk_le_of_injective he.injective))

theorem spread_lower : 𝔠 ≤ spread Space := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_spread.trans (spread_le_of_isEmbedding he)

theorem tightness_lower : 𝔠 ≤ tightness Space := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_tightness.trans (tightness_le_of_isEmbedding he)

theorem pseudocharacter_lower : 𝔠 ≤ pseudocharacter Space := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_pseudocharacter.trans
    (pseudocharacter_le_injection he.continuous he.injective)

assert_standard_axioms size
assert_standard_axioms piWeight_attachment

end RigidCube

end TopologyByExample.Cardinals.Standard
