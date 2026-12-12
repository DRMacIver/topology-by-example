/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0587.Limits
public import TopologyByExample.OpenProblems.Solutions.TbeOp0587.Weight

/-!
# Normality and bicommutativity of marked compact sets

For a continuous map of compacta the range is detected on the compact coordinates alone.
All the marks lift because they belong to every compact coordinate. For a square one
intersects two preimages in each coordinate and lifts the marks through the characteristic
map. This works even for diagrams whose individual arrows are not onto.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function

open Opit2Ch57To70

section

variable {D X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem act_id (D X : Type) [TopologicalSpace X] : act D (id : X → X) = id := by
  funext z
  refine Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))
  · exact (act_sets continuous_id z d).trans (NonemptyCompacts.map_id _)
  · exact act_marks continuous_id z n

private theorem act_injective (D : Type) (hf : IsEmbedding f) : Injective (act D f) := by
  intro z w h
  refine Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))
  · apply NonemptyCompacts.map_injective hf.continuous hf.injective
    rw [← act_sets hf.continuous, ← act_sets hf.continuous, h]
  · apply hf.injective
    rw [← act_marks hf.continuous, ← act_marks hf.continuous, h]

private theorem mem_range_act [Nonempty D] [CompactSpace X] [T2Space Y]
    (hf : Continuous f) (w : Obj D Y) :
    w ∈ range (act D f) ↔ ∀ d, (w.val.1 d : Set Y) ⊆ range f := by
  constructor
  · rintro ⟨z, rfl⟩ d
    rw [act_sets hf, NonemptyCompacts.coe_map]
    exact image_subset_range _ _
  · intro h
    obtain ⟨d₀⟩ := ‹Nonempty D›
    choose x hx using fun n ↦ h d₀ (w.property d₀ n)
    have hm (d : D) (n : ℕ) : x n ∈ f ⁻¹' (w.val.1 d : Set Y) := by
      rw [Set.mem_preimage, hx n]
      exact w.property d n
    let K (d : D) : NonemptyCompacts X :=
      { carrier := f ⁻¹' (w.val.1 d : Set Y)
        isCompact' := ((w.val.1 d).isCompact.isClosed.preimage hf).isCompact
        nonempty' := ⟨x 0, hm d 0⟩ }
    let z : Obj D X := ⟨(K, x), hm⟩
    refine ⟨z, Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))⟩
    · rw [act_sets hf]
      exact NonemptyCompacts.ext (image_preimage_eq_of_subset (h d))
    · exact (act_marks hf z n).trans (hx n)

private theorem mem_range_inclusion [Nonempty D] [CompactSpace X] [T2Space X]
    {A : Set X} (hA : IsClosed A) (w : Obj D X) :
    w ∈ range (act D (Subtype.val : A → X)) ↔ ∀ d, (w.val.1 d : Set X) ⊆ A := by
  have := hA.isClosedEmbedding_subtypeVal.compactSpace
  have he : range (Subtype.val : A → X) = A := by ext; simp
  rw [mem_range_act continuous_subtypeVal, he]

end

/-- The functor of a finite nonempty family of compact sets sharing a sequence of marks
is normal in Shchepin's sense. -/
theorem isNormal (D : Type) [Finite D] [Nonempty D] :
    IsNormalCompFunctor (Obj D) (fun _ _ ↦ inferInstance) (@act D) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro X _ _ _
    exact ⟨compactSpace_obj D X, inferInstance⟩
  · intro X Y _ _ _ _ _ _ f hf
    exact continuous_act D hf
  · intro X _ _ _
    exact act_id D X
  · intro X Y Z _ _ _ _ _ _ _ _ _ f g hf hg
    exact act_comp D hf hg
  · intro X Y _ _ _ _ _ _ f hf
    have := compactSpace_obj D X
    exact ((continuous_act D hf.continuous).isClosedEmbedding (act_injective D hf)).isEmbedding
  · intro X Y _ _ _ _ _ _ f hf hs w
    exact (mem_range_act hf w).mpr (fun _ y _ ↦ hs y)
  · intro X _ _ _ _
    exact topWeight_obj D X
  · intro X _ _ _
    refine ⟨fun _ ↦ inferInstance, ?_, ?_⟩
    · intro _
      exact ⟨fun z ↦ isEmptyElim (z.val.2 0)⟩
    · rintro ⟨x⟩
      exact ⟨⟨(fun _ ↦ {x}, fun _ ↦ x), fun _ _ ↦ by simp⟩⟩
  · intro X _ _ _ ι A hA
    ext w
    rw [mem_range_inclusion (isClosed_iInter hA), mem_iInter]
    constructor
    · intro h i
      exact (mem_range_inclusion (hA i) w).mpr fun d ↦
        (h d).trans (iInter_subset A i)
    · intro h d
      exact subset_iInter fun i ↦ (mem_range_inclusion (hA i) w).mp (h i) d
  · intro X Y _ _ _ _ _ _ f A hf hA
    ext w
    rw [mem_range_inclusion (hA.preimage hf), mem_preimage, mem_range_inclusion hA]
    simp only [act_sets hf, NonemptyCompacts.coe_map, image_subset_iff]
  · intro I _ hI X _ hX p hp _ hc
    have : ∀ i, CompactSpace (X i) := fun i ↦ (hX i).1
    have : ∀ i, T2Space (X i) := fun i ↦ (hX i).2
    exact preserves_limits hI hp hc D

