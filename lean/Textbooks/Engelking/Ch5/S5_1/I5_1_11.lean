import Engelking.Glossary.Ch5
import Engelking.Ch4.S4_4.I4_4_12
import Engelking.Ch5.S5_1.I5_1_6
import Engelking.Ch5.S5_1.I5_1_10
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
