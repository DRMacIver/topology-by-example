/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch5
import Engelking.Ch1.Part2
import Engelking.Ch2.Part1
import Engelking.Ch3.Part1
import Engelking.Ch4.Part2
import Engelking.Ch5.Part1

/-!
# `Engelking.Ch5.Part2` (part 2 of 3)

This module consolidates 30 items of the library, each in its own section, in dependency order:

* `Engelking.Ch5.S5_1.I5_1_11`
* `Engelking.Ch5.S5_1.I5_1_12`
* `Engelking.Ch5.S5_1.I5_1_28`
* `Engelking.Ch5.S5_1.I5_1_29`
* `Engelking.Ch5.S5_1.I5_1_3`
* `Engelking.Ch5.S5_1.I5_1_30`
* `Engelking.Ch5.S5_1.I5_1_33`
* `Engelking.Ch5.S5_1.I5_1_37`
* `Engelking.Ch5.S5_1.I5_1_8`
* `Engelking.Ch5.S5_1.I5_1_9`
* `Engelking.Ch5.S5_1.I5_1_D_normal_cover_characterizations`
* `Engelking.Ch5.S5_2.I5_2_3`
* `Engelking.Ch5.S5_2.I5_2_5`
* `Engelking.Ch5.S5_2.I5_2_6`
* `Engelking.Ch5.S5_2.I5_2_7`
* `Engelking.Ch5.S5_2.I5_2_8`
* `Engelking.Ch5.S5_2.I5_2_9`
* `Engelking.Ch5.S5_3.I5_3_1`
* `Engelking.Ch5.S5_3.I5_3_10`
* `Engelking.Ch5.S5_3.I5_3_11`
* `Engelking.Ch5.S5_3.I5_3_2`
* `Engelking.Ch5.S5_3.I5_3_4`
* `Engelking.Ch5.S5_3.I5_3_D_remark_weakly_normal_countably_paracompact`
* `Engelking.Ch5.S5_4.I5_4_5`
* `Engelking.Ch5.S5_4.I5_4_7`
* `Engelking.Ch5.S5_4.I5_4_D_development_characterization`
* `Engelking.Ch5.S5_4.I5_4_D_point_regular_cardinality`
* `Engelking.Ch5.S5_4.I5_4_D_point_regular_characterization`
* `Engelking.Ch5.S5_4.I5_4_D_regular_is_point_regular`
* `Engelking.Ch5.S5_4.I5_4_D_strong_is_development`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I5_1_11

open Set Topology
namespace Engelking

universe u

/-- A subfamily of a locally finite indexed family is locally finite. -/
private lemma locallyFiniteFamily_restrict_private {X : Type u} [TopologicalSpace X] {S : Type*}
    {A : S → Set X} (h : LocallyFiniteFamily A) (C : Set S) :
    LocallyFiniteFamily (fun s : C => A s) := by
  rw [locallyFiniteFamily_iff] at h ⊢
  exact h.comp_injective Subtype.val_injective

/-- Engelking 5.1.11. For a regular space `X`, the following four conditions are equivalent, listed in the
book's order: `X` is paracompact; every open cover of `X` has an open σ-locally finite refinement; every open
cover of `X` has a locally finite refinement; every open cover of `X` has a closed locally finite refinement.
Refinements are indexed families in `Type u`, and a refinement is required to be a cover. -/
theorem tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite
    {X : Type u} [TopologicalSpace X] (hX : IsRegularSpace X) :
    [ IsParacompact X,
      ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsSigmaLocallyFiniteFamily B,
      ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsCover B ∧ IsRefinement B A ∧ LocallyFiniteFamily B,
      ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsClosedCover B ∧ IsRefinement B A ∧ LocallyFiniteFamily B ].TFAE := by
  tfae_have 1 → 2 := by
    intro h S A hA
    unfold IsParacompact at h
    obtain ⟨T, B, hBo, hR, hlf⟩ := h.2 S A hA
    -- A locally finite family is σ-locally finite: take every level to be all of `T`.
    exact ⟨T, B, hBo, hR, ⟨fun _ => univ, fun _ => locallyFiniteFamily_restrict_private hlf univ,
      fun t => ⟨0, mem_univ t⟩⟩⟩
  tfae_have 2 → 3 := by
    intro h S A hA
    obtain ⟨T, B, hBo, hR, hσ⟩ := h S A hA
    obtain ⟨T', B', hBc, hlf, hR'⟩ :=
      exists_locallyFinite_refinement_of_isOpenCover_isSigmaLocallyFiniteFamily hBo hσ
    refine ⟨T', B', hBc, ?_, hlf⟩
    -- Refinement is transitive: each `B' t'` lies in some `B t`, which lies in some `A s`.
    unfold IsRefinement at hR hR' ⊢
    intro t'
    obtain ⟨t, ht⟩ := hR' t'
    obtain ⟨s, hs⟩ := hR t
    exact ⟨s, ht.trans hs⟩
  tfae_have 3 → 4 := by
    intro h S A hA
    obtain ⟨F, hFc, hFlf, hFU⟩ := exists_closed_locallyFinite_cover_shrinking hX
      (fun S' A' hA' => by
        obtain ⟨T, B, h1, h2, h3⟩ := h S' A' hA'
        exact ⟨T, B, h1, h3, h2⟩) S A hA
    exact ⟨S, F, hFc, fun s => ⟨s, hFU s⟩, hFlf⟩
  tfae_have 4 → 1 := by
    intro h
    unfold IsParacompact
    have hT3 : T3Space X := isRegularSpace_iff_t3Space.1 hX
    refine ⟨inferInstance, fun S A hA => ?_⟩
    obtain ⟨T, V, hVo, hR, hlf⟩ :=
      exists_locallyFiniteOpenRefinement_of_locallyFiniteClosedRefinement h S A hA
    exact ⟨T, V, hVo, hR, hlf⟩
  tfae_finish

end Engelking

end I5_1_11

section I5_1_12

open Set Topology
namespace Engelking

universe u

/-- If every open cover has an open star refinement (indexed form), then `X` is regular, using
`T₁` for the closedness of points. The cover used is `{X ∖ F, X ∖ {x}}`, indexed by `ULift Bool`. -/
private theorem i512_regular {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsStarRefinement B A) :
    Engelking.IsRegularSpace X := by
  refine ⟨inferInstance, fun x F hF hxF => ?_⟩
  let A : ULift.{u} Bool → Set X := fun b => if b.down then Fᶜ else {x}ᶜ
  have hA : IsOpenCover A := by
    refine ⟨isCover_iff_forall_exists.2 fun y => ?_, fun b => ?_⟩
    · by_cases hy : y ∈ F
      · refine ⟨ULift.up false, ?_⟩
        have hyx : y ≠ x := fun e => hxF (e ▸ hy)
        exact hyx
      · exact ⟨ULift.up true, hy⟩
    · obtain ⟨b⟩ := b
      cases b
      · exact isOpen_compl_singleton
      · exact hF.isOpen_compl
  obtain ⟨T, B, hBo, hst⟩ := h (ULift.{u} Bool) A hA
  obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hBo.1 x
  obtain ⟨b, hb⟩ := hst t
  have hxstar : x ∈ starOfSet B (B t) := mem_starOfSet_iff.2 ⟨t, ⟨x, ht, ht⟩, ht⟩
  have hsub : starOfSet B (B t) ⊆ Fᶜ := by
    obtain ⟨b⟩ := b
    cases b with
    | false => exact ((hb hxstar) rfl).elim
    | true => exact hb
  have hclsub : closure (B t) ⊆ Fᶜ := by
    intro y hy
    obtain ⟨t', ht'⟩ := isCover_iff_forall_exists.1 hBo.1 y
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.1 hy (B t') (hBo.2 t') ht'
    exact hsub (mem_starOfSet_iff.2 ⟨t', ⟨z, hz2, hz1⟩, ht'⟩)
  refine ⟨B t, (closure (B t))ᶜ, hBo.2 t, isClosed_closure.isOpen_compl, ht, ?_, ?_⟩
  · intro y hy hcl
    exact hclsub hcl hy
  · exact disjoint_iff_inter_eq_empty.1 (disjoint_compl_right.mono_left subset_closure)

/-- Unindexed form of the star-refinement hypothesis, obtained from the indexed one. -/
private theorem i512_unindexed {X : Type u} [TopologicalSpace X]
    (h : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsStarRefinement B A) :
    ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
      ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ IsStarRefinementSet 𝒱 𝒰 := by
  intro 𝒰 h𝒰
  have hc1 : ⋃₀ 𝒰 = univ := h𝒰.1
  have hU : IsOpenCover (fun U : 𝒰 => (U : Set X)) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun U => h𝒰.2 U.1 U.2⟩
    have hx : x ∈ ⋃₀ 𝒰 := by rw [hc1]; trivial
    obtain ⟨A, hA, hxA⟩ := mem_sUnion.1 hx
    exact ⟨⟨A, hA⟩, hxA⟩
  obtain ⟨T, B, hBo, hst⟩ := h 𝒰 (fun U : 𝒰 => (U : Set X)) hU
  refine ⟨Set.range B, ⟨?_, ?_⟩, ?_⟩
  · unfold IsCoverSet
    rw [sUnion_range]
    exact hBo.1
  · rintro _ ⟨t, rfl⟩
    exact hBo.2 t
  · unfold IsStarRefinementSet IsStarRefinement
    rintro ⟨_, τ, rfl⟩
    obtain ⟨s, hs⟩ := hst τ
    refine ⟨s, fun y hy => ?_⟩
    obtain ⟨⟨_, σ, rfl⟩, hmeet, hyσ⟩ := mem_starOfSet_iff.1 hy
    exact hs (mem_starOfSet_iff.2 ⟨σ, hmeet, hyσ⟩)

/-- A σ-discrete unindexed family, viewed as an indexed family indexed by itself, is σ-discrete. -/
private theorem i512_sigmaDiscrete_of_set {X : Type u} [TopologicalSpace X] {𝒱 : Set (Set X)}
    (h : IsSigmaDiscreteSet 𝒱) : IsSigmaDiscreteFamily (fun V : 𝒱 => (V : Set X)) := by
  obtain ⟨F, hF, hEq⟩ := h
  refine ⟨fun n => {V : 𝒱 | (V : Set X) ∈ F n}, fun n => ?_, fun V => ?_⟩
  · let f : {V : 𝒱 | (V : Set X) ∈ F n} → F n := fun s => ⟨s.1.1, s.2⟩
    have hf : Function.Injective f := by
      rintro ⟨⟨V, hV⟩, hVF⟩ ⟨⟨W, hW⟩, hWF⟩ e
      have hVW : V = W := congrArg Subtype.val e
      subst hVW
      rfl
    intro x
    obtain ⟨U, hU, hs⟩ := hF n x
    refine ⟨U, hU, ?_⟩
    intro a ha b hb
    exact hf (hs (show f a ∈ {s : F n | (U ∩ (fun A : F n => (A : Set X)) s).Nonempty} from ha)
      (show f b ∈ {s : F n | (U ∩ (fun A : F n => (A : Set X)) s).Nonempty} from hb))
  · have hV : (V : Set X) ∈ ⋃ n, F n := by
      rw [← hEq]
      exact V.2
    obtain ⟨n, hn⟩ := mem_iUnion.1 hV
    exact ⟨n, hn⟩

/-- Every open cover has an open σ-discrete refinement, given the indexed star-refinement hypothesis. -/
private theorem i512_sigma {X : Type u} [TopologicalSpace X]
    (h : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsStarRefinement B A)
    (S : Type u) (A : S → Set X) (hA : IsOpenCover A) :
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsSigmaDiscreteFamily B := by
  have hAset : IsOpenCoverSet (Set.range A) := by
    refine ⟨?_, ?_⟩
    · unfold IsCoverSet
      rw [sUnion_range]
      exact hA.1
    · rintro _ ⟨s, rfl⟩
      exact hA.2 s
  obtain ⟨𝒱, h𝒱, hσ, hR⟩ :=
    exists_isOpenCoverSet_isSigmaDiscreteSet_refinement_of_forall_isOpenStarRefinement
      (i512_unindexed h) (Set.range A) hAset
  have hc1 : ⋃₀ 𝒱 = univ := h𝒱.1
  have hcov : IsCover (fun V : 𝒱 => (V : Set X)) := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    have hx : x ∈ ⋃₀ 𝒱 := by rw [hc1]; trivial
    obtain ⟨V, hV, hxV⟩ := mem_sUnion.1 hx
    exact ⟨⟨V, hV⟩, hxV⟩
  refine ⟨𝒱, fun V => (V : Set X), ⟨hcov, fun V => h𝒱.2 V.1 V.2⟩, ?_,
    i512_sigmaDiscrete_of_set hσ⟩
  have hR' : ∀ V : 𝒱, ∃ s : Set.range A, (V : Set X) ⊆ (s : Set X) := hR
  intro V
  obtain ⟨⟨U, hU⟩, hVU⟩ := hR' V
  obtain ⟨s, rfl⟩ := hU
  exact ⟨s, hVU⟩

/-- Engelking 5.1.12. For a `T₁`-space `X`, the following are equivalent: (i) `X` is paracompact;
(ii) every open cover has an open barycentric refinement; (iii) every open cover has an open star
refinement; (iv) `X` is regular and every open cover has an open σ-discrete refinement. Covers and
refinements are indexed families, with the indices in `Type u` (decisions D1 and D6). -/
theorem tfae_isParacompact_barycentric_starRefinement_regular_sigmaDiscrete
    (X : Type u) [TopologicalSpace X] [T1Space X] :
    [ IsParacompact X,
      ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsBarycentricRefinement B A,
      ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsStarRefinement B A,
      Engelking.IsRegularSpace X ∧
        ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
          ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧
            IsSigmaDiscreteFamily B ].TFAE := by
  tfae_have 1 → 2 := by
    intro h1 S A hA
    obtain ⟨hT2, hpc⟩ := isParacompact_iff.1 h1
    have := hT2
    have := hpc
    have hreg : Engelking.IsRegularSpace X := isRegularSpace_iff_t3Space.2 inferInstance
    have hcl : IsParacompact X → ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsClosedCover B ∧ IsRefinement B A ∧ LocallyFiniteFamily B :=
      ((tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite
        hreg).out 1 4).1
    obtain ⟨T, B, hBc, hR, hlf⟩ := hcl h1 S A hA
    exact exists_isOpenCover_isBarycentricRefinement_of_isClosedCover_locallyFinite_refinement
      hA hBc hlf hR
  tfae_have 2 → 3 := by
    intro h2 S A hA
    obtain ⟨T1, B1, hB1, hB1A⟩ := h2 S A hA
    obtain ⟨T2, B2, hB2, hB2B1⟩ := h2 T1 B1 hB1
    rcases isEmpty_or_nonempty X with hE | hN
    · have := hE
      refine ⟨S, A, hA, ?_⟩
      intro s
      exact ⟨s, fun y _ => isEmptyElim y⟩
    · have := hN
      exact ⟨T2, B2, hB2, isStarRefinement_of_barycentric_barycentric hB2.1 hB1.1 hA.1 hB2B1 hB1A⟩
  tfae_have 3 → 4 := by
    intro h3
    exact ⟨i512_regular h3, i512_sigma h3⟩
  tfae_have 4 → 1 := by
    intro h4
    have hreg : Engelking.IsRegularSpace X := h4.1
    have hσ : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧
          IsSigmaLocallyFiniteFamily B := by
      intro S A hA
      obtain ⟨T, B, hB, hR, hs⟩ := h4.2 S A hA
      exact ⟨T, B, hB, hR, isSigmaLocallyFiniteFamily_of_isSigmaDiscreteFamily hs⟩
    have hpc : (∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧
          IsSigmaLocallyFiniteFamily B) → IsParacompact X :=
      ((tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite
        hreg).out 2 1).1
    exact hpc hσ
  tfae_finish

end Engelking

end I5_1_12

