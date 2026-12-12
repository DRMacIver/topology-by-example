/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# Heredity from Gδ subspaces

A countable family of disjoint closed pairs in a subspace extends to a countable family of
disjoint closed pairs in a larger Gδ subspace. To obtain the larger subspace, remove the
intersections of the ambient closures of the two members of each pair.

This proves the Gδ-heredity criteria for weak infinite-dimensionality and for w-m-C spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.CoverTests

open Opit2Ch57To70

variable {X : Type} [TopologicalSpace X]

private def extendClosed {S G : Set X} (F : Set S) : Set G :=
  (Subtype.val : G → X) ⁻¹' closure ((Subtype.val : S → X) '' F)

private theorem isClosed_extendClosed {S G : Set X} (F : Set S) :
    IsClosed (extendClosed (G := G) F) :=
  isClosed_closure.preimage continuous_subtypeVal

private theorem preimage_extendClosed {S G : Set X} (hSG : S ⊆ G) {F : Set S}
    (hF : IsClosed F) : (inclusion hSG) ⁻¹' extendClosed F = F :=
  (IsEmbedding.subtypeVal.closure_eq_preimage_closure_image F).symm.trans hF.closure_eq

private theorem exists_gdelta_separating_pairs {S : Set X} {ι : Type} [Countable ι]
    (A B : ι → Set S)
    (hAB : ∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) :
    ∃ G : Set X, IsGδ G ∧ S ⊆ G ∧ ∀ i, Disjoint (extendClosed (G := G) (A i))
      (extendClosed (G := G) (B i)) := by
  let C (F : Set S) : Set X := closure (Subtype.val '' F)
  let G := ⋂ i, (C (A i) ∩ C (B i))ᶜ
  refine ⟨G, IsGδ.iInter_of_isOpen (fun _ ↦ (isClosed_closure.inter isClosed_closure).isOpen_compl),
    ?_, ?_⟩
  · intro x hx
    refine mem_iInter.mpr fun i hmem ↦ ?_
    obtain ⟨ha, hb, hd⟩ := hAB i
    have hxA : (⟨x, hx⟩ : S) ∈ A i :=
      ha.closure_eq ▸ (IsEmbedding.subtypeVal.closure_eq_preimage_closure_image (A i)).symm ▸ hmem.1
    have hxB : (⟨x, hx⟩ : S) ∈ B i :=
      hb.closure_eq ▸ (IsEmbedding.subtypeVal.closure_eq_preimage_closure_image (B i)).symm ▸ hmem.2
    exact Set.disjoint_left.mp hd hxA hxB
  · intro i
    exact Set.disjoint_left.mpr fun x hxA hxB ↦ (mem_iInter.mp x.property i) ⟨hxA, hxB⟩

/-- TBE-OP-4489. Weak infinite-dimensionality of every Gδ subspace implies the same property
for every subspace. -/
theorem tbe_op_4489 : QagtPartQ1.FedorchukGDeltaWidImpliesHereditarilyWid := by
  intro X _ _ _ H S A B hAB
  obtain ⟨G, hG, hSG, hd⟩ := exists_gdelta_separating_pairs A B hAB
  let e := inclusion hSG
  obtain ⟨U, V, hUV, hcov⟩ := H G hG (fun n ↦ extendClosed (A n)) (fun n ↦ extendClosed (B n))
    (fun n ↦ ⟨isClosed_extendClosed (A n), isClosed_extendClosed (B n), hd n⟩)
  refine ⟨fun n ↦ e ⁻¹' U n, fun n ↦ e ⁻¹' V n, ?_, ?_⟩
  · intro n
    obtain ⟨hu, hv, huv, ha, hb⟩ := hUV n
    refine ⟨hu.preimage (continuous_inclusion hSG), hv.preimage (continuous_inclusion hSG),
      huv.preimage e, ?_, ?_⟩
    · simpa only [e, preimage_extendClosed hSG (hAB n).1] using preimage_mono (f := e) ha
    · simpa only [e, preimage_extendClosed hSG (hAB n).2.1] using preimage_mono (f := e) hb
  · apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    apply eq_empty_iff_forall_notMem.mp hcov (e x)
    exact mem_iInter.mpr fun n ↦ mem_iInter.mp hx n

