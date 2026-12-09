/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# TBE-OP-4806: `α`-closed subspaces of `αα`-paracompact spaces are `αα`-paracompact

We prove `QagtPartQ1.AlZoubiAlphaClosedSubspaceOfAlphaAlphaParacompact` (Al-Zoubi, QAGT 28(1),
Question 3.10, p. 7): every `α`-closed subspace `A` of an `αα`-paracompact space `X` is
`αα`-paracompact.

## Proof

1. If `A` is `α`-closed in `X` and `U` is `α`-open in the subspace `A`, then `U ∪ Aᶜ` is `α`-open
   in `X`.
2. Given an `α`-open cover `𝒰` of a nonempty `α`-closed subspace `A`, the family
   `{U ∪ Aᶜ | U ∈ 𝒰}` is an `α`-open cover of `X`, so it has a locally finite `α`-open refinement
   `𝒱` in `X`.
3. Choosing for each `V ∈ 𝒱` a set `U_V ∈ 𝒰` with `V ⊆ U_V ∪ Aᶜ`, the family of sets
   `Q V = U_V ∩ (Subtype.val ⁻¹' interior (closure (interior V)))` is an `α`-open refinement of `𝒰`
   (as the intersection of an `α`-open set and an open set in `A` is `α`-open in `A`), covers `A`
   (since `V ⊆ interior (closure (interior V))`), and is locally finite in `A` (since any open set
   in `X` meeting `interior (closure (interior V))` meets `V`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4806

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1
open Set Filter Topology

/-- The intersection of an `α`-open set and an open set is `α`-open. -/
lemma isAlphaOpen_inter_open {Y : Type} [TopologicalSpace Y] {U O : Set Y}
    (hU : IsAlphaOpen U) (hO : IsOpen O) : IsAlphaOpen (U ∩ O) := by
  intro y ⟨hyU, hyO⟩
  have h1 : y ∈ interior (closure (interior U)) ∩ O := ⟨hU hyU, hyO⟩
  rw [← hO.interior_eq, ← interior_inter] at h1
  refine interior_mono ?_ h1
  intro z ⟨hzcl, hzO⟩
  have h2 : z ∈ closure (interior U ∩ O) := by
    rw [mem_closure_iff]
    intro W hWo hzW
    obtain ⟨w, hw, hwInt⟩ := mem_closure_iff.mp hzcl (W ∩ O) (hWo.inter hO) ⟨hzW, hzO⟩
    exact ⟨w, hw.1, hwInt, hw.2⟩
  have h3 : interior U ∩ O = interior (U ∩ O) := by
    rw [interior_inter, hO.interior_eq]
  rwa [← h3]

/-- If `A` is `α`-closed in `X` and `U` is `α`-open in `↥A`, then `Subtype.val '' U ∪ Aᶜ` is
`α`-open in `X`. -/
lemma isAlphaOpen_union_compl {X : Type} [TopologicalSpace X] {A : Set X}
    (hA : IsAlphaClosed A) {U : Set ↥A} (hU : IsAlphaOpen U) :
    IsAlphaOpen ((Subtype.val '' U) ∪ Aᶜ) := by
  let U' : Set X := (Subtype.val '' U) ∪ Aᶜ
  intro x hx
  rcases hx with ⟨a, haU, rfl⟩ | hxAc
  · have ha : a ∈ interior (closure (interior U)) := hU haU
    obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.mp (isOpen_interior (s := closure (interior U)))
    have haW : a.val ∈ W := by
      have : a ∈ Subtype.val ⁻¹' W := hWpre ▸ ha
      exact this
    have hWsub : W ⊆ closure (interior U') := by
      intro y hyW
      rw [mem_closure_iff]
      intro O hOo hyO
      let O' : Set X := O ∩ W
      have hO'o : IsOpen O' := hOo.inter hWo
      have hyO' : y ∈ O' := ⟨hyO, hyW⟩
      by_cases hhit : (O' ∩ interior Aᶜ).Nonempty
      · obtain ⟨z, hzO', hzInt⟩ := hhit
        exact ⟨z, hzO'.1, interior_mono subset_union_right hzInt⟩
      · rw [not_nonempty_iff_eq_empty] at hhit
        have hO'subA : O' ⊆ A := by
          intro z hzO'
          by_contra hzAc
          have hzcl : z ∈ closure (interior Aᶜ) := interior_subset (hA hzAc)
          obtain ⟨w, hwO', hwInt⟩ := mem_closure_iff.mp hzcl O' hO'o hzO'
          have : w ∈ O' ∩ interior Aᶜ := ⟨hwO', hwInt⟩
          rw [hhit] at this
          exact this
        let y' : ↥A := ⟨y, hO'subA hyO'⟩
        have hy'cl : y' ∈ closure (interior U) := by
          have : y' ∈ Subtype.val ⁻¹' W := hyW
          rw [hWpre] at this
          exact interior_subset this
        have hpreO'o : IsOpen (Subtype.val ⁻¹' O' : Set ↥A) := hO'o.preimage continuous_subtypeVal
        obtain ⟨b, hbO', hbInt⟩ := mem_closure_iff.mp hy'cl _ hpreO'o hyO'
        obtain ⟨G, hGo, hGpre⟩ := isOpen_induced_iff.mp (isOpen_interior (s := U))
        have hbG : b.val ∈ G := by
          have : b ∈ Subtype.val ⁻¹' G := hGpre ▸ hbInt
          exact this
        have hOGsub : O' ∩ G ⊆ U' := by
          intro z ⟨hzO', hzG⟩
          left
          refine ⟨⟨z, hO'subA hzO'⟩, ?_, rfl⟩
          have hzpre : (⟨z, hO'subA hzO'⟩ : ↥A) ∈ Subtype.val ⁻¹' G := hzG
          rw [hGpre] at hzpre
          exact interior_subset hzpre
        exact ⟨b.val, hbO'.1,
          interior_maximal hOGsub (hO'o.inter hGo) ⟨hbO', hbG⟩⟩
    exact interior_maximal hWsub hWo haW
  · exact interior_mono (closure_mono (interior_mono subset_union_right)) (hA hxAc)

/-- **TBE-OP-4806** holds: every `α`-closed subspace of an `αα`-paracompact space is
`αα`-paracompact. -/
theorem proved : QagtPartQ1.AlZoubiAlphaClosedSubspaceOfAlphaAlphaParacompact := by
  intro X _ A hX hA 𝒰 h𝒰o h𝒰cov
  by_cases hAne : A.Nonempty
  · have h𝒰ne : 𝒰.Nonempty := by
      obtain ⟨x, hxA⟩ := hAne
      have hmem : (⟨x, hxA⟩ : ↥A) ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
      obtain ⟨U, hU𝒰, _⟩ := hmem
      exact ⟨U, hU𝒰⟩
    let ext : Set ↥A → Set X := fun U ↦ (Subtype.val '' U) ∪ Aᶜ
    let 𝒰' : Set (Set X) := ext '' 𝒰
    have h𝒰'o : ∀ W ∈ 𝒰', IsAlphaOpen W := by
      rintro _ ⟨U, hU𝒰, rfl⟩
      exact isAlphaOpen_union_compl hA (h𝒰o U hU𝒰)
    have h𝒰'cov : ⋃₀ 𝒰' = univ := by
      ext x
      simp only [mem_sUnion, mem_univ, iff_true]
      by_cases hxA : x ∈ A
      · have hmem : (⟨x, hxA⟩ : ↥A) ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
        obtain ⟨U, hU𝒰, hxU⟩ := hmem
        exact ⟨ext U, ⟨U, hU𝒰, rfl⟩, Or.inl ⟨⟨x, hxA⟩, hxU, rfl⟩⟩
      · obtain ⟨U₀, hU₀𝒰⟩ := h𝒰ne
        exact ⟨ext U₀, ⟨U₀, hU₀𝒰, rfl⟩, Or.inr hxA⟩
    obtain ⟨𝒱, h𝒱ref, h𝒱cov, h𝒱lf⟩ := hX 𝒰' h𝒰'o h𝒰'cov
    have hchoose : ∀ V : 𝒱, ∃ U ∈ 𝒰, V.val ⊆ ext U := fun V ↦ by
      obtain ⟨_, ⟨U, hU𝒰, rfl⟩, hVU⟩ := (h𝒱ref V.val V.property).2
      exact ⟨U, hU𝒰, hVU⟩
    choose U_of hU_of_mem hU_of_sub using hchoose
    let Q : 𝒱 → Set ↥A := fun V ↦
      U_of V ∩ (Subtype.val ⁻¹' interior (closure (interior V.val)))
    let 𝒲 : Set (Set ↥A) := range Q
    refine ⟨𝒲, ?_, ?_, ?_⟩
    · rintro _ ⟨V, rfl⟩
      refine ⟨isAlphaOpen_inter_open (h𝒰o (U_of V) (hU_of_mem V))
        (isOpen_interior.preimage continuous_subtypeVal),
        U_of V, hU_of_mem V, inter_subset_left⟩
    · ext a
      simp only [mem_sUnion, mem_univ, iff_true]
      have haV : a.val ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; trivial
      obtain ⟨V, hV𝒱, haVmem⟩ := haV
      refine ⟨Q ⟨V, hV𝒱⟩, ⟨⟨V, hV𝒱⟩, rfl⟩, ?_, ?_⟩
      · rcases hU_of_sub ⟨V, hV𝒱⟩ haVmem with ⟨b, hbU, hba⟩ | haAc
        · have hab : b = a := Subtype.ext hba
          exact hab ▸ hbU
        · exact False.elim (haAc a.property)
      · exact (h𝒱ref V hV𝒱).1 haVmem
    · intro a
      obtain ⟨O, hOnhds, hOfin⟩ := h𝒱lf a.val
      obtain ⟨O₀, hO₀sub, hO₀o, haO₀⟩ := mem_nhds_iff.mp hOnhds
      refine ⟨Subtype.val ⁻¹' O₀, (hO₀o.preimage continuous_subtypeVal).mem_nhds haO₀, ?_⟩
      choose rep hrep using fun W : 𝒲 ↦ W.property
      have hrep_inj : Function.Injective rep := fun W₁ W₂ h ↦
        Subtype.ext (by rw [← hrep W₁, ← hrep W₂, h])
      have hsub : rep '' {W : 𝒲 | (W.val ∩ (Subtype.val ⁻¹' O₀)).Nonempty} ⊆
          {V : 𝒱 | (V.val ∩ O).Nonempty} := by
        rintro _ ⟨W, ⟨b, hbW, hbO₀⟩, rfl⟩
        rw [← hrep W] at hbW
        have hbcl : b.val ∈ closure (interior (rep W).val) := interior_subset hbW.2
        obtain ⟨z, hzO₀, hzInt⟩ := mem_closure_iff.mp hbcl O₀ hO₀o hbO₀
        exact ⟨z, interior_subset hzInt, hO₀sub hzO₀⟩
      exact (hOfin.subset hsub).of_finite_image hrep_inj.injOn
  · refine ⟨∅, fun _ h ↦ False.elim h, ?_, ?_⟩
    · ext a
      exact False.elim (hAne ⟨a.val, a.property⟩)
    · intro a
      exact False.elim (hAne ⟨a.val, a.property⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp4806
