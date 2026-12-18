/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Zorn
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesPseudoArc

/-!
# Punctured continua completing locally compact Polish spaces

We first prove Whyburn's non-cut-point theorem (`exists_nonCutPoint_of_compact_t2_connected`):
every nontrivial compact Hausdorff connected space has a point whose complement is connected.
From this and generic lemmas for puncturing a compact metrizable continuum at a non-cut point, we
construct four non-compact, locally compact, connected Polish spaces:

* `PuncturedPseudoArc`: the pseudo-arc with a non-cut point removed (connected, totally path
  disconnected, without a countable dispersion set).
* `PuncturedArclessDecomposable`: the arcless hereditarily decomposable continuum with a non-cut
  point removed (connected, totally path disconnected, with a countable dispersion set).
* `PuncturedClosedSineCurve`: the closed topologist's sine curve with `(1, sin 1)` removed
  (connected, not path connected, not totally path disconnected, with a countable dispersion set).
* `PuncturedExtendedSineCurve`: the extended topologist's sine curve with `(1, 1)` removed
  (path connected, not locally connected, with a countable dispersion set).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Real

namespace TopologyByExample

/-! ### Whyburn's non-cut-point theorem -/

section NonCutPoint

variable {K : Type*} [TopologicalSpace K]

/-- If `U` is a nonempty open set in a preconnected space with `x ∉ U` and `U ∪ {x}` closed, then
`Uᶜ` is preconnected. -/
private theorem isPreconnected_compl_of_open_union_singleton_closed [PreconnectedSpace K]
    {x : K} {U : Set K} (hU : IsOpen U) (hxU : x ∉ U) (hUx : IsClosed (insert x U)) :
    IsPreconnected Uᶜ := by
  intro A B hA hB hcov ⟨a, haU, haA⟩ ⟨b, hbU, hbB⟩
  by_contra hsep
  have hdisj : ∀ z ∉ U, z ∈ A → z ∈ B → False := fun z hz h1 h2 ↦ hsep ⟨z, hz, h1, h2⟩
  suffices hmain : ∀ (P Q : Set K), IsOpen P → IsOpen Q → Uᶜ ⊆ P ∪ Q →
      x ∈ P → (Uᶜ ∩ Q).Nonempty → (∀ z ∉ U, z ∈ P → z ∈ Q → False) → False by
    rcases hcov hxU with hxA | hxB
    · exact hmain A B hA hB hcov hxA ⟨b, hbU, hbB⟩ hdisj
    · exact hmain B A hB hA (by rwa [union_comm]) hxB ⟨a, haU, haA⟩
        fun z hz h1 h2 ↦ hdisj z hz h2 h1
  intro P Q hP hQ hcovP hxP ⟨q, hqU, hqQ⟩ hdisjP
  have hQopen : IsOpen (Q \ insert x U) := hQ.sdiff hUx
  have hWopen : IsOpen (P ∪ U) := hP.union hU
  have hcov_univ : (univ : Set K) ⊆ (P ∪ U) ∪ (Q \ insert x U) := by
    intro z _
    by_cases hzU : z ∈ U
    · exact Or.inl (Or.inr hzU)
    · by_cases hzx : z = x
      · subst hzx
        exact Or.inl (Or.inl hxP)
      · rcases hcovP hzU with hzP | hzQ
        · exact Or.inl (Or.inl hzP)
        · exact Or.inr ⟨hzQ, fun h ↦ (mem_insert_iff.mp h).elim hzx hzU⟩
  have hne1 : (univ ∩ (P ∪ U)).Nonempty := ⟨x, trivial, Or.inl hxP⟩
  have hqx : q ≠ x := fun h ↦ hdisjP q hqU (h ▸ hxP) hqQ
  have hne2 : (univ ∩ (Q \ insert x U)).Nonempty :=
    ⟨q, trivial, hqQ, fun h ↦ (mem_insert_iff.mp h).elim hqx hqU⟩
  obtain ⟨z, _, hz1, hzQ, hznot⟩ :=
    isPreconnected_univ (P ∪ U) (Q \ insert x U) hWopen hQopen hcov_univ hne1 hne2
  have hzU : z ∉ U := fun h ↦ hznot (mem_insert_of_mem x h)
  rcases hz1 with hzP | hzU'
  · exact hdisjP z hzU hzP hzQ
  · exact hzU hzU'

/-- If `A` and `B` are disjoint open sets partitioning `{p}ᶜ`, then `insert p A` is closed. -/
private theorem isClosed_insert_of_compl_union {p : K} {A B : Set K}
    (hB : IsOpen B) (hAB : Disjoint A B) (hcov : A ∪ B = {p}ᶜ) : IsClosed (insert p A) := by
  have hpB : p ∉ B := fun h ↦ (hcov ▸ Or.inr h : p ∈ ({p}ᶜ : Set K)) rfl
  have heq : insert p A = Bᶜ := by
    ext z
    simp only [mem_insert_iff, mem_compl_iff]
    constructor
    · rintro (rfl | hzA)
      · exact hpB
      · exact Set.disjoint_left.mp hAB hzA
    · intro hzB
      by_cases hzp : z = p
      · exact Or.inl hzp
      · exact Or.inr ((hcov.symm ▸ hzp : z ∈ A ∪ B).resolve_right hzB)
  rw [heq]
  exact hB.isClosed_compl

