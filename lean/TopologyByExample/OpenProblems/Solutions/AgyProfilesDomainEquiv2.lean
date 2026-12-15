/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov

This file was written by Antigravity (Google's Gemini 4 Neon) working under
the direction of Evgenii Pavlov.
-/
import TopologyByExample.OpenProblems.DomainProfiles

/-!
# Baire vs. non-Baire ZFC equivalences for non-Scott core-compact `d`-spaces
(`TBE-OP-6107` ↔ `TBE-OP-6106`, `TBE-OP-6159` ↔ `TBE-OP-6158`)

This module proves in ZFC two Baire-vs-non-Baire equivalences among core-compact, coherent,
non-compact, non-locally-compact, non-Scott, non-well-filtered `d`-spaces:

1. `op6107_iff_op6106` (`TBE-OP-6107` ↔ `TBE-OP-6106`): `¬TDSpace` profile.
2. `op6159_iff_op6158` (`TBE-OP-6159` ↔ `TBE-OP-6158`): `TDSpace ∧ ¬T1Space` profile.

In both cases:
- **Baire → non-Baire (`X ↦ X ⊕ NatCofinite`)**: taking the disjoint sum with `ℕ` in the cofinite
  topology destroys the Baire property (`⋂_n {n}ᶜ = ∅` is an empty intersection of dense open sets)
  while preserving `T0Space`, `TDSpace` (and `¬TDSpace`), `¬T1Space`, `DSpace`,
  `¬ScottTopologySpace`, `CoreCompactSpace` (every subset of `NatCofinite` is compact),
  `¬CompactSpace`, `¬LocallyCompactSpace`, `CoherentSpace`, `¬FirstCountableTopology`,
  `¬Countable`, `¬SecondCountableTopology`, and `¬WellFilteredSpace`.
- **Non-Baire → Baire (`X ↦ TopExt X`)**: adjoining an isolated dense specialisation top `top`
  (open sets `∅` and `{top} ∪ coe '' U` for `U` open in `X`) yields a Baire space while
  preserving `T0Space`, `TDSpace` (and `¬TDSpace`), `¬T1Space` (for nonempty `X`), `DSpace`,
  `¬ScottTopologySpace`, `CoreCompactSpace`, `¬CompactSpace`, `¬LocallyCompactSpace`,
  `CoherentSpace`, `¬FirstCountableTopology`, `¬Countable`, `¬SecondCountableTopology`,
  and `¬WellFilteredSpace`.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.DomainProfiles

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesDomainEquiv2

/-! ## Part 1: `NatCofinite` (`ℕ` with the cofinite topology) -/

section NatCofinite

/-- `NatCofinite` is `ℕ` equipped with the cofinite topology. -/
@[ext]
private structure NatCofinite : Type where
  val : ℕ

namespace NatCofinite

private instance instTop : TopologicalSpace NatCofinite where
  IsOpen U := U = ∅ ∨ Uᶜ.Finite
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hUf
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | hVf
      · exact Or.inl (inter_empty U)
      · exact Or.inr (by rw [compl_inter]; exact hUf.union hVf)
  isOpen_sUnion S hS := by
    by_cases hne : ∃ U ∈ S, U ≠ ∅
    · obtain ⟨U, hUS, hUne⟩ := hne
      have hUf : Uᶜ.Finite := (hS U hUS).resolve_left hUne
      refine Or.inr (hUf.subset ?_)
      rw [compl_subset_compl]
      exact subset_sUnion_of_mem hUS
    · push Not at hne
      exact Or.inl (sUnion_eq_empty.mpr hne)

private lemma t1Space_nc : T1Space NatCofinite := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  exact Or.inr (by rw [compl_compl]; exact finite_singleton x)

private lemma tdSpace_nc : TDSpace NatCofinite := by
  have : T1Space NatCofinite := t1Space_nc
  refine ⟨fun x ↦ ?_⟩
  exact ⟨univ, {x}, isOpen_univ, isClosed_singleton, by simp⟩

private lemma dSpace_nc : DSpace NatCofinite := by
  have : T1Space NatCofinite := t1Space_nc
  refine ⟨inferInstance, fun D ⟨d, hd⟩ hdir ↦ ?_⟩
  have hsing : ∀ a ∈ D, a = d := fun a ha ↦ by
    obtain ⟨c, _, hac, hdc⟩ := hdir a ha d hd
    have h1 : a = c := by simpa [SpecLE] using hac
    have h2 : d = c := by simpa [SpecLE] using hdc
    exact h1.trans h2.symm
  refine ⟨d, ⟨fun a ha ↦ hsing a ha ▸ specLE_refl d, fun u hu ↦ hu d hd⟩, subset_closure hd⟩

private lemma isCompact_any (S : Set NatCofinite) : IsCompact S := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
  by_cases hSne : S.Nonempty
  · obtain ⟨x₀, hx₀⟩ := hSne
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hx₀)
    have hU0ne : U i₀ ≠ ∅ := fun h ↦ by rw [h] at hi₀; exact hi₀
    have hU0c : (U i₀)ᶜ.Finite := (hUo i₀).resolve_left hU0ne
    have hdiff : (S \ U i₀).Finite := hU0c.subset (fun _ hx ↦ hx.2)
    have hpick : ∀ x ∈ S \ U i₀, ∃ i, x ∈ U i := fun x hx ↦ mem_iUnion.mp (hcov hx.1)
    choose f hf using hpick
    let F : Finset _ := insert i₀ (hdiff.toFinset.attach.image fun p ↦
      f p.val (hdiff.mem_toFinset.mp p.prop))
    refine ⟨F, fun x hx ↦ ?_⟩
    by_cases hx0 : x ∈ U i₀
    · exact mem_biUnion (Finset.mem_insert_self i₀ _) hx0
    · have hxd : x ∈ S \ U i₀ := ⟨hx, hx0⟩
      have hmem : f x hxd ∈ F := Finset.mem_insert_of_mem (Finset.mem_image.mpr
        ⟨⟨x, hdiff.mem_toFinset.mpr hxd⟩, Finset.mem_attach _ _, rfl⟩)
      exact mem_biUnion hmem (hf x hxd)
  · rw [Set.not_nonempty_iff_eq_empty] at hSne
    subst hSne
    exact ⟨∅, by simp⟩

private lemma coreCompact_nc : CoreCompactSpace NatCofinite :=
  ⟨fun U hUo x hxU ↦ ⟨U, hUo, hxU, subset_rfl, fun 𝒰 h𝒰o hcov ↦ by
    obtain ⟨t, ht⟩ := (isCompact_any U).elim_finite_subcover (fun W : 𝒰 ↦ W.val)
      (fun W ↦ h𝒰o W.val W.prop)
      (fun y hy ↦ by
        obtain ⟨W, hW𝒰, hyW⟩ := mem_sUnion.mp (hcov hy)
        exact mem_iUnion.mpr ⟨⟨W, hW𝒰⟩, hyW⟩)
    refine ⟨Subtype.val '' (t : Set 𝒰), ?_, t.finite_toSet.image _, fun y hy ↦ ?_⟩
    · rintro _ ⟨W, -, rfl⟩; exact W.prop
    · obtain ⟨W, hWt, hyW⟩ := mem_iUnion₂.mp (ht hy)
      exact mem_sUnion.mpr ⟨W.val, ⟨W, hWt, rfl⟩, hyW⟩⟩⟩

private lemma coherentSpace_nc : CoherentSpace NatCofinite :=
  ⟨fun K₁ K₂ _ _ _ _ ↦ isCompact_any (K₁ ∩ K₂)⟩

