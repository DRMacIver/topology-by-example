/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.ForbiddenTriples.SeparationTransitive
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArmTailBooleanGroup
public import TopologyByExample.Spaces.CantorCocountableExtension
public import TopologyByExample.Spaces.CoarseBetaSpace
public import TopologyByExample.Spaces.CocompactRationals
public import TopologyByExample.Spaces.CodedOmegaOneDeleted
public import TopologyByExample.Spaces.ConeSeq
public import TopologyByExample.Spaces.CosetNoetherian
public import TopologyByExample.Spaces.CountableClosureDeleted
public import TopologyByExample.Spaces.CountableClosureLine
public import TopologyByExample.Spaces.CountableClosureRefinement
public import TopologyByExample.Spaces.CountablyClosedCantor
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DoubledBetaNat
public import TopologyByExample.Spaces.EnatDoubleArrow
import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.HistoryTree
import TopologyByExample.Spaces.IntervalFan
public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen
public import TopologyByExample.Spaces.LeafChain
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOneTailPoint
public import TopologyByExample.Spaces.OmegaOneTailSpace
public import TopologyByExample.Spaces.OmegaOneUpperPlusPoint
public import TopologyByExample.Spaces.OpcSequentialFan
public import TopologyByExample.Spaces.ParityGroup
public import TopologyByExample.Spaces.PointedCofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.RationalSlopeErdos
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.SeqReal
public import TopologyByExample.Spaces.SparseSpikes
public import TopologyByExample.Spaces.ThetaSpace
public import TopologyByExample.Spaces.ThinGrid
public import TopologyByExample.Spaces.UltrafilterCantorSum
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Spaces.WithGenericPoint
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AnticompactRadialPSpace
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompatibleGroupSeparation
import TopologyByExample.Theorems.CompletelyRegularPseudocompactBaire
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetWellFiltered
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HewittSequential
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.LowerSetWellOrder
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderTopologyNotMeagre
public import TopologyByExample.Theorems.OrderableGroupParacompact
public import TopologyByExample.Theorems.PSpaceParacompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudocompactBaire
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.RectangleIVT
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallSetTopology
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TotallyDisconnectedConeFixedPoint
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCorkscrewTree
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeFixedPoint
import TopologyByExample.Theorems.UniformConeTransfers
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public import TopologyByExample.Slices.FiniteT0.FixedPointModelsPart01

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard06`

Consolidated from 60 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ExploitAudit/CuratedUniformUltrafilter.lean
section _Consolidated_001

/-!
# Curated frontier rows witnessed by Countably incomplete uniform ultrafilter topology on ω₁ × ℕ

Each row below asks for a space with three listed properties; the space
`TopologyByExample.UniformUltrafilterOmegaOne` has them, by its recorded properties and the
library's implication theorems.

Found by the leaderboard-exploit audit: the row was already witnessed by a space of the library.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUniformUltrafilter

open TopologyByExample.OpenProblems.FrontierMined


theorem derive9642 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.HomogeneousSpace X) (h2 : ¬(TopologicalSpace.SeparableSpace X)) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(TopologicalSpace.SeparableSpace X)) := by
  exact ⟨h0, h1, h2⟩

/-- TBE-OP-9642: witnessed by Countably incomplete uniform ultrafilter topology on ω₁ × ℕ (content
space `uniform-ultrafilter-omega1`). -/
theorem op9642 : Curated100Frontier9642 :=
  ⟨TopologyByExample.UniformUltrafilterOmegaOne, inferInstance,
    derive9642 TopologyByExample.UniformUltrafilterOmegaOne
        TopologyByExample.UniformUltrafilterOmegaOne.biconnectedSpace
        TopologyByExample.UniformUltrafilterOmegaOne.homogeneousSpace
        TopologyByExample.UniformUltrafilterOmegaOne.not_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUniformUltrafilter

end
end _Consolidated_001

-- Source: FinsetArmTails.lean
section _Consolidated_002

/-!
# A compact homogeneous space that is not core-compact (used for TBE-OP-10374)

The points are the finite subsets of `ℕ × ℕ`, a Boolean group under symmetric difference `∆`.
For `i n : ℕ` the *arm tail* `A i n` consists of `∅` and the singletons `{(i, j)}` with `n ≤ j`.
The closed subbasic sets are the translates `{x | a ∆ x ∈ B}` with `B = {∅}` or `B = A i n`;
the topology is generated by their complements.

* Translations `x ↦ g ∆ x` permute the subbasis, so the space is homogeneous.
* Every closed subbasic set `{x | a ∆ x ∈ B}` contains its centre `a` and lies in
  `{x | (a ∆ x).card ≤ 1}`; two such sets with different centres meet in a finite set. By
  Alexander's subbasis theorem the space is compact.
* Every basic open set containing `{(0, 0)}` contains a tail of some arm `{(i, j)}`, `j ≥ N`.
  The complements of the arm tails `A i n`, `n : ℕ`, cover the open set `{∅}ᶜ`, but finitely
  many of them miss a tail of the arm `i`. So no neighbourhood of `{(0, 0)}` is way below `{∅}ᶜ`.

A compact space is locally relatively compact, so this witness answers TBE-OP-10374. The same
space also gives an alternative proof of TBE-OP-9518 (`curated100Frontier9518`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Solutions.FinsetArmTails

/-- The points of the witness: finite subsets of `ℕ × ℕ`. -/
abbrev Pt : Type := Finset (ℕ × ℕ)

/-- The arm tail `A i n`: the empty set together with the singletons `{(i, j)}`, `n ≤ j`. -/
def armTail (i n : ℕ) : Set Pt := {x | x = ∅ ∨ ∃ j, n ≤ j ∧ x = {(i, j)}}

/-- The closed sets that are translated to form the closed subbasis. -/
def baseClosed : Set (Set Pt) := {{∅}} ∪ range fun p : ℕ × ℕ ↦ armTail p.1 p.2

/-- The open subbasis: complements of translates of the base closed sets. -/
def subbasis : Set (Set Pt) := {s | ∃ a : Pt, ∃ B ∈ baseClosed, s = {x | a ∆ x ∈ B}ᶜ}

/-- The topology generated by `subbasis`. -/
@[instance_reducible] def topology : TopologicalSpace Pt := generateFrom subbasis

attribute [local instance] topology

/-- Every base closed set contains `∅`. -/
theorem empty_mem_of_mem_baseClosed {B : Set Pt} (hB : B ∈ baseClosed) : (∅ : Pt) ∈ B := by
  rcases hB with rfl | ⟨p, rfl⟩
  · exact mem_singleton _
  · exact Or.inl rfl

/-- Every member of a base closed set has at most one element. -/
theorem card_le_one_of_mem_baseClosed {B : Set Pt} (hB : B ∈ baseClosed) {x : Pt} (hx : x ∈ B) :
    x.card ≤ 1 := by
  rcases hB with rfl | ⟨p, rfl⟩
  · rw [mem_singleton_iff.1 hx]; simp
  · rcases hx with rfl | ⟨j, -, rfl⟩ <;> simp

/-- Two "stars" `{x | (a ∆ x).card ≤ 1}` with different centres meet in a finite set. -/
theorem finite_star_inter {a b : Pt} (hab : a ≠ b) :
    {x : Pt | (a ∆ x).card ≤ 1 ∧ (b ∆ x).card ≤ 1}.Finite := by
  classical
  refine ((((a ∆ b).powerset.image fun s ↦ a ∆ s) : Finset Pt) : Set Pt).toFinite.subset ?_
  rintro x ⟨hs, ht⟩
  rw [Finset.mem_coe, Finset.mem_image]
  refine ⟨a ∆ x, Finset.mem_powerset.2 fun p hp ↦ ?_, symmDiff_symmDiff_cancel_left a x⟩
  by_cases hpt : p ∈ b ∆ x
  · exfalso
    have hst : a ∆ x = b ∆ x := by
      ext q
      constructor
      · intro hq
        rw [Finset.card_le_one.1 hs q hq p hp]; exact hpt
      · intro hq
        rw [Finset.card_le_one.1 ht q hq p hpt]; exact hp
    exact hab (symmDiff_left_injective x hst)
  · simp only [Finset.mem_symmDiff] at hp hpt ⊢
    tauto

/-- Every closed subbasic set contains its centre and lies in the star of its centre. -/
theorem subbasis_compl {s : Set Pt} (hs : s ∈ subbasis) :
    ∃ a : Pt, a ∉ s ∧ ∀ x ∉ s, (a ∆ x).card ≤ 1 := by
  obtain ⟨a, B, hB, rfl⟩ := hs
  refine ⟨a, ?_, fun x hx ↦ ?_⟩
  · simp only [mem_compl_iff, mem_ofPred_eq, symmDiff_self, not_not]
    exact empty_mem_of_mem_baseClosed hB
  · simp only [mem_compl_iff, mem_ofPred_eq, not_not] at hx
    exact card_le_one_of_mem_baseClosed hB hx

/-- The witness is compact, by Alexander's subbasis theorem. -/
theorem compactSpace : CompactSpace Pt := by
  classical
  refine compactSpace_generateFrom rfl fun P hPS hP ↦ ?_
  have hcov (x : Pt) : ∃ p ∈ P, x ∈ p := by
    have : x ∈ ⋃₀ P := hP ▸ mem_univ x
    exact this
  obtain ⟨p₀, hp₀P, -⟩ := hcov ∅
  obtain ⟨a, ha, haS⟩ := subbasis_compl (hPS hp₀P)
  obtain ⟨p₁, hp₁P, hap₁⟩ := hcov a
  obtain ⟨b, hb, hbS⟩ := subbasis_compl (hPS hp₁P)
  have hab : a ≠ b := by rintro rfl; exact hb hap₁
  choose! q hqP hq using hcov
  let E : Set Pt := {x | (a ∆ x).card ≤ 1 ∧ (b ∆ x).card ≤ 1}
  have hE : E.Finite := finite_star_inter hab
  refine ⟨{p₀, p₁} ∪ q '' E, ?_, ((toFinite _).union (hE.image q)), ?_⟩
  · rintro p ((rfl | rfl) | ⟨x, -, rfl⟩)
    · exact hp₀P
    · exact hp₁P
    · exact hqP x
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx₀ : x ∈ p₀
    · exact ⟨p₀, Or.inl (Or.inl rfl), hx₀⟩
    by_cases hx₁ : x ∈ p₁
    · exact ⟨p₁, Or.inl (Or.inr rfl), hx₁⟩
    exact ⟨q x, Or.inr ⟨x, ⟨haS x hx₀, hbS x hx₁⟩, rfl⟩, hq x⟩

/-- Translation by `g` maps the subbasis into itself. -/
theorem continuous_translate (g : Pt) : Continuous fun x : Pt ↦ g ∆ x := by
  refine continuous_generateFrom_iff.2 ?_
  rintro s ⟨a, B, hB, rfl⟩
  refine isOpen_generateFrom_of_mem ⟨a ∆ g, B, hB, ?_⟩
  ext x
  simp [symmDiff_assoc]

/-- Translation by `g` as a homeomorphism. -/
def translate (g : Pt) : Pt ≃ₜ Pt where
  toFun x := g ∆ x
  invFun x := g ∆ x
  left_inv x := symmDiff_symmDiff_cancel_left g x
  right_inv x := symmDiff_symmDiff_cancel_left g x
  continuous_toFun := continuous_translate g
  continuous_invFun := continuous_translate g

/-- The witness is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace Pt :=
  ⟨fun x y ↦ ⟨translate (x ∆ y), by
    change (x ∆ y) ∆ x = y
    rw [symmDiff_comm x y, symmDiff_assoc, symmDiff_self, symmDiff_bot]⟩⟩

/-- The empty set is neutral for symmetric difference. -/
theorem emptySymmDiff (x : Pt) : (∅ : Pt) ∆ x = x := bot_symmDiff x

/-- Every open subbasic set contains a tail of every arm but one. -/
theorem exists_arm_tail_subset {s : Set Pt} (hs : s ∈ subbasis) :
    ∃ i₀ N : ℕ, ∀ i j : ℕ, i ≠ i₀ → N ≤ j → ({(i, j)} : Pt) ∈ s := by
  classical
  obtain ⟨a, B, hB, rfl⟩ := hs
  by_cases ha : a = ∅
  · subst ha
    rcases hB with rfl | ⟨⟨i₀, n⟩, rfl⟩
    · exact ⟨0, 0, fun i j _ _ ↦ by simp⟩
    · refine ⟨i₀, 0, fun i j hi _ ↦ ?_⟩
      simp only [mem_compl_iff, mem_ofPred_eq, armTail, emptySymmDiff, not_or,
        not_exists, not_and]
      refine ⟨by simp, fun k _ h ↦ hi ?_⟩
      have := Finset.singleton_injective h
      exact congrArg Prod.fst this
  · refine ⟨0, a.sup Prod.snd + 1, fun i j _ hj hmem ↦ ?_⟩
    simp only [mem_ofPred_eq] at hmem
    have hcard := card_le_one_of_mem_baseClosed hB hmem
    have hpa : (i, j) ∉ a := fun h ↦ by
      have := Finset.le_sup (f := Prod.snd) h
      simp only at this
      omega
    obtain ⟨q, hq⟩ := Finset.ne_empty_iff_nonempty.1 ha
    have hqa : q ∈ a ∆ {(i, j)} := by
      rw [Finset.mem_symmDiff]
      exact Or.inl ⟨hq, fun h ↦ hpa (Finset.mem_singleton.1 h ▸ hq)⟩
    have hpa' : (i, j) ∈ a ∆ {(i, j)} := by
      rw [Finset.mem_symmDiff]
      exact Or.inr ⟨Finset.mem_singleton_self _, hpa⟩
    have := Finset.card_le_one.1 hcard q hqa (i, j) hpa'
    exact hpa (this ▸ hq)

/-- Every open set containing `{(0, 0)}` contains a tail of some arm. -/
theorem exists_arm_tail_of_mem_nhds {V : Set Pt} (hV : IsOpen V) (hx : ({(0, 0)} : Pt) ∈ V) :
    ∃ i N : ℕ, ∀ j : ℕ, N ≤ j → ({(i, j)} : Pt) ∈ V := by
  classical
  obtain ⟨W, ⟨f, ⟨hf, hfS⟩, rfl⟩, -, hWV⟩ :=
    (isTopologicalBasis_of_subbasis rfl).exists_subset_of_mem_open hx hV
  have hex : ∀ s ∈ f, ∃ i₀ N : ℕ, ∀ i j : ℕ, i ≠ i₀ → N ≤ j → ({(i, j)} : Pt) ∈ s :=
    fun s hs ↦ exists_arm_tail_subset (hfS hs)
  choose! i₀ N hN using hex
  let F := hf.toFinset
  refine ⟨(F.image i₀).sup id + 1, F.sup N, fun j hj ↦ hWV fun s hs ↦ ?_⟩
  refine hN s hs _ _ ?_ ((Finset.le_sup (f := N) (hf.mem_toFinset.2 hs)).trans hj)
  intro h
  have h2 : i₀ s ≤ (F.image i₀).sup id :=
    Finset.le_sup (f := id) (Finset.mem_image_of_mem i₀ (hf.mem_toFinset.2 hs))
  omega

/-- The witness is not core-compact. -/
theorem not_coreCompactSpace : ¬ CoreCompactSpace Pt := by
  classical
  intro h
  have hU : IsOpen ({∅}ᶜ : Set Pt) := by
    refine isOpen_generateFrom_of_mem ⟨∅, {∅}, Or.inl rfl, ?_⟩
    ext x; simp
  obtain ⟨V, hVo, hxV, hVU, hway⟩ :=
    h.exists_wayBelowOpen _ hU {(0, 0)} (by simp)
  obtain ⟨i, M, hM⟩ := exists_arm_tail_of_mem_nhds hVo hxV
  let G : ℕ → Set Pt := fun n ↦ (armTail i n)ᶜ
  have hGo (n : ℕ) : IsOpen (G n) := by
    refine isOpen_generateFrom_of_mem ⟨∅, armTail i n, Or.inr ⟨(i, n), rfl⟩, ?_⟩
    ext x; simp [G, emptySymmDiff]
  have hcov : ({∅}ᶜ : Set Pt) ⊆ ⋃₀ range G := by
    intro x hx
    by_cases hex : ∃ j, x = {(i, j)}
    · obtain ⟨j, rfl⟩ := hex
      refine ⟨G (j + 1), ⟨j + 1, rfl⟩, ?_⟩
      simp only [G, armTail, mem_compl_iff, mem_ofPred_eq, not_or, not_exists, not_and]
      refine ⟨by simp, fun k hk h ↦ ?_⟩
      have := congrArg Prod.snd (Finset.singleton_injective h)
      simp only at this
      omega
    · refine ⟨G 0, ⟨0, rfl⟩, ?_⟩
      simp only [G, armTail, mem_compl_iff, mem_ofPred_eq, not_or, not_exists, not_and]
      exact ⟨hx, fun k _ h ↦ hex ⟨k, h⟩⟩
  obtain ⟨ℱ, hℱG, hℱ, hVℱ⟩ := hway (range G) (by rintro _ ⟨n, rfl⟩; exact hGo n) hcov
  have hidx : ∀ s ∈ ℱ, ∃ n, G n = s := fun s hs ↦ hℱG hs
  choose! n hn using hidx
  obtain ⟨K, hK⟩ := (hℱ.image n).bddAbove
  obtain ⟨s, hsℱ, hjs⟩ := hVℱ (hM (max K M) (le_max_right _ _))
  have hnK : n s ≤ max K M := (hK ⟨s, hsℱ, rfl⟩).trans (le_max_left _ _)
  rw [← hn s hsℱ] at hjs
  exact hjs (Or.inr ⟨max K M, hnK, rfl⟩)

/-- An alternative proof of TBE-OP-9518: the finite subsets of `ℕ × ℕ` with the topology above form
a compact homogeneous space that is not core-compact. -/
theorem curated100Frontier9518 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9518 :=
  ⟨Pt, topology, compactSpace, homogeneousSpace, not_coreCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.FinsetArmTails

end
end _Consolidated_002

-- Source: FixedPointDowker.lean
section _Consolidated_003

/-!
# A Dowker space with the fixed-point property

The interval fan over the marked Balogh space is normal and has the fixed-point property.
Its closed base rules out countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.FixedPointDowker

open FrontierMined

/-- The marked Balogh space is totally path disconnected. -/
theorem op9634 : Curated100Frontier9634 :=
  (by
    exact ⟨IntervalFan MarkedBalogh.Space, inferInstance, IntervalFan.fixedPointProperty,
      IntervalFan.normal, fun h ↦ MarkedBalogh.not_countablyMetacompact
        IntervalFan.base_countablyMetacompact⟩)

end TopologyByExample.OpenProblems.Solutions.FixedPointDowker

end
end _Consolidated_003

-- Source: HomogeneousFixedPoint.lean
section _Consolidated_004

/-!
# Homogeneous spaces with the fixed-point property are T₁

The fixed-point property gives a closed singleton. Homogeneity carries it to every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousFixedPoint

open FrontierMined

/-- This excludes the requested non-T₁ example. -/
theorem op9615 : ¬Curated100Frontier9615 := by
  rintro ⟨X, t, hf, hh, hn⟩
  exact ForbiddenTriples.s7_1 X hh FixedPointProperty.hasClosedPoint hn

end TopologyByExample.OpenProblems.Solutions.HomogeneousFixedPoint

end
end _Consolidated_004

-- Source: TbeOp10008.lean
section _Consolidated_005

/-!
# A `P`-space of cardinality `𝔠` that is not radial (TBE-OP-10008)

The grid `ω₁ × ω₁` with an apex whose neighbourhoods have small complements, together with
continuum many isolated points (`TopologyByExample.ThinGrid.Space`), is a `P`-space of cardinality
`𝔠` that is not radial.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10008

open ThinGrid in
/-- TBE-OP-10008 has a positive answer: the grid `ω₁ × ω₁` with an apex whose neighbourhoods have
small complements, together with continuum many isolated points, is a `P`-space of cardinality
`𝔠` that is not radial. -/
theorem curated100Frontier10008 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10008 :=
  ⟨Space, inferInstance, card, pSpace, notRadial⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10008

end
end _Consolidated_005

-- Source: TbeOp10011.lean
section _Consolidated_006

/-!
# A compact homogeneous space that is not locally compact (TBE-OP-10011)

The rationals with the cocompact topology (`TopologyByExample.CocompactRationals`) are
compact, homogeneous and locally relatively compact, and not locally compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10011

/-- `TBE-OP-10011`: there is a compact homogeneous space that is not locally compact. -/
theorem curated100Frontier10011 : OpenProblems.FrontierMined.Curated100Frontier10011 :=
  ⟨CocompactRationals, inferInstance, inferInstance, CocompactRationals.homogeneousSpace,
    CocompactRationals.not_locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10011

end
end _Consolidated_006

-- Source: TbeOp10013.lean
section _Consolidated_007

/-!
# A strongly connected Hausdorff space containing `βℕ` (TBE-OP-10013)

The ultrafilter corkscrew tree over `βℕ` is Hausdorff and strongly connected (every continuous
real-valued function is constant), and its stage-`0` copy of the base is a closed embedding of
`βℕ`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10013

open OpenProblems.FrontierMined

/-- TBE-OP-10013: some Hausdorff, strongly connected space contains a copy of `βℕ`. -/
theorem curated100Frontier10013 : Curated100Frontier10013 :=
  ⟨UltrafilterCorkscrewTree (Ultrafilter ℕ), inferInstance,
    ⟨⟨_, UltrafilterCorkscrewTree.isClosedEmbedding_base.isEmbedding⟩⟩,
    UltrafilterCorkscrewTree.stronglyConnectedSpace, UltrafilterCorkscrewTree.t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10013

end
end _Consolidated_007

-- Source: TbeOp10020.lean
section _Consolidated_008

/-!
# A scattered space with the fixed-point property that is not simply connected (TBE-OP-10020)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` has the fixed-point
property and is not simply connected; finite `T₀` spaces are scattered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10020

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10020 has a positive answer. -/
theorem curated100Frontier10020 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10020 :=
  ⟨fppCircleElevenCode.Space, inferInstance, fppCircleEleven_fixedPointProperty,
    inferInstance, fppCircleEleven_not_simplyConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10020

