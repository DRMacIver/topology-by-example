/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Tactic.Choose
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.ContinuousOn
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.CWCircleBase
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.CWComplexOfClosed
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CdhSeparation
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactInteriorSeparation
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroLimits
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OneManifoldClassification
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PiCharts
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StrongLocalSeparation
public import TopologyByExample.Theorems.StronglyConnectedHomology
public import TopologyByExample.Theorems.TinyBundle003
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Round 6 Frontier Theorems (Harvested from `pilot_hard_v4`, `pilot_segments_v5`, `pilot_hard_v6`)

Twelve general ZFC theorems harvested from the blinded evaluation audits:
1. Well-based, countably compact, `T₁` topological group ⇒ `|X| ≤ 𝔠` (hence `≤ 2^𝔠`).
2. Basically disconnected, well-based, `σ`-compact, strongly Choquet, Hausdorff ⇒ countable and
   discrete.
3. Basically disconnected, connected, Hausdorff, nontrivial, not nowhere locally compact ⇒ `⊥`.
4. Alexandrov, fixed-point property, covering dimension `≤ 1`, `σ`-locally finite `k`-network ⇒
   countable.
5. CW-complex of covering dimension `≤ 1` with finite fundamental group and open homeomorphism
   orbits ⇒ generalized ordered space.
6. CW-complex with countable dispersion set, countable homeomorphism group, and homeomorphism
   fixed-point property ⇒ subsingleton (hence `|X| ≤ 3`).
7. Connected, strongly 2-homogeneous CW-complex with countable `π`-character ⇒ topological
   manifold.
8. Strongly Choquet, strongly locally homogeneous, countable dispersion set, unique sequential
   limits ⇒ closed retracts.
9. Anticompact, `T₀`, strongly locally homogeneous, countable `π`-character ⇒ closed retracts.
10. Prespectral, locally metrizable, weakly locally contractible, homeomorphism fixed-point
    property ⇒ contractible.
11. `T₀`, strongly locally homogeneous, `k`-Lindelöf, no closed point ⇒ strategically
    `k`-Rothberger.
12. Countable dense homogeneous, countable network, sober, strategically Rothberger ⇒ locally
    arc-connected.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

universe u

/-! ### 1. Well-based, countably compact, `T₁` topological group ⇒ `|X| ≤ 𝔠` -/

