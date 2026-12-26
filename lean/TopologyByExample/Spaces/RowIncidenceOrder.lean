/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RowIncidenceBasic

/-!
# The Scott topology of a row incidence space

A bounded directed family containing a test has the union of its tests as
supremum. Finite subtests approximate every test. When binary unions of
tests are allowed, the whole space has a jointly continuous join.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RowIncidence.Family

open Point

variable {I D : Type} (P : Family I D)

private theorem lift_mono {x y : Point P} (h : SpecLE x y) :
    (P.lift x).val ⊆ (P.lift y).val := by
  cases y with
  | test t => exact P.spec_test_iff.mp h
  | foot i => rw [P.spec_foot_iff.mp h]

private theorem finite_subset {A : Set (Point P)} (hne : A.Nonempty) (hd : DirectedOn SpecLE A)
    {F : Set (I × D)} (h : F.Finite) (hf : F ⊆ ⋃ x ∈ A, (P.lift x).val) :
    ∃ x ∈ A, F ⊆ (P.lift x).val := by
  induction F, h using Set.Finite.induction_on with
  | empty =>
    obtain ⟨x, hx⟩ := hne
    exact ⟨x, hx, empty_subset _⟩
  | @insert a F _ _ ih =>
    obtain ⟨x, hx, ha⟩ := mem_iUnion₂.mp (hf (mem_insert _ _))
    obtain ⟨y, hy, hfy⟩ := ih ((subset_insert _ _).trans hf)
    obtain ⟨z, hz, hxz, hyz⟩ := hd _ hx _ hy
    exact ⟨z, hz, insert_subset (P.lift_mono hxz ha) (hfy.trans (P.lift_mono hyz))⟩

private theorem scott_of_open {U : Set (Point P)} (ho : IsOpen U) : IsScottOpenSpec U := by
  refine ⟨IsOpen.isSaturated ho, fun A hne hd z hs hz ↦ ?_⟩
  by_cases ht : ∃ t : P.Test, test t ∈ A
  · obtain ⟨t, ht⟩ := ht
    cases z with
    | foot i => cases P.spec_foot_iff.mp (hs.1 _ ht)
    | test u =>
      let B := ⋃ x ∈ A, (P.lift x).val
      have hb : B ⊆ u.val := iUnion₂_subset fun _ hx ↦ P.spec_test_iff.mp (hs.1 _ hx)
      let b : P.Test := ⟨B, P.mono hb u.property⟩
      have hsu : u.val ⊆ B :=
        P.spec_test_iff.mp (hs.2 (test b) fun _ hx ↦ P.spec_test_iff.mpr
          (fun _ ha ↦ mem_iUnion₂.mpr ⟨_, hx, ha⟩))
      obtain ⟨F, hf, hfu, hcone⟩ := ho.2 u hz
      obtain ⟨x, hx, hfx⟩ := P.finite_subset hne hd hf (hfu.trans hsu)
      obtain ⟨y, hy, hxy, hty⟩ := hd _ hx _ ht
      cases y with
      | foot _ => cases P.spec_foot_iff.mp hty
      | test v => exact ⟨_, hy, hcone (P.test_mem_cone.mpr (hfx.trans (P.spec_test_iff.mp hxy)))⟩
  · push Not at ht
    obtain ⟨x, hx⟩ := hne
    have hzx : SpecLE z x := hs.2 x fun y hy ↦ by
      obtain ⟨w, hw, hxw, hyw⟩ := hd _ hx _ hy
      cases w with
      | test _ => exact (ht _ hw).elim
      | foot _ => rwa [P.spec_foot_iff.mp hxw]
    exact ⟨x, hx, specLE_iff_forall_isOpen.mp hzx U ho hz⟩