/-- A cut point `p` separates `{p}ᶜ` into two nonempty disjoint open sets. -/
private theorem split_of_not_isPreconnected_compl [T1Space K] {p : K}
    (hnot : ¬IsPreconnected ({p}ᶜ : Set K)) :
    ∃ A B : Set K, IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧
      Disjoint A B ∧ A ∪ B = {p}ᶜ := by
  simp only [IsPreconnected, not_forall] at hnot
  obtain ⟨U, V, hU, hV, hcov, ⟨a, hap, haU⟩, ⟨b, hbp, hbV⟩, hsep⟩ := hnot
  refine ⟨U \ {p}, V \ {p}, hU.sdiff isClosed_singleton, hV.sdiff isClosed_singleton,
    ⟨a, haU, hap⟩, ⟨b, hbV, hbp⟩,
    Set.disjoint_left.mpr fun z ⟨hzU, hzp⟩ ⟨hzV, _⟩ ↦ hsep ⟨z, hzp, hzU, hzV⟩, ?_⟩
  ext z
  simp only [mem_union, mem_sdiff, mem_singleton_iff, mem_compl_iff]
  constructor
  · rintro (⟨_, hzp⟩ | ⟨_, hzp⟩) <;> exact hzp
  · intro hzp
    rcases hcov hzp with hzU | hzV
    · exact Or.inl ⟨hzU, hzp⟩
    · exact Or.inr ⟨hzV, hzp⟩

