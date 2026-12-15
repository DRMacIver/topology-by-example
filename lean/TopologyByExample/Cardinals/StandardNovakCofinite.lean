/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardNovakDouble
public import TopologyByExample.Cardinals.StandardNovakExtent
import all TopologyByExample.Spaces.NovakCofiniteExtension
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Novák's space with a cofinite extension

The old copy is closed and the cofinite points influence every nonempty
open set. To form a base, choose an old basic open or the empty set and
a finite list of cofinite points to omit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

/-- Extend each open set by the complement of the closed subspace. -/
theorem lindelofDegree_le_closedEmbedding {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsClosedEmbedding f) :
    lindelofDegree X ≤ lindelofDegree Y := by
  rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree Y)]
  intro B ho hb
  by_cases hn : B.Nonempty
  · let V := fun b : B ↦ (f '' b.valᶜ)ᶜ
    have hopen (b : B) : IsOpen (V b) :=
      (hf.isClosedMap _ (ho _ b.property).isClosed_compl).isOpen_compl
    have hcov : (⋃ b, V b) = Set.univ := by
      refine eq_univ_iff_forall.mpr fun y ↦ ?_
      by_cases hy : y ∈ range f
      · obtain ⟨x, rfl⟩ := hy
        obtain ⟨b, hB, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ B by rw [hb]; trivial)
        refine mem_iUnion.mpr ⟨⟨b, hB⟩, ?_⟩
        rintro ⟨z, hz, he⟩
        exact hz (hf.injective he ▸ hx)
      obtain ⟨b, hB⟩ := hn
      exact mem_iUnion.mpr ⟨⟨b, hB⟩, fun he ↦ hy (image_subset_range _ _ he)⟩
    obtain ⟨s, hs, hc⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl hopen hcov
    rw [lift_id, lift_id] at hs
    refine ⟨Subtype.val '' s, ?_, mk_image_le.trans hs, eq_univ_iff_forall.mpr fun x ↦ ?_⟩
    · rintro _ ⟨b, _, rfl⟩
      exact b.property
    obtain ⟨b, hB, hx⟩ := mem_iUnion₂.mp
      (show f x ∈ ⋃ b ∈ s, V b by rw [hc]; trivial)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hB,
      by_contra fun he ↦ hx (mem_image_of_mem _ he)⟩
  exact ⟨B, Subset.refl _, (le_aleph0_iff_set_countable.mpr
    (not_nonempty_iff_eq_empty.mp hn ▸ countable_empty)).trans (aleph0_le_lindelofDegree Y), hb⟩

open Spaces.NovakCofiniteExtension

private theorem mk_A : #A = 𝔠 := (mk_congr CofiniteTopology.of.symm).trans mk_real

theorem novakCofinite_size : #Space = 2 ^ 𝔠 := by
  change #(NovakSpace.Carrier ⊕ A) = _
  rw [mk_sum, lift_id, lift_id, NovakSpace.cardinal_carrier, NovakAccumulation.κ, mk_A]
  exact add_eq_left (aleph0_le_continuum.trans (cantor _).le) (cantor _).le

theorem novakCofinite_spread : 𝔠 ≤ spread Space :=
  novak_spread.trans (spread_le_of_isEmbedding cofiniteExtension_embedding.isEmbedding)

theorem novakCofinite_tightness : 𝔠 ≤ tightness Space :=
  novak_tightness.trans (tightness_le_of_isEmbedding cofiniteExtension_embedding.isEmbedding)

theorem novakCofinite_lindelofDegree : 𝔠 ≤ lindelofDegree Space :=
  novak_lindelofDegree.trans (lindelofDegree_le_closedEmbedding cofiniteExtension_embedding)

theorem novakCofinite_pseudocharacter : 𝔠 ≤ pseudocharacter Space :=
  novak_pseudocharacter.trans (pseudocharacter_le_of_injective
    cofiniteExtension_embedding.continuous cofiniteExtension_embedding.injective)

