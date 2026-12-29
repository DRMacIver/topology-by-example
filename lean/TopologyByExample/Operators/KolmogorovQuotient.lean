/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SmallClasses
import Mathlib.Tactic.TypeStar

/-!
# Kolmogorov quotient, indiscrete doubling, and single-point indiscrete blow-up

The Kolmogorov (or $T_0$) quotient `SeparationQuotient X` identifies topologically indistinguishable
points of a space `X`. Its quotient map `SeparationQuotient.mk : X → SeparationQuotient X` is a
surjective open, closed, inducing map, and admits a continuous right-inverse embedding `mkSection`.
Consequently, every property determined by the lattice of open sets (forty of the main properties
studied in this library) holds in `SeparationQuotient X` if and only if it holds in `X`.

Two canonical non-$T_0$ constructions invert the Kolmogorov quotient up to homeomorphism of
separation quotients:

* `TopologyByExample.IndiscreteDouble X`: the product of `X` with the two-point indiscrete space
  `WithTopology Bool ⊤`. Every nonempty space `X` maps to a non-$T_0$, limit-point-compact space
  whose Kolmogorov quotient is homeomorphic to `SeparationQuotient X`.
* `TopologyByExample.SinglePointBlowUp X`: duplicates a single point of a nonempty space `X` into
  an indiscrete pair (and is empty when `X` is empty). It destroys $T_0$ while preserving and
  reflecting all Kolmogorov-invariant properties, anticompactness, limit-point compactness,
  countable dispersion sets, and the cardinality properties.

## Main statements

* `TopologyByExample.KolmogorovQuotient.*`: preservation and reflection of the forty
  Kolmogorov-invariant properties and transfer theorems for separation, cardinality, and
  disconnectedness properties.
* `TopologyByExample.separationQuotientProdIndiscreteEquiv`:
  `SeparationQuotient (X × Y) ≃ₜ SeparationQuotient X` for any nonempty indiscrete space `Y`.
* `TopologyByExample.IndiscreteDouble.*`: transfers for `IndiscreteDouble X`.
* `TopologyByExample.SinglePointBlowUp.*`: transfers for `SinglePointBlowUp X`.