/-- **Whyburn's non-cut-point theorem:** every nontrivial compact Hausdorff connected space has a
point whose complement is preconnected. -/
theorem exists_nonCutPoint_of_compact_t2_connected [CompactSpace K] [T2Space K]
    [PreconnectedSpace K] [Nontrivial K] :
    ∃ p : K, IsPreconnected ({p}ᶜ : Set K) := by
  by_contra hall
  push Not at hall
  have hsplit := fun p : K ↦ split_of_not_isPreconnected_compl (hall p)
  let IsSide : K × Set K → Prop := fun s ↦
    IsOpen s.2 ∧ s.2.Nonempty ∧ s.1 ∉ s.2 ∧ IsClosed (insert s.1 s.2) ∧ insert s.1 s.2 ≠ univ
  let Side := {s : K × Set K // IsSide s}
  let ltSide : Side → Side → Prop := fun s t ↦ insert s.val.1 s.val.2 ⊆ t.val.2
  let leSide : Side → Side → Prop := fun s t ↦ s = t ∨ ltSide t s
  have hle_trans : ∀ a b c : Side, leSide a b → leSide b c → leSide a c := by
    intro a b c hab hbc
    rcases hab with rfl | hab
    · exact hbc
    · rcases hbc with rfl | hbc
      · exact Or.inr hab
      · exact Or.inr (hbc.trans ((subset_insert _ _).trans hab))
  let : Preorder Side :=
    { le := leSide
      le_refl := fun _ ↦ Or.inl rfl
      le_trans := hle_trans }
  have hshrink : ∀ (s : Side) (y : K), y ∈ s.val.2 → ∃ t : Side, ltSide t s := by
    intro s y hy
    obtain ⟨A, B, hA, hB, hAne, hBne, hAB, hABcov⟩ := hsplit y
    have hyA : y ∉ A := fun h ↦ (hABcov ▸ Or.inl h : y ∈ ({y}ᶜ : Set K)) rfl
    have hyB : y ∉ B := fun h ↦ (hABcov ▸ Or.inr h : y ∈ ({y}ᶜ : Set K)) rfl
    have hAclosed : IsClosed (insert y A) := isClosed_insert_of_compl_union hB hAB hABcov
    have hBclosed : IsClosed (insert y B) :=
      isClosed_insert_of_compl_union hA hAB.symm (by rwa [union_comm])
    have hUc : IsPreconnected s.val.2ᶜ :=
      isPreconnected_compl_of_open_union_singleton_closed s.property.1 s.property.2.2.1
        s.property.2.2.2.1
    have hUsub : s.val.2ᶜ ⊆ A ∪ B := by
      rw [hABcov]
      intro z hz hzy
      exact hz (hzy ▸ hy)
    rcases hUc.subset_or_subset hA hB hAB hUsub with hU_A | hU_B
    · have hBsub : insert y B ⊆ s.val.2 := by
        intro z hz
        rcases mem_insert_iff.mp hz with rfl | hzB
        · exact hy
        · by_contra hzn
          exact Set.disjoint_left.mp hAB (hU_A hzn) hzB
      have hBne_univ : insert y B ≠ univ := fun h ↦
        s.property.2.2.1 (hBsub (h ▸ mem_univ s.val.1))
      exact ⟨⟨(y, B), hB, hBne, hyB, hBclosed, hBne_univ⟩, hBsub⟩
    · have hAsub : insert y A ⊆ s.val.2 := by
        intro z hz
        rcases mem_insert_iff.mp hz with rfl | hzA
        · exact hy
        · by_contra hzn
          exact Set.disjoint_right.mp hAB (hU_B hzn) hzA
      have hAne_univ : insert y A ≠ univ := fun h ↦
        s.property.2.2.1 (hAsub (h ▸ mem_univ s.val.1))
      exact ⟨⟨(y, A), hA, hAne, hyA, hAclosed, hAne_univ⟩, hAsub⟩
  obtain ⟨p₀, _, _⟩ := exists_pair_ne K
  obtain ⟨A₀, B₀, hA₀, hB₀, hA₀ne, hB₀ne, hA₀B₀, hA₀B₀cov⟩ := hsplit p₀
  have hp₀A₀ : p₀ ∉ A₀ := fun h ↦ (hA₀B₀cov ▸ Or.inl h : p₀ ∈ ({p₀}ᶜ : Set K)) rfl
  have hp₀B₀ : p₀ ∉ B₀ := fun h ↦ (hA₀B₀cov ▸ Or.inr h : p₀ ∈ ({p₀}ᶜ : Set K)) rfl
  have hA₀cl : IsClosed (insert p₀ A₀) := isClosed_insert_of_compl_union hB₀ hA₀B₀ hA₀B₀cov
  have hA₀ne_univ : insert p₀ A₀ ≠ univ := fun h ↦ by
    obtain ⟨b, hb⟩ := hB₀ne
    have hmem : b ∈ insert p₀ A₀ := h ▸ mem_univ b
    rcases mem_insert_iff.mp hmem with rfl | hbA
    · exact hp₀B₀ hb
    · exact Set.disjoint_left.mp hA₀B₀ hbA hb
  let s₀ : Side := ⟨(p₀, A₀), hA₀, hA₀ne, hp₀A₀, hA₀cl, hA₀ne_univ⟩
  have hchain_ub : ∀ c : Set Side, IsChain (· ≤ ·) c → ∃ ub : Side, ∀ s ∈ c, s ≤ ub := by
    intro c hc
    by_cases hcE : c = ∅
    · subst hcE
      exact ⟨s₀, fun _ h ↦ h.elim⟩
    have hcNE : c.Nonempty := Set.ne_empty_iff_nonempty.mp hcE
    by_cases htop : ∃ m ∈ c, ∀ s ∈ c, s ≤ m
    · obtain ⟨m, _, hm⟩ := htop
      exact ⟨m, hm⟩
    push Not at htop
    have hstrict : ∀ s ∈ c, ∃ t ∈ c, ltSide t s := by
      intro s hs
      obtain ⟨t, ht, hnot⟩ := htop s hs
      have hne : s ≠ t := fun h ↦ hnot (Or.inl h.symm)
      rcases hc.total hs ht with hst | hts
      · exact ⟨t, ht, hst.resolve_left hne⟩
      · exact (hnot hts).elim
    have : Nonempty c := hcNE.to_subtype
    have hfip : (⋂ s : c, insert s.val.val.1 s.val.val.2).Nonempty := by
      refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (t := fun s : c ↦ insert s.val.val.1 s.val.val.2) ?_ ?_ ?_ ?_
      · intro s₁ s₂
        rcases hc.total s₁.property s₂.property with h12 | h21
        · refine ⟨s₂, ?_, Subset.rfl⟩
          rcases h12 with hEq | hlt
          · have hsub : s₁ = s₂ := Subtype.ext hEq
            subst hsub
            exact Subset.rfl
          · exact hlt.trans (subset_insert _ _)
        · refine ⟨s₁, Subset.rfl, ?_⟩
          rcases h21 with hEq | hlt
          · have hsub : s₂ = s₁ := Subtype.ext hEq
            subst hsub
            exact Subset.rfl
          · exact hlt.trans (subset_insert _ _)
      · intro s
        exact ⟨s.val.val.1, mem_insert _ _⟩
      · intro s
        exact s.val.property.2.2.2.1.isCompact
      · intro s
        exact s.val.property.2.2.2.1
    obtain ⟨y, hy_inter⟩ := hfip
    have hy_in : ∀ s ∈ c, y ∈ s.val.2 := by
      intro s hs
      obtain ⟨t, ht, hts⟩ := hstrict s hs
      exact hts ((mem_iInter.mp hy_inter) ⟨t, ht⟩)
    obtain ⟨A, B, hA, hB, hAne, hBne, hAB, hABcov⟩ := hsplit y
    have hyA : y ∉ A := fun h ↦ (hABcov ▸ Or.inl h : y ∈ ({y}ᶜ : Set K)) rfl
    have hyB : y ∉ B := fun h ↦ (hABcov ▸ Or.inr h : y ∈ ({y}ᶜ : Set K)) rfl
    have hAclosed : IsClosed (insert y A) := isClosed_insert_of_compl_union hB hAB hABcov
    have hBclosed : IsClosed (insert y B) :=
      isClosed_insert_of_compl_union hA hAB.symm (by rwa [union_comm])
    have hside_choice : ∀ s ∈ c, insert y A ⊆ s.val.2 ∨ insert y B ⊆ s.val.2 := by
      intro s hs
      have hUc : IsPreconnected s.val.2ᶜ :=
        isPreconnected_compl_of_open_union_singleton_closed s.property.1 s.property.2.2.1
          s.property.2.2.2.1
      have hUsub : s.val.2ᶜ ⊆ A ∪ B := by
        rw [hABcov]
        intro z hz hzy
        exact hz (hzy ▸ hy_in s hs)
      rcases hUc.subset_or_subset hA hB hAB hUsub with hU_A | hU_B
      · right
        intro z hz
        rcases mem_insert_iff.mp hz with rfl | hzB
        · exact hy_in s hs
        · by_contra hzn
          exact Set.disjoint_left.mp hAB (hU_A hzn) hzB
      · left
        intro z hz
        rcases mem_insert_iff.mp hz with rfl | hzA
        · exact hy_in s hs
        · by_contra hzn
          exact Set.disjoint_right.mp hAB (hU_B hzn) hzA
    by_cases hallA : ∀ s ∈ c, insert y A ⊆ s.val.2
    · obtain ⟨s₁, hs₁⟩ := hcNE
      have hAne_univ : insert y A ≠ univ := fun h ↦
        s₁.property.2.2.1 (hallA s₁ hs₁ (h ▸ mem_univ s₁.val.1))
      exact ⟨⟨(y, A), hA, hAne, hyA, hAclosed, hAne_univ⟩, fun s hs ↦ Or.inr (hallA s hs)⟩
    · push Not at hallA
      obtain ⟨s₁, hs₁, hnotA⟩ := hallA
      have hallB : ∀ s ∈ c, insert y B ⊆ s.val.2 := by
        intro s hs
        rcases hside_choice s hs with hsA | hsB
        · exfalso
          have hB1 : insert y B ⊆ s₁.val.2 := (hside_choice s₁ hs₁).resolve_left hnotA
          rcases hc.total hs₁ hs with h1s | hs1
          · have hsub : s.val.2 ⊆ s₁.val.2 := by
              rcases h1s with rfl | hlt
              · exact Subset.rfl
              · exact (subset_insert _ _).trans hlt
            exact hnotA (hsA.trans hsub)
          · have hsub : s₁.val.2 ⊆ s.val.2 := by
              rcases hs1 with rfl | hlt
              · exact Subset.rfl
              · exact (subset_insert _ _).trans hlt
            have hcov_s : univ ⊆ s.val.2 := by
              intro z _
              by_cases hzy : z = y
              · exact hzy ▸ hy_in s hs
              · rcases (hABcov.symm ▸ hzy : z ∈ A ∪ B) with hzA | hzB
                · exact hsA (mem_insert_of_mem y hzA)
                · exact hsub (hB1 (mem_insert_of_mem y hzB))
            exact s.property.2.2.1 (hcov_s (mem_univ s.val.1))
        · exact hsB
      have hBne_univ : insert y B ≠ univ := fun h ↦
        s₁.property.2.2.1 (hallB s₁ hs₁ (h ▸ mem_univ s₁.val.1))
      exact ⟨⟨(y, B), hB, hBne, hyB, hBclosed, hBne_univ⟩, fun s hs ↦ Or.inr (hallB s hs)⟩
  obtain ⟨m, _, hm⟩ := zorn_le_nonempty₀ (univ : Set Side)
    (fun c _ hc _ _ ↦ by obtain ⟨ub, hub⟩ := hchain_ub c hc; exact ⟨ub, trivial, hub⟩)
    s₀ trivial
  obtain ⟨y, hy⟩ := m.property.2.1
  obtain ⟨t, htm⟩ := hshrink m y hy
  have hmt : t ≤ m := hm.2 trivial (Or.inr htm)
  rcases hmt with hEq | hlt
  · exact m.property.2.2.1 (htm (hEq ▸ mem_insert _ _))
  · exact m.property.2.2.1 (htm (mem_insert_of_mem _ (hlt (mem_insert _ _))))

end NonCutPoint

/-! ### Generic lemmas for puncturing a compact connected Hausdorff space -/

section PuncturedContinuum

variable {K : Type*} [TopologicalSpace K]

/-- Puncturing a nontrivial connected Hausdorff space leaves a non-compact subspace. -/
theorem not_compactSpace_compl_singleton [T2Space K] [PreconnectedSpace K] [Nontrivial K]
    (p : K) : ¬CompactSpace ({x : K // x ≠ p}) := by
  intro hc
  have hcomp : IsCompact ({p}ᶜ : Set K) := isCompact_iff_compactSpace.mpr hc
  have hcl : IsClosed ({p}ᶜ : Set K) := hcomp.isClosed
  have hopen : IsOpen ({p} : Set K) := by
    rw [← compl_compl ({p} : Set K)]
    exact hcl.isOpen_compl
  have hclopen : IsClopen ({p} : Set K) := ⟨isClosed_singleton, hopen⟩
  rcases isClopen_iff.mp hclopen with hE | hU
  · exact (singleton_nonempty p).ne_empty hE
  · obtain ⟨q, hqp⟩ := exists_ne p
    exact hqp (mem_singleton_iff.mp (hU ▸ mem_univ q))

/-- Removing a point preserves having a countable dispersion set. -/
theorem hasCountableDispersionSet_compl_singleton [h : HasCountableDispersionSet K] (p : K) :
    HasCountableDispersionSet ({x : K // x ≠ p}) := by
  obtain ⟨D, hDcnt, hDtd⟩ := h.exists_set
  refine ⟨Subtype.val ⁻¹' D, hDcnt.preimage Subtype.val_injective, ?_⟩
  intro s hs hconn
  have himg : Subtype.val '' s ⊆ Dᶜ := by
    rintro _ ⟨x, hxs, rfl⟩ hxD
    exact hs hxs hxD
  have hsub := hDtd (Subtype.val '' s) himg (hconn.image _ continuous_subtypeVal.continuousOn)
  intro x hx y hy
  exact Subtype.ext (hsub (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

/-- Removing a point preserves lacking a countable dispersion set. -/
theorem not_hasCountableDispersionSet_compl_singleton (h : ¬HasCountableDispersionSet K) (p : K) :
    ¬HasCountableDispersionSet ({x : K // x ≠ p}) := by
  intro hp
  obtain ⟨D, hDcnt, hDtd⟩ := hp.exists_set
  let ι : {x : K // x ≠ p} → K := Subtype.val
  refine h ⟨⟨insert p (ι '' D), (hDcnt.image ι).insert p, ?_⟩⟩
  intro s hs hconn
  have hsub : ∀ x ∈ s, x ≠ p := fun x hxs hxp ↦ hs hxs (mem_insert_iff.mpr (Or.inl hxp))
  let s' : Set {x : K // x ≠ p} := ι ⁻¹' s
  have hs'sub : s' ⊆ Dᶜ := fun x hxs hxD ↦
    hs hxs (mem_insert_of_mem p (mem_image_of_mem ι hxD))
  have hs'img : ι '' s' = s := by
    ext x
    simp only [mem_image, mem_preimage, s', ι]
    exact ⟨fun ⟨y, hy, hye⟩ ↦ hye ▸ hy, fun hx ↦ ⟨⟨x, hsub x hx⟩, hx, rfl⟩⟩
  have hs'conn : IsPreconnected s' := by
    have hind : Topology.IsInducing ι := ⟨rfl⟩
    have hpre := hind.isPreconnected_image (s := s')
    rw [hs'img] at hpre
    exact hpre.mp hconn
  have hsub' := hDtd s' hs'sub hs'conn
  intro x hx y hy
  exact congrArg ι (hsub' (x := ⟨x, hsub x hx⟩) hx (y := ⟨y, hsub y hy⟩) hy)

/-- Removing a point preserves total path disconnectedness. -/
theorem totallyPathDisconnectedSpace_compl_singleton [h : TotallyPathDisconnectedSpace K]
    (p : K) : TotallyPathDisconnectedSpace ({x : K // x ≠ p}) :=
  ⟨fun _ _ hj ↦ Subtype.ext (h.eq_of_joined _ _ (hj.map continuous_subtypeVal))⟩

end PuncturedContinuum

/-! ### 1. Punctured pseudo-arc (M1) -/

/-- A chosen non-cut point of the pseudo-arc. -/
noncomputable def pseudoArcNonCutPoint : PseudoArcConstruction.Space :=
  (exists_nonCutPoint_of_compact_t2_connected (K := PseudoArcConstruction.Space)).choose

/-- The complement of `pseudoArcNonCutPoint` in the pseudo-arc is preconnected. -/
theorem isPreconnected_compl_pseudoArcNonCutPoint :
    IsPreconnected ({pseudoArcNonCutPoint}ᶜ : Set PseudoArcConstruction.Space) :=
  (exists_nonCutPoint_of_compact_t2_connected (K := PseudoArcConstruction.Space)).choose_spec

/-- The pseudo-arc with one non-cut point removed. -/
abbrev PuncturedPseudoArc : Type := {x : PseudoArcConstruction.Space // x ≠ pseudoArcNonCutPoint}

namespace PuncturedPseudoArc

instance : Nonempty PuncturedPseudoArc :=
  let ⟨q, hq⟩ := exists_ne pseudoArcNonCutPoint
  ⟨⟨q, hq⟩⟩

instance : LocallyCompactSpace PuncturedPseudoArc :=
  isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.locallyCompactSpace

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace PuncturedPseudoArc := by
  let := metrizableSpaceMetric PseudoArcConstruction.Space
  exact isClosed_singleton.isOpen_compl.isCompletelyMetrizableSpace

theorem not_compactSpace : ¬CompactSpace PuncturedPseudoArc :=
  not_compactSpace_compl_singleton pseudoArcNonCutPoint

theorem preconnectedSpace : PreconnectedSpace PuncturedPseudoArc :=
  isPreconnected_iff_preconnectedSpace.mp isPreconnected_compl_pseudoArcNonCutPoint

theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace PuncturedPseudoArc :=
  have := PseudoArcConstruction.totallyPathDisconnectedSpace
  totallyPathDisconnectedSpace_compl_singleton pseudoArcNonCutPoint

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet PuncturedPseudoArc :=
  not_hasCountableDispersionSet_compl_singleton
    PolishSpaces.pseudoArc_not_hasCountableDispersionSet pseudoArcNonCutPoint

end PuncturedPseudoArc

/-! ### 2. Punctured arcless hereditarily decomposable continuum (M2) -/

/-- A chosen non-cut point of the arcless hereditarily decomposable continuum. -/
noncomputable def arclessDecomposableNonCutPoint : SineInsertionConstruction.Space :=
  (exists_nonCutPoint_of_compact_t2_connected (K := SineInsertionConstruction.Space)).choose

/-- The complement of `arclessDecomposableNonCutPoint` is preconnected. -/
theorem isPreconnected_compl_arclessDecomposableNonCutPoint :
    IsPreconnected ({arclessDecomposableNonCutPoint}ᶜ : Set SineInsertionConstruction.Space) :=
  (exists_nonCutPoint_of_compact_t2_connected (K := SineInsertionConstruction.Space)).choose_spec

/-- The arcless hereditarily decomposable continuum with one non-cut point removed. -/
abbrev PuncturedArclessDecomposable : Type :=
  {x : SineInsertionConstruction.Space // x ≠ arclessDecomposableNonCutPoint}

namespace PuncturedArclessDecomposable

instance : Nonempty PuncturedArclessDecomposable :=
  let ⟨q, hq⟩ := exists_ne arclessDecomposableNonCutPoint
  ⟨⟨q, hq⟩⟩

instance : LocallyCompactSpace PuncturedArclessDecomposable :=
  isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.locallyCompactSpace

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace PuncturedArclessDecomposable := by
  let := metrizableSpaceMetric SineInsertionConstruction.Space
  exact isClosed_singleton.isOpen_compl.isCompletelyMetrizableSpace

theorem not_compactSpace : ¬CompactSpace PuncturedArclessDecomposable :=
  not_compactSpace_compl_singleton arclessDecomposableNonCutPoint

theorem preconnectedSpace : PreconnectedSpace PuncturedArclessDecomposable :=
  isPreconnected_iff_preconnectedSpace.mp isPreconnected_compl_arclessDecomposableNonCutPoint

theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace PuncturedArclessDecomposable :=
  totallyPathDisconnectedSpace_compl_singleton arclessDecomposableNonCutPoint

theorem hasCountableDispersionSet : HasCountableDispersionSet PuncturedArclessDecomposable :=
  have := OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
  hasCountableDispersionSet_compl_singleton arclessDecomposableNonCutPoint

end PuncturedArclessDecomposable

/-! ### 3. Punctured closed topologist's sine curve (M3) -/

/-- The closed topologist's sine curve with the right endpoint `(1, sin 1)` removed. -/
abbrev PuncturedClosedSineCurve : Type :=
  {x : ClosedTopologistsSineCurve // x ≠ ClosedTopologistsSineCurve.one}

namespace PuncturedClosedSineCurve

/-- The origin in the punctured closed topologist's sine curve. -/
noncomputable def origin : PuncturedClosedSineCurve :=
  ⟨ClosedTopologistsSineCurve.origin, fun h ↦ by
    have h1 := congrArg (fun q : ClosedTopologistsSineCurve ↦ (q : ℝ × ℝ).1) h
    norm_num [ClosedTopologistsSineCurve.origin, ClosedTopologistsSineCurve.one] at h1⟩

instance : Nonempty PuncturedClosedSineCurve := ⟨origin⟩

instance : LocallyCompactSpace PuncturedClosedSineCurve :=
  isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.locallyCompactSpace

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace PuncturedClosedSineCurve := by
  have : IsCompletelyMetrizableSpace ClosedTopologistsSineCurve :=
    ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
  exact isClosed_singleton.isOpen_compl.isCompletelyMetrizableSpace

theorem not_compactSpace : ¬CompactSpace PuncturedClosedSineCurve := by
  have : Nontrivial ClosedTopologistsSineCurve :=
    ⟨ClosedTopologistsSineCurve.origin, ClosedTopologistsSineCurve.one, fun h ↦ by
      have h1 := congrArg (fun q : ClosedTopologistsSineCurve ↦ (q : ℝ × ℝ).1) h
      norm_num [ClosedTopologistsSineCurve.origin, ClosedTopologistsSineCurve.one] at h1⟩
  exact not_compactSpace_compl_singleton ClosedTopologistsSineCurve.one

theorem preconnectedSpace : PreconnectedSpace PuncturedClosedSineCurve := by
  -- The open graph `(0, 1)` is connected and dense in `PuncturedClosedSineCurve`.
  let g : Ioo (0 : ℝ) 1 → PuncturedClosedSineCurve := fun t ↦
    ⟨⟨(t.val, sin t.val⁻¹), Or.inl (SineCurves.mk_mem_graph ⟨t.property.1, t.property.2.le⟩)⟩,
      fun h ↦ by
        have h1 := congrArg (fun q : ClosedTopologistsSineCurve ↦ (q : ℝ × ℝ).1) h
        exact t.property.2.ne h1⟩
  have hg_cont : Continuous g := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact continuous_subtypeVal.prodMk
      (continuous_sin.comp (continuous_subtypeVal.inv₀ fun t ↦ t.property.1.ne'))
  have hpre_Ioo : IsPreconnected (univ : Set (Ioo (0 : ℝ) 1)) := by
    have : PreconnectedSpace (Ioo (0 : ℝ) 1) :=
      isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioo
    exact isPreconnected_univ
  have hrange_conn : IsPreconnected (range g) := by
    rw [← image_univ]
    exact hpre_Ioo.image g hg_cont.continuousOn
  have hdense : closure (range g) = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    rw [Metric.mem_closure_iff]
    intro ε hε
    rcases p.val.property with hp_graph | hp_seg
    · obtain ⟨⟨hx0, hx1⟩, hy⟩ := SineCurves.of_mem_graph hp_graph
      have hxlt : p.val.val.1 < 1 := lt_of_le_of_ne hx1 fun h1 ↦ p.property (Subtype.ext
        (Prod.ext h1 (by rw [hy, h1]; rfl)))
      refine ⟨g ⟨p.val.val.1, hx0, hxlt⟩, mem_range_self _, ?_⟩
      have heq : g ⟨p.val.val.1, hx0, hxlt⟩ = p :=
        Subtype.ext (Subtype.ext (Prod.ext rfl hy.symm))
      rw [heq, dist_self]
      exact hε
    · obtain ⟨hx0, hy⟩ := hp_seg
      have hx0' : p.val.val.1 = 0 := mem_singleton_iff.mp hx0
      obtain ⟨t, ht, hsin⟩ := SineCurves.exists_mem_Ioc_sin_inv_eq hy
        (lt_min (half_pos hε) (by norm_num : (0 : ℝ) < 1 / 2))
      have ht_lt1 : t < 1 := ht.2.trans_lt ((min_le_right _ _).trans_lt (by norm_num))
      refine ⟨g ⟨t, ht.1, ht_lt1⟩, mem_range_self _, ?_⟩
      change dist (p.val.val : ℝ × ℝ) (t, sin t⁻¹) < ε
      rw [Prod.dist_eq, hx0', hsin, dist_self, Real.dist_eq, zero_sub, abs_neg,
        abs_of_pos ht.1, max_eq_left ht.1.le]
      linarith [ht.2.trans (min_le_left _ _)]
  exact ⟨hdense ▸ hrange_conn.closure⟩

theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace PuncturedClosedSineCurve := by
  intro hp
  let half : PuncturedClosedSineCurve :=
    ⟨⟨(1 / 2, sin (1 / 2 : ℝ)⁻¹), Or.inl (SineCurves.mk_mem_graph ⟨by norm_num, by norm_num⟩)⟩,
      fun h ↦ by
        have h1 := congrArg (fun q : ClosedTopologistsSineCurve ↦ (q : ℝ × ℝ).1) h
        norm_num [ClosedTopologistsSineCurve.one] at h1⟩
  have hj := (hp.joined origin half).map continuous_subtypeVal
  have := (ClosedTopologistsSineCurve.joined_iff origin.val half.val).mp hj
  norm_num [origin, half, ClosedTopologistsSineCurve.origin] at this

theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace PuncturedClosedSineCurve := by
  intro ht
  let f : unitInterval → PuncturedClosedSineCurve := fun t ↦
    have hx0 : 0 < (1 / 3 : ℝ) + t.val / 6 := by linarith [t.property.1]
    have hx1 : (1 / 3 : ℝ) + t.val / 6 < 1 := by linarith [t.property.2]
    ⟨⟨((1 / 3 : ℝ) + t.val / 6, sin ((1 / 3 : ℝ) + t.val / 6)⁻¹),
      Or.inl (SineCurves.mk_mem_graph ⟨hx0, hx1.le⟩)⟩, fun h ↦ by
      have h1 := congrArg (fun q : ClosedTopologistsSineCurve ↦ (q : ℝ × ℝ).1) h
      exact hx1.ne h1⟩
  have hf_cont : Continuous f := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    have hxc : Continuous (fun t : unitInterval ↦ (1 / 3 : ℝ) + t.val / 6) :=
      continuous_const.add (continuous_subtypeVal.div_const 6)
    exact hxc.prodMk (continuous_sin.comp (hxc.inv₀ fun t ↦ by linarith [t.property.1]))
  have hj : Joined (f 0) (f 1) := ⟨⟨⟨f, hf_cont⟩, rfl, rfl⟩⟩
  have h1 :=
    congrArg (fun q : PuncturedClosedSineCurve ↦ (q.val : ℝ × ℝ).1) (ht.eq_of_joined _ _ hj)
  norm_num [f] at h1

theorem hasCountableDispersionSet : HasCountableDispersionSet PuncturedClosedSineCurve :=
  have := PolishSpaces.closedSineCurve_hasCountableDispersionSet
  hasCountableDispersionSet_compl_singleton ClosedTopologistsSineCurve.one

end PuncturedClosedSineCurve

/-! ### 4. Punctured extended topologist's sine curve (M4) -/

/-- The point `(1, 1)` on the top segment of the extended topologist's sine curve. -/
def extendedSineTopRight : ExtendedTopologistsSineCurve :=
  ⟨(1, 1), Or.inr ⟨⟨zero_le_one, le_rfl⟩, rfl⟩⟩

/-- The extended topologist's sine curve with `(1, 1)` removed. -/
abbrev PuncturedExtendedSineCurve : Type :=
  {x : ExtendedTopologistsSineCurve // x ≠ extendedSineTopRight}

namespace PuncturedExtendedSineCurve

/-- The origin in the punctured extended topologist's sine curve. -/
def origin : PuncturedExtendedSineCurve :=
  ⟨⟨(0, 0), Or.inl (Or.inr SineCurves.zero_mem_limitSegment)⟩, fun h ↦ by
    have h1 := congrArg (fun q : ExtendedTopologistsSineCurve ↦ (q : ℝ × ℝ).1) h
    norm_num [extendedSineTopRight] at h1⟩

instance : Nonempty PuncturedExtendedSineCurve := ⟨origin⟩

instance : LocallyCompactSpace PuncturedExtendedSineCurve :=
  isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.locallyCompactSpace

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace PuncturedExtendedSineCurve := by
  have : IsCompletelyMetrizableSpace ExtendedTopologistsSineCurve :=
    ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
  exact isClosed_singleton.isOpen_compl.isCompletelyMetrizableSpace

theorem not_compactSpace : ¬CompactSpace PuncturedExtendedSineCurve := by
  have : Nontrivial ExtendedTopologistsSineCurve :=
    ⟨origin.val, extendedSineTopRight, origin.property⟩
  exact not_compactSpace_compl_singleton extendedSineTopRight

/-- The underlying planar subset `extendedSineCurve \ {(1, 1)}`. -/
private noncomputable def planarSet : Set (ℝ × ℝ) := SineCurves.extendedSineCurve \ {(1, 1)}

/-- Homeomorphism between `PuncturedExtendedSineCurve` and `planarSet`. -/
private noncomputable def equivPlanar : PuncturedExtendedSineCurve ≃ₜ planarSet where
  toFun p := ⟨p.val.val, p.val.property, fun h ↦ p.property (Subtype.ext h)⟩
  invFun p := ⟨⟨p.val, p.property.1⟩, fun h ↦ p.property.2 (congrArg Subtype.val h)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

theorem pathPreconnectedSpace : PathPreconnectedSpace PuncturedExtendedSineCurve := by
  have h11_not_graph : ((1 : ℝ), (1 : ℝ)) ∉ SineCurves.graph := fun h ↦ by
    have hsin := (SineCurves.of_mem_graph h).2
    rw [inv_one] at hsin
    have hlt : sin 1 < 1 := Real.sin_lt one_pos
    linarith
  have hplanar_eq : planarSet =
      (SineCurves.graph ∪ SineCurves.limitSegment) ∪ (Ico (0 : ℝ) 1 ×ˢ {(1 : ℝ)}) := by
    ext ⟨x, y⟩
    simp only [planarSet, mem_union, mem_singleton_iff, mem_prod, mem_Ico]
    constructor
    · rintro ⟨(hg | hl) | ⟨⟨hx0, hx1⟩, hy1⟩, hne⟩
      · exact Or.inl (Or.inl hg)
      · exact Or.inl (Or.inr hl)
      · have hy1' : y = 1 := mem_singleton_iff.mp hy1
        subst hy1'
        exact Or.inr ⟨⟨hx0, lt_of_le_of_ne hx1 fun h ↦ hne (Prod.ext h rfl)⟩, rfl⟩
    · rintro ((hg | hl) | ⟨⟨hx0, hx1⟩, rfl⟩)
      · exact ⟨Or.inl (Or.inl hg), fun h ↦ h11_not_graph (h ▸ hg)⟩
      · exact ⟨Or.inl (Or.inr hl), fun h ↦ by
          have hx0 : x = 0 := mem_singleton_iff.mp hl.1
          have hx1 : x = 1 := (Prod.mk.inj h).1
          linarith⟩
      · exact ⟨Or.inr ⟨⟨hx0, hx1.le⟩, rfl⟩, fun h ↦ hx1.ne (Prod.mk.inj h).1⟩
  have hseg : IsPathConnected (SineCurves.limitSegment ∪ (Ico (0 : ℝ) 1 ×ˢ {(1 : ℝ)})) :=
    (((convex_singleton _).prod (convex_Icc _ _)).isPathConnected
      ⟨_, SineCurves.zero_mem_limitSegment⟩).union
      (((convex_Ico _ _).prod (convex_singleton _)).isPathConnected
        ⟨(0, 1), ⟨le_rfl, zero_lt_one⟩, rfl⟩)
      ⟨(0, 1), ⟨rfl, by norm_num, le_rfl⟩, ⟨le_rfl, zero_lt_one⟩, rfl⟩
  have hpi : 2 / π ∈ Ioo (0 : ℝ) 1 :=
    ⟨by positivity, (div_lt_one pi_pos).2 (lt_of_lt_of_le (by norm_num) Real.pi_gt_three.le)⟩
  have hsin : sin (2 / π)⁻¹ = 1 := by rw [inv_div, sin_pi_div_two]
  have hpc : IsPathConnected planarSet := by
    rw [hplanar_eq, union_assoc]
    exact SineCurves.isPathConnected_graph.union hseg
      ⟨(2 / π, 1), hsin ▸ SineCurves.mk_mem_graph ⟨hpi.1, hpi.2.le⟩,
        Or.inr ⟨⟨hpi.1.le, hpi.2⟩, rfl⟩⟩
  have : PathConnectedSpace planarSet := isPathConnected_iff_pathConnectedSpace.mp hpc
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨γ⟩ := (PathConnectedSpace.joined (equivPlanar x) (equivPlanar y)).map
    equivPlanar.symm.continuous
  exact ⟨γ.cast (equivPlanar.symm_apply_apply x) (equivPlanar.symm_apply_apply y)⟩

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace PuncturedExtendedSineCurve := by
  intro hlc
  have : LocallyConnectedSpace planarSet := by
    rw [locallyConnectedSpace_iff_connected_subsets]
    intro x s hs
    have hs' : equivPlanar ⁻¹' s ∈ 𝓝 (equivPlanar.symm x) :=
      equivPlanar.continuous.continuousAt (by rwa [equivPlanar.apply_symm_apply])
    obtain ⟨t, ht, htc, hts⟩ :=
      locallyConnectedSpace_iff_connected_subsets.mp hlc (equivPlanar.symm x) _ hs'
    refine ⟨equivPlanar '' t, ?_, htc.image _ equivPlanar.continuous.continuousOn, ?_⟩
    · have heq : equivPlanar '' t = equivPlanar.symm ⁻¹' t := equivPlanar.image_eq_preimage_symm t
      rw [heq]
      exact equivPlanar.symm.continuous.continuousAt ht
    · rintro _ ⟨y, hy, rfl⟩
      exact hts hy
  have h11_not_graph : ((1 : ℝ), (1 : ℝ)) ∉ SineCurves.graph := fun h ↦ by
    have hsin := (SineCurves.of_mem_graph h).2
    rw [inv_one] at hsin
    linarith [Real.sin_lt one_pos]
  refine SineCurves.not_locallyConnectedSpace_of_subset
    (X := planarSet)
    ⟨Or.inl (Or.inr SineCurves.zero_mem_limitSegment), fun h ↦ by norm_num at h⟩
    (fun p hp ↦ ⟨Or.inl (Or.inl hp), fun h ↦ h11_not_graph (h ▸ hp)⟩)
    (fun p hp hx _ hy ↦ ?_) this
  rcases hp.1 with (hp | ⟨hp, -⟩) | ⟨-, hp⟩
  · exact (SineCurves.of_mem_graph hp).2
  · exact absurd (mem_singleton_iff.1 hp) hx.ne'
  · rw [mem_singleton_iff.1 hp] at hy
    norm_num at hy

theorem hasCountableDispersionSet : HasCountableDispersionSet PuncturedExtendedSineCurve :=
  have := PolishSpaces.extendedSineCurve_hasCountableDispersionSet
  hasCountableDispersionSet_compl_singleton extendedSineTopRight

end PuncturedExtendedSineCurve

end TopologyByExample
