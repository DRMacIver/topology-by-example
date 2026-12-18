/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Spaces.BouquetCore
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStick
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Spaces.LeafBundle002
public import TopologyByExample.Spaces.LeafBundle003
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SparseTwin022
public import TopologyByExample.Spaces.SparseTwin033
public import TopologyByExample.Spaces.SparseTwin051
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CofinitePairs
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.ParticularPointTopologies
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.SparseTwin062
import Mathlib.Tactic.TypeStar

/-!
# Completions of near-complete ZFC spaces

This module proves targeted missing property facts on existing ZFC spaces so that they become
complete on the active disjoint-sum semilattice coordinates:

* `fort-two-to-c` and `compactification-discrete-supercontinuum`: failure of local orderability
  and cozero-complementedness;
* `telophase`, `deleted-tychonoff-plank`, `particular-point-countable`, and
  `rational-sequence-topology`: finite covering dimension (true or false);
* `closed-ordinal-c-plus`: failure of strong KC;
* `figure-eight` and the four `circle-cross-tailed-figure-eight*` spaces: failure of local
  orderability;
* `sorgenfrey-line`: van Douwen D-space;
* `cofinite-power-set-reals`: failure of weight at most `𝔠`;
* `antipodal-sign-triples`: failure of semiregularity;
* `fortissimo-two-to-c`: failure of local orderability;
* `cofinite-left-ray-rationals`: homogeneity and failure of strong local homogeneity;
* `cofinite-refinement-gap-grid`: coherence;
* `free-ultrafilter-topology` and `double-pointed-cocountable`: strong local homogeneity.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter Function
open scoped unitInterval Cardinal

namespace TopologyByExample.SemilatticeSeedCompletions

/-- No well-founded order admits a strictly decreasing `ℕ`-indexed sequence. -/
private theorem not_strictAnti_of_wellFoundedLT {α : Type*} [LinearOrder α] [WellFoundedLT α]
    {f : ℕ → α} (hf : StrictAnti f) : False := by
  have hne : (range f).Nonempty := ⟨f 0, 0, rfl⟩
  obtain ⟨n, hn⟩ := wellFounded_lt.min_mem (range f) hne
  exact wellFounded_lt.not_lt_min (range f) (mem_range_self (n + 1))
    (hn ▸ hf (Nat.lt_succ_self n))

/-! ### 1. One-point compactifications of uncountable discrete spaces -/

/-- The one-point compactification of an uncountable discrete space is not cozero-complemented:
a countably infinite subset of the discrete part is a cozero set whose cozero complement would
have to contain the uncountable remainder and therefore meet the countably infinite set. -/
private theorem not_cozeroComplementedSpace_onePoint_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] [Uncountable X] :
    ¬CozeroComplementedSpace (OnePoint X) := by
  rintro ⟨hCC⟩
  let e : ℕ → X := Infinite.natEmbedding X
  have he : Injective e := (Infinite.natEmbedding X).injective
  let U : Set (OnePoint X) := range (fun n : ℕ ↦ (e n : OnePoint X))
  have hU_coz : IsCozero U := by
    classical
    let f : OnePoint X → ℝ := fun z ↦ match z with
      | OnePoint.infty => 0
      | OnePoint.some x =>
          if h : ∃ n : ℕ, e n = x then (1 : ℝ) / (((Classical.choose h : ℕ) : ℝ) + 1) else 0
    have hf_cont : Continuous f := by
      rw [continuous_iff_continuousAt]
      intro z
      cases z with
      | infty =>
        rw [ContinuousAt, Metric.tendsto_nhds]
        intro ε hε
        obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
        let F : Set X := e '' {n : ℕ | n < N}
        have hFfin : F.Finite := (Set.finite_lt_nat N).image e
        have hopen : IsOpen ((OnePoint.some '' F)ᶜ : Set (OnePoint X)) := by
          rw [OnePoint.isOpen_iff_of_mem (by simp)]
          refine ⟨isClosed_discrete _, ?_⟩
          have : (OnePoint.some ⁻¹' (OnePoint.some '' F)ᶜ : Set X)ᶜ = F := by
            ext x; simp only [preimage_compl, compl_compl, mem_preimage, mem_image,
                OnePoint.some_eq_iff, exists_eq_right]
          rw [this]
          exact hFfin.isCompact
        refine Filter.mem_of_superset (hopen.mem_nhds (by simp)) fun w hw ↦ ?_
        cases w with
        | infty => simpa only [one_div, dist_zero_right, Real.norm_eq_abs, mem_ofPred_eq, abs_zero,
            gt_iff_lt, f] using hε
        | coe x =>
          change dist (f (OnePoint.some x)) (f OnePoint.infty) < ε
          simp only [Real.dist_eq, f, sub_zero]
          split_ifs with hx
          · have hge : N ≤ Classical.choose hx := by
              by_contra hlt
              push Not at hlt
              exact hw ⟨x, ⟨Classical.choose hx, hlt, Classical.choose_spec hx⟩, rfl⟩
            have hpos : (0 : ℝ) < ((Classical.choose hx : ℕ) : ℝ) + 1 := by positivity
            rw [abs_of_pos (div_pos one_pos hpos), div_lt_iff₀ hpos]
            have h1 : (1 : ℝ) < (N : ℝ) * ε := (div_lt_iff₀ hε).mp hN
            have h2 : (N : ℝ) ≤ ((Classical.choose hx : ℕ) : ℝ) + 1 := by
              exact_mod_cast (hge.trans (Nat.le_succ _))
            nlinarith
          · simpa only [abs_zero, gt_iff_lt] using hε
      | coe x =>
        have hsing : IsOpen ({(x : OnePoint X)} : Set (OnePoint X)) := by
          simpa using OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({x} : Set X))
        rw [ContinuousAt, Filter.tendsto_def]
        intro S hS
        exact Filter.mem_of_superset (hsing.mem_nhds rfl) fun w hw ↦ by
          rcases hw
          exact mem_preimage.mpr (mem_of_mem_nhds hS)
    have hzero : f ⁻¹' {0} = Uᶜ := by
      ext z
      cases z with
      | infty => simp only [one_div, mem_preimage, mem_singleton_iff, mem_compl_iff, mem_range,
          OnePoint.coe_ne_infty, exists_const, not_false_eq_true, f, U]
      | coe x =>
        simp only [U, mem_compl_iff, mem_range, OnePoint.coe_eq_coe, mem_preimage,
          mem_singleton_iff, f]
        split_ifs with hx
        · have hpos : (1 : ℝ) / (((Classical.choose hx : ℕ) : ℝ) + 1) ≠ 0 := by positivity
          exact ⟨fun h ↦ absurd h hpos, fun h ↦ absurd hx h⟩
        · exact ⟨fun _ ↦ hx, fun _ ↦ rfl⟩
    exact ⟨f, hf_cont, hzero⟩
  obtain ⟨V, hVcoz, hUV, hUVdense⟩ := hCC U hU_coz
  obtain ⟨g, hg_cont, hg_zero⟩ := hVcoz
  have hV_eq : V = {z | g z ≠ 0} := by
    ext z
    have hiff : g z = 0 ↔ z ∉ V := by
      have := iff_of_eq (congrArg (z ∈ ·) hg_zero)
      simpa only [mem_compl_iff, mem_preimage, mem_singleton_iff] using this
    exact ⟨fun hv h0 ↦ hiff.mp h0 hv, fun hne ↦ by_contra fun hv ↦ hne (hiff.mpr hv)⟩
  have hsub : ∀ x : X, (x : OnePoint X) ∉ U → (x : OnePoint X) ∈ V := by
    intro x hxU
    have hopen : IsOpen ({(x : OnePoint X)} : Set (OnePoint X)) := by
      simpa using OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({x} : Set X))
    obtain ⟨w, hw1, hw2⟩ := dense_iff_inter_open.mp hUVdense _ hopen ⟨(x : OnePoint X), rfl⟩
    cases hw1
    exact hw2.resolve_left hxU
  by_cases hginf : g OnePoint.infty = 0
  · have hcount : {x : X | g (x : OnePoint X) ≠ 0}.Countable := by
      have hunion : {x : X | g (x : OnePoint X) ≠ 0} =
          ⋃ n : ℕ, {x : X | (1 : ℝ) / ((n : ℝ) + 1) ≤ |g (x : OnePoint X)|} := by
        ext x
        simp only [mem_ofPred_eq, mem_iUnion]
        constructor
        · intro hx
          obtain ⟨n, hn⟩ := exists_nat_gt (1 / |g (x : OnePoint X)|)
          have hpos : (0 : ℝ) < |g (x : OnePoint X)| := abs_pos.mpr hx
          refine ⟨n, ?_⟩
          rw [div_le_iff₀ (by positivity)]
          have h1 : 1 < (n : ℝ) * |g (x : OnePoint X)| := (div_lt_iff₀ hpos).mp hn
          nlinarith
        · rintro ⟨n, hn⟩ h0
          rw [h0, abs_zero] at hn
          have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
          linarith
      rw [hunion]
      refine countable_iUnion fun n ↦ ?_
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      have hnhds :
          {z : OnePoint X | |g z| < 1 / ((n : ℝ) + 1)} ∈ 𝓝 (OnePoint.infty : OnePoint X) := by
        have hopen : IsOpen {z : OnePoint X | |g z| < 1 / ((n : ℝ) + 1)} :=
          isOpen_lt (continuous_abs.comp hg_cont) continuous_const
        exact hopen.mem_nhds (by simpa [hginf] using hpos)
      obtain ⟨W, hWsub, hWo, hWinf⟩ := mem_nhds_iff.mp hnhds
      have hcomp : IsCompact (OnePoint.some ⁻¹' W : Set X)ᶜ :=
        ((OnePoint.isOpen_iff_of_mem hWinf).mp hWo).2
      have hfin : (OnePoint.some ⁻¹' W : Set X)ᶜ.Finite := hcomp.finite_of_discrete
      refine (hfin.subset fun x hx hmem ↦ ?_).countable
      have hlt : |g (x : OnePoint X)| < 1 / ((n : ℝ) + 1) := hWsub hmem
      linarith [show (1 : ℝ) / ((n : ℝ) + 1) ≤ |g (x : OnePoint X)| from hx]
    have hUcount : (OnePoint.some ⁻¹' U : Set X).Countable := by
      have : OnePoint.some ⁻¹' U = range e := by ext x; simp only [mem_preimage, mem_range,
          OnePoint.some_eq_iff, U]
      rw [this]; exact countable_range e
    have hall : (univ : Set X).Countable := by
      refine (hUcount.union hcount).mono fun x _ ↦ ?_
      by_cases hxU : (x : OnePoint X) ∈ U
      · exact Or.inl hxU
      · have hv : (x : OnePoint X) ∈ {z | g z ≠ 0} := hV_eq ▸ hsub x hxU
        exact Or.inr hv
    exact not_countable_iff.mpr inferInstance (countable_univ_iff.mp hall)
  · have hopen : IsOpen V := by
      rw [hV_eq]
      exact isOpen_ne_fun hg_cont continuous_const
    have hinfV : (OnePoint.infty : OnePoint X) ∈ V := by rw [hV_eq]; exact hginf
    have hfin : (OnePoint.some ⁻¹' V : Set X)ᶜ.Finite :=
      ((OnePoint.isOpen_iff_of_mem hinfV).mp hopen).2.finite_of_discrete
    have hinfU : (range e).Infinite := Set.infinite_range_of_injective he
    obtain ⟨x, ⟨n, rfl⟩, hxV⟩ := (hinfU.sdiff hfin).nonempty
    have hxV' : (e n : OnePoint X) ∈ V := by
      by_contra hnot; exact hxV hnot
    exact disjoint_left.mp hUV ⟨n, rfl⟩ hxV'

/-- `FortTwoToC.Space` is not locally orderable. -/
theorem fortTwoToC_not_locallyOrderableSpace :
    ¬LocallyOrderableSpace FortTwoToC.Space := by
  have : Uncountable (Set ℝ) := (singleton_injective (α := ℝ)).uncountable
  have : Uncountable (WithDiscreteTopology (Set ℝ)) :=
    (WithTopology.equiv (Set ℝ) ⊥).symm.injective.uncountable
  exact LocalOrder.fort

/-- `FortTwoToC.Space` is not cozero-complemented. -/
theorem fortTwoToC_not_cozeroComplementedSpace :
    ¬CozeroComplementedSpace FortTwoToC.Space := by
  have : Uncountable (Set ℝ) := (singleton_injective (α := ℝ)).uncountable
  have : Uncountable (WithDiscreteTopology (Set ℝ)) :=
    (WithTopology.equiv (Set ℝ) ⊥).symm.injective.uncountable
  exact not_cozeroComplementedSpace_onePoint_discrete

/-- `OnePoint DiscreteSuperContinuum` is not locally orderable. -/
theorem compactificationDiscreteSuperContinuum_not_locallyOrderableSpace :
    ¬LocallyOrderableSpace (OnePoint SizeTwoGapResolutions.DiscreteSuperContinuum) := by
  have : Uncountable SizeTwoGapResolutions.DiscreteSuperContinuum :=
    SizeTwoGapResolutions.discreteSuperContinuum_uncountable
  exact LocalOrder.fort

/-- `OnePoint DiscreteSuperContinuum` is not cozero-complemented. -/
theorem compactificationDiscreteSuperContinuum_not_cozeroComplementedSpace :
    ¬CozeroComplementedSpace (OnePoint SizeTwoGapResolutions.DiscreteSuperContinuum) := by
  have : Uncountable SizeTwoGapResolutions.DiscreteSuperContinuum :=
    SizeTwoGapResolutions.discreteSuperContinuum_uncountable
  exact not_cozeroComplementedSpace_onePoint_discrete

/-! ### 2. Finite-dimensionality of `Telophase`, `DeletedTychonoffPlank`,
`ClosedExtension ℕ`, and `RationalSequence` -/

/-- If a space is covered by two open subspaces of covering dimension at most `n`, then it has
covering dimension at most `2 * n + 1`. -/
private theorem coveringDimLe_of_two_open_cover {X : Type*} [TopologicalSpace X] {n : ℕ}
    {O₁ O₂ : Set X} (hO₁ : IsOpen O₁) (hO₂ : IsOpen O₂) (hcov : O₁ ∪ O₂ = univ)
    (hd₁ : CoveringDimLe O₁ n) (hd₂ : CoveringDimLe O₂ n) :
    CoveringDimLe X (2 * n + 1) := by
  intro m U hUo hUcov
  obtain ⟨V₁, hV₁o, hV₁U, hV₁cov, hV₁ord⟩ := hd₁ m (fun i ↦ Subtype.val ⁻¹' U i)
    (fun i ↦ (hUo i).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, hUcov, preimage_univ])
  obtain ⟨V₂, hV₂o, hV₂U, hV₂cov, hV₂ord⟩ := hd₂ m (fun i ↦ Subtype.val ⁻¹' U i)
    (fun i ↦ (hUo i).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, hUcov, preimage_univ])
  refine ⟨fun i ↦ Subtype.val '' V₁ i ∪ Subtype.val '' V₂ i, fun i ↦ ?_, fun i ↦ ?_, ?_, fun x ↦ ?_⟩
  · exact (hO₁.isOpenEmbedding_subtypeVal.isOpenMap _ (hV₁o i)).union
      (hO₂.isOpenEmbedding_subtypeVal.isOpenMap _ (hV₂o i))
  · refine union_subset ?_ ?_
    · rintro _ ⟨a, ha, rfl⟩; exact hV₁U i ha
    · rintro _ ⟨a, ha, rfl⟩; exact hV₂U i ha
  · apply eq_univ_of_forall
    intro x
    rcases (show x ∈ O₁ ∪ O₂ by rw [hcov]; trivial) with hx₁ | hx₂
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hV₁cov.symm ▸ mem_univ (⟨x, hx₁⟩ : O₁))
      exact mem_iUnion.mpr ⟨i, Or.inl ⟨⟨x, hx₁⟩, hi, rfl⟩⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hV₂cov.symm ▸ mem_univ (⟨x, hx₂⟩ : O₂))
      exact mem_iUnion.mpr ⟨i, Or.inr ⟨⟨x, hx₂⟩, hi, rfl⟩⟩
  · have hsub : {i : Fin m | x ∈ Subtype.val '' V₁ i ∪ Subtype.val '' V₂ i} ⊆
        {i : Fin m | x ∈ Subtype.val '' V₁ i} ∪ {i : Fin m | x ∈ Subtype.val '' V₂ i} :=
      fun _ h ↦ h
    have h1 : {i : Fin m | x ∈ Subtype.val '' V₁ i}.ncard ≤ n + 1 := by
      by_cases hx₁ : x ∈ O₁
      · have heq : {i : Fin m | x ∈ Subtype.val '' V₁ i} =
            {i : Fin m | (⟨x, hx₁⟩ : O₁) ∈ V₁ i} := by
          ext i; simp only [mem_ofPred_eq, mem_image, Subtype.exists]
          exact ⟨fun ⟨a, ha, hmem, heq⟩ ↦ by cases heq; exact hmem,
            fun h ↦ ⟨x, hx₁, h, rfl⟩⟩
        rw [heq]; exact hV₁ord ⟨x, hx₁⟩
      · have hemp : {i : Fin m | x ∈ Subtype.val '' V₁ i} = ∅ := by
          ext i; simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false]
          rintro ⟨⟨a, ha⟩, _, rfl⟩; exact hx₁ ha
        rw [hemp, ncard_empty]; omega
    have h2 : {i : Fin m | x ∈ Subtype.val '' V₂ i}.ncard ≤ n + 1 := by
      by_cases hx₂ : x ∈ O₂
      · have heq : {i : Fin m | x ∈ Subtype.val '' V₂ i} =
            {i : Fin m | (⟨x, hx₂⟩ : O₂) ∈ V₂ i} := by
          ext i; simp only [mem_ofPred_eq, mem_image, Subtype.exists]
          exact ⟨fun ⟨a, ha, hmem, heq⟩ ↦ by cases heq; exact hmem,
            fun h ↦ ⟨x, hx₂, h, rfl⟩⟩
        rw [heq]; exact hV₂ord ⟨x, hx₂⟩
      · have hemp : {i : Fin m | x ∈ Subtype.val '' V₂ i} = ∅ := by
          ext i; simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false]
          rintro ⟨⟨a, ha⟩, _, rfl⟩; exact hx₂ ha
        rw [hemp, ncard_empty]; omega
    calc {i : Fin m | x ∈ Subtype.val '' V₁ i ∪ Subtype.val '' V₂ i}.ncard
        ≤ ({i : Fin m | x ∈ Subtype.val '' V₁ i} ∪ {i : Fin m | x ∈ Subtype.val '' V₂ i}).ncard :=
          ncard_le_ncard hsub
      _ ≤ {i : Fin m | x ∈ Subtype.val '' V₁ i}.ncard +
            {i : Fin m | x ∈ Subtype.val '' V₂ i}.ncard :=
          ncard_union_le _ _
      _ ≤ (n + 1) + (n + 1) := Nat.add_le_add h1 h2
      _ = (2 * n + 1) + 1 := by omega

