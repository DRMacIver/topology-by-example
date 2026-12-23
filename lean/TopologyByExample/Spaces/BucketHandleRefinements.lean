/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WidelyConnectedRefinements
public import TopologyByExample.Spaces.IndecomposableExamples
public import Mathlib.Topology.Compactification.StoneCech
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.SparseTwin022
import TopologyByExample.Theorems.TinyBundle031
import TopologyByExample.Theorems.TinyBundle047

/-!
# Widely connected refinements of the bucket-handle continuum

The bucket-handle continuum, the complement of one of its points and the Stone-Čech
compactification of that complement are connected spaces whose connected subsets are dense or
nowhere dense. We collect the properties of these spaces that their separable and metacompact
refinements inherit.

The Stone-Čech compactification also contains a copy of the Stone-Čech compactification of the
natural numbers, the closure of a sequence that converges to the deleted point. The last space
refines the topology except on this copy.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

open IdealRefinement (Codense mem_mono union_mem empty_mem)

/-- The complement of a countable set in an indecomposable metrizable continuum is connected. -/
theorem IndecomposableSpace.isPreconnected_compl_countable {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [SecondCountableTopology X] [ConnectedSpace X] [Nontrivial X]
    (h : IndecomposableSpace X) {D : Set X} (hD : D.Countable) : IsPreconnected Dᶜ := by
  obtain ⟨x, -, hx⟩ := h.exists_new_composant hD isOpen_univ univ_nonempty
  have hc : IsPreconnected (composant x) := isPreconnected_of_forall x fun y hy ↦ by
    obtain ⟨K, hK, hKc, hne, hxK, hyK⟩ := hy
    exact ⟨K, fun z hz ↦ ⟨K, hK, hKc, hne, hxK, hz⟩, hxK, hyK, hKc⟩
  refine hc.subset_closure (fun y hy hyD ↦ hx y hyD (mem_composant_symm hy)) ?_
  rw [(dense_composant x).closure_eq]
  exact subset_univ _

/-- A nontrivial functionally Hausdorff space is not strongly connected. -/
theorem not_stronglyConnectedSpace_of_functionallyHausdorffSpace {X : Type*} [TopologicalSpace X]
    [FunctionallyHausdorffSpace X] [Nontrivial X] : ¬StronglyConnectedSpace X := fun h ↦ by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨f, hx, hy⟩ := FunctionallyHausdorffSpace.exists_continuousMap x y hxy
  have := h.apply_eq_apply ⟨fun z ↦ (f z : ℝ), by fun_prop⟩ x y
  simp [hx, hy] at this

namespace BucketHandle

/-! ### The continuum -/

/-- Connected subsets of the bucket-handle continuum are dense or nowhere dense. -/
instance : ConnectedDichotomySpace Space := indecomposable.connectedDichotomySpace

/-- Dense sequences of the bucket-handle continuum escape from every countable set. -/
theorem hasEscapingDenseSequences_space : HasEscapingDenseSequences Space :=
  hasEscapingDenseSequences fun _ hU hne hc ↦ absurd
    ((continuum_le_mk_of_isOpen hU hne).trans (le_aleph0_iff_set_countable.2 hc))
    (not_le.2 aleph0_lt_continuum)

/-- The bucket-handle continuum has the power of the continuum. -/
theorem mk_space : #Space = 𝔠 :=
  cardinal_mk_le_continuum_of_secondCountable_t0.antisymm
    (mk_univ (α := Space) ▸ continuum_le_mk_of_isOpen isOpen_univ univ_nonempty)

/-! ### The continuum without a point -/

/-- The point all of whose coordinates are zero. -/
def origin : Space := ⟨fun _ ↦ 0, fun _ ↦ tent_zero⟩

/-- The bucket-handle continuum without the point all of whose coordinates are zero. -/
abbrev Punctured : Type := ({origin}ᶜ : Set Space)

/-- The complement of the deleted point is open. -/
theorem isOpen_compl_origin : IsOpen ({origin}ᶜ : Set Space) := isOpen_compl_singleton

/-- Connected subsets of the punctured continuum are dense or nowhere dense. -/
instance : ConnectedDichotomySpace Punctured := .of_isOpen isOpen_compl_origin

/-- Countable sets do not separate the punctured continuum. -/
theorem isPreconnected_compl_punctured {D : Set Punctured} (hD : D.Countable) :
    IsPreconnected Dᶜ := by
  refine IsInducing.subtypeVal.isPreconnected_image.1 ?_
  refine (congrArg IsPreconnected ?_).mp (indecomposable.isPreconnected_compl_countable
    ((hD.image Subtype.val).union (countable_singleton origin)))
  ext x
  constructor
  · intro hx
    exact ⟨⟨x, fun h ↦ hx (.inr h)⟩, fun h ↦ hx (.inl ⟨_, h, rfl⟩), rfl⟩
  · rintro ⟨y, hy, rfl⟩ (⟨z, hz, h⟩ | h)
    · exact hy (Subtype.ext h ▸ hz)
    · exact y.property h

/-- The punctured continuum is preconnected. -/
instance : PreconnectedSpace Punctured :=
  ⟨by simpa using isPreconnected_compl_punctured countable_empty⟩

/-- The punctured continuum is infinite. -/
instance : Infinite Punctured := by
  have : Infinite Space := infinite_iff.2 (aleph0_le_continuum.trans mk_space.ge)
  exact (finite_singleton origin).infinite_compl.to_subtype

/-- The punctured continuum is connected. -/
instance : ConnectedSpace Punctured := ⟨inferInstance⟩

/-- Dense sequences of the punctured continuum escape from every countable set. -/
theorem hasEscapingDenseSequences_punctured : HasEscapingDenseSequences Punctured :=
  hasEscapingDenseSequences fun _ hU hne hc ↦ absurd
    ((continuum_le_mk_of_isOpen hU hne).trans (le_aleph0_iff_set_countable.2 hc))
    (not_le.2 aleph0_lt_continuum)

/-- The punctured continuum has the power of the continuum. -/
theorem mk_punctured : #Punctured = 𝔠 :=
  cardinal_mk_le_continuum_of_secondCountable_t0.antisymm
    (mk_univ (α := Punctured) ▸ continuum_le_mk_of_isOpen isOpen_univ univ_nonempty)

/-- The punctured continuum is dense. -/
theorem denseRange_punctured : DenseRange (Subtype.val : Punctured → Space) := by
  exact (dense_compl_singleton origin).denseRange_subtypeVal

/-- The punctured continuum is not pseudocompact. -/
theorem not_pseudocompactSpace_punctured : ¬PseudocompactSpace Punctured := by
  intro h
  let := TopologicalSpace.metrizableSpaceMetric Space
  let f : C(Punctured, ℝ) := ⟨fun x ↦ (dist x.val origin)⁻¹,
    Continuous.inv₀ (by fun_prop) fun x ↦ dist_ne_zero.2 x.property⟩
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range f).1
  have hp : (0 : ℝ) < (max b 0 + 1)⁻¹ := by positivity
  obtain ⟨x, hx⟩ := denseRange_punctured.exists_mem_open Metric.isOpen_ball
    ⟨origin, Metric.mem_ball_self hp⟩
  have h1 : (max b 0 + 1) < (dist x.val origin)⁻¹ :=
    (lt_inv_comm₀ (dist_pos.2 x.property) (by positivity)).1 hx
  have h2 : (dist x.val origin)⁻¹ ≤ b := hb (mem_range_self x)
  linarith [le_max_left b 0]