/-- Every well-based, countably compact, `T₁` space admitting a topological group structure has
cardinality at most `𝔠` (and hence at most `2 ^ 𝔠`). -/
theorem cardinal_le_continuum_of_wellBased_countablyCompact_t1_topGroup
    {X : Type u} [TopologicalSpace X]
    [hG : AdmitsTopologicalGroupStructure X] [T1Space X]
    [CountablyCompactSpace X] [hwb : RadialMore.WellBased X] :
    Cardinal.mk X ≤ Cardinal.continuum := by
  obtain ⟨hgrp, htg⟩ := hG.out
  let _ : Group X := hgrp
  have _ : IsTopologicalGroup X := htg
  have hnhds : ∀ x : X, 𝓝 x = Filter.map (_root_.Homeomorph.mulLeft x) (𝓝 (1 : X)) := fun x ↦ by
    rw [(_root_.Homeomorph.mulLeft x).map_nhds_eq 1]
    change 𝓝 x = 𝓝 (x * 1)
    rw [mul_one]
  by_cases h1 : (𝓝 (1 : X)).IsCountablyGenerated
  · have _ : FirstCountableTopology X := ⟨fun x ↦ by
      rw [hnhds x]
      exact @Filter.map.isCountablyGenerated X X (𝓝 (1 : X)) h1 (_root_.Homeomorph.mulLeft x)⟩
    have _ : PseudoMetrizableSpace X :=
      pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable
    have _ : SigmaLocallyFiniteBase X :=
      sigmaLocallyFiniteBase_of_pseudoMetrizableSpace
    have _ : SecondCountableTopology X :=
      secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
    exact CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
  · have hinter1 : ∀ U : ℕ → Set X, (∀ n, U n ∈ 𝓝 (1 : X)) → (⋂ n, U n) ∈ 𝓝 (1 : X) := by
      intro U hU
      obtain ⟨J, _, _, _, B, hb⟩ := hwb.out (1 : X)
      choose k hk using fun n ↦ hb.mem_iff.mp (hU n)
      by_cases hc : ∀ j : J, ∃ n : ℕ, j ≤ k n
      · exfalso
        apply h1
        have h' : (𝓝 (1 : X)).HasBasis (fun _ : ℕ ↦ True) (B ∘ k) := by
          refine Filter.hasBasis_iff.mpr fun V ↦ ⟨fun hV ↦ ?_, ?_⟩
          · obtain ⟨j, hj⟩ := hb.mem_iff.mp hV
            obtain ⟨n, hn⟩ := hc j
            exact ⟨n, trivial, (hb.antitone hn).trans hj⟩
          · exact fun ⟨n, _, hn⟩ ↦ Filter.mem_of_superset (hb.mem _) hn
        exact h'.isCountablyGenerated
      · obtain ⟨j, hj⟩ := Classical.not_forall.mp hc
        exact Filter.mem_of_superset (hb.mem j)
          (Set.subset_iInter fun n ↦
            (hb.antitone (le_of_not_ge fun h ↦ hj ⟨n, h⟩)).trans (hk n))
    have _ : PSpace X := ⟨fun s hs ↦ by
      obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
      rw [isOpen_iff_mem_nhds]
      intro x hx
      have hV : ∀ n : ℕ, (_root_.Homeomorph.mulLeft x) ⁻¹' u n ∈ 𝓝 (1 : X) := fun n ↦ by
        refine ((hu n).preimage (_root_.Homeomorph.mulLeft x).continuous).mem_nhds ?_
        change x * 1 ∈ u n
        rw [mul_one]
        exact Set.mem_iInter.mp hx n
      have h1_mem : (⋂ n : ℕ, (_root_.Homeomorph.mulLeft x) ⁻¹' u n) ∈ 𝓝 (1 : X) :=
        hinter1 _ hV
      rw [hnhds x, Filter.mem_map, Set.preimage_iInter]
      exact h1_mem⟩
    have _ : Finite X := PSpace.finite_of_countablyCompactSpace
    exact ((Cardinal.mk_lt_aleph0 (α := X)).trans Cardinal.aleph0_lt_continuum).le

/-! ### 2. Basically disconnected, well-based, `σ`-compact, strongly Choquet, `T₂` ⇒ ctble disc. -/

private theorem isZeroSet_of_isClopen {X : Type*} [TopologicalSpace X] {U : Set X}
    (h : IsClopen U) : ZeroSets.IsZeroSet U := by
  classical
  refine ⟨fun x ↦ if x ∈ U then (0 : ℝ) else 1, ?_, ?_⟩
  · rw [← continuousOn_univ, ← union_compl_self U]
    refine ContinuousOn.union_of_isClosed ?_ ?_ h.isClosed h.isOpen.isClosed_compl
    · exact (continuousOn_const (c := (0 : ℝ))).congr fun x hx ↦ ite_eq_left hx
    · exact (continuousOn_const (c := (1 : ℝ))).congr fun x hx ↦ ite_eq_right hx
  · ext x
    by_cases hx : x ∈ U <;> simp [hx]

private theorem isCozero_of_countable_isolated {X : Type*} [TopologicalSpace X] [T1Space X]
    {D : Set X} (hd : D.Countable) (hi : ∀ x ∈ D, IsOpen ({x} : Set X)) : IsCozero D := by
  have hU : ⋃₀ ((fun x : X ↦ ({x} : Set X)) '' D) = D := by
    ext x
    constructor
    · rintro ⟨_, ⟨a, ha, rfl⟩, rfl⟩
      exact ha
    · intro hx
      exact ⟨{x}, ⟨x, hx, rfl⟩, rfl⟩
  rw [← hU]
  refine isCozero_sUnion (hd.image (fun x : X ↦ ({x} : Set X))) ?_
  rintro _ ⟨x, hx, rfl⟩
  exact isZeroSet_of_isClopen (IsClopen.compl ⟨isClosed_singleton, hi x hx⟩)

private theorem dense_iUnion_interior_of_isClosed_cover {X : Type*} [TopologicalSpace X]
    [BaireSpace X] {K : ℕ → Set X} (hc : ∀ n, IsClosed (K n)) (hcov : ⋃ n, K n = univ) :
    Dense (⋃ n, interior (K n)) := by
  have ho : ∀ n, IsOpen ((K n)ᶜ ∪ interior (K n)) := fun n ↦
    (hc n).isOpen_compl.union isOpen_interior
  have hd : ∀ n, Dense ((K n)ᶜ ∪ interior (K n)) := by
    intro n
    rw [dense_iff_inter_open]
    intro U hUo hUne
    by_cases hU : (U ∩ (K n)ᶜ).Nonempty
    · obtain ⟨x, hxU, hxK⟩ := hU
      exact ⟨x, hxU, Or.inl hxK⟩
    · have hsub : U ⊆ K n := by
        intro x hx
        by_contra hxK
        exact hU ⟨x, hx, hxK⟩
      obtain ⟨x, hxU⟩ := hUne
      exact ⟨x, hxU, Or.inr (interior_maximal hsub hUo hxU)⟩
  have hD : Dense (⋂ n, ((K n)ᶜ ∪ interior (K n))) := dense_iInter_of_isOpen_nat ho hd
  refine hD.mono fun x hx ↦ ?_
  have hmem : x ∈ ⋃ n, K n := hcov.symm ▸ mem_univ x
  obtain ⟨n, hxn⟩ := mem_iUnion.mp hmem
  have hxn' := mem_iInter.mp hx n
  exact mem_iUnion.mpr ⟨n, hxn'.resolve_left (not_not.mpr hxn)⟩

private theorem pSpace_of_normal_isOpen_isZeroSet {Y : Type*} [TopologicalSpace Y]
    [T1Space Y] [NormalSpace Y]
    (hzero : ∀ s : Set Y, ZeroSets.IsZeroSet s → IsOpen s) : PSpace Y := by
  constructor
  intro s hs
  obtain ⟨U, hUo, rfl⟩ := hs.eq_iInter_nat
  rw [isOpen_iff_forall_mem_open]
  intro y hy
  have hex (n : ℕ) : ∃ f : C(Y, ℝ), EqOn f 0 {y} ∧ EqOn f 1 (U n)ᶜ := by
    have hyn : y ∈ U n := mem_iInter.mp hy n
    obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
      (hUo n).isClosed_compl (disjoint_compl_right.mono_left (singleton_subset_iff.mpr hyn))
    exact ⟨f, h0, h1⟩
  choose f hf0 hf1 using hex
  let V : Set Y := ⋃ n : ℕ, {z : Y | f n z ≠ 0}
  have hVcoz : IsCozero V := by
    have hVeq : V = ⋃₀ range (fun n : ℕ ↦ {z : Y | f n z ≠ 0}) := (sUnion_range _).symm
    rw [hVeq]
    refine isCozero_sUnion (countable_range _) ?_
    rintro _ ⟨n, rfl⟩
    refine ⟨f n, (f n).continuous, ?_⟩
    ext z
    simp only [mem_preimage, mem_singleton_iff, mem_compl_iff, mem_ofPred_eq, not_not]
  have hVcOpen : IsOpen Vᶜ := hzero Vᶜ hVcoz
  refine ⟨Vᶜ, ?_, hVcOpen, ?_⟩
  · intro z hz
    refine mem_iInter.mpr fun n ↦ ?_
    by_contra hzn
    have hfz : f n z = 1 := hf1 n hzn
    have hmemV : z ∈ V := mem_iUnion.mpr ⟨n, show f n z ≠ 0 by rw [hfz]; exact one_ne_zero⟩
    exact hz hmemV
  · intro hyV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hyV
    exact hn (hf0 n (mem_singleton y))

private theorem isOpen_singleton_of_mem_interior_isCompact {X : Type*} [TopologicalSpace X]
    [T2Space X] [FSpace X] [RadialMore.Pseudo X]
    {K : Set X} (hK : IsCompact K) {x : X} (hx : x ∈ interior K) :
    IsOpen ({x} : Set X) := by
  classical
  have hKclosed : IsClosed K := hK.isClosed
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let W : Set X := interior K
  have hWo : IsOpen W := isOpen_interior
  have hWK : W ⊆ K := interior_subset
  let W' : Set K := Subtype.val ⁻¹' W
  have hW'o : IsOpen W' := hWo.preimage continuous_subtypeVal
  let x' : K := ⟨x, hWK hx⟩
  have hdisj : Disjoint W'ᶜ ({x'} : Set K) :=
    disjoint_compl_left.mono_right (singleton_subset_iff.mpr (show x' ∈ W' from hx))
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
    hW'o.isClosed_compl isClosed_singleton hdisj
  let ftilde : X → ℝ := fun z ↦ if hz : z ∈ K then f ⟨z, hz⟩ else 0
  have hftilde_cont : Continuous ftilde := by
    rw [← continuousOn_univ]
    have huniv : (univ : Set X) = K ∪ Wᶜ := by
      ext z
      simp only [mem_univ, mem_union, mem_compl_iff, true_iff]
      by_cases hz : z ∈ W
      · exact Or.inl (hWK hz)
      · exact Or.inr hz
    rw [huniv]
    refine ContinuousOn.union_of_isClosed ?_ ?_ hKclosed hWo.isClosed_compl
    · rw [continuousOn_iff_continuous_domRestrict]
      have hreq : K.domRestrict ftilde = ⇑f := funext fun ⟨z, hz⟩ ↦ dite_eq_left hz
      rw [hreq]
      exact f.continuous
    · refine (continuousOn_const (c := (0 : ℝ))).congr fun z hz ↦ ?_
      by_cases hzK : z ∈ K
      · rw [show ftilde z = f ⟨z, hzK⟩ from dite_eq_left hzK]
        exact hf0 (show (⟨z, hzK⟩ : K) ∈ W'ᶜ from hz)
      · exact dite_eq_right hzK
  let C : Set X := ftilde ⁻¹' {1}
  have hxC : x ∈ C := by
    change ftilde x = 1
    rw [show ftilde x = f x' from dite_eq_left (hWK hx)]
    exact hf1 (mem_singleton x')
  have hCW : C ⊆ W := by
    intro z hz
    by_contra hzW
    have hfz0 : ftilde z = 0 := by
      by_cases hzK : z ∈ K
      · rw [show ftilde z = f ⟨z, hzK⟩ from dite_eq_left hzK]
        exact hf0 (show (⟨z, hzK⟩ : K) ∈ W'ᶜ from hzW)
      · exact dite_eq_right hzK
    have hfz1 : ftilde z = 1 := hz
    exact zero_ne_one (hfz0.symm.trans hfz1)
  have hCK : C ⊆ K := hCW.trans hWK
  have hCclosed : IsClosed C := isClosed_singleton.preimage hftilde_cont
  have hCcCozero : IsCozero Cᶜ := by
    refine ⟨fun z ↦ ftilde z - 1, hftilde_cont.sub continuous_const, ?_⟩
    ext z
    simp [C, sub_eq_zero]
  have hCopen : IsOpen C :=
    isClosed_compl_iff.mp (FSpace.closed_of_pseudoradial hCcCozero)
  have hCcompact : IsCompact C := hK.of_isClosed_subset hCclosed hCK
  have : CompactSpace C := isCompact_iff_compactSpace.mp hCcompact
  have hCzeroOpen : ∀ s : Set C, ZeroSets.IsZeroSet s → IsOpen s := by
    rintro s ⟨g, hg, rfl⟩
    let gtilde : X → ℝ := fun z ↦ if hz : z ∈ C then g ⟨z, hz⟩ else 0
    have hgtilde_cont : Continuous gtilde := by
      rw [← continuousOn_univ, ← union_compl_self C]
      refine ContinuousOn.union_of_isClosed ?_ ?_ hCclosed hCopen.isClosed_compl
      · rw [continuousOn_iff_continuous_domRestrict]
        have hreq : C.domRestrict gtilde = g := funext fun ⟨z, hz⟩ ↦ dite_eq_left hz
        rw [hreq]
        exact hg
      · exact (continuousOn_const (c := (0 : ℝ))).congr fun z hz ↦ dite_eq_right hz
    have hUcoz : IsCozero {z : X | gtilde z ≠ 0} := by
      refine ⟨gtilde, hgtilde_cont, ?_⟩
      ext z
      simp only [mem_preimage, mem_singleton_iff, mem_compl_iff, mem_ofPred_eq, not_not]
    have hUclosed : IsClosed {z : X | gtilde z ≠ 0} := FSpace.closed_of_pseudoradial hUcoz
    have hUcOpen : IsOpen {z : X | gtilde z ≠ 0}ᶜ := hUclosed.isOpen_compl
    have hpre : Subtype.val ⁻¹' ({z : X | gtilde z ≠ 0}ᶜ) = g ⁻¹' {0} := by
      ext ⟨z, hz⟩
      simp only [mem_preimage, mem_compl_iff, mem_ofPred_eq, not_not, mem_singleton_iff]
      rw [show gtilde z = g ⟨z, hz⟩ from dite_eq_left hz]
    rw [← hpre]
    exact hUcOpen.preimage continuous_subtypeVal
  have : PSpace C := pSpace_of_normal_isOpen_isZeroSet hCzeroOpen
  have : Finite C := PSpace.finite_of_countablyCompactSpace
  have hCfin : C.Finite := Set.finite_coe_iff.mp ‹Finite C›
  have hdiffClosed : IsClosed (C \ {x}) := (hCfin.subset sdiff_subset).isClosed
  have heq : ({x} : Set X) = C ∩ (C \ {x})ᶜ := by
    ext z
    constructor
    · rintro rfl
      exact ⟨hxC, fun h ↦ h.2 rfl⟩
    · rintro ⟨hzC, hzn⟩
      by_contra hzx
      exact hzn ⟨hzC, hzx⟩
  rw [heq]
  exact hCopen.inter hdiffClosed.isOpen_compl

private theorem finite_inter_isolated_of_isCompact {X : Type*} [TopologicalSpace X]
    [T1Space X] [FSpace X] [RadialMore.Pseudo X]
    {K : Set X} (hK : IsCompact K) :
    (K ∩ {x : X | IsOpen ({x} : Set X)}).Finite := by
  by_contra hinf
  have : Infinite ↥(K ∩ {x : X | IsOpen ({x} : Set X)}) := Set.infinite_coe_iff.mpr hinf
  let e : ℕ ↪ ↥(K ∩ {x : X | IsOpen ({x} : Set X)}) := Infinite.natEmbedding _
  let A : Set X := range (fun n ↦ (e n : X))
  have hAK : A ⊆ K := by
    rintro _ ⟨n, rfl⟩
    exact (e n).property.1
  have hAiso : ∀ x ∈ A, IsOpen ({x} : Set X) := by
    rintro _ ⟨n, rfl⟩
    exact (e n).property.2
  have hAcount : A.Countable := countable_range _
  have hAclosed : IsClosed A :=
    FSpace.closed_of_pseudoradial (isCozero_of_countable_isolated hAcount hAiso)
  have hAcomp : IsCompact A := hK.of_isClosed_subset hAclosed hAK
  have : CompactSpace A := isCompact_iff_compactSpace.mp hAcomp
  have : DiscreteTopology A := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro ⟨a, ha⟩
    have hpre : Subtype.val ⁻¹' ({a} : Set X) = ({⟨a, ha⟩} : Set A) := by
      ext ⟨b, hb⟩
      simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq]
    rw [← hpre]
    exact (hAiso a ha).preimage continuous_subtypeVal
  have : Finite A := finite_of_compact_of_discrete
  have hAfin : A.Finite := Set.finite_coe_iff.mp ‹Finite A›
  have hinj : Function.Injective (fun n : ℕ ↦ (e n : X)) :=
    Subtype.val_injective.comp e.injective
  exact Set.infinite_range_of_injective hinj hAfin

/-- Every basically disconnected, well-based, `σ`-compact, strongly Choquet, Hausdorff space is
countable and discrete. -/
theorem countable_discrete_of_basicallyDisconnected_wellBased_sigmaCompact_stronglyChoquet_t2
    {X : Type u} [TopologicalSpace X]
    [BasicallyDisconnectedSpace X] [RadialMore.WellBased X] [SigmaCompactSpace X]
    [StronglyChoquetSpace X] [T2Space X] :
    Countable X ∧ DiscreteTopology X := by
  have : ZeroSetFSpace X := basicallyDisconnected_zeroSetF
  have : FSpace X := zeroSetF_fSpace
  have : RadialSpace X := RadialMore.radial
  have : RadialMore.Pseudo X := RadialMore.pseudo_radial
  have : BaireSpace X := StronglyChoquetSpace.baire
  let K : ℕ → Set X := compactCovering X
  have hKcomp : ∀ n, IsCompact (K n) := fun n ↦ isCompact_compactCovering X n
  have hKclosed : ∀ n, IsClosed (K n) := fun n ↦ (hKcomp n).isClosed
  have hKcov : ⋃ n, K n = univ := iUnion_compactCovering X
  let iso : Set X := {x : X | IsOpen ({x} : Set X)}
  have hsub : (⋃ n, interior (K n)) ⊆ iso := by
    intro x hx
    obtain ⟨n, hxn⟩ := mem_iUnion.mp hx
    exact isOpen_singleton_of_mem_interior_isCompact (hKcomp n) hxn
  have hIdense : Dense iso :=
    (dense_iUnion_interior_of_isClosed_cover hKclosed hKcov).mono hsub
  have hIeq : iso = ⋃ n, (K n ∩ iso) := by
    ext x
    constructor
    · intro hxI
      have hmem : x ∈ ⋃ n, K n := hKcov.symm ▸ mem_univ x
      obtain ⟨n, hxn⟩ := mem_iUnion.mp hmem
      exact mem_iUnion.mpr ⟨n, hxn, hxI⟩
    · intro hx
      obtain ⟨n, _, hxI⟩ := mem_iUnion.mp hx
      exact hxI
  have hIcount : iso.Countable := by
    rw [hIeq]
    exact countable_iUnion fun n ↦ (finite_inter_isolated_of_isCompact (hKcomp n)).countable
  have hIclosed : IsClosed iso :=
    FSpace.closed_of_pseudoradial (isCozero_of_countable_isolated hIcount fun _ hx ↦ hx)
  have hIuniv : iso = univ := by
    rw [← hIclosed.closure_eq, hIdense.closure_eq]
  have hCount : Countable X := countable_univ_iff.mp (hIuniv ▸ hIcount)
  have hDisc : DiscreteTopology X := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    have hx : x ∈ iso := hIuniv.symm ▸ mem_univ x
    exact hx
  exact ⟨hCount, hDisc⟩

/-! ### 3. Basically disconnected, connected, `T₂`, nontrivial, not nowhere LC ⇒ `⊥` -/

/-- No nontrivial connected, basically disconnected, Hausdorff space contains a compact set with
nonempty interior. -/
theorem not_basicallyDisconnected_preconnected_t2_not_nowhereLocallyCompact_nontrivial
    {X : Type u} [TopologicalSpace X]
    [BasicallyDisconnectedSpace X] [PreconnectedSpace X] [T2Space X] [Nontrivial X]
    (hNotNLC : ¬ NowhereLocallyCompactSpace X) :
    False := by
  obtain ⟨K, hK, x, hx⟩ : ∃ K : Set X, IsCompact K ∧ ∃ x : X, x ∈ interior K :=
    Classical.byContradiction fun h ↦
      hNotNLC ⟨fun K hK ↦ Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ h ⟨K, hK, x, hx⟩⟩
  exact not_stronglyConnectedSpace_of_mem_interior hK hx
    SatH.stronglyConnected_of_basicallyDisconnected

/-! ### 4. Alexandrov, FPP, `dim ≤ 1`, `σ`-locally finite `k`-network ⇒ countable -/

private theorem isOpen_saturation_singleton {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] (x : X) :
    IsOpen (saturation ({x} : Set X)) :=
  isOpen_sInter fun _ h ↦ h.1

private theorem isOpen_of_specLE_closed {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] {S : Set X}
    (hS : ∀ x ∈ S, ∀ y : X, SpecLE x y → y ∈ S) :
    IsOpen S := by
  have heq : S = ⋃ x ∈ S, saturation ({x} : Set X) := by
    refine Subset.antisymm
      (fun x hx ↦ mem_biUnion hx (mem_saturation_singleton x)) ?_
    intro y hy
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 hy
    rw [saturation_singleton_eq] at hyx
    exact hS x hx y hyx
  rw [heq]
  exact isOpen_biUnion fun x _ ↦ isOpen_saturation_singleton x

private theorem continuous_of_specLE_mono {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] {f : X → X}
    (hf : ∀ x y : X, SpecLE x y → SpecLE (f x) (f y)) :
    Continuous f :=
  continuous_def.2 fun V hV ↦ isOpen_of_specLE_closed fun x hx y hxy ↦
    (specLE_iff_forall_isOpen.1 (hf x y hxy)) V hV hx

private theorem t0Space_of_fixedPointProperty {X : Type*} [TopologicalSpace X]
    [hFPP : FixedPointProperty X] :
    T0Space X := by
  classical
  refine (t0Space_iff_inseparable X).2 fun x y hxy ↦ ?_
  by_contra hne
  let f : X → X := fun z ↦ if z = x then y else x
  have hf : Continuous f := by
    rw [continuous_def]
    intro U hU
    have hiff : x ∈ U ↔ y ∈ U := inseparable_iff_forall_isOpen.1 hxy U hU
    by_cases hx : x ∈ U
    · have hy : y ∈ U := hiff.1 hx
      have heq : f ⁻¹' U = univ := eq_univ_of_forall fun z ↦ by
        change f z ∈ U
        dsimp only [f]
        by_cases hzx : z = x
        · rw [ite_eq_left hzx]
          exact hy
        · rw [ite_eq_right hzx]
          exact hx
      rw [heq]
      exact isOpen_univ
    · have hy : y ∉ U := mt hiff.2 hx
      have heq : f ⁻¹' U = ∅ := eq_empty_of_forall_notMem fun z hz ↦ by
        change f z ∈ U at hz
        dsimp only [f] at hz
        by_cases hzx : z = x
        · rw [ite_eq_left hzx] at hz
          exact hy hz
        · rw [ite_eq_right hzx] at hz
          exact hx hz
      rw [heq]
      exact isOpen_empty
  obtain ⟨z, hz⟩ := hFPP.out f hf
  by_cases hzx : z = x
  · dsimp only [f] at hz
    rw [ite_eq_left hzx] at hz
    exact hne (hzx.symm.trans hz.symm)
  · dsimp only [f] at hz
    rw [ite_eq_right hzx] at hz
    exact hzx hz.symm

private theorem exists_lb_of_wellDesc {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] [hFPP : FixedPointProperty X]
    (W : Set X) (hW : ∀ S ⊆ W, S.Nonempty → ∃ m ∈ S, ∀ u ∈ S, SpecLE u m) :
    ∃ lb : X, ∀ w ∈ W, SpecLE lb w := by
  by_contra hno
  have hne : ∀ x : X, {w ∈ W | ¬ SpecLE x w}.Nonempty := by
    intro x
    by_contra h
    apply hno
    refine ⟨x, fun w hw ↦ ?_⟩
    by_contra hnxw
    exact h ⟨w, hw, hnxw⟩
  have hmax : ∀ x : X, ∃ m ∈ {w ∈ W | ¬ SpecLE x w},
      ∀ u ∈ {w ∈ W | ¬ SpecLE x w}, SpecLE u m :=
    fun x ↦ hW _ (fun _ hu ↦ hu.1) (hne x)
  choose f hf_mem hf_max using hmax
  have hmono : ∀ x y : X, SpecLE x y → SpecLE (f x) (f y) := by
    intro x y hxy
    exact hf_max y (f x) ⟨(hf_mem x).1, fun hyfx ↦ (hf_mem x).2 (hxy.trans hyfx)⟩
  obtain ⟨x, hx⟩ := hFPP.out f (continuous_of_specLE_mono hmono)
  have hxx : SpecLE x (f x) := by
    rw [hx]
    exact specLE_refl x
  exact (hf_mem x).2 hxx

private theorem exists_minimal_specLE {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] [T0Space X] [FixedPointProperty X]
    (x₀ : X) :
    ∃ m : X, SpecLE m x₀ ∧ ∀ y : X, SpecLE y m → y = m := by
  let IsWellDesc : Set X → Prop := fun W ↦
    x₀ ∈ W ∧ (∀ w ∈ W, SpecLE w x₀) ∧
    ∀ S ⊆ W, S.Nonempty → ∃ m ∈ S, ∀ u ∈ S, SpecLE u m
  let P := {W : Set X // IsWellDesc W}
  let r : P → P → Prop := fun A B ↦
    A.val ⊆ B.val ∧ ∀ a ∈ A.val, ∀ b ∈ B.val, b ∉ A.val → SpecLE b a ∧ b ≠ a
  have r_trans : ∀ {A B C : P}, r A B → r B C → r A C := by
    intro A B C hAB hBC
    refine ⟨hAB.1.trans hBC.1, fun a ha c hc hcA ↦ ?_⟩
    by_cases hcB : c ∈ B.val
    · exact hAB.2 a ha c hcB hcA
    · exact hBC.2 a (hAB.1 ha) c hc hcB
  have r_chains : ∀ c : Set P, IsChain r c → ∃ ub : P, ∀ A ∈ c, r A ub := by
    intro c hc
    rcases c.eq_empty_or_nonempty with rfl | ⟨W₀, hW₀⟩
    · refine ⟨⟨{x₀}, mem_singleton x₀, ?_, ?_⟩, fun _ h ↦ h.elim⟩
      · intro w hw
        rw [mem_singleton_iff.1 hw]
        exact specLE_refl x₀
      · intro S hS ⟨s, hs⟩
        refine ⟨s, hs, fun u hu ↦ ?_⟩
        have hs' : s = x₀ := mem_singleton_iff.1 (hS hs)
        have hu' : u = x₀ := mem_singleton_iff.1 (hS hu)
        rw [hs', hu']
        exact specLE_refl x₀
    · let U : Set X := ⋃ W ∈ c, W.val
      have hU : IsWellDesc U := by
        refine ⟨mem_biUnion hW₀ W₀.property.1, ?_, ?_⟩
        · intro w hw
          obtain ⟨W, _, hwW⟩ := mem_iUnion₂.1 hw
          exact W.property.2.1 w hwW
        · intro S hS ⟨s, hs⟩
          obtain ⟨W₁, hW₁c, hsW₁⟩ := mem_iUnion₂.1 (hS hs)
          obtain ⟨m, ⟨hmS, hmW₁⟩, hmmax⟩ :=
            W₁.property.2.2 (S ∩ W₁.val) inter_subset_right ⟨s, hs, hsW₁⟩
          refine ⟨m, hmS, fun u hu ↦ ?_⟩
          obtain ⟨W₂, hW₂c, huW₂⟩ := mem_iUnion₂.1 (hS hu)
          by_cases hEq : W₁ = W₂
          · rw [← hEq] at huW₂
            exact hmmax u ⟨hu, huW₂⟩
          · rcases hc hW₁c hW₂c hEq with h12 | h21
            · by_cases huW₁ : u ∈ W₁.val
              · exact hmmax u ⟨hu, huW₁⟩
              · exact (h12.2 m hmW₁ u huW₂ huW₁).1
            · exact hmmax u ⟨hu, h21.1 huW₂⟩
      refine ⟨⟨U, hU⟩, fun W hWc ↦ ⟨subset_biUnion_of_mem (u := fun W : P ↦ W.val) hWc, ?_⟩⟩
      intro a ha b hb hbW
      obtain ⟨W', hW'c, hbW'⟩ := mem_iUnion₂.1 hb
      have hne : W ≠ W' := fun h ↦ hbW (by rw [h]; exact hbW')
      rcases hc hWc hW'c hne with h1 | h2
      · exact h1.2 a ha b hbW' hbW
      · exact (hbW (h2.1 hbW')).elim
  obtain ⟨M, hM⟩ := exists_maximal_of_chains_bounded r_chains r_trans
  have no_strict_lb : ∀ z : X, (∀ w ∈ M.val, SpecLE z w) → z ∉ M.val → False := by
    intro z hz_lb hz_not
    have hW' : IsWellDesc (insert z M.val) := by
      refine ⟨mem_insert_of_mem z M.property.1, ?_, ?_⟩
      · intro w hw
        rcases mem_insert_iff.1 hw with rfl | hwM
        · exact hz_lb x₀ M.property.1
        · exact M.property.2.1 w hwM
      · intro S hS ⟨s, hs⟩
        by_cases hne : (S ∩ M.val).Nonempty
        · obtain ⟨m, ⟨hmS, hmM⟩, hmmax⟩ := M.property.2.2 (S ∩ M.val) inter_subset_right hne
          refine ⟨m, hmS, fun u hu ↦ ?_⟩
          rcases mem_insert_iff.1 (hS hu) with rfl | huM
          · exact hz_lb m hmM
          · exact hmmax u ⟨hu, huM⟩
        · have hs_eq : s = z := by
            rcases mem_insert_iff.1 (hS hs) with h | hsM
            · exact h
            · exact (hne ⟨s, hs, hsM⟩).elim
          have hzS : z ∈ S := by
            rw [← hs_eq]
            exact hs
          refine ⟨z, hzS, fun u hu ↦ ?_⟩
          have hu_eq : u = z := by
            rcases mem_insert_iff.1 (hS hu) with h | huM
            · exact h
            · exact (hne ⟨u, hu, huM⟩).elim
          rw [hu_eq]
          exact specLE_refl z
    have hstep : r M ⟨insert z M.val, hW'⟩ := by
      refine ⟨subset_insert z M.val, fun a ha b hb hbM ↦ ?_⟩
      rcases mem_insert_iff.1 hb with rfl | hbM'
      · exact ⟨hz_lb a ha, fun h ↦ hz_not (by rw [h]; exact ha)⟩
      · exact (hbM hbM').elim
    have hrev := hM ⟨insert z M.val, hW'⟩ hstep
    exact hz_not (hrev.1 (mem_insert z M.val))
  obtain ⟨lb, hlb⟩ := exists_lb_of_wellDesc M.val M.property.2.2
  refine ⟨lb, hlb x₀ M.property.1, fun y hy ↦ ?_⟩
  by_contra hne
  apply no_strict_lb y (fun w hw ↦ hy.trans (hlb w hw))
  intro hyM
  exact hne (SpecLE.antisymm hy (hlb y hyM))

private theorem no_three_minimal_below {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] [hDim : DimAtMostOneSpace X]
    {x m₀ m₁ m₂ : X}
    (hm₀ : ∀ y : X, SpecLE y m₀ → y = m₀)
    (hm₁ : ∀ y : X, SpecLE y m₁ → y = m₁)
    (hm₂ : ∀ y : X, SpecLE y m₂ → y = m₂)
    (h0x : SpecLE m₀ x) (h1x : SpecLE m₁ x) (h2x : SpecLE m₂ x)
    (h01 : m₀ ≠ m₁) (h02 : m₀ ≠ m₂) (h12 : m₁ ≠ m₂) :
    False := by
  have isOpen_compl_min : ∀ m : X, (∀ y : X, SpecLE y m → y = m) →
      IsOpen ({m} : Set X)ᶜ := by
    intro m hm
    apply isOpen_of_specLE_closed
    intro a ha b hab hb
    have hbm : b = m := mem_singleton_iff.1 hb
    rw [hbm] at hab
    exact ha (mem_singleton_iff.2 (hm a hab))
  let U : Fin 3 → Set X := fun i ↦
    match i.val with
    | 0 => ({m₁} : Set X)ᶜ ∩ ({m₂} : Set X)ᶜ
    | 1 => ({m₀} : Set X)ᶜ ∩ ({m₂} : Set X)ᶜ
    | _ => ({m₀} : Set X)ᶜ ∩ ({m₁} : Set X)ᶜ
  have hUo : ∀ i : Fin 3, IsOpen (U i) := by
    intro i
    fin_cases i
    · exact (isOpen_compl_min m₁ hm₁).inter (isOpen_compl_min m₂ hm₂)
    · exact (isOpen_compl_min m₀ hm₀).inter (isOpen_compl_min m₂ hm₂)
    · exact (isOpen_compl_min m₀ hm₀).inter (isOpen_compl_min m₁ hm₁)
  have hUcov : (⋃ i : Fin 3, U i) = univ := by
    refine eq_univ_of_forall fun z ↦ mem_iUnion.2 ?_
    by_cases hz1 : z = m₁
    · refine ⟨1, ?_, ?_⟩
      · intro h
        exact h01 ((mem_singleton_iff.1 h).symm.trans hz1)
      · intro h
        exact h12 (hz1.symm.trans (mem_singleton_iff.1 h))
    · by_cases hz2 : z = m₂
      · refine ⟨2, ?_, ?_⟩
        · intro h
          exact h02 ((mem_singleton_iff.1 h).symm.trans hz2)
        · intro h
          exact h12 ((mem_singleton_iff.1 h).symm.trans hz2)
      · refine ⟨0, ?_, ?_⟩
        · intro h
          exact hz1 (mem_singleton_iff.1 h)
        · intro h
          exact hz2 (mem_singleton_iff.1 h)
  obtain ⟨V, hVo, hVU, hVcov, hord⟩ := hDim.out 3 U hUo hUcov
  have hx0 : x ∈ V 0 := by
    have hm0cov : m₀ ∈ ⋃ i : Fin 3, V i := by rw [hVcov]; exact mem_univ m₀
    obtain ⟨i, hi⟩ := mem_iUnion.1 hm0cov
    have hiU : m₀ ∈ U i := hVU i hi
    have hi0 : i = 0 := by
      fin_cases i
      · decide
      · exact ((show m₀ ∈ ({m₀} : Set X)ᶜ ∩ ({m₂} : Set X)ᶜ from hiU).1 (mem_singleton m₀)).elim
      · exact ((show m₀ ∈ ({m₀} : Set X)ᶜ ∩ ({m₁} : Set X)ᶜ from hiU).1 (mem_singleton m₀)).elim
    rw [hi0] at hi
    exact (specLE_iff_forall_isOpen.1 h0x) (V 0) (hVo 0) hi
  have hx1 : x ∈ V 1 := by
    have hm1cov : m₁ ∈ ⋃ i : Fin 3, V i := by rw [hVcov]; exact mem_univ m₁
    obtain ⟨i, hi⟩ := mem_iUnion.1 hm1cov
    have hiU : m₁ ∈ U i := hVU i hi
    have hi1 : i = 1 := by
      fin_cases i
      · exact ((show m₁ ∈ ({m₁} : Set X)ᶜ ∩ ({m₂} : Set X)ᶜ from hiU).1 (mem_singleton m₁)).elim
      · decide
      · exact ((show m₁ ∈ ({m₀} : Set X)ᶜ ∩ ({m₁} : Set X)ᶜ from hiU).2 (mem_singleton m₁)).elim
    rw [hi1] at hi
    exact (specLE_iff_forall_isOpen.1 h1x) (V 1) (hVo 1) hi
  have hx2 : x ∈ V 2 := by
    have hm2cov : m₂ ∈ ⋃ i : Fin 3, V i := by rw [hVcov]; exact mem_univ m₂
    obtain ⟨i, hi⟩ := mem_iUnion.1 hm2cov
    have hiU : m₂ ∈ U i := hVU i hi
    have hi2 : i = 2 := by
      fin_cases i
      · exact ((show m₂ ∈ ({m₁} : Set X)ᶜ ∩ ({m₂} : Set X)ᶜ from hiU).2 (mem_singleton m₂)).elim
      · exact ((show m₂ ∈ ({m₀} : Set X)ᶜ ∩ ({m₂} : Set X)ᶜ from hiU).2 (mem_singleton m₂)).elim
      · decide
    rw [hi2] at hi
    exact (specLE_iff_forall_isOpen.1 h2x) (V 2) (hVo 2) hi
  have hgt : 2 < {i : Fin 3 | x ∈ V i}.ncard :=
    (two_lt_ncard_iff (toFinite _)).2 ⟨0, 1, 2, hx0, hx1, hx2, by decide, by decide, by decide⟩
  exact (Nat.not_lt.2 (hord x)) hgt

private theorem countable_minimal_below {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] [DimAtMostOneSpace X] (x : X) :
    {m : X | (∀ y : X, SpecLE y m → y = m) ∧ SpecLE m x}.Countable := by
  let S := {m : X | (∀ y : X, SpecLE y m → y = m) ∧ SpecLE m x}
  by_cases h0 : S.Nonempty
  · obtain ⟨a, ha⟩ := h0
    by_cases h1 : (S \ {a}).Nonempty
    · obtain ⟨b, hbS, hba⟩ := h1
      have hab : a ≠ b := fun h ↦ hba (mem_singleton_iff.2 h.symm)
      have hsub : S ⊆ {a, b} := by
        intro c hc
        by_cases hca : c = a
        · exact Or.inl hca
        · by_cases hcb : c = b
          · exact Or.inr hcb
          · exact (no_three_minimal_below ha.1 hbS.1 hc.1 ha.2 hbS.2 hc.2
              hab (Ne.symm hca) (Ne.symm hcb)).elim
      exact ((finite_singleton b).insert a).countable.mono hsub
    · have hsub : S ⊆ {a} := by
        intro c hc
        by_contra hca
        exact h1 ⟨c, hc, hca⟩
      exact (countable_singleton a).mono hsub
  · exact countable_empty.mono fun c hc ↦ (h0 ⟨c, hc⟩).elim

private theorem countable_saturation_singleton {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] [T0Space X]
    [hKNet : SigmaLocallyFiniteKNetwork X] (y : X) :
    (saturation ({y} : Set X)).Countable := by
  obtain ⟨B, hKN, hlf⟩ := hKNet.out
  have hN := hKN.network
  have hpick : ∀ x : X, ∃ n : ℕ, ∃ S ∈ B n, x ∈ S ∧ S ⊆ saturation ({x} : Set X) := by
    intro x
    obtain ⟨S, hSmem, hxS, hSsub⟩ :=
      hN x (saturation ({x} : Set X))
        (isOpen_saturation_singleton x) (mem_saturation_singleton x)
    obtain ⟨n, hn⟩ := mem_iUnion.1 hSmem
    exact ⟨n, S, hn, hxS, hSsub⟩
  choose idx S hSB hxS hSsub using hpick
  have hS_inj : Function.Injective S := by
    intro a b hab
    have ha_le_b : SpecLE b a := by
      have hmem : a ∈ saturation ({b} : Set X) :=
        hSsub b (by rw [← hab]; exact hxS a)
      rwa [saturation_singleton_eq] at hmem
    have hb_le_a : SpecLE a b := by
      have hmem : b ∈ saturation ({a} : Set X) :=
        hSsub a (by rw [hab]; exact hxS b)
      rwa [saturation_singleton_eq] at hmem
    exact SpecLE.antisymm hb_le_a ha_le_b
  have hlayer : ∀ n : ℕ, {x ∈ saturation ({y} : Set X) | idx x = n}.Finite := by
    intro n
    obtain ⟨W, hWnhds, hWfin⟩ := hlf n y
    obtain ⟨O, hOW, hOo, hyO⟩ := mem_nhds_iff.1 hWnhds
    have hsatW : saturation ({y} : Set X) ⊆ W := by
      intro z hz
      exact hOW (hz O ⟨hOo, singleton_subset_iff.2 hyO⟩)
    have htfin : (Subtype.val '' {b : B n | ((b : Set X) ∩ W).Nonempty}).Finite :=
      hWfin.image Subtype.val
    refine Set.Finite.of_injOn (f := S) ?_ hS_inj.injOn htfin
    intro x hx
    have hSn : S x ∈ B n := by rw [← hx.2]; exact hSB x
    exact ⟨⟨S x, hSn⟩, ⟨x, hxS x, hsatW hx.1⟩, rfl⟩
  have hcov : saturation ({y} : Set X) ⊆
      ⋃ n : ℕ, {x ∈ saturation ({y} : Set X) | idx x = n} :=
    fun x hx ↦ mem_iUnion.2 ⟨idx x, hx, rfl⟩
  exact (countable_iUnion fun n ↦ (hlayer n).countable).mono hcov

/-- Every Alexandrov space of covering dimension at most one with the fixed-point property and a
`σ`-locally finite `k`-network is countable. -/
theorem countable_of_alexandrov_fpp_dimAtMostOne_sigmaLocallyFiniteKNetwork
    {X : Type u} [TopologicalSpace X]
    [AlexandrovDiscrete X] [hFPP : FixedPointProperty X] [DimAtMostOneSpace X]
    [SigmaLocallyFiniteKNetwork X] :
    Countable X := by
  classical
  have : T0Space X := t0Space_of_fixedPointProperty
  obtain ⟨x₀, _⟩ := hFPP.out id continuous_id
  let M : Set X := {m : X | ∀ y : X, SpecLE y m → y = m}
  let L : ℕ → Set X := Nat.rec {x₀} fun _ prev ↦
    {m ∈ M | ∃ m' ∈ prev, ∃ x : X, SpecLE m' x ∧ SpecLE m x}
  have hL_count : ∀ k : ℕ, (L k).Countable := by
    intro k
    induction k with
    | zero => exact countable_singleton x₀
    | succ k ih =>
      have hsub : L (k + 1) ⊆
          ⋃ m' ∈ L k, ⋃ x ∈ saturation ({m'} : Set X),
            {m : X | (∀ y : X, SpecLE y m → y = m) ∧ SpecLE m x} := by
        rintro m ⟨hmM, m', hm'L, x, hm'x, hmx⟩
        refine mem_biUnion hm'L ?_
        refine mem_biUnion (by rw [saturation_singleton_eq]; exact hm'x) ?_
        exact ⟨hmM, hmx⟩
      refine (ih.biUnion fun m' _ ↦ ?_).mono hsub
      exact (countable_saturation_singleton m').biUnion fun x _ ↦
        countable_minimal_below x
  let C : Set X := ⋃ k : ℕ, L k
  have hC_count : C.Countable := countable_iUnion hL_count
  have hx₀C : x₀ ∈ C := mem_iUnion.2 ⟨0, mem_singleton x₀⟩
  have hC_closed : ∀ m₁ ∈ C, ∀ m₂ ∈ M, ∀ x : X, SpecLE m₁ x → SpecLE m₂ x → m₂ ∈ C := by
    intro m₁ hm₁C m₂ hm₂M x h1x h2x
    obtain ⟨k, hk⟩ := mem_iUnion.1 hm₁C
    exact mem_iUnion.2 ⟨k + 1, hm₂M, m₁, hk, x, h1x, h2x⟩
  let A : Set X := ⋃ m ∈ C, saturation ({m} : Set X)
  let B : Set X := ⋃ m ∈ M \ C, saturation ({m} : Set X)
  have hAo : IsOpen A := isOpen_biUnion fun m _ ↦ isOpen_saturation_singleton m
  have hBo : IsOpen B := isOpen_biUnion fun m _ ↦ isOpen_saturation_singleton m
  have hAB_cov : ∀ x : X, x ∈ A ∨ x ∈ B := by
    intro x
    obtain ⟨m, hmx, hm_min⟩ := exists_minimal_specLE x
    have hx_sat : x ∈ saturation ({m} : Set X) := by
      rw [saturation_singleton_eq]
      exact hmx
    by_cases hmC : m ∈ C
    · exact Or.inl (mem_biUnion hmC hx_sat)
    · exact Or.inr (mem_biUnion ⟨hm_min, hmC⟩ hx_sat)
  have hAB_disj : ∀ x : X, ¬ (x ∈ A ∧ x ∈ B) := by
    rintro x ⟨hxA, hxB⟩
    obtain ⟨m₁, hm₁C, h1x⟩ := mem_iUnion₂.1 hxA
    obtain ⟨m₂, ⟨hm₂M, hm₂nC⟩, h2x⟩ := mem_iUnion₂.1 hxB
    rw [saturation_singleton_eq] at h1x h2x
    exact hm₂nC (hC_closed m₁ hm₁C m₂ hm₂M x h1x h2x)
  have hx₀A : x₀ ∈ A := mem_biUnion hx₀C (mem_saturation_singleton x₀)
  have hB_empty : ∀ y : X, y ∉ B := by
    intro y hyB
    let f : X → X := fun x ↦ if x ∈ A then y else x₀
    have hf : Continuous f := by
      rw [continuous_def]
      intro V _
      by_cases hyV : y ∈ V
      · by_cases hx₀V : x₀ ∈ V
        · have heq : f ⁻¹' V = univ := eq_univ_of_forall fun x ↦ by
            change f x ∈ V
            dsimp only [f]
            by_cases hxA : x ∈ A
            · rw [ite_eq_left hxA]; exact hyV
            · rw [ite_eq_right hxA]; exact hx₀V
          rw [heq]
          exact isOpen_univ
        · have heq : f ⁻¹' V = A := by
            ext x
            change f x ∈ V ↔ x ∈ A
            dsimp only [f]
            by_cases hxA : x ∈ A
            · rw [ite_eq_left hxA]; exact ⟨fun _ ↦ hxA, fun _ ↦ hyV⟩
            · rw [ite_eq_right hxA]; exact ⟨fun h ↦ (hx₀V h).elim, fun h ↦ (hxA h).elim⟩
          rw [heq]
          exact hAo
      · by_cases hx₀V : x₀ ∈ V
        · have heq : f ⁻¹' V = B := by
            ext x
            change f x ∈ V ↔ x ∈ B
            dsimp only [f]
            by_cases hxA : x ∈ A
            · rw [ite_eq_left hxA]
              exact ⟨fun h ↦ (hyV h).elim, fun hxB ↦ (hAB_disj x ⟨hxA, hxB⟩).elim⟩
            · rw [ite_eq_right hxA]
              exact ⟨fun _ ↦ (hAB_cov x).resolve_left hxA, fun _ ↦ hx₀V⟩
          rw [heq]
          exact hBo
        · have heq : f ⁻¹' V = ∅ := eq_empty_of_forall_notMem fun x hx ↦ by
            change f x ∈ V at hx
            dsimp only [f] at hx
            by_cases hxA : x ∈ A
            · rw [ite_eq_left hxA] at hx; exact hyV hx
            · rw [ite_eq_right hxA] at hx; exact hx₀V hx
          rw [heq]
          exact isOpen_empty
    obtain ⟨x, hx⟩ := hFPP.out f hf
    by_cases hxA : x ∈ A
    · dsimp only [f] at hx
      rw [ite_eq_left hxA] at hx
      have hyA : y ∈ A := by rw [hx]; exact hxA
      exact hAB_disj y ⟨hyA, hyB⟩
    · dsimp only [f] at hx
      rw [ite_eq_right hxA] at hx
      have hx₀nA : x₀ ∉ A := by rw [hx]; exact hxA
      exact hx₀nA hx₀A
  have hA_univ : (univ : Set X) ⊆ A := fun x _ ↦
    (hAB_cov x).resolve_right (hB_empty x)
  have hA_count : A.Countable :=
    hC_count.biUnion fun m _ ↦ countable_saturation_singleton m
  exact countable_univ_iff.1 (hA_count.mono hA_univ)

/-! ### 5. 1-dimensional CW-complex with open orbits and finite `π₁` ⇒ GO-space -/

private theorem cwComplexSpace_of_isClopen {X : Type u} [TopologicalSpace X]
    [hCW : CWComplexSpace X]
    {A : Set X} (hA : IsClopen A) (x₀ : X) (hx₀ : x₀ ∈ A) :
    CWComplexSpace A := by
  have : T2Space X := hCW.t2
  obtain ⟨cw⟩ := hCW.cw
  let : Topology.CWComplex (Set.univ : Set X) := cw
  let I (n : ℕ) : Set (cw.cell n) := {j : cw.cell n | cw.map n j '' Metric.closedBall 0 1 ⊆ A}
  have hcov : (⋃ n, ⋃ j : I n,
      Topology.CWComplex.openCell (C := (Set.univ : Set X)) n j.val) = A := by
    apply Subset.antisymm
    · exact iUnion₂_subset fun n j ↦
        (Topology.CWComplex.openCell_subset_closedCell (C := (Set.univ : Set X)) n j.val).trans
          j.property
    · intro x hx
      have hu := Topology.CWComplex.iUnion_openCell_eq_complex (C := (Set.univ : Set X))
      obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hu.symm.subset (mem_univ x))
      have hp : IsPreconnected (cw.map n i '' Metric.closedBall 0 1) :=
        (convex_closedBall (0 : Fin n → ℝ) 1).isPreconnected.image _ (cw.continuousOn n i)
      have hj : i ∈ I n := hp.subset_isClopen hA
        ⟨x, Topology.CWComplex.openCell_subset_closedCell (C := (Set.univ : Set X)) n i hi, hx⟩
      exact mem_iUnion₂.mpr ⟨n, ⟨i, hj⟩, hi⟩
  let E := Topology.CWComplex.Subcomplex.mk' univ A I (fun _ j ↦ j.property) hcov
  let cwA : Topology.CWComplex A := inferInstanceAs (Topology.CWComplex (E : Set X))
  classical
  have hcl (n : ℕ) (i : cwA.cell n) {v : Fin n → ℝ} (hv : v ∈ Metric.closedBall 0 1) :
      cwA.map n i v ∈ A :=
    Topology.CWComplex.closedCell_subset_complex (C := A) n i ⟨v, hv, rfl⟩
  let F (n : ℕ) (i : cwA.cell n) : PartialEquiv (Fin n → ℝ) A :=
    { toFun := fun v ↦ if h : cwA.map n i v ∈ A then ⟨_, h⟩ else ⟨x₀, hx₀⟩
      invFun := fun y ↦ (cwA.map n i).symm y
      source := Metric.ball 0 1
      target := Subtype.val ⁻¹' (cwA.map n i).target
      map_source' := fun v hv ↦ by
        have hv' : v ∈ (cwA.map n i).source := by rw [cwA.source_eq]; exact hv
        simp only [mem_preimage, hcl n i (Metric.ball_subset_closedBall hv), dite_true]
        exact (cwA.map n i).map_source hv'
      map_target' := fun y hy ↦ by
        rw [← cwA.source_eq n i]
        exact (cwA.map n i).map_target hy
      left_inv' := fun v hv ↦ by
        have hv' : v ∈ (cwA.map n i).source := by rw [cwA.source_eq]; exact hv
        simp only [hcl n i (Metric.ball_subset_closedBall hv), dite_true]
        exact (cwA.map n i).left_inv hv'
      right_inv' := fun y hy ↦ by
        have he : cwA.map n i ((cwA.map n i).symm y) = y := (cwA.map n i).right_inv hy
        have hmem : cwA.map n i ((cwA.map n i).symm y) ∈ A := by rw [he]; exact y.property
        change (if h : cwA.map n i ((cwA.map n i).symm y) ∈ A
          then (⟨_, h⟩ : A) else ⟨x₀, hx₀⟩) = y
        rw [dite_eq_left hmem]
        exact Subtype.ext he }
  have hF (n : ℕ) (i : cwA.cell n) {v : Fin n → ℝ} (hv : v ∈ Metric.closedBall 0 1) :
      (F n i v : X) = cwA.map n i v := by
    change ((if h : cwA.map n i v ∈ A then (⟨cwA.map n i v, h⟩ : A) else ⟨x₀, hx₀⟩ : A) : X) = _
    rw [dite_eq_left (hcl n i hv)]
  have hemb : IsClosedEmbedding (Subtype.val : A → X) := hA.1.isClosedEmbedding_subtypeVal
  refine ⟨inferInstance, ⟨Topology.CWComplex.mk (fun n ↦ cwA.cell n) F (fun _ _ ↦ rfl)
    ?_ ?_ ?_ ?_ ?_ ?_⟩⟩
  · intro n i
    refine hemb.isInducing.continuousOn_iff.2 ((cwA.continuousOn n i).congr fun v hv ↦ ?_)
    exact hF n i hv
  · intro n i
    exact (cwA.continuousOn_symm n i).comp continuous_subtypeVal.continuousOn fun _ hy ↦ hy
  · rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
    refine Set.disjoint_left.mpr ?_
    rintro _ ⟨v, hv, rfl⟩ ⟨u, hu, he⟩
    refine Set.disjoint_left.mp (cwA.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne)
      ⟨v, hv, rfl⟩ ⟨u, hu, ?_⟩
    have := congrArg Subtype.val he
    rwa [hF m j (Metric.ball_subset_closedBall hu), hF n i (Metric.ball_subset_closedBall hv)] at
      this
  · intro n i
    obtain ⟨J, hJ⟩ := cwA.mapsTo' n i
    refine ⟨J, fun v hv ↦ ?_⟩
    have hm := hJ hv
    simp only [mem_iUnion, exists_prop] at hm ⊢
    obtain ⟨m, hmn, j, hj, u, hu, he⟩ := hm
    refine ⟨m, hmn, j, hj, u, hu, Subtype.ext ?_⟩
    rw [hF m j hu, hF n i (Metric.sphere_subset_closedBall hv)]
    exact he
  · intro S _ hS
    refine hemb.isClosed_iff_image_isClosed.2 (cwA.closed' _ (by
      rintro _ ⟨y, -, rfl⟩
      exact y.property) fun n j ↦ ?_)
    have he : Subtype.val '' S ∩ cwA.map n j '' Metric.closedBall 0 1 =
        Subtype.val '' (S ∩ F n j '' Metric.closedBall 0 1) := by
      ext x
      constructor
      · rintro ⟨⟨y, hy, rfl⟩, v, hv, hvx⟩
        refine ⟨y, ⟨hy, v, hv, Subtype.ext ?_⟩, rfl⟩
        rw [hF n j hv]
        exact hvx
      · rintro ⟨y, ⟨hy, v, hv, rfl⟩, rfl⟩
        exact ⟨⟨_, hy, rfl⟩, v, hv, (hF n j hv).symm⟩
    rw [he]
    exact hemb.isClosedMap _ (hS n j)
  · apply eq_univ_of_forall
    intro y
    have hy : (y : X) ∈ ⋃ (n : ℕ) (j : cwA.cell n), cwA.map n j '' Metric.closedBall 0 1 := by
      rw [cwA.union']
      exact y.property
    simp only [mem_iUnion] at hy ⊢
    obtain ⟨n, j, v, hv, hvy⟩ := hy
    exact ⟨n, j, v, hv, Subtype.ext ((hF n j hv).trans hvy)⟩

private theorem finiteFundamentalGroupSpace_of_isClopen {X : Type u} [TopologicalSpace X]
    [hFin : FiniteFundamentalGroupSpace X] {U : Set X} (hU : IsClopen U) :
    FiniteFundamentalGroupSpace U := by
  classical
  refine ⟨fun x ↦ ?_⟩
  let incl : C(U, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let r : C(X, U) :=
    ⟨fun y ↦ if h : y ∈ U then ⟨y, h⟩ else x, by
      apply IsInducing.subtypeVal.continuous_iff.mpr
      have hEq : (Subtype.val ∘ fun y ↦ if h : y ∈ U then (⟨y, h⟩ : U) else x) =
          fun y ↦ if y ∈ U then y else x.val := by
        funext y
        by_cases hy : y ∈ U <;> simp [Function.comp_apply, hy]
      rw [hEq]
      refine Continuous.if (fun y hy ↦ ?_) continuous_id continuous_const
      change y ∈ frontier U at hy
      rw [hU.frontier_eq] at hy
      exact hy.elim⟩
  have hr_apply : ∀ y : U, r (incl y) = y := fun y ↦ by
    change (if h : y.val ∈ U then (⟨y.val, h⟩ : U) else x) = y
    rw [dite_eq_left y.property]
  let f : FundamentalGroup U x →* FundamentalGroup X (incl x) :=
    FundamentalGroup.mapOfEq incl rfl
  let g : FundamentalGroup X (incl x) →* FundamentalGroup U x :=
    FundamentalGroup.mapOfEq r (hr_apply x)
  have hgf : Function.LeftInverse g f := fun a ↦ by
    dsimp only [g, f]
    rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
    rcases a with ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    apply congrArg CategoryTheory.End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl γ).cast
      (by apply Path.ext; funext t; exact (hr_apply (γ t)).symm) rfl⟩
  have : Finite (FundamentalGroup X (incl x)) := hFin.out (incl x)
  exact Finite.of_injective f hgf.injective

private theorem homogeneousSpace_connectedComponent {X : Type u} [TopologicalSpace X]
    [LocallyConnectedSpace X] [hOpen : OpenOrbitsSpace X] (x : X) :
    HomogeneousSpace (connectedComponent x) := by
  refine ⟨fun y z ↦ ?_⟩
  let O : Set X := {w : X | ∃ φ : X ≃ₜ X, φ y.val = w}
  have hOo : IsOpen O := hOpen.out y.val
  have hOc : IsClosed O := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro w hw
    refine ⟨{u : X | ∃ ψ : X ≃ₜ X, ψ w = u}, ?_, hOpen.out w, ⟨_root_.Homeomorph.refl X, rfl⟩⟩
    rintro u ⟨ψ, rfl⟩ ⟨φ, hφ⟩
    exact hw ⟨φ.trans ψ.symm, by simp [hφ]⟩
  have hOclopen : IsClopen O := ⟨hOc, hOo⟩
  have hCsub : connectedComponent x ⊆ O :=
    (isPreconnected_connectedComponent : IsPreconnected (connectedComponent x)).subset_isClopen
      hOclopen ⟨y.val, y.property, ⟨_root_.Homeomorph.refl X, rfl⟩⟩
  obtain ⟨φ, hφyz⟩ := hCsub z.property
  have hCclopen : IsClopen (connectedComponent x) :=
    ⟨isClosed_connectedComponent, isOpen_connectedComponent⟩
  have hφ_maps : ∀ u ∈ connectedComponent x, φ u ∈ connectedComponent x := by
    have hsub : φ '' connectedComponent x ⊆ connectedComponent x :=
      ((isPreconnected_connectedComponent : IsPreconnected (connectedComponent x)).image
        φ φ.continuous.continuousOn).subset_isClopen
        hCclopen ⟨z.val, ⟨y.val, y.property, hφyz⟩, z.property⟩
    exact fun u hu ↦ hsub ⟨u, hu, rfl⟩
  have hφs_maps : ∀ u ∈ connectedComponent x, φ.symm u ∈ connectedComponent x := by
    have hsub : φ.symm '' connectedComponent x ⊆ connectedComponent x :=
      ((isPreconnected_connectedComponent : IsPreconnected (connectedComponent x)).image
        φ.symm φ.symm.continuous.continuousOn).subset_isClopen
        hCclopen ⟨y.val, ⟨z.val, z.property, by rw [← hφyz, φ.symm_apply_apply]⟩, y.property⟩
    exact fun u hu ↦ hsub ⟨u, hu, rfl⟩
  let φC : connectedComponent x ≃ₜ connectedComponent x :=
    { toFun := fun u ↦ ⟨φ u.val, hφ_maps u.val u.property⟩
      invFun := fun u ↦ ⟨φ.symm u.val, hφs_maps u.val u.property⟩
      left_inv := fun u ↦ Subtype.ext (φ.symm_apply_apply u.val)
      right_inv := fun u ↦ Subtype.ext (φ.apply_symm_apply u.val)
      continuous_toFun := (φ.continuous.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (φ.symm.continuous.comp continuous_subtypeVal).subtype_mk _ }
  exact ⟨φC, Subtype.ext hφyz⟩

private theorem connectedComponent_subsingleton_or_homeomorph_real {X : Type u} [TopologicalSpace X]
    [hCW : CWComplexSpace X] [hDim : DimAtMostOneSpace X]
    [hFin : FiniteFundamentalGroupSpace X]
    [hOpen : OpenOrbitsSpace X] (x : X) :
    Subsingleton (connectedComponent x) ∨ Nonempty (connectedComponent x ≃ₜ ℝ) := by
  by_cases hsub : Subsingleton (connectedComponent x)
  · exact Or.inl hsub
  · right
    have : T2Space X := hCW.t2
    have : LocallyConnectedSpace X := CWComplexes.cw_locallyConnected
    let C : Set X := connectedComponent x
    have hCclopen : IsClopen C := ⟨isClosed_connectedComponent, isOpen_connectedComponent⟩
    have hCWC : CWComplexSpace C := cwComplexSpace_of_isClopen hCclopen x mem_connectedComponent
    have : T2Space C := hCWC.t2
    have : PreconnectedSpace C := Subtype.preconnectedSpace isPreconnected_connectedComponent
    have hDimC : DimAtMostOneSpace C :=
      ⟨PolishSpaces.coveringDimLe_of_isClosedEmbedding
        hCclopen.1.isClosedEmbedding_subtypeVal hDim.out⟩
    have : FiniteDimensionalSpace C := ⟨1, hDimC.out⟩
    have hHomC : HomogeneousSpace C := homogeneousSpace_connectedComponent x
    have hFinC : FiniteFundamentalGroupSpace C := finiteFundamentalGroupSpace_of_isClopen hCclopen
    have : LocallyCompactSpace C :=
      CWComplexes.cw_finiteDimensional_homogeneous_locallyCompact
    obtain ⟨hPolishC, hSepC⟩ := CWComplexes.cw_connected_locallyCompact_polish (X := C)
    have : SecondCountableTopology C := by
      let := TopologicalSpace.upgradeIsCompletelyMetrizable C
      exact UniformSpace.secondCountable_of_separable C
    obtain ⟨cwC⟩ := hCWC.cw
    let : Topology.CWComplex (Set.univ : Set C) := cwC
    have hgt1 : ∀ m : ℕ, 1 < m → IsEmpty (cwC.cell m) := fun m hm ↦
      CWComplexes.cw_coveringDimLe_isEmpty_cell_gt hDimC.out hm
    have hne1 : Nonempty (cwC.cell 1) := by
      by_contra hno1
      rw [not_nonempty_iff] at hno1
      have : DiscreteTopology C := by
        rw [discreteTopology_iff_forall_isClosed]
        intro A
        refine cwC.closed' A (Set.subset_univ _) fun m i ↦ ?_
        rcases m with _ | _ | m
        · have hs : (A ∩ CWComplexes.cwClosedCell 0 i).Subsingleton := by
            dsimp only [CWComplexes.cwClosedCell]
            rw [Topology.RelCWComplex.closedCell_zero_eq_singleton]
            exact Set.subsingleton_singleton.anti inter_subset_right
          exact hs.finite.isClosed
        · exact hno1.elim i
        · exact (hgt1 (m + 2) (by omega)).elim i
      refine hsub ⟨fun a b ↦ ?_⟩
      have hcl : IsClopen ({a} : Set C) := ⟨isClosed_discrete _, isOpen_discrete _⟩
      have heq : ({a} : Set C) = Set.univ := hcl.eq_univ (Set.singleton_nonempty a)
      exact (Set.mem_singleton_iff.mp (heq ▸ Set.mem_univ b)).symm
    obtain ⟨hopen1, ⟨e1⟩⟩ := CWComplexes.cw_openCell_isOpen_of_maxDim hgt1 hne1.some
    let z₀ : Metric.ball (0 : Fin 1 → ℝ) 1 := ⟨0, Metric.mem_ball_self zero_lt_one⟩
    have hz₀ : LocalModels.At z₀ (Fin 1 → ℝ) :=
      LocalModels.At.pull Metric.isOpen_ball.isOpenEmbedding_subtypeVal
        (LocalModels.self z₀.val)
    have hp : LocalModels.At (e1 z₀).val ℝ :=
      ((hz₀.map e1).push hopen1.isOpenEmbedding_subtypeVal).change
        (_root_.Homeomorph.funUnique (Fin 1) ℝ)
    have hChartsC : LocalModels.Charts C ℝ := ⟨fun y ↦ by
      obtain ⟨g, rfl⟩ := hHomC.out (e1 z₀).val y
      exact hp.map g⟩
    have hneC : ¬IsEmpty C := not_isEmpty_iff.mpr ⟨⟨x, mem_connectedComponent⟩⟩
    rcases Characterisations.connected_oneManifold hChartsC hneC with hR | hCirc
    · exact hR
    · exfalso
      obtain ⟨eCirc⟩ := hCirc
      exact CWManifolds.circle_not_finiteFundamentalGroup
        ((Homeomorph.finiteFundamentalGroupSpace_iff eCirc).mp hFinC)

private structure CompIdx (X : Type u) [TopologicalSpace X] where
  val : Set X
  mem : val ∈ Set.range (connectedComponent : X → Set X)

private theorem CompIdx.ext {X : Type u} [TopologicalSpace X] {a b : CompIdx X}
    (h : a.val = b.val) : a = b := by
  cases a
  cases b
  cases h
  rfl

private theorem generalizedOrderedSpace_of_components {X : Type u} [TopologicalSpace X]
    [T1Space X] [LocallyConnectedSpace X]
    (hcomp : ∀ x : X, Subsingleton (connectedComponent x) ∨ Nonempty (connectedComponent x ≃ₜ ℝ)) :
    GeneralizedOrderedSpace X := by
  classical
  let : LinearOrder (CompIdx X) := linearOrderOfSTO WellOrderingRel
  let compOf (x : X) : CompIdx X := ⟨connectedComponent x, ⟨x, rfl⟩⟩
  have hcomp_prop : ∀ c : CompIdx X, Subsingleton c.val ∨ Nonempty (c.val ≃ₜ ℝ) := by
    rintro ⟨S, x, rfl⟩
    exact hcomp x
  let coord (c : CompIdx X) : c.val → ℝ :=
    if h : Nonempty (c.val ≃ₜ ℝ) then (Classical.choice h : c.val ≃ₜ ℝ) else fun _ ↦ 0
  have hcoord_inj : ∀ c : CompIdx X, Function.Injective (coord c) := by
    intro c
    dsimp only [coord]
    split_ifs with h
    · exact (Classical.choice h).injective
    · have hss : Subsingleton c.val := (hcomp_prop c).resolve_right h
      intro a b _
      exact Subsingleton.elim a b
  have hcast : ∀ (c₁ c₂ : CompIdx X) (heq : c₁ = c₂) (a : c₁.val) (b : c₂.val),
      a.val = b.val → coord c₁ a = coord c₂ b := by
    rintro c₁ _ rfl a b hab
    congr 1
    exact Subtype.ext hab
  let φ : X → Lex (CompIdx X × ℝ) :=
    fun x ↦ toLex (compOf x, coord (compOf x) ⟨x, mem_connectedComponent⟩)
  have hφ_inj : Function.Injective φ := by
    intro x y hxy
    have hpair : (compOf x, coord (compOf x) ⟨x, mem_connectedComponent⟩) =
        (compOf y, coord (compOf y) ⟨y, mem_connectedComponent⟩) := toLex.injective hxy
    have hc : compOf x = compOf y := congrArg Prod.fst hpair
    have hmem : y ∈ (compOf x).val := by
      change y ∈ connectedComponent x
      have heq : connectedComponent x = connectedComponent y := congrArg CompIdx.val hc
      rw [heq]
      exact mem_connectedComponent
    have hval : coord (compOf x) ⟨x, mem_connectedComponent⟩ =
        coord (compOf x) ⟨y, hmem⟩ :=
      (congrArg Prod.snd hpair).trans
        (hcast (compOf y) (compOf x) hc.symm ⟨y, mem_connectedComponent⟩ ⟨y, hmem⟩ rfl)
    exact congrArg Subtype.val (hcoord_inj (compOf x) hval)
  let : LinearOrder X := LinearOrder.lift' φ hφ_inj
  refine ⟨‹LinearOrder X›, fun x U hU ↦ ?_⟩
  let c : CompIdx X := compOf x
  by_cases hR : Nonempty (c.val ≃ₜ ℝ)
  · let e : c.val ≃ₜ ℝ := Classical.choice hR
    have hcoord_eq : ∀ p : c.val, coord c p = e p := fun p ↦ by
      dsimp only [coord]
      rw [dite_eq_left hR]
    have hW_nhds : (Subtype.val : c.val → X) ⁻¹' U ∈ 𝓝 (⟨x, mem_connectedComponent⟩ : c.val) :=
      continuous_subtypeVal.continuousAt hU
    have hImg_nhds : e.symm ⁻¹' ((Subtype.val : c.val → X) ⁻¹' U) ∈
        𝓝 (e ⟨x, mem_connectedComponent⟩) := by
      have hcont : Tendsto e.symm (𝓝 (e ⟨x, mem_connectedComponent⟩))
          (𝓝 (e.symm (e ⟨x, mem_connectedComponent⟩))) :=
        e.symm.continuous.continuousAt
      rw [e.symm_apply_apply] at hcont
      exact hcont hW_nhds
    obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hab_sub⟩ :=
      (nhds_basis_Ioo (e ⟨x, mem_connectedComponent⟩)).mem_iff.mp hImg_nhds
    let V : Set X := Subtype.val '' (e ⁻¹' Ioo a b)
    have hVo : IsOpen V :=
      (show IsOpen c.val from isOpen_connectedComponent).isOpenMap_subtypeVal _
        (isOpen_Ioo.preimage e.continuous)
    have hxV : x ∈ V := ⟨⟨x, mem_connectedComponent⟩, ⟨ha, hb⟩, rfl⟩
    have hVU : V ⊆ U := by
      rintro _ ⟨w, hw, rfl⟩
      have hmem : e.symm (e w) ∈ (Subtype.val : c.val → X) ⁻¹' U := hab_sub hw
      rwa [e.symm_apply_apply] at hmem
    have hcoord_of : ∀ (u : X) (hu : u ∈ c.val),
        coord (compOf u) ⟨u, mem_connectedComponent⟩ = e ⟨u, hu⟩ := fun u hu ↦ by
      have hcu : compOf u = c :=
        CompIdx.ext (connectedComponent_eq (show u ∈ connectedComponent x from hu)).symm
      exact (hcast (compOf u) c hcu ⟨u, mem_connectedComponent⟩ ⟨u, hu⟩ rfl).trans
        (hcoord_eq ⟨u, hu⟩)
    have hVconn : OrdConnected V := by
      refine ⟨fun y₁ hy₁ y₂ hy₂ z hz ↦ ?_⟩
      rcases hy₁ with ⟨w₁, hw₁, rfl⟩
      rcases hy₂ with ⟨w₂, hw₂, rfl⟩
      have hcw₁ : compOf w₁.val = c :=
        CompIdx.ext
          (connectedComponent_eq (show w₁.val ∈ connectedComponent x from w₁.property)).symm
      have hcw₂ : compOf w₂.val = c :=
        CompIdx.ext
          (connectedComponent_eq (show w₂.val ∈ connectedComponent x from w₂.property)).symm
      have hle1 : toLex (compOf w₁.val, coord (compOf w₁.val) ⟨w₁.val, mem_connectedComponent⟩) ≤
          toLex (compOf z, coord (compOf z) ⟨z, mem_connectedComponent⟩) := hz.1
      have hle2 : toLex (compOf z, coord (compOf z) ⟨z, mem_connectedComponent⟩) ≤
          toLex (compOf w₂.val, coord (compOf w₂.val) ⟨w₂.val, mem_connectedComponent⟩) := hz.2
      have hcz_ge : c ≤ compOf z := hcw₁ ▸ (Prod.Lex.toLex_le_toLex'.mp hle1).1
      have hcz_le : compOf z ≤ c := hcw₂ ▸ (Prod.Lex.toLex_le_toLex'.mp hle2).1
      have hcz : compOf z = c := le_antisymm hcz_le hcz_ge
      have hzC : z ∈ c.val := by
        have heq : connectedComponent z = connectedComponent x := congrArg CompIdx.val hcz
        change z ∈ connectedComponent x
        rw [← heq]
        exact mem_connectedComponent
      rw [hcoord_of w₁.val w₁.property, hcoord_of z hzC] at hle1
      rw [hcw₁, hcz] at hle1
      have hr1 : e w₁ ≤ e ⟨z, hzC⟩ := (Prod.Lex.toLex_le_toLex'.mp hle1).2 rfl
      rw [hcoord_of z hzC, hcoord_of w₂.val w₂.property] at hle2
      rw [hcz, hcw₂] at hle2
      have hr2 : e ⟨z, hzC⟩ ≤ e w₂ := (Prod.Lex.toLex_le_toLex'.mp hle2).2 rfl
      exact ⟨⟨z, hzC⟩, ordConnected_Ioo.out hw₁ hw₂ ⟨hr1, hr2⟩, rfl⟩
    exact ⟨V, hVo.mem_nhds hxV, hVconn, hVU⟩
  · have hss : Subsingleton c.val := (hcomp_prop c).resolve_right hR
    have hsing : connectedComponent x = {x} := by
      ext y
      simp only [mem_singleton_iff]
      refine ⟨fun hy ↦ ?_, fun hy ↦ hy ▸ mem_connectedComponent⟩
      exact congrArg Subtype.val (hss.elim ⟨y, hy⟩ ⟨x, mem_connectedComponent⟩)
    have hxo : IsOpen ({x} : Set X) :=
      hsing ▸ (isOpen_connectedComponent : IsOpen (connectedComponent x))
    exact ⟨{x}, hxo.mem_nhds rfl, ordConnected_singleton,
      singleton_subset_iff.mpr (mem_of_mem_nhds hU)⟩

/-- Every CW-complex of covering dimension at most one with open homeomorphism orbits and finite
fundamental group at every basepoint is a generalized ordered space. -/
theorem generalizedOrderedSpace_of_cw_dimAtMostOne_finitePi1_openOrbits
    {X : Type u} [TopologicalSpace X]
    [hCW : CWComplexSpace X] [DimAtMostOneSpace X] [FiniteFundamentalGroupSpace X]
    [OpenOrbitsSpace X] :
    GeneralizedOrderedSpace X := by
  have : T2Space X := hCW.t2
  have : LocallyConnectedSpace X := CWComplexes.cw_locallyConnected
  exact generalizedOrderedSpace_of_components
    fun x ↦ connectedComponent_subsingleton_or_homeomorph_real x

/-! ### 6. CW-complex with countable dispersion set, countable homeo group, HFPP ⇒ subsingleton -/

private theorem not_countable_unitInterval : ¬Countable unitInterval := by
  intro hc
  have hle : Cardinal.mk unitInterval ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hc
  rw [Cardinal.mk_unitInterval] at hle
  exact absurd Cardinal.aleph0_lt_continuum (not_lt.2 hle)

/-- Every CW-complex with a countable dispersion set, a countable homeomorphism group, and the
homeomorphism fixed-point property is a subsingleton (and hence has cardinality at most `3`). -/
theorem subsingleton_of_cw_countableDispersionSet_countableHomeoGroup_hfpp
    {X : Type u} [TopologicalSpace X]
    [hCW : CWComplexSpace X] [hCD : HasCountableDispersionSet X]
    [hCH : CountableHomeomorphismGroup X] [HomeomorphismFixedPointProperty X] :
    Subsingleton X := by
  have : T2Space X := hCW.t2
  obtain ⟨hCW'⟩ := hCW.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW'
  have hno_ge2 : ∀ m : ℕ, 1 < m → IsEmpty (hCW'.cell m) := by
    intro m hm
    refine ⟨fun i ↦ ?_⟩
    obtain ⟨D, hDc, hDtd⟩ := hCD.exists_set
    let v : unitInterval × unitInterval → Fin m → ℝ := fun p k ↦
      if k.val = 0 then (p.1 : ℝ) / 2
      else if k.val = 1 then (p.2 : ℝ) / 2
      else 0
    have hv_ball : ∀ p : unitInterval × unitInterval, v p ∈ Metric.ball (0 : Fin m → ℝ) 1 := by
      intro p
      rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
      intro k
      dsimp only [v]
      by_cases hk0 : k.val = 0
      · rw [ite_eq_left hk0, Real.norm_eq_abs, abs_lt]
        constructor <;> linarith [p.1.property.1, p.1.property.2]
      · by_cases hk1 : k.val = 1
        · rw [ite_eq_right hk0, ite_eq_left hk1, Real.norm_eq_abs, abs_lt]
          constructor <;> linarith [p.2.property.1, p.2.property.2]
        · rw [ite_eq_right hk0, ite_eq_right hk1, norm_zero]
          exact zero_lt_one
    have hv_cont : Continuous v := by
      refine continuous_pi fun k ↦ ?_
      dsimp only [v]
      by_cases hk0 : k.val = 0
      · simp only [ite_eq_left hk0]
        exact (continuous_subtypeVal.comp continuous_fst).div_const 2
      · by_cases hk1 : k.val = 1
        · simp only [ite_eq_right hk0, ite_eq_left hk1]
          exact (continuous_subtypeVal.comp continuous_snd).div_const 2
        · simp only [ite_eq_right hk0, ite_eq_right hk1]
          exact continuous_const
    let f : unitInterval × unitInterval → X := fun p ↦ hCW'.map m i (v p)
    have hf_cont : Continuous f :=
      (hCW'.continuousOn m i).comp_continuous hv_cont fun p ↦
        Metric.ball_subset_closedBall (hv_ball p)
    have hf_inj : Function.Injective f := by
      intro p₁ p₂ hEq
      have hvEq : v p₁ = v p₂ :=
        (hCW'.map m i).injOn (hCW'.source_eq m i ▸ hv_ball p₁)
          (hCW'.source_eq m i ▸ hv_ball p₂) hEq
      have h0 : (p₁.1 : ℝ) = (p₂.1 : ℝ) := by
        have h := congrFun hvEq ⟨0, by omega⟩
        simp only [v, ite_eq_left rfl] at h
        linarith
      have h1 : (p₁.2 : ℝ) = (p₂.2 : ℝ) := by
        let k1 : Fin m := ⟨1, by omega⟩
        have hk10 : k1.val ≠ 0 := Nat.one_ne_zero
        have hk11 : k1.val = 1 := rfl
        have hv1 : ∀ p : unitInterval × unitInterval, v p k1 = (p.2 : ℝ) / 2 := by
          intro p
          dsimp only [v]
          rw [ite_eq_right hk10, ite_eq_left hk11]
        have h := congrFun hvEq k1
        rw [hv1 p₁, hv1 p₂] at h
        linarith
      exact Prod.ext (Subtype.ext h0) (Subtype.ext h1)
    have hhit : ∀ s : unitInterval, ∃ t : unitInterval, f (s, t) ∈ D := by
      intro s
      by_contra hnot
      have hs : ∀ t : unitInterval, f (s, t) ∈ Dᶜ := fun t ht ↦ hnot ⟨t, ht⟩
      have hpre : IsPreconnected (Set.range fun t : unitInterval ↦ f (s, t)) :=
        isPreconnected_range (hf_cont.comp (continuous_const.prodMk continuous_id))
      have h01 := hDtd _ (Set.range_subset_iff.2 hs) hpre
        (Set.mem_range_self (0 : unitInterval)) (Set.mem_range_self (1 : unitInterval))
      exact zero_ne_one (congrArg Prod.snd (hf_inj h01))
    choose t ht using hhit
    have : Countable D := hDc.to_subtype
    have hc : Countable unitInterval :=
      Function.Injective.countable (f := fun s : unitInterval ↦ (⟨f (s, t s), ht s⟩ : D))
        fun s₁ s₂ h' ↦ congrArg Prod.fst (hf_inj (congrArg Subtype.val h'))
    exact not_countable_unitInterval hc
  have hno_1 : IsEmpty (hCW'.cell 1) := by
    refine ⟨fun i ↦ ?_⟩
    obtain ⟨hopen, ⟨e⟩⟩ := CWComplexes.cw_openCell_isOpen_of_maxDim hno_ge2 i
    let a : unitInterval → Fin 1 → ℝ := fun t _ ↦ (t : ℝ) / 4
    have ha_norm : ∀ t : unitInterval, ‖a t‖ ≤ (1 / 2 : ℝ) / 2 := by
      intro t
      rw [pi_norm_le_iff_of_nonneg (by norm_num)]
      intro _
      dsimp only [a]
      rw [Real.norm_eq_abs, abs_le]
      constructor <;> linarith [t.property.1, t.property.2]
    have ha_mem : ∀ t : unitInterval, a t ∈ Metric.ball (0 : Fin 1 → ℝ) 1 := by
      intro t
      rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
      intro _
      dsimp only [a]
      rw [Real.norm_eq_abs, abs_lt]
      constructor <;> linarith [t.property.1, t.property.2]
    let ψ : unitInterval → (Fin 1 → ℝ) ≃ₜ (Fin 1 → ℝ) := fun t ↦
      CWComplexes.euclideanBallShift (a t) (r := 1 / 2) (by norm_num) (ha_norm t)
    let H : unitInterval → (X ≃ₜ X) := fun t ↦
      CWComplexes.extendBallHomeo hopen e (ψ t) (r := 1 / 2) (by norm_num)
        (fun v hv ↦ CWComplexes.euclideanBallShift_eq_self (a t) (by norm_num) (ha_norm t) hv)
    let p₀ : Metric.ball (0 : Fin 1 → ℝ) 1 := ⟨0, Metric.mem_ball_self zero_lt_one⟩
    have hH_apply : ∀ t : unitInterval, H t (e p₀).val = (e ⟨a t, ha_mem t⟩).val := by
      intro t
      have hψ0 : ψ t p₀.val = a t :=
        CWComplexes.euclideanBallShift_zero (a t) (by norm_num) (ha_norm t)
      have h1 := CWComplexes.extendBallHomeo_apply_of_mem hopen e (ψ t)
        (r := 1 / 2) (by norm_num)
        (fun v hv ↦ CWComplexes.euclideanBallShift_eq_self (a t) (by norm_num) (ha_norm t) hv)
        p₀ (hψ0.symm ▸ ha_mem t)
      dsimp only [H]
      rw [h1]
      congr 1
      apply congrArg e
      exact Subtype.ext hψ0
    have hH_inj : Function.Injective H := by
      intro t₁ t₂ hEq
      have hp : H t₁ (e p₀).val = H t₂ (e p₀).val :=
        congrArg (fun k : X ≃ₜ X ↦ k (e p₀).val) hEq
      rw [hH_apply t₁, hH_apply t₂] at hp
      have haEq : a t₁ = a t₂ := congrArg Subtype.val (e.injective (Subtype.ext hp))
      have hval : (t₁ : ℝ) / 4 = (t₂ : ℝ) / 4 := congrFun haEq (0 : Fin 1)
      exact Subtype.ext (by linarith)
    have : Countable (X ≃ₜ X) := hCH.out
    exact not_countable_unitInterval (Function.Injective.countable hH_inj)
  have : DiscreteTopology X := by
    rw [discreteTopology_iff_forall_isClosed]
    intro A
    refine hCW'.closed' A (Set.subset_univ _) fun m i ↦ ?_
    rcases m with _ | _ | m
    · have hsub : (A ∩ CWComplexes.cwClosedCell 0 i).Subsingleton := by
        dsimp only [CWComplexes.cwClosedCell]
        rw [Topology.RelCWComplex.closedCell_zero_eq_singleton]
        exact Set.subsingleton_singleton.anti Set.inter_subset_right
      exact hsub.finite.isClosed
    · exact hno_1.elim i
    · exact (hno_ge2 (m + 2) (by omega)).elim i
  exact HomeoGroups.discrete_hfpp_subsingleton

/-! ### 7. Connected, strongly 2-homogeneous CW-complex with countable `π`-character ⇒ manifold -/

set_option linter.longDeclaration false in
/-- Every connected, strongly 2-homogeneous CW-complex with countable `π`-character is a
topological manifold (possibly with boundary). -/
theorem manifold_of_connected_stronglyTwoHomogeneous_cw_countablePiCharacter
    {X : Type u} [TopologicalSpace X]
    [ConnectedSpace X] [hPi : CountablePiCharacter X] [hCW : CWComplexSpace X]
    [h2Hom : StronglyTwoHomogeneousSpace X] :
    LocalModels.Manifold true X := by
  have : T2Space X := hCW.t2
  obtain ⟨cw⟩ := hCW.cw
  let : Topology.CWComplex (Set.univ : Set X) := cw
  let skel : ℕ → Set X := fun N ↦
    ⋃ (m : ℕ) (_ : m ≤ N) (i : cw.cell m), CWComplexes.cwOpenCell m i
  have hskel_mono : ∀ {a b : ℕ}, a ≤ b → skel a ⊆ skel b := by
    intro a b hab x hx
    simp only [skel, Set.mem_iUnion, exists_prop] at hx ⊢
    obtain ⟨m, hma, i, hxi⟩ := hx
    exact ⟨m, hma.trans hab, i, hxi⟩
  have hclosed_sub_skel : ∀ (n : ℕ) (i : cw.cell n),
      CWComplexes.cwClosedCell n i ⊆ skel n := by
    intro n i x hx
    dsimp only [CWComplexes.cwClosedCell] at hx
    rw [← Topology.RelCWComplex.cellFrontier_union_openCell_eq_closedCell] at hx
    simp only [skel, Set.mem_iUnion, exists_prop]
    rcases hx with hfr | hop
    · obtain ⟨J, hJ⟩ := Topology.CWComplex.cellFrontier_subset_finite_openCell
        (C := (Set.univ : Set X)) n i
      have hm := hJ hfr
      simp only [Set.mem_iUnion, exists_prop] at hm
      obtain ⟨m, hmn, j, _, hxj⟩ := hm
      exact ⟨m, Nat.le_of_lt hmn, j, hxj⟩
    · exact ⟨n, le_rfl, i, hop⟩
  have hex_open_in_skel : ∃ (N : ℕ) (U : Set X), IsOpen U ∧ U.Nonempty ∧ U ⊆ skel N := by
    by_contra hno
    obtain ⟨p₀⟩ := (inferInstance : Nonempty X)
    have hp₀_mem : p₀ ∈ ⋃ (n : ℕ) (i : cw.cell n), CWComplexes.cwOpenCell n i := by
      have hcov : (⋃ (n : ℕ) (i : cw.cell n), CWComplexes.cwOpenCell n i) = Set.univ :=
        Topology.CWComplex.iUnion_openCell_eq_complex (C := (Set.univ : Set X))
      rw [hcov]
      trivial
    simp only [Set.mem_iUnion] at hp₀_mem
    obtain ⟨d₀, i₀, hp₀_cell⟩ := hp₀_mem
    have hp₀_skel : p₀ ∈ skel d₀ := by
      simp only [skel, Set.mem_iUnion, exists_prop]
      exact ⟨d₀, le_rfl, i₀, hp₀_cell⟩
    obtain ⟨B, ⟨hBo, hBnhds⟩, hBcnt⟩ := hPi.out p₀
    have hBne : B.Nonempty := by
      obtain ⟨V, hVB, _⟩ := hBnhds Set.univ isOpen_univ (Set.mem_univ p₀)
      exact ⟨V, hVB⟩
    obtain ⟨U_seq, hU_eq⟩ := hBcnt.exists_eq_range hBne
    have hex_pt : ∀ k : ℕ, ∃ y, y ∈ U_seq k ∧ y ∉ skel (max d₀ k) := by
      intro k
      have hkB : U_seq k ∈ B := by
        rw [hU_eq]
        exact Set.mem_range_self k
      have hk_not : ¬(U_seq k ⊆ skel (max d₀ k)) :=
        fun hsub ↦ hno ⟨max d₀ k, U_seq k, (hBo _ hkB).1, (hBo _ hkB).2, hsub⟩
      exact Set.not_subset.mp hk_not
    choose y hy_mem hy_not using hex_pt
    let F : Set X := Set.range y
    have hp₀_notF : p₀ ∉ F := by
      rintro ⟨k, hk⟩
      exact hy_not k (by rw [hk]; exact hskel_mono (le_max_left d₀ k) hp₀_skel)
    have hF_closed : IsClosed F := by
      refine cw.closed' F (Set.subset_univ _) fun m j ↦ ?_
      have hsub : F ∩ CWComplexes.cwClosedCell m j ⊆ y '' {k : ℕ | k < m} := by
        rintro x ⟨⟨k, rfl⟩, hxcl⟩
        have hxsk : y k ∈ skel m := hclosed_sub_skel m j hxcl
        have hkm : k < m := by
          by_contra hmk
          have hle : m ≤ k := Nat.le_of_not_lt hmk
          exact hy_not k (hskel_mono (hle.trans (le_max_right d₀ k)) hxsk)
        exact ⟨k, hkm, rfl⟩
      have hfin : (F ∩ CWComplexes.cwClosedCell m j).Finite :=
        ((Set.finite_lt_nat m).image y).subset hsub
      exact hfin.isClosed
    obtain ⟨V, hVB, hVF⟩ := hBnhds Fᶜ hF_closed.isOpen_compl hp₀_notF
    rw [hU_eq] at hVB
    obtain ⟨k, rfl⟩ := hVB
    exact hVF (hy_mem k) (Set.mem_range_self k)
  obtain ⟨N, U, hUo, hUne, hUsub⟩ := hex_open_in_skel
  classical
  let dims : Finset ℕ := (Finset.range (N + 1)).filter fun m ↦
    ∃ i : cw.cell m, (U ∩ CWComplexes.cwOpenCell m i).Nonempty
  have hdims_ne : dims.Nonempty := by
    obtain ⟨u₀, hu₀⟩ := hUne
    have hu₀_sk := hUsub hu₀
    simp only [skel, Set.mem_iUnion, exists_prop] at hu₀_sk
    obtain ⟨m, hmN, i, hu₀_cell⟩ := hu₀_sk
    exact ⟨m, Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hmN), ⟨i, u₀, hu₀, hu₀_cell⟩⟩⟩
  let M : ℕ := dims.max' hdims_ne
  have hM_mem : M ∈ dims := Finset.max'_mem dims hdims_ne
  obtain ⟨i, hWne⟩ := (Finset.mem_filter.mp hM_mem).2
  let W : Set X := U ∩ CWComplexes.cwOpenCell M i
  have hU_disj_gt : ∀ (m : ℕ), M < m → ∀ (j : cw.cell m),
      Disjoint U (CWComplexes.cwOpenCell m j) := by
    intro m hm j
    rw [Set.disjoint_left]
    intro x hxU hxm
    by_cases hmN : m ≤ N
    · have hm_mem : m ∈ dims :=
        Finset.mem_filter.mpr
          ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hmN), ⟨j, x, hxU, hxm⟩⟩
      exact absurd (Finset.le_max' dims m hm_mem) (not_le.mpr hm)
    · have hxsk := hUsub hxU
      simp only [skel, Set.mem_iUnion, exists_prop] at hxsk
      obtain ⟨k, hkN, l, hxk⟩ := hxsk
      have hne : (⟨k, l⟩ : Σ r, cw.cell r) ≠ ⟨m, j⟩ := fun h ↦ by
        have := (Sigma.mk.inj_iff.mp h).1
        omega
      exact Set.disjoint_left.mp
        (cw.pairwiseDisjoint' (Set.mem_univ ⟨k, l⟩) (Set.mem_univ ⟨m, j⟩) hne) hxk hxm
  have hWo : IsOpen W := by
    rw [CWComplexes.cw_isOpen_iff_preimage_closedBall]
    intro m j
    by_cases hEq : (⟨m, j⟩ : Σ k, cw.cell k) = ⟨M, i⟩
    · rcases Sigma.mk.inj_iff.mp hEq with ⟨rfl, hij⟩
      have hij' : j = i := eq_of_heq hij
      rw [hij']
      have hpre_U : IsOpen
          ((fun v : Metric.closedBall (0 : Fin M → ℝ) 1 ↦ cw.map M i v.val) ⁻¹' U) :=
        hUo.preimage (cw.continuousOn M i).domRestrict
      have hpre_open : (fun v : Metric.closedBall (0 : Fin M → ℝ) 1 ↦ cw.map M i v.val) ⁻¹'
          CWComplexes.cwOpenCell M i =
          (Subtype.val : Metric.closedBall (0 : Fin M → ℝ) 1 → Fin M → ℝ) ⁻¹'
            Metric.ball 0 1 := by
        ext ⟨v, hv⟩
        simp only [Set.mem_preimage]
        constructor
        · intro hmem
          by_contra hvball
          have hvsph : v ∈ Metric.sphere (0 : Fin M → ℝ) 1 := by
            rw [Metric.mem_closedBall] at hv
            rw [Metric.mem_ball, not_lt] at hvball
            exact Metric.mem_sphere.mpr (le_antisymm hv hvball)
          have hfr : cw.map M i v ∈ Topology.RelCWComplex.cellFrontier
              (C := (Set.univ : Set X)) M i :=
            ⟨v, hvsph, rfl⟩
          obtain ⟨J, hJ⟩ := Topology.CWComplex.cellFrontier_subset_finite_openCell
            (C := (Set.univ : Set X)) M i
          have hm := hJ hfr
          simp only [Set.mem_iUnion, exists_prop] at hm
          obtain ⟨k, hkM, l, _, hkl⟩ := hm
          have hne' : (⟨k, l⟩ : Σ r, cw.cell r) ≠ ⟨M, i⟩ := fun h ↦ by
            have := (Sigma.mk.inj_iff.mp h).1
            omega
          exact Set.disjoint_left.mp
            (cw.pairwiseDisjoint' (Set.mem_univ ⟨k, l⟩) (Set.mem_univ ⟨M, i⟩) hne') hkl hmem
        · intro hvball
          exact ⟨v, hvball, rfl⟩
      have hpre_W : (fun v : Metric.closedBall (0 : Fin M → ℝ) 1 ↦ cw.map M i v.val) ⁻¹' W =
          ((fun v : Metric.closedBall (0 : Fin M → ℝ) 1 ↦ cw.map M i v.val) ⁻¹' U) ∩
          ((fun v : Metric.closedBall (0 : Fin M → ℝ) 1 ↦ cw.map M i v.val) ⁻¹'
            CWComplexes.cwOpenCell M i) := by
        simp only [W, Set.preimage_inter]
      rw [hpre_W, hpre_open]
      exact hpre_U.inter (Metric.isOpen_ball.preimage continuous_subtypeVal)
    · have hdisj : Disjoint (CWComplexes.cwClosedCell m j) W := by
        by_cases hmM : M < m
        · have hsub : CWComplexes.cwOpenCell m j ⊆ Uᶜ :=
            fun x hxO hxU ↦ Set.disjoint_left.mp (hU_disj_gt m hmM j) hxU hxO
          have hcl : closure (CWComplexes.cwOpenCell m j) ⊆ Uᶜ :=
            closure_minimal hsub hUo.isClosed_compl
          have hcl_eq : closure (CWComplexes.cwOpenCell m j) = CWComplexes.cwClosedCell m j :=
            Topology.RelCWComplex.closure_openCell_eq_closedCell
          rw [hcl_eq] at hcl
          exact Set.disjoint_left.mpr fun x hxcl hxW ↦ hcl hxcl hxW.1
        · have hdisj_cell :
              Disjoint (CWComplexes.cwClosedCell m j) (CWComplexes.cwOpenCell M i) := by
            dsimp only [CWComplexes.cwClosedCell, CWComplexes.cwOpenCell]
            rw [← Topology.RelCWComplex.cellFrontier_union_openCell_eq_closedCell,
              Set.disjoint_union_left]
            refine ⟨?_, ?_⟩
            · rw [Set.disjoint_left]
              intro x hxfr hxop
              obtain ⟨J, hJ⟩ := Topology.CWComplex.cellFrontier_subset_finite_openCell
                (C := (Set.univ : Set X)) m j
              have hm := hJ hxfr
              simp only [Set.mem_iUnion, exists_prop] at hm
              obtain ⟨k, hkm, l, _, hxl⟩ := hm
              have hne' : (⟨k, l⟩ : Σ r, cw.cell r) ≠ ⟨M, i⟩ := fun h ↦ by
                have := (Sigma.mk.inj_iff.mp h).1
                omega
              exact Set.disjoint_left.mp
                (cw.pairwiseDisjoint' (Set.mem_univ ⟨k, l⟩) (Set.mem_univ ⟨M, i⟩) hne') hxl hxop
            · exact cw.pairwiseDisjoint' (Set.mem_univ ⟨m, j⟩) (Set.mem_univ ⟨M, i⟩) hEq
          exact Set.disjoint_left.mpr fun x hxcl hxW ↦ Set.disjoint_left.mp hdisj_cell hxcl hxW.2
      have hpre : (fun v : Metric.closedBall (0 : Fin m → ℝ) 1 ↦ cw.map m j v.val) ⁻¹' W = ∅ := by
        ext ⟨v, hv⟩
        simp only [Set.mem_preimage, Set.mem_empty_iff_false, iff_false]
        exact Set.disjoint_left.mp hdisj ⟨v, hv, rfl⟩
      rw [hpre]
      exact isOpen_empty
  have hsrc : (cw.map M i).source = Metric.ball 0 1 := cw.source_eq M i
  have htgt : (cw.map M i).target = CWComplexes.cwOpenCell M i := by
    change (cw.map M i).target = cw.map M i '' Metric.ball 0 1
    rw [← hsrc, PartialEquiv.image_source_eq_target]
  let e : Metric.ball (0 : Fin M → ℝ) 1 ≃ₜ CWComplexes.cwOpenCell M i :=
    { toFun := fun v ↦ ⟨cw.map M i v.val, ⟨v.val, v.property, rfl⟩⟩
      invFun := fun x ↦ ⟨(cw.map M i).symm x.val, by
        rw [← hsrc]
        have hx : x.val ∈ (cw.map M i).target := by rw [htgt]; exact x.property
        exact (cw.map M i).map_target hx⟩
      left_inv := fun v ↦ Subtype.ext ((cw.map M i).left_inv (by rw [hsrc]; exact v.property))
      right_inv := fun x ↦ Subtype.ext ((cw.map M i).right_inv (by rw [htgt]; exact x.property))
      continuous_toFun :=
        ((cw.continuousOn M i).mono Metric.ball_subset_closedBall).domRestrict.subtype_mk
          (fun v ↦ ⟨v.val, v.property, rfl⟩)
      continuous_invFun :=
        ((cw.continuousOn_symm M i).mono htgt.symm.subset).domRestrict.subtype_mk
          (fun x ↦ by
            rw [← hsrc]
            have hx : x.val ∈ (cw.map M i).target := by rw [htgt]; exact x.property
            exact (cw.map M i).map_target hx) }
  obtain ⟨p, hpW⟩ := hWne
  have hWsub : W ⊆ CWComplexes.cwOpenCell M i := Set.inter_subset_right
  let q : CWComplexes.cwOpenCell M i := ⟨p, hWsub hpW⟩
  let z : Metric.ball (0 : Fin M → ℝ) 1 := e.symm q
  have hz : LocalModels.At z (Fin M → ℝ) :=
    LocalModels.At.pull Metric.isOpen_ball.isOpenEmbedding_subtypeVal
      (LocalModels.self z.val)
  have hq : LocalModels.At q (Fin M → ℝ) := by
    have h := hz.map e
    rwa [show e z = q from e.apply_symm_apply q] at h
  have hincl : Topology.IsOpenEmbedding (Set.inclusion hWsub) :=
    Topology.IsOpenEmbedding.inclusion hWsub (hWo.preimage continuous_subtypeVal)
  let pw : W := ⟨p, hpW⟩
  have hpw : LocalModels.At pw (Fin M → ℝ) :=
    LocalModels.At.pull (x := pw) hincl hq
  have hp : LocalModels.At p (Fin M → ℝ) :=
    hpw.push hWo.isOpenEmbedding_subtypeVal
  have hfixed : LocalModels.Fixed false X := by
    refine ⟨M, fun x ↦ ?_⟩
    by_cases hpx : p = x
    · rw [← hpx]
      exact hp
    · obtain ⟨g, hg, _⟩ := h2Hom.out p x x p hpx (Ne.symm hpx)
      rw [← hg]
      exact hp.map g
  have hfixed_b : LocalModels.Fixed true X := hfixed.withBoundary
  have : LocallyCompactSpace X := hfixed_b.variable.locally_compact
  obtain ⟨hcm, hsep⟩ := CWComplexes.cw_connected_locallyCompact_polish (X := X)
  have : IsCompletelyMetrizableSpace X := hcm
  have : SeparableSpace X := hsep
  have : PolishSpace X := inferInstance
  exact ⟨hfixed_b, hCW.t2, inferInstance⟩

/-! ### 8. Strongly Choquet, SLH, countable dispersion set, USL ⇒ closed retracts -/

/-- Every strongly Choquet, strongly locally homogeneous space with a countable dispersion set and
unique sequential limits has closed retracts. -/
theorem closedRetracts_of_stronglyChoquet_slh_countableDispersionSet_usl
    {X : Type u} [TopologicalSpace X]
    [StronglyChoquetSpace X] [StronglyLocallyHomogeneousSpace X]
    [hDisp : HasCountableDispersionSet X] [UniqueSequentialLimitsSpace X] :
    ClosedRetracts X := by
  by_contra hnotCR
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  have : BaireSpace X := StronglyChoquetSpace.baire
  have hnotT2 : ¬ T2Space X := fun _ ↦ hnotCR closedRetracts_of_t2
  have hnotPair : ∃ x y : X, x ≠ y ∧ ¬ Disjoint (𝓝 x) (𝓝 y) := by
    by_contra h
    exact hnotT2 (t2Space_iff_disjoint_nhds.mpr fun x y hxy ↦
      Classical.byContradiction fun hr ↦ h ⟨x, y, hxy, hr⟩)
  obtain ⟨x, y, hxy, hr⟩ := hnotPair
  have hd : ¬ Inseparable x y := fun h ↦ hxy (inseparable_iff_eq.mp h)
  obtain ⟨he, hc, hi⟩ := StrongLocalSeparation.component hr hd
  set C : Set X := connectedComponent x
  have hxC : x ∈ C := mem_connectedComponent
  have hyC : y ∈ C := by
    rw [← he]
    exact hr
  have hdense_avoid : ∀ s : X, Dense ({s}ᶜ ∪ Cᶜ : Set X) := by
    intro s
    rw [dense_iff_inter_open]
    rintro U hU ⟨u, huU⟩
    by_cases huC : u ∈ C
    · have hp : ∃ p ∈ C, p ≠ s := by
        by_cases hxs : x = s
        · exact ⟨y, hyC, fun hys ↦ hxy (hxs.trans hys.symm)⟩
        · exact ⟨x, hxC, hxs⟩
      obtain ⟨p, hpC, hps⟩ := hp
      obtain ⟨w, _, hwU, hws⟩ := hi U {s}ᶜ hU (isClosed_singleton (x := s)).isOpen_compl
        ⟨u, huC, huU⟩ ⟨p, hpC, fun h ↦ hps (mem_singleton_iff.mp h)⟩
      exact ⟨w, hwU, Or.inl hws⟩
    · exact ⟨u, huU, Or.inr huC⟩
  have hmeet : ∀ (S : Set X), S.Countable → ∀ (W : Set X), IsOpen W → (C ∩ W).Nonempty →
      ((C ∩ W) \ S).Nonempty := by
    intro S hSc W hW hCW
    have hD : Dense (⋂ s ∈ S, ({s}ᶜ ∪ Cᶜ : Set X)) :=
      dense_biInter_of_isOpen (f := fun s ↦ ({s}ᶜ ∪ Cᶜ : Set X))
        (fun s _ ↦ (isClosed_singleton (x := s)).isOpen_compl.union hc.isClosed.isOpen_compl)
        hSc
        (fun s _ ↦ hdense_avoid s)
    obtain ⟨w, ⟨hwC, hwW⟩, hwI⟩ := hD.inter_open_nonempty (C ∩ W) (hc.isOpen.inter hW) hCW
    refine ⟨w, ⟨hwC, hwW⟩, fun hwS ↦ ?_⟩
    have hws : w ∈ ({w}ᶜ ∪ Cᶜ : Set X) := mem_iInter₂.mp hwI w hwS
    rcases hws with hne | hnotC
    · exact hne (mem_singleton w)
    · exact hnotC hwC
  obtain ⟨D, hDc, hDt⟩ := hDisp.exists_set
  have hpreirr : IsPreirreducible (C \ D) := by
    rintro U V hU hV ⟨u, ⟨huC, _⟩, huU⟩ ⟨v, ⟨hvC, _⟩, hvV⟩
    have hUV : (C ∩ (U ∩ V)).Nonempty := hi U V hU hV ⟨u, huC, huU⟩ ⟨v, hvC, hvV⟩
    obtain ⟨w, ⟨hwC, hwU, hwV⟩, hwD⟩ := hmeet D hDc (U ∩ V) (hU.inter hV) hUV
    exact ⟨w, ⟨hwC, hwD⟩, hwU, hwV⟩
  have hsub : (C \ D).Subsingleton := hDt (C \ D) (fun _ h ↦ h.2) hpreirr.isPreconnected
  obtain ⟨a, ⟨haC, _⟩, haD⟩ := hmeet D hDc univ isOpen_univ ⟨x, hxC, trivial⟩
  obtain ⟨b, ⟨hbC, _⟩, hbAD⟩ := hmeet (insert a D) (hDc.insert a) univ isOpen_univ ⟨x, hxC, trivial⟩
  have hbD : b ∉ D := fun h ↦ hbAD (mem_insert_of_mem a h)
  have hba : b ≠ a := fun h ↦ hbAD (mem_insert_iff.mpr (Or.inl h))
  exact hba (hsub ⟨hbC, hbD⟩ ⟨haC, haD⟩)

/-! ### 9. Anticompact, `T₀`, SLH, countable `π`-character ⇒ closed retracts -/

/-- Every anticompact, `T₀`, strongly locally homogeneous space with countable `π`-character has
closed retracts. -/
theorem closedRetracts_of_anticompact_t0_slh_countablePiCharacter
    {X : Type u} [TopologicalSpace X]
    [hAnti : AnticompactSpace X] [T0Space X]
    [hSLH : StronglyLocallyHomogeneousSpace X] [hPi : CountablePiCharacter X] :
    ClosedRetracts X := by
  by_contra hNotCR
  classical
  have hspec : ∀ x y : X, SpecLE x y → x = y := by
    intro x y hxy
    obtain ⟨U, hUo, hxU, _, hmove⟩ :=
      hSLH.out x univ isOpen_univ (mem_univ x)
    have hyU : y ∈ U := specLE_iff_forall_isOpen.1 hxy U hUo hxU
    obtain ⟨e, hex, _⟩ := hmove x hxU y hyU
    let S : Set X := saturation ({x} : Set X)
    let T : Set X := saturation ({y} : Set X)
    have hSfin : S.Finite :=
      hAnti.finite_of_isCompact S (isCompact_saturation_singleton x)
    have himg : e '' S = T := by
      dsimp only [S, T]
      rw [Homeomorph.image_saturation, image_singleton, hex]
    have hTS : T ⊆ S := by
      intro z hz
      have hyz : SpecLE y z := by
        dsimp only [T] at hz
        rwa [saturation_singleton_eq] at hz
      dsimp only [S]
      rw [saturation_singleton_eq]
      exact hxy.trans hyz
    have : Finite S := hSfin.to_subtype
    let f : S → S := fun a ↦ ⟨e a.val, hTS (himg ▸ mem_image_of_mem e a.property)⟩
    have hfinj : Function.Injective f := fun a b hab ↦
      Subtype.ext (e.injective (congrArg Subtype.val hab))
    have hfsurj : Function.Surjective f := Finite.surjective_of_injective hfinj
    obtain ⟨a, ha⟩ := hfsurj ⟨x, mem_saturation_singleton x⟩
    have hax : e a.val = x := congrArg Subtype.val ha
    have hxT : x ∈ T := himg ▸ ⟨a.val, a.property, hax⟩
    have hyx : SpecLE y x := by
      dsimp only [T] at hxT
      rwa [saturation_singleton_eq] at hxT
    exact hxy.antisymm hyx
  have : T1Space X := by
    refine ⟨fun y ↦ ?_⟩
    have hcl : closure ({y} : Set X) = {y} :=
      Subset.antisymm (fun x hx ↦ mem_singleton_iff.2 (hspec x y hx)) subset_closure
    exact hcl ▸ isClosed_closure
  have hex : ∃ x y : X, x ≠ y ∧ ¬Disjoint (𝓝 x) (𝓝 y) :=
    Classical.byContradiction fun h ↦ by
      apply hNotCR
      have : T2Space X := t2Space_iff_disjoint_nhds.mpr fun x y hxy ↦
        Classical.byContradiction fun hr ↦ h ⟨x, y, hxy, hr⟩
      exact closedRetracts_of_t2
  obtain ⟨x, y, hxy, hr⟩ := hex
  obtain ⟨he, hc, hi⟩ :=
    StrongLocalSeparation.component hr (fun h ↦ hxy (inseparable_iff_eq.mp h))
  let C : Set X := connectedComponent x
  have hCo : IsOpen C := hc.isOpen
  have hCi : IsPreirreducible C := hi
  have hxC : x ∈ C := mem_connectedComponent
  have hyC : y ∈ C := by
    change y ∈ connectedComponent x
    rw [← he]
    exact hr
  have hinf : ∀ {U : Set X}, IsOpen U → U ⊆ C → U.Nonempty → U.Infinite := by
    intro U hUo hUC ⟨u, huU⟩ hUfin
    have hcl : IsClosed (U \ {u}) := (hUfin.subset Set.sdiff_subset).isClosed
    have hseq : ({u} : Set X) = U ∩ (U \ {u})ᶜ := by
      ext z
      simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, Set.mem_sdiff]
      constructor
      · rintro rfl
        exact ⟨huU, fun h ↦ h.2 rfl⟩
      · rintro ⟨hzU, hnot⟩
        exact Classical.byContradiction fun hzu ↦ hnot ⟨hzU, hzu⟩
    have huo : IsOpen ({u} : Set X) := hseq ▸ hUo.inter hcl.isOpen_compl
    have hw : ∃ w ∈ C, w ≠ u := by
      by_cases hxu : x = u
      · exact ⟨y, hyC, fun hyu ↦ hxy (hxu.trans hyu.symm)⟩
      · exact ⟨x, hxC, hxu⟩
    obtain ⟨w, hwC, hwu⟩ := hw
    obtain ⟨z, _, hzu, hzu'⟩ := hCi {u} {u}ᶜ huo isClosed_singleton.isOpen_compl
      ⟨u, hUC huU, mem_singleton u⟩ ⟨w, hwC, hwu⟩
    exact hzu' hzu
  obtain ⟨ℬ, ⟨hℬo, hℬref⟩, hℬc⟩ := hPi.out x
  let ℬ' : Set (Set X) := {W ∈ ℬ | W ⊆ C}
  have hℬ'c : ℬ'.Countable := hℬc.mono fun _ h ↦ h.1
  have hℬ'ref : ∀ U : Set X, IsOpen U → x ∈ U → ∃ W ∈ ℬ', W ⊆ U := by
    intro U hUo hxU
    obtain ⟨W, hWℬ, hWsub⟩ := hℬref (U ∩ C) (hUo.inter hCo) ⟨hxU, hxC⟩
    exact ⟨W, ⟨hWℬ, hWsub.trans inter_subset_right⟩, hWsub.trans inter_subset_left⟩
  obtain ⟨W₀, hW₀, _⟩ := hℬ'ref C hCo hxC
  have : Nonempty ℬ' := ⟨⟨W₀, hW₀⟩⟩
  have : Countable ℬ' := hℬ'c.to_subtype
  obtain ⟨u, hu⟩ := exists_surjective_nat ℬ'
  let B : ℕ → Set X := fun n ↦ (u n).val
  have hBo : ∀ n, IsOpen (B n) := fun n ↦ (hℬo _ (u n).property.1).1
  have hBne : ∀ n, (B n).Nonempty := fun n ↦ (hℬo _ (u n).property.1).2
  have hBC : ∀ n, B n ⊆ C := fun n ↦ (u n).property.2
  have hBref : ∀ U : Set X, IsOpen U → x ∈ U → ∃ n : ℕ, B n ⊆ U := by
    intro U hUo hxU
    obtain ⟨W, hW, hWU⟩ := hℬ'ref U hUo hxU
    obtain ⟨n, hn⟩ := hu ⟨W, hW⟩
    have hBn : B n = W := congrArg Subtype.val hn
    exact ⟨n, hBn ▸ hWU⟩
  let V : ℕ → Set X := Nat.rec (B 0) (fun n prev ↦ prev ∩ B (n + 1))
  have hVo : ∀ n, IsOpen (V n) := by
    intro n
    induction n with
    | zero => exact hBo 0
    | succ n ih => exact ih.inter (hBo (n + 1))
  have hVC : ∀ n, V n ⊆ C := by
    intro n
    induction n with
    | zero => exact hBC 0
    | succ n ih => exact inter_subset_left.trans ih
  have hVne : ∀ n, (V n).Nonempty := by
    intro n
    induction n with
    | zero => exact hBne 0
    | succ n ih =>
      obtain ⟨a, ha⟩ := ih
      obtain ⟨b, hb⟩ := hBne (n + 1)
      obtain ⟨z, _, hz⟩ := hCi (V n) (B (n + 1)) (hVo n) (hBo (n + 1))
        ⟨a, hVC n ha, ha⟩ ⟨b, hBC (n + 1) hb, hb⟩
      exact ⟨z, hz⟩
  have hV_anti : ∀ {m n : ℕ}, m ≤ n → V n ⊆ V m := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact Subset.rfl
    | succ k _ ih => exact inter_subset_left.trans ih
  have hV_sub_B : ∀ n, V n ⊆ B n := by
    intro n
    cases n with
    | zero => exact Subset.rfl
    | succ n => exact inter_subset_right
  have hV_sub_B_of_le : ∀ {m n : ℕ}, m ≤ n → V n ⊆ B m :=
    fun hmn ↦ (hV_anti hmn).trans (hV_sub_B _)
  have hfresh : ∀ (n : ℕ) (s : Finset X), ∃ z : X, z ∈ V n ∧ z ∉ s := fun n s ↦
    Classical.byContradiction fun h ↦
      hinf (hVo n) (hVC n) (hVne n) (s.finite_toSet.subset fun z hz ↦
        Classical.byContradiction fun hzs ↦ h ⟨z, hz, fun hm ↦ hzs (Finset.mem_coe.2 hm)⟩)
  let step : ℕ → Finset X → X := fun n s ↦ Classical.choose (hfresh n s)
  let S : ℕ → Finset X := Nat.rec ∅ (fun n s ↦ insert (step n s) s)
  let f : ℕ → X := fun n ↦ step n (S n)
  have hfV : ∀ n, f n ∈ V n := fun n ↦ (Classical.choose_spec (hfresh n (S n))).1
  have hf_notMem : ∀ n, f n ∉ S n := fun n ↦ (Classical.choose_spec (hfresh n (S n))).2
  have hS_mono : ∀ {m n : ℕ}, m ≤ n → S m ⊆ S n := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact Finset.Subset.refl _
    | succ k _ ih => exact Finset.Subset.trans ih (Finset.subset_insert _ _)
  have hf_mem_of_lt : ∀ {m n : ℕ}, m < n → f m ∈ S n := fun {m _} hlt ↦
    hS_mono (Nat.succ_le_of_lt hlt) (Finset.mem_insert_self (f m) (S m))
  have hf_inj : Function.Injective f := fun m n hmn ↦
    Classical.byContradiction fun hne ↦ by
      rcases lt_or_gt_of_ne hne with h | h
      · exact hf_notMem n (hmn ▸ hf_mem_of_lt h)
      · exact hf_notMem m (hmn.symm ▸ hf_mem_of_lt h)
  let K : Set X := insert x (range f)
  have hKc : IsCompact K := by
    refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (Or.inl rfl))
    obtain ⟨N, hBN⟩ := hBref (U i₀) (hUo i₀) hi₀
    have hcovn : ∀ n : ℕ, ∃ i : ι, f n ∈ U i := fun n ↦
      mem_iUnion.1 (hcov (Or.inr ⟨n, rfl⟩))
    choose idx hidx using hcovn
    refine ⟨insert i₀ ((Finset.range N).image idx), fun p hp ↦ ?_⟩
    rcases hp with rfl | ⟨n, rfl⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hn : n < N
      · exact mem_iUnion₂.2 ⟨idx n, Finset.mem_insert_of_mem (Finset.mem_image_of_mem idx
          (Finset.mem_range.2 hn)), hidx n⟩
      · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _,
          hBN (hV_sub_B_of_le (Nat.le_of_not_lt hn) (hfV n))⟩
  have hKfin : K.Finite := hAnti.finite_of_isCompact K hKc
  exact Set.infinite_range_of_injective hf_inj (hKfin.subset (subset_insert x _))

/-! ### 10. Prespectral, locally metrizable, WLC, HFPP ⇒ contractible -/

private theorem path_eq_endpoints {X : Type*} [TopologicalSpace X]
    [PrespectralSpace X] [LocallyMetrizableSpace X]
    {x y : X} (p : Path x y) : x = y := by
  have : LocallyHausdorffSpace X := LocallyMetrizableSpace.locally_hausdorff
  let f : ℝ → X := p.extend
  have hf_cont : Continuous f := p.continuous_extend
  have hf_lc : IsLocallyConstant f := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro r
    obtain ⟨s, hs, hT2⟩ := LocallyHausdorffSpace.out (f r)
    obtain ⟨U, hUs, hUo, hfrU⟩ := _root_.mem_nhds_iff.mp hs
    have : T2Space s := hT2
    have : T2Space U := (IsEmbedding.inclusion hUs).t2Space
    have : PrespectralSpace U := hUo.isOpenEmbedding_subtypeVal.prespectralSpace
    have : TotallySeparatedSpace U := inferInstance
    have : TotallyDisconnectedSpace U := inferInstance
    have hUtd : IsTotallyDisconnected U :=
      totallyDisconnectedSpace_subtype_iff.mp inferInstance
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hUo.preimage hf_cont) r hfrU
    have hpre : IsPreconnected (Metric.ball r ε) := by
      rw [Real.ball_eq_Ioo]
      exact isPreconnected_Ioo
    have himg : IsPreconnected (f '' Metric.ball r ε) :=
      hpre.image f hf_cont.continuousOn
    have hsub : f '' Metric.ball r ε ⊆ U := Set.image_subset_iff.mpr hball
    have hss : (f '' Metric.ball r ε).Subsingleton := hUtd _ hsub himg
    refine Filter.mem_of_superset (Metric.ball_mem_nhds r hε) fun t ht ↦ ?_
    exact hss (Set.mem_image_of_mem f ht)
      (Set.mem_image_of_mem f (Metric.mem_ball_self hε))
  calc
    x = f 0 := p.extend_zero.symm
    _ = f 1 := hf_lc.apply_eq_of_preconnectedSpace 0 1
    _ = y := p.extend_one

/-- Every prespectral, locally metrizable, weakly locally contractible space with the homeomorphism
fixed-point property is contractible. -/
theorem contractible_of_prespectral_locallyMetrizable_wlc_hfpp
    {X : Type u} [TopologicalSpace X]
    [PrespectralSpace X] [LocallyMetrizableSpace X]
    [hHF : HomeomorphismFixedPointProperty X]
    (hWLC : LocalHomotopy.WeakLocalContractible X) :
    ContractibleSpace X := by
  have : DiscreteTopology X := by
    rw [discreteTopology_iff_singleton_mem_nhds]
    intro x
    obtain ⟨s, hs, hc⟩ := hWLC x
    have : ContractibleSpace s := hc
    refine Filter.mem_of_superset hs fun y hy ↦ ?_
    have hx : x ∈ s := mem_of_mem_nhds hs
    have hxy : x = y :=
      path_eq_endpoints
        ((PathConnectedSpace.somePath (⟨x, hx⟩ : s) ⟨y, hy⟩).map continuous_subtypeVal)
    exact Set.mem_singleton_iff.mpr hxy.symm
  have : Subsingleton X := HomeoGroups.discrete_hfpp_subsingleton
  have : Nonempty X := by
    obtain ⟨x, _⟩ := hHF.out (_root_.Homeomorph.refl X)
    exact ⟨x⟩
  infer_instance

/-! ### 11. `T₀`, SLH, `k`-Lindelöf, no closed point ⇒ strategically `k`-Rothberger -/

/-- Every `T₀`, strongly locally homogeneous, `k`-Lindelöf space with no closed point is
strategically `k`-Rothberger. -/
theorem winsCompactOneHistory_of_t0_slh_kLindelof_not_hasClosedPoint
    {X : Type u} [TopologicalSpace X]
    [T0Space X] [hSLH : StronglyLocallyHomogeneousSpace X]
    [hKLind : CoverGames.CountableSubcover .compact X]
    (hNoCP : ¬ HasClosedPoint X) :
    CoverGames.Wins .compact .one .history X := by
  classical
  rcases isEmpty_or_nonempty X with hEmpty | hNe
  · constructor
    refine ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hU ↦ ?_⟩
    obtain ⟨u, hu⟩ := (hU 0).1
    have huniv : u = univ := eq_univ_of_forall fun x ↦ isEmptyElim x
    exact False.elim ((hU 0).2.2.1 (fun h ↦ by cases h) (by rw [← huniv]; exact hu))
  have hStep : ∀ x : X, ∃ z : X, x ⤳ z ∧ z ≠ x := by
    intro x
    by_contra h
    apply hNoCP
    constructor
    refine ⟨x, ?_⟩
    have hcl : closure ({x} : Set X) = {x} := by
      apply Subset.antisymm _ subset_closure
      intro z hz
      rw [mem_singleton_iff]
      by_contra hne
      exact h ⟨z, specializes_iff_mem_closure.mpr hz, hne⟩
    rw [← hcl]
    exact isClosed_closure
  let upper (z : X) : Set X := {w : X | w ⤳ z}
  have hUpperCompact : ∀ z : X, IsCompact (upper z) := by
    intro z
    refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hUcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov (show z ∈ upper z from specializes_refl z))
    refine ⟨{i}, fun w hw ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
    exact (show w ⤳ z from hw).mem_open (hUo i) hi
  have hMemInt : ∀ x : X, ∃ z : X, x ∈ interior (upper z) := by
    intro x
    obtain ⟨z, hxz, hzx_ne⟩ := hStep x
    have hx_not_cl : x ∉ closure ({z} : Set X) := by
      intro hmem
      have hzx : z ⤳ x := specializes_iff_mem_closure.mpr hmem
      exact hzx_ne (hzx.antisymm hxz).eq
    let W : Set X := (closure ({z} : Set X))ᶜ
    have hWo : IsOpen W := isClosed_closure.isOpen_compl
    have hxW : x ∈ W := hx_not_cl
    obtain ⟨U, hUo, hxU, hUW, hUtr⟩ := hSLH.out x W hWo hxW
    have hz_not_U : z ∉ U := fun hzU ↦ hUW hzU (subset_closure (mem_singleton z))
    have hUsub : U ⊆ upper z := by
      intro b hb
      obtain ⟨h, hxb, hfix⟩ := hUtr x hxU b hb
      have hmap : h x ⤳ h z := hxz.map h.continuous
      rw [hxb, hfix z hz_not_U] at hmap
      exact hmap
    exact ⟨z, mem_interior.mpr ⟨U, hUsub, hUo, hxU⟩⟩
  have hFinsetMin : ∀ F : Finset X, F.Nonempty → ∃ m ∈ F, ∀ z ∈ F, m ⤳ z → z = m := by
    intro F
    refine Finset.induction_on F ?_ ?_
    · rintro ⟨a, ha⟩
      simp at ha
    · intro a s _ ih _
      rcases s.eq_empty_or_nonempty with rfl | hsne
      · refine ⟨a, Finset.mem_insert_self a ∅, fun z hz _ ↦ ?_⟩
        rcases Finset.mem_insert.mp hz with rfl | hmem
        · rfl
        · simp at hmem
      · obtain ⟨m, hms, hmin⟩ := ih hsne
        by_cases hma : m ⤳ a
        · refine ⟨a, Finset.mem_insert_self a s, fun z hz haz ↦ ?_⟩
          rcases Finset.mem_insert.mp hz with rfl | hzs
          · rfl
          · have hzm : z = m := hmin z hzs (hma.trans haz)
            rw [hzm] at haz ⊢
            exact (hma.antisymm haz).eq
        · refine ⟨m, Finset.mem_insert_of_mem hms, fun z hz hmz ↦ ?_⟩
          rcases Finset.mem_insert.mp hz with rfl | hzs
          · exact False.elim (hma hmz)
          · exact hmin z hzs hmz
  have hNotUniv : ∀ F : Finset X, (⋃ z ∈ F, upper z) ≠ univ := by
    intro F hEq
    rcases F.eq_empty_or_nonempty with rfl | hFne
    · obtain ⟨x⟩ := hNe
      have hx : x ∈ (⋃ z ∈ (∅ : Finset X), upper z) := by rw [hEq]; exact mem_univ x
      simp at hx
    · obtain ⟨m, _, hmin⟩ := hFinsetMin F hFne
      obtain ⟨y, hmy, hym_ne⟩ := hStep m
      have hy : y ∈ (⋃ z ∈ F, upper z) := by rw [hEq]; exact mem_univ y
      obtain ⟨z, hzF, hyz⟩ := mem_iUnion₂.mp hy
      have hyz' : y ⤳ z := hyz
      have hzm : z = m := hmin z hzF (hmy.trans hyz')
      rw [hzm] at hyz'
      exact hym_ne (hyz'.antisymm hmy).eq
  let 𝒰 : Set (Set X) := {u : Set X | ∃ F : Finset X, u = ⋃ z ∈ F, interior (upper z)}
  have hLegal : CoverGames.Legal .compact 𝒰 := by
    refine ⟨⟨∅, ∅, by simp⟩, ?_, ?_, ?_⟩
    · rintro u ⟨F, rfl⟩
      exact isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_interior
    · rintro _ ⟨F, hF⟩
      apply hNotUniv F
      refine eq_univ_of_forall fun x ↦ ?_
      have hx : x ∈ ⋃ z ∈ F, interior (upper z) := by rw [← hF]; exact mem_univ x
      obtain ⟨z, hzF, hxz⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨z, hzF, interior_subset hxz⟩
    · intro K hK
      change IsCompact K at hK
      have hKcov : K ⊆ ⋃ z : X, interior (upper z) := fun x _ ↦
        let ⟨z, hz⟩ := hMemInt x
        mem_iUnion.mpr ⟨z, hz⟩
      obtain ⟨F, hF⟩ := hK.elim_finite_subcover (fun z : X ↦ interior (upper z))
        (fun _ ↦ isOpen_interior) hKcov
      exact ⟨⋃ z ∈ F, interior (upper z), ⟨F, rfl⟩, hF⟩
  obtain ⟨𝒱, hVsub, hVct, hVcov⟩ := hKLind.out 𝒰 hLegal
  have hVne : 𝒱.Nonempty := by
    obtain ⟨w, hw, _⟩ := hVcov ∅ isCompact_empty
    exact ⟨w, hw⟩
  obtain ⟨v, hv⟩ := hVct.exists_eq_range hVne
  have hv_mem : ∀ n : ℕ, ∃ F : Finset X, v n = ⋃ z ∈ F, interior (upper z) := fun n ↦
    hVsub (by rw [hv]; exact mem_range_self n)
  let F (n : ℕ) : Finset X := Classical.choose (hv_mem n)
  have hF (n : ℕ) : v n = ⋃ z ∈ F n, interior (upper z) := Classical.choose_spec (hv_mem n)
  let K (n : ℕ) : Set X := ⋃ z ∈ F n, upper z
  have hKcomp : ∀ n : ℕ, IsCompact (K n) := fun n ↦
    (F n).isCompact_biUnion fun z _ ↦ hUpperCompact z
  have hKcofinal : ∀ C : Set X, IsCompact C → ∃ n : ℕ, C ⊆ K n := by
    intro C hC
    obtain ⟨w, hwV, hCw⟩ := hVcov C hC
    have hw_range : w ∈ range v := by rwa [hv] at hwV
    obtain ⟨n, rfl⟩ := hw_range
    refine ⟨n, fun x hx ↦ ?_⟩
    have hx' : x ∈ ⋃ z ∈ F n, interior (upper z) := by rw [← hF n]; exact hCw hx
    obtain ⟨z, hzF, hxz⟩ := mem_iUnion₂.mp hx'
    exact mem_iUnion₂.mpr ⟨z, hzF, interior_subset hxz⟩
  let f (n : ℕ) (U : Set (Set X)) : Set X :=
    if hU : CoverGames.Legal .compact U then
      Classical.choose (hU.2.2.2 (K n) (hKcomp n))
    else ∅
  have hf_spec (n : ℕ) (U : Set (Set X)) (hU : CoverGames.Legal .compact U) :
      f n U ∈ U ∧ K n ⊆ f n U := by
    dsimp only [f]
    rw [dite_eq_left hU]
    exact Classical.choose_spec (hU.2.2.2 (K n) (hKcomp n))
  constructor
  refine ⟨fun U n ↦ {f n (U n)}, ?_, ?_⟩
  · intro U V n hUV
    have hUn : U n = V n := hUV n le_rfl
    dsimp only
    rw [hUn]
  · intro U hU
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf_spec n (U n) (hU n)).1, f n (U n), rfl⟩, ?_⟩
    intro C hC
    change IsCompact C at hC
    obtain ⟨n, hCn⟩ := hKcofinal C hC
    exact ⟨f n (U n), mem_iUnion.mpr ⟨n, mem_singleton _⟩,
      hCn.trans (hf_spec n (U n) (hU n)).2⟩

/-! ### 12. CDH, countable network, sober, strategically Rothberger ⇒ locally arc-connected -/

private theorem locallyArcConnected_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : LocallyArcConnectedSpace X := by
  refine ⟨fun x U _ hx ↦ ⟨{x}, isOpen_discrete _, mem_singleton x,
    singleton_subset_iff.mpr hx, ⟨fun a b hab ↦ ?_⟩⟩⟩
  exact (hab (Subtype.ext
    ((mem_singleton_iff.mp a.property).trans (mem_singleton_iff.mp b.property).symm))).elim

private theorem discrete_of_countable_cdh {X : Type*} [TopologicalSpace X]
    [Countable X] [CountableDenseHomogeneousSpace X] :
    DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  by_contra hnot
  have hd : Dense ({x}ᶜ : Set X) := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    by_contra hdisj
    have hsub : U ⊆ {x} := fun y hy ↦ by
      by_contra hyx
      exact hdisj ⟨y, hy, hyx⟩
    obtain ⟨y, hy⟩ := hUne
    have hUeq : U = {x} := Subset.antisymm hsub
      (singleton_subset_iff.mpr (by rw [← mem_singleton_iff.mp (hsub hy)]; exact hy))
    exact hnot (by rw [← hUeq]; exact hUo)
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out univ ({x}ᶜ)
    (Set.to_countable univ) dense_univ (Set.to_countable _) hd
  have hsurj : h '' univ = univ := image_univ.trans h.surjective.range_eq
  have hx : x ∈ ({x}ᶜ : Set X) := by
    rw [← hh, hsurj]
    exact mem_univ x
  exact hx rfl

private theorem exists_countable_dense_of_dense {X : Type*} [TopologicalSpace X]
    [HereditarilySeparableSpace X] {S : Set X} (hSd : Dense S) :
    ∃ D : Set X, D.Countable ∧ D ⊆ S ∧ Dense D := by
  have : SeparableSpace S := HereditarilySeparableSpace.out S
  obtain ⟨D₀, hD₀c, hD₀d⟩ := exists_countable_dense S
  refine ⟨Subtype.val '' D₀, hD₀c.image _, Subtype.coe_image_subset S D₀, ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU, hxS⟩ := dense_iff_inter_open.mp hSd U hUo hUne
  obtain ⟨d, hdU, hdD₀⟩ := dense_iff_inter_open.mp hD₀d (Subtype.val ⁻¹' U)
    (hUo.preimage continuous_subtypeVal) ⟨⟨x, hxS⟩, hxU⟩
  exact ⟨d.val, hdU, d, hdD₀, rfl⟩

private theorem interior_nonempty_of_invariant {X : Type*} [TopologicalSpace X]
    [HereditarilySeparableSpace X] [CountableDenseHomogeneousSpace X]
    {A : Set X} (hinv : ∀ h : X ≃ₜ X, h '' A = A) (hne : A.Nonempty) :
    (interior A).Nonempty := by
  by_contra hint
  rw [not_nonempty_iff_eq_empty] at hint
  have hAc_dense : Dense Aᶜ := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    by_contra hdisj
    have hUA : U ⊆ A := fun u hu ↦ by
      by_contra huA
      exact hdisj ⟨u, hu, huA⟩
    have hUint : U ⊆ interior A := interior_maximal hUA hUo
    rw [hint] at hUint
    obtain ⟨u, hu⟩ := hUne
    exact hUint hu
  obtain ⟨D, hDc, hDAc, hDd⟩ := exists_countable_dense_of_dense hAc_dense
  obtain ⟨a, haA⟩ := hne
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D (insert a D)
    hDc hDd (hDc.insert a) (hDd.mono (subset_insert a D))
  have ha_im : a ∈ h '' D := by
    rw [hh]
    exact mem_insert a D
  obtain ⟨d, hdD, hda⟩ := ha_im
  have hdin : h d ∈ h '' A := by
    rw [hinv h, hda]
    exact haA
  exact hDAc hdD (h.injective.mem_set_image.mp hdin)

private theorem isOpen_of_invariant {X : Type*} [TopologicalSpace X]
    [HereditarilySeparableSpace X] [CountableDenseHomogeneousSpace X]
    {A : Set X} (hinv : ∀ h : X ≃ₜ X, h '' A = A) : IsOpen A := by
  have hBinv : ∀ h : X ≃ₜ X, h '' (A \ interior A) = A \ interior A := fun h ↦ by
    ext y
    constructor
    · rintro ⟨x, ⟨hxA, hxint⟩, rfl⟩
      refine ⟨by rw [← hinv h]; exact mem_image_of_mem h hxA, fun hmem ↦ hxint ?_⟩
      rw [← hinv h, ← h.image_interior] at hmem
      exact h.injective.mem_set_image.mp hmem
    · rintro ⟨hyA, hyint⟩
      refine ⟨h.symm y, ⟨?_, fun hmem ↦ hyint ?_⟩, h.apply_symm_apply y⟩
      · have hy' : y ∈ h '' A := by rw [hinv h]; exact hyA
        obtain ⟨x, hxA, hxy⟩ := hy'
        rwa [← hxy, h.symm_apply_apply]
      · rw [← hinv h, ← h.image_interior]
        exact ⟨h.symm y, hmem, h.apply_symm_apply y⟩
  have hBemp : A \ interior A = ∅ := by
    by_contra hne
    obtain ⟨x, hx⟩ := interior_nonempty_of_invariant hBinv (Set.ne_empty_iff_nonempty.mp hne)
    exact (interior_subset hx).2 (interior_mono sdiff_subset hx)
  rw [← interior_eq_iff_isOpen]
  exact Subset.antisymm interior_subset fun x hx ↦ by
    by_contra hxint
    exact Set.eq_empty_iff_forall_notMem.mp hBemp x ⟨hx, hxint⟩

private theorem isClosed_of_invariant {X : Type*} [TopologicalSpace X]
    [HereditarilySeparableSpace X] [CountableDenseHomogeneousSpace X]
    {A : Set X} (hinv : ∀ h : X ≃ₜ X, h '' A = A) : IsClosed A := by
  rw [← isOpen_compl_iff]
  refine isOpen_of_invariant fun h ↦ ?_
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩ hA
    have hxA : x ∈ A := h.injective.mem_set_image.mp (by rw [hinv h]; exact hA)
    exact hx hxA
  · intro hy
    refine ⟨h.symm y, fun hA ↦ hy ?_, h.apply_symm_apply y⟩
    have : h (h.symm y) ∈ h '' A := mem_image_of_mem h hA
    rwa [h.apply_symm_apply, hinv h] at this

private def orbit {X : Type*} [TopologicalSpace X] (x : X) : Set X :=
  { y : X | ∃ h : X ≃ₜ X, h x = y }

private theorem mem_orbit_self {X : Type*} [TopologicalSpace X] (x : X) : x ∈ orbit x :=
  ⟨_root_.Homeomorph.refl X, rfl⟩

private theorem orbit_symm {X : Type*} [TopologicalSpace X] {x y : X} (h : y ∈ orbit x) :
    x ∈ orbit y := by
  obtain ⟨e, rfl⟩ := h
  exact ⟨e.symm, e.symm_apply_apply x⟩

private theorem orbit_invariant {X : Type*} [TopologicalSpace X] (x : X) (g : X ≃ₜ X) :
    g '' orbit x = orbit x := by
  ext y
  constructor
  · rintro ⟨z, ⟨e, rfl⟩, rfl⟩
    exact ⟨e.trans g, rfl⟩
  · rintro ⟨e, rfl⟩
    exact ⟨g.symm (e x), ⟨e.trans g.symm, rfl⟩, g.apply_symm_apply _⟩

private def restrictHomeo {X : Type*} [TopologicalSpace X] {O : Set X}
    (g : X ≃ₜ X) (hg : g '' O = O) : O ≃ₜ O where
  toFun a := ⟨g a.val, hg.le ⟨a.val, a.property, rfl⟩⟩
  invFun a := ⟨g.symm a.val, by
    obtain ⟨b, hb, hba⟩ := hg.ge a.property
    rwa [← hba, g.symm_apply_apply]⟩
  left_inv a := Subtype.ext (g.symm_apply_apply a.val)
  right_inv a := Subtype.ext (g.apply_symm_apply a.val)
  continuous_toFun := (g.continuous.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (g.symm.continuous.comp continuous_subtypeVal).subtype_mk _

private theorem homogeneous_orbit {X : Type*} [TopologicalSpace X] (x₀ : X) :
    HomogeneousSpace (orbit x₀) := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨h₁, hh₁⟩ := a.property
  obtain ⟨h₂, hh₂⟩ := b.property
  let g := h₁.symm.trans h₂
  refine ⟨restrictHomeo g (orbit_invariant x₀ g), Subtype.ext ?_⟩
  change h₂ (h₁.symm a.val) = b.val
  rw [← hh₁, h₁.symm_apply_apply, hh₂]

private theorem cdh_orbit {X : Type*} [TopologicalSpace X]
    [HereditarilySeparableSpace X] [CountableDenseHomogeneousSpace X] (x₀ : X) :
    CountableDenseHomogeneousSpace (orbit x₀) := by
  refine ⟨fun D₁ D₂ hD₁c hD₁d hD₂c hD₂d ↦ ?_⟩
  let O : Set X := orbit x₀
  have : SeparableSpace (Oᶜ : Set X) := HereditarilySeparableSpace.out Oᶜ
  obtain ⟨E₀, hE₀c, hE₀d⟩ := exists_countable_dense (Oᶜ : Set X)
  let E : Set X := Subtype.val '' E₀
  have hEc : E.Countable := hE₀c.image _
  have hEOc : E ⊆ Oᶜ := Subtype.coe_image_subset Oᶜ E₀
  let S₁ : Set X := (Subtype.val '' D₁) ∪ E
  let S₂ : Set X := (Subtype.val '' D₂) ∪ E
  have hS₁c : S₁.Countable := (hD₁c.image _).union hEc
  have hS₂c : S₂.Countable := (hD₂c.image _).union hEc
  have hDense : ∀ {D : Set O}, Dense D → Dense ((Subtype.val '' D) ∪ E) := fun {D} hDd ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨u, huU⟩
    by_cases huO : u ∈ O
    · obtain ⟨d, hdU, hdD⟩ := dense_iff_inter_open.mp hDd (Subtype.val ⁻¹' U)
        (hUo.preimage continuous_subtypeVal) ⟨⟨u, huO⟩, huU⟩
      exact ⟨d.val, hdU, Or.inl ⟨d, hdD, rfl⟩⟩
    · obtain ⟨e, heU, heE₀⟩ := dense_iff_inter_open.mp hE₀d (Subtype.val ⁻¹' U)
        (hUo.preimage continuous_subtypeVal) ⟨⟨u, huO⟩, huU⟩
      exact ⟨e.val, heU, Or.inr ⟨e, heE₀, rfl⟩⟩
  obtain ⟨g, hgS⟩ := CountableDenseHomogeneousSpace.out S₁ S₂
    hS₁c (hDense hD₁d) hS₂c (hDense hD₂d)
  have hgO : g '' O = O := orbit_invariant x₀ g
  let gO : O ≃ₜ O := restrictHomeo g hgO
  refine ⟨gO, ?_⟩
  ext y
  constructor
  · rintro ⟨a, haD₁, rfl⟩
    have hmem : g a.val ∈ S₂ := by
      rw [← hgS]
      exact mem_image_of_mem g (Or.inl ⟨a, haD₁, rfl⟩)
    rcases hmem with ⟨b, hbD₂, hba⟩ | hE
    · have hbeq : b = gO a := Subtype.ext hba
      rw [← hbeq]
      exact hbD₂
    · exact (hEOc hE (gO a).property).elim
  · intro hyD₂
    have hmem : y.val ∈ g '' S₁ := by
      rw [hgS]
      exact Or.inl ⟨y, hyD₂, rfl⟩
    obtain ⟨x, hxS₁, hxy⟩ := hmem
    rcases hxS₁ with ⟨a, haD₁, rfl⟩ | hxE
    · exact ⟨a, haD₁, Subtype.ext hxy⟩
    · exfalso
      have hxO : x ∈ O := by
        have hyO : g x ∈ g '' O := by rw [hgO, hxy]; exact y.property
        exact g.injective.mem_set_image.mp hyO
      exact hEOc hxE hxO

private theorem wins_of_isClosed {X : Type*} [TopologicalSpace X] {O : Set X}
    (hClosed : IsClosed O) (hRoth : CoverGames.Wins .point .one .history X) :
    CoverGames.Wins .point .one .history O := by
  classical
  obtain ⟨F, hF_mem, hF_win⟩ := hRoth.out
  let lift (u : Set O) : Set X :=
    if hu : IsOpen u then (isOpen_induced_iff.mp hu).choose else ∅
  have hlift_open : ∀ {u : Set O}, IsOpen u → IsOpen (lift u) := fun {u} hu ↦ by
    simp only [lift, hu, ↓reduceDIte]
    exact (isOpen_induced_iff.mp hu).choose_spec.1
  have hlift_pre : ∀ {u : Set O}, IsOpen u → Subtype.val ⁻¹' (lift u) = u := fun {u} hu ↦ by
    simp only [lift, hu, ↓reduceDIte]
    exact (isOpen_induced_iff.mp hu).choose_spec.2
  let ext (U : Set (Set O)) : Set (Set X) := insert Oᶜ (lift '' U)
  have hLegal_ext : ∀ {U : Set (Set O)},
      CoverGames.Legal .point U → CoverGames.Legal .point (ext U) := fun {U} hU ↦ by
    refine ⟨⟨Oᶜ, mem_insert _ _⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro w (rfl | ⟨u, huU, rfl⟩)
      · exact hClosed.isOpen_compl
      · exact hlift_open (hU.2.1 u huU)
    · rintro _ ⟨x, rfl⟩
      by_cases hx : x ∈ O
      · obtain ⟨u, huU, hxu⟩ := hU.2.2.2 {⟨x, hx⟩} ⟨⟨x, hx⟩, rfl⟩
        refine ⟨lift u, mem_insert_of_mem _ ⟨u, huU, rfl⟩, singleton_subset_iff.mpr ?_⟩
        have hxmem : (⟨x, hx⟩ : O) ∈ u := hxu (mem_singleton _)
        rw [← hlift_pre (hU.2.1 u huU)] at hxmem
        exact hxmem
      · exact ⟨Oᶜ, mem_insert _ _, singleton_subset_iff.mpr hx⟩
  let pickOne (S : Set (Set X)) (V : Set (Set O)) : Set (Set O) :=
    if h : ∃ u ∈ V, lift u ∈ S then {h.choose}
    else if hne : V.Nonempty then {hne.choose}
    else ∅
  let G (U : ℕ → Set (Set O)) (n : ℕ) : Set (Set O) :=
    pickOne (F (fun i ↦ ext (U i)) n) (U n)
  constructor
  refine ⟨G, ?_, ?_⟩
  · intro U V n he
    have hFeq : F (fun i ↦ ext (U i)) n = F (fun i ↦ ext (V i)) n :=
      hF_mem _ _ n fun i hi ↦ congrArg ext (he i hi)
    have hUeq : U n = V n := he n (Nat.le_refl n)
    simp only [G, hFeq, hUeq]
  · intro U hU
    have hLegal : ∀ n, CoverGames.Legal .point (ext (U n)) := fun n ↦ hLegal_ext (hU n)
    refine ⟨fun n ↦ ?_, ?_⟩
    · by_cases h : ∃ u ∈ U n, lift u ∈ F (fun i ↦ ext (U i)) n
      · simp only [G, pickOne, h, ↓reduceDIte]
        exact ⟨singleton_subset_iff.mpr h.choose_spec.1, h.choose, rfl⟩
      · have hne : (U n).Nonempty := (hU n).1
        simp only [G, pickOne, h, hne, ↓reduceDIte]
        exact ⟨singleton_subset_iff.mpr hne.choose_spec, hne.choose, rfl⟩
    · rintro _ ⟨x, rfl⟩
      obtain ⟨w, hw, hxw⟩ := (hF_win (fun i ↦ ext (U i)) hLegal).2 {x.val} ⟨x.val, rfl⟩
      obtain ⟨n, hwn⟩ := mem_iUnion.mp hw
      obtain ⟨hsub, w₀, hw₀⟩ := (hF_win (fun i ↦ ext (U i)) hLegal).1 n
      have hweq : w = w₀ := by
        rw [hw₀] at hwn
        exact mem_singleton_iff.mp hwn
      have hw_mem : w ∈ ext (U n) := hsub hwn
      have hw_ne : w ≠ Oᶜ := by
        intro hOc
        have hxin : x.val ∈ w := hxw (mem_singleton x.val)
        rw [hOc] at hxin
        exact hxin x.property
      rcases hw_mem with hOc | ⟨u, huU, huw⟩
      · exact (hw_ne hOc).elim
      · have hex : ∃ u ∈ U n, lift u ∈ F (fun i ↦ ext (U i)) n :=
          ⟨u, huU, by rw [huw]; exact hwn⟩
        have hGeq : G U n = {hex.choose} := by
          simp only [G, pickOne, hex, ↓reduceDIte]
        have hchoose_mem : hex.choose ∈ U n := hex.choose_spec.1
        have hchoose_lift : lift hex.choose = w :=
          (mem_singleton_iff.mp (hw₀.le hex.choose_spec.2)).trans hweq.symm
        have hx_in : x ∈ hex.choose := by
          rw [← hlift_pre ((hU n).2.1 _ hchoose_mem), mem_preimage, hchoose_lift]
          exact hxw (mem_singleton x.val)
        refine ⟨hex.choose, mem_iUnion.mpr ⟨n, ?_⟩, singleton_subset_iff.mpr hx_in⟩
        rw [hGeq]
        exact mem_singleton _

private theorem countable_tree {Y : Type*} [TopologicalSpace Y]
    (h : CoverGames.Wins .point .one .history Y)
    (P : Set Y → Prop)
    (step : ∀ R : {U : Set (Set Y) // CoverGames.Legal .point U} → Set Y,
      (∀ U, R U ∈ U.val) →
        ∃ K, P K ∧ ∃ f : ℕ → {U : Set (Set Y) // CoverGames.Legal .point U},
          ∀ x ∉ K, ∃ i, x ∉ R (f i)) :
    ∃ C : List ℕ → Set Y, (∀ l, P (C l)) ∧ ⋃ l, C l = univ := by
  classical
  let M := {U : Set (Set Y) // CoverGames.Legal .point U}
  let e : M := ⟨{univ}, ⟨_, rfl⟩, forall_mem_singleton.mpr isOpen_univ,
    fun he ↦ (he rfl).elim, fun s _ ↦ ⟨univ, rfl, subset_univ s⟩⟩
  obtain ⟨F, hg, hw⟩ := h.out
  let play (t : ℕ → M) : ℕ → Set (Set Y) := fun i ↦ (t i).val
  let R (t : ℕ → M) (n : ℕ) (U : M) := ⋃₀ F (play (Function.update t n U)) n
  have hr (t : ℕ → M) (n : ℕ) (U : M) : R t n U ∈ U.val := by
    let g := Function.update t n U
    obtain ⟨hs, w, hw'⟩ := (hw (play g) fun i ↦ (g i).property).1 n
    have hmem : w ∈ U.val := by
      have h1 : w ∈ (g n).val := hs (by rw [hw']; exact mem_singleton w)
      simpa only [g, Function.update_self] using h1
    simpa only [R, g, hw', sUnion_singleton] using hmem
  choose K hK f hf using fun t n ↦ step (R t n) (hr t n)
  let T : List ℕ → ℕ → M :=
    List.rec (motive := fun _ ↦ ℕ → M) (fun _ ↦ e)
      (fun i l t ↦ Function.update t l.length (f t l.length i))
  have hT (i : ℕ) (l : List ℕ) :
      T (i :: l) = Function.update (T l) l.length (f (T l) l.length i) := rfl
  refine ⟨fun l ↦ K (T l) l.length, fun l ↦ hK _ _, eq_univ_of_forall fun x ↦ ?_⟩
  by_contra hm
  choose a ha using fun l ↦ hf (T l) l.length x (fun hx ↦ hm (mem_iUnion.mpr ⟨l, hx⟩))
  let L : ℕ → List ℕ := Nat.rec [] (fun _ l ↦ a l :: l)
  have hL (n : ℕ) : L (n + 1) = a (L n) :: L n := rfl
  have hlen (n : ℕ) : (L n).length = n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [hL, List.length_cons, ih]
  let t (n : ℕ) := T (L (n + 1)) n
  have hprefix (n i : ℕ) (hi : i < n) : T (L n) i = t i := by
    induction n with
    | zero => omega
    | succ n ih =>
      rcases eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl | hi'
      · rfl
      rw [hL, hT, hlen, Function.update_of_ne hi'.ne, ih hi']
  obtain ⟨v, hv, hx⟩ := (hw (play t) fun i ↦ (t i).property).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  have hh : x ∈ ⋃₀ F (play (T (L (n + 1)))) n := by
    rw [hg _ (play t) n fun i hi ↦ congrArg Subtype.val (hprefix _ i (Nat.lt_succ_of_le hi))]
    exact ⟨v, hn, hx (mem_singleton x)⟩
  rw [hL, hT, hlen] at hh
  apply ha (L n)
  simpa only [R, hlen] using hh

private def contacts {Y : Type*} [TopologicalSpace Y] (x : Y) : Set Y :=
  { y : Y | ∀ U : Set Y, IsOpen U → x ∈ U → y ∈ closure U }

private theorem mem_contacts_iff {Y : Type*} [TopologicalSpace Y] {x y : Y} :
    y ∈ contacts x ↔
      ∀ U V : Set Y, IsOpen U → x ∈ U → IsOpen V → y ∈ V → (U ∩ V).Nonempty := by
  constructor
  · intro h U V hU hx hV hy
    have h' := mem_closure_iff.mp (h U hU hx) V hV hy
    rwa [inter_comm] at h'
  · intro h U hU hx
    exact mem_closure_iff.mpr fun V hV hy ↦ by
      rw [inter_comm]
      exact h U V hU hx hV hy

private theorem contacts_symm {Y : Type*} [TopologicalSpace Y] {x y : Y}
    (h : y ∈ contacts x) : x ∈ contacts y := by
  rw [mem_contacts_iff] at h ⊢
  intro U V hU hy hV hx
  rw [inter_comm]
  exact h V U hV hx hU hy

private theorem contacts_map_iff {Y : Type*} [TopologicalSpace Y] (e : Y ≃ₜ Y) (x y : Y) :
    e y ∈ contacts (e x) ↔ y ∈ contacts x := by
  simp only [mem_contacts_iff]
  constructor
  · intro h U V hU hx hV hy
    obtain ⟨z, hzU, hzV⟩ := h (e '' U) (e '' V) (e.isOpenMap U hU) ⟨x, hx, rfl⟩
      (e.isOpenMap V hV) ⟨y, hy, rfl⟩
    obtain ⟨u, huU, rfl⟩ := hzU
    obtain ⟨v, hvV, hvu⟩ := hzV
    exact ⟨u, huU, by rw [← e.injective hvu]; exact hvV⟩
  · intro h U V hU hx hV hy
    obtain ⟨z, hzU, hzV⟩ := h (e ⁻¹' U) (e ⁻¹' V) (hU.preimage e.continuous) hx
      (hV.preimage e.continuous) hy
    exact ⟨e z, hzU, hzV⟩

private theorem image_contacts {Y : Type*} [TopologicalSpace Y] (e : Y ≃ₜ Y) (x : Y) :
    e '' contacts x = contacts (e x) := by
  ext z
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact (contacts_map_iff e x y).mpr hy
  · intro hz
    refine ⟨e.symm z, (contacts_map_iff e x (e.symm z)).mp ?_, e.apply_symm_apply z⟩
    rwa [e.apply_symm_apply]

private theorem exists_seq_inter_subset_contacts {Y : Type*} [TopologicalSpace Y]
    [HereditarilyLindelofSpace Y] (p : Y) :
    ∃ V : ℕ → Set Y, (∀ k, IsOpen (V k) ∧ p ∈ V k) ∧ ⋂ k, V k ⊆ contacts p := by
  let I := { U : Set Y // IsOpen U ∧ p ∈ U }
  have : Nonempty I := ⟨⟨univ, isOpen_univ, mem_univ p⟩⟩
  have hcov : (contacts p)ᶜ ⊆ ⋃ i : I, (closure i.val)ᶜ := by
    intro y hy
    have hnot : ¬ ∀ U : Set Y, IsOpen U → p ∈ U → y ∈ closure U := hy
    push Not at hnot
    obtain ⟨U, hU, hpU, hyU⟩ := hnot
    exact mem_iUnion.mpr ⟨⟨U, hU, hpU⟩, hyU⟩
  obtain ⟨f, hf⟩ :=
    (HereditarilyLindelofSpace.isLindelof (contacts p)ᶜ).indexed_countable_subcover
      (fun i : I ↦ (closure i.val)ᶜ) (fun _ ↦ isClosed_closure.isOpen_compl) hcov
  refine ⟨fun k ↦ (f k).val, fun k ↦ (f k).property, fun y hy ↦ ?_⟩
  by_contra hnot
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hf hnot)
  exact hk (subset_closure (mem_iInter.mp hy k))

private theorem exists_countable_contacts_cover {Y : Type*} [TopologicalSpace Y]
    [Nonempty Y] [HereditarilyLindelofSpace Y]
    (hRoth : CoverGames.Wins .point .one .history Y) :
    ∃ C : Set Y, C.Countable ∧ ⋃ x ∈ C, contacts x = univ := by
  classical
  let M := {U : Set (Set Y) // CoverGames.Legal .point U}
  obtain ⟨C, hC, hCcov⟩ := countable_tree hRoth (fun K ↦ ∃ p : Y, K = contacts p) fun R hR ↦ by
    have pivot : ∃ p : Y, ∀ V : Set Y, IsOpen V → p ∈ V → ∃ U : M, R U ⊆ V := by
      by_contra! he
      choose V ho hm hmiss using he
      have hl : CoverGames.Legal .point (range V) := by
        refine ⟨range_nonempty _, forall_mem_range.mpr ho, fun h ↦ (h rfl).elim, ?_⟩
        rintro _ ⟨x, rfl⟩
        exact ⟨V x, mem_range_self x, singleton_subset_iff.mpr (hm x)⟩
      obtain ⟨x, hx⟩ := hR ⟨_, hl⟩
      exact hmiss x ⟨_, hl⟩ (by rw [hx])
    obtain ⟨p, hp⟩ := pivot
    obtain ⟨V, hV, hVsub⟩ := exists_seq_inter_subset_contacts p
    choose f hf using fun k ↦ hp (V k) (hV k).1 (hV k).2
    refine ⟨contacts p, ⟨p, rfl⟩, f, fun y hy ↦ ?_⟩
    by_contra! hall
    exact hy (hVsub (mem_iInter.mpr fun k ↦ hf k (hall k)))
  choose p hp using hC
  refine ⟨range p, countable_range p, eq_univ_of_forall fun y ↦ ?_⟩
  have hym : y ∈ ⋃ l, C l := by rw [hCcov]; exact mem_univ y
  obtain ⟨l, hl⟩ := mem_iUnion.mp hym
  exact mem_iUnion₂.mpr ⟨p l, mem_range_self l, by rw [← hp l]; exact hl⟩

private theorem interior_contacts_nonempty {Y : Type*} [TopologicalSpace Y]
    [Nonempty Y] [HereditarilySeparableSpace Y]
    [HereditarilyLindelofSpace Y] [CountableDenseHomogeneousSpace Y]
    (hRoth : CoverGames.Wins .point .one .history Y) (z : Y) :
    (interior (contacts z)).Nonempty := by
  obtain ⟨C₀, hC₀c, hC₀cov⟩ := exists_countable_contacts_cover hRoth
  obtain ⟨D₀, hD₀c, _, hD₀d⟩ := exists_countable_dense_of_dense (dense_univ (X := Y))
  let D₁ : Set Y := C₀ ∪ D₀
  have hD₁c : D₁.Countable := hC₀c.union hD₀c
  have hD₁d : Dense D₁ := hD₀d.mono subset_union_right
  have hAll : ∀ E : Set Y, E.Countable → Dense E → ∃ y ∈ E, y ∈ contacts z := by
    intro E hEc hEd
    obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D₁ E hD₁c hD₁d hEc hEd
    have hcov : h.symm z ∈ ⋃ x ∈ C₀, contacts x := by rw [hC₀cov]; exact mem_univ _
    obtain ⟨x, hxC₀, hxz⟩ := mem_iUnion₂.mp hcov
    have hzx : z ∈ contacts (h x) := by
      have h1 := (contacts_map_iff h x (h.symm z)).mpr hxz
      rwa [h.apply_symm_apply] at h1
    refine ⟨h x, ?_, contacts_symm hzx⟩
    rw [← hh]
    exact mem_image_of_mem h (Or.inl hxC₀)
  by_contra hint
  rw [not_nonempty_iff_eq_empty] at hint
  have hDense : Dense (contacts z)ᶜ := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    by_contra hdisj
    have hUsub : U ⊆ contacts z := fun u hu ↦ by
      by_contra huc
      exact hdisj ⟨u, hu, huc⟩
    have hUint : U ⊆ interior (contacts z) := interior_maximal hUsub hUo
    rw [hint] at hUint
    obtain ⟨u, hu⟩ := hUne
    exact hUint hu
  obtain ⟨E, hEc, hEsub, hEd⟩ := exists_countable_dense_of_dense hDense
  obtain ⟨y, hyE, hyc⟩ := hAll E hEc hEd
  exact hEsub hyE hyc

private theorem contacts_of_inter_interior_nonempty {Y : Type*} [TopologicalSpace Y]
    {x₁ x₂ : Y} (h : (interior (contacts x₁) ∩ interior (contacts x₂)).Nonempty) :
    x₂ ∈ contacts x₁ := by
  rw [mem_contacts_iff]
  intro W₁ W₂ hW₁ hx₁ hW₂ hx₂
  obtain ⟨v, hv₁, hv₂⟩ := h
  set V := interior (contacts x₁) ∩ interior (contacts x₂)
  have hVo : IsOpen V := isOpen_interior.inter isOpen_interior
  have hv_cl₁ : v ∈ closure W₁ := interior_subset hv₁ W₁ hW₁ hx₁
  obtain ⟨w, hwV, hwW₁⟩ := mem_closure_iff.mp hv_cl₁ V hVo ⟨hv₁, hv₂⟩
  have hw_cl₂ : w ∈ closure W₂ := interior_subset hwV.2 W₂ hW₂ hx₂
  obtain ⟨z, ⟨_, hzW₁⟩, hzW₂⟩ :=
    mem_closure_iff.mp hw_cl₂ (V ∩ W₁) (hVo.inter hW₁) ⟨hwV, hwW₁⟩
  exact ⟨z, hzW₁, hzW₂⟩

private def strictIn {Y : Type*} [TopologicalSpace Y] (y : Y) : Set Y :=
  { x : Y | x ≠ y ∧ y ∈ interior (contacts x) }

private theorem mem_strictIn_map_iff {Y : Type*} [TopologicalSpace Y] (e : Y ≃ₜ Y) (x y : Y) :
    e x ∈ strictIn (e y) ↔ x ∈ strictIn y := by
  simp only [strictIn, mem_ofPred_eq, ne_eq, e.injective.eq_iff]
  refine and_congr_right fun _ ↦ ?_
  rw [← image_contacts e x, ← e.image_interior, e.injective.mem_set_image]

private theorem strictIn_nonempty {Y : Type*} [TopologicalSpace Y]
    [Nonempty Y] [HomogeneousSpace Y]
    (hNoIso : ∀ x : Y, ¬ IsOpen ({x} : Set Y))
    (hIntNe : ∀ x : Y, (interior (contacts x)).Nonempty) (y : Y) :
    (strictIn y).Nonempty := by
  obtain ⟨x₀⟩ := ‹Nonempty Y›
  have hex : ∃ y₀ ∈ interior (contacts x₀), y₀ ≠ x₀ := by
    by_contra! hall
    obtain ⟨w, hw⟩ := hIntNe x₀
    have hsub : interior (contacts x₀) = {x₀} :=
      Subset.antisymm (fun z hz ↦ hall z hz)
        (singleton_subset_iff.mpr
          (Eq.subst (motive := fun z ↦ z ∈ interior (contacts x₀)) (hall w hw) hw))
    exact hNoIso x₀ (by rw [← hsub]; exact isOpen_interior)
  obtain ⟨y₀, hy₀mem, hy₀ne⟩ := hex
  obtain ⟨e, he⟩ := HomogeneousSpace.out y₀ y
  refine ⟨e x₀, ?_⟩
  rw [← he]
  exact (mem_strictIn_map_iff e x₀ y₀).mpr ⟨hy₀ne.symm, hy₀mem⟩

private theorem interior_strictIn_nonempty {Y : Type*} [TopologicalSpace Y]
    [Nonempty Y] [HomogeneousSpace Y] [HereditarilySeparableSpace Y]
    [CountableDenseHomogeneousSpace Y]
    (hNoIso : ∀ x : Y, ¬ IsOpen ({x} : Set Y))
    (hIntNe : ∀ x : Y, (interior (contacts x)).Nonempty) (y : Y) :
    (interior (strictIn y)).Nonempty := by
  classical
  by_contra hint
  rw [not_nonempty_iff_eq_empty] at hint
  have hDense : Dense (strictIn y)ᶜ := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    by_contra hdisj
    have hUsub : U ⊆ strictIn y := fun u hu ↦ by
      by_contra hu'
      exact hdisj ⟨u, hu, hu'⟩
    have hUint : U ⊆ interior (strictIn y) := interior_maximal hUsub hUo
    rw [hint] at hUint
    obtain ⟨u, hu⟩ := hUne
    exact hUint hu
  obtain ⟨E₀, hE₀c, hE₀sub, hE₀d⟩ := exists_countable_dense_of_dense hDense
  let E₁ : Set Y := insert y E₀
  have hE₁c : E₁.Countable := hE₀c.insert y
  have hE₁d : Dense E₁ := hE₀d.mono (subset_insert y E₀)
  have hE₁_no : ∀ x ∈ E₁, x ∉ strictIn y := by
    rintro x (rfl | hxE₀) hxs
    · exact hxs.1 rfl
    · exact hE₀sub hxE₀ hxs
  choose p hp using fun v : Y ↦ strictIn_nonempty hNoIso hIntNe v
  let step : Set Y → Set Y := fun S ↦ S ∪ p '' S
  let E₂ : Set Y := ⋃ n : ℕ, step^[n] E₁
  have hE₂c : E₂.Countable := by
    refine countable_iUnion fun n ↦ ?_
    induction n with
    | zero => exact hE₁c
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact ih.union (ih.image p)
  have hE₂d : Dense E₂ := hE₁d.mono fun z hz ↦ mem_iUnion.mpr ⟨0, hz⟩
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out E₁ E₂ hE₁c hE₁d hE₂c hE₂d
  have hey : e y ∈ E₂ := by
    rw [← he]
    exact mem_image_of_mem e (mem_insert y E₀)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hey
  have hpey : p (e y) ∈ E₂ := by
    refine mem_iUnion.mpr ⟨n + 1, ?_⟩
    rw [Function.iterate_succ_apply']
    exact Or.inr ⟨e y, hn, rfl⟩
  rw [← he] at hpey
  obtain ⟨x, hxE₁, hxe⟩ := hpey
  have hxs : x ∈ strictIn y := (mem_strictIn_map_iff e x y).mp (by rw [hxe]; exact hp (e y))
  exact hE₁_no x hxE₁ hxs

/-- Every countable dense homogeneous, sober, strategically Rothberger space with a countable
network is locally arc-connected. -/
theorem locallyArcConnected_of_cdh_countableNetwork_strategicallyRothberger_sober
    {X : Type u} [TopologicalSpace X]
    [CountableDenseHomogeneousSpace X] [CountableNetwork X]
    [SoberSpace X] [hRoth : CoverGames.Wins .point .one .history X] :
    LocallyArcConnectedSpace X := by
  by_contra hNotLAC
  have : HereditarilySeparableSpace X := CountableNetwork.hereditarilySeparable
  have : HereditarilyLindelofSpace X := CountableNetwork.hereditarilyLindelof
  obtain ⟨D_X, hD_Xc, _, hD_Xd⟩ := exists_countable_dense_of_dense (dense_univ (X := X))
  have : SeparableSpace X := ⟨⟨D_X, hD_Xc, hD_Xd⟩⟩
  have : T1Space X := OpenProblems.Solutions.CdhSeparation.t1_of_separable_cdh
  have hNotCount : ¬ Countable X := fun hC ↦ by
    have : Countable X := hC
    have : DiscreteTopology X := discrete_of_countable_cdh
    exact hNotLAC locallyArcConnected_of_discrete
  have hExUncOrbit : ∃ x₀ : X, ¬ (orbit x₀).Countable := by
    by_contra! hall
    apply hNotCount
    refine countable_univ_iff.mp ((hD_Xc.biUnion fun d _ ↦ hall d).mono fun x _ ↦ ?_)
    have hOpen : IsOpen (orbit x) := isOpen_of_invariant (orbit_invariant x)
    obtain ⟨d, hdOrb, hdD⟩ := dense_iff_inter_open.mp hD_Xd (orbit x) hOpen ⟨x, mem_orbit_self x⟩
    exact mem_iUnion₂.mpr ⟨d, hdD, orbit_symm hdOrb⟩
  obtain ⟨x₀, hUncO⟩ := hExUncOrbit
  let O : Set X := orbit x₀
  have hO_closed : IsClosed O := isClosed_of_invariant (orbit_invariant x₀)
  have hO_notCount : ¬ Countable O := fun hC ↦ hUncO (Set.countable_coe_iff.mp hC)
  have : Nonempty O := ⟨⟨x₀, mem_orbit_self x₀⟩⟩
  have : HomogeneousSpace O := homogeneous_orbit x₀
  have : CountableDenseHomogeneousSpace O := cdh_orbit x₀
  have : CountableNetwork O := CountableNetwork.of_isInducing IsInducing.subtypeVal
  have : HereditarilySeparableSpace O := CountableNetwork.hereditarilySeparable
  have : HereditarilyLindelofSpace O := CountableNetwork.hereditarilyLindelof
  have hO_roth : CoverGames.Wins .point .one .history O := wins_of_isClosed hO_closed hRoth
  have hNoIso : ∀ a : O, ¬ IsOpen ({a} : Set O) := by
    intro a ha
    have hOpenSing : ∀ b : O, IsOpen ({b} : Set O) := fun b ↦ by
      obtain ⟨e, he⟩ := HomogeneousSpace.out a b
      have heq : e '' ({a} : Set O) = {b} := by rw [image_singleton, he]
      rw [← heq]
      exact e.isOpenMap _ ha
    obtain ⟨D_O, hD_Oc, _, hD_Od⟩ := exists_countable_dense_of_dense (dense_univ (X := O))
    have hUniv : D_O = univ := eq_univ_of_forall fun b ↦ by
      obtain ⟨c, hc1, hc2⟩ := dense_iff_inter_open.mp hD_Od {b} (hOpenSing b) ⟨b, rfl⟩
      rw [← mem_singleton_iff.mp hc1]
      exact hc2
    exact hO_notCount (countable_univ_iff.mp (by rw [← hUniv]; exact hD_Oc))
  have hIntNe : ∀ a : O, (interior (contacts a)).Nonempty := interior_contacts_nonempty hO_roth
  let y : O := ⟨x₀, mem_orbit_self x₀⟩
  let V : Set O := interior (strictIn y)
  have hVo : IsOpen V := isOpen_interior
  have hVne : V.Nonempty := interior_strictIn_nonempty hNoIso hIntNe y
  have hVpre : IsPreirreducible V := by
    intro W₁ W₂ hW₁ hW₂ ⟨x₁, hx₁V, hx₁W₁⟩ ⟨x₂, hx₂V, hx₂W₂⟩
    have hy₁ : y ∈ interior (contacts x₁) := (interior_subset hx₁V).2
    have hy₂ : y ∈ interior (contacts x₂) := (interior_subset hx₂V).2
    have h12 : x₂ ∈ contacts x₁ := contacts_of_inter_interior_nonempty ⟨y, hy₁, hy₂⟩
    obtain ⟨z, ⟨hzV, hzW₁⟩, ⟨_, hzW₂⟩⟩ :=
      mem_contacts_iff.mp h12 (V ∩ W₁) (V ∩ W₂) (hVo.inter hW₁) ⟨hx₁V, hx₁W₁⟩
        (hVo.inter hW₂) ⟨hx₂V, hx₂W₂⟩
    exact ⟨z, hzV, hzW₁, hzW₂⟩
  let W : Set X := Subtype.val '' V
  have hWne : W.Nonempty := hVne.image _
  have hWpre : IsPreirreducible W := by
    intro U₁ U₂ hU₁ hU₂ ⟨_, ⟨x₁, hx₁V, rfl⟩, hx₁U₁⟩ ⟨_, ⟨x₂, hx₂V, rfl⟩, hx₂U₂⟩
    obtain ⟨z, hzV, hzU₁, hzU₂⟩ := hVpre (Subtype.val ⁻¹' U₁) (Subtype.val ⁻¹' U₂)
      (hU₁.preimage continuous_subtypeVal) (hU₂.preimage continuous_subtypeVal)
      ⟨x₁, hx₁V, hx₁U₁⟩ ⟨x₂, hx₂V, hx₂U₂⟩
    exact ⟨z.val, ⟨z, hzV, rfl⟩, hzU₁, hzU₂⟩
  obtain ⟨z, hz⟩ := QuasiSober.sober (S := closure W)
    (IsIrreducible.closure ⟨hWne, hWpre⟩) isClosed_closure
  rw [IsGenericPoint, closure_singleton] at hz
  obtain ⟨a, haV⟩ := hVne
  have ha_eq : a.val = z := by
    have hmem : a.val ∈ closure W := subset_closure (mem_image_of_mem Subtype.val haV)
    rw [← hz] at hmem
    exact mem_singleton_iff.mp hmem
  have hV_eq : V = {a} := by
    ext b
    constructor
    · intro hbV
      have hb_eq : b.val = z := by
        have hmem : b.val ∈ closure W := subset_closure (mem_image_of_mem Subtype.val hbV)
        rw [← hz] at hmem
        exact mem_singleton_iff.mp hmem
      exact mem_singleton_iff.mpr (Subtype.ext (hb_eq.trans ha_eq.symm))
    · intro hb
      rw [mem_singleton_iff.mp hb]
      exact haV
  exact hNoIso a (by rw [← hV_eq]; exact hVo)

end TopologyByExample
