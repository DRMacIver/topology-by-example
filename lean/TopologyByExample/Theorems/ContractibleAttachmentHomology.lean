/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Homology after attaching a contractible open set

If an open cover consists of two sets and the second set and the overlap
are contractible, inclusion of the first set induces an isomorphism in
every degree. In the Mayer–Vietoris sequence the map from the overlap
to the second summand is invertible even in degree zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function

namespace TopologyByExample

universe u

variable (R : Type) [CommRing R] {Y : Type u} [TopologicalSpace Y]

private theorem contractible_map_bijective {X : Type u} [TopologicalSpace X]
    [ContractibleSpace X] [ContractibleSpace Y] (f : C(X, Y)) (n : ℕ) :
    Bijective (singularHomologyMap R f n) := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv X Y
  obtain ⟨y, h⟩ := id_nullhomotopic Y
  have he : f.Homotopic e.toFun :=
    (h.comp (.refl f)).trans (h.comp (.refl e.toFun)).symm
  rw [singularHomologyMap_congr_homotopic R he]
  exact (homotopyEquivSingularHomologyEquiv R e n).bijective

variable {A B : Set Y}

private theorem attachment_surjective (ha : IsOpen A) (hb : IsOpen B)
    (hc : A ∪ B = univ) [ContractibleSpace B] [ContractibleSpace (A ∩ B : Set Y)]
    (n : ℕ) : Surjective (mayerVietorisOut R A B n) := by
  cases n with
  | zero => exact mayerVietoris_surjective_zero R ha hb hc
  | succ n =>
    intro z
    apply (mayerVietoris_exact_right R ha hb hc n z).mp
    have h := (mayerVietoris_exact_left R ha hb hc n _).mpr ⟨z, rfl⟩
    apply (contractible_map_bijective R (mvInclUVToV A B) n).injective
    simpa only [mayerVietorisIn_apply, Prod.snd_zero, neg_eq_zero, map_zero] using
      congrArg Prod.snd h

/-- Including the first open set of a two-set cover induces an isomorphism on
homology when the second set and the intersection are contractible. -/
def homologyEquivOfContractibleAttachment (ha : IsOpen A) (hb : IsOpen B)
    (hc : A ∪ B = univ) [ContractibleSpace B] [ContractibleSpace (A ∩ B : Set Y)]
    (n : ℕ) : SingularHomology R A n ≃ₗ[R] SingularHomology R Y n := by
  have h := contractible_map_bijective R (mvInclUVToV A B) n
  refine LinearEquiv.ofBijective (singularHomologyMap R (mvInclUToX A) n).hom ⟨?_, ?_⟩
  · rw [injective_iff_map_eq_zero]
    intro a ha₀
    have hzero : mayerVietorisOut R A B n (a, 0) = 0 := by
      rw [mayerVietorisOut_apply, map_zero, add_zero]
      exact ha₀
    obtain ⟨t, ht⟩ := (mayerVietoris_exact_mid R ha hb hc n _).mp hzero
    have ht₀ : t = 0 := by
      apply h.injective
      simpa only [mayerVietorisIn_apply, neg_eq_zero, map_zero] using congrArg Prod.snd ht
    rw [ht₀, map_zero] at ht
    exact (congrArg Prod.fst ht).symm
  · intro z
    obtain ⟨⟨a, b⟩, hz⟩ := attachment_surjective R ha hb hc n z
    obtain ⟨t, rfl⟩ := h.surjective b
    have ht := (mayerVietoris_exact_mid R ha hb hc n _).mpr ⟨t, rfl⟩
    refine ⟨a + singularHomologyMap R (mvInclUVToU A B) n t, ?_⟩
    rw [mayerVietorisIn_apply, mayerVietorisOut_apply, map_neg, ← sub_eq_add_neg,
      sub_eq_zero] at ht
    rw [← hz, mayerVietorisOut_apply, map_add]
    exact congrArg (_ + ·) ht

/-- The equivalence is the map induced by the inclusion. -/
@[simp] theorem homologyEquivOfContractibleAttachment_apply (ha : IsOpen A) (hb : IsOpen B)
    (hc : A ∪ B = univ) [ContractibleSpace B] [ContractibleSpace (A ∩ B : Set Y)]
    (n : ℕ) (x : SingularHomology R A n) :
    homologyEquivOfContractibleAttachment R ha hb hc n x =
      singularHomologyMap R (mvInclUToX A) n x := by
  rfl

/-- Two disjoint contractible open sets can be attached successively if each
meets the original open set in a contractible set. -/
def homologyEquivOfTwoContractibleAttachments {C : Set Y}
    (ha : IsOpen A) (hb : IsOpen B) (hc : IsOpen C) (hd : Disjoint B C)
    (hcov : A ∪ B ∪ C = univ) [ContractibleSpace B] [ContractibleSpace C]
    [ContractibleSpace (A ∩ B : Set Y)] [ContractibleSpace (A ∩ C : Set Y)]
    (n : ℕ) : SingularHomology R A n ≃ₗ[R] SingularHomology R Y n := by
  let D := A ∪ B
  let f : D → Y := Subtype.val
  have e (S : Set Y) (hs : S ⊆ D) : (f ⁻¹' S) ≃ₜ S :=
    IsEmbedding.subtypeVal.homeomorphOfSubsetRange (by rwa [Subtype.range_val])
  have : ContractibleSpace (f ⁻¹' B) :=
    (e B subset_union_right).contractibleSpace_iff.mpr inferInstance
  have : ContractibleSpace (f ⁻¹' A ∩ f ⁻¹' B : Set D) :=
    (e (A ∩ B) (inter_subset_left.trans subset_union_left)).contractibleSpace_iff.mpr
      inferInstance
  have : ContractibleSpace (D ∩ C : Set Y) := by
    rw [show D = A ∪ B from rfl, union_inter_distrib_right, hd.inter_eq, union_empty]
    infer_instance
  have h : f ⁻¹' A ∪ f ⁻¹' B = univ := eq_univ_of_forall fun x ↦ x.property
  let a := homotopyEquivSingularHomologyEquiv R
    (e A subset_union_left).symm.toHomotopyEquiv n
  let b := homologyEquivOfContractibleAttachment R (ha.preimage continuous_subtypeVal)
    (hb.preimage continuous_subtypeVal) h n
  exact a.trans (b.trans (homologyEquivOfContractibleAttachment R (ha.union hb) hc hcov n))

end TopologyByExample