/-! ### The compactification of the punctured continuum -/

/-- The Stone-Čech compactification of the punctured continuum. -/
abbrev BetaPunctured : Type := StoneCech Punctured

/-- The continuous map from the compactification to the continuum. -/
noncomputable def collapse : BetaPunctured → Space := stoneCechExtend continuous_subtypeVal

/-- The map to the continuum is continuous. -/
theorem continuous_collapse : Continuous collapse := continuous_stoneCechExtend _

/-- The map to the continuum fixes the points of the punctured continuum. -/
@[simp] theorem collapse_unit (x : Punctured) : collapse (stoneCechUnit x) = x :=
  stoneCechExtend_stoneCechUnit _ x

/-- Only the points of the continuum are mapped outside the deleted point. -/
theorem eq_unit_of_collapse {a : BetaPunctured} {x : Punctured} (h : collapse a = x) :
    a = stoneCechUnit x := by
  obtain ⟨C, hC, hxC, hCs⟩ := exists_compact_subset isOpen_compl_origin x.property
  have hC' : IsCompact (Subtype.val ⁻¹' C : Set Punctured) :=
    IsInducing.subtypeVal.isCompact_preimage' hC (by
      rintro y hy; exact ⟨⟨y, hCs hy⟩, rfl⟩)
  have hcl := (hC'.image continuous_stoneCechUnit).isClosed
  have ha : a ∈ closure (stoneCechUnit '' (Subtype.val ⁻¹' C : Set Punctured)) := by
    refine mem_closure_iff.2 fun W hW haW ↦ ?_
    obtain ⟨y, hy⟩ := denseRange_stoneCechUnit.exists_mem_open
      (hW.inter (isOpen_interior.preimage continuous_collapse))
      ⟨a, haW, show collapse a ∈ interior C from h ▸ hxC⟩
    have hyC : y.val ∈ interior C := collapse_unit y ▸ hy.2
    exact ⟨_, hy.1, y, interior_subset (s := C) hyC, rfl⟩
  rw [hcl.closure_eq] at ha
  obtain ⟨y, -, rfl⟩ := ha
  rw [collapse_unit] at h
  rw [Subtype.ext h]

/-- The punctured continuum is the preimage of the complement of the deleted point. -/
theorem range_unit : range (stoneCechUnit : Punctured → BetaPunctured) = collapse ⁻¹' {origin}ᶜ :=
  subset_antisymm (range_subset_iff.2 fun x h ↦
    x.property ((collapse_unit x).symm.trans h)) fun a ha ↦
    ⟨⟨collapse a, ha⟩, (eq_unit_of_collapse rfl).symm⟩

/-- Distinct points of the punctured continuum are distinct in the compactification. -/
theorem injective_unit : Function.Injective (stoneCechUnit : Punctured → BetaPunctured) :=
  fun x y h ↦ Subtype.ext (by rw [← collapse_unit x, h, collapse_unit])

/-- The image in the continuum of an open set of points of the punctured continuum is open. -/
theorem isOpen_image_collapse {U : Set BetaPunctured} (hU : IsOpen U)
    (h : U ⊆ range stoneCechUnit) : IsOpen (collapse '' U) := by
  have h1 : collapse '' U = Subtype.val '' (stoneCechUnit ⁻¹' U : Set Punctured) := by
    ext y
    constructor
    · rintro ⟨a, ha, rfl⟩
      obtain ⟨x, rfl⟩ := h ha
      exact ⟨x, ha, (collapse_unit x).symm⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨_, hx, collapse_unit x⟩
  rw [h1]
  exact isOpen_compl_origin.isOpenMap_subtypeVal _ (hU.preimage continuous_stoneCechUnit)

/-- Connected subsets of the compactification are dense or nowhere dense. -/
instance : ConnectedDichotomySpace BetaPunctured :=
  .of_continuous continuous_collapse denseRange_stoneCechUnit
    (fun _ hU h ↦ isOpen_image_collapse hU h)
    (by rintro _ ⟨x, rfl⟩ y h; exact eq_unit_of_collapse (h.trans (collapse_unit x)))
    (range_unit ▸ isClosed_singleton.isOpen_compl.preimage continuous_collapse)

/-- The compactification is preconnected. -/
instance : PreconnectedSpace BetaPunctured :=
  denseRange_stoneCechUnit.preconnectedSpace continuous_stoneCechUnit

/-- The compactification has two points. -/
instance : Nontrivial BetaPunctured := injective_unit.nontrivial

/-- The compactification is connected. -/
instance : ConnectedSpace BetaPunctured := ⟨inferInstance⟩

/-- The compactification is separable. -/
instance : SeparableSpace BetaPunctured :=
  denseRange_stoneCechUnit.separableSpace continuous_stoneCechUnit

/-- Dense sequences of the compactification escape from every countable set. -/
theorem hasEscapingDenseSequences_beta : HasEscapingDenseSequences BetaPunctured :=
  hasEscapingDenseSequences_punctured.of_dense continuous_stoneCechUnit injective_unit
    denseRange_stoneCechUnit

/-! ### A copy of the compactification of the natural numbers -/

/-- Some injective sequence in the punctured continuum converges to the deleted point. -/
theorem exists_seq : ∃ x : ℕ → Punctured, Function.Injective x ∧
    Tendsto (fun n ↦ (x n : Space)) atTop (𝓝 origin) := by
  have h : origin ∈ closure ({origin}ᶜ : Set Space) := dense_compl_singleton origin origin
  let := TopologicalSpace.metrizableSpaceMetric Space
  obtain ⟨u, hu⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  have hstep : ∀ r : ℝ, 0 < r → ∃ y : Punctured, dist y.val origin < r := fun r hr ↦ by
    obtain ⟨x, hx⟩ := denseRange_punctured.exists_mem_open Metric.isOpen_ball
      ⟨origin, Metric.mem_ball_self hr⟩
    exact ⟨x, hx⟩
  choose! g hg using hstep
  let x : ℕ → Punctured := fun n ↦ n.rec (g 1) fun n y ↦ g (min (dist y.val origin) (1 / (n + 1)))
  have hpos : ∀ n : ℕ, 0 < min (dist (x n).val origin) (1 / ((n : ℝ) + 1)) := fun n ↦
    lt_min (dist_pos.2 (x n).property) (by positivity)
  have hx : ∀ n : ℕ, dist (x (n + 1)).val origin <
      min (dist (x n).val origin) (1 / ((n : ℝ) + 1)) :=
    fun n ↦ hg _ (hpos n)
  have hanti : StrictAnti fun n ↦ dist (x n).val origin :=
    strictAnti_nat_of_succ_lt fun n ↦ (hx n).trans_le (min_le_left _ _)
  refine ⟨x, fun m n h ↦ hanti.injective (congrArg (fun y : Punctured ↦ dist y.val origin) h), ?_⟩
  refine (tendsto_add_atTop_iff_nat 1).1 (tendsto_iff_dist_tendsto_zero.2 ?_)
  exact squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ ((hx n).trans_le (min_le_right _ _)).le)
    tendsto_one_div_add_atTop_nhds_zero_nat

/-- An injective sequence that converges to the deleted point. -/
noncomputable def approach : ℕ → Punctured := exists_seq.choose

/-- The terms of the sequence are distinct. -/
theorem injective_approach : Function.Injective approach := exists_seq.choose_spec.1

/-- The sequence converges to the deleted point. -/
theorem tendsto_approach : Tendsto (fun n ↦ (approach n : Space)) atTop (𝓝 origin) :=
  exists_seq.choose_spec.2

/-- Every set of terms of the sequence is closed in the punctured continuum. -/
theorem isClosed_image_approach (S : Set ℕ) : IsClosed (approach '' S) := by
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  obtain ⟨V, W, hV, hW, hyV, hW0, hd⟩ := t2_separation y.property
  have h1 : ∀ᶠ n in atTop, (approach n : Space) ∈ W := tendsto_approach (hW.mem_nhds hW0)
  obtain ⟨N, hN⟩ := eventually_atTop.1 h1
  have h2 : IsClosed (approach '' (S ∩ Iio N)) :=
    (((finite_Iio N).inter_of_right S).image _).isClosed
  refine image_mono inter_subset_left (h2.closure_eq ▸ mem_closure_iff.2 fun O hO hyO ↦ ?_)
  obtain ⟨_, ⟨hzO, hzV⟩, n, hn, rfl⟩ := mem_closure_iff.1 hy _
    (hO.inter (hV.preimage continuous_subtypeVal)) ⟨hyO, hyV⟩
  exact ⟨_, hzO, n, ⟨hn, not_le.1 fun hle ↦ disjoint_left.1 hd hzV (hN n hle)⟩, rfl⟩

/-- The extension of the sequence to the ultrafilters on the natural numbers. -/
noncomputable def betaMap : Ultrafilter ℕ → BetaPunctured :=
  Ultrafilter.extend fun n ↦ stoneCechUnit (approach n)

/-- The extension of the sequence is continuous. -/
theorem continuous_betaMap : Continuous betaMap := continuous_ultrafilter_extend _

/-- The extension agrees with the sequence at the principal ultrafilters. -/
@[simp] theorem betaMap_pure (n : ℕ) : betaMap (pure n) = stoneCechUnit (approach n) :=
  congrFun (ultrafilter_extend_extends _) n

/-- The extension is injective. -/
theorem injective_betaMap : Function.Injective betaMap := by
  intro 𝒰 𝒱 h
  refine Ultrafilter.ext fun S ↦ ?_
  have hd : Disjoint (approach '' S) (approach '' Sᶜ) :=
    (disjoint_image_iff injective_approach).2 disjoint_compl_right
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed (isClosed_image_approach S)
    (isClosed_image_approach Sᶜ) hd
  let F : BetaPunctured → unitInterval := stoneCechExtend
    (g := fun x ↦ projIcc (0 : ℝ) 1 zero_le_one (f x)) (continuous_projIcc.comp f.continuous)
  have hF : Continuous F := continuous_stoneCechExtend _
  have hFu : ∀ x, F (stoneCechUnit x) = projIcc (0 : ℝ) 1 zero_le_one (f x) :=
    stoneCechExtend_stoneCechUnit _
  have key : ∀ 𝒲 : Ultrafilter ℕ, (S ∈ 𝒲 → F (betaMap 𝒲) = 0) ∧ (S ∉ 𝒲 → F (betaMap 𝒲) = 1) := by
    intro 𝒲
    have h1 : ∀ R : Set ℕ, R ∈ 𝒲 → ∀ c : unitInterval, (∀ n ∈ R, F (betaMap (pure n)) = c) →
        F (betaMap 𝒲) = c := by
      intro R hR c hc
      have hcl : IsClosed {𝒳 : Ultrafilter ℕ | F (betaMap 𝒳) = c} :=
        isClosed_eq (hF.comp continuous_betaMap) continuous_const
      refine closure_minimal (s := pure '' R) (by rintro _ ⟨n, hn, rfl⟩; exact hc n hn) hcl ?_
      refine mem_closure_iff_nhds.2 fun O hO ↦ ?_
      obtain ⟨_, ⟨A, rfl⟩, hA, hAO⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hO
      obtain ⟨n, hnA, hnR⟩ := 𝒲.nonempty_of_mem (inter_mem hA hR)
      exact ⟨pure n, hAO (Ultrafilter.mem_pure.2 hnA), mem_image_of_mem _ hnR⟩
    refine ⟨fun hS ↦ h1 S hS 0 fun n hn ↦ ?_, fun hS ↦ h1 Sᶜ
      (Ultrafilter.compl_mem_iff_notMem.2 hS) 1 fun n hn ↦ ?_⟩
    · rw [betaMap_pure, hFu, hf0 (mem_image_of_mem _ hn)]
      exact projIcc_left _
    · rw [betaMap_pure, hFu, hf1 (mem_image_of_mem _ hn)]
      exact projIcc_right _
  constructor <;> intro hS <;> by_contra hS'
  · have h1 := (key 𝒰).1 hS
    rw [h, (key 𝒱).2 hS'] at h1
    exact one_ne_zero h1
  · have h1 := (key 𝒱).1 hS
    rw [← h, (key 𝒰).2 hS'] at h1
    exact one_ne_zero h1

/-- The compactification has `2 ^ 𝔠` points. -/
theorem mk_beta : #BetaPunctured = 2 ^ 𝔠 :=
  (cardinalityAtMostTwoToContinuum_of_separable_t2 (X := BetaPunctured)).antisymm
    (UltrafilterCardinalities.stoneCech ▸ mk_le_of_injective injective_betaMap)

/-! ### Collected facts on the base spaces -/

/-- The connected subsets of the bucket-handle continuum are nowhere dense or dense, countable sets
do not separate it, and dense sequences escape from every countable set. -/
theorem connected_facts_space :
    (∀ A : Set Space, IsPreconnected A → IsNowhereDense A ∨ Dense A) ∧
      (∀ D : Set Space, D.Countable → IsPreconnected Dᶜ) ∧ HasEscapingDenseSequences Space :=
  ⟨ConnectedDichotomySpace.isNowhereDense_or_dense,
    fun _ ↦ indecomposable.isPreconnected_compl_countable, hasEscapingDenseSequences_space⟩

/-- The same facts for the punctured continuum, which is not pseudocompact. -/
theorem connected_facts_punctured :
    (∀ A : Set Punctured, IsPreconnected A → IsNowhereDense A ∨ Dense A) ∧
      (∀ D : Set Punctured, D.Countable → IsPreconnected Dᶜ) ∧
      HasEscapingDenseSequences Punctured ∧ ¬PseudocompactSpace Punctured :=
  ⟨ConnectedDichotomySpace.isNowhereDense_or_dense, fun _ ↦ isPreconnected_compl_punctured,
    hasEscapingDenseSequences_punctured, not_pseudocompactSpace_punctured⟩

/-- The compactification of the punctured continuum is connected, its connected subsets are nowhere
dense or dense, dense sequences escape from every countable set, and it has as many points as the
Stone–Čech compactification of the natural numbers. -/
theorem connected_facts_beta : PreconnectedSpace BetaPunctured ∧
    (∀ A : Set BetaPunctured, IsPreconnected A → IsNowhereDense A ∨ Dense A) ∧
      HasEscapingDenseSequences BetaPunctured ∧ #BetaPunctured = 2 ^ 𝔠 :=
  ⟨inferInstance, ConnectedDichotomySpace.isNowhereDense_or_dense, hasEscapingDenseSequences_beta,
    mk_beta⟩

/-- The copy of the compactification of the natural numbers. -/
noncomputable def betaCopy : Set BetaPunctured := range betaMap

/-- The copy is compact. -/
theorem isCompact_betaCopy : IsCompact betaCopy := isCompact_range continuous_betaMap

/-- The points of the copy are mapped to the terms of the sequence and to its limit. -/
theorem collapse_betaCopy {a : BetaPunctured} (h : a ∈ betaCopy) :
    collapse a ∈ insert origin (Subtype.val '' range approach) := by
  have hc : IsClosed (insert origin (Subtype.val '' range approach)) := by
    rw [← range_comp]
    exact tendsto_approach.isCompact_insert_range.isClosed
  obtain ⟨𝒰, rfl⟩ := h
  refine (hc.preimage (continuous_collapse.comp continuous_betaMap)).closure_subset_iff.2 ?_
    (denseRange_pure 𝒰)
  rintro _ ⟨n, rfl⟩
  exact .inr ⟨_, mem_range_self n, by simp⟩

/-- Only the terms of the sequence are points of the punctured continuum in the copy. -/
theorem mem_range_approach {x : Punctured} (h : stoneCechUnit x ∈ betaCopy) :
    x ∈ range approach := by
  rcases collapse_betaCopy h with h | ⟨y, hy, h⟩
  · exact absurd ((collapse_unit x).symm.trans h) x.property
  · rw [collapse_unit] at h
    exact Subtype.ext h ▸ hy

/-- The copy is nowhere dense. -/
theorem isNowhereDense_betaCopy : IsNowhereDense betaCopy := by
  rw [isCompact_betaCopy.isClosed.isNowhereDense_iff]
  refine not_nonempty_iff_eq_empty.1 fun hne ↦ ?_
  obtain ⟨x, hx⟩ := denseRange_stoneCechUnit.exists_mem_open isOpen_interior hne
  have h1 := continuum_le_mk_of_isOpen (isOpen_interior.preimage
    (continuous_stoneCechUnit (α := Punctured))) ⟨x, hx⟩
  refine absurd (h1.trans (le_aleph0_iff_set_countable.2 ((countable_range approach).mono ?_)))
    (not_le.2 aleph0_lt_continuum)
  exact fun y hy ↦ mem_range_approach (interior_subset (s := betaCopy) hy)

/-- The copy is totally disconnected. -/
theorem isTotallyDisconnected_betaCopy : IsTotallyDisconnected betaCopy := by
  have h : IsEmbedding betaMap :=
    (continuous_betaMap.isClosedEmbedding injective_betaMap).isEmbedding
  exact h.isTotallyDisconnected_range.2 inferInstance

/-! ### The refinement that keeps the topology of the copy -/

open Classical in
/-- At the points of the copy only the members of the ideal that miss the copy are used. -/
noncomputable def copyIdeal (x : BetaPunctured) : Order.Ideal (Set BetaPunctured) :=
  if x ∈ betaCopy then separableIdeal BetaPunctured ⊓ .principal betaCopyᶜ
  else separableIdeal BetaPunctured

/-- The compactification of the punctured continuum, refined by a maximal codense ideal in such a
way that the copy of the compactification of the natural numbers keeps its topology. -/
abbrev BetaCopyRefinement : Type := LocalRefinement copyIdeal

namespace BetaCopyRefinement

open LocalRefinement

/-- Members of the ideal that miss the copy are members of all the ideals. -/
theorem mem_copyIdeal {E : Set BetaPunctured} (hE : E ∈ separableIdeal BetaPunctured)
    (h : Disjoint E betaCopy) (x : BetaPunctured) : E ∈ copyIdeal x := by
  unfold copyIdeal
  split_ifs
  · exact ⟨hE, disjoint_left.1 h⟩
  · exact hE

/-- The standing assumptions hold with the copy as the exceptional set. -/
theorem isLocal : IsLocal copyIdeal (separableIdeal BetaPunctured) betaCopy where
  max := (separableIdeal_spec BetaPunctured).1
  le x := by
    unfold copyIdeal
    split_ifs
    · exact inf_le_left
    · exact le_rfl
  eq x hx := by rw [copyIdeal, ite_eq_right hx]
  isClosed := isCompact_betaCopy.isClosed
  mem := (separableIdeal_spec BetaPunctured).1.mem_of_isNowhereDense isNowhereDense_betaCopy

/-- The copy in the refinement. -/
noncomputable def copyMap (𝒰 : Ultrafilter ℕ) : BetaCopyRefinement := toBase.symm (betaMap 𝒰)

/-- The copy keeps its topology in the refinement. -/
theorem continuous_copyMap : Continuous copyMap := by
  refine ⟨fun W hW ↦ isOpen_iff_mem_nhds.2 fun 𝒰 h𝒰 ↦ ?_⟩
  obtain ⟨U, hU, hxU, E, hE, hUE⟩ := isOpen_iff.1 hW _ h𝒰
  have hE' : E ∈ separableIdeal BetaPunctured ⊓ .principal betaCopyᶜ := by
    change E ∈ copyIdeal (betaMap 𝒰) at hE
    rwa [copyIdeal, ite_eq_left (show betaMap 𝒰 ∈ betaCopy from mem_range_self 𝒰)] at hE
  filter_upwards [(hU.preimage continuous_betaMap).mem_nhds hxU] with 𝒱 h𝒱
  exact hUE ⟨h𝒱, fun h ↦ hE'.2 h (mem_range_self 𝒱)⟩

/-- The space is Hausdorff. -/
instance : T2Space BetaCopyRefinement :=
  .of_injective_continuous toBase.injective continuous_toBase

/-- The copy is embedded in the refinement as a closed set. -/
theorem isClosedEmbedding_copyMap : IsClosedEmbedding copyMap :=
  continuous_copyMap.isClosedEmbedding (toBase.symm.injective.comp injective_betaMap)

/-- The copy in the refinement consists of the points of the copy. -/
theorem range_copyMap : range copyMap = toBase ⁻¹' betaCopy := by
  ext x
  constructor
  · rintro ⟨𝒰, rfl⟩
    exact mem_range_self 𝒰
  · rintro ⟨𝒰, h⟩
    exact ⟨𝒰, toBase.injective h⟩

/-- The space is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace BetaCopyRefinement :=
  isLocal.biconnectedSpace ConnectedDichotomySpace.isNowhereDense_or_dense
    isTotallyDisconnected_betaCopy

/-- The space has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint BetaCopyRefinement :=
  isLocal.not_hasDispersionPoint ConnectedDichotomySpace.isNowhereDense_or_dense
    isTotallyDisconnected_betaCopy

/-- The space has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet BetaCopyRefinement := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec BetaPunctured).2
  exact isLocal.hasCountableDispersionSet ConnectedDichotomySpace.isNowhereDense_or_dense
    isTotallyDisconnected_betaCopy hD hDM

/-- The space is separable. -/
theorem separableSpace : SeparableSpace BetaCopyRefinement := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec BetaPunctured).2
  exact isLocal.separableSpace hD hDM

/-- The space is pseudocompact. -/
theorem pseudocompactSpace : PseudocompactSpace BetaCopyRefinement := isLocal.pseudocompactSpace

/-- The space is functionally Hausdorff. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace BetaCopyRefinement :=
  IsLocal.functionallyHausdorffSpace

/-- The space is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace BetaCopyRefinement :=
  IsLocal.not_stronglyConnectedSpace not_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-- The space is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace BetaCopyRefinement := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec BetaPunctured).2
  obtain ⟨E, hE, hm, hc⟩ := (separableIdeal_spec BetaPunctured).1.exists_cover _ hD hDM
  exact isLocal.countablyMetacompactSpace hE hm hc
    (range_copyMap ▸ isCompact_range continuous_copyMap)

/-- The space is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set BetaCopyRefinement) := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec BetaPunctured).2
  obtain ⟨E, hE, -, hc⟩ := (separableIdeal_spec BetaPunctured).1.exists_cover _ hD hDM
  exact isLocal.isMeagre_univ hE hc

