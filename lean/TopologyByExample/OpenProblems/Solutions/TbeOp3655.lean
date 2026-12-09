/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# TBE-OP-3655: Every indecomposable compact Hausdorff continuum is an Alexandroff `𝒦`-manifold

We prove `QagtPartQ1.TodorovValovIndecomposableContinuumIsAlexandroffContinuumManifold`
(V. Todorov & V. Valov, QAGT 30(2), Question 3.4 (part 2), p. 7): every (not necessarily
metrizable) indecomposable compact Hausdorff continuum `X` is an Alexandroff manifold with respect
to the class of connected compact Hausdorff spaces.

## Proof overview

Let `A, B ⊆ X` be disjoint closed sets with nonempty interiors (`a ∈ int A`, `b ∈ int B`).
Suppose toward a contradiction that every finite open cover `ω` of `X` admits a partition `P_ω`
between `A` and `B` (`X \ P_ω = U_ω ⊔ V_ω` with `A ⊆ U_ω`, `B ⊆ V_ω`), a compact Hausdorff
connected space `Y_ω`, and an `ω`-map `g_ω : P_ω → Y_ω`.

Set `K_ω := U_ω ∪ P_ω = V_ωᶜ` and `L_ω := V_ω ∪ P_ω = U_ωᶜ`.
1. **Local `ω`-connectedness:** For any disjoint closed `C, D ⊆ X` with `K_ω ⊆ C ∪ D` meeting both
   `C` and `D`, some `W ∈ ω` meets both `C` and `D` (otherwise `g_ω(P_ω ∩ C)` and `g_ω(P_ω ∩ D)`
   would be disjoint closed sets covering the connected space `Y_ω`, forcing e.g. `P_ω ∩ D = ∅`,
   whence `K_ω ∩ D = U_ω ∩ Cᶜ` would be a nonempty proper clopen subset of connected `X`).
2. **Ultrafilter limits:** Extend the refinement tails on the directed set `Ω` of finite open
   covers of `X` to an ultrafilter `ℱ`, and define the topological limits `K, L` of `K_ω, L_ω`
   along `ℱ`. Then `K` and `L` are closed (hence compact), cover `X`, are nonempty and proper
   (`a ∈ K \ L`, `b ∈ L \ K`), satisfy open-neighborhood capture by compactness of `Gᶜ`, and are
   connected (any separation lifts by normality to a 2-element open cover `ω₀` contradicting (1)).
3. Thus `X = K ∪ L` is a union of two proper subcontinua, contradicting indecomposability of `X`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3655

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

