/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib.Topology.Baire.LocallyCompactRegular
import Engelking.Glossary.Ch3
import Engelking.Ch3.Part1
import Engelking.Ch3.Part2

/-!
# `Engelking.Ch3.Part3` (part 3 of 7)

This module consolidates 73 items of the library, each in its own section, in dependency order:

* `Engelking.Ch3.S3_6.I3_6_6`
* `Engelking.Ch3.S3_6.I3_6_7`
* `Engelking.Ch3.S3_6.I3_6_D_B_base`
* `Engelking.Ch3.S3_6.I3_6_D_open_star_identities`
* `Engelking.Ch3.S3_6.I3_6_D_point_ultrafilters`
* `Engelking.Ch3.S3_6.I3_6_D_remark_d`: Engelking 3.6.D.remark-d
* `Engelking.Ch3.S3_6.I3_6_D_remark_separable`
* `Engelking.Ch3.S3_6.I3_6_D_ultrafilter_characterization`
* `Engelking.Ch3.S3_7.I3_7_1`
* `Engelking.Ch3.S3_7.I3_7_2`
* `Engelking.Ch3.S3_7.I3_7_3`
* `Engelking.Ch3.S3_7.I3_7_4`
* `Engelking.Ch3.S3_7.I3_7_19`
* `Engelking.Ch3.S3_7.I3_7_21`
* `Engelking.Ch3.S3_7.I3_7_22`
* `Engelking.Ch3.S3_7.I3_7_23`
* `Engelking.Ch3.S3_7.I3_7_24`
* `Engelking.Ch3.S3_7.I3_7_29`
* `Engelking.Ch3.S3_7.I3_7_D_complete_regularity_not_invariant`
* `Engelking.Ch3.S3_7.I3_7_D_first_second_countability`
* `Engelking.Ch3.S3_7.I3_7_D_one_to_one_embedding`
* `Engelking.Ch3.S3_7.I3_7_D_product_inverse_invariance`
* `Engelking.Ch3.S3_7.I3_7_D_separation_axioms_not_inverse`
* `Engelking.Ch3.S3_8.I3_8_7`
* `Engelking.Ch3.S3_8.I3_8_8`
* `Engelking.Ch3.S3_8.I3_8_11`
* `Engelking.Ch3.S3_8.I3_8_3`
* `Engelking.Ch3.S3_8.I3_8_4`
* `Engelking.Ch3.S3_8.I3_8_5`
* `Engelking.Ch3.S3_8.I3_8_6`
* `Engelking.Ch3.S3_8.I3_8_D_countable_refinement_compact`
* `Engelking.Ch3.S3_8.I3_8_D_lindelof_number_characterisation`
* `Engelking.Ch3.S3_8.I3_8_D_lindelof_subspace_countable_subcover`
* `Engelking.Ch3.S3_9.I3_9_1`
* `Engelking.Ch3.S3_9.I3_9_2`
* `Engelking.Ch3.S3_9.I3_9_3`
* `Engelking.Ch3.S3_9.I3_9_4`
* `Engelking.Ch3.S3_9.I3_9_5`
* `Engelking.Ch3.S3_9.I3_9_6`
* `Engelking.Ch3.S3_9.I3_9_D_Baire_product_counterexamples_remark`
* `Engelking.Ch3.S3_9.I3_9_D_Baire_product_same_way_remark`
* `Engelking.Ch3.S3_9.I3_9_D_compact_and_locally_compact_examples`
* `Engelking.Ch3.S3_9.I3_9_D_countability_essential_remark`
* `Engelking.Ch3.S3_9.I3_9_D_nested_intersection_compact_property`
* `Engelking.Ch3.S3_9.I3_9_D_non_invariance_closed_open`
* `Engelking.Ch3.S3_10.I3_10_1`
* `Engelking.Ch3.S3_10.I3_10_5`
* `Engelking.Ch3.S3_10.I3_10_9`
* `Engelking.Ch3.S3_10.I3_10_2`
* `Engelking.Ch3.S3_10.I3_10_3`
* `Engelking.Ch3.S3_10.I3_10_7`
* `Engelking.Ch3.S3_10.I3_10_16`
* `Engelking.Ch3.S3_10.I3_10_17`
* `Engelking.Ch3.S3_10.I3_10_18`
* `Engelking.Ch3.S3_10.I3_10_6`
* `Engelking.Ch3.S3_10.I3_10_20`
* `Engelking.Ch3.S3_10.I3_10_21`
* `Engelking.Ch3.S3_10.I3_10_22`
* `Engelking.Ch3.S3_10.I3_10_23`
* `Engelking.Ch3.S3_10.I3_10_24`
* `Engelking.Ch3.S3_10.I3_10_25`
* `Engelking.Ch3.S3_10.I3_10_27`
* `Engelking.Ch3.S3_10.I3_10_28`
* `Engelking.Ch3.S3_10.I3_10_30`
* `Engelking.Ch3.S3_10.I3_10_31`
* `Engelking.Ch3.S3_10.I3_10_32`
* `Engelking.Ch3.S3_10.I3_10_33`
* `Engelking.Ch3.S3_10.I3_10_34`
* `Engelking.Ch3.S3_10.I3_10_36`
* `Engelking.Ch3.S3_10.I3_10_37`
* `Engelking.Ch3.S3_10.I3_10_4`
* `Engelking.Ch3.S3_10.I3_10_8`
* `Engelking.Ch3.S3_10.I3_10_D_pseudocompact_attains_bounds`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I3_6_6

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.6. Let `Y` be a Tychonoff space and `αY` any compactification of `Y`. For every Tychonoff space `X`
and every continuous map `f : X → Y`, there is a continuous map `βX → αY` extending `f`, that is, a map which is
compatible with the embeddings of `X` into `βX` and of `Y` into `αY`. -/
theorem exists_isExtendableOver_betaCompactification
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (hY : IsTychonoff Y) (K : Compactification Y)
    (f : X → Y) (hf : Continuous f) :
    IsExtendableOver (betaCompactification X hX) K f := by
  -- The hypothesis `hY` is not needed: the argument only uses that `αY` is compact.
  have _ := hY
  -- Compose `f` with the embedding of `Y` into `αY`. This composite is a continuous map of `X`
  -- into a compact space, so it extends over `βX` by 3.6.1.
  have hg : Continuous (K.c ∘ f) := K.isEmbedding.continuous.comp hf
  obtain ⟨F, hF, hFc⟩ :=
    exists_continuous_extension_betaCompactification hX K.isCompactSpace_Y (K.c ∘ f) hg
  exact ⟨F, hF, fun x => hFc x⟩

end Engelking

end I3_6_6

section I3_6_7

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.7 (helper). A subspace `M` of a Tychonoff space `X` is Tychonoff, so `βM` is defined. This is
the standard fact that Tychonoff spaces are closed under taking subspaces, used only to form `βM` in the statements below. -/
theorem isTychonoff_subspace {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (M : Set X) :
    IsTychonoff M := by
  obtain ⟨h1, h2⟩ := isTychonoff_iff.1 hX
  have := h1
  have := h2
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Private (helper): a compactification `K` of `M` in which every continuous `f : M → I` extends is equivalent to
the Čech–Stone compactification, realised as a homeomorphism `βM ≃ₜ K.Y` over `M`. The map `βM → K.Y` extending
`K.c` is a continuous bijection, hence a homeomorphism. Injectivity uses that continuous functions into `I`
separate points of `βM`, and that such functions are determined by their values on `M`. -/
private lemma compactification_eq_beta_of_extendable {M : Type u} [TopologicalSpace M] (K : Compactification M)
    (hK : ∀ f : M → unitInterval, Continuous f → ∃ F : K.Y → unitInterval, Continuous F ∧ ∀ x : M, F (K.c x) = f x) :
    ∃ H : StoneCech M ≃ₜ K.Y, ∀ x : M, H (stoneCechUnit x) = K.c x := by
  have hKc : Continuous K.c := K.isEmbedding.continuous
  set e : StoneCech M → K.Y := stoneCechExtend hKc with he
  have hEc : Continuous e := continuous_stoneCechExtend hKc
  have hext : ∀ x : M, e (stoneCechUnit x) = K.c x := fun x => stoneCechExtend_stoneCechUnit hKc x
  have hinj : Function.Injective e := by
    intro p q hpq
    by_contra hne
    obtain ⟨f, hf0, hf1, hI⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := p))
      (isClosed_singleton (x := q)) (disjoint_singleton.2 hne)
    set g : StoneCech M → unitInterval := fun y => ⟨f y, hI y⟩ with hgdef
    have hg : Continuous g := Continuous.subtype_mk f.continuous hI
    have hgp : g p = 0 := by
      apply Subtype.ext
      simpa [hgdef] using hf0 (mem_singleton p)
    have hgq : g q = 1 := by
      apply Subtype.ext
      simpa [hgdef] using hf1 (mem_singleton q)
    obtain ⟨F, hF, hFx⟩ := hK (fun x => g (stoneCechUnit x)) (hg.comp continuous_stoneCechUnit)
    have hcomp : (fun y => F (e y)) ∘ stoneCechUnit = g ∘ stoneCechUnit := by
      funext x
      simp only [Function.comp_apply]
      rw [hext x, hFx x]
    have hEq := stoneCech_hom_ext (hF.comp hEc) hg hcomp
    have h1 : F (e p) = g p := congrFun hEq p
    have h2 : F (e q) = g q := congrFun hEq q
    have h3 : g p = g q := by
      rw [← h1, ← h2, hpq]
    rw [hgp, hgq] at h3
    have h4 := congrArg Subtype.val h3
    simp at h4
  have hsurj : Function.Surjective e := by
    have hrange : IsClosed (Set.range e) := (isCompact_range hEc).isClosed
    have hsub : Set.range K.c ⊆ Set.range e := by
      rintro _ ⟨x, rfl⟩
      exact ⟨stoneCechUnit x, hext x⟩
    have hall : (Set.univ : Set K.Y) ⊆ Set.range e := by
      rw [← K.dense.closure_range]
      exact closure_minimal hsub hrange
    intro y
    exact hall (Set.mem_univ y)
  refine ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective e ⟨hinj, hsurj⟩) hEc, fun x => hext x⟩

/-- Private (helper): if `M` is a Tychonoff space and `K` is a compactification of `M` in which every continuous
`f : M → I` extends, then `K` is equivalent to `βM`. -/
private lemma compactificationEquiv_beta_of_extendable {M : Type u} [TopologicalSpace M] (hMT : IsTychonoff M)
    (K : Compactification M)
    (hK : ∀ f : M → unitInterval, Continuous f → ∃ F : K.Y → unitInterval, Continuous F ∧ ∀ x : M, F (K.c x) = f x) :
    CompactificationEquiv K (betaCompactification M hMT) := by
  obtain ⟨H, hH⟩ := compactification_eq_beta_of_extendable K hK
  refine ⟨H.symm, fun x => ?_⟩
  show H.symm (K.c x) = stoneCechUnit x
  exact (H.symm_apply_eq).2 (hH x).symm

/-- Private (helper): the closure of `c(M)` in `βX`, as a compactification of `M`. -/
private noncomputable def closureSubspaceCompactification {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (M : Set X) : Compactification M :=
  haveI : CompactSpace ↥(closure (stoneCechUnit '' (M : Set X))) :=
    isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  { Y := ↥(closure (stoneCechUnit '' (M : Set X)))
    c := fun x => ⟨stoneCechUnit (x : X), subset_closure ⟨x, x.2, rfl⟩⟩
    isEmbedding := by
      have hE : IsEmbedding (stoneCechUnit : X → StoneCech X) := (betaCompactification X hX).isEmbedding
      refine (IsEmbedding.of_comp_iff (IsEmbedding.subtypeVal)).1 ?_
      exact hE.comp IsEmbedding.subtypeVal
    dense := by
      intro y
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
      show y.1 ∈ closure (Subtype.val '' Set.range (fun x : M => (⟨stoneCechUnit (x : X),
        subset_closure ⟨x, x.2, rfl⟩⟩ : ↥(closure (stoneCechUnit '' (M : Set X))))))
      have himg : (Subtype.val '' Set.range (fun x : M => (⟨stoneCechUnit (x : X),
          subset_closure ⟨x, x.2, rfl⟩⟩ : ↥(closure (stoneCechUnit '' (M : Set X)))))) =
          stoneCechUnit '' (M : Set X) := by
        ext z
        constructor
        · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
          exact ⟨x, x.2, rfl⟩
        · rintro ⟨x, hx, rfl⟩
          exact ⟨⟨stoneCechUnit x, subset_closure ⟨x, hx, rfl⟩⟩, ⟨⟨x, hx⟩, rfl⟩, rfl⟩
      rw [himg]
      exact y.2 }

/-- Private (helper): the closure compactification of `M` in `βX` satisfies the extension property. -/
private lemma closureSubspace_extendable {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (M : Set X)
    (hM : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f) :
    ∀ f : M → unitInterval, Continuous f →
      ∃ F : (closureSubspaceCompactification hX M).Y → unitInterval, Continuous F ∧
        ∀ x : M, F ((closureSubspaceCompactification hX M).c x) = f x := by
  intro f hf
  obtain ⟨F0, hF0, hFM⟩ := hM f hf
  refine ⟨fun z => stoneCechExtend hF0 z.1, (continuous_stoneCechExtend hF0).comp continuous_subtypeVal,
    fun x => ?_⟩
  have h1 : stoneCechExtend hF0 (stoneCechUnit (x : X)) = F0 x := stoneCechExtend_stoneCechUnit hF0 x
  have h2 : F0 x = f x := congrFun hFM x
  exact h1.trans h2

/-- Engelking 3.6.7 (first part). Let `M` be a subspace of a Tychonoff space `X` such that every continuous map
`M → I` is continuously extendable over `X`. Then the closure of `M` in the Čech–Stone compactification `βX`
(with `X` identified with its image there) is a compactification of `M`, and this compactification is equivalent
to `βM`. Here the existence of the compactification is expressed by a compactification `K` of `M` whose space is
homeomorphic to that closure, compatibly with the embedding of `M`. The Tychonoff property of the subspace `M`, needed
to form `βM`, is the helper `isTychonoff_subspace`. -/
theorem closure_betaCompactification_subspace_isCompactification_equiv
    {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (M : Set X)
    (hM : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f) :
    ∃ K : Compactification M,
      (∃ h : K.Y ≃ₜ closure ((betaCompactification X hX).c '' M),
        ∀ x : M, ((h (K.c x) : closure ((betaCompactification X hX).c '' M)) : (betaCompactification X hX).Y)
          = (betaCompactification X hX).c (x : X)) ∧
      CompactificationEquiv K
        (betaCompactification M (isTychonoff_subspace hX M)) := by
  refine ⟨closureSubspaceCompactification hX M, ⟨Homeomorph.refl _, fun x => rfl⟩, ?_⟩
  exact compactificationEquiv_beta_of_extendable (isTychonoff_subspace hX M) _
    (closureSubspace_extendable hX M hM)

/-- Engelking 3.6.7 (second part). Let `M` be a dense subspace of a Tychonoff space `X` such that every continuous
map `M → I` is continuously extendable over `X`. Then `βX = βM`: there is a homeomorphism of `βX` onto `βM` that is
the identity on `M`, that is, it carries the image of each `x ∈ M` in `βX` to its image in `βM`. -/
theorem betaCompactification_eq_betaCompactification_subspace_of_dense
    {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (M : Set X) (hMd : Dense M)
    (hM : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f) :
    ∃ h : (betaCompactification X hX).Y ≃ₜ
        (betaCompactification M (isTychonoff_subspace hX M)).Y,
      ∀ x : M, h ((betaCompactification X hX).c (x : X)) =
        (betaCompactification M (isTychonoff_subspace hX M)).c x := by
  obtain ⟨H, hH⟩ := compactification_eq_beta_of_extendable (closureSubspaceCompactification hX M)
    (closureSubspace_extendable hX M hM)
  have hS : closure (stoneCechUnit '' (M : Set X)) = (Set.univ : Set (StoneCech X)) := by
    apply Set.eq_univ_of_univ_subset
    have h1 : closure (Set.range (stoneCechUnit : X → StoneCech X)) ⊆
        closure (stoneCechUnit '' (M : Set X)) := by
      apply closure_minimal _ isClosed_closure
      rintro _ ⟨x, rfl⟩
      apply image_closure_subset_closure_image continuous_stoneCechUnit
      refine ⟨x, ?_, rfl⟩
      rw [hMd.closure_eq]
      exact Set.mem_univ x
    rw [← denseRange_stoneCechUnit.closure_range]
    exact h1
  let ψ : ↥(closure (stoneCechUnit '' (M : Set X))) ≃ₜ StoneCech X :=
    (Homeomorph.setCongr hS).trans (Homeomorph.Set.univ (StoneCech X))
  have hψ : ∀ z : ↥(closure (stoneCechUnit '' (M : Set X))), ψ z = z.1 := fun z => rfl
  refine ⟨ψ.symm.trans H.symm, fun x => ?_⟩
  show H.symm (ψ.symm (stoneCechUnit (x : X))) = stoneCechUnit x
  have hK : ψ.symm (stoneCechUnit (x : X)) =
      (⟨stoneCechUnit (x : X), subset_closure ⟨x, x.2, rfl⟩⟩ :
        ↥(closure (stoneCechUnit '' (M : Set X)))) := by
    rw [Homeomorph.symm_apply_eq, hψ]
  rw [hK]
  exact (H.symm_apply_eq).2 (hH x).symm

end Engelking

end I3_6_7

section I3_6_D_B_base

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.D.B-base. Under the standing assumption of 3.6.D.D(X) that `X` is a `T₁`-space, the
family `𝓑` of all sets `U*`, with `U` open in `X`, satisfies the base axioms (B1)–(B2) of Section 1.1
(in Lean, `BaseAxioms`), so it is a base for the Wallman topology on `wX`. -/
theorem wallmanBase_satisfies_B1_B2 (X : Type u) [TopologicalSpace X] [T1Space X] :
    BaseAxioms (wallmanBase X) :=
  -- (B1) follows from the intersection identity (U₁ ∩ U₂)* = U₁* ∩ U₂*, and (B2) from univ* = wX.
  wallmanBase_baseAxioms X

end Engelking

end I3_6_D_B_base

section I3_6_D_open_star_identities

open Set Topology
namespace Engelking

universe u

/-- Private helper (the book's (7) for open sets, proved without any separation assumption): for an open `U` and a
free ultrafilter `F`, some member of `F` lies in `U` exactly when `X ∖ U` is not a member of `F`. -/
private theorem exists_subset_iff_compl_notMem_open {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) {U : Set X} (hU : IsOpen U) :
    (∃ A ∈ F, A ⊆ U) ↔ Uᶜ ∉ F := by
  have hFf : IsFilterIn (closedFamily X) F := hF.1
  have hUc : Uᶜ ∈ closedFamily X := hU.isClosed_compl
  constructor
  · rintro ⟨A, hA, hAU⟩ hC
    have hempty : Uᶜ ∩ A = ∅ := by
      ext y
      simp only [mem_inter_iff, mem_compl_iff, mem_empty_iff_false, iff_false, not_and]
      exact fun hyU hyA => hyU (hAU hyA)
    have hmem : Uᶜ ∩ A ∈ F := hFf.inter_mem Uᶜ hC A hA
    rw [hempty] at hmem
    exact hFf.empty_notMem hmem
  · intro hC
    by_contra hne
    apply hC
    apply mem_of_inter_nonempty_of_mem_ultrafilterFamily hF hUc
    intro A hA
    by_contra hempty
    apply hne
    refine ⟨A, hA, fun y hy => ?_⟩
    by_contra hyU
    exact hempty ⟨y, hyU, hy⟩

/-- Private helper (identity (7) for open sets): for an open `U` of `X`, `U* = (X ∖ (X ∖ U)*)`, where the
complement is taken in `wX`. -/
private theorem starOpen_eq_compl_starClosed_compl {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsOpen U) :
    starOpen U = (starClosed Uᶜ)ᶜ := by
  ext p
  rcases p with x | F
  · show x ∈ U ↔ ¬ x ∈ Uᶜ
    simp
  · have h := exists_subset_iff_compl_notMem_open F.2.1 hU
    show (∃ A ∈ F.1, A ⊆ U) ↔ ¬ (Uᶜ ∈ F.1)
    exact h

/-- Engelking 3.6.D.open-star-identities. For open sets `U₁`, `U₂` of a space `X`, the star operation of
the Wallman extension (defined on open sets as `U* = U ∪ {𝓕 ∈ 𝓕₀(X) : A ⊆ U for some A ∈ 𝓕}`) commutes with
finite unions of open sets. This is identity (9), the union half. -/
theorem starOpen_union_of_isOpen {X : Type u} [TopologicalSpace X] (U₁ U₂ : Set X)
    (hU₁ : IsOpen U₁) (hU₂ : IsOpen U₂) :
    starOpen (U₁ ∪ U₂) = starOpen U₁ ∪ starOpen U₂ := by
  rw [starOpen_eq_compl_starClosed_compl (hU₁.union hU₂), compl_union,
    starClosed_inter_eq_inter_starClosed hU₁.isClosed_compl hU₂.isClosed_compl, compl_inter,
    ← starOpen_eq_compl_starClosed_compl hU₁, ← starOpen_eq_compl_starClosed_compl hU₂]

/-- Engelking 3.6.D.open-star-identities. For open sets `U₁`, `U₂` of a space `X`, the star operation of
the Wallman extension commutes with finite intersections of open sets. This is identity (9), the
intersection half. -/
theorem starOpen_inter_of_isOpen {X : Type u} [TopologicalSpace X] (U₁ U₂ : Set X)
    (hU₁ : IsOpen U₁) (hU₂ : IsOpen U₂) :
    starOpen (U₁ ∩ U₂) = starOpen U₁ ∩ starOpen U₂ := by
  rw [starOpen_eq_compl_starClosed_compl (hU₁.inter hU₂), compl_inter,
    starClosed_union_eq_union_starClosed hU₁.isClosed_compl hU₂.isClosed_compl, compl_union,
    ← starOpen_eq_compl_starClosed_compl hU₁, ← starOpen_eq_compl_starClosed_compl hU₂]

end Engelking

end I3_6_D_open_star_identities

section I3_6_D_point_ultrafilters

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the family `𝓕(x) = {A ∈ 𝒟(X) : x ∈ A}` of Engelking 3.6.D.point-ultrafilters. It is a construction
-- from this item only, so it is not in the glossary.
/-- Engelking 3.6.D.point-ultrafilters (local construction): for a point `x` of `X`, the family of closed sets
containing `x`. -/
def pointUltraFamily (X : Type u) [TopologicalSpace X] (x : X) : Set (Set X) :=
  {A | A ∈ closedFamily X ∧ x ∈ A}

/-- Engelking 3.6.D.point-ultrafilters: for a `T₁`-space `X` and a point `x`, the family of closed sets containing `x`
is an ultrafilter in `𝒟(X)`. -/
theorem pointUltraFamily_mem_ultrafilterFamily (X : Type u) [TopologicalSpace X] [T1Space X] (x : X) :
    pointUltraFamily X x ∈ ultrafilterFamily X := by
  show IsUltrafilterIn (closedFamily X) (pointUltraFamily X x)
  -- The closed sets through `x` form a filter in `𝒟(X)`.
  have hfilt : IsFilterIn (closedFamily X) (pointUltraFamily X x) :=
    { subset := fun _ hA => hA.1
      nonempty := ⟨univ, isClosed_univ, mem_univ x⟩
      empty_notMem := by
        rintro ⟨-, hx⟩
        exact hx
      inter_mem := by
        rintro A₁ ⟨h₁, hx₁⟩ A₂ ⟨h₂, hx₂⟩
        exact ⟨h₁.inter h₂, hx₁, hx₂⟩
      superset_mem := by
        rintro A ⟨-, hxA⟩ A₁ hA₁ hsub
        exact ⟨hA₁, hsub hxA⟩ }
  refine ⟨hfilt, fun G hG hsub => ?_⟩
  refine Set.Subset.antisymm ?_ hsub
  intro B hB
  refine ⟨hG.subset hB, ?_⟩
  by_contra hxB
  -- `{x}` is closed (T₁), so it lies in `G`; meeting it with `B` would give `∅ ∈ G`.
  have h1 : ({x} : Set X) ∈ G :=
    hsub (show ({x} : Set X) ∈ pointUltraFamily X x from ⟨isClosed_singleton, Set.mem_singleton x⟩)
  have h2 : B ∩ {x} ∈ G := hG.inter_mem B hB {x} h1
  have h3 : B ∩ {x} = ∅ := by
    ext y
    constructor
    · rintro ⟨hyB, hy⟩
      rw [Set.mem_singleton_iff] at hy
      rw [hy] at hyB
      exact absurd hyB hxB
    · intro hy
      simp at hy
  rw [h3] at h2
  exact hG.empty_notMem h2

/-- Engelking 3.6.D.point-ultrafilters: for a `T₁`-space `X` and a point `x`, the intersection of the closed sets
containing `x` is the one-point set `{x}`. -/
theorem sInter_pointUltraFamily (X : Type u) [TopologicalSpace X] [T1Space X] (x : X) :
    ⋂₀ pointUltraFamily X x = {x} := by
  apply Set.Subset.antisymm
  · intro y hy
    -- `{x}` is a closed set through `x`, so every `y` in the intersection equals `x`.
    exact Set.mem_sInter.mp hy {x} (show ({x} : Set X) ∈ pointUltraFamily X x from
      ⟨isClosed_singleton, Set.mem_singleton x⟩)
  · intro y hy
    rw [Set.mem_singleton_iff] at hy
    rw [hy]
    exact Set.mem_sInter.mpr fun A hA => by
      obtain ⟨-, hx⟩ := hA
      exact hx

/-- Engelking 3.6.D.point-ultrafilters: for a `T₁`-space `X` and an ultrafilter `F` in `𝒟(X)`, the intersection of `F`
is either empty or a one-point set. -/
theorem sInter_ultrafilter_empty_or_singleton (X : Type u) [TopologicalSpace X] [T1Space X]
    (F : Set (Set X)) (hF : F ∈ ultrafilterFamily X) :
    ⋂₀ F = ∅ ∨ ∃ x : X, ⋂₀ F = {x} := by
  by_cases hempty : ⋂₀ F = ∅
  · exact Or.inl hempty
  · right
    obtain ⟨y, hy⟩ := Set.ne_empty_iff_nonempty.mp hempty
    refine ⟨y, ?_⟩
    obtain ⟨hFf, hmax⟩ := (hF : IsUltrafilterIn (closedFamily X) F)
    -- Every member of `F` is closed and contains `y`, so `F` is contained in the point family of `y`.
    have hsub : F ⊆ pointUltraFamily X y := fun A hA =>
      ⟨hFf.subset hA, Set.mem_sInter.mp hy A hA⟩
    have hP : IsUltrafilterIn (closedFamily X) (pointUltraFamily X y) :=
      pointUltraFamily_mem_ultrafilterFamily X y
    -- Maximality of `F` forces `F = 𝓕(y)`.
    have heq : pointUltraFamily X y = F := hmax _ hP.1 hsub
    rw [← heq]
    exact sInter_pointUltraFamily X y

end Engelking

end I3_6_D_point_ultrafilters

section I3_6_D_remark_d

/-!
## Engelking 3.6.D.remark-d

Statements for the remark after Exercise 3.6.D(d) (items/3.6.json). The book does not prove the exercise
here; it says that it follows from Problems 3.12.20(c) and 3.12.24(c), which come later in the book.
The exercise's claim is therefore stated as a `Cited` proposition, and no theorem is stated for the remark.
Proofs are left as `sorry` at this stage (there are none to prove).
-/

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.6.D.remark-d. The claim of Exercise 3.6.D(d), which the remark says follows from later
problems: every Tychonoff space `Y` is, up to homeomorphism, the remainder of the Čech–Stone compactification
of some Tychonoff space `Z`. The identification `βZ \ Z = Y` is read as a homeomorphism. -/
def Cited.exercise_3_6_D_d : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y], IsTychonoff Y →
    ∃ (Z : Type u) (_ : TopologicalSpace Z) (hZ : IsTychonoff Z),
      Nonempty (↥(betaCompactification Z hZ).remainder ≃ₜ Y)

end Engelking

end I3_6_D_remark_d

section I3_6_D_remark_separable

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.D.remark-separable (cited from Problem 3.12.20(c) or 3.12.21(c), not proved here).
The separability hypothesis in 3.6.D(c) can be dropped. The statement is the version of 3.6.D(c)
for an arbitrary compact space `X`: the product `W × X` of the ordinal space `W` (glossary
`OrdinalW`) with `X` is a compactification of `W₀ × X` (glossary `ordinalW0`, embedded as a dense
subset), and it is the Čech–Stone compactification there. The last part is expressed by the
extension property, which the book characterises in 3.6.1: every continuous map from `W₀ × X` to
a compact space extends continuously over `W × X`. The product `X` is taken in the universe of the
quantified spaces (D6), and the test spaces `Z` are taken in that same universe. -/
def Cited.ordinalW_prod_isCechStone_compact : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsCompactSpace X →
    IsCompactSpace (OrdinalW × X) ∧ Dense (ordinalW0 ×ˢ (univ : Set X)) ∧
      ∀ (Z : Type u) [TopologicalSpace Z], IsCompactSpace Z →
        ∀ f : ↥ordinalW0 × X → Z, Continuous f →
          ∃ F : OrdinalW × X → Z, Continuous F ∧ ∀ p : ↥ordinalW0 × X, F (p.1.1, p.2) = f p

end Engelking

end I3_6_D_remark_separable

section I3_6_D_ultrafilter_characterization

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.D.ultrafilter-characterization. For a T₁-space `X` and a sub-family `F` of the closed sets `𝒟(X)`,
`F` is an ultrafilter in `𝒟(X)` if and only if it satisfies the three properties (1) `∅ ∉ F`, (2) `F` is closed under
pairwise intersections, and (3) every closed `A₀` meeting every member of `F` belongs to `F`. The T₁ hypothesis is the
standing assumption of the book's discussion of `𝒟(X)` in §3.6.D; it is not used in the argument. -/
theorem isUltrafilterIn_closedFamily_iff_properties {X : Type u} [TopologicalSpace X] [T1Space X]
    (F : Set (Set X)) (hF : F ⊆ closedFamily X) :
    IsUltrafilterIn (closedFamily X) F ↔
      (∅ ∉ F) ∧
      (∀ A₁ ∈ F, ∀ A₂ ∈ F, A₁ ∩ A₂ ∈ F) ∧
      (∀ A₀ ∈ closedFamily X, (∀ A ∈ F, (A₀ ∩ A).Nonempty) → A₀ ∈ F) := by
  have hcl : ∀ A : Set X, A ∈ closedFamily X ↔ IsClosed A := fun A => Iff.rfl
  unfold IsUltrafilterIn
  constructor
  · rintro ⟨hfil, hmax⟩
    refine ⟨hfil.empty_notMem, hfil.inter_mem, ?_⟩
    intro A₀ hA₀ hhit
    -- the filter generated by `F` and `A₀`: all closed `A ⊇ A₀ ∩ B` with `B ∈ F`
    let F' : Set (Set X) := {A | A ∈ closedFamily X ∧ ∃ B ∈ F, A₀ ∩ B ⊆ A}
    have hA₀c : IsClosed A₀ := (hcl A₀).1 hA₀
    have hBc : ∀ B ∈ F, IsClosed B := fun B hB => (hcl B).1 (hF hB)
    have hF'filt : IsFilterIn (closedFamily X) F' := by
      refine ⟨fun A hA => hA.1, ?_, ?_, ?_, ?_⟩
      · obtain ⟨B, hB⟩ := hfil.nonempty
        exact ⟨A₀ ∩ B, (hcl _).2 (hA₀c.inter (hBc B hB)), B, hB, subset_rfl⟩
      · intro hmem
        obtain ⟨-, B, hB, hsub⟩ := hmem
        obtain ⟨x, hx⟩ := hhit B hB
        exact hsub hx
      · intro A₁ hA₁ A₂ hA₂
        obtain ⟨hc1, B₁, hB₁, hs1⟩ := hA₁
        obtain ⟨hc2, B₂, hB₂, hs2⟩ := hA₂
        refine ⟨(hcl _).2 (((hcl _).1 hc1).inter ((hcl _).1 hc2)), B₁ ∩ B₂, hfil.inter_mem _ hB₁ _ hB₂, ?_⟩
        intro x hx
        exact ⟨hs1 ⟨hx.1, hx.2.1⟩, hs2 ⟨hx.1, hx.2.2⟩⟩
      · intro A hA A₁ hA₁ hAA₁
        obtain ⟨-, B, hB, hs⟩ := hA
        exact ⟨hA₁, B, hB, hs.trans hAA₁⟩
    have hFF' : F ⊆ F' := fun A hA => ⟨hF hA, A, hA, inter_subset_right⟩
    have hEq : F' = F := hmax F' hF'filt hFF'
    have hmem : A₀ ∈ F' := by
      obtain ⟨B, hB⟩ := hfil.nonempty
      exact ⟨hA₀, B, hB, inter_subset_left⟩
    rw [← hEq]
    exact hmem
  · rintro ⟨hempty, hinter, hsat⟩
    have hsup : ∀ A ∈ F, ∀ A₁ ∈ closedFamily X, A ⊆ A₁ → A₁ ∈ F := by
      intro A hA A₁ hA₁ hAA₁
      refine hsat A₁ hA₁ ?_
      intro B hB
      have hm := hinter A hA B hB
      obtain ⟨x, hx⟩ : (A ∩ B).Nonempty := by
        by_contra hne
        rw [Set.not_nonempty_iff_eq_empty] at hne
        exact hempty (hne ▸ hm)
      exact ⟨x, hAA₁ hx.1, hx.2⟩
    have hunivF : univ ∈ F := by
      refine hsat univ ((hcl univ).2 isClosed_univ) ?_
      intro A hA
      rw [univ_inter]
      exact Set.ne_empty_iff_nonempty.1 (fun he => hempty (he ▸ hA))
    have hfil : IsFilterIn (closedFamily X) F :=
      ⟨hF, ⟨univ, hunivF⟩, hempty, hinter, hsup⟩
    refine ⟨hfil, fun F' hF' hsub => ?_⟩
    refine Set.Subset.antisymm ?_ hsub
    intro A hA
    have hAc : A ∈ closedFamily X := hF'.subset hA
    apply hsat A hAc
    intro B hB
    have hm : A ∩ B ∈ F' := hF'.inter_mem A hA B (hsub hB)
    obtain ⟨x, hx⟩ : (A ∩ B).Nonempty := by
      by_contra hne
      rw [Set.not_nonempty_iff_eq_empty] at hne
      exact hF'.empty_notMem (hne ▸ hm)
    exact ⟨x, hx⟩

end Engelking

end I3_6_D_ultrafilter_characterization

section I3_7_1

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.1. If `X` is a compact space and `Y` is a Hausdorff space, then the projection of
`X × Y` onto the second factor `Y` is a perfect mapping. -/
theorem isPerfectMapping_snd_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    {Y : Type u} [TopologicalSpace Y] (hX : IsCompactSpace X) (hY : T2Space Y) :
    IsPerfectMapping (Prod.snd : X × Y → Y) := by
  obtain ⟨hX2, hX3⟩ := hX
  have : T2Space X := hX2
  have : CompactSpace X := hX3
  have : T2Space Y := hY
  -- The domain `X × Y` is Hausdorff, being a product of Hausdorff spaces.
  refine ⟨inferInstance, ?_, fun y => ?_⟩
  · -- The projection along a compact factor is a closed mapping (Kuratowski's theorem).
    exact isClosedMapping_iff.2 ⟨continuous_snd, isClosedMap_snd_of_compactSpace⟩
  · -- Each fibre `X × {y}` is a product of compact sets, hence compact.
    have h : (Prod.snd ⁻¹' {y} : Set (X × Y)) = univ ×ˢ {y} := by
      ext p
      simp
    rw [h]
    exact isCompact_univ.prod isCompact_singleton

end Engelking

end I3_7_1

section I3_7_2

open Set Topology
namespace Engelking

/-- Engelking 3.7.2. If `f` is a perfect mapping, then the preimage under `f` of every compact
subspace of the codomain is a compact subspace of the domain. -/
theorem isCompactSpace_preimage_of_isPerfectMapping {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsPerfectMapping f)
    {Z : Set Y} (hZ : IsCompactSpace Z) :
    IsCompactSpace (f ⁻¹' Z) := by
  classical
  have hZc : IsCompact Z := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hZ).2
  -- The preimage is Hausdorff, since `X` is.
  have : T2Space X := hf.t2Space
  rw [isCompactSpace_iff]
  refine ⟨inferInstance, ?_⟩
  rw [← isCompact_iff_compactSpace]
  -- It suffices to handle an arbitrary open cover `{U i}` of `f⁻¹(Z)`.
  refine isCompact_of_finite_subcover fun {ι} U hUo hcov => ?_
  -- `UT T` is the union of the sets `U i` over a finite set `T` of indices.
  let UT : Finset ι → Set X := fun T => ⋃ i ∈ T, U i
  have hUTo : ∀ T, IsOpen (UT T) := fun T => isOpen_biUnion fun i _ => hUo i
  -- Each fiber over a point of `Z` lies in some `UT T`, by compactness of the fiber.
  have hfiber : ∀ z ∈ Z, ∃ T : Finset ι, f ⁻¹' {z} ⊆ UT T := by
    intro z hz
    have hsub : f ⁻¹' {z} ⊆ ⋃ i, U i := fun x hx =>
      hcov (show f x ∈ Z from (show f x = z from hx) ▸ hz)
    exact (hf.2.2 z).elim_finite_subcover U hUo hsub
  choose! Tf hTf using hfiber
  -- The sets `Y \ f(X \ UT T)` are open and cover `Z`.
  let V : Finset ι → Set Y := fun T => (f '' (UT T)ᶜ)ᶜ
  have hVo : ∀ T, IsOpen (V T) := by
    intro T
    exact isOpen_compl_iff.mpr (hf.2.1.2 _ (hUTo T).isClosed_compl)
  have hZcov : Z ⊆ ⋃ T, V T := by
    intro z hz
    refine mem_iUnion.mpr ⟨Tf z, ?_⟩
    rintro ⟨x, hxT, hfx⟩
    exact hxT (hTf z hz (show x ∈ f ⁻¹' {z} from hfx))
  obtain ⟨𝒯, h𝒯⟩ := hZc.elim_finite_subcover V hVo hZcov
  refine ⟨𝒯.biUnion id, ?_⟩
  intro x hx
  have hfxZ : f x ∈ Z := hx
  obtain ⟨T, hT𝒯, hfxV⟩ := mem_iUnion₂.mp (h𝒯 hfxZ)
  have hxT : x ∈ UT T := by
    by_contra hxT
    exact hfxV (mem_image_of_mem f hxT)
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxT
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_biUnion.mpr ⟨T, hT𝒯, hi⟩, hxi⟩

end Engelking

end I3_7_2

section I3_7_3

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.3. The composition of two perfect mappings is a perfect mapping: if `f : X → Y`
and `g : Y → Z` are perfect, then so is `g ∘ f : X → Z`. -/
theorem isPerfectMapping_comp_of_isPerfectMapping {X : Type u} [TopologicalSpace X]
    {Y : Type u} [TopologicalSpace Y] {Z : Type u} [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : IsPerfectMapping f) (hg : IsPerfectMapping g) :
    IsPerfectMapping (g ∘ f) := by
  -- The domain `X` is Hausdorff, as the domain of `f`.
  refine ⟨hf.t2Space, ?_, ?_⟩
  · -- A composition of closed mappings is closed; continuity of `g ∘ f` is immediate.
    rw [isClosedMapping_iff]
    exact ⟨hg.continuous.comp hf.continuous,
      (isClosedMapping_iff.1 hg.isAlmostPerfectMapping.1).2.comp
        (isClosedMapping_iff.1 hf.isAlmostPerfectMapping.1).2⟩
  · -- Each fibre `(g ∘ f)⁻¹'{z}` is the preimage under `f` of the compact fibre `g⁻¹'{z}`,
    -- so it is compact by Theorem 3.7.2.
    intro z
    -- The fibre `g⁻¹'{z}` is Hausdorff (as a subspace of the Hausdorff domain `Y` of `g`)
    -- and compact, so it is a compact space in Engelking's sense.
    have : T2Space Y := hg.t2Space
    have hZ : IsCompactSpace (g ⁻¹' {z}) :=
      isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 (hg.2.2 z)⟩
    have hpre : IsCompactSpace (f ⁻¹' (g ⁻¹' {z})) :=
      isCompactSpace_preimage_of_isPerfectMapping hf hZ
    have hfib : (g ∘ f) ⁻¹' {z} = f ⁻¹' (g ⁻¹' {z}) := rfl
    rw [hfib]
    exact isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hpre).2

end Engelking

end I3_7_3

section I3_7_4

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.7.4. A perfect mapping `f` from a subspace `S` of a Hausdorff space `Z` cannot be
extended to a continuous map on `Z`, provided `S` is dense in `Z` and is a proper subset of `Z`. -/
theorem not_exists_continuous_extension_of_isPerfectMapping
    {Z : Type u} [TopologicalSpace Z] {Y : Type v} [TopologicalSpace Y]
    (S : Set Z) {f : S → Y} (hf : IsPerfectMapping f)
    (hZ : T2Space Z) (hdense : Dense S) (hproper : S ≠ univ) :
    ¬ ∃ F : Z → Y, Continuous F ∧ ∀ x : S, F x = f x := by
  rintro ⟨F, hFc, hF⟩
  -- Step 1: `S` is closed. It then equals its closure, which is the whole space.
  have hclosed : IsClosed S := by
    rw [← closure_subset_iff_isClosed]
    intro z hz
    by_contra hzS
    -- The fibre of `f` over `F z` is a compact subset of `S`, hence of `Z`, and misses `z`.
    have hKc : IsCompact (Subtype.val '' (f ⁻¹' {F z})) :=
      (hf.2.2 (F z)).image continuous_subtypeVal
    have hzK : z ∉ Subtype.val '' (f ⁻¹' {F z}) := by
      rintro ⟨s, -, rfl⟩
      exact hzS s.2
    -- Separate the fibre from `z` by disjoint open sets `V ⊇ fibre` and `U ∋ z`.
    obtain ⟨V, U, hV, hU, hKV, hzU, hd⟩ := hKc.separation_of_notMem hzK
    -- The set of points of `S` outside `V`, viewed in `S`, is closed.
    have hCc : IsClosed (Subtype.val ⁻¹' Vᶜ : Set S) :=
      hV.isClosed_compl.preimage continuous_subtypeVal
    -- Its image under `f` is closed in `Y`, since `f` is a closed mapping.
    have hGc : IsClosed (f '' (Subtype.val ⁻¹' Vᶜ : Set S)) := hf.2.1.2 _ hCc
    -- `F` pulls this closed set back to a closed subset of `Z`.
    have hpre : IsClosed (F ⁻¹' (f '' (Subtype.val ⁻¹' Vᶜ : Set S))) := hGc.preimage hFc
    -- `S ∩ Vᶜ` lies in that preimage.
    have hA : (Subtype.val '' (Subtype.val ⁻¹' Vᶜ : Set S)) ⊆
        F ⁻¹' (f '' (Subtype.val ⁻¹' Vᶜ : Set S)) := by
      rintro _ ⟨s, hs, rfl⟩
      exact ⟨s, hs, (hF s).symm⟩
    have hA' := closure_minimal hA hpre
    -- Since `z` is in the closure of `S` and `U` is a neighbourhood of `z` disjoint from `V`,
    -- `z` is in the closure of `S ∩ Vᶜ`.
    have hzA : z ∈ closure (Subtype.val '' (Subtype.val ⁻¹' Vᶜ : Set S)) := by
      rw [mem_closure_iff]
      intro W hW hzW
      obtain ⟨w, hwWU, hwS⟩ := mem_closure_iff.1 hz (W ∩ U) (hW.inter hU) ⟨hzW, hzU⟩
      refine ⟨w, hwWU.1, ⟨⟨w, hwS⟩, ?_, rfl⟩⟩
      exact fun hwV => Set.disjoint_left.1 hd hwV hwWU.2
    -- So `F z` lies in `f '' (S ∩ Vᶜ)`: `F z = f s` for some `s` outside `V`.
    obtain ⟨s, hs, hsF⟩ := hA' hzA
    -- But then `s` lies in the fibre of `F z`, which is inside `V`. Contradiction.
    exact hs (hKV ⟨s, hsF, rfl⟩)
  apply hproper
  rw [← hclosed.closure_eq]
  exact hdense.closure_eq

end Engelking

end I3_7_4

section I3_7_19

open Set Topology
namespace Engelking

universe u

/-- The set `Y \ f(X \ ⋃T)` of points all of whose preimages lie in the union of the members of
`T`. -/
private def traceSet {X Y : Type*} [TopologicalSpace X] (f : X → Y) (B : Set (Set X))
    (T : Finset B) : Set Y :=
  (f '' (⋃ i ∈ T, i.1)ᶜ)ᶜ

private lemma mem_traceSet_iff {X Y : Type*} [TopologicalSpace X] {f : X → Y} {B : Set (Set X)}
    {T : Finset B} {y : Y} : y ∈ traceSet f B T ↔ f ⁻¹' {y} ⊆ ⋃ i ∈ T, i.1 := by
  unfold traceSet
  constructor
  · intro hy z hz
    by_contra hzT
    exact hy ⟨z, hzT, by simpa using hz⟩
  · intro hy hm
    obtain ⟨z, hz, hzy⟩ := hm
    have hzf : z ∈ f ⁻¹' {y} := by simpa using hzy
    exact hz (hy hzf)

private lemma isOpen_traceSet {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) {B : Set (Set X)} (hBo : ∀ U ∈ B, IsOpen U)
    (T : Finset B) : IsOpen (traceSet f B T) := by
  unfold traceSet
  have hU : IsOpen (⋃ i ∈ T, i.1) := by
    have := isOpen_biUnion (s := (T : Set B)) (f := fun i : B => i.1)
      (fun i _ => hBo i.1 i.2)
    simpa using this
  exact (hf.2.1.2 _ hU.isClosed_compl).isOpen_compl

/-- Engelking 3.7.19. If a perfect mapping `f : X → Y` maps `X` onto `Y`, then the weight of `Y`
is at most the weight of `X`. -/
theorem weight_le_weight_of_isPerfectMapping_surjective {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsPerfectMapping f) (hs : Function.Surjective f) :
    weight Y ≤ weight X := by
  have : T2Space X := hf.1
  obtain ⟨B, hB, hBm⟩ := exists_isBase_mk_eq_weight (X := X)
  have hBo : ∀ U ∈ B, IsOpen U := (isBase_iff_forall_isNbhd.1 hB).1
  rcases lt_or_ge (weight X) Cardinal.aleph0 with hfin | hinf
  · -- finite weight: the domain is finite and discrete, so `Y` is too
    have : Finite B := Cardinal.lt_aleph0_iff_finite.1 (by rw [hBm]; exact hfin)
    have hXfin : Finite X := by
      refine Finite.of_injective (fun x : X => fun U : B => x ∈ U.1) ?_
      intro x x' h
      by_contra hne
      have hx : x ∈ ({x'}ᶜ : Set X) := by simpa using hne
      obtain ⟨U, hUB, hxU, hUsub⟩ :=
        (isBase_iff_forall_isNbhd.1 hB).2 x {x'}ᶜ ⟨isOpen_compl_singleton, hx⟩
      have hx'U : x' ∈ U := (Eq.to_iff (congrFun h ⟨U, hUB⟩)).1 hxU
      exact (hUsub hx'U) (Set.mem_singleton x')
    have : Finite X := hXfin
    have hsingX : ∀ x : X, IsOpen ({x} : Set X) := fun x =>
      isClosed_compl_iff.mp (Set.toFinite _).isClosed
    have : Finite Y := Finite.of_surjective f hs
    have : T1Space Y := ⟨fun y => by
      have h := hf.2.1.2 _ (hf.2.2 y).isClosed
      rwa [Set.image_preimage_eq _ hs] at h⟩
    have hsingY : ∀ y : Y, IsOpen ({y} : Set Y) := fun y =>
      isClosed_compl_iff.mp (Set.toFinite _).isClosed
    have hBY : IsBase (Set.range fun y : Y => ({y} : Set Y)) := by
      refine isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩
      · rintro _ ⟨y, rfl⟩
        exact hsingY y
      · intro y V hyV
        exact ⟨{y}, ⟨y, rfl⟩, Set.mem_singleton y, Set.singleton_subset_iff.2 hyV.2⟩
    have hYX : Cardinal.mk Y ≤ Cardinal.mk X := Cardinal.mk_le_of_surjective hs
    have hsing : ∀ x : X, ∃ V ∈ B, x ∈ V ∧ V ⊆ {x} := fun x =>
      (isBase_iff_forall_isNbhd.1 hB).2 x {x} ⟨hsingX x, Set.mem_singleton x⟩
    choose V hVB hxV hVx using hsing
    have hXB : Cardinal.mk X ≤ Cardinal.mk B := by
      refine Cardinal.mk_le_of_injective (f := fun x : X => (⟨V x, hVB x⟩ : B)) ?_
      intro x x' h
      have hv : V x = V x' := congrArg Subtype.val h
      have hx' : x' ∈ V x := by rw [hv]; exact hxV x'
      exact (Set.mem_singleton_iff.mp (hVx x hx')).symm
    calc weight Y ≤ Cardinal.mk (Set.range fun y : Y => ({y} : Set Y)) := weight_le_mk hBY
      _ ≤ Cardinal.mk Y := Cardinal.mk_range_le
      _ ≤ Cardinal.mk X := hYX
      _ ≤ Cardinal.mk B := hXB
      _ = weight X := hBm
  · -- infinite weight: the traces of finite unions of base sets form a base of `Y`
    have : Infinite B := Cardinal.infinite_iff.2 (by rw [hBm]; exact hinf)
    have hBase : IsBase (Set.range (traceSet f B)) := by
      refine isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩
      · rintro _ ⟨T, rfl⟩
        exact isOpen_traceSet hf hBo T
      · intro y V hyV
        obtain ⟨hV, hyV⟩ := hyV
        have hK : IsCompact (f ⁻¹' {y}) := hf.2.2 y
        have hcov : f ⁻¹' {y} ⊆ ⋃ i : {i : B // i.1 ⊆ f ⁻¹' V}, i.1.1 := by
          intro x hx
          have hfx : f x = y := by simpa using hx
          have hxV : x ∈ f ⁻¹' V := by
            rw [Set.mem_preimage, hfx]
            exact hyV
          obtain ⟨U, hUB, hxU, hUV⟩ :=
            (isBase_iff_forall_isNbhd.1 hB).2 x (f ⁻¹' V) ⟨hV.preimage hf.continuous, hxV⟩
          exact Set.mem_iUnion.2 ⟨⟨⟨U, hUB⟩, hUV⟩, hxU⟩
        obtain ⟨t, ht⟩ := hK.elim_finite_subcover
          (fun i : {i : B // i.1 ⊆ f ⁻¹' V} => i.1.1) (fun i => hBo i.1.1 i.1.2) hcov
        let T : Finset B := t.map (Function.Embedding.subtype _)
        have hTsub : ∀ j ∈ T, j.1 ⊆ f ⁻¹' V := by
          intro j hj
          obtain ⟨i, _, rfl⟩ := Finset.mem_map.1 hj
          exact i.2
        have hTcov : f ⁻¹' {y} ⊆ ⋃ j ∈ T, j.1 := by
          intro x hx
          obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.1 (ht hx)
          exact Set.mem_iUnion₂.2 ⟨Function.Embedding.subtype _ i, Finset.mem_map_of_mem (Function.Embedding.subtype _) hi, hxi⟩
        refine ⟨traceSet f B T, ⟨T, rfl⟩, mem_traceSet_iff.2 hTcov, ?_⟩
        intro z hz
        obtain ⟨x, rfl⟩ := hs z
        have hxT := (mem_traceSet_iff.1 hz) (show x ∈ f ⁻¹' {f x} by simp)
        obtain ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.1 hxT
        exact hTsub j hj hxj
    calc weight Y ≤ Cardinal.mk (Set.range (traceSet f B)) := weight_le_mk hBase
      _ ≤ Cardinal.mk (Finset B) := Cardinal.mk_range_le
      _ = Cardinal.mk B := Cardinal.mk_finset_of_infinite _
      _ = weight X := hBm

end Engelking

end I3_7_19

section I3_7_21

open Set Topology
namespace Engelking

universe u

/-- If `f` is a perfect mapping onto `Y` (closed, with compact fibres, from a Hausdorff space), then
`Y` is Hausdorff: fibres over distinct points are disjoint compact sets, and their preimages under
the closed map `f` can be separated by open sets whose complements' images are open. -/
private theorem t2Space_of_closed_compact_fibres {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space X] {f : X → Y} (hsurj : Function.Surjective f)
    (hcl : IsClosedMap f) (hfib : ∀ y : Y, IsCompact (f ⁻¹' {y})) : T2Space Y := by
  refine ⟨fun y₁ y₂ hne => ?_⟩
  have hdisj : Disjoint (f ⁻¹' {y₁}) (f ⁻¹' {y₂}) := by
    refine Set.disjoint_left.2 fun x h₁ h₂ => hne ?_
    have e₁ : f x = y₁ := h₁
    have e₂ : f x = y₂ := h₂
    exact e₁.symm.trans e₂
  obtain ⟨A, B, hA, hB, hF₁, hF₂, hAB⟩ := SeparatedNhds.of_isCompact_isCompact (hfib y₁) (hfib y₂)
    hdisj
  refine ⟨(f '' Aᶜ)ᶜ, (f '' Bᶜ)ᶜ, (hcl _ hA.isClosed_compl).isOpen_compl,
    (hcl _ hB.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨x, hx, hfx⟩
    exact hx (hF₁ (show f x = y₁ from hfx))
  · rintro ⟨x, hx, hfx⟩
    exact hx (hF₂ (show f x = y₂ from hfx))
  · refine Set.disjoint_left.2 fun z hz₁ hz₂ => ?_
    obtain ⟨x, hx⟩ := hsurj z
    have hxA : x ∈ A := by
      by_contra h
      exact hz₁ ⟨x, h, hx⟩
    have hxB : x ∈ B := by
      by_contra h
      exact hz₂ ⟨x, h, hx⟩
    exact Set.disjoint_left.1 hAB hxA hxB

/-- Engelking 3.7.21. Local compactness is an invariant of perfect mappings: if `f` is a perfect
mapping of `X` onto `Y` and `X` is locally compact, then `Y` is locally compact. -/
theorem isLocallyCompactSpace_isInvariantOf_perfectMapping :
    IsInvariantOf (IsLocallyCompactSpace : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM hf hsurj hXl
  have hM' : IsPerfectMapping f := hM
  obtain ⟨hT2X, hcl, hfib⟩ := hM'
  have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hXl
  have : T2Space Y := t2Space_of_closed_compact_fibres hsurj hcl.2 hfib
  intro y
  -- A compact fibre has an open neighbourhood `V` with compact closure.
  obtain ⟨V, hVo, hfV, -, hVc⟩ :=
    exists_open_between_and_isCompact_closure (hfib y) isOpen_univ (subset_univ _)
  -- The complement of the image of `Vᶜ` is an open neighbourhood of `y`.
  set W : Set Y := (f '' Vᶜ)ᶜ with hWdef
  have hWo : IsOpen W := (hcl.2 _ hVo.isClosed_compl).isOpen_compl
  have hyW : y ∈ W := by
    rintro ⟨x, hx, hfx⟩
    exact hx (hfV (show f x = y from hfx))
  -- Every point of `W` has a preimage in `V`, so `W` lies in the image of `closure V`.
  have hsub : W ⊆ f '' closure V := by
    intro z hz
    obtain ⟨x, hx⟩ := hsurj z
    have hxV : x ∈ V := by
      by_contra h
      exact hz ⟨x, h, hx⟩
    exact ⟨x, subset_closure hxV, hx⟩
  have hKc : IsCompact (f '' closure V) := hVc.image hf
  have hclosedW : closure W ⊆ f '' closure V :=
    closure_minimal hsub (hcl.2 _ isClosed_closure)
  have hCW : IsCompact (closure W) := hKc.of_isClosed_subset isClosed_closure hclosedW
  exact ⟨W, ⟨hWo, hyW⟩, ⟨inferInstance, isCompact_iff_compactSpace.1 hCW⟩⟩

end Engelking

end I3_7_21

section I3_7_22

open Set Topology
namespace Engelking

universe u

/-- The fold map from the disjoint sum of a locally finite closed cover to the space is proper.
Fibres are finite, and images of closed sets are locally finite unions of closed sets. -/
private theorem sigma_fold_isProperMap {X : Type u} [TopologicalSpace X] {S : Type u}
    (F : S → Set X) (hClosed : ∀ s, IsClosed (F s)) (hLF : LocallyFiniteFamily F) :
    IsProperMap (fun p : (Σ s, ↥(F s)) => p.2.val) := by
  have hcl : IsClosedMap (fun p : (Σ s, ↥(F s)) => p.2.val) := by
    intro C hC
    have hEq : (fun p : (Σ s, ↥(F s)) => p.2.val) '' C
        = ⋃ s, Subtype.val '' ((fun y : ↥(F s) => (⟨s, y⟩ : Σ s, ↥(F s))) ⁻¹' C) := by
      ext x
      constructor
      · rintro ⟨⟨s, y⟩, hp, rfl⟩
        exact Set.mem_iUnion.2 ⟨s, y, hp, rfl⟩
      · intro hx
        obtain ⟨s, y, hp, rfl⟩ := Set.mem_iUnion.1 hx
        exact ⟨⟨s, y⟩, hp, rfl⟩
    rw [hEq]
    have hLF' : LocallyFinite F := locallyFiniteFamily_iff.1 hLF
    refine LocallyFinite.isClosed_iUnion (hLF'.subset fun s => ?_) fun s => ?_
    · rintro _ ⟨y, _, rfl⟩
      exact y.2
    · exact (hClosed s).isClosedEmbedding_subtypeVal.isClosedMap _
        (hC.preimage continuous_sigmaMk)
  have hfib : ∀ x : X, IsCompact ((fun p : (Σ s, ↥(F s)) => p.2.val) ⁻¹' {x}) := by
    intro x
    obtain ⟨U, hU, hfin⟩ := hLF x
    apply Set.Finite.isCompact
    refine Set.Finite.of_finite_image (f := fun p : (Σ s, ↥(F s)) => p.1) (hfin.subset ?_) ?_
    · rintro _ ⟨⟨s, y⟩, hp, rfl⟩
      have hyx : (y : X) = x := hp
      exact ⟨y.val, by rw [hyx]; exact hU.2, y.2⟩
    · rintro ⟨s, y⟩ hp ⟨t, z⟩ hq hpq
      dsimp only at hpq
      subst hpq
      have h1 : (y : X) = x := hp
      have h2 : (z : X) = x := hq
      have hyz : y = z := Subtype.ext (h1.trans h2.symm)
      subst hyz
      rfl
  exact isProperMap_iff_isClosedMap_and_compact_fibers.2
    ⟨continuous_sigma fun s => continuous_subtypeVal, hcl, hfib⟩

/-- Engelking 3.7.22. Let `P` be a finitely additive topological property which is an invariant of
perfect mappings. If a space `X` is covered by finitely many closed subspaces, each Hausdorff and
having `P`, then `X` has `P`. -/
theorem finitelyAdditive_invariant_perfect_of_finite_closed_cover
    {P : SpaceProperty.{u}}
    (hTop : IsTopologicalProperty P)
    (hFin : IsFinitelyAdditive P)
    (hPerf : IsInvariantOf P perfectMappingClass)
    (X : Type u) [TopologicalSpace X]
    {S : Type u} (hS : Finite S) (F : S → Set X)
    (hClosed : ∀ s, IsClosed (F s))
    (hCover : IsCover F)
    (hT2 : ∀ s, T2Space ↥(F s))
    (hP : ∀ s, P ↥(F s)) :
    P X := by
  have _ := hTop -- not needed: finite additivity and invariance suffice
  have : ∀ s, T2Space ↥(F s) := hT2
  have : Finite S := hS
  have hLF : LocallyFiniteFamily F :=
    locallyFiniteFamily_iff.2 (locallyFinite_of_finite F)
  have hsig : P (Σ s, ↥(F s)) := hFin S (fun s => ↥(F s)) hS hP
  have hproper := sigma_fold_isProperMap F hClosed hLF
  have : T2Space (Σ s, ↥(F s)) := inferInstance
  have hsurj : Function.Surjective (fun p : (Σ s, ↥(F s)) => p.2.val) := by
    intro x
    have hx : x ∈ ⋃ s, F s := hCover ▸ Set.mem_univ x
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
    exact ⟨⟨s, ⟨x, hs⟩⟩, rfl⟩
  exact hPerf (Σ s, ↥(F s)) X (fun p => p.2.val)
    (isPerfectMapping_iff_isProperMap.2 ⟨inferInstance, hproper⟩)
    (continuous_sigma fun s => continuous_subtypeVal) hsurj hsig

/-- Engelking 3.7.22. Let `P` be an additive topological property which is an invariant of perfect
mappings. If a space `X` is covered by a locally finite family of closed subspaces, each Hausdorff
and having `P`, then `X` has `P`. -/
theorem additive_invariant_perfect_of_locallyFinite_closed_cover
    {P : SpaceProperty.{u}}
    (hTop : IsTopologicalProperty P)
    (hAdd : IsAdditive P)
    (hPerf : IsInvariantOf P perfectMappingClass)
    (X : Type u) [TopologicalSpace X]
    {S : Type u} (F : S → Set X)
    (hClosed : ∀ s, IsClosed (F s))
    (hLF : LocallyFiniteFamily F)
    (hCover : IsCover F)
    (hT2 : ∀ s, T2Space ↥(F s))
    (hP : ∀ s, P ↥(F s)) :
    P X := by
  have _ := hTop -- not needed: additivity and invariance suffice
  have : ∀ s, T2Space ↥(F s) := hT2
  have hsig : P (Σ s, ↥(F s)) := hAdd S (fun s => ↥(F s)) hP
  have hproper := sigma_fold_isProperMap F hClosed hLF
  have : T2Space (Σ s, ↥(F s)) := inferInstance
  have hsurj : Function.Surjective (fun p : (Σ s, ↥(F s)) => p.2.val) := by
    intro x
    have hx : x ∈ ⋃ s, F s := hCover ▸ Set.mem_univ x
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
    exact ⟨⟨s, ⟨x, hs⟩⟩, rfl⟩
  exact hPerf (Σ s, ↥(F s)) X (fun p => p.2.val)
    (isPerfectMapping_iff_isProperMap.2 ⟨inferInstance, hproper⟩)
    (continuous_sigma fun s => continuous_subtypeVal) hsurj hsig

end Engelking

end I3_7_22

section I3_7_23

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.23. Regularity is an inverse invariant of perfect mappings: if `f : X → Y` is a
perfect mapping of `X` onto `Y` and `Y` is regular, then `X` is regular. This is the statement
`IsInverseInvariantOf` (1.4.D) for the class of perfect mappings (3.7.D.perfect-property). -/
theorem isInverseInvariantOf_isRegularSpace_perfectMapping :
    IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsRegularSpace X)
      perfectMappingClass := by
  intro X Y _ _ f hf hcont _ hY
  have hfp : IsPerfectMapping f := hf
  have hY' : IsRegularSpace Y := hY
  show IsRegularSpace X
  have : T2Space X := hfp.t2Space
  unfold IsRegularSpace
  refine ⟨inferInstance, ?_⟩
  intro x F hF hx
  -- The fibre through `x` meets `F` in a compact set missing `x`.
  have hB : IsCompact (F ∩ f ⁻¹' {f x}) := (hfp.2.2 (f x)).inter_left hF
  have hAB : ({x} : Set X) ∩ (F ∩ f ⁻¹' {f x}) = ∅ :=
    Set.singleton_inter_eq_empty.2 fun h => hx h.1
  obtain ⟨U1, V1, hU1, hV1, hxU1, hFV1, hd1⟩ :=
    isCompact_isCompact_separated_of_t2Space isCompact_singleton hB hAB
  -- The image of `F \ V1` is closed and misses `f x`, so regularity of `Y` separates them.
  have hcl : IsClosed (f '' (F \ V1)) := hfp.2.1.2 _ (hF.sdiff hV1)
  have hnot : f x ∉ f '' (F \ V1) := by
    rintro ⟨y, ⟨hyF, hyV⟩, hfy⟩
    exact hyV (hFV1 ⟨hyF, hfy⟩)
  obtain ⟨U2, V2, hU2, hV2, hfxU2, hFV2, hd2⟩ := hY'.2 (f x) (f '' (F \ V1)) hcl hnot
  refine ⟨U1 ∩ f ⁻¹' U2, V1 ∪ f ⁻¹' V2, hU1.inter (hU2.preimage hcont),
    hV1.union (hV2.preimage hcont), ⟨hxU1 rfl, hfxU2⟩, ?_, ?_⟩
  · intro y hy
    by_cases h : y ∈ V1
    · exact Or.inl h
    · exact Or.inr (hFV2 ⟨y, ⟨hy, h⟩, rfl⟩)
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro z ⟨⟨hz1, hz2⟩, hz3 | hz3⟩
    · exact (Set.eq_empty_iff_forall_notMem.1 hd1) z ⟨hz1, hz3⟩
    · exact (Set.eq_empty_iff_forall_notMem.1 hd2) (f z) ⟨hz2, hz3⟩

end Engelking

end I3_7_23

section I3_7_24

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.24. Compactness is an inverse invariant of perfect mappings: if `f : X → Y` is a
perfect mapping of `X` onto `Y` and `Y` is compact, then `X` is compact. This is the statement
`IsInverseInvariantOf` (1.4.D) for the class of perfect mappings (3.7.D.perfect-property). -/
theorem isInverseInvariantOf_isCompactSpace_perfectMapping :
    IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsCompactSpace X)
      perfectMappingClass := by
  -- A perfect preimage of the whole compact space `Y` is compact, by 3.7.2 with `Z = Y`.
  intro X Y _ _ f hf _ _ hY
  have hYc : CompactSpace Y := hY.2
  have hYt : T2Space Y := hY.1
  have hZ : IsCompactSpace ↥(Set.univ : Set Y) :=
    ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_univ⟩
  have h2 := isCompactSpace_preimage_of_isPerfectMapping hf hZ
  rw [Set.preimage_univ] at h2
  exact ⟨hf.t2Space, isCompact_univ_iff.1 (isCompact_iff_compactSpace.2 h2.2)⟩

/-- Engelking 3.7.24. Local compactness is an inverse invariant of perfect mappings: if `f : X → Y`
is a perfect mapping of `X` onto `Y` and `Y` is locally compact, then `X` is locally compact. This is
the statement `IsInverseInvariantOf` (1.4.D) for the class of perfect mappings
(3.7.D.perfect-property). -/
theorem isInverseInvariantOf_isLocallyCompactSpace_perfectMapping :
    IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsLocallyCompactSpace X)
      perfectMappingClass := by
  -- Every point `x` has the open neighbourhood `f⁻¹(U)`, where `U` is a neighbourhood of `f x`
  -- with compact closure. Its closure lies in the compact set `f⁻¹(cl U)` and is closed in it.
  intro X Y _ _ f hf _ _ hY
  unfold IsLocallyCompactSpace at hY ⊢
  intro x
  obtain ⟨U, ⟨hUo, hfxU⟩, hUc⟩ := hY (f x)
  have hK : IsCompactSpace ↥(f ⁻¹' closure U) := isCompactSpace_preimage_of_isPerfectMapping hf hUc
  have hKc : IsCompact (f ⁻¹' closure U) := isCompact_iff_compactSpace.2 hK.2
  have hVo : IsOpen (f ⁻¹' U) := hUo.preimage hf.continuous
  have hxV : x ∈ f ⁻¹' U := hfxU
  refine ⟨f ⁻¹' U, ⟨hVo, hxV⟩, ?_⟩
  have hcl : IsCompact (closure (f ⁻¹' U)) :=
    hKc.of_isClosed_subset isClosed_closure (hf.continuous.closure_preimage_subset U)
  have hXt : T2Space X := hf.t2Space
  exact ⟨inferInstance, isCompact_iff_compactSpace.1 hcl⟩

end Engelking

end I3_7_24

section I3_7_29

open Set Topology
namespace Engelking

universe u

/-- Helper: the fold map `M ⊕ X → X` (inclusion on the piece `M`, identity on `X`). -/
private def foldMap {X : Type u} [TopologicalSpace X] (M : Set X) : M ⊕ X → X :=
  Sum.elim Subtype.val id

/-- Helper: the fold map is a perfect mapping when `X` is Hausdorff and `M` is closed. -/
private theorem foldMap_isPerfectMapping {X : Type u} [TopologicalSpace X] (hT2 : T2Space X)
    (M : Set X) (hM : IsClosed M) : IsPerfectMapping (foldMap M) := by
  refine isPerfectMapping_iff.2 ⟨inferInstance, ?_, ?_⟩
  · rw [isClosedMapping_iff]
    refine ⟨?_, ?_⟩
    · unfold foldMap
      exact continuous_sumElim.2 ⟨continuous_subtypeVal, continuous_id⟩
    · unfold foldMap
      rw [isClosedMap_sum]
      exact ⟨hM.isClosedEmbedding_subtypeVal.isClosedMap, IsClosedMap.id⟩
  · intro y
    have hsub : foldMap M ⁻¹' {y} ⊆ {Sum.inr y} ∪ Sum.inl '' (Subtype.val ⁻¹' {y}) := by
      rintro (a | b) h
      · exact Or.inr ⟨a, h, rfl⟩
      · exact Or.inl (by simpa [foldMap] using h)
    have hsubs : (Subtype.val ⁻¹' {y} : Set M).Subsingleton :=
      fun a ha b hb => Subtype.ext (ha.trans hb.symm)
    exact (((Set.finite_singleton _).union (hsubs.finite.image _)).subset hsub).isCompact

/-- Engelking 3.7.29. For a topological property `P` that is an inverse invariant of perfect
mappings and hereditary with respect to clopen subsets: every closed subspace of a Hausdorff
space with `P` has `P`. -/
theorem hasProperty_closed_subspace_of_hausdorff {P : SpaceProperty.{u}}
    (hPtop : IsTopologicalProperty P)
    (hPinv : IsInverseInvariantOf P perfectMappingClass)
    (hPclopen : ∀ (X : Type u) [TopologicalSpace X], P X → ∀ M : Set X, IsClopen M → P M) :
    ∀ (X : Type u) [TopologicalSpace X], T2Space X → P X →
      ∀ M : Set X, IsClosed M → P M := by
  intro X _ hT2 hPX M hM
  -- The sum `M ⊕ X` maps perfectly onto `X`, so it has `P`.
  have hsum : P (M ⊕ X) :=
    hPinv (M ⊕ X) X (foldMap M) (foldMap_isPerfectMapping hT2 M hM)
      (foldMap_isPerfectMapping hT2 M hM).continuous
      (fun x => ⟨Sum.inr x, rfl⟩) hPX
  -- The copy of `M` inside the sum is clopen, hence has `P`.
  have hS : P (Set.range (Sum.inl : M → M ⊕ X)) :=
    hPclopen (M ⊕ X) hsum _ isClopen_range_inl
  -- `M` is homeomorphic to that copy, so `M` has `P` as well.
  exact (isTopologicalProperty_iff.1 hPtop _ _ (homeomorphic_iff_nonempty.2 ⟨Topology.IsEmbedding.inl.toHomeomorph⟩)).2 hS

end Engelking

end I3_7_29

section I3_7_D_complete_regularity_not_invariant

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.complete-regularity-not-invariant (cited from Exercise 3.7.D): complete regularity
(Tychonoff, `IsTychonoff`) is not an invariant of perfect mappings. That is, it is not the case that for
every perfect mapping `f : X → Y` of `X` onto `Y`, if `X` is Tychonoff then so is `Y`. The book does not
prove this here and relies on Exercise 3.7.D, which comes later in the book. -/
def Cited.complete_regularity_not_invariant_of_perfect : Prop :=
  ¬ IsInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsTychonoff X) perfectMappingClass

end Engelking

end I3_7_D_complete_regularity_not_invariant

section I3_7_D_first_second_countability

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.first-second-countability (cited from Exercise 3.7.F): first-countability is not an
inverse invariant of perfect mappings. That is, it is not the case that for every perfect mapping
`f : X → Y` onto `Y`, if `Y` is first-countable then so is `X`. The book does not prove this here and
relies on Exercise 3.7.F, which comes later in the book. -/
def Cited.firstCountable_not_inverseInvariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => FirstCountable X) perfectMappingClass

/-- Engelking 3.7.D.first-second-countability (cited from Exercise 3.7.F): second-countability is not an
inverse invariant of perfect mappings. That is, it is not the case that for every perfect mapping
`f : X → Y` onto `Y`, if `Y` is second-countable then so is `X`. The book does not prove this here and
relies on Exercise 3.7.F, which comes later in the book. -/
def Cited.secondCountable_not_inverseInvariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => SecondCountable X) perfectMappingClass

end Engelking

end I3_7_D_first_second_countability

section I3_7_D_one_to_one_embedding

open Set Topology
namespace Engelking

/-- Engelking 3.7.D.one-to-one-embedding. For an injective map `f` defined on a Hausdorff space,
being perfect is equivalent to being a homeomorphic embedding with closed range. -/
theorem isPerfectMapping_iff_isEmbedding_and_isClosed_range {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] {f : X → Y}
    (hf : Function.Injective f) :
    IsPerfectMapping f ↔ Topology.IsEmbedding f ∧ IsClosed (Set.range f) := by
  -- With a Hausdorff domain, perfectness is the same as properness.
  have key : IsPerfectMapping f ↔ IsProperMap f := by
    rw [isPerfectMapping_iff_isProperMap]
    exact ⟨fun h => h.2, fun h => ⟨inferInstance, h⟩⟩
  rw [key]
  constructor
  · intro hp
    -- An injective continuous closed map is a closed embedding.
    have hce : Topology.IsClosedEmbedding f :=
      Topology.IsClosedEmbedding.of_continuous_injective_isClosedMap hp.continuous hf hp.isClosedMap
    exact ⟨hce.isEmbedding, hce.isClosed_range⟩
  · rintro ⟨hemb, hcl⟩
    -- A closed embedding is proper.
    exact (⟨hemb, hcl⟩ : Topology.IsClosedEmbedding f).isProperMap

/-- Engelking 3.7.D.one-to-one-embedding. For a subspace `M` of a Hausdorff space `X`, the inclusion
`i_M : M → X` is a perfect mapping exactly when `M` is Hausdorff and `M` is closed in `X`
(`closure M = M`). -/
theorem isPerfectMapping_subtypeVal_iff {X : Type*} [TopologicalSpace X] [T2Space X] (M : Set X) :
    IsPerfectMapping (Subtype.val : M → X) ↔ T2Space M ∧ closure M = M := by
  rw [isPerfectMapping_iff_isProperMap, closure_eq_iff_isClosed]
  refine and_congr_right fun _ => ⟨fun hP => ?_, fun hC => hC.isProperMap_subtypeVal⟩
  -- The range of the inclusion is `M`, and proper maps have closed range.
  have hr := hP.isClosed_range
  rwa [Subtype.range_coe] at hr

end Engelking

end I3_7_D_one_to_one_embedding

section I3_7_D_product_inverse_invariance

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.product-inverse-invariance. If a property `P` of spaces is an inverse invariant
of the perfect mappings, then for a compact space `X` and a Hausdorff space `Y` with `P`, the
product `X × Y` has `P`. The statement follows from 3.7.1, which says that the projection
`X × Y → Y` is perfect.

Degenerate case (D7): when `X` is empty the product is empty, and the projection is not onto `Y`
unless `Y` is empty. The hypothesis `[Nonempty X]` excludes this case, as the book tacitly does. -/
theorem prod_hasProperty_of_isInverseInvariantOf {P : SpaceProperty.{u}}
    (hP : IsInverseInvariantOf P perfectMappingClass)
    {X : Type u} [TopologicalSpace X] [Nonempty X] (hX : IsCompactSpace X)
    {Y : Type u} [TopologicalSpace Y] (hY : T2Space Y) (hPY : P Y) :
    P (X × Y) := by
  -- By 3.7.1 the projection `X × Y → Y` is perfect; it is continuous, and it is onto since `X`
  -- has a point to pair with each `y`. Inverse invariance then transfers `P` from `Y` to `X × Y`.
  obtain ⟨x0⟩ := ‹Nonempty X›
  exact hP (X × Y) Y Prod.snd (isPerfectMapping_snd_of_isCompactSpace hX hY) continuous_snd
    (fun y => ⟨(x0, y), rfl⟩) hPY

end Engelking

end I3_7_D_product_inverse_invariance

section I3_7_D_separation_axioms_not_inverse

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.separation-axioms-not-inverse. Cited from Exercise 3.7.D and Problem 3.12.20(e),
Example 5.1.40 and the notes to this section, none proved here): complete regularity (`IsTychonoff`)
is not an inverse invariant of perfect mappings. That is, there is a perfect mapping `f : X → Y` onto
`Y` such that `Y` is Tychonoff but `X` is not. -/
def Cited.tychonoff_not_inverse_invariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsTychonoff X) perfectMappingClass

/-- Engelking 3.7.D.separation-axioms-not-inverse. Cited from Problem 3.12.20(e) or Example 5.1.40,
not proved here): normality (`IsNormalSpace`) is not an inverse invariant of perfect mappings. That
is, there is a perfect mapping `f : X → Y` onto `Y` such that `Y` is normal but `X` is not. -/
def Cited.normal_not_inverse_invariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsNormalSpace X) perfectMappingClass

/-- Engelking 3.7.D.separation-axioms-not-inverse, the claim for hereditary normality, as asserted
by the remark. Cited, not proved here: hereditary normality is not an inverse invariant of perfect
mappings. -/
def Cited.hereditarily_normal_not_inverse_invariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsHereditarilyNormal X)
    perfectMappingClass

/-- Engelking 3.7.D.separation-axioms-not-inverse, the claim for perfect normality, as asserted by
the remark. Cited, not proved here: perfect normality is not an inverse invariant of perfect
mappings. -/
def Cited.perfectly_normal_not_inverse_invariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsPerfectlyNormal X)
    perfectMappingClass

/-- Engelking 3.7.D.separation-axioms-not-inverse, the input the remark's reduction needs. The
remark says that the hereditary and perfect normality claims follow by mapping `I^c` onto a point,
and it points to Exercise 3.10.C(c). That exercise, as printed, concerns the square of the two-arrows
space, so this fact is an implicit premise of the remark and is not proved there. Cited, not proved
here: the Tychonoff cube of weight the continuum is not hereditarily normal. -/
def Cited.tychonoffCube_continuum_not_hereditarilyNormal : Prop :=
  ¬ IsHereditarilyNormal (TychonoffCube.{u} Cardinal.continuum.{u})

/-- Engelking 3.7.D.separation-axioms-not-inverse, the input the remark's reduction needs. As for
the hereditary case, the remark implicitly relies on this fact. Its pointer, Exercise 3.10.C(c),
concerns a different space. Cited, not proved here: the Tychonoff cube of weight the continuum is
not perfectly normal. -/
def Cited.tychonoffCube_continuum_not_perfectlyNormal : Prop :=
  ¬ IsPerfectlyNormal (TychonoffCube.{u} Cardinal.continuum.{u})

/-- A one-point space has the discrete topology, since Mathlib's topology on `PUnit` is `⊥`. -/
private instance discrete_punit : DiscreteTopology (PUnit.{u + 1}) := ⟨rfl⟩

/-- A discrete space is normal in the book's sense: every set is open, so the disjoint closed sets
themselves serve as disjoint open neighbourhoods, and `T₁` holds because the space is discrete. -/
private theorem isNormalSpace_of_discrete (Z : Type u) [TopologicalSpace Z] [DiscreteTopology Z] :
    IsNormalSpace Z :=
  ⟨inferInstance, fun _ _ _ _ hAB =>
    ⟨_, _, isOpen_discrete _, isOpen_discrete _, subset_rfl, subset_rfl, hAB⟩⟩

/-- The constant map of the Tychonoff cube `I^c` onto a one-point space is a perfect mapping. -/
theorem isPerfectMapping_tychonoffCube_continuum_toPoint :
    IsPerfectMapping (fun _ : TychonoffCube.{u} Cardinal.continuum.{u} => (PUnit.unit : PUnit.{u + 1})) := by
  refine ⟨inferInstance, ⟨continuous_const, fun F _ => isClosed_discrete _⟩, fun y => ?_⟩
  have : (fun _ : TychonoffCube.{u} Cardinal.continuum.{u} => (PUnit.unit : PUnit.{u + 1})) ⁻¹' {y} =
      Set.univ := by
    ext x
    simp [Subsingleton.elim y PUnit.unit]
  rw [this]
  exact isCompact_univ

/-- Engelking 3.7.D.separation-axioms-not-inverse. the constant map of the Tychonoff cube `I^c`
onto a one-point space is onto. -/
theorem surjective_tychonoffCube_continuum_toPoint :
    Function.Surjective
      (fun _ : TychonoffCube.{u} Cardinal.continuum.{u} => (PUnit.unit : PUnit.{u + 1})) := by
  intro y
  exact ⟨fun _ => 0, Subsingleton.elim _ _⟩

/-- Engelking 3.7.D.separation-axioms-not-inverse. a one-point space is hereditarily normal. -/
theorem isHereditarilyNormal_punit : IsHereditarilyNormal (PUnit.{u + 1}) := by
  intro M
  exact isNormalSpace_of_discrete M

/-- Engelking 3.7.D.separation-axioms-not-inverse. a one-point space is perfectly normal. -/
theorem isPerfectlyNormal_punit : IsPerfectlyNormal (PUnit.{u + 1}) :=
  ⟨isNormalSpace_of_discrete _, fun F _ => (isOpen_discrete F).isGδ⟩

/-- Engelking 3.7.D.separation-axioms-not-inverse. Hereditary normality is not an inverse invariant
of perfect mappings. The remark's argument maps `I^c` onto a one-point space, so the cited fact that
`I^c` is not hereditarily normal gives the claim. -/
theorem not_isInverseInvariantOf_isHereditarilyNormal
    (h : Cited.tychonoffCube_continuum_not_hereditarilyNormal.{u}) :
    Cited.hereditarily_normal_not_inverse_invariant_of_perfect.{u} := by
  intro hinv
  exact h (hinv _ _ _ isPerfectMapping_tychonoffCube_continuum_toPoint
    isPerfectMapping_tychonoffCube_continuum_toPoint.continuous
    surjective_tychonoffCube_continuum_toPoint isHereditarilyNormal_punit)

/-- Engelking 3.7.D.separation-axioms-not-inverse. Perfect normality is not an inverse invariant of
perfect mappings. The remark's argument maps `I^c` onto a one-point space, so the cited fact that
`I^c` is not perfectly normal gives the claim. -/
theorem not_isInverseInvariantOf_isPerfectlyNormal
    (h : Cited.tychonoffCube_continuum_not_perfectlyNormal.{u}) :
    Cited.perfectly_normal_not_inverse_invariant_of_perfect.{u} := by
  intro hinv
  exact h (hinv _ _ _ isPerfectMapping_tychonoffCube_continuum_toPoint
    isPerfectMapping_tychonoffCube_continuum_toPoint.continuous
    surjective_tychonoffCube_continuum_toPoint isPerfectlyNormal_punit)

end Engelking

end I3_7_D_separation_axioms_not_inverse

section I3_8_7

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.7. The image of a Lindelöf space under a continuous surjection onto a regular space
is a Lindelöf space. The target is assumed regular in Engelking's sense (so `T₁` included), as the
statement requires. -/
theorem isLindelofSpace_of_continuous_surjection_onto_regular {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f)
    (hX : IsLindelofSpace X) (hY : IsRegularSpace Y) :
    IsLindelofSpace Y := by
  -- Unpack the Lindelöf hypothesis on `X` into Mathlib's `T3Space` and `LindelofSpace`.
  have hX' : T3Space X ∧ LindelofSpace X := isLindelofSpace_iff_mathlib.mp hX
  -- The target is regular by hypothesis, hence `T3Space` in Mathlib's sense.
  have hYreg : T3Space Y := isRegularSpace_iff_t3Space.mp hY
  -- Continuous images of Lindelöf sets are Lindelöf; the image of `univ` is the range of `f`, i.e. `univ`.
  have hYL : LindelofSpace Y := by
    have hXu : IsLindelof (univ : Set X) := isLindelof_univ_iff.mpr hX'.2
    have himg := hXu.image hf
    rw [Set.image_univ, hsurj.range_eq] at himg
    exact isLindelof_univ_iff.mp himg
  -- Repackage as an Engelking Lindelöf space.
  exact isLindelofSpace_iff_mathlib.mpr ⟨hYreg, hYL⟩

end Engelking

end I3_8_7

section I3_8_8

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.8. Let `f` be a closed mapping of a regular space `X` into a space `Y`, and suppose
every fibre `f⁻¹(y)` has the Lindelöf property. Then the preimage under `f` of every subspace `Z` of `Y`
with the Lindelöf property again has the Lindelöf property. -/
theorem isLindelofSpace_preimage_of_isClosedMapping {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsClosedMapping f) (hX : IsRegularSpace X)
    (hfibres : ∀ y : Y, IsLindelofSpace ↥(f ⁻¹' {y}))
    (Z : Set Y) (hZ : IsLindelofSpace ↥Z) :
    IsLindelofSpace ↥(f ⁻¹' Z) := by
  -- Pass to Mathlib's `LindelofSpace` plus the regularity (`T3Space`) clause.
  rw [isLindelofSpace_iff_mathlib]
  have hX3 : T3Space X := isRegularSpace_iff_t3Space.mp hX
  -- Each fibre, and `Z`, is Lindelöf as a set of its ambient space.
  have hfib : ∀ y : Y, IsLindelof (f ⁻¹' {y}) := fun y =>
    isLindelof_iff_lindelofSpace.mpr (isLindelofSpace_iff_mathlib.mp (hfibres y)).2
  have hZL : IsLindelof Z :=
    isLindelof_iff_lindelofSpace.mpr (isLindelofSpace_iff_mathlib.mp hZ).2
  have hmain : IsLindelof (f ⁻¹' Z) := by
    rw [isLindelof_iff_countable_subcover]
    intro ι U hU hcov
    -- For each point `z` of `Z`, countably many `U i` cover the fibre over `z`. Their union `W`
    -- is open, and since `f` is closed, `Y \ f(X \ W)` is an open neighbourhood of `z` whose
    -- preimage lies in `W`.
    have key : ∀ z : Z, ∃ V : Set Y, IsOpen V ∧ (z : Y) ∈ V ∧
        ∃ r : Set ι, r.Countable ∧ f ⁻¹' V ⊆ ⋃ i ∈ r, U i := by
      intro z
      have hfsub : f ⁻¹' {(z : Y)} ⊆ ⋃ i, U i := fun x hx => by
        have hfxZ : f x ∈ Z := by
          rw [show f x = (z : Y) from hx]
          exact z.2
        exact hcov hfxZ
      obtain ⟨r, hrc, hr⟩ := (hfib z).elim_countable_subcover U hU hfsub
      have hWo : IsOpen (⋃ i ∈ r, U i) := isOpen_biUnion fun i _ => hU i
      have hAc : IsClosed (f '' (⋃ i ∈ r, U i)ᶜ) := hf.2 _ hWo.isClosed_compl
      refine ⟨(f '' (⋃ i ∈ r, U i)ᶜ)ᶜ, isOpen_compl_iff.mpr hAc, ?_, r, hrc, ?_⟩
      · intro hmem
        obtain ⟨x, hxW, hfx⟩ := hmem
        exact hxW (hr (show x ∈ f ⁻¹' {(z : Y)} from hfx))
      · intro x hx
        by_contra hxW
        exact hx ⟨x, hxW, rfl⟩
    choose V hVo hzV r hrc hsub using key
    -- The sets `V z` cover `Z`; by Lindelöfness of `Z` countably many suffice.
    have hcovZ : Z ⊆ ⋃ z : Z, V z := fun y hy =>
      mem_iUnion.mpr ⟨⟨y, hy⟩, hzV ⟨y, hy⟩⟩
    obtain ⟨s, hsc, hs⟩ := hZL.elim_countable_subcover (fun z : Z => V z) (fun z => hVo z) hcovZ
    refine ⟨⋃ z ∈ s, r z, hsc.biUnion fun z _ => hrc z, ?_⟩
    intro x hx
    have hfxZ : f x ∈ Z := hx
    obtain ⟨z, hzs, hfxz⟩ := mem_iUnion₂.mp (hs hfxZ)
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hsub z (show x ∈ f ⁻¹' V z from hfxz))
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨z, hzs, hi⟩, hxi⟩
  exact ⟨inferInstance, isLindelof_iff_lindelofSpace.mp hmain⟩

end Engelking

end I3_8_8

section I3_8_11

open Set Topology
namespace Engelking

universe u

/-- A point of an open set `A` in a regular space has an open neighbourhood whose closure lies in `A`. -/
private lemma exists_open_closure_subset_of_isOpen {X : Type u} [TopologicalSpace X] [RegularSpace X]
    {x : X} {A : Set X} (hA : IsOpen A) (hx : x ∈ A) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ closure U ⊆ A := by
  obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset (hA.mem_nhds hx)
  obtain ⟨U, hUt, hUo, hxU⟩ := mem_nhds_iff.1 ht
  exact ⟨U, hUo, hxU, (closure_minimal hUt htc).trans hts⟩

/-- Engelking 3.8.11. In a Lindelöf space, every open cover has an open refinement which is a
locally finite family of sets. Covers and refinements are unindexed families (D1), and local finiteness
is counted by index. -/
theorem exists_locallyFiniteSet_openCoverSet_refinement_of_isLindelofSpace
    {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X) (𝒰 : Set (Set X))
    (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧ LocallyFiniteSet 𝒱 := by
  obtain ⟨hT3, hL⟩ := isLindelofSpace_iff_mathlib.1 hX
  obtain ⟨hcov, hopen⟩ := h𝒰
  -- every point lies in a member of the cover
  have hmem : ∀ z : X, ∃ A ∈ 𝒰, z ∈ A := fun z => by
    have hz : z ∈ ⋃₀ 𝒰 := by rw [hcov]; exact mem_univ z
    obtain ⟨A, hA, hzA⟩ := mem_sUnion.1 hz
    exact ⟨A, hA, hzA⟩
  choose A hA hzA using hmem
  -- the regularity step: `z ∈ U z`, `closure (U z) ⊆ V z`, `V z ⊆ A z`
  have hshrink : ∀ z : X, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ z ∈ U ∧ closure U ⊆ V ∧ V ⊆ A z := by
    intro z
    obtain ⟨V, hVo, hzV, hVc⟩ := exists_open_closure_subset_of_isOpen (hopen (A z) (hA z)) (hzA z)
    obtain ⟨U, hUo, hzU, hUc⟩ := exists_open_closure_subset_of_isOpen hVo hzV
    exact ⟨U, V, hUo, hVo, hzU, hUc, subset_closure.trans hVc⟩
  choose U V hUo hVo hzU hUV hVA using hshrink
  -- a countable subcover `{U j}_{j ∈ r}` of the cover `{U z}_{z ∈ X}`
  obtain ⟨r, hrc, hr⟩ :=
    (isLindelof_univ : IsLindelof (univ : Set X)).elim_countable_subcover U hUo
      (fun x _ => mem_iUnion.2 ⟨x, hzU x⟩)
  have : Countable r := hrc.to_subtype
  -- enumerate the index set injectively by `ℕ`, playing the role of the book's indices `i`
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat r
  have hS : ∀ i : r, {j : r | f j < f i}.Finite := fun i =>
    (Set.finite_Iio (f i)).preimage hf.injOn
  -- the book's sets `W_i = V_{z_i} \ (closure U_{z_1} ∪ ... ∪ closure U_{z_{i-1}})`
  obtain ⟨W, hW⟩ : ∃ W : r → Set X, ∀ i : r,
      W i = V i.1 \ ⋃ j ∈ {j : r | f j < f i}, closure (U j.1) := ⟨_, fun i => rfl⟩
  have hWopen : ∀ i, IsOpen (W i) := fun i => by
    rw [hW i]
    exact (hVo i.1).sdiff ((hS i).isClosed_biUnion fun j _ => isClosed_closure)
  have hWV : ∀ i, W i ⊆ V i.1 := fun i => by
    rw [hW i]
    exact sdiff_subset
  have hWdisj : ∀ i j : r, f j < f i → Disjoint (W i) (closure (U j.1)) := fun i j h => by
    rw [hW i]
    refine Set.disjoint_left.2 fun y hy hyc => hy.2 ?_
    exact mem_iUnion₂.2 ⟨j, h, hyc⟩
  -- the sets `W_i` cover `X`: take the first index whose `V` contains the point
  have hcover : ∀ x : X, ∃ i, x ∈ W i := by
    intro x
    classical
    have hex : ∃ n : ℕ, ∃ i : r, f i = n ∧ x ∈ V i.1 := by
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hr (mem_univ x))
      exact ⟨f ⟨j, hj⟩, ⟨j, hj⟩, rfl, hUV j (subset_closure hxj)⟩
    let p : ℕ → Prop := fun n => ∃ i : r, f i = n ∧ x ∈ V i.1
    have hp : ∃ n, p n := hex
    obtain ⟨i, hfi, hxi⟩ := Nat.find_spec hp
    have hmin : ∀ j : r, f j < Nat.find hp → x ∉ V j.1 := fun j hlt hxj =>
      Nat.find_min hp hlt ⟨j, rfl, hxj⟩
    refine ⟨i, ?_⟩
    rw [hW i]
    refine ⟨hxi, fun hxU => ?_⟩
    obtain ⟨j, hj, hxc⟩ := mem_iUnion₂.1 hxU
    have hlt : f j < f i := hj
    exact hmin j (lt_of_lt_of_eq hlt hfi) (hUV j.1 hxc)
  refine ⟨range W, ?_, ?_, ?_⟩
  · unfold IsOpenCoverSet IsCoverSet
    refine ⟨eq_univ_of_forall fun x => ?_, ?_⟩
    · obtain ⟨i, hi⟩ := hcover x
      exact mem_sUnion.2 ⟨W i, ⟨i, rfl⟩, hi⟩
    · rintro _ ⟨i, rfl⟩
      exact hWopen i
  · rintro _ ⟨i, rfl⟩
    exact ⟨A i.1, hA i.1, (hWV i).trans (hVA i.1)⟩
  · intro x
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hr (mem_univ x))
    refine ⟨U j, ⟨hUo j, hxj⟩, ?_⟩
    have hfin : {i : r | f i ≤ f ⟨j, hj⟩}.Finite :=
      (Set.finite_Iic (f ⟨j, hj⟩)).preimage hf.injOn
    refine (hfin.image (fun i : r => (⟨W i, i, rfl⟩ : range W))).subset ?_
    rintro ⟨s, hs⟩ ⟨y, hyU, hys⟩
    obtain ⟨i, rfl⟩ := hs
    have hys' : y ∈ W i := hys
    refine ⟨i, ?_, rfl⟩
    show f i ≤ f ⟨j, hj⟩
    by_contra hlt
    exact Set.disjoint_left.1 (hWdisj i ⟨j, hj⟩ (not_le.1 hlt)) hys' (subset_closure hyU)

end Engelking

end I3_8_11

section I3_8_3

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.3. For a regular space `X`: `X` is a Lindelöf space if and only if every family of
closed subsets of `X` with the countable intersection property has nonempty intersection. The family is
indexed (D1), and the intersection is taken over all indices. -/
theorem isLindelofSpace_iff_closed_countable_intersection_property {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) :
    IsLindelofSpace X ↔
      ∀ {S : Type u} (F : S → Set X), (∀ s, IsClosed (F s)) →
        HasCountableIntersectionProperty F → (⋂ s, F s).Nonempty := by
  constructor
  · -- If the intersection were empty, the complements would form an open cover, and a countable
    -- subcover would give a countable subfamily with empty intersection.
    rintro ⟨-, hL⟩ S F hF hCIP
    by_contra hne
    rw [Set.not_nonempty_iff_eq_empty] at hne
    have hcov : ⋃ s, (F s)ᶜ = univ := by
      rw [← compl_iInter, hne, compl_empty]
    obtain ⟨T, hTc, hT⟩ := hL (fun s => (F s)ᶜ) ⟨hcov, fun s => (hF s).isOpen_compl⟩
    obtain ⟨x, hx⟩ := hCIP.2 T hTc
    have hxU : x ∈ ⋃ s ∈ T, (F s)ᶜ := by
      rw [hT]
      trivial
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hxU
    exact hxs (mem_iInter₂.1 hx s hs)
  · -- Conversely, an open cover without countable subcover gives a closed family with the countable
    -- intersection property and empty intersection.
    intro h
    refine ⟨hX, ?_⟩
    intro S U hU
    by_contra hno
    have hSne : Nonempty S := by
      by_contra hE
      rw [not_nonempty_iff] at hE
      refine hno ⟨∅, countable_empty, ?_⟩
      have h1 : (⋃ s, U s) = ∅ := iUnion_of_empty U
      rw [hU.1] at h1
      rw [biUnion_empty]
      exact h1.symm
    have hCIP : HasCountableIntersectionProperty (fun s => (U s)ᶜ) := by
      refine ⟨hSne, fun S₀ hS₀ => ?_⟩
      by_contra hne
      rw [Set.not_nonempty_iff_eq_empty] at hne
      refine hno ⟨S₀, hS₀, ?_⟩
      ext x
      simp only [mem_iUnion, exists_prop, mem_univ, iff_true]
      by_contra hx
      push Not at hx
      have hxI : x ∈ ⋂ s ∈ S₀, (U s)ᶜ := mem_iInter₂.2 fun s hs => hx s hs
      rw [hne] at hxI
      exact hxI
    obtain ⟨x, hx⟩ := h (fun s => (U s)ᶜ) (fun s => (hU.2 s).isClosed_compl) hCIP
    have hxU : x ∈ ⋃ s, U s := by
      rw [hU.1]
      trivial
    obtain ⟨s, hs⟩ := mem_iUnion.1 hxU
    exact (mem_iInter.1 hx s) hs

end Engelking

end I3_8_3

section I3_8_4

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.4. Every closed subspace of a Lindelöf space is a Lindelöf space. The subspace
is given by a closed set `M` of `X`, with its subspace topology. -/
theorem isLindelofSpace_closed_subspace {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) (M : Set X) (hM : IsClosed M) :
    IsLindelofSpace ↥M := by
  -- Pass to the Mathlib form (T3 plus Lindelöf); both properties pass to closed subspaces.
  rw [isLindelofSpace_iff_mathlib] at hX ⊢
  obtain ⟨hT, hL⟩ := hX
  have := hT
  have := hL
  exact ⟨inferInstance, hM.isClosedEmbedding_subtypeVal.LindelofSpace⟩

end Engelking

end I3_8_4

section I3_8_5

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.5. A regular space which is a countable union of subspaces, each having the
Lindelöf property, is itself a Lindelöf space. The subspaces form a countable indexed family
`A : S → Set X` covering `X`, and each `A s` carries its subspace topology. -/
theorem isLindelofSpace_of_countable_cover_by_lindelof_subspaces {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) {S : Type u} [Countable S] (A : S → Set X) (hcov : IsCover A)
    (hA : ∀ s, IsLindelofSpace ↥(A s)) :
    IsLindelofSpace X := by
  have hcov' : ⋃ s, A s = univ := hcov
  refine ⟨hX, ?_⟩
  intro R U hU
  -- Each piece `A s` is covered by countably many of the `U u`, by its own Lindelöf property.
  have hsub : ∀ s : S, ∃ T : Set R, T.Countable ∧ ∀ x ∈ A s, ∃ u ∈ T, x ∈ U u := by
    intro s
    have hop : IsOpenCover (fun u : R => (Subtype.val ⁻¹' U u : Set ↥(A s))) := by
      refine ⟨?_, fun u => (hU.2 u).preimage continuous_subtypeVal⟩
      have h1 : ⋃ u, U u = univ := hU.1
      show ⋃ u, Subtype.val ⁻¹' U u = univ
      rw [← preimage_iUnion, h1, preimage_univ]
    obtain ⟨T, hTc, hT⟩ := (hA s).2 _ hop
    refine ⟨T, hTc, fun x hx => ?_⟩
    have hx' : (⟨x, hx⟩ : ↥(A s)) ∈ ⋃ u ∈ T, Subtype.val ⁻¹' U u := by
      rw [hT]
      trivial
    obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.1 hx'
    exact ⟨u, hu, hxu⟩
  choose T hTc hT using hsub
  refine ⟨⋃ s, T s, countable_iUnion hTc, ?_⟩
  apply eq_univ_of_forall
  intro x
  have hx : x ∈ ⋃ s, A s := by
    rw [hcov']
    trivial
  obtain ⟨s, hs⟩ := mem_iUnion.1 hx
  obtain ⟨u, hu, hxu⟩ := hT s x hs
  exact mem_iUnion₂.2 ⟨u, mem_iUnion.2 ⟨s, hu⟩, hxu⟩

end Engelking

end I3_8_5

section I3_8_6

open Set Topology
namespace Engelking

universe u

/-- A sum of regular spaces is regular: near a point of a summand, a closed neighbourhood inside the
summand is closed in the sum, since each summand is open and closed in the sum. -/
private theorem regularSpace_sigma_of {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    [∀ s, RegularSpace (X s)] : RegularSpace (Σ s, X s) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset ?_
  rintro ⟨s, x⟩ W hW
  have hpre : (Sigma.mk s) ⁻¹' W ∈ 𝓝 x :=
    (continuous_sigmaMk (i := s)).continuousAt.preimage_mem_nhds hW
  obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset (X := X s) hpre
  refine ⟨Sigma.mk s '' t, (Topology.IsOpenEmbedding.sigmaMk (i := s)).isOpenMap.image_mem_nhds ht,
    (Topology.IsClosedEmbedding.sigmaMk (i := s)).isClosedMap t htc, ?_⟩
  exact Set.image_subset_iff.2 hts

/-- A sum of T₃ spaces is T₃. -/
private theorem t3Space_sigma {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    [∀ s, T3Space (X s)] : T3Space (Σ s, X s) := by
  have : ∀ s, RegularSpace (X s) := fun s => inferInstance
  have : ∀ s, T2Space (X s) := fun s => inferInstance
  have := regularSpace_sigma_of X
  infer_instance

/-- Engelking 3.8.6. The sum `⊕_{s∈S} X_s` of a family of nonempty spaces has the Lindelöf
property if and only if every summand has the Lindelöf property and the index set `S` is countable.
The sum carries the sum (Sigma) topology, and each `X_s` is assumed nonempty as in the book. -/
theorem isLindelofSpace_sigma_iff {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsLindelofSpace (Σ s, X s) ↔ (∀ s, IsLindelofSpace (X s)) ∧ Countable S := by
  constructor
  · intro h
    rw [isLindelofSpace_iff_mathlib] at h
    obtain ⟨hT3, hL⟩ := h
    -- Each summand is a closed embedded copy of `X s` in the sum, so it inherits both properties.
    refine ⟨fun s => ?_, ?_⟩
    · rw [isLindelofSpace_iff_mathlib]
      exact ⟨(Topology.IsClosedEmbedding.sigmaMk (i := s)).isEmbedding.t3Space,
        (Topology.IsClosedEmbedding.sigmaMk (i := s)).LindelofSpace⟩
    -- Countability: the summands are open and cover the sum, so a countable subcover of the
    -- whole sum must meet each summand, and therefore contains each index.
    · have hcov : (univ : Set (Σ s, X s)) ⊆ ⋃ s, range (@Sigma.mk S X s) := by
        intro p _
        obtain ⟨s, x⟩ := p
        exact mem_iUnion.2 ⟨s, x, rfl⟩
      obtain ⟨r, hr, hsub⟩ :=
        (LindelofSpace.isLindelof_univ (X := Σ s, X s)).elim_countable_subcover
          (fun s => range (@Sigma.mk S X s)) (fun s => isOpen_range_sigmaMk) hcov
      have hS : (univ : Set S) ⊆ r := fun s _ => by
        obtain ⟨t, ht, hm⟩ := mem_iUnion₂.1 (hsub (mem_univ (⟨s, (hne s).some⟩ : Σ s, X s)))
        obtain ⟨y, hy⟩ := Set.mem_range.1 hm
        have hts : t = s := (Sigma.mk.inj_iff.1 hy).1
        rw [← hts]
        exact ht
      exact Set.countable_univ_iff.1 (hr.mono hS)
  · rintro ⟨hL, hC⟩
    rw [isLindelofSpace_iff_mathlib]
    have hT3 : ∀ s, T3Space (X s) := fun s => ((isLindelofSpace_iff_mathlib).1 (hL s)).1
    have hLi : ∀ s, LindelofSpace (X s) := fun s => ((isLindelofSpace_iff_mathlib).1 (hL s)).2
    have := t3Space_sigma X
    exact ⟨inferInstance, inferInstance⟩

end Engelking

end I3_8_6

section I3_8_D_countable_refinement_compact

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.D.countable-refinement-compact. For a regular space `X`, being a Lindelöf space is
equivalent to every open cover of `X` having a countable open refinement. -/
theorem isLindelofSpace_iff_countable_refinement_of_isRegularSpace {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) :
    IsLindelofSpace X ↔
      ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
        ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧ 𝒱.Countable := by
  -- The bridge lemma gives the characterisation with regularity as a separate conjunct.
  rw [isLindelofSpace_iff_countable_refinement]
  exact ⟨fun h => h.2, fun h => ⟨hX, h⟩⟩

/-- Engelking 3.8.D.countable-refinement-compact. Every compact space is a Lindelöf space. -/
theorem isLindelofSpace_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    IsLindelofSpace X := by
  -- Engelking's compact space is Hausdorff and quasi-compact; regularity and the
  -- countable-subcover property both follow from it via the Mathlib bridge.
  obtain ⟨h2, hc⟩ := isCompactSpace_iff.1 hX
  rw [isLindelofSpace_iff_mathlib]
  exact ⟨inferInstance, inferInstance⟩

end Engelking

end I3_8_D_countable_refinement_compact

section I3_8_D_lindelof_number_characterisation

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.D.lindelof-number-characterisation. For a regular space `X`, `X` has the Lindelöf
property if and only if the Lindelöf number `l(X)` is at most `ℵ₀`. -/
theorem lindelof_iff_lindelofNumber_le_aleph0_of_isRegularSpace {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) :
    IsLindelofSpace X ↔ lindelofNumber X ≤ Cardinal.aleph0 :=
  isLindelofSpace_iff_lindelofNumber_le hX

end Engelking

end I3_8_D_lindelof_number_characterisation

section I3_8_D_lindelof_subspace_countable_subcover

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.D.lindelof-subspace-countable-subcover. If a subspace `A` of `X` has the Lindelöf
property, then every family of open subsets of `X` whose union contains `A` has a countable
subfamily whose union still contains `A`. -/
theorem exists_countable_of_isLindelofSpace_subset_iUnion {X : Type u} [TopologicalSpace X]
    (A : Set X) (hA : IsLindelofSpace ↥A) {S : Type*} (U : S → Set X) (hU : ∀ s, IsOpen (U s))
    (hcov : A ⊆ ⋃ s, U s) :
    ∃ T : Set S, T.Countable ∧ A ⊆ ⋃ s ∈ T, U s := by
  -- Lindelöf as a subspace gives Lindelöf as a set in `X`, and then the
  -- covering property of `A` by the open sets `U s` yields a countable subcover.
  have hA' : IsLindelof A := isLindelof_iff_lindelofSpace.mpr (isLindelofSpace_iff_mathlib.mp hA).2
  exact hA'.elim_countable_subcover U hU hcov

end Engelking

end I3_8_D_lindelof_subspace_countable_subcover

section I3_9_1

open Set Topology
namespace Engelking

universe u

/-- The restriction of `f` to the range of `K₁.c` is a homeomorphism onto the range of `K₂.c`
(the same argument as in the proof of 3.5.7). -/
private lemma restrict_isHomeomorphism_range {X : Type u} [TopologicalSpace X] (K₁ K₂ : Compactification X)
    (f : K₁.Y → K₂.Y) (hr : f '' Set.range K₁.c = Set.range K₂.c) (hf : f ∘ K₁.c = K₂.c) :
    IsHomeomorphism
      (Set.MapsTo.restrict f (Set.range K₁.c) (f '' Set.range K₁.c) (mapsTo_image f _)) := by
  rw [isHomeomorphism_iff_exists_homeomorph]
  let e₁ : X ≃ₜ Set.range K₁.c := K₁.isEmbedding.toHomeomorph
  let e₂ : X ≃ₜ Set.range K₂.c := K₂.isEmbedding.toHomeomorph
  refine ⟨e₁.symm.trans (e₂.trans (Homeomorph.setCongr hr.symm)), ?_⟩
  funext x
  obtain ⟨_, a, rfl⟩ := x
  have h1 : e₁.symm ⟨K₁.c a, a, rfl⟩ = a := (e₁.symm_apply_eq).mpr rfl
  simp only [Homeomorph.trans_apply, h1, Homeomorph.setCongr]
  exact Subtype.ext (congrFun hf a).symm

/-- A point of `K₁.Y` lies in the remainder of `K₁` exactly when its image under a map `f` over `X`
lies in the remainder of `K₂`. This is the preimage form of 3.5.7. -/
private lemma mem_remainder_iff_of_map {X : Type u} [TopologicalSpace X] (K₁ K₂ : Compactification X)
    (f : K₁.Y → K₂.Y) (hf_cont : Continuous f) (hf : f ∘ K₁.c = K₂.c) (x : K₁.Y) :
    x ∈ K₁.remainder ↔ f x ∈ K₂.remainder := by
  have hr : f '' Set.range K₁.c = Set.range K₂.c := by
    rw [← Set.range_comp, hf]
  have hdisj := image_compl_inter_image_eq_empty_of_dense_of_isHomeomorphism_restrict
    K₁.dense hf_cont (restrict_isHomeomorphism_range K₁ K₂ f hr hf)
  constructor
  · intro hx
    have hx' : x ∉ Set.range K₁.c := hx
    show f x ∉ Set.range K₂.c
    intro hy
    have hmem : f x ∈ f '' (Set.range K₁.c)ᶜ ∩ f '' Set.range K₁.c :=
      ⟨Set.mem_image_of_mem f hx, by rw [hr]; exact hy⟩
    rw [hdisj] at hmem
    simp at hmem
  · intro hy
    have hy' : f x ∉ Set.range K₂.c := hy
    show x ∉ Set.range K₁.c
    rintro ⟨a, rfl⟩
    exact hy' ⟨a, (congrFun hf a).symm⟩

/-- Engelking 3.9.1. For a Tychonoff space `X`, the following are equivalent:
(i) the remainder of every compactification of `X` is an `F_σ`-set; (ii) the remainder of the Stone–Čech
compactification `βX` is an `F_σ`-set; (iii) the remainder of some compactification of `X` is an `F_σ`-set.
Stated as a list of three propositions in `List.TFAE` form. -/
theorem tfae_isFsigma_remainder {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    List.TFAE
      [ ∀ K : Compactification X, IsFsigma K.remainder,
        IsFsigma (betaCompactification X hX).remainder,
        ∃ K : Compactification X, IsFsigma K.remainder ] := by
  -- Maximality of `βX`: every compactification `K` receives a map `f : βX → K` with `f ∘ β = K.c`.
  have hext : ∀ K : Compactification X, ∃ f : (betaCompactification X hX).Y → K.Y,
      Continuous f ∧ f ∘ (betaCompactification X hX).c = K.c := by
    intro K
    obtain ⟨F, hF, hFc⟩ :=
      exists_continuous_extension_betaCompactification hX K.isCompactSpace_Y K.c K.isEmbedding.continuous
    exact ⟨F, hF, funext hFc⟩
  tfae_have 1 → 2 := fun h => h (betaCompactification X hX)
  tfae_have 2 → 3 := fun h => ⟨betaCompactification X hX, h⟩
  tfae_have 3 → 2 := by
    rintro ⟨K₀, hK₀⟩
    unfold IsFsigma at hK₀
    obtain ⟨F, hFc, hFu⟩ := hK₀
    obtain ⟨f, hf, hfc⟩ := hext K₀
    have key : ∀ x, x ∈ (betaCompactification X hX).remainder ↔ f x ∈ K₀.remainder :=
      fun x => mem_remainder_iff_of_map _ K₀ f hf hfc x
    unfold IsFsigma
    refine ⟨fun n => f ⁻¹' F n, fun n => (hFc n).preimage hf, ?_⟩
    ext x
    rw [key x, hFu]
    simp
  tfae_have 2 → 1 := by
    intro h K
    unfold IsFsigma at h ⊢
    obtain ⟨G, hGc, hGu⟩ := h
    obtain ⟨f, hf, hfc⟩ := hext K
    refine ⟨fun n => f '' G n, fun n => ((hGc n).isCompact.image hf).isClosed, ?_⟩
    rw [← compactification_image_remainder_eq X (betaCompactification X hX) K f hf hfc, hGu,
      Set.image_iUnion]
  tfae_finish

end Engelking

end I3_9_1

section I3_9_2

open Set Topology
namespace Engelking

universe u v

section Helpers

variable {X : Type u} [TopologicalSpace X] [T35Space X]

omit [T35Space X] in
/-- If the extension of `K.c` to `βX` sends a point `q` to `K.c x`, then `q` is the image of `x`. -/
private lemma stone_eq_of_extend_eq_I3_9_2 (K : Compactification X) (q : StoneCech X) (x : X)
    (h : stoneCechExtend K.isEmbedding.continuous q = K.c x) : q = stoneCechUnit x := by
  by_contra hne
  obtain ⟨A, B, hA, hB, hxA, hqB, hAB⟩ := t2_separation (Ne.symm hne)
  have hUo : IsOpen (stoneCechUnit ⁻¹' A : Set X) := hA.preimage continuous_stoneCechUnit
  obtain ⟨W, hW, hWpre⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hUo
  have hcx : K.c x ∈ W := by
    have hx : x ∈ K.c ⁻¹' W := by
      rw [hWpre]
      exact hxA
    exact hx
  have hO : IsOpen (B ∩ stoneCechExtend K.isEmbedding.continuous ⁻¹' W) :=
    hB.inter (hW.preimage (continuous_stoneCechExtend _))
  have hOne : (B ∩ stoneCechExtend K.isEmbedding.continuous ⁻¹' W).Nonempty :=
    ⟨q, hqB, by rw [Set.mem_preimage, h]; exact hcx⟩
  obtain ⟨z, hz⟩ := denseRange_stoneCechUnit.exists_mem_open hO hOne
  have hzW : K.c z ∈ W := by
    have h2 : stoneCechExtend K.isEmbedding.continuous (stoneCechUnit z) ∈ W := hz.2
    rwa [stoneCechExtend_stoneCechUnit] at h2
  have hzA : stoneCechUnit z ∈ A := by
    have hz' : z ∈ K.c ⁻¹' W := hzW
    rw [hWpre] at hz'
    exact hz'
  exact Set.disjoint_left.1 hAB hzA hz.1

omit [T35Space X] in
/-- A `G_δ` description of `X` in `βX` gives an `F_σ` remainder in every compactification. -/
private lemma isFsigma_remainder_of_range_eq_I3_9_2 (K : Compactification X) (G : ℕ → Set (StoneCech X))
    (hG : ∀ n, IsOpen (G n)) (hrange : Set.range (stoneCechUnit : X → StoneCech X) = ⋂ n, G n) :
    IsFsigma K.remainder := by
  have hφc : Continuous (stoneCechExtend K.isEmbedding.continuous) := continuous_stoneCechExtend _
  have hφι : ∀ x, stoneCechExtend K.isEmbedding.continuous (stoneCechUnit x) = K.c x :=
    fun x => stoneCechExtend_stoneCechUnit _ x
  have hsurj : Set.range (stoneCechExtend K.isEmbedding.continuous) = univ := by
    have hcl : IsClosed (Set.range (stoneCechExtend K.isEmbedding.continuous)) :=
      (isCompact_range hφc).isClosed
    have hsub : Set.range K.c ⊆ Set.range (stoneCechExtend K.isEmbedding.continuous) := by
      rintro _ ⟨x, rfl⟩
      exact ⟨stoneCechUnit x, hφι x⟩
    have hcl' := closure_minimal hsub hcl
    rw [K.dense.closure_range] at hcl'
    exact eq_univ_of_univ_subset hcl'
  unfold IsFsigma
  refine ⟨fun n => stoneCechExtend K.isEmbedding.continuous '' (G n)ᶜ, fun n => ?_, ?_⟩
  · exact (((hG n).isClosed_compl.isCompact).image hφc).isClosed
  · unfold Compactification.remainder
    ext y
    constructor
    · intro hy
      have hyr : y ∈ Set.range (stoneCechExtend K.isEmbedding.continuous) := by
        rw [hsurj]
        exact mem_univ y
      obtain ⟨q, rfl⟩ := hyr
      have hqG : ∃ n, q ∉ G n := by
        by_contra hcon
        have hmem : q ∈ ⋂ n, G n := mem_iInter.2 fun n => by_contra fun h => hcon ⟨n, h⟩
        rw [← hrange] at hmem
        obtain ⟨x, rfl⟩ := hmem
        exact hy (Set.mem_range.2 ⟨x, (hφι x).symm⟩)
      obtain ⟨n, hn⟩ := hqG
      exact mem_iUnion.2 ⟨n, mem_image_of_mem _ hn⟩
    · intro hy
      obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      obtain ⟨q, hq, rfl⟩ := hn
      rintro ⟨x, hx⟩
      apply hq
      have hq' : q = stoneCechUnit x := stone_eq_of_extend_eq_I3_9_2 K q x hx.symm
      rw [hq']
      have hmem : stoneCechUnit x ∈ Set.range (stoneCechUnit : X → StoneCech X) := ⟨x, rfl⟩
      rw [hrange] at hmem
      exact mem_iInter.1 hmem n

/-- The forward direction of 3.9.2, with the covers indexed by the points of `X` itself. -/
private lemma forward_index_X (hX : IsTychonoff X) (hC : IsCechComplete X) :
    ∃ A : ℕ → X → Set X, (∀ i, IsOpenCover (A i)) ∧
      ∀ 𝓕 : Set (Set X), (∀ F ∈ 𝓕, IsClosed F) → FiniteIntersectionPropertySet 𝓕 →
        (∀ i, ∃ F ∈ 𝓕, DiamLessThanCover F (A i)) → (⋂₀ 𝓕).Nonempty := by
  unfold IsCechComplete at hC
  have hβ := hC.2 (betaCompactification X hX)
  unfold IsFsigma at hβ
  obtain ⟨F, hFc, hFeq⟩ := hβ
  have hGr : Set.range (stoneCechUnit : X → StoneCech X) = ⋂ n, (F n)ᶜ := by
    have hF' : (Set.range (stoneCechUnit : X → StoneCech X))ᶜ = ⋃ n, F n := hFeq
    exact (compl_compl _).symm.trans ((congrArg Compl.compl hF').trans (compl_iUnion _))
  have hV : ∀ (i : ℕ) (x : X), ∃ V : Set (StoneCech X), IsOpen V ∧
      stoneCechUnit x ∈ V ∧ closure V ⊆ (F i)ᶜ := by
    intro i x
    have hx : stoneCechUnit x ∈ (F i)ᶜ := by
      have hmem : stoneCechUnit x ∈ Set.range (stoneCechUnit : X → StoneCech X) := ⟨x, rfl⟩
      rw [hGr] at hmem
      exact mem_iInter.1 hmem i
    have hU : (F i)ᶜ ∈ 𝓝ˢ ({stoneCechUnit x} : Set (StoneCech X)) := by
      rw [nhdsSet_singleton]
      exact (hFc i).isOpen_compl.mem_nhds hx
    obtain ⟨V, hVo, hxV, hVU⟩ := isCompact_singleton.exists_isOpen_closure_subset hU
    exact ⟨V, hVo, hxV (mem_singleton _), hVU⟩
  choose V hVo hxV hVU using hV
  refine ⟨fun i x => stoneCechUnit ⁻¹' V i x, ?_, ?_⟩
  · intro i
    unfold IsOpenCover IsCover
    refine ⟨Set.eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hxV i x⟩, fun x =>
      (hVo i x).preimage continuous_stoneCechUnit⟩
  · intro 𝓕 hcl hfip hd
    have hfipβ : FiniteIntersectionProperty (fun F : 𝓕 => closure (stoneCechUnit '' (F : Set X))) := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
      obtain ⟨hne, hT⟩ := hfip
      refine ⟨hne, fun T hTne => ?_⟩
      obtain ⟨x, hx⟩ := hT T hTne
      exact ⟨stoneCechUnit x, mem_iInter₂.2 fun s hs => subset_closure ⟨x, mem_iInter₂.1 hx s hs, rfl⟩⟩
    obtain ⟨q, hq⟩ := ((compactSpace_iff_closed_fip (X := StoneCech X)).1 inferInstance)
      (fun F : 𝓕 => closure (stoneCechUnit '' (F : Set X))) (fun _ => isClosed_closure) hfipβ
    have hqG : ∀ i, q ∈ (F i)ᶜ := by
      intro i
      obtain ⟨Fi, hFi, hdl⟩ := hd i
      unfold DiamLessThanCover at hdl
      obtain ⟨s, hsub⟩ := hdl
      have hsub' : Fi ⊆ stoneCechUnit ⁻¹' V i s := hsub
      have hq_i : q ∈ closure (stoneCechUnit '' Fi) := mem_iInter.1 hq ⟨Fi, hFi⟩
      have himg : stoneCechUnit '' Fi ⊆ V i s := by
        rintro _ ⟨x, hxF, rfl⟩
        exact hsub' hxF
      exact hVU i s (closure_mono himg hq_i)
    have hqr : q ∈ Set.range (stoneCechUnit : X → StoneCech X) := by
      rw [hGr]
      exact mem_iInter.2 hqG
    obtain ⟨x0, rfl⟩ := hqr
    refine ⟨x0, Set.mem_sInter.2 fun F hF => ?_⟩
    have hx : stoneCechUnit x0 ∈ closure (stoneCechUnit '' F) := mem_iInter.1 hq ⟨F, hF⟩
    have hcl' : x0 ∈ closure F := by
      rw [(isEmbedding_stoneCechUnit (X := X)).isInducing.closure_eq_preimage_closure_image]
      exact hx
    rwa [(hcl F hF).closure_eq] at hcl'

end Helpers

/-- Engelking 3.9.2. A Tychonoff space is Čech-complete if and only if there is a countable sequence of open
covers with the following property: every family of closed sets with the finite intersection property, which
for each index in the sequence contains a set lying inside some member of the corresponding cover, has non-empty
intersection. The covers are indexed by types in the universe of `X` (D6), and the family of closed sets is an
unindexed family of subsets of `X`. -/
theorem isCechComplete_iff_exists_countable_open_covers {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsCechComplete X ↔
      ∃ (S : ℕ → Type u) (A : ∀ i, S i → Set X), (∀ i, IsOpenCover (A i)) ∧
        ∀ 𝓕 : Set (Set X), (∀ F ∈ 𝓕, IsClosed F) → FiniteIntersectionPropertySet 𝓕 →
          (∀ i, ∃ F ∈ 𝓕, DiamLessThanCover F (A i)) → (⋂₀ 𝓕).Nonempty := by
  have : T35Space X := isTychonoff_iff_t35Space.1 hX
  constructor
  · intro hC
    obtain ⟨A, hA, hprop⟩ := forward_index_X hX hC
    exact ⟨fun _ => X, A, hA, hprop⟩
  · rintro ⟨S, A, hcov, hprop⟩
    unfold IsCechComplete
    refine ⟨hX, fun K => ?_⟩
    have hcov' : ∀ i, ⋃ s, A i s = univ := fun i => (hcov i).1
    have hopen : ∀ i (s : S i), ∃ t, IsOpen t ∧ stoneCechUnit ⁻¹' t = A i s := fun i s =>
      (isEmbedding_stoneCechUnit (X := X)).isInducing.isOpen_iff.1 ((hcov i).2 s)
    choose V hVo hVpre using hopen
    have hrange : Set.range (stoneCechUnit : X → StoneCech X) = ⋂ i, ⋃ s, V i s := by
      apply Set.Subset.antisymm
      · rintro _ ⟨x, rfl⟩
        refine mem_iInter.2 fun i => ?_
        have hx : x ∈ ⋃ s, A i s := by
          rw [hcov' i]
          exact mem_univ x
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        rw [← hVpre i s] at hs
        exact mem_iUnion.2 ⟨s, hs⟩
      · intro q hq
        have hqi : ∀ i, q ∈ ⋃ s, V i s := fun i => mem_iInter.1 hq i
        obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), ∀ F, F ∈ 𝓕 ↔ ∃ W ∈ 𝓝 q, F = stoneCechUnit ⁻¹' closure W :=
          ⟨{F | ∃ W ∈ 𝓝 q, F = stoneCechUnit ⁻¹' closure W}, fun F => Iff.rfl⟩
        have hcl : ∀ F ∈ 𝓕, IsClosed F := by
          intro F hF
          obtain ⟨W, -, rfl⟩ := (h𝓕 F).1 hF
          exact isClosed_closure.preimage continuous_stoneCechUnit
        have hfip : FiniteIntersectionPropertySet 𝓕 := by
          have hch : ∀ s : 𝓕, ∃ W ∈ 𝓝 q, (s : Set X) = stoneCechUnit ⁻¹' closure W :=
            fun s => (h𝓕 _).1 s.2
          choose! W hWn hWeq using hch
          unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
          refine ⟨⟨⟨univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, by simp⟩⟩⟩, fun T _ => ?_⟩
          have hWT : (⋂ s ∈ T, W s) ∈ 𝓝 q := (Filter.biInter_finset_mem T).2 fun s _ => hWn s
          have hint : (interior (⋂ s ∈ T, W s)).Nonempty :=
            ⟨q, mem_interior_iff_mem_nhds.2 hWT⟩
          obtain ⟨z, hz⟩ := denseRange_stoneCechUnit.exists_mem_open isOpen_interior hint
          have hzW : stoneCechUnit z ∈ ⋂ s ∈ T, W s := interior_subset hz
          refine ⟨z, mem_iInter₂.2 fun s hs => ?_⟩
          show z ∈ (s : Set X)
          rw [hWeq s]
          exact subset_closure (mem_iInter₂.1 hzW s hs)
        have hd : ∀ i, ∃ F ∈ 𝓕, DiamLessThanCover F (A i) := by
          intro i
          obtain ⟨s, hqs⟩ := mem_iUnion.1 (hqi i)
          have hW0 : V i s ∈ 𝓝ˢ ({q} : Set (StoneCech X)) := by
            rw [nhdsSet_singleton]
            exact (hVo i s).mem_nhds hqs
          obtain ⟨W, hWo, hqW, hWsub⟩ := isCompact_singleton.exists_isOpen_closure_subset hW0
          have hWn : W ∈ 𝓝 q := hWo.mem_nhds (hqW (mem_singleton _))
          refine ⟨stoneCechUnit ⁻¹' closure W, (h𝓕 _).2 ⟨W, hWn, rfl⟩, ?_⟩
          unfold DiamLessThanCover
          refine ⟨s, fun x hx => ?_⟩
          have hx' : stoneCechUnit x ∈ closure W := hx
          rw [← hVpre i s]
          exact hWsub hx'
        obtain ⟨x0, hx0⟩ := hprop 𝓕 hcl hfip hd
        have hx0' : stoneCechUnit x0 = q := by
          by_contra hne
          obtain ⟨A', B', hA', hB', hxA', hqB', hdisj⟩ := t2_separation hne
          have hmem : (stoneCechUnit ⁻¹' closure B' : Set X) ∈ 𝓕 :=
            (h𝓕 _).2 ⟨B', hB'.mem_nhds hqB', rfl⟩
          have hxF : stoneCechUnit x0 ∈ closure B' := Set.mem_sInter.1 hx0 _ hmem
          obtain ⟨y, hyA, hyB⟩ := mem_closure_iff.1 hxF A' hA' hxA'
          exact Set.disjoint_left.1 hdisj hyA hyB
        exact ⟨x0, hx0'⟩
    exact isFsigma_remainder_of_range_eq_I3_9_2 K (fun i => ⋃ s, V i s)
      (fun i => isOpen_iUnion fun s => hVo i s) hrange

end Engelking

end I3_9_2

section I3_9_3

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.3 helper. Let `K` be a compactification of `X` whose remainder is the complement of an
intersection `⋂ G n` of open sets of `K.Y`, so `c(X) = ⋂ G n`. Given a sequence `U n` of dense open subsets of `X`,
the intersection `⋂ U n` is dense in `X`. The idea: lift each `U n` to an open `V n ⊆ K.Y` with `c⁻¹(V n) = U n`,
show `V n` is dense in `K.Y`, intersect with the dense open `G n`, and apply the Baire property of the compact
space `K.Y`. -/
private lemma dense_iInter_of_compactification {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (G : ℕ → Set K.Y) (hG : ∀ n, IsOpen (G n)) (hrange : Set.range K.c = ⋂ n, G n)
    (U : ℕ → Set X) (hUo : ∀ n, IsOpen (U n)) (hUd : ∀ n, Dense (U n)) :
    Dense (⋂ n, U n) := by
  -- open sets of `K.Y` whose traces on `c(X)` are the sets `U n`
  have hV : ∀ n, ∃ V : Set K.Y, IsOpen V ∧ K.c ⁻¹' V = U n := fun n =>
    K.isEmbedding.isInducing.isOpen_iff.1 (hUo n)
  choose V hVo hVpre using hV
  -- each `V n` is dense in `K.Y`, because `c(X)` is dense and `U n` is dense in `X`
  have hVd : ∀ n, Dense (V n) := by
    intro n
    rw [dense_iff_inter_open]
    intro W hW hWne
    obtain ⟨x, hx⟩ := K.dense.exists_mem_open hW hWne
    obtain ⟨y, hyU, hyO⟩ := (hUd n).exists_mem_open (hW.preimage K.isEmbedding.continuous) ⟨x, hx⟩
    have hyV : y ∈ K.c ⁻¹' V n := by
      rw [hVpre n]
      exact hyU
    exact ⟨K.c y, hyO, hyV⟩
  -- each `G n` is dense, since it contains the dense set `c(X)`
  have hGd : ∀ n, Dense (G n) := fun n =>
    Dense.mono (show Set.range K.c ⊆ G n by rw [hrange]; exact iInter_subset _ n)
      (show Dense (Set.range K.c) from K.dense)
  -- the sets `V n ∩ G n` are open and dense; `K.Y` is a Baire space since it is compact Hausdorff
  have hBaire : Dense (⋂ n, V n ∩ G n) :=
    dense_iInter_of_isOpen_nat (fun n => (hVo n).inter (hG n))
      (fun n => (hVd n).inter_of_isOpen_left (hGd n) (hVo n))
  rw [dense_iff_inter_open]
  intro O hO hOne
  obtain ⟨x, hx⟩ := hOne
  obtain ⟨W, hWo, hWpre⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hO
  have hxW : K.c x ∈ W := by
    have hxW' : x ∈ K.c ⁻¹' W := by
      rw [hWpre]
      exact hx
    exact hxW'
  obtain ⟨y, hyD, hyW⟩ := hBaire.exists_mem_open hWo ⟨K.c x, hxW⟩
  -- `y` lies in every `G n`, hence in `c(X)`
  have hyR : y ∈ Set.range K.c := by
    rw [hrange]
    exact mem_iInter.2 fun n => (mem_iInter.1 hyD n).2
  obtain ⟨z, rfl⟩ := hyR
  refine ⟨z, ?_, ?_⟩
  · have hzO : z ∈ K.c ⁻¹' W := hyW
    rw [hWpre] at hzO
    exact hzO
  · refine mem_iInter.2 fun n => ?_
    rw [← hVpre n]
    exact (mem_iInter.1 hyD n).1

/-- Engelking 3.9.3 (Baire category theorem for Čech-complete spaces). In a Čech-complete space, the union of
a sequence of nowhere dense sets is co-dense, i.e. its complement is dense. -/
theorem cechComplete_coDense_iUnion_nowhereDense {X : Type u} [TopologicalSpace X] (hX : IsCechComplete X)
    (A : ℕ → Set X) (hA : ∀ n, NowhereDense (A n)) :
    CoDense (⋃ n, A n) := by
  obtain ⟨hT, hF⟩ := hX
  -- the remainder of `βX` is `F_σ`: `(range c)ᶜ = ⋃ F n`, so `range c = ⋂ (F n)ᶜ`
  obtain ⟨F, hFc, hFeq⟩ := hF (betaCompactification X hT)
  have hrange : Set.range (betaCompactification X hT).c = ⋂ n, (F n)ᶜ := by
    rw [← compl_iUnion, ← hFeq]
    exact (compl_compl _).symm
  have hG : ∀ n, IsOpen ((F n)ᶜ) := fun n => (hFc n).isOpen_compl
  -- the complements of the closures of `A n` are open and dense
  have hUo : ∀ n, IsOpen ((closure (A n))ᶜ) := fun n => isClosed_closure.isOpen_compl
  have hUd : ∀ n, Dense ((closure (A n))ᶜ) := fun n => coDense_iff_dense_compl.1 (hA n)
  have hBD := dense_iInter_of_compactification (betaCompactification X hT) (fun n => (F n)ᶜ) hG hrange
    (fun n => (closure (A n))ᶜ) hUo hUd
  refine coDense_iff_dense_compl.2 ?_
  have hsub : (⋂ n, (closure (A n))ᶜ) ⊆ (⋃ n, A n)ᶜ := by
    intro x hx
    rw [mem_compl_iff, mem_iUnion]
    rintro ⟨n, hn⟩
    exact (mem_iInter.1 hx n) (subset_closure hn)
  exact Dense.mono hsub hBD

end Engelking

end I3_9_3

section I3_9_4

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.4. In a Čech-complete space, the intersection of a sequence of dense open
subsets is dense. A corollary of the Baire category property of Čech-complete spaces (3.9.3). -/
theorem dense_iInter_of_isOpen_of_isDense_of_isCechComplete {X : Type u} [TopologicalSpace X]
    (hX : IsCechComplete X) (G : ℕ → Set X) (hopen : ∀ n, IsOpen (G n))
    (hdense : ∀ n, Dense (G n)) :
    Dense (⋂ n, G n) := by
  -- The complements `(G n)ᶜ` are nowhere dense: they are closed, and their interior is
  -- the complement of the closure of the dense set `G n`, which is empty.
  have hnd : ∀ n, NowhereDense ((G n)ᶜ) := by
    intro n
    rw [NowhereDense, coDense_iff_interior_eq_empty, (hopen n).isClosed_compl.closure_eq,
      interior_compl, (hdense n).closure_eq, compl_univ]
  -- By the Baire category theorem (3.9.3), the union of the complements is co-dense.
  have h := cechComplete_coDense_iUnion_nowhereDense hX (fun n => (G n)ᶜ) hnd
  rw [coDense_iff_dense_compl, compl_iUnion] at h
  simpa only [compl_compl] using h

end Engelking

end I3_9_4

section I3_9_5

open Set Topology
namespace Engelking

universe u

/-- Helper: the topological sum over the non-empty compact subspaces of a Hausdorff space is locally
compact, since each summand is clopen and compact. -/
private theorem isLocallyCompactSpace_xtilde_aux (X : Type u) [TopologicalSpace X] [T2Space X] :
    IsLocallyCompactSpace (Xtilde X) := by
  rintro ⟨Z, y⟩
  have hUo : IsOpen (Sigma.fst ⁻¹' {Z} : Set (Xtilde X)) := isOpen_sigma_fst_preimage {Z}
  have hUc : IsClosed (Sigma.fst ⁻¹' {Z} : Set (Xtilde X)) := by
    rw [← isOpen_compl_iff]
    convert isOpen_sigma_fst_preimage ({Z}ᶜ : Set (nonemptyCompactFamily X)) using 1
    ext q
    simp
  have hrange : (Sigma.fst ⁻¹' {Z} : Set (Xtilde X)) = Set.range (Sigma.mk Z) := by
    ext ⟨Z', w⟩
    constructor
    · intro h
      have h' : Z' = Z := h
      subst h'
      exact ⟨w, rfl⟩
    · rintro ⟨w', hw'⟩
      exact (congrArg Sigma.fst hw').symm
  have hZc : CompactSpace ↥Z.1 := (isCompactSpace_iff.1 Z.2.2).2
  have hcompact : IsCompact (Sigma.fst ⁻¹' {Z} : Set (Xtilde X)) := by
    rw [hrange]
    exact isCompact_range continuous_sigmaMk
  refine ⟨Sigma.fst ⁻¹' {Z}, ⟨hUo, rfl⟩, ?_⟩
  rw [hUc.closure_eq]
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcompact⟩

/-- Helper: a Hausdorff space in which a set is closed as soon as its intersection with every compact
subspace is closed in that subspace is a k-space. The witness is the sum over the non-empty compact
subspaces, with the fold map, which is a quotient mapping by the criterion. -/
private theorem isKSpace_of_closed_criterion {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : ∀ A : Set X, (∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z)) →
      IsClosed A) : IsKSpace X := by
  have hsing : ∀ x : X, ({x} : Set X) ∈ nonemptyCompactFamily X := fun x =>
    ⟨Set.singleton_nonempty x, isCompactSpace_iff.2 ⟨inferInstance,
      isCompact_iff_compactSpace.1 isCompact_singleton⟩⟩
  have hsurj : Function.Surjective (Xtilde.fold X) := fun x =>
    ⟨⟨⟨{x}, hsing x⟩, ⟨x, rfl⟩⟩, rfl⟩
  have hopen : ∀ U : Set X, IsOpen (Xtilde.fold X ⁻¹' U) ↔ IsOpen U := by
    intro U
    refine ⟨fun hU => ?_, fun hU => (Xtilde.continuous_fold X).isOpen_preimage U hU⟩
    have hopenZ : ∀ Z : Set X, IsCompactSpace ↥Z → IsOpen (Subtype.val ⁻¹' U : Set ↥Z) := by
      intro Z hZ
      rcases Z.eq_empty_or_nonempty with hE | hne
      · subst hE
        convert isOpen_empty
        ext x
        exact x.2.elim
      · have hZn : Z ∈ nonemptyCompactFamily X := ⟨hne, hZ⟩
        have hcont : Continuous (fun p : ↥Z => (⟨⟨Z, hZn⟩, p⟩ : Xtilde X)) :=
          continuous_sigmaMk (σ := fun Z : nonemptyCompactFamily X => ↥Z.1) (i := ⟨Z, hZn⟩)
        exact hcont.isOpen_preimage _ hU
    have hclosed : IsClosed Uᶜ := h Uᶜ fun Z hZ => by
      rw [Set.preimage_compl]
      exact (hopenZ Z hZ).isClosed_compl
    have hop : IsOpen Uᶜᶜ := isOpen_compl_iff.2 hclosed
    rwa [compl_compl] at hop
  refine ⟨inferInstance, Xtilde X, inferInstance, Xtilde.fold X,
    isLocallyCompactSpace_xtilde_aux X, isQuotientMapping_iff.2 ⟨Xtilde.continuous_fold X, ?_⟩⟩
  exact ⟨IsCoinducing.of_isOpen_preimage_iff_isOpen hopen, hsurj⟩

/-- Helper: in a regular space, a point of an open set has an open neighbourhood whose closure lies in
that set. -/
private theorem exists_open_closure_subset_aux {Y : Type u} [TopologicalSpace Y] [RegularSpace Y]
    {W : Set Y} (hW : IsOpen W) {y : Y} (hy : y ∈ W) :
    ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ closure V ⊆ W := by
  obtain ⟨t, ht, htc, htW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hy)
  exact ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.2 ht,
    (closure_minimal interior_subset htc).trans htW⟩

/-- Helper (the core of 3.9.5). Let `cX` be a compactification of `X` whose remainder is an `F_σ`-set,
written as `⋃ F n` with `F n` closed. If a set `A ⊆ X` meets every compact subspace of `X` in a set
closed in that subspace, then `A` is closed in `X`. The proof is the book's: a non-closure point `y`
gives shrinking neighbourhoods `U n` with `closure (U (n+1)) ⊆ U n ∩ G n`, where `G n = (F n)ᶜ`; the
intersection `Z` of their closures is compact and lies in `X`; a sequence `pt n ∈ A ∩ U n` near `y`
together with `Z` is compact, which forces the set of the `pt n` to be closed and contradicts `Z`. -/
private theorem isClosed_of_compact_inter_closed {X : Type u} [TopologicalSpace X] [T2Space X]
    (cX : Compactification X) (F : ℕ → Set cX.Y) (hFc : ∀ n, IsClosed (F n))
    (hFr : cX.remainder = ⋃ n, F n) (A : Set X)
    (hA : ∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z)) :
    IsClosed A := by
  classical
  -- Transport of the hypothesis to compact subsets of `cX` lying in `X`.
  have hH : ∀ L : Set cX.Y, IsCompact L → L ⊆ Set.range cX.c →
      IsClosed (cX.c '' A ∩ L) := by
    intro L hL hLr
    have hLx : IsCompact (cX.c ⁻¹' L) :=
      (cX.isEmbedding.isInducing.isCompact_preimage_iff hLr).2 hL
    have : CompactSpace ↥(cX.c ⁻¹' L) := isCompact_iff_compactSpace.1 hLx
    have hcl : IsClosed (Subtype.val ⁻¹' A : Set ↥(cX.c ⁻¹' L)) :=
      hA _ ⟨inferInstance, inferInstance⟩
    have h1 : IsCompact (Subtype.val ⁻¹' A : Set ↥(cX.c ⁻¹' L)) := hcl.isCompact
    have h2 : IsCompact ((Subtype.val : ↥(cX.c ⁻¹' L) → X) '' (Subtype.val ⁻¹' A)) :=
      h1.image continuous_subtypeVal
    rw [Subtype.image_preimage_coe] at h2
    have h3 : IsCompact (cX.c '' (cX.c ⁻¹' L ∩ A)) := h2.image cX.isEmbedding.continuous
    rw [Set.inter_comm (cX.c ⁻¹' L) A, Set.image_inter_preimage] at h3
    exact h3.isClosed
  by_contra hAc
  have hnc : ¬ closure A ⊆ A := fun h => hAc (isClosed_of_closure_subset h)
  obtain ⟨x0, hx0cl, hx0A⟩ := Set.not_subset.1 hnc
  have hy0P : cX.c x0 ∈ closure (cX.c '' A) := by
    have h := cX.isEmbedding.isInducing.closure_eq_preimage_closure_image A
    rw [h] at hx0cl
    exact hx0cl
  have hy0N : cX.c x0 ∉ cX.c '' A := by
    rintro ⟨a, ha, hae⟩
    obtain rfl := cX.isEmbedding.injective hae
    exact hx0A ha
  obtain ⟨y, hyP, hyN, hyR⟩ : ∃ y, y ∈ closure (cX.c '' A) ∧ y ∉ cX.c '' A ∧
      y ∈ Set.range cX.c :=
    ⟨cX.c x0, hy0P, hy0N, ⟨x0, rfl⟩⟩
  -- The sets `F n` avoid the image of `X`.
  have hFsub : ∀ n, F n ⊆ (Set.range cX.c)ᶜ := fun n z hz => by
    have hzR : z ∈ cX.remainder := by
      rw [hFr]
      exact mem_iUnion.2 ⟨n, hz⟩
    exact hzR
  have hyG : ∀ n, y ∈ (F n)ᶜ := fun n hyF => hFsub n hyF hyR
  -- The nested neighbourhoods `U n` of `y`.
  have hstep : ∀ (n : ℕ) (W : Set cX.Y), ∃ V : Set cX.Y,
      (IsOpen W ∧ y ∈ W) → (IsOpen V ∧ y ∈ V ∧ closure V ⊆ W ∩ (F n)ᶜ) := by
    intro n W
    by_cases hW : IsOpen W ∧ y ∈ W
    · obtain ⟨V, hVo, hyV, hVs⟩ :=
        exists_open_closure_subset_aux (hW.1.inter (hFc n).isOpen_compl) ⟨hW.2, hyG n⟩
      exact ⟨V, fun _ => ⟨hVo, hyV, hVs⟩⟩
    · exact ⟨Set.univ, fun h => absurd h hW⟩
  choose g hg using hstep
  obtain ⟨U, hU0, hUs⟩ : ∃ U : ℕ → Set cX.Y, U 0 = Set.univ ∧
      ∀ n, U (n + 1) = g n (U n) :=
    ⟨fun n => Nat.rec (motive := fun _ => Set cX.Y) Set.univ (fun k V => g k V) n, rfl,
      fun n => rfl⟩
  have hUopen : ∀ n, IsOpen (U n) ∧ y ∈ U n := by
    intro n
    induction n with
    | zero => rw [hU0]; exact ⟨isOpen_univ, Set.mem_univ _⟩
    | succ k ih =>
      rw [hUs]
      obtain ⟨h1, h2, _⟩ := hg k (U k) ih
      exact ⟨h1, h2⟩
  have hUcl : ∀ n, closure (U (n + 1)) ⊆ U n ∩ (F n)ᶜ := fun n => by
    rw [hUs]
    exact (hg n (U n) (hUopen n)).2.2
  have hUanti : Antitone U := by
    refine antitone_nat_of_succ_le fun n => ?_
    exact ((subset_closure : U (n + 1) ⊆ closure (U (n + 1))).trans (hUcl n)).trans
      inter_subset_left
  -- The intersection `Z` of the closures.
  set Z : Set cX.Y := ⋂ n, closure (U n) with hZdef
  have hZcl : IsClosed Z := isClosed_iInter fun n => isClosed_closure
  have hZc : IsCompact Z := hZcl.isCompact
  have hZmem : ∀ n, Z ⊆ closure (U n) := fun n => Set.iInter_subset (fun n => closure (U n)) n
  have hZrange : Z ⊆ Set.range cX.c := by
    intro z hz
    by_contra hzr
    have hzR : z ∈ cX.remainder := hzr
    rw [hFr, mem_iUnion] at hzR
    obtain ⟨m, hm⟩ := hzR
    exact (hUcl m (hZmem (m + 1) hz)).2 hm
  -- Corollary 3.1.5 applied to the closures: an open set containing `Z` contains some `U m`.
  have hsmall : ∀ W : Set cX.Y, IsOpen W → Z ⊆ W → ∃ m, U m ⊆ W := by
    intro W hWo hZW
    obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace hWo cX.isCompactSpace_Y
      (fun n => closure (U n)) (fun n => isClosed_closure) hZW
    refine ⟨T.sup id, ?_⟩
    have hm : closure (U (T.sup id)) ⊆ ⋂ s ∈ T, closure (U s) := fun x hx =>
      mem_iInter₂.2 fun s hs => closure_mono (hUanti (Finset.le_sup (f := id) hs)) hx
    exact subset_closure.trans (hm.trans hT)
  -- A neighbourhood `V` of `y` whose closure misses `P ∩ Z`, where `P = c '' A`.
  have hPZc : IsClosed (cX.c '' A ∩ Z) := hH Z hZc hZrange
  obtain ⟨V, hVo, hyV, hVsub⟩ := exists_open_closure_subset_aux hPZc.isOpen_compl
    (show y ∈ (cX.c '' A ∩ Z)ᶜ from fun h => hyN h.1)
  -- Points `pt i ∈ A ∩ V ∩ U i`.
  have hex : ∀ i : ℕ, ∃ p, p ∈ cX.c '' A ∧ p ∈ V ∩ U i := by
    intro i
    obtain ⟨p, hpVU, hpP⟩ :=
      mem_closure_iff.1 hyP (V ∩ U i) (hVo.inter (hUopen i).1) ⟨hyV, (hUopen i).2⟩
    exact ⟨p, hpP, hpVU⟩
  choose pt hptP hptVU using hex
  -- `Z ∪ {pt i}` is compact.
  have hS : IsCompact (Z ∪ Set.range pt) := by
    refine isCompact_iff_finite_subcover.2 ?_
    intro ι 𝒲 h𝒲o hcov
    obtain ⟨T, hT⟩ := hZc.elim_finite_subcover 𝒲 h𝒲o (fun z hz => hcov (Or.inl hz))
    have hWo : IsOpen (⋃ i ∈ T, 𝒲 i) := isOpen_iUnion fun i => isOpen_iUnion fun _ => h𝒲o i
    obtain ⟨m, hm⟩ := hsmall _ hWo hT
    choose k hk using fun j => mem_iUnion.1 (hcov (Or.inr ⟨j, rfl⟩))
    refine ⟨T ∪ (Finset.range m).image k, ?_⟩
    rintro q (hqZ | ⟨j, rfl⟩)
    · obtain ⟨i, hiT, hqi⟩ := mem_iUnion₂.1 (hT hqZ)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hiT, hqi⟩
    · by_cases hjm : j < m
      · exact mem_iUnion₂.2 ⟨k j,
          Finset.mem_union_right _ (Finset.mem_image_of_mem k (Finset.mem_range.2 hjm)), hk j⟩
      · have hWj : pt j ∈ ⋃ i ∈ T, 𝒲 i := hm (hUanti (not_lt.1 hjm) (hptVU j).2)
        obtain ⟨i, hiT, hi⟩ := mem_iUnion₂.1 hWj
        exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hiT, hi⟩
  -- The compact set `closure V ∩ (Z ∪ B)` meets `P` exactly in `B`.
  have hPrange : cX.c '' A ⊆ Set.range cX.c := Set.image_subset_range _ _
  have hLc : IsCompact (closure V ∩ (Z ∪ Set.range pt)) := hS.inter_left isClosed_closure
  have hLr : closure V ∩ (Z ∪ Set.range pt) ⊆ Set.range cX.c := by
    rintro q ⟨_, hq | ⟨i, rfl⟩⟩
    · exact hZrange hq
    · exact hPrange (hptP i)
  have hequal : cX.c '' A ∩ (closure V ∩ (Z ∪ Set.range pt)) = Set.range pt := by
    ext q
    constructor
    · rintro ⟨hqP, hqV, hqS⟩
      rcases hqS with hqZ | ⟨i, rfl⟩
      · exact ((hVsub hqV) ⟨hqP, hqZ⟩).elim
      · exact ⟨i, rfl⟩
    · rintro ⟨i, rfl⟩
      exact ⟨hptP i, subset_closure (hptVU i).1, Or.inr ⟨i, rfl⟩⟩
  have hBc : IsClosed (Set.range pt) := by
    rw [← hequal]
    exact hH _ hLc hLr
  -- `Z` lies in the open set `(range pt)ᶜ`, so some `U m` misses `pt m`, which is impossible.
  have hZW' : Z ⊆ (Set.range pt)ᶜ := by
    intro z hz hzB
    obtain ⟨i, rfl⟩ := hzB
    exact (hVsub (subset_closure (hptVU i).1)) ⟨hptP i, hz⟩
  obtain ⟨m, hm⟩ := hsmall _ hBc.isOpen_compl hZW'
  exact hm (hptVU m).2 ⟨m, rfl⟩

/-- Engelking 3.9.5. Every Čech-complete space is a k-space: a Čech-complete space is Hausdorff and is the
image of a locally compact space under a quotient mapping. -/
theorem isKSpace_of_isCechComplete {X : Type u} [TopologicalSpace X] (hX : IsCechComplete X) :
    IsKSpace X := by
  have hT : IsTychonoff X := hX.isTychonoff
  have : T35Space X := isTychonoff_iff_t35Space.1 hT
  have : T2Space X := inferInstance
  have hK : ∀ K : Compactification X, IsFsigma K.remainder := hX.2
  obtain ⟨F, hFc, hFr⟩ := hK (betaCompactification X hT)
  exact isKSpace_of_closed_criterion fun A hA =>
    isClosed_of_compact_inter_closed (betaCompactification X hT) F hFc hFr A hA

end Engelking

end I3_9_5

section I3_9_6

open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X] [T35Space X]

omit [T35Space X] in
/-- If the extension of `K.c` to `βX` sends a point `q` to `K.c x`, then `q` is the image of `x`. -/
private lemma stone_eq_of_extend_eq_I3_9_6 (K : Compactification X) (q : StoneCech X) (x : X)
    (h : stoneCechExtend K.isEmbedding.continuous q = K.c x) : q = stoneCechUnit x := by
  by_contra hne
  obtain ⟨A, B, hA, hB, hxA, hqB, hAB⟩ := t2_separation (Ne.symm hne)
  have hUo : IsOpen (stoneCechUnit ⁻¹' A : Set X) := hA.preimage continuous_stoneCechUnit
  obtain ⟨W, hW, hWpre⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hUo
  have hcx : K.c x ∈ W := by
    have hx : x ∈ K.c ⁻¹' W := by
      rw [hWpre]
      exact hxA
    exact hx
  have hO : IsOpen (B ∩ stoneCechExtend K.isEmbedding.continuous ⁻¹' W) :=
    hB.inter (hW.preimage (continuous_stoneCechExtend _))
  have hOne : (B ∩ stoneCechExtend K.isEmbedding.continuous ⁻¹' W).Nonempty :=
    ⟨q, hqB, by rw [Set.mem_preimage, h]; exact hcx⟩
  obtain ⟨z, hz⟩ := denseRange_stoneCechUnit.exists_mem_open hO hOne
  have hzW : K.c z ∈ W := by
    have h2 : stoneCechExtend K.isEmbedding.continuous (stoneCechUnit z) ∈ W := hz.2
    rwa [stoneCechExtend_stoneCechUnit] at h2
  have hzA : stoneCechUnit z ∈ A := by
    have hz' : z ∈ K.c ⁻¹' W := hzW
    rw [hWpre] at hz'
    exact hz'
  exact Set.disjoint_left.1 hAB hzA hz.1

omit [T35Space X] in
/-- A `G_δ` description of `X` in `βX` gives an `F_σ` remainder in every compactification. -/
private lemma isFsigma_remainder_of_range_eq_I3_9_6 (K : Compactification X) (G : ℕ → Set (StoneCech X))
    (hG : ∀ n, IsOpen (G n)) (hrange : Set.range (stoneCechUnit : X → StoneCech X) = ⋂ n, G n) :
    IsFsigma K.remainder := by
  have hφc : Continuous (stoneCechExtend K.isEmbedding.continuous) := continuous_stoneCechExtend _
  have hφι : ∀ x, stoneCechExtend K.isEmbedding.continuous (stoneCechUnit x) = K.c x :=
    fun x => stoneCechExtend_stoneCechUnit _ x
  have hsurj : Set.range (stoneCechExtend K.isEmbedding.continuous) = univ := by
    have hcl : IsClosed (Set.range (stoneCechExtend K.isEmbedding.continuous)) :=
      (isCompact_range hφc).isClosed
    have hsub : Set.range K.c ⊆ Set.range (stoneCechExtend K.isEmbedding.continuous) := by
      rintro _ ⟨x, rfl⟩
      exact ⟨stoneCechUnit x, hφι x⟩
    have hcl' := closure_minimal hsub hcl
    rw [K.dense.closure_range] at hcl'
    exact eq_univ_of_univ_subset hcl'
  unfold IsFsigma
  refine ⟨fun n => stoneCechExtend K.isEmbedding.continuous '' (G n)ᶜ, fun n => ?_, ?_⟩
  · exact (((hG n).isClosed_compl.isCompact).image hφc).isClosed
  · unfold Compactification.remainder
    ext y
    constructor
    · intro hy
      have hyr : y ∈ Set.range (stoneCechExtend K.isEmbedding.continuous) := by
        rw [hsurj]
        exact mem_univ y
      obtain ⟨q, rfl⟩ := hyr
      have hqG : ∃ n, q ∉ G n := by
        by_contra hcon
        have hmem : q ∈ ⋂ n, G n := mem_iInter.2 fun n => by_contra fun h => hcon ⟨n, h⟩
        rw [← hrange] at hmem
        obtain ⟨x, rfl⟩ := hmem
        exact hy (Set.mem_range.2 ⟨x, (hφι x).symm⟩)
      obtain ⟨n, hn⟩ := hqG
      exact mem_iUnion.2 ⟨n, mem_image_of_mem _ hn⟩
    · intro hy
      obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      obtain ⟨q, hq, rfl⟩ := hn
      rintro ⟨x, hx⟩
      apply hq
      have hq' : q = stoneCechUnit x := stone_eq_of_extend_eq_I3_9_6 K q x hx.symm
      rw [hq']
      have hmem : stoneCechUnit x ∈ Set.range (stoneCechUnit : X → StoneCech X) := ⟨x, rfl⟩
      rw [hrange] at hmem
      exact mem_iInter.1 hmem n

/-- If the remainder of some compactification `K` of a Tychonoff space `Z` is an `F_σ`-set, then `Z` is
Čech-complete. The `F_σ` decomposition of `K` pulls back along the extension `βZ → K` (which reflects `Z`)
to an `F_σ` decomposition of the remainder of `βZ`, and that gives an `F_σ` remainder in every compactification. -/
private lemma isCechComplete_of_fsigma_remainder_I3_9_6 {Z : Type u} [TopologicalSpace Z] (hZ : IsTychonoff Z)
    (K : Compactification Z) (hK : IsFsigma K.remainder) : IsCechComplete Z := by
  obtain ⟨F, hFc, hFeq⟩ := hK
  have hFβ : ∀ n, IsClosed (stoneCechExtend K.isEmbedding.continuous ⁻¹' F n) :=
    fun n => (hFc n).preimage (continuous_stoneCechExtend _)
  have hcompl : (Set.range (stoneCechUnit : Z → StoneCech Z))ᶜ =
      ⋃ n, (stoneCechExtend K.isEmbedding.continuous ⁻¹' F n) := by
    ext q
    constructor
    · intro hq
      have hqK : stoneCechExtend K.isEmbedding.continuous q ∈ K.remainder := by
        unfold Compactification.remainder
        intro hmem
        obtain ⟨z, hz⟩ := hmem
        exact hq ⟨z, (stone_eq_of_extend_eq_I3_9_6 K q z hz.symm).symm⟩
      rw [hFeq] at hqK
      obtain ⟨n, hn⟩ := mem_iUnion.1 hqK
      exact mem_iUnion.2 ⟨n, hn⟩
    · intro hq
      obtain ⟨n, hn⟩ := mem_iUnion.1 hq
      intro hmem
      obtain ⟨z, rfl⟩ := hmem
      have hmemR : stoneCechExtend K.isEmbedding.continuous (stoneCechUnit z) ∈ K.remainder := by
        rw [hFeq]
        exact mem_iUnion.2 ⟨n, hn⟩
      unfold Compactification.remainder at hmemR
      exact hmemR ⟨z, (stoneCechExtend_stoneCechUnit _ z).symm⟩
  have hrange : Set.range (stoneCechUnit : Z → StoneCech Z) =
      ⋂ n, (stoneCechExtend K.isEmbedding.continuous ⁻¹' F n)ᶜ := by
    rw [← compl_compl (Set.range (stoneCechUnit : Z → StoneCech Z)), hcompl, compl_iUnion]
  exact ⟨hZ, fun K' => isFsigma_remainder_of_range_eq_I3_9_6 K' _ (fun n => (hFβ n).isOpen_compl) hrange⟩

/-- The closure of the image of an embedding into a compact Hausdorff space, viewed as a compactification. -/
private noncomputable abbrev closureCompactification_I3_9_6 {Z : Type u} [TopologicalSpace Z] {W : Type u}
    [TopologicalSpace W] [T2Space W] [CompactSpace W] (g : Z → W) (hg : IsEmbedding g) :
    Compactification Z where
  Y := closure (Set.range g)
  c := fun z => ⟨g z, subset_closure (Set.mem_range_self z)⟩
  isEmbedding := (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).1 hg
  compact := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  dense := by
    unfold DenseRange Dense
    intro y
    have h : Subtype.val '' Set.range (fun z : Z => (⟨g z, subset_closure (Set.mem_range_self z)⟩ :
        closure (Set.range g))) = Set.range g := by
      rw [← Set.range_comp]
      rfl
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, h]
    exact y.2

/-- Points of the closure-compactification are points of the closure; membership in the range of `c`
is membership of the underlying point in the range of `g`. -/
private lemma mem_range_closureCompactification {Z : Type u} [TopologicalSpace Z] {W : Type u}
    [TopologicalSpace W] [T2Space W] [CompactSpace W] (g : Z → W) (hg : IsEmbedding g)
    (y : (closureCompactification_I3_9_6 g hg).Y) :
    y ∈ Set.range (closureCompactification_I3_9_6 g hg).c ↔ (y : W) ∈ Set.range g := by
  constructor
  · rintro ⟨z, rfl⟩
    exact ⟨z, rfl⟩
  · rintro ⟨z, hz⟩
    exact ⟨z, Subtype.ext hz⟩

end Helpers

/-- Engelking 3.9.6. Čech-completeness is hereditary with respect to closed subspaces: if `X` is Čech-complete
and `F ⊆ X` is closed, then the subspace `F` is Čech-complete. -/
theorem isCechComplete_of_isClosed {X : Type u} [TopologicalSpace X] (hX : IsCechComplete X)
    {F : Set X} (hF : IsClosed F) :
    IsCechComplete ↥F := by
  have hXT : IsTychonoff X := hX.isTychonoff
  have : T35Space X := isTychonoff_iff_t35Space.1 hXT
  have hβ := hX.2 (betaCompactification X hXT)
  unfold IsFsigma at hβ
  obtain ⟨C0, hCc0, hCeq0⟩ := hβ
  obtain ⟨C, hCc, hCeq'⟩ : ∃ C : ℕ → Set (StoneCech X), (∀ n, IsClosed (C n)) ∧
      (Set.range (stoneCechUnit : X → StoneCech X))ᶜ = ⋃ n, C n := ⟨C0, hCc0, hCeq0⟩
  have hemb : IsEmbedding (fun z : F => (stoneCechUnit (z : X) : StoneCech X)) :=
    (isEmbedding_stoneCechUnit (X := X)).comp IsEmbedding.subtypeVal
  have hrangeF : Set.range (fun z : F => (stoneCechUnit (z : X) : StoneCech X)) =
      stoneCechUnit '' F := by
    ext q
    constructor
    · rintro ⟨z, rfl⟩
      exact ⟨z, z.2, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
  have hTF : IsTychonoff F := isTychonoff_iff_t35Space.2 inferInstance
  apply isCechComplete_of_fsigma_remainder_I3_9_6 hTF
    (closureCompactification_I3_9_6 (fun z : F => (stoneCechUnit (z : X) : StoneCech X)) hemb)
  unfold IsFsigma
  refine ⟨fun n => Subtype.val ⁻¹' (C n), fun n => (hCc n).preimage continuous_subtypeVal, ?_⟩
  have hkey : ∀ x : X, stoneCechUnit x ∈ closure (stoneCechUnit '' F) → x ∈ F := by
    intro x hx
    have hxc : x ∈ closure F := by
      rw [(isEmbedding_stoneCechUnit (X := X)).isInducing.closure_eq_preimage_closure_image]
      exact hx
    rwa [hF.closure_eq] at hxc
  ext y
  have yc : (y : StoneCech X) ∈ closure (stoneCechUnit '' F) := by
    rw [← hrangeF]
    exact y.2
  have hiff : (y : StoneCech X) ∉ stoneCechUnit '' F ↔ (y : StoneCech X) ∉ Set.range stoneCechUnit := by
    constructor
    · intro h hr
      obtain ⟨x, hxy⟩ := hr
      exact h ⟨x, hkey x (by rw [hxy]; exact yc), hxy⟩
    · intro h hi
      obtain ⟨x, _, hxy⟩ := hi
      exact h ⟨x, hxy⟩
  have hrem : y ∈ (closureCompactification_I3_9_6 (fun z : F => (stoneCechUnit (z : X) : StoneCech X)) hemb).remainder
      ↔ (y : StoneCech X) ∉ Set.range stoneCechUnit := by
    unfold Compactification.remainder
    rw [mem_compl_iff, mem_range_closureCompactification]
    exact (not_congr (Set.ext_iff.1 hrangeF _)).trans hiff
  rw [hrem, mem_iUnion]
  show (y : StoneCech X) ∈ (Set.range (stoneCechUnit : X → StoneCech X))ᶜ ↔ _
  rw [hCeq', mem_iUnion]
  rfl

/-- Engelking 3.9.6. Čech-completeness is hereditary with respect to `G_δ`-subspaces: if `X` is Čech-complete
and `A ⊆ X` is a `G_δ`-set in `X`, then the subspace `A` is Čech-complete. -/
theorem isCechComplete_of_isGdelta {X : Type u} [TopologicalSpace X] (hX : IsCechComplete X)
    {A : Set X} (hA : IsGδ A) :
    IsCechComplete ↥A := by
  have hXT : IsTychonoff X := hX.isTychonoff
  have : T35Space X := isTychonoff_iff_t35Space.1 hXT
  have hβ := hX.2 (betaCompactification X hXT)
  unfold IsFsigma at hβ
  obtain ⟨C0, hCc0, hCeq0⟩ := hβ
  obtain ⟨C, hCc, hCeq'⟩ : ∃ C : ℕ → Set (StoneCech X), (∀ n, IsClosed (C n)) ∧
      (Set.range (stoneCechUnit : X → StoneCech X))ᶜ = ⋃ n, C n := ⟨C0, hCc0, hCeq0⟩
  obtain ⟨U, hUo, hAU⟩ := isGδ_iff_exists_seq.1 hA
  have hW : ∀ n, ∃ W : Set (StoneCech X), IsOpen W ∧ stoneCechUnit ⁻¹' W = U n := fun n =>
    (isEmbedding_stoneCechUnit (X := X)).isInducing.isOpen_iff.1 (hUo n)
  choose W hWo hWpre using hW
  have hemb : IsEmbedding (fun z : A => (stoneCechUnit (z : X) : StoneCech X)) :=
    (isEmbedding_stoneCechUnit (X := X)).comp IsEmbedding.subtypeVal
  have hrangeA : Set.range (fun z : A => (stoneCechUnit (z : X) : StoneCech X)) =
      (⋂ n, W n) ∩ Set.range stoneCechUnit := by
    ext q
    constructor
    · rintro ⟨z, rfl⟩
      refine ⟨mem_iInter.2 fun n => ?_, ⟨z, rfl⟩⟩
      have hz : (z : X) ∈ U n := by
        have hzA : (z : X) ∈ ⋂ n, U n := by
          rw [← hAU]
          exact z.2
        exact mem_iInter.1 hzA n
      have hzW : (z : X) ∈ stoneCechUnit ⁻¹' W n := by
        rw [hWpre n]
        exact hz
      exact hzW
    · rintro ⟨hI, x, rfl⟩
      refine ⟨⟨x, ?_⟩, rfl⟩
      rw [hAU]
      exact mem_iInter.2 fun n => by
        rw [← hWpre n]
        exact mem_iInter.1 hI n
  have hTA : IsTychonoff A := isTychonoff_iff_t35Space.2 inferInstance
  apply isCechComplete_of_fsigma_remainder_I3_9_6 hTA
    (closureCompactification_I3_9_6 (fun z : A => (stoneCechUnit (z : X) : StoneCech X)) hemb)
  unfold IsFsigma
  refine ⟨fun n => (Subtype.val ⁻¹' (W n)ᶜ ∪ Subtype.val ⁻¹' (C n)), fun n => ?_, ?_⟩
  · exact ((hWo n).isClosed_compl.preimage continuous_subtypeVal).union
      ((hCc n).preimage continuous_subtypeVal)
  · ext y
    have hy : y ∈ (closureCompactification_I3_9_6 (fun z : A => (stoneCechUnit (z : X) : StoneCech X)) hemb).remainder
        ↔ (y : StoneCech X) ∉ (⋂ n, W n) ∩ Set.range stoneCechUnit := by
      unfold Compactification.remainder
      rw [mem_compl_iff, mem_range_closureCompactification]
      exact not_congr (Set.ext_iff.1 hrangeA _)
    rw [hy, mem_iUnion]
    constructor
    · intro h
      by_cases hr : (y : StoneCech X) ∈ Set.range (stoneCechUnit : X → StoneCech X)
      · have hex : ∃ n, (y : StoneCech X) ∉ W n := by
          by_contra hc
          exact h ⟨mem_iInter.2 fun n => by
            by_contra hn
            exact hc ⟨n, hn⟩, hr⟩
        obtain ⟨n, hn⟩ := hex
        exact ⟨n, Or.inl hn⟩
      · have hr' : (y : StoneCech X) ∈ (Set.range (stoneCechUnit : X → StoneCech X))ᶜ := hr
        rw [hCeq', mem_iUnion] at hr'
        obtain ⟨n, hn⟩ := hr'
        exact ⟨n, Or.inr hn⟩
    · rintro ⟨n, hn | hn⟩ ⟨hI, hr⟩
      · have hn' : (y : StoneCech X) ∈ (W n)ᶜ := hn
        exact hn' (mem_iInter.1 hI n)
      · have hnot : (y : StoneCech X) ∈ (Set.range (stoneCechUnit : X → StoneCech X))ᶜ := by
          rw [hCeq']
          exact mem_iUnion.2 ⟨n, hn⟩
        exact hnot hr

end Engelking

end I3_9_6

section I3_9_D_Baire_product_counterexamples_remark

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.D.Baire-product-counterexamples-remark (cited, Oxtoby [1961], under the continuum
hypothesis). There are Baire spaces `X`, `Y` whose Cartesian product is not a Baire space, assuming
`ℵ₁ = 𝔠`. -/
def Cited.oxtoby_example_under_CH : Prop :=
  Cardinal.aleph.{0} 1 = Cardinal.continuum.{0} →
    ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsBaireSpace X ∧ IsBaireSpace Y ∧ ¬ IsBaireSpace (X × Y)

/-- Engelking 3.9.D.Baire-product-counterexamples-remark (cited, P. E. Cohen [1976]). There are Baire
spaces `X`, `Y` whose Cartesian product is not a Baire space, with no use of the continuum hypothesis. -/
def Cited.cohen_example : Prop :=
  ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    IsBaireSpace X ∧ IsBaireSpace Y ∧ ¬ IsBaireSpace (X × Y)

/-- Engelking 3.9.D.Baire-product-counterexamples-remark (cited, Krom [1974]). From any pair of Baire
spaces whose product is not a Baire space, one obtains a pair of metrizable spaces with the same property. -/
def Cited.krom_metrizable_pair : Prop :=
  ∀ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    IsBaireSpace X → IsBaireSpace Y → ¬ IsBaireSpace (X × Y) →
      ∃ (X' : Type u) (Y' : Type u) (_ : TopologicalSpace X') (_ : TopologicalSpace Y'),
        TopologicalSpace.MetrizableSpace X' ∧ TopologicalSpace.MetrizableSpace Y' ∧
        IsBaireSpace X' ∧ IsBaireSpace Y' ∧ ¬ IsBaireSpace (X' × Y')

/-- Engelking 3.9.D.Baire-product-counterexamples-remark (cited, Fleissner and Kunen [1978]). There are
metrizable Baire spaces whose Cartesian product is not a Baire space. -/
def Cited.fleissner_kunen_metrizable_example : Prop :=
  ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    TopologicalSpace.MetrizableSpace X ∧ TopologicalSpace.MetrizableSpace Y ∧
    IsBaireSpace X ∧ IsBaireSpace Y ∧ ¬ IsBaireSpace (X × Y)

/-- Engelking 3.9.D.Baire-product-counterexamples-remark (cited, R. Pol [1979]). There are metrizable
Baire spaces whose Cartesian product is not a Baire space. -/
def Cited.pol_metrizable_example : Prop :=
  ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    TopologicalSpace.MetrizableSpace X ∧ TopologicalSpace.MetrizableSpace Y ∧
    IsBaireSpace X ∧ IsBaireSpace Y ∧ ¬ IsBaireSpace (X × Y)

end Engelking

end I3_9_D_Baire_product_counterexamples_remark

section I3_9_D_Baire_product_same_way_remark

open Set Topology
namespace Engelking

universe u

/-! Helper material for the two statements below.

The common core is a Kuratowski-Ulam type argument: for open dense sets `G n` in `X × Y`, one builds
(for each level `n`) a maximal family of boxes `q.1 × q.2 ⊆ G n` with pairwise disjoint first coordinates,
refining the previous level. The Baire property of `X` gives a point `x` lying in one box of every level;
the chain of second coordinates is then nested, and a nested-sequence property of `Y` gives `y`.
The nested-sequence property is supplied by countable compactness (first statement) or by pseudocompactness
(second statement). -/

/-- Boxes `q = (U, V)` inside `G`, nested in `p`, with pairwise disjoint first coordinates. -/
private def boxFamily {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (G : Set (X × Y))
    (p : Set X × Set Y) : Set (Set (Set X × Set Y)) :=
  {M | (∀ q ∈ M, IsOpen q.1 ∧ q.1.Nonempty ∧ IsOpen q.2 ∧ q.2.Nonempty ∧ q.1 ⊆ p.1 ∧
        closure q.2 ⊆ p.2 ∧ q.1 ×ˢ q.2 ⊆ G) ∧
      (∀ q ∈ M, ∀ q' ∈ M, q ≠ q' → Disjoint q.1 q'.1)}

/-- Zorn's lemma: a maximal box family exists. -/
private theorem exists_maximal_boxFamily {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (G : Set (X × Y)) (p : Set X × Set Y) :
    ∃ M, Maximal (· ∈ boxFamily G p) M := by
  apply zorn_subset
  intro c hc hch
  refine ⟨⋃₀ c, ?_, fun s hs => Set.subset_sUnion_of_mem hs⟩
  refine ⟨fun q hq => ?_, fun q hq q' hq' hne => ?_⟩
  · obtain ⟨M, hMc, hqM⟩ := Set.mem_sUnion.1 hq
    exact (hc hMc).1 q hqM
  · obtain ⟨M, hMc, hqM⟩ := Set.mem_sUnion.1 hq
    obtain ⟨M', hM'c, hq'M'⟩ := Set.mem_sUnion.1 hq'
    rcases hch.total hMc hM'c with h | h
    · exact (hc hM'c).2 q (h hqM) q' hq'M' hne
    · exact (hc hMc).2 q hqM q' (h hq'M') hne

/-- A maximal box family in an open dense set has first coordinates dense in every open set inside the
first coordinate of `p` (the second coordinate of `p` being nonempty open). -/
private theorem dense_proj_of_boxFamily {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {G : Set (X × Y)} (hGo : IsOpen G) (hGd : Dense G)
    (hreg : ∀ {y : Y} {N : Set Y}, IsOpen N → y ∈ N → ∃ M : Set Y, IsOpen M ∧ y ∈ M ∧ closure M ⊆ N)
    {p : Set X × Set Y} {M : Set (Set X × Set Y)} (hM : Maximal (· ∈ boxFamily G p) M)
    {W : Set X} (hW : IsOpen W) (hWne : W.Nonempty) (hWp : W ⊆ p.1)
    (hV : IsOpen p.2) (hVne : p.2.Nonempty) :
    ∃ q ∈ M, (W ∩ q.1).Nonempty := by
  by_contra hcon
  obtain ⟨⟨x, y⟩, hzWV, hzG⟩ := hGd.inter_open_nonempty (W ×ˢ p.2) (hW.prod hV) (hWne.prod hVne)
  obtain ⟨hxW, hyV⟩ := hzWV
  obtain ⟨A', B', hA', hB', hxA', hyB', hsub⟩ := isOpen_prod_iff.1 hGo x y hzG
  have hU0 : IsOpen (A' ∩ W) := hA'.inter hW
  have hV0 : IsOpen (B' ∩ p.2) := hB'.inter hV
  obtain ⟨M', hM'o, hyM', hM'cl⟩ := hreg (y := y) hV0 ⟨hyB', hyV⟩
  have hqprops : IsOpen (A' ∩ W) ∧ (A' ∩ W).Nonempty ∧ IsOpen M' ∧ M'.Nonempty ∧ (A' ∩ W) ⊆ p.1 ∧
      closure M' ⊆ p.2 ∧ (A' ∩ W) ×ˢ M' ⊆ G := by
    refine ⟨hU0, ⟨x, hxA', hxW⟩, hM'o, ⟨y, hyM'⟩, fun z hz => hWp hz.2, fun z hz => (hM'cl hz).2, ?_⟩
    intro z hz
    exact hsub (Set.mk_mem_prod hz.1.1 (hM'cl (subset_closure hz.2)).1)
  have hins : insert (A' ∩ W, M') M ∈ boxFamily G p := by
    refine ⟨fun r hr => ?_, fun r hr r' hr' hne => ?_⟩
    · rcases hr with rfl | hr1
      · exact hqprops
      · exact hM.1.1 r hr1
    · rcases hr with rfl | hr1 <;> rcases hr' with rfl | hr2
      · exact absurd rfl hne
      · exact Set.disjoint_left.2 fun a ha ha' => hcon ⟨r', hr2, a, ha.2, ha'⟩
      · exact Set.disjoint_left.2 fun a ha ha' => hcon ⟨r, hr1, a, ha'.2, ha⟩
      · exact hM.1.2 r hr1 r' hr2 hne
  have hqM : (A' ∩ W, M') ∈ M :=
    hM.2 hins (Set.subset_insert _ _) (Set.mem_insert _ _)
  exact hcon ⟨(A' ∩ W, M'), hqM, x, hxW, hxA', hxW⟩

/-- Regularity gives small closed neighbourhoods. -/
private theorem sep_of_regular {Y : Type u} [TopologicalSpace Y] (hY : IsRegularSpace Y)
    {y : Y} {N : Set Y} (hN : IsOpen N) (hy : y ∈ N) :
    ∃ M : Set Y, IsOpen M ∧ y ∈ M ∧ closure M ⊆ N := by
  obtain ⟨_, hsep⟩ := hY
  obtain ⟨U₁, U₂, h₁, h₂, hyU₁, hF, hdisj⟩ := hsep y Nᶜ hN.isClosed_compl (fun h => h hy)
  have hD : Disjoint U₁ U₂ := Set.disjoint_iff_inter_eq_empty.2 hdisj
  have hsub : closure U₁ ⊆ U₂ᶜ :=
    closure_minimal (fun z hz hz2 => Set.disjoint_left.1 hD hz hz2) h₂.isClosed_compl
  exact ⟨U₁, h₁, hyU₁, hsub.trans (compl_subset_comm.1 hF)⟩

/-- Complete regularity gives small closed neighbourhoods. -/
private theorem sep_of_tychonoff {Y : Type u} [TopologicalSpace Y] (hY : IsTychonoff Y)
    {y : Y} {N : Set Y} (hN : IsOpen N) (hy : y ∈ N) :
    ∃ M : Set Y, IsOpen M ∧ y ∈ M ∧ closure M ⊆ N := by
  obtain ⟨_, hT⟩ := hY
  obtain ⟨f, hfc, hf0, hf1⟩ := hT y Nᶜ hN.isClosed_compl (fun h => h hy)
  have hgc : Continuous (fun z => ((f z : unitInterval) : ℝ)) := continuous_subtypeVal.comp hfc
  have hMo : IsOpen ((fun z => ((f z : unitInterval) : ℝ)) ⁻¹' Iio (1 / 2)) :=
    isOpen_Iio.preimage hgc
  have hcl : closure ((fun z => ((f z : unitInterval) : ℝ)) ⁻¹' Iio (1 / 2)) ⊆
      (fun z => ((f z : unitInterval) : ℝ)) ⁻¹' Iic (1 / 2) :=
    closure_minimal (fun z (hz : ((f z : unitInterval) : ℝ) < 1 / 2) => le_of_lt hz)
      (isClosed_Iic.preimage hgc)
  refine ⟨_, hMo, ?_, fun z hz => ?_⟩
  · show ((f y : unitInterval) : ℝ) < 1 / 2
    rw [hf0]
    norm_num
  · by_contra hzN
    have h1 : ((f z : unitInterval) : ℝ) = 1 := by
      rw [hf1 z hzN]
      norm_num
    have hle : ((f z : unitInterval) : ℝ) ≤ 1 / 2 := hcl hz
    rw [h1] at hle
    norm_num at hle

/-- Countable compactness gives the nested-sequence property. -/
private theorem nested_of_countablyCompact {Y : Type u} [TopologicalSpace Y] (hc : CountablyCompactSpace Y)
    (V : ℕ → Set Y) (hVne : ∀ n, (V n).Nonempty)
    (hVc : ∀ n, closure (V (n + 1)) ⊆ V n) : ∃ y, ∀ n, y ∈ V n := by
  have hanti : Antitone (fun n => closure (V n)) :=
    antitone_nat_of_succ_le (fun n => fun z hz => subset_closure (hVc n hz))
  have hmono : Monotone (fun n => (closure (V n))ᶜ) := fun a b hab => compl_subset_compl.2 (hanti hab)
  have hy : ∃ y, ∀ n, y ∈ closure (V n) := by
    by_contra hne
    push Not at hne
    have hcov : (univ : Set Y) ⊆ ⋃ n, (closure (V n))ᶜ := fun y _ => mem_iUnion.2 (hne y)
    obtain ⟨i, hi⟩ := (isCountablyCompact_univ_iff.2 hc).elim_directed_cover
      (fun n => (closure (V n))ᶜ) (fun n => isClosed_closure.isOpen_compl) hcov hmono.directed_le
    obtain ⟨z, hz⟩ := hVne i
    exact hi (mem_univ z) (subset_closure hz)
  obtain ⟨y, hy⟩ := hy
  exact ⟨y, fun n => hVc n (hy (n + 1))⟩

/-- Pseudocompactness gives the nested-sequence property, by a locally finite bump-function sum. -/
private theorem nested_of_pseudocompact {Y : Type u} [TopologicalSpace Y] (hY : IsPseudocompactSpace Y)
    (V : ℕ → Set Y) (hVo : ∀ n, IsOpen (V n)) (hVne : ∀ n, (V n).Nonempty)
    (hVc : ∀ n, closure (V (n + 1)) ⊆ V n) : ∃ y, ∀ n, y ∈ V n := by
  obtain ⟨htyc, hbd⟩ := hY
  have hanti : Antitone V :=
    antitone_nat_of_succ_le (fun n => fun z hz => hVc n (subset_closure hz))
  have hclos : ∃ y, ∀ n, y ∈ closure (V n) := by
    by_contra hne
    push Not at hne
    choose a ha using hVne
    have hbump : ∀ n, ∃ g : Y → ℝ, Continuous g ∧ (∀ z, 0 ≤ g z) ∧ g (a n) = 1 ∧
        ∀ z, z ∉ V n → g z = 0 := by
      intro n
      obtain ⟨f, hfc, hf0, hf1⟩ := htyc.2 (a n) (V n)ᶜ (hVo n).isClosed_compl (fun h => h (ha n))
      refine ⟨fun z => 1 - ((f z : unitInterval) : ℝ), continuous_const.sub
        (continuous_subtypeVal.comp hfc), fun z => sub_nonneg.2 (f z).2.2, ?_, fun z hz => ?_⟩
      · simp [hf0]
      · simp [hf1 z hz]
    choose g hgc hg0 hg1 hgz using hbump
    have hvan : ∀ m y, y ∉ closure (V m) → ∀ k, m ≤ k → g k y = 0 := by
      intro m y hy k hk
      exact hgz k y (fun hyk => hy (subset_closure (hanti hk hyk)))
    have hsum : ∀ y, Summable (fun n : ℕ => ((n : ℝ) + 1) * g n y) := by
      intro y
      obtain ⟨m, hym⟩ := hne y
      refine summable_of_ne_finset_zero (s := Finset.range m) (fun k hk => ?_)
      rw [hvan m y hym k (not_lt.1 (fun h => hk (Finset.mem_range.2 h))), mul_zero]
    obtain ⟨Φ, hΦ⟩ : ∃ Φ : Y → ℝ, ∀ z, Φ z = ∑' n : ℕ, ((n : ℝ) + 1) * g n z := ⟨_, fun z => rfl⟩
    have hΦc : Continuous Φ := by
      rw [continuous_iff_continuousAt]
      intro y
      obtain ⟨m, hym⟩ := hne y
      have hev : (fun z => ∑ k ∈ Finset.range m, ((k : ℝ) + 1) * g k z) =ᶠ[nhds y] Φ := by
        filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hym] with z hz
        rw [hΦ, tsum_eq_sum (s := Finset.range m) (fun k hk => ?_)]
        rw [hvan m z hz k (not_lt.1 (fun h => hk (Finset.mem_range.2 h))), mul_zero]
      exact (continuous_finsetSum _ fun k _ => continuous_const.mul (hgc k)).continuousAt.congr hev
    obtain ⟨C, hC⟩ := (isBoundedFunction_iff.1 (hbd Φ hΦc)).1
    obtain ⟨n, hn⟩ := exists_nat_gt C
    have hle : ((n : ℝ) + 1) ≤ Φ (a n) := by
      have h := le_hasSum (hsum (a n)).hasSum n (fun j _ => mul_nonneg (by positivity) (hg0 j (a n)))
      rw [hΦ]
      simp only [hg1 n, mul_one] at h
      exact h
    have hCle : Φ (a n) ≤ C := hC (Set.mem_range_self (a n))
    linarith
  obtain ⟨y, hy⟩ := hclos
  exact ⟨y, fun n => hVc n (hy (n + 1))⟩

/-- The core Kuratowski-Ulam type argument: a Baire space `X` times a space `Y` in which
decreasing sequences of nonempty open sets (with closure chain) have a common point, and which is
regular, is a Baire space. -/
private theorem baire_prod_of_chain {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hXb : BaireSpace X)
    (hreg : ∀ {y : Y} {N : Set Y}, IsOpen N → y ∈ N → ∃ M : Set Y, IsOpen M ∧ y ∈ M ∧ closure M ⊆ N)
    (hchain : ∀ V : ℕ → Set Y, (∀ n, IsOpen (V n)) → (∀ n, (V n).Nonempty) →
      (∀ n, closure (V (n + 1)) ⊆ V n) → ∃ y, ∀ n, y ∈ V n) :
    BaireSpace (X × Y) := by
  refine ⟨fun G hGo hGd => ?_⟩
  rw [dense_iff_inter_open]
  intro W hW hWne
  obtain ⟨⟨w1, w2⟩, hw⟩ := hWne
  obtain ⟨A, B, hA, hB, hwA, hwB, hABW⟩ := isOpen_prod_iff.1 hW w1 w2 hw
  have hAne : A.Nonempty := ⟨w1, hwA⟩
  have hBne : B.Nonempty := ⟨w2, hwB⟩
  have hMxex : ∀ (G : Set (X × Y)) (p : Set X × Set Y), ∃ M, Maximal (· ∈ boxFamily G p) M :=
    fun G p => exists_maximal_boxFamily G p
  choose Mx hMx using hMxex
  obtain ⟨F, hF0, hFs⟩ : ∃ F : ℕ → Set (Set X × Set Y), F 0 = Mx (G 0) (A, B) ∧
      ∀ n, F (n + 1) = ⋃ p ∈ F n, Mx (G (n + 1)) p :=
    ⟨fun n => Nat.rec (motive := fun _ => Set (Set X × Set Y)) (Mx (G 0) (A, B))
      (fun k Fk => ⋃ p ∈ Fk, Mx (G (k + 1)) p) n, rfl, fun n => rfl⟩
  -- Properties of the levels: boxes are open, inside `G n`, and disjoint at each level.
  have hP12 : ∀ n, (∀ q ∈ F n, IsOpen q.1 ∧ q.1.Nonempty ∧ IsOpen q.2 ∧ q.2.Nonempty ∧
      q.1 ×ˢ q.2 ⊆ G n) ∧ (∀ q ∈ F n, ∀ q' ∈ F n, q ≠ q' → Disjoint q.1 q'.1) := by
    intro n
    induction n with
    | zero =>
      rw [hF0]
      refine ⟨fun q hq => ?_, (hMx (G 0) (A, B)).1.2⟩
      obtain ⟨h1, h2, h3, h4, -, -, h7⟩ := (hMx (G 0) (A, B)).1.1 q hq
      exact ⟨h1, h2, h3, h4, h7⟩
    | succ k ih =>
      rw [hFs k]
      refine ⟨fun q hq => ?_, fun q hq q' hq' hne => ?_⟩
      · obtain ⟨p, -, hqp⟩ := Set.mem_iUnion₂.1 hq
        obtain ⟨h1, h2, h3, h4, -, -, h7⟩ := (hMx (G (k + 1)) p).1.1 q hqp
        exact ⟨h1, h2, h3, h4, h7⟩
      · obtain ⟨p, hpF, hqp⟩ := Set.mem_iUnion₂.1 hq
        obtain ⟨p', hpF', hq'p'⟩ := Set.mem_iUnion₂.1 hq'
        by_cases hpp : p = p'
        · subst hpp
          exact (hMx (G (k + 1)) p).1.2 q hqp q' hq'p' hne
        · obtain ⟨-, -, -, -, h5, -, -⟩ := (hMx (G (k + 1)) p).1.1 q hqp
          obtain ⟨-, -, -, -, h5', -, -⟩ := (hMx (G (k + 1)) p').1.1 q' hq'p'
          exact Disjoint.mono h5 h5' (ih.2 p hpF p' hpF' hpp)
  -- Density of first coordinates of level `n` inside every open subset of `A`.
  have hP3 : ∀ n, ∀ W' : Set X, IsOpen W' → W' ⊆ A → W'.Nonempty →
      ∃ q ∈ F n, (W' ∩ q.1).Nonempty := by
    intro n
    induction n with
    | zero =>
      intro W' hW' hW'A hW'ne
      rw [hF0]
      exact dense_proj_of_boxFamily (hGo 0) (hGd 0) hreg (hMx (G 0) (A, B)) hW' hW'ne hW'A hB hBne
    | succ k ih =>
      intro W' hW' hW'A hW'ne
      obtain ⟨p, hpF, hWp⟩ := ih W' hW' hW'A hW'ne
      obtain ⟨hp1o, -, hp2o, hp2ne, -⟩ := (hP12 k).1 p hpF
      obtain ⟨q, hqM, hq⟩ := dense_proj_of_boxFamily (hGo (k + 1)) (hGd (k + 1)) hreg
        (hMx (G (k + 1)) p) (hW'.inter hp1o) hWp Set.inter_subset_right hp2o hp2ne
      refine ⟨q, ?_, hq.mono (fun z (hz : z ∈ (W' ∩ p.1) ∩ q.1) => (⟨hz.1.1, hz.2⟩ : z ∈ W' ∩ q.1))⟩
      rw [hFs k]
      exact Set.mem_iUnion₂.2 ⟨p, hpF, hqM⟩
  -- Baire property of `X`.
  obtain ⟨H, hH⟩ : ∃ H : ℕ → Set X, ∀ n, H n = (⋃ q ∈ F n, q.1) ∪ (closure A)ᶜ := ⟨_, fun n => rfl⟩
  have hHo : ∀ n, IsOpen (H n) := by
    intro n
    rw [hH]
    exact (isOpen_biUnion fun q hq => ((hP12 n).1 q hq).1).union isClosed_closure.isOpen_compl
  have hHd : ∀ n, Dense (H n) := by
    intro n
    rw [dense_iff_inter_open]
    intro U hU hUne
    by_cases hc : ∃ w ∈ U, w ∉ closure A
    · obtain ⟨w, hwU, hwc⟩ := hc
      refine ⟨w, hwU, ?_⟩
      rw [hH]
      exact Or.inr hwc
    · push Not at hc
      obtain ⟨w0, hw0⟩ := hUne
      obtain ⟨z, hzU, hzA⟩ := mem_closure_iff.1 (hc w0 hw0) U hU hw0
      obtain ⟨q, hqF, z', hz'⟩ := hP3 n (U ∩ A) (hU.inter hA) Set.inter_subset_right
        ⟨z, hzU, hzA⟩
      refine ⟨z', hz'.1.1, ?_⟩
      rw [hH]
      exact Or.inl (Set.mem_iUnion₂.2 ⟨q, hqF, hz'.2⟩)
  have hD : Dense (⋂ n, H n) := dense_iInter_of_isOpen hHo hHd
  obtain ⟨x, hxA, hxH⟩ := hD.inter_open_nonempty A hA hAne
  have hxO : ∀ n, ∃ q ∈ F n, x ∈ q.1 := by
    intro n
    have hx := Set.mem_iInter.1 hxH n
    rw [hH] at hx
    rcases hx with hx | hx
    · obtain ⟨q, hqF, hxq⟩ := Set.mem_iUnion₂.1 hx
      exact ⟨q, hqF, hxq⟩
    · exact (hx (subset_closure hxA)).elim
  choose q hqF hxq using hxO
  -- The second coordinates form a nested chain of open sets.
  have hchainq : ∀ n, closure (q (n + 1)).2 ⊆ (q n).2 := by
    intro n
    have hmem : q (n + 1) ∈ ⋃ p ∈ F n, Mx (G (n + 1)) p := by
      rw [← hFs n]
      exact hqF (n + 1)
    obtain ⟨p, hpF, hqp⟩ := Set.mem_iUnion₂.1 hmem
    obtain ⟨-, -, -, -, h5, h6, -⟩ := (hMx (G (n + 1)) p).1.1 _ hqp
    have hpeq : p = q n := by
      by_contra hne
      exact Set.disjoint_left.1 ((hP12 n).2 p hpF (q n) (hqF n) hne) (h5 (hxq (n + 1))) (hxq n)
    rw [hpeq] at h6
    exact h6
  obtain ⟨y, hy⟩ := hchain (fun n => (q n).2)
    (fun n => ((hP12 n).1 (q n) (hqF n)).2.2.1)
    (fun n => ((hP12 n).1 (q n) (hqF n)).2.2.2.1)
    (fun n => hchainq n)
  have hyB : y ∈ B := by
    have hq0 : q 0 ∈ Mx (G 0) (A, B) := by
      rw [← hF0]
      exact hqF 0
    obtain ⟨-, -, -, -, -, h6, -⟩ := (hMx (G 0) (A, B)).1.1 _ hq0
    exact h6 (subset_closure (hy 0))
  refine ⟨(x, y), ?_, Set.mem_iInter.2 fun n => ?_⟩
  · exact hABW (Set.mk_mem_prod hxA hyB)
  · exact ((hP12 n).1 (q n) (hqF n)).2.2.2.2 (Set.mk_mem_prod (hxq n) (hy n))

/-- Engelking 3.9.D.Baire-product-same-way-remark. If `X` is a Baire space and `Y` is a regular countably compact
space, then the product `X × Y` is a Baire space. -/
theorem isBaireSpace_prod_of_regular_countablyCompact {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsBaireSpace X) (hY : IsRegularSpace Y) (hYc : IsCountablyCompactSpace Y) :
    IsBaireSpace (X × Y) := by
  have hc : CountablyCompactSpace Y := (isCountablyCompactSpace_iff.1 hYc).2
  exact isBaireSpace_iff_baireSpace.2 (baire_prod_of_chain (isBaireSpace_iff_baireSpace.1 hX)
    (fun hN hy => sep_of_regular hY hN hy)
    (fun V _ hVne hVc => nested_of_countablyCompact hc V hVne hVc))

/-- Engelking 3.9.D.Baire-product-same-way-remark. If `X` is a Baire space and `Y` is a pseudocompact space, then
the product `X × Y` is a Baire space. -/
theorem isBaireSpace_prod_of_pseudocompact {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsBaireSpace X) (hY : IsPseudocompactSpace Y) :
    IsBaireSpace (X × Y) := by
  obtain ⟨hTY, hbd⟩ := hY
  have hY' : IsPseudocompactSpace Y := ⟨hTY, hbd⟩
  exact isBaireSpace_iff_baireSpace.2 (baire_prod_of_chain (isBaireSpace_iff_baireSpace.1 hX)
    (fun hN hy => sep_of_tychonoff hTY hN hy)
    (fun V hVo hVne hVc => nested_of_pseudocompact hY' V hVo hVne hVc))

end Engelking

end I3_9_D_Baire_product_same_way_remark

section I3_9_D_compact_and_locally_compact_examples

open Set Topology
namespace Engelking

universe u

section Helpers

/-- If every point of a space `Z` has a compact neighbourhood, then for every compactification `K` of `Z` the
image of `Z` is open in `K.Y`: a locally compact dense subspace of a Hausdorff space is open. -/
private lemma isOpen_range_of_compact_nbhds_I3_9_D_compact_and_locally_compact_examples {Z : Type u} [TopologicalSpace Z] (K : Compactification Z)
    (hloc : ∀ z : Z, ∃ N : Set Z, IsCompact N ∧ N ∈ 𝓝 z) : IsOpen (Set.range K.c) := by
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨z, rfl⟩
  obtain ⟨N, hNc, hN⟩ := hloc z
  obtain ⟨V, hVN, hVo, hzV⟩ := mem_nhds_iff.1 hN
  obtain ⟨O, hO, hVpre⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hVo
  have hC : IsClosed (K.c '' N) := (hNc.image K.isEmbedding.continuous).isClosed
  refine ⟨O, ?_, hO, ?_⟩
  · intro y hy
    have hy' : y ∈ closure (Set.range K.c) := by
      rw [K.dense.closure_range]
      exact mem_univ y
    have h1 : y ∈ closure (O ∩ Set.range K.c) := hO.inter_closure ⟨hy, hy'⟩
    have h2 : O ∩ Set.range K.c ⊆ K.c '' N := by
      rintro w ⟨hwO, a, rfl⟩
      have ha : a ∈ V := by
        rw [← hVpre]
        exact hwO
      exact ⟨a, hVN ha, rfl⟩
    have h3 : closure (O ∩ Set.range K.c) ⊆ K.c '' N := closure_minimal h2 hC
    obtain ⟨a, _, rfl⟩ := h3 h1
    exact ⟨a, rfl⟩
  · rw [← hVpre] at hzV
    exact hzV

/-- A Tychonoff space in which every point has a compact neighbourhood is Čech-complete. -/
private lemma isCechComplete_of_locally_compact_tychonoff {Z : Type u} [TopologicalSpace Z]
    (hZ : IsTychonoff Z) [LocallyCompactSpace Z] : IsCechComplete Z := by
  refine ⟨hZ, fun K => ?_⟩
  have hc : IsClosed K.remainder := by
    unfold Compactification.remainder
    exact (isOpen_range_of_compact_nbhds_I3_9_D_compact_and_locally_compact_examples K (fun z => exists_compact_mem_nhds z)).isClosed_compl
  exact IsClosed.isFsigma hc

/-- If every point has an open neighbourhood with Hausdorff closure, the space is Hausdorff. -/
private lemma t2Space_of_closure_t2 {Z : Type u} [TopologicalSpace Z]
    (hloc : ∀ z : Z, ∃ U : Set Z, IsOpen U ∧ z ∈ U ∧ T2Space (closure U)) : T2Space Z := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨U, hUo, hxU, hT2⟩ := hloc x
  by_cases hyK : y ∈ closure U
  · -- Separate `x`, `y` inside the Hausdorff closure, then push the separation out to `Z`.
    have hne : (⟨x, subset_closure hxU⟩ : closure U) ≠ ⟨y, hyK⟩ :=
      fun e => hxy (congrArg Subtype.val e)
    obtain ⟨A, B, hA, hB, hxA, hyB, hAB⟩ := t2_separation hne
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hA
    obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hB
    refine ⟨U ∩ O, O', hUo.inter hO, hO', ⟨hxU, hxA⟩, hyB, ?_⟩
    rw [Set.disjoint_left]
    rintro w ⟨hwU, hwO⟩ hwO'
    exact Set.disjoint_left.1 hAB
      (show (⟨w, subset_closure hwU⟩ : closure U) ∈ Subtype.val ⁻¹' O from hwO)
      (show (⟨w, subset_closure hwU⟩ : closure U) ∈ Subtype.val ⁻¹' O' from hwO')
  · refine ⟨U, (closure U)ᶜ, hUo, isClosed_closure.isOpen_compl, hxU, hyK, ?_⟩
    rw [Set.disjoint_left]
    intro w hwU hwc
    exact hwc (subset_closure hwU)

/-- A Hausdorff locally compact space is completely regular. -/
private lemma completelyRegular_of_t2_locallyCompact {Z : Type u} [TopologicalSpace Z] [T2Space Z]
    [LocallyCompactSpace Z] : CompletelyRegularSpace Z := by
  rw [completelyRegularSpace_iff_isOpen]
  intro x K hK hxK
  obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isCompact (isCompact_singleton (x := x))
    hK.isClosed_compl (Set.disjoint_singleton_left.2 (by simpa using hxK))
  refine ⟨fun y => ⟨f y, hfI y⟩, f.continuous.subtype_mk _, ?_, ?_⟩
  · exact Subtype.ext (by simpa using hf0 (Set.mem_singleton x))
  · intro y hy
    exact Subtype.ext (by simpa using hf1 hy)

/-- A Hausdorff locally compact space is Čech-complete. -/
private lemma isCechComplete_of_t2_locally_compact {Z : Type u} [TopologicalSpace Z] [T2Space Z]
    [LocallyCompactSpace Z] : IsCechComplete Z :=
  isCechComplete_of_locally_compact_tychonoff
    (isTychonoff_iff.2 ⟨inferInstance, completelyRegular_of_t2_locallyCompact⟩)

end Helpers

/-- Engelking 3.9.D.compact-and-locally-compact-examples. Every compact space is Čech-complete. -/
theorem isCechComplete_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsCompactSpace X) : IsCechComplete X := by
  obtain ⟨hT2, hC⟩ := isCompactSpace_iff.1 h
  have := hT2
  have := hC
  refine ⟨isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩, fun K => ?_⟩
  -- The image of the compact space `X` is compact, hence closed in `cX`; it is dense, so it is all of `cX`.
  have hcl : IsClosed (Set.range K.c) := by
    rw [← Set.image_univ]
    exact (isCompact_univ.image K.isEmbedding.continuous).isClosed
  have hrange : Set.range K.c = univ := by
    have h1 := hcl.closure_eq
    rw [K.dense.closure_range] at h1
    exact h1.symm
  have hrem : K.remainder = ∅ := by
    unfold Compactification.remainder
    rw [hrange, compl_univ]
  rw [hrem]
  exact IsClosed.isFsigma isClosed_empty

/-- Engelking 3.9.D.compact-and-locally-compact-examples. Every locally compact space is Čech-complete. -/
theorem isCechComplete_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : IsCechComplete X := by
  have hT2 : T2Space X := t2Space_of_closure_t2 (fun x => by
    obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := h x
    exact ⟨U, hUo, hxU, (isCompactSpace_iff.1 hc).1⟩)
  have := hT2
  have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 h
  exact isCechComplete_of_t2_locally_compact

/-- Engelking 3.9.D.compact-and-locally-compact-examples. The space of all irrational numbers, with the
subspace topology from the real line, is Čech-complete. -/
theorem isCechComplete_irrationals : IsCechComplete {x : ℝ // Irrational x} := by
  -- The real line is Tychonoff and locally compact, hence Čech-complete.
  have hR : IsCechComplete ℝ :=
    isCechComplete_of_locally_compact_tychonoff (isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩)
  -- The irrationals are the complement of the countable set of rationals, hence a `G_δ` in `ℝ`.
  have hG : IsGδ {x : ℝ | Irrational x} := by
    have hset : {x : ℝ | Irrational x} = (Set.range ((↑) : ℚ → ℝ))ᶜ := by
      ext x
      simp [Irrational]
    rw [hset]
    exact (Set.countable_range _).isGδ_compl
  exact isCechComplete_of_isGdelta hR hG

/-- Engelking 3.9.D.compact-and-locally-compact-examples. The space of all irrational numbers, with the
subspace topology from the real line, is not locally compact. -/
theorem not_isLocallyCompactSpace_irrationals :
    ¬ IsLocallyCompactSpace {x : ℝ // Irrational x} := by
  intro h
  obtain ⟨U, ⟨hUo, hxU⟩, hUc⟩ := h ⟨√2, irrational_sqrt_two⟩
  -- The image of the compact set `closure U` in `ℝ` is compact, hence closed.
  have hcpt : IsCompact (Subtype.val '' closure U) :=
    (isCompact_iff_compactSpace.2 hUc.2).image continuous_subtypeVal
  have hclosed : IsClosed (Subtype.val '' closure U) := hcpt.isClosed
  -- `U` is the preimage of an open set `V` of `ℝ`.
  obtain ⟨V, hV, hUV⟩ := isOpen_induced_iff.mp hUo
  have hsub : V ∩ {x : ℝ | Irrational x} ⊆ Subtype.val '' closure U := by
    rintro y ⟨hyV, hy⟩
    have hmem : (⟨y, hy⟩ : {x : ℝ // Irrational x}) ∈ U := by
      rw [← hUV]
      exact hyV
    exact ⟨⟨y, hy⟩, subset_closure hmem, rfl⟩
  -- The irrationals are dense, so the open set `V` lies in the closure of its irrational points.
  have hVC : V ⊆ Subtype.val '' closure U :=
    (dense_irrational.open_subset_closure_inter hV).trans (closure_minimal hsub hclosed)
  -- The open set `V` contains a rational number.
  have hxV : √2 ∈ V := by
    have hx' := hxU
    rw [← hUV] at hx'
    exact hx'
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV _ hxV
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show √2 < √2 + ε by linarith)
  have hqV : (q : ℝ) ∈ V := by
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith
  -- That point of `V` lies in the image of `closure U`, so it is irrational: contradiction.
  obtain ⟨⟨y, hy⟩, -, hyq⟩ := hVC hqV
  exact Rat.not_irrational q (by rw [← hyq]; exact hy)

end Engelking

end I3_9_D_compact_and_locally_compact_examples

section I3_9_D_countability_essential_remark

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.D.countability-essential-remark (cited from Exercise 3.9.D(a), not proved here). Countability
cannot be dropped from Theorem 3.9.8: there is an uncountable family of Čech-complete spaces whose Cartesian
product is not Čech-complete. -/
def Cited.countability_essential_in_pi_theorem : Prop :=
  ∃ (ι : Type u) (_ : ¬ Countable ι) (X : ι → Type u) (_ : ∀ i, TopologicalSpace (X i)),
    (∀ i, IsCechComplete (X i)) ∧ ¬ IsCechComplete (∀ i, X i)

/-- Engelking 3.9.D.countability-essential-remark (cited from Exercise 3.9.D(a), not proved here). The conclusion
of Corollary 3.9.9 (limits of inverse sequences of Čech-complete spaces are Čech-complete) does not extend to
arbitrary inverse systems: there is an inverse system of Čech-complete spaces, over some directed set, whose limit
is not Čech-complete. The systems are those of §2.5, as formalized by `Engelking.InverseSystem`. -/
def Cited.corollary_fails_for_arbitrary_inverse_systems : Prop :=
  ∃ (Idx : Type u) (_ : Preorder Idx) (X : Idx → Type u) (_ : ∀ σ, TopologicalSpace (X σ))
    (S : InverseSystem Idx X),
    (∀ σ, IsCechComplete (X σ)) ∧ ¬ IsCechComplete S.Limit

end Engelking

end I3_9_D_countability_essential_remark

section I3_9_D_nested_intersection_compact_property

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.9.D.nested-intersection-compact-property (claim (1)). Inside the Čech–Stone compactification `βX`
of a Tychonoff space `X`, let `U n` and `G n` be sets with `closure (U (n+1)) ⊆ U n ∩ G (n+1)`, as in the proof of
Theorem 3.9.5, and put `Z = ⋂ₙ closure (U (n+1))`. Then every open set `V` of `βX` containing `Z` contains some
`U (n+1)`. The proof uses only the compactness of `βX` and the nested-closure condition; no openness or
neighbourhood assumptions on the `U n` or `G n` are needed. -/
theorem betaCompactification_nested_closures_eventually_subset {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (U G : ℕ → Set (betaCompactification X hX).Y)
    (hcl : ∀ n : ℕ, closure (U (n + 1)) ⊆ U n ∩ G (n + 1))
    (V : Set (betaCompactification X hX).Y) (hV : IsOpen V)
    (hZ : (⋂ n : ℕ, closure (U (n + 1))) ⊆ V) :
    ∃ n : ℕ, U (n + 1) ⊆ V := by
  -- The closures `closure (U (n+1))` are closed and decreasing, and their intersection lies in the
  -- open set `V`; compactness of `βX` gives finitely many of them already inside `V`.
  set F : ℕ → Set (betaCompactification X hX).Y := fun n => closure (U (n + 1)) with hFdef
  have hanti : Antitone F := by
    refine antitone_nat_of_succ_le (fun n => ?_)
    exact (hcl (n + 1)).trans (inter_subset_left.trans subset_closure)
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace hV
    (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩) F (fun n => isClosed_closure) hZ
  refine ⟨T.sup id, ?_⟩
  -- The closure at the largest index is contained in every member of the finite family, hence in `V`.
  have hsub : F (T.sup id) ⊆ V :=
    (Set.subset_iInter₂ fun (n : ℕ) (hn : n ∈ T) => hanti (Finset.le_sup (f := id) hn)).trans hT
  exact subset_closure.trans hsub

end Engelking

end I3_9_D_nested_intersection_compact_property

section I3_9_D_non_invariance_closed_open

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.D.non-invariance-closed-open. Čech-completeness is not an invariant of closed
mappings onto Tychonoff spaces: some Čech-complete space is mapped by a closed mapping onto a
Tychonoff space that is not Čech-complete. The book cites this from Exercise 3.9.D(b) and
Problems 3.12.19(d) and 5.5.8(b), which come later, so the claim is a `Cited` hypothesis. -/
def Cited.exists_cechComplete_closedMapping_surjection_onto_non_cechComplete : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsCechComplete X ∧ IsTychonoff Y ∧ ¬ IsCechComplete Y ∧
      Function.Surjective f ∧ IsClosedMapping f

/-- Engelking 3.9.D.non-invariance-closed-open. Čech-completeness is not an invariant of open
mappings onto Tychonoff spaces: some Čech-complete space is mapped by an open mapping onto a
Tychonoff space that is not Čech-complete. The book cites this from Exercise 3.9.D(b) and
Problems 3.12.19(d) and 5.5.8(b), which come later, so the claim is a `Cited` hypothesis. -/
def Cited.exists_cechComplete_openMapping_surjection_onto_non_cechComplete : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsCechComplete X ∧ IsTychonoff Y ∧ ¬ IsCechComplete Y ∧
      Function.Surjective f ∧ IsOpenMapping f

end Engelking

end I3_9_D_non_invariance_closed_open

section I3_10_1

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.1. A space is compact exactly when it is countably compact and has the
Lindelöf property. -/
theorem isCompactSpace_iff_countablyCompact_and_lindelof {X : Type u} [TopologicalSpace X] :
    IsCompactSpace X ↔ IsCountablyCompactSpace X ∧ IsLindelofSpace X := by
  constructor
  · -- A compact space is countably compact (glossary 3.10.D) and is Lindelöf, being
    -- Hausdorff and quasi-compact hence regular, and every cover has a finite subcover.
    intro h
    obtain ⟨h2, hc⟩ := isCompactSpace_iff.1 h
    have : T2Space X := h2
    have : CompactSpace X := hc
    exact ⟨h.isCountablyCompactSpace, isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩⟩
  · -- Lindelöf gives countable subcovers; countable compactness turns those into finite ones.
    rintro ⟨hcc, hl⟩
    obtain ⟨h2, hcc'⟩ := isCountablyCompactSpace_iff.1 hcc
    obtain ⟨_, hl'⟩ := isLindelofSpace_iff_mathlib.1 hl
    have : CountablyCompactSpace X := hcc'
    have : LindelofSpace X := hl'
    exact isCompactSpace_iff.2 ⟨h2, LindelofSpace.compactSpace⟩

end Engelking

end I3_10_1

section I3_10_5

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.10.5. If a countably compact space `X` is mapped continuously onto a Hausdorff space `Y`,
then `Y` is countably compact. -/
theorem isCountablyCompactSpace_of_continuous_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : T2Space Y)
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    IsCountablyCompactSpace Y := by
  refine ⟨hY, ?_⟩
  intro 𝒰 hcount hopen hcov
  -- Pull the cover back along `f`: the preimages of the members of `𝒰` form a countable open cover of `X`.
  let φ : Set Y → Set X := fun U => f ⁻¹' U
  have hinj : Function.Injective φ := Function.Surjective.preimage_injective hsurj
  have hcountX : (φ '' 𝒰).Countable := hcount.image φ
  have hopenX : ∀ W ∈ φ '' 𝒰, IsOpen W := by
    rintro _ ⟨U, hU, rfl⟩
    exact (hopen U hU).preimage hf
  have hcovX : ⋃₀ (φ '' 𝒰) = univ := by
    apply eq_univ_of_forall
    intro x
    have hfx : f x ∈ ⋃₀ 𝒰 := by rw [hcov]; trivial
    obtain ⟨U, hU, hfxU⟩ := hfx
    exact mem_sUnion.mpr ⟨φ U, ⟨U, hU, rfl⟩, hfxU⟩
  -- Countable compactness of `X` gives a finite subfamily covering `X`.
  obtain ⟨𝒱, h𝒱sub, h𝒱fin, h𝒱cov⟩ := hX.2 (φ '' 𝒰) hcountX hopenX hcovX
  -- Pull that finite subfamily back to a finite subfamily of `𝒰`; the injectivity of `φ` makes this finite.
  refine ⟨{U | U ∈ 𝒰 ∧ φ U ∈ 𝒱}, ?_, ?_, ?_⟩
  · exact fun U hU => hU.1
  · exact (h𝒱fin.preimage hinj.injOn).subset (fun U hU => hU.2)
  · -- Surjectivity transfers the cover of `X` down to a cover of `Y`.
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    have hx : x ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; trivial
    obtain ⟨W, hW, hxW⟩ := hx
    obtain ⟨U, hU, rfl⟩ := h𝒱sub hW
    exact mem_sUnion.mpr ⟨U, ⟨hU, hW⟩, hxW⟩

end Engelking

end I3_10_5

section I3_10_9

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.9. Let `f : X → Y` be a closed mapping from a Hausdorff space `X` whose fibres
are all countably compact. Then the preimage of every countable compact subspace of `Y` is
countably compact. -/
theorem isCountablyCompactSpace_preimage_of_isClosedMapping
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {f : X → Y} (hf : IsClosedMapping f)
    (hfib : ∀ y : Y, IsCountablyCompactSpace ↥(f ⁻¹' {y}))
    {Z : Set Y} (hZc : Z.Countable) (hZ : IsCompactSpace ↥Z) :
    IsCountablyCompactSpace ↥(f ⁻¹' Z) := by
  classical
  -- Countability of `Z` is not needed: compactness of `Z` alone suffices below.
  have _ := hZc
  -- Mathlib form of the fibre hypothesis.
  have hfibC : ∀ y : Y, IsCountablyCompact (f ⁻¹' {y}) := fun y =>
    isCountablyCompact_iff_countablyCompactSpace.2 (isCountablyCompactSpace_iff.1 (hfib y)).2
  -- Mathlib form of the compactness of `Z`.
  have hZc : IsCompact Z := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hZ).2
  rw [isCountablyCompactSpace_iff]
  refine ⟨inferInstance, isCountablyCompact_iff_countablyCompactSpace.1 ?_⟩
  -- It suffices to handle an arbitrary countable open cover `U` of `f⁻¹(Z)`.
  refine isCountablyCompact_iff_countable_open_cover.2 fun U hUo hcov => ?_
  -- `UT T` is the union of the sets `U i` over a finite set `T` of indices.
  let UT : Finset ℕ → Set X := fun T => ⋃ i ∈ T, U i
  have hUTo : ∀ T, IsOpen (UT T) := fun T => isOpen_biUnion fun i _ => hUo i
  -- Each fibre over a point of `Z` lies in some `UT T`, by countable compactness of the fibre.
  have hfiber : ∀ z ∈ Z, ∃ T : Finset ℕ, f ⁻¹' {z} ⊆ UT T := by
    intro z hz
    have hsub : f ⁻¹' {z} ⊆ ⋃ i, U i := fun x hx =>
      hcov (show f x ∈ Z from (show f x = z from hx) ▸ hz)
    exact (hfibC z).elim_finite_subcover hUo hsub
  choose! Tf hTf using hfiber
  -- The sets `Y \ f(X \ UT T)` are open and cover `Z`.
  let V : Finset ℕ → Set Y := fun T => (f '' (UT T)ᶜ)ᶜ
  have hVo : ∀ T, IsOpen (V T) := by
    intro T
    exact isOpen_compl_iff.mpr (hf.2 _ (hUTo T).isClosed_compl)
  have hZcov : Z ⊆ ⋃ T, V T := by
    intro z hz
    refine mem_iUnion.mpr ⟨Tf z, ?_⟩
    rintro ⟨x, hxT, hfx⟩
    exact hxT (hTf z hz (show x ∈ f ⁻¹' {z} from hfx))
  -- Compactness of `Z` gives finitely many `T`, and their union `S` works for `f⁻¹(Z)`.
  obtain ⟨𝒯, h𝒯⟩ := hZc.elim_finite_subcover V hVo hZcov
  refine ⟨𝒯.sup id, ?_⟩
  have hTS : ∀ T ∈ 𝒯, T ⊆ 𝒯.sup id := fun T hT => Finset.le_sup (f := id) hT
  intro x hx
  have hfxZ : f x ∈ Z := hx
  obtain ⟨T, hT𝒯, hfxV⟩ := mem_iUnion₂.mp (h𝒯 hfxZ)
  have hxT : x ∈ UT T := by
    by_contra hxT
    exact hfxV (mem_image_of_mem f hxT)
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxT
  exact mem_iUnion₂.mpr ⟨i, hTS T hT𝒯 hi, hxi⟩

end Engelking

end I3_10_9

section I3_10_2

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.2. For a Hausdorff space `X`, the following are equivalent: (i) `X` is countably
compact; (ii) every countable family of closed subsets of `X` with the finite intersection property has
non-empty intersection; (iii) every decreasing sequence of non-empty closed subsets of `X` has non-empty
intersection. Stated as a list of three propositions in `List.TFAE` form. -/
theorem tfae_countablyCompact_closed_fip_decreasing {X : Type u} [TopologicalSpace X] [T2Space X] :
    List.TFAE
      [ IsCountablyCompactSpace X,
        ∀ 𝓕 : Set (Set X), 𝓕.Countable → (∀ F ∈ 𝓕, IsClosed F) →
          FiniteIntersectionPropertySet 𝓕 → (⋂₀ 𝓕).Nonempty,
        ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → (∀ n, (F n).Nonempty) →
          (∀ n, F (n + 1) ⊆ F n) → (⋂ n, F n).Nonempty ] := by
  tfae_have 1 → 2 := by
    intro h1 𝓕 hcount hcl hfip
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
    obtain ⟨⟨s0⟩, hfip'⟩ := hfip
    obtain ⟨_, hc⟩ := isCountablyCompactSpace_iff.1 h1
    have : Countable 𝓕 := hcount.to_subtype
    by_contra hne
    rw [Set.not_nonempty_iff_eq_empty] at hne
    have hcov : (univ : Set X) ⊆ ⋃ s : 𝓕, (s : Set X)ᶜ := by
      intro x _
      have hx : x ∉ ⋂₀ 𝓕 := by rw [hne]; simp
      rw [Set.mem_sInter] at hx
      push Not at hx
      obtain ⟨F, hF, hxF⟩ := hx
      exact Set.mem_iUnion.2 ⟨⟨F, hF⟩, hxF⟩
    obtain ⟨t, ht⟩ :=
      (isCountablyCompact_univ_iff.2 hc).elim_finite_subcover
        (fun s : 𝓕 => (hcl _ s.2).isOpen_compl) hcov
    obtain ⟨x, hx⟩ := hfip' (insert s0 t) (Finset.insert_nonempty _ _)
    obtain ⟨i, hit, hxi⟩ := Set.mem_iUnion₂.1 (ht (Set.mem_univ x))
    exact hxi (Set.mem_iInter₂.1 hx i (Finset.mem_insert_of_mem hit))
  tfae_have 2 → 3 := by
    intro h2 F hcl hne hdec
    have hclR : ∀ G ∈ Set.range F, IsClosed G := by
      rintro _ ⟨n, rfl⟩
      exact hcl n
    have hanti : Antitone F := antitone_nat_of_succ_le hdec
    have hg0 : ∀ s : Set.range F, ∃ n, F n = (s : Set X) := fun s => Set.mem_range.1 s.2
    choose g hg using hg0
    have hfip : FiniteIntersectionPropertySet (Set.range F) := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
      refine ⟨⟨⟨F 0, Set.mem_range_self 0⟩⟩, fun T _ => ?_⟩
      obtain ⟨x, hx⟩ := hne (T.sup g)
      refine ⟨x, Set.mem_iInter₂.2 fun s hs => ?_⟩
      have h1 := hanti (Finset.le_sup (f := g) hs) hx
      rw [hg s] at h1
      exact h1
    obtain ⟨x, hx⟩ := h2 (Set.range F) (Set.countable_range F) hclR hfip
    exact ⟨x, Set.mem_iInter.2 fun n => Set.mem_sInter.1 hx _ ⟨n, rfl⟩⟩
  tfae_have 3 → 1 := by
    intro h3
    unfold IsCountablyCompactSpace
    refine ⟨inferInstance, ?_⟩
    intro 𝒰 hcount hopen hcov
    rcases 𝒰.eq_empty_or_nonempty with hem | hne
    · refine ⟨∅, Set.empty_subset _, Set.finite_empty, ?_⟩
      rw [Set.sUnion_empty]
      rw [hem, Set.sUnion_empty] at hcov
      exact hcov
    obtain ⟨f, hf⟩ := hcount.exists_eq_range hne
    have hfo : ∀ k, IsOpen (f k) := fun k =>
      hopen (f k) (by rw [hf]; exact Set.mem_range_self k)
    by_contra hno
    have hclosed : ∀ n, IsClosed ((⋃ k ∈ Set.Iic n, f k)ᶜ) := fun n =>
      (isOpen_biUnion fun k _ => hfo k).isClosed_compl
    have hne' : ∀ n, ((⋃ k ∈ Set.Iic n, f k)ᶜ).Nonempty := by
      intro n
      rw [Set.nonempty_compl]
      intro huniv
      apply hno
      refine ⟨f '' Set.Iic n, ?_, (Set.finite_Iic n).image f, ?_⟩
      · rintro _ ⟨k, -, rfl⟩
        rw [hf]
        exact Set.mem_range_self k
      · rw [Set.sUnion_image]
        exact huniv
    have hdec : ∀ n, (⋃ k ∈ Set.Iic (n + 1), f k)ᶜ ⊆ (⋃ k ∈ Set.Iic n, f k)ᶜ := fun n =>
      compl_subset_compl.2
        (Set.biUnion_subset_biUnion_left (Set.Iic_subset_Iic.2 (Nat.le_succ n)))
    obtain ⟨x, hx⟩ := h3 (fun n => (⋃ k ∈ Set.Iic n, f k)ᶜ) hclosed hne' hdec
    have hxU : x ∈ ⋃₀ 𝒰 := by
      rw [hcov]
      exact Set.mem_univ x
    obtain ⟨U, hU, hxU⟩ := hxU
    rw [hf] at hU
    obtain ⟨k, rfl⟩ := hU
    have hk := Set.mem_iInter.1 hx k
    exact hk (Set.mem_biUnion (Set.mem_Iic.2 le_rfl) hxU)
  tfae_finish

end Engelking

end I3_10_2

section I3_10_3

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.3. For a Hausdorff space `X`, the following are equivalent: (i) `X` is countably compact;
(ii) every locally finite indexed family of non-empty subsets of `X` is finite (counted by index, as in D1);
(iii) every locally finite indexed family of one-point subsets of `X` is finite; (iv) every infinite subset of `X`
has an accumulation point; (v) every countably infinite subset of `X` has an accumulation point. Stated as a list of
five propositions in `List.TFAE` form. -/
theorem tfae_isCountablyCompactSpace {X : Type u} [TopologicalSpace X] [T2Space X] :
    List.TFAE
      [ IsCountablyCompactSpace X,
        ∀ (S : Type u) (A : S → Set X), LocallyFiniteFamily A → (∀ s, (A s).Nonempty) → Finite S,
        ∀ (S : Type u) (A : S → Set X), LocallyFiniteFamily A → (∀ s, ∃ x : X, A s = {x}) → Finite S,
        ∀ A : Set X, A.Infinite → ∃ x : X, IsAccPt x A,
        ∀ A : Set X, A.Countable → A.Infinite → ∃ x : X, IsAccPt x A ] := by
  -- Engelking 3.10.2 gives the sequential characterisation of countable compactness.
  have hiff : IsCountablyCompactSpace X ↔ ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) →
      (∀ n, (F n).Nonempty) → (∀ n, F (n + 1) ⊆ F n) → (⋂ n, F n).Nonempty :=
    (tfae_countablyCompact_closed_fip_decreasing (X := X)).out 1 3
  tfae_have 1 → 2 := by
    intro h1 S A hA hne
    by_contra hS
    have hinfS : Infinite S := not_finite_iff_infinite.1 hS
    have hgl : LocallyFinite (fun n : ℕ => closure (A (Infinite.natEmbedding S n))) :=
      ((locallyFiniteFamily_iff.1 hA).comp_injective (Infinite.natEmbedding S).injective).closure
    have hcl : ∀ n, IsClosed (⋃ j : Set.Ici n, closure (A (Infinite.natEmbedding S j.1))) := by
      intro n
      exact (hgl.comp_injective Subtype.val_injective).isClosed_iUnion (fun _ => isClosed_closure)
    have hne' : ∀ n, (⋃ j : Set.Ici n, closure (A (Infinite.natEmbedding S j.1))).Nonempty := by
      intro n
      obtain ⟨y, hy⟩ := hne (Infinite.natEmbedding S n)
      exact ⟨y, Set.mem_iUnion.2 ⟨⟨n, Set.mem_Ici.2 le_rfl⟩, subset_closure hy⟩⟩
    have hdec : ∀ n, (⋃ j : Set.Ici (n + 1), closure (A (Infinite.natEmbedding S j.1))) ⊆
        ⋃ j : Set.Ici n, closure (A (Infinite.natEmbedding S j.1)) := by
      intro n x hx
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨⟨j.1, le_trans (Nat.le_succ n) (Set.mem_Ici.1 j.2)⟩, hj⟩
    obtain ⟨x, hx⟩ := hiff.1 h1
      (fun n => ⋃ j : Set.Ici n, closure (A (Infinite.natEmbedding S j.1))) hcl hne' hdec
    obtain ⟨t, ht, hfin⟩ := hgl x
    obtain ⟨M, hM⟩ := hfin.bddAbove
    have hxt : x ∈ t := mem_of_mem_nhds ht
    have hx' := Set.mem_iInter.1 hx (M + 1)
    obtain ⟨⟨j, hj⟩, hxj⟩ := Set.mem_iUnion.1 hx'
    have hjM : j ≤ M :=
      hM (show j ∈ {i | (closure (A (Infinite.natEmbedding S i)) ∩ t).Nonempty} from ⟨x, hxj, hxt⟩)
    have hj' := Set.mem_Ici.1 hj
    omega
  tfae_have 2 → 3 := by
    intro h2 S A hA hsing
    exact h2 S A hA (fun s => by
      obtain ⟨x, hx⟩ := hsing s
      exact ⟨x, by rw [hx]; exact Set.mem_singleton x⟩)
  tfae_have 3 → 4 := by
    intro h3 A hinf
    by_contra hno
    simp only [not_exists] at hno
    have hloc : LocallyFiniteFamily (fun s : ↥A => ({(s : X)} : Set X)) := by
      intro x
      refine ⟨(closure (A \ {x}))ᶜ, ⟨isClosed_closure.isOpen_compl, hno x⟩, ?_⟩
      have key : ∀ s : ↥A, (s : X) ∈ (closure (A \ {x}))ᶜ → (s : X) = x := by
        intro s hs
        by_contra hne
        exact hs (subset_closure ⟨s.2, hne⟩)
      apply Set.Subsingleton.finite
      rintro a ⟨y, hyV, hy⟩ b ⟨z, hzV, hz⟩
      have ha : (a : X) = x := key a (by
        have := Set.mem_singleton_iff.1 hy
        rw [← this]
        exact hyV)
      have hb : (b : X) = x := key b (by
        have := Set.mem_singleton_iff.1 hz
        rw [← this]
        exact hzV)
      exact Subtype.ext (ha.trans hb.symm)
    have hfin : Finite ↥A := h3 (↥A) (fun s : ↥A => ({(s : X)} : Set X)) hloc
      (fun s => ⟨(s : X), rfl⟩)
    exact hinf (Set.finite_coe_iff.1 hfin)
  tfae_have 4 → 5 := by
    intro h4 A _ hinf
    exact h4 A hinf
  tfae_have 5 → 1 := by
    intro h5
    by_contra hnc
    have h3' : ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ (∀ n, (F n).Nonempty) ∧
        (∀ n, F (n + 1) ⊆ F n) ∧ ¬ (⋂ n, F n).Nonempty := by
      by_contra hcon
      exact hnc (hiff.2 fun F hF hN hD => Classical.byContradiction fun hE => hcon ⟨F, hF, hN, hD, hE⟩)
    obtain ⟨F, hcl, hne, hdec, hnot⟩ := h3'
    have hanti : Antitone F := antitone_nat_of_succ_le hdec
    choose x hx using hne
    have hinfA : (Set.range x).Infinite := by
      intro hfin
      have : Finite (Set.range x) := hfin.to_subtype
      let f : ℕ → Set.range x := fun n => ⟨x n, n, rfl⟩
      obtain ⟨y, hy⟩ := Finite.exists_infinite_fiber f
      have hyinf : (f ⁻¹' {y}).Infinite := Set.infinite_coe_iff.1 hy
      apply hnot
      refine ⟨(y : X), Set.mem_iInter.2 fun n => ?_⟩
      obtain ⟨m, hm, hnm⟩ := hyinf.exists_gt n
      have hxm : x m = (y : X) := congrArg Subtype.val hm
      have hmem := hanti hnm.le (hx m)
      rw [hxm] at hmem
      exact hmem
    have hacc : ∀ p : X, ¬ IsAccPt p (Set.range x) := by
      intro p hAcc0
      have hp : p ∉ ⋂ n, F n := fun h => hnot ⟨p, h⟩
      obtain ⟨i, hi⟩ : ∃ i, p ∉ F i := by
        by_contra hc
        simp only [not_exists, not_not] at hc
        exact hp (Set.mem_iInter.2 hc)
      have : T1Space X := T2Space.t1Space
      have hRfin : ((x '' Set.Iio i) \ {p}).Finite :=
        ((Set.finite_Iio i).image x).subset Set.sdiff_subset
      have hUopen : IsOpen ((F i)ᶜ ∩ ((x '' Set.Iio i) \ {p})ᶜ) :=
        (hcl i).isOpen_compl.inter hRfin.isClosed.isOpen_compl
      have hpU : p ∈ ((F i)ᶜ ∩ ((x '' Set.Iio i) \ {p})ᶜ) :=
        ⟨hi, fun h => h.2 (Set.mem_singleton p)⟩
      have hsub : Set.range x ∩ ((F i)ᶜ ∩ ((x '' Set.Iio i) \ {p})ᶜ) ⊆ {p} := by
        rintro _ ⟨⟨j, rfl⟩, hyU⟩
        by_cases hj : i ≤ j
        · exact absurd (hanti hj (hx j)) hyU.1
        · have hjlt : j < i := not_le.1 hj
          by_contra hne2
          exact hyU.2 ⟨⟨j, Set.mem_Iio.2 hjlt, rfl⟩, hne2⟩
      have hdisj : closure (Set.range x \ {p}) ⊆ ((F i)ᶜ ∩ ((x '' Set.Iio i) \ {p})ᶜ)ᶜ := by
        apply closure_minimal
        · intro y hy hyU
          exact hy.2 (hsub ⟨hy.1, hyU⟩)
        · exact hUopen.isClosed_compl
      exact hdisj hAcc0 hpU
    obtain ⟨p, hp⟩ := h5 (Set.range x) (Set.countable_range x) hinfA
    exact hacc p hp
  tfae_finish

end Engelking

end I3_10_3

section I3_10_7

open Set Topology Filter

namespace Engelking

universe u

/-- Engelking 3.10.7. If `X` is countably compact and `Y` is a sequential space, then the projection
of `X × Y` onto `Y` is a closed mapping. -/
theorem isClosedMapping_snd_of_isCountablyCompactSpace_of_isSequentialSpace
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : IsSequentialSpace Y) :
    IsClosedMapping (Prod.snd : X × Y → Y) := by
  refine ⟨continuous_snd, fun F hF => ?_⟩
  -- Engelking's sequential property: a set is closed once it contains the limits of all its sequences.
  refine (hY (Prod.snd '' F)).2 fun s hs y hy => ?_
  have : CountablyCompactSpace X := (isCountablyCompactSpace_iff.1 hX).2
  -- Choose, for each `n`, a point of `F` lying over `s n`.
  choose f hfF hfs using hs
  -- The first coordinates have a cluster point, by countable compactness.
  obtain ⟨a, -, ha⟩ := isCountablyCompact_iff_seq_clusterPt.1
    (CountablyCompactSpace.isCountablyCompact_univ (E := X)) (fun n => (f n).1)
    (Eventually.of_forall fun n => mem_univ _)
  -- The point `(a, y)` lies in the closure of `F`, hence in `F`.
  have hmem : (a, y) ∈ closure F := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨W, hW, V, hV, hWV⟩ := mem_nhds_prod_iff.1 hU
    have hev : ∀ᶠ n in atTop, s n ∈ V := (mem_seqLim_iff.1 hy) hV
    have hfreq : ∃ᶠ n in atTop, (f n).1 ∈ W := ha.frequently hW
    obtain ⟨n, hnW, hnV⟩ := (hfreq.and_eventually hev).exists
    refine ⟨f n, hWV ⟨hnW, ?_⟩, hfF n⟩
    rw [hfs n]
    exact hnV
  rw [hF.closure_eq] at hmem
  exact ⟨(a, y), hmem, rfl⟩

/-- Engelking 3.10.7. A first-countable space is sequential. -/
theorem isSequentialSpace_of_firstCountable
    {Y : Type u} [TopologicalSpace Y] (hY : FirstCountable Y) :
    IsSequentialSpace Y := by
  have : FirstCountableTopology Y := firstCountable_iff.1 hY
  exact isSequentialSpace_iff.2 inferInstance

/-- Engelking 3.10.7. If `X` is countably compact and `Y` is first-countable, then the projection
of `X × Y` onto `Y` is a closed mapping. -/
theorem isClosedMapping_snd_of_isCountablyCompactSpace_of_firstCountable
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : FirstCountable Y) :
    IsClosedMapping (Prod.snd : X × Y → Y) :=
  isClosedMapping_snd_of_isCountablyCompactSpace_of_isSequentialSpace hX
    (isSequentialSpace_of_firstCountable hY)

end Engelking

end I3_10_7

section I3_10_16

open Set Topology Filter

namespace Engelking

/-- The top point `ω₁` of `W`. -/
private noncomputable def topW : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private theorem le_topW (z : OrdinalW) : z ≤ topW :=
  show z.1 ≤ Ordinal.omega 1 from Set.mem_Iic.1 z.2

private theorem topW_not_mem : topW ∉ ordinalW0 := fun h => h rfl

/-- Every point of `W₀` is strictly below `ω₁`. -/
private theorem lt_topW_of_mem {z : OrdinalW} (hz : z ∈ ordinalW0) : z.1 < Ordinal.omega 1 :=
  lt_of_le_of_ne (Set.mem_Iic.1 z.2) hz

/-- A base set containing a point of `W` lies in any open neighbourhood, by the base property. -/
private theorem exists_base_subset {a : OrdinalW} {V : Set OrdinalW} (hV : V ∈ 𝓝 a) :
    ∃ B ∈ ordinalWBase, a ∈ B ∧ B ⊆ V :=
  (isBase_iff_isTopologicalBasis.1 ordinalWBase_isBase).mem_nhds_iff.1 hV

/-- `ω₁` lies in the closure of `W₀`: every neighbourhood of `ω₁` contains a segment `(y, ω₁]`,
which contains the point `y + 1` of `W₀`. -/
private theorem topW_mem_closure : topW ∈ closure ordinalW0 := by
  rw [mem_closure_iff_nhds]
  intro V hV
  obtain ⟨B, hB, haB, hBV⟩ := exists_base_subset hV
  rcases hB with ⟨y, x, hyx, rfl⟩ | hB0
  · have hyt : y.1 < Ordinal.omega 1 := haB.1
    have hlt : y.1 + 1 < Ordinal.omega 1 := (Cardinal.isSuccLimit_omega 1).add_one_lt hyt
    let z : OrdinalW := ⟨y.1 + 1, Set.mem_Iic.2 hlt.le⟩
    have hyz : y < z := show y.1 < y.1 + 1 from lt_add_one _
    have hzx : z ≤ x := le_trans (le_topW z) haB.2
    have hz0 : z ∈ ordinalW0 := show y.1 + 1 ≠ Ordinal.omega 1 from hlt.ne
    exact ⟨z, hBV ⟨hyz, hzx⟩, hz0⟩
  · have h1 : B = {ordinalWZero} := Set.mem_singleton_iff.1 hB0
    subst h1
    have h1' : topW = ordinalWZero := Set.mem_singleton_iff.1 haB
    have h2 : Ordinal.omega 1 = 0 := congrArg Subtype.val h1'
    exact absurd h2 (Ordinal.omega_pos 1).ne'

private theorem not_isClosed_ordinalW0 : ¬ IsClosed ordinalW0 := by
  intro h
  have hm := topW_mem_closure
  rw [h.closure_eq] at hm
  exact topW_not_mem hm

/-- Engelking 3.10.16. The subspace `W₀` of the ordinal space `W` (the countable ordinals) is not
compact. -/
theorem not_isCompactSpace_ordinalW0 : ¬ IsCompactSpace ↥ordinalW0 := by
  intro h
  obtain ⟨_, hc⟩ := isCompactSpace_iff.1 h
  have hcs : IsCompact ordinalW0 := isCompact_iff_compactSpace.2 hc
  have : T2Space OrdinalW := ordinalW_t2Space
  exact not_isClosed_ordinalW0 hcs.isClosed

/-- A sequence in `W₀` has a cluster point in `W₀`. The least ordinal `α` such that infinitely many
terms are `≤ α` exists below `ω₁`, because the sequence is bounded by a countable supremum. -/
private theorem seq_cluster_ordinalW0 (s : ℕ → OrdinalW) (hs : ∀ n, s n ∈ ordinalW0) :
    ∃ a ∈ ordinalW0, ∀ V ∈ 𝓝 a, ∃ᶠ n in atTop, s n ∈ V := by
  classical
  have hlt : ∀ n, (s n).1 < Ordinal.omega 1 := fun n => lt_topW_of_mem (hs n)
  obtain ⟨b, hb_def⟩ : ∃ b, b = ⨆ n, (s n).1 := ⟨_, rfl⟩
  have hb : b < Ordinal.omega 1 := hb_def ▸ Ordinal.iSup_lt_omega_one hlt
  have hbS : ∃ᶠ n in atTop, (s n).1 ≤ b :=
    Eventually.frequently (Eventually.of_forall fun n => hb_def ▸ le_ciSup (Ordinal.bddAbove_of_small (s := Set.range fun n => (s n).1)) n)
  obtain ⟨α, hα_def⟩ : ∃ α, α = sInf {α : Ordinal | ∃ᶠ n in atTop, (s n).1 ≤ α} := ⟨_, rfl⟩
  have hαS : ∃ᶠ n in atTop, (s n).1 ≤ α := by
    have hmem := csInf_mem (s := {α : Ordinal | ∃ᶠ n in atTop, (s n).1 ≤ α}) ⟨b, hbS⟩
    rw [← hα_def] at hmem
    exact hmem
  have hαb : α ≤ b := by
    rw [hα_def]
    exact csInf_le' hbS
  have hαW : α < Ordinal.omega 1 := lt_of_le_of_lt hαb hb
  let a : OrdinalW := ⟨α, Set.mem_Iic.2 hαW.le⟩
  have ha0 : a ∈ ordinalW0 := show α ≠ Ordinal.omega 1 from hαW.ne
  refine ⟨a, ha0, fun V hV => ?_⟩
  obtain ⟨B, hB, haB, hBV⟩ := exists_base_subset hV
  rcases hB with ⟨y, x, hyx, rfl⟩ | hB0
  · have hyα : y.1 < α := haB.1
    have hny : ¬ ∃ᶠ n in atTop, (s n).1 ≤ y.1 := by
      intro h
      have : sInf {α : Ordinal | ∃ᶠ n in atTop, (s n).1 ≤ α} ≤ y.1 := csInf_le' h
      rw [← hα_def] at this
      exact absurd this (not_le.2 hyα)
    have hev : ∀ᶠ n in atTop, y.1 < (s n).1 := by
      filter_upwards [Filter.not_frequently.1 hny] with n hn
      exact not_le.1 hn
    have key : ∃ᶠ n in atTop, s n ∈ {z : OrdinalW | y < z ∧ z ≤ x} :=
      (hαS.and_eventually hev).mono fun n hn => ⟨show y.1 < (s n).1 from hn.2,
        show (s n).1 ≤ x.1 from le_trans hn.1 haB.2⟩
    exact key.mono fun n hn => hBV hn
  · have h1 : B = {ordinalWZero} := Set.mem_singleton_iff.1 hB0
    subst h1
    have hα0 : α = 0 := congrArg Subtype.val (Set.mem_singleton_iff.1 haB)
    exact hαS.mono fun n hn => hBV (Set.mem_singleton_iff.2
      (Subtype.ext (le_antisymm (le_trans hn (le_of_eq hα0)) zero_le)))

/-- Engelking 3.10.16. The subspace `W₀` of the ordinal space `W` is countably compact. -/
theorem isCountablyCompactSpace_ordinalW0 : IsCountablyCompactSpace ↥ordinalW0 := by
  have : T2Space OrdinalW := ordinalW_t2Space
  refine isCountablyCompactSpace_iff.2 ⟨inferInstance, ⟨isCountablyCompact_iff_seq_clusterPt.2
    fun x _ => ?_⟩⟩
  obtain ⟨a, ha, hcl⟩ := seq_cluster_ordinalW0 (fun n => (x n).1) (fun n => (x n).2)
  refine ⟨⟨a, ha⟩, mem_univ _, mapClusterPt_iff_frequently.2 fun U hU => ?_⟩
  obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype _ _ _).1 hU
  exact (hcl V hV).mono fun n hn => hVU hn

/-- Engelking 3.10.16. The projection of `W₀ × W` onto the second factor `W` is not a closed
mapping. -/
theorem not_isClosedMapping_snd_ordinalW0 :
    ¬ IsClosedMapping (Prod.snd : ↥ordinalW0 × OrdinalW → OrdinalW) := by
  rintro ⟨_, hcl⟩
  have : T2Space OrdinalW := ordinalW_t2Space
  have hF : IsClosed {p : ↥ordinalW0 × OrdinalW | (p.1 : OrdinalW) = p.2} :=
    isClosed_eq (continuous_subtypeVal.comp continuous_fst) continuous_snd
  have himg : Prod.snd '' {p : ↥ordinalW0 × OrdinalW | (p.1 : OrdinalW) = p.2} = ordinalW0 := by
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩
      rw [← hp]
      exact p.1.2
    · intro hy
      exact ⟨(⟨y, hy⟩, y), rfl, rfl⟩
  have := hcl _ hF
  rw [himg] at this
  exact not_isClosed_ordinalW0 this

end Engelking

end I3_10_16

section I3_10_17

open Set Topology
namespace Engelking

/-- A basic open set of the cube is determined by finitely many coordinates, so a nonempty open set contains a
point whose support is finite: take the given point on those coordinates and zero elsewhere. -/
private theorem example31017Space_dense_aux :
    Dense (Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval))) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨z, hz⟩
  obtain ⟨I, u, hu, hsub⟩ := (isOpen_pi_iff.1 hU) z hz
  have hfin : (↑I : Set ℝ).Finite := I.finite_toSet
  refine ⟨Set.indicator (↑I : Set ℝ) z, ?_, ?_⟩
  · apply hsub
    intro t ht
    rw [Set.indicator_of_mem ht]
    exact (hu t ht).2
  · refine ⟨⟨Set.indicator (↑I : Set ℝ) z, ?_⟩, rfl⟩
    refine ((hfin.subset ?_)).countable
    intro t ht
    by_contra h
    exact ht (Set.indicator_of_notMem h _)

/-- Engelking 3.10.17. The subspace of the cube `ℝ → [0,1]` (with the product topology) consisting of the
points with countably many nonzero coordinates is dense in the cube. -/
theorem example31017Space_dense :
    Dense (Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval))) :=
  example31017Space_dense_aux

/-- Engelking 3.10.17. The subspace of points with countably many nonzero coordinates is a proper subset of the
cube `ℝ → [0,1]`. -/
theorem example31017Space_range_ne_univ :
    Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval)) ≠ univ := by
  intro h
  have hmem : (fun _ : ℝ => (1 : unitInterval)) ∈
      Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval)) := by
    rw [h]
    trivial
  obtain ⟨⟨f, hf⟩, hfe⟩ := hmem
  have hf1 : f = fun _ => (1 : unitInterval) := hfe
  apply Cardinal.not_countable_real
  refine hf.mono ?_
  intro t _
  show f t ≠ 0
  rw [hf1]
  exact one_ne_zero

/-- Engelking 3.10.17. The subspace of points with countably many nonzero coordinates is not compact. -/
theorem example31017Space_not_isCompactSpace :
    ¬ IsCompactSpace Example31017Space := by
  rintro ⟨_, hcpt⟩
  have hK : IsCompact (Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval))) :=
    isCompact_range continuous_subtypeVal
  have hcl := hK.isClosed
  have hcl' := example31017Space_dense.closure_eq
  rw [hcl.closure_eq] at hcl'
  exact example31017Space_range_ne_univ hcl'

/-- Auxiliary step of the countable compactness argument: a countably infinite subset `B` of the space lies in a
compact subset `K` of the space. The set `K` is the product of the coordinate sets `I` (for `t` in the countable
set `R0` containing all supports of points of `B`) and `{0}` (otherwise). It is compact in the cube and contained
in the space, so `B` has an accumulation point in `K`. -/
private theorem example31017Space_accPt_of_countable {B : Set Example31017Space} (hB : B.Countable)
    (hBi : B.Infinite) :
    ∃ a : Example31017Space, AccPt a (Filter.principal B) := by
  set R0 : Set ℝ := ⋃ x ∈ B, {t : ℝ | x.1 t ≠ 0} with hR0def
  have hR0 : R0.Countable := hB.biUnion fun x _ => x.2
  set K : Set (ℝ → unitInterval) :=
    ⋂ t ∈ R0ᶜ, (fun f : ℝ → unitInterval => f t) ⁻¹' {0} with hKdef
  have hKc : IsClosed K :=
    isClosed_biInter fun t _ => (isClosed_singleton).preimage (continuous_apply t)
  have hKcpt : IsCompact K := hKc.isCompact
  have hKmem : ∀ f ∈ K, ∀ t, t ∉ R0 → f t = 0 := by
    intro f hf t ht
    have := mem_iInter₂.1 hf t ht
    simpa using this
  have hKsupp : ∀ f ∈ K, {t : ℝ | f t ≠ 0}.Countable := by
    intro f hf
    refine hR0.mono ?_
    intro t ht
    by_contra h
    exact ht (hKmem f hf t h)
  have hKrange : K ⊆ Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval)) :=
    fun f hf => ⟨⟨f, hKsupp f hf⟩, rfl⟩
  set KX : Set Example31017Space := Subtype.val ⁻¹' K with hKX
  have hKXc : IsCompact KX := by
    rw [Topology.IsEmbedding.isCompact_iff Topology.IsEmbedding.subtypeVal, hKX,
      Set.image_preimage_eq_inter_range, Set.inter_eq_left.2 hKrange]
    exact hKcpt
  have hBK : B ⊆ KX := by
    intro x hx
    have hx1 : x.1 ∈ K := by
      rw [hKdef, mem_iInter₂]
      intro t ht
      show x.1 t = 0
      by_contra h
      exact ht (mem_biUnion hx h)
    exact hx1
  obtain ⟨a, _, ha⟩ := hBi.exists_accPt_of_subset_isCompact hKXc hBK
  exact ⟨a, ha⟩

/-- Engelking 3.10.17. The subspace of points with countably many nonzero coordinates is countably compact. -/
theorem example31017Space_isCountablyCompactSpace :
    IsCountablyCompactSpace Example31017Space := by
  refine isCountablyCompactSpace_iff.2 ⟨inferInstance, ?_⟩
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_infinite_subset_has_accPt]
  intro B _ hBi
  obtain ⟨B', hB'B, hB'c, hB'i⟩ := Set.Infinite.exists_subset_countable_infinite hBi
  obtain ⟨a, ha⟩ := example31017Space_accPt_of_countable hB'c hB'i
  exact ⟨a, trivial, ha.mono (Filter.principal_mono.2 hB'B)⟩

end Engelking

end I3_10_17

section I3_10_18

open Set Topology Filter TopologicalSpace
namespace Engelking

universe u

/-- Engelking 3.10.18 (local helper). The discrete space of natural numbers is a Tychonoff space, so the
Čech–Stone compactification of `ℕ` is defined. -/
theorem isTychonoff_nat_local : IsTychonoff ℕ :=
  isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 3.10.18 (local definition, LOCAL DEF). The Čech–Stone compactification `βℕ` of the natural
numbers, as the concrete compactification `betaCompactification` from §3.6. -/
noncomputable def betaNat_local : Compactification ℕ :=
  betaCompactification ℕ isTychonoff_nat_local

/-! Helpers. The argument avoids the cardinality result 3.6.14: a countable infinite set in `βℕ` has an
accumulation point other than `x`, because an injective sequence cannot converge in an extremally disconnected
compact Hausdorff space (two disjoint open blocks would have disjoint closures, yet both would contain `x`). -/

/-- One step of the block construction: an open block around a term `t n` (with `n ≥ N`), disjoint from `F`, whose
closure avoids `x`. -/
private theorem exists_step_block {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) (F : Set B) (hFx : x ∉ closure F) (N : ℕ) :
    ∃ p : Set B × ℕ, N ≤ p.2 ∧ IsOpen p.1 ∧ t p.2 ∈ p.1 ∧ x ∉ closure p.1 ∧ Disjoint p.1 F := by
  have hG : (closure F)ᶜ ∈ 𝓝 x := isClosed_closure.isOpen_compl.mem_nhds hFx
  have hev : ∀ᶠ m in atTop, t m ∈ (closure F)ᶜ := hlim hG
  have hne : ∀ᶠ m in atTop, t m ≠ x := by
    have hfin : {m | t m = x}.Finite :=
      Set.Subsingleton.finite fun a ha b hb => ht (ha.trans hb.symm)
    have hcof : ∀ᶠ m in cofinite, t m ≠ x := Filter.eventually_cofinite.2 (by simpa using hfin)
    rwa [Nat.cofinite_eq_atTop] at hcof
  obtain ⟨n, ⟨⟨hnG, hnx⟩, hn⟩⟩ := ((hev.and hne).and (eventually_ge_atTop N)).exists
  have hnC : t n ∈ (closure F ∪ {x})ᶜ := by
    simp only [mem_compl_iff, mem_union, mem_singleton_iff, not_or]
    exact ⟨hnG, hnx⟩
  obtain ⟨K, hK, hKc, hKsub⟩ :=
    exists_mem_nhds_isClosed_subset
      ((isClosed_closure.union isClosed_singleton).isOpen_compl.mem_nhds hnC)
  have hcl : closure (interior K) ⊆ (closure F ∪ {x})ᶜ :=
    (closure_minimal interior_subset hKc).trans hKsub
  refine ⟨(interior K, n), hn, isOpen_interior, mem_interior_iff_mem_nhds.2 hK, ?_, ?_⟩
  · exact fun h => hcl h (mem_union_right _ (mem_singleton x))
  · exact Set.disjoint_left.2 fun a ha haF => hcl (subset_closure ha) (mem_union_left _ (subset_closure haF))

open Classical in
/-- The chosen block after the union `F`, starting the index search at `N`. -/
private noncomputable def stepNxt {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) (F : Set B) (N : ℕ) : Set B × ℕ :=
  if h : x ∉ closure F then Classical.choose (exists_step_block t x ht hlim F h N) else (∅, N)

private theorem stepNxt_spec {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) (F : Set B) (N : ℕ) (hF : x ∉ closure F) :
    N ≤ (stepNxt t x ht hlim F N).2 ∧ IsOpen (stepNxt t x ht hlim F N).1 ∧
      t (stepNxt t x ht hlim F N).2 ∈ (stepNxt t x ht hlim F N).1 ∧
      x ∉ closure (stepNxt t x ht hlim F N).1 ∧ Disjoint (stepNxt t x ht hlim F N).1 F := by
  have h := Classical.choose_spec (exists_step_block t x ht hlim F hF N)
  unfold stepNxt
  split_ifs
  exact h

private noncomputable def stepSeq {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) : ℕ → Set B × ℕ
  | 0 => (∅, 0)
  | k + 1 => ((stepSeq t x ht hlim k).1 ∪ (stepNxt t x ht hlim (stepSeq t x ht hlim k).1
      (stepSeq t x ht hlim k).2).1,
    (stepNxt t x ht hlim (stepSeq t x ht hlim k).1 (stepSeq t x ht hlim k).2).2 + 1)

private theorem stepSeq_inv {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) (k : ℕ) :
    IsOpen (stepSeq t x ht hlim k).1 ∧ x ∉ closure (stepSeq t x ht hlim k).1 ∧
      k ≤ (stepSeq t x ht hlim k).2 := by
  induction k with
  | zero => exact ⟨isOpen_empty, by simp [stepSeq], Nat.zero_le _⟩
  | succ k ih =>
    obtain ⟨hO, hx, hk⟩ := ih
    obtain ⟨h1, h2, _, h4, _⟩ :=
      stepNxt_spec t x ht hlim (stepSeq t x ht hlim k).1 (stepSeq t x ht hlim k).2 hx
    simp only [stepSeq]
    refine ⟨hO.union h2, ?_, ?_⟩
    · rw [closure_union]
      exact fun h => h.elim hx h4
    · omega

private theorem stepSeq_block {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) (k : ℕ) :
    ∃ (U : Set B) (n : ℕ), IsOpen U ∧ t n ∈ U ∧ x ∉ closure U ∧ Disjoint U (stepSeq t x ht hlim k).1 ∧
      k ≤ n ∧ (stepSeq t x ht hlim (k + 1)).1 = (stepSeq t x ht hlim k).1 ∪ U := by
  obtain ⟨_, hx, hk⟩ := stepSeq_inv t x ht hlim k
  obtain ⟨h1, h2, h3, h4, h5⟩ :=
    stepNxt_spec t x ht hlim (stepSeq t x ht hlim k).1 (stepSeq t x ht hlim k).2 hx
  exact ⟨_, _, h2, h3, h4, h5, le_trans hk h1, rfl⟩

/-- In a compact Hausdorff extremally disconnected space, an injective sequence converges to no point. -/
private theorem not_tendsto_of_injective {B : Type u} [TopologicalSpace B] [CompactSpace B] [T2Space B]
    [ExtremallyDisconnected B] (t : ℕ → B) (ht : Function.Injective t) (x : B) :
    ¬ Tendsto t atTop (𝓝 x) := by
  intro hlim
  have hmono : Monotone (fun k => (stepSeq t x ht hlim k).1) := by
    refine monotone_nat_of_le_succ fun k => ?_
    simp only [stepSeq]
    exact subset_union_left
  choose U n hU using stepSeq_block t x ht hlim
  have hdisj : ∀ j k, j < k → Disjoint (U j) (U k) := by
    intro j k hjk
    have h1 : U j ⊆ (stepSeq t x ht hlim (j + 1)).1 := by
      rw [(hU j).2.2.2.2.2]
      exact subset_union_right
    have hsub : U j ⊆ (stepSeq t x ht hlim k).1 := fun a ha =>
      hmono (Nat.succ_le_of_lt hjk) (h1 ha)
    exact Disjoint.mono hsub le_rfl (hU k).2.2.2.1.symm
  have hA : IsOpen (⋃ k, ⋃ (_ : Even k), U k) :=
    isOpen_iUnion fun k => isOpen_iUnion fun _ => (hU k).1
  have hB : IsOpen (⋃ k, ⋃ (_ : Odd k), U k) :=
    isOpen_iUnion fun k => isOpen_iUnion fun _ => (hU k).1
  have hAB : Disjoint (⋃ k, ⋃ (_ : Even k), U k) (⋃ k, ⋃ (_ : Odd k), U k) := by
    refine Set.disjoint_left.2 fun a ha hb => ?_
    obtain ⟨j, hj, haj⟩ := Set.mem_iUnion₂.1 ha
    obtain ⟨k, hk, hak⟩ := Set.mem_iUnion₂.1 hb
    rcases lt_trichotomy j k with h | h | h
    · exact Set.disjoint_left.1 (hdisj j k h) haj hak
    · subst h
      exact (Nat.not_even_iff_odd.2 hk) hj
    · exact Set.disjoint_left.1 (hdisj k j h) hak haj
  have hxA : x ∈ closure (⋃ k, ⋃ (_ : Even k), U k) := by
    refine mem_closure_iff.2 fun V hV hxV => ?_
    obtain ⟨N0, hN0⟩ := Filter.eventually_atTop.1 (hlim (hV.mem_nhds hxV))
    have hle : N0 ≤ n (2 * N0) := by
      have := (hU (2 * N0)).2.2.2.2.1
      omega
    exact ⟨t (n (2 * N0)), hN0 _ hle, Set.mem_iUnion₂.2 ⟨2 * N0, ⟨N0, by ring⟩, (hU _).2.1⟩⟩
  have hxB : x ∈ closure (⋃ k, ⋃ (_ : Odd k), U k) := by
    refine mem_closure_iff.2 fun V hV hxV => ?_
    obtain ⟨N0, hN0⟩ := Filter.eventually_atTop.1 (hlim (hV.mem_nhds hxV))
    have hle : N0 ≤ n (2 * N0 + 1) := by
      have := (hU (2 * N0 + 1)).2.2.2.2.1
      omega
    exact ⟨t (n (2 * N0 + 1)), hN0 _ hle, Set.mem_iUnion₂.2 ⟨2 * N0 + 1, ⟨N0, rfl⟩, (hU _).2.1⟩⟩
  exact Set.disjoint_left.1 (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hAB hA hB) hxA hxB

/-- The complement of a point in a compact Hausdorff extremally disconnected space is countably compact. -/
private theorem isCountablyCompact_compl_point {B : Type u} [TopologicalSpace B] [CompactSpace B] [T2Space B]
    [ExtremallyDisconnected B] (x : B) : IsCountablyCompact ({x}ᶜ : Set B) := by
  rw [isCountablyCompact_iff_infinite_subset_has_accPt]
  intro T hT hTinf
  by_contra H
  have H' : ∀ a ∈ ({x}ᶜ : Set B), ¬ AccPt a (𝓟 T) := fun a ha h => H ⟨a, ha, h⟩
  let e := Set.Infinite.natEmbedding T hTinf
  let t : ℕ → B := fun n => (e n : B)
  have ht : Function.Injective t := fun a b hab => e.injective (Subtype.ext hab)
  have htT : ∀ n, t n ∈ T := fun n => (e n).2
  have hlim : Tendsto t atTop (𝓝 x) := by
    refine tendsto_nhds.2 fun V hV hxV => ?_
    by_contra hnot
    have hfreq : ∃ᶠ n in atTop, t n ∉ V := Filter.not_eventually.1 hnot
    have hinf : {n | t n ∉ V}.Infinite := Nat.frequently_atTop_iff_infinite.1 hfreq
    have himg : (t '' {n | t n ∉ V}).Infinite := hinf.image ht.injOn
    have hK : IsCompact Vᶜ := hV.isClosed_compl.isCompact
    have hsub : t '' {n | t n ∉ V} ⊆ Vᶜ := by
      rintro _ ⟨n, hn, rfl⟩
      exact hn
    obtain ⟨y, hyK, hyacc⟩ := himg.exists_accPt_of_subset_isCompact hK hsub
    have hyx : y ∈ ({x}ᶜ : Set B) := by
      intro h
      have hyx' : y = x := h
      subst hyx'
      exact hyK hxV
    have hTsub : t '' {n | t n ∉ V} ⊆ T := by
      rintro _ ⟨n, _, rfl⟩
      exact htT n
    exact H' y hyx (hyacc.mono (principal_mono.2 hTsub))
  exact not_tendsto_of_injective t ht x hlim

private theorem not_isCompact_compl_point_stoneCech (x : StoneCech ℕ)
    (hx : x ∉ range (stoneCechUnit : ℕ → StoneCech ℕ)) :
    ¬ IsCompactSpace ↥({x}ᶜ : Set (StoneCech ℕ)) := by
  intro hc
  have hK : IsCompact ({x}ᶜ : Set (StoneCech ℕ)) := isCompact_iff_compactSpace.2 hc.2
  have hsub : closure (range (stoneCechUnit : ℕ → StoneCech ℕ)) ⊆ ({x}ᶜ : Set (StoneCech ℕ)) := by
    refine closure_minimal ?_ hK.isClosed
    rintro _ ⟨n, rfl⟩ h
    exact hx ⟨n, mem_singleton_iff.1 h⟩
  have huniv : (univ : Set (StoneCech ℕ)) ⊆ ({x}ᶜ : Set (StoneCech ℕ)) := by
    rwa [denseRange_stoneCechUnit.closure_range] at hsub
  exact huniv (mem_univ x) (mem_singleton x)

/-- Engelking 3.10.18. For a point `x` of `βℕ \ ℕ`, the space `βℕ \ {x}`, with the subspace topology, is not
compact. -/
theorem not_isCompactSpace_compl_singleton_betaNat (x : betaNat_local.Y)
    (hx : x ∈ betaNat_local.remainder) :
    ¬ IsCompactSpace ↥({x}ᶜ : Set betaNat_local.Y) :=
  not_isCompact_compl_point_stoneCech x hx

/-- Engelking 3.10.18. For a point `x` of `βℕ \ ℕ`, the space `βℕ \ {x}`, with the subspace topology, is
countably compact. -/
theorem isCountablyCompactSpace_compl_singleton_betaNat (x : betaNat_local.Y)
    (hx : x ∈ betaNat_local.remainder) :
    IsCountablyCompactSpace ↥({x}ᶜ : Set betaNat_local.Y) := by
  -- Countable compactness of `βℕ \ {x}` holds for every point `x`; the remainder hypothesis is not needed.
  have _unused := hx
  have : ExtremallyDisconnected (StoneCech ℕ) :=
    CompactT2.Projective.extremallyDisconnected StoneCech.projective
  exact isCountablyCompactSpace_iff.2
    ⟨inferInstance, isCountablyCompact_iff_countablyCompactSpace.1
      (isCountablyCompact_compl_point (B := StoneCech ℕ) x)⟩

end Engelking

end I3_10_18

section I3_10_6

open Set Topology
namespace Engelking

universe u

/-- Helper: on a countably compact space, a continuous real function is bounded above. The countable
open cover `{x | f x < n}`, `n ∈ ℕ`, has a finite subcover; the largest index used bounds `f`. -/
private theorem bddAbove_range_of_isCountablyCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCountablyCompactSpace X) (f : X → ℝ) (hf : Continuous f) :
    BddAbove (Set.range f) := by
  let U : ℕ → Set X := fun n => {x | f x < (n : ℝ)}
  have hcount : (Set.range U).Countable := Set.countable_range U
  have hopen : ∀ V ∈ Set.range U, IsOpen V := by
    rintro _ ⟨n, rfl⟩
    exact isOpen_lt hf continuous_const
  have hcov : ⋃₀ Set.range U = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨n, hn⟩ := exists_nat_gt (f x)
    exact mem_sUnion.2 ⟨U n, ⟨n, rfl⟩, hn⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱fin, h𝒱cov⟩ := hX.2 (Set.range U) hcount hopen hcov
  have hch : ∀ V ∈ 𝒱, ∃ n : ℕ, U n = V := fun V hV => h𝒱sub hV
  choose! idx hidx using hch
  refine ⟨((h𝒱fin.toFinset.sup idx : ℕ) : ℝ), ?_⟩
  rintro _ ⟨x, rfl⟩
  have hx : x ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; trivial
  obtain ⟨V, hV, hxV⟩ := mem_sUnion.1 hx
  have hxU : x ∈ U (idx V) := by
    rw [hidx V hV]
    exact hxV
  have hlt : f x < (idx V : ℝ) := hxU
  have hle : idx V ≤ h𝒱fin.toFinset.sup idx :=
    Finset.le_sup (h𝒱fin.mem_toFinset.2 hV)
  have hcast : (idx V : ℝ) ≤ ((h𝒱fin.toFinset.sup idx : ℕ) : ℝ) := Nat.cast_le.2 hle
  linarith

/-- Engelking 3.10.6. Every continuous real-valued function on a countably compact space is bounded
(its range is a bounded subset of `ℝ`). -/
theorem isBoundedFunction_of_continuous_of_isCountablyCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCountablyCompactSpace X) (f : X → ℝ) (hf : Continuous f) :
    IsBoundedFunction f := by
  refine isBoundedFunction_iff.2 ⟨bddAbove_range_of_isCountablyCompactSpace hX f hf, ?_⟩
  obtain ⟨M, hM⟩ := bddAbove_range_of_isCountablyCompactSpace hX (fun x => -f x) hf.neg
  refine ⟨-M, ?_⟩
  rintro _ ⟨x, rfl⟩
  have h1 : -f x ≤ M := hM ⟨x, rfl⟩
  linarith

/-- Engelking 3.10.6. Every continuous real-valued function on a nonempty countably compact space attains
its bounds: there are points `a` and `b` such that `f b ≤ f x ≤ f a` for every point `x`.
The hypothesis `Nonempty X` is added (D7): on the empty space there is no point at which to attain a bound. -/
theorem exists_attained_bounds_of_continuous_of_isCountablyCompactSpace {X : Type u} [TopologicalSpace X]
    [Nonempty X] (hX : IsCountablyCompactSpace X) (f : X → ℝ) (hf : Continuous f) :
    ∃ a b : X, ∀ x : X, f b ≤ f x ∧ f x ≤ f a := by
  have hbd : ∀ g : X → ℝ, Continuous g → BddAbove (Set.range g) := fun g hg =>
    (isBoundedFunction_iff.1 (isBoundedFunction_of_continuous_of_isCountablyCompactSpace hX g hg)).1
  obtain ⟨a, ha⟩ := exists_max_of_bddAbove hbd hf
  obtain ⟨b, hb⟩ := exists_max_of_bddAbove hbd hf.neg
  refine ⟨a, b, fun x => ⟨?_, ha x⟩⟩
  have h1 : -f x ≤ -f b := hb x
  linarith

end Engelking

end I3_10_6

section I3_10_20

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.20. A countably compact Tychonoff space is pseudocompact. -/
theorem isPseudocompactSpace_of_isTychonoff_and_isCountablyCompactSpace
    {X : Type u} [TopologicalSpace X] (hT : IsTychonoff X) (hc : IsCountablyCompactSpace X) :
    IsPseudocompactSpace X :=
  -- Pseudocompactness is Tychonoff plus boundedness of all real continuous functions,
  -- and 3.10.6 supplies the boundedness for countably compact spaces.
  ⟨hT, fun f hf => isBoundedFunction_of_continuous_of_isCountablyCompactSpace hc f hf⟩

end Engelking

end I3_10_20

section I3_10_21

open Set Topology
namespace Engelking

universe u

/-- Auxiliary step. If `X` is `T₁`, normal and every continuous real function on `X` is bounded, then every
countable (`ℕ`-indexed) open cover of `X` has a finite subcover. The argument: otherwise pick points `p n`
avoiding the first `n + 1` members of the cover; the set of these points is closed and discrete, a
continuous function (Tietze) takes unbounded values on it, contradicting boundedness. -/
private theorem exists_finite_subcover_nat {X : Type u} [TopologicalSpace X] [T1Space X] [NormalSpace X]
    (hP : ∀ f : X → ℝ, Continuous f → IsBoundedFunction f)
    (U : ℕ → Set X) (hU : ∀ i, IsOpen (U i)) (hcov : univ ⊆ ⋃ i, U i) :
    ∃ t : Set ℕ, t.Finite ∧ univ ⊆ ⋃ i ∈ t, U i := by
  by_contra hcon
  -- no initial segment of the cover is a cover: pick `p n` outside the first `n + 1` members
  have hnot : ∀ n : ℕ, ∃ y : X, ∀ i ≤ n, y ∉ U i := by
    intro n
    by_contra h
    push Not at h
    refine hcon ⟨Iic n, Set.finite_Iic n, fun y _ => ?_⟩
    obtain ⟨i, hi, hyi⟩ := h y
    exact mem_iUnion₂.2 ⟨i, Set.mem_Iic.2 hi, hyi⟩
  choose p hp using hnot
  have hlt : ∀ i m, p m ∈ U i → m < i := fun i m hm => by
    by_contra h
    exact hp m i (not_lt.1 h) hm
  have hcov' : ∀ y : X, ∃ i, y ∈ U i := fun y => mem_iUnion.1 (hcov (mem_univ y))
  obtain ⟨k, hk⟩ : ∃ k : X → ℕ, ∀ y, y ∈ U (k y) :=
    ⟨fun y => sInf {i | y ∈ U i}, fun y => Nat.sInf_mem (show {i | y ∈ U i}.Nonempty from hcov' y)⟩
  have hkp : ∀ n, n + 1 ≤ k (p n) := fun n => by
    by_contra h
    push Not at h
    exact hp n (k (p n)) (by omega) (hk (p n))
  have hfin : ∀ i, (p '' Iio i).Finite := fun i => (Set.finite_Iio i).image p
  -- the range of `p` is closed
  have hclosed : IsClosed (range p) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro y hy
    obtain ⟨i, hyi⟩ := hcov' y
    refine ⟨U i \ p '' Iio i, ?_, (hU i).sdiff (hfin i).isClosed, ⟨hyi, ?_⟩⟩
    · rintro z ⟨hz1, hz2⟩ ⟨m, rfl⟩
      exact hz2 ⟨m, Set.mem_Iio.2 (hlt i m hz1), rfl⟩
    · rintro ⟨m, _, hm⟩
      exact hy ⟨m, hm⟩
  -- the range of `p` is discrete
  have hdisc : DiscreteTopology (range p) := by
    rw [discreteTopology_subtype_iff']
    rintro _ ⟨n, rfl⟩
    refine ⟨U (k (p n)) \ (p '' Iio (k (p n)) \ {p n}), ?_, ?_⟩
    · exact (hU _).sdiff (((hfin _).subset sdiff_subset).isClosed)
    · ext z
      constructor
      · rintro ⟨⟨hzU, hzF⟩, ⟨m, rfl⟩⟩
        by_contra hne
        exact hzF ⟨⟨m, Set.mem_Iio.2 (hlt _ m hzU), rfl⟩, hne⟩
      · intro hz
        rw [mem_singleton_iff] at hz
        subst hz
        exact ⟨⟨hk (p n), fun h => h.2 (Set.mem_singleton _)⟩, ⟨n, rfl⟩⟩
  have := hdisc
  -- Tietze: extend the unbounded function `k ∘ p⁻¹` (continuous since the set is discrete)
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hclosed
    (⟨fun z => ((k (z : X) : ℕ) : ℝ), continuous_of_discreteTopology⟩ : C(range p, ℝ))
  have hgp : ∀ n, g (p n) = (k (p n) : ℝ) := fun n => by
    have hmem : p n ∈ range p := ⟨n, rfl⟩
    have h1 := congrArg (fun F : C(range p, ℝ) => F ⟨p n, hmem⟩) hg
    simpa using h1
  obtain ⟨M, hM⟩ := (isBoundedFunction_iff.1 (hP g g.continuous)).1
  have h1 : g (p ⌈M⌉₊) ≤ M := hM ⟨p ⌈M⌉₊, rfl⟩
  rw [hgp] at h1
  have h2 : ⌈M⌉₊ + 1 ≤ k (p ⌈M⌉₊) := hkp _
  have h3 : ((⌈M⌉₊ + 1 : ℕ) : ℝ) ≤ (k (p ⌈M⌉₊) : ℝ) := by exact_mod_cast h2
  have h4 : M ≤ (⌈M⌉₊ : ℝ) := Nat.le_ceil M
  push_cast at h3
  linarith

/-- Engelking 3.10.21. Pseudocompactness combined with normality forces countable compactness. -/
theorem isCountablyCompactSpace_of_isPseudocompactSpace_of_isNormalSpace
    {X : Type u} [TopologicalSpace X]
    (hN : IsNormalSpace X) (hP : IsPseudocompactSpace X) :
    IsCountablyCompactSpace X := by
  obtain ⟨hT1, hNorm⟩ := isNormalSpace_iff.1 hN
  have := hT1
  have := hNorm
  have hT := isTychonoff_iff.1 hP.1
  have hT2 : T2Space X := by
    have := hT.1
    have := hT.2
    infer_instance
  refine isCountablyCompactSpace_iff.2 ⟨hT2, ⟨?_⟩⟩
  refine isCountablyCompact_iff_countable_open_cover'.2 fun U hU hcov => ?_
  exact exists_finite_subcover_nat hP.2 U hU hcov

end Engelking

end I3_10_21

section I3_10_22

open Set Topology
namespace Engelking

universe u v

/-- Auxiliary step for 3.10.22 (i)⇒(ii): on a Tychonoff space, a sequence of non-empty open sets that is locally
finite yields an unbounded-above continuous real function. Each set gets a bump function that grows with its index,
and the sum of the bumps is continuous because the family is locally finite. -/
private theorem exists_unbounded_of_seq {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (B : ℕ → Set X) (hB : ∀ n, IsOpen (B n)) (hne : ∀ n, (B n).Nonempty)
    (hlf : LocallyFinite B) : ∃ g : X → ℝ, Continuous g ∧ ¬ BddAbove (range g) := by
  choose x hx using hne
  choose φ hφc hφx hφF using fun n => hX.2 (x n) (B n)ᶜ (hB n).isClosed_compl (by simpa using hx n)
  obtain ⟨G, hG⟩ : ∃ G : ℕ → X → ℝ, ∀ n y, G n y = ((n : ℝ) + 1) * (1 - ((φ n y : unitInterval) : ℝ)) :=
    ⟨_, fun _ _ => rfl⟩
  have hGc : ∀ n, Continuous (G n) := fun n => by
    have : G n = fun y => ((n : ℝ) + 1) * (1 - ((φ n y : unitInterval) : ℝ)) := funext (hG n)
    rw [this]
    exact continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hφc n)))
  have hGnn : ∀ n y, 0 ≤ G n y := fun n y => by
    rw [hG]
    exact mul_nonneg (by positivity) (sub_nonneg.2 (φ n y).2.2)
  have hGz : ∀ n y, y ∉ B n → G n y = 0 := fun n y hy => by
    rw [hG, hφF n y hy]
    simp
  have hGx : ∀ n, G n (x n) = (n : ℝ) + 1 := fun n => by
    rw [hG, hφx n]
    simp
  have hsupp : LocallyFinite fun n => Function.support (G n) := by
    refine hlf.subset fun n => ?_
    intro y hy
    by_contra hB'
    exact Function.mem_support.1 hy (hGz n y hB')
  refine ⟨fun y => ∑ᶠ n, G n y, continuous_finsum hGc hsupp, ?_⟩
  rintro ⟨M, hM⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hpf : (Function.support fun m => G m (x n)).Finite := by
    refine (hlf.point_finite (x n)).subset ?_
    intro m hm
    by_contra hB'
    exact Function.mem_support.1 hm (hGz m (x n) hB')
  have h1 : G n (x n) ≤ ∑ᶠ m, G m (x n) := single_le_finsum n hpf (fun m => hGnn m (x n))
  have h2 : ∑ᶠ m, G m (x n) ≤ M := hM ⟨x n, rfl⟩
  rw [hGx] at h1
  linarith

/-- Engelking 3.10.22. For a Tychonoff space `X` the following are equivalent: (i) `X` is pseudocompact;
(ii) every locally finite family of non-empty open subsets of `X` is finite; (iii) every locally finite open
cover of `X` by non-empty sets is finite; (iv) every locally finite open cover of `X` has a finite subcover.
Families are indexed (decision D1), so "finite" refers to the index set. Stated as a list of four propositions
in `List.TFAE` form. -/
theorem tfae_isPseudocompactSpace_locallyFinite {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    List.TFAE
      [ IsPseudocompactSpace X,
        ∀ (S : Type v) (A : S → Set X), (∀ s, IsOpen (A s)) → (∀ s, (A s).Nonempty) →
          LocallyFiniteFamily A → Finite S,
        ∀ (S : Type v) (A : S → Set X), IsOpenCover A → (∀ s, (A s).Nonempty) →
          LocallyFiniteFamily A → Finite S,
        ∀ (S : Type v) (A : S → Set X), IsOpenCover A → LocallyFiniteFamily A →
          ∃ T : Set S, T.Finite ∧ ⋃ s ∈ T, A s = univ ] := by
  tfae_have 1 → 2 := by
    intro hP S A hopen hne hlf
    obtain ⟨-, hbd⟩ := hP
    by_contra hfin
    have hinf : Infinite S := not_finite_iff_infinite.mp hfin
    obtain ⟨g, hgi⟩ : ∃ g : ℕ → S, Function.Injective g := ⟨_, (Infinite.natEmbedding S).injective⟩
    have hlf' : LocallyFinite fun n => A (g n) :=
      (locallyFiniteFamily_iff.mp hlf).comp_injective hgi
    obtain ⟨φ, hφc, hφb⟩ :=
      exists_unbounded_of_seq hX (fun n => A (g n)) (fun n => hopen (g n)) (fun n => hne (g n)) hlf'
    exact hφb (isBoundedFunction_iff.1 (hbd φ hφc)).1
  tfae_have 2 → 3 := by
    intro h S A hcov hne hlf
    exact h S A hcov.2 hne hlf
  tfae_have 3 → 4 := by
    intro h S A hcov hlf
    have hcov' : ⋃ s : {s // (A s).Nonempty}, A s.1 = univ := by
      apply eq_univ_of_forall
      intro x
      have hx : x ∈ ⋃ s, A s := by
        rw [hcov.1]
        exact mem_univ x
      obtain ⟨s, hs⟩ := mem_iUnion.1 hx
      exact mem_iUnion.2 ⟨⟨s, ⟨x, hs⟩⟩, hs⟩
    have hsub : LocallyFiniteFamily fun s : {s // (A s).Nonempty} => A s.1 := by
      intro x
      obtain ⟨U, hU, hfin⟩ := hlf x
      exact ⟨U, hU, (hfin.preimage Subtype.val_injective.injOn).subset fun s hs => hs⟩
    have hT := h {s // (A s).Nonempty} (fun s => A s.1) ⟨hcov', fun s => hcov.2 s.1⟩ (fun s => s.2) hsub
    refine ⟨{s | (A s).Nonempty}, Set.finite_coe_iff.mp hT, ?_⟩
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ s, A s := by
      rw [hcov.1]
      exact mem_univ x
    obtain ⟨s, hs⟩ := mem_iUnion.1 hx
    exact mem_iUnion₂.2 ⟨s, ⟨x, hs⟩, hs⟩
  tfae_have 4 → 1 := by
    intro h
    refine ⟨hX, fun f hf => ?_⟩
    have hopen : ∀ s : ULift.{v} ℤ, IsOpen (f ⁻¹' Set.Ioo ((s.down : ℝ) - 1) ((s.down : ℝ) + 1)) :=
      fun s => isOpen_Ioo.preimage hf
    have hcov : ⋃ s : ULift.{v} ℤ, f ⁻¹' Set.Ioo ((s.down : ℝ) - 1) ((s.down : ℝ) + 1) = univ := by
      apply eq_univ_of_forall
      intro x
      refine mem_iUnion.2 ⟨ULift.up ⌊f x⌋, ?_⟩
      show ((⌊f x⌋ : ℤ) : ℝ) - 1 < f x ∧ f x < ((⌊f x⌋ : ℤ) : ℝ) + 1
      exact ⟨by linarith [Int.floor_le (f x)], Int.lt_floor_add_one (f x)⟩
    have hlf : LocallyFiniteFamily fun s : ULift.{v} ℤ => f ⁻¹' Set.Ioo ((s.down : ℝ) - 1) ((s.down : ℝ) + 1) := by
      intro x
      refine ⟨f ⁻¹' Set.Ioo (f x - 1) (f x + 1), ⟨isOpen_Ioo.preimage hf, ?_⟩, ?_⟩
      · show f x ∈ Set.Ioo (f x - 1) (f x + 1)
        exact ⟨by linarith, by linarith⟩
      · refine ((Set.finite_Icc (⌊f x⌋ - 2) (⌊f x⌋ + 2)).image ULift.up).subset ?_
        rintro s ⟨y, ⟨a1, a2⟩, ⟨b1, b2⟩⟩
        have hk1 : ((s.down : ℤ) : ℝ) < ((⌊f x⌋ + 3 : ℤ) : ℝ) := by
          push_cast
          linarith [Int.lt_floor_add_one (f x)]
        have hk2 : ((⌊f x⌋ - 2 : ℤ) : ℝ) < ((s.down : ℤ) : ℝ) := by
          push_cast
          linarith [Int.floor_le (f x)]
        have hk1' := Int.cast_lt.1 hk1
        have hk2' := Int.cast_lt.1 hk2
        exact ⟨s.down, Set.mem_Icc.2 ⟨by omega, by omega⟩, rfl⟩
    obtain ⟨T, hTfin, hTcov⟩ :=
      h (ULift.{v} ℤ) (fun s : ULift.{v} ℤ => f ⁻¹' Set.Ioo ((s.down : ℝ) - 1) ((s.down : ℝ) + 1))
        ⟨hcov, hopen⟩ hlf
    obtain ⟨M, hM⟩ := (hTfin.image fun s : ULift.{v} ℤ => |((s.down : ℤ) : ℝ)|).bddAbove
    have key : ∀ x, |f x| ≤ M + 1 := by
      intro x
      have hx : x ∈ ⋃ s ∈ T, f ⁻¹' Set.Ioo ((s.down : ℝ) - 1) ((s.down : ℝ) + 1) := by
        rw [hTcov]
        exact mem_univ x
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
      obtain ⟨b1, b2⟩ := hxs
      have hM' : |((s.down : ℤ) : ℝ)| ≤ M := hM ⟨s, hs, rfl⟩
      have hs' := abs_le.1 hM'
      rw [abs_le]
      constructor <;> linarith [hs'.1, hs'.2]
    refine isBoundedFunction_iff.2 ⟨⟨M + 1, ?_⟩, ⟨-(M + 1), ?_⟩⟩
    · rintro _ ⟨x, rfl⟩
      exact (le_abs_self _).trans (key x)
    · rintro _ ⟨x, rfl⟩
      exact (neg_le_neg (key x)).trans (neg_abs_le _)
  tfae_finish

end Engelking

end I3_10_22

section I3_10_23

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.23. For a Tychonoff space `X` the following are equivalent: (i) `X` is pseudocompact;
(ii) for every decreasing sequence of nonempty open sets, the intersection of their closures is nonempty;
(iii) for every countable family of open sets with the finite intersection property, the intersection of their
closures is nonempty. Sequences are indexed from `0` (glossary convention), so `W (i + 1) ⊆ W i` is the
book's `W₁ ⊃ W₂ ⊃ …`, read with non-strict inclusion. Stated as a list of three propositions in `List.TFAE` form. -/
theorem tfae_isPseudocompactSpace_closure_inter {X : Type u} [TopologicalSpace X] (hT : IsTychonoff X) :
    [IsPseudocompactSpace X,
      ∀ W : ℕ → Set X, (∀ i, IsOpen (W i)) → (∀ i, (W i).Nonempty) → (∀ i, W (i + 1) ⊆ W i) →
        (⋂ i, closure (W i)).Nonempty,
      ∀ V : ℕ → Set X, (∀ i, IsOpen (V i)) → FiniteIntersectionProperty V →
        (⋂ i, closure (V i)).Nonempty].TFAE := by
  tfae_have 1 → 2 := by
    intro hP W hopen hne hdec
    -- Theorem 3.10.22 (i)⇒(ii) with the index set `ℕ`: a locally finite family of non-empty open sets
    -- is finite, so `W` is not locally finite.
    have key := (tfae_isPseudocompactSpace_locallyFinite.{u, 0} hT).out 1 2
    have hfam := key.1 hP ℕ W hopen hne
    by_contra hcon
    have hcon' : ∀ x, ∃ n, x ∉ closure (W n) := by
      intro x
      by_contra h
      push Not at h
      exact hcon ⟨x, mem_iInter.2 h⟩
    choose N hN using hcon'
    have hanti : Antitone W := antitone_nat_of_succ_le hdec
    have hlf : LocallyFiniteFamily W := by
      intro x
      refine ⟨(closure (W (N x)))ᶜ, ⟨isOpen_compl_iff.2 isClosed_closure, hN x⟩, ?_⟩
      refine (Set.finite_lt_nat (N x)).subset ?_
      rintro s ⟨y, hy1, hy2⟩
      show s < N x
      by_contra hs
      push Not at hs
      exact hy1 (subset_closure (hanti hs hy2))
    exact Infinite.not_finite (hfam hlf)
  tfae_have 2 → 3 := by
    intro h V hopen hfip
    -- The decreasing sequence `V 0 ⊇ V 0 ∩ V 1 ⊇ …`.
    set W : ℕ → Set X := fun n => ⋂ k ∈ Finset.range (n + 1), V k with hWdef
    have hWopen : ∀ i, IsOpen (W i) := fun i => isOpen_biInter_finset fun k _ => hopen k
    have hWne : ∀ i, (W i).Nonempty := fun i => hfip.2 (Finset.range (i + 1)) (by simp)
    have hWdec : ∀ i, W (i + 1) ⊆ W i := fun i y hy =>
      mem_iInter₂.2 fun k hk => mem_iInter₂.1 hy k (Finset.mem_range.2 (by
        have := Finset.mem_range.1 hk
        omega))
    obtain ⟨x, hx⟩ := h W hWopen hWne hWdec
    refine ⟨x, mem_iInter.2 fun i => ?_⟩
    have hxi := mem_iInter.1 hx i
    exact closure_mono (fun y hy => mem_iInter₂.1 hy i (Finset.mem_range.2 (Nat.lt_succ_self i))) hxi
  tfae_have 3 → 1 := by
    intro h
    refine ⟨hT, fun f hf => ?_⟩
    by_contra hbd
    -- `f` is unbounded, so the sets `{|f| > i}` have the finite intersection property.
    have hunb : ∀ M : ℝ, ∃ x, M < |f x| := by
      intro M
      by_contra hM
      push Not at hM
      apply hbd
      rw [isBoundedFunction_iff]
      exact ⟨⟨M, by rintro _ ⟨x, rfl⟩; exact le_trans (le_abs_self _) (hM x)⟩,
        ⟨-M, by rintro _ ⟨x, rfl⟩; exact le_trans (neg_le_neg (hM x)) (neg_abs_le (f x))⟩⟩
    have hVopen : ∀ i : ℕ, IsOpen {x | (i : ℝ) < |f x|} := fun i =>
      isOpen_lt continuous_const hf.abs
    have hfip : FiniteIntersectionProperty fun i : ℕ => {x | (i : ℝ) < |f x|} := by
      refine ⟨⟨0⟩, fun T hT' => ?_⟩
      obtain ⟨x, hx⟩ := hunb (((T.sup id : ℕ)) : ℝ)
      refine ⟨x, mem_iInter₂.2 fun s hs => ?_⟩
      have hs' : (s : ℝ) ≤ ((T.sup id : ℕ) : ℝ) := Nat.cast_le.2 (Finset.le_sup (f := id) hs)
      exact lt_of_le_of_lt hs' hx
    obtain ⟨x, hx⟩ := h (fun i : ℕ => {x | (i : ℝ) < |f x|}) hVopen hfip
    obtain ⟨n, hn⟩ := exists_nat_gt (|f x|)
    have hxn := mem_iInter.1 hx n
    have hcl : closure {x | (n : ℝ) < |f x|} ⊆ {x | (n : ℝ) ≤ |f x|} :=
      closure_minimal (fun y (hy : (n : ℝ) < |f y|) => le_of_lt hy) (isClosed_le continuous_const hf.abs)
    have := hcl hxn
    exact (not_le.2 hn) this
  tfae_finish

end Engelking

end I3_10_23

section I3_10_24

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.24. If a pseudocompact space maps continuously onto a Tychonoff space, then the
target is pseudocompact. -/
theorem isPseudocompactSpace_of_continuous_surjection {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsPseudocompactSpace X) (hY : IsTychonoff Y)
    (hf : ∃ f : X → Y, Continuous f ∧ Function.Surjective f) :
    IsPseudocompactSpace Y := by
  -- Unfold the definition: we need the Tychonoff property (given) and boundedness of every real
  -- continuous function on `Y`.
  unfold IsPseudocompactSpace
  refine ⟨hY, fun g hg => ?_⟩
  obtain ⟨f, hfc, hfs⟩ := hf
  -- Composing with the surjection gives a continuous real function on `X`, which is bounded.
  have hgf : IsBoundedFunction (g ∘ f) := by
    unfold IsPseudocompactSpace at hX
    exact hX.2 (g ∘ f) (hg.comp hfc)
  -- Surjectivity means the range of `g ∘ f` is exactly the range of `g`.
  have hr : range (g ∘ f) = range g := by
    rw [range_comp, hfs.range_eq, image_univ]
  unfold IsBoundedFunction at hgf ⊢
  rw [hr] at hgf
  exact hgf

end Engelking

end I3_10_24

section I3_10_25

open Set Topology
open scoped Classical
namespace Engelking

universe u

/-- Gluing a continuous map on one summand with a constant on the others gives a continuous map on the sum. -/
private lemma continuous_glue {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type*} [TopologicalSpace Y] (s : S) (f : X s → Y) (hf : Continuous f) (c : Y) :
    Continuous (fun p : Σ t, X t => if hp : p.1 = s then f (cast (congrArg X hp) p.2) else c) := by
  rw [continuous_sigma_iff]
  intro t
  by_cases hts : t = s
  · subst hts
    simpa using hf
  · simpa [hts] using continuous_const

/-- A sum of Tychonoff spaces is Tychonoff. -/
private lemma isTychonoff_sigma_of {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsTychonoff (X s)) : IsTychonoff (Σ s, X s) := by
  have h1 : ∀ s, T1Space (X s) := fun s => (isTychonoff_iff.1 (h s)).1
  have h2 : ∀ s, CompletelyRegularSpace (X s) := fun s => (isTychonoff_iff.1 (h s)).2
  have := h1
  have := h2
  rw [isTychonoff_iff]
  refine ⟨?_, ⟨?_⟩⟩
  · refine ⟨fun p => ?_⟩
    obtain ⟨s, a⟩ := p
    rw [isClosed_sigma_iff]
    intro t
    by_cases hts : t = s
    · subst hts
      have : Sigma.mk t ⁻¹' {(⟨t, a⟩ : Σ t, X t)} = {a} := by
        ext y
        simp
      rw [this]
      exact isClosed_singleton
    · have : Sigma.mk t ⁻¹' {(⟨s, a⟩ : Σ t, X t)} = ∅ := by
        ext y
        simp [hts]
      rw [this]
      exact isClosed_empty
  · intro p K hK hpK
    obtain ⟨s, a⟩ := p
    have hKs : IsClosed (Sigma.mk s ⁻¹' K) := hK.preimage continuous_sigmaMk
    obtain ⟨g, hg, hga, hgK⟩ := CompletelyRegularSpace.completely_regular a _ hKs hpK
    refine ⟨fun p => if hp : p.1 = s then g (cast (congrArg X hp) p.2) else 1,
      continuous_glue s g hg 1, ?_, ?_⟩
    · simpa using hga
    · intro p hp
      obtain ⟨t, y⟩ := p
      by_cases hts : t = s
      · subst hts
        simpa using hgK hp
      · simp [hts]

/-- Engelking 3.10.25. Let `X s` be nonempty spaces indexed by `s ∈ S`. Their topological sum `⊕_{s∈S} X_s`
is pseudocompact if and only if every summand `X s` is pseudocompact and the index set `S` is finite. -/
theorem isPseudocompactSpace_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsPseudocompactSpace (Σ s, X s) ↔ (∀ s, IsPseudocompactSpace (X s)) ∧ Finite S := by
  unfold IsPseudocompactSpace
  constructor
  · rintro ⟨hT, hb⟩
    have hTs : ∀ s, IsTychonoff (X s) := by
      intro s
      have : T1Space (Σ s, X s) := (isTychonoff_iff.1 hT).1
      have : CompletelyRegularSpace (Σ s, X s) := (isTychonoff_iff.1 hT).2
      rw [isTychonoff_iff]
      have he : Topology.IsEmbedding (Sigma.mk s : X s → Σ t, X t) := Topology.IsEmbedding.sigmaMk
      exact ⟨he.t1Space, Topology.IsInducing.completelyRegularSpace he.isInducing⟩
    refine ⟨fun s => ⟨hTs s, fun f hf => ?_⟩, ?_⟩
    · let g : (Σ t, X t) → ℝ := fun p => if hp : p.1 = s then f (cast (congrArg X hp) p.2) else 0
      have hg : Continuous g := continuous_glue s f hf 0
      obtain ⟨hA, hB⟩ := isBoundedFunction_iff.1 (hb g hg)
      have hsub : range f ⊆ range g := by
        rintro _ ⟨x, rfl⟩
        exact ⟨⟨s, x⟩, by simp [g]⟩
      exact isBoundedFunction_iff.2 ⟨hA.mono hsub, hB.mono hsub⟩
    · by_contra hfin
      have hinf : Infinite S := not_finite_iff_infinite.1 hfin
      let e : ℕ ↪ S := Infinite.natEmbedding S
      let φ : S → ℝ := fun s => ((Function.invFun e s : ℕ) : ℝ)
      let F : (Σ t, X t) → ℝ := fun p => φ p.1
      have hF : Continuous F := by
        rw [continuous_sigma_iff]
        intro t
        exact (continuous_const : Continuous fun _ : X t => φ t)
      obtain ⟨M, hM⟩ := (isBoundedFunction_iff.1 (hb F hF)).1
      let q : Σ t, X t := ⟨e (⌈M⌉₊ + 1), (hne (e (⌈M⌉₊ + 1))).some⟩
      have hq : F q ≤ M := hM ⟨q, rfl⟩
      have hFq : F q = ((⌈M⌉₊ + 1 : ℕ) : ℝ) := by
        show ((Function.invFun e (e (⌈M⌉₊ + 1)) : ℕ) : ℝ) = _
        rw [Function.leftInverse_invFun e.injective (⌈M⌉₊ + 1)]
      have hle := Nat.le_ceil M
      push_cast at hFq
      linarith
  · rintro ⟨hpc, hfin⟩
    have hT : IsTychonoff (Σ s, X s) := isTychonoff_sigma_of fun s => (hpc s).1
    refine ⟨hT, fun f hf => ?_⟩
    have hrange : range f = ⋃ t, range (fun y => f ⟨t, y⟩) := by
      ext z
      simp
    unfold IsBoundedFunction
    rw [isBoundedReal_iff, hrange]
    exact Bornology.isBounded_iUnion.2 fun t =>
      isBoundedReal_iff.1 ((hpc t).2 _ (hf.comp continuous_sigmaMk))

end Engelking

end I3_10_25

section I3_10_27

open Set Topology
namespace Engelking

universe u v

/-- The pointwise supremum over a compact factor is continuous in the remaining variable. -/
private theorem continuous_fiberSup {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace Y] {g : X × Y → ℝ} (hg : Continuous g) :
    Continuous fun x : X => sSup ((fun y : Y => g (x, y)) '' univ) :=
  isCompact_univ.continuous_sSup (f := fun (x : X) (y : Y) => g (x, y)) hg

/-- A continuous real function on `X × Y` is bounded above, provided every continuous real function
on `X` is bounded, and `Y` is compact. -/
private theorem bddAbove_range_of_bounded {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace Y] (hXb : ∀ f : X → ℝ, Continuous f → IsBoundedFunction f)
    {g : X × Y → ℝ} (hg : Continuous g) : BddAbove (range g) := by
  set F : X → ℝ := fun x => sSup ((fun y : Y => g (x, y)) '' univ) with hF
  have hFb : BddAbove (range F) := (isBoundedFunction_iff.1 (hXb F (continuous_fiberSup hg))).1
  obtain ⟨C, hC⟩ := hFb
  refine ⟨C, ?_⟩
  rintro _ ⟨p, rfl⟩
  have hle : g p ≤ F p.1 := le_csSup
    ((isCompact_univ.image (hg.comp (continuous_const.prodMk continuous_id))).bddAbove)
    ⟨p.2, mem_univ _, rfl⟩
  exact hle.trans (hC ⟨p.1, rfl⟩)

/-- Engelking 3.10.27. The Cartesian product of a pseudocompact space and a compact space is
pseudocompact. -/
theorem isPseudocompactSpace_prod_of_isPseudocompactSpace_of_isCompactSpace
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsPseudocompactSpace X) (hY : IsCompactSpace Y) :
    IsPseudocompactSpace (X × Y) := by
  unfold IsPseudocompactSpace at hX ⊢
  obtain ⟨hXT, hXb⟩ := hX
  obtain ⟨hT2, hcpt⟩ := hY
  have : T2Space Y := hT2
  have : CompactSpace Y := hcpt
  have hYT : IsTychonoff Y := isTychonoff_iff_t35Space.2 inferInstance
  refine ⟨isTychonoff_iff_t35Space.2 ?_, ?_⟩
  · have := isTychonoff_iff_t35Space.1 hXT
    have := isTychonoff_iff_t35Space.1 hYT
    infer_instance
  · intro g hg
    refine isBoundedFunction_iff.2 ⟨bddAbove_range_of_bounded hXb hg, ?_⟩
    obtain ⟨C, hC⟩ := bddAbove_range_of_bounded hXb hg.neg
    refine ⟨-C, ?_⟩
    rintro _ ⟨p, rfl⟩
    have : -g p ≤ C := hC ⟨p, rfl⟩
    linarith

end Engelking

end I3_10_27

section I3_10_28

open Set Topology Filter
namespace Engelking

universe u

/-- A family `A` of subsets of `Z`, indexed by `ℕ`, is locally finite at every point when only the
indices in `S0` are counted. -/
private abbrev LFOn {Z : Type*} [TopologicalSpace Z] (S0 : Set ℕ) (A : ℕ → Set Z) : Prop :=
  ∀ z : Z, ∃ N : Set Z, IsOpen N ∧ z ∈ N ∧ {s : ℕ | s ∈ S0 ∧ (N ∩ A s).Nonempty}.Finite

/-- Tube-type lemma: if the boxes `A s × B s` are locally finite and `Z ⊆ Y` is compact, then the
sets `A s` with `Z ∩ cl (B s) ≠ ∅` are locally finite. -/
private lemma lfOn_closure_of_compact {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (A : ℕ → Set X) (B : ℕ → Set Y)
    (hlf : LFOn (univ : Set ℕ) (fun s => A s ×ˢ B s)) (Z : Set Y) (hZ : IsCompact Z) :
    LFOn {s : ℕ | (Z ∩ closure (B s)).Nonempty} A := by
  intro x
  have hbox : ∀ z : Y, ∃ G : Set X, ∃ H : Set Y, IsOpen G ∧ IsOpen H ∧ x ∈ G ∧ z ∈ H ∧
      {s : ℕ | ((G ×ˢ H) ∩ (A s ×ˢ B s)).Nonempty}.Finite := by
    intro z
    obtain ⟨T, hTo, hxzT, hfin⟩ := hlf (x, z)
    obtain ⟨G, H, hG, hH, hxG, hzH, hGH⟩ := isOpen_prod_iff.1 hTo x z hxzT
    refine ⟨G, H, hG, hH, hxG, hzH, hfin.subset ?_⟩
    rintro s ⟨p, hp1, hp2⟩
    exact ⟨Set.mem_univ s, p, hGH hp1, hp2⟩
  choose G H hG hH hxG hzH hfin using hbox
  obtain ⟨t, -, htcov⟩ := hZ.elim_nhds_subcover H (fun z _ => (hH z).mem_nhds (hzH z))
  refine ⟨⋂ z ∈ t, G z, isOpen_biInter_finset (fun z _ => hG z), mem_iInter₂.2 fun z _ => hxG z, ?_⟩
  refine ((Finset.finite_toSet t).biUnion fun z _ => hfin z).subset ?_
  rintro s ⟨⟨w, hwZ, hwcl⟩, a, haN, has⟩
  obtain ⟨z, hzt, hwz⟩ := mem_iUnion₂.1 (htcov hwZ)
  obtain ⟨b, hbH, hbB⟩ := mem_closure_iff.1 hwcl (H z) (hH z) hwz
  have haG : a ∈ G z := mem_iInter₂.1 haN z hzt
  exact Set.mem_biUnion (Finset.mem_coe.2 hzt) ⟨(a, b), ⟨haG, hbH⟩, has, hbB⟩

/-- Engelking 3.10.12 for sequential spaces (box lemma): if `A s × B s` is locally finite, then there is an
infinite set of indices on which `A` or `B` is locally finite. -/
private lemma box_lemma {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    [SequentialSpace Y] (A : ℕ → Set X) (B : ℕ → Set Y)
    (hlf : LFOn (univ : Set ℕ) (fun s => A s ×ˢ B s)) :
    ∃ S0 : Set ℕ, S0.Infinite ∧ (LFOn S0 A ∨ LFOn S0 B) := by
  by_cases hcl : ∃ y : Y, ∀ H : Set Y, IsOpen H → y ∈ H → {s : ℕ | (H ∩ B s).Nonempty}.Infinite
  · obtain ⟨y, hy⟩ := hcl
    by_cases hS : {s : ℕ | y ∈ closure (B s)}.Infinite
    · refine ⟨{s : ℕ | y ∈ closure (B s)}, hS, Or.inl ?_⟩
      have h := lfOn_closure_of_compact A B hlf {y} isCompact_singleton
      simp only [Set.singleton_inter_nonempty] at h
      exact h
    · have hSfin : {s : ℕ | y ∈ closure (B s)}.Finite := Set.not_infinite.1 hS
      obtain ⟨Bp, hBp⟩ : ∃ Bp : Set Y,
          Bp = ⋃ s ∈ {s : ℕ | y ∉ closure (B s)}, closure (B s) := ⟨_, rfl⟩
      have hyBp : y ∈ closure Bp := by
        rw [mem_closure_iff]
        intro o ho hyo
        obtain ⟨s, hs1, hs2⟩ := ((hy o ho hyo).sdiff hSfin).nonempty
        obtain ⟨b, hbo, hbB⟩ := hs1
        refine ⟨b, hbo, ?_⟩
        rw [hBp]
        exact mem_iUnion₂.2 ⟨s, hs2, subset_closure hbB⟩
      have hyBp' : y ∉ Bp := by
        rw [hBp]
        intro h
        obtain ⟨s, hs, hyc⟩ := mem_iUnion₂.1 h
        exact hs hyc
      have hBp_not_closed : ¬ IsClosed Bp := fun hc => hyBp' (by rw [← hc.closure_eq]; exact hyBp)
      obtain ⟨x, p, hxB, hxp, hpB⟩ : ∃ (x : ℕ → Y) (p : Y),
          (∀ n, x n ∈ Bp) ∧ Tendsto x atTop (𝓝 p) ∧ p ∉ Bp := by
        by_contra hcon
        apply hBp_not_closed
        apply isSeqClosed_iff_isClosed.1
        intro x p hx hp
        by_contra hpB
        exact hcon ⟨x, p, hx, hp, hpB⟩
      obtain ⟨Z, hZdef⟩ : ∃ Z : Set Y, Z = insert p (range x) := ⟨_, rfl⟩
      have hZ : IsCompact Z := by
        rw [hZdef]
        exact hxp.isCompact_insert_range
      have hxZ : ∀ n, x n ∈ Z := fun n => by
        rw [hZdef]
        exact mem_insert_of_mem _ (mem_range_self n)
      have hS0 : {s : ℕ | (Z ∩ closure (B s)).Nonempty}.Infinite := by
        intro hfin
        have hEq : Z ∩ Bp = ⋃ s ∈ ({s : ℕ | (Z ∩ closure (B s)).Nonempty} ∩
            {s : ℕ | y ∉ closure (B s)}), (Z ∩ closure (B s)) := by
          ext w
          constructor
          · rintro ⟨hwZ, hwB⟩
            rw [hBp] at hwB
            obtain ⟨s, hs, hwc⟩ := mem_iUnion₂.1 hwB
            exact mem_iUnion₂.2 ⟨s, ⟨⟨w, hwZ, hwc⟩, hs⟩, hwZ, hwc⟩
          · intro hw
            obtain ⟨s, ⟨-, hs⟩, hwZ, hwc⟩ := mem_iUnion₂.1 hw
            refine ⟨hwZ, ?_⟩
            rw [hBp]
            exact mem_iUnion₂.2 ⟨s, hs, hwc⟩
        have hclosed : IsClosed (Z ∩ Bp) := by
          rw [hEq]
          exact Set.Finite.isClosed_biUnion (hfin.inter_of_left _)
            fun s _ => (hZ.inter_right isClosed_closure).isClosed
        have hpmem : p ∈ Z ∩ Bp :=
          hclosed.mem_of_tendsto hxp
            (Eventually.of_forall fun n => (⟨hxZ n, hxB n⟩ : x n ∈ Z ∩ Bp))
        exact hpB hpmem.2
      exact ⟨{s : ℕ | (Z ∩ closure (B s)).Nonempty}, hS0,
        Or.inl (lfOn_closure_of_compact A B hlf Z hZ)⟩
  · refine ⟨univ, Set.infinite_univ, Or.inr ?_⟩
    intro y
    by_contra hno
    apply hcl
    refine ⟨y, fun H hH hyH => ?_⟩
    intro hfin
    refine hno ⟨H, hH, hyH, hfin.subset ?_⟩
    rintro s ⟨-, hs⟩
    exact hs

/-- A pseudocompact space has no infinite locally finite family of nonempty open sets (indexed by
an infinite set of indices). -/
private lemma not_lfOn_of_pseudocompact {Z : Type*} [TopologicalSpace Z]
    (hZ : IsPseudocompactSpace Z) (A : ℕ → Set Z) (hopen : ∀ n, IsOpen (A n))
    (hne : ∀ n, (A n).Nonempty) (S0 : Set ℕ) (hS0 : S0.Infinite) (hloc : LFOn S0 A) : False := by
  obtain ⟨e, he_mem, he_inj⟩ : ∃ e : ℕ → ℕ, (∀ n, e n ∈ S0) ∧ Function.Injective e :=
    ⟨fun n => (Set.Infinite.natEmbedding S0 hS0 n : ℕ),
      fun n => (Set.Infinite.natEmbedding S0 hS0 n).2,
      fun a b h => (Set.Infinite.natEmbedding S0 hS0).injective (Subtype.ext h)⟩
  have hF : ∀ z : Z, ∃ N : Set Z, IsOpen N ∧ z ∈ N ∧
      {n : ℕ | (N ∩ A (e n)).Nonempty}.Finite := by
    intro z
    obtain ⟨N, hN, hzN, hfin⟩ := hloc z
    refine ⟨N, hN, hzN, (hfin.preimage he_inj.injOn).subset ?_⟩
    rintro n ⟨w, hwN, hwA⟩
    exact ⟨he_mem n, w, hwN, hwA⟩
  choose q hq using fun n => hne (e n)
  obtain ⟨hTZ, hbd⟩ := hZ
  obtain ⟨-, hsep⟩ := hTZ
  have hφ : ∀ n, ∃ φ : Z → unitInterval, Continuous φ ∧ φ (q n) = 0 ∧
      ∀ w ∈ (A (e n))ᶜ, φ w = 1 :=
    fun n => hsep (q n) (A (e n))ᶜ (isClosed_compl_iff.2 (hopen (e n))) (fun h => h (hq n))
  choose φ hφc hφ0 hφ1 using hφ
  have hg_zero : ∀ n w, (1 - ((φ n w : unitInterval) : ℝ)) ≠ 0 → w ∈ A (e n) := by
    intro n w hw
    by_contra hwA
    apply hw
    rw [hφ1 n w hwA]
    simp
  have hg_nonneg : ∀ n w, 0 ≤ 1 - ((φ n w : unitInterval) : ℝ) :=
    fun n w => sub_nonneg.2 (φ n w).2.2
  have hg_cont : ∀ n : ℕ, Continuous fun w : Z => (n : ℝ) * (1 - ((φ n w : unitInterval) : ℝ)) :=
    fun n => continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hφc n)))
  have hlfsupp : LocallyFinite fun n : ℕ =>
      Function.support (fun w : Z => (n : ℝ) * (1 - ((φ n w : unitInterval) : ℝ))) := by
    intro z
    obtain ⟨N, hN, hzN, hfin⟩ := hF z
    refine ⟨N, hN.mem_nhds hzN, hfin.subset ?_⟩
    rintro n ⟨w, hwS, hwN⟩
    exact ⟨w, hwN, hg_zero n w (right_ne_zero_of_mul (Function.mem_support.1 hwS))⟩
  have hfunc_cont : Continuous fun w : Z => ∑ᶠ n : ℕ, (n : ℝ) * (1 - ((φ n w : unitInterval) : ℝ)) :=
    continuous_finsum hg_cont hlfsupp
  have hsum : ∀ n : ℕ, (n : ℝ) ≤ ∑ᶠ m : ℕ, (m : ℝ) * (1 - ((φ m (q n) : unitInterval) : ℝ)) := by
    intro n
    obtain ⟨N, hN, hqN, hfin⟩ := hF (q n)
    have hsupp : Function.support (fun m : ℕ => (m : ℝ) * (1 - ((φ m (q n) : unitInterval) : ℝ)))
        ⊆ ↑(insert n hfin.toFinset) := by
      intro m hm
      have hm' := right_ne_zero_of_mul (Function.mem_support.1 hm)
      rw [Finset.mem_coe, Finset.mem_insert]
      right
      rw [Set.Finite.mem_toFinset]
      exact ⟨q n, hqN, hg_zero m (q n) hm'⟩
    rw [finsum_eq_sum_of_support_subset _ hsupp]
    have hmem : n ∈ insert n hfin.toFinset := Finset.mem_insert_self _ _
    have hval : (n : ℝ) * (1 - ((φ n (q n) : unitInterval) : ℝ)) = n := by
      rw [hφ0 n]
      simp
    calc (n : ℝ) = (fun m : ℕ => (m : ℝ) * (1 - ((φ m (q n) : unitInterval) : ℝ))) n := hval.symm
      _ ≤ _ := Finset.single_le_sum (fun m _ => mul_nonneg (Nat.cast_nonneg m) (hg_nonneg m (q n))) hmem
  obtain ⟨M, hM⟩ := (isBoundedFunction_iff.1 (hbd _ hfunc_cont)).1
  have h1 : (∑ᶠ m : ℕ, (m : ℝ) * (1 - ((φ m (q (⌈M⌉₊ + 1)) : unitInterval) : ℝ))) ≤ M :=
    hM ⟨q (⌈M⌉₊ + 1), rfl⟩
  have h2 := hsum (⌈M⌉₊ + 1)
  have h3 := Nat.le_ceil M
  push_cast at h2
  linarith

/-- Pseudocompactness of a Tychonoff space gives Hausdorffness. -/
private lemma t2Space_of_pseudocompact {Y : Type*} [TopologicalSpace Y]
    (hY : IsPseudocompactSpace Y) : T2Space Y := by
  obtain ⟨ht, -⟩ := hY
  obtain ⟨h1, h2⟩ := isTychonoff_iff.1 ht
  have := h1
  have := h2
  infer_instance

/-- If `X` and `Y` are pseudocompact and `Y` is sequential, every continuous `f : X × Y → ℝ` is bounded
above. -/
private lemma bddAbove_of_pseudocompact_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SequentialSpace Y] (hX : IsPseudocompactSpace X) (hY : IsPseudocompactSpace Y)
    (f : X × Y → ℝ) (hf : Continuous f) : BddAbove (Set.range f) := by
  have := t2Space_of_pseudocompact hY
  by_contra hnot
  rw [not_bddAbove_iff] at hnot
  have hp : ∀ n : ℕ, ∃ w : X × Y, 3 * (n : ℝ) < f w := fun n => by
    obtain ⟨_, ⟨w, rfl⟩, hw⟩ := hnot (3 * (n : ℝ))
    exact ⟨w, hw⟩
  choose p hp using hp
  have hVo : ∀ n : ℕ, IsOpen (f ⁻¹' Set.Ioo (f (p n) - 1) (f (p n) + 1)) :=
    fun n => isOpen_Ioo.preimage hf
  have hpV : ∀ n : ℕ, p n ∈ f ⁻¹' Set.Ioo (f (p n) - 1) (f (p n) + 1) :=
    fun n => Set.mem_preimage.2 (Set.mem_Ioo.2 ⟨by linarith, by linarith⟩)
  choose U W hU hW hpU hpW hsub using
    fun n : ℕ => isOpen_prod_iff.1 (hVo n) (p n).1 (p n).2 (hpV n)
  have hUne : ∀ n, (U n).Nonempty := fun n => ⟨(p n).1, hpU n⟩
  have hWne : ∀ n, (W n).Nonempty := fun n => ⟨(p n).2, hpW n⟩
  have hlfbox : LFOn (univ : Set ℕ) (fun n => U n ×ˢ W n) := by
    intro z
    refine ⟨f ⁻¹' Set.Ioo (f z - 1) (f z + 1), isOpen_Ioo.preimage hf,
      Set.mem_preimage.2 (Set.mem_Ioo.2 ⟨by linarith, by linarith⟩), ?_⟩
    refine (Set.finite_Iio ⌈(f z + 2) / 3⌉₊).subset ?_
    rintro n ⟨-, w, hwN, hwB⟩
    obtain ⟨h3, h4⟩ := Set.mem_Ioo.1 (Set.mem_preimage.1 hwN)
    obtain ⟨h1, _⟩ := Set.mem_Ioo.1 (Set.mem_preimage.1 (hsub n hwB))
    have h5 := hp n
    exact Set.mem_Iio.2 (Nat.lt_ceil.2 (by linarith))
  obtain ⟨S0, hS0, hcase⟩ := box_lemma U W hlfbox
  rcases hcase with h | h
  · exact (not_lfOn_of_pseudocompact hX U hU hUne S0 hS0 h).elim
  · exact (not_lfOn_of_pseudocompact hY W hW hWne S0 hS0 h).elim

/-- Engelking 3.10.28. The Cartesian product of a pseudocompact space `X` and a pseudocompact sequential
space `Y` is pseudocompact. -/
theorem isPseudocompactSpace_prod' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsPseudocompactSpace X) (hY : IsPseudocompactSpace Y) (hYseq : IsSequentialSpace Y) :
    IsPseudocompactSpace (X × Y) := by
  have : SequentialSpace Y := isSequentialSpace_iff.1 hYseq
  refine ⟨?_, fun f hf => ?_⟩
  · obtain ⟨hX1, hX2⟩ := isTychonoff_iff.1 hX.1
    obtain ⟨hY1, hY2⟩ := isTychonoff_iff.1 hY.1
    have := hX1
    have := hX2
    have := hY1
    have := hY2
    exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  · have hbdd := bddAbove_of_pseudocompact_prod hX hY f hf
    have hbdd' := bddAbove_of_pseudocompact_prod hX hY (fun z => -f z) hf.neg
    refine isBoundedFunction_iff.2 ⟨hbdd, ?_⟩
    obtain ⟨M, hM⟩ := hbdd'
    refine ⟨-M, ?_⟩
    rintro _ ⟨z, rfl⟩
    have hz : -f z ≤ M := hM ⟨z, rfl⟩
    linarith

end Engelking

end I3_10_28

section I3_10_30

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.30. Every sequentially compact space is countably compact. -/
theorem isCountablyCompactSpace_of_isSequentiallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsSequentiallyCompactSpace X) : IsCountablyCompactSpace X := by
  -- By 3.10.3, condition (i) is equivalent to (v): every countably infinite set has an accumulation point.
  have : T2Space X := h.1
  refine (tfae_isCountablyCompactSpace (X := X)).out 1 5 |>.2 ?_
  intro A _ hA
  -- Take a sequence of pairwise distinct points of `A`.
  let e : ℕ ↪ A := Set.Infinite.natEmbedding A hA
  let u : ℕ → X := fun n => (e n : X)
  have hu : ∀ n, u n ∈ A := fun n => (e n).2
  have hinj : Function.Injective u := fun m n hmn => e.injective (Subtype.ext hmn)
  -- A convergent subsequence converges to a point which is an accumulation point of `A`.
  obtain ⟨a, -, φ, hφ, hlim⟩ := h.2.isSeqCompact_univ (x := u) (fun n => mem_univ _)
  refine ⟨a, mem_derived_iff_forall_isNbhd.2 ?_⟩
  intro U hU
  by_contra hcon
  -- Otherwise every point of `U ∩ A` is `a`.
  have hall : ∀ y ∈ U ∩ A, y = a := fun y hy => by
    by_contra hne
    exact hcon ⟨y, hy, hne⟩
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hlim hU.mem_nhds)
  have h1 : u (φ N) = a := hall _ ⟨hN N le_rfl, hu _⟩
  have h2 : u (φ (N + 1)) = a := hall _ ⟨hN (N + 1) (by omega), hu _⟩
  have := hinj (h1.trans h2.symm)
  exact absurd (hφ (Nat.lt_succ_self N)) (by rw [this]; exact lt_irrefl _)

end Engelking

end I3_10_30

section I3_10_31

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.31. In the class of sequential spaces, sequential compactness and countable
compactness are equivalent. -/
theorem isSequentiallyCompactSpace_iff_isCountablyCompactSpace_of_isSequentialSpace
    {X : Type u} [TopologicalSpace X] (hX : IsSequentialSpace X) :
    IsSequentiallyCompactSpace X ↔ IsCountablyCompactSpace X := by
  -- Sequential compactness always gives countable compactness (3.10.30).
  -- Conversely, a countably compact sequential space is sequentially compact.
  have hs : SequentialSpace X := isSequentialSpace_iff.1 hX
  constructor
  · exact fun h => h.isCountablyCompactSpace
  · intro h
    obtain ⟨h2, hc⟩ := isCountablyCompactSpace_iff.1 h
    exact isSequentiallyCompactSpace_iff.2 ⟨h2, inferInstance⟩

/-- Engelking 3.10.31. In the class of first-countable spaces, sequential compactness and countable
compactness are equivalent. -/
theorem isSequentiallyCompactSpace_iff_isCountablyCompactSpace_of_firstCountable
    {X : Type u} [TopologicalSpace X] (hX : FirstCountable X) :
    IsSequentiallyCompactSpace X ↔ IsCountablyCompactSpace X := by
  -- A first-countable space is sequential, so the previous statement applies.
  have hfc : FirstCountableTopology X := firstCountable_iff.1 hX
  exact isSequentiallyCompactSpace_iff_isCountablyCompactSpace_of_isSequentialSpace
    (isSequentialSpace_iff.2 inferInstance)

end Engelking

end I3_10_31

section I3_10_32

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.32. The continuous image of a sequentially compact space under a surjective continuous map
into a Hausdorff space is sequentially compact. -/
theorem isSequentiallyCompactSpace_of_continuous_surjection {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space Y] (hX : IsSequentiallyCompactSpace X) (f : X → Y) (hf : Continuous f)
    (hsurj : Function.Surjective f) : IsSequentiallyCompactSpace Y := by
  have : SeqCompactSpace X := hX.2
  refine ⟨inferInstance, (seqCompactSpace_iff Y).2 ?_⟩
  -- The image of the whole (sequentially compact) space under the continuous map is all of `Y`.
  have hr : IsSeqCompact (Set.range f) := IsSeqCompact.range hf.seqContinuous
  rwa [hsurj.range_eq] at hr

end Engelking

end I3_10_32

section I3_10_33

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.33. A closed subspace of a sequentially compact space is sequentially compact. -/
theorem isSequentiallyCompactSpace_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsSequentiallyCompactSpace X) (M : Set X) (hM : IsClosed M) :
    IsSequentiallyCompactSpace M := by
  -- A sequence in the closed set `M` is a sequence in `X`; a subsequence converges to some `a`
  -- in `X`, and `a` lies in `M` because `M` is closed.
  obtain ⟨_, hsc⟩ := isSequentiallyCompactSpace_iff.1 hX
  refine isSequentiallyCompactSpace_iff.2 ⟨inferInstance, ⟨?_⟩⟩
  intro x _
  obtain ⟨a, -, φ, hφ, hlim⟩ := hsc.isSeqCompact_univ (x := fun n => (x n : X)) (fun n => mem_univ _)
  have ha : a ∈ M := hM.mem_of_tendsto hlim (Filter.Eventually.of_forall fun n => (x (φ n)).2)
  exact ⟨⟨a, ha⟩, mem_univ _, φ, hφ, tendsto_subtype_rng.2 hlim⟩

end Engelking

end I3_10_33

section I3_10_34

open Set Topology Filter
namespace Engelking

universe u

/-- A space is sequentially compact as soon as every sequence has a convergent subsequence. -/
private lemma seqCompactSpace_of_subseq {Y : Type*} [TopologicalSpace Y]
    (h : ∀ x : ℕ → Y, ∃ a : Y, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 a)) :
    SeqCompactSpace Y :=
  ⟨fun x _ => by
    obtain ⟨a, φ, hφ, ht⟩ := h x
    exact ⟨a, mem_univ _, φ, hφ, ht⟩⟩

/-- Transport of a sigma point along an equality of indices. -/
private lemma sigma_mk_cast_eq {S : Type u} {X : S → Type u} {t s : S} (h : t = s) (y : X t) :
    (⟨s, h ▸ y⟩ : Σ s, X s) = ⟨t, y⟩ := by
  subst h
  rfl

/-- Engelking 3.10.34. A topological sum of a family of nonempty spaces is sequentially compact
exactly when every summand is sequentially compact and the index set is finite. -/
theorem isSequentiallyCompactSpace_sigma_iff {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s)) :
    IsSequentiallyCompactSpace (Σ s, X s) ↔
      (∀ s, IsSequentiallyCompactSpace (X s)) ∧ Finite S := by
  simp only [isSequentiallyCompactSpace_iff]
  constructor
  · rintro ⟨hT2, hSC⟩
    have : T2Space (Σ s, X s) := hT2
    have hsum : ∀ s, T2Space (X s) ∧ SeqCompactSpace (X s) := by
      intro s
      refine ⟨(Topology.IsEmbedding.sigmaMk (i := s)).t2Space, ?_⟩
      refine seqCompactSpace_of_subseq fun x => ?_
      obtain ⟨a, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq (X := Σ s, X s)
        (fun n => (⟨s, x n⟩ : Σ s, X s))
      have ha : a ∈ Set.range (Sigma.mk s : X s → Σ s, X s) :=
        (isClosed_range_sigmaMk (i := s)).mem_of_tendsto ht
          (Eventually.of_forall fun n => Set.mem_range_self (x (φ n)))
      obtain ⟨y, rfl⟩ := ha
      exact ⟨y, φ, hφ, (Topology.IsEmbedding.sigmaMk (i := s)).tendsto_nhds_iff.mpr ht⟩
    refine ⟨fun s => ⟨(hsum s).1, (hsum s).2⟩, ?_⟩
    by_contra hS
    rw [not_finite_iff_infinite] at hS
    let e : ℕ ↪ S := Infinite.natEmbedding S
    let x : ℕ → Σ s, X s := fun n => ⟨e n, (hne (e n)).some⟩
    obtain ⟨a, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq (X := Σ s, X s) x
    have hopen : IsOpen (Set.range (Sigma.mk a.1 : X a.1 → Σ s, X s)) :=
      isOpen_range_sigmaMk (i := a.1)
    have hev : ∀ᶠ n in atTop, x (φ n) ∈ Set.range (Sigma.mk a.1 : X a.1 → Σ s, X s) :=
      ht.eventually (hopen.mem_nhds ⟨a.2, rfl⟩)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    obtain ⟨y0, hy0⟩ := hN N le_rfl
    obtain ⟨y1, hy1⟩ := hN (N + 1) (Nat.le_succ N)
    have h0 : e (φ N) = a.1 := (congrArg Sigma.fst hy0).symm
    have h1 : e (φ (N + 1)) = a.1 := (congrArg Sigma.fst hy1).symm
    have hinj : φ N = φ (N + 1) := e.injective (h0.trans h1.symm)
    have := hφ.injective hinj
    omega
  · rintro ⟨hs, hfin⟩
    have hT2 : ∀ s, T2Space (X s) := fun s => (hs s).1
    have hSC : ∀ s, SeqCompactSpace (X s) := fun s => (hs s).2
    have : ∀ s, T2Space (X s) := hT2
    refine ⟨inferInstance, seqCompactSpace_of_subseq fun f => ?_⟩
    obtain ⟨s, hfib⟩ := Finite.exists_infinite_fiber (fun n => (f n).1)
    let p : ℕ → Prop := fun n => (f n).1 = s
    have hp : (Set.ofPred p).Infinite := Set.infinite_coe_iff.mp hfib
    have hmem : ∀ n, (f (Nat.nth p n)).1 = s := fun n => Nat.nth_mem_of_infinite hp n
    have hfe : ∀ n, ∃ y : X s, f (Nat.nth p n) = ⟨s, y⟩ := fun n =>
      ⟨_, (sigma_mk_cast_eq (hmem n) (f (Nat.nth p n)).2).symm⟩
    choose v hv using hfe
    have := hSC s
    obtain ⟨a, ψ, hψ, ht⟩ := SeqCompactSpace.tendsto_subseq (X := X s) v
    refine ⟨⟨s, a⟩, Nat.nth p ∘ ψ, (Nat.nth_strictMono hp).comp hψ, ?_⟩
    have key : Tendsto (fun n => (⟨s, v (ψ n)⟩ : Σ s, X s)) atTop (𝓝 ⟨s, a⟩) :=
      ((continuous_sigmaMk (i := s)).tendsto a).comp ht
    exact key.congr fun n => (hv (ψ n)).symm

end Engelking

end I3_10_34

section I3_10_36

open Set Topology Filter
namespace Engelking

universe u v

/-- Helper: the product of a countably compact space and a sequentially compact space is countably
compact, in the form of cluster points of sequences. Given a sequence `z`, a subsequence of its
second coordinates converges; along it, the first coordinates have a cluster point, and the pair of
these is a cluster point of the subsequence of `z`. -/
private theorem isCountablyCompact_univ_prod_of_seqCompact {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : CountablyCompactSpace X) (hY : SeqCompactSpace Y) :
    IsCountablyCompact (univ : Set (X × Y)) := by
  rw [isCountablyCompact_iff_seq_clusterPt]
  intro z _
  obtain ⟨a, φ, hφ, hyφ⟩ := SeqCompactSpace.tendsto_subseq (fun n => (z n).2)
  obtain ⟨b, -, hb⟩ := hX.isCountablyCompact_univ.seq_clusterPt (fun n => (z (φ n)).1)
    (Eventually.of_forall fun _ => mem_univ _)
  refine ⟨(b, a), mem_univ _, ?_⟩
  refine MapClusterPt.of_comp (φ := φ) hφ.tendsto_atTop ?_
  rw [mapClusterPt_iff_frequently]
  intro s hs
  rw [nhds_prod_eq, mem_prod_iff] at hs
  obtain ⟨u, hu, v, hv, huvs⟩ := hs
  have h1 : ∃ᶠ n in atTop, (z (φ n)).1 ∈ u := mapClusterPt_iff_frequently.1 hb u hu
  have h2 : ∀ᶠ n in atTop, (z (φ n)).2 ∈ v := hyφ hv
  exact (h1.and_eventually h2).mono fun n hn => huvs (show z (φ n) ∈ u ×ˢ v from hn)

/-- Engelking 3.10.36. The Cartesian product `X × Y` of a countably compact space `X` and a sequentially
compact space `Y` is countably compact. -/
theorem isCountablyCompactSpace_prod_of_countablyCompact_of_sequentiallyCompact
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : IsSequentiallyCompactSpace Y) :
    IsCountablyCompactSpace (X × Y) := by
  obtain ⟨hX2, hXc⟩ := isCountablyCompactSpace_iff.1 hX
  obtain ⟨hY2, hYs⟩ := isSequentiallyCompactSpace_iff.1 hY
  refine isCountablyCompactSpace_iff.2 ⟨?_, ⟨isCountablyCompact_univ_prod_of_seqCompact hXc hYs⟩⟩
  have := hX2
  have := hY2
  infer_instance

end Engelking

end I3_10_36

section I3_10_37

open Set Topology

namespace Engelking

universe u

/-- A continuous real function on `X × Y` is bounded above, when `X` is pseudocompact and `Y` is
sequentially compact. Suppose not: pick points with large values, extract a convergent subsequence
of their `Y`-coordinates, and restrict to `X × K` for the compact set `K` formed by the limit and
the subsequence; by 3.10.27 the restriction is bounded, a contradiction. -/
private theorem bddAbove_range_of_isPseudocompact_prod {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsPseudocompactSpace X) (hY : IsSequentiallyCompactSpace Y)
    {f : X × Y → ℝ} (hf : Continuous f) : BddAbove (range f) := by
  by_contra hns
  have hun : ∀ n : ℕ, ∃ p : X × Y, (n : ℝ) < f p := by
    intro n
    obtain ⟨y, ⟨p, rfl⟩, hy⟩ := not_bddAbove_iff.1 hns (n : ℝ)
    exact ⟨p, hy⟩
  choose z hz using hun
  have hseq : SeqCompactSpace Y := hY.2
  have : T2Space Y := hY.1
  obtain ⟨a, φ, hφ, hconv⟩ := SeqCompactSpace.tendsto_subseq (fun n => (z n).2)
  set K : Set Y := insert a (range ((fun n => (z n).2) ∘ φ)) with hKdef
  have hK : IsCompact K := hconv.isCompact_insert_range
  have hKc : IsCompactSpace K := isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hK⟩
  have hPX := isPseudocompactSpace_prod_of_isPseudocompactSpace_of_isCompactSpace hX hKc
  have hg : Continuous fun p : X × K => f (p.1, p.2.val) :=
    hf.comp (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))
  obtain ⟨C, hC⟩ := (isBoundedFunction_iff.1 (hPX.2 _ hg)).1
  obtain ⟨m, hm⟩ := exists_nat_gt C
  have hmono : m ≤ φ m := hφ.id_le m
  have hmem : (z (φ m)).2 ∈ K := Set.mem_insert_of_mem _ ⟨m, rfl⟩
  have key : f ((z (φ m)).1, (z (φ m)).2) ≤ C := hC ⟨((z (φ m)).1, ⟨(z (φ m)).2, hmem⟩), rfl⟩
  have hval : ((φ m : ℕ) : ℝ) < f (z (φ m)) := hz (φ m)
  have hcast : (m : ℝ) ≤ ((φ m : ℕ) : ℝ) := by exact_mod_cast hmono
  linarith

/-- Engelking 3.10.37. The product of a pseudocompact space with a sequentially compact Tychonoff
space is pseudocompact. -/
theorem isPseudocompactSpace_prod_of_isPseudocompactSpace_of_isSequentiallyCompactSpace
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsPseudocompactSpace X) (hY : IsSequentiallyCompactSpace Y) (hYT : IsTychonoff Y) :
    IsPseudocompactSpace (X × Y) := by
  refine ⟨?_, ?_⟩
  · have := isTychonoff_iff_t35Space.1 hX.1
    have := isTychonoff_iff_t35Space.1 hYT
    exact isTychonoff_iff_t35Space.2 inferInstance
  · intro f hf
    have hup := bddAbove_range_of_isPseudocompact_prod hX hY hf
    obtain ⟨C, hC⟩ := bddAbove_range_of_isPseudocompact_prod hX hY hf.neg
    refine isBoundedFunction_iff.2 ⟨hup, -C, ?_⟩
    rintro _ ⟨p, rfl⟩
    have : -f p ≤ C := hC ⟨p, rfl⟩
    linarith

end Engelking

end I3_10_37

section I3_10_4

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.4. A closed subspace of a countably compact space is countably compact
(a consequence of Theorem 3.10.2). -/
theorem isCountablyCompactSpace_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsCountablyCompactSpace X) (M : Set X) (hM : IsClosed M) :
    IsCountablyCompactSpace M := by
  -- Work with the characterization (iii) of Theorem 3.10.2: decreasing sequences of
  -- non-empty closed sets have non-empty intersection.
  have : T2Space X := hX.1
  have h3X := (tfae_countablyCompact_closed_fip_decreasing (X := X)).out 1 3
  have h3M := (tfae_countablyCompact_closed_fip_decreasing (X := M)).out 3 1
  refine h3M.1 ?_
  intro F hFcl hFne hFdec
  -- Images in X of the closed subsets of M are closed in X, since M is closed in X.
  have hXcl : ∀ n, IsClosed (Subtype.val '' F n) := fun n =>
    hM.isClosedEmbedding_subtypeVal.isClosedMap (F n) (hFcl n)
  have hXne : ∀ n, (Subtype.val '' F n).Nonempty := fun n => (hFne n).image _
  have hXdec : ∀ n, Subtype.val '' F (n + 1) ⊆ Subtype.val '' F n := fun n =>
    Set.image_mono (hFdec n)
  obtain ⟨x, hx⟩ := h3X.1 hX _ hXcl hXne hXdec
  obtain ⟨y, hy0, hyx⟩ := Set.mem_iInter.1 hx 0
  refine ⟨y, Set.mem_iInter.2 fun n => ?_⟩
  obtain ⟨z, hz, hzx⟩ := Set.mem_iInter.1 hx n
  have hzy : z = y := Subtype.ext (hzx.trans hyx.symm)
  rwa [hzy] at hz

end Engelking

end I3_10_4

section I3_10_8

open Set Topology
namespace Engelking

universe u v

/-- A countably compact sum has countably compact summands: each summand is a closed (indeed clopen)
copy of `X s` inside the sum, and closed subspaces of countably compact spaces are countably compact. -/
private lemma countablyCompact_summand {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (h : CountablyCompactSpace (Σ s, X s)) (s : S) :
    CountablyCompactSpace (X s) := by
  have := h
  refine isCountablyCompact_univ_iff.mp ?_
  refine (Topology.IsEmbedding.sigmaMk (i := s)).isCountablyCompact_iff.mpr ?_
  rw [Set.image_univ]
  exact (isClosed_range_sigmaMk (i := s)).isCountablyCompact

/-- A countably compact sum has only finitely many summands: otherwise choose infinitely many distinct
summands and one point in each; the resulting sequence has no cluster point, since a neighbourhood
of any point meets only one term of the sequence. -/
private lemma finite_index_of_countablyCompact_sum {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s))
    (h : CountablyCompactSpace (Σ s, X s)) : Finite S := by
  by_contra hS
  rw [not_finite_iff_infinite] at hS
  let e : ℕ ↪ S := Infinite.natEmbedding S
  let x : ℕ → Σ s, X s := fun n => ⟨e n, (hne (e n)).some⟩
  have hx : ∀ᶠ n in Filter.atTop, x n ∈ (univ : Set (Σ s, X s)) :=
    Filter.Eventually.of_forall fun _ => mem_univ _
  obtain ⟨a, -, ha⟩ :=
    (isCountablyCompact_univ_iff.mpr h).seq_clusterPt x hx
  have hnhds : Set.range (Sigma.mk a.1 : X a.1 → Σ s, X s) ∈ 𝓝 a :=
    (isOpen_range_sigmaMk (i := a.1)).mem_nhds ⟨a.2, rfl⟩
  have hfreq := mapClusterPt_iff_frequently.mp ha _ hnhds
  rw [Filter.frequently_atTop] at hfreq
  obtain ⟨n0, -, hn0⟩ := hfreq 0
  obtain ⟨n1, hn1, hn1'⟩ := hfreq (n0 + 1)
  obtain ⟨y0, hy0⟩ := hn0
  obtain ⟨y1, hy1⟩ := hn1'
  have h0 : a.1 = e n0 := congrArg Sigma.fst hy0
  have h1 : a.1 = e n1 := congrArg Sigma.fst hy1
  have hinj : n0 = n1 := e.injective (h0.symm.trans h1)
  omega

/-- Engelking 3.10.8. Let `X_s` be non-empty spaces indexed by `s ∈ S`. The topological sum
`⊕_{s∈S} X_s` (Mathlib's `Sigma` type, with the sum topology, glossary 2.2) is countably compact
if and only if every summand is countably compact and the index set `S` is finite. -/
theorem isCountablyCompactSpace_sigma_iff {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s)) :
    IsCountablyCompactSpace (Σ s, X s) ↔ (∀ s, IsCountablyCompactSpace (X s)) ∧ Finite S := by
  simp only [isCountablyCompactSpace_iff]
  constructor
  · rintro ⟨hT2, hcc⟩
    have := hT2
    exact ⟨fun s => ⟨(Topology.IsEmbedding.sigmaMk (i := s)).t2Space,
      countablyCompact_summand hcc s⟩, finite_index_of_countablyCompact_sum hne hcc⟩
  · rintro ⟨hs, hfin⟩
    have : ∀ s, T2Space (X s) := fun s => (hs s).1
    have : Finite S := hfin
    have hcov : IsCountablyCompact (⋃ s, Set.range (Sigma.mk s : X s → Σ s, X s)) :=
      isCountablyCompact_iUnion fun s => by
        rw [← Set.image_univ]
        exact (hs s).2.isCountablyCompact_univ.image continuous_sigmaMk
    have hu : (univ : Set (Σ s, X s)) = ⋃ s, Set.range (Sigma.mk s : X s → Σ s, X s) := by
      ext ⟨s, y⟩
      simp
    refine ⟨inferInstance, isCountablyCompact_univ_iff.mp ?_⟩
    rw [hu]
    exact hcov

end Engelking

end I3_10_8

section I3_10_D_pseudocompact_attains_bounds

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.D.pseudocompact-attains-bounds. For a nonempty space `X`, the condition that every
continuous real-valued function on `X` is bounded is equivalent to the condition that every such
function attains its bounds, i.e. has a point where it is smallest and a point where it is largest.
The hypothesis `Nonempty X` is the obvious one (D7): for the empty space "attains its bounds" has no
content, and the equivalence would fail there. -/
theorem forall_continuous_isBoundedFunction_iff_forall_attainsBounds
    {X : Type u} [TopologicalSpace X] [Nonempty X] :
    (∀ f : X → ℝ, Continuous f → IsBoundedFunction f) ↔
      (∀ f : X → ℝ, Continuous f → ∃ a b : X, ∀ x : X, f b ≤ f x ∧ f x ≤ f a) := by
  constructor
  · intro h f hf
    -- Every continuous real function is bounded, so the glossary's maximum lemma applies to `f` and `-f`.
    have hbd : ∀ g : X → ℝ, Continuous g → BddAbove (Set.range g) := fun g hg =>
      (isBoundedFunction_iff.1 (h g hg)).1
    obtain ⟨a, ha⟩ := exists_max_of_bddAbove hbd hf
    obtain ⟨b, hb⟩ := exists_max_of_bddAbove hbd hf.neg
    refine ⟨a, b, fun x => ⟨?_, ha x⟩⟩
    have h1 : -f x ≤ -f b := hb x
    linarith
  · intro h f hf
    obtain ⟨a, b, hab⟩ := h f hf
    rw [isBoundedFunction_iff]
    constructor
    · exact ⟨f a, by rintro _ ⟨x, rfl⟩; exact (hab x).2⟩
    · exact ⟨f b, by rintro _ ⟨x, rfl⟩; exact (hab x).1⟩

end Engelking

end I3_10_D_pseudocompact_attains_bounds
