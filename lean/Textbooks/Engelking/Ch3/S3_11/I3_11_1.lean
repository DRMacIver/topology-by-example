import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- A compact space (Hausdorff and quasi-compact) is Tychonoff: it is normal, hence `T_{3½}`. -/
private lemma isTychonoff_of_isCompact_aux {X : Type u} [TopologicalSpace X] (h : IsCompactSpace X) :
    IsTychonoff X := by
  obtain ⟨h2, h3⟩ := h
  have : T2Space X := h2
  have : CompactSpace X := h3
  rw [isTychonoff_iff_t35Space]
  infer_instance

/-- A compact space is pseudocompact: it is Tychonoff, and every continuous real function has compact,
hence bounded, range. -/
private lemma isPseudocompactSpace_of_isCompact_aux {X : Type u} [TopologicalSpace X]
    (h : IsCompactSpace X) : IsPseudocompactSpace X := by
  have hT := isTychonoff_of_isCompact_aux h
  obtain ⟨h2, h3⟩ := h
  have : CompactSpace X := h3
  refine ⟨hT, fun f hf => ?_⟩
  exact isBoundedFunction_iff.2 ⟨(isCompact_range hf).bddAbove, (isCompact_range hf).bddBelow⟩

/-- A compact space is realcompact: it is Tychonoff, and the image of `X` under any map satisfying (RC1)
is compact, hence closed in the Hausdorff target, so it cannot be dense and non-closed. -/
private lemma isRealcompactSpace_of_isCompact_aux {X : Type u} [TopologicalSpace X] (h : IsCompactSpace X) :
    IsRealcompactSpace X := by
  classical
  have hTych := isTychonoff_of_isCompact_aux h
  obtain ⟨h2, h3⟩ := h
  have : T2Space X := h2
  have : CompactSpace X := h3
  refine ⟨hTych, ?_⟩
  rintro ⟨Y, τ, r, hY, ⟨hemb, hne, hdense⟩, _⟩
  let : TopologicalSpace Y := τ
  have : T2Space Y := by
    have := (isTychonoff_iff_t35Space (X := Y)).mp hY
    infer_instance
  have hcpt : IsCompact (range r) := isCompact_range hemb.continuous
  have hclosed : IsClosed (range r) := hcpt.isClosed
  exact hne (hclosed.closure_eq).symm

/-- Engelking 3.11.1. A topological space is compact exactly when it is both pseudocompact and
realcompact. -/
theorem isCompactSpace_iff_isPseudocompactSpace_and_isRealcompactSpace {X : Type u} [TopologicalSpace X] :
    IsCompactSpace X ↔ IsPseudocompactSpace X ∧ IsRealcompactSpace X := by
  constructor
  · intro h
    exact ⟨isPseudocompactSpace_of_isCompact_aux h, isRealcompactSpace_of_isCompact_aux h⟩
  · rintro ⟨hps, hreal⟩
    -- Work with the Stone-Čech compactification `βX` of the Tychonoff space `X`.
    have hX : IsTychonoff X := hreal.isTychonoff
    have : T35Space X := (isTychonoff_iff_t35Space).mp hX
    have hY : IsTychonoff (StoneCech X) := by
      rw [isTychonoff_iff_t35Space]
      infer_instance
    by_contra hnc
    -- The pair `(βX, unit)` satisfies (RC1): `X` is dense in `βX`, and not all of `βX`, since
    -- otherwise `X` would be homeomorphic to the compact space `βX`.
    have hne : range (stoneCechUnit : X → StoneCech X) ≠ univ := by
      intro heq
      have hcompX : CompactSpace X := by
        have hc : IsCompact (univ : Set X) := by
          rw [isEmbedding_stoneCechUnit.isCompact_iff, image_univ, heq]
          exact isCompact_univ
        exact isCompact_univ_iff.mp hc
      exact hnc (show T2Space X ∧ CompactSpace X from ⟨inferInstance, hcompX⟩)
    have hRC1 : IsRC1 (stoneCechUnit : X → StoneCech X) := by
      refine ⟨isEmbedding_stoneCechUnit, ?_, denseRange_stoneCechUnit.closure_range⟩
      intro heq
      apply hne
      rw [denseRange_stoneCechUnit.closure_range] at heq
      exact heq
    -- Realcompactness rules out (RC1) together with (RC2) for `βX`, so (RC2) fails.
    have hnRC2 : ¬ IsRC2 (stoneCechUnit : X → StoneCech X) :=
      fun h => hreal.2 ⟨StoneCech X, inferInstance, stoneCechUnit, hY, hRC1, h⟩
    -- Hence some continuous `f : X → ℝ` has no continuous extension over `βX`.
    obtain ⟨f, hf, hnext⟩ : ∃ f : X → ℝ, Continuous f ∧
        ¬ ∃ g : StoneCech X → ℝ, Continuous g ∧ g ∘ stoneCechUnit = f := by
      by_contra hcon
      exact hnRC2 (fun f hf => by_contra fun hne' => hcon ⟨f, hf, hne'⟩)
    -- Pseudocompactness makes `f` bounded, and a bounded `f` extends over `βX` (into a compact interval).
    obtain ⟨⟨B, hB⟩, ⟨A, hA⟩⟩ := isBoundedFunction_iff.1 (hps.2 f hf)
    have hmem : ∀ x, f x ∈ Icc A B := fun x => ⟨hA ⟨x, rfl⟩, hB ⟨x, rfl⟩⟩
    have : CompactSpace (Icc A B) := isCompact_iff_compactSpace.mp isCompact_Icc
    have hF : Continuous fun x => (⟨f x, hmem x⟩ : Icc A B) := hf.subtype_mk (fun x => hmem x)
    have hG := continuous_stoneCechExtend hF
    exact hnext ⟨fun y => ((stoneCechExtend hF y : Icc A B) : ℝ), continuous_subtype_val.comp hG, by
      funext x
      exact congrArg Subtype.val (congrFun (stoneCechExtend_extends hF) x)⟩

end Engelking