/-- Tuples over matching sides of a bicommutative square lift simultaneously. -/
theorem isBicommutative (D : Type) : IsBicommutativeFunctor (Obj D) (@act D) := by
  intro X Y Z T _ _ _ _ _ _ _ _ _ _ _ _ f g h u hf hg hh hu _ hs y z he
  have hmarks (n : ℕ) : h (y.val.2 n) = u (z.val.2 n) := by
    rw [← act_marks hh, ← act_marks hu, he]
  choose x hx using fun n ↦ hs _ _ (hmarks n)
  have hsets (d : D) : h '' (y.val.1 d : Set Y) = u '' (z.val.1 d : Set Z) := by
    have eq := congrArg (fun w : Obj D T ↦ w.val.1 d) he
    simp only [act_sets hh, act_sets hu] at eq
    exact congrArg (fun K : NonemptyCompacts T ↦ (K : Set T)) eq
  let E (d : D) := f ⁻¹' (y.val.1 d : Set Y) ∩ g ⁻¹' (z.val.1 d : Set Z)
  have hE (d : D) (n : ℕ) : x n ∈ E d := by
    simp only [E, mem_inter_iff, mem_preimage, (hx n).1, (hx n).2]
    exact ⟨y.property d n, z.property d n⟩
  let K (d : D) : NonemptyCompacts X :=
    { carrier := E d
      isCompact' := (((y.val.1 d).isCompact.isClosed.preimage hf).inter
        ((z.val.1 d).isCompact.isClosed.preimage hg)).isCompact
      nonempty' := ⟨x 0, hE d 0⟩ }
  let w : Obj D X := ⟨(K, x), hE⟩
  refine ⟨w, Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_)),
    Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))⟩
  · rw [act_sets hf]
    apply NonemptyCompacts.ext
    change f '' E d = (y.val.1 d : Set Y)
    refine Set.Subset.antisymm (image_subset_iff.mpr inter_subset_left) ?_
    intro a ha
    have ham : h a ∈ u '' (z.val.1 d : Set Z) := by
      rw [← hsets d]
      exact mem_image_of_mem _ ha
    obtain ⟨b, hb, hba⟩ := ham
    obtain ⟨v, hva, hvb⟩ := hs a b hba.symm
    exact ⟨v, ⟨show f v ∈ (y.val.1 d : Set Y) from hva.symm ▸ ha,
      show g v ∈ (z.val.1 d : Set Z) from hvb.symm ▸ hb⟩, hva⟩
  · exact (act_marks hf w n).trans (hx n).1
  · rw [act_sets hg]
    apply NonemptyCompacts.ext
    change g '' E d = (z.val.1 d : Set Z)
    refine Set.Subset.antisymm (image_subset_iff.mpr inter_subset_right) ?_
    intro b hb
    have hbm : u b ∈ h '' (y.val.1 d : Set Y) := by
      rw [hsets d]
      exact mem_image_of_mem _ hb
    obtain ⟨a, ha, hab⟩ := hbm
    obtain ⟨v, hva, hvb⟩ := hs a b hab
    exact ⟨v, ⟨show f v ∈ (y.val.1 d : Set Y) from hva.symm ▸ ha,
      show g v ∈ (z.val.1 d : Set Z) from hvb.symm ▸ hb⟩, hvb⟩
  · exact (act_marks hg w n).trans (hx n).2

end TopologyByExample.OpenProblems.Solutions.TbeOp0587