theorem novakCofinite_piCharacter : 𝔠 ≤ piCharacter Space := by
  let x : Space := base (novakNat 0)
  have hk := aleph0_le_piCharacter Space
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff hk).mp le_rfl x
  let F := fun b : B ↦ (extra ⁻¹' b.val)ᶜ
  have hf (b : B) : (F b).Finite := (ho _ b.property).1.2 (ho _ b.property).2
  have hs : (Set.univ : Set A) ⊆ ⋃ b, F b := by
    intro a _
    have hx : x ∈ ({extra a} : Set Space)ᶜ := by
      intro h
      cases (show (Sum.inl (novakNat 0) : NovakSpace.Carrier ⊕ A) = Sum.inr a from h)
    obtain ⟨b, hB, hs⟩ := hr _ isClosed_singleton.isOpen_compl hx
    exact mem_iUnion.mpr ⟨⟨b, hB⟩, fun h ↦ hs h rfl⟩
  rw [← mk_A, ← mk_univ]
  exact (mk_le_mk_of_subset hs).trans ((mk_iUnion_le F).trans
    ((mul_le_mul' hb (ciSup_le' fun b ↦
      (le_aleph0_iff_set_countable.mpr (hf b).countable).trans hk)).trans_eq (mul_eq_self hk)))

private abbrev Old := NovakSpace.Carrier

private def basic (U : Set Old) (F : Finset A) : Set Space :=
  base '' U ∪ extra '' (F : Set A)ᶜ

private theorem open_basic {U : Set Old} (ho : IsOpen U) (F : Finset A) :
    IsOpen (basic U F) := by
  constructor
  · change IsOpen ((Sum.inl : Old → Old ⊕ A) ⁻¹' (Sum.inl '' U ∪ Sum.inr '' (F : Set A)ᶜ))
    rwa [preimage_union, preimage_inl_image_inr, preimage_image_eq _ Sum.inl_injective, union_empty]
  intro _
  change ((Sum.inr : A → Old ⊕ A) ⁻¹' (Sum.inl '' U ∪ Sum.inr '' (F : Set A)ᶜ))ᶜ.Finite
  rw [preimage_union, preimage_inr_image_inl, preimage_image_eq _ Sum.inr_injective,
    empty_union, compl_compl]
  exact F.finite_toSet

theorem novakCofinite_weight : weight Space ≤ 𝔠 := by
  classical
  obtain ⟨B, hb, hcnt⟩ := (weight_le_iff aleph0_le_continuum).mp novak_weight
  let C := insert ∅ B
  have hC : #C ≤ 𝔠 := mk_insert_le.trans
    ((add_le_add hcnt (one_lt_aleph0.le.trans aleph0_le_continuum)).trans_eq
      (add_eq_self aleph0_le_continuum))
  let V := fun p : C × Finset A ↦ basic p.1.val p.2
  refine (weight_le_iff aleph0_le_continuum).mpr
    ⟨range V, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    apply open_basic
    exact p.1.property.elim (fun h ↦ h.symm ▸ isOpen_empty) hb.isOpen
  · intro x U hx hu
    have hf := hu.2 ⟨x, hx⟩
    have he : (↑hf.toFinset : Set A)ᶜ = extra ⁻¹' U := by rw [hf.coe_toFinset, compl_compl]
    have hs (b : C) (h : b.val ⊆ base ⁻¹' U) : V (b, hf.toFinset) ⊆ U :=
      union_subset (image_subset_iff.mpr h) (image_subset_iff.mpr he.subset)
    rcases x with y|a
    · obtain ⟨b, hB, hy, ht⟩ := hb.exists_subset_of_mem_open
        (show y ∈ base ⁻¹' U from hx) hu.1
      let c : C := ⟨b, mem_insert_of_mem _ hB⟩
      exact ⟨_, mem_range_self (c, hf.toFinset), Or.inl (mem_image_of_mem _ hy), hs c ht⟩
    let c : C := ⟨∅, mem_insert _ _⟩
    exact ⟨_, mem_range_self (c, hf.toFinset),
      Or.inr (mem_image_of_mem extra (he.ge (show a ∈ extra ⁻¹' U from hx))), hs c (empty_subset _)⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hC ((mk_finset_le_max_aleph0 A).trans
    (max_le aleph0_le_continuum mk_A.le))).trans_eq (mul_eq_self aleph0_le_continuum)

assert_standard_axioms novakCofinite_weight
assert_standard_axioms novakCofinite_piCharacter
assert_standard_axioms novakCofinite_lindelofDegree

end TopologyByExample.Cardinals.Standard