section I5_1_28

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.28. Paracompactness is hereditary with respect to `F_σ`-subsets: if `X` is paracompact
and `M ⊆ X` is a countable union of closed subsets of `X`, then the subspace `M` is paracompact. -/
theorem isParacompact_of_isFsigma_subset {X : Type u} [TopologicalSpace X] (hX : IsParacompact X)
    (M : Set X) (hM : IsFsigma M) : IsParacompact ↥M := by
  -- Paracompact spaces are regular (Theorem 5.1.11 needs this).
  obtain ⟨hT2, hXP⟩ := hX
  have hPc : ParacompactSpace X := (isParacompact_iff.1 ⟨hT2, hXP⟩).2
  have hXreg : IsRegularSpace X := isRegularSpace_iff_t3Space.2 inferInstance
  have : T3Space X := isRegularSpace_iff_t3Space.1 hXreg
  have hMreg : IsRegularSpace ↥M := isRegularSpace_iff_t3Space.2 inferInstance
  obtain ⟨F, hFc, hMF⟩ := hM
  refine ((tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite
    hMreg).out 1 2).2 ?_
  intro S A hA
  have hAc : ⋃ s, A s = univ := hA.1
  have hVex : ∀ s, ∃ V : Set X, IsOpen V ∧ Subtype.val ⁻¹' V = A s :=
    fun s => isOpen_induced_iff.1 (hA.2 s)
  choose V hVo hVA using hVex
  -- For each `i`, the open cover `{V_s} ∪ {X ∖ F_i}` of `X`.
  have hCcov : ∀ i : ℕ, IsOpenCover (fun o : Option S => o.elim (F i)ᶜ V) := by
    intro i
    refine ⟨?_, ?_⟩
    · refine eq_univ_of_forall fun x => ?_
      by_cases hx : x ∈ F i
      · have hxM : x ∈ M := by
          rw [hMF]
          exact mem_iUnion.2 ⟨i, hx⟩
        have h1 : (⟨x, hxM⟩ : ↥M) ∈ ⋃ s, A s := by
          rw [hAc]
          exact mem_univ _
        obtain ⟨s, hs⟩ := mem_iUnion.1 h1
        refine mem_iUnion.2 ⟨some s, ?_⟩
        show x ∈ V s
        rw [← hVA s] at hs
        exact hs
      · exact mem_iUnion.2 ⟨none, hx⟩
    · intro o
      cases o with
      | none => exact (hFc i).isOpen_compl
      | some s => exact hVo s
  -- Locally finite open refinements `B i` of these covers in `X`.
  choose T B hBo hBR hBlf using fun i : ℕ => hXP (Option S) (fun o : Option S => o.elim (F i)ᶜ V)
    (hCcov i)
  refine ⟨(Σ i : ℕ, {t : T i // (B i t ∩ F i).Nonempty}),
    fun p => Subtype.val ⁻¹' B p.1 p.2.1, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- the family covers `M`
    refine eq_univ_of_forall fun y => ?_
    have hy : (y : X) ∈ ⋃ n, F n := by
      rw [← hMF]
      exact y.2
    obtain ⟨i, hi⟩ := mem_iUnion.1 hy
    have hcov : (y : X) ∈ ⋃ t, B i t := by
      have hc : ⋃ t, B i t = univ := (hBo i).1
      rw [hc]
      exact mem_univ _
    obtain ⟨t, ht⟩ := mem_iUnion.1 hcov
    exact mem_iUnion.2 ⟨⟨i, ⟨t, y, ht, hi⟩⟩, ht⟩
  · intro p
    exact ((hBo p.1).2 p.2.1).preimage continuous_subtypeVal
  · -- refinement of `{A_s}`
    intro p
    obtain ⟨o, ho⟩ := hBR p.1 p.2.1
    cases o with
    | none =>
      exfalso
      obtain ⟨y, hy1, hy2⟩ := p.2.2
      have h3 : y ∈ (F p.1)ᶜ := ho hy1
      exact h3 hy2
    | some s =>
      refine ⟨s, fun y hy => ?_⟩
      rw [← hVA s]
      exact ho hy
  · -- σ-locally finite: the pieces with a fixed first index form a locally finite subfamily
    refine ⟨fun n => {p | p.1 = n}, fun n => ?_, fun p => ⟨p.1, rfl⟩⟩
    intro y
    obtain ⟨U, hU, hfin⟩ := hBlf n (y : X)
    refine ⟨Subtype.val ⁻¹' U, ⟨hU.1.preimage continuous_subtypeVal, hU.2⟩, ?_⟩
    have hT : Set.Finite {t : {t : T n // (B n t ∩ F n).Nonempty} | (U ∩ B n t.1).Nonempty} :=
      hfin.preimage Subtype.val_injective.injOn
    have hI := hT.image (fun t => (⟨n, t⟩ : Σ i : ℕ, {t : T i // (B i t ∩ F i).Nonempty}))
    refine (hI.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨⟨i, t⟩, hi⟩ ⟨z, hz1, hz2⟩
    have hin : i = n := hi
    subst hin
    exact ⟨t, ⟨z, hz1, hz2⟩, rfl⟩

end Engelking

end I5_1_28

section I5_1_29

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.29. A closed subspace of a paracompact space is paracompact: if `X` is paracompact
and `M ⊆ X` is closed, then the subspace `M` is paracompact. -/
theorem isParacompact_of_isClosed_subspace {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (M : Set X) (hM : IsClosed M) :
    IsParacompact ↥M := by
  -- A closed set is an `F_σ`-set (take the constant sequence), so 5.1.28 applies.
  exact isParacompact_of_isFsigma_subset hX M (IsClosed.isFsigma hM)

end Engelking

end I5_1_29

section I5_1_3

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.3. A metrizable space is paracompact (in the sense of 5.1.D.paracompact,
Hausdorff clause included). -/
theorem isParacompact_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (h : IsMetrizable X) : IsParacompact X := by
  -- Hausdorffness of a metrizable space comes from the metrizable-space bridge.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 h
  refine ⟨inferInstance, fun S A hA => ?_⟩
  -- The book's argument: Stone's theorem (4.4.1) gives a locally finite open refinement.
  obtain ⟨T, V, hVcov, hVref, hVlf, _⟩ :=
    exists_openRefinement_locallyFinite_sigmaDiscrete h A hA
  exact ⟨T, V, hVcov, hVref, hVlf⟩

end Engelking

end I5_1_3

section I5_1_30

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.30. A sum of a family of spaces is paracompact exactly when every summand is paracompact. -/
theorem isParacompact_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    IsParacompact (Σ s, X s) ↔ ∀ s, IsParacompact (X s) := by
  -- Reduce both sides to Mathlib's `ParacompactSpace` together with the Hausdorff property.
  simp only [isParacompact_iff]
  constructor
  · rintro ⟨h2, hP⟩ s
    -- Each summand is a closed subspace of the sum (the image of a closed embedding), so the
    -- argument of 5.1.29 applies to it; we use the closed-embedding form of that fact directly.
    exact ⟨Topology.IsEmbedding.t2Space (Topology.IsClosedEmbedding.sigmaMk (i := s)).isEmbedding,
      Topology.IsClosedEmbedding.paracompactSpace (Topology.IsClosedEmbedding.sigmaMk (i := s))⟩
  · intro h
    have : ∀ s, T2Space (X s) := fun s => (h s).1
    refine ⟨inferInstance, ⟨fun α U hUo hUc => ?_⟩⟩
    -- For each summand, refine the open cover `{U_a ∩ X_s}` locally finitely.
    have key : ∀ s : S, ∃ (β : Type u) (t : β → Set (X s)), (∀ b, IsOpen (t b)) ∧
        (⋃ b, t b = univ) ∧ LocallyFinite t ∧ ∀ b, ∃ a, t b ⊆ Sigma.mk s ⁻¹' U a := by
      intro s
      refine (h s).2.locallyFinite_refinement α (fun a => Sigma.mk s ⁻¹' U a)
        (fun a => (hUo a).preimage continuous_sigmaMk) ?_
      refine eq_univ_of_forall fun y => ?_
      have hy : (⟨s, y⟩ : Σ s, X s) ∈ ⋃ a, U a := by rw [hUc]; trivial
      obtain ⟨a, ha⟩ := mem_iUnion.1 hy
      exact mem_iUnion.2 ⟨a, ha⟩
    choose β t hto htu htlf hts using key
    -- The glued refinement, indexed by pairs `⟨s, b⟩`.
    refine ⟨Σ s, β s, fun p => Sigma.mk p.1 '' t p.1 p.2, ?_, ?_, ?_, ?_⟩
    · -- Each piece is open: it is the image of an open set under an open embedding.
      intro p
      exact (Topology.IsOpenEmbedding.sigmaMk (i := p.1)).isOpenMap _ (hto p.1 p.2)
    · -- The pieces cover the sum, since the pieces `t s b` cover each summand.
      refine eq_univ_of_forall fun ⟨s, y⟩ => ?_
      have hy : y ∈ ⋃ b, t s b := by rw [htu s]; trivial
      obtain ⟨b, hb⟩ := mem_iUnion.1 hy
      exact mem_iUnion.2 ⟨⟨s, b⟩, ⟨y, hb, rfl⟩⟩
    · -- Local finiteness: near `⟨s, y⟩` only finitely many pieces from summand `s` meet a
      -- neighbourhood `W` of `y`, and pieces from other summands miss the open set `Sigma.mk s '' W`.
      rintro ⟨s, y⟩
      obtain ⟨W, hW, hWfin⟩ := htlf s y
      refine ⟨Sigma.mk s '' W, (Topology.IsOpenEmbedding.sigmaMk (i := s)).image_mem_nhds.2 hW, ?_⟩
      refine ((hWfin.image (fun b : β s => (⟨s, b⟩ : Σ s, β s)))).subset ?_
      rintro ⟨s', b⟩ ⟨z, ⟨y', hy', rfl⟩, ⟨w, hw, hwz⟩⟩
      obtain ⟨rfl, hHEq⟩ := Sigma.mk.inj_iff.mp hwz
      obtain rfl := eq_of_heq hHEq
      exact ⟨b, ⟨w, hy', hw⟩, rfl⟩
    · -- Each piece lies in a member of the original cover, by the choice made for its summand.
      rintro ⟨s, b⟩
      obtain ⟨a, ha⟩ := hts s b
      refine ⟨a, ?_⟩
      rintro _ ⟨y, hy, rfl⟩
      exact ha hy

end Engelking

end I5_1_30

section I5_1_33

open Set Topology
namespace Engelking

universe u

/-- A normal space (in the book's sense) is regular. -/
private lemma isRegularSpace_of_isNormalSpace_private {Z : Type u} [TopologicalSpace Z]
    (h : IsNormalSpace Z) : IsRegularSpace Z := by
  have hT1 : T1Space Z := h.1
  refine ⟨hT1, fun x F hF hx => ?_⟩
  obtain ⟨U, V, hU, hV, hxU, hFV, hUV⟩ :=
    h.2 {x} F isClosed_singleton hF (Set.singleton_inter_eq_empty.2 hx)
  exact ⟨U, V, hU, hV, Set.singleton_subset_iff.1 hxU, hFV, hUV⟩

/-- The core construction: for a closed locally finite (in the sense of the book) family
`G` of closed sets with `G s ⊆ f⁻¹ A_s`, the sets `W G s = f⁻¹ A_s \ f⁻¹ f(⋃_{t<s} G t)` are open
and cover `X`. Iterating (Lemma 5.1.6) gives the families `F n` of the book, and the sets
`V n s` below form the σ-discrete open refinement of the book. -/
private lemma sigma_discrete_refinement_private {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsParacompact X) (f : X → Y) (hf : IsClosedMapping f)
    (hsurj : Function.Surjective f) (S : Type u) (A : S → Set Y) (hA : IsOpenCover A) :
    ∃ (T : Type u) (B : T → Set Y), IsOpenCover B ∧ IsRefinement B A ∧
      IsSigmaLocallyFiniteFamily B := by
  classical
  have hXn : IsNormalSpace X := isNormalSpace_of_isParacompact hX
  have hXreg : IsRegularSpace X := isRegularSpace_of_isNormalSpace_private hXn
  have hfc : Continuous f := hf.1
  have hfcl : ∀ C : Set X, IsClosed C → IsClosed (f '' C) := fun C hC => hf.2 C hC
  have href : ∀ (S' : Type u) (A' : S' → Set X), IsOpenCover A' →
      ∃ (T : Type u) (B : T → Set X), IsCover B ∧ LocallyFiniteFamily B ∧ IsRefinement B A' := by
    intro S' A' hA'
    obtain ⟨T, B, hB, hR, hlf⟩ := hX.2 S' A' hA'
    exact ⟨T, B, hB.1, hlf, hR⟩
  -- a well-ordering `r` of `S`
  obtain ⟨r, hr, htrans⟩ : ∃ r : S → S → Prop, IsWellOrder S r ∧ IsTrans S r :=
    ⟨WellOrderingRel, inferInstance, inferInstance⟩
  have hwf : WellFounded r := IsWellOrder.wf
  have htr : ∀ a b c : S, r a b → r b c → r a c := fun a b c h1 h2 => IsTrans.trans a b c h1 h2
  -- unions of locally finite families of closed sets are closed
  have hUc : ∀ (G : S → Set X) (P : S → Prop), LocallyFiniteFamily G →
      (∀ s, IsClosed (G s)) → IsClosed (⋃ t, ⋃ (_ : P t), G t) := by
    intro G P hG hGc
    have h1 : LocallyFinite (fun t : {t // P t} => G t.1) :=
      (locallyFiniteFamily_iff.1 hG).comp_injective Subtype.val_injective
    have h2 := h1.isClosed_iUnion (fun t => hGc t.1)
    convert h2 using 1
    ext x
    simp
  obtain ⟨W, hW⟩ : ∃ W : (S → Set X) → S → Set X, ∀ G s,
      W G s = f ⁻¹' A s ∩ (f ⁻¹' (f '' ⋃ t, ⋃ (_ : r t s), G t))ᶜ :=
    ⟨fun G s => f ⁻¹' A s ∩ (f ⁻¹' (f '' ⋃ t, ⋃ (_ : r t s), G t))ᶜ, fun _ _ => rfl⟩
  have hWsub : ∀ G s, W G s ⊆ f ⁻¹' A s := by
    intro G s
    rw [hW]
    exact Set.inter_subset_left
  have hWopen : ∀ G : S → Set X, (∀ s, IsClosed (G s)) → LocallyFiniteFamily G →
      ∀ s, IsOpen (W G s) := by
    intro G hGc hG s
    rw [hW]
    refine IsOpen.inter ((hA.2 s).preimage hfc) ?_
    exact ((hfcl _ (hUc G (fun t => r t s) hG hGc)).preimage hfc).isOpen_compl
  have hWcov : ∀ G : S → Set X, (∀ s, G s ⊆ f ⁻¹' A s) → IsCover (W G) := by
    intro G hGA
    rw [isCover_iff_forall_exists]
    intro x
    obtain ⟨s1, hs1⟩ := isCover_iff_forall_exists.1 hA.1 (f x)
    obtain ⟨s0, hs0, hmin⟩ := hwf.has_min {s | f x ∈ A s} ⟨s1, hs1⟩
    refine ⟨s0, ?_⟩
    rw [hW]
    refine ⟨hs0, fun hx => ?_⟩
    have hx' : f x ∈ f '' ⋃ t, ⋃ (_ : r t s0), G t := hx
    obtain ⟨z, hz, hzx⟩ := hx'
    obtain ⟨t, hzt⟩ := mem_iUnion.1 hz
    obtain ⟨htr', hzG⟩ := mem_iUnion.1 hzt
    have hfA : f x ∈ A t := by
      rw [← hzx]
      exact hGA t hzG
    exact hmin t hfA htr'
  have hstep : ∀ G : S → Set X, (∀ s, IsClosed (G s)) → LocallyFiniteFamily G →
      (∀ s, G s ⊆ f ⁻¹' A s) →
      ∃ G' : S → Set X, IsClosedCover G' ∧ LocallyFiniteFamily G' ∧ ∀ s, G' s ⊆ W G s := by
    intro G hGc hG hGA
    obtain ⟨G', hG'c, hG'lf, hG'sub⟩ :=
      exists_closed_locallyFinite_cover_shrinking hXreg href S (W G)
        ⟨hWcov G hGA, hWopen G hGc hG⟩
    exact ⟨G', hG'c, hG'lf, hG'sub⟩
  choose! next hnext using hstep
  have hnext' : ∀ G : S → Set X, (∀ s, IsClosed (G s)) → LocallyFiniteFamily G →
      (∀ s, G s ⊆ f ⁻¹' A s) →
      (∀ s, IsClosed (next G s)) ∧ LocallyFiniteFamily (next G) ∧
        (∀ s, next G s ⊆ f ⁻¹' A s) ∧ IsCover (next G) ∧ ∀ s, next G s ⊆ W G s := by
    intro G hGc hG hGA
    obtain ⟨⟨hcov, hcl⟩, hlf, hsub⟩ := hnext G hGc hG hGA
    exact ⟨hcl, hlf, fun s => (hsub s).trans (hWsub G s), hcov, hsub⟩
  -- the recursive construction of the covers `F n` of the book
  obtain ⟨F, hF0, hFs⟩ : ∃ F : ℕ → S → Set X,
      F 0 = next (fun _ => ∅) ∧ ∀ n, F (n + 1) = next (F n) :=
    ⟨fun n => Nat.rec (motive := fun _ => S → Set X) (next (fun _ => ∅))
      (fun _ G => next G) n, rfl, fun n => rfl⟩
  have hempty_lf : LocallyFiniteFamily (fun _ : S => (∅ : Set X)) := by
    rw [locallyFiniteFamily_iff]
    intro x
    exact ⟨univ, Filter.univ_mem, by simp⟩
  have hFinv : ∀ n, (∀ s, IsClosed (F n s)) ∧ LocallyFiniteFamily (F n) ∧
      (∀ s, F n s ⊆ f ⁻¹' A s) ∧ IsCover (F n) := by
    intro n
    induction n with
    | zero =>
      rw [hF0]
      obtain ⟨h1, h2, h3, h4, _⟩ := hnext' (fun _ => ∅) (fun _ => isClosed_empty) hempty_lf
        (fun _ => Set.empty_subset _)
      exact ⟨h1, h2, h3, h4⟩
    | succ n ih =>
      rw [hFs n]
      obtain ⟨h1, h2, h3, h4, _⟩ := hnext' (F n) ih.1 ih.2.1 ih.2.2.1
      exact ⟨h1, h2, h3, h4⟩
  have hcovF : ∀ n, IsCover (F n) := fun n => (hFinv n).2.2.2
  have hF12 : ∀ n s, F (n + 1) s ⊆ W (F n) s := by
    intro n s
    rw [hFs n]
    exact (hnext' (F n) (hFinv n).1 (hFinv n).2.1 (hFinv n).2.2.1).2.2.2.2 s
  have hImgCl : ∀ (m : ℕ) (P : S → Prop), IsClosed (f '' ⋃ t, ⋃ (_ : P t), F m t) :=
    fun m P => hfcl _ (hUc (F m) P (hFinv m).2.1 (hFinv m).1)
  -- the open sets `V n s` of the book
  obtain ⟨V, hV⟩ : ∃ V : ℕ → S → Set Y, ∀ n s, V n s =
      (f '' (⋃ t, ⋃ (_ : t ≠ s), F n t) ∪ f '' (⋃ t, ⋃ (_ : r t s), F (n + 1) t))ᶜ :=
    ⟨fun n s => (f '' (⋃ t, ⋃ (_ : t ≠ s), F n t) ∪ f '' (⋃ t, ⋃ (_ : r t s), F (n + 1) t))ᶜ,
      fun _ _ => rfl⟩
  have hVopen : ∀ n s, IsOpen (V n s) := by
    intro n s
    rw [hV]
    exact ((hImgCl n (fun t => t ≠ s)).union (hImgCl (n + 1) (fun t => r t s))).isOpen_compl
  have hV1 : ∀ n s y, y ∈ V n s → ∃ x ∈ F n s, f x = y := by
    intro n s y hy
    rw [hV, Set.mem_compl_iff] at hy
    obtain ⟨x, rfl⟩ := hsurj y
    obtain ⟨t, hxt⟩ := isCover_iff_forall_exists.1 (hcovF n) x
    by_cases hts : t = s
    · subst hts
      exact ⟨x, hxt, rfl⟩
    · exact absurd (Set.mem_union_left _
        (mem_image_of_mem f (mem_iUnion.2 ⟨t, mem_iUnion.2 ⟨hts, hxt⟩⟩))) hy
  have hV2 : ∀ n s y, y ∈ V n s → ∀ x, f x = y → ∀ u, r u s → x ∉ F (n + 1) u := by
    intro n s y hy x hx u hu hxu
    rw [hV, Set.mem_compl_iff] at hy
    apply hy
    rw [← hx]
    exact Set.mem_union_right _ (mem_image_of_mem f (mem_iUnion.2 ⟨u, mem_iUnion.2 ⟨hu, hxu⟩⟩))
  -- each `y` has a neighbourhood meeting at most one member of the level-`n` family
  have hdisc : ∀ n (y : Y), ∃ N : Set Y, IsOpen N ∧ y ∈ N ∧
      ∃ t : S, ∀ s', (V n s' ∩ N).Nonempty → s' = t := by
    intro n y
    obtain ⟨x, hxy⟩ := hsurj y
    obtain ⟨t1, ht1⟩ := isCover_iff_forall_exists.1 (hcovF n) x
    have hmem1 : y ∈ f '' F n t1 := by
      rw [← hxy]
      exact mem_image_of_mem f ht1
    obtain ⟨t, ht, hmin⟩ := hwf.has_min {s | y ∈ f '' F n s} ⟨t1, hmem1⟩
    have ht' : y ∈ f '' F n t := ht
    obtain ⟨xt, hxt, hxty⟩ := ht'
    refine ⟨(f '' (⋃ u, ⋃ (_ : r u t), F n u) ∪ f '' (⋃ u, ⋃ (_ : r t u), F (n + 1) u))ᶜ,
      ((hImgCl n (fun u => r u t)).union (hImgCl (n + 1) (fun u => r t u))).isOpen_compl,
      ?_, t, ?_⟩
    · rw [Set.mem_compl_iff]
      intro hmem
      rcases hmem with h1 | h2
      · obtain ⟨z, hz, hzy⟩ := h1
        obtain ⟨u, hu⟩ := mem_iUnion.1 hz
        obtain ⟨hru, hzu⟩ := mem_iUnion.1 hu
        exact hmin u ⟨z, hzu, hzy⟩ hru
      · obtain ⟨z, hz, hzy⟩ := h2
        obtain ⟨u, hu⟩ := mem_iUnion.1 hz
        obtain ⟨htu, hzu⟩ := mem_iUnion.1 hu
        have hW' : z ∈ W (F n) u := hF12 n u hzu
        rw [hW] at hW'
        have hfz : f z ∈ f '' ⋃ v, ⋃ (_ : r v u), F n v :=
          ⟨xt, mem_iUnion.2 ⟨t, mem_iUnion.2 ⟨htu, hxt⟩⟩, hxty.trans hzy.symm⟩
        exact hW'.2 hfz
    · rintro s' ⟨y', hy'V, hy'N⟩
      rw [Set.mem_compl_iff] at hy'N
      rcases trichotomous_of r s' t with h | h | h
      · exfalso
        obtain ⟨x', hx', hfx'⟩ := hV1 n s' y' hy'V
        apply hy'N
        exact Set.mem_union_left _ ⟨x', mem_iUnion.2 ⟨s', mem_iUnion.2 ⟨h, hx'⟩⟩, hfx'⟩
      · exact h
      · exfalso
        obtain ⟨x'', hx''⟩ := hsurj y'
        obtain ⟨u, hu⟩ := isCover_iff_forall_exists.1 (hcovF (n + 1)) x''
        have hnot : ¬ r u s' := fun hus => hV2 n s' y' hy'V x'' hx'' u hus hu
        apply hy'N
        refine Set.mem_union_right _ ?_
        have htu : r t u := by
          rcases trichotomous_of r u s' with h1 | h1 | h1
          · exact absurd h1 hnot
          · subst h1
            exact h
          · exact htr t s' u h h1
        exact ⟨x'', mem_iUnion.2 ⟨u, mem_iUnion.2 ⟨htu, hu⟩⟩, hx''⟩
  -- the sets `V n s` cover `Y`
  have hYcov : ∀ y : Y, ∃ n s, y ∈ V n s := by
    intro y
    obtain ⟨x0, hx0⟩ := hsurj y
    obtain ⟨t1, ht1⟩ := isCover_iff_forall_exists.1 (hcovF 0) x0
    have hmem0 : ∃ m, y ∈ f '' F m t1 := ⟨0, by rw [← hx0]; exact mem_image_of_mem f ht1⟩
    obtain ⟨s0, hs0, hmin⟩ := hwf.has_min {s | ∃ m, y ∈ f '' F m s} ⟨t1, hmem0⟩
    have hs0' : ∃ m, y ∈ f '' F m s0 := hs0
    obtain ⟨n0, hn0⟩ := hs0'
    obtain ⟨x1, hx1, hfx1⟩ := hn0
    have hminr : ∀ t, r t s0 → ∀ m, y ∉ f '' F m t := by
      intro t htr' m hm
      have hex : ∃ m', y ∈ f '' F m' t := ⟨m, hm⟩
      exact hmin t hex htr'
    refine ⟨n0 + 1, s0, ?_⟩
    rw [hV, Set.mem_compl_iff]
    rintro (⟨z, hz, hzy⟩ | ⟨z, hz, hzy⟩)
    · obtain ⟨t, ht⟩ := mem_iUnion.1 hz
      obtain ⟨hts, hzt⟩ := mem_iUnion.1 ht
      rcases trichotomous_of r t s0 with h | h | h
      · exact hminr t h (n0 + 1) ⟨z, hzt, hzy⟩
      · exact hts h
      · have hW' : z ∈ W (F n0) t := hF12 n0 t hzt
        rw [hW] at hW'
        have hfz : f z ∈ f '' ⋃ u, ⋃ (_ : r u t), F n0 u :=
          ⟨x1, mem_iUnion.2 ⟨s0, mem_iUnion.2 ⟨h, hx1⟩⟩, hfx1.trans hzy.symm⟩
        exact hW'.2 hfz
    · obtain ⟨t, ht⟩ := mem_iUnion.1 hz
      obtain ⟨htr', hzt⟩ := mem_iUnion.1 ht
      exact hminr t htr' _ ⟨z, hzt, hzy⟩
  -- the σ-discrete open refinement
  refine ⟨ℕ × S, fun p => V p.1 p.2, ⟨?_, fun p => hVopen p.1 p.2⟩, ?_, ?_⟩
  · exact isCover_iff_forall_exists.2 fun y => by
      obtain ⟨n, s, hy⟩ := hYcov y
      exact ⟨(n, s), hy⟩
  · unfold IsRefinement
    intro p
    refine ⟨p.2, fun y hy => ?_⟩
    obtain ⟨x, hx, hxy⟩ := hV1 p.1 p.2 y hy
    rw [← hxy]
    exact (hFinv p.1).2.2.1 p.2 hx
  · refine ⟨fun n => {p : ℕ × S | p.1 = n}, fun n => ?_, fun p => ⟨p.1, rfl⟩⟩
    rw [locallyFiniteFamily_iff]
    intro y
    obtain ⟨N, hNo, hyN, t, hN⟩ := hdisc n y
    refine ⟨N, hNo.mem_nhds hyN, ?_⟩
    refine (Set.finite_singleton (⟨(n, t), rfl⟩ :
      ({p : ℕ × S | p.1 = n} : Set (ℕ × S)))).subset ?_
    intro i hi
    obtain ⟨⟨m, s⟩, hm⟩ := i
    have hms : m = n := hm
    have hi' : (V m s ∩ N).Nonempty := hi
    rw [hms] at hi'
    have hst : s = t := hN s hi'
    rw [Set.mem_singleton_iff]
    exact Subtype.ext (Prod.ext hms hst)

/-- Engelking 5.1.33. Paracompactness is preserved by closed mappings: if `X` is paracompact and
`f : X → Y` is a closed mapping of `X` onto `Y`, then `Y` is paracompact. Mappings include
continuity, as in the book, so `IsClosedMapping f` contributes the continuity of `f`. -/
theorem isParacompact_of_isClosedMapping_surjective
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsParacompact X) (f : X → Y) (hf : IsClosedMapping f)
    (hsurj : Function.Surjective f) :
    IsParacompact Y := by
  have hXn : IsNormalSpace X := isNormalSpace_of_isParacompact hX
  have hfc : Continuous f := hf.1
  have hfcl : ∀ C : Set X, IsClosed C → IsClosed (f '' C) := fun C hC => hf.2 C hC
  have : T2Space X := hX.1
  -- `Y` is normal (and hence `T₁`), by the separation of closed images
  have hYn : IsNormalSpace Y := by
    refine ⟨?_, fun A B hA hB hAB => ?_⟩
    · refine ⟨fun y => ?_⟩
      obtain ⟨x, rfl⟩ := hsurj y
      rw [← Set.image_singleton]
      exact hfcl _ isClosed_singleton
    · have hA' : IsClosed (f ⁻¹' A) := hA.preimage hfc
      have hB' : IsClosed (f ⁻¹' B) := hB.preimage hfc
      have hd : f ⁻¹' A ∩ f ⁻¹' B = ∅ := by
        rw [← Set.preimage_inter, hAB, Set.preimage_empty]
      obtain ⟨U', V', hU', hV', hAU', hBV', hUV'⟩ := hXn.2 _ _ hA' hB' hd
      refine ⟨(f '' U'ᶜ)ᶜ, (f '' V'ᶜ)ᶜ, (hfcl _ hU'.isClosed_compl).isOpen_compl,
        (hfcl _ hV'.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
      · intro y hy
        rw [Set.mem_compl_iff]
        rintro ⟨z, hz, hzy⟩
        have hzA : z ∈ f ⁻¹' A := by
          show f z ∈ A
          rw [hzy]
          exact hy
        exact hz (hAU' hzA)
      · intro y hy
        rw [Set.mem_compl_iff]
        rintro ⟨z, hz, hzy⟩
        have hzB : z ∈ f ⁻¹' B := by
          show f z ∈ B
          rw [hzy]
          exact hy
        exact hz (hBV' hzB)
      · ext y
        constructor
        · rintro ⟨h1, h2⟩
          rw [Set.mem_compl_iff] at h1 h2
          obtain ⟨x, rfl⟩ := hsurj y
          have hxU : x ∈ U' := by
            by_contra hc
            exact h1 ⟨x, hc, rfl⟩
          have hxV : x ∈ V' := by
            by_contra hc
            exact h2 ⟨x, hc, rfl⟩
          have hmem : x ∈ U' ∩ V' := ⟨hxU, hxV⟩
          rw [hUV'] at hmem
          simp at hmem
        · intro h
          simp at h
  have hYreg : IsRegularSpace Y := isRegularSpace_of_isNormalSpace_private hYn
  have htfae := tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite
    hYreg
  exact (htfae.out 2 1).1 (fun S A hA => sigma_discrete_refinement_private hX f hf hsurj S A hA)

end Engelking

end I5_1_33

section I5_1_37

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.37. The property of being paracompact is a perfect property: it is both an
invariant and an inverse invariant of perfect mappings, so the class of paracompact spaces is a
perfect class. -/
theorem isPerfectProperty_isParacompact :
    IsPerfectProperty (IsParacompact : SpaceProperty.{u}) := by
  -- Invariance: the perfect map is in particular a closed map, so 5.1.33 applies.
  -- Inverse invariance: exactly 5.1.35.
  refine ⟨fun X Y _ _ f hM _ hs hX => ?_, isInverseInvariantOf_isParacompact_perfectMappingClass⟩
  have hP : IsPerfectMapping f := hM
  exact isParacompact_of_isClosedMapping_surjective hX f hP.2.1 hs

end Engelking

end I5_1_37

section I5_1_8

open Set Topology
namespace Engelking

universe u v

/-- The values of the functions of a partition of unity are bounded above by `1`, so the pointwise
supremum over the index set is a real number. -/
private lemma bdd_range_of_le_one {X : Type*} {S : Type*} (a : S → X → ℝ)
    (ha1 : ∀ s x, a s x ≤ 1) (x : X) : BddAbove (Set.range fun s => a s x) :=
  ⟨1, by rintro _ ⟨s, rfl⟩; exact ha1 s x⟩

/-- In a partition of unity every point has some index with positive value. -/
private lemma exists_pos_of_hasSum {X : Type*} {S : Type*} (a : S → X → ℝ)
    (ha0 : ∀ s x, 0 ≤ a s x) (hasum : ∀ x, HasSum (fun s => a s x) 1) (x : X) :
    ∃ s, 0 < a s x := by
  by_contra h
  have h' : ∀ s, a s x = 0 := fun s =>
    le_antisymm (not_lt.1 (fun hs => h ⟨s, hs⟩)) (ha0 s x)
  have h1 : HasSum (fun s => a s x) 0 := by simp [h']
  have := (hasum x).unique h1
  norm_num at this

/-- Local finiteness of the tail: near `x0`, all but finitely many terms of the partition of unity
are smaller than a given positive continuous function `g`. -/
private lemma exists_finite_tail {X : Type*} {S : Type*} [DecidableEq S] [TopologicalSpace X]
    (a : S → X → ℝ)
    (hac : ∀ s, Continuous (a s)) (ha0 : ∀ s x, 0 ≤ a s x)
    (hasum : ∀ x, HasSum (fun s => a s x) 1) (g : X → ℝ) (hg : Continuous g)
    (x0 : X) (hgx : 0 < g x0) :
    ∃ T : Finset S, ∃ U : Set X, IsOpen U ∧ x0 ∈ U ∧
      ∀ x ∈ U, ∀ s, s ∉ T → a s x < g x := by
  obtain ⟨T, hT⟩ := (Filter.Tendsto.eventually (hasum x0)
    (lt_mem_nhds (show 1 - g x0 < 1 by linarith))).exists
  refine ⟨T, {x | 1 - ∑ t ∈ T, a t x < g x}, ?_, ?_, ?_⟩
  · exact isOpen_lt (continuous_const.sub (continuous_finsetSum _ fun t _ => hac t)) hg
  · show 1 - ∑ t ∈ T, a t x0 < g x0
    linarith
  · intro x hx s hsT
    have hle : ∑ i ∈ insert s T, a i x ≤ 1 :=
      sum_le_hasSum _ (fun i _ => ha0 i x) (hasum x)
    rw [Finset.sum_insert hsT] at hle
    have hx' : 1 - ∑ t ∈ T, a t x < g x := hx
    linarith

/-- On a neighbourhood where all terms outside a finite set `T` are dominated by `a s0`, the
supremum of the whole family coincides with the maximum over the finite set `insert s0 T`. -/
private lemma iSup_eq_finset_sup' {X : Type*} {S : Type*} [DecidableEq S] (a : S → X → ℝ)
    (ha0 : ∀ s x, 0 ≤ a s x) (ha1 : ∀ s x, a s x ≤ 1) (s0 : S) (T : Finset S) (x : X)
    (hT : ∀ s, s ∉ T → a s x < a s0 x) :
    (⨆ s, a s x) = (insert s0 T).sup' (Finset.insert_nonempty s0 T) (fun s => a s x) := by
  apply le_antisymm
  · refine Real.iSup_le (fun s => ?_) (le_trans (ha0 s0 x)
      (Finset.le_sup' (fun s => a s x) (Finset.mem_insert_self s0 T)))
    by_cases hsT : s ∈ insert s0 T
    · exact Finset.le_sup' (fun s => a s x) hsT
    · have hsT' : s ∉ T := fun h => hsT (Finset.mem_insert_of_mem h)
      exact (hT s hsT').le.trans (Finset.le_sup' (fun s => a s x) (Finset.mem_insert_self s0 T))
  · apply Finset.sup'_le
    intro s _
    exact le_ciSup (bdd_range_of_le_one a ha1 x) s

/-- The pointwise supremum of a locally finite partition of unity is continuous. -/
private lemma continuous_iSup_of_hasSum {X : Type*} {S : Type*} [DecidableEq S] [TopologicalSpace X]
    (a : S → X → ℝ) (hac : ∀ s, Continuous (a s)) (ha0 : ∀ s x, 0 ≤ a s x)
    (ha1 : ∀ s x, a s x ≤ 1) (hasum : ∀ x, HasSum (fun s => a s x) 1) :
    Continuous fun x => ⨆ s, a s x := by
  refine continuous_iff_continuousAt.2 fun x0 => ?_
  obtain ⟨s0, hs0⟩ := exists_pos_of_hasSum a ha0 hasum x0
  obtain ⟨T, U, hUo, hx0U, hU⟩ :=
    exists_finite_tail a hac ha0 hasum (a s0) (hac s0) x0 hs0
  have hG : Continuous fun x => (insert s0 T).sup' (Finset.insert_nonempty s0 T) (fun s => a s x) :=
    Continuous.finset_sup'_apply _ fun s _ => hac s
  have hEq : Set.EqOn (fun x => ⨆ s, a s x)
      (fun x => (insert s0 T).sup' (Finset.insert_nonempty s0 T) (fun s => a s x)) U :=
    fun x hx => iSup_eq_finset_sup' a ha0 ha1 s0 T x (hU x hx)
  exact (ContinuousOn.congr hG.continuousOn hEq).continuousAt (hUo.mem_nhds hx0U)

/-- Engelking 5.1.8. If an open cover `𝒰` of a space `X` has a partition of unity subordinated to it, then
`𝒰` has an open locally finite refinement. The index type of the partition of unity is arbitrary (in
universe `v`), and the refinement is indexed by a type in the same universe. -/
theorem exists_isOpenCover_locallyFinite_refinement_of_subordinated_partitionOfUnity
    {X : Type u} [TopologicalSpace X] (𝒰 : Set (Set X)) (h𝒰 : IsOpenCoverSet 𝒰)
    {S : Type v} (f : S → X → unitInterval) (hf : IsSubordinatedPartitionOfUnity f 𝒰) :
    ∃ (T : Type v) (B : T → Set X), IsOpenCover B ∧
      IsRefinement B (fun A : 𝒰 => (A : Set X)) ∧ LocallyFiniteFamily B := by
  classical
  -- The open cover hypothesis is not needed: the cover property follows from the partition of unity.
  have _hcover : IsOpenCoverSet 𝒰 := h𝒰
  obtain ⟨⟨hc, hsum⟩, href⟩ := hf
  -- Work with the real-valued functions `f s x`.
  let a : S → X → ℝ := fun s x => (f s x : ℝ)
  have hac : ∀ s, Continuous (a s) := fun s => (hc s).subtypeVal
  have ha0 : ∀ s x, 0 ≤ a s x := fun s x => (f s x).2.1
  have ha1 : ∀ s x, a s x ≤ 1 := fun s x => (f s x).2.2
  have hasum : ∀ x, HasSum (fun s => a s x) 1 := hsum
  -- The supremum `F x = ⨆ s, a s x` is continuous and positive.
  have hF : Continuous fun x => ⨆ s, a s x := continuous_iSup_of_hasSum a hac ha0 ha1 hasum
  have hFpos : ∀ x, 0 < ⨆ s, a s x := by
    intro x
    obtain ⟨s, hs⟩ := exists_pos_of_hasSum a ha0 hasum x
    exact lt_of_lt_of_le hs (le_ciSup (bdd_range_of_le_one a ha1 x) s)
  -- The open sets `V s = {x | F x / 2 < f s x}` form the refinement.
  refine ⟨S, fun s => {x : X | (⨆ t, a t x) / 2 < a s x}, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- Cover.
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨s0, _⟩ := exists_pos_of_hasSum a ha0 hasum x
    have : Nonempty S := ⟨s0⟩
    obtain ⟨s, hs⟩ := exists_lt_of_lt_ciSup (half_lt_self (hFpos x))
    exact ⟨s, hs⟩
  · -- Openness.
    intro s
    exact isOpen_lt (hF.div_const 2) (hac s)
  · -- Refinement of `𝒰`.
    intro s
    obtain ⟨A, hA⟩ := href s
    exact ⟨A, fun x hx => hA (lt_of_le_of_lt (le_of_lt (half_pos (hFpos x))) hx)⟩
  · -- Local finiteness.
    intro x0
    obtain ⟨T, U, hUo, hx0U, hU⟩ := exists_finite_tail a hac ha0 hasum
      (fun x => (⨆ t, a t x) / 2) (hF.div_const 2) x0 (half_pos (hFpos x0))
    refine ⟨U, ⟨hUo, hx0U⟩, T.finite_toSet.subset ?_⟩
    rintro s ⟨y, hyU, hyV⟩
    rw [Finset.mem_coe]
    by_contra hsT
    have h3 : a s y < (⨆ t, a t y) / 2 := hU y hyU s hsT
    have h4 : (⨆ t, a t y) / 2 < a s y := hyV
    linarith

end Engelking

end I5_1_8

section I5_1_9

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.9 (i) ⇒ (ii). In a `T₁`-space, if `X` is paracompact then every open cover of `X`
has a locally finite partition of unity subordinated to it. The partition is indexed by a type in `Type u`
(decision D6). -/
theorem exists_locallyFinitePartitionOfUnity_of_paracompact {X : Type u} [TopologicalSpace X]
    [T1Space X] (hX : IsParacompact X) :
    ∀ 𝒜 : Set (Set X), IsOpenCoverSet 𝒜 →
      ∃ (S : Type u) (f : S → X → unitInterval),
        IsLocallyFinitePartitionOfUnity f ∧ IsSubordinatedPartitionOfUnity f 𝒜 := by
  intro 𝒜 h𝒜
  have hPS : ParacompactSpace X := (isParacompact_iff.1 hX).2
  have hT2 : T2Space X := (isParacompact_iff.1 hX).1
  have hN : NormalSpace X := inferInstance
  have hreg : IsRegularSpace X := isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩
  obtain ⟨-, hpc⟩ := hX
  -- The cover `𝒜`, viewed as an indexed family.
  have hA : IsOpenCover (fun A : 𝒜 => (A : Set X)) := by
    have hcov : ⋃₀ 𝒜 = univ := h𝒜.1
    unfold IsOpenCover
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun A => h𝒜.2 A.1 A.2⟩
    have hx : x ∈ ⋃₀ 𝒜 := by
      rw [hcov]
      exact mem_univ x
    obtain ⟨A, hA𝒜, hxA⟩ := hx
    exact ⟨⟨A, hA𝒜⟩, hxA⟩
  -- Step 1: a locally finite open refinement `{U_t}_{t ∈ T}` of `𝒜`.
  obtain ⟨T, U, hUo, hUref, hUlf⟩ := hpc _ _ hA
  -- Step 2: a closed shrinking `{F_t}` of `{U_t}` (Lemma 5.1.6).
  have href : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T' : Type u) (B : T' → Set X), IsCover B ∧ LocallyFiniteFamily B ∧ IsRefinement B A := by
    intro S A hA'
    obtain ⟨T', B, hB, hR, hL⟩ := hpc S A hA'
    exact ⟨T', B, hB.1, hL, hR⟩
  obtain ⟨F, hFc, hFlf, hFU⟩ := exists_closed_locallyFinite_cover_shrinking hreg href T U hUo
  -- Step 3: Urysohn functions `g_t` with `g_t = 0` off `U_t` and `g_t = 1` on `F_t`.
  have hurys : ∀ t : T, ∃ g : X → ℝ, Continuous g ∧ (∀ x, g x ∈ Icc (0 : ℝ) 1) ∧
      (∀ x, x ∉ U t → g x = 0) ∧ (∀ x, x ∈ F t → g x = 1) := by
    intro t
    have hd : Disjoint (U t)ᶜ (F t) :=
      Set.disjoint_left.2 fun x hx hF => hx (hFU t hF)
    obtain ⟨f, h0, h1, hI⟩ :=
      exists_continuous_zero_one_of_isClosed (hUo.2 t).isClosed_compl (hFc.2 t) hd
    exact ⟨f, f.continuous, fun x => hI x, fun x hx => h0 hx, fun x hx => h1 hx⟩
  choose g hgc hgI hg0 hg1 using hurys
  have hgnn : ∀ t x, 0 ≤ g t x := fun t x => (hgI t x).1
  have hgsupp : ∀ t x, g t x ≠ 0 → x ∈ U t := fun t x hx => by
    by_contra h
    exact hx (hg0 t x h)
  have hlfU : LocallyFinite U := locallyFiniteFamily_iff.1 hUlf
  have hlfS : LocallyFinite (fun t => Function.support (g t)) :=
    hlfU.subset fun t x hx => hgsupp t x hx
  -- Step 4: the locally finite sum `G = ∑ g_t` is continuous, and positive.
  have hGc' : Continuous fun x => ∑ᶠ t, g t x := continuous_finsum (fun t => hgc t) hlfS
  obtain ⟨G, hGdef⟩ : ∃ G : X → ℝ, ∀ x, G x = ∑ᶠ t, g t x := ⟨_, fun _ => rfl⟩
  have hGc : Continuous G := by
    have hG : G = fun x => ∑ᶠ t, g t x := funext hGdef
    rw [hG]
    exact hGc'
  have hsingle : ∀ t x, g t x ≤ G x := by
    intro t x
    rw [hGdef]
    have hfin : (Function.support fun s => g s x).Finite :=
      (hlfS.point_finite x).subset fun s hs => hs
    exact single_le_finsum t hfin (fun s => hgnn s x)
  have hGpos : ∀ x, 0 < G x := by
    intro x
    obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hFc.1 x
    have hpos : 0 < g t x := by
      rw [hg1 t x ht]
      exact one_pos
    exact lt_of_lt_of_le hpos (hsingle t x)
  -- Step 5: the normalised functions `f_t = g_t / G`.
  have hsumG : ∀ x, HasSum (fun t => g t x) (G x) := by
    intro x
    have hfin : (Function.support fun s => g s x).Finite :=
      (hlfS.point_finite x).subset fun s hs => hs
    have hsupp : Function.support (fun s => g s x) ⊆ ↑hfin.toFinset :=
      fun s hs => hfin.mem_toFinset.2 hs
    have hzero : ∀ b ∉ hfin.toFinset, g b x = 0 := fun b hb => by
      by_contra h
      exact hb (hfin.mem_toFinset.2 h)
    rw [hGdef, finsum_eq_sum_of_support_subset (fun s => g s x) hsupp]
    exact hasSum_sum_of_ne_finset_zero hzero
  have hfval : ∀ t x, 0 ≤ g t x / G x ∧ g t x / G x ≤ 1 := fun t x =>
    ⟨div_nonneg (hgnn t x) (hGpos x).le, (div_le_one (hGpos x)).2 (hsingle t x)⟩
  obtain ⟨f, hf⟩ : ∃ f : T → X → unitInterval, ∀ t x, (f t x : ℝ) = g t x / G x :=
    ⟨fun t x => ⟨g t x / G x, hfval t x⟩, fun _ _ => rfl⟩
  have hcont : ∀ t, Continuous (f t) := by
    intro t
    have heq : f t = fun x => ⟨g t x / G x, hfval t x⟩ :=
      funext fun x => Subtype.ext (hf t x)
    rw [heq]
    exact Continuous.subtype_mk ((hgc t).div hGc fun x => (hGpos x).ne') _
  have hsumf : ∀ x, HasSum (fun t => (f t x : ℝ)) 1 := by
    intro x
    have heq : (fun t => (f t x : ℝ)) = fun t => g t x / G x := funext fun t => hf t x
    rw [heq]
    have h := (hsumG x).div_const (G x)
    rwa [div_self (hGpos x).ne'] at h
  -- Step 6: local finiteness and subordination.
  have hsubU : ∀ t, {x : X | 0 < (f t x : ℝ)} ⊆ U t := by
    intro t x hx
    by_contra hxU
    have h0 : g t x = 0 := hg0 t x hxU
    have hx' : 0 < g t x / G x := by
      rw [← hf t x]
      exact hx
    rw [h0, zero_div] at hx'
    exact lt_irrefl _ hx'
  have hlfF : LocallyFiniteFamily (fun t => {x : X | 0 < (f t x : ℝ)}) :=
    locallyFiniteFamily_iff.2 (hlfU.subset hsubU)
  have hrefF : IsRefinement (fun t => {x : X | 0 < (f t x : ℝ)}) (fun A : 𝒜 => (A : Set X)) := by
    intro t
    obtain ⟨A, hA'⟩ := hUref t
    exact ⟨A, (hsubU t).trans hA'⟩
  exact ⟨T, f, ⟨⟨hcont, hsumf⟩, hlfF⟩, ⟨⟨hcont, hsumf⟩, hrefF⟩⟩

/-- Engelking 5.1.9 (ii) ⇒ (iii). In a `T₁`-space, if every open cover has a locally finite partition of
unity subordinated to it, then every open cover has a partition of unity subordinated to it. A locally
finite partition of unity is in particular a partition of unity. -/
theorem exists_partitionOfUnity_of_locallyFinitePartitionOfUnity {X : Type u} [TopologicalSpace X]
    [T1Space X]
    (h : ∀ 𝒜 : Set (Set X), IsOpenCoverSet 𝒜 →
      ∃ (S : Type u) (f : S → X → unitInterval),
        IsLocallyFinitePartitionOfUnity f ∧ IsSubordinatedPartitionOfUnity f 𝒜) :
    ∀ 𝒜 : Set (Set X), IsOpenCoverSet 𝒜 →
      ∃ (S : Type u) (f : S → X → unitInterval), IsSubordinatedPartitionOfUnity f 𝒜 := by
  intro 𝒜 h𝒜
  obtain ⟨S, f, _, hsub⟩ := h 𝒜 h𝒜
  exact ⟨S, f, hsub⟩

/-- Engelking 5.1.9 (iii) ⇒ (i). In a `T₁`-space, if every open cover has a partition of unity subordinated
to it, then the space is paracompact. The book reduces this to showing that the space is Hausdorff (via
Lemma 5.1.8). -/
theorem isParacompact_of_partitionOfUnity {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : ∀ 𝒜 : Set (Set X), IsOpenCoverSet 𝒜 →
      ∃ (S : Type u) (f : S → X → unitInterval), IsSubordinatedPartitionOfUnity f 𝒜) :
    IsParacompact X := by
  have hT2 : T2Space X := by
    refine ⟨fun x1 x2 hne => ?_⟩
    -- The open cover `{X \ {x₁}, X \ {x₂}}`.
    have hopen : IsOpenCoverSet ({({x1}ᶜ : Set X), ({x2}ᶜ : Set X)} : Set (Set X)) := by
      refine ⟨?_, ?_⟩
      · unfold IsCoverSet
        refine eq_univ_of_forall fun x => ?_
        by_cases hx : x = x1
        · exact Set.mem_sUnion.2 ⟨{x2}ᶜ, Set.mem_insert_of_mem _ (Set.mem_singleton _),
            fun h2 => hne (hx.symm.trans (Set.mem_singleton_iff.1 h2))⟩
        · exact Set.mem_sUnion.2 ⟨{x1}ᶜ, Set.mem_insert _ _,
            fun h1 => hx (Set.mem_singleton_iff.1 h1)⟩
      · intro A hA
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hA
        rcases hA with rfl | rfl
        · exact isOpen_compl_singleton
        · exact isOpen_compl_singleton
    obtain ⟨S, f, ⟨hc, hsum⟩, href⟩ := h _ hopen
    -- Some `f_{s₀}` is positive at `x₁`.
    obtain ⟨s0, hs0⟩ : ∃ s0, 0 < (f s0 x1 : ℝ) := by
      by_contra hcon
      push Not at hcon
      have h0 : ∀ s, (f s x1 : ℝ) = 0 := fun s => le_antisymm (hcon s) (f s x1).2.1
      have h1 : HasSum (fun s => (f s x1 : ℝ)) 0 := by simp [h0]
      have h2 := (hsum x1).unique h1
      norm_num at h2
    -- Since `{f_{s₀} > 0}` lies in a member of the cover, `f_{s₀}(x₂) ≤ 0`.
    obtain ⟨A, hA⟩ := href s0
    have hAmem : (A : Set X) = {x1}ᶜ ∨ (A : Set X) = {x2}ᶜ := by
      rcases Set.mem_insert_iff.1 A.2 with h1 | h2
      · exact Or.inl h1
      · exact Or.inr (Set.mem_singleton_iff.1 h2)
    have hA2 : (A : Set X) = {x2}ᶜ := by
      rcases hAmem with h1 | h2
      · exfalso
        have hm : x1 ∈ (A : Set X) := hA (show x1 ∈ {x : X | (0 : ℝ) < (f s0 x : ℝ)} from hs0)
        rw [h1] at hm
        exact hm (Set.mem_singleton x1)
      · exact h2
    have hx2 : (f s0 x2 : ℝ) ≤ 0 := by
      by_contra hcon
      push Not at hcon
      have hm : x2 ∈ (A : Set X) :=
        hA (show x2 ∈ {x : X | (0 : ℝ) < (f s0 x : ℝ)} from hcon)
      rw [hA2] at hm
      exact hm (Set.mem_singleton x2)
    have hg : Continuous (fun x => (f s0 x : ℝ)) := continuous_subtypeVal.comp (hc s0)
    refine ⟨{x : X | (f s0 x1 : ℝ) / 2 < (f s0 x : ℝ)}, {x : X | (f s0 x : ℝ) < (f s0 x1 : ℝ) / 2},
      isOpen_lt continuous_const hg, isOpen_lt hg continuous_const, ?_, ?_, ?_⟩
    · show (f s0 x1 : ℝ) / 2 < (f s0 x1 : ℝ)
      exact half_lt_self hs0
    · show (f s0 x2 : ℝ) < (f s0 x1 : ℝ) / 2
      exact lt_of_le_of_lt hx2 (half_pos hs0)
    · refine Set.disjoint_left.2 fun x h1 h2 => ?_
      exact lt_asymm (show (f s0 x1 : ℝ) / 2 < (f s0 x : ℝ) from h1)
        (show (f s0 x : ℝ) < (f s0 x1 : ℝ) / 2 from h2)
  -- Hausdorff together with the partition of unity gives paracompactness (Lemma 5.1.8).
  unfold IsParacompact
  refine ⟨hT2, fun S' A hA => ?_⟩
  have hcov : IsOpenCoverSet (Set.range A) := by
    refine ⟨?_, ?_⟩
    · unfold IsCoverSet
      rw [Set.sUnion_range]
      exact hA.1
    · rintro _ ⟨s, rfl⟩
      exact hA.2 s
  obtain ⟨T, f, hsub⟩ := h _ hcov
  obtain ⟨T', B, hBo, hBref, hBlf⟩ :=
    exists_isOpenCover_locallyFinite_refinement_of_subordinated_partitionOfUnity
      (Set.range A) hcov f hsub
  refine ⟨T', B, hBo, ?_, hBlf⟩
  intro t
  obtain ⟨⟨C, hC⟩, hBt⟩ := hBref t
  obtain ⟨s, hs⟩ := hC
  subst hs
  exact ⟨s, hBt⟩

end Engelking

end I5_1_9

section I5_1_D_normal_cover_characterizations

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a set-family cover `𝒱` gives an indexed cover by its members. -/
private theorem isCover_subtype_of_isCoverSet {X : Type u} [TopologicalSpace X] {𝒱 : Set (Set X)}
    (h : IsCoverSet 𝒱) : IsCover (fun V : 𝒱 => (V : Set X)) := by
  show ⋃ V : 𝒱, (V : Set X) = univ
  rw [← sUnion_eq_iUnion]
  exact h

/-- Auxiliary: an open unindexed cover gives an open indexed cover by its members. -/
private theorem isOpenCover_subtype_of_isOpenCoverSet {X : Type u} [TopologicalSpace X]
    {𝒱 : Set (Set X)} (h : IsOpenCoverSet 𝒱) : IsOpenCover (fun V : 𝒱 => (V : Set X)) :=
  ⟨isCover_subtype_of_isCoverSet h.1, fun V => h.2 V.1 V.2⟩

/-- Auxiliary: unindexed barycentric refinement `𝒲 ≺ 𝒱`: the star of each point in `𝒲` lies in a
member of `𝒱`. -/
private def IsBarySet {X : Type u} [TopologicalSpace X] (𝒲 𝒱 : Set (Set X)) : Prop :=
  ∀ x : X, ∃ V ∈ 𝒱, starOfPoint (fun W : 𝒲 => (W : Set X)) x ⊆ V

/-- Auxiliary: two barycentric refinements compose to a star refinement (Lemma 5.1.15, unindexed). -/
private theorem isStarRefinementSet_of_isBarySet {X : Type u} [TopologicalSpace X] [Nonempty X]
    {𝒜 ℬ 𝒞 : Set (Set X)} (hA : IsCoverSet 𝒜) (hB : IsCoverSet ℬ) (hC : IsCoverSet 𝒞)
    (hAB : IsBarySet 𝒜 ℬ) (hBC : IsBarySet ℬ 𝒞) : IsStarRefinementSet 𝒜 𝒞 := by
  unfold IsBarySet at hAB hBC
  have hAB' : IsBarycentricRefinement (fun W : 𝒜 => (W : Set X)) (fun V : ℬ => (V : Set X)) := by
    unfold IsBarycentricRefinement
    intro x
    obtain ⟨V, hV, h⟩ := hAB x
    exact ⟨⟨V, hV⟩, h⟩
  have hBC' : IsBarycentricRefinement (fun V : ℬ => (V : Set X)) (fun W : 𝒞 => (W : Set X)) := by
    unfold IsBarycentricRefinement
    intro x
    obtain ⟨V, hV, h⟩ := hBC x
    exact ⟨⟨V, hV⟩, h⟩
  exact isStarRefinement_of_barycentric_barycentric (isCover_subtype_of_isCoverSet hA)
    (isCover_subtype_of_isCoverSet hB) (isCover_subtype_of_isCoverSet hC) hAB' hBC'

/-- Auxiliary: if every open cover (satisfying `Q`) has an open barycentric refinement (satisfying `Q`),
then every open cover satisfying `Q` is a normal cover. The sequence is built by applying the
refinement twice at each step; Lemma 5.1.15 makes consecutive terms star refinements. -/
private theorem isNormalCover_of_isBarySet {X : Type u} [TopologicalSpace X] (Q : Set (Set X) → Prop)
    (hQ : ∀ 𝒱 : Set (Set X), Q 𝒱 → IsOpenCoverSet 𝒱 →
      ∃ 𝒲 : Set (Set X), Q 𝒲 ∧ IsOpenCoverSet 𝒲 ∧ IsBarySet 𝒲 𝒱)
    (𝒰 : Set (Set X)) (hQ𝒰 : Q 𝒰) (hU : IsOpenCoverSet 𝒰) : IsNormalCover 𝒰 := by
  rcases isEmpty_or_nonempty X with hE | hN
  · refine ⟨fun _ => 𝒰, rfl, fun _ => ⟨hU, ?_⟩⟩
    unfold IsStarRefinementSet IsStarRefinement
    intro t
    exact ⟨t, fun y _ => isEmptyElim y⟩
  · have key : ∀ 𝒱 : Set (Set X), ∃ 𝒲 : Set (Set X),
        Q 𝒱 → IsOpenCoverSet 𝒱 → Q 𝒲 ∧ IsOpenCoverSet 𝒲 ∧ IsBarySet 𝒲 𝒱 := by
      intro 𝒱
      by_cases h : Q 𝒱 ∧ IsOpenCoverSet 𝒱
      · obtain ⟨𝒲, h1, h2, h3⟩ := hQ 𝒱 h.1 h.2
        exact ⟨𝒲, fun _ _ => ⟨h1, h2, h3⟩⟩
      · exact ⟨∅, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
    choose f hf using key
    let W : ℕ → Set (Set X) := fun n => Nat.rec (motive := fun _ => Set (Set X)) 𝒰
      (fun _ V => f (f V)) n
    have inv : ∀ i : ℕ, Q (W i) ∧ IsOpenCoverSet (W i) := by
      intro i
      induction i with
      | zero => exact ⟨hQ𝒰, hU⟩
      | succ n ih =>
        obtain ⟨h1, h2, -⟩ := hf (W n) ih.1 ih.2
        obtain ⟨h3, h4, -⟩ := hf (f (W n)) h1 h2
        exact ⟨h3, h4⟩
    refine ⟨W, rfl, fun i => ⟨(inv i).2, ?_⟩⟩
    obtain ⟨hQi, hUi⟩ := inv i
    obtain ⟨h1, h2, h3⟩ := hf (W i) hQi hUi
    obtain ⟨-, h5, h6⟩ := hf (f (W i)) h1 h2
    exact isStarRefinementSet_of_isBarySet h5.1 h2.1 hUi.1 h6 h3

/-- Auxiliary: in a paracompact space every open cover has an open barycentric refinement
(Theorem 5.1.12, the barycentric clause, transferred to unindexed covers). -/
private theorem isBarySet_of_isParacompact {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : IsParacompact X) (𝒱 : Set (Set X)) (hV : IsOpenCoverSet 𝒱) :
    ∃ 𝒲 : Set (Set X), IsOpenCoverSet 𝒲 ∧ IsBarySet 𝒲 𝒱 := by
  have hbar : IsParacompact X → ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsBarycentricRefinement B A :=
    (tfae_isParacompact_barycentric_starRefinement_regular_sigmaDiscrete X).out 1 2 |>.1
  obtain ⟨T, B, hB, hBar⟩ := hbar h (↥𝒱) (fun V : 𝒱 => (V : Set X))
    (isOpenCover_subtype_of_isOpenCoverSet hV)
  unfold IsBarycentricRefinement at hBar
  refine ⟨Set.range B, ⟨?_, ?_⟩, ?_⟩
  · show ⋃₀ Set.range B = univ
    rw [sUnion_range]
    exact hB.1
  · rintro _ ⟨t, rfl⟩
    exact hB.2 t
  · intro x
    obtain ⟨s, hs⟩ := hBar x
    refine ⟨s.1, s.2, fun y hy => ?_⟩
    obtain ⟨⟨W, hW⟩, hxW, hyW⟩ := mem_starOfPoint_iff.1 hy
    obtain ⟨t, rfl⟩ := hW
    exact hs (mem_starOfPoint_iff.2 ⟨t, hxW, hyW⟩)

/-- Auxiliary: if every open cover is normal, then every open cover has an open star refinement
(take the second term of the normal sequence), so `X` is paracompact by Theorem 5.1.12. -/
private theorem isParacompact_of_forall_isNormalCover {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 → IsNormalCover 𝒰) : IsParacompact X := by
  have hstar : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsStarRefinement B A := by
    intro S A hA
    have hcov : IsCoverSet (Set.range A) := by
      show ⋃₀ Set.range A = univ
      rw [sUnion_range]
      exact hA.1
    have hopen : IsOpenCoverSet (Set.range A) :=
      ⟨hcov, by rintro _ ⟨s, rfl⟩; exact hA.2 s⟩
    obtain ⟨W, hW0, hW⟩ := h (Set.range A) hopen
    have h1 : IsStarRefinementSet (W 1) (W 0) := (hW 0).2
    have hW1 : IsOpenCoverSet (W 1) := (hW 1).1
    refine ⟨↥(W 1), fun V : W 1 => (V : Set X), isOpenCover_subtype_of_isOpenCoverSet hW1, ?_⟩
    unfold IsStarRefinementSet IsStarRefinement at h1
    unfold IsStarRefinement
    intro t
    obtain ⟨⟨U, hUW⟩, hsub⟩ := h1 t
    have hUr : U ∈ Set.range A := by
      rw [← hW0]
      exact hUW
    obtain ⟨s, hs⟩ := hUr
    exact ⟨s, fun y hy => by rw [hs]; exact hsub hy⟩
  have hstarIff : IsParacompact X ↔ ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsStarRefinement B A :=
    (tfae_isParacompact_barycentric_starRefinement_regular_sigmaDiscrete X).out 1 3
  exact hstarIff.2 hstar

/-- Engelking 5.1.D.normal-cover-characterizations. In the class of `T₁`-spaces, a space is paracompact
exactly when every open cover of it is a normal cover. -/
theorem isParacompact_iff_forall_isOpenCoverSet_isNormalCover {X : Type u} [TopologicalSpace X]
    [T1Space X] :
    IsParacompact X ↔ ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 → IsNormalCover 𝒰 := by
  constructor
  · intro h 𝒰 hU
    exact isNormalCover_of_isBarySet (fun _ => True)
      (fun 𝒱 _ hV => by
        obtain ⟨𝒲, h1, h2⟩ := isBarySet_of_isParacompact h 𝒱 hV
        exact ⟨𝒲, trivial, h1, h2⟩) 𝒰 trivial hU
  · exact isParacompact_of_forall_isNormalCover

/-- Auxiliary: the index set of the members of a family containing a point. -/
private abbrev idxOf {X : Type u} {S : Type u} (F : S → Set X) (x : X) : Set S := {s | x ∈ F s}

/-- Auxiliary: for a set `A` of indices, the points of `⋂_{s∈A} U_s` lying in no `F_s` with `s ∉ A`. -/
private abbrev pieceOf {X : Type u} [TopologicalSpace X] {S : Type u} (U F : S → Set X)
    (A : Set S) : Set X :=
  (⋂ s ∈ A, U s) ∩ (⋃ s : (Aᶜ : Set S), F s.1)ᶜ

private theorem mem_pieceOf_idxOf {X : Type u} [TopologicalSpace X] {S : Type u} {U F : S → Set X}
    (hFU : ∀ s, F s ⊆ U s) (x : X) : x ∈ pieceOf U F (idxOf F x) := by
  refine ⟨mem_iInter₂.2 fun s hs => hFU s hs, ?_⟩
  intro hx
  obtain ⟨⟨s, hs⟩, hxs⟩ := mem_iUnion.1 hx
  exact hs hxs

private theorem pieceOf_subset {X : Type u} [TopologicalSpace X] {S : Type u} {U F : S → Set X}
    {A : Set S} {s : S} (hs : s ∈ A) : pieceOf U F A ⊆ U s :=
  fun _ hx => mem_iInter₂.1 hx.1 s hs

private theorem isOpen_pieceOf {X : Type u} [TopologicalSpace X] {S : Type u} {U F : S → Set X}
    (hUo : ∀ s, IsOpen (U s)) (hFc : ∀ s, IsClosed (F s)) (hFlf : LocallyFinite F)
    {A : Set S} (hA : A.Finite) : IsOpen (pieceOf U F A) := by
  refine IsOpen.inter (hA.isOpen_biInter fun s _ => hUo s) ?_
  refine isOpen_compl_iff.2 ?_
  exact (hFlf.comp_injective Subtype.val_injective).isClosed_iUnion fun i => hFc i.1

private theorem finite_idxOf {X : Type u} [TopologicalSpace X] {S : Type u} {F : S → Set X}
    (hFlf : LocallyFinite F) (x : X) : (idxOf F x).Finite := by
  obtain ⟨M, hM, hfin⟩ := hFlf x
  exact hfin.subset fun s hs => ⟨x, hs, mem_of_mem_nhds hM⟩

/-- Auxiliary: from a locally finite open family `U` and a locally finite closed refinement `F` covering
`X`, the sets `pieceOf U F (idxOf F x)` (indexed by points `x`) form a locally finite open
barycentric refinement of `U`. This is the book's construction (2), with the locally finite family
of sets taken as an unindexed family. -/
private theorem exists_indexed_locallyFinite_bary {X : Type u} [TopologicalSpace X] {S : Type u}
    (U F : S → Set X) (hUo : ∀ s, IsOpen (U s)) (hUlf : LocallyFinite U)
    (hFcov : ⋃ s, F s = univ) (hFc : ∀ s, IsClosed (F s)) (hFlf : LocallyFinite F)
    (hFU : ∀ s, F s ⊆ U s) :
    ∃ 𝒲 : Set (Set X), LocallyFiniteSet 𝒲 ∧ IsOpenCoverSet 𝒲 ∧
      ∀ x : X, ∃ s : S, starOfPoint (fun W : 𝒲 => (W : Set X)) x ⊆ U s := by
  refine ⟨Set.range (fun x : X => pieceOf U F (idxOf F x)), ?_, ?_, ?_⟩
  · unfold LocallyFiniteSet
    refine locallyFiniteFamily_iff.2 ?_
    intro p
    obtain ⟨N, hN, hfinU⟩ := hUlf p
    refine ⟨N, hN, ?_⟩
    have hM : ((fun A : Set S => pieceOf U F A) '' (𝒫 {s | (U s ∩ N).Nonempty})).Finite :=
      hfinU.powerset.image _
    refine (hM.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨W, hW⟩ ⟨y, hyW, hyN⟩
    obtain ⟨x, rfl⟩ := hW
    refine ⟨idxOf F x, (mem_powerset_iff _ _).2 ?_, rfl⟩
    intro s hs
    exact ⟨y, pieceOf_subset hs hyW, hyN⟩
  · refine ⟨?_, ?_⟩
    · show ⋃₀ Set.range (fun x : X => pieceOf U F (idxOf F x)) = univ
      refine eq_univ_of_forall fun x => mem_sUnion.2 ⟨_, ⟨x, rfl⟩, mem_pieceOf_idxOf hFU x⟩
    · rintro _ ⟨x, rfl⟩
      exact isOpen_pieceOf hUo hFc hFlf (finite_idxOf hFlf x)
  · intro x0
    have hx0 : x0 ∈ ⋃ s, F s := by
      rw [hFcov]
      exact mem_univ x0
    obtain ⟨s0, hs0⟩ := mem_iUnion.1 hx0
    refine ⟨s0, fun y hy => ?_⟩
    obtain ⟨⟨W, hW⟩, hx0W, hyW⟩ := mem_starOfPoint_iff.1 hy
    obtain ⟨x, rfl⟩ := hW
    have hA : s0 ∈ idxOf F x := by
      by_contra hn
      exact hx0W.2 (mem_iUnion.2 ⟨⟨s0, hn⟩, hs0⟩)
    exact pieceOf_subset hA hyW

/-- Auxiliary: for a normal space and a locally finite open cover `𝒰`, there is a locally finite open
barycentric refinement of `𝒰` (Lemma 5.1.13 with a closed locally finite refinement obtained by
shrinking, and the construction of Remark 5.1.14 done with set-indexed pieces). -/
private theorem exists_isBarySet_locallyFinite_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (𝒰 : Set (Set X)) (hU : IsOpenCoverSet 𝒰)
    (hlf : LocallyFiniteSet 𝒰) :
    ∃ 𝒲 : Set (Set X), LocallyFiniteSet 𝒲 ∧ IsOpenCoverSet 𝒲 ∧ IsBarySet 𝒲 𝒰 := by
  have hUlf : LocallyFinite (fun V : 𝒰 => (V : Set X)) := locallyFiniteFamily_iff.1 hlf
  have hUo : ∀ V : 𝒰, IsOpen (V : Set X) := fun V => hU.2 V.1 V.2
  obtain ⟨Vs, hVcov, hVcl⟩ := exists_isOpenCover_closure_subset_of_pointFinite hX
    (fun V : 𝒰 => (V : Set X)) (isOpenCover_subtype_of_isOpenCoverSet hU)
    (fun x => hUlf.point_finite x)
  have hVlf : LocallyFinite Vs := hUlf.subset fun s => subset_closure.trans (hVcl s)
  have hcov : ⋃ s, closure (Vs s) = univ := by
    apply eq_univ_of_univ_subset
    rw [← hVcov.1]
    exact iUnion_mono fun s => subset_closure
  obtain ⟨𝒲, h1, h2, h3⟩ := exists_indexed_locallyFinite_bary (fun V : 𝒰 => (V : Set X))
    (fun s => closure (Vs s)) hUo hUlf hcov (fun s => isClosed_closure) hVlf.closure hVcl
  refine ⟨𝒲, h1, h2, fun x => ?_⟩
  obtain ⟨s, hs⟩ := h3 x
  exact ⟨s.1, s.2, hs⟩

/-- Engelking 5.1.D.normal-cover-characterizations. Every locally finite open cover of a normal space
is a normal cover. -/
theorem isNormalCover_of_isNormalSpace_of_isOpenCoverSet_of_locallyFiniteSet
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (𝒰 : Set (Set X))
    (hU : IsOpenCoverSet 𝒰) (hlf : LocallyFiniteSet 𝒰) :
    IsNormalCover 𝒰 :=
  isNormalCover_of_isBarySet (fun 𝒱 => LocallyFiniteSet 𝒱)
    (fun 𝒱 hl hV => by
      obtain ⟨𝒲, h1, h2, h3⟩ := exists_isBarySet_locallyFinite_of_isNormalSpace hX 𝒱 hV hl
      exact ⟨𝒲, h1, h2, h3⟩)
    𝒰 hlf hU

/-- Engelking 5.1.D.normal-cover-characterizations (cited: Exercise 5.1.A(a)). In the class of
`T₁`-spaces, a space is normal exactly when every locally finite open cover of it is a normal cover. -/
def Cited.isNormalSpace_iff_forall_locallyFiniteSet_isNormalCover : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], T1Space X →
    (IsNormalSpace X ↔
      ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 → LocallyFiniteSet 𝒰 → IsNormalCover 𝒰)

end Engelking

end I5_1_D_normal_cover_characterizations

section I5_2_3

open Set Topology
namespace Engelking

universe u

/-- A pointwise smaller family of a locally finite family is locally finite. -/
private lemma lf_of_subset {X : Type u} [TopologicalSpace X] {V W : ℕ → Set X}
    (hW : LocallyFiniteFamily W) (h : ∀ i, V i ⊆ W i) : LocallyFiniteFamily V := by
  intro x
  obtain ⟨U, hU, hfin⟩ := hW x
  exact ⟨U, hU, hfin.subset fun i ⟨y, hy1, hy2⟩ => ⟨y, hy1, h i hy2⟩⟩

/-- (ii) gives (iii): take the closures of the locally finite cover. -/
private lemma iii_of_ii {X : Type u} [TopologicalSpace X]
    (h : ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, closure (V i) ⊆ U i) :
    ∀ U : ℕ → Set X, IsOpenCover U → ∃ F : ℕ → Set X, IsClosedCover F ∧ ∀ i, F i ⊆ U i := by
  intro U hU
  obtain ⟨V, hV, -, hVU⟩ := h U hU
  refine ⟨fun i => closure (V i), ⟨?_, fun i => isClosed_closure⟩, hVU⟩
  refine isCover_iff_forall_exists.2 fun x => ?_
  obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hV.1 x
  exact ⟨i, subset_closure hi⟩

/-- (iii) implies normality: apply (iii) to the open cover `Aᶜ`, `Bᶜ`, `∅`, `∅`, ... and take
complements of the two closed sets obtained from the first two indices. -/
private lemma normal_of_iii {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ F : ℕ → Set X, IsClosedCover F ∧ ∀ i, F i ⊆ U i) :
    IsNormalSpace X := by
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  have hcov : IsOpenCover (fun n : ℕ => if n = 0 then Aᶜ else if n = 1 then Bᶜ else ∅) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun n => ?_⟩
    · by_cases hx : x ∈ A
      · have hxB : x ∉ B := fun hb => Set.eq_empty_iff_forall_notMem.1 hAB x ⟨hx, hb⟩
        exact ⟨1, by simp [hxB]⟩
      · exact ⟨0, by simp [hx]⟩
    · dsimp only
      split_ifs
      · exact hA.isOpen_compl
      · exact hB.isOpen_compl
      · exact isOpen_empty
  obtain ⟨F, ⟨hFcov, hFc⟩, hFU⟩ := h _ hcov
  have hFcov' : ∀ x, ∃ n, x ∈ F n := isCover_iff_forall_exists.1 hFcov
  have hF01 : ∀ x, x ∈ F 0 ∨ x ∈ F 1 := fun x => by
    obtain ⟨n, hn⟩ := hFcov' x
    rcases n with _ | _ | n
    · exact Or.inl hn
    · exact Or.inr hn
    · have := hFU (n + 1 + 1) hn
      simp at this
  refine ⟨(F 0)ᶜ, (F 1)ᶜ, (hFc 0).isOpen_compl, (hFc 1).isOpen_compl, ?_, ?_, ?_⟩
  · intro x hx hF
    have := hFU 0 hF
    simp [hx] at this
  · intro x hx hF
    have := hFU 1 hF
    simp [hx] at this
  · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    rcases hF01 x with h0 | h1
    · exact hx.1 h0
    · exact hx.2 h1

/-- (iii) implies countable paracompactness, given normality, via the decreasing-sequence
criterion of 5.2.2. -/
private lemma cp_of_iii {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (h : ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ F : ℕ → Set X, IsClosedCover F ∧ ∀ i, F i ⊆ U i) :
    IsCountablyParacompact X := by
  refine (isCountablyParacompact_iff_of_closed_decreasing_sequence hX).2 fun F hFc _ hF => ?_
  have hcov : IsOpenCover (fun n => (F n)ᶜ) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun n => (hFc n).isOpen_compl⟩
    have hx : x ∉ ⋂ n, F n := by
      rw [hF]
      exact notMem_empty x
    simp only [mem_iInter, not_forall] at hx
    obtain ⟨n, hn⟩ := hx
    exact ⟨n, hn⟩
  obtain ⟨G, ⟨hGcov, hGc⟩, hGU⟩ := h _ hcov
  have hGcov' : ⋃ n, G n = univ := hGcov
  refine ⟨fun n => (G n)ᶜ, fun n => (hGc n).isOpen_compl, fun n x hx hg => hGU n hg hx, ?_⟩
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  have hxG : x ∈ ⋃ n, G n := by
    rw [hGcov']
    exact mem_univ x
  obtain ⟨n, hn⟩ := mem_iUnion.1 hxG
  exact (mem_iInter.1 hx n) hn

/-- (i) gives (ii), following the book: a locally finite open refinement from 5.2.1, then the
closure shrinking of 1.5.18. -/
private lemma ii_of_i {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (hcp : IsCountablyParacompact X) :
    ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, closure (V i) ⊆ U i := by
  intro U hU
  have : T2Space X := hcp.1
  have hT : IsCountablyParacompact X ↔
      ∀ U : ℕ → Set X, IsOpenCover U →
        ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i :=
    (countablyParacompact_tfae (X := X)).out 1 2
  obtain ⟨W, hW, hWlf, hWU⟩ := hT.1 hcp U hU
  obtain ⟨V, hV, hVW⟩ := exists_isOpenCover_closure_subset_of_pointFinite hX W hW
    (pointFinite_of_locallyFiniteFamily hWlf)
  exact ⟨V, hV, lf_of_subset hWlf fun i => subset_closure.trans (hVW i),
    fun i => (hVW i).trans (hWU i)⟩

/-- Engelking 5.2.3, condition (i) against (ii). For a `T₁`-space `X`, `X` is normal and countably
paracompact if and only if every countable open cover (indexed by `ℕ`) has a locally finite open cover
whose members have closures inside the corresponding members of the given cover. -/
theorem isNormalSpace_and_isCountablyParacompact_iff_locallyFinite_closure_subset
    (X : Type u) [TopologicalSpace X] [T1Space X] :
    (IsNormalSpace X ∧ IsCountablyParacompact X) ↔
      ∀ U : ℕ → Set X, IsOpenCover U →
        ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, closure (V i) ⊆ U i := by
  constructor
  · rintro ⟨hX, hcp⟩
    exact ii_of_i hX hcp
  · intro h
    have hF := iii_of_ii h
    have hN := normal_of_iii hF
    exact ⟨hN, cp_of_iii hN hF⟩

/-- Engelking 5.2.3, condition (ii) against (iii). For a `T₁`-space `X`, the existence of a locally
finite open cover (indexed by `ℕ`) with closures inside a given countable open cover is equivalent to
the existence of a closed cover (indexed by `ℕ`) with members inside the corresponding members of the
given cover. -/
theorem locallyFinite_closure_subset_iff_closedCover_subset
    (X : Type u) [TopologicalSpace X] [T1Space X] :
    (∀ U : ℕ → Set X, IsOpenCover U →
        ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, closure (V i) ⊆ U i) ↔
      ∀ U : ℕ → Set X, IsOpenCover U →
        ∃ F : ℕ → Set X, IsClosedCover F ∧ ∀ i, F i ⊆ U i := by
  constructor
  · exact iii_of_ii
  · intro h
    have hN := normal_of_iii h
    exact ii_of_i hN (cp_of_iii hN h)

end Engelking

end I5_2_3

section I5_2_5

open Set Topology
namespace Engelking

universe u

/-- A functionally open set is open: it is the preimage of the open set `ℝ \ {0}`. -/
private lemma isOpen_of_isFunctionallyOpen_aux {Y : Type u} [TopologicalSpace Y] {A : Set Y}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact hg.isOpen_preimage _ isOpen_compl_singleton

/-- Engelking 5.2.5. A perfectly normal space is countably paracompact (a consequence of 5.2.4). -/
theorem isCountablyParacompact_of_isPerfectlyNormal {X : Type u} [TopologicalSpace X]
    (hX : IsPerfectlyNormal X) :
    IsCountablyParacompact X := by
  classical
  have hN : IsNormalSpace X := hX.1
  have hT1 : T1Space X := (isNormalSpace_iff.1 hN).1
  have hNS : NormalSpace X := (isNormalSpace_iff.1 hN).2
  -- In a perfectly normal space every open set is functionally open (1.5.19).
  have hVed : ∀ V : Set X, IsOpen V → IsFunctionallyOpen V := (vedenissoff_tfae.out 1 2).1 hX
  unfold IsCountablyParacompact
  refine ⟨inferInstance, ?_⟩
  intro S hS A hA
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  -- Re-index the cover by `ℕ`: the `n`-th member is `A s` if `n = e s`, and empty otherwise.
  obtain ⟨U, hUe, hUo, hUn⟩ : ∃ U : ℕ → Set X, (∀ s, U (e s) = A s) ∧ (∀ n, IsOpen (U n)) ∧
      ∀ n, ∀ x ∈ U n, ∃ s, U n ⊆ A s := by
    refine ⟨fun n => if h : ∃ s, e s = n then A h.choose else ∅, fun s => ?_, fun n => ?_,
      fun n x hx => ?_⟩
    · have h : ∃ s', e s' = e s := ⟨s, rfl⟩
      show (if h' : ∃ s', e s' = e s then A h'.choose else ∅) = A s
      simp only [h, ↓reduceDIte]
      rw [he h.choose_spec]
    · dsimp only
      split_ifs
      · exact hA.2 _
      · exact isOpen_empty
    · dsimp only at hx ⊢
      split_ifs at hx ⊢ with h
      · exact ⟨h.choose, subset_rfl⟩
      · simp at hx
  have hUcov : IsCover U := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hA.1 x
    exact ⟨e s, by rw [hUe]; exact hs⟩
  -- Apply the star-finite refinement lemma 5.2.4.
  obtain ⟨T, B, hTc, hBcov, hBref, hBsf, hBfo⟩ :=
    exists_countable_starFinite_functionallyOpen_refinement U hUcov (fun n => hVed _ (hUo n))
  have hBo : ∀ t, IsOpen (B t) := fun t => isOpen_of_isFunctionallyOpen_aux (hBfo t)
  -- Discard empty members of the refinement, so that each one lies in some `A s`.
  let T' := {t : T // (B t).Nonempty}
  let B' : T' → Set X := fun t => B t.1
  have hB'cov : IsCover B' := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hBcov x
    exact ⟨⟨t, ⟨x, ht⟩⟩, ht⟩
  have hB'ref : IsRefinement B' A := by
    intro t'
    obtain ⟨n, hn⟩ := hBref t'.1
    obtain ⟨x, hx⟩ := t'.2
    obtain ⟨s, hs⟩ := hUn n x (hn hx)
    exact ⟨s, (hn : B t'.1 ⊆ U n).trans hs⟩
  have hB'sf : IsStarFinite B' := by
    intro s₀
    have hfin : (Subtype.val ⁻¹' {t : T | (B t ∩ B s₀.1).Nonempty} : Set T').Finite :=
      Set.Finite.preimage (Subtype.val_injective.injOn) (hBsf s₀.1)
    refine hfin.subset ?_
    intro s hs
    exact hs
  exact ⟨T', B', ⟨hB'cov, fun t => hBo t.1⟩, hB'ref,
    IsStarFinite.locallyFiniteFamily_of_isOpenCover ⟨hB'cov, fun t => hBo t.1⟩ hB'sf⟩

end Engelking

end I5_2_5

section I5_2_6

open Set Topology
namespace Engelking

universe u

/-- From the point-finite hypothesis (iii) to a closed cover indexed by `ℕ`. Group a point-finite
refinement of a `ℕ`-indexed open cover according to the member of the cover it sits in; the grouped
family is still point-finite, open, and indexed by `ℕ`. Shrinking it by 1.5.18 gives the closed cover. -/
private lemma closedCover_of_pointFinite {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (h : ∀ (S : Type u), Countable S → ∀ A : S → Set X, IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ PointFinite B)
    (U : ℕ → Set X) (hU : IsOpenCover U) :
    ∃ F : ℕ → Set X, IsClosedCover F ∧ ∀ i, F i ⊆ U i := by
  have hcov : IsOpenCover (fun n : ULift.{u} ℕ => U n.down) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun n => hU.2 n.down⟩
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hU.1 x
    exact ⟨ULift.up i, hi⟩
  obtain ⟨T, B, hB, href, hpf⟩ := h (ULift.{u} ℕ) inferInstance _ hcov
  have hr : ∀ t, ∃ n : ULift.{u} ℕ, B t ⊆ U n.down := href
  choose s hs using hr
  obtain ⟨G, hG⟩ : ∃ G : ℕ → Set X, ∀ i x, x ∈ G i ↔ ∃ t, (s t).down = i ∧ x ∈ B t :=
    ⟨fun i => {x | ∃ t, (s t).down = i ∧ x ∈ B t}, fun i x => Iff.rfl⟩
  have hGeq : ∀ i, G i = ⋃ t, ⋃ (_ : (s t).down = i), B t := fun i => by
    ext x
    simp only [hG, mem_iUnion, exists_prop]
  have hGopen : ∀ i, IsOpen (G i) := fun i => by
    rw [hGeq i]
    exact isOpen_iUnion fun t => isOpen_iUnion fun _ => hB.2 t
  have hGcov : IsCover G := isCover_iff_forall_exists.2 fun x => by
    obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hB.1 x
    exact ⟨(s t).down, (hG _ _).2 ⟨t, rfl, ht⟩⟩
  have hGsub : ∀ i, G i ⊆ U i := fun i x hx => by
    obtain ⟨t, h', hxt⟩ := (hG i x).1 hx
    have := hs t hxt
    rw [h'] at this
    exact this
  have hGpf : PointFinite G := fun x => by
    refine ((hpf x).image fun t => (s t).down).subset ?_
    intro i hi
    obtain ⟨t, h', hxt⟩ := (hG i x).1 hi
    exact ⟨t, hxt, h'⟩
  obtain ⟨V, hV, hVG⟩ :=
    exists_isOpenCover_closure_subset_of_pointFinite hX G ⟨hGcov, hGopen⟩ hGpf
  refine ⟨fun i => closure (V i), ⟨?_, fun i => isClosed_closure⟩,
    fun i => (hVG i).trans (hGsub i)⟩
  refine isCover_iff_forall_exists.2 fun x => ?_
  obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hV.1 x
  exact ⟨i, subset_closure hi⟩

/-- Condition (i) gives (ii) for a countable open cover indexed by an arbitrary countable type. We
reindex the cover by `ℕ`, take a locally finite closure-shrinking (5.2.3), a Urysohn function for each
member, and then the functionally open star-finite refinement of 5.2.4. -/
private lemma starFinite_refinement_of_cp {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (hcp : IsCountablyParacompact X) (S : Type u) [Countable S] (A : S → Set X)
    (hA : IsOpenCover A) :
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarFinite B := by
  have : T1Space X := hX.1
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  rcases isEmpty_or_nonempty S with hS | hS
  · exact ⟨S, A, hA, fun t => isEmptyElim t, fun s => isEmptyElim s⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat S
  have hUcov : IsOpenCover (fun n => A (f n)) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun n => hA.2 (f n)⟩
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hA.1 x
    obtain ⟨n, rfl⟩ := hf s
    exact ⟨n, hs⟩
  obtain ⟨V, hV, -, hVU⟩ :=
    ((isNormalSpace_and_isCountablyParacompact_iff_locallyFinite_closure_subset X).1 ⟨hX, hcp⟩)
      _ hUcov
  -- Urysohn functions: `0` off `A (f i)`, `1` on the closure of `V i`.
  have hurs : ∀ i, ∃ p : C(X, ℝ), EqOn p 0 (A (f i))ᶜ ∧ EqOn p 1 (closure (V i)) := fun i => by
    obtain ⟨p, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      (hUcov.2 i).isClosed_compl isClosed_closure
      (Set.disjoint_left.2 fun x hx hcl => hx (hVU i hcl))
    exact ⟨p, h0, h1⟩
  choose p hp0 hp1 using hurs
  have hsub : ∀ i, {x | p i x ≠ 0} ⊆ A (f i) := fun i x hx => by
    by_contra h
    exact hx (hp0 i h)
  have hfo : ∀ i, IsFunctionallyOpen {x | p i x ≠ 0} := fun i => by
    rw [isFunctionallyOpen_iff_exists_real]
    refine ⟨p i, (p i).continuous, ?_⟩
    ext x
    simp
  have hGcov : IsCover (fun i => {x | p i x ≠ 0}) := isCover_iff_forall_exists.2 fun x => by
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hV.1 x
    refine ⟨i, ?_⟩
    have h1 : p i x = 1 := hp1 i (subset_closure hi)
    show p i x ≠ 0
    rw [h1]
    exact one_ne_zero
  obtain ⟨T, B, -, hBcov, hBref, hBsf, hBfo⟩ :=
    exists_countable_starFinite_functionallyOpen_refinement (fun i => {x | p i x ≠ 0}) hGcov hfo
  refine ⟨T, B, ⟨hBcov, fun t => ?_⟩, fun t => ?_, hBsf⟩
  · obtain ⟨g, hg, hgB⟩ := isFunctionallyOpen_iff_exists_real.1 (hBfo t)
    rw [hgB]
    exact isOpen_compl_singleton.preimage hg
  · obtain ⟨i, hi⟩ := hBref t
    exact ⟨f i, hi.trans (hsub i)⟩

/-- Engelking 5.2.6. For a normal space `X`, the following are equivalent: (i) `X` is countably
paracompact; (ii) every countable open cover of `X` has a star-finite open refinement; (iii) every
countable open cover of `X` has a point-finite open refinement. The countable covers are indexed by a
countable type `S` and the refinements by a type `T` in `Type u` (decision D1, D6). -/
theorem countablyParacompact_tfae_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) :
    List.TFAE
      [ IsCountablyParacompact X,
        ∀ (S : Type u), Countable S → ∀ A : S → Set X, IsOpenCover A →
          ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarFinite B,
        ∀ (S : Type u), Countable S → ∀ A : S → Set X, IsOpenCover A →
          ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ PointFinite B ] := by
  tfae_have 1 → 2 := by
    intro hcp S hS A hA
    exact starFinite_refinement_of_cp hX hcp S A hA
  tfae_have 2 → 3 := by
    intro h S hS A hA
    obtain ⟨T, B, hB, hr, hsf⟩ := h S hS A hA
    exact ⟨T, B, hB, hr, hsf.pointFinite⟩
  tfae_have 3 → 1 := by
    intro h
    have : T1Space X := hX.1
    have hii := (locallyFinite_closure_subset_iff_closedCover_subset X).2
      (closedCover_of_pointFinite hX h)
    exact ((isNormalSpace_and_isCountablyParacompact_iff_locallyFinite_closure_subset X).2 hii).2
  tfae_finish

end Engelking

end I5_2_6

section I5_2_7

open Set Topology
namespace Engelking

universe u

/-- Finite unions of a countable open family, indexed by finite sets, cover a closed set `C` disjoint
from a closed set `D`, with closure missing `D`. This is the compactness step of the book's proof:
the closed set `C` is compact, so finitely many basic sets whose closures miss `D` cover it. -/
private lemma exists_finset_of_compact {Y : Type u} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (W : ℕ → Set Y) (hWo : ∀ i, IsOpen (W i))
    (hWb : ∀ O : Set Y, IsOpen O → ∀ y ∈ O, ∃ i, y ∈ W i ∧ W i ⊆ O)
    {C D : Set Y} (hC : IsClosed C) (hD : IsClosed D) (hCD : ∀ y ∈ C, y ∉ D) :
    ∃ S : Finset ℕ, C ⊆ ⋃ i ∈ S, W i ∧ ∀ z ∈ D, z ∉ closure (⋃ i ∈ S, W i) := by
  -- basic sets whose closure misses `D` cover `C`, by regularity of the compact Hausdorff space
  have hcov : C ⊆ ⋃ i : {i : ℕ // ∀ z ∈ D, z ∉ closure (W i)}, W i.1 := by
    intro y hy
    have hDc : Dᶜ ∈ 𝓝 y := (isOpen_compl_iff.2 hD).mem_nhds (hCD y hy)
    obtain ⟨t, ht, htc, htD⟩ := exists_mem_nhds_isClosed_subset hDc
    obtain ⟨i, hyi, hsub⟩ := hWb (interior t) isOpen_interior y (mem_interior_iff_mem_nhds.2 ht)
    refine mem_iUnion.2 ⟨⟨i, fun z hz hcl => ?_⟩, hyi⟩
    exact htD (closure_minimal (hsub.trans interior_subset) htc hcl) hz
  obtain ⟨t, ht⟩ := hC.isCompact.elim_finite_subcover
    (fun i : {i : ℕ // ∀ z ∈ D, z ∉ closure (W i)} => W i.1) (fun i => hWo i.1) hcov
  refine ⟨t.image Subtype.val, fun y hy => ?_, fun z hz hcl => ?_⟩
  · obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (ht hy)
    exact mem_iUnion₂.2 ⟨i.1, Finset.mem_image_of_mem _ hi, hyi⟩
  · have hsub : closure (⋃ i ∈ t.image Subtype.val, W i) ⊆
        ⋃ i ∈ t.image Subtype.val, closure (W i) :=
      closure_minimal (iUnion₂_mono fun i _ => subset_closure)
        (isClosed_biUnion_finset fun i _ => isClosed_closure)
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 (hsub hcl)
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.1 hi
    exact a.2 z hz hzi

/-- Engelking 5.2.7. The Cartesian product of a countably paracompact normal space and a compact
second-countable space is normal. Both factors live in `Type u`, as the glossary's notions require. -/
theorem isNormalSpace_prod_of_isCountablyParacompact_isCompact {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsNormalSpace X) (hXp : IsCountablyParacompact X)
    (hY : IsCompactSpace Y) (hY2 : Engelking.SecondCountable Y) :
    IsNormalSpace (X × Y) := by
  have hY' : T2Space Y ∧ CompactSpace Y := hY
  have : T2Space Y := hY'.1
  have : CompactSpace Y := hY'.2
  have : SecondCountableTopology Y := Engelking.secondCountable_iff.1 hY2
  have : T1Space X := hX.1
  -- a countable base `W` of `Y`, and a surjection `g` from `ℕ` onto the finite subsets of `ℕ`
  obtain ⟨W, hWb⟩ := TopologicalSpace.exists_seq_basis Y
  have hWo : ∀ i, IsOpen (W i) := fun i => hWb.isOpen (mem_range_self i)
  have hWbase : ∀ O : Set Y, IsOpen O → ∀ y ∈ O, ∃ i, y ∈ W i ∧ W i ⊆ O := by
    intro O hO y hy
    obtain ⟨v, ⟨i, rfl⟩, hyv, hvO⟩ := hWb.exists_subset_of_mem_open hy hO
    exact ⟨i, hyv, hvO⟩
  obtain ⟨g, hg⟩ := exists_surjective_nat (Finset ℕ)
  have hWSo : ∀ S : Finset ℕ, IsOpen (⋃ i ∈ S, W i) :=
    fun S => isOpen_iUnion fun i => isOpen_iUnion fun _ => hWo i
  unfold IsNormalSpace
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  -- the open sets `U_S` of the book, formula (2)
  obtain ⟨Ufam, hUfam⟩ : ∃ F : Finset ℕ → Set X, ∀ S x, x ∈ F S ↔
      ((∀ y, (x, y) ∈ A → y ∈ ⋃ i ∈ S, W i) ∧
        (∀ y, (x, y) ∈ B → y ∉ closure (⋃ i ∈ S, W i))) :=
    ⟨fun S => {x | (∀ y, (x, y) ∈ A → y ∈ ⋃ i ∈ S, W i) ∧
        (∀ y, (x, y) ∈ B → y ∉ closure (⋃ i ∈ S, W i))}, fun _ _ => Iff.rfl⟩
  have hUopen : ∀ S, IsOpen (Ufam S) := by
    intro S
    refine isClosed_compl_iff.1 ?_
    have hEq : (Ufam S)ᶜ = Prod.fst '' (A ∩ Prod.snd ⁻¹' (⋃ i ∈ S, W i)ᶜ) ∪
        Prod.fst '' (B ∩ Prod.snd ⁻¹' closure (⋃ i ∈ S, W i)) := by
      ext x
      rw [mem_compl_iff, hUfam, mem_union, mem_image, mem_image]
      constructor
      · intro h
        by_cases h1 : ∀ y, (x, y) ∈ A → y ∈ ⋃ i ∈ S, W i
        · have h2 : ¬ ∀ y, (x, y) ∈ B → y ∉ closure (⋃ i ∈ S, W i) := fun h2 => h ⟨h1, h2⟩
          push Not at h2
          obtain ⟨y, hyB, hycl⟩ := h2
          exact Or.inr ⟨(x, y), ⟨hyB, hycl⟩, rfl⟩
        · push Not at h1
          obtain ⟨y, hyA, hyW⟩ := h1
          exact Or.inl ⟨(x, y), ⟨hyA, hyW⟩, rfl⟩
      · rintro (⟨⟨x', y⟩, ⟨hA', hW⟩, rfl⟩ | ⟨⟨x', y⟩, ⟨hB', hcl⟩, rfl⟩) ⟨h1, h2⟩
        · exact hW (h1 y hA')
        · exact h2 y hB' hcl
    rw [hEq]
    exact (isClosedMap_fst_of_compactSpace _
        (hA.inter (IsClosed.preimage continuous_snd (hWSo S).isClosed_compl))).union
      (isClosedMap_fst_of_compactSpace _
        (hB.inter (isClosed_closure.preimage continuous_snd)))
  -- the sets `U_S` cover `X`, by compactness of `Y`
  have hcover : ∀ x : X, ∃ S : Finset ℕ, x ∈ Ufam S := by
    intro x
    have hCc : IsClosed (Prod.mk x ⁻¹' A) :=
      hA.preimage (by fun_prop : Continuous fun y : Y => (x, y))
    have hDc : IsClosed (Prod.mk x ⁻¹' B) :=
      hB.preimage (by fun_prop : Continuous fun y : Y => (x, y))
    have hCD : ∀ y ∈ Prod.mk x ⁻¹' A, y ∉ Prod.mk x ⁻¹' B := by
      intro y hyA hyB
      have h3 : (x, y) ∈ A ∩ B := ⟨hyA, hyB⟩
      rw [hAB] at h3
      simp at h3
    obtain ⟨S, hS1, hS2⟩ := exists_finset_of_compact W hWo hWbase hCc hDc hCD
    exact ⟨S, (hUfam S x).2 ⟨fun y hy => hS1 hy, fun y hy => hS2 y hy⟩⟩
  have hcov : IsOpenCover (fun n => Ufam (g n)) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun n => hUopen (g n)⟩
    obtain ⟨S, hS⟩ := hcover x
    obtain ⟨n, hn⟩ := hg S
    exact ⟨n, hn ▸ hS⟩
  -- a locally finite open refinement with closures inside `U_S`, from 5.2.3
  obtain ⟨V, hVcov, hVlf, hVcl⟩ :=
    (isNormalSpace_and_isCountablyParacompact_iff_locallyFinite_closure_subset X).1 ⟨hX, hXp⟩
      (fun n => Ufam (g n)) hcov
  have hVlf' : LocallyFinite V := locallyFiniteFamily_iff.1 hVlf
  -- the open set `U`
  have hUo : IsOpen (⋃ n, V n ×ˢ (⋃ i ∈ g n, W i)) :=
    isOpen_iUnion fun n => (hVcov.2 n).prod (hWSo (g n))
  have hAsub : A ⊆ ⋃ n, V n ×ˢ (⋃ i ∈ g n, W i) := by
    rintro ⟨x, y⟩ hxy
    obtain ⟨n, hn⟩ := isCover_iff_forall_exists.1 hVcov.1 x
    have hxU : x ∈ Ufam (g n) := hVcl n (subset_closure hn)
    have hyW : y ∈ ⋃ i ∈ g n, W i := (((hUfam (g n) x).1 hxU).1 y hxy)
    exact mem_iUnion.2 ⟨n, mk_mem_prod hn hyW⟩
  -- local finiteness of the products, and the closure of their union
  have hlf : LocallyFinite (fun n => V n ×ˢ (⋃ i ∈ g n, W i)) := by
    intro p
    obtain ⟨t, ht, hfin⟩ := hVlf' p.1
    refine ⟨t ×ˢ univ, prod_mem_nhds ht Filter.univ_mem, hfin.subset ?_⟩
    intro n hn
    obtain ⟨q, hq⟩ := hn
    exact ⟨q.1, hq.1.1, hq.2.1⟩
  have hcl : closure (⋃ n, V n ×ˢ (⋃ i ∈ g n, W i)) ⊆
      ⋃ n, closure (V n) ×ˢ closure (⋃ i ∈ g n, W i) := by
    rw [hlf.closure_iUnion]
    exact iUnion_mono fun n => closure_prod_eq.subset
  -- the open set `V = (closure U)ᶜ`
  refine ⟨⋃ n, V n ×ˢ (⋃ i ∈ g n, W i), (closure (⋃ n, V n ×ˢ (⋃ i ∈ g n, W i)))ᶜ, hUo,
    isClosed_closure.isOpen_compl, hAsub, ?_, ?_⟩
  · intro p hp hpcl
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hcl hpcl)
    have hxU : p.1 ∈ Ufam (g n) := hVcl n hn.1
    exact ((hUfam (g n) p.1).1 hxU).2 p.2 hp hn.2
  · exact Set.eq_empty_iff_forall_notMem.2 fun p hp => hp.2 (subset_closure hp.1)

end Engelking

end I5_2_7

section I5_2_8

open Set Topology
namespace Engelking

universe u

/-- The point `1 / (n + 1)` of the closed unit interval; these points decrease to `0`. -/
private noncomputable def tpt (n : ℕ) : unitInterval :=
  ⟨1 / ((n : ℝ) + 1), by
    have h0 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    constructor
    · positivity
    · rw [div_le_one h0]
      linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]⟩

private lemma coe_tpt (n : ℕ) : ((tpt n : unitInterval) : ℝ) = 1 / ((n : ℝ) + 1) := rfl

private lemma tpt_lt_iff (m n : ℕ) :
    ((tpt m : unitInterval) : ℝ) < ((tpt n : unitInterval) : ℝ) ↔ n < m := by
  rw [coe_tpt, coe_tpt, one_div_lt_one_div (by positivity) (by positivity)]
  constructor
  · intro h
    have h' : (n : ℝ) < (m : ℝ) := by linarith
    exact_mod_cast h'
  · intro h
    have h' : (n : ℝ) < (m : ℝ) := by exact_mod_cast h
    linarith

private lemma tendsto_tpt : Filter.Tendsto tpt Filter.atTop (𝓝 (0 : unitInterval)) := by
  rw [tendsto_subtype_rng]
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- The map `x ↦ (x, 0)` is a closed embedding of `X` into `X × I`. -/
private lemma isClosedEmbedding_left_zero (X : Type u) [TopologicalSpace X] :
    IsClosedEmbedding (fun x : X => (x, (0 : unitInterval))) := by
  refine ⟨isEmbedding_prodMkLeft 0, ?_⟩
  have hr : Set.range (fun x : X => (x, (0 : unitInterval))) =
      {p : X × unitInterval | p.2 = 0} := by
    ext p
    constructor
    · rintro ⟨x, rfl⟩
      rfl
    · intro hp
      exact ⟨p.1, Prod.ext rfl hp.symm⟩
  rw [hr]
  exact isClosed_eq continuous_snd continuous_const

/-- Engelking 5.2.8. A space `X` is normal and countably paracompact if and only if the product
`X × I` of `X` with the closed unit interval `I` is normal. -/
theorem isNormalSpace_and_isCountablyParacompact_iff_prod_unitInterval_isNormalSpace
    (X : Type u) [TopologicalSpace X] :
    (IsNormalSpace X ∧ IsCountablyParacompact X) ↔ IsNormalSpace (X × unitInterval) := by
  constructor
  · rintro ⟨hX, hXp⟩
    -- the book's first part: Lemma 5.2.7 with the compact second countable factor `I`
    have hY : Engelking.IsCompactSpace (ULift.{u} unitInterval) :=
      Engelking.isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩
    have hY2 : Engelking.SecondCountable (ULift.{u} unitInterval) :=
      Engelking.secondCountable_iff.2 inferInstance
    have hprod := isNormalSpace_prod_of_isCountablyParacompact_isCompact hX hXp hY hY2
    have hT4 : T4Space (X × ULift.{u} unitInterval) := isNormalSpace_iff_t4Space.1 hprod
    -- transport along the homeomorphism `X × ULift I ≃ₜ X × I`
    have h : X × ULift.{u} unitInterval ≃ₜ X × unitInterval :=
      Homeomorph.prodCongr (Homeomorph.refl X) (Homeomorph.ulift : ULift.{u} unitInterval ≃ₜ unitInterval)
    exact isNormalSpace_iff_t4Space.2 (Homeomorph.t4Space h)
  · intro hXI
    have hT4 : T4Space (X × unitInterval) := isNormalSpace_iff_t4Space.1 hXI
    -- normality of `X` from the closed copy `X × {0}`
    have hT4X : T4Space X := (isClosedEmbedding_left_zero X).t4Space
    have hXn : IsNormalSpace X := isNormalSpace_iff_t4Space.2 hT4X
    have : T2Space X := inferInstance
    refine ⟨hXn, ?_⟩
    -- use condition (iv) of Theorem 5.2.1
    have h4 : ∀ F : ℕ → Set X, Antitone F → (∀ i, IsClosed (F i)) → ⋂ i, F i = ∅ →
        ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋂ i, closure (W i) = ∅ := by
      intro F hFa hFc hFe
      -- the closed set `A` (closure of the union of the `F i × {1/(i+1)}`) and the closed set
      -- `B = X × {0}`
      have hdisj : closure (⋃ n, F n ×ˢ ({tpt n} : Set unitInterval)) ∩
          {p : X × unitInterval | p.2 = 0} = ∅ := by
        refine Set.eq_empty_iff_forall_notMem.2 ?_
        rintro ⟨x, s⟩ ⟨hcl, hs⟩
        have hs0 : s = 0 := hs
        subst hs0
        have hmem : ∀ N, x ∈ F N := by
          intro N
          have hcl' : x ∈ closure (F N) := by
            rw [mem_closure_iff]
            intro U' hU' hxU'
            have hO : IsOpen (U' ×ˢ ((Subtype.val : unitInterval → ℝ) ⁻¹'
                Set.Iio ((tpt N : unitInterval) : ℝ))) :=
              hU'.prod (isOpen_Iio.preimage continuous_subtypeVal)
            have h0 : (x, (0 : unitInterval)) ∈ U' ×ˢ ((Subtype.val : unitInterval → ℝ) ⁻¹'
                Set.Iio ((tpt N : unitInterval) : ℝ)) := by
              refine ⟨hxU', ?_⟩
              show ((0 : unitInterval) : ℝ) < ((tpt N : unitInterval) : ℝ)
              rw [coe_tpt]
              exact (by positivity : (0 : ℝ) < 1 / ((N : ℝ) + 1))
            obtain ⟨⟨y, s⟩, ⟨hyU, hs⟩, hyA⟩ := mem_closure_iff.1 hcl _ hO h0
            obtain ⟨n, hn⟩ := mem_iUnion.1 hyA
            have hyFn : y ∈ F n := hn.1
            have hsn : s = tpt n := hn.2
            have hs' : ((s : unitInterval) : ℝ) < ((tpt N : unitInterval) : ℝ) := hs
            rw [hsn] at hs'
            have hlt : N < n := (tpt_lt_iff n N).1 hs'
            exact ⟨y, hyU, hFa (le_of_lt hlt) hyFn⟩
          rwa [(hFc N).closure_eq] at hcl'
        have hx : x ∈ ⋂ i, F i := mem_iInter.2 hmem
        rw [hFe] at hx
        exact absurd hx (Set.notMem_empty x)
      -- separate `A` and `B` by disjoint open sets `U ⊇ A`, `V ⊇ B`
      obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hXI.2
        (closure (⋃ n, F n ×ˢ ({tpt n} : Set unitInterval)))
        {p : X × unitInterval | p.2 = 0} isClosed_closure
        (isClosed_eq continuous_snd continuous_const) hdisj
      refine ⟨fun n => (fun x : X => (x, tpt n)) ⁻¹' U, fun n => hU.preimage (by fun_prop), ?_, ?_⟩
      · intro n x hx
        exact hAU (subset_closure (mem_iUnion.2 ⟨n, mk_mem_prod hx (mem_singleton _)⟩))
      · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
        have hcl : ∀ n, (x, tpt n) ∈ closure U := fun n =>
          (show Continuous fun y : X => (y, tpt n) by fun_prop).closure_preimage_subset U
            (mem_iInter.1 hx n)
        have hlim : Filter.Tendsto (fun n : ℕ => (x, tpt n)) Filter.atTop
            (𝓝 (x, (0 : unitInterval))) :=
          tendsto_const_nhds.prodMk_nhds tendsto_tpt
        have h0 : (x, (0 : unitInterval)) ∈ closure U :=
          isClosed_closure.mem_of_tendsto hlim (Filter.Eventually.of_forall hcl)
        have h1 : (x, (0 : unitInterval)) ∈ V :=
          hBV (show (x, (0 : unitInterval)) ∈ {p : X × unitInterval | p.2 = 0} from rfl)
        exact Set.disjoint_left.1 (Disjoint.closure_left (disjoint_iff_inter_eq_empty.2 hUV) hV) h0 h1
    exact ((countablyParacompact_tfae (X := X)).out 4 1).1 h4

end Engelking

end I5_2_8

section I5_2_9

open Set Topology
namespace Engelking

universe u

/-- The discrete space `D(ℵ₀)` underlying `A(ℵ₀)` is infinite (it has cardinality `ℵ₀`). -/
private lemma infinite_discreteSpace_aleph0 : Infinite (DiscreteSpace Cardinal.aleph0.{u}) :=
  Cardinal.infinite_iff.2 (le_of_eq (Cardinal.mk_out _).symm)

/-- The accumulation point `x₀ = none` of `A(ℵ₀)`, with its type recorded as `ASpace ℵ₀`. -/
private def x0_I5_2_9 : ASpace Cardinal.aleph0.{u} := none

/-- A sequence of distinct isolated points of `A(ℵ₀)`; it converges to the accumulation point
`x₀ = none`. -/
private noncomputable def aEmb (n : ℕ) : ASpace Cardinal.aleph0.{u} :=
  haveI := infinite_discreteSpace_aleph0.{u}
  some (@Infinite.natEmbedding _ infinite_discreteSpace_aleph0.{u} n)

private lemma aEmb_injective : Function.Injective (aEmb.{u}) := fun _ _ hab =>
  (@Infinite.natEmbedding _ infinite_discreteSpace_aleph0.{u}).injective (Option.some_injective _ hab)

private lemma tendsto_aEmb :
    Filter.Tendsto (aEmb.{u}) Filter.atTop (𝓝 x0_I5_2_9.{u}) := by
  rw [tendsto_nhds]
  intro U hU hnU
  have hfin : Uᶜ.Finite := by
    rcases (isOpen_aSpace_iff _ _).1 hU with h | h
    · exact absurd hnU h
    · exact h
  have hpre : (aEmb.{u} ⁻¹' Uᶜ).Finite :=
    Set.Finite.preimage (aEmb_injective.{u}.injOn) hfin
  obtain ⟨M, hM⟩ := hpre.bddAbove
  refine Filter.eventually_atTop.2 ⟨M + 1, fun n hn => ?_⟩
  by_contra hcon
  have hmem : n ∈ aEmb.{u} ⁻¹' Uᶜ := hcon
  have hle : n ≤ M := hM hmem
  omega

/-- The set `{p | p.2 = x₀}` is closed in `X × A(ℵ₀)`. -/
private lemma isClosed_right_none (X : Type u) [TopologicalSpace X] :
    IsClosed {p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0_I5_2_9.{u}} := by
  rw [← isOpen_compl_iff]
  have hO : IsOpen {s : ASpace Cardinal.aleph0.{u} | s ≠ x0_I5_2_9.{u}} :=
    (isOpen_aSpace_iff _ _).2 (Or.inl (fun h => h rfl))
  have hc : ({p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0_I5_2_9.{u}})ᶜ =
      Set.univ ×ˢ {s : ASpace Cardinal.aleph0.{u} | s ≠ x0_I5_2_9.{u}} := by
    ext p
    simp
  rw [hc]
  exact isOpen_univ.prod hO

/-- The map `x ↦ (x, x₀)` is a closed embedding of `X` into `X × A(ℵ₀)`. -/
private lemma isClosedEmbedding_left_none (X : Type u) [TopologicalSpace X] :
    IsClosedEmbedding (fun x : X => (x, x0_I5_2_9.{u})) := by
  refine ⟨isEmbedding_prodMkLeft _, ?_⟩
  have hset : Set.range (fun x : X => (x, x0_I5_2_9.{u})) =
      {p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0_I5_2_9.{u}} := by
    ext p
    constructor
    · rintro ⟨x, rfl⟩
      rfl
    · intro hp
      exact ⟨p.1, Prod.ext rfl hp.symm⟩
  exact hset ▸ isClosed_right_none X

/-- Engelking 5.2.9. If the product of a space `X` with the space `A(ℵ₀)` is normal, then `X` is
normal and countably paracompact. This is the strengthening of Theorem 5.2.8 noted in the remark,
with the closed unit interval replaced by `A(ℵ₀)`, which the remark says is enough. -/
theorem isNormalSpace_and_isCountablyParacompact_of_isNormalSpace_prod_aSpace
    {X : Type u} [TopologicalSpace X]
    (h : IsNormalSpace (X × ASpace Cardinal.aleph0.{u})) :
    IsNormalSpace X ∧ IsCountablyParacompact X := by
  have hT4 : T4Space (X × ASpace Cardinal.aleph0.{u}) := isNormalSpace_iff_t4Space.1 h
  -- normality of `X` from the closed copy `X × {x₀}`
  have hT4X : T4Space X := (isClosedEmbedding_left_none X).t4Space
  have hXn : IsNormalSpace X := isNormalSpace_iff_t4Space.2 hT4X
  refine ⟨hXn, ?_⟩
  -- use condition (iv) of Theorem 5.2.1
  have h4 : ∀ F : ℕ → Set X, Antitone F → (∀ i, IsClosed (F i)) → ⋂ i, F i = ∅ →
      ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋂ i, closure (W i) = ∅ := by
    intro F hFa hFc hFe
    -- the closed set `A` (closure of the union of the `F i × {a i}`) and the closed set
    -- `B = X × {x₀}`
    have hdisj : closure (⋃ n, F n ×ˢ ({aEmb.{u} n} : Set (ASpace Cardinal.aleph0.{u}))) ∩
        {p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0_I5_2_9.{u}} = ∅ := by
      refine Set.eq_empty_iff_forall_notMem.2 ?_
      rintro ⟨x, s⟩ ⟨hcl, hs⟩
      have hs0 : s = x0_I5_2_9.{u} := hs
      subst hs0
      have hmem : ∀ N, x ∈ F N := by
        intro N
        have hcl' : x ∈ closure (F N) := by
          rw [mem_closure_iff]
          intro U' hU' hxU'
          have hOS : IsOpen ((aEmb.{u} '' Set.Iio N)ᶜ : Set (ASpace Cardinal.aleph0.{u})) :=
            (isOpen_aSpace_iff _ _).2 (Or.inr (by
              rw [compl_compl]
              exact (Set.finite_Iio N).image aEmb.{u}))
          have hnone : x0_I5_2_9.{u} ∉ (aEmb.{u} '' Set.Iio N) := by
            rintro ⟨k, _, hk⟩
            exact Option.some_ne_none _ hk
          have h0 : (x, x0_I5_2_9.{u}) ∈
              U' ×ˢ (aEmb.{u} '' Set.Iio N)ᶜ := ⟨hxU', hnone⟩
          obtain ⟨⟨y, s⟩, ⟨hyU, hs⟩, hyA⟩ := mem_closure_iff.1 hcl _ (hU'.prod hOS) h0
          obtain ⟨n, hn⟩ := mem_iUnion.1 hyA
          have hyFn : y ∈ F n := hn.1
          have hsn : s = aEmb.{u} n := hn.2
          have hlt : N ≤ n := by
            by_contra hlt
            have hlt' : n < N := not_le.1 hlt
            exact hs (by rw [hsn]; exact ⟨n, hlt', rfl⟩)
          exact ⟨y, hyU, hFa hlt hyFn⟩
        rwa [(hFc N).closure_eq] at hcl'
      have hx : x ∈ ⋂ i, F i := mem_iInter.2 hmem
      rw [hFe] at hx
      exact absurd hx (Set.notMem_empty x)
    -- separate `A` and `B` by disjoint open sets `U ⊇ A`, `V ⊇ B`
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := h.2
      (closure (⋃ n, F n ×ˢ ({aEmb.{u} n} : Set (ASpace Cardinal.aleph0.{u}))))
      {p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0_I5_2_9.{u}} isClosed_closure
      (isClosed_right_none X) hdisj
    refine ⟨fun n => (fun x : X => (x, aEmb.{u} n)) ⁻¹' U, fun n => hU.preimage (by fun_prop),
      ?_, ?_⟩
    · intro n x hx
      exact hAU (subset_closure (mem_iUnion.2 ⟨n, mk_mem_prod hx (mem_singleton _)⟩))
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      have hcl : ∀ n, (x, aEmb.{u} n) ∈ closure U := fun n =>
        (show Continuous fun y : X => (y, aEmb.{u} n) by fun_prop).closure_preimage_subset U
          (mem_iInter.1 hx n)
      have hlim : Filter.Tendsto (fun n : ℕ => (x, aEmb.{u} n)) Filter.atTop
          (𝓝 (x, x0_I5_2_9.{u})) :=
        tendsto_const_nhds.prodMk_nhds tendsto_aEmb
      have h0 : (x, x0_I5_2_9.{u}) ∈ closure U :=
        isClosed_closure.mem_of_tendsto hlim (Filter.Eventually.of_forall hcl)
      have h1 : (x, x0_I5_2_9.{u}) ∈ V :=
        hBV (show (x, x0_I5_2_9.{u}) ∈
          {p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0_I5_2_9.{u}} from rfl)
      exact Set.disjoint_left.1 (Disjoint.closure_left (disjoint_iff_inter_eq_empty.2 hUV) hV)
        h0 h1
  exact ((countablyParacompact_tfae (X := X)).out 4 1).1 h4

end Engelking

end I5_2_9

section I5_3_1

open Set Topology
namespace Engelking

universe u

/-- Helper: if `c` is a nonempty chain of subfamilies (index sets) such that each member of `c` still
covers `X`, then the intersection of `c` still covers `X`. This is where point-finiteness is used: for a
fixed point `x`, only the finitely many indices `s` with `x ∈ A s` matter, and a finite chain of nonempty
subsets has a least member. -/
private theorem pointFinite_chain_inter_covers {X : Type u} [TopologicalSpace X] {S : Type*}
    {A : S → Set X} (hpf : PointFinite A) (c : Set (Set S)) (hc : IsChain (· ⊆ ·) c)
    (hne : c.Nonempty) (hcov : ∀ T ∈ c, ∀ x : X, ∃ s ∈ T, x ∈ A s) (x : X) :
    ∃ s ∈ ⋂₀ c, x ∈ A s := by
  set F : Set S := {s | x ∈ A s} with hFdef
  have hF : F.Finite := hpf x
  set 𝒢 : Set (Set S) := (fun T => F ∩ T) '' c with h𝒢
  have hG : 𝒢.Finite := hF.powerset.subset (by
    rintro _ ⟨T, -, rfl⟩
    exact mem_powerset inter_subset_left)
  have hGne : 𝒢.Nonempty := hne.image _
  obtain ⟨M, hM⟩ := hG.isPWO.exists_minimal hGne
  obtain ⟨T₀, hT₀, rfl⟩ := hM.1
  have hmin : ∀ T ∈ c, F ∩ T₀ ⊆ F ∩ T := by
    intro T hT
    rcases hc.total hT₀ hT with h | h
    · exact inter_subset_inter_right _ h
    · exact hM.2 ⟨T, hT, rfl⟩ (inter_subset_inter_right _ h)
  obtain ⟨s, hsT₀, hxs⟩ := hcov T₀ hT₀ x
  have hs : s ∈ F ∩ T₀ := ⟨hxs, hsT₀⟩
  exact ⟨s, mem_sInter.2 fun T hT => (hmin T hT hs).2, hxs⟩

/-- Engelking 5.3.1. Every point-finite cover `{A_s}_{s ∈ S}` of a space `X` has an irreducible subcover:
there is a subset `S₁ ⊆ S` such that the subfamily `{A_s}_{s ∈ S₁}` is an irreducible cover of `X`.
Irreducibility (`IsIrreducibleCover`) includes the requirement that the subfamily covers `X`. -/
theorem exists_isIrreducibleCover_subfamily_of_pointFinite {X : Type u} [TopologicalSpace X]
    {S : Type*} (A : S → Set X) (hcov : IsCover A) (hpf : PointFinite A) :
    ∃ S₁ : Set S, IsIrreducibleCover (fun s : S₁ => A s) := by
  -- The family of index sets that still cover `X`; a minimal member gives an irreducible subcover.
  set 𝒞 : Set (Set S) := {T | ∀ x : X, ∃ s ∈ T, x ∈ A s} with h𝒞
  have huniv : (univ : Set S) ∈ 𝒞 := by
    intro x
    have hx : x ∈ ⋃ s, A s := by rw [hcov]; exact mem_univ x
    obtain ⟨s, hxs⟩ := mem_iUnion.1 hx
    exact ⟨s, mem_univ s, hxs⟩
  obtain ⟨T, -, hT⟩ := zorn_superset_nonempty 𝒞
    (fun c hcS hc hne => ⟨⋂₀ c, fun x => pointFinite_chain_inter_covers hpf c hc hne
      (fun T hT => hcS hT) x, fun T hT => sInter_subset_of_mem hT⟩) univ huniv
  have hTmem : ∀ x : X, ∃ s ∈ T, x ∈ A s := hT.1
  refine ⟨T, ?_, ?_⟩
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨s, hs, hxs⟩ := hTmem x
    exact mem_iUnion.2 ⟨⟨s, hs⟩, hxs⟩
  · intro S₀ hS₀ hcontra
    have hT₀mem : ∀ x : X, ∃ s ∈ Subtype.val '' S₀, x ∈ A s := by
      intro x
      have hx : x ∈ ⋃ s ∈ S₀, A s := by rw [hcontra]; exact mem_univ x
      obtain ⟨s, hsS₀, hxs⟩ := mem_iUnion₂.1 hx
      exact ⟨s, mem_image_of_mem _ hsS₀, hxs⟩
    have hT₀sub : Subtype.val '' S₀ ⊆ T := by
      rintro _ ⟨s, -, rfl⟩
      exact s.2
    have hTle : T ⊆ Subtype.val '' S₀ := hT.2 hT₀mem hT₀sub
    apply hS₀
    refine eq_univ_of_forall fun s => ?_
    obtain ⟨t, ht, heq⟩ := hTle s.2
    have : t = s := Subtype.ext heq
    rw [← this]
    exact ht

end Engelking

end I5_3_1

section I5_3_10

open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary notions: meeting, chains and classes of a family of sets -/

section Aux

variable {X : Type u}

/-- Two members of a family `𝒜` that meet. -/
private abbrev meetRel (𝒜 : Set (Set X)) (E F : Set X) : Prop :=
  E ∈ 𝒜 ∧ F ∈ 𝒜 ∧ (E ∩ F).Nonempty

/-- The class of `G` in `𝒜`: the members reachable from `G` by a chain of meeting steps. -/
private abbrev compOf (𝒜 : Set (Set X)) (G : Set X) : Set (Set X) :=
  {E | E ∈ 𝒜 ∧ Relation.ReflTransGen (meetRel 𝒜) G E}

private lemma meetRel_symm {𝒜 : Set (Set X)} {E F : Set X} (h : meetRel 𝒜 E F) :
    meetRel 𝒜 F E :=
  ⟨h.2.1, h.1, by rw [Set.inter_comm]; exact h.2.2⟩

private lemma rtg_symm {𝒜 : Set (Set X)} {E F : Set X}
    (h : Relation.ReflTransGen (meetRel 𝒜) E F) : Relation.ReflTransGen (meetRel 𝒜) F E := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ hbc ih => exact Relation.ReflTransGen.head (meetRel_symm hbc) ih

private lemma compOf_eq_of_rtg {𝒜 : Set (Set X)} {G E : Set X}
    (h : Relation.ReflTransGen (meetRel 𝒜) G E) : compOf 𝒜 E = compOf 𝒜 G := by
  ext F
  exact ⟨fun hF => ⟨hF.1, h.trans hF.2⟩, fun hF => ⟨hF.1, (rtg_symm h).trans hF.2⟩⟩

private lemma compOf_mem_self {𝒜 : Set (Set X)} {G : Set X} (hG : G ∈ 𝒜) : G ∈ compOf 𝒜 G :=
  ⟨hG, Relation.ReflTransGen.refl⟩

private lemma compOf_eq_of_inter {𝒜 : Set (Set X)} {G H : Set X} {x : X}
    (hx1 : x ∈ ⋃₀ compOf 𝒜 G) (hx2 : x ∈ ⋃₀ compOf 𝒜 H) : compOf 𝒜 G = compOf 𝒜 H := by
  obtain ⟨E, hE, hxE⟩ := hx1
  obtain ⟨F, hF, hxF⟩ := hx2
  have hEF : meetRel 𝒜 E F := ⟨hE.1, hF.1, ⟨x, hxE, hxF⟩⟩
  exact (compOf_eq_of_rtg (hE.2.tail hEF)).symm.trans (compOf_eq_of_rtg hF.2)

private lemma rtg_restrict {𝒜 : Set (Set X)} {G A B : Set X} (hA : A ∈ compOf 𝒜 G)
    (h : Relation.ReflTransGen (meetRel 𝒜) A B) :
    Relation.ReflTransGen (meetRel (compOf 𝒜 G)) A B := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | @tail b c hab hbc ih =>
    have hb : b ∈ compOf 𝒜 G := ⟨hbc.1, hA.2.trans hab⟩
    have hc : c ∈ compOf 𝒜 G := ⟨hbc.2.1, hA.2.trans (hab.tail hbc)⟩
    exact Relation.ReflTransGen.tail ih ⟨hb, hc, hbc.2.2⟩

private lemma isChainFromTo_of_rtg {𝒟 : Set (Set X)} {A B : Set X} (hA : A ∈ 𝒟)
    (h : Relation.ReflTransGen (meetRel 𝒟) A B) : IsChainFromTo 𝒟 A B := by
  induction h with
  | refl => exact isChainFromTo_self hA
  | @tail b c _ hbc ih =>
    obtain ⟨l, hmem, hhead, hlast, hch⟩ := ih
    refine ⟨l ++ [c], ?_, ?_, ?_, ?_⟩
    · intro D hD
      rcases List.mem_append.1 hD with hD | hD
      · exact hmem D hD
      · rw [List.mem_singleton.1 hD]
        exact hbc.2.1
    · cases l with
      | nil => simp at hhead
      | cons x xs => simpa using hhead
    · simp
    · rw [List.isChain_append]
      refine ⟨hch, List.isChain_singleton _, ?_⟩
      intro x hx y hy
      rw [hlast] at hx
      obtain rfl : b = x := by simpa using hx
      obtain rfl : c = y := by simpa using hy
      exact hbc.2.2

private lemma isConnectedFamily_compOf {𝒜 : Set (Set X)} {G : Set X} :
    IsConnectedFamily (compOf 𝒜 G) := by
  unfold IsConnectedFamily
  intro A hA B hB
  exact isChainFromTo_of_rtg hA (rtg_restrict hA ((rtg_symm hA.2).trans hB.2))

private lemma isStarCountableSet_mono {𝒜 𝒟 : Set (Set X)} (h : IsStarCountableSet 𝒜)
    (hsub : 𝒟 ⊆ 𝒜) : IsStarCountableSet 𝒟 := by
  unfold IsStarCountableSet IsStarCountable at h ⊢
  intro D0
  have hinj : Function.Injective (fun E : ↥𝒟 => (⟨E.1, hsub E.2⟩ : ↥𝒜)) :=
    fun a b hab => Subtype.ext (congrArg (fun z : ↥𝒜 => z.1) hab)
  exact Set.Countable.mono (fun E hE => hE) ((h ⟨D0.1, hsub D0.2⟩).preimage hinj)

private lemma countable_compOf {𝒜 : Set (Set X)} (hstar : IsStarCountableSet 𝒜) (G : Set X) :
    (compOf 𝒜 G).Countable :=
  countable_of_isConnectedFamily_of_isStarCountableSet _ isConnectedFamily_compOf
    (isStarCountableSet_mono hstar fun _ hE => hE.1)

private lemma isStarCountableSet_range {S : Type u} {B : S → Set X} (h : IsStarCountable B) :
    IsStarCountableSet (range B) := by
  unfold IsStarCountableSet IsStarCountable
  unfold IsStarCountable at h
  intro D0
  obtain ⟨t0, ht0⟩ := D0.2
  refine Set.Countable.mono ?_ (((h t0)).image (fun t => (⟨B t, t, rfl⟩ : ↥(range B))))
  intro E hE
  obtain ⟨t, ht⟩ := E.2
  refine ⟨t, ?_, Subtype.ext ht⟩
  show (B t ∩ B t0).Nonempty
  rw [ht, ht0]
  exact hE

private lemma sUnion_eq_iUnion_sub {𝒟 : Set (Set X)} : ⋃₀ 𝒟 = ⋃ E : ↥𝒟, E.1 := by
  ext x
  constructor
  · rintro ⟨E, hE, hx⟩
    exact Set.mem_iUnion.2 ⟨⟨E, hE⟩, hx⟩
  · intro hx
    obtain ⟨E, hx⟩ := Set.mem_iUnion.1 hx
    exact ⟨E.1, E.2, hx⟩

private lemma compl_sUnion_compOf {𝒜 : Set (Set X)} (hcov : ⋃₀ 𝒜 = univ) (G : Set X) :
    (⋃₀ compOf 𝒜 G)ᶜ = ⋃₀ (𝒜 \ compOf 𝒜 G) := by
  ext x
  constructor
  · intro hx
    have hx' : x ∈ ⋃₀ 𝒜 := by rw [hcov]; exact Set.mem_univ x
    obtain ⟨E, hE, hxE⟩ := hx'
    exact ⟨E, ⟨hE, fun hEc => hx ⟨E, hEc, hxE⟩⟩, hxE⟩
  · rintro ⟨E, ⟨hE, hEc⟩, hxE⟩ hx
    obtain ⟨F, hF, hxF⟩ := hx
    have heq := compOf_eq_of_inter (G := E) (H := G) (x := x) ⟨E, compOf_mem_self hE, hxE⟩
      ⟨F, hF, hxF⟩
    have hEmem := compOf_mem_self hE
    rw [heq] at hEmem
    exact hEc hEmem

private lemma isOpen_sUnion_compOf {X : Type u} [TopologicalSpace X] {𝒜 : Set (Set X)}
    (hopen : ∀ E ∈ 𝒜, IsOpen E) (G : Set X) : IsOpen (⋃₀ compOf 𝒜 G) :=
  isOpen_sUnion fun _ hE => hopen _ hE.1

private lemma isClosed_sUnion_locallyFinite {X : Type u} [TopologicalSpace X] {S : Type u}
    {F : S → Set X} (hlf : LocallyFiniteFamily F) (hcl : ∀ s, IsClosed (F s))
    (𝒟 : Set (Set X)) (h𝒟 : 𝒟 ⊆ range F) : IsClosed (⋃₀ 𝒟) := by
  have hlf' : LocallyFiniteFamily (fun E : ↥𝒟 => E.1) := by
    intro x
    obtain ⟨U, hU, hfin⟩ := hlf x
    refine ⟨U, hU, Set.Finite.of_finite_image ?_ (fun a _ b _ hab => Subtype.ext hab)⟩
    refine (hfin.image F).subset ?_
    rintro _ ⟨E, hE, rfl⟩
    obtain ⟨s, hs⟩ := h𝒟 E.2
    exact ⟨s, show (U ∩ F s).Nonempty by rw [hs]; exact hE, hs⟩
  have hcl' : ∀ E : ↥𝒟, IsClosed E.1 := fun E => by
    obtain ⟨s, hs⟩ := h𝒟 E.2
    rw [← hs]
    exact hcl s
  rw [sUnion_eq_iUnion_sub]
  exact (locallyFiniteFamily_iff.1 hlf').isClosed_iUnion hcl'

end Aux

/-! ### Statements of the four implications -/

section Statements

variable (X : Type u) [TopologicalSpace X]

/-- The first refinement condition (closed, locally finite, star-finite). -/
private abbrev PropP1 : Prop :=
  ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsClosedCover B ∧ IsRefinement B A ∧
      LocallyFiniteFamily B ∧ IsStarFinite B

/-- The second refinement condition (closed, locally finite, star-countable). -/
private abbrev PropP2 : Prop :=
  ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsClosedCover B ∧ IsRefinement B A ∧
      LocallyFiniteFamily B ∧ IsStarCountable B

/-- The third refinement condition (open, star-countable). -/
private abbrev PropP3 : Prop :=
  ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarCountable B

end Statements

/-! ### Star-finite refinements, from closed to open -/

section Main

variable {X : Type u} [TopologicalSpace X]

/-- A star-finite open cover of a space in which every open cover is refined by one is locally
finite; the space is then paracompact (5.1.11). -/
private lemma isParacompact_of_sp (hX : IsRegularSpace X) (h : IsStronglyParacompact X) :
    IsParacompact X := by
  have h3 : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsCover B ∧ IsRefinement B A ∧ LocallyFiniteFamily B := by
    intro S A hA
    obtain ⟨T, B, hBo, hBr, hBs⟩ := h.2 S A hA
    exact ⟨T, B, hBo.1, hBr, IsStarFinite.locallyFiniteFamily_of_isOpenCover hBo hBs⟩
  have hiff := (tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite
    hX).out 3 1
  exact hiff.mp h3

private lemma isNormalSpace_of_isParacompact_I5_3_10 (h : IsParacompact X) : IsNormalSpace X := by
  obtain ⟨h2, hp⟩ := isParacompact_iff.1 h
  have : T2Space X := h2
  have : ParacompactSpace X := hp
  exact isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

private lemma P1_of_SP (hX : IsRegularSpace X) (h : IsStronglyParacompact X) : PropP1 X := by
  intro S A hA
  have hN : IsNormalSpace X := isNormalSpace_of_isParacompact_I5_3_10 (isParacompact_of_sp hX h)
  obtain ⟨T, B, hBo, hBr, hBs⟩ := h.2 S A hA
  obtain ⟨V, hVo, hVcl⟩ :=
    exists_isOpenCover_closure_subset_of_pointFinite hN B hBo hBs.pointFinite
  have hLFB : LocallyFiniteFamily B := IsStarFinite.locallyFiniteFamily_of_isOpenCover hBo hBs
  refine ⟨T, fun t => closure (V t), ⟨?_, fun t => isClosed_closure⟩, ?_, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ t, V t := by rw [hVo.1]; exact Set.mem_univ x
    obtain ⟨t, hxt⟩ := Set.mem_iUnion.1 hx
    exact Set.mem_iUnion.2 ⟨t, subset_closure hxt⟩
  · intro t
    obtain ⟨s, hs⟩ := hBr t
    exact ⟨s, (hVcl t).trans hs⟩
  · intro x
    obtain ⟨U, hU, hfin⟩ := hLFB x
    refine ⟨U, hU, hfin.subset fun t ht => ?_⟩
    obtain ⟨y, hy1, hy2⟩ := ht
    exact ⟨y, hy1, hVcl t hy2⟩
  · unfold IsStarFinite
    intro t0
    refine (hBs t0).subset fun t ht => ?_
    obtain ⟨y, hy1, hy2⟩ := ht
    exact ⟨y, hVcl t hy1, hVcl t0 hy2⟩

private lemma P2_of_P1 (h : PropP1 X) : PropP2 X := by
  intro S A hA
  obtain ⟨T, B, hBc, hBr, hBl, hBs⟩ := h S A hA
  refine ⟨T, B, hBc, hBr, hBl, ?_⟩
  unfold IsStarCountable
  exact fun s0 => (hBs s0).countable

end Main

/-! ### From star-countable closed refinements to star-countable open refinements (iii to iv) -/

section IIIToIV

variable {X : Type u} [TopologicalSpace X]

/-- Engelking's book argument: the components of a closed, locally finite, star-countable
refinement are clopen; each component gets one open piece inside a member of the cover. -/
private lemma iii_to_iv {S T : Type u} (U : S → Set X) (hU : IsOpenCover U)
    (F : T → Set X) (hF : IsClosedCover F) (hR : IsRefinement F U)
    (hlf : LocallyFiniteFamily F) (hstar : IsStarCountable F) :
    ∃ (T' : Type u) (B : T' → Set X), IsOpenCover B ∧ IsRefinement B U ∧ IsStarCountable B := by
  have hcov : ⋃₀ range F = univ := by rw [Set.sUnion_range]; exact hF.1
  have hst : IsStarCountableSet (range F) := isStarCountableSet_range hstar
  have hR' : ∀ t, ∃ s, F t ⊆ U s := hR
  choose σ hσ using hR'
  let tG : ↥(range F) → T := fun G => Classical.choose G.2
  have htG : ∀ G : ↥(range F), F (tG G) = G.1 := fun G => Classical.choose_spec G.2
  have hopen : ∀ G : Set X, IsOpen (⋃₀ compOf (range F) G) := by
    intro G
    refine isClosed_compl_iff.1 ?_
    rw [compl_sUnion_compOf hcov G]
    exact isClosed_sUnion_locallyFinite hlf (fun s => hF.2 s) _ (fun E hE => hE.1)
  refine ⟨↥(range F), fun G => (⋃₀ compOf (range F) G.1) ∩ U (σ (tG G)), ⟨?_, ?_⟩, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ t, F t := by rw [hF.1]; exact Set.mem_univ x
    obtain ⟨t, hxt⟩ := Set.mem_iUnion.1 hx
    have hG : F t ∈ range F := ⟨t, rfl⟩
    have hxG : x ∈ F (tG ⟨F t, hG⟩) := by rw [htG]; exact hxt
    exact Set.mem_iUnion.2 ⟨⟨F t, hG⟩, ⟨⟨F t, compOf_mem_self hG, hxt⟩, hσ _ hxG⟩⟩
  · intro G
    exact (hopen G.1).inter (hU.2 _)
  · exact fun G => ⟨σ (tG G), fun x hx => hx.2⟩
  · unfold IsStarCountable
    intro G0
    refine Set.Countable.mono ?_ ((countable_compOf hst G0.1).preimage Subtype.val_injective)
    intro G hG
    obtain ⟨x, hx1, hx2⟩ := hG
    have hx1' : x ∈ ⋃₀ compOf (range F) G.1 := hx1.1
    have hx2' : x ∈ ⋃₀ compOf (range F) G0.1 := hx2.1
    have heq : compOf (range F) G.1 = compOf (range F) G0.1 :=
      compOf_eq_of_inter hx1' hx2'
    show G.1 ∈ compOf (range F) G0.1
    rw [← heq]
    exact compOf_mem_self G.2

end IIIToIV

private lemma P3_of_P2 {X : Type u} [TopologicalSpace X] (h : PropP2 X) : PropP3 X := by
  intro S A hA
  obtain ⟨T, B, hBc, hBr, hBl, hBs⟩ := h S A hA
  exact iii_to_iv A hA B hBc hBr hBl hBs

/-! ### From open star-countable refinements back to strong paracompactness (iv to i) -/

section IVToI

variable {X : Type u} [TopologicalSpace X]

/-- Given a countable family `ℱ` of open sets whose union `C` is clopen, and `X` countably
paracompact and normal, the union `C` has an open star-finite refinement by sets each lying in some
member of `ℱ`. -/
private lemma exists_starFinite_refinement_of_clopen (hN : IsNormalSpace X)
    (hcp : IsCountablyParacompact X) (ℱ : Set (Set X)) (hℱc : ℱ.Countable)
    (hℱo : ∀ E ∈ ℱ, IsOpen E) (hO : IsOpen (⋃₀ ℱ)) (hC : IsClosed (⋃₀ ℱ)) :
    ∃ (T : Type u) (B : T → Set X), (∀ t, IsOpen (B t)) ∧ (⋃ t, B t) = ⋃₀ ℱ ∧
      (∀ t, ∃ E ∈ ℱ, B t ⊆ E) ∧ IsStarFinite B := by
  have : Countable ↥ℱ := hℱc.to_subtype
  let A : Option ↥ℱ → Set X := fun o => o.elim (⋃₀ ℱ)ᶜ (fun E => E.1)
  have hAcov : IsOpenCover A := by
    refine ⟨Set.eq_univ_of_forall fun x => ?_, fun o => ?_⟩
    · by_cases hx : x ∈ ⋃₀ ℱ
      · obtain ⟨E, hE, hxE⟩ := hx
        exact Set.mem_iUnion.2 ⟨some ⟨E, hE⟩, hxE⟩
      · exact Set.mem_iUnion.2 ⟨none, hx⟩
    · cases o with
      | none => exact isOpen_compl_iff.2 hC
      | some E => exact hℱo E.1 E.2
  have hcpiff := (countablyParacompact_tfae_of_isNormalSpace hN).out 1 2
  obtain ⟨T, B, hBo, hBr, hBs⟩ := hcpiff.mp hcp (Option ↥ℱ) inferInstance A hAcov
  refine ⟨{t : T // (B t ∩ ⋃₀ ℱ).Nonempty}, fun t => B t.1 ∩ ⋃₀ ℱ,
    fun t => (hBo.2 t.1).inter hO, ?_, ?_, ?_⟩
  · ext x
    constructor
    · intro hx'
      obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx'
      exact ht.2
    · intro hx
      have hx' : x ∈ ⋃ t, B t := by rw [hBo.1]; exact Set.mem_univ x
      obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx'
      exact Set.mem_iUnion.2 ⟨⟨t, ⟨x, ht, hx⟩⟩, ⟨ht, hx⟩⟩
  · intro t
    obtain ⟨s, hs⟩ := hBr t.1
    cases s with
    | none =>
      exfalso
      obtain ⟨x, hx1, hx2⟩ := t.2
      have hx3 : x ∈ (⋃₀ ℱ)ᶜ := hs hx1
      exact hx3 hx2
    | some E => exact ⟨E.1, E.2, fun x hx => hs hx.1⟩
  · unfold IsStarFinite
    intro t0
    have hfin : ((Subtype.val : {t : T // (B t ∩ ⋃₀ ℱ).Nonempty} → T) ⁻¹'
        {s : T | (B s ∩ B t0.1).Nonempty}).Finite :=
      Set.Finite.preimage (fun a _ b _ hab => Subtype.ext hab) (hBs t0.1)
    refine hfin.subset ?_
    intro t ht
    obtain ⟨x, hx1, hx2⟩ := ht
    exact ⟨x, hx1.1, hx2.1⟩

end IVToI

/-! ### Assembling the equivalences -/

section Final

variable {X : Type u} [TopologicalSpace X]

private lemma isClosed_sUnion_compOf {𝒜 : Set (Set X)} (hopen : ∀ E ∈ 𝒜, IsOpen E)
    (hcov : ⋃₀ 𝒜 = univ) (G : Set X) : IsClosed (⋃₀ compOf 𝒜 G) :=
  isOpen_compl_iff.1 (by
    rw [compl_sUnion_compOf hcov G]
    exact isOpen_sUnion fun _ hE => hopen _ hE.1)

/-- Open star-countable refinements give σ-locally finite open refinements, hence paracompactness
(via 5.1.11). The members of a component are separated by an injective enumeration `g`. -/
private lemma isParacompact_of_iv (hX : IsRegularSpace X)
    (hiv : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarCountable B) :
    IsParacompact X := by
  classical
  have key : ∀ K : Set (Set X), ∃ g : Set X → ℕ, K.Countable → Set.InjOn g K := by
    intro K
    by_cases hK : K.Countable
    · have : Countable K := hK.to_subtype
      obtain ⟨f, hf⟩ := Countable.exists_injective_nat K
      refine ⟨fun x => if h : x ∈ K then f ⟨x, h⟩ else 0, fun _ => ?_⟩
      intro x hx y hy hxy
      have hx' : (if h : x ∈ K then f ⟨x, h⟩ else 0) = f ⟨x, hx⟩ := by simp [hx]
      have hy' : (if h : y ∈ K then f ⟨y, h⟩ else 0) = f ⟨y, hy⟩ := by simp [hy]
      exact congrArg Subtype.val (hf (hx'.symm.trans (hxy.trans hy')))
    · exact ⟨fun _ => 0, fun h => absurd h hK⟩
  choose g hg using key
  have hσ : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧
        IsSigmaLocallyFiniteFamily B := by
    intro S A hA
    obtain ⟨T, V, hVo, hVr, hVs⟩ := hiv S A hA
    have hstar : IsStarCountableSet (range V) := isStarCountableSet_range hVs
    have hcov : ⋃₀ range V = univ := by rw [Set.sUnion_range]; exact hVo.1
    let n : ↥(range V) → ℕ := fun E => g (compOf (range V) E.1) E.1
    have hcovB : (⋃ E : ↥(range V), E.1) = univ := by
      rw [← sUnion_eq_iUnion_sub]
      exact hcov
    refine ⟨↥(range V), fun E => E.1, ⟨hcovB, ?_⟩, ?_, ?_⟩
    · intro E
      obtain ⟨t, ht⟩ := E.2
      show IsOpen E.1
      rw [← ht]
      exact hVo.2 t
    · intro E
      obtain ⟨t, ht⟩ := E.2
      obtain ⟨s, hs⟩ := hVr t
      refine ⟨s, ?_⟩
      show E.1 ⊆ A s
      rw [← ht]
      exact hs
    · unfold IsSigmaLocallyFiniteFamily
      refine ⟨fun k => {E | n E = k}, fun k => ?_, fun E => ⟨n E, rfl⟩⟩
      intro x
      have hxU : x ∈ ⋃₀ range V := by
        rw [hcov]
        exact Set.mem_univ x
      obtain ⟨W, ⟨t0, rfl⟩, hxW⟩ := hxU
      refine ⟨V t0, ⟨hVo.2 t0, hxW⟩, Set.Subsingleton.finite ?_⟩
      intro s1 hs1 s2 hs2
      have h1 : (V t0 ∩ s1.1.1).Nonempty := hs1
      have h2 : (V t0 ∩ s2.1.1).Nonempty := hs2
      have hE1 : s1.1.1 ∈ compOf (range V) (V t0) :=
        ⟨s1.1.2, Relation.ReflTransGen.single ⟨⟨t0, rfl⟩, s1.1.2, h1⟩⟩
      have hE2 : s2.1.1 ∈ compOf (range V) (V t0) :=
        ⟨s2.1.2, Relation.ReflTransGen.single ⟨⟨t0, rfl⟩, s2.1.2, h2⟩⟩
      have hc1 : compOf (range V) s1.1.1 = compOf (range V) (V t0) :=
        compOf_eq_of_rtg (Relation.ReflTransGen.single ⟨⟨t0, rfl⟩, s1.1.2, h1⟩)
      have hc2 : compOf (range V) s2.1.1 = compOf (range V) (V t0) :=
        compOf_eq_of_rtg (Relation.ReflTransGen.single ⟨⟨t0, rfl⟩, s2.1.2, h2⟩)
      have hn1 : g (compOf (range V) s1.1.1) s1.1.1 = k := s1.2
      have hn2 : g (compOf (range V) s2.1.1) s2.1.1 = k := s2.2
      rw [hc1] at hn1
      rw [hc2] at hn2
      have hKc : (compOf (range V) (V t0)).Countable := countable_compOf hstar (V t0)
      have heq : s1.1.1 = s2.1.1 := hg _ hKc hE1 hE2 (hn1.trans hn2.symm)
      exact Subtype.ext (Subtype.ext heq)
  have hiff := (tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite
    hX).out 2 1
  exact hiff.mp hσ

/-- Given paracompactness, open star-countable refinements give open star-finite refinements: each
component (a clopen set) is handled by `exists_starFinite_refinement_of_clopen`, and different
components are disjoint. -/
private lemma starFinite_of_iv (hpara : IsParacompact X)
    (hiv : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarCountable B) :
    ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarFinite B := by
  intro S A hA
  obtain ⟨T, V, hVo, hVr, hVs⟩ := hiv S A hA
  have hN : IsNormalSpace X := isNormalSpace_of_isParacompact_I5_3_10 hpara
  have hcp : IsCountablyParacompact X := hpara.isCountablyParacompact
  have hstar : IsStarCountableSet (range V) := isStarCountableSet_range hVs
  have hcov : ⋃₀ range V = univ := by rw [Set.sUnion_range]; exact hVo.1
  have hopen : ∀ E ∈ range V, IsOpen E := by
    rintro E ⟨t, rfl⟩
    exact hVo.2 t
  let 𝒦 : Set (Set (Set X)) := {K | ∃ G ∈ range V, K = compOf (range V) G}
  have hcls : ∀ K K' : ↥𝒦, ∀ x : X, x ∈ ⋃₀ K.1 → x ∈ ⋃₀ K'.1 → K = K' := by
    intro K K' x hx hx'
    obtain ⟨G, _, hKG⟩ := K.2
    obtain ⟨G', _, hK'G'⟩ := K'.2
    apply Subtype.ext
    rw [hKG, hK'G']
    rw [hKG] at hx
    rw [hK'G'] at hx'
    exact compOf_eq_of_inter hx hx'
  have hL : ∀ K : ↥𝒦, ∃ (T' : Type u) (B' : T' → Set X), (∀ t, IsOpen (B' t)) ∧
      (⋃ t, B' t) = ⋃₀ K.1 ∧ (∀ t, ∃ E ∈ K.1, B' t ⊆ E) ∧ IsStarFinite B' := by
    intro K
    obtain ⟨G, _, hKG⟩ := K.2
    rw [hKG]
    exact exists_starFinite_refinement_of_clopen hN hcp (compOf (range V) G)
      (countable_compOf hstar G) (fun E hE => hopen E hE.1)
      (isOpen_sUnion_compOf hopen G) (isClosed_sUnion_compOf hopen hcov G)
  choose T' B' hB' using hL
  refine ⟨Σ K : ↥𝒦, T' K, fun p => B' p.1 p.2, ⟨?_, fun p => (hB' p.1).1 p.2⟩, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ t, V t := by
      rw [hVo.1]
      exact Set.mem_univ x
    obtain ⟨t, hxt⟩ := Set.mem_iUnion.1 hx
    let K0 : ↥𝒦 := ⟨compOf (range V) (V t), ⟨V t, ⟨t, rfl⟩, rfl⟩⟩
    have hxK0 : x ∈ ⋃₀ K0.1 := ⟨V t, compOf_mem_self ⟨t, rfl⟩, hxt⟩
    rw [← (hB' K0).2.1] at hxK0
    obtain ⟨t', ht'⟩ := Set.mem_iUnion.1 hxK0
    exact Set.mem_iUnion.2 ⟨⟨K0, t'⟩, ht'⟩
  · intro p
    obtain ⟨E, hE, hsub⟩ := (hB' p.1).2.2.1 p.2
    have hEV : E ∈ range V := by
      obtain ⟨G, _, hKG⟩ := p.1.2
      rw [hKG] at hE
      exact hE.1
    obtain ⟨t', rfl⟩ := hEV
    obtain ⟨s, hs⟩ := hVr t'
    exact ⟨s, hsub.trans hs⟩
  · unfold IsStarFinite
    rintro ⟨K0, t0⟩
    have hf := (hB' K0).2.2.2 t0
    refine (hf.image (Sigma.mk K0)).subset ?_
    rintro ⟨K, t⟩ ⟨x, hx1, hx2⟩
    have hxK : x ∈ ⋃₀ K.1 := by
      rw [← (hB' K).2.1]
      exact Set.mem_iUnion.2 ⟨t, hx1⟩
    have hxK0 : x ∈ ⋃₀ K0.1 := by
      rw [← (hB' K0).2.1]
      exact Set.mem_iUnion.2 ⟨t0, hx2⟩
    obtain rfl := hcls K K0 x hxK hxK0
    exact ⟨t, ⟨x, hx1, hx2⟩, rfl⟩

private lemma SP_of_P3 (hX : IsRegularSpace X) (h : PropP3 X) : IsStronglyParacompact X := by
  have hpara := isParacompact_of_iv hX h
  exact ⟨hpara.1, starFinite_of_iv hpara h⟩

end Final

/-- Engelking 5.3.10. For a regular space, strong paracompactness is equivalent to each of three
refinement conditions: closed refinements that are locally finite and star-finite, closed refinements
that are locally finite and star-countable, and open refinements that are star-countable. -/
theorem isStronglyParacompact_iff_of_isRegularSpace {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) :
    (IsStronglyParacompact X ↔
      ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsClosedCover B ∧ IsRefinement B A ∧
          LocallyFiniteFamily B ∧ IsStarFinite B) ∧
    (IsStronglyParacompact X ↔
      ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsClosedCover B ∧ IsRefinement B A ∧
          LocallyFiniteFamily B ∧ IsStarCountable B) ∧
    (IsStronglyParacompact X ↔
      ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧
          IsStarCountable B) := by
  refine ⟨⟨fun h => P1_of_SP hX h, fun h => SP_of_P3 hX (P3_of_P2 (P2_of_P1 h))⟩,
    ⟨fun h => P2_of_P1 (P1_of_SP hX h), fun h => SP_of_P3 hX (P3_of_P2 h)⟩,
    ⟨fun h => P3_of_P2 (P2_of_P1 (P1_of_SP hX h)), SP_of_P3 hX⟩⟩

end Engelking

end I5_3_10

section I5_3_11

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.11. Every Lindelöf space is strongly paracompact. -/
theorem isStronglyParacompact_of_isLindelofSpace {X : Type u} [TopologicalSpace X]
    (h : IsLindelofSpace X) : IsStronglyParacompact X := by
  -- A Lindelöf space is regular, and every open cover has a countable subcover. The subcover,
  -- indexed by its own index set, is a star-countable open refinement, since a countable family is
  -- star-countable. Theorem 5.3.10 (iv) then gives strong paracompactness.
  obtain ⟨hreg, hcount⟩ := h
  refine ((isStronglyParacompact_iff_of_isRegularSpace hreg).2.2).mpr ?_
  intro S A hA
  obtain ⟨T, hTc, hT⟩ := hcount A hA
  have : Countable T := hTc.to_subtype
  refine ⟨T, fun t : T => A t, ⟨?_, fun t => hA.2 t⟩, fun t => ⟨t.1, subset_rfl⟩, ?_⟩
  · refine eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ s ∈ T, A s := by
      rw [hT]
      exact mem_univ x
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
    exact mem_iUnion.2 ⟨⟨s, hs⟩, hxs⟩
  · intro t0
    exact Set.to_countable _

end Engelking

end I5_3_11

section I5_3_2

open Set Topology Filter
namespace Engelking

universe u

/-- Helper: in an irreducible cover, every index `i` has a point lying in `W i` and in no other member. -/
private theorem exists_point_only_in {ι : Type*} {X : Type u} [TopologicalSpace X] {W : ι → Set X}
    (hirr : IsIrreducibleCover W) (i : ι) : ∃ p : X, p ∈ W i ∧ ∀ j, j ≠ i → p ∉ W j := by
  obtain ⟨hcov, hS⟩ := hirr
  have hne : ({i}ᶜ : Set ι) ≠ univ := fun h => by
    have hi : i ∈ ({i}ᶜ : Set ι) := by rw [h]; exact mem_univ i
    exact hi (mem_singleton i)
  have hnot := hS _ hne
  rw [Ne, eq_univ_iff_forall, not_forall] at hnot
  obtain ⟨p, hp⟩ := hnot
  have hnot' : ∀ j, j ≠ i → p ∉ W j := fun j hj hpj =>
    hp (mem_iUnion₂.2 ⟨j, mem_compl_singleton_iff.2 hj, hpj⟩)
  obtain ⟨k, hk⟩ := mem_iUnion.1 (show p ∈ ⋃ j, W j by rw [hcov]; exact mem_univ p)
  by_cases hki : k = i
  · subst hki
    exact ⟨p, hk, hnot'⟩
  · exact absurd hk (hnot' k hki)

/-- Helper: if `p i ∈ W i` and `p i ∉ W j` for `j ≠ i`, with the `W i` an open cover, then no point of
`{p i}` is an accumulation point of the range of `p`. -/
private theorem not_accPt_range_of_points {ι : Type*} {X : Type u} [TopologicalSpace X] [T1Space X]
    {W : ι → Set X} (hcov : IsCover W) (hW : ∀ i, IsOpen (W i)) (p : ι → X)
    (hp : ∀ i, p i ∈ W i ∧ ∀ j, j ≠ i → p i ∉ W j) (a : X) :
    ¬ AccPt a (𝓟 (range p)) := by
  obtain ⟨i, hai⟩ := mem_iUnion.1 (show a ∈ ⋃ j, W j by rw [hcov]; exact mem_univ a)
  -- a point `p j` lying in `W i` forces `j = i`
  have key : ∀ j, p j ∈ W i → j = i := fun j hj => by
    by_contra h
    exact (hp j).2 i (Ne.symm h) hj
  rw [accPt_iff_nhds]
  intro h
  by_cases hpa : a = p i
  · obtain ⟨y, ⟨hyU, hyC⟩, hya⟩ := h (W i) ((hW i).mem_nhds hai)
    obtain ⟨j, rfl⟩ := hyC
    have hji := key j hyU
    subst hji
    exact hya hpa.symm
  · have hopen : IsOpen (W i ∩ {p i}ᶜ) := (hW i).inter isOpen_compl_singleton
    have hmem : W i ∩ {p i}ᶜ ∈ 𝓝 a := hopen.mem_nhds ⟨hai, hpa⟩
    obtain ⟨y, ⟨hyU, hyC⟩, -⟩ := h _ hmem
    obtain ⟨j, rfl⟩ := hyC
    have hji := key j hyU.1
    subst hji
    exact hyU.2 rfl

/-- Engelking 5.3.2. A space that is both countably compact and weakly paracompact is compact
(in Engelking's sense, which includes the Hausdorff property). -/
theorem isCompactSpace_of_isCountablyCompactSpace_of_isWeaklyParacompact
    {X : Type u} [TopologicalSpace X]
    (hcc : IsCountablyCompactSpace X) (hwp : IsWeaklyParacompact X) :
    IsCompactSpace X := by
  classical
  obtain ⟨hT2, hwp'⟩ := hwp
  refine ⟨hT2, ?_⟩
  have : T1Space X := inferInstance
  have hcc' : CountablyCompactSpace X := (isCountablyCompactSpace_iff.1 hcc).2
  rw [compactSpace_iff_finite_subcover]
  intro S U hU hcov
  obtain ⟨T, B, hB, hR, hpf⟩ := hwp' S U ⟨hcov, hU⟩
  obtain ⟨S₁, hirr⟩ := exists_isIrreducibleCover_subfamily_of_pointFinite B hB.1 hpf
  -- the points `x_t` witnessing irreducibility
  choose p hp using fun i : S₁ => exists_point_only_in hirr i
  -- the index set `S₁` is finite
  have hfin : (S₁ : Set T).Finite := by
    by_contra hinf
    have hinfty : Infinite S₁ := Set.infinite_coe_iff.2 hinf
    have hinj : Function.Injective p := by
      intro i j hij
      by_contra hne
      have h1 := (hp i).1
      have h2 := (hp j).2 i hne
      rw [hij] at h1
      exact h2 h1
    have hCinf : (range p).Infinite := Set.infinite_range_of_injective hinj
    obtain ⟨a, -, hacc⟩ := (isCountablyCompact_univ_iff.2 hcc').exists_accPt_of_infinite
      (subset_univ _) hCinf
    exact not_accPt_range_of_points hirr.1 (fun i => hB.2 (i : T)) p hp a hacc
  have hR' : ∀ t : T, ∃ s, B t ⊆ U s := hR
  choose f hf using hR'
  have hcov' : ⋃ i : S₁, B i = univ := hirr.1
  refine ⟨hfin.toFinset.image f, ?_⟩
  refine eq_univ_of_forall fun x => ?_
  have hx : x ∈ ⋃ i : S₁, B i := by rw [hcov']; exact mem_univ x
  obtain ⟨i, hi⟩ := mem_iUnion.1 hx
  exact mem_iUnion₂.2 ⟨f i, Finset.mem_image_of_mem f (hfin.mem_toFinset.2 i.2), hf i hi⟩

end Engelking

end I5_3_2

section I5_3_4

open Set Topology
namespace Engelking

-- Helper: a neighbourhood of a real point inside any real-open set.
private theorem ex156_nbhd_small {O : Set ℝ} (hO : IsOpen O) {r : ℝ} (hr : r ∈ O) :
    ∃ j : ℕ, 0 < j ∧ ex156S r j ⊆ O := by
  obtain ⟨j, hj, hsub⟩ := ex156_small_ball hO hr
  exact ⟨j, hj, (ex156S_sub r j).trans hsub⟩

-- Helper: the basic set of `y` contains the interval around `y` intersected with the complement
-- of the reciprocals.
private theorem ex156S_contains_Ioo_inter (y : ℝ) (i : ℕ) :
    Ioo (y - 1 / (i : ℝ)) (y + 1 / (i : ℝ)) ∩ example156Zᶜ ⊆ ex156S y i := by
  rintro r ⟨hr, hrZ⟩
  unfold ex156S
  split_ifs
  · exact ⟨hr, hrZ⟩
  · exact hr

-- Helper: a real-open set is open in the space of the example.
private theorem isOpen_realOpen_X {H : Set ℝ} (hH : IsOpen H) :
    @IsOpen Example156Space _ (H : Set Example156Space) := by
  refine isOpen_iff_forall_mem_open.2 fun r hr => ?_
  obtain ⟨j, hj, hsub⟩ := ex156_nbhd_small hH hr
  exact ⟨(ex156S r j : Set Example156Space), fun z hz => hsub hz,
    ex156_isOpen_of_mem example156Nbhd_nbhdSystemAxioms ⟨j, hj, rfl⟩, ex156S_mem r hj⟩

-- Helper: the complement of the reciprocals, intersected with a real-open set, is open in the
-- space of the example.
private theorem isOpen_compl_inter_X {H : Set ℝ} (hH : IsOpen H) :
    @IsOpen Example156Space _ ((example156Zᶜ ∩ H : Set ℝ) : Set Example156Space) := by
  refine isOpen_iff_forall_mem_open.2 fun r hr => ?_
  obtain ⟨hrZ, hrH⟩ := hr
  obtain ⟨j₁, hj₁, hsub₁⟩ := ex156_nbhd_small hH hrH
  obtain ⟨j₂, hj₂, hdisj⟩ := ex156_avoid r hrZ
  have hmono1 : ex156S r (max j₁ j₂) ⊆ ex156S r j₁ := ex156S_mono hj₁ (le_max_left _ _)
  have hmono2 : ex156S r (max j₁ j₂) ⊆ ex156S r j₂ := ex156S_mono hj₂ (le_max_right _ _)
  refine ⟨(ex156S r (max j₁ j₂) : Set Example156Space), ?_,
    ex156_isOpen_of_mem example156Nbhd_nbhdSystemAxioms ⟨max j₁ j₂, lt_of_lt_of_le hj₁ (le_max_left _ _), rfl⟩,
    ex156S_mem r (lt_of_lt_of_le hj₁ (le_max_left _ _))⟩
  intro z hz
  refine ⟨fun hzZ => ?_, hsub₁ (hmono1 hz)⟩
  have h' : z ∈ ex156S r j₂ ∩ example156Z := ⟨hmono2 hz, hzZ⟩
  rw [hdisj] at h'
  exact h'

-- Helper: every open set of the example meets the complement of the reciprocals in a
-- real-open-relative set.
private theorem exists_realOpen_of_isOpen {U : Set Example156Space} (hU : IsOpen U) :
    ∃ G : Set ℝ, IsOpen G ∧ ∀ r : ℝ, r ∈ example156Zᶜ → (r ∈ U ↔ r ∈ G) := by
  refine ⟨⋃ (y : ℝ) (i : ℕ) (_ : 0 < i ∧ ex156S y i ⊆ U),
    Ioo (y - 1 / (i : ℝ)) (y + 1 / (i : ℝ)), ?_, ?_⟩
  · exact isOpen_iUnion fun y => isOpen_iUnion fun i => isOpen_iUnion fun _ => isOpen_Ioo
  intro r hrZ
  constructor
  · intro hrU
    obtain ⟨V, hV, -, hVU⟩ := (example156Nbhd_nbhdSystemAxioms.isNbhdSystem r).2 U ⟨hU, hrU⟩
    obtain ⟨i, hi, rfl⟩ := mem_example156Nbhd_iff.1 hV
    have hpos : 0 < 1 / (i : ℝ) := one_div_pos.2 (Nat.cast_pos.2 hi)
    exact mem_iUnion.2 ⟨r, mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨⟨hi, hVU⟩, ⟨by linarith, by linarith⟩⟩⟩⟩
  · intro hrG
    simp only [mem_iUnion, exists_prop] at hrG
    obtain ⟨y, i, hcond, hr⟩ := hrG
    exact hcond.2 (ex156S_contains_Ioo_inter y i ⟨hr, hrZ⟩)

private theorem mem_Ioo_min_max_of_ne {z : ℝ} (hz : z ≠ 0) :
    z ∈ Ioo (min 0 (2 * z)) (max 0 (2 * z)) := by
  rcases lt_or_gt_of_ne hz with h | h
  · exact ⟨lt_of_le_of_lt (min_le_right _ _) (by linarith), lt_of_lt_of_le h (le_max_left _ _)⟩
  · exact ⟨lt_of_le_of_lt (min_le_left _ _) h, lt_of_lt_of_le (by linarith) (le_max_right _ _)⟩

private theorem abs_facts_of_mem_Ioo_min_max {x z : ℝ}
    (h : x ∈ Ioo (min 0 (2 * z)) (max 0 (2 * z))) : 0 < |x| ∧ |x| < 2 * |z| := by
  obtain ⟨h1, h2⟩ := h
  rcases le_or_gt 0 z with hz | hz
  · rw [min_eq_left (by linarith), max_eq_right (by linarith)] at *
    have hx0 : 0 < x := h1
    rw [abs_of_pos hx0, abs_of_nonneg hz]
    exact ⟨hx0, by linarith⟩
  · rw [min_eq_right (by linarith), max_eq_left (by linarith)] at *
    have hxn : x < 0 := h2
    rw [abs_of_neg hxn, abs_of_neg hz]
    exact ⟨by linarith, by linarith⟩

private theorem example156Z_finite_abs_le {c : ℝ} (hc : 0 < c) :
    {z : ℝ | z ∈ example156Z ∧ c ≤ |z|}.Finite := by
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / c)
  have sub : {z : ℝ | z ∈ example156Z ∧ c ≤ |z|} ⊆
      (fun n : ℤ => 1 / (n : ℝ)) '' (Set.Icc (-(N : ℤ)) (N : ℤ) \ {0}) := by
    rintro z ⟨⟨n, hn0, rfl⟩, hc'⟩
    have ha : 0 < |(n : ℝ)| := abs_pos.2 (Int.cast_ne_zero.2 hn0)
    have h1 : c * |(n : ℝ)| ≤ 1 := by
      have h' : c ≤ 1 / |(n : ℝ)| := by rwa [abs_div, abs_one] at hc'
      rwa [le_div_iff₀ ha] at h'
    have h2 : |(n : ℝ)| ≤ 1 / c := by
      rw [le_div_iff₀ hc, mul_comm]
      exact h1
    have h2' : ((|n| : ℤ) : ℝ) ≤ (N : ℝ) := by
      rw [Int.cast_abs]
      linarith
    have h3 : |n| ≤ (N : ℤ) := by exact_mod_cast h2'
    obtain ⟨h4, h5⟩ := abs_le.1 h3
    exact ⟨n, ⟨⟨h4, h5⟩, hn0⟩, rfl⟩
  exact (((Set.finite_Icc _ _).sdiff).image _).subset sub

/-- Engelking 5.3.4. The space of Example 1.5.6 (`Example156Space`), which is Hausdorff but not
regular, is weakly paracompact. -/
theorem example156Space_isWeaklyParacompact : IsWeaklyParacompact Example156Space := by
  refine ⟨example156Space_t2Space, fun S U hU => ?_⟩
  have hcov : ⋃ s, U s = univ := hU.1
  -- Step 1: real-open representatives of the members of the cover, away from the reciprocals.
  have hG : ∀ s, ∃ G : Set ℝ, IsOpen G ∧ ∀ r : ℝ, r ∈ example156Zᶜ → (r ∈ U s ↔ r ∈ G) :=
    fun s => exists_realOpen_of_isOpen (hU.2 s)
  choose G hGo hGU using hG
  -- Step 2: the cover of the paracompact subspace `P = ℝ \ Z`.
  have hWo : ∀ s, IsOpen (Subtype.val ⁻¹' G s : Set (example156Zᶜ : Set ℝ)) :=
    fun s => (hGo s).preimage continuous_subtypeVal
  have hWcov : (⋃ s, (Subtype.val ⁻¹' G s : Set (example156Zᶜ : Set ℝ))) = univ := by
    refine eq_univ_of_forall fun p => ?_
    have hp : (p.1 : Example156Space) ∈ ⋃ s, U s := by rw [hcov]; exact mem_univ _
    obtain ⟨s, hs⟩ := mem_iUnion.1 hp
    exact mem_iUnion.2 ⟨s, (hGU s p.1 p.2).1 hs⟩
  -- Step 3: a locally finite refinement on the subspace (Mathlib's paracompactness).
  obtain ⟨β, t, ht_open, ht_cov, ht_lf, ht_ref⟩ :=
    ParacompactSpace.locallyFinite_refinement S
      (fun s => (Subtype.val ⁻¹' G s : Set (example156Zᶜ : Set ℝ))) hWo hWcov
  -- Real-open representatives of the refinement members.
  choose H hHo hHt using fun j => isOpen_induced_iff.1 (ht_open j)
  have hvalimg : ∀ j, Subtype.val '' t j = example156Zᶜ ∩ H j := by
    intro j
    rw [← hHt j, Subtype.image_preimage_coe]
  -- Representatives of the complement of `Z` with respect to the cover.
  have hsz' : ∀ z : ↥example156Z, ∃ s, (z.1 : Example156Space) ∈ U s := fun z =>
    mem_iUnion.1 (show (z.1 : Example156Space) ∈ ⋃ s, U s by rw [hcov]; exact mem_univ _)
  choose sz hsz using hsz'
  -- Step 4: the refinement of the whole space.
  obtain ⟨B, hBinl, hBinr⟩ : ∃ B : β ⊕ ↥example156Z → Set Example156Space,
      (∀ j, B (Sum.inl j) = ((example156Zᶜ ∩ H j : Set ℝ) : Set Example156Space)) ∧
      (∀ z : ↥example156Z, B (Sum.inr z) =
        ((Ioo (min 0 (2 * z.1)) (max 0 (2 * z.1)) : Set ℝ) : Set Example156Space) ∩ U (sz z)) :=
    ⟨fun i => Sum.elim
        (fun j => ((example156Zᶜ ∩ H j : Set ℝ) : Set Example156Space))
        (fun z => ((Ioo (min 0 (2 * z.1)) (max 0 (2 * z.1)) : Set ℝ) : Set Example156Space)
          ∩ U (sz z)) i,
      fun j => rfl, fun z => rfl⟩
  refine ⟨β ⊕ ↥example156Z, B, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- the family covers the space
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨r, rfl⟩ : ∃ r : ℝ, (r : Example156Space) = x := ⟨x, rfl⟩
    by_cases hx : r ∈ example156Z
    · have hx0 : r ≠ 0 := fun h0 => zero_not_mem_example156Z (h0 ▸ hx)
      refine mem_iUnion.2 ⟨Sum.inr ⟨r, hx⟩, ?_⟩
      rw [hBinr]
      exact ⟨mem_Ioo_min_max_of_ne hx0, hsz ⟨r, hx⟩⟩
    · have hxP : r ∈ example156Zᶜ := hx
      obtain ⟨j, hj⟩ := mem_iUnion.1 (show (⟨r, hxP⟩ : ↥(example156Zᶜ : Set ℝ)) ∈ ⋃ j, t j by
        rw [ht_cov]; exact mem_univ _)
      refine mem_iUnion.2 ⟨Sum.inl j, ?_⟩
      rw [hBinl]
      have hm : r ∈ Subtype.val '' t j := ⟨⟨r, hxP⟩, hj, rfl⟩
      rw [hvalimg j] at hm
      exact hm
  · -- every member is open
    intro i
    rcases i with j | z
    · rw [hBinl]
      exact isOpen_compl_inter_X (hHo j)
    · rw [hBinr]
      exact (isOpen_realOpen_X isOpen_Ioo).inter (hU.2 _)
  · -- refinement
    intro i
    rcases i with j | z
    · obtain ⟨s, hs⟩ := ht_ref j
      refine ⟨s, fun x hx => ?_⟩
      rw [hBinl] at hx
      have hx' : (x : ℝ) ∈ Subtype.val '' t j := by rw [hvalimg j]; exact hx
      obtain ⟨p, hp, hpx⟩ := hx'
      have hpG : p.1 ∈ G s := hs hp
      have hpU : p.1 ∈ U s := (hGU s p.1 p.2).2 hpG
      rw [← hpx]
      exact hpU
    · refine ⟨sz z, fun x hx => ?_⟩
      rw [hBinr] at hx
      exact hx.2
  · -- point-finiteness
    intro x
    obtain ⟨r, rfl⟩ : ∃ r : ℝ, (r : Example156Space) = x := ⟨x, rfl⟩
    have hF1 : {j | (r : Example156Space) ∈ B (Sum.inl j)}.Finite := by
      by_cases hx : r ∈ example156Z
      · refine Set.finite_empty.subset fun j hj => ?_
        have hj' : (r : Example156Space) ∈ B (Sum.inl j) := hj
        rw [hBinl] at hj'
        exact hj'.1 hx
      · have hxP : r ∈ example156Zᶜ := hx
        refine (ht_lf.point_finite ⟨r, hxP⟩).subset fun j hj => ?_
        have hj' : (r : Example156Space) ∈ B (Sum.inl j) := hj
        rw [hBinl] at hj'
        have hm : r ∈ Subtype.val '' t j := by rw [hvalimg j]; exact hj'
        obtain ⟨p, hp, hpx⟩ := hm
        have hpeq : p = ⟨r, hxP⟩ := Subtype.ext hpx
        rw [← hpeq]
        exact hp
    have hF2 : {z : ↥example156Z | (r : Example156Space) ∈ B (Sum.inr z)}.Finite := by
      by_cases hr0 : r = 0
      · refine Set.finite_empty.subset fun z hz => ?_
        have hz' : (r : Example156Space) ∈ B (Sum.inr z) := hz
        rw [hBinr] at hz'
        have := (abs_facts_of_mem_Ioo_min_max (x := r) hz'.1).1
        rw [hr0, abs_zero] at this
        exact absurd this (lt_irrefl 0)
      · have hc : 0 < |r| / 2 := half_pos (abs_pos.2 hr0)
        refine ((example156Z_finite_abs_le hc).preimage
          (Subtype.val_injective.injOn)).subset fun z hz => ?_
        have hz' : (r : Example156Space) ∈ B (Sum.inr z) := hz
        rw [hBinr] at hz'
        have hfacts := abs_facts_of_mem_Ioo_min_max (x := r) hz'.1
        exact ⟨z.2, by linarith [hfacts.2]⟩
    refine ((hF1.image Sum.inl).union (hF2.image Sum.inr)).subset fun i hi => ?_
    rcases i with j | z
    · exact Or.inl ⟨j, hi, rfl⟩
    · exact Or.inr ⟨z, hi, rfl⟩

end Engelking

end I5_3_4

section I5_3_D_remark_weakly_normal_countably_paracompact

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-weakly-normal-countably-paracompact (cited: Theorem 5.2.6). Every weakly
paracompact normal space is countably paracompact. -/
def Cited.weaklyParacompact_normal_countablyParacompact : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsWeaklyParacompact X → IsNormalSpace X →
    IsCountablyParacompact X

/-- Engelking 5.3.D.remark-weakly-normal-countably-paracompact (cited: Exercises 5.2.C(a) and 5.3.B(b)).
Normality cannot be dropped from the previous statement: some weakly paracompact space is not
countably paracompact. -/
def Cited.exists_weaklyParacompact_not_countablyParacompact : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X), IsWeaklyParacompact X ∧ ¬ IsCountablyParacompact X

end Engelking

end I5_3_D_remark_weakly_normal_countably_paracompact

section I5_4_5

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the recursion (2) of Engelking 5.4.5. Lean index `n` corresponds to the book's `𝓑_{n+1}`, so
-- `Bs 0` is the book's `𝓑_1` and `Bs (n + 1)` is the book's `𝓑_{n+2}`. The union `⋃ k ≤ n, Bs k` is the
-- book's `⋃_{j=1}^{i-1} 𝓑_j` with `i = n + 2`.
/-- Engelking 5.4.5 (the recursion (2)): `Bs` is the sequence obtained from the base `𝓑` by taking maximal
members, first of `𝓑` itself, and then repeatedly of `𝓑` with the earlier terms removed and the open
one-point sets added. -/
def IsSeqOf545 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) (Bs : ℕ → Set (Set X)) : Prop :=
  Bs 0 = maximalMembers 𝓑 ∧
    ∀ n : ℕ, Bs (n + 1) = maximalMembers ((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X)

/-- The family whose maximal members form the `n`-th term: `𝓑` itself for `n = 0`, and otherwise
`(𝓑 \ U) ∪ 𝓘(X)` where `U` is the union of the earlier terms. -/
private def stageBase545 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) : ℕ → Set (Set X) → Set (Set X)
  | 0, _ => 𝓑
  | _ + 1, U => (𝓑 \ U) ∪ openSingletons X

/-- The running union of the terms: `accum545 𝓑 n` is the union of the terms with index `< n`. -/
private def accum545 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) : ℕ → Set (Set X)
  | 0 => ∅
  | n + 1 => accum545 𝓑 n ∪ maximalMembers (stageBase545 𝓑 n (accum545 𝓑 n))

/-- The `n`-th term of the constructed sequence. -/
private def seq545 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) (n : ℕ) : Set (Set X) :=
  maximalMembers (stageBase545 𝓑 n (accum545 𝓑 n))

/-- Splitting off the last term of a union over `k ≤ n + 1`. -/
private theorem iUnion_le_succ545 {X : Type u} (Bs : ℕ → Set (Set X)) (n : ℕ) :
    (⋃ k ≤ n + 1, Bs k) = (⋃ k ≤ n, Bs k) ∪ Bs (n + 1) := by
  ext A
  simp only [mem_iUnion, mem_union, exists_prop]
  constructor
  · rintro ⟨k, hk, hA⟩
    rcases Nat.lt_or_ge k (n + 1) with h | h
    · exact Or.inl ⟨k, Nat.lt_succ_iff.1 h, hA⟩
    · have : k = n + 1 := le_antisymm hk h
      subst this
      exact Or.inr hA
  · rintro (⟨k, hk, hA⟩ | hA)
    · exact ⟨k, Nat.le_succ_of_le hk, hA⟩
    · exact ⟨n + 1, le_rfl, hA⟩

private theorem accum545_succ_eq {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) (n : ℕ) :
    accum545 𝓑 (n + 1) = ⋃ k ≤ n, seq545 𝓑 k := by
  induction n with
  | zero => ext A; simp [accum545, seq545]
  | succ n ih =>
    rw [iUnion_le_succ545, ← ih]
    rfl

/-- Engelking 5.4.5 (well-definedness): the recursion of 5.4.5 can be carried out, so there is a sequence
satisfying it. -/
theorem exists_isSeqOf545 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) :
    ∃ Bs : ℕ → Set (Set X), IsSeqOf545 𝓑 Bs := by
  refine ⟨seq545 𝓑, rfl, fun n => ?_⟩
  show maximalMembers (stageBase545 𝓑 (n + 1) (accum545 𝓑 (n + 1))) = _
  rw [accum545_succ_eq]
  rfl

/-- Every maximal-member family of a point-regular base is an open cover, once it covers. -/
private theorem isOpenCoverSet_maximalMembers_of_isPointRegularBase {X : Type u} [TopologicalSpace X]
    {𝒞 : Set (Set X)} (h : IsPointRegularBase 𝒞) : IsOpenCoverSet (maximalMembers 𝒞) := by
  exact ⟨IsPointRegularBase.sUnion_maximalMembers_eq_univ h,
    fun A hA => h.1.1 A (maximalMembers_subset _ hA)⟩

/-- Stage lemma: with `𝓑` point-regular and `Bs` the recursion, each base `(𝓑 \ ⋃_{k ≤ n} Bs k) ∪ 𝓘(X)` is
point-regular. Induction via Lemma 5.4.4 and the covering/point-finiteness from Lemma 5.4.3. -/
private theorem isPointRegularBase_stage545 {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    IsPointRegularBase ((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X) := by
  induction n with
  | zero =>
    have hB0 : Bs 0 = maximalMembers 𝓑 := hBs.1
    have hsub : Bs 0 ⊆ 𝓑 := by
      rw [hB0]; exact maximalMembers_subset _
    have hcov : IsCoverSet (Bs 0) := by
      rw [hB0]; exact IsPointRegularBase.sUnion_maximalMembers_eq_univ h𝓑
    have hpf : PointFiniteSet (Bs 0) := by
      rw [hB0]; exact IsPointRegularBase.maximalMembers_pointFinite h𝓑
    have h0 : (⋃ k ≤ 0, Bs k) = Bs 0 := by simp
    rw [h0]
    exact isPointRegularBase_diff_union_openSingletons X h𝓑 hsub hcov hpf
  | succ n ih =>
    have hsub : Bs (n + 1) ⊆ (𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X := by
      rw [hBs.2 n]; exact maximalMembers_subset _
    have hcov : IsCoverSet (Bs (n + 1)) := by
      rw [hBs.2 n]; exact IsPointRegularBase.sUnion_maximalMembers_eq_univ ih
    have hpf : PointFiniteSet (Bs (n + 1)) := by
      rw [hBs.2 n]; exact IsPointRegularBase.maximalMembers_pointFinite ih
    have key := isPointRegularBase_diff_union_openSingletons X ih hsub hcov hpf
    have heq : (((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X) \ Bs (n + 1)) ∪ openSingletons X
        = (𝓑 \ ⋃ k ≤ n + 1, Bs k) ∪ openSingletons X := by
      rw [iUnion_le_succ545]
      ext A
      simp only [mem_union, mem_sdiff]
      tauto
    rw [heq] at key
    exact key

/-- Regular analogue of `isPointRegularBase_stage545`. -/
private theorem isRegularBase_stage545 {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    IsRegularBase ((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X) := by
  induction n with
  | zero =>
    have hB0 : Bs 0 = maximalMembers 𝓑 := hBs.1
    have hsub : Bs 0 ⊆ 𝓑 := by
      rw [hB0]; exact maximalMembers_subset _
    have hcov : IsCoverSet (Bs 0) := by
      rw [hB0]; exact IsRegularBase.sUnion_maximalMembers_eq_univ h𝓑
    have hpf : PointFiniteSet (Bs 0) := by
      rw [hB0]; exact IsPointRegularBase.maximalMembers_pointFinite (IsRegularBase.isPointRegularBase h𝓑)
    have h0 : (⋃ k ≤ 0, Bs k) = Bs 0 := by simp
    rw [h0]
    exact isRegularBase_diff_union_openSingletons X h𝓑 hsub hcov hpf
  | succ n ih =>
    have hsub : Bs (n + 1) ⊆ (𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X := by
      rw [hBs.2 n]; exact maximalMembers_subset _
    have hcov : IsCoverSet (Bs (n + 1)) := by
      rw [hBs.2 n]; exact IsRegularBase.sUnion_maximalMembers_eq_univ ih
    have hpf : PointFiniteSet (Bs (n + 1)) := by
      rw [hBs.2 n]; exact IsPointRegularBase.maximalMembers_pointFinite (IsRegularBase.isPointRegularBase ih)
    have key := isRegularBase_diff_union_openSingletons X ih hsub hcov hpf
    have heq : (((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X) \ Bs (n + 1)) ∪ openSingletons X
        = (𝓑 \ ⋃ k ≤ n + 1, Bs k) ∪ openSingletons X := by
      rw [iUnion_le_succ545]
      ext A
      simp only [mem_union, mem_sdiff]
      tauto
    rw [heq] at key
    exact key

/-- Engelking 5.4.5: for a point-regular base `𝓑` of a `T₁`-space, every term of the sequence defined by the
recursion is an open cover of `X`. -/
theorem isOpenCoverSet_of_isSeqOf545_of_isPointRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    IsOpenCoverSet (Bs n) := by
  cases n with
  | zero =>
    rw [hBs.1]
    exact isOpenCoverSet_maximalMembers_of_isPointRegularBase h𝓑
  | succ n =>
    rw [hBs.2 n]
    exact isOpenCoverSet_maximalMembers_of_isPointRegularBase (isPointRegularBase_stage545 h𝓑 hBs n)

/-- Engelking 5.4.5: for a regular base `𝓑` of a `T₁`-space, every term of the sequence defined by the
recursion is an open cover of `X`. -/
theorem isOpenCoverSet_of_isSeqOf545_of_isRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    IsOpenCoverSet (Bs n) :=
  isOpenCoverSet_of_isSeqOf545_of_isPointRegularBase (IsRegularBase.isPointRegularBase h𝓑) hBs n

/-- Engelking 5.4.5: for a point-regular base `𝓑` of a `T₁`-space, every term of the sequence defined by the
recursion is a point-finite family. -/
theorem pointFiniteSet_of_isSeqOf545_of_isPointRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    PointFiniteSet (Bs n) := by
  cases n with
  | zero =>
    rw [hBs.1]
    exact IsPointRegularBase.maximalMembers_pointFinite h𝓑
  | succ n =>
    rw [hBs.2 n]
    exact IsPointRegularBase.maximalMembers_pointFinite (isPointRegularBase_stage545 h𝓑 hBs n)

/-- Engelking 5.4.5: for a regular base `𝓑` of a `T₁`-space, every term of the sequence defined by the
recursion is a locally finite family. -/
theorem locallyFiniteSet_of_isSeqOf545_of_isRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    LocallyFiniteSet (Bs n) := by
  cases n with
  | zero =>
    rw [hBs.1]
    exact IsRegularBase.maximalMembers_locallyFinite h𝓑
  | succ n =>
    rw [hBs.2 n]
    exact IsRegularBase.maximalMembers_locallyFinite (isRegularBase_stage545 h𝓑 hBs n)

/-- Every open one-point set is a member of any base: a base member inside `{x}` containing `x` must be `{x}`. -/
private theorem openSingletons_subset545 {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)} (hB : IsBase 𝓑) :
    openSingletons X ⊆ 𝓑 := by
  intro S hS
  obtain ⟨hSo, x, rfl⟩ := mem_openSingletons_iff.1 hS
  obtain ⟨A, hAB, hEq⟩ := hB.2 {x} hSo (Set.singleton_nonempty x)
  have hxA : x ∈ ⋃₀ A := by
    rw [← hEq]
    exact Set.mem_singleton x
  obtain ⟨T, hTA, hxT⟩ := hxA
  have hTsub : T ⊆ {x} := fun y hy => by
    rw [hEq]
    exact ⟨T, hTA, hy⟩
  have hT : T = {x} := Set.Subset.antisymm hTsub (Set.singleton_subset_iff.2 hxT)
  have hTB : T ∈ 𝓑 := hAB hTA
  rwa [hT] at hTB

/-- Stage argument for 5.4.5: for a point-regular base `𝓑` of a space whose empty set is not a member,
the union of the recursively defined sequence is `𝓑`. A member `U` is placed at the stage after all its
strict supersets in `𝓑` (finitely many, by point-regularity) have been placed. -/
private theorem sUnion_range_aux545 {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (h𝓑 : IsPointRegularBase 𝓑) (hnemp : ∅ ∉ 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs) :
    ⋃ n : ℕ, Bs n = 𝓑 := by
  obtain ⟨hB, hfin⟩ := h𝓑
  apply Set.Subset.antisymm
  · intro A hA
    obtain ⟨n, hAn⟩ := mem_iUnion.1 hA
    cases n with
    | zero =>
      rw [hBs.1] at hAn
      exact maximalMembers_subset _ hAn
    | succ n =>
      rw [hBs.2 n] at hAn
      rcases maximalMembers_subset _ hAn with h1 | h2
      · exact h1.1
      · exact openSingletons_subset545 hB h2
  · intro U hU
    have key : ∀ m : ℕ, ∀ U ∈ 𝓑, {A ∈ 𝓑 | U ⊂ A}.ncard = m → ∃ n, U ∈ Bs n := by
      intro m
      induction m using Nat.strong_induction_on with
      | _ m ih =>
        intro U hU hm
        have hUne : U.Nonempty := by
          by_contra hc
          rw [Set.not_nonempty_iff_eq_empty] at hc
          exact hnemp (hc ▸ hU)
        obtain ⟨x, hx⟩ := hUne
        have hTfin : {A ∈ 𝓑 | U ⊂ A}.Finite := by
          refine (hfin x U ⟨hB.1 U hU, hx⟩).subset ?_
          intro A hA
          obtain ⟨hAB, hUA⟩ := hA
          obtain ⟨y, hyA, hyU⟩ := Set.exists_of_ssubset hUA
          exact ⟨hAB, hUA.1 hx, y, hyA, hyU⟩
        -- strict supersets of a strict superset of `U` are strictly fewer than those of `U`
        have hsub_lt : ∀ V ∈ {A ∈ 𝓑 | U ⊂ A}, {A ∈ 𝓑 | V ⊂ A}.ncard < m := by
          intro V hV
          rw [← hm]
          have hsub : {A ∈ 𝓑 | V ⊂ A} ⊆ {A ∈ 𝓑 | U ⊂ A} := fun A hA =>
            ⟨hA.1, hV.2.subset.trans_ssubset hA.2⟩
          exact Set.ncard_lt_ncard ((Set.ssubset_iff_of_subset hsub).2 ⟨V, hV, fun hVL => ssubset_irrefl V hVL.2⟩)
            hTfin
        have hex : ∀ V ∈ {A ∈ 𝓑 | U ⊂ A}, ∃ n, V ∈ Bs n := fun V hV => ih _ (hsub_lt V hV) V hV.1 rfl
        choose! g hg using hex
        set N := hTfin.toFinset.sup g with hN
        have hbound : ∀ V ∈ {A ∈ 𝓑 | U ⊂ A}, g V ≤ N := fun V hV =>
          Finset.le_sup (f := g) (hTfin.mem_toFinset.2 hV)
        by_cases hUacc : U ∈ ⋃ k ≤ N, Bs k
        · obtain ⟨k, -, hk⟩ := mem_iUnion₂.1 hUacc
          exact ⟨k, hk⟩
        · refine ⟨N + 1, ?_⟩
          rw [hBs.2 N]
          refine ⟨Or.inl ⟨hU, hUacc⟩, fun A' hA' hUA' => ?_⟩
          rcases hA' with ⟨hA'B, hA'N⟩ | hA'o
          · by_cases heq : A' = U
            · exact heq
            · exfalso
              have hmem : A' ∈ {A ∈ 𝓑 | U ⊂ A} :=
                ⟨hA'B, ssubset_iff_subset_ne.2 ⟨hUA', fun h => heq h.symm⟩⟩
              exact hA'N (mem_iUnion₂.2 ⟨g A', hbound A' hmem, hg A' hmem⟩)
          · obtain ⟨-, y, rfl⟩ := mem_openSingletons_iff.1 hA'o
            have hxy : x = y := hUA' hx
            exact Set.Subset.antisymm (Set.singleton_subset_iff.2 (hxy ▸ hx)) hUA'
    obtain ⟨n, hn⟩ := key _ U hU rfl
    exact mem_iUnion.2 ⟨n, hn⟩

/-- Engelking 5.4.5: for a point-regular base `𝓑` of a `T₁`-space, the union of the sequence defined by the
recursion is the whole base `𝓑`. -/
theorem sUnion_range_isSeqOf545_of_isPointRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) (hnemp : ∅ ∉ 𝓑) {Bs : ℕ → Set (Set X)}
    (hBs : IsSeqOf545 𝓑 Bs) :
    ⋃ n : ℕ, Bs n = 𝓑 :=
  sUnion_range_aux545 h𝓑 hnemp hBs

/-- Engelking 5.4.5: for a regular base `𝓑` of a `T₁`-space, the union of the sequence defined by the
recursion is the whole base `𝓑`. -/
theorem sUnion_range_isSeqOf545_of_isRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsRegularBase 𝓑) (hnemp : ∅ ∉ 𝓑) {Bs : ℕ → Set (Set X)}
    (hBs : IsSeqOf545 𝓑 Bs) :
    ⋃ n : ℕ, Bs n = 𝓑 :=
  sUnion_range_aux545 (IsRegularBase.isPointRegularBase h𝓑) hnemp hBs

end Engelking

end I5_4_5

section I5_4_7

open Set Topology
namespace Engelking

universe u

/-! The proof runs the cycle (i) ⇒ (ii) ⇒ (iii) ⇒ (i) of the book, with the three conditions abbreviated
as `P`, `Q`, `R` in the comments below. -/

/-- Helper: the members of `𝓑` that are contained in some member of the indexed family `A`. -/
private def coarsen547 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) {S : Type u} (A : S → Set X) :
    Set (Set X) :=
  {M | M ∈ 𝓑 ∧ ∃ s, M ⊆ A s}

private theorem mem_coarsen547 {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)} {S : Type u}
    {A : S → Set X} {M : Set X} : M ∈ coarsen547 𝓑 A ↔ M ∈ 𝓑 ∧ ∃ s, M ⊆ A s :=
  Iff.rfl

/-- Helper: a point-finite indexed family has a point-finite range. -/
private theorem pointFiniteSet_range547 {X : Type u} {S : Type u} {B : S → Set X} (h : PointFinite B) :
    PointFiniteSet (Set.range B) := by
  intro x
  refine ((h x).image B).subset ?_
  rintro A ⟨⟨t, rfl⟩, hxA⟩
  exact ⟨t, hxA, rfl⟩

/-- Helper: an open cover in the unindexed sense gives an open cover of the indexed family of its members. -/
private theorem isOpenCover_coe547 {X : Type u} [TopologicalSpace X] {𝓐 : Set (Set X)}
    (h : IsOpenCoverSet 𝓐) : IsOpenCover (fun s : 𝓐 => (s : Set X)) := by
  refine ⟨?_, fun s => h.2 s.1 s.2⟩
  show (⋃ s : 𝓐, (s : Set X)) = univ
  apply eq_univ_of_forall
  intro x
  have hx : x ∈ ⋃₀ 𝓐 := by
    have h' : ⋃₀ 𝓐 = univ := h.1
    rw [h']
    exact mem_univ x
  obtain ⟨A, hA, hxA⟩ := hx
  exact mem_iUnion.2 ⟨⟨A, hA⟩, hxA⟩

/-- Helper: if `x` and `y` are distinct points of `A` with `x ∈ U` and `y ∉ U`, then `A` is not an open singleton. -/
private theorem not_singleton547 {X : Type u} [TopologicalSpace X] {x y : X} {U : Set X} (hxU : x ∈ U) {A : Set X} (hxA : x ∈ A)
    (hyA : y ∈ A) (hyU : y ∉ U) : A ∉ openSingletons X := by
  intro h
  obtain ⟨-, z, hz⟩ := mem_openSingletons_iff.1 h
  rw [hz, mem_singleton_iff] at hxA hyA
  have hxy : x = y := hxA.trans hyA.symm
  exact hyU (by rw [← hxy]; exact hxU)

/-! ### Sequence of Engelking 5.4.5: membership and disjointness -/

/-- Helper: a member of the `(n+1)`-st term of the sequence of 5.4.5 is either a member of `𝓑` that lies in no
earlier term, or an open singleton. -/
private theorem mem_succ_seq547 {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)} {Bs : ℕ → Set (Set X)}
    (hBs : IsSeqOf545 𝓑 Bs) (n : ℕ) {A : Set X} (hA : A ∈ Bs (n + 1)) :
    (A ∈ 𝓑 ∧ ∀ k ≤ n, A ∉ Bs k) ∨ A ∈ openSingletons X := by
  rw [hBs.2 n] at hA
  rcases maximalMembers_subset _ hA with ⟨hA1, hA2⟩ | hA3
  · exact Or.inl ⟨hA1, fun k hk hkA => hA2 (mem_iUnion₂.2 ⟨k, hk, hkA⟩)⟩
  · exact Or.inr hA3

/-- Helper: distinct terms of the sequence of 5.4.5 share only open singletons. -/
private theorem mem_singleton_of_two_terms547 {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs) {i j : ℕ} (hij : i ≠ j) {A : Set X} (hi : A ∈ Bs i)
    (hj : A ∈ Bs j) : A ∈ openSingletons X := by
  rcases Nat.lt_or_gt_of_ne hij with h | h
  · obtain ⟨n, rfl⟩ : ∃ n, j = n + 1 := ⟨j - 1, by omega⟩
    rcases mem_succ_seq547 hBs n hj with ⟨_, hnot⟩ | h3
    · exact absurd hi (hnot i (by omega))
    · exact h3
  · obtain ⟨n, rfl⟩ : ∃ n, i = n + 1 := ⟨i - 1, by omega⟩
    rcases mem_succ_seq547 hBs n hi with ⟨_, hnot⟩ | h3
    · exact absurd hj (hnot j (by omega))
    · exact h3

/-- Engelking 5.4.5 (use): a point-regular base of a Hausdorff space gives a development by the sequence of
5.4.5. The star of a point with respect to the `i`-th term shrinks, because a member of the `i`-th term that
contains `x` and a point outside `U` is one of finitely many members, and it can lie in at most one term. -/
private theorem isDevelopment_of_pointRegularBase547 {X : Type u} [TopologicalSpace X] [T2Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs) :
    IsDevelopment Bs := by
  refine ⟨fun i => isOpenCoverSet_of_isSeqOf545_of_isPointRegularBase h𝓑 hBs i, fun x U hU => ?_⟩
  have hsub : ∀ A ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}, {i | A ∈ Bs i}.Subsingleton := by
    intro A hA i hi j hj
    by_contra hij
    obtain ⟨-, hxA, y, hyA, hyU⟩ := hA
    exact not_singleton547 hU.2 hxA hyA hyU (mem_singleton_of_two_terms547 hBs hij hi hj)
  have hI : {i | ∃ A ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}, A ∈ Bs i}.Finite := by
    have heq : {i | ∃ A ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}, A ∈ Bs i} =
        ⋃ A ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}, {i | A ∈ Bs i} := by
      ext i
      constructor
      · rintro ⟨A, hA, hi⟩
        exact mem_iUnion₂.2 ⟨A, hA, hi⟩
      · intro h
        obtain ⟨A, hA, hi⟩ := mem_iUnion₂.1 h
        exact ⟨A, hA, hi⟩
    rw [heq]
    exact (h𝓑.2 x U hU).biUnion (fun A hA => (hsub A hA).finite)
  obtain ⟨b, hb⟩ := hI.bddAbove
  refine ⟨b + 1, fun y hy => ?_⟩
  obtain ⟨A, hAi, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
  by_contra hyU
  rcases mem_succ_seq547 hBs b hAi with ⟨hA𝓑, -⟩ | hA𝓘
  · have hmem : b + 1 ∈ {i | ∃ A ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}, A ∈ Bs i} :=
      ⟨A, ⟨hA𝓑, hxA, y, hyA, hyU⟩, hAi⟩
    have := hb hmem
    omega
  · exact not_singleton547 hU.2 hxA hyA hyU hA𝓘

/-- Engelking 5.4.3 (use): a point-regular base of a Hausdorff space gives a weakly paracompact space. For an
open cover, the members of the base contained in members of the cover form a point-regular base; its maximal
members are a point-finite open refinement. -/
private theorem weaklyParacompact_of_pointRegularBase547 {X : Type u} [TopologicalSpace X] [T2Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) : IsWeaklyParacompact X := by
  refine ⟨inferInstance, fun S A hA => ?_⟩
  have hcov : (⋃ s, A s) = univ := hA.1
  have hB0 : IsPointRegularBase (coarsen547 𝓑 A) := by
    refine ⟨?_, ?_⟩
    · refine isBase_iff_forall_isNbhd.2 ⟨fun M hM => ?_, fun x V hV => ?_⟩
      · exact (isBase_iff_forall_isNbhd.1 h𝓑.1).1 M (mem_coarsen547.1 hM).1
      · have hxcov : x ∈ ⋃ s, A s := by
          rw [hcov]
          exact mem_univ x
        obtain ⟨s, hxs⟩ := mem_iUnion.1 hxcov
        obtain ⟨M, hM𝓑, hxM, hMsub⟩ :=
          (isBase_iff_forall_isNbhd.1 h𝓑.1).2 x (V ∩ A s) ⟨hV.1.inter (hA.2 s), hV.2, hxs⟩
        exact ⟨M, mem_coarsen547.2 ⟨hM𝓑, s, hMsub.trans inter_subset_right⟩, hxM,
          hMsub.trans inter_subset_left⟩
    · intro x U hU
      exact (h𝓑.2 x U hU).subset (fun M hM => ⟨(mem_coarsen547.1 hM.1).1, hM.2⟩)
  have hcov0 := IsPointRegularBase.sUnion_maximalMembers_eq_univ hB0
  have hpf0 := IsPointRegularBase.maximalMembers_pointFinite hB0
  refine ⟨↥(maximalMembers (coarsen547 𝓑 A)), Subtype.val, ⟨?_, ?_⟩, ?_, ?_⟩
  · show (⋃ t : ↥(maximalMembers (coarsen547 𝓑 A)), (t : Set X)) = univ
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃₀ maximalMembers (coarsen547 𝓑 A) := by
      rw [hcov0]
      exact mem_univ x
    obtain ⟨M, hM, hxM⟩ := hx
    exact mem_iUnion.2 ⟨⟨M, hM⟩, hxM⟩
  · intro t
    exact (isBase_iff_forall_isNbhd.1 h𝓑.1).1 _ (mem_coarsen547.1 (maximalMembers_subset _ t.2)).1
  · intro t
    exact (mem_coarsen547.1 (maximalMembers_subset _ t.2)).2
  · intro x
    exact (Set.Finite.preimage Subtype.val_injective.injOn (hpf0 x)).subset (fun t ht => ⟨t.2, ht⟩)

/-! ### Nested refinements of a development (for (iii) ⇒ (i)) -/

/-- Helper: the nested families `N 0 = W 0` and `N (j+1) = {A ∩ C : A ∈ N j, C ∈ W (j+1)}`. -/
private def nestFam547 {X : Type u} (W : ℕ → Set (Set X)) : ℕ → Set (Set X)
  | 0 => W 0
  | j + 1 => image2 (fun A C => A ∩ C) (nestFam547 W j) (W (j + 1))

private theorem mem_nestFam547_succ {X : Type u} {W : ℕ → Set (Set X)} {j : ℕ} {T : Set X} :
    T ∈ nestFam547 W (j + 1) ↔ ∃ A ∈ nestFam547 W j, ∃ C ∈ W (j + 1), A ∩ C = T :=
  Iff.rfl

private theorem nestFam547_isOpen {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)}
    (hW : ∀ i, IsOpenCoverSet (W i)) (j : ℕ) : ∀ T ∈ nestFam547 W j, IsOpen T := by
  induction j with
  | zero => exact fun T hT => (hW 0).2 T hT
  | succ j ih =>
    intro T hT
    obtain ⟨A, hA, C, hC, rfl⟩ := mem_nestFam547_succ.1 hT
    exact (ih A hA).inter ((hW (j + 1)).2 C hC)

private theorem nestFam547_exists {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} (hW : ∀ i, IsOpenCoverSet (W i))
    (j : ℕ) (x : X) : ∃ T ∈ nestFam547 W j, x ∈ T := by
  induction j with
  | zero => exact (isCoverSet_iff_forall_exists.1 (hW 0).1) x
  | succ j ih =>
    obtain ⟨T, hT, hxT⟩ := ih
    obtain ⟨C, hC, hxC⟩ := (isCoverSet_iff_forall_exists.1 (hW (j + 1)).1) x
    exact ⟨T ∩ C, mem_nestFam547_succ.2 ⟨T, hT, C, hC, rfl⟩, hxT, hxC⟩

private theorem nestFam547_subset_mem {X : Type u} {W : ℕ → Set (Set X)} (j : ℕ) :
    ∀ T ∈ nestFam547 W j, ∃ C ∈ W j, T ⊆ C := by
  induction j with
  | zero => intro T hT; exact ⟨T, hT, subset_rfl⟩
  | succ j _ =>
    intro T hT
    obtain ⟨A, _, C, hC, rfl⟩ := mem_nestFam547_succ.1 hT
    exact ⟨C, hC, inter_subset_right⟩

private theorem nestFam547_le {X : Type u} {W : ℕ → Set (Set X)} {i j : ℕ} (hij : i ≤ j) :
    ∀ T ∈ nestFam547 W j, ∃ A ∈ nestFam547 W i, T ⊆ A := by
  induction j, hij using Nat.le_induction with
  | base => intro T hT; exact ⟨T, hT, subset_rfl⟩
  | succ j _ ih =>
    intro T hT
    obtain ⟨A, hA, C, _, rfl⟩ := mem_nestFam547_succ.1 hT
    obtain ⟨A', hA', hsub⟩ := ih A hA
    exact ⟨A', hA', inter_subset_left.trans hsub⟩

private theorem nestFam547_finite {X : Type u} {W : ℕ → Set (Set X)} (hpf : ∀ i, PointFiniteSet (W i))
    (j : ℕ) (x : X) : {T ∈ nestFam547 W j | x ∈ T}.Finite := by
  induction j with
  | zero => exact hpf 0 x
  | succ j ih =>
    refine (ih.image2 (fun A C => A ∩ C) (hpf (j + 1) x)).subset ?_
    rintro T ⟨hT, hxT⟩
    obtain ⟨A, hA, C, hC, rfl⟩ := mem_nestFam547_succ.1 hT
    exact mem_image2.2 ⟨A, ⟨hA, hxT.1⟩, C, ⟨hC, hxT.2⟩, rfl⟩

/-- Engelking 5.4.D (iii) ⇒ (i) construction: from a development by point-finite covers, the union of the nested
families is a point-regular base. -/
private theorem pointRegularBase_of_pointFinite_development547 {X : Type u} [TopologicalSpace X]
    {W : ℕ → Set (Set X)} (hW : IsDevelopment W) (hpf : ∀ i, PointFiniteSet (W i)) :
    ∃ 𝓑 : Set (Set X), IsPointRegularBase 𝓑 := by
  obtain ⟨hopen, hstar⟩ := hW
  refine ⟨⋃ j, nestFam547 W j, ?_⟩
  have hcontain : ∀ i x y, y ∈ starOfPointSet (nestFam547 W i) x → y ∈ starOfPointSet (W i) x := by
    intro i x y hy
    obtain ⟨A, hA, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
    obtain ⟨C, hC, hAC⟩ := nestFam547_subset_mem i A hA
    exact mem_starOfPointSet_iff.2 ⟨C, hC, hAC hxA, hAC hyA⟩
  have hbase : ∀ i x V, starOfPointSet (W i) x ⊆ V → ∀ T ∈ nestFam547 W i, x ∈ T → T ⊆ V := by
    intro i x V hV T hT hxT y hy
    exact hV (hcontain i x y (mem_starOfPointSet_iff.2 ⟨T, hT, hxT, hy⟩))
  refine ⟨isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩, ?_⟩
  · intro T hT
    obtain ⟨j, hj⟩ := mem_iUnion.1 hT
    exact nestFam547_isOpen hopen j T hj
  · intro x V hV
    obtain ⟨i, hi⟩ := hstar x V hV
    obtain ⟨T, hT, hxT⟩ := nestFam547_exists hopen i x
    exact ⟨T, mem_iUnion.2 ⟨i, hT⟩, hxT, hbase i x V hi T hT hxT⟩
  · intro x U hU
    obtain ⟨i, hi⟩ := hstar x U hU
    refine (Set.Finite.biUnion (Set.finite_lt_nat i) (fun j _ => nestFam547_finite hpf j x)).subset ?_
    rintro T ⟨hTmem, hxT, y, hyT, hyU⟩
    obtain ⟨j, hj⟩ := mem_iUnion.1 hTmem
    have hji : j < i := by
      by_contra hij
      obtain ⟨A, hA, hTA⟩ := nestFam547_le (not_lt.1 hij) T hj
      exact hyU (hbase i x U hi A hA (hTA hxT) (hTA hyT))
    exact mem_iUnion₂.2 ⟨j, hji, hj, hxT⟩

/-- Engelking 5.4.D (ii) ⇒ (iii): a development whose covers can be refined, by weak paracompactness, to
point-finite open covers at each level gives a development by point-finite covers. -/
private theorem pointFinite_development_of_weakly547 {X : Type u} [TopologicalSpace X]
    (hX : IsWeaklyParacompact X) {W : ℕ → Set (Set X)} (hW : IsDevelopment W) :
    ∃ W' : ℕ → Set (Set X), IsDevelopment W' ∧ ∀ i, PointFiniteSet (W' i) := by
  obtain ⟨hopen, hstar⟩ := hW
  choose T B hBo hBr hBp using
    fun i => hX.2 (↥(W i)) (fun s : ↥(W i) => (s : Set X)) (isOpenCover_coe547 (hopen i))
  have hopen' : ∀ i, IsOpenCoverSet (Set.range (B i)) := by
    intro i
    have hc : ⋃ t, B i t = univ := (hBo i).1
    refine ⟨isCoverSet_iff_forall_exists.2 (fun x => ?_), ?_⟩
    · have hx : x ∈ ⋃ t, B i t := by
        rw [hc]
        exact mem_univ x
      obtain ⟨t, ht⟩ := mem_iUnion.1 hx
      exact ⟨B i t, ⟨t, rfl⟩, ht⟩
    · rintro _ ⟨t, rfl⟩
      exact (hBo i).2 t
  refine ⟨fun i => Set.range (B i), ⟨hopen', ?_⟩, fun i => pointFiniteSet_range547 (hBp i)⟩
  intro x U hU
  obtain ⟨i, hi⟩ := hstar x U hU
  refine ⟨i, fun y hy => ?_⟩
  obtain ⟨A, ⟨t, rfl⟩, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
  obtain ⟨s, hs⟩ := hBr i t
  have hsub : B i t ⊆ (s : Set X) := hs
  exact hi (mem_starOfPointSet_iff.2 ⟨s.1, s.2, hsub hxA, hsub hyA⟩)

/-- Engelking 5.4.7. For a Hausdorff space, the following are equivalent: (i) it has a point-regular base;
(ii) it is weakly paracompact and has a development; (iii) it has a development whose covers are all
point-finite. -/
theorem hausdorff_tfae_pointRegularBase_weaklyParacompact_development (X : Type u) [TopologicalSpace X]
    [T2Space X] :
    ((∃ 𝓑 : Set (Set X), IsPointRegularBase 𝓑) ↔
        (IsWeaklyParacompact X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W)) ∧
      ((IsWeaklyParacompact X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W) ↔
        ∃ W : ℕ → Set (Set X), IsDevelopment W ∧ ∀ i, PointFiniteSet (W i)) := by
  have hPQ : (∃ 𝓑 : Set (Set X), IsPointRegularBase 𝓑) →
      IsWeaklyParacompact X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W := by
    rintro ⟨𝓑, h𝓑⟩
    obtain ⟨Bs, hBs⟩ := exists_isSeqOf545 𝓑
    exact ⟨weaklyParacompact_of_pointRegularBase547 h𝓑, Bs, isDevelopment_of_pointRegularBase547 h𝓑 hBs⟩
  have hQR : (IsWeaklyParacompact X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W) →
      ∃ W : ℕ → Set (Set X), IsDevelopment W ∧ ∀ i, PointFiniteSet (W i) := by
    rintro ⟨hX, W, hW⟩
    exact pointFinite_development_of_weakly547 hX hW
  have hRP : (∃ W : ℕ → Set (Set X), IsDevelopment W ∧ ∀ i, PointFiniteSet (W i)) →
      ∃ 𝓑 : Set (Set X), IsPointRegularBase 𝓑 := by
    rintro ⟨W, hW, hpf⟩
    exact pointRegularBase_of_pointFinite_development547 hW hpf
  exact ⟨⟨hPQ, fun hq => hRP (hQR hq)⟩, ⟨hQR, fun hr => hPQ (hRP hr)⟩⟩

end Engelking

end I5_4_7

section I5_4_D_development_characterization

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.4.D.development-characterization. For a sequence of open covers `W 0, W 1, …` of `X`, being a
development is equivalent to the following pointwise condition: for every point `x`, every sequence `V i` of sets
with `x ∈ V i ∈ W i` for all `i` has the range `{V i}` as a base at `x`. -/
theorem isDevelopment_iff_range_isBaseAt {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X))
    (hW : ∀ i, IsOpenCoverSet (W i)) :
    IsDevelopment W ↔
      ∀ (x : X) (V : ℕ → Set X), (∀ i, x ∈ V i ∧ V i ∈ W i) → IsBaseAt x (Set.range V) := by
  constructor
  · -- Forward: a development makes every such sequence a base at `x`.
    intro hD x V hV
    unfold IsDevelopment at hD
    obtain ⟨_, hD⟩ := hD
    unfold IsBaseAt
    refine ⟨?_, ?_⟩
    · -- each `V i` is an open set containing `x`
      rintro _ ⟨i, rfl⟩
      show IsOpen (V i) ∧ x ∈ V i
      exact ⟨(hW i).2 _ (hV i).2, (hV i).1⟩
    · -- any neighbourhood `U` of `x` contains some `V i`, since `V i ⊆ St(x, W i) ⊆ U`
      intro U hU
      obtain ⟨i, hi⟩ := hD x U hU
      refine ⟨V i, ⟨i, rfl⟩, (hV i).1, fun y hy => hi ?_⟩
      exact mem_starOfPointSet_iff.2 ⟨V i, (hV i).2, (hV i).1, hy⟩
  · -- Backward: suppose some neighbourhood `U` of `x` contains no star `St(x, W i)`.
    intro h
    unfold IsDevelopment
    refine ⟨hW, fun x U hU => ?_⟩
    by_contra hcon
    have hcon' : ∀ i, ¬ starOfPointSet (W i) x ⊆ U := fun i hi => hcon ⟨i, hi⟩
    -- pick, for each `i`, a member `A i ∈ W i` through `x` that meets `X \ U`
    have hex : ∀ i, ∃ A : Set X, A ∈ W i ∧ x ∈ A ∧ ∃ y, y ∈ A ∧ y ∉ U := by
      intro i
      obtain ⟨y, hy, hyU⟩ := Set.not_subset.1 (hcon' i)
      obtain ⟨A, hA, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
      exact ⟨A, hA, hxA, y, hyA, hyU⟩
    choose A hAW hxA y hyA hyU using hex
    -- then `(A i)` is a base at `x`, so some `A j` lies in `U`, contradicting `y j ∉ U`
    have hB := h x A (fun i => ⟨hxA i, hAW i⟩)
    obtain ⟨_, ⟨j, rfl⟩, _, hjU⟩ := hB.2 U hU
    exact hyU j (hjU (hyA j))

end Engelking

end I5_4_D_development_characterization

section I5_4_D_point_regular_cardinality

open Set Topology
namespace Engelking

universe u

/-- Private helper (Engelking 5.4.D.point-regular-cardinality, first step). In a point-regular base, the members
containing a fixed point `d` form a countable family. Sketch: if that family is infinite, pick a sequence `C n`
of distinct members containing `d`. Every member `U` containing `d` contains some `C n`, because only finitely
many members containing `d` fail to lie in `U`. Every member containing `d` that fails to lie in some `C n`
belongs to a finite family, and any member lying in every `C n` equals some `C m`. -/
private theorem countable_mem_of_isPointRegularBase {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (h : IsPointRegularBase 𝓑) (d : X) : {A ∈ 𝓑 | d ∈ A}.Countable := by
  set S : Set (Set X) := {A ∈ 𝓑 | d ∈ A} with hS
  by_cases hfin : S.Finite
  · exact hfin.countable
  have hinf : S.Infinite := hfin
  have : Infinite S := hinf.to_subtype
  let f : ℕ ↪ S := Infinite.natEmbedding S
  let C : ℕ → Set X := fun n => (f n : Set X)
  have hCS : ∀ n, C n ∈ S := fun n => (f n).2
  have hCinj : Function.Injective C := fun a b hab => f.injective (Subtype.ext hab)
  -- every member containing `d` includes some `C n`
  have step1 : ∀ U ∈ S, ∃ n, C n ⊆ U := by
    intro U hU
    have hUb : U ∈ 𝓑 := hU.1
    have hUd : d ∈ U := hU.2
    have hnb : IsNbhd d U := ⟨h.1.1 U hUb, hUd⟩
    have hpre := Set.Finite.preimage hCinj.injOn (h.2 d U hnb)
    have hex : ∃ n, C n ∉ {A ∈ 𝓑 | d ∈ A ∧ (A ∩ Uᶜ).Nonempty} := by
      by_contra hc
      push Not at hc
      have huniv : C ⁻¹' {A ∈ 𝓑 | d ∈ A ∧ (A ∩ Uᶜ).Nonempty} = Set.univ := Set.eq_univ_of_forall hc
      rw [huniv] at hpre
      exact Set.infinite_univ hpre
    obtain ⟨n, hn⟩ := hex
    refine ⟨n, fun x hx => ?_⟩
    by_contra hxU
    apply hn
    exact ⟨(hCS n).1, (hCS n).2, ⟨x, hx, hxU⟩⟩
  -- for each `n`, only finitely many members containing `d` fail to lie in `C n`
  have hG : ∀ n, {B ∈ S | ¬ B ⊆ C n}.Finite := by
    intro n
    have hnb : IsNbhd d (C n) := ⟨h.1.1 (C n) (hCS n).1, (hCS n).2⟩
    refine (h.2 d (C n) hnb).subset ?_
    rintro B ⟨⟨hBb, hBd⟩, hnot⟩
    obtain ⟨x, hxB, hxC⟩ := Set.not_subset.1 hnot
    exact ⟨hBb, hBd, ⟨x, hxB, hxC⟩⟩
  have hsub : S ⊆ (⋃ n, {B ∈ S | ¬ B ⊆ C n}) ∪ Set.range C := by
    intro B hB
    by_cases hall : ∀ n, B ⊆ C n
    · obtain ⟨m, hm⟩ := step1 B hB
      exact Or.inr ⟨m, Set.Subset.antisymm hm (hall m)⟩
    · push Not at hall
      obtain ⟨n, hn⟩ := hall
      exact Or.inl (Set.mem_iUnion.2 ⟨n, ⟨hB, hn⟩⟩)
  exact Set.Countable.mono hsub
    (((Set.countable_iUnion fun n => (hG n).countable)).union (Set.countable_range C))

/-- Engelking 5.4.D.point-regular-cardinality. A point-regular base `𝓑` of a space `X` has cardinality at most
`ℵ₀ · d(X)`, where `d(X)` is the density of `X`.

Erratum (see DECISIONS D3): the book's claim is false for the empty space. There `𝓑 = {∅}` is a point-regular base
with one member, while `ℵ₀ · d(∅) = 0`. The statement is therefore restricted to nonempty `X`. -/
theorem card_isPointRegularBase_le_aleph0_mul_density {X : Type u} [TopologicalSpace X] [Nonempty X]
    {𝓑 : Set (Set X)} (h : IsPointRegularBase 𝓑) :
    Cardinal.mk 𝓑 ≤ Cardinal.aleph0 * density X := by
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_eq_density (X := X)
  -- every member lies in the piece indexed by a point of the dense set `D`
  have hcov : 𝓑 ⊆ ⋃ d ∈ D, {A ∈ 𝓑 | A = ∅ ∨ d ∈ A} := by
    intro A hA
    by_cases hAe : A = ∅
    · obtain ⟨d, hdD⟩ := hD.nonempty
      exact Set.mem_iUnion₂.2 ⟨d, hdD, ⟨hA, Or.inl hAe⟩⟩
    · have hne : A.Nonempty := Set.ne_empty_iff_nonempty.1 hAe
      obtain ⟨d, hdA, hdD⟩ := hD.inter_open_nonempty A (h.1.1 A hA) hne
      exact Set.mem_iUnion₂.2 ⟨d, hdD, ⟨hA, Or.inr hdA⟩⟩
  have hT : ∀ d : X, {A ∈ 𝓑 | A = ∅ ∨ d ∈ A}.Countable := by
    intro d
    have hsub : {A ∈ 𝓑 | A = ∅ ∨ d ∈ A} ⊆ insert ∅ {A ∈ 𝓑 | d ∈ A} := by
      rintro A ⟨hA, hAe | hAd⟩
      · exact Set.mem_insert_iff.2 (Or.inl hAe)
      · exact Set.mem_insert_iff.2 (Or.inr ⟨hA, hAd⟩)
    exact Set.Countable.mono hsub ((countable_mem_of_isPointRegularBase h d).insert ∅)
  calc Cardinal.mk 𝓑 ≤ Cardinal.mk (⋃ d ∈ D, {A ∈ 𝓑 | A = ∅ ∨ d ∈ A}) := Cardinal.mk_le_mk_of_subset hcov
    _ ≤ Cardinal.mk D * ⨆ d : D, Cardinal.mk {A ∈ 𝓑 | A = ∅ ∨ (d : X) ∈ A} := Cardinal.mk_biUnion_le _ _
    _ ≤ Cardinal.mk D * Cardinal.aleph0 :=
        mul_le_mul_of_nonneg_left (ciSup_le' fun d => Cardinal.mk_le_aleph0_iff.2 (hT d.1).to_subtype) zero_le
    _ = Cardinal.aleph0 * density X := by rw [hDcard, mul_comm]

end Engelking

end I5_4_D_point_regular_cardinality

section I5_4_D_point_regular_characterization

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.4.D.point-regular-characterization. A base `𝓑` for `X` is point-regular if and only if, for every
point `x`, every countably infinite subfamily of `𝓑` whose members all contain `x` is a base for `X` at `x`. -/
theorem isPointRegularBase_iff_countable_infinite_isBaseAt {X : Type u} [TopologicalSpace X]
    {𝓑 : Set (Set X)} (hB : IsBase 𝓑) :
    IsPointRegularBase 𝓑 ↔
      ∀ (x : X) (𝒞 : Set (Set X)), 𝒞 ⊆ 𝓑 → 𝒞.Countable → 𝒞.Infinite → (∀ A ∈ 𝒞, x ∈ A) →
        IsBaseAt x 𝒞 := by
  have hBopen : ∀ U ∈ 𝓑, IsOpen U := hB.1
  constructor
  · -- Forward direction: a point-regular base has the countable-infinite property.
    rintro ⟨hBase, hfin⟩ x 𝒞 h𝒞B - hinf hx
    refine ⟨fun U hU => ⟨hBopen U (h𝒞B hU), hx U hU⟩, fun V hV => ?_⟩
    by_contra hno
    -- If no member of `𝒞` lies inside `V`, all of `𝒞` lies in the finite set of
    -- members containing `x` and meeting `Vᶜ`, which contradicts infinitude.
    have hsub : 𝒞 ⊆ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Vᶜ).Nonempty} := by
      intro U hU
      refine ⟨h𝒞B hU, hx U hU, ?_⟩
      by_contra hne
      exact hno ⟨U, hU, hx U hU, fun y hy => by
        by_contra hyV
        exact hne ⟨y, hy, hyV⟩⟩
    exact hinf ((hfin x V hV).subset hsub)
  · -- Backward direction: the hypothesis gives point-finiteness of the bad members.
    intro h
    refine ⟨hB, fun x U hU => ?_⟩
    by_contra hinf
    -- Otherwise the bad members form an infinite family; pick a countably infinite
    -- subfamily, which must be a base at `x` by hypothesis.
    have hSinf : {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}.Infinite := hinf
    let e := Set.Infinite.natEmbedding _ hSinf
    have hmem : ∀ n, (e n : Set X) ∈ 𝓑 ∧ x ∈ (e n : Set X) ∧ ((e n : Set X) ∩ Uᶜ).Nonempty :=
      fun n => (e n).2
    have hC_sub : Set.range (fun n => (e n : Set X)) ⊆ 𝓑 := by
      rintro _ ⟨n, rfl⟩
      exact (hmem n).1
    have hC_x : ∀ A ∈ Set.range (fun n => (e n : Set X)), x ∈ A := by
      rintro _ ⟨n, rfl⟩
      exact (hmem n).2.1
    have hC_count : (Set.range (fun n => (e n : Set X))).Countable :=
      Set.countable_range _
    have hC_inf : (Set.range (fun n => (e n : Set X))).Infinite := by
      refine Set.infinite_range_of_injective ?_
      intro a b hab
      exact e.injective (Subtype.ext hab)
    obtain ⟨-, hbase⟩ := h x _ hC_sub hC_count hC_inf hC_x
    obtain ⟨A, ⟨n, rfl⟩, -, hAU⟩ := hbase U hU
    obtain ⟨y, hyA, hyU⟩ := (hmem n).2.2
    exact hyU (hAU hyA)

end Engelking

end I5_4_D_point_regular_characterization

section I5_4_D_regular_is_point_regular

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.4.D.regular-is-point-regular. Every regular base of a space `X` is a point-regular base of `X`.
The book states this as obvious; the proof shrinks each finite family of the regular condition to the members
that contain the point. -/
theorem isPointRegularBase_of_isRegularBase {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (h : IsRegularBase 𝓑) :
    IsPointRegularBase 𝓑 := by
  obtain ⟨hB, hreg⟩ := h
  refine ⟨hB, fun x U hU => ?_⟩
  -- Shrink the finite family given by the regular condition at `x` to the members containing `x`.
  obtain ⟨V, hV, _, hfin⟩ := hreg x U hU
  refine hfin.subset ?_
  intro A hA
  obtain ⟨hAB, hxA, hAU⟩ := hA
  exact ⟨hAB, ⟨x, hxA, hV.2⟩, hAU⟩

end Engelking

end I5_4_D_regular_is_point_regular

section I5_4_D_strong_is_development

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.4.D.strong-is-development. Every strong development of a space `X` is a development of `X`.
The sequence of covers is the same in both notions; only the neighbourhood condition is weaker for a development. -/
theorem isDevelopment_of_isStrongDevelopment {X : Type u} [TopologicalSpace X]
    {W : ℕ → Set (Set X)} (h : IsStrongDevelopment W) :
    IsDevelopment W :=
  h.isDevelopment

end Engelking

end I5_4_D_strong_is_development
