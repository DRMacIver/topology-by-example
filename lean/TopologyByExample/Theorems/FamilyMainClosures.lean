/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Data.Rat.Init
import Mathlib.Topology.Bases
import Mathlib.Topology.Connected.Basic
import Mathlib.Topology.Order.Real
import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.IncidenceExamples
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.ParticularPointTopologies
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Main-property closures for topological families

This file supplies the Lean proofs closing the remaining main-property cells across the
topological families `indiscrete-spaces`, `closed-ray-topologies`, `cocountable-topology`,
`cofinite-topology`, `fortissimo-spaces`, `particular-point-topologies`, `lines-with-origins`,
`right-order-topologies`, and `incidence-spaces`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FamilyMainClosures

/-! ### Helper lemmas -/

/-- An uncountable hereditarily connected space has no countable dispersion set: the complement of
any countable set is uncountable (hence has at least two points) and connected. -/
theorem not_hasCountableDispersionSet_of_hereditarilyConnectedSpace {X : Type*}
    [TopologicalSpace X] [HereditarilyConnectedSpace X] [Uncountable X] :
    ¬ HasCountableDispersionSet X := by
  rintro ⟨D, hD, hDc⟩
  have hUnc : ¬ Dᶜ.Countable := fun hDc' ↦
    not_countable (α := X) <| by
      rw [← countable_univ_iff, ← union_compl_self D]
      exact hD.union hDc'
  have hNontriv : Dᶜ.Nontrivial := by
    by_contra h
    rw [not_nontrivial_iff] at h
    exact hUnc h.countable
  exact hNontriv.not_subsingleton (hDc Dᶜ Subset.rfl (HereditarilyConnectedSpace.isPreconnected Dᶜ))

/-- A linear order with no greatest element in which every countable subset is bounded above is
uncountable. -/
private theorem uncountable_of_noMaxOrder_of_countable_bounded {X : Type*} [LinearOrder X]
    [NoMaxOrder X] (h : ∀ s : Set X, s.Countable → BddAbove s) : Uncountable X := by
  rw [← not_countable_iff]
  intro hC
  obtain ⟨b, hb⟩ := h univ (to_countable univ)
  obtain ⟨y, hy⟩ := exists_gt b
  exact not_lt_of_ge (hb (mem_univ y)) hy

/-! ### Indiscrete spaces -/

