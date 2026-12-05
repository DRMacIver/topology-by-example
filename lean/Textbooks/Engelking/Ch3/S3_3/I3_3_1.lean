import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_1.I2_1_13
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a locally compact space is `T₁`. Take a point `y` in the closure of `{x}`, and a
neighbourhood `U` of `y` with compact Hausdorff closure. Then `x ∈ U`, and inside the closure of `U`
the point `y` lies in the closure of `{x}`, which is `{x}` there by `T₁`. -/
private theorem t1Space_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : T1Space X := by
  refine ⟨fun x => isClosed_of_closure_subset fun y hy => ?_⟩
  obtain ⟨U, ⟨hUo, hyU⟩, hK⟩ := h y
  obtain ⟨z, hzU, hzx⟩ := mem_closure_iff.1 hy U hUo hyU
  have hxz : z = x := hzx
  have hxU : x ∈ U := by
    rw [← hxz]
    exact hzU
  obtain ⟨hT2, hcpt⟩ := isCompactSpace_iff.1 hK
  have := hT2
  have := hcpt
  have hb : (⟨y, subset_closure hyU⟩ : closure U) ∈
      closure ({⟨x, subset_closure hxU⟩} : Set (closure U)) := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, image_singleton]
    exact hy
  have hba : (⟨y, subset_closure hyU⟩ : closure U) = ⟨x, subset_closure hxU⟩ := by
    have h1 : (⟨y, subset_closure hyU⟩ : closure U) ∈
        ({⟨x, subset_closure hxU⟩} : Set (closure U)) := by
      rwa [(isClosed_singleton (x := (⟨x, subset_closure hxU⟩ : closure U))).closure_eq] at hb
    exact h1
  show y = x
  exact congrArg Subtype.val hba

/-- Auxiliary: a locally compact space is completely regular. For `x ∉ F` closed, take a
neighbourhood `U` of `x` with compact Hausdorff closure `K`; in `K` the closed set
`F₀ = (K \ U) ∪ (K ∩ F)` misses `x`, so a function `f₁ : K → I` separates them. Extend `f₁` by
the constant `1` on `X \ U`; the two closed pieces `K` and `X \ U` agree on their overlap. -/
private theorem completelyRegular_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : CompletelyRegularSpace X := by
  classical
  refine ⟨fun x F hF hx => ?_⟩
  obtain ⟨U, ⟨hUo, hxU⟩, hK⟩ := h x
  obtain ⟨hT2, hcpt⟩ := isCompactSpace_iff.1 hK
  have := hT2
  have := hcpt
  have hF0 : IsClosed (Subtype.val ⁻¹' F ∪ Subtype.val ⁻¹' Uᶜ : Set (closure U)) :=
    (hF.preimage continuous_subtype_val).union
      ((hUo.isClosed_compl).preimage continuous_subtype_val)
  have hxF0 : (⟨x, subset_closure hxU⟩ : closure U) ∉
      (Subtype.val ⁻¹' F ∪ Subtype.val ⁻¹' Uᶜ : Set (closure U)) := by
    rintro (h1 | h1)
    · exact hx h1
    · exact h1 hxU
  obtain ⟨f1, hf1c, hf1x, hf1F⟩ :=
    CompletelyRegularSpace.completely_regular _ _ hF0 hxF0
  refine ⟨fun y => if hy : y ∈ closure U then f1 ⟨y, hy⟩ else 1, ?_, ?_, ?_⟩
  · have hK1 : ContinuousOn (fun y => if hy : y ∈ closure U then f1 ⟨y, hy⟩ else 1)
        (closure U) := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hf1c using 1
      funext y
      simp [y.2]
    have hK2 : ContinuousOn (fun y => if hy : y ∈ closure U then f1 ⟨y, hy⟩ else 1) Uᶜ := by
      refine ContinuousOn.congr (f := fun _ : X => (1 : unitInterval)) continuousOn_const
        fun y hy => ?_
      dsimp only
      by_cases hyK : y ∈ closure U
      · simp only [hyK, ↓reduceDIte]
        exact hf1F (show (⟨y, hyK⟩ : closure U) ∈
          (Subtype.val ⁻¹' F ∪ Subtype.val ⁻¹' Uᶜ : Set (closure U)) from Or.inr hy)
      · simp only [hyK, ↓reduceDIte]
    have hcover : closure U ∪ Uᶜ = univ := by
      refine eq_univ_of_forall fun y => ?_
      by_cases hy : y ∈ U
      · exact Or.inl (subset_closure hy)
      · exact Or.inr hy
    rw [← continuousOn_univ]
    rw [← hcover]
    exact ContinuousOn.union_of_isClosed hK1 hK2 isClosed_closure hUo.isClosed_compl
  · dsimp only
    simp only [subset_closure hxU, ↓reduceDIte]
    exact hf1x
  · intro y hy
    dsimp only
    by_cases hyK : y ∈ closure U
    · simp only [hyK, ↓reduceDIte]
      exact hf1F (show (⟨y, hyK⟩ : closure U) ∈
        (Subtype.val ⁻¹' F ∪ Subtype.val ⁻¹' Uᶜ : Set (closure U)) from Or.inl hy)
    · simp only [hyK, ↓reduceDIte, Pi.one_apply]

/-- Engelking 3.3.1. A locally compact space is a Tychonoff space (`T₁` and completely regular),
in the book's sense of `IsTychonoff`. -/
theorem isTychonoff_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : IsTychonoff X := by
  rw [isTychonoff_iff]
  exact ⟨t1Space_of_isLocallyCompactSpace h, completelyRegular_of_isLocallyCompactSpace h⟩

end Engelking
