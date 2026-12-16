/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.UniformSpace.Cauchy
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.General.Bundle20
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle07
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.Separation.Bundle05`

Consolidated from 13 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CompactPerfectlyNormalSeparable
section _Consolidated_001

/-!
# Compact perfectly normal spaces under `MA(ℵ₁)`, without a separation axiom

Under Martin's axiom for `ℵ₁`, every compact Hausdorff perfectly normal space is hereditarily
separable (Szentmiklóssy; Juhász): this is
`CompactHausdorff.maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable`. Mathlib's
`PerfectlyNormalSpace` assumes no separation axiom, so this file removes the Hausdorff hypothesis.
A perfectly normal space is `R₀`, so its separation quotient is Hausdorff; the quotient is again
compact and perfectly normal, and separability of every subspace lifts back along the quotient
map, which is inducing and surjective.

## Main statements

* `SeparationQuotient.instPerfectlyNormalSpace`: the separation quotient of a perfectly normal
  space is perfectly normal.
* `TopologyByExample.separableSpace_of_isInducing_of_surjective`: separability pulls back along
  an inducing surjection.
* `SeparationQuotient.hereditarilySeparableSpace_iff`: a space is hereditarily separable if and
  only if its separation quotient is.
* `TopologyByExample.hereditarilySeparableSpace_of_compact_perfectlyNormal_of_maAlephOne` and
  `TopologyByExample.separableSpace_of_compact_perfectlyNormal_of_maAlephOne`: under `MA(ℵ₁)`,
  a compact perfectly normal space is hereditarily separable, hence separable.
* `TopologyByExample.separableSpace_of_sigmaCompact_perfectlyNormal_of_maAlephOne`: under
  `MA(ℵ₁)`, a σ-compact perfectly normal space is separable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

universe u

namespace TopologyByExample

/-- Separability pulls back along an inducing surjection: preimages of the points of a countable
dense set form a countable dense set. -/
theorem separableSpace_of_isInducing_of_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [SeparableSpace Y] {f : X → Y} (hf : IsInducing f)
    (hsurj : Function.Surjective f) : SeparableSpace X := by
  obtain ⟨t, htc, htd⟩ := SeparableSpace.exists_countable_dense (α := Y)
  choose g hg using hsurj
  refine ⟨⟨g '' t, htc.image g, (hf.dense_iff).2 fun x ↦ ?_⟩⟩
  have : f '' (g '' t) = t := by
    rw [image_image]
    simp only [hg, image_id']
  rw [this, htd.closure_eq]
  exact mem_univ _

end TopologyByExample

namespace SeparationQuotient

variable {X : Type u} [TopologicalSpace X]

/-- The separation quotient of a perfectly normal space is perfectly normal. -/
instance instPerfectlyNormalSpace [PerfectlyNormalSpace X] :
    PerfectlyNormalSpace (SeparationQuotient X) where
  closed_gdelta s hs := by
    obtain ⟨G, hGo, hG⟩ := isGδ_iff_eq_iInter_nat.1 (hs.preimage continuous_mk).isGδ
    refine isGδ_iff_eq_iInter_nat.2 ⟨fun n ↦ mk '' G n, fun n ↦ isOpenMap_mk _ (hGo n), ?_⟩
    apply (surjective_mk (X := X)).preimage_injective
    rw [preimage_iInter, hG]
    exact iInter_congr fun n ↦ (preimage_image_mk_open (hGo n)).symm

/-- A space is separable if its separation quotient is. -/
theorem separableSpace_of_separableSpace [SeparableSpace (SeparationQuotient X)] :
    SeparableSpace X :=
  TopologyByExample.separableSpace_of_isInducing_of_surjective isInducing_mk surjective_mk

/-- A space is hereditarily separable if and only if its separation quotient is. A subspace `S`
maps onto the subspace `mk '' S` of the quotient by an inducing surjection. -/
theorem hereditarilySeparableSpace_iff :
    TopologyByExample.HereditarilySeparableSpace (SeparationQuotient X) ↔
      TopologyByExample.HereditarilySeparableSpace X := by
  refine ⟨fun h ↦ ⟨fun S ↦ ?_⟩, fun h ↦ ⟨fun T ↦ ?_⟩⟩
  · have := h.out (mk '' S)
    let g : S → mk '' S := fun x ↦ ⟨mk x, mem_image_of_mem _ x.property⟩
    refine TopologyByExample.separableSpace_of_isInducing_of_surjective (f := g) ?_ ?_
    · refine (IsInducing.of_comp_iff IsInducing.subtypeVal).1 ?_
      exact isInducing_mk.comp IsInducing.subtypeVal
    · rintro ⟨_, x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
  · have := h.out (mk ⁻¹' T)
    let g : mk ⁻¹' T → T := fun x ↦ ⟨mk x, x.property⟩
    have hg : Continuous g := (continuous_mk.comp continuous_subtypeVal).subtype_mk _
    have hgs : Function.Surjective g := by
      rintro ⟨y, hy⟩
      obtain ⟨x, rfl⟩ := surjective_mk y
      exact ⟨⟨x, hy⟩, rfl⟩
    exact hgs.denseRange.separableSpace hg

end SeparationQuotient

namespace TopologyByExample

variable {X : Type u} [TopologicalSpace X]

/-- Under `MA(ℵ₁)`, every compact perfectly normal space is hereditarily separable. No separation
axiom is assumed: the Hausdorff case (Szentmiklóssy; Juhász) applies to the separation
quotient. -/
theorem hereditarilySeparableSpace_of_compact_perfectlyNormal_of_maAlephOne [CompactSpace X]
    [PerfectlyNormalSpace X] (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1)) :
    HereditarilySeparableSpace X :=
  SeparationQuotient.hereditarilySeparableSpace_iff.1
    (CompactHausdorff.maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable hMA)

/-- Under `MA(ℵ₁)`, every compact perfectly normal space is separable. -/
theorem separableSpace_of_compact_perfectlyNormal_of_maAlephOne [CompactSpace X]
    [PerfectlyNormalSpace X] (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1)) :
    SeparableSpace X := by
  have := (hereditarilySeparableSpace_of_compact_perfectlyNormal_of_maAlephOne (X := X)
    hMA).out univ
  exact separableSpace_of_isInducing_of_surjective (f := (Homeomorph.Set.univ X).symm)
    (Homeomorph.Set.univ X).symm.isInducing (Homeomorph.Set.univ X).symm.surjective

/-- A σ-compact space is separable once each of its compact subsets is separable as a
subspace. -/
theorem separableSpace_of_sigmaCompactSpace {Y : Type*} [TopologicalSpace Y] [SigmaCompactSpace Y]
    (hK : ∀ K : Set Y, IsCompact K → SeparableSpace K) : SeparableSpace Y := by
  have hs : ∀ n, IsSeparable (compactCovering Y n) := fun n ↦ by
    have := hK _ (isCompact_compactCovering Y n)
    exact IsSeparable.of_subtype _
  have : IsSeparable (⋃ n, compactCovering Y n) := isSeparable_iUnion.2 hs
  rw [iUnion_compactCovering] at this
  exact isSeparable_univ_iff.1 this

/-- Under `MA(ℵ₁)`, every σ-compact perfectly normal space is separable: it is a countable union
of compact subspaces, each perfectly normal (perfect normality passes to every subspace) and
hence separable. -/
theorem separableSpace_of_sigmaCompact_perfectlyNormal_of_maAlephOne [SigmaCompactSpace X]
    [PerfectlyNormalSpace X] (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1)) :
    SeparableSpace X :=
  separableSpace_of_sigmaCompactSpace fun K hK ↦ by
    have : CompactSpace K := isCompact_iff_compactSpace.1 hK
    have : PerfectlyNormalSpace K := inferInstance
    exact separableSpace_of_compact_perfectlyNormal_of_maAlephOne hMA

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CoreCompactNormal
section _Consolidated_002

/-!
# Core-compact spaces with a refinement or normality property

A core-compact space which is shrinking, paracompact or fully `T₄` is locally relatively compact,
and one which is hereditarily paracompact is locally compact. A completely normal core-compact space
is weakly locally compact. No separation axiom is assumed anywhere.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SatQ

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A finite subfamily of a family of open sets covers the part of `V` outside an open set `E`,
when `V` is way below an open set covered by `E` and the family. -/
theorem exists_finset_of_wayBelowOpen {V U E : Set X} {ι : Type*} {c : ι → Set X}
    (hV : WayBelowOpen V U) (hE : IsOpen E) (hc : ∀ i, IsOpen (c i))
    (hcov : U ⊆ E ∪ ⋃ i, c i) : ∃ t : Finset ι, V \ E ⊆ ⋃ i ∈ t, c i := by
  classical
  let u : Option ι → Set X := fun o ↦ o.elim E c
  have hu : ∀ o, IsOpen (u o) := by
    intro o
    cases o with
    | none => exact hE
    | some i => exact hc i
  have hcov' : U ⊆ ⋃₀ (range u) := by
    intro x hx
    rcases hcov hx with h | h
    · exact ⟨u none, ⟨none, rfl⟩, h⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 h
      exact ⟨u (some i), ⟨some i, rfl⟩, hi⟩
  obtain ⟨ℱ, hℱ, hfin, hsub⟩ := hV.2 (range u) (by rintro _ ⟨o, rfl⟩; exact hu o) hcov'
  obtain ⟨T, -, hT, hVT⟩ := (Set.exists_subset_image_finite_and (f := u) (s := univ)
    (p := fun t ↦ V ⊆ ⋃₀ t)).1 ⟨ℱ, by simpa using hℱ, hfin, hsub⟩
  refine ⟨hT.toFinset.eraseNone, fun x hx ↦ ?_⟩
  obtain ⟨_, ⟨o, ho, rfl⟩, hxo⟩ := hVT hx.1
  cases o with
  | none => exact absurd hxo hx.2
  | some i =>
    exact mem_iUnion₂.2 ⟨i, Finset.mem_eraseNone.2 (hT.mem_toFinset.2 ho), hxo⟩

/-- A set contained in an open set way below `U` and relatively closed in `U` is compact. -/
theorem isCompact_of_wayBelowOpen {V U D : Set X} (hV : WayBelowOpen V U) (hDV : D ⊆ V)
    (hD : IsOpen (U \ D)) : IsCompact D := by
  refine isCompact_of_finite_subcover fun {ι} c hc hcov ↦ ?_
  obtain ⟨t, ht⟩ := exists_finset_of_wayBelowOpen hV hD hc (c := c) (by
    intro x hx
    by_cases hxD : x ∈ D
    · exact Or.inr (hcov hxD)
    · exact Or.inl ⟨hx, hxD⟩)
  exact ⟨t, fun x hx ↦ ht ⟨hDV hx, fun h ↦ h.2 hx⟩⟩

/-- A finite union of open sets each way below `U` is way below `U`. -/
theorem wayBelowOpen_finset_iUnion {ι : Type*} (s : Finset ι) {V : ι → Set X} {U : Set X}
    (h : ∀ i ∈ s, WayBelowOpen (V i) U) : WayBelowOpen (⋃ i ∈ s, V i) U := by
  exact (wayBelowOpen_biUnion (s := s) (U := fun _ ↦ U) h).mono subset_rfl
    (iUnion₂_subset fun _ _ ↦ subset_rfl)

/-- In a core-compact space, if the open subspace `U` is paracompact, each point of `U` has a
neighbourhood in `X` which is the image of a compact set closed in `U`. -/
theorem exists_compact_nhds_of_paracompact [CoreCompactSpace X] {U : Set X} (hU : IsOpen U)
    [ParacompactSpace U] {a : X} (ha : a ∈ U) :
    ∃ C : Set U, IsClosed C ∧ IsCompact (((↑) : U → X) '' C) ∧ (((↑) : U → X) '' C) ∈ 𝓝 a := by
  classical
  let ι := {V : Set X // IsOpen V ∧ WayBelowOpen V U}
  have hcov : ⋃ V : ι, (((↑) : U → X) ⁻¹' V.val) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨V, hV, hyV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U hU y.val y.property
    exact mem_iUnion.2 ⟨⟨V, hV, hVU⟩, hyV⟩
  obtain ⟨β, t, hto, htc, htf, hts⟩ := ParacompactSpace.locallyFinite_refinement ι
    (fun V : ι ↦ (((↑) : U → X) ⁻¹' V.val))
    (fun V ↦ V.property.1.preimage continuous_subtypeVal) hcov
  choose g hg using hts
  obtain ⟨N, hN, hNfin⟩ := htf ⟨a, ha⟩
  set C : Set U := closure (interior N) with hC
  have hCsub : C ⊆ ⋃ b ∈ hNfin.toFinset, t b := by
    intro y hy
    obtain ⟨b, hb⟩ := mem_iUnion.1 ((htc ▸ mem_univ y : y ∈ ⋃ b, t b))
    have := mem_closure_iff.1 hy (t b) (hto b) hb
    obtain ⟨z, hzt, hzN⟩ := this
    exact mem_iUnion₂.2 ⟨b, hNfin.mem_toFinset.2 ⟨z, hzt, interior_subset hzN⟩, hb⟩
  have hW : WayBelowOpen (⋃ b ∈ hNfin.toFinset, (g b).val) U :=
    wayBelowOpen_finset_iUnion _ fun b _ ↦ (g b).property.2
  have hCW : ((↑) : U → X) '' C ⊆ ⋃ b ∈ hNfin.toFinset, (g b).val := by
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.1 (hCsub hy)
    exact mem_iUnion₂.2 ⟨b, hb, hg b hyb⟩
  have hopen : IsOpen (U \ (((↑) : U → X) '' C)) := by
    have : U \ (((↑) : U → X) '' C) = ((↑) : U → X) '' Cᶜ := by
      ext x
      constructor
      · rintro ⟨hx, hxC⟩
        exact ⟨⟨x, hx⟩, fun h ↦ hxC ⟨⟨x, hx⟩, h, rfl⟩, rfl⟩
      · rintro ⟨y, hy, rfl⟩
        exact ⟨y.property, fun h ↦ hy (Subtype.val_injective.mem_set_image.1 h)⟩
    rw [this]
    exact hU.isOpenMap_subtypeVal _ isClosed_closure.isOpen_compl
  refine ⟨C, isClosed_closure, isCompact_of_wayBelowOpen hW hCW hopen, ?_⟩
  have hopen' : IsOpen (((↑) : U → X) '' interior N) :=
    hU.isOpenMap_subtypeVal _ isOpen_interior
  refine mem_of_superset (hopen'.mem_nhds ⟨⟨a, ha⟩, mem_interior_iff_mem_nhds.2 hN, rfl⟩) ?_
  exact image_mono subset_closure

/-- A core-compact paracompact space is locally relatively compact. -/
theorem locallyRelativelyCompact_of_paracompact [CoreCompactSpace X] [ParacompactSpace X] :
    LocallyRelativelyCompactSpace X := by
  have : ParacompactSpace (univ : Set X) :=
    (Homeomorph.Set.univ X).isClosedEmbedding.paracompactSpace
  rw [locallyRelativelyCompactSpace_iff_closed]
  intro x
  obtain ⟨C, hC, hcpt, hnhds⟩ := exists_compact_nhds_of_paracompact isOpen_univ (mem_univ x)
  exact ⟨_, hnhds, (IsClosed.isClosedEmbedding_subtypeVal isClosed_univ).isClosedMap C hC, hcpt⟩

/-- A core-compact hereditarily paracompact space is locally compact. -/
theorem locallyCompact_of_hereditarilyParacompact [CoreCompactSpace X]
    [HereditarilyParacompactSpace X] : LocallyCompactSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have ha : x ∈ interior n := mem_interior_iff_mem_nhds.2 hn
  have := HereditarilyParacompactSpace.out (interior n)
  obtain ⟨C, -, hcpt, hnhds⟩ := exists_compact_nhds_of_paracompact isOpen_interior ha
  exact ⟨_, hnhds, (Subtype.coe_image_subset _ _).trans interior_subset, hcpt⟩

/-- A core-compact shrinking space is locally relatively compact. -/
theorem locallyRelativelyCompact_of_shrinking [CoreCompactSpace X] [ShrinkingSpace X] :
    LocallyRelativelyCompactSpace X := by
  refine ⟨fun a ↦ ?_⟩
  let 𝒰 : Set (Set X) := {V | IsOpen V ∧ WayBelowOpen V univ}
  obtain ⟨W, hW, hcov⟩ := ShrinkingSpace.shrink 𝒰 (fun u hu ↦ hu.1) (by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨V, hV, hxV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x trivial
    exact ⟨V, ⟨hV, hVU⟩, hxV⟩)
  obtain ⟨u, hu, hau⟩ := hcov a
  refine ⟨W u, (hW u hu).1, hau, isCompact_of_wayBelowOpen hu.2 (hW u hu).2 ?_⟩
  simp [sdiff_eq]

/-- Two points of the closure of a point are comparable in the specialisation order, in a
completely normal space. -/
theorem specializes_total [CompletelyNormalSpace X] {a b c : X} (hb : a ⤳ b) (hc : a ⤳ c) :
    b ⤳ c ∨ c ⤳ b := by
  by_contra h
  push Not at h
  have h1 : Disjoint (closure {b}) {c} := by
    rw [Set.disjoint_singleton_right]
    exact fun hmem ↦ h.1 (specializes_iff_mem_closure.2 hmem)
  have h2 : Disjoint {b} (closure {c}) := by
    rw [Set.disjoint_singleton_left]
    exact fun hmem ↦ h.2 (specializes_iff_mem_closure.2 hmem)
  have := completely_normal h1 h2
  rw [nhdsSet_singleton, nhdsSet_singleton] at this
  obtain ⟨s, hs, t, ht, hst⟩ := Filter.disjoint_iff.1 this
  exact Set.disjoint_left.1 hst (mem_of_mem_nhds (hb.nhds_le_nhds hs))
    (mem_of_mem_nhds (hc.nhds_le_nhds ht))

/-- In a completely normal space, every neighbourhood of a point contains an open neighbourhood
whose closure lies in the neighbourhood together with the closure of the point. -/
theorem exists_open_closure_subset [CompletelyNormalSpace X] {U : Set X} (hU : IsOpen U) {a : X}
    (ha : a ∈ U) : ∃ O : Set X, IsOpen O ∧ a ∈ O ∧ O ⊆ U ∧ closure O ⊆ U ∪ closure {a} := by
  set E : Set X := Uᶜ \ closure {a} with hE
  have h1 : Disjoint (closure {a}) E :=
    Set.disjoint_left.2 fun x hx hxE ↦ hxE.2 hx
  have h2 : Disjoint {a} (closure E) := by
    rw [Set.disjoint_singleton_left]
    intro h
    exact (closure_minimal sdiff_subset hU.isClosed_compl h) ha
  obtain ⟨A, B, hA, hB, haA, hEB, hAB⟩ := separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
  have hOB : A ∩ U ⊆ Bᶜ := fun x hx hxB ↦ Set.disjoint_left.1 hAB hx.1 hxB
  refine ⟨A ∩ U, hA.inter hU, ⟨haA rfl, ha⟩, inter_subset_right, fun x hx ↦ ?_⟩
  have hxB : x ∉ B := closure_minimal hOB hB.isClosed_compl hx
  by_contra hxn
  exact hxB (hEB ⟨fun h ↦ hxn (Or.inl h), fun h ↦ hxn (Or.inr h)⟩)

/-- The compactness step: a closed-and-bounded part of a neighbourhood, together with a compact set
absorbing the points of its closure that escape a smaller way-below set. -/
theorem isCompact_union_of_wayBelowOpen {V₁ V₂ O T : Set X} (hV : WayBelowOpen V₂ V₁)
    (hT : IsCompact T)
    (hS : ∀ s, IsOpen s → T ⊆ s → (closure O ∩ V₁) \ V₂ ⊆ s) :
    IsCompact ((closure O ∩ V₁) ∪ T) := by
  refine isCompact_of_finite_subcover fun {ι} c hc hcov ↦ ?_
  obtain ⟨t₀, ht₀⟩ := hT.elim_finite_subcover c hc (fun x hx ↦ hcov (Or.inr hx))
  obtain ⟨t, ht⟩ := exists_finset_of_wayBelowOpen hV isClosed_closure.isOpen_compl hc (c := c) (by
    intro x hx
    by_cases h : x ∈ closure O
    · exact Or.inr (hcov (Or.inl ⟨h, hx⟩))
    · exact Or.inl h)
  have hs : IsOpen (⋃ i ∈ t₀, c i) := isOpen_biUnion fun i _ ↦ hc i
  classical
  refine ⟨t₀ ∪ t, fun x hx ↦ ?_⟩
  rcases hx with hx | hx
  · by_cases h2 : x ∈ V₂
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht ⟨h2, fun h ↦ h hx.1⟩)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _ hi, hxi⟩
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hS _ hs ht₀ ⟨hx, h2⟩)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hi, hxi⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht₀ hx)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hi, hxi⟩

/-- The common core of the proof for completely normal spaces: an open set `V₁` around `a` and a
compact set `T` such that `T` absorbs the points of the closure of `a` in `V₁` outside every
smaller open neighbourhood of `a`. -/
theorem exists_compact_nhds_aux [CompletelyNormalSpace X] [CoreCompactSpace X] {a : X}
    {V₁ T : Set X} (hV₁ : IsOpen V₁) (haV₁ : a ∈ V₁) (hT : IsCompact T)
    (hS : ∀ V₂ : Set X, IsOpen V₂ → a ∈ V₂ → V₂ ⊆ V₁ → ∀ σ ∈ (closure {a} ∩ V₁) \ V₂,
      ∀ s, IsOpen s → T ⊆ s → σ ∈ s) :
    ∃ K : Set X, IsCompact K ∧ K ∈ 𝓝 a := by
  obtain ⟨V₂, hV₂o, haV₂, hV₂V₁⟩ := CoreCompactSpace.exists_wayBelowOpen V₁ hV₁ a haV₁
  obtain ⟨O, hO, haO, hOV₂, hcl⟩ := exists_open_closure_subset hV₂o haV₂
  refine ⟨(closure O ∩ V₁) ∪ T, isCompact_union_of_wayBelowOpen hV₂V₁ hT ?_, ?_⟩
  · intro s hs hTs σ hσ
    have hσa : σ ∈ closure {a} := (hcl hσ.1.1).resolve_left hσ.2
    exact hS V₂ hV₂o haV₂ hV₂V₁.1 σ ⟨⟨hσa, hσ.1.2⟩, hσ.2⟩ s hs hTs
  · refine mem_of_superset (hO.mem_nhds haO) fun x hx ↦ Or.inl ⟨subset_closure hx, ?_⟩
    exact hV₂V₁.1 (hOV₂ hx)

/-- Completely normal core-compact spaces are weakly locally compact. -/
theorem weaklyLocallyCompact_of_completelyNormal [CompletelyNormalSpace X] [CoreCompactSpace X] :
    WeaklyLocallyCompactSpace X := by
  refine ⟨fun a ↦ ?_⟩
  by_cases h : ∃ V₁ : Set X, IsOpen V₁ ∧ a ∈ V₁ ∧ ∃ m ∈ closure {a}, m ∉ V₁
  · obtain ⟨V₁, hV₁, haV₁, m, hm, hmV⟩ := h
    have key : ∀ V₂ : Set X, IsOpen V₂ → a ∈ V₂ → V₂ ⊆ V₁ → ∀ σ ∈ (closure {a} ∩ V₁) \ V₂,
        ∀ s, IsOpen s → {m} ⊆ s → σ ∈ s := by
      intro V₂ _ _ _ σ hσ s hs hms
      have hσa : a ⤳ σ := specializes_iff_mem_closure.2 hσ.1.1
      have hma : a ⤳ m := specializes_iff_mem_closure.2 hm
      rcases specializes_total hσa hma with h | h
      · exact h.mem_open hs (hms rfl)
      · exact absurd (h.mem_open hV₁ hσ.1.2) hmV
    obtain ⟨K, hK, hKn⟩ := exists_compact_nhds_aux hV₁ haV₁ isCompact_singleton key
    exact ⟨K, hK, hKn⟩
  · push Not at h
    have key : ∀ V₂ : Set X, IsOpen V₂ → a ∈ V₂ → V₂ ⊆ univ → ∀ σ ∈ (closure {a} ∩ univ) \ V₂,
        ∀ s, IsOpen s → (∅ : Set X) ⊆ s → σ ∈ s :=
      fun V₂ hV₂ haV₂ _ σ hσ _ _ _ ↦ absurd (h V₂ hV₂ haV₂ σ hσ.1.1) hσ.2
    obtain ⟨K, hK, hKn⟩ := exists_compact_nhds_aux isOpen_univ (mem_univ a) isCompact_empty key
    exact ⟨K, hK, hKn⟩

end TopologyByExample.SatQ

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
section _Consolidated_003

/-!
# Regular Lindelöf spaces are strongly paracompact; connected ultraparacompact spaces

A regular Lindelöf space is strongly paracompact: from countably many continuous functions
`fₙ : X → [0, 1]` with supports inside members of a given cover and `fₙ = 1` on open sets
covering `X`, the open sets `{n + 1 < (j + 2) fₙ} ∖ ⋃_{m < j} {m + 1 ≤ j fₘ}` form a star-finite
refinement. A connected `T₁` ultraparacompact space has at most one point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SatV1

variable {X : Type*} [TopologicalSpace X]

/-- The closed sets `{ψ ≤ c}` of the proof: some `fₙ` is at least `(n + 1) / c`. -/
def levelSet (f : ℕ → X → ℝ) (c : ℕ) : Set X :=
  ⋃ (n : ℕ) (_ : n ∈ Finset.range c), {x | ((n : ℝ) + 1) ≤ c * f n x}

/-- The members of the star-finite cover. -/
def starCell (f : ℕ → X → ℝ) (j n : ℕ) : Set X :=
  {x | ((n : ℝ) + 1) < ((j : ℝ) + 2) * f n x} \ levelSet f j

theorem isClosed_levelSet {f : ℕ → X → ℝ} (hf : ∀ n, Continuous (f n)) (c : ℕ) :
    IsClosed (levelSet f c) :=
  isClosed_biUnion_finset fun n _ => isClosed_le continuous_const (continuous_const.mul (hf n))

omit [TopologicalSpace X] in
theorem mem_levelSet_iff {f : ℕ → X → ℝ} (h1 : ∀ n x, f n x ≤ 1) {c : ℕ} {x : X} :
    x ∈ levelSet f c ↔ ∃ n : ℕ, ((n : ℝ) + 1) ≤ c * f n x := by
  constructor
  · intro h
    simp only [levelSet, mem_iUnion, Finset.mem_range, mem_ofPred_eq] at h
    obtain ⟨n, -, hn⟩ := h
    exact ⟨n, hn⟩
  · rintro ⟨n, hn⟩
    simp only [levelSet, mem_iUnion, Finset.mem_range, mem_ofPred_eq]
    refine ⟨n, ?_, hn⟩
    have hc : (0 : ℝ) ≤ c := Nat.cast_nonneg c
    have : ((n : ℝ) + 1) ≤ c := hn.trans (by nlinarith [h1 n x])
    exact_mod_cast (show (n : ℝ) < c by linarith)

omit [TopologicalSpace X] in
theorem levelSet_mono {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1)
    {c d : ℕ} (h : c ≤ d) : levelSet f c ⊆ levelSet f d := by
  intro x hx
  rw [mem_levelSet_iff h1] at hx ⊢
  obtain ⟨n, hn⟩ := hx
  refine ⟨n, hn.trans ?_⟩
  have : (c : ℝ) ≤ d := Nat.cast_le.2 h
  nlinarith [h0 n x]

theorem isOpen_starCell {f : ℕ → X → ℝ} (hf : ∀ n, Continuous (f n)) (j n : ℕ) :
    IsOpen (starCell f j n) :=
  (isOpen_lt continuous_const (continuous_const.mul (hf n))).sdiff (isClosed_levelSet hf j)

omit [TopologicalSpace X] in
theorem starCell_subset {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (j n : ℕ) :
    starCell f j n ⊆ {x | 0 < f n x} := by
  intro x hx
  have h := hx.1
  by_contra hle
  have : f n x = 0 := le_antisymm (not_lt.1 hle) (h0 n x)
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  simp only [mem_ofPred_eq, this, mul_zero] at h
  linarith

omit [TopologicalSpace X] in
theorem starCell_index_le {f : ℕ → X → ℝ} (h1 : ∀ n x, f n x ≤ 1)
    {j n : ℕ} {x : X} (hx : x ∈ starCell f j n) : n ≤ j := by
  have h := hx.1
  simp only [mem_ofPred_eq] at h
  have : ((n : ℝ) + 1) < (j : ℝ) + 2 := by
    nlinarith [h1 n x, (Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
  have : (n : ℝ) < j + 1 := by linarith
  exact Nat.lt_succ_iff.1 (by exact_mod_cast this)

omit [TopologicalSpace X] in
theorem disjoint_starCell {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1)
    {j k : ℕ} (hjk : j + 2 ≤ k) (n n' : ℕ) : Disjoint (starCell f j n) (starCell f k n') := by
  rw [Set.disjoint_left]
  intro x hx hx'
  apply hx'.2
  apply levelSet_mono h0 h1 hjk
  rw [mem_levelSet_iff h1]
  refine ⟨n, ?_⟩
  have := hx.1
  simp only [mem_ofPred_eq] at this
  push_cast
  linarith

omit [TopologicalSpace X] in
theorem iUnion_starCell {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1)
    (V : ℕ → Set X) (hV : ∀ n, ∀ x ∈ V n, f n x = 1) (hcover : ⋃ n, V n = univ) :
    ⋃ j, ⋃ n, starCell f j n = univ := by
  refine eq_univ_of_forall fun x => ?_
  have hex : ∃ c, x ∈ levelSet f c := by
    have hx : x ∈ ⋃ n, V n := hcover ▸ mem_univ x
    obtain ⟨m, hm⟩ := mem_iUnion.1 hx
    refine ⟨m + 1, ?_⟩
    rw [mem_levelSet_iff h1]
    exact ⟨m, by rw [hV m x hm]; push_cast; linarith⟩
  classical
  let c0 := Nat.find hex
  have hc0 : x ∈ levelSet f c0 := Nat.find_spec hex
  have hc0pos : c0 ≠ 0 := by
    intro h
    have : x ∈ levelSet f 0 := h ▸ hc0
    simp [levelSet] at this
  obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero hc0pos
  have hnot : x ∉ levelSet f j := Nat.find_min hex (by omega)
  have hc0' : x ∈ levelSet f (j + 1) := by rw [hj] at hc0; exact hc0
  rw [mem_levelSet_iff h1] at hc0'
  obtain ⟨n, hn⟩ := hc0'
  have hfpos : 0 < f n x := by
    by_contra hle
    have : f n x = 0 := le_antisymm (not_lt.1 hle) (h0 n x)
    rw [this] at hn
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    push_cast at hn
    linarith
  refine mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨n, ⟨?_, hnot⟩⟩⟩
  simp only [mem_ofPred_eq]
  push_cast at hn
  nlinarith

/-- A regular Lindelöf space is strongly paracompact. -/
theorem stronglyParacompactSpace_of_regular_lindelof [RegularSpace X] [LindelofSpace X] :
    StronglyParacompactSpace X := by
  constructor
  intro U ho hc
  rcases isEmpty_or_nonempty X with hX | hX
  · refine ⟨fun _ => ∅, fun n => ⟨by simp, ?_, by simp⟩, by simp⟩
    simp [eq_empty_of_isEmpty (univ : Set X)]
  -- local data: functions equal to one near a point and supported in a member
  have key : ∀ x : X, ∃ (g : X → ℝ) (W u : Set X), u ∈ U ∧ Continuous g ∧
      (∀ y, 0 ≤ g y ∧ g y ≤ 1) ∧ IsOpen W ∧ x ∈ W ∧ (∀ y ∈ W, g y = 1) ∧
      ∀ y, 0 < g y → y ∈ u := by
    intro x
    obtain ⟨u, hu, hxu⟩ := Refinements.member hc x
    obtain ⟨N, ⟨hNx, hNc⟩, hNu⟩ := (closed_nhds_basis x).mem_iff.1 ((ho u hu).mem_nhds hxu)
    have hd : Disjoint uᶜ N := disjoint_compl_left_iff.2 hNu
    obtain ⟨g, hg0, hg1, hg01⟩ := exists_continuous_zero_one_of_isClosed
      (ho u hu).isClosed_compl hNc hd
    refine ⟨g, interior N, u, hu, g.continuous, fun y => ⟨(hg01 y).1, (hg01 y).2⟩,
      isOpen_interior, mem_interior_iff_mem_nhds.2 hNx, fun y hy => hg1 (interior_subset hy), ?_⟩
    intro y hy
    by_contra hyu
    have := hg0 (show y ∈ uᶜ from hyu)
    simp only [Pi.zero_apply] at this
    linarith
  choose g W u hu hg hg01 hW hxW hgW hgu using key
  obtain ⟨r, hrc, hrcov⟩ := isLindelof_univ.elim_countable_subcover W hW
    (fun x _ => mem_iUnion.2 ⟨x, hxW x⟩)
  have hrne : r.Nonempty := by
    obtain ⟨x⟩ := hX
    have := hrcov (mem_univ x)
    simp only [mem_iUnion] at this
    obtain ⟨i, hi, -⟩ := this
    exact ⟨i, hi⟩
  obtain ⟨s, hs⟩ := hrc.exists_eq_range hrne
  set f : ℕ → X → ℝ := fun n => g (s n) with hfdef
  have hf : ∀ n, Continuous (f n) := fun n => hg (s n)
  have h0 : ∀ n x, 0 ≤ f n x := fun n x => (hg01 (s n) x).1
  have h1 : ∀ n x, f n x ≤ 1 := fun n x => (hg01 (s n) x).2
  have hcov : ⋃ n, W (s n) = univ := by
    refine eq_univ_of_forall fun x => ?_
    have := hrcov (mem_univ x)
    simp only [mem_iUnion] at this
    obtain ⟨i, hi, hxi⟩ := this
    rw [hs] at hi
    obtain ⟨n, rfl⟩ := hi
    exact mem_iUnion.2 ⟨n, hxi⟩
  have hunion := iUnion_starCell h0 h1 (fun n => W (s n)) (fun n x hx => hgW (s n) x hx) hcov
  refine ⟨fun _ => range (fun p : ℕ × ℕ => starCell f p.1 p.2), fun _ => ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_starCell hf p.1 p.2
  · refine eq_univ_of_forall fun x => ?_
    have : x ∈ ⋃ j, ⋃ n, starCell f j n := hunion ▸ mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 this
    obtain ⟨n, hn⟩ := mem_iUnion.1 hj
    exact ⟨_, ⟨(j, n), rfl⟩, hn⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨u (s p.2), hu (s p.2), fun x hx => hgu (s p.2) x (starCell_subset h0 p.1 p.2 hx)⟩
  · rintro t ⟨⟨j, n⟩, rfl⟩
    refine ((Set.finite_Iic (j + 1)).prod (Set.finite_Iic (j + 1))).image
      (fun p : ℕ × ℕ => starCell f p.1 p.2) |>.subset ?_
    rintro v ⟨⟨⟨k, m⟩, rfl⟩, x, hxk, hxj⟩
    have hk : k ≤ j + 1 := by
      by_contra hk
      have hk' : j + 2 ≤ k := by omega
      exact (disjoint_starCell h0 h1 hk' n m).le_bot ⟨hxj, hxk⟩
    exact ⟨(k, m), ⟨hk, (starCell_index_le h1 hxk).trans hk⟩, rfl⟩

/-- A connected `T₁` ultraparacompact space has at most one point: a disjoint open refinement of
the cover by the complements of two distinct points would consist of clopen sets. -/
theorem subsingleton_of_ultraparacompact_preconnected [hU : UltraparacompactSpace X]
    [PreconnectedSpace X] [T1Space X] : Subsingleton X := by
  refine subsingleton_iff.2 fun x y => ?_
  by_contra hxy
  obtain ⟨V, hV, hdisj⟩ := hU.refineCover ({ {x}ᶜ, {y}ᶜ } : Set (Set X))
    (by
      rintro u (rfl | rfl)
      · exact isOpen_compl_singleton
      · exact isOpen_compl_singleton)
    (by
      refine eq_univ_of_forall fun z => ?_
      by_cases hz : z = x
      · exact ⟨{y}ᶜ, Or.inr rfl, by rw [hz]; exact hxy⟩
      · exact ⟨{x}ᶜ, Or.inl rfl, hz⟩)
  have h := hV 0
  obtain ⟨v, hv, hxv⟩ := Refinements.member h.cover x
  -- the member containing `x` is clopen
  have hopen : IsOpen v := h.isOpen v hv
  have hclosed : IsClosed v := by
    rw [← isOpen_compl_iff]
    have : vᶜ = ⋃ w ∈ {w ∈ V 0 | w ≠ v}, w := by
      ext z
      constructor
      · intro hz
        obtain ⟨w, hw, hzw⟩ := Refinements.member h.cover z
        refine mem_biUnion ⟨hw, ?_⟩ hzw
        rintro rfl
        exact hz hzw
      · intro hz
        obtain ⟨w, ⟨hw, hwv⟩, hzw⟩ := mem_iUnion₂.1 hz
        intro hzv
        exact hwv (hdisj z ⟨hw, hzw⟩ ⟨hv, hzv⟩)
    rw [this]
    exact isOpen_biUnion fun w hw => h.isOpen w hw.1
  have huniv : v = univ := by
    rcases isClopen_iff.1 ⟨hclosed, hopen⟩ with h' | h'
    · exact absurd (h' ▸ hxv) (notMem_empty x)
    · exact h'
  obtain ⟨u, hu, hvu⟩ := h.refines v hv
  rcases hu with rfl | rfl
  · exact hvu (huniv ▸ mem_univ x) rfl
  · exact hvu (huniv ▸ mem_univ y) rfl

end TopologyByExample.SatV1

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.DowkerTransfers
section _Consolidated_004

/-!
# Disjoint sums with Dowker summands

A sum of normal Hausdorff spaces with a Dowker summand is Dowker. The
other summand can be used to rule out additional properties inherited by
closed subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Strong KC holds exactly when it holds on both summands. -/
theorem stronglyKC_sum_iff : StronglyKCSpace (X ⊕ Y) ↔
    StronglyKCSpace X ∧ StronglyKCSpace Y := by
  refine ⟨fun h ↦ ⟨stronglyKC_of_embedding (IsEmbedding.inl (X := X) (Y := Y)),
    stronglyKC_of_embedding (IsEmbedding.inr (X := X) (Y := Y))⟩, ?_⟩
  rintro ⟨hx, hy⟩
  exact ⟨fun A ha ↦ isClosed_sum_iff.mpr
    ⟨hx.out _ (isCountablyCompact_preimage_of_isProperMap ha IsClosedEmbedding.inl.isProperMap),
      hy.out _ (isCountablyCompact_preimage_of_isProperMap ha IsClosedEmbedding.inr.isProperMap)⟩⟩

/-- Restrict a complete uniformity to a closed subspace. -/
theorem DieudonneCompleteSpace.of_closedEmbedding [h : DieudonneCompleteSpace Y]
    {f : X → Y} (hf : IsClosedEmbedding f) : DieudonneCompleteSpace X := by
  obtain ⟨u, ht, hc⟩ := h.out
  cases ht
  let := u
  let := UniformSpace.comap f u
  have hi : IsUniformInducing f := ⟨rfl⟩
  exact ⟨_, hf.isEmbedding.eq_induced.symm, hi.completeSpace hf.isClosed_range.isComplete⟩

/-- Dieudonné completeness combines across a disjoint sum. -/
theorem dieudonneComplete_sum_iff : DieudonneCompleteSpace (X ⊕ Y) ↔
    DieudonneCompleteSpace X ∧ DieudonneCompleteSpace Y := by
  refine ⟨fun h ↦ ⟨.of_closedEmbedding (IsClosedEmbedding.inl (X := X) (Y := Y)),
    .of_closedEmbedding (IsClosedEmbedding.inr (X := X) (Y := Y))⟩, ?_⟩
  rintro ⟨⟨u, rfl, hu⟩, ⟨v, rfl, hv⟩⟩
  let := u
  let := v
  exact ⟨inferInstance, rfl, inferInstance⟩

/-- A radially closed set in a closed subspace is radially closed in the whole space. -/
theorem RadialMore.Pseudo.of_closedEmbedding [h : RadialMore.Pseudo Y]
    {f : X → Y} (hf : IsClosedEmbedding f) : RadialMore.Pseudo X := by
  constructor
  intro A ha
  have hs : RadialMore.ChainClosed (f '' A) := by
    intro S _ _ _ hS y ht
    choose g hg he using fun s : S ↦ show ∃ x ∈ A, f x = s.val from hS s.property
    obtain ⟨x, rfl⟩ := hf.isClosed_range.mem_of_tendsto ht
      (Eventually.of_forall fun s ↦ ⟨g s, he s⟩)
    exact mem_image_of_mem f (ha.mem hg (hf.tendsto_nhds_iff.mpr
      (ht.congr fun s ↦ (he s).symm)))
  simpa only [hf.injective.preimage_image] using (h.out _ hs).preimage hf.continuous

/-- Pseudoradiality combines across a disjoint sum. -/
theorem pseudoradial_sum_iff : RadialMore.Pseudo (X ⊕ Y) ↔
    RadialMore.Pseudo X ∧ RadialMore.Pseudo Y := by
  refine ⟨fun h ↦ ⟨.of_closedEmbedding (IsClosedEmbedding.inl (X := X) (Y := Y)),
    .of_closedEmbedding (IsClosedEmbedding.inr (X := X) (Y := Y))⟩, ?_⟩
  rintro ⟨hx, hy⟩
  exact ⟨fun A ha ↦ isClosed_sum_iff.mpr
    ⟨hx.out _ (ha.preimage continuous_inl), hy.out _ (ha.preimage continuous_inr)⟩⟩

/-- A closed subspace inherits the van Douwen D-space property. -/
theorem VanDouwenDSpace.of_closedEmbedding (h : VanDouwenDSpace Y)
    {f : X → Y} (hf : IsClosedEmbedding f) : VanDouwenDSpace X := by
  classical
  intro N hn
  choose V hv he using fun x ↦ hf.isEmbedding.isOpen_iff.mp (hn x).2
  let W (y : Y) := if h : y ∈ range f then V h.choose else (range f)ᶜ
  have hw (x : X) : W (f x) = V x := by
    unfold W
    rw [dite_eq_left (mem_range_self x), hf.injective (mem_range_self x).choose_spec]
  have ho (y : Y) : y ∈ W y ∧ IsOpen (W y) := by
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      rw [hw]
      exact ⟨show x ∈ f ⁻¹' V x from (he x).symm ▸ (hn x).1, hv _⟩
    simp only [W, dite_eq_right hy]
    exact ⟨hy, hf.isClosed_range.isOpen_compl⟩
  obtain ⟨D, hc, hd, hu⟩ := h W ho
  refine ⟨f ⁻¹' D, hc.preimage hf.continuous,
    hd.preimage hf.continuous.continuousOn hf.injective, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hu.symm ▸ mem_univ (f x))
  by_cases e : y ∈ range f
  · obtain ⟨z, rfl⟩ := e
    rw [hw] at hm
    exact mem_iUnion₂.mpr ⟨z, hy, (he z) ▸ (show x ∈ f ⁻¹' V z from hm)⟩
  simp only [W, dite_eq_right e] at hm
  exact False.elim (hm (mem_range_self x))

/-- The union of the kernels on the two summands is a closed discrete kernel. -/
theorem vanDouwen_sum_iff : VanDouwenDSpace (X ⊕ Y) ↔
    VanDouwenDSpace X ∧ VanDouwenDSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_closedEmbedding IsClosedEmbedding.inl,
    h.of_closedEmbedding IsClosedEmbedding.inr⟩, ?_⟩
  rintro ⟨hx, hy⟩ N hn
  obtain ⟨D, hc, hd, hu⟩ := hx (fun x ↦ Sum.inl ⁻¹' N (Sum.inl x)) fun x ↦
    ⟨(hn _).1, (hn _).2.preimage continuous_inl⟩
  obtain ⟨E, hc', hd', hu'⟩ := hy (fun y ↦ Sum.inr ⁻¹' N (Sum.inr y)) fun y ↦
    ⟨(hn _).1, (hn _).2.preimage continuous_inr⟩
  have hL : IsClosed ((Sum.inl : X → X ⊕ Y) '' D) := IsClosedEmbedding.inl.isClosedMap _ hc
  have hR : IsClosed ((Sum.inr : Y → X ⊕ Y) '' E) := IsClosedEmbedding.inr.isClosedMap _ hc'
  refine ⟨_, hL.union hR, (hd.image IsEmbedding.inl.isInducing).union
    (hd'.image IsEmbedding.inr.isInducing) hL hR, eq_univ_of_forall ?_⟩
  rintro (x | y)
  · obtain ⟨z, hz, hm⟩ := mem_iUnion₂.mp (hu.symm ▸ mem_univ x)
    exact mem_iUnion₂.mpr ⟨Sum.inl z, .inl (mem_image_of_mem _ hz), hm⟩
  obtain ⟨z, hz, hm⟩ := mem_iUnion₂.mp (hu'.symm ▸ mem_univ y)
  exact mem_iUnion₂.mpr ⟨Sum.inr z, .inr (mem_image_of_mem _ hz), hm⟩

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.FirstCountableNormalCwh
section _Consolidated_005

/-!
# Collectionwise Hausdorffness of first-countable normal spaces, by induction on cardinality

A set `D` in a space is *point-separated* (`IsPointSeparated D`) when its points have pairwise
disjoint open neighbourhoods. A space is collectionwise Hausdorff when every closed discrete set is
point-separated. Tall's account of the theorem that `V = L` makes every normal space of character
at most `𝔠` collectionwise Hausdorff proceeds by induction on the cardinality `κ` of the closed
discrete set, with one step for each kind of cardinal. This file carries out that induction for
first-countable normal `T₁` spaces:

* `isPointSeparated_of_countable`: countable closed discrete sets are point-separated (normality);
* `isPointSeparated_of_regular`: for regular uncountable `κ`, Fleissner's diamond for stationary
  systems at `κ` lifts point-separation from closed discrete sets of size `< κ` to size `κ`;
* `isPointSeparated_of_cof_eq_aleph0`: the same lift for `κ` of countable cofinality, in ZFC;
* `isPointSeparated_of_diamondStat`: the induction, with the step for singular cardinals of
  uncountable cofinality taken as a hypothesis;
* `IsPointSeparated.isGδ`: in a first-countable `T₁` space a point-separated set is a `G_δ`.

## References

* F. D. Tall, *Normality versus collectionwise normality*, in: *Handbook of Set-Theoretic
  Topology*, North-Holland, 1984, Chapter 15, Theorem 2.6 and Lemmas 2.7–2.10.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order

universe u

namespace TopologyByExample.FirstCountableCwh

open OrdinalCombinatorics CompactHausdorff

variable {X : Type u} [TopologicalSpace X]

/-- A set is *point-separated* if its points have pairwise disjoint open neighbourhoods. -/
def IsPointSeparated (D : Set X) : Prop :=
  ∃ U : X → Set X, (∀ x ∈ D, IsOpen (U x) ∧ x ∈ U x) ∧ D.PairwiseDisjoint U

/-- Every subset of a closed discrete set is closed. -/
theorem isClosed_of_subset_of_isDiscrete {D t : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D)
    (ht : t ⊆ D) : IsClosed t := by
  rw [← closure_subset_iff_isClosed]
  intro y hy
  have hyD : y ∈ D := hDc.closure_subset (closure_mono ht hy)
  obtain ⟨u, hu, huD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hDd y hyD
  have hyu : y ∈ u ∩ D := huD.symm ▸ mem_singleton y
  obtain ⟨z, hzu, hzt⟩ := mem_closure_iff.1 hy u hu hyu.1
  have hz : z ∈ u ∩ D := ⟨hzu, ht hzt⟩
  rw [huD, mem_singleton_iff] at hz
  exact hz ▸ hzt

/-- Every point has an open neighbourhood meeting a closed discrete set in at most one point. -/
theorem exists_isOpen_inter_subsingleton {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D)
    (x : X) : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (W ∩ D).Subsingleton := by
  by_cases hx : x ∈ D
  · obtain ⟨u, hu, hux⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hDd x hx
    have hxu : x ∈ u ∩ D := hux.symm ▸ mem_singleton x
    exact ⟨u, hu, hxu.1, hux ▸ subsingleton_singleton⟩
  · refine ⟨Dᶜ, hDc.isOpen_compl, hx, ?_⟩
    rw [compl_inter_self]
    exact subsingleton_empty

/-- A family of pairwise disjoint subsets of a closed discrete set is discrete. -/
theorem discrete_family_of_subset {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D)
    {ι : Type*} {K : ι → Set X} (hKD : ∀ i, K i ⊆ D)
    (hKdisj : Pairwise fun i j ↦ Disjoint (K i) (K j)) (x : X) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i : ι | (K i ∩ W).Nonempty}.Subsingleton := by
  obtain ⟨W, hWo, hxW, hsub⟩ := exists_isOpen_inter_subsingleton hDc hDd x
  refine ⟨W, hWo, hxW, fun i ⟨a, haK, haW⟩ j ⟨b, hbK, hbW⟩ ↦ ?_⟩
  have hab : a = b := hsub ⟨haW, hKD i haK⟩ ⟨hbW, hKD j hbK⟩
  by_contra hij
  exact disjoint_left.1 (hKdisj hij) haK (hab ▸ hbK)

/-- In a first-countable `T₁` space, a point-separated set is a `G_δ`-set. -/
theorem IsPointSeparated.isGδ [T1Space X] [FirstCountableTopology X] {D : Set X}
    (hD : IsPointSeparated D) : IsGδ D := by
  classical
  obtain ⟨U, hU, hdisj⟩ := hD
  choose B hB using fun y : X ↦ (𝓝 y).exists_antitone_basis
  let G (n : ℕ) : Set X := ⋃ x ∈ D, interior (B x n) ∩ U x
  have hGo (n : ℕ) : IsOpen (G n) :=
    isOpen_biUnion fun x hx ↦ isOpen_interior.inter (hU x hx).1
  have hEq : D = ⋂ n, G n := by
    ext y
    refine ⟨fun hy ↦ mem_iInter.2 fun n ↦ mem_biUnion hy
      ⟨mem_interior_iff_mem_nhds.2 ((hB y).mem n), (hU y hy).2⟩, fun hy ↦ ?_⟩
    have hy' : ∀ n, ∃ x ∈ D, y ∈ interior (B x n) ∩ U x := fun n ↦ by
      simpa only [G, mem_iUnion, exists_prop] using mem_iInter.1 hy n
    choose d hdD hyd using hy'
    have hconst : ∀ n, d n = d 0 := fun n ↦ by
      by_contra hne
      exact disjoint_left.1 (hdisj (hdD n) (hdD 0) hne) (hyd n).2 (hyd 0).2
    by_contra hyD
    have hne : y ≠ d 0 := fun h ↦ hyD (h ▸ hdD 0)
    obtain ⟨n, hn⟩ := (hB (d 0)).mem_iff.1 (isOpen_compl_singleton.mem_nhds hne.symm)
    have : y ∈ B (d 0) n := hconst n ▸ interior_subset (hyd n).1
    exact hn this rfl
  rw [hEq]
  exact IsGδ.iInter_of_isOpen hGo

/-- Countable closed discrete sets in a normal space are point-separated. -/
theorem isPointSeparated_of_countable [NormalSpace X] [T1Space X] {D : Set X} (hDc : IsClosed D)
    (hDd : IsDiscrete D) (hD : D.Countable) : IsPointSeparated D := by
  classical
  obtain ⟨O, hOo, hKO, hOdisj⟩ := normal_cwnClosed_countable
    (Cardinal.le_aleph0_iff_set_countable.2 hD) (K := fun d : D ↦ {(d : X)})
    (fun _ ↦ isClosed_singleton)
    (discrete_family_of_subset hDc hDd (fun d ↦ singleton_subset_iff.2 d.property)
      fun a b hab ↦ disjoint_singleton.2 fun h ↦ hab (Subtype.ext h))
  refine ⟨fun x ↦ if h : x ∈ D then O ⟨x, h⟩ else ∅, fun x hx ↦ ?_, fun x hx y hy hxy ↦ ?_⟩
  · simp only [dite_eq_left hx]
    exact ⟨hOo _, hKO ⟨x, hx⟩ (mem_singleton x)⟩
  · simp only [Function.onFun, dite_eq_left hx, dite_eq_left hy]
    exact hOdisj fun h ↦ hxy (congrArg Subtype.val h)

/-- Converts a separation indexed by the points of `D` into a separation in the sense of
`IsPointSeparated`. -/
theorem isPointSeparated_of_subtype {D : Set X} {U : D → Set X}
    (hU : ∀ x : D, IsOpen (U x) ∧ (x : X) ∈ U x) (hdisj : Pairwise fun x y ↦ Disjoint (U x) (U y)) :
    IsPointSeparated D := by
  classical
  refine ⟨fun x ↦ if h : x ∈ D then U ⟨x, h⟩ else ∅, fun x hx ↦ ?_, fun x hx y hy hxy ↦ ?_⟩
  · simp only [dite_eq_left hx]
    exact hU ⟨x, hx⟩
  · simp only [Function.onFun, dite_eq_left hx, dite_eq_left hy]
    exact hdisj fun h ↦ hxy (congrArg Subtype.val h)

/-- **Fleissner's step at a regular cardinal** (Tall, Lemma 2.7, for first-countable spaces): under
`♢` for stationary systems at a regular uncountable `κ`, if in a normal Hausdorff first-countable
space every closed discrete set of size `< κ` is point-separated, then so is every closed discrete
set of size `≤ κ`. -/
theorem isPointSeparated_of_regular {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ) [NormalSpace X] [T2Space X]
    [FirstCountableTopology X]
    (h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D')
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ κ) : IsPointSeparated D := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hD : #D ≤ #I)
  have : Infinite I := Cardinal.infinite_iff.2 (hIcard ▸ hκinf.le)
  let eN : ℕ ↪ I := Infinite.natEmbedding I
  have : Nonempty I := ⟨eN 0⟩
  let g : I → ℕ := Function.invFun eN
  have hg : Function.Surjective g := Function.invFun_surjective eN.injective
  choose B hB using fun y : X ↦ (𝓝 y).exists_antitone_basis
  let pt (β : I) (h : ∃ d : D, inj d = β) : X := (h.choose : X)
  let C (β : I) : Set X := if h : ∃ d : D, inj d = β then {pt β h} else ∅
  let N (β : I) (ξ : I) : Set X :=
    if h : ∃ d : D, inj d = β then interior (B (pt β h) (g ξ)) else ∅
  have hC_inj (d : D) : C (inj d) = {(d : X)} := by
    have h : ∃ d' : D, inj d' = inj d := ⟨d, rfl⟩
    simp only [C, h, ↓reduceDIte, pt]
    rw [inj.injective h.choose_spec]
  have hCc (β : I) : IsCompact (C β) := by
    dsimp only [C]; split_ifs
    · exact isCompact_singleton
    · exact isCompact_empty
  have hCdisj : Pairwise fun β₁ β₂ ↦ Disjoint (C β₁) (C β₂) := by
    intro β₁ β₂ hne
    dsimp only [C]
    split_ifs with h₁ h₂
    · refine disjoint_singleton.2 fun heq ↦ hne ?_
      rw [← h₁.choose_spec, ← h₂.choose_spec, Subtype.ext heq]
    all_goals simp
  have hCD (β : I) : C β ⊆ D := by
    dsimp only [C]; split_ifs with h
    · exact singleton_subset_iff.2 h.choose.property
    · exact empty_subset _
  have hCdisc := discrete_family_of_subset hDc hDd hCD hCdisj
  have hNo (β ξ : I) : IsOpen (N β ξ) := by
    dsimp only [N]; split_ifs
    · exact isOpen_interior
    · exact isOpen_empty
  have hCN (β ξ : I) : C β ⊆ N β ξ := by
    dsimp only [C, N]; split_ifs with h
    · exact singleton_subset_iff.2 (mem_interior_iff_mem_nhds.2 ((hB _).mem _))
    · exact empty_subset _
  have hNbase : ∀ (β : I) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O := by
    intro β O hO hCO
    by_cases h : ∃ d : D, inj d = β
    · have hCe : C β = {pt β h} := dite_eq_left h
      have hy : pt β h ∈ O := hCO (hCe ▸ mem_singleton _)
      obtain ⟨n, hn⟩ := (hB (pt β h)).mem_iff.1 (hO.mem_nhds hy)
      obtain ⟨ξ, rfl⟩ := hg n
      have hNe : N β ξ = interior (B (pt β h) (g ξ)) := dite_eq_left h
      exact ⟨ξ, hNe ▸ interior_subset.trans hn⟩
    · have hNe : N β (Classical.arbitrary I) = ∅ := dite_eq_right h
      exact ⟨Classical.arbitrary I, hNe ▸ empty_subset O⟩
  have h_lt' : ∀ s : Set I, #s < κ →
      ∃ P : s → Set X, (∀ β, IsOpen (P β)) ∧ (∀ β, C β.val ⊆ P β) ∧
        Pairwise fun β₁ β₂ ↦ Disjoint (P β₁) (P β₂) := by
    intro s hs
    let D' : Set X := Subtype.val '' (inj ⁻¹' s)
    have hD'D : D' ⊆ D := by rintro _ ⟨d, -, rfl⟩; exact d.property
    have hD'card : #D' < κ :=
      (Cardinal.mk_image_le.trans (Cardinal.mk_preimage_of_injective _ _ inj.injective)).trans_lt hs
    obtain ⟨U, hU, hUdisj⟩ :=
      h_lt D' (isClosed_of_subset_of_isDiscrete hDc hDd hD'D) (hDd.mono hD'D) hD'card
    have hmem (β : s) (h : ∃ d : D, inj d = β.val) : pt β.val h ∈ D' :=
      ⟨h.choose, show inj h.choose ∈ s by rw [h.choose_spec]; exact β.property, rfl⟩
    refine ⟨fun β ↦ if h : ∃ d : D, inj d = β.val then U (pt β.val h) else ∅,
      fun β ↦ ?_, fun β ↦ ?_, fun β₁ β₂ hne ↦ ?_⟩
    · dsimp only; split_ifs with h
      · exact (hU _ (hmem β h)).1
      · exact isOpen_empty
    · dsimp only [C]; split_ifs with h
      · exact singleton_subset_iff.2 (hU _ (hmem β h)).2
      · exact empty_subset _
    · dsimp only; split_ifs with h₁ h₂
      · refine hUdisj (hmem β₁ h₁) (hmem β₂ h₂) fun heq ↦ hne (Subtype.ext ?_)
        rw [← h₁.choose_spec, ← h₂.choose_spec, Subtype.ext heq]
      all_goals simp
  by_cases hSstat : ∀ p : I → I, IsStationary
      {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  · exact (cwnCompact_regular_stationary_contradiction hκinf hreg hdiam
      hCc hCdisj hCdisc hNbase hSstat).elim
  · push Not at hSstat
    obtain ⟨p, hpnot⟩ := hSstat
    obtain ⟨O, hOo, hCO, hOdisj⟩ :=
      cwnCompact_regular_nonstationary_sep hκinf h_lt' hNo hCN hpnot
    refine isPointSeparated_of_subtype (U := fun d ↦ O (inj d)) (fun d ↦ ⟨hOo _, ?_⟩)
      fun a b hab ↦ hOdisj (inj.injective.ne hab)
    exact hCO (inj d) (by rw [hC_inj]; rfl)

/-- **Countable cofinality** (Tall, Lemma 2.8, for points): if `κ` has countable cofinality and
in a normal space every closed discrete set of size `< κ` is point-separated, then so is every
closed discrete set of size `≤ κ`. -/
theorem isPointSeparated_of_cof_eq_aleph0 {κ : Cardinal.{u}} (hcof : κ.ord.cof = ℵ₀)
    [NormalSpace X]
    (h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D')
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ κ) : IsPointSeparated D := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hκinf : ℵ₀ ≤ κ := hcof ▸ Ordinal.cof_ord_le κ
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hD : #D ≤ #I)
  obtain ⟨s, hs, hscard⟩ := Order.exists_cof_eq I
  rw [Ordinal.cof_toType, hcof] at hscard
  have : Countable s := Cardinal.mk_le_aleph0_iff.1 hscard.le
  have : Nonempty s := Cardinal.mk_ne_zero_iff.1 (hscard ▸ aleph0_ne_zero)
  obtain ⟨e, he⟩ := exists_surjective_nat s
  have hex (d : D) : ∃ n, inj d ≤ (e n : I) := by
    obtain ⟨b, hbs, hb⟩ := hs (inj d)
    obtain ⟨n, hn⟩ := he ⟨b, hbs⟩
    exact ⟨n, hn ▸ hb⟩
  let lev (x : X) : ℕ := if h : x ∈ D then Nat.find (hex ⟨x, h⟩) else 0
  let Dn (n : ℕ) : Set X := {x | x ∈ D ∧ lev x = n}
  have hDnD (n : ℕ) : Dn n ⊆ D := fun _ hx ↦ hx.1
  have hDnc (n : ℕ) : IsClosed (Dn n) := isClosed_of_subset_of_isDiscrete hDc hDd (hDnD n)
  have hDndisj : Pairwise fun m n ↦ Disjoint (Dn m) (Dn n) := fun m n hmn ↦
    disjoint_left.2 fun x hxm hxn ↦ hmn (hxm.2.symm.trans hxn.2)
  have hDncard (n : ℕ) : #(Dn n) < κ := by
    have hinj : Injective fun x : Dn n ↦
        (⟨inj ⟨x.val, x.property.1⟩, by
          have h1 := Nat.find_spec (hex ⟨x.val, x.property.1⟩)
          have h2 : lev x.val = n := x.property.2
          simp only [lev, x.property.1, ↓reduceDIte] at h2
          exact h1.trans_eq (congrArg (fun m ↦ ((e m : s) : I)) h2)⟩ : Iic (e n : I)) := by
      intro x y hxy
      exact Subtype.ext (congrArg Subtype.val (inj.injective (congrArg Subtype.val hxy)) :)
    exact (Cardinal.mk_le_of_injective hinj).trans_lt (mk_Iic_ord_lt_wf hκinf _)
  obtain ⟨V, hVo, hDV, hVdisc⟩ := normal_discrete_expansion_of_countable_union (K := Dn) hDnc
    (discrete_family_of_subset hDc hDd hDnD hDndisj) (P := fun n ↦ {n})
    (iUnion_eq_univ_iff.2 fun n ↦ ⟨n, rfl⟩)
    fun n ↦ ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ subset_univ _,
      fun a b hab ↦ (hab (Subtype.ext (a.property.trans b.property.symm))).elim⟩
  have hVdisj : Pairwise fun m n ↦ Disjoint (V m) (V n) := by
    intro m n hmn
    rw [disjoint_left]
    intro x hxm hxn
    obtain ⟨W, _, hxW, hsub⟩ := hVdisc x
    exact hmn (hsub ⟨x, hxm, hxW⟩ ⟨x, hxn, hxW⟩)
  choose W hW hWdisj using fun n ↦ h_lt (Dn n) (hDnc n) (hDd.mono (hDnD n)) (hDncard n)
  refine ⟨fun x ↦ W (lev x) x ∩ V (lev x), fun x hx ↦ ?_, fun x hx y hy hxy ↦ ?_⟩
  · have hxn : x ∈ Dn (lev x) := ⟨hx, rfl⟩
    exact ⟨(hW _ x hxn).1.inter (hVo _), (hW _ x hxn).2, hDV _ hxn⟩
  · by_cases hl : lev x = lev y
    · have hxn : x ∈ Dn (lev x) := ⟨hx, rfl⟩
      have hyn : y ∈ Dn (lev x) := ⟨hy, hl.symm⟩
      have := hWdisj (lev x) hxn hyn hxy
      simp only [Function.onFun] at this ⊢
      rw [← hl]
      exact this.mono inter_subset_left inter_subset_left
    · exact (hVdisj hl).mono inter_subset_right inter_subset_right

/-- **Tall's induction** for first-countable normal `T₁` spaces: under `♢` for stationary systems,
and given the step for singular cardinals of uncountable cofinality (`hsing`), every closed
discrete set is point-separated. -/
theorem isPointSeparated_of_diamondStat (hdiam : DiamondForStationarySystemsUniv.{u})
    [NormalSpace X] [T1Space X] [FirstCountableTopology X]
    (hsing : ∀ κ : Cardinal.{u}, κ.IsSingular → ℵ₀ < κ.ord.cof →
      (∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D') →
      ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ κ → IsPointSeparated D)
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) : IsPointSeparated D := by
  suffices h : ∀ κ : Cardinal.{u}, ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ κ →
      IsPointSeparated D from h _ D hDc hDd le_rfl
  intro κ
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    intro D hDc hDd hD
    have h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D' :=
      fun D' h1 h2 h3 ↦ ih _ h3 D' h1 h2 le_rfl
    rcases le_or_gt κ ℵ₀ with hκ | hκ
    · exact isPointSeparated_of_countable hDc hDd
        (Cardinal.le_aleph0_iff_set_countable.1 (hD.trans hκ))
    rcases Cardinal.isRegular_or_isSingular hκ.le with hreg | hsg
    · exact isPointSeparated_of_regular hκ hreg (hdiam κ hκ hreg) h_lt hDc hDd hD
    · have hcof : ℵ₀ ≤ κ.ord.cof :=
        Ordinal.aleph0_le_cof_iff.2 (Ordinal.one_lt_cof_iff.2 (Cardinal.isSuccLimit_ord hκ.le))
      rcases hcof.eq_or_lt with hc | hc
      · exact isPointSeparated_of_cof_eq_aleph0 hc.symm h_lt hDc hDd hD
      · exact hsing κ hsg hc h_lt D hDc hDd hD

end TopologyByExample.FirstCountableCwh

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.FirstCountableNormalCwhSingular
section _Consolidated_006

/-!
# The singular step of Tall's induction under GCH

Let `κ` be a singular cardinal of uncountable cofinality `θ`, and suppose `2 ^ μ = μ⁺` for every
infinite cardinal `μ`. In a first-countable normal `T₁` space in which every closed discrete set of
size `< κ` is point-separated, every closed discrete set of size `κ` is point-separated
(`isPointSeparated_of_singular_of_gch`). This is Tall's Lemma 2.9 for spaces of countable
character. The proof follows Tall's outline: a *thin* neighbourhood assignment exists by a
diagonal argument against all assignments on small initial parts (this is where GCH enters), and
repeated use of thin assignments lowers the positions of the points in a well-ordered set of
levels until every point has been separated. Positions are recorded as levels in `θ`, which
replaces Tall's reorderings of `κ`.

The combinatorial core is a greedy choice of distinct representatives
(`exists_injective_mem_of_levels`).

Combining this with `FirstCountableCwh.isPointSeparated_of_diamondStat` gives
`isPointSeparated_of_diamondStat_of_gch`: under Fleissner's diamond for stationary systems and GCH
every first-countable normal `T₁` space is collectionwise Hausdorff.

## References

* F. D. Tall, *Normality versus collectionwise normality*, in: *Handbook of Set-Theoretic
  Topology*, North-Holland, 1984, Chapter 15, Lemmas 2.9, 2.11 and 2.12.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Function Order

universe u

namespace TopologyByExample.FirstCountableCwh

/-- A sum of cardinals bounded by `a` is at most the number of terms times `a`. -/
theorem sum_le_mk_mul {ι : Type u} {f : ι → Cardinal.{u}} {a : Cardinal.{u}} (h : ∀ i, f i ≤ a) :
    sum f ≤ #ι * a :=
  (sum_le_sum _ _ h).trans_eq (sum_const' _ _)

/-- Counting the elements of a sigma type whose first coordinate satisfies a predicate. -/
theorem mk_sigma_subtype_le {ι : Type u} (β : ι → Type u) (P : ι → Prop) {a : Cardinal.{u}}
    (h : ∀ i, P i → #(β i) ≤ a) : #{p : Σ i, β i // P p.1} ≤ #{i // P i} * a := by
  rw [Cardinal.mk_congr (Equiv.subtypeSigmaEquiv β P), Cardinal.mk_sigma]
  exact sum_le_mk_mul fun i ↦ h i.val i.property

/-- **Greedy distinct representatives.** If every index `t` has a level `lev t ≥ ℵ₀` with
`lev t < #(A t)`, fewer than `lev t` indices of smaller level, and at most `ν⁺` indices of each
level `ν`, then the sets `A t` have an injective choice function. -/
theorem exists_injective_mem_of_levels {T Y : Type u} (lev : T → Cardinal.{u}) (A : T → Set Y)
    (h0 : ∀ t, ℵ₀ ≤ lev t) (hA : ∀ t, lev t < #(A t))
    (hlt : ∀ t, #{t' // lev t' < lev t} ≤ lev t)
    (heq : ∀ ν, #{t' // lev t' = ν} ≤ Order.succ ν) :
    ∃ δ : T → Y, Injective δ ∧ ∀ t, δ t ∈ A t := by
  classical
  have hι : ∀ ν : Cardinal.{u}, ∃ ι : T → Ordinal.{u},
      (∀ t, lev t = ν → ι t < (Order.succ ν).ord) ∧
      ∀ t t', lev t = ν → lev t' = ν → ι t = ι t' → t = t' := by
    intro ν
    have hle : #{t' // lev t' = ν} ≤ #(Order.succ ν).ord.ToType := by
      rw [Cardinal.mk_toType, Cardinal.card_ord]; exact heq ν
    obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
    refine ⟨fun t ↦ if h : lev t = ν then (Ordinal.ToType.mk.symm (e ⟨t, h⟩) : Ordinal) else 0,
      fun t h ↦ ?_, fun t t' h h' hEq ↦ ?_⟩
    · simp only [dite_eq_left h]
      exact (Ordinal.ToType.mk.symm _).property
    · simp only [dite_eq_left h, dite_eq_left h'] at hEq
      have := e.injective (Ordinal.ToType.mk.symm.injective (Subtype.ext hEq))
      exact congrArg Subtype.val this
  choose ι hιlt hιinj using hι
  let key : T → Cardinal.{u} ×ₗ Ordinal.{u} := fun t ↦ toLex (lev t, ι (lev t) t)
  have hkey_inj : Injective key := by
    intro t t' h
    have h1 : lev t = lev t' := congrArg (fun p ↦ (ofLex p).1) h
    have h2 : ι (lev t) t = ι (lev t') t' := congrArg (fun p ↦ (ofLex p).2) h
    rw [← h1] at h2
    exact hιinj (lev t) t t' rfl h1.symm h2
  have hpred : ∀ t, #{t' // key t' < key t} < #(A t) := by
    intro t
    let ν := lev t
    have hsame : #{t' // lev t' = ν ∧ ι ν t' < ι ν t} ≤ ν := by
      have hinj : Injective fun p : {t' // lev t' = ν ∧ ι ν t' < ι ν t} ↦
          Ordinal.ToType.mk (o := ι ν t) ⟨ι ν p.val, p.property.2⟩ := by
        intro p q hpq
        have := congrArg Subtype.val (Ordinal.ToType.mk.injective hpq)
        exact Subtype.ext (hιinj ν p.val q.val p.property.1 q.property.1 this)
      refine (Cardinal.mk_le_of_injective hinj).trans ?_
      rw [Cardinal.mk_toType]
      exact Order.lt_succ_iff.1 (Cardinal.lt_ord.1 (hιlt ν t rfl))
    have hsplit : #{t' // key t' < key t} ≤
        #({t' // lev t' < ν} ⊕ {t' // lev t' = ν ∧ ι ν t' < ι ν t}) := by
      refine Cardinal.mk_le_of_injective (f := fun p ↦
        if h : lev p.val < ν then Sum.inl ⟨p.val, h⟩ else Sum.inr ⟨p.val, ?_⟩) ?_
      · have hp := p.property
        simp only [key, Prod.Lex.toLex_lt_toLex] at hp
        rcases hp with hp | ⟨hp1, hp2⟩
        · exact (h hp).elim
        · rw [hp1] at hp2
          exact ⟨hp1, hp2⟩
      · intro p q hpq
        by_cases hp : lev p.val < ν <;> by_cases hq : lev q.val < ν <;>
          simp only [hp, hq, dite_true, dite_false, reduceCtorEq, Sum.inl.injEq,
            Sum.inr.injEq] at hpq
        · exact Subtype.ext (by simpa using hpq)
        · exact Subtype.ext (by simpa using hpq)
    calc #{t' // key t' < key t}
        ≤ #({t' // lev t' < ν} ⊕ {t' // lev t' = ν ∧ ι ν t' < ι ν t}) := hsplit
      _ = #{t' // lev t' < ν} + #{t' // lev t' = ν ∧ ι ν t' < ι ν t} := Cardinal.mk_sum _ _ |>.trans
          (by simp only [Cardinal.lift_id])
      _ ≤ ν + ν := add_le_add (hlt t) hsame
      _ = ν := Cardinal.add_eq_self (h0 t)
      _ < #(A t) := hA t
  have wf : WellFounded fun a b : T ↦ key a < key b := InvImage.wf key wellFounded_lt
  have hne : ∀ t (prev : ∀ t', key t' < key t → Y),
      (A t \ range fun p : {t' // key t' < key t} ↦ prev p.val p.property).Nonempty := by
    intro t prev
    rw [sdiff_nonempty]
    intro hsub
    exact (Cardinal.mk_le_mk_of_subset hsub |>.trans Cardinal.mk_range_le).not_gt (hpred t)
  let F : ∀ t, (∀ t', key t' < key t → Y) → Y := fun t prev ↦ (hne t prev).some
  let δ : T → Y := wf.fix F
  have hδ : ∀ t, δ t = F t fun t' _ ↦ δ t' := wf.fix_eq F
  have hδmem : ∀ t, δ t ∈ A t ∧ ∀ t', key t' < key t → δ t ≠ δ t' := by
    intro t
    rw [hδ t]
    have hs := (hne t fun t' _ ↦ δ t').some_mem
    exact ⟨hs.1, fun t' ht' hEq ↦ hs.2 ⟨⟨t', ht'⟩, hEq.symm⟩⟩
  refine ⟨δ, fun t t' hEq ↦ ?_, fun t ↦ (hδmem t).1⟩
  by_contra hne'
  rcases lt_or_gt_of_ne (hkey_inj.ne hne') with h | h
  · exact (hδmem t').2 t h hEq.symm
  · exact (hδmem t).2 t' h hEq

section Thin

variable {X : Type u} [TopologicalSpace X] {Λ : Type u} [LinearOrder Λ] (N : X → ℕ → Set X)

/-- The union of the neighbourhoods `N z (f z)` of the points `z ∈ S` of level `ℓ z < ξ`. -/
def lowUnion (S : Set X) (ℓ : X → Λ) (f : X → ℕ) (ξ : Λ) : Set X :=
  ⋃ z ∈ S, ⋃ (_ : ℓ z < ξ), N z (f z)

/-- The points of `S` of level at least `ξ` lying in the closure of `lowUnion N S ℓ f ξ`. -/
def excess (S : Set X) (ℓ : X → Λ) (f : X → ℕ) (ξ : Λ) : Set X :=
  {y | y ∈ S ∧ ξ ≤ ℓ y ∧ y ∈ closure (lowUnion N S ℓ f ξ)}

/-- **Thin assignments exist** (Tall, Lemma 2.12). Let `S` be a set all of whose subsets are
closed in a normal space, with levels `ℓ` in a well-order `Λ` such that fewer than `c ζ` points lie
below each level `ζ`, where `2 ^ c ζ = (c ζ)⁺`. Then some assignment `f` of basic neighbourhoods is
thin: for every `ξ`, at most `c ξ` points of level `≥ ξ` lie in the closure of the neighbourhoods
assigned to the points below `ξ`. -/
theorem exists_thin [NormalSpace X] [WellFoundedLT Λ] (c : Λ → Cardinal.{u})
    (hNbase : ∀ x O, IsOpen O → x ∈ O → ∃ n, N x n ⊆ O)
    {S : Set X} (hScl : ∀ t ⊆ S, IsClosed t) {ℓ : X → Λ}
    (hrank : ∀ ζ, #{z | z ∈ S ∧ ℓ z < ζ} ≤ c ζ) (hc0 : ∀ ζ, ℵ₀ ≤ c ζ) (hΛ : ∀ ζ, #Λ ≤ c ζ)
    (hgch : ∀ ζ, 2 ^ c ζ = Order.succ (c ζ)) :
    ∃ f : X → ℕ, ∀ ξ, #(excess N S ℓ f ξ) ≤ c ξ := by
  classical
  let Tk (ξ : Λ) : Type u := {z : X // z ∈ S ∧ ℓ z < ξ}
  let Task : Type u := Σ ξ : Λ, (Tk ξ → ℕ)
  let Wt (t : Task) : Set X := ⋃ z : Tk t.fst, N z.val (t.snd z)
  let Et (t : Task) : Set X := {y | y ∈ S ∧ t.fst ≤ ℓ y ∧ y ∈ closure (Wt t)}
  let Big : Type u := {t : Task // c t.fst < #(Et t)}
  have hTk (ξ : Λ) : #(Tk ξ → ℕ) ≤ Order.succ (c ξ) := by
    rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_aleph0, Cardinal.lift_uzero]
    calc ℵ₀ ^ #(Tk ξ) ≤ ℵ₀ ^ c ξ := Cardinal.power_le_power_left aleph0_ne_zero (hrank ξ)
      _ = 2 ^ c ξ := Cardinal.power_eq_two_power (hc0 ξ) Cardinal.ofNat_lt_aleph0.le (hc0 ξ)
      _ = Order.succ (c ξ) := hgch ξ
  have hcount (P : Λ → Prop) (a : Cardinal.{u}) (h : ∀ ξ, P ξ → Order.succ (c ξ) ≤ a) :
      #{b : Big // P b.val.fst} ≤ #{ξ // P ξ} * a := by
    refine (Cardinal.mk_le_of_injective (f := fun b : {b : Big // P b.val.fst} ↦
      (⟨b.val.val, b.property⟩ : {t : Task // P t.fst})) fun b₁ b₂ h ↦ ?_).trans
      (mk_sigma_subtype_le _ P fun ξ hξ ↦ (hTk ξ).trans (h ξ hξ))
    have h' := Subtype.ext_iff.1 h
    exact Subtype.ext (Subtype.ext h')
  have hlt (b : Big) : #{b' : Big // c b'.val.fst < c b.val.fst} ≤ c b.val.fst :=
    (hcount (fun ξ ↦ c ξ < c b.val.fst) _ fun ξ hξ ↦ Order.succ_le_of_lt hξ).trans
      ((mul_le_mul_left (Cardinal.mk_subtype_le _ |>.trans (hΛ _)) _).trans_eq
        (Cardinal.mul_eq_self (hc0 _)))
  have heq (ν : Cardinal.{u}) : #{b' : Big // c b'.val.fst = ν} ≤ Order.succ ν := by
    refine (hcount (fun ξ ↦ c ξ = ν) _ fun ξ hξ ↦ by rw [hξ]).trans ?_
    rcases isEmpty_or_nonempty {ξ // c ξ = ν} with he | ⟨⟨ξ, hξ⟩⟩
    · simp
    · have hν : ℵ₀ ≤ Order.succ ν := (hξ ▸ hc0 ξ).trans (Order.le_succ ν)
      calc #{ξ // c ξ = ν} * Order.succ ν ≤ Order.succ ν * Order.succ ν :=
            mul_le_mul_left ((Cardinal.mk_subtype_le _).trans ((hΛ ξ).trans
              (hξ ▸ Order.le_succ ν))) _
        _ = Order.succ ν := Cardinal.mul_eq_self hν
  obtain ⟨δ, hδinj, hδmem⟩ := exists_injective_mem_of_levels (T := Big)
    (fun b ↦ c b.val.fst) (fun b ↦ Et b.val) (fun b ↦ hc0 _) (fun b ↦ b.property) hlt heq
  have hle (b : Big) : b.val.fst ≤ ℓ (δ b) := (hδmem b).2.1
  have wfℓ : WellFounded fun a b : X ↦ ℓ a < ℓ b := InvImage.wf ℓ wellFounded_lt
  let recCol (y : X) (prev : ∀ z, ℓ z < ℓ y → Bool) : Bool :=
    if h : ∃ b : Big, δ b = y then
      decide (y ∈ closure (⋃ (z : Tk h.choose.val.fst)
        (_ : prev z.val (lt_of_lt_of_le z.property.2
          ((hle h.choose).trans_eq (congrArg ℓ h.choose_spec))) = false),
        N z.val (h.choose.val.snd z)))
    else false
  let col : X → Bool := wfℓ.fix recCol
  have hcol_eq (y : X) : col y = recCol y (fun z _ ↦ col z) := wfℓ.fix_eq recCol y
  let WH (b : Big) : Set X := ⋃ (z : Tk b.val.fst) (_ : col z.val = false), N z.val (b.val.snd z)
  let WK (b : Big) : Set X := ⋃ (z : Tk b.val.fst) (_ : col z.val = true), N z.val (b.val.snd z)
  have hcolδ (b : Big) : col (δ b) = decide (δ b ∈ closure (WH b)) := by
    have hex : ∃ b', δ b' = δ b := ⟨b, rfl⟩
    have hb : hex.choose = b := hδinj hex.choose_spec
    rw [hcol_eq]
    simp only [recCol, dite_eq_left hex]
    have key : ∀ b₁ b₂ : Big, b₁ = b₂ →
        (⋃ (z : Tk b₁.val.fst) (_ : col z.val = false), N z.val (b₁.val.snd z)) = WH b₂ := by
      rintro _ _ rfl; rfl
    rw [key _ _ hb]
  have hsplit (b : Big) : Wt b.val = WH b ∪ WK b := by
    ext y
    simp only [Wt, WH, WK, mem_iUnion, mem_union, exists_prop]
    constructor
    · rintro ⟨z, hy⟩
      cases hc : col z.val
      · exact Or.inl ⟨z, hc, hy⟩
      · exact Or.inr ⟨z, hc, hy⟩
    · rintro (⟨z, _, hy⟩ | ⟨z, _, hy⟩) <;> exact ⟨z, hy⟩
  let H : Set X := {y | y ∈ S ∧ col y = false}
  let K : Set X := {y | y ∈ S ∧ col y = true}
  have hHK : Disjoint H K := disjoint_left.2 fun y hH hK ↦ Bool.false_ne_true (hH.2.symm.trans hK.2)
  obtain ⟨U, V, hUo, hVo, hHU, hKV, hUV⟩ :=
    normal_separation (hScl H fun _ h ↦ h.1) (hScl K fun _ h ↦ h.1) hHK
  let Ucol (b : Bool) : Set X := if b then V else U
  have hUcol (z : X) (hz : z ∈ S) : IsOpen (Ucol (col z)) ∧ z ∈ Ucol (col z) := by
    cases hc : col z
    · exact ⟨hUo, hHU ⟨hz, hc⟩⟩
    · exact ⟨hVo, hKV ⟨hz, hc⟩⟩
  have hfex (z : X) (hz : z ∈ S) : ∃ n, N z n ⊆ Ucol (col z) :=
    hNbase z _ (hUcol z hz).1 (hUcol z hz).2
  let f (z : X) : ℕ := if hz : z ∈ S then (hfex z hz).choose else 0
  have hf (z : X) (hz : z ∈ S) : N z (f z) ⊆ Ucol (col z) := by
    simp only [f, dite_eq_left hz]
    exact (hfex z hz).choose_spec
  refine ⟨f, fun ξ ↦ le_of_not_gt fun hξ ↦ ?_⟩
  let t : Task := ⟨ξ, fun z ↦ f z.val⟩
  have hW : Wt t = lowUnion N S ℓ f ξ := by
    ext y
    simp only [Wt, lowUnion, t, Tk, mem_iUnion, exists_prop, Subtype.exists]
    constructor
    · rintro ⟨z, ⟨hzS, hzξ⟩, hy⟩; exact ⟨z, hzS, hzξ, hy⟩
    · rintro ⟨z, hzS, hzξ, hy⟩; exact ⟨z, ⟨hzS, hzξ⟩, hy⟩
  have hE : Et t = excess N S ℓ f ξ := by simp only [Et, excess, hW]; rfl
  let b : Big := ⟨t, by rw [hE]; exact hξ⟩
  have hy : δ b ∈ Et t := hδmem b
  have hcl : δ b ∈ closure (WH b) ∪ closure (WK b) := by
    rw [← closure_union, ← hsplit b]; exact hy.2.2
  cases hc : col (δ b)
  · have hnot : δ b ∉ closure (WH b) := by
      have := hcolδ b; rw [hc] at this
      exact of_decide_eq_false this.symm
    have hK' := hcl.resolve_left hnot
    obtain ⟨w, hwU, hwK⟩ := mem_closure_iff.1 hK' U hUo (hHU ⟨hy.1, hc⟩)
    obtain ⟨z, hzc, hwz⟩ := mem_iUnion₂.1 hwK
    have hwV : w ∈ V := by
      have := hf z.val z.property.1 hwz
      simpa only [Ucol, hzc, ite_true] using this
    exact disjoint_left.1 hUV hwU hwV
  · have hH' : δ b ∈ closure (WH b) := by
      have := hcolδ b; rw [hc] at this
      exact of_decide_eq_true this.symm
    obtain ⟨w, hwV, hwH⟩ := mem_closure_iff.1 hH' V hVo (hKV ⟨hy.1, hc⟩)
    obtain ⟨z, hzc, hwz⟩ := mem_iUnion₂.1 hwH
    have hwU : w ∈ U := by
      have := hf z.val z.property.1 hwz
      simpa only [Ucol, hzc, Bool.false_eq_true, ite_false] using this
    exact disjoint_left.1 hUV hwU hwV

/-- **Lowering the levels.** Given a thin assignment `f`, the points of the excess sets
`excess N S ℓ f ξ` can be given new levels, each strictly below the old one, so that fewer than
`c ζ` of them lie below each level `ζ`. The new level of a point is chosen below the least `ξ`
whose excess set contains it, spreading the at most `c ξ ≤ Σ_{η < ξ} d η` points of that class
over the levels `η < ξ` with at most `d η` at each. -/
theorem exists_lower_levels [WellFoundedLT Λ] (c d : Λ → Cardinal.{u})
    (hc0 : ∀ ζ, ℵ₀ ≤ c ζ) (hΛ : ∀ ζ, #Λ ≤ c ζ) (hd : ∀ ξ ζ, ξ < ζ → d ξ ≤ c ζ)
    (hcap : ∀ ζ, (Iio ζ).Nonempty → c ζ ≤ sum fun ξ : Iio ζ ↦ d ξ)
    {S : Set X} {ℓ : X → Λ} {f : X → ℕ} (hthin : ∀ ξ, #(excess N S ℓ f ξ) ≤ c ξ) :
    ∃ ℓ' : X → Λ, (∀ ζ, #{z | z ∈ (⋃ ξ, excess N S ℓ f ξ) ∧ ℓ' z < ζ} ≤ c ζ) ∧
      ∀ y ∈ ⋃ ξ, excess N S ℓ f ξ, ℓ' y < ℓ y := by
  classical
  let E := excess N S ℓ f
  let Q (ξ : Λ) : Type u := (d ξ).out
  let P (ζ : Λ) : Set X := {y | y ∈ E ζ ∧ ∀ ξ, y ∈ E ξ → ζ ≤ ξ}
  have hPemb (ζ : Λ) : Nonempty (P ζ ↪ Σ ξ : Iio ζ, Q ξ) := by
    rw [← Cardinal.le_def, Cardinal.mk_sigma]
    simp only [Q, Cardinal.mk_out]
    rcases (P ζ).eq_empty_or_nonempty with h | ⟨y, hy⟩
    · rw [h]; simp
    · have hne : (Iio ζ).Nonempty := by
        obtain ⟨-, -, hcl⟩ := hy.1
        obtain ⟨w, hw⟩ := closure_nonempty_iff.1 ⟨y, hcl⟩
        simp only [lowUnion, mem_iUnion, exists_prop] at hw
        obtain ⟨z, -, hz, -⟩ := hw
        exact ⟨ℓ z, hz⟩
      exact (Cardinal.mk_le_mk_of_subset (show P ζ ⊆ E ζ from fun y hy ↦ hy.1)).trans
        ((hthin ζ).trans (hcap ζ hne))
  let emb (ζ : Λ) : P ζ ↪ Σ ξ : Iio ζ, Q ξ := (hPemb ζ).some
  have hzetaP (y : X) (h : ∃ ξ, y ∈ E ξ) : y ∈ P (WellFoundedLT.min {ξ : Λ | y ∈ E ξ} h) :=
    ⟨wellFounded_lt.min_mem {ξ : Λ | y ∈ E ξ} h,
      fun _ hξ ↦ WellFoundedLT.min_le (s := {ξ : Λ | y ∈ E ξ}) hξ⟩
  let ℓ' (y : X) : Λ :=
    if h : ∃ ξ, y ∈ E ξ then (emb _ ⟨y, hzetaP y h⟩).fst.val else ℓ y
  have hℓ' (ζ : Λ) (y : X) (hy : y ∈ P ζ) : ℓ' y = (emb ζ ⟨y, hy⟩).fst.val := by
    have h : ∃ ξ, y ∈ E ξ := ⟨ζ, hy.1⟩
    have hz : WellFoundedLT.min {ξ : Λ | y ∈ E ξ} h = ζ :=
      le_antisymm (WellFoundedLT.min_le (s := {ξ : Λ | y ∈ E ξ}) hy.1)
        (hy.2 _ (wellFounded_lt.min_mem {ξ : Λ | y ∈ E ξ} h))
    have key : ∀ (ζ₁ ζ₂ : Λ) (_ : ζ₁ = ζ₂) (p₁ : y ∈ P ζ₁) (p₂ : y ∈ P ζ₂),
        (emb ζ₁ ⟨y, p₁⟩).fst.val = (emb ζ₂ ⟨y, p₂⟩).fst.val := by
      rintro _ _ rfl _ _; rfl
    simp only [ℓ', dite_eq_left h]
    exact key _ _ hz _ _
  refine ⟨ℓ', fun ζ ↦ ?_, fun y hy ↦ ?_⟩
  · have hsub : {z | z ∈ (⋃ ξ, E ξ) ∧ ℓ' z < ζ} ⊆ ⋃ ζ' : Λ, {z | z ∈ P ζ' ∧ ℓ' z < ζ} := by
      rintro z ⟨hz, hzζ⟩
      have h : ∃ ξ, z ∈ E ξ := mem_iUnion.1 hz
      exact mem_iUnion.2 ⟨_, hzetaP z h, hzζ⟩
    have hpiece (ζ' : Λ) : #{z | z ∈ P ζ' ∧ ℓ' z < ζ} ≤ #Λ * c ζ := by
      have hinj : Injective fun z : {z | z ∈ P ζ' ∧ ℓ' z < ζ} ↦
          (⟨emb ζ' ⟨z.val, z.property.1⟩, by
            rw [← hℓ' ζ' z.val z.property.1]; exact z.property.2⟩ :
            {p : Σ ξ : Iio ζ', Q ξ // p.fst.val < ζ}) := by
        intro z₁ z₂ h
        have h' := (emb ζ').injective (Subtype.ext_iff.1 h)
        have h'' := Subtype.ext_iff.1 h'
        exact Subtype.ext h''
      refine (Cardinal.mk_le_of_injective hinj).trans ?_
      refine (mk_sigma_subtype_le (fun ξ : Iio ζ' ↦ Q ξ) (fun ξ ↦ ξ.val < ζ)
        fun ξ hξ ↦ by simp only [Q, Cardinal.mk_out]; exact hd _ _ hξ).trans ?_
      exact mul_le_mul_left ((Cardinal.mk_subtype_le _).trans (Cardinal.mk_set_le _)) _
    calc #{z | z ∈ (⋃ ξ, E ξ) ∧ ℓ' z < ζ}
        ≤ #(⋃ ζ' : Λ, {z | z ∈ P ζ' ∧ ℓ' z < ζ}) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ sum fun ζ' : Λ ↦ #{z | z ∈ P ζ' ∧ ℓ' z < ζ} := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ #Λ * (#Λ * c ζ) := sum_le_mk_mul hpiece
      _ ≤ c ζ * (c ζ * c ζ) := mul_le_mul' (hΛ ζ) (mul_le_mul_left (hΛ ζ) _)
      _ = c ζ := by rw [Cardinal.mul_eq_self (hc0 ζ), Cardinal.mul_eq_self (hc0 ζ)]
  · have h : ∃ ξ, y ∈ E ξ := mem_iUnion.1 hy
    have hP := hzetaP y h
    rw [hℓ' _ y hP]
    exact lt_of_lt_of_le (emb _ ⟨y, hP⟩).fst.property hP.1.2.1

end Thin

section Singular

variable {X : Type u} [TopologicalSpace X]

/-- **Tall's Lemma 2.9** for first-countable spaces: let `κ` be singular of uncountable cofinality
and assume `2 ^ μ = μ⁺` for all infinite `μ`. In a first-countable normal space in which all
closed discrete sets of size `< κ` are point-separated, every closed discrete set of size `≤ κ` is
point-separated. -/
theorem isPointSeparated_of_singular_of_gch
    (hgch : ∀ μ : Cardinal.{u}, ℵ₀ ≤ μ → 2 ^ μ = Order.succ μ)
    {κ : Cardinal.{u}} (hsg : κ.IsSingular) (hcof : ℵ₀ < κ.ord.cof)
    [NormalSpace X] [FirstCountableTopology X]
    (h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D')
    {Y : Set X} (hYc : IsClosed Y) (hYd : IsDiscrete Y) (hY : #Y ≤ κ) : IsPointSeparated Y := by
  classical
  -- Levels: the well-order `Λ` of type `θ = cf κ`, and the cardinals `c ζ`.
  let θ : Cardinal.{u} := κ.ord.cof
  let Λ : Type u := θ.ord.ToType
  have hΛcard : #Λ = θ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hθκ : θ < κ := hsg.cof_ord_lt
  have : NoMaxOrder Λ := CompactHausdorff.noMaxOrder_ord_toType_wf hcof.le
  have : Nonempty Λ := Cardinal.mk_ne_zero_iff.1 (hΛcard ▸ (aleph0_pos.trans hcof).ne')
  let I : Type u := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨s, hs, hscard⟩ := Order.exists_cof_eq I
  rw [Ordinal.cof_toType] at hscard
  obtain ⟨eΛ⟩ : Nonempty (Λ ≃ s) := Cardinal.eq.1 (hΛcard.trans hscard.symm)
  let g (ξ : Λ) : I := (eΛ ξ).val
  let m (ξ : Λ) : Cardinal.{u} := #(Iic (g ξ))
  have hm (ξ : Λ) : m ξ < κ := CompactHausdorff.mk_Iic_ord_lt_wf hsg.aleph0_le _
  let c (ζ : Λ) : Cardinal.{u} := θ ⊔ ⨆ ξ : Iio ζ, m ξ
  let d (ξ : Λ) : Cardinal.{u} := θ ⊔ m ξ
  have hc0 (ζ : Λ) : ℵ₀ ≤ c ζ := hcof.le.trans le_sup_left
  have hΛ (ζ : Λ) : #Λ ≤ c ζ := hΛcard.le.trans le_sup_left
  have hbdd (ζ : Λ) : BddAbove (range fun ξ : Iio ζ ↦ m ξ) :=
    Cardinal.bddAbove_of_small
  have hmc (ξ ζ : Λ) (h : ξ < ζ) : m ξ ≤ c ζ :=
    (le_ciSup (hbdd ζ) ⟨ξ, h⟩).trans le_sup_right
  have hd (ξ ζ : Λ) (h : ξ < ζ) : d ξ ≤ c ζ := sup_le le_sup_left (hmc ξ ζ h)
  have hcap (ζ : Λ) (hne : (Iio ζ).Nonempty) : c ζ ≤ sum fun ξ : Iio ζ ↦ d ξ := by
    obtain ⟨ξ₀, hξ₀⟩ := hne
    refine sup_le ((le_sup_left : θ ≤ d ξ₀).trans
      (Cardinal.le_sum (fun ξ : Iio ζ ↦ d ξ) ⟨ξ₀, hξ₀⟩)) ?_
    exact ciSup_le' fun ξ ↦ (le_sup_right : m ξ ≤ d ξ).trans (Cardinal.le_sum _ ξ)
  have hgch' (ζ : Λ) : 2 ^ c ζ = Order.succ (c ζ) := hgch _ (hc0 ζ)
  have hblock (ξ : Λ) : ∃ ζ, ξ < ζ ∧ c ζ < κ := by
    obtain ⟨ζ, hζ⟩ := exists_gt ξ
    refine ⟨ζ, hζ, sup_lt_iff.2 ⟨hθκ, ?_⟩⟩
    exact Cardinal.iSup_lt_of_lt_cof_ord (CompactHausdorff.mk_Iio_ord_lt_wf ζ) fun ξ ↦ hm ξ
  -- Neighbourhood bases.
  choose B hB using fun y : X ↦ (𝓝 y).exists_antitone_basis
  let N (x : X) (n : ℕ) : Set X := interior (B x n)
  have hNo (x : X) (n : ℕ) : IsOpen (N x n) := isOpen_interior
  have hNmem (x : X) (n : ℕ) : x ∈ N x n := mem_interior_iff_mem_nhds.2 ((hB x).mem n)
  have hNbase (x : X) (O : Set X) (hO : IsOpen O) (hx : x ∈ O) : ∃ n, N x n ⊆ O := by
    obtain ⟨n, hn⟩ := (hB x).mem_iff.1 (hO.mem_nhds hx)
    exact ⟨n, interior_subset.trans hn⟩
  have hScl (t : Set X) (ht : t ⊆ Y) : IsClosed t := isClosed_of_subset_of_isDiscrete hYc hYd ht
  -- The starting levels.
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hY : #Y ≤ #I)
  have hex0 (y : Y) : ∃ ξ, inj y ≤ g ξ := by
    obtain ⟨b, hb, hle⟩ := hs (inj y)
    exact ⟨eΛ.symm ⟨b, hb⟩, by simpa [g] using hle⟩
  let ℓ0 (y : X) : Λ := if h : y ∈ Y then WellFoundedLT.min {ξ | inj ⟨y, h⟩ ≤ g ξ} (hex0 ⟨y, h⟩)
    else Classical.arbitrary Λ
  have hrank0 (ζ : Λ) : #{z | z ∈ Y ∧ ℓ0 z < ζ} ≤ c ζ := by
    have hsub : {z | z ∈ Y ∧ ℓ0 z < ζ} ⊆
        ⋃ ξ : Iio ζ, Subtype.val '' {y : Y | inj y ≤ g ξ} := by
      rintro z ⟨hz, hzζ⟩
      have hmin := wellFounded_lt.min_mem {ξ | inj ⟨z, hz⟩ ≤ g ξ} (hex0 ⟨z, hz⟩)
      simp only [ℓ0, dite_eq_left hz] at hzζ
      exact mem_iUnion.2 ⟨⟨_, hzζ⟩, ⟨z, hz⟩, hmin, rfl⟩
    have hpiece (ξ : Iio ζ) : #(Subtype.val '' {y : Y | inj y ≤ g ξ}) ≤ c ζ := by
      refine Cardinal.mk_image_le.trans ?_
      refine (Cardinal.mk_le_of_injective (f := fun y : {y : Y | inj y ≤ g ξ} ↦
        (⟨inj y.val, y.property⟩ : Iic (g ξ))) fun y₁ y₂ h ↦ ?_).trans (hmc _ _ ξ.property)
      have h' := Subtype.ext_iff.1 h
      exact Subtype.ext (inj.injective h')
    calc #{z | z ∈ Y ∧ ℓ0 z < ζ} ≤ #(⋃ ξ : Iio ζ, Subtype.val '' {y : Y | inj y ≤ g ξ}) :=
          Cardinal.mk_le_mk_of_subset hsub
      _ ≤ sum fun ξ : Iio ζ ↦ #(Subtype.val '' {y : Y | inj y ≤ g ξ}) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ #(Iio ζ) * c ζ := sum_le_mk_mul hpiece
      _ ≤ c ζ * c ζ := mul_le_mul_left ((Cardinal.mk_set_le _).trans (hΛ ζ)) _
      _ = c ζ := Cardinal.mul_eq_self (hc0 ζ)
  -- The stages.
  let Stage : Type u := {p : Set X × (X → Λ) // p.1 ⊆ Y ∧ ∀ ζ, #{z | z ∈ p.1 ∧ p.2 z < ζ} ≤ c ζ}
  have hthin (p : Stage) := exists_thin N c hNbase (fun t ht ↦ hScl t (ht.trans p.property.1))
    p.property.2 hc0 hΛ hgch'
  let fS (p : Stage) : X → ℕ := (hthin p).choose
  have hlow (p : Stage) := exists_lower_levels N c d hc0 hΛ hd hcap (hthin p).choose_spec
  let next (p : Stage) : Stage :=
    ⟨(⋃ ξ, excess N p.val.1 p.val.2 (fS p) ξ, (hlow p).choose),
      (iUnion_subset fun ξ ↦ show excess N p.val.1 p.val.2 (fS p) ξ ⊆ p.val.1 from
        fun _ hy ↦ hy.1).trans p.property.1, (hlow p).choose_spec.1⟩
  let st (i : ℕ) : Stage := next^[i] ⟨(Y, ℓ0), subset_rfl, hrank0⟩
  let S (i : ℕ) : Set X := (st i).val.1
  let ℓ (i : ℕ) : X → Λ := (st i).val.2
  let f (i : ℕ) : X → ℕ := fS (st i)
  have hstsucc (i : ℕ) : st (i + 1) = next (st i) := Function.iterate_succ_apply' next i _
  have hSsucc (i : ℕ) : S (i + 1) = ⋃ ξ, excess N (S i) (ℓ i) (f i) ξ := by
    simp only [S, hstsucc]; rfl
  have hℓsucc (i : ℕ) (y : X) (hy : y ∈ S (i + 1)) : ℓ (i + 1) y < ℓ i y := by
    have h := (hlow (st i)).choose_spec.2 y (by rw [← hSsucc]; exact hy)
    simpa only [ℓ, hstsucc] using h
  have hSsub (i : ℕ) : S (i + 1) ⊆ S i := by
    rw [hSsucc]; exact iUnion_subset fun ξ y hy ↦ hy.1
  have hS0 : S 0 = Y := rfl
  have hSY (i : ℕ) : S i ⊆ Y := (st i).property.1
  have hthin_i (i : ℕ) (ξ : Λ) : #(excess N (S i) (ℓ i) (f i) ξ) ≤ c ξ :=
    (hthin (st i)).choose_spec ξ
  have hrank_i (i : ℕ) (ζ : Λ) : #{z | z ∈ S i ∧ ℓ i z < ζ} ≤ c ζ := (st i).property.2 ζ
  -- Every point leaves the stages.
  have hleave (y : X) : ∃ i, y ∉ S (i + 1) := by
    by_contra hall
    push Not at hall
    have hmem (i : ℕ) : y ∈ S i := by
      cases i with
      | zero => exact hSsub 0 (hall 0)
      | succ i => exact hall i
    let A : Set Λ := range fun i ↦ ℓ i y
    obtain ⟨i, hi⟩ := wellFounded_lt.min_mem A ⟨_, 0, rfl⟩
    exact wellFounded_lt.not_lt_min A ⟨i + 1, rfl⟩
      (lt_of_lt_of_eq (hℓsucc i y (hall i)) hi)
  let lev (y : X) : ℕ := Nat.find (hleave y)
  have hlevS (y : X) (hy : y ∈ Y) : y ∈ S (lev y) := by
    rcases hk : lev y with _ | k
    · exact hy
    · have := Nat.find_min (hleave y) (show k < lev y by omega)
      exact not_not.1 this
  have hlevnot (y : X) : y ∉ S (lev y + 1) := Nat.find_spec (hleave y)
  -- The pieces `{lev = i}`, separated from one another by normality.
  let Dn (i : ℕ) : Set X := {y | y ∈ Y ∧ lev y = i}
  have hDnY (i : ℕ) : Dn i ⊆ Y := fun _ hy ↦ hy.1
  have hDndisj : Pairwise fun i j ↦ Disjoint (Dn i) (Dn j) := fun i j hij ↦
    disjoint_left.2 fun y hi hj ↦ hij (hi.2.symm.trans hj.2)
  obtain ⟨V, hVo, hDV, hVdisc⟩ :=
    CompactHausdorff.normal_discrete_expansion_of_countable_union (K := Dn)
    (fun i ↦ hScl _ (hDnY i)) (discrete_family_of_subset hYc hYd hDnY hDndisj)
    (P := fun n ↦ {n}) (iUnion_eq_univ_iff.2 fun n ↦ ⟨n, rfl⟩)
    fun n ↦ ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ subset_univ _,
      fun a b hab ↦ (hab (Subtype.ext (a.property.trans b.property.symm))).elim⟩
  have hVdisj : Pairwise fun m n ↦ Disjoint (V m) (V n) := by
    intro m n hmn
    rw [disjoint_left]
    intro x hxm hxn
    obtain ⟨W, _, hxW, hsub⟩ := hVdisc x
    exact hmn (hsub ⟨x, hxm, hxW⟩ ⟨x, hxn, hxW⟩)
  -- Each point avoids the closure of the neighbourhoods of the lower levels of its piece.
  have hnotcl (y : X) (hy : y ∈ Y) :
      y ∉ closure (lowUnion N (S (lev y)) (ℓ (lev y)) (f (lev y)) (ℓ (lev y) y)) := by
    intro hcl
    apply hlevnot y
    rw [hSsucc]
    exact mem_iUnion.2 ⟨ℓ (lev y) y, hlevS y hy, le_rfl, hcl⟩
  have hnsel (y : X) (hy : y ∈ Y) : ∃ n, N y n ⊆
      (closure (lowUnion N (S (lev y)) (ℓ (lev y)) (f (lev y)) (ℓ (lev y) y)))ᶜ :=
    hNbase y _ isClosed_closure.isOpen_compl (hnotcl y hy)
  let nsel (y : X) : ℕ := if hy : y ∈ Y then (hnsel y hy).choose else 0
  have hnsel' (y : X) (hy : y ∈ Y) : N y (nsel y) ⊆
      (closure (lowUnion N (S (lev y)) (ℓ (lev y)) (f (lev y)) (ℓ (lev y) y)))ᶜ := by
    simp only [nsel, dite_eq_left hy]; exact (hnsel y hy).choose_spec
  -- The blocks, separated by the induction hypothesis.
  let Blk (i : ℕ) (ξ : Λ) : Set X := {y | y ∈ Y ∧ lev y = i ∧ ℓ i y = ξ}
  have hBlkY (i : ℕ) (ξ : Λ) : Blk i ξ ⊆ Y := fun _ hy ↦ hy.1
  have hBlk (i : ℕ) (ξ : Λ) : IsPointSeparated (Blk i ξ) := by
    obtain ⟨ζ, hξζ, hζκ⟩ := hblock ξ
    refine h_lt _ (hScl _ (hBlkY i ξ)) (hYd.mono (hBlkY i ξ)) ?_
    refine lt_of_le_of_lt (Cardinal.mk_le_mk_of_subset ?_) ((hrank_i i ζ).trans_lt hζκ)
    rintro y ⟨hy, hlev, hℓ⟩
    exact ⟨hlev ▸ hlevS y hy, hℓ ▸ hξζ⟩
  choose sep hsep hsepdisj using hBlk
  refine ⟨fun y ↦ N y (f (lev y) y) ∩ N y (nsel y) ∩ sep (lev y) (ℓ (lev y) y) y ∩ V (lev y),
    fun y hy ↦ ?_, fun y hy y' hy' hne ↦ ?_⟩
  · have hyB : y ∈ Blk (lev y) (ℓ (lev y) y) := ⟨hy, rfl, rfl⟩
    exact ⟨(((hNo _ _).inter (hNo _ _)).inter (hsep _ _ y hyB).1).inter (hVo _),
      ⟨⟨hNmem _ _, hNmem _ _⟩, (hsep _ _ y hyB).2⟩, hDV _ ⟨hy, rfl⟩⟩
  · simp only [Function.onFun]
    by_cases hl : lev y = lev y'
    · -- The same piece: compare the levels.
      have hcross : ∀ a ∈ Y, ∀ b ∈ Y, lev a = lev b → ℓ (lev a) a < ℓ (lev a) b →
          Disjoint (N a (f (lev a) a)) (N b (nsel b)) := by
        intro a ha b hb hab hlt
        have hsub : N a (f (lev a) a) ⊆
            closure (lowUnion N (S (lev b)) (ℓ (lev b)) (f (lev b)) (ℓ (lev b) b)) := by
          rw [← hab]
          refine subset_closure.trans' ?_
          exact subset_iUnion₂_of_subset a (hlevS a ha) (subset_iUnion_of_subset hlt subset_rfl)
        exact disjoint_left.2 fun x hxa hxb ↦ hnsel' b hb hxb (hsub hxa)
      rcases lt_trichotomy (ℓ (lev y) y) (ℓ (lev y) y') with hlt | heq | hgt
      · exact (hcross y hy y' hy' hl hlt).mono
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_left))
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_right))
      · have hyB : y ∈ Blk (lev y) (ℓ (lev y) y) := ⟨hy, rfl, rfl⟩
        have hyB' : y' ∈ Blk (lev y) (ℓ (lev y) y) := ⟨hy', hl.symm, heq.symm⟩
        have hdisj := hsepdisj _ _ hyB hyB' hne
        simp only [Function.onFun] at hdisj
        have hrw : sep (lev y') (ℓ (lev y') y') y' = sep (lev y) (ℓ (lev y) y) y' := by
          rw [← hl, ← heq]
        rw [hrw]
        exact hdisj.mono (inter_subset_left.trans inter_subset_right)
          (inter_subset_left.trans inter_subset_right)
      · have hgt' : ℓ (lev y') y' < ℓ (lev y') y := by rw [← hl]; exact hgt
        exact (hcross y' hy' y hy hl.symm hgt').symm.mono
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_right))
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_left))
    · exact (hVdisj hl).mono inter_subset_right inter_subset_right

/-- **Tall's theorem for first-countable spaces**: under Fleissner's diamond for stationary systems
and GCH, every closed discrete set in a first-countable normal `T₁` space is point-separated, that
is, such spaces are collectionwise Hausdorff. -/
theorem isPointSeparated_of_diamondStat_of_gch
    (hdiam : OrdinalCombinatorics.DiamondForStationarySystemsUniv.{u}) (hgch : Cardinals.GCH.{u})
    [NormalSpace X] [T1Space X] [FirstCountableTopology X]
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) : IsPointSeparated D :=
  isPointSeparated_of_diamondStat hdiam
    (fun _ hsg hcof h_lt _ hYc hYd hY ↦
      isPointSeparated_of_singular_of_gch hgch hsg hcof h_lt hYc hYd hY) hDc hDd

end Singular

end TopologyByExample.FirstCountableCwh

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
section _Consolidated_007

/-!
# Generalized ordered spaces, semimetrizable spaces and Dieudonné completeness

* A generalized ordered space is monotonically normal.  The operator takes, for a point `x` and an
  open set `U`, the open interval around `x` whose endpoints are the least points, for a fixed well
  ordering of the underlying set, of the right and of the left room of `x` in `U`.
* Semimetrizable spaces are subparacompact.
* A countably compact Dieudonné complete space is compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter

namespace TopologyByExample.SatV2

universe u

section GO

variable {X : Type u} [TopologicalSpace X] [LinearOrder X]

/-- The points strictly to the right of `x` that can be reached from `x` inside `U`. -/
def rightRoom (x : X) (U : Set X) : Set X := {z | x < z ∧ Icc x z ⊆ U}

/-- The points strictly to the left of `x` that can be reached from `x` inside `U`. -/
def leftRoom (x : X) (U : Set X) : Set X := {z | z < x ∧ Icc z x ⊆ U}

/-- The least element of a set for the fixed well ordering of the underlying type. -/
def wleast (S : Set X) : Set X :=
  {k | k ∈ S ∧ ∀ t ∈ S, t ≠ k → WellOrderingRel k t}

omit [TopologicalSpace X] [LinearOrder X] in
theorem exists_wleast {S : Set X} (hS : S.Nonempty) : ∃ k, k ∈ wleast S := by
  obtain ⟨a, ha, hmin⟩ := (WellOrderingRel.isWellOrder (α := X)).wf.has_min S hS
  refine ⟨a, ha, fun t ht hne ↦ ?_⟩
  rcases trichotomous_of WellOrderingRel a t with h | h | h
  · exact h
  · exact absurd h.symm hne
  · exact absurd h (hmin t ht)

/-- The monotone normality operator of a generalized ordered space. -/
def goOp (x : X) (U : Set X) : Set X :=
  {z | z ∈ insert x (rightRoom x U) ∧ ∀ k ∈ wleast (rightRoom x U), z < k} ∪
  {z | z ∈ insert x (leftRoom x U) ∧ ∀ k ∈ wleast (leftRoom x U), k < z}

omit [TopologicalSpace X] in
theorem mem_goOp_self (x : X) (U : Set X) : x ∈ goOp x U := by
  refine Or.inl ⟨mem_insert _ _, fun k hk ↦ ?_⟩
  exact hk.1.1

omit [TopologicalSpace X] in
theorem goOp_subset {x : X} {U : Set X} (hx : x ∈ U) : goOp x U ⊆ U := by
  rintro z (⟨hz | hz, -⟩ | ⟨hz | hz, -⟩)
  · exact hz ▸ hx
  · exact hz.2 ⟨hz.1.le, le_rfl⟩
  · exact hz ▸ hx
  · exact hz.2 ⟨le_rfl, hz.1.le⟩

variable [T1Space X]
  (hconv : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U)

include hconv in
/-- Open rays are open in a generalized ordered space. -/
theorem isOpen_Ioi' (a : X) : IsOpen (Ioi a) := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨V, hV, hVc, hVs⟩ := hconv x {a}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_gt hx))
  refine mem_of_superset hV fun v hv ↦ ?_
  by_contra hva
  have hle : v ≤ a := not_lt.mp hva
  exact hVs (hVc.out hv (mem_of_mem_nhds hV) ⟨hle, hx.le⟩) rfl

include hconv in
/-- Open rays are open in a generalized ordered space. -/
theorem isOpen_Iio' (a : X) : IsOpen (Iio a) := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨V, hV, hVc, hVs⟩ := hconv x {a}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_lt hx))
  refine mem_of_superset hV fun v hv ↦ ?_
  by_contra hva
  have hle : a ≤ v := not_lt.mp hva
  exact hVs (hVc.out (mem_of_mem_nhds hV) hv ⟨hx.le, hle⟩) rfl

omit [TopologicalSpace X] [LinearOrder X] in
theorem wleast_subsingleton (S : Set X) : (wleast S).Subsingleton := by
  intro a ha b hb
  by_contra hne
  exact asymm (r := WellOrderingRel) (ha.2 b hb.1 (Ne.symm hne)) (hb.2 a ha.1 hne)

include hconv in
/-- The operator takes open values. -/
theorem isOpen_goOp {x : X} {U : Set X} (hx : x ∈ U) (hU : IsOpen U) : IsOpen (goOp x U) := by
  refine isOpen_iff_mem_nhds.mpr fun w hw ↦ ?_
  rcases lt_trichotomy w x with hwx | rfl | hwx
  · -- `w` lies left of `x`, in the left clause
    have hwQ : w ∈ leftRoom x U := by
      rcases hw with ⟨⟨h | h, -⟩⟩ | ⟨h | h, -⟩
      · exact absurd h hwx.ne
      · exact absurd h.1 hwx.not_gt
      · exact absurd h hwx.ne
      · exact h
    obtain ⟨k, hk⟩ := exists_wleast (S := leftRoom x U) ⟨w, hwQ⟩
    have hkw : k < w := by
      rcases hw with ⟨⟨h | h, -⟩⟩ | ⟨-, h⟩
      · exact absurd h hwx.ne
      · exact absurd h.1 hwx.not_gt
      · exact h k hk
    have hopen : IsOpen (Ioo k x) := (isOpen_Ioi' hconv k).inter (isOpen_Iio' hconv x)
    refine mem_of_superset (hopen.mem_nhds ⟨hkw, hwx⟩) fun t ht ↦ ?_
    refine Or.inr ⟨Or.inr ?_, fun k' hk' ↦ ?_⟩
    · exact ⟨ht.2, fun v hv ↦ hk.1.2 ⟨ht.1.le.trans hv.1, hv.2⟩⟩
    · rw [wleast_subsingleton _ hk' hk]
      exact ht.1
  · -- the point itself
    obtain ⟨V, hV, hVc, hVU⟩ := hconv w U (hU.mem_nhds hx)
    have hwV : w ∈ V := mem_of_mem_nhds hV
    have hfinP := (wleast_subsingleton (rightRoom w U)).finite
    have hfinQ := (wleast_subsingleton (leftRoom w U)).finite
    have hN : V ∩ (⋂ k ∈ wleast (rightRoom w U), Iio k) ∩ (⋂ k ∈ wleast (leftRoom w U), Ioi k) ∈
        𝓝 w := by
      refine inter_mem (inter_mem hV ?_) ?_
      · refine (Filter.biInter_mem hfinP).mpr fun k hk ↦ ?_
        exact (isOpen_Iio' hconv k).mem_nhds hk.1.1
      · refine (Filter.biInter_mem hfinQ).mpr fun k hk ↦ ?_
        exact (isOpen_Ioi' hconv k).mem_nhds hk.1.1
    refine mem_of_superset hN fun z ⟨⟨hzV, hzP⟩, hzQ⟩ ↦ ?_
    rcases lt_trichotomy z w with hzw | rfl | hzw
    · refine Or.inr ⟨Or.inr ⟨hzw, fun v hv ↦ hVU (hVc.out hzV hwV hv)⟩, fun k hk ↦ ?_⟩
      exact mem_iInter₂.mp hzQ k hk
    · exact mem_goOp_self _ _
    · refine Or.inl ⟨Or.inr ⟨hzw, fun v hv ↦ hVU (hVc.out hwV hzV hv)⟩, fun k hk ↦ ?_⟩
      exact mem_iInter₂.mp hzP k hk
  · -- `w` lies right of `x`, in the right clause
    have hwP : w ∈ rightRoom x U := by
      rcases hw with ⟨h | h, -⟩ | ⟨⟨h | h, -⟩⟩
      · exact absurd h hwx.ne'
      · exact h
      · exact absurd h hwx.ne'
      · exact absurd h.1 hwx.not_gt
    obtain ⟨k, hk⟩ := exists_wleast (S := rightRoom x U) ⟨w, hwP⟩
    have hkw : w < k := by
      rcases hw with ⟨-, h⟩ | ⟨⟨h | h, -⟩⟩
      · exact h k hk
      · exact absurd h hwx.ne'
      · exact absurd h.1 hwx.not_gt
    have hopen : IsOpen (Ioo x k) := (isOpen_Ioi' hconv x).inter (isOpen_Iio' hconv k)
    refine mem_of_superset (hopen.mem_nhds ⟨hwx, hkw⟩) fun t ht ↦ ?_
    refine Or.inl ⟨Or.inr ?_, fun k' hk' ↦ ?_⟩
    · exact ⟨ht.1, fun v hv ↦ hk.1.2 ⟨hv.1, hv.2.trans ht.2.le⟩⟩
    · rw [wleast_subsingleton _ hk' hk]
      exact ht.2

omit [TopologicalSpace X] in
/-- The cross property of the operator, for a pair of points in increasing order. -/
theorem goOp_cross {x y z : X} {U V : Set X} (hxy : x < y) (h1 : z ∈ goOp x U)
    (h2 : z ∈ goOp y V) : x ∈ V ∨ y ∈ U := by
  rcases le_or_gt z x with hzx | hxz
  · -- `z` is left of `x`, so it lies in the left clause of `y`
    left
    rcases h2 with ⟨⟨h | h, -⟩⟩ | ⟨⟨h | h, -⟩⟩
    · exact absurd (h ▸ hzx.trans_lt hxy) (lt_irrefl _)
    · exact absurd (hzx.trans_lt hxy) h.1.not_gt
    · exact absurd (h ▸ hzx.trans_lt hxy) (lt_irrefl _)
    · exact h.2 ⟨hzx, hxy.le⟩
  · -- `z` is right of `x`, so it lies in the right clause of `x`
    obtain ⟨hzP, hk1⟩ : z ∈ rightRoom x U ∧ ∀ k ∈ wleast (rightRoom x U), z < k := by
      rcases h1 with ⟨⟨h | h, hk⟩⟩ | ⟨⟨h | h, -⟩⟩
      · exact absurd h hxz.ne'
      · exact ⟨h, hk⟩
      · exact absurd h hxz.ne'
      · exact absurd h.1 hxz.not_gt
    rcases le_or_gt y z with hyz | hzy
    · right
      exact hzP.2 ⟨hxy.le, hyz⟩
    · obtain ⟨hzQ, hk2⟩ : z ∈ leftRoom y V ∧ ∀ k ∈ wleast (leftRoom y V), k < z := by
        rcases h2 with ⟨⟨h | h, -⟩⟩ | ⟨⟨h | h, hk⟩⟩
        · exact absurd h hzy.ne
        · exact absurd h.1 hzy.not_gt
        · exact absurd h hzy.ne
        · exact ⟨h, hk⟩
      by_contra hcon
      push Not at hcon
      obtain ⟨hxV, hyU⟩ := hcon
      obtain ⟨κ, hκ⟩ := exists_wleast (S := rightRoom x U) ⟨z, hzP⟩
      obtain ⟨l, hl⟩ := exists_wleast (S := leftRoom y V) ⟨z, hzQ⟩
      have hzκ : z < κ := hk1 κ hκ
      have hlz : l < z := hk2 l hl
      have hxl : x < l := by
        by_contra hle
        exact hxV (hl.1.2 ⟨not_lt.mp hle, hxy.le⟩)
      have hκy : κ < y := by
        by_contra hle
        exact hyU (hκ.1.2 ⟨hxy.le, not_lt.mp hle⟩)
      have hlP : l ∈ rightRoom x U := ⟨hxl, fun v hv ↦ hzP.2 ⟨hv.1, hv.2.trans hlz.le⟩⟩
      have hκQ : κ ∈ leftRoom y V := ⟨hκy, fun v hv ↦ hzQ.2 ⟨hzκ.le.trans hv.1, hv.2⟩⟩
      exact asymm (r := WellOrderingRel) (hκ.2 l hlP (hlz.trans hzκ).ne)
        (hl.2 κ hκQ (hlz.trans hzκ).ne')

include hconv in
/-- **Generalized ordered spaces are monotonically normal.** -/
theorem monotonicallyNormal_of_go : MonotonicallyNormalSpace X := by
  refine ⟨⟨goOp, fun x U hU hx ↦ ⟨isOpen_goOp hconv hx hU, mem_goOp_self x U⟩, ?_⟩⟩
  intro x U hU hx y V hV hy ⟨z, hz1, hz2⟩
  rcases lt_trichotomy x y with h | rfl | h
  · exact goOp_cross h hz1 hz2
  · exact Or.inl hy
  · exact (goOp_cross h hz2 hz1).symm

/-- **Generalized ordered spaces are monotonically normal.** -/
theorem monotonicallyNormal_of_generalizedOrdered {X : Type u} [TopologicalSpace X]
    [h : GeneralizedOrderedSpace X] : MonotonicallyNormalSpace X := by
  obtain ⟨o, ho⟩ := h.out
  let := o
  exact monotonicallyNormal_of_go ho

end GO

section Semi

variable {X : Type u} [TopologicalSpace X] [Develop.Semi X]

/-- **Semimetrizable spaces are subparacompact.** -/
theorem subparacompact_of_semi : SubparacompactSpace X := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨r, hwo⟩ : ∃ r : U → U → Prop, IsWellOrder U r := ⟨_, WellOrderingRel.isWellOrder⟩
  let A : U → Set X := Subtype.val
  have hA : ∀ i, IsOpen (A i) := fun i ↦ hUo _ i.property
  have hcov : ∀ x : X, ∃ i, x ∈ A i := fun x ↦ by
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ x)
    exact ⟨⟨u, hu⟩, hxu⟩
  have hd := fun n ↦ SatD.isDiscreteFamily_layer r A hA hcov n
  have hcl := fun n ↦ SatD.isClosed_layer r A hA n
  -- the union of the layers of one level, and the union of all layers but one
  let H : ℕ → Set X := fun n ↦ ⋃ α, SatD.layer r A n α
  let K : ℕ → U → Set X := fun n α ↦ ⋃ β ∈ {β | β ≠ α}, SatD.layer r A n β
  have hHc : ∀ n, IsClosed (H n) := fun n ↦ (hd n).locallyFinite.isClosed_iUnion (hcl n)
  have hKc : ∀ n α, IsClosed (K n α) := fun n α ↦ (hd n).isClosed_biUnion (hcl n) _
  -- a point lies in at most one layer of a level
  have huniq : ∀ n x α β, x ∈ SatD.layer r A n α → x ∈ SatD.layer r A n β → α = β := by
    intro n x α β hα hβ
    by_contra hne
    exact disjoint_left.mp ((hd n).pairwiseDisjoint hne) hα hβ
  have hxK : ∀ n α x, x ∈ SatD.layer r A n α → x ∉ K n α := by
    intro n α x hx hxK
    obtain ⟨β, hβ, hxβ⟩ := mem_iUnion₂.mp hxK
    exact hβ (huniq n x β α hxβ hx)
  refine ⟨fun n ↦ range (fun α ↦ A α \ K n α) ∪ range (fun α ↦ A α \ H n), ?_, ?_⟩
  · intro n
    refine ⟨?_, ?_, ?_⟩
    · rintro v (⟨α, rfl⟩ | ⟨α, rfl⟩)
      · exact (hA α).sdiff (hKc n α)
      · exact (hA α).sdiff (hHc n)
    · refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ H n
      · obtain ⟨α, hα⟩ := mem_iUnion.mp hx
        exact mem_sUnion.mpr ⟨A α \ K n α, Or.inl ⟨α, rfl⟩,
          SatD.layer_subset r A n α hα, hxK n α x hα⟩
      · obtain ⟨α, hα⟩ := hcov x
        exact mem_sUnion.mpr ⟨A α \ H n, Or.inr ⟨α, rfl⟩, hα, hx⟩
    · rintro v (⟨α, rfl⟩ | ⟨α, rfl⟩)
      · exact ⟨A α, α.property, sdiff_subset⟩
      · exact ⟨A α, α.property, sdiff_subset⟩
  · intro x
    obtain ⟨n, α, hx⟩ := SatD.exists_mem_layer r A hA hcov x
    refine ⟨n, ?_⟩
    have hxH : x ∈ H n := mem_iUnion.mpr ⟨α, hx⟩
    rintro v ⟨(⟨β, rfl⟩ | ⟨β, rfl⟩), hxv⟩ w ⟨(⟨γ, rfl⟩ | ⟨γ, rfl⟩), hxw⟩
    · have hβ : β = α := by
        by_contra hne
        exact hxv.2 (mem_iUnion₂.mpr ⟨α, hne ∘ Eq.symm, hx⟩)
      have hγ : γ = α := by
        by_contra hne
        exact hxw.2 (mem_iUnion₂.mpr ⟨α, hne ∘ Eq.symm, hx⟩)
      rw [hβ, hγ]
    · exact absurd hxH hxw.2
    · exact absurd hxH hxv.2
    · exact absurd hxH hxv.2

end Semi

section Dieudonne

variable {X : Type u} [TopologicalSpace X]

/-- **A countably compact Dieudonné complete space is compact.** -/
theorem compactSpace_of_countablyCompact_dieudonneComplete [CountablyCompactSpace X]
    [h : DieudonneCompleteSpace X] : CompactSpace X := by
  obtain ⟨u, hu, hc⟩ := h.out
  subst hu
  have htb : TotallyBounded (univ : Set X) := by
    refine totallyBounded_of_forall_isSymm fun V hV hVs ↦ ?_
    obtain ⟨E, hE, hEs, hEV⟩ := comp_symm_mem_uniformity_sets hV
    have := isRefl_of_mem_uniformity hV
    let S : SetRel X X := SetRel.comp E E
    have hchain : ∀ c ⊆ {A : Set X | ∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a, b) ∉ S},
        IsChain (· ⊆ ·) c → ∃ ub ∈ {A : Set X | ∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a, b) ∉ S},
          ∀ s ∈ c, s ⊆ ub := by
      intro c hcS hch
      refine ⟨⋃₀ c, fun a ⟨s, hs, has⟩ b ⟨t, ht, hbt⟩ hab ↦ ?_, fun s hs ↦ subset_sUnion_of_mem hs⟩
      rcases hch.total hs ht with hst | hts
      · exact hcS ht a (hst has) b hbt hab
      · exact hcS hs a has b (hts hbt) hab
    obtain ⟨A, hAsep, hAmax⟩ := zorn_subset
      {A : Set X | ∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a, b) ∉ S} hchain
    · have hAfin : A.Finite := by
        by_contra hinf
        let f := (show A.Infinite from hinf).natEmbedding
        let x : ℕ → X := fun n ↦ (f n : X)
        have hxinj : Function.Injective x := Subtype.val_injective.comp f.injective
        obtain ⟨p, -, hp⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt
          x (Eventually.of_forall fun _ ↦ mem_univ _)
        have hfr := mapClusterPt_iff_frequently.mp hp _ (SetRel.ball_mem_nhds p hE)
        obtain ⟨n₁, -, h₁⟩ := frequently_atTop.mp hfr 0
        obtain ⟨n₂, hn₂, h₂⟩ := frequently_atTop.mp hfr (n₁ + 1)
        have hne : x n₁ ≠ x n₂ := fun h ↦ by
          have := hxinj h
          omega
        refine hAsep (x n₁) (f n₁).property (x n₂) (f n₂).property hne ?_
        exact ⟨p, (show (x n₁, p) ∈ E from h₁), SetRel.symm E (show (x n₂, p) ∈ E from h₂)⟩
      refine ⟨A, hAfin, fun y _ ↦ ?_⟩
      refine mem_iUnion₂.mpr ?_
      by_cases hyA : y ∈ A
      · exact ⟨y, hyA, SetRel.refl V y⟩
      · have hnot : ¬ ∀ a ∈ insert y A, ∀ b ∈ insert y A, a ≠ b → (a, b) ∉ S := fun hsep ↦
          hyA (hAmax hsep (subset_insert y A) (mem_insert y A))
        push Not at hnot
        obtain ⟨a, ha, b, hb, hab, hmem⟩ := hnot
        rcases ha with rfl | ha <;> rcases hb with rfl | hb
        · exact absurd rfl hab
        · exact ⟨b, hb, hEV hmem⟩
        · exact ⟨a, ha, SetRel.symm V (hEV hmem)⟩
        · exact absurd hmem (hAsep a ha b hb hab)
  exact ⟨isCompact_iff_totallyBounded_isComplete.mpr ⟨htb, completeSpace_iff_isComplete_univ.mp hc⟩⟩

end Dieudonne

end TopologyByExample.SatV2

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.KOmegaSeparation
section _Consolidated_008

/-!
# `k_ω`-spaces: hemicompactness without `T₁`, and normality

A regular space whose topology is determined by an increasing sequence of compact sets is
hemicompact (pass to the Kolmogorov quotient, which is `T₁`). A space whose topology is determined
by an increasing sequence of compact Hausdorff subspaces is normal, hence Hausdorff: disjoint
closed sets are separated by a continuous real function, built stage by stage with the Tietze
extension theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function TopologyByExample.CompactTests

namespace TopologyByExample.SatA

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Preimages of compact sets under the quotient to the Kolmogorov quotient are compact. -/
theorem isCompact_preimage_separationQuotient_mk {L : Set (SeparationQuotient X)}
    (hL : IsCompact L) : IsCompact (SeparationQuotient.mk ⁻¹' L : Set X) := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have hopen := (SeparationQuotient.isOpenQuotientMap_mk (X := X)).isOpenMap
  obtain ⟨t, ht⟩ := hL.elim_finite_subcover (fun i ↦ SeparationQuotient.mk '' U i)
    (fun i ↦ hopen _ (hU i)) fun z hz ↦ by
      obtain ⟨a, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hz)
      exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hi⟩
  refine ⟨t, fun a ha ↦ ?_⟩
  obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp (ht (show SeparationQuotient.mk a ∈ L from ha))
  exact mem_iUnion₂.mpr ⟨i, hi, by
    rw [← SeparationQuotient.preimage_image_mk_open (hU i)]; exact hai⟩

/-- Regular `k_{ω,1}`-spaces are hemicompact. -/
theorem regular_omega_hemicompact [RegularSpace X] (h : KOmega false X) : Hemicompact X := by
  have h' : KOmega false (SeparationQuotient X) :=
    omega_quotient SeparationQuotient.isQuotientMap_mk h
  obtain ⟨hQ⟩ := omega_hemi h'
  obtain ⟨L, hL, hc⟩ := hQ
  refine ⟨fun m ↦ SeparationQuotient.mk ⁻¹' L m, fun m ↦
    isCompact_preimage_separationQuotient_mk (hL m), fun A hA ↦ ?_⟩
  obtain ⟨m, hm⟩ := hc _ (hA.image SeparationQuotient.continuous_mk)
  exact ⟨m, fun a ha ↦ hm (mem_image_of_mem _ ha)⟩


/-- Every stage of a Hausdorff compact testing sequence is closed. -/
theorem isClosed_stage {K : ℕ → Set X} (hm : Monotone K) (hk : ∀ n, IsCompact (K n))
    (ht : ∀ n, T2Space (K n))
    (ha : ∀ A : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' A)) → IsClosed A) (n : ℕ) :
    IsClosed (K n) := by
  apply ha
  intro m
  rcases le_total n m with hnm | hmn
  · have := ht m
    apply IsCompact.isClosed
    rw [IsEmbedding.subtypeVal.isCompact_iff]
    rw [image_preimage_eq_of_subset (by simpa using hm hnm)]
    exact hk n
  · rw [show ((Subtype.val : K m → X) ⁻¹' K n) = univ from
      eq_univ_of_forall fun z ↦ hm hmn z.property]
    exact isClosed_univ

/-- Extend a function continuous on a closed subset `B` of a compact Hausdorff closed set `S`,
equal to `0` on `F` and `1` on `G`, to a function on `S` with the same properties. -/
theorem exists_extension_stage {S B F G : Set X} (hSk : IsCompact S) (hS2 : T2Space S)
    (hSc : IsClosed S) (hBS : B ⊆ S) (hB : IsClosed B) (hF : IsClosed F) (hG : IsClosed G)
    (hFG : Disjoint F G) {g : X → ℝ} (hg : ContinuousOn g B)
    (hgF : EqOn g (fun _ ↦ 0) (F ∩ B)) (hgG : EqOn g (fun _ ↦ 1) (G ∩ B)) :
    ∃ g' : X → ℝ, ContinuousOn g' S ∧ EqOn g' g B ∧ EqOn g' (fun _ ↦ 0) (F ∩ S) ∧
      EqOn g' (fun _ ↦ 1) (G ∩ S) := by
  classical
  have : CompactSpace S := isCompact_iff_compactSpace.mp hSk
  let h : X → ℝ := fun z ↦ if z ∈ B then g z else if z ∈ F then 0 else 1
  let D : Set X := B ∪ (F ∩ S) ∪ (G ∩ S)
  have hDS : D ⊆ S := union_subset (union_subset hBS inter_subset_right) inter_subset_right
  have hDc : IsClosed D := (hB.union (hF.inter hSc)).union (hG.inter hSc)
  have hhB : EqOn h g B := fun z hz ↦ by simp [h, hz]
  have hhF : EqOn h (fun _ ↦ 0) (F ∩ S) := fun z hz ↦ by
    by_cases hzB : z ∈ B
    · simpa [h, hzB] using hgF ⟨hz.1, hzB⟩
    · simp [h, hzB, hz.1]
  have hhG : EqOn h (fun _ ↦ 1) (G ∩ S) := fun z hz ↦ by
    by_cases hzB : z ∈ B
    · simpa [h, hzB] using hgG ⟨hz.1, hzB⟩
    · have : z ∉ F := fun hzF ↦ hFG.le_bot ⟨hzF, hz.1⟩
      simp [h, hzB, this]
  have hcont : ContinuousOn h D := by
    refine ContinuousOn.union_of_isClosed
      (ContinuousOn.union_of_isClosed ?_ ?_ hB (hF.inter hSc)) ?_ (hB.union (hF.inter hSc))
      (hG.inter hSc)
    · exact hg.congr hhB
    · exact continuousOn_const.congr hhF
    · exact continuousOn_const.congr hhG
  let s' : Set S := Subtype.val ⁻¹' D
  have hs' : IsClosed s' := hDc.preimage continuous_subtypeVal
  have hf : Continuous fun z : s' ↦ h z.val.val := by
    have := (continuousOn_iff_continuous_domRestrict.mp hcont)
    exact this.comp (Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal)
      (fun z : s' ↦ z.property))
  obtain ⟨g0, hg0⟩ := ContinuousMap.exists_restrict_eq hs' (⟨_, hf⟩ : C(s', ℝ))
  have hg0' (z : S) (hz : z.val ∈ D) : g0 z = h z.val :=
    congrArg (fun c : C(s', ℝ) ↦ c ⟨z, hz⟩) hg0
  let g' : X → ℝ := fun z ↦ if hz : z ∈ S then g0 ⟨z, hz⟩ else 0
  have hg' (z : X) (hz : z ∈ D) : g' z = h z := by
    simp only [g', hDS hz, dite_true]; exact hg0' ⟨z, hDS hz⟩ hz
  refine ⟨g', ?_, fun z hz ↦ ?_, fun z hz ↦ ?_, fun z hz ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    convert g0.continuous using 1
    ext z
    simp [g', z.property]
  · rw [hg' z (Or.inl (Or.inl hz)), hhB hz]
  · rw [hg' z (Or.inl (Or.inr hz)), hhF hz]
  · rw [hg' z (Or.inr hz), hhG hz]

/-- In a space with a Hausdorff compact testing sequence, disjoint closed sets are separated by a
continuous real function. -/
theorem exists_continuous_separating_of_omega (h : KOmega true X) {F G : Set X} (hF : IsClosed F)
    (hG : IsClosed G) (hFG : Disjoint F G) :
    ∃ f : X → ℝ, Continuous f ∧ EqOn f (fun _ ↦ 0) F ∧ EqOn f (fun _ ↦ 1) G := by
  classical
  obtain ⟨K, hm, hk, ht, hu, ha⟩ := h.out
  have hKc := isClosed_stage hm hk (fun n ↦ ht rfl n) ha
  let P : ℕ → (X → ℝ) → Prop := fun n g ↦
    ContinuousOn g (K n) ∧ EqOn g (fun _ ↦ 0) (F ∩ K n) ∧ EqOn g (fun _ ↦ 1) (G ∩ K n)
  have step (n : ℕ) (g : {g : X → ℝ // P n g}) :
      ∃ g' : {g : X → ℝ // P (n + 1) g}, EqOn g'.val g.val (K n) := by
    obtain ⟨g', h1, h2, h3, h4⟩ := exists_extension_stage (hk (n + 1)) (ht rfl (n + 1))
      (hKc (n + 1)) (hm (Nat.le_succ n)) (hKc n) hF hG hFG g.property.1 g.property.2.1
      g.property.2.2
    exact ⟨⟨g', h1, h3, h4⟩, h2⟩
  choose s hs using step
  have base : ∃ g : X → ℝ, P 0 g := by
    obtain ⟨g', h1, -, h3, h4⟩ := exists_extension_stage (B := ∅) (g := fun _ ↦ 0) (hk 0)
      (ht rfl 0) (hKc 0) (empty_subset _) isClosed_empty hF hG hFG continuousOn_const
      (fun z hz ↦ absurd hz.2 id) (fun z hz ↦ absurd hz.2 id)
    exact ⟨g', h1, h3, h4⟩
  obtain ⟨g0, hg0⟩ := base
  let f : ∀ n, {g : X → ℝ // P n g} := fun n ↦ Nat.rec ⟨g0, hg0⟩ (fun k v ↦ s k v) n
  have hf (n : ℕ) : f (n + 1) = s n (f n) := rfl
  have hcompat (m n : ℕ) (hmn : m ≤ n) : EqOn (f n).val (f m).val (K m) := by
    induction hmn with
    | refl => exact fun _ _ ↦ rfl
    | step hle ih =>
      rename_i k
      intro z hz
      rw [hf]
      exact (hs k (f k) (hm hle hz)).trans (ih hz)
  have hex (z : X) : ∃ n, z ∈ K n := mem_iUnion.mp (hu ▸ mem_univ z)
  let F' : X → ℝ := fun z ↦ (f (Nat.find (hex z))).val z
  have hF' (n : ℕ) (z : X) (hz : z ∈ K n) : F' z = (f n).val z :=
    (hcompat _ n (Nat.find_min' (hex z) hz) (Nat.find_spec (hex z))).symm
  refine ⟨F', continuous_iff_isClosed.mpr fun A hA ↦ ha _ fun n ↦ ?_, fun z hz ↦ ?_,
    fun z hz ↦ ?_⟩
  · have hc : Continuous fun z : K n ↦ F' z.val := by
      have := continuousOn_iff_continuous_domRestrict.mp (f n).property.1
      convert this using 1
      ext z
      exact hF' n z z.property
    exact hA.preimage hc
  · exact (f _).property.2.1 ⟨hz, Nat.find_spec (hex z)⟩
  · exact (f _).property.2.2 ⟨hz, Nat.find_spec (hex z)⟩

/-- Every space with a Hausdorff compact testing sequence is normal. -/
theorem omega_normal (h : KOmega true X) : NormalSpace X := by
  constructor
  intro F G hF hG hFG
  obtain ⟨f, hf, hF0, hG1⟩ := exists_continuous_separating_of_omega h hF hG hFG
  refine ⟨f ⁻¹' Iio (1 / 2), f ⁻¹' Ioi (1 / 2), isOpen_Iio.preimage hf, isOpen_Ioi.preimage hf,
    fun z hz ↦ ?_, fun z hz ↦ ?_, ?_⟩
  · simp [hF0 hz]
  · simp only [mem_preimage, mem_Ioi, hG1 hz]; norm_num
  · exact disjoint_left.mpr fun z h1 h2 ↦ lt_asymm h1 h2

/-- Every space with a Hausdorff compact testing sequence is Hausdorff. -/
theorem omega_t2 (h : KOmega true X) : T2Space X := by
  have := omega_t1 h
  have := omega_normal h
  infer_instance

end TopologyByExample.SatA

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.OnePointCompactificationKC
section _Consolidated_009

/-!
# The one-point compactification of a Hausdorff space is `k₂`-Hausdorff

If `X` is Hausdorff and `f g : K → X*` are continuous maps from a compact Hausdorff space, then the
coincidence set `{f = g}` is closed. Local compactness of `X` is not needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter
open scoped OnePoint

namespace TopologyByExample.SatL

universe u

variable {X : Type u} [TopologicalSpace X]

/-- If `f z = ∞`, `g z` is an original point, and `z` lies in the closure of the coincidence set,
we get a contradiction. -/
private theorem false_of_infty [T2Space X] {K : Type u} [TopologicalSpace K] [CompactSpace K]
    [T2Space K] {f g : K → OnePoint X} (hf : Continuous f) (hg : Continuous g) {z : K} {b : X}
    (hz : z ∈ closure {x | f x = g x}) (hfz : f z = ∞) (hgz : g z = (b : OnePoint X)) : False := by
  have hU : g ⁻¹' range ((↑) : X → OnePoint X) ∈ 𝓝 z :=
    (OnePoint.isOpen_range_coe.preimage hg).mem_nhds ⟨b, hgz.symm⟩
  obtain ⟨N, ⟨hN, hNc⟩, hNU⟩ := (closed_nhds_basis z).mem_iff.mp hU
  have hNcomp : IsCompact (N ∩ closure {x | f x = g x}) :=
    hNc.isCompact.inter_right isClosed_closure
  set C : Set (OnePoint X) := g '' (N ∩ closure {x | f x = g x}) with hC
  have hCc : IsCompact C := hNcomp.image hg
  have hCsub : C ⊆ range ((↑) : X → OnePoint X) := by
    rintro _ ⟨w, hw, rfl⟩
    exact hNU hw.1
  set C' : Set X := ((↑) : X → OnePoint X) ⁻¹' C with hC'
  have hCeq : ((↑) : X → OnePoint X) '' C' = C := image_preimage_eq_of_subset hCsub
  have hC'c : IsCompact C' := OnePoint.isOpenEmbedding_coe.isInducing.isCompact_iff.mpr
    (hCeq ▸ hCc)
  have hopen : IsOpen (((↑) '' C' : Set (OnePoint X))ᶜ) :=
    OnePoint.isOpen_compl_image_coe.mpr ⟨hC'c.isClosed, hC'c⟩
  have hW : f ⁻¹' (((↑) '' C' : Set (OnePoint X))ᶜ) ∩ N ∈ 𝓝 z :=
    inter_mem ((hopen.preimage hf).mem_nhds (by
      rw [mem_preimage, hfz]; rintro ⟨x, _, hx⟩; exact OnePoint.coe_ne_infty x hx)) hN
  obtain ⟨w, ⟨hw1, hwN⟩, hwZ⟩ := mem_closure_iff_nhds.mp hz _ hW
  apply hw1
  rw [hCeq, hC]
  exact ⟨w, ⟨hwN, subset_closure hwZ⟩, hwZ.symm⟩

/-- The one-point compactification of a Hausdorff space is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_onePoint [T2Space X] : CompactTests.KTwoHausdorff (OnePoint X) where
  out K _ _ _ f g hf hg := by
    refine closure_subset_iff_isClosed.mp fun z hz ↦ ?_
    by_contra hne
    induction hfz : f z using OnePoint.rec with
    | infty =>
      induction hgz : g z using OnePoint.rec with
      | infty => exact hne (hfz.trans hgz.symm)
      | coe b => exact false_of_infty hf hg hz hfz hgz
    | coe a =>
      induction hgz : g z using OnePoint.rec with
      | infty =>
        refine false_of_infty hg hf (f := g) (g := f) ?_ hgz hfz
        simpa only [eq_comm] using hz
      | coe b =>
        have hab : a ≠ b := fun h ↦ hne (by simp [hfz, hgz, h])
        obtain ⟨U, V, hU, hV, ha, hb, hUV⟩ := t2_separation hab
        have hW : f ⁻¹' ((↑) '' U) ∩ g ⁻¹' ((↑) '' V) ∈ 𝓝 z :=
          inter_mem ((OnePoint.isOpenMap_coe U hU |>.preimage hf).mem_nhds ⟨a, ha, hfz.symm⟩)
            ((OnePoint.isOpenMap_coe V hV |>.preimage hg).mem_nhds ⟨b, hb, hgz.symm⟩)
        obtain ⟨w, ⟨⟨x, hx, hxw⟩, ⟨y, hy, hyw⟩⟩, hwZ⟩ := mem_closure_iff_nhds.mp hz _ hW
        have : x = y := OnePoint.coe_injective (by rw [hxw, hyw]; exact hwZ)
        exact (disjoint_left.mp hUV hx) (this ▸ hy)

end TopologyByExample.SatL

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.ProductWeakSeparationTransfers
section _Consolidated_010

/-!
# Transfer theorems for binary products

Products of `k₂`-Hausdorff, weak Hausdorff and semimetrizable spaces, reflection of properties
to a factor along the embedding `x ↦ (x, y)` (`k₂`-Hausdorff, weak Hausdorff, semimetrizable,
σ-locally finite `k`-network, Gδ-diagonal), and the behaviour of pseudonormality, limit point
compactness and quasi-sobriety for products with a countable, closed-point or indiscrete factor.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatX1

universe u

/-! ### `k₂`-Hausdorff and weak Hausdorff -/

section Compact

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of `k₂`-Hausdorff spaces is `k₂`-Hausdorff: the coincidence set of two maps into a
product is the intersection of the coincidence sets of the coordinates. -/
theorem kTwoHausdorff_prod [CompactTests.KTwoHausdorff X] [CompactTests.KTwoHausdorff Y] :
    CompactTests.KTwoHausdorff (X × Y) where
  out K _ _ _ f g hf hg := by
    have h₁ := CompactTests.KTwoHausdorff.out K (fun z ↦ (f z).1) (fun z ↦ (g z).1)
      (continuous_fst.comp hf) (continuous_fst.comp hg)
    have h₂ := CompactTests.KTwoHausdorff.out K (fun z ↦ (f z).2) (fun z ↦ (g z).2)
      (continuous_snd.comp hf) (continuous_snd.comp hg)
    convert h₁.inter h₂ using 1
    ext z
    simp [Prod.ext_iff]

/-- If `X × Y` is `k₂`-Hausdorff and `Y` is nonempty, then `X` is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_of_prod_left [Nonempty Y] [CompactTests.KTwoHausdorff (X × Y)] :
    CompactTests.KTwoHausdorff X where
  out K _ _ _ f g hf hg := by
    obtain ⟨y⟩ := ‹Nonempty Y›
    simpa using CompactTests.KTwoHausdorff.out (X := X × Y) K (fun z ↦ (f z, y))
      (fun z ↦ (g z, y)) (hf.prodMk continuous_const) (hg.prodMk continuous_const)

/-- If `X × Y` is `k₂`-Hausdorff and `X` is nonempty, then `Y` is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_of_prod_right [Nonempty X] [CompactTests.KTwoHausdorff (X × Y)] :
    CompactTests.KTwoHausdorff Y where
  out K _ _ _ f g hf hg := by
    obtain ⟨x⟩ := ‹Nonempty X›
    simpa using CompactTests.KTwoHausdorff.out (X := X × Y) K (fun z ↦ (x, f z))
      (fun z ↦ (x, g z)) (continuous_const.prodMk hf) (continuous_const.prodMk hg)

/-- If `X × Y` is weak Hausdorff and `Y` is nonempty, then `X` is weak Hausdorff. -/
theorem weakHausdorff_of_prod_left [Nonempty Y] [WeakHausdorffSpace (X × Y)] :
    WeakHausdorffSpace X where
  out K _ _ _ g hg := by
    obtain ⟨y⟩ := ‹Nonempty Y›
    have h := WeakHausdorffSpace.out (Z := X × Y) K (fun z ↦ (g z, y))
      (hg.prodMk continuous_const)
    have he : range g = (fun x : X ↦ (x, y)) ⁻¹' range fun z ↦ (g z, y) := by
      ext x
      simp
    rw [he]
    exact h.preimage (continuous_id.prodMk continuous_const)

/-- If `X × Y` is weak Hausdorff and `X` is nonempty, then `Y` is weak Hausdorff. -/
theorem weakHausdorff_of_prod_right [Nonempty X] [WeakHausdorffSpace (X × Y)] :
    WeakHausdorffSpace Y where
  out K _ _ _ g hg := by
    obtain ⟨x⟩ := ‹Nonempty X›
    have h := WeakHausdorffSpace.out (Z := X × Y) K (fun z ↦ (x, g z))
      (continuous_const.prodMk hg)
    have he : range g = (fun y : Y ↦ (x, y)) ⁻¹' range fun z ↦ (x, g z) := by
      ext y
      simp
    rw [he]
    exact h.preimage (continuous_const.prodMk continuous_id)

end Compact

/-! ### Semimetrizability -/

section Semi

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of two semimetrizable spaces is semimetrizable: the maximum of the two symmetric
distances is a symmetric distance whose balls are the products of balls. -/
theorem semi_prod [Develop.Semi X] [Develop.Semi Y] : Develop.Semi (X × Y) := by
  obtain ⟨d₁, h₁, hb₁⟩ := Develop.semi_distance.mp (inferInstance : Develop.Semi X)
  obtain ⟨d₂, h₂, hb₂⟩ := Develop.semi_distance.mp (inferInstance : Develop.Semi Y)
  refine Develop.semi_distance.mpr ⟨fun p q ↦ max (d₁ p.1 q.1) (d₂ p.2 q.2), ⟨?_, ?_, ?_⟩, ?_⟩
  · exact fun p q ↦ le_max_of_le_left (h₁.1 _ _)
  · intro p q
    simp only [h₁.2.1 p.1 q.1, h₂.2.1 p.2 q.2]
  · intro p q
    constructor
    · intro h
      have a : d₁ p.1 q.1 = 0 := le_antisymm (h ▸ le_max_left _ _) (h₁.1 _ _)
      have b : d₂ p.2 q.2 = 0 := le_antisymm (h ▸ le_max_right _ _) (h₂.1 _ _)
      exact Prod.ext ((h₁.2.2 _ _).mp a) ((h₂.2.2 _ _).mp b)
    · rintro rfl
      simp [(h₁.2.2 _ _).mpr rfl, (h₂.2.2 _ _).mpr rfl]
  · rintro ⟨x, y⟩
    rw [nhds_prod_eq]
    refine ((hb₁ x).prod_same_index (hb₂ y) fun {i j} hi hj ↦
      ⟨min i j, lt_min hi hj,
        fun a (ha : d₁ x a < min i j) ↦ ha.trans_le (min_le_left i j),
        fun a (ha : d₂ y a < min i j) ↦ ha.trans_le (min_le_right i j)⟩).congr
      (fun _ ↦ Iff.rfl) fun r _ ↦ ?_
    ext ⟨a, b⟩
    simp [max_lt_iff]

/-- If `X × Y` is semimetrizable and `Y` is nonempty, then `X` is semimetrizable. -/
theorem semi_of_prod_left [Nonempty Y] [Develop.Semi (X × Y)] : Develop.Semi X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact Develop.semi_embedding (Y := X × Y) (isEmbedding_prodMkLeft y)

/-- If `X × Y` is semimetrizable and `X` is nonempty, then `Y` is semimetrizable. -/
theorem semi_of_prod_right [Nonempty X] [Develop.Semi (X × Y)] : Develop.Semi Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact Develop.semi_embedding (Y := X × Y) (isEmbedding_prodMkRight x)

end Semi

/-! ### Reflection to a factor -/

section Reflect

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `X × Y` has a σ-locally finite `k`-network and `Y` is nonempty, so does `X`. -/
theorem sigmaLocallyFiniteKNetwork_of_prod_left [Nonempty Y]
    [SigmaLocallyFiniteKNetwork (X × Y)] : SigmaLocallyFiniteKNetwork X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact SigmaLocallyFiniteKNetwork.of_isInducing (isEmbedding_prodMkLeft (X := X) y).isInducing

/-- If `X × Y` has a σ-locally finite `k`-network and `X` is nonempty, so does `Y`. -/
theorem sigmaLocallyFiniteKNetwork_of_prod_right [Nonempty X]
    [SigmaLocallyFiniteKNetwork (X × Y)] : SigmaLocallyFiniteKNetwork Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact SigmaLocallyFiniteKNetwork.of_isInducing (isEmbedding_prodMkRight (Y := Y) x).isInducing

/-- If `X × Y` has a Gδ-diagonal and `Y` is nonempty, so does `X`. -/
theorem gdeltaDiagonal_of_prod_left [Nonempty Y] (h : IsGδ (diagonal (X × Y))) :
    IsGδ (diagonal X) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact gdeltaDiagonal_of_injective (isEmbedding_prodMkLeft (X := X) y).continuous
    (isEmbedding_prodMkLeft (X := X) y).injective h

/-- If `X × Y` has a Gδ-diagonal and `X` is nonempty, so does `Y`. -/
theorem gdeltaDiagonal_of_prod_right [Nonempty X] (h : IsGδ (diagonal (X × Y))) :
    IsGδ (diagonal Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact gdeltaDiagonal_of_injective (isEmbedding_prodMkRight (Y := Y) x).continuous
    (isEmbedding_prodMkRight (Y := Y) x).injective h

end Reflect

/-! ### Pseudonormality -/

section Pseudonormal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `Y` has a closed point and `X × Y` is pseudonormal, then `X` is pseudonormal: `X` is
homeomorphic to the closed subspace `X × {y}`. -/
theorem pseudonormal_of_prod_left [HasClosedPoint Y] [PseudonormalSpace (X × Y)] :
    PseudonormalSpace X := by
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := Y)
  refine PseudonormalSpace.of_isClosedEmbedding (f := fun x : X ↦ (x, y))
    ⟨isEmbedding_prodMkLeft y, ?_⟩
  have : range (fun x : X ↦ (x, y)) = univ ×ˢ {y} := by
    ext ⟨a, b⟩
    simp [eq_comm]
  rw [this]
  exact isClosed_univ.prod hy

/-- If `X` has a closed point and `X × Y` is pseudonormal, then `Y` is pseudonormal. -/
theorem pseudonormal_of_prod_right [HasClosedPoint X] [PseudonormalSpace (X × Y)] :
    PseudonormalSpace Y := by
  have : PseudonormalSpace (Y × X) :=
    (PseudonormalSpace.invariant (Homeomorph.prodComm X Y)).mp inferInstance
  exact pseudonormal_of_prod_left (X := Y) (Y := X)

/-- If `Y` is countable and nonempty and `X × Y` is pseudonormal, then `X` is pseudonormal:
a countable closed `s` and a closed `t` give the countable closed `s × Y` and the closed `t × Y`. -/
theorem pseudonormal_of_prod_left_of_countable [Nonempty Y] [Countable Y]
    [PseudonormalSpace (X × Y)] : PseudonormalSpace X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  constructor
  intro s t hc hs ht hd
  have h := PseudonormalSpace.out (X := X × Y) (s := s ×ˢ univ) (t := t ×ˢ univ)
    (hc.prod countable_univ) (hs.prod isClosed_univ) (ht.prod isClosed_univ)
    (disjoint_prod.mpr (Or.inl hd))
  simpa [mk_preimage_prod_left (mem_univ y)] using
    h.preimage (continuous_id.prodMk (continuous_const (y := y)))

/-- If `X` is countable and nonempty and `X × Y` is pseudonormal, then `Y` is pseudonormal. -/
theorem pseudonormal_of_prod_right_of_countable [Nonempty X] [Countable X]
    [PseudonormalSpace (X × Y)] : PseudonormalSpace Y := by
  have : PseudonormalSpace (Y × X) :=
    (PseudonormalSpace.invariant (Homeomorph.prodComm X Y)).mp inferInstance
  exact pseudonormal_of_prod_left_of_countable (X := Y) (Y := X)

/-- A closed subset of a product with an indiscrete factor is a union of fibres. -/
theorem fst_preimage_of_isClosed_indiscrete [IndiscreteTopology Y] {s : Set (X × Y)}
    (hs : IsClosed s) {x : X} {y y' : Y} (h : (x, y) ∈ s) : (x, y') ∈ s := by
  obtain ⟨F, -, rfl⟩ := isInducing_fst_of_indiscreteTopology.isClosed_iff.mp hs
  exact h

/-- If `Y` is indiscrete and uncountable, then `X × Y` is pseudonormal, whatever `X` is: a
nonempty closed set is a union of fibres `{x} × Y`, hence uncountable. -/
theorem pseudonormal_prod_of_indiscrete [IndiscreteTopology Y]
    (hY : ¬ Countable Y) : PseudonormalSpace (X × Y) := by
  constructor
  intro s t hc hs ht hd
  rcases s.eq_empty_or_nonempty with rfl | ⟨⟨x, y⟩, hp⟩
  · exact SeparatedNhds.empty_left t
  · exfalso
    apply hY
    have hsub : (Prod.mk x '' univ : Set (X × Y)) ⊆ s := by
      rintro _ ⟨y', -, rfl⟩
      exact fst_preimage_of_isClosed_indiscrete hs hp
    exact countable_univ_iff.mp ((mapsTo_image _ _).countable_of_injOn
      (isEmbedding_prodMkRight (Y := Y) x).injective.injOn (hc.mono hsub))

/-- The form of `pseudonormal_prod_of_indiscrete` with the case split made explicit. -/
theorem countable_or_pseudonormal_prod_of_indiscrete [IndiscreteTopology Y] :
    Countable Y ∨ PseudonormalSpace (X × Y) := by
  by_cases h : Countable Y
  exacts [Or.inl h, Or.inr (pseudonormal_prod_of_indiscrete h)]

/-- The form for an indiscrete first factor. -/
theorem countable_or_pseudonormal_prod_of_indiscrete_left [IndiscreteTopology X] :
    Countable X ∨ PseudonormalSpace (X × Y) := by
  rcases countable_or_pseudonormal_prod_of_indiscrete (X := Y) (Y := X) with h | h
  · exact Or.inl h
  · exact Or.inr ((PseudonormalSpace.invariant (Homeomorph.prodComm Y X)).mp h)

end Pseudonormal

/-! ### Limit point compactness and quasi-sobriety with an indiscrete factor -/

section Indiscrete

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `X` is indiscrete, the topology of `X × Y` is induced by the second projection. -/
theorem isInducing_snd_of_indiscreteTopology [IndiscreteTopology X] :
    IsInducing (Prod.snd : X × Y → Y) :=
  ⟨by rw [instTopologicalSpaceProd, IndiscreteTopology.eq_top X, induced_top, top_inf_eq]⟩

/-- If `X` is indiscrete and has two points, every nonempty subset of `X × Y` has an accumulation
point. -/
theorem exists_accPt_prod_of_indiscreteTopology_left [IndiscreteTopology X] [Nontrivial X]
    {s : Set (X × Y)} (hs : s.Nonempty) : ∃ p, AccPt p (𝓟 s) := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hs
  obtain ⟨x', hx'⟩ := exists_ne x
  refine ⟨(x', y), accPt_iff_nhds.2 fun U hU ↦
    ⟨(x, y), ⟨?_, hxy⟩, fun h ↦ hx' (congrArg Prod.fst h).symm⟩⟩
  obtain ⟨W, hWU, hWo, hW⟩ := mem_nhds_iff.1 hU
  exact hWU (isInducing_snd_of_indiscreteTopology.mem_of_isOpen_of_eq (a := (x', y))
    (b := (x, y)) hWo rfl hW)

/-- If `X` is indiscrete, then `X × Y` is limit point compact unless `X` has at most one point. -/
theorem subsingleton_or_limitPointCompact_prod_of_indiscreteTopology_left [IndiscreteTopology X] :
    Subsingleton X ∨ ∀ s : Set (X × Y), s.Infinite → ∃ p, AccPt p (𝓟 s) := by
  rcases subsingleton_or_nontrivial X with h | h
  exacts [Or.inl h, Or.inr fun _ hs ↦ exists_accPt_prod_of_indiscreteTopology_left hs.nonempty]

/-- A product with an indiscrete factor is quasi-sober if the other factor is: an irreducible
closed set of the product is the preimage of an irreducible closed set of the other factor, and
a generic point of the latter gives one of the former. -/
theorem quasiSober_prod_of_indiscreteTopology [IndiscreteTopology Y] [QuasiSober X] :
    QuasiSober (X × Y) where
  sober {S} hS hc := by
    obtain ⟨F, hF, rfl⟩ := isInducing_fst_of_indiscreteTopology.isClosed_iff.mp hc
    obtain ⟨⟨x, y⟩, -⟩ := hS.nonempty
    have : Nonempty Y := ⟨y⟩
    have hirr : IsIrreducible F := by
      have := hS.image Prod.fst continuous_fst.continuousOn
      rwa [image_preimage_eq F Prod.fst_surjective] at this
    obtain ⟨a, ha⟩ := QuasiSober.sober hirr hF
    refine ⟨(a, y), ?_⟩
    change closure {(a, y)} = _
    rw [isInducing_fst_of_indiscreteTopology.closure_eq_preimage_closure_image, image_singleton]
    exact congrArg _ ha.def

/-- The form for an indiscrete first factor. -/
theorem quasiSober_prod_of_indiscreteTopology_left [IndiscreteTopology X] [QuasiSober Y] :
    QuasiSober (X × Y) :=
  have : QuasiSober (Y × X) := quasiSober_prod_of_indiscreteTopology
  (Homeomorph.quasiSober_iff (Homeomorph.prodComm Y X)).mp this

end Indiscrete

end TopologyByExample.SatX1

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.SeparationPairs
section _Consolidated_011

/-!
# Covering properties and almost discrete spaces

For an almost discrete space, keep the nonisolated point and the clopen singletons.
This totally disconnected subspace has the homotopy type of the whole space,
even in the absence of separation axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Shrinking an increasing countable cover gives a closed shrinking. -/
theorem countablyParacompact_of_shrinking [ShrinkingSpace X] :
    CountablyParacompactSpace X := by
  have : NormalSpace X := normal_of_shrinking
  suffices CountablyMetacompactSpace X from countablyParacompactSpace_of_normal_countablyMetacompact
  apply countablyMetacompactSpace_of_exists_closed_shrinking
  intro G _ ho hu
  obtain ⟨W, hw, hc⟩ := ShrinkingSpace.shrink (range G) (forall_mem_range.mpr ho)
    (by rwa [sUnion_range])
  refine ⟨fun n ↦ closure (W (G n)), fun _ ↦ isClosed_closure,
    fun n ↦ (hw _ (mem_range_self n)).2, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hx⟩ := hc x
  exact mem_iUnion.mpr ⟨n, subset_closure hx⟩

/-- Each subspace is normal paracompact and hence collectionwise normal. -/
theorem hereditaryCollectionwise_of_completelyNormal_hereditaryParacompact
    [CompletelyNormalSpace X] [h : HereditarilyParacompactSpace X] :
    HereditarilyCollectionwiseNormalSpace X := by
  constructor
  intro D
  have := h.out D
  have : FullyT4Space D := fullyT4Space_of_normalSpace_of_paracompactSpace
  exact collectionwise_of_strongCollectionwise (X := D) (h := strongCollectionwise_of_fullyT4)

namespace AlmostDiscreteSpace

variable [AlmostDiscreteSpace X]

/-- Take one member around the nonisolated point and individual singletons elsewhere. -/
theorem ultraparacompact_pairs : UltraparacompactSpace X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  constructor
  intro U ho hc
  obtain ⟨S, hS, hp⟩ := Refinements.member hc p
  let V := insert S ((fun x ↦ ({x} : Set X)) '' Sᶜ)
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact ho _ hS
    exact hi x (fun he ↦ hx (he.symm ▸ hp))
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ S
    · exact mem_sUnion.mpr ⟨S, .inl rfl, hx⟩
    exact mem_sUnion.mpr ⟨{x}, .inr ⟨x, hx, rfl⟩, rfl⟩
  · rintro _ (rfl | ⟨x, _, rfl⟩)
    · exact ⟨_, hS, subset_rfl⟩
    obtain ⟨T, ht, hx⟩ := Refinements.member hc x
    exact ⟨T, ht, singleton_subset_iff.mpr hx⟩
  · rintro x _ ⟨(rfl | ⟨y, hy, rfl⟩), hx⟩ _ ⟨(rfl | ⟨z, hz, rfl⟩), hx'⟩ <;>
      grind

/-- The nonisolated point and the complement of its assigned set form a kernel. -/
theorem vanDouwen : VanDouwenDSpace X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  intro N hn
  let D := insert p (N p)ᶜ
  refine ⟨D, isOpen_compl_iff.mp (isOpen_of_forall_ne_isOpen_singleton hi (by simp [D])),
    isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · intro x hx
    by_cases h : x = p
    · subst x
      exact ⟨N p, (hn p).2, by ext y; simp [D]; grind⟩
    exact ⟨{x}, hi x h, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  · by_cases h : x ∈ N p
    · exact mem_iUnion₂.mpr ⟨p, .inl rfl, h⟩
    exact mem_iUnion₂.mpr ⟨x, .inr h, (hn x).1⟩

/-- The nonisolated point alone is a dispersion set. -/
theorem countableDispersion : HasCountableDispersionSet X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  have hd : IsDiscrete ({p}ᶜ : Set X) := isDiscrete_iff_forall_mem_exists_isOpen.mpr
    fun x hx ↦ ⟨{x}, hi x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  have : DiscreteTopology ({p}ᶜ : Set X) := hd.to_subtype
  exact ⟨{p}, countable_singleton _, totallyDisconnectedSpace_subtype_iff.mp inferInstance⟩

/-- At the nonisolated point use the given open set, elsewhere a singleton. -/
theorem monotonicallyNormal_pairs [T1Space X] : MonotonicallyNormalSpace X := by
  classical
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  refine { operator := ⟨fun x U ↦ if x = p then U else {x}, ?_, ?_⟩ }
  · intro x U ho hx
    dsimp only
    split
    · exact ⟨ho, hx⟩
    · exact ⟨hi x ‹x ≠ p›, rfl⟩
  · rintro x U _ hx y V _ hy ⟨z, hz, hz'⟩
    dsimp only at hz hz'
    split_ifs at hz hz' <;> grind

omit [AlmostDiscreteSpace X] in
private theorem clopen_or_specializes {p : X}
    (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X)) (x : X) :
    IsClopen ({x} : Set X) ∨ x ⤳ p := by
  by_cases h : x ⤳ p
  · exact .inr h
  refine .inl ⟨isClosed_of_closure_subset ?_, hi x (fun he ↦ h (he ▸ specializes_refl _))⟩
  intro y hy
  have hs := specializes_iff_mem_closure.mpr hy
  exact (show x = y from hs.mem_open (hi y fun e ↦ h (e ▸ hs)) rfl).symm

/-- Points outside the component of the nonisolated point are clopen singletons. -/
theorem connectedQuasicomponents : ConnectedQuasicomponents X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  constructor
  intro x y hy
  have hne : y ≠ x := fun e ↦ hy (e.symm ▸ mem_connectedComponent)
  rcases clopen_or_specializes hi x with hx | hx
  · exact ⟨_, hx, rfl, hne⟩
  rcases clopen_or_specializes hi y with hy' | hy'
  · exact ⟨_, hy'.compl, hne.symm, by simp⟩
  have hp {z : X} (h : z ⤳ p) : p ∈ connectedComponent z :=
    isClosed_connectedComponent.closure_subset
      (closure_mono (singleton_subset_iff.mpr mem_connectedComponent)
        (specializes_iff_mem_closure.mp h))
  exact (hy (by rw [connectedComponent_eq (hp hx), ← connectedComponent_eq (hp hy')]
                exact mem_connectedComponent)).elim

/-- A clopen singleton gives a strict unit, and otherwise there is a focal point. -/
theorem hSpace : AdmitsHSpaceStructure X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  by_cases h : ∃ x : X, IsClopen ({x} : Set X)
  · obtain ⟨x, hx⟩ := h
    exact admitsHSpace_of_clopen_sequence x (fun _ ↦ {x}) (fun _ ↦ hx) (fun _ ↦ rfl)
      (fun _ he ↦ ⟨0, he⟩)
  exact admitsHSpace_of_specializes p fun x ↦ (clopen_or_specializes hi x).resolve_left
    (fun hx ↦ h ⟨x, hx⟩)

/-- Collapsing the points specializing to the nonisolated point gives a homotopy
equivalence onto a nonempty totally separated subspace. -/
theorem homotopyEquiv : ∃ Y : Set X, Nonempty Y ∧ TotallySeparatedSpace Y ∧
    Nonempty (ContinuousMap.HomotopyEquiv X Y) := by
  classical
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  let Y := {x : X | x = p ∨ IsClopen ({x} : Set X)}
  have hp : p ∈ Y := Or.inl rfl
  refine ⟨Y, ⟨⟨p, hp⟩⟩, totallySeparatedSpace_iff_exists_isClopen.mpr ?_, ?_⟩
  · intro x y h
    have hne : x.val ≠ y.val := fun e ↦ h (Subtype.ext e)
    rcases x.property with hx | hx
    · have hy := y.property.resolve_left fun e ↦ hne (hx.trans e.symm)
      exact ⟨_, hy.compl.preimage continuous_subtypeVal, hne, fun h ↦ h rfl⟩
    exact ⟨_, hx.preimage continuous_subtypeVal, rfl, hne.symm⟩
  let r (x : X) := if x ∈ Y then x else p
  have hs (x : X) : x ⤳ r x := by
    unfold r
    split
    · exact specializes_refl _
    · exact (clopen_or_specializes hi x).resolve_left fun h ↦ ‹x ∉ Y› (.inr h)
  have hr : Continuous r := by
    apply continuous_def.mpr
    intro U ho
    by_cases h : p ∈ U
    · have he : r ⁻¹' U = U := by
        ext x
        exact ⟨(hs x).mem_open ho, fun hx ↦ by change r x ∈ U; unfold r; split <;> assumption⟩
      rwa [he]
    exact isOpen_of_forall_ne_isOpen_singleton hi (by simp [r, h])
  have hm (x : X) : r x ∈ Y := by unfold r; split <;> assumption
  let f : C(X, Y) := ⟨fun x ↦ ⟨r x, hm x⟩, hr.subtype_mk hm⟩
  let g : C(Y, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have he : f.comp g = ContinuousMap.id Y := by
    ext x
    exact ite_eq_left x.property
  exact ⟨f, g, (HomotopyMore.jump (f := ContinuousMap.id X) (g := g.comp f) hs).symm,
    he.symm ▸ ContinuousMap.Homotopic.refl _⟩

/-- The fundamental groups are trivial. -/
theorem fundamental (x : X) : Subsingleton (FundamentalGroup X x) := by
  obtain ⟨Y, -, ht, ⟨e⟩⟩ := homotopyEquiv (X := X)
  have := TotallyPathDisconnectedSpace.subsingleton_fundamentalGroup (e x)
  exact (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e x).injective.subsingleton

/-- The fundamental groups are abelian. -/
theorem abelian : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (fundamental x).elim _ _⟩

/-- The fundamental groups are finite. -/
theorem finitePiOne : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := fundamental x; infer_instance⟩

/-- The fundamental groups have no torsion. -/
theorem torsionFreePiOne : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (fundamental x).elim _ _⟩

/-- The higher homotopy groups are trivial. -/
theorem aspherical : AsphericalSpace X := by
  obtain ⟨Y, -, ht, ⟨e⟩⟩ := homotopyEquiv (X := X)
  have : AsphericalSpace Y := TotallyPathDisconnectedSpace.asphericalSpace
  exact CWComplexes.asphericalSpace_of_homotopyEquiv e

/-- First integral singular homology vanishes. -/
theorem trivialFirst : TrivialFirstHomologySpace X := by
  obtain ⟨Y, -, ht, ⟨e⟩⟩ := homotopyEquiv (X := X)
  exact (CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr
    TotallyPathDisconnectedSpace.trivialFirstHomologySpace

/-- Singular homology has no torsion. -/
theorem torsionFree : TorsionFreeHomologySpace X := by
  obtain ⟨Y, -, ht, ⟨e⟩⟩ := homotopyEquiv (X := X)
  exact (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr
    TotallyPathDisconnectedSpace.torsionFreeHomologySpace

/-- The Euler characteristic cannot vanish. -/
theorem not_eulerZero : ¬ EulerCharacteristicZeroSpace X := by
  obtain ⟨Y, hn, ht, ⟨e⟩⟩ := homotopyEquiv (X := X)
  exact mt (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mp
    TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace

end AlmostDiscreteSpace

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.SumWeakSeparationTransfers
section _Consolidated_012

/-!
# Transfer theorems for disjoint sums

For the disjoint sum `X ⊕ Y`:

* `X ⊕ Y` is `k₂`-Hausdorff iff `X` and `Y` are;
* `X ⊕ Y` is weak Hausdorff iff `X` and `Y` are;
* `X ⊕ Y` is developable (a Moore space) iff `X` and `Y` are;
* `X ⊕ Y` has open path components (every point has a path connected neighbourhood) iff `X` and
  `Y` do.

Also, a totally path disconnected space with a path connected neighbourhood of each point is
discrete.

The `k₂`-Hausdorff and weak Hausdorff statements are about maps from compact Hausdorff spaces
`K`; a map `K → X ⊕ Y` is split along the clopen sets of points sent to each summand.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Splitting maps into a sum -/

/-- A continuous map into a sum, restricted to a set sent into the left summand, corestricts to
that summand. -/
theorem exists_lift_left {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y} (hf : Continuous f)
    (S : Set K) (hS : ∀ k ∈ S, ∃ x, f k = Sum.inl x) :
    ∃ fX : S → X, Continuous fX ∧ ∀ k : S, f k = Sum.inl (fX k) := by
  choose g hg using hS
  refine ⟨fun k ↦ g k.val k.property, ?_, fun k ↦ hg k.val k.property⟩
  rw [(Topology.IsEmbedding.inl (X := X) (Y := Y)).continuous_iff]
  have : (Sum.inl ∘ fun k : S ↦ g k.val k.property) = f ∘ Subtype.val := by
    funext k; exact (hg k.val k.property).symm
  rw [this]
  exact hf.comp continuous_subtypeVal

/-- A continuous map into a sum, restricted to a set sent into the right summand, corestricts to
that summand. -/
theorem exists_lift_right {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y} (hf : Continuous f)
    (S : Set K) (hS : ∀ k ∈ S, ∃ y, f k = Sum.inr y) :
    ∃ fY : S → Y, Continuous fY ∧ ∀ k : S, f k = Sum.inr (fY k) := by
  choose g hg using hS
  refine ⟨fun k ↦ g k.val k.property, ?_, fun k ↦ hg k.val k.property⟩
  rw [(Topology.IsEmbedding.inr (X := X) (Y := Y)).continuous_iff]
  have : (Sum.inr ∘ fun k : S ↦ g k.val k.property) = f ∘ Subtype.val := by
    funext k; exact (hg k.val k.property).symm
  rw [this]
  exact hf.comp continuous_subtypeVal

/-- The set of points sent into the left summand is closed. -/
theorem isClosed_preimage_range_inl {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y}
    (hf : Continuous f) : IsClosed (f ⁻¹' range (Sum.inl : X → X ⊕ Y)) :=
  isClopen_range_inl.isClosed.preimage hf

/-- The set of points sent into the right summand is closed. -/
theorem isClosed_preimage_range_inr {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y}
    (hf : Continuous f) : IsClosed (f ⁻¹' range (Sum.inr : Y → X ⊕ Y)) :=
  isClopen_range_inr.isClosed.preimage hf

/-! ### `k₂`-Hausdorff -/

section SameUniverse

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

open CompactTests in
/-- The coincidence set of two maps that both land in the left summand on a closed set `S` is
closed in `S`, when the left summand is `k₂`-Hausdorff. -/
theorem isClosed_coincidence_left [KTwoHausdorff X] {K : Type u} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f g : K → X ⊕ Y} (hf : Continuous f) (hg : Continuous g)
    {S : Set K} (hS : IsClosed S) (hfS : ∀ k ∈ S, ∃ x, f k = Sum.inl x)
    (hgS : ∀ k ∈ S, ∃ x, g k = Sum.inl x) : IsClosed ({k | f k = g k} ∩ S) := by
  obtain ⟨fX, hfX, hfe⟩ := exists_lift_left hf S hfS
  obtain ⟨gX, hgX, hge⟩ := exists_lift_left hg S hgS
  have : CompactSpace S := isCompact_iff_compactSpace.mp hS.isCompact
  have h := KTwoHausdorff.out (X := X) S fX gX hfX hgX
  have himg : {k | f k = g k} ∩ S = Subtype.val '' {k : S | fX k = gX k} := by
    ext k
    constructor
    · rintro ⟨hk, hk₁⟩
      refine ⟨⟨k, hk₁⟩, ?_, rfl⟩
      exact Sum.inl_injective ((hfe ⟨k, hk₁⟩).symm.trans (hk.trans (hge ⟨k, hk₁⟩)))
    · rintro ⟨k, hk, rfl⟩
      exact ⟨(hfe k).trans ((congrArg Sum.inl hk).trans (hge k).symm), k.property⟩
  rw [himg]
  exact hS.isClosedEmbedding_subtypeVal.isClosedMap _ h

open CompactTests in
/-- The coincidence set of two maps that both land in the right summand on a closed set `S` is
closed in `S`, when the right summand is `k₂`-Hausdorff. -/
theorem isClosed_coincidence_right [KTwoHausdorff Y] {K : Type u} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f g : K → X ⊕ Y} (hf : Continuous f) (hg : Continuous g)
    {S : Set K} (hS : IsClosed S) (hfS : ∀ k ∈ S, ∃ y, f k = Sum.inr y)
    (hgS : ∀ k ∈ S, ∃ y, g k = Sum.inr y) : IsClosed ({k | f k = g k} ∩ S) := by
  obtain ⟨fY, hfY, hfe⟩ := exists_lift_right hf S hfS
  obtain ⟨gY, hgY, hge⟩ := exists_lift_right hg S hgS
  have : CompactSpace S := isCompact_iff_compactSpace.mp hS.isCompact
  have h := KTwoHausdorff.out (X := Y) S fY gY hfY hgY
  have himg : {k | f k = g k} ∩ S = Subtype.val '' {k : S | fY k = gY k} := by
    ext k
    constructor
    · rintro ⟨hk, hk₁⟩
      refine ⟨⟨k, hk₁⟩, ?_, rfl⟩
      exact Sum.inr_injective ((hfe ⟨k, hk₁⟩).symm.trans (hk.trans (hge ⟨k, hk₁⟩)))
    · rintro ⟨k, hk, rfl⟩
      exact ⟨(hfe k).trans ((congrArg Sum.inr hk).trans (hge k).symm), k.property⟩
  rw [himg]
  exact hS.isClosedEmbedding_subtypeVal.isClosedMap _ h

open CompactTests in
/-- A disjoint sum of `k₂`-Hausdorff spaces is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_sum [KTwoHausdorff X] [KTwoHausdorff Y] : KTwoHausdorff (X ⊕ Y) := by
  constructor
  intro K _ _ _ f g hf hg
  have hc₁ : IsClosed (f ⁻¹' range Sum.inl ∩ g ⁻¹' range Sum.inl) :=
    (isClosed_preimage_range_inl hf).inter (isClosed_preimage_range_inl hg)
  have hc₂ : IsClosed (f ⁻¹' range Sum.inr ∩ g ⁻¹' range Sum.inr) :=
    (isClosed_preimage_range_inr hf).inter (isClosed_preimage_range_inr hg)
  have hZ : {x | f x = g x} =
      ({x | f x = g x} ∩ (f ⁻¹' range Sum.inl ∩ g ⁻¹' range Sum.inl)) ∪
      ({x | f x = g x} ∩ (f ⁻¹' range Sum.inr ∩ g ⁻¹' range Sum.inr)) := by
    ext k
    constructor
    · intro hk
      rcases hf' : f k with a | b
      · exact Or.inl ⟨hk, ⟨a, hf'.symm⟩, ⟨a, by rw [← hk, hf']⟩⟩
      · exact Or.inr ⟨hk, ⟨b, hf'.symm⟩, ⟨b, by rw [← hk, hf']⟩⟩
    · rintro (h | h) <;> exact h.1
  rw [hZ]
  refine IsClosed.union (isClosed_coincidence_left hf hg hc₁ ?_ ?_)
    (isClosed_coincidence_right hf hg hc₂ ?_ ?_)
  · intro k hk; obtain ⟨x, hx⟩ := hk.1; exact ⟨x, hx.symm⟩
  · intro k hk; obtain ⟨x, hx⟩ := hk.2; exact ⟨x, hx.symm⟩
  · intro k hk; obtain ⟨x, hx⟩ := hk.1; exact ⟨x, hx.symm⟩
  · intro k hk; obtain ⟨x, hx⟩ := hk.2; exact ⟨x, hx.symm⟩

open CompactTests in
/-- A summand of a `k₂`-Hausdorff sum is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_left_of_sum [KTwoHausdorff (X ⊕ Y)] : KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  have h := KTwoHausdorff.out (X := X ⊕ Y) K (Sum.inl ∘ f) (Sum.inl ∘ g)
    ((continuous_inl (X := X) (Y := Y)).comp hf) ((continuous_inl (X := X) (Y := Y)).comp hg)
  convert h using 2
  ext k
  simp [Sum.inl_injective.eq_iff]

open CompactTests in
/-- A summand of a `k₂`-Hausdorff sum is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_right_of_sum [KTwoHausdorff (X ⊕ Y)] : KTwoHausdorff Y := by
  constructor
  intro K _ _ _ f g hf hg
  have h := KTwoHausdorff.out (X := X ⊕ Y) K (Sum.inr ∘ f) (Sum.inr ∘ g)
    ((continuous_inr (X := X) (Y := Y)).comp hf) ((continuous_inr (X := X) (Y := Y)).comp hg)
  convert h using 2
  ext k
  simp [Sum.inr_injective.eq_iff]

open CompactTests in
/-- A disjoint sum is `k₂`-Hausdorff iff both summands are. -/
theorem kTwoHausdorff_sum_iff :
    KTwoHausdorff (X ⊕ Y) ↔ KTwoHausdorff X ∧ KTwoHausdorff Y :=
  ⟨fun _ ↦ ⟨kTwoHausdorff_left_of_sum (X := X) (Y := Y),
      kTwoHausdorff_right_of_sum (X := X) (Y := Y)⟩,
    fun ⟨_, _⟩ ↦ kTwoHausdorff_sum⟩

/-! ### Weak Hausdorff -/

/-- A disjoint sum of weak Hausdorff spaces is weak Hausdorff. -/
theorem weakHausdorff_sum [WeakHausdorffSpace X] [WeakHausdorffSpace Y] :
    WeakHausdorffSpace (X ⊕ Y) := by
  constructor
  intro K _ _ _ g hg
  have hc₁ : IsClosed (g ⁻¹' range Sum.inl) := isClosed_preimage_range_inl hg
  have hc₂ : IsClosed (g ⁻¹' range Sum.inr) := isClosed_preimage_range_inr hg
  obtain ⟨gX, hgX, hge⟩ := exists_lift_left hg (g ⁻¹' range Sum.inl) (fun k hk ↦ by
    obtain ⟨x, hx⟩ := hk; exact ⟨x, hx.symm⟩)
  obtain ⟨gY, hgY, hge'⟩ := exists_lift_right hg (g ⁻¹' range Sum.inr) (fun k hk ↦ by
    obtain ⟨x, hx⟩ := hk; exact ⟨x, hx.symm⟩)
  have : CompactSpace (g ⁻¹' range Sum.inl : Set K) :=
    isCompact_iff_compactSpace.mp hc₁.isCompact
  have : CompactSpace (g ⁻¹' range Sum.inr : Set K) :=
    isCompact_iff_compactSpace.mp hc₂.isCompact
  have h₁ := WeakHausdorffSpace.out _ gX hgX
  have h₂ := WeakHausdorffSpace.out _ gY hgY
  have hr : range g = Sum.inl '' range gX ∪ Sum.inr '' range gY := by
    ext z
    constructor
    · rintro ⟨k, rfl⟩
      rcases hk : g k with a | b
      · left
        have h1 : g k ∈ range (Sum.inl : X → X ⊕ Y) := ⟨a, hk.symm⟩
        refine ⟨gX ⟨k, h1⟩, ⟨⟨k, h1⟩, rfl⟩, ?_⟩
        rw [← hge ⟨k, h1⟩]
        exact hk.symm ▸ rfl
      · right
        have h1 : g k ∈ range (Sum.inr : Y → X ⊕ Y) := ⟨b, hk.symm⟩
        refine ⟨gY ⟨k, h1⟩, ⟨⟨k, h1⟩, rfl⟩, ?_⟩
        rw [← hge' ⟨k, h1⟩]
        exact hk.symm ▸ rfl
    · rintro (⟨a, ⟨k, rfl⟩, rfl⟩ | ⟨b, ⟨k, rfl⟩, rfl⟩)
      · exact ⟨k, hge k⟩
      · exact ⟨k, hge' k⟩
  rw [hr]
  exact (IsClosedEmbedding.inl.isClosedMap _ h₁).union (IsClosedEmbedding.inr.isClosedMap _ h₂)

/-- A summand of a weak Hausdorff sum is weak Hausdorff. -/
theorem weakHausdorff_left_of_sum [WeakHausdorffSpace (X ⊕ Y)] : WeakHausdorffSpace X := by
  constructor
  intro K _ _ _ g hg
  have h := WeakHausdorffSpace.out K ((Sum.inl : X → X ⊕ Y) ∘ g)
    ((continuous_inl (X := X) (Y := Y)).comp hg)
  have : range g = (Sum.inl : X → X ⊕ Y) ⁻¹' range ((Sum.inl : X → X ⊕ Y) ∘ g) := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k, rfl⟩
    · rintro ⟨k, hk⟩; exact ⟨k, Sum.inl_injective hk⟩
  rw [this]
  exact h.preimage (continuous_inl (X := X) (Y := Y))

/-- A summand of a weak Hausdorff sum is weak Hausdorff. -/
theorem weakHausdorff_right_of_sum [WeakHausdorffSpace (X ⊕ Y)] : WeakHausdorffSpace Y := by
  constructor
  intro K _ _ _ g hg
  have h := WeakHausdorffSpace.out K ((Sum.inr : Y → X ⊕ Y) ∘ g)
    ((continuous_inr (X := X) (Y := Y)).comp hg)
  have : range g = (Sum.inr : Y → X ⊕ Y) ⁻¹' range ((Sum.inr : Y → X ⊕ Y) ∘ g) := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k, rfl⟩
    · rintro ⟨k, hk⟩; exact ⟨k, Sum.inr_injective hk⟩
  rw [this]
  exact h.preimage (continuous_inr (X := X) (Y := Y))

/-- A disjoint sum is weak Hausdorff iff both summands are. -/
theorem weakHausdorff_sum_iff :
    WeakHausdorffSpace (X ⊕ Y) ↔ WeakHausdorffSpace X ∧ WeakHausdorffSpace Y :=
  ⟨fun _ ↦ ⟨weakHausdorff_left_of_sum (X := X) (Y := Y),
    weakHausdorff_right_of_sum (X := X) (Y := Y)⟩,
    fun ⟨_, _⟩ ↦ weakHausdorff_sum⟩

end SameUniverse

end TopologyByExample.SatX2

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.VectorDowker
section _Consolidated_013

/-!
# Countable paracompactness of normal real topological vector spaces

A scalar function that respects short translations along a line gives a closed
product neighbourhood with an interval factor. Apply Dowker's criterion twice
and cover the space by countably many dilates of this neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology Set Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.RealVectorTopologySpace

variable {E : Type*} [TopologicalSpace E]

section Product

variable [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

private theorem bump_away (v : E) (hv : ∃ W : Set E, IsOpen W ∧ (0 : E) ∈ W ∧ v ∉ W) :
    ∃ g : E → ℝ, Continuous g ∧ ∀ᶠ x in 𝓝 (0 : E), g x < 1 / 4 ∧
      ∀ t : ℝ, 2 ≤ |t| → |t| ≤ 4 → 3 / 4 < g (x - t • v) := by
  let K := {t : ℝ | 2 ≤ |t| ∧ |t| ≤ 4}
  have hk : IsCompact K := by
    have he : K = Icc (-4 : ℝ) 4 ∩ {t | 2 ≤ |t|} := by
      ext
      simp [K, abs_le, and_comm]
    rw [he]
    exact isCompact_Icc.inter_right (isClosed_le continuous_const continuous_id.abs)
  obtain ⟨W, hW, hw, hv⟩ := hv
  obtain ⟨D, T, hD, _, hd, ht, hs⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (0 : E))) (isCompact_Icc (a := (-1 : ℝ)) (b := 1))
    (hW.preimage (continuous_snd.smul continuous_fst)) (by
      rintro ⟨x, t⟩ ⟨hx, _⟩
      obtain rfl := mem_singleton_iff.mp hx
      change t • (0 : E) ∈ W
      rwa [smul_zero])
  have : RealVectorTopologySpace E := ⟨⟨_, _, inferInstance, inferInstance⟩⟩
  have : AdmitsTopologicalGroupStructure E := group_of_vector
  have : CompletelyRegularSpace E := completelyRegularSpace_of_admitsGroup
  obtain ⟨u, hu, huZ, hu1⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen (0 : E) D hD (hd rfl)
  let g (x : E) := (u x).val
  have hg : Continuous g := continuous_subtypeVal.comp hu
  have h0 (t : ℝ) (h : t ∈ K) : g (0 - t • v) = 1 := by
    have ht' : 2 ≤ |t| := h.1
    have hn : -t ≠ 0 := neg_ne_zero.mpr (abs_pos.mp (by linarith))
    have hit : (-t)⁻¹ ∈ Icc (-1 : ℝ) 1 := by
      apply abs_le.mp
      rw [abs_inv, abs_neg]
      exact inv_le_one_of_one_le₀ (by linarith)
    have hne : (0 : E) - t • v ∉ D := by
      intro he
      have hmem : (-t)⁻¹ • ((0 : E) - t • v) ∈ W :=
        hs (a := (0 - t • v, (-t)⁻¹)) ⟨he, ht hit⟩
      rw [zero_sub, ← neg_smul, inv_smul_smul₀ hn] at hmem
      exact hv hmem
    exact congrArg Subtype.val (show u _ = (1 : I) from hu1 hne)
  have hu : IsOpen {p : E × ℝ | 3 / 4 < g (p.1 - p.2 • v)} :=
    isOpen_lt continuous_const (hg.comp
      (continuous_fst.sub (continuous_snd.smul continuous_const)))
  obtain ⟨U, _, ho, _, hu0, ht, hsub⟩ := generalized_tube_lemma isCompact_singleton hk hu
    (show ({0} : Set E) ×ˢ K ⊆ _ from by
      rintro ⟨x, t⟩ ⟨hx, ht⟩
      obtain rfl := mem_singleton_iff.mp hx
      change 3 / 4 < g (0 - t • v)
      rw [h0 t ht]
      norm_num)
  have hg0 : g 0 < 1 / 4 := by norm_num [g, huZ]
  refine ⟨g, hg, ?_⟩
  filter_upwards [ho.mem_nhds (hu0 rfl),
    (isOpen_lt hg continuous_const).mem_nhds hg0] with x hx hgx
  exact ⟨hgx, fun t h₁ h₂ ↦ hsub (a := (x, t)) ⟨hx, ht ⟨h₁, h₂⟩⟩⟩

/-- A continuous real coordinate, respecting translations of size at most one
along a vector distinguishable from the origin. -/
theorem local_coordinate (v : E) (hv : ∃ W : Set E, IsOpen W ∧ (0 : E) ∈ W ∧ v ∉ W) :
    ∃ F : E → ℝ, Continuous F ∧ F 0 = 1 / 2 ∧ ∀ᶠ x in 𝓝 (0 : E),
      ∀ s : ℝ, |s| ≤ 1 → F (x + s • v) = F x + s := by
  obtain ⟨g, hg, hn⟩ := bump_away v hv
  let P (x : E) (t : ℝ) := t - 8 * g (x - t • v)
  let K := Icc (-3 : ℝ) 3
  let f (x : E) := sSup (P x '' K)
  have hp : Continuous (Function.uncurry P) :=
    continuous_snd.sub (continuous_const.mul (hg.comp
      (continuous_fst.sub (continuous_snd.smul continuous_const))))
  have hc : Continuous f := isCompact_Icc.continuous_sSup hp
  have mx (x) : ∃ t ∈ K, f x = P x t ∧ ∀ s ∈ K, P x s ≤ P x t :=
    isCompact_Icc.exists_sSup_image_eq_and_ge (nonempty_Icc.mpr (by norm_num))
      (hp.comp (Continuous.prodMk_right x)).continuousOn
  refine ⟨fun x ↦ f x - f 0 + 1 / 2, (hc.sub continuous_const).add continuous_const, by ring, ?_⟩
  filter_upwards [hn] with x hx
  have good (s : ℝ) (hs : |s| ≤ 1) :
      ∃ r : ℝ, |r| < 2 ∧ f (x + s • v) = P x r + s := by
    obtain ⟨t, ht, he, hm⟩ := mx (x + s • v)
    have hh := hm s (abs_le.mp (show |s| ≤ 3 by linarith))
    have eq : x + s • v - t • v = x - (t - s) • v := by rw [sub_smul]; abel
    unfold P at hh he
    rw [add_sub_cancel_right, eq] at hh
    have hts : |t - s| < 2 := by
      by_contra! hh'
      have hb : |t - s| ≤ 4 := by
        have := abs_le.mpr (show -3 ≤ t ∧ t ≤ 3 from ht)
        linarith [abs_sub_le t 0 s, show |t-0| = |t| by simp, show |0-s| = |s| by simp]
      linarith [hx.1, hx.2 _ hh' hb, (abs_le.mp hs).1, ht.2]
    exact ⟨t - s, hts, by rw [he, eq]; unfold P; ring⟩
  have bound (s r : ℝ) (hs : |s| ≤ 1) (hr : |r| < 2) :
      P x r + s ≤ f (x + s • v) := by
    obtain ⟨t, ht, he, hm⟩ := mx (x + s • v)
    have hsr : |s + r| ≤ 3 := by linarith [abs_add_le s r]
    rw [he]
    refine le_trans (le_of_eq ?_) (hm (s + r) (abs_le.mp hsr))
    unfold P
    rw [add_smul, show x + s • v - (s • v + r • v) = x - r • v by abel]
    ring
  intro s hs
  obtain ⟨r, hr, he⟩ := good s hs
  obtain ⟨b, hb, he'⟩ := good 0 (by simp)
  have hf := bound 0 r (by simp) hr
  have hf' := bound s b hs hb
  simp only [zero_smul, add_zero] at hf he'
  linarith

/-- An interval factor on a closed neighbourhood of zero. -/
theorem interval_neighbourhood [NontrivialTopology E] :
    ∃ (B : Set E) (i : B × I → E), IsClosed B ∧ IsClosedEmbedding i ∧ range i ∈ 𝓝 0 := by
  obtain ⟨v, hv⟩ : ∃ v : E, ∃ W : Set E, IsOpen W ∧ (0 : E) ∈ W ∧ v ∉ W := by
    by_contra! h
    apply NontrivialTopology.ne_top E
    apply top_unique
    intro A ha
    rw [TopologicalSpace.isOpen_top_iff]
    rcases A.eq_empty_or_nonempty with he | ⟨a, ha'⟩
    · exact Or.inl he
    right
    refine eq_univ_of_forall fun x ↦ ?_
    have hm : a + (x - a) ∈ A := h (x - a) _ (ha.preimage
      (continuous_const.add continuous_id)) (by change a + 0 ∈ A; simpa using ha')
    simpa [add_comm] using hm
  obtain ⟨F, hF, h0, hn⟩ := local_coordinate v hv
  let B := {y : E | ∀ s : I, F (y + (s : ℝ) • v) = s}
  have hb : IsClosed B := by
    simp only [B, ofPred_forall]
    exact isClosed_iInter fun s ↦ isClosed_eq
      (hF.comp (continuous_id.add continuous_const)) continuous_const
  let i (p : B × I) := p.1.val + (p.2 : ℝ) • v
  let j (x : E) := (x - F x • v, F x)
  have hi : Continuous i := (continuous_subtypeVal.comp continuous_fst).add
    ((continuous_subtypeVal.comp continuous_snd).smul continuous_const)
  have hj : Continuous j := (continuous_id.sub (hF.smul continuous_const)).prodMk hF
  have he : j ∘ i = Prod.map Subtype.val Subtype.val := by
    funext ⟨y, s⟩
    simp [j, i, y.property s]
  have hr : range i = j ⁻¹' (B ×ˢ Icc 0 1) := by
    ext x
    constructor
    · rintro ⟨p, rfl⟩
      change (j ∘ i) p ∈ B ×ˢ Icc 0 1
      rw [he]
      exact ⟨p.1.property, p.2.property⟩
    · rintro ⟨hy, ht⟩
      exact ⟨(⟨x - F x • v, hy⟩, ⟨F x, ht⟩), sub_add_cancel x _⟩
  refine ⟨B, i, hb, ⟨IsEmbedding.of_comp hi hj ?_, ?_⟩, ?_⟩
  · rw [he]
    exact IsEmbedding.prodMap IsEmbedding.subtypeVal IsEmbedding.subtypeVal
  · rw [hr]
    exact (hb.prod isClosed_Icc).preimage hj
  · rw [hr]
    have hm : ∀ᶠ x in 𝓝 (0 : E), F x ∈ Ioo 0 1 :=
      (isOpen_Ioo.preimage hF).mem_nhds (by simp [h0]; norm_num)
    filter_upwards [hm, hn] with x hx h
    refine ⟨?_, Ioo_subset_Icc_self hx⟩
    intro t
    change F (x - F x • v + (t : ℝ) • v) = t
    have ht : |(t : ℝ) - F x| ≤ 1 := by
      rw [abs_le]
      constructor <;> linarith [hx.1, hx.2, t.property.1, t.property.2]
    rw [show x - F x • v + (t : ℝ) • v = x + ((t : ℝ) - F x) • v by rw [sub_smul]; abel,
      h _ ht]
    ring

private theorem countable_dilates [NormalSpace E] [NontrivialTopology E] :
    CountablyParacompactSpace E := by
  obtain ⟨B, i, hb, hi, hn⟩ := interval_neighbourhood (E := E)
  have : NormalSpace B := hb.isClosedEmbedding_subtypeVal.normalSpace
  have : NormalSpace (B × I) := hi.normalSpace
  have : CountablyParacompactSpace B :=
    countablyParacompactSpace_of_normalSpace_prod_unitInterval
  have : NormalSpace (B × I × I) := normalSpace_prod_of_countablyParacompactSpace
  have : NormalSpace ((B × I) × I) :=
    (Homeomorph.prodAssoc B I I).isClosedEmbedding.normalSpace
  have : CountablyParacompactSpace (B × I) :=
    countablyParacompactSpace_of_normalSpace_prod_unitInterval
  let d (n : ℕ) : B × I → E :=
    Homeomorph.smulOfNeZero ((n : ℝ) + 1) (by positivity) ∘ i
  have hd (n) : IsClosedEmbedding (d n) :=
    (Homeomorph.smulOfNeZero ((n : ℝ) + 1) (by positivity)).isClosedEmbedding.comp hi
  have : CountablyMetacompactSpace E := by
    refine countablyMetacompactSpace_of_countable_closed_cover (fun n ↦ range (d n))
      (fun n ↦ (hd n).isClosed_range) (eq_univ_of_forall fun x ↦ ?_) fun n ↦ ?_
    · have ht : Tendsto (fun n : ℕ ↦ (1 / ((n : ℝ) + 1)) • x) atTop (𝓝 (0 : E)) := by
        simpa only [zero_smul] using
          ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul (tendsto_const_nhds (x := x)))
      obtain ⟨n, y, hy⟩ := (ht.eventually hn).exists
      refine mem_iUnion.mpr ⟨n, y, ?_⟩
      change ((n : ℝ) + 1) • i y = x
      rw [hy, one_div, smul_inv_smul₀ (by positivity)]
    · have : CountablyParacompactSpace (range (d n)) :=
        (hd n).isEmbedding.toHomeomorph.symm.isClosedEmbedding.countablyParacompactSpace
      infer_instance
  exact countablyParacompactSpace_of_normal_countablyMetacompact

end Product

/-- No normal real topological vector space is Dowker. -/
theorem countably_paracompact [NormalSpace E] [h : RealVectorTopologySpace E] :
    CountablyParacompactSpace E := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  rcases indiscrete_or_nontrivial E with h | h
  · infer_instance
  · exact countable_dilates

end TopologyByExample.RealVectorTopologySpace

end

end _Consolidated_013
