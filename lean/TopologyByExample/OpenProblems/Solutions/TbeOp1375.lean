/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered

/-!
TBE-OP-1375: a countably compact space that is a countable union of D-subspaces is compact
(Gerlits–Juhász–Szentmiklóssy 2005, Theorem 2.1 with κ = ω).  Only T₁ and countable compactness
are used (T₁ for closedness of derived sets).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology
open scoped Cardinal
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1375

variable {X : Type} [TopologicalSpace X]

/-- A closed discrete subset `D` of a subspace `Y`: no point of `Y` is an accumulation point
(in `X`) of any subset of the image of `D`. -/
lemma not_accPt_of_closed_discrete {Y : Set X} {D : Set Y} (hDc : IsClosed D)
    (hDd : IsDiscrete D) {E : Set X} (hE : E ⊆ Subtype.val '' D) (y : Y) :
    ¬ AccPt (y : X) (𝓟 E) := by
  have h := (isClosed_and_discrete_iff.1 ⟨hDc, hDd⟩) y
  rw [disjoint_principal_right, mem_nhdsWithin] at h
  obtain ⟨u, hu, hyu, hsub⟩ := h
  obtain ⟨u', hu', rfl⟩ := isOpen_induced_iff.1 hu
  rw [accPt_iff_nhds]
  intro hacc
  obtain ⟨x, ⟨hxu, hxE⟩, hxy⟩ := hacc u' (hu'.mem_nhds hyu)
  obtain ⟨d, hdD, rfl⟩ := hE hxE
  have : d ∈ Dᶜ := hsub ⟨hxu, fun h => hxy (congrArg Subtype.val h)⟩
  exact this hdD

variable {ι : Type} [LinearOrder ι] [WellFoundedLT ι]

/-- The key lemma (Lemma 2.2 of Gerlits–Juhász–Szentmiklóssy, for an increasing well-ordered
open cover). -/
lemma key [T1Space X] [CountablyCompactSpace X] [Nonempty ι] (V : ι → Set X)
    (hVo : ∀ i, IsOpen (V i)) (hVm : Monotone V) (hcov : ∀ x, ∃ i, x ∈ V i)
    {F : Set X} (hF : IsClosed F) (hbad : ∀ i, ¬ F ⊆ V i) {Y : Set X} (hY : IsDSpace Y) :
    ∃ Z, IsClosed Z ∧ Z ⊆ F ∧ Disjoint Z Y ∧ ∀ i, ¬ Z ⊆ V i := by
  classical
  by_cases hcase : ∃ i, Y ∩ F ⊆ V i
  · obtain ⟨i, hi⟩ := hcase
    refine ⟨F \ V i, hF.sdiff (hVo i), sdiff_subset, ?_, ?_⟩
    · rw [Set.disjoint_left]
      rintro x ⟨hxF, hxV⟩ hxY
      exact hxV (hi ⟨hxY, hxF⟩)
    · intro j hj
      apply hbad (max i j)
      intro x hx
      by_cases hxi : x ∈ V i
      · exact hVm (le_max_left _ _) hxi
      · exact hVm (le_max_right _ _) (hj ⟨hx, hxi⟩)
  push Not at hcase
  let a : X → ι := fun x => wellFounded_lt.min {i | x ∈ V i} (hcov x)
  have ha : ∀ x, x ∈ V (a x) := fun x => wellFounded_lt.min_mem {i | x ∈ V i} (hcov x)
  have ha_le : ∀ x i, x ∈ V i → a x ≤ i := fun x i h =>
    le_of_not_gt (wellFounded_lt.not_lt_min {i | x ∈ V i} h)
  let N : Y → Set Y := fun y =>
    if (y : X) ∈ F then Subtype.val ⁻¹' V (a y) else Subtype.val ⁻¹' Fᶜ
  have hN : ∀ y, y ∈ N y ∧ IsOpen (N y) := by
    intro y
    by_cases hy : (y : X) ∈ F
    · simp only [N, hy, ↓reduceIte]
      exact ⟨ha y, (hVo _).preimage continuous_subtypeVal⟩
    · simp only [N, hy, ↓reduceIte]
      exact ⟨hy, hF.isOpen_compl.preimage continuous_subtypeVal⟩
  obtain ⟨D, hDc, hDd, hDcov⟩ := hY N hN
  let E : Set X := Subtype.val '' {d | d ∈ D ∧ (d : X) ∈ F}
  have hEF : E ⊆ F := by rintro _ ⟨d, ⟨_, hd⟩, rfl⟩; exact hd
  have hEcov : ∀ y ∈ Y ∩ F, ∃ e ∈ E, y ∈ V (a e) := by
    rintro y ⟨hyY, hyF⟩
    have : (⟨y, hyY⟩ : Y) ∈ ⋃ d ∈ D, N d := by rw [hDcov]; trivial
    simp only [mem_iUnion] at this
    obtain ⟨d, hdD, hd⟩ := this
    by_cases hdF : (d : X) ∈ F
    · simp only [N, hdF, ↓reduceIte] at hd
      exact ⟨d, ⟨d, ⟨hdD, hdF⟩, rfl⟩, hd⟩
    · simp only [N, hdF, ↓reduceIte] at hd
      exact absurd hyF hd
  refine ⟨derivedSet E, isClosed_derivedSet E, ?_, ?_, ?_⟩
  · exact (derivedSet_subset_closure E).trans (closure_minimal hEF hF)
  · rw [Set.disjoint_left]
    intro x hxZ hxY
    exact not_accPt_of_closed_discrete hDc hDd
      (by rintro _ ⟨d, ⟨hd, _⟩, rfl⟩; exact ⟨d, hd, rfl⟩) ⟨x, hxY⟩ hxZ
  · intro i hi
    have hfin : (E \ V i).Finite := by
      by_contra hinf
      obtain ⟨z, -, hz⟩ :=
        (CountablyCompactSpace.isCountablyCompact_univ (E := X)).exists_accPt_of_infinite
        (subset_univ _) hinf
      have hzV : z ∈ V i := hi (derivedSet_mono _ _ sdiff_subset hz)
      have hzcl : z ∈ closure (E \ V i) := derivedSet_subset_closure _ hz
      have : closure (E \ V i) ⊆ (V i)ᶜ :=
        closure_minimal (fun x hx => hx.2) (hVo i).isClosed_compl
      exact this hzcl hzV
    obtain ⟨b, hb⟩ := (hfin.image a).bddAbove
    apply hcase (max i b)
    intro y hy
    obtain ⟨e, heE, hye⟩ := hEcov y hy
    by_cases heV : e ∈ V i
    · exact hVm ((ha_le e i heV).trans (le_max_left _ _)) hye
    · exact hVm ((hb ⟨e, ⟨heE, heV⟩, rfl⟩).trans (le_max_right _ _)) hye