/-- A finite open cover of `X`. -/
abbrev FinOpenCover (X : Type) [TopologicalSpace X] : Type :=
  {ω : Set (Set X) // ω.Finite ∧ (∀ U ∈ ω, IsOpen U) ∧ ⋃₀ ω = univ}

/-- Refinement preorder on finite open covers of `X`. -/
def Refines {X : Type} [TopologicalSpace X] (ω₂ ω₁ : FinOpenCover X) : Prop :=
  ∀ W ∈ ω₂.val, ∃ W' ∈ ω₁.val, W ⊆ W'

lemma refines_refl {X : Type} [TopologicalSpace X] (ω : FinOpenCover X) : Refines ω ω :=
  fun W hW ↦ ⟨W, hW, subset_rfl⟩

lemma refines_trans {X : Type} [TopologicalSpace X] {ω₁ ω₂ ω₃ : FinOpenCover X}
    (h₁₂ : Refines ω₁ ω₂) (h₂₃ : Refines ω₂ ω₃) : Refines ω₁ ω₃ := by
  intro W hW
  obtain ⟨W', hW', hsub'⟩ := h₁₂ W hW
  obtain ⟨W'', hW'', hsub''⟩ := h₂₃ W' hW'
  exact ⟨W'', hW'', hsub'.trans hsub''⟩

/-- The trivial one-element cover `{univ}`. -/
def topCover (X : Type) [TopologicalSpace X] : FinOpenCover X :=
  ⟨{univ}, finite_singleton univ, fun _ h ↦ h ▸ isOpen_univ, sUnion_singleton univ⟩

/-- Common refinement of two finite open covers. -/
def commonRefinement {X : Type} [TopologicalSpace X]
    (ω₁ ω₂ : FinOpenCover X) : FinOpenCover X :=
  ⟨Set.image2 (· ∩ ·) ω₁.val ω₂.val,
    ω₁.property.1.image2 (· ∩ ·) ω₂.property.1,
    by
      rintro _ ⟨U, hU, V, hV, rfl⟩
      exact (ω₁.property.2.1 U hU).inter (ω₂.property.2.1 V hV),
    by
      ext x
      simp only [mem_sUnion, mem_image2, mem_univ, iff_true]
      have hx₁ : x ∈ ⋃₀ ω₁.val := by rw [ω₁.property.2.2]; trivial
      have hx₂ : x ∈ ⋃₀ ω₂.val := by rw [ω₂.property.2.2]; trivial
      obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx₁
      obtain ⟨V, hV, hxV⟩ := mem_sUnion.mp hx₂
      exact ⟨U ∩ V, ⟨U, hU, V, hV, rfl⟩, hxU, hxV⟩⟩

lemma commonRefinement_left {X : Type} [TopologicalSpace X] (ω₁ ω₂ : FinOpenCover X) :
    Refines (commonRefinement ω₁ ω₂) ω₁ := by
  rintro _ ⟨U, hU, _, _, rfl⟩
  exact ⟨U, hU, inter_subset_left⟩

lemma commonRefinement_right {X : Type} [TopologicalSpace X] (ω₁ ω₂ : FinOpenCover X) :
    Refines (commonRefinement ω₁ ω₂) ω₂ := by
  rintro _ ⟨_, _, V, hV, rfl⟩
  exact ⟨V, hV, inter_subset_right⟩

/-- The filter basis of refinement tails on `FinOpenCover X`. -/
def tailBasis (X : Type) [TopologicalSpace X] : FilterBasis (FinOpenCover X) where
  sets := range fun ω₀ : FinOpenCover X ↦ {ω : FinOpenCover X | Refines ω ω₀}
  nonempty := ⟨_, ⟨topCover X, rfl⟩⟩
  inter_sets := by
    rintro _ _ ⟨ω₁, rfl⟩ ⟨ω₂, rfl⟩
    refine ⟨{ω | Refines ω (commonRefinement ω₁ ω₂)}, ⟨commonRefinement ω₁ ω₂, rfl⟩, ?_⟩
    intro ω hω
    exact ⟨refines_trans hω (commonRefinement_left ω₁ ω₂),
      refines_trans hω (commonRefinement_right ω₁ ω₂)⟩

/-- The filter of refinement tails on `FinOpenCover X`. -/
def tailFilter (X : Type) [TopologicalSpace X] : Filter (FinOpenCover X) :=
  (tailBasis X).filter

lemma tailFilter_neBot (X : Type) [TopologicalSpace X] : (tailFilter X).NeBot := by
  rw [tailFilter, (tailBasis X).hasBasis.neBot_iff]
  rintro _ ⟨ω₀, rfl⟩
  exact ⟨ω₀, refines_refl ω₀⟩

lemma mem_tailFilter {X : Type} [TopologicalSpace X] (ω₀ : FinOpenCover X) :
    {ω : FinOpenCover X | Refines ω ω₀} ∈ tailFilter X :=
  FilterBasis.mem_filter_of_mem (tailBasis X) ⟨ω₀, rfl⟩

/-- Local `ω`-connectedness of `K = U ∪ P` when `P` separates `U` from `V` and admits an `ω`-map
onto a compact Hausdorff connected space `Y`. -/
lemma exists_mem_cover_meeting_both {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X]
    {ω : Set (Set X)} {P U V : Set X}
    (hPc : IsClosed P) (hUo : IsOpen U) (hVo : IsOpen V)
    (hUVdisj : Disjoint U V) (hUVcov : U ∪ V = Pᶜ)
    {Y : Type} [TopologicalSpace Y] [T2Space Y] [ConnectedSpace Y]
    {g : ↥P → Y} (hg : IsOmegaMap ω P g)
    {C D : Set X} (hCc : IsClosed C) (hDc : IsClosed D) (hCDdisj : Disjoint C D)
    (hKsub : U ∪ P ⊆ C ∪ D) (hKC : ((U ∪ P) ∩ C).Nonempty) (hKD : ((U ∪ P) ∩ D).Nonempty) :
    ∃ W ∈ ω, (W ∩ C).Nonempty ∧ (W ∩ D).Nonempty := by
  by_contra hno
  push Not at hno
  have hPsub : P ⊆ C ∪ D := subset_union_right.trans hKsub
  let PC : Set ↥P := Subtype.val ⁻¹' C
  let PD : Set ↥P := Subtype.val ⁻¹' D
  let EC : Set Y := g '' PC
  let ED : Set Y := g '' PD
  have _ : CompactSpace ↥P := isCompact_iff_compactSpace.mp hPc.isCompact
  have hECc : IsClosed EC := ((hCc.preimage continuous_subtypeVal).isCompact.image hg.1).isClosed
  have hEDc : IsClosed ED := ((hDc.preimage continuous_subtypeVal).isCompact.image hg.1).isClosed
  have hEcov : EC ∪ ED = univ := by
    ext y
    simp only [mem_union, mem_univ, iff_true]
    obtain ⟨p, rfl⟩ := hg.2.1 y
    rcases hPsub p.property with hpC | hpD
    · exact Or.inl ⟨p, hpC, rfl⟩
    · exact Or.inr ⟨p, hpD, rfl⟩
  have hEdisj : Disjoint EC ED := by
    rw [Set.disjoint_left]
    rintro y ⟨p₁, hp₁C, rfl⟩ ⟨p₂, hp₂D, hp₂eq⟩
    obtain ⟨W, hWω, hWsub⟩ := hg.2.2 (g p₁)
    have hp₁W : p₁.val ∈ W := hWsub ⟨p₁, rfl, rfl⟩
    have hp₂W : p₂.val ∈ W := hWsub ⟨p₂, hp₂eq, rfl⟩
    have hmem : p₂.val ∈ W ∩ D := ⟨hp₂W, hp₂D⟩
    rw [hno W hWω ⟨p₁.val, hp₁W, hp₁C⟩] at hmem
    exact hmem
  have hKclosed : IsClosed (U ∪ P) := by
    have heq : U ∪ P = Vᶜ := by
      ext x
      constructor
      · rintro (hxU | hxP) hxV
        · exact Set.disjoint_left.mp hUVdisj hxU hxV
        · have hxUV : x ∈ U ∪ V := Or.inr hxV
          rw [hUVcov] at hxUV
          exact hxUV hxP
      · intro hxV
        by_cases hxP : x ∈ P
        · exact Or.inr hxP
        · have hxUV : x ∈ U ∪ V := by rw [hUVcov]; exact hxP
          exact Or.inl (hxUV.resolve_right hxV)
    rw [heq]
    exact hVo.isClosed_compl
  have hclopen_empty : ∀ {A B : Set X}, IsClosed A → IsClosed B → Disjoint A B →
      U ∪ P ⊆ A ∪ B → ((U ∪ P) ∩ A).Nonempty → ((U ∪ P) ∩ B).Nonempty →
      P ∩ B ≠ ∅ := by
    intro A B hAc hBc hABdisj hsub hKA hKB hPBempty
    let M : Set X := (U ∪ P) ∩ B
    have hMc : IsClosed M := hKclosed.inter hBc
    have hMeq : M = U ∩ Aᶜ := by
      ext x
      constructor
      · rintro ⟨hxU | hxP, hxB⟩
        · exact ⟨hxU, fun hxA ↦ Set.disjoint_left.mp hABdisj hxA hxB⟩
        · exact False.elim (by
            have : x ∈ P ∩ B := ⟨hxP, hxB⟩
            rw [hPBempty] at this
            exact this)
      · rintro ⟨hxU, hxA⟩
        have hxAB : x ∈ A ∪ B := hsub (Or.inl hxU)
        exact ⟨Or.inl hxU, hxAB.resolve_left hxA⟩
    have hMo : IsOpen M := by
      rw [hMeq]
      exact hUo.inter hAc.isOpen_compl
    rcases isClopen_iff.mp ⟨hMc, hMo⟩ with hMempty | hMuniv
    · obtain ⟨x, hx⟩ := hKB
      have hxM : x ∈ M := hx
      rw [hMempty] at hxM
      exact hxM
    · obtain ⟨x, hxK, hxA⟩ := hKA
      have hxM : x ∈ M := by rw [hMuniv]; trivial
      exact Set.disjoint_left.mp hABdisj hxA hxM.2
  have hclopenEC : IsClopen EC := by
    refine ⟨hECc, ?_⟩
    have hcompl : ECᶜ = ED := by
      ext y
      constructor
      · intro hy
        have : y ∈ EC ∪ ED := by rw [hEcov]; trivial
        exact this.resolve_left hy
      · intro hyD hyC
        exact Set.disjoint_left.mp hEdisj hyC hyD
    rw [← isClosed_compl_iff, hcompl]
    exact hEDc
  rcases isClopen_iff.mp hclopenEC with hECempty | hECuniv
  · apply hclopen_empty hDc hCc hCDdisj.symm (by rw [union_comm D C]; exact hKsub) hKD hKC
    ext x
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hxP hxC
    have hgx : g ⟨x, hxP⟩ ∈ EC := ⟨⟨x, hxP⟩, hxC, rfl⟩
    rw [hECempty] at hgx
    exact hgx
  · apply hclopen_empty hCc hDc hCDdisj hKsub hKC hKD
    ext x
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hxP hxD
    have hgxD : g ⟨x, hxP⟩ ∈ ED := ⟨⟨x, hxP⟩, hxD, rfl⟩
    have hgxC : g ⟨x, hxP⟩ ∈ EC := by rw [hECuniv]; trivial
    exact Set.disjoint_left.mp hEdisj hgxC hgxD

/-- Topological limit of a family of sets `S : FinOpenCover X → Set X` along an ultrafilter `ℱ`. -/
def ulim {X : Type} [TopologicalSpace X] (ℱ : Ultrafilter (FinOpenCover X))
    (S : FinOpenCover X → Set X) : Set X :=
  {x : X | ∀ O : Set X, IsOpen O → x ∈ O → {ω | (S ω ∩ O).Nonempty} ∈ ℱ}

lemma isClosed_ulim {X : Type} [TopologicalSpace X] (ℱ : Ultrafilter (FinOpenCover X))
    (S : FinOpenCover X → Set X) : IsClosed (ulim ℱ S) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  simp only [ulim, mem_compl_iff, mem_ofPred_eq] at hx
  push Not at hx
  obtain ⟨O, hOo, hxO, hnot⟩ := hx
  refine ⟨O, fun y hyO hyK ↦ hnot (hyK O hOo hyO), hOo, hxO⟩

lemma ulim_union_eq_univ {X : Type} [TopologicalSpace X] (ℱ : Ultrafilter (FinOpenCover X))
    {S₁ S₂ : FinOpenCover X → Set X} (hcov : ∀ ω, S₁ ω ∪ S₂ ω = univ) :
    ulim ℱ S₁ ∪ ulim ℱ S₂ = univ := by
  ext x
  simp only [mem_union, mem_univ, iff_true]
  by_contra hneither
  rcases not_or.mp hneither with ⟨h₁, h₂⟩
  simp only [ulim, mem_ofPred_eq] at h₁ h₂
  push Not at h₁ h₂
  obtain ⟨O₁, hO₁o, hxO₁, hnot₁⟩ := h₁
  obtain ⟨O₂, hO₂o, hxO₂, hnot₂⟩ := h₂
  have hc₁ : {ω | (S₁ ω ∩ O₁).Nonempty}ᶜ ∈ ℱ := ℱ.compl_mem_iff_notMem.mpr hnot₁
  have hc₂ : {ω | (S₂ ω ∩ O₂).Nonempty}ᶜ ∈ ℱ := ℱ.compl_mem_iff_notMem.mpr hnot₂
  obtain ⟨ω, hω₁, hω₂⟩ := Ultrafilter.nonempty_of_mem (ℱ.inter_mem hc₁ hc₂)
  have hx : x ∈ S₁ ω ∪ S₂ ω := by rw [hcov ω]; trivial
  rcases hx with hx₁ | hx₂
  · exact hω₁ ⟨x, hx₁, hxO₁⟩
  · exact hω₂ ⟨x, hx₂, hxO₂⟩

/-- Open-neighborhood capture: in a compact space, any open set `G ⊇ ulim ℱ S` contains `S ω` for
`ℱ`-many `ω`. -/
lemma eventually_subset_of_ulim_subset {X : Type} [TopologicalSpace X] [CompactSpace X]
    (ℱ : Ultrafilter (FinOpenCover X)) {S : FinOpenCover X → Set X}
    {G : Set X} (hGo : IsOpen G) (hsub : ulim ℱ S ⊆ G) :
    {ω | S ω ⊆ G} ∈ ℱ := by
  by_contra hnot
  have hT : {ω | ¬ S ω ⊆ G} ∈ ℱ := ℱ.compl_mem_iff_notMem.mpr hnot
  have hTne : {ω | ¬ S ω ⊆ G}.Nonempty := Ultrafilter.nonempty_of_mem hT
  obtain ⟨ω₀, hω₀⟩ := hTne
  have hex₀ : ∃ x : X, x ∈ S ω₀ ∧ x ∉ G := by
    by_contra hall
    push Not at hall
    exact hω₀ hall
  obtain ⟨x₀, _, hx₀G⟩ := hex₀
  have hpick : ∀ ω : FinOpenCover X, ∃ x : X, x ∉ G ∧ (¬ S ω ⊆ G → x ∈ S ω) := by
    intro ω
    by_cases h : ¬ S ω ⊆ G
    · have hex : ∃ x : X, x ∈ S ω ∧ x ∉ G := by
        by_contra hall
        push Not at hall
        exact h hall
      obtain ⟨x, hxS, hxG⟩ := hex
      exact ⟨x, hxG, fun _ ↦ hxS⟩
    · exact ⟨x₀, hx₀G, fun h' ↦ False.elim (h h')⟩
  choose φ hφG hφS using hpick
  have hcomp : IsCompact Gᶜ := hGo.isClosed_compl.isCompact
  have hmemGc : Gᶜ ∈ ℱ.map φ := by
    change φ ⁻¹' Gᶜ ∈ ℱ
    exact Filter.mem_of_superset Filter.univ_mem fun ω _ ↦ hφG ω
  obtain ⟨x, hxGc, hle⟩ := hcomp.ultrafilter_le_nhds (ℱ.map φ) (Filter.le_principal_iff.mpr hmemGc)
  have hxUlim : x ∈ ulim ℱ S := by
    intro O hOo hxO
    have hOmem : φ ⁻¹' O ∈ ℱ := hle (hOo.mem_nhds hxO)
    refine Filter.mem_of_superset (ℱ.inter_mem hT hOmem) ?_
    rintro ω ⟨hωT, hωO⟩
    exact ⟨φ ω, hφS ω hωT, hωO⟩
  exact hxGc (hsub hxUlim)