private theorem finite_cone {U : Set (Point P)} (h : IsScottOpenSpec U) (t : P.Test)
    (ht : test t ∈ U) : ∃ s : Set (I × D), s.Finite ∧ s ⊆ t.val ∧ P.cone s ⊆ U := by
  let A := {x : Point P | ∃ s : P.Test, s.val.Finite ∧ s.val ⊆ t.val ∧ x = test s}
  have h₀ : test ⟨∅, P.empty⟩ ∈ A := ⟨_, finite_empty, empty_subset _, rfl⟩
  have hd : DirectedOn SpecLE A := by
    rintro _ ⟨u, hu, hut, rfl⟩ _ ⟨v, hv, hvt, rfl⟩
    have hs := union_subset hut hvt
    let w : P.Test := ⟨u.val ∪ v.val, P.mono hs t.property⟩
    exact ⟨test w, ⟨w, hu.union hv, hs, rfl⟩, P.spec_test_iff.mpr subset_union_left,
      P.spec_test_iff.mpr subset_union_right⟩
  have hs : IsSpecLUB A (test t) := by
    constructor
    · rintro _ ⟨u, _, hut, rfl⟩
      exact P.spec_test_iff.mpr hut
    · rintro (i | u) hu
      · cases P.spec_foot_iff.mp (hu _ h₀)
      apply P.spec_test_iff.mpr
      intro a ha
      have hv : {a} ⊆ t.val := singleton_subset_iff.mpr ha
      let v : P.Test := ⟨{a}, P.mono hv t.property⟩
      exact (P.spec_test_iff.mp (hu (test v) ⟨v, finite_singleton a, hv, rfl⟩)) rfl
  obtain ⟨_, ⟨u, hf, hut, rfl⟩, hu⟩ := h.2 A ⟨_, h₀⟩ hd _ hs ht
  refine ⟨u.val, hf, hut, ?_⟩
  rintro (i | v) hv
  · exact False.elim hv
  exact isSaturated_iff_forall_specLE.mp h.1 _ hu _ (P.spec_test_iff.mpr hv)

/-- The topology is Scott even if some directed subsets have no supremum. -/
theorem scott : ScottTopologySpace (Point P) where
  isOpen_iff_isScottOpenSpec U := by
    refine ⟨P.scott_of_open, fun h ↦ ⟨?_, P.finite_cone h⟩⟩
    intro i hi
    let t : P.Test := ⟨row D i, P.row_valid i⟩
    have ht : test t ∈ U := isSaturated_iff_forall_specLE.mp h.1 _ hi _
      (P.spec_test_iff.mpr subset_rfl)
    obtain ⟨s, hs, hst, hu⟩ := P.finite_cone h t ht
    refine ⟨Prod.snd '' s, hs.image _, insert_subset hi ?_⟩
    rw [segment_snd hst]
    exact hu

/-- The common properties of row incidence spaces. -/
theorem properties :
    T0Space (Point P) ∧ ScottTopologySpace (Point P) ∧
      PrespectralSpace (Point P) ∧ QuasiSeparatedSpace (Point P) :=
  ⟨inferInstance, P.scott, P.prespectral, P.quasiSeparated⟩

/-! ## Joins for families closed under binary unions -/

variable (h : ∀ s t, P.valid s → P.valid t → P.valid (s ∪ t))

private def merged (x y : Point P) : P.Test :=
  ⟨(P.lift x).val ∪ (P.lift y).val, h _ _ (P.lift x).property (P.lift y).property⟩

private def sameFoot (x y : Point P) : Prop := ∃ i, x = foot i ∧ y = foot i

open scoped Classical in
private noncomputable def join (x y : Point P) : Point P :=
  if P.sameFoot x y then x else test (P.merged h x y)

private theorem join_of_not {x y : Point P} (hne : ¬P.sameFoot x y) :
    P.join h x y = test (P.merged h x y) := ite_eq_right hne

private theorem join_self (x : Point P) : P.join h x x = x := by
  cases x with
  | foot i => exact ite_eq_left ⟨i, rfl, rfl⟩
  | test t =>
    rw [P.join_of_not h (by simp [sameFoot])]
    exact congrArg test (Subtype.ext (union_self _))

private theorem below_join (x y : Point P) :
    SpecLE x (P.join h x y) ∧ SpecLE y (P.join h x y) := by
  by_cases e : P.sameFoot x y
  · obtain ⟨i, rfl, rfl⟩ := e
    rw [P.join_self h]
    exact ⟨specLE_refl _, specLE_refl _⟩
  rw [P.join_of_not h e]
  exact ⟨P.spec_test_iff.mpr subset_union_left, P.spec_test_iff.mpr subset_union_right⟩