/-- The copy is an infinite compact set. -/
theorem not_anticompactSpace : ¬AnticompactSpace BetaCopyRefinement := fun h ↦
  have : Infinite (Ultrafilter ℕ) := .of_injective pure Ultrafilter.pure_injective
  infinite_range_of_injective isClosedEmbedding_copyMap.injective
    (h.finite_of_isCompact _ (isCompact_range continuous_copyMap))

/-- The space is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace BetaCopyRefinement := fun h ↦ by
  refine CompactHausdorff.not_countablyTight_ultrafilter_nat ⟨fun A x hx ↦ ?_⟩
  obtain ⟨C, hCA, hC, hxC⟩ := h.out (copyMap '' A) (copyMap x)
    (image_closure_subset_closure_image continuous_copyMap (mem_image_of_mem _ hx))
  refine ⟨copyMap ⁻¹' C, fun y hy ↦ ?_, hC.preimage isClosedEmbedding_copyMap.injective, ?_⟩
  · obtain ⟨z, hz, h⟩ := hCA hy
    exact isClosedEmbedding_copyMap.injective h ▸ hz
  · rw [isClosedEmbedding_copyMap.isInducing.closure_eq_preimage_closure_image,
      image_preimage_eq_of_subset (hCA.trans (image_subset_range _ _))]
    exact hxC

