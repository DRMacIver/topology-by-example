/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Spaces.HartModifiedProperties
public import TopologyByExample.Spaces.SingleUltrafilter

/-!
# KC squares for attachments with only finitely many extra points per compact set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace KCSquareAttachments

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Closedness of the image of the diagonal detects the KC square. -/
theorem of_closed_diag (h : ∀ K : Set X, IsCompact K → IsClosed (Function.diag '' K)) :
    KCSquare X := by
  refine kcSquare_iff.mpr fun K hk ↦ ⟨?_,?_⟩
  · simpa only [preimage_image_eq _ Function.diag_injective] using
      (h K hk).preimage (show Continuous (Function.diag : X → X × X) from
        continuous_id.prodMk continuous_id)
  · rw [t2_iff_isClosed_diagonal]
    have he : diagonal K = (Prod.map Subtype.val Subtype.val) ⁻¹' (Function.diag '' K) := by
      ext ⟨x,y⟩
      constructor
      · rintro (rfl : x = y)
        exact ⟨_,x.property,rfl⟩
      · rintro ⟨z,_,he⟩
        exact Subtype.ext ((congrArg Prod.fst he).symm.trans (congrArg Prod.snd he))
    rw [he]
    exact (h K hk).preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)

/-- A closed Hausdorff core and only finitely many extra points per compact set suffice. -/
theorem of_finite_outside [T1Space X] [T2Space Y] {f : Y → X}
    (hf : IsClosedEmbedding f) (h : ∀ K : Set X, IsCompact K → (K \ range f).Finite) :
    KCSquare X := by
  apply of_closed_diag
  intro K hk
  have hc : IsClosed (Function.diag '' (f ⁻¹' K)) :=
    ((hf.isCompact_preimage hk).image (continuous_id.prodMk continuous_id)).isClosed
  have he : Function.diag '' K =
      Prod.map f f '' (Function.diag '' (f ⁻¹' K)) ∪ Function.diag '' (K \ range f) := by
    ext p
    constructor
    · rintro ⟨x,hx,rfl⟩
      by_cases hr : x ∈ range f
      · obtain ⟨y,rfl⟩ := hr
        exact Or.inl ⟨_,⟨y,hx,rfl⟩,rfl⟩
      exact Or.inr ⟨x,⟨hx,hr⟩,rfl⟩
    · rintro (⟨_,⟨y,hy,rfl⟩,rfl⟩|⟨x,hx,rfl⟩)
      · exact ⟨f y,hy,rfl⟩
      · exact ⟨x,hx.1,rfl⟩
  rw [he]
  exact ((hf.prodMap hf).isClosedMap _ hc).union ((h K hk).image _).isClosed

private theorem ultrafilter [T1Space X] [T2Space Y] {f : Y → X}
    (hf : IsClosedEmbedding f) (g : ℕ → X) (hg : Function.Injective g)
    (hs : ∀ x, x ∈ range f ∨ x ∈ range g) (hd : ∀ y n, f y ≠ g n)
    (F : Ultrafilter ℕ)
    (ho : ∀ V, IsOpen (f ⁻¹' V) → g ⁻¹' V ∈ F → IsOpen V) : KCSquare X := by
  refine of_finite_outside hf fun K hk ↦ ?_
  suffices h : (g ⁻¹' K).Finite by
    refine (h.image g).subset fun x hx ↦ ?_
    obtain ⟨n,rfl⟩ := (hs x).resolve_left hx.2
    exact ⟨n,hx.1,rfl⟩
  by_contra h
  obtain ⟨B,hB,hbi,hbf⟩ := exists_infinite_subset_notMem h F
  let U (n : ℕ) := insert (g n) (g '' B)ᶜ
  have hopen (n) : IsOpen (U n) := by
    apply ho
    · have he : f ⁻¹' U n = univ := by
        refine eq_univ_of_forall fun y ↦ Or.inr ?_
        rintro ⟨m,_,he⟩
        exact hd y m he.symm
      rw [he]
      exact isOpen_univ
    · refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hbf) fun i hi ↦ Or.inr ?_
      rintro ⟨j,hj,he⟩
      exact hi (hg he ▸ hj)
  obtain ⟨s,hs⟩ := hk.elim_finite_subcover U hopen (by
    intro x _
    by_cases hx : x ∈ g '' B
    · obtain ⟨n,_,rfl⟩ := hx
      exact mem_iUnion.mpr ⟨n,Or.inl rfl⟩
    exact mem_iUnion.mpr ⟨0,Or.inr hx⟩)
  refine hbi (s.finite_toSet.subset fun i hi ↦ ?_)
  obtain ⟨n,hn,he⟩ := mem_iUnion₂.mp (hs (hB hi))
  exact hg (he.resolve_right (fun h ↦ h ⟨i,hi,rfl⟩)) ▸ hn

open UltrafilterCap in
/-- An ultrafilter attachment along any subset of a Hausdorff space has KC square. -/
theorem cap [T2Space Y] (K : Set Y) : KCSquare (UltrafilterCap K) := by
  refine ultrafilter isClosedEmbedding_basePt natPt Sum.inl_injective ?_
    (fun y n h ↦ by cases h) (hyperfilter ℕ) fun _ ↦ isOpen_of_large
  rintro (n|y)
  · exact Or.inr ⟨n,rfl⟩
  · exact Or.inl ⟨y,rfl⟩

open UltrafilterCap

/-- The fan with one point as the second summand has KC square. -/
theorem fan_point : KCSquare fanPoint := cap _

/-- The fan with a power of the discrete naturals as second summand has KC square. -/
theorem fan_power : KCSquare fanPower := cap _

open UltrafilterClosedExtension in
/-- The ultrafilter extension of Rudin's Dowker space has KC square. -/
theorem rudin : KCSquare UltrafilterRudinDowker := by
  have := UltrafilterRudinDowker.t1Space
  refine ultrafilter isClosedEmbedding_inl inr inr_injective ?_ (fun y n h ↦ by cases h)
    (hyperfilter ℕ) (fun _ h₁ h₂ ↦ UltrafilterClosedExtension.isOpen_iff.mpr (Or.inr ⟨h₁,h₂⟩))
  rintro (y|n)
  · exact Or.inl ⟨y,rfl⟩
  · exact Or.inr ⟨n,rfl⟩

open HartModifiedCocountable in
/-- Only finitely many points of a compact set lie outside the closed sequence. -/
theorem hart : KCSquare HartModifiedCocountable := by
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have hi : Function.Injective right := Sum.inr_injective
  have hr : IsClosedEmbedding right := by
    apply IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    refine ⟨continuous_right,hi,fun S hs ↦ isOpen_compl_iff.mp fun _ ↦ ?_⟩
    rw [compl_compl,preimage_compl,preimage_image_eq _ hi]
    exact ⟨(countable_range right).mono (image_subset_range _ _),hs.isOpen_compl⟩
  apply of_finite_outside hr
  intro K hk
  have hc := AnticompactSpace.finite_of_isCompact _ (hk.image continuous_collapse)
  refine (hc.subset (Set.image_mono (sdiff_subset (s := K) (t := range right)))).of_finite_image ?_
  · rintro (x|x) hx (y|y) hy he
    · exact congrArg left (Option.some.inj (CocountableTopology.of.injective he))
    · exact (hy.2 ⟨y,rfl⟩).elim
    · exact (hx.2 ⟨x,rfl⟩).elim
    · exact (hx.2 ⟨x,rfl⟩).elim

end KCSquareAttachments

end TopologyByExample