end
end _Consolidated_008

-- Source: TbeOp10027.lean
section _Consolidated_009

/-!
# A hereditarily separable, sequentially discrete space that is not σ-compact (TBE-OP-10027)

The real line refined by deleting sets with countable closure (`TopologyByExample.SeqReal`) is
hereditarily separable and sequentially discrete, and it is not σ-compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10027

/-- TBE-OP-10027 holds: a hereditarily separable, sequentially discrete space that is not
σ-compact. -/
theorem curated100Frontier10027 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10027 :=
  ⟨SeqReal, inferInstance, SeqReal.hereditarilySeparableSpace,
    SeqReal.sequentiallyDiscreteSpace, SeqReal.not_sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10027

end
end _Consolidated_009

-- Source: TbeOp10030.lean
section _Consolidated_010

/-!
# A simply connected KC-space whose square is not KC (TBE-OP-10030)

Let `X = ℚ × [0, 1)` and let `X*` be its one-point compactification.

* `X` is metrizable, so `X*` is a KC-space (one-point compactifications of sequential KC-spaces
  are KC).
* `X*` is contractible: the homotopy `H_t(q, s) = (q, 1 - (1 - s)(1 - t))` for `t < 1`, with
  `H_1 ≡ ∞` and `H_t(∞) = ∞`, is continuous, because a compact subset of `X` has its second
  coordinates bounded by some `M < 1` and `H_t(q, s)` lies in it only if `t, s ≤ M`. Hence `X*`
  is simply connected.
* `X*` is not Hausdorff, since `X` is not locally compact (`ℚ` is not). A compact space with KC
  square is Hausdorff, so `X*` does not have a KC square.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10030

/-- The half-open unit interval. -/
abbrev J : Type := Set.Ico (0 : ℝ) 1

/-- The base space `ℚ × [0, 1)`. -/
abbrev X : Type := ℚ × J

/-- The witness: the one-point compactification of `ℚ × [0, 1)`. -/
abbrev Space : Type := OnePoint X

/-- The deformation of the second coordinate: `1 - (1 - s)(1 - t)`. -/
def push (s t : ℝ) : ℝ := 1 - (1 - s) * (1 - t)

/-- The deformation stays in `[0, 1)` for `t < 1`. -/
theorem pushMem {s t : ℝ} (hs : s ∈ Ico (0 : ℝ) 1) (ht0 : 0 ≤ t) (ht : t < 1) :
    push s t ∈ Ico (0 : ℝ) 1 := by
  obtain ⟨hs0, hs1⟩ := hs
  simp only [push, mem_Ico]
  constructor <;> nlinarith [mul_nonneg (sub_nonneg.2 hs1.le) (sub_nonneg.2 ht.le),
    mul_pos (sub_pos.2 hs1) (sub_pos.2 ht)]

/-- The contracting homotopy, as a function. -/
noncomputable def homotopyFun (z : unitInterval × Space) : Space :=
  z.2.elim ∞ fun x => if ht : (z.1 : ℝ) < 1 then
    (((x.1, ⟨push x.2 z.1, pushMem x.2.property (unitInterval.nonneg z.1) ht⟩) : X) : Space) else ∞

/-- The second coordinates of a compact subset of `X` are bounded below `1`. -/
theorem existsBound {K : Set X} (hK : IsCompact K) :
    ∃ M : ℝ, M < 1 ∧ ∀ x ∈ K, ((x.2 : ℝ)) ≤ M := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact ⟨0, one_pos, fun x hx => hx.elim⟩
  obtain ⟨x0, hx0, hmax⟩ := hK.exists_isMaxOn hne
    (continuous_subtypeVal.comp continuous_snd).continuousOn
  exact ⟨(x0.2 : ℝ), x0.2.property.2, fun x hx => hmax hx⟩

/-- A point of `X` whose image lies in `K` has both coordinates controlled. -/
theorem escape {K : Set X} {M : ℝ} (hM : ∀ x ∈ K, (x.2 : ℝ) ≤ M) (t : unitInterval) (x : X)
    (h : homotopyFun (t, (x : Space)) ∈ ((↑) : X → Space) '' K) :
    (t : ℝ) ≤ M ∧ (x.2 : ℝ) ≤ M ∧ x.1 ∈ Prod.fst '' K := by
  by_cases ht : (t : ℝ) < 1
  · have h' : (((x.1, ⟨push x.2 t, pushMem x.2.property (unitInterval.nonneg t) ht⟩) : X) : Space) ∈
        ((↑) : X → Space) '' K := by
      simpa [homotopyFun, ht] using h
    obtain ⟨y, hyK, hy⟩ := h'
    rw [OnePoint.coe_injective hy] at hyK
    have hb := hM _ hyK
    simp only [push] at hb
    obtain ⟨hs0, hs1⟩ := x.2.property
    have ht0 := unitInterval.nonneg t
    refine ⟨by nlinarith [mul_nonneg hs0 (sub_nonneg.2 ht.le)],
      by nlinarith [mul_nonneg ht0 (sub_nonneg.2 hs1.le)], ⟨_, hyK, rfl⟩⟩
  · simp [homotopyFun, ht] at h

/-- A point outside `coe '' K` lies in the basic neighbourhood of `∞` determined by `K`. -/
theorem memBasic {K : Set X} {w : Space} (hw : w ∉ ((↑) : X → Space) '' K) :
    w ∈ ((↑) : X → Space) '' Kᶜ ∪ {∞} := by
  induction w using OnePoint.rec with
  | infty => exact Or.inr rfl
  | coe x => exact Or.inl ⟨x, fun hx => hw ⟨x, hx, rfl⟩, rfl⟩

/-- The homotopy is continuous. -/
theorem continuousHomotopyFun : Continuous homotopyFun := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t0, p0⟩
  induction p0 using OnePoint.rec with
  | infty =>
    change Tendsto homotopyFun (𝓝 (t0, ∞)) (𝓝 ∞)
    unfold Tendsto
    rw [OnePoint.le_nhds_infty]
    intro K _ hKc
    rw [Filter.mem_map]
    obtain ⟨M, hM1, hM⟩ := existsBound hKc
    let L : Set J := {s | (s : ℝ) ≤ M}
    have hL : IsCompact L := by
      rw [Subtype.isCompact_iff]
      have : ((↑) : J → ℝ) '' L = Icc 0 M := by
        ext r
        constructor
        · rintro ⟨s, hs, rfl⟩
          exact ⟨s.property.1, hs⟩
        · intro hr
          exact ⟨⟨r, hr.1, lt_of_le_of_lt hr.2 hM1⟩, hr.2, rfl⟩
      rw [this]
      exact isCompact_Icc
    have hK' : IsCompact ((Prod.fst '' K) ×ˢ L) := (hKc.image continuous_fst).prod hL
    have hopen : IsOpen (((↑) : X → Space) '' ((Prod.fst '' K) ×ˢ L))ᶜ :=
      isOpen_compl_image_coe.2 ⟨hK'.isClosed, hK'⟩
    refine Filter.mem_of_superset (prod_mem_nhds univ_mem
      (hopen.mem_nhds infty_notMem_image_coe)) ?_
    rintro ⟨t, p⟩ ⟨-, hp⟩
    refine memBasic fun hmem => ?_
    induction p using OnePoint.rec with
    | infty => simp [homotopyFun] at hmem
    | coe x =>
      obtain ⟨-, hx2, hx1⟩ := escape hM t x hmem
      exact hp ⟨x, ⟨hx1, hx2⟩, rfl⟩
  | coe x0 =>
    by_cases ht0 : (t0 : ℝ) < 1
    · refine ((IsOpenEmbedding.id.prodMap isOpenEmbedding_coe).continuousAt_iff
        (g := homotopyFun) (x := (t0, x0))).1 ?_
      set c : ℝ := (1 + t0) / 2 with hc
      have hc1 : c < 1 := by rw [hc]; linarith
      have hcpos : 0 ≤ c := by rw [hc]; linarith [unitInterval.nonneg t0]
      let G : unitInterval × X → X := fun z =>
        (z.2.1, ⟨push z.2.2 (min (z.1 : ℝ) c), pushMem z.2.2.property
          (le_min (unitInterval.nonneg z.1) hcpos) (lt_of_le_of_lt (min_le_right _ _) hc1)⟩)
      have hG : Continuous G := by
        refine (continuous_fst.comp continuous_snd).prodMk (Continuous.subtype_mk ?_ _)
        exact (continuous_const.sub ((continuous_const.sub
          (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))).mul
          (continuous_const.sub ((continuous_subtypeVal.comp continuous_fst).min
            continuous_const))))
      refine ((continuous_coe.comp hG).continuousAt).congr ?_
      have hev : ∀ᶠ z : unitInterval × X in 𝓝 (t0, x0), (z.1 : ℝ) < c :=
        (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const).mem_nhds
          (show (t0 : ℝ) < c by rw [hc]; linarith)
      filter_upwards [hev] with z hz
      have hz1 : (z.1 : ℝ) < 1 := hz.trans hc1
      change ((G z : X) : Space) = homotopyFun (z.1, (z.2 : Space))
      simp only [homotopyFun, OnePoint.elim_some, hz1, dite_true, G, min_eq_left hz.le]
    · change Tendsto homotopyFun (𝓝 (t0, (x0 : Space))) (𝓝 (homotopyFun (t0, (x0 : Space))))
      have hval : homotopyFun (t0, (x0 : Space)) = ∞ := by simp [homotopyFun, ht0]
      rw [hval]
      unfold Tendsto
      rw [OnePoint.le_nhds_infty]
      intro K _ hKc
      rw [Filter.mem_map]
      obtain ⟨M, hM1, hM⟩ := existsBound hKc
      have hopen : IsOpen {z : unitInterval × Space | M < (z.1 : ℝ)} :=
        isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)
      refine Filter.mem_of_superset (hopen.mem_nhds
        (show M < (t0 : ℝ) by push Not at ht0; linarith)) ?_
      rintro ⟨t, p⟩ hp
      refine memBasic fun hmem => ?_
      induction p using OnePoint.rec with
      | infty => simp [homotopyFun] at hmem
      | coe x =>
        have := (escape hM t x hmem).1
        exact absurd hp (not_lt.2 this)

/-- The contraction of the witness onto `∞`. -/
noncomputable def contraction :
    ContinuousMap.Homotopy (ContinuousMap.id Space) (ContinuousMap.const Space ∞) where
  toFun := homotopyFun
  continuous_toFun := continuousHomotopyFun
  map_zero_left x := by
    induction x using OnePoint.rec with
    | infty => rfl
    | coe x =>
      simp only [homotopyFun, OnePoint.elim_some, Set.Icc.coe_zero, zero_lt_one, dite_true,
        ContinuousMap.id_apply]
      congr 1
      refine Prod.ext rfl (Subtype.ext ?_)
      simp [push]
  map_one_left x := by
    induction x using OnePoint.rec with
    | infty => rfl
    | coe x => simp [homotopyFun]

/-- The witness is contractible. -/
theorem contractible : ContractibleSpace Space :=
  (contractible_iff_id_nullhomotopic Space).2 ⟨∞, ⟨contraction⟩⟩

/-- The witness is not Hausdorff. -/
theorem notT2 : ¬ T2Space Space := by
  intro hT2
  have : LocallyCompactSpace X := isOpenEmbedding_coe.locallyCompactSpace
  let x0 : X := (0, ⟨0, le_rfl, one_pos⟩)
  obtain ⟨N, hNc, hN⟩ := exists_compact_mem_nhds x0
  rw [nhds_prod_eq, mem_prod_iff] at hN
  obtain ⟨U, hU, V, hV, hUV⟩ := hN
  have hsub : U ⊆ Prod.fst '' N := fun q hq => ⟨(q, x0.2), hUV ⟨hq, mem_of_mem_nhds hV⟩, rfl⟩
  have hint : (0 : ℚ) ∈ interior (Prod.fst '' N) :=
    mem_interior_iff_mem_nhds.2 (Filter.mem_of_superset hU hsub)
  rw [Rat.interior_compact_eq_empty (hNc.image continuous_fst)] at hint
  exact hint

/-- TBE-OP-10030 has a positive answer. -/
theorem curated100Frontier10030 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10030 := by
  have hc := contractible
  have : KCSpace X := kcSpace_of_t2Space
  refine ⟨Space, inferInstance, kcSpace_onePoint_of_sequential, inferInstance, fun h => ?_⟩
  exact notT2 (t2Space_of_compactSpace_of_kcSquare (X := Space))

end TopologyByExample.OpenProblems.Solutions.TbeOp10030

end
end _Consolidated_010

-- Source: TbeOp9474.lean
section _Consolidated_011

/-!
# A KC, locally path connected space without KC square (TBE-OP-9474)

The space is the one-point compactification of `E = ℕ → ℝ` with the product topology.

* `E` is first countable and Hausdorff, so its one-point compactification is KC.
* A compact neighbourhood of `0` in `E` would contain the points `c • eₙ` for some coordinate
  `n` outside a finite set and all real `c`, so it would be unbounded in that coordinate; hence
  `E` is not locally compact and its one-point compactification is not Hausdorff. Being compact,
  it then has a compact diagonal that is not closed, so its square is not KC.
* Near a point of `E`, products of balls in finitely many coordinates are convex, hence path
  connected. An open set containing `∞` is path connected: from a point `y` of it, the ray that
  moves only a coordinate `m` outside a finite set of coordinates determining a neighbourhood of
  `y` inside the open set stays inside it, and tends to `∞` since compact sets of `E` are bounded
  in each coordinate.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OnePoint unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9474

/-- The countable power of the real line. -/
abbrev E : Type := ℕ → ℝ

/-- The ray from `y` moving only coordinate `m`. -/
def ray (y : E) (m : ℕ) (t : ℝ) : E := Function.update y m (y m + t)

/-- The ray leaves the other coordinates unchanged. -/
theorem ray_apply_of_ne {y : E} {m i : ℕ} (h : i ≠ m) (t : ℝ) : ray y m t i = y i :=
  Function.update_of_ne h _ _

/-- The moving coordinate of the ray. -/
theorem ray_apply_self (y : E) (m : ℕ) (t : ℝ) : ray y m t m = y m + t :=
  Function.update_self _ _ _

/-- The ray is continuous. -/
theorem continuous_ray (y : E) (m : ℕ) : Continuous (ray y m) :=
  continuous_const.update m (continuous_const.add continuous_id)

/-- The reparametrisation `[0, 1) → [0, ∞)`. -/
noncomputable def stretch (s : ℝ) : ℝ := s / (1 - s)

/-- The ray from `y` in coordinate `m`, parametrised by the unit interval and ending at `∞`. -/
noncomputable def rayFun (y : E) (m : ℕ) (s : I) : OnePoint E :=
  if (s : ℝ) = 1 then ∞ else ↑(ray y m (stretch s))

/-- The parametrised ray is continuous. -/
theorem continuous_rayFun (y : E) (m : ℕ) : Continuous (rayFun y m) := by
  refine continuous_iff_continuousAt.2 fun s ↦ ?_
  by_cases hs : (s : ℝ) = 1
  · have hs1 : s = 1 := Subtype.ext hs
    subst hs1
    have hval : rayFun y m 1 = ∞ := by simp [rayFun]
    rw [ContinuousAt, hval]
    refine (hasBasis_nhds_infty).tendsto_right_iff.2 fun C ⟨_, hCk⟩ ↦ ?_
    obtain ⟨B, hB⟩ := (hCk.image (continuous_apply m)).bddAbove
    set R : ℝ := max (B - y m) 0 + 1 with hR
    have hRpos : 0 < R := by positivity
    have hc : R / (R + 1) < 1 := by
      rw [div_lt_one (by linarith)]
      linarith
    filter_upwards [(continuous_subtypeVal.tendsto (1 : I)).eventually (lt_mem_nhds hc)]
      with s hs'
    by_cases h1 : (s : ℝ) = 1
    · simp [rayFun, h1]
    · refine Or.inl ⟨ray y m (stretch s), fun hC ↦ ?_, by simp [rayFun, h1]⟩
      have hle := hB ⟨_, hC, rfl⟩
      simp only [ray_apply_self] at hle
      have hs1 : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 h1
      have hpos : 0 < 1 - (s : ℝ) := by linarith
      have hstr : R < stretch s := by
        rw [stretch, lt_div_iff₀ hpos]
        rw [div_lt_iff₀ (by linarith)] at hs'
        linarith
      have : B - y m ≤ max (B - y m) 0 := le_max_left _ _
      linarith
  · have hopen : IsOpen {t : I | (t : ℝ) ≠ 1} :=
      (isClosed_singleton.preimage continuous_subtypeVal).isOpen_compl
    have heq : (fun t : I ↦ (↑(ray y m (stretch t)) : OnePoint E)) =ᶠ[𝓝 s] rayFun y m := by
      filter_upwards [hopen.mem_nhds hs] with t ht
      simp [rayFun, ht]
    refine ContinuousAt.congr ?_ heq
    refine continuous_coe.continuousAt.comp ((continuous_ray y m).continuousAt.comp ?_)
    exact continuousAt_subtypeVal.div (continuousAt_const.sub continuousAt_subtypeVal)
      (sub_ne_zero.2 (Ne.symm hs))

/-- The ray from `y` in coordinate `m`, as a path ending at `∞`. -/
noncomputable def rayPath (y : E) (m : ℕ) : Path (↑y : OnePoint E) ∞ where
  toFun := rayFun y m
  continuous_toFun := continuous_rayFun y m
  source' := by simp [rayFun, ray, stretch]
  target' := by simp [rayFun]

/-- A point outside a closed set has a neighbourhood, determined by finitely many coordinates,
missing the set. -/
theorem exists_finite_avoid {K : Set E} (hK : IsClosed K) {y : E} (hy : y ∉ K) :
    ∃ J : Set ℕ, J.Finite ∧ ∀ z : E, (∀ i ∈ J, z i = y i) → z ∉ K := by
  have h := hK.isOpen_compl.mem_nhds hy
  rw [nhds_pi, Filter.mem_pi] at h
  obtain ⟨J, hJ, t, ht, hsub⟩ := h
  refine ⟨J, hJ, fun z hz ↦ hsub fun i hi ↦ ?_⟩
  rw [hz i hi]
  exact mem_of_mem_nhds (ht i)

