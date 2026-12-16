/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakProducts
public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Spaces.OpcSequentialFan
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Spaces.VanMillPolBaire.BaireStationary
public import TopologyByExample.Spaces.VanMillPolBaire.Product
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CardinalityTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DensePointMetacompact
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.ExactCardinalityTransfers
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Operators.ConsolidatedPart03`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Operators.CoreCardinalityTransfers
section _Consolidated_001

/-!
# Bidirectional cardinality transfers under core operators

Reflection and equivalence lemmas for cardinality bounds (`#X ≤ 2^𝔠`, `#X = 𝔠`, `#X < 𝔠`)
under sums, products, open and closed extensions, one-point compactifications, and countable
powers.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.CoreCardinalityTransfers

universe u v

private theorem aleph0_le_two_power_continuum : ℵ₀ ≤ (2 : Cardinal.{u}) ^ 𝔠 :=
  aleph0_le_continuum.trans (cantor 𝔠).le

/-- Cardinality at most `2^𝔠` passes along any injection. -/
theorem cardinalityAtMostTwoToContinuum_of_injective {X : Type u} {Y : Type v}
    {f : X → Y} (hf : Function.Injective f) (hY : CardinalityAtMostTwoToContinuum Y) :
    CardinalityAtMostTwoToContinuum X := by
  unfold CardinalityAtMostTwoToContinuum at *
  have h1 : Cardinal.lift.{v} #X ≤ Cardinal.lift.{u} #Y := Cardinal.lift_mk_le'.2 ⟨⟨f, hf⟩⟩
  have h2 : Cardinal.lift.{u} #Y ≤ Cardinal.lift.{u} ((2 : Cardinal.{v}) ^ 𝔠) :=
    Cardinal.lift_le.2 hY
  have h3 := h1.trans h2
  rw [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum] at h3
  have h4 : Cardinal.lift.{v} #X ≤ Cardinal.lift.{v} ((2 : Cardinal.{u}) ^ 𝔠) := by
    simpa [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum] using h3
  exact Cardinal.lift_le.1 h4

/-- A disjoint sum has cardinality at most `2^𝔠` iff both summands do. -/
theorem cardinalityAtMostTwoToContinuum_sum_iff {X : Type u} {Y : Type v} :
    CardinalityAtMostTwoToContinuum (X ⊕ Y) ↔
      CardinalityAtMostTwoToContinuum X ∧ CardinalityAtMostTwoToContinuum Y := by
  constructor
  · intro h
    exact ⟨cardinalityAtMostTwoToContinuum_of_injective Sum.inl_injective h,
      cardinalityAtMostTwoToContinuum_of_injective Sum.inr_injective h⟩
  · rintro ⟨hX, hY⟩
    unfold CardinalityAtMostTwoToContinuum at *
    rw [mk_sum]
    have hX' : Cardinal.lift.{v} #X ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
      simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{v}.2 hX
    have hY' : Cardinal.lift.{u} #Y ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
      simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{u}.2 hY
    exact (add_le_add hX' hY').trans_eq (add_eq_self aleph0_le_two_power_continuum)

