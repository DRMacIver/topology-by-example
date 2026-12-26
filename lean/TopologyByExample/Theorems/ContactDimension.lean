/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Tactic.FinCases

/-!
# Contacts with closed sets in dimension one

For a map to a possibly non-Hausdorff space, the inverse images of all
neighbourhoods of a closed set may accumulate on much more than its inverse
image. On this contact set a shrinking to order two, with one member forced
on the given closed set, leaves two disjoint traces. For a light map this
gives a density condition on every nondegenerate subcontinuum. At a Gδ point
Baire's theorem then gives a totally disconnected contact set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MonotoneLight

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Points approached by inverse images of every open neighbourhood of a set. -/
def contact (f : C(Y, X)) (B : Set X) : Set Y :=
  {y | ∀ U : Set X, IsOpen U → B ⊆ U → y ∈ closure (f ⁻¹' U)}

theorem isClosed_contact (f : C(Y, X)) (B : Set X) : IsClosed (contact f B) := by
  simp only [contact, ofPred_forall]
  exact isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure

theorem contact_mono (f : C(Y, X)) : Monotone (contact f) :=
  fun _ _ h _ hy U ho hu ↦ hy U ho (h.trans hu)

theorem contact_subset [CompactSpace Y] {f : C(Y, X)} {B : Set X} {W : Set Y}
    (ho : IsOpen W) (hs : contact f B ⊆ W) : B ⊆ (closure (f '' Wᶜ))ᶜ := by
  let I := {U : Set X // IsOpen U ∧ B ⊆ U}
  let V (i : I) := (closure (f ⁻¹' i.val))ᶜ
  have : Nonempty I := ⟨⟨univ, isOpen_univ, subset_univ _⟩⟩
  have hc : Wᶜ ⊆ ⋃ i, V i := by
    intro y hy
    by_contra hn
    exact hy (hs fun U hU h ↦ by
      by_contra he
      exact hn (mem_iUnion.mpr ⟨⟨U, hU, h⟩, he⟩))
  have hd : Directed (· ⊆ ·) V := fun i j ↦
    ⟨⟨i.val ∩ j.val, i.property.1.inter j.property.1,
        subset_inter i.property.2 j.property.2⟩,
      compl_subset_compl.mpr (closure_mono (preimage_mono inter_subset_left)),
      compl_subset_compl.mpr (closure_mono (preimage_mono inter_subset_right))⟩
  obtain ⟨i, hi⟩ := ho.isClosed_compl.isCompact.elim_directed_cover V
    (fun _ ↦ isClosed_closure.isOpen_compl) hc hd
  intro x hx he
  obtain ⟨_, hu, y, hy, rfl⟩ := mem_closure_iff.mp he _ i.property.1 (i.property.2 hx)
  exact hi hy (subset_closure hu)

/-- In dimension at most one, three open sets covering the space have a
shrinking with empty triple intersection. -/
theorem shrink_three [DimAtMostOneSpace X] {U V W : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hw : IsOpen W)
    (hc : ∀ x, x ∈ U ∨ x ∈ V ∨ x ∈ W) :
    ∃ A B D : Set X, IsOpen A ∧ IsOpen B ∧ IsOpen D ∧ A ⊆ U ∧ B ⊆ V ∧ D ⊆ W ∧
      (∀ x, x ∈ A ∨ x ∈ B ∨ x ∈ D) ∧ ∀ x, x ∈ A → x ∈ B → x ∉ D := by
  let S := ![U, V, W]
  have ho (i) : IsOpen (S i) := by
    fin_cases i
    · exact hu
    · exact hv
    · exact hw
  have he : ⋃ i, S i = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    rcases hc x with h | h | h
    · exact ⟨0, h⟩
    · exact ⟨1, h⟩
    · exact ⟨2, h⟩
  obtain ⟨T, hT, hs, ht, hd⟩ := DimAtMostOneSpace.out 3 S ho he
  refine ⟨_, _, _, hT 0, hT 1, hT 2, hs 0, hs 1, hs 2, fun x ↦ ?_, fun x ha hb hc ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, T i by rw [ht]; trivial)
    fin_cases i
    · exact .inl hi
    · exact .inr (.inl hi)
    · exact .inr (.inr hi)
  · have heq : {i | x ∈ T i} = univ := by
      apply eq_univ_of_forall
      intro i
      fin_cases i
      · exact ha
      · exact hb
      · exact hc
    simpa [heq] using hd x

variable [T1Space X] [DimAtMostOneSpace X] {f : C(Y, X)}
  (hf : ∀ x, IsTotallyDisconnected (f ⁻¹' {x}))

include hf in
/-- Away from a prescribed neighbourhood there is only one colour left at
each contact point. The resulting separations detect distinct labels. -/
theorem totallyDisconnected_contact_sdiff {B U : Set X} (hb : IsClosed B)
    (hu : IsOpen U) (hs : B ⊆ U) : IsTotallyDisconnected (contact f B \ f ⁻¹' U) := by
  intro S hS hc y hy z hz
  refine hf (f y) S (fun w hw ↦ ?_) hc hy hz
  change f w = f y
  by_contra hne
  have hcov (x : X) : x ∈ U ∨ x ∈ (B ∪ {f w})ᶜ ∨ x ∈ (B ∪ {f y})ᶜ := by
    by_cases hx : x ∈ B
    · exact .inl (hs hx)
    by_cases he : x = f w
    · exact .inr (.inr fun he' ↦ hne (he.symm.trans (he'.resolve_left hx)))
    exact .inr (.inl fun he' ↦ he (he'.resolve_left hx))
  obtain ⟨A, D, E, ha, hd, he, hau, hD, hE, hall, hdis⟩ := shrink_three hu
    (hb.union isClosed_singleton).isOpen_compl (hb.union isClosed_singleton).isOpen_compl hcov
  have hba : B ⊆ A := by
    intro x hx
    exact (hall x).resolve_right fun h ↦ h.elim
      (fun h ↦ hD h (.inl hx)) (fun h ↦ hE h (.inl hx))
  have hde : S ⊆ f ⁻¹' D ∪ f ⁻¹' E := fun v hv ↦
    (hall _).resolve_left fun h ↦ (hS hv).2 (hau h)
  obtain ⟨v, hv, hvde⟩ := hc _ _ (hd.preimage f.continuous) (he.preimage f.continuous) hde
    ⟨y, hy, (hde hy).resolve_right fun h ↦ hE h (.inr rfl)⟩
    ⟨w, hw, (hde hw).resolve_left fun h ↦ hD h (.inr rfl)⟩
  obtain ⟨j, hj, hj'⟩ := mem_closure_iff.mp ((hS hv).1 A ha hba) _
    ((hd.inter he).preimage f.continuous) hvde
  exact hdis _ hj' hj.1 hj.2

/-- In a nondegenerate compact Hausdorff continuum an open set with
totally disconnected complement is dense. -/
theorem dense_of_disconnected_compl {Z : Type*} [TopologicalSpace Z] [T2Space Z]
    [CompactSpace Z] [PreconnectedSpace Z] [Nontrivial Z] {U : Set Z} (ho : IsOpen U)
    (hd : IsTotallyDisconnected Uᶜ) : Dense U := by
  intro x
  by_contra hx
  have : CompactSpace (Uᶜ : Set Z) := isCompact_iff_compactSpace.mp ho.isClosed_compl.isCompact
  have : TotallyDisconnectedSpace (Uᶜ : Set Z) :=
    totallyDisconnectedSpace_subtype_iff.mpr hd
  let y : (Uᶜ : Set Z) := ⟨x, fun h ↦ hx (subset_closure h)⟩
  obtain ⟨V, hv, hy, hs⟩ := exists_isClopen_mem_of_isOpen
    (isClosed_closure.isOpen_compl.preimage (continuous_subtypeVal (p := (· ∈ Uᶜ))))
    (show y.val ∈ (closure U)ᶜ from hx)
  have hv' : IsOpen (Subtype.val '' V) := by
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp hv.isOpen
    have e : Subtype.val '' V = W ∩ (closure U)ᶜ := by
      ext z
      constructor
      · rintro ⟨a, ha, rfl⟩
        exact ⟨show a ∈ Subtype.val ⁻¹' W by rwa [he], hs ha⟩
      · rintro ⟨ha, hb⟩
        refine ⟨⟨z, fun h ↦ hb (subset_closure h)⟩, ?_, rfl⟩
        rwa [← he]
    exact e.symm ▸ hw.inter isClosed_closure.isOpen_compl
  have hc : IsClopen (Subtype.val '' V) :=
    ⟨(hv.isClosed.isCompact.image continuous_subtypeVal).isClosed, hv'⟩
  have hV := hc.eq_univ ⟨_, mem_image_of_mem _ hy⟩
  have hu : (univ : Set Z) ⊆ Uᶜ := by
    rw [← hV]
    rintro _ ⟨v, _, rfl⟩
    exact v.property
  obtain ⟨a, b, h⟩ := exists_pair_ne Z
  exact h (hd _ hu isPreconnected_univ (mem_univ _) (mem_univ _))

include hf in
/-- Every open neighbourhood pulls back densely on a nondegenerate compact
connected part of the contact set. The closure defining contact is taken
in the whole domain. This density holds in the subspace. -/
theorem dense_on_contact [T2Space Y] {C : Set Y} [CompactSpace C] [PreconnectedSpace C]
    [Nontrivial C] {B U : Set X} (hb : IsClosed B) (hc : C ⊆ contact f B)
    (hu : IsOpen U) (hs : B ⊆ U) : Dense ((fun c : C ↦ f c.val) ⁻¹' U) := by
  refine dense_of_disconnected_compl (hu.preimage (f.continuous.comp continuous_subtypeVal)) ?_
  rw [← IsEmbedding.subtypeVal.isTotallyDisconnected_image]
  refine fun S hS ↦ totallyDisconnected_contact_sdiff hf hb hu hs S (hS.trans ?_)
  rintro _ ⟨c, h, rfl⟩
  exact ⟨hc c.property, h⟩

/-- It suffices to rule out compact nondegenerate continua in a closed
subset of a compact space. -/
theorem totallyDisconnected_of_no_continuum [CompactSpace Y] {F : Set Y} (hF : IsClosed F)
    (h : ∀ C : Set Y, C ⊆ F → CompactSpace C → PreconnectedSpace C → Nontrivial C → False) :
    IsTotallyDisconnected F := by
  intro S hs hp x hx y hy
  by_contra hne
  exact h (closure S) (closure_minimal hs hF)
    (isCompact_iff_compactSpace.mp isClosed_closure.isCompact)
    (isPreconnected_iff_preconnectedSpace.mp hp.closure)
    (nontrivial_coe_sort.mpr ⟨x, subset_closure hx, y, subset_closure hy, hne⟩)

include hf in
/-- Baire category on each continuum at a Gδ point turns density of
neighbourhood traces into density of the fibre. -/
theorem totallyDisconnected_contact_singleton [CompactSpace Y] [T2Space Y] {x : X}
    (hx : IsGδ ({x} : Set X)) : IsTotallyDisconnected (contact f {x}) := by
  refine totallyDisconnected_of_no_continuum (isClosed_contact _ _) ?_
  intro C hC hk hp hn
  obtain ⟨U, ho, he⟩ := hx.eq_iInter_nat
  let g : C → X := fun c ↦ f c.val
  have hg : Continuous g := f.continuous.comp continuous_subtypeVal
  have hd (i) : Dense (g ⁻¹' U i) :=
    dense_on_contact hf isClosed_singleton hC (ho i) (he ▸ iInter_subset _ i)
  have h : Dense (g ⁻¹' {x}) := by
    rw [he, preimage_iInter]
    exact dense_iInter_of_isOpen (fun i ↦ (ho i).preimage hg) hd
  have hsub : C ⊆ f ⁻¹' {x} := by
    intro y hy
    have hy' := h ⟨y, hy⟩
    rw [((isClosed_singleton (x := x)).preimage hg).closure_eq] at hy'
    exact hy'
  obtain ⟨a, ha, b, hb, hab⟩ := nontrivial_coe_sort.mp hn
  exact hab (hf x _ hsub (isPreconnected_iff_preconnectedSpace.mpr hp) ha hb)

end TopologyByExample.MonotoneLight