/-- An open set containing `∞` contains every point joined to `∞` inside it. -/
theorem joinedIn_infty {U : Set (OnePoint E)} (hUo : IsOpen U) (hU : ∞ ∈ U) {y : E}
    (hy : (y : OnePoint E) ∈ U) : JoinedIn U ∞ (y : OnePoint E) := by
  have hK : IsClosed (((↑) : E → OnePoint E) ⁻¹' U)ᶜ := ((isOpen_iff_of_mem hU).1 hUo).1
  obtain ⟨J, hJ, hJy⟩ := exists_finite_avoid hK (y := y) (by simpa using hy)
  obtain ⟨m, hm⟩ := hJ.infinite_compl.nonempty
  refine ⟨(rayPath y m).symm, fun s ↦ ?_⟩
  change rayFun y m (σ s) ∈ U
  by_cases hs : ((σ s : I) : ℝ) = 1
  · rw [show rayFun y m (σ s) = ∞ from ite_eq_left hs]
    exact hU
  · rw [show rayFun y m (σ s) = ↑(ray y m (stretch (σ s))) from ite_eq_right hs]
    have := hJy (ray y m (stretch (σ s))) fun i hi ↦
      ray_apply_of_ne (fun (h : i = m) ↦ hm (h ▸ hi)) _
    simpa using this

/-- The one-point compactification of `E` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (OnePoint E) := by
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.2 fun x U hU hx ↦ ?_
  induction x using OnePoint.rec with
  | infty =>
    refine mem_of_superset (hU.mem_nhds hx) fun z hz ↦ ?_
    induction z using OnePoint.rec with
    | infty => exact mem_pathComponentIn_self hx
    | coe y => exact joinedIn_infty hU hx hz
  | coe x =>
    have h : ((↑) : E → OnePoint E) ⁻¹' U ∈ 𝓝 x := (hU.preimage continuous_coe).mem_nhds hx
    rw [nhds_pi, Filter.mem_pi] at h
    obtain ⟨J, hJ, t, ht, hsub⟩ := h
    have hε : ∀ i, ∃ ε > 0, Metric.ball (x i) ε ⊆ t i := fun i ↦ Metric.mem_nhds_iff.1 (ht i)
    choose ε hεpos hεt using hε
    let V : Set E := J.pi fun i ↦ Metric.ball (x i) (ε i)
    have hxV : x ∈ V := fun i _ ↦ Metric.mem_ball_self (hεpos i)
    have hVU : ((↑) : E → OnePoint E) '' V ⊆ U := by
      rintro _ ⟨z, hz, rfl⟩
      exact hsub fun i hi ↦ hεt i (hz i hi)
    have hV : IsPathConnected (((↑) : E → OnePoint E) '' V) :=
      ((convex_pi fun i _ ↦ convex_ball (x i) (ε i)).isPathConnected ⟨x, hxV⟩).image
        continuous_coe
    refine mem_of_superset ?_ (hV.subset_pathComponentIn ⟨x, hxV, rfl⟩ hVU)
    exact (isOpen_image_coe.2 (isOpen_set_pi hJ fun i _ ↦ Metric.isOpen_ball)).mem_nhds
      ⟨x, hxV, rfl⟩

/-- The one-point compactification of `E` is not Hausdorff. -/
theorem not_t2Space : ¬ T2Space (OnePoint E) := by
  intro _
  have : LocallyCompactSpace E := OnePoint.locallyCompactSpace_of_onePoint
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (0 : E)
  rw [nhds_pi, Filter.mem_pi] at hKn
  obtain ⟨J, hJ, t, ht, hsub⟩ := hKn
  obtain ⟨n, hn⟩ := hJ.infinite_compl.nonempty
  obtain ⟨B, hB⟩ := (hK.image (continuous_apply n)).bddAbove
  have hmem : (Pi.single n (B + 1) : E) ∈ K := hsub fun i hi ↦ by
    rw [Pi.single_eq_of_ne (fun (h : i = n) ↦ hn (h ▸ hi))]
    exact mem_of_mem_nhds (ht i)
  have := hB ⟨_, hmem, rfl⟩
  simp at this
  linarith

/-- A compact space with KC square is Hausdorff. -/
theorem t2Space_of_kcSquare {X : Type*} [TopologicalSpace X] [CompactSpace X]
    (h : TopologyByExample.KCSquare X) : T2Space X := by
  have hc : IsCompact (range fun x : X ↦ (x, x)) :=
    isCompact_range (continuous_id.prodMk continuous_id)
  rw [t2_iff_isClosed_diagonal, ← range_diag]
  exact h.kc.isClosed_of_isCompact _ hc

/-- Resolution of `TBE-OP-9474`: the one-point compactification of `ℕ → ℝ` is KC and locally
path connected and does not have a KC square. -/
theorem curated100Frontier9474 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9474 :=
  ⟨OnePoint E, inferInstance, TopologyByExample.OnePoint.kcSpace_of_t2_of_firstCountable,
    locallyPathConnectedSpace, fun h ↦ not_t2Space (t2Space_of_kcSquare h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9474

end
end _Consolidated_011

-- Source: TbeOp9488.lean
section _Consolidated_012

/-!
# P-spaces with the countable chain condition are locally connected (TBE-OP-9488)

Fix a point `x` in an open set `U`, and call `C` *admissible* if `x ∈ C ⊆ U` and both `C` and
`U \ C` are open. Take a maximal pairwise disjoint family `𝒜` of nonempty open sets, each disjoint
from some admissible set. By the countable chain condition `𝒜` is countable, so in a P-space the
intersection `C₀` of `U` with the chosen admissible sets is again admissible, and maximality of
`𝒜` makes `C₀` a smallest admissible set. A separation of `C₀` would cut out a smaller admissible
set, so `C₀` is a connected open neighbourhood of `x` inside `U`. Hence `TBE-OP-9488` has a
negative answer.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9488

variable {X : Type*} [TopologicalSpace X]

/-- The sets admissible for `x` inside `U`: open sets `C` with `x ∈ C ⊆ U` and `U \ C` open. -/
def Admissible (U : Set X) (x : X) (C : Set X) : Prop :=
  C ⊆ U ∧ IsOpen C ∧ IsOpen (U \ C) ∧ x ∈ C

/-- In a P-space with the countable chain condition, there is a smallest admissible set. -/
theorem exists_minimal_admissible [PSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ C₀, Admissible U x C₀ ∧ ∀ C, Admissible U x C → C ⊆ C₀ → C = C₀ := by
  let G : Set (Set X) := {A | IsOpen A ∧ A.Nonempty ∧ ∃ C, Admissible U x C ∧ Disjoint A C}
  let F : Set (Set (Set X)) := {𝒜 | 𝒜 ⊆ G ∧ 𝒜.PairwiseDisjoint id}
  obtain ⟨𝒜, h𝒜⟩ := zorn_subset F fun c hcF hc => by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun 𝒜 h => (hcF h).1, ?_⟩, fun 𝒜 h => subset_sUnion_of_mem h⟩
    exact (pairwiseDisjoint_sUnion hc.directedOn).2 fun 𝒜 h => (hcF h).2
  have hcount : 𝒜.Countable := hccc 𝒜 (fun A hA => ⟨(h𝒜.1.1 hA).1, (h𝒜.1.1 hA).2.1⟩) h𝒜.1.2
  choose! D hD hDdisj using fun A (hA : A ∈ 𝒜) => (h𝒜.1.1 hA).2.2
  let C₀ := U ∩ ⋂ A ∈ 𝒜, D A
  have hC₀U : C₀ ⊆ U := inter_subset_left
  have hC₀ : Admissible U x C₀ := by
    refine ⟨hC₀U, PSpace.isOpen_of_isGδ _ (hU.isGδ.inter
      (IsGδ.biInter_of_isOpen hcount fun A hA => (hD A hA).2.1)), ?_,
      ⟨hx, mem_iInter₂.2 fun A hA => (hD A hA).2.2.2⟩⟩
    have : U \ C₀ = ⋃ A ∈ 𝒜, U \ D A := by
      ext y
      constructor
      · rintro ⟨hy, hyC⟩
        have : ¬ ∀ A ∈ 𝒜, y ∈ D A := fun h => hyC ⟨hy, mem_iInter₂.2 h⟩
        push Not at this
        obtain ⟨A, hA, hyA⟩ := this
        exact mem_biUnion hA ⟨hy, hyA⟩
      · intro h
        obtain ⟨A, hA, hy, hyA⟩ := mem_iUnion₂.1 h
        exact ⟨hy, fun h' => hyA (mem_iInter₂.1 h'.2 A hA)⟩
    rw [this]
    exact isOpen_biUnion fun A hA => (hD A hA).2.2.1
  refine ⟨C₀, hC₀, fun C hC hCC₀ => ?_⟩
  by_contra hne
  have hA' : (C₀ \ C).Nonempty := nonempty_of_ssubset (hCC₀.ssubset_of_ne hne)
  have hA'G : C₀ \ C ∈ G := by
    refine ⟨?_, hA', C, hC, disjoint_sdiff_left⟩
    have : C₀ \ C = C₀ ∩ (U \ C) := by
      ext y
      exact ⟨fun h => ⟨h.1, hC₀U h.1, h.2⟩, fun h => ⟨h.1, h.2.2⟩⟩
    rw [this]
    exact hC₀.2.1.inter hC.2.2.1
  have hnot : C₀ \ C ∉ 𝒜 := fun h => by
    obtain ⟨y, hy⟩ := hA'
    exact (hDdisj _ h).ne_of_mem hy ((mem_iInter₂.1 hy.1.2) _ h) rfl
  have hins : insert (C₀ \ C) 𝒜 ∈ F := by
    refine ⟨insert_subset hA'G h𝒜.1.1, h𝒜.1.2.insert fun A hA _ => ?_⟩
    refine (Disjoint.mono_left (sdiff_subset.trans inter_subset_right) ?_)
    exact (Disjoint.mono_left (biInter_subset_of_mem hA) (hDdisj A hA).symm)
  exact hnot (h𝒜.2 hins (subset_insert _ _) (mem_insert _ _))

/-- A smallest admissible set is preconnected. -/
theorem isPreconnected_of_minimal {U : Set X} {x : X} {C₀ : Set X} (hC₀ : Admissible U x C₀)
    (hmin : ∀ C, Admissible U x C → C ⊆ C₀ → C = C₀) : IsPreconnected C₀ := by
  have key : ∀ u v : Set X, IsOpen u → IsOpen v → C₀ ⊆ u ∪ v → x ∈ u → (C₀ ∩ v).Nonempty →
      (C₀ ∩ (u ∩ v)).Nonempty := by
    intro u v hu hv hcov hxu hv'
    by_contra hempty
    rw [not_nonempty_iff_eq_empty] at hempty
    have hadm : Admissible U x (C₀ ∩ u) := by
      refine ⟨inter_subset_left.trans hC₀.1, hC₀.2.1.inter hu, ?_, hC₀.2.2.2, hxu⟩
      have : U \ (C₀ ∩ u) = (U \ C₀) ∪ (C₀ ∩ v) := by
        ext y
        constructor
        · rintro ⟨hyU, hy⟩
          by_cases hyC : y ∈ C₀
          · exact Or.inr ⟨hyC, ((hcov hyC).resolve_left fun h => hy ⟨hyC, h⟩)⟩
          · exact Or.inl ⟨hyU, hyC⟩
        · rintro (h | ⟨hyC, hyv⟩)
          · exact ⟨h.1, fun h' => h.2 h'.1⟩
          · refine ⟨hC₀.1 hyC, fun h' => ?_⟩
            have : y ∈ C₀ ∩ (u ∩ v) := ⟨hyC, h'.2, hyv⟩
            rw [hempty] at this
            exact this
      rw [this]
      exact hC₀.2.2.1.union (hC₀.2.1.inter hv)
    obtain ⟨y, hyC, hyv⟩ := hv'
    have hyu : y ∈ C₀ ∩ u := (hmin _ hadm inter_subset_left).symm ▸ hyC
    have : y ∈ C₀ ∩ (u ∩ v) := ⟨hyC, hyu.2, hyv⟩
    rw [hempty] at this
    exact this
  intro u v hu hv hcov hu' hv'
  rcases hcov hC₀.2.2.2 with hxu | hxv
  · exact key u v hu hv hcov hxu hv'
  · rw [union_comm] at hcov
    rw [inter_comm u v]
    exact key v u hv hu hcov hxv hu'

/-- A P-space with the countable chain condition is locally connected. -/
theorem locallyConnectedSpace [PSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun x W hW => ?_
  obtain ⟨U, hUW, hU, hxU⟩ := mem_nhds_iff.1 hW
  obtain ⟨C₀, hC₀, hmin⟩ := exists_minimal_admissible hccc hU hxU
  exact ⟨C₀, hC₀.1.trans hUW, hC₀.2.1, hC₀.2.2.2,
    ⟨⟨x, hC₀.2.2.2⟩, isPreconnected_of_minimal hC₀ hmin⟩⟩

/-- `TBE-OP-9488` has a negative answer: every P-space with the countable chain condition is
locally connected. -/
theorem not_curated100Frontier9488 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9488 := by
  rintro ⟨X, _, hccc, hP, hLC⟩
  exact hLC (locallyConnectedSpace hccc)

end TopologyByExample.OpenProblems.Solutions.TbeOp9488

end
end _Consolidated_012

-- Source: TbeOp9491.lean
section _Consolidated_013

/-!
# TBE-OP-9491

TBE-OP-9491: there is a realcompact space with a dispersion point that is meagre in itself. The
proof uses `TopologyByExample.Spaces.RationalSlopeErdos`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9491

open TopologyByExample.RationalSlopeErdos

/-- TBE-OP-9491: there is a realcompact space with a dispersion point that is meagre in itself. -/
theorem curated100Frontier9491 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9491 :=
  ⟨Space, inferInstance, hasDispersionPoint, realcompactSpace, fun h ↦ h isMeagre_univ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9491

end
end _Consolidated_013

-- Source: TbeOp9493.lean
section _Consolidated_014

/-!
# The one-point compactification of the sequential fan (TBE-OP-9493)

The one-point compactification `X` of the sequential fan is KC (every compact set is closed), but
the vertex and the point at infinity cannot be separated by disjoint open sets, so the compact
space `X` is not Hausdorff and hence its square is not KC.

Every point of `X` other than the vertex and the point at infinity is isolated, and a space in
which all but finitely many points are isolated is hereditarily paracompact: in a subspace,
choose a member of the given cover at each of the finitely many non-isolated points, and add the
singletons of the points they miss (`TopologyByExample.CoverMore.almostDiscrete`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9493

open SequentialFan OpcSequentialFan

/-- The one-point compactification of the sequential fan is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace (OnePoint SequentialFan) := by
  refine CoverMore.almostDiscrete
    ({∞, ((vertex : SequentialFan) : OnePoint SequentialFan)} : Set (OnePoint SequentialFan))
    (toFinite _) fun x hx ↦ ?_
  induction x using OnePoint.rec with
  | infty => exact (hx (Or.inl rfl)).elim
  | coe y =>
    have hy : y ≠ vertex := fun h ↦ hx (Or.inr (by rw [h]; rfl))
    obtain ⟨m, n, rfl⟩ := exists_pt_of_ne hy
    refine OpcSequentialFan.isOpen_iff.2
      ⟨fun h ↦ (coe_ne_infty _ (mem_singleton_iff.1 h).symm).elim, fun h ↦ ?_⟩
    exact absurd (coe_injective (mem_singleton_iff.1 h)).symm (pt_ne_vertex m n)

/-- The one-point compactification of the sequential fan is not Hausdorff. -/
theorem not_t2Space : ¬ T2Space (OnePoint SequentialFan) := by
  intro _
  obtain ⟨U, V, hU, hV, hiU, hvV, hUV⟩ :=
    t2_separation (coe_ne_infty (vertex : SequentialFan)).symm
  obtain ⟨N, hN⟩ := (OpcSequentialFan.isOpen_iff.1 hU).1 hiU
  have hfin := (OpcSequentialFan.isOpen_iff.1 hV).2 hvV N
  obtain ⟨n, hn⟩ := hfin.infinite_compl.nonempty
  exact hUV.notMem_of_mem_left (hN N n le_rfl) (not_not.1 hn)

/-- The square of the one-point compactification of the sequential fan is not KC. -/
theorem not_kcSquare : ¬ KCSquare (OnePoint SequentialFan) := fun _ ↦
  not_t2Space t2Space_of_compactSpace_of_kcSquare

/-- `TBE-OP-9493`: there is a hereditarily paracompact KC space whose square is not KC. -/
theorem curated100Frontier9493 : OpenProblems.FrontierMined.Curated100Frontier9493 :=
  ⟨OnePoint SequentialFan, inferInstance, hereditarilyParacompactSpace,
    DomainTheorySeedValues.opcSequentialFan_kcSpace, not_kcSquare⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9493

end
end _Consolidated_014

-- Source: TbeOp9512.lean
section _Consolidated_015

/-!
# An anticompact hereditarily separable space of cardinality `𝔠` (TBE-OP-9512)

The witness and its properties are in `TopologyByExample.Spaces.CountableClosureDeleted`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.CountableClosureDeleted

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9512

/-- Resolution of `TBE-OP-9512`: the real line refined by deleting sets with countable closure is
anticompact, has cardinality `𝔠` and is hereditarily separable. -/
theorem curated100Frontier9512 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9512 :=
  ⟨Deleted ℝ, inferInstance, inferInstance, mk_deleted_real, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9512

end
end _Consolidated_015

-- Source: TbeOp9514.lean
section _Consolidated_016

/-!
# An anticompact hereditarily separable space that is not Lindelöf (TBE-OP-9514)

The witness and its properties are in `TopologyByExample.Spaces.CodedOmegaOneDeleted`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CodedOmegaOneDeleted

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9514

/-- Resolution of `TBE-OP-9514`: the countable ordinals with the topology of
`CodedOmegaOneDeleted.Space` are anticompact
and hereditarily separable and not Lindelöf. -/
theorem curated100Frontier9514 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9514 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_lindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9514

end
end _Consolidated_016

-- Source: TbeOp9518.lean
section _Consolidated_017

/-!
# TBE-OP-9518

TBE-OP-9518 has a positive answer: the finite subsets of `ℕ × ℕ` with the topology above form a
compact homogeneous space that is not core-compact. The proof uses
`TopologyByExample.Spaces.ArmTailBooleanGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9518

open TopologyByExample.ArmTailBooleanGroup

/-- TBE-OP-9518 has a positive answer: the finite subsets of `ℕ × ℕ` with the topology above form
a compact homogeneous space that is not core-compact. -/
theorem curated100Frontier9518 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9518 :=
  ⟨Pt, topology, compactSpace, homogeneousSpace, not_coreCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9518

end
end _Consolidated_017

-- Source: TbeOp9520.lean
section _Consolidated_018

/-!
# A contractible KC space whose square is not KC (TBE-OP-9520)

Let `Y = ℚ × [0, ∞)`. This is a first-countable Hausdorff space, so its one-point
compactification `Y*` is KC. Since `Y` is not locally compact, `Y*` is not Hausdorff, and a
compact space with KC square is Hausdorff; hence `Y*` does not have a KC square.

The space `Y*` is contractible: the homotopy pushing `(q, r)` at time `t < 1` to
`(q, r + t / (1 - t))` and sending everything to `∞` at time `1` contracts `Y*` to the point
`∞`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval NNReal OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9520

namespace PushToInfinity

/-- The base space `ℚ × [0, ∞)`. -/
abbrev Y : Type := ℚ × ℝ≥0

/-- The speed of the push at time `t`. -/
noncomputable def speed (t : ℝ) : ℝ≥0 := Real.toNNReal (t / (1 - t))

/-- The push, made continuous on all of `I × Y` by freezing time at `c`. -/
noncomputable def frozen (c : ℝ) (p : I × Y) : Y :=
  (p.2.1, p.2.2 + Real.toNNReal ((p.1 : ℝ) / (1 - min (p.1 : ℝ) c)))

/-- The frozen push is continuous. -/
theorem continuousFrozen {c : ℝ} (hc : c < 1) : Continuous (frozen c) := by
  have ht : Continuous fun p : I × Y ↦ (p.1 : ℝ) := continuous_subtypeVal.comp continuous_fst
  refine (continuous_fst.comp continuous_snd).prodMk ((continuous_snd.comp continuous_snd).add
    (continuous_real_toNNReal.comp (ht.div (continuous_const.sub (ht.min continuous_const))
      fun p ↦ ?_)))
  have : min (p.1 : ℝ) c ≤ c := min_le_right _ _
  linarith

/-- Before the freezing time the frozen push agrees with the push. -/
theorem frozenEq {c : ℝ} {p : I × Y} (h : (p.1 : ℝ) ≤ c) :
    frozen c p = (p.2.1, p.2.2 + speed p.1) := by
  simp only [frozen, speed, min_eq_left h]

/-- The contracting homotopy. -/
noncomputable def push (p : I × OnePoint Y) : OnePoint Y :=
  p.2.elim ∞ fun y ↦ if (p.1 : ℝ) < 1 then (((y.1, y.2 + speed p.1) : Y) : OnePoint Y) else ∞

/-- The push fixes `∞`. -/
theorem pushInfty (t : I) : push (t, ∞) = ∞ := rfl

/-- The push of a point of `Y`. -/
theorem pushCoe (t : I) (y : Y) : push (t, (y : OnePoint Y)) =
    if (t : ℝ) < 1 then (((y.1, y.2 + speed t) : Y) : OnePoint Y) else ∞ := rfl

/-- The speed exceeds `b` at times `t` with `b / (1 + b) < t < 1`. -/
theorem speedGt {b : ℝ≥0} {t : ℝ} (ht : (b : ℝ) / (1 + b) < t) (ht1 : t < 1) :
    (b : ℝ) < speed t := by
  have hpos : (0 : ℝ) < 1 - t := by linarith
  have hb : (0 : ℝ) ≤ b := b.property
  have h1 : (b : ℝ) < t * (1 + b) := by
    rwa [div_lt_iff₀ (by linarith)] at ht
  have : (b : ℝ) < t / (1 - t) := by
    rw [lt_div_iff₀ hpos]; nlinarith
  simp only [speed, Real.coe_toNNReal']
  exact lt_of_lt_of_le this (le_max_left _ _)

/-- The second coordinate is bounded on a compact subset of `Y`. -/
theorem boundOfCompact {K : Set Y} (hK : IsCompact K) : ∃ b : ℝ≥0, ∀ k ∈ K, k.2 ≤ b := by
  obtain ⟨b, hb⟩ := (hK.image continuous_snd).bddAbove
  exact ⟨b, fun k hk ↦ hb ⟨k, hk, rfl⟩⟩

/-- Tendsto to `∞` through the basis of closed compact sets. -/
theorem tendstoInfty {l : Filter (I × OnePoint Y)}
    (h : ∀ K : Set Y, IsClosed K → IsCompact K → ∀ᶠ p in l, push p ∉ ((↑) : Y → OnePoint Y) '' K) :
    Tendsto push l (𝓝 ∞) := by
  refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
  filter_upwards [h K hK.1 hK.2] with p hp
  cases hq : push p with
  | infty => exact Or.inr rfl
  | coe z =>
    refine Or.inl ⟨z, fun hz ↦ hp ⟨z, hz, ?_⟩, rfl⟩
    rw [hq]

/-- The push is continuous at time `1`. -/
theorem continuousAtOfOne {t : I} (ht : ¬ (t : ℝ) < 1) (x : OnePoint Y) :
    ContinuousAt push (t, x) := by
  have hpush : push (t, x) = ∞ := by
    cases x with
    | infty => rfl
    | coe y => rw [pushCoe]; simp only [ht, ↓reduceIte]
  rw [ContinuousAt, hpush]
  refine tendstoInfty fun K _ hK ↦ ?_
  obtain ⟨b, hb⟩ := boundOfCompact hK
  have hb1 : (b : ℝ) / (1 + b) < 1 := by
    rw [div_lt_one (by positivity)]; linarith
  have ht1 : (t : ℝ) = 1 := le_antisymm t.property.2 (not_lt.1 ht)
  have hev : ∀ᶠ p : I × OnePoint Y in 𝓝 (t, x), (b : ℝ) / (1 + b) < (p.1 : ℝ) :=
    ((continuous_subtypeVal.comp continuous_fst).tendsto (t, x)).eventually
      (lt_mem_nhds (by simpa [ht1] using hb1))
  filter_upwards [hev] with p hp
  rintro ⟨k, hk, hkp⟩
  obtain ⟨s, z⟩ := p
  cases z with
  | infty => exact OnePoint.coe_ne_infty k hkp
  | coe y =>
    rw [pushCoe] at hkp
    split_ifs at hkp with hs
    · have hk' := OnePoint.coe_injective hkp
      have : (b : ℝ) < (k.2 : ℝ) := by
        rw [hk']
        exact lt_of_lt_of_le (speedGt hp hs) (by simp)
      exact absurd (hb k hk) (not_le.2 (by exact_mod_cast this))
    · exact OnePoint.coe_ne_infty k hkp

/-- The push is continuous at points of `Y` before time `1`. -/
theorem continuousAtCoe {t : I} (ht : (t : ℝ) < 1) (y : Y) :
    ContinuousAt push (t, (y : OnePoint Y)) := by
  set c : ℝ := ((t : ℝ) + 1) / 2
  have hc : c < 1 := by simp only [c]; linarith
  have htc : (t : ℝ) < c := by simp only [c]; linarith
  have he : IsOpenEmbedding (Prod.map id ((↑) : Y → OnePoint Y) : I × Y → I × OnePoint Y) :=
    IsOpenEmbedding.id.prodMap OnePoint.isOpenEmbedding_coe
  change ContinuousAt push (Prod.map id ((↑) : Y → OnePoint Y) (t, y))
  rw [← he.continuousAt_iff]
  have hev : ∀ᶠ p : I × Y in 𝓝 (t, y), (p.1 : ℝ) < c :=
    ((continuous_subtypeVal.comp continuous_fst).tendsto (t, y)).eventually (gt_mem_nhds htc)
  refine ContinuousAt.congr (f := fun p ↦ ((frozen c p : Y) : OnePoint Y))
    (OnePoint.continuous_coe.comp (continuousFrozen hc)).continuousAt ?_
  filter_upwards [hev] with p hp
  change _ = push (p.1, (p.2 : OnePoint Y))
  rw [pushCoe, frozenEq hp.le]
  simp only [hp.trans hc, ↓reduceIte]

/-- The push is continuous at `∞` before time `1`. -/
theorem continuousAtInfty {t : I} (ht : (t : ℝ) < 1) : ContinuousAt push (t, ∞) := by
  set c : ℝ := ((t : ℝ) + 1) / 2
  have hc : c < 1 := by simp only [c]; linarith
  have htc : (t : ℝ) < c := by simp only [c]; linarith
  rw [ContinuousAt, pushInfty]
  refine tendstoInfty fun K hKc hK ↦ ?_
  obtain ⟨b, hb⟩ := boundOfCompact hK
  let Z : Set (I × Y) := {p | (p.1 : ℝ) ≤ c} ∩ frozen c ⁻¹' K
  have hZc : IsClosed Z :=
    (isClosed_le (continuous_subtypeVal.comp continuous_fst) continuous_const).inter
      (hKc.preimage (continuousFrozen hc))
  have hZsub : Z ⊆ univ ×ˢ ((Prod.fst '' K) ×ˢ Icc 0 b) := by
    rintro ⟨s, q, r⟩ ⟨hs, hK'⟩
    refine ⟨trivial, ⟨_, hK', rfl⟩, zero_le, ?_⟩
    have := hb _ hK'
    exact le_trans (le_self_add) this
  have hZ : IsCompact Z :=
    (isCompact_univ.prod ((hK.image continuous_fst).prod isCompact_Icc)).of_isClosed_subset
      hZc hZsub
  let A : Set Y := Prod.snd '' Z
  have hA : IsCompact A := hZ.image continuous_snd
  have hev1 : ∀ᶠ p : I × OnePoint Y in 𝓝 (t, ∞), (p.1 : ℝ) < c :=
    ((continuous_subtypeVal.comp continuous_fst).tendsto (t, ∞)).eventually (gt_mem_nhds htc)
  have hev2 : ∀ᶠ p : I × OnePoint Y in 𝓝 (t, ∞), p.2 ∈ ((↑) : Y → OnePoint Y) '' Aᶜ ∪ {∞} :=
    continuous_snd.continuousAt.eventually
      (OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hA.isClosed, hA⟩)
  filter_upwards [hev1, hev2] with p hp1 hp2
  rintro ⟨k, hk, hkp⟩
  obtain ⟨s, z⟩ := p
  cases z with
  | infty => exact OnePoint.coe_ne_infty k hkp
  | coe y =>
    rw [pushCoe] at hkp
    simp only [hp1.trans hc, ↓reduceIte] at hkp
    have hk' := OnePoint.coe_injective hkp
    rcases hp2 with ⟨y', hy', hyy⟩ | hinf
    · have hyy' : y' = y := OnePoint.coe_injective hyy
      subst hyy'
      refine hy' ⟨(s, y'), ⟨hp1.le, ?_⟩, rfl⟩
      change frozen c (s, y') ∈ K
      rw [frozenEq hp1.le, ← hk']
      exact hk
    · exact OnePoint.coe_ne_infty y hinf

/-- The push is continuous. -/
theorem continuousPush : Continuous push := by
  refine continuous_iff_continuousAt.2 fun ⟨t, x⟩ ↦ ?_
  by_cases ht : (t : ℝ) < 1
  · cases x with
    | infty => exact continuousAtInfty ht
    | coe y => exact continuousAtCoe ht y
  · exact continuousAtOfOne ht x

/-- At time `0` the push is the identity. -/
theorem pushZero (x : OnePoint Y) : push (0, x) = x := by
  cases x with
  | infty => rfl
  | coe y =>
    rw [pushCoe]
    simp [speed]

/-- At time `1` the push is constant at `∞`. -/
theorem pushOne (x : OnePoint Y) : push (1, x) = ∞ := by
  cases x with
  | infty => rfl
  | coe y =>
    rw [pushCoe]
    simp

/-- The homotopy from the identity to the constant map at `∞`. -/
noncomputable def contraction :
    ContinuousMap.Homotopy (ContinuousMap.id (OnePoint Y)) (ContinuousMap.const _ ∞) where
  toFun := push
  continuous_toFun := continuousPush
  map_zero_left := pushZero
  map_one_left := pushOne

/-- `Y*` is contractible. -/
theorem contractibleSpace : ContractibleSpace (OnePoint Y) :=
  (contractible_iff_id_nullhomotopic _).2 ⟨∞, ⟨contraction⟩⟩

/-- `Y*` is not Hausdorff, as `ℚ × [0, ∞)` is not locally compact. -/
theorem notT2Space : ¬ T2Space (OnePoint Y) := by
  intro _
  obtain ⟨U, V, hU, hV, hyU, hinf, hUV⟩ :=
    t2_separation (OnePoint.coe_ne_infty ((0, 0) : Y))
  have hK := ((OnePoint.isOpen_iff_of_mem hinf).1 hV).2
  set K : Set Y := (((↑) : Y → OnePoint Y) ⁻¹' V)ᶜ
  have hW : IsOpen (((↑) : Y → OnePoint Y) ⁻¹' U) := hU.preimage OnePoint.continuous_coe
  have hWK : ((↑) : Y → OnePoint Y) ⁻¹' U ⊆ K := fun y hy hyV ↦
    Set.disjoint_left.1 hUV hy hyV
  have hint : (Prod.fst '' (((↑) : Y → OnePoint Y) ⁻¹' U)) ⊆ interior (Prod.fst '' K) :=
    interior_maximal (image_mono hWK) (isOpenMap_fst _ hW)
  rw [Rat.interior_compact_eq_empty (hK.image continuous_fst)] at hint
  exact hint ⟨((0, 0) : Y), hyU, rfl⟩

/-- `Y*` is KC. -/
theorem kcSpace : KCSpace (OnePoint Y) :=
  TopologyByExample.OnePoint.kcSpace_of_t2_of_firstCountable

/-- `Y*` does not have a KC square. -/
theorem notKCSquare : ¬ KCSquare (OnePoint Y) := fun _ ↦
  notT2Space (t2Space_of_compactSpace_of_kcSquare (X := OnePoint Y))

end PushToInfinity

/-- `TBE-OP-9520`: a contractible KC space whose square is not KC. -/
theorem curated100Frontier9520 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9520 :=
  ⟨OnePoint PushToInfinity.Y, inferInstance, PushToInfinity.contractibleSpace,
    PushToInfinity.kcSpace, PushToInfinity.notKCSquare⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9520

end
end _Consolidated_018

-- Source: TbeOp9522.lean
section _Consolidated_019

/-!
# A finite space with the fixed-point property that is not simply connected (TBE-OP-9522)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` is finite, has the
fixed-point property and is not simply connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9522

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-9522 has a positive answer. -/
theorem curated100Frontier9522 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9522 :=
  ⟨fppCircleElevenCode.Space, inferInstance, inferInstance, fppCircleEleven_fixedPointProperty,
    fppCircleEleven_not_simplyConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9522

end
end _Consolidated_019

-- Source: TbeOp9531.lean
section _Consolidated_020

/-!
# TBE-OP-9531

The coarsened `βℕ` is weakly locally compact, not Baire, and
has no nontrivial convergent sequence.

The witness and lemmas are in `TopologyByExample.CoarseBetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CoarseBetaSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9531

/-- `Curated100Frontier9531` holds: the coarsened `βℕ` is weakly locally compact, not Baire, and
has no nontrivial convergent sequence. -/
theorem curated100Frontier9531 : OpenProblems.FrontierMined.Curated100Frontier9531 :=
  ⟨CoarseBeta, inferInstance, inferInstance, not_baireSpace, not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9531

end
end _Consolidated_020

-- Source: TbeOp9536.lean
section _Consolidated_021

/-!
# An ultraconnected non-coherent space without nontrivial convergent sequences (TBE-OP-9536)

The hyperspace of finite subsets, with the upper Vietoris topology, of two copies of `βℕ` glued
along the principal ultrafilters (`TopologyByExample.DoubledBetaNat.DY`) is ultraconnected, not
coherent, and has no nontrivial convergent sequence.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9536

/-- TBE-OP-9536 has a positive answer. -/
theorem curated100Frontier9536 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9536 :=
  ⟨UpperVietorisFinite.UV DoubledBetaNat.DY, inferInstance,
    UpperVietorisFinite.ultraconnectedSpace, DoubledBetaNat.notCoherentSpace,
    DoubledBetaNat.notHasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9536

end
end _Consolidated_021

-- Source: TbeOp9539.lean
section _Consolidated_022

/-!
# TBE-OP-9539

A homogeneous Noetherian space without countable tightness.

The witness and lemmas are in `TopologyByExample.CosetNoetherian`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.CosetNoetherian

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9539

/-- Resolution of `TBE-OP-9539`: a homogeneous Noetherian space without countable tightness. -/
theorem curated100Frontier9539 : Curated100Frontier9539 :=
  ⟨CS, inferInstance, inferInstance, inferInstance, not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9539

end
end _Consolidated_022

-- Source: TbeOp9546.lean
section _Consolidated_023

/-!
# Pseudocompact topological groups are Baire spaces (TBE-OP-9546)

Every topological group is uniformizable by its right uniformity, hence completely regular, with
no separation axiom (`TopologyByExample.completelyRegularSpace_of_admitsGroup`), and a
completely regular pseudocompact space is a Baire space
(`TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegular`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9546

/-- `TBE-OP-9546` has a negative answer: every pseudocompact topological group is a Baire
space. -/
theorem not_curated100Frontier9546 :
    ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9546 := by
  rintro ⟨X, _, hG, hP, hB⟩
  have := completelyRegularSpace_of_admitsGroup (X := X)
  exact hB PseudocompactSpace.baireSpace_of_completelyRegular

end TopologyByExample.OpenProblems.Solutions.TbeOp9546

end
end _Consolidated_023

-- Source: TbeOp9550.lean
section _Consolidated_024

/-!
# An anticompact hereditarily separable space that is not hereditarily Lindelöf (TBE-OP-9550)

Choose distinct reals `f α` indexed by the countable ordinals `α < ω₁`. The witness is `ω₁` with the
topology whose basic neighbourhoods of `α` are the sets of `β ≤ α` with `f β` close to `f α` and
outside a set not containing `f α` with countable closure (see
`TopologyByExample.CountableClosureRefinement.Refined`). It is anticompact and, since initial
segments of `ω₁` are countable, hereditarily separable. The closed initial segments `[0, α]` are
open and no countably many of them cover `ω₁`, so the space is not Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9550

open TopologyByExample.CountableClosureRefinement

/-- TBE-OP-9550 has a positive answer: the refined `ω₁`. -/
theorem curated100Frontier9550 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9550 :=
  ⟨RefinedOmegaOne, inferInstance, Refined.anticompactSpace omegaOneEmbedding.injective,
    Refined.hereditarilySeparableSpace omegaOneEmbedding.injective fun d ↦
      (OmegaOne.countable_Iio d).mono fun _ hx ↦ not_le.1 hx,
    fun _ ↦ refinedOmegaOneNotLindelof inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9550

end
end _Consolidated_024

-- Source: TbeOp9563.lean
section _Consolidated_025

/-!
# TBE-OP-9563

A homogeneous sequentially compact space that is not
sequential.

The witness and lemmas are in `TopologyByExample.CosetNoetherian`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.CosetNoetherian

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9563

/-- Resolution of `TBE-OP-9563`: a homogeneous sequentially compact space that is not
sequential. -/
theorem curated100Frontier9563 : Curated100Frontier9563 :=
  ⟨CS, inferInstance, inferInstance, seqCompactSpace_of_noetherianSpace, not_sequentialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9563

end
end _Consolidated_025

-- Source: TbeOp9610.lean
section _Consolidated_026

/-!
# A homogeneous sequentially compact space containing `βℕ` (TBE-OP-9610)

Let `I` be the group of finitely supported functions `ω₁ → ℤ`, with the strict relation
`a ≺ b` if `a β < b β` at some `β` above which `a` and `b` agree. Every countable subset of `I`
has a strict `≺`-lower bound (a negative unit vector beyond all supports). Let `F = 2 ^ 𝒫(ℕ)` be
the Cantor cube. The space is `I × F`, where a set `U` is open if, for each of its points `(i, x)`,
it contains `{i} × V` for a neighbourhood `V` of `x` in `F`, and every point `(j, y)` with
`i ≺ j`.

* Translations in `I` combined with translations of the Boolean group `F` are homeomorphisms and
  act transitively: the space is homogeneous.
* Any sequence converges to every point `(l, y)` where `l` is a strict lower bound of its
  indices: the space is sequentially compact.
* The fibre over `0` is embedded, and `βℕ` embeds in `F` by sending an ultrafilter to its
  indicator function on `𝒫(ℕ)`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9610

/-- The index group: finitely supported integer functions on `ω₁`. -/
abbrev I : Type := OmegaOne →₀ ℤ

/-- The fibre: the Cantor cube `2 ^ 𝒫(ℕ)`. -/
abbrev F : Type := Set ℕ → Bool

/-- The strict lexicographic relation on `I`, read from the top coordinate down. -/
def LexLt (a b : I) : Prop := ∃ β, a β < b β ∧ ∀ γ, β < γ → a γ = b γ

/-- `LexLt` is irreflexive. -/
theorem lexLtIrrefl (a : I) : ¬ LexLt a a := fun ⟨_, h, _⟩ => lt_irrefl _ h

/-- `LexLt` is transitive. -/
theorem lexLtTrans {a b c : I} (h1 : LexLt a b) (h2 : LexLt b c) : LexLt a c := by
  obtain ⟨β1, h1l, h1e⟩ := h1
  obtain ⟨β2, h2l, h2e⟩ := h2
  rcases lt_trichotomy β1 β2 with h | rfl | h
  · refine ⟨β2, ?_, fun γ hγ => (h1e γ (h.trans hγ)).trans (h2e γ hγ)⟩
    rw [h1e β2 h]
    exact h2l
  · exact ⟨β1, h1l.trans h2l, fun γ hγ => (h1e γ hγ).trans (h2e γ hγ)⟩
  · refine ⟨β1, ?_, fun γ hγ => (h1e γ hγ).trans (h2e γ (h.trans hγ))⟩
    rw [← h2e β1 h]
    exact h1l

/-- `LexLt` is translation invariant. -/
theorem lexLtAdd {a b : I} (c : I) (h : LexLt a b) : LexLt (a + c) (b + c) := by
  obtain ⟨β, hl, he⟩ := h
  refine ⟨β, ?_, fun γ hγ => ?_⟩
  · simp only [Finsupp.coe_add, Pi.add_apply]
    linarith
  · simp only [Finsupp.coe_add, Pi.add_apply, he γ hγ]

/-- Every countable subset of `I` has a strict lower bound. -/
theorem existsLowerBound {C : Set I} (hC : C.Countable) : ∃ l : I, ∀ c ∈ C, LexLt l c := by
  have hB : (⋃ c ∈ C, (c.support : Set OmegaOne)).Countable :=
    hC.biUnion fun c _ => (c.support.finite_toSet).countable
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hB
  obtain ⟨β, hβ⟩ := exists_gt b
  have hzero : ∀ c ∈ C, ∀ γ, β ≤ γ → c γ = 0 := by
    intro c hc γ hγ
    by_contra hne
    have := hb (mem_biUnion hc (Finsupp.mem_support_iff.2 hne))
    exact absurd (hβ.trans_le hγ) (not_lt.2 this)
  refine ⟨Finsupp.single β (-1), fun c hc => ⟨β, ?_, fun γ hγ => ?_⟩⟩
  · rw [hzero c hc β le_rfl]
    simp
  · rw [hzero c hc γ hγ.le, Finsupp.single_eq_of_ne hγ.ne']

/-- The underlying set of the witness. -/
def Space : Type := I × F

/-- The topology of the witness. -/
@[instance_reducible]
def topology : TopologicalSpace Space where
  IsOpen U := ∀ (i : I) (x : F), ((i, x) : Space) ∈ U →
    (∀ᶠ y in 𝓝 x, ((i, y) : Space) ∈ U) ∧ ∀ (j : I) (y : F), LexLt i j → ((j, y) : Space) ∈ U
  isOpen_univ := fun _ _ _ => ⟨Eventually.of_forall fun _ => mem_univ _, fun _ _ _ => mem_univ _⟩
  isOpen_inter := fun U V hU hV i x hx =>
    ⟨(hU i x hx.1).1.and (hV i x hx.2).1,
      fun j y h => ⟨(hU i x hx.1).2 j y h, (hV i x hx.2).2 j y h⟩⟩
  isOpen_sUnion := by
    rintro S hS i x ⟨U, hUS, hxU⟩
    exact ⟨(hS U hUS i x hxU).1.mono fun y hy => ⟨U, hUS, hy⟩,
      fun j y h => ⟨U, hUS, (hS U hUS i x hxU).2 j y h⟩⟩

attribute [local instance] topology

/-- Translation of the Boolean group `F`. -/
def flip (d : F) (z : F) : F := fun s => xor (z s) (d s)

/-- Translations of `F` are continuous. -/
theorem continuousFlip (d : F) : Continuous (flip d) :=
  continuous_pi fun s => (continuous_of_discreteTopology (f := fun b : Bool => xor b (d s))).comp
    (continuous_apply s)

/-- A translation in both coordinates. -/
noncomputable def shift (c : I) (d : F) (p : Space) : Space :=
  ((p : I × F).1 + c, flip d (p : I × F).2)

/-- Translations are continuous. -/
theorem continuousShift (c : I) (d : F) : Continuous (shift c d) := by
  rw [continuous_def]
  intro U hU i x hx
  obtain ⟨h1, h2⟩ := hU (i + c) (flip d x) hx
  refine ⟨((continuousFlip d).tendsto x).eventually h1, fun j y h => ?_⟩
  exact h2 (j + c) (flip d y) (lexLtAdd c h)

/-- The witness is homogeneous. -/
theorem homogeneous : HomogeneousSpace Space := by
  refine ⟨fun p q => ?_⟩
  let c : I := (q : I × F).1 - (p : I × F).1
  let d : F := flip (p : I × F).2 (q : I × F).2
  have hinv : ∀ r : Space, shift (-c) d (shift c d r) = r := by
    intro r
    change ((r : I × F).1 + c + -c, flip d (flip d (r : I × F).2)) = r
    refine Prod.ext (by simp) (funext fun s => ?_)
    simp [flip]
  have hinv' : ∀ r : Space, shift c d (shift (-c) d r) = r := by
    intro r
    change ((r : I × F).1 + -c + c, flip d (flip d (r : I × F).2)) = r
    refine Prod.ext (by simp) (funext fun s => ?_)
    simp [flip]
  refine ⟨⟨⟨shift c d, shift (-c) d, hinv, hinv'⟩, continuousShift c d, continuousShift (-c) d⟩,
    ?_⟩
  change ((p : I × F).1 + c, flip d (p : I × F).2) = q
  refine Prod.ext (by simp [c]) (funext fun s => ?_)
  simp only [d, flip]
  cases (p : I × F).2 s <;> cases (q : I × F).2 s <;> rfl

/-- The witness is sequentially compact: every sequence converges to every point over a strict
lower bound of its indices. -/
theorem seqCompact : SeqCompactSpace Space := by
  refine ⟨fun u _ => ?_⟩
  obtain ⟨l, hl⟩ := existsLowerBound (countable_range fun n => (u n : I × F).1)
  refine ⟨(show Space from (l, fun _ => false)), mem_univ _, id, strictMono_id, ?_⟩
  rw [tendsto_nhds]
  intro U hU hlU
  refine Eventually.of_forall fun n => ?_
  have := (hU l _ hlU).2 (u n : I × F).1 (u n : I × F).2 (hl _ ⟨n, rfl⟩)
  exact this

/-- The inclusion of the fibre over `0`. -/
def incl (y : F) : Space := ((0 : I), y)

/-- The inclusion of the fibre over `0` is an embedding. -/
theorem isEmbeddingIncl : IsEmbedding incl := by
  refine ⟨?_, fun y z h => congrArg Prod.snd (h : ((0 : I), y) = ((0 : I), z))⟩
  rw [isInducing_iff]
  ext V
  rw [isOpen_induced_iff]
  constructor
  · intro hV
    refine ⟨{p | ((p : I × F).1 = 0 ∧ (p : I × F).2 ∈ V) ∨ LexLt 0 (p : I × F).1}, ?_, ?_⟩
    · intro i x hx
      rcases hx with ⟨hi, hxV⟩ | hi
      · have hxV' : x ∈ V := hxV
        refine ⟨Filter.mem_of_superset (hV.mem_nhds hxV') fun y hy => Or.inl ⟨hi, hy⟩,
          fun j y h => Or.inr ?_⟩
        change i = 0 at hi
        subst hi
        exact h
      · exact ⟨Eventually.of_forall fun y => Or.inr hi, fun j y h => Or.inr (lexLtTrans hi h)⟩
    · ext y
      change ((0 : I) = 0 ∧ y ∈ V) ∨ LexLt 0 0 ↔ y ∈ V
      simp [lexLtIrrefl]
  · rintro ⟨U, hU, rfl⟩
    rw [isOpen_iff_mem_nhds]
    intro y hy
    exact (hU 0 y hy).1

open Classical in
/-- `βℕ` embeds in the Cantor cube `2 ^ 𝒫(ℕ)` by indicator functions. -/
theorem isEmbeddingIndicator :
    IsEmbedding (fun (u : Ultrafilter ℕ) (A : Set ℕ) ↦ decide (A ∈ u)) := by
  refine (Continuous.isClosedEmbedding (continuous_pi fun A ↦ ?_) fun u v h ↦ ?_).isEmbedding
  · refine continuous_discrete_rng.2 fun b ↦ ?_
    cases b
    · have : (fun u : Ultrafilter ℕ ↦ decide (A ∈ u)) ⁻¹' {false} = {u | Aᶜ ∈ u} := by
        ext u
        simp [Ultrafilter.compl_mem_iff_notMem]
      rw [this]
      exact ultrafilter_isOpen_basic _
    · have : (fun u : Ultrafilter ℕ ↦ decide (A ∈ u)) ⁻¹' {true} = {u | A ∈ u} := by
        ext u
        simp
      rw [this]
      exact ultrafilter_isOpen_basic _
  · refine Ultrafilter.ext fun A ↦ ?_
    simpa using congrFun h A

/-- The witness contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Space :=
  ⟨⟨_, isEmbeddingIncl.comp isEmbeddingIndicator⟩⟩

/-- TBE-OP-9610 has a positive answer. -/
theorem curated100Frontier9610 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9610 :=
  ⟨Space, topology, containsBetaNat, homogeneous, seqCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9610

end
end _Consolidated_026

-- Source: TbeOp9626.lean
section _Consolidated_027

/-!
# TBE-OP-9626

The coarsened `βℕ` is compact, not Baire, and has no
nontrivial convergent sequence.

The witness and lemmas are in `TopologyByExample.CoarseBetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CoarseBetaSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9626

/-- `Curated100Frontier9626` holds: the coarsened `βℕ` is compact, not Baire, and has no
nontrivial convergent sequence. -/
theorem curated100Frontier9626 : OpenProblems.FrontierMined.Curated100Frontier9626 :=
  ⟨CoarseBeta, inferInstance, inferInstance, not_baireSpace, not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9626

end
end _Consolidated_027

-- Source: TbeOp9639.lean
section _Consolidated_028

/-!
# A radial topological group that is not normal (TBE-OP-9639)

The group `TopologyByExample.ParityGroup.E` of finitely supported `ZMod 2`-valued functions with
coordinate sum `0`, with the product topology, is a Fréchet–Urysohn (hence radial) topological
group that is not normal.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9639

/-- `TBE-OP-9639`: a radial topological group that is not normal. -/
theorem curated100Frontier9639 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9639 :=
  ⟨ParityGroup.E, inferInstance, PolishSpaces.admitsTopologicalGroupStructure_of_addGroup,
    CompactHausdorff.frechetUrysohn_radial, ParityGroup.notNormalSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9639

end
end _Consolidated_028

-- Source: TbeOp9650.lean
section _Consolidated_029

/-!
# A hereditarily separable space with a dispersion point that is not hereditarily Lindelöf
(TBE-OP-9650)

The witness and its properties are in `TopologyByExample.Spaces.WithGenericPoint`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.WithGenericPoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9650

/-- TBE-OP-9650 holds: there is a hereditarily separable space with a dispersion point that is
not hereditarily Lindelöf. -/
theorem curated100Frontier9650 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9650 :=
  ⟨WithGeneric OmegaOneInitialCantor, inferInstance, hasDispersionPoint,
    hereditarilySeparableSpace,
    not_hereditarilyLindelofSpace OmegaOneInitialCantor.not_lindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9650

end
end _Consolidated_029

-- Source: TbeOp9653.lean
section _Consolidated_030

/-!
# TBE-OP-9653

TBE-OP-9653 has a positive answer: `TailSpace` is a locally compact P-space that is not locally path
connected. The proof uses `TopologyByExample.Spaces.OmegaOneTailPoint`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9653

open TopologyByExample.OmegaOneTailPoint

/-- TBE-OP-9653 has a positive answer: `TailSpace` is a locally compact P-space that is not locally
path connected. -/
theorem curated100Frontier9653 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9653 :=
  ⟨TailSpace, inferInstance, inferInstance, inferInstance, TailSpace.notLocallyPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9653

end
end _Consolidated_030

-- Source: TbeOp9680.lean
section _Consolidated_031

/-!
# A contractible homogeneous space that is not locally path connected (TBE-OP-9680)

The sequences in the cone over the Cantor set with infinitely many apex and infinitely many other
coordinates (`TopologyByExample.ConeSeq.Space`) form a contractible homogeneous space that is not
locally path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9680

/-- TBE-OP-9680 has a positive answer: sequences in the cone over the Cantor set with infinitely
many apex and infinitely many other coordinates form a contractible homogeneous space that is not
locally path-connected. -/
theorem curated100Frontier9680 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9680 :=
  ⟨ConeSeq.Space, inferInstance,
    ConeSeq.contractibleSpace,
    ConeSeq.homogeneousSpace,
    ConeSeq.not_locallyPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9680

end
end _Consolidated_031

-- Source: TbeOp9689.lean
section _Consolidated_032

/-!
# TBE-OP-9689

TBE-OP-9689: the cone over Bing's Example H has the fixed-point property and is perfectly normal,
but is not fully normal. The proof uses
`TopologyByExample.Theorems.TotallyDisconnectedConeFixedPoint`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9689

open TopologyByExample.TotallyDisconnectedConeFixedPoint

/-- TBE-OP-9689: the cone over Bing's Example H has the fixed-point property and is perfectly
normal, but is not fully normal. -/
theorem curated100Frontier9689 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9689 := by
  refine ⟨BingExampleHCone.Space, inferInstance, fixedPointProperty_uniformCone,
    BingExampleHCone.perfectlyNormalSpace, ?_⟩
  rintro ⟨hfull, -⟩
  have := FullyT4Space.paracompactSpace (X := BingExampleHCone.Space)
  exact BingExampleHCone.not_metacompactSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp9689

end
end _Consolidated_032

-- Source: TbeOp9719.lean
section _Consolidated_033

/-!
# A homogeneous sequentially compact space without countable tightness (TBE-OP-9719)

Consider the subspace of the Cantor cube `2^ℝ` consisting of the indicator functions of the
countable and the cocountable subsets of `ℝ`. It is closed under pointwise exclusive or, so the
translations `f ↦ f xor k` act transitively by homeomorphisms and the space is homogeneous.
A sequence has a subsequence of a single type, say all with countable support; off the union `E`
of the supports the terms are constant, and since `2^E` is a compact metrizable cube a further
subsequence converges on `E`; the limit, extended constantly off `E`, is again in the space. The
constant function `1` lies in the closure of the finitely supported functions, but no countable
family of them accumulates at `1`, because they all vanish at a common coordinate.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9719

/-- The indicator functions of countable and cocountable subsets of `ℝ`. -/
def countableCocountable : Set (ℝ → Bool) :=
  {f | (f ⁻¹' {true}).Countable ∨ (f ⁻¹' {false}).Countable}

/-- The countable–cocountable subspace of `2^ℝ`. -/
abbrev CountableCocountable : Type := countableCocountable

namespace CountableCocountable

theorem xor_mem {f k : ℝ → Bool} (hf : f ∈ countableCocountable) (hk : k ∈ countableCocountable) :
    (fun i ↦ xor (f i) (k i)) ∈ countableCocountable := by
  rcases hf with hf | hf <;> rcases hk with hk | hk
  · refine Or.inl ((hf.union hk).mono fun i hi ↦ ?_)
    simp only [mem_preimage, mem_singleton_iff, mem_union] at hi ⊢
    cases hfi : f i <;> cases hki : k i <;> simp_all
  · refine Or.inr ((hf.union hk).mono fun i hi ↦ ?_)
    simp only [mem_preimage, mem_singleton_iff, mem_union] at hi ⊢
    cases hfi : f i <;> cases hki : k i <;> simp_all
  · refine Or.inr ((hf.union hk).mono fun i hi ↦ ?_)
    simp only [mem_preimage, mem_singleton_iff, mem_union] at hi ⊢
    cases hfi : f i <;> cases hki : k i <;> simp_all
  · refine Or.inl ((hf.union hk).mono fun i hi ↦ ?_)
    simp only [mem_preimage, mem_singleton_iff, mem_union] at hi ⊢
    cases hfi : f i <;> cases hki : k i <;> simp_all

/-- Translation by `k`: pointwise exclusive or. -/
def translate (k : CountableCocountable) : CountableCocountable ≃ₜ CountableCocountable where
  toFun f := ⟨fun i ↦ xor (f.val i) (k.val i), xor_mem f.property k.property⟩
  invFun f := ⟨fun i ↦ xor (f.val i) (k.val i), xor_mem f.property k.property⟩
  left_inv f := by
    ext i
    simp
  right_inv f := by
    ext i
    simp
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    exact (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (k.val i))).comp
      ((continuous_apply i).comp continuous_subtypeVal)
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    exact (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (k.val i))).comp
      ((continuous_apply i).comp continuous_subtypeVal)

theorem homogeneousSpace : HomogeneousSpace CountableCocountable := by
  refine ⟨fun x y ↦ ⟨translate ⟨fun i ↦ xor (x.val i) (y.val i),
    xor_mem x.property y.property⟩, ?_⟩⟩
  ext i
  simp [translate]

/-- A sequence all of whose terms take the value `b` only on a countable set has a convergent
subsequence. -/
theorem exists_tendsto_of_forall (w : ℕ → CountableCocountable) (b : Bool)
    (hw : ∀ n, ((w n).val ⁻¹' {b}).Countable) :
    ∃ (a : CountableCocountable) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (w ∘ φ) atTop (𝓝 a) := by
  let E : Set ℝ := ⋃ n, (w n).val ⁻¹' {b}
  have hE : E.Countable := countable_iUnion hw
  have := hE.to_subtype
  have hoff : ∀ n, ∀ i ∉ E, (w n).val i = !b := fun n i hi ↦ by
    by_contra h
    exact hi (mem_iUnion.2 ⟨n, by simpa using h⟩)
  obtain ⟨g, φ, hφ, hg⟩ := SeqCompactSpace.tendsto_subseq (fun n (i : E) ↦ (w n).val i)
  classical
  let F : ℝ → Bool := fun i ↦ if h : i ∈ E then g ⟨i, h⟩ else !b
  have hF : F ∈ countableCocountable := by
    have hsub : F ⁻¹' {b} ⊆ E := fun i hi ↦ by
      by_contra h
      simp [F, h] at hi
    cases b
    · exact Or.inr (hE.mono hsub)
    · exact Or.inl (hE.mono hsub)
  refine ⟨⟨F, hF⟩, φ, hφ, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  by_cases hi : i ∈ E
  · have := (continuous_apply (⟨i, hi⟩ : E)).continuousAt.tendsto.comp hg
    simpa [F, hi, Function.comp_def] using this
  · have : (fun n ↦ ((w ∘ φ) n).val i) = fun _ ↦ F i := by
      ext n
      simp [F, hi, hoff _ i hi]
    simp only [Function.comp_def] at this ⊢
    rw [this]
    exact tendsto_const_nhds

theorem seqCompactSpace : SeqCompactSpace CountableCocountable := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases h : ∃ᶠ n in atTop, ((u n).val ⁻¹' {true}).Countable
  · obtain ⟨ψ, hψ, hψu⟩ := extraction_of_frequently_atTop h
    obtain ⟨a, φ, hφ, ha⟩ := exists_tendsto_of_forall (u ∘ ψ) true hψu
    exact ⟨a, mem_univ _, ψ ∘ φ, hψ.comp hφ, ha⟩
  · rw [not_frequently] at h
    have h' : ∃ᶠ n in atTop, ((u n).val ⁻¹' {false}).Countable :=
      (h.mono fun n hn ↦ (u n).property.resolve_left hn).frequently
    obtain ⟨ψ, hψ, hψu⟩ := extraction_of_frequently_atTop h'
    obtain ⟨a, φ, hφ, ha⟩ := exists_tendsto_of_forall (u ∘ ψ) false hψu
    exact ⟨a, mem_univ _, ψ ∘ φ, hψ.comp hφ, ha⟩

theorem not_countablyTightSpace : ¬ CountablyTightSpace CountableCocountable := by
  rintro ⟨h⟩
  let one : CountableCocountable := ⟨fun _ ↦ true, Or.inr (by simp)⟩
  let A : Set CountableCocountable := {f | (f.val ⁻¹' {true}).Finite}
  have hA : one ∈ closure A := by
    rw [mem_closure_iff]
    intro o ho hone
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 ho
    obtain ⟨I, u, hu, hIV⟩ := isOpen_pi_iff.1 hV _ hone
    classical
    let f : ℝ → Bool := fun i ↦ decide (i ∈ I)
    have hfin : (f ⁻¹' {true}).Finite := I.finite_toSet.subset fun i hi ↦ by simpa [f] using hi
    refine ⟨⟨f, Or.inl hfin.countable⟩, hIV fun i hi ↦ ?_, hfin⟩
    have hi' : i ∈ I := hi
    have := (hu i hi).2
    simpa [f, hi', one] using this
  obtain ⟨C, hCA, hC, hoC⟩ := h A one hA
  let T : Set ℝ := ⋃ c ∈ C, (c : CountableCocountable).val ⁻¹' {true}
  have hT : T.Countable := hC.biUnion fun c hc ↦ (hCA hc).countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ T := by
    by_contra hcon
    push Not at hcon
    exact Cardinal.not_countable_real (hT.mono fun i _ ↦ hcon i)
  have ho : IsOpen ((fun f : CountableCocountable ↦ f.val i) ⁻¹' {true}) :=
    (isOpen_discrete {true}).preimage ((continuous_apply i).comp continuous_subtypeVal)
  obtain ⟨c, hci, hcC⟩ := mem_closure_iff.1 hoC _ ho rfl
  exact hi (mem_biUnion hcC hci)

end CountableCocountable

/-- TBE-OP-9719 holds: the countable–cocountable subspace of `2^ℝ` is homogeneous and
sequentially compact but not countably tight. -/
theorem curated100Frontier9719 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9719 :=
  ⟨CountableCocountable, inferInstance, CountableCocountable.homogeneousSpace,
    CountableCocountable.seqCompactSpace, CountableCocountable.not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9719

end
end _Consolidated_033

-- Source: TbeOp9743.lean
section _Consolidated_034

/-!
# The Khalimsky topology on `ω₁` is not `σ`-compact (TBE-OP-9743)

The Khalimsky topology on the countable ordinals is locally relatively compact and strongly
connected (it is connected, locally connected and scattered), and it is not Lindelöf, hence not
`σ`-compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9743

/-- The Khalimsky topology on `ω₁` is not `σ`-compact. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace KhalimskyOmegaOneOpen := fun _ ↦
  KhalimskyOmegaOneOpen.not_lindelofSpace inferInstance

/-- `TBE-OP-9743`: there is a locally relatively compact, strongly connected space that is not
`σ`-compact. -/
theorem curated100Frontier9743 : OpenProblems.FrontierMined.Curated100Frontier9743 :=
  ⟨KhalimskyOmegaOneOpen, inferInstance,
    KhalimskyOmegaOneOpen.locallyRelativelyCompactSpace,
    KhalimskyOmegaOneOpen.stronglyConnectedSpace, not_sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9743

end
end _Consolidated_034

-- Source: TbeOp9747.lean
section _Consolidated_035

/-!
# No pseudocompact topological group is meagre in itself (TBE-OP-9747)

Every topological group is completely regular (its right uniformity induces its topology), with
no separation axiom, so a pseudocompact topological group is a nonempty Baire space
(`TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegularSpace`) and is not meagre in
itself.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9747

open TopologyByExample.OpenProblems.FrontierMined

/-- **TBE-OP-9747** fails: a pseudocompact topological group is a nonempty Baire space, so it is
not meagre in itself. -/
theorem not_curated100Frontier9747 : ¬ Curated100Frontier9747 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hmeagre⟩
  have : CompletelyRegularSpace X :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace X, rfl⟩
  have : BaireSpace X := PseudocompactSpace.baireSpace_of_completelyRegularSpace
  exact hmeagre (not_isMeagre_of_isOpen isOpen_univ ⟨1, mem_univ _⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp9747

end
end _Consolidated_035

-- Source: TbeOp9754.lean
section _Consolidated_036

/-!
# A homogeneous ultraconnected space that is not locally connected (TBE-OP-9754)

The history tree `TopologyByExample.HistoryTree.Pt` is homogeneous and ultraconnected but not
locally connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.HistoryTree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9754

/-- `Curated100Frontier9754` holds: the history tree is homogeneous, ultraconnected, and not
locally connected. -/
theorem curated100Frontier9754 : OpenProblems.FrontierMined.Curated100Frontier9754 :=
  ⟨Pt, inferInstance, homogeneousSpace, ultraconnectedSpace, notLocallyConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9754

end
end _Consolidated_036

-- Source: TbeOp9755.lean
section _Consolidated_037

/-!
# Locally relatively compact P-spaces are paracompact (TBE-OP-9755)

Every locally relatively compact `P`-space is paracompact
(`TopologyByExample.PSpaceParacompact.paracompactSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.PSpaceParacompact

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9755

/-- There is no locally relatively compact P-space that is not paracompact. -/
theorem not_curated100Frontier9755 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9755 := by
  rintro ⟨X, _, h₁, h₂, h₃⟩
  exact h₃ paracompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp9755

end
end _Consolidated_037

-- Source: TbeOp9770.lean
section _Consolidated_038

/-!
# A Noetherian P-space that is not locally path connected (TBE-OP-9770)

The countable ordinals with an extra point (`TopologyByExample.OmegaOneTailSpace`) form a
Noetherian P-space that is not locally path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9770

/-- `Curated100Frontier9770` holds: the countable ordinals with an extra point form a Noetherian
P-space that is not locally path connected. -/
theorem curated100Frontier9770 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9770 :=
  ⟨OmegaOneTailSpace, inferInstance, inferInstance, OmegaOneTailSpace.pSpace,
    OmegaOneTailSpace.not_locallyPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9770

end
end _Consolidated_038

-- Source: TbeOp9784.lean
section _Consolidated_039

/-!
# A biconnected hereditarily separable space that is not Lindelöf (TBE-OP-9784)

The witness and its properties are in `TopologyByExample.Spaces.PointedCofiniteLeftRayOmegaOne`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.PointedCofiniteLeftRayOmegaOne

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9784

/-- Resolution of `TBE-OP-9784`: the countable ordinals with the topology of
`PointedCofiniteLeftRayOmegaOne.Space` are biconnected
and hereditarily separable and not hereditarily Lindelöf. -/
theorem curated100Frontier9784 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9784 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_hereditarilyLindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9784

end
end _Consolidated_039

-- Source: TbeOp9800.lean
section _Consolidated_040

/-!
# TBE-OP-9800

The Cantor space with countable sets made closed is
homogeneous and totally separated but not semiregular.

The witness and lemmas are in `TopologyByExample.CountablyClosedCantor`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CountablyClosedCantor

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9800

/-- `Curated100Frontier9800` holds: the Cantor space with countable sets made closed is
homogeneous and totally separated but not semiregular. -/
theorem curated100Frontier9800 : OpenProblems.FrontierMined.Curated100Frontier9800 :=
  ⟨CR, inferInstance, inferInstance, inferInstance, not_semiregularSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9800

end
end _Consolidated_040

-- Source: TbeOp9802.lean
section _Consolidated_041

/-!
# TBE-OP-9802

No linearly orderable space is meagre and fails to be zero-dimensional.

The lemmas are in `TopologyByExample.OrderTopologyNotMeagre`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OrderTopologyNotMeagre

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9802

/-- `TBE-OP-9802`: no linearly orderable space is meagre and fails to be zero-dimensional. -/
theorem not_curated100Frontier9802 : ¬Curated100Frontier9802 := by
  rintro ⟨X, t, ⟨o, ho⟩, hm, hz⟩
  have htd : ¬TotallyDisconnectedSpace X := fun h ↦
    hz (@OrderTopologyZeroDimensional.zeroDimensionalSpace X t o ho h)
  have : ∃ s : Set X, IsPreconnected s ∧ ∃ p ∈ s, ∃ q ∈ s, p < q := by
    by_contra h
    push Not at h
    exact htd ⟨fun s _ hs p hp q hq ↦ le_antisymm (h s hs q hq p hp) (h s hs p hp q hq)⟩
  obtain ⟨s, hs, p, hp, q, hq, hpq⟩ := this
  exact hm (not_isMeagre_univ (fun C hC hpC ↦ hs.subset_isClopen hC ⟨p, hp, hpC⟩ hq) hpq)

end TopologyByExample.OpenProblems.Solutions.TbeOp9802

end
end _Consolidated_041

-- Source: TbeOp9803.lean
section _Consolidated_042

/-!
# Locally compact P-spaces are locally connected (TBE-OP-9803)

In a compact space every nonempty closed set contains a minimal nonempty closed set, and distinct
minimal nonempty closed sets are disjoint. In a compact P-space there are only finitely many of
them: otherwise choose points `m i` in infinitely many distinct ones `M i`; every point `y` has an
open neighbourhood, the intersection of the complements of the countably many `M i` not
containing `y`, which contains at most one `m i`, and finitely many of these neighbourhoods
cover the space. Every point `y` is connected (through the connected set `closure {y}`) to a point
of some minimal closed set, so a compact P-space has finitely many connected components; each is
closed, so each is also open.

If `X` is a locally compact P-space, `x ∈ X` and `U` is a neighbourhood of `x`, take a compact
neighbourhood `K ⊆ U` of `x`. As a subspace `K` is a compact P-space, so the component of `x` in
`K` is open in `K`, and it is a connected neighbourhood of `x` inside `U`. No separation axiom is
assumed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9803

variable {X : Type*} [TopologicalSpace X]

/-- The minimal nonempty closed subsets of a space. -/
def minimalClosedSets (X : Type*) [TopologicalSpace X] : Set (Set X) :=
  {M | M.Nonempty ∧ IsClosed M ∧ ∀ M' ⊆ M, M'.Nonempty → IsClosed M' → M' = M}

/-- Two minimal nonempty closed sets that meet are equal. -/
theorem eq_of_mem_minimalClosedSets {M N : Set X} (hM : M ∈ minimalClosedSets X)
    (hN : N ∈ minimalClosedSets X) (h : (M ∩ N).Nonempty) : M = N := by
  have h1 := hM.2.2 (M ∩ N) inter_subset_left h (hM.2.1.inter hN.2.1)
  have h2 := hN.2.2 (M ∩ N) inter_subset_right h (hM.2.1.inter hN.2.1)
  rw [← h1, h2]

/-- A compact P-space has only finitely many minimal nonempty closed sets. -/
theorem finite_minimalClosedSets [CompactSpace X] [PSpace X] : (minimalClosedSets X).Finite := by
  by_contra hinf
  have : Infinite (minimalClosedSets X) := infinite_coe_iff.2 hinf
  let e := Infinite.natEmbedding (minimalClosedSets X)
  have hne : ∀ i, ((e i : minimalClosedSets X) : Set X).Nonempty := fun i ↦ (e i).property.1
  choose m hm using hne
  have key : ∀ y : X, ∃ W, IsOpen W ∧ y ∈ W ∧ {n | m n ∈ W}.Subsingleton := by
    intro y
    let W := ⋂ i : {i // y ∉ ((e i : minimalClosedSets X) : Set X)},
      ((e i.val : minimalClosedSets X) : Set X)ᶜ
    refine ⟨W, PSpace.isOpen_iInter _ fun i ↦ (e i.val).property.2.1.isOpen_compl,
      mem_iInter.2 fun i ↦ i.property, ?_⟩
    have hy : ∀ n, m n ∈ W → y ∈ ((e n : minimalClosedSets X) : Set X) := by
      intro n hn
      by_contra hy
      exact mem_iInter.1 hn ⟨n, hy⟩ (hm n)
    intro a ha b hb
    have h := eq_of_mem_minimalClosedSets (e a).property (e b).property ⟨y, hy a ha, hy b hb⟩
    exact e.injective (Subtype.ext h)
  choose W hWo hyW hWs using key
  obtain ⟨t, -, hcover⟩ := isCompact_univ.elim_nhds_subcover W
    fun y _ ↦ (hWo y).mem_nhds (hyW y)
  have : (univ : Set ℕ) ⊆ ⋃ y ∈ t, {n | m n ∈ W y} := by
    intro n _
    simpa using hcover (mem_univ (m n))
  exact infinite_univ ((t.finite_toSet.biUnion fun y _ ↦ (hWs y).finite).subset this)

/-- In a compact P-space every connected component is open. -/
theorem isOpen_connectedComponent [CompactSpace X] [PSpace X] (x : X) :
    IsOpen (connectedComponent x) := by
  have : Nonempty X := ⟨x⟩
  have hpt : ∀ M ∈ minimalClosedSets X, ∃ p, p ∈ M := fun M hM ↦ hM.1
  choose! p hp using hpt
  have hcov : ∀ y : X, ∃ M ∈ minimalClosedSets X,
      connectedComponent y = connectedComponent (p M) := by
    intro y
    obtain ⟨M, hMy, hMne, hMc, hMmin⟩ :=
      isClosed_closure.exists_minimal_nonempty_closed_subset (singleton_nonempty y).closure
    have hM : M ∈ minimalClosedSets X := ⟨hMne, hMc, hMmin⟩
    refine ⟨M, hM, connectedComponent_eq ?_⟩
    exact isConnected_singleton.closure.isPreconnected.subset_connectedComponent
      (subset_closure rfl) (hMy (hp M hM))
  have hcompl : (connectedComponent x)ᶜ = ⋃ M ∈ {M ∈ minimalClosedSets X |
      connectedComponent (p M) ≠ connectedComponent x}, connectedComponent (p M) := by
    ext z
    simp only [mem_compl_iff, mem_iUnion, mem_ofPred_eq, exists_prop]
    constructor
    · intro hz
      obtain ⟨M, hM, hzM⟩ := hcov z
      refine ⟨M, ⟨hM, fun h ↦ hz ?_⟩, hzM ▸ mem_connectedComponent⟩
      rw [← h, ← hzM]
      exact mem_connectedComponent
    · rintro ⟨M, ⟨hM, hne⟩, hz⟩ hzx
      exact hne ((connectedComponent_eq hz).trans (connectedComponent_eq hzx).symm)
  rw [← isClosed_compl_iff, hcompl]
  exact (finite_minimalClosedSets.subset fun (M : Set X) (h : M ∈ {M ∈ minimalClosedSets X |
      connectedComponent (p M) ≠ connectedComponent x}) ↦ h.1).isClosed_biUnion
    fun _ _ ↦ isClosed_connectedComponent

/-- A locally compact P-space is locally connected. -/
theorem locallyConnectedSpace [LocallyCompactSpace X] [PSpace X] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x U hU
  obtain ⟨K, hKx, hKU, hK⟩ := local_compact_nhds hU
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  let x' : K := ⟨x, mem_of_mem_nhds hKx⟩
  obtain ⟨W, hW, hWC⟩ := isOpen_induced_iff.1 (isOpen_connectedComponent x')
  refine ⟨(↑) '' connectedComponent x', ?_,
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn,
    (image_subset_range _ _).trans (by simpa using hKU)⟩
  have hxW : x ∈ W := by
    have : x' ∈ (Subtype.val ⁻¹' W : Set K) := hWC ▸ mem_connectedComponent
    exact this
  refine Filter.mem_of_superset (Filter.inter_mem (hW.mem_nhds hxW) hKx) ?_
  rintro y ⟨hyW, hyK⟩
  refine ⟨⟨y, hyK⟩, ?_, rfl⟩
  rw [← hWC]
  exact hyW

/-- `TBE-OP-9803` has a negative answer: every locally compact P-space is locally connected. -/
theorem not_curated100Frontier9803 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9803 := by
  rintro ⟨X, _, hc, hp, hl⟩
  exact hl locallyConnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp9803

end
end _Consolidated_042

-- Source: TbeOp9814.lean
section _Consolidated_043

/-!
# A hereditarily Lindelöf, totally separated space without countable tightness (TBE-OP-9814)

The Cantor set with the countable-complement extension of its topology
(`TopologyByExample.CantorCocountableExtension`) is hereditarily Lindelöf and totally separated,
and does not have countable tightness.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9814

/-- `TBE-OP-9814` has a positive answer. -/
theorem curated100Frontier9814 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9814 :=
  ⟨CantorCocountableExtension, inferInstance, inferInstance, inferInstance,
    CantorCocountableExtension.not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9814

end
end _Consolidated_043

-- Source: TbeOp9822.lean
section _Consolidated_044

/-!
# A pseudocompact group that is not countably compact (TBE-OP-9822)

Let `I = ℕ × ℝ` and `G = (ℤ/2)^I` with the product topology. For a finite set `S ⊆ ℕ` let `r_S`
be the indicator of the rows `S × ℝ`. The subgroup `H ⊆ G` of the vectors that differ from some
`r_S` in only countably many coordinates is a topological group, and:

* `H` is pseudocompact. If a continuous `f : H → ℝ` were unbounded, pick `hₙ ∈ H` with
  `|f hₙ| > n` and finite sets `Dₙ ⊆ I` such that `|f| > n` on the points of `H` agreeing with `hₙ`
  on `Dₙ`. On the countable set `C = ⋃ Dₙ`, a subsequence of the restrictions `hₙ|C` converges, to
  `y` say; extend `y` by zero to `h ∈ H`. Near `h` the function `f` is bounded, but every basic
  neighbourhood of `h` contains, for late `n` in the subsequence, a finitely supported point
  agreeing with `hₙ` on `Dₙ`.
* `H` is not countably compact: the indicators of the rows `0, …, n` lie in `H` and converge in
  `G` to the constant vector `1`, which is not in `H`.

This settles TBE-OP-9822 positively.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9822

/-- The index set of coordinates: rows `ℕ`, each a copy of `ℝ`. -/
abbrev I : Type := ℕ × ℝ

/-- The indicator of the rows in `S`. -/
def ind (S : Finset ℕ) (i : I) : Fin 2 := if i.1 ∈ S then 1 else 0

/-- Sums of row indicators are row indicators. -/
theorem ind_add_ind (S T : Finset ℕ) (i : I) : ind S i + ind T i = ind (symmDiff S T) i := by
  simp only [ind, Finset.mem_symmDiff]
  by_cases hS : i.1 ∈ S <;> by_cases hT : i.1 ∈ T <;> simp [hS, hT]

/-- In `ℤ/2` every element is its own negative. -/
theorem neg_fin2 (a : Fin 2) : -a = a := by fin_cases a <;> decide

/-- The vectors that differ from a finite union of rows in countably many coordinates. -/
def H : AddSubgroup (I → Fin 2) where
  carrier := {x | ∃ S : Finset ℕ, {i | x i ≠ ind S i}.Countable}
  zero_mem' := ⟨∅, by simp [ind]⟩
  add_mem' := by
    rintro x y ⟨S, hS⟩ ⟨T, hT⟩
    refine ⟨symmDiff S T, (hS.union hT).mono fun i hi ↦ ?_⟩
    by_contra hc
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hc
    exact hi (by simp only [Pi.add_apply, hc.1, hc.2, ind_add_ind])
  neg_mem' := by
    rintro x ⟨S, hS⟩
    exact ⟨S, by simpa [neg_fin2] using hS⟩

/-- Countably supported vectors lie in `H`. -/
theorem mem_H_of_countable {x : I → Fin 2} (hx : {i | x i ≠ 0}.Countable) : x ∈ H :=
  ⟨∅, by simpa [ind] using hx⟩

/-- Basic neighbourhoods in `H` are determined by finitely many coordinates. -/
theorem exists_finset_of_isOpen {U : Set H} (hU : IsOpen U) {h : H} (hh : h ∈ U) :
    ∃ D : Finset I, ∀ g : H, (∀ i ∈ D, g.val i = h.val i) → g ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨D, u, hu, hsub⟩ := isOpen_pi_iff.1 hV h.val hh
  refine ⟨D, fun g hg ↦ hsub fun i hi ↦ ?_⟩
  rw [hg i hi]
  exact (hu i hi).2

/-- Continuous real functions on `H` are bounded. -/
theorem exists_bound (f : C(H, ℝ)) : ∃ M : ℝ, ∀ h, |f h| ≤ M := by
  classical
  by_contra hcon
  push Not at hcon
  choose h hh using fun n : ℕ ↦ hcon n
  have hUn : ∀ n : ℕ, ∃ D : Finset I, ∀ g : H, (∀ i ∈ D, g.val i = (h n).val i) →
      (n : ℝ) < |f g| := fun n ↦
    exists_finset_of_isOpen (U := {g : H | (n : ℝ) < |f g|})
      (isOpen_lt continuous_const (continuous_abs.comp f.continuous)) (hh n)
  choose D hD using hUn
  set C : Set I := ⋃ n, (D n : Set I)
  have hC : C.Countable := countable_iUnion fun n ↦ (D n).countable_toSet
  have : Countable C := hC.to_subtype
  let y : ℕ → C → Fin 2 := fun n c ↦ (h n).val c
  obtain ⟨yl, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq y
  let hl : I → Fin 2 := fun i ↦ if hi : i ∈ C then yl ⟨i, hi⟩ else 0
  have hlH : hl ∈ H := mem_H_of_countable (hC.mono fun i hi ↦ by
    by_contra hiC
    exact hi (by simp [hl, hiC]))
  set h₀ : H := ⟨hl, hlH⟩
  obtain ⟨D₀, hD₀⟩ := exists_finset_of_isOpen (U := {g : H | |f g| < |f h₀| + 1})
    (isOpen_lt (continuous_abs.comp f.continuous) continuous_const)
    (show |f h₀| < |f h₀| + 1 by linarith)
  have hev1 : ∀ᶠ k in atTop, ∀ i ∈ D₀, ∀ hi : i ∈ C, y (φ k) ⟨i, hi⟩ = yl ⟨i, hi⟩ := by
    rw [eventually_all_finset]
    intro i _
    by_cases hi : i ∈ C
    · have := (tendsto_pi_nhds.1 hlim) ⟨i, hi⟩
      rw [nhds_discrete, tendsto_pure] at this
      exact this.mono fun k hk _ ↦ hk
    · exact Eventually.of_forall fun k hi' ↦ absurd hi' hi
  have hev2 : ∀ᶠ k : ℕ in atTop, |f h₀| + 1 < (k : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually_gt_atTop _
  obtain ⟨k, hk1, hk2⟩ := (hev1.and hev2).exists
  set n := φ k
  have hkn : (k : ℝ) ≤ n := by exact_mod_cast hφ.id_le k
  let z : I → Fin 2 := fun i ↦ if i ∈ D₀ then hl i else if i ∈ D n then (h n).val i else 0
  have hzH : z ∈ H := mem_H_of_countable (((D₀ ∪ D n).countable_toSet).mono fun i hi ↦ by
    by_contra hiD
    simp only [Finset.coe_union, mem_union, Finset.mem_coe, not_or] at hiD
    exact hi (by simp [z, hiD.1, hiD.2]))
  have h1 : |f ⟨z, hzH⟩| < |f h₀| + 1 := hD₀ ⟨z, hzH⟩ fun i hi ↦ by simp [z, hi, h₀]
  have h2 : (n : ℝ) < |f ⟨z, hzH⟩| := hD n ⟨z, hzH⟩ fun i hi ↦ by
    by_cases hi0 : i ∈ D₀
    · have hiC : i ∈ C := mem_iUnion.2 ⟨n, hi⟩
      simp only [z, hi0, ite_true, hl, hiC, dite_true]
      exact (hk1 i hi0 hiC).symm
    · simp [z, hi0, hi]
  linarith

/-- `H` is pseudocompact. -/
theorem pseudocompactSpace : TopologyByExample.PseudocompactSpace H := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨M, hM⟩ := exists_bound f
  exact ⟨⟨M, by rintro _ ⟨h, rfl⟩; exact (le_abs_self _).trans (hM h)⟩,
    ⟨-M, by rintro _ ⟨h, rfl⟩; exact neg_le.1 ((neg_le_abs _).trans (hM h))⟩⟩

/-- The constant vector `1` is not in `H`. -/
theorem one_notMem : (fun _ ↦ (1 : Fin 2)) ∉ H := by
  rintro ⟨S, hS⟩
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset S
  apply Cardinal.not_countable_real
  refine (hS.preimage (f := fun t : ℝ ↦ ((n, t) : I)) fun a b h ↦ (Prod.ext_iff.1 h).2).mono ?_
  intro t _
  simp [ind, hn]

/-- `H` is not countably compact. -/
theorem not_countablyCompactSpace : ¬ CountablyCompactSpace H := by
  intro hcc
  let s : ℕ → H := fun n ↦ ⟨ind (Finset.range (n + 1)), ⟨Finset.range (n + 1), by simp⟩⟩
  obtain ⟨a, -, ha⟩ := hcc.isCountablyCompact_univ.seq_clusterPt s (Eventually.of_forall fun _ ↦
    mem_univ _)
  have hlim : Tendsto (fun n ↦ (s n).val) atTop (𝓝 fun _ ↦ (1 : Fin 2)) := by
    refine tendsto_pi_nhds.2 fun i ↦ ?_
    rw [nhds_discrete, tendsto_pure]
    refine (eventually_ge_atTop i.1).mono fun n hn ↦ ?_
    simp [s, ind, Nat.lt_succ_of_le hn]
  have hcl : MapClusterPt a.val atTop (fun n ↦ (s n).val) :=
    ha.continuousAt_comp continuous_subtypeVal.continuousAt
  have := eq_of_nhds_neBot (hcl.clusterPt.mono hlim)
  exact one_notMem (this ▸ a.property)

/-- TBE-OP-9822 holds: there is a pseudocompact topological group that is not countably
compact. -/
theorem curated100Frontier9822 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9822 :=
  ⟨Multiplicative H, inferInstance, ⟨inferInstance, inferInstance⟩, pseudocompactSpace,
    not_countablyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9822

end
end _Consolidated_044

-- Source: TbeOp9828.lean
section _Consolidated_045

/-!
# An anticompact realcompact space that is not totally disconnected (TBE-OP-9828)

The reals with the initial topology of the identity and all thin spikes are realcompact, have only
finite compact sets, and are connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9828

/-- TBE-OP-9828 has a positive answer: the reals refined by thin spikes. -/
theorem curated100Frontier9828 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9828 :=
  ⟨SparseSpikes.Sp, inferInstance, SparseSpikes.anticompactSpace, SparseSpikes.realcompactSpace,
    SparseSpikes.notTotallyDisconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9828

end
end _Consolidated_045

-- Source: TbeOp9831.lean
section _Consolidated_046

/-!
# Every anticompact radial space is a P-space (TBE-OP-9831)

A radial anticompact space is a P-space
(`TopologyByExample.AnticompactSpace.pSpace_of_radialSpace`), so none fails to be one.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9831

open TopologyByExample.OpenProblems.FrontierMined

/-- No anticompact radial space fails to be a P-space. -/
theorem not_curated100Frontier9831 : ¬Curated100Frontier9831 := by
  rintro ⟨X, _, hA, hR, hP⟩
  exact hP AnticompactSpace.pSpace_of_radialSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp9831

end
end _Consolidated_046

-- Source: TbeOp9854.lean
section _Consolidated_047

/-!
# An Urysohn space with the fixed-point property, not functionally Hausdorff (TBE-OP-9854)

Roy's lattice space is countable, Urysohn and connected with more than one point. Being countable
and Hausdorff it has no nonconstant paths, so the uniform-height cone over it has the fixed-point
property (`TopologyByExample.UniformCone.fixedPointProperty`). The cone over an Urysohn space
is Urysohn. Being countable and connected, Roy's lattice space is not functionally Hausdorff, and
neither is the cone, which contains a copy of it.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9854

open UniformCone

/-- Roy's lattice space is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace_roy : ¬ FunctionallyHausdorffSpace RoyLattice.Space := by
  intro h
  have := totallySeparatedSpace_of_countable (X := RoyLattice.Space)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne RoyLattice.Space
  exact hxy ((isPreconnected_univ (α := RoyLattice.Space)).subsingleton (mem_univ x) (mem_univ y))

/-- Roy's lattice space has no nonconstant paths. -/
theorem totallyPathDisconnectedSpace_roy : TotallyPathDisconnectedSpace RoyLattice.Space :=
  totallyPathDisconnectedSpace_of_mk_lt_continuum (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- The cone over Roy's lattice space is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace_cone :
    ¬ FunctionallyHausdorffSpace (UniformCone RoyLattice.Space) := by
  intro h
  exact not_functionallyHausdorffSpace_roy
    (FunctionallyHausdorffSpace.of_injective_continuous isEmbedding_base.injective continuous_base)

/-- `TBE-OP-9854` has a positive answer, witnessed by the cone over Roy's lattice space. -/
theorem curated100Frontier9854 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9854 := by
  have := totallyPathDisconnectedSpace_roy
  exact ⟨UniformCone RoyLattice.Space, inferInstance, UniformCone.fixedPointProperty,
    UniformCone.t25Space, not_functionallyHausdorffSpace_cone⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9854

end
end _Consolidated_047

-- Source: TbeOp9859.lean
section _Consolidated_048

/-!
# TBE-OP-9859

TBE-OP-9859: no space has a countable dispersion set and unique sequential limits without being
well-filtered. The proof uses `TopologyByExample.Theorems.DispersionSetWellFiltered`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9859

open TopologyByExample.DispersionSetWellFiltered

/-- TBE-OP-9859: no space has a countable dispersion set and unique sequential limits without
being well-filtered. -/
theorem not_curated100Frontier9859 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9859 := by
  rintro ⟨X, _, hD, hUS, hWF⟩
  exact hWF (wellFilteredSpace hD)

end TopologyByExample.OpenProblems.Solutions.TbeOp9859

end
end _Consolidated_048

-- Source: TbeOp9872.lean
section _Consolidated_049

/-!
# A countably compact non-Baire space without nontrivial convergent sequences (TBE-OP-9872)

The coarsened `βℕ` of `TopologyByExample.CoarseBetaSpace` is compact, hence countably compact; it
is not Baire and has no nontrivial convergent sequence.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.CoarseBetaSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9872

/-- `Curated100Frontier9872` holds: the coarsened `βℕ` is countably compact, not Baire, and has
no nontrivial convergent sequence. -/
theorem curated100Frontier9872 : OpenProblems.FrontierMined.Curated100Frontier9872 :=
  ⟨CoarseBeta, inferInstance, inferInstance, not_baireSpace, not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9872

end
end _Consolidated_049

-- Source: TbeOp9897.lean
section _Consolidated_050

/-!
# Every orderable topological group is hereditarily paracompact (TBE-OP-9897)

A topological group whose topology is the order topology of a linear order is hereditarily
paracompact (`TopologyByExample.OrderableGroup.hereditarilyParacompactSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9897

open TopologyByExample.OpenProblems.FrontierMined

/-- **TBE-OP-9897** fails: an orderable topological group is hereditarily paracompact. -/
theorem not_curated100Frontier9897 : ¬ Curated100Frontier9897 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, ⟨_, _⟩, hX⟩
  exact hX OrderableGroup.hereditarilyParacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp9897

end
end _Consolidated_050

-- Source: TbeOp9904.lean
section _Consolidated_051

/-!
# A core-compact P-space that is not locally path-connected (TBE-OP-9904)

The ordinals below `ω₁` with the upper-set topology and one extra point whose neighbourhoods
are the sets with a nonempty upper-set ordinal part (`TopologyByExample.OmegaOneUpperPlusPoint`)
form a core-compact P-space that is not locally path-connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9904

/-- `TBE-OP-9904` has a positive answer. -/
theorem curated100Frontier9904 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9904 :=
  ⟨OmegaOneUpperPlusPoint, inferInstance, inferInstance, inferInstance,
    OmegaOneUpperPlusPoint.not_locallyPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9904

end
end _Consolidated_051

-- Source: TbeOp9916.lean
section _Consolidated_052

/-!
# A hereditarily separable sequentially discrete space of size `𝔠` (TBE-OP-9916)

The witness is the real line with the topology whose basic neighbourhoods of `x` are the intervals
around `x` minus a set not containing `x` with countable closure. It is hereditarily separable and
sequentially discrete (see `TopologyByExample.CountableClosureRefinement.Refined`), and has
cardinality `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9916

open TopologyByExample.CountableClosureRefinement

/-- TBE-OP-9916 has a positive answer: the refined real line. -/
theorem curated100Frontier9916 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9916 :=
  ⟨RefinedReal, inferInstance,
    Refined.hereditarilySeparableSpace Function.injective_id fun _ ↦ by simp,
    Refined.sequentiallyDiscreteSpace Function.injective_id,
    fun h ↦ (lt_irrefl _) (Cardinal.mk_real ▸ h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9916

end
end _Consolidated_052

-- Source: TbeOp9918.lean
section _Consolidated_053

/-!
# TBE-OP-9918

TBE-OP-9918: there is a linearly orderable space that is neither countable dense homogeneous nor
metrizable. The proof uses `TopologyByExample.Spaces.EnatDoubleArrow`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9918

/-- TBE-OP-9918: there is a linearly orderable space that is neither countable dense
homogeneous nor metrizable. -/
theorem curated100Frontier9918 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9918 :=
  ⟨EnatDoubleArrow.Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    EnatDoubleArrow.not_countableDenseHomogeneousSpace, EnatDoubleArrow.not_metrizableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9918

end
end _Consolidated_053

-- Source: TbeOp9923.lean
section _Consolidated_054

/-!
# TBE-OP-9923

`ω₁` with the topology generated by the sets `Iic a \ B`,
`B` small, is hereditarily separable, has no nontrivial convergent sequence, and is not
Lindelöf.

The witness and lemmas are in `TopologyByExample.SmallSetTopology`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SmallSetTopology TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9923

/-- `Curated100Frontier9923` holds: `ω₁` with the topology generated by the sets `Iic a \ B`,
`B` small, is hereditarily separable, has no nontrivial convergent sequence, and is not
Lindelöf. -/
theorem curated100Frontier9923 : OpenProblems.FrontierMined.Curated100Frontier9923 := by
  let _ : TopologicalSpace Omega1 := lowerSmallTop Omega1
  have hX : ∀ U : Set Omega1, IsOpen U ↔ ∀ x ∈ U, ∃ B, IsSmall B ∧ x ∉ B ∧ Iic x \ B ⊆ U :=
    fun _ ↦ Iff.rfl
  have := sequentiallyDiscreteSpace_lowerSmall hX
  exact ⟨Omega1, _, hereditarilySeparableSpace_lowerSmall hX,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence,
    not_lindelofSpace_lowerSmall hX countable_Iio_omega1 not_countable_omega1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9923

end
end _Consolidated_054

-- Source: TbeOp9939.lean
section _Consolidated_055

/-!
# Locally relatively compact, not countably paracompact, with a dispersion point (TBE-OP-9939)

There is a locally relatively compact space with a dispersion point that is not countably
paracompact.

Let `Z = P × C`, with `P` the deleted Tychonoff plank and `C = 2^ℕ` the Cantor space, and let
`X = Z ∪ {p}`. A set `U ⊆ X` is open when its trace on `Z` is open in the product topology, every
point `(x, 2k, c)` of the trace on an even finite row has a neighbourhood `V` of `(x, c)` such that
`(y, m, d) ∈ U` for `(y, d) ∈ V`, `d ≠ c` and `m = 2k ± 1`, and `p ∈ U` whenever the trace meets
row `0`.

* Points on consecutive finite rows over the same `(x, c)` cannot be separated by a clopen set,
  since `C` has no isolated points, and every point of `Z` lies in the closure of finite rows. A
  clopen set missing `p` misses row `0` and hence everything: `X` is connected.
* Off `p`, the column and Cantor coordinates separate points of a connected set, and two points
  on one fibre are separated by `{row = j} ∪ {d ≠ c}` and `{row ≠ j} ∪ {d ≠ c}`.
* `{p}` has closure `{p} ∪ row 0`; a point on row `n` lies in the open set of rows `≤ 2n + 1`
  (with `p`), inside the closed compact set of rows `≤ 2n + 2`; a point `(a, ω, c)` lies in the open
  set of points with column `≤ a` off row `0`, inside the closed compact set of columns `≤ a`.
* The slice `P × {c₀}` is a closed copy of the deleted plank, which is not countably paracompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9939

namespace CantorPlank

/-- The underlying set of the space minus its dispersion point. -/
abbrev Z : Type := DeletedTychonoffPlank × (ℕ → Bool)

/-- The point `(y, m)` of the deleted plank. -/
abbrev mk (y : OnePoint OmegaOne) (m : ℕ) : DeletedTychonoffPlank := DeletedTychonoffPlank.mkNat y m

/-- The condition tying even finite rows to the adjacent odd rows. -/
def Cond (S : Set Z) : Prop :=
  ∀ z ∈ S, ∀ k : ℕ, z.1.val.2 = ((2 * k : ℕ) : OnePoint ℕ) →
    ∃ V ∈ 𝓝 (z.1.val.1, z.2), ∀ q ∈ V, q.2 ≠ z.2 → ∀ m : ℕ, (m = 2 * k + 1 ∨ m + 1 = 2 * k) →
      (mk q.1 m, q.2) ∈ S

theorem cond_univ : Cond univ := fun _ _ _ _ ↦ ⟨univ, univ_mem, fun _ _ _ _ _ ↦ trivial⟩

theorem Cond.inter {S T : Set Z} (hS : Cond S) (hT : Cond T) : Cond (S ∩ T) := by
  intro z hz k hk
  obtain ⟨V, hV, hVS⟩ := hS z hz.1 k hk
  obtain ⟨W, hW, hWT⟩ := hT z hz.2 k hk
  exact ⟨V ∩ W, inter_mem hV hW, fun q hq hne m hm ↦ ⟨hVS q hq.1 hne m hm, hWT q hq.2 hne m hm⟩⟩

/-- Sets of the form `{P} ∪ {d ≠ c}` satisfy the condition. -/
theorem cond_or_ne (P : Z → Prop) (c : ℕ → Bool) : Cond {z | P z ∨ z.2 ≠ c} := by
  intro z _ k _
  by_cases hz : z.2 = c
  · exact ⟨univ, univ_mem, fun q _ hne _ _ ↦ Or.inr (hz ▸ hne)⟩
  · refine ⟨univ ×ˢ {c}ᶜ, prod_mem_nhds univ_mem (isOpen_compl_singleton.mem_nhds hz),
      fun q hq _ _ _ ↦ Or.inr hq.2⟩

/-- Sets depending only on the column and Cantor coordinates satisfy the condition. -/
theorem cond_of_open (O : Set (OnePoint OmegaOne × (ℕ → Bool))) (hO : IsOpen O) :
    Cond {z | (z.1.val.1, z.2) ∈ O} :=
  fun _ hz _ _ ↦ ⟨O, hO.mem_nhds hz, fun _ hq _ _ _ ↦ hq⟩

/-- Sets depending only on the column satisfy the condition. -/
theorem cond_col {N : Set (OnePoint OmegaOne)} (hN : IsOpen N) : Cond {z : Z | z.1.val.1 ∈ N} :=
  fun _ hz _ _ ↦ ⟨N ×ˢ univ, prod_mem_nhds (hN.mem_nhds hz) univ_mem, fun _ hq _ _ _ ↦ hq.1⟩

/-- Sets depending only on the row satisfy the condition when closed under adjacent rows. -/
theorem cond_row {A : Set (OnePoint ℕ)}
    (hA : ∀ k : ℕ, ((2 * k : ℕ) : OnePoint ℕ) ∈ A → ∀ m : ℕ, (m = 2 * k + 1 ∨ m + 1 = 2 * k) →
      ((m : ℕ) : OnePoint ℕ) ∈ A) : Cond {z : Z | z.1.val.2 ∈ A} :=
  fun _ hz k hk ↦ ⟨univ, univ_mem, fun _ _ _ m hm ↦ hA k (hk ▸ hz) m hm⟩

/-- The topology of the space. -/
@[instance_reducible]
def tau : TopologicalSpace (Option Z) where
  IsOpen U := IsOpen (some ⁻¹' U : Set Z) ∧ Cond (some ⁻¹' U) ∧
    ∀ z : Z, some z ∈ U → z.1.val.2 = ((0 : ℕ) : OnePoint ℕ) → none ∈ U
  isOpen_univ := ⟨isOpen_univ, cond_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV :=
    ⟨hU.1.inter hV.1, hU.2.1.inter hV.2.1, fun z hz h0 ↦ ⟨hU.2.2 z hz.1 h0, hV.2.2 z hz.2 h0⟩⟩
  isOpen_sUnion 𝒰 h𝒰 := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h𝒰 U hU).1
    · rintro z ⟨U, hU, hz⟩ k hk
      obtain ⟨V, hV, hVU⟩ := (h𝒰 U hU).2.1 z hz k hk
      exact ⟨V, hV, fun q hq hne m hm ↦ ⟨U, hU, hVU q hq hne m hm⟩⟩
    · rintro z ⟨U, hU, hz⟩ h0
      exact ⟨U, hU, (h𝒰 U hU).2.2 z hz h0⟩

attribute [local instance] tau

theorem isOpen_iff {U : Set (Option Z)} : IsOpen U ↔ IsOpen (some ⁻¹' U : Set Z) ∧
    Cond (some ⁻¹' U) ∧ ∀ z : Z, some z ∈ U → z.1.val.2 = ((0 : ℕ) : OnePoint ℕ) → none ∈ U :=
  Iff.rfl

/-- Sets containing `p` are open when their trace is open and satisfies the condition. -/
theorem isOpen_of_none {S : Set Z} (hS : IsOpen S) (hC : Cond S) :
    IsOpen {w : Option Z | ∀ z, w = some z → z ∈ S} :=
  have h : (some ⁻¹' {w : Option Z | ∀ z, w = some z → z ∈ S} : Set Z) = S := by
    ext z
    exact ⟨fun h ↦ h z rfl, fun h z' hz' ↦ Option.some_injective _ hz' ▸ h⟩
  ⟨by rw [h]; exact hS, by rw [h]; exact hC, fun _ _ _ z h ↦ by cases h⟩

/-- Images of open sets off row `0` satisfying the condition are open. -/
theorem isOpen_image_some {S : Set Z} (hS : IsOpen S) (hC : Cond S)
    (h0 : ∀ z ∈ S, z.1.val.2 ≠ ((0 : ℕ) : OnePoint ℕ)) : IsOpen (some '' S : Set (Option Z)) := by
  have h : (some ⁻¹' (some '' S : Set (Option Z)) : Set Z) = S :=
    preimage_image_eq S (Option.some_injective _)
  refine ⟨by rw [h]; exact hS, by rw [h]; exact hC, fun z hz hz0 ↦ ?_⟩
  rw [← mem_preimage, h] at hz
  exact absurd hz0 (h0 z hz)

theorem continuous_some_comp {K : Type*} [TopologicalSpace K] {g : K → Z} (hg : Continuous g) :
    Continuous fun x ↦ (some (g x) : Option Z) :=
  continuous_def.2 fun _ hU ↦ hU.1.preimage hg

theorem continuous_mk (m : ℕ) : Continuous fun q : OnePoint OmegaOne × (ℕ → Bool) ↦
    ((mk q.1 m, q.2) : Z) :=
  ((DeletedTychonoffPlank.continuous_mkNat m).comp continuous_fst).prodMk continuous_snd

/-- The Cantor space has no isolated points. -/
theorem exists_ne_of_mem_nhds {c : ℕ → Bool} {W : Set (ℕ → Bool)} (hW : W ∈ 𝓝 c) :
    ∃ d ∈ W, d ≠ c := by
  let f : ℕ → ℕ → Bool := fun n ↦ Function.update c n (!c n)
  have hf : Tendsto f atTop (𝓝 c) := by
    refine tendsto_pi_nhds.2 fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (Function.update_of_ne (ne_of_lt hn) _ _).symm
  obtain ⟨n, hn⟩ := (hf.eventually hW).exists
  refine ⟨f n, hn, fun h ↦ ?_⟩
  have := congrFun h n
  simp [f] at this

theorem exists_ne_of_mem_nhds_prod {x : OnePoint OmegaOne} {c : ℕ → Bool}
    {V : Set (OnePoint OmegaOne × (ℕ → Bool))} (hV : V ∈ 𝓝 (x, c)) : ∃ d, (x, d) ∈ V ∧ d ≠ c :=
  exists_ne_of_mem_nhds ((Continuous.prodMk_right x).continuousAt.preimage_mem_nhds hV)

/-! ### Connectedness -/

theorem not_mem_rows {s : Set (Option Z)} (hs : IsClopen s) (hn : none ∉ s) :
    ∀ n : ℕ, ∀ x c, some ((mk x n, c) : Z) ∉ s := by
  intro n
  induction n with
  | zero => exact fun x c h ↦ hn (hs.isOpen.2.2 _ h rfl)
  | succ n ih =>
    intro x c h
    rcases Nat.even_or_odd n with ⟨k, hk⟩ | ⟨k, hk⟩
    · refine ih x c (hs.isClosed.closure_subset (mem_closure_iff.2 fun U hU hxU ↦ ?_))
      obtain ⟨V, hV, hVU⟩ := hU.2.1 _ hxU k (by rw [show n = 2 * k by omega]; rfl)
      have hV2 : {q | (mk q.1 (n + 1), q.2) ∈ (some ⁻¹' s : Set Z)} ∈ 𝓝 (x, c) :=
        (hs.isOpen.1.preimage (continuous_mk (n + 1))).mem_nhds h
      obtain ⟨d, hd, hdc⟩ := exists_ne_of_mem_nhds_prod (inter_mem hV hV2)
      exact ⟨some (mk x (n + 1), d), hVU (x, d) hd.1 hdc (n + 1) (Or.inl (by omega)), hd.2⟩
    · obtain ⟨V, hV, hVs⟩ :=
        hs.isOpen.2.1 _ h (k + 1) (by rw [show n + 1 = 2 * (k + 1) by omega]; rfl)
      obtain ⟨d, hd, hdc⟩ := exists_ne_of_mem_nhds_prod hV
      exact ih x d (hVs (x, d) hd hdc n (Or.inr (by omega)))

theorem eq_empty_of_isClopen {s : Set (Option Z)} (hs : IsClopen s) (hn : none ∉ s) : s = ∅ := by
  refine eq_empty_of_forall_notMem fun w hw ↦ ?_
  induction w with
  | none => exact hn hw
  | some z =>
    obtain ⟨⟨⟨x, r⟩, hz⟩, c⟩ := z
    induction r using OnePoint.rec with
    | coe n => exact not_mem_rows hs hn n x c hw
    | infty =>
      induction x using OnePoint.rec with
      | infty => exact hz rfl
      | coe a =>
        have hO : {k : OnePoint ℕ | ((DeletedTychonoffPlank.mkCoe a k, c) : Z) ∈
            (some ⁻¹' s : Set Z)} ∈ 𝓝 ∞ :=
          (hs.isOpen.1.preimage ((DeletedTychonoffPlank.continuous_mkCoe_right a).prodMk
            continuous_const)).mem_nhds hw
        obtain ⟨m, hm⟩ := (TychonoffPlank.tendsto_coe_nat_infty.eventually hO).exists
        exact not_mem_rows hs hn m a c hm

theorem preconnectedSpace : PreconnectedSpace (Option Z) := by
  refine preconnectedSpace_iff_clopen.2 fun s hs ↦ ?_
  by_cases hn : none ∈ s
  · right
    have := eq_empty_of_isClopen hs.compl (fun h ↦ h hn)
    rwa [compl_empty_iff] at this
  · exact Or.inl (eq_empty_of_isClopen hs hn)

/-! ### The complement of the dispersion point -/

theorem isTotallyDisconnected : IsTotallyDisconnected ({none}ᶜ : Set (Option Z)) := by
  intro t ht htc
  have sep : ∀ u v : Set (Option Z), IsOpen u → IsOpen v → t ⊆ u ∪ v →
      (∀ w ∈ t, w ∈ u → w ∈ v → False) → ∀ a ∈ t, ∀ b ∈ t, a ∈ u → b ∈ v → False := by
    intro u v hu hv htuv hdis a ha b hb hau hbv
    obtain ⟨w, hwt, hwu, hwv⟩ := htc u v hu hv htuv ⟨a, ha, hau⟩ ⟨b, hb, hbv⟩
    exact hdis w hwt hwu hwv
  have hsome : ∀ w ∈ t, ∃ z, w = some z := fun w hw ↦ by
    induction w with
    | none => exact absurd rfl (ht hw)
    | some z => exact ⟨z, rfl⟩
  -- all points of `t` share their Cantor coordinate
  have hcant : ∀ za zb : Z, some za ∈ t → some zb ∈ t → za.2 = zb.2 := by
    intro za zb ha hb
    by_contra hne
    obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
    let u := {w : Option Z | ∀ z, w = some z → z ∈ {z : Z | z.2 i = za.2 i}}
    let v := {w : Option Z | ∀ z, w = some z → z ∈ {z : Z | z.2 i ≠ za.2 i}}
    have hc : Continuous fun z : Z ↦ z.2 i := (continuous_apply i).comp continuous_snd
    have hcq : Continuous fun q : OnePoint OmegaOne × (ℕ → Bool) ↦ q.2 i :=
      (continuous_apply i).comp continuous_snd
    refine sep u v (isOpen_of_none (hc.isOpen_preimage {za.2 i} (isOpen_discrete _))
        (cond_of_open _ (hcq.isOpen_preimage {za.2 i} (isOpen_discrete _))))
      (isOpen_of_none (hc.isOpen_preimage {za.2 i}ᶜ (isOpen_discrete _))
        (cond_of_open _ (hcq.isOpen_preimage {za.2 i}ᶜ (isOpen_discrete _))))
      (fun w hw ↦ ?_) (fun w hw hu hv ↦ ?_) _ ha _ hb (fun z hz ↦ ?_) (fun z hz ↦ ?_)
    · obtain ⟨z, rfl⟩ := hsome w hw
      by_cases h : z.2 i = za.2 i
      · exact Or.inl fun z' hz' ↦ Option.some_injective _ hz' ▸ h
      · exact Or.inr fun z' hz' ↦ Option.some_injective _ hz' ▸ h
    · obtain ⟨z, rfl⟩ := hsome w hw
      exact hv z rfl (hu z rfl)
    · rw [Option.some_injective _ hz]
      rfl
    · rw [← Option.some_injective _ hz]
      exact fun h ↦ hi h.symm
  intro a ha b hb
  obtain ⟨za, rfl⟩ := hsome a ha
  obtain ⟨zb, rfl⟩ := hsome b hb
  by_contra hab
  have hzab : za ≠ zb := fun h ↦ hab (h ▸ rfl)
  by_cases hcol : za.1.val.1 = zb.1.val.1
  · -- same column and Cantor coordinate: the rows differ
    have hrow : za.1.val.2 ≠ zb.1.val.2 := fun h ↦
      hzab (Prod.ext (Subtype.ext (Prod.ext hcol h)) (hcant za zb ha hb))
    have key : ∀ j : ℕ, ∀ z₁ z₂ : Z, some z₁ ∈ t → some z₂ ∈ t →
        z₁.1.val.2 = (j : OnePoint ℕ) → z₂.1.val.2 ≠ (j : OnePoint ℕ) → False := by
      intro j z₁ z₂ h₁ h₂ hj₁ hj₂
      let S₁ := {z : Z | z.1.val.2 = (j : OnePoint ℕ) ∨ z.2 ≠ za.2}
      let S₂ := {z : Z | z.1.val.2 ≠ (j : OnePoint ℕ) ∨ z.2 ≠ za.2}
      have hrc : Continuous fun z : Z ↦ z.1.val.2 :=
        continuous_snd.comp (continuous_subtypeVal.comp continuous_fst)
      have hj : IsOpen ({(j : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
        rw [← image_singleton]
        exact OnePoint.isOpen_image_coe.2 (isOpen_discrete _)
      have hne : IsOpen {z : Z | z.2 ≠ za.2} :=
        isOpen_compl_singleton.preimage continuous_snd
      refine sep {w | ∀ z, w = some z → z ∈ S₁} {w | ∀ z, w = some z → z ∈ S₂}
        (isOpen_of_none ((hj.preimage hrc).union hne) (cond_or_ne _ _))
        (isOpen_of_none ((isOpen_compl_singleton.preimage hrc).union hne) (cond_or_ne _ _))
        (fun w hw ↦ ?_) (fun w hw hu hv ↦ ?_) _ h₁ _ h₂ (fun z hz ↦ ?_) (fun z hz ↦ ?_)
      · obtain ⟨z, rfl⟩ := hsome w hw
        by_cases h : z.1.val.2 = (j : OnePoint ℕ)
        · exact Or.inl fun z' hz' ↦ Or.inl (Option.some_injective _ hz' ▸ h)
        · exact Or.inr fun z' hz' ↦ Or.inl (Option.some_injective _ hz' ▸ h)
      · obtain ⟨z, rfl⟩ := hsome w hw
        have hz2 : z.2 = za.2 := hcant z za hw ha
        rcases hu z rfl with h1 | h1
        · rcases hv z rfl with h2 | h2
          · exact h2 h1
          · exact h2 hz2
        · exact h1 hz2
      · exact Or.inl (Option.some_injective _ hz ▸ hj₁)
      · exact Or.inl (Option.some_injective _ hz ▸ hj₂)
    by_cases hfin : za.1.val.2 = ∞
    · obtain ⟨j, hj⟩ := OnePoint.ne_infty_iff_exists.1 fun h ↦ hrow (hfin.trans h.symm)
      exact key j zb za hb ha hj.symm fun h ↦ OnePoint.infty_ne_coe j (hfin.symm.trans h)
    · obtain ⟨j, hj⟩ := OnePoint.ne_infty_iff_exists.1 hfin
      exact key j za zb ha hb hj.symm fun h ↦ hrow (hj.symm.trans h.symm)
  · -- different columns
    have : TotallySeparatedSpace (WithTop OmegaOne) := totallySeparatedSpace_of_wellFoundedLT
    have : TotallySeparatedSpace (OnePoint OmegaOne) :=
      totallySeparatedSpace_of_injective (onePointHomeomorphWithTop OmegaOne).continuous
        (onePointHomeomorphWithTop OmegaOne).injective
    obtain ⟨N, hN, haN, hbN⟩ := exists_isClopen_of_totally_separated hcol
    have hcc : Continuous fun z : Z ↦ z.1.val.1 :=
      continuous_fst.comp (continuous_subtypeVal.comp continuous_fst)
    refine sep {w | ∀ z, w = some z → z ∈ {z : Z | z.1.val.1 ∈ N}}
      {w | ∀ z, w = some z → z ∈ {z : Z | z.1.val.1 ∈ Nᶜ}}
      (isOpen_of_none (hN.isOpen.preimage hcc) (cond_col hN.isOpen))
      (isOpen_of_none (hN.isClosed.isOpen_compl.preimage hcc) (cond_col hN.isClosed.isOpen_compl))
      (fun w hw ↦ ?_) (fun w hw hu hv ↦ ?_) _ ha _ hb (fun z hz ↦ ?_) (fun z hz ↦ ?_)
    · obtain ⟨z, rfl⟩ := hsome w hw
      by_cases h : z.1.val.1 ∈ N
      · exact Or.inl fun z' hz' ↦ Option.some_injective _ hz' ▸ h
      · exact Or.inr fun z' hz' ↦ Option.some_injective _ hz' ▸ h
    · obtain ⟨z, rfl⟩ := hsome w hw
      exact hv z rfl (hu z rfl)
    · exact Option.some_injective _ hz ▸ haN
    · exact Option.some_injective _ hz ▸ hbN

/-! ### Local relative compactness -/

theorem isCompact_closure {U F K : Set (Option Z)} (hF : IsClosed F) (hK : IsCompact K)
    (hUF : U ⊆ F) (hFK : F ⊆ K) : IsCompact (closure U) :=
  (hK.of_isClosed_subset hF hFK).of_isClosed_subset isClosed_closure (closure_minimal hUF hF)

theorem continuous_row : Continuous fun z : Z ↦ z.1.val.2 :=
  continuous_snd.comp (continuous_subtypeVal.comp continuous_fst)

theorem continuous_col : Continuous fun z : Z ↦ z.1.val.1 :=
  continuous_fst.comp (continuous_subtypeVal.comp continuous_fst)

theorem eq_mk {z : Z} {j : ℕ} (h : z.1.val.2 = (j : OnePoint ℕ)) :
    z = (mk z.1.val.1 j, z.2) :=
  Prod.ext (Subtype.ext (Prod.ext rfl h)) rfl

theorem coe_ne_coe {m n : ℕ} (h : m ≠ n) : (m : OnePoint ℕ) ≠ (n : OnePoint ℕ) :=
  fun h' ↦ h (OnePoint.coe_injective h')

theorem exists_none : ∃ U : Set (Option Z), IsOpen U ∧ none ∈ U ∧ IsCompact (closure U) := by
  let A : Set (OnePoint ℕ) := {((0 : ℕ) : OnePoint ℕ)}ᶜ
  have hA : Cond {z : Z | z.1.val.2 ∈ A} := cond_row fun k hk m hm ↦
    coe_ne_coe (by have : k ≠ 0 := fun h ↦ hk (by rw [h]; rfl); omega)
  have hG : IsOpen (some '' {z : Z | z.1.val.2 ∈ A} : Set (Option Z)) :=
    isOpen_image_some (isOpen_compl_singleton.preimage continuous_row) hA fun _ hz ↦ hz
  have hU : IsOpen ({none} : Set (Option Z)) := by
    have h : (some ⁻¹' ({none} : Set (Option Z)) : Set Z) = ∅ := by ext; simp
    exact ⟨by rw [h]; exact isOpen_empty, by rw [h]; exact fun _ h ↦ h.elim, fun _ _ _ ↦ rfl⟩
  refine ⟨{none}, hU, rfl, isCompact_closure hG.isClosed_compl
    ((isCompact_range (continuous_some_comp (continuous_mk 0))).insert none) ?_ ?_⟩
  · rintro _ rfl ⟨z, _, hz⟩
    cases hz
  · intro w hw
    induction w with
    | none => exact mem_insert _ _
    | some z =>
      have h0 : z.1.val.2 = ((0 : ℕ) : OnePoint ℕ) := by
        by_contra h
        exact hw ⟨z, h, rfl⟩
      exact mem_insert_of_mem _ ⟨(z.1.val.1, z.2), congrArg some (eq_mk h0).symm⟩

theorem exists_row (n : ℕ) (z : Z) (hz : z.1.val.2 = (n : OnePoint ℕ)) :
    ∃ U : Set (Option Z), IsOpen U ∧ some z ∈ U ∧ IsCompact (closure U) := by
  let A : Set (OnePoint ℕ) := (↑) '' Iic (2 * n + 1)
  let B : Set (OnePoint ℕ) := ((↑) '' Iic (2 * n + 2))ᶜ
  have hAo : IsOpen A := OnePoint.isOpen_image_coe.2 (isOpen_discrete _)
  have hBo : IsOpen B := ((finite_Iic _).image _).isClosed.isOpen_compl
  have hAc : Cond {z : Z | z.1.val.2 ∈ A} := cond_row fun k hk m hm ↦ by
    obtain ⟨j, hj, hjk⟩ := hk
    have := OnePoint.coe_injective hjk
    exact ⟨m, by simp only [mem_Iic] at hj ⊢; omega, rfl⟩
  have hBc : Cond {z : Z | z.1.val.2 ∈ B} := cond_row fun k hk m hm ⟨j, hj, hjm⟩ ↦ by
    have := OnePoint.coe_injective hjm
    refine hk ⟨2 * k, ?_, rfl⟩
    simp only [mem_Iic] at hj ⊢
    by_contra h
    omega
  have hG : IsOpen (some '' {z : Z | z.1.val.2 ∈ B} : Set (Option Z)) :=
    isOpen_image_some (hBo.preimage continuous_row) hBc fun _ hz h ↦ hz ⟨0, by simp, h.symm⟩
  let K : Set (Option Z) := insert none (⋃ j ∈ Finset.range (2 * n + 3),
    range fun q : OnePoint OmegaOne × (ℕ → Bool) ↦ some (mk q.1 j, q.2))
  have hK : IsCompact K := ((Finset.range (2 * n + 3)).isCompact_biUnion fun j _ ↦
    isCompact_range (continuous_some_comp (continuous_mk j))).insert none
  refine ⟨{w | ∀ z, w = some z → z ∈ {z : Z | z.1.val.2 ∈ A}},
    isOpen_of_none (hAo.preimage continuous_row) hAc,
    fun z' hz' ↦ ?_, isCompact_closure hG.isClosed_compl hK ?_ ?_⟩
  · rw [← Option.some_injective _ hz']
    change z.1.val.2 ∈ A
    rw [hz]
    exact ⟨n, by simp only [mem_Iic]; omega, rfl⟩
  · rintro w hw ⟨z', hz'B, rfl⟩
    obtain ⟨j, hj, hjz⟩ := hw z' rfl
    refine hz'B ⟨j, ?_, hjz⟩
    simp only [mem_Iic] at hj ⊢
    omega
  · intro w hw
    induction w with
    | none => exact mem_insert _ _
    | some z' =>
      have hB : z'.1.val.2 ∉ B := fun h ↦ hw ⟨z', h, rfl⟩
      obtain ⟨j, hj, hjz⟩ := not_not.1 hB
      refine mem_insert_of_mem _ (mem_biUnion (x := j) ?_ ⟨(z'.1.val.1, z'.2), ?_⟩)
      · simp only [mem_Iic] at hj
        simp only [Finset.coe_range, mem_Iio]
        omega
      · exact congrArg some (eq_mk hjz.symm).symm

theorem exists_last (a : OmegaOne) (z : Z) (hz : z.1.val.1 = (a : OnePoint OmegaOne))
    (hzr : z.1.val.2 = ∞) :
    ∃ U : Set (Option Z), IsOpen U ∧ some z ∈ U ∧ IsCompact (closure U) := by
  let N : Set (OnePoint OmegaOne) := (↑) '' Iic a
  have hNo : IsOpen N := OnePoint.isOpen_image_coe.2 (OmegaOne.isOpen_Iic a)
  have hNc : IsCompact N := (OmegaOne.isCompact_Iic a).image OnePoint.continuous_coe
  let A : Set (OnePoint ℕ) := {((0 : ℕ) : OnePoint ℕ)}ᶜ
  have hA : Cond {z : Z | z.1.val.2 ∈ A} := cond_row fun k hk m hm ↦
    coe_ne_coe (by have : k ≠ 0 := fun h ↦ hk (by rw [h]; rfl); omega)
  let S : Set Z := {z : Z | z.1.val.1 ∈ N} ∩ {z : Z | z.1.val.2 ∈ A}
  have hS : IsOpen S :=
    (hNo.preimage continuous_col).inter (isOpen_compl_singleton.preimage continuous_row)
  have hU : IsOpen (some '' S : Set (Option Z)) :=
    isOpen_image_some hS ((cond_col hNo).inter hA) fun _ hz ↦ hz.2
  have hG : IsOpen {w : Option Z | ∀ z, w = some z → z ∈ {z : Z | z.1.val.1 ∈ Nᶜ}} :=
    isOpen_of_none (hNc.isClosed.isOpen_compl.preimage continuous_col)
      (cond_col hNc.isClosed.isOpen_compl)
  let g : OmegaOne × (OnePoint ℕ × (ℕ → Bool)) → Option Z :=
    fun q ↦ some (DeletedTychonoffPlank.mkCoe q.1 q.2.1, q.2.2)
  have hg : Continuous g := continuous_some_comp
    ((DeletedTychonoffPlank.continuous_mkCoe.comp
      (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
      (continuous_snd.comp continuous_snd))
  refine ⟨some '' S, hU, ⟨z, ⟨⟨a, mem_Iic.2 le_rfl, hz.symm⟩, ?_⟩, rfl⟩,
    isCompact_closure hG.isClosed_compl
      (((OmegaOne.isCompact_Iic a).prod isCompact_univ).image hg) ?_ ?_⟩
  · change z.1.val.2 ∈ A
    rw [hzr]
    exact (OnePoint.coe_ne_infty 0).symm
  · rintro _ ⟨z', hz', rfl⟩ h
    exact h z' rfl hz'.1
  · intro w hw
    induction w with
    | none => exact absurd (fun z h ↦ by cases h) hw
    | some z' =>
      have hN : z'.1.val.1 ∈ N := by
        by_contra h
        exact hw fun z'' hz'' ↦ Option.some_injective _ hz'' ▸ h
      obtain ⟨y, hy, hyz⟩ := hN
      refine ⟨(y, z'.1.val.2, z'.2), ⟨hy, trivial⟩, ?_⟩
      exact congrArg some (Prod.ext (Subtype.ext (Prod.ext hyz rfl)) rfl)

theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace (Option Z) := by
  refine ⟨fun w ↦ ?_⟩
  induction w with
  | none => exact exists_none
  | some z =>
    by_cases hr : z.1.val.2 = ∞
    · have hc : z.1.val.1 ≠ ∞ := fun h ↦ z.1.property (Prod.ext h hr)
      obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.1 hc
      exact exists_last a z ha.symm hr
    · obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.1 hr
      exact exists_row n z hn.symm

/-! ### A closed copy of the deleted plank -/

/-- The slice of the deleted plank at the constant Cantor point. -/
def slice (z : DeletedTychonoffPlank) : Option Z := some (z, fun _ ↦ false)

theorem isClosedEmbedding_slice : IsClosedEmbedding slice := by
  let c₀ : ℕ → Bool := fun _ ↦ false
  have hcont : Continuous slice := continuous_some_comp (continuous_id.prodMk continuous_const)
  have hne : IsOpen {z : Z | z.2 ≠ c₀} := isOpen_compl_singleton.preimage continuous_snd
  have hnec : Cond {z : Z | z.2 ≠ c₀} := fun z hz _ _ ↦
    ⟨univ ×ˢ {c₀}ᶜ, prod_mem_nhds univ_mem (isOpen_compl_singleton.mem_nhds hz),
      fun _ hq _ _ _ ↦ hq.2⟩
  refine IsClosedEmbedding.mk ⟨⟨le_antisymm (continuous_iff_le_induced.1 hcont)
    (TopologicalSpace.le_def.2 fun O hO ↦ isOpen_induced_iff.2 ⟨_, isOpen_of_none
      ((hO.preimage continuous_fst).union hne) (cond_or_ne (fun z ↦ z.1 ∈ O) c₀), ?_⟩)⟩,
    fun x y h ↦ (Prod.ext_iff.1 (Option.some_injective _ h)).1⟩ ?_
  · ext z
    refine ⟨fun h ↦ (h (z, c₀) rfl).resolve_right (fun h ↦ h rfl), fun h z' hz' ↦ ?_⟩
    rw [← Option.some_injective _ hz']
    exact Or.inl h
  · have h : (range slice)ᶜ = {w : Option Z | ∀ z, w = some z → z ∈ {z : Z | z.2 ≠ c₀}} := by
      ext w
      induction w with
      | none =>
        refine ⟨fun _ z h ↦ (by cases h), fun _ hr ↦ ?_⟩
        obtain ⟨_, h⟩ := hr
        cases h
      | some z =>
        refine ⟨fun h z' hz' hz'c ↦ h ⟨z.1, ?_⟩, fun h ⟨y, hy⟩ ↦ h (y, c₀) hy.symm rfl⟩
        obtain rfl := Option.some_injective _ hz'
        exact congrArg some (Prod.ext rfl hz'c.symm)
    exact isOpen_compl_iff.1 (h ▸ isOpen_of_none hne hnec)

theorem hasDispersionPoint : HasDispersionPoint (Option Z) where
  toPreconnectedSpace := preconnectedSpace
  exists_point := ⟨none, isTotallyDisconnected⟩

end CantorPlank

open CantorPlank in
attribute [local instance] tau in
/-- TBE-OP-9939: a locally relatively compact space with a dispersion point that is not
countably paracompact. -/
theorem curated100Frontier9939 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9939 :=
  ⟨Option Z, tau, hasDispersionPoint, locallyRelativelyCompactSpace, fun _ ↦
      DeletedTychonoffPlank.not_countablyParacompactSpace
        (isClosedEmbedding_slice.countablyParacompactSpace (Y := Option Z))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9939

end
end _Consolidated_055

-- Source: TbeOp9946.lean
section _Consolidated_056

/-!
# A completely normal strongly connected space that is not weakly locally compact (TBE-OP-9946)

The leaf chain `TopologyByExample.LeafChain.Pt` is completely normal and strongly connected but not
weakly locally compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9946

/-- TBE-OP-9946: a chain with uncountably many isolated leaves above each point after the first,
whose open sets meeting the chain omit only countably many leaves, is completely normal and
strongly connected but not weakly locally compact. -/
theorem curated100Frontier9946 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9946 :=
  ⟨LeafChain.Pt, inferInstance, LeafChain.completelyNormalSpace,
    LeafChain.stronglyConnectedSpace, LeafChain.not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9946

end
end _Consolidated_056

-- Source: TbeOp9949.lean
section _Consolidated_057

/-!
# An extremally disconnected, totally disconnected space with a convergent sequence (TBE-OP-9949)

The witness and its properties are in `TopologyByExample.Spaces.UltrafilterCantorSum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.UltrafilterCantorSum

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9949

/-- Resolution of `TBE-OP-9949`: the disjoint union of `ℕ` and the Cantor space glued along a
free ultrafilter is extremally disconnected and totally disconnected and not sequentially
discrete. -/
theorem curated100Frontier9949 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9949 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_sequentiallyDiscreteSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9949

end
end _Consolidated_057

-- Source: TbeOp9950.lean
section _Consolidated_058

/-!
# TBE-OP-9950

A locally arc-connected space with a countable dispersion set that is not
sequential.

The witness and lemmas are in `TopologyByExample.ThetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ThetaSpace TopologyByExample.ThetaSpace.TP

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9950

/-- `TBE-OP-9950`: a locally arc-connected space with a countable dispersion set that is not
sequential. -/
theorem curated100Frontier9950 : Curated100Frontier9950 :=
  ⟨TP (hyperfilter ℕ : Filter ℕ), inferInstance, hasCountableDispersionSet, inferInstance,
    not_sequentialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9950

end
end _Consolidated_058

-- Source: TbeOp9970.lean
section _Consolidated_059

/-!
# A hereditarily separable sequentially discrete space of size continuum (TBE-OP-9970)

The witness is `TopologyByExample.CountableClosureLine.RefinedLine`: the real line refined so that
every set with countable closure may be deleted from a neighbourhood of a point outside it.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9970

open TopologyByExample.CountableClosureLine

/-- TBE-OP-9970 has a positive answer: the refined line has cardinality `𝔠`, is hereditarily
separable and is sequentially discrete. -/
theorem curated100Frontier9970 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9970 :=
  ⟨RefinedLine, inferInstance, RefinedLine.mk_eq, RefinedLine.hereditarilySeparableSpace,
    RefinedLine.sequentiallyDiscreteSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9970

end
end _Consolidated_059

-- Source: TbeOp9992.lean
section _Consolidated_060

/-!
# A P-space with the fixed-point property that is not contractible (TBE-OP-9992)

A finite space is Alexandrov-discrete, hence a P-space
(`TopologyByExample.alexandrov_pSpace`). The
eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` has the fixed-point
property and is not simply connected, hence not contractible.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9992

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-9992 has a positive answer. -/
theorem curated100Frontier9992 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9992 :=
  ⟨fppCircleElevenCode.Space, inferInstance, fppCircleEleven_fixedPointProperty, alexandrov_pSpace,
    fun _ ↦ fppCircleEleven_not_simplyConnected inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9992

end
end _Consolidated_060
