import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_11
import Engelking.Ch5.S5_1.I5_1_13
import Engelking.Ch5.S5_1.I5_1_15
import Engelking.Ch5.S5_1.I5_1_16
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