/-- The telophase space is finite-dimensional, being covered by two open copies of `[0, 1]`. -/
theorem telophase_finiteDimensionalSpace : FiniteDimensionalSpace Telophase := by
  obtain ⟨⟨e₁⟩, ⟨e₂⟩⟩ := Telophase.nonempty_homeomorph_compl_endpoint
  have hdI : DimAtMostOneSpace unitInterval := CWManifolds.unitInterval_dimAtMostOne
  have hd₁ : DimAtMostOneSpace ({WithOrigins.origin true}ᶜ : Set Telophase) :=
    (Homeomorph.dimAtMostOneSpace_iff e₁).mpr hdI
  have hd₂ : DimAtMostOneSpace ({WithOrigins.origin false}ᶜ : Set Telophase) :=
    (Homeomorph.dimAtMostOneSpace_iff e₂).mpr hdI
  have : T1Space Telophase := Telophase.t1Space
  have hO₁ : IsOpen ({WithOrigins.origin true}ᶜ : Set Telophase) := isClosed_singleton.isOpen_compl
  have hO₂ : IsOpen ({WithOrigins.origin false}ᶜ : Set Telophase) := isClosed_singleton.isOpen_compl
  have hcov :
      ({WithOrigins.origin true}ᶜ : Set Telophase) ∪ {WithOrigins.origin false}ᶜ = univ := by
    ext z
    simp only [mem_union, mem_compl_iff, mem_singleton_iff, mem_univ, iff_true]
    by_cases h : z = WithOrigins.origin true
    · right; rw [h]; exact WithOrigins.origin_injective.ne (by decide)
    · exact Or.inl h
  exact ⟨3, coveringDimLe_of_two_open_cover hO₁ hO₂ hcov hd₁.out hd₂.out⟩

/-- Every zero-dimensional compact Hausdorff space has covering dimension `0`. -/
private theorem coveringDimLe_zero_of_compact_zeroDim {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [ZeroDimensionalSpace X] : CoveringDimLe X 0 := by
  intro m U hUo hUcov
  have hcl : ∀ x : X, ∃ (i : Fin m) (W : Set X), IsClopen W ∧ x ∈ W ∧ W ⊆ U i := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov.symm ▸ mem_univ x)
    obtain ⟨W, hWc, hxW, hWU⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hi (hUo i)
    exact ⟨i, W, hWc, hxW, hWU⟩
  choose idx W hWc hxW hWU using hcl
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover W (fun x ↦ (hWc x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxW x⟩)
  classical
  let A : Fin m → Set X := fun i ↦ ⋃ x ∈ F, if idx x = i then W x else ∅
  have hAcl : ∀ i, IsClopen (A i) := fun i ↦ by
    refine ⟨isClosed_biUnion_finset (s := F) fun x _ ↦ ?_, isOpen_biUnion fun x _ ↦ ?_⟩
    · split_ifs
      · exact (hWc x).isClosed
      · exact isClosed_empty
    · split_ifs
      · exact (hWc x).isOpen
      · exact isOpen_empty
  have hAU : ∀ i, A i ⊆ U i := fun i z hz ↦ by
    obtain ⟨x, _, hzx⟩ := mem_iUnion₂.mp hz
    split_ifs at hzx with h
    · exact h ▸ hWU x hzx
    · exact False.elim hzx
  have hAcov : (⋃ i, A i) = univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨x, hxF, hzx⟩ := mem_iUnion₂.mp (hFcov (mem_univ z))
    exact mem_iUnion.mpr ⟨idx x, mem_iUnion₂.mpr ⟨x, hxF, by simpa only [↓reduceIte] using hzx⟩⟩
  let V : Fin m → Set X := fun i ↦ A i \ ⋃ j : {j : Fin m // j < i}, A j.val
  have hVo : ∀ i, IsOpen (V i) := fun i ↦
    (hAcl i).isOpen.sdiff (isClosed_iUnion_of_finite fun j ↦ (hAcl j.val).isClosed)
  refine ⟨V, hVo, fun i ↦ sdiff_subset.trans (hAU i), ?_, fun x ↦ ?_⟩
  · apply eq_univ_of_forall
    intro x
    have hex : ∃ k : ℕ, ∃ hk : k < m, x ∈ A ⟨k, hk⟩ := by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hAcov.symm ▸ mem_univ x)
      exact ⟨i.val, i.isLt, hi⟩
    let k := Nat.find hex
    obtain ⟨hk, hxk⟩ := Nat.find_spec hex
    refine mem_iUnion.mpr ⟨⟨k, hk⟩, hxk, ?_⟩
    simp only [mem_iUnion, not_exists]
    rintro ⟨j, hj⟩ hxj
    exact Nat.find_min hex hj ⟨j.isLt, hxj⟩
  · have hsub : {i : Fin m | x ∈ V i}.Subsingleton := by
      intro i hi j hj
      by_contra hne
      rcases lt_or_gt_of_ne hne with hij | hji
      · exact hj.2 (mem_iUnion.mpr ⟨⟨i, hij⟩, hi.1⟩)
      · exact hi.2 (mem_iUnion.mpr ⟨⟨j, hji⟩, hj.1⟩)
    rcases hsub.eq_empty_or_singleton with h | ⟨i, h⟩ <;> simp [h]

/-- Every finite open cover of `OmegaOne` has a member containing a tail `Ioi γ`. -/
private theorem exists_tail_subset_of_finite_open_cover_omegaOne {m : ℕ}
    (U : Fin m → Set OmegaOne) (hUo : ∀ i, IsOpen (U i)) (hUcov : (⋃ i, U i) = univ) :
    ∃ (i : Fin m) (γ : OmegaOne), Ioi γ ⊆ U i := by
  by_contra hno
  push Not at hno
  have hstep : ∀ i : Fin m, ∀ γ : OmegaOne, ∃ β > γ, β ∉ U i := fun i γ ↦ by
    obtain ⟨β, hβ1, hβ2⟩ := not_subset.mp (hno i γ)
    exact ⟨β, hβ1, hβ2⟩
  cases m with
  | zero =>
    have : (⊥ : OmegaOne) ∈ (⋃ i : Fin 0, U i) := hUcov.symm ▸ mem_univ _
    simp only [iUnion_of_empty, mem_empty_iff_false] at this
  | succ m =>
    let seq : ℕ → OmegaOne := Nat.rec ⊥ fun n a ↦
      Classical.choose (hstep ⟨n % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ a)
    have hgt : ∀ n, seq n < seq (n + 1) := fun n ↦
      (Classical.choose_spec (hstep ⟨n % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ (seq n))).1
    have hnot : ∀ n, seq (n + 1) ∉ U ⟨n % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ := fun n ↦
      (Classical.choose_spec (hstep ⟨n % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ (seq n))).2
    have hmono : StrictMono seq := strictMono_nat_of_lt_succ hgt
    obtain ⟨L, hL⟩ := OmegaOne.bddAbove_of_countable (countable_range seq)
    let supL : OmegaOne := sSup (range seq)
    have hle : ∀ n, seq n ≤ supL := fun n ↦ le_csSup ⟨L, hL⟩ ⟨n, rfl⟩
    have hlt : ∀ n, seq n < supL := fun n ↦ (hgt n).trans_le (hle (n + 1))
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov.symm ▸ mem_univ supL)
    have hnhds : U i ∈ 𝓝 supL := (hUo i).mem_nhds hi
    obtain ⟨a, ha, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hnhds ⟨seq 0, hlt 0⟩
    have hnotub : ¬(∀ n, seq n ≤ a) := fun hall ↦
      ha.not_ge (csSup_le (range_nonempty seq) (forall_mem_range.mpr hall))
    push Not at hnotub
    obtain ⟨n₀, hn₀⟩ := hnotub
    let n := (n₀ + 1) * (m + 1) + i.val
    have hge : n₀ ≤ n :=
      (Nat.le_succ n₀).trans
        ((Nat.le_mul_of_pos_right _ (Nat.succ_pos m)).trans (Nat.le_add_right _ _))
    have hmod : n % (m + 1) = i.val := by
      rw [Nat.add_mod, Nat.mul_mod_left, zero_add, Nat.mod_mod, Nat.mod_eq_of_lt i.isLt]
    have hmem : seq (n + 1) ∈ Ioc a supL :=
      ⟨hn₀.trans (hmono (Nat.lt_succ_of_le hge)), hle (n + 1)⟩
    have hin : seq (n + 1) ∈ U i := hIoc hmem
    have hnot' := hnot n
    have hi_eq : (⟨n % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ : Fin (m + 1)) = i :=
      Fin.ext hmod
    rw [hi_eq] at hnot'
    exact hnot' hin