/-- No increasing well-ordered open cover without a member equal to `X` exists in a countably
compact `T₁` space that is a countable union of D-subspaces. -/
lemma main_chain [T1Space X] [CountablyCompactSpace X] [Nonempty ι] (V : ι → Set X)
    (hVo : ∀ i, IsOpen (V i)) (hVm : Monotone V) (hcov : ∀ x, ∃ i, x ∈ V i)
    (hbad : ∀ i, ¬ univ ⊆ V i) (A : ℕ → Set X) (hA : ⋃ n, A n = univ)
    (hD : ∀ n, IsDSpace (A n)) : False := by
  let P : Set X → Prop := fun F => IsClosed F ∧ ∀ i, ¬ F ⊆ V i
  have step : ∀ (n : ℕ) (F : {F // P F}),
      ∃ Z : {F // P F}, Z.val ⊆ F.val ∧ Disjoint Z.val (A n) := by
    rintro n ⟨F, hFc, hFb⟩
    obtain ⟨Z, hZc, hZF, hZd, hZb⟩ := key V hVo hVm hcov hFc hFb (hD n)
    exact ⟨⟨Z, hZc, hZb⟩, hZF, hZd⟩
  choose g hg using step
  let Z : ℕ → {F // P F} := fun n =>
    Nat.rec (motive := fun _ => {F // P F}) ⟨univ, isClosed_univ, hbad⟩ (fun n F => g n F) n
  have hZsucc : ∀ n, Z (n + 1) = g n (Z n) := fun n => rfl
  have hanti : Antitone (fun n => (Z n).val) :=
    antitone_nat_of_succ_le (fun n => by rw [hZsucc]; exact (hg n (Z n)).1)
  have hne : ∀ n, ((Z n).val).Nonempty := by
    intro n
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    obtain ⟨i⟩ := ‹Nonempty ι›
    exact (Z n).property.2 i (by rw [h]; exact empty_subset _)
  obtain ⟨x, hx⟩ : (⋂ n, (Z n).val).Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty] at hempty
    obtain ⟨n, hn⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).elim_directed_cover
      (fun n => ((Z n).val)ᶜ) (fun n => (Z n).property.1.isOpen_compl)
      (by rw [← compl_iInter, hempty, compl_empty])
      (Monotone.directed_le (fun a b h => compl_subset_compl.2 (hanti h)))
    obtain ⟨y, hy⟩ := hne n
    exact hn (mem_univ y) hy
  have hxA : x ∈ ⋃ n, A n := by rw [hA]; trivial
  obtain ⟨n, hn⟩ := mem_iUnion.1 hxA
  have hx1 : x ∈ (Z (n + 1)).val := mem_iInter.1 hx (n + 1)
  rw [hZsucc] at hx1
  exact Set.disjoint_left.1 (hg n (Z n)).2 hx1 hn

end TopologyByExample.OpenProblems.Solutions.TbeOp1375

open TopologyByExample.OpenProblems.Solutions.TbeOp1375 in
/-- Verified resolution of TBE-OP-1375. -/
public theorem TopologyByExample.OpenProblems.Solutions.TbeOp1375.proved :
    EisworthCountablyCompactCountableUnionDSpaces := by
  classical
  intro X _ _ hT1 hcc ⟨A, hA, hD⟩
  by_contra hnc
  let S : Set Cardinal.{0} := {c | ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ ∧
    (∀ 𝒱 ⊆ 𝒰, 𝒱.Finite → ⋃₀ 𝒱 ≠ univ) ∧ #𝒰 = c}
  have hSne : S.Nonempty := by
    by_contra hS
    apply hnc
    refine ⟨isCompact_of_finite_subcover fun {ι} U hUo hcov => ?_⟩
    by_contra hno
    apply hS
    refine ⟨_, range U, ?_, ?_, ?_, rfl⟩
    · rintro _ ⟨i, rfl⟩; exact hUo i
    · rw [sUnion_range]; exact univ_subset_iff.1 hcov
    · intro 𝒱 h𝒱 hfin hcov'
      apply hno
      have := hfin.to_subtype
      have hpre : ∀ V : 𝒱, ∃ i, U i = V := fun V => h𝒱 V.property
      choose f hf using hpre
      have := Fintype.ofFinite 𝒱
      refine ⟨Finset.univ.image f, ?_⟩
      intro x _
      have : x ∈ ⋃₀ 𝒱 := by rw [hcov']; trivial
      obtain ⟨V, hV, hxV⟩ := this
      simp only [mem_iUnion]
      refine ⟨f ⟨V, hV⟩, Finset.mem_image.2 ⟨⟨V, hV⟩, Finset.mem_univ _, rfl⟩, ?_⟩
      rw [hf]; exact hxV
  obtain ⟨𝒰, h𝒰o, h𝒰cov, h𝒰bad, h𝒰card⟩ := csInf_mem hSne
  set κ := sInf S with hκ
  have hinf : ℵ₀ ≤ κ := by
    by_contra hlt
    push Not at hlt
    rw [← h𝒰card, Cardinal.mk_lt_aleph0_iff] at hlt
    exact h𝒰bad 𝒰 subset_rfl (Set.toFinite 𝒰) h𝒰cov
  let ι := κ.ord.ToType
  have : NoMaxOrder ι := Cardinal.noMaxOrder hinf
  have : Nonempty ι := Cardinal.nonempty_ord_toType (by
    intro h; rw [h] at hinf; exact absurd hinf (by simp))
  have hιcard : #ι = κ := Cardinal.mk_ord_toType κ
  obtain ⟨e⟩ : Nonempty (ι ≃ 𝒰) := Cardinal.eq.1 (by rw [hιcard, h𝒰card])
  let V : ι → Set X := fun i => ⋃ (j : ι) (_ : j < i), (e j : Set X)
  have hVo : ∀ i, IsOpen (V i) := fun i =>
    isOpen_iUnion fun j => isOpen_iUnion fun _ => h𝒰o _ (e j).property
  have hVm : Monotone V := by
    intro i i' h x hx
    simp only [V, mem_iUnion] at hx ⊢
    obtain ⟨j, hj, hx⟩ := hx
    exact ⟨j, hj.trans_le h, hx⟩
  have hcov : ∀ x, ∃ i, x ∈ V i := by
    intro x
    have : x ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
    obtain ⟨U, hU, hxU⟩ := this
    obtain ⟨i, hi⟩ := exists_gt (e.symm ⟨U, hU⟩)
    refine ⟨i, ?_⟩
    simp only [V, mem_iUnion]
    exact ⟨e.symm ⟨U, hU⟩, hi, by simpa using hxU⟩
  have hbad : ∀ i, ¬ univ ⊆ V i := by
    intro i hi
    let 𝒰' : Set (Set X) := (fun j => (e j : Set X)) '' Iio i
    have hlt : #𝒰' < κ := by
      refine (Cardinal.mk_image_le).trans_lt ?_
      have := Cardinal.mk_Iio_lt (α := ι) i (by rw [hιcard, Ordinal.type_toType])
      rwa [hιcard] at this
    by_cases hgood : ∀ 𝒱 ⊆ 𝒰', 𝒱.Finite → ⋃₀ 𝒱 ≠ univ
    · have hmem : #𝒰' ∈ S := by
        refine ⟨𝒰', ?_, ?_, hgood, rfl⟩
        · rintro _ ⟨j, -, rfl⟩; exact h𝒰o _ (e j).property
        · apply univ_subset_iff.1
          intro x _
          have hx := hi (mem_univ x)
          simp only [V, mem_iUnion] at hx
          obtain ⟨j, hj, hx⟩ := hx
          exact ⟨_, ⟨j, hj, rfl⟩, hx⟩
      exact absurd (csInf_le' hmem) (not_le.2 hlt)
    · push Not at hgood
      obtain ⟨𝒱, h𝒱, hfin, hcov'⟩ := hgood
      refine h𝒰bad 𝒱 (h𝒱.trans ?_) hfin hcov'
      rintro _ ⟨j, -, rfl⟩
      exact (e j).property
  exact main_chain V hVo hVm hcov hbad A hA hD
