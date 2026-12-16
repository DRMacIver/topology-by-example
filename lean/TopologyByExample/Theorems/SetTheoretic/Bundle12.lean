/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.OrderIsoNat
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Connected.Basic
import Mathlib.Topology.Piecewise
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.Polish.Bundle16
public import TopologyByExample.Spaces.General.Bundle22
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorff.Bundle09
public import TopologyByExample.Spaces.CompactHausdorff.Bundle12
public import TopologyByExample.Spaces.CompactHausdorff.Bundle04
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorff.Bundle02
public import TopologyByExample.Spaces.CompactHausdorff.Bundle10
public import TopologyByExample.Spaces.CompactHausdorff.Bundle11
public import TopologyByExample.Spaces.CompactHausdorff.Bundle08
public import TopologyByExample.Spaces.CompactHausdorff.Bundle05
public import TopologyByExample.Spaces.CompactHausdorff.Bundle06
public import TopologyByExample.Spaces.CompactHausdorff.Bundle07
public import TopologyByExample.Spaces.GroupsAndActions.Bundle01
import all TopologyByExample.Spaces.GroupsAndActions.Bundle01
public import TopologyByExample.Spaces.Polish.Bundle12
public import TopologyByExample.Spaces.RealAndMetric.Bundle10
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.SetTheoretic.Bundle07
public import TopologyByExample.Spaces.SetTheoretic.Bundle04
public import TopologyByExample.Spaces.General.Bundle26
public import TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
import all TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.General.Bundle25
public import TopologyByExample.Spaces.GroupsAndActions.Bundle02
import all TopologyByExample.Spaces.GroupsAndActions.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Theorems.CompactHausdorff.Bundle05
import all TopologyByExample.Theorems.CompactHausdorff.Bundle07
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle17
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBase.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle03
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle12`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BingExampleGShrinking
section _Consolidated_001

/-!
# Normal spaces whose non-isolated points form a closed discrete set are shrinking

If `N` is a closed discrete set containing every non-isolated point of a normal space, every open
cover has a shrinking.  Apply this to Bing's Example G, where `N` is the set of principal points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatV2

variable {X : Type*} [TopologicalSpace X]

/-- A normal space with a closed discrete set containing all non-isolated points is shrinking. -/
theorem shrinkingSpace_of_normal_of_isolated [NormalSpace X] (N : Set X)
    (hNd : ∀ T ⊆ N, IsClosed T) (hiso : ∀ x ∉ N, IsOpen ({x} : Set X)) : ShrinkingSpace X := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hcov : ∀ x : X, ∃ u ∈ U, x ∈ u := fun x ↦
    mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hU]; trivial)
  choose f hfU hxf using hcov
  -- the points of `N` assigned to each member
  have hV : ∀ u ∈ U, ∃ V : Set X, IsOpen V ∧ {x ∈ N | f x = u} ⊆ V ∧ closure V ⊆ u := fun u hu ↦
    normal_exists_closure_subset (hNd _ fun x hx ↦ hx.1) (hUo u hu) fun x hx ↦ hx.2 ▸ hxf x
  choose! V hVo hNV hVcl using hV
  let R : Set X := (⋃ u ∈ U, V u)ᶜ
  have hRN : ∀ r ∈ R, r ∉ N := fun r hr hrN ↦
    hr (mem_iUnion₂.mpr ⟨f r, hfU r, hNV (f r) (hfU r) ⟨hrN, rfl⟩⟩)
  let T : Set X → Set X := fun u ↦ {r ∈ R | f r = u}
  have hTo : ∀ u, IsOpen (T u) := fun u ↦ by
    refine isOpen_iff_forall_mem_open.mpr fun r hr ↦ ⟨{r}, ?_, hiso r (hRN r hr.1), rfl⟩
    rintro _ rfl
    exact hr
  have hTc : ∀ u, closure (T u) ⊆ T u := by
    intro u y hy
    by_cases hyN : y ∈ N
    · exfalso
      have hyV : y ∈ V (f y) := hNV (f y) (hfU y) ⟨hyN, rfl⟩
      obtain ⟨r, hrV, hrT⟩ := mem_closure_iff.mp hy (V (f y)) (hVo (f y) (hfU y)) hyV
      exact hrT.1 (mem_iUnion₂.mpr ⟨f y, hfU y, hrV⟩)
    · obtain ⟨r, hr, hrT⟩ := mem_closure_iff.mp hy {y} (hiso y hyN) rfl
      obtain rfl : r = y := hr
      exact hrT
  refine ⟨fun u ↦ V u ∪ T u, fun u hu ↦ ⟨(hVo u hu).union (hTo u), ?_⟩, fun x ↦ ?_⟩
  · rw [closure_union]
    refine union_subset (hVcl u hu) ((hTc u).trans ?_)
    rintro r ⟨-, rfl⟩
    exact hxf r
  · by_cases hx : x ∈ R
    · exact ⟨f x, hfU x, Or.inr ⟨hx, rfl⟩⟩
    · obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp (not_not.mp hx)
      exact ⟨u, hu, Or.inl hxu⟩

end TopologyByExample.SatV2

namespace TopologyByExample.BingExampleG

/-- **Bing's Example G is shrinking**: it is normal and its non-isolated points form a closed
discrete set. -/
theorem shrinkingSpace : ShrinkingSpace Space := by
  have hd : DiscreteTopology (range point) :=
    isDiscrete_iff_discreteTopology.mp isDiscrete_principals
  have hc := isClosed_principals
  refine SatV2.shrinkingSpace_of_normal_of_isolated (range point) (fun T hT ↦ ?_)
    (fun x hx ↦ isOpen_singleton_of_not_principal hx)
  have h1 : IsClosed ((↑) ⁻¹' T : Set (range point)) := isClosed_discrete _
  have h2 := hc.isClosedEmbedding_subtypeVal.isClosedMap _ h1
  rwa [Subtype.image_preimage_coe, inter_eq_right.mpr hT] at h2

end TopologyByExample.BingExampleG

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BingSupport
section _Consolidated_002

/-!
# The finite-support obstruction in Bing's examples

A point which forces uncountably many coordinates into the support cannot be
approached from points of finite support by any linearly ordered net.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BingSupport

private theorem obstruction {X I : Type} [TopologicalSpace X] (f : X → Set I)
    (x : X) (P : Set I) (hu : ¬ P.Countable)
    (hc : x ∈ closure {y | (f y).Finite})
    (h : ∀ i ∈ P, ∀ᶠ y in 𝓝 x, i ∈ f y) :
    ¬ CountablyTightSpace X ∧ ¬ RadialSpace X := by
  constructor
  · intro ht
    obtain ⟨C, hs, hn, hx⟩ := ht.out _ _ hc
    apply hu
    refine (hn.biUnion fun y hy ↦ (show (f y).Finite from hs hy).countable).mono ?_
    intro i hi
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp hx _ (h i hi)
    exact mem_biUnion hy' hy
  intro hr
  obtain ⟨S, _, _, _, hs, ht⟩ := hr.out _ _ hc
  choose b hb using fun i : P ↦ eventually_atTop.mp (ht.eventually (h i i.property))
  have hi : P.Infinite := fun hf ↦ hu hf.countable
  let e := hi.natEmbedding
  have hj : (⋃ n, f (b (e n))).Countable :=
    countable_iUnion fun n ↦ (show (f (b (e n))).Finite from hs (b (e n)).property).countable
  obtain ⟨p,hp,hn⟩ := not_subset.mp (show ¬ P ⊆ ⋃ n, f (b (e n)) from fun h ↦ hu (hj.mono h))
  let a := b ⟨p,hp⟩
  have he : range (fun n ↦ (e n).val) ⊆ f a := by
    rintro _ ⟨n,rfl⟩
    exact hb (e n) a (le_of_not_ge fun h ↦ hn (mem_iUnion.mpr ⟨n,hb ⟨p,hp⟩ _ h⟩))
  exact (infinite_range_of_injective (Subtype.val_injective.comp e.injective))
    ((show (f a).Finite from hs a.property).subset he)

private theorem lift {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (he : IsEmbedding f) (h : ¬ CountablyTightSpace X ∧ ¬ RadialSpace X) :
    ¬ CountablyTightSpace Y ∧ ¬ RadialSpace Y :=
  ⟨fun _ ↦ h.1 (CompactHausdorff.countablyTightSpace_of_embedding he),
   fun _ ↦ h.2 (CompactHausdorff.radialSpace_of_embedding he)⟩

open BingExampleG in
private theorem michael : ¬ CountablyTightSpace Michael ∧ ¬ RadialSpace Michael := by
  apply obstruction (fun y ↦ y.val.support) (mPoint 0) _ (not_countable_support_point 0)
  · apply (mem_closure_iff_nhds_basis (nhds_mPoint 0)).mpr
    intro F _
    exact ⟨truncate (point 0) F, F.finite_toSet.subset inter_subset_right,
      truncate_mem_cyl _ (Finset.Subset.refl F)⟩
  intro q hq
  filter_upwards [(nhds_mPoint 0).mem_of_mem (i := {q}) trivial] with y hy
  exact (hy q (Finset.mem_singleton_self _)).mpr hq

open BingExampleH in
private theorem exampleH : ¬ CountablyTightSpace Space ∧ ¬ RadialSpace Space := by
  classical
  apply obstruction (fun y ↦ {q | y.value q % 2 = 1}) (point 0) _
    (BingExampleG.not_countable_support_point 0)
  · apply (mem_closure_iff_nhds_basis (nhds_point 0)).mpr
    rintro ⟨F,n⟩ _
    let y : Space := ⟨fun q ↦ 2 * (n+2) + if q ∈ F then (point 0).value q else 0⟩
    refine ⟨y,F.finite_toSet.subset ?_,Or.inr ⟨fun q ↦ ?_,fun q hq ↦ ?_⟩⟩
    · intro q hq
      by_contra hn
      change y.value q % 2 = 1 at hq
      change q ∉ F at hn
      simp [y,hn] at hq
    · dsimp [y]
      omega
    · change q ∈ F at hq
      simp [y,hq,Nat.add_mod]
  intro q hq
  change (0 : ℝ) ∈ q at hq
  filter_upwards [(nhds_point 0).mem_of_mem (i := ({q},0)) trivial] with y hy
  rcases hy with he | he
  · rw [show y = point 0 from he]
    simp [point,hq]
  rw [he.2 q (Finset.mem_singleton_self _)]
  simp [point,hq]

theorem michael_not_tight : ¬ CountablyTightSpace BingExampleG.Michael :=
  michael.1

theorem michael_not_radial : ¬ RadialSpace BingExampleG.Michael :=
  michael.2

theorem g_not_tight : ¬ CountablyTightSpace BingExampleG.Space :=
  (lift IsEmbedding.subtypeVal michael).1

theorem g_not_radial : ¬ RadialSpace BingExampleG.Space :=
  (lift IsEmbedding.subtypeVal michael).2

theorem h_not_tight : ¬ CountablyTightSpace BingExampleH.Space :=
  exampleH.1

theorem h_not_radial : ¬ RadialSpace BingExampleH.Space :=
  exampleH.2

theorem arc_not_tight : ¬ CountablyTightSpace BingHArcSpace :=
  (lift CompleteArcSpace.isClosedEmbedding_vertex.isEmbedding exampleH).1

theorem arc_not_radial : ¬ RadialSpace BingHArcSpace :=
  (lift CompleteArcSpace.isClosedEmbedding_vertex.isEmbedding exampleH).2

theorem bernstein_not_tight : ¬ CountablyTightSpace BingHBernsteinSpace :=
  (lift CompleteBernsteinSpace.isClosedEmbedding_vertex.isEmbedding exampleH).1

theorem bernstein_not_radial : ¬ RadialSpace BingHBernsteinSpace :=
  (lift CompleteBernsteinSpace.isClosedEmbedding_vertex.isEmbedding exampleH).2

theorem bouquet_not_tight : ¬ CountablyTightSpace KnasterBingHBouquet :=
  (lift KnasterDowkerBouquet.isClosedEmbedding_base.isEmbedding exampleH).1

theorem bouquet_not_radial : ¬ RadialSpace KnasterBingHBouquet :=
  (lift KnasterDowkerBouquet.isClosedEmbedding_base.isEmbedding exampleH).2

theorem bridge_not_tight : ¬ CountablyTightSpace BridgeProfiles.BingH :=
  (lift BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding exampleH).1

end TopologyByExample.BingSupport

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CHPunctureNonnormal
section _Consolidated_003

/-!
# Under CH every puncture of the remainder is nonnormal

A constructed surjection onto the compact ordinal square has a nowhere
dense P-set as its corner fibre. Collapsing this fibre gives another copy
of the remainder with a P-point whose puncture maps properly onto the
deleted ordinal square. P-point homogeneity and the closed-copy theorem
then give the result at every point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal OnePoint
namespace TopologyByExample.StoneCechRemainder
open SpecialPoints

/-- A remainder surjection onto the ordinal square has a nonnormal corner-fibre complement. -/
theorem not_normalSpace_corner_complement
    {f : StoneCechRemainder → DeletedOrdinalSquare.Compactification}
    (hf : Continuous f) (hs : Function.Surjective f) :
    ¬NormalSpace ↥((f ⁻¹' {((⊤, ⊤) : DeletedOrdinalSquare.Compactification)})ᶜ) := by
  intro hn
  let S : Set DeletedOrdinalSquare.Compactification := {(⊤, ⊤)}ᶜ
  let : NormalSpace ↥(f ⁻¹' S) := hn
  have hp := isProperMap_restrictPreimage_of_compact hf S
  have hsur := hs.restrictPreimage S
  have : NormalSpace DeletedOrdinalSquare :=
    normalSpace_of_closed_continuous_surjective hp.continuous hp.isClosedMap hsur
  exact DeletedOrdinalSquare.not_normalSpace this

/-- Under CH at least one P-point has a nonnormal puncture. -/
theorem exists_pPoint_nonnormal_puncture (hCH : continuum.{0} = aleph 1) :
    ∃ p : StoneCechRemainder, IsPPoint p ∧ ¬NormalSpace (Punctured p) := by
  obtain ⟨f, hf, hs, hi⟩ := DeletedOrdinalSquare.exists_surjection_thin_corner hCH
  let F := f ⁻¹' {((⊤, ⊤) : DeletedOrdinalSquare.Compactification)}
  have hF : IsClosed F := isClosed_singleton.preimage hf
  have hn : F.Nonempty := by
    obtain ⟨x, hx⟩ := hs (⊤, ⊤)
    exact ⟨x, hx⟩
  have hp : IsPSet F := DeletedOrdinalSquare.isPPoint_corner.isPSet_fibre hf hf.isClosedMap
  obtain ⟨⟨e⟩, hpe⟩ := ClosedSetCollapse.exists_homeomorph_remainder hCH hF hn hp hi
  refine ⟨e ∞, hpe.homeomorph e, ?_⟩
  intro hnormal
  let ep := puncturedHomeomorph e ∞
  have : NormalSpace (Punctured (∞ : ClosedSetCollapse.Space F)) := ep.symm.normalSpace
  have : NormalSpace ↥(Fᶜ) := (onePointPunctureHomeomorph ↥(Fᶜ)).symm.normalSpace
  exact not_normalSpace_corner_complement hf hs this

/-- Under CH removing any P-point leaves a nonnormal space. -/
theorem not_normalSpace_pPoint_puncture (hCH : continuum.{0} = aleph 1)
    {p : StoneCechRemainder} (hp : IsPPoint p) : ¬NormalSpace (Punctured p) := by
  obtain ⟨q, hq, hqn⟩ := exists_pPoint_nonnormal_puncture hCH
  obtain ⟨e, he⟩ := exists_homeomorph_pPoints hCH hp hq
  intro hn
  have hnorm : NormalSpace (Punctured (e p)) := (puncturedHomeomorph e p).normalSpace
  rw [he] at hnorm
  exact hqn hnorm

/-- Assuming CH, deleting any point of the canonical remainder gives a nonnormal space. -/
theorem not_normalSpace_puncture_of_ch (hCH : continuum.{0} = aleph 1)
    (p : StoneCechRemainder) : ¬NormalSpace (Punctured p) := by
  obtain ⟨K, hK, ⟨e⟩, hpK, hpp⟩ := exists_closed_pPoint_copy hCH p
  intro hn
  have : NormalSpace (Punctured (⟨p, hpK⟩ : K)) := normalSpace_closed_puncture hK hpK
  have hnorm : NormalSpace (Punctured (e ⟨p, hpK⟩)) :=
    (puncturedHomeomorph e ⟨p, hpK⟩).normalSpace
  exact not_normalSpace_pPoint_puncture hCH (hpp.homeomorph e) hnorm

end TopologyByExample.StoneCechRemainder

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CardinalityOnlyMainClosures
section _Consolidated_004

/-!
# Cardinality closures for base spaces

This file provides Lean proofs closing the remaining main-property cardinality cells
(`cardinality-c`, `cardinality-less-than-c`, and `cardinality-at-most-2-to-c`) for
base spaces whose only remaining unknown main properties are cardinality properties.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function TopologicalSpace Filter Topology
open scoped Cardinal

namespace TopologyByExample.CardinalityOnlyMainClosures

/-! ## General helper lemmas -/

/-- Under CH, every uncountable type of cardinality at most `𝔠` has cardinality `𝔠`. -/
theorem mk_eq_continuum_of_ch_of_not_countable_of_le {X : Type}
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (hnc : ¬ Countable X) (hle : #X ≤ 𝔠) : #X = 𝔠 := by
  have hgt : ℵ₀ < #X := by
    by_contra h
    exact hnc (Cardinal.mk_le_aleph0_iff.1 (not_lt.1 h))
  have hge : ℵ₁ ≤ #X := Cardinal.aleph_one_le_iff.2 hgt
  exact le_antisymm hle (hCH ▸ hge)

/-- If `#X = ℵ₁` and CH fails, then `#X < 𝔠`. -/
theorem mk_lt_continuum_of_eq_aleph_one_of_not_ch {X : Type}
    (hcard : #X = ℵ₁) (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) : #X < 𝔠 := by
  rw [hcard]
  exact lt_of_le_of_ne Cardinal.aleph_one_le_continuum hnotCH.symm

/-- Every nontrivial connected compact Hausdorff space has cardinality at least `𝔠`. -/
theorem continuum_le_mk_of_connected_compact_t2 {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [ConnectedSpace X] [Nontrivial X] : 𝔠 ≤ #X := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨f, hf0, hf1, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := a)) (isClosed_singleton (x := b))
    (Set.disjoint_singleton.2 hab)
  have hsub : Icc (0 : ℝ) 1 ⊆ range f := by
    have hconn : IsPreconnected (range f) := by
      rw [← image_univ]
      exact isPreconnected_univ.image f f.continuous.continuousOn
    have h0 : (0 : ℝ) ∈ range f := ⟨a, hf0 (mem_singleton a)⟩
    have h1 : (1 : ℝ) ∈ range f := ⟨b, hf1 (mem_singleton b)⟩
    exact hconn.Icc_subset h0 h1
  calc
    𝔠 = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real zero_lt_one).symm
    _ ≤ #(range f) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ #X := Cardinal.mk_range_le

/-- The compact Suslin interval `SuslinCantorCone.Height L` has cardinality at least `𝔠`. -/
theorem continuum_le_mk_suslinBase (L : SuslinLine.StandardLine) :
    𝔠 ≤ #(SuslinDoubleArrow.Base L) := by
  have : CompactSpace (SuslinDoubleArrow.Base L) := inferInstance
  have : T2Space (SuslinDoubleArrow.Base L) := inferInstance
  have : ConnectedSpace (SuslinDoubleArrow.Base L) := inferInstance
  have : Nontrivial (SuslinDoubleArrow.Base L) :=
    ⟨⟨⊥, ⊤, ne_of_lt (SuslinDoubleArrow.bot_lt_top_base L)⟩⟩
  exact continuum_le_mk_of_connected_compact_t2

/-- In a compact Hausdorff space with no nontrivial convergent sequence, every infinite closed
subset contains two disjoint infinite closed subsets. -/
private theorem exists_disjoint_infinite_isClosed_subsets {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hno : ¬ HasNontrivialConvergentSequence X)
    {F : Set X} (hFc : IsClosed F) (hFinf : F.Infinite) :
    ∃ F₀ F₁ : Set X, IsClosed F₀ ∧ IsClosed F₁ ∧ F₀ ⊆ F ∧ F₁ ⊆ F ∧
      Disjoint F₀ F₁ ∧ F₀.Infinite ∧ F₁.Infinite := by
  classical
  have exists_acc_of_inf : ∀ {S : Set X}, IsClosed S → S.Infinite →
      ∃ x ∈ S, ∀ U, IsOpen U → x ∈ U → (S ∩ U).Infinite := by
    intro S hSc hSinf
    by_contra hnone
    push Not at hnone
    have hcov : S ⊆ ⋃ x : S, (Classical.choose (hnone x.val x.property)) := fun x hx ↦
      mem_iUnion.2 ⟨⟨x, hx⟩, (Classical.choose_spec (hnone x hx)).2.1⟩
    obtain ⟨t, ht⟩ := hSc.isCompact.elim_finite_subcover
      (fun x : S ↦ Classical.choose (hnone x.val x.property))
      (fun x ↦ (Classical.choose_spec (hnone x.val x.property)).1) hcov
    have hfin : S.Finite := by
      refine (t.finite_toSet.biUnion fun x _ ↦
        (Classical.choose_spec (hnone x.val x.property)).2.2).subset ?_
      intro y hy
      obtain ⟨x, hxt, hyU⟩ := mem_iUnion₂.1 (ht hy)
      exact mem_iUnion₂.2 ⟨x, hxt, hy, hyU⟩
    exact hSinf hfin
  obtain ⟨x₀, hx₀F, hx₀⟩ := exists_acc_of_inf hFc hFinf
  have hex2 : ∃ x₁ ∈ F, x₁ ≠ x₀ ∧ ∀ U, IsOpen U → x₁ ∈ U → (F ∩ U).Infinite := by
    by_contra huniq
    push Not at huniq
    have hinf_diff : (F \ {x₀}).Infinite := hFinf.sdiff (finite_singleton x₀)
    have : Infinite ↥(F \ {x₀}) := hinf_diff.to_subtype
    let seq : ℕ ↪ ↥(F \ {x₀}) := Infinite.natEmbedding ↥(F \ {x₀})
    apply hno
    refine ⟨fun n ↦ (seq n).val, x₀, fun m n h ↦ seq.injective (Subtype.ext h), ?_⟩
    rw [tendsto_nhds]
    intro U hUo hx₀U
    have hrest_closed : IsClosed (F \ U) := hFc.sdiff hUo
    have hrest_fin : (F \ U).Finite := by
      by_contra hrest_inf
      obtain ⟨x₁, hx₁, hx₁acc⟩ := exists_acc_of_inf hrest_closed hrest_inf
      have hx₁ne : x₁ ≠ x₀ := fun h ↦ hx₁.2 (h ▸ hx₀U)
      obtain ⟨V, hVo, hx₁V, hVfin⟩ := huniq x₁ hx₁.1 hx₁ne
      exact hx₁acc V hVo hx₁V (hVfin.subset fun z ⟨hz1, hz2⟩ ↦ ⟨hz1.1, hz2⟩)
    have hbad : {n : ℕ | (seq n).val ∉ U}.Finite :=
      (hrest_fin.preimage (fun m _ n _ hmn ↦ seq.injective (Subtype.ext hmn))).subset
        fun n hn ↦ ⟨(seq n).property.1, hn⟩
    obtain ⟨N, hN⟩ := hbad.bddAbove
    exact Filter.eventually_atTop.2 ⟨N + 1, fun n hn ↦ by
      by_contra hnu
      exact absurd (hN hnu) (by omega)⟩
  obtain ⟨x₁, hx₁F, hx₁ne, hx₁⟩ := hex2
  obtain ⟨U₀, U₁, hU₀o, hU₁o, hx₀U₀, hx₁U₁, hdisjU⟩ := t2_separation hx₁ne.symm
  obtain ⟨K₀, hK₀nhds, hK₀c, hK₀U₀⟩ := exists_mem_nhds_isClosed_subset (hU₀o.mem_nhds hx₀U₀)
  obtain ⟨K₁, hK₁nhds, hK₁c, hK₁U₁⟩ := exists_mem_nhds_isClosed_subset (hU₁o.mem_nhds hx₁U₁)
  obtain ⟨V₀, hV₀K₀, hV₀o, hx₀V₀⟩ := mem_nhds_iff.1 hK₀nhds
  obtain ⟨V₁, hV₁K₁, hV₁o, hx₁V₁⟩ := mem_nhds_iff.1 hK₁nhds
  refine ⟨F ∩ K₀, F ∩ K₁, hFc.inter hK₀c, hFc.inter hK₁c, inter_subset_left, inter_subset_left,
    hdisjU.mono (inter_subset_right.trans hK₀U₀) (inter_subset_right.trans hK₁U₁),
    (hx₀ V₀ hV₀o hx₀V₀).mono (inter_subset_inter_right F hV₀K₀),
    (hx₁ V₁ hV₁o hx₁V₁).mono (inter_subset_inter_right F hV₁K₁)⟩

/-- Every infinite compact Hausdorff space with no nontrivial convergent sequence has cardinality
at least `𝔠`. -/
theorem continuum_le_mk_of_compact_t2_no_conv_seq {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Infinite X] (hno : ¬ HasNontrivialConvergentSequence X) :
    𝔠 ≤ #X := by
  classical
  let Good := {F : Set X // IsClosed F ∧ F.Infinite}
  let splitLeft : Good → Good := fun F ↦
    let h := exists_disjoint_infinite_isClosed_subsets hno F.property.1 F.property.2
    ⟨h.choose, h.choose_spec.choose_spec.1, h.choose_spec.choose_spec.2.2.2.2.2.1⟩
  let splitRight : Good → Good := fun F ↦
    let h := exists_disjoint_infinite_isClosed_subsets hno F.property.1 F.property.2
    ⟨h.choose_spec.choose, h.choose_spec.choose_spec.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2⟩
  have hL_sub : ∀ F : Good, (splitLeft F).val ⊆ F.val := fun F ↦
    (exists_disjoint_infinite_isClosed_subsets hno F.property.1
      F.property.2).choose_spec.choose_spec.2.2.1
  have hR_sub : ∀ F : Good, (splitRight F).val ⊆ F.val := fun F ↦
    (exists_disjoint_infinite_isClosed_subsets hno F.property.1
      F.property.2).choose_spec.choose_spec.2.2.2.1
  have hLR_disj : ∀ F : Good, Disjoint (splitLeft F).val (splitRight F).val := fun F ↦
    (exists_disjoint_infinite_isClosed_subsets hno F.property.1
      F.property.2).choose_spec.choose_spec.2.2.2.2.1
  let root : Good := ⟨Set.univ, isClosed_univ, infinite_univ⟩
  let tree : (ℕ → Bool) → ℕ → Good := fun b ↦
    Nat.rec root fun n cur ↦ if b n then splitRight cur else splitLeft cur
  have htree_anti : ∀ b : ℕ → Bool, Antitone fun n ↦ (tree b n).val := by
    intro b
    refine antitone_nat_of_succ_le fun n ↦ ?_
    change (if b n then splitRight (tree b n) else splitLeft (tree b n)).val ⊆ (tree b n).val
    split_ifs
    · exact hR_sub _
    · exact hL_sub _
  have hne : ∀ b : ℕ → Bool, (⋂ n, (tree b n).val).Nonempty := fun b ↦
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ (tree b n).val)
      (fun n ↦ htree_anti b (Nat.le_succ n))
      (fun n ↦ (tree b n).property.2.nonempty)
      (tree b 0).property.1.isCompact
      (fun n ↦ (tree b n).property.1)
  choose Φ hΦ using hne
  have hΦ_inj : Injective Φ := by
    intro b₁ b₂ hEq
    by_contra hne_b
    have hex : ∃ n, b₁ n ≠ b₂ n := by
      by_contra hall; push Not at hall; exact hne_b (funext hall)
    let n := Nat.find hex
    have hn_ne : b₁ n ≠ b₂ n := Nat.find_spec hex
    have hprefix : ∀ k ≤ n, tree b₁ k = tree b₂ k := by
      intro k hk
      induction k with
      | zero => rfl
      | succ m ih =>
        have hm : m < n := Nat.lt_of_succ_le hk
        have hbm : b₁ m = b₂ m := not_not.1 (Nat.find_min hex hm)
        change (if b₁ m then splitRight (tree b₁ m) else splitLeft (tree b₁ m)) =
          (if b₂ m then splitRight (tree b₂ m) else splitLeft (tree b₂ m))
        rw [hbm, ih (le_of_lt hm)]
    have hsame : tree b₁ n = tree b₂ n := hprefix n le_rfl
    have h1 : Φ b₁ ∈ (tree b₁ (n + 1)).val := mem_iInter.1 (hΦ b₁) (n + 1)
    have h2 : Φ b₁ ∈ (tree b₂ (n + 1)).val := hEq ▸ mem_iInter.1 (hΦ b₂) (n + 1)
    change Φ b₁ ∈ (if b₁ n then splitRight (tree b₁ n) else splitLeft (tree b₁ n)).val at h1
    change Φ b₁ ∈ (if b₂ n then splitRight (tree b₂ n) else splitLeft (tree b₂ n)).val at h2
    rw [← hsame] at h2
    cases hb1 : b₁ n <;> cases hb2 : b₂ n
    · exact hn_ne (hb1.trans hb2.symm)
    · simp only [hb1, Bool.false_eq_true, ite_false] at h1
      simp only [hb2, ite_true] at h2
      exact disjoint_left.1 (hLR_disj (tree b₁ n)) h1 h2
    · simp only [hb1, ite_true] at h1
      simp only [hb2, Bool.false_eq_true, ite_false] at h2
      exact disjoint_left.1 (hLR_disj (tree b₁ n)) h2 h1
    · exact hn_ne (hb1.trans hb2.symm)
  have hcantor : #(ℕ → Bool) = 𝔠 := by
    rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.two_power_aleph0]
  exact hcantor ▸ Cardinal.mk_le_of_injective hΦ_inj

