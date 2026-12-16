/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster, David R. MacIver (adapted portions)
-/
module

import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Order.CompleteLattice.PiLex
import Mathlib.SetTheory.Cardinal.Free
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.ContinuousMap.T0Sierpinski
import Mathlib.Topology.Covering.Quotient
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Ultrafilter
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.ForbiddenTriples.LocalChains
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.ForbiddenTriples.SeparationRadial
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.Spaces.BiconnectedGroups.Submetrizable
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.DiscreteErdosStars
import TopologyByExample.Spaces.FenceFanProperties
import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.HeDcpo
public import TopologyByExample.Spaces.HomogeneousCellularity.CardinalInvariants
import TopologyByExample.Spaces.NovakProducts
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace
import TopologyByExample.Spaces.OpenLongRayUpper
import TopologyByExample.Spaces.SingleUltrafilter
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.BinaryCW
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWLocalContraction
import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.ClosedCoverTransfers
import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.CofiniteHereditarilySeparable
import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompatibleGroupSeparation
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverMore
import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LocalBaseBounds
import TopologyByExample.Theorems.MediumCluster1MainClosures
import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricRealcompactness
public import TopologyByExample.Theorems.NoetherianSemiregular
public import TopologyByExample.Theorems.OrderConnectedIntervals
public import TopologyByExample.Theorems.OrdinalClosure
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesCompactness
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesOperators2
import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.ScottBoolBridge
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WellOrderLowerSet
import all TopologyByExample.Spaces.DomainTheoryFrontierSpaces
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import Mathlib.Topology.Baire.CompleteMetrizable
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart04`

Consolidated from 18 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: FiniteSupports.lean
section _Consolidated_001

/-!
# Preserving based homotopy classes in ultraconnected extensions

Adjoin to a compact path-connected CW complex X a point for each finite
subset F. Every neighbourhood of this point must contain F and the new
points corresponding to all subsets of F. The union of two supports
provides a common specialization. Every compact subset of the extension
uses only finitely many supports.

The key fact is that a finite subset of X can be moved to a prescribed
basepoint by a map homotopic to the identity relative to the basepoint.
Move one point at a time, using a local contraction followed by a path
and cutting off the time parameter outside a neighbourhood of the point.
Thus any proposed homotopy in the extension can be sent back to X by
collapsing the finitely many supports occurring in it. This proves
injectivity on all homotopy groups.

For a hyperconnected variant, adjoin an uncountable set and require every
nonempty open set to contain all but countably many added points. Compact
sets again contain only finitely many new points, which can now be
retracted to the basepoint without changing X.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.FiniteSupports

open FrontierMined

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- On each compact set we can map back to X, with the composite on X
homotopic to the identity while fixing the chosen basepoint. -/
private def Returns (i : C(X, Y)) : Prop :=
  ∀ b : X, ∀ K : Set Y, IsCompact K → ∃ r : Y → X, ContinuousOn r K ∧
    ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ ∀ x, r (i x) = f x

private theorem reflects {i : C(X, Y)} (hi : Returns i)
    {A : Type} [TopologicalSpace A] [CompactSpace A] {S : Set A}
    {u v : C(A, X)} {b : X} (hu : ∀ x ∈ S, u x = b) (hv : ∀ x ∈ S, v x = b)
    (h : (i.comp u).HomotopicRel (i.comp v) S) : u.HomotopicRel v S := by
  obtain ⟨H⟩ := h
  obtain ⟨r, hr, f, ⟨F⟩, he⟩ := hi b _ (isCompact_range H.continuous)
  have pre (w : C(A, X)) (hw : ∀ x ∈ S, w x = b) : w.HomotopicRel (f.comp w) S := by
    exact ⟨{
      toContinuousMap := ⟨fun p ↦ F (p.1, w p.2),
        F.continuous.comp (continuous_fst.prodMk (w.continuous.comp continuous_snd))⟩
      map_zero_left := fun x ↦ F.map_zero_left (w x)
      map_one_left := fun x ↦ F.map_one_left (w x)
      prop' := fun t x hx ↦ F.prop' t _ (hw _ hx) }⟩
  refine (pre u hu).trans (ContinuousMap.HomotopicRel.trans ?_ (pre v hv).symm)
  exact ⟨{
    toContinuousMap := ⟨fun p ↦ r (H p),
      hr.comp_continuous H.continuous (fun p ↦ mem_range_self p)⟩
    map_zero_left := fun x ↦ (congrArg r (H.map_zero_left x)).trans (he (u x))
    map_one_left := fun x ↦ (congrArg r (H.map_one_left x)).trans (he (v x))
    prop' := fun t x hx ↦ (congrArg r (H.prop' t x hx)).trans (he (u x)) }⟩

private theorem fundamental {i : C(X, Y)} (hi : Returns i) (b : X) :
    Function.Injective (FundamentalGroup.map i b) := by
  have paths (p q : Path.Homotopic.Quotient b b)
      (he : p.map i = q.map i) : p = q := by
    revert he
    refine Quotient.inductionOn₂ p q fun u v h ↦ ?_
    have ends (w : Path b b) : ∀ t ∈ ({0, 1} : Set I), w.toContinuousMap t = b := by
      rintro _ (rfl | h)
      · exact w.source
      · rw [mem_singleton_iff.mp h]
        exact w.target
    exact Path.Homotopic.Quotient.eq.mpr
      (reflects hi (ends u) (ends v) (Path.Homotopic.Quotient.exact h))
  intro p q h
  exact congrArg FundamentalGroup.fromPath (paths p.toPath q.toPath
    (congrArg FundamentalGroup.toPath h))

private theorem nonabelian {i : C(X, Y)} (hi : Returns i)
    (h : ¬AbelianFundamentalGroupSpace X) : ¬AbelianFundamentalGroupSpace Y := by
  intro he
  apply h
  refine ⟨fun b u v ↦ fundamental hi b ?_⟩
  rw [map_mul, map_mul, he.out]

private theorem torsion {i : C(X, Y)} (hi : Returns i)
    (h : ¬TorsionFreeFundamentalGroupSpace X) : ¬TorsionFreeFundamentalGroupSpace Y := by
  intro he
  apply h
  refine ⟨fun b u n hn hu ↦ fundamental hi b ?_⟩
  rw [map_one]
  exact he.out _ _ _ hn (by rw [← map_pow, hu, map_one])

private theorem higher {i : C(X, Y)} (hi : Returns i)
    (h : ¬AsphericalSpace X) : ¬AsphericalSpace Y := by
  intro he
  apply h
  refine ⟨fun b n hn ↦ ⟨fun p q ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ p q fun u v ↦ Quotient.sound ?_
  let lift (w : GenLoop (Fin n) X b) : GenLoop (Fin n) Y (i b) :=
    ⟨i.comp w.val, fun t ht ↦ congrArg i (w.property t ht)⟩
  have eq := (he.out (i b) n hn).elim
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (i b)) (lift u))
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (i b)) (lift v))
  exact reflects hi u.property v.property (Quotient.exact eq)


private theorem move [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (b x : X) : ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ f x = b := by
  classical
  by_cases h : x = b
  · exact ⟨_, .refl _, h⟩
  obtain ⟨V, hV, hv, hc⟩ := hl x Set.univ Filter.univ_mem
  let inc : C(V, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hn : inc.Nullhomotopic := hc.comp_right ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨a, ⟨H⟩⟩ := hn
  obtain ⟨p⟩ := PathConnectedSpace.joined a b
  let G : inc.Homotopy (ContinuousMap.const V b) := H.trans p.toHomotopyConst
  obtain ⟨K, hk, hkc, hs⟩ := exists_mem_nhds_isClosed_subset
    (Filter.inter_mem hv (isClosed_singleton.isOpen_compl.mem_nhds (show x ∉ {b} from h)))
  obtain ⟨φ, hφ, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular x (interior K)ᶜ
    isOpen_interior.isClosed_compl (not_not.mpr (mem_interior_iff_mem_nhds.mpr hk))
  let τ (z : I × X) := z.1 * unitInterval.symm (φ z.2)
  have hτ : Continuous τ :=
    continuous_fst.mul (unitInterval.continuous_symm.comp (hφ.comp continuous_snd))
  let g (z : I × X) : X := if hy : z.2 ∈ K then G (τ z, ⟨z.2, (hs hy).1⟩) else z.2
  have hg : Continuous g := by
    let A := (Prod.snd : I × X → X) ⁻¹' K
    let B := (Prod.snd : I × X → X) ⁻¹' (interior K)ᶜ
    have hA : ContinuousOn g A := by
      refine continuousOn_iff_continuous_domRestrict.mpr ?_
      let m : A → V := fun z ↦ ⟨z.val.2, (hs z.property).1⟩
      have hm : Continuous m := continuous_subtypeVal.snd.subtype_mk _
      refine (G.continuous.comp ((hτ.comp continuous_subtypeVal).prodMk hm)).congr ?_
      intro z
      change G (τ z.val, m z) = g z.val
      unfold g
      rw [dite_eq_left (show z.val.2 ∈ K from z.property)]
    have hB : ContinuousOn g B := by
      apply continuous_snd.continuousOn.congr
      intro z hz
      unfold g
      split
      · have ht : φ z.2 = 1 := h₁ hz
        simp only [τ, ht, unitInterval.symm_one, mul_zero]
        exact G.map_zero_left _
      · rfl
    have he : A ∪ B = univ := eq_univ_of_forall fun z ↦
      (em (z.2 ∈ interior K)).imp (fun h ↦ show z.2 ∈ K from interior_subset h) id
    have hh := hA.union_of_isClosed hB (hkc.preimage continuous_snd)
      (isOpen_interior.isClosed_compl.preimage continuous_snd)
    exact continuousOn_univ.mp (he ▸ hh)
  let f : C(X, X) := ⟨fun y ↦ g (1, y), hg.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨f, ⟨{
    toContinuousMap := ⟨g, hg⟩
    map_zero_left := ?_
    map_one_left := fun _ ↦ rfl
    prop' := ?_ }⟩, ?_⟩
  · intro y
    change g (0, y) = y
    unfold g
    split
    · simp only [τ, zero_mul]
      exact G.map_zero_left _
    · rfl
  · intro t y hy
    have ey : y = b := hy
    subst y
    change g (t, b) = b
    unfold g
    exact dite_eq_right (show b ∉ K from fun hb ↦ (hs hb).2 rfl)
  · change g (1, x) = b
    simp only [g, dite_eq_left (mem_of_mem_nhds hk), τ, h₀, unitInterval.symm_zero, mul_one]
    exact G.map_one_left _

private theorem collapse [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (b : X) {S : Set X} (hs : S.Finite) :
    ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ ∀ x ∈ S, f x = b := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, .refl _, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨f, hf, he⟩ := ih
    obtain ⟨g, ⟨H⟩, hg⟩ := move hl b (f x)
    have hb : f b = b := (hf.fst_eq_snd (mem_singleton b)).symm
    have hgb : g b = b := (H.fst_eq_snd (mem_singleton b)).symm
    refine ⟨g.comp f, hf.trans ⟨{
      toHomotopy := H.toHomotopy.compContinuousMap f
      prop' := ?_ }⟩, ?_⟩
    · rintro t _ rfl
      exact H.prop' t _ hb
    · rintro y (rfl | hy)
      · exact hg
      · exact (congrArg g (he _ hy)).trans hgb


private inductive Lower (X : Type)
  | old (x : X)
  | add (s : Finset X)

namespace Lower

private instance : TopologicalSpace (Lower X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ s, add s ∈ U →
    (∀ x ∈ s, old x ∈ U) ∧ ∀ t ⊆ s, add t ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨fun _ _ ↦ trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter A B ha hb := ⟨ha.1.inter hb.1, fun s h ↦
    ⟨fun x hx ↦ ⟨(ha.2 s h.1).1 x hx, (hb.2 s h.2).1 x hx⟩,
      fun t ht ↦ ⟨(ha.2 s h.1).2 t ht, (hb.2 s h.2).2 t ht⟩⟩⟩
  isOpen_sUnion A ha := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (ha U hu).1
    · rintro s ⟨U, hu, hs⟩
      obtain ⟨h, k⟩ := (ha U hu).2 _ hs
      exact ⟨fun x hx ↦ mem_sUnion.mpr ⟨_, hu, h x hx⟩,
        fun t ht ↦ mem_sUnion.mpr ⟨_, hu, k t ht⟩⟩

private def inc : C(X, Lower X) := ⟨old, continuous_def.mpr fun _ h ↦ h.1⟩

private def supp : Lower X → Finset X
  | old x => {x}
  | add s => s

private theorem spec {z : Lower X} {s} (hs : supp z ⊆ s) : z ⤳ add s := by
  refine specializes_iff_forall_open.mpr fun U hu h ↦ ?_
  cases z with
  | old x => exact (hu.2 s h).1 _ (hs (Finset.mem_singleton_self x))
  | add t => exact (hu.2 s h).2 t hs

private instance : UltraconnectedSpace (Lower X) := by
  classical
  exact ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨add (supp x ∪ supp y), spec Finset.subset_union_left, spec Finset.subset_union_right⟩

private def basic (V : Set X) (s : Finset X) : Set (Lower X) :=
  {z | match z with
    | old x => x ∈ V
    | add t => t ⊆ s}

private theorem basic_open {V : Set X} {s : Finset X} (hv : IsOpen V) (hs : ↑s ⊆ V) :
    IsOpen (basic V s) :=
  ⟨hv, fun _ ht ↦ ⟨fun _ hx ↦ hs (ht hx), fun _ hu ↦ Finset.Subset.trans hu ht⟩⟩

private theorem bound {K : Set (Lower X)} (hk : IsCompact K) :
    ∃ S : Set X, S.Finite ∧ ∀ s, add s ∈ K → ↑s ⊆ S := by
  have hc : K ⊆ ⋃ s, basic Set.univ s := by
    intro z _
    refine mem_iUnion.mpr ⟨supp z, ?_⟩
    cases z with
    | old _ => trivial
    | add _ => exact Finset.Subset.refl _
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ (fun _ ↦ basic_open isOpen_univ (subset_univ _)) hc
  refine ⟨⋃ s ∈ F, (s : Set X), F.finite_toSet.biUnion (fun s _ ↦ s.finite_toSet), ?_⟩
  intro s hs x hx
  obtain ⟨t, ht, hst⟩ := mem_iUnion₂.mp (hF hs)
  exact mem_iUnion₂.mpr ⟨t, ht, (show s ⊆ t from hst) hx⟩

private theorem returns [CompactSpace X] [PathConnectedSpace X] [T2Space X]
    (hl : LocallyContractibleSpace X) : Returns (inc : C(X, Lower X)) := by
  intro b K hk
  obtain ⟨S, hs, hS⟩ := bound hk
  obtain ⟨f, hf, he⟩ := collapse hl b hs
  let r : Lower X → X
    | old x => f x
    | add _ => b
  refine ⟨r, continuousOn_iff.mpr ?_, f, hf, fun _ ↦ rfl⟩
  intro z hz U hu h
  have ho := hu.preimage f.continuous
  cases z with
  | old x =>
    refine ⟨old '' (f ⁻¹' U), ?_, mem_image_of_mem old (show x ∈ f ⁻¹' U from h), ?_⟩
    · constructor
      · rwa [preimage_image_eq _ (show Function.Injective (@old X) from fun _ _ e ↦ old.inj e)]
      · simp
    · rintro _ ⟨⟨y, hy, rfl⟩, _⟩
      exact hy
  | add s =>
    change b ∈ U at h
    have hp : ↑s ⊆ f ⁻¹' U := fun x hx ↦ (show f x ∈ U by rw [he _ (hS _ hz hx)]; exact h)
    refine ⟨_, basic_open ho hp, Finset.Subset.refl _, ?_⟩
    rintro (y | t) ht
    · exact ht.1
    · exact h

end Lower


private inductive Upper (X : Type)
  | old (x : X)
  | add (r : ℝ)

namespace Upper

private instance : TopologicalSpace (Upper X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (U.Nonempty → {r | add r ∉ U}.Countable)
  isOpen_univ := ⟨isOpen_univ, by simp⟩
  isOpen_inter A B ha hb := by
    refine ⟨ha.1.inter hb.1, ?_⟩
    rintro ⟨z, h, k⟩
    exact ((ha.2 ⟨z, h⟩).union (hb.2 ⟨z, k⟩)).mono fun _ hn ↦ not_and_or.mp hn
  isOpen_sUnion A ha := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (ha U hu).1
    · rintro ⟨z, U, hu, hz⟩
      apply ((ha U hu).2 ⟨z, hz⟩).mono
      exact fun _ hn h ↦ hn (mem_sUnion.mpr ⟨_, hu, h⟩)

private def inc : C(X, Upper X) := ⟨old, continuous_def.mpr fun _ h ↦ h.1⟩

private instance : PreirreducibleSpace (Upper X) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨u, _, h⟩ ⟨v, _, k⟩
    have hc := (hu.2 ⟨u, h⟩).union (hv.2 ⟨v, k⟩)
    by_contra he
    exact not_countable_univ (hc.mono fun r _ ↦ not_and_or.mp
      fun hr ↦ he ⟨add r, trivial, hr.1, hr.2⟩)

private instance : ExtremallyDisconnected (Upper X) :=
  extremallyDisconnected_of_preirreducibleSpace

private def basic (U : Set X) (E : Set ℝ) : Set (Upper X) :=
  {z | match z with
    | old x => x ∈ U
    | add r => r ∉ E}

private theorem basic_open {U : Set X} {E : Set ℝ} (hu : IsOpen U) (he : E.Countable) :
    IsOpen (basic U E) :=
  ⟨hu, fun _ ↦ he.mono fun _ h ↦ not_not.mp h⟩

private theorem finite {K : Set (Upper X)} (hk : IsCompact K) :
    (add ⁻¹' K).Finite := by
  classical
  by_contra h
  obtain ⟨S, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite h
  let U (r : ℝ) := basic (Set.univ : Set X) (S \ {r})
  have ho (r) : IsOpen (U r) := basic_open isOpen_univ (hc.mono sdiff_subset)
  have hcov : K ⊆ ⋃ r, U r := by
    rintro (x | r) _
    · exact mem_iUnion.mpr ⟨0, trivial⟩
    · exact mem_iUnion.mpr ⟨r, fun hn ↦ hn.2 rfl⟩
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ ho hcov
  refine hi (F.finite_toSet.subset ?_)
  intro r hr
  obtain ⟨s, hs', h⟩ := mem_iUnion₂.mp (hF (show add r ∈ K from hs hr))
  have e : r = s := by_contra fun hn ↦ h ⟨hr, hn⟩
  exact e.symm ▸ hs'

private theorem returns : Returns (inc : C(X, Upper X)) := by
  intro b K hk
  let r : Upper X → X
    | old x => x
    | add _ => b
  refine ⟨r, continuousOn_iff.mpr ?_, _, .refl _, fun _ ↦ rfl⟩
  intro z _ U hu h
  by_cases hb : b ∈ U
  · refine ⟨_, basic_open hu countable_empty, ?_, ?_⟩
    · cases z with
      | old x => exact h
      | add a => exact id
    · rintro (x | a) hy
      · exact hy.1
      · exact hb
  · refine ⟨_, basic_open hu (finite hk).countable, ?_, ?_⟩
    · cases z with
      | old x => exact h
      | add a => exact (hb h).elim
    · rintro (x | a) hy
      · exact hy.1
      · exact (hy.1 hy.2).elim

end Upper


open CWManifolds CWComplexes.Lefschetz

private theorem eight : Returns (Lower.inc : C(FigureEight, Lower FigureEight)) := by
  have := FigureEight.cwComplexSpace
  have := FigureEight.compactSpace
  exact Lower.returns cw_compact_locallyContractible

private theorem projective : Returns
    (Lower.inc : C(RealProjectiveThreeSpace, Lower RealProjectiveThreeSpace)) := by
  have := realProjectiveThreeSpace_cwComplexSpace
  have := realProjectiveThreeSpace_pathConnectedSpace
  exact Lower.returns cw_compact_locallyContractible

public section

/-- TBE-OP-6955. An ultraconnected space with nonabelian fundamental group. -/
theorem op6955 : Curated100Frontier6955 :=
  ⟨Lower FigureEight, inferInstance, inferInstance,
    nonabelian eight FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-6956. An ultraconnected space with torsion in its fundamental group. -/
theorem op6956 : Curated100Frontier6956 :=
  ⟨Lower RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion projective realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10146. A hyperconnected space with torsion in its fundamental group. -/
theorem op10146 : Curated100Frontier10146 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion Upper.returns realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10148. A strongly connected space with torsion in its fundamental group. -/
theorem op10148 : Curated100Frontier10148 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion Upper.returns realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10150. A hyperconnected space with nonabelian fundamental group. -/
theorem op10150 : Curated100Frontier10150 :=
  ⟨Upper FigureEight, inferInstance, inferInstance,
    nonabelian Upper.returns FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-10152. A strongly connected space with nonabelian fundamental group. -/
theorem op10152 : Curated100Frontier10152 :=
  ⟨Upper FigureEight, inferInstance, inferInstance,
    nonabelian Upper.returns FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-10155. A hyperconnected space with a nontrivial higher homotopy group. -/
theorem op10155 : Curated100Frontier10155 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher Upper.returns realProjectiveThreeSpace_not_aspherical⟩

/-- TBE-OP-10157. A strongly connected space with a nontrivial higher homotopy group. -/
theorem op10157 : Curated100Frontier10157 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher Upper.returns realProjectiveThreeSpace_not_aspherical⟩

/-- TBE-OP-10506. An extremally disconnected space with torsion in its fundamental group. -/
theorem op10506 : Curated100Frontier10506 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    torsion Upper.returns realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-10508. An extremally disconnected space with nonabelian fundamental group. -/
theorem op10508 : Curated100Frontier10508 :=
  ⟨Upper FigureEight, inferInstance, inferInstance,
    nonabelian Upper.returns FigureEight.not_abelianFundamentalGroupSpace⟩

/-- TBE-OP-10510. An extremally disconnected space with a nontrivial higher homotopy group. -/
theorem op10510 : Curated100Frontier10510 :=
  ⟨Upper RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher Upper.returns realProjectiveThreeSpace_not_aspherical⟩

/-- TBE-OP-10512. An ultraconnected space with a nontrivial higher homotopy group. -/
theorem op10512 : Curated100Frontier10512 :=
  ⟨Lower RealProjectiveThreeSpace, inferInstance, inferInstance,
    higher projective realProjectiveThreeSpace_not_aspherical⟩

end

end TopologyByExample.OpenProblems.Solutions.FiniteSupports

end _Consolidated_001

-- Source: ForbiddenTriples.lean
section _Consolidated_002

/-!
# Catalogue consequences of the forbidden triples

A convergence test gives a radiality obstruction and a sequentiality theorem.
The contraction of a space with linearly ordered opens applies to the right order
topology on the integers. The open long ray with upper sets as opens gives
a nonseparable homogeneous example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TripleConsequences

open FrontierMined ForbiddenTriples TopologicalSpace

/-- The biconnected group cannot be radial since it is submetrizable and not sequential. -/
theorem op7343 : Curated100Frontier7343 := by
  refine ⟨BiconnectedGroups.Example, inferInstance, inferInstance, inferInstance, fun hr ↦ ?_⟩
  apply r5_1 BiconnectedGroups.Example RadialMore.pseudo_radial
    (gdeltaPoints_of_gdeltaDiagonal gdeltaDiagonal_of_submetrizable)
  intro hs
  exact BiconnectedGroups.not_countablyTight_example CompactHausdorff.sequential_countablyTight

/-- A linearly orderable submetrizable space is sequential. -/
theorem op8860 : ¬ Curated100Frontier8860 := by
  rintro ⟨X, t, ho, hsub, hn⟩
  have : RadialSpace X := CompactHausdorff.linearlyOrderable_radial ho
  exact r5_1 X RadialMore.pseudo_radial
    (gdeltaPoints_of_gdeltaDiagonal gdeltaDiagonal_of_submetrizable) hn

/-- The topology of an Alexandrov topological group comes from a partition. -/
theorem op9483 : ¬ Curated100Frontier9483 := by
  rintro ⟨X, t, hg, ha, hn⟩
  have : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have : R0Space X := r0Space_of_regularSpace
  have : PartitionTopologySpace X := PartitionTopologySpace.of_alexandrov_r0
  exact f11_2 X PartitionTopologySpace.pseudoMetrizable hn

section Integers

local notation "Z" => RightOrderIntegers

attribute [local instance] RightOrderIntegers.preirreducibleSpace
  RightOrderIntegers.ultraconnectedSpace RightOrderIntegers.uniquelyHomogeneous
  MediumCluster1MainClosures.RightOrderIntegers.completelyNormalSpace
  MediumCluster1MainClosures.RightOrderIntegers.secondCountableTopology

private theorem homogeneous : HomogeneousSpace Z :=
  HomeoGroups.uniquelyHomogeneous_homogeneous

private theorem contract : ContractibleSpace Z := by
  by_contra hn
  exact a8_1 Z hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
    (not_isEmpty_iff.mpr inferInstance) hn

private theorem simple : SimplyConnectedSpace Z := by
  have := contract
  exact CWComplexes.contractible_simplyConnected

private theorem notMeta : ¬ MetacompactSpace Z := by
  intro h
  exact RightOrderIntegers.not_compact compactSpace_of_ultraconnectedSpace_of_metacompactSpace

private theorem notCountMeta : ¬ CountablyMetacompactSpace Z := by
  intro h
  exact notMeta metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace

private theorem notPara : ¬ ParacompactSpace Z := by
  intro h
  exact RightOrderIntegers.not_compact compactSpace_of_paracompact_hyperconnected

private theorem notCountPara : ¬ CountablyParacompactSpace Z := by
  intro h
  exact notPara paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

/-- The right order topology is contractible and homogeneous but not paracompact. -/
theorem op9519 : Curated100Frontier9519 :=
  ⟨Z, inferInstance, contract, homogeneous, notPara⟩

/-- Homogeneity and simple connectedness need not give countable paracompactness. -/
theorem op9817 : Curated100Frontier9817 :=
  ⟨Z, inferInstance, homogeneous, simple, notCountPara⟩

/-- Contractibility and homogeneity need not give countable metacompactness. -/
theorem op9847 : Curated100Frontier9847 :=
  ⟨Z, inferInstance, contract, homogeneous, notCountMeta⟩

/-- Contractibility and homogeneity need not give countable paracompactness. -/
theorem op10077 : Curated100Frontier10077 :=
  ⟨Z, inferInstance, contract, homogeneous, notCountPara⟩

/-- Contractibility and homogeneity need not give metacompactness. -/
theorem op10306 : Curated100Frontier10306 :=
  ⟨Z, inferInstance, contract, homogeneous, notMeta⟩

/-- Homogeneity and simple connectedness need not give countable metacompactness. -/
theorem op10382 : Curated100Frontier10382 :=
  ⟨Z, inferInstance, homogeneous, simple, notCountMeta⟩

end Integers

private theorem longUltra : UltraconnectedSpace OpenLongRayUpper := by
  have : HereditarilyConnectedSpace OpenLongRayUpper :=
    ClosedRayTopologies.hereditarilyConnectedSpace
  exact HereditarilyConnectedSpace.ultraconnectedSpace

private theorem longLarge : ¬ SeparableSpace OpenLongRayUpper :=
  ClosedRayTopologies.not_separableSpace (fun _ hs ↦ OpenLongRay.bddAbove_of_countable hs)

/-- The upper topology on the open long ray is not hereditarily separable. -/
theorem op10471 : Curated100Frontier10471 := by
  refine ⟨OpenLongRayUpper, inferInstance, OpenLongRayUpper.homogeneous, longUltra, fun h ↦ ?_⟩
  exact longLarge CompactHausdorff.hereditarilySeparable_separable

/-- The upper topology on the open long ray is homogeneous, ultraconnected and nonseparable. -/
theorem op10856 : Curated100Frontier10856 :=
  ⟨OpenLongRayUpper, inferInstance, OpenLongRayUpper.homogeneous, longUltra, longLarge⟩

end TopologyByExample.OpenProblems.Solutions.TripleConsequences

end
end _Consolidated_002

-- Source: GenericPoints.lean
section _Consolidated_003


/-!
# Adjoining generic points to obtain arc-connected spaces

Adjoin to B a set G of points belonging to every nonempty open set.
The old space is closed. When G is a singleton and B is totally disconnected
we get a dispersion point. When G has size continuum every nonempty open
set is arc-connected. Indeed, inject the interior of an interval into G,
avoiding the two prescribed endpoints. A proper closed set can only meet
the resulting arc at the endpoints.

This construction preserves the P-space property. The closed copy of B
supplies obstructions to radiality, countable tightness and local compactness.
A large discrete B supplies obstructions to small weight and limit point
compactness.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.GenericPoints

open FrontierMined

private inductive X (B G : Type)
  | base (b : B)
  | generic (g : G)

open X

variable {B G : Type} [TopologicalSpace B]

private instance : TopologicalSpace (X B G) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (U.Nonempty → ∀ g, generic g ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter U V h k :=
    ⟨h.1.inter k.1, fun ⟨x, hx, hy⟩ g ↦ ⟨h.2 ⟨x, hx⟩ g, k.2 ⟨x, hy⟩ g⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨x, U, hu, hx⟩ g
      exact mem_sUnion.mpr ⟨_, hu, (hs U hu).2 ⟨x, hx⟩ g⟩

private def extend (G : Type) (U : Set B) : Set (X B G) :=
  {x | match x with
    | base b => b ∈ U
    | generic _ => True}

private theorem extend_open (G : Type) {U : Set B} (h : IsOpen U) : IsOpen (extend G U) :=
  ⟨h, fun _ _ ↦ trivial⟩

private theorem closed_base : IsClosedEmbedding (base : B → X B G) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · exact continuous_def.mpr fun _ h ↦ h.1
  · exact fun _ _ e ↦ base.inj e
  · intro U h
    have he : (base '' U : Set (X B G))ᶜ = extend G Uᶜ := by
      ext x
      cases x <;> simp [extend]
    rw [← isOpen_compl_iff, he]
    exact extend_open _ h.isOpen_compl

private instance [PSpace B] : PSpace (X B G) where
  isOpen_of_isGδ U h := by
    refine ⟨isOpen_of_isGδ (h.preimage closed_base.continuous), ?_⟩
    obtain ⟨u, hu, rfl⟩ := h.eq_iInter_nat
    rintro ⟨x, hx⟩ g
    exact mem_iInter.mpr fun i ↦ (hu i).2 ⟨x, mem_iInter.mp hx i⟩ g

private instance [DiscreteTopology B] : AlexandrovDiscrete (X B G) where
  isOpen_sInter S hs := by
    refine ⟨isOpen_discrete _, ?_⟩
    rintro ⟨x, hx⟩ g
    exact mem_sInter.mpr fun U hu ↦ (hs _ hu).2 ⟨x, mem_sInter.mp hx U hu⟩ g

private instance [Nonempty G] : PreirreducibleSpace (X B G) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨g⟩ := ‹Nonempty G›
    exact ⟨generic g, trivial, hu.2 ⟨x, hx⟩ g, hv.2 ⟨y, hy⟩ g⟩

private instance [TotallyDisconnectedSpace B] : HasDispersionPoint (X B Unit) where
  exists_point := by
    have he : ({generic ()}ᶜ : Set (X B Unit)) = range base := by
      ext x
      cases x <;> simp
    exact ⟨_, he.symm ▸ closed_base.isEmbedding.isTotallyDisconnected_range.mpr inferInstance⟩

private theorem generic_arcs {Y : Type} [TopologicalSpace Y] (f : ℝ → Y)
    (hi : Function.Injective f) (hg : ∀ U : Set Y, IsOpen U → U.Nonempty → ∀ r, f r ∈ U) :
    InjectivelyPathConnectedSpace Y where
  exists_injective_path x y hxy := by
    classical
    have bound (z : Y) : ∃ b : ℝ, ∀ t > b, f t ≠ z := by
      by_cases hz : z ∈ range f
      · obtain ⟨r, rfl⟩ := hz
        exact ⟨r, fun t ht ↦ hi.ne ht.ne'⟩
      exact ⟨0, fun t _ e ↦ hz ⟨t, e⟩⟩
    obtain ⟨a, ha⟩ := bound x
    obtain ⟨b, hb⟩ := bound y
    let r (t : I) := (max a b + 1) + t.val
    have h₁ (t : I) : f (r t) ≠ x := ha _ (by dsimp [r]; linarith [le_max_left a b, t.property.1])
    have h₂ (t : I) : f (r t) ≠ y := hb _ (by dsimp [r]; linarith [le_max_right a b, t.property.1])
    let p (t : I) := if t = 0 then x else if t = 1 then y else f (r t)
    have hp : Continuous p := by
      refine continuous_def.mpr fun U ho ↦ ?_
      rcases U.eq_empty_or_nonempty with rfl | hu
      · simp
      rw [← isClosed_compl_iff]
      have hs : (p ⁻¹' U)ᶜ ⊆ {0, 1} := by
        intro t ht
        by_contra hn
        simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
        exact ht (show p t ∈ U by simpa [p, hn.1, hn.2] using hg U ho hu (r t))
      exact ((finite_singleton (1 : I)).insert 0 |>.subset hs).isClosed
    refine ⟨⟨⟨p, hp⟩, by simp [p], by simp [p]⟩, ?_⟩
    intro t u e
    change p t = p u at e
    unfold p at e
    split at e <;> split at e
    all_goals grind only

private instance : InjectivelyPathConnectedSpace (X B ℝ) :=
  generic_arcs generic (fun _ _ e ↦ generic.inj e) (fun _ ho ↦ ho.2)

private instance : LocallyInjectivelyPathConnectedSpace (X B ℝ) where
  exists_open x U ho hx := by
    let f (r : ℝ) : U := ⟨generic r, ho.2 ⟨x, hx⟩ r⟩
    refine ⟨U, ho, hx, Subset.rfl, generic_arcs f ?_ ?_⟩
    · exact fun _ _ e ↦ generic.inj (congrArg Subtype.val e)
    · rintro V hv ⟨z, hz⟩ r
      obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
      exact hw.2 ⟨z.val, hz⟩ r

private theorem core_base [h : CoreCompactSpace (X B G)] : CoreCompactSpace B where
  exists_wayBelowOpen U hu x hx := by
    obtain ⟨V, hv, hxv, hvu⟩ := h.exists_wayBelowOpen _ (extend_open G hu) (base x) hx
    refine ⟨base ⁻¹' V, hv.1, hxv, fun _ hy ↦ hvu.1 hy, ?_⟩
    intro S ho hs
    have hc : extend G U ⊆ ⋃₀ (extend G '' S) := by
      rintro (y | g) hy
      · obtain ⟨W, hw, hwy⟩ := mem_sUnion.mp (hs hy)
        exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hw, hwy⟩
      · obtain ⟨W, hw, _⟩ := mem_sUnion.mp (hs hx)
        exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hw, trivial⟩
    have hopen : ∀ W ∈ extend G '' S, IsOpen W := by
      rintro _ ⟨W, hw, rfl⟩
      exact extend_open _ (ho _ hw)
    obtain ⟨F, hf, hfin, hcov⟩ := hvu.2 _ hopen hc
    let g (W : Set (X B G)) := base ⁻¹' W
    refine ⟨g '' F, ?_, hfin.image _, ?_⟩
    · rintro _ ⟨W, hw, rfl⟩
      obtain ⟨Z, hz, rfl⟩ := hf hw
      exact hz
    · intro y hy
      obtain ⟨W, hw, hyw⟩ := mem_sUnion.mp (hcov hy)
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hw, hyw⟩

private abbrev P := OmegaOneOmegaTwoPSpace
private abbrev A := X P ℝ
private abbrev D := X P Unit
private abbrev Beta := X (Ultrafilter ℕ) ℝ

private instance : PSpace P := OmegaOneOmegaTwoPSpace.pSpace
private instance : TotallyDisconnectedSpace P := OmegaOneOmegaTwoPSpace.totallyDisconnectedSpace

private theorem not_radial : ¬RadialSpace (X P G) := by
  intro h
  exact OmegaOneOmegaTwoPSpace.not_radialSpace
    (CompactHausdorff.radialSpace_of_embedding (closed_base (G := G)).isEmbedding)

private theorem not_discrete : ¬DiscreteTopology P := by
  intro h
  exact OmegaOneOmegaTwoPSpace.not_radialSpace CompactHausdorff.frechetUrysohn_radial

private theorem not_tight : ¬CountablyTightSpace A := by
  intro h
  have ht : CountablyTightSpace P :=
    CompactHausdorff.countablyTightSpace_of_embedding (closed_base (G := ℝ)).isEmbedding
  apply not_discrete
  refine discreteTopology_iff_forall_isClosed.mpr fun S ↦ isClosed_of_closure_subset ?_
  intro x hx
  obtain ⟨C, hc, hcount, hxc⟩ := ht.out S x hx
  rw [(PSpace.isClosed_of_countable hcount).closure_eq] at hxc
  exact hc hxc

private theorem not_seq : ¬SequentialSpace A :=
  fun _ ↦ not_tight CompactHausdorff.sequential_countablyTight

private theorem not_frechet : ¬FrechetUrysohnSpace A := fun _ ↦ not_seq inferInstance

private theorem not_weak : ¬WeaklyLocallyCompactSpace A := by
  intro h
  have : WeaklyLocallyCompactSpace P := (closed_base (G := ℝ)).weaklyLocallyCompactSpace
  exact not_discrete PSpace.discreteTopology_of_weaklyLocallyCompactSpace

private theorem not_core : ¬CoreCompactSpace A := by
  intro h
  have : CoreCompactSpace P := core_base (G := ℝ)
  exact not_discrete PSpace.discreteTopology_of_coreCompactSpace

private instance : ContainsBetaNat Beta := ⟨⟨_, closed_base.isEmbedding⟩⟩

private structure Large where
  val : Set ℝ

private instance : TopologicalSpace Large := ⊥
private instance : DiscreteTopology Large := ⟨rfl⟩

private abbrev Big := X Large ℝ

private theorem not_weight : ¬WeightAtMostContinuum Big := by
  intro h
  obtain ⟨S, hs, hcard⟩ := h.out
  have aux (b : Large) : ∃ U : S, base b ∈ U.val ∧ U.val ⊆ extend ℝ {b} := by
    obtain ⟨U, hu, hb, he⟩ := hs.exists_subset_of_mem_open
      (show base b ∈ extend ℝ {b} from rfl) (extend_open ℝ (isOpen_discrete _))
    exact ⟨⟨U, hu⟩, hb, he⟩
  choose f hf using aux
  have hi : Function.Injective f := by
    intro a b e
    exact (hf b).2 (show base a ∈ (f b).val by rw [← e]; exact (hf a).1)
  have hl := Cardinal.mk_le_of_injective (hi.comp
    (show Function.Injective Large.mk from fun _ _ e ↦ congrArg Large.val e))
  rw [mk_set, mk_real] at hl
  exact (cantor _).not_ge (hl.trans hcard)

private theorem not_limit : ¬∀ s : Set Big, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have hi : Function.Injective (base : Large → Big) := fun _ _ e ↦ base.inj e
  have : Infinite Large := Infinite.of_injective (fun r : ℝ ↦ Large.mk {r})
    (fun _ _ e ↦ singleton_injective (congrArg Large.val e))
  obtain ⟨x, hx⟩ := h _ (infinite_range_of_injective hi)
  cases x with
  | base b =>
    obtain ⟨_, ⟨hm, a, rfl⟩, hn⟩ := accPt_iff_nhds.mp hx _
      ((extend_open ℝ (isOpen_discrete ({b} : Set Large))).mem_nhds rfl)
    exact hn (congrArg base (show a = b from hm))
  | generic g =>
    obtain ⟨_, ⟨hm, a, rfl⟩, _⟩ := accPt_iff_nhds.mp hx _
      ((extend_open ℝ (isOpen_discrete (∅ : Set Large))).mem_nhds trivial)
    exact hm

public section

/-- TBE-OP-8839. Arc-connected, contains $βℕ$, extremally disconnected. -/
theorem op8839 : Curated100Frontier8839 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9204. Contains $βℕ$, hyperconnected, locally arc-connected. -/
theorem op9204 : Curated100Frontier9204 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9524. Countable dispersion set, $P$-space, not radial. -/
theorem op9524 : Curated100Frontier9524 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9649. Dispersion point, $P$-space, not radial. -/
theorem op9649 : Curated100Frontier9649 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9833. Arc-connected, extremally disconnected, not weight at most $𝔠$. -/
theorem op9833 : Curated100Frontier9833 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-9969. Biconnected, $P$-space, not radial. -/
theorem op9969 : Curated100Frontier9969 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10100. Hyperconnected, locally arc-connected, not weight at most $𝔠$. -/
theorem op10100 : Curated100Frontier10100 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-10553. Arc-connected, $P$-space, not Fréchet–Urysohn. -/
theorem op10553 : Curated100Frontier10553 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_frechet⟩

/-- TBE-OP-10637. Locally arc-connected, $P$-space, not Fréchet–Urysohn. -/
theorem op10637 : Curated100Frontier10637 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_frechet⟩

/-- TBE-OP-10724. Arc-connected, $P$-space, not countably tight. -/
theorem op10724 : Curated100Frontier10724 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10761. Locally arc-connected, $P$-space, not locally compact. -/
theorem op10761 : Curated100Frontier10761 :=
  ⟨A, inferInstance, inferInstance, inferInstance, (fun _ ↦ not_weak inferInstance)⟩

/-- TBE-OP-10791. Locally arc-connected, $P$-space, not countably tight. -/
theorem op10791 : Curated100Frontier10791 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10820. Arc-connected, $P$-space, not sequential. -/
theorem op10820 : Curated100Frontier10820 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-10861. Locally arc-connected, $P$-space, not sequential. -/
theorem op10861 : Curated100Frontier10861 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-10916. Alexandrov, arc-connected, not limit point compact. -/
theorem op10916 : Curated100Frontier10916 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_limit⟩

/-- TBE-OP-10918. Alexandrov, arc-connected, not weight at most $𝔠$. -/
theorem op10918 : Curated100Frontier10918 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-10932. Arc-connected, $P$-space, not radial. -/
theorem op10932 : Curated100Frontier10932 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10933. Arc-connected, $P$-space, not weakly locally compact. -/
theorem op10933 : Curated100Frontier10933 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-10934. Arc-connected, $P$-space, not weight at most $𝔠$. -/
theorem op10934 : Curated100Frontier10934 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-10937. Arc-connected, $P$-space, not limit point compact. -/
theorem op10937 : Curated100Frontier10937 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_limit⟩

/-- TBE-OP-10962. Contains $βℕ$, extremally disconnected, locally arc-connected. -/
theorem op10962 : Curated100Frontier10962 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-11004. Locally arc-connected, $P$-space, not radial. -/
theorem op11004 : Curated100Frontier11004 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-11005. Locally arc-connected, $P$-space, not weakly locally compact. -/
theorem op11005 : Curated100Frontier11005 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-11042. Locally arc-connected, $P$-space, not core compact. -/
theorem op11042 : Curated100Frontier11042 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_core⟩

end

end TopologyByExample.OpenProblems.Solutions.GenericPoints

end _Consolidated_003

-- Source: HeSolutions.lean
section _Consolidated_004

/-!
# A locally compact non-sober Scott dcpo for TBE-OP-1414 and TBE-OP-5124

Both results use a variant of Zhengmao He's construction in
*A locally compact dcpo is not Scott sober*.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HeSolutions

open FrontierMined SpmAndArxivSurveys

/-- TBE-OP-1414: local compactness does not imply sobriety for a Scott dcpo. -/
theorem op1414 : ¬ XuZhaoLocallyCompactScottSober := by
  intro h
  apply HeDcpo.not_soberSpace
  apply ScottBool.isSoberSpace_iff_soberSpace.mp
  refine h HeDcpo inferInstance ?_ ?_ inferInstance
  · intro D hn hd
    obtain ⟨z,hz,_⟩ := HeDcpo.complete D hn hd
    exact ⟨z,hz⟩
  · intro U
    exact ⟨fun hu ↦ ⟨fun _ hx _ hxy ↦ hu.1 hxy hx,hu.2⟩,
      fun hu ↦ ⟨fun _ _ hxy hx ↦ hu.1 _ hx _ hxy,hu.2⟩⟩

/-- TBE-OP-5124: the same counterexample in the intrinsic specialization order. -/
theorem op5124 :
    NonHausdorffDomainTheoryRowMUA4x005DSpaceAndNotSoberAndScottAndLocallyCompact :=
  ⟨HeDcpo, inferInstance, inferInstance, inferInstance, inferInstance, HeDcpo.not_soberSpace,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.HeSolutions

end
end _Consolidated_004

-- Source: HereditaryCovering.lean
section _Consolidated_005

/-!
# Hereditary separability and covering properties: sixteen catalogue questions

Three elementary facts settle sixteen questions of the catalogue, with no set-theoretic
hypothesis.

* A hereditarily separable, hereditarily paracompact space is hereditarily Lindelöf. This
  answers TBE-OP-10640 negatively.
* A σ-compact submetrizable space has a countable network. So it is hereditarily separable and
  hereditarily Lindelöf, it is separable, it has countable tightness and the countable chain
  condition, and its weight is at most the continuum. This answers TBE-OP-10641, 10447, 10461,
  10896, 11050 and 11061 negatively.
* Hereditary separability bounds neither the cardinality nor the weight of a space with weak
  separation. The initial ordinal of a cardinal `κ` with the lower set topology is a
  hereditarily separable, T₀, sober, scattered d-space of cardinality `κ`, and its weight is at
  least `κ`. This answers TBE-OP-8009, 8554, 8592, 9713, 9989, 10774 and 10944 positively. A
  type of cardinality `κ` with the cofinite topology is a hereditarily separable T₁ space,
  which answers TBE-OP-7848 and 9160 positively.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.HereditaryCovering

open FrontierMined

/-! ### Hereditarily separable and hereditarily paracompact spaces -/

/-- TBE-OP-10640. A hereditarily paracompact, hereditarily separable space is hereditarily
Lindelöf. -/
theorem op10640 : ¬Curated100Frontier10640 := by
  rintro ⟨X, _, _, _, h⟩
  exact h hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_hereditarilyParacompactSpace

/-! ### σ-compact submetrizable spaces -/

/-- TBE-OP-10641. A σ-compact submetrizable space is hereditarily separable. -/
theorem op10641 : ¬Curated100Frontier10641 := by
  rintro ⟨X, _, _, _, h⟩
  exact h hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-10447. A σ-compact submetrizable space has weight at most the continuum. -/
theorem op10447 : ¬Curated100Frontier10447 := by
  rintro ⟨X, _, _, _, h⟩
  exact h weightAtMostContinuum_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-10461. A σ-compact submetrizable space has the countable chain condition. -/
theorem op10461 : ¬Curated100Frontier10461 := by
  rintro ⟨X, _, _, _, h⟩
  exact h fun _ hS hd ↦
    countable_of_pairwiseDisjoint_of_sigmaCompactSpace_of_submetrizableSpace hS hd

/-- TBE-OP-10896. A σ-compact submetrizable space is separable. -/
theorem op10896 : ¬Curated100Frontier10896 := by
  rintro ⟨X, _, _, _, h⟩
  exact h separableSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-11050. A σ-compact submetrizable space has countable tightness. -/
theorem op11050 : ¬Curated100Frontier11050 := by
  rintro ⟨X, _, _, _, h⟩
  exact h countablyTightSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-11061. A σ-compact submetrizable space is hereditarily Lindelöf. -/
theorem op11061 : ¬Curated100Frontier11061 := by
  rintro ⟨X, _, _, _, h⟩
  exact h hereditarilyLindelofSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-! ### Large hereditarily separable spaces with the lower set topology -/

/-- TBE-OP-8009. The initial ordinal of `2 ^ 𝔠` with the lower set topology is hereditarily
separable, and its weight is greater than the continuum. -/
theorem op8009 : Curated100Frontier8009 := by
  obtain ⟨X, _, -, hS, -, -, -, -, hW⟩ := exists_wellOrder_lowerSet_space (2 ^ 𝔠 : Cardinal.{0})
  exact ⟨X, inferInstance, hS, hW (cantor 𝔠)⟩

/-- The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology: a hereditarily separable,
T₀, sober, scattered d-space of cardinality greater than `2 ^ 𝔠`. -/
private theorem exists_large_lowerSet_space :
    ∃ (X : Type) (_ : TopologicalSpace X), ¬(#X ≤ 2 ^ 𝔠) ∧ HereditarilySeparableSpace X ∧
      T0Space X ∧ DSpace X ∧ SoberSpace X ∧ ScatteredSpace X := by
  obtain ⟨X, _, hX, hS, hT, hD, hQ, hC, -⟩ :=
    exists_wellOrder_lowerSet_space (2 ^ (2 ^ 𝔠 : Cardinal.{0}))
  exact ⟨X, inferInstance, by rw [hX]; exact (cantor _).not_ge, hS, hT, hD, hQ, hC⟩

/-- TBE-OP-8554. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable T₀ space of cardinality greater than `2 ^ 𝔠`. -/
theorem op8554 : Curated100Frontier8554 := by
  obtain ⟨X, _, hX, hS, hT, -⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hS, hT, hX⟩

/-- TBE-OP-8592. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable d-space of cardinality greater than `2 ^ 𝔠`. -/
theorem op8592 : Curated100Frontier8592 := by
  obtain ⟨X, _, hX, hS, -, hD, -⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hD, hS, hX⟩

/-- TBE-OP-9713. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable sober space of cardinality greater than `2 ^ 𝔠`. -/
theorem op9713 : Curated100Frontier9713 := by
  obtain ⟨X, _, hX, hS, -, -, hQ, -⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hS, hQ, hX⟩

/-- TBE-OP-9989. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable scattered space of cardinality greater than `2 ^ 𝔠`. -/
theorem op9989 : Curated100Frontier9989 := by
  obtain ⟨X, _, hX, hS, -, -, -, hC⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hS, hC, hX⟩

/-- TBE-OP-10774. The initial ordinal of `𝔠` with the lower set topology is a hereditarily
separable scattered space whose cardinality is not less than the continuum. -/
theorem op10774 : Curated100Frontier10774 := by
  obtain ⟨X, _, hX, hS, -, -, -, hC, -⟩ := exists_wellOrder_lowerSet_space (𝔠 : Cardinal.{0})
  exact ⟨X, inferInstance, hS, hC, by rw [hX]; exact lt_irrefl _⟩

/-- TBE-OP-10944. The initial ordinal of `𝔠` with the lower set topology is a hereditarily
separable scattered space of cardinality `𝔠`. -/
theorem op10944 : Curated100Frontier10944 := by
  obtain ⟨X, _, hX, hS, -, -, -, hC, -⟩ := exists_wellOrder_lowerSet_space (𝔠 : Cardinal.{0})
  exact ⟨X, inferInstance, hX, hS, hC⟩

/-! ### Large hereditarily separable T₁ spaces with the cofinite topology -/

/-- A type of cardinality `2 ^ 2 ^ 𝔠` with the cofinite topology: a hereditarily separable T₁
space of cardinality greater than `2 ^ 𝔠`. -/
private theorem exists_large_cofinite_space :
    ∃ (X : Type) (_ : TopologicalSpace X), ¬(#X ≤ 2 ^ 𝔠) ∧ HereditarilySeparableSpace X ∧
      T1Space X ∧ TopologicalSpace.SeparableSpace X := by
  obtain ⟨X, _, hX, hS, hT, hD⟩ := exists_cofinite_space (2 ^ (2 ^ 𝔠 : Cardinal.{0}))
  exact ⟨X, inferInstance, by rw [hX]; exact (cantor _).not_ge, hS, hT, hD⟩

/-- TBE-OP-7848. A type of cardinality `2 ^ 2 ^ 𝔠` with the cofinite topology is a separable T₁
space of cardinality greater than `2 ^ 𝔠`. -/
theorem op7848 : Curated100Frontier7848 := by
  obtain ⟨X, _, hX, -, hT, hD⟩ := exists_large_cofinite_space
  exact ⟨X, inferInstance, hD, hT, hX⟩

/-- TBE-OP-9160. A type of cardinality `2 ^ 2 ^ 𝔠` with the cofinite topology is a hereditarily
separable T₁ space of cardinality greater than `2 ^ 𝔠`. -/
theorem op9160 : Curated100Frontier9160 := by
  obtain ⟨X, _, hX, hS, hT, -⟩ := exists_large_cofinite_space
  exact ⟨X, inferInstance, hS, hT, hX⟩

end TopologyByExample.OpenProblems.Solutions.HereditaryCovering

end
end _Consolidated_005

-- Source: HofmannLawsonCovers.lean
section _Consolidated_006


/-!
# Compact sets in the Hofmann–Lawson space

The diagonal argument of `HofmannLawsonSpace.not_locallyCompactSpace` only
uses the presence of a compact set over every point of some real interval.
Thus each compact set projects to a nowhere dense set. The Baire theorem
rules out σ-compactness. The projection is open, ruling out even a single
compact neighbourhood.

For rigidity, mark each point by finite chains encoding its membership
in a countable basis. The finite fork supports give common lower bounds.

The diagonal argument comes from David R. MacIver's
`Spaces/DomainTheoryFrontierSpaces.lean` (Antigravity).
Codex (OpenAI GPT-6) adapted this proof and wrote the new arguments under
the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.HofmannLawsonCovers

open FrontierMined HofmannLawsonSpace

private abbrev X := HofmannLawsonSpace
private abbrev I := Set.Icc (0 : ℝ) 1
private def π (p : X) : I := p.val.1

private theorem onto : Function.Surjective π := by
  intro x
  obtain ⟨y,_,_,hy⟩ := exists_matching_lowerOpenUnit x.val le_rfl zero_lt_one le_rfl
  exact ⟨⟨(x,y),hy⟩,rfl⟩

private theorem projection_open : IsOpenMap π := by
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨W,hw,rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V,O,hv,ho,hxv,hxo,hsub⟩ := isOpen_prod_iff.mp hw x.val.1 x.val.2 hx
  obtain ⟨a,ha,rfl⟩ := LowerOpenUnit.isOpen_iff.mp ho
  refine ⟨V,?_,hv,hxv⟩
  intro b hb
  obtain ⟨y,_,hy,hy'⟩ := exists_matching_lowerOpenUnit b.val le_rfl
    (x.val.2.val.property.1.trans hxo) ha.2
  exact ⟨⟨(b,y),hy'⟩,hsub ⟨hb,hy⟩,rfl⟩

private theorem small_projection {K : Set X} (hKcomp : IsCompact K) :
    ¬(interior (π '' K)).Nonempty := by
  rintro ⟨x₀,hx⟩
  let V := interior (π '' K)
  have hVopen : IsOpen V := isOpen_interior
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hVopen x₀ hx
  let lo : ℝ := max 0 (x₀.val - ε / 2)
  let hi : ℝ := min 1 (x₀.val + ε / 2)
  have hlohi : lo < hi := by
    have h0 := x₀.property.1
    have h1 := x₀.property.2
    dsimp [lo, hi]
    simp only [max_lt_iff, lt_min_iff]
    exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨c, hloc, hchi⟩ := exists_rat_btwn hlohi
  obtain ⟨d, hcd, hdhi⟩ := exists_rat_btwn hchi
  have hc0 : (0 : ℚ) ≤ c := by
    have : (0 : ℝ) ≤ c := le_trans (le_max_left _ _) (le_of_lt hloc)
    exact_mod_cast this
  have hd1 : d ≤ (1 : ℚ) := by
    have : (d : ℝ) ≤ 1 := le_trans (le_of_lt hdhi) (min_le_left _ _)
    exact_mod_cast this
  have hcd_sub : ∀ x : ℝ, (c : ℝ) ≤ x → x ≤ (d : ℝ) →
      ∃ hx : x ∈ Set.Icc (0 : ℝ) 1, (⟨x, hx⟩ : Set.Icc (0 : ℝ) 1) ∈ V := fun x hcx hxd ↦ by
    have h0x : 0 ≤ x := le_trans (le_trans (le_max_left _ _) (le_of_lt hloc)) hcx
    have hx1 : x ≤ 1 := le_trans hxd (le_trans (le_of_lt hdhi) (min_le_left _ _))
    refine ⟨⟨h0x, hx1⟩, hεsub ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    have hlo2 : x₀.val - ε / 2 < x :=
      lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hloc hcx)
    have hhi2 : x < x₀.val + ε / 2 :=
      lt_of_le_of_lt hxd (lt_of_lt_of_le hdhi (min_le_right _ _))
    constructor <;> linarith
  let F : ℚ → Closeds ℝ := fun q ↦
    ⟨Subtype.val '' ((fun p : HofmannLawsonSpace ↦ p.val.1) ''
        (K ∩ {p | (q : ℝ) ≤ p.val.2.val.val})),
      ((isClosed_proj_ge hKcomp q).isCompact.image continuous_subtypeVal).isClosed⟩
  let param₀ : HLParam := (⟨(c, d), Rat.cast_lt.1 hcd, hc0, hd1⟩, F)
  obtain ⟨a, ha⟩ := hlParam_surjective param₀
  let x : ℝ := hlDiagPt a
  have hx_mem : x ∈ Set.Icc (c : ℝ) (d : ℝ) := by
    have hmem := hlDiagPt_mem_interval a
    simp only [hlInterval, ha, param₀] at hmem
    exact hmem
  obtain ⟨hx01, hxV⟩ := hcd_sub x hx_mem.1 hx_mem.2
  let x' : Set.Icc (0 : ℝ) 1 := ⟨x, hx01⟩
  have hfib_ne : ∃ p ∈ K, p.val.1 = x' := interior_subset hxV
  obtain ⟨p, hpK, hpx, hpmax⟩ := exists_max_fibre_of_isCompact hKcomp hfib_ne
  have hF_iff : ∀ q : ℚ, x ∈ (F q).carrier ↔ (q : ℝ) ≤ p.val.2.val.val := fun q ↦ by
    constructor
    · rintro ⟨_, ⟨p₁, ⟨hp₁K, hqle⟩, rfl⟩, hp₁x⟩
      have hEq : p₁.val.1 = x' := Subtype.ext hp₁x
      exact le_trans hqle (hpmax p₁ hp₁K hEq)
    · intro hle
      exact ⟨x', ⟨p, ⟨hpK, hle⟩, hpx⟩, rfl⟩
  have hrat_iff : (∃ q : ℚ, (q : ℝ) = p.val.2.val.val) ↔ IsRatVal F x := by
    constructor
    · rintro ⟨q, hq⟩
      refine ⟨q, (hF_iff q).2 (le_of_eq hq), fun r hqr hmem ↦ ?_⟩
      have hle : (r : ℝ) ≤ p.val.2.val.val := (hF_iff r).1 hmem
      rw [← hq] at hle
      exact not_lt_of_ge hle (Rat.cast_lt.2 hqr)
    · rintro ⟨q, hqF, hqmax⟩
      refine ⟨q, le_antisymm ((hF_iff q).1 hqF) ?_⟩
      by_contra hlt
      push Not at hlt
      obtain ⟨r, hqr, hrp⟩ := exists_rat_btwn hlt
      exact hqmax r (Rat.cast_lt.1 hqr) ((hF_iff r).2 (le_of_lt hrp))
  have hdiag : x ∈ hofmannLawsonDiagSet ↔ ¬ IsRatVal F x := by
    have := hlDiagPt_mem_hlDiagA_iff a
    simpa only [x, ha, param₀] using this
  have hprop : x ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = p.val.2.val.val := by
    have := p.prop
    rwa [hpx] at this
  exact iff_not_self (hrat_iff.symm.trans (hprop.symm.trans hdiag))

private theorem not_sigma : ¬SigmaCompactSpace X := by
  intro _
  have hc : Continuous π := continuous_fst.comp isEmbedding_val.continuous
  have ho (n : ℕ) : IsClosed (π '' compactCovering X n) :=
    ((isCompact_compactCovering X n).image hc).isClosed
  have he : (⋃ n, π '' compactCovering X n) = univ := by
    rw [← image_iUnion, iUnion_compactCovering, image_univ, onto.range_eq]
  obtain ⟨n,hn⟩ := nonempty_interior_of_iUnion_of_closed ho he
  exact small_projection (isCompact_compactCovering X n) hn

private theorem not_weak : ¬WeaklyLocallyCompactSpace X := by
  intro _
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨K,hk,hn⟩ := exists_compact_mem_nhds x
  obtain ⟨U,hs,ho,hx⟩ := mem_nhds_iff.mp hn
  exact small_projection hk ⟨π x,(projection_open _ ho).subset_interior_iff.mpr
    (image_mono hs) (mem_image_of_mem _ hx)⟩

private abbrev F := WithTopology ℝ ⊤
private abbrev Arcs := ClosedExtension X × F

private theorem large : ¬CardinalityLessThanContinuum F := by
  unfold CardinalityLessThanContinuum
  rw [Cardinal.mk_congr (WithTopology.equiv ℝ ⊤),Cardinal.mk_real]
  exact lt_irrefl _

local instance : HasGenericPoint (ClosedExtension X) := ClosedExtension.hasGenericPoint
local instance : LocallyPathConnectedSpace (ClosedExtension X) :=
  HasGenericPoint.locally_path_connected
local instance : ContractibleSpace (ClosedExtension X) := HasGenericPoint.contractible

local instance : CoreCompactSpace F := by
  have : BSpace F := bSpace_of_alexandrovDiscrete
  have : CSpace F := cSpace_of_bSpace
  have : LocallyCompactSpace F := locallyCompactSpace_of_cSpace
  exact coreCompactSpace_of_locallyCompactSpace

local instance : InjectivelyPathConnectedSpace Arcs :=
  injectivelyPathConnectedSpace_prod_indiscrete_of_not_small large

local instance : LocallyInjectivelyPathConnectedSpace Arcs :=
  locallyInjectivelyPathConnectedSpace_prod_indiscrete_of_not_small large

private theorem arcs_bad : ¬WeaklyLocallyCompactSpace Arcs :=
  fun h ↦ not_weak (ClosedExtension.weaklyLocallyCompactSpace_iff.mp
    (weaklyLocallyCompactSpace_prod_iff.mp h).1)

/-- TBE-OP-10745. Lindelöf and core compact without σ-compactness. -/
public theorem op10745 : Curated100Frontier10745 :=
  ⟨X,inferInstance,inferInstance,inferInstance,not_sigma⟩

/-- TBE-OP-10746. The same example is second countable. -/
public theorem op10746 : Curated100Frontier10746 :=
  ⟨X,inferInstance,inferInstance,inferInstance,not_sigma⟩

/-- TBE-OP-10837. The same example is hereditarily Lindelöf. -/
public theorem op10837 : Curated100Frontier10837 :=
  ⟨X,inferInstance,inferInstance,inferInstance,not_sigma⟩

/-- TBE-OP-10931. The extra indiscrete coordinate allows injective paths. -/
public theorem op10931 : Curated100Frontier10931 :=
  ⟨Arcs,inferInstance,inferInstance,inferInstance,arcs_bad⟩

/-- TBE-OP-10970. Local arc connectedness without local compactness. -/
public theorem op10970 : Curated100Frontier10970 :=
  ⟨Arcs,inferInstance,inferInstance,inferInstance,fun _ ↦ arcs_bad inferInstance⟩

/-- TBE-OP-10971. The same space fails even weak local compactness. -/
public theorem op10971 : Curated100Frontier10971 :=
  ⟨Arcs,inferInstance,inferInstance,inferInstance,arcs_bad⟩


/-! ### Directed systems of finite markers -/

noncomputable section

/-- The nth bit of the basis code of x is the parity of length. -/
private abbrev Label := X × ℕ
private theorem basis_exists : ∃ B : ℕ → Set X, IsTopologicalBasis (range B) := by
  let B := countableBasis X
  have h : B.Nonempty := by
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    obtain ⟨U,hu,-⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open (mem_univ x)
      isOpen_univ
    exact ⟨U,hu⟩
  obtain ⟨f,hf⟩ := (countable_countableBasis X).exists_eq_range h
  exact ⟨f,hf ▸ isBasis_countableBasis X⟩

private def basis := basis_exists.choose

private theorem basis_good : IsTopologicalBasis (range basis) := basis_exists.choose_spec

open scoped Classical in
private def height (b : Label) : ℕ := 2 * b.2 + if b.1 ∈ basis b.2 then 1 else 0

private inductive Mark where
  | stem (b : Label) (k : Fin (height b + 1))
  | fork (s : Set Label) (hf : s.Finite) (hm : ¬s.Subsingleton)

namespace Mark

private def supp : Mark → Set Label
  | stem b _ => {b}
  | fork s _ _ => s

private def level : Mark → ℕ
  | stem _ k => k.val
  | fork _ _ _ => 0

private theorem finite (m : Mark) : m.supp.Finite := by
  cases m with
  | stem => exact finite_singleton _
  | fork _ h _ => exact h

private theorem nonempty (m : Mark) : m.supp.Nonempty := by
  cases m with
  | stem => exact singleton_nonempty _
  | fork s _ h => exact Set.not_subsingleton_iff.mp h |>.nonempty

private def below (m n : Mark) := n.supp ⊆ m.supp ∧ (m.supp.Subsingleton → n.level ≤ m.level)

private theorem refl (m : Mark) : m.below m := ⟨subset_rfl,fun _ ↦ le_rfl⟩

private theorem trans {m n r : Mark} (h : m.below n) (k : n.below r) : m.below r :=
  ⟨k.1.trans h.1, fun hs ↦ (k.2 (hs.anti h.1)).trans (h.2 hs)⟩

private theorem antisymm {m n : Mark} (h : m.below n) (k : n.below m) : m = n := by
  have he := Subset.antisymm k.1 h.1
  cases m with
  | stem b i =>
    cases n with
    | stem c j =>
      obtain rfl := singleton_eq_singleton_iff.mp he
      exact congrArg _ (Fin.ext (le_antisymm (k.2 (subsingleton_singleton))
        (h.2 subsingleton_singleton)))
    | fork s _ hs => exact (hs (subsingleton_singleton.anti h.1)).elim
  | fork s _ hs =>
    cases n with
    | stem => exact (hs (subsingleton_singleton.anti k.1)).elim
    | fork t _ _ =>
      change s = t at he
      subst t
      rfl

private def tip (b : Label) : Mark := stem b 0

private theorem tip_iff {m : Mark} {b : Label} : m.below (tip b) ↔ b ∈ m.supp :=
  ⟨fun h ↦ h.1 (mem_singleton _),fun h ↦ ⟨singleton_subset_iff.mpr h,fun _ ↦ Nat.zero_le _⟩⟩

private theorem lower (m n : Mark) : ∃ r : Mark, r.below m ∧ r.below n := by
  by_cases h : (m.supp ∪ n.supp).Subsingleton
  · obtain ⟨b,hb⟩ := m.nonempty
    have all (r : Mark) (hr : r.supp ⊆ m.supp ∪ n.supp) :
        (stem b (Fin.last _)).below r := by
      have he : r.supp ⊆ {b} := fun _ hx ↦ h (hr hx) (Or.inl hb)
      refine ⟨he,fun _ ↦ ?_⟩
      cases r with
      | stem c j =>
        obtain rfl : c = b := he (mem_singleton _)
        exact Nat.le_of_lt_succ j.isLt
      | fork => exact Nat.zero_le _
    exact ⟨_,all _ subset_union_left,all _ subset_union_right⟩
  · exact ⟨fork _ (m.finite.union n.finite) h,⟨subset_union_left,fun he ↦ (h he).elim⟩,
      ⟨subset_union_right,fun he ↦ (h he).elim⟩⟩

end Mark

private inductive Space where
  | old (x : X)
  | mark (m : Mark)

open Space

private def traceSet : Space → Set X
  | old x => {x}
  | mark m => Prod.fst '' m.supp

private theorem finite_trace (p : Space) : (traceSet p).Finite := by
  cases p with
  | old => exact finite_singleton _
  | mark m => exact m.finite.image _

private instance : TopologicalSpace Space where
  IsOpen S := IsOpen (old ⁻¹' S) ∧ ∀ m, mark m ∈ S →
    traceSet (mark m) ⊆ old ⁻¹' S ∧ ∀ n, m.below n → mark n ∈ S
  isOpen_univ := ⟨isOpen_univ,fun _ _ ↦ ⟨subset_univ _,fun _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ ha hb := ⟨ha.1.inter hb.1,fun m hm ↦
    ⟨subset_inter (ha.2 m hm.1).1 (hb.2 m hm.2).1,
      fun n hn ↦ ⟨(ha.2 m hm.1).2 n hn,(hb.2 m hm.2).2 n hn⟩⟩⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    intro m hm
    obtain ⟨U,hu,hm'⟩ := mem_sUnion.mp hm
    obtain ⟨hs,hk⟩ := (h U hu).2 m hm'
    exact ⟨fun _ hx ↦ subset_sUnion_of_mem hu (hs hx),
      fun n hn ↦ subset_sUnion_of_mem hu (hk n hn)⟩


private def rises : Space → Mark → Prop
  | old _, _ => False
  | mark m, n => m.below n

private def patch (p : Space) (U : Set X) : Set Space :=
  {q | match q with
       | old x => x ∈ U
       | mark n => rises p n}

private theorem open_patch (p : Space) {U : Set X} (ho : IsOpen U) (h : traceSet p ⊆ U) :
    IsOpen (patch p U) := by
  refine ⟨ho,fun m hm ↦ ?_⟩
  cases p with
  | old => exact False.elim hm
  | mark b =>
    change b.below m at hm
    exact ⟨Subset.trans (image_mono hm.1) h, fun _ hk ↦ Mark.trans hm hk⟩

private theorem mem_patch (p : Space) {U : Set X} (h : traceSet p ⊆ U) :
    p ∈ patch p U := by
  cases p with
  | old => exact h (mem_singleton _)
  | mark m => exact m.refl

private theorem above {p : Space} {S : Set Space} (ho : IsOpen S) (hp : p ∈ S) :
    traceSet p ⊆ old ⁻¹' S ∧ ∀ n, rises p n → mark n ∈ S := by
  cases p with
  | old => exact ⟨singleton_subset_iff.mpr hp,fun _ h ↦ False.elim h⟩
  | mark m => exact ho.2 m hp

private instance : CoreCompactSpace Space where
  exists_wayBelowOpen S ho p hp := by
    classical
    let U := old ⁻¹' S
    have hu : IsOpen U := ho.1
    have hs := (above ho hp).1
    have pick (x : X) : ∃ B : Set X, IsOpen B ∧
        (x ∈ traceSet p → x ∈ B ∧ WayBelowOpen B U) := by
      by_cases h : x ∈ traceSet p
      · obtain ⟨B,hb,hx,hw⟩ := CoreCompactSpace.exists_wayBelowOpen U hu x (hs h)
        exact ⟨B,hb,fun _ ↦ ⟨hx,hw⟩⟩
      exact ⟨∅,isOpen_empty,fun hx ↦ (h hx).elim⟩
    choose B hb hw using pick
    let F := (finite_trace p).toFinset
    let V := ⋃ x ∈ F, B x
    have hV : IsOpen V := isOpen_biUnion fun x _ ↦ hb x
    have htr : traceSet p ⊆ V := fun x hx ↦
      mem_iUnion₂.mpr ⟨x,(finite_trace p).mem_toFinset.mpr hx,(hw x hx).1⟩
    have hv : WayBelowOpen V U :=
      WayBelowOpen.mono subset_rfl
        (wayBelowOpen_biUnion (s := F) (U := fun _ ↦ U)
          fun x h ↦ (hw x ((finite_trace p).mem_toFinset.mp h)).2)
        (iUnion₂_subset fun _ _ ↦ subset_rfl)
    refine ⟨patch p V,open_patch p hV htr,mem_patch p htr,?_,?_⟩
    · rintro (x|n) hx
      · exact hv.1 hx
      · exact (above ho hp).2 n hx
    intro C hc hcov
    obtain ⟨A,ha,hpa⟩ := mem_sUnion.mp (hcov hp)
    have hcov' : U ⊆ ⋃₀ (preimage old '' C) := by
      intro x hx
      obtain ⟨W,hW,hx'⟩ := mem_sUnion.mp (hcov hx)
      exact mem_sUnion.mpr ⟨_,⟨W,hW,rfl⟩,hx'⟩
    obtain ⟨D,hd,hf,hs'⟩ := hv.2 _ (by rintro _ ⟨W,hW,rfl⟩; exact (hc W hW).1) hcov'
    obtain ⟨E,he,hfe,rfl⟩ := hf.exists_subset_finite_image_eq hd
    refine ⟨insert A E,insert_subset ha he,hfe.insert _,?_⟩
    rintro (x|m) hx
    · obtain ⟨_,⟨W,hW,rfl⟩,hx'⟩ := mem_sUnion.mp (hs' hx)
      exact mem_sUnion.mpr ⟨W,mem_insert_of_mem _ hW,hx'⟩
    · exact mem_sUnion.mpr ⟨A,mem_insert _ _,(above (hc A ha) hpa).2 _ hx⟩

private theorem mark_le {m n : Mark} : SpecLE (mark m) (mark n) ↔ m.below n := by
  rw [specLE_iff_forall_isOpen]
  exact ⟨fun h ↦ h _ (open_patch (mark m) isOpen_univ (subset_univ _)) m.refl,
    fun h _ ho hm ↦ (ho.2 _ hm).2 _ h⟩

private theorem old_le {x y : X} : SpecLE (old x) (old y) ↔ SpecLE x y := by
  rw [specLE_iff_forall_isOpen,specLE_iff_forall_isOpen]
  exact ⟨fun h U ho hx ↦ h _ (open_patch (old x) ho (singleton_subset_iff.mpr hx)) hx,
    fun h _ ho hx ↦ h _ ho.1 hx⟩

private theorem tip_le {b : Label} {x : X} :
    SpecLE (mark (Mark.tip b)) (old x) ↔ SpecLE b.1 x := by
  rw [specLE_iff_forall_isOpen,specLE_iff_forall_isOpen]
  constructor
  · intro h U ho hb
    exact h _ (open_patch (mark (Mark.tip b)) ho
      (by simpa [traceSet, Mark.tip, Mark.supp] using hb)) (Mark.refl _)
  · intro h U ho hb
    exact h _ ho.1 ((ho.2 _ hb).1 (mem_image_of_mem _ (mem_singleton b)))

private instance : UltraconnectedSpace Space where
  closure_inter_closure_nonempty x y := by
    have below (z : Space) : ∃ m : Mark, SpecLE (mark m) z := by
      cases z with
      | old x => exact ⟨Mark.tip (x,0),tip_le.mpr (specLE_refl _)⟩
      | mark m => exact ⟨m,specLE_refl _⟩
    obtain ⟨m,hm⟩ := below x
    obtain ⟨n,hn⟩ := below y
    obtain ⟨r,hr,hr'⟩ := Mark.lower m n
    exact ⟨mark r,(mark_le.mpr hr).trans hm,(mark_le.mpr hr').trans hn⟩


private instance : NormalSpace Space where
  normal S T hs ht hd := by
    rcases S.eq_empty_or_nonempty with rfl | ⟨x,hx⟩
    · exact ⟨∅,univ,isOpen_empty,isOpen_univ,subset_rfl,subset_univ _,(disjoint_empty _).symm⟩
    rcases T.eq_empty_or_nonempty with rfl | ⟨y,hy⟩
    · exact ⟨univ,∅,isOpen_univ,isOpen_empty,subset_univ _,subset_rfl,disjoint_empty _⟩
    obtain ⟨z,hz,hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
    exact (disjoint_left.mp hd (closure_minimal (singleton_subset_iff.mpr hx) hs hz)
      (closure_minimal (singleton_subset_iff.mpr hy) ht hz')).elim

private theorem open_box {U : Set X} (hu : IsOpen U) :
    IsOpen {p : Space | traceSet p ⊆ U} := by
  constructor
  · simpa [preimage,traceSet] using hu
  intro m hm
  refine ⟨fun x hx ↦ singleton_subset_iff.mpr (hm hx),fun n hn ↦ ?_⟩
  exact Subset.trans (image_mono hn.1) hm

private theorem compact_trace {K : Set Space} (hk : IsCompact K) :
    IsCompact (⋃ p ∈ K, traceSet p) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  let B := fun s : Finset ι ↦ {p : Space | traceSet p ⊆ ⋃ i ∈ s, U i}
  have hb : K ⊆ ⋃ s, B s := by
    intro p hp
    obtain ⟨s,hs⟩ := (finite_trace p).isCompact.elim_finite_subcover U ho
      ((subset_biUnion_of_mem hp).trans hcov)
    exact mem_iUnion.mpr ⟨s,hs⟩
  obtain ⟨F,hf⟩ := hk.elim_finite_subcover B
    (fun _ ↦ open_box (isOpen_biUnion fun i _ ↦ ho i)) hb
  refine ⟨F.biUnion id,fun x hx ↦ ?_⟩
  obtain ⟨p,hp,hx'⟩ := mem_iUnion₂.mp hx
  obtain ⟨s,hs,hps⟩ := mem_iUnion₂.mp (hf hp)
  obtain ⟨i,hi,hxi⟩ := mem_iUnion₂.mp (hps hx')
  exact mem_iUnion₂.mpr ⟨i,Finset.mem_biUnion.mpr ⟨s,hs,hi⟩,hxi⟩

private theorem space_bad : ¬WeaklyLocallyCompactSpace Space := by
  intro _
  apply not_weak
  constructor
  intro x
  obtain ⟨K,hc,hn⟩ := exists_compact_mem_nhds (old x)
  obtain ⟨U,hu,ho,hx⟩ := mem_nhds_iff.mp hn
  exact ⟨_,compact_trace hc, Filter.mem_of_superset (ho.1.mem_nhds hx)
    (fun y hy ↦ mem_iUnion₂.mpr ⟨old y,hu hy,mem_singleton y⟩)⟩

/-- TBE-OP-10575. The finite markers make all nonempty closed sets intersect. -/
public theorem op10575 : Curated100Frontier10575 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩

/-- TBE-OP-10748. Every pair of points has a common specialization. -/
public theorem op10748 : Curated100Frontier10748 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩


/-! ### Rigidity -/

private def marked (p : Space) : Prop :=
  ∃ U : Set Space, IsOpen U ∧ p ∈ U ∧ ∀ q ∈ U, SpecLE q p → q = p

private theorem marked_mark (m : Mark) : marked (mark m) := by
  refine ⟨_,open_patch (mark m) isOpen_univ (subset_univ _),m.refl,?_⟩
  rintro (x|n) hn h
  · have h' := specLE_iff_forall_isOpen.mp h _
      (open_patch (old x) isOpen_univ (subset_univ _)) trivial
    exact False.elim h'
  exact congrArg mark (Mark.antisymm (mark_le.mp h) hn)

private theorem unmarked (x : X) : ¬marked (old x) := by
  rintro ⟨U,ho,hx,h⟩
  obtain ⟨W,hw,he⟩ := isOpen_induced_iff.mp ho.1
  have hx' : x.val ∈ W := show x ∈ HofmannLawsonSpace.val ⁻¹' W from he.symm ▸ hx
  obtain ⟨V,O,-,ho',hxv,hxo,hs⟩ := isOpen_prod_iff.mp hw _ _ hx'
  obtain ⟨a,ha,rfl⟩ := LowerOpenUnit.isOpen_iff.mp ho'
  obtain ⟨y,hy,hy',hp⟩ := exists_matching_lowerOpenUnit x.val.1.val
    x.val.2.val.property.1.le hxo ha.2
  let z : X := ⟨(x.val.1,y),hp⟩
  have hz : z ∈ old ⁻¹' U := he ▸ (show z ∈ HofmannLawsonSpace.val ⁻¹' W from hs ⟨hxv,hy'⟩)
  have hz' : SpecLE z x := specLE_iff.mpr ⟨rfl,hy.le⟩
  have heq : z = x := old.inj (h _ hz (old_le.mpr hz'))
  exact hy.ne (congrArg (fun w : X ↦ w.val.2.val.val) heq.symm)

private theorem move_marked (e : Space ≃ₜ Space) {p : Space} (hp : marked p) :
    marked (e p) := by
  obtain ⟨U,hu,hp,h⟩ := hp
  refine ⟨_,hu.preimage e.symm.continuous,by simpa using hp,fun q hq h' ↦ ?_⟩
  have hl := h'.map e.symm.continuous
  rw [e.symm_apply_apply] at hl
  exact e.symm.injective (by simpa using h _ hq hl)

private theorem move_old (e : Space ≃ₜ Space) (x : X) : ∃ y : X, e (old x) = old y := by
  cases h : e (old x) with
  | old y => exact ⟨y,rfl⟩
  | mark m =>
    have hm := move_marked e.symm (marked_mark m)
    rw [← h,e.symm_apply_apply] at hm
    exact (unmarked x hm).elim

private theorem move_mark (e : Space ≃ₜ Space) (m : Mark) :
    ∃ n : Mark, e (mark m) = mark n := by
  have hm := move_marked e (marked_mark m)
  cases h : e (mark m) with
  | mark n => exact ⟨n,rfl⟩
  | old y => exact (unmarked y (h ▸ hm)).elim

private theorem action (e : Space ≃ₜ Space) :
    ∃ g : Mark ≃ Mark, (∀ m, e (mark m) = mark (g m)) ∧
      ∀ m n, (g m).below (g n) ↔ m.below n := by
  choose f hf using move_mark e
  choose r hr using move_mark e.symm
  have hl : Function.LeftInverse r f := fun m ↦ mark.inj <| by rw [← hr,← hf,e.symm_apply_apply]
  have hri : Function.RightInverse r f := fun m ↦ mark.inj <| by rw [← hf,← hr,e.apply_symm_apply]
  refine ⟨⟨f,r,hl,hri⟩,hf,fun m n ↦ ?_⟩
  change (f m).below (f n) ↔ _
  rw [← mark_le,← mark_le,← hf,← hf]
  exact ⟨fun h ↦ by simpa using h.map e.symm.continuous,fun h ↦ h.map e.continuous⟩

namespace Mark

private theorem tip_character (m : Mark) :
    (∀ q, m.below q → q = m) ↔ ∃ b, m = tip b := by
  constructor
  · intro h
    obtain ⟨b,hb⟩ := m.nonempty
    exact ⟨b,(h _ (tip_iff.mpr hb)).symm⟩
  rintro ⟨b,rfl⟩ q h
  apply antisymm _ h
  obtain ⟨c,hc⟩ := q.nonempty
  obtain rfl : c = b := h.1 hc
  exact tip_iff.mpr hc

private theorem iso_tip {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) (b : Label) :
    ∃ c : Label, g (tip b) = tip c := by
  apply (tip_character _).mp
  intro q hq
  obtain ⟨m,rfl⟩ := g.surjective q
  exact congrArg g ((tip_character _).mpr ⟨b,rfl⟩ m ((hg _ _).mp hq))

private theorem same_branch {m : Mark} {b : Label} :
    m.supp = {b} ↔ ∃ j, m = stem b j := by
  constructor
  · intro h
    cases m with
    | stem c j =>
      obtain rfl : c = b := singleton_eq_singleton_iff.mp h
      exact ⟨j,rfl⟩
    | fork s hf hs =>
      change s = {b} at h
      exact (hs (h.symm ▸ subsingleton_singleton)).elim
  rintro ⟨j,rfl⟩
  rfl

private theorem stem_inj {b : Label} : Function.Injective (stem b) := by
  intro i j h
  exact Fin.ext (congrArg level h)

private theorem carry_axis {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) {b c : Label}
    (h : g (tip b) = tip c) (i : Fin (height b + 1)) :
    ∃ j, g (stem b i) = stem c j := by
  apply same_branch.mp
  ext d
  rw [← tip_iff]
  obtain ⟨m,hm⟩ := g.surjective (tip d)
  obtain ⟨a,rfl⟩ := (tip_character m).mp (by
    intro q hq
    apply g.injective
    apply (tip_character _).mpr ⟨d,hm⟩
    exact (hg _ _).mpr hq)
  rw [← hm,hg,tip_iff]
  change a ∈ ({b} : Set Label) ↔ d ∈ ({c} : Set Label)
  constructor
  · rintro (rfl : a = b)
    exact singleton_eq_singleton_iff.mp (congrArg supp (hm.symm.trans h))
  intro hd
  have he := g.injective (hm.trans ((congrArg tip (show d = c from hd)).trans h.symm))
  exact singleton_eq_singleton_iff.mp (congrArg supp he)


private theorem inverse_order {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) (m n) :
    (g.symm m).below (g.symm n) ↔ m.below n := by
  rw [← hg]
  simp

private theorem same_height {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) {b c : Label}
    (h : g (tip b) = tip c) : height b = height c := by
  choose f hf using carry_axis hg h
  choose r hr using carry_axis (inverse_order hg) (g.symm_apply_eq.mpr h.symm)
  have hi : Function.Injective f := fun i j e ↦ stem_inj (g.injective
    ((hf i).trans ((congrArg _ e).trans (hf j).symm)))
  have hj : Function.Injective r := fun i j e ↦ stem_inj (g.symm.injective
    ((hr i).trans ((congrArg _ e).trans (hr j).symm)))
  simpa using le_antisymm (Fintype.card_le_of_injective f hi) (Fintype.card_le_of_injective r hj)

private theorem stem_increases {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) {b : Label}
    (h : g (tip b) = tip b) (i : Fin (height b + 1)) :
    (g (stem b i)).below (stem b i) := by
  choose f hf using carry_axis hg h
  have hm : StrictMono f := by
    intro a c hlt
    have hle : (g (stem b c)).below (g (stem b a)) :=
      (hg _ _).mpr ⟨subset_rfl,fun _ ↦ hlt.le⟩
    rw [hf,hf] at hle
    refine lt_of_le_of_ne (hle.2 subsingleton_singleton) fun he ↦ hlt.ne ?_
    exact stem_inj (g.injective ((hf a).trans ((congrArg _ he).trans (hf c).symm)))
  rw [hf]
  exact ⟨subset_rfl,fun _ ↦ hm.le_apply⟩

private theorem rigid {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) (ht : ∀ b, g (tip b) = tip b)
    (m : Mark) : g m = m := by
  have hs : (g m).supp = m.supp := by
    ext b
    rw [← tip_iff, ← tip_iff, ← ht b, hg, ht]
  cases m with
  | stem b j =>
    apply antisymm (stem_increases hg (ht b) j)
    rw [← inverse_order hg, g.symm_apply_apply]
    exact stem_increases (inverse_order hg) (g.symm_apply_eq.mpr (ht b).symm) j
  | fork s hf h =>
    exact antisymm ⟨hs.ge,fun hh ↦ (h (hh.anti hs.ge)).elim⟩ ⟨hs.le,fun hh ↦ (h hh).elim⟩

end Mark

private theorem code_eq {b c : Label} (h : height b = height c) :
    b.2 = c.2 ∧ (b.1 ∈ basis b.2 ↔ c.1 ∈ basis c.2) := by
  unfold height at h
  split_ifs at h <;> constructor <;> first | omega | tauto

private theorem xeq {x y : X} (h : SpecLE x y) (k : SpecLE y x) : x = y := by
  apply HofmannLawsonSpace.ext
  apply Prod.ext (specLE_iff.mp h).1
  exact LowerOpenUnit.ext (Subtype.ext (le_antisymm (specLE_iff.mp k).2 (specLE_iff.mp h).2))

private theorem tip_image (e : Space ≃ₜ Space) {b c : Label} {y : X}
    (ht : e (mark (Mark.tip b)) = mark (Mark.tip c)) (hy : e (old b.1) = old y) : c.1 = y := by
  have h := (tip_le.mpr (specLE_refl b.1)).map e.continuous
  rw [ht,hy] at h
  obtain ⟨x,hx⟩ := move_old e.symm c.1
  have k := (tip_le.mpr (specLE_refl c.1)).map e.symm.continuous
  rw [← ht,e.symm_apply_apply,hx] at k
  have hl := (old_le.mpr (tip_le.mp k)).map e.continuous
  rw [hy,← hx,e.apply_symm_apply] at hl
  exact xeq (tip_le.mp h) (old_le.mp hl)

private theorem by_basis {x y : X} (h : ∀ n, x ∈ basis n → y ∈ basis n) :
    SpecLE x y := by
  apply specLE_iff_forall_isOpen.mpr
  intro U hu hx
  obtain ⟨_,⟨n,rfl⟩,hn,hs⟩ := basis_good.exists_subset_of_mem_open hx hu
  exact hs (h n hn)

private instance : RigidSpace Space where
  out e := by
    obtain ⟨g,hg,ho⟩ := action e
    have old_fixed (x : X) : e (old x) = old x := by
      obtain ⟨y,hy⟩ := move_old e x
      have coded (n : ℕ) : x ∈ basis n ↔ y ∈ basis n := by
        obtain ⟨c,hc⟩ := Mark.iso_tip ho (x,n)
        have hy' := tip_image e ((hg _).trans (congrArg mark hc)) hy
        obtain ⟨he,hh⟩ := code_eq (Mark.same_height ho hc)
        rw [hy',← he] at hh
        exact hh
      exact hy.trans (congrArg old (xeq (by_basis fun n ↦ (coded n).mpr)
        (by_basis fun n ↦ (coded n).mp)))
    have tip_fixed (b : Label) : g (Mark.tip b) = Mark.tip b := by
      obtain ⟨c,hc⟩ := Mark.iso_tip ho b
      have h := tip_image e ((hg _).trans (congrArg mark hc)) (old_fixed b.1)
      exact hc.trans (congrArg _ (Prod.ext h (code_eq (Mark.same_height ho hc)).1.symm))
    ext p
    cases p with
    | old x => exact old_fixed x
    | mark m => exact (hg m).trans (congrArg mark (Mark.rigid ho tip_fixed m))

/-- TBE-OP-10972. The marker chains force rigidity. -/
public theorem op10972 : Curated100Frontier10972 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩

/-- TBE-OP-10974. The rigid space is not locally compact. -/
public theorem op10974 : Curated100Frontier10974 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,fun _ ↦ space_bad inferInstance⟩

/-- TBE-OP-11016. The same example is ultraconnected. -/
public theorem op11016 : Curated100Frontier11016 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩

end

end TopologyByExample.OpenProblems.Solutions.HofmannLawsonCovers

end _Consolidated_006

-- Source: HomogeneousCellularity.lean
section _Consolidated_007

/-!
# Resolutions of van Douwen's, Comfort's, van Mill's, and Arhangel'skii's cellularity problems

For every infinite cardinal `κ`, the space `RowSpace κ` constructed in
`TopologyByExample.Spaces.HomogeneousCellularity` is a compact Hausdorff, zero-dimensional,
homogeneous, strongly 2-homogeneous space of cellularity `κ` and weight `2^κ`
(`TopologyByExample.HomogeneousCellularity.exists_homogeneous_compact_cellularity`).

This resolves four ZFC open problems in `TopologyByExample.OpenProblems`:

* **`TBE-OP-0021`** (`VanDouwenHomogeneousCellularity`): **disproved** by
  `not_vanDouwenHomogeneousCellularity`, taking `κ = Order.succ 𝔠`.
* **`TBE-OP-0241`** (`ComfortCompactHomogeneousCellularityAboveContinuum`): **proved** by
  `comfortCompactHomogeneousCellularityAboveContinuum`, taking `κ = Order.succ 𝔠`.
* **`TBE-OP-0291`** (`VanMillHomogeneousCompactCellularityBound`): **disproved** by
  `not_vanMillHomogeneousCompactCellularityBound`, taking `κ = max ℵ₀ (Order.succ μ)` for any
  proposed bound `μ`.
* **`TBE-OP-1014`** (`PearlH32TwoHomogeneousCompactCellularityGtC`): **proved** by
  `pearlH32TwoHomogeneousCompactCellularityGtC`, taking `κ = Order.succ 𝔠` and using strong
  2-homogeneity of `RowSpace κ`.

The mathematical proof was originally written by GPT-6.3 Astra and formalized in Lean 4 by
Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and
is responsible for it.
-/

@[expose] public section

open Set TopologyByExample.HomogeneousCellularity TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity

/-- **Resolution of `TBE-OP-0021` (disproved in ZFC):**
van Douwen's conjecture that every compact Hausdorff homogeneous space has cellularity at most
`𝔠` is false in ZFC. -/
theorem not_vanDouwenHomogeneousCellularity :
    ¬ SetTheoreticFlagship.VanDouwenHomogeneousCellularity := by
  intro hvd
  let κ : Cardinal.{0} := Order.succ Cardinal.continuum.{0}
  have hκ : ℵ₀ ≤ κ :=
    (Cardinal.aleph0_le_continuum).trans (Order.le_succ _)
  obtain ⟨X, hT, hC, hT2, hHom, _, hcel, _⟩ := exists_homogeneous_compact_cellularity κ hκ
  have hle : topCellularity X ≤ Cardinal.continuum.{0} :=
    hvd X hC hT2 hHom
  rw [hcel] at hle
  exact not_lt_of_ge hle (Order.lt_succ Cardinal.continuum.{0})

/-- **Resolution of `TBE-OP-0241` (proved in ZFC):**
There exists a compact Hausdorff homogeneous space of cellularity strictly greater than `𝔠`. -/
theorem comfortCompactHomogeneousCellularityAboveContinuum :
    TopologicalGroups.ComfortCompactHomogeneousCellularityAboveContinuum := by
  let κ : Cardinal.{0} := Order.succ Cardinal.continuum.{0}
  have hκ : ℵ₀ ≤ κ :=
    (Cardinal.aleph0_le_continuum).trans (Order.le_succ _)
  obtain ⟨X, hT, hC, hT2, hHom, _, hcel, _⟩ := exists_homogeneous_compact_cellularity κ hκ
  exact ⟨X, hT, hC, hT2, hHom, hcel ▸ Order.lt_succ Cardinal.continuum.{0}⟩

/-- **Resolution of `TBE-OP-0291` (disproved in ZFC):**
There is no cardinal upper bound on the cellularity of compact Hausdorff homogeneous spaces. -/
theorem not_vanMillHomogeneousCompactCellularityBound :
    ¬ CompactaAndHomogeneity.VanMillHomogeneousCompactCellularityBound := by
  rintro ⟨μ, hμ⟩
  let κ : Cardinal.{0} := max ℵ₀ (Order.succ μ)
  have hκ : ℵ₀ ≤ κ := le_max_left _ _
  obtain ⟨X, hT, hC, hT2, hHom, _, hcel, _⟩ := exists_homogeneous_compact_cellularity κ hκ
  have hle : topCellularity X ≤ μ :=
    hμ X hC hT2 hHom
  rw [hcel] at hle
  exact not_lt_of_ge hle ((Order.lt_succ μ).trans_le (le_max_right _ _))

/-- **Resolution of `TBE-OP-1014` (proved in ZFC):**
There exists a strongly 2-homogeneous compact Hausdorff space of cellularity strictly greater
than `𝔠`. -/
theorem pearlH32TwoHomogeneousCompactCellularityGtC :
    PearlTopologyProceedings1.PearlH32TwoHomogeneousCompactCellularityGtC := by
  let κ : Cardinal.{0} := Order.succ Cardinal.continuum.{0}
  have hκ : ℵ₀ ≤ κ :=
    (Cardinal.aleph0_le_continuum).trans (Order.le_succ _)
  obtain ⟨X, hT, hC, hT2, _, h2Hom, hcel, _⟩ := exists_homogeneous_compact_cellularity κ hκ
  exact ⟨X, hT, hC, hT2, h2Hom, hcel ▸ Order.lt_succ Cardinal.continuum.{0}⟩

end TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity

end
end _Consolidated_007

-- Source: HomogeneousSquare.lean
section _Consolidated_008

/-!
# Countably compact homogeneous envelopes

We answer Comfort's Questions 1B.3, 1B.4(b) and 1B.6 in *Open Problems in
Topology* (1990), pp. 323–324. Every countably compact Tychonoff space Y is a
retract of a countably compact homogeneous Tychonoff space. Taking Y to be
Novák's space gives such a homogeneous space whose square fails pseudocompactness.

For context see W. W. Comfort and J. van Mill, *On the product of homogeneous
spaces*, Topology Appl. 21 (1985), 297–308. Their work on homogeneous envelopes
and products motivated this construction.

## The orbit

We label a free group G by a function f into Y and take the subspace of Y^G
consisting of the rows x ↦ f(gx). Left multiplication permutes the columns
and acts transitively on the rows. The initial generator for y has label y,
and its row agrees with the identity row away from the identity column.
Thus the assignment of these rows is a continuous section of evaluation.

## Adding limits

For every nonidentity δ we maintain the rule

    f(gδ) = f(δ)  or  f(g) = f(δ⁻¹).

Thus if one column is injective on a subsequence, every other column takes
only finitely many values there. Countable compactness of Y now supplies a
free ultrafilter along which all columns converge. We adjoin one generator
for each requested sequence of rows to realize such a limit row h.

To label a reduced word, read its last new letter and the old suffix x.
For a positive new letter use its chosen h(x). For a negative one use f(x).
This preserves the rule for old differences by taking limits. For new δ
either its last new letter survives in the product or the inverse of that
letter and its preceding prefix form a suffix of the multiplier. In both
cases the rule follows. New columns are constant across the old rows and
the new positive generator rows, so all requested limits hold there too.

We assign generators in advance at each countable ordinal. The largest
ordinal in a reduced word determines its stage. Every sequence of words
lies below a common countable ordinal and receives a limit row.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
open Filter Set Topology TopologicalSpace FreeGroup
namespace TopologyByExample.OpenProblems.Solutions.HomogeneousSquare

section Words

variable {A Y : Type} [DecidableEq A]

/-- In a product of two reduced words only the boundary cancels. -/
private theorem split_reduce (u v : List (A × Bool)) (hu : IsReduced u) (hv : IsReduced v) :
    ∃ a b c, u = a ++ invRev c ∧ v = c ++ b ∧ reduce (u ++ v) = a ++ b := by
  induction u with
  | nil => exact ⟨[], v, [], rfl, rfl, hv.reduce_eq⟩
  | cons x l ih =>
    obtain ⟨a, b, c, e, rfl, h⟩ := ih (hu.infix ⟨[x], [], by simp⟩)
    rw [List.cons_append, reduce.cons, h]
    cases a with
    | nil =>
      simp only [List.nil_append] at e ⊢
      subst l
      cases b with
      | nil => exact ⟨[x], [], c, rfl, rfl, rfl⟩
      | cons y b =>
        by_cases he : x.1 = y.1 ∧ x.2 = !y.2
        · refine ⟨[], b, c ++ [y], ?_, by simp, ite_eq_left he⟩
          rw [invRev_append, List.nil_append]
          exact congrArg (· :: invRev c) (Prod.ext he.1 he.2)
        · exact ⟨[x], y :: b, c, rfl, rfl, ite_eq_right he⟩
    | cons y a =>
      subst l
      have he : ¬(x.1 = y.1 ∧ x.2 = !y.2) := by
        intro hxy
        have h₂ := (isReduced_cons_cons.mp hu).1 hxy.1
        have heq := h₂.symm.trans hxy.2
        simp at heq
      exact ⟨x :: y :: a, b, c, rfl, rfl, ite_eq_right he⟩

private theorem split_mul (u v : FreeGroup A) :
    ∃ a b c, u.toWord = a ++ invRev c ∧ v.toWord = c ++ b ∧ (u * v).toWord = a ++ b := by
  rw [toWord_mul]
  exact split_reduce _ _ isReduced_toWord isReduced_toWord

section
omit [DecidableEq A]

variable (old : A → Prop)

/-- A word using only earlier generators. -/
private def Early (l : List (A × Bool)) := ∀ t ∈ l, old t.1

private theorem early_append {l r : List (A × Bool)} :
    Early old (l ++ r) ↔ Early old l ∧ Early old r := by
  simp only [Early, List.mem_append, or_imp, forall_and]

private theorem early_inv {l : List (A × Bool)} : Early old (invRev l) ↔ Early old l := by
  simp [Early, invRev, and_comm]

variable (f : FreeGroup A → Y) (H : A → FreeGroup A → Y)

open scoped Classical in
/-- Read the last new letter, interpreting the old suffix in the appropriate row. -/
private def read : List (A × Bool) → Y
  | [] => f 1
  | t :: l => if Early old l then
      if old t.1 then f (mk (t :: l))
      else if t.2 then H t.1 (mk l) else f (mk l)
    else read l

private theorem read_early {l : List (A × Bool)} (hl : Early old l) :
    read old f H l = f (mk l) := by
  cases l with
  | nil => rfl
  | cons t l =>
    have ht := hl t (by simp)
    have h : Early old l := fun z hz ↦ hl z (List.mem_cons_of_mem _ hz)
    simp only [read, ite_eq_left ht, ite_eq_left h]

private theorem read_suffix (a : List (A × Bool)) {b : List (A × Bool)} (hb : ¬Early old b) :
    read old f H (a ++ b) = read old f H b := by
  induction a with
  | nil => rfl
  | cons t a ih =>
    rw [List.cons_append, read, ite_eq_right (fun h ↦ hb ((early_append old).mp h).2)]
    exact ih

variable {old f H}

end
variable {old : A → Prop} {f : FreeGroup A → Y} {H : A → FreeGroup A → Y}
private theorem early_mk {l : List (A × Bool)} (hl : Early old l) :
    Early old (mk l).toWord :=
  fun t ht ↦ hl t (FreeGroup.reduce.red.sublist.subset ht)

private theorem early_mul {a b : FreeGroup A} (ha : Early old a.toWord)
    (hb : Early old b.toWord) : Early old (a * b).toWord :=
  fun t ht ↦ ((early_append old).mpr ⟨ha, hb⟩) t (toWord_mul_sublist a b |>.subset ht)

private theorem early_inv_word {a : FreeGroup A} (ha : Early old a.toWord) :
    Early old a⁻¹.toWord := by rwa [toWord_inv, early_inv]

private def extend (old : A → Prop) (f : FreeGroup A → Y) (H : A → FreeGroup A → Y)
    (g : FreeGroup A) : Y := read old f H g.toWord

private theorem extend_early {g : FreeGroup A} (hg : Early old g.toWord) :
    extend old f H g = f g := by
  rw [extend, read_early _ _ _ hg, mk_toWord]

/-- For a new difference either its last new letter survives, or the multiplier
ends in exactly the inverse suffix responsible for the cancellation. -/
private theorem extend_new {δ : FreeGroup A} (hδ : ¬Early old δ.toWord) (g : FreeGroup A) :
    extend old f H (g * δ) = extend old f H δ ∨ extend old f H g = extend old f H δ⁻¹ := by
  obtain ⟨a, b, c, hg, hd, hp⟩ := split_mul g δ
  unfold extend
  by_cases hb : Early old b
  · have hc : ¬Early old (invRev c) := by
      rw [hd, early_append] at hδ
      rw [early_inv]
      exact fun h ↦ hδ ⟨h, hb⟩
    right
    rw [hg, toWord_inv, hd, invRev_append, read_suffix _ _ _ _ hc, read_suffix _ _ _ _ hc]
  · left
    rw [hp, hd, read_suffix _ _ _ _ hb, read_suffix _ _ _ _ hb]

private theorem extend_left {g z : FreeGroup A} (hg : Early old g.toWord)
    (hz : ¬Early old z.toWord) : extend old f H (g * z) = extend old f H z := by
  obtain ⟨a, b, c, hg', hd, hp⟩ := split_mul g z
  rw [hg', early_append, early_inv] at hg
  have hb : ¬ Early old b := by
    rw [hd, early_append] at hz
    exact fun h ↦ hz ⟨hg.2, h⟩
  rw [extend, extend, hp, hd, read_suffix _ _ _ _ hb, read_suffix _ _ _ _ hb]

private theorem extend_gen_new {z : FreeGroup A} (hz : ¬Early old z.toWord)
    (s : A) : extend old f H (of s * z) = extend old f H z := by
  rw [extend, extend, of, toWord_mk_mul_eq]
  cases hl : z.toWord with
  | nil => exact (hz (hl ▸ by simp [Early])).elim
  | cons t l =>
    rw [hl] at hz
    by_cases he : t = (s, false)
    · subst t
      have hs : Early old l → ¬old s := fun h ho ↦ hz (by simpa [Early, ho] using h)
      simp only [List.head?_cons, Bool.not_true, ite_true, List.tail_cons]
      by_cases h : Early old l
      · rw [read_early _ _ _ h, read, ite_eq_left h, ite_eq_right (hs h)]
        rfl
      · rw [read, ite_eq_right h]
    · simp only [List.head?_cons, Bool.not_true, Option.some.injEq, ite_eq_right he]
      rw [read, ite_eq_right hz]

private theorem extend_gen_old {s : A} (hs : ¬old s) {z : FreeGroup A} (hz : Early old z.toWord) :
    extend old f H (of s * z) = H s z := by
  have hne : z.toWord.head? ≠ some (s, false) :=
    fun h ↦ hs (hz _ (List.mem_of_mem_head? h))
  rw [extend, of, toWord_mk_mul_eq, Bool.not_true, ite_eq_right hne, read, ite_eq_left hz,
    ite_eq_right hs, mk_toWord]
  rfl

omit [DecidableEq A] in
private theorem split_last {a : List (A × Bool)} (ha : ¬Early old a) :
    ∃ u t v, a = u ++ t :: v ∧ ¬old t.1 ∧ Early old v := by
  induction a with
  | nil => exact (ha (by simp [Early])).elim
  | cons x l ih =>
    by_cases h : Early old l
    · exact ⟨[], x, l, rfl, fun ho ↦ ha (by simpa [Early, ho] using h), h⟩
    obtain ⟨u, t, v, heq, ht, hv⟩ := ih h
    exact ⟨x :: u, t, v, by rw [heq, List.cons_append], ht, hv⟩

omit [DecidableEq A] in
private theorem read_last (u : List (A × Bool)) {t : A × Bool} (ht : ¬old t.1)
    {v : List (A × Bool)} (hv : Early old v) :
    read old f H (u ++ t :: v) = (if t.2 then H t.1 else f) (mk v) := by
  have h : ¬Early old (t :: v) := fun h' ↦ ht (h' t (by simp))
  rw [read_suffix _ _ _ _ h, read, ite_eq_left hv, ite_eq_right ht]
  split <;> rfl

/-- For an old difference and a new multiplier, both values come from one
of the chosen rows, at two old arguments differing by the same element. -/
private theorem extend_right {δ g : FreeGroup A} (hδ : Early old δ.toWord)
    (hg : ¬Early old g.toWord) :
    ∃ t : A × Bool, ¬old t.1 ∧ ∃ x : FreeGroup A, Early old x.toWord ∧
      extend old f H g = (if t.2 then H t.1 else f) x ∧
      extend old f H (g * δ) = (if t.2 then H t.1 else f) (x * δ) := by
  obtain ⟨a, b, c, h₁, h₂, h₃⟩ := split_mul g δ
  rw [h₂, early_append] at hδ
  have hc := (early_inv old).mpr hδ.1
  rw [h₁, early_append] at hg
  obtain ⟨u, t, v, rfl, ht, hv⟩ := split_last (fun h ↦ hg ⟨h, hc⟩)
  have hv' := (early_append old).mpr ⟨hv, hc⟩
  refine ⟨t, ht, mk (v ++ invRev c), early_mk hv', ?_, ?_⟩
  · rw [extend, h₁, List.append_assoc, List.cons_append, read_last _ ht hv']
  · have he : mk (v ++ invRev c) * δ = mk (v ++ b) := by
      have hd : δ = mk (c ++ b) := by rw [← h₂, mk_toWord]
      rw [hd, ← mul_mk, ← mul_mk, ← mul_mk, ← inv_mk, mul_assoc, inv_mul_cancel_left]
    rw [extend, h₃, List.append_assoc, List.cons_append, he,
      read_last _ ht ((early_append old).mpr ⟨hv, hδ.2⟩)]

end Words

private theorem finite_limit {Y : Type} [TopologicalSpace Y] (p : Ultrafilter ℕ)
    (a : ℕ → Y) {E : Set Y} (hE : E.Finite) (ha : ∀ᶠ n in p, a n ∈ E) :
    ∃ y, Tendsto a p (𝓝 y) := by
  obtain ⟨y, _, hy⟩ := hE.isCompact.ultrafilter_le_nhds' (p.map a) ha
  exact ⟨y, hy⟩

/-- If two distinct columns cannot simultaneously avoid a fixed finite set, there
is a free ultrafilter along which all the columns have limits. -/
private theorem row_limits {Y G : Type} [TopologicalSpace Y] [CountablyCompactSpace Y] [Group G]
    (f : G → Y) (v : ℕ → G)
    (hv : ∀ x y : G, x ≠ y → ∃ E : Set Y, E.Finite ∧
      ∀ n : ℕ, f (v n * x) ∈ E ∨ f (v n * y) ∈ E) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧
      ∀ x, ∃ y, Tendsto (fun n ↦ f (v n * x)) p (𝓝 y) := by
  classical
  let a : G → ℕ → Y := fun x n ↦ f (v n * x)
  by_cases h : ∀ x, (range (a x)).Finite
  · obtain ⟨p, hp⟩ := exists_ultrafilter_iff.mpr (inferInstance : (atTop : Filter ℕ).NeBot)
    exact ⟨p, hp, fun x ↦ finite_limit p (a x) (h x)
      (Eventually.of_forall fun n ↦ mem_range_self n)⟩
  push Not at h
  obtain ⟨x, hx⟩ := h
  let e := Set.Infinite.natEmbedding (range (a x)) hx
  choose u hu using fun n : ℕ ↦ (e n).property
  have hi : Function.Injective (a x ∘ u) := by
    intro n m he
    apply e.injective
    exact Subtype.ext ((hu n).symm.trans (he.trans (hu m)))
  have hu' : Function.Injective u := fun _ _ he ↦ hi (congrArg (a x) he)
  obtain ⟨b, _, hb⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (a x ∘ u) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨p, hp, hpb⟩ := mapClusterPt_iff_ultrafilter.mp hb
  have htop : Tendsto u atTop atTop := by
    simpa only [Nat.cofinite_eq_atTop] using hu'.tendsto_cofinite
  refine ⟨p.map u, (htop.mono_left hp), fun z ↦ ?_⟩
  by_cases hz : x = z
  · subst z
    exact ⟨b, tendsto_map'_iff.mpr hpb⟩
  obtain ⟨E, hE, he⟩ := hv x z hz
  apply finite_limit (p.map u) (a z) hE
  have hn : ∀ᶠ n in (p : Filter ℕ), (a x ∘ u) n ∉ E := by
    have ht : Tendsto (a x ∘ u) atTop cofinite := by
      simpa only [Nat.cofinite_eq_atTop] using hi.tendsto_cofinite
    exact (ht.mono_left hp).eventually hE.compl_mem_cofinite
  exact hn.mono fun n hn' ↦ (he (u n)).resolve_left hn'

section Limits
variable {A Y : Type} [DecidableEq A] [TopologicalSpace Y] [T2Space Y]
  [CountablyCompactSpace Y]

private def Strip (old : A → Prop) (f h : FreeGroup A → Y) : Prop :=
  ∀ δ : FreeGroup A, δ ≠ 1 → Early old δ.toWord →
    ∀ g : FreeGroup A, Early old g.toWord → h (g * δ) = f δ ∨ h g = f δ⁻¹

omit [TopologicalSpace Y] [T2Space Y] [CountablyCompactSpace Y] in
private theorem strip_extend {old : A → Prop} {f : FreeGroup A → Y}
    {H : A → FreeGroup A → Y} (hf : Strip old f f) (hH : ∀ s, Strip old f (H s))
    (δ : FreeGroup A) (hδ : δ ≠ 1) (g : FreeGroup A) :
    extend old f H (g * δ) = extend old f H δ ∨
    extend old f H g = extend old f H δ⁻¹ := by
  by_cases hd : Early old δ.toWord
  · rw [extend_early hd, extend_early (early_inv_word hd)]
    by_cases hg : Early old g.toWord
    · rw [extend_early hg, extend_early (early_mul hg hd)]
      exact hf δ hδ hd g hg
    obtain ⟨t, -, x, hx, h₁, h₂⟩ := extend_right (f := f) (H := H) hd hg
    rw [h₁, h₂]
    split
    · exact hH _ δ hδ hd x hx
    · exact hf δ hδ hd x hx
  exact extend_new hd g

private def Realizes (old : A → Prop) (f : FreeGroup A → Y) (v : ℕ → FreeGroup A)
    (h : FreeGroup A → Y) : Prop :=
  (∀ n, Early old (v n).toWord) →
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧
      ∀ x : FreeGroup A, Early old x.toWord → Tendsto (fun n ↦ f (v n * x)) p (𝓝 (h x))

private theorem select_row {old : A → Prop} {f : FreeGroup A → Y} (v : ℕ → FreeGroup A)
    (hf : Strip old f f) :
    ∃ h : FreeGroup A → Y, Strip old f h ∧ Realizes old f v h := by
  classical
  by_cases hv : ∀ n, Early old (v n).toWord
  swap
  · exact ⟨f, hf, fun h ↦ (hv h).elim⟩
  let F (x : FreeGroup A) := if Early old x.toWord then f x else f 1
  have he (n : ℕ) (x : FreeGroup A) (hx : Early old x.toWord) :
      F (v n * x) = f (v n * x) := ite_eq_left (early_mul (hv n) hx)
  have hn (n : ℕ) (x : FreeGroup A) (hx : ¬Early old x.toWord) : F (v n * x) = f 1 := by
    apply ite_eq_right
    intro h
    apply hx
    simpa only [inv_mul_cancel_left] using early_mul (early_inv_word (hv n)) h
  obtain ⟨p, hp, hlim⟩ := row_limits F v (by
    intro x y hxy
    by_cases hx : Early old x.toWord
    swap
    · exact ⟨{f 1}, finite_singleton _, fun n ↦ Or.inl (hn n x hx)⟩
    by_cases hy : Early old y.toWord
    swap
    · exact ⟨{f 1}, finite_singleton _, fun n ↦ Or.inr (hn n y hy)⟩
    let δ := x⁻¹ * y
    refine ⟨{f δ, f δ⁻¹}, (finite_singleton _).insert _, fun n ↦ ?_⟩
    rw [he n x hx, he n y hy]
    have h : δ ≠ 1 := mt inv_mul_eq_one.mp hxy
    have h' := hf δ h (early_mul (early_inv_word hx) hy) _ (early_mul (hv n) hx)
    rw [mul_assoc, show x * δ = y from mul_inv_cancel_left _ _] at h'
    exact h'.symm.imp (fun h ↦ mem_insert_of_mem _ h) (fun h ↦ Or.inl h))
  choose H hH using hlim
  have ht (x : FreeGroup A) (hx : Early old x.toWord) :
      Tendsto (fun n ↦ f (v n * x)) p (𝓝 (H x)) := by
    simpa only [he _ x hx] using hH x
  refine ⟨H, ?_, fun _ ↦ ⟨p, hp, ht⟩⟩
  intro δ hδ hd g hg
  have hp' := (ht (g * δ) (early_mul hg hd)).prodMk_nhds (ht g hg)
  have hc : IsClosed {z : Y × Y | z.1 = f δ ∨ z.2 = f δ⁻¹} :=
    (isClosed_eq continuous_fst continuous_const).union
      (isClosed_eq continuous_snd continuous_const)
  apply hc.mem_of_tendsto hp'
  exact Eventually.of_forall fun n ↦ by
    simpa only [mul_assoc, mem_ofPred_eq] using hf δ hδ hd _ (early_mul (hv n) hg)

end Limits

open Cardinal in
/-- A common index type for the initial labels and all requests for sequence limits.
Taking sequences once suffices, since a sequence of sequences can be flattened. -/
private theorem exists_codes (Y : Type) [Nonempty Y] :
    ∃ (K : Type) (_ : Nonempty K) (base : K → Y)
      (code : K → ℕ → FreeGroup (OmegaOne × K)),
      Function.Surjective base ∧ Function.Surjective code := by
  classical
  let K := ℕ → OmegaOne × Y
  have ho : #OmegaOne ≤ #K :=
    mk_le_of_injective (f := fun x _ ↦ (x, Classical.arbitrary Y))
      (fun _ _ h ↦ congrArg Prod.fst (congrFun h 0))
  have hi : ℵ₀ ≤ #K := (aleph0_le_mk OmegaOne).trans ho
  have hpow : #K ^ ℵ₀ = #K := by
    unfold K
    rw [mk_arrow, lift_id, lift_id, mk_nat, ← power_mul,
      mul_eq_left le_rfl le_rfl aleph0_ne_zero]
  have he : #(ℕ → FreeGroup (OmegaOne × K)) = #K := by
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_freeGroup, mk_prod, lift_id, lift_id,
      mul_eq_right hi ho (mk_ne_zero _), max_eq_left hi, hpow]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  exact ⟨K, inferInstance, fun k ↦ (k 0).2, e, fun y ↦ ⟨fun _ ↦ (⊥, y), rfl⟩, e.surjective⟩

section Construction

variable {K Y : Type} [DecidableEq K]
private abbrev Word (K : Type) := FreeGroup (OmegaOne × K)

private def rank (x : Word K) : OmegaOne :=
  x.toWord.toFinset.sup fun t ↦ t.1.1

private def prior (α : OmegaOne) (t : OmegaOne × K) : Prop := t.1 < α

private theorem early_iff {x : Word K} {α : OmegaOne} (hα : ⊥ < α) :
    Early (prior α) x.toWord ↔ rank x < α := by
  simp only [rank, Finset.sup_lt_iff hα, List.mem_toFinset, Early, prior]

private theorem early_bot {x : Word K} :
    Early (prior ⊥) x.toWord ↔ x = 1 := by
  rw [← toWord_eq_nil_iff]
  simp [Early, prior, List.eq_nil_iff_forall_not_mem]

private theorem not_early_rank {x : Word K} (hx : x ≠ 1) :
    ¬Early (prior (rank x)) x.toWord := by
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ rank x) with h | h
  · rwa [← h, early_bot]
  · rw [early_iff h]
    exact lt_irrefl _

private theorem rank_one : rank (1 : Word K) = ⊥ := by simp [rank]

private theorem rank_of (s : OmegaOne × K) : rank (of s) = s.1 := by
  simp [rank, of]

private theorem rank_mul (x y : Word K) : rank (x * y) ≤ max (rank x) (rank y) := by
  rw [rank]
  refine Finset.sup_le fun t ht ↦ ?_
  rcases List.mem_append.mp ((toWord_mul_sublist x y).subset (List.mem_toFinset.mp ht))
    with hx | hy
  · exact le_max_of_le_left (Finset.le_sup (f := fun t ↦ t.1.1) (List.mem_toFinset.mpr hx))
  · exact le_max_of_le_right (Finset.le_sup (f := fun t ↦ t.1.1) (List.mem_toFinset.mpr hy))

private theorem rank_inv (x : Word K) : rank x⁻¹ ≤ rank x := by
  rw [rank, toWord_inv]
  refine Finset.sup_le fun t ht ↦ ?_
  have h := List.mem_toFinset.mp ht
  simp only [invRev, List.mem_map, List.mem_reverse] at h
  obtain ⟨u, hu, rfl⟩ := h
  exact Finset.le_sup (f := fun t ↦ t.1.1) (List.mem_toFinset.mpr hu)

variable [TopologicalSpace Y] [T2Space Y] [CountablyCompactSpace Y]
  (d : Y) (base : K → Y) (codes : K → ℕ → FreeGroup (OmegaOne × K))

open scoped Classical in
/-- At stage zero the new rows are the labels. At all later stages they
realize sequence limits chosen in the old columns. -/
private def entries (requests : K → ℕ → Word K) (α : OmegaOne) (f : Word K → Y)
    (s : OmegaOne × K) : Word K → Y :=
  if α = ⊥ then fun _ ↦ base s.2
  else if hf : Strip (prior α) f f then (select_row (requests s.2) hf).choose
  else f

private theorem entries_strip (α : OmegaOne) {f : Word K → Y}
    (hf : Strip (prior α) f f) (s : OmegaOne × K) :
    Strip (prior α) f (entries base codes α f s) := by
  by_cases ha : α = ⊥
  · subst α
    exact fun _ hδ hd ↦ (hδ (early_bot.mp hd)).elim
  rw [entries, ite_eq_right ha, dite_eq_left hf]
  exact (select_row (codes s.2) hf).choose_spec.1

private def stage : OmegaOne → Word K → Y :=
  wellFounded_lt.fix fun α rec ↦
    let f := fun x : Word K ↦ if h : rank x < α then rec (rank x) h x else d
    extend (prior α) f (entries base codes α f)

private def label (x : Word K) := stage d base codes (rank x) x

private def previous (α : OmegaOne) (x : Word K) : Y :=
  if rank x < α then label d base codes x else d

private theorem stage_eq (α : OmegaOne) :
    stage d base codes α = extend (prior α) (previous d base codes α)
      (entries base codes α (previous d base codes α)) := by
  rw [stage, WellFounded.fix_eq]
  simp only [dite_eq_ite]
  rfl

private theorem stage_stable {x : Word K} {α : OmegaOne} (hx : rank x ≤ α) :
    stage d base codes α x = label d base codes x := by
  rcases hx.eq_or_lt with h | h
  · rw [label, h]
  rw [stage_eq, extend_early ((early_iff (bot_le.trans_lt h)).mpr h),
    previous, ite_eq_left h]

private theorem previous_stable {x : Word K} {β α : OmegaOne}
    (hβα : β < α) (hx : rank x ≤ β) :
    previous d base codes α x = stage d base codes β x := by
  rw [previous, ite_eq_left (hx.trans_lt hβα), stage_stable d base codes hx]

private theorem previous_strip (α : OmegaOne) :
    Strip (prior α) (previous d base codes α) (previous d base codes α) := by
  induction α using (wellFounded_lt (α := OmegaOne)).induction with
  | h α ih =>
    intro δ hδ hd g hg
    have hα : ⊥ < α := bot_lt_iff_ne_bot.mpr fun h ↦
      hδ (early_bot.mp (h ▸ hd))
    let β := max (rank g) (rank δ)
    have hb : β < α := max_lt ((early_iff hα).mp hg) ((early_iff hα).mp hd)
    have hg' : rank g ≤ β := le_max_left _ _
    have hd' : rank δ ≤ β := le_max_right _ _
    rw [previous_stable d base codes hb (rank_mul g δ), previous_stable d base codes hb hd',
      previous_stable d base codes hb hg', previous_stable d base codes hb ((rank_inv δ).trans hd'),
      stage_eq]
    exact strip_extend (ih β hb) (entries_strip base codes β (ih β hb)) δ hδ g

private theorem label_old_new {g z : Word K} (h : rank g < rank z) :
    label d base codes (g * z) = label d base codes z := by
  have hz : z ≠ 1 := fun he ↦ by
    rw [he, rank_one] at h
    exact not_lt_of_ge bot_le h
  rw [← stage_stable d base codes ((rank_mul g z).trans (max_le h.le le_rfl)),
    label, stage_eq]
  exact extend_left ((early_iff (bot_le.trans_lt h)).mpr h) (not_early_rank hz)

private theorem label_gen_new (s : OmegaOne × K) {z : Word K} (hz : z ≠ 1)
    (h : s.1 ≤ rank z) : label d base codes (of s * z) = label d base codes z := by
  have hs : rank (of s) ≤ rank z := by rwa [rank_of]
  rw [← stage_stable d base codes ((rank_mul (of s) z).trans (max_le hs le_rfl)),
    label, stage_eq]
  exact extend_gen_new (not_early_rank hz) s

private theorem label_base (k : K) : label d base codes (of (⊥, k)) = base k := by
  rw [label, rank_of, stage_eq]
  conv_lhs => arg 4; rw [← mul_one (of (⊥, k))]
  rw [extend_gen_old (old := prior ⊥) (not_lt.mpr le_rfl) (early_bot.mpr rfl)]
  simp only [entries, ite_true]

private theorem realizes_sequence (α : OmegaOne) (hα : ⊥ < α)
    (k : K) (hv : ∀ n, rank (codes k n) < α) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧ ∀ x : Word K,
      Tendsto (fun n ↦ label d base codes (codes k n * x)) p
        (𝓝 (label d base codes (of (α, k) * x))) := by
  let f := previous d base codes α
  have hf := previous_strip d base codes α
  have hr : Realizes (prior α) f (codes k) (entries base codes α f (α, k)) := by
    rw [entries, ite_eq_right hα.ne', dite_eq_left hf]
    exact (select_row (codes k) hf).choose_spec.2
  obtain ⟨p, hp, hx⟩ := hr (fun n ↦ (early_iff hα).mpr (hv n))
  refine ⟨p, hp, fun x ↦ ?_⟩
  rcases lt_or_ge (rank x) α with h | h
  · have hl : rank (of (α, k) * x) ≤ α :=
      (rank_mul _ _).trans (max_le (rank_of _).le h.le)
    rw [← stage_stable d base codes hl, stage_eq,
      extend_gen_old (old := prior α) (not_lt.mpr le_rfl) ((early_iff hα).mpr h)]
    apply (hx x ((early_iff hα).mpr h)).congr'
    exact Eventually.of_forall fun n ↦ ite_eq_left ((rank_mul (codes k n) x).trans_lt
      (max_lt (hv n) h))
  · have hne : x ≠ 1 := fun he ↦ by
      rw [he, rank_one] at h
      exact hα.not_ge h
    rw [label_gen_new d base codes _ hne h]
    exact tendsto_const_nhds.congr' (Eventually.of_forall fun n ↦
      (label_old_new d base codes ((hv n).trans_le h)).symm)

end Construction

private theorem exists_labelling (Y : Type) [TopologicalSpace Y] [T2Space Y]
    [CountablyCompactSpace Y] [Nonempty Y] :
    ∃ (G : Type) (_ : Group G) (f : G → Y) (s : Y → G), (∀ y, f (s y) = y) ∧
      (∀ y (x : G), x ≠ 1 → f (s y * x) = f x) ∧
      ∀ v : ℕ → G, ∃ (p : Ultrafilter ℕ) (g : G), (p : Filter ℕ) ≤ atTop ∧
        ∀ x, Tendsto (fun n ↦ f (v n * x)) p (𝓝 (f (g * x))) := by
  classical
  obtain ⟨K, _, base, codes, hb, hc⟩ := exists_codes Y
  let d := Classical.arbitrary Y
  choose i hi using hb
  refine ⟨Word K, inferInstance, label d base codes, fun y ↦ of (⊥, i y),
    fun y ↦ (label_base d base codes _).trans (hi y),
    fun y x hx ↦ label_gen_new d base codes _ hx bot_le, ?_⟩
  intro v
  obtain ⟨k, rfl⟩ := hc v
  obtain ⟨α, hα, hv⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ (fun n ↦ rank (codes k n))
  obtain ⟨p, hp, ht⟩ := realizes_sequence d base codes α hα k hv
  exact ⟨p, of (α, k), hp, ht⟩

section Orbit

variable {G Y : Type} [Group G] [TopologicalSpace Y]

private def row (f : G → Y) (g x : G) : Y := f (g * x)

/-- Left multiplication permutes the columns and hence translates the rows. -/
private def shift (f : G → Y) (k : G) (z : range (row f)) : range (row f) :=
  ⟨fun x ↦ z.val (k * x), by
    obtain ⟨g, hg⟩ := z.property
    exact ⟨g * k, by rw [← hg]; funext x; simp [row, mul_assoc]⟩⟩

private theorem continuous_shift (f : G → Y) (k : G) : Continuous (shift f k) := by
  refine Continuous.subtype_mk (continuous_pi fun x ↦ ?_) _
  exact (continuous_apply (k * x)).comp continuous_subtypeVal

private theorem homogeneous (f : G → Y) : IsHomogeneousSpace (range (row f)) := by
  rintro ⟨_, g, rfl⟩ ⟨_, h, rfl⟩
  let k := g⁻¹ * h
  let e : range (row f) ≃ₜ range (row f) :=
    { toFun := shift f k
      invFun := shift f k⁻¹
      left_inv := fun z ↦ Subtype.ext (funext fun x ↦ by simp [shift])
      right_inv := fun z ↦ Subtype.ext (funext fun x ↦ by simp [shift])
      continuous_toFun := continuous_shift f k
      continuous_invFun := continuous_shift f k⁻¹ }
  refine ⟨e, Subtype.ext (funext fun x ↦ ?_)⟩
  change f (g * (k * x)) = f (h * x)
  simp [← mul_assoc, k]

private theorem compact_rows (f : G → Y) (hv : ∀ v : ℕ → G,
    ∃ (p : Ultrafilter ℕ) (g : G), (p : Filter ℕ) ≤ atTop ∧
      ∀ x, Tendsto (fun n ↦ f (v n * x)) p (𝓝 (f (g * x)))) :
    CountablyCompactSpace (range (row f)) := by
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun z _ ↦ ?_)
  choose v h using fun n ↦ (z n).property
  obtain ⟨p, g, hp, hg⟩ := hv v
  refine ⟨⟨row f g, g, rfl⟩, mem_univ _, mapClusterPt_iff_ultrafilter.mpr
    ⟨p, hp, tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩⟩
  exact (hg x).congr (fun n ↦ congrFun (h n) x)

end Orbit

open TopologicalGroups Opit1GeneralContinuaAlgCp

/-- TBE-OP-3985. A countably compact Tychonoff space is a retract of such a
space that is homogeneous. The section varies only at the identity column. -/
public theorem op3985 : ComfortCountablyCompactRetractOfHomogeneous := by
  intro Y _ _ _
  rcases isEmpty_or_nonempty Y with h | h
  · exact ⟨Y, inferInstance, inferInstance, fun y ↦ isEmptyElim y, inferInstance,
      id, id, continuous_id, continuous_id, fun _ ↦ rfl⟩
  obtain ⟨G, _, f, s, hs, hc, hv⟩ := exists_labelling Y
  let i : Y → range (row f) := fun y ↦ ⟨row f (s y), s y, rfl⟩
  refine ⟨range (row f), inferInstance, inferInstance, homogeneous f, compact_rows f hv,
    i, fun z ↦ z.val 1, ?_, (continuous_apply 1).comp continuous_subtypeVal,
    fun y ↦ by simp [i, row, hs]⟩
  refine Continuous.subtype_mk (continuous_pi fun x ↦ ?_) _
  change Continuous (fun y ↦ f (s y * x))
  by_cases hx : x = 1
  · simp only [hx, mul_one, hs]
    exact continuous_id
  · simp only [fun y ↦ hc y x hx]
    exact continuous_const

/-- TBE-OP-0781. Evaluation maps the square continuously onto Novák's square. -/
public theorem op0781 : ComfortCountablyCompactHomogeneousNonPseudocompactSquareZfc := by
  obtain ⟨X, _, hT, hH, hC, i, r, _, hr, hi⟩ :=
    op3985 NovakSpace.Carrier inferInstance inferInstance
  refine ⟨X, inferInstance, hT, hH, hC, fun h ↦ NovakSpace.not_pseudocompactSpace_square ?_⟩
  have hs : Function.Surjective r := fun y ↦ ⟨i y, hi y⟩
  exact PseudocompactSpace.of_surjective (hr.prodMap hr) (hs.prodMap hs)

/-- TBE-OP-0897. The countably compact example is itself pseudocompact. -/
public theorem op0897 : ComfortPseudocompactHomogeneousNonPseudocompactSquare := by
  obtain ⟨X, _, hT, hH, hC, hn⟩ := op0781
  exact ⟨X, inferInstance, hT, hH, inferInstance, hn⟩

end TopologyByExample.OpenProblems.Solutions.HomogeneousSquare

end
end _Consolidated_008

-- Source: IndependentSpaceCells.lean
section _Consolidated_009

/-!
# Independence of seven named-space questions

For each question, the two conditional space theorems identify the answer with a statement
of cardinal arithmetic or its negation. The forcing bridge transports an existing independence
certificate across that equivalence. Its first-order sentence expresses the cardinal statement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells

open FrontierMined Forcing

/-- The cardinal criterion for TBE-OP-5549. -/
theorem iff5549 : PartialMatchCantorCubeOmegaOneHasContainsBetaNat ↔
    (Cardinal.continuum.{0} = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch hn h,
    CantorCubeOmegaOne.containsBetaNat_of_ch⟩

/-- The forcing certificate for TBE-OP-5549. -/
def op5549 : IndependentOfZFC PartialMatchCantorCubeOmegaOneHasContainsBetaNat :=
  chIndependentOfZFC.congr iff5549.symm

/-- The cardinal criterion for TBE-OP-5550. -/
theorem iff5550 : PartialMatchCantorCubeOmegaOneHasSequentiallyCompact ↔
    ¬ (CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one (not_not.mp hn) h,
    CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one⟩

/-- The forcing certificate for TBE-OP-5550. -/
def op5550 : IndependentOfZFC PartialMatchCantorCubeOmegaOneHasSequentiallyCompact :=
  splittingNumberEqAleph1IndependentOfZFC.neg.congr iff5550.symm

/-- The cardinal criterion for TBE-OP-5612. -/
theorem iff5612 : PartialMatchFranklinRajagopalanPowerHasFirstCountable ↔
    (towerNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne hn h,
    FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq⟩

/-- The forcing certificate for TBE-OP-5612. -/
def op5612 : IndependentOfZFC PartialMatchFranklinRajagopalanPowerHasFirstCountable :=
  towerNumberEqAleph1IndependentOfZFC.congr iff5612.symm

/-- The cardinal criterion for TBE-OP-5613. -/
theorem iff5613 : PartialMatchFranklinRajagopalanSpaceHasFirstCountable ↔
    (towerNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne hn h,
    FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq⟩

/-- The forcing certificate for TBE-OP-5613. -/
def op5613 : IndependentOfZFC PartialMatchFranklinRajagopalanSpaceHasFirstCountable :=
  towerNumberEqAleph1IndependentOfZFC.congr iff5613.symm

/-- The cardinal criterion for TBE-OP-5761. -/
theorem iff5761 : PartialMatchStoneCechOmegaOneHasWeightAtMostC ↔
    (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        StoneCechOmegaOne.not_weightAtMostContinuum_of_two_pow_aleph_one_ne hn h,
    StoneCechOmegaOne.weightAtMostContinuum_of_two_pow_aleph_one⟩

/-- The forcing certificate for TBE-OP-5761. -/
def op5761 : IndependentOfZFC PartialMatchStoneCechOmegaOneHasWeightAtMostC :=
  powerAleph1EqContinuumIndependentOfZFC.congr iff5761.symm

/-- The cardinal criterion for TBE-OP-5784. -/
theorem iff5784 : PartialMatchTychonoffCubeOmegaOneHasContainsBetaNat ↔
    (Cardinal.continuum.{0} = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        TychonoffCubeOmegaOne.not_containsBetaNat_of_ne_ch hn h,
    TychonoffCubeOmegaOne.containsBetaNat_of_ch⟩

/-- The forcing certificate for TBE-OP-5784. -/
def op5784 : IndependentOfZFC PartialMatchTychonoffCubeOmegaOneHasContainsBetaNat :=
  chIndependentOfZFC.congr iff5784.symm

/-- The cardinal criterion for TBE-OP-5785. -/
theorem iff5785 : PartialMatchTychonoffCubeOmegaOneHasSequentiallyCompact ↔
    ¬ (CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        TychonoffCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one (not_not.mp hn) h,
    TychonoffCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one⟩

/-- The forcing certificate for TBE-OP-5785. -/
def op5785 : IndependentOfZFC PartialMatchTychonoffCubeOmegaOneHasSequentiallyCompact :=
  splittingNumberEqAleph1IndependentOfZFC.neg.congr iff5785.symm

end TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells

end
end _Consolidated_009

-- Source: JoinCover.lean
section _Consolidated_010

/-!
# A finite space with torsion and nonabelian fundamental group

Use the nonempty face poset of the join of three copies of the symmetric
group on three letters. A face contains at most one vertex of each colour.
Translation of all labels by a group element gives a covering over the
orbit space. Indeed no nonidentity translate of a face can have a common
extension with the original face.

Join a fixed vertex to each translate by a path using only two colours.
The projected loops realize every group element under monodromy. For a
transposition, concatenating the path with its translate gives a closed
lift of the square. It contracts in the cone obtained by allowing one
fixed vertex of the third colour. Thus the projected loop has order two.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.JoinCover

open FrontierMined Topology.IsUpperSet

private abbrev G := Equiv.Perm (Fin 3)

@[ext] private structure Face where
  pts : Set (Fin 3 × G)
  ne : pts.Nonempty
  single : ∀ i g h, (i, g) ∈ pts → (i, h) ∈ pts → g = h

private instance : Finite Face := Finite.of_injective Face.pts (fun _ _ h ↦ Face.ext h)
private instance : PartialOrder Face := PartialOrder.lift Face.pts fun _ _ h ↦ Face.ext h
private instance : TopologicalSpace Face := Topology.upperSet _
private instance : Topology.IsUpperSet Face := ⟨rfl⟩

private def shift (g : G) (x : Face) : Face where
  pts := {p | (p.1, g⁻¹ * p.2) ∈ x.pts}
  ne := by
    obtain ⟨⟨i, a⟩, ha⟩ := x.ne
    exact ⟨(i, g * a), by simp [ha]⟩
  single i a b ha hb := mul_left_cancel (x.single i (g⁻¹ * a) (g⁻¹ * b) ha hb)

private instance : MulAction G Face where
  smul := shift
  one_smul x := by
    apply Face.ext
    ext ⟨i, g⟩
    change (i, (1 : G)⁻¹ * g) ∈ x.pts ↔ _
    simp
  mul_smul g h x := by
    apply Face.ext
    ext ⟨i, a⟩
    change (i, (g * h)⁻¹ * a) ∈ x.pts ↔ (i, h⁻¹ * (g⁻¹ * a)) ∈ x.pts
    simp [mul_assoc]

private theorem monotone_shift (g : G) : Monotone (fun x : Face ↦ g • x) :=
  fun _ _ h _ ha ↦ h ha

private instance : ContinuousConstSMul G Face where
  continuous_const_smul g := continuous_def.mpr fun _ hu ↦ isOpen_iff_isUpperSet.mpr
    fun _ _ h hx ↦ isOpen_iff_isUpperSet.mp hu (monotone_shift g h) hx

private abbrev X := Quotient (MulAction.orbitRel G Face)
private def q : Face → X := Quotient.mk _

private theorem free (g : G) (x y : Face) (h : x ≤ y) (k : g • x ≤ y) : g = 1 := by
  obtain ⟨⟨i, a⟩, ha⟩ := x.ne
  have hg : (i, g * a) ∈ (g • x).pts := by
    change (i, g⁻¹ * (g * a)) ∈ x.pts
    simpa using ha
  exact mul_right_cancel ((y.single i _ _ (k hg) (h ha)).trans (one_mul _).symm)

private theorem cover : IsQuotientCoveringMap q G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  toContinuousConstSMul := inferInstance
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    have ho : IsOpen (Ici x) := isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
    refine ⟨_, ho.mem_nhds self_mem_Ici, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hx⟩
    exact free g x (g • y) hx (monotone_shift g hy)

private def vertex (i : Fin 3) (g : G) : Face where
  pts := {(i, g)}
  ne := singleton_nonempty _
  single _ _ _ ha hb := congrArg Prod.snd ((mem_singleton_iff.mp ha).trans
    (mem_singleton_iff.mp hb).symm)

private def addVertex (x : Face) (i : Fin 3) (g : G)
    (h : ∀ a, (i, a) ∈ x.pts → a = g) : Face where
  pts := insert (i, g) x.pts
  ne := ⟨_, mem_insert _ _⟩
  single := by
    intro k a b ha hb
    rcases ha with ha | ha
    · cases ha
      rcases hb with hb | hb
      · cases hb; rfl
      · exact (h _ hb).symm
    · rcases hb with hb | hb
      · cases hb; exact h _ ha
      · exact x.single _ _ _ ha hb


private def base : Set Face := {x | ∀ g : G, (2, g) ∉ x.pts}
private def cone : Set Face := {x | ∀ g : G, (2, g) ∈ x.pts → g = 1}

private def apex : cone :=
  ⟨vertex 2 1, fun _ h ↦ congrArg Prod.snd (mem_singleton_iff.mp h)⟩

private def raise (x : cone) : cone :=
  ⟨addVertex x.val 2 1 x.property, fun _ h ↦ h.elim
    (fun e ↦ congrArg Prod.snd e) (x.property _)⟩

private theorem spec {s : Set Face} {x y : s} : x ⤳ y ↔ y.val ≤ x.val :=
  (subtype_specializes_iff _ _).trans specializes_iff_le

private instance : ContractibleSpace cone := by
  have hc : Continuous raise := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_specializes.mpr ?_
    intro x y h hy
    refine (spec.mpr (show (raise y).val ≤ (raise x).val from ?_)).mem_open hu hy
    exact insert_subset_insert (spec.mp h)
  let f : C(cone, cone) := ⟨raise, hc⟩
  refine (contractible_iff_id_nullhomotopic cone).mpr ⟨apex, ?_⟩
  apply ContinuousMap.Homotopic.trans (g := f)
  · symm
    exact SpecializationContractions.homotopic_of_specializes fun x ↦
      spec.mpr (subset_insert _ _)
  · exact SpecializationContractions.homotopic_of_specializes fun x ↦
      spec.mpr (singleton_subset_iff.mpr (mem_insert _ _))

private def v (g : G) : base :=
  ⟨vertex 0 g, by simp [base, vertex]⟩

private def w : base := ⟨vertex 1 1, by simp [base, vertex]⟩

private theorem joined (g : G) : Joined (v g) w := by
  let e : base := ⟨addVertex w.val 0 g (by simp [w, vertex]), by
    simp [base, addVertex, w, vertex]⟩
  have ha : e ⤳ v g := spec.mpr (singleton_subset_iff.mpr (mem_insert _ _))
  have hb : e ⤳ w := spec.mpr (subset_insert _ _)
  exact (ha.joinedIn (F := univ) trivial trivial).joined.symm.trans
    (hb.joinedIn (F := univ) trivial trivial).joined

private def up (g : G) (x : base) : cone :=
  ⟨g • x.val, fun a h ↦ (x.property (g⁻¹ * a) h).elim⟩

private theorem up_cont (g : G) : Continuous (up g) :=
  ((continuous_const_smul g).comp continuous_subtypeVal).subtype_mk _

private def π : C(cone, X) := ⟨fun x ↦ q x.val,
  cover.isCoveringMap.continuous.comp continuous_subtypeVal⟩

private def b := q (v 1).val

private theorem up_vertex (g h : G) : up g (v h) = up (g*h) (v 1) := by
  apply Subtype.ext
  change g • (vertex 0 h) = (g*h) • (vertex 0 1)
  rw [mul_smul]
  congr 1
  apply Face.ext
  ext ⟨i, a⟩
  change (i, a) ∈ (vertex 0 h).pts ↔ (i, h⁻¹ * a) ∈ (vertex 0 1).pts
  simp [vertex, inv_mul_eq_one, eq_comm]

private theorem up_base (g : G) : b = π (up g (v 1)) := (cover.map_smul g).symm


private noncomputable def walk (g : G) : Path (v 1) (v g) :=
  ((joined 1).trans (joined g).symm).somePath

private def out : C(base, X) :=
  ⟨fun x ↦ q x.val, cover.isCoveringMap.continuous.comp continuous_subtypeVal⟩

private theorem out_vertex (g : G) : b = out (v g) := by
  have he := congrArg π (up_vertex 1 g)
  rw [one_mul] at he
  exact ((up_base g).trans he.symm).trans (cover.map_smul 1)

private noncomputable def loop (g : G) : Path b b :=
  ((walk g).map out.continuous).cast rfl (out_vertex g)

private noncomputable def lift (g : G) : FundamentalGroup X b :=
  FundamentalGroup.fromPath (.mk (loop g))

private noncomputable def φ : FundamentalGroup X b →* Gᵐᵒᵖ :=
  cover.fundamentalGroupToMulOpposite ⟨(v 1).val, rfl⟩

private theorem image (g : G) : φ (lift g) = MulOpposite.op g := by
  let γ : C(unitInterval, Face) :=
    ⟨fun t ↦ (walk g t).val, continuous_subtypeVal.comp (walk g).continuous⟩
  refine cover.fundamentalGroupToMulOpposite_apply_mk_eq (Γ := γ) (γ := loop g)
    (e := ⟨(v 1).val, rfl⟩) rfl (congrArg Subtype.val (walk g).source) ?_
  have h := congrArg Subtype.val (up_vertex 1 g)
  change (1 : G) • (v g).val = (1*g) • (v 1).val at h
  rw [one_mul, one_smul] at h
  exact (congrArg Subtype.val (walk g).target).trans h

private theorem square (g : G) (h : g * g = 1) : lift g ^ 2 = 1 := by
  let a := up 1 (v 1)
  let d := up g (v 1)
  have e : d = up 1 (v g) := by simpa [d] using (up_vertex 1 g).symm
  have e' : a = up g (v g) := by rw [up_vertex, h]
  let p : Path a d := ((walk g).map (up_cont 1)).cast rfl e
  let r : Path d a := ((walk g).map (up_cont g)).cast rfl e'
  have hp : (p.map π.continuous).cast (up_base 1) (up_base g) = loop g := by
    ext t
    exact cover.map_smul 1
  have hr : (r.map π.continuous).cast (up_base g) (up_base 1) = loop g := by
    ext t
    exact cover.map_smul g
  have hh : Path.Homotopic (p.trans r) (Path.refl a) :=
    SimplyConnectedSpace.paths_homotopic _ _
  have hm : Path.Homotopic (((p.trans r).map π.continuous).cast (up_base 1) (up_base 1))
      (((Path.refl a).map π.continuous).cast (up_base 1) (up_base 1)) := hh.map π
  rw [Path.map_trans, Path.cast_trans _ _ (up_base 1) (up_base g) (up_base 1), hp, hr] at hm
  have hrfl : ((Path.refl a).map π.continuous).cast (up_base 1) (up_base 1) = Path.refl b := by
    ext t
    exact (up_base 1).symm
  rw [hrfl] at hm
  rw [pow_two]
  exact congrArg FundamentalGroup.fromPath (Path.Homotopic.Quotient.eq.mpr hm)

private def s : G := Equiv.swap 0 1
private def t : G := Equiv.swap 1 2

private theorem torsion : ¬TorsionFreeFundamentalGroupSpace X := by
  intro h
  have he := h.out b (lift s) 2 (by decide) (square s (by decide))
  have hh := image s
  rw [he, map_one] at hh
  exact (show (1 : G) ≠ s by decide) (congrArg MulOpposite.unop hh)

private theorem nonabelian : ¬AbelianFundamentalGroupSpace X := by
  intro h
  have he := congrArg φ (h.out b (lift s) (lift t))
  rw [map_mul, map_mul, image, image] at he
  exact (show t * s ≠ s * t by decide) (congrArg MulOpposite.unop he)


private instance : PSpace X where
  isOpen_of_isGδ S hs := by
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    exact isOpen_iInter hu

private instance : ScatteredSpace X where
  eq_empty_of_preperfect S h := by
    by_contra hs
    obtain ⟨a, ha⟩ := ne_empty_iff_nonempty.mp hs
    obtain ⟨b, rfl⟩ := cover.surjective a
    obtain ⟨x, hx, hm⟩ := (Set.toFinite (q ⁻¹' S)).exists_maximal ⟨b, ha⟩
    have ho : IsOpen (q '' Ici x) := cover.isOpenQuotientMap.isOpenMap _
      (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x))
    obtain ⟨_, ⟨⟨y, hy, rfl⟩, hys⟩, ne⟩ := accPt_iff_nhds.mp (h (q x) hx) _
      (ho.mem_nhds (mem_image_of_mem q self_mem_Ici))
    exact ne (congrArg q (le_antisymm (hm hys hy) hy))

private theorem small : #X < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum

public section

/-- TBE-OP-8642. Finite, with torsion in the fundamental group. -/
theorem op8642 : Curated100Frontier8642 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-8899. Finite, with nonabelian fundamental group. -/
theorem op8899 : Curated100Frontier8899 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-9461. A countable dispersion set and torsion in the fundamental group. -/
theorem op9461 : Curated100Frontier9461 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-9738. Countable, with torsion in the fundamental group. -/
theorem op9738 : Curated100Frontier9738 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10145. Size below the continuum, with torsion in the fundamental group. -/
theorem op10145 : Curated100Frontier10145 :=
  ⟨X, inferInstance, small, torsion⟩

/-- TBE-OP-10147. A $P$-space, with torsion in the fundamental group. -/
theorem op10147 : Curated100Frontier10147 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10149. Size below the continuum, with nonabelian fundamental group. -/
theorem op10149 : Curated100Frontier10149 :=
  ⟨X, inferInstance, small, nonabelian⟩

/-- TBE-OP-10151. A $P$-space, with nonabelian fundamental group. -/
theorem op10151 : Curated100Frontier10151 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10153. Nonabelian fundamental group, not admitting a nontrivial convergent sequence. -/
theorem op10153 : Curated100Frontier10153 :=
  ⟨X, inferInstance, nonabelian, CompactHausdorff.finite_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10159. No nontrivial convergent sequence, with torsion in the fundamental group. -/
theorem op10159 : Curated100Frontier10159 :=
  ⟨X, inferInstance, CompactHausdorff.finite_not_hasNontrivialConvergentSequence, torsion⟩

/-- TBE-OP-10181. Alexandrov, with torsion in the fundamental group. -/
theorem op10181 : Curated100Frontier10181 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10183. Anticompact, with torsion in the fundamental group. -/
theorem op10183 : Curated100Frontier10183 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10184. Alexandrov, with nonabelian fundamental group. -/
theorem op10184 : Curated100Frontier10184 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10185. Anticompact, with nonabelian fundamental group. -/
theorem op10185 : Curated100Frontier10185 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10187. Countable, with nonabelian fundamental group. -/
theorem op10187 : Curated100Frontier10187 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10507. Noetherian, with torsion in the fundamental group. -/
theorem op10507 : Curated100Frontier10507 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10509. Noetherian, with nonabelian fundamental group. -/
theorem op10509 : Curated100Frontier10509 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10900. Scattered, with torsion in the fundamental group. -/
theorem op10900 : Curated100Frontier10900 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10904. Scattered, with nonabelian fundamental group. -/
theorem op10904 : Curated100Frontier10904 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

end

end TopologyByExample.OpenProblems.Solutions.JoinCover

end _Consolidated_010

-- Source: LargeRealcompact.lean
section _Consolidated_011

/-!
# Realcompact spaces of large cardinality

The discrete double power set of the reals and the Erdős star with this label set
(`DoublePowerSetErdosStar`) have the same cardinality. Iterating the power set preserves
the condition that all countably complete ultrafilters are principal, so both metric
spaces are realcompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.LargeRealcompact

open FrontierMined

private abbrev Labels := WithDiscreteTopology (Set (Set ℝ))

private theorem size : #Labels = 2 ^ ((2 : Cardinal) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv (Set (Set ℝ)) ⊥), mk_set, mk_set, mk_real]

private theorem large : ¬ #Labels ≤ 2 ^ 𝔠 := by
  rw [size]
  exact (cantor _).not_ge

private theorem labels_realcompact : RealcompactSpace Labels :=
  realcompactSpace_of_metrizable_of_belowMeasurable (BelowMeasurable.double_power size)

private theorem labels_anticompact : AnticompactSpace Labels :=
  ⟨fun _ h ↦ h.finite_of_discrete⟩

/-- The discrete label space answers TBE-OP-8819. -/
theorem op8819 : Curated100Frontier8819 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-9659. -/
theorem op9659 : Curated100Frontier9659 :=
  ⟨Labels, inferInstance, isCompletelyMetrizableSpace_of_discreteTopology, labels_realcompact,
    large⟩

/-- The discrete label space answers TBE-OP-9714. -/
theorem op9714 : Curated100Frontier9714 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-9760. -/
theorem op9760 : Curated100Frontier9760 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-9990. -/
theorem op9990 : Curated100Frontier9990 := by
  obtain ⟨o, ho⟩ := discrete_linearlyOrderable (X := Labels)
  exact ⟨Labels, inferInstance, ⟨o, ho⟩, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10240. -/
theorem op10240 : Curated100Frontier10240 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10241. -/
theorem op10241 : Curated100Frontier10241 :=
  ⟨Labels, inferInstance, labels_realcompact, inferInstance, large⟩

/-- The discrete label space answers TBE-OP-10548. -/
theorem op10548 : Curated100Frontier10548 :=
  ⟨Labels, inferInstance, labels_anticompact, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10688. -/
theorem op10688 : Curated100Frontier10688 :=
  ⟨Labels, inferInstance, CWComplexes.discrete_cwComplexSpace, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10691. -/
theorem op10691 : Curated100Frontier10691 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

private theorem star_biconnected : BiconnectedSpace DoublePowerSetErdosStar := by
  have := DoublePowerSetErdosStar.hasDispersionPoint
  exact inferInstance

/-- The Erdős star over the label space answers TBE-OP-9079. -/
theorem op9079 : Curated100Frontier9079 :=
  ⟨DoublePowerSetErdosStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    DoublePowerSetErdosStar.realcompactSpace, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- The Erdős star over the label space answers TBE-OP-9809. -/
theorem op9809 : Curated100Frontier9809 :=
  ⟨DoublePowerSetErdosStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    DoublePowerSetErdosStar.realcompactSpace, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- The Erdős star over the label space answers TBE-OP-10294. -/
theorem op10294 : Curated100Frontier10294 :=
  ⟨DoublePowerSetErdosStar, inferInstance, star_biconnected,
    DoublePowerSetErdosStar.realcompactSpace, DoublePowerSetErdosStar.not_cardinal_le⟩

end TopologyByExample.OpenProblems.Solutions.LargeRealcompact

end
end _Consolidated_011

-- Source: Levels.lean
section _Consolidated_012

/-!
# Homogeneous spaces from integer levels

Take integer levels, each with countably many incomparable points, and
put each point below all points on higher levels. Translations act
transitively. A continuous map raises each point above both itself and a
fixed level, giving a contraction by specialization. The absence of a
lowest level obstructs point-finite refinements. Distinct points at level
zero have infinitely many minimal common upper bounds at level one.

Large powers remain homogeneous and ultraconnected and contain the
corresponding powers of Sierpiński space, hence also a copy of βℕ.
As a second construction, put the upper-set topology on integer sequences
ordered pointwise. Diagonalization excludes both a countable dense set
and a countable subcover of the cover by all principal opens.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Levels

open FrontierMined Topology.IsUpperSet

private structure Level where
  h : ℤ
  label : ℤ

private instance : PartialOrder Level where
  le x y := x.h < y.h ∨ x = y
  le_refl _ := Or.inr rfl
  le_trans x y z h k := by
    rcases h with h | rfl
    · rcases k with k | rfl
      · exact Or.inl (h.trans k)
      · exact Or.inl h
    · exact k
  le_antisymm x y h k := by
    rcases h with h | h
    · exact k.elim (fun k ↦ (h.asymm k).elim) Eq.symm
    · exact h

private instance : TopologicalSpace Level := Topology.upperSet _
private instance : Topology.IsUpperSet Level := ⟨rfl⟩

private theorem above {x y : Level} (h : x.h < y.h) : x ≤ y := Or.inl h

private theorem cont {f : Level → Level} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ ho ↦ isOpen_iff_isUpperSet.mpr
    fun _ _ h hx ↦ isOpen_iff_isUpperSet.mp ho (hf h) hx

private def shift (m n : ℤ) (x : Level) : Level := ⟨x.h + m, x.label + n⟩

private theorem shift_cont (m n : ℤ) : Continuous (shift m n) := by
  apply cont
  intro x y h
  rcases h with h | rfl
  · exact above (add_lt_add_left h _)
  · exact le_rfl

private instance : HomogeneousSpace Level where
  out x y := by
    refine ⟨{
      toFun := shift (y.h - x.h) (y.label - x.label)
      invFun := shift (x.h - y.h) (x.label - y.label)
      left_inv := ?_
      right_inv := ?_
      continuous_toFun := shift_cont _ _
      continuous_invFun := shift_cont _ _ }, ?_⟩
    · rintro ⟨a, b⟩
      simp only [shift, Level.mk.injEq]
      omega
    · rintro ⟨a, b⟩
      simp only [shift, Level.mk.injEq]
      omega
    · change shift _ _ x = _
      cases y
      simp [shift]

private instance : ContractibleSpace Level := by
  let u (x : Level) : Level := ⟨max x.h 0 + 1, 0⟩
  have hu : Continuous u := by
    apply cont
    intro x y h
    rcases h with h | rfl
    · rcases (max_le_max_right 0 h.le).eq_or_lt with he | hl
      · right
        simp [u, he]
      · exact above (by dsimp [u]; omega)
    · exact le_rfl
  let f : C(Level, Level) := ⟨u, hu⟩
  refine (contractible_iff_id_nullhomotopic Level).mpr ⟨⟨0, 0⟩, ?_⟩
  apply ContinuousMap.Homotopic.trans (g := f)
  · symm
    exact SpecializationContractions.homotopic_of_specializes fun x ↦
      specializes_iff_le.mpr (above (show x.h < max x.h 0 + 1 by omega))
  · exact SpecializationContractions.homotopic_of_specializes fun x ↦
      specializes_iff_le.mpr (above (show 0 < max x.h 0 + 1 by omega))

private theorem cone_open (x : Level) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_compact (x : Level) : IsCompact (Ici x) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, isOpen_iff_isUpperSet.mp (ho i) h hi⟩⟩

private theorem incoherent : ¬CoherentSpace Level := by
  intro h
  have hk := h.isCompact_inter _ _ (cone_compact ⟨0, 0⟩) (IsOpen.isSaturated (cone_open _))
    (cone_compact ⟨0, 1⟩) (IsOpen.isSaturated (cone_open _))
  let U (i : ℤ) := Ici (⟨1, i⟩ : Level)
  have hc : Ici (⟨0, 0⟩ : Level) ∩ Ici ⟨0, 1⟩ ⊆ ⋃ i, U i := by
    rintro ⟨a, b⟩ ⟨h₀, h₁⟩
    refine mem_iUnion.mpr ⟨b, ?_⟩
    change (0 : ℤ) < a ∨ Level.mk 0 0 = Level.mk a b at h₀
    change (0 : ℤ) < a ∨ Level.mk 0 1 = Level.mk a b at h₁
    change (1 : ℤ) < a ∨ Level.mk 1 b = Level.mk a b
    simp [Level.mk.injEq] at h₀ h₁ ⊢
    omega
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U (fun _ ↦ cone_open _) hc
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  obtain ⟨j, hj, hji⟩ := mem_iUnion₂.mp (hs (show Level.mk 1 i ∈ _ from
    ⟨above zero_lt_one, above zero_lt_one⟩))
  rcases hji with hji | hji
  · exact lt_irrefl 1 hji
  · exact hi ((show j = i from congrArg Level.label hji) ▸ hj)

private theorem not_countablyMeta : ¬CountablyMetacompactSpace Level := by
  intro h
  let U (i : ℤ) := Ici (⟨i, 0⟩ : Level)
  have ho : ∀ u ∈ range U, IsOpen u := by rintro _ ⟨i, rfl⟩; exact cone_open _
  have hc : ⋃₀ range U = Set.univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.h - 1, above (sub_one_lt _)⟩
  obtain ⟨V, hv, he, hf, hr⟩ := h.pointFinite_refinement _ (countable_range _) ho hc
  have hchoose (v : V) : ∃ i : ℤ, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨i, hs⟩
  choose g hg using hchoose
  obtain ⟨m, hm⟩ := ((hf ⟨0, 0⟩).image g).bddBelow
  let x := Level.mk (min m 0 - 1) 0
  obtain ⟨v, hv', hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [he]; trivial)
  have h₀ : Level.mk 0 0 ∈ v := isOpen_iff_isUpperSet.mp (hv _ hv')
    (above (show min m 0 - 1 < 0 by omega)) hx
  have h₁ : m ≤ g ⟨v, hv'⟩ := hm (mem_image_of_mem g h₀)
  have h₂ : g ⟨v, hv'⟩ < min m 0 - 1 ∨ Level.mk (g ⟨v, hv'⟩) 0 = x := hg ⟨v, hv'⟩ hx
  simp only [x, Level.mk.injEq] at h₂
  omega

private theorem not_meta : ¬MetacompactSpace Level := fun _ ↦ not_countablyMeta inferInstance
private theorem not_countablyPara : ¬CountablyParacompactSpace Level :=
  fun _ ↦ not_countablyMeta inferInstance
private theorem not_para : ¬ParacompactSpace Level := fun _ ↦ not_meta inferInstance

private abbrev Index := Opens (Ultrafilter ℕ)
private abbrev Y := Index → Level

private instance : HomogeneousSpace Y where
  out x y := by
    choose e he using fun i ↦ HomogeneousSpace.out (x i) (y i)
    exact ⟨Homeomorph.piCongrRight e, funext he⟩

private instance : UltraconnectedSpace Y := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨fun i ↦ ⟨min (x i).h (y i).h - 1, 0⟩, ?_, ?_⟩
  · exact specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show min (x i).h (y i).h - 1 < (x i).h by omega))
  · exact specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show min (x i).h (y i).h - 1 < (y i).h by omega))

private instance : PreirreducibleSpace Y where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    let z : Y := fun i ↦ ⟨max (x i).h (y i).h + 1, 0⟩
    have hxz : z ⤳ x := specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show (x i).h < max (x i).h (y i).h + 1 by omega))
    have hyz : z ⤳ y := specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show (y i).h < max (x i).h (y i).h + 1 by omega))
    exact ⟨z, trivial, hxz.mem_open hu hx, hyz.mem_open hv hy⟩

private instance : ContainsBetaNat Y := by
  classical
  let f (p : Prop) : Level := if p then ⟨1, 0⟩ else ⟨0, 0⟩
  let g (x : Level) : Prop := Level.mk 1 0 ≤ x
  have hi : Function.LeftInverse g f := by
    intro p
    apply propext
    by_cases hp : p
    · simp [g, f, hp]
    · refine iff_of_false ?_ hp
      unfold g f
      rw [ite_eq_right hp]
      rintro (h | h)
      · exact (by decide : ¬ (1 : ℤ) < 0) h
      · exact one_ne_zero (congrArg Level.h h : (1 : ℤ) = 0)
  have hg : Continuous g := continuous_Prop.mpr (cone_open _)
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro U ho
    by_cases h : Level.mk 0 0 ∈ U
    · have he : f ⁻¹' U = univ := eq_univ_of_forall fun p ↦
        isOpen_iff_isUpperSet.mp ho (show Level.mk 0 0 ≤ f p by
          unfold f
          split
          · exact above zero_lt_one
          · exact le_rfl) h
      rw [he]
      exact isOpen_univ
    by_cases k : Level.mk 1 0 ∈ U
    · have he : f ⁻¹' U = {True} := by ext p; by_cases hp : p <;> simp [f, hp, h, k]
      rw [he]
      exact isOpen_singleton_true
    · have he : f ⁻¹' U = ∅ := by ext p; by_cases hp : p <;> simp [f, hp, h, k]
      rw [he]
      exact isOpen_empty
  exact ⟨⟨_, (IsEmbedding.piMap fun _ : Index ↦ hi.isEmbedding hg hf).comp
    (productOfMemOpens_isEmbedding (Ultrafilter ℕ))⟩⟩

private theorem not_tight : ¬CountablyTightSpace Y :=
  CompactHausdorff.containsBetaNat_not_countablyTight

private theorem not_radial : ¬RadialSpace Y := containsBetaNat_not_radialSpace

private theorem not_seq : ¬SequentialSpace Y :=
  fun _ ↦ not_tight CompactHausdorff.sequential_countablyTight

private theorem not_frechet : ¬FrechetUrysohnSpace Y := fun _ ↦ not_seq inferInstance
private theorem not_first : ¬FirstCountableTopology Y := fun _ ↦ not_seq inferInstance

private theorem not_weak : ¬WeaklyLocallyCompactSpace Y := by
  classical
  intro h
  let x : Y := fun _ ↦ ⟨0, 0⟩
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hx
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp ho _ hx
  let j (n : ℕ) : Index := ⟨{pure n}ᶜ, isClosed_singleton.isOpen_compl⟩
  have hi : Function.Injective j := by
    intro a b e
    have h' : ({pure a}ᶜ : Set (Ultrafilter ℕ)) = {pure b}ᶜ := congrArg SetLike.coe e
    exact Ultrafilter.pure_injective (singleton_injective (compl_injective h'))
  have : Infinite Index := Infinite.of_injective j hi
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  have he : (fun y : Y ↦ y i) '' K = univ := by
    refine eq_univ_of_forall fun a ↦ ⟨Function.update x i a, hU (hs ?_), Function.update_self ..⟩
    intro k hk
    rw [Function.update_of_ne (show k ≠ i from fun e ↦ hi (e ▸ hk))]
    exact (hu k hk).2
  have hk' := hk.image (continuous_apply i)
  rw [he] at hk'
  have : CompactSpace Level := ⟨hk'⟩
  exact not_para inferInstance

private theorem meagre : IsMeagre (univ : Set Y) := by
  let U (n : ℤ) := {x : Y | (x ⊥).h ≤ n}
  have hc (n : ℤ) : IsClosed (U n) := by
    have h : IsOpen {x : Level | n < x.h} := by
      refine isOpen_iff_isUpperSet.mpr ?_
      rintro x y (h | rfl) hx
      · exact lt_trans hx h
      · exact hx
    simpa [U, Set.preimage, Set.compl_ofPred] using
      (h.preimage (continuous_apply (A := fun _ : Index ↦ Level) ⊥)).isClosed_compl
  have hu (n : ℤ) : IsNowhereDense (U n) := by
    rw [IsNowhereDense, (hc n).closure_eq, eq_empty_iff_forall_notMem]
    intro x hx
    let y : Y := fun i ↦ ⟨max (x i).h n + 1, 0⟩
    have hy : y ⤳ x := specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show (x i).h < max (x i).h n + 1 by omega))
    have : max (x ⊥).h n + 1 ≤ n := (show y ∈ U n from
      interior_subset (hy.mem_open isOpen_interior hx))
    omega
  exact (isMeagre_iUnion fun n ↦ (hu n).isMeagre).mono
    fun x _ ↦ mem_iUnion.mpr ⟨(x ⊥).h, le_refl (x ⊥).h⟩

private structure Stair where
  seq : ℕ → ℤ

private instance : PartialOrder Stair :=
  PartialOrder.lift Stair.seq (by rintro ⟨a⟩ ⟨b⟩ h; exact congrArg Stair.mk h)

private instance : TopologicalSpace Stair := Topology.upperSet _
private instance : Topology.IsUpperSet Stair := ⟨rfl⟩

private instance : UltraconnectedSpace Stair :=
  ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨⟨x.seq ⊓ y.seq⟩, specializes_iff_le.mpr (show x.seq ⊓ y.seq ≤ x.seq from inf_le_left),
      specializes_iff_le.mpr (show x.seq ⊓ y.seq ≤ y.seq from inf_le_right)⟩

private def translate (s : ℕ → ℤ) (x : Stair) : Stair := ⟨x.seq + s⟩

private theorem translate_cont (s : ℕ → ℤ) : Continuous (translate s) :=
  continuous_def.mpr fun _ ho ↦ isOpen_iff_isUpperSet.mpr
    fun x y h hx ↦ isOpen_iff_isUpperSet.mp ho
      (show translate s x ≤ translate s y from add_le_add_left (show x.seq ≤ y.seq from h) s) hx

private instance : HomogeneousSpace Stair where
  out x y := by
    refine ⟨{
      toFun := translate (y.seq - x.seq)
      invFun := translate (x.seq - y.seq)
      left_inv := ?_
      right_inv := ?_
      continuous_toFun := translate_cont _
      continuous_invFun := translate_cont _ }, ?_⟩
    · rintro ⟨a⟩
      simp [translate, add_assoc]
    · rintro ⟨a⟩
      simp [translate, add_assoc]
    · change translate _ _ = _
      cases y
      simp [translate]

private theorem stair_open (x : Stair) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem not_lindelof : ¬LindelofSpace Stair := by
  intro h
  have hc : (univ : Set Stair) ⊆ ⋃ x, Ici x := fun x _ ↦ mem_iUnion.mpr ⟨x, self_mem_Ici⟩
  obtain ⟨s, hs, hcover⟩ := h.isLindelof_univ.elim_countable_subcover Ici stair_open hc
  obtain ⟨a, ha, _⟩ := mem_iUnion₂.mp (hcover (mem_univ ⟨0⟩))
  obtain ⟨f, rfl⟩ := hs.exists_eq_range ⟨a, ha⟩
  let y := Stair.mk fun n ↦ (f n).seq n - 1
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := mem_iUnion₂.mp (hcover (mem_univ y))
  exact (sub_one_lt ((f n).seq n)).not_ge (hn n)

private theorem not_separable : ¬SeparableSpace Stair := by
  rintro ⟨s, hs, hd⟩
  have : Nonempty Stair := ⟨⟨0⟩⟩
  obtain ⟨f, rfl⟩ := hs.exists_eq_range hd.nonempty
  let y := Stair.mk fun n ↦ (f n).seq n + 1
  obtain ⟨_, hn, n, rfl⟩ := hd.inter_open_nonempty _ (stair_open y) nonempty_Ici
  exact (lt_add_one ((f n).seq n)).not_ge (hn n)

public section

/-- TBE-OP-7311. Contains $βℕ$, ultraconnected, not weakly locally compact. -/
theorem op7311 : Curated100Frontier7311 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-8317. Contains $βℕ$, homogeneous, ultraconnected. -/
theorem op8317 : Curated100Frontier8317 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-8700. Contains $βℕ$, extremally disconnected and meagre. -/
theorem op8700 : Curated100Frontier8700 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, fun h ↦ h meagre⟩

/-- TBE-OP-9016. Contains $βℕ$, homogeneous, hyperconnected. -/
theorem op9016 : Curated100Frontier9016 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9519. Contractible, homogeneous, not paracompact. -/
theorem op9519 : Curated100Frontier9519 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_para⟩

/-- TBE-OP-9817. Homogeneous, simply connected, not countably paracompact. -/
theorem op9817 : Curated100Frontier9817 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyPara⟩

/-- TBE-OP-9847. Contractible, homogeneous, not countably metacompact. -/
theorem op9847 : Curated100Frontier9847 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-10043. Homogeneous, ultraconnected, not countably tight. -/
theorem op10043 : Curated100Frontier10043 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10047. Homogeneous, ultraconnected, not Fréchet–Urysohn. -/
theorem op10047 : Curated100Frontier10047 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_frechet⟩

/-- TBE-OP-10077. Contractible, homogeneous, not countably paracompact. -/
theorem op10077 : Curated100Frontier10077 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyPara⟩

/-- TBE-OP-10256. Homogeneous, ultraconnected, not first countable. -/
theorem op10256 : Curated100Frontier10256 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_first⟩

/-- TBE-OP-10306. Contractible, homogeneous, not metacompact. -/
theorem op10306 : Curated100Frontier10306 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-10382. Homogeneous, simply connected, not countably metacompact. -/
theorem op10382 : Curated100Frontier10382 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-10390. Homogeneous, ultraconnected, not hereditarily Lindelöf. -/
theorem op10390 : Curated100Frontier10390 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-10471. Homogeneous, ultraconnected, not hereditarily separable. -/
theorem op10471 : Curated100Frontier10471 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_separable CompactHausdorff.hereditarilySeparable_separable⟩

/-- TBE-OP-10485. Homogeneous, ultraconnected, not sequential. -/
theorem op10485 : Curated100Frontier10485 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-10600. Homogeneous, ultraconnected, not Lindelöf. -/
theorem op10600 : Curated100Frontier10600 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance, not_lindelof⟩

/-- TBE-OP-10665. Contains $βℕ$, homogeneous, strongly connected. -/
theorem op10665 : Curated100Frontier10665 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10676. Homogeneous, ultraconnected, not radial. -/
theorem op10676 : Curated100Frontier10676 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10741. Contains $βℕ$, extremally disconnected, homogeneous. -/
theorem op10741 : Curated100Frontier10741 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10856. Homogeneous, ultraconnected, not separable. -/
theorem op10856 : Curated100Frontier10856 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance, not_separable⟩

/-- TBE-OP-11031. Contractible, homogeneous, not coherent. -/
theorem op11031 : Curated100Frontier11031 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-11036. Homogeneous, simply connected, not coherent. -/
theorem op11036 : Curated100Frontier11036 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, incoherent⟩

end

end TopologyByExample.OpenProblems.Solutions.Levels

end _Consolidated_012

-- Source: LinearlyOrderedDisconnected.lean
section _Consolidated_013

/-!
# Linearly orderable spaces with an arc or a connected interval: four catalogue rows

A rigid linearly ordered space is totally path disconnected, and a linearly ordered space that is
meagre in itself is totally separated. This refutes

* TBE-OP-8322 (linearly orderable, rigid, not totally path disconnected);
* TBE-OP-9622, TBE-OP-9424, TBE-OP-9910 (linearly orderable, not of second category, not totally
  separated / totally disconnected / totally path disconnected).

The arguments are standard facts about ordered spaces; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-8322 fails: a rigid linearly ordered space is totally path disconnected. -/
theorem disproved8322 : ¬ Curated100Frontier8322 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  exact hn totallyPathDisconnectedSpace_of_rigidSpace

/-- TBE-OP-9622 fails: a linearly ordered space that is meagre in itself is totally
separated. -/
theorem disproved9622 : ¬ Curated100Frontier9622 := by
  rintro ⟨X, _, ⟨o, ho⟩, hm, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  exact hn (totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm))

/-- TBE-OP-9424 fails: a linearly ordered space that is meagre in itself is totally
disconnected. -/
theorem disproved9424 : ¬ Curated100Frontier9424 := by
  rintro ⟨X, _, ⟨o, ho⟩, hm, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  have := totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm)
  exact hn inferInstance

/-- TBE-OP-9910 fails: a linearly ordered space that is meagre in itself is totally path
disconnected. -/
theorem disproved9910 : ¬ Curated100Frontier9910 := by
  rintro ⟨X, _, ⟨o, ho⟩, hm, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  have := totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm)
  exact hn inferInstance

end TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected

end
end _Consolidated_013

-- Source: LocalBaseProfiles.lean
section _Consolidated_014

/-!
# Local bases and three forms of connectedness

Ultraconnectedness turns a σ-locally finite basis into a countable basis.
The fan of fences shows that constancy of continuous real functions does
not suffice. In a locally arc connected zero-dimensional space the components
form a locally finite basis, and every open set is closed.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.LocalBaseProfiles

open FrontierMined Spaces.FenceFan

/-- TBE-OP-7005. The fan is pseudocompact but has uncountably many isolated points. -/
public theorem op7005 : Curated100Frontier7005 :=
  ⟨Space, inferInstance, pseudocompactSpace, sigmaLocallyFiniteBase, not_secondCountableTopology⟩

/-- TBE-OP-7094. Ultraconnectedness forces second countability and hence ccc. -/
public theorem op7094 : ¬ Curated100Frontier7094 := by
  rintro ⟨X, _, _, _, h⟩
  have : SecondCountableTopology X := LocalBaseBounds.secondCountable
  exact h countableChainCondition_of_separableSpace

/-- TBE-OP-7095. Strong connectedness allows a disjoint open family indexed by sets of reals. -/
public theorem op7095 : Curated100Frontier7095 :=
  ⟨Space, inferInstance, sigmaLocallyFiniteBase, stronglyConnectedSpace,
    not_countableChainCondition⟩

/-- TBE-OP-7452. The connected components form a locally finite basis. -/
public theorem op7452 : ¬ Curated100Frontier7452 := by
  rintro ⟨X, _, _, _, h⟩
  exact h LocalBaseBounds.sigmaLocallyFiniteBase

/-- TBE-OP-7453. Every open set is a union of components with open complement. -/
public theorem op7453 : ¬ Curated100Frontier7453 := by
  rintro ⟨X, _, _, _, h⟩
  exact h LocalBaseBounds.extremallyDisconnected

/-- TBE-OP-8516. Second countability bounds the weight. -/
public theorem op8516 : ¬ Curated100Frontier8516 := by
  rintro ⟨X, _, _, _, h⟩
  have : SecondCountableTopology X := LocalBaseBounds.secondCountable
  exact h CompactHausdorff.secondCountable_weightAtMostContinuum

/-- TBE-OP-8749. Each arm contributes a distinct singleton to any basis. -/
public theorem op8749 : Curated100Frontier8749 :=
  ⟨Space, inferInstance, sigmaLocallyFiniteBase, stronglyConnectedSpace, not_weightAtMostContinuum⟩

/-- TBE-OP-9338. Pseudocompactness still permits weight above the continuum. -/
public theorem op9338 : Curated100Frontier9338 :=
  ⟨Space, inferInstance, pseudocompactSpace, sigmaLocallyFiniteBase, not_weightAtMostContinuum⟩

/-- TBE-OP-8807. The height-zero row prevents σ-compactness. -/
public theorem op8807 : Curated100Frontier8807 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_sigmaCompactSpace⟩

/-- TBE-OP-8879. The fan lacks a countable compact cover. -/
public theorem op8879 : Curated100Frontier8879 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    fun h ↦ not_sigmaCompactSpace h.1⟩

/-- TBE-OP-8919. The apex has no compact neighbourhood. -/
public theorem op8919 : Curated100Frontier8919 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    fun h ↦ not_weaklyLocallyCompactSpace h.2⟩

/-- TBE-OP-8928. An infinite row has no accumulation point. -/
public theorem op8928 : Curated100Frontier8928 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_compactSpace⟩

/-- TBE-OP-9002. Every tail contains a closed discrete row. -/
public theorem op9002 : Curated100Frontier9002 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-9003. The height-zero row is uncountable and closed discrete. -/
public theorem op9003 : Curated100Frontier9003 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_lindelofSpace⟩

/-- TBE-OP-9278. Apex neighbourhoods have noncompact closure. -/
public theorem op9278 : Curated100Frontier9278 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_locallyRelativelyCompactSpace⟩

/-- TBE-OP-9279. The fan fails even countable compactness. -/
public theorem op9279 : Curated100Frontier9279 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_seqCompactSpace⟩

/-- TBE-OP-9476. Paracompactness permits an uncountable closed discrete row. -/
public theorem op9476 : Curated100Frontier9476 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_sigmaCompactSpace⟩

/-- TBE-OP-9798. Edge points at height zero have no accumulation point. -/
public theorem op9798 : Curated100Frontier9798 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_limitPointCompact⟩

/-- TBE-OP-9940. No apex neighbourhood has compact closure. -/
public theorem op9940 : Curated100Frontier9940 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_locallyRelativelyCompactSpace⟩

/-- TBE-OP-9955. No compact set contains a tail. -/
public theorem op9955 : Curated100Frontier9955 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-9961. The fan is paracompact and fails the Lindelöf property. -/
public theorem op9961 : Curated100Frontier9961 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_lindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.LocalBaseProfiles

end _Consolidated_014

-- Source: LongCube.lean
section _Consolidated_015

/-!
# A large compact linear continuum

Use the lexicographic Hilbert cube construction of
`Spaces/LexicographicHilbertCube.lean` with an arbitrary long well-ordered
index set. The proof of density adapts the one in that file. Completeness
gives compactness and the intermediate value theorem gives fixed points.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.LongCube

open FrontierMined

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType
private def X := Lex (J → unitInterval)

private noncomputable instance : CompleteLinearOrder X :=
  inferInstanceAs (CompleteLinearOrder (Lex (J → unitInterval)))

private noncomputable instance : TopologicalSpace X := Preorder.topology _
private instance : OrderTopology X := ⟨rfl⟩

private instance : DenselyOrdered X := by
  constructor
  rintro a b ⟨n, hn, hab⟩
  obtain ⟨t, hat, htb⟩ := exists_between hab
  refine ⟨toLex (Function.update (fun k ↦ b k) n t), ⟨n, ?_, ?_⟩, ⟨n, ?_, ?_⟩⟩
  · intro j hj
    simpa [Function.update_of_ne hj.ne] using hn j hj
  · simpa using hat
  · intro j hj
    simp [Function.update_of_ne hj.ne]
  · simpa using htb

private instance : PreconnectedSpace X := by
  constructor
  simpa using (isPreconnected_Icc (a := (⊥ : X)) (b := ⊤))

private theorem size : ¬ #X ≤ 2 ^ 𝔠 := by
  have h : 2 ^ 𝔠 < #J := by
    rw [mk_ord_toType]
    exact Order.lt_succ _
  let f (i : J) : X := toLex (fun j ↦ if i = j then 1 else 0)
  have hf : Function.Injective f := by
    intro i j e
    by_contra hne
    have hh := congrFun (congrArg ofLex e) j
    simp [f,hne] at hh
  exact (h.trans_le (mk_le_of_injective hf)).not_ge

private theorem ordered : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  ⟨inferInstance,inferInstance⟩

private theorem fixed : FixedPointProperty X :=
  ⟨fun _ hf ↦ intermediate_value_univ₂ (a := ⊤) (b := ⊥) hf continuous_id le_top bot_le⟩

/-- TBE-OP-9497. The large linear continuum has the fixed point property. -/
public theorem op9497 : Curated100Frontier9497 :=
  ⟨X,inferInstance,fixed,ordered,size⟩

/-- TBE-OP-9710. The large linear continuum is countably compact. -/
public theorem op9710 : Curated100Frontier9710 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-9758. The large linear continuum is compact. -/
public theorem op9758 : Curated100Frontier9758 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-10239. The large linear continuum is connected. -/
public theorem op10239 : Curated100Frontier10239 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-10366. The large linear continuum is Lindelöf. -/
public theorem op10366 : Curated100Frontier10366 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-10367. The large linear continuum is σ-compact and locally compact. -/
public theorem op10367 : Curated100Frontier10367 :=
  ⟨X,inferInstance,ordered,⟨inferInstance,inferInstance⟩,size⟩

/-- TBE-OP-10495. The large linear continuum is σ-compact. -/
public theorem op10495 : Curated100Frontier10495 :=
  ⟨X,inferInstance,ordered,inferInstance,size⟩

end TopologyByExample.OpenProblems.Solutions.LongCube

end _Consolidated_015

-- Source: ManyOrigins.lean
section _Consolidated_016

/-!
# Large anticompact spaces

Split the extra point of the single-ultrafilter space into more than
`2 ^ 𝔠` origins. The isolated natural numbers remain dense. A compact set
meets only finitely many origins, and its projection is finite as well.
A second family uses the cocountable topology on the index set.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.ManyOrigins

open WithOrigins FrontierMined

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType

private theorem large : 2 ^ 𝔠 < #J := by
  rw [mk_ord_toType]
  exact Order.lt_succ _

private instance : Uncountable J := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large)

private abbrev B := SingleUltrafilter (hyperfilter ℕ)
private noncomputable abbrev p := SingleUltrafilter.point (hyperfilter ℕ)
private abbrev X := WithOrigins B p J
private noncomputable def j : J := Classical.arbitrary J

private instance : TotallySeparatedSpace B := SingleUltrafilter.totallySeparatedSpace_hyperfilter
private instance : AnticompactSpace B := SingleUltrafilter.anticompactSpace_hyperfilter

private theorem size : ¬ #X ≤ 2 ^ 𝔠 :=
  (large.trans_le (mk_le_of_injective (f := (origin : J → X)) origin_injective)).not_ge

private instance : AnticompactSpace X where
  finite_of_isCompact K hk := by
    have hp := AnticompactSpace.finite_of_isCompact _ (hk.image continuous_proj)
    have ho := finite_setOf_origin_mem hk
    refine ((hp.image (chart j)).union (ho.image origin)).subset ?_
    intro x hx
    obtain ⟨y,i,rfl⟩ := exists_mk x
    by_cases hy : y = p
    · subst y
      exact Or.inr ⟨i,hx,rfl⟩
    exact Or.inl ⟨y,⟨_,hx,rfl⟩,mk_eq_mk_of_ne hy j i⟩

private instance : TotallyDisconnectedSpace X := by
  constructor
  intro S _ hc
  have he : (proj '' S).Subsingleton :=
    (hc.image proj continuous_proj.continuousOn).subsingleton
  intro x hx y hy
  obtain ⟨a,i,rfl⟩ := exists_mk x
  obtain ⟨b,k,rfl⟩ := exists_mk y
  have hab : a = b := he (mem_image_of_mem proj hx) (mem_image_of_mem proj hy)
  subst b
  by_cases ha : a = p
  · subst a
    by_contra hne
    have sub : S ⊆ range (chart i : B → X) ∪ ({origin i} : Set X)ᶜ := by
      intro z _
      by_cases hz : z = origin i
      · exact Or.inl ⟨p,hz.symm⟩
      exact Or.inr hz
    obtain ⟨z,hz,⟨u,hu⟩,hn⟩ := hc _ _ (isOpen_range_chart i) isClosed_singleton.isOpen_compl
      sub ⟨_,hx,p,rfl⟩ ⟨_,hy,Ne.symm hne⟩
    apply hn
    subst z
    have h : u = p := he (mem_image_of_mem proj hz) (mem_image_of_mem proj hx)
    rw [h]
    rfl
  exact mk_eq_mk_of_ne ha i k

private noncomputable def D : Set X := proj ⁻¹' {p}ᶜ

private theorem countable_D : D.Countable := by
  apply (countable_range (chart j : B → X)).mono
  intro x hx
  obtain ⟨a,i,rfl⟩ := exists_mk x
  exact ⟨a,mk_eq_mk_of_ne hx j i⟩

private theorem dense_D : Dense D := by
  intro x
  obtain ⟨a,i,rfl⟩ := exists_mk x
  rw [mem_closure_iff]
  intro U hu hx
  by_cases h : a = p
  · subst a
    by_contra hn
    have eq : chart i ⁻¹' U = {p} := by
      ext b
      exact ⟨fun hb ↦ by_contra fun h' ↦ hn ⟨chart i b,hb,h'⟩,fun hb ↦ by
        rw [mem_singleton_iff] at hb
        subst b
        exact hx⟩
    apply SingleUltrafilter.not_isOpen_singleton_point (F := hyperfilter ℕ)
    rw [← eq]
    exact hu.preimage (continuous_chart i)
  exact ⟨_,hx,h⟩

private instance : SeparableSpace X := ⟨D,countable_D,dense_D⟩

private theorem not_cdh : ¬CountableDenseHomogeneousSpace X := by
  intro h
  obtain ⟨e,he⟩ := h.out D (insert (origin j) D) countable_D dense_D
    (countable_D.insert _) (dense_D.mono (subset_insert _ _))
  -- A homeomorphism preserves the set of isolated points.
  have isolated (x : X) (hx : x ∈ D) : IsOpen {x} := by
    obtain ⟨a,i,rfl⟩ := exists_mk x
    simpa only [image_singleton,chart_apply,proj_mk] using
      (isOpenMap_chart (p := p) i _ (SingleUltrafilter.isOpen_singleton_of_ne hx))
  obtain ⟨x,hx,he'⟩ := (show (origin j : X) ∈ e '' D by rw [he]; exact mem_insert _ _)
  have ho' := e.isOpenMap _ (isolated x hx)
  rw [image_singleton,he'] at ho'
  apply SingleUltrafilter.not_isOpen_singleton_point (F := hyperfilter ℕ)
  have h' := ho'.preimage (continuous_chart j)
  rw [show (chart j : B → X) ⁻¹' {origin j} = {p} from
    Set.ext fun x ↦ (chart_injective j).eq_iff] at h'
  exact h'

private instance : KCSquare X := kcSquare_of_t1Space_of_anticompactSpace
private instance : KCSpace X := kcSpace_of_kcSquare
private instance : UniqueSequentialLimitsSpace X := uniqueSequentialLimitsSpace_of_kcSpace
private instance : SequentiallyDiscreteSpace X := AnticompactSpace.sequentiallyDiscreteSpace

private abbrev Y := CocountableTopology J

private theorem big : ¬ #Y ≤ 2 ^ 𝔠 := by
  rw [mk_congr (WithTopology.equiv J (cocountableTopology J))]
  exact large.not_ge

private instance : HereditarilyLindelofSpace Y := CoverMore.cocountable J
private instance : SequentiallyDiscreteSpace Y := AnticompactSpace.sequentiallyDiscreteSpace


/-- TBE-OP-8068. Split the free ultrafilter into many origins. -/
public theorem op8068 : Curated100Frontier8068 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8476. Split the free ultrafilter into many origins. -/
public theorem op8476 : Curated100Frontier8476 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8683. Split the free ultrafilter into many origins. -/
public theorem op8683 : Curated100Frontier8683 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8965. Split the free ultrafilter into many origins. -/
public theorem op8965 : Curated100Frontier8965 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9194. Split the free ultrafilter into many origins. -/
public theorem op9194 : Curated100Frontier9194 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9195. Split the free ultrafilter into many origins. -/
public theorem op9195 : Curated100Frontier9195 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9284. Split the free ultrafilter into many origins. -/
public theorem op9284 : Curated100Frontier9284 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9715. Split the free ultrafilter into many origins. -/
public theorem op9715 : Curated100Frontier9715 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9761. Split the free ultrafilter into many origins. -/
public theorem op9761 : Curated100Frontier9761 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9810. Split the free ultrafilter into many origins. -/
public theorem op9810 : Curated100Frontier9810 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9879. Split the free ultrafilter into many origins. -/
public theorem op9879 : Curated100Frontier9879 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-10124. Split the free ultrafilter into many origins. -/
public theorem op10124 : Curated100Frontier10124 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-10242. Split the free ultrafilter into many origins. -/
public theorem op10242 : Curated100Frontier10242 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-8428. Use the cocountable topology on the index set. -/
public theorem op8428 : Curated100Frontier8428 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-8719. Use the cocountable topology on the index set. -/
public theorem op8719 : Curated100Frontier8719 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-8955. Use the cocountable topology on the index set. -/
public theorem op8955 : Curated100Frontier8955 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9174. Use the cocountable topology on the index set. -/
public theorem op9174 : Curated100Frontier9174 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9308. Use the cocountable topology on the index set. -/
public theorem op9308 : Curated100Frontier9308 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9478. Use the cocountable topology on the index set. -/
public theorem op9478 : Curated100Frontier9478 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9629. Use the cocountable topology on the index set. -/
public theorem op9629 : Curated100Frontier9629 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-10395. Use the cocountable topology on the index set. -/
public theorem op10395 : Curated100Frontier10395 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

end TopologyByExample.OpenProblems.Solutions.ManyOrigins

end _Consolidated_016

-- Source: NoetherianSemiregular.lean
section _Consolidated_017

/-!
# Noetherian semiregular spaces: thirteen catalogue questions

A Noetherian semiregular space has only finitely many open sets
(`TopologicalSpace.NoetherianSpace.finite_setOf_isOpen_of_semiregularSpace`). Such a space is
Alexandrov-discrete, second countable and Baire, so it is first countable, Fréchet–Urysohn,
sequential, radial, of countable tightness, hereditarily separable, separable, of weight at most
the continuum, a P-space and locally path connected, and it has a σ-locally finite base. This
answers TBE-OP-9070, 9729, 9731, 9767, 9805, 9870, 10228, 10504, 10605, 10606, 10618, 11008 and
11066 negatively.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NoetherianSemiregular

open FrontierMined CompactHausdorff

/-- TBE-OP-9729. A Noetherian semiregular space is first countable. -/
theorem op9729 : ¬Curated100Frontier9729 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9731. A Noetherian semiregular space is Fréchet–Urysohn. -/
theorem op9731 : ¬Curated100Frontier9731 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9870. A Noetherian semiregular space is sequential. -/
theorem op9870 : ¬Curated100Frontier9870 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9767. A Noetherian semiregular space has countable tightness. -/
theorem op9767 : ¬Curated100Frontier9767 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h sequential_countablyTight

/-- TBE-OP-10228. A Noetherian semiregular space is radial. -/
theorem op10228 : ¬Curated100Frontier10228 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h frechetUrysohn_radial

/-- TBE-OP-9805. A Noetherian semiregular space is Alexandrov-discrete. -/
theorem op9805 : ¬Curated100Frontier9805 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.alexandrovDiscrete_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-10504. A Noetherian semiregular space is hereditarily separable: it is second
countable, and so is each of its subspaces. -/
theorem op10504 : ¬Curated100Frontier10504 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h ⟨fun _ ↦ inferInstance⟩

/-- TBE-OP-10605. A Noetherian semiregular space is separable. -/
theorem op10605 : ¬Curated100Frontier10605 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-10606. A Noetherian semiregular space has weight at most the continuum: its open sets
form a finite base. -/
theorem op10606 : ¬Curated100Frontier10606 := by
  rintro ⟨X, _, _, _, h⟩
  exact h ⟨⟨_, isTopologicalBasis_opens,
    (NoetherianSpace.finite_setOf_isOpen_of_semiregularSpace.countable.le_aleph0).trans
      Cardinal.aleph0_le_continuum⟩⟩

/-- TBE-OP-10618. A Noetherian semiregular space is a Baire space. -/
theorem op10618 : ¬Curated100Frontier10618 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.baireSpace_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9070. A Noetherian semiregular space has a σ-locally finite base. -/
theorem op9070 : ¬Curated100Frontier9070 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-11008. A Noetherian semiregular space is a P-space. -/
theorem op11008 : ¬Curated100Frontier11008 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.alexandrovDiscrete_of_semiregularSpace (X := X)
  exact h alexandrov_pSpace

/-- TBE-OP-11066. A Noetherian semiregular space is locally path connected. -/
theorem op11066 : ¬Curated100Frontier11066 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.alexandrovDiscrete_of_semiregularSpace (X := X)
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.NoetherianSemiregular

end
end _Consolidated_017

-- Source: OrderedSumFrontier.lean
section _Consolidated_018

/-!
# The ordered sum of the double arrow and a closed interval

Countable dense homogeneity fails on the interval summand. The compact
double arrow obstructs even submetrizability of the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.OrderedSumFrontier

open FrontierMined TopologicalSpace
open scoped unitInterval

/-- TBE-OP-10633. The two compact ordered summands account for the two obstructions. -/
theorem row10633 : Curated100Frontier10633 := by
  refine ⟨DoubleArrow ⊕ I, inferInstance, ?_, ?_, ?_⟩
  · obtain ⟨o, ho⟩ := DoubleArrow.completeOrderWitness
    exact CompactHausdorff.sum_linearlyOrderable_iff_of_compact.mpr
      ⟨⟨o.toLinearOrder, ho⟩, ⟨inferInstance, inferInstance⟩⟩
  · intro h
    exact PolishSpaces.unitInterval_not_countableDenseHomogeneous
      (PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial.mp h).2
  intro h
  have := (Factors.sum_submetric_iff.mp h).1
  exact DoubleArrow.not_metrizableSpace
    metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace

/-- TBE-OP-9918. A non-submetrizable sum is in particular nonmetrizable. -/
theorem row9918 : Curated100Frontier9918 := by
  obtain ⟨X, t, ho, hc, hs⟩ := row10633
  exact ⟨X, t, ho, hc, fun _ ↦ hs SubmetrizableSpace.of_metrizableSpace⟩

end TopologyByExample.OpenProblems.Solutions.OrderedSumFrontier

end
end _Consolidated_018
