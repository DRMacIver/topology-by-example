/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoubleLayer

/-!
# Separation in a space with two open sheets

When the attaching map is an embedding, regular opens in the sheets give
regular neighbourhoods of the base as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DoubleLayer

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

instance [T0Space X] [T0Space Y] : T0Space (DoubleLayer f) where
  t0 a b h := by
    cases a with
    | base x =>
      cases b with
      | base y => exact congrArg base (inseparable_iff_eq.mp
          ((embedding f).isInducing.inseparable_iff.mp h))
      | sheet i y =>
        obtain ⟨z, hz⟩ := (h.mem_open_iff (sheetEmbedding f i).isOpen_range).mpr ⟨y, rfl⟩
        cases hz
    | sheet i y =>
      obtain ⟨z, rfl⟩ := (h.mem_open_iff (sheetEmbedding f i).isOpen_range).mp ⟨y, rfl⟩
      exact congrArg (sheet i) (inseparable_iff_eq.mp
        ((sheetEmbedding f i).isInducing.inseparable_iff.mp h))

private theorem regular {U : Set (DoubleLayer f)} (ho : IsOpen U)
    (hr : ∀ i, IsRegularOpen (sheet i ⁻¹' U))
    (ha : ∀ x, (∀ i, sheet i (f x) ∈ U) → base x ∈ U) : IsRegularOpen U := by
  have hs (i : Bool) : sheet i ⁻¹' interior (closure U) = sheet i ⁻¹' U := by
    have h := sheetEmbedding f i
    rw [h.isOpenMap.preimage_interior_eq_interior_preimage h.continuous,
      h.isOpenMap.preimage_closure_eq_closure_preimage h.continuous]
    exact hr i
  have hi (i : Bool) (y : Y) (h : sheet i y ∈ interior (closure U)) : sheet i y ∈ U :=
    (show y ∈ sheet i ⁻¹' U by rw [← hs]; exact h)
  refine Subset.antisymm ?_ (interior_maximal subset_closure ho)
  rintro (x | ⟨i,y⟩) hx
  · exact ha x fun i ↦ hi i _ ((show IsOpen (interior (closure U)) from isOpen_interior).2.2 x hx i)
  exact hi i _ hx

/-- Lift a set to both sheets and take its trace on the base. -/
private def liftSet (f : X → Y) (V : Set Y) : Set (DoubleLayer f) :=
  {z | match z with
    | base x => f x ∈ V
    | sheet _ y => y ∈ V}

theorem semiregular [SemiregularSpace Y] (hf : IsEmbedding f) :
    SemiregularSpace (DoubleLayer f) := by
  have hb := semiregularSpace_iff_isRegularOpen.mp (inferInstance : SemiregularSpace Y)
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro (x | ⟨i,y⟩) U hx hu
  · obtain ⟨T, ht, he⟩ := hf.isInducing.isOpen_iff.mp hu.1
    have hm : f x ∈ T ∩ (⋂ i, sheet i ⁻¹' U) :=
      ⟨show x ∈ f ⁻¹' T by rw [he]; exact hx, mem_iInter.mpr (hu.2.2 x hx)⟩
    obtain ⟨V, hv, hy, hs⟩ := hb.exists_subset_of_mem_open hm
      (ht.inter (isOpen_iInter_of_finite hu.2.1))
    have hr : IsRegularOpen V := hv
    have ho : IsOpen (liftSet f V) :=
      ⟨hr.isOpen.preimage hf.continuous, fun _ ↦ hr.isOpen, fun _ h _ ↦ h⟩
    refine ⟨_, regular ho (fun _ ↦ hr) (fun _ h ↦ h true), hy, ?_⟩
    rintro (a | ⟨j,b⟩) ha
    · exact (show a ∈ base ⁻¹' U by rw [← he]; exact (hs ha).1)
    exact mem_iInter.mp (hs ha).2 j
  obtain ⟨V,hv,hy,hs⟩ := hb.exists_subset_of_mem_open (show y ∈ sheet i ⁻¹' U from hx)
    (hu.2.1 i)
  have hr : IsRegularOpen V := hv
  refine ⟨_, regular ((sheetEmbedding f i).isOpenMap V hr.isOpen) ?_ ?_,
    ⟨y, hy, rfl⟩, image_subset_iff.mpr hs⟩
  · intro j
    by_cases h : i = j
    · subst j
      rwa [preimage_image_eq _ (sheetEmbedding f i).injective]
    have hem : sheet j ⁻¹' (sheet (f := f) i '' V) = ∅ := by ext; simp [h]
    rw [hem, isRegularOpen_iff]
    simp
  intro a ha
  have h := ha (!i)
  simp at h

end TopologyByExample.DoubleLayer