/-! ## 1. `cantor-cube-omega-one` -/

/-- `{0, 1}^{ω₁}` does not have cardinality strictly less than `𝔠`. -/
theorem cantorCubeOmegaOne_not_cardinalityLessThanContinuum :
    ¬ #(CantorCubeOmegaOne.Space) < 𝔠 := by
  have hge : 𝔠 ≤ #(CantorCubeOmegaOne.Space) := by
    change 𝔠 ≤ #(OmegaOne → Bool)
    rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
      OrdinalCardinalities.omegaOne, ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) (le_of_lt Cardinal.aleph0_lt_aleph_one)
  exact not_lt_of_ge hge

/-- Under `2^{ℵ₁} = 𝔠`, `{0, 1}^{ω₁}` has cardinality `𝔠`. -/
theorem cantorCubeOmegaOne_cardinalityContinuum_of_two_pow_aleph_one
    (h : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    #(CantorCubeOmegaOne.Space) = 𝔠 := by
  change #(OmegaOne → Bool) = 𝔠
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
    OrdinalCardinalities.omegaOne]
  exact h

/-- Under `2^{ℵ₁} ≠ 𝔠`, `{0, 1}^{ω₁}` does not have cardinality `𝔠`. -/
theorem cantorCubeOmegaOne_not_cardinalityContinuum_of_two_pow_aleph_one_ne
    (h : ¬ ((2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    ¬ (#(CantorCubeOmegaOne.Space) = 𝔠) := by
  change ¬ (#(OmegaOne → Bool) = 𝔠)
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
    OrdinalCardinalities.omegaOne]
  exact h

/-! ## 2. `cantor-cube-two-to-c` -/

/-- `{0, 1}^{2^𝔠}` has cardinality strictly greater than `2^𝔠`. -/
theorem cantorCubeTwoToC_not_cardinalityAtMostTwoToC :
    ¬ (#(CantorCubeTwoToC.Space) ≤ 2 ^ 𝔠) := by
  change ¬ (#(Set ℝ → Bool) ≤ 2 ^ 𝔠)
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_set, Cardinal.mk_real,
    Cardinal.lift_id, Cardinal.lift_id]
  exact not_le_of_gt (Cardinal.cantor (2 ^ 𝔠))

/-! ## 3. `ch-compact-s-space` -/

/-- Under CH, the compact S-space has cardinality `𝔠`. -/
theorem chCompactSSpace_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(CHCompactSSpace.Space hCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(CHCompactSSpace.Space hCH) := by
    have hcantor : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact hcantor ▸ Cardinal.mk_le_of_injective (CHCompactSSpace.inrPt_injective (hCH := hCH))
  exact le_antisymm (CHCompactSSpace.cardinalityAtMostContinuum (hCH := hCH)) hge

/-! ## 4. `ch-sequential-scattered-s` -/

/-- Under CH, the sequential scattered S-space has cardinality `𝔠`. -/
theorem chSequentialScatteredS_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(ChSequentialScatteredS.Space hCH) = 𝔠 :=
  mk_eq_continuum_of_ch_of_not_countable_of_le hCH
    (ChSequentialScatteredS.not_countable hCH)
    (ChSequentialScatteredS.cardinalityAtMostContinuum hCH)

/-! ## 5. `closed-ordinal-c-plus` -/

/-- `[0, 𝔠⁺]` has cardinality at most `2^𝔠`. -/
theorem closedOrdinalCPlus_cardinalityAtMostTwoToC :
    #(ClosedOrdinalCPlus.Space) ≤ 2 ^ 𝔠 := by
  change #(WithTop ClosedOrdinalCPlus.CPlus) ≤ 2 ^ 𝔠
  have hcp : #ClosedOrdinalCPlus.CPlus ≤ 2 ^ 𝔠 := by
    have hinj : Injective (Subtype.val : ClosedOrdinalCPlus.CPlus → Set ℝ) := Subtype.val_injective
    calc
      #ClosedOrdinalCPlus.CPlus ≤ #(Set ℝ) := Cardinal.mk_le_of_injective hinj
      _ = 2 ^ 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_real]
  have h2inf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    le_of_lt (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor 𝔠))
  have e : WithTop ClosedOrdinalCPlus.CPlus ≃ Option ClosedOrdinalCPlus.CPlus := Equiv.refl _
  rw [Cardinal.mk_congr e, Cardinal.mk_option]
  exact Cardinal.add_le_of_le h2inf hcp (le_trans (by norm_num : (1 : Cardinal.{0}) ≤ ℵ₀) h2inf)

/-! ## 6. `complete-metric-biconnected-space` -/

/-- Under CH, the complete metric biconnected space has cardinality `𝔠`. -/
theorem completeMetricBiconnected_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(CompleteMetricBiconnected.Space hCH) = 𝔠 := by
  have hle : #(CompleteMetricBiconnected.Space hCH) ≤ 𝔠 := by
    have hcarrier : #MillerPlane.carrier ≤ 𝔠 := by
      calc
        #MillerPlane.carrier ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective Subtype.val_injective
        _ = 𝔠 := by
          rw [Cardinal.mk_prod, Cardinal.mk_real]
          simp only [Cardinal.lift_id]
          exact Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
    have hidx : #(Conj5Complete.Index hCH Conj5ThinSeed.actualStripData) ≤ 𝔠 := by
      obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense Conj5ThinSeed.Horizontal
      let Φ : Conj5Complete.Index hCH Conj5ThinSeed.actualStripData → (D → MillerPlane.carrier) :=
        fun P x ↦ (P.homeomorph x.val).val
      have hΦ : Injective Φ := by
        intro P Q hPQ
        have hcontP : Continuous (fun x : Conj5ThinSeed.Horizontal ↦ (P.homeomorph x).val) :=
          continuous_subtypeVal.comp P.homeomorph.continuous
        have hcontQ : Continuous (fun x : Conj5ThinSeed.Horizontal ↦ (Q.homeomorph x).val) :=
          continuous_subtypeVal.comp Q.homeomorph.continuous
        have heq_fun : (fun x ↦ (P.homeomorph x).val) = (fun x ↦ (Q.homeomorph x).val) :=
          Continuous.ext_on hDd hcontP hcontQ fun x hx ↦ congrFun hPQ ⟨x, hx⟩
        have hpts : P.piece.points = Q.piece.points := by
          ext y
          constructor
          · intro hy
            obtain ⟨x, hx⟩ := P.homeomorph.surjective ⟨y, hy⟩
            have h1 : (P.homeomorph x).val = y := congrArg Subtype.val hx
            rw [← h1, congrFun heq_fun x]
            exact (Q.homeomorph x).property
          · intro hy
            obtain ⟨x, hx⟩ := Q.homeomorph.surjective ⟨y, hy⟩
            have h1 : (Q.homeomorph x).val = y := congrArg Subtype.val hx
            rw [← h1, ← congrFun heq_fun x]
            exact (P.homeomorph x).property
        rcases P with ⟨⟨p1, p2, p3, p4, p5⟩, psub, phom, pcore⟩
        rcases Q with ⟨⟨q1, q2, q3, q4, q5⟩, qsub, qhom, qcore⟩
        dsimp only at hpts heq_fun
        subst hpts
        have hhom : phom = qhom := Homeomorph.ext fun x ↦ Subtype.ext (congrFun heq_fun x)
        subst hhom
        rfl
      have hD : #D ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 hDc
      calc
        #(Conj5Complete.Index hCH Conj5ThinSeed.actualStripData)
            ≤ #(D → MillerPlane.carrier) := Cardinal.mk_le_of_injective hΦ
        _ = (#MillerPlane.carrier) ^ #D := by
          rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ 𝔠 ^ ℵ₀ :=
          (Cardinal.power_le_power_right hcarrier).trans
            (Cardinal.power_le_power_left Cardinal.continuum_ne_zero hD)
        _ = 𝔠 := Cardinal.continuum_power_aleph0
    have hcopies : #(Conj5Complete.Copies hCH) ≤ 𝔠 := by
      change #(Conj5Complete.Index hCH Conj5ThinSeed.actualStripData × ℝ) ≤ 𝔠
      rw [Cardinal.mk_prod, Cardinal.mk_real]
      simp only [Cardinal.lift_id]
      exact (mul_le_mul_left hidx 𝔠).trans
        (le_of_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le))
    have hpiece : ∀ i : Conj5Complete.Copies hCH, #(Conj5Complete.Piece hCH i) ≤ 𝔠 := by
      intro i
      change #(MetricAmalgam.Padding
        (Conj5CompletePieces.Normalized i.1) Conj5Carrier.core.points i.1.labels) ≤ 𝔠
      have hnorm : #(Conj5CompletePieces.Normalized i.1) ≤ 𝔠 := by
        have e := (Conj5CompletePieces.normalizedHomeomorph i.1).toEquiv
        rw [Cardinal.mk_congr e]
        exact (Cardinal.mk_le_of_injective Subtype.val_injective).trans (by
          change #(Conj5ThinSeed.Horizontal × ℝ) ≤ 𝔠
          rw [Cardinal.mk_prod, Cardinal.mk_real]
          simp only [Cardinal.lift_id]
          have hH : #Conj5ThinSeed.Horizontal ≤ 𝔠 := by
            have : Countable (TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) :=
              inferInstance
            have hsc : #(TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) ≤ ℵ₀ :=
              Cardinal.mk_le_aleph0
            let ψ : Conj5ThinSeed.Horizontal →
                Set (TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) :=
              fun x ↦ {U | x ∈ U.val}
            have hψ : Injective ψ := by
              intro x y hxy
              refine Inseparable.eq (inseparable_iff_forall_isOpen.2 fun U hUo ↦ ?_)
              constructor
              · intro hx
                obtain ⟨V, hVB, hxV, hVU⟩ :=
                  (TopologicalSpace.isBasis_countableBasis _).isOpen_iff.1 hUo x hx
                exact hVU (show (⟨V, hVB⟩ : _) ∈ ψ y from hxy ▸ hxV)
              · intro hy
                obtain ⟨V, hVB, hyV, hVU⟩ :=
                  (TopologicalSpace.isBasis_countableBasis _).isOpen_iff.1 hUo y hy
                exact hVU (show (⟨V, hVB⟩ : _) ∈ ψ x from hxy.symm ▸ hyV)
            calc
              #Conj5ThinSeed.Horizontal
                  ≤ #(Set (TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal)) :=
                Cardinal.mk_le_of_injective hψ
              _ = 2 ^ #(TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) := Cardinal.mk_set
              _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left (by norm_num) hsc
              _ = 𝔠 := Cardinal.two_power_aleph0
          exact (mul_le_mul_left hH 𝔠).trans
            (le_of_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)))
      have hcore : #(MetricAmalgam.DiscreteCore ↥(i.1.labelsᶜ)) ≤ 𝔠 := by
        have : Countable Conj5Carrier.core.points := Conj5Carrier.core.countable.to_subtype
        have : Countable (MetricAmalgam.DiscreteCore ↥(i.1.labelsᶜ)) :=
          Countable.of_equiv ↥(i.1.labelsᶜ) MetricAmalgam.DiscreteCore.equiv.symm
        exact Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le
      have esum : MetricAmalgam.Padding
          (Conj5CompletePieces.Normalized i.1) Conj5Carrier.core.points i.1.labels ≃
          Conj5CompletePieces.Normalized i.1 ⊕
            MetricAmalgam.DiscreteCore ↥(i.1.labelsᶜ) :=
        { toFun := fun x ↦ x.val
          invFun := fun x ↦ ⟨x⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl }
      rw [Cardinal.mk_congr esum, Cardinal.mk_sum]
      simp only [Cardinal.lift_id]
      exact Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hnorm hcore
    have hsurj : Surjective (fun p : Σ i : Conj5Complete.Copies hCH, Conj5Complete.Piece hCH i ↦
        MetricAmalgam.ofPiece (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH) p.1 p.2) := by
      intro x
      obtain ⟨i, y, rfl⟩ := MetricAmalgam.exists_piece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) x
      exact ⟨⟨i, y⟩, rfl⟩
    calc
      #(CompleteMetricBiconnected.Space hCH)
          ≤ #(Σ i : Conj5Complete.Copies hCH, Conj5Complete.Piece hCH i) :=
        Cardinal.mk_le_of_surjective hsurj
      _ = Cardinal.sum (fun i ↦ #(Conj5Complete.Piece hCH i)) := Cardinal.mk_sigma _
      _ ≤ #(Conj5Complete.Copies hCH) * 𝔠 := by
        calc
          Cardinal.sum (fun i ↦ #(Conj5Complete.Piece hCH i))
              ≤ Cardinal.sum (fun _ : Conj5Complete.Copies hCH ↦ 𝔠) :=
            Cardinal.sum_le_sum _ _ hpiece
          _ = #(Conj5Complete.Copies hCH) * 𝔠 := by simp
      _ ≤ 𝔠 * 𝔠 := mul_le_mul_left hcopies 𝔠
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
  have hnc : ¬ Countable (CompleteMetricBiconnected.Space hCH) := by
    intro hcnt
    have : SeparableSpace (CompleteMetricBiconnected.Space hCH) := inferInstance
    exact CompleteMetricBiconnected.not_separableSpace hCH this
  exact mk_eq_continuum_of_ch_of_not_countable_of_le hCH hnc hle

/-! ## 7. `first-countable-corson-non-eberlein` -/

/-- The first-countable Corson non-Eberlein compactum has cardinality `𝔠`. -/
theorem firstCountableCorsonNonEberlein_cardinalityContinuum :
    #(FirstCountableCorsonNonEberlein.Space) = 𝔠 := by
  have hge : 𝔠 ≤ #(FirstCountableCorsonNonEberlein.Space) := by
    let emb : (ℕ → Bool) → FirstCountableCorsonNonEberlein.Space := fun b ↦
      ⟨fun t ↦ decide (t.val.1 = ∅ ∧ ∀ i (hi : i < t.val.2.length), t.val.2[i] = b i), by
        refine ⟨?_, ?_, ?_, ?_⟩
        · intro s t hs ht
          simp only [decide_eq_true_eq] at hs ht
          rcases le_total s.val.2.length t.val.2.length with hlen | hlen
          · left
            refine Or.inl ⟨by rw [hs.1, ht.1], ?_⟩
            refine ⟨t.val.2.drop s.val.2.length, ?_⟩
            apply List.ext_getElem
            · simp [hlen]
            · intro i hi1 hi2
              by_cases hi : i < s.val.2.length
              · rw [List.getElem_append_left hi, hs.2 i hi, ht.2 i (lt_of_lt_of_le hi hlen)]
              · rw [List.getElem_append_right (not_lt.1 hi)]
                simp [Nat.add_sub_of_le (not_lt.1 hi)]
          · right
            refine Or.inl ⟨by rw [hs.1, ht.1], ?_⟩
            refine ⟨s.val.2.drop t.val.2.length, ?_⟩
            apply List.ext_getElem
            · simp [hlen]
            · intro i hi1 hi2
              by_cases hi : i < t.val.2.length
              · rw [List.getElem_append_left hi, ht.2 i hi, hs.2 i (lt_of_lt_of_le hi hlen)]
              · rw [List.getElem_append_right (not_lt.1 hi)]
                simp [Nat.add_sub_of_le (not_lt.1 hi)]
        · intro s t ht hst
          simp only [decide_eq_true_eq] at ht ⊢
          rcases hst with ⟨h1, r, hr⟩ | ⟨hsub, hne, _⟩
          · refine ⟨h1.trans ht.1, ?_⟩
            intro i hi
            have hi' : i < t.val.2.length := by rw [← hr, List.length_append]; omega
            have hget : s.val.2[i] = t.val.2[i] := by
              simp only [← hr, List.getElem_append_left hi]
            rw [hget]
            exact ht.2 i hi'
          · exfalso
            exact hne (Set.subset_empty_iff.1 (ht.1 ▸ hsub.1) |>.trans ht.1.symm)
        · simp [FirstCountableCorsonNonEberlein.root]
        · intro t ht
          simp only [decide_eq_true_eq] at ht
          cases hbn : b t.val.2.length
          · left
            dsimp only
            rw [decide_eq_true_eq]
            refine ⟨ht.1, fun i hi ↦ ?_⟩
            by_cases hlt : i < t.val.2.length
            · simp only [FirstCountableCorsonNonEberlein.leftChild]
              rw [List.getElem_append_left hlt]; exact ht.2 i hlt
            · have hi_eq : i = t.val.2.length := by
                simp only [FirstCountableCorsonNonEberlein.leftChild, List.length_append,
                  List.length_singleton] at hi
                omega
              subst hi_eq
              simp [FirstCountableCorsonNonEberlein.leftChild, hbn]
          · right
            dsimp only
            rw [decide_eq_true_eq]
            refine ⟨ht.1, fun i hi ↦ ?_⟩
            by_cases hlt : i < t.val.2.length
            · simp only [FirstCountableCorsonNonEberlein.rightChild]
              rw [List.getElem_append_left hlt]; exact ht.2 i hlt
            · have hi_eq : i = t.val.2.length := by
                simp only [FirstCountableCorsonNonEberlein.rightChild, List.length_append,
                  List.length_singleton] at hi
                omega
              subst hi_eq
              simp [FirstCountableCorsonNonEberlein.rightChild, hbn]⟩
    have hemb : Injective emb := by
      intro b₁ b₂ hEq
      funext n
      let w : List Bool := List.ofFn fun i : Fin (n + 1) ↦ b₁ i
      let t : FirstCountableCorsonNonEberlein.T := ⟨(∅, w), empty_subset _, isClosed_empty⟩
      have h1 : (emb b₁).val t = true := by
        simp only [emb, t, decide_eq_true_eq, true_and]
        intro i hi
        dsimp only [w]
        rw [List.getElem_ofFn]
      have h2 : (emb b₂).val t = true := by
        rw [← hEq]; exact h1
      simp only [emb, t, decide_eq_true_eq] at h2
      have hget := h2.2 n (by simp [w])
      dsimp only [w] at hget
      rw [List.getElem_ofFn] at hget
      exact hget
    have hcantor : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact hcantor ▸ Cardinal.mk_le_of_injective hemb
  exact le_antisymm FirstCountableCorsonNonEberlein.cardinalityAtMostContinuum hge

/-! ## 8. `fort-two-to-c` -/

/-- The Fort space on `2^𝔠` has cardinality at most `2^𝔠`. -/
theorem fortTwoToC_cardinalityAtMostTwoToC : #(FortTwoToC.Space) ≤ 2 ^ 𝔠 := by
  have e : FortTwoToC.Space ≃ Option (Set ℝ) :=
    Equiv.optionCongr (WithTopology.equiv (Set ℝ) ⊥)
  have h2inf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    le_of_lt (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor 𝔠))
  rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_set, Cardinal.mk_real,
    Cardinal.add_one_eq h2inf]

/-! ## 9. `franklin-compact` -/

/-- Franklin's compactum has cardinality `𝔠`. -/
theorem franklinCompact_cardinalityContinuum : #(FranklinCompact.Space) = 𝔠 := by
  have hge : 𝔠 ≤ #(FranklinCompact.Space) := by
    have hinj : Injective (fun a : FranklinCompact.madFamily ↦
        (OnePoint.some (FranklinCompact.Psi.mad a) : FranklinCompact.Space)) :=
      fun _ _ h ↦ FranklinCompact.Psi.mad.inj (OnePoint.coe_injective h)
    calc
      𝔠 = #FranklinCompact.madFamily := FranklinCompact.mk_madFamily.symm
      _ ≤ #(FranklinCompact.Space) := Cardinal.mk_le_of_injective hinj
  exact le_antisymm FranklinCompact.cardinalityAtMostContinuum hge

/-! ## 10. `gruenhage-nyikos-zd` -/

/-- Under `MA(σ-centred) + ¬CH`, the zero-dimensional Gruenhage–Nyikos space has
cardinality `𝔠`. -/
theorem gruenhageNyikosZd_cardinalityContinuum
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) :
    #(GruenhageNyikosZd.Space hMA hnotCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(GruenhageNyikosZd.Space hMA hnotCH) := by
    let p0 : GruenhageNyikos.PartialDoubleArrow GruenhageNyikos.denseQ :=
      ⟨toLex ((0 : ℝ), true), ⟨⟨le_rfl, zero_le_one⟩, fun h ↦ by cases h⟩⟩
    let emb : Icc (0 : ℝ) 1 → GruenhageNyikosZd.Space hMA hnotCH := fun x ↦
      (⟨toLex (x.val, true), ⟨x.property, fun h ↦ by cases h⟩⟩, p0)
    have hemb : Injective emb := by
      intro x y h
      have h1 := congrArg (fun p ↦ (ofLex p.1.val).1) h
      exact Subtype.ext h1
    calc
      𝔠 = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real zero_lt_one).symm
      _ ≤ #(GruenhageNyikosZd.Space hMA hnotCH) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm (GruenhageNyikosZd.cardinalityAtMostContinuum (hMA := hMA) (hnotCH := hnotCH))
    hge

/-! ## 11. `irred-suslin-fedorchuk-77` -/

/-- Under `ST + 𝔰 = ℵ₁ + 2^{ℵ₁} = 𝔠`, the irreducible Suslin–Fedorchuk compactum has
cardinality `𝔠`. -/
theorem irredSuslinFedorchuk77_cardinalityContinuum
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    #(IrredSuslinFedorchuk77.Space hST hs h2) = 𝔠 := by
  have hge : 𝔠 ≤ #(IrredSuslinFedorchuk77.Space hST hs h2) := by
    have : Infinite (IrredSuslinFedorchuk77.IrredFactor hST hs) :=
      IrredSuslinFedorchuk77.irredFactor_infinite hST hs
    have hfactor : 𝔠 ≤ #(IrredSuslinFedorchuk77.IrredFactor hST hs) :=
      continuum_le_mk_of_compact_t2_no_conv_seq
        (IrredSuslinFedorchuk77.irredFactor_not_hasNontrivialConvergentSequence hST hs)
    obtain ⟨y₀⟩ := Fedorchuk77SepZd.nonempty hs h2
    have hinj : Injective (fun x : IrredSuslinFedorchuk77.IrredFactor hST hs ↦
        (⟨x, y₀⟩ : IrredSuslinFedorchuk77.Space hST hs h2)) :=
      fun _ _ h ↦ congrArg IrredSuslinFedorchuk77.Space.fst h
    exact hfactor.trans (Cardinal.mk_le_of_injective hinj)
  exact le_antisymm (IrredSuslinFedorchuk77.cardinalityAtMostContinuum hST hs h2) hge

/-! ## 12. `kunen-ch-corson-compactum` -/

/-- Under CH, Kunen's Corson compactum has cardinality `𝔠`. -/
theorem kunenChCorson_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(KunenChCorson.Space hCH) = 𝔠 :=
  mk_eq_continuum_of_ch_of_not_countable_of_le hCH
    (KunenChCorson.not_countable (h := hCH))
    (KunenChCorson.cardinalityAtMostContinuum (h := hCH))

/-! ## 13. `kunen-ch-corson-cube` -/

/-- Under CH, the cube of Kunen's Corson compactum has cardinality `𝔠`. -/
theorem kunenChCorsonCube_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(KunenChCorsonCube.Space hCH) = 𝔠 := by
  change #((KunenChCorson.Space hCH × KunenChCorson.Space hCH) × KunenChCorson.Space hCH) = 𝔠
  have hc : #(KunenChCorson.Space hCH) = 𝔠 := kunenChCorson_cardinalityContinuum hCH
  rw [Cardinal.mk_prod, Cardinal.mk_prod]
  simp only [Cardinal.lift_id, hc, Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]

/-! ## 14. `kunen-ch-corson-diag-quot-prod-seq` -/

/-- Under CH, the diagonal-quotient product with a convergent sequence over Kunen's Corson
compactum has cardinality `𝔠`. -/
theorem kunenChCorsonDiagQuotProdSeq_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(KunenChCorsonDiagQuotProdSeq.Space hCH) = 𝔠 := by
  classical
  change #(CorsonDiagQuot.Space (KunenChCorson.Space hCH) × OnePoint ℕ) = 𝔠
  have hc : #(KunenChCorson.Space hCH) = 𝔠 := kunenChCorson_cardinalityContinuum hCH
  have hle_q : #(CorsonDiagQuot.Space (KunenChCorson.Space hCH)) ≤ 𝔠 := by
    have hsurj : Surjective (CorsonDiagQuot.quot (KunenChCorson.Space hCH)) :=
      fun ⟨_, ⟨p, hp⟩⟩ ↦ ⟨p, Subtype.ext hp⟩
    calc
      #(CorsonDiagQuot.Space (KunenChCorson.Space hCH))
          ≤ #(KunenChCorson.Space hCH × KunenChCorson.Space hCH) :=
        Cardinal.mk_le_of_surjective hsurj
      _ = 𝔠 := by
        rw [Cardinal.mk_prod]
        simp only [Cardinal.lift_id, hc, Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]
  have hge_q : 𝔠 ≤ #(CorsonDiagQuot.Space (KunenChCorson.Space hCH)) := by
    obtain ⟨x₀⟩ := KunenChCorson.nonempty (h := hCH)
    let S := {x : KunenChCorson.Space hCH // x ≠ x₀}
    let emb : S → CorsonDiagQuot.Space (KunenChCorson.Space hCH) :=
      fun x ↦ CorsonDiagQuot.quot (KunenChCorson.Space hCH) (x.val, x₀)
    have hemb : Injective emb := by
      intro x y h
      have hphi := congrArg Subtype.val h
      dsimp only [emb, CorsonDiagQuot.quot] at hphi
      rw [CorsonDiagQuot.phi_eq_iff (CorsonDiagQuot.isEmbedding_emb _).injective] at hphi
      rcases hphi with hpair | ⟨hx0, _⟩
      · exact Subtype.ext (congrArg Prod.fst hpair)
      · exact False.elim (x.property hx0)
    have hS : #S = 𝔠 := by
      have hadd : #S + 1 = #(KunenChCorson.Space hCH) := by
        have e : S ⊕ Unit ≃ KunenChCorson.Space hCH :=
          { toFun := Sum.elim Subtype.val (fun _ ↦ x₀)
            invFun := fun x ↦ if hx : x = x₀ then Sum.inr () else Sum.inl ⟨x, hx⟩
            left_inv := by
              rintro (⟨x, hx⟩ | ⟨⟩)
              · simp [hx]
              · simp
            right_inv := by
              intro x; by_cases hx : x = x₀ <;> simp [hx] }
        rw [← Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_punit]
        simp only [Cardinal.lift_id]
      rw [hc] at hadd
      by_contra hne
      have hlt : #S < 𝔠 :=
        lt_of_le_of_ne ((Cardinal.mk_le_of_injective Subtype.val_injective).trans hc.le) hne
      have : #S + 1 < 𝔠 := Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le hlt
        (lt_of_lt_of_le (by norm_num : (1 : Cardinal.{0}) < ℵ₀) Cardinal.aleph0_lt_continuum.le)
      exact ne_of_lt this hadd
    exact hS ▸ Cardinal.mk_le_of_injective hemb
  have hq : #(CorsonDiagQuot.Space (KunenChCorson.Space hCH)) = 𝔠 := le_antisymm hle_q hge_q
  have hnat : #(OnePoint ℕ) = ℵ₀ := by
    have e : OnePoint ℕ ≃ Option ℕ := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_nat, Cardinal.add_one_eq le_rfl]
  rw [Cardinal.mk_prod]
  simp only [Cardinal.lift_id, hq, hnat]
  exact Cardinal.mul_eq_left Cardinal.aleph0_lt_continuum.le Cardinal.aleph0_lt_continuum.le
    Cardinal.aleph0_ne_zero

/-! ## 15. `lexicographic-interval-cantor` -/

/-- The lexicographic product `[0, 1] ×ₗ C` has cardinality `𝔠`. -/
theorem lexicographicIntervalCantor_cardinalityContinuum :
    #(LexicographicIntervalCantor.Space) = 𝔠 := by
  have hge : 𝔠 ≤ #(LexicographicIntervalCantor.Space) := by
    let c0 : LexicographicIntervalCantor.Cantor := ⟨0, zero_mem_cantorSet⟩
    let emb : unitInterval → LexicographicIntervalCantor.Space :=
      fun x ↦ toLex (x, c0)
    have hemb : Injective emb := fun _ _ h ↦ congrArg Prod.fst (congrArg ofLex h)
    calc
      𝔠 = #unitInterval := (Cardinal.mk_Icc_real zero_lt_one).symm
      _ ≤ #(LexicographicIntervalCantor.Space) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm LexicographicIntervalCantor.cardinalityAtMostContinuum hge

/-! ## 16. `luzin-compact-s-space` -/