/-- A dense sequence outside the copy whose range is a member of all the ideals. -/
theorem exists_seq_mem : ∃ q : ℕ → BetaPunctured, Function.Injective q ∧
    (∀ x, range q ∈ copyIdeal x) ∧ ∀ n, Dense (q '' Ici n) := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec BetaPunctured).2
  obtain ⟨q, hq, hqD, hqd⟩ := hasEscapingDenseSequences_punctured
    (stoneCechUnit ⁻¹' D ∪ range approach)
    ((hD.preimage injective_unit).union (countable_range _))
  refine ⟨fun n ↦ stoneCechUnit (q n), injective_unit.comp hq, mem_copyIdeal
    (mem_mono hDM (range_subset_iff.2 fun n h ↦ hqD n (.inl h))) (disjoint_left.2 ?_),
    fun n ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩ h
    exact hqD n (.inr (mem_range_approach h))
  · have := denseRange_stoneCechUnit.dense_image continuous_stoneCechUnit (hqd n)
    rwa [image_image] at this

/-- The space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace BetaCopyRefinement := by
  obtain ⟨q, hq, hqJ, hqd⟩ := exists_seq_mem
  exact isLocal.not_countablyParacompactSpace hq hqJ hqd

/-- The space is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace BetaCopyRefinement := by
  obtain ⟨q, hq, hqJ, hqd⟩ := exists_seq_mem
  exact isLocal.not_semiregularSpace (isLocal.le (stoneCechUnit (approach 0)) (hqJ _))
    ((hqd 0).mono (image_subset_range _ _))

/-- The space is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace BetaCopyRefinement := by
  obtain ⟨D, hD, hDM⟩ := (separableIdeal_spec BetaPunctured).2
  refine LocalRefinement.not_lindelofSpace (E := Dᶜ \ betaCopy)
    (mem_copyIdeal (mem_mono hDM sdiff_subset) disjoint_sdiff_left) fun hc ↦ ?_
  have h1 : (univ : Set Punctured).Countable := by
    refine (((hc.union hD).preimage injective_unit).union (countable_range approach)).mono
      fun x _ ↦ ?_
    by_cases hx : stoneCechUnit x ∈ betaCopy
    · exact .inr (mem_range_approach hx)
    · by_cases hxD : stoneCechUnit x ∈ D
      · exact .inl (.inr hxD)
      · exact .inl (.inl ⟨hxD, hx⟩)
  have := le_aleph0_iff_set_countable.2 h1
  rw [mk_univ, mk_punctured] at this
  exact absurd this (not_le.2 aleph0_lt_continuum)

/-- Convergent sequences are eventually constant. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace BetaCopyRefinement := by
  have := extremallyDisconnected_ultrafilter ℕ
  have hβ : SequentiallyDiscreteSpace (Ultrafilter ℕ) := .of_extremallyDisconnected
  refine ⟨fun u x hu ↦ ?_⟩
  by_contra hev
  -- a closed set that misses the limit contains only finitely many terms
  have hfin : ∀ C : Set BetaCopyRefinement, IsClosed C → x ∉ C → {n | u n ∈ C}.Finite :=
    fun C hC hx ↦ by
      have := hu (hC.isOpen_compl.mem_nhds hx)
      rw [mem_map, ← Nat.cofinite_eq_atTop, mem_cofinite] at this
      exact this.subset fun n hn h ↦ h hn
  have hne : {n | u n ≠ x}.Infinite := by
    rw [← Nat.frequently_atTop_iff_infinite]
    exact not_eventually.1 hev
  have hS : (toBase '' (u '' {n | u n ≠ x})).Infinite := by
    refine (Infinite.image toBase.injective.injOn) fun hf ↦ hne ?_
    refine (hfin _ hf.isClosed ?_).subset fun n hn ↦ mem_image_of_mem _ hn
    rintro ⟨n, hn, h⟩
    exact hn h
  obtain ⟨N, hNS, hN, hnd⟩ := exists_infinite_isNowhereDense hS
  have hNM := (separableIdeal_spec BetaPunctured).1.mem_of_isNowhereDense hnd
  have hxN : toBase x ∉ N := fun h ↦ by
    obtain ⟨_, ⟨n, hn, rfl⟩, h⟩ := hNS h
    exact hn (toBase.injective h)
  have hinf : ∀ N' ⊆ N, N'.Infinite → {n | toBase (u n) ∈ N'}.Infinite := fun N' h hi hf ↦ by
    refine hi ((hf.image fun n ↦ toBase (u n)).subset fun y hy ↦ ?_)
    obtain ⟨_, ⟨n, -, rfl⟩, rfl⟩ := hNS (h hy)
    exact ⟨n, hy, rfl⟩
  -- so the terms outside the copy are finitely many
  have h1 : (N \ betaCopy).Finite := by
    by_contra hi
    refine hinf _ sdiff_subset hi (hfin (toBase ⁻¹' (N \ betaCopy)) ?_ fun h ↦ hxN h.1)
    exact isClosed_of_mem fun y _ ↦ mem_copyIdeal (mem_mono hNM sdiff_subset) disjoint_sdiff_left y
  have h2 : (N ∩ betaCopy).Infinite := fun hf ↦
    hN ((hf.union h1).subset (inter_union_sdiff N betaCopy).ge)
  -- a subsequence in the copy
  have h3 := hinf _ inter_subset_left h2
  let φ := Nat.nth fun n ↦ toBase (u n) ∈ N ∩ betaCopy
  have hφ : StrictMono φ := Nat.nth_strictMono h3
  have hmem : ∀ k, toBase (u (φ k)) ∈ N ∩ betaCopy := Nat.nth_mem_of_infinite h3
  choose v hv using fun k ↦ (range_copyMap ▸ (hmem k).2 : u (φ k) ∈ range copyMap)
  obtain ⟨w, rfl⟩ : x ∈ range copyMap := isClosedEmbedding_copyMap.isClosed_range.mem_of_tendsto
    (hu.comp hφ.tendsto_atTop) (.of_forall fun k ↦ ⟨v k, hv k⟩)
  have h4 : Tendsto v atTop (𝓝 w) := by
    rw [isClosedEmbedding_copyMap.isInducing.tendsto_nhds_iff]
    exact (hu.comp hφ.tendsto_atTop).congr fun k ↦ (hv k).symm
  obtain ⟨k, hk⟩ := (hβ.eventually_eq_of_tendsto v w h4).exists
  exact hxN ((congrArg toBase (hv k ▸ congrArg copyMap hk : u (φ k) = copyMap w)) ▸ (hmem k).1)

/-- The space has `2 ^ 𝔠` points. -/
theorem mk_eq : #BetaCopyRefinement = 2 ^ 𝔠 := (mk_congr toBase).trans mk_beta

end BetaCopyRefinement

end BucketHandle

end TopologyByExample