private theorem neighbourhood (x : Point P) (F : Set (I × D)) (hf : F.Finite)
    (hs : F ⊆ (P.lift x).val) :
    ∃ V : Set (Point P), IsOpen V ∧ x ∈ V ∧
      ∀ y ∈ V, F ⊆ (P.lift y).val ∧ ∀ i, y = foot i → x = foot i := by
  cases x with
  | foot i =>
    refine ⟨P.branch i (Prod.snd '' F), P.open_branch _ (hf.image _), Or.inl rfl, ?_⟩
    intro y hy
    constructor
    · rcases hy with rfl | hy
      · exact hs
      · rw [segment_snd hs] at hy
        cases y with
        | foot _ => exact False.elim hy
        | test t => exact hy
    · rintro j rfl
      exact congrArg foot (P.foot_mem_branch.mp hy).symm
  | test t =>
    refine ⟨P.cone F, P.open_cone hf, hs, ?_⟩
    rintro (i | u) hu
    · exact False.elim hu
    exact ⟨hu, by simp⟩

private theorem continuous_join :
    Continuous (fun p : Point P × Point P ↦ P.join h p.1 p.2) := by
  rw [continuous_def]
  intro U ho
  apply isOpen_iff_forall_mem_open.mpr
  rintro ⟨x, y⟩ hxy
  change P.join h x y ∈ U at hxy
  by_cases he : P.sameFoot x y
  · obtain ⟨i, rfl, rfl⟩ := he
    rw [P.join_self h] at hxy
    refine ⟨U ×ˢ U, ?_, ho.prod ho, hxy, hxy⟩
    rintro ⟨a, b⟩ hab
    exact specLE_iff_forall_isOpen.mp (P.below_join h a b).1 U ho hab.1
  rw [P.join_of_not h he] at hxy
  obtain ⟨F, hf, hs, hu⟩ := ho.2 _ hxy
  obtain ⟨V, hv, hx, hv'⟩ := P.neighbourhood x _ (hf.inter_of_left _) inter_subset_right
  obtain ⟨W, hw, hy, hw'⟩ := P.neighbourhood y _ (hf.inter_of_left _) inter_subset_right
  refine ⟨V ×ˢ W, ?_, hv.prod hw, hx, hy⟩
  rintro ⟨a, b⟩ hab
  obtain ⟨ha, ha'⟩ := hv' a hab.1
  obtain ⟨hb, hb'⟩ := hw' b hab.2
  have hne : ¬P.sameFoot a b := by
    rintro ⟨i, hi, hi'⟩
    exact he ⟨i, ha' i hi, hb' i hi'⟩
  change P.join h a b ∈ U
  rw [P.join_of_not h hne]
  apply hu
  refine P.test_mem_cone.mpr fun z hz ↦ ?_
  rcases hs hz with h₁ | h₂
  · exact Or.inl (ha ⟨hz, h₁⟩)
  · exact Or.inr (hb ⟨hz, h₂⟩)

include h in
/-- The join of any two points lies in every open neighbourhood of either. -/
theorem hyperconnected : PreirreducibleSpace (Point P) := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  rintro U V hu hv ⟨x, hx⟩ ⟨y, hy⟩
  exact ⟨P.join h x y, specLE_iff_forall_isOpen.mp (P.below_join h x y).1 _ hu hx,
    specLE_iff_forall_isOpen.mp (P.below_join h x y).2 _ hv hy⟩

include h in
/-- A compact saturated intersection is the continuous join image of a product. -/
theorem coherent : CoherentSpace (Point P) where
  isCompact_inter K L hk sk hl sl := by
    let f (p : Point P × Point P) := P.join h p.1 p.2
    have he : f '' (K ×ˢ L) = K ∩ L := by
      apply Subset.antisymm
      · rintro _ ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩
        exact ⟨isSaturated_iff_forall_specLE.mp sk _ hx _ (P.below_join h x y).1,
          isSaturated_iff_forall_specLE.mp sl _ hy _ (P.below_join h x y).2⟩
      · exact fun x hx ↦ ⟨(x, x), hx, P.join_self h x⟩
    rw [← he]
    exact (hk.prod hl).image (P.continuous_join h)

include h in
/-- Binary unions of tests suffice for both hyperconnectedness and coherence. -/
theorem union_properties : PreirreducibleSpace (Point P) ∧ CoherentSpace (Point P) :=
  ⟨P.hyperconnected h, P.coherent h⟩

end TopologyByExample.RowIncidence.Family