/-- Under CH, the Luzin compact S-space has cardinality `𝔠`. -/
theorem luzinCompactS_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(LuzinCompactS.Space hCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(LuzinCompactS.Space hCH) := by
    let emb : (ℕ → Bool) → LuzinCompactS.Space hCH := fun c ↦ ⟨Sum.inr c⟩
    have hemb : Injective emb := fun _ _ h ↦ Sum.inr.inj (congrArg LuzinCompactS.Space.toSum h)
    have hcantor : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact hcantor ▸ Cardinal.mk_le_of_injective hemb
  exact le_antisymm (LuzinCompactS.cardinalityAtMostContinuum (hCH := hCH)) hge

/-! ## 17. `measure-algebra-two-to-c` -/

/-- The Stone space of the measure algebra on `{0, 1}^{2^𝔠}` has cardinality strictly greater
than `2^𝔠`. -/
theorem measureAlgebraTwoToC_not_cardinalityAtMostTwoToC :
    ¬ (#(MeasureAlgebraTwoToC.Space) ≤ 2 ^ 𝔠) := by
  classical
  have : CompactSpace MeasureAlgebraTwoToC.Space := MeasureAlgebraTwoToC.compactSpace
  let lit : (MeasureAlgebraTwoToC.Idx → Bool) → MeasureAlgebraTwoToC.Idx →
      MeasureAlgebraTwoToC.MeasureAlg := fun f i ↦
    if f i = true then
      MeasureAlgebraTwoToC.MeasureAlg.mk (MeasureAlgebraTwoToC.cyl i)
        (MeasureAlgebraTwoToC.measurableSet_cyl i)
    else
      MeasureAlgebraTwoToC.MeasureAlg.compl
        (MeasureAlgebraTwoToC.MeasureAlg.mk (MeasureAlgebraTwoToC.cyl i)
          (MeasureAlgebraTwoToC.measurableSet_cyl i))
  have hex : ∀ f : MeasureAlgebraTwoToC.Idx → Bool,
      ∃ φ : MeasureAlgebraTwoToC.Space, ∀ i, φ ∈ MeasureAlgebraTwoToC.clopen (lit f i) := by
    intro f
    have hne : (⋂ F : Finset MeasureAlgebraTwoToC.Idx,
        ⋂ i ∈ F, MeasureAlgebraTwoToC.clopen (lit f i)).Nonempty := by
      refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (ι := Finset MeasureAlgebraTwoToC.Idx)
        (t := fun F ↦ ⋂ i ∈ F, MeasureAlgebraTwoToC.clopen (lit f i)) ?_ ?_ ?_ ?_
      · intro F₁ F₂
        refine ⟨F₁ ∪ F₂, ?_, ?_⟩
        · exact biInter_subset_biInter_left Finset.subset_union_left
        · exact biInter_subset_biInter_left Finset.subset_union_right
      · intro F
        let S : Set MeasureAlgebraTwoToC.Ω :=
          Set.pi (F : Set MeasureAlgebraTwoToC.Idx) (fun i ↦ {f i})
        have hSm : MeasurableSet S :=
          MeasurableSet.pi F.countable_toSet (fun i _ ↦ measurableSet_singleton (f i))
        have hμS : MeasureAlgebraTwoToC.μ S = ∏ _i ∈ F, (1 / 2 : ENNReal) := by
          rw [MeasureAlgebraTwoToC.μ, MeasureTheory.Measure.infinitePi_pi
            (fun _ : MeasureAlgebraTwoToC.Idx ↦ MeasureAlgebraTwoToC.coin)
            (fun i _ ↦ measurableSet_singleton (f i))]
          refine Finset.prod_congr rfl fun i _ ↦ ?_
          cases f i <;> simp [MeasureAlgebraTwoToC.coin]
        let a : MeasureAlgebraTwoToC.MeasureAlg := MeasureAlgebraTwoToC.MeasureAlg.mk S hSm
        have ha_ne : a ≠ MeasureAlgebraTwoToC.MeasureAlg.bot := by
          intro hbot
          have h0 := (MeasureAlgebraTwoToC.MeasureAlg.val_eq_zero_iff a).2 hbot
          rw [MeasureAlgebraTwoToC.MeasureAlg.val_mk, hμS] at h0
          have hpos : (0 : ENNReal) < ∏ _i ∈ F, (1 / 2 : ENNReal) := by
            rw [Finset.prod_const]
            exact ENNReal.pow_pos (by norm_num) _
          have hne_top : (∏ _i ∈ F, (1 / 2 : ENNReal)) ≠ ⊤ := by
            rw [Finset.prod_const]
            exact ENNReal.pow_ne_top (by norm_num)
          exact ne_of_gt (ENNReal.toReal_pos (ne_of_gt hpos) hne_top) h0
        obtain ⟨φ, hφ⟩ := MeasureAlgebraTwoToC.exists_mem_clopen ha_ne
        refine ⟨φ, mem_iInter₂.2 fun i hi ↦ ?_⟩
        have hsub : S ⊆ if f i = true then MeasureAlgebraTwoToC.cyl i
            else (MeasureAlgebraTwoToC.cyl i)ᶜ := by
          intro ω hω
          have hiω : ω i = f i := hω i hi
          cases hfi : f i
          · simp [MeasureAlgebraTwoToC.cyl, hiω, hfi]
          · simp [MeasureAlgebraTwoToC.cyl, hiω, hfi]
        have hle : MeasureAlgebraTwoToC.MeasureAlg.le a (lit f i) := by
          cases hfi : f i
          · simp only [lit, hfi, Bool.false_eq_true, ite_false]
            change MeasureAlgebraTwoToC.MeasureAlg.le
              (MeasureAlgebraTwoToC.MeasureAlg.mk S hSm)
              (MeasureAlgebraTwoToC.MeasureAlg.mk (MeasureAlgebraTwoToC.cyl i)ᶜ
                (MeasureAlgebraTwoToC.measurableSet_cyl i).compl)
            rw [MeasureAlgebraTwoToC.MeasureAlg.le_iff_measure_diff_eq_zero]
            have hemp : S \ (MeasureAlgebraTwoToC.cyl i)ᶜ = ∅ :=
              Set.sdiff_eq_empty.2 fun ω hω ↦ by simpa [hfi] using hsub hω
            rw [hemp, MeasureTheory.measure_empty]
          · simp only [lit, hfi, ite_true]
            rw [MeasureAlgebraTwoToC.MeasureAlg.le_iff_measure_diff_eq_zero]
            have hemp : S \ MeasureAlgebraTwoToC.cyl i = ∅ :=
              Set.sdiff_eq_empty.2 fun ω hω ↦ by simpa [hfi] using hsub hω
            rw [hemp, MeasureTheory.measure_empty]
        exact MeasureAlgebraTwoToC.clopen_mono hle hφ
      · intro F
        exact (isClosed_biInter fun i _ ↦
          (MeasureAlgebraTwoToC.isClopen_clopen (lit f i)).isClosed).isCompact
      · intro F
        exact isClosed_biInter fun i _ ↦
          (MeasureAlgebraTwoToC.isClopen_clopen (lit f i)).isClosed
    obtain ⟨φ, hφ⟩ := hne
    refine ⟨φ, fun i ↦ ?_⟩
    have hmem := mem_iInter.1 hφ ({i} : Finset MeasureAlgebraTwoToC.Idx)
    exact mem_iInter₂.1 hmem i (Finset.mem_singleton_self i)
  choose Φ hΦ using hex
  have hΦ_inj : Injective Φ := by
    intro f g hfg
    funext i
    have hf := hΦ f i
    have hg := hΦ g i
    rw [hfg] at hf
    cases hfi : f i <;> cases hgi : g i
    · rfl
    · simp only [lit, hfi, Bool.false_eq_true, ite_false,
        MeasureAlgebraTwoToC.clopen_compl] at hf
      simp only [lit, hgi, ite_true] at hg
      exact False.elim (hf hg)
    · simp only [lit, hfi, ite_true] at hf
      simp only [lit, hgi, Bool.false_eq_true, ite_false,
        MeasureAlgebraTwoToC.clopen_compl] at hg
      exact False.elim (hg hf)
    · rfl
  have hge : (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) ≤ #(MeasureAlgebraTwoToC.Space) := by
    calc
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) = #(MeasureAlgebraTwoToC.Idx → Bool) := by
        rw [Cardinal.mk_arrow, Cardinal.mk_bool, MeasureAlgebraTwoToC.Idx,
          Cardinal.mk_set, Cardinal.mk_real, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ #(MeasureAlgebraTwoToC.Space) := Cardinal.mk_le_of_injective hΦ_inj
  exact not_le_of_gt ((Cardinal.cantor ((2 : Cardinal.{0}) ^ 𝔠)).trans_le hge)

/-! ## 18. `mrowka-qset-compact` -/

/-- Under `MA(σ-centred) + ¬CH`, the Mrówka Q-set compactum has cardinality strictly less
than `𝔠`. -/
theorem mrowkaQSetCompact_cardinalityLessThanContinuum
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hNCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) :
    #(MrowkaQSetCompact.Space hMA hNCH) < 𝔠 := by
  have hcard : #(MrowkaQSetCompact.Space hMA hNCH) = ℵ₁ := by
    have e : MrowkaQSetCompact.Space hMA hNCH ≃
        Option (MrowkaQSetConstruction.MrowkaQSet MrowkaQSetConstruction.cantorQ) := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option,
      Cardinal.mk_congr (MrowkaQSetConstruction.MrowkaQSet.equivSum
        (Q := MrowkaQSetConstruction.cantorQ)),
      Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, MrowkaQSetConstruction.cantorQ_card]
    have h1 : #(List Bool) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hsum : #(List Bool) + ℵ₁ = ℵ₁ := by
      refine le_antisymm ?_ le_add_self
      exact Cardinal.add_le_of_le (le_of_lt Cardinal.aleph0_lt_aleph_one)
        (h1.trans (le_of_lt Cardinal.aleph0_lt_aleph_one)) le_rfl
    rw [hsum, Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  exact mk_lt_continuum_of_eq_aleph_one_of_not_ch hcard hNCH

/-! ## 19. `nsv-gamma-n-compact` -/

/-- Under `MA(ℵ₁)` and an NSV tower, the NSV `γN`-compactum has cardinality strictly less
than `𝔠`. -/
theorem nsvGammaNCompact_cardinalityLessThanContinuum
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1))
    (hNSV : OrdinalCombinatorics.ExistsNSVTower) :
    #(NsvGammaNCompact.Space hMA hNSV) < 𝔠 := by
  have hcard : #(NsvGammaNCompact.Space hMA hNSV) = ℵ₁ := by
    have e : NsvGammaNCompact.Space hMA hNSV ≃ Option (ℕ ⊕ OmegaOne) := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_sum,
      Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat, OrdinalCardinalities.omegaOne]
    have hsum : ℵ₀ + ℵ₁ = ℵ₁ :=
      Cardinal.add_eq_right (le_of_lt Cardinal.aleph0_lt_aleph_one)
        (le_of_lt Cardinal.aleph0_lt_aleph_one)
    rw [hsum, Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  exact mk_lt_continuum_of_eq_aleph_one_of_not_ch hcard
    (Forcing.not_ch_of_martinsAxiomKappa_aleph1 hMA)

/-! ## 20. `nsv-gamma-n-compact-sigma-centred` -/

/-- Under `MA(σ-centred) + ¬CH` and a `σ`-centred NSV tower, the `γN`-compactum has
cardinality strictly less than `𝔠`. -/
theorem nsvGammaNCompactSigmaCentred_cardinalityLessThanContinuum
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hNotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hNSV : OrdinalCombinatorics.ExistsSigmaCentredNSVTower) :
    #(NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV) < 𝔠 := by
  have hcard : #(NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV) = ℵ₁ := by
    have e : NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV ≃
        Option (ℕ ⊕ OmegaOne) := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_sum,
      Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat, OrdinalCardinalities.omegaOne]
    have hsum : ℵ₀ + ℵ₁ = ℵ₁ :=
      Cardinal.add_eq_right (le_of_lt Cardinal.aleph0_lt_aleph_one)
        (le_of_lt Cardinal.aleph0_lt_aleph_one)
    rw [hsum, Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  exact mk_lt_continuum_of_eq_aleph_one_of_not_ch hcard hNotCH

/-! ## 21. `nyikos-bella-ch-radial` -/

/-- Under CH, the Nyikos–Bella radial compactum has cardinality `𝔠`. -/
theorem nyikosBellaChRadial_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(NyikosBellaChRadial.Space hCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(NyikosBellaChRadial.Space hCH) := by
    let emb : OmegaOne → NyikosBellaChRadial.Space hCH :=
      fun α ↦ OnePoint.some (Sum.inr α)
    have hemb : Injective emb := fun _ _ h ↦ Sum.inr.inj (OnePoint.coe_injective h)
    calc
      𝔠 = ℵ₁ := hCH
      _ = #OmegaOne := OrdinalCardinalities.omegaOne.symm
      _ ≤ #(NyikosBellaChRadial.Space hCH) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm (NyikosBellaChRadial.cardinalityAtMostContinuum hCH) hge

/-! ## 22. `ostaszewski-compactification` -/

/-- Under `◇`, the one-point compactification of the Ostaszewski space has cardinality `𝔠`. -/
theorem ostaszewskiCompact_cardinalityContinuum (h : OrdinalCombinatorics.Diamond) :
    #(Ostaszewski.OstaszewskiCompact h) = 𝔠 :=
  mk_eq_continuum_of_ch_of_not_countable_of_le
    (OrdinalCombinatorics.Diamond.continuum_hypothesis h)
    (Ostaszewski.not_countable_ostaszewskiCompact h)
    (Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact h)

/-! ## 23. `stone-cech-omega-one` -/

/-- Under `2^{ℵ₁} = 𝔠`, `βD(ω₁)` has cardinality at most `2^𝔠`. -/
theorem stoneCechOmegaOne_cardinalityAtMostTwoToC_of_two_pow_aleph_one
    (h : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    #(StoneCechOmegaOne.Space) ≤ 2 ^ 𝔠 := by
  change #(Ultrafilter OmegaOne) ≤ 2 ^ 𝔠
  rw [Cardinal.mk_ultrafilter_of_infinite, OrdinalCardinalities.omegaOne, h]

/-- Under CH, `βD(ω₁)` has cardinality strictly greater than `2^𝔠`. -/
theorem stoneCechOmegaOne_not_cardinalityAtMostTwoToC_of_ch
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ (#(StoneCechOmegaOne.Space) ≤ 2 ^ 𝔠) := by
  change ¬ (#(Ultrafilter OmegaOne) ≤ 2 ^ 𝔠)
  rw [Cardinal.mk_ultrafilter_of_infinite, OrdinalCardinalities.omegaOne, ← hCH]
  exact not_le_of_gt (Cardinal.cantor (2 ^ 𝔠))

/-! ## 24. `stone-cech-uncountable` -/

/-- `βD(𝔠)` has cardinality strictly greater than `2^𝔠`. -/
theorem stoneCechUncountable_not_cardinalityAtMostTwoToC :
    ¬ (#(StoneCechUncountable.Space) ≤ 2 ^ 𝔠) := by
  change ¬ (#(Ultrafilter ℝ) ≤ 2 ^ 𝔠)
  rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_real]
  exact not_le_of_gt (Cardinal.cantor (2 ^ 𝔠))

/-! ## 25. `suslin-double-arrow` -/

/-- Under a binary Souslin tree, the Suslin double arrow has cardinality `𝔠`. -/
theorem suslinDoubleArrow_cardinalityContinuum (h : SuslinLine.ExistsBinarySouslinTree) :
    #(SuslinDoubleArrow.ConditionalSpace h) = 𝔠 := by
  have hge : 𝔠 ≤ #(SuslinDoubleArrow.ConditionalSpace h) := by
    let L := SuslinLine.chosenLine h
    let emb : SuslinDoubleArrow.Base L → SuslinDoubleArrow.Space L := fun x ↦
      if hx : x = ⊤ then
        ⟨toLex (⊤, false),
          ⟨Prod.Lex.toLex_le_toLex.2 (Or.inl (SuslinDoubleArrow.bot_lt_top_base L)), le_rfl⟩⟩
      else
        ⟨toLex (x, true),
          ⟨Prod.Lex.toLex_le_toLex.2 (if hbot : x = ⊥ then Or.inr ⟨hbot.symm, le_rfl⟩
            else Or.inl (bot_lt_iff_ne_bot.2 hbot)),
          Prod.Lex.toLex_le_toLex.2 (Or.inl (lt_top_iff_ne_top.2 hx))⟩⟩
    have hemb : Injective emb := by
      intro x y hxy
      have h1 := congrArg (fun p ↦ (ofLex p.val).1) hxy
      by_cases hx : x = ⊤ <;> by_cases hy : y = ⊤
      · exact hx.trans hy.symm
      · simp only [emb, hx, hy, ↓reduceDIte, ofLex_toLex] at h1
        exact False.elim (hy h1.symm)
      · simp only [emb, hx, hy, ↓reduceDIte, ofLex_toLex] at h1
      · simp only [emb, hx, hy, ↓reduceDIte, ofLex_toLex] at h1
        exact h1
    exact (continuum_le_mk_suslinBase L).trans (Cardinal.mk_le_of_injective hemb)
  exact le_antisymm (SuslinDoubleArrow.cardinalityAtMostContinuum _) hge

/-! ## 26. `suslin-parovicenko-zero-dim` -/

/-- Under a binary Souslin tree, the zero-dimensional Suslin–Parovičenko compactum has
cardinality `𝔠`. -/
theorem suslinParovicenkoZeroDim_cardinalityContinuum (h : SuslinLine.ExistsBinarySouslinTree) :
    #(SuslinParovicenkoZeroDim.Space h) = 𝔠 := by
  have hge : 𝔠 ≤ #(SuslinParovicenkoZeroDim.Space h) := by
    have h1 : 𝔠 ≤ #(SuslinPartialDoubleArrow.Space h) :=
      (continuum_le_mk_suslinBase (SuslinLine.chosenLine h)).trans
        (Cardinal.mk_le_of_surjective (SuslinPartialDoubleArrow.surjective_proj (h := h)))
    exact h1.trans (Cardinal.mk_le_of_injective BetaNatCompactification.remPt_injective)
  exact le_antisymm (SuslinParovicenkoZeroDim.cardinalityAtMostContinuum (h := h)) hge

/-! ## 27. `todorcevic-corson-compact` -/

/-- Todorčević's Corson non-Eberlein compactum has cardinality `𝔠`. -/
theorem todorcevicCorsonCompact_cardinalityContinuum :
    #(TodorcevicCorsonCompact.Space) = 𝔠 := by
  classical
  have hge : 𝔠 ≤ #(TodorcevicCorsonCompact.Space) := by
    let singletonT : ℝ → TodorcevicCorsonCompact.T := fun r ↦
      ⟨{(0, r)}, by
        refine ⟨Set.injOn_singleton _ _, ?_, ⟨0, by simp⟩⟩
        simp⟩
    let emb : ℝ → TodorcevicCorsonCompact.Space := fun r ↦
      ⟨fun t ↦ decide (t ≤ singletonT r), by
        refine ⟨?_, ?_⟩
        · intro s t hs ht
          simp only [decide_eq_true_eq] at hs ht
          have hsub_s : s.val ⊆ {(0, r)} := hs.1
          have hsub_t : t.val ⊆ {(0, r)} := ht.1
          rcases Set.subset_singleton_iff_eq.1 hsub_s with hs0 | hs1
          · left
            exact ⟨hs0 ▸ empty_subset _, fun _ h ↦ False.elim (by rw [hs0] at h; exact h)⟩
          · rcases Set.subset_singleton_iff_eq.1 hsub_t with ht0 | ht1
            · right
              exact ⟨ht0 ▸ empty_subset _, fun _ h ↦ False.elim (by rw [ht0] at h; exact h)⟩
            · left
              exact le_of_eq (Subtype.ext (hs1.trans ht1.symm))
        · intro s t ht hst
          simp only [decide_eq_true_eq] at ht ⊢
          exact hst.trans ht⟩
    have hemb : Injective emb := by
      intro r₁ r₂ hEq
      have h1 : (emb r₁).val (singletonT r₁) = true := by simp [emb]
      have h2 : (emb r₂).val (singletonT r₁) = true := by rw [← hEq]; exact h1
      simp only [emb, decide_eq_true_eq] at h2
      have hmem : ((0 : ℝ), r₁) ∈ ({((0 : ℝ), r₂)} : Set (ℝ × ℝ)) := h2.1 (mem_singleton _)
      exact (Prod.mk.inj hmem).2
    calc
      𝔠 = #ℝ := Cardinal.mk_real.symm
      _ ≤ #(TodorcevicCorsonCompact.Space) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm TodorcevicCorsonCompact.cardinalityAtMostContinuum hge

/-! ## 28. `todorcevic-strong-s-prod-seq` -/

/-- `TodorcevicStrongSProdSeq.Space` has cardinality `ℵ₁`. -/
theorem todorcevicStrongSProdSeq_cardinality : #(TodorcevicStrongSProdSeq.Space) = ℵ₁ := by
  change #(OnePoint TodorcevicStrongSSpace × OnePoint ℕ) = ℵ₁
  have h1 : #(OnePoint TodorcevicStrongSSpace) = ℵ₁ := by
    have e : OnePoint TodorcevicStrongSSpace ≃ Option TodorcevicStrongSSpace := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, TodorcevicStrongSSpace.cardinality,
      Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  have h2 : #(OnePoint ℕ) = ℵ₀ := by
    have e : OnePoint ℕ ≃ Option ℕ := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_nat, Cardinal.add_one_eq le_rfl]
  rw [Cardinal.mk_prod]
  simp only [Cardinal.lift_id, h1, h2]
  exact Cardinal.mul_eq_left (le_of_lt Cardinal.aleph0_lt_aleph_one)
    (le_of_lt Cardinal.aleph0_lt_aleph_one) Cardinal.aleph0_ne_zero

/-! ## 29. `van-mill-pol-baire-space` -/

/-- The van Mill–Pol Baire space has cardinality `𝔠`. -/
theorem vanMillPolBaireSpace_cardinalityContinuum :
    #(OpenProblemFrontierSpaces.VanMillPolBaireSpace) = 𝔠 := by
  classical
  let e : OpenProblemFrontierSpaces.VanMillPolBaireSpace ≃ (ℕ → OmegaOne) :=
    { toFun := Sum.elim
        (fun f n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f.val n))
        (fun f n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f.val n))
      invFun := fun f ↦
        let g : ℕ → OpenProblems.Solutions.StationaryBaire.DOmega :=
          fun n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm (f n)
        if h : OpenProblems.Solutions.StationaryBaire.seqSup g ∈
            OpenProblemFrontierSpaces.vanMillPolStationary then
          Sum.inl ⟨g, h⟩
        else
          Sum.inr ⟨g, h⟩
      left_inv := by
        rintro (⟨f, hf⟩ | ⟨f, hf⟩)
        · have hg : (fun n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm
              (OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f n))) = f :=
            funext fun n ↦ Equiv.symm_apply_apply _ _
          dsimp only [Sum.elim_inl]
          rw [dite_eq_left (by rwa [hg])]
          simp
        · have hg : (fun n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm
              (OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f n))) = f :=
            funext fun n ↦ Equiv.symm_apply_apply _ _
          dsimp only [Sum.elim_inr]
          rw [dite_eq_right (by rw [hg]; exact hf)]
          simp
      right_inv := by
        intro f
        dsimp only
        split_ifs <;> funext n <;> exact Equiv.apply_symm_apply _ _ }
  rw [Cardinal.mk_congr e, Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
    OrdinalCardinalities.omegaOne]
  refine le_antisymm ?_ ?_
  · calc
      ℵ₁ ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right Cardinal.aleph_one_le_continuum
      _ = 𝔠 := Cardinal.continuum_power_aleph0
  · rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_right
      (le_trans (by norm_num : (2 : Cardinal.{0}) ≤ ℵ₀) (le_of_lt Cardinal.aleph0_lt_aleph_one))

end TopologyByExample.CardinalityOnlyMainClosures

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CofiniteSymmetry
section _Consolidated_005

/-!
# Symmetrizing a cofinite space of arbitrary cardinality

Use countably many levels of a well order with a top. Every nonempty
set passing the ball test contains all sufficiently high levels. On
each level the points of countable cofinality detect infinite sets of
missing coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.HasCofiniteTopology

variable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X]

private theorem tests (I : Type*) [LinearOrder I] [WellFoundedLT I] [OrderTop I] :
    ∃ R : ℕ → I → Set I, (∀ a, Antitone fun n ↦ R n a) ∧
      (∀ a b, ∀ᶠ n in atTop, b ∉ R n a) ∧
      ∀ s : Set I, s.Infinite → ∃ a, ∀ n, (s ∩ R n a).Nonempty := by
  classical
  let Ladder (a : I) (f : ℕ → I) :=
    Monotone f ∧ (∀ n, f n < a) ∧ ∀ b < a, ∃ n, b < f n
  have chooseCut (a : I) : ∃ g : ℕ → I, Monotone g ∧
      (∀ b < a, ∃ n, b < g n) ∧ ((∃ f, Ladder a f) → ∀ n, g n < a) := by
    by_cases h : ∃ f, Ladder a f
    · obtain ⟨f, hm, hl, he⟩ := h
      exact ⟨f, hm, he, fun _ ↦ hl⟩
    exact ⟨fun _ ↦ a, monotone_const, fun b hb ↦ ⟨0, hb⟩, fun he ↦ (h he).elim⟩
  choose g hm he hl using chooseCut
  refine ⟨fun n a ↦ Ioo (g a n) a, fun a _ _ h ↦ Ioo_subset_Ioo (hm a h) le_rfl,
    fun a b ↦ ?_, fun s hs ↦ ?_⟩
  · by_cases h : b < a
    · obtain ⟨n, hn⟩ := he a b h
      exact (eventually_ge_atTop n).mono fun m h hb ↦ (hn.trans_le (hm a h)).not_ge hb.1.le
    exact Eventually.of_forall fun _ hb ↦ h hb.2
  let : Infinite s := hs.to_subtype
  obtain ⟨f, hf | hf⟩ := Infinite.exists_strictMono_or_strictAnti s
  · let A : Set I := {a | ∀ n, (f n).val ≤ a}
    have hA : A.Nonempty := ⟨⊤, fun _ ↦ le_top⟩
    let a := wellFounded_lt.min A hA
    have ha : a ∈ A := wellFounded_lt.min_mem A hA
    have hab (n) : (f n).val < a := lt_of_lt_of_le (hf (Nat.lt_succ_self n)) (ha _)
    have hco (b : I) (hb : b < a) : ∃ n, b < (f n).val := by
      by_contra! hn
      exact wellFounded_lt.not_lt_min A (show b ∈ A from hn) hb
    have hL : Ladder a (fun n ↦ (f n).val) :=
      ⟨fun _ _ h ↦ hf.monotone h, hab, hco⟩
    refine ⟨a, fun n ↦ ?_⟩
    obtain ⟨k, hk⟩ := hco _ (hl a ⟨_, hL⟩ n)
    exact ⟨_, (f k).property, hk, hab k⟩
  exact (not_strictAnti_of_wellFoundedLT f hf).elim

private theorem via_levels {I : Type*} [LinearOrder I] [WellFoundedLT I] [OrderTop I]
    (e : X ≃ ℕ × I) : Develop.Symmetrizable X := by
  obtain ⟨R, hm, he, ht⟩ := tests I
  let l (x : X) := (e x).1
  let c (x : X) := (e x).2
  let B (n : ℕ) (x : X) := {y | x = y ∨ n ≤ l x ∨ n ≤ l y ∨
    c y ∈ R n (c x) ∨ c x ∈ R n (c y)}
  have hd (x y : X) (h : x ≠ y) : ∀ᶠ n in atTop, y ∉ B n x := by
    filter_upwards [eventually_gt_atTop (l x), eventually_gt_atTop (l y),
      he (c x) (c y), he (c y) (c x)] with n hx hy hxy hyx
    simp [B, h, hx.not_ge, hy.not_ge, hxy, hyx]
  refine ⟨B, fun _ _ ↦ Or.inl rfl, ?_, ?_, ?_, fun U ↦ ?_⟩
  · intro n x y h
    simp only [B, mem_ofPred_eq] at *
    exact h.elim (fun h ↦ Or.inl h.symm) fun h ↦ Or.inr (by tauto)
  · rintro x n m h y (h' | hx | hy | hxy | hyx)
    · exact Or.inl h'
    · exact Or.inr (Or.inl (h.trans hx))
    · exact Or.inr (Or.inr (Or.inl (h.trans hy)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl (hm _ h hxy))))
    exact Or.inr (Or.inr (Or.inr (Or.inr (hm _ h hyx))))
  · intro x y h
    by_contra hn
    obtain ⟨n, hn⟩ := (hd x y hn).exists
    exact hn (h n)
  rw [HasCofiniteTopology.out]
  constructor
  · intro h x hx
    obtain ⟨n, hn⟩ := ((eventually_all_finite (h ⟨x, hx⟩)).mpr fun y hy ↦
      hd x y (fun h ↦ hy (h ▸ hx))).exists
    exact ⟨n, fun y hy ↦ by_contra fun h ↦ hn y h hy⟩
  rintro h ⟨x, hx⟩
  obtain ⟨n, hn⟩ := h x hx
  have hf : (c '' Uᶜ).Finite := by
    by_contra hi
    obtain ⟨a, ha⟩ := ht _ hi
    obtain ⟨w, hw⟩ := e.surjective (n, a)
    have hwU : w ∈ U := hn (Or.inr (Or.inr (Or.inl (by simp [l, hw]))))
    obtain ⟨m, hm⟩ := h w hwU
    obtain ⟨_, ⟨y, hy, rfl⟩, hR⟩ := ha m
    exact hy (hm (Or.inr (Or.inr (Or.inr (Or.inl (by simpa [c, hw] using hR))))))
  refine Set.Finite.of_injOn (f := e) ?_ e.injective.injOn ((finite_Iio n).prod hf)
  exact fun y hy ↦ ⟨lt_of_not_ge fun h ↦ hy (hn (Or.inr (Or.inr (Or.inl h)))),
    mem_image_of_mem _ hy⟩

/-- Every cofinite space is symmetrizable, regardless of cardinality. -/
theorem symmetrizable : Develop.Symmetrizable X := by
  classical
  cases finite_or_infinite X with
  | inl h =>
    refine ⟨fun _ x ↦ {x}, by simp, ?_, fun _ ↦ antitone_const, ?_, fun U ↦ ?_⟩
    · simp [eq_comm]
    · simp [eq_comm]
    rw [HasCofiniteTopology.out]
    simp [Set.toFinite]
  | inr h =>
    let _ : LinearOrder X := linearOrderOfSTO WellOrderingRel
    have : WellFoundedLT X := IsWellOrder.wf (r := WellOrderingRel)
    have he : #X = #(ℕ × WithTop X) := by
      change #X = #(ℕ × Option X)
      rw [mk_prod, lift_uzero, mk_nat, lift_aleph0, mk_option, mk_add_one_eq, aleph0_mul_mk_eq]
    exact via_levels (Cardinal.eq.mp he).some