/-- Every closed initial segment `[⊥, γ] × (ℕ ∪ {∞})` in `DeletedTychonoffPlank` is
zero-dimensional: basic product neighbourhoods of clopen intervals in `OmegaOne` and clopen
neighbourhoods in `OnePoint ℕ` form a clopen basis. -/
private theorem zeroDimensional_left_plank (γ : OmegaOne) :
    ZeroDimensionalSpace {p : DeletedTychonoffPlank // ∃ a : OmegaOne, p.val.1 = a ∧ a ≤ γ} := by
  let L : Set DeletedTychonoffPlank := {p | ∃ a : OmegaOne, p.val.1 = a ∧ a ≤ γ}
  have hclopen_ord : ∀ (a : OmegaOne) (U : Set OmegaOne), IsOpen U → a ∈ U →
      ∃ V : Set OmegaOne, IsClopen V ∧ a ∈ V ∧ V ⊆ U := by
    intro a U hUo haU
    have hnhds : U ∈ 𝓝 a := hUo.mem_nhds haU
    by_cases hbot : a = ⊥
    · refine ⟨{⊥}, ⟨isClosed_singleton, ?_⟩, hbot, singleton_subset_iff.mpr (hbot ▸ haU)⟩
      have heq : ({⊥} : Set OmegaOne) = Iio (Order.succ ⊥) := by
        ext x; simp only [mem_singleton_iff, Order.Iio_succ, Iic_bot]
      rw [heq]; exact isOpen_Iio
    · obtain ⟨b, hba, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hnhds ⟨⊥, bot_lt_iff_ne_bot.mpr hbot⟩
      refine ⟨Ioc b a, ⟨?_, ?_⟩, ⟨hba, le_rfl⟩, hIoc⟩
      · have heq : Ioc b a = Ici (Order.succ b) ∩ Iic a := by
          ext x; simp only [mem_Ioc, Order.Ici_succ, mem_inter_iff, mem_Ioi, mem_Iic]
        rw [heq]; exact isClosed_Ici.inter isClosed_Iic
      · have heq : Ioc b a = Ioo b (Order.succ a) := by
          ext x; simp only [mem_Ioc, Order.Ioo_succ_right]
        rw [heq]; exact isOpen_Ioo
  have hclopen_nat : ∀ (k : OnePoint ℕ) (W : Set (OnePoint ℕ)), IsOpen W → k ∈ W →
      ∃ V : Set (OnePoint ℕ), IsClopen V ∧ k ∈ V ∧ V ⊆ W := by
    intro k W hWo hkW
    cases k with
    | coe n =>
      have hopen : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
        simpa using OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({n} : Set ℕ))
      exact ⟨{(n : OnePoint ℕ)}, ⟨isClosed_singleton, hopen⟩, rfl, singleton_subset_iff.mpr hkW⟩
    | infty =>
      have hfin : (OnePoint.some ⁻¹' W : Set ℕ)ᶜ.Finite :=
        ((OnePoint.isOpen_iff_of_mem hkW).mp hWo).2.finite_of_discrete
      let V : Set (OnePoint ℕ) := (OnePoint.some '' (OnePoint.some ⁻¹' W : Set ℕ)ᶜ)ᶜ
      have hVcl : IsClosed V := by
        rw [isClosed_compl_iff]
        exact OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)
      have hVop : IsOpen V := by
        rw [OnePoint.isOpen_iff_of_mem (by simp [V])]
        refine ⟨isClosed_discrete _, ?_⟩
        have : (OnePoint.some ⁻¹' V : Set ℕ)ᶜ = (OnePoint.some ⁻¹' W : Set ℕ)ᶜ := by
          ext n; simp only [preimage_compl, compl_compl, mem_preimage, mem_image, mem_compl_iff,
              OnePoint.some_eq_iff, exists_eq_right, V]
        rw [this]; exact hfin.isCompact
      refine ⟨V, ⟨hVcl, hVop⟩, by simp [V], fun z hz ↦ ?_⟩
      cases z with
      | infty => exact hkW
      | coe n =>
        by_contra hnot
        exact hz ⟨n, hnot, rfl⟩
  have hB : IsTopologicalBasis
      {V : Set {p : DeletedTychonoffPlank // p ∈ L} | IsClopen V} := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hxU hUo ↦ ?_
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨W', hW'o, rfl⟩ := isOpen_induced_iff.mp hWo
    obtain ⟨A, B, hAo, hBo, hxA, hxB, hAB⟩ := isOpen_prod_iff.mp hW'o x.val.val.1 x.val.val.2 hxU
    obtain ⟨a, ha_eq, _⟩ := x.property
    have haA : a ∈ OnePoint.some ⁻¹' A := by simpa only [mem_preimage, ha_eq] using hxA
    obtain ⟨V₁, hV₁cl, haV₁, hV₁A⟩ := hclopen_ord a _ (hAo.preimage OnePoint.continuous_coe) haA
    obtain ⟨V₂, hV₂cl, hxV₂, hV₂B⟩ := hclopen_nat x.val.val.2 B hBo hxB
    let V : Set {p : DeletedTychonoffPlank // p ∈ L} :=
      {y | y.val.val.1 ∈ OnePoint.some '' V₁ ∧ y.val.val.2 ∈ V₂}
    have hV₁_clopen : IsClopen (OnePoint.some '' (V₁ ∩ Iic γ) : Set (OnePoint OmegaOne)) := by
      have hK : IsCompact (V₁ ∩ Iic γ) := (OmegaOne.isCompact_Iic γ).of_isClosed_subset
        (hV₁cl.isClosed.inter isClosed_Iic) inter_subset_right
      have hIic_open : IsOpen (Iic γ : Set OmegaOne) := by
        have heq : (Iic γ : Set OmegaOne) = Iio (Order.succ γ) := by ext z; simp only [mem_Iic,
            Order.Iio_succ]
        rw [heq]; exact isOpen_Iio
      exact ⟨(hK.image OnePoint.continuous_coe).isClosed,
        OnePoint.isOpen_image_coe.mpr (hV₁cl.isOpen.inter hIic_open)⟩
    have hV_eq : V = (fun y : {p : DeletedTychonoffPlank // p ∈ L} ↦ y.val.val.1) ⁻¹'
        (OnePoint.some '' (V₁ ∩ Iic γ)) ∩
        (fun y : {p : DeletedTychonoffPlank // p ∈ L} ↦ y.val.val.2) ⁻¹' V₂ := by
      ext y
      obtain ⟨ay, hay_eq, hay_le⟩ := y.property
      simp only [V, mem_ofPred_eq, mem_inter_iff, mem_preimage, mem_image, hay_eq,
        OnePoint.coe_eq_coe, exists_eq_right]
      exact ⟨fun ⟨h1, h2⟩ ↦ ⟨⟨h1, hay_le⟩, h2⟩, fun ⟨⟨h1, _⟩, h2⟩ ↦ ⟨h1, h2⟩⟩
    have hVcl : IsClopen V := by
      rw [hV_eq]
      exact (hV₁_clopen.preimage
        (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))).inter
        (hV₂cl.preimage (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)))
    refine ⟨V, hVcl, ⟨⟨a, haV₁, ha_eq.symm⟩, hxV₂⟩, fun y ⟨⟨ay, hayV₁, hay_eq⟩, hyV₂⟩ ↦ ?_⟩
    exact hAB ⟨hay_eq ▸ hV₁A hayV₁, hV₂B hyV₂⟩
  exact ZeroDimensionalSpace.of_isTopologicalBasis (fun _ h ↦ h) hB

/-- The deleted Tychonoff plank has covering dimension at most `1`, hence is finite-dimensional. -/
theorem deletedTychonoffPlank_finiteDimensionalSpace :
    FiniteDimensionalSpace DeletedTychonoffPlank := by
  refine ⟨1, fun m U hUo hUcov ↦ ?_⟩
  -- Top edge cover gives an index `i*` and `β₀ : OmegaOne` with `Ioi β₀ × {∞} ⊆ U i*`.
  obtain ⟨iTop, β₀, hTop⟩ := exists_tail_subset_of_finite_open_cover_omegaOne
    (fun i ↦ (fun a ↦ DeletedTychonoffPlank.mkCoe a OnePoint.infty) ⁻¹' U i)
    (fun i ↦ (hUo i).preimage (DeletedTychonoffPlank.continuous_mkCoe_left OnePoint.infty))
    (by rw [← preimage_iUnion, hUcov, preimage_univ])
  -- Each horizontal row `(∞, n)` lies in some `U (j n)` and hence contains a tail `(α n, ∞] × {n}`.
  have hrow : ∀ n : ℕ, ∃ (j : Fin m) (α : OmegaOne),
      ∀ x : OnePoint OmegaOne, (∀ a : OmegaOne, x = a → α < a) →
        DeletedTychonoffPlank.mkNat x n ∈ U j := by
    intro n
    obtain ⟨j, hj⟩ :=
      mem_iUnion.mp (hUcov.symm ▸ mem_univ (DeletedTychonoffPlank.mkNat OnePoint.infty n))
    have hopen : IsOpen ((DeletedTychonoffPlank.mkNat · n) ⁻¹' U j) :=
      (hUo j).preimage (DeletedTychonoffPlank.continuous_mkNat n)
    have hcomp : IsCompact (OnePoint.some ⁻¹' ((DeletedTychonoffPlank.mkNat · n) ⁻¹' U j))ᶜ :=
      ((OnePoint.isOpen_iff_of_mem hj).mp hopen).2
    obtain ⟨α, hα⟩ := hcomp.bddAbove
    refine ⟨j, α, fun x hx ↦ ?_⟩
    cases x with
    | infty => exact hj
    | coe a =>
      by_contra hnot
      have hale : a ≤ α := hα hnot
      exact hale.not_gt (hx a rfl)
  choose jRow αRow hRow using hrow
  obtain ⟨αSup, hαSup⟩ := OmegaOne.bddAbove_of_countable (countable_range αRow)
  let γ : OmegaOne := max β₀ αSup
  -- Split `DeletedTychonoffPlank` into clopen left compact `L = {p | p.1 ≤ γ}` and right `R = Lᶜ`.
  let L : Set DeletedTychonoffPlank := {p | ∃ a : OmegaOne, p.val.1 = a ∧ a ≤ γ}
  have hL_clopen : IsClopen L := by
    have hIic : IsClopen (Iic γ : Set OmegaOne) := ⟨isClosed_Iic, by
      have heq : (Iic γ : Set OmegaOne) = Iio (Order.succ γ) := by ext a; simp only [mem_Iic,
          Order.Iio_succ]
      rw [heq]; exact isOpen_Iio⟩
    have hK : IsCompact (Iic γ : Set OmegaOne) := OmegaOne.isCompact_Iic γ
    have hL_eq : L = (fun p : DeletedTychonoffPlank ↦ p.val.1) ⁻¹' (OnePoint.some '' Iic γ) := by
      ext p
      simp only [L, mem_ofPred_eq, mem_preimage, mem_image, mem_Iic]
      exact ⟨fun ⟨a, h1, h2⟩ ↦ ⟨a, h2, h1.symm⟩, fun ⟨a, h2, h1⟩ ↦ ⟨a, h1.symm, h2⟩⟩
    rw [hL_eq]
    have h1 : IsClopen (OnePoint.some '' (Iic γ : Set OmegaOne) : Set (OnePoint OmegaOne)) :=
      ⟨(hK.image OnePoint.continuous_coe).isClosed,
        OnePoint.isOpen_image_coe.mpr hIic.isOpen⟩
    exact h1.preimage (continuous_fst.comp continuous_subtypeVal)
  have hL_comp : CompactSpace L := by
    rw [← isCompact_iff_compactSpace]
    have himg : L = (fun q : OmegaOne × OnePoint ℕ ↦ DeletedTychonoffPlank.mkCoe q.1 q.2) ''
        (Iic γ ×ˢ univ) := by
      ext ⟨⟨x, k⟩, hxk⟩
      simp only [L, mem_ofPred_eq, mem_image, mem_prod, mem_Iic, mem_univ, and_true, Prod.exists]
      constructor
      · rintro ⟨a, rfl, ha⟩
        exact ⟨a, k, ha, rfl⟩
      · rintro ⟨a, k', ha, hmk⟩
        have h1 := congrArg (fun p : DeletedTychonoffPlank ↦ p.val.1) hmk
        exact ⟨a, h1.symm, ha⟩
    rw [himg]
    exact ((OmegaOne.isCompact_Iic γ).prod isCompact_univ).image
      DeletedTychonoffPlank.continuous_mkCoe
  have : ZeroDimensionalSpace L := zeroDimensional_left_plank γ
  obtain ⟨VL, hVLo, hVLU, hVLcov, hVLord⟩ := coveringDimLe_zero_of_compact_zeroDim (X := L)
    m (fun i ↦ Subtype.val ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, hUcov, preimage_univ])
  let Whor : Fin m → Set DeletedTychonoffPlank := fun i ↦
    {p | p ∉ L ∧ ∃ n : ℕ, p.val.2 = n ∧ jRow n = i}
  have hWhor_open : ∀ i, IsOpen (Whor i) := fun i ↦ by
    have heq : Whor i = Lᶜ ∩ ⋃ n : {n : ℕ // jRow n = i},
        (fun p : DeletedTychonoffPlank ↦ p.val.2) ⁻¹' {(n.val : OnePoint ℕ)} := by
      ext p
      simp only [Whor, mem_ofPred_eq, mem_inter_iff, mem_compl_iff, mem_iUnion, mem_preimage,
        mem_singleton_iff, Subtype.exists]
      exact ⟨fun ⟨h1, n, h2, h3⟩ ↦ ⟨h1, n, h3, h2⟩, fun ⟨h1, n, h3, h2⟩ ↦ ⟨h1, n, h2, h3⟩⟩
    rw [heq]
    refine hL_clopen.isClosed.isOpen_compl.inter (isOpen_iUnion fun n ↦ ?_)
    have hsing : IsOpen ({(n.val : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
      simpa using OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({n.val} : Set ℕ))
    exact hsing.preimage (continuous_snd.comp continuous_subtypeVal)
  have hWhor_sub : ∀ i, Whor i ⊆ U i := by
    rintro i ⟨⟨x, k⟩, hxk⟩ ⟨hnotL, n, rfl, rfl⟩
    refine hRow n x fun a hxa ↦ ?_
    have hnotle : ¬(a ≤ γ) := fun ha ↦ hnotL ⟨a, hxa, ha⟩
    have hlt : γ < a := lt_of_not_ge hnotle
    have hαle : αRow n ≤ γ := (hαSup ⟨n, rfl⟩).trans (le_max_right _ _)
    exact hαle.trans_lt hlt
  let V : Fin m → Set DeletedTychonoffPlank := fun i ↦
    Subtype.val '' VL i ∪ Whor i ∪ if i = iTop then U iTop ∩ Lᶜ else ∅
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, ?_, fun p ↦ ?_⟩
  · refine ((hL_clopen.isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ (hVLo i)).union
      (hWhor_open i)).union ?_
    split_ifs
    · exact (hUo iTop).inter hL_clopen.isClosed.isOpen_compl
    · exact isOpen_empty
  · refine union_subset (union_subset ?_ (hWhor_sub i)) ?_
    · rintro _ ⟨a, ha, rfl⟩; exact hVLU i ha
    · split_ifs with h
      · exact h ▸ inter_subset_left
      · exact empty_subset _
  · apply eq_univ_of_forall
    intro p
    by_cases hpL : p ∈ L
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hVLcov.symm ▸ mem_univ (⟨p, hpL⟩ : L))
      exact mem_iUnion.mpr ⟨i, Or.inl (Or.inl ⟨⟨p, hpL⟩, hi, rfl⟩)⟩
    · rcases p with ⟨⟨x, k⟩, hxk⟩
      cases k with
      | coe n =>
        exact mem_iUnion.mpr ⟨jRow n, Or.inl (Or.inr ⟨hpL, n, rfl, rfl⟩)⟩
      | infty =>
        cases x with
        | infty => exact absurd rfl hxk
        | coe a =>
          have hlt : β₀ < a := (le_max_left _ _).trans_lt (lt_of_not_ge fun ha ↦ hpL ⟨a, rfl, ha⟩)
          have hin : (⟨(a, OnePoint.infty), hxk⟩ : DeletedTychonoffPlank) ∈ U iTop := hTop hlt
          exact mem_iUnion.mpr ⟨iTop, Or.inr (by simp [hin, hpL])⟩
  · by_cases hpL : p ∈ L
    · have heq : {i : Fin m | p ∈ V i} = {i : Fin m | (⟨p, hpL⟩ : L) ∈ VL i} := by
        ext i
        simp only [V, mem_ofPred_eq, mem_union, mem_image]
        constructor
        · rintro ((⟨⟨a, ha⟩, hmem, rfl⟩ | ⟨hnotL, _⟩) | htop)
          · exact hmem
          · exact absurd hpL hnotL
          · split_ifs at htop with h
            · exact absurd hpL htop.2
            · exact False.elim htop
        · intro h; exact Or.inl (Or.inl ⟨⟨p, hpL⟩, h, rfl⟩)
      rw [heq]
      exact (hVLord ⟨p, hpL⟩).trans (by omega)
    · have hnotVL : ∀ i, p ∉ Subtype.val '' VL i := by
        rintro i ⟨⟨a, ha⟩, _, rfl⟩; exact hpL ha
      have hhorSub : {i : Fin m | p ∈ Whor i}.Subsingleton := by
        rintro i ⟨_, n, hn, rfl⟩ j ⟨_, n', hn', rfl⟩
        have : n = n' := OnePoint.coe_injective (hn.symm.trans hn')
        rw [this]
      have hhor_le : {i : Fin m | p ∈ Whor i}.ncard ≤ 1 := by
        rcases hhorSub.eq_empty_or_singleton with h | ⟨i, h⟩ <;> simp [h]
      have hsub : {i : Fin m | p ∈ V i} ⊆ {i : Fin m | p ∈ Whor i} ∪ {iTop} := by
        intro i hi
        simp only [V, mem_ofPred_eq, mem_union] at hi
        rcases hi with (h1 | h2) | h3
        · exact absurd h1 (hnotVL i)
        · exact Or.inl h2
        · split_ifs at h3 with h
          · exact Or.inr h
          · exact False.elim h3
      calc {i : Fin m | p ∈ V i}.ncard
          ≤ ({i : Fin m | p ∈ Whor i} ∪ {iTop}).ncard := ncard_le_ncard hsub
        _ ≤ {i : Fin m | p ∈ Whor i}.ncard + ({iTop} : Set (Fin m)).ncard := ncard_union_le _ _
        _ ≤ 1 + 1 := Nat.add_le_add hhor_le (by simp only [ncard_singleton, Std.le_refl])
        _ = 1 + 1 := rfl

/-- The countable particular point topology is not finite-dimensional: every nonempty open set
contains the particular point, so an open shrinking of the cover
`{{p, 0}, …, {p, n + 1}, {p} ∪ {k | k ≥ n + 2}}` has order at least `n + 2` at `p`. -/
theorem particularPointCountable_not_finiteDimensionalSpace :
    ¬FiniteDimensionalSpace (ClosedExtension ℕ) := by
  rintro ⟨n, hn⟩
  let U : Fin (n + 3) → Set (ClosedExtension ℕ) := fun i ↦
    if i.val < n + 2 then {ClosedExtension.point, ClosedExtension.some i.val}
    else {ClosedExtension.point} ∪ {z | ∃ k : ℕ, z = ClosedExtension.some k ∧ n + 2 ≤ k}
  have hUo : ∀ i, IsOpen (U i) := fun i ↦ by
    rw [ClosedExtension.isOpen_iff]
    refine ⟨isOpen_discrete _, fun _ ↦ ?_⟩
    dsimp only [U]
    split_ifs
    · exact mem_insert _ _
    · exact Or.inl rfl
  have hUcov : (⋃ i, U i) = univ := by
    apply eq_univ_of_forall
    intro z
    cases z with
    | point =>
      exact mem_iUnion.mpr ⟨⟨0, by omega⟩, by simp [U]⟩
    | coe k =>
      by_cases hk : k < n + 2
      · refine mem_iUnion.mpr ⟨⟨k, by omega⟩, ?_⟩
        simp only [singleton_union, hk, ↓reduceIte, mem_insert_iff, ClosedExtension.some_ne_point,
            mem_singleton_iff, or_true, U]
      · refine mem_iUnion.mpr ⟨⟨n + 2, by omega⟩, ?_⟩
        simp only [U, lt_irrefl, ↓reduceIte, mem_union, mem_singleton_iff, mem_ofPred_eq]
        exact Or.inr ⟨k, rfl, not_lt.mp hk⟩
  obtain ⟨V, hVo, hVU, hVcov, hVord⟩ := hn (n + 3) U hUo hUcov
  have hmem : ∀ i : Fin (n + 2), ClosedExtension.point ∈ V ⟨i.val, by omega⟩ := by
    intro i
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ (ClosedExtension.some i.val))
    have hjU : ClosedExtension.some i.val ∈ U j := hVU j hj
    have hjeq : j = ⟨i.val, by omega⟩ := by
      dsimp only [U] at hjU
      split_ifs at hjU with hlt
      · rcases hjU with h1 | h2
        · cases h1
        · exact Fin.ext (ClosedExtension.some_injective h2).symm
      · rcases hjU with h1 | ⟨k, hk1, hk2⟩
        · cases h1
        · have : i.val = k := ClosedExtension.some_injective hk1
          omega
    rw [hjeq] at hj
    have hVne : (V ⟨i.val, by omega⟩).Nonempty := ⟨ClosedExtension.some i.val, hj⟩
    exact (ClosedExtension.isOpen_iff.mp (hVo ⟨i.val, by omega⟩)).2 hVne
  have hcard : n + 2 ≤ {i : Fin (n + 3) | ClosedExtension.point ∈ V i}.ncard := by
    let f : Fin (n + 2) → Fin (n + 3) := fun i ↦ ⟨i.val, by omega⟩
    have hf : Injective f := fun a b h ↦ by
      apply Fin.ext
      simpa only [f] using congrArg Fin.val h
    have hsub : range f ⊆ {i : Fin (n + 3) | ClosedExtension.point ∈ V i} := by
      rintro _ ⟨i, rfl⟩; exact hmem i
    have hrc : (range f).ncard = n + 2 := by
      rw [Set.ncard_range_of_injective hf, Nat.card_fin]
    exact hrc ▸ ncard_le_ncard hsub
  have := hVord ClosedExtension.point
  omega

/-- The rational sequence topology is not finite-dimensional: diagonalizing over `(n + 2)`-tuples
of subsets of `ℚ` with empty intersection produces an `(n + 2)`-element open cover admitting no
open shrinking of order at most `n + 1`. -/
theorem rationalSequence_not_finiteDimensionalSpace :
    ¬FiniteDimensionalSpace RationalSequence := by
  classical
  rintro ⟨n, hn⟩
  let Q : Set RationalSequence := {x | ¬Irrational (RationalSequence.toReal x)}
  let Irr : Set RationalSequence := {x | Irrational (RationalSequence.toReal x)}
  let Bad := {A : Fin (n + 2) → Set Q // (⋂ i, A i) = ∅}
  have hQcount : Countable Q := by
    let φ : Q → ℚ := fun q ↦ Classical.choose (not_not.mp q.property)
    have hφ : Injective φ := fun a b h ↦ Subtype.ext <| by
      have ha : ((φ a : ℚ) : ℝ) = RationalSequence.toReal a.val :=
        Classical.choose_spec (not_not.mp a.property)
      have hb : ((φ b : ℚ) : ℝ) = RationalSequence.toReal b.val :=
        Classical.choose_spec (not_not.mp b.property)
      exact RationalSequence.toReal.injective
        (ha.symm.trans ((congrArg ((↑) : ℚ → ℝ) h).trans hb))
    exact hφ.countable
  have hBad_card : #Bad ≤ 𝔠 := by
    have h1 : #Bad ≤ #(Fin (n + 2) → Set Q) := Cardinal.mk_subtype_le _
    refine h1.trans ?_
    rw [Cardinal.mk_arrow, Cardinal.mk_set, Cardinal.mk_fin, Cardinal.lift_id, Cardinal.lift_id]
    calc (2 ^ #Q) ^ ((n + 2 : ℕ) : Cardinal)
        ≤ (2 ^ ℵ₀) ^ ((n + 2 : ℕ) : Cardinal) :=
          Cardinal.power_le_power_right
            (Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0)
      _ = 𝔠 ^ ((n + 2 : ℕ) : Cardinal) := by rw [Cardinal.two_power_aleph0]
      _ = 𝔠 := Cardinal.power_nat_eq (le_of_lt Cardinal.aleph0_lt_continuum) (by omega)
  have hIrr_card : 𝔠 ≤ #Irr := by
    have hQlt : #Q < 𝔠 := Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum
    have hsum : #Q + #Irr = 𝔠 := by
      have hcompl : Irr = Qᶜ := by
        ext x; simp only [mem_ofPred_eq, mem_compl_iff, Decidable.not_not, Irr, Q]
      rw [hcompl]
      have heq : (Q ⊕ (Qᶜ : Set RationalSequence)) ≃ ℝ :=
        (Equiv.Set.sumCompl Q).trans RationalSequence.toReal
      have : #(Q ⊕ (Qᶜ : Set RationalSequence)) = #ℝ := Cardinal.mk_congr heq
      rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_real] at this
      exact this
    by_contra hlt
    push Not at hlt
    have := Cardinal.add_lt_of_lt (le_of_lt Cardinal.aleph0_lt_continuum) hQlt hlt
    exact (hsum ▸ this).false
  obtain ⟨φ⟩ := (Cardinal.le_def _ _).mp (hBad_card.trans hIrr_card)
  -- `φ : Bad ↪ Irr`; invert on its range to assign each `x ∈ Irr` a tuple in `Bad`.
  have hchoose : ∀ x : Irr, ∃ i : Fin (n + 2),
      ∀ b : Bad, φ b = x → ¬∀ᶠ k in atTop,
        (⟨RationalSequence.seq x.val k,
          RationalSequence.not_irrational_seq x.val k⟩ : Q) ∈ b.val i := by
    intro x
    by_cases hx : ∃ b : Bad, φ b = x
    · obtain ⟨b, rfl⟩ := hx
      by_contra hall
      push Not at hall
      have hfin : ∀ i : Fin (n + 2), ∀ᶠ k in atTop,
          (⟨RationalSequence.seq (φ b).val k,
            RationalSequence.not_irrational_seq (φ b).val k⟩ : Q) ∈ b.val i := fun i ↦ by
        obtain ⟨b', hb', hfk⟩ := hall i
        cases φ.injective hb'
        exact hfk
      have hall' : ∀ᶠ k in atTop, ∀ i : Fin (n + 2),
          (⟨RationalSequence.seq (φ b).val k,
            RationalSequence.not_irrational_seq (φ b).val k⟩ : Q) ∈ b.val i :=
        Filter.eventually_all.mpr hfin
      obtain ⟨k, hk⟩ := hall'.exists
      have hmem : (⟨RationalSequence.seq (φ b).val k,
          RationalSequence.not_irrational_seq (φ b).val k⟩ : Q) ∈ ⋂ i, b.val i := mem_iInter.mpr hk
      rw [b.property] at hmem
      exact hmem
    · exact ⟨⟨0, by omega⟩, fun b hb ↦ absurd ⟨b, hb⟩ hx⟩
  choose idx hidx using hchoose
  let U : Fin (n + 2) → Set RationalSequence := fun i ↦
    Q ∪ {x | ∃ hx : Irrational (RationalSequence.toReal x), idx ⟨x, hx⟩ = i}
  have hUo : ∀ i, IsOpen (U i) := fun i ↦ by
    rw [RationalSequence.isOpen_iff]
    intro x _
    exact Filter.Eventually.of_forall fun k ↦ Or.inl (RationalSequence.not_irrational_seq x k)
  have hUcov : (⋃ i, U i) = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : Irrational (RationalSequence.toReal x)
    · exact mem_iUnion.mpr ⟨idx ⟨x, hx⟩, Or.inr ⟨hx, rfl⟩⟩
    · exact mem_iUnion.mpr ⟨⟨0, by omega⟩, Or.inl hx⟩
  obtain ⟨V, hVo, hVU, hVcov, hVord⟩ := hn (n + 2) U hUo hUcov
  have hinter : (⋂ i : Fin (n + 2), (Subtype.val : Q → RationalSequence) ⁻¹' V i) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro q hq
    have hall : {i : Fin (n + 2) | q.val ∈ V i} = univ :=
      eq_univ_of_forall fun i ↦ mem_iInter.mp hq i
    have hcard : {i : Fin (n + 2) | q.val ∈ V i}.ncard = n + 2 := by
      rw [hall, ncard_univ, Nat.card_fin]
    have := hVord q.val
    omega
  let b : Bad := ⟨fun i ↦ Subtype.val ⁻¹' V i, hinter⟩
  let x : Irr := φ b
  let i₀ : Fin (n + 2) := idx x
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ x.val)
  have hjU : x.val ∈ U j := hVU j hj
  have hjeq : j = i₀ := by
    rcases hjU with hq | ⟨_, hidx_eq⟩
    · exact absurd x.property hq
    · exact hidx_eq.symm
  rw [hjeq] at hj
  have htail := RationalSequence.isOpen_iff.mp (hVo i₀) x.val hj
  exact hidx x b rfl htail

/-! ### 3. `ClosedOrdinalCPlus.Space` is not strongly KC -/

/-- `[0, 𝔠⁺]` is not strongly KC: the open ordinal space `[0, 𝔠⁺)` is countably compact, yet its
closure contains `⊤`. -/
theorem closedOrdinalCPlus_not_stronglyKCSpace :
    ¬StronglyKCSpace ClosedOrdinalCPlus.Space := by
  rintro ⟨hSKC⟩
  let A : Set ClosedOrdinalCPlus.Space := range (WithTop.some : ClosedOrdinalCPlus.CPlus → _)
  have hAcc : IsCountablyCompact A := by
    refine isCountablyCompact_iff_seq_clusterPt.mpr fun u hu ↦ ?_
    let S : Set ClosedOrdinalCPlus.CPlus :=
      {c | ∃ n : ℕ, u n = (c : ClosedOrdinalCPlus.Space)}
    have hS_card : #S ≤ 𝔠 := by
      have hcount : S.Countable := by
        refine (countable_range u).preimage (f := (WithTop.some : ClosedOrdinalCPlus.CPlus → _))
          WithTop.coe_injective |>.mono ?_
        rintro c ⟨n, hn⟩
        exact ⟨n, hn⟩
      exact hcount.le_aleph0.trans (le_of_lt Cardinal.aleph0_lt_continuum)
    obtain ⟨b, hb⟩ := ClosedOrdinalCPlus.CPlus.bddAbove_of_card_le_continuum hS_card
    let K : Set ClosedOrdinalCPlus.Space := Iic (b : ClosedOrdinalCPlus.Space)
    have hKsub : K ⊆ A := fun z hz ↦ by
      cases z with
      | none => exact False.elim ((WithTop.coe_lt_top b).not_ge hz)
      | some c => exact ⟨c, rfl⟩
    have huK : ∀ᶠ n in atTop, u n ∈ K := by
      filter_upwards [hu] with n hn
      obtain ⟨c, hc⟩ := hn
      rw [← hc]
      exact WithTop.coe_le_coe.mpr (hb ⟨n, hc.symm⟩)
    obtain ⟨x, hxK, hxcl⟩ :=
      isClosed_Iic.isCompact (f := Filter.map u atTop) (Filter.le_principal_iff.mpr huK)
    exact ⟨x, hKsub hxK, hxcl⟩
  have hAcl : IsClosed A := hSKC A hAcc
  have htop_cl : (⊤ : ClosedOrdinalCPlus.Space) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo htopU
    rcases CompactHausdorff.orderTopology_nhds_cases (hUo.mem_nhds htopU) with
      hall | ⟨a, ha, hsub⟩ | ⟨b, hb, _⟩ | ⟨_, b, _, hb, _⟩
    · exact ⟨((⊥ : ClosedOrdinalCPlus.CPlus) : ClosedOrdinalCPlus.Space), hall _, ⟨⊥, rfl⟩⟩
    · induction a using WithTop.recTopCoe with
      | top => exact False.elim (lt_irrefl (⊤ : ClosedOrdinalCPlus.Space) ha)
      | coe c =>
        refine ⟨((Order.succ c : ClosedOrdinalCPlus.CPlus) : ClosedOrdinalCPlus.Space),
          hsub (WithTop.coe_lt_coe.2 (Order.lt_succ c)), ⟨Order.succ c, rfl⟩⟩
    · exact False.elim (not_top_lt hb)
    · exact False.elim (not_top_lt hb)
  rw [hAcl.closure_eq] at htop_cl
  obtain ⟨c, hc⟩ := htop_cl
  exact WithTop.coe_ne_top hc

/-! ### 4. `FigureEight` and the four `Circle × TailedFigureEight` spaces -/

/-- If a space has a point `c` whose every neighbourhood contains three pairwise disjoint nonempty
connected sets accumulating at `c`, then the space is not locally orderable. -/
private theorem not_locallyOrderableSpace_of_triod {X : Type*} [TopologicalSpace X] (c : X)
    (h : ∀ U ∈ 𝓝 c, ∃ A : Fin 3 → Set X,
      (∀ i, A i ⊆ U \ {c}) ∧
      (∀ i, IsConnected (A i)) ∧
      (∀ i, c ∈ closure (A i)) ∧
      Pairwise (fun i j ↦ Disjoint (A i) (A j))) :
    ¬LocallyOrderableSpace X := by
  rintro ⟨hLO⟩
  obtain ⟨U, hU, o, ho⟩ := hLO c
  let : LinearOrder U := o
  have : OrderTopology U := ho
  obtain ⟨A, hAsub, hAconn, hAcl, hAdisj⟩ := h U hU
  let cU : U := ⟨c, mem_of_mem_nhds hU⟩
  let B : Fin 3 → Set U := fun i ↦ Subtype.val ⁻¹' A i
  have hBsub : ∀ i, B i ⊆ {cU}ᶜ := fun i x hx hxeq ↦
    (hAsub i hx).2 (congrArg Subtype.val hxeq)
  have hBconn : ∀ i, IsConnected (B i) := fun i ↦ by
    have himg : Subtype.val '' B i = A i := by
      ext z; constructor
      · rintro ⟨a, ha, rfl⟩; exact ha
      · intro hz; exact ⟨⟨z, (hAsub i hz).1⟩, hz, rfl⟩
    refine ⟨?_, ?_⟩
    · obtain ⟨z, hz⟩ := (hAconn i).nonempty
      exact ⟨⟨z, (hAsub i hz).1⟩, hz⟩
    · rw [← IsEmbedding.subtypeVal.isInducing.isPreconnected_image, himg]
      exact (hAconn i).isPreconnected
  have hBcl : ∀ i, cU ∈ closure (B i) := fun i ↦ by
    rw [mem_closure_iff]
    intro W hWo hcW
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hWo
    obtain ⟨z, hzV, hzA⟩ := mem_closure_iff.mp (hAcl i) V hVo hcW
    exact ⟨⟨z, (hAsub i hzA).1⟩, hzV, hzA⟩
  have hBside : ∀ i, B i ⊆ Iio cU ∨ B i ⊆ Ioi cU := fun i ↦ by
    have hcov : B i ⊆ Iio cU ∪ Ioi cU := fun x hx ↦ lt_or_gt_of_ne (hBsub i hx)
    obtain ⟨x, hx⟩ := (hBconn i).nonempty
    rcases hcov hx with hlt | hgt
    · exact Or.inl ((hBconn i).isPreconnected.subset_left_of_subset_union isOpen_Iio isOpen_Ioi
        (disjoint_left.mpr fun z hz1 hz2 ↦ (hz1.trans hz2).false) hcov ⟨x, hx, hlt⟩)
    · exact Or.inr ((hBconn i).isPreconnected.subset_right_of_subset_union isOpen_Iio isOpen_Ioi
        (disjoint_left.mpr fun z hz1 hz2 ↦ (hz1.trans hz2).false) hcov ⟨x, hx, hgt⟩)
  -- Two of the three sets lie on the same side of `cU`.
  have hpair : ∃ i j : Fin 3, i ≠ j ∧ ((B i ⊆ Iio cU ∧ B j ⊆ Iio cU) ∨
      (B i ⊆ Ioi cU ∧ B j ⊆ Ioi cU)) := by
    rcases hBside 0 with h0 | h0 <;> rcases hBside 1 with h1 | h1 <;> rcases hBside 2 with h2 | h2
    · exact ⟨0, 1, by decide, Or.inl ⟨h0, h1⟩⟩
    · exact ⟨0, 1, by decide, Or.inl ⟨h0, h1⟩⟩
    · exact ⟨0, 2, by decide, Or.inl ⟨h0, h2⟩⟩
    · exact ⟨1, 2, by decide, Or.inr ⟨h1, h2⟩⟩
    · exact ⟨1, 2, by decide, Or.inl ⟨h1, h2⟩⟩
    · exact ⟨0, 2, by decide, Or.inr ⟨h0, h2⟩⟩
    · exact ⟨0, 1, by decide, Or.inr ⟨h0, h1⟩⟩
    · exact ⟨0, 1, by decide, Or.inr ⟨h0, h1⟩⟩
  obtain ⟨i, j, hij, hside⟩ := hpair
  have hBdisj : Disjoint (B i) (B j) := (hAdisj hij).preimage Subtype.val
  obtain ⟨a, ha⟩ := (hBconn i).nonempty
  obtain ⟨b, hb⟩ := (hBconn j).nonempty
  have hab : a ≠ b := fun h ↦ disjoint_left.mp hBdisj ha (h ▸ hb)
  rcases hside with ⟨hiL, hjL⟩ | ⟨hiR, hjR⟩
  · rcases lt_or_gt_of_ne hab with hlt | hgt
    · obtain ⟨x, hxgt, hxBi⟩ := mem_closure_iff.mp (hBcl i) (Ioi b) isOpen_Ioi (hjL hb)
      have hb_in : b ∈ B i := (hBconn i).isPreconnected.ordConnected.out ha hxBi ⟨hlt.le, hxgt.le⟩
      exact disjoint_left.mp hBdisj hb_in hb
    · obtain ⟨x, hxgt, hxBj⟩ := mem_closure_iff.mp (hBcl j) (Ioi a) isOpen_Ioi (hiL ha)
      have ha_in : a ∈ B j := (hBconn j).isPreconnected.ordConnected.out hb hxBj ⟨hgt.le, hxgt.le⟩
      exact disjoint_left.mp hBdisj ha ha_in
  · rcases lt_or_gt_of_ne hab with hlt | hgt
    · obtain ⟨x, hxlt, hxBj⟩ := mem_closure_iff.mp (hBcl j) (Iio a) isOpen_Iio (hiR ha)
      have ha_in : a ∈ B j := (hBconn j).isPreconnected.ordConnected.out hxBj hb ⟨hxlt.le, hlt.le⟩
      exact disjoint_left.mp hBdisj ha ha_in
    · obtain ⟨x, hxlt, hxBi⟩ := mem_closure_iff.mp (hBcl i) (Iio b) isOpen_Iio (hjR hb)
      have hb_in : b ∈ B i := (hBconn i).isPreconnected.ordConnected.out hxBi ha ⟨hxlt.le, hgt.le⟩
      exact disjoint_left.mp hBdisj hb_in hb

/-- The figure-eight space is not locally orderable, as every neighbourhood of the wedge point
contains three disjoint arcs meeting at the wedge point. -/
theorem figureEight_not_locallyOrderableSpace : ¬LocallyOrderableSpace FigureEight := by
  refine not_locallyOrderableSpace_of_triod Bouquet.center fun U hU ↦ ?_
  obtain ⟨W, hWU, hWo, hWc⟩ := mem_nhds_iff.mp hU
  have hcont : ∀ b : Bool, Continuous (Bouquet.petal b) := fun b ↦
    continuous_def.mpr fun V hV ↦ (Bouquet.isOpen_iff V).mp hV b
  have hopen0 : ∀ b : Bool, (Bouquet.petal b ⁻¹' W) ∈ 𝓝 (0 : I) := fun b ↦
    ((hWo.preimage (hcont b)).mem_nhds (by simpa only [mem_preimage, Bouquet.petal_zero] using hWc))
  have hopen1 : (Bouquet.petal false ⁻¹' W) ∈ 𝓝 (1 : I) :=
    ((hWo.preimage (hcont false)).mem_nhds (by simpa [Bouquet.petal_one] using hWc))
  obtain ⟨δ₀, hδ₀pos, hδ₀⟩ := Metric.mem_nhds_iff.mp (hopen0 false)
  obtain ⟨δ₁, hδ₁pos, hδ₁⟩ := Metric.mem_nhds_iff.mp (hopen0 true)
  obtain ⟨δ₂, hδ₂pos, hδ₂⟩ := Metric.mem_nhds_iff.mp hopen1
  let ε : ℝ := min (min δ₀ δ₁) (min δ₂ (1 / 4))
  have hεpos : 0 < ε := lt_min (lt_min hδ₀pos hδ₁pos) (lt_min hδ₂pos (by norm_num))
  have hεle : ε ≤ 1 / 4 := (min_le_right _ _).trans (min_le_right _ _)
  let s₀ : Set I := {t : I | 0 < t.val ∧ t.val < ε}
  let s₁ : Set I := {t : I | 1 - ε < t.val ∧ t.val < 1}
  have hs₀_conn : IsConnected s₀ := by
    have hne : s₀.Nonempty :=
      ⟨⟨ε / 2, by linarith, by linarith⟩, by dsimp [s₀]; constructor <;> linarith⟩
    refine ⟨hne, ?_⟩
    have heq : s₀ = Set.Ioo (0 : I) ⟨ε, hεpos.le, by linarith⟩ := by
      ext t; rfl
    rw [heq]; exact isPreconnected_Ioo
  have hs₁_conn : IsConnected s₁ := by
    have hne : s₁.Nonempty :=
      ⟨⟨1 - ε / 2, by linarith, by linarith⟩, by dsimp [s₁]; constructor <;> linarith⟩
    refine ⟨hne, ?_⟩
    have heq : s₁ = Set.Ioo ⟨1 - ε, by linarith, by linarith⟩ (1 : I) := by
      ext t; rfl
    rw [heq]; exact isPreconnected_Ioo
  let A : Fin 3 → Set FigureEight := fun i ↦ match i with
    | ⟨0, _⟩ => Bouquet.petal false '' s₀
    | ⟨1, _⟩ => Bouquet.petal false '' s₁
    | ⟨2, _⟩ => Bouquet.petal true '' s₀
  refine ⟨A, ?_, ?_, ?_, ?_⟩
  · intro i z hz
    fin_cases i
    · obtain ⟨t, ht, rfl⟩ := hz
      have hdist : dist t (0 : I) < δ₀ := by
        rw [Subtype.dist_eq, Real.dist_eq]; simp only [Icc.coe_zero, sub_zero, abs_of_pos ht.1]
        exact ht.2.trans_le ((min_le_left _ _).trans (min_le_left _ _))
      refine ⟨hWU (hδ₀ hdist), ?_⟩
      rw [Bouquet.petal_of_mem_Ioo false ht.1 (by linarith [ht.2])]
      rintro ⟨⟩
    · obtain ⟨t, ht, rfl⟩ := hz
      have hdist : dist t (1 : I) < δ₂ := by
        rw [Subtype.dist_eq, Real.dist_eq, Icc.coe_one, abs_of_neg (sub_neg.mpr ht.2)]
        have : 1 - t.val < ε := by linarith [ht.1]
        exact (by linarith : -(t.val - 1) < ε).trans_le ((min_le_right _ _).trans (min_le_left _ _))
      refine ⟨hWU (hδ₂ hdist), ?_⟩
      rw [Bouquet.petal_of_mem_Ioo false (by linarith [ht.1]) ht.2]
      rintro ⟨⟩
    · obtain ⟨t, ht, rfl⟩ := hz
      have hdist : dist t (0 : I) < δ₁ := by
        rw [Subtype.dist_eq, Real.dist_eq]; simp only [Icc.coe_zero, sub_zero, abs_of_pos ht.1]
        exact ht.2.trans_le ((min_le_left _ _).trans (min_le_right _ _))
      refine ⟨hWU (hδ₁ hdist), ?_⟩
      rw [Bouquet.petal_of_mem_Ioo true ht.1 (by linarith [ht.2])]
      rintro ⟨⟩
  · intro i
    fin_cases i
    · exact hs₀_conn.image _ (hcont false).continuousOn
    · exact hs₁_conn.image _ (hcont false).continuousOn
    · exact hs₀_conn.image _ (hcont true).continuousOn
  · intro i
    fin_cases i
    · have h0cl : (0 : I) ∈ closure s₀ := by
        rw [Metric.mem_closure_iff]
        intro r hr
        let δ := min (ε / 2) (r / 2)
        have hδ : 0 < δ := lt_min (by linarith) (by linarith)
        refine ⟨⟨δ, hδ.le, by linarith [min_le_left (ε / 2) (r / 2)]⟩,
          ⟨hδ, (min_le_left _ _).trans_lt (by linarith)⟩, ?_⟩
        rw [Subtype.dist_eq, Real.dist_eq]
        simp only [Icc.coe_zero, zero_sub, abs_neg, abs_of_pos hδ]
        exact (min_le_right _ _).trans_lt (by linarith)
      simpa [Bouquet.petal_zero] using image_closure_subset_closure_image (hcont false)
        (mem_image_of_mem _ h0cl)
    · have h1cl : (1 : I) ∈ closure s₁ := by
        rw [Metric.mem_closure_iff]
        intro r hr
        let δ := min (ε / 2) (r / 2)
        have hδ : 0 < δ := lt_min (by linarith) (by linarith)
        refine ⟨⟨1 - δ, by linarith [min_le_left (ε / 2) (r / 2)], by linarith⟩,
          ⟨by linarith [min_le_left (ε / 2) (r / 2)], by linarith⟩, ?_⟩
        rw [Subtype.dist_eq, Real.dist_eq, Icc.coe_one]
        simp only [sub_sub_cancel, abs_of_pos hδ]
        exact (min_le_right _ _).trans_lt (by linarith)
      simpa [Bouquet.petal_one] using image_closure_subset_closure_image (hcont false)
        (mem_image_of_mem _ h1cl)
    · have h0cl : (0 : I) ∈ closure s₀ := by
        rw [Metric.mem_closure_iff]
        intro r hr
        let δ := min (ε / 2) (r / 2)
        have hδ : 0 < δ := lt_min (by linarith) (by linarith)
        refine ⟨⟨δ, hδ.le, by linarith [min_le_left (ε / 2) (r / 2)]⟩,
          ⟨hδ, (min_le_left _ _).trans_lt (by linarith)⟩, ?_⟩
        rw [Subtype.dist_eq, Real.dist_eq]
        simp only [Icc.coe_zero, zero_sub, abs_neg, abs_of_pos hδ]
        exact (min_le_right _ _).trans_lt (by linarith)
      simpa [Bouquet.petal_zero] using image_closure_subset_closure_image (hcont true)
        (mem_image_of_mem _ h0cl)
  · intro i j hij
    rw [disjoint_left]
    intro z hzi hzj
    fin_cases i <;> fin_cases j <;> simp_all only [ne_eq, not_true_eq_false]
    · obtain ⟨t, ht, rfl⟩ := hzi; obtain ⟨u, hu, heq⟩ := hzj
      rw [Bouquet.petal_of_mem_Ioo false ht.1 (by linarith [ht.2]),
        Bouquet.petal_of_mem_Ioo false (by linarith [hu.1]) hu.2] at heq
      have htu : u.val = t.val :=
        congrArg (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) (Bouquet.pt.inj heq).2
      linarith [ht.2, hu.1]
    · obtain ⟨t, ht, rfl⟩ := hzi; obtain ⟨u, hu, heq⟩ := hzj
      rw [Bouquet.petal_of_mem_Ioo false ht.1 (by linarith [ht.2]),
        Bouquet.petal_of_mem_Ioo true hu.1 (by linarith [hu.2])] at heq
      exact Bool.false_ne_true (Bouquet.pt.inj heq).1.symm
    · obtain ⟨t, ht, rfl⟩ := hzi; obtain ⟨u, hu, heq⟩ := hzj
      rw [Bouquet.petal_of_mem_Ioo false (by linarith [ht.1]) ht.2,
        Bouquet.petal_of_mem_Ioo false hu.1 (by linarith [hu.2])] at heq
      have htu : u.val = t.val :=
        congrArg (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) (Bouquet.pt.inj heq).2
      linarith [ht.1, hu.2]
    · obtain ⟨t, ht, rfl⟩ := hzi; obtain ⟨u, hu, heq⟩ := hzj
      rw [Bouquet.petal_of_mem_Ioo false (by linarith [ht.1]) ht.2,
        Bouquet.petal_of_mem_Ioo true hu.1 (by linarith [hu.2])] at heq
      exact Bool.false_ne_true (Bouquet.pt.inj heq).1.symm
    · obtain ⟨t, ht, rfl⟩ := hzi; obtain ⟨u, hu, heq⟩ := hzj
      rw [Bouquet.petal_of_mem_Ioo true ht.1 (by linarith [ht.2]),
        Bouquet.petal_of_mem_Ioo false hu.1 (by linarith [hu.2])] at heq
      exact Bool.false_ne_true (Bouquet.pt.inj heq).1
    · obtain ⟨t, ht, rfl⟩ := hzi; obtain ⟨u, hu, heq⟩ := hzj
      rw [Bouquet.petal_of_mem_Ioo true ht.1 (by linarith [ht.2]),
        Bouquet.petal_of_mem_Ioo false (by linarith [hu.1]) hu.2] at heq
      exact Bool.false_ne_true (Bouquet.pt.inj heq).1

/-- A continuous injection from `ℝ × ℝ` into `Circle × TailedFigureEight`. -/
private def planeToCircleTailed : ℝ × ℝ → Circle × TailedFigureEight := fun p ↦
  (Circle.exp (Real.arctan p.1),
    tailedBouquet.edge 0 ⟨(Real.arctan p.2 / Real.pi + 1 / 2),
      by
        have h1 := Real.neg_pi_div_two_lt_arctan p.2
        have h2 := Real.arctan_lt_pi_div_two p.2
        have hpi := Real.pi_pos
        constructor
        · have : -(1 / 2 : ℝ) < Real.arctan p.2 / Real.pi := by
            rw [lt_div_iff₀ hpi]; linarith
          linarith
        · have : Real.arctan p.2 / Real.pi < 1 / 2 := by
            rw [div_lt_iff₀ hpi]; linarith
          linarith⟩)

private theorem continuous_planeToCircleTailed : Continuous planeToCircleTailed := by
  refine Continuous.prodMk ?_ ?_
  · exact Circle.exp.continuous.comp (Real.continuous_arctan.comp continuous_fst)
  · refine (CWComplexes.FinGraph.isEmbedding_edge (G := tailedBouquet) (e := 0)
      (by decide)).continuous.comp (Continuous.subtype_mk ?_ _)
    exact ((Real.continuous_arctan.comp continuous_snd).div_const Real.pi).add continuous_const

private theorem injective_planeToCircleTailed : Injective planeToCircleTailed := by
  rintro ⟨x₁, y₁⟩ ⟨x₂, y₂⟩ h
  have h1 : Circle.exp (Real.arctan x₁) = Circle.exp (Real.arctan x₂) := by
    simpa only [planeToCircleTailed, one_div] using congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  have hθ : Real.arctan x₁ = Real.arctan x₂ := by
    have hce : Complex.exp (Real.arctan x₁ * Complex.I) =
        Complex.exp (Real.arctan x₂ * Complex.I) := congrArg Subtype.val h1
    rw [Complex.exp_eq_exp_iff_exists_int] at hce
    obtain ⟨k, hk⟩ := hce
    have hreal : Real.arctan x₁ = Real.arctan x₂ + (k : ℝ) * (2 * Real.pi) := by
      have him := congrArg Complex.im hk
      simp only [Complex.mul_im, Complex.ofReal_re, Complex.I_im, mul_one, Complex.ofReal_im,
        Complex.I_re, mul_zero, add_zero, Complex.add_im, Complex.intCast_im,
        Complex.intCast_re, Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat] at him
      linarith
    have hlt1 := Real.arctan_lt_pi_div_two x₁
    have hgt1 := Real.neg_pi_div_two_lt_arctan x₁
    have hlt2 := Real.arctan_lt_pi_div_two x₂
    have hgt2 := Real.neg_pi_div_two_lt_arctan x₂
    have hpi := Real.pi_pos
    have hk0 : k = 0 := by
      by_contra hne
      have habs : (1 : ℝ) ≤ |(k : ℝ)| := by exact_mod_cast Int.one_le_abs hne
      rcases lt_or_gt_of_ne hne with hneg | hpos
      · have : (k : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt hneg
        nlinarith
      · have : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hpos
        nlinarith
    rw [hk0] at hreal; simpa only [Real.arctan_inj, Int.cast_zero, zero_mul, add_zero] using hreal
  have hx : x₁ = x₂ := Real.arctan_injective hθ
  have hstem : Injective (tailedBouquet.edge 0) :=
    (CWComplexes.FinGraph.isEmbedding_edge (G := tailedBouquet) (e := 0) (by decide)).injective
  have hy' : Real.arctan y₁ / Real.pi + 1 / 2 = Real.arctan y₂ / Real.pi + 1 / 2 :=
    congrArg Subtype.val (hstem h2)
  have hy : y₁ = y₂ := Real.arctan_injective (by
    have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
    field_simp [hpi] at hy'
    linarith)
  exact Prod.ext hx hy

/-- `Circle × TailedFigureEight` is not locally orderable. -/
theorem circleCrossTailedFigureEight_not_locallyOrderableSpace :
    ¬LocallyOrderableSpace (Circle × TailedFigureEight) :=
  LocallyOrderableSpace.not_of_plane continuous_planeToCircleTailed injective_planeToCircleTailed

/-- `Wild.WLoops` is not locally orderable. -/
theorem wLoops_not_locallyOrderableSpace : ¬LocallyOrderableSpace Wild.WLoops :=
  LocallyOrderableSpace.not_of_plane
    (WedgeAt.continuous_inl.comp continuous_planeToCircleTailed)
    (WedgeAt.inl_injective.comp injective_planeToCircleTailed)

/-- `Wild.PLoops` is not locally orderable. -/
theorem pLoops_not_locallyOrderableSpace : ¬LocallyOrderableSpace Wild.PLoops :=
  LocallyOrderableSpace.not_of_plane
    (f := fun p : ℝ × ℝ ↦
      (WedgeAt.inl (WedgeAt.inl (planeToCircleTailed p, (0 : I))) : Wild.PLoops))
    (WedgeAt.continuous_inl.comp (WedgeAt.continuous_inl.comp
      (continuous_planeToCircleTailed.prodMk continuous_const)))
    (WedgeAt.inl_injective.comp (WedgeAt.inl_injective.comp fun _ _ h ↦
      injective_planeToCircleTailed (congrArg Prod.fst h)))

/-- `GraphStick.Loops` is not locally orderable. -/
theorem graphStickLoops_not_locallyOrderableSpace : ¬LocallyOrderableSpace GraphStick.Loops :=
  LocallyOrderableSpace.not_of_plane
    (WedgeAt.continuous_inl.comp continuous_planeToCircleTailed)
    (WedgeAt.inl_injective.comp injective_planeToCircleTailed)

/-! ### 5. The Sorgenfrey line is a van Douwen D-space -/

/-- Every subset of `ℝ` that is well-ordered by `<` is closed and discrete in the Sorgenfrey
line. -/
private theorem isClosed_and_isDiscrete_sorgenfrey_of_wellOrdered {D : Set ℝ}
    (hwo : D.IsWF) :
    IsClosed (SorgenfreyLine.toReal ⁻¹' D) ∧ IsDiscrete (SorgenfreyLine.toReal ⁻¹' D) := by
  have hnbhd : ∀ x : ℝ, ∃ y > x, ∀ z ∈ Ico x y, z ∈ D → z = x := fun x ↦ by
    by_cases h : ({d ∈ D | x < d}).Nonempty
    · have hwf : ({d ∈ D | x < d}).IsWF := hwo.mono fun _ hd ↦ hd.1
      let d₀ := hwf.min h
      have hd₀_mem : d₀ ∈ {d ∈ D | x < d} := hwf.min_mem h
      refine ⟨d₀, hd₀_mem.2, fun z hz hzD ↦ ?_⟩
      by_contra hne
      have hgt : x < z := lt_of_le_of_ne hz.1 (Ne.symm hne)
      exact (hwf.not_lt_min h ⟨hzD, hgt⟩) hz.2
    · rw [Set.not_nonempty_iff_eq_empty] at h
      refine ⟨x + 1, lt_add_one x, fun z hz hzD ↦ ?_⟩
      by_contra hne
      have hgt : x < z := lt_of_le_of_ne hz.1 (Ne.symm hne)
      have : z ∈ ({d ∈ D | x < d} : Set ℝ) := ⟨hzD, hgt⟩
      rw [h] at this
      exact this
  refine ⟨isOpen_compl_iff.mp ?_, ?_⟩
  · rw [SorgenfreyLine.isOpen_iff]
    intro x hx
    obtain ⟨y, hy, hdisj⟩ := hnbhd (SorgenfreyLine.toReal x)
    refine ⟨SorgenfreyLine.toReal.symm y, hy, fun z hz hzD ↦ hx ?_⟩
    have : SorgenfreyLine.toReal z = SorgenfreyLine.toReal x := hdisj _ hz hzD
    have : z = x := SorgenfreyLine.toReal.injective this
    exact this ▸ hzD
  · rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro x hx
    obtain ⟨y, hy, hdisj⟩ := hnbhd (SorgenfreyLine.toReal x)
    refine ⟨Ico x (SorgenfreyLine.toReal.symm y),
      SorgenfreyLine.isOpen_Ico x (SorgenfreyLine.toReal.symm y), ?_⟩
    ext z
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hz, hzD⟩
      exact SorgenfreyLine.toReal.injective (hdisj _ hz hzD)
    · rintro rfl
      exact ⟨⟨le_rfl, hy⟩, hx⟩

/-- Covering `[a, a + 1)` by a well-ordered subset using transfinite recursion on `Ordinal`. -/
private theorem exists_wellOrdered_cover_Ico (a : ℝ) (b : ℝ → ℝ) (hb : ∀ x, x < b x) :
    ∃ D : Set ℝ, D ⊆ Ico a (a + 1) ∧ D.IsWF ∧
      ∀ x ∈ Ico a (a + 1), ∃ d ∈ D, x ∈ Ico d (b d) := by
  let f : Ordinal.{0} → ℝ := fun α ↦
    Ordinal.limitRecOn α a
      (fun _ prev ↦ if prev < a + 1 then min (a + 1) (b prev) else a + 1)
      (fun o _ prev ↦ sSup (range fun β : Iio o ↦ prev β.val β.property))
  have hf_zero : f 0 = a := by simp only [Ordinal.limitRecOn_zero, f]
  have hf_succ : ∀ α, f (Order.succ α) = if f α < a + 1 then min (a + 1) (b (f α)) else a + 1 :=
    fun α ↦ by simp only [Order.succ_eq_add_one, Ordinal.limitRecOn_add_one, f]
  have hf_limit : ∀ o, Order.IsSuccLimit o → f o = sSup (range fun β : Iio o ↦ f β.val) :=
    fun o ho ↦ by simp only [Ordinal.limitRecOn_limit _ _ _ _ ho, f]
  have hf_le_top : ∀ α, f α ≤ a + 1 := by
    intro α
    induction α using Ordinal.limitRecOn with
    | zero => rw [hf_zero]; linarith
    | add_one α _ =>
      rw [← Order.succ_eq_add_one, hf_succ]
      split_ifs
      · exact min_le_left _ _
      · exact le_rfl
    | limit o ho ih =>
      rw [hf_limit o ho]
      refine csSup_le ?_ ?_
      · exact ⟨f 0, ⟨⟨0, ho.pos⟩, rfl⟩⟩
      · rintro _ ⟨⟨β, hβ⟩, rfl⟩; exact ih β hβ
  have hf_mono : Monotone f := by
    intro α β hαβ
    induction β using Ordinal.limitRecOn generalizing α with
    | zero =>
      have : α = 0 := le_antisymm hαβ bot_le
      rw [this]
    | add_one β ih =>
      rcases eq_or_lt_of_le hαβ with rfl | hlt
      · exact le_rfl
      · have hle : α ≤ β := Order.lt_succ_iff.mp (Order.succ_eq_add_one β ▸ hlt)
        have hstep : f β ≤ f (Order.succ β) := by
          rw [hf_succ]
          split_ifs with h
          · exact le_min (hf_le_top β) (hb (f β)).le
          · exact hf_le_top β
        exact (ih hle).trans (Order.succ_eq_add_one β ▸ hstep)
    | limit o ho ih =>
      rcases eq_or_lt_of_le hαβ with rfl | hlt
      · exact le_rfl
      · rw [hf_limit o ho]
        refine le_csSup ⟨a + 1, ?_⟩ ⟨⟨α, hlt⟩, rfl⟩
        rintro _ ⟨⟨γ, hγ⟩, rfl⟩; exact hf_le_top γ
  have hf_strict : ∀ {α β}, α < β → f α < a + 1 → f α < f β := by
    intro α β hlt hfa
    have hsucc_le : Order.succ α ≤ β := Order.succ_le_of_lt hlt
    have hstep : f α < f (Order.succ α) := by
      rw [hf_succ]
      simp only [hfa, ↓reduceIte]
      exact lt_min hfa (hb (f α))
    exact hstep.trans_le (hf_mono hsucc_le)
  -- `f` must reach `a + 1` at some ordinal (otherwise `f` injects `(succ #ℝ).ord.ToType` into `ℝ`).
  have hreach : ∃ α : Ordinal.{0}, a + 1 ≤ f α := by
    by_contra hno
    push Not at hno
    have hinj : Injective f := fun α β h ↦ by
      rcases lt_trichotomy α β with hlt | rfl | hgt
      · exact absurd h (hf_strict hlt (hno α)).ne
      · rfl
      · exact absurd h.symm (hf_strict hgt (hno β)).ne
    have hcard : #(Order.succ (#ℝ)).ord.ToType ≤ #ℝ := by
      let r := (· < · : (Order.succ (#ℝ)).ord.ToType → (Order.succ (#ℝ)).ord.ToType → Prop)
      refine Cardinal.mk_le_of_injective (f := fun x ↦ f (Ordinal.typein r x)) ?_
      intro x y h
      exact (Ordinal.typein_inj r).mp (hinj h)
    rw [Cardinal.mk_toType, Cardinal.card_ord] at hcard
    exact (Order.lt_succ (#ℝ)).not_ge hcard
  let D : Set ℝ := {y | ∃ α : Ordinal.{0}, f α = y ∧ y < a + 1}
  refine ⟨D, ?_, ?_, ?_⟩
  · rintro y ⟨α, rfl, hlt⟩
    exact ⟨hf_zero ▸ hf_mono bot_le, hlt⟩
  · rw [Set.isWF_iff_no_descending_seq]
    intro g hg hgD
    choose α hαeq hαlt using hgD
    have hαanti : StrictAnti α := by
      intro m n hmn
      by_contra hle
      have hge : α m ≤ α n := not_lt.mp hle
      have : g m ≤ g n := hαeq m ▸ hαeq n ▸ hf_mono hge
      exact (hg hmn).not_ge this
    exact not_strictAnti_of_wellFoundedLT hαanti
  · intro x hx
    have hex : ({α : Ordinal.{0} | x < f α}).Nonempty := by
      obtain ⟨α, hα⟩ := hreach
      exact ⟨α, hx.2.trans_le hα⟩
    let α := wellFounded_lt.min {α : Ordinal.{0} | x < f α} hex
    have hα_gt : x < f α := wellFounded_lt.min_mem {α : Ordinal.{0} | x < f α} hex
    have hα_min : ∀ β < α, f β ≤ x := fun β hβ ↦
      not_lt.mp fun hlt ↦
        wellFounded_lt.not_lt_min {α : Ordinal.{0} | x < f α} (show β ∈ {α | x < f α} from hlt) hβ
    have hα_ne0 : α ≠ 0 := fun h0 ↦ (h0 ▸ hα_gt).not_ge (hf_zero ▸ hx.1)
    have hα_notlim : ¬Order.IsSuccLimit α := by
      intro hlim
      rw [hf_limit α hlim] at hα_gt
      have hne : (range fun β : Iio α ↦ f β.val).Nonempty := ⟨f 0, ⟨⟨0, hlim.pos⟩, rfl⟩⟩
      obtain ⟨_, ⟨⟨β, hβ⟩, rfl⟩, hβgt⟩ := exists_lt_of_lt_csSup hne hα_gt
      exact hβgt.not_ge (hα_min β hβ)
    have hsucc : ∀ γ : Ordinal.{0}, γ ≠ 0 → ¬Order.IsSuccLimit γ → ∃ β, γ = Order.succ β := by
      intro γ
      induction γ using Ordinal.limitRecOn with
      | zero => intro h _; exact False.elim (h rfl)
      | add_one β _ => intro _ _; exact ⟨β, (Order.succ_eq_add_one β).symm⟩
      | limit o ho _ => intro _ h; exact False.elim (h ho)
    obtain ⟨β, hβeq⟩ := hsucc α hα_ne0 hα_notlim
    rw [hβeq] at hα_gt hα_min
    have hβ_le : f β ≤ x := hα_min β (Order.lt_succ β)
    have hβ_lt : f β < a + 1 := hβ_le.trans_lt hx.2
    refine ⟨f β, ⟨β, rfl, hβ_lt⟩, hβ_le, ?_⟩
    rw [hf_succ] at hα_gt
    simp only [hβ_lt, ↓reduceIte] at hα_gt
    exact hα_gt.trans_le (min_le_right _ _)

/-- The Sorgenfrey line is a van Douwen D-space. -/
theorem sorgenfreyLine_vanDouwenDSpace : VanDouwenDSpace SorgenfreyLine := by
  intro N hN
  have hstep : ∀ x : ℝ, ∃ y > x, Ico (SorgenfreyLine.toReal.symm x)
      (SorgenfreyLine.toReal.symm y) ⊆ N (SorgenfreyLine.toReal.symm x) := fun x ↦ by
    obtain ⟨y, hy, hsub⟩ := SorgenfreyLine.isOpen_iff.mp (hN (SorgenfreyLine.toReal.symm x)).2
      (SorgenfreyLine.toReal.symm x) (hN (SorgenfreyLine.toReal.symm x)).1
    exact ⟨SorgenfreyLine.toReal y, hy, hsub⟩
  choose b hb hNsub using hstep
  have hpiece : ∀ n : ℤ, ∃ D : Set ℝ, D ⊆ Ico (n : ℝ) ((n : ℝ) + 1) ∧ D.IsWF ∧
      ∀ x ∈ Ico (n : ℝ) ((n : ℝ) + 1), ∃ d ∈ D, x ∈ Ico d (b d) :=
    fun n ↦ exists_wellOrdered_cover_Ico (n : ℝ) b hb
  choose D hDsub hDwf hDcov using hpiece
  let Dtot : Set ℝ := ⋃ n : ℤ, D n
  have hDtot_wf : ∀ n : ℤ, IsClosed (SorgenfreyLine.toReal ⁻¹' D n) ∧
      IsDiscrete (SorgenfreyLine.toReal ⁻¹' D n) :=
    fun n ↦ isClosed_and_isDiscrete_sorgenfrey_of_wellOrdered (hDwf n)
  -- Each `[n, n + 1)` is clopen in `SorgenfreyLine`, so the union `⋃ n, D n` is closed discrete.
  have hcl : IsClosed (SorgenfreyLine.toReal ⁻¹' Dtot) := by
    rw [← isOpen_compl_iff, SorgenfreyLine.isOpen_iff]
    intro x hx
    let n : ℤ := ⌊SorgenfreyLine.toReal x⌋
    have hx_Ico : SorgenfreyLine.toReal x ∈ Ico (n : ℝ) ((n : ℝ) + 1) :=
      ⟨Int.floor_le _, Int.lt_floor_add_one _⟩
    have hx_notDn : x ∉ SorgenfreyLine.toReal ⁻¹' D n := fun h ↦ hx (mem_iUnion.mpr ⟨n, h⟩)
    obtain ⟨y, hy, hsub⟩ := SorgenfreyLine.isOpen_iff.mp (hDtot_wf n).1.isOpen_compl x hx_notDn
    let y' : ℝ := min (SorgenfreyLine.toReal y) ((n : ℝ) + 1)
    refine ⟨SorgenfreyLine.toReal.symm y', lt_min hy hx_Ico.2, fun z hz hzD ↦ ?_⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hzD
    have hzm : SorgenfreyLine.toReal z ∈ Ico (m : ℝ) ((m : ℝ) + 1) := hDsub m hm
    have hzn : SorgenfreyLine.toReal z ∈ Ico (n : ℝ) ((n : ℝ) + 1) :=
      ⟨hx_Ico.1.trans hz.1, hz.2.trans_le (min_le_right _ _)⟩
    have hmeq : m = n := by
      have h1 : (m : ℝ) < (n : ℝ) + 1 := hzm.1.trans_lt hzn.2
      have h2 : (n : ℝ) < (m : ℝ) + 1 := hzn.1.trans_lt hzm.2
      have h1' : m < n + 1 := by exact_mod_cast h1
      have h2' : n < m + 1 := by exact_mod_cast h2
      omega
    rw [hmeq] at hm
    exact hsub ⟨hz.1, hz.2.trans_le (min_le_left _ _)⟩ hm
  have hdisc : IsDiscrete (SorgenfreyLine.toReal ⁻¹' Dtot) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro x hx
    let n : ℤ := ⌊SorgenfreyLine.toReal x⌋
    have hx_Ico : SorgenfreyLine.toReal x ∈ Ico (n : ℝ) ((n : ℝ) + 1) :=
      ⟨Int.floor_le _, Int.lt_floor_add_one _⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    have hmeq : m = n := by
      have hxm := hDsub m hm
      have h1 : m < n + 1 := by exact_mod_cast hxm.1.trans_lt hx_Ico.2
      have h2 : n < m + 1 := by exact_mod_cast hx_Ico.1.trans_lt hxm.2
      omega
    rw [hmeq] at hm
    obtain ⟨U, hUo, hUeq⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hDtot_wf n).2 x hm
    have hxU : x ∈ U := (hUeq.symm ▸ mem_singleton x).1
    obtain ⟨y, hy, hsub⟩ := SorgenfreyLine.isOpen_iff.mp hUo x hxU
    let y' : ℝ := min (SorgenfreyLine.toReal y) ((n : ℝ) + 1)
    refine ⟨Ico x (SorgenfreyLine.toReal.symm y'),
      SorgenfreyLine.isOpen_Ico x (SorgenfreyLine.toReal.symm y'), ?_⟩
    ext z
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hz, hzD⟩
      obtain ⟨k, hk⟩ := mem_iUnion.mp hzD
      have hzk := hDsub k hk
      have hzn : SorgenfreyLine.toReal z ∈ Ico (n : ℝ) ((n : ℝ) + 1) :=
        ⟨hx_Ico.1.trans hz.1, hz.2.trans_le (min_le_right _ _)⟩
      have hkeq : k = n := by
        have h1 : k < n + 1 := by exact_mod_cast hzk.1.trans_lt hzn.2
        have h2 : n < k + 1 := by exact_mod_cast hzn.1.trans_lt hzk.2
        omega
      rw [hkeq] at hk
      have hzU : z ∈ U := hsub ⟨hz.1, hz.2.trans_le (min_le_left _ _)⟩
      exact mem_singleton_iff.mp (hUeq ▸ ⟨hzU, hk⟩)
    · rintro rfl
      exact ⟨⟨le_rfl, lt_min hy hx_Ico.2⟩, hx⟩
  refine ⟨SorgenfreyLine.toReal ⁻¹' Dtot, hcl, hdisc, eq_univ_of_forall fun x ↦ ?_⟩
  let n : ℤ := ⌊SorgenfreyLine.toReal x⌋
  have hx_Ico : SorgenfreyLine.toReal x ∈ Ico (n : ℝ) ((n : ℝ) + 1) :=
    ⟨Int.floor_le _, Int.lt_floor_add_one _⟩
  obtain ⟨d, hd, hxd⟩ := hDcov n (SorgenfreyLine.toReal x) hx_Ico
  refine mem_iUnion₂.mpr ⟨SorgenfreyLine.toReal.symm d, mem_iUnion.mpr ⟨n, hd⟩, ?_⟩
  exact hNsub d hxd

/-! ### 6. `CofiniteTopology (Set ℝ)` has weight strictly greater than `𝔠` -/

/-- The cofinite topology on `Set ℝ` does not have weight at most `𝔠`: every nonempty member of
a base has finite complement, and their complements cover `Set ℝ`, forcing the base to have
cardinality at least `2 ^ 𝔠 > 𝔠`. -/
theorem cofinitePowerSetReals_not_weightAtMostContinuum :
    ¬WeightAtMostContinuum (CofiniteTopology (Set ℝ)) := by
  rintro ⟨⟨B, hB, hBcard⟩⟩
  let Bne : Set (Set (CofiniteTopology (Set ℝ))) := {U ∈ B | U.Nonempty}
  have hcov : (univ : Set (CofiniteTopology (Set ℝ))) ⊆ ⋃ U ∈ Bne, Uᶜ := by
    intro x _
    have hnt : Nontrivial (CofiniteTopology (Set ℝ)) := by
      refine ⟨CofiniteTopology.of ∅, CofiniteTopology.of univ, fun h ↦ ?_⟩
      exact Set.empty_ne_univ (CofiniteTopology.of.injective h)
    obtain ⟨y, hyx⟩ := exists_ne x
    have hopen : IsOpen ({x}ᶜ : Set (CofiniteTopology (Set ℝ))) :=
      isClosed_singleton.isOpen_compl
    obtain ⟨U, hUB, hyU, hUsub⟩ := hB.isOpen_iff.mp hopen y hyx
    exact mem_iUnion₂.mpr ⟨U, ⟨hUB, ⟨y, hyU⟩⟩, fun hxU ↦ hUsub hxU rfl⟩
  have hfin : ∀ U ∈ Bne, Uᶜ.Finite := fun U hU ↦
    CofiniteTopology.isOpen_iff.mp (hB.isOpen hU.1) hU.2
  have hle : #(CofiniteTopology (Set ℝ)) ≤ #Bne * ℵ₀ := by
    have h1 : #(CofiniteTopology (Set ℝ)) ≤ #(⋃ U ∈ Bne, Uᶜ) := by
      rw [← Cardinal.mk_univ]
      exact Cardinal.mk_le_mk_of_subset hcov
    refine h1.trans ?_
    have hcov_eq : (⋃ U ∈ Bne, Uᶜ) = ⋃ U : Bne, (U.valᶜ : Set (CofiniteTopology (Set ℝ))) := by
      ext z; simp only [mem_iUnion, mem_compl_iff, exists_prop, iUnion_coe_set]
    rw [hcov_eq]
    calc #(⋃ U : Bne, (U.valᶜ : Set (CofiniteTopology (Set ℝ))))
        ≤ Cardinal.sum (fun U : Bne ↦ #(U.valᶜ : Set (CofiniteTopology (Set ℝ)))) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Bne ↦ ℵ₀) :=
          Cardinal.sum_le_sum _ _ fun U ↦ (hfin U.val U.property).countable.le_aleph0
      _ = #Bne * ℵ₀ := by simp only [Cardinal.sum_const, Cardinal.lift_eq_id, id_eq]
  have hBne_le : #Bne ≤ 𝔠 :=
    (Cardinal.mk_le_mk_of_subset (s := Bne) (t := B) fun _ h ↦ h.1).trans hBcard
  have hcard : #(CofiniteTopology (Set ℝ)) ≤ 𝔠 := by
    calc #(CofiniteTopology (Set ℝ))
        ≤ #Bne * ℵ₀ := hle
      _ ≤ 𝔠 * ℵ₀ := mul_le_mul_left hBne_le ℵ₀
      _ = 𝔠 := by rw [mul_comm, Cardinal.aleph0_mul_continuum]
  rw [HasCofiniteTopology.power_card] at hcard
  exact (Cardinal.cantor 𝔠).not_ge hcard

/-! ### 7. `SignTriples.Space` is not semiregular -/

/-- The antipodal quotient of nonzero sign triples is not semiregular: the principal open
neighbourhood of `±(+, 0, 0)` is dense yet proper, so every regular open neighbourhood of
`±(+, 0, 0)` is the whole space. -/
theorem antipodalSignTriples_not_semiregularSpace :
    ¬SemiregularSpace SignTriples.Space := by
  rintro ⟨hSR⟩
  let a : SignTriples.Sheet := ⟨(SignTriples.Sign.mark true, .zero, .zero), Or.inl (by decide)⟩
  let b : SignTriples.Sheet :=
    ⟨(.zero, SignTriples.Sign.mark true, .zero), Or.inr (Or.inl (by decide))⟩
  let W : Set SignTriples.Space :=
    {z | ∃ s : SignTriples.Sheet, SignTriples.project s = z ∧ s.val.1 ≠ .zero}
  have hW_pre : SignTriples.project ⁻¹' W = {s : SignTriples.Sheet | s.val.1 ≠ .zero} := by
    ext s
    simp only [mem_preimage, mem_ofPred_eq, W]
    constructor
    · rintro ⟨t, ht, ht1⟩
      rcases SignTriples.project_eq_iff.mp ht with rfl | rfl
      · exact ht1
      · intro h0
        apply ht1
        show (SignTriples.opposite s).val.1 = .zero
        change SignTriples.flip s.val.1 = .zero
        rw [h0]; rfl
    · intro hs; exact ⟨s, rfl, hs⟩
  have hWo : IsOpen W := by
    rw [show IsOpen W ↔ IsOpen (SignTriples.project ⁻¹' W) from
      isQuotientMap_quotient_mk'.isOpen_preimage.symm, hW_pre,
      Topology.IsUpperSet.isOpen_iff_isUpperSet]
    intro s t hst hs
    rcases hst.1 with h0 | heq
    · exact absurd h0 hs
    · change t.val.1 ≠ .zero
      rw [← heq]
      exact hs
  have haW : SignTriples.project a ∈ W := ⟨a, rfl, by decide⟩
  have hbNotW : SignTriples.project b ∉ W := by
    intro hb
    have : b ∈ SignTriples.project ⁻¹' W := hb
    rw [hW_pre] at this
    exact this rfl
  obtain ⟨U, hUreg, haU, hUW⟩ := hSR.exists_subset_of_mem_open haW hWo
  have hUo : IsOpen U := hSR.isOpen hUreg
  have hU_dense : closure U = univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨s, rfl⟩ := SignTriples.quotient_covering.surjective z
    rw [mem_closure_iff]
    intro V hVo hsV
    have hVpre : IsUpperSet (SignTriples.project ⁻¹' V) :=
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp
        (hVo.preimage SignTriples.quotient_covering.continuous)
    have hUpre : IsUpperSet (SignTriples.project ⁻¹' U) :=
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp
        (hUo.preimage SignTriples.quotient_covering.continuous)
    let fill : SignTriples.Sign → SignTriples.Sign
      | .zero => .mark true
      | .mark k => .mark k
    have hfill_le : ∀ x : SignTriples.Sign, x ≤ fill x := fun x ↦ by
      cases x with
      | zero => exact Or.inl rfl
      | mark k => exact Or.inr rfl
    have hfill_ne : ∀ x : SignTriples.Sign, fill x ≠ .zero := fun x ↦ by
      cases x <;> simp [fill]
    let m : SignTriples.Sheet :=
      ⟨(fill s.val.1, fill s.val.2.1, fill s.val.2.2), Or.inl (hfill_ne s.val.1)⟩
    have hsm : s ≤ m := ⟨hfill_le _, hfill_le _, hfill_le _⟩
    have hmV : SignTriples.project m ∈ V := hVpre hsm hsV
    have hmU : SignTriples.project m ∈ U := by
      cases h : s.val.1 with
      | zero =>
        have ham : a ≤ m := ⟨Or.inr (by simp only [ne_eq, h, fill, a, m]), Or.inl rfl, Or.inl rfl⟩
        exact hUpre ham haU
      | mark k =>
        cases k
        · have ham : a ≤ SignTriples.opposite m := by
            refine ⟨Or.inr ?_, Or.inl rfl, Or.inl rfl⟩
            change SignTriples.Sign.mark true = SignTriples.flip (fill s.val.1)
            rw [h]; rfl
          have : SignTriples.project (SignTriples.opposite m) ∈ U := hUpre ham haU
          rwa [SignTriples.project_eq_iff.mpr (Or.inr rfl)] at this
        · have ham : a ≤ m := ⟨Or.inr (by simp only [ne_eq, h, fill, a, m]), Or.inl rfl, Or.inl rfl⟩
          exact hUpre ham haU
    exact ⟨SignTriples.project m, hmV, hmU⟩
  have hU_univ : U = univ := by
    have hreg : interior (closure U) = U := hUreg
    rw [hU_dense, interior_univ] at hreg
    exact hreg.symm
  exact hbNotW (hUW (hU_univ ▸ mem_univ _))

/-! ### 8. `Fortissimo (Set ℝ)` is not locally orderable -/

/-- Every open neighbourhood of `Fortissimo.point` has countable complement. -/
private theorem fortissimo_compl_countable {X : Type*} {W : Set (Fortissimo X)}
    (hWo : IsOpen W) (hWp : Fortissimo.point ∈ W) : Wᶜ.Countable := by
  have hc : (Fortissimo.some ⁻¹' W : Set X)ᶜ.Countable := Fortissimo.isOpen_iff.mp hWo hWp
  refine (hc.image Fortissimo.some).mono fun z hz ↦ ?_
  cases z with
  | point => exact absurd hWp hz
  | coe x => exact ⟨x, hz, rfl⟩

/-- Any linear order whose principal lower sets are all countable has cardinality at most `ℵ₁`. -/
private theorem card_le_aleph_one_of_countable_Iic {α : Type} [LinearOrder α]
    (hIic : ∀ a : α, (Iic a).Countable) : #α ≤ ℵ₁ := by
  by_contra hgt
  push Not at hgt
  have hstep : ∀ s : Set α, #s < ℵ₁ → ∃ y : α, ∀ x ∈ s, x < y := fun s hs ↦ by
    have hsc : s.Countable := Cardinal.le_aleph0_iff_set_countable.mp
      (Order.lt_succ_iff.mp (Cardinal.succ_aleph0 ▸ hs))
    have hcov_c : (⋃ x ∈ s, Iic x).Countable := hsc.biUnion fun x _ ↦ hIic x
    have hcov_lt : #(⋃ x ∈ s, Iic x) < #α :=
      (Cardinal.le_aleph0_iff_set_countable.mpr hcov_c).trans_lt
        (Cardinal.aleph0_lt_aleph_one.trans hgt)
    have hne : ((⋃ x ∈ s, Iic x)ᶜ : Set α).Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
      rw [hemp, Cardinal.mk_univ] at hcov_lt
      exact lt_irrefl _ hcov_lt
    obtain ⟨y, hy⟩ := hne
    refine ⟨y, fun x hx ↦ ?_⟩
    by_contra hle
    exact hy (mem_iUnion₂.mpr ⟨x, hx, not_lt.mp hle⟩)
  let stepFn : (β : OmegaOne) → ((γ : OmegaOne) → γ < β → α) → α := fun β ih ↦
    Classical.choose (hstep (range fun γ : Iio β ↦ ih γ.val γ.property) (by
      have h1 : #(range fun γ : Iio β ↦ ih γ.val γ.property) ≤ #(Iio β) := Cardinal.mk_range_le
      have h2 : #(Iio β) ≤ ℵ₀ := (OmegaOne.countable_Iio β).le_aleph0
      exact h1.trans_lt (h2.trans_lt Cardinal.aleph0_lt_aleph_one)))
  let g : OmegaOne → α := wellFounded_lt.fix stepFn
  have hg_strict : StrictMono g := fun β₁ β₂ hlt ↦ by
    have hfix : g β₂ = stepFn β₂ (fun γ _ ↦ g γ) := wellFounded_lt.fix_eq stepFn β₂
    rw [hfix]
    have hspec := Classical.choose_spec (hstep (range fun γ : Iio β₂ ↦ g γ.val) (by
      have h1 : #(range fun γ : Iio β₂ ↦ g γ.val) ≤ #(Iio β₂) := Cardinal.mk_range_le
      have h2 : #(Iio β₂) ≤ ℵ₀ := (OmegaOne.countable_Iio β₂).le_aleph0
      exact h1.trans_lt (h2.trans_lt Cardinal.aleph0_lt_aleph_one)))
    exact hspec (g β₁) ⟨⟨β₁, hlt⟩, rfl⟩
  have hω₁ : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hcov_card : #(⋃ β : OmegaOne, Iic (g β)) ≤ ℵ₁ := by
    calc #(⋃ β : OmegaOne, Iic (g β))
        ≤ Cardinal.sum (fun β : OmegaOne ↦ #(Iic (g β))) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : OmegaOne ↦ ℵ₀) :=
          Cardinal.sum_le_sum _ _ fun β ↦ (hIic (g β)).le_aleph0
      _ = #OmegaOne * ℵ₀ := by simp only [Cardinal.sum_const, Cardinal.lift_eq_id, id_eq,
          Cardinal.aleph0_le_mk, Cardinal.mul_aleph0_eq]
      _ = ℵ₁ * ℵ₀ := by rw [hω₁]
      _ = ℵ₁ := Cardinal.mul_eq_left (le_of_lt Cardinal.aleph0_lt_aleph_one)
          (le_of_lt Cardinal.aleph0_lt_aleph_one) Cardinal.aleph0_ne_zero
  have hne : ((⋃ β : OmegaOne, Iic (g β))ᶜ : Set α).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    rw [hemp, Cardinal.mk_univ] at hcov_card
    exact hgt.not_ge hcov_card
  obtain ⟨b, hb⟩ := hne
  have hsub : range g ⊆ Iic b := by
    rintro _ ⟨β, rfl⟩
    by_contra hnot
    exact hb (mem_iUnion.mpr ⟨β, (lt_of_not_ge hnot).le⟩)
  have hle_ω₁ : #OmegaOne ≤ ℵ₀ := by
    rw [← Cardinal.mk_range_eq g hg_strict.injective]
    exact ((hIic b).mono hsub).le_aleph0
  rw [hω₁] at hle_ω₁
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle_ω₁

/-- The fortissimo space on `Set ℝ` is not locally orderable: any linearly ordered neighbourhood
of the non-isolated point has cardinality at most `ℵ₁ ≤ 𝔠 < 2 ^ 𝔠`. -/
theorem fortissimoTwoToC_not_locallyOrderableSpace :
    ¬LocallyOrderableSpace (Fortissimo (Set ℝ)) := by
  classical
  rintro ⟨hLO⟩
  obtain ⟨U, hU, o, ho⟩ := hLO Fortissimo.point
  let : LinearOrder U := o
  have : OrderTopology U := ho
  have hUc : Uᶜ.Countable := by
    obtain ⟨W, hWU, hWo, hWp⟩ := mem_nhds_iff.mp hU
    exact (fortissimo_compl_countable hWo hWp).mono (compl_subset_compl.mpr hWU)
  let p : U := ⟨Fortissimo.point, mem_of_mem_nhds hU⟩
  have hIic_count : ∀ a : U, a < p → (Iic a).Countable := fun a hap ↦ by
    obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp (isOpen_Ioi (a := a))
    have hpW : Fortissimo.point ∈ W := by
      have : p ∈ (Subtype.val ⁻¹' W : Set U) := hWU.symm ▸ hap
      exact this
    have hWc : Wᶜ.Countable := fortissimo_compl_countable hWo hpW
    have hsub : Iic a ⊆ Subtype.val ⁻¹' Wᶜ := fun x hxa hxW ↦ by
      have hx_gt : a < x := by
        have : x ∈ (Subtype.val ⁻¹' W : Set U) := hxW
        rwa [hWU] at this
      exact hx_gt.not_ge hxa
    exact (hWc.preimage Subtype.val_injective).mono hsub
  have hIci_count : ∀ b : U, p < b → (Ici b).Countable := fun b hpb ↦ by
    obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp (isOpen_Iio (a := b))
    have hpW : Fortissimo.point ∈ W := by
      have : p ∈ (Subtype.val ⁻¹' W : Set U) := hWU.symm ▸ hpb
      exact this
    have hWc : Wᶜ.Countable := fortissimo_compl_countable hWo hpW
    have hsub : Ici b ⊆ Subtype.val ⁻¹' Wᶜ := fun x hxb hxW ↦ by
      have hx_lt : x < b := by
        have : x ∈ (Subtype.val ⁻¹' W : Set U) := hxW
        rwa [hWU] at this
      exact hx_lt.not_ge hxb
    exact (hWc.preimage Subtype.val_injective).mono hsub
  have hcard_Iio : #(Iio p : Set U) ≤ ℵ₁ := by
    refine card_le_aleph_one_of_countable_Iic fun a ↦ ?_
    exact ((hIic_count a.val a.property).preimage Subtype.val_injective).mono fun z hz ↦ hz
  have hcard_Ioi : #(Ioi p : Set U) ≤ ℵ₁ := by
    have hdual : #((Ioi p : Set U)ᵒᵈ) ≤ ℵ₁ := by
      refine card_le_aleph_one_of_countable_Iic fun b ↦ ?_
      have hb : p < (OrderDual.ofDual b).val := (OrderDual.ofDual b).property
      have hinj : Injective (fun z : (Ioi p : Set U)ᵒᵈ ↦ (OrderDual.ofDual z).val) :=
        Subtype.val_injective.comp OrderDual.ofDual.injective
      exact ((hIci_count (OrderDual.ofDual b).val hb).preimage hinj).mono fun z hz ↦ hz
    exact (Cardinal.mk_congr OrderDual.toDual).trans_le hdual
  have hU_card : #U ≤ ℵ₁ := by
    have hcov : (univ : Set U) = Iio p ∪ {p} ∪ Ioi p := by
      ext x; simp only [mem_univ, mem_union, mem_Iio, mem_singleton_iff, mem_Ioi, true_iff]
      rcases lt_trichotomy x p with h1 | rfl | h2
      · exact Or.inl (Or.inl h1)
      · exact Or.inl (Or.inr rfl)
      · exact Or.inr h2
    calc #U = #(univ : Set U) := (Cardinal.mk_univ).symm
      _ = #((Iio p ∪ {p}) ∪ Ioi p : Set U) := by rw [hcov]
      _ ≤ #(Iio p ∪ {p} : Set U) + #(Ioi p : Set U) := Cardinal.mk_union_le _ _
      _ ≤ (#(Iio p : Set U) + #({p} : Set U)) + #(Ioi p : Set U) :=
          add_le_add_left (Cardinal.mk_union_le _ _) _
      _ ≤ (ℵ₁ + 1) + ℵ₁ := add_le_add (add_le_add hcard_Iio (by simp)) hcard_Ioi
      _ = ℵ₁ := by
          rw [Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one),
            Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  have htot : #(Fortissimo (Set ℝ)) ≤ 𝔠 := by
    have hsum : #(Fortissimo (Set ℝ)) = #U + #(Uᶜ : Set (Fortissimo (Set ℝ))) := by
      have := Cardinal.mk_congr (Equiv.Set.sumCompl U)
      rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id] at this
      exact this.symm
    rw [hsum]
    have h1 : #U ≤ 𝔠 := hU_card.trans
      (Order.succ_le_of_lt Cardinal.aleph0_lt_continuum |> fun h ↦ by
        rwa [Cardinal.succ_aleph0] at h)
    have h2 : #(Uᶜ : Set (Fortissimo (Set ℝ))) ≤ 𝔠 :=
      hUc.le_aleph0.trans (le_of_lt Cardinal.aleph0_lt_continuum)
    exact (add_le_add h1 h2).trans_eq (Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum))
  have h2c : 2 ^ 𝔠 ≤ #(Fortissimo (Set ℝ)) := by
    have h1 : #(Set ℝ) ≤ #(Fortissimo (Set ℝ)) :=
      Cardinal.mk_le_of_injective Fortissimo.some_injective
    rwa [Cardinal.mk_set, Cardinal.mk_real] at h1
  exact (Cardinal.cantor 𝔠).not_ge (h2c.trans htot)

/-! ### 9. `CofiniteLeftRayRat`: homogeneity and failure of strong local homogeneity -/

/-- `CofiniteLeftRayRat` is homogeneous, via rational translations. -/
theorem cofiniteLeftRayRat_homogeneousSpace : HomogeneousSpace CofiniteLeftRayRat := by
  refine ⟨fun x y ↦ ?_⟩
  let toRat : CofiniteLeftRayRat ≃ ℚ := Equiv.refl ℚ
  let q : ℚ := toRat y - toRat x
  let e : CofiniteLeftRayRat ≃ CofiniteLeftRayRat :=
    toRat.trans ((Equiv.addRight q).trans toRat.symm)
  have hcont : ∀ (c : ℚ), Continuous (fun z : CofiniteLeftRayRat ↦ toRat.symm (toRat z + c)) := by
    intro c
    rw [continuous_def]
    intro U hUo
    rw [CofiniteLeftRayRat.isOpen_iff] at hUo ⊢
    intro z hz
    obtain ⟨a, ha, hfin⟩ := hUo (toRat.symm (toRat z + c)) hz
    refine ⟨toRat.symm (toRat a - c), show toRat z < toRat a - c by
      have : toRat z + c < toRat a := ha; linarith, ?_⟩
    have himg : (fun w : CofiniteLeftRayRat ↦ toRat.symm (toRat w + c)) ''
        (Iio (toRat.symm (toRat a - c)) \
          ((fun w : CofiniteLeftRayRat ↦ toRat.symm (toRat w + c)) ⁻¹' U)) ⊆ Iio a \ U := by
      rintro _ ⟨w, ⟨hw1, hw2⟩, rfl⟩
      exact ⟨show toRat w + c < toRat a by have : toRat w < toRat a - c := hw1; linarith, hw2⟩
    have hinj : Injective (fun w : CofiniteLeftRayRat ↦ toRat.symm (toRat w + c)) :=
      fun u v huv ↦ toRat.injective (add_right_cancel (toRat.symm.injective huv))
    exact (hfin.subset himg).of_finite_image hinj.injOn
  refine ⟨{ toEquiv := e, continuous_toFun := hcont q, continuous_invFun := hcont (-q) }, ?_⟩
  change toRat.symm (toRat x + (toRat y - toRat x)) = y
  have : toRat x + (toRat y - toRat x) = toRat y := by ring
  rw [this]
  exact toRat.symm_apply_apply y

/-- Every autohomeomorphism of `CofiniteLeftRayRat` is monotone, because compact sets are
precisely the sets with a greatest element. -/
private theorem cofiniteLeftRayRat_homeo_mono (h : CofiniteLeftRayRat ≃ₜ CofiniteLeftRayRat) :
    Monotone h := by
  intro a b hab
  have hIic_comp : IsCompact (Iic b : Set CofiniteLeftRayRat) :=
    (CofiniteLeftRayRat.isCompact_iff ⟨b, self_mem_Iic⟩).mpr ⟨b, self_mem_Iic, fun _ hz ↦ hz⟩
  have hIio_not : ¬IsCompact (Iio b : Set CofiniteLeftRayRat) := by
    intro hcomp
    obtain ⟨m, hm⟩ := exists_lt b
    obtain ⟨g, hg, hmax⟩ := (CofiniteLeftRayRat.isCompact_iff ⟨m, hm⟩).mp hcomp
    obtain ⟨g', hg1, hg2⟩ := exists_between (show g < b from hg)
    exact hg1.not_ge (hmax hg2)
  have himg_comp : IsCompact (h '' Iic b) := hIic_comp.image h.continuous
  obtain ⟨m, hm, hmax⟩ :=
    (CofiniteLeftRayRat.isCompact_iff ⟨h b, mem_image_of_mem h self_mem_Iic⟩).mp himg_comp
  obtain ⟨z, hz, rfl⟩ := hm
  have hzb : z = b := by
    by_contra hne
    have hzlt : z < b := lt_of_le_of_ne hz hne
    have hIio_img : IsCompact (h '' Iio b) := by
      refine (CofiniteLeftRayRat.isCompact_iff ⟨h z, mem_image_of_mem h hzlt⟩).mpr
        ⟨h z, mem_image_of_mem h hzlt, ?_⟩
      rintro _ ⟨w, hw, rfl⟩
      exact hmax (mem_image_of_mem h (show w ≤ b from (show w < b from hw).le))
    have : IsCompact (Iio b : Set CofiniteLeftRayRat) := by
      have heq : h.symm '' (h '' Iio b) = Iio b := by
        ext w; simp only [mem_image, mem_Iio, exists_exists_and_eq_and,
            Homeomorph.symm_apply_apply, exists_eq_right]
      rw [← heq]
      exact hIio_img.image h.symm.continuous
    exact hIio_not this
  rw [hzb] at hmax
  exact hmax (mem_image_of_mem h hab)

/-- `CofiniteLeftRayRat` is not strongly locally homogeneous: every autohomeomorphism is
order-preserving, so no autohomeomorphism supported in a neighbourhood avoiding `0` can move a
negative point to `1`. -/
theorem cofiniteLeftRayRat_not_stronglyLocallyHomogeneousSpace :
    ¬StronglyLocallyHomogeneousSpace CofiniteLeftRayRat := by
  rintro ⟨hSLH⟩
  let toRat : CofiniteLeftRayRat ≃ ℚ := Equiv.refl ℚ
  let p0 : CofiniteLeftRayRat := toRat.symm 0
  let p1 : CofiniteLeftRayRat := toRat.symm 1
  let p2 : CofiniteLeftRayRat := toRat.symm 2
  have h01 : p0 < p1 := show (0 : ℚ) < 1 by norm_num
  have h12 : p1 < p2 := show (1 : ℚ) < 2 by norm_num
  let W : Set CofiniteLeftRayRat := Iio p2 \ {p0}
  have hWo : IsOpen W := CofiniteLeftRayRat.open_basic p2 (finite_singleton p0)
  have h1W : p1 ∈ W := ⟨h12, h01.ne'⟩
  obtain ⟨U, hUo, h1U, hUW, htrans⟩ := hSLH p1 W hWo h1W
  obtain ⟨a, ha, hfin⟩ := CofiniteLeftRayRat.isOpen_iff.mp hUo p1 h1U
  have hinf : (Iio p0).Infinite := Set.Iio_infinite p0
  obtain ⟨p, hp0, hpU⟩ := (hinf.sdiff hfin).nonempty
  have hp_in_U : p ∈ U := by
    by_contra hnot
    exact hpU ⟨(show p < p0 from hp0).trans (h01.trans ha), hnot⟩
  obtain ⟨h, hhp, hfix⟩ := htrans p hp_in_U p1 h1U
  have h0notU : p0 ∉ U := fun h0 ↦ (hUW h0).2 rfl
  have hfix0 : h p0 = p0 := hfix p0 h0notU
  have hle : h p ≤ h p0 := cofiniteLeftRayRat_homeo_mono h (show p < p0 from hp0).le
  rw [hhp, hfix0] at hle
  exact h01.not_ge hle

/-! ### 10. `FreeUltrafilterTopology` and `DoublePointedCocountable` are SLH -/

/-- The free ultrafilter topology on `ℕ` is strongly locally homogeneous: any transposition of two
points preserves membership in a free ultrafilter and therefore defines an autohomeomorphism. -/
theorem freeUltrafilter_stronglyLocallyHomogeneousSpace :
    StronglyLocallyHomogeneousSpace (UltrafilterTopology (Filter.hyperfilter ℕ)) := by
  classical
  refine ⟨fun x W hWo hxW ↦ ⟨W, hWo, hxW, Subset.rfl, fun a ha b hb ↦ ?_⟩⟩
  let sw : UltrafilterTopology (Filter.hyperfilter ℕ) ≃
      UltrafilterTopology (Filter.hyperfilter ℕ) := Equiv.swap a b
  have hcont : Continuous sw := by
    rw [continuous_def]
    intro s hs
    rcases UltrafilterTopology.isOpen_iff.mp hs with hsF | rfl
    · refine Or.inl ?_
      have hfree : ((UltrafilterTopology.filter (Filter.hyperfilter ℕ) :
          Filter (UltrafilterTopology (Filter.hyperfilter ℕ)))) ≤ cofinite := by
        intro t ht
        exact UltrafilterTopology.mem_filter.mpr (Filter.hyperfilter_le_cofinite ht)
      have hcof : ({a, b}ᶜ : Set (UltrafilterTopology (Filter.hyperfilter ℕ))) ∈
          UltrafilterTopology.filter (Filter.hyperfilter ℕ) :=
        hfree (by simp only [mem_cofinite, compl_compl, finite_insert, finite_singleton])
      refine Filter.mem_of_superset (Filter.inter_mem hsF hcof) fun z ⟨hzs, hzab⟩ ↦ ?_
      have hza : z ≠ a := fun h ↦ hzab (Or.inl h)
      have hzb : z ≠ b := fun h ↦ hzab (Or.inr h)
      simpa [sw, Equiv.swap_apply_of_ne_of_ne hza hzb] using hzs
    · exact Or.inr rfl
  have hcont_inv : Continuous sw.symm := by simpa [sw] using hcont
  refine ⟨Homeomorph.mk sw hcont hcont_inv, Equiv.swap_apply_left a b,
    fun z hz ↦ Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (h ▸ ha)) (fun h ↦ hz (h ▸ hb))⟩

/-- Every open subset of `WithTopology Bool ⊤` is empty or the whole space. -/
private theorem isOpen_withTopology_top {S : Set (WithTopology Bool ⊤)} (hS : IsOpen S) :
    S = ∅ ∨ S = univ := by
  by_cases hne : S.Nonempty
  · right
    obtain ⟨a, ha⟩ := hne
    have h1 : IsOpen[⊤] ((WithTopology.equiv Bool ⊤).symm ⁻¹' S) := hS
    have hmem :
        (WithTopology.equiv Bool ⊤).symm ⁻¹' S ∈ @nhds Bool ⊤ ((WithTopology.equiv Bool ⊤) a) :=
      @IsOpen.mem_nhds Bool ⊤ _ _ h1
        (by
          change (WithTopology.equiv Bool ⊤).symm ((WithTopology.equiv Bool ⊤) a) ∈ S
          rwa [Equiv.symm_apply_apply])
    rw [nhds_top, Filter.mem_top] at hmem
    ext z
    simp only [mem_univ, iff_true]
    have hz : (WithTopology.equiv Bool ⊤) z ∈ (WithTopology.equiv Bool ⊤).symm ⁻¹' S := by
      rw [hmem]; trivial
    rwa [mem_preimage, Equiv.symm_apply_apply] at hz
  · left
    exact Set.not_nonempty_iff_eq_empty.mp hne

/-- The double pointed cocountable topology is strongly locally homogeneous: swapping the two
indiscrete fibres of two points (and flipping the second coordinate when needed) gives a
homeomorphism supported inside the open set. -/
theorem doublePointedCocountable_stronglyLocallyHomogeneousSpace :
    StronglyLocallyHomogeneousSpace (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  classical
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  -- Every open set in `CocountableTopology ℝ × WithTopology Bool ⊤` is a union of rectangles
  -- `U ×ˢ univ` because the second factor is indiscrete.
  obtain ⟨U, V, hUo, hVo, hxU, hxV, hUV⟩ := isOpen_prod_iff.mp hWo x.1 x.2 hxW
  have hVuniv : V = univ := by
    rcases isOpen_withTopology_top hVo with rfl | rfl
    · exact False.elim hxV
    · rfl
  rw [hVuniv] at hUV
  refine ⟨U ×ˢ univ, hUo.prod isOpen_univ, ⟨hxU, trivial⟩, hUV, fun a ha b hb ↦ ?_⟩
  let sw : CocountableTopology ℝ ≃ CocountableTopology ℝ := Equiv.swap a.1 b.1
  let τ : WithTopology Bool ⊤ ≃ WithTopology Bool ⊤ :=
    if a.2 = b.2 then Equiv.refl _ else Equiv.swap a.2 b.2
  have hτ_inv : ∀ c, τ (τ c) = c := fun c ↦ by
    dsimp only [τ]; split_ifs
    · rfl
    · exact Equiv.swap_apply_self _ _ _
  have hsw_mem : ∀ z : CocountableTopology ℝ, z = a.1 ∨ z = b.1 → sw z = a.1 ∨ sw z = b.1 := by
    intro z hz
    rcases hz with rfl | rfl
    · exact Or.inr (Equiv.swap_apply_left _ _)
    · exact Or.inl (Equiv.swap_apply_right _ _)
  let f : CocountableTopology ℝ × WithTopology Bool ⊤ →
      CocountableTopology ℝ × WithTopology Bool ⊤ :=
    fun z ↦ if z.1 = a.1 ∨ z.1 = b.1 then (sw z.1, τ z.2) else z
  have hf_inv : ∀ z, f (f z) = z := fun z ↦ by
    dsimp only [f]
    by_cases h : z.1 = a.1 ∨ z.1 = b.1
    · have h' : sw z.1 = a.1 ∨ sw z.1 = b.1 := hsw_mem z.1 h
      simp only [h, ↓reduceIte, h']
      exact Prod.ext (Equiv.swap_apply_self a.1 b.1 z.1) (hτ_inv z.2)
    · simp only [h, ↓reduceIte]
  let φ : (CocountableTopology ℝ × WithTopology Bool ⊤) ≃
      (CocountableTopology ℝ × WithTopology Bool ⊤) :=
    ⟨f, f, hf_inv, hf_inv⟩
  have hcont : Continuous φ := by
    refine Continuous.prodMk ?_ (continuous_def.mpr fun s hs ↦ ?_)
    · have hfst : (fun z : CocountableTopology ℝ × WithTopology Bool ⊤ ↦ (φ z).1) =
          sw ∘ Prod.fst := by
        funext z
        change (if z.1 = a.1 ∨ z.1 = b.1 then (sw z.1, τ z.2) else z).1 = sw z.1
        split_ifs with h
        · rfl
        · push Not at h
          exact (Equiv.swap_apply_of_ne_of_ne h.1 h.2).symm
      change Continuous (fun z ↦ (φ z).1)
      rw [hfst]
      refine Continuous.comp ?_ continuous_fst
      rw [continuous_def]
      intro s hs
      by_cases hse : s = ∅
      · subst hse; exact isOpen_empty
      · rw [CocountableTopology.isOpen_iff]
        intro _
        have hsc : sᶜ.Countable :=
          CocountableTopology.isOpen_iff.mp hs (Set.ne_empty_iff_nonempty.mp hse)
        have : (sw ⁻¹' s)ᶜ = sw '' sᶜ := by
          ext r; simp only [mem_compl_iff, mem_preimage, mem_image]
          exact ⟨fun hr ↦ ⟨sw r, hr, Equiv.swap_apply_self _ _ _⟩,
            fun ⟨r', hr', hrr⟩ ↦ by rwa [← hrr, Equiv.swap_apply_self]⟩
        rw [this]
        exact hsc.image _
    · rcases isOpen_withTopology_top hs with rfl | rfl <;> simp
  refine ⟨Homeomorph.mk φ hcont hcont, ?_, ?_⟩
  · apply Prod.ext
    · change (if a.1 = a.1 ∨ a.1 = b.1 then (sw a.1, τ a.2) else a).1 = b.1
      simp only [true_or, ↓reduceIte]
      exact Equiv.swap_apply_left _ _
    · change (if a.1 = a.1 ∨ a.1 = b.1 then (sw a.1, τ a.2) else a).2 = b.2
      simp only [true_or, ↓reduceIte]
      dsimp only [τ]
      split_ifs with h
      · exact h
      · exact Equiv.swap_apply_left _ _
  · intro z hz
    have hnot : ¬(z.1 = a.1 ∨ z.1 = b.1) := by
      rintro (h1 | h2)
      · exact hz ⟨h1 ▸ ha.1, trivial⟩
      · exact hz ⟨h2 ▸ hb.1, trivial⟩
    change (if z.1 = a.1 ∨ z.1 = b.1 then (sw z.1, τ z.2) else z) = z
    simp only [hnot, ↓reduceIte]

/-! ### 11. `CofiniteRefinement Spaces.GapGrid.X` is coherent -/

/-- Every subset of `Spaces.GapGrid.X` that is bounded below in both coordinates is compact: by
Dickson's lemma on `ℕ × ℕ`, it contains no infinite antichain or descending sequence, hence is
covered by finitely many of its own principal upper sets. -/
private theorem gapGrid_isCompact_of_bddBelow {A : Set Spaces.GapGrid.X}
    (i₀ j₀ : ℤ) (hbdd : ∀ a ∈ A, i₀ ≤ a.i ∧ j₀ ≤ a.j) : IsCompact A := by
  classical
  by_contra hnot
  rw [isCompact_iff_finite_subcover] at hnot
  push Not at hnot
  obtain ⟨ι, U, hUo, hAcov, hnofin⟩ := hnot
  -- Build a sequence `a : ℕ → Spaces.GapGrid.X` in `A` with `¬(a m ≤ a n)` for all `m < n`.
  have hstep : ∀ (n : ℕ) (prev : Fin n → Spaces.GapGrid.X),
      (∀ k, prev k ∈ A) → ∃ x ∈ A, ∀ k : Fin n, ¬(prev k ≤ x) := by
    intro n prev hprev
    have hchoose : ∀ k : Fin n, ∃ idx : ι, prev k ∈ U idx := fun k ↦
      mem_iUnion.mp (hAcov (hprev k))
    choose idx hidx using hchoose
    let F : Finset ι := Finset.univ.image idx
    have hnotcov : ¬(A ⊆ ⋃ i ∈ F, U i) := hnofin F
    obtain ⟨x, hxA, hxnot⟩ := not_subset.mp hnotcov
    refine ⟨x, hxA, fun k hle ↦ hxnot ?_⟩
    have hup : IsUpperSet (U (idx k)) := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hUo (idx k))
    exact mem_iUnion₂.mpr ⟨idx k, Finset.mem_image_of_mem idx (Finset.mem_univ k), hup hle (hidx k)⟩
  let stepFn : (n : ℕ) → ((k : ℕ) → k < n → {x : Spaces.GapGrid.X // x ∈ A}) →
      {x : Spaces.GapGrid.X // x ∈ A} := fun n ih ↦
    let prev : Fin n → Spaces.GapGrid.X := fun k ↦ (ih k.val k.isLt).val
    let hprev : ∀ k : Fin n, prev k ∈ A := fun k ↦ (ih k.val k.isLt).property
    ⟨Classical.choose (hstep n prev hprev), (Classical.choose_spec (hstep n prev hprev)).1⟩
  let seq : ℕ → {x : Spaces.GapGrid.X // x ∈ A} := wellFounded_lt.fix stepFn
  have hbad : ∀ m n : ℕ, m < n → ¬((seq m).val ≤ (seq n).val) := fun m n hmn ↦ by
    have heq : seq n = stepFn n (fun k _ ↦ seq k) := wellFounded_lt.fix_eq stepFn n
    rw [heq]
    exact (Classical.choose_spec (hstep n (fun k : Fin n ↦ (seq k.val).val)
      (fun k ↦ (seq k.val).property))).2 ⟨m, hmn⟩
  -- Extract a weakly increasing subsequence in the first coordinate `i` (bounded below by `i₀`).
  have hsub1 : ∃ φ : ℕ → ℕ, StrictMono φ ∧ Monotone (fun k ↦ (seq (φ k)).val.i) := by
    let p : ℕ → Prop := fun n ↦ ∀ m ≥ n, (seq n).val.i ≤ (seq m).val.i
    by_cases hinf : {n : ℕ | p n}.Infinite
    · exact ⟨Nat.nth p, Nat.nth_strictMono hinf, fun a b hab ↦
        (Nat.nth_mem_of_infinite hinf a) _ ((Nat.nth_strictMono hinf).monotone hab)⟩
    · exfalso
      rw [Set.not_infinite] at hinf
      obtain ⟨N, hN⟩ := hinf.bddAbove
      have hnext : ∀ n > N, ∃ m > n, (seq m).val.i < (seq n).val.i := fun n hn ↦ by
        have hnotp : ¬p n := fun hp ↦ hn.not_ge (hN hp)
        simp only [p, not_forall, not_le] at hnotp
        obtain ⟨m, hm1, hm2⟩ := hnotp
        exact ⟨m, lt_of_le_of_ne hm1 (fun h ↦ (h ▸ hm2).false), hm2⟩
      let dec : ℕ → {n : ℕ // n > N} := Nat.rec ⟨N + 1, Nat.lt_succ_self N⟩ fun _ cur ↦
        ⟨Classical.choose (hnext cur.val cur.property),
          cur.property.trans (Classical.choose_spec (hnext cur.val cur.property)).1⟩
      have hdec : StrictAnti (fun k ↦ (seq (dec k).val).val.i) :=
        strictAnti_nat_of_succ_lt fun k ↦
          (Classical.choose_spec (hnext (dec k).val (dec k).property)).2
      have hnat : StrictAnti (fun k ↦ ((seq (dec k).val).val.i - i₀).toNat) := fun a b hab ↦ by
        have ha : i₀ ≤ (seq (dec a).val).val.i := (hbdd _ (seq (dec a).val).property).1
        have hb : i₀ ≤ (seq (dec b).val).val.i := (hbdd _ (seq (dec b).val).property).1
        have hlt : (seq (dec b).val).val.i < (seq (dec a).val).val.i := hdec hab
        exact (Int.toNat_lt_toNat (by omega)).mpr (by omega)
      exact not_strictAnti_of_wellFoundedLT hnat
  obtain ⟨φ, hφ_mono, hi_mono⟩ := hsub1
  -- Extract a further subsequence weakly increasing in `j` (bounded below by `j₀`).
  have hsub2 : ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ Monotone (fun k ↦ (seq (φ (ψ k))).val.j) := by
    let p : ℕ → Prop := fun n ↦ ∀ m ≥ n, (seq (φ n)).val.j ≤ (seq (φ m)).val.j
    by_cases hinf : {n : ℕ | p n}.Infinite
    · exact ⟨Nat.nth p, Nat.nth_strictMono hinf, fun a b hab ↦
        (Nat.nth_mem_of_infinite hinf a) _ ((Nat.nth_strictMono hinf).monotone hab)⟩
    · exfalso
      rw [Set.not_infinite] at hinf
      obtain ⟨N, hN⟩ := hinf.bddAbove
      have hnext : ∀ n > N, ∃ m > n, (seq (φ m)).val.j < (seq (φ n)).val.j := fun n hn ↦ by
        have hnotp : ¬p n := fun hp ↦ hn.not_ge (hN hp)
        simp only [p, not_forall, not_le] at hnotp
        obtain ⟨m, hm1, hm2⟩ := hnotp
        exact ⟨m, lt_of_le_of_ne hm1 (fun h ↦ (h ▸ hm2).false), hm2⟩
      let dec : ℕ → {n : ℕ // n > N} := Nat.rec ⟨N + 1, Nat.lt_succ_self N⟩ fun _ cur ↦
        ⟨Classical.choose (hnext cur.val cur.property),
          cur.property.trans (Classical.choose_spec (hnext cur.val cur.property)).1⟩
      have hdec : StrictAnti (fun k ↦ (seq (φ (dec k).val)).val.j) :=
        strictAnti_nat_of_succ_lt fun k ↦
          (Classical.choose_spec (hnext (dec k).val (dec k).property)).2
      have hnat : StrictAnti (fun k ↦ ((seq (φ (dec k).val)).val.j - j₀).toNat) := fun a b hab ↦ by
        have ha : j₀ ≤ (seq (φ (dec a).val)).val.j := (hbdd _ (seq (φ (dec a).val)).property).2
        have hb : j₀ ≤ (seq (φ (dec b).val)).val.j := (hbdd _ (seq (φ (dec b).val)).property).2
        have hlt : (seq (φ (dec b).val)).val.j < (seq (φ (dec a).val)).val.j := hdec hab
        exact (Int.toNat_lt_toNat (by omega)).mpr (by omega)
      exact not_strictAnti_of_wellFoundedLT hnat
  obtain ⟨ψ, hψ_mono, hj_mono⟩ := hsub2
  let k0 := φ (ψ 0)
  let k1 := φ (ψ 1)
  let k2 := φ (ψ 2)
  have hk01 : k0 < k1 := hφ_mono (hψ_mono (by decide))
  have hk12 : k1 < k2 := hφ_mono (hψ_mono (by decide))
  have hk02 : k0 < k2 := hk01.trans hk12
  have hi01 : (seq k0).val.i ≤ (seq k1).val.i := hi_mono (hψ_mono (by decide)).le
  have hi12 : (seq k1).val.i ≤ (seq k2).val.i := hi_mono (hψ_mono (by decide)).le
  have hi02 : (seq k0).val.i ≤ (seq k2).val.i := hi01.trans hi12
  have hj01 : (seq k0).val.j ≤ (seq k1).val.j := hj_mono (by decide)
  have hj12 : (seq k1).val.j ≤ (seq k2).val.j := hj_mono (by decide)
  by_cases h01 : (seq k0).val.j = (seq k1).val.j
  · exact hbad k0 k1 hk01 ⟨hi01, Or.inl h01⟩
  · by_cases h12 : (seq k1).val.j = (seq k2).val.j
    · exact hbad k1 k2 hk12 ⟨hi12, Or.inl h12⟩
    · exact hbad k0 k2 hk02 ⟨hi02, Or.inr (by omega)⟩

/-- `CofiniteRefinement Spaces.GapGrid.X` is coherent: every compact subset of `GapGrid.X` is
bounded below in both coordinates, hence every subset of a compact set is compact. -/
theorem cofiniteRefinementGapGrid_coherentSpace :
    CoherentSpace (CofiniteRefinement Spaces.GapGrid.X) := by
  classical
  refine ⟨fun K₁ K₂ hK₁ _ _ _ ↦ ?_⟩
  rw [CofiniteRefinement.isCompact_iff] at hK₁ ⊢
  have hcov : CofiniteRefinement.val '' K₁ ⊆ ⋃ x ∈ CofiniteRefinement.val '' K₁, Ici x :=
    fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, self_mem_Ici⟩
  have hopen : ∀ x : Spaces.GapGrid.X, IsOpen (Ici x) := fun x ↦
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
  obtain ⟨F, _, hFfin, hFcov⟩ := hK₁.elim_finite_subcover_image (fun x _ ↦ hopen x) hcov
  let Fs : Finset Spaces.GapGrid.X := hFfin.toFinset
  rcases Fs.eq_empty_or_nonempty with hFs | hFne
  · have hemp : CofiniteRefinement.val '' K₁ = ∅ := by
      refine eq_empty_of_subset_empty (hFcov.trans ?_)
      rintro z hz
      obtain ⟨x, hxF, _⟩ := mem_iUnion₂.mp hz
      have : x ∈ Fs := hFfin.mem_toFinset.mpr hxF
      rw [hFs] at this
      exact False.elim (Finset.notMem_empty x this)
    have hsub : CofiniteRefinement.val '' (K₁ ∩ K₂) = ∅ :=
      eq_empty_of_subset_empty ((image_mono inter_subset_left).trans (subset_of_eq hemp))
    rw [hsub]; exact isCompact_empty
  · let i₀ : ℤ := Fs.inf' hFne Spaces.GapGrid.X.i
    let j₀ : ℤ := Fs.inf' hFne Spaces.GapGrid.X.j
    refine gapGrid_isCompact_of_bddBelow i₀ j₀ fun a ha ↦ ?_
    obtain ⟨x, hxF, hxa⟩ := mem_iUnion₂.mp (hFcov (image_mono inter_subset_left ha))
    have hxFs : x ∈ Fs := hFfin.mem_toFinset.mpr hxF
    have hxi : i₀ ≤ x.i := Finset.inf'_le Spaces.GapGrid.X.i hxFs
    have hxj : j₀ ≤ x.j := Finset.inf'_le Spaces.GapGrid.X.j hxFs
    exact ⟨hxi.trans hxa.1, by rcases hxa.2 with heq | hle <;> omega⟩

end TopologyByExample.SemilatticeSeedCompletions
