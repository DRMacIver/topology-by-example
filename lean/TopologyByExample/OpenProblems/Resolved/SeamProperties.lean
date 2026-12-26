/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.SeamCp
import TopologyByExample.Operators.Sum

/-!
# Closed gluing for the double of a space along a fibre

Each sheet of the double is the image of a continuous section into a Hausdorff space.
A closed map carries complements of open sets to closed sets. This lets us test whether
a set is Gδ by pulling back to both sheets. The sections are also injective, so every
countable subset pulls back to a countable subset.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.Seam

open TkachukCpVol4

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

private theorem closed_section [T2Space Z] {e : X → Z} {r : Z → X}
    (he : Continuous e) (hr : Continuous r) (hi : LeftInverse r e) : IsClosedMap e := by
  intro F hF
  have h : e '' F = r ⁻¹' F ∩ {z | e (r z) = z} := by
    ext z
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨show r (e x) ∈ F from (hi x).symm ▸ hx, congrArg e (hi x)⟩
    · exact fun hz ↦ ⟨r z, hz.1, hz.2⟩
  rw [h]
  exact (hF.preimage hr).inter (isClosed_eq (he.comp hr) continuous_id)

private theorem gdelta_test {e : X → Z} (he : IsClosedMap e)
    (F : Set Z) (h : IsGδ (e ⁻¹' F)) : IsGδ ((e '' (e ⁻¹' F)ᶜ)ᶜ) := by
  obtain ⟨U, ho, hu⟩ := h.eq_iInter_nat
  rw [hu, compl_iInter, image_iUnion, compl_iUnion]
  exact IsGδ.iInter_of_isOpen fun n ↦ (he _ (ho n).isClosed_compl).isOpen_compl

private theorem cover_perfect {e : X → Z} {g : Y → Z}
    (ce : Continuous e) (cg : Continuous g) (he : IsClosedMap e) (hg : IsClosedMap g)
    (cover : ∀ z, z ∈ range e ∨ z ∈ range g)
    (hx : IsPerfectSpace X) (hy : IsPerfectSpace Y) : IsPerfectSpace Z := by
  intro F hF
  have h : F = (e '' (e ⁻¹' F)ᶜ)ᶜ ∩ (g '' (g ⁻¹' F)ᶜ)ᶜ := by
    ext z
    constructor
    · intro hz
      exact ⟨fun ⟨x, hn, heq⟩ ↦ hn (show e x ∈ F by rwa [heq]),
        fun ⟨y, hn, heq⟩ ↦ hn (show g y ∈ F by rwa [heq])⟩
    · intro hz
      by_contra hn
      rcases cover z with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · exact hz.1 ⟨x, hn, rfl⟩
      · exact hz.2 ⟨y, hn, rfl⟩
  rw [h]
  exact (gdelta_test he F (hx _ (hF.preimage ce))).inter
    (gdelta_test hg F (hy _ (hF.preimage cg)))

private theorem cover_countable {e : X → Z} {g : Y → Z}
    (ie : Injective e) (ig : Injective g) (he : IsClosedMap e) (hg : IsClosedMap g)
    (cover : ∀ z, z ∈ range e ∨ z ∈ range g)
    (hx : ∀ s : Set X, s.Countable → IsClosed s) (hy : ∀ s : Set Y, s.Countable → IsClosed s)
    (F : Set Z) (hf : F.Countable) : IsClosed F := by
  have h : F = e '' (e ⁻¹' F) ∪ g '' (g ⁻¹' F) := by
    refine Subset.antisymm ?_ (union_subset (image_preimage_subset _ _) (image_preimage_subset _ _))
    intro z hz
    rcases cover z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact Or.inl ⟨x, hz, rfl⟩
    · exact Or.inr ⟨y, hz, rfl⟩
  rw [h]
  exact (he _ (hx _ (hf.preimage ie))).union (hg _ (hy _ (hf.preimage ig)))

private theorem sheets [T2Space X] [T2Space Y] (q : X → Y) (p : Y) (cq : Continuous q) :
    ∃ e g : X → Double q p, Continuous e ∧ Continuous g ∧ Injective e ∧ Injective g ∧
      IsClosedMap e ∧ IsClosedMap g ∧ ∀ z, z ∈ range e ∨ z ∈ range g := by
  let e (x : X) : Double q p := ⟨(x, p), Or.inl rfl⟩
  let g (x : X) : Double q p := ⟨(x, q x), Or.inr rfl⟩
  let r (z : Double q p) := z.val.1
  have cr : Continuous r := continuous_fst.comp continuous_subtypeVal
  have ce : Continuous e := (continuous_id.prodMk continuous_const).subtype_mk _
  have cg : Continuous g := (continuous_id.prodMk cq).subtype_mk _
  have ie : LeftInverse r e := fun _ ↦ rfl
  have ig : LeftInverse r g := fun _ ↦ rfl
  refine ⟨e, g, ce, cg, ie.injective, ig.injective, closed_section ce cr ie,
    closed_section cg cr ig, ?_⟩
  rintro ⟨⟨x, y⟩, h⟩
  change y = p ∨ y = q x at h
  rcases h with rfl | rfl
  · exact Or.inl ⟨x, rfl⟩
  · exact Or.inr ⟨x, rfl⟩

variable [T35Space X] [T35Space Y] (q : X → Y) (p : Y)

/-- Both spaces used in the linear equivalence are Tychonoff. -/
theorem spaces : T35Space (Double q p ⊕ Unit) ∧ T35Space (X ⊕ Y) := ⟨⟨⟩, ⟨⟩⟩

/-- Doubling along the fibre and adjoining one isolated point preserve perfectness. -/
theorem perfect (cq : Continuous q) (hx : IsPerfectSpace X) :
    IsPerfectSpace (Double q p ⊕ Unit) := by
  obtain ⟨e, g, ce, cg, -, -, he, hg, h⟩ := sheets q p cq
  refine cover_perfect continuous_inl continuous_inr isClosedMap_inl isClosedMap_inr ?_
    (cover_perfect ce cg he hg h hx hx) (fun _ _ ↦ (isOpen_discrete _).isGδ)
  rintro (z | u)
  · exact Or.inl (mem_range_self _)
  · exact Or.inr (mem_range_self _)

/-- The same construction preserves closedness of countable subsets. -/
theorem countable_closed (cq : Continuous q) (hx : ∀ s : Set X, s.Countable → IsClosed s) :
    ∀ s : Set (Double q p ⊕ Unit), s.Countable → IsClosed s := by
  obtain ⟨e, g, -, -, ie, ig, he, hg, h⟩ := sheets q p cq
  refine cover_countable Sum.inl_injective Sum.inr_injective isClosedMap_inl isClosedMap_inr ?_
    (cover_countable ie ig he hg h hx hx) (fun _ _ ↦ isClosed_discrete _)
  rintro (z | u)
  · exact Or.inl (mem_range_self _)
  · exact Or.inr (mem_range_self _)

end TopologyByExample.OpenProblems.Solutions.Seam