/-- A cofinite space in which every retract is closed must be finite. -/
theorem finite_of_closedRetracts [h : ClosedRetracts X] : Finite X := by
  classical
  by_contra! hinf
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let f : X → X := fun x ↦ if x = a then b else x
  have hc : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ (HasCofiniteTopology.out _).mpr fun ⟨x, hx⟩ ↦ ?_
    have hf := (HasCofiniteTopology.out U).mp hu ⟨f x, hx⟩
    apply (hf.insert a).subset
    intro y hy
    by_cases h : y = a
    · exact Or.inl h
    exact Or.inr (show y ∉ U from fun hu ↦ hy (by simpa [f, h] using hu))
  have he := h.out {a}ᶜ f hc (by intro x; by_cases hh : x = a <;> simp [f, hh, hab.symm])
    (fun x hx ↦ by simp [f, show x ≠ a from hx])
  have ho : IsOpen ({a} : Set X) := by simpa using he.isOpen_compl
  have hf := (HasCofiniteTopology.out _).mp ho (singleton_nonempty a)
  exact infinite_univ ((hf.union (finite_singleton a)).subset (by simp))

end TopologyByExample.HasCofiniteTopology

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CountableMapsPairs
section _Consolidated_006

/-!
# Spaces with countably many continuous self-maps

At the ends of the Kannan–Rajagopalan–Hart space whole layers converge, but
in the odd layers the free ultrafilters obstruct sequentiality. A separate
diagonal argument excludes countable local π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace Kannan

open Space

/-- A constant map cannot be a homeomorphism. -/
theorem rigidSpace : RigidSpace Space := by
  constructor
  intro e
  rcases rigid e e.continuous with h | ⟨t, ht⟩
  · exact Homeomorph.ext fun x ↦ congrFun h x
  exact absurd (e.injective ((ht top).trans (ht bot).symm)) (by simp)

/-- A clopen partition would yield a map of rank two. -/
theorem connected : PreconnectedSpace Space := by
  classical
  apply preconnectedSpace_iff_clopen.mpr
  intro s hs
  let f := piecewise s (fun _ ↦ top) (fun _ ↦ bot)
  have hc : Continuous f :=
    Continuous.piecewise (by simp [hs.frontier_eq]) continuous_const continuous_const
  rcases rigid f hc with hi | ⟨t, ht⟩
  · have h := congrFun hi (pt 0 [])
    by_cases hg : pt 0 [] ∈ s <;> simp [f, hg] at h
  by_cases he : s = ∅
  · exact .inl he
  right
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp he
  apply eq_univ_of_forall
  intro y
  by_contra hy
  have h := (ht x).trans (ht y).symm
  simp [f, hx, hy] at h

/-- A homeomorphism onto a proper subspace would yield a nonidentity injection. -/
theorem not_toronto : ¬ TorontoSpace Space := by
  intro h
  let f : Space → Space := fun x ↦ pt (reindex Space ℤ x) []
  have inj : Function.Injective f := fun _ _ he ↦
    (reindex Space ℤ).injective (pt.inj he).1
  obtain ⟨e⟩ := h.out (range f) ⟨Equiv.ofInjective f inj⟩
  rcases rigid (fun z ↦ (e z).val) (continuous_subtypeVal.comp e.continuous) with hi | ⟨t, ht⟩
  · obtain ⟨z, hz⟩ := (e top).property
    exact absurd (hz.trans (congrFun hi top)) (by simp [f])
  exact absurd (e.injective (Subtype.ext ((ht top).trans (ht bot).symm))) (by simp)

/-- The roots of successive layers converge to the positive end. -/
theorem nontrivialSequence : HasNontrivialConvergentSequence Space := by
  refine ⟨fun n ↦ pt n [], top, fun m n e ↦ by exact_mod_cast (pt.inj e).1, ?_⟩
  apply tendsto_nhds.mpr
  intro U ho hu
  exact (tendsto_natCast_atTop_atTop.eventually ((open_iff.mp ho).upper hu)).mono
    fun _ h ↦ h []

private def row : Node → ℕ
  | [] => 0
  | d :: _ => d.1

