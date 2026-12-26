/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider
import all TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider

/-!
# Finitary clopen families

The clopen partition argument in Tall's reflection method for locally compact
normal spaces. Finitary dependence gives clopen unions along chains. Induct
on the cardinality of the index set, keeping closed embeddings as parameters.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics


variable {I X : Type} [TopologicalSpace X]

/-- A closed subspace of a finitary clopen hull is paracompact when countably
generated hulls are Lindelöf and the subspace is regular. -/
theorem paracompact_of_finitary (F : Set I → Set X) (hm : Monotone F)
    (hc : ∀ A, IsClopen (F A)) (hl : ∀ A : Set I, A.Countable → IsLindelof (F A))
    (hf : ∀ A, ∀ x ∈ F A, ∃ s ⊆ A, s.Finite ∧ x ∈ F s)
    (A : Set I) {Y : Type} [TopologicalSpace Y] [RegularSpace Y]
    {e : Y → X} (he : IsClosedEmbedding e) (hr : range e ⊆ F A) : ParacompactSpace Y := by
  classical
  suffices ∀ κ : Cardinal.{0}, ∀ B : Set I, #B ≤ κ → ∀ (Z : Type) [TopologicalSpace Z]
      [RegularSpace Z] (g : Z → X), IsClosedEmbedding g → range g ⊆ F B → ParacompactSpace Z
    from this _ A le_rfl Y e he hr
  intro κ
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    intro B hb Z _ _ g hg hz
    by_cases hκ : κ ≤ ℵ₀
    · have : LindelofSpace Z := by
        rw [← isLindelof_univ_iff, hg.isInducing.isLindelof_iff, image_univ]
        exact (hl B (le_aleph0_iff_set_countable.mp (hb.trans hκ))).of_isClosed_subset
          hg.isClosed_range hz
      exact paracompactSpace_of_regularSpace_of_lindelofSpace
    have hk := lt_of_not_ge hκ
    let J := κ.ord.ToType
    obtain ⟨f⟩ := (Cardinal.le_def _ _).mp (hb.trans (mk_ord_toType κ).symm.le)
    let D (a : J) : Set I := Subtype.val '' (f ⁻¹' Iic a)
    have hd (a : J) : #(D a) < κ :=
      (mk_image_le.trans (mk_preimage_of_injective f _ f.injective)).trans_lt
        (mk_Iic_ord_lt hk.le a)
    have mono : Monotone D :=
      fun _ _ h ↦ image_mono (preimage_mono (Iic_subset_Iic.mpr h))
    have chain (S : Set J) (hs : S.Nonempty) : (⋃ a ∈ S, F (D a)) = F (⋃ a ∈ S, D a) := by
      refine Subset.antisymm (iUnion₂_subset fun a ha ↦ hm (fun _ h ↦
        mem_iUnion₂.mpr ⟨a, ha, h⟩)) ?_
      intro x hx
      obtain ⟨s, hsub, hfin, hx⟩ := hf _ x hx
      choose u hu hsu using fun i : s ↦ mem_iUnion₂.mp (hsub i.property)
      have : ∃ a ∈ S, ∀ i : s, u i ≤ a := by
        rcases s.eq_empty_or_nonempty with hem | hne
        · obtain ⟨a, ha⟩ := hs
          exact ⟨a, ha, fun i ↦ (hem.subset i.property).elim⟩
        have := hfin.to_subtype
        obtain ⟨i, -, hi⟩ := Set.exists_max_image Set.univ u finite_univ
          ⟨⟨_, hne.choose_spec⟩, mem_univ _⟩
        exact ⟨u i, hu i, fun j ↦ hi j (mem_univ _)⟩
      obtain ⟨a, ha, h⟩ := this
      exact mem_iUnion₂.mpr ⟨a, ha, hm (show s ⊆ D a from fun i hi ↦
        mono (h ⟨i, hi⟩) (hsu ⟨i, hi⟩)) hx⟩
    let U (a : J) := ⋃ b ∈ Iio a, F (D b)
    have hu (a : J) : IsClopen (U a) := by
      unfold U
      rcases (Iio a).eq_empty_or_nonempty with h | h
      · simp only [h, mem_empty_iff_false, iUnion_of_empty, iUnion_empty]
        exact isClopen_empty
      rw [chain _ h]
      exact hc _
    let P (a : J) := g ⁻¹' (F (D a) \ U a)
    have hp (a : J) : IsClopen (P a) := ((hc _).diff (hu a)).preimage hg.continuous
    have hdis : Pairwise fun i j ↦ Disjoint (P i) (P j) := by
      intro i j h
      apply disjoint_left.mpr
      intro z hi hj
      rcases lt_or_gt_of_ne h with h | h
      · exact hj.2 (mem_iUnion₂.mpr ⟨i, h, hi.1⟩)
      exact hi.2 (mem_iUnion₂.mpr ⟨j, h, hj.1⟩)
    have hcov : ⋃ a, P a = Set.univ := by
      apply eq_univ_of_forall
      intro z
      have : Nonempty J :=
        mk_ne_zero_iff.mp ((mk_ord_toType κ).trans_ne (aleph0_pos.trans hk).ne')
      have hsub : B ⊆ ⋃ a ∈ (Set.univ : Set J), D a :=
        fun i hi ↦ mem_iUnion₂.mpr ⟨f ⟨i, hi⟩, mem_univ _, ⟨i, hi⟩, by
          exact le_refl (f ⟨i, hi⟩), rfl⟩
      have hmem := hm hsub (hz (mem_range_self z))
      rw [← chain _ univ_nonempty] at hmem
      obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hmem
      have hn : {a | g z ∈ F (D a)}.Nonempty := ⟨i, hi⟩
      refine mem_iUnion.mpr ⟨wellFounded_lt.min _ hn, wellFounded_lt.min_mem _ hn, ?_⟩
      intro h
      obtain ⟨b, hb, h⟩ := mem_iUnion₂.mp h
      exact wellFounded_lt.not_lt_min {a | g z ∈ F (D a)} h hb
    refine paracompactSpace_of_clopen_paracompact_partition hp hdis hcov fun a ↦
      ih _ (hd a) _ le_rfl _ _ (hg.comp (hp a).isClosed.isClosedEmbedding_subtypeVal) ?_
    rintro _ ⟨z, rfl⟩
    exact z.property.1

end TopologyByExample.TightReflection