/-- TBE-OP-4678. In a hereditarily normal T₁ space, the w-m-C property is hereditary
if it holds for each Gδ subspace. -/
theorem tbe_op_4678 : FedorchukGDeltaHereditaryWeakMC := by
  classical
  intro m _ X _ hcn ht H S
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro Φ hΦ hess
  have (n : ℕ) : Finite (Φ n) := (hΦ n).2.2.1.to_subtype
  let I := Σ n : ℕ, {p : Φ n × Φ n // p.1 ≠ p.2}
  let A (i : I) : Set S := i.2.val.1.val
  let B (i : I) : Set S := i.2.val.2.val
  have hAB (i : I) : IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i) := by
    refine ⟨(hΦ i.1).1 _ i.2.val.1.property, (hΦ i.1).1 _ i.2.val.2.property, ?_⟩
    exact (hΦ i.1).2.1 i.2.val.1.property i.2.val.2.property
      (fun he ↦ i.2.property (Subtype.ext he))
  obtain ⟨G, hG, hSG, hd⟩ := exists_gdelta_separating_pairs A B hAB
  let e := inclusion hSG
  let c : Set S → Set G := extendClosed
  let Ψ (n : ℕ) : Set (Set G) := c '' Φ n
  have hΨ (n : ℕ) : (∀ F ∈ Ψ n, IsClosed F) ∧ (Ψ n).PairwiseDisjoint id ∧
      (Ψ n).Finite ∧ (Ψ n).ncard ≤ m := by
    refine ⟨?_, ?_, (hΦ n).2.2.1.image c, (ncard_image_le (hΦ n).2.2.1).trans (hΦ n).2.2.2⟩
    · rintro _ ⟨F, _, rfl⟩
      exact isClosed_extendClosed F
    · rintro _ ⟨F, hF, rfl⟩ _ ⟨K, hK, rfl⟩ hne
      exact hd ⟨n, ⟨(⟨F, hF⟩, ⟨K, hK⟩), fun he ↦ hne (congrArg (c ∘ Subtype.val) he)⟩⟩
  have hΨne : ∃ n, (Ψ n).Nonempty := by
    obtain ⟨n, hn⟩ := hess.1
    exact ⟨n, hn.image c⟩
  have hex : ∃ O : ℕ → Set G → Set G,
      (∀ n, (∀ F ∈ Ψ n, IsOpen (O n F) ∧ F ⊆ O n F) ∧ (Ψ n).PairwiseDisjoint (O n)) ∧
      ⋃ n, ⋃ F ∈ Ψ n, O n F = univ := by
    by_contra hno
    exact (H G hG).2.2 Ψ hΨ ⟨hΨne, hno⟩
  obtain ⟨O, hO, hcov⟩ := hex
  apply hess.2
  refine ⟨fun n F ↦ e ⁻¹' O n (c F), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · intro F hF
    have ho := (hO n).1 _ (mem_image_of_mem c hF)
    refine ⟨ho.1.preimage (continuous_inclusion hSG), ?_⟩
    simpa only [e, c, preimage_extendClosed hSG ((hΦ n).1 F hF)] using
      preimage_mono (f := e) ho.2
  · intro F hF K hK hne
    have hne' : c F ≠ c K := by
      intro he
      apply hne
      rw [← preimage_extendClosed hSG ((hΦ n).1 F hF),
        ← preimage_extendClosed hSG ((hΦ n).1 K hK)]
      exact congrArg (fun W ↦ e ⁻¹' W) he
    exact ((hO n).2 (mem_image_of_mem c hF) (mem_image_of_mem c hK) hne').preimage e
  · apply eq_univ_of_forall
    intro x
    have hx : e x ∈ ⋃ n, ⋃ F ∈ Ψ n, O n F := hcov ▸ mem_univ _
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨_, ⟨F, hF, rfl⟩, hxF⟩ := mem_iUnion₂.mp hn
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨F, hF, hxF⟩⟩

/-- A disjoint expansion for a sequence with prescribed row sizes. Indices are
retained even when several closed sets in one row are empty. -/
def ExpandsIndexed (k : ℕ → ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ F : ∀ n, Fin (k n) → Set X, (∀ n i, IsClosed (F n i)) →
    (∀ n, Pairwise fun i j ↦ Disjoint (F n i) (F n j)) →
    ∃ O : ∀ n, Fin (k n) → Set X, (∀ n i, IsOpen (O n i) ∧ F n i ⊆ O n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (O n i) (O n j)) ∧
      ∀ x, ∃ n i, x ∈ O n i

/-- The same heredity statement holds for the indexed closed systems in Fedorchuk's
Definition 1.12. It works for each sequence of row sizes separately. -/
theorem expandsIndexed_of_gdelta (k : ℕ → ℕ)
    (h : ∀ G : Set X, IsGδ G → ExpandsIndexed k G) (S : Set X) : ExpandsIndexed k S := by
  intro F hf hd
  let I := Σ n : ℕ, {p : Fin (k n) × Fin (k n) // p.1 ≠ p.2}
  let A (i : I) := F i.1 i.2.val.1
  let B (i : I) := F i.1 i.2.val.2
  obtain ⟨G, hg, hsg, hd'⟩ := exists_gdelta_separating_pairs A B fun i ↦
    ⟨hf _ _, hf _ _, hd _ i.2.property⟩
  obtain ⟨O, ho, hdis, hc⟩ := h G hg (fun n i ↦ extendClosed (F n i))
    (fun _ _ ↦ isClosed_extendClosed _)
    (fun n i j hij ↦ hd' ⟨n, ⟨(i, j), hij⟩⟩)
  refine ⟨fun n i ↦ inclusion hsg ⁻¹' O n i, ?_,
    fun n _ _ hij ↦ (hdis n hij).preimage _, fun x ↦ hc (inclusion hsg x)⟩
  intro n i
  refine ⟨(ho n i).1.preimage (continuous_inclusion hsg), ?_⟩
  simpa only [preimage_extendClosed hsg (hf n i)] using
    preimage_mono (f := inclusion hsg) (ho n i).2

end TopologyByExample.OpenProblems.CoverTests