/-- To defeat the nth proposed π-basic set, delete one grandchild with the
penultimate letter in a row later than n. This deletes only finitely many children
at any node. -/
theorem not_countablePiCharacter : ¬ CountablePiCharacter Space := by
  classical
  intro h
  obtain ⟨B, hB, hc⟩ := h.out (pt 1 [])
  let C := {b ∈ B | b ⊆ layer 1}
  have : Countable C := hc.mono (fun _ hb ↦ hb.1)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  have pick (b : C) : ∃ (y : Node) (d : D), e b < row y ∧ pt 1 (d :: y) ∈ b.val := by
    obtain ⟨hb, p, hp⟩ := hB.1 _ b.property.1
    obtain ⟨x, rfl⟩ := b.property.2 hp
    obtain ⟨a, ha, hlate⟩ :=
      (((open_iff.mp hb).tree 1 x hp).and (late 1 x (e b))).exists
    obtain ⟨d, hd⟩ := ((open_iff.mp hb).tree 1 _ ha).exists
    exact ⟨a :: x, d, hlate, hd⟩
  choose y d hy hd using pick
  let U := layer 1 \ range (fun b ↦ pt 1 (d b :: y b))
  have hu : IsOpen U := by
    apply open_iff.mpr
    constructor
    · intro i x hx
      obtain rfl := in_layer.mp hx.1
      have hf := (finite_Iic (row x)).preimage he.injOn
      obtain ⟨m, hm⟩ := (hf.image (fun b ↦ (d b).1)).bddAbove
      filter_upwards [late 1 x m] with a ha
      refine ⟨in_layer.mpr rfl, ?_⟩
      rintro ⟨b, hb⟩
      obtain ⟨ha', hx'⟩ := List.cons.inj (pt.inj hb).2
      have hl : e b ≤ row x := hx' ▸ (hy b).le
      exact ha.not_ge (ha' ▸ hm (mem_image_of_mem _ (show b ∈ e ⁻¹' Iic (row x) from hl)))
    · intro i hi x _ hx
      have := in_layer.mp hx.1
      omega
    · rintro ⟨⟨_, h'⟩, _⟩
      cases h'
    · rintro ⟨⟨_, h'⟩, _⟩
      cases h'
  obtain ⟨b, hb, hb'⟩ := hB.2 U hu (by simp [U])
  let c : C := ⟨b, hb, fun _ hx ↦ (hb' hx).1⟩
  exact (hb' (hd c)).2 ⟨c, rfl⟩

private theorem no_tendsto (v : ℕ → D) (hv : Tendsto v atTop (u 1 [] : Filter D)) :
    False := by
  have ht : Tendsto (fun n ↦ (v n).1) atTop atTop :=
    tendsto_atTop.2 fun m ↦ (hv.eventually (late 1 [] m)).mono fun _ h ↦ h.le
  obtain ⟨φ, hφ, h⟩ := strictMono_subseq_of_tendsto_atTop ht
  let S := range (fun n : ℕ ↦ v (φ (2 * n)))
  by_cases hs : S ∈ u 1 []
  · obtain ⟨n, hn⟩ := eventually_atTop.1 ((hv.comp hφ.tendsto_atTop) hs)
    obtain ⟨m, hm⟩ := hn (2 * n + 1) (by omega)
    have : 2 * m = 2 * n + 1 := h.injective (congrArg Prod.fst hm)
    omega
  obtain ⟨n, hn⟩ := eventually_atTop.1
    ((hv.comp hφ.tendsto_atTop) (Ultrafilter.compl_mem_iff_notMem.mpr hs))
  exact hn (2 * n) (by omega) ⟨n, rfl⟩

/-- No sequence of other points can converge to the root of an odd layer. -/
theorem not_sequential : ¬ SequentialSpace Space := by
  intro h
  have hc : IsSeqClosed ({pt 1 []}ᶜ : Set Space) := by
    intro v p hv ht hp
    change p = pt 1 [] at hp
    subst p
    apply no_tendsto (project 1 [] ∘ v)
    intro S hs
    have hl := ht.eventually ((odd_open (i := 1) (by decide)).eventually_mem
      (show pt 1 [] ∈ layer 1 by simp))
    rw [mem_map]
    filter_upwards [hl, ht.eventually (test_child 1 [] hs)] with n hn hn'
    exact hn' hn (hv n)
  obtain ⟨d, hd⟩ := ((open_iff.mp (isClosed_compl_iff.mp hc.isClosed)).tree 1 []
    (mem_singleton _)).exists
  simp at hd

/-- In an odd layer each of the root's child cones is relatively clopen. -/
theorem not_locallyConnected : ¬ LocallyConnectedSpace Space := by
  intro h
  obtain ⟨V, hs, hv, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    (pt 1 []) _ ((odd_open (i := 1) (by decide)).mem_nhds (by simp))
  obtain ⟨d, hd⟩ := ((open_iff.mp hv).tree 1 [] hx).exists
  let P := fun a : D ↦ a = d
  have hP : ∀ᶠ a in (u 1 [] : Filter D), ¬P a :=
    (late 1 [] d.1).mono fun a ha he ↦ ha.ne (congrArg Prod.fst he.symm)
  obtain ⟨W, hw, hw'⟩ := trace_open 1 _ (flare_open 1 [] P)
  obtain ⟨T, ht, ht'⟩ := trace_open 1 _ (compl_flare_open 1 [] hP)
  have hv' : V ⊆ W ∪ T := by
    intro p hp
    obtain ⟨x, rfl⟩ := hs hp
    simp only [mem_union, hw', ht']
    exact Classical.em _
  have hw'' : pt 1 [d] ∈ W := (hw' _).mpr ⟨d, rfl, by rfl⟩
  have ht'' : pt 1 [] ∈ T := (ht' _).mpr fun h' ↦ by simpa using longer h'
  obtain ⟨p, hp, hpw, hpt⟩ := hc.2 W T hw ht hv' ⟨_, hd, hw''⟩ ⟨_, hx, ht''⟩
  obtain ⟨x, rfl⟩ := hs hp
  exact (ht' _).mp hpt ((hw' _).mp hpw)

/-- First-level nodes with tag one. -/
private def markers (i : ℤ) : Set Space :=
  range fun n : ℕ ↦ pt i [(n, 1, default)]

private theorem closed_markers {i : ℤ} {S : Set Space} (hs : S ⊆ markers i) : IsClosed S := by
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  constructor
  · intro j x _
    apply large
    exact Eventually.of_forall fun n a h ↦ by
      obtain ⟨m, e⟩ := hs h
      simp at e
  · intro j hj x hx _ s
    apply Eventually.of_forall
    intro b y hy h
    obtain ⟨m, e⟩ := hs h
    have hl := hy.length_le
    rw [← (pt.inj e).2] at hl
    simp [port_ne_nil s hx] at hl
  · intro _
    filter_upwards [eventually_lt_atBot i] with j hj x h
    obtain ⟨m, e⟩ := hs h
    exact hj.ne (pt.inj e).1.symm
  · intro _
    filter_upwards [eventually_gt_atTop i] with j hj x h
    obtain ⟨m, e⟩ := hs h
    exact hj.ne (pt.inj e).1

private theorem marker_cover (i : ℤ) :
    CoverGames.Legal .compact {U : Set Space | IsOpen U ∧ (U ∩ markers i).Finite} := by
  have hi : (markers i).Infinite := infinite_range_of_injective
    (fun _ _ e ↦ by simpa using (pt.inj e).2)
  refine ⟨⟨∅, isOpen_empty, by simp⟩, fun _ h ↦ h.1, fun _ hu ↦ hi (by simpa using hu.2), ?_⟩
  intro K hk
  have hd : IsDiscrete (markers i) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun S hs ↦ ⟨S, closed_markers hs, inter_eq_self_of_subset_left hs⟩
  have hf := (IsCompact.inter_right (s := K) hk (closed_markers (Subset.refl (markers i)))).finite
    (hd.mono inter_subset_right)
  refine ⟨(markers i \ K)ᶜ, ⟨(closed_markers sdiff_subset).isOpen_compl,
    hf.subset ?_⟩, fun x hx h ↦ h.2 hx⟩
  exact fun x hx ↦ ⟨by_contra fun hn ↦ hx.1 ⟨hx.2, hn⟩, hx.2⟩

/-- Finite selections leave out one point in each layer. These points together
with the positive end form a compact set. -/
theorem not_kMenger : ¬ CoverGames.Wins .compact .fin .sequence Space := by
  intro h
  obtain ⟨F, _, hw⟩ := h.out
  let U := fun n : ℕ ↦ {V : Set Space | IsOpen V ∧ (V ∩ markers n).Finite}
  obtain ⟨hs, hc⟩ := hw U (fun n ↦ marker_cover n)
  have pick (n : ℕ) : ∃ y ∈ markers n, ∀ v ∈ F U n, y ∉ v := by
    have hi : (markers n).Infinite := infinite_range_of_injective
      (fun _ _ e ↦ by simpa using (pt.inj e).2)
    have hf : (F U n).Finite := (hs n).2
    have hf' := hf.biUnion (fun v hv ↦ show (v ∩ markers n).Finite from ((hs n).1 hv).2)
    obtain ⟨x, hx, hx'⟩ := not_subset.mp (fun a ↦ hi (hf'.subset a))
    exact ⟨x, hx, fun v hv h' ↦ hx' (mem_iUnion₂.mpr ⟨v, hv, h', hx⟩)⟩
  choose y hy hy' using pick
  have ht : Tendsto y atTop (𝓝 top) := by
    apply tendsto_nhds.mpr
    intro V ho hv
    filter_upwards [tendsto_natCast_atTop_atTop.eventually ((open_iff.mp ho).upper hv)]
      with n hn
    obtain ⟨m, h'⟩ := hy n
    rw [mem_preimage, ← h']
    exact hn _
  obtain ⟨v, hv, hsub⟩ := hc _ ht.isCompact_insert_range
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact hy' n v hn (hsub (Or.inr (mem_range_self n)))

end Kannan

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.EqualCardinalExample
section _Consolidated_007

/-!
# The Menger/non-Hurewicz construction when b equals d

The bounding-scale recursion applied to dominating targets produces a
dominating increasing scale under b=d. Each stage gives complementary
infinite supports whose enumerations escape that stage. The selected supports
with all finite supports are d-concentrated, but their complement enumeration
has unbounded continuous image. Thus the space has S1(Gamma,O), is Menger,
and fails the Hurewicz property, with exact cardinality d.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.CardinalCharacteristics

/-- Under b=d, the bounding-scale recursion can dominate all Baire functions. -/
theorem exists_increasing_dominating_scale (hbd : boundingNumber = dominatingNumber) :
    ∃ f : BoundingIndex → ℕ → ℕ, (∀ a, StrictMono (f a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsDominating (range f) := by
  obtain ⟨D, hD, hc⟩ := exists_dominating_cardinal_eq
  let E : BoundingIndex ≃ D := Classical.choice (Cardinal.eq.mp
    (cardinal_boundingIndex.trans (hbd.trans hc.symm)))
  let d (a : BoundingIndex) := (E a).val
  refine ⟨BoundingScale.family d, BoundingScale.strictMono_family d,
    fun _ _ hab ↦ BoundingScale.eventually_lt_family d hab, ?_⟩
  intro g
  obtain ⟨h, hh, hgh⟩ := hD g
  obtain ⟨a, ha⟩ := E.surjective ⟨h, hh⟩
  have he : d a = h := congrArg Subtype.val ha
  refine ⟨BoundingScale.family d a, mem_range_self a, ?_⟩
  rw [← he] at hgh
  exact hgh.trans (Eventually.of_forall (BoundingScale.le_family d a))

end TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- The actual alternating-interval supports, with every finite support adjoined. -/
def escapedScaleSet (f : BoundingIndex → ℕ → ℕ) : Set (ℕ → Bool) :=
  finiteSupport ∪ range (fun a ↦ ComplementEscape.code (f a))

/-- Every point of this space has infinite complementary support. -/
theorem complement_infinite_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (x : escapedScaleSet f) : bitComplement x.val ∈ infiniteSupport := by
  rcases x.property with hfin | ⟨a, ha⟩
  · change (support (bitComplement x.val)).Infinite
    rw [support_bitComplement]
    exact hfin.infinite_compl
  · rw [← ha]
    exact ComplementEscape.complement_code_infiniteSupport (f a)

/-- Increasing enumeration of complements defines the obstruction map. -/
def complementEnumeration (f : BoundingIndex → ℕ → ℕ) (x : escapedScaleSet f) : ℕ → ℕ :=
  supportEnum ⟨bitComplement x.val, complement_infinite_escapedScaleSet f x⟩

/-- The obstruction map is continuous into Baire space. -/
theorem continuous_complementEnumeration (f : BoundingIndex → ℕ → ℕ) :
    Continuous (complementEnumeration f) := by
  apply continuous_supportEnum.comp
  exact (continuous_bitComplement.comp continuous_subtypeVal).subtype_mk _

/-- Domination by the original scale forces unboundedness of the complement image. -/
theorem unbounded_complementEnumeration (f : BoundingIndex → ℕ → ℕ)
    (hd : IsDominating (range f)) : IsUnbounded (range (complementEnumeration f)) := by
  rintro ⟨g, hg⟩
  obtain ⟨_, ⟨a, rfl⟩, hga⟩ := hd g
  let x : escapedScaleSet f := ⟨ComplementEscape.code (f a), Or.inr (mem_range_self a)⟩
  exact ComplementEscape.complement_code_not_eventually_le (f a)
    ((hg _ (mem_range_self x)).trans hga)

/-- The unbounded continuous complement image rules out the Hurewicz property. -/
theorem not_hurewicz_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hd : IsDominating (range f)) : ¬Hurewicz (escapedScaleSet f) := by
  intro h
  exact unbounded_complementEnumeration f hd
    (h.isEventuallyBounded_range (continuous_complementEnumeration f))

/-- The escaping scale space remains concentrated on its finite-support core. -/
theorem concentrated_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hd : IsDominating (range f)) :
    ConcentratedOn (escapedScaleSet f) finiteSupport boundingNumber := by
  intro U hU hQU
  have hdisj : Disjoint Uᶜ finiteSupport := Set.disjoint_left.mpr fun _ hx hq ↦ hx (hQU hq)
  obtain ⟨g, hg⟩ := exists_bound_of_compact_disjoint_finiteSupport hU.isClosed_compl.isCompact hdisj
  obtain ⟨_, ⟨a, rfl⟩, hga⟩ := hd g
  have hs : escapedScaleSet f \ U ⊆ range (fun b : Iio a ↦ ComplementEscape.code (f b.val)) := by
    rintro x ⟨hx, hxU⟩
    rcases hx with hfin | ⟨b, rfl⟩
    · exact False.elim (hxU (hQU hfin))
    · let z : infiniteSupport :=
        ⟨ComplementEscape.code (f b), ComplementEscape.code_infiniteSupport (f b)⟩
      have hbg : supportEnum z ≤ᶠ[atTop] g := by
        apply Eventually.of_forall
        apply hg _ (strictMono_supportEnum z)
        rwa [rangeCode_supportEnum]
      have hba : b < a := by
        by_contra! hab
        have hab' : f a ≤ᶠ[atTop] f b := by
          rcases hab.eq_or_lt with he | hlt
          · exact Eventually.of_forall fun _ ↦ he ▸ le_rfl
          · exact (hi a b hlt).mono fun _ hn ↦ hn.le
        exact ComplementEscape.code_not_eventually_le (f b) (hbg.trans (hga.trans hab'))
      exact ⟨⟨b, hba⟩, rfl⟩
  exact (mk_le_mk_of_subset hs).trans_lt
    (mk_range_le.trans_lt (cardinal_initial_boundingIndex a))

/-- The escaping support space has exactly b points. -/
theorem cardinal_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hd : IsDominating (range f)) : #(escapedScaleSet f) = boundingNumber := by
  apply le_antisymm
  · calc
      #(escapedScaleSet f) ≤ #finiteSupport + #(range (fun a ↦ ComplementEscape.code (f a))) :=
        mk_union_le _ _
      _ ≤ ℵ₀ + boundingNumber := add_le_add
        (le_aleph0_iff_set_countable.mpr countable_finiteSupport)
        (mk_range_le.trans cardinal_boundingIndex.le)
      _ = boundingNumber := Cardinal.add_eq_right aleph0_lt_boundingNumber.le
        aleph0_lt_boundingNumber.le
  · exact (unbounded_complementEnumeration f hd).boundingNumber_le.trans mk_range_le

/-- Under b=d, an actual Cantor subspace of size d has S1(Gamma,O) but is not Hurewicz. -/
theorem exists_cantor_menger_not_hurewicz_of_bounding_eq_dominating
    (hbd : boundingNumber = dominatingNumber) :
    ∃ A : Set (ℕ → Bool), #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧ ¬Hurewicz A := by
  obtain ⟨f, _, hi, hd⟩ := exists_increasing_dominating_scale hbd
  have hc : ConcentratedOn (escapedScaleSet f) finiteSupport dominatingNumber :=
    hbd ▸ concentrated_escapedScaleSet f hi hd
  have hs := sOne_gamma_open_of_concentrated hc countable_finiteSupport
    finiteSupport_nonempty (show finiteSupport ⊆ escapedScaleSet f from subset_union_left)
  exact ⟨escapedScaleSet f, (cardinal_escapedScaleSet f hd).trans hbd,
    hs, menger_of_sOne_gamma_open hs, not_hurewicz_escapedScaleSet f hd⟩

end TopologyByExample.ScaleSets

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.ScatteredGaps
section _Consolidated_008

/-!
# Scattered spaces and obstructions to scatteredness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.ScatteredGaps

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A point is the only candidate for an isolated point of its own closure. -/
theorem td [ScatteredSpace X] : TDSpace X := by
  constructor
  intro x
  obtain ⟨y, hy, U, hu, h⟩ := ScatteredSpace.exists_isolated
    (s := closure ({x} : Set X)) ⟨x, subset_closure rfl⟩
  obtain ⟨V, hvu, hv, hyv⟩ := mem_nhds_iff.mp hu
  obtain ⟨z, hzv, he⟩ := mem_closure_iff.mp hy V hv hyv
  have hxv : x ∈ V := (show z = x from he) ▸ hzv
  have he : x = y := h ⟨hvu hxv, subset_closure rfl⟩
  subst y
  exact ⟨V, _, hv, isClosed_closure, Subset.antisymm
    (singleton_subset_iff.mpr ⟨hxv, subset_closure rfl⟩) (inter_subset_inter_left _ hvu |>.trans h)⟩

private theorem finite_remainder [T1Space Y] [ScatteredSpace X] {f : X → Y}
    (hf : IsOpenEmbedding f) (h : (range f)ᶜ.Finite) : ScatteredSpace Y := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hn : (s ∩ range f).Nonempty
  · exact ScatteredSpace.exists_isolated_of_isOpenEmbedding hf hn
  have hfin := h.subset (show s ⊆ (range f)ᶜ from fun y hy hr => hn ⟨y, hy, hr⟩)
  obtain ⟨x, hx⟩ := hs
  exact ⟨x, hx, _, (hfin.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
    (fun h => h.2 rfl), fun z hz => by by_contra h; exact hz.1 ⟨hz.2, h⟩⟩

open RankExtension in
/-- Removing the two new points leaves the open ordinal subspace. -/
theorem rank : ScatteredSpace RankExtension := by
  have := OmegaOne.scatteredSpace
  refine finite_remainder openEmbedding_pt ((finite_range apex).subset ?_)
  rintro (a|b) h
  · exact (h (mem_range_self _)).elim
  · exact mem_range_self _

open OpenProblems.Solutions.T2NotUrysohnSeqCompact in
/-- A scattered product and two poles. -/
theorem poles : ScatteredSpace Pt := by
  have := OmegaOne.scatteredSpace
  have : ScatteredSpace (OnePoint ℕ) := scatteredSpace_onePoint_iff.mpr inferInstance
  have he : IsOpenEmbedding Pt.old :=
    .of_continuous_injective_isOpenMap continuous_old old_injective fun _ => isOpen_image_old
  refine finite_remainder he ((finite_range Pt.pole).subset ?_)
  rintro (a|b) h
  · exact (h (mem_range_self _)).elim
  · exact mem_range_self _

open Spaces.DeletedFortCube in
/-- A deleted cube embeds into a triple product of scattered spaces. -/
theorem fort : ScatteredSpace Space := by
  let K := OnePoint DiscreteReal
  have : ScatteredSpace K := scatteredSpace_onePoint_iff.mpr inferInstance
  let f : Space → K × K × K := fun x => (x.val 0, x.val 1, x.val 2)
  refine ScatteredSpace.of_injective (f := f) ?_ ?_
  · intro x y h
    simp only [f, Prod.mk.injEq] at h
    apply Subtype.ext
    funext i
    fin_cases i
    · exact h.1
    · exact h.2.1
    · exact h.2.2
  · exact ((continuous_apply _).comp continuous_subtypeVal).prodMk
      (((continuous_apply _).comp continuous_subtypeVal).prodMk
        ((continuous_apply _).comp continuous_subtypeVal))

open Spaces.CompactT1NonCompactOpenHomeoSpace Point in
/-- Every grid point is isolated and the two remaining points are relatively discrete. -/
theorem grid : ScatteredSpace Point := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hc : ∃ i j, cell i j ∈ s
  · obtain ⟨i, j, hj⟩ := hc
    have ho : IsOpen ({cell i j} : Set Point) := ⟨by simp, by simp⟩
    exact ⟨_, hj, _, ho.mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  have hf : s.Finite := ((finite_singleton infinity).insert apex).subset (by
    rintro (_|_|⟨i,j⟩) h
    · exact .inl rfl
    · exact .inr rfl
    · exact (hc ⟨i,j,h⟩).elim)
  exact ⟨x, hx, _, (hf.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
    (fun h => h.2 rfl), fun z hz => by by_contra h; exact hz.1 ⟨hz.2, h⟩⟩

open Spaces.WilanskyUltrafilterSpace in
/-- Removing all isolated natural numbers leaves a discrete remainder. -/
theorem wilansky : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hn : ∃ n, nat n ∈ s
  · obtain ⟨n, hn⟩ := hn
    have ho : IsOpen ({nat n} : Set Space) := by
      intro b h
      cases (show tip b = nat n from h)
    exact ⟨_, hn, _, ho.mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  cases x with
  | inl n => exact (hn ⟨n, hx⟩).elim
  | inr b =>
    refine ⟨_, hx, _, (open_window b univ_mem).mem_nhds (.inl rfl), ?_⟩
    rintro y ⟨hy | ⟨n, _, rfl⟩, hs⟩
    · exact hy
    exact (hn ⟨n, hs⟩).elim

open NonCoherentAlexandrovSpace in
/-- Each natural is maximal, and the two bottom points are incomparable. -/
theorem alex : ScatteredSpace NonCoherentAlexandrovSpace := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hn : ∃ n : ℕ, (⟨.inr n⟩ : NonCoherentAlexandrovSpace) ∈ s
  · obtain ⟨n, hn⟩ := hn
    have ho : IsOpen ({⟨.inr n⟩} : Set NonCoherentAlexandrovSpace) := by
      apply isOpen_iff.mpr
      rintro x (rfl : x = _) y (rfl|h)
      · rfl
      · cases h.1
    exact ⟨_, hn, _, ho.mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  have ho : IsOpen {y | ncle x y} := by
    apply isOpen_iff.mpr
    intro a ha b hb
    exact NonCoherentAlexandrovSpace.specLE_iff.mp
      ((NonCoherentAlexandrovSpace.specLE_iff.mpr ha).trans
        (NonCoherentAlexandrovSpace.specLE_iff.mpr hb))
  refine ⟨_, hx, _, ho.mem_nhds (Or.inl rfl), ?_⟩
  rintro ⟨b|n⟩ ⟨hy, hs⟩
  · exact (hy.resolve_right (fun h => by cases h.2)).symm
  · exact (hn ⟨n, hs⟩).elim

open Spaces.TorsionHomeoNonCompactOpenSpace Point in
/-- The markers form a chain with no maximal point in the specialization order. -/
theorem markers : ¬ScatteredSpace Point := by
  intro h
  obtain ⟨_, ⟨n, rfl⟩, U, hu, hh⟩ := ScatteredSpace.exists_isolated (range_nonempty mark)
  obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  have he : mark (n+1) = mark n :=
    hh ⟨hvu (hv.1 n hx (show mark (n+1) ∈ tail n from Nat.le_succ _)), mem_range_self _⟩
  exact n.succ_ne_self (mark.inj he)

/-- A sheet contains a continuous injective copy of Novák's space. -/
theorem doubleNovak : ¬ScatteredSpace DoubleNovak.Space := fun _ =>
  NovakSpace.not_scatteredSpace
    (ScatteredSpace.of_injective (WithOrigins.chart_injective (p := DoubleNovak.point) false)
      (WithOrigins.continuous_chart _))

open OpenProblems.Solutions.TbeOp0265 in
/-- The embedding of Rudin's Dowker space obstructs scatteredness. -/
theorem dow :
    ¬ScatteredSpace OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker := by
  intro h
  apply RudinDowker.not_scatteredSpace
  refine ScatteredSpace.of_injective ?_ (continuous_iota RudinDowker.Space)
  intro x y he
  by_contra hn
  obtain ⟨C, hc, hxc, hyc⟩ := exists_isClopen_separating
    (isClosed_singleton (x := x)) (isClosed_singleton (x := y)) (by simpa)
  obtain ⟨_, _, _, _, hd, hx, hy⟩ := exists_separating_open RudinDowker.Space hc
  have e : emb RudinDowker.Space x = emb RudinDowker.Space y := congrArg Subtype.val he
  exact disjoint_left.mp hd (hx x (hxc rfl))
    (e.symm ▸ hy y (fun hh => disjoint_left.mp hyc hh rfl))

open OpenProblems.Solutions.Kulesza in
/-- Binary sequences using zero and one embed into Kulesza's space. -/
theorem kulesza : ¬ScatteredSpace KuleszaSpace := by
  intro h
  let b : Bool → OmegaOne := fun i => if i then Order.succ ⊥ else ⊥
  have hb (i) : ¬ Order.IsSuccLimit (b i) := by
    cases i
    · exact Order.not_isSuccLimit_bot
    · exact Order.not_isSuccLimit_succ _
  let f : (ℕ → Bool) → KuleszaSpace := fun x =>
    ⟨fun n => b (x n), hb _, fun _ h => (hb _ h).elim⟩
  apply not_subsingleton Bool
  apply scatteredSpace_pi_nat_iff.mp
  refine ScatteredSpace.of_injective (f := f) ?_ ?_
  · have hi : Function.Injective b := by
      intro i j he
      cases i <;> cases j <;> simp [b, (Order.lt_succ (⊥ : OmegaOne)).ne,
        (Order.lt_succ (⊥ : OmegaOne)).ne'] at *
    intro x y he
    exact funext fun n => hi (congrFun (congrArg Subtype.val he) n)
  · exact (continuous_pi fun n => (continuous_of_discreteTopology (f := b)).comp
      (continuous_apply n)).subtype_mk _

open S2MillerRefinements S2MillerRefinements.RatNiemytzki in
/-- The rational horizontal line in a single chart has no isolated points. -/
theorem corkscrew : ¬ScatteredSpace DeletedRatNiemytzkiCorkscrew := by
  intro h
  let r : ℚ → RatNiemytzki := fun q => ratPt q 1 one_pos
  have continuous_ratCast : Continuous ((↑) : ℚ → ℝ) := by
    rw [Metric.continuous_iff]
    intro x ε hε
    exact ⟨ε, hε, fun y hy => by rwa [Rat.dist_eq] at hy⟩
  have hr : Continuous r := by
    refine Continuous.subtype_mk ?_ _
    apply continuous_iff_continuousAt.mpr
    intro q
    exact (Niemytzki.continuousAt_ofPlane (q := ((q : ℝ), ((1 : ℚ) : ℝ)))
      (by simp)).comp (f := fun z : ℚ => ((z : ℝ), ((1 : ℚ) : ℝ)))
        (continuous_ratCast.prodMk continuous_const).continuousAt
  let f : ℚ → DeletedRatNiemytzkiCorkscrew := fun q =>
    ⟨ratNiemytzkiGluing.chart 0 (r q), by intro he; cases he⟩
  have hi : Function.Injective f := by
    intro q t he
    have e : r q = r t := (ratNiemytzkiGluing.closedEmbedding_chart 0).injective
      (congrArg Subtype.val he)
    have ee := congrArg (fun p : RatNiemytzki => p.val.toPlane.1) e
    simpa [r, toPlane_ratPt] using ee
  have := ScatteredSpace.of_injective hi
    (((ratNiemytzkiGluing.continuous_chart 0).comp hr).subtype_mk _)
  obtain ⟨x, _, U, hu, h⟩ := ScatteredSpace.exists_isolated (univ_nonempty (α := ℚ))
  obtain ⟨z, hz, hu⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin ({x}ᶜ) hu)
  exact hz (h ⟨hu, trivial⟩)

open OrdinalFan in
/-- Away from the two apices the closed quotient map has singleton fibres. -/
theorem ordinal : ScatteredSpace OrdinalFan := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  let t := s \ range apex
  rcases t.eq_empty_or_nonempty with he | ht
  · have hf : s.Finite := (finite_range apex).subset (sdiff_eq_empty.mp he)
    obtain ⟨x, hx⟩ := hs
    exact ⟨x, hx, _, (hf.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
      (fun h => h.2 rfl), fun z hz => by by_contra h; exact hz.1 ⟨hz.2, h⟩⟩
  obtain ⟨x, hx, U, hu, hh⟩ := ScatteredSpace.exists_isolated
    (ht.preimage surjective_collapse)
  obtain ⟨V, hvu, hv, hxv⟩ := mem_nhds_iff.mp hu
  have hn : collapse x ∉ collapse '' Vᶜ := by
    rintro ⟨z, hz, he⟩
    have hx' : collapse x ∉ range apex := hx.2
    cases x with
    | pt a i =>
      have : z ∈ collapse ⁻¹' {OrdinalFan.grid a i} := he
      rw [preimage_grid] at this
      exact hz ((mem_singleton_iff.mp this).symm ▸ hxv)
    | tip _ _ => exact hx' (mem_range_self _)
    | top _ _ _ => exact hx' (mem_range_self _)
  refine ⟨_, hx.1, _, inter_mem
    ((isClosedMap_collapse _ hv.isClosed_compl).isOpen_compl.mem_nhds hn)
    ((finite_range apex).isClosed.isOpen_compl.mem_nhds hx.2), ?_⟩
  rintro y ⟨⟨hy, hya⟩, hys⟩
  obtain ⟨z, rfl⟩ := surjective_collapse y
  have hz : z ∈ V := by by_contra hh; exact hy ⟨z, hh, rfl⟩
  exact congrArg collapse (show z = x from hh ⟨hvu hz, hys, hya⟩)

end TopologyByExample.ScatteredGaps

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.StrictCardinalExample
section _Consolidated_009

/-!
# The exact-size-d construction when b is smaller than d

A size-b unbounded Baire family is placed in one clopen part of Cantor space,
and an actual d-scale with finite supports in the other. The former adds
fewer than d points to a d-concentrated set, so the union has S1(Gamma,O).
The topological-sum presentation retains an unbounded continuous Baire image,
which rules out Hurewicz selection. The cardinality of the union is exactly d.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- Under b<d, a Cantor subset of exact size d has S1(Gamma,O) but is not Hurewicz. -/
theorem exists_cantor_menger_not_hurewicz_of_bounding_lt_dominating
    (hbd : boundingNumber < dominatingNumber) :
    ∃ A : Set (ℕ → Bool), #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧ ¬Hurewicz A := by
  obtain ⟨F, hF, hFc⟩ := exists_unbounded_cardinal_eq
  obtain ⟨f, hf, hi, hd⟩ := exists_dominating_scale
  let C := withFiniteSupport f
  let j : F ⊕ C → ℕ → Bool :=
    Sum.elim (tagged false ∘ baireCantor ∘ Subtype.val) (tagged true ∘ Subtype.val)
  have hj : IsEmbedding j := isEmbedding_tagged_sum
    (isEmbedding_baireCantor.comp IsEmbedding.subtypeVal) IsEmbedding.subtypeVal
  let A := range j
  let B := tagged false '' (baireCantor '' F)
  let D := tagged true '' C
  have hAD : A = B ∪ D := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      cases x with
      | inl x => exact Or.inl ⟨baireCantor x.val, ⟨x.val, x.property, rfl⟩, rfl⟩
      | inr x => exact Or.inr ⟨x.val, x.property, rfl⟩
    · rintro (⟨_, ⟨x, hx, rfl⟩, rfl⟩ | ⟨x, hx, rfl⟩)
      · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
      · exact ⟨Sum.inr ⟨x, hx⟩, rfl⟩
  have hBc : #B < dominatingNumber :=
    (mk_image_le.trans (mk_image_le.trans hFc.le)).trans_lt hbd
  have hconcD : ConcentratedOn D (tagged true '' finiteSupport) dominatingNumber :=
    (concentrated_dominatingScale f hf hi hd).image (tagged true) (continuous_tagged true)
  have hconcA : ConcentratedOn A (tagged true '' finiteSupport) dominatingNumber :=
    hAD ▸ hconcD.union_small hBc aleph0_lt_dominatingNumber.le
  have hQA : tagged true '' finiteSupport ⊆ A := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨Sum.inr ⟨x, finiteSupport_subset_withFiniteSupport f hx⟩, rfl⟩
  have hS := sOne_gamma_open_of_concentrated hconcA
    (countable_finiteSupport.image (tagged true)) (finiteSupport_nonempty.image _) hQA
  have hcard : #A = dominatingNumber := by
    change #(range j) = dominatingNumber
    rw [mk_range_eq _ hj.injective, mk_sum, lift_id, lift_id, hFc,
      cardinal_withFiniteSupport_dominatingScale f hf hi]
    exact Cardinal.add_eq_right aleph0_lt_dominatingNumber.le boundingNumber_le_dominatingNumber
  refine ⟨A, hcard, hS, menger_of_sOne_gamma_open hS, ?_⟩
  intro hH
  let E : (F ⊕ C) ≃ₜ A := hj.toHomeomorph
  let Ψ : F ⊕ C → ℕ → ℕ := Sum.elim Subtype.val (fun _ _ ↦ 0)
  have hΨ : Continuous Ψ := continuous_subtypeVal.sumElim continuous_const
  have hb := hH.isEventuallyBounded_range (hΨ.comp E.symm.continuous)
  rw [E.symm.surjective.range_comp] at hb
  apply hF (hb.mono ?_)
  intro g hg
  exact ⟨Sum.inl ⟨g, hg⟩, rfl⟩

end TopologyByExample.ScaleSets

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.SwingleMillerMainClosures
section _Consolidated_010

/-!
# Main-property closures for the Swingle expansions and Miller–Nyikos blow-ups

This file establishes general transfer and obstruction theorems for `MillerConeBlowUp` and
`DenseFilterExpansion.Data.Space`, and applies them to close main-property cells for the six
spaces in `TopologyByExample.Spaces.SwingleProfiles` and the eight spaces in
`TopologyByExample.Spaces.MillerNyikosBlowUpSpaces`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.SwingleMillerMainClosures

open OrdinalCombinatorics

/-! ### Part 1: General topological helpers -/

private theorem interior_closure_interior_closure {X : Type*} [TopologicalSpace X] (s : Set X) :
    interior (closure (interior (closure s))) = interior (closure s) :=
  Subset.antisymm
    (interior_mono (closure_minimal interior_subset isClosed_closure))
    (interior_maximal subset_closure isOpen_interior)

private theorem dense_inter_dense_open {X : Type*} [TopologicalSpace X] {s t : Set X}
    (hs : Dense s) (ht : Dense t) (hto : IsOpen t) : Dense (s ∩ t) := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hx, hxU⟩ := hs.exists_mem_open (hUo.inter hto) (ht.inter_open_nonempty U hUo hUne)
  exact ⟨x, hxU.1, hx, hxU.2⟩

/-- `UniformCone X` is first countable whenever `X` is first countable. -/
theorem firstCountableTopology_uniformCone {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] : FirstCountableTopology (UniformCone X) where
  nhds_generated_countable z := by
    cases z with
    | none =>
      have hbasis : (𝓝 (UniformCone.apex : UniformCone X)).HasBasis (fun _ : ℕ ↦ True)
          (fun n : ℕ ↦ UniformCone.height ⁻¹' Iio (1 / ((n : ℝ) + 1))) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
        · obtain ⟨ε, hε, hstrip⟩ := UniformCone.exists_strip_subset hs
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
          refine ⟨n, trivial, fun w hw ↦ hstrip (lt_trans hw hn)⟩
        · have ho : IsOpen (UniformCone.height ⁻¹' Iio (1 / ((n : ℝ) + 1)) : Set (UniformCone X)) :=
            isOpen_Iio.preimage UniformCone.continuous_height
          have ha : (UniformCone.apex : UniformCone X) ∈
              UniformCone.height ⁻¹' Iio (1 / ((n : ℝ) + 1)) := by
            change UniformCone.height (UniformCone.apex : UniformCone X) < _
            rw [UniformCone.height_apex]
            positivity
          exact Filter.mem_of_superset (ho.mem_nhds ha) hn
      exact hbasis.isCountablyGenerated
    | some p =>
      change (𝓝 (UniformCone.of p)).IsCountablyGenerated
      rw [← UniformCone.isOpenEmbedding_of.map_nhds_eq p]
      exact inferInstance

/-- `DoubleJones.Raw Y` is first countable whenever `Y` is first countable. -/
theorem firstCountableTopology_doubleJones_raw {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] : FirstCountableTopology (DoubleJones.Raw Y) where
  nhds_generated_countable x := by
    cases x with
    | neg =>
      have hbasis : (𝓝 (DoubleJones.Raw.neg : DoubleJones.Raw Y)).HasBasis (fun _ : ℤ ↦ True)
          (fun N : ℤ ↦ DoubleJones.Raw.lower N) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨N, _, hN⟩ ↦
          Filter.mem_of_superset ((DoubleJones.Raw.isClopen_lower N).2.mem_nhds trivial) hN⟩⟩
        obtain ⟨U, hUs, hUo, hneg⟩ := mem_nhds_iff.mp hs
        obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hUo).2.1 hneg
        refine ⟨N, trivial, fun w hw ↦ hUs ?_⟩
        cases w with
        | neg => exact hneg
        | pos => exact False.elim hw
        | layer n y => exact hN n hw y
      exact hbasis.isCountablyGenerated
    | pos =>
      have hbasis : (𝓝 (DoubleJones.Raw.pos : DoubleJones.Raw Y)).HasBasis (fun _ : ℤ ↦ True)
          (fun N : ℤ ↦ DoubleJones.Raw.upper N) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨N, _, hN⟩ ↦
          Filter.mem_of_superset ((DoubleJones.Raw.isClopen_upper N).2.mem_nhds trivial) hN⟩⟩
        obtain ⟨U, hUs, hUo, hpos⟩ := mem_nhds_iff.mp hs
        obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hUo).2.2 hpos
        refine ⟨N, trivial, fun w hw ↦ hUs ?_⟩
        cases w with
        | neg => exact False.elim hw
        | pos => exact hpos
        | layer n y => exact hN n hw y
      exact hbasis.isCountablyGenerated
    | layer n y =>
      have hinj : Function.Injective (DoubleJones.Raw.layer (Y := Y) n) := fun _ _ h ↦ by
        cases h; rfl
      have hopen : IsOpenEmbedding (DoubleJones.Raw.layer (Y := Y) n) :=
        IsOpenEmbedding.of_continuous_injective_isOpenMap
          (DoubleJones.Raw.continuous_layer n) hinj (DoubleJones.Raw.isOpenMap_layer n)
      rw [← hopen.map_nhds_eq y]
      exact inferInstance

/-- `DoubleJones.Space d` is first countable whenever `Y` is first countable. -/
theorem firstCountableTopology_doubleJones {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] (d : DoubleJones.Data Y) :
    FirstCountableTopology (DoubleJones.Space d) where
  nhds_generated_countable x := by
    let _ : FirstCountableTopology (DoubleJones.Raw Y) := firstCountableTopology_doubleJones_raw
    let F : Set (DoubleJones.Raw Y) := d.quotient ⁻¹' {x}
    have hFfin : F.Finite := d.finite_fibre x
    have hbas : ∀ z : DoubleJones.Raw Y, ∃ U : ℕ → Set (DoubleJones.Raw Y),
        (∀ n, IsOpen (U n)) ∧ (𝓝 z).HasAntitoneBasis U := fun z ↦ by
      obtain ⟨U, hU⟩ := exists_antitone_basis (𝓝 z)
      refine ⟨fun n ↦ interior (U n), fun _ ↦ isOpen_interior, ?_⟩
      refine ⟨⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦
        Filter.mem_of_superset (interior_mem_nhds.mpr (hU.mem n)) hn⟩⟩,
        fun _ _ h ↦ interior_mono (hU.antitone h)⟩
      obtain ⟨n, hn⟩ := hU.mem_iff.mp hs
      exact ⟨n, trivial, interior_subset.trans hn⟩
    choose U hUo hUb using hbas
    let V : ℕ → Set (DoubleJones.Raw Y) := fun n ↦ ⋃ z ∈ F, U z n
    have hVo : ∀ n, IsOpen (V n) := fun n ↦ isOpen_biUnion fun z _ ↦ hUo z n
    let K : ℕ → Set (DoubleJones.Space d) := fun n ↦ kernImage d.quotient (V n)
    have hbasis : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) K := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
      · obtain ⟨W, hWs, hWo, hxW⟩ := mem_nhds_iff.mp hs
        have hpre : ∀ z ∈ F, d.quotient ⁻¹' W ∈ 𝓝 z := fun z hz ↦
          (hWo.preimage d.isQuotientMap.continuous).mem_nhds (by simpa [F] using hz ▸ hxW)
        have hex : ∀ z : F, ∃ m : ℕ, U z.val m ⊆ d.quotient ⁻¹' W := fun z ↦
          (hUb z.val).mem_iff.mp (hpre z.val z.property)
        choose m hm using hex
        let _ : Fintype F := hFfin.fintype
        let M : ℕ := (Finset.univ : Finset F).sup m
        refine ⟨M, trivial, fun y hy ↦ hWs ?_⟩
        obtain ⟨z, rfl⟩ := d.surjective_quotient y
        have hzV : z ∈ V M := hy rfl
        obtain ⟨w, hwF, hzw⟩ := mem_iUnion₂.mp hzV
        have hle : m ⟨w, hwF⟩ ≤ M := Finset.le_sup (Finset.mem_univ (⟨w, hwF⟩ : F))
        exact hm ⟨w, hwF⟩ ((hUb w).antitone hle hzw)
      · have hKo : IsOpen (K n) := isClosedMap_iff_kernImage.mp d.isClosedMap (hVo n)
        have hxK : x ∈ K n := fun z hz ↦
          mem_iUnion₂.mpr ⟨z, hz, mem_of_mem_nhds ((hUb z).mem n)⟩
        exact Filter.mem_of_superset (hKo.mem_nhds hxK) hn
    exact hbasis.isCountablyGenerated

/-- `RationalKSpace` is first countable. -/
theorem firstCountableTopology_rationalKSpace : FirstCountableTopology RationalKSpace where
  nhds_generated_countable x := by
    by_cases hx0 : x.val = 0
    · have hxeq : x = ⟨0⟩ := RationalKSpace.ext hx0
      subst hxeq
      let B : ℕ → Set RationalKSpace :=
        fun n ↦ {y | |(y.val : ℝ)| < 1 / ((n : ℝ) + 1) ∧ y.val ∉ RationalKSpace.KSet}
      have hBo : ∀ n, IsOpen (B n) := fun n ↦ by
        refine ⟨fun y hy hy0 ↦ ?_,
          fun _ ↦ ⟨1 / ((n : ℝ) + 1), by positivity, fun z hz hzK ↦ ⟨hz, hzK⟩⟩⟩
        have hopenK : IsOpen (RationalKSpace.val ⁻¹' RationalKSpace.KSet)ᶜ :=
          RationalKSpace.isClosed_KSet.isOpen_compl
        obtain ⟨δ₁, hδ₁, hK⟩ := hopenK.1 y hy.2 hy0
        let δ₂ := 1 / ((n : ℝ) + 1) - |(y.val : ℝ)|
        have hδ₂ : 0 < δ₂ := sub_pos.mpr hy.1
        refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun z hz ↦ ⟨?_, hK z (hz.trans_le (min_le_left _ _))⟩⟩
        have hlt : |(z : ℝ) - (y.val : ℝ)| < δ₂ := hz.trans_le (min_le_right _ _)
        have htri : |(z : ℝ)| ≤ |(z : ℝ) - (y.val : ℝ)| + |(y.val : ℝ)| := by
          simpa using abs_add_le ((z : ℝ) - (y.val : ℝ)) (y.val : ℝ)
        dsimp [δ₂] at hlt
        linarith
      have hbasis : (𝓝 (⟨0⟩ : RationalKSpace)).HasBasis (fun _ : ℕ ↦ True) B := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦
          Filter.mem_of_superset
            ((hBo n).mem_nhds ⟨by simp only [Rat.cast_zero, abs_zero]; positivity,
              RationalKSpace.zero_notMem_KSet⟩) hn⟩⟩
        obtain ⟨U, hUs, hUo, h0U⟩ := mem_nhds_iff.mp hs
        obtain ⟨ε, hε, hUε⟩ := hUo.2 h0U
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        exact ⟨n, trivial, fun y hy ↦ hUs (hUε y.val (hy.1.trans hn) hy.2)⟩
      exact hbasis.isCountablyGenerated
    · let B : ℕ → Set RationalKSpace :=
        fun n ↦ {y | |(y.val : ℝ) - (x.val : ℝ)| < min (1 / ((n : ℝ) + 1)) |(x.val : ℝ)|}
      have hBo : ∀ n, IsOpen (B n) := fun n ↦ by
        refine ⟨fun y hy _ ↦ ?_, fun h0 ↦ ?_⟩
        · let δ := min (1 / ((n : ℝ) + 1)) |(x.val : ℝ)| - |(y.val : ℝ) - (x.val : ℝ)|
          have hδ : 0 < δ := sub_pos.mpr hy
          refine ⟨δ, hδ, fun z hz ↦ ?_⟩
          have htri : |(z : ℝ) - (x.val : ℝ)| ≤
              |(z : ℝ) - (y.val : ℝ)| + |(y.val : ℝ) - (x.val : ℝ)| := by
            have heq : (z : ℝ) - (x.val : ℝ) =
                ((z : ℝ) - (y.val : ℝ)) + ((y.val : ℝ) - (x.val : ℝ)) := by ring
            rw [heq]
            exact abs_add_le _ _
          dsimp [δ] at hz
          change |(z : ℝ) - (x.val : ℝ)| < min (1 / ((n : ℝ) + 1)) |(x.val : ℝ)|
          linarith
        · exfalso
          have h0' : |((0 : ℚ) : ℝ) - (x.val : ℝ)| <
              min (1 / ((n : ℝ) + 1)) |(x.val : ℝ)| := h0
          simp only [Rat.cast_zero, zero_sub, abs_neg] at h0'
          exact not_lt_of_ge (min_le_right _ _) h0'
      have hbasis : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) B := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
        · obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
          obtain ⟨ε, hε, hUε⟩ := hUo.1 x hxU hx0
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
          exact ⟨n, trivial,
            fun y hy ↦ hUs (hUε y.val ((hy.trans_le (min_le_left _ _)).trans hn))⟩
        · have hxB : x ∈ B n := by
            change |(x.val : ℝ) - (x.val : ℝ)| < min (1 / ((n : ℝ) + 1)) |(x.val : ℝ)|
            rw [sub_self, abs_zero]
            exact lt_min (by positivity) (abs_pos.mpr (by exact_mod_cast hx0))
          exact Filter.mem_of_superset ((hBo n).mem_nhds hxB) hn
      exact hbasis.isCountablyGenerated

/-- `CountablyTightSpace` is hereditary under inducing maps. -/
theorem not_countablyTightSpace_of_isInducing {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsInducing f) (h : ¬CountablyTightSpace X) :
    ¬CountablyTightSpace Y := by
  intro hct
  apply h
  refine ⟨fun A x hx ↦ ?_⟩
  have hfx : f x ∈ closure (f '' A) := by
    rw [hf.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨C', hC'sub, hC'cnt, hfxC'⟩ := hct.out (f '' A) (f x) hfx
  classical
  have hmem : ∀ y : C', ∃ a ∈ A, f a = y.val := fun y ↦ hC'sub y.property
  choose g hgA hgf using hmem
  let C : Set X := range g
  refine ⟨C, ?_, ?_, ?_⟩
  · rintro _ ⟨y, rfl⟩; exact hgA y
  · have : Countable C' := hC'cnt.to_subtype
    exact countable_range g
  · rw [hf.closure_eq_preimage_closure_image]
    have himg : f '' C = C' := by
      ext z
      constructor
      · rintro ⟨_, ⟨y, rfl⟩, rfl⟩; rw [hgf y]; exact y.property
      · intro hz; exact ⟨g ⟨z, hz⟩, mem_range_self _, hgf ⟨z, hz⟩⟩
    rwa [himg]

/-- `CantorContinuumCube` (`ℝ → Bool`) is not countably tight. -/
theorem not_countablyTightSpace_cantorContinuumCube :
    ¬CountablyTightSpace CantorContinuumCube := by
  intro hct
  let z : CantorContinuumCube := fun _ ↦ false
  let A : Set CantorContinuumCube := {f | {r : ℝ | f r = false}.Finite}
  have hzcl : z ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hzU
    obtain ⟨I, V, hV, hsub⟩ := isOpen_pi_iff.mp hUo z hzU
    classical
    let f : CantorContinuumCube := fun r ↦ decide (r ∉ I)
    refine ⟨f, hsub fun r hr ↦ ?_, ?_⟩
    · have hr' : r ∈ I := hr
      have : f r = z r := by simp [f, z, hr']
      simpa [this] using (hV r hr).2
    · change {r : ℝ | f r = false}.Finite
      have heq : {r : ℝ | f r = false} = (I : Set ℝ) := by ext r; simp [f]
      rw [heq]
      exact I.finite_toSet
  obtain ⟨C, hCA, hCcnt, hzC⟩ := hct.out A z hzcl
  have hunion : (⋃ f ∈ C, {r : ℝ | f r = false}).Countable :=
    hCcnt.biUnion fun f hf ↦ (hCA hf).countable
  have hnotuniv : (⋃ f ∈ C, {r : ℝ | f r = false}) ≠ univ := by
    intro heq
    exact Cardinal.not_countable_real (heq ▸ hunion)
  obtain ⟨r₀, hr₀⟩ : ∃ r₀ : ℝ, r₀ ∉ ⋃ f ∈ C, {r : ℝ | f r = false} := by
    by_contra! hall
    exact hnotuniv (eq_univ_of_forall hall)
  let U : Set CantorContinuumCube := (fun f : CantorContinuumCube ↦ f r₀) ⁻¹' {false}
  have hUo : IsOpen U := (isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply r₀)
  obtain ⟨f, hfU, hfC⟩ := mem_closure_iff.mp hzC U hUo rfl
  exact hr₀ (mem_iUnion₂.mpr ⟨f, hfC, hfU⟩)

/-- `NaturalsContinuumPower` (`unitInterval → ℕ`) is not countably tight. -/
theorem not_countablyTightSpace_naturalsContinuumPower :
    ¬CountablyTightSpace NaturalsContinuumPower := by
  intro hct
  let z : NaturalsContinuumPower := fun _ ↦ 0
  let A : Set NaturalsContinuumPower := {f | {r : unitInterval | f r = 0}.Finite}
  have hzcl : z ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hzU
    obtain ⟨I, V, hV, hsub⟩ := isOpen_pi_iff.mp hUo z hzU
    classical
    let f : NaturalsContinuumPower := fun r ↦ if r ∈ I then 0 else 1
    refine ⟨f, hsub fun r hr ↦ ?_, ?_⟩
    · have hr' : r ∈ I := hr
      have : f r = z r := by simp [f, z, hr']
      simpa [this] using (hV r hr).2
    · change {r : unitInterval | f r = 0}.Finite
      have heq : {r : unitInterval | f r = 0} = (I : Set unitInterval) := by ext r; simp [f]
      rw [heq]
      exact I.finite_toSet
  obtain ⟨C, hCA, hCcnt, hzC⟩ := hct.out A z hzcl
  have hunion : (⋃ f ∈ C, {r : unitInterval | f r = 0}).Countable :=
    hCcnt.biUnion fun f hf ↦ (hCA hf).countable
  have hnotuniv : (⋃ f ∈ C, {r : unitInterval | f r = 0}) ≠ univ := by
    intro heq
    have hcnt : Countable unitInterval := countable_univ_iff.mp (heq ▸ hunion)
    have hle : #unitInterval ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [Cardinal.mk_unitInterval] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  obtain ⟨r₀, hr₀⟩ : ∃ r₀ : unitInterval, r₀ ∉ ⋃ f ∈ C, {r : unitInterval | f r = 0} := by
    by_contra! hall
    exact hnotuniv (eq_univ_of_forall hall)
  let U : Set NaturalsContinuumPower := (fun f : NaturalsContinuumPower ↦ f r₀) ⁻¹' {0}
  have hUo : IsOpen U := (isOpen_discrete ({0} : Set ℕ)).preimage (continuous_apply r₀)
  obtain ⟨f, hfU, hfC⟩ := mem_closure_iff.mp hzC U hUo rfl
  exact hr₀ (mem_iUnion₂.mpr ⟨f, hfC, hfU⟩)

/-- `SequentiallyDiscreteSpace` passes back along continuous injections. -/
theorem not_sequentiallyDiscreteSpace_of_continuous_injective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) (hinj : Function.Injective f)
    (h : ¬SequentiallyDiscreteSpace X) : ¬SequentiallyDiscreteSpace Y := by
  intro hsd
  apply h
  refine ⟨fun u x hu ↦ ?_⟩
  have hfu : Tendsto (f ∘ u) atTop (𝓝 (f x)) := (hf.tendsto x).comp hu
  filter_upwards [hsd.eventually_eq_of_tendsto (f ∘ u) (f x) hfu] with n hn
  exact hinj hn

/-- `LindelofSpace` is closed-hereditary. -/
theorem not_lindelofSpace_of_isClosedEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsClosedEmbedding f) (h : ¬LindelofSpace X) :
    ¬LindelofSpace Y := by
  intro _
  apply h
  have hL : IsLindelof (range f) := hf.isClosed_range.isLindelof
  have hL' : IsLindelof (univ : Set X) := by
    rw [hf.isInducing.isLindelof_iff]
    simpa [image_univ] using hL
  exact ⟨hL'⟩

/-- `SemiregularSpace` is preserved by disjoint sums. -/
theorem semiregularSpace_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SemiregularSpace X] [SemiregularSpace Y] : SemiregularSpace (X ⊕ Y) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun z U hzU hUo ↦ ?_⟩
  · rw [← hs]; exact isOpen_interior
  · cases z with
    | inl x =>
      obtain ⟨V, hVreg, hxV, hVU⟩ :=
        (SemiregularSpace.isTopologicalBasis (X := X)).exists_subset_of_mem_open hzU
          (hUo.preimage continuous_inl)
      have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
      refine ⟨Sum.inl '' V, ?_, mem_image_of_mem _ hxV, image_subset_iff.mpr hVU⟩
      change interior (closure (Sum.inl '' V)) = Sum.inl '' V
      rw [(IsClosedEmbedding.inl (X := X) (Y := Y)).closure_image_eq V]
      refine Subset.antisymm ?_
        (interior_maximal (image_mono subset_closure)
          ((IsOpenEmbedding.inl (X := X) (Y := Y)).isOpenMap V hVo))
      rintro w hw
      have hw' : w ∈ Sum.inl '' closure V := interior_subset hw
      obtain ⟨x', _, rfl⟩ := hw'
      have hx' : x' ∈ interior (closure V) := by
        refine mem_interior.mpr ⟨(Sum.inl : X → X ⊕ Y) ⁻¹'
          interior (closure ((Sum.inl : X → X ⊕ Y) '' V)), ?_,
          isOpen_interior.preimage continuous_inl, ?_⟩
        · intro a ha
          have ha' : (Sum.inl a : X ⊕ Y) ∈ Sum.inl '' closure V := by
            rw [← (IsClosedEmbedding.inl (X := X) (Y := Y)).closure_image_eq V]
            exact interior_subset ha
          obtain ⟨b, hb, hab⟩ := ha'
          exact Sum.inl.inj hab ▸ hb
        · simpa [(IsClosedEmbedding.inl (X := X) (Y := Y)).closure_image_eq V] using hw
      rw [hVreg] at hx'
      exact mem_image_of_mem _ hx'
    | inr y =>
      obtain ⟨V, hVreg, hyV, hVU⟩ :=
        (SemiregularSpace.isTopologicalBasis (X := Y)).exists_subset_of_mem_open hzU
          (hUo.preimage continuous_inr)
      have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
      refine ⟨Sum.inr '' V, ?_, mem_image_of_mem _ hyV, image_subset_iff.mpr hVU⟩
      change interior (closure (Sum.inr '' V)) = Sum.inr '' V
      rw [(IsClosedEmbedding.inr (X := X) (Y := Y)).closure_image_eq V]
      refine Subset.antisymm ?_
        (interior_maximal (image_mono subset_closure)
          ((IsOpenEmbedding.inr (X := X) (Y := Y)).isOpenMap V hVo))
      rintro w hw
      have hw' : w ∈ Sum.inr '' closure V := interior_subset hw
      obtain ⟨y', _, rfl⟩ := hw'
      have hy' : y' ∈ interior (closure V) := by
        refine mem_interior.mpr ⟨(Sum.inr : Y → X ⊕ Y) ⁻¹'
          interior (closure ((Sum.inr : Y → X ⊕ Y) '' V)), ?_,
          isOpen_interior.preimage continuous_inr, ?_⟩
        · intro a ha
          have ha' : (Sum.inr a : X ⊕ Y) ∈ Sum.inr '' closure V := by
            rw [← (IsClosedEmbedding.inr (X := X) (Y := Y)).closure_image_eq V]
            exact interior_subset ha
          obtain ⟨b, hb, hab⟩ := ha'
          exact Sum.inr.inj hab ▸ hb
        · simpa [(IsClosedEmbedding.inr (X := X) (Y := Y)).closure_image_eq V] using hw
      rw [hVreg] at hy'
      exact mem_image_of_mem _ hy'

/-- `NyikosDowker.Space hdiam` is not Lindelöf (being regular and not countably metacompact). -/
theorem not_lindelofSpace_nyikos (hdiam : Diamond) : ¬LindelofSpace (NyikosDowker.Space hdiam) := by
  intro _
  let _ : ParacompactSpace (NyikosDowker.Space hdiam) :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  exact NyikosDowker.physical_not_countablyMetacompactSpace _ _
    (inferInstance : CountablyMetacompactSpace (NyikosDowker.Space hdiam))

/-- `NaturalsContinuumPower` is not Lindelöf (being regular and not countably metacompact). -/
theorem not_lindelofSpace_naturalsContinuumPower : ¬LindelofSpace NaturalsContinuumPower := by
  intro _
  let _ : ParacompactSpace NaturalsContinuumPower :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  exact NaturalsPowerMetacompact.not_countablyMetacompactContinuum inferInstance

/-! ### Part 2: General theorems for `MillerConeBlowUp` -/

section MillerConeBlowUp

variable {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} {D : Type*} [TopologicalSpace D]
  [Nonempty D] [SeparableSpace D]

/-- `MillerConeBlowUp hCH D` is separable because the open graph of the punctured second-countable
Miller set is dense. -/
theorem millerConeBlowUp_separableSpace : SeparableSpace (MillerConeBlowUp hCH D) :=
  MillerConeBlowUp.denseRange_graph.separableSpace
    MillerConeBlowUp.isOpenEmbedding_graph.continuous

/-- `MillerConeBlowUp hCH D` is first countable whenever `D` is first countable. -/
theorem millerConeBlowUp_firstCountableTopology [FirstCountableTopology D] :
    FirstCountableTopology (MillerConeBlowUp hCH D) := by
  let _ : FirstCountableTopology (UniformCone D) := firstCountableTopology_uniformCone
  infer_instance

/-- `MillerConeBlowUp hCH D` is not sequentially discrete, because the punctured Miller set is
crowded and metrizable and embeds openly into it. -/
theorem millerConeBlowUp_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace (MillerConeBlowUp hCH D) := by
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  let _ : PreconnectedSpace MillerBiconnectedSet :=
    (MillerBiconnectedSet.connectedSpace hCH).toPreconnectedSpace
  obtain ⟨x₀, hx₀⟩ := exists_ne (MillerConeBlowUp.basePt hCH)
  have hnotiso : ∀ n : ℕ, ∃ y : ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet),
      y ≠ ⟨x₀, hx₀⟩ ∧ dist y.val x₀ < 1 / ((n : ℝ) + 1) := by
    intro n
    let U : Set MillerBiconnectedSet :=
      Metric.ball x₀ (min (1 / ((n : ℝ) + 1)) (dist x₀ (MillerConeBlowUp.basePt hCH)))
    have hUo : IsOpen U := Metric.isOpen_ball
    have hx₀U : x₀ ∈ U := Metric.mem_ball_self
      (lt_min (by positivity) (dist_pos.mpr hx₀))
    have hne : (U \ {x₀}).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
      have hopen_sing : IsOpen ({x₀} : Set MillerBiconnectedSet) := by
        have heq : ({x₀} : Set MillerBiconnectedSet) = U :=
          Subset.antisymm (singleton_subset_iff.mpr hx₀U) hempty
        rw [heq]; exact hUo
      have hclop : IsClopen ({x₀} : Set MillerBiconnectedSet) := ⟨isClosed_singleton, hopen_sing⟩
      have huniv : ({x₀} : Set MillerBiconnectedSet) = univ := hclop.eq_univ (singleton_nonempty x₀)
      have hmem : MillerConeBlowUp.basePt hCH ∈ ({x₀} : Set MillerBiconnectedSet) := by
        rw [huniv]; trivial
      exact hx₀ hmem.symm
    obtain ⟨y, hyU, hyx₀⟩ := hne
    have hyp : y ≠ MillerConeBlowUp.basePt hCH := by
      intro heq
      have hlt : dist y x₀ < dist x₀ (MillerConeBlowUp.basePt hCH) :=
        (Metric.mem_ball.mp hyU).trans_le (min_le_right _ _)
      rw [heq, dist_comm] at hlt
      exact lt_irrefl _ hlt
    exact ⟨⟨y, hyp⟩, fun h ↦ hyx₀ (congrArg Subtype.val h),
      (Metric.mem_ball.mp hyU).trans_le (min_le_left _ _)⟩
  choose u hu_ne hu_dist using hnotiso
  have htend : Tendsto u atTop
      (𝓝 (⟨x₀, hx₀⟩ : ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet))) := by
    rw [tendsto_subtype_rng, Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun n hn ↦ (hu_dist n).trans_le ?_⟩
    exact (one_div_le_one_div_of_le (by positivity)
      (by exact_mod_cast Nat.add_le_add_right hn 1)).trans hN.le
  intro hsd
  have htend' : Tendsto (MillerConeBlowUp.graph (hCH := hCH) (D := D) ∘ u) atTop
      (𝓝 (MillerConeBlowUp.graph (hCH := hCH) (D := D) ⟨x₀, hx₀⟩)) :=
    (MillerConeBlowUp.isOpenEmbedding_graph.continuous.tendsto _).comp htend
  obtain ⟨n, hn⟩ := (hsd.eventually_eq_of_tendsto _ _ htend').exists
  exact hu_ne n (MillerConeBlowUp.graph_injective hn)

/-- `MillerBiconnectedSet` is not all of `MillerPlane.carrier`. -/
private theorem exists_notMem_millerBiconnectedSet
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ q : MillerPlane.carrier, q ∉ millerBiconnectedSet := by
  by_contra! hall
  have heq : millerBiconnectedSet = univ := eq_univ_of_forall hall
  have : CompactSpace MillerPlane.carrier :=
    isCompact_iff_compactSpace.mp MillerPlane.isCompact_carrier
  have hcomp : IsCompact millerBiconnectedSet := by
    rw [heq]
    exact isCompact_univ
  have : CompactSpace MillerBiconnectedSet := isCompact_iff_compactSpace.mp hcomp
  exact MillerBiconnectedSet.not_isCompletelyMetrizableSpace hCH inferInstance

/-- `MillerConeBlowUp hCH D` is not pseudocompact: the reciprocal distance to a missing point of
the ambient bucket-handle continuum gives an unbounded continuous real function. -/
theorem millerConeBlowUp_not_pseudocompactSpace :
    ¬PseudocompactSpace (MillerConeBlowUp hCH D) := by
  obtain ⟨q, hqnot⟩ := exists_notMem_millerBiconnectedSet hCH
  let f : C(MillerConeBlowUp hCH D, ℝ) :=
    ⟨fun z ↦ 1 / dist (MillerConeBlowUp.proj z).val q, by
      refine continuous_const.div ?_ fun z ↦ ?_
      · exact (continuous_subtypeVal.comp MillerConeBlowUp.continuous_proj).dist continuous_const
      · refine (dist_pos.mpr fun h ↦ hqnot ?_).ne'
        rw [← h]
        exact (MillerConeBlowUp.proj z).property⟩
  intro hp
  obtain ⟨M, hM⟩ := (hp.bddAbove_and_bddBelow_range f).1
  let ε : ℝ := min (1 / (max M 0 + 1)) (dist (MillerConeBlowUp.basePt hCH).val q)
  have hε_pos : 0 < ε := lt_min (by positivity)
    (dist_pos.mpr fun h ↦ hqnot (by rw [← h]; exact (MillerConeBlowUp.basePt hCH).property))
  obtain ⟨x, hxball, hxM⟩ := mem_closure_iff.mp (MillerBiconnectedSet.dense hCH q)
    (Metric.ball q ε) Metric.isOpen_ball (Metric.mem_ball_self hε_pos)
  have hxne : (⟨x, hxM⟩ : MillerBiconnectedSet) ≠ MillerConeBlowUp.basePt hCH := by
    intro heq
    have hlt : dist x q < dist (MillerConeBlowUp.basePt hCH).val q :=
      (Metric.mem_ball.mp hxball).trans_le (min_le_right _ _)
    have hxe : x = (MillerConeBlowUp.basePt hCH).val := congrArg Subtype.val heq
    rw [hxe] at hlt
    exact lt_irrefl _ hlt
  have hdist_pos : 0 < dist x q := dist_pos.mpr fun h ↦ hqnot (by rwa [← h])
  have hdist_lt : dist x q < 1 / (max M 0 + 1) :=
    (Metric.mem_ball.mp hxball).trans_le (min_le_left _ _)
  have hgt : max M 0 + 1 < 1 / dist x q := by
    rw [lt_div_iff₀ hdist_pos]
    have := (lt_div_iff₀ (show (0 : ℝ) < max M 0 + 1 by positivity)).mp hdist_lt
    linarith
  have hle : f (MillerConeBlowUp.graph (hCH := hCH) (D := D) ⟨⟨x, hxM⟩, hxne⟩) ≤ M :=
    hM (mem_range_self _)
  change 1 / dist x q ≤ M at hle
  linarith [le_max_left M 0]

/-- Deleting one point from `MillerCH.seed` preserves local density in a strip. -/
private theorem isLocallyDenseInStrip_seed_sdiff_singleton (p : MillerPlane.carrier) :
    MillerCH.IsLocallyDenseInStrip (MillerCH.seed \ {p}) := by
  refine ⟨⟨0, zero_mem_cantorSet⟩, -1, 1, -1, 1, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, fun q _ ↦ ?_⟩
  rw [mem_closure_iff]
  intro U hUo hqU
  have hdiff_ne : (U \ {p}).Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
    have hopen_sing : IsOpen ({p} : Set MillerPlane.carrier) := by
      have hpU : p ∈ U := by
        have := hempty hqU
        rwa [mem_singleton_iff.mp this] at hqU
      have heq : ({p} : Set MillerPlane.carrier) = U :=
        Subset.antisymm (singleton_subset_iff.mpr hpU) hempty
      rw [heq]; exact hUo
    have hclop : IsClopen ({p} : Set MillerPlane.carrier) := ⟨isClosed_singleton, hopen_sing⟩
    have huniv : ({p} : Set MillerPlane.carrier) = univ := hclop.eq_univ (singleton_nonempty p)
    let a : MillerPlane.carrier :=
      MillerPlane.verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨-1, by norm_num⟩
    let b : MillerPlane.carrier :=
      MillerPlane.verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨1, by norm_num⟩
    have ha : a = p := mem_singleton_iff.mp (huniv.symm ▸ mem_univ a)
    have hb : b = p := mem_singleton_iff.mp (huniv.symm ▸ mem_univ b)
    have h2 : a.val.2 = b.val.2 :=
      congrArg (fun r : MillerPlane.carrier ↦ r.val.2) (ha.trans hb.symm)
    change (-1 : ℝ) = 1 at h2
    norm_num at h2
  obtain ⟨r, hrU, hrp⟩ := hdiff_ne
  obtain ⟨z, ⟨hzU, hzp⟩, hzS⟩ :=
    mem_closure_iff.mp (MillerCH.seed_dense r) (U \ {p}) (hUo.sdiff isClosed_singleton) ⟨hrU, hrp⟩
  exact ⟨z, hzU, hzS, hzp⟩

/-- `MillerConeBlowUp hCH D` has a countable dispersion set whenever `D` is totally disconnected:
the image of `MillerCH.seed \ {basePt hCH}` on the open graph is countable, and deleting it
leaves a totally disconnected subspace. -/
theorem millerConeBlowUp_hasCountableDispersionSet [TotallyDisconnectedSpace D] :
    HasCountableDispersionSet (MillerConeBlowUp hCH D) := by
  set enumSep := (MillerCH.exists_separator_enumeration hCH).choose
  have hSep : Function.Surjective enumSep :=
    (MillerCH.exists_separator_enumeration hCH).choose_spec
  set enumTrace := (MillerCH.exists_trace_enumeration hCH).choose
  have hTrace : Function.Surjective enumTrace :=
    (MillerCH.exists_trace_enumeration hCH).choose_spec
  have hEq : millerBiconnectedSet = MillerCH.millerSetOf enumSep enumTrace :=
    MillerBiconnectedSet.millerBiconnectedSet_eq hCH
  let e : MillerBiconnectedSet ≃ₜ MillerCH.millerSetOf enumSep enumTrace :=
    Homeomorph.setCongr hEq
  let seed' : Set ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) :=
    {x | x.val.val ∈ MillerCH.seed}
  let C : Set (MillerConeBlowUp hCH D) := MillerConeBlowUp.graph '' seed'
  have hCcnt : C.Countable := by
    refine Set.Countable.image ?_ _
    have hinj : Function.Injective
        (fun x : ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) ↦ x.val.val) :=
      fun _ _ h ↦ Subtype.ext (Subtype.ext h)
    exact MillerCH.seed_countable.preimage hinj
  refine ⟨C, hCcnt, fun S hSC hSpc ↦ ?_⟩
  by_contra hSn
  have hproj_nontriv : ¬(MillerConeBlowUp.proj '' S).Subsingleton := by
    intro hsub
    obtain ⟨z₁, hz₁, z₂, hz₂, hne⟩ := Set.not_subsingleton_iff.mp hSn
    have hproj_eq : MillerConeBlowUp.proj z₁ = MillerConeBlowUp.proj z₂ :=
      hsub (mem_image_of_mem _ hz₁) (mem_image_of_mem _ hz₂)
    by_cases hp : MillerConeBlowUp.proj z₁ = MillerConeBlowUp.basePt hCH
    · have hS_sub : S ⊆ range (MillerConeBlowUp.fibre (hCH := hCH) (D := D)) := by
        intro w hw
        rw [MillerConeBlowUp.mem_range_fibre_iff]
        exact (hsub (mem_image_of_mem _ hw) (mem_image_of_mem _ hz₁)).trans hp
      let S₀ : Set D := MillerConeBlowUp.fibre ⁻¹' S
      have hS₀_img : MillerConeBlowUp.fibre '' S₀ = S := by
        ext w
        constructor
        · rintro ⟨d, hd, rfl⟩; exact hd
        · intro hw; obtain ⟨d, rfl⟩ := hS_sub hw; exact ⟨d, hw, rfl⟩
      have hS₀_pc : IsPreconnected S₀ :=
        MillerConeBlowUp.isClosedEmbedding_fibre.isInducing.isPreconnected_image.mp
          (hS₀_img.symm ▸ hSpc)
      obtain ⟨d₁, rfl⟩ := hS_sub hz₁
      obtain ⟨d₂, rfl⟩ := hS_sub hz₂
      exact hne (congrArg MillerConeBlowUp.fibre
        ((isTotallyDisconnected_of_totallyDisconnectedSpace (univ : Set D))
          S₀ (subset_univ _) hS₀_pc hz₁ hz₂))
    · obtain ⟨x₁, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff z₁).mpr hp
      have hp₂ : z₂.val.1 ≠ MillerConeBlowUp.basePt hCH := by
        change MillerConeBlowUp.proj z₂ ≠ MillerConeBlowUp.basePt hCH
        rw [← hproj_eq]; exact hp
      obtain ⟨x₂, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff z₂).mpr hp₂
      exact hne (congrArg MillerConeBlowUp.graph (Subtype.ext hproj_eq))
  let T : Set (MillerCH.millerSetOf enumSep enumTrace) := e '' (MillerConeBlowUp.proj '' S)
  have hTpc : IsPreconnected T :=
    (hSpc.image _ MillerConeBlowUp.continuous_proj.continuousOn).image e e.continuous.continuousOn
  have hTn : ¬T.Subsingleton := fun hsub ↦ hproj_nontriv fun x hx y hy ↦
    e.injective (hsub (mem_image_of_mem e hx) (mem_image_of_mem e hy))
  have hMd : Dense (MillerCH.millerSetOf enumSep enumTrace) :=
    MillerCH.dense_millerSetOf enumSep enumTrace
  have hMc : IsPreconnected (MillerCH.millerSetOf enumSep enumTrace) :=
    MillerCH.isPreconnected_millerSetOf enumSep enumTrace hSep
  have hMcomp : ∀ q : MillerPlane.carrier,
      (MillerCH.millerSetOf enumSep enumTrace ∩ composant q).Countable :=
    MillerCH.countable_composant_inter_millerSetOf enumSep enumTrace
  let _ : WidelyConnectedSpace (MillerCH.millerSetOf enumSep enumTrace) :=
    widelyConnectedSpace_of_countable_composant_intersections hMc hMcomp
  have hTd : Dense T := WidelyConnectedSpace.dense_of_preconnected T hTpc hTn
  let δ : Set MillerPlane.carrier := MillerCH.seed \ {(MillerConeBlowUp.basePt hCH).val}
  obtain ⟨a, ha⟩ := hTrace ⟨δ, sdiff_subset, isLocallyDenseInStrip_seed_sdiff_singleton _⟩
  let B : Set (MillerCH.millerSetOf enumSep enumTrace) :=
    (Subtype.val : MillerCH.millerSetOf enumSep enumTrace → MillerPlane.carrier) ⁻¹'
      ((Subtype.val : MillerPlane.carrier → ℝ × ℝ) ⁻¹'
        (MillerCH.stages enumSep enumTrace a).curve.curve)
  have hBsep : MillerTheory.SeparatingSet B :=
    (MillerCH.stages enumSep enumTrace a).curve.separating_carrier.preimage_subtype hMd
  obtain ⟨z, hzB, hzT⟩ := hBsep.inter_nonempty hTpc hTd
  have hzδ : z.val ∈ δ := by
    have h := MillerCH.mem_trace_of_mem_curve enumSep enumTrace a z.property hzB
    rwa [ha] at h
  obtain ⟨w, ⟨s, hsS, rfl⟩, hweq⟩ := hzT
  have hzeq : z.val = (MillerConeBlowUp.proj s).val := by
    have h1 : (e (MillerConeBlowUp.proj s)).val = (MillerConeBlowUp.proj s).val := rfl
    rw [← h1, hweq]
  have hsne : MillerConeBlowUp.proj s ≠ MillerConeBlowUp.basePt hCH := by
    intro heq
    apply hzδ.2
    rw [hzeq, heq]
    rfl
  obtain ⟨x, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff s).mpr hsne
  have hxseed : x ∈ seed' := by
    change x.val.val ∈ MillerCH.seed
    have h1 : z.val = x.val.val := hzeq
    rw [← h1]
    exact hzδ.1
  exact hSC hsS ⟨x, hxseed, rfl⟩

/-- Regular open neighbourhood base at fibre points of `MillerConeBlowUp hCH D`. -/
private theorem exists_regularOpen_nhds_fibre [SemiregularSpace D]
    {W : Set (MillerConeBlowUp hCH D)} (hWo : IsOpen W) {d : D}
    (hzW : MillerConeBlowUp.fibre (hCH := hCH) d ∈ W) :
    ∃ G : Set (MillerConeBlowUp hCH D), interior (closure G) = G ∧
      MillerConeBlowUp.fibre (hCH := hCH) d ∈ G ∧ G ⊆ W := by
  obtain ⟨O, hOo, hWeq⟩ := isOpen_induced_iff.mp hWo
  have hdO : (MillerConeBlowUp.fibre (hCH := hCH) d).val ∈ O := by
    rw [← hWeq] at hzW; exact hzW
  obtain ⟨U₁, U₂, hU₁o, hU₂o, hpU₁, hbU₂, hprod⟩ := isOpen_prod_iff.mp hOo _ _ hdO
  obtain ⟨r₁, hr₁, hball1⟩ := Metric.isOpen_iff.mp hU₁o (MillerConeBlowUp.basePt hCH) hpU₁
  obtain ⟨V₀, T, hV₀o, hTo, hdV₀, h1T, hVT⟩ :=
    isOpen_prod_iff.mp (hU₂o.preimage UniformCone.continuous_of) d ⟨1, by norm_num, le_rfl⟩ hbU₂
  obtain ⟨T₀, hT₀o, hT₀eq⟩ := isOpen_induced_iff.mp hTo
  have h1T₀ : (1 : ℝ) ∈ T₀ := by
    have : (⟨1, by norm_num, le_rfl⟩ : ConeHeight) ∈ Subtype.val ⁻¹' T₀ := by rwa [hT₀eq]
    exact this
  obtain ⟨r₂, hr₂, hball2⟩ := Metric.isOpen_iff.mp hT₀o 1 h1T₀
  obtain ⟨V, hVreg, hdV, hVV₀⟩ :=
    (SemiregularSpace.isTopologicalBasis (X := D)).exists_subset_of_mem_open hdV₀ hV₀o
  have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
  let ε := min (min r₁ r₂) (1 / 4)
  have hε_pos : 0 < ε := lt_min (lt_min hr₁ hr₂) (by norm_num)
  let C : Set (MillerConeBlowUp hCH D) :=
    { w | dist w.val.1 (MillerConeBlowUp.basePt hCH) < ε / 2 ∧
          ∃ (d' : D) (t' : ConeHeight), w.val.2 = UniformCone.of (d', t') ∧
            d' ∈ V ∧ 1 - ε / 2 < t'.val }
  have hCo : IsOpen C := by
    let W₁ : Set (MillerBiconnectedSet × UniformCone D) :=
      { w | dist w.1 (MillerConeBlowUp.basePt hCH) < ε / 2 }
    let S : Set (D × ConeHeight) := V ×ˢ { t : ConeHeight | 1 - ε / 2 < t.val }
    let W₂ : Set (MillerBiconnectedSet × UniformCone D) := Prod.snd ⁻¹' (UniformCone.of '' S)
    have hW₁ : IsOpen W₁ := isOpen_lt (continuous_fst.dist continuous_const) continuous_const
    have hW₂ : IsOpen W₂ :=
      (UniformCone.isOpen_image_of
        (hVo.prod (isOpen_lt continuous_const continuous_subtypeVal))).preimage continuous_snd
    have heq : C = Subtype.val ⁻¹' (W₁ ∩ W₂) := by
      ext w
      simp only [C, mem_preimage, mem_inter_iff, W₁, W₂, S, mem_image, mem_prod, mem_ofPred_eq]
      constructor
      · rintro ⟨hd1, d', t', h2, hd'V, ht'⟩; exact ⟨hd1, (d', t'), ⟨hd'V, ht'⟩, h2.symm⟩
      · rintro ⟨hd1, ⟨d', t'⟩, ⟨hd'V, ht'⟩, h2⟩; exact ⟨hd1, d', t', h2.symm, hd'V, ht'⟩
    rw [heq]; exact (hW₁.inter hW₂).preimage continuous_subtypeVal
  have hdC : MillerConeBlowUp.fibre (hCH := hCH) d ∈ C :=
    ⟨by simpa [MillerConeBlowUp.fibre, dist_self] using half_pos hε_pos,
     d, ⟨1, by norm_num, le_rfl⟩, rfl, hdV, by linarith⟩
  let G : Set (MillerConeBlowUp hCH D) := interior (closure C)
  refine ⟨G, interior_closure_interior_closure C, interior_maximal subset_closure hCo hdC, ?_⟩
  intro w hwG
  have hwcl : w ∈ closure C := interior_subset hwG
  have hC_dist : C ⊆ { u : MillerConeBlowUp hCH D |
      dist u.val.1 (MillerConeBlowUp.basePt hCH) ≤ ε / 2 } := fun _ hu ↦ hu.1.le
  have hC_ht : C ⊆ { u : MillerConeBlowUp hCH D |
      1 - ε / 2 ≤ UniformCone.height u.val.2 } := by
    rintro u ⟨_, d', t', h2, _, ht'⟩
    change 1 - ε / 2 ≤ UniformCone.height u.val.2
    rw [h2, UniformCone.height_of]; exact ht'.le
  have hw_dist : dist w.val.1 (MillerConeBlowUp.basePt hCH) ≤ ε / 2 :=
    closure_minimal hC_dist
      (isClosed_le (MillerConeBlowUp.continuous_proj.dist continuous_const) continuous_const) hwcl
  have hw_ht : 1 - ε / 2 ≤ UniformCone.height w.val.2 :=
    closure_minimal hC_ht
      (isClosed_le continuous_const
        (UniformCone.continuous_height.comp (continuous_snd.comp continuous_subtypeVal))) hwcl
  have hw_dist_lt : dist w.val.1 (MillerConeBlowUp.basePt hCH) < ε := by linarith
  have hw_ht_gt : 1 - ε < UniformCone.height w.val.2 := by linarith
  have hw_in_W : ∀ (d' : D) (t' : ConeHeight), w.val.2 = UniformCone.of (d', t') →
      d' ∈ V → w ∈ W := by
    intro d' t' h2 hd'V
    rw [← hWeq]
    apply hprod
    refine ⟨hball1 (hw_dist_lt.trans_le ((min_le_left _ _).trans (min_le_left _ _))), ?_⟩
    rw [h2]
    apply hVT
    refine ⟨hVV₀ hd'V, ?_⟩
    rw [← hT₀eq]
    apply hball2
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have hεr₂ : ε ≤ r₂ := (min_le_left _ _).trans (min_le_right _ _)
    have ht'_gt : 1 - ε < t'.val := by simpa [h2, UniformCone.height_of] using hw_ht_gt
    constructor <;> linarith [t'.property.2]
  by_cases hw1 : w.val.1 = MillerConeBlowUp.basePt hCH
  · obtain ⟨d', rfl⟩ := (MillerConeBlowUp.mem_range_fibre_iff w).mpr hw1
    have hU_open : IsOpen (MillerConeBlowUp.fibre (hCH := hCH) (D := D) ⁻¹' G) :=
      isOpen_interior.preimage MillerConeBlowUp.isClosedEmbedding_fibre.continuous
    have hd'U : d' ∈ MillerConeBlowUp.fibre (hCH := hCH) (D := D) ⁻¹' G := hwG
    have hU_sub : MillerConeBlowUp.fibre (hCH := hCH) (D := D) ⁻¹' G ⊆ closure V := by
      intro d₀ hd₀G
      have hd₀cl : MillerConeBlowUp.fibre (hCH := hCH) (D := D) d₀ ∈ closure C :=
        interior_subset hd₀G
      rw [mem_closure_iff]
      intro A hAo hd₀A
      let N : Set (MillerConeBlowUp hCH D) :=
        Subtype.val ⁻¹' (Prod.snd ⁻¹' (UniformCone.of '' (A ×ˢ (univ : Set ConeHeight))))
      have hNo : IsOpen N :=
        ((UniformCone.isOpen_image_of (hAo.prod isOpen_univ)).preimage continuous_snd).preimage
          continuous_subtypeVal
      have hd₀N : MillerConeBlowUp.fibre (hCH := hCH) (D := D) d₀ ∈ N :=
        ⟨(d₀, ⟨1, by norm_num, le_rfl⟩), ⟨hd₀A, trivial⟩, rfl⟩
      obtain ⟨u, huN, huC⟩ := mem_closure_iff.mp hd₀cl N hNo hd₀N
      obtain ⟨⟨a, ta⟩, ⟨haA, _⟩, hua⟩ := huN
      obtain ⟨_, b, tb, hub, hbV, _⟩ := huC
      have hab : a = b := (Prod.mk.inj (UniformCone.of_injective (hua.trans hub))).1
      exact ⟨a, haA, hab ▸ hbV⟩
    have hd'V : d' ∈ V := by
      rw [← hVreg]
      exact interior_maximal hU_sub hU_open hd'U
    exact hw_in_W d' ⟨1, by norm_num, le_rfl⟩ rfl hd'V
  · obtain ⟨x, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff w).mpr hw1
    set t := dist x.val (MillerConeBlowUp.basePt hCH)
    have hε4 : ε ≤ 1 / 4 := min_le_right _ _
    have ht_le : t ≤ ε / 2 := hw_dist
    have ht_pos : 0 < t := dist_pos.mpr x.property
    have ht_lt1 : t < 1 := by linarith
    set k := MillerConeBlowUp.slotOf t
    have hIoc := MillerConeBlowUp.mem_Ioc_of_slotOf ht_pos ht_lt1.le
    have ht_lt_right : t < MillerConeBlowUp.rightEnd k := by
      rcases lt_or_eq_of_le hIoc.2 with hlt | heq
      · exact hlt
      · exfalso
        have hg : MillerConeBlowUp.graphMap hCH D x.val = UniformCone.apex := by
          change MillerConeBlowUp.oscCurve (TopologicalSpace.denseSeq D) t = UniformCone.apex
          rw [heq]; exact MillerConeBlowUp.oscCurve_eq_apex_of_rightEnd _ k
        change 1 - ε / 2 ≤ UniformCone.height (MillerConeBlowUp.graphMap hCH D x.val) at hw_ht
        rw [hg, UniformCone.height_apex] at hw_ht
        linarith
    have hosc : MillerConeBlowUp.graphMap hCH D x.val =
        MillerConeBlowUp.rayMap (TopologicalSpace.denseSeq D (MillerConeBlowUp.visitIdx k))
          (MillerConeBlowUp.tent k t) :=
      MillerConeBlowUp.oscCurve_eq_rayMap_of_mem_Ioo _ hIoc.1 ht_lt_right
    have htent_pos : 0 < MillerConeBlowUp.tent k t := by
      by_contra hle
      have hht0 : UniformCone.height (MillerConeBlowUp.graphMap hCH D x.val) = 0 := by
        rw [hosc, MillerConeBlowUp.height_rayMap, ite_eq_right hle]
      change 1 - ε / 2 ≤ UniformCone.height (MillerConeBlowUp.graphMap hCH D x.val) at hw_ht
      linarith
    let N : Set (MillerConeBlowUp hCH D) :=
      { u | MillerConeBlowUp.leftEnd k < dist u.val.1 (MillerConeBlowUp.basePt hCH) } ∩
      { u | dist u.val.1 (MillerConeBlowUp.basePt hCH) < MillerConeBlowUp.rightEnd k } ∩
      { u | 0 < UniformCone.height u.val.2 }
    have hNo : IsOpen N :=
      ((isOpen_lt continuous_const
          (MillerConeBlowUp.continuous_proj.dist continuous_const)).inter
        (isOpen_lt (MillerConeBlowUp.continuous_proj.dist continuous_const)
          continuous_const)).inter
        (isOpen_lt continuous_const
          (UniformCone.continuous_height.comp (continuous_snd.comp continuous_subtypeVal)))
    have hxN : MillerConeBlowUp.graph (hCH := hCH) (D := D) x ∈ N := by
      refine ⟨⟨hIoc.1, ht_lt_right⟩, ?_⟩
      change 0 < UniformCone.height (MillerConeBlowUp.graphMap hCH D x.val)
      change 1 - ε / 2 ≤ UniformCone.height (MillerConeBlowUp.graphMap hCH D x.val) at hw_ht
      linarith
    obtain ⟨u, huN, huC⟩ := mem_closure_iff.mp hwcl N hNo hxN
    have hu_ne : u.val.1 ≠ MillerConeBlowUp.basePt hCH := by
      intro heq
      have h0 : dist u.val.1 (MillerConeBlowUp.basePt hCH) = 0 := by rw [heq, dist_self]
      have hlo : MillerConeBlowUp.leftEnd k < dist u.val.1 (MillerConeBlowUp.basePt hCH) :=
        huN.1.1
      linarith [MillerConeBlowUp.leftEnd_pos k]
    obtain ⟨x', rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff u).mpr hu_ne
    have hosc' : MillerConeBlowUp.graphMap hCH D x'.val =
        MillerConeBlowUp.rayMap (TopologicalSpace.denseSeq D (MillerConeBlowUp.visitIdx k))
          (MillerConeBlowUp.tent k (dist x'.val (MillerConeBlowUp.basePt hCH))) :=
      MillerConeBlowUp.oscCurve_eq_rayMap_of_mem_Ioo _ huN.1.1 huN.1.2
    have htent'_pos :
        0 < MillerConeBlowUp.tent k (dist x'.val (MillerConeBlowUp.basePt hCH)) := by
      by_contra hle
      have hht0 : UniformCone.height (MillerConeBlowUp.graphMap hCH D x'.val) = 0 := by
        rw [hosc', MillerConeBlowUp.height_rayMap, ite_eq_right hle]
      exact not_lt_of_ge hht0.le huN.2
    obtain ⟨_, d', t', h2', hd'V, _⟩ := huC
    have hd'_eq : d' = TopologicalSpace.denseSeq D (MillerConeBlowUp.visitIdx k) := by
      have hof : UniformCone.of (d', t') =
          UniformCone.of (TopologicalSpace.denseSeq D (MillerConeBlowUp.visitIdx k),
            ⟨min (MillerConeBlowUp.tent k (dist x'.val (MillerConeBlowUp.basePt hCH))) 1,
              lt_min htent'_pos zero_lt_one, min_le_right _ _⟩) := by
        rw [← h2']
        change MillerConeBlowUp.graphMap hCH D x'.val = _
        rw [hosc', MillerConeBlowUp.rayMap, dite_eq_left htent'_pos]
      exact (Prod.mk.inj (UniformCone.of_injective hof)).1
    refine hw_in_W (TopologicalSpace.denseSeq D (MillerConeBlowUp.visitIdx k))
      ⟨min (MillerConeBlowUp.tent k t) 1, lt_min htent_pos zero_lt_one, min_le_right _ _⟩
      ?_ (hd'_eq ▸ hd'V)
    change MillerConeBlowUp.graphMap hCH D x.val = _
    rw [hosc, MillerConeBlowUp.rayMap, dite_eq_left htent_pos]

/-- `MillerConeBlowUp hCH D` is semiregular whenever `D` is semiregular. -/
theorem millerConeBlowUp_semiregularSpace [SemiregularSpace D] :
    SemiregularSpace (MillerConeBlowUp hCH D) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun z W hzW hWo ↦ ?_⟩
  · rw [← hs]; exact isOpen_interior
  · by_cases hz : z.val.1 = MillerConeBlowUp.basePt hCH
    · obtain ⟨d, rfl⟩ := (MillerConeBlowUp.mem_range_fibre_iff z).mpr hz
      exact exists_regularOpen_nhds_fibre hWo hzW
    · obtain ⟨x, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff z).mpr hz
      let W' : Set ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) :=
        MillerConeBlowUp.graph ⁻¹' W
      have hW'o : IsOpen W' := hWo.preimage MillerConeBlowUp.isOpenEmbedding_graph.continuous
      let r := dist x.val (MillerConeBlowUp.basePt hCH)
      have hr : 0 < r := dist_pos.mpr x.property
      let B : Set ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) :=
        {y | r / 2 < dist y.val (MillerConeBlowUp.basePt hCH)}
      have hBo : IsOpen B :=
        isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)
      have hxB : x ∈ B := by change r / 2 < r; linarith
      obtain ⟨V, hVnhds, hVclosed, hVsub⟩ :=
        exists_mem_nhds_isClosed_subset ((hW'o.inter hBo).mem_nhds ⟨hzW, hxB⟩)
      obtain ⟨U, hUV, hUo, hxU⟩ := mem_nhds_iff.mp hVnhds
      let G : Set (MillerConeBlowUp hCH D) := interior (closure (MillerConeBlowUp.graph '' U))
      refine ⟨G, interior_closure_interior_closure _,
        interior_maximal subset_closure (MillerConeBlowUp.isOpenEmbedding_graph.isOpenMap U hUo)
          (mem_image_of_mem _ hxU), ?_⟩
      have hcl_sub : closure (MillerConeBlowUp.graph (hCH := hCH) (D := D) '' U) ⊆
          MillerConeBlowUp.graph '' V := by
        have hV_cl : IsClosed (MillerConeBlowUp.graph (hCH := hCH) (D := D) '' V) := by
          rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
          intro w hw
          by_cases hw1 : w.val.1 = MillerConeBlowUp.basePt hCH
          · let N : Set (MillerConeBlowUp hCH D) :=
              { u | dist u.val.1 (MillerConeBlowUp.basePt hCH) < r / 2 }
            have hNo : IsOpen N :=
              isOpen_lt (MillerConeBlowUp.continuous_proj.dist continuous_const) continuous_const
            refine Filter.mem_of_superset
              (hNo.mem_nhds (by change dist w.val.1 _ < _; rw [hw1, dist_self]; positivity)) ?_
            rintro u hu ⟨y, hyV, rfl⟩
            have hyB : r / 2 < dist y.val (MillerConeBlowUp.basePt hCH) := (hVsub hyV).2
            change dist y.val (MillerConeBlowUp.basePt hCH) < r / 2 at hu
            linarith
          · obtain ⟨y, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff w).mpr hw1
            have hyV : y ∉ V := fun h ↦ hw ⟨y, h, rfl⟩
            refine Filter.mem_of_superset
              ((MillerConeBlowUp.isOpenEmbedding_graph.isOpenMap _ hVclosed.isOpen_compl).mem_nhds
                ⟨y, hyV, rfl⟩) ?_
            rintro _ ⟨y₁, hy₁, rfl⟩ ⟨y₂, hy₂, heq⟩
            exact hy₁ (MillerConeBlowUp.graph_injective heq ▸ hy₂)
        exact closure_minimal (image_mono hUV) hV_cl
      exact interior_subset.trans
        (hcl_sub.trans (image_subset_iff.mpr (hVsub.trans inter_subset_left)))

end MillerConeBlowUp

/-! ### Part 3: General theorems for `DenseFilterExpansion` and `Swingle` -/

section DenseFilterExpansion

variable {X : Type*} [TopologicalSpace X]

/-- Any `DenseFilterExpansion.Data.Space` over a separable space satisfies the countable chain
condition. -/
theorem denseFilterExpansion_ccc [SeparableSpace X] (d : DenseFilterExpansion.Data X) (s : Set X) :
    ∀ S : Set (Set (d.Space s)), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hSo hSdisj
  classical
  have hex : ∀ u : S, ∃ O : Set X, IsOpen O ∧ O.Nonempty ∧ ∃ H ∈ d.filter,
      (d.forget s) ⁻¹' (O ∩ H) ⊆ u.val := fun u ↦ by
    obtain ⟨x, hx⟩ := (hSo u.val u.property).2
    obtain ⟨O, hO, hxO, H, hH, _, _, hsub⟩ := (hSo u.val u.property).1 x hx
    exact ⟨O, hO, ⟨d.forget s x, hxO⟩, H, hH, hsub⟩
  choose O hOo hOne H hH hsub using hex
  have hdisj : Pairwise fun u v : S ↦ Disjoint (O u) (O v) := by
    intro u v huv
    rw [disjoint_left]
    intro y hyu hyv
    obtain ⟨z, ⟨hzHu, hzHv⟩, hzu, hzv⟩ :=
      (d.dense_mem (inter_mem (hH u) (hH v))).exists_mem_open ((hOo u).inter (hOo v)) ⟨y, hyu, hyv⟩
    have h1 : (d.forget s).symm z ∈ u.val := hsub u ⟨hzu, hzHu⟩
    have h2 : (d.forget s).symm z ∈ v.val := hsub v ⟨hzv, hzHv⟩
    exact disjoint_left.mp (hSdisj u.property v.property (Subtype.coe_ne_coe.mpr huv)) h1 h2
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense X
  have hhit : ∀ u : S, ∃ c : D, c.val ∈ O u := fun u ↦ by
    obtain ⟨c, hcD, hcO⟩ := hDdense.exists_mem_open (hOo u) (hOne u)
    exact ⟨⟨c, hcD⟩, hcO⟩
  choose c hc using hhit
  have hinj : Function.Injective c := by
    intro u v huv
    by_contra hne
    exact disjoint_left.mp (hdisj hne) (hc u) (huv ▸ hc v)
  have : Countable D := hDcnt.to_subtype
  have : Countable S := hinj.countable
  exact Set.countable_coe_iff.mp inferInstance

/-- `DenseFilterExpansion.Data.Space` is not semiregular on any open mask containing the core. -/
theorem denseFilterExpansion_not_semiregular [Nonempty X] (d : DenseFilterExpansion.Data X)
    (s : Set X) (hs : d.core ⊆ s) (hsopen : IsOpen s) : ¬SemiregularSpace (d.Space s) := by
  intro hsr
  have he := d.open_filter_inter s hsopen Subset.rfl (d.mem_tails 1)
  obtain ⟨a, ha⟩ := (d.dense_mem (d.mem_tails 1)).nonempty
  have hsa : a ∈ s := hs (d.tails_subset 1 ha)
  obtain ⟨W, hWreg, haW, hWsub⟩ :=
    (SemiregularSpace.isTopologicalBasis (X := d.Space s)).exists_subset_of_mem_open
      (show (d.forget s).symm a ∈ (d.forget s) ⁻¹' (s ∩ d.tails 1) from ⟨hsa, ha⟩) he
  have hWo : IsOpen W := by rw [← hWreg]; exact isOpen_interior
  obtain ⟨O, hOo, haO, hOcl⟩ := d.support_of_nhds s (hWo.mem_nhds haW)
  have hOint : (d.forget s) ⁻¹' O ⊆ W := by
    rw [← hWreg]
    exact interior_maximal ((preimage_mono subset_closure).trans hOcl)
      (hOo.preimage (d.continuous_forget s))
  obtain ⟨z, hz, hoz⟩ := d.dense_compl_tail.exists_mem_open hOo ⟨a, haO⟩
  exact hz (hWsub (hOint (a := (d.forget s).symm z) hoz)).2

/-- `DenseFilterExpansion.Data.Space` is meagre (not of second category) whenever `d.core ⊆ s`. -/
theorem denseFilterExpansion_isMeagre (d : DenseFilterExpansion.Data X) (s : Set X)
    (hs : d.core ⊆ s) : IsMeagre (univ : Set (d.Space s)) := by
  have hopen : ∀ n, IsOpen ((d.forget s) ⁻¹' d.tails n) := fun n ↦ by
    have heq : d.core ∩ d.tails n = d.tails n := inter_eq_right.mpr (d.tails_subset n)
    rw [← heq]
    exact d.open_filter_inter s d.isOpen_core hs (d.mem_tails n)
  have hdense : ∀ n, Dense ((d.forget s) ⁻¹' d.tails n) := fun n ↦ by
    rw [dense_iff_inter_open]
    rintro W hWo ⟨x, hxW⟩
    obtain ⟨O, hOo, hxO, H, hH, _, _, hsub⟩ := hWo x hxW
    obtain ⟨y, ⟨hyH, hyT⟩, hyO⟩ :=
      (d.dense_mem (inter_mem hH (d.mem_tails n))).exists_mem_open hOo ⟨d.forget s x, hxO⟩
    exact ⟨(d.forget s).symm y, hsub ⟨hyO, hyH⟩, hyT⟩
  have hmeag : ∀ n, IsNowhereDense (((d.forget s) ⁻¹' d.tails n)ᶜ) := fun n ↦ by
    rw [IsNowhereDense, (hopen n).isClosed_compl.closure_eq, interior_compl, (hdense n).closure_eq,
      compl_univ]
  have huniv : (univ : Set (d.Space s)) = ⋃ n : ℕ, ((d.forget s) ⁻¹' d.tails n)ᶜ := by
    rw [← compl_iInter, ← preimage_iInter, d.iInter_tails, preimage_empty, compl_empty]
  rw [huniv, isMeagre_iff_countable_union_isNowhereDense]
  exact ⟨range fun n : ℕ ↦ ((d.forget s) ⁻¹' d.tails n)ᶜ, forall_mem_range.mpr hmeag,
    countable_range _, by rw [sUnion_range]⟩

/-- Failure of pseudocompactness pulls back along `d.forget s`. -/
theorem denseFilterExpansion_not_pseudocompact (d : DenseFilterExpansion.Data X) (s : Set X)
    (h : ¬PseudocompactSpace X) : ¬PseudocompactSpace (d.Space s) := by
  intro hp
  apply h
  refine ⟨fun f ↦ ?_⟩
  let g : C(d.Space s, ℝ) := ⟨f ∘ d.forget s, f.continuous.comp (d.continuous_forget s)⟩
  have hrange : range g = range f := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩; exact ⟨d.forget s x, rfl⟩
    · rintro ⟨x, rfl⟩; exact ⟨(d.forget s).symm x, rfl⟩
  rw [← hrange]
  exact hp.bddAbove_and_bddBelow_range g

/-- In `d.Space univ`, every closed nowhere-dense subset of `X` is discrete. -/
private theorem denseFilterExpansion_isDiscrete_of_isNowhereDense (d : DenseFilterExpansion.Data X)
    {F : Set X} (hF : IsNowhereDense F) : IsDiscrete ((d.forget univ) ⁻¹' F) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro x hx
  have hcompl_dense : Dense (closure F)ᶜ := by
    rw [dense_iff_closure_eq, closure_compl, hF, compl_empty]
  have hmem : (F \ {d.forget univ x})ᶜ ∈ d.filter := by
    apply d.mem_of_inter_dense
    intro H hH
    have hsub : H ∩ (closure F)ᶜ ⊆ H ∩ (F \ {d.forget univ x})ᶜ :=
      inter_subset_inter_right H (compl_subset_compl.mpr (sdiff_subset.trans subset_closure))
    exact (dense_inter_dense_open (d.dense_mem hH) hcompl_dense isClosed_closure.isOpen_compl).mono
      hsub
  refine ⟨(d.forget univ) ⁻¹' (univ ∩ (F \ {d.forget univ x})ᶜ),
    d.open_filter_inter univ isOpen_univ Subset.rfl hmem, ?_⟩
  ext y
  simp only [mem_inter_iff, mem_preimage, mem_univ, true_and, mem_compl_iff, Set.mem_sdiff,
    mem_singleton_iff, not_and, not_not]
  constructor
  · rintro ⟨h1, h2⟩; exact (d.forget univ).injective (h1 h2)
  · rintro rfl; exact ⟨fun _ ↦ rfl, hx⟩

/-- `d.Space univ` is anticompact whenever `X` is Hausdorff. -/
theorem denseFilterExpansion_anticompact [T2Space X] (d : DenseFilterExpansion.Data X) :
    AnticompactSpace (d.Space univ) := by
  refine ⟨fun K hK ↦ ?_⟩
  let F : Set X := d.forget univ '' K
  have hFc : IsClosed F := (hK.image (d.continuous_forget univ)).isClosed
  have hFnwd : IsNowhereDense F := by
    rw [IsNowhereDense, hFc.closure_eq]
    by_contra hne
    obtain ⟨x₀, hx₀⟩ := Set.ne_empty_iff_nonempty.mp hne
    let U : Set X := interior F
    have hUo : IsOpen U := isOpen_interior
    have hUF : U ⊆ F := interior_subset
    have hKdiff : IsCompact (K \ (d.forget univ) ⁻¹' (U ∩ d.tails 1)) :=
      hK.diff (d.open_filter_inter univ hUo (subset_univ _) (d.mem_tails 1))
    have hFdiff_cl : IsClosed (d.forget univ '' (K \ (d.forget univ) ⁻¹' (U ∩ d.tails 1))) :=
      (hKdiff.image (d.continuous_forget univ)).isClosed
    have heq : U ∩ d.tails 1 =
        U \ (d.forget univ '' (K \ (d.forget univ) ⁻¹' (U ∩ d.tails 1))) := by
      ext y
      constructor
      · rintro ⟨hyU, hyT⟩
        refine ⟨hyU, ?_⟩
        rintro ⟨z, ⟨_, hznot⟩, rfl⟩
        exact hznot ⟨hyU, hyT⟩
      · rintro ⟨hyU, hynot⟩
        obtain ⟨z, hzK, rfl⟩ := hUF hyU
        by_contra hnot
        exact hynot ⟨z, ⟨hzK, hnot⟩, rfl⟩
    have hUT_open : IsOpen (U ∩ d.tails 1) := by
      rw [heq]; exact hUo.sdiff hFdiff_cl
    obtain ⟨y, hyT, hyU⟩ := (d.dense_mem (d.mem_tails 1)).exists_mem_open hUo ⟨x₀, hx₀⟩
    obtain ⟨z, hznot, hzUT⟩ := d.dense_compl_tail.exists_mem_open hUT_open ⟨y, hyU, hyT⟩
    exact hznot hzUT.2
  have hKdisc : IsDiscrete K := by
    have hpre : (d.forget univ) ⁻¹' F = K := by
      ext z; simp [F]
    rw [← hpre]
    exact denseFilterExpansion_isDiscrete_of_isNowhereDense d hFnwd
  exact hK.finite hKdisc

/-- If `d.Space univ` is countably paracompact, then `X` is countably metacompact. -/
theorem denseFilterExpansion_not_countablyParacompact (d : DenseFilterExpansion.Data X)
    (h : ¬CountablyMetacompactSpace X) : ¬CountablyParacompactSpace (d.Space univ) := by
  intro hcp
  apply h
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hFc hFanti hFempty
  let F' : ℕ → Set (d.Space univ) := fun n ↦ (d.forget univ) ⁻¹' F n
  have hF'c : ∀ n, IsClosed (F' n) := fun n ↦ (hFc n).preimage (d.continuous_forget univ)
  have hF'anti : Antitone F' := fun _ _ hab ↦ preimage_mono (hFanti hab)
  have hF'empty : ⋂ n, F' n = ∅ := by
    rw [← preimage_iInter, hFempty, preimage_empty]
  obtain ⟨G, hGo, hFG, hGcl⟩ :=
    countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mp hcp F' hF'c hF'anti
      hF'empty
  have hex : ∀ (n : ℕ) (x : X), x ∈ F n →
      ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ (d.forget univ) ⁻¹' closure O ⊆ closure (G n) := by
    intro n x hx
    have hmem : (d.forget univ).symm x ∈ G n :=
      hFG n (show d.forget univ ((d.forget univ).symm x) ∈ F n by simpa using hx)
    obtain ⟨O, hOo, hxO, hOcl⟩ := d.support_of_nhds univ ((hGo n).mem_nhds hmem)
    exact ⟨O, hOo, by simpa using hxO, hOcl⟩
  let P : ℕ → Set X := fun n ↦
    ⋃ (x : X) (hx : x ∈ F n), (hex n x hx).choose
  refine ⟨P, fun n ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun hx ↦ (hex n x hx).choose_spec.1,
    fun n x hx ↦ mem_iUnion.mpr ⟨x, mem_iUnion.mpr ⟨hx, (hex n x hx).choose_spec.2.1⟩⟩, ?_⟩
  refine eq_empty_of_forall_notMem fun y hy ↦ ?_
  have hycl : (d.forget univ).symm y ∈ ⋂ n, closure (G n) := by
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨x, hx, hyO⟩ := by simpa only [P, mem_iUnion] using mem_iInter.mp hy n
    exact (hex n x hx).choose_spec.2.2 (show d.forget univ ((d.forget univ).symm y) ∈ closure _ by
      simpa using subset_closure hyO)
  rw [hGcl] at hycl
  exact hycl

/-- If `d.coreᶜ` has strictly larger cardinality than `d.core` (times `ℵ₀`), then `d.Space univ`
is not metacompact. -/
theorem denseFilterExpansion_not_metacompact (d : DenseFilterExpansion.Data X)
    (hcard : #(d.core : Set X) * ℵ₀ < #(d.coreᶜ : Set X)) :
    ¬MetacompactSpace (d.Space univ) := by
  intro hmc
  have hUz_open : ∀ z : (d.coreᶜ : Set X), IsOpen ((d.forget univ) ⁻¹' (d.core ∪ {z.val})) := by
    intro z
    have hmem : d.core ∪ {z.val} ∈ d.filter := by
      apply d.mem_of_inter_dense
      intro H hH
      exact (dense_inter_dense_open (d.dense_mem hH) d.dense_core d.isOpen_core).mono
        (inter_subset_inter_right H subset_union_left)
    have heq : univ ∩ (d.core ∪ {z.val}) = d.core ∪ {z.val} := univ_inter _
    rw [← heq]
    exact d.open_filter_inter univ isOpen_univ Subset.rfl hmem
  let U₀ : Set (d.Space univ) := (d.forget univ) ⁻¹' d.core
  let U : Set (Set (d.Space univ)) :=
    insert U₀ (range fun z : (d.coreᶜ : Set X) ↦ (d.forget univ) ⁻¹' (d.core ∪ {z.val}))
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro u (rfl | ⟨z, rfl⟩)
    · exact d.isOpen_core.preimage (d.continuous_forget univ)
    · exact hUz_open z
  have hUcov : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : d.forget univ x ∈ d.core
    · exact mem_sUnion.mpr ⟨U₀, mem_insert _ _, hx⟩
    · exact mem_sUnion.mpr ⟨(d.forget univ) ⁻¹' (d.core ∪ {d.forget univ x}),
        mem_insert_of_mem _ ⟨⟨d.forget univ x, hx⟩, rfl⟩, Or.inr rfl⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := hmc.pointFinite_refinement U hUo hUcov
  have hpickV : ∀ z : (d.coreᶜ : Set X), ∃ v : V, (d.forget univ).symm z.val ∈ v.val := fun z ↦ by
    obtain ⟨v, hvV, hzv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ ((d.forget univ).symm z.val))
    exact ⟨⟨v, hvV⟩, hzv⟩
  choose v hv_mem using hpickV
  have hv_inj : Function.Injective v := by
    intro z₁ z₂ heq
    obtain ⟨u, huU, hvu⟩ := hVref (v z₁).val (v z₁).property
    have h1 : (d.forget univ).symm z₁.val ∈ u := hvu (hv_mem z₁)
    have h2 : (d.forget univ).symm z₂.val ∈ u := hvu (heq ▸ hv_mem z₂)
    rcases huU with rfl | ⟨w, rfl⟩
    · exact (z₁.property h1).elim
    · rcases h1 with h1c | h1w
      · exact (z₁.property h1c).elim
      · rcases h2 with h2c | h2w
        · exact (z₂.property h2c).elim
        · exact Subtype.ext (h1w.trans h2w.symm)
  have hpickW : ∀ z : (d.coreᶜ : Set X),
      ∃ w : (d.core : Set X), (d.forget univ).symm w.val ∈ (v z).val := by
    intro z
    obtain ⟨O, hOo, hzO, H, hH, _, _, hsub⟩ :=
      hVo (v z).val (v z).property ((d.forget univ).symm z.val) (hv_mem z)
    obtain ⟨y, hyH, hyO, hyC⟩ :=
      (d.dense_mem hH).exists_mem_open (hOo.inter d.isOpen_core)
        (d.dense_core.inter_open_nonempty O hOo ⟨z.val, hzO⟩)
    exact ⟨⟨y, hyC⟩, hsub ⟨hyO, hyH⟩⟩
  choose w hw using hpickW
  have hfin : ∀ y : (d.core : Set X), (w ⁻¹' {y}).Finite := fun y ↦ by
    have hsub : v '' (w ⁻¹' {y}) ⊆
        {u : V | (d.forget univ).symm y.val ∈ (u : Set (d.Space univ))} := by
      rintro _ ⟨z, hzy, rfl⟩
      exact (mem_singleton_iff.mp hzy) ▸ hw z
    exact ((hVpf ((d.forget univ).symm y.val)).subset hsub).of_finite_image hv_inj.injOn
  have hle : #(d.coreᶜ : Set X) ≤ #(d.core : Set X) * ℵ₀ := by
    have h1 : #(d.coreᶜ : Set X) =
        #(Σ y : (d.core : Set X), (w ⁻¹' {y} : Set (d.coreᶜ : Set X))) := by
      refine Cardinal.mk_congr ⟨fun z ↦ ⟨w z, ⟨z, rfl⟩⟩, fun p ↦ p.2.val, fun _ ↦ rfl, ?_⟩
      rintro ⟨y, ⟨z, hzy⟩⟩
      cases hzy
      rfl
    rw [h1, Cardinal.mk_sigma]
    calc
      Cardinal.sum (fun y : (d.core : Set X) ↦ #(w ⁻¹' {y} : Set (d.coreᶜ : Set X)))
          ≤ Cardinal.sum (fun _ : (d.core : Set X) ↦ ℵ₀) := by
            refine Cardinal.sum_le_sum _ _ fun y ↦ ?_
            have : Finite (w ⁻¹' {y} : Set (d.coreᶜ : Set X)) := (hfin y).to_subtype
            exact (Cardinal.mk_lt_aleph0 (α := (w ⁻¹' {y} : Set (d.coreᶜ : Set X)))).le
      _ = #(d.core : Set X) * ℵ₀ := by simp
  exact hcard.not_ge hle

end DenseFilterExpansion

/-! ### Part 4: Cardinality and pseudocompactness helpers for `Swingle` -/

section SwingleHelpers

/-- `Swingle.Space` is not all of `MillerPlane.carrier`. -/
private theorem exists_notMem_swingle : ∃ q : MillerPlane.carrier, q ∉ Swingle.underlyingSet := by
  by_contra! hall
  have heq : Swingle.underlyingSet = univ := eq_univ_of_forall hall
  have : CompactSpace MillerPlane.carrier :=
    isCompact_iff_compactSpace.mp MillerPlane.isCompact_carrier
  have hcomp : IsCompact Swingle.underlyingSet := by
    rw [heq]
    exact isCompact_univ
  have hdens : Dense Swingle.underlyingSet := MillerCH.seed_dense.mono subset_union_left
  have : CompactSpace Swingle.Space := isCompact_iff_compactSpace.mp hcomp
  have hnotcm : ¬IsCompletelyMetrizableSpace Swingle.Space := by
    apply MillerPlane.not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections
      hdens
    intro q
    rw [Swingle.underlyingSet, union_inter_distrib_right]
    refine (MillerCH.seed_countable.mono inter_subset_left).union ?_
    apply Set.Subsingleton.countable
    rintro _ ⟨⟨A, rfl⟩, hA⟩ _ ⟨⟨B, rfl⟩, hB⟩
    have heq' := Quotient.sound (s := MillerPlane.indecomposable_carrier.composantSetoid)
      (MillerPlane.indecomposable_carrier.mem_composant_trans
        (mem_composant_symm hA) hB)
    exact congrArg Swingle.point (Swingle.assignment.injective
      ((Swingle.exists_point A).choose_spec.2.symm.trans
        (heq'.trans (Swingle.exists_point B).choose_spec.2)))
  exact hnotcm inferInstance

/-- `RadialGraph Swingle.basePoint D` is not pseudocompact. -/
theorem radialGraph_swingle_not_pseudocompact {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] :
    ¬PseudocompactSpace (RadialGraph Swingle.basePoint D) := by
  obtain ⟨q, hqnot⟩ := exists_notMem_swingle
  let f : C(RadialGraph Swingle.basePoint D, ℝ) :=
    ⟨fun z ↦ 1 / dist (RadialGraph.proj z).val q, by
      refine continuous_const.div ?_ fun z ↦ ?_
      · exact (continuous_subtypeVal.comp RadialGraph.continuous_proj).dist continuous_const
      · refine (dist_pos.mpr fun h ↦ hqnot ?_).ne'
        rw [← h]
        exact (RadialGraph.proj z).property⟩
  intro hp
  obtain ⟨M, hM⟩ := (hp.bddAbove_and_bddBelow_range f).1
  have hdens : Dense Swingle.underlyingSet := MillerCH.seed_dense.mono subset_union_left
  let ε : ℝ := min (1 / (max M 0 + 1)) (dist Swingle.basePoint.val q)
  have hε_pos : 0 < ε := lt_min (by positivity)
    (dist_pos.mpr fun h ↦ hqnot (by rw [← h]; exact Swingle.basePoint.property))
  obtain ⟨x, hxball, hxS⟩ := mem_closure_iff.mp (hdens q)
    (Metric.ball q ε) Metric.isOpen_ball (Metric.mem_ball_self hε_pos)
  have hxne : (⟨x, hxS⟩ : Swingle.Space) ≠ Swingle.basePoint := by
    intro heq
    have hlt : dist x q < dist Swingle.basePoint.val q :=
      (Metric.mem_ball.mp hxball).trans_le (min_le_right _ _)
    have hxe : x = Swingle.basePoint.val := congrArg Subtype.val heq
    rw [hxe] at hlt
    exact lt_irrefl _ hlt
  have hdist_pos : 0 < dist x q := dist_pos.mpr fun h ↦ hqnot (by rwa [← h])
  have hdist_lt : dist x q < 1 / (max M 0 + 1) :=
    (Metric.mem_ball.mp hxball).trans_le (min_le_left _ _)
  have hgt : max M 0 + 1 < 1 / dist x q := by
    rw [lt_div_iff₀ hdist_pos]
    have := (lt_div_iff₀ (show (0 : ℝ) < max M 0 + 1 by positivity)).mp hdist_lt
    linarith
  have hle : f (RadialGraph.graph (p := Swingle.basePoint) (D := D) ⟨⟨x, hxS⟩, hxne⟩) ≤ M :=
    hM (mem_range_self _)
  change 1 / dist x q ≤ M at hle
  linarith [le_max_left M 0]

/-- `#Swingle.Space ≤ 𝔠`. -/
private theorem cardinal_swingle_le_continuum : #Swingle.Space ≤ 𝔠 := by
  have h1 : #Swingle.Space ≤ #MillerPlane.carrier :=
    Cardinal.mk_le_of_injective Subtype.val_injective
  have h2 : #MillerPlane.carrier ≤ #(ℝ × ℝ) :=
    Cardinal.mk_le_of_injective Subtype.val_injective
  have h3 : #(ℝ × ℝ) = 𝔠 := by simp [Cardinal.mk_prod, Cardinal.mk_real]
  exact h1.trans (h2.trans h3.le)

/-- `#(RadialGraph Swingle.basePoint D) ≤ 2 ^ 𝔠` whenever `#D ≤ 2 ^ 𝔠`. -/
private theorem cardinal_radialGraph_le {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] (hD : #D ≤ 2 ^ 𝔠) :
    #(RadialGraph Swingle.basePoint D) ≤ 2 ^ 𝔠 := by
  let e : RadialGraph Swingle.basePoint D → Swingle.Space ⊕ D := fun z ↦
    if h : z.val.1 = Swingle.basePoint then
      Sum.inr ((RadialGraph.mem_range_fibre_iff z).mpr h).choose
    else Sum.inl z.val.1
  have hinj : Function.Injective e := by
    intro a b hab
    by_cases ha : a.val.1 = Swingle.basePoint <;> by_cases hb : b.val.1 = Swingle.basePoint
    · simp only [e, dite_eq_left ha, dite_eq_left hb, Sum.inr.injEq] at hab
      have hae := ((RadialGraph.mem_range_fibre_iff a).mpr ha).choose_spec
      have hbe := ((RadialGraph.mem_range_fibre_iff b).mpr hb).choose_spec
      rw [← hae, ← hbe, hab]
    · simp only [e, dite_eq_left ha, dite_eq_right hb] at hab; cases hab
    · simp only [e, dite_eq_right ha, dite_eq_left hb] at hab; cases hab
    · simp only [e, dite_eq_right ha, dite_eq_right hb, Sum.inl.injEq] at hab
      obtain ⟨xa, rfl⟩ := (RadialGraph.mem_range_graph_iff a).mpr ha
      obtain ⟨xb, rfl⟩ := (RadialGraph.mem_range_graph_iff b).mpr hb
      exact congrArg RadialGraph.graph (Subtype.ext hab)
  calc
    #(RadialGraph Swingle.basePoint D) ≤ #(Swingle.Space ⊕ D) := Cardinal.mk_le_of_injective hinj
    _ = #Swingle.Space + #D := by simp [Cardinal.mk_sum]
    _ ≤ 2 ^ 𝔠 + 2 ^ 𝔠 :=
      add_le_add (cardinal_swingle_le_continuum.trans (Cardinal.cantor 𝔠).le) hD
    _ = 2 ^ 𝔠 := Cardinal.add_eq_left (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
      le_rfl

/-- `2 ^ 𝔠 ≤ #(RadialGraph Swingle.basePoint D)` whenever `2 ^ 𝔠 ≤ #D`. -/
private theorem two_power_continuum_le_radialGraph {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] (hD : 2 ^ 𝔠 ≤ #D) :
    2 ^ 𝔠 ≤ #(RadialGraph Swingle.basePoint D) :=
  hD.trans (Cardinal.mk_le_of_injective RadialGraph.fibre_injective)

/-- `Swingle.graphCore D` has cardinality at most `𝔠`, while its complement has cardinality at
least `2 ^ 𝔠` whenever `2 ^ 𝔠 ≤ #D`. -/
private theorem cardinal_graphCore_lt_compl {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] [T2Space D] [TotallyDisconnectedSpace D]
    (hD : 2 ^ 𝔠 ≤ #D) :
    #((Swingle.graphData D).core : Set (RadialGraph Swingle.basePoint D)) * ℵ₀ <
      #((Swingle.graphData D).coreᶜ : Set (RadialGraph Swingle.basePoint D)) := by
  have hcore :
      #((Swingle.graphData D).core : Set (RadialGraph Swingle.basePoint D)) ≤ 𝔠 := by
    have hinj : Function.Injective
        (fun z : ((Swingle.graphData D).core : Set (RadialGraph Swingle.basePoint D)) ↦
          RadialGraph.proj z.val) := by
      rintro ⟨a, ha⟩ ⟨b, hb⟩ hab
      rw [Swingle.graphData_core] at ha hb
      have ha' : a.val.1 ≠ Swingle.basePoint := (RadialGraph.mem_range_graph_iff a).mp ha
      have hb' : b.val.1 ≠ Swingle.basePoint := (RadialGraph.mem_range_graph_iff b).mp hb
      obtain ⟨xa, hxa⟩ := (RadialGraph.mem_range_graph_iff a).mpr ha'
      obtain ⟨xb, hxb⟩ := (RadialGraph.mem_range_graph_iff b).mpr hb'
      have hxab : xa.val = xb.val := by
        change RadialGraph.proj (RadialGraph.graph (p := Swingle.basePoint) (D := D) xa) =
          RadialGraph.proj (RadialGraph.graph (p := Swingle.basePoint) (D := D) xb)
        rw [hxa, hxb]
        exact hab
      apply Subtype.ext
      change a = b
      rw [← hxa, ← hxb]
      exact congrArg RadialGraph.graph (Subtype.ext hxab)
    exact (Cardinal.mk_le_of_injective hinj).trans cardinal_swingle_le_continuum
  have hcompl :
      2 ^ 𝔠 ≤ #((Swingle.graphData D).coreᶜ : Set (RadialGraph Swingle.basePoint D)) := by
    let f : D → ((Swingle.graphData D).coreᶜ : Set (RadialGraph Swingle.basePoint D)) := fun d ↦
      ⟨RadialGraph.fibre d, by
        rw [mem_compl_iff, Swingle.graphData_core, RadialGraph.mem_range_graph_iff]
        exact not_not.mpr rfl⟩
    have hinj : Function.Injective f := fun _ _ h ↦
      RadialGraph.fibre_injective (congrArg Subtype.val h)
    exact hD.trans (Cardinal.mk_le_of_injective hinj)
  calc
    #((Swingle.graphData D).core : Set (RadialGraph Swingle.basePoint D)) * ℵ₀
        ≤ 𝔠 * ℵ₀ := mul_le_mul_of_nonneg_right hcore zero_le
    _ = 𝔠 := Cardinal.mul_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
      (by simp)
    _ < 2 ^ 𝔠 := Cardinal.cantor 𝔠
    _ ≤ #((Swingle.graphData D).coreᶜ : Set (RadialGraph Swingle.basePoint D)) := hcompl

private theorem cardinal_arensSquare_le : #ArensSquare ≤ 2 ^ 𝔠 :=
  (Cardinal.mk_le_aleph0 (α := ArensSquare)).trans
    (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)

private theorem cardinal_scottArensSquare_le : #ScottArensSquare ≤ 2 ^ 𝔠 :=
  (Cardinal.mk_le_aleph0 (α := ScottArensSquare)).trans
    (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)

private theorem cardinal_sum_naturals_le {Y : Type} (hY : #Y ≤ 2 ^ 𝔠) :
    #(NaturalsContinuumPower ⊕ Y) ≤ 2 ^ 𝔠 := by
  rw [Cardinal.mk_sum, Cardinal.lift_uzero, Cardinal.lift_uzero, NaturalsContinuumPower.cardinality]
  calc
    2 ^ 𝔠 + #Y ≤ 2 ^ 𝔠 + 2 ^ 𝔠 := add_le_add_right hY (2 ^ 𝔠)
    _ = 2 ^ 𝔠 := Cardinal.add_eq_left (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
      le_rfl

private theorem two_power_continuum_le_sum_naturals {Y : Type} :
    2 ^ 𝔠 ≤ #(NaturalsContinuumPower ⊕ Y) := by
  rw [← NaturalsContinuumPower.cardinality]
  exact Cardinal.mk_le_of_injective Sum.inl_injective

private theorem radialGraph_not_countablyMetacompact {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] (h : ¬CountablyMetacompactSpace D) :
    ¬CountablyMetacompactSpace (RadialGraph Swingle.basePoint D) := fun _ ↦
  h (RadialGraph.isClosedEmbedding_fibre
    (p := Swingle.basePoint) (D := D)).countablyMetacompactSpace

private theorem not_cm_sum_naturals {Y : Type} [TopologicalSpace Y] :
    ¬CountablyMetacompactSpace (NaturalsContinuumPower ⊕ Y) := fun _ ↦
  NaturalsPowerMetacompact.not_countablyMetacompactContinuum
    (IsClosedEmbedding.inl (X := NaturalsContinuumPower) (Y := Y)).countablyMetacompactSpace

private theorem swingle_local_isClosedEmbedding_fibre {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] [T2Space D] [TotallyDisconnectedSpace D] :
    IsClosedEmbedding (((Swingle.graphData D).forget (Swingle.graphData D).core).symm ∘
      (RadialGraph.fibre (p := Swingle.basePoint) (D := D))) := by
  refine (Swingle.graphData D).isClosedEmbedding_lift (Swingle.graphData D).core
    (RadialGraph.isClosedEmbedding_fibre (p := Swingle.basePoint) (D := D)) fun y hy ↦ ?_
  rw [Swingle.graphData_core] at hy
  exact (RadialGraph.mem_range_graph_iff _).mp hy rfl

end SwingleHelpers

/-! ### Part 5: Concrete declarations for the 8 Miller–Nyikos blow-up spaces -/

-- 1. MillerNyikosBlowUp (3 assertions)
namespace MillerNyikosBlowUp

theorem separableSpace (hdiam : Diamond) : SeparableSpace (MillerNyikosBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosBlowUp hdiam) :=
  millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosBlowUp hdiam) :=
  millerConeBlowUp_hasCountableDispersionSet

end MillerNyikosBlowUp

-- 2. MillerNyikosCantorBlowUp (5 assertions)
namespace MillerNyikosCantorBlowUp

theorem separableSpace (hdiam : Diamond) : SeparableSpace (MillerNyikosCantorBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem not_cardinalityContinuum (hdiam : Diamond) :
    ¬(#(MillerNyikosCantorBlowUp hdiam) = 𝔠) := by
  intro heq
  have hinj : Function.Injective
      (MillerConeBlowUp.fibre (hCH := hdiam.continuum_hypothesis)
        (D := NyikosDowker.Space hdiam ⊕ CantorContinuumCube) ∘ Sum.inr) :=
    MillerConeBlowUp.fibre_injective.comp Sum.inr_injective
  have hle : #CantorContinuumCube ≤ #(MillerNyikosCantorBlowUp hdiam) :=
    Cardinal.mk_le_of_injective hinj
  have hcard : #CantorContinuumCube = 2 ^ 𝔠 := by
    change #(ℝ → Bool) = 2 ^ 𝔠
    simp [Cardinal.mk_real]
  rw [hcard, heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem not_sequentiallyDiscreteSpace (hdiam : Diamond) :
    ¬SequentiallyDiscreteSpace (MillerNyikosCantorBlowUp hdiam) :=
  millerConeBlowUp_not_sequentiallyDiscreteSpace

theorem not_countablyTightSpace (hdiam : Diamond) :
    ¬CountablyTightSpace (MillerNyikosCantorBlowUp hdiam) :=
  not_countablyTightSpace_of_isInducing
    (MillerConeBlowUp.isClosedEmbedding_fibre.isEmbedding.comp IsEmbedding.inr).isInducing
    not_countablyTightSpace_cantorContinuumCube

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosCantorBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ CantorContinuumCube) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

end MillerNyikosCantorBlowUp

-- 3. MillerNyikosSorgenfreyBlowUp (4 assertions)
namespace MillerNyikosSorgenfreyBlowUp

theorem separableSpace (hdiam : Diamond) : SeparableSpace (MillerNyikosSorgenfreyBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosSorgenfreyBlowUp hdiam) :=
  millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosSorgenfreyBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ (SorgenfreyLine × SorgenfreyLine)) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosSorgenfreyBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

end MillerNyikosSorgenfreyBlowUp

-- 4. MillerNyikosDeletedCorkscrewBlowUp (4 assertions)
namespace MillerNyikosDeletedCorkscrewBlowUp

theorem separableSpace (hdiam : Diamond) :
    SeparableSpace (MillerNyikosDeletedCorkscrewBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosDeletedCorkscrewBlowUp hdiam) := by
  let _ : FirstCountableTopology (SorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    firstCountableTopology_doubleJones _
  exact millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosDeletedCorkscrewBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace
      (NyikosDowker.Space hdiam ⊕ DeletedSorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosDeletedCorkscrewBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

end MillerNyikosDeletedCorkscrewBlowUp

-- 5. MillerNyikosCorkscrewBlowUp (4 assertions)
namespace MillerNyikosCorkscrewBlowUp

theorem separableSpace (hdiam : Diamond) :
    SeparableSpace (MillerNyikosCorkscrewBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosCorkscrewBlowUp hdiam) := by
  let _ : FirstCountableTopology (SorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    firstCountableTopology_doubleJones _
  exact millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosCorkscrewBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace
      (NyikosDowker.Space hdiam ⊕ SorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosCorkscrewBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

end MillerNyikosCorkscrewBlowUp

-- 6. MillerNyikosRationalKBlowUp (5 assertions)
namespace MillerNyikosRationalKBlowUp

theorem separableSpace (hdiam : Diamond) :
    SeparableSpace (MillerNyikosRationalKBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosRationalKBlowUp hdiam) := by
  let _ : FirstCountableTopology RationalKSpace := firstCountableTopology_rationalKSpace
  exact millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosRationalKBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ RationalKSpace) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosRationalKBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

theorem not_lindelofSpace (hdiam : Diamond) :
    ¬LindelofSpace (MillerNyikosRationalKBlowUp hdiam) :=
  not_lindelofSpace_of_isClosedEmbedding
    (MillerConeBlowUp.isClosedEmbedding_fibre.comp IsClosedEmbedding.inl)
    (not_lindelofSpace_nyikos hdiam)

end MillerNyikosRationalKBlowUp

-- 7. MillerNyikosUrysohnBlowUp (5 assertions)
namespace MillerNyikosUrysohnBlowUp

theorem separableSpace (hdiam : Diamond) :
    SeparableSpace (MillerNyikosUrysohnBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosUrysohnBlowUp hdiam) := by
  let _ : FirstCountableTopology (SorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    firstCountableTopology_doubleJones _
  let _ : FirstCountableTopology RationalKSpace := firstCountableTopology_rationalKSpace
  exact millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosUrysohnBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace
      (SorgenfreyCorkscrew hdiam.continuum_hypothesis ⊕ RationalKSpace) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  let _ : TotallyDisconnectedSpace
      (NyikosDowker.Space hdiam ⊕
        (SorgenfreyCorkscrew hdiam.continuum_hypothesis ⊕ RationalKSpace)) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosUrysohnBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

theorem not_lindelofSpace (hdiam : Diamond) :
    ¬LindelofSpace (MillerNyikosUrysohnBlowUp hdiam) :=
  not_lindelofSpace_of_isClosedEmbedding
    (MillerConeBlowUp.isClosedEmbedding_fibre.comp IsClosedEmbedding.inl)
    (not_lindelofSpace_nyikos hdiam)

end MillerNyikosUrysohnBlowUp

-- 8. MillerNyikosNonUrysohnBlowUp (6 assertions)
namespace MillerNyikosNonUrysohnBlowUp

theorem separableSpace (hdiam : Diamond) :
    SeparableSpace (MillerNyikosNonUrysohnBlowUp hdiam) :=
  millerConeBlowUp_separableSpace

theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (MillerNyikosNonUrysohnBlowUp hdiam) :=
  millerConeBlowUp_firstCountableTopology

theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet (MillerNyikosNonUrysohnBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ NonUrysohn) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (MillerNyikosNonUrysohnBlowUp hdiam) :=
  millerConeBlowUp_not_pseudocompactSpace

theorem not_lindelofSpace (hdiam : Diamond) :
    ¬LindelofSpace (MillerNyikosNonUrysohnBlowUp hdiam) :=
  not_lindelofSpace_of_isClosedEmbedding
    (MillerConeBlowUp.isClosedEmbedding_fibre.comp IsClosedEmbedding.inl)
    (not_lindelofSpace_nyikos hdiam)

theorem semiregularSpace (hdiam : Diamond) :
    SemiregularSpace (MillerNyikosNonUrysohnBlowUp hdiam) := by
  let _ : SemiregularSpace (NyikosDowker.Space hdiam ⊕ NonUrysohn) := semiregularSpace_sum
  exact millerConeBlowUp_semiregularSpace

end MillerNyikosNonUrysohnBlowUp

/-! ### Part 6: Concrete declarations for the 6 Swingle expansion spaces -/

local instance : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace

private theorem radialGraph_separable {D : Type} [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] :
    SeparableSpace (RadialGraph Swingle.basePoint D) :=
  RadialGraph.denseRange_graph.separableSpace RadialGraph.isOpenEmbedding_graph.continuous

-- 9. SwinglePowerLocal (9 assertions)
namespace SwinglePowerLocal

theorem countableChainCondition :
    ∀ S : Set (Set SwinglePowerLocal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace (RadialGraph Swingle.basePoint NaturalsContinuumPower) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwinglePowerLocal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwinglePowerLocal :=
    two_power_continuum_le_radialGraph NaturalsContinuumPower.cardinality.ge
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwinglePowerLocal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le NaturalsContinuumPower.cardinality.le

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace SwinglePowerLocal :=
  not_sequentiallyDiscreteSpace_of_continuous_injective
    swingle_local_isClosedEmbedding_fibre.continuous
    swingle_local_isClosedEmbedding_fibre.injective
    NaturalsContinuumPower.not_sequentiallyDiscreteSpace

theorem not_countablyTightSpace : ¬CountablyTightSpace SwinglePowerLocal :=
  not_countablyTightSpace_of_isInducing
    swingle_local_isClosedEmbedding_fibre.isInducing
    not_countablyTightSpace_naturalsContinuumPower

theorem not_lindelofSpace : ¬LindelofSpace SwinglePowerLocal :=
  not_lindelofSpace_of_isClosedEmbedding
    swingle_local_isClosedEmbedding_fibre
    not_lindelofSpace_naturalsContinuumPower

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwinglePowerLocal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwinglePowerLocal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ Subset.rfl)

theorem not_semiregularSpace : ¬SemiregularSpace SwinglePowerLocal :=
  denseFilterExpansion_not_semiregular _ _ Subset.rfl (Swingle.graphData _).isOpen_core

end SwinglePowerLocal

-- 10. SwinglePowerGlobal (9 assertions)
namespace SwinglePowerGlobal

theorem countableChainCondition :
    ∀ S : Set (Set SwinglePowerGlobal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace (RadialGraph Swingle.basePoint NaturalsContinuumPower) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwinglePowerGlobal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwinglePowerGlobal :=
    two_power_continuum_le_radialGraph NaturalsContinuumPower.cardinality.ge
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwinglePowerGlobal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le NaturalsContinuumPower.cardinality.le

theorem anticompactSpace : AnticompactSpace SwinglePowerGlobal :=
  denseFilterExpansion_anticompact _

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwinglePowerGlobal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwinglePowerGlobal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ (subset_univ _))

theorem not_semiregularSpace : ¬SemiregularSpace SwinglePowerGlobal :=
  denseFilterExpansion_not_semiregular _ _ (subset_univ _) isOpen_univ

theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace SwinglePowerGlobal :=
  denseFilterExpansion_not_countablyParacompact _
    (radialGraph_not_countablyMetacompact
      NaturalsPowerMetacompact.not_countablyMetacompactContinuum)

theorem not_metacompactSpace : ¬MetacompactSpace SwinglePowerGlobal :=
  denseFilterExpansion_not_metacompact _
    (cardinal_graphCore_lt_compl NaturalsContinuumPower.cardinality.ge)

end SwinglePowerGlobal

-- 11. SwingleArensLocal (9 assertions)
namespace SwingleArensLocal

theorem countableChainCondition :
    ∀ S : Set (Set SwingleArensLocal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace (RadialGraph Swingle.basePoint (NaturalsContinuumPower ⊕ ArensSquare)) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwingleArensLocal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwingleArensLocal :=
    two_power_continuum_le_radialGraph two_power_continuum_le_sum_naturals
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwingleArensLocal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le (cardinal_sum_naturals_le cardinal_arensSquare_le)

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace SwingleArensLocal :=
  not_sequentiallyDiscreteSpace_of_continuous_injective
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).continuous
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).injective
    NaturalsContinuumPower.not_sequentiallyDiscreteSpace

theorem not_countablyTightSpace : ¬CountablyTightSpace SwingleArensLocal :=
  not_countablyTightSpace_of_isInducing
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).isInducing
    not_countablyTightSpace_naturalsContinuumPower

theorem not_lindelofSpace : ¬LindelofSpace SwingleArensLocal :=
  not_lindelofSpace_of_isClosedEmbedding
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl)
    not_lindelofSpace_naturalsContinuumPower

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwingleArensLocal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwingleArensLocal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ Subset.rfl)

theorem not_semiregularSpace : ¬SemiregularSpace SwingleArensLocal :=
  denseFilterExpansion_not_semiregular _ _ Subset.rfl (Swingle.graphData _).isOpen_core

end SwingleArensLocal

-- 12. SwingleArensGlobal (9 assertions)
namespace SwingleArensGlobal

theorem countableChainCondition :
    ∀ S : Set (Set SwingleArensGlobal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace (RadialGraph Swingle.basePoint (NaturalsContinuumPower ⊕ ArensSquare)) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwingleArensGlobal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwingleArensGlobal :=
    two_power_continuum_le_radialGraph two_power_continuum_le_sum_naturals
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwingleArensGlobal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le (cardinal_sum_naturals_le cardinal_arensSquare_le)

theorem anticompactSpace : AnticompactSpace SwingleArensGlobal :=
  denseFilterExpansion_anticompact _

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwingleArensGlobal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwingleArensGlobal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ (subset_univ _))

theorem not_semiregularSpace : ¬SemiregularSpace SwingleArensGlobal :=
  denseFilterExpansion_not_semiregular _ _ (subset_univ _) isOpen_univ

theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace SwingleArensGlobal :=
  denseFilterExpansion_not_countablyParacompact _
    (radialGraph_not_countablyMetacompact not_cm_sum_naturals)

theorem not_metacompactSpace : ¬MetacompactSpace SwingleArensGlobal :=
  denseFilterExpansion_not_metacompact _
    (cardinal_graphCore_lt_compl two_power_continuum_le_sum_naturals)

end SwingleArensGlobal

-- 13. SwingleScottLocal (9 assertions)
namespace SwingleScottLocal

theorem countableChainCondition :
    ∀ S : Set (Set SwingleScottLocal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace
      (RadialGraph Swingle.basePoint (NaturalsContinuumPower ⊕ ScottArensSquare)) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwingleScottLocal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwingleScottLocal :=
    two_power_continuum_le_radialGraph two_power_continuum_le_sum_naturals
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwingleScottLocal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le (cardinal_sum_naturals_le cardinal_scottArensSquare_le)

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace SwingleScottLocal :=
  not_sequentiallyDiscreteSpace_of_continuous_injective
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).continuous
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).injective
    NaturalsContinuumPower.not_sequentiallyDiscreteSpace

theorem not_countablyTightSpace : ¬CountablyTightSpace SwingleScottLocal :=
  not_countablyTightSpace_of_isInducing
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl).isInducing
    not_countablyTightSpace_naturalsContinuumPower

theorem not_lindelofSpace : ¬LindelofSpace SwingleScottLocal :=
  not_lindelofSpace_of_isClosedEmbedding
    (swingle_local_isClosedEmbedding_fibre.comp IsClosedEmbedding.inl)
    not_lindelofSpace_naturalsContinuumPower

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwingleScottLocal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwingleScottLocal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ Subset.rfl)

theorem not_semiregularSpace : ¬SemiregularSpace SwingleScottLocal :=
  denseFilterExpansion_not_semiregular _ _ Subset.rfl (Swingle.graphData _).isOpen_core

end SwingleScottLocal

-- 14. SwingleScottGlobal (9 assertions)
namespace SwingleScottGlobal

theorem countableChainCondition :
    ∀ S : Set (Set SwingleScottGlobal), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ : SeparableSpace
      (RadialGraph Swingle.basePoint (NaturalsContinuumPower ⊕ ScottArensSquare)) :=
    radialGraph_separable
  exact denseFilterExpansion_ccc _ _

theorem not_cardinalityContinuum : ¬(#SwingleScottGlobal = 𝔠) := by
  intro heq
  have hle : 2 ^ 𝔠 ≤ #SwingleScottGlobal :=
    two_power_continuum_le_radialGraph two_power_continuum_le_sum_naturals
  rw [heq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

theorem cardinalityAtMostTwoToContinuum : #SwingleScottGlobal ≤ 2 ^ 𝔠 :=
  cardinal_radialGraph_le (cardinal_sum_naturals_le cardinal_scottArensSquare_le)

theorem anticompactSpace : AnticompactSpace SwingleScottGlobal :=
  denseFilterExpansion_anticompact _

theorem not_pseudocompactSpace : ¬PseudocompactSpace SwingleScottGlobal :=
  denseFilterExpansion_not_pseudocompact _ _ radialGraph_swingle_not_pseudocompact

theorem not_secondCategory : ¬¬IsMeagre (univ : Set SwingleScottGlobal) :=
  not_not.mpr (denseFilterExpansion_isMeagre _ _ (subset_univ _))

theorem not_semiregularSpace : ¬SemiregularSpace SwingleScottGlobal :=
  denseFilterExpansion_not_semiregular _ _ (subset_univ _) isOpen_univ

theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace SwingleScottGlobal :=
  denseFilterExpansion_not_countablyParacompact _
    (radialGraph_not_countablyMetacompact not_cm_sum_naturals)

theorem not_metacompactSpace : ¬MetacompactSpace SwingleScottGlobal :=
  denseFilterExpansion_not_metacompact _
    (cardinal_graphCore_lt_compl two_power_continuum_le_sum_naturals)

end SwingleScottGlobal

end TopologyByExample.SwingleMillerMainClosures

end

end _Consolidated_010