/-- Connectedness of `ulim ℱ S` when every `S ω` is `ω`-connected and `ℱ` extends `tailFilter X`. -/
lemma isConnected_ulim {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (ℱ : Ultrafilter (FinOpenCover X))
    (hℱtail : ∀ ω₀ : FinOpenCover X, {ω | Refines ω ω₀} ∈ ℱ)
    {S : FinOpenCover X → Set X} (hne : (ulim ℱ S).Nonempty)
    (hωconn : ∀ ω : FinOpenCover X, ∀ C D : Set X,
      IsClosed C → IsClosed D → Disjoint C D →
      S ω ⊆ C ∪ D → (S ω ∩ C).Nonempty → (S ω ∩ D).Nonempty →
      ∃ W ∈ ω.val, (W ∩ C).Nonempty ∧ (W ∩ D).Nonempty) :
    IsConnected (ulim ℱ S) := by
  refine ⟨hne, ?_⟩
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro C D hCc hDc hKsub hKdisj
  by_contra hnot
  rcases not_or.mp hnot with ⟨hnotC, hnotD⟩
  have hKCne : (ulim ℱ S ∩ C).Nonempty := by
    by_contra hempty
    apply hnotD
    intro x hxK
    rcases hKsub hxK with hxC | hxD
    · exact False.elim (hempty ⟨x, hxK, hxC⟩)
    · exact hxD
  have hKDne : (ulim ℱ S ∩ D).Nonempty := by
    by_contra hempty
    apply hnotC
    intro x hxK
    rcases hKsub hxK with hxC | hxD
    · exact hxC
    · exact False.elim (hempty ⟨x, hxK, hxD⟩)
  let C' : Set X := ulim ℱ S ∩ C
  let D' : Set X := ulim ℱ S ∩ D
  have hC'c : IsClosed C' := (isClosed_ulim ℱ S).inter hCc
  have hD'c : IsClosed D' := (isClosed_ulim ℱ S).inter hDc
  have hC'D'disj : Disjoint C' D' := by
    rw [Set.disjoint_left]
    intro x hxC' hxD'
    have hx : x ∈ ulim ℱ S ∩ (C ∩ D) := ⟨hxC'.1, hxC'.2, hxD'.2⟩
    rw [hKdisj] at hx
    exact hx
  obtain ⟨GC, GD, hGCo, hGDo, hC'GC, hD'GD, hGdisj⟩ := normal_separation hC'c hD'c hC'D'disj
  obtain ⟨HC, hHCo, hC'HC, hclHC⟩ := normal_exists_closure_subset hC'c hGCo hC'GC
  obtain ⟨HD, hHDo, hD'HD, hclHD⟩ := normal_exists_closure_subset hD'c hGDo hD'GD
  have hclDisj : Disjoint (closure HC) (closure HD) :=
    hGdisj.mono hclHC hclHD
  let ω₀ : FinOpenCover X :=
    ⟨{(closure HC)ᶜ, (closure HD)ᶜ},
      (finite_singleton _).insert _,
      by
        rintro W (rfl | h)
        · exact isClosed_closure.isOpen_compl
        · rw [mem_singleton_iff.mp h]; exact isClosed_closure.isOpen_compl,
      by
        ext x
        simp only [mem_sUnion, mem_insert_iff, mem_singleton_iff, mem_univ, iff_true]
        by_cases hx : x ∈ closure HC
        · exact ⟨(closure HD)ᶜ, Or.inr rfl, fun h ↦ Set.disjoint_left.mp hclDisj hx h⟩
        · exact ⟨(closure HC)ᶜ, Or.inl rfl, hx⟩⟩
  have hKsubH : ulim ℱ S ⊆ HC ∪ HD := by
    intro x hxK
    rcases hKsub hxK with hxC | hxD
    · exact Or.inl (hC'HC ⟨hxK, hxC⟩)
    · exact Or.inr (hD'HD ⟨hxK, hxD⟩)
  obtain ⟨c, hcK, hcC⟩ := hKCne
  obtain ⟨d, hdK, hdD⟩ := hKDne
  have hS1 : {ω | Refines ω ω₀} ∈ ℱ := hℱtail ω₀
  have hS2 : {ω | S ω ⊆ HC ∪ HD} ∈ ℱ :=
    eventually_subset_of_ulim_subset ℱ (hHCo.union hHDo) hKsubH
  have hS3 : {ω | (S ω ∩ HC).Nonempty} ∈ ℱ := hcK HC hHCo (hC'HC ⟨hcK, hcC⟩)
  have hS4 : {ω | (S ω ∩ HD).Nonempty} ∈ ℱ := hdK HD hHDo (hD'HD ⟨hdK, hdD⟩)
  obtain ⟨ω, ⟨hω1, hω2⟩, ⟨hω3, hω4⟩⟩ :=
    Ultrafilter.nonempty_of_mem (ℱ.inter_mem (ℱ.inter_mem hS1 hS2) (ℱ.inter_mem hS3 hS4))
  obtain ⟨xC, hxCS, hxCHC⟩ := hω3
  obtain ⟨xD, hxDS, hxDHD⟩ := hω4
  obtain ⟨W, hWω, hWC, hWD⟩ := hωconn ω (closure HC) (closure HD)
    isClosed_closure isClosed_closure hclDisj
    (hω2.trans (union_subset_union subset_closure subset_closure))
    ⟨xC, hxCS, subset_closure hxCHC⟩ ⟨xD, hxDS, subset_closure hxDHD⟩
  obtain ⟨W', hW'ω₀, hWW'⟩ := hω1 W hWω
  rcases hW'ω₀ with rfl | hW'
  · obtain ⟨z, hzW, hzC⟩ := hWC
    exact hWW' hzW hzC
  · rw [mem_singleton_iff.mp hW'] at hWW'
    obtain ⟨z, hzW, hzD⟩ := hWD
    exact hWW' hzW hzD

/-- **TBE-OP-3655** is true: every indecomposable compact Hausdorff continuum is an Alexandroff
manifold with respect to the class of connected compact Hausdorff spaces. -/
theorem proved :
    QagtPartQ1.TodorovValovIndecomposableContinuumIsAlexandroffContinuumManifold := by
  intro X _ hIndec
  have hCont : IsContinuum X := hIndec.1
  have hNotDec : ¬ IsDecomposableContinuum X := hIndec.2
  have _ : Nontrivial X := hCont.1
  have _ : CompactSpace X := hCont.2.1
  have _ : ConnectedSpace X := hCont.2.2.1
  have _ : T2Space X := hCont.2.2.2
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro A B hAc hBc hABdisj hAint hBint
  by_contra hno
  push Not at hno
  have hbad : ∀ ω : FinOpenCover X, ∃ (P U V : Set X),
      IsClosed P ∧ Disjoint P (A ∪ B) ∧ IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      A ⊆ U ∧ B ⊆ V ∧ U ∪ V = Pᶜ ∧
      ∃ (Y : Type) (tY : TopologicalSpace Y) (g : ↥P → Y),
        @CompactSpace Y tY ∧ @T2Space Y tY ∧ @ConnectedSpace Y tY ∧
        @IsOmegaMap X Y _ tY ω.val P g := by
    intro ω
    obtain ⟨P, hPpart, Y, tY, g, hYc, hYt2, hYconn, hg⟩ := hno ω.val ω.property.2.1 ω.property.2.2
    obtain ⟨hPc, hPdisj, U, V, hUo, hVo, hUVdisj, hAU, hBV, hUVcov⟩ := hPpart
    exact ⟨P, U, V, hPc, hPdisj, hUo, hVo, hUVdisj, hAU, hBV, hUVcov,
      Y, tY, g, hYc, hYt2, hYconn, hg⟩
  choose P U V hPc _ hUo hVo hUVdisj hAU hBV hUVcov Y tY g hYc hYt2 hYconn hg using hbad
  have _ : (tailFilter X).NeBot := tailFilter_neBot X
  let ℱ : Ultrafilter (FinOpenCover X) := Ultrafilter.of (tailFilter X)
  have hℱtail : ∀ ω₀ : FinOpenCover X, {ω | Refines ω ω₀} ∈ ℱ := fun ω₀ ↦
    Ultrafilter.of_le (tailFilter X) (mem_tailFilter ω₀)
  let Kω : FinOpenCover X → Set X := fun ω ↦ U ω ∪ P ω
  let Lω : FinOpenCover X → Set X := fun ω ↦ V ω ∪ P ω
  let K : Set X := ulim ℱ Kω
  let L : Set X := ulim ℱ Lω
  obtain ⟨a, haInt⟩ := hAint
  obtain ⟨b, hbInt⟩ := hBint
  have haK : a ∈ K := fun O _ haO ↦ by
    have hall : {ω | (Kω ω ∩ O).Nonempty} = univ := by
      ext ω
      simp only [mem_ofPred_eq, mem_univ, iff_true]
      exact ⟨a, Or.inl (hAU ω (interior_subset haInt)), haO⟩
    rw [hall]
    exact Filter.univ_mem
  have hbL : b ∈ L := fun O _ hbO ↦ by
    have hall : {ω | (Lω ω ∩ O).Nonempty} = univ := by
      ext ω
      simp only [mem_ofPred_eq, mem_univ, iff_true]
      exact ⟨b, Or.inl (hBV ω (interior_subset hbInt)), hbO⟩
    rw [hall]
    exact Filter.univ_mem
  have hbnotK : b ∉ K := by
    intro hbK
    have hmem := hbK (interior B) isOpen_interior hbInt
    obtain ⟨ω, x, hxK, hxB⟩ := Ultrafilter.nonempty_of_mem hmem
    have hxV : x ∈ V ω := hBV ω (interior_subset hxB)
    rcases hxK with hxU | hxP
    · exact Set.disjoint_left.mp (hUVdisj ω) hxU hxV
    · have hxUV : x ∈ U ω ∪ V ω := Or.inr hxV
      rw [hUVcov ω] at hxUV
      exact hxUV hxP
  have hanotL : a ∉ L := by
    intro haL
    have hmem := haL (interior A) isOpen_interior haInt
    obtain ⟨ω, x, hxL, hxA⟩ := Ultrafilter.nonempty_of_mem hmem
    have hxU : x ∈ U ω := hAU ω (interior_subset hxA)
    rcases hxL with hxV | hxP
    · exact Set.disjoint_left.mp (hUVdisj ω) hxU hxV
    · have hxUV : x ∈ U ω ∪ V ω := Or.inl hxU
      rw [hUVcov ω] at hxUV
      exact hxUV hxP
  have hKLcov : K ∪ L = univ := ulim_union_eq_univ ℱ fun ω ↦ by
    ext x
    simp only [Kω, Lω, mem_union, mem_univ, iff_true]
    by_cases hxP : x ∈ P ω
    · exact Or.inl (Or.inr hxP)
    · have hxUV : x ∈ U ω ∪ V ω := by rw [hUVcov ω]; exact hxP
      rcases hxUV with hxU | hxV
      · exact Or.inl (Or.inl hxU)
      · exact Or.inr (Or.inl hxV)
  have hKconn : IsConnected K :=
    isConnected_ulim ℱ hℱtail ⟨a, haK⟩ fun ω C D hCc hDc hCD hsub hC hD ↦
      @exists_mem_cover_meeting_both X _ _ _ ω.val (P ω) (U ω) (V ω)
        (hPc ω) (hUo ω) (hVo ω) (hUVdisj ω) (hUVcov ω) (Y ω) (tY ω) (hYt2 ω) (hYconn ω)
        (g ω) (hg ω) C D hCc hDc hCD hsub hC hD
  have hLconn : IsConnected L :=
    isConnected_ulim ℱ hℱtail ⟨b, hbL⟩ fun ω C D hCc hDc hCD hsub hC hD ↦
      @exists_mem_cover_meeting_both X _ _ _ ω.val (P ω) (V ω) (U ω)
        (hPc ω) (hVo ω) (hUo ω) (hUVdisj ω).symm (by rw [union_comm, hUVcov ω])
        (Y ω) (tY ω) (hYt2 ω) (hYconn ω) (g ω) (hg ω) C D hCc hDc hCD hsub hC hD
  exact hNotDec ⟨hCont, K, L, (isClosed_ulim ℱ Kω).isCompact, hKconn,
    fun h ↦ hbnotK (h ▸ mem_univ b), (isClosed_ulim ℱ Lω).isCompact, hLconn,
    fun h ↦ hanotL (h ▸ mem_univ a), hKLcov⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3655