This file was written by Gemini (Google's AI model) and refactored by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Cardinal

universe u v

namespace TopologyByExample

/-! ### Helper lemmas for `SeparationQuotient` -/

namespace KolmogorovQuotient

variable {X : Type u} [TopologicalSpace X]

/-- A section of `SeparationQuotient.mk`, defined unconditionally via `Function.surjInv`. -/
noncomputable def mkSection : SeparationQuotient X → X :=
  Function.surjInv SeparationQuotient.surjective_mk

@[simp]
theorem mk_mkSection (z : SeparationQuotient X) :
    SeparationQuotient.mk (mkSection z) = z :=
  Function.surjInv_eq SeparationQuotient.surjective_mk z

private theorem leftInverse_mkSection :
    LeftInverse SeparationQuotient.mk (mkSection (X := X)) :=
  mk_mkSection

theorem mkSection_injective : Function.Injective (mkSection (X := X)) :=
  leftInverse_mkSection.injective

/-- Any open set pulls back along `mkSection` to its image under `SeparationQuotient.mk`. -/
theorem preimage_mkSection_open {U : Set X} (hU : IsOpen U) :
    mkSection ⁻¹' U = SeparationQuotient.mk '' U := by
  conv_lhs => rw [← SeparationQuotient.preimage_image_mk_open hU]
  exact leftInverse_mkSection.preimage_preimage _

theorem isInducing_mkSection : IsInducing (mkSection (X := X)) := by
  rw [← SeparationQuotient.isInducing_mk.of_comp_iff, leftInverse_mkSection.comp_eq_id]
  exact .id

/-- The canonical section `mkSection` is continuous. -/
theorem continuous_mkSection : Continuous (mkSection (X := X)) :=
  isInducing_mkSection.continuous

/-- The canonical section `mkSection` is a topological embedding. -/
theorem isEmbedding_mkSection : IsEmbedding (mkSection (X := X)) :=
  ⟨isInducing_mkSection, mkSection_injective⟩

/-- A subset of `SeparationQuotient X` is compact iff its preimage in `X` is compact. -/
theorem isCompact_preimage_mk_iff {K : Set (SeparationQuotient X)} :
    IsCompact (SeparationQuotient.mk ⁻¹' K) ↔ IsCompact K := by
  rw [SeparationQuotient.isInducing_mk.isCompact_iff,
    image_preimage_eq _ SeparationQuotient.surjective_mk]

/-- A subset of `X` is compact iff its image in `SeparationQuotient X` is compact. -/
theorem isCompact_image_mk_iff {K : Set X} :
    IsCompact (SeparationQuotient.mk '' K) ↔ IsCompact K :=
  SeparationQuotient.isInducing_mk.isCompact_iff.symm

/-- Preimage of a preconnected set along `SeparationQuotient.mk` is preconnected. -/
theorem isPreconnected_preimage_mk {u : Set (SeparationQuotient X)} (hu : IsPreconnected u) :
    IsPreconnected (SeparationQuotient.mk ⁻¹' u) := by
  rwa [← SeparationQuotient.isInducing_mk.isPreconnected_image,
    image_preimage_eq _ SeparationQuotient.surjective_mk]

/-- Preimage along `SeparationQuotient.mk` preserves and reflects `LocallyFinite`. -/
theorem locallyFinite_preimage_mk_iff {ι : Type*} {f : ι → Set (SeparationQuotient X)} :
    LocallyFinite (fun i ↦ SeparationQuotient.mk ⁻¹' f i) ↔ LocallyFinite f := by
  constructor
  · intro hf
    simpa only [leftInverse_mkSection.preimage_preimage] using
      hf.preimage_continuous continuous_mkSection
  · exact fun hf ↦ hf.preimage_continuous SeparationQuotient.continuous_mk

/-- Image along `SeparationQuotient.mk` preserves `LocallyFinite` for families of open sets. -/
theorem locallyFinite_image_mk_of_open {ι : Type*} {f : ι → Set X}
    (hfo : ∀ i, IsOpen (f i)) (hf : LocallyFinite f) :
    LocallyFinite (fun i ↦ SeparationQuotient.mk '' f i) := by
  rw [← locallyFinite_preimage_mk_iff]
  simpa only [SeparationQuotient.preimage_image_mk_open (hfo _)] using hf

/-- Preimage along `SeparationQuotient.mk` preserves and reflects topological bases. -/
theorem isTopologicalBasis_preimage_mk_iff {B : Set (Set (SeparationQuotient X))} :
    IsTopologicalBasis ((fun s ↦ SeparationQuotient.mk ⁻¹' s) '' B) ↔ IsTopologicalBasis B := by
  constructor
  · intro hB
    simpa only [image_image, leftInverse_mkSection.preimage_preimage, image_id'] using
      isInducing_mkSection.isTopologicalBasis hB
  · exact SeparationQuotient.isInducing_mk.isTopologicalBasis

/-- A saturated subset of `SeparationQuotient X` corresponds to a saturated preimage in `X`. -/
theorem isSaturated_preimage_mk_iff {S : Set (SeparationQuotient X)} :
    IsSaturated (SeparationQuotient.mk ⁻¹' S) ↔ IsSaturated S := by
  constructor
  · intro hS
    change saturation S = S
    refine Subset.antisymm ?_ (subset_saturation S)
    intro z hz
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
    have hx : x ∈ saturation (SeparationQuotient.mk ⁻¹' S) := by
      rintro U ⟨hUo, hSU⟩
      have hSsub : S ⊆ SeparationQuotient.mk '' U := by
        intro w hw
        obtain ⟨y, rfl⟩ := SeparationQuotient.surjective_mk w
        exact ⟨y, hSU hw, rfl⟩
      have hmem : SeparationQuotient.mk x ∈ SeparationQuotient.mk '' U :=
        hz (SeparationQuotient.mk '' U) ⟨SeparationQuotient.isOpenMap_mk U hUo, hSsub⟩
      have : x ∈ SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' U) := hmem
      rwa [SeparationQuotient.preimage_image_mk_open hUo] at this
    rwa [hS] at hx
  · intro hS
    change saturation (SeparationQuotient.mk ⁻¹' S) = SeparationQuotient.mk ⁻¹' S
    refine Subset.antisymm ?_ (subset_saturation _)
    intro x hx
    have hmx : SeparationQuotient.mk x ∈ saturation S := by
      rintro U ⟨hUo, hSU⟩
      exact hx (SeparationQuotient.mk ⁻¹' U)
        ⟨hUo.preimage SeparationQuotient.continuous_mk, preimage_mono hSU⟩
    rwa [hS] at hmx

/-- Every saturated subset of `X` equals `mk ⁻¹' (mk '' S)`. -/
theorem preimage_image_mk_of_isSaturated {S : Set X} (hS : IsSaturated S) :
    SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' S) = S := by
  refine Subset.antisymm ?_ (subset_preimage_image _ _)
  rintro x ⟨y, hyS, hxy⟩
  rw [← hS]
  rintro U ⟨hUo, hSU⟩
  exact ((SeparationQuotient.mk_eq_mk.1 hxy).mem_open_iff hUo).1 (hSU hyS)

/-- A continuous map into `ℝ` lifts uniquely through `SeparationQuotient.mk`. -/
def liftReal (f : C(X, ℝ)) : C(SeparationQuotient X, ℝ) :=
  ⟨SeparationQuotient.lift f fun _ _ h ↦ (h.map f.continuous).eq,
    SeparationQuotient.continuous_lift f.continuous⟩

@[simp]
theorem liftReal_mk (f : C(X, ℝ)) (x : X) : liftReal f (SeparationQuotient.mk x) = f x := rfl

/-- `SeparationQuotient.mk` pulls back nowhere dense sets iff the target is nowhere dense. -/
theorem isNowhereDense_preimage_mk_iff {s : Set (SeparationQuotient X)} :
    IsNowhereDense (SeparationQuotient.mk ⁻¹' s) ↔ IsNowhereDense s := by
  simp only [IsNowhereDense, ← SeparationQuotient.preimage_mk_closure,
    ← SeparationQuotient.preimage_mk_interior, Set.preimage_eq_empty_iff,
    SeparationQuotient.range_mk, disjoint_univ]

/-- Every nowhere dense set in `X` has nowhere dense image in `SeparationQuotient X`. -/
theorem isNowhereDense_image_mk {s : Set X} (hs : IsNowhereDense s) :
    IsNowhereDense (SeparationQuotient.mk '' s) := by
  rw [← isNowhereDense_preimage_mk_iff, IsNowhereDense,
    ← SeparationQuotient.preimage_mk_closure, ← SeparationQuotient.image_mk_closure,
    SeparationQuotient.preimage_image_mk_closed isClosed_closure]
  exact hs

/-! ### The 40 Kolmogorov-invariant properties -/

/-- `SeparationQuotient X` is coherent iff `X` is coherent. -/
theorem coherentSpace_iff : CoherentSpace (SeparationQuotient X) ↔ CoherentSpace X := by
  constructor
  · intro h
    refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
    have heq₁ := preimage_image_mk_of_isSaturated hS₁
    have heq₂ := preimage_image_mk_of_isSaturated hS₂
    have hK₁' : IsCompact (SeparationQuotient.mk '' K₁) := isCompact_image_mk_iff.2 hK₁
    have hK₂' : IsCompact (SeparationQuotient.mk '' K₂) := isCompact_image_mk_iff.2 hK₂
    have hS₁' : IsSaturated (SeparationQuotient.mk '' K₁) :=
      isSaturated_preimage_mk_iff.1 (by rwa [heq₁])
    have hS₂' : IsSaturated (SeparationQuotient.mk '' K₂) :=
      isSaturated_preimage_mk_iff.1 (by rwa [heq₂])
    have hint := h.isCompact_inter _ _ hK₁' hS₁' hK₂' hS₂'
    have hpre : SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' K₁ ∩
        SeparationQuotient.mk '' K₂) = K₁ ∩ K₂ := by
      rw [preimage_inter, heq₁, heq₂]
    rw [← hpre]
    exact isCompact_preimage_mk_iff.2 hint
  · intro h
    refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
    have hint := h.isCompact_inter (SeparationQuotient.mk ⁻¹' K₁) (SeparationQuotient.mk ⁻¹' K₂)
      (isCompact_preimage_mk_iff.2 hK₁) (isSaturated_preimage_mk_iff.2 hS₁)
      (isCompact_preimage_mk_iff.2 hK₂) (isSaturated_preimage_mk_iff.2 hS₂)
    rw [← preimage_inter] at hint
    exact isCompact_preimage_mk_iff.1 hint

/-- `SeparationQuotient X` is compact iff `X` is compact. -/
theorem compactSpace_iff : CompactSpace (SeparationQuotient X) ↔ CompactSpace X := by
  rw [← isCompact_univ_iff, ← isCompact_univ_iff,
    (SeparationQuotient.isInducing_mk (X := X)).isCompact_iff, image_univ,
    SeparationQuotient.range_mk]

/-- `SeparationQuotient X` is completely normal iff `X` is completely normal. -/
theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (SeparationQuotient X) ↔ CompletelyNormalSpace X :=
  ⟨fun _ ↦ SeparationQuotient.isInducing_mk.completelyNormalSpace,
    fun _ ↦ isInducing_mkSection.completelyNormalSpace⟩

/-- `SeparationQuotient X` is completely regular iff `X` is completely regular. -/
theorem completelyRegularSpace_iff :
    CompletelyRegularSpace (SeparationQuotient X) ↔ CompletelyRegularSpace X :=
  ⟨fun _ ↦ SeparationQuotient.isInducing_mk.completelyRegularSpace,
    fun _ ↦ isInducing_mkSection.completelyRegularSpace⟩

/-- `SeparationQuotient X` is preconnected iff `X` is preconnected. -/
theorem preconnectedSpace_iff :
    PreconnectedSpace (SeparationQuotient X) ↔ PreconnectedSpace X := by
  rw [preconnectedSpace_iff_univ, preconnectedSpace_iff_univ,
    ← (SeparationQuotient.isInducing_mk (X := X)).isPreconnected_image, image_univ,
    SeparationQuotient.range_mk]

/-- `SeparationQuotient X` satisfies the countable chain condition iff `X` does. -/
theorem countableChainCondition_iff :
    (∀ S : Set (Set (SeparationQuotient X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  constructor
  · intro h S hS hdisj
    have hImg : ((fun s ↦ SeparationQuotient.mk '' s) '' S).Countable := by
      refine h _ ?_ ?_
      · rintro _ ⟨s, hs, rfl⟩
        exact ⟨SeparationQuotient.isOpenMap_mk s (hS s hs).1, (hS s hs).2.image _⟩
      · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
        rw [Function.onFun, id, id, Set.disjoint_left]
        rintro _ ⟨x, hxs, rfl⟩ ⟨y, hyt, hyx⟩
        have hxs' : y ∈ s := ((SeparationQuotient.mk_eq_mk.1 hyx).mem_open_iff (hS s hs).1).2 hxs
        have hst : s ≠ t := fun h' ↦ hne (h' ▸ rfl)
        exact Set.disjoint_left.1 (hdisj hs ht hst) hxs' hyt
    have : Countable ((fun s ↦ SeparationQuotient.mk '' s) '' S) := hImg.to_subtype
    refine Set.countable_coe_iff.1 (Function.Injective.countable
      (f := fun s : S ↦ (⟨SeparationQuotient.mk '' s.val, s.val, s.property, rfl⟩ :
        (fun s ↦ SeparationQuotient.mk '' s) '' S)) ?_)
    intro a b hab
    have heq := congrArg (fun u ↦ SeparationQuotient.mk ⁻¹' u) (congrArg Subtype.val hab)
    simp only [SeparationQuotient.preimage_image_mk_open (hS a.val a.property).1,
      SeparationQuotient.preimage_image_mk_open (hS b.val b.property).1] at heq
    exact Subtype.ext heq
  · intro h S hS hdisj
    have hPre : ((fun s ↦ SeparationQuotient.mk ⁻¹' s) '' S).Countable := by
      refine h _ ?_ ?_
      · rintro _ ⟨s, hs, rfl⟩
        obtain ⟨z, hz⟩ := (hS s hs).2
        obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
        exact ⟨(hS s hs).1.preimage SeparationQuotient.continuous_mk, ⟨x, hz⟩⟩
      · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
        have hst : s ≠ t := fun h' ↦ hne (h' ▸ rfl)
        exact (hdisj hs ht hst).preimage SeparationQuotient.mk
    have : Countable ((fun s ↦ SeparationQuotient.mk ⁻¹' s) '' S) := hPre.to_subtype
    refine Set.countable_coe_iff.1 (Function.Injective.countable
      (f := fun s : S ↦ (⟨SeparationQuotient.mk ⁻¹' s.val, s.val, s.property, rfl⟩ :
        (fun s ↦ SeparationQuotient.mk ⁻¹' s) '' S)) ?_)
    intro a b hab
    exact Subtype.ext
      (SeparationQuotient.surjective_mk.preimage_injective (congrArg Subtype.val hab))

/-- `SeparationQuotient X` has countable tightness iff `X` does. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (SeparationQuotient X) ↔ CountablyTightSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    have hmx : SeparationQuotient.mk x ∈ closure (SeparationQuotient.mk '' A) := by
      rw [← SeparationQuotient.image_mk_closure]
      exact ⟨x, hx, rfl⟩
    obtain ⟨C, hCA, hCc, hCcl⟩ := h.out _ _ hmx
    classical
    let pick : SeparationQuotient X → X := fun z ↦
      if hz : ∃ a ∈ A, SeparationQuotient.mk a = z then hz.choose else x
    refine ⟨pick '' C, ?_, hCc.image _, ?_⟩
    · rintro _ ⟨z, hzC, rfl⟩
      have hex : ∃ a ∈ A, SeparationQuotient.mk a = z := hCA hzC
      have hpz : pick z = hex.choose := by simp only [pick, hex, ↓reduceDIte]
      rw [hpz]
      exact hex.choose_spec.1
    · have himg : SeparationQuotient.mk '' (pick '' C) = C := by
        ext z
        constructor
        · rintro ⟨_, ⟨w, hwC, rfl⟩, rfl⟩
          have hex : ∃ a ∈ A, SeparationQuotient.mk a = w := hCA hwC
          have hpw : pick w = hex.choose := by simp only [pick, hex, ↓reduceDIte]
          rw [hpw, hex.choose_spec.2]
          exact hwC
        · intro hzC
          have hex : ∃ a ∈ A, SeparationQuotient.mk a = z := hCA hzC
          exact ⟨pick z, ⟨z, hzC, rfl⟩, by simp only [pick, hex, ↓reduceDIte, hex.choose_spec.2]⟩
      have hmem : SeparationQuotient.mk x ∈ SeparationQuotient.mk '' closure (pick '' C) := by
        rwa [SeparationQuotient.image_mk_closure, himg]
      have hpre : x ∈ SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' closure (pick '' C)) :=
        hmem
      rwa [SeparationQuotient.preimage_image_mk_closed isClosed_closure] at hpre
  · intro h
    refine ⟨fun A z hz ↦ ?_⟩
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
    have hpre : x ∈ closure (SeparationQuotient.mk ⁻¹' A) := by
      rw [← SeparationQuotient.preimage_mk_closure]
      exact hz
    obtain ⟨C, hCA, hCc, hCcl⟩ := h.out _ _ hpre
    refine ⟨SeparationQuotient.mk '' C, image_subset_iff.2 hCA, hCc.image _, ?_⟩
    rw [← SeparationQuotient.image_mk_closure]
    exact ⟨x, hCcl, rfl⟩

/-- `SeparationQuotient X` is countably compact iff `X` is countably compact. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (SeparationQuotient X) ↔ CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff, ← isCountablyCompact_univ_iff,
    (SeparationQuotient.isInducing_mk (X := X)).isCountablyCompact_iff, image_univ,
    SeparationQuotient.range_mk]

/-- `SeparationQuotient X` is countably metacompact iff `X` is countably metacompact. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (SeparationQuotient X) ↔ CountablyMetacompactSpace X := by
  constructor
  · intro h
    refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
    obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement
      ((fun u ↦ SeparationQuotient.mk '' u) '' U) (hUc.image _)
      (by rintro _ ⟨u, hu, rfl⟩; exact SeparationQuotient.isOpenMap_mk u (hUo u hu))
      (by
        ext z
        simp only [mem_sUnion, mem_image, mem_univ, iff_true]
        obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hUcov ▸ mem_univ x)
        exact ⟨_, ⟨u, hu, rfl⟩, x, hxu, rfl⟩)
    refine ⟨(fun v ↦ SeparationQuotient.mk ⁻¹' v) '' V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩; exact (hVo v hv).preimage SeparationQuotient.continuous_mk
    · ext x
      simp only [mem_sUnion, mem_image, mem_univ, iff_true]
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ (SeparationQuotient.mk x))
      exact ⟨_, ⟨v, hv, rfl⟩, hxv⟩
    · intro x
      have hfin := hVpf (SeparationQuotient.mk x)
      let f : {v : V | SeparationQuotient.mk x ∈ (v : Set (SeparationQuotient X))} →
          {w : (fun v ↦ SeparationQuotient.mk ⁻¹' v) '' V | x ∈ (w : Set X)} :=
        fun ⟨⟨v, hv⟩, hxv⟩ ↦ ⟨⟨SeparationQuotient.mk ⁻¹' v, v, hv, rfl⟩, hxv⟩
      have hf : Function.Surjective f := by
        rintro ⟨⟨_, v, hv, rfl⟩, hxv⟩
        exact ⟨⟨⟨v, hv⟩, hxv⟩, rfl⟩
      have := hfin.to_subtype
      exact Set.finite_coe_iff.1 (Finite.of_surjective f hf)
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVref v hv
      refine ⟨u, hu, ?_⟩
      rw [← SeparationQuotient.preimage_image_mk_open (hUo u hu)]
      exact preimage_mono hvu
  · intro h
    refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
    obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement
      ((fun u ↦ SeparationQuotient.mk ⁻¹' u) '' U) (hUc.image _)
      (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage SeparationQuotient.continuous_mk)
      (by
        ext x
        simp only [mem_sUnion, mem_image, mem_univ, iff_true]
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hUcov ▸ mem_univ (SeparationQuotient.mk x))
        exact ⟨_, ⟨u, hu, rfl⟩, hxu⟩)
    refine ⟨(fun v ↦ SeparationQuotient.mk '' v) '' V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩; exact SeparationQuotient.isOpenMap_mk v (hVo v hv)
    · ext z
      simp only [mem_sUnion, mem_image, mem_univ, iff_true]
      obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ x)
      exact ⟨_, ⟨v, hv, rfl⟩, x, hxv, rfl⟩
    · intro z
      obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
      have hfin := hVpf x
      let f : {v : V | x ∈ (v : Set X)} →
          {w : (fun v ↦ SeparationQuotient.mk '' v) '' V |
            SeparationQuotient.mk x ∈ (w : Set (SeparationQuotient X))} :=
        fun ⟨⟨v, hv⟩, hxv⟩ ↦ ⟨⟨SeparationQuotient.mk '' v, v, hv, rfl⟩, x, hxv, rfl⟩
      have hf : Function.Surjective f := by
        rintro ⟨⟨_, v, hv, rfl⟩, y, hyv, hyx⟩
        have hxv : x ∈ v := ((SeparationQuotient.mk_eq_mk.1 hyx).mem_open_iff (hVo v hv)).1 hyv
        exact ⟨⟨⟨v, hv⟩, hxv⟩, rfl⟩
      have := hfin.to_subtype
      exact Set.finite_coe_iff.1 (Finite.of_surjective f hf)
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVref v hv
      exact ⟨u, hu, image_subset_iff.2 hvu⟩

/-- `SeparationQuotient X` is countably paracompact iff `X` is countably paracompact. -/
theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (SeparationQuotient X) ↔ CountablyParacompactSpace X := by
  constructor
  · intro h
    refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
    obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := h.locallyFinite_refinement
      ((fun u ↦ SeparationQuotient.mk '' u) '' U) (hUc.image _)
      (by rintro _ ⟨u, hu, rfl⟩; exact SeparationQuotient.isOpenMap_mk u (hUo u hu))
      (by
        ext z
        simp only [mem_sUnion, mem_image, mem_univ, iff_true]
        obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hUcov ▸ mem_univ x)
        exact ⟨_, ⟨u, hu, rfl⟩, x, hxu, rfl⟩)
    refine ⟨(fun v ↦ SeparationQuotient.mk ⁻¹' v) '' V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩; exact (hVo v hv).preimage SeparationQuotient.continuous_mk
    · ext x
      simp only [mem_sUnion, mem_image, mem_univ, iff_true]
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ (SeparationQuotient.mk x))
      exact ⟨_, ⟨v, hv, rfl⟩, hxv⟩
    · intro x
      obtain ⟨t, ht, hfin⟩ := (locallyFinite_preimage_mk_iff.2 hVlf) x
      refine ⟨t, ht, ?_⟩
      let g : {v : V | (SeparationQuotient.mk ⁻¹' (v : Set (SeparationQuotient X)) ∩ t).Nonempty} →
          {w : (fun v ↦ SeparationQuotient.mk ⁻¹' v) '' V | ((w : Set X) ∩ t).Nonempty} :=
        fun ⟨⟨v, hv⟩, hne⟩ ↦ ⟨⟨SeparationQuotient.mk ⁻¹' v, v, hv, rfl⟩, hne⟩
      have hg : Function.Surjective g := by
        rintro ⟨⟨_, v, hv, rfl⟩, hne⟩; exact ⟨⟨⟨v, hv⟩, hne⟩, rfl⟩
      have := hfin.to_subtype
      exact Set.finite_coe_iff.1 (Finite.of_surjective g hg)
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVref v hv
      refine ⟨u, hu, ?_⟩
      rw [← SeparationQuotient.preimage_image_mk_open (hUo u hu)]
      exact preimage_mono hvu
  · intro h
    refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
    obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := h.locallyFinite_refinement
      ((fun u ↦ SeparationQuotient.mk ⁻¹' u) '' U) (hUc.image _)
      (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage SeparationQuotient.continuous_mk)
      (by
        ext x
        simp only [mem_sUnion, mem_image, mem_univ, iff_true]
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hUcov ▸ mem_univ (SeparationQuotient.mk x))
        exact ⟨_, ⟨u, hu, rfl⟩, hxu⟩)
    refine ⟨(fun v ↦ SeparationQuotient.mk '' v) '' V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩; exact SeparationQuotient.isOpenMap_mk v (hVo v hv)
    · ext z
      simp only [mem_sUnion, mem_image, mem_univ, iff_true]
      obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ x)
      exact ⟨_, ⟨v, hv, rfl⟩, x, hxv, rfl⟩
    · intro z
      have hlf' := locallyFinite_image_mk_of_open (fun v : V ↦ hVo v.val v.property) hVlf
      obtain ⟨t, ht, hfin⟩ := hlf' z
      refine ⟨t, ht, ?_⟩
      let g : {v : V | (SeparationQuotient.mk '' (v : Set X) ∩ t).Nonempty} →
          {w : (fun v ↦ SeparationQuotient.mk '' v) '' V |
            ((w : Set (SeparationQuotient X)) ∩ t).Nonempty} :=
        fun ⟨⟨v, hv⟩, hne⟩ ↦ ⟨⟨SeparationQuotient.mk '' v, v, hv, rfl⟩, hne⟩
      have hg : Function.Surjective g := by
        rintro ⟨⟨_, v, hv, rfl⟩, hne⟩; exact ⟨⟨⟨v, hv⟩, hne⟩, rfl⟩
      have := hfin.to_subtype
      exact Set.finite_coe_iff.1 (Finite.of_surjective g hg)
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVref v hv
      exact ⟨u, hu, image_subset_iff.2 hvu⟩

/-- `SeparationQuotient X` is extremally disconnected iff `X` is extremally disconnected. -/
theorem extremallyDisconnected_iff :
    ExtremallyDisconnected (SeparationQuotient X) ↔ ExtremallyDisconnected X := by
  constructor
  · intro h
    refine ⟨fun U hU ↦ ?_⟩
    have ho : IsOpen (closure (SeparationQuotient.mk '' U)) :=
      h.open_closure _ (SeparationQuotient.isOpenMap_mk U hU)
    have hpre : IsOpen (SeparationQuotient.mk ⁻¹' closure (SeparationQuotient.mk '' U)) :=
      ho.preimage SeparationQuotient.continuous_mk
    rwa [SeparationQuotient.preimage_mk_closure,
      SeparationQuotient.preimage_image_mk_open hU] at hpre
  · intro h
    refine ⟨fun U hU ↦ ?_⟩
    rw [← SeparationQuotient.isQuotientMap_mk.isOpen_preimage,
      SeparationQuotient.preimage_mk_closure]
    exact h.open_closure _ (hU.preimage SeparationQuotient.continuous_mk)

/-- `SeparationQuotient X` is first countable iff `X` is first countable. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (SeparationQuotient X) ↔ FirstCountableTopology X :=
  ⟨fun _ ↦ SeparationQuotient.isInducing_mk.firstCountableTopology,
    fun _ ↦ isInducing_mkSection.firstCountableTopology⟩

/-- `SeparationQuotient X` is Fréchet–Urysohn iff `X` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_iff :
    FrechetUrysohnSpace (SeparationQuotient X) ↔ FrechetUrysohnSpace X :=
  ⟨fun _ ↦ SeparationQuotient.isInducing_mk.frechetUrysohnSpace,
    fun _ ↦ isInducing_mkSection.frechetUrysohnSpace⟩

/-- `SeparationQuotient X` is fully T₄ iff `X` is fully T₄. -/
theorem fullyT4Space_iff : FullyT4Space (SeparationQuotient X) ↔ FullyT4Space X := by
  constructor
  · intro h
    refine ⟨fun U hUo hUcov ↦ ?_⟩
    obtain ⟨V, hVo, hVcov, hVstar⟩ := h.pointStar_refinement
      ((fun u ↦ SeparationQuotient.mk '' u) '' U)
      (by rintro _ ⟨u, hu, rfl⟩; exact SeparationQuotient.isOpenMap_mk u (hUo u hu))
      (by
        ext z
        simp only [mem_sUnion, mem_image, mem_univ, iff_true]
        obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hUcov ▸ mem_univ x)
        exact ⟨_, ⟨u, hu, rfl⟩, x, hxu, rfl⟩)
    refine ⟨(fun v ↦ SeparationQuotient.mk ⁻¹' v) '' V, ?_, ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩; exact (hVo v hv).preimage SeparationQuotient.continuous_mk
    · ext x
      simp only [mem_sUnion, mem_image, mem_univ, iff_true]
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ (SeparationQuotient.mk x))
      exact ⟨_, ⟨v, hv, rfl⟩, hxv⟩
    · intro x
      obtain ⟨_, ⟨u, hu, rfl⟩, hstar⟩ := hVstar (SeparationQuotient.mk x)
      refine ⟨u, hu, ?_⟩
      rintro _ ⟨v, hv, rfl⟩ hxv
      rw [← SeparationQuotient.preimage_image_mk_open (hUo u hu)]
      exact preimage_mono (hstar v hv hxv)
  · intro h
    refine ⟨fun U hUo hUcov ↦ ?_⟩
    obtain ⟨V, hVo, hVcov, hVstar⟩ := h.pointStar_refinement
      ((fun u ↦ SeparationQuotient.mk ⁻¹' u) '' U)
      (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage SeparationQuotient.continuous_mk)
      (by
        ext x
        simp only [mem_sUnion, mem_image, mem_univ, iff_true]
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hUcov ▸ mem_univ (SeparationQuotient.mk x))
        exact ⟨_, ⟨u, hu, rfl⟩, hxu⟩)
    refine ⟨(fun v ↦ SeparationQuotient.mk '' v) '' V, ?_, ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩; exact SeparationQuotient.isOpenMap_mk v (hVo v hv)
    · ext z
      simp only [mem_sUnion, mem_image, mem_univ, iff_true]
      obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ x)
      exact ⟨_, ⟨v, hv, rfl⟩, x, hxv, rfl⟩
    · intro z
      obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨_, ⟨u, hu, rfl⟩, hstar⟩ := hVstar x
      refine ⟨u, hu, ?_⟩
      rintro _ ⟨v, hv, rfl⟩ ⟨y, hyv, hyx⟩
      have hxv : x ∈ v := ((SeparationQuotient.mk_eq_mk.1 hyx).mem_open_iff (hVo v hv)).1 hyv
      exact image_subset_iff.2 (hstar v hv hxv)

/-- `SeparationQuotient X` is hyperconnected (preirreducible) iff `X` is. -/
theorem preirreducibleSpace_iff :
    PreirreducibleSpace (SeparationQuotient X) ↔ PreirreducibleSpace X := by
  rw [preirreducibleSpace_iff_open_dense, preirreducibleSpace_iff_open_dense]
  constructor
  · intro h U ho hn
    obtain ⟨V, hv, rfl⟩ := SeparationQuotient.isInducing_mk.isOpen_iff.mp ho
    exact SeparationQuotient.isOpenQuotientMap_mk.dense_preimage_iff.mpr
      (h hv ⟨SeparationQuotient.mk hn.choose, hn.choose_spec⟩)
  · intro h U ho hn
    exact SeparationQuotient.isOpenQuotientMap_mk.dense_preimage_iff.mp
      (h (ho.preimage SeparationQuotient.continuous_mk)
        (hn.preimage SeparationQuotient.surjective_mk))

/-- `SeparationQuotient X` is Lindelöf iff `X` is Lindelöf. -/
theorem lindelofSpace_iff : LindelofSpace (SeparationQuotient X) ↔ LindelofSpace X := by
  rw [← isLindelof_univ_iff, ← isLindelof_univ_iff,
    (SeparationQuotient.isInducing_mk (X := X)).isLindelof_iff, image_univ,
    SeparationQuotient.range_mk]

/-- `SeparationQuotient X` is locally compact iff `X` is locally compact. -/
theorem locallyCompactSpace_iff :
    LocallyCompactSpace (SeparationQuotient X) ↔ LocallyCompactSpace X := by
  constructor
  · intro _
    apply SeparationQuotient.isInducing_mk.locallyCompactSpace
    rw [SeparationQuotient.range_mk]
    exact isClosed_univ.isLocallyClosed
  · intro _
    exact SeparationQuotient.isOpenQuotientMap_mk.locallyCompactSpace

/-- `SeparationQuotient X` is locally connected iff `X` is locally connected. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (SeparationQuotient X) ↔ LocallyConnectedSpace X := by
  constructor
  · intro h
    rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected] at h ⊢
    intro x U hU
    rw [← SeparationQuotient.comap_mk_nhds_mk, mem_comap] at hU
    obtain ⟨V, hV, hVU⟩ := hU
    obtain ⟨W, hWV, hWo, hxW, hWconn⟩ := h (SeparationQuotient.mk x) V hV
    refine ⟨SeparationQuotient.mk ⁻¹' W, (preimage_mono hWV).trans hVU,
      hWo.preimage SeparationQuotient.continuous_mk, hxW,
      ⟨⟨x, hxW⟩, isPreconnected_preimage_mk hWconn.isPreconnected⟩⟩
  · intro _
    exact SeparationQuotient.isQuotientMap_mk.isCoinducing.locallyConnectedSpace

/-- `SeparationQuotient X` is locally path connected iff `X` is locally path connected. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (SeparationQuotient X) ↔ LocallyPathConnectedSpace X := by
  constructor
  · intro _
    refine LocallyPathConnectedSpace.of_bases
      (p := fun x s ↦ s ∈ 𝓝 x ∧ IsPathConnected s) (fun x ↦ ?_) (fun _ _ hs ↦ hs.2)
    have hb := LocallyPathConnectedSpace.path_connected_basis (SeparationQuotient.mk x)
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨_, ⟨hn, _⟩, hsub⟩ ↦ mem_of_superset hn hsub⟩⟩
    rw [← SeparationQuotient.comap_mk_nhds_mk, mem_comap] at hU
    obtain ⟨V, hV, hVU⟩ := hU
    obtain ⟨W, ⟨hWnhd, hWpc⟩, hWV⟩ := hb.mem_iff.mp hV
    refine ⟨SeparationQuotient.mk ⁻¹' W,
      ⟨SeparationQuotient.continuous_mk.continuousAt hWnhd, ?_⟩, (preimage_mono hWV).trans hVU⟩
    rwa [SeparationQuotient.isInducing_mk.isPathConnected_iff,
      image_preimage_eq _ SeparationQuotient.surjective_mk]
  · intro _
    exact SeparationQuotient.isQuotientMap_mk.locallyPathConnectedSpace

/-- `SeparationQuotient X` is locally relatively compact iff `X` is. -/
theorem locallyRelativelyCompactSpace_iff :
    LocallyRelativelyCompactSpace (SeparationQuotient X) ↔ LocallyRelativelyCompactSpace X := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨U, hUo, hxU, hKc⟩ := h.exists_isOpen_isCompact_closure (SeparationQuotient.mk x)
    refine ⟨SeparationQuotient.mk ⁻¹' U, hUo.preimage SeparationQuotient.continuous_mk, hxU, ?_⟩
    rw [← SeparationQuotient.preimage_mk_closure]
    exact isCompact_preimage_mk_iff.2 hKc
  · intro h
    refine ⟨fun z ↦ ?_⟩
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
    obtain ⟨U, hUo, hxU, hKc⟩ := h.exists_isOpen_isCompact_closure x
    refine ⟨SeparationQuotient.mk '' U, SeparationQuotient.isOpenMap_mk U hUo, ⟨x, hxU, rfl⟩, ?_⟩
    rw [← SeparationQuotient.image_mk_closure]
    exact hKc.image SeparationQuotient.continuous_mk

/-- `SeparationQuotient X` is metacompact iff `X` is metacompact. -/
theorem metacompactSpace_iff : MetacompactSpace (SeparationQuotient X) ↔ MetacompactSpace X := by
  constructor
  · intro h
    refine ⟨fun U hUo hUcov ↦ ?_⟩
    obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement
      ((fun u ↦ SeparationQuotient.mk '' u) '' U)
      (by rintro _ ⟨u, hu, rfl⟩; exact SeparationQuotient.isOpenMap_mk u (hUo u hu))
      (by
        ext z
        simp only [mem_sUnion, mem_image, mem_univ, iff_true]
        obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hUcov ▸ mem_univ x)
        exact ⟨_, ⟨u, hu, rfl⟩, x, hxu, rfl⟩)
    refine ⟨(fun v ↦ SeparationQuotient.mk ⁻¹' v) '' V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩; exact (hVo v hv).preimage SeparationQuotient.continuous_mk
    · ext x
      simp only [mem_sUnion, mem_image, mem_univ, iff_true]
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ (SeparationQuotient.mk x))
      exact ⟨_, ⟨v, hv, rfl⟩, hxv⟩
    · intro x
      have hfin := hVpf (SeparationQuotient.mk x)
      let f : {v : V | SeparationQuotient.mk x ∈ (v : Set (SeparationQuotient X))} →
          {w : (fun v ↦ SeparationQuotient.mk ⁻¹' v) '' V | x ∈ (w : Set X)} :=
        fun ⟨⟨v, hv⟩, hxv⟩ ↦ ⟨⟨SeparationQuotient.mk ⁻¹' v, v, hv, rfl⟩, hxv⟩
      have hf : Function.Surjective f := by
        rintro ⟨⟨_, v, hv, rfl⟩, hxv⟩; exact ⟨⟨⟨v, hv⟩, hxv⟩, rfl⟩
      have := hfin.to_subtype
      exact Set.finite_coe_iff.1 (Finite.of_surjective f hf)
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVref v hv
      refine ⟨u, hu, ?_⟩
      rw [← SeparationQuotient.preimage_image_mk_open (hUo u hu)]
      exact preimage_mono hvu
  · intro h
    refine ⟨fun U hUo hUcov ↦ ?_⟩
    obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement
      ((fun u ↦ SeparationQuotient.mk ⁻¹' u) '' U)
      (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage SeparationQuotient.continuous_mk)
      (by
        ext x
        simp only [mem_sUnion, mem_image, mem_univ, iff_true]
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hUcov ▸ mem_univ (SeparationQuotient.mk x))
        exact ⟨_, ⟨u, hu, rfl⟩, hxu⟩)
    refine ⟨(fun v ↦ SeparationQuotient.mk '' v) '' V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩; exact SeparationQuotient.isOpenMap_mk v (hVo v hv)
    · ext z
      simp only [mem_sUnion, mem_image, mem_univ, iff_true]
      obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ x)
      exact ⟨_, ⟨v, hv, rfl⟩, x, hxv, rfl⟩
    · intro z
      obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
      have hfin := hVpf x
      let f : {v : V | x ∈ (v : Set X)} →
          {w : (fun v ↦ SeparationQuotient.mk '' v) '' V |
            SeparationQuotient.mk x ∈ (w : Set (SeparationQuotient X))} :=
        fun ⟨⟨v, hv⟩, hxv⟩ ↦ ⟨⟨SeparationQuotient.mk '' v, v, hv, rfl⟩, x, hxv, rfl⟩
      have hf : Function.Surjective f := by
        rintro ⟨⟨_, v, hv, rfl⟩, y, hyv, hyx⟩
        have hxv : x ∈ v := ((SeparationQuotient.mk_eq_mk.1 hyx).mem_open_iff (hVo v hv)).1 hyv
        exact ⟨⟨⟨v, hv⟩, hxv⟩, rfl⟩
      have := hfin.to_subtype
      exact Set.finite_coe_iff.1 (Finite.of_surjective f hf)
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVref v hv
      exact ⟨u, hu, image_subset_iff.2 hvu⟩

/-- `SeparationQuotient X` is normal iff `X` is normal. -/
theorem normalSpace_iff : NormalSpace (SeparationQuotient X) ↔ NormalSpace X := by
  constructor
  · intro _
    refine ⟨fun s t hs ht hd ↦ ?_⟩
    have hsep := NormalSpace.normal (SeparationQuotient.mk '' s) (SeparationQuotient.mk '' t)
      (SeparationQuotient.isClosedMap_mk s hs) (SeparationQuotient.isClosedMap_mk t ht) (by
        rw [Set.disjoint_left]
        rintro _ ⟨x, hxs, rfl⟩ ⟨y, hyt, hyx⟩
        exact Set.disjoint_left.1 hd
          (((SeparationQuotient.mk_eq_mk.1 hyx).mem_closed_iff hs).2 hxs) hyt)
    obtain ⟨u, v, huo, hvo, hsu, htv, huv⟩ := hsep
    refine ⟨SeparationQuotient.mk ⁻¹' u, SeparationQuotient.mk ⁻¹' v,
      huo.preimage SeparationQuotient.continuous_mk,
      hvo.preimage SeparationQuotient.continuous_mk,
      image_subset_iff.1 hsu, image_subset_iff.1 htv, huv.preimage _⟩
  · intro _
    infer_instance

/-- `SeparationQuotient X` is paracompact iff `X` is paracompact. -/
theorem paracompactSpace_iff : ParacompactSpace (SeparationQuotient X) ↔ ParacompactSpace X := by
  constructor
  · intro h
    refine ⟨fun ι s hso hscov ↦ ?_⟩
    obtain ⟨β, t, hto, htcov, htlf, htref⟩ :=
      h.locallyFinite_refinement ι (fun i ↦ SeparationQuotient.mk '' s i)
        (fun i ↦ SeparationQuotient.isOpenMap_mk _ (hso i))
        (by
          ext z
          simp only [mem_iUnion, mem_univ, iff_true]
          obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
          obtain ⟨i, hi⟩ := mem_iUnion.1 (hscov ▸ mem_univ x)
          exact ⟨i, x, hi, rfl⟩)
    refine ⟨β, fun b ↦ SeparationQuotient.mk ⁻¹' t b,
      fun b ↦ (hto b).preimage SeparationQuotient.continuous_mk, ?_,
      locallyFinite_preimage_mk_iff.2 htlf, fun b ↦ ?_⟩
    · ext x
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 (htcov ▸ mem_univ (SeparationQuotient.mk x))
    · obtain ⟨i, hbi⟩ := htref b
      refine ⟨i, ?_⟩
      rw [← SeparationQuotient.preimage_image_mk_open (hso i)]
      exact preimage_mono hbi
  · intro h
    refine ⟨fun ι s hso hscov ↦ ?_⟩
    obtain ⟨β, t, hto, htcov, htlf, htref⟩ :=
      h.locallyFinite_refinement ι (fun i ↦ SeparationQuotient.mk ⁻¹' s i)
        (fun i ↦ (hso i).preimage SeparationQuotient.continuous_mk)
        (by
          ext x
          simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
          exact mem_iUnion.1 (hscov ▸ mem_univ (SeparationQuotient.mk x)))
    refine ⟨β, fun b ↦ SeparationQuotient.mk '' t b,
      fun b ↦ SeparationQuotient.isOpenMap_mk _ (hto b), ?_,
      locallyFinite_image_mk_of_open hto htlf, fun b ↦ ?_⟩
    · ext z
      simp only [mem_iUnion, mem_univ, iff_true]
      obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨b, hb⟩ := mem_iUnion.1 (htcov ▸ mem_univ x)
      exact ⟨b, x, hb, rfl⟩
    · obtain ⟨i, hbi⟩ := htref b
      exact ⟨i, image_subset_iff.2 hbi⟩

/-- `SeparationQuotient X` is path preconnected iff `X` is path preconnected. -/
theorem pathPreconnectedSpace_iff :
    PathPreconnectedSpace (SeparationQuotient X) ↔ PathPreconnectedSpace X := by
  constructor
  · intro h
    refine ⟨fun a b ↦ ?_⟩
    rw [← joinedIn_univ, ← SeparationQuotient.isInducing_mk.joinedIn_image
      (mem_univ a) (mem_univ b), image_univ, SeparationQuotient.range_mk, joinedIn_univ]
    exact h.joined _ _
  · intro h
    refine ⟨fun z₁ z₂ ↦ ?_⟩
    obtain ⟨x₁, rfl⟩ := SeparationQuotient.surjective_mk z₁
    obtain ⟨x₂, rfl⟩ := SeparationQuotient.surjective_mk z₂
    exact (h.joined x₁ x₂).map SeparationQuotient.continuous_mk

/-- `SeparationQuotient X` is perfectly normal iff `X` is perfectly normal. -/
theorem perfectlyNormalSpace_iff :
    PerfectlyNormalSpace (SeparationQuotient X) ↔ PerfectlyNormalSpace X := by
  constructor
  · intro h
    have : NormalSpace X := normalSpace_iff.1 h.toNormalSpace
    refine ⟨fun s hs ↦ ?_⟩
    have hG : IsGδ (SeparationQuotient.mk '' s) :=
      h.closed_gdelta (SeparationQuotient.isClosedMap_mk s hs)
    rw [← SeparationQuotient.preimage_image_mk_closed hs]
    exact hG.preimage SeparationQuotient.continuous_mk
  · intro h
    have : NormalSpace (SeparationQuotient X) := normalSpace_iff.2 h.toNormalSpace
    refine ⟨fun s hs ↦ ?_⟩
    have hG : IsGδ (SeparationQuotient.mk ⁻¹' s) :=
      h.closed_gdelta (hs.preimage SeparationQuotient.continuous_mk)
    have hpre : mkSection ⁻¹' (SeparationQuotient.mk ⁻¹' s) = s := by
      ext z; simp only [mem_preimage, mk_mkSection]
    rw [← hpre]
    exact hG.preimage continuous_mkSection

/-- `SeparationQuotient X` is pseudocompact iff `X` is pseudocompact. -/
theorem pseudocompactSpace_iff :
    PseudocompactSpace (SeparationQuotient X) ↔ PseudocompactSpace X := by
  constructor
  · intro h
    refine ⟨fun f ↦ ?_⟩
    have hrg : range (liftReal f) = range f := by
      ext r
      simp only [mem_range, SeparationQuotient.exists, liftReal_mk]
    rw [← hrg]
    exact h.bddAbove_and_bddBelow_range (liftReal f)
  · intro h
    refine ⟨fun f ↦ ?_⟩
    let g : C(X, ℝ) := f.comp ⟨SeparationQuotient.mk, SeparationQuotient.continuous_mk⟩
    have hrg : range g = range f := by
      ext r
      simp only [mem_range, g, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
        SeparationQuotient.exists]
    rw [← hrg]
    exact h.bddAbove_and_bddBelow_range g

/-- `SeparationQuotient X` is regular iff `X` is regular. -/
theorem regularSpace_iff : RegularSpace (SeparationQuotient X) ↔ RegularSpace X :=
  ⟨fun _ ↦ SeparationQuotient.isInducing_mk.regularSpace,
    fun _ ↦ isInducing_mkSection.regularSpace⟩

/-- `SeparationQuotient X` is second category (not meagre) iff `X` is. -/
theorem not_isMeagre_univ_iff :
    ¬ IsMeagre (univ : Set (SeparationQuotient X)) ↔ ¬ IsMeagre (univ : Set X) := by
  refine not_iff_not.2 ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · simpa using h.preimage_of_isOpenMap SeparationQuotient.continuous_mk
      SeparationQuotient.isOpenMap_mk
  · rw [isMeagre_iff_countable_union_isNowhereDense] at h ⊢
    obtain ⟨S, hSnd, hSc, hcov⟩ := h
    refine ⟨(fun s ↦ SeparationQuotient.mk '' s) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact isNowhereDense_image_mk (hSnd s hs)
    · intro z _
      obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨s, hs, hxs⟩ := mem_sUnion.1 (hcov (mem_univ x))
      exact mem_sUnion.2 ⟨_, ⟨s, hs, rfl⟩, x, hxs, rfl⟩

/-- `SeparationQuotient X` is second countable iff `X` is second countable. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (SeparationQuotient X) ↔ SecondCountableTopology X :=
  ⟨fun _ ↦ SeparationQuotient.isInducing_mk.secondCountableTopology,
    fun _ ↦ isInducing_mkSection.secondCountableTopology⟩

/-- `SeparationQuotient X` is semiregular iff `X` is semiregular. -/
theorem semiregularSpace_iff : SemiregularSpace (SeparationQuotient X) ↔ SemiregularSpace X := by
  simp only [semiregularSpace_iff_isRegularOpen]
  have hset : (fun s : Set (SeparationQuotient X) ↦ SeparationQuotient.mk ⁻¹' s) ''
      {s : Set (SeparationQuotient X) | IsRegularOpen s} = {s : Set X | IsRegularOpen s} := by
    ext U
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact isRegularOpen_preimage_mk_iff.2 hs
    · intro hU
      refine ⟨SeparationQuotient.mk '' U, ?_, SeparationQuotient.preimage_image_mk_open hU.isOpen⟩
      change IsRegularOpen (SeparationQuotient.mk '' U)
      rw [← isRegularOpen_preimage_mk_iff, SeparationQuotient.preimage_image_mk_open hU.isOpen]
      exact hU
  rw [← hset, isTopologicalBasis_preimage_mk_iff]

/-- `SeparationQuotient X` is separable iff `X` is separable. -/
theorem separableSpace_iff : SeparableSpace (SeparationQuotient X) ↔ SeparableSpace X :=
  ⟨fun _ ↦ SeparationQuotient.isOpenMap_mk.separableSpace_of_isInducing
      SeparationQuotient.isInducing_mk,
    fun _ ↦ SeparationQuotient.isQuotientMap_mk.separableSpace⟩

/-- `SeparationQuotient X` is sequential iff `X` is sequential. -/
theorem sequentialSpace_iff : SequentialSpace (SeparationQuotient X) ↔ SequentialSpace X := by
  constructor
  · intro _
    refine ⟨fun s hs ↦ ?_⟩
    have hsat : SeparationQuotient.mk ⁻¹' (mkSection ⁻¹' s) = s := by
      ext x
      have h := SeparationQuotient.mk_eq_mk.mp (mk_mkSection (SeparationQuotient.mk x))
      exact ⟨fun hx ↦ hs (fun _ ↦ hx) (tendsto_const_nhds.mono_right h.le),
        fun hx ↦ hs (fun _ ↦ hx) (tendsto_const_nhds.mono_right h.ge)⟩
    rw [← hsat]
    exact (hs.preimage continuous_mkSection.seqContinuous).isClosed.preimage
      SeparationQuotient.continuous_mk
  · intro _
    exact SeparationQuotient.isQuotientMap_mk.sequentialSpace

/-- `SeparationQuotient X` is sequentially compact iff `X` is sequentially compact. -/
theorem seqCompactSpace_iff : SeqCompactSpace (SeparationQuotient X) ↔ SeqCompactSpace X := by
  rw [← isSeqCompact_univ_iff, ← isSeqCompact_univ_iff,
    (SeparationQuotient.isInducing_mk (X := X)).isSeqCompact_iff, image_univ,
    SeparationQuotient.range_mk]

/-- `SeparationQuotient X` is σ-compact iff `X` is σ-compact. -/
theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (SeparationQuotient X) ↔ SigmaCompactSpace X := by
  rw [← isSigmaCompact_univ_iff, ← isSigmaCompact_univ_iff,
    (SeparationQuotient.isInducing_mk (X := X)).isSigmaCompact_iff, image_univ,
    SeparationQuotient.range_mk]

/-- `SeparationQuotient X` has a σ-locally finite base iff `X` does. -/
theorem sigmaLocallyFiniteBase_iff :
    SigmaLocallyFiniteBase (SeparationQuotient X) ↔ SigmaLocallyFiniteBase X := by
  constructor
  · intro ⟨B, hB, hlf⟩
    refine ⟨fun n ↦ (fun s ↦ SeparationQuotient.mk ⁻¹' s) '' B n, ?_, fun n ↦ ?_⟩
    · rw [← image_iUnion]
      exact isTopologicalBasis_preimage_mk_iff.2 hB
    · intro x
      obtain ⟨t, ht, hfin⟩ := (locallyFinite_preimage_mk_iff.2 (hlf n)) x
      refine ⟨t, ht, ?_⟩
      let g : {b : B n |
          (SeparationQuotient.mk ⁻¹' (b : Set (SeparationQuotient X)) ∩ t).Nonempty} →
          {w : (fun s ↦ SeparationQuotient.mk ⁻¹' s) '' B n | ((w : Set X) ∩ t).Nonempty} :=
        fun ⟨⟨b, hb⟩, hne⟩ ↦ ⟨⟨SeparationQuotient.mk ⁻¹' b, b, hb, rfl⟩, hne⟩
      have hg : Function.Surjective g := by
        rintro ⟨⟨_, b, hb, rfl⟩, hne⟩; exact ⟨⟨⟨b, hb⟩, hne⟩, rfl⟩
      have := hfin.to_subtype
      exact Set.finite_coe_iff.1 (Finite.of_surjective g hg)
  · intro ⟨B, hB, hlf⟩
    have hopen : ∀ n (b : B n), IsOpen (b : Set X) :=
      fun n b ↦ hB.isOpen (mem_iUnion.2 ⟨n, b.property⟩)
    refine ⟨fun n ↦ (fun s ↦ SeparationQuotient.mk '' s) '' B n, ?_, fun n ↦ ?_⟩
    · rw [← isTopologicalBasis_preimage_mk_iff, ← image_iUnion]
      have heq : (fun s ↦ SeparationQuotient.mk ⁻¹' s) ''
          ((fun s ↦ SeparationQuotient.mk '' s) '' ⋃ n, B n) = ⋃ n, B n := by
        ext U
        simp only [mem_image]
        constructor
        · rintro ⟨_, ⟨V, hV, rfl⟩, rfl⟩
          rwa [SeparationQuotient.preimage_image_mk_open (hB.isOpen hV)]
        · intro hU
          exact ⟨SeparationQuotient.mk '' U, ⟨U, hU, rfl⟩,
            SeparationQuotient.preimage_image_mk_open (hB.isOpen hU)⟩
      rwa [heq]
    · intro z
      obtain ⟨t, ht, hfin⟩ := (locallyFinite_image_mk_of_open (hopen n) (hlf n)) z
      refine ⟨t, ht, ?_⟩
      let g : {b : B n | (SeparationQuotient.mk '' (b : Set X) ∩ t).Nonempty} →
          {w : (fun s ↦ SeparationQuotient.mk '' s) '' B n |
            ((w : Set (SeparationQuotient X)) ∩ t).Nonempty} :=
        fun ⟨⟨b, hb⟩, hne⟩ ↦ ⟨⟨SeparationQuotient.mk '' b, b, hb, rfl⟩, hne⟩
      have hg : Function.Surjective g := by
        rintro ⟨⟨_, b, hb, rfl⟩, hne⟩; exact ⟨⟨⟨b, hb⟩, hne⟩, rfl⟩
      have := hfin.to_subtype
      exact Set.finite_coe_iff.1 (Finite.of_surjective g hg)

/-- `SeparationQuotient X` is strongly connected iff `X` is strongly connected. -/
theorem stronglyConnectedSpace_iff :
    StronglyConnectedSpace (SeparationQuotient X) ↔ StronglyConnectedSpace X := by
  constructor
  · intro h
    refine ⟨fun f x y ↦ ?_⟩
    simpa only [liftReal_mk] using
      h.apply_eq_apply (liftReal f) (SeparationQuotient.mk x) (SeparationQuotient.mk y)
  · intro h
    refine ⟨fun f z₁ z₂ ↦ ?_⟩
    obtain ⟨x₁, rfl⟩ := SeparationQuotient.surjective_mk z₁
    obtain ⟨x₂, rfl⟩ := SeparationQuotient.surjective_mk z₂
    exact h.apply_eq_apply (f.comp ⟨SeparationQuotient.mk, SeparationQuotient.continuous_mk⟩) x₁ x₂

/-- `SeparationQuotient X` is ultraconnected iff `X` is ultraconnected. -/
theorem ultraconnectedSpace_iff :
    UltraconnectedSpace (SeparationQuotient X) ↔ UltraconnectedSpace X := by
  constructor
  · intro h
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨z, hzx, hzy⟩ :=
      h.closure_inter_closure_nonempty (SeparationQuotient.mk x) (SeparationQuotient.mk y)
    obtain ⟨w, rfl⟩ := SeparationQuotient.surjective_mk z
    have hx : w ∈ closure ({x} : Set X) := by
      have hmem : SeparationQuotient.mk w ∈ SeparationQuotient.mk '' closure ({x} : Set X) := by
        rwa [SeparationQuotient.image_mk_closure, image_singleton]
      have hpre : w ∈ SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' closure ({x} : Set X)) :=
        hmem
      rwa [SeparationQuotient.preimage_image_mk_closed isClosed_closure] at hpre
    have hy : w ∈ closure ({y} : Set X) := by
      have hmem : SeparationQuotient.mk w ∈ SeparationQuotient.mk '' closure ({y} : Set X) := by
        rwa [SeparationQuotient.image_mk_closure, image_singleton]
      have hpre : w ∈ SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' closure ({y} : Set X)) :=
        hmem
      rwa [SeparationQuotient.preimage_image_mk_closed isClosed_closure] at hpre
    exact ⟨w, hx, hy⟩
  · intro h
    refine ⟨fun z₁ z₂ ↦ ?_⟩
    obtain ⟨x₁, rfl⟩ := SeparationQuotient.surjective_mk z₁
    obtain ⟨x₂, rfl⟩ := SeparationQuotient.surjective_mk z₂
    obtain ⟨w, hw₁, hw₂⟩ := h.closure_inter_closure_nonempty x₁ x₂
    refine ⟨SeparationQuotient.mk w, ?_, ?_⟩
    · rw [← image_singleton, ← SeparationQuotient.image_mk_closure]
      exact ⟨w, hw₁, rfl⟩
    · rw [← image_singleton, ← SeparationQuotient.image_mk_closure]
      exact ⟨w, hw₂, rfl⟩

/-- `SeparationQuotient X` is weakly locally compact iff `X` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (SeparationQuotient X) ↔ WeaklyLocallyCompactSpace X := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨K, hKc, hKnhd⟩ := h.exists_compact_mem_nhds (SeparationQuotient.mk x)
    exact ⟨SeparationQuotient.mk ⁻¹' K, isCompact_preimage_mk_iff.2 hKc,
      SeparationQuotient.continuous_mk.continuousAt hKnhd⟩
  · intro _
    exact SeparationQuotient.isOpenQuotientMap_mk.weaklyLocallyCompactSpace

/-- `SeparationQuotient X` is σ-locally compact iff `X` is. -/
theorem sigmaLocallyCompactSpace_iff :
    (SigmaCompactSpace (SeparationQuotient X) ∧ WeaklyLocallyCompactSpace (SeparationQuotient X)) ↔
      (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  and_congr sigmaCompactSpace_iff weaklyLocallyCompactSpace_iff

/-- `SeparationQuotient X` is zero-dimensional iff `X` is zero-dimensional. -/
theorem zeroDimensionalSpace_iff :
    ZeroDimensionalSpace (SeparationQuotient X) ↔ ZeroDimensionalSpace X := by
  simp only [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hclopen : ∀ s : Set (SeparationQuotient X),
      IsClopen (SeparationQuotient.mk ⁻¹' s) ↔ IsClopen s := fun s ↦
    ⟨fun h ↦ ⟨SeparationQuotient.isQuotientMap_mk.isClosed_preimage.1 h.1,
        SeparationQuotient.isQuotientMap_mk.isOpen_preimage.1 h.2⟩,
      fun h ↦ ⟨h.1.preimage SeparationQuotient.continuous_mk,
        h.2.preimage SeparationQuotient.continuous_mk⟩⟩
  have hset : (fun s : Set (SeparationQuotient X) ↦ SeparationQuotient.mk ⁻¹' s) ''
      {s : Set (SeparationQuotient X) | IsClopen s} = {s : Set X | IsClopen s} := by
    ext U
    constructor
    · rintro ⟨s, hs, rfl⟩; exact (hclopen s).2 hs
    · intro hU
      refine ⟨SeparationQuotient.mk '' U, ?_, SeparationQuotient.preimage_image_mk_open hU.2⟩
      change IsClopen (SeparationQuotient.mk '' U)
      rw [← hclopen, SeparationQuotient.preimage_image_mk_open hU.2]
      exact hU
  rw [← hset, isTopologicalBasis_preimage_mk_iff]

/-! ### Additional transfer theorems for `SeparationQuotient` -/

/-- `SeparationQuotient X` is always `T₀`. -/
theorem t0Space : T0Space (SeparationQuotient X) := inferInstance

/-- `SeparationQuotient X` is empty iff `X` is empty. -/
theorem isEmpty_iff : IsEmpty (SeparationQuotient X) ↔ IsEmpty X :=
  ⟨fun _ ↦ Function.isEmpty SeparationQuotient.mk,
    fun _ ↦ ⟨fun z ↦ (SeparationQuotient.surjective_mk z).elim fun x _ ↦ IsEmpty.false x⟩⟩

/-- If `X` is countable, so is `SeparationQuotient X`. -/
theorem countable_of_countable [Countable X] : Countable (SeparationQuotient X) :=
  SeparationQuotient.surjective_mk.countable

/-- If `|X| < 𝔠`, then `|SeparationQuotient X| < 𝔠`. -/
theorem card_lt_continuum_of (h : #X < continuum) :
    #(SeparationQuotient X) < continuum :=
  (Cardinal.mk_le_of_surjective SeparationQuotient.surjective_mk).trans_lt h

/-- If `|X| ≤ 2^𝔠`, then `|SeparationQuotient X| ≤ 2^𝔠`. -/
theorem card_le_two_pow_continuum_of (h : #X ≤ 2 ^ continuum) :
    #(SeparationQuotient X) ≤ 2 ^ continuum :=
  (Cardinal.mk_le_of_surjective SeparationQuotient.surjective_mk).trans h

/-- If `X` is anticompact, so is `SeparationQuotient X`. -/
theorem anticompactSpace_of [AnticompactSpace X] : AnticompactSpace (SeparationQuotient X) where
  finite_of_isCompact K hK := by
    have hfin : (SeparationQuotient.mk ⁻¹' K).Finite :=
      AnticompactSpace.finite_of_isCompact _ (isCompact_preimage_mk_iff.2 hK)
    rw [← Set.image_preimage_eq K SeparationQuotient.surjective_mk]
    exact hfin.image _

/-- If `SeparationQuotient X` is limit-point compact, so is `X`. -/
theorem limitPointCompact_of
    (h : ∀ s : Set (SeparationQuotient X), s.Infinite → ∃ z, AccPt z (𝓟 s)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  by_cases himg : (SeparationQuotient.mk '' s).Infinite
  · obtain ⟨z, hz⟩ := h _ himg
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
    refine ⟨x, ?_⟩
    rw [accPt_iff_nhds] at hz ⊢
    intro U hU
    obtain ⟨O, hOU, hOo, hxO⟩ := mem_nhds_iff.1 hU
    obtain ⟨w, ⟨hwO, ⟨y, hys, rfl⟩⟩, hne⟩ :=
      hz (SeparationQuotient.mk '' O)
        ((SeparationQuotient.isOpenMap_mk O hOo).mem_nhds ⟨x, hxO, rfl⟩)
    have hyO : y ∈ O := by
      have hpre : y ∈ SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' O) := hwO
      rwa [SeparationQuotient.preimage_image_mk_open hOo] at hpre
    exact ⟨y, ⟨hOU hyO, hys⟩, fun hxy ↦ hne (congrArg SeparationQuotient.mk hxy)⟩
  · rw [Set.not_infinite] at himg
    have hnot :
        ¬ ∀ z ∈ SeparationQuotient.mk '' s, (s ∩ SeparationQuotient.mk ⁻¹' {z}).Finite := by
      intro hall
      have hfin : s.Finite := by
        have hsub :
            s ⊆ ⋃ z ∈ SeparationQuotient.mk '' s, (s ∩ SeparationQuotient.mk ⁻¹' {z}) :=
          fun x hx ↦ mem_biUnion ⟨x, hx, rfl⟩ ⟨hx, rfl⟩
        exact (himg.biUnion hall).subset hsub
      exact hs hfin
    push Not at hnot
    obtain ⟨z, _, hinf⟩ := hnot
    obtain ⟨x, hx⟩ := hinf.nonempty
    obtain ⟨y, hy, hyx⟩ := (hinf.sdiff (finite_singleton x)).nonempty
    refine ⟨x, ?_⟩
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨O, hOU, hOo, hxO⟩ := mem_nhds_iff.1 hU
    have hinsep : Inseparable x y :=
      SeparationQuotient.mk_eq_mk.1 (hx.2.trans hy.2.symm)
    exact ⟨y, ⟨hOU ((hinsep.mem_open_iff hOo).1 hxO), hy.1⟩,
      fun heq ↦ hyx (mem_singleton_iff.2 heq)⟩

/-- If `X` is biconnected, so is `SeparationQuotient X`. -/
theorem biconnectedSpace_of [BiconnectedSpace X] : BiconnectedSpace (SeparationQuotient X) where
  isPreconnected_univ := (preconnectedSpace_iff.2 inferInstance).isPreconnected_univ
  partition_subsingleton s t hs ht hdisj hcov := by
    rcases BiconnectedSpace.partition_subsingleton
        (SeparationQuotient.mk ⁻¹' s) (SeparationQuotient.mk ⁻¹' t)
        (isPreconnected_preimage_mk hs) (isPreconnected_preimage_mk ht) (hdisj.preimage _)
        (by rw [← preimage_union, hcov, preimage_univ]) with h | h
    · left
      rw [← Set.image_preimage_eq s SeparationQuotient.surjective_mk]
      exact h.image _
    · right
      rw [← Set.image_preimage_eq t SeparationQuotient.surjective_mk]
      exact h.image _

/-- If `X` has a dispersion point, so does `SeparationQuotient X`. -/
theorem hasDispersionPoint_of [HasDispersionPoint X] :
    HasDispersionPoint (SeparationQuotient X) where
  isPreconnected_univ := (preconnectedSpace_iff.2 inferInstance).isPreconnected_univ
  exists_point := by
    obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
    refine ⟨SeparationQuotient.mk p, ?_⟩
    intro s hs hsc
    have hsub : mkSection '' s ⊆ ({p}ᶜ : Set X) := by
      rintro _ ⟨z, hz, rfl⟩ hzp
      rw [mem_singleton_iff] at hzp
      have : z = SeparationQuotient.mk p := by rw [← mk_mkSection z, hzp]
      exact hs hz this
    have hss := hp (mkSection '' s) hsub (hsc.image _ continuous_mkSection.continuousOn)
    intro a ha b hb
    exact mkSection_injective (hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- If `X` has a countable dispersion set, so does `SeparationQuotient X`. -/
theorem hasCountableDispersionSet_of [HasCountableDispersionSet X] :
    HasCountableDispersionSet (SeparationQuotient X) where
  exists_set := by
    obtain ⟨D, hDc, hDt⟩ := HasCountableDispersionSet.exists_set (X := X)
    refine ⟨SeparationQuotient.mk '' D, hDc.image _, ?_⟩
    intro s hs hsc
    have hsub : mkSection '' s ⊆ Dᶜ := by
      rintro _ ⟨z, hz, rfl⟩ hD
      exact hs hz ⟨mkSection z, hD, mk_mkSection z⟩
    have hss := hDt (mkSection '' s) hsub (hsc.image _ continuous_mkSection.continuousOn)
    intro a ha b hb
    exact mkSection_injective (hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

end KolmogorovQuotient

/-! ### Homeomorphism of separation quotients under indiscrete products -/

/-- Multiplying a space `X` by any nonempty indiscrete space `Y` preserves its Kolmogorov quotient
up to homeomorphism. -/
noncomputable def separationQuotientProdIndiscreteEquiv (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] [IndiscreteTopology Y] [Nonempty Y] :
    SeparationQuotient (X × Y) ≃ₜ SeparationQuotient X where
  toFun := SeparationQuotient.lift (SeparationQuotient.mk ∘ Prod.fst) fun _ _ h ↦
    SeparationQuotient.mk_eq_mk.2 (h.map continuous_fst)
  invFun := SeparationQuotient.lift
    (fun x ↦ SeparationQuotient.mk (x, Classical.arbitrary Y)) fun _ _ h ↦
    SeparationQuotient.mk_eq_mk.2 (h.prod (Inseparable.refl _))
  left_inv z := by
    obtain ⟨⟨x, y⟩, rfl⟩ := SeparationQuotient.surjective_mk z
    exact SeparationQuotient.mk_eq_mk.2
      ((Inseparable.refl x).prod
        (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance _ _))
  right_inv z := by
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
    rfl
  continuous_toFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp continuous_fst)
  continuous_invFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp (continuous_id.prodMk continuous_const))

/-! ### Indiscrete doubling: `IndiscreteDouble X = X × IndiscreteBool` -/

/-- The two-point indiscrete factor used by `IndiscreteDouble`, universe-polymorphic in `u`. -/
structure IndiscreteBool : Type u where
  /-- The underlying Boolean value. -/
  val : Bool

instance : TopologicalSpace IndiscreteBool.{u} := ⊤

instance : IndiscreteTopology IndiscreteBool.{u} := ⟨rfl⟩

instance : Nonempty IndiscreteBool.{u} := ⟨⟨false⟩⟩

/-- Equivalence between `IndiscreteBool` and `Bool`. -/
def IndiscreteBool.equivBool : IndiscreteBool.{u} ≃ Bool where
  toFun b := b.val
  invFun b := ⟨b⟩
  left_inv _ := rfl
  right_inv _ := rfl

instance : Finite IndiscreteBool.{u} := Finite.of_equiv Bool IndiscreteBool.equivBool.symm

instance : Countable IndiscreteBool.{u} := IndiscreteBool.equivBool.countable_iff.2 inferInstance

/-- The indiscrete double of `X`, multiplying `X` by the two-point indiscrete space. -/
abbrev IndiscreteDouble (X : Type u) : Type u := X × IndiscreteBool.{u}

namespace IndiscreteDouble

variable {X : Type u} [TopologicalSpace X]

/-- The Kolmogorov quotient of `IndiscreteDouble X` is homeomorphic to `SeparationQuotient X`. -/
noncomputable def separationQuotientEquiv (X : Type u) [TopologicalSpace X] :
    SeparationQuotient (IndiscreteDouble X) ≃ₜ SeparationQuotient X :=
  separationQuotientProdIndiscreteEquiv X IndiscreteBool.{u}

private abbrev b0 : IndiscreteBool.{u} := ⟨false⟩

private abbrev b1 : IndiscreteBool.{u} := ⟨true⟩

private theorem b0_ne_b1 : (b0.{u}) ≠ b1.{u} :=
  fun h ↦ Bool.false_ne_true (congrArg IndiscreteBool.val h)

omit [TopologicalSpace X] in
private theorem mk_indiscreteDouble : #(IndiscreteDouble X) = #X * 2 := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  have h2 : #(IndiscreteBool.{u}) = 2 := by
    have heq := Cardinal.mk_congr (IndiscreteBool.equivBool.{u}.trans Equiv.ulift.{u, 0}.symm)
    rw [Cardinal.mk_uLift, Cardinal.mk_bool] at heq
    simpa only [lift_ofNat] using heq
  rw [h2]

-- All 40 Kolmogorov-invariant properties transfer in one line each.

/-- `IndiscreteDouble X` is coherent iff `X` is coherent. -/
theorem coherentSpace_iff : CoherentSpace (IndiscreteDouble X) ↔ CoherentSpace X :=
  (KolmogorovQuotient.coherentSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.coherentSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.coherentSpace_iff)

/-- `IndiscreteDouble X` is compact iff `X` is compact. -/
theorem compactSpace_iff : CompactSpace (IndiscreteDouble X) ↔ CompactSpace X :=
  (KolmogorovQuotient.compactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.compactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.compactSpace_iff)

/-- `IndiscreteDouble X` is completely normal iff `X` is completely normal. -/
theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (IndiscreteDouble X) ↔ CompletelyNormalSpace X :=
  (KolmogorovQuotient.completelyNormalSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.completelyNormalSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.completelyNormalSpace_iff)

/-- `IndiscreteDouble X` is completely regular iff `X` is completely regular. -/
theorem completelyRegularSpace_iff :
    CompletelyRegularSpace (IndiscreteDouble X) ↔ CompletelyRegularSpace X :=
  (KolmogorovQuotient.completelyRegularSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.completelyRegularSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.completelyRegularSpace_iff)

/-- `IndiscreteDouble X` is preconnected iff `X` is preconnected. -/
theorem preconnectedSpace_iff : PreconnectedSpace (IndiscreteDouble X) ↔ PreconnectedSpace X :=
  (KolmogorovQuotient.preconnectedSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.preconnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.preconnectedSpace_iff)

/-- `IndiscreteDouble X` satisfies the countable chain condition iff `X` does. -/
theorem countableChainCondition_iff :
    (∀ S : Set (Set (IndiscreteDouble X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  (KolmogorovQuotient.countableChainCondition_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.countableChainCondition_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.countableChainCondition_iff)

/-- `IndiscreteDouble X` has countable tightness iff `X` does. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (IndiscreteDouble X) ↔ CountablyTightSpace X :=
  (KolmogorovQuotient.countablyTightSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.countablyTightSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.countablyTightSpace_iff)

/-- `IndiscreteDouble X` is countably compact iff `X` is countably compact. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (IndiscreteDouble X) ↔ CountablyCompactSpace X :=
  (KolmogorovQuotient.countablyCompactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.countablyCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.countablyCompactSpace_iff)

/-- `IndiscreteDouble X` is countably metacompact iff `X` is countably metacompact. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (IndiscreteDouble X) ↔ CountablyMetacompactSpace X :=
  (KolmogorovQuotient.countablyMetacompactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.countablyMetacompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.countablyMetacompactSpace_iff)

/-- `IndiscreteDouble X` is countably paracompact iff `X` is countably paracompact. -/
theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (IndiscreteDouble X) ↔ CountablyParacompactSpace X :=
  (KolmogorovQuotient.countablyParacompactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.countablyParacompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.countablyParacompactSpace_iff)

/-- `IndiscreteDouble X` is extremally disconnected iff `X` is extremally disconnected. -/
theorem extremallyDisconnected_iff :
    ExtremallyDisconnected (IndiscreteDouble X) ↔ ExtremallyDisconnected X :=
  (KolmogorovQuotient.extremallyDisconnected_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.extremallyDisconnected_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.extremallyDisconnected_iff)

/-- `IndiscreteDouble X` is first countable iff `X` is first countable. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (IndiscreteDouble X) ↔ FirstCountableTopology X :=
  (KolmogorovQuotient.firstCountableTopology_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.firstCountableTopology_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.firstCountableTopology_iff)

/-- `IndiscreteDouble X` is Fréchet–Urysohn iff `X` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_iff :
    FrechetUrysohnSpace (IndiscreteDouble X) ↔ FrechetUrysohnSpace X :=
  (KolmogorovQuotient.frechetUrysohnSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.frechetUrysohnSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.frechetUrysohnSpace_iff)

/-- `IndiscreteDouble X` is fully T₄ iff `X` is fully T₄. -/
theorem fullyT4Space_iff : FullyT4Space (IndiscreteDouble X) ↔ FullyT4Space X :=
  (KolmogorovQuotient.fullyT4Space_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.fullyT4Space_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.fullyT4Space_iff)

/-- `IndiscreteDouble X` is hyperconnected iff `X` is hyperconnected. -/
theorem preirreducibleSpace_iff :
    PreirreducibleSpace (IndiscreteDouble X) ↔ PreirreducibleSpace X :=
  (KolmogorovQuotient.preirreducibleSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.preirreducibleSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.preirreducibleSpace_iff)

/-- `IndiscreteDouble X` is Lindelöf iff `X` is Lindelöf. -/
theorem lindelofSpace_iff : LindelofSpace (IndiscreteDouble X) ↔ LindelofSpace X :=
  (KolmogorovQuotient.lindelofSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.lindelofSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.lindelofSpace_iff)

/-- `IndiscreteDouble X` is locally compact iff `X` is locally compact. -/
theorem locallyCompactSpace_iff :
    LocallyCompactSpace (IndiscreteDouble X) ↔ LocallyCompactSpace X :=
  (KolmogorovQuotient.locallyCompactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.locallyCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.locallyCompactSpace_iff)

/-- `IndiscreteDouble X` is locally connected iff `X` is locally connected. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (IndiscreteDouble X) ↔ LocallyConnectedSpace X :=
  (KolmogorovQuotient.locallyConnectedSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.locallyConnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.locallyConnectedSpace_iff)

/-- `IndiscreteDouble X` is locally path connected iff `X` is locally path connected. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (IndiscreteDouble X) ↔ LocallyPathConnectedSpace X :=
  (KolmogorovQuotient.locallyPathConnectedSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.locallyPathConnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.locallyPathConnectedSpace_iff)

/-- `IndiscreteDouble X` is locally relatively compact iff `X` is. -/
theorem locallyRelativelyCompactSpace_iff :
    LocallyRelativelyCompactSpace (IndiscreteDouble X) ↔ LocallyRelativelyCompactSpace X :=
  (KolmogorovQuotient.locallyRelativelyCompactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.locallyRelativelyCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.locallyRelativelyCompactSpace_iff)

/-- `IndiscreteDouble X` is metacompact iff `X` is metacompact. -/
theorem metacompactSpace_iff : MetacompactSpace (IndiscreteDouble X) ↔ MetacompactSpace X :=
  (KolmogorovQuotient.metacompactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.metacompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.metacompactSpace_iff)

/-- `IndiscreteDouble X` is normal iff `X` is normal. -/
theorem normalSpace_iff : NormalSpace (IndiscreteDouble X) ↔ NormalSpace X :=
  (KolmogorovQuotient.normalSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.normalSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.normalSpace_iff)

/-- `IndiscreteDouble X` is paracompact iff `X` is paracompact. -/
theorem paracompactSpace_iff : ParacompactSpace (IndiscreteDouble X) ↔ ParacompactSpace X :=
  (KolmogorovQuotient.paracompactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.paracompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.paracompactSpace_iff)

/-- `IndiscreteDouble X` is path preconnected iff `X` is path preconnected. -/
theorem pathPreconnectedSpace_iff :
    PathPreconnectedSpace (IndiscreteDouble X) ↔ PathPreconnectedSpace X :=
  (KolmogorovQuotient.pathPreconnectedSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.pathPreconnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.pathPreconnectedSpace_iff)

/-- `IndiscreteDouble X` is perfectly normal iff `X` is perfectly normal. -/
theorem perfectlyNormalSpace_iff :
    PerfectlyNormalSpace (IndiscreteDouble X) ↔ PerfectlyNormalSpace X :=
  (KolmogorovQuotient.perfectlyNormalSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.perfectlyNormalSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.perfectlyNormalSpace_iff)

/-- `IndiscreteDouble X` is pseudocompact iff `X` is pseudocompact. -/
theorem pseudocompactSpace_iff :
    PseudocompactSpace (IndiscreteDouble X) ↔ PseudocompactSpace X :=
  (KolmogorovQuotient.pseudocompactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.pseudocompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.pseudocompactSpace_iff)

/-- `IndiscreteDouble X` is regular iff `X` is regular. -/
theorem regularSpace_iff : RegularSpace (IndiscreteDouble X) ↔ RegularSpace X :=
  (KolmogorovQuotient.regularSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.regularSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.regularSpace_iff)

/-- `IndiscreteDouble X` is second category iff `X` is second category. -/
theorem not_isMeagre_univ_iff :
    ¬ IsMeagre (univ : Set (IndiscreteDouble X)) ↔ ¬ IsMeagre (univ : Set X) :=
  (KolmogorovQuotient.not_isMeagre_univ_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.secondCategory_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.not_isMeagre_univ_iff)

/-- `IndiscreteDouble X` is second countable iff `X` is second countable. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (IndiscreteDouble X) ↔ SecondCountableTopology X :=
  (KolmogorovQuotient.secondCountableTopology_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.secondCountableTopology_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.secondCountableTopology_iff)

/-- `IndiscreteDouble X` is semiregular iff `X` is semiregular. -/
theorem semiregularSpace_iff : SemiregularSpace (IndiscreteDouble X) ↔ SemiregularSpace X :=
  (KolmogorovQuotient.semiregularSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.semiregularSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.semiregularSpace_iff)

/-- `IndiscreteDouble X` is separable iff `X` is separable. -/
theorem separableSpace_iff : SeparableSpace (IndiscreteDouble X) ↔ SeparableSpace X :=
  (KolmogorovQuotient.separableSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.separableSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.separableSpace_iff)

/-- `IndiscreteDouble X` is sequential iff `X` is sequential. -/
theorem sequentialSpace_iff : SequentialSpace (IndiscreteDouble X) ↔ SequentialSpace X :=
  (KolmogorovQuotient.sequentialSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.sequentialSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.sequentialSpace_iff)

/-- `IndiscreteDouble X` is sequentially compact iff `X` is sequentially compact. -/
theorem seqCompactSpace_iff : SeqCompactSpace (IndiscreteDouble X) ↔ SeqCompactSpace X :=
  (KolmogorovQuotient.seqCompactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.seqCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.seqCompactSpace_iff)

/-- `IndiscreteDouble X` is σ-compact iff `X` is σ-compact. -/
theorem sigmaCompactSpace_iff : SigmaCompactSpace (IndiscreteDouble X) ↔ SigmaCompactSpace X :=
  (KolmogorovQuotient.sigmaCompactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.sigmaCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.sigmaCompactSpace_iff)

/-- `IndiscreteDouble X` has a σ-locally finite base iff `X` does. -/
theorem sigmaLocallyFiniteBase_iff :
    SigmaLocallyFiniteBase (IndiscreteDouble X) ↔ SigmaLocallyFiniteBase X :=
  (KolmogorovQuotient.sigmaLocallyFiniteBase_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.sigmaLocallyFiniteBase_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.sigmaLocallyFiniteBase_iff)

/-- `IndiscreteDouble X` is strongly connected iff `X` is strongly connected. -/
theorem stronglyConnectedSpace_iff :
    StronglyConnectedSpace (IndiscreteDouble X) ↔ StronglyConnectedSpace X :=
  (KolmogorovQuotient.stronglyConnectedSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.stronglyConnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.stronglyConnectedSpace_iff)

/-- `IndiscreteDouble X` is ultraconnected iff `X` is ultraconnected. -/
theorem ultraconnectedSpace_iff :
    UltraconnectedSpace (IndiscreteDouble X) ↔ UltraconnectedSpace X :=
  (KolmogorovQuotient.ultraconnectedSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.ultraconnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.ultraconnectedSpace_iff)

/-- `IndiscreteDouble X` is weakly locally compact iff `X` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (IndiscreteDouble X) ↔ WeaklyLocallyCompactSpace X :=
  (KolmogorovQuotient.weaklyLocallyCompactSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.weaklyLocallyCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.weaklyLocallyCompactSpace_iff)

/-- `IndiscreteDouble X` is σ-locally compact iff `X` is. -/
theorem sigmaLocallyCompactSpace_iff :
    (SigmaCompactSpace (IndiscreteDouble X) ∧ WeaklyLocallyCompactSpace (IndiscreteDouble X)) ↔
      (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  and_congr sigmaCompactSpace_iff weaklyLocallyCompactSpace_iff

/-- `IndiscreteDouble X` is zero-dimensional iff `X` is zero-dimensional. -/
theorem zeroDimensionalSpace_iff :
    ZeroDimensionalSpace (IndiscreteDouble X) ↔ ZeroDimensionalSpace X :=
  (KolmogorovQuotient.zeroDimensionalSpace_iff (X := IndiscreteDouble X)).symm.trans
    ((Homeomorph.zeroDimensionalSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.zeroDimensionalSpace_iff)

-- Non-Kolmogorov-invariant transfers for `IndiscreteDouble`

omit [TopologicalSpace X] in
/-- `IndiscreteDouble X` is empty iff `X` is empty. -/
theorem isEmpty_iff : IsEmpty (IndiscreteDouble X) ↔ IsEmpty X :=
  ⟨fun h ↦ ⟨fun x ↦ h.false (x, b0)⟩, fun h ↦ ⟨fun p ↦ h.false p.1⟩⟩

/-- If `X` is nonempty, `IndiscreteDouble X` is not `T₀`. -/
theorem not_t0Space [Nonempty X] : ¬ T0Space (IndiscreteDouble X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  have h1 : Inseparable (x, b0.{u}) (x, b1.{u}) :=
    (Inseparable.refl x).prod
      (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance _ _)
  exact b0_ne_b1 (congrArg Prod.snd h1.eq)

/-- If `X` is nonempty, `IndiscreteDouble X` is not a subsingleton. -/
theorem not_subsingleton [Nonempty X] : ¬ Subsingleton (IndiscreteDouble X) :=
  fun _ ↦ not_t0Space (X := X) inferInstance

/-- `IndiscreteDouble X` is anticompact iff `X` is anticompact. -/
theorem anticompactSpace_iff : AnticompactSpace (IndiscreteDouble X) ↔ AnticompactSpace X := by
  constructor
  · intro h
    refine ⟨fun K hK ↦ ?_⟩
    have hKc : IsCompact (K ×ˢ (univ : Set IndiscreteBool.{u})) := hK.prod isCompact_univ
    have hfin := h.finite_of_isCompact _ hKc
    refine (hfin.image Prod.fst).subset fun x hx ↦ ⟨(x, b0), ⟨hx, trivial⟩, rfl⟩
  · intro h
    refine ⟨fun K hK ↦ ?_⟩
    have hfin : (Prod.fst '' K).Finite := h.finite_of_isCompact _ (hK.image continuous_fst)
    have hfin2 : ((Prod.fst '' K) ×ˢ (univ : Set IndiscreteBool.{u})).Finite :=
      hfin.prod (Set.toFinite _)
    exact hfin2.subset fun p hp ↦ ⟨⟨p, hp, rfl⟩, trivial⟩

/-- `IndiscreteDouble X` is always limit-point compact. -/
theorem limitPointCompact :
    ∀ s : Set (IndiscreteDouble X), s.Infinite → ∃ p, AccPt p (𝓟 s) := by
  intro s hs
  obtain ⟨⟨x, b⟩, hxb⟩ := hs.nonempty
  let b' : IndiscreteBool.{u} := ⟨!b.val⟩
  have hne : b ≠ b' := by
    intro h
    have h1 := congrArg IndiscreteBool.val h
    cases hb : b.val <;> simp [b', hb] at h1
  refine ⟨(x, b'), ?_⟩
  rw [accPt_iff_nhds]
  intro U hU
  obtain ⟨O, hOU, hOo, hmem⟩ := mem_nhds_iff.1 hU
  have hinsep : Inseparable (x, b') (x, b) :=
    (Inseparable.refl x).prod
      (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance _ _)
  exact ⟨(x, b), ⟨hOU ((hinsep.mem_open_iff hOo).1 hmem), hxb⟩,
    fun h ↦ hne (congrArg Prod.snd h)⟩

omit [TopologicalSpace X] in
/-- `IndiscreteDouble X` is countable iff `X` is countable. -/
theorem countable_iff : Countable (IndiscreteDouble X) ↔ Countable X :=
  ⟨fun _ ↦ Function.Injective.countable (f := fun x ↦ (x, b0.{u}))
      (fun _ _ h ↦ congrArg Prod.fst h),
    fun _ ↦ inferInstance⟩

omit [TopologicalSpace X] in
/-- `|IndiscreteDouble X| < 𝔠` iff `|X| < 𝔠`. -/
theorem card_lt_continuum_iff :
    #(IndiscreteDouble X) < continuum ↔ #X < continuum := by
  rw [mk_indiscreteDouble]
  have h2lt : (2 : Cardinal.{u}) < continuum :=
    lt_of_lt_of_le (by exact_mod_cast Cardinal.natCast_lt_aleph0 (n := 2))
      Cardinal.aleph0_le_continuum
  constructor
  · intro h
    exact lt_of_le_of_lt (Cardinal.le_mul_right (by norm_num)) h
  · intro h
    exact Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum h h2lt

omit [TopologicalSpace X] in
/-- `|IndiscreteDouble X| = 𝔠` iff `|X| = 𝔠`. -/
theorem card_eq_continuum_iff :
    #(IndiscreteDouble X) = continuum ↔ #X = continuum := by
  rw [mk_indiscreteDouble]
  have h2le : (2 : Cardinal.{u}) ≤ ℵ₀ :=
    (by exact_mod_cast Cardinal.natCast_lt_aleph0 (n := 2) : (2 : Cardinal.{u}) < ℵ₀).le
  constructor
  · intro h
    by_cases hinf : ℵ₀ ≤ #X
    · rwa [Cardinal.mul_eq_left hinf (h2le.trans hinf) (by norm_num)] at h
    · exfalso
      have hlt : #X * 2 < continuum :=
        Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum
          ((lt_of_not_ge hinf).trans_le Cardinal.aleph0_le_continuum)
          (lt_of_lt_of_le (by exact_mod_cast Cardinal.natCast_lt_aleph0 (n := 2))
            Cardinal.aleph0_le_continuum)
      exact hlt.ne h
  · intro h
    rw [h]
    exact Cardinal.mul_eq_left Cardinal.aleph0_le_continuum
      (h2le.trans Cardinal.aleph0_le_continuum) (by norm_num)

omit [TopologicalSpace X] in
/-- `|IndiscreteDouble X| ≤ 2^𝔠` iff `|X| ≤ 2^𝔠`. -/
theorem card_le_two_pow_continuum_iff :
    #(IndiscreteDouble X) ≤ 2 ^ continuum ↔ #X ≤ 2 ^ continuum := by
  rw [mk_indiscreteDouble]
  have hinf : ℵ₀ ≤ (2 : Cardinal.{u}) ^ continuum :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor continuum).le
  have h2le : (2 : Cardinal.{u}) ≤ ℵ₀ :=
    (by exact_mod_cast Cardinal.natCast_lt_aleph0 (n := 2) : (2 : Cardinal.{u}) < ℵ₀).le
  constructor
  · intro h
    exact (Cardinal.le_mul_right (by norm_num)).trans h
  · intro h
    exact (mul_le_mul_of_nonneg_right h (bot_le : (0 : Cardinal.{u}) ≤ 2)).trans
      (Cardinal.mul_eq_left hinf (h2le.trans hinf) (by norm_num)).le

/-- If `X` has at least two points, `IndiscreteDouble X` is not biconnected. -/
theorem not_biconnectedSpace [Nontrivial X] : ¬ BiconnectedSpace (IndiscreteDouble X) := by
  intro h
  have : PreconnectedSpace (IndiscreteDouble X) := h.toPreconnectedSpace
  have : PreconnectedSpace X := preconnectedSpace_iff.1 inferInstance
  let s : Set (IndiscreteDouble X) := (fun x ↦ (x, b0.{u})) '' Set.univ
  let t : Set (IndiscreteDouble X) := (fun x ↦ (x, b1.{u})) '' Set.univ
  have hs : IsPreconnected s :=
    PreconnectedSpace.isPreconnected_univ.image _
      (continuous_id.prodMk continuous_const).continuousOn
  have ht : IsPreconnected t :=
    PreconnectedSpace.isPreconnected_univ.image _
      (continuous_id.prodMk continuous_const).continuousOn
  have hdisj : Disjoint s t := by
    rw [Set.disjoint_left]
    rintro _ ⟨x, _, rfl⟩ ⟨y, _, hy⟩
    exact b0_ne_b1 (congrArg Prod.snd hy).symm
  have hcov : s ∪ t = Set.univ := by
    ext ⟨x, b⟩
    simp only [mem_union, mem_univ, iff_true, s, t, mem_image, true_and]
    rcases b with ⟨b⟩
    cases b
    · exact Or.inl ⟨x, rfl⟩
    · exact Or.inr ⟨x, rfl⟩
  obtain ⟨x, y, hxy⟩ := ‹Nontrivial X›
  rcases h.partition_subsingleton s t hs ht hdisj hcov with hss | hss
  · exact hxy (congrArg Prod.fst (hss ⟨x, trivial, rfl⟩ ⟨y, trivial, rfl⟩))
  · exact hxy (congrArg Prod.fst (hss ⟨x, trivial, rfl⟩ ⟨y, trivial, rfl⟩))

/-- `IndiscreteDouble X` has a countable dispersion set iff `X` is countable. -/
theorem hasCountableDispersionSet_iff :
    HasCountableDispersionSet (IndiscreteDouble X) ↔ Countable X := by
  constructor
  · intro ⟨D, hDc, hDt⟩
    have hsub : (Set.univ : Set X) ⊆ Prod.fst '' D := by
      intro x _
      by_contra hx
      let pair : Set (IndiscreteDouble X) := {(x, b0.{u}), (x, b1.{u})}
      have hpair_sub : pair ⊆ Dᶜ := by
        rintro p (rfl | rfl) hpD <;> exact hx ⟨_, hpD, rfl⟩
      have hpair_conn : IsPreconnected pair := by
        intro U V hUo hVo _ hneU hneV
        have hinsep : Inseparable (x, b0.{u}) (x, b1.{u}) :=
          (Inseparable.refl x).prod
            (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance _ _)
        obtain ⟨p, hp, hpU⟩ := hneU
        obtain ⟨q, hq, hqV⟩ := hneV
        have hp0 : (x, b0.{u}) ∈ U := by
          rcases hp with rfl | rfl
          · exact hpU
          · exact (hinsep.mem_open_iff hUo).2 hpU
        have hq0 : (x, b0.{u}) ∈ V := by
          rcases hq with rfl | rfl
          · exact hqV
          · exact (hinsep.mem_open_iff hVo).2 hqV
        exact ⟨(x, b0.{u}), mem_insert _ _, hp0, hq0⟩
      have heq := hDt pair hpair_sub hpair_conn (mem_insert _ _) (mem_insert_of_mem _ rfl)
      exact b0_ne_b1 (congrArg Prod.snd heq)
    have hcu : (Set.univ : Set X).Countable := (hDc.image Prod.fst).mono hsub
    exact Set.countable_univ_iff.1 hcu
  · intro _
    have : Countable (IndiscreteDouble X) := countable_iff.2 inferInstance
    infer_instance

/-- If `X` is arc connected and has at least two points, `IndiscreteDouble X` is arc connected. -/
theorem injectivelyPathConnectedSpace_of [InjectivelyPathConnectedSpace X] [Nontrivial X] :
    InjectivelyPathConnectedSpace (IndiscreteDouble X) where
  exists_injective_path p q hpq := by
    rcases p with ⟨x₁, c₁⟩
    rcases q with ⟨x₂, c₂⟩
    by_cases hx : x₁ = x₂
    · subst hx
      have hc : c₁ ≠ c₂ := fun h ↦ hpq (Prod.ext rfl h)
      obtain ⟨y, hy⟩ := exists_ne x₁
      obtain ⟨γ, hγinj⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₁ y hy.symm
      classical
      let clamp : ℝ → unitInterval := fun r ↦
        ⟨max 0 (min 1 r), le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
      have hclamp_cont : Continuous clamp :=
        Continuous.subtype_mk (continuous_const.max (continuous_const.min continuous_id)) _
      let f : unitInterval → X := fun t ↦
        if (t : ℝ) ≤ 1 / 2 then γ (clamp (2 * (t : ℝ))) else γ (clamp (2 - 2 * (t : ℝ)))
      let g : unitInterval → IndiscreteBool.{u} := fun t ↦
        if (t : ℝ) ≤ 1 / 2 then c₁ else c₂
      have hf_cont : Continuous f := by
        refine continuous_if_le continuous_subtypeVal continuous_const
          (γ.continuous.comp
            (hclamp_cont.comp (continuous_const.mul continuous_subtypeVal))).continuousOn
          (γ.continuous.comp (hclamp_cont.comp
            (continuous_const.sub (continuous_const.mul continuous_subtypeVal)))).continuousOn ?_
        intro t ht
        congr 1; ext; dsimp [clamp]; rw [ht]; norm_num
      refine ⟨⟨⟨fun t ↦ (f t, g t), hf_cont.prodMk continuous_top⟩, ?_, ?_⟩, ?_⟩
      · ext
        · simp only [f, show ((0 : unitInterval) : ℝ) ≤ 1 / 2 by norm_num, ↓reduceIte]
          have : clamp (2 * ((0 : unitInterval) : ℝ)) = 0 := by ext; simp only [Icc.coe_zero,
              mul_zero, zero_le_one, inf_of_le_right, max_self, clamp]
          rw [this, γ.source]
        · simp only [g, show ((0 : unitInterval) : ℝ) ≤ 1 / 2 by norm_num, ↓reduceIte]
      · ext
        · simp only [f, show ¬ ((1 : unitInterval) : ℝ) ≤ 1 / 2 by norm_num, ↓reduceIte]
          have : clamp (2 - 2 * ((1 : unitInterval) : ℝ)) = 0 := by ext; simp only [Icc.coe_one,
              mul_one, sub_self, zero_le_one, inf_of_le_right, max_self, Icc.coe_zero, clamp]
          rw [this, γ.source]
        · simp only [g, show ¬ ((1 : unitInterval) : ℝ) ≤ 1 / 2 by norm_num, ↓reduceIte]
      · intro s t hst
        have h1 : f s = f t := congrArg Prod.fst hst
        have h2 : g s = g t := congrArg Prod.snd hst
        by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
        · simp only [f, hs, ht, ↓reduceIte] at h1
          have hval := congrArg Subtype.val (hγinj h1)
          simp only [clamp, min_eq_right (by linarith : 2 * (s : ℝ) ≤ 1),
            max_eq_right (by linarith [s.property.1] : (0 : ℝ) ≤ 2 * (s : ℝ)),
            min_eq_right (by linarith : 2 * (t : ℝ) ≤ 1),
            max_eq_right (by linarith [t.property.1] : (0 : ℝ) ≤ 2 * (t : ℝ))] at hval
          ext; linarith
        · simp only [g, hs, ht, ↓reduceIte] at h2; exact False.elim (hc h2)
        · simp only [g, hs, ht, ↓reduceIte] at h2; exact False.elim (hc h2.symm)
        · simp only [f, hs, ht, ↓reduceIte] at h1
          have hval := congrArg Subtype.val (hγinj h1)
          simp only [clamp, min_eq_right (by linarith : 2 - 2 * (s : ℝ) ≤ 1),
            max_eq_right (by linarith [s.property.2] : (0 : ℝ) ≤ 2 - 2 * (s : ℝ)),
            min_eq_right (by linarith : 2 - 2 * (t : ℝ) ≤ 1),
            max_eq_right (by linarith [t.property.2] : (0 : ℝ) ≤ 2 - 2 * (t : ℝ))] at hval
          ext; linarith
    · obtain ⟨γ, hγinj⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₁ x₂ hx
      classical
      let g : unitInterval → IndiscreteBool.{u} := fun t ↦ if t = 1 then c₂ else c₁
      refine ⟨⟨⟨fun t ↦ (γ t, g t), γ.continuous.prodMk continuous_top⟩, ?_, ?_⟩, ?_⟩
      · ext
        · exact γ.source
        · simp only [zero_ne_one, ↓reduceIte, g]
      · ext
        · exact γ.target
        · simp only [↓reduceIte, g]
      · intro s t hst
        exact hγinj (congrArg Prod.fst hst)

end IndiscreteDouble

/-! ### Single-point indiscrete blow-up: `SinglePointBlowUp X` -/

/-- Duplicates a single point of a nonempty space `X` into an indiscrete pair;
empty when `X` is empty. -/
inductive SinglePointBlowUp (X : Type u) : Type u
  | dup (h : Nonempty X) : SinglePointBlowUp X
  | of (x : X) : SinglePointBlowUp X

namespace SinglePointBlowUp

variable {X : Type u}

/-- Retraction collapsing the blown-up point back to `Classical.choice h`. -/
noncomputable def retract : SinglePointBlowUp X → X
  | dup h => Classical.choice h
  | of x => x

@[simp]
theorem retract_of (x : X) : retract (of x) = x := rfl

@[simp]
theorem retract_dup (h : Nonempty X) : retract (dup h) = Classical.choice h := rfl

theorem of_injective : Function.Injective (of (X := X)) := fun _ _ h ↦ of.inj h

theorem retract_surjective : Function.Surjective (retract (X := X)) := fun x ↦ ⟨of x, rfl⟩

/-- The topology on `SinglePointBlowUp X` is induced by `retract`. -/
noncomputable instance [TopologicalSpace X] : TopologicalSpace (SinglePointBlowUp X) :=
  TopologicalSpace.induced retract inferInstance

section Topological

variable [TopologicalSpace X]

theorem isInducing_retract : IsInducing (retract (X := X)) := ⟨rfl⟩

theorem continuous_retract : Continuous (retract (X := X)) := isInducing_retract.continuous

theorem isEmbedding_of : IsEmbedding (of (X := X)) where
  eq_induced := by
    change _ = TopologicalSpace.induced of (TopologicalSpace.induced retract _)
    rw [induced_compose]
    exact induced_id.symm
  injective := of_injective

theorem continuous_of : Continuous (of (X := X)) := isEmbedding_of.continuous

/-- The Kolmogorov quotient of `SinglePointBlowUp X` is homeomorphic to `SeparationQuotient X`. -/
noncomputable def separationQuotientEquiv (X : Type u) [TopologicalSpace X] :
    SeparationQuotient (SinglePointBlowUp X) ≃ₜ SeparationQuotient X where
  toFun := SeparationQuotient.lift (SeparationQuotient.mk ∘ retract) fun _ _ h ↦
    SeparationQuotient.mk_eq_mk.2 (h.map continuous_retract)
  invFun := SeparationQuotient.lift (SeparationQuotient.mk ∘ of) fun _ _ h ↦
    SeparationQuotient.mk_eq_mk.2 (h.map continuous_of)
  left_inv z := by
    obtain ⟨w, rfl⟩ := SeparationQuotient.surjective_mk z
    cases w with
    | of x => rfl
    | dup h =>
      exact SeparationQuotient.mk_eq_mk.2
        (isInducing_retract.inseparable_iff.1 (Inseparable.refl _))
  right_inv z := by
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
    rfl
  continuous_toFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp continuous_retract)
  continuous_invFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp continuous_of)

-- All 40 Kolmogorov-invariant properties transfer in one line each.

/-- `SinglePointBlowUp X` is coherent iff `X` is coherent. -/
theorem coherentSpace_iff : CoherentSpace (SinglePointBlowUp X) ↔ CoherentSpace X :=
  (KolmogorovQuotient.coherentSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.coherentSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.coherentSpace_iff)

/-- `SinglePointBlowUp X` is compact iff `X` is compact. -/
theorem compactSpace_iff : CompactSpace (SinglePointBlowUp X) ↔ CompactSpace X :=
  (KolmogorovQuotient.compactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.compactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.compactSpace_iff)

/-- `SinglePointBlowUp X` is completely normal iff `X` is completely normal. -/
theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (SinglePointBlowUp X) ↔ CompletelyNormalSpace X :=
  (KolmogorovQuotient.completelyNormalSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.completelyNormalSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.completelyNormalSpace_iff)

/-- `SinglePointBlowUp X` is completely regular iff `X` is completely regular. -/
theorem completelyRegularSpace_iff :
    CompletelyRegularSpace (SinglePointBlowUp X) ↔ CompletelyRegularSpace X :=
  (KolmogorovQuotient.completelyRegularSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.completelyRegularSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.completelyRegularSpace_iff)

/-- `SinglePointBlowUp X` is preconnected iff `X` is preconnected. -/
theorem preconnectedSpace_iff : PreconnectedSpace (SinglePointBlowUp X) ↔ PreconnectedSpace X :=
  (KolmogorovQuotient.preconnectedSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.preconnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.preconnectedSpace_iff)

/-- `SinglePointBlowUp X` satisfies the countable chain condition iff `X` does. -/
theorem countableChainCondition_iff :
    (∀ S : Set (Set (SinglePointBlowUp X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  (KolmogorovQuotient.countableChainCondition_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.countableChainCondition_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.countableChainCondition_iff)

/-- `SinglePointBlowUp X` has countable tightness iff `X` does. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (SinglePointBlowUp X) ↔ CountablyTightSpace X :=
  (KolmogorovQuotient.countablyTightSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.countablyTightSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.countablyTightSpace_iff)

/-- `SinglePointBlowUp X` is countably compact iff `X` is countably compact. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (SinglePointBlowUp X) ↔ CountablyCompactSpace X :=
  (KolmogorovQuotient.countablyCompactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.countablyCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.countablyCompactSpace_iff)

/-- `SinglePointBlowUp X` is countably metacompact iff `X` is countably metacompact. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (SinglePointBlowUp X) ↔ CountablyMetacompactSpace X :=
  (KolmogorovQuotient.countablyMetacompactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.countablyMetacompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.countablyMetacompactSpace_iff)

/-- `SinglePointBlowUp X` is countably paracompact iff `X` is countably paracompact. -/
theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (SinglePointBlowUp X) ↔ CountablyParacompactSpace X :=
  (KolmogorovQuotient.countablyParacompactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.countablyParacompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.countablyParacompactSpace_iff)

/-- `SinglePointBlowUp X` is extremally disconnected iff `X` is extremally disconnected. -/
theorem extremallyDisconnected_iff :
    ExtremallyDisconnected (SinglePointBlowUp X) ↔ ExtremallyDisconnected X :=
  (KolmogorovQuotient.extremallyDisconnected_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.extremallyDisconnected_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.extremallyDisconnected_iff)

/-- `SinglePointBlowUp X` is first countable iff `X` is first countable. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (SinglePointBlowUp X) ↔ FirstCountableTopology X :=
  (KolmogorovQuotient.firstCountableTopology_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.firstCountableTopology_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.firstCountableTopology_iff)

/-- `SinglePointBlowUp X` is Fréchet–Urysohn iff `X` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_iff :
    FrechetUrysohnSpace (SinglePointBlowUp X) ↔ FrechetUrysohnSpace X :=
  (KolmogorovQuotient.frechetUrysohnSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.frechetUrysohnSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.frechetUrysohnSpace_iff)

/-- `SinglePointBlowUp X` is fully T₄ iff `X` is fully T₄. -/
theorem fullyT4Space_iff : FullyT4Space (SinglePointBlowUp X) ↔ FullyT4Space X :=
  (KolmogorovQuotient.fullyT4Space_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.fullyT4Space_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.fullyT4Space_iff)

/-- `SinglePointBlowUp X` is hyperconnected iff `X` is hyperconnected. -/
theorem preirreducibleSpace_iff :
    PreirreducibleSpace (SinglePointBlowUp X) ↔ PreirreducibleSpace X :=
  (KolmogorovQuotient.preirreducibleSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.preirreducibleSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.preirreducibleSpace_iff)

/-- `SinglePointBlowUp X` is Lindelöf iff `X` is Lindelöf. -/
theorem lindelofSpace_iff : LindelofSpace (SinglePointBlowUp X) ↔ LindelofSpace X :=
  (KolmogorovQuotient.lindelofSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.lindelofSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.lindelofSpace_iff)

/-- `SinglePointBlowUp X` is locally compact iff `X` is locally compact. -/
theorem locallyCompactSpace_iff :
    LocallyCompactSpace (SinglePointBlowUp X) ↔ LocallyCompactSpace X :=
  (KolmogorovQuotient.locallyCompactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.locallyCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.locallyCompactSpace_iff)

/-- `SinglePointBlowUp X` is locally connected iff `X` is locally connected. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (SinglePointBlowUp X) ↔ LocallyConnectedSpace X :=
  (KolmogorovQuotient.locallyConnectedSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.locallyConnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.locallyConnectedSpace_iff)

/-- `SinglePointBlowUp X` is locally path connected iff `X` is locally path connected. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (SinglePointBlowUp X) ↔ LocallyPathConnectedSpace X :=
  (KolmogorovQuotient.locallyPathConnectedSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.locallyPathConnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.locallyPathConnectedSpace_iff)

/-- `SinglePointBlowUp X` is locally relatively compact iff `X` is. -/
theorem locallyRelativelyCompactSpace_iff :
    LocallyRelativelyCompactSpace (SinglePointBlowUp X) ↔ LocallyRelativelyCompactSpace X :=
  (KolmogorovQuotient.locallyRelativelyCompactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.locallyRelativelyCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.locallyRelativelyCompactSpace_iff)

/-- `SinglePointBlowUp X` is metacompact iff `X` is metacompact. -/
theorem metacompactSpace_iff : MetacompactSpace (SinglePointBlowUp X) ↔ MetacompactSpace X :=
  (KolmogorovQuotient.metacompactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.metacompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.metacompactSpace_iff)

/-- `SinglePointBlowUp X` is normal iff `X` is normal. -/
theorem normalSpace_iff : NormalSpace (SinglePointBlowUp X) ↔ NormalSpace X :=
  (KolmogorovQuotient.normalSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.normalSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.normalSpace_iff)

/-- `SinglePointBlowUp X` is paracompact iff `X` is paracompact. -/
theorem paracompactSpace_iff : ParacompactSpace (SinglePointBlowUp X) ↔ ParacompactSpace X :=
  (KolmogorovQuotient.paracompactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.paracompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.paracompactSpace_iff)

/-- `SinglePointBlowUp X` is path preconnected iff `X` is path preconnected. -/
theorem pathPreconnectedSpace_iff :
    PathPreconnectedSpace (SinglePointBlowUp X) ↔ PathPreconnectedSpace X :=
  (KolmogorovQuotient.pathPreconnectedSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.pathPreconnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.pathPreconnectedSpace_iff)

/-- `SinglePointBlowUp X` is perfectly normal iff `X` is perfectly normal. -/
theorem perfectlyNormalSpace_iff :
    PerfectlyNormalSpace (SinglePointBlowUp X) ↔ PerfectlyNormalSpace X :=
  (KolmogorovQuotient.perfectlyNormalSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.perfectlyNormalSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.perfectlyNormalSpace_iff)

/-- `SinglePointBlowUp X` is pseudocompact iff `X` is pseudocompact. -/
theorem pseudocompactSpace_iff :
    PseudocompactSpace (SinglePointBlowUp X) ↔ PseudocompactSpace X :=
  (KolmogorovQuotient.pseudocompactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.pseudocompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.pseudocompactSpace_iff)

/-- `SinglePointBlowUp X` is regular iff `X` is regular. -/
theorem regularSpace_iff : RegularSpace (SinglePointBlowUp X) ↔ RegularSpace X :=
  (KolmogorovQuotient.regularSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.regularSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.regularSpace_iff)

/-- `SinglePointBlowUp X` is second category iff `X` is second category. -/
theorem not_isMeagre_univ_iff :
    ¬ IsMeagre (univ : Set (SinglePointBlowUp X)) ↔ ¬ IsMeagre (univ : Set X) :=
  (KolmogorovQuotient.not_isMeagre_univ_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.secondCategory_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.not_isMeagre_univ_iff)

/-- `SinglePointBlowUp X` is second countable iff `X` is second countable. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (SinglePointBlowUp X) ↔ SecondCountableTopology X :=
  (KolmogorovQuotient.secondCountableTopology_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.secondCountableTopology_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.secondCountableTopology_iff)

/-- `SinglePointBlowUp X` is semiregular iff `X` is semiregular. -/
theorem semiregularSpace_iff : SemiregularSpace (SinglePointBlowUp X) ↔ SemiregularSpace X :=
  (KolmogorovQuotient.semiregularSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.semiregularSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.semiregularSpace_iff)

/-- `SinglePointBlowUp X` is separable iff `X` is separable. -/
theorem separableSpace_iff : SeparableSpace (SinglePointBlowUp X) ↔ SeparableSpace X :=
  (KolmogorovQuotient.separableSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.separableSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.separableSpace_iff)

/-- `SinglePointBlowUp X` is sequential iff `X` is sequential. -/
theorem sequentialSpace_iff : SequentialSpace (SinglePointBlowUp X) ↔ SequentialSpace X :=
  (KolmogorovQuotient.sequentialSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.sequentialSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.sequentialSpace_iff)

/-- `SinglePointBlowUp X` is sequentially compact iff `X` is sequentially compact. -/
theorem seqCompactSpace_iff : SeqCompactSpace (SinglePointBlowUp X) ↔ SeqCompactSpace X :=
  (KolmogorovQuotient.seqCompactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.seqCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.seqCompactSpace_iff)

/-- `SinglePointBlowUp X` is σ-compact iff `X` is σ-compact. -/
theorem sigmaCompactSpace_iff : SigmaCompactSpace (SinglePointBlowUp X) ↔ SigmaCompactSpace X :=
  (KolmogorovQuotient.sigmaCompactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.sigmaCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.sigmaCompactSpace_iff)

/-- `SinglePointBlowUp X` has a σ-locally finite base iff `X` does. -/
theorem sigmaLocallyFiniteBase_iff :
    SigmaLocallyFiniteBase (SinglePointBlowUp X) ↔ SigmaLocallyFiniteBase X :=
  (KolmogorovQuotient.sigmaLocallyFiniteBase_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.sigmaLocallyFiniteBase_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.sigmaLocallyFiniteBase_iff)

/-- `SinglePointBlowUp X` is strongly connected iff `X` is strongly connected. -/
theorem stronglyConnectedSpace_iff :
    StronglyConnectedSpace (SinglePointBlowUp X) ↔ StronglyConnectedSpace X :=
  (KolmogorovQuotient.stronglyConnectedSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.stronglyConnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.stronglyConnectedSpace_iff)

/-- `SinglePointBlowUp X` is ultraconnected iff `X` is ultraconnected. -/
theorem ultraconnectedSpace_iff :
    UltraconnectedSpace (SinglePointBlowUp X) ↔ UltraconnectedSpace X :=
  (KolmogorovQuotient.ultraconnectedSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.ultraconnectedSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.ultraconnectedSpace_iff)

/-- `SinglePointBlowUp X` is weakly locally compact iff `X` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (SinglePointBlowUp X) ↔ WeaklyLocallyCompactSpace X :=
  (KolmogorovQuotient.weaklyLocallyCompactSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.weaklyLocallyCompactSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.weaklyLocallyCompactSpace_iff)

/-- `SinglePointBlowUp X` is σ-locally compact iff `X` is. -/
theorem sigmaLocallyCompactSpace_iff :
    (SigmaCompactSpace (SinglePointBlowUp X) ∧ WeaklyLocallyCompactSpace (SinglePointBlowUp X)) ↔
      (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  and_congr sigmaCompactSpace_iff weaklyLocallyCompactSpace_iff

/-- `SinglePointBlowUp X` is zero-dimensional iff `X` is zero-dimensional. -/
theorem zeroDimensionalSpace_iff :
    ZeroDimensionalSpace (SinglePointBlowUp X) ↔ ZeroDimensionalSpace X :=
  (KolmogorovQuotient.zeroDimensionalSpace_iff (X := SinglePointBlowUp X)).symm.trans
    ((Homeomorph.zeroDimensionalSpace_iff (separationQuotientEquiv X)).trans
      KolmogorovQuotient.zeroDimensionalSpace_iff)

-- Non-Kolmogorov-invariant transfers for `SinglePointBlowUp`

omit [TopologicalSpace X] in
/-- `SinglePointBlowUp X` is empty iff `X` is empty. -/
theorem isEmpty_iff : IsEmpty (SinglePointBlowUp X) ↔ IsEmpty X :=
  ⟨fun h ↦ ⟨fun x ↦ h.false (of x)⟩,
    fun h ↦ ⟨fun w ↦ match w with
      | of x => h.false x
      | dup hne => h.false (Classical.choice hne)⟩⟩

/-- If `X` is nonempty, `SinglePointBlowUp X` is not `T₀`. -/
theorem not_t0Space [h : Nonempty X] : ¬ T0Space (SinglePointBlowUp X) := by
  intro _
  have hinsep : Inseparable (dup h) (of (Classical.choice h)) :=
    isInducing_retract.inseparable_iff.1 (Inseparable.refl _)
  cases hinsep.eq

/-- If `X` is nonempty, `SinglePointBlowUp X` is not a subsingleton. -/
theorem not_subsingleton [Nonempty X] : ¬ Subsingleton (SinglePointBlowUp X) :=
  fun _ ↦ not_t0Space (X := X) inferInstance

/-- `SinglePointBlowUp X` is anticompact iff `X` is anticompact. -/
theorem anticompactSpace_iff : AnticompactSpace (SinglePointBlowUp X) ↔ AnticompactSpace X := by
  constructor
  · intro h
    refine ⟨fun K hK ↦ ?_⟩
    have hfin := h.finite_of_isCompact (of '' K) (hK.image continuous_of)
    exact hfin.of_finite_image of_injective.injOn
  · intro h
    refine ⟨fun K hK ↦ ?_⟩
    have hfin : (retract '' K).Finite := h.finite_of_isCompact _ (hK.image continuous_retract)
    have hsub : K ⊆ (of '' (retract '' K)) ∪ {w | ∃ hne, w = dup hne} := by
      intro w hw
      cases w with
      | of x => exact Or.inl ⟨x, ⟨of x, hw, rfl⟩, rfl⟩
      | dup hne => exact Or.inr ⟨hne, rfl⟩
    have hdups : ({w : SinglePointBlowUp X | ∃ hne, w = dup hne}).Finite :=
      Set.Subsingleton.finite (by rintro _ ⟨h₁, rfl⟩ _ ⟨h₂, rfl⟩; rfl)
    exact ((hfin.image of).union hdups).subset hsub

/-- `SinglePointBlowUp X` is limit-point compact iff `X` is limit-point compact. -/
theorem limitPointCompact_iff :
    (∀ s : Set (SinglePointBlowUp X), s.Infinite → ∃ w, AccPt w (𝓟 s)) ↔
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  constructor
  · intro h s hs
    have hne : Nonempty X := ⟨hs.nonempty.some⟩
    let p₀ := Classical.choice hne
    let s' := s \ {p₀}
    have hs' : s'.Infinite := hs.sdiff (finite_singleton p₀)
    obtain ⟨w, hw⟩ := h (of '' s') (hs'.image of_injective.injOn)
    refine ⟨retract w, ?_⟩
    rw [accPt_iff_nhds] at hw ⊢
    intro U hU
    obtain ⟨z, ⟨hzU, ⟨y, hys', rfl⟩⟩, hzw⟩ :=
      hw (retract ⁻¹' U) (continuous_retract.continuousAt hU)
    refine ⟨y, ⟨hzU, hys'.1⟩, ?_⟩
    intro hyw
    cases w with
    | of x => exact hzw (congrArg of hyw)
    | dup hne' =>
      have : y = p₀ := hyw
      exact hys'.2 (mem_singleton_iff.2 this)
  · intro h s hs
    have hdups : ({w : SinglePointBlowUp X | ∃ hne, w = dup hne}).Finite :=
      Set.Subsingleton.finite (by rintro _ ⟨h₁, rfl⟩ _ ⟨h₂, rfl⟩; rfl)
    have hof_inf : (of ⁻¹' s).Infinite := by
      intro hfin
      have hsub : s ⊆ of '' (of ⁻¹' s) ∪ {w | ∃ hne, w = dup hne} := by
        intro w hw
        cases w with
        | of x => exact Or.inl ⟨x, hw, rfl⟩
        | dup hne => exact Or.inr ⟨hne, rfl⟩
      exact hs (((hfin.image of).union hdups).subset hsub)
    obtain ⟨x, hx⟩ := h (of ⁻¹' s) hof_inf
    refine ⟨of x, ?_⟩
    rw [accPt_iff_nhds] at hx ⊢
    intro U hU
    obtain ⟨y, ⟨hyU, hys⟩, hyx⟩ := hx (of ⁻¹' U) (continuous_of.continuousAt hU)
    exact ⟨of y, ⟨hyU, hys⟩, fun heq ↦ hyx (of_injective heq)⟩

omit [TopologicalSpace X] in
/-- `SinglePointBlowUp X` is countable iff `X` is countable. -/
theorem countable_iff : Countable (SinglePointBlowUp X) ↔ Countable X := by
  constructor
  · intro _; exact of_injective.countable
  · intro _
    by_cases h : Nonempty X
    · let e : Option X ≃ SinglePointBlowUp X :=
        { toFun := fun o ↦ match o with | none => dup h | some x => of x
          invFun := fun w ↦ match w with | dup _ => none | of x => some x
          left_inv := fun o ↦ by cases o <;> rfl
          right_inv := fun w ↦ by cases w <;> rfl }
      exact e.countable_iff.1 inferInstance
    · have : IsEmpty X := not_nonempty_iff.1 h
      have : IsEmpty (SinglePointBlowUp X) := isEmpty_iff.2 inferInstance
      infer_instance

omit [TopologicalSpace X] in
private theorem mk_eq_add_one [h : Nonempty X] : #(SinglePointBlowUp X) = #X + 1 := by
  let e : SinglePointBlowUp X ≃ Option X :=
    { toFun := fun w ↦ match w with | dup _ => none | of x => some x
      invFun := fun o ↦ match o with | none => dup h | some x => of x
      left_inv := fun w ↦ by cases w <;> rfl
      right_inv := fun o ↦ by cases o <;> rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_option]

omit [TopologicalSpace X] in
/-- `|SinglePointBlowUp X| < 𝔠` iff `|X| < 𝔠`. -/
theorem card_lt_continuum_iff : #(SinglePointBlowUp X) < continuum ↔ #X < continuum := by
  by_cases h : Nonempty X
  · rw [mk_eq_add_one]
    constructor
    · intro hlt; exact lt_of_le_of_lt le_self_add hlt
    · intro hlt
      exact Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hlt
        (lt_of_lt_of_le Cardinal.one_lt_aleph0 Cardinal.aleph0_le_continuum)
  · have : IsEmpty X := not_nonempty_iff.1 h
    have : IsEmpty (SinglePointBlowUp X) := isEmpty_iff.2 inferInstance
    simp only [mk_eq_zero]

omit [TopologicalSpace X] in
/-- `|SinglePointBlowUp X| = 𝔠` iff `|X| = 𝔠`. -/
theorem card_eq_continuum_iff : #(SinglePointBlowUp X) = continuum ↔ #X = continuum := by
  by_cases h : Nonempty X
  · rw [mk_eq_add_one]
    constructor
    · intro heq
      by_cases hinf : ℵ₀ ≤ #X
      · rwa [Cardinal.add_eq_left hinf (Cardinal.one_lt_aleph0.le.trans hinf)] at heq
      · exfalso
        have hlt : #X + 1 < continuum :=
          Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum
            ((lt_of_not_ge hinf).trans_le Cardinal.aleph0_le_continuum)
            (lt_of_lt_of_le Cardinal.one_lt_aleph0 Cardinal.aleph0_le_continuum)
        exact hlt.ne heq
    · intro heq
      rw [heq]
      exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum
        (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_le_continuum)
  · have : IsEmpty X := not_nonempty_iff.1 h
    have : IsEmpty (SinglePointBlowUp X) := isEmpty_iff.2 inferInstance
    simp only [mk_eq_zero]

omit [TopologicalSpace X] in
/-- `|SinglePointBlowUp X| ≤ 2^𝔠` iff `|X| ≤ 2^𝔠`. -/
theorem card_le_two_pow_continuum_iff :
    #(SinglePointBlowUp X) ≤ 2 ^ continuum ↔ #X ≤ 2 ^ continuum := by
  by_cases h : Nonempty X
  · rw [mk_eq_add_one]
    have hinf : ℵ₀ ≤ (2 : Cardinal.{u}) ^ continuum :=
      Cardinal.aleph0_le_continuum.trans (Cardinal.cantor continuum).le
    constructor
    · intro hle; exact le_self_add.trans hle
    · intro hle
      exact (add_le_add hle le_rfl).trans
        (Cardinal.add_eq_left hinf (Cardinal.one_lt_aleph0.le.trans hinf)).le
  · have : IsEmpty X := not_nonempty_iff.1 h
    have : IsEmpty (SinglePointBlowUp X) := isEmpty_iff.2 inferInstance
    simp only [mk_eq_zero, zero_le]

/-- `SinglePointBlowUp X` has a countable dispersion set iff `X` does. -/
theorem hasCountableDispersionSet_iff :
    HasCountableDispersionSet (SinglePointBlowUp X) ↔ HasCountableDispersionSet X := by
  constructor
  · intro ⟨D, hDc, hDt⟩
    refine ⟨of ⁻¹' D, hDc.preimage of_injective, ?_⟩
    intro s hs hsc
    have hsub : of '' s ⊆ Dᶜ := by
      rintro _ ⟨x, hx, rfl⟩ hxD; exact hs hx hxD
    have hss := hDt (of '' s) hsub (hsc.image _ continuous_of.continuousOn)
    intro a ha b hb
    exact of_injective (hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
  · intro ⟨D, hDc, hDt⟩
    have hdups : ({w : SinglePointBlowUp X | ∃ hne, w = dup hne}).Countable :=
      (Set.Subsingleton.finite (by rintro _ ⟨h₁, rfl⟩ _ ⟨h₂, rfl⟩; rfl)).countable
    refine ⟨of '' D ∪ {w | ∃ hne, w = dup hne}, (hDc.image _).union hdups, ?_⟩
    intro s hs hsc
    have hsub : retract '' s ⊆ Dᶜ := by
      rintro _ ⟨w, hw, rfl⟩ hwD
      cases w with
      | of x => exact hs hw (Or.inl ⟨x, hwD, rfl⟩)
      | dup hne => exact hs hw (Or.inr ⟨hne, rfl⟩)
    have hss := hDt (retract '' s) hsub (hsc.image _ continuous_retract.continuousOn)
    intro a ha b hb
    have hreq : retract a = retract b := hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
    cases a with
    | dup hne => exact False.elim (hs ha (Or.inr ⟨hne, rfl⟩))
    | of xa =>
      cases b with
      | dup hne => exact False.elim (hs hb (Or.inr ⟨hne, rfl⟩))
      | of xb => exact congrArg of hreq

/-- If `SinglePointBlowUp X` is biconnected, then `X` is biconnected. -/
theorem biconnectedSpace_of [hb : BiconnectedSpace (SinglePointBlowUp X)] :
    BiconnectedSpace X where
  isPreconnected_univ := (preconnectedSpace_iff.1 hb.toPreconnectedSpace).isPreconnected_univ
  partition_subsingleton s t hs ht hdisj hcov := by
    have hpre_conn : ∀ u : Set X, IsPreconnected u → IsPreconnected (retract ⁻¹' u) := by
      intro u hu U V hUo hVo hucov hneU hneV
      obtain ⟨U', hU'o, rfl⟩ := isInducing_retract.isOpen_iff.1 hUo
      obtain ⟨V', hV'o, rfl⟩ := isInducing_retract.isOpen_iff.1 hVo
      obtain ⟨a, hau, haU⟩ := hneU
      obtain ⟨b, hbu, hbV⟩ := hneV
      obtain ⟨x, hxu, hxU, hxV⟩ := hu U' V' hU'o hV'o
        (fun y hy ↦ hucov (a := of y) hy)
        ⟨retract a, hau, haU⟩ ⟨retract b, hbu, hbV⟩
      exact ⟨of x, hxu, hxU, hxV⟩
    rcases hb.partition_subsingleton (retract ⁻¹' s) (retract ⁻¹' t)
        (hpre_conn s hs) (hpre_conn t ht) (hdisj.preimage _)
        (by rw [← preimage_union, hcov, preimage_univ]) with h | h
    · left
      rw [← Set.image_preimage_eq s retract_surjective]
      exact h.image _
    · right
      rw [← Set.image_preimage_eq t retract_surjective]
      exact h.image _

/-- If `SinglePointBlowUp X` has a dispersion point, then `X` has a dispersion point. -/
theorem hasDispersionPoint_of [hd : HasDispersionPoint (SinglePointBlowUp X)] :
    HasDispersionPoint X where
  isPreconnected_univ := (preconnectedSpace_iff.1 hd.toPreconnectedSpace).isPreconnected_univ
  exists_point := by
    obtain ⟨w, hw⟩ := hd.exists_point
    refine ⟨retract w, ?_⟩
    intro s hs hsc
    have hsub : of '' s ⊆ ({w}ᶜ : Set (SinglePointBlowUp X)) := by
      rintro _ ⟨x, hx, rfl⟩ hxw
      rw [mem_singleton_iff] at hxw
      exact hs hx (mem_singleton_iff.2 (congrArg retract hxw))
    have hss := hw (of '' s) hsub (hsc.image _ continuous_of.continuousOn)
    intro a ha b hb
    exact of_injective (hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

end Topological

end SinglePointBlowUp

end TopologyByExample