/-- A product of two spaces each of cardinality at most `2^𝔠` has cardinality at most `2^𝔠`. -/
theorem cardinalityAtMostTwoToContinuum_prod_univ {X : Type u} {Y : Type v}
    (hX : CardinalityAtMostTwoToContinuum X) (hY : CardinalityAtMostTwoToContinuum Y) :
    CardinalityAtMostTwoToContinuum (X × Y) := by
  unfold CardinalityAtMostTwoToContinuum at *
  rw [mk_prod]
  have hX' : Cardinal.lift.{v} #X ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
    simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{v}.2 hX
  have hY' : Cardinal.lift.{u} #Y ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
    simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{u}.2 hY
  exact (mul_le_mul' hX' hY').trans_eq (mul_eq_self aleph0_le_two_power_continuum)

/-- A product of nonempty spaces has cardinality at most `2^𝔠` iff both factors do. -/
theorem cardinalityAtMostTwoToContinuum_prod_iff {X : Type u} {Y : Type v}
    [Nonempty X] [Nonempty Y] :
    CardinalityAtMostTwoToContinuum (X × Y) ↔
      CardinalityAtMostTwoToContinuum X ∧ CardinalityAtMostTwoToContinuum Y := by
  constructor
  · intro h
    refine ⟨cardinalityAtMostTwoToContinuum_of_injective (f := fun x ↦ (x, Classical.arbitrary Y))
        (fun _ _ hxy ↦ (Prod.mk.inj hxy).1) h,
      cardinalityAtMostTwoToContinuum_of_injective (f := fun y ↦ (Classical.arbitrary X, y))
        (fun _ _ hxy ↦ (Prod.mk.inj hxy).2) h⟩
  · rintro ⟨hX, hY⟩
    exact cardinalityAtMostTwoToContinuum_prod_univ hX hY

/-- An open extension has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_openExtension_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (OpenExtension X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (Option.some_injective X),
    cardinalityAtMostTwoToContinuum_openExtension⟩

/-- A closed extension has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_closedExtension_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (ClosedExtension X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (Option.some_injective X),
    cardinalityAtMostTwoToContinuum_closedExtension⟩

/-- A one-point compactification has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_onePoint_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (OnePoint X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (Option.some_injective X),
    cardinalityAtMostTwoToContinuum_onePoint⟩

/-- A countable power has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_power_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (ℕ → X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (f := fun x _ ↦ x)
      (fun _ _ h ↦ congrFun h 0),
    cardinalityAtMostTwoToContinuum_power⟩

/-- Adding a single point preserves and reflects cardinality `< 𝔠`. -/
theorem cardinalityLessThanContinuum_option_iff {X : Type u} :
    CardinalityLessThanContinuum (Option X) ↔ CardinalityLessThanContinuum X := by
  refine ⟨fun h ↦ ?_, ExactCardinalityTransfers.option_less⟩
  unfold CardinalityLessThanContinuum at *
  exact (Cardinal.mk_le_of_injective (Option.some_injective X)).trans_lt h

/-- Adding a single point preserves and reflects continuum cardinality. -/
theorem cardinalityContinuum_option_iff {X : Type u} :
    CardinalityContinuum (Option X) ↔ CardinalityContinuum X := by
  refine ⟨fun h ↦ ?_, ExactCardinalityTransfers.option⟩
  unfold CardinalityContinuum at *
  have hle : #X ≤ 𝔠 := (Cardinal.mk_le_of_injective (Option.some_injective X)).trans h.le
  rcases hle.lt_or_eq with hlt | heq
  · exfalso
    have : #(Option X) < 𝔠 := ExactCardinalityTransfers.option_less hlt
    exact this.ne h
  · exact heq

/-- An open extension has cardinality `𝔠` iff the base space does. -/
theorem cardinalityContinuum_openExtension_iff {X : Type u} :
    CardinalityContinuum (OpenExtension X) ↔ CardinalityContinuum X :=
  cardinalityContinuum_option_iff

/-- An open extension has cardinality `< 𝔠` iff the base space does. -/
theorem cardinalityLessThanContinuum_openExtension_iff {X : Type u} :
    CardinalityLessThanContinuum (OpenExtension X) ↔ CardinalityLessThanContinuum X :=
  cardinalityLessThanContinuum_option_iff

/-- A closed extension has cardinality `𝔠` iff the base space does. -/
theorem cardinalityContinuum_closedExtension_iff {X : Type u} :
    CardinalityContinuum (ClosedExtension X) ↔ CardinalityContinuum X :=
  cardinalityContinuum_option_iff

/-- A closed extension has cardinality `< 𝔠` iff the base space does. -/
theorem cardinalityLessThanContinuum_closedExtension_iff {X : Type u} :
    CardinalityLessThanContinuum (ClosedExtension X) ↔ CardinalityLessThanContinuum X :=
  cardinalityLessThanContinuum_option_iff

end TopologyByExample.CoreCardinalityTransfers

end

end _Consolidated_001

-- Source: TopologyByExample.Operators.CoreExtensionTransfers
section _Consolidated_002

/-!
# Remaining transfer theorems for open and closed extensions

Proves the remaining preservation, reflection, and anti-transfer theorems for
`TopologyByExample.OpenExtension` and `TopologyByExample.ClosedExtension`, together with
counterexample lemmas for non-transfers.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-! ### Open extension transfers -/

namespace OpenExtension

/-- The open extension of a countably tight space has countable tightness. -/
theorem countablyTightSpace [CountablyTightSpace X] :
    CountablyTightSpace (OpenExtension X) where
  out A z hz := by
    cases z with
    | point =>
      have hne : A.Nonempty := by
        by_contra h
        rw [not_nonempty_iff_eq_empty] at h
        simp [h] at hz
      obtain ⟨a, ha⟩ := hne
      exact ⟨{a}, singleton_subset_iff.2 ha, countable_singleton a,
        point_mem_closure (singleton_nonempty a)⟩
    | coe x =>
      have hx : x ∈ closure (some ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hU hxU
        obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.1 hz (some '' U) (isOpen_image_some hU)
          ⟨x, hxU, rfl⟩
        rcases hyU with ⟨x', hx'U, rfl⟩
        exact ⟨x', hx'U, hyA⟩
      obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out (some ⁻¹' A) x hx
      refine ⟨some '' C, image_subset_iff.2 hCA, hCc.image _, ?_⟩
      exact image_closure_subset_closure_image continuous_some ⟨x, hxC, rfl⟩

/-- If the open extension of `X` has countable tightness, then so does `X`. -/
theorem countablyTightSpace_of_openExtension [CountablyTightSpace (OpenExtension X)] :
    CountablyTightSpace X where
  out A x hx := by
    have hcl : (x : OpenExtension X) ∈ closure (some '' A) :=
      image_closure_subset_closure_image continuous_some ⟨x, hx, rfl⟩
    obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out (some '' A) (x : OpenExtension X) hcl
    refine ⟨some ⁻¹' C, ?_, hCc.preimage some_injective, ?_⟩
    · intro a ha
      have : (a : OpenExtension X) ∈ some '' A := hCA ha
      rcases this with ⟨a', ha', h⟩
      exact some_injective h ▸ ha'
    · rw [mem_closure_iff]
      intro U hU hxU
      obtain ⟨y, hyU, hyC⟩ := mem_closure_iff.1 hxC (some '' U) (isOpen_image_some hU)
        ⟨x, hxU, rfl⟩
      rcases hyU with ⟨x', hx'U, rfl⟩
      exact ⟨x', hx'U, hyC⟩

/-- An open extension has countable tightness iff the base space does. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (OpenExtension X) ↔ CountablyTightSpace X :=
  ⟨fun _ ↦ countablyTightSpace_of_openExtension, fun _ ↦ countablyTightSpace⟩

/-- The open extension of a Fréchet–Urysohn space is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (OpenExtension X) where
  closure_subset_seqClosure A z hz := by
    cases z with
    | point =>
      have hne : A.Nonempty := by
        by_contra h
        rw [not_nonempty_iff_eq_empty] at h
        simp [h] at hz
      obtain ⟨a, ha⟩ := hne
      exact ⟨fun _ ↦ a, fun _ ↦ ha, tendsto_nhds_point _ _⟩
    | coe x =>
      have hx : x ∈ closure (some ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hU hxU
        obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.1 hz (some '' U) (isOpen_image_some hU)
          ⟨x, hxU, rfl⟩
        rcases hyU with ⟨x', hx'U, rfl⟩
        exact ⟨x', hx'U, hyA⟩
      obtain ⟨u, huA, hux⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (some ⁻¹' A) hx
      exact ⟨some ∘ u, huA, (continuous_some.tendsto x).comp hux⟩

/-- The open extension of a space with a countable dispersion set has a countable dispersion set. -/
theorem hasCountableDispersionSet [HasCountableDispersionSet X] :
    HasCountableDispersionSet (OpenExtension X) where
  exists_set := by
    obtain ⟨D, hDc, hDtd⟩ := HasCountableDispersionSet.exists_set (X := X)
    refine ⟨insert point (some '' D), (hDc.image _).insert _, ?_⟩
    intro s hs hsp
    have hs_sub : s ⊆ some '' Dᶜ := by
      intro z hz
      have hzn : z ∉ insert point (some '' D) := hs hz
      cases z with
      | point => exact (hzn (mem_insert _ _)).elim
      | coe x =>
        refine ⟨x, fun hxD ↦ hzn (mem_insert_of_mem _ ⟨x, hxD, rfl⟩), rfl⟩
    have hpre_sub : some ⁻¹' s ⊆ Dᶜ := by
      intro x hx
      rcases hs_sub hx with ⟨x', hx', heq⟩
      exact some_injective heq ▸ hx'
    have hpre_conn : IsPreconnected (some ⁻¹' s) := by
      have himg : some '' (some ⁻¹' s) = s :=
        image_some_preimage_some fun hp ↦ hs hp (mem_insert _ _)
      have h' : IsPreconnected (some '' (some ⁻¹' s)) := himg.symm ▸ hsp
      exact isEmbedding_some.isInducing.isPreconnected_image.1 h'
    have hsub : (some ⁻¹' s).Subsingleton := hDtd (some ⁻¹' s) hpre_sub hpre_conn
    intro a ha b hb
    rcases hs_sub ha with ⟨x, _, rfl⟩
    rcases hs_sub hb with ⟨y, _, rfl⟩
    exact congrArg some (hsub ha hb)

/-- If the open extension of `X` has a countable dispersion set, then so does `X`. -/
theorem hasCountableDispersionSet_of_openExtension [HasCountableDispersionSet (OpenExtension X)] :
    HasCountableDispersionSet X where
  exists_set := by
    obtain ⟨D, hDc, hDtd⟩ := HasCountableDispersionSet.exists_set (X := OpenExtension X)
    refine ⟨some ⁻¹' D, hDc.preimage some_injective, ?_⟩
    intro s hs hsp
    have himg_sub : some '' s ⊆ Dᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      exact hs hx
    have hsub : (some '' s).Subsingleton :=
      hDtd (some '' s) himg_sub (hsp.image _ continuous_some.continuousOn)
    intro x hx y hy
    exact some_injective (hsub ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- An open extension has a countable dispersion set iff the base space does. -/
theorem hasCountableDispersionSet_iff :
    HasCountableDispersionSet (OpenExtension X) ↔ HasCountableDispersionSet X :=
  ⟨fun _ ↦ hasCountableDispersionSet_of_openExtension, fun _ ↦ hasCountableDispersionSet⟩

/-- The open extension of a sequential space is sequential. -/
theorem sequentialSpace [SequentialSpace X] : SequentialSpace (OpenExtension X) where
  isClosed_of_seq s hs := by
    rw [isClosed_iff]
    refine ⟨SequentialSpace.isClosed_of_seq (some ⁻¹' s) ?_, ?_⟩
    · intro u x hu hux
      exact hs hu ((continuous_some.tendsto x).comp hux)
    · rintro ⟨a, ha⟩
      exact hs (fun _ ↦ ha) (tendsto_nhds_point _ _)

/-- If the open extension of `X` is sequential, then so is `X`. -/
theorem sequentialSpace_of_openExtension [SequentialSpace (OpenExtension X)] :
    SequentialSpace X where
  isClosed_of_seq F hF := by
    have hS : IsSeqClosed (insert point (some '' F) : Set (OpenExtension X)) := by
      intro u z hu huz
      cases z with
      | point => exact mem_insert _ _
      | coe x =>
        have hev : ∀ᶠ n in atTop, u n ∈ range (some : X → OpenExtension X) :=
          huz.eventually (isOpen_range_some.mem_nhds ⟨x, rfl⟩)
        obtain ⟨N, hN⟩ := eventually_atTop.1 hev
        have hv : ∀ n, ∃ y ∈ F, u (n + N) = some y := by
          intro n
          obtain ⟨y, hy⟩ := hN (n + N) (Nat.le_add_left N n)
          have hmem := hu (n + N)
          rw [← hy] at hmem
          rcases hmem with hpt | ⟨y', hy', heq⟩
          · exact (some_ne_point y hpt).elim
          · exact ⟨y', hy', hy.symm.trans (congrArg some (some_injective heq).symm)⟩
        choose v hvF hveq using hv
        have hshift : Tendsto (some ∘ v) atTop (𝓝 (x : OpenExtension X)) := by
          have : some ∘ v = fun n ↦ u (n + N) := funext fun n ↦ (hveq n).symm
          rw [this]
          exact huz.comp (tendsto_add_atTop_nat N)
        have hvx : Tendsto v atTop (𝓝 x) :=
          isEmbedding_some.tendsto_nhds_iff.2 hshift
        exact mem_insert_of_mem _ ⟨x, hF hvF hvx, rfl⟩
    have hcl : IsClosed (insert point (some '' F) : Set (OpenExtension X)) :=
      SequentialSpace.isClosed_of_seq _ hS
    have hpre : some ⁻¹' (insert point (some '' F) : Set (OpenExtension X)) = F := by
      ext x; simp
    rw [← hpre]
    exact (isClosed_iff.1 hcl).1

/-- An open extension is sequential iff the base space is. -/
theorem sequentialSpace_iff : SequentialSpace (OpenExtension X) ↔ SequentialSpace X :=
  ⟨fun _ ↦ sequentialSpace_of_openExtension, fun _ ↦ sequentialSpace⟩

/-- The open extension of a nonempty space is never sequentially discrete: any constant sequence
from `X` converges to the added point. -/
theorem not_sequentiallyDiscreteSpace [Nonempty X] :
    ¬ SequentiallyDiscreteSpace (OpenExtension X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  have hev := h.eventually_eq_of_tendsto (fun _ : ℕ ↦ (x : OpenExtension X)) point
    (tendsto_nhds_point _ _)
  obtain ⟨n, hn⟩ := hev.exists
  exact some_ne_point x hn

/-- An open extension has a σ-locally finite base iff the base space is second countable. -/
theorem sigmaLocallyFiniteBase_iff :
    SigmaLocallyFiniteBase (OpenExtension X) ↔ SecondCountableTopology X := by
  constructor
  · intro h
    obtain ⟨B, hB, hBf⟩ := h.exists_basis
    have hfin : ∀ n, {b : B n | (b : Set (OpenExtension X)).Nonempty}.Finite := by
      intro n
      obtain ⟨t, ht, hft⟩ := hBf n point
      have htu : t = univ := mem_nhds_point.1 ht
      simpa [htu] using hft
    have hcnt : (⋃ n, {U ∈ B n | U.Nonempty}).Countable := by
      refine countable_iUnion fun n ↦ ?_
      have hsub : {U ∈ B n | U.Nonempty} =
          Subtype.val '' {b : B n | (b : Set (OpenExtension X)).Nonempty} := by
        ext U
        simp [and_comm]
      rw [hsub]
      exact (hfin n).countable.image _
    have hbasis : IsTopologicalBasis (⋃ n, {U ∈ B n | U.Nonempty}) := by
      refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · intro U hU
        obtain ⟨n, hUn, -⟩ := mem_iUnion.1 hU
        exact hB.isOpen (mem_iUnion.2 ⟨n, hUn⟩)
      · intro z U hzU hUo
        obtain ⟨V, hVB, hzV, hVU⟩ := hB.exists_subset_of_mem_open hzU hUo
        obtain ⟨n, hVn⟩ := mem_iUnion.1 hVB
        exact ⟨V, mem_iUnion.2 ⟨n, hVn, ⟨z, hzV⟩⟩, hzV, hVU⟩
    have : SecondCountableTopology (OpenExtension X) :=
      hbasis.secondCountableTopology hcnt
    exact secondCountableTopology_iff.1 this
  · intro _
    have : SecondCountableTopology (OpenExtension X) := secondCountableTopology_iff.2 ‹_›
    exact inferInstance

end OpenExtension

/-! ### Closed extension transfers -/

namespace ClosedExtension

/-- A closed extension is anticompact iff the base space is. -/
theorem anticompactSpace_iff :
    AnticompactSpace (ClosedExtension X) ↔ AnticompactSpace X := by
  constructor
  · intro h
    refine ⟨fun s hs ↦ ?_⟩
    have hfin : (some '' s : Set (ClosedExtension X)).Finite :=
      h.finite_of_isCompact _ (hs.image continuous_some)
    exact hfin.of_finite_image some_injective.injOn
  · intro h
    refine ⟨fun K hK ↦ ?_⟩
    have hK_pre : IsCompact (some ⁻¹' K) := by
      refine isCompact_of_finite_subcover fun {ι} U hUo hU ↦ ?_
      by_cases hι : IsEmpty ι
      · refine ⟨∅, ?_⟩
        intro x hx
        have := hU hx
        simp [iUnion_of_empty] at this
      · rw [not_isEmpty_iff] at hι
        have hcov : K ⊆ ⋃ i, insert point (some '' U i) := by
          intro z hz
          cases z with
          | point =>
            obtain ⟨i₀⟩ := hι
            exact mem_iUnion.2 ⟨i₀, mem_insert _ _⟩
          | coe x =>
            obtain ⟨i, hi⟩ := mem_iUnion.1 (hU hz)
            exact mem_iUnion.2 ⟨i, mem_insert_of_mem _ ⟨x, hi, rfl⟩⟩
        obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun i ↦ insert point (some '' U i))
          (fun i ↦ isOpen_insert_point_image (hUo i)) hcov
        refine ⟨t, fun x hx ↦ ?_⟩
        have hmem := ht hx
        simp only [mem_iUnion, mem_insert_iff, some_ne_point, false_or, mem_image,
          some_inj, exists_eq_right] at hmem ⊢
        exact hmem
    have hfin : (some ⁻¹' K).Finite := h.finite_of_isCompact _ hK_pre
    have hsub : K ⊆ insert point (some '' (some ⁻¹' K)) := by
      intro z hz
      cases z with
      | point => exact mem_insert _ _
      | coe x => exact mem_insert_of_mem _ ⟨x, hz, rfl⟩
    exact ((hfin.image some).insert point).subset hsub

/-- The closed extension of a nonempty space is never sequentially discrete: the constant sequence
at the added point converges to every point of `X`. -/
theorem not_sequentiallyDiscreteSpace [Nonempty X] :
    ¬ SequentiallyDiscreteSpace (ClosedExtension X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  have htend : Tendsto (fun _ : ℕ ↦ (point : ClosedExtension X))
      atTop (𝓝 (x : ClosedExtension X)) := by
    rw [tendsto_nhds]
    intro U hUo hxU
    exact Eventually.of_forall fun _ ↦ point_mem_of_isOpen hUo ⟨x, hxU⟩
  have hev := h.eventually_eq_of_tendsto (fun _ : ℕ ↦ point) x htend
  obtain ⟨n, hn⟩ := hev.exists
  exact point_ne_some x hn

/-- A closed extension has a σ-locally finite base iff the base space is second countable. -/
theorem sigmaLocallyFiniteBase_iff :
    SigmaLocallyFiniteBase (ClosedExtension X) ↔ SecondCountableTopology X := by
  constructor
  · intro h
    obtain ⟨B, hB, hBf⟩ := h.exists_basis
    have hfin : ∀ n, {b : B n | (b : Set (ClosedExtension X)).Nonempty}.Finite := by
      intro n
      obtain ⟨t, ht, hft⟩ := hBf n point
      have hpt : point ∈ t := mem_of_mem_nhds ht
      refine hft.subset fun b hb ↦ ?_
      have hbo : IsOpen (b : Set (ClosedExtension X)) :=
        hB.isOpen (mem_iUnion.2 ⟨n, b.property⟩)
      exact ⟨point, point_mem_of_isOpen hbo hb, hpt⟩
    have hcnt : (⋃ n, {U ∈ B n | U.Nonempty}).Countable := by
      refine countable_iUnion fun n ↦ ?_
      have hsub : {U ∈ B n | U.Nonempty} =
          Subtype.val '' {b : B n | (b : Set (ClosedExtension X)).Nonempty} := by
        ext U
        simp [and_comm]
      rw [hsub]
      exact (hfin n).countable.image _
    have hbasis : IsTopologicalBasis (⋃ n, {U ∈ B n | U.Nonempty}) := by
      refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · intro U hU
        obtain ⟨n, hUn, -⟩ := mem_iUnion.1 hU
        exact hB.isOpen (mem_iUnion.2 ⟨n, hUn⟩)
      · intro z U hzU hUo
        obtain ⟨V, hVB, hzV, hVU⟩ := hB.exists_subset_of_mem_open hzU hUo
        obtain ⟨n, hVn⟩ := mem_iUnion.1 hVB
        exact ⟨V, mem_iUnion.2 ⟨n, hVn, ⟨z, hzV⟩⟩, hzV, hVU⟩
    have : SecondCountableTopology (ClosedExtension X) :=
      hbasis.secondCountableTopology hcnt
    exact secondCountableTopology_iff.1 this
  · intro _
    have : SecondCountableTopology (ClosedExtension X) := secondCountableTopology_iff.2 ‹_›
    exact inferInstance

/-- A closed extension is metacompact iff the base space is compact. -/
theorem metacompactSpace_iff :
    MetacompactSpace (ClosedExtension X) ↔ CompactSpace X := by
  constructor
  · intro _
    have : CompactSpace (ClosedExtension X) := compactSpace_of_metacompact
    exact compactSpace_iff.1 this
  · intro _
    have : CompactSpace (ClosedExtension X) := compactSpace_iff.2 ‹_›
    exact inferInstance

/-- A closed extension is paracompact iff the base space is compact. -/
theorem paracompactSpace_iff :
    ParacompactSpace (ClosedExtension X) ↔ CompactSpace X := by
  constructor
  · intro _
    exact metacompactSpace_iff.1 inferInstance
  · intro _
    have : CompactSpace (ClosedExtension X) := compactSpace_iff.2 ‹_›
    exact inferInstance

private theorem finite_subcover_of_countablyCompact [CountablyCompactSpace (ClosedExtension X)]
    (U : Set (Set (ClosedExtension X))) (hUc : U.Countable) (hUo : ∀ u ∈ U, IsOpen u)
    (hU : ⋃₀ U = univ) : ∃ V ⊆ U, V.Finite ∧ ⋃₀ V = univ := by
  have hUne : U.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    have : (point : ClosedExtension X) ∈ ⋃₀ U := hU ▸ mem_univ _
    simp [h] at this
  obtain ⟨f, hf⟩ := hUc.exists_eq_range hUne
  have hfo : ∀ n, IsOpen (f n) := fun n ↦ hUo (f n) (hf ▸ mem_range_self n)
  have hfcov : (univ : Set (ClosedExtension X)) ⊆ ⋃ n, f n := by
    rw [← sUnion_range, ← hf, hU]
  obtain ⟨I, hIf, hIcov⟩ := (isCountablyCompact_iff_countable_open_cover'.1
    CountablyCompactSpace.isCountablyCompact_univ) f hfo hfcov
  refine ⟨f '' I, ?_, hIf.image f, eq_univ_of_univ_subset ?_⟩
  · rintro _ ⟨n, _, rfl⟩
    exact hf ▸ mem_range_self n
  · intro z hz
    obtain ⟨n, hn, hzn⟩ := mem_iUnion₂.1 (hIcov hz)
    exact mem_sUnion.2 ⟨f n, mem_image_of_mem f hn, hzn⟩

/-- A closed extension is countably metacompact iff the base space is countably compact. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (ClosedExtension X) ↔ CountablyCompactSpace X := by
  constructor
  · intro _
    have : CountablyCompactSpace (ClosedExtension X) :=
      countablyCompactSpace_of_countablyMetacompact_of_dense_point point
        (fun _ ho hn ↦ point_mem_of_isOpen ho hn)
    exact countablyCompactSpace_iff.1 this
  · intro _
    have : CountablyCompactSpace (ClosedExtension X) := countablyCompactSpace_iff.2 ‹_›
    refine ⟨fun U hUc hUo hU ↦ ?_⟩
    obtain ⟨V, hVU, hVf, hVcov⟩ := finite_subcover_of_countablyCompact U hUc hUo hU
    have : Finite V := hVf.to_subtype
    refine ⟨V, fun v hv ↦ hUo v (hVU hv), hVcov,
      fun _ ↦ Set.toFinite _, fun v hv ↦ ⟨v, hVU hv, subset_rfl⟩⟩

/-- A closed extension is countably paracompact iff the base space is countably compact. -/
theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (ClosedExtension X) ↔ CountablyCompactSpace X := by
  constructor
  · intro _
    exact countablyMetacompactSpace_iff.1 inferInstance
  · intro _
    have : CountablyCompactSpace (ClosedExtension X) := countablyCompactSpace_iff.2 ‹_›
    refine ⟨fun U hUc hUo hU ↦ ?_⟩
    obtain ⟨V, hVU, hVf, hVcov⟩ := finite_subcover_of_countablyCompact U hUc hUo hU
    have : Finite V := hVf.to_subtype
    refine ⟨V, fun v hv ↦ hUo v (hVU hv), hVcov,
      locallyFinite_of_finite _, fun v hv ↦ ⟨v, hVU hv, subset_rfl⟩⟩

/-- If the closed extension of `X` has countable tightness, then so does `X`. -/
theorem countablyTightSpace_of_closedExtension [CountablyTightSpace (ClosedExtension X)] :
    CountablyTightSpace X where
  out A x hx := by
    have hcl : (x : ClosedExtension X) ∈ closure (some '' A) :=
      image_closure_subset_closure_image continuous_some ⟨x, hx, rfl⟩
    obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out (some '' A) (x : ClosedExtension X) hcl
    refine ⟨some ⁻¹' C, ?_, hCc.preimage some_injective, ?_⟩
    · intro a ha
      rcases hCA ha with ⟨a', ha', heq⟩
      exact some_injective heq ▸ ha'
    · rw [mem_closure_iff]
      intro U hU hxU
      obtain ⟨y, hyU, hyC⟩ := mem_closure_iff.1 hxC (insert point (some '' U))
        (isOpen_insert_point_image hU) (mem_insert_of_mem _ ⟨x, hxU, rfl⟩)
      rcases hCA hyC with ⟨a', _, rfl⟩
      rcases hyU with hpt | ⟨x', hx'U, heq⟩
      · exact (some_ne_point a' hpt).elim
      · exact ⟨x', hx'U, some_injective heq ▸ hyC⟩

/-- If the closed extension of `X` is Fréchet–Urysohn, then so is `X`. -/
theorem frechetUrysohnSpace_of_closedExtension [FrechetUrysohnSpace (ClosedExtension X)] :
    FrechetUrysohnSpace X where
  closure_subset_seqClosure A x hx := by
    have hcl : (x : ClosedExtension X) ∈ closure (some '' A) :=
      image_closure_subset_closure_image continuous_some ⟨x, hx, rfl⟩
    obtain ⟨u, huA, hux⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (some '' A) hcl
    have hv : ∀ n, ∃ a ∈ A, some a = u n := fun n ↦ huA n
    choose v hvA hveq using hv
    refine ⟨v, hvA, ?_⟩
    rw [isEmbedding_some.tendsto_nhds_iff]
    have : some ∘ v = u := funext hveq
    rwa [this]

/-- If the closed extension of `X` has a countable dispersion set, then so does `X`. -/
theorem hasCountableDispersionSet_of_closedExtension
    [HasCountableDispersionSet (ClosedExtension X)] :
    HasCountableDispersionSet X where
  exists_set := by
    obtain ⟨D, hDc, hDtd⟩ := HasCountableDispersionSet.exists_set (X := ClosedExtension X)
    refine ⟨some ⁻¹' D, hDc.preimage some_injective, ?_⟩
    intro s hs hsp
    have himg_sub : some '' s ⊆ Dᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      exact hs hx
    have hsub : (some '' s).Subsingleton :=
      hDtd (some '' s) himg_sub (hsp.image _ continuous_some.continuousOn)
    intro x hx y hy
    exact some_injective (hsub ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- If the closed extension of `X` is limit-point compact, then so is `X`. -/
theorem limitPointCompact_of_closedExtension
    (h : ∀ s : Set (ClosedExtension X), s.Infinite → ∃ z, AccPt z (𝓟 s)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨z, hz⟩ := h (some '' s) (hs.image some_injective.injOn)
  cases z with
  | point =>
    rw [accPt_iff_nhds] at hz
    obtain ⟨y, hy, _⟩ := hz {point} (isOpen_singleton_point.mem_nhds rfl)
    rcases hy.2 with ⟨x, _, rfl⟩
    exact (some_ne_point x hy.1).elim
  | coe x =>
    refine ⟨x, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
    rw [accPt_iff_nhds] at hz
    have hU' : insert point (some '' U) ∈ 𝓝 (x : ClosedExtension X) :=
      mem_nhds_some.2 ⟨by simpa using hU, mem_insert _ _⟩
    obtain ⟨y, ⟨hyU, hys⟩, hne⟩ := hz _ hU'
    rcases hys with ⟨a, has, rfl⟩
    rcases hyU with hpt | ⟨b, hbU, heq⟩
    · exact (some_ne_point a hpt).elim
    · exact ⟨a, ⟨some_injective heq ▸ hbU, has⟩, fun hax ↦ hne (congrArg some hax)⟩

/-- If the closed extension of `X` is sequential, then so is `X`. -/
theorem sequentialSpace_of_closedExtension [SequentialSpace (ClosedExtension X)] :
    SequentialSpace X where
  isClosed_of_seq F hF := by
    have hS : IsSeqClosed (some '' F : Set (ClosedExtension X)) := by
      intro u z hu huz
      cases z with
      | point =>
        have hev : ∀ᶠ n in atTop, u n ∈ ({point} : Set (ClosedExtension X)) :=
          huz.eventually (isOpen_singleton_point.mem_nhds rfl)
        obtain ⟨n, hn⟩ := hev.exists
        rcases hu n with ⟨x, _, hxu⟩
        exact (some_ne_point x (hxu.trans hn)).elim
      | coe x =>
        have hv : ∀ n, ∃ y ∈ F, some y = u n := fun n ↦ hu n
        choose v hvF hveq using hv
        have hvx : Tendsto v atTop (𝓝 x) := by
          rw [isEmbedding_some.tendsto_nhds_iff]
          have : some ∘ v = u := funext hveq
          rwa [this]
        exact ⟨x, hF hvF hvx, rfl⟩
    have hcl : IsClosed (some '' F : Set (ClosedExtension X)) :=
      SequentialSpace.isClosed_of_seq _ hS
    have hpre : some ⁻¹' (some '' F : Set (ClosedExtension X)) = F := preimage_some_image_some F
    rw [← hpre]
    exact hcl.preimage continuous_some

end ClosedExtension

/-! ### Counterexample lemmas -/

/-- Any subset of an open extension containing the added point is preconnected. -/
theorem OpenExtension.isPreconnected_of_point_mem {s : Set (OpenExtension X)}
    (hp : point ∈ s) : IsPreconnected s := by
  intro u v hu hv hsub ⟨a, has, hau⟩ ⟨b, hbs, hbv⟩
  rcases hsub hp with hpu | hpv
  · rw [eq_univ_of_isOpen_of_point_mem hu hpu]
    exact ⟨b, hbs, mem_univ b, hbv⟩
  · rw [eq_univ_of_isOpen_of_point_mem hv hpv]
    exact ⟨a, has, hau, mem_univ a⟩

/-- Any subset of a closed extension containing the added point is preconnected. -/
theorem ClosedExtension.isPreconnected_of_point_mem {s : Set (ClosedExtension X)}
    (hp : point ∈ s) : IsPreconnected s := by
  intro u v hu hv _ ⟨a, has, hau⟩ ⟨b, hbs, hbv⟩
  exact ⟨point, hp, point_mem_of_isOpen hu ⟨a, hau⟩, point_mem_of_isOpen hv ⟨b, hbv⟩⟩

private theorem isPreconnected_indiscrete (s : Set (WithTopology (Fin 3) ⊤)) :
    IsPreconnected s :=
  isPreconnected_iff_preconnectedSpace.mpr inferInstance

/-- The open extension of the three-point indiscrete space is not biconnected. -/
theorem not_biconnectedSpace_openExtension_indiscreteThree :
    ¬ BiconnectedSpace (OpenExtension (WithTopology (Fin 3) ⊤)) := by
  intro h
  let p0 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 0
  let p1 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 1
  let p2 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 2
  let s : Set (OpenExtension (WithTopology (Fin 3) ⊤)) :=
    {OpenExtension.some p0, OpenExtension.some p1}
  let t : Set (OpenExtension (WithTopology (Fin 3) ⊤)) :=
    {OpenExtension.some p2, OpenExtension.point}
  have hs : IsPreconnected s := by
    have : s = OpenExtension.some '' ({p0, p1} : Set (WithTopology (Fin 3) ⊤)) := by
      ext z; simp [s]
    rw [this]
    exact (isPreconnected_indiscrete _).image _ OpenExtension.continuous_some.continuousOn
  have ht : IsPreconnected t := OpenExtension.isPreconnected_of_point_mem (by simp [t])
  have hdisj : Disjoint s t := by
    rw [Set.disjoint_left]
    intro z hzs hzt
    rcases hzs with rfl | rfl <;> rcases hzt with h1 | h2
    · exact (by decide : (0 : Fin 3) ≠ 2)
        ((WithTopology.equiv (Fin 3) ⊤).symm.injective (OpenExtension.some_injective h1))
    · exact OpenExtension.some_ne_point _ h2
    · exact (by decide : (1 : Fin 3) ≠ 2)
        ((WithTopology.equiv (Fin 3) ⊤).symm.injective (OpenExtension.some_injective h1))
    · exact OpenExtension.some_ne_point _ h2
  have hunion : s ∪ t = univ := by
    ext z
    simp only [mem_union, mem_univ, iff_true, s, t, mem_insert_iff, mem_singleton_iff]
    cases z with
    | point => right; right; rfl
    | coe x =>
      have hx : (WithTopology.equiv (Fin 3) ⊤) x = 0 ∨ (WithTopology.equiv (Fin 3) ⊤) x = 1 ∨
          (WithTopology.equiv (Fin 3) ⊤) x = 2 := by
        generalize (WithTopology.equiv (Fin 3) ⊤) x = k
        fin_cases k <;> simp
      rcases hx with h0 | h1 | h2
      · left; left
        exact congrArg OpenExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p0] using h0))
      · left; right
        exact congrArg OpenExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p1] using h1))
      · right; left
        exact congrArg OpenExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p2] using h2))
  rcases h.partition_subsingleton s t hs ht hdisj hunion with hs1 | ht1
  · have := hs1 (by simp [s] : OpenExtension.some p0 ∈ s)
      (by simp [s] : OpenExtension.some p1 ∈ s)
    exact (by decide : (0 : Fin 3) ≠ 1)
      ((WithTopology.equiv (Fin 3) ⊤).symm.injective (OpenExtension.some_injective this))
  · have := ht1 (by simp [t] : OpenExtension.some p2 ∈ t)
      (by simp [t] : OpenExtension.point ∈ t)
    exact OpenExtension.some_ne_point _ this

/-- The closed extension of the three-point indiscrete space is not biconnected. -/
theorem not_biconnectedSpace_closedExtension_indiscreteThree :
    ¬ BiconnectedSpace (ClosedExtension (WithTopology (Fin 3) ⊤)) := by
  intro h
  let p0 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 0
  let p1 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 1
  let p2 : WithTopology (Fin 3) ⊤ := (WithTopology.equiv (Fin 3) ⊤).symm 2
  let s : Set (ClosedExtension (WithTopology (Fin 3) ⊤)) :=
    {ClosedExtension.some p0, ClosedExtension.some p1}
  let t : Set (ClosedExtension (WithTopology (Fin 3) ⊤)) :=
    {ClosedExtension.some p2, ClosedExtension.point}
  have hs : IsPreconnected s := by
    have : s = ClosedExtension.some '' ({p0, p1} : Set (WithTopology (Fin 3) ⊤)) := by
      ext z; simp [s]
    rw [this]
    exact (isPreconnected_indiscrete _).image _ ClosedExtension.continuous_some.continuousOn
  have ht : IsPreconnected t := ClosedExtension.isPreconnected_of_point_mem (by simp [t])
  have hdisj : Disjoint s t := by
    rw [Set.disjoint_left]
    intro z hzs hzt
    rcases hzs with rfl | rfl <;> rcases hzt with h1 | h2
    · exact (by decide : (0 : Fin 3) ≠ 2)
        ((WithTopology.equiv (Fin 3) ⊤).symm.injective (ClosedExtension.some_injective h1))
    · exact ClosedExtension.some_ne_point _ h2
    · exact (by decide : (1 : Fin 3) ≠ 2)
        ((WithTopology.equiv (Fin 3) ⊤).symm.injective (ClosedExtension.some_injective h1))
    · exact ClosedExtension.some_ne_point _ h2
  have hunion : s ∪ t = univ := by
    ext z
    simp only [mem_union, mem_univ, iff_true, s, t, mem_insert_iff, mem_singleton_iff]
    cases z with
    | point => right; right; rfl
    | coe x =>
      have hx : (WithTopology.equiv (Fin 3) ⊤) x = 0 ∨ (WithTopology.equiv (Fin 3) ⊤) x = 1 ∨
          (WithTopology.equiv (Fin 3) ⊤) x = 2 := by
        generalize (WithTopology.equiv (Fin 3) ⊤) x = k
        fin_cases k <;> simp
      rcases hx with h0 | h1 | h2
      · left; left
        exact congrArg ClosedExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p0] using h0))
      · left; right
        exact congrArg ClosedExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p1] using h1))
      · right; left
        exact congrArg ClosedExtension.some
          ((WithTopology.equiv (Fin 3) ⊤).injective (by simpa [p2] using h2))
  rcases h.partition_subsingleton s t hs ht hdisj hunion with hs1 | ht1
  · have := hs1 (by simp [s] : ClosedExtension.some p0 ∈ s)
      (by simp [s] : ClosedExtension.some p1 ∈ s)
    exact (by decide : (0 : Fin 3) ≠ 1)
      ((WithTopology.equiv (Fin 3) ⊤).symm.injective (ClosedExtension.some_injective this))
  · have := ht1 (by simp [t] : ClosedExtension.some p2 ∈ t)
      (by simp [t] : ClosedExtension.point ∈ t)
    exact ClosedExtension.some_ne_point _ this

private noncomputable def crossArc (c1 c2 : ℝ → ℝ ⊕ ℝ)
    (hc1 : Continuous c1) (hc2 : Continuous c2)
    (hi1 : Function.Injective c1) (hi2 : Function.Injective c2)
    (hdisj : ∀ a b, c1 a ≠ c2 b) (rx ry : ℝ) :
    { p : Path (OpenExtension.some (c1 rx)) (OpenExtension.some (c2 ry)) //
      Function.Injective p } := by
  classical
  let half : ℝ := (1 : ℝ) / 2
  let f : unitInterval → OpenExtension (ℝ ⊕ ℝ) := fun t ↦
    if (t : ℝ) < half then OpenExtension.some (c1 (rx + (t : ℝ)))
    else if (t : ℝ) = half then OpenExtension.point
    else OpenExtension.some (c2 (ry + (1 - (t : ℝ))))
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hU
    by_cases hp : OpenExtension.point ∈ U
    · rw [OpenExtension.eq_univ_of_isOpen_of_point_mem hU hp]
      simp
    · have heq : f ⁻¹' U =
          ({t : unitInterval | (t : ℝ) < half} ∩
            (fun t : unitInterval ↦ OpenExtension.some (c1 (rx + (t : ℝ)))) ⁻¹' U) ∪
          ({t : unitInterval | half < (t : ℝ)} ∩
            (fun t : unitInterval ↦ OpenExtension.some (c2 (ry + (1 - (t : ℝ))))) ⁻¹' U) := by
        ext t
        rcases lt_trichotomy (t : ℝ) half with hlt | heq' | hgt
        · have hne : ¬ half < (t : ℝ) := not_lt_of_gt hlt
          simp [f, hlt, hne]
        · simp [f, heq', hp]
        · have h1 : ¬ (t : ℝ) < half := not_lt_of_gt hgt
          have h2 : (t : ℝ) ≠ half := ne_of_gt hgt
          simp [f, h1, h2, hgt]
      rw [heq]
      have h1 : IsOpen {t : unitInterval | (t : ℝ) < half} :=
        isOpen_lt continuous_subtypeVal continuous_const
      have h2 : IsOpen {t : unitInterval | half < (t : ℝ)} :=
        isOpen_lt continuous_const continuous_subtypeVal
      have h3 : Continuous (fun t : unitInterval ↦ OpenExtension.some (c1 (rx + (t : ℝ)))) :=
        OpenExtension.continuous_some.comp (hc1.comp (continuous_const.add continuous_subtypeVal))
      have h4 : Continuous (fun t : unitInterval ↦ OpenExtension.some (c2 (ry + (1 - (t : ℝ))))) :=
        OpenExtension.continuous_some.comp
          (hc2.comp (continuous_const.add (continuous_const.sub continuous_subtypeVal)))
      exact (h1.inter (hU.preimage h3)).union (h2.inter (hU.preimage h4))
  have hf_inj : Function.Injective f := by
    intro s t h
    rcases lt_trichotomy (s : ℝ) half with hs1 | hs2 | hs3 <;>
      rcases lt_trichotomy (t : ℝ) half with ht1 | ht2 | ht3
    · simp only [f, hs1, ht1, ↓reduceIte] at h
      have := hi1 (OpenExtension.some_injective h)
      exact Subtype.ext (by linarith)
    · simp [f, hs1, ht2] at h
    · have ht1' : ¬ (t : ℝ) < half := not_lt_of_gt ht3
      have ht2' : (t : ℝ) ≠ half := ne_of_gt ht3
      simp only [f, hs1, ht1', ht2', ↓reduceIte] at h
      exact (hdisj _ _ (OpenExtension.some_injective h)).elim
    · simp [f, hs2, ht1] at h
    · exact Subtype.ext (hs2.trans ht2.symm)
    · have ht1' : ¬ (t : ℝ) < half := not_lt_of_gt ht3
      have ht2' : (t : ℝ) ≠ half := ne_of_gt ht3
      simp [f, hs2, ht1', ht2'] at h
    · have hs1' : ¬ (s : ℝ) < half := not_lt_of_gt hs3
      have hs2' : (s : ℝ) ≠ half := ne_of_gt hs3
      simp only [f, hs1', hs2', ht1, ↓reduceIte] at h
      exact (hdisj _ _ (OpenExtension.some_injective h).symm).elim
    · have hs1' : ¬ (s : ℝ) < half := not_lt_of_gt hs3
      have hs2' : (s : ℝ) ≠ half := ne_of_gt hs3
      simp [f, hs1', hs2', ht2] at h
    · have hs1' : ¬ (s : ℝ) < half := not_lt_of_gt hs3
      have hs2' : (s : ℝ) ≠ half := ne_of_gt hs3
      have ht1' : ¬ (t : ℝ) < half := not_lt_of_gt ht3
      have ht2' : (t : ℝ) ≠ half := ne_of_gt ht3
      simp only [f, hs1', hs2', ht1', ht2', ↓reduceIte] at h
      have := hi2 (OpenExtension.some_injective h)
      exact Subtype.ext (by linarith)
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, hf_inj⟩
  · simp [f, half]
  · simp [f, half]
    norm_num

/-- The open extension of `ℝ ⊕ ℝ` (the punctured open interval) is arc connected. -/
theorem injectivelyPathConnectedSpace_openExtension_realSum :
    InjectivelyPathConnectedSpace (OpenExtension (ℝ ⊕ ℝ)) := by
  classical
  have hreal_arc : ∀ x y : ℝ, x ≠ y → ∃ p : Path x y, Function.Injective p := by
    intro x y hxy
    refine ⟨⟨⟨fun t : unitInterval ↦ (1 - (t : ℝ)) * x + (t : ℝ) * y, by fun_prop⟩,
      by simp, by simp⟩, ?_⟩
    intro s t h
    change (1 - (s : ℝ)) * x + (s : ℝ) * y = (1 - (t : ℝ)) * x + (t : ℝ) * y at h
    have h' : ((s : ℝ) - (t : ℝ)) * (y - x) = 0 := by linarith
    have hyx : y - x ≠ 0 := sub_ne_zero.2 hxy.symm
    have hst : (s : ℝ) = (t : ℝ) := sub_eq_zero.1 ((mul_eq_zero.1 h').resolve_right hyx)
    exact Subtype.ext hst
  have hto_point : ∀ x : ℝ ⊕ ℝ, ∃ p : Path (OpenExtension.some x) OpenExtension.point,
      Function.Injective p := by
    intro x
    let g : unitInterval → ℝ ⊕ ℝ :=
      match x with
      | Sum.inl r => fun t ↦ Sum.inl (r + (t : ℝ))
      | Sum.inr r => fun t ↦ Sum.inr (r + (t : ℝ))
    have hg_cont : Continuous g := by
      cases x <;> dsimp [g] <;> fun_prop
    have hg_inj : Function.Injective g := by
      cases x with
      | inl r =>
        intro s t h
        have := Sum.inl.inj h
        exact Subtype.ext (by linarith)
      | inr r =>
        intro s t h
        have := Sum.inr.inj h
        exact Subtype.ext (by linarith)
    let f : unitInterval → OpenExtension (ℝ ⊕ ℝ) :=
      fun t ↦ if t = 1 then OpenExtension.point else OpenExtension.some (g t)
    have hf_cont : Continuous f := by
      rw [continuous_def]
      intro U hU
      by_cases hp : OpenExtension.point ∈ U
      · rw [OpenExtension.eq_univ_of_isOpen_of_point_mem hU hp]
        simp
      · have heq : f ⁻¹' U = ({1} : Set unitInterval)ᶜ ∩ (OpenExtension.some ∘ g) ⁻¹' U := by
          ext t
          by_cases ht : t = 1 <;> simp [f, ht, hp]
        rw [heq]
        exact isClosed_singleton.isOpen_compl.inter
          (hU.preimage (OpenExtension.continuous_some.comp hg_cont))
    have hf_inj : Function.Injective f := by
      intro s t h
      by_cases hs : s = 1 <;> by_cases ht : t = 1
      · exact hs.trans ht.symm
      · simp [f, hs, ht] at h
      · simp [f, hs, ht] at h
      · simp only [f, hs, ht, ↓reduceIte] at h
        exact hg_inj (OpenExtension.some_injective h)
    refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, hf_inj⟩
    · have h01 : (0 : unitInterval) ≠ 1 := by simp
      cases x <;> simp [f, g, h01]
    · simp [f]
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | point =>
    cases b with
    | point => exact (hab rfl).elim
    | coe y =>
      obtain ⟨p, hp⟩ := hto_point y
      exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩
  | coe x =>
    cases b with
    | point => exact hto_point x
    | coe y =>
      cases x with
      | inl rx =>
        cases y with
        | inl ry =>
          have hne : rx ≠ ry := fun h ↦ hab (by rw [h])
          obtain ⟨p, hp⟩ := hreal_arc rx ry hne
          exact ⟨p.map (OpenExtension.continuous_some.comp continuous_inl),
            (OpenExtension.some_injective.comp Sum.inl_injective).comp hp⟩
        | inr ry =>
          obtain ⟨p, hp⟩ := crossArc Sum.inl Sum.inr continuous_inl continuous_inr
            Sum.inl_injective Sum.inr_injective (fun _ _ ↦ Sum.inl_ne_inr) rx ry
          exact ⟨p, hp⟩
      | inr rx =>
        cases y with
        | inl ry =>
          obtain ⟨p, hp⟩ := crossArc Sum.inr Sum.inl continuous_inr continuous_inl
            Sum.inr_injective Sum.inl_injective (fun _ _ ↦ Sum.inr_ne_inl) rx ry
          exact ⟨p, hp⟩
        | inr ry =>
          have hne : rx ≠ ry := fun h ↦ hab (by rw [h])
          obtain ⟨p, hp⟩ := hreal_arc rx ry hne
          exact ⟨p.map (OpenExtension.continuous_some.comp continuous_inr),
            (OpenExtension.some_injective.comp Sum.inr_injective).comp hp⟩

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Operators.CorePowerTransfers
section _Consolidated_003

/-!
# Remaining transfer theorems and counterexamples for countable powers

Resolves the remaining transfer questions for the countable power `ℕ → X` across the core
topological properties:

* Retract and inducing-map inheritance for `CountablyTightSpace`, `FrechetUrysohnSpace`,
  `SequentialSpace`, `ParacompactSpace`, `CountablyParacompactSpace`, `MetacompactSpace`, and
  `CountablyMetacompactSpace`, yielding unconditional reflection by `ℕ → X`.
* Reflection of `FullyT4Space`, `FullyT4Space ∧ T1Space`, `SemiregularSpace` (upgrading to an
  equivalence), and `LimitPointCompact`.
* Preservation and reflection of `SigmaLocallyFiniteBase` and `KCSquare`.
* Exact characterisations of `KCSpace (ℕ → X) ↔ KCSquare X`,
  `BiconnectedSpace (ℕ → X) ↔ Subsingleton X`, and
  `HasDispersionPoint (ℕ → X) ↔ Nonempty X ∧ Subsingleton X`.
* Counterexamples refuting:
  * reflection of `LocallyInjectivelyPathConnectedSpace` (`ℕ → WithTopology Bool ⊤`);
  * preservation of `PseudocompactSpace`, `CountablyCompactSpace`, and limit-point compactness
    (`ℕ → NovakSpace.Carrier`);
  * preservation of `CountablyMetacompactSpace` (`ℕ → NovakCofiniteExtension.Space`);
  * preservation of `KCSpace` (`ℕ → OnePoint SequentialFan`);
  * preservation of second category (`ℕ → VanMillPolBaireSpace`);
  * preservation of `FrechetUrysohnSpace` (`ℕ → SequentialFan`);
  * preservation of `CountablyTightSpace`, `SequentialSpace`, and `FrechetUrysohnSpace`
    (`ℕ → RealCofiniteFan`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.CorePowerTransfers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### 1. General retract and inducing-map lemmas -/

/-- The constant-sequence map `X → (ℕ → X)` is a topological embedding. -/
theorem isEmbedding_const_nat : IsEmbedding (Function.const ℕ : X → ℕ → X) :=
  Function.LeftInverse.isEmbedding (f := fun f : ℕ → X ↦ f 0) (g := Function.const ℕ)
    (fun _ ↦ rfl) (continuous_apply 0) (continuous_pi fun _ ↦ continuous_id)

/-- Embedding the square `X × X` into the countable power `ℕ → X` as a retract. -/
private theorem isEmbedding_prod_to_pi_nat :
    IsEmbedding (fun p : X × X ↦ fun n : ℕ ↦ if n = 0 then p.1 else p.2) :=
  Function.LeftInverse.isEmbedding (f := fun f : ℕ → X ↦ (f 0, f 1))
    (g := fun p : X × X ↦ fun n : ℕ ↦ if n = 0 then p.1 else p.2)
    (fun ⟨_, _⟩ ↦ by simp)
    ((continuous_apply 0).prodMk (continuous_apply 1))
    (continuous_pi fun n ↦ by
      by_cases h0 : n = 0
      · simpa [h0] using continuous_fst
      · simpa [h0] using continuous_snd)

/-- Countable tightness passes to subspaces (more generally, along inducing maps). -/
theorem countablyTightSpace_of_isInducing {e : X → Y} (he : IsInducing e)
    [CountablyTightSpace Y] : CountablyTightSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  have hex : e x ∈ closure (e '' A) := by
    rw [he.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out (e '' A) (e x) hex
  have hmem : ∀ y ∈ C, ∃ a ∈ A, e a = y := fun y hy ↦ hCA hy
  choose g hgA hge using hmem
  let B : Set X := {a | ∃ y, ∃ hy : y ∈ C, g y hy = a}
  refine ⟨B, ?_, ?_, ?_⟩
  · rintro a ⟨y, hy, rfl⟩
    exact hgA y hy
  · have hBeq : B = range (fun y : C ↦ g y.val y.property) := by
      ext a
      simp [B]
    rw [hBeq]
    have : Countable C := hCc.to_subtype
    exact countable_range _
  · rw [he.closure_eq_preimage_closure_image]
    refine closure_mono (fun y hy ↦ ?_) hxC
    exact ⟨g y hy, ⟨y, hy, rfl⟩, hge y hy⟩

/-- The Fréchet–Urysohn property passes along inducing maps. -/
theorem frechetUrysohnSpace_of_isInducing {e : X → Y} (he : IsInducing e)
    [FrechetUrysohnSpace Y] : FrechetUrysohnSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  have hex : e x ∈ closure (e '' A) := by
    rw [he.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨u, huA, hux⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (e '' A) hex
  have hmem : ∀ n, ∃ a ∈ A, e a = u n := fun n ↦ huA n
  choose a haA hae using hmem
  refine ⟨a, haA, ?_⟩
  rw [he.tendsto_nhds_iff]
  simpa [Function.comp_def, hae] using hux

/-- Sequentiality passes to continuous retracts. -/
theorem sequentialSpace_of_retract {e : X → Y} {r : Y → X}
    (he : Continuous e) (hr : Continuous r) (hre : Function.LeftInverse r e)
    [SequentialSpace Y] : SequentialSpace X := by
  refine ⟨fun s hs ↦ ?_⟩
  have hpre : IsSeqClosed (r ⁻¹' s) := by
    intro u y hu huy
    exact hs (fun n ↦ hu n) ((hr.tendsto y).comp huy)
  have hclosed : IsClosed (r ⁻¹' s) := hpre.isClosed
  have hseq : e ⁻¹' (r ⁻¹' s) = s := by
    ext x
    simp [hre x]
  rw [← hseq]
  exact hclosed.preimage he

/-- Paracompactness passes to continuous retracts. -/
theorem paracompactSpace_of_retract.{u} {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} {r : Y → X}
    (he : Continuous e) (hr : Continuous r) (hre : Function.LeftInverse r e)
    [ParacompactSpace Y] : ParacompactSpace X := by
  refine ⟨fun ι s hso hs ↦ ?_⟩
  have hro : ∀ i, IsOpen (r ⁻¹' s i) := fun i ↦ (hso i).preimage hr
  have hrU : (⋃ i, r ⁻¹' s i) = univ := by
    rw [← preimage_iUnion, hs, preimage_univ]
  obtain ⟨ι', t, hto, htU, htf, hts⟩ := ParacompactSpace.locallyFinite_refinement (X := Y)
    ι (fun i ↦ r ⁻¹' s i) hro hrU
  refine ⟨ι', fun j ↦ e ⁻¹' t j, fun j ↦ (hto j).preimage he, ?_, ?_, ?_⟩
  · rw [← preimage_iUnion, htU, preimage_univ]
  · intro x
    obtain ⟨U, hU, hfin⟩ := htf (e x)
    refine ⟨e ⁻¹' U, he.continuousAt.preimage_mem_nhds hU, hfin.subset ?_⟩
    rintro j ⟨x', hx't, hx'U⟩
    exact ⟨e x', hx't, hx'U⟩
  · intro j
    obtain ⟨i, hi⟩ := hts j
    refine ⟨i, fun x hx ↦ ?_⟩
    have h := hi hx
    change r (e x) ∈ s i at h
    rwa [hre x] at h

/-- Countable paracompactness passes to continuous retracts. -/
theorem countablyParacompactSpace_of_retract {e : X → Y} {r : Y → X}
    (he : Continuous e) (hr : Continuous r) (hre : Function.LeftInverse r e)
    [CountablyParacompactSpace Y] : CountablyParacompactSpace X := by
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyParacompactSpace.locallyFinite_refinement
    ((fun u ↦ r ⁻¹' u) '' U)
    (hUc.image _)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage hr)
    (by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU ▸ mem_univ (r y))
      exact mem_sUnion.2 ⟨r ⁻¹' u, mem_image_of_mem _ hu, hyu⟩)
  let W : Set (Set X) := (fun v ↦ e ⁻¹' v) '' V
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hVo v hv).preimage he
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ (e x))
    exact mem_sUnion.2 ⟨e ⁻¹' v, mem_image_of_mem _ hv, hxv⟩
  · intro x
    obtain ⟨N, hN, hfin⟩ := hVf (e x)
    refine ⟨e ⁻¹' N, he.continuousAt.preimage_mem_nhds hN, ?_⟩
    have hsub : {w : W | ((w : Set X) ∩ e ⁻¹' N).Nonempty} ⊆
        (fun v : V ↦ (⟨e ⁻¹' v.val, mem_image_of_mem _ v.property⟩ : W)) ''
          {v : V | ((v : Set Y) ∩ N).Nonempty} := by
      rintro ⟨w, v, hv, rfl⟩ ⟨x', hx'v, hx'N⟩
      exact ⟨⟨v, hv⟩, ⟨e x', hx'v, hx'N⟩, rfl⟩
    exact (hfin.image _).subset hsub
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    refine ⟨u, hu, fun x hx ↦ ?_⟩
    have h := hvu hx
    change r (e x) ∈ u at h
    rwa [hre x] at h

/-- Metacompactness passes to continuous retracts. -/
theorem metacompactSpace_of_retract {e : X → Y} {r : Y → X}
    (he : Continuous e) (hr : Continuous r) (hre : Function.LeftInverse r e)
    [MetacompactSpace Y] : MetacompactSpace X := by
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement
    ((fun u ↦ r ⁻¹' u) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage hr)
    (by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU ▸ mem_univ (r y))
      exact mem_sUnion.2 ⟨r ⁻¹' u, mem_image_of_mem _ hu, hyu⟩)
  let W : Set (Set X) := (fun v ↦ e ⁻¹' v) '' V
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hVo v hv).preimage he
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ (e x))
    exact mem_sUnion.2 ⟨e ⁻¹' v, mem_image_of_mem _ hv, hxv⟩
  · intro x
    have hsub : {w : W | x ∈ (w : Set X)} ⊆
        (fun v : V ↦ (⟨e ⁻¹' v.val, mem_image_of_mem _ v.property⟩ : W)) ''
          {v : V | e x ∈ (v : Set Y)} := by
      rintro ⟨w, v, hv, rfl⟩ hxv
      exact ⟨⟨v, hv⟩, hxv, rfl⟩
    exact ((hVf (e x)).image _).subset hsub
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    refine ⟨u, hu, fun x hx ↦ ?_⟩
    have h := hvu hx
    change r (e x) ∈ u at h
    rwa [hre x] at h

/-- Countable metacompactness passes to continuous retracts. -/
theorem countablyMetacompactSpace_of_retract {e : X → Y} {r : Y → X}
    (he : Continuous e) (hr : Continuous r) (hre : Function.LeftInverse r e)
    [CountablyMetacompactSpace Y] : CountablyMetacompactSpace X := by
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    ((fun u ↦ r ⁻¹' u) '' U)
    (hUc.image _)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage hr)
    (by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU ▸ mem_univ (r y))
      exact mem_sUnion.2 ⟨r ⁻¹' u, mem_image_of_mem _ hu, hyu⟩)
  let W : Set (Set X) := (fun v ↦ e ⁻¹' v) '' V
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hVo v hv).preimage he
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ (e x))
    exact mem_sUnion.2 ⟨e ⁻¹' v, mem_image_of_mem _ hv, hxv⟩
  · intro x
    have hsub : {w : W | x ∈ (w : Set X)} ⊆
        (fun v : V ↦ (⟨e ⁻¹' v.val, mem_image_of_mem _ v.property⟩ : W)) ''
          {v : V | e x ∈ (v : Set Y)} := by
      rintro ⟨w, v, hv, rfl⟩ hxv
      exact ⟨⟨v, hv⟩, hxv, rfl⟩
    exact ((hVf (e x)).image _).subset hsub
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    refine ⟨u, hu, fun x hx ↦ ?_⟩
    have h := hvu hx
    change r (e x) ∈ u at h
    rwa [hre x] at h

/-! ### 2. Reflection and preservation theorems for countable powers -/

/-- If `ℕ → X` has countable tightness, so does `X`. -/
theorem countablyTightSpace_of_pi_nat [CountablyTightSpace (ℕ → X)] : CountablyTightSpace X :=
  countablyTightSpace_of_isInducing isEmbedding_const_nat.isInducing

/-- If `ℕ → X` is Fréchet–Urysohn, so is `X`. -/
theorem frechetUrysohnSpace_of_pi_nat [FrechetUrysohnSpace (ℕ → X)] : FrechetUrysohnSpace X :=
  frechetUrysohnSpace_of_isInducing isEmbedding_const_nat.isInducing

/-- If `ℕ → X` is sequential, so is `X`. -/
theorem sequentialSpace_of_pi_nat [SequentialSpace (ℕ → X)] : SequentialSpace X :=
  sequentialSpace_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is fully `T₄`, so is `X`. -/
theorem fullyT4Space_of_pi_nat [FullyT4Space (ℕ → X)] : FullyT4Space X :=
  fullyT4Space_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is fully normal, so is `X`. -/
theorem fullyNormal_of_pi_nat (h : FullyT4Space (ℕ → X) ∧ T1Space (ℕ → X)) :
    FullyT4Space X ∧ T1Space X :=
  ⟨@fullyT4Space_of_pi_nat X _ h.1, t1Space_pi_nat_iff.1 h.2⟩

/-- If `ℕ → X` is paracompact, so is `X`. -/
theorem paracompactSpace_of_pi_nat [ParacompactSpace (ℕ → X)] : ParacompactSpace X :=
  paracompactSpace_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is countably paracompact, so is `X`. -/
theorem countablyParacompactSpace_of_pi_nat [CountablyParacompactSpace (ℕ → X)] :
    CountablyParacompactSpace X :=
  countablyParacompactSpace_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is metacompact, so is `X`. -/
theorem metacompactSpace_of_pi_nat [MetacompactSpace (ℕ → X)] : MetacompactSpace X :=
  metacompactSpace_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is countably metacompact, so is `X`. -/
theorem countablyMetacompactSpace_of_pi_nat [CountablyMetacompactSpace (ℕ → X)] :
    CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is semiregular, so is `X`. -/
theorem semiregularSpace_of_pi_nat [h : SemiregularSpace (ℕ → X)] : SemiregularSpace X := by
  classical
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro s hs
    rw [← hs]
    exact isOpen_interior
  · intro x U hxU hUo
    have hpre : IsOpen ((fun f : ℕ → X ↦ f 0) ⁻¹' U) := hUo.preimage (continuous_apply 0)
    have hxpre : Function.const ℕ x ∈ (fun f : ℕ → X ↦ f 0) ⁻¹' U := hxU
    obtain ⟨W, hWreg, hxW, hWU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hxpre hpre
    have hWo : IsOpen W := by
      rw [← hWreg]
      exact isOpen_interior
    obtain ⟨I, t, ht, hItW⟩ := isOpen_pi_iff.1 hWo (Function.const ℕ x) hxW
    let t0 : Set X := if 0 ∈ I then t 0 else U
    have ht0o : IsOpen t0 := by
      dsimp [t0]
      split_ifs with h0
      · exact (ht 0 h0).1
      · exact hUo
    have hxt0 : x ∈ t0 := by
      dsimp [t0]
      split_ifs with h0
      · exact (ht 0 h0).2
      · exact hxU
    refine ⟨interior (closure t0), ?_, ?_, ?_⟩
    · exact Subset.antisymm (interior_mono (closure_minimal interior_subset isClosed_closure))
        (interior_maximal subset_closure isOpen_interior)
    · exact interior_maximal subset_closure ht0o hxt0
    · intro y hy
      by_cases h0 : 0 ∈ I
      · have hy' : y ∈ interior (closure (t 0)) := by simpa [t0, h0] using hy
        let z : ℕ → X := Function.update (Function.const ℕ x) 0 y
        have hbox_open : IsOpen ((I : Set ℕ).pi fun i ↦ interior (closure (t i))) :=
          isOpen_set_pi I.finite_toSet fun _ _ ↦ isOpen_interior
        have hbox_sub : ((I : Set ℕ).pi fun i ↦ interior (closure (t i))) ⊆ closure W := by
          calc
            ((I : Set ℕ).pi fun i ↦ interior (closure (t i)))
                ⊆ (I : Set ℕ).pi fun i ↦ closure (t i) :=
              pi_mono fun _ _ ↦ interior_subset
            _ = closure ((I : Set ℕ).pi t) := (closure_pi_set (I : Set ℕ) t).symm
            _ ⊆ closure W := closure_mono hItW
        have hz_box : z ∈ (I : Set ℕ).pi fun i ↦ interior (closure (t i)) := by
          intro i hi
          rcases eq_or_ne i 0 with rfl | hne
          · simpa [z] using hy'
          · simp only [z, Function.update_of_ne hne, Function.const_apply]
            exact interior_maximal subset_closure (ht i hi).1 (ht i hi).2
        have hzW : z ∈ W := by
          rw [← hWreg]
          exact interior_maximal hbox_sub hbox_open hz_box
        have hzy : z 0 ∈ U := hWU hzW
        simpa [z] using hzy
      · let z : ℕ → X := Function.update (Function.const ℕ x) 0 y
        have hzIt : z ∈ (I : Set ℕ).pi t := by
          intro i hi
          have hne : i ≠ 0 := fun h' ↦ h0 (h' ▸ hi)
          simp only [z, Function.update_of_ne hne, Function.const_apply]
          exact (ht i hi).2
        have hzy : z 0 ∈ U := hWU (hItW hzIt)
        simpa [z] using hzy

/-- A countable power is semiregular iff the base space is. -/
theorem semiregularSpace_pi_nat_iff : SemiregularSpace (ℕ → X) ↔ SemiregularSpace X :=
  ⟨fun _ ↦ semiregularSpace_of_pi_nat, fun _ ↦ semiregularSpace_pi_nat⟩

/-- Countable powers preserve having a sigma-locally finite base. -/
theorem sigmaLocallyFiniteBase_pi_nat [SigmaLocallyFiniteBase X] :
    SigmaLocallyFiniteBase (ℕ → X) := by
  classical
  obtain ⟨B, hB, hbf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  let ι := Σ F : Finset ℕ, F → ℕ
  have : Countable ι := inferInstance
  have : Nonempty ι := ⟨⟨∅, fun x ↦ nomatch x⟩⟩
  let fam (p : ι) : Set (Set (ℕ → X)) :=
    {w | ∃ u : p.1 → Set X, (∀ i : p.1, u i ∈ B (p.2 i)) ∧
      w = (p.1 : Set ℕ).pi (fun n ↦ if h : n ∈ p.1 then u ⟨n, h⟩ else univ)}
  have hbasis : IsTopologicalBasis (⋃ p : ι, fam p) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro w hw
      obtain ⟨p, u, hu, rfl⟩ := mem_iUnion.1 hw
      refine isOpen_set_pi p.1.finite_toSet fun n hn ↦ ?_
      have hn' : n ∈ p.1 := Finset.mem_coe.1 hn
      simp only [hn', ↓reduceDIte]
      exact hB.isOpen (mem_iUnion.2 ⟨p.2 ⟨n, hn'⟩, hu ⟨n, hn'⟩⟩)
    · intro x s hxs hso
      obtain ⟨F, t, ht, hFs⟩ := isOpen_pi_iff.1 hso x hxs
      have hchoose : ∀ i : F, ∃ k : ℕ, ∃ u ∈ B k, x i.val ∈ u ∧ u ⊆ t i.val := by
        intro i
        obtain ⟨u, hu, hxu, hut⟩ := hB.exists_subset_of_mem_open (ht i.val i.property).2
          (ht i.val i.property).1
        obtain ⟨k, hk⟩ := mem_iUnion.1 hu
        exact ⟨k, u, hk, hxu, hut⟩
      choose k u huB hxu hut using hchoose
      let w : Set (ℕ → X) := (F : Set ℕ).pi (fun n ↦ if h : n ∈ F then u ⟨n, h⟩ else univ)
      refine ⟨w, mem_iUnion.2 ⟨⟨F, k⟩, u, huB, rfl⟩, ?_, ?_⟩
      · intro n hn
        have hn' : n ∈ F := Finset.mem_coe.1 hn
        simp only [hn', ↓reduceDIte]
        exact hxu ⟨n, hn'⟩
      · intro y hy
        apply hFs
        intro n hn
        have hn' : n ∈ F := Finset.mem_coe.1 hn
        have hyn := hy n hn
        dsimp only at hyn
        rw [dite_eq_left hn'] at hyn
        exact hut ⟨n, hn'⟩ hyn
  have hlf : ∀ p : ι, LocallyFinite (fun w : fam p ↦ (w : Set (ℕ → X))) := by
    rintro ⟨F, k⟩ x
    have hnbd : ∀ i : F, ∃ N ∈ 𝓝 (x i.val), {b : B (k i) | ((b : Set X) ∩ N).Nonempty}.Finite :=
      fun i ↦ hbf (k i) (x i.val)
    choose N hN hNfin using hnbd
    let M : Set (ℕ → X) := (F : Set ℕ).pi (fun n ↦ if h : n ∈ F then N ⟨n, h⟩ else univ)
    have hM : M ∈ 𝓝 x := by
      rw [nhds_pi]
      refine Filter.mem_pi.2 ⟨F, F.finite_toSet,
        fun n ↦ if h : n ∈ F then N ⟨n, h⟩ else univ, ?_, Subset.rfl⟩
      intro n
      by_cases hn : n ∈ F
      · simp only [hn, ↓reduceDIte]; exact hN ⟨n, hn⟩
      · simp only [hn, ↓reduceDIte]; exact univ_mem
    refine ⟨M, hM, ?_⟩
    let S : Set (∀ i : F, B (k i)) :=
      Set.univ.pi fun i : F ↦ {b : B (k i) | ((b : Set X) ∩ N i).Nonempty}
    have hSfin : S.Finite := Set.Finite.pi fun i ↦ hNfin i
    let Φ : (∀ i : F, B (k i)) → Set (ℕ → X) := fun u ↦
      (F : Set ℕ).pi (fun n ↦ if h : n ∈ F then (u ⟨n, h⟩ : Set X) else univ)
    have hsub : Subtype.val '' {w : fam ⟨F, k⟩ | ((w : Set (ℕ → X)) ∩ M).Nonempty} ⊆ Φ '' S := by
      rintro _ ⟨⟨w, u, hu, rfl⟩, ⟨z, hzw, hzM⟩, rfl⟩
      refine ⟨fun i ↦ ⟨u i, hu i⟩, ?_, rfl⟩
      intro i _
      have h1 := hzw i.val (Finset.mem_coe.2 i.property)
      have h2 := hzM i.val (Finset.mem_coe.2 i.property)
      simp only [i.property, ↓reduceDIte] at h1 h2
      exact ⟨z i.val, h1, h2⟩
    exact ((hSfin.image Φ).subset hsub).of_finite_image Subtype.val_injective.injOn
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  refine ⟨⟨fun n ↦ fam (e n), ?_, fun n ↦ hlf (e n)⟩⟩
  convert hbasis using 1
  ext w
  simp only [mem_iUnion]
  constructor
  · rintro ⟨n, hn⟩; exact ⟨e n, hn⟩
  · rintro ⟨p, hp⟩
    obtain ⟨n, rfl⟩ := he p
    exact ⟨n, hp⟩

/-- A countable power has a sigma-locally finite base iff the base space does. -/
theorem sigmaLocallyFiniteBase_pi_nat_iff :
    SigmaLocallyFiniteBase (ℕ → X) ↔ SigmaLocallyFiniteBase X :=
  ⟨fun _ ↦ sigmaLocallyFiniteBase_of_isInducing isEmbedding_const_nat.isInducing,
   fun _ ↦ sigmaLocallyFiniteBase_pi_nat⟩

/-- If `ℕ → X` is limit-point compact, so is `X`. -/
theorem limitPointCompact_of_pi_nat
    (h : ∀ s : Set (ℕ → X), s.Infinite → ∃ y, AccPt y (𝓟 s)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  have hcs : (Function.const ℕ '' s).Infinite :=
    hs.image (Function.const_injective (α := ℕ)).injOn
  obtain ⟨y, hy⟩ := h (Function.const ℕ '' s) hcs
  by_cases hspec : ∃ a ∈ s, ∃ k : ℕ, y k ≠ a ∧ y k ∈ closure ({a} : Set X)
  · obtain ⟨a, has, k, hne, hcl⟩ := hspec
    refine ⟨y k, ?_⟩
    rw [accPt_iff_nhds]
    intro U hU
    have haU : a ∈ U := by
      rcases mem_closure_iff_nhds.1 hcl U hU with ⟨z, hzU, hza⟩
      rwa [mem_singleton_iff.1 hza] at hzU
    exact ⟨a, ⟨haU, has⟩, hne.symm⟩
  · refine ⟨y 0, ?_⟩
    rw [accPt_iff_nhds]
    intro U hU
    by_cases heq : y = Function.const ℕ (y 0)
    · have hpre : (fun f : ℕ → X ↦ f 0) ⁻¹' U ∈ 𝓝 y :=
        (continuous_apply 0).continuousAt.preimage_mem_nhds hU
      obtain ⟨z, ⟨hzU, a, has, rfl⟩, hzne⟩ := accPt_iff_nhds.1 hy _ hpre
      refine ⟨a, ⟨hzU, has⟩, ?_⟩
      intro ha0
      apply hzne
      rw [heq, ha0]
    · have hexk : ∃ k : ℕ, y k ≠ y 0 := by
        by_contra h'
        push Not at h'
        exact heq (funext h')
      obtain ⟨k, hk⟩ := hexk
      by_cases hy0s : y 0 ∈ s
      · have hnotcl : y k ∉ closure ({y 0} : Set X) := fun hcl ↦
          hspec ⟨y 0, hy0s, k, hk, hcl⟩
        rw [mem_closure_iff_nhds] at hnotcl
        push Not at hnotcl
        obtain ⟨W, hW, hWdisj⟩ := hnotcl
        have hnbd : (fun f : ℕ → X ↦ f 0) ⁻¹' U ∩ (fun f : ℕ → X ↦ f k) ⁻¹' W ∈ 𝓝 y :=
          inter_mem ((continuous_apply 0).continuousAt.preimage_mem_nhds hU)
            ((continuous_apply k).continuousAt.preimage_mem_nhds hW)
        obtain ⟨z, ⟨⟨hzU, hzW⟩, a, has, rfl⟩, -⟩ := accPt_iff_nhds.1 hy _ hnbd
        refine ⟨a, ⟨hzU, has⟩, ?_⟩
        intro ha0
        rw [ha0] at hzW
        exact Set.eq_empty_iff_forall_notMem.1 hWdisj (y 0) ⟨hzW, mem_singleton (y 0)⟩
      · have hpre : (fun f : ℕ → X ↦ f 0) ⁻¹' U ∈ 𝓝 y :=
          (continuous_apply 0).continuousAt.preimage_mem_nhds hU
        obtain ⟨z, ⟨hzU, a, has, rfl⟩, -⟩ := accPt_iff_nhds.1 hy _ hpre
        exact ⟨a, ⟨hzU, has⟩, fun ha0 ↦ hy0s (ha0 ▸ has)⟩

/-! ### 3. KC-space and KC-square transfer theorems -/

/-- The countable power `ℕ → X` is KC iff `X` has KC square. -/
theorem kcSpace_pi_nat_iff_kcSquare : KCSpace (ℕ → X) ↔ KCSquare X := by
  constructor
  · intro h
    refine ⟨⟨fun s hs ↦ ?_⟩⟩
    let e : X × X → ℕ → X := fun p n ↦ if n = 0 then p.1 else p.2
    have hec : Continuous e :=
      continuous_pi fun n ↦ by
        by_cases h0 : n = 0
        · simpa [e, h0] using continuous_fst
        · simpa [e, h0] using continuous_snd
    have heinj : Injective e := by
      intro p q hpq
      have h0 : p.1 = q.1 := by simpa [e] using congrFun hpq 0
      have h1 : p.2 = q.2 := by simpa [e] using congrFun hpq 1
      exact Prod.ext h0 h1
    have hcl : IsClosed (e '' s) := h.isClosed_of_isCompact (e '' s) (hs.image hec)
    simpa only [preimage_image_eq _ heinj] using hcl.preimage hec
  · intro h
    exact kcSpace_pow_of_kcSquare ℕ h

/-- If `ℕ → X` is KC, then `X` is KC. -/
theorem kcSpace_of_pi_nat [h : KCSpace (ℕ → X)] : KCSpace X :=
  @kcSpace_of_kcSquare X _ (kcSpace_pi_nat_iff_kcSquare.1 h)

/-- The homeomorphism `(ℕ → X) × (ℕ → X) ≃ₜ (ℕ → X)` by interleaving even and odd coordinates. -/
private def piNatProdHomeomorph : ((ℕ → X) × (ℕ → X)) ≃ₜ (ℕ → X) where
  toFun p n := if n % 2 = 0 then p.1 (n / 2) else p.2 (n / 2)
  invFun f := (fun n ↦ f (2 * n), fun n ↦ f (2 * n + 1))
  left_inv p := by
    ext n <;> simp [Nat.mul_div_right _ (by decide : 0 < 2), Nat.add_div (by decide : 0 < 2)]
  right_inv f := by
    ext n
    by_cases h : n % 2 = 0
    · simp only [h, ↓reduceIte]
      congr 1
      omega
    · simp only [h, ↓reduceIte]
      congr 1
      omega
  continuous_toFun := continuous_pi fun n ↦ by
    by_cases h : n % 2 = 0
    · simp only [h, ↓reduceIte]
      exact (continuous_apply (n / 2)).comp continuous_fst
    · simp only [h, ↓reduceIte]
      exact (continuous_apply (n / 2)).comp continuous_snd
  continuous_invFun :=
    (continuous_pi fun n ↦ continuous_apply (2 * n)).prodMk
      (continuous_pi fun n ↦ continuous_apply (2 * n + 1))

/-- A countable power has KC square iff the base space does. -/
theorem kcSquare_pi_nat_iff : KCSquare (ℕ → X) ↔ KCSquare X := by
  constructor
  · intro h
    have hkc : KCSpace (ℕ → X) := @kcSpace_of_kcSquare (ℕ → X) _ h
    exact kcSpace_pi_nat_iff_kcSquare.1 hkc
  · intro h
    have hkc : KCSpace (ℕ → X) := kcSpace_pi_nat_iff_kcSquare.2 h
    exact ⟨(Homeomorph.kcSpace_iff piNatProdHomeomorph).2 hkc⟩

/-! ### 4. Biconnectedness and dispersion points of countable powers -/

/-- The homeomorphism `(ℕ → X) ≃ₜ X × (ℕ → X)` peeling off coordinate `0`. -/
private def piNatHeadTailHomeomorph : (ℕ → X) ≃ₜ X × (ℕ → X) where
  toFun f := (f 0, fun n ↦ f (n + 1))
  invFun p n := match n with | 0 => p.1 | n + 1 => p.2 n
  left_inv f := by
    ext n
    cases n <;> rfl
  right_inv p := by
    ext <;> rfl
  continuous_toFun :=
    (continuous_apply 0).prodMk (continuous_pi fun n ↦ continuous_apply (n + 1))
  continuous_invFun := continuous_pi fun n ↦ by
    cases n with
    | zero => exact continuous_fst
    | succ k => exact (continuous_apply k).comp continuous_snd

/-- In a countable power of a connected space with at least two points, the complement of any point
is preconnected. -/
theorem isPreconnected_compl_singleton_pi_nat [PreconnectedSpace X] [Nontrivial X] (p : ℕ → X) :
    IsPreconnected ({p}ᶜ : Set (ℕ → X)) := by
  classical
  have hex : ∀ n, ∃ b : X, b ≠ p n := fun n ↦ exists_ne (p n)
  choose b hb using hex
  have hslice : ∀ (k : ℕ) (c : X), c ≠ p k →
      IsPreconnected {g : ℕ → X | g k = c} ∧ {g : ℕ → X | g k = c} ⊆ ({p}ᶜ : Set (ℕ → X)) := by
    intro k c hc
    constructor
    · let e : (ℕ → X) → (ℕ → X) := fun g ↦ Function.update g k c
      have hec : Continuous e := continuous_pi fun n ↦ by
        by_cases hnk : n = k
        · subst hnk; simpa [e] using continuous_const
        · simpa [e, hnk] using continuous_apply n
      have hrange : range e = {g : ℕ → X | g k = c} := by
        ext g
        constructor
        · rintro ⟨f, rfl⟩; simp [e]
        · intro hgk
          refine ⟨g, funext fun n ↦ ?_⟩
          by_cases hnk : n = k
          · subst hnk; simpa [e] using hgk.symm
          · simp [e, hnk]
      rw [← hrange]
      exact isPreconnected_range hec
    · intro g hgk hgp
      rw [mem_singleton_iff] at hgp
      exact hc (hgp ▸ hgk.symm)
  have hcover : ∀ f ∈ ({p}ᶜ : Set (ℕ → X)),
      ∃ C : Set (ℕ → X), IsPreconnected C ∧ C ⊆ ({p}ᶜ : Set (ℕ → X)) ∧ b ∈ C ∧ f ∈ C := by
    intro f hf
    have hfne : f ≠ p := fun hfp ↦ hf (mem_singleton_iff.2 hfp)
    have hexk : ∃ k, f k ≠ p k := by
      by_contra h'
      push Not at h'
      exact hfne (funext h')
    obtain ⟨k, hk⟩ := hexk
    let m := k + 1
    have hmk : m ≠ k := Nat.succ_ne_self k
    let hpt : ℕ → X := Function.update b k (f k)
    obtain ⟨hC1c, hC1sub⟩ := hslice k (f k) hk
    obtain ⟨hC2c, hC2sub⟩ := hslice m (b m) (hb m)
    refine ⟨{g : ℕ → X | g k = f k} ∪ {g : ℕ → X | g m = b m},
      hC1c.union hpt (by simp [hpt]) (by simp [hpt, hmk]) hC2c,
      union_subset hC1sub hC2sub, Or.inr rfl, Or.inl rfl⟩
  choose C hCc hCsub hbC hfC using hcover
  let 𝒞 : Set (Set (ℕ → X)) := range (fun f : ({p}ᶜ : Set (ℕ → X)) ↦ C f.val f.property)
  have heq : ({p}ᶜ : Set (ℕ → X)) = ⋃₀ 𝒞 := by
    ext f
    constructor
    · intro hf
      exact mem_sUnion.2 ⟨C f hf, ⟨⟨f, hf⟩, rfl⟩, hfC f hf⟩
    · intro hf
      obtain ⟨s, ⟨g, rfl⟩, hfs⟩ := mem_sUnion.1 hf
      exact hCsub g.val g.property hfs
  rw [heq]
  exact isPreconnected_sUnion b 𝒞 (by rintro _ ⟨g, rfl⟩; exact hbC g.val g.property)
    (by rintro _ ⟨g, rfl⟩; exact hCc g.val g.property)

/-- A countable power is biconnected iff the base space has at most one point. -/
theorem biconnectedSpace_pi_nat_iff : BiconnectedSpace (ℕ → X) ↔ Subsingleton X := by
  constructor
  · intro h
    by_contra hns
    have : Nontrivial X := not_subsingleton_iff_nontrivial.1 hns
    have : PreconnectedSpace X := preconnectedSpace_pi_nat_iff.1 h.toPreconnectedSpace
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    have : BiconnectedSpace (X × (ℕ → X)) :=
      biconnectedSpace_of_homeomorph piNatHeadTailHomeomorph h
    let p : ℕ → X := Function.const ℕ a
    let S : Set (X × (ℕ → X)) := {a} ×ˢ ({p}ᶜ : Set (ℕ → X))
    let T : Set (X × (ℕ → X)) := (univ ×ˢ {p}) ∪ (({a}ᶜ : Set X) ×ˢ univ)
    have hSc : IsPreconnected S :=
      isPreconnected_singleton.prod (isPreconnected_compl_singleton_pi_nat p)
    have hTc : IsPreconnected T := by
      have h1 : IsPreconnected ((univ : Set X) ×ˢ ({p} : Set (ℕ → X))) :=
        isPreconnected_univ.prod isPreconnected_singleton
      let pieces : Set (Set (X × (ℕ → X))) :=
        range fun x : ({a}ᶜ : Set X) ↦ ((univ : Set X) ×ˢ {p}) ∪ ({x.val} ×ˢ (univ : Set (ℕ → X)))
      have hT_eq : T = ⋃₀ pieces := by
        ext ⟨x, g⟩
        simp only [T, pieces, mem_union, mem_prod, mem_univ, true_and, mem_singleton_iff,
          mem_compl_iff, and_true, mem_sUnion, mem_range, Subtype.exists]
        constructor
        · rintro (rfl | hx)
          · exact ⟨_, ⟨b, hab.symm, rfl⟩, Or.inl ⟨mem_univ _, rfl⟩⟩
          · exact ⟨_, ⟨x, hx, rfl⟩, Or.inr ⟨rfl, mem_univ _⟩⟩
        · rintro ⟨_, ⟨y, hy, rfl⟩, ⟨-, hgp⟩ | ⟨hxy, -⟩⟩
          · exact Or.inl hgp
          · exact Or.inr (by change x = y at hxy; exact hxy ▸ hy)
      rw [hT_eq]
      refine isPreconnected_sUnion (a, p) pieces ?_ ?_
      · rintro _ ⟨x, rfl⟩
        exact Or.inl ⟨mem_univ _, rfl⟩
      · rintro _ ⟨x, rfl⟩
        exact h1.union (x.val, p) ⟨mem_univ _, rfl⟩ ⟨rfl, mem_univ _⟩
          (isPreconnected_singleton.prod isPreconnected_univ)
    have hdisj : Disjoint S T := by
      rw [Set.disjoint_left]
      rintro ⟨x, g⟩ ⟨hxa, hgp⟩ (⟨-, hgp'⟩ | ⟨hxne, -⟩)
      · exact hgp hgp'
      · exact hxne hxa
    have hunion : S ∪ T = univ := by
      ext ⟨x, g⟩
      simp only [S, T, mem_union, mem_prod, mem_singleton_iff, mem_compl_iff, mem_univ,
        true_and, and_true, iff_true]
      by_cases hx : x = a
      · by_cases hg : g = p
        · exact Or.inr (Or.inl hg)
        · exact Or.inl ⟨hx, hg⟩
      · exact Or.inr (Or.inr hx)
    have hSns : ¬ S.Subsingleton := by
      intro hss
      let g1 : ℕ → X := Function.const ℕ b
      let g2 : ℕ → X := Function.update (Function.const ℕ b) 0 a
      have hg1 : (a, g1) ∈ S := ⟨rfl, fun h' ↦ hab.symm (congrFun (mem_singleton_iff.1 h') 0)⟩
      have hg2 : (a, g2) ∈ S := ⟨rfl, fun h' ↦ hab.symm (congrFun (mem_singleton_iff.1 h') 1)⟩
      have heq := congrArg Prod.snd (hss hg1 hg2)
      exact hab (congrFun heq 0).symm
    have hTns : ¬ T.Subsingleton := by
      intro hss
      have h1 : (a, p) ∈ T := Or.inl ⟨mem_univ _, rfl⟩
      have h2 : (b, p) ∈ T := Or.inl ⟨mem_univ _, rfl⟩
      exact hab (congrArg Prod.fst (hss h1 h2))
    exact not_biconnectedSpace_of_partition hSc hTc hdisj hunion hSns hTns inferInstance
  · intro _
    exact BiconnectedSpace.of_subsingleton

/-- A countable power has a dispersion point iff the base space is a singleton. -/
theorem hasDispersionPoint_pi_nat_iff :
    HasDispersionPoint (ℕ → X) ↔ Nonempty X ∧ Subsingleton X := by
  constructor
  · intro h
    have hsub : Subsingleton X := biconnectedSpace_pi_nat_iff.1 h.biconnectedSpace
    obtain ⟨p, _⟩ := h.exists_point
    exact ⟨⟨p 0⟩, hsub⟩
  · rintro ⟨hX, hsub⟩
    have : Nonempty (ℕ → X) := ⟨fun _ ↦ Classical.choice hX⟩
    exact HasDispersionPoint.of_subsingleton

/-! ### 5. Counterexamples to false transfer rules -/

/-- The two-point indiscrete space is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace_indiscretePair :
    ¬ LocallyInjectivelyPathConnectedSpace (WithTopology Bool ⊤) := by
  intro h
  let p0 : WithTopology Bool ⊤ := (WithTopology.equiv Bool ⊤).symm false
  let p1 : WithTopology Bool ⊤ := (WithTopology.equiv Bool ⊤).symm true
  obtain ⟨V, hVo, hmem, -, hArc⟩ := h.exists_open p0 univ isOpen_univ (mem_univ _)
  have hVuniv : V = univ := by
    rcases (IndiscretePair.isOpen_iff V).1 hVo with rfl | rfl
    · exact (notMem_empty _ hmem).elim
    · rfl
  let a : V := ⟨p0, hVuniv ▸ mem_univ _⟩
  let b : V := ⟨p1, hVuniv ▸ mem_univ _⟩
  have hab : a ≠ b := by
    intro heq
    have hval : p0 = p1 := congrArg Subtype.val heq
    exact Bool.false_ne_true ((WithTopology.equiv Bool ⊤).symm.injective hval)
  obtain ⟨p, hp⟩ := hArc.exists_injective_path a b hab
  have hcard : #(unitInterval) ≤ #V := Cardinal.mk_le_of_injective hp
  have hVfin : #V ≤ 2 := by
    calc
      #V ≤ #(WithTopology Bool ⊤) := Cardinal.mk_subtype_le _
      _ = #Bool := Cardinal.mk_congr (WithTopology.equiv Bool ⊤)
      _ = 2 := by simp
  have hI : #(unitInterval) = Cardinal.continuum :=
    Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 1)
  rw [hI] at hcard
  exact not_lt_of_ge (hcard.trans hVfin)
    (lt_of_lt_of_le (by norm_num : (2 : Cardinal) < Cardinal.aleph0) Cardinal.aleph0_le_continuum)

/-- The countable power of the two-point indiscrete space is indiscrete. -/
private theorem indiscreteTopology_pi_nat_indiscretePair :
    IndiscreteTopology (ℕ → WithTopology Bool ⊤) := by
  refine ⟨eq_top_iff.2 fun U hU ↦ ?_⟩
  rw [TopologicalSpace.isOpen_top_iff]
  by_cases hne : U.Nonempty
  · right
    obtain ⟨f, hfU⟩ := hne
    obtain ⟨I, t, ht, hIt⟩ := isOpen_pi_iff.1 hU f hfU
    refine eq_univ_of_forall fun g ↦ hIt fun i hi ↦ ?_
    rcases (IndiscretePair.isOpen_iff (t i)).1 (ht i hi).1 with h0 | h1
    · exfalso
      have hmem := (ht i hi).2
      rw [h0] at hmem
      exact hmem
    · rw [h1]; exact mem_univ _
  · left
    exact not_nonempty_iff_eq_empty.1 hne

/-- The countable power of the two-point indiscrete space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_pi_nat_indiscretePair :
    LocallyInjectivelyPathConnectedSpace (ℕ → WithTopology Bool ⊤) := by
  classical
  have : IndiscreteTopology (ℕ → WithTopology Bool ⊤) := indiscreteTopology_pi_nat_indiscretePair
  have hArc : InjectivelyPathConnectedSpace (ℕ → WithTopology Bool ⊤) := by
    refine ⟨fun x y hxy ↦ ?_⟩
    have hcard : #(unitInterval) = #(ℕ → WithTopology Bool ⊤) := by
      rw [Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 1), Cardinal.mk_pi,
        Cardinal.prod_const, Cardinal.mk_congr (WithTopology.equiv Bool ⊤)]
      simp [Cardinal.two_power_aleph0]
    obtain ⟨e⟩ := Cardinal.eq.1 hcard
    let e1 : unitInterval ≃ (ℕ → WithTopology Bool ⊤) :=
      e.trans (Equiv.swap (e 0) x)
    have he10 : e1 0 = x := by simp [e1]
    have hne : e1 1 ≠ x := fun h ↦ by
      have : (1 : unitInterval) = 0 := e1.injective (h.trans he10.symm)
      exact one_ne_zero (congrArg Subtype.val this)
    let e2 : unitInterval ≃ (ℕ → WithTopology Bool ⊤) :=
      e1.trans (Equiv.swap (e1 1) y)
    have he20 : e2 0 = x := by
      simp [e2, he10, Equiv.swap_apply_of_ne_of_ne hne.symm hxy]
    have he21 : e2 1 = y := by simp [e2]
    have he2c : Continuous e2 := continuous_def.2 fun s hs ↦ by
      rcases (IndiscreteTopology.isOpen_iff s).1 hs with rfl | rfl <;> simp
    exact ⟨⟨⟨e2, he2c⟩, he20, he21⟩, e2.injective⟩
  refine ⟨fun x U hU hx ↦ ?_⟩
  have hUuniv : U = univ := by
    rcases (IndiscreteTopology.isOpen_iff U).1 hU with rfl | rfl
    · exact (notMem_empty _ hx).elim
    · rfl
  refine ⟨univ, isOpen_univ, mem_univ _, hUuniv ▸ Subset.rfl, ?_⟩
  exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).2 hArc

/-- The countable power of Novak's space is not pseudocompact. -/
theorem not_pseudocompactSpace_pi_nat_novak :
    ¬ PseudocompactSpace (ℕ → NovakSpace.Carrier) := by
  intro h
  apply NovakSpace.not_pseudocompactSpace_square
  refine ⟨fun f ↦ ?_⟩
  let π : (ℕ → NovakSpace.Carrier) → NovakSpace.Carrier × NovakSpace.Carrier :=
    fun g ↦ (g 0, g 1)
  have hπc : Continuous π := (continuous_apply 0).prodMk (continuous_apply 1)
  have hπs : Surjective π := fun ⟨a, b⟩ ↦
    ⟨fun n ↦ if n = 0 then a else b, by simp [π]⟩
  have hrange : range (f.comp ⟨π, hπc⟩) = range f := by
    ext r
    simp only [mem_range, ContinuousMap.comp_apply, ContinuousMap.coe_mk]
    constructor
    · rintro ⟨g, rfl⟩; exact ⟨π g, rfl⟩
    · rintro ⟨p, rfl⟩
      obtain ⟨g, rfl⟩ := hπs p
      exact ⟨g, rfl⟩
  simpa only [hrange] using h.bddAbove_and_bddBelow_range (f.comp ⟨π, hπc⟩)

/-- The countable power of Novak's space is not countably compact. -/
theorem not_countablyCompactSpace_pi_nat_novak :
    ¬ CountablyCompactSpace (ℕ → NovakSpace.Carrier) := fun _ ↦
  not_pseudocompactSpace_pi_nat_novak inferInstance

/-- The countable power of Novak's space is not limit-point compact. -/
theorem not_limitPointCompact_pi_nat_novak :
    ¬ ∀ s : Set (ℕ → NovakSpace.Carrier), s.Infinite → ∃ x, AccPt x (𝓟 s) := fun h ↦
  not_countablyCompactSpace_pi_nat_novak
    ⟨isCountablyCompact_iff_infinite_subset_has_accPt.2 fun s _ hs ↦
      let ⟨x, hx⟩ := h s hs; ⟨x, mem_univ x, hx⟩⟩

/-- The countable power of the cofinite extension of Novak's space is not countably metacompact. -/
theorem not_countablyMetacompactSpace_pi_nat_novakCofiniteExtension :
    ¬ CountablyMetacompactSpace (ℕ → Spaces.NovakCofiniteExtension.Space) := by
  intro h
  apply Spaces.NovakCofiniteExtension.not_countablyMetacompactSpace_square
  exact countablyMetacompactSpace_of_retract
    (e := fun p : Spaces.NovakCofiniteExtension.Space × Spaces.NovakCofiniteExtension.Space ↦
      fun n : ℕ ↦ if n = 0 then p.1 else p.2)
    (r := fun f ↦ (f 0, f 1))
    (continuous_pi fun n ↦ by
      by_cases h0 : n = 0
      · simpa [h0] using continuous_fst
      · simpa [h0] using continuous_snd)
    ((continuous_apply 0).prodMk (continuous_apply 1))
    (fun ⟨_, _⟩ ↦ by simp)

/-- The countable power of the one-point compactification of the sequential fan is not KC. -/
theorem not_kcSpace_pi_nat_opcSequentialFan :
    ¬ KCSpace (ℕ → OnePoint SequentialFan) := by
  intro h
  have hsq : KCSquare (OnePoint SequentialFan) := kcSpace_pi_nat_iff_kcSquare.1 h
  have ht2 : T2Space (OnePoint SequentialFan) :=
    @t2Space_of_compactSpace_of_kcSquare (OnePoint SequentialFan) _ inferInstance hsq
  obtain ⟨U, V, hUo, hVo, hinfU, hvV, hdisj⟩ :=
    ht2.t2 (OnePoint.infty_ne_coe SequentialFan.vertex)
  obtain ⟨N, hN⟩ := OpcSequentialFan.exists_spines_subset hUo hinfU
  have hVpre : IsOpen ((OnePoint.some : SequentialFan → OnePoint SequentialFan) ⁻¹' V) :=
    hVo.preimage OnePoint.continuous_coe
  have hNfin :
      {n : ℕ | SequentialFan.pt N n ∉
        (OnePoint.some : SequentialFan → OnePoint SequentialFan) ⁻¹' V}.Finite :=
    (SequentialFan.isOpen_iff.1 hVpre hvV) N
  obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff hNfin).nonempty
  have h1 : (OnePoint.some (SequentialFan.pt N n) : OnePoint SequentialFan) ∈ U := hN N n le_rfl
  have h2 : (OnePoint.some (SequentialFan.pt N n) : OnePoint SequentialFan) ∈ V := by
    simpa using hn.2
  exact Set.disjoint_left.1 hdisj h1 h2

/-- The countable power of the van Mill–Pol Baire space is meagre (not of second category). -/
theorem isMeagre_univ_pi_nat_vanMillPolBaireSpace :
    IsMeagre (Set.univ : Set (ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace)) := by
  classical
  let B := OpenProblemFrontierSpaces.vanMillPolStationary
  have hB : OpenProblems.Solutions.StationaryBaire.Unbounded B :=
    OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
      OpenProblemFrontierSpaces.vanMillPolStationary_isStationary
  have hBc : OpenProblems.Solutions.StationaryBaire.Unbounded Bᶜ :=
    OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
      OpenProblemFrontierSpaces.vanMillPolStationary_compl_isStationary
  obtain ⟨f0, -, hf0⟩ := OpenProblems.Solutions.StationaryBaire.exists_mem_cyl hB []
  obtain ⟨g0, -, hg0⟩ := OpenProblems.Solutions.StationaryBaire.exists_mem_cyl hBc []
  let pL : OpenProblemFrontierSpaces.VanMillPolBaireSpace := Sum.inl ⟨f0, hf0⟩
  let pR : OpenProblemFrontierSpaces.VanMillPolBaireSpace := Sum.inr ⟨g0, hg0⟩
  let AllL : Set (ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    {x | ∀ k, ∃ a, x k = Sum.inl a}
  have hAllL_closed : IsClosed AllL := by
    have : AllL = ⋂ k, (fun x : ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace ↦ x k) ⁻¹'
        range Sum.inl := by ext x; simp [AllL, eq_comm]
    rw [this]
    exact isClosed_iInter fun k ↦ isClosed_range_inl.preimage (continuous_apply k)
  have hAllL_nd : IsNowhereDense AllL := by
    change interior (closure AllL) = ∅
    rw [hAllL_closed.closure_eq]
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨I, t, ht, hIt⟩ := isOpen_pi_iff.1 isOpen_interior x hx
    let k := I.sup id + 1
    have hkI : k ∉ I := fun hk ↦ Nat.not_succ_le_self (I.sup id) (Finset.le_sup (f := id) hk)
    let x' := Function.update x k pR
    have hx' : x' ∈ AllL := interior_subset (hIt fun i hi ↦ by
      have hne : i ≠ k := fun h ↦ hkI (h ▸ hi)
      simpa [x', hne] using (ht i hi).2)
    obtain ⟨a, ha⟩ := hx' k
    simp [x', pR] at ha
  let AllR : Set (ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    {x | ∀ k, ∃ b, x k = Sum.inr b}
  have hAllR_closed : IsClosed AllR := by
    have : AllR = ⋂ k, (fun x : ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace ↦ x k) ⁻¹'
        range Sum.inr := by ext x; simp [AllR, eq_comm]
    rw [this]
    exact isClosed_iInter fun k ↦ isClosed_range_inr.preimage (continuous_apply k)
  have hAllR_nd : IsNowhereDense AllR := by
    change interior (closure AllR) = ∅
    rw [hAllR_closed.closure_eq]
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨I, t, ht, hIt⟩ := isOpen_pi_iff.1 isOpen_interior x hx
    let k := I.sup id + 1
    have hkI : k ∉ I := fun hk ↦ Nat.not_succ_le_self (I.sup id) (Finset.le_sup (f := id) hk)
    let x' := Function.update x k pL
    have hx' : x' ∈ AllR := interior_subset (hIt fun i hi ↦ by
      have hne : i ≠ k := fun h ↦ hkI (h ▸ hi)
      simpa [x', hne] using (ht i hi).2)
    obtain ⟨b, hb⟩ := hx' k
    simp [x', pL] at hb
  let Piece (i j n : ℕ) : Set (ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    {x | ∃ (a : OpenProblems.Solutions.StationaryBaire.SupSpace B)
           (b : OpenProblems.Solutions.StationaryBaire.SupSpace Bᶜ),
      x i = Sum.inl a ∧ x j = Sum.inr b ∧
        (a, b) ∉ OpenProblems.Solutions.StationaryBaire.interleave B Bᶜ n}
  have hPiece_nd : ∀ i j n, i ≠ j → IsNowhereDense (Piece i j n) := by
    intro i j n hij
    have hPiece_closed : IsClosed (Piece i j n) := by
      have hDopen : IsOpen (OpenProblems.Solutions.StationaryBaire.interleave B Bᶜ n) :=
        OpenProblems.Solutions.StationaryBaire.isOpen_interleave B Bᶜ n
      rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro x hx
      cases hxi : x i with
      | inr b =>
        refine ⟨(fun y ↦ y i) ⁻¹' range Sum.inr, ?_, isOpen_range_inr.preimage (continuous_apply i),
          ⟨b, hxi.symm⟩⟩
        rintro y ⟨b', hb'⟩ ⟨a, -, ha, -, -⟩
        exact Sum.inr_ne_inl (hb'.trans ha)
      | inl a =>
        cases hxj : x j with
        | inl a' =>
          refine ⟨(fun y ↦ y j) ⁻¹' range Sum.inl, ?_,
            isOpen_range_inl.preimage (continuous_apply j), ⟨a', hxj.symm⟩⟩
          rintro y ⟨a'', ha''⟩ ⟨-, b, -, hb, -⟩
          exact Sum.inl_ne_inr (ha''.trans hb)
        | inr b =>
          have hab : (a, b) ∈ OpenProblems.Solutions.StationaryBaire.interleave B Bᶜ n := by
            by_contra hnot
            exact hx ⟨a, b, hxi, hxj, hnot⟩
          obtain ⟨V, W, hVo, hWo, haV, hbW, hVW⟩ := isOpen_prod_iff.1 hDopen a b hab
          refine ⟨((fun y ↦ y i) ⁻¹' (Sum.inl '' V)) ∩ ((fun y ↦ y j) ⁻¹' (Sum.inr '' W)),
            ?_, (isOpenMap_inl _ hVo).preimage (continuous_apply i) |>.inter
              ((isOpenMap_inr _ hWo).preimage (continuous_apply j)),
            ⟨⟨a, haV, hxi.symm⟩, ⟨b, hbW, hxj.symm⟩⟩⟩
          rintro y ⟨⟨a', ha'V, ha'eq⟩, ⟨b', hb'W, hb'eq⟩⟩ ⟨a'', b'', ha'', hb'', hnot⟩
          have ha_eq : a' = a'' := Sum.inl_injective (ha'eq.trans ha'')
          have hb_eq : b' = b'' := Sum.inr_injective (hb'eq.trans hb'')
          exact hnot (hVW ⟨ha_eq ▸ ha'V, hb_eq ▸ hb'W⟩)
    change interior (closure (Piece i j n)) = ∅
    rw [hPiece_closed.closure_eq]
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨a, b, hxi, hxj, -⟩ := interior_subset hx
    obtain ⟨I, t, ht, hIt⟩ := isOpen_pi_iff.1 isOpen_interior x hx
    let Ui : Set (OpenProblems.Solutions.StationaryBaire.SupSpace B) :=
      if hi : i ∈ I then Sum.inl ⁻¹' t i else univ
    let Uj : Set (OpenProblems.Solutions.StationaryBaire.SupSpace Bᶜ) :=
      if hj : j ∈ I then Sum.inr ⁻¹' t j else univ
    have hUio : IsOpen Ui := by
      dsimp [Ui]; split_ifs with hi
      · exact (ht i hi).1.preimage continuous_inl
      · exact isOpen_univ
    have hUjo : IsOpen Uj := by
      dsimp [Uj]; split_ifs with hj
      · exact (ht j hj).1.preimage continuous_inr
      · exact isOpen_univ
    have haUi : a ∈ Ui := by
      dsimp [Ui]; split_ifs with hi
      · change Sum.inl a ∈ t i; rw [← hxi]; exact (ht i hi).2
      · exact mem_univ _
    have hbUj : b ∈ Uj := by
      dsimp [Uj]; split_ifs with hj
      · change Sum.inr b ∈ t j; rw [← hxj]; exact (ht j hj).2
      · exact mem_univ _
    have hdense := OpenProblems.Solutions.StationaryBaire.dense_interleave hB hBc n
    obtain ⟨⟨a', b'⟩, ⟨ha'Ui, hb'Uj⟩, hmemD⟩ :=
      dense_iff_inter_open.1 hdense (Ui ×ˢ Uj) (hUio.prod hUjo) ⟨(a, b), haUi, hbUj⟩
    let y := Function.update (Function.update x i (Sum.inl a')) j (Sum.inr b')
    have hyI : y ∈ (I : Set ℕ).pi t := by
      intro k hk
      have hk' : k ∈ I := Finset.mem_coe.1 hk
      rcases eq_or_ne k j with rfl | hkj
      · simp only [y, Function.update_self]
        simpa [Uj, hk'] using hb'Uj
      · rcases eq_or_ne k i with rfl | hki
        · simp only [y, Function.update_of_ne hij, Function.update_self]
          simpa [Ui, hk'] using ha'Ui
        · simp only [y, Function.update_of_ne hkj, Function.update_of_ne hki]
          exact (ht k hk').2
    obtain ⟨a'', b'', ha'', hb'', hnot⟩ := interior_subset (hIt hyI)
    have h1 : y i = Sum.inl a' := by simp [y, hij]
    have h2 : y j = Sum.inr b' := by simp [y]
    have ha_eq : a' = a'' := Sum.inl_injective (h1.symm.trans ha'')
    have hb_eq : b' = b'' := Sum.inr_injective (h2.symm.trans hb'')
    exact hnot (ha_eq ▸ hb_eq ▸ hmemD)
  have hcov : (Set.univ : Set (ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace)) ⊆
      AllL ∪ AllR ∪ ⋃ p : {p : ℕ × ℕ × ℕ // p.1 ≠ p.2.1}, Piece p.val.1 p.val.2.1 p.val.2.2 := by
    intro x _
    by_cases hL : x ∈ AllL
    · exact Or.inl (Or.inl hL)
    · by_cases hR : x ∈ AllR
      · exact Or.inl (Or.inr hR)
      · right
        simp only [AllL, mem_ofPred_eq, not_forall] at hL
        simp only [AllR, mem_ofPred_eq, not_forall] at hR
        obtain ⟨j, hj⟩ := hL
        obtain ⟨i, hi⟩ := hR
        cases hxi : x i with
        | inr b => exact (hi ⟨b, hxi⟩).elim
        | inl a =>
          cases hxj : x j with
          | inl a' => exact (hj ⟨a', hxj⟩).elim
          | inr b =>
            have hij : i ≠ j := fun h ↦ by
              rw [h, hxj] at hxi
              exact Sum.inr_ne_inl hxi
            have hnotall :
                ∃ n, (a, b) ∉ OpenProblems.Solutions.StationaryBaire.interleave B Bᶜ n := by
              by_contra hall
              push Not at hall
              have hmem :
                  (a, b) ∈ ⋂ n, OpenProblems.Solutions.StationaryBaire.interleave B Bᶜ n :=
                mem_iInter.2 hall
              rw [OpenProblems.Solutions.StationaryBaire.iInter_interleave_eq_empty
                disjoint_compl_right] at hmem
              exact hmem
            obtain ⟨n, hn⟩ := hnotall
            exact mem_iUnion.2 ⟨⟨(i, j, n), hij⟩, a, b, hxi, hxj, hn⟩
  have hmeagre_union :
      IsMeagre (AllL ∪ AllR ∪ ⋃ p : {p : ℕ × ℕ × ℕ // p.1 ≠ p.2.1},
        Piece p.val.1 p.val.2.1 p.val.2.2) := by
    refine (hAllL_nd.isMeagre.union hAllR_nd.isMeagre).union ?_
    exact isMeagre_iUnion fun p ↦ (hPiece_nd p.val.1 p.val.2.1 p.val.2.2 p.property).isMeagre
  exact hmeagre_union.mono hcov

/-- The countable power of the sequential fan is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace_pi_nat_sequentialFan :
    ¬ FrechetUrysohnSpace (ℕ → SequentialFan) := by
  intro h
  have : FrechetUrysohnSpace (SequentialFan × SequentialFan) :=
    frechetUrysohnSpace_of_isInducing isEmbedding_prod_to_pi_nat.isInducing
  let A : Set (SequentialFan × SequentialFan) :=
    {p | ∃ m n k : ℕ, p = (SequentialFan.pt m n, SequentialFan.pt n k)}
  have hcl : (SequentialFan.vertex, SequentialFan.vertex) ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 hW
    obtain ⟨U', hU'sub, hU'o, hvU'⟩ := mem_nhds_iff.1 hU
    obtain ⟨V', hV'sub, hV'o, hvV'⟩ := mem_nhds_iff.1 hV
    have h0fin : {n : ℕ | SequentialFan.pt 0 n ∉ U'}.Finite :=
      (SequentialFan.isOpen_iff.1 hU'o hvU') 0
    obtain ⟨n, hnU'⟩ := (Set.infinite_univ.sdiff h0fin).nonempty
    have hnfin : {k : ℕ | SequentialFan.pt n k ∉ V'}.Finite :=
      (SequentialFan.isOpen_iff.1 hV'o hvV') n
    obtain ⟨k, hkV'⟩ := (Set.infinite_univ.sdiff hnfin).nonempty
    refine ⟨(SequentialFan.pt 0 n, SequentialFan.pt n k),
      hUV ⟨hU'sub (by simpa using hnU'.2), hV'sub (by simpa using hkV'.2)⟩,
      ⟨0, n, k, rfl⟩⟩
  obtain ⟨u, huA, huv⟩ := FrechetUrysohnSpace.closure_subset_seqClosure A hcl
  have hmem : ∀ i, ∃ m n k : ℕ, u i = (SequentialFan.pt m n, SequentialFan.pt n k) :=
    fun i ↦ huA i
  choose m n k hu_eq using hmem
  have hu1 : Tendsto (fun i ↦ (u i).1) atTop (𝓝 SequentialFan.vertex) :=
    (continuous_fst.tendsto _).comp huv
  have hu2 : Tendsto (fun i ↦ (u i).2) atTop (𝓝 SequentialFan.vertex) :=
    (continuous_snd.tendsto _).comp huv
  have hm_compact : IsCompact (range (fun i ↦ (u i).1) ∪ {SequentialFan.vertex}) := by
    have h1 := hu1.isCompact_insert_range
    simpa [union_singleton] using h1
  obtain ⟨M, hM⟩ := SequentialFan.exists_spine_bound_of_isCompact hm_compact
  have hn_inf : (range n).Infinite := by
    intro hfin
    let K : Set SequentialFan :=
      ⋃ a ∈ Finset.range M, ⋃ b ∈ hfin.toFinset, {SequentialFan.pt a b}
    have hKfin : K.Finite :=
      (Finset.finite_toSet _).biUnion fun _ _ ↦ (Finset.finite_toSet _).biUnion fun _ _ ↦
        finite_singleton _
    have hUopen : IsOpen (Kᶜ : Set SequentialFan) := by
      rw [SequentialFan.isOpen_iff]
      intro _ a
      refine (hKfin.preimage (f := SequentialFan.pt a) fun _ _ _ _ h ↦ ?_).subset
        fun n hn ↦ by simpa using hn
      dsimp [SequentialFan.pt] at h
      exact (Prod.mk.inj (Option.some_injective _ h)).2
    have hvK : SequentialFan.vertex ∈ (Kᶜ : Set SequentialFan) := by
      intro hv
      simp only [K, mem_iUnion, mem_singleton_iff] at hv
      obtain ⟨_, -, _, -, h⟩ := hv
      cases h
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hu1.eventually (hUopen.mem_nhds hvK))
    have hN1 : (u N).1 = SequentialFan.pt (m N) (n N) := by simp [hu_eq N]
    have hmN : m N < M :=
      SequentialFan.pt_mem_initialSpines.1 (hM (Or.inl ⟨N, hN1⟩))
    apply hN N le_rfl
    rw [hN1]
    exact mem_iUnion₂.2 ⟨m N, Finset.mem_range.2 hmN,
      mem_iUnion₂.2 ⟨n N, hfin.mem_toFinset.2 (mem_range_self N), rfl⟩⟩
  have h2_compact : IsCompact (range (fun i ↦ (u i).2) ∪ {SequentialFan.vertex}) := by
    have h2 := hu2.isCompact_insert_range
    simpa [union_singleton] using h2
  obtain ⟨N0, hN0⟩ := SequentialFan.exists_spine_bound_of_isCompact h2_compact
  have hsub : range n ⊆ (Finset.range N0 : Set ℕ) := by
    rintro _ ⟨i, rfl⟩
    have hi2 : (u i).2 = SequentialFan.pt (n i) (k i) := by simp [hu_eq i]
    exact Finset.mem_range.2 (SequentialFan.pt_mem_initialSpines.1 (hN0 (Or.inl ⟨i, hi2⟩)))
  exact hn_inf ((Finset.finite_toSet _).subset hsub)

/-! ### 6. A Fréchet–Urysohn space whose countable power is not countably tight -/

/-- The uncountable cofinite fan on `ℝ × ℝ`: every `pt (x, y)` is isolated, and a set
containing `vertex` is open iff it misses only finitely many points on each horizontal line
`ℝ × {y}`. -/
inductive RealCofiniteFan : Type where
  | vertex : RealCofiniteFan
  | pt : ℝ → ℝ → RealCofiniteFan

namespace RealCofiniteFan

instance : TopologicalSpace RealCofiniteFan where
  IsOpen U := vertex ∈ U → ∀ y : ℝ, {x : ℝ | pt x y ∉ U}.Finite
  isOpen_univ _ _ := by simp
  isOpen_inter U V hU hV hv y := by
    have hsub : {x : ℝ | pt x y ∉ U ∩ V} ⊆ {x : ℝ | pt x y ∉ U} ∪ {x : ℝ | pt x y ∉ V} := by
      intro x hx
      rw [mem_ofPred_eq, mem_inter_iff, not_and_or] at hx
      exact hx
    exact ((hU hv.1 y).union (hV hv.2 y)).subset hsub
  isOpen_sUnion S hS hv y := by
    obtain ⟨U, hUS, hvU⟩ := mem_sUnion.1 hv
    exact (hS U hUS hvU y).subset fun x hx hxU ↦ hx (mem_sUnion.2 ⟨U, hUS, hxU⟩)

instance : Nonempty RealCofiniteFan := ⟨vertex⟩

/-- Every non-vertex point of `RealCofiniteFan` is isolated. -/
theorem isOpen_singleton_pt (x y : ℝ) : IsOpen ({pt x y} : Set RealCofiniteFan) :=
  fun h ↦ (RealCofiniteFan.noConfusion h)

/-- `RealCofiniteFan` is Fréchet–Urysohn. -/
instance frechetUrysohnSpace : FrechetUrysohnSpace RealCofiniteFan := by
  refine ⟨fun A a ha ↦ ?_⟩
  by_cases haA : a ∈ A
  · exact ⟨fun _ ↦ a, fun _ ↦ haA, tendsto_const_nhds⟩
  · cases a with
    | pt x y =>
      exfalso
      obtain ⟨z, hz, hzA⟩ :=
        mem_closure_iff_nhds.1 ha {pt x y} ((isOpen_singleton_pt x y).mem_nhds rfl)
      exact haA (mem_singleton_iff.1 hz ▸ hzA)
    | vertex =>
      have hnotopen : ¬ IsOpen (Aᶜ : Set RealCofiniteFan) := fun h ↦ by
        obtain ⟨z, hz, hzA⟩ := mem_closure_iff_nhds.1 ha Aᶜ (h.mem_nhds haA)
        exact hz hzA
      have hinf : ∃ y : ℝ, {x : ℝ | pt x y ∈ A}.Infinite := by
        by_contra hfin
        push Not at hfin
        apply hnotopen
        intro _ y
        simpa using hfin y
      obtain ⟨y, hy⟩ := hinf
      have : Infinite {x : ℝ // pt x y ∈ A} := hy.to_subtype
      let e := Infinite.natEmbedding {x : ℝ // pt x y ∈ A}
      let f : ℕ → ℝ := fun n ↦ (e n).val
      have hfinj : Injective f := Subtype.val_injective.comp e.injective
      refine ⟨fun n ↦ pt (f n) y, fun n ↦ (e n).property, ?_⟩
      · rw [tendsto_nhds]
        intro U hUo hvU
        have hUfin : {x : ℝ | pt x y ∉ U}.Finite := hUo hvU y
        have hpre : {n : ℕ | pt (f n) y ∉ U}.Finite :=
          hUfin.preimage hfinj.injOn
        change ∀ᶠ n in atTop, pt (f n) y ∈ U
        rw [Filter.eventually_atTop]
        by_cases hemp : {n : ℕ | pt (f n) y ∉ U}.Nonempty
        · refine ⟨hpre.toFinset.sup id + 1, fun n hn ↦ ?_⟩
          by_contra hnot
          have hmem : n ∈ hpre.toFinset := hpre.mem_toFinset.2 hnot
          exact Nat.not_succ_le_self (hpre.toFinset.sup id)
            (hn.trans (Finset.le_sup (f := id) hmem))
        · refine ⟨0, fun n _ ↦ ?_⟩
          by_contra hnot
          exact hemp ⟨n, hnot⟩

/-- `RealCofiniteFan` is sequential. -/
instance sequentialSpace : SequentialSpace RealCofiniteFan := inferInstance

/-- `RealCofiniteFan` has countable tightness. -/
instance countablyTightSpace : CountablyTightSpace RealCofiniteFan :=
  CompactHausdorff.sequential_countablyTight

/-- The square of `RealCofiniteFan` does not have countable tightness. -/
theorem not_countablyTightSpace_square :
    ¬ CountablyTightSpace (RealCofiniteFan × RealCofiniteFan) := by
  intro h
  let Δ : Set (RealCofiniteFan × RealCofiniteFan) :=
    {p | ∃ x y : ℝ, p = (pt x y, pt y x)}
  have hcl : (vertex, vertex) ∈ closure Δ := by
    rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 hW
    obtain ⟨U', hU'sub, hU'o, hU'v⟩ := mem_nhds_iff.1 hU
    obtain ⟨V', hV'sub, hV'o, hV'v⟩ := mem_nhds_iff.1 hV
    have hbad : (⋃ n : ℕ, {y : ℝ | pt y (n : ℝ) ∉ V'}).Countable :=
      countable_iUnion fun n ↦ (hV'o hV'v (n : ℝ)).countable
    have hex_y : ∃ y : ℝ, y ∉ ⋃ n : ℕ, {y : ℝ | pt y (n : ℝ) ∉ V'} := by
      by_contra hall
      push Not at hall
      have hreal_c : Countable ℝ := countable_univ_iff.1 (hbad.mono fun y _ ↦ hall y)
      exact not_lt_of_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0) Cardinal.aleph0_lt_continuum
    obtain ⟨y, hy⟩ := hex_y
    have hUfin : {x : ℝ | pt x y ∉ U'}.Finite := hU'o hU'v y
    have hnat_inf : (range (Nat.cast : ℕ → ℝ)).Infinite :=
      infinite_range_of_injective Nat.cast_injective
    obtain ⟨_, ⟨n, rfl⟩, hnU'⟩ := (hnat_inf.sdiff hUfin).nonempty
    have hnV' : pt y (n : ℝ) ∈ V' := by
      by_contra hnot
      exact hy (mem_iUnion.2 ⟨n, hnot⟩)
    refine ⟨(pt (n : ℝ) y, pt y (n : ℝ)),
      hUV ⟨hU'sub (by simpa using hnU'), hV'sub hnV'⟩,
      ⟨(n : ℝ), y, rfl⟩⟩
  obtain ⟨C, hCΔ, hCc, hvC⟩ := h.out Δ (vertex, vertex) hcl
  let S : Set (ℝ × ℝ) := {q | (pt q.1 q.2, pt q.2 q.1) ∈ C}
  have hSc : S.Countable := by
    refine hCc.preimage ?_
    rintro ⟨x1, y1⟩ ⟨x2, y2⟩ heq
    cases congrArg Prod.fst heq
    rfl
  let XS : Set ℝ := Prod.fst '' S
  let YS : Set ℝ := Prod.snd '' S
  have hXSc : XS.Countable := hSc.image Prod.fst
  have hYSc : YS.Countable := hSc.image Prod.snd
  have : Countable XS := hXSc.to_subtype
  have : Countable YS := hYSc.to_subtype
  obtain ⟨f, hfinj⟩ := Countable.exists_injective_nat XS
  obtain ⟨g, hginj⟩ := Countable.exists_injective_nat YS
  let U : Set RealCofiniteFan :=
    {a | ∀ x y : ℝ, a = pt x y → ∀ h : (x, y) ∈ S,
      g ⟨y, mem_image_of_mem _ h⟩ < f ⟨x, mem_image_of_mem _ h⟩}
  let V : Set RealCofiniteFan :=
    {b | ∀ x y : ℝ, b = pt y x → ∀ h : (x, y) ∈ S,
      f ⟨x, mem_image_of_mem _ h⟩ ≤ g ⟨y, mem_image_of_mem _ h⟩}
  have hUo : IsOpen U := by
    intro _ y
    by_cases hy : y ∈ YS
    · let k := g ⟨y, hy⟩
      have hsub : {x : ℝ | pt x y ∉ U} ⊆
          Subtype.val '' (f ⁻¹' (Finset.range (k + 1) : Set ℕ)) := by
        intro x hx
        simp only [U, mem_ofPred_eq, not_forall, not_lt] at hx
        obtain ⟨x', y', heq, hS, hle⟩ := hx
        cases heq
        refine ⟨⟨x, mem_image_of_mem _ hS⟩, ?_, rfl⟩
        exact Finset.mem_range.2 (Nat.lt_succ_of_le hle)
      exact (((Finset.finite_toSet _).preimage hfinj.injOn).image _).subset hsub
    · have hemp : {x : ℝ | pt x y ∉ U} = ∅ := by
        ext x
        simp only [U, mem_ofPred_eq, not_forall, mem_empty_iff_false, iff_false]
        rintro ⟨x', y', heq, hS, -⟩
        cases heq
        exact hy (mem_image_of_mem _ hS)
      rw [hemp]
      exact finite_empty
  have hVo : IsOpen V := by
    intro _ x
    by_cases hx : x ∈ XS
    · let k := f ⟨x, hx⟩
      have hsub : {y : ℝ | pt y x ∉ V} ⊆
          Subtype.val '' (g ⁻¹' (Finset.range k : Set ℕ)) := by
        intro y hy
        simp only [V, mem_ofPred_eq, not_forall, not_le] at hy
        obtain ⟨x', y', heq, hS, hlt⟩ := hy
        cases heq
        refine ⟨⟨y, mem_image_of_mem _ hS⟩, ?_, rfl⟩
        exact Finset.mem_range.2 hlt
      exact (((Finset.finite_toSet _).preimage hginj.injOn).image _).subset hsub
    · have hemp : {y : ℝ | pt y x ∉ V} = ∅ := by
        ext y
        simp only [V, mem_ofPred_eq, not_forall, mem_empty_iff_false, iff_false]
        rintro ⟨x', y', heq, hS, -⟩
        cases heq
        exact hx (mem_image_of_mem _ hS)
      rw [hemp]
      exact finite_empty
  have hUv : vertex ∈ U := fun _ _ h ↦ (RealCofiniteFan.noConfusion h)
  have hVv : vertex ∈ V := fun _ _ h ↦ (RealCofiniteFan.noConfusion h)
  obtain ⟨p, ⟨hpU, hpV⟩, hpC⟩ :=
    mem_closure_iff_nhds.1 hvC (U ×ˢ V) (prod_mem_nhds (hUo.mem_nhds hUv) (hVo.mem_nhds hVv))
  obtain ⟨x, y, rfl⟩ := hCΔ hpC
  have hS : (x, y) ∈ S := hpC
  have h1 := hpU x y rfl hS
  have h2 := hpV x y rfl hS
  exact not_lt_of_ge h2 h1

/-- The countable power of `RealCofiniteFan` does not have countable tightness. -/
theorem not_countablyTightSpace_pi_nat : ¬ CountablyTightSpace (ℕ → RealCofiniteFan) := fun _ ↦
  not_countablyTightSpace_square
    (countablyTightSpace_of_isInducing isEmbedding_prod_to_pi_nat.isInducing)

/-- The countable power of `RealCofiniteFan` is not sequential. -/
theorem not_sequentialSpace_pi_nat : ¬ SequentialSpace (ℕ → RealCofiniteFan) := fun _ ↦
  not_countablyTightSpace_pi_nat CompactHausdorff.sequential_countablyTight

/-- The countable power of `RealCofiniteFan` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace_pi_nat : ¬ FrechetUrysohnSpace (ℕ → RealCofiniteFan) := fun _ ↦
  not_sequentialSpace_pi_nat inferInstance

end RealCofiniteFan

end TopologyByExample.CorePowerTransfers

end

end _Consolidated_003

-- Source: TopologyByExample.Operators.CoreProductTransfers
section _Consolidated_004

/-!
# Remaining transfer theorems and counterexamples for binary products

Proves the remaining positive transfer rules for binary products:
* Preservation and reflection (`iff-all`, for nonempty factors): anticompactness, unique sequential
  limits, KC square, semiregularity, sequential compactness.
* Reflection (`implies-all`, for nonempty factors): biconnectedness, having a dispersion point,
  having a countable dispersion set.

Also proves the negative counterexamples refuting product preservation for:
* KC (`OnePoint ℚ × OnePoint ℚ`);
* extremal disconnectedness (`SingleUltrafilter (Filter.hyperfilter ℕ)` squared);
* sequentiality and Fréchet–Urysohn (`SequentialFan × ℚ`);
* coherence (`CoherentFan × OnePoint ℕ`);
* second category (`SupSpace B × SupSpace Bᶜ` from the van Mill–Pol Baire space);
* countable tightness (`SequentialFan × ContinuumSequentialFan`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoreProductTransfers

section TransferTheorems

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Anticompactness -/

/-- A binary product of anticompact spaces is anticompact. -/
theorem anticompactSpace_prod [AnticompactSpace X] [AnticompactSpace Y] :
    AnticompactSpace (X × Y) where
  finite_of_isCompact s hs := by
    have h₁ : (Prod.fst '' s).Finite :=
      AnticompactSpace.finite_of_isCompact _ (hs.image continuous_fst)
    have h₂ : (Prod.snd '' s).Finite :=
      AnticompactSpace.finite_of_isCompact _ (hs.image continuous_snd)
    refine (h₁.prod h₂).subset fun p hp ↦ ⟨mem_image_of_mem _ hp, mem_image_of_mem _ hp⟩

/-- If `X × Y` is anticompact and `Y` is nonempty, then `X` is anticompact. -/
theorem anticompactSpace_of_prod_left [Nonempty Y] [AnticompactSpace (X × Y)] :
    AnticompactSpace X where
  finite_of_isCompact s hs := by
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    have hcont : Continuous (fun x : X ↦ (x, y₀)) := continuous_id.prodMk continuous_const
    have hfin : ((fun x : X ↦ (x, y₀)) '' s).Finite :=
      AnticompactSpace.finite_of_isCompact _ (hs.image hcont)
    exact hfin.of_finite_image (fun _ _ _ _ h ↦ (Prod.ext_iff.mp h).1)

/-- If `X × Y` is anticompact and `X` is nonempty, then `Y` is anticompact. -/
theorem anticompactSpace_of_prod_right [Nonempty X] [AnticompactSpace (X × Y)] :
    AnticompactSpace Y where
  finite_of_isCompact s hs := by
    obtain ⟨x₀⟩ := ‹Nonempty X›
    have hcont : Continuous (fun y : Y ↦ (x₀, y)) := continuous_const.prodMk continuous_id
    have hfin : ((fun y : Y ↦ (x₀, y)) '' s).Finite :=
      AnticompactSpace.finite_of_isCompact _ (hs.image hcont)
    exact hfin.of_finite_image (fun _ _ _ _ h ↦ (Prod.ext_iff.mp h).2)

/-- A product of two nonempty spaces is anticompact iff both factors are. -/
theorem anticompactSpace_prod_iff [Nonempty X] [Nonempty Y] :
    AnticompactSpace (X × Y) ↔ AnticompactSpace X ∧ AnticompactSpace Y :=
  ⟨fun _ ↦ ⟨anticompactSpace_of_prod_left (Y := Y), anticompactSpace_of_prod_right (X := X)⟩,
   fun ⟨_, _⟩ ↦ anticompactSpace_prod⟩

/-! ### Unique sequential limits -/

/-- A binary product of spaces with unique sequential limits has unique sequential limits. -/
theorem uniqueSequentialLimitsSpace_prod [UniqueSequentialLimitsSpace X]
    [UniqueSequentialLimitsSpace Y] : UniqueSequentialLimitsSpace (X × Y) where
  eq_of_tendsto {_ a b} ha hb := Prod.ext
    (UniqueSequentialLimitsSpace.eq_of_tendsto
      ((continuous_fst.tendsto a).comp ha) ((continuous_fst.tendsto b).comp hb))
    (UniqueSequentialLimitsSpace.eq_of_tendsto
      ((continuous_snd.tendsto a).comp ha) ((continuous_snd.tendsto b).comp hb))

/-- If `X × Y` has unique sequential limits and `Y` is nonempty, then `X` has unique sequential
limits. -/
theorem uniqueSequentialLimitsSpace_of_prod_left [Nonempty Y]
    [UniqueSequentialLimitsSpace (X × Y)] : UniqueSequentialLimitsSpace X where
  eq_of_tendsto {_ a b} ha hb := by
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    have hcont : Continuous (fun x : X ↦ (x, y₀)) := continuous_id.prodMk continuous_const
    have h := UniqueSequentialLimitsSpace.eq_of_tendsto
      ((hcont.tendsto a).comp ha) ((hcont.tendsto b).comp hb)
    exact (Prod.ext_iff.mp h).1

/-- If `X × Y` has unique sequential limits and `X` is nonempty, then `Y` has unique sequential
limits. -/
theorem uniqueSequentialLimitsSpace_of_prod_right [Nonempty X]
    [UniqueSequentialLimitsSpace (X × Y)] : UniqueSequentialLimitsSpace Y where
  eq_of_tendsto {_ a b} ha hb := by
    obtain ⟨x₀⟩ := ‹Nonempty X›
    have hcont : Continuous (fun y : Y ↦ (x₀, y)) := continuous_const.prodMk continuous_id
    have h := UniqueSequentialLimitsSpace.eq_of_tendsto
      ((hcont.tendsto a).comp ha) ((hcont.tendsto b).comp hb)
    exact (Prod.ext_iff.mp h).2

/-- A product of two nonempty spaces has unique sequential limits iff both factors do. -/
theorem uniqueSequentialLimitsSpace_prod_iff [Nonempty X] [Nonempty Y] :
    UniqueSequentialLimitsSpace (X × Y) ↔
      UniqueSequentialLimitsSpace X ∧ UniqueSequentialLimitsSpace Y :=
  ⟨fun _ ↦ ⟨uniqueSequentialLimitsSpace_of_prod_left (Y := Y),
     uniqueSequentialLimitsSpace_of_prod_right (X := X)⟩,
   fun ⟨_, _⟩ ↦ uniqueSequentialLimitsSpace_prod⟩

/-! ### KC square -/

private theorem isEmbedding_prodMk_left (y₀ : Y) : IsEmbedding (fun x : X ↦ (x, y₀)) :=
  ⟨IsInducing.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsInducing.id,
   fun _ _ h ↦ (Prod.ext_iff.mp h).1⟩

private theorem isEmbedding_prodMk_right (x₀ : X) : IsEmbedding (fun y : Y ↦ (x₀, y)) :=
  ⟨IsInducing.of_comp (continuous_const.prodMk continuous_id) continuous_snd IsInducing.id,
   fun _ _ h ↦ (Prod.ext_iff.mp h).2⟩

/-- A binary product of spaces with KC square has KC square. -/
theorem kcSquare_prod [hX : KCSquare X] [hY : KCSquare Y] : KCSquare (X × Y) := by
  rw [kcSquare_iff]
  intro s hs
  obtain ⟨hc₁, ht₁⟩ := (kcSquare_iff.mp hX) _ (hs.image continuous_fst)
  obtain ⟨hc₂, ht₂⟩ := (kcSquare_iff.mp hY) _ (hs.image continuous_snd)
  have he : IsClosedEmbedding (Prod.map (Subtype.val : (Prod.fst '' s) → X)
      (Subtype.val : (Prod.snd '' s) → Y)) :=
    hc₁.isClosedEmbedding_subtypeVal.prodMap hc₂.isClosedEmbedding_subtypeVal
  have hsub : s ⊆ range (Prod.map (Subtype.val : (Prod.fst '' s) → X)
      (Subtype.val : (Prod.snd '' s) → Y)) :=
    fun p hp ↦ ⟨(⟨p.fst, mem_image_of_mem _ hp⟩, ⟨p.snd, mem_image_of_mem _ hp⟩), rfl⟩
  have hclosed : IsClosed s := by
    rw [he.isClosed_iff_preimage_isClosed hsub]
    apply IsCompact.isClosed
    rwa [he.isEmbedding.isCompact_iff, image_preimage_eq_of_subset hsub]
  have ht2 : T2Space s := by
    let f : s → ↥(Prod.fst '' s) × ↥(Prod.snd '' s) :=
      fun p ↦ (⟨p.val.fst, mem_image_of_mem _ p.property⟩,
               ⟨p.val.snd, mem_image_of_mem _ p.property⟩)
    have hf_cont : Continuous f :=
      (continuous_fst.comp continuous_subtypeVal).subtype_mk _ |>.prodMk
        ((continuous_snd.comp continuous_subtypeVal).subtype_mk _)
    have hf_inj : Function.Injective f := fun a b h ↦ by
      apply Subtype.ext
      apply Prod.ext
      · exact congrArg (fun q ↦ q.fst.val) h
      · exact congrArg (fun q ↦ q.snd.val) h
    exact T2Space.of_injective_continuous hf_inj hf_cont
  exact ⟨hclosed, ht2⟩

/-- If `X × Y` has KC square and `Y` is nonempty, then `X` has KC square. -/
theorem kcSquare_of_prod_left [Nonempty Y] [h : KCSquare (X × Y)] : KCSquare X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  let f : X × X → (X × Y) × (X × Y) := fun p ↦ ((p.fst, y₀), (p.snd, y₀))
  have hf_emb : IsEmbedding f :=
    (isEmbedding_prodMk_left y₀).prodMap (isEmbedding_prodMk_left y₀)
  refine ⟨⟨fun s hs ↦ ?_⟩⟩
  have hc : IsClosed (f '' s) :=
    KCSpace.isClosed_of_isCompact (self := h.kc) _ (hs.image hf_emb.continuous)
  simpa only [preimage_image_eq _ hf_emb.injective] using hc.preimage hf_emb.continuous

/-- If `X × Y` has KC square and `X` is nonempty, then `Y` has KC square. -/
theorem kcSquare_of_prod_right [Nonempty X] [h : KCSquare (X × Y)] : KCSquare Y := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  let f : Y × Y → (X × Y) × (X × Y) := fun p ↦ ((x₀, p.fst), (x₀, p.snd))
  have hf_emb : IsEmbedding f :=
    (isEmbedding_prodMk_right x₀).prodMap (isEmbedding_prodMk_right x₀)
  refine ⟨⟨fun s hs ↦ ?_⟩⟩
  have hc : IsClosed (f '' s) :=
    KCSpace.isClosed_of_isCompact (self := h.kc) _ (hs.image hf_emb.continuous)
  simpa only [preimage_image_eq _ hf_emb.injective] using hc.preimage hf_emb.continuous

/-- A product of two nonempty spaces has KC square iff both factors do. -/
theorem kcSquare_prod_iff [Nonempty X] [Nonempty Y] :
    KCSquare (X × Y) ↔ KCSquare X ∧ KCSquare Y :=
  ⟨fun _ ↦ ⟨kcSquare_of_prod_left (Y := Y), kcSquare_of_prod_right (X := X)⟩,
   fun ⟨_, _⟩ ↦ kcSquare_prod⟩

/-! ### Semiregularity reflection -/

/-- If `X × Y` is semiregular and `Y` is nonempty, then `X` is semiregular. -/
theorem semiregularSpace_of_prod_left [Nonempty Y] [h : SemiregularSpace (X × Y)] :
    SemiregularSpace X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  rw [semiregularSpace_iff]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ by rw [← hs]; exact isOpen_interior) ?_
  intro x U hxU hUo
  have hprod_open : IsOpen (U ×ˢ (univ : Set Y)) := hUo.prod isOpen_univ
  have hmem_prod : (x, y₀) ∈ U ×ˢ (univ : Set Y) := ⟨hxU, mem_univ y₀⟩
  obtain ⟨W, hWreg, hWxy, hWU⟩ :=
    h.isTopologicalBasis.exists_subset_of_mem_open hmem_prod hprod_open
  have hWo : IsOpen W := by rw [← hWreg]; exact isOpen_interior
  obtain ⟨A, B, hAo, hBo, hxA, hyB, hABW⟩ := isOpen_prod_iff.mp hWo x y₀ hWxy
  refine ⟨interior (closure A), ?_, ?_, ?_⟩
  · exact subset_antisymm
      (interior_mono (closure_minimal interior_subset isClosed_closure))
      (interior_maximal subset_closure isOpen_interior)
  · exact interior_maximal subset_closure hAo hxA
  · intro x' hx'
    have hy' : y₀ ∈ interior (closure B) := interior_maximal subset_closure hBo hyB
    have hmem : (x', y₀) ∈ interior (closure (A ×ˢ B)) := by
      rw [closure_prod_eq, interior_prod_eq]
      exact ⟨hx', hy'⟩
    have hmemW : (x', y₀) ∈ W := by
      rw [← hWreg]
      exact interior_mono (closure_mono hABW) hmem
    exact (hWU hmemW).1

/-- If `X × Y` is semiregular and `X` is nonempty, then `Y` is semiregular. -/
theorem semiregularSpace_of_prod_right [Nonempty X] [SemiregularSpace (X × Y)] :
    SemiregularSpace Y := by
  have : SemiregularSpace (Y × X) :=
    (TopologyByExample.Homeomorph.semiregularSpace_iff (_root_.Homeomorph.prodComm X Y)).mp ‹_›
  exact semiregularSpace_of_prod_left (Y := X)

/-- A product of two nonempty spaces is semiregular iff both factors are. -/
theorem semiregularSpace_prod_iff [Nonempty X] [Nonempty Y] :
    SemiregularSpace (X × Y) ↔ SemiregularSpace X ∧ SemiregularSpace Y :=
  ⟨fun _ ↦ ⟨semiregularSpace_of_prod_left (Y := Y), semiregularSpace_of_prod_right (X := X)⟩,
   fun ⟨_, _⟩ ↦ inferInstance⟩

/-! ### Sequential compactness reflection -/

/-- If `X × Y` is sequentially compact and `Y` is nonempty, then `X` is sequentially compact. -/
theorem seqCompactSpace_of_prod_left [Nonempty Y] [SeqCompactSpace (X × Y)] :
    SeqCompactSpace X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  rw [← isSeqCompact_univ_iff]
  intro u _
  obtain ⟨⟨a, b⟩, _, φ, hφ, ht⟩ :=
    isSeqCompact_univ (x := fun n ↦ (u n, y₀)) (fun _ ↦ mem_univ _)
  exact ⟨a, mem_univ a, φ, hφ, (continuous_fst.tendsto (a, b)).comp ht⟩

/-- If `X × Y` is sequentially compact and `X` is nonempty, then `Y` is sequentially compact. -/
theorem seqCompactSpace_of_prod_right [Nonempty X] [SeqCompactSpace (X × Y)] :
    SeqCompactSpace Y := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  rw [← isSeqCompact_univ_iff]
  intro u _
  obtain ⟨⟨a, b⟩, _, φ, hφ, ht⟩ :=
    isSeqCompact_univ (x := fun n ↦ (x₀, u n)) (fun _ ↦ mem_univ _)
  exact ⟨b, mem_univ b, φ, hφ, (continuous_snd.tendsto (a, b)).comp ht⟩

/-- A product of two nonempty spaces is sequentially compact iff both factors are. -/
theorem seqCompactSpace_prod_iff [Nonempty X] [Nonempty Y] :
    SeqCompactSpace (X × Y) ↔ SeqCompactSpace X ∧ SeqCompactSpace Y :=
  ⟨fun _ ↦ ⟨seqCompactSpace_of_prod_left (Y := Y), seqCompactSpace_of_prod_right (X := X)⟩,
   fun ⟨_, _⟩ ↦ TopologyByExample.instSeqCompactSpaceProd⟩

/-! ### Biconnectedness reflection -/

/-- If `X × Y` is biconnected and `Y` is nonempty, then `X` is biconnected. -/
theorem biconnectedSpace_of_prod_left [Nonempty Y] [h : BiconnectedSpace (X × Y)] :
    BiconnectedSpace X := by
  have : PreconnectedSpace X := preconnectedSpace_of_prod_left (Y := Y)
  refine ⟨fun s t hs ht hdisj hunion ↦ ?_⟩
  by_cases hX : Nonempty X
  · have : PreconnectedSpace Y := preconnectedSpace_of_prod_right (X := X)
    have hpart := h.partition_subsingleton (s ×ˢ univ) (t ×ˢ univ)
      (hs.prod isPreconnected_univ) (ht.prod isPreconnected_univ)
      (by
        rw [Set.disjoint_left]
        rintro ⟨x, y⟩ ⟨hx, _⟩ ⟨hx', _⟩
        exact Set.disjoint_left.mp hdisj hx hx')
      (by rw [← union_prod, hunion, univ_prod_univ])
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    rcases hpart with hs' | ht'
    · left
      intro a ha b hb
      have := hs' (show (a, y₀) ∈ s ×ˢ univ from ⟨ha, mem_univ _⟩)
        (show (b, y₀) ∈ s ×ˢ univ from ⟨hb, mem_univ _⟩)
      exact (Prod.ext_iff.mp this).1
    · right
      intro a ha b hb
      have := ht' (show (a, y₀) ∈ t ×ˢ univ from ⟨ha, mem_univ _⟩)
        (show (b, y₀) ∈ t ×ˢ univ from ⟨hb, mem_univ _⟩)
      exact (Prod.ext_iff.mp this).1
  · left
    intro a ha
    exact (hX ⟨a⟩).elim

/-- If `X × Y` is biconnected and `X` is nonempty, then `Y` is biconnected. -/
theorem biconnectedSpace_of_prod_right [Nonempty X] [BiconnectedSpace (X × Y)] :
    BiconnectedSpace Y := by
  have : BiconnectedSpace (Y × X) :=
    (TopologyByExample.Homeomorph.biconnectedSpace_iff (_root_.Homeomorph.prodComm X Y)).mp ‹_›
  exact biconnectedSpace_of_prod_left (Y := X)

/-! ### Dispersion point reflection -/

/-- If `X × Y` has a dispersion point, then `X` has a dispersion point. -/
theorem hasDispersionPoint_of_prod_left [h : HasDispersionPoint (X × Y)] :
    HasDispersionPoint X := by
  obtain ⟨⟨p, q⟩, hpq⟩ := h.exists_point
  have : Nonempty Y := ⟨q⟩
  have : PreconnectedSpace X := preconnectedSpace_of_prod_left (Y := Y)
  refine ⟨⟨p, fun s hs hsc ↦ ?_⟩⟩
  have hcont : Continuous (fun x : X ↦ (x, q)) := continuous_id.prodMk continuous_const
  have himg_sub : (fun x : X ↦ (x, q)) '' s ⊆ ({(p, q)}ᶜ : Set (X × Y)) := by
    rintro _ ⟨x, hx, rfl⟩ hmem
    exact hs hx (Prod.ext_iff.mp hmem).1
  have hsub := hpq _ himg_sub (hsc.image _ hcont.continuousOn)
  intro a ha b hb
  have := hsub (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
  exact (Prod.ext_iff.mp this).1

/-- If `X × Y` has a dispersion point, then `Y` has a dispersion point. -/
theorem hasDispersionPoint_of_prod_right [HasDispersionPoint (X × Y)] :
    HasDispersionPoint Y := by
  have : HasDispersionPoint (Y × X) :=
    (TopologyByExample.Homeomorph.hasDispersionPoint_iff (_root_.Homeomorph.prodComm X Y)).mp ‹_›
  exact hasDispersionPoint_of_prod_left (Y := X)

/-! ### Countable dispersion set reflection -/

/-- If `X × Y` has a countable dispersion set and `Y` is nonempty, then `X` has a countable
dispersion set. -/
theorem hasCountableDispersionSet_of_prod_left [Nonempty Y]
    [h : HasCountableDispersionSet (X × Y)] : HasCountableDispersionSet X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  obtain ⟨D, hDc, hDt⟩ := h.exists_set
  let f : X → X × Y := fun x ↦ (x, y₀)
  have hf_inj : Function.Injective f := fun _ _ hab ↦ (Prod.ext_iff.mp hab).1
  have hf_cont : Continuous f := continuous_id.prodMk continuous_const
  refine ⟨⟨f ⁻¹' D, hDc.preimage hf_inj, fun s hs hsc ↦ ?_⟩⟩
  have himg_sub : f '' s ⊆ Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩ hmem
    exact hs hx hmem
  have hsub := hDt _ himg_sub (hsc.image _ hf_cont.continuousOn)
  intro a ha b hb
  exact hf_inj (hsub (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

/-- If `X × Y` has a countable dispersion set and `X` is nonempty, then `Y` has a countable
dispersion set. -/
theorem hasCountableDispersionSet_of_prod_right [Nonempty X]
    [HasCountableDispersionSet (X × Y)] : HasCountableDispersionSet Y := by
  have : HasCountableDispersionSet (Y × X) :=
    (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff
      (_root_.Homeomorph.prodComm X Y)).mp ‹_›
  exact hasCountableDispersionSet_of_prod_left (Y := X)

end TransferTheorems

/-! ### Counterexample 1: `OnePoint ℚ × OnePoint ℚ` is not KC -/

/-- `OnePoint ℚ × OnePoint ℚ` is not KC: since `OnePoint ℚ` is compact and not Hausdorff, its
diagonal is compact but not closed. -/
theorem opcRationalsSquare_not_kcSpace : ¬ KCSpace (OnePoint ℚ × OnePoint ℚ) := by
  intro hkc
  have ht2 : T2Space (OnePoint ℚ) := t2Space_of_compactSpace_of_kcSquare (h := ⟨hkc⟩)
  exact OpcRationals.not_semiregularSpace inferInstance

/-! ### Counterexample 2: `SingleUltrafilter (Filter.hyperfilter ℕ)` squared is not extremally
disconnected -/

/-- The square of the single ultrafilter space is not extremally disconnected: the diagonal of
`ℕ × ℕ` is open, its closure adds `(point, point)`, and that closure is not open. -/
theorem singleUltrafilterSquare_not_extremallyDisconnected :
    ¬ ExtremallyDisconnected
      (SingleUltrafilter (Filter.hyperfilter ℕ) × SingleUltrafilter (Filter.hyperfilter ℕ)) := by
  intro hed
  set F := Filter.hyperfilter ℕ
  let U : Set (SingleUltrafilter F × SingleUltrafilter F) :=
    {p | ∃ n : ℕ, p = (SingleUltrafilter.nat F n, SingleUltrafilter.nat F n)}
  have hU_open : IsOpen U := by
    have : U = ⋃ n : ℕ, {SingleUltrafilter.nat F n} ×ˢ {SingleUltrafilter.nat F n} := by
      ext ⟨x, y⟩
      simp [U, eq_comm]
    rw [this]
    refine isOpen_iUnion fun n ↦ (SingleUltrafilter.isOpen_singleton_nat (F := F) n).prod
      (SingleUltrafilter.isOpen_singleton_nat (F := F) n)
  have hcl_open : IsOpen (closure U) := hed.open_closure U hU_open
  have hp_mem : (SingleUltrafilter.point F, SingleUltrafilter.point F) ∈ closure U := by
    rw [mem_closure_iff]
    intro W hWo hpW
    obtain ⟨A, B, hAo, hBo, hpA, hpB, hAB⟩ := isOpen_prod_iff.mp hWo _ _ hpW
    have hAF : SingleUltrafilter.nat F ⁻¹' A ∈ F := (SingleUltrafilter.isOpen_iff.mp hAo) hpA
    have hBF : SingleUltrafilter.nat F ⁻¹' B ∈ F := (SingleUltrafilter.isOpen_iff.mp hBo) hpB
    have hne : (SingleUltrafilter.nat F ⁻¹' A ∩ SingleUltrafilter.nat F ⁻¹' B).Nonempty :=
      F.nonempty_of_mem (F.inter_sets hAF hBF)
    obtain ⟨n, hnA, hnB⟩ := hne
    exact ⟨(SingleUltrafilter.nat F n, SingleUltrafilter.nat F n), hAB ⟨hnA, hnB⟩, n, rfl⟩
  obtain ⟨A, B, hAo, hBo, hpA, hpB, hAB⟩ := isOpen_prod_iff.mp hcl_open _ _ hp_mem
  have hAF : SingleUltrafilter.nat F ⁻¹' A ∈ F := (SingleUltrafilter.isOpen_iff.mp hAo) hpA
  have hBF : SingleUltrafilter.nat F ⁻¹' B ∈ F := (SingleUltrafilter.isOpen_iff.mp hBo) hpB
  have hinf : (SingleUltrafilter.nat F ⁻¹' A ∩ SingleUltrafilter.nat F ⁻¹' B).Infinite := by
    intro hfin
    have hmem : (SingleUltrafilter.nat F ⁻¹' A ∩ SingleUltrafilter.nat F ⁻¹' B)ᶜ ∈ F :=
      Filter.hyperfilter_le_cofinite (Filter.mem_cofinite.mpr (by simpa using hfin))
    have h := F.inter_sets (F.inter_sets hAF hBF) hmem
    rw [inter_compl_self] at h
    exact F.empty_notMem h
  obtain ⟨m, hm⟩ := hinf.nonempty
  obtain ⟨n, hn, hnm⟩ := (hinf.sdiff (finite_singleton m)).nonempty
  have hmn : m ≠ n := fun h ↦ hnm (h ▸ mem_singleton m)
  have hcl_mn : (SingleUltrafilter.nat F m, SingleUltrafilter.nat F n) ∈ closure U :=
    hAB ⟨hm.1, hn.2⟩
  have hopen_mn : IsOpen ({SingleUltrafilter.nat F m} ×ˢ {SingleUltrafilter.nat F n} :
      Set (SingleUltrafilter F × SingleUltrafilter F)) :=
    (SingleUltrafilter.isOpen_singleton_nat (F := F) m).prod
      (SingleUltrafilter.isOpen_singleton_nat (F := F) n)
  obtain ⟨_, ⟨hx, hy⟩, k, hk⟩ :=
    (mem_closure_iff.mp hcl_mn) _ hopen_mn ⟨rfl, rfl⟩
  simp only [mem_singleton_iff] at hx hy
  rw [hk] at hx hy
  have hkm : k = m := SingleUltrafilter.nat_injective hx
  have hkn : k = n := SingleUltrafilter.nat_injective hy
  exact hmn (hkm.symm.trans hkn)

/-! ### Counterexample 3: `SequentialFan × ℚ` is not sequential (hence not Fréchet–Urysohn) -/

theorem ratApprox_lt_bound (m n : ℕ) :
    Real.sqrt 2 / (m + 1 : ℝ) < Real.sqrt 2 / (m + 1 : ℝ) + 1 / (n + 1 : ℝ) := by
  have h : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
  linarith

/-- For each `m, n : ℕ`, a rational number within `1 / (n + 1)` of `√2 / (m + 1)`. -/
noncomputable def ratApprox (m n : ℕ) : ℚ :=
  (exists_rat_btwn (ratApprox_lt_bound m n)).choose

theorem ratApprox_gt (m n : ℕ) :
    Real.sqrt 2 / (m + 1 : ℝ) < (ratApprox m n : ℝ) :=
  (exists_rat_btwn (ratApprox_lt_bound m n)).choose_spec.1

theorem ratApprox_lt (m n : ℕ) :
    (ratApprox m n : ℝ) < Real.sqrt 2 / (m + 1 : ℝ) + 1 / (n + 1 : ℝ) :=
  (exists_rat_btwn (ratApprox_lt_bound m n)).choose_spec.2

theorem tendsto_ratApprox (m : ℕ) :
    Tendsto (fun n ↦ (ratApprox m n : ℝ)) atTop (𝓝 (Real.sqrt 2 / (m + 1 : ℝ))) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ?_
    (fun n ↦ (ratApprox_gt m n).le) (fun n ↦ (ratApprox_lt m n).le)
  have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / (n + 1 : ℝ)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  simpa using tendsto_const_nhds.add h0

/-- `SequentialFan × ℚ` is not sequential: the set `{(pt m n, ratApprox m n)}` is sequentially
closed but has `(vertex, 0)` in its closure. -/
theorem sequentialFanTimesRationals_not_sequentialSpace :
    ¬ SequentialSpace (SequentialFan × ℚ) := by
  classical
  intro hseq
  let C : Set (SequentialFan × ℚ) :=
    {p | ∃ m n : ℕ, p = (SequentialFan.pt m n, ratApprox m n)}
  have hC_seqClosed : IsSeqClosed C := by
    intro u p hu ht
    rcases p with ⟨x, y⟩
    cases x with
    | some mn =>
      obtain ⟨m, n⟩ := mn
      have hopen : IsOpen ({SequentialFan.pt m n} ×ˢ (univ : Set ℚ)) :=
        (SequentialFan.isOpen_singleton_pt m n).prod isOpen_univ
      have hev : ∀ᶠ k in atTop, u k ∈ ({SequentialFan.pt m n} ×ˢ (univ : Set ℚ)) :=
        ht.eventually (hopen.mem_nhds ⟨rfl, mem_univ y⟩)
      obtain ⟨k₀, hk₀⟩ := hev.exists_forall_of_atTop
      have hu_const : ∀ k ≥ k₀, u k = (SequentialFan.pt m n, ratApprox m n) := by
        intro k hk
        obtain ⟨m', n', hEq⟩ := hu k
        have h1 : (u k).fst = SequentialFan.pt m n := (hk₀ k hk).1
        rw [hEq] at h1
        obtain ⟨rfl, rfl⟩ := SequentialFan.pt_inj.mp h1
        exact hEq
      have hlim : Tendsto u atTop (𝓝 (SequentialFan.pt m n, ratApprox m n)) :=
        tendsto_atTop_of_eventually_const hu_const
      have heq : (SequentialFan.pt m n, y) = (SequentialFan.pt m n, ratApprox m n) :=
        tendsto_nhds_unique ht hlim
      change (SequentialFan.pt m n, y) ∈ C
      rw [heq]
      exact ⟨m, n, rfl⟩
    | none =>
      choose m n hmn using hu
      have ht_fst : Tendsto (fun k ↦ SequentialFan.pt (m k) (n k)) atTop
          (𝓝 SequentialFan.vertex) := by
        have h1 := (continuous_fst.tendsto (SequentialFan.vertex, y)).comp ht
        refine h1.congr fun k ↦ ?_
        simp [hmn k]
      have ht_snd : Tendsto (fun k ↦ (ratApprox (m k) (n k) : ℝ)) atTop (𝓝 (y : ℝ)) := by
        have h2 := (continuous_snd.tendsto (SequentialFan.vertex, y)).comp ht
        have hcast : Continuous ((↑) : ℚ → ℝ) :=
          Metric.continuous_iff.mpr fun q ε hε ↦ ⟨ε, hε, fun r hr ↦ by
            simpa [Real.dist_eq, Rat.dist_eq] using hr⟩
        have h3 := (hcast.tendsto y).comp h2
        refine h3.congr fun k ↦ ?_
        simp [hmn k]
      have hrange_fin : (range m).Finite := by
        by_contra hinf
        have hinf' : (range m).Infinite := hinf
        let S : Set SequentialFan :=
          {z | ∃ a, ∃ h : a ∈ range m, z = SequentialFan.pt a (n h.choose)}
        have hSc_open : IsOpen Sᶜ := by
          rw [SequentialFan.isOpen_iff]
          intro _ a
          refine (finite_singleton (if h : a ∈ range m then n h.choose else 0)).subset ?_
          intro b hb
          have hb' : SequentialFan.pt a b ∈ S := by
            by_contra hnot
            exact hb hnot
          obtain ⟨a', ha', hEq⟩ := hb'
          obtain ⟨rfl, rfl⟩ := SequentialFan.pt_inj.mp hEq
          simp only [ha', ↓reduceDIte, mem_singleton_iff]
        have hv_mem : SequentialFan.vertex ∈ Sᶜ := by
          rintro ⟨a, ha, hEq⟩
          exact SequentialFan.vertex_ne_pt _ _ hEq
        have hev : ∀ᶠ k in atTop, SequentialFan.pt (m k) (n k) ∈ Sᶜ :=
          ht_fst.eventually (hSc_open.mem_nhds hv_mem)
        obtain ⟨K, hK⟩ := eventually_atTop.mp hev
        have hsub : range m ⊆ m '' (Iio K) := by
          rintro a ha
          by_contra hnot
          have hkge : K ≤ ha.choose := by
            by_contra hlt
            push Not at hlt
            exact hnot ⟨ha.choose, hlt, ha.choose_spec⟩
          have hmemS : SequentialFan.pt (m ha.choose) (n ha.choose) ∈ S := by
            refine ⟨a, ha, ?_⟩
            rw [ha.choose_spec]
          exact hK ha.choose hkge hmemS
        exact hinf' (((finite_Iio K).image m).subset hsub)
      obtain ⟨m₀, hm₀_inf⟩ : ∃ m₀, {k : ℕ | m k = m₀}.Infinite := by
        by_contra hall
        push Not at hall
        have huniv : (univ : Set ℕ) = ⋃ a ∈ range m, {k : ℕ | m k = a} := by
          ext k; simp
        have hfin_univ : (univ : Set ℕ).Finite := by
          rw [huniv]
          exact hrange_fin.biUnion fun a _ ↦ hall a
        exact infinite_univ hfin_univ
      let φ : ℕ → ℕ := Nat.nth (fun k ↦ m k = m₀)
      have hφ_strict : StrictMono φ := Nat.nth_strictMono hm₀_inf
      have hφ_eq : ∀ j, m (φ j) = m₀ := fun j ↦ Nat.nth_mem_of_infinite hm₀_inf j
      have hn_tendsto : Tendsto (fun j ↦ n (φ j)) atTop atTop := by
        rw [tendsto_atTop_atTop]
        intro N
        let U : Set SequentialFan :=
          {z | ∀ b < N, z ≠ SequentialFan.pt m₀ b}
        have hUo : IsOpen U := by
          rw [SequentialFan.isOpen_iff]
          intro _ a
          refine (finite_Iio N).subset ?_
          intro b hb
          have hb' : ¬ ∀ b' < N, SequentialFan.pt a b ≠ SequentialFan.pt m₀ b' := hb
          push Not at hb'
          obtain ⟨b', hb'N, hEq⟩ := hb'
          obtain ⟨rfl, rfl⟩ := SequentialFan.pt_inj.mp hEq
          exact hb'N
        have hvU : SequentialFan.vertex ∈ U := fun b _ ↦ SequentialFan.vertex_ne_pt m₀ b
        have hev := (ht_fst.comp hφ_strict.tendsto_atTop).eventually (hUo.mem_nhds hvU)
        obtain ⟨J, hJ⟩ := eventually_atTop.mp hev
        refine ⟨J, fun j hj ↦ ?_⟩
        by_contra hlt
        push Not at hlt
        have := hJ j hj (n (φ j)) hlt
        simp only [Function.comp_apply, hφ_eq j] at this
        exact this rfl
      have hlim₁ : Tendsto (fun j ↦ (ratApprox m₀ (n (φ j)) : ℝ)) atTop
          (𝓝 (Real.sqrt 2 / (m₀ + 1 : ℝ))) :=
        (tendsto_ratApprox m₀).comp hn_tendsto
      have hlim₂ : Tendsto (fun j ↦ (ratApprox m₀ (n (φ j)) : ℝ)) atTop (𝓝 (y : ℝ)) := by
        have := ht_snd.comp hφ_strict.tendsto_atTop
        refine this.congr fun j ↦ ?_
        simp [hφ_eq j]
      have heq : Real.sqrt 2 / (m₀ + 1 : ℝ) = (y : ℝ) := tendsto_nhds_unique hlim₁ hlim₂
      have hirr : Irrational (Real.sqrt 2 / (m₀ + 1 : ℝ)) := by
        have hpos : (m₀ + 1 : ℕ) ≠ 0 := Nat.succ_ne_zero m₀
        simpa [Nat.cast_add, Nat.cast_one] using irrational_sqrt_two.div_natCast hpos
      exact (hirr ⟨y, heq.symm⟩).elim
  have hC_closed : IsClosed C := hC_seqClosed.isClosed
  have hmem_cl : (SequentialFan.vertex, (0 : ℚ)) ∈ closure C := by
    rw [mem_closure_iff]
    intro W hWo hpW
    obtain ⟨U, V, hUo, hVo, hvU, h0V, hUV⟩ := isOpen_prod_iff.mp hWo _ _ hpW
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hVo 0 h0V
    obtain ⟨m, hm⟩ := exists_nat_gt (Real.sqrt 2 / (ε / 2))
    have hm_lt : Real.sqrt 2 / (m + 1 : ℝ) < ε / 2 := by
      have hm1 : (0 : ℝ) < (m : ℝ) + 1 := by positivity
      have hε2 : (0 : ℝ) < ε / 2 := by positivity
      rw [div_lt_iff₀ hm1]
      have h1 : Real.sqrt 2 < (ε / 2) * (m : ℝ) := by
        rwa [div_lt_iff₀ hε2, mul_comm] at hm
      linarith
    obtain ⟨N₁, hN₁⟩ := exists_nat_gt (1 / (ε / 2))
    have hfin : {n : ℕ | SequentialFan.pt m n ∉ U}.Finite :=
      (SequentialFan.isOpen_iff.mp hUo) hvU m
    obtain ⟨N₂, _, hN₂⟩ := hfin.bddAbove.exists_ge N₁
    set n := max N₁ (N₂ + 1)
    have hnU : SequentialFan.pt m n ∈ U := by
      by_contra hnot
      have hle : n ≤ N₂ := hN₂ n hnot
      omega
    have hn_dist : dist (ratApprox m n) (0 : ℚ) < ε := by
      rw [Rat.dist_eq, Rat.cast_zero, sub_zero, abs_of_pos (by
        have h0 : (0 : ℝ) < Real.sqrt 2 / (m + 1 : ℝ) := by positivity
        exact h0.trans (ratApprox_gt m n))]
      have h1n : (1 : ℝ) / (n + 1 : ℝ) < ε / 2 := by
        have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        have hε2 : (0 : ℝ) < ε / 2 := by positivity
        rw [div_lt_iff₀ hn1]
        have hle : (N₁ : ℝ) ≤ (n : ℝ) := by exact_mod_cast le_max_left N₁ (N₂ + 1)
        have h1 : (1 : ℝ) < (ε / 2) * (N₁ : ℝ) := by
          rwa [div_lt_iff₀ hε2, mul_comm] at hN₁
        nlinarith
      linarith [ratApprox_lt m n]
    have hnV : ratApprox m n ∈ V := hball hn_dist
    exact ⟨(SequentialFan.pt m n, ratApprox m n), hUV ⟨hnU, hnV⟩, m, n, rfl⟩
  rw [hC_closed.closure_eq] at hmem_cl
  obtain ⟨m, n, hEq⟩ := hmem_cl
  exact SequentialFan.vertex_ne_pt m n (Prod.ext_iff.mp hEq).1

/-! ### Counterexample 4: `CoherentFan × OnePoint ℕ` is not coherent -/

/-- The sequence `((pt i 0), (i : OnePoint ℕ))` in `CoherentFan × OnePoint ℕ` is not compact,
since its second projection is `ℕ ⊆ OnePoint ℕ`. -/
private theorem not_isCompact_coherentFan_seq :
    ¬ IsCompact {p : CoherentFan × OnePoint ℕ |
      ∃ i : ℕ, p = (CoherentFan.pt i 0, (i : OnePoint ℕ))} := by
  intro hc
  have himg : IsCompact (Prod.snd ''
      {p : CoherentFan × OnePoint ℕ | ∃ i : ℕ, p = (CoherentFan.pt i 0, (i : OnePoint ℕ))}) :=
    hc.image continuous_snd
  have heq : Prod.snd ''
      {p : CoherentFan × OnePoint ℕ | ∃ i : ℕ, p = (CoherentFan.pt i 0, (i : OnePoint ℕ))} =
      range ((↑) : ℕ → OnePoint ℕ) := by
    ext y
    simp only [mem_image, mem_ofPred_eq, mem_range]
    constructor
    · rintro ⟨_, ⟨i, rfl⟩, rfl⟩; exact ⟨i, rfl⟩
    · rintro ⟨i, rfl⟩; exact ⟨(CoherentFan.pt i 0, (i : OnePoint ℕ)), ⟨i, rfl⟩, rfl⟩
  rw [heq] at himg
  have hcov : range ((↑) : ℕ → OnePoint ℕ) ⊆ ⋃ i : ℕ, {((i : ℕ) : OnePoint ℕ)} := by
    rintro _ ⟨i, rfl⟩
    exact mem_iUnion.mpr ⟨i, rfl⟩
  have hopen_pt : ∀ i : ℕ, IsOpen ({((i : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) := fun i ↦ by
    simpa only [image_singleton] using
      OnePoint.isOpenEmbedding_coe.isOpenMap {i} (isOpen_discrete {i})
  obtain ⟨t, ht⟩ := himg.elim_finite_subcover (fun i : ℕ ↦ {((i : ℕ) : OnePoint ℕ)}) hopen_pt hcov
  obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset t
  have hmem : ((k : ℕ) : OnePoint ℕ) ∈ ⋃ i ∈ t, {((i : ℕ) : OnePoint ℕ)} :=
    ht ⟨k, rfl⟩
  simp only [mem_iUnion, mem_singleton_iff] at hmem
  obtain ⟨i, hit, hik⟩ := hmem
  have : k = i := OnePoint.coe_injective hik
  exact hk (this ▸ hit)

/-- Adding `(CoherentFan.pt 0 j, ∞)` to `{((pt i 0), i)}` produces a compact set in
`CoherentFan × OnePoint ℕ`. -/
private theorem isCompact_insert_coherentFan_seq (j : ℕ) :
    IsCompact (insert (CoherentFan.pt 0 j, (OnePoint.infty : OnePoint ℕ))
      {p : CoherentFan × OnePoint ℕ | ∃ i : ℕ, p = (CoherentFan.pt i 0, (i : OnePoint ℕ))}) := by
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
  obtain ⟨A, B, hAo, hBo, hpA, hpB, hAB⟩ :=
    isOpen_prod_iff.mp (hUo i₀) _ _ hi₀
  obtain ⟨N, _, hNA⟩ :=
    (CoherentFan.hasBasis_nhds (CoherentFan.pt 0 j)).mem_iff.mp (hAo.mem_nhds hpA)
  obtain ⟨K, ⟨_, hK⟩, hKB⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp (hBo.mem_nhds hpB)
  have hfin : {i : ℕ | ((i : ℕ) : OnePoint ℕ) ∉ B}.Finite :=
    hK.finite_of_discrete.subset fun i hi ↦ by
      by_contra hiK
      exact hi (hKB (Or.inl ⟨i, hiK, rfl⟩))
  let bad : Set (CoherentFan × OnePoint ℕ) :=
    {p | ∃ i : ℕ, (i < N ∨ ((i : ℕ) : OnePoint ℕ) ∉ B) ∧
      p = (CoherentFan.pt i 0, (i : OnePoint ℕ))}
  have hbad_fin : bad.Finite := by
    refine (((finite_Iio N).union hfin).image
      (fun i : ℕ ↦ (CoherentFan.pt i 0, (i : OnePoint ℕ)))).subset ?_
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨i, hi, rfl⟩
  have hbad_cov : bad ⊆ ⋃ i, U i := by
    intro p hp
    exact hcov (Or.inr (by rcases hp with ⟨i, _, rfl⟩; exact ⟨i, rfl⟩))
  obtain ⟨t, ht⟩ := hbad_fin.isCompact.elim_finite_subcover U hUo hbad_cov
  classical
  refine ⟨insert i₀ t, ?_⟩
  rintro p (rfl | ⟨i, rfl⟩)
  · exact mem_biUnion (Finset.mem_insert_self i₀ t) hi₀
  · by_cases hi : i < N ∨ ((i : ℕ) : OnePoint ℕ) ∉ B
    · have hmem := ht ⟨i, hi, rfl⟩
      simp only [mem_iUnion] at hmem ⊢
      obtain ⟨k, hk, hpk⟩ := hmem
      exact ⟨k, Finset.mem_insert_of_mem hk, hpk⟩
    · push Not at hi
      refine mem_biUnion (Finset.mem_insert_self i₀ t) (hAB ⟨hNA ?_, hi.2⟩)
      exact Or.inr ⟨i, 0, rfl, Or.inl hi.1⟩

/-- `CoherentFan × OnePoint ℕ` is not coherent: `K₁` and `K₂` are compact saturated subsets whose
intersection is `{((pt i 0), i)}`, which is not compact. -/
theorem coherentFanTimesOpcNaturals_not_coherentSpace :
    ¬ CoherentSpace (CoherentFan × OnePoint ℕ) := by
  intro hcoh
  let T : Set (CoherentFan × OnePoint ℕ) :=
    {p | ∃ i : ℕ, p = (CoherentFan.pt i 0, (i : OnePoint ℕ))}
  let K₁ := insert (CoherentFan.pt 0 0, (OnePoint.infty : OnePoint ℕ)) T
  let K₂ := insert (CoherentFan.pt 0 1, (OnePoint.infty : OnePoint ℕ)) T
  have hsat : ∀ S : Set (CoherentFan × OnePoint ℕ), IsSaturated S := by
    intro S
    rw [IsSaturated, saturation]
    ext x
    simp only [mem_sInter, mem_ofPred_eq]
    refine ⟨fun h ↦ ?_, fun h U ⟨_, hSU⟩ ↦ hSU h⟩
    by_contra hx
    exact h {x}ᶜ ⟨isOpen_compl_singleton, fun y hy hxy ↦ hx (hxy ▸ hy)⟩ rfl
  have hinter : K₁ ∩ K₂ = T := by
    ext p
    simp only [K₁, K₂, mem_inter_iff, mem_insert_iff]
    constructor
    · rintro ⟨rfl | hp, h2 | hp'⟩
      · exact absurd (Prod.ext_iff.mp h2).1 (fun h ↦ by cases h)
      · exact hp'
      · exact hp
      · exact hp
    · intro hp
      exact ⟨Or.inr hp, Or.inr hp⟩
  have hT_comp : IsCompact T := by
    rw [← hinter]
    exact hcoh.isCompact_inter K₁ K₂ (isCompact_insert_coherentFan_seq 0) (hsat K₁)
      (isCompact_insert_coherentFan_seq 1) (hsat K₂)
  exact not_isCompact_coherentFan_seq hT_comp

/-! ### Counterexample 5: `SupSpace B × SupSpace Bᶜ` is not second category -/

/-- The chosen stationary co-stationary subset of `ω₁` used for the complementary van Mill–Pol
sequence spaces. -/
noncomputable def vanMillPolStationary : Set OmegaOne :=
  FirstCountableCorsonNonEberlein.exists_ulam_partition.choose

theorem vanMillPolStationary_isStationary :
    FirstCountableCorsonNonEberlein.IsStationary vanMillPolStationary :=
  FirstCountableCorsonNonEberlein.exists_ulam_partition.choose_spec.choose_spec.1

theorem vanMillPolStationary_compl_isStationary :
    FirstCountableCorsonNonEberlein.IsStationary vanMillPolStationaryᶜ := by
  obtain ⟨A, -, hA, hdisj, -⟩ :=
    FirstCountableCorsonNonEberlein.exists_ulam_partition.choose_spec
  exact fun C hC ↦
    (hA 0 C hC).mono (inter_subset_inter_right _ fun _ hx ↦ disjoint_left.1 (hdisj 0).symm hx)

/-- The product of the two Baire summands of the van Mill–Pol Baire space is meagre, hence not of
second category. -/
theorem vanMillPolStationaryProduct_isMeagre_univ :
    IsMeagre (Set.univ : Set
      (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationary ×
       OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationaryᶜ)) := by
  have hB : OpenProblems.Solutions.StationaryBaire.Unbounded vanMillPolStationary :=
    OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
      vanMillPolStationary_isStationary
  have hBc : OpenProblems.Solutions.StationaryBaire.Unbounded vanMillPolStationaryᶜ :=
    OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
      vanMillPolStationary_compl_isStationary
  have huniv : (Set.univ : Set _) = ⋃ n : ℕ,
      (OpenProblems.Solutions.StationaryBaire.interleave vanMillPolStationary
        vanMillPolStationaryᶜ n)ᶜ := by
    rw [← compl_iInter,
      OpenProblems.Solutions.StationaryBaire.iInter_interleave_eq_empty disjoint_compl_right,
      compl_empty]
  rw [huniv]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  change interior (closure _) = ∅
  have hcl : IsClosed (OpenProblems.Solutions.StationaryBaire.interleave vanMillPolStationary
      vanMillPolStationaryᶜ n)ᶜ :=
    (OpenProblems.Solutions.StationaryBaire.isOpen_interleave _ _ n).isClosed_compl
  rw [hcl.closure_eq, interior_compl,
    (OpenProblems.Solutions.StationaryBaire.dense_interleave hB hBc n).closure_eq, compl_univ]

/-- Negated form matching `¬ (¬ IsMeagre Set.univ)` for `second-category: false`. -/
theorem vanMillPolStationaryProduct_not_secondCategory :
    ¬ (¬ IsMeagre (Set.univ : Set
      (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationary ×
       OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationaryᶜ))) :=
  not_not.mpr vanMillPolStationaryProduct_isMeagre_univ

/-- `SupSpace vanMillPolStationary` is nonempty. -/
instance vanMillPolStationaryFactor_nonempty :
    Nonempty (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationary) := by
  obtain ⟨α, hα⟩ := (OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
    vanMillPolStationary_isStationary).exists_gt_list [] ⊥
  exact ⟨⟨fun _ ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm α, by
    simpa [OpenProblems.Solutions.StationaryBaire.seqSup] using hα.1⟩⟩

/-- `SupSpace vanMillPolStationaryᶜ` is nonempty. -/
instance vanMillPolCostationaryFactor_nonempty :
    Nonempty (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationaryᶜ) := by
  obtain ⟨α, hα⟩ := (OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
    vanMillPolStationary_compl_isStationary).exists_gt_list [] ⊥
  exact ⟨⟨fun _ ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm α, by
    simpa [OpenProblems.Solutions.StationaryBaire.seqSup] using hα.1⟩⟩

/-- `SupSpace vanMillPolStationary` is a Baire space. -/
theorem vanMillPolStationaryFactor_baire :
    BaireSpace (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationary) :=
  OpenProblems.Solutions.StationaryBaire.baireSpace_supSpace vanMillPolStationary_isStationary

/-- `SupSpace vanMillPolStationaryᶜ` is a Baire space. -/
theorem vanMillPolCostationaryFactor_baire :
    BaireSpace (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationaryᶜ) :=
  OpenProblems.Solutions.StationaryBaire.baireSpace_supSpace
    vanMillPolStationary_compl_isStationary

/-! ### Counterexample 6: `SequentialFan × ContinuumSequentialFan` is not countably tight -/

/-- The continuum sequential fan `S_𝔠`, obtained from `ℕ → ℕ` copies of a convergent sequence by
identifying their limits to a single vertex. -/
def ContinuumSequentialFan : Type := Option ((ℕ → ℕ) × ℕ)

namespace ContinuumSequentialFan

/-- The vertex of the continuum sequential fan. -/
def vertex : ContinuumSequentialFan := (none : Option ((ℕ → ℕ) × ℕ))

/-- The `n`-th point of the `f`-th spine. -/
def pt (f : ℕ → ℕ) (n : ℕ) : ContinuumSequentialFan := (some (f, n) : Option ((ℕ → ℕ) × ℕ))

instance : Inhabited ContinuumSequentialFan := ⟨vertex⟩

theorem pt_ne_vertex (f : ℕ → ℕ) (n : ℕ) : pt f n ≠ vertex := Option.some_ne_none _

theorem vertex_ne_pt (f : ℕ → ℕ) (n : ℕ) : vertex ≠ pt f n := (pt_ne_vertex f n).symm

@[simp]
theorem pt_inj {f f' : ℕ → ℕ} {n n' : ℕ} : pt f n = pt f' n' ↔ f = f' ∧ n = n' :=
  Option.some_inj.trans Prod.ext_iff

/-- The filter of sets containing all but finitely many points of every spine. -/
def spineFilter : Filter ContinuumSequentialFan :=
  ⨆ f : ℕ → ℕ, Filter.map (pt f) cofinite

theorem mem_spineFilter {s : Set ContinuumSequentialFan} :
    s ∈ spineFilter ↔ ∀ f : ℕ → ℕ, {n | pt f n ∉ s}.Finite := by
  simp only [spineFilter, Filter.mem_iSup, Filter.mem_map, Filter.mem_cofinite]
  rfl

instance : TopologicalSpace ContinuumSequentialFan :=
  nhdsAdjoint vertex spineFilter

theorem isOpen_iff {U : Set ContinuumSequentialFan} :
    IsOpen U ↔ (vertex ∈ U → ∀ f : ℕ → ℕ, {n | pt f n ∉ U}.Finite) :=
  imp_congr_right fun _ ↦ mem_spineFilter

theorem isOpen_singleton_pt (f : ℕ → ℕ) (n : ℕ) : IsOpen ({pt f n} : Set ContinuumSequentialFan) :=
  isOpen_iff.mpr fun h ↦ (vertex_ne_pt f n h).elim

/-- The continuum sequential fan is Fréchet–Urysohn (hence countably tight). -/
instance : FrechetUrysohnSpace ContinuumSequentialFan where
  closure_subset_seqClosure s x hx := by
    cases x with
    | some fn =>
      obtain ⟨f, n⟩ := fn
      have hmem : pt f n ∈ s := by
        obtain ⟨y, hyU, hys⟩ := (mem_closure_iff.mp hx) {pt f n} (isOpen_singleton_pt f n) rfl
        exact (mem_singleton_iff.mp hyU) ▸ hys
      exact subset_seqClosure hmem
    | none =>
      by_cases hv : vertex ∈ s
      · exact subset_seqClosure hv
      · have hex : ∃ f : ℕ → ℕ, {n : ℕ | pt f n ∈ s}.Infinite := by
          by_contra hall
          push Not at hall
          have hsc_open : IsOpen sᶜ := by
            rw [isOpen_iff]
            intro _ f
            simpa using hall f
          obtain ⟨y, hyc, hys⟩ := (mem_closure_iff.mp hx) sᶜ hsc_open hv
          exact hyc hys
        obtain ⟨f, hf_inf⟩ := hex
        let φ : ℕ → ℕ := Nat.nth (fun n ↦ pt f n ∈ s)
        have hφ_strict : StrictMono φ := Nat.nth_strictMono hf_inf
        refine ⟨fun k ↦ pt f (φ k), fun k ↦ Nat.nth_mem_of_infinite hf_inf k, ?_⟩
        change Tendsto (fun k ↦ pt f (φ k)) atTop (𝓝 vertex)
        rw [tendsto_nhds]
        intro U hUo hvU
        have hfin : {n : ℕ | pt f n ∉ U}.Finite := (isOpen_iff.mp hUo) hvU f
        obtain ⟨N, _, hN⟩ := hfin.bddAbove.exists_ge 0
        change ∀ᶠ k in atTop, pt f (φ k) ∈ U
        rw [eventually_atTop]
        refine ⟨N + 1, fun k hk ↦ ?_⟩
        by_contra hnot
        have hle : φ k ≤ N := hN (φ k) hnot
        have hge : k ≤ φ k := hφ_strict.id_le k
        omega

end ContinuumSequentialFan

/-- `SequentialFan × ContinuumSequentialFan` is not countably tight. -/
theorem sequentialFanTimesContinuumFan_not_countablyTightSpace :
    ¬ CountablyTightSpace (SequentialFan × ContinuumSequentialFan) := by
  intro hct
  let A : Set (SequentialFan × ContinuumSequentialFan) :=
    {p | ∃ (f : ℕ → ℕ) (m n : ℕ), n ≤ f m ∧
      p = (SequentialFan.pt m n, ContinuumSequentialFan.pt f m)}
  have hv_cl : (SequentialFan.vertex, ContinuumSequentialFan.vertex) ∈ closure A := by
    rw [mem_closure_iff]
    intro W hWo hvW
    obtain ⟨U, V, hUo, hVo, hvU, hvV, hUV⟩ := isOpen_prod_iff.mp hWo _ _ hvW
    have hU_cof : ∀ m : ℕ, {n : ℕ | SequentialFan.pt m n ∉ U}.Finite :=
      fun m ↦ (SequentialFan.isOpen_iff.mp hUo) hvU m
    let g : ℕ → ℕ := fun m ↦ ((hU_cof m).bddAbove.exists_ge 0).choose + 1
    have hg : ∀ m n, g m ≤ n → SequentialFan.pt m n ∈ U := by
      intro m n hle
      by_contra hnot
      have h1 : n ≤ ((hU_cof m).bddAbove.exists_ge 0).choose :=
        ((hU_cof m).bddAbove.exists_ge 0).choose_spec.2 n hnot
      dsimp [g] at hle
      omega
    have hV_cof : {k : ℕ | ContinuumSequentialFan.pt g k ∉ V}.Finite :=
      (ContinuumSequentialFan.isOpen_iff.mp hVo) hvV g
    obtain ⟨M, _, hM⟩ := hV_cof.bddAbove.exists_ge 0
    set m := M + 1
    have hmV : ContinuumSequentialFan.pt g m ∈ V := by
      by_contra hnot
      have h1 : m ≤ M := hM m hnot
      omega
    exact ⟨(SequentialFan.pt m (g m), ContinuumSequentialFan.pt g m),
      hUV ⟨hg m (g m) le_rfl, hmV⟩, g, m, g m, le_rfl, rfl⟩
  obtain ⟨C, hCA, hCc, hvC⟩ := hct.out A _ hv_cl
  let F : Set (ℕ → ℕ) :=
    {f | ∃ m n : ℕ, (SequentialFan.pt m n, ContinuumSequentialFan.pt f m) ∈ C}
  have hFc : F.Countable := by
    have hsub : F ⊆ (fun p : SequentialFan × ContinuumSequentialFan ↦
        match p.snd with
        | some (f, _) => f
        | none => fun _ ↦ 0) '' C := by
      rintro f ⟨m, n, hmem⟩
      exact ⟨(SequentialFan.pt m n, ContinuumSequentialFan.pt f m), hmem, rfl⟩
    exact (hCc.image _).mono hsub
  by_cases hFne : F.Nonempty
  · obtain ⟨e, he⟩ := hFc.exists_eq_range hFne
    let g : ℕ → ℕ := fun m ↦ ((Finset.range (m + 1)).sup (fun j ↦ e j m)) + 1
    classical
    let H : (ℕ → ℕ) → ℕ := fun f ↦ if h : ∃ j, e j = f then h.choose else 0
    let U : Set SequentialFan :=
      insert SequentialFan.vertex {z | ∃ m n, g m ≤ n ∧ z = SequentialFan.pt m n}
    let V : Set ContinuumSequentialFan :=
      insert ContinuumSequentialFan.vertex
        {w | ∃ f k, H f ≤ k ∧ w = ContinuumSequentialFan.pt f k}
    have hUo : IsOpen U := by
      rw [SequentialFan.isOpen_iff]
      intro _ m
      refine (finite_Iio (g m)).subset fun n hn ↦ ?_
      by_contra hge
      simp only [mem_Iio, not_lt] at hge
      exact hn (Or.inr ⟨m, n, hge, rfl⟩)
    have hVo : IsOpen V := by
      rw [ContinuumSequentialFan.isOpen_iff]
      intro _ f
      refine (finite_Iio (H f)).subset fun k hk ↦ ?_
      by_contra hge
      simp only [mem_Iio, not_lt] at hge
      exact hk (Or.inr ⟨f, k, hge, rfl⟩)
    obtain ⟨p, hpUV, hpC⟩ :=
      (mem_closure_iff.mp hvC) (U ×ˢ V) (hUo.prod hVo) ⟨mem_insert _ _, mem_insert _ _⟩
    obtain ⟨f, m, n, hnle, rfl⟩ := hCA hpC
    have hfF : f ∈ F := ⟨m, n, hpC⟩
    have hf_ex : ∃ j, e j = f := by
      rw [he] at hfF
      exact hfF
    have hH_eq : e (H f) = f := by
      dsimp [H]
      simp only [hf_ex, ↓reduceDIte]
      exact hf_ex.choose_spec
    have hgn : g m ≤ n := by
      rcases hpUV.1 with h1 | ⟨m', n', hle, hEq⟩
      · exact (SequentialFan.pt_ne_vertex m n h1).elim
      · obtain ⟨rfl, rfl⟩ := SequentialFan.pt_inj.mp hEq
        exact hle
    have hHm : H f ≤ m := by
      rcases hpUV.2 with h2 | ⟨f', k', hle, hEq⟩
      · exact (ContinuumSequentialFan.pt_ne_vertex f m h2).elim
      · obtain ⟨rfl, rfl⟩ := ContinuumSequentialFan.pt_inj.mp hEq
        exact hle
    have hsup : e (H f) m ≤ (Finset.range (m + 1)).sup (fun j ↦ e j m) :=
      Finset.le_sup (f := fun j ↦ e j m) (Finset.mem_range.mpr (Nat.lt_succ_of_le hHm))
    rw [hH_eq] at hsup
    dsimp [g] at hgn
    omega
  · have hCempty : C = ∅ := by
      ext p
      simp only [mem_empty_iff_false, iff_false]
      intro hpC
      obtain ⟨f, m, n, _, rfl⟩ := hCA hpC
      exact hFne ⟨f, m, n, hpC⟩
    rw [hCempty, closure_empty] at hvC
    exact hvC

end TopologyByExample.CoreProductTransfers

end

end _Consolidated_004

-- Source: TopologyByExample.Operators.Wedge
section _Consolidated_005

/-!
# Closed-point wedge sum

Given topological spaces `X` and `Y` that each admit a closed point (`HasClosedPoint`),
`ClosedPointWedge X Y` forms their wedge sum by identifying a canonical closed basepoint of `X`
with a canonical closed basepoint of `Y`. Whenever a summand admits a closed dispersion point
(in particular, for every `T₁` space with a dispersion point and every ultraconnected space with
both a closed point and a dispersion point), the canonical basepoint is chosen to be such a
closed dispersion point, so wedging two dispersion-point spaces preserves the dispersion point.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

universe u v

namespace TopologyByExample

namespace ClosedPointWedge

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

open Classical in
/-- Canonical closed basepoint of a space with a closed point, preferring a closed dispersion
point whenever one exists. -/
def canonicalBasepoint (h : HasClosedPoint X) : X :=
  if hd : ∃ p : X, IsClosed ({p} : Set X) ∧ IsTotallyDisconnected ({p}ᶜ : Set X) then
    Classical.choose hd
  else
    Classical.choose h.exists_isClosed

/-- The canonical basepoint is always a closed point. -/
theorem isClosed_canonicalBasepoint (h : HasClosedPoint X) :
    IsClosed ({canonicalBasepoint h} : Set X) := by
  unfold canonicalBasepoint
  split_ifs with hd
  · exact (Classical.choose_spec hd).1
  · exact Classical.choose_spec h.exists_isClosed

/-- If `X` admits a closed dispersion point, then its canonical basepoint has totally
disconnected complement. -/
theorem isTotallyDisconnected_compl_canonicalBasepoint (h : HasClosedPoint X)
    (hd : ∃ p : X, IsClosed ({p} : Set X) ∧ IsTotallyDisconnected ({p}ᶜ : Set X)) :
    IsTotallyDisconnected ({canonicalBasepoint h}ᶜ : Set X) := by
  unfold canonicalBasepoint
  rw [dite_eq_left hd]
  exact (Classical.choose_spec hd).2

/-- Every `T₁` space with a dispersion point has a closed dispersion point. -/
theorem exists_closed_dispersion_of_t1 [T1Space X] [h : HasDispersionPoint X] :
    ∃ p : X, IsClosed ({p} : Set X) ∧ IsTotallyDisconnected ({p}ᶜ : Set X) :=
  let ⟨p, hp⟩ := h.exists_point
  ⟨p, isClosed_singleton, hp⟩

/-- Every ultraconnected space with a closed point and a dispersion point has a closed dispersion
point. -/
theorem exists_closed_dispersion_of_ultraconnected [UltraconnectedSpace X]
    [hc : HasClosedPoint X] [hd : HasDispersionPoint X] :
    ∃ p : X, IsClosed ({p} : Set X) ∧ IsTotallyDisconnected ({p}ᶜ : Set X) := by
  obtain ⟨q, hq⟩ := hc.exists_isClosed
  obtain ⟨p, hp⟩ := hd.exists_point
  by_cases hpq : p = q
  · subst hpq; exact ⟨p, hq, hp⟩
  · by_cases hsub : ({q}ᶜ : Set X).Subsingleton
    · exact ⟨q, hq, fun s hs _ ↦ hsub.anti hs⟩
    · exfalso
      obtain ⟨a, ha, b, hb, hab⟩ := Set.not_subsingleton_iff.mp hsub
      have hr : ∃ r : X, r ≠ q ∧ r ≠ p := by
        by_cases hap : a = p
        · exact ⟨b, hb, fun hbp ↦ hab (hap.trans hbp.symm)⟩
        · exact ⟨a, ha, hap⟩
      obtain ⟨r, hrq, hrp⟩ := hr
      have hq_cl : q ∈ closure ({r} : Set X) := by
        obtain ⟨u, hur, huq⟩ := UltraconnectedSpace.closure_inter_closure_nonempty r q
        rw [hq.closure_eq, mem_singleton_iff] at huq
        exact huq ▸ hur
      have hconn : IsPreconnected ({q, r} : Set X) := by
        intro U V hU hV hsub_uv ⟨x, hx, hxU⟩ ⟨y, hy, hyV⟩
        have hqr : q ∈ U ∧ r ∈ V ∨ q ∈ V ∧ r ∈ U ∨ (q ∈ U ∧ q ∈ V) ∨ (r ∈ U ∧ r ∈ V) := by
          rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
          · exact Or.inr (Or.inr (Or.inl ⟨hxU, hyV⟩))
          · exact Or.inl ⟨hxU, hyV⟩
          · exact Or.inr (Or.inl ⟨hyV, hxU⟩)
          · exact Or.inr (Or.inr (Or.inr ⟨hxU, hyV⟩))
        rcases hqr with ⟨hqU, hrV⟩ | ⟨hqV, hrU⟩ | ⟨hqU, hqV⟩ | ⟨hrU, hrV⟩
        · obtain ⟨w, hwU, hwr⟩ := mem_closure_iff.mp hq_cl U hU hqU
          rw [mem_singleton_iff] at hwr; subst hwr
          exact ⟨w, Or.inr rfl, hwU, hrV⟩
        · obtain ⟨w, hwV, hwr⟩ := mem_closure_iff.mp hq_cl V hV hqV
          rw [mem_singleton_iff] at hwr; subst hwr
          exact ⟨w, Or.inr rfl, hrU, hwV⟩
        · exact ⟨q, Or.inl rfl, hqU, hqV⟩
        · exact ⟨r, Or.inr rfl, hrU, hrV⟩
      have hsub_p : ({q, r} : Set X) ⊆ ({p}ᶜ : Set X) := by
        rintro x (rfl | rfl)
        · exact Ne.symm hpq
        · exact hrp
      exact hrq (hp _ hsub_p hconn (Or.inr rfl) (Or.inl rfl))

end ClosedPointWedge

/-- The closed-point wedge sum of `X` and `Y`. When both `X` and `Y` admit closed points, this is
the one-point union identifying their canonical closed basepoints; otherwise it is a degenerate
singleton space. -/
inductive ClosedPointWedge (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] : Type (max u v)
  | ofWedge (h : HasClosedPoint X ∧ HasClosedPoint Y)
      (z : WedgeAt X Y (ClosedPointWedge.canonicalBasepoint h.1)
        (ClosedPointWedge.canonicalBasepoint h.2)) : ClosedPointWedge X Y
  | fallback (h : ¬(HasClosedPoint X ∧ HasClosedPoint Y)) : ClosedPointWedge X Y

namespace ClosedPointWedge

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Topology on `ClosedPointWedge X Y`, transferring the wedge topology when both summands have
closed points and discrete topology on the fallback singleton otherwise. -/
instance : TopologicalSpace (ClosedPointWedge X Y) where
  IsOpen s := ∀ h : HasClosedPoint X ∧ HasClosedPoint Y, IsOpen (ofWedge h ⁻¹' s)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hs ht h := (hs h).inter (ht h)
  isOpen_sUnion S hS h := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ hS s hs h

/-- `ClosedPointWedge X Y` is always nonempty. -/
instance : Nonempty (ClosedPointWedge X Y) := by
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · exact ⟨ofWedge h .glue⟩
  · exact ⟨fallback h⟩

/-- When both summands have closed points, `ClosedPointWedge X Y` is homeomorphic to
`WedgeAt X Y (canonicalBasepoint hX) (canonicalBasepoint hY)`. -/
def equivWedgeAt [hX : HasClosedPoint X] [hY : HasClosedPoint Y] :
    ClosedPointWedge X Y ≃ₜ
      WedgeAt X Y (canonicalBasepoint hX) (canonicalBasepoint hY) where
  toFun
    | ofWedge _ z => z
    | fallback h => (h ⟨hX, hY⟩).elim
  invFun := ofWedge ⟨hX, hY⟩
  left_inv
    | ofWedge _ _ => rfl
    | fallback h => (h ⟨hX, hY⟩).elim
  right_inv _ := rfl
  continuous_toFun := continuous_def.mpr fun _ hs _ ↦ hs
  continuous_invFun := continuous_def.mpr fun _ hs ↦ hs ⟨hX, hY⟩

/-- `ClosedPointWedge X Y` always has a closed point. -/
theorem hasClosedPoint : HasClosedPoint (ClosedPointWedge X Y) := by
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · have : HasClosedPoint X := h.1
    have : HasClosedPoint Y := h.2
    refine (Homeomorph.hasClosedPoint_iff (equivWedgeAt (X := X) (Y := Y))).mpr ?_
    exact ⟨.glue, WedgeAt.isClosed_singleton_glue (isClosed_canonicalBasepoint h.1)
      (isClosed_canonicalBasepoint h.2)⟩
  · exact ⟨fallback h, ⟨fun h' ↦ (h h').elim⟩⟩

/-- The closed-point wedge is nontrivial whenever the left summand is nontrivial. -/
theorem nontrivial_of_left [HasClosedPoint X] [HasClosedPoint Y] [Nontrivial X] :
    Nontrivial (ClosedPointWedge X Y) := by
  have : Nontrivial (WedgeAt X Y (canonicalBasepoint (inferInstance : HasClosedPoint X))
      (canonicalBasepoint (inferInstance : HasClosedPoint Y))) := WedgeAt.nontrivial_of_left
  exact (equivWedgeAt (X := X) (Y := Y)).symm.injective.nontrivial

/-- The closed-point wedge is nontrivial whenever the right summand is nontrivial. -/
theorem nontrivial_of_right [HasClosedPoint X] [HasClosedPoint Y] [Nontrivial Y] :
    Nontrivial (ClosedPointWedge X Y) := by
  have : Nontrivial (WedgeAt X Y (canonicalBasepoint (inferInstance : HasClosedPoint X))
      (canonicalBasepoint (inferInstance : HasClosedPoint Y))) := WedgeAt.nontrivial_of_right
  exact (equivWedgeAt (X := X) (Y := Y)).symm.injective.nontrivial

/-! ### Separation transfers -/

section Transfers

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- A closed-point wedge is `T₀` if and only if both summands are. -/
theorem t0Space_iff : T0Space (ClosedPointWedge X Y) ↔ T0Space X ∧ T0Space Y :=
  (Homeomorph.t0Space_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.t0Space_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is `T₁` if and only if both summands are. -/
theorem t1Space_iff : T1Space (ClosedPointWedge X Y) ↔ T1Space X ∧ T1Space Y :=
  (Homeomorph.t1Space_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.t1Space_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is Hausdorff if and only if both summands are. -/
theorem t2Space_iff : T2Space (ClosedPointWedge X Y) ↔ T2Space X ∧ T2Space Y :=
  (Homeomorph.t2Space_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.t2Space_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is Urysohn (`T₂.₅`) if and only if both summands are. -/
theorem t25Space_iff : T25Space (ClosedPointWedge X Y) ↔ T25Space X ∧ T25Space Y :=
  (Homeomorph.t25Space_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.t25Space_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is functionally Hausdorff if and only if both summands are. -/
theorem functionallyHausdorffSpace_iff :
    FunctionallyHausdorffSpace (ClosedPointWedge X Y) ↔
      FunctionallyHausdorffSpace X ∧ FunctionallyHausdorffSpace Y :=
  (Homeomorph.functionallyHausdorffSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    WedgeAt.functionallyHausdorffSpace_iff

/-- A closed-point wedge is regular if and only if both summands are. -/
theorem regularSpace_iff :
    RegularSpace (ClosedPointWedge X Y) ↔ RegularSpace X ∧ RegularSpace Y :=
  (Homeomorph.regularSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.regularSpace_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is completely regular if and only if both summands are. -/
theorem completelyRegularSpace_iff :
    CompletelyRegularSpace (ClosedPointWedge X Y) ↔
      CompletelyRegularSpace X ∧ CompletelyRegularSpace Y :=
  (Homeomorph.completelyRegularSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.completelyRegularSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is normal if and only if both summands are. -/
theorem normalSpace_iff :
    NormalSpace (ClosedPointWedge X Y) ↔ NormalSpace X ∧ NormalSpace Y :=
  (Homeomorph.normalSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.normalSpace_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is completely normal if and only if both summands are. -/
theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (ClosedPointWedge X Y) ↔
      CompletelyNormalSpace X ∧ CompletelyNormalSpace Y :=
  (Homeomorph.completelyNormalSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.completelyNormalSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is perfectly normal if and only if both summands are. -/
theorem perfectlyNormalSpace_iff :
    PerfectlyNormalSpace (ClosedPointWedge X Y) ↔
      PerfectlyNormalSpace X ∧ PerfectlyNormalSpace Y :=
  (Homeomorph.perfectlyNormalSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.perfectlyNormalSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-! ### Connectedness, disconnectedness, scatteredness, metrizability, countable metacompactness -/

/-- A closed-point wedge is connected if and only if both summands are. -/
theorem preconnectedSpace_iff :
    PreconnectedSpace (ClosedPointWedge X Y) ↔ PreconnectedSpace X ∧ PreconnectedSpace Y :=
  (Homeomorph.preconnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    WedgeAt.preconnectedSpace_iff

/-- A closed-point wedge is path-connected if and only if both summands are. -/
theorem pathPreconnectedSpace_iff :
    PathPreconnectedSpace (ClosedPointWedge X Y) ↔
      PathPreconnectedSpace X ∧ PathPreconnectedSpace Y :=
  (Homeomorph.pathPreconnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    WedgeAt.pathPreconnectedSpace_iff

/-- A closed-point wedge is arc-connected if and only if both summands are. -/
theorem injectivelyPathConnectedSpace_iff :
    InjectivelyPathConnectedSpace (ClosedPointWedge X Y) ↔ InjectivelyPathConnectedSpace X ∧
        InjectivelyPathConnectedSpace Y :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.injectivelyPathConnectedSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is locally connected if and only if both summands are. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (ClosedPointWedge X Y) ↔
      LocallyConnectedSpace X ∧ LocallyConnectedSpace Y :=
  (Homeomorph.locallyConnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.locallyConnectedSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is locally path-connected if and only if both summands are. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (ClosedPointWedge X Y) ↔
      LocallyPathConnectedSpace X ∧ LocallyPathConnectedSpace Y :=
  (Homeomorph.locallyPathConnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.locallyPathConnectedSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is locally arc-connected if and only if both summands are. -/
theorem locallyInjectivelyPathConnectedSpace_iff :
    LocallyInjectivelyPathConnectedSpace (ClosedPointWedge X Y) ↔
      LocallyInjectivelyPathConnectedSpace X ∧ LocallyInjectivelyPathConnectedSpace Y :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.locallyInjectivelyPathConnectedSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge of two nontrivial spaces is never hyperconnected. -/
theorem not_preirreducibleSpace [Nontrivial X] [Nontrivial Y] :
    ¬PreirreducibleSpace (ClosedPointWedge X Y) := fun h ↦
  WedgeAt.not_preirreducibleSpace (isClosed_canonicalBasepoint hX)
    (isClosed_canonicalBasepoint hY)
    ((Homeomorph.preirreducibleSpace_iff (equivWedgeAt (X := X) (Y := Y))).mp h)

/-- A closed-point wedge is ultraconnected if and only if both summands are. -/
theorem ultraconnectedSpace_iff :
    UltraconnectedSpace (ClosedPointWedge X Y) ↔ UltraconnectedSpace X ∧ UltraconnectedSpace Y :=
  (Homeomorph.ultraconnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.ultraconnectedSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is strongly connected if and only if both summands are. -/
theorem stronglyConnectedSpace_iff :
    StronglyConnectedSpace (ClosedPointWedge X Y) ↔
      StronglyConnectedSpace X ∧ StronglyConnectedSpace Y :=
  (Homeomorph.stronglyConnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    WedgeAt.stronglyConnectedSpace_iff

/-- A closed-point wedge is totally path-disconnected if and only if both summands are. -/
theorem totallyPathDisconnectedSpace_iff :
    TotallyPathDisconnectedSpace (ClosedPointWedge X Y) ↔
      TotallyPathDisconnectedSpace X ∧ TotallyPathDisconnectedSpace Y :=
  (Homeomorph.totallyPathDisconnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    WedgeAt.totallyPathDisconnectedSpace_iff

/-- A closed-point wedge is totally disconnected if and only if both summands are. -/
theorem totallyDisconnectedSpace_iff :
    TotallyDisconnectedSpace (ClosedPointWedge X Y) ↔
      TotallyDisconnectedSpace X ∧ TotallyDisconnectedSpace Y :=
  (Homeomorph.totallyDisconnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    WedgeAt.totallyDisconnectedSpace_iff

/-- A closed-point wedge is totally separated if and only if both summands are. -/
theorem totallySeparatedSpace_iff :
    TotallySeparatedSpace (ClosedPointWedge X Y) ↔
      TotallySeparatedSpace X ∧ TotallySeparatedSpace Y :=
  (Homeomorph.totallySeparatedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.totallySeparatedSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is zero-dimensional if and only if both summands are. -/
theorem zeroDimensionalSpace_iff :
    ZeroDimensionalSpace (ClosedPointWedge X Y) ↔
      ZeroDimensionalSpace X ∧ ZeroDimensionalSpace Y :=
  (Homeomorph.zeroDimensionalSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.zeroDimensionalSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is scattered if and only if both summands are. -/
theorem scatteredSpace_iff :
    ScatteredSpace (ClosedPointWedge X Y) ↔ ScatteredSpace X ∧ ScatteredSpace Y :=
  (Homeomorph.scatteredSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.scatteredSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is discrete if and only if both summands are. -/
theorem discreteTopology_iff :
    DiscreteTopology (ClosedPointWedge X Y) ↔ DiscreteTopology X ∧ DiscreteTopology Y :=
  (Homeomorph.discreteTopology_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.discreteTopology_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is metrizable if and only if both summands are. -/
theorem metrizableSpace_iff :
    TopologicalSpace.MetrizableSpace (ClosedPointWedge X Y) ↔
      TopologicalSpace.MetrizableSpace X ∧ TopologicalSpace.MetrizableSpace Y :=
  (Homeomorph.metrizableSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.metrizableSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is completely metrizable if and only if both summands are. -/
theorem isCompletelyMetrizableSpace_iff :
    TopologicalSpace.IsCompletelyMetrizableSpace (ClosedPointWedge X Y) ↔
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
        TopologicalSpace.IsCompletelyMetrizableSpace Y :=
  (Homeomorph.isCompletelyMetrizableSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.isCompletelyMetrizableSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is countably metacompact if and only if both summands are. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (ClosedPointWedge X Y) ↔
      CountablyMetacompactSpace X ∧ CountablyMetacompactSpace Y :=
  (Homeomorph.countablyMetacompactSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.countablyMetacompactSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- If the left summand is connected without a dispersion point and the right summand is
connected and nontrivial, then the closed-point wedge is not biconnected. -/
theorem not_biconnectedSpace_of_not_hasDispersionPoint_left
    [PreconnectedSpace X] [PreconnectedSpace Y] [Nontrivial Y]
    (hnd : ¬HasDispersionPoint X) : ¬BiconnectedSpace (ClosedPointWedge X Y) := fun hb ↦
  WedgeAt.not_biconnectedSpace_of_not_dispersion_left
    (fun hd ↦ hnd ⟨canonicalBasepoint hX, hd⟩)
    ((Homeomorph.biconnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).mp hb)

/-- If the right summand is connected without a dispersion point and the left summand is
connected and nontrivial, then the closed-point wedge is not biconnected. -/
theorem not_biconnectedSpace_of_not_hasDispersionPoint_right
    [PreconnectedSpace X] [Nontrivial X] [PreconnectedSpace Y]
    (hnd : ¬HasDispersionPoint Y) : ¬BiconnectedSpace (ClosedPointWedge X Y) := fun hb ↦
  WedgeAt.not_biconnectedSpace_of_not_dispersion_right
    (fun hd ↦ hnd ⟨canonicalBasepoint hY, hd⟩)
    ((Homeomorph.biconnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).mp hb)

/-- General dispersion-point transfer when both summands have closed dispersion points. -/
theorem hasDispersionPoint_of_exists_closed_dispersion
    [PreconnectedSpace X] [PreconnectedSpace Y]
    (hdx : ∃ p : X, IsClosed ({p} : Set X) ∧ IsTotallyDisconnected ({p}ᶜ : Set X))
    (hdy : ∃ q : Y, IsClosed ({q} : Set Y) ∧ IsTotallyDisconnected ({q}ᶜ : Set Y)) :
    HasDispersionPoint (ClosedPointWedge X Y) :=
  (Homeomorph.hasDispersionPoint_iff (equivWedgeAt (X := X) (Y := Y))).mpr
    (WedgeAt.hasDispersionPoint_of_dispersion
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY)
      (isTotallyDisconnected_compl_canonicalBasepoint hX hdx)
      (isTotallyDisconnected_compl_canonicalBasepoint hY hdy))

/-- Wedging two `T₁` spaces with dispersion points preserves having a dispersion point. -/
theorem hasDispersionPoint_of_t1_t1 [T1Space X] [T1Space Y]
    [HasDispersionPoint X] [HasDispersionPoint Y] :
    HasDispersionPoint (ClosedPointWedge X Y) :=
  hasDispersionPoint_of_exists_closed_dispersion
    exists_closed_dispersion_of_t1 exists_closed_dispersion_of_t1

/-- Wedging two ultraconnected spaces with closed points and dispersion points preserves having a
dispersion point. -/
theorem hasDispersionPoint_of_ultraconnected_ultraconnected
    [UltraconnectedSpace X] [UltraconnectedSpace Y]
    [HasDispersionPoint X] [HasDispersionPoint Y] :
    HasDispersionPoint (ClosedPointWedge X Y) :=
  hasDispersionPoint_of_exists_closed_dispersion
    exists_closed_dispersion_of_ultraconnected exists_closed_dispersion_of_ultraconnected

/-- Wedging a `T₁` dispersion-point space with an ultraconnected dispersion-point space with a
closed point preserves having a dispersion point. -/
theorem hasDispersionPoint_of_t1_ultraconnected [T1Space X] [UltraconnectedSpace Y]
    [HasDispersionPoint X] [HasDispersionPoint Y] :
    HasDispersionPoint (ClosedPointWedge X Y) :=
  hasDispersionPoint_of_exists_closed_dispersion
    exists_closed_dispersion_of_t1 exists_closed_dispersion_of_ultraconnected

/-- Wedging an ultraconnected dispersion-point space with a closed point and a `T₁`
dispersion-point space preserves having a dispersion point. -/
theorem hasDispersionPoint_of_ultraconnected_t1 [UltraconnectedSpace X] [T1Space Y]
    [HasDispersionPoint X] [HasDispersionPoint Y] :
    HasDispersionPoint (ClosedPointWedge X Y) :=
  hasDispersionPoint_of_exists_closed_dispersion
    exists_closed_dispersion_of_ultraconnected exists_closed_dispersion_of_t1

end Transfers

end ClosedPointWedge

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Operators.CoherentRetract
section _Consolidated_006

/-!
# Coherence of retracts

A section followed by saturation lifts compact saturated subsets of a
retract. The retraction recovers their binary intersections exactly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every retract of a coherent space is coherent. -/
theorem coherentSpace_of_retract (s : X → Y) (r : Y → X) (hs : Continuous s)
    (hr : Continuous r) (h : Function.LeftInverse r s) [CoherentSpace Y] :
    CoherentSpace X where
  isCompact_inter K L hk hks hl hls := by
    have lift {A : Set X} (ha : IsSaturated A) {y : Y}
        (hy : y ∈ saturation (s '' A)) : r y ∈ A := by
      obtain ⟨_, ⟨x, hx, rfl⟩, hxy⟩ := mem_saturation_iff.mp hy
      exact isSaturated_iff_forall_specLE.mp ha x hx _ (by simpa only [h x] using hxy.map hr)
    have he : r '' (saturation (s '' K) ∩ saturation (s '' L)) = K ∩ L := by
      refine Subset.antisymm (image_subset_iff.mpr fun _ hy ↦ ⟨lift hks hy.1, lift hls hy.2⟩)
        fun x hx ↦ ⟨s x, ⟨?_, ?_⟩, h x⟩
      · exact subset_saturation _ (mem_image_of_mem _ hx.1)
      · exact subset_saturation _ (mem_image_of_mem _ hx.2)
    rw [← he]
    exact (CoherentSpace.isCompact_inter _ _ (IsCompact.saturation (hk.image hs))
      (isSaturated_saturation _) (IsCompact.saturation (hl.image hs))
      (isSaturated_saturation _)).image hr

/-- Coherence of a countable power implies coherence of its factor. -/
theorem coherentSpace_of_countablePower (h : CoherentSpace (ℕ → X)) : CoherentSpace X :=
  coherentSpace_of_retract (fun x _ ↦ x) (fun f ↦ f 0) (continuous_pi fun _ ↦ continuous_id)
    (continuous_apply 0) (fun _ ↦ rfl)

/-- Both arms of a coherent closed-point wedge are coherent. -/
theorem ClosedPointWedge.reflectCoherent [hx : HasClosedPoint X] [hy : HasClosedPoint Y]
    (h : CoherentSpace (ClosedPointWedge X Y)) : CoherentSpace X ∧ CoherentSpace Y := by
  let a := ClosedPointWedge.canonicalBasepoint hx
  let b := ClosedPointWedge.canonicalBasepoint hy
  have : CoherentSpace (WedgeAt X Y a b) :=
    (Homeomorph.coherentSpace_iff ClosedPointWedge.equivWedgeAt).mp h
  exact ⟨coherentSpace_of_retract (WedgeAt.inl (x₀ := a) (y₀ := b)) WedgeAt.retractLeft
    WedgeAt.continuous_inl WedgeAt.continuous_retractLeft WedgeAt.retractLeft_inl,
    coherentSpace_of_retract (WedgeAt.inr (x₀ := a) (y₀ := b)) WedgeAt.retractRight
    WedgeAt.continuous_inr WedgeAt.continuous_retractRight WedgeAt.retractRight_inr⟩

end TopologyByExample

end

end _Consolidated_006