private lemma not_baireSpace_nc : ¬BaireSpace NatCofinite := by
  intro hB
  let U : ℕ → Set NatCofinite := fun n ↦ ({⟨n⟩} : Set NatCofinite)ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ Or.inr (by simp [U])
  have hUdense : ∀ n, Dense (U n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro V hVo ⟨x, hxV⟩
    have hVne : V ≠ ∅ := fun h ↦ by rw [h] at hxV; exact hxV
    have hVc : Vᶜ.Finite := hVo.resolve_left hVne
    have hfin : (insert (⟨n⟩ : NatCofinite) Vᶜ).Finite := hVc.insert _
    have hinf : (univ : Set NatCofinite).Infinite := by
      intro hfinU
      have hinj : Function.Injective (NatCofinite.mk : ℕ → NatCofinite) :=
        fun _ _ h ↦ by cases h; rfl
      exact Set.infinite_univ (hfinU.preimage hinj.injOn)
    obtain ⟨y, _, hy⟩ := (hinf.sdiff hfin).nonempty
    exact ⟨y, by_contra fun hyV ↦ hy (Or.inr hyV), fun hyEq ↦ hy (Or.inl hyEq)⟩
  have hinter := hB.baire_property U hUo hUdense
  have hempty : (⋂ n, U n) = ∅ := by
    ext ⟨k⟩
    simp only [mem_iInter, U, mem_compl_iff, mem_singleton_iff, mem_empty_iff_false, iff_false,
      not_forall, not_not]
    exact ⟨k, rfl⟩
  rw [hempty] at hinter
  obtain ⟨_, _, hz⟩ := dense_iff_inter_open.mp hinter univ isOpen_univ ⟨⟨0⟩, trivial⟩
  exact hz

end NatCofinite

end NatCofinite

/-! ## Part 2: Disjoint sum `X ⊕ Y` preservation lemmas -/

section DisjointSum

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private lemma t0Space_sum [T0Space X] [T0Space Y] : T0Space (X ⊕ Y) := by
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | inl x =>
    cases b with
    | inl x' =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen]
      intro U hUo
      have h := hab.mem_open_iff (isOpenMap_inl U hUo)
      simpa using h
    | inr y =>
      have := (hab.mem_open_iff (isOpenMap_inl univ isOpen_univ)).mp ⟨x, trivial, rfl⟩
      simp at this
  | inr y =>
    cases b with
    | inl x =>
      have := (hab.mem_open_iff (isOpenMap_inr univ isOpen_univ)).mp ⟨y, trivial, rfl⟩
      simp at this
    | inr y' =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen]
      intro V hVo
      have h := hab.mem_open_iff (isOpenMap_inr V hVo)
      simpa using h

private lemma not_t1Space_sum_of_left (h : ¬T1Space X) : ¬T1Space (X ⊕ Y) :=
  fun _ ↦ h (IsEmbedding.inl (Y := Y)).t1Space

private lemma specLE_sum_iff {a b : X ⊕ Y} :
    SpecLE a b ↔ (∃ x₁ x₂, a = Sum.inl x₁ ∧ b = Sum.inl x₂ ∧ SpecLE x₁ x₂) ∨
      (∃ y₁ y₂, a = Sum.inr y₁ ∧ b = Sum.inr y₂ ∧ SpecLE y₁ y₂) := by
  rw [specLE_iff_forall_isOpen]
  cases a with
  | inl x₁ =>
    cases b with
    | inl x₂ =>
      constructor
      · intro h
        refine Or.inl ⟨x₁, x₂, rfl, rfl, specLE_iff_forall_isOpen.mpr fun U hUo hx₁ ↦ ?_⟩
        obtain ⟨x, hxU, hxEq⟩ := h (Sum.inl '' U) (isOpenMap_inl U hUo) ⟨x₁, hx₁, rfl⟩
        exact Sum.inl_injective hxEq ▸ hxU
      · rintro (⟨_, _, h1, h2, hle⟩ | ⟨_, _, h1, _, _⟩)
        · cases Sum.inl_injective h1; cases Sum.inl_injective h2
          intro W hWo hx₁
          exact specLE_iff_forall_isOpen.mp hle (Sum.inl ⁻¹' W) (hWo.preimage continuous_inl) hx₁
        · cases h1
    | inr y₂ =>
      constructor
      · intro h
        obtain ⟨_, _, hEq⟩ := h (Sum.inl '' univ) (isOpenMap_inl univ isOpen_univ)
          ⟨x₁, trivial, rfl⟩
        cases hEq
      · rintro (⟨_, _, _, h2, _⟩ | ⟨_, _, h1, _, _⟩)
        · cases h2
        · cases h1
  | inr y₁ =>
    cases b with
    | inl x₂ =>
      constructor
      · intro h
        obtain ⟨_, _, hEq⟩ := h (Sum.inr '' univ) (isOpenMap_inr univ isOpen_univ)
          ⟨y₁, trivial, rfl⟩
        cases hEq
      · rintro (⟨_, _, h1, _, _⟩ | ⟨_, _, _, h2, _⟩)
        · cases h1
        · cases h2
    | inr y₂ =>
      constructor
      · intro h
        refine Or.inr ⟨y₁, y₂, rfl, rfl, specLE_iff_forall_isOpen.mpr fun V hVo hy₁ ↦ ?_⟩
        obtain ⟨y, hyV, hyEq⟩ := h (Sum.inr '' V) (isOpenMap_inr V hVo) ⟨y₁, hy₁, rfl⟩
        exact Sum.inr_injective hyEq ▸ hyV
      · rintro (⟨_, _, h1, _, _⟩ | ⟨_, _, h1, h2, hle⟩)
        · cases h1
        · cases Sum.inr_injective h1; cases Sum.inr_injective h2
          intro W hWo hy₁
          exact specLE_iff_forall_isOpen.mp hle (Sum.inr ⁻¹' W) (hWo.preimage continuous_inr) hy₁

private lemma isSaturated_sum_iff {K : Set (X ⊕ Y)} :
    IsSaturated K ↔ IsSaturated (Sum.inl ⁻¹' K) ∧ IsSaturated (Sum.inr ⁻¹' K) := by
  rw [isSaturated_iff_forall_specLE, isSaturated_iff_forall_specLE, isSaturated_iff_forall_specLE]
  constructor
  · intro h
    refine ⟨fun x₁ hx₁ x₂ hle ↦
        h (Sum.inl x₁) hx₁ (Sum.inl x₂) (specLE_sum_iff.mpr (Or.inl ⟨x₁, x₂, rfl, rfl, hle⟩)),
      fun y₁ hy₁ y₂ hle ↦
        h (Sum.inr y₁) hy₁ (Sum.inr y₂) (specLE_sum_iff.mpr (Or.inr ⟨y₁, y₂, rfl, rfl, hle⟩))⟩
  · rintro ⟨h1, h2⟩ a ha b hab
    rcases specLE_sum_iff.mp hab with ⟨x₁, x₂, rfl, rfl, h⟩ | ⟨y₁, y₂, rfl, rfl, h⟩
    · exact h1 x₁ ha x₂ h
    · exact h2 y₁ ha y₂ h

private lemma isCompact_sum_iff {K : Set (X ⊕ Y)} :
    IsCompact K ↔ IsCompact (Sum.inl ⁻¹' K) ∧ IsCompact (Sum.inr ⁻¹' K) := by
  have heq : K = (Sum.inl '' (Sum.inl ⁻¹' K)) ∪ (Sum.inr '' (Sum.inr ⁻¹' K)) := by
    ext z; cases z <;> simp
  constructor
  · intro hK
    have hc1 : IsCompact (Sum.inl '' (Sum.inl ⁻¹' K) : Set (X ⊕ Y)) := by
      have : (Sum.inl '' (Sum.inl ⁻¹' K) : Set (X ⊕ Y)) = K ∩ range Sum.inl := by
        ext z; cases z <;> simp
      rw [this]; exact hK.inter_right (isClosed_range_inl (Y := Y))
    have hc2 : IsCompact (Sum.inr '' (Sum.inr ⁻¹' K) : Set (X ⊕ Y)) := by
      have : (Sum.inr '' (Sum.inr ⁻¹' K) : Set (X ⊕ Y)) = K ∩ range Sum.inr := by
        ext z; cases z <;> simp
      rw [this]; exact hK.inter_right (isClosed_range_inr (X := X))
    exact ⟨(IsEmbedding.inl (Y := Y)).isCompact_iff.mpr hc1,
      (IsEmbedding.inr (X := X)).isCompact_iff.mpr hc2⟩
  · rintro ⟨h1, h2⟩
    rw [heq]
    exact (h1.image continuous_inl).union (h2.image continuous_inr)

private lemma tdSpace_sum_iff : TDSpace (X ⊕ Y) ↔ TDSpace X ∧ TDSpace Y := by
  constructor
  · intro hTD
    refine ⟨⟨fun x ↦ ?_⟩, ⟨fun y ↦ ?_⟩⟩
    · have := (hTD.isLocallyClosed_singleton (Sum.inl x)).preimage continuous_inl
      convert this using 1; ext a; simp
    · have := (hTD.isLocallyClosed_singleton (Sum.inr y)).preimage continuous_inr
      convert this using 1; ext b; simp
  · rintro ⟨hX, hY⟩
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | inl x =>
      obtain ⟨U, F, hUo, hFc, hEq⟩ := hX.isLocallyClosed_singleton x
      refine ⟨Sum.inl '' U, Sum.inl '' F, isOpenMap_inl U hUo, isClosedMap_inl (Y := Y) F hFc, ?_⟩
      ext w
      cases w with
      | inr _ => simp
      | inl a =>
        have ha : a = x ↔ a ∈ U ∧ a ∈ F := by
          simpa [Set.ext_iff] using congrFun (congrArg Membership.mem hEq) a
        simpa [Sum.inl_injective.eq_iff] using ha
    | inr y =>
      obtain ⟨U, F, hUo, hFc, hEq⟩ := hY.isLocallyClosed_singleton y
      refine ⟨Sum.inr '' U, Sum.inr '' F, isOpenMap_inr U hUo, isClosedMap_inr (X := X) F hFc, ?_⟩
      ext w
      cases w with
      | inl _ => simp
      | inr b =>
        have hb : b = y ↔ b ∈ U ∧ b ∈ F := by
          simpa [Set.ext_iff] using congrFun (congrArg Membership.mem hEq) b
        simpa [Sum.inr_injective.eq_iff] using hb

private lemma dSpace_sum [T0Space X] [T0Space Y] (hX : DSpace X) (hY : DSpace Y) :
    DSpace (X ⊕ Y) := by
  refine ⟨t0Space_sum, fun D ⟨z₀, hz₀⟩ hdir ↦ ?_⟩
  cases z₀ with
  | inl x₀ =>
    have hD_inl : ∀ z ∈ D, ∃ x, z = Sum.inl x := fun z hz ↦ by
      obtain ⟨c, _, hz₀c, hzc⟩ := hdir (Sum.inl x₀) hz₀ z hz
      rcases specLE_sum_iff.mp hz₀c with ⟨_, c₀, _, rfl, _⟩ | ⟨_, _, h, _, _⟩
      · rcases specLE_sum_iff.mp hzc with ⟨x, _, rfl, _, _⟩ | ⟨_, _, _, h, _⟩
        · exact ⟨x, rfl⟩
        · cases h
      · cases h
    let D₀ : Set X := Sum.inl ⁻¹' D
    have hD₀dir : DirectedOn SpecLE D₀ := fun a ha b hb ↦ by
      obtain ⟨c, hcD, hac, hbc⟩ := hdir (Sum.inl a) ha (Sum.inl b) hb
      obtain ⟨c₀, rfl⟩ := hD_inl c hcD
      refine ⟨c₀, hcD, ?_, ?_⟩
      · rcases specLE_sum_iff.mp hac with ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
        · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
        · cases h1
      · rcases specLE_sum_iff.mp hbc with ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
        · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
        · cases h1
    obtain ⟨s₀, hs₀LUB, hs₀Cl⟩ := hX.exists_lub_and_mem_closure D₀ ⟨x₀, hz₀⟩ hD₀dir
    refine ⟨Sum.inl s₀, ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
    · obtain ⟨x, rfl⟩ := hD_inl z hz
      exact specLE_sum_iff.mpr (Or.inl ⟨x, s₀, rfl, rfl, hs₀LUB.1 x hz⟩)
    · cases u with
      | inr y =>
        rcases specLE_sum_iff.mp (hu (Sum.inl x₀) hz₀) with ⟨_, _, _, h, _⟩ | ⟨_, _, h, _, _⟩ <;>
          cases h
      | inl u₀ =>
        refine specLE_sum_iff.mpr (Or.inl ⟨s₀, u₀, rfl, rfl, hs₀LUB.2 u₀ fun d hd ↦ ?_⟩)
        rcases specLE_sum_iff.mp (hu (Sum.inl d) hd) with ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
        · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
        · cases h1
    · rw [mem_closure_iff] at hs₀Cl ⊢
      intro W hWo hsW
      obtain ⟨d, hdW, hdD₀⟩ := hs₀Cl (Sum.inl ⁻¹' W) (hWo.preimage continuous_inl) hsW
      exact ⟨Sum.inl d, hdW, hdD₀⟩
  | inr y₀ =>
    have hD_inr : ∀ z ∈ D, ∃ y, z = Sum.inr y := fun z hz ↦ by
      obtain ⟨c, _, hz₀c, hzc⟩ := hdir (Sum.inr y₀) hz₀ z hz
      rcases specLE_sum_iff.mp hz₀c with ⟨_, _, h, _, _⟩ | ⟨_, c₀, _, rfl, _⟩
      · cases h
      · rcases specLE_sum_iff.mp hzc with ⟨_, _, _, h, _⟩ | ⟨y, _, rfl, _, _⟩
        · cases h
        · exact ⟨y, rfl⟩
    let D₀ : Set Y := Sum.inr ⁻¹' D
    have hD₀dir : DirectedOn SpecLE D₀ := fun a ha b hb ↦ by
      obtain ⟨c, hcD, hac, hbc⟩ := hdir (Sum.inr a) ha (Sum.inr b) hb
      obtain ⟨c₀, rfl⟩ := hD_inr c hcD
      refine ⟨c₀, hcD, ?_, ?_⟩
      · rcases specLE_sum_iff.mp hac with ⟨_, _, h1, _, _⟩ | ⟨_, _, h1, h2, h⟩
        · cases h1
        · cases Sum.inr_injective h1; cases Sum.inr_injective h2; exact h
      · rcases specLE_sum_iff.mp hbc with ⟨_, _, h1, _, _⟩ | ⟨_, _, h1, h2, h⟩
        · cases h1
        · cases Sum.inr_injective h1; cases Sum.inr_injective h2; exact h
    obtain ⟨s₀, hs₀LUB, hs₀Cl⟩ := hY.exists_lub_and_mem_closure D₀ ⟨y₀, hz₀⟩ hD₀dir
    refine ⟨Sum.inr s₀, ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
    · obtain ⟨y, rfl⟩ := hD_inr z hz
      exact specLE_sum_iff.mpr (Or.inr ⟨y, s₀, rfl, rfl, hs₀LUB.1 y hz⟩)
    · cases u with
      | inl x =>
        rcases specLE_sum_iff.mp (hu (Sum.inr y₀) hz₀) with ⟨_, _, h, _, _⟩ | ⟨_, _, _, h, _⟩ <;>
          cases h
      | inr u₀ =>
        refine specLE_sum_iff.mpr (Or.inr ⟨s₀, u₀, rfl, rfl, hs₀LUB.2 u₀ fun d hd ↦ ?_⟩)
        rcases specLE_sum_iff.mp (hu (Sum.inr d) hd) with ⟨_, _, h1, _, _⟩ | ⟨_, _, h1, h2, h⟩
        · cases h1
        · cases Sum.inr_injective h1; cases Sum.inr_injective h2; exact h
    · rw [mem_closure_iff] at hs₀Cl ⊢
      intro W hWo hsW
      obtain ⟨d, hdW, hdD₀⟩ := hs₀Cl (Sum.inr ⁻¹' W) (hWo.preimage continuous_inr) hsW
      exact ⟨Sum.inr d, hdW, hdD₀⟩

private lemma scottTopology_left_of_sum (hS : ScottTopologySpace (X ⊕ Y)) :
    ScottTopologySpace X := by
  refine ⟨fun U ↦ ?_⟩
  have h1 : IsOpen (Sum.inl '' U : Set (X ⊕ Y)) ↔ IsOpen U :=
    ⟨fun h ↦ by simpa [preimage_image_eq _ Sum.inl_injective] using h.preimage continuous_inl,
     isOpenMap_inl U⟩
  have h2 : IsScottOpenSpec (Sum.inl '' U : Set (X ⊕ Y)) ↔ IsScottOpenSpec U := by
    constructor
    · rintro ⟨hsat, hdir⟩
      have hUsat : IsSaturated U := by
        have := (isSaturated_sum_iff.mp hsat).1
        rwa [preimage_image_eq _ Sum.inl_injective] at this
      refine ⟨hUsat, fun D hDne hDdir s hsLUB hsU ↦ ?_⟩
      have hD'dir : DirectedOn SpecLE (Sum.inl '' D : Set (X ⊕ Y)) := by
        rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
        obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
        exact ⟨Sum.inl c, ⟨c, hc, rfl⟩,
          specLE_sum_iff.mpr (Or.inl ⟨a, c, rfl, rfl, hac⟩),
          specLE_sum_iff.mpr (Or.inl ⟨b, c, rfl, rfl, hbc⟩)⟩
      have hLUB' : IsSpecLUB (Sum.inl '' D : Set (X ⊕ Y)) (Sum.inl s) :=
        ⟨by rintro _ ⟨d, hd, rfl⟩; exact specLE_sum_iff.mpr (Or.inl ⟨d, s, rfl, rfl, hsLUB.1 d hd⟩),
         fun u hu ↦ by
          obtain ⟨d₀, hd₀⟩ := hDne
          cases u with
          | inr y =>
            rcases specLE_sum_iff.mp (hu (Sum.inl d₀) ⟨d₀, hd₀, rfl⟩) with
              ⟨_, _, _, h, _⟩ | ⟨_, _, h, _, _⟩ <;> cases h
          | inl u₀ =>
            refine specLE_sum_iff.mpr (Or.inl ⟨s, u₀, rfl, rfl, hsLUB.2 u₀ fun d hd ↦ ?_⟩)
            rcases specLE_sum_iff.mp (hu (Sum.inl d) ⟨d, hd, rfl⟩) with
              ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
            · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
            · cases h1⟩
      obtain ⟨_, ⟨d, hd, rfl⟩, ⟨a, haU, haEq⟩⟩ :=
        hdir (Sum.inl '' D) (hDne.image _) hD'dir (Sum.inl s) hLUB' ⟨s, hsU, rfl⟩
      exact ⟨d, hd, Sum.inl_injective haEq ▸ haU⟩
    · rintro ⟨hUsat, hUdir⟩
      have hsat : IsSaturated (Sum.inl '' U : Set (X ⊕ Y)) := by
        refine isSaturated_sum_iff.mpr ⟨by rwa [preimage_image_eq _ Sum.inl_injective], ?_⟩
        have : (Sum.inr ⁻¹' (Sum.inl '' U : Set (X ⊕ Y))) = ∅ := by ext y; simp
        rw [this]; exact isOpen_empty.isSaturated
      refine ⟨hsat, fun D hDne hDdir s hsLUB hsW ↦ ?_⟩
      obtain ⟨s₀, hs₀U, rfl⟩ := hsW
      have hD_inl : ∀ z ∈ D, ∃ x, z = Sum.inl x := fun z hz ↦ by
        rcases specLE_sum_iff.mp (hsLUB.1 z hz) with ⟨x, _, rfl, _, _⟩ | ⟨_, _, _, h, _⟩
        · exact ⟨x, rfl⟩
        · cases h
      let D₀ : Set X := Sum.inl ⁻¹' D
      have hD₀ne : D₀.Nonempty := by
        obtain ⟨z, hz⟩ := hDne; obtain ⟨x, rfl⟩ := hD_inl z hz; exact ⟨x, hz⟩
      have hD₀dir : DirectedOn SpecLE D₀ := fun a ha b hb ↦ by
        obtain ⟨c, hcD, hac, hbc⟩ := hDdir (Sum.inl a) ha (Sum.inl b) hb
        obtain ⟨c₀, rfl⟩ := hD_inl c hcD
        refine ⟨c₀, hcD, ?_, ?_⟩
        · rcases specLE_sum_iff.mp hac with ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
          · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
          · cases h1
        · rcases specLE_sum_iff.mp hbc with ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
          · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
          · cases h1
      have hLUB₀ : IsSpecLUB D₀ s₀ := by
        refine ⟨fun d hd ↦ ?_, fun u hu ↦ ?_⟩
        · rcases specLE_sum_iff.mp (hsLUB.1 (Sum.inl d) hd) with
            ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
          · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
          · cases h1
        · have hub : ∀ z ∈ D, SpecLE z (Sum.inl u) := fun z hz ↦ by
            obtain ⟨d, rfl⟩ := hD_inl z hz
            exact specLE_sum_iff.mpr (Or.inl ⟨d, u, rfl, rfl, hu d hz⟩)
          rcases specLE_sum_iff.mp (hsLUB.2 (Sum.inl u) hub) with
            ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
          · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
          · cases h1
      obtain ⟨d, hdD₀, hdU⟩ := hUdir D₀ hD₀ne hD₀dir s₀ hLUB₀ hs₀U
      exact ⟨Sum.inl d, hdD₀, ⟨d, hdU, rfl⟩⟩
  rw [← h1, hS.isOpen_iff_isScottOpenSpec, h2]

private lemma coreCompact_sum (hX : CoreCompactSpace X) (hY : CoreCompactSpace Y) :
    CoreCompactSpace (X ⊕ Y) := by
  refine ⟨fun U hUo z hzU ↦ ?_⟩
  cases z with
  | inl x =>
    obtain ⟨V, hVo, hxV, hVU, hwb⟩ := hX.exists_wayBelowOpen _ (hUo.preimage continuous_inl) x hzU
    refine ⟨Sum.inl '' V, isOpenMap_inl V hVo, ⟨x, hxV, rfl⟩, image_subset_iff.mpr hVU,
      fun 𝒰 h𝒰o hcov ↦ ?_⟩
    obtain ⟨ℱ₀, hℱ₀sub, hℱ₀fin, hℱ₀cov⟩ := hwb ((fun W ↦ Sum.inl ⁻¹' W) '' 𝒰)
      (by rintro _ ⟨W, hW, rfl⟩; exact (h𝒰o W hW).preimage continuous_inl)
      (fun a ha ↦ by
        obtain ⟨W, hW𝒰, haW⟩ := mem_sUnion.mp (hcov ha)
        exact mem_sUnion.mpr ⟨Sum.inl ⁻¹' W, ⟨W, hW𝒰, rfl⟩, haW⟩)
    choose g hg𝒰 hgeq using fun W₀ (hW₀ : W₀ ∈ ℱ₀) ↦ hℱ₀sub hW₀
    have := hℱ₀fin.to_subtype
    refine ⟨range (fun p : ℱ₀ ↦ g p.val p.property), ?_, finite_range _, ?_⟩
    · rintro _ ⟨p, rfl⟩; exact hg𝒰 p.val p.property
    · rintro _ ⟨a, haV, rfl⟩
      obtain ⟨W₀, hW₀, haW₀⟩ := mem_sUnion.mp (hℱ₀cov haV)
      refine mem_sUnion.mpr ⟨g W₀ hW₀, ⟨⟨W₀, hW₀⟩, rfl⟩, ?_⟩
      have hEq : Sum.inl ⁻¹' g W₀ hW₀ = W₀ := hgeq W₀ hW₀
      have : a ∈ Sum.inl ⁻¹' g W₀ hW₀ := by rw [hEq]; exact haW₀
      exact this
  | inr y =>
    obtain ⟨V, hVo, hyV, hVU, hwb⟩ := hY.exists_wayBelowOpen _ (hUo.preimage continuous_inr) y hzU
    refine ⟨Sum.inr '' V, isOpenMap_inr V hVo, ⟨y, hyV, rfl⟩, image_subset_iff.mpr hVU,
      fun 𝒰 h𝒰o hcov ↦ ?_⟩
    obtain ⟨ℱ₀, hℱ₀sub, hℱ₀fin, hℱ₀cov⟩ := hwb ((fun W ↦ Sum.inr ⁻¹' W) '' 𝒰)
      (by rintro _ ⟨W, hW, rfl⟩; exact (h𝒰o W hW).preimage continuous_inr)
      (fun b hb ↦ by
        obtain ⟨W, hW𝒰, hbW⟩ := mem_sUnion.mp (hcov hb)
        exact mem_sUnion.mpr ⟨Sum.inr ⁻¹' W, ⟨W, hW𝒰, rfl⟩, hbW⟩)
    choose g hg𝒰 hgeq using fun W₀ (hW₀ : W₀ ∈ ℱ₀) ↦ hℱ₀sub hW₀
    have := hℱ₀fin.to_subtype
    refine ⟨range (fun p : ℱ₀ ↦ g p.val p.property), ?_, finite_range _, ?_⟩
    · rintro _ ⟨p, rfl⟩; exact hg𝒰 p.val p.property
    · rintro _ ⟨b, hbV, rfl⟩
      obtain ⟨W₀, hW₀, hbW₀⟩ := mem_sUnion.mp (hℱ₀cov hbV)
      refine mem_sUnion.mpr ⟨g W₀ hW₀, ⟨⟨W₀, hW₀⟩, rfl⟩, ?_⟩
      have hEq : Sum.inr ⁻¹' g W₀ hW₀ = W₀ := hgeq W₀ hW₀
      have : b ∈ Sum.inr ⁻¹' g W₀ hW₀ := by rw [hEq]; exact hbW₀
      exact this

private lemma coherentSpace_sum (hX : CoherentSpace X) (hY : CoherentSpace Y) :
    CoherentSpace (X ⊕ Y) := by
  refine ⟨fun K₁ K₂ hc1 hs1 hc2 hs2 ↦ ?_⟩
  exact isCompact_sum_iff.mpr
    ⟨hX.isCompact_inter _ _ (isCompact_sum_iff.mp hc1).1 (isSaturated_sum_iff.mp hs1).1
       (isCompact_sum_iff.mp hc2).1 (isSaturated_sum_iff.mp hs2).1,
     hY.isCompact_inter _ _ (isCompact_sum_iff.mp hc1).2 (isSaturated_sum_iff.mp hs1).2
       (isCompact_sum_iff.mp hc2).2 (isSaturated_sum_iff.mp hs2).2⟩

private lemma compactSpace_left_of_sum (h : CompactSpace (X ⊕ Y)) : CompactSpace X := by
  rw [← isCompact_univ_iff]
  exact (isCompact_sum_iff.mp h.isCompact_univ).1

private lemma locallyCompact_left_of_sum (hLC : LocallyCompactSpace (X ⊕ Y)) :
    LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  obtain ⟨K, hKnhds, hKU, hKcomp⟩ := hLC.local_compact_nhds (Sum.inl x) (Sum.inl '' U)
    ((isOpenMap_inl U hUo).mem_nhds ⟨x, hxU, rfl⟩)
  refine ⟨Sum.inl ⁻¹' K, continuous_inl.continuousAt.preimage_mem_nhds hKnhds,
    fun a ha ↦ ?_, (isCompact_sum_iff.mp hKcomp).1⟩
  obtain ⟨b, hbU, hEq⟩ := hKU ha
  exact Sum.inl_injective hEq ▸ hUs hbU

private lemma baireSpace_right_of_sum (hB : BaireSpace (X ⊕ Y)) : BaireSpace Y := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  let g : ℕ → Set (X ⊕ Y) := fun n ↦ (Sum.inl '' univ) ∪ (Sum.inr '' f n)
  have hgo : ∀ n, IsOpen (g n) := fun n ↦
    (isOpenMap_inl univ isOpen_univ).union (isOpenMap_inr (f n) (hfo n))
  have hgd : ∀ n, Dense (g n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro W hWo ⟨z, hzW⟩
    cases z with
    | inl x => exact ⟨Sum.inl x, hzW, Or.inl ⟨x, trivial, rfl⟩⟩
    | inr y =>
      obtain ⟨b, hbW, hbf⟩ := dense_iff_inter_open.mp (hfd n)
        (Sum.inr ⁻¹' W) (hWo.preimage continuous_inr) ⟨y, hzW⟩
      exact ⟨Sum.inr b, hbW, Or.inr ⟨b, hbf, rfl⟩⟩
  have hinter := hB.baire_property g hgo hgd
  rw [dense_iff_inter_open]
  intro V hVo hVne
  obtain ⟨z, ⟨b, hbV, rfl⟩, hzg⟩ := dense_iff_inter_open.mp hinter
    (Sum.inr '' V) (isOpenMap_inr V hVo) (hVne.image Sum.inr)
  refine ⟨b, hbV, mem_iInter.mpr fun n ↦ ?_⟩
  rcases mem_iInter.mp hzg n with ⟨_, _, h⟩ | ⟨c, hcf, hEq⟩
  · cases h
  · exact Sum.inr_injective hEq ▸ hcf

private lemma wellFiltered_left_of_sum (hWF : WellFilteredSpace (X ⊕ Y)) : WellFilteredSpace X := by
  refine ⟨fun 𝒦 h𝒦ne h𝒦dir h𝒦cs U hUo hsub ↦ ?_⟩
  let 𝒦' : Set (Set (X ⊕ Y)) := (fun K ↦ Sum.inl '' K) '' 𝒦
  obtain ⟨K', ⟨K, hK𝒦, rfl⟩, hK'sub⟩ := hWF.exists_subset_of_sInter_subset 𝒦' (h𝒦ne.image _)
    (by
      rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
      obtain ⟨K₃, hK₃, h31, h32⟩ := h𝒦dir K₁ hK₁ K₂ hK₂
      exact ⟨Sum.inl '' K₃, ⟨K₃, hK₃, rfl⟩, image_mono h31, image_mono h32⟩)
    (by
      rintro _ ⟨K, hK, rfl⟩
      refine ⟨(h𝒦cs K hK).1.image continuous_inl, ?_⟩
      refine isSaturated_sum_iff.mpr
        ⟨by rw [preimage_image_eq _ Sum.inl_injective]; exact (h𝒦cs K hK).2, ?_⟩
      have : (Sum.inr ⁻¹' (Sum.inl '' K : Set (X ⊕ Y))) = ∅ := by ext y; simp
      rw [this]; exact isOpen_empty.isSaturated)
    (Sum.inl '' U) (isOpenMap_inl U hUo)
    (by
      intro z hz
      obtain ⟨K₀, hK₀⟩ := h𝒦ne
      obtain ⟨x, _, rfl⟩ := hz (Sum.inl '' K₀) ⟨K₀, hK₀, rfl⟩
      have hx : x ∈ ⋂₀ 𝒦 := fun K hK ↦ by
        obtain ⟨a, haK, haEq⟩ := hz (Sum.inl '' K) ⟨K, hK, rfl⟩
        exact Sum.inl_injective haEq ▸ haK
      exact ⟨x, hsub hx, rfl⟩)
  exact ⟨K, hK𝒦, fun x hx ↦ by
    obtain ⟨a, haU, haEq⟩ := hK'sub ⟨x, hx, rfl⟩
    exact Sum.inl_injective haEq ▸ haU⟩

end DisjointSum

/-! ## Part 3: `TopExt X` (adjoining an isolated dense specialisation top `top`) -/

section TopExt

/-- `TopExt X` adjoins an isolated dense specialisation top `top` to `X`. -/
private inductive TopExt (X : Type) : Type
  | top : TopExt X
  | coe : X → TopExt X

namespace TopExt

private lemma coe_injective {X : Type} : Function.Injective (coe : X → TopExt X) :=
  fun _ _ h ↦ by injection h

@[instance_reducible]
private def instTop (X : Type) [TopologicalSpace X] : TopologicalSpace (TopExt X) where
  IsOpen U := U = ∅ ∨ (top ∈ U ∧ IsOpen (coe ⁻¹' U))
  isOpen_univ := Or.inr ⟨trivial, isOpen_univ⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hUt, hUo⟩
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | ⟨hVt, hVo⟩
      · exact Or.inl (inter_empty U)
      · exact Or.inr ⟨⟨hUt, hVt⟩, hUo.inter hVo⟩
  isOpen_sUnion S hS := by
    by_cases hne : (⋃₀ S).Nonempty
    · obtain ⟨z, hz⟩ := hne
      obtain ⟨U, hUS, hzU⟩ := mem_sUnion.mp hz
      have htop : (top : TopExt X) ∈ ⋃₀ S := by
        rcases hS U hUS with rfl | ⟨hUt, _⟩
        · exact hzU.elim
        · exact mem_sUnion.mpr ⟨U, hUS, hUt⟩
      refine Or.inr ⟨htop, ?_⟩
      rw [preimage_sUnion]
      refine isOpen_biUnion fun V hVS ↦ ?_
      rcases hS V hVS with rfl | ⟨_, hVo⟩
      · exact isOpen_empty
      · exact hVo
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.mp hne)

section TEProps

variable {X : Type} [TopologicalSpace X]

attribute [local instance] instTop

omit [TopologicalSpace X] in
private lemma preimage_coe_insert (U : Set X) :
    (coe : X → TopExt X) ⁻¹' insert top (coe '' U) = U := by
  ext x
  constructor
  · rintro (h | ⟨a, haU, haeq⟩)
    · cases h
    · exact coe_injective haeq ▸ haU
  · intro hx; exact Or.inr ⟨x, hx, rfl⟩

private lemma isOpen_insert {U : Set X} (hU : IsOpen U) :
    IsOpen (insert (top : TopExt X) (coe '' U)) :=
  Or.inr ⟨Or.inl rfl, by rwa [preimage_coe_insert]⟩

private lemma isOpen_preimage_coe {U : Set (TopExt X)} (hU : IsOpen U) :
    IsOpen ((coe : X → TopExt X) ⁻¹' U) := by
  rcases hU with rfl | ⟨_, hUo⟩
  · exact isOpen_empty
  · exact hUo

private lemma isOpen_singleton_top : IsOpen ({(top : TopExt X)} : Set (TopExt X)) :=
  Or.inr ⟨rfl, by
    have : (coe : X → TopExt X) ⁻¹' {top} = ∅ := by ext x; simp
    rw [this]; exact isOpen_empty⟩

private lemma isClosedEmbedding_coe : IsClosedEmbedding (coe : X → TopExt X) := by
  have hcont : Continuous (coe : X → TopExt X) := by
    rw [continuous_def]; exact fun _ hU ↦ isOpen_preimage_coe hU
  have hcl : IsClosed (range (coe : X → TopExt X)) := by
    rw [← isOpen_compl_iff]
    have heq : (range (coe : X → TopExt X))ᶜ = {top} := by
      ext z; cases z with
      | top => exact ⟨fun _ ↦ rfl, fun _ ⟨_, h⟩ ↦ by cases h⟩
      | coe x => exact ⟨fun h ↦ (h ⟨x, rfl⟩).elim, fun h ↦ by cases h⟩
    rw [heq]; exact isOpen_singleton_top
  have hind : IsInducing (coe : X → TopExt X) := by
    rw [isInducing_iff]
    apply TopologicalSpace.ext
    funext U
    apply propext
    constructor
    · intro hUo
      exact ⟨insert top (coe '' U), isOpen_insert hUo, preimage_coe_insert U⟩
    · rintro ⟨V, hVo, rfl⟩
      exact isOpen_preimage_coe hVo
  exact ⟨⟨hind, coe_injective⟩, hcl⟩

private lemma baireSpace_te : BaireSpace (TopExt X) := by
  refine ⟨fun f hf_open hf_dense ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  have htopU : (top : TopExt X) ∈ U := by
    rcases hUo with rfl | ⟨hUt, _⟩
    · exact absurd rfl hUne.ne_empty
    · exact hUt
  refine ⟨top, htopU, mem_iInter.mpr fun n ↦ ?_⟩
  rcases hf_open n with hEq | ⟨hft, _⟩
  · obtain ⟨z, _, hz⟩ := dense_iff_inter_open.mp (hf_dense n) univ isOpen_univ ⟨top, trivial⟩
    rw [hEq] at hz; exact hz.elim
  · exact hft

private lemma t0Space_te [T0Space X] : T0Space (TopExt X) := by
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | top =>
    cases b with
    | top => rfl
    | coe y => cases (hab.mem_open_iff isOpen_singleton_top).mp rfl
  | coe x =>
    cases b with
    | top => cases (hab.mem_open_iff isOpen_singleton_top).mpr rfl
    | coe y =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen]
      intro U hUo
      have h := hab.mem_open_iff (isOpen_insert hUo)
      constructor
      · intro hx
        rcases h.mp (Or.inr ⟨x, hx, rfl⟩) with h1 | ⟨a, haU, haeq⟩
        · cases h1
        · exact coe_injective haeq ▸ haU
      · intro hy
        rcases h.mpr (Or.inr ⟨y, hy, rfl⟩) with h1 | ⟨a, haU, haeq⟩
        · cases h1
        · exact coe_injective haeq ▸ haU

private lemma not_t1Space_te [Nonempty X] : ¬T1Space (TopExt X) := by
  intro hT1
  obtain ⟨x⟩ := ‹Nonempty X›
  have hopen : IsOpen ({(top : TopExt X)}ᶜ : Set (TopExt X)) := isClosed_singleton.isOpen_compl
  rcases hopen with hEq | ⟨hUt, _⟩
  · have : (coe x : TopExt X) ∈ ({(top : TopExt X)}ᶜ : Set (TopExt X)) := fun h ↦ by cases h
    rw [hEq] at this; exact this
  · exact hUt rfl

private lemma specLE_te_iff {a b : TopExt X} :
    SpecLE a b ↔ b = top ∨ ∃ x y, a = coe x ∧ b = coe y ∧ SpecLE x y := by
  rw [specLE_iff_forall_isOpen]
  cases b with
  | top =>
    constructor
    · intro _; exact Or.inl rfl
    · intro _ U hUo haU
      rcases hUo with rfl | ⟨hUt, _⟩
      · exact haU.elim
      · exact hUt
  | coe y =>
    cases a with
    | top =>
      constructor
      · intro h; cases (h {top} isOpen_singleton_top rfl)
      · rintro (h | ⟨_, _, h, _, _⟩) <;> cases h
    | coe x =>
      constructor
      · intro h
        refine Or.inr ⟨x, y, rfl, rfl, specLE_iff_forall_isOpen.mpr fun U hUo hxU ↦ ?_⟩
        rcases h (insert top (coe '' U)) (isOpen_insert hUo) (Or.inr ⟨x, hxU, rfl⟩) with
          h1 | ⟨a, haU, haeq⟩
        · cases h1
        · exact coe_injective haeq ▸ haU
      · rintro (h | ⟨_, _, h1, h2, hxy⟩)
        · cases h
        · cases coe_injective h1; cases coe_injective h2
          intro U hUo hxU
          exact specLE_iff_forall_isOpen.mp hxy (coe ⁻¹' U) (isOpen_preimage_coe hUo) hxU

private lemma isSaturated_te_iff {K : Set (TopExt X)} :
    IsSaturated K ↔ K = ∅ ∨ (top ∈ K ∧ IsSaturated ((coe : X → TopExt X) ⁻¹' K)) := by
  rw [isSaturated_iff_forall_specLE, isSaturated_iff_forall_specLE]
  constructor
  · intro h
    by_cases hne : K.Nonempty
    · obtain ⟨a, ha⟩ := hne
      refine Or.inr ⟨h a ha top (specLE_te_iff.mpr (Or.inl rfl)), fun x hx y hxy ↦ ?_⟩
      exact h (coe x) hx (coe y) (specLE_te_iff.mpr (Or.inr ⟨x, y, rfl, rfl, hxy⟩))
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.mp hne)
  · rintro (rfl | ⟨htop, hsat⟩) a ha b hab
    · exact ha.elim
    · rcases specLE_te_iff.mp hab with rfl | ⟨x, y, rfl, rfl, hxy⟩
      · exact htop
      · exact hsat x ha y hxy

private lemma isCompact_te_iff {K : Set (TopExt X)} :
    IsCompact K ↔ IsCompact ((coe : X → TopExt X) ⁻¹' K) := by
  constructor
  · intro hK
    have hK' : IsCompact (coe '' (coe ⁻¹' K)) := by
      have heq : (coe : X → TopExt X) '' (coe ⁻¹' K) = K ∩ range coe := by
        ext z
        cases z with
        | top => exact ⟨(by rintro ⟨_, _, h⟩; cases h), (by rintro ⟨_, _, h⟩; cases h)⟩
        | coe x => exact ⟨fun ⟨a, ha, h⟩ ↦ ⟨coe_injective h ▸ ha, x, rfl⟩,
            fun ⟨h, _⟩ ↦ ⟨x, h, rfl⟩⟩
      rw [heq]; exact hK.inter_right isClosedEmbedding_coe.isClosed_range
    exact isClosedEmbedding_coe.isEmbedding.isCompact_iff.mpr hK'
  · intro hK
    classical
    have hc : IsCompact (coe '' (coe ⁻¹' K)) := hK.image isClosedEmbedding_coe.continuous
    refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hUo fun z hz ↦ by
      rcases hz with ⟨x, hx, rfl⟩; exact hcov hx
    by_cases htop : (top : TopExt X) ∈ K
    · obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov htop)
      refine ⟨insert i₀ t, fun z hz ↦ ?_⟩
      cases z with
      | top => exact mem_biUnion (Finset.mem_insert_self i₀ t) hi₀
      | coe x =>
        obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht ⟨x, hz, rfl⟩)
        exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj
    · refine ⟨t, fun z hz ↦ ?_⟩
      cases z with
      | top => exact (htop hz).elim
      | coe x => exact ht ⟨x, hz, rfl⟩

private lemma tdSpace_te_iff : TDSpace (TopExt X) ↔ TDSpace X := by
  constructor
  · intro hTD
    refine ⟨fun x ↦ ?_⟩
    have := (hTD.isLocallyClosed_singleton (coe x)).preimage isClosedEmbedding_coe.continuous
    convert this using 1
    ext y; exact ⟨fun h ↦ h ▸ rfl, fun h ↦ coe_injective h⟩
  · intro hTD
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | top => exact isOpen_singleton_top.isLocallyClosed
    | coe x =>
      obtain ⟨U, F, hUo, hFc, hEq⟩ := hTD.isLocallyClosed_singleton x
      refine ⟨insert top (coe '' U), coe '' F, isOpen_insert hUo,
        isClosedEmbedding_coe.isClosedMap F hFc, ?_⟩
      ext z
      cases z with
      | top => exact ⟨(by intro h; cases h), (by rintro ⟨_, _, _, h⟩; cases h)⟩
      | coe y =>
        have hy : y = x ↔ y ∈ U ∧ y ∈ F := by
          simpa [Set.ext_iff] using congrFun (congrArg Membership.mem hEq) y
        constructor
        · intro h
          cases coe_injective h
          have h1 := hy.mp rfl
          exact ⟨Or.inr ⟨x, h1.1, rfl⟩, ⟨x, h1.2, rfl⟩⟩
        · rintro ⟨h1, ⟨b, hbF, hbeq⟩⟩
          cases coe_injective hbeq
          rcases h1 with h | ⟨a, haU, haeq⟩
          · cases h
          · cases coe_injective haeq
            exact congrArg coe (hy.mpr ⟨haU, hbF⟩)

private lemma dSpace_te [T0Space X] (hD : DSpace X) : DSpace (TopExt X) := by
  refine ⟨t0Space_te, fun D hDne hDdir ↦ ?_⟩
  by_cases htopD : (top : TopExt X) ∈ D
  · exact ⟨top, ⟨fun _ _ ↦ specLE_te_iff.mpr (Or.inl rfl), fun u hu ↦ hu top htopD⟩,
      subset_closure htopD⟩
  · let D₀ : Set X := coe ⁻¹' D
    have hDeq : D = coe '' D₀ := by
      ext z
      cases z with
      | top => exact ⟨fun h ↦ (htopD h).elim, fun ⟨_, _, h⟩ ↦ by cases h⟩
      | coe a => exact ⟨fun h ↦ ⟨a, h, rfl⟩, fun ⟨b, hb, h⟩ ↦ coe_injective h ▸ hb⟩
    have hD₀ne : D₀.Nonempty := by
      obtain ⟨z, hz⟩ := hDne
      cases z with
      | top => exact (htopD hz).elim
      | coe a => exact ⟨a, hz⟩
    have hD₀dir : DirectedOn SpecLE D₀ := fun a ha b hb ↦ by
      obtain ⟨c, hcD, hac, hbc⟩ := hDdir (coe a) ha (coe b) hb
      cases c with
      | top => exact (htopD hcD).elim
      | coe c₀ =>
        refine ⟨c₀, hcD, ?_, ?_⟩
        · rcases specLE_te_iff.mp hac with h | ⟨_, _, hx, hy, hxy⟩
          · cases h
          · cases coe_injective hx; cases coe_injective hy; exact hxy
        · rcases specLE_te_iff.mp hbc with h | ⟨_, _, hx, hy, hxy⟩
          · cases h
          · cases coe_injective hx; cases coe_injective hy; exact hxy
    obtain ⟨s₀, hs₀LUB, hs₀Cl⟩ := hD.exists_lub_and_mem_closure D₀ hD₀ne hD₀dir
    refine ⟨coe s₀, ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
    · rw [hDeq] at hz; obtain ⟨d, hd, rfl⟩ := hz
      exact specLE_te_iff.mpr (Or.inr ⟨d, s₀, rfl, rfl, hs₀LUB.1 d hd⟩)
    · cases u with
      | top => exact specLE_te_iff.mpr (Or.inl rfl)
      | coe u₀ =>
        refine specLE_te_iff.mpr (Or.inr ⟨s₀, u₀, rfl, rfl, hs₀LUB.2 u₀ fun d hd ↦ ?_⟩)
        rcases specLE_te_iff.mp (hu (coe d) hd) with h | ⟨_, _, hx, hy, hxy⟩
        · cases h
        · cases coe_injective hx; cases coe_injective hy; exact hxy
    · rw [mem_closure_iff] at hs₀Cl ⊢
      intro U hUo hsU
      obtain ⟨d, hdU, hdD₀⟩ := hs₀Cl (coe ⁻¹' U) (isOpen_preimage_coe hUo) hsU
      exact ⟨coe d, hdU, hdD₀⟩

private lemma not_scottTopology_te (h : ¬ScottTopologySpace X) :
    ¬ScottTopologySpace (TopExt X) := by
  intro hSc
  by_cases hdir : ∃ D : Set X, D.Nonempty ∧ DirectedOn SpecLE D ∧ ¬∃ u : X, ∀ d ∈ D, SpecLE d u
  · obtain ⟨D, hDne, hDdir, hno⟩ := hdir
    have hsc := (hSc.isOpen_iff_isScottOpenSpec {top}).mp isOpen_singleton_top
    let D' : Set (TopExt X) := coe '' D
    have hD'dir : DirectedOn SpecLE D' := by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
      exact ⟨coe c, ⟨c, hc, rfl⟩, specLE_te_iff.mpr (Or.inr ⟨a, c, rfl, rfl, hac⟩),
        specLE_te_iff.mpr (Or.inr ⟨b, c, rfl, rfl, hbc⟩)⟩
    have hLUB : IsSpecLUB D' top := by
      refine ⟨fun _ _ ↦ specLE_te_iff.mpr (Or.inl rfl), fun u hu ↦ ?_⟩
      cases u with
      | top => exact specLE_refl top
      | coe u₀ =>
        exfalso
        refine hno ⟨u₀, fun d hd ↦ ?_⟩
        rcases specLE_te_iff.mp (hu (coe d) ⟨d, hd, rfl⟩) with h | ⟨_, _, hx, hy, hxy⟩
        · cases h
        · cases coe_injective hx; cases coe_injective hy; exact hxy
    obtain ⟨_, ⟨d, _, rfl⟩, hz⟩ := hsc.2 D' (hDne.image _) hD'dir top hLUB rfl
    cases hz
  · push Not at hdir
    apply h
    refine ⟨fun U ↦ ?_⟩
    by_cases hU : U = ∅
    · subst hU
      exact ⟨fun _ ↦ ⟨isOpen_empty.isSaturated, fun _ _ _ _ _ he ↦ he.elim⟩,
        fun _ ↦ isOpen_empty⟩
    · let W : Set (TopExt X) := insert top (coe '' U)
      have hopen_iff : IsOpen W ↔ IsOpen U :=
        ⟨fun hWo ↦ by rw [← preimage_coe_insert U]; exact isOpen_preimage_coe hWo, isOpen_insert⟩
      have hsc_iff : IsScottOpenSpec W ↔ IsScottOpenSpec U := by
        constructor
        · rintro ⟨hWsat, hWdir⟩
          have hUsat : IsSaturated U := by
            rcases isSaturated_te_iff.mp hWsat with he | ⟨_, hpre⟩
            · exact absurd (he ▸ Or.inl rfl : (top : TopExt X) ∈ (∅ : Set (TopExt X))) id
            · rwa [preimage_coe_insert] at hpre
          refine ⟨hUsat, fun D hDne hDdir s hsLUB hsU ↦ ?_⟩
          let D' : Set (TopExt X) := coe '' D
          have hD'dir : DirectedOn SpecLE D' := by
            rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
            obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
            exact ⟨coe c, ⟨c, hc, rfl⟩, specLE_te_iff.mpr (Or.inr ⟨a, c, rfl, rfl, hac⟩),
              specLE_te_iff.mpr (Or.inr ⟨b, c, rfl, rfl, hbc⟩)⟩
          have hLUB' : IsSpecLUB D' (coe s) :=
            ⟨by rintro _ ⟨d, hd, rfl⟩
                exact specLE_te_iff.mpr (Or.inr ⟨d, s, rfl, rfl, hsLUB.1 d hd⟩),
             fun u hu ↦ by
              cases u with
              | top => exact specLE_te_iff.mpr (Or.inl rfl)
              | coe u₀ =>
                refine specLE_te_iff.mpr (Or.inr ⟨s, u₀, rfl, rfl, hsLUB.2 u₀ fun d hd ↦ ?_⟩)
                rcases specLE_te_iff.mp (hu (coe d) ⟨d, hd, rfl⟩) with h | ⟨_, _, hx, hy, hxy⟩
                · cases h
                · cases coe_injective hx; cases coe_injective hy; exact hxy⟩
          obtain ⟨_, ⟨d, hd, rfl⟩, hzW⟩ :=
            hWdir D' (hDne.image _) hD'dir (coe s) hLUB' (Or.inr ⟨s, hsU, rfl⟩)
          rcases hzW with h1 | ⟨a, haU, haeq⟩
          · cases h1
          · exact ⟨d, hd, coe_injective haeq ▸ haU⟩
        · rintro ⟨hUsat, hUdir⟩
          have hWsat : IsSaturated W :=
            isSaturated_te_iff.mpr (Or.inr ⟨Or.inl rfl, by rwa [preimage_coe_insert]⟩)
          refine ⟨hWsat, fun D hDne hDdir s hsLUB hsW ↦ ?_⟩
          by_cases htopD : (top : TopExt X) ∈ D
          · exact ⟨top, htopD, Or.inl rfl⟩
          · let D₀ : Set X := coe ⁻¹' D
            have hDeq : D = coe '' D₀ := by
              ext z
              cases z with
              | top => exact ⟨fun h ↦ (htopD h).elim, fun ⟨_, _, h⟩ ↦ by cases h⟩
              | coe a => exact ⟨fun h ↦ ⟨a, h, rfl⟩, fun ⟨b, hb, h⟩ ↦ coe_injective h ▸ hb⟩
            have hD₀ne : D₀.Nonempty := by
              obtain ⟨z, hz⟩ := hDne
              cases z with
              | top => exact (htopD hz).elim
              | coe a => exact ⟨a, hz⟩
            have hD₀dir : DirectedOn SpecLE D₀ := fun a ha b hb ↦ by
              obtain ⟨c, hcD, hac, hbc⟩ := hDdir (coe a) ha (coe b) hb
              cases c with
              | top => exact (htopD hcD).elim
              | coe c₀ =>
                refine ⟨c₀, hcD, ?_, ?_⟩
                · rcases specLE_te_iff.mp hac with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy
                · rcases specLE_te_iff.mp hbc with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy
            cases s with
            | top =>
              obtain ⟨u₀, hu₀⟩ := hdir D₀ hD₀ne hD₀dir
              have hub : ∀ z ∈ D, SpecLE z (coe u₀) := fun z hz ↦ by
                rw [hDeq] at hz; obtain ⟨d, hd, rfl⟩ := hz
                exact specLE_te_iff.mpr (Or.inr ⟨d, u₀, rfl, rfl, hu₀ d hd⟩)
              rcases specLE_te_iff.mp (hsLUB.2 (coe u₀) hub) with h | ⟨_, _, h, _, _⟩ <;> cases h
            | coe s₀ =>
              have hs₀U : s₀ ∈ U := by
                rcases hsW with h | ⟨a, haU, haeq⟩
                · cases h
                · exact coe_injective haeq ▸ haU
              have hlub₀ : IsSpecLUB D₀ s₀ :=
                ⟨fun d hd ↦ by
                  rcases specLE_te_iff.mp (hsLUB.1 (coe d) hd) with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy,
                 fun u hu ↦ by
                  have hub : ∀ z ∈ D, SpecLE z (coe u) := fun z hz ↦ by
                    rw [hDeq] at hz; obtain ⟨d, hd, rfl⟩ := hz
                    exact specLE_te_iff.mpr (Or.inr ⟨d, u, rfl, rfl, hu d hd⟩)
                  rcases specLE_te_iff.mp (hsLUB.2 (coe u) hub) with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy⟩
              obtain ⟨d, hdD₀, hdU⟩ := hUdir D₀ hD₀ne hD₀dir s₀ hlub₀ hs₀U
              exact ⟨coe d, hdD₀, Or.inr ⟨d, hdU, rfl⟩⟩
      rw [← hopen_iff, hSc.isOpen_iff_isScottOpenSpec, hsc_iff]

private lemma coreCompact_te (hCC : CoreCompactSpace X) : CoreCompactSpace (TopExt X) := by
  refine ⟨fun U hUo z hzU ↦ ?_⟩
  rcases hUo with rfl | ⟨hUt, hpre⟩
  · exact hzU.elim
  · cases z with
    | top =>
      refine ⟨{top}, isOpen_singleton_top, rfl, singleton_subset_iff.mpr hUt,
        fun 𝒰 _ hcov ↦ ?_⟩
      obtain ⟨W, hW𝒰, hWt⟩ := mem_sUnion.mp (hcov hUt)
      exact ⟨{W}, singleton_subset_iff.mpr hW𝒰, finite_singleton _,
        fun w hw ↦ mem_sUnion.mpr ⟨W, mem_singleton _, (mem_singleton_iff.mp hw) ▸ hWt⟩⟩
    | coe x =>
      obtain ⟨V₀, hV₀o, hxV₀, hV₀U, hwb⟩ := hCC.exists_wayBelowOpen _ hpre x hzU
      refine ⟨insert top (coe '' V₀), isOpen_insert hV₀o, Or.inr ⟨x, hxV₀, rfl⟩,
        by rintro w (rfl | ⟨y, hy, rfl⟩)
           · exact hUt
           · exact hV₀U hy, fun 𝒰 h𝒰o hcov ↦ ?_⟩
      obtain ⟨ℱ₀, hℱ₀sub, hℱ₀fin, hℱ₀cov⟩ := hwb ((fun W ↦ coe ⁻¹' W) '' 𝒰)
        (by rintro _ ⟨W, hW, rfl⟩; exact isOpen_preimage_coe (h𝒰o W hW))
        (fun y hy ↦ by
          obtain ⟨W, hW𝒰, hyW⟩ := mem_sUnion.mp (hcov hy)
          exact mem_sUnion.mpr ⟨coe ⁻¹' W, ⟨W, hW𝒰, rfl⟩, hyW⟩)
      obtain ⟨W₁, hW₁𝒰, hW₁t⟩ := mem_sUnion.mp (hcov hUt)
      choose g hg𝒰 hgeq using fun W₀ (hW₀ : W₀ ∈ ℱ₀) ↦ hℱ₀sub hW₀
      let ℱ : Set (Set (TopExt X)) := insert W₁ (range (fun p : ℱ₀ ↦ g p.val p.property))
      have := hℱ₀fin.to_subtype
      refine ⟨ℱ, ?_, (finite_range _).insert W₁, ?_⟩
      · rintro W (rfl | ⟨p, rfl⟩)
        · exact hW₁𝒰
        · exact hg𝒰 p.val p.property
      · rintro w (rfl | ⟨y, hyV₀, rfl⟩)
        · exact mem_sUnion.mpr ⟨W₁, Or.inl rfl, hW₁t⟩
        · obtain ⟨W₀, hW₀, hyW₀⟩ := mem_sUnion.mp (hℱ₀cov hyV₀)
          refine mem_sUnion.mpr ⟨g W₀ hW₀, Or.inr ⟨⟨W₀, hW₀⟩, rfl⟩, ?_⟩
          have hEq : coe ⁻¹' g W₀ hW₀ = W₀ := hgeq W₀ hW₀
          have : y ∈ coe ⁻¹' g W₀ hW₀ := by rw [hEq]; exact hyW₀
          exact this

private lemma coherentSpace_te (hC : CoherentSpace X) : CoherentSpace (TopExt X) := by
  refine ⟨fun K₁ K₂ hc1 hs1 hc2 hs2 ↦ ?_⟩
  rcases isSaturated_te_iff.mp hs1 with rfl | ⟨_, hsat1⟩
  · simp
  · rcases isSaturated_te_iff.mp hs2 with rfl | ⟨_, hsat2⟩
    · simp
    · exact isCompact_te_iff.mpr (hC.isCompact_inter _ _ (isCompact_te_iff.mp hc1) hsat1
        (isCompact_te_iff.mp hc2) hsat2)

private lemma compactSpace_of_te (h : CompactSpace (TopExt X)) : CompactSpace X := by
  rw [← isCompact_univ_iff]
  simpa using (isCompact_te_iff (K := (univ : Set (TopExt X)))).mp h.isCompact_univ

private lemma locallyCompact_of_te (hLC : LocallyCompactSpace (TopExt X)) :
    LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  obtain ⟨K, hKnhds, hKU, hKcomp⟩ := hLC.local_compact_nhds (coe x)
    (insert top (coe '' U)) ((isOpen_insert hUo).mem_nhds (Or.inr ⟨x, hxU, rfl⟩))
  refine ⟨coe ⁻¹' K, isClosedEmbedding_coe.continuous.continuousAt.preimage_mem_nhds hKnhds,
    fun y hy ↦ hUs ?_, isCompact_te_iff.mp hKcomp⟩
  rcases hKU hy with h | ⟨a, haU, haeq⟩
  · cases h
  · exact coe_injective haeq ▸ haU

private lemma wellFiltered_of_te (hWF : WellFilteredSpace (TopExt X)) : WellFilteredSpace X := by
  refine ⟨fun 𝒦 h𝒦ne h𝒦dir h𝒦cs U hUo hsub ↦ ?_⟩
  let lift : Set X → Set (TopExt X) := fun K ↦ insert top (coe '' K)
  obtain ⟨K', ⟨K, hK𝒦, rfl⟩, hK'sub⟩ := hWF.exists_subset_of_sInter_subset (lift '' 𝒦)
    (h𝒦ne.image lift)
    (by
      rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
      obtain ⟨K₃, hK₃, h31, h32⟩ := h𝒦dir K₁ hK₁ K₂ hK₂
      exact ⟨lift K₃, ⟨K₃, hK₃, rfl⟩, insert_subset_insert (image_mono h31),
        insert_subset_insert (image_mono h32)⟩)
    (by
      rintro _ ⟨K, hK, rfl⟩
      exact ⟨isCompact_te_iff.mpr (by rw [preimage_coe_insert]; exact (h𝒦cs K hK).1),
        isSaturated_te_iff.mpr
          (Or.inr ⟨Or.inl rfl, by rw [preimage_coe_insert]; exact (h𝒦cs K hK).2⟩)⟩)
    (lift U) (isOpen_insert hUo)
    (by
      intro z hz
      cases z with
      | top => exact Or.inl rfl
      | coe x =>
        have hx : x ∈ ⋂₀ 𝒦 := fun K hK ↦ by
          rcases hz (lift K) ⟨K, hK, rfl⟩ with h | ⟨a, haK, haEq⟩
          · cases h
          · exact coe_injective haEq ▸ haK
        exact Or.inr ⟨x, hsub hx, rfl⟩)
  refine ⟨K, hK𝒦, fun x hx ↦ ?_⟩
  rcases hK'sub (Or.inr ⟨x, hx, rfl⟩) with h | ⟨a, haU, haEq⟩
  · cases h
  · exact coe_injective haEq ▸ haU

end TEProps

end TopExt

end TopExt

/-! ## Part 4: The Two D4 `DomainProfiles` Baire Equivalences (`+240` points) -/

section Equivalences

private lemma nonempty_of_not_compactSpace {X : Type} [TopologicalSpace X]
    (h : ¬CompactSpace X) : Nonempty X := by
  by_contra hne
  rw [not_nonempty_iff] at hne
  exact h inferInstance

/-- `TBE-OP-6107 ↔ TBE-OP-6106`: Baire vs. non-Baire ZFC equivalence for non-`T_D`, non-Scott,
core-compact, coherent `d`-spaces via `X ⊕ NatCofinite` and `TopExt X`. -/
theorem op6107_iff_op6106 :
    DomainProfile00001000000100010000001 ↔ DomainProfile00001000000100010000000 := by
  constructor
  · rintro ⟨X, _, hT0, hNTD, hD, hNSc, hCC, hNC, hNLC, hCoh, hN1, _, hNCnt, hN2, hNWF⟩
    have : T0Space NatCofinite := by
      have := NatCofinite.t1Space_nc; infer_instance
    refine ⟨X ⊕ NatCofinite, inferInstance,
      t0Space_sum,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      dSpace_sum hD NatCofinite.dSpace_nc,
      fun h ↦ hNSc (scottTopology_left_of_sum h),
      coreCompact_sum hCC NatCofinite.coreCompact_nc,
      fun h ↦ hNC (compactSpace_left_of_sum h),
      fun h ↦ hNLC (locallyCompact_left_of_sum h),
      coherentSpace_sum hCoh NatCofinite.coherentSpace_nc,
      fun h ↦ hN1 (IsEmbedding.inl (Y := NatCofinite)).firstCountableTopology,
      fun h ↦ NatCofinite.not_baireSpace_nc (baireSpace_right_of_sum h),
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X NatCofinite)),
      fun h ↦ hN2 (IsEmbedding.inl (Y := NatCofinite)).secondCountableTopology,
      fun h ↦ hNWF (wellFiltered_left_of_sum h)⟩
  · rintro ⟨X, _, hT0, hNTD, hD, hNSc, hCC, hNC, hNLC, hCoh, hN1, _, hNCnt, hN2, hNWF⟩
    let := TopExt.instTop X
    refine ⟨TopExt X, TopExt.instTop X,
      TopExt.t0Space_te,
      fun h ↦ hNTD (TopExt.tdSpace_te_iff.mp h),
      TopExt.dSpace_te hD,
      TopExt.not_scottTopology_te hNSc,
      TopExt.coreCompact_te hCC,
      fun h ↦ hNC (TopExt.compactSpace_of_te h),
      fun h ↦ hNLC (TopExt.locallyCompact_of_te h),
      TopExt.coherentSpace_te hCoh,
      fun h ↦ hN1 TopExt.isClosedEmbedding_coe.isEmbedding.firstCountableTopology,
      TopExt.baireSpace_te,
      fun h ↦ hNCnt (Function.Injective.countable TopExt.coe_injective),
      fun h ↦ hN2 TopExt.isClosedEmbedding_coe.isEmbedding.secondCountableTopology,
      fun h ↦ hNWF (TopExt.wellFiltered_of_te h)⟩

/-- `TBE-OP-6159 ↔ TBE-OP-6158`: Baire vs. non-Baire ZFC equivalence for `T_D`, non-`T_1`,
non-Scott, core-compact, coherent `d`-spaces via `X ⊕ NatCofinite` and `TopExt X`. -/
theorem op6159_iff_op6158 :
    DomainProfile10001000000100010000001 ↔ DomainProfile10001000000100010000000 := by
  constructor
  · rintro ⟨X, _, hT0, hTD, hNT1, hD, hCC, hNC, hNLC, hCoh, hN1, _, hNSc, hNCnt, hN2, hNWF⟩
    have : T0Space NatCofinite := by
      have := NatCofinite.t1Space_nc; infer_instance
    refine ⟨X ⊕ NatCofinite, inferInstance,
      t0Space_sum,
      tdSpace_sum_iff.mpr ⟨hTD, NatCofinite.tdSpace_nc⟩,
      not_t1Space_sum_of_left hNT1,
      dSpace_sum hD NatCofinite.dSpace_nc,
      coreCompact_sum hCC NatCofinite.coreCompact_nc,
      fun h ↦ hNC (compactSpace_left_of_sum h),
      fun h ↦ hNLC (locallyCompact_left_of_sum h),
      coherentSpace_sum hCoh NatCofinite.coherentSpace_nc,
      fun h ↦ hN1 (IsEmbedding.inl (Y := NatCofinite)).firstCountableTopology,
      fun h ↦ NatCofinite.not_baireSpace_nc (baireSpace_right_of_sum h),
      fun h ↦ hNSc (scottTopology_left_of_sum h),
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X NatCofinite)),
      fun h ↦ hN2 (IsEmbedding.inl (Y := NatCofinite)).secondCountableTopology,
      fun h ↦ hNWF (wellFiltered_left_of_sum h)⟩
  · rintro ⟨X, _, hT0, hTD, _, hD, hCC, hNC, hNLC, hCoh, hN1, _, hNSc, hNCnt, hN2, hNWF⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := TopExt.instTop X
    refine ⟨TopExt X, TopExt.instTop X,
      TopExt.t0Space_te,
      TopExt.tdSpace_te_iff.mpr hTD,
      TopExt.not_t1Space_te,
      TopExt.dSpace_te hD,
      TopExt.coreCompact_te hCC,
      fun h ↦ hNC (TopExt.compactSpace_of_te h),
      fun h ↦ hNLC (TopExt.locallyCompact_of_te h),
      TopExt.coherentSpace_te hCoh,
      fun h ↦ hN1 TopExt.isClosedEmbedding_coe.isEmbedding.firstCountableTopology,
      TopExt.baireSpace_te,
      TopExt.not_scottTopology_te hNSc,
      fun h ↦ hNCnt (Function.Injective.countable TopExt.coe_injective),
      fun h ↦ hN2 TopExt.isClosedEmbedding_coe.isEmbedding.secondCountableTopology,
      fun h ↦ hNWF (TopExt.wellFiltered_of_te h)⟩

end Equivalences

end TopologyByExample.OpenProblems.Solutions.AgyProfilesDomainEquiv2