/-- The indiscrete real line has no countable dispersion set. -/
theorem indiscreteReals_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet (WithTopology ℝ ⊤) := by
  have hOpenUniv : ∀ U : Set (WithTopology ℝ ⊤), IsOpen U → U.Nonempty → U = univ := by
    intro U hU ⟨x, hx⟩
    have hTop : IsOpen[⊤] (WithTopology.toTopology ⊤ ⁻¹' U) :=
      (WithTopology.isOpen_iff (⊤ : TopologicalSpace ℝ)).1 hU
    rcases (TopologicalSpace.isOpen_top_iff _).1 hTop with hEmpty | hUniv
    · have : x.ofTopology ∈ (∅ : Set ℝ) := hEmpty ▸ hx
      exact this.elim
    · ext y
      have hy : y.ofTopology ∈ WithTopology.toTopology ⊤ ⁻¹' U := hUniv ▸ trivial
      simpa using hy
  have : HereditarilyConnectedSpace (WithTopology ℝ ⊤) :=
    ⟨fun s U V hU hV _ ⟨a, haS, haU⟩ ⟨b, _, hbV⟩ ↦
      ⟨a, haS, hOpenUniv U hU ⟨a, haU⟩ ▸ trivial, hOpenUniv V hV ⟨b, hbV⟩ ▸ trivial⟩⟩
  have : Uncountable (WithTopology ℝ ⊤) :=
    (WithTopology.equiv ℝ ⊤).uncountable_iff.2 inferInstance
  exact not_hasCountableDispersionSet_of_hereditarilyConnectedSpace

/-! ### Closed-ray topologies -/

/-- The closed-ray topology on a linear order with no greatest element in which every countable
subset is bounded above has no countable dispersion set. -/
theorem closedRay_not_hasCountableDispersionSet {X : Type*} [LinearOrder X] [NoMaxOrder X]
    (h : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬ HasCountableDispersionSet (Topology.WithUpperSet X) := by
  have : Uncountable X := uncountable_of_noMaxOrder_of_countable_bounded h
  have : Uncountable (Topology.WithUpperSet X) :=
    (Topology.WithUpperSet.ofUpperSet (α := X)).uncountable_iff.2 inferInstance
  have : HereditarilyConnectedSpace (Topology.WithUpperSet X) :=
    Topology.IsUpperSet.hereditarilyConnectedSpace
  exact not_hasCountableDispersionSet_of_hereditarilyConnectedSpace

/-! ### Cocountable topology -/

/-- The cocountable topology on an uncountable set does not have countable tightness. -/
theorem cocountable_not_countablyTightSpace {X : Type*} [Uncountable X] :
    ¬ CountablyTightSpace (CocountableTopology X) := by
  have : Uncountable (CocountableTopology X) :=
    CocountableTopology.of.uncountable_iff.1 inferInstance
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty (CocountableTopology X))
  have hA : ¬ ({x}ᶜ : Set (CocountableTopology X)).Countable := fun hc ↦
    not_countable (α := CocountableTopology X) <| by
      rw [← countable_univ_iff, ← union_compl_self ({x} : Set _)]
      exact (countable_singleton x).union hc
  have hcl : x ∈ closure ({x}ᶜ : Set (CocountableTopology X)) := by
    have hcl_univ : closure ({x}ᶜ : Set (CocountableTopology X)) = univ := by
      rcases CocountableTopology.isClosed_iff.1 isClosed_closure with h1 | h2
      · exact h1
      · exact (hA (h2.mono subset_closure)).elim
    rw [hcl_univ]
    trivial
  obtain ⟨C, hCA, hCc, hxC⟩ := h.out {x}ᶜ x hcl
  rw [hCc.isClosed_cocountableTopology.closure_eq] at hxC
  exact hCA hxC rfl

/-- The cocountable topology on an uncountable set has no countable dispersion set. -/
theorem cocountable_not_hasCountableDispersionSet {X : Type*} [Uncountable X] :
    ¬ HasCountableDispersionSet (CocountableTopology X) := by
  have : Uncountable (CocountableTopology X) :=
    CocountableTopology.of.uncountable_iff.1 inferInstance
  rintro ⟨D, hD, hDc⟩
  have hUnc : ¬ Dᶜ.Countable := fun hDc' ↦
    not_countable (α := CocountableTopology X) <| by
      rw [← countable_univ_iff, ← union_compl_self D]
      exact hD.union hDc'
  have hNontriv : Dᶜ.Nontrivial := by
    by_contra h
    rw [not_nontrivial_iff] at h
    exact hUnc h.countable
  have hPre : IsPreconnected Dᶜ := by
    intro U V hU hV _ ⟨a, _, haU⟩ ⟨b, _, hbV⟩
    have hUc : Uᶜ.Countable := (CocountableTopology.isOpen_iff.1 hU) ⟨a, haU⟩
    have hVc : Vᶜ.Countable := (CocountableTopology.isOpen_iff.1 hV) ⟨b, hbV⟩
    by_contra hEmpty
    rw [not_nonempty_iff_eq_empty] at hEmpty
    have hSub : Dᶜ ⊆ Uᶜ ∪ Vᶜ := by
      intro z hz
      by_contra hUV
      rw [mem_union, not_or, mem_compl_iff, not_not, mem_compl_iff, not_not] at hUV
      have : z ∈ Dᶜ ∩ (U ∩ V) := ⟨hz, hUV.1, hUV.2⟩
      rw [hEmpty] at this
      exact this
    exact hUnc ((hUc.union hVc).mono hSub)
  exact hNontriv.not_subsingleton (hDc Dᶜ Subset.rfl hPre)

/-! ### Cofinite topology -/

/-- Every cofinite topology is Fréchet-Urysohn. -/
theorem cofinite_frechetUrysohnSpace {X : Type*} :
    FrechetUrysohnSpace (_root_.CofiniteTopology X) := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ hxA, tendsto_const_nhds⟩
  · have hInf : A.Infinite := by
      intro hFin
      have hCl : IsClosed A := _root_.CofiniteTopology.isClosed_iff.2 (Or.inr hFin)
      rw [hCl.closure_eq] at hx
      exact hxA hx
    have : Infinite A := hInf.to_subtype
    let u : ℕ → _root_.CofiniteTopology X := fun n ↦ (Infinite.natEmbedding A n).val
    refine ⟨u, fun n ↦ (Infinite.natEmbedding A n).property, ?_⟩
    exact TopologyByExample.CofiniteTopology.tendsto_of_injective
      (Subtype.val_injective.comp (Infinite.natEmbedding A).injective) x

/-- The cofinite topology on an infinite set does not have unique sequential limits. -/
theorem cofinite_not_uniqueSequentialLimitsSpace {X : Type*} [Infinite X] :
    ¬ UniqueSequentialLimitsSpace (_root_.CofiniteTopology X) := by
  have : Infinite (_root_.CofiniteTopology X) :=
    (_root_.CofiniteTopology.of (X := X)).infinite_iff.1 inferInstance
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne (_root_.CofiniteTopology X)
  let u : ℕ → _root_.CofiniteTopology X := Infinite.natEmbedding _
  have hu : Function.Injective u := (Infinite.natEmbedding _).injective
  exact hab (h.eq_of_tendsto
    (TopologyByExample.CofiniteTopology.tendsto_of_injective hu a)
    (TopologyByExample.CofiniteTopology.tendsto_of_injective hu b))

/-- The cofinite topology on an uncountable set has no countable dispersion set. -/
theorem cofinite_not_hasCountableDispersionSet {X : Type*} [Uncountable X] :
    ¬ HasCountableDispersionSet (_root_.CofiniteTopology X) := by
  have : Uncountable (_root_.CofiniteTopology X) :=
    (_root_.CofiniteTopology.of (X := X)).uncountable_iff.1 inferInstance
  rintro ⟨D, hD, hDc⟩
  have hUnc : ¬ Dᶜ.Countable := fun hDc' ↦
    not_countable (α := _root_.CofiniteTopology X) <| by
      rw [← countable_univ_iff, ← union_compl_self D]
      exact hD.union hDc'
  have hNontriv : Dᶜ.Nontrivial := by
    by_contra h
    rw [not_nontrivial_iff] at h
    exact hUnc h.countable
  have hPre : IsPreconnected Dᶜ := by
    intro U V hU hV _ ⟨a, _, haU⟩ ⟨b, _, hbV⟩
    have hUc : Uᶜ.Countable := (_root_.CofiniteTopology.isOpen_iff.1 hU ⟨a, haU⟩).countable
    have hVc : Vᶜ.Countable := (_root_.CofiniteTopology.isOpen_iff.1 hV ⟨b, hbV⟩).countable
    by_contra hEmpty
    rw [not_nonempty_iff_eq_empty] at hEmpty
    have hSub : Dᶜ ⊆ Uᶜ ∪ Vᶜ := by
      intro z hz
      by_contra hUV
      rw [mem_union, not_or, mem_compl_iff, not_not, mem_compl_iff, not_not] at hUV
      have : z ∈ Dᶜ ∩ (U ∩ V) := ⟨hz, hUV.1, hUV.2⟩
      rw [hEmpty] at this
      exact this
    exact hUnc ((hUc.union hVc).mono hSub)
  exact hNontriv.not_subsingleton (hDc Dᶜ Subset.rfl hPre)

/-! ### Fortissimo spaces -/

/-- The fortissimo space on an uncountable set does not have countable tightness. -/
theorem fortissimo_not_countablyTightSpace {X : Type*} [Uncountable X] :
    ¬ CountablyTightSpace (Fortissimo X) := by
  intro h
  let A : Set (Fortissimo X) := range (Fortissimo.some : X → Fortissimo X)
  have hcl : (Fortissimo.point : Fortissimo X) ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro U hU
    have hUc : (Fortissimo.some ⁻¹' U)ᶜ.Countable := (Fortissimo.mem_nhds_point_iff.1 hU).2
    by_contra hDisj
    rw [not_nonempty_iff_eq_empty] at hDisj
    have hEmpty : Fortissimo.some ⁻¹' U = ∅ := by
      ext x
      simp only [mem_preimage, mem_empty_iff_false, iff_false]
      intro hxu
      have : (Fortissimo.some x) ∈ U ∩ A := ⟨hxu, ⟨x, rfl⟩⟩
      rw [hDisj] at this
      exact this
    rw [hEmpty, compl_empty, countable_univ_iff] at hUc
    exact not_countable (α := X) hUc
  obtain ⟨C, hCA, hCc, hpC⟩ := h.out A Fortissimo.point hcl
  have hpNotMem : Fortissimo.point ∉ C := fun hp ↦ by
    obtain ⟨x, hx⟩ := hCA hp
    exact Fortissimo.some_ne_point x hx
  have hCcl : IsClosed C := Fortissimo.isClosed_iff.2 fun _ ↦ hCc.preimage Fortissimo.some_injective
  rw [hCcl.closure_eq] at hpC
  exact hpNotMem hpC

/-! ### Particular point topologies -/

/-- Every particular point topology is anticompact. -/
theorem particularPoint_anticompactSpace {X : Type*} [TopologicalSpace X] [DiscreteTopology X] :
    AnticompactSpace (ClosedExtension X) := by
  refine ⟨fun K hK ↦ ?_⟩
  let U : Option X → Set (ClosedExtension X) := fun i ↦
    match i with
    | none => {ClosedExtension.point}
    | some x => insert ClosedExtension.point (ClosedExtension.some '' {x})
  have hUopen : ∀ i, IsOpen (U i) := by
    intro i
    cases i with
    | none => exact ClosedExtension.isOpen_singleton_point
    | some x => exact ClosedExtension.isOpen_insert_point_image (isOpen_discrete _)
  have hCov : K ⊆ ⋃ i, U i := by
    intro z _
    cases z with
    | point => exact mem_iUnion.2 ⟨none, rfl⟩
    | coe x => exact mem_iUnion.2 ⟨some x, Or.inr ⟨x, rfl, rfl⟩⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U hUopen hCov
  refine (s.finite_toSet.biUnion fun i _ ↦ ?_).subset hs
  cases i with
  | none => exact finite_singleton _
  | some x => exact ((finite_singleton x).image _).insert _

/-! ### Lines with origins -/

/-- Every line with origins has a countable dispersion set, namely the nonzero rationals. -/
theorem lineWithOrigins_hasCountableDispersionSet {I : Type*} :
    HasCountableDispersionSet (LineWithOrigins I) := by
  have hEqOfProj : ∀ {z₁ z₂ : LineWithOrigins I},
      WithOrigins.proj z₁ = WithOrigins.proj z₂ → WithOrigins.proj z₁ ≠ 0 → z₁ = z₂ := by
    intro z₁ z₂ hEq hne
    obtain ⟨x₁, i₁, rfl⟩ := WithOrigins.exists_mk z₁
    obtain ⟨x₂, i₂, rfl⟩ := WithOrigins.exists_mk z₂
    simp only [WithOrigins.proj_mk] at hEq hne
    subst hEq
    exact WithOrigins.mk_eq_mk_of_ne hne i₁ i₂
  have hOrigOfProj : ∀ {z : LineWithOrigins I},
      WithOrigins.proj z = 0 → ∃ i : I, z = WithOrigins.origin i := by
    intro z hz
    obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
    simp only [WithOrigins.proj_mk] at hz
    subst hz
    exact ⟨i, rfl⟩
  let D : Set (LineWithOrigins I) :=
    {z | ∃ q : ℚ, q ≠ 0 ∧ WithOrigins.proj z = (q : ℝ)}
  refine ⟨D, ?_, ?_⟩
  · rw [← countable_coe_iff]
    let g : D → ℚ := fun z ↦ z.property.choose
    have hg : Function.Injective g := by
      intro z₁ z₂ hEq
      apply Subtype.ext
      have h1 := z₁.property.choose_spec
      have h2 := z₂.property.choose_spec
      have hProj : WithOrigins.proj z₁.val = WithOrigins.proj z₂.val := by
        rw [h1.2, h2.2]
        exact congrArg ((↑) : ℚ → ℝ) hEq
      have hne : WithOrigins.proj z₁.val ≠ 0 := by
        rw [h1.2]
        exact Rat.cast_ne_zero.2 h1.1
      exact hEqOfProj hProj hne
    exact hg.countable
  · intro S hSD hS u hu v hv
    have hProjEq : ∀ a ∈ S, ∀ b ∈ S, WithOrigins.proj a = WithOrigins.proj b := by
      intro a ha b hb
      by_contra hne
      have hConn : IsPreconnected (WithOrigins.proj '' S) :=
        hS.image WithOrigins.proj WithOrigins.continuous_proj.continuousOn
      have hRat : ∀ x y : ℝ, x < y → ∃ q : ℚ, q ≠ 0 ∧ x < (q : ℝ) ∧ (q : ℝ) < y := by
        intro x y hxy
        by_cases hy : 0 < y
        · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (max_lt hxy hy)
          refine ⟨q, ?_, (le_max_left x 0).trans_lt hq1, hq2⟩
          intro hq0
          have : (0 : ℝ) < (q : ℝ) := (le_max_right x 0).trans_lt hq1
          rw [hq0, Rat.cast_zero] at this
          exact lt_irrefl 0 this
        · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hxy
          refine ⟨q, ?_, hq1, hq2⟩
          intro hq0
          rw [hq0, Rat.cast_zero] at hq2
          exact hy hq2
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · obtain ⟨q, hq0, hq1, hq2⟩ := hRat _ _ hlt
        have hmem : (q : ℝ) ∈ WithOrigins.proj '' S :=
          hConn.ordConnected.out (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
            ⟨hq1.le, hq2.le⟩
        obtain ⟨w, hwS, hwq⟩ := hmem
        exact hSD hwS ⟨q, hq0, hwq⟩
      · obtain ⟨q, hq0, hq1, hq2⟩ := hRat _ _ hgt
        have hmem : (q : ℝ) ∈ WithOrigins.proj '' S :=
          hConn.ordConnected.out (mem_image_of_mem _ hb) (mem_image_of_mem _ ha)
            ⟨hq1.le, hq2.le⟩
        obtain ⟨w, hwS, hwq⟩ := hmem
        exact hSD hwS ⟨q, hq0, hwq⟩
    have huv := hProjEq u hu v hv
    by_cases hu0 : WithOrigins.proj u = 0
    · have hv0 : WithOrigins.proj v = 0 := huv.symm.trans hu0
      obtain ⟨i, rfl⟩ := hOrigOfProj hu0
      obtain ⟨j, rfl⟩ := hOrigOfProj hv0
      by_contra hij
      have hij' : i ≠ j := fun h ↦ hij (congrArg WithOrigins.origin h)
      let U : Set (LineWithOrigins I) := range (WithOrigins.chart i)
      let V : Set (LineWithOrigins I) := ⋃ k ∈ ({i}ᶜ : Set I), range (WithOrigins.chart k)
      have hUopen : IsOpen U := (WithOrigins.isOpenEmbedding_chart i).isOpen_range
      have hVopen : IsOpen V := isOpen_biUnion fun k _ ↦
        (WithOrigins.isOpenEmbedding_chart k).isOpen_range
      have hCov : S ⊆ U ∪ V := by
        intro w hw
        have hw0 : WithOrigins.proj w = 0 := (hProjEq w hw _ hu).trans hu0
        obtain ⟨k, rfl⟩ := hOrigOfProj hw0
        by_cases hk : k = i
        · exact Or.inl ⟨0, hk ▸ rfl⟩
        · exact Or.inr (mem_biUnion hk ⟨0, rfl⟩)
      have hSu : (S ∩ U).Nonempty := ⟨WithOrigins.origin i, hu, ⟨0, rfl⟩⟩
      have hSv : (S ∩ V).Nonempty := ⟨WithOrigins.origin j, hv, mem_biUnion hij'.symm ⟨0, rfl⟩⟩
      obtain ⟨w, hwS, ⟨x, hxw⟩, hwV⟩ := hS U V hUopen hVopen hCov hSu hSv
      obtain ⟨k, hki, y, hyw⟩ := mem_iUnion₂.1 hwV
      have hw0 : WithOrigins.proj w = 0 := (hProjEq w hwS _ hu).trans hu0
      have hx0 : x = 0 := by
        have := congrArg WithOrigins.proj hxw
        simpa [WithOrigins.chart_apply, WithOrigins.proj_mk, hw0] using this
      have hy0 : y = 0 := by
        have := congrArg WithOrigins.proj hyw
        simpa [WithOrigins.chart_apply, WithOrigins.proj_mk, hw0] using this
      subst hx0; subst hy0
      exact hki (WithOrigins.origin_injective (hyw.trans hxw.symm))
    · exact hEqOfProj huv hu0

/-! ### Right order topologies -/

/-- Every right order topology on a linear order is coherent: saturated sets are upper sets, which
form a chain under inclusion, so the intersection of two compact saturated sets is one of them. -/
theorem rightOrder_coherentSpace {X : Type*} [LinearOrder X] :
    CoherentSpace (Topology.WithUpper X) := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
  have hUpper : ∀ K : Set (Topology.WithUpper X), IsSaturated K → IsUpperSet K := by
    intro K hSK a b hab ha
    rw [← hSK]
    exact mem_saturation_iff.2 ⟨a, ha,
      specLE_iff_specializes.2 (Topology.IsUpper.specializes_iff.2 hab)⟩
  have hU₁ : IsUpperSet K₁ := hUpper K₁ hS₁
  have hU₂ : IsUpperSet K₂ := hUpper K₂ hS₂
  by_cases hSub : K₁ ⊆ K₂
  · rwa [inter_eq_left.2 hSub]
  · obtain ⟨a, ha₁, ha₂⟩ := not_subset.1 hSub
    have hSub₂ : K₂ ⊆ K₁ := fun b hb₂ ↦ by
      rcases le_total a b with hab | hba
      · exact hU₁ hab ha₁
      · exact (ha₂ (hU₂ hba hb₂)).elim
    rwa [inter_eq_right.2 hSub₂]

/-- Every right order topology on a linear order is locally compact. -/
theorem rightOrder_locallyCompactSpace {X : Type*} [LinearOrder X] :
    LocallyCompactSpace (Topology.WithUpper X) := by
  refine ⟨fun x s hs ↦ ?_⟩
  rcases Topology.IsUpper.exists_Ioi_subset_of_mem_nhds hs with ⟨a, hax, haU⟩ | rfl
  · by_cases hMid : ∃ b : Topology.WithUpper X, a < b ∧ b < x
    · obtain ⟨b, hab, hbx⟩ := hMid
      refine ⟨Ici b, Filter.mem_of_superset (isOpen_Ioi.mem_nhds hbx) Ioi_subset_Ici_self,
        (Ici_subset_Ioi.2 hab).trans haU, Topology.IsUpper.isCompact_Ici b⟩
    · push Not at hMid
      have hEq : Ioi a = Ici x := by
        ext y
        simp only [mem_Ioi, mem_Ici]
        constructor
        · intro hay
          by_contra hyx
          exact not_lt_of_ge (hMid y hay) (not_le.1 hyx)
        · exact lt_of_lt_of_le hax
      refine ⟨Ici x, hEq ▸ isOpen_Ioi.mem_nhds hax, hEq ▸ haU, Topology.IsUpper.isCompact_Ici x⟩
  · by_cases hBot : IsBot x
    · have hEq : Ici x = univ := eq_univ_of_forall fun y ↦ hBot y
      exact ⟨Ici x, hEq ▸ Filter.univ_mem, subset_univ _, Topology.IsUpper.isCompact_Ici x⟩
    · rw [IsBot] at hBot
      push Not at hBot
      obtain ⟨a, hax⟩ := hBot
      exact ⟨Ici a, Filter.mem_of_superset (isOpen_Ioi.mem_nhds hax) Ioi_subset_Ici_self,
        subset_univ _, Topology.IsUpper.isCompact_Ici a⟩

/-- The right order topology on a linear order with no greatest element in which every countable
subset is bounded above has no countable dispersion set. -/
theorem rightOrder_not_hasCountableDispersionSet {X : Type*} [LinearOrder X] [NoMaxOrder X]
    (h : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬ HasCountableDispersionSet (Topology.WithUpper X) := by
  have : Uncountable X := uncountable_of_noMaxOrder_of_countable_bounded h
  have : Uncountable (Topology.WithUpper X) :=
    (Topology.WithUpper.ofUpper (α := X)).uncountable_iff.2 inferInstance
  have : HereditarilyConnectedSpace (Topology.WithUpper X) :=
    Topology.IsUpper.hereditarilyConnectedSpace
  exact not_hasCountableDispersionSet_of_hereditarilyConnectedSpace

/-- The right order topology on `ℝ` has no countable dispersion set. -/
theorem rightOrderReals_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet (Topology.WithUpper ℝ) := by
  have : Uncountable (Topology.WithUpper ℝ) :=
    (Topology.WithUpper.ofUpper (α := ℝ)).uncountable_iff.2 inferInstance
  have : HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
    Topology.IsUpper.hereditarilyConnectedSpace
  exact not_hasCountableDispersionSet_of_hereditarilyConnectedSpace

/-- The right order topology on `[0, 1]` has no countable dispersion set. -/
theorem rightOrderUnitInterval_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have : Uncountable (Icc (0 : ℝ) 1) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
    exact Cardinal.aleph0_lt_continuum
  have : Uncountable (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
    (Topology.WithUpper.ofUpper (α := Icc (0 : ℝ) 1)).uncountable_iff.2 inferInstance
  have : HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
    Topology.IsUpper.hereditarilyConnectedSpace
  exact not_hasCountableDispersionSet_of_hereditarilyConnectedSpace

/-- The right order topology on `ℕᵒᵈ` is anticompact: every nonempty compact subset has a least
element `m`, so lies inside the finite closed ray `[m, →)`. -/
theorem rightOrderReverseNaturals_anticompactSpace :
    AnticompactSpace (Topology.WithUpper ℕᵒᵈ) := by
  refine ⟨fun K hK ↦ ?_⟩
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact finite_empty
  · have hMin : ∃ m ∈ K, ∀ x ∈ K, m ≤ x := by
      by_contra hNoMin
      push Not at hNoMin
      have hCov : K ⊆ ⋃ a : K, Ioi (a : Topology.WithUpper ℕᵒᵈ) := by
        intro x hx
        obtain ⟨a, haK, hax⟩ := hNoMin x hx
        exact mem_iUnion.2 ⟨⟨a, haK⟩, hax⟩
      obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun a : K ↦ Ioi (a : Topology.WithUpper ℕᵒᵈ))
        (fun _ ↦ isOpen_Ioi) hCov
      rcases s.eq_empty_or_nonempty with rfl | hsne
      · obtain ⟨x, hx⟩ := hne
        have := hs hx
        simp at this
      · obtain ⟨m, hm, hmin⟩ := s.exists_min_image (fun a : K ↦ (a : Topology.WithUpper ℕᵒᵈ)) hsne
        obtain ⟨a, ha, hma⟩ := mem_iUnion₂.1 (hs m.property)
        exact not_lt_of_ge (hmin a ha) hma
    obtain ⟨m, _, hm⟩ := hMin
    have hSub : K ⊆ Ici m := fun x hx ↦ hm x hx
    have hFin : (Ici m : Set (Topology.WithUpper ℕᵒᵈ)).Finite := by
      let n : ℕ := OrderDual.ofDual (Topology.WithUpper.ofUpper m)
      have hImg : (Ici m : Set (Topology.WithUpper ℕᵒᵈ)) ⊆
          (fun k : ℕ ↦ Topology.WithUpper.toUpper (OrderDual.toDual k)) '' Iic n := by
        intro x hx
        refine ⟨OrderDual.ofDual (Topology.WithUpper.ofUpper x), ?_, by simp⟩
        exact hx
      exact (finite_Iic n).image _ |>.subset hImg
    exact hFin.subset hSub

/-! ### Incidence spaces -/

private theorem incidence_block_inf {G : Type*} [Group G] {S : Set G}
    (h : Spaces.Incidence.Labels S) (i : G) : (Spaces.Incidence.block S i).Infinite := by
  intro hf
  apply h.infinite
  exact (hf.image (fun x ↦ i⁻¹ * x.val)).subset fun x hx ↦
    ⟨⟨i * x⟩, by simpa [Spaces.Incidence.block] using hx, by simp⟩

private theorem incidence_block_inter {G : Type*} [Group G] {S : Set G}
    (h : Spaces.Incidence.Labels S) (hc : Spaces.Incidence.FC G) {i j : G} (hne : i ≠ j) :
    (Spaces.Incidence.block S i ∩ Spaces.Incidence.block S j).Finite := by
  let d := j⁻¹ * i
  have hd : d ≠ 1 := by simp [d, inv_mul_eq_one, Ne.symm hne]
  have hf : (⋃ e ∈ range (fun x : G ↦ x⁻¹ * d * x), Spaces.Incidence.pairs S e).Finite := by
    apply (hc d).biUnion
    rintro _ ⟨x, rfl⟩
    apply h.finite
    intro he
    apply hd
    have := congrArg (fun t ↦ x * t * x⁻¹) he
    simpa [mul_assoc] using this
  apply (hf.image (fun x ↦ (⟨i * x⟩ : Spaces.Incidence.Point S))).subset
  rintro x ⟨hi, hj⟩
  let u := i⁻¹ * x.val
  refine ⟨u, mem_iUnion₂.mpr ⟨u⁻¹ * d * u, mem_range_self u, hi, ?_⟩, ?_⟩
  · change j⁻¹ * x.val ∈ S at hj
    rw [← mul_assoc, mul_inv_cancel_left]
    simpa [u, d, mul_assoc] using hj
  · simp [u]

/-- Every incidence space in the family is second countable: every nonempty open set is the
complement of finitely many blocks together with finitely many points, and the group is countable,
so the topology itself is countable. -/
theorem incidence_secondCountableTopology {M : Spaces.Incidence.Model} :
    SecondCountableTopology M.X := by
  classical
  let f : Finset M.G × Finset M.X → Set M.X := fun p ↦
    ((⋃ i ∈ p.1, Spaces.Incidence.block M.S i) ∪ (p.2 : Set M.X))ᶜ
  have hSub : {U : Set M.X | IsOpen U} ⊆ insert ∅ (range f) := by
    intro U hU
    rcases U.eq_empty_or_nonempty with rfl | hne
    · exact mem_insert _ _
    · right
      obtain ⟨hSmall, hBlock⟩ := Spaces.Incidence.isOpen_iff.1 hU
      obtain ⟨I, hIfin, hFfin⟩ := hSmall hne
      let I₀ : Set M.G := {i ∈ I | Disjoint (Spaces.Incidence.block M.S i) U}
      let I₁ : Set M.G := {i ∈ I | (Spaces.Incidence.block M.S i ∩ U).Nonempty}
      have hI₀fin : I₀.Finite := hIfin.subset fun _ h ↦ h.1
      have hI₁fin : I₁.Finite := hIfin.subset fun _ h ↦ h.1
      let F' : Set M.X :=
        (Uᶜ \ ⋃ i ∈ I, Spaces.Incidence.block M.S i) ∪
          ⋃ i ∈ I₁, (Spaces.Incidence.block M.S i \ U)
      have hF'fin : F'.Finite := by
        refine hFfin.union (hI₁fin.biUnion fun i hi ↦ ?_)
        obtain ⟨x, hxB, hxU⟩ := hi.2
        exact hBlock i x hxU hxB
      refine ⟨(hI₀fin.toFinset, hF'fin.toFinset), ?_⟩
      change ((⋃ i ∈ hI₀fin.toFinset, Spaces.Incidence.block M.S i) ∪
        (hF'fin.toFinset : Set M.X))ᶜ = U
      rw [← compl_compl U]
      congr 1
      ext z
      simp only [Finset.mem_coe, Finite.mem_toFinset, mem_union, mem_iUnion, mem_compl_iff]
      constructor
      · rintro (⟨i, hi₀, hzB⟩ | hzF')
        · exact disjoint_left.1 hi₀.2 hzB
        · rcases hzF' with ⟨hzU, _⟩ | hzB'
          · exact hzU
          · obtain ⟨i, _, _, hzU⟩ := mem_iUnion₂.1 hzB'
            exact hzU
      · intro hzU
        by_cases hMem : z ∈ ⋃ i ∈ I, Spaces.Incidence.block M.S i
        · obtain ⟨i, hiI, hzB⟩ := mem_iUnion₂.1 hMem
          by_cases hDisj : Disjoint (Spaces.Incidence.block M.S i) U
          · exact Or.inl ⟨i, ⟨hiI, hDisj⟩, hzB⟩
          · rw [Set.not_disjoint_iff_nonempty_inter] at hDisj
            exact Or.inr (Or.inr (mem_iUnion₂.2 ⟨i, ⟨hiI, hDisj⟩, hzB, hzU⟩))
        · exact Or.inr (Or.inl ⟨hzU, hMem⟩)
  have hCount : ({U : Set M.X | IsOpen U}).Countable :=
    ((countable_range f).insert ∅).mono hSub
  exact isTopologicalBasis_opens.secondCountableTopology hCount

/-- No incidence space in the family is biconnected: it can be partitioned into two disjoint
non-small subsets, both of which are infinite and connected. -/
theorem incidence_not_biconnectedSpace {M : Spaces.Incidence.Model} :
    ¬ BiconnectedSpace M.X := by
  classical
  intro hB
  let : Encodable M.G := Encodable.ofCountable M.G
  let e : ℕ ≃ M.G := (Denumerable.ofEncodableOfInfinite M.G).eqv.symm
  have hStep : ∀ n : ℕ,
      ∃ p : M.X × M.X, p.1 ≠ p.2 ∧
        p.1 ∈ Spaces.Incidence.block M.S (e n) \
          ⋃ k < n, Spaces.Incidence.block M.S (e k) ∧
        p.2 ∈ Spaces.Incidence.block M.S (e n) \
          ⋃ k < n, Spaces.Incidence.block M.S (e k) := by
    intro n
    have hFin : (Spaces.Incidence.block M.S (e n) ∩
        ⋃ k < n, Spaces.Incidence.block M.S (e k)).Finite := by
      rw [inter_iUnion₂]
      exact (finite_lt_nat n).biUnion fun k hk ↦
        incidence_block_inter M.labels M.fc (e.injective.ne (ne_of_gt hk))
    have hInf : (Spaces.Incidence.block M.S (e n) \
        ⋃ k < n, Spaces.Incidence.block M.S (e k)).Infinite := by
      have hEq : Spaces.Incidence.block M.S (e n) \
          ⋃ k < n, Spaces.Incidence.block M.S (e k) =
          Spaces.Incidence.block M.S (e n) \
          (Spaces.Incidence.block M.S (e n) ∩ ⋃ k < n, Spaces.Incidence.block M.S (e k)) := by
        ext x; simp
      rw [hEq]
      exact (incidence_block_inf M.labels (e n)).sdiff hFin
    obtain ⟨x, hx⟩ := hInf.nonempty
    obtain ⟨y, hy, hyx⟩ := (hInf.sdiff (finite_singleton x)).nonempty
    exact ⟨(x, y), Ne.symm hyx, hx, hy⟩
  choose p hpNe hp1 hp2 using hStep
  let a : ℕ → M.X := fun n ↦ (p n).1
  let b : ℕ → M.X := fun n ↦ (p n).2
  have haInj : Function.Injective a := by
    intro m n hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hm : a n ∈ Spaces.Incidence.block M.S (e m) := hmn ▸ (hp1 m).1
      exact (hp1 n).2 (mem_iUnion₂.2 ⟨m, hlt, hm⟩)
    · have hn : a m ∈ Spaces.Incidence.block M.S (e n) := hmn.symm ▸ (hp1 n).1
      exact (hp1 m).2 (mem_iUnion₂.2 ⟨n, hgt, hn⟩)
  have hbInj : Function.Injective b := by
    intro m n hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hm : b n ∈ Spaces.Incidence.block M.S (e m) := hmn ▸ (hp2 m).1
      exact (hp2 n).2 (mem_iUnion₂.2 ⟨m, hlt, hm⟩)
    · have hn : b m ∈ Spaces.Incidence.block M.S (e n) := hmn.symm ▸ (hp2 n).1
      exact (hp2 m).2 (mem_iUnion₂.2 ⟨n, hgt, hn⟩)
  have hDisj : Disjoint (range a) (range b) := by
    rw [disjoint_left]
    rintro _ ⟨m, rfl⟩ ⟨n, hmn⟩
    rcases lt_trichotomy m n with hlt | rfl | hgt
    · have hm : b n ∈ Spaces.Incidence.block M.S (e m) := hmn.symm ▸ (hp1 m).1
      exact (hp2 n).2 (mem_iUnion₂.2 ⟨m, hlt, hm⟩)
    · exact hpNe m hmn.symm
    · have hn : a m ∈ Spaces.Incidence.block M.S (e n) := hmn ▸ (hp2 n).1
      exact (hp1 m).2 (mem_iUnion₂.2 ⟨n, hgt, hn⟩)
  let s : Set M.X := range a
  let t : Set M.X := sᶜ
  have hNotSmall : ∀ (f : ℕ → M.X), Function.Injective f →
      (∀ n, f n ∉ ⋃ k < n, Spaces.Incidence.block M.S (e k)) →
      ∀ A : Set M.X, range f ⊆ A → ¬ Spaces.Incidence.Small A := by
    rintro f hfInj hfOut A hSub ⟨I, hIfin, hFfin⟩
    let J : Finset ℕ := hIfin.toFinset.image e.symm
    let N : ℕ := J.sup id + 1
    have hTail : (fun n : ℕ ↦ f (n + N)) '' univ ⊆
        A \ ⋃ i ∈ I, Spaces.Incidence.block M.S i := by
      rintro _ ⟨n, -, rfl⟩
      refine ⟨hSub ⟨n + N, rfl⟩, ?_⟩
      intro hMem
      obtain ⟨i, hiI, hiB⟩ := mem_iUnion₂.1 hMem
      have hkMem : e.symm i ∈ J :=
        Finset.mem_image.2 ⟨i, hIfin.mem_toFinset.2 hiI, rfl⟩
      have hkLt : e.symm i < n + N := by
        have hle : e.symm i ≤ J.sup id := Finset.le_sup (f := id) hkMem
        omega
      exact hfOut (n + N) (mem_iUnion₂.2 ⟨e.symm i, hkLt, by simpa using hiB⟩)
    have hInfTail : ((fun n : ℕ ↦ f (n + N)) '' univ).Infinite :=
      infinite_univ.image
        (hfInj.comp (add_left_injective N)).injOn
    exact hInfTail (hFfin.subset hTail)
  have hsNotSmall : ¬ Spaces.Incidence.Small s :=
    hNotSmall a haInj (fun n ↦ (hp1 n).2) s Subset.rfl
  have htNotSmall : ¬ Spaces.Incidence.Small t :=
    hNotSmall b hbInj (fun n ↦ (hp2 n).2) t (disjoint_right.1 hDisj)
  have hPreOfNotSmall : ∀ A : Set M.X, ¬ Spaces.Incidence.Small A → IsPreconnected A := by
    intro A hA U V hU hV _ ⟨x, _, hxU⟩ ⟨y, _, hyV⟩
    by_contra hEmpty
    rw [not_nonempty_iff_eq_empty] at hEmpty
    obtain ⟨I₁, hI₁, hF₁⟩ := (Spaces.Incidence.isOpen_iff.1 hU).1 ⟨x, hxU⟩
    obtain ⟨I₂, hI₂, hF₂⟩ := (Spaces.Incidence.isOpen_iff.1 hV).1 ⟨y, hyV⟩
    apply hA
    refine ⟨I₁ ∪ I₂, hI₁.union hI₂, (hF₁.union hF₂).subset ?_⟩
    rintro z ⟨hzA, hzB⟩
    have hzUV : z ∈ Uᶜ ∪ Vᶜ := by
      by_contra h
      rw [mem_union, not_or, mem_compl_iff, not_not, mem_compl_iff, not_not] at h
      have : z ∈ A ∩ (U ∩ V) := ⟨hzA, h.1, h.2⟩
      rw [hEmpty] at this
      exact this
    rcases hzUV with hzU | hzV
    · exact Or.inl ⟨hzU, fun h ↦ hzB (biUnion_mono subset_union_left (fun _ _ ↦ Subset.rfl) h)⟩
    · exact Or.inr ⟨hzV, fun h ↦ hzB (biUnion_mono subset_union_right (fun _ _ ↦ Subset.rfl) h)⟩
  rcases hB.partition_subsingleton s t (hPreOfNotSmall s hsNotSmall)
      (hPreOfNotSmall t htNotSmall) disjoint_compl_right (union_compl_self s) with hsSub | htSub
  · exact hsNotSmall ⟨∅, finite_empty, hsSub.finite.subset sdiff_subset⟩
  · exact htNotSmall ⟨∅, finite_empty, htSub.finite.subset sdiff_subset⟩

end TopologyByExample.FamilyMainClosures
