/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov, Lucas Wiman, David R. MacIver
-/
module

import Mathlib.Analysis.Real.Cardinality
import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.NumberTheory.Padics.ProperSpace
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.SetTheory.Cardinal.Subfield
import Mathlib.Tactic.LinearCombination
import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.ContinuousMap.StoneWeierstrass
public import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.WithTopology
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard01
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedABC
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedDEF
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedJKLM
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedNOPQ
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedRS
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedPolish
import TopologyByExample.OpenProblems.Resolved.GeneralAndOrdered
import TopologyByExample.OpenProblems.Resolved.Helpers.General
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart02
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart07
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart10
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55
import TopologyByExample.OpenProblems.Resolved.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.TkachukCpVol4
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.TopologicalGroups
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
public import TopologyByExample.Spaces.CountableDeletionApex
public import TopologyByExample.Spaces.CountableUltrafilterGroup
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongOrderBounds
import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SolomonVariantDouble
import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.AnticompactCoherent
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactParacompactProfiles
public import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Consolidated.General
public import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.Consolidated.GeneralPart05
import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormalCountableParacompact
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittBaseCondensation
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RightOrderSourceRepresentatives
import TopologyByExample.Theorems.ScatteredObstructions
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
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.StrongTwoHomogeneity
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TightnessNetworkBounds
import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart12`

Consolidated from 34 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0855.lean
section _Consolidated_001

/-!
# Dense sequential subspaces of countably compact groups

Arhangel'skii and Tkachenko, Open Problem 4.2.5, ask whether every countably compact
Hausdorff group contains a dense sequential subspace. The negative answer follows from the
Boolean group of Hrušák, van Mill, Ramos-García and Shelah (*Trans. Amer. Math. Soc.* 374,
2021, Theorem 4.1). Here the same deduction uses the Fraga–Rodrigues free Abelian group
(arXiv:2608.17317, Theorem 1.1), as formalized in the Wallace modules.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0855

open Set Filter Topology ArhangelskiiTkachenkoGroups1

/-- If convergent sequences in an infinite countably compact Hausdorff group stabilize,
then no dense subspace can be sequential. -/
theorem not_sequential_of_dense {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [CountablyCompactSpace G] [Infinite G]
    (h : ∀ (s : ℕ → G) (x : G), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    {D : Set G} (hd : Dense D) : ¬ SequentialSpace D := by
  intro hseq
  have hdis : IsDiscrete D := by
    refine isDiscrete_iff_discreteTopology.mpr (discreteTopology_iff_forall_isOpen.mpr ?_)
    intro U
    refine isClosed_compl_iff.mp (IsSeqClosed.isClosed ?_)
    intro s x hs hx
    obtain ⟨n, hn⟩ := (h _ _ ((continuous_subtypeVal.tendsto x).comp hx)).exists
    exact (Subtype.ext hn : s n = x) ▸ hs n
  obtain ⟨d, hd'⟩ := hd.nonempty
  obtain ⟨U, hU, he⟩ := isOpen_inter_eq_singleton_of_mem_discrete hdis hd'
  have hsub := hd.open_subset_closure_inter hU
  rw [he, closure_singleton] at hsub
  have hsingle : IsOpen ({d} : Set G) := by
    rw [← Set.Subset.antisymm hsub (he ▸ inter_subset_left)]
    exact hU
  obtain ⟨x, hx⟩ := (isCountablyCompact_univ_iff.mpr ‹CountablyCompactSpace G›)
    |>.exists_accPt_of_infinite (subset_univ univ) infinite_univ
  have ho : IsOpen ({x} : Set G) := by
    simpa using (Homeomorph.mulLeft (x * d⁻¹)).isOpenMap _ hsingle
  obtain ⟨y, hy, hne⟩ := accPt_iff_nhds.mp hx.2 _ (ho.mem_nhds rfl)
  exact hne hy.1

open Wallace Wallace.TriangularPreprocess in
/-- **TBE-OP-0855.** The Fraga–Rodrigues group has no dense sequential subspace. -/
theorem disproved : ¬ At425CountablyCompactGroupDenseSequentialSubspace := by
  obtain ⟨t, _, _, _, htg, ht2, hcc, _, hconv⟩ := continuumFreeAbelianGroup_mainTheorem_explicit
  let : TopologicalSpace (Multiplicative ContinuumFreeGroup) := t
  have := TbeOp0667.isTopologicalGroup_multiplicative t htg
  have : T2Space (Multiplicative ContinuumFreeGroup) := ht2
  have : CountablyCompactSpace (Multiplicative ContinuumFreeGroup) := hcc
  have : Infinite (Multiplicative ContinuumFreeGroup) :=
    Infinite.of_injective
      (fun z : ℤ ↦ Multiplicative.ofAdd (Finsupp.single continuumIndex_infinite.nonempty.some z))
      (Multiplicative.ofAdd.injective.comp <| Finsupp.single_injective _)
  intro hall
  obtain ⟨D, hd, hs⟩ := hall (Multiplicative ContinuumFreeGroup) ‹_› ‹_› ‹_›
  exact not_sequential_of_dense (G := Multiplicative ContinuumFreeGroup) hconv hd hs

end TopologyByExample.OpenProblems.Solutions.TbeOp0855

end
end _Consolidated_001

-- Source: CriticalPowers.lean
section _Consolidated_002

/-!
# Finite critical powers of strongly pseudocompact abelian groups

For every positive n we construct a strongly pseudocompact abelian group H
of weight at least continuum whose nth power is totally minimal but whose
(n + 1)st power fails minimality. This answers Questions 5.6(c), 5.7(A) and
5.7(B) of Dikranjan, He and Peng, *Open questions on products of minimal
groups*, QAGT 42 (2024). For 5.7(B) we need no cardinal arithmetic hypothesis.
Taking n = 1 also gives negative answers to the product and square questions.

Write F for the 2-adic field and R for its ring of integers. We first build
an additive subgroup V of F^(n + 1). For every n vectors, some common unit
multiple of them belongs to V. Yet the only t for which V contains t times
every standard basis vector is zero.

Enumerate the n-tuples of vectors in order type the initial ordinal of |F|.
At each step the subfield L generated by the coordinates seen through that
step and the earlier units has cardinality less than |F|. Choose a unit u
outside L. Add the u-multiples of the current tuple to the generators of V.

If all t times the basis vectors belonged to V, finitely many stages would
witness this. At the last such stage every coordinate splits uniquely as an
old contribution in L and a new one in uL. Thus the new contributions form
a common scalar multiple of the basis. But they lie in the span of only n
vectors, so this scalar is zero. Inductively t is zero.

Choose an F-linear functional on F^ℝ vanishing on the countably supported
vectors and sending 1 to 1. In K = (R^ℝ)^(n + 1) let H be the preimage of V
under coordinatewise application of this functional. H contains the sigma
product. The unit condition gives total density of H^n in K^n, since closed
subgroups are stable under multiplication by R. In K^(n + 1), the tuple of
constant blocks equal to t times the basis vectors, as t ranges over R,
gives a nontrivial closed subgroup missing H^(n + 1) except at the identity.

This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Function Filter Topology TopologicalSpace Cardinal
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.CriticalPowers

local notation "F" => ℚ_[2]
local notation "Z₂" => ℤ_[2]

private theorem unit_outside (L : Subfield F) (h : #L < #F) :
    ∃ u : Z₂ˣ, ((u : Z₂) : F) ∉ L := by
  let B := Metric.ball (1 : F) 1
  have he : #B = #F := cardinal_eq_of_mem_nhds F (Metric.ball_mem_nhds _ zero_lt_one)
  obtain ⟨x, hx, hn⟩ := Set.not_subset.mp
    (show ¬ B ⊆ (L : Set F) from fun hs ↦ h.not_ge (he ▸ mk_le_mk_of_subset hs))
  have hx' : ‖x - 1‖ < 1 := by simpa [B, Metric.mem_ball, dist_eq_norm] using hx
  have he' : ‖x‖ = 1 := (Padic.norm_eq_of_norm_sub_lt_right
    (show ‖x - 1‖ < ‖(1 : F)‖ by rwa [norm_one])).trans norm_one
  let a : Z₂ := ⟨x, he'.le⟩
  have hu : IsUnit a := PadicInt.isUnit_iff.mpr he'
  exact ⟨hu.unit, hn⟩

private abbrev Vec (n : ℕ) := Fin (n + 1) → F
private abbrev Batch (n : ℕ) := Fin n → Vec n

variable {n : ℕ}

/-- Select a fresh scalar outside the field generated at each stage. -/
private theorem successive_units {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hs : ∀ i : I, #(Iic i) < #F) (b : I → Batch n) :
    ∃ u : I → Z₂ˣ, ∀ i : I, ∃ L : Subfield F, ((u i : Z₂) : F) ∉ L ∧
      (∀ j < i, ((u j : Z₂) : F) ∈ L) ∧ (∀ j ≤ i, ∀ k l, b j k l ∈ L) := by
  have hκ : ℵ₀ < #F := aleph0_lt_continuum.trans_le
    (continuum_le_cardinal_of_nontriviallyNormedField F)
  let S (i : I) := range fun p : Iic i × Fin n × Fin (n + 1) ↦ b p.1.val p.2.1 p.2.2
  let L (i : I) (v : ∀ j : I, j < i → Z₂ˣ) :=
    Subfield.closure (S i ∪ range (fun j : Iio i ↦ ((v j.val j.property : Z₂) : F)))
  have hl (i : I) (v : ∀ j : I, j < i → Z₂ˣ) : #(L i v) < #F := by
    apply (Subfield.cardinalMk_closure_le_max _).trans_lt
    refine max_lt ((mk_union_le _ _).trans_lt (add_lt_of_lt hκ.le ?_ ?_)) hκ
    · apply mk_range_le.trans_lt
      rw [mk_prod, lift_id, lift_id]
      exact mul_lt_of_lt hκ.le (hs i) ((lt_aleph0_of_finite _).trans hκ)
    · exact mk_range_le.trans_lt ((mk_le_mk_of_subset Iio_subset_Iic_self).trans_lt (hs i))
  choose pick hp using fun i v ↦ unit_outside _ (hl i v)
  let u := (wellFounded_lt (α := I)).fix (C := fun _ ↦ Z₂ˣ) pick
  refine ⟨u, fun i ↦ ⟨L i (fun j _ ↦ u j), ?_, ?_, ?_⟩⟩
  · have he : u i = pick i (fun j _ ↦ u j) := WellFounded.fix_eq _ _ _
    rw [he]
    exact hp i (fun j _ ↦ u j)
  · intro j hj
    exact Subfield.subset_closure (.inr ⟨⟨j, hj⟩, rfl⟩)
  · intro j hj k l
    exact Subfield.subset_closure (.inl ⟨(⟨j, hj⟩, k, l), rfl⟩)

private def Avoids (V : AddSubgroup (Vec n)) : Prop :=
  ∀ t : F, (∀ i, Pi.single i t ∈ V) → t = 0

private theorem avoids_batch (b : Batch n) (u : F) :
    Avoids (AddSubgroup.closure (range fun j ↦ u • b j)) := by
  let V := Submodule.span F (range b)
  have hle : AddSubgroup.closure (range fun j ↦ u • b j) ≤ V.toAddSubgroup := by
    apply (AddSubgroup.closure_le _).mpr
    rintro _ ⟨j, rfl⟩
    exact V.smul_mem u (Submodule.subset_span (mem_range_self j))
  intro t ht
  by_contra hn
  have he : V = ⊤ := by
    apply eq_top_iff.mpr
    rw [← (Pi.basisFun F (Fin (n + 1))).span_eq]
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    rw [Pi.basisFun_apply, ← inv_mul_cancel₀ hn, ← smul_eq_mul, Pi.single_smul']
    exact V.smul_mem t⁻¹ (hle (ht i))
  have hdim : Module.finrank F V ≤ n := by
    simpa [Set.finrank, V] using (finrank_range_le_card (R := F) b)
  rw [he, finrank_top] at hdim
  simp [Vec] at hdim

/-- Split each coordinate uniquely into its old and new contributions. -/
private theorem avoids_sup (A B : AddSubgroup (Vec n)) (ha : Avoids A) (hb : Avoids B)
    (L : Subfield F) (u : F) (hu : u ∉ L)
    (haL : ∀ x ∈ A, ∀ i, x i ∈ L)
    (hbL : ∀ x ∈ B, ∀ i, ∃ y ∈ L, x i = u * y) : Avoids (A ⊔ B) := by
  intro t ht
  choose a ha' b hb' hab using fun i ↦ AddSubgroup.mem_sup.mp (ht i)
  have split (i j) : ∃ y ∈ L, a i j + u * y = (Pi.single i t : Vec n) j := by
    obtain ⟨y, hy, he⟩ := hbL _ (hb' i) j
    exact ⟨y, hy, by rw [← he]; exact congrFun (hab i) j⟩
  have uniq {x y z w : F} (hx : x ∈ L) (hy : y ∈ L) (hz : z ∈ L) (hw : w ∈ L)
      (he : x + u*y = z + u*w) : x = z := by
    by_cases hn : w = y
    · rw [hn] at he
      exact add_right_cancel he
    apply (hu _).elim
    have he' : u = (x-z)/(w-y) := (eq_div_iff (sub_ne_zero.mpr hn)).mpr
      (by rw [mul_sub]; linear_combination -he)
    rw [he']
    exact L.div_mem (L.sub_mem hx hz) (L.sub_mem hw hy)
  let s := a 0 0
  have hax (i) : a i = Pi.single i s := by
    funext j
    obtain ⟨y, hy, he⟩ := split i j
    by_cases h : j = i
    · subst j
      obtain ⟨w, hw, he'⟩ := split 0 0
      rw [Pi.single_eq_same] at he he' ⊢
      exact uniq (haL _ (ha' i) i) hy (haL _ (ha' 0) 0) hw (he.trans he'.symm)
    · rw [Pi.single_eq_of_ne h] at he ⊢
      exact uniq (haL _ (ha' i) j) hy L.zero_mem L.zero_mem (by simpa using he)
  have hs : s = 0 := ha s (fun i ↦ hax i ▸ ha' i)
  apply hb t
  intro i
  have h := hab i
  simp only [hax, hs, Pi.single_zero, zero_add] at h
  exact h ▸ hb' i

/-- The algebraic subgroup meeting every tuple after a common unit rescaling. -/
private theorem exists_vectors (n : ℕ) (hn : 0 < n) :
    ∃ V : AddSubgroup (Vec n), Avoids V ∧
      ∀ b : Batch n, ∃ u : Z₂ˣ, ∀ j, ((u : Z₂) : F) • b j ∈ V := by
  classical
  have hκ : ℵ₀ < #F := aleph0_lt_continuum.trans_le
    (continuum_le_cardinal_of_nontriviallyNormedField F)
  let I := (#F).ord.ToType
  have hi : #I = #(Batch n) := by
    simp only [I, Batch, Vec, mk_toType, card_ord, mk_arrow, lift_id, mk_fintype,
      Fintype.card_fin, power_natCast, power_nat_eq hκ.le (show 1 ≤ n+1 by omega),
      power_nat_eq hκ.le hn]
  let b : I ≃ Batch n := Classical.choice (Cardinal.eq.mp hi)
  have small (i : I) : #(Iic i) < #F := by
    have hio : #(Iio i) < #F := by simpa [I] using mk_Iio_lt i (by simp [I])
    rw [show Iic i = insert i (Iio i) by ext; simp [le_iff_eq_or_lt]]
    exact mk_insert_le.trans_lt (add_lt_of_lt hκ.le hio (one_lt_aleph0.trans hκ))
  obtain ⟨u, hu⟩ := successive_units small b
  let r (i : I) : F := (u i : Z₂)
  let C (i : I) := range fun j ↦ r i • b i j
  let D (s : Finset I) := AddSubgroup.closure (⋃ i ∈ s, C i)
  have hm : Monotone D := fun s t h ↦ AddSubgroup.closure_mono
    (fun x hx ↦ by
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨i, h hi, hi'⟩)
  have hd : Directed (· ≤ ·) D := hm.directed_le
  refine ⟨⨆ s, D s, ?_, ?_⟩
  · have hgood (s : Finset I) : Avoids (D s) := by
      induction s using Finset.induction_on_max with
      | empty =>
        intro t ht
        have h := ht 0
        simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
          AddSubgroup.closure_empty, AddSubgroup.mem_bot, Pi.single_eq_zero_iff, D] at h
        exact h
      | insert i s hs ih =>
        have he : D (insert i s) = D s ⊔ AddSubgroup.closure (C i) := by
          unfold D
          rw [← AddSubgroup.closure_union, union_comm]
          congr 1
          ext
          simp
        rw [he]
        obtain ⟨L, hr, hl, hc⟩ := hu i
        apply avoids_sup _ _ ih (avoids_batch (b i) (r i)) L _ hr
        · intro x hx j
          induction hx using AddSubgroup.closure_induction with
          | mem x hx =>
            obtain ⟨k, hk, l, rfl⟩ := mem_iUnion₂.mp hx
            exact L.mul_mem (hl _ (hs k hk)) (hc _ (hs k hk).le l j)
          | zero => exact L.zero_mem
          | add _ _ _ _ h₁ h₂ => exact L.add_mem h₁ h₂
          | neg _ _ h => exact L.neg_mem h
        · intro x hx j
          induction hx using AddSubgroup.closure_induction with
          | mem x hx =>
            obtain ⟨l, rfl⟩ := hx
            exact ⟨_, hc i le_rfl l j, rfl⟩
          | zero => exact ⟨0, L.zero_mem, (mul_zero _).symm⟩
          | add x y _ _ h₁ h₂ =>
            obtain ⟨a, ha, hx⟩ := h₁
            obtain ⟨c, hc, hy⟩ := h₂
            exact ⟨a+c, L.add_mem ha hc, by rw [Pi.add_apply, hx, hy, mul_add]⟩
          | neg x _ h =>
            obtain ⟨a, ha, hx⟩ := h
            exact ⟨-a, L.neg_mem ha, by rw [Pi.neg_apply, hx, mul_neg]⟩
    intro t ht
    choose s hs using fun j ↦ (AddSubgroup.mem_iSup_of_directed hd).mp (ht j)
    refine hgood (Finset.univ.biUnion s) t fun j ↦ hm ?_ (hs j)
    exact Finset.subset_biUnion_of_mem s (Finset.mem_univ j)
  · intro v
    obtain ⟨i, rfl⟩ := b.surjective v
    refine ⟨u i, fun j ↦ le_iSup D {i} (AddSubgroup.subset_closure ?_)⟩
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _, mem_range_self j⟩

/-- A linear functional ignoring countable supports and preserving constants. -/
private theorem project_exists :
    ∃ f : (ℝ → F) →ₗ[F] F, f 1 = 1 ∧
      ∀ x : ℝ → F, (support x).Countable → f x = 0 := by
  let P : Submodule F (ℝ → F) := {
    carrier := {x | (support x).Countable}
    zero_mem' := by simp
    add_mem' := fun {x y} hx hy ↦ (Set.Countable.union hx hy).mono (support_add x y)
    smul_mem' := by
      intro a x hx
      apply (show (support x).Countable from hx).mono
      intro i hi h
      apply hi
      rw [Pi.smul_apply, show x i = 0 from h, smul_zero] }
  have h1 : (1 : ℝ → F) ∉ P := by
    change ¬ (support (1 : ℝ → F)).Countable
    simpa [support] using (not_countable_univ (α := ℝ))
  obtain ⟨f, hf, hp⟩ := Submodule.exists_le_ker_of_notMem h1
  refine ⟨(f 1)⁻¹ • f, ?_, ?_⟩
  · exact inv_mul_cancel₀ hf
  · intro x hx
    have he : f x = 0 := hp hx
    rw [LinearMap.smul_apply, he, smul_zero]

private abbrev A := Multiplicative Z₂
private abbrev Idx (n : ℕ) := ℝ × Fin (n + 1)
private abbrev K (n : ℕ) := Idx n → A

local instance : T2Space (Multiplicative Z₂) := inferInstanceAs (T2Space Z₂)
local instance : CompactSpace (Multiplicative Z₂) := inferInstanceAs (CompactSpace Z₂)

private noncomputable def scale {ι : Type} (a : Z₂) (x : ι → A) : ι → A :=
  fun i ↦ Multiplicative.ofAdd (a * (x i).toAdd)

private def ev (f : (ℝ → F) →ₗ[F] F) (x : K n) : Vec n :=
  fun i ↦ f fun t ↦ (((x (t, i)).toAdd : Z₂) : F)

private theorem ev_scale (f : (ℝ → F) →ₗ[F] F) (x : K n) (a : Z₂) :
    ev f (scale a x) = (a : F) • ev f x := by
  ext i
  change f (fun t ↦ ((a * (x (t,i)).toAdd : Z₂) : F)) = _
  simp_rw [PadicInt.coe_mul]
  exact map_smul f (a : F) (fun t ↦ ((x (t,i)).toAdd : F))

private def groupOf (f : (ℝ → F) →ₗ[F] F) (V : AddSubgroup (Vec n)) : Subgroup (K n) where
  carrier := {x | ev f x ∈ V}
  one_mem' := by
    have he : ev (n := n) f 1 = 0 := by
      ext i
      simp only [ev, Pi.one_apply, toAdd_one, PadicInt.coe_zero, Pi.zero_apply]
      exact map_zero f
    change ev (n := n) f 1 ∈ V
    exact he.symm ▸ V.zero_mem
  mul_mem' := by
    intro x y hx hy
    have he : ev f (x * y) = ev f x + ev f y := by
      ext i
      change f (fun t ↦ (((x (t,i)).toAdd + (y (t,i)).toAdd : Z₂) : F)) = _
      simp_rw [PadicInt.coe_add]
      exact map_add f (fun t ↦ ((x (t,i)).toAdd : F)) (fun t ↦ ((y (t,i)).toAdd : F))
    change ev f (x*y) ∈ V
    exact he.symm ▸ V.add_mem hx hy
  inv_mem' := by
    intro x hx
    have he : ev f x⁻¹ = -ev f x := by
      ext i
      change f (fun t ↦ ((-(x (t,i)).toAdd : Z₂) : F)) = _
      simp_rw [PadicInt.coe_neg]
      exact map_neg f (fun t ↦ ((x (t,i)).toAdd : F))
    change ev f x⁻¹ ∈ V
    exact he.symm ▸ V.neg_mem hx

private theorem sigma_le (f : (ℝ → F) →ₗ[F] F)
    (hf : ∀ x : ℝ → F, (support x).Countable → f x = 0) (V : AddSubgroup (Vec n))
    (x : K n) (hx : (mulSupport x).Countable) : x ∈ groupOf f V := by
  have he : ev f x = 0 := by
    ext i
    apply hf
    apply (hx.image Prod.fst).mono
    intro t ht
    refine ⟨(t,i), ?_, rfl⟩
    intro h
    apply ht
    change (((x (t,i)).toAdd : Z₂) : F) = 0
    rw [show x (t,i) = 1 from h]
    rfl
  change ev f x ∈ V
  exact he.symm ▸ V.zero_mem

private theorem scale_mem {ι J : Type} (N : Subgroup (J → ι → A))
    (h : IsClosed (N : Set (J → ι → A)))
    {x : J → ι → A} (hx : x ∈ N) (a : Z₂) : (fun j ↦ scale a (x j)) ∈ N := by
  let f (a : Z₂) : J → ι → A := fun j ↦ scale a (x j)
  have hc : Continuous f := continuous_pi fun j ↦ continuous_pi fun i ↦
    (show Continuous (fun a : Z₂ ↦ a * (x j i).toAdd) by fun_prop)
  apply PadicInt.denseRange_natCast.induction_on a (p := fun a ↦ f a ∈ N) (h.preimage hc)
  intro k
  have he : f k = x ^ k := by
    funext j i
    rw [Pi.pow_apply, Pi.pow_apply]
    apply Multiplicative.toAdd.injective
    change (k : Z₂) * (x j i).toAdd = k • (x j i).toAdd
    exact (nsmul_eq_mul _ _).symm
  rw [he]
  exact N.pow_mem hx _

private def embed (H : Subgroup (K n)) (J : Type) : (J → H) →* (J → K n) where
  toFun x j := (x j).val
  map_one' := rfl
  map_mul' _ _ := rfl

/-- Unit rescaling puts every point of every closed subgroup in the required closure. -/
private theorem total_power (f : (ℝ → F) →ₗ[F] F) (V : AddSubgroup (Vec n))
    (hv : ∀ b : Batch n, ∃ u : Z₂ˣ, ∀ j, ((u : Z₂) : F) • b j ∈ V)
    (J : Type) (hJ : #J ≤ n) : IsTotallyMinimalGroup (J → groupOf f V) := by
  classical
  let H := groupOf f V
  let ι := embed H J
  have hi : IsEmbedding ι := IsEmbedding.piMap (fun _ : J ↦ IsEmbedding.subtypeVal)
  apply total_of_dense ι hi
  intro N hc x hx
  obtain ⟨e⟩ := (show #J ≤ #(Fin n) by simpa using hJ)
  let v (j : J) := ev f (x j)
  let b : Batch n := Function.extend e v 0
  obtain ⟨u, hu⟩ := hv b
  let y (j : J) := scale (u : Z₂) (x j)
  have hy (j : J) : y j ∈ H := by
    change ev f (scale (u : Z₂) (x j)) ∈ V
    rw [ev_scale]
    have he : b (e j) = v j := e.injective.extend_apply _ _ _
    have hm := hu (e j)
    rw [he] at hm
    exact hm
  let P := N ⊓ ι.range
  have hp : y ∈ P := ⟨scale_mem _ hc hx u, ⟨fun j ↦ ⟨y j, hy j⟩, rfl⟩⟩
  have hx' := scale_mem P.topologicalClosure P.isClosed_topologicalClosure
    (show y ∈ P.topologicalClosure from P.le_topologicalClosure hp) (↑u⁻¹ : Z₂)
  have heq : (fun j ↦ scale (↑u⁻¹ : Z₂) (y j)) = x := by
    funext j i
    apply Multiplicative.toAdd.injective
    change (↑u⁻¹ : Z₂) * (u * (x j i).toAdd) = _
    rw [← mul_assoc, Units.inv_mul, one_mul]
  rw [heq] at hx'
  exact hx'

private noncomputable def diag (n : ℕ) : A →* (Fin (n + 1) → K n) where
  toFun x i p := if p.2 = i then x else 1
  map_one' := by funext i p; simp
  map_mul' := by intro x y; funext i p; simp; split <;> simp

private theorem diag_eval (f : (ℝ → F) →ₗ[F] F) (hf : f 1 = 1) (a : A) (i : Fin (n + 1)) :
    ev f (diag n a i) = Pi.single i (a.toAdd : F) := by
  funext j
  have hc (c : F) : f (fun _ ↦ c) = c := by
    have he : (fun _ : ℝ ↦ c) = c • (1 : ℝ → F) := by ext; simp
    rw [he, map_smul, hf, smul_eq_mul, mul_one]
  rw [Pi.single_apply]
  by_cases h : j = i
  · simp [diag, ev, h, hc]
  · simp only [ev, diag, MonoidHom.coe_mk, OneHom.coe_mk, h, ↓reduceIte, toAdd_one,
      PadicInt.coe_zero]
    exact hc 0

/-- The diagonal line witnesses the failure of minimality at the next power. -/
private theorem nonminimal {D : Type} [Group D] [TopologicalSpace D]
    (f : (ℝ → F) →ₗ[F] F) (hf : f 1 = 1)
    (V : AddSubgroup (Vec n)) (hv : Avoids V)
    (g : D →* (Fin (n + 1) → K n)) (hc : Continuous g)
    (hi : Injective g) (hd : DenseRange g)
    (hg : ∀ d i, g d i ∈ groupOf f V) : ¬ IsMinimalGroup D := by
  have hc' : Continuous (diag n) := by
    refine continuous_pi fun i ↦ continuous_pi fun p ↦ ?_
    by_cases h : p.2 = i
    · simpa [diag, h, Function.id_def] using (continuous_id : Continuous (id : A → A))
    · simpa [diag, h] using (continuous_const : Continuous (fun _ : A ↦ (1 : A)))
  have hN : IsClosed ((diag n).range : Set (Fin (n + 1) → K n)) := (isCompact_range hc').isClosed
  have hn : (diag n).range ≠ ⊥ := by
    obtain ⟨a, ha⟩ := exists_ne (1 : A)
    intro h
    have hm : diag n a ∈ (diag n).range := ⟨a, rfl⟩
    rw [h, Subgroup.mem_bot] at hm
    exact ha (by simpa [diag] using congrFun (congrFun hm 0) (0, 0))
  apply TbeOp1153.not_isMinimalGroup_of_closedSubgroup g hc hd _ hN hn
  rintro d ⟨a, ha⟩
  have he : (a.toAdd : F) = 0 := by
    apply hv
    intro i
    rw [← diag_eval f hf a i, ha]
    exact hg d i
  have ha1 : a = 1 := Multiplicative.toAdd.injective (PadicInt.coe_eq_zero.mp he)
  apply hi
  rw [← ha, ha1, map_one, map_one]

open QagtPartQ3 TopologicalGroups

private theorem minimal_of_total {G : Type} [Group G] [t : TopologicalSpace G]
    (hm : IsTotallyMinimalGroup G) : IsMinimalGroup G := by
  refine ⟨hm.1, hm.2.1, ?_⟩
  intro t' ht hg hT
  have ho := @hm.2.2 G _ t' (MonoidHom.id G) hg hT (continuous_id_iff_le.mpr ht)
    surjective_id
  apply le_antisymm _ ht
  intro U hU
  simpa only [MonoidHom.coe_id, image_id] using ho U hU

private theorem total_single {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] (ht : IsTotallyMinimalGroup (Unit → G)) : IsTotallyMinimalGroup G := by
  let e : (Unit → G) →* G := Pi.evalMonoidHom _ ()
  have he : Continuous e := continuous_apply ()
  have hs : Surjective e := fun g ↦ ⟨fun _ ↦ g, rfl⟩
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro Q _ _ f hq ht' hf hsf U hU
  have ho := ht.2.2 Q (f.comp e) hq ht' (hf.comp he) (hsf.comp hs)
  simpa only [MonoidHom.coe_comp, image_comp, image_preimage_eq _ hs] using
    ho (e ⁻¹' U) (hU.preimage he)

private theorem critical_eq {G : Type} [Group G] [TopologicalSpace G]
    (ht : ∀ J : Type, #J ≤ n → IsTotallyMinimalGroup (J → G))
    (hn : ¬ IsMinimalGroup (Fin (n + 1) → G)) :
    critPowerMinimality G = ((n+1 : ℕ) : Cardinal) := by
  let S := {κ : Cardinal | ∃ J : Type, #J = κ ∧ ¬ IsMinimalGroup (J → G)} ∪
    {κ : Cardinal | κ = 1 ∧ ∀ J : Type, IsMinimalGroup (J → G)}
  have h : ((n+1 : ℕ) : Cardinal) ∈ S := .inl ⟨Fin (n + 1), by simp, hn⟩
  refine le_antisymm (csInf_le' h) (le_csInf ⟨_, h⟩ ?_)
  rintro _ (⟨J, rfl, hj⟩ | ⟨_, he⟩)
  · by_contra! hlt
    apply hj
    apply minimal_of_total
    apply ht
    have : Finite J := lt_aleph0_iff_finite.mp (hlt.trans natCast_lt_aleph0)
    let := Fintype.ofFinite J
    rw [mk_fintype] at hlt ⊢
    exact_mod_cast Nat.le_of_lt_succ (show Fintype.card J < n+1 by exact_mod_cast hlt)
  · exact (hn (he _)).elim

/-- The construction needs no additional set-theoretic assumptions. -/
private theorem examples (n : ℕ) (hn : 0 < n) :
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsTotallyMinimalGroup G ∧ IsStronglyPseudocompactGroup G ∧ PseudocompactSpace G ∧
      𝔠 ≤ topWeight G ∧ IsTotallyMinimalGroup (Fin n → G) ∧
      ¬ IsMinimalGroup (Fin (n + 1) → G) ∧ critPowerMinimality G = ((n+1 : ℕ) : Cardinal) ∧
      (n = 1 → ¬ IsMinimalGroup (G × G)) := by
  obtain ⟨V, hv, hu⟩ := exists_vectors n hn
  obtain ⟨f, hf, hs⟩ := project_exists
  let H := groupOf f V
  obtain ⟨hd, hp, hp', hw⟩ := sigma_properties H (sigma_le f hs V)
  have hd' : DenseRange (@Subtype.val (K n) (fun x ↦ x ∈ H)) := by
    exact hd.mono (fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩)
  have hg (J : Type) : DenseRange (embed H J) := DenseRange.piMap (fun _ : J ↦ hd')
  have hth := total_power f V hu
  have hnt : ¬ IsMinimalGroup (Fin (n + 1) → H) := nonminimal f hf V hv (embed H _)
    (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal).continuous
    (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal).injective (hg _) (fun x i ↦ (x i).property)
  have h1 : #Unit ≤ (n : Cardinal) := by
    simpa using (show (1 : Cardinal.{0}) ≤ n by exact_mod_cast hn)
  refine ⟨H, inferInstance, inferInstance, total_single (hth Unit h1), hp, hp', ?_,
    hth _ (by simp), hnt, critical_eq hth hnt, ?_⟩
  · have hi : Injective (fun x : ℝ ↦ ((x, 0) : Idx n)) :=
      fun _ _ he ↦ congrArg Prod.fst he
    exact (mk_real.symm.le.trans (mk_le_of_injective hi)).trans hw
  · rintro rfl
    let e : H × H →* (Fin 2 → H) := {
      toFun := Homeomorph.finTwoArrow.symm
      map_one' := by funext i; fin_cases i <;> rfl
      map_mul' := by intro x y; funext i; fin_cases i <;> rfl }
    have he : IsEmbedding e := Homeomorph.finTwoArrow.symm.isEmbedding
    have hes : Surjective e := Homeomorph.finTwoArrow.symm.surjective
    have hb : IsEmbedding (embed H (Fin 2)) :=
      IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
    exact nonminimal f hf V hv ((embed H (Fin 2)).comp e)
      (hb.continuous.comp he.continuous) (hb.injective.comp he.injective)
      ((hg _).comp hes.denseRange hb.continuous) (fun x i ↦ (e x i).property)

/-- Every finite critical power greater than one occurs for a pseudocompact group. -/
public theorem op1166 : DikranjanHePengZfcPseudocompactAbelianFiniteCritPower := by
  intro n hn
  obtain ⟨G, g, t, ht, _, hp, _, _, _, hκ, _⟩ := examples n hn
  exact ⟨G, g, t, minimal_of_total ht, hp, hκ⟩

/-- The example with critical power two has weight at least continuum. -/
public theorem op1992 : DikranjanHePengPseudocompactMinimalCritPowerBetweenOneAndCWeightGeC := by
  obtain ⟨G, g, t, ht, _, hp, hw, _, _, hκ, _⟩ := examples 1 Nat.one_pos
  refine ⟨G, g, t, minimal_of_total ht, hp, ?_, ?_, hw⟩
  · rw [hκ]
    exact_mod_cast (show 1 < 1 + 1 by decide)
  · rw [hκ]
    exact natCast_lt_aleph0.trans aleph0_lt_continuum

/-- The strongly pseudocompact version holds even without the cardinal hypothesis. -/
public theorem op1993 :
    DikranjanHePengStronglyPseudocompactFiniteCritPowerUnderTwoPowAleph1EqC := by
  intro n hn
  obtain ⟨G, g, t, _, hs, _, _, hn, he, _⟩ := examples n hn
  exact ⟨G, g, t, hs, hn, he⟩

/-- The product of two pseudocompact minimal groups can fail minimality. -/
public theorem op2011 : ¬ DikranjanHePengProductOfTwoPseudocompactMinimalGroups := by
  intro h
  obtain ⟨G, _, _, ht, _, hp, _, _, _, _, he⟩ := examples 1 Nat.one_pos
  exact he rfl (h G G (minimal_of_total ht) hp (minimal_of_total ht) hp)

/-- The square of a totally minimal group can fail total minimality. -/
public theorem op2451 : ¬ DikranjanHePengTotallyMinimalSquareTotallyMinimal := by
  intro h
  obtain ⟨G, _, _, ht, _, _, _, _, _, _, he⟩ := examples 1 Nat.one_pos
  have := ht.1
  have := ht.2.1
  apply he rfl
  apply minimal_of_total
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro Q _ _ φ hq hT hc hs
  exact h G ht.1 ht.2.1 (fun Q _ _ hq hT φ ↦ ht.2.2 Q φ hq hT) Q hq hT φ hc hs

end TopologyByExample.OpenProblems.Solutions.CriticalPowers

end _Consolidated_002

-- Source: WeakDimension/Finite.lean
section _Consolidated_003

/-!
# Finite-dimensional fibers and weak infinite-dimensionality

Compact metrizable spaces of finite covering dimension are countable-dimensional and therefore
weakly infinite-dimensional. Thus the map question for weakly infinite-dimensional fibers
implies the question for finite-dimensional fibers, which in turn implies the question for
zero-dimensional fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The two open neighborhoods determine their separating partition, and conversely each
partition comes with two such neighborhoods. -/
theorem weak_iff_partitions :
    IsWeaklyInfiniteDimensional X ↔
      ∀ A B : ℕ → Set X,
        (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
        ∃ L : ℕ → Set X, (⋂ n, L n = ∅) ∧
          ∀ n, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
            A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = (L n)ᶜ := by
  constructor
  · intro h A B hab
    obtain ⟨U, V, hUV, hcov⟩ := h A B hab
    refine ⟨fun n ↦ (U n ∪ V n)ᶜ, hcov, fun n ↦ ?_⟩
    obtain ⟨hu, hv, hd, ha, hb⟩ := hUV n
    exact ⟨U n, V n, hu, hv, hd, ha, hb, (compl_compl _).symm⟩
  · intro h A B hab
    obtain ⟨L, hcov, hL⟩ := h A B hab
    choose U V hu hv hd ha hb hUV using hL
    refine ⟨U, V, fun n ↦ ⟨hu n, hv n, hd n, ha n, hb n⟩, ?_⟩
    simpa only [hUV, compl_compl] using hcov

/-- The formulations by open neighborhoods and by closed partitions agree. -/
theorem weak_iff_weaklyInfiniteDimensionalSpace :
    IsWeaklyInfiniteDimensional X ↔ WeaklyInfiniteDimensionalSpace X := by
  rw [weak_iff_partitions]
  constructor
  · intro h
    refine ⟨fun A B hab ↦ ?_⟩
    obtain ⟨L, hcov, hL⟩ := h A B hab
    refine ⟨L, fun n ↦ ?_, hcov⟩
    obtain ⟨U, V, hu, hv, hd, ha, hb, he⟩ := hL n
    have hclosed : IsClosed (L n) := by
      rw [← compl_compl (L n), ← he]
      exact (hu.union hv).isClosed_compl
    exact ⟨hclosed, U, V, hu, hv, hd, ha, hb, he⟩
  · intro h A B hab
    obtain ⟨L, hL, hcov⟩ := h.out A B hab
    exact ⟨L, hcov, fun n ↦ (hL n).2⟩

/-- Weak infinite-dimensionality is invariant under homeomorphisms. -/
theorem weak_iff_of_homeomorph {Y : Type*} [TopologicalSpace Y] (e : X ≃ₜ Y) :
    IsWeaklyInfiniteDimensional X ↔ IsWeaklyInfiniteDimensional Y := by
  rw [weak_iff_weaklyInfiniteDimensionalSpace, weak_iff_weaklyInfiniteDimensionalSpace]
  exact TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff e

/-- A compact metrizable space with finite covering dimension is weakly infinite-dimensional. -/
theorem weak_of_coveringDimLe [CompactSpace X] [MetrizableSpace X] {d : ℕ}
    (hd : CoveringDimLe d X) : IsWeaklyInfiniteDimensional X := by
  have : FiniteDimensionalSpace X :=
    ⟨d, Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe hd⟩
  have : CountableDimensionalSpace X :=
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  exact weak_iff_weaklyInfiniteDimensionalSpace.mpr
    PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- TBE-OP-0253 implies TBE-OP-3375, since each finite-dimensional fiber is compact,
metrizable and hence weakly infinite-dimensional. -/
theorem tbe_op_0253_implies_3375
    (h : RecentProgress2.PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid) :
    QagtPartQ1.FedorchukFiniteDimMapOntoWidCompactum := by
  intro X Y _ _ f hcX hmX hcY hmY hf hdim hw
  refine h X Y f hcX hmX hcY hmY hf hw fun y ↦ ?_
  have : CompactSpace ↥(f ⁻¹' {y}) :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hf).isCompact)
  obtain ⟨d, hd⟩ := hdim y
  exact weak_of_coveringDimLe hd

/-- TBE-OP-3375 implies TBE-OP-0699 by taking the dimension bound of every fiber to be zero. -/
theorem tbe_op_3375_implies_0699
    (h : QagtPartQ1.FedorchukFiniteDimMapOntoWidCompactum) :
    ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim := by
  intro X Y _ _ hcX hmX hcY hmY f hf _ hdim hw
  exact weak_iff_partitions.mp
    (h X Y f hcX hmX hcY hmY hf (fun y ↦ ⟨0, hdim y⟩) (weak_iff_partitions.mpr hw))

private def fst_fiberHomeomorph {Y : Type*} [TopologicalSpace Y] (x : X) :
    ↥(Prod.fst ⁻¹' {x} : Set (X × Y)) ≃ₜ Y where
  toFun p := p.val.2
  invFun y := ⟨(x, y), rfl⟩
  left_inv p := Subtype.ext (Prod.ext (mem_singleton_iff.mp p.property).symm rfl)
  right_inv _ := rfl
  continuous_toFun := continuous_snd.comp continuous_subtypeVal
  continuous_invFun := (continuous_const.prodMk continuous_id).subtype_mk _

/-- TBE-OP-0253 implies TBE-OP-0086 by applying it to the first projection. -/
theorem tbe_op_0253_implies_0086
    (h : RecentProgress2.PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid) :
    ContinuaAndDimension.ProductWeaklyInfiniteDimCompacta := by
  intro X Y _ _ hcX hmX hcY hmY hx hy
  apply weak_iff_partitions.mp
  refine h (X × Y) X Prod.fst inferInstance inferInstance hcX hmX continuous_fst
    (weak_iff_partitions.mpr hx) fun x ↦ ?_
  exact (weak_iff_of_homeomorph (fst_fiberHomeomorph x)).mpr (weak_iff_partitions.mpr hy)

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_003

-- Source: TbeOp0769/Codes.lean
section _Consolidated_004

/-!
# TBE-OP-0769. Inseparable supports and countable ranks

The closed universal relation from TbeOp1286 codes both a proposed Borel
separator and its complement. Evaluating both codes at their interleaving
defeats every separator. Repeatedly prune nodes with no remaining immediate
successor in the tree for the first code. Once pruning stabilizes, the
survival of the root detects an infinite branch.

The diagonal argument is related to the inseparability construction in
D. Marker, *Descriptive Set Theory*, §5, Proposition 5.23.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0769

open Set Function Filter Topology
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.OrdinalCombinatorics

open TopologyByExample.OpenProblems.Solutions.TbeOp1286
open TopologicalSpace Encodable MeasureTheory

/-- Space carrying both codes. -/
abbrev Base := ℕ → Bool

/-- Index for the pruning stages. -/
abbrev Stage := TopologyByExample.OrdinalCombinatorics.OmegaOne

/-- Code stored in the even bits. -/
def evenBits (z : Base) : Base := fun n => z (2 * n)

/-- Code stored in the odd bits. -/
def oddBits (z : Base) : Base := fun n => z (2 * n + 1)

/-- Membership in the projection of the coded closed set. -/
def accepts (c z : Base) : Prop := ∃ w, (c, w, z) ∈ D

/-- Points rejected by the first code but accepted by the second. -/
def left : Set Base := {z | ¬accepts (evenBits z) z ∧ accepts (oddBits z) z}

/-- Points accepted by the first code but rejected by the second. -/
def right : Set Base := {z | accepts (evenBits z) z ∧ ¬accepts (oddBits z) z}

private theorem code_of_borel {C : Set Base} (hc : MeasurableSet C) :
    ∃ c, ∀ z, accepts c z ↔ z ∈ C := by
  have : SeparableSpace Base := inferInstance
  have : IsCompletelyMetrizableSpace Base := inferInstance
  have : PolishSpace Base := inferInstance
  obtain ⟨Y, _, _, f, hf, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hc.analyticSet
  rcases isEmpty_or_nonempty Y with h | h
  · refine ⟨fun _ => false, fun z => iff_of_false ?_ (by simp)⟩
    rintro ⟨w, hw⟩
    exact Bool.false_ne_true (hw 0)
  · obtain ⟨g, hg, hsurj⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
    exact ⟨code (f ∘ g), fun z => (section_code (hf.comp hg) z).trans (by
      rw [hsurj.range_comp])⟩

/-- A Borel separator would disagree with itself at the combined code. -/
theorem inseparable (C : Set Base) (hc : MeasurableSet C)
    (hs : left ⊆ C) (ht : Disjoint right C) : False := by
  obtain ⟨a, ha⟩ := code_of_borel hc
  obtain ⟨b, hb⟩ := code_of_borel hc.compl
  let z := fun i : ℕ => if i % 2 = 0 then a (i / 2) else b (i / 2)
  have he : evenBits z = a := by
    funext n
    simp [evenBits, z]
  have ho : oddBits z = b := by
    funext n
    simp only [oddBits, z, ite_eq_right (show (2 * n + 1) % 2 ≠ 0 by omega)]
    congr 1
    omega
  by_cases h : z ∈ C
  · apply Set.disjoint_left.mp ht _ h
    exact ⟨he.symm ▸ (ha z).mpr h, ho.symm ▸ fun h' => (hb z).mp h' h⟩
  · apply h
    exact hs ⟨he.symm ▸ fun h' => h ((ha z).mp h'), ho.symm ▸ (hb z).mpr h⟩

/-- The first support is nonempty by inseparability. -/
theorem left_nonempty : left.Nonempty := by
  by_contra h
  exact inseparable ∅ MeasurableSet.empty (fun _ hx => (h ⟨_, hx⟩).elim) (disjoint_empty _)

/-- The second support is nonempty by inseparability. -/
theorem right_nonempty : right.Nonempty := by
  by_contra h
  exact inseparable univ MeasurableSet.univ (subset_univ _)
    (Set.disjoint_left.mpr fun _ hx _ => h ⟨_, hx⟩)

/-- Index of the pair of prefixes to be tested at a node. -/
def test (s : List ℕ) (z : Base) : ℕ := encode (s, pre z s.length)

/-- Points whose first code accepts the finite test at the given node. -/
def nodes (s : List ℕ) : Set Base := {z | evenBits z (test s z) = true}

private theorem nodes_borel (s : List ℕ) : MeasurableSet (nodes s) := by
  have ht : Continuous (test s) := by
    exact (continuous_of_discreteTopology
      (f := fun v : Fin s.length → Bool => encode (s, List.ofFn v))).comp
      (show Continuous fun z : Base => fun i : Fin s.length => z i from by fun_prop)
  have he : nodes s = ⋃ k : ℕ, (test s ⁻¹' {k}) ∩ {z : Base | z (2 * k) = true} := by
    ext z
    simp [nodes, evenBits]
  rw [he]
  exact MeasurableSet.iUnion fun k => ((measurableSet_singleton k).preimage ht.measurable).inter
    ((measurableSet_singleton true).preimage (continuous_apply (2 * k)).measurable)

private theorem pre_succ (w : ℕ → ℕ) (n : ℕ) :
    pre w (n + 1) = (pre w n).concat (w n) :=
  List.ofFn_succ' (fun i : Fin (n + 1) => w i)

private theorem branch_iff (z : Base) (w : ℕ → ℕ) :
    (evenBits z, w, z) ∈ D ↔ ∀ n, z ∈ nodes (pre w n) := by
  simp [D, idx, nodes, test]

/-- Points for which an immediate successor remains. -/
def child (A : List ℕ → Set Base) (s : List ℕ) : Set Base := ⋃ k, A (s.concat k)

/-- Points where the node passes its test and has a successor at each earlier level. -/
def survives (a : Stage) (s : List ℕ) : Set Base :=
  nodes s ∩ ⋂ b : Iio a, child (survives b.val) s
termination_by a
decreasing_by exact b.property

private theorem survives_borel (a : Stage) (s : List ℕ) : MeasurableSet (survives a s) := by
  induction a using (wellFounded_lt (α := Stage)).induction generalizing s with
  | h a ih =>
    rw [survives]
    exact (nodes_borel s).inter <| MeasurableSet.iInter fun b =>
      MeasurableSet.iUnion fun _ => ih b.val (mem_Iio.mp b.property) _

/-- The event that node s is removed at stage a. -/
def event (s : List ℕ) (a : Stage) : Set Base :=
  survives a s \ child (survives a) s

/-- Removal at a fixed stage is a Borel event. -/
theorem event_borel (s : List ℕ) (a : Stage) : MeasurableSet (event s a) :=
  (survives_borel a s).diff (MeasurableSet.iUnion fun _ => survives_borel a _)

private theorem survives_child {s : List ℕ} {a b : Stage} {z : Base}
    (h : a < b) (hz : z ∈ survives b s) : z ∈ child (survives a) s := by
  rw [survives] at hz
  exact mem_iInter.mp hz.2 ⟨a, mem_Iio.mpr h⟩

/-- For each node the stages of removal are mutually exclusive. -/
theorem event_unique (s : List ℕ) (a b : Stage) (z : Base)
    (ha : z ∈ event s a) (hb : z ∈ event s b) : a = b := by
  rcases lt_trichotomy a b with h | h | h
  · exact (ha.2 (survives_child h hb.1)).elim
  · exact h
  · exact (hb.2 (survives_child h ha.1)).elim

private theorem survives_branch {w : ℕ → ℕ} {z : Base} (hw : (evenBits z, w, z) ∈ D)
    (a : Stage) (n : ℕ) : z ∈ survives a (pre w n) := by
  induction a using (wellFounded_lt (α := Stage)).induction generalizing n with
  | h a ih =>
    rw [survives]
    refine ⟨(branch_iff z w).mp hw n, mem_iInter.mpr fun b => ?_⟩
    exact mem_iUnion.mpr ⟨w n, pre_succ w n ▸ ih b.val (mem_Iio.mp b.property) (n + 1)⟩

private theorem branch_of_stability {z : Base} {a : Stage} (hz : z ∈ (⋃ s, event s a)ᶜ)
    (hroot : z ∈ survives a []) : accepts (evenBits z) z := by
  let A := {s : List ℕ | z ∈ survives a s}
  have step (s : A) : ∃ k, s.val.concat k ∈ A := by
    by_contra h
    have hn : z ∉ child (survives a) s.val := fun hc => h (mem_iUnion.mp hc)
    exact hz (mem_iUnion.mpr ⟨s.val, s.property, hn⟩)
  choose pick hn using step
  let path := Nat.rec (motive := fun _ => A) ⟨[], hroot⟩
    (fun _ s => ⟨s.val.concat (pick s), hn s⟩)
  let w := fun n => pick (path n)
  have hp (n) : pre w n = (path n).val := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [pre_succ, ih]
  refine ⟨w, (branch_iff z w).mpr ?_⟩
  intro n
  rw [hp]
  have h : z ∈ survives a (path n).val := (path n).property
  rw [survives] at h
  exact h.1

/-- Wherever no node is removed at stage a, a Borel set separates the two supports.
Use the points where the root has already disappeared. -/
theorem separator (a : Stage) :
    ∃ C : Set Base, MeasurableSet C ∧ left ∩ (⋃ s, event s a)ᶜ ⊆ C ∧ Disjoint right C := by
  refine ⟨(survives a [])ᶜ, (survives_borel a []).compl, ?_, ?_⟩
  · exact fun _ h hroot => h.1.1 (branch_of_stability h.2 hroot)
  · refine Set.disjoint_left.mpr ?_
    rintro z ⟨⟨w, hw⟩, _⟩ hz
    exact hz (survives_branch hw a 0)

end TopologyByExample.OpenProblems.Solutions.TbeOp0769

end
end _Consolidated_004

-- Source: TbeOp4897.lean
section _Consolidated_005

/-!
# TBE-OP-4897: a well-filtered non-sober Scott space

We prove `FrontierMined.NonHausdorffFrontierWellFilteredNonSoberScott`: there is a `T₀`,
well-filtered space carrying the Scott topology of its specialisation order that is not sober.

Well-filtered dcpos whose Scott topology is not sober were first given by Kou (2001; not read);
a countable one is X. Jia, *Meet-continuity and locally compact sober dcpos*, PhD thesis,
University of Birmingham, 2018, Example 2.6.1 with Claims 2.6.2 and 2.6.4 (read). Here we use
instead the witness of `TbeOp0427`, the `ω₁` variant of Johnstone's dcpo with its Scott topology,
and transfer its properties to the catalogue's class-based formulation: the Scott topology of a
poset is a `T₀` Scott space of its specialisation order (`ScottBridge.t0Space`,
`ScottBridge.scottTopologySpace`), and the catalogue's well-filteredness and sobriety predicates
agree with the library classes (`TbeOp1852.isWellFilteredSpace_iff_wellFilteredSpace`,
`ScottBool.isSoberSpace_iff_soberSpace`).

Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4897

open TbeOp0427 TbeOp0427.UncountableJohnstone

attribute [local instance] scottTopology

/-- **TBE-OP-4897** holds: the `ω₁` variant of Johnstone's dcpo with its Scott topology is a
`T₀`, well-filtered, non-sober Scott space. -/
theorem proved : FrontierMined.NonHausdorffFrontierWellFilteredNonSoberScott :=
  ⟨UncountableJohnstone, scottTopology,
    ScottBridge.scottTopologySpace isScottTopology_scottTopology,
    fun hs ↦ not_isSoberSpace (ScottBool.isSoberSpace_iff_soberSpace.2 hs),
    ScottBridge.t0Space isScottTopology_scottTopology,
    TbeOp1852.isWellFilteredSpace_iff_wellFilteredSpace.1 isWellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4897

end
end _Consolidated_005

-- Source: PolLight.lean
section _Consolidated_006

/-!
# Functions with finite images on the fibers of a light map

A function on a compact space can separate two prescribed points and take at most
two values on each fiber. First separate on one fiber by a clopen set. Thicken the
set to an open set whose frontier misses that fiber. Multiply its indicator by a
continuous function pulled back from the target and vanishing on the frontier.

The real functions taking finitely many values on each fiber form a subalgebra.
By Stone–Weierstrass they are uniformly dense. Retraction to the interval preserves
finiteness of the images. This also gives the existence assertion of TBE-OP-3323.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolLight

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private def finiteOnFibers (f : X → Y) : Subalgebra ℝ C(X, ℝ) where
  carrier := {u | ∀ y, (u '' (f ⁻¹' {y})).Finite}
  zero_mem' y := (finite_singleton 0).subset <| by rintro _ ⟨x, _, rfl⟩; rfl
  one_mem' y := (finite_singleton 1).subset <| by rintro _ ⟨x, _, rfl⟩; rfl
  algebraMap_mem' r y := (finite_singleton r).subset <| by
    rintro _ ⟨x, _, rfl⟩
    simp
  add_mem' {u v} hu hv y := by
    refine ((hu y).image2 (· + ·) (hv y)).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨u x, mem_image_of_mem u hx, v x, mem_image_of_mem v hx, rfl⟩
  mul_mem' {u v} hu hv y := by
    refine ((hu y).image2 (· * ·) (hv y)).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨u x, mem_image_of_mem u hx, v x, mem_image_of_mem v hx, rfl⟩

variable [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]

omit [CompactSpace Y] in
private theorem frontier_misses_fiber (hf : Continuous f)
    (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) {a b : X} (hne : a ≠ b) :
    ∃ U : Set X, a ∈ U ∧ b ∉ U ∧ f a ∉ f '' frontier U := by
  let S := f ⁻¹' {f a}
  let x : S := ⟨a, rfl⟩
  have hs : IsClosed S := isClosed_singleton.preimage hf
  have hc := hs.isClosedEmbedding_subtypeVal.isClosedMap
  obtain ⟨F, hF, hx, hb⟩ := TbeOp2421.exists_isClopen_of_coveringDimLe_zero (hd (f a))
    (isClosed_singleton (X := S) (x := x)) (isClosed_singleton.preimage
      (continuous_subtypeVal : Continuous (Subtype.val : S → X)) (t := {b}))
    (disjoint_singleton_left.mpr fun h ↦ hne (mem_singleton_iff.mp h))
  have hdis : Disjoint (Subtype.val '' F) (Subtype.val '' Fᶜ) :=
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  obtain ⟨U, hU, hFU, hcl⟩ := normal_exists_closure_subset (hc F hF.isClosed)
    (hc _ hF.compl.isClosed).isOpen_compl (disjoint_left.mp hdis)
  refine ⟨U ∩ {b}ᶜ, ⟨hFU (mem_image_of_mem _ (hx (mem_singleton x))), hne⟩,
    fun h ↦ h.2 rfl, ?_⟩
  rintro ⟨z, hz, he⟩
  let t : S := ⟨z, he⟩
  by_cases ht : t ∈ F
  · have hzU : z ∈ U ∩ {b}ᶜ :=
      ⟨hFU (mem_image_of_mem _ ht), fun h ↦ disjoint_left.mp hb ht h⟩
    exact hz.2 ((hU.inter isClosed_singleton.isOpen_compl).interior_eq.symm ▸ hzU)
  · exact hcl (closure_mono inter_subset_left hz.1) ⟨t, ht, rfl⟩

/-- Two specified distinct points can be given values one and zero while every
fiber has image contained in a two-point set including zero. -/
theorem exists_two_values (hf : Continuous f) (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y}))
    {a b : X} (hne : a ≠ b) :
    ∃ u : C(X, unitInterval), u a = 1 ∧ u b = 0 ∧
      ∀ y, ∃ t : unitInterval, u '' (f ⁻¹' {y}) ⊆ {0, t} := by
  classical
  obtain ⟨U, ha, hb, hmiss⟩ := frontier_misses_fiber hf hd hne
  obtain ⟨w, hw₀, hw₁, hw⟩ := exists_continuous_zero_one_of_isClosed
    (hf.isClosedMap _ isClosed_frontier) isClosed_singleton (disjoint_singleton_right.mpr hmiss)
  let v (y : Y) : unitInterval := ⟨w y, hw y⟩
  let u (z : X) := if z ∈ U then v (f z) else 0
  have hu : Continuous u := by
    refine Continuous.if ?_ ((w.continuous.subtype_mk _).comp hf) continuous_const
    intro z hz
    exact Subtype.ext (hw₀ (mem_image_of_mem _ hz))
  refine ⟨⟨u, hu⟩, ?_, ?_, fun y ↦ ⟨v y, ?_⟩⟩
  · change u a = 1
    rw [show u a = v (f a) from ite_eq_left ha]
    exact Subtype.ext (hw₁ (mem_singleton _))
  · exact ite_eq_right hb
  · rintro _ ⟨z, hz, rfl⟩
    change u z ∈ ({0, v y} : Set unitInterval)
    have he : f z = y := hz
    simp only [u, he]
    split <;> simp

/-- Continuous real functions with finite image on each fiber are uniformly dense. -/
theorem dense_real (hf : Continuous f) (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) :
    Dense {u : C(X, ℝ) | ∀ y, (u '' (f ⁻¹' {y})).Finite} := by
  have hsep : (finiteOnFibers f).SeparatesPoints := by
    intro a b hne
    obtain ⟨u, ha, hb, hu⟩ := exists_two_values hf hd hne
    let g : C(X, ℝ) := ⟨fun x ↦ u x, u.continuous.subtypeVal⟩
    refine ⟨g, ⟨g, ?_, rfl⟩, ?_⟩
    · intro y
      obtain ⟨t, ht⟩ := hu y
      have hfin := ((finite_singleton t).insert (0 : unitInterval)).subset ht
      have hf' := hfin.image (Subtype.val : unitInterval → ℝ)
      rw [image_image] at hf'
      exact hf'
    · change (u a : ℝ) ≠ (u b : ℝ)
      simp [ha, hb]
  exact fun u ↦ ContinuousMap.continuousMap_mem_subalgebra_closure_of_separatesPoints
    (finiteOnFibers f) hsep u

/-- The approximation theorem with values in the unit interval. -/
theorem dense_interval (hf : Continuous f) (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) :
    Dense {u : C(X, unitInterval) | ∀ y, (u '' (f ⁻¹' {y})).Finite} := by
  let r : C(ℝ, unitInterval) := ⟨projIcc 0 1 zero_le_one, continuous_projIcc⟩
  have hs : Function.Surjective (r.comp : C(X, ℝ) → C(X, unitInterval)) := by
    intro u
    refine ⟨⟨fun x ↦ u x, u.continuous.subtypeVal⟩, ?_⟩
    ext x
    exact congrArg Subtype.val (projIcc_of_mem zero_le_one (u x).property)
  apply (hs.denseRange.dense_image r.continuous_postcomp (dense_real hf hd)).mono
  rintro _ ⟨u, hu, rfl⟩ y
  simpa only [image_image, Function.comp_def, ContinuousMap.coe_comp] using (hu y).image r

/-- The existence question TBE-OP-3323, with two points distinguished even when
they belong to the same fiber. -/
theorem proved : Opit1GeneralContinuaAlgCp.PolZeroDimFiberMapNontrivialZeroDimRealFunction := by
  intro X Y _ _ hn _ _ _ _ f hf _ hd
  obtain ⟨a, b, hne⟩ := exists_pair_ne X
  obtain ⟨u, ha, hb, hu⟩ := exists_two_values hf hd hne
  refine ⟨u, u.continuous, ⟨a, b, by simp [ha, hb]⟩, fun y ↦ ?_⟩
  obtain ⟨t, ht⟩ := hu y
  have : Finite ↥(u '' (f ⁻¹' {y})) :=
    (((finite_singleton t).insert (0 : unitInterval)).subset ht).to_subtype
  exact TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero

end TopologyByExample.OpenProblems.Solutions.PolLight

end
end _Consolidated_006

-- Source: TbeOp2408/Extension.lean
section _Consolidated_007

/-!
# Dense extensions of the rationals of the unit interval

The ingredients of the argument for TBE-OP-2408, for the group `Aut` of order automorphisms of
the set `D` of rational points of `(0, 1)`:

* `exists_act_eq`: `Aut` acts transitively on the points of `(0, 1)` outside `D` (by Cantor's
  back-and-forth theorem on the two sides of the point);
* `exists_isGδ_tendsto`: a continuous map from `D` to a Polish space has a limit along `D` at
  every point of a `Gδ` subset of the unit interval containing `D`;
* `tendsto_act`: for an equivariant map, the set of such points is `Aut`-invariant;
* `connectedSpace_of_tendsto`: a space containing a dense continuous image of `D` with limits at
  all points of `(0, 1)` is connected;
* `not_coveringDimLe_zero` and `coveringDimLe_zero_D`: a connected `T₁` space with two points
  has no covering dimension `0`, while `D` has covering dimension `0`.

The transitivity statement is the interval analogue of Lemma 3.1 of J. van Mill, *On the
`G`-compactifications of the rational numbers*, Monatsh. Math. 157 (2009). The use of the
`Gδ` set of limit points in place of van Mill's argument through the Čech–Stone compactification
of `D` (his Proposition 3.2) is a departure made for this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2408

/-! ### Transitivity off `D` -/

/-- The points of `D` strictly between `l` and `r`. -/
def seg (l r : I) : Set D := {d | l < (d : I) ∧ (d : I) < r}

/-- A nondegenerate segment of `D` is nonempty. -/
theorem seg_nonempty {l r : I} (h : l < r) : Nonempty (seg l r) := by
  obtain ⟨z, hz, hlz, hzr⟩ := dense_D.exists_between h
  exact ⟨⟨⟨z, hz⟩, hlz, hzr⟩⟩

/-- A segment of `D` is densely ordered. -/
theorem seg_denselyOrdered (l r : I) : DenselyOrdered (seg l r) := by
  constructor
  intro x y hxy
  obtain ⟨z, hz, hxz, hzy⟩ := dense_D.exists_between (show (x : I) < y from hxy)
  exact ⟨⟨⟨z, hz⟩, x.property.1.trans hxz, hzy.trans y.property.2⟩, hxz, hzy⟩

/-- A segment of `D` has no least element. -/
theorem seg_noMinOrder (l r : I) : NoMinOrder (seg l r) := by
  constructor
  intro x
  obtain ⟨z, hz, hlz, hzx⟩ := dense_D.exists_between x.property.1
  exact ⟨⟨⟨z, hz⟩, hlz, hzx.trans x.property.2⟩, hzx⟩

/-- A segment of `D` has no greatest element. -/
theorem seg_noMaxOrder (l r : I) : NoMaxOrder (seg l r) := by
  constructor
  intro x
  obtain ⟨z, hz, hxz, hzr⟩ := dense_D.exists_between x.property.2
  exact ⟨⟨⟨z, hz⟩, x.property.1.trans hxz, hzr⟩, hxz⟩

/-- Cantor's back-and-forth theorem for two segments of `D`. -/
theorem exists_seg_orderIso {l r l' r' : I} (h : l < r) (h' : l' < r') :
    Nonempty (seg l r ≃o seg l' r') := by
  have := seg_nonempty h
  have := seg_nonempty h'
  have := seg_denselyOrdered l r
  have := seg_denselyOrdered l' r'
  have := seg_noMinOrder l r
  have := seg_noMinOrder l' r'
  have := seg_noMaxOrder l r
  have := seg_noMaxOrder l' r'
  exact Order.iso_of_countable_dense _ _

/-- The automorphism group of `D` acts transitively on the points of `(0, 1)` outside `D`. -/
theorem exists_act_eq {a b : I} (ha : a ∉ D) (hb : b ∉ D) (ha0 : 0 < a) (ha1 : a < 1)
    (hb0 : 0 < b) (hb1 : b < 1) : ∃ g : Aut, act g a = b := by
  classical
  obtain ⟨f⟩ := exists_seg_orderIso ha0 hb0
  obtain ⟨f'⟩ := exists_seg_orderIso ha1 hb1
  have hne : ∀ d : D, (d : I) ≠ a := fun d h ↦ ha (h ▸ d.property)
  have hne' : ∀ d : D, (d : I) ≠ b := fun d h ↦ hb (h ▸ d.property)
  let φ : D → D := fun d ↦
    if h : (d : I) < a then (f ⟨d, mem_D_pos d.property, h⟩ : D)
    else (f' ⟨d, lt_of_le_of_ne (not_lt.1 h) (hne d).symm, mem_D_lt_one d.property⟩ : D)
  -- `φ` sends the points below `a` exactly to the points below `b`.
  have hφ : ∀ d : D, (d : I) < a ↔ (φ d : I) < b := by
    intro d
    by_cases h : (d : I) < a
    · simp only [φ, h, true_iff, ↓reduceDIte]
      exact (f _).property.2
    · simp only [φ, h, false_iff, not_lt, ↓reduceDIte]
      exact (f' _).property.1.le
  have hmono : StrictMono φ := by
    intro x y hxy
    by_cases hx : (x : I) < a <;> by_cases hy : (y : I) < a
    · simp only [φ, hx, hy, ↓reduceDIte]
      exact f.strictMono (show (⟨x, _⟩ : seg 0 a) < ⟨y, _⟩ from hxy)
    · change ((φ x : D) : I) < φ y
      exact lt_of_lt_of_le ((hφ x).1 hx) (not_lt.1 ((hφ y).not.1 hy))
    · exact absurd (lt_trans (show (x : I) < y from hxy) hy) hx
    · simp only [φ, hx, hy, ↓reduceDIte]
      exact f'.strictMono (show (⟨x, _⟩ : seg a 1) < ⟨y, _⟩ from hxy)
  have hsurj : Surjective φ := by
    intro y
    rcases lt_or_gt_of_ne (hne' y) with hy | hy
    · set x := f.symm ⟨y, mem_D_pos y.property, hy⟩
      refine ⟨x, ?_⟩
      simp only [φ]
      split_ifs with h
      · exact congr_arg Subtype.val (f.apply_symm_apply ⟨y, mem_D_pos y.property, hy⟩)
      · exact absurd x.property.2 h
    · set x := f'.symm ⟨y, hy, mem_D_lt_one y.property⟩
      refine ⟨x, ?_⟩
      simp only [φ]
      split_ifs with h
      · exact absurd h (not_lt.2 x.property.1.le)
      · exact congr_arg Subtype.val (f'.apply_symm_apply ⟨y, hy, mem_D_lt_one y.property⟩)
  let g : Aut := hmono.orderIsoOfSurjective φ hsurj
  have hg : ∀ d, g d = φ d := fun _ ↦ rfl
  refine ⟨g, ?_⟩
  rcases lt_trichotomy (act g a) b with hlt | heq | hgt
  · obtain ⟨y, hy, h1, h2⟩ := dense_D.exists_between hlt
    set d := g.symm ⟨y, hy⟩
    have hd : g d = ⟨y, hy⟩ := g.apply_symm_apply _
    have had : a < d := by
      rw [← (strictMono_act g).lt_iff_lt, act_apply, hd]
      exact h1
    have : (φ d : I) < b := by rw [← hg, hd]; exact h2
    exact absurd ((hφ d).2 this) (not_lt.2 had.le)
  · exact heq
  · obtain ⟨y, hy, h1, h2⟩ := dense_D.exists_between hgt
    set d := g.symm ⟨y, hy⟩
    have hd : g d = ⟨y, hy⟩ := g.apply_symm_apply _
    have hda : (d : I) < a := by
      rw [← (strictMono_act g).lt_iff_lt, act_apply, hd]
      exact h2
    have : (φ d : I) < b := (hφ d).1 hda
    rw [← hg, hd] at this
    exact absurd h1 (not_lt.2 this.le)

/-! ### Limits of the embedding along `D` -/

section Limits

variable {Y : Type*} [TopologicalSpace Y]

/-- For a continuous map from `D` to a Polish space, the points of the unit interval at which
it has a limit along `D` contain a `Gδ` set containing `D`. -/
theorem exists_isGδ_tendsto [PolishSpace Y] {e : D → Y} (he : Continuous e) :
    ∃ S : Set I, IsGδ S ∧ D ⊆ S ∧
      ∀ x ∈ S, ∃ y, Tendsto e (comap Subtype.val (𝓝 x)) (𝓝 y) := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable Y
  let U : ℕ → Set I := fun n ↦ ⋃₀ {V | IsOpen V ∧
    ∀ a b : D, (a : I) ∈ V → (b : I) ∈ V → dist (e a) (e b) < 1 / (n + 1)}
  refine ⟨⋂ n, U n, IsGδ.iInter_of_isOpen fun n ↦ isOpen_sUnion fun V hV ↦ hV.1, ?_, ?_⟩
  · intro x hx
    refine mem_iInter.2 fun n ↦ ?_
    have hε : (0 : ℝ) < 1 / (n + 1) / 2 := by positivity
    have hmem : e ⁻¹' Metric.ball (e ⟨x, hx⟩) (1 / (n + 1) / 2) ∈ 𝓝 (⟨x, hx⟩ : D) :=
      he.continuousAt (Metric.ball_mem_nhds _ hε)
    obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype D _ _).1 hmem
    obtain ⟨V, hVu, hVo, hxV⟩ := mem_nhds_iff.1 hu
    refine ⟨V, ⟨hVo, fun a b ha hb ↦ ?_⟩, hxV⟩
    have ha' := hsub (hVu ha)
    have hb' := hsub (hVu hb)
    simp only [mem_preimage, Metric.mem_ball] at ha' hb'
    calc dist (e a) (e b) ≤ dist (e a) (e ⟨x, hx⟩) + dist (e b) (e ⟨x, hx⟩) :=
          dist_triangle_right _ _ _
      _ < 1 / (n + 1) / 2 + 1 / (n + 1) / 2 := add_lt_add ha' hb'
      _ = 1 / (n + 1) := add_halves _
  · intro x hx
    have hne : (comap (Subtype.val : D → I) (𝓝 x)).NeBot :=
      mem_closure_iff_comap_neBot.1 (dense_D.closure_eq ▸ mem_univ x)
    have hcau : Cauchy (map e (comap (Subtype.val : D → I) (𝓝 x))) := by
      refine Metric.cauchy_iff.2 ⟨inferInstance, fun ε hε ↦ ?_⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      obtain ⟨V, ⟨hVo, hV⟩, hxV⟩ := mem_sUnion.1 (mem_iInter.1 hx n)
      refine ⟨e '' (Subtype.val ⁻¹' V), image_mem_map (preimage_mem_comap (hVo.mem_nhds hxV)),
        ?_⟩
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      exact (hV a b ha hb).trans hn
    exact CompleteSpace.complete hcau

/-- The set of points with a limit is invariant under the action. -/
theorem tendsto_act {actY : Aut → Y → Y} (hcont : ∀ g, Continuous (actY g)) {e : D → Y}
    (heq : ∀ g d, e (actD g d) = actY g (e d)) {x : I} {y : Y}
    (h : Tendsto e (comap Subtype.val (𝓝 x)) (𝓝 y)) (g : Aut) :
    Tendsto e (comap Subtype.val (𝓝 (act g x))) (𝓝 (actY g y)) := by
  have he : e = fun d ↦ actY g (e (g⁻¹ d)) := by
    funext d
    rw [← heq]
    exact congr_arg e (g.apply_inv_self d).symm
  rw [he]
  refine ((hcont g).tendsto y).comp (h.comp (tendsto_comap_iff.2 ?_))
  have : ((Subtype.val : D → I) ∘ fun d ↦ g⁻¹ d) = act g⁻¹ ∘ Subtype.val := by
    funext d
    exact (act_apply g⁻¹ d).symm
  rw [this]
  exact ((continuous_act g⁻¹).tendsto' (act g x) x (act_inv_act g x)).comp tendsto_comap

/-- If a continuous map from `D` with dense range has a limit at every point of `(0, 1)`,
its target is connected. -/
theorem connectedSpace_of_tendsto [T3Space Y] {e : D → Y} (he : Continuous e)
    (hd : DenseRange e)
    (hlim : ∀ x : I, 0 < x → x < 1 → ∃ y, Tendsto e (comap Subtype.val (𝓝 x)) (𝓝 y)) :
    ConnectedSpace Y := by
  let i : D → Ioo (0 : I) 1 := fun d ↦ ⟨d, mem_D_pos d.property, mem_D_lt_one d.property⟩
  have hi : IsDenseInducing i := by
    refine ⟨(IsInducing.of_comp_iff IsInducing.subtypeVal).1 IsInducing.subtypeVal, ?_⟩
    have : range i = Subtype.val ⁻¹' D := by
      ext x
      exact ⟨fun ⟨d, hd⟩ ↦ hd ▸ d.property, fun hx ↦ ⟨⟨x, hx⟩, rfl⟩⟩
    rw [DenseRange, this]
    exact dense_D.preimage isOpen_Ioo.isOpenMap_subtypeVal
  have hcont : Continuous (hi.extend e) := by
    refine hi.continuous_extend fun b ↦ ?_
    rw [nhds_subtype, comap_comap]
    exact hlim b b.property.1 b.property.2
  have hconn : ConnectedSpace (Ioo (0 : I) 1) := Subtype.connectedSpace (isConnected_Ioo (by simp))
  have hsub : range e ⊆ range (hi.extend e) := by
    rintro _ ⟨d, rfl⟩
    exact ⟨i d, hi.extend_eq he d⟩
  rw [connectedSpace_iff_univ, ← (hd.mono hsub).closure_eq]
  exact (isConnected_range hcont).closure

end Limits

/-! ### Dimension -/

/-- A connected `T₁` space with two distinct points does not have covering dimension `0`. -/
theorem not_coveringDimLe_zero {Y : Type*} [TopologicalSpace Y] [T1Space Y] [ConnectedSpace Y]
    {y₁ y₂ : Y} (hne : y₁ ≠ y₂) : ¬ CoveringDimLe 0 Y := by
  intro h
  obtain ⟨O, hO, h₁, h₂⟩ := TbeOp2421.exists_isClopen_of_coveringDimLe_zero h isClosed_singleton
    isClosed_singleton (disjoint_singleton.2 hne)
  have hOu := hO.eq_univ ⟨y₁, h₁ rfl⟩
  exact disjoint_left.1 h₂ (hOu ▸ mem_univ y₂) rfl

/-- The rationals of the unit interval have covering dimension `0`. -/
theorem coveringDimLe_zero_D : CoveringDimLe 0 D := by
  have := TbeOp1242.zeroDimensionalSpace_of_countable (X := D)
  intro k U hUo hUcov
  obtain ⟨V, hVo, hVU, hVcov, hord⟩ :=
    TopologyByExample.PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := D)
      k U hUo hUcov
  exact ⟨k, V, fun j ↦ ⟨hVo j, j, hVU j⟩, hVcov, hord⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2408

end
end
end _Consolidated_007

-- Source: TbeOp4051.lean
section _Consolidated_008

/-!
# TBE-OP-4051: a metacompact countable-dimensional space without property `C`

We disprove `QagtPartQ1.FedorchukMetacompactCountableDimIsCSpace`, Fedorchuk's Question 4.6 in
*Questions on dimensions modulo simplicial complexes. II* (whether every weakly paracompact
countable-dimensional space is a `C`-space). Michael's subspace of Bing's Example G has covering
dimension zero (`TbeOp2915.michael_dim_zero`), so the whole space is a single finite-dimensional
piece, and it is not a `C`-space (`TbeOp2915.michael_not_c`).

The answer is elementary for the question as printed; no published source recording it was found.
It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4051

/-- Michael's subspace disproves the countable-dimensional implication. -/
theorem disproved : ¬ QagtPartQ1.FedorchukMetacompactCountableDimIsCSpace := by
  intro h
  let X := BingExampleG.Michael
  have hd : QagtPartQ1.IsCountableDimCovering X :=
    ⟨fun _ ↦ univ, eq_univ_of_forall (fun _ ↦ mem_iUnion.mpr ⟨0, trivial⟩),
      fun _ ↦ ⟨inferInstance, 0,
        TbeOp1242.coveringDimLe_of_homeomorph (Homeomorph.Set.univ X).symm
          TbeOp2915.michael_dim_zero⟩⟩
  have hc := h X inferInstance inferInstance hd
  exact TbeOp2915.michael_not_c fun U ho hessential ↦ hessential (hc U ho)

end TopologyByExample.OpenProblems.Solutions.TbeOp4051

end
end _Consolidated_008

-- Source: TbeOp4561.lean
section _Consolidated_009

/-!
# TBE-OP-4561: The `Z`-Isbell topology `t_1^Z` on `C(Y, Z)` need not be regular

We disprove `QagtPartQ2.GeorgiouZIsbellTopologyRegular`
(Georgiou, QAGT 32(1), Question 1, p. 31): there exist a topological space `Y` (the Arens–Fort
space `ArensFort`) and a regular space `Z` (`Bool`, discrete) such that
`(C(Y, Z), zIsbellTopology Y Z)` is not regular.

## Proof

Using the Arens–Fort space `ArensFort`, Scott-open family `scottH`, and unified theorem
`TbeOp3110.not_regular_of_isSplitting_of_isOpen_openGH`:
1. Every clopen subset `S ⊆ ArensFort` lies in `zOpenSets ArensFort Bool` (preimage of `{true}`
   under `clopenInd S`). Since every `U ∈ scottH` contains `infty` and is open, it is clopen, so
   `scottH` is `Bool`-Scott-open (`IsZScottOpen ArensFort Bool scottH`), making `openGH` open in
   `zIsbellTopology ArensFort Bool`.
2. `zIsbellTopology ArensFort Bool` is splitting: given continuous `g : X × ArensFort → Bool` and a
   generator `S = {f | f ⁻¹' W ∈ K}`, every `y ∈ U₀ := {y | g (x₀, y) ∈ W}` has an open product
   neighborhood `A_y × B'_y` mapping into `W` whose second factor shrinks to a clopen neighborhood
   `B_y ∈ zOpenSets ArensFort Bool` (`{pt m n}` at grid points, `B'_y` itself at `infty`), so
   `IsZScottOpen` yields a finite subunion in `K`.
3. By `TbeOp3110.not_regular_of_isSplitting_of_isOpen_openGH`, `zIsbellTopology ArensFort Bool` is
   not regular.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4561

open TopologyByExample.OpenProblems.QagtPartQ2
open TopologyByExample.OpenProblems.Solutions.TbeOp3110
open Set Topology

/-- Every clopen subset of `ArensFort` is `Bool`-open. -/
lemma mem_zOpenSets_of_isClopen {S : Set TbeOp3110.ArensFort} (hS : IsClopen S) :
    S ∈ zOpenSets TbeOp3110.ArensFort Bool := by
  refine ⟨clopenInd S hS, {true}, isOpen_discrete _, ?_⟩
  ext y
  simp

/-- Every `Bool`-open subset of `ArensFort` is open. -/
lemma isOpen_of_mem_zOpenSets {S : Set TbeOp3110.ArensFort}
    (hS : S ∈ zOpenSets TbeOp3110.ArensFort Bool) :
    IsOpen S := by
  rcases hS with ⟨f, U, hU, rfl⟩
  exact f.continuous.isOpen_preimage U hU

/-- `scottH` is `Bool`-Scott-open in `ArensFort`. -/
lemma isZScottOpen_scottH : IsZScottOpen TbeOp3110.ArensFort Bool scottH := by
  refine ⟨fun W hW => mem_zOpenSets_of_isClopen (isClopen_of_isOpen_of_infty_mem hW.1 hW.2.1),
    fun W₁ W₂ hW₁ hW₂ hsub => scottH_upward W₁ hW₁ W₂ (isOpen_of_mem_zOpenSets hW₂) hsub, ?_⟩
  intro 𝒰 h𝒰 hU
  obtain ⟨ℱ, hℱsub, hℱH⟩ :=
    scottH_cover_compact 𝒰 (fun W hW => isOpen_of_mem_zOpenSets (h𝒰 W hW)) hU
  refine ⟨ℱ, fun W hW => hℱsub hW, ?_⟩
  simpa [sUnion_eq_biUnion] using hℱH

/-- `openGH` is open in `zIsbellTopology ArensFort Bool`. -/
lemma isOpen_openGH_zIsbell :
    @IsOpen C(TbeOp3110.ArensFort, Bool) (zIsbellTopology TbeOp3110.ArensFort Bool) openGH :=
  TopologicalSpace.isOpen_generateFrom_of_mem
    ⟨scottH, {true}, isZScottOpen_scottH, isOpen_discrete _, rfl⟩

/-- `zIsbellTopology ArensFort Bool` is a splitting topology. -/
lemma isSplitting_zIsbell : IsSplitting (zIsbellTopology TbeOp3110.ArensFort Bool) := by
  classical
  intro X _ g hg
  rw [continuous_generateFrom_iff]
  rintro S ⟨H, W, ⟨hHz, hHup, hHcomp⟩, hW, rfl⟩
  rw [isOpen_iff_forall_mem_open]
  intro x₀ hx₀
  let U₀ : Set TbeOp3110.ArensFort := {y : TbeOp3110.ArensFort | g (x₀, y) ∈ W}
  have hU₀ : U₀ ∈ H := hx₀
  have hnbhd : ∀ y : U₀, ∃ A : Set X, ∃ B : Set TbeOp3110.ArensFort,
      IsOpen A ∧ x₀ ∈ A ∧ B ∈ zOpenSets TbeOp3110.ArensFort Bool ∧ y.val ∈ B ∧
      ∀ a ∈ A, ∀ b ∈ B, g (a, b) ∈ W := by
    intro y
    have hmem : (x₀, y.val) ∈ g ⁻¹' W := y.property
    obtain ⟨A, B', hAo, hB'o, hxA, hyB', hAB'⟩ :=
      isOpen_prod_iff.mp (hg.isOpen_preimage W hW) x₀ y.val hmem
    cases hy : y.val with
    | infty =>
      have hinfB' : TbeOp3110.ArensFort.infty ∈ B' := hy ▸ hyB'
      refine ⟨A, B', hAo, hxA,
        mem_zOpenSets_of_isClopen (isClopen_of_isOpen_of_infty_mem hB'o hinfB'), hinfB',
        fun a ha b hb => hAB' ⟨ha, hb⟩⟩
    | pt m n =>
      refine ⟨A, {TbeOp3110.ArensFort.pt m n}, hAo, hxA,
        mem_zOpenSets_of_isClopen (isClopen_singleton_pt m n), rfl, ?_⟩
      intro a ha b hb
      rw [mem_singleton_iff] at hb
      exact hAB' ⟨ha, by rw [hb, ← hy]; exact hyB'⟩
  choose A B hAo hxA hBz hyB hAB using hnbhd
  let 𝒰 : Set (Set TbeOp3110.ArensFort) := range B
  have h𝒰z : ∀ U ∈ 𝒰, U ∈ zOpenSets TbeOp3110.ArensFort Bool := by
    rintro _ ⟨y, rfl⟩; exact hBz y
  have hU₀eq : ⋃₀ 𝒰 = U₀ := by
    ext y
    constructor
    · rintro ⟨_, ⟨y', rfl⟩, hyB'⟩
      exact hAB y' x₀ (hxA y') y hyB'
    · intro hy
      exact ⟨B ⟨y, hy⟩, ⟨⟨y, hy⟩, rfl⟩, hyB ⟨y, hy⟩⟩
  obtain ⟨ℱ, hℱsub, hℱH⟩ := hHcomp 𝒰 h𝒰z (hU₀eq.symm ▸ hU₀)
  have hpick : ∀ U : ℱ, ∃ y : U₀, B y = U.val := fun U => hℱsub U.val U.property
  choose yOf hyOf using hpick
  let Aint : Set X := ⋂ U : ℱ, A (yOf U)
  refine ⟨Aint, ?_, isOpen_iInter_of_finite (fun U => hAo (yOf U)),
    mem_iInter.mpr (fun U => hxA (yOf U))⟩
  intro x hx
  have hsub : (⋃ U ∈ ℱ, U) ⊆ {y : TbeOp3110.ArensFort | g (x, y) ∈ W} := by
    rintro y hy
    simp only [mem_iUnion] at hy
    rcases hy with ⟨U, hUmem, hyU⟩
    have hxA' : x ∈ A (yOf ⟨U, hUmem⟩) := mem_iInter.mp hx ⟨U, hUmem⟩
    have hyB' : y ∈ B (yOf ⟨U, hUmem⟩) := by rwa [hyOf ⟨U, hUmem⟩]
    exact hAB (yOf ⟨U, hUmem⟩) x hxA' y hyB'
  let fx : C(TbeOp3110.ArensFort, Bool) := ⟨fun y => g (x, y),
    hg.comp ((continuous_const : Continuous fun _ : TbeOp3110.ArensFort => x).prodMk
      continuous_id)⟩
  have hUxz : {y : TbeOp3110.ArensFort | g (x, y) ∈ W} ∈ zOpenSets TbeOp3110.ArensFort Bool :=
    ⟨fx, W, hW, rfl⟩
  exact hHup _ _ hℱH hUxz hsub

/-- Disproof of `QagtPartQ2.GeorgiouZIsbellTopologyRegular` (TBE-OP-4561). -/
theorem disproved : ¬ GeorgiouZIsbellTopologyRegular := by
  intro h
  exact not_regular_of_isSplitting_of_isOpen_openGH (zIsbellTopology TbeOp3110.ArensFort Bool)
    isSplitting_zIsbell isOpen_openGH_zIsbell (h TbeOp3110.ArensFort Bool inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4561

end
end _Consolidated_009

-- Source: HomogeneityImplications.lean
section _Consolidated_010

/-!
# Consequences of function-space and homogeneity counterexamples

One connected nonhomogeneous open subspace in a connected CDH metrizable space answers
three catalogue questions. A separate pair compares linear and uniform equivalence of
pointwise function spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace TopologyByExample TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.HomogeneityImplications

/-- A uniform obstruction to the square also rules out a linear homeomorphism. -/
public theorem pol_pair (h : ¬ Opit1MobiOrderedCpMauldin.CpSquareUniformHomeoCompactMetrizable) :
    ¬ CpTheoryAndFunctionSpaces.CpSquareLinearHomeoCompactMetrizable :=
  fun hh ↦ h fun X _ hSep hI hc hm ↦ Solutions.TbeOp3216.areUEquivalent_of_areLEquivalent
    (hh X hSep hI hc hm)

/-- A connected nonhomogeneous open subset refutes heredity of CDH for open subspaces. -/
public theorem cdh_open
    (h : ¬ Opit1GeneralContinuaAlgCp.FitzpatrickZhouOpenConnectedInCdhMetricHomogeneous) :
    ¬ CompactaAndHomogeneity.FitzpatrickZhouOpenSubsetCdhMetric := by
  intro hopen
  apply h
  intro X _ hm _ hd U hU hc
  let : ConnectedSpace U := isConnected_iff_connectedSpace.mp hc
  have h := hopen X hm hd U hU hc.nonempty
  let : SeparableSpace U := h.1
  let : CountableDenseHomogeneousSpace U := ⟨h.2⟩
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  let : SecondCountableTopology U := UniformSpace.secondCountable_of_separable U
  let : OpenOrbitsSpace U := OpenProblemTheorems.openOrbitsSpace_of_secondCountable_cdh
  exact (HomeoGroups.openOrbits_connected_homogeneous (X := U)).out

/-- A connected nonhomogeneous open subset also rules out strong local homogeneity. -/
public theorem slh_open
    (h : ¬ Opit1GeneralContinuaAlgCp.FitzpatrickZhouOpenConnectedInCdhMetricHomogeneous) :
    ¬ CompactaAndHomogeneity.FitzpatrickZhouConnectedCdhMetricSlh := by
  intro hslh
  apply h
  intro X _ hm hc hd U hU hcU x y
  obtain ⟨B, hB, hs⟩ := hslh X hm hc hd
  let : StronglyLocallyHomogeneousSpace X := ⟨fun z W hW hzW ↦ by
    obtain ⟨V, hV, hz, hVW⟩ := hB.exists_subset_of_mem_open hzW hW
    exact ⟨V, hB.isOpen hV, hz, hVW, hs V hV⟩⟩
  obtain ⟨g, hxy, hfix⟩ := Solutions.Sweep29HTwoHomogeneous.exists_supported_of_isPreconnected
    Solutions.Sweep29HTwoHomogeneous.localBump_of_stronglyLocallyHomogeneous hU
    hcU.isPreconnected x.property y.property
  have hg (z : X) : z ∈ U ↔ g z ∈ U := by
    constructor
    · intro hz
      by_contra hn
      exact hn ((g.injective (hfix (g z) hn)).symm ▸ hz)
    · contrapose
      intro hz
      simpa [hfix z hz] using hz
  exact ⟨g.subtype hg, Subtype.ext hxy⟩

end TopologyByExample.OpenProblems.Solutions.HomogeneityImplications

end _Consolidated_010

-- Source: TbeOp0659.lean
section _Consolidated_011

/-!
# A Fort space that is not a closed continuous image of a topological group

An uncountable discrete space with its point at infinity answers all three cases of
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, Open Problem 5.3.6
(p. 316), in the negative (TBE-OP-0659, TBE-OP-1128 and TBE-OP-1933).

Choose a lift of each isolated point. Closedness forces the lifts to admit a finite colouring
for each identity neighbourhood in which same-coloured lifts are close on both sides.
Applying Ramsey's theorem to the colourings associated to individual fibres gives a product
of three factors that would have to lie in two different fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0659

open Set Filter Function Topology _root_.OnePoint ArhangelskiiTkachenkoGroups1

variable {D : Type*} [TopologicalSpace D] [DiscreteTopology D]

/-- A relation containing a neighbourhood of each diagonal point admits finitely many
centres among the lifts. Each lift is related to one such centre in both directions. -/
private theorem finite_centres {X : Type*} [TopologicalSpace X] {f : X → OnePoint D}
    (hf : Continuous f) (hc : IsClosedMap f) {s : D → X} (hs : ∀ i, f (s i) = ↑i)
    (R : X → X → Prop) (hR : ∀ g, {p : X × X | R p.1 p.2} ∈ 𝓝 (g, g)) :
    ∃ t : Set D, t.Finite ∧ ∀ i, ∃ j : t, R (s i) (s j) ∧ R (s j) (s i) := by
  let apart (i j : D) := ¬(R (s i) (s j) ∧ R (s j) (s i))
  obtain ⟨t, ht⟩ := zorn_subset {t : Set D | t.Pairwise apart} fun c hcs hchain ↦
    ⟨⋃₀ c, (pairwise_sUnion hchain.directedOn).2 (fun _ hu ↦ hcs hu),
      fun _ hu ↦ subset_sUnion_of_mem hu⟩
  have hpair : t.Pairwise apart := ht.1
  refine ⟨t, ?_, ?_⟩
  · -- A neighbourhood of any point meets at most one of these lifts. Even their
    -- closure cannot meet the fibre over infinity.
    have hinfty : ∞ ∉ f '' closure (s '' t) := by
      rintro ⟨g, hg, hfg⟩
      obtain ⟨U, ho, hU, hsq⟩ := exists_nhds_square (hR g)
      obtain ⟨_, hiU, i, hi, rfl⟩ := mem_closure_iff.1 hg U ho hU
      have hne : g ∈ f ⁻¹' ({(i : OnePoint D)}ᶜ) := by
        simpa only [mem_preimage, mem_compl_iff, mem_singleton_iff, hfg] using
          (OnePoint.coe_ne_infty i).symm
      obtain ⟨_, ⟨hjU, hjf⟩, j, hj, rfl⟩ := mem_closure_iff.1 hg _
        (ho.inter (isClosed_singleton.isOpen_compl.preimage hf)) ⟨hU, hne⟩
      have hij : i = j := by
        by_contra hij
        exact hpair hi hj hij ⟨hsq (a := (s i, s j)) ⟨hiU, hjU⟩,
          hsq (a := (s j, s i)) ⟨hjU, hiU⟩⟩
      exact hjf (show f (s j) = ↑i from hij ▸ hs i)
    have hfin := (hc _ isClosed_closure).isOpen_compl.mem_nhds hinfty
    rw [FortSpaces.nhds_infty_eq_cofinite, mem_sup, mem_map, mem_cofinite] at hfin
    exact hfin.1.subset fun i hi ↦ fun h ↦
      h ⟨s i, subset_closure (mem_image_of_mem s hi), hs i⟩
  · intro i
    by_contra! h
    have hi : i ∈ t := ht.mem_of_prop_insert (hpair.insert fun j hj _ ↦
      ⟨fun h' ↦ h ⟨j, hj⟩ h'.1 h'.2, fun h' ↦ h ⟨j, hj⟩ h'.2 h'.1⟩)
    have hii : R (s i) (s i) := mem_of_mem_nhds (hR (s i))
    exact h ⟨i, hi⟩ hii hii

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The lifts are totally bounded for both group uniformities simultaneously. -/
private theorem finite_colouring {f : G → OnePoint D} (hf : Continuous f) (hc : IsClosedMap f)
    {s : D → G} (hs : ∀ i, f (s i) = ↑i) {V : Set G} (hV : V ∈ 𝓝 1) :
    ∃ (n : ℕ) (c : D → Fin n), ∀ i j, c i = c j →
      (s i)⁻¹ * s j ∈ V ∧ s i * (s j)⁻¹ ∈ V := by
  obtain ⟨W, hW, hmul⟩ := exists_nhds_one_split hV
  let R (x y : G) := x⁻¹ * y ∈ W ∧ x * y⁻¹ ∈ W
  have hR (g : G) : {p : G × G | R p.1 p.2} ∈ 𝓝 (g, g) := by
    exact inter_mem ((continuousAt_fst.inv.mul continuousAt_snd).preimage_mem_nhds (by simpa))
      ((continuousAt_fst.mul continuousAt_snd.inv).preimage_mem_nhds (by simpa))
  obtain ⟨t, ht, hcover⟩ := finite_centres hf hc hs R hR
  choose k hk using hcover
  let := ht.fintype
  refine ⟨_, fun i ↦ Fintype.equivFin t (k i), ?_⟩
  intro i j hij
  have he : k i = k j := (Fintype.equivFin t).injective hij
  have hi := (hk i).1
  rw [he] at hi
  have hj := (hk j).2
  exact ⟨by simpa only [mul_assoc, mul_inv_cancel_left] using hmul _ hi.1 _ hj.1,
    by simpa only [mul_assoc, inv_mul_cancel_left] using hmul _ hi.2 _ hj.2⟩

/-- If each point colours all the others with its own finite palette, there is a triangle
such that each of two vertices gives the same colour to the other two. -/
private theorem exists_triangle {ι : Type*} [Uncountable ι] {n : ι → ℕ}
    (c : ∀ i, ι → Fin (n i)) :
    ∃ a k b, a ≠ b ∧ c a k = c a b ∧ c b a = c b k := by
  obtain ⟨m, hm⟩ : ∃ m, {i | n i = m}.Infinite := by
    by_contra! h
    exact (not_countable_univ (α := ι)) ((countable_iUnion fun m ↦ (h m).countable).mono
      fun i _ ↦ mem_iUnion.2 ⟨n i, rfl⟩)
  let u := hm.natEmbedding _
  let e (p : ℕ) := (u p).val
  let d (p q : ℕ) : Fin m := Fin.cast (u p).property (c (e p) (e q))
  obtain ⟨φ, _, hφ, h⟩ := TbeOp3455.exists_strictMono_const fun p q ↦ (d p q, d q p)
  refine ⟨e (φ 0), e (φ 1), e (φ 2), ?_, ?_, ?_⟩
  · exact fun he ↦ (by decide : (0 : ℕ) ≠ 2) (hφ.injective (u.injective (Subtype.ext he)))
  · exact Fin.ext (congrArg (fun x ↦ x.1.val)
      ((h 0 1 (by decide)).trans (h 0 2 (by decide)).symm))
  · exact Fin.ext (congrArg (fun x ↦ x.2.val)
      ((h 0 2 (by decide)).trans (h 1 2 (by decide)).symm))

/-- No topological group maps continuously, closedly and surjectively onto the one-point
compactification of an uncountable discrete space. -/
theorem not_surjective_to_fort [Uncountable D] {f : G → OnePoint D} (hf : Continuous f)
    (hc : IsClosedMap f) : ¬Surjective f := by
  intro hsurj
  choose s hs using fun i : D ↦ hsurj (i : OnePoint D)
  have colours (i : D) : ∃ (m : ℕ) (c : D → Fin m), ∀ j k, c j = c k →
      f (s i * ((s j)⁻¹ * s k)) = ↑i ∧ f (s j * (s k)⁻¹ * s i) = ↑i := by
    have ho := (FortSpaces.isOpen_singleton_coe i).preimage hf
    have hV := (ho.preimage (continuous_const.mul continuous_id : Continuous (s i * ·))).inter
      (ho.preimage (continuous_id.mul continuous_const : Continuous (· * s i)))
    obtain ⟨m, c, h⟩ := finite_colouring hf hc hs (hV.mem_nhds (x := 1) (by simp [hs]))
    exact ⟨m, c, fun j k hjk ↦ ⟨(h j k hjk).1.1, (h j k hjk).2.2⟩⟩
  choose n c h using colours
  obtain ⟨a, k, b, hab, ha, hb⟩ := exists_triangle c
  have ha' := (h a k b ha).1
  have hb' := (h b a k hb).2
  rw [mul_assoc] at hb'
  exact hab (OnePoint.coe_injective (ha'.symm.trans hb'))

/-- The one-point compactification of the discrete reals refutes the Tychonoff case of
Open Problem 5.3.6 (TBE-OP-0659). -/
theorem not_at536TychonoffClosedImageOfGroup : ¬At536TychonoffClosedImageOfGroup := by
  intro h
  have : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩
  obtain ⟨G, g, t, f, hg, _, hf, hc, hs⟩ :=
    h (OnePoint (WithDiscreteTopology ℝ)) inferInstance inferInstance
  exact not_surjective_to_fort hf hc hs

/-- The same Fort space refutes the regular case of Open Problem 5.3.6 (TBE-OP-1128). -/
theorem not_at536RegularClosedImageOfGroup : ¬At536RegularClosedImageOfGroup := by
  intro h
  apply not_at536TychonoffClosedImageOfGroup
  intro X t hn hX
  exact h X hn inferInstance inferInstance

/-- The same Fort space refutes the Hausdorff case of Open Problem 5.3.6 (TBE-OP-1933). -/
theorem not_at536HausdorffClosedImageOfGroup : ¬At536HausdorffClosedImageOfGroup := by
  intro h
  apply not_at536RegularClosedImageOfGroup
  intro X t hn hr hX
  exact h X hn inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp0659

end
end _Consolidated_011

-- Source: TbeOp3505.lean
section _Consolidated_012

/-!
# A Tychonoff real-harmonic space which fails Michael's q-space condition

We use the one-point Lindelöfization constructed for Problem 2722.
Countably many neighborhoods of the exceptional point still contain an infinite sequence
of distinct isolated points. This sequence has no cluster point.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
The supporting harmonic-space construction was written by Gemini under his direction.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3505

open Set Filter Topology Opit2Ch01To17 OnePointLindelof

private theorem not_q : ¬ IsMichaelQSpace OnePointLindelof.LindelofSpace := by
  classical
  intro h
  obtain ⟨U, hU, hcl⟩ := h ⟨none⟩
  let bad := ⋃ n, {a : Idx | (⟨some a⟩ : OnePointLindelof.LindelofSpace) ∉ U n}
  have hb : bad.Countable := countable_iUnion fun n ↦ (hU n).1 (hU n).2
  have hinf : badᶜ.Infinite := by
    intro hfin
    have hc := hb.union hfin.countable
    rw [union_compl_self] at hc
    exact not_countable_idx (countable_univ_iff.mp hc)
  let e := hinf.natEmbedding
  let s : ℕ → OnePointLindelof.LindelofSpace := fun n ↦ ⟨some (e n).val⟩
  have hs : ∀ n, s n ∈ U n := by
    intro n
    by_contra hn
    exact (e n).property (mem_iUnion.mpr ⟨n, hn⟩)
  obtain ⟨⟨y⟩, hy⟩ := hcl s hs
  cases y with
  | none =>
    let V := (range s)ᶜ
    have ho : IsOpen V := by
      apply isOpen_iff_lindelof.mpr
      intro _
      apply (countable_range fun n ↦ (e n).val).mono
      intro a ha
      obtain ⟨n, hn⟩ : (⟨some a⟩ : OnePointLindelof.LindelofSpace) ∈ range s := not_not.mp ha
      exact ⟨n, Option.some.inj (congrArg OnePointLindelof.LindelofSpace.val hn)⟩
    have hm : (⟨none⟩ : OnePointLindelof.LindelofSpace) ∈ V := by rintro ⟨n, hn⟩; cases hn
    obtain ⟨n, _, hn⟩ := frequently_atTop.mp
      (mapClusterPt_iff_frequently.mp hy V (ho.mem_nhds hm)) 0
    exact hn (mem_range_self n)
  | some a =>
    have hf := frequently_atTop'.mp (mapClusterPt_iff_frequently.mp hy _ <|
      (isOpen_singleton_some a).mem_nhds (mem_singleton _))
    obtain ⟨n, _, hn⟩ := hf 0
    obtain ⟨m, hm, he⟩ := hf n
    have hnm : s n = s m := (mem_singleton_iff.mp hn).trans (mem_singleton_iff.mp he).symm
    have heq : (e n).val = (e m).val :=
      Option.some.inj (congrArg OnePointLindelof.LindelofSpace.val hnm)
    exact hm.ne (e.injective (Subtype.ext heq))

private theorem isbell_eq : isbellTopology OnePointLindelof.LindelofSpace ℝ = tIsbell := by
  unfold isbellTopology tIsbell
  congr 1
  ext S
  simp only [mem_ofPred_eq, sUnion_eq_biUnion]
  rfl

/-- The same real-harmonic witness that is not locally compact also fails the q-space condition. -/
theorem proved : GeorgiouIliadisMynardTychonoffRHarmonicNotQSpace := by
  refine ⟨OnePointLindelof.LindelofSpace, inferInstance, inferInstance, ?_, ?_, not_q⟩
  · unfold IsZConsonant
    rw [isbell_eq]
    exact le_antisymm
      (compactOpen_le_tPointwise.trans (tPointwise_le_tSplit.trans tSplit_le_tIsbell))
      tIsbell_le_compactOpen
  · unfold IsZConcordant
    rw [isbell_eq]
    exact le_antisymm
      ((tIsbell_le_compactOpen.trans compactOpen_le_tPointwise).trans tPointwise_le_tSplit)
      tSplit_le_tIsbell

end TopologyByExample.OpenProblems.Solutions.TbeOp3505

end
end _Consolidated_012

-- Source: TbeOp0445.lean
section _Consolidated_013

/-!
# A compact domain whose pointwise function space fails submeta-Lindelöfness

Dow, Junnila and Pelant, *Weak covering properties of weak topologies*,
Proc. London Math. Soc. (3) 75 (1997), 349–368, give the stronger failure of
weak submeta-Lindelöfness on `Cₚ(βω₂)` (introduction, see also Example 2.10
of the authors' manuscript for a compact quotient). Here we give a direct
argument using that every refinement layer is a cover.

The indicators of the initial segments form a closed discrete family.
Refining a cover which separates them specifies countably many ultrafilter
coordinates at each cut. After pressing down at cuts of cofinality `ω₁`,
one bounded union of intervals realizes all the prescribed values for
uncountably many cuts simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Topology Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0445
open DowkerAlephTwo TkachukCpVol4

private abbrev Point := Ultrafilter Omega2
private abbrev Functions := CpSpace Point

private noncomputable def liftSet (A : Set Omega2) : Functions :=
  ⟨{p : Point | A ∈ p}.indicator (fun _ ↦ 1),
    IsClopen.continuous_indicator
      ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩ continuous_const⟩

private theorem liftSet_one {A : Set Omega2} {p : Point} (hp : A ∈ p) :
    (liftSet A).val p = 1 :=
  indicator_of_mem (s := {p : Point | A ∈ p}) hp (fun _ ↦ (1 : ℝ))

private theorem liftSet_zero {A : Set Omega2} {p : Point} (hp : A ∉ p) :
    (liftSet A).val p = 0 :=
  indicator_of_notMem (s := {p : Point | A ∈ p}) hp (fun _ ↦ (1 : ℝ))

private noncomputable def cut (i : Omega2) : Functions := liftSet (Iio i)

private def cover : Set (Set Functions) :=
  {U | IsOpen U ∧ ∀ i j, cut i ∈ U → cut j ∈ U → i = j}

/-- Compactness handles the limit cuts. At a single coordinate with value one
we can exclude every cut indexed by a principal point with value one. -/
private theorem exclude_ones (g : Functions) :
    ∃ U : Set Functions, IsOpen U ∧ g ∈ U ∧ ∀ i, cut i ∈ U → g.val (pure i) ≠ 1 := by
  let S := {i : Omega2 | g.val (pure i) = 1}
  by_cases hs : S.Nonempty
  · have : Nonempty S := hs.to_subtype
    let B (i : S) := {p : Point | Iio i.val ∈ p}
    have hm : Monotone B := fun _ _ hij _ hp ↦ mem_of_superset hp (Iio_subset_Iio hij)
    have hk : IsCompact (g.val ⁻¹' {1}) :=
      (isClosed_singleton.preimage g.property).isCompact
    have hmiss : ¬ g.val ⁻¹' {1} ⊆ ⋃ i, B i := by
      intro hc
      obtain ⟨i, hi⟩ := hk.elim_directed_cover B (fun _ ↦ ultrafilter_isOpen_basic _)
        hc hm.directed_le
      exact lt_irrefl i.val (Ultrafilter.mem_pure.mp (hi (show pure i.val ∈ g.val ⁻¹' {1}
        from i.property)))
    obtain ⟨p, hp, hn⟩ := not_subset.mp hmiss
    refine ⟨{f : Functions | f.val p ≠ 0}, isOpen_ne_fun (TbeOp3534.continuous_eval p)
      continuous_const, ?_, ?_⟩
    · exact (show g.val p = 1 from hp).trans_ne one_ne_zero
    · intro i hi he
      exact hi (liftSet_zero fun h ↦ hn (mem_iUnion.mpr ⟨⟨i, he⟩, h⟩))
  · exact ⟨univ, isOpen_univ, mem_univ _, fun i _ h ↦ hs ⟨i, h⟩⟩

private theorem cover_all : ⋃₀ cover = Set.univ := by
  refine eq_univ_of_forall fun g ↦ ?_
  obtain ⟨U, ho, hg, hu⟩ := exclude_ones g
  let S := {i : Omega2 | g.val (pure i) ≠ 1}
  by_cases hs : S.Nonempty
  · let b := wellFounded_lt.min S hs
    let V := {f : Functions | f.val (pure b) ≠ 1}
    have hv : IsOpen V := isOpen_ne_fun (TbeOp3534.continuous_eval (pure b)) continuous_const
    have he : ∀ i, cut i ∈ U ∩ V → i = b := by
      intro i hi
      refine le_antisymm (le_of_not_gt fun h ↦ hi.2 (liftSet_one
        (Ultrafilter.mem_pure.mpr h))) ?_
      exact not_lt.mp (wellFounded_lt.not_lt_min S (hu i hi.1))
    exact mem_sUnion.mpr ⟨U ∩ V, ⟨ho.inter hv, fun i j hi hj ↦
      (he i hi).trans (he j hj).symm⟩, hg, wellFounded_lt.min_mem S hs⟩
  · exact mem_sUnion.mpr ⟨U, ⟨ho, fun i _ hi _ ↦ (hs ⟨i, hu i hi⟩).elim⟩, hg⟩

/-- A countable set of probes at a cut of cofinality `ω₁` has a common
earlier cut for every probe already containing an earlier segment. -/
private theorem lower_bound (i : Omega2) (hi : i ∈ E) (P : Set Point) (hP : P.Countable) :
    ∃ a < i, ∀ p ∈ P, (∃ j < i, Iio j ∈ p) → Iio a ∈ p := by
  let Q := {p ∈ P | ∃ j < i, Iio j ∈ p}
  have : Countable Q := hP.mono (sep_subset _ _)
  choose j hj hp using fun p : Q ↦ p.property.2
  obtain ⟨a, ha, he⟩ := exists_bound_of_mem_E hi (countable_range j)
    (by rintro _ ⟨p, rfl⟩; exact hj p)
  refine ⟨a, ha, fun p hp' h ↦ ?_⟩
  let q : Q := ⟨p, hp', h⟩
  exact mem_of_superset (hp q) (Iio_subset_Iio (he _ (mem_range_self q)).le)

/-- The analogous upper bound includes all the probes which see any
bounded set, including those which first see a cut above `i`. -/
private theorem upper_bound (i : Omega2) (P : Set Point) (hP : P.Countable) :
    ∃ b > i, ∀ p ∈ P, (∃ j, Iio j ∈ p) → Iio b ∈ p := by
  let Q := {p ∈ P | ∃ j, Iio j ∈ p}
  have : Countable Q := hP.mono (sep_subset _ _)
  choose j hj using fun p : Q ↦ p.property.2
  obtain ⟨b, he⟩ := exists_gt_of_countable ((countable_range j).insert i)
  refine ⟨b, he i (mem_insert _ _), fun p hp h ↦ ?_⟩
  let q : Q := ⟨p, hp, h⟩
  exact mem_of_superset (hj q) (Iio_subset_Iio
    (he _ (mem_insert_of_mem _ (mem_range_self q))).le)

private theorem bounded (f : Omega1 → Omega2) : ∃ b, ∀ α, f α < b := by
  by_contra! hn
  have hc : IsCofinal (range f) := fun x ↦ by
    obtain ⟨a, ha⟩ := hn x
    exact ⟨f a, mem_range_self _, ha⟩
  have h : Order.cof Omega2 ≤ #Omega1 := (Order.cof_le hc).trans mk_range_le
  rw [cof_omega2, mk_omega1] at h
  exact (Order.lt_succ _).not_ge h

/-- At every countable stage choose a left endpoint beyond all previously
specified right endpoints. -/
private theorem intervals (s b : Omega2 → Omega2) :
    ∃ a : Omega1 → Omega2, ∀ ξ η, ξ < η → b (s (a ξ)) < a η := by
  have aux (η : Omega1) (u : ∀ ξ : Omega1, ξ < η → Omega2) :
      ∃ t, ∀ ξ (h : ξ < η), b (s (u ξ h)) < t := by
    have : Countable (Iio η) := countable_Iio_omega1 η
    obtain ⟨t, ht⟩ := exists_gt_of_countable
      (countable_range fun ξ : Iio η ↦ b (s (u ξ.val ξ.property)))
    exact ⟨t, fun ξ h ↦ ht _ (mem_range_self (⟨ξ, h⟩ : Iio η))⟩
  let step (η) (u) := (aux η u).choose
  let a : Omega1 → Omega2 := wellFounded_lt.fix step
  refine ⟨a, fun ξ η h ↦ ?_⟩
  have he : a η = step η (fun ζ _ ↦ a ζ) := wellFounded_lt.fix_eq step η
  rw [he]
  exact (aux η (fun ζ _ ↦ a ζ)).choose_spec ξ h

/-- One indicator realizes the requested values on uncountably many of
the countable coordinate sets. The interval ending at `i ξ` is essential
for an ultrafilter seeing this cut but no earlier one. -/
private theorem simultaneous (P : Omega2 → Set Point) (hP : ∀ i, (P i).Countable) :
    ∃ (g : Functions) (i : Omega1 → Omega2), StrictMono i ∧
      ∀ ξ, EqOn g.val (cut (i ξ)).val (P (i ξ)) := by
  classical
  choose! d hd hl using fun j (hj : j ∈ E) ↦ lower_bound j hj (P j) (hP j)
  obtain ⟨γ, hγ⟩ := exists_cofinal_fiber hd
  choose s hs hs' hgt using fun x ↦ hγ (max γ x)
  choose b hb hu using fun j ↦ upper_bound j (P j) (hP j)
  obtain ⟨a, ha⟩ := intervals s b
  let i := fun ξ ↦ s (a ξ)
  have hγi (ξ) : γ < i ξ := (le_max_left γ _).trans_lt (hgt (a ξ))
  have hai (ξ) : a ξ < i ξ := (le_max_right γ _).trans_lt (hgt (a ξ))
  have hm : StrictMono i := fun ξ η h ↦
    (hb (i ξ)).trans ((ha ξ η h).trans (hai η))
  let A := Iio γ ∪ ⋃ ξ, Ico (a ξ) (i ξ)
  obtain ⟨B, hB⟩ := bounded i
  refine ⟨liftSet A, i, hm, fun ξ p hp ↦ ?_⟩
  by_cases hc : Iio (i ξ) ∈ p
  · refine (liftSet_one ?_).trans (liftSet_one hc).symm
    by_cases he : Iio (a ξ) ∈ p
    · have hg : Iio γ ∈ p := by
        rw [← hs' (a ξ)]
        exact hl _ (hs (a ξ)) p hp ⟨_, hai ξ, he⟩
      exact mem_of_superset hg subset_union_left
    · refine mem_of_superset (inter_mem hc (Ultrafilter.compl_mem_iff_notMem.mpr he)) ?_
      intro x hx
      exact Or.inr (mem_iUnion.mpr ⟨ξ, not_lt.mp hx.2, hx.1⟩)
  · refine (liftSet_zero ?_).trans (liftSet_zero hc).symm
    intro hA
    have hiB : Iio B ∈ p := by
      refine mem_of_superset hA ?_
      rintro x (hx | hx)
      · exact lt_trans hx ((hγi ξ).trans (hB ξ))
      · obtain ⟨η, hη⟩ := mem_iUnion.mp hx
        exact hη.2.trans (hB η)
    have hbi := hu (i ξ) p hp ⟨_, hiB⟩
    refine hc (mem_of_superset (inter_mem hA hbi) ?_)
    rintro x ⟨hx | hx, hxb⟩
    · exact lt_trans hx (hγi ξ)
    · obtain ⟨η, hη⟩ := mem_iUnion.mp hx
      rcases le_or_gt η ξ with h | h
      · exact hη.2.trans_le (hm.monotone h)
      · exact ((ha ξ η h).not_ge (hη.1.trans (le_of_lt hxb))).elim

private theorem probes (g : Functions) (V : ℕ → Set Functions)
    (ho : ∀ n, IsOpen (V n)) (hg : ∀ n, g ∈ V n) :
    ∃ P : Set Point, P.Countable ∧ ∀ f : Functions, EqOn f.val g.val P → ∀ n, f ∈ V n := by
  choose F u hu hs using fun n ↦ TbeOp3534.exists_finset_of_isOpen (ho n) (hg n)
  refine ⟨⋃ n, (F n : Set Point), countable_iUnion fun n ↦ (F n).countable_toSet,
    fun f hf n ↦ hs n f fun p hp ↦ ?_⟩
  rw [hf (mem_iUnion.mpr ⟨n, hp⟩)]
  exact (hu n p hp).2

/-- On the compact space of ultrafilters on the discrete set `ω₂`, the
pointwise topology on continuous real functions is not submeta-Lindelöf. -/
theorem not_submetaLindelof :
    ¬ IsSubmetaLindelof (CpSpace (Ultrafilter Omega2)) := by
  intro h
  obtain ⟨𝒱, hV, hcount⟩ := h cover (fun _ hU ↦ hU.1) cover_all
  have hex (i : Omega2) (n : ℕ) : ∃ V ∈ 𝒱 n, cut i ∈ V :=
    mem_sUnion.mp ((hV n).2.symm ▸ mem_univ _)
  choose V hv hc using hex
  have hinj (n : ℕ) : Function.Injective (fun i ↦ V i n) := by
    intro i j he
    change V i n = V j n at he
    obtain ⟨U, hU, hs⟩ := ((hV n).1 (V i n) (hv i n)).2
    exact hU.2 i j (hs (hc i n)) (hs (he.symm ▸ hc j n))
  choose P hp hg using fun i ↦ probes (cut i) (V i)
    (fun n ↦ ((hV n).1 _ (hv i n)).1) (hc i)
  obtain ⟨g, i, hi, he⟩ := simultaneous P hp
  obtain ⟨n, hn⟩ := hcount g
  let T := {U ∈ 𝒱 n | g ∈ U}
  let e : Omega1 → T := fun ξ ↦ ⟨V (i ξ) n, hv _ _, hg _ g (he ξ) n⟩
  have hin : Function.Injective e := fun _ _ heq ↦
    hi.injective (hinj n (congrArg Subtype.val heq))
  have hle : #Omega1 ≤ ℵ₀ :=
    (mk_le_of_injective hin).trans (le_aleph0_iff_set_countable.mpr hn)
  rw [mk_omega1] at hle
  exact aleph0_lt_aleph_one.not_ge hle

/-- Negative answer to Arhangel'skii's question (Tkachuk, Vol. 4, 4.7.2, TBE-OP-0445). -/
theorem disproved : ¬ CompactCpSubmetaLindelof :=
  fun h ↦ not_submetaLindelof (h _ inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp0445

end
end _Consolidated_013

-- Source: TbeOp5525.lean
section _Consolidated_014

/-!
# TBE-OP-5525: the iterated sine continuum is not homogeneous

An interior point outside the countable selected set in the initial interval has a unique
lift. Removing that lift disconnects the continuum. Moore's theorem, proved in the solution
of TBE-OP-4487, supplies a point whose removal leaves the continuum connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5525

open Set SineInsertionConstruction SequentialInverseLimit

private lemma unique_lift {x y : Space} (hx : x.val 0 ∉ (stage 0).selected)
    (h : x.val 0 = y.val 0) : x = y := by
  have aux (n : ℕ) : x.val n ∉ (stage n).selected ∧ x.val n = y.val n := by
    induction n with
    | zero => exact ⟨hx, h⟩
    | succ n ih =>
      constructor
      · intro hs
        obtain ⟨d, _, _, hd⟩ := mem_iUnion.mp hs
        apply ih.1
        rw [← x.property n, ← hd]
        exact d.property
      · have hf : (bonding n ⁻¹' {x.val n}).Subsingleton := by
          rw [show bonding n ⁻¹' {x.val n} = _ from
            SineInsertion.simultaneousFiber_eq_singleton (stage n).selected ih.1]
          exact subsingleton_singleton
        exact hf (show x.val (n + 1) ∈ bonding n ⁻¹' {x.val n} from x.property n)
          (show y.val (n + 1) ∈ bonding n ⁻¹' {x.val n} from (y.property n).trans ih.2.symm)
  exact Subtype.ext (funext fun n ↦ (aux n).2)

/-- The sine-insertion continuum has a cut point and a non-cut point. -/
theorem disproved :
    ¬FrontierMined.PartialMatchArclessHereditarilyDecomposableContinuumHasHomogeneous := by
  intro h
  change HomogeneousSpace Space at h
  let p : C(Space, unitInterval) :=
    projection (X := fun n ↦ (stage n).carrier) bonding 0
  have hs : Function.Surjective p :=
    surjective_projection (X := fun n ↦ (stage n).carrier) bonding surjective_bonding 0
  have hc : ((stage 0).selected : Set unitInterval).Countable := (stage 0).countable
  obtain ⟨r, hr, h0, h1⟩ := ((hc.image Subtype.val).dense_compl ℝ).exists_between zero_lt_one
  let t : unitInterval := ⟨r, h0.le, h1.le⟩
  obtain ⟨x, hx⟩ := hs t
  have hn : x.val 0 ∉ (stage 0).selected := by
    change p x ∉ ((stage 0).selected : Set unitInterval)
    rw [hx]
    exact fun ht ↦ hr ⟨t, ht, rfl⟩
  obtain ⟨a, _, _, ha, _⟩ := TbeOp4487.exists_two_nonCutPoints (X := Space)
  obtain ⟨e, he⟩ := h.out a x
  have hconn := ha.isPreconnected.image e e.continuous.continuousOn
  rw [image_compl_eq e.bijective, image_singleton, he] at hconn
  have hI := hconn.image p p.continuous.continuousOn
  obtain ⟨u, hu⟩ := hs 0
  obtain ⟨v, hv⟩ := hs 1
  have hu' : u ≠ x := fun heq ↦
    h0.ne (congrArg Subtype.val (hu.symm.trans ((congrArg p heq).trans hx)))
  have hv' : v ≠ x := fun heq ↦
    h1.ne' (congrArg Subtype.val (hv.symm.trans ((congrArg p heq).trans hx)))
  have hu'' : u ∈ ({x}ᶜ : Set Space) := hu'
  have hv'' : v ∈ ({x}ᶜ : Set Space) := hv'
  obtain ⟨y, hy, hpy⟩ := hI.Icc_subset (mem_image_of_mem p hu'') (mem_image_of_mem p hv'')
    (show t ∈ Icc (p u) (p v) by rw [hu, hv]; exact ⟨h0.le, h1.le⟩)
  exact hy (unique_lift hn (hx.trans hpy.symm)).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5525

end
end _Consolidated_014

-- Source: CuratedHewittGroupKinoshita.lean
section _Consolidated_015

/-!
# Three curated existence questions settled by library spaces

* TBE-OP-11108: the Hewitt condensation of the space of ultrafilters on `ℕ` is regular, strongly
  connected and contains a closed copy of `β ℕ`.
* TBE-OP-10910: the countable ultrafilter group is a countable Hausdorff nondiscrete topological
  group with no nontrivial convergent sequence. Being countable it is hereditarily Lindelöf, hence
  anticompact; being countable, T₁ and nondiscrete it is not a P-space.
* TBE-OP-11110: the contractible compact metric continuum without the fixed-point property from
  TBE-OP-5386 is dyadic, since every compact metrizable space is a continuous image of the Cantor
  set.

None of these uses a set-theoretic hypothesis beyond ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.CuratedHewittGroupKinoshita

/-- TBE-OP-11108. The Hewitt condensation of the ultrafilters on `ℕ` is regular, strongly
connected and contains `β ℕ`. -/
theorem curated100Frontier11108 : Curated100Frontier11108 :=
  ⟨HewittBaseCondensation (Ultrafilter ℕ), inferInstance,
    ⟨⟨_, HewittBaseCondensation.isClosedEmbedding_base.isEmbedding⟩⟩,
    HewittBaseCondensation.regularSpace, inferInstance⟩

/-- TBE-OP-10910. The countable ultrafilter group is an anticompact topological group that is
not a P-space. -/
theorem curated100Frontier10910 : Curated100Frontier10910 := by
  have hL : HereditarilyLindelofSpace CountableUltrafilterGroup :=
    hereditarilyLindelofSpace_of_countable
  have anti : AnticompactSpace CountableUltrafilterGroup :=
    SatN.anticompactSpace_of_hereditarilyLindelofSpace
      CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
  have notP : ¬ PSpace CountableUltrafilterGroup := fun hP ↦ by
    have := CountableUltrafilterGroup.t2Space
    have := hP
    exact CountableUltrafilterGroup.not_discreteTopology PSpace.discreteTopology_of_countable
  exact ⟨CountableUltrafilterGroup, inferInstance,
    CountableUltrafilterGroup.admitsTopologicalGroupStructure, anti, notP⟩

/-- TBE-OP-11110. A contractible compact metric continuum without the fixed-point property is
dyadic. -/
theorem curated100Frontier11110 : Curated100Frontier11110 := by
  obtain ⟨X, t, hc, hcm, hcon, hnf, _⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5386.solution
  have := hc
  have := hcm
  exact ⟨X, t, hcon, CompactHausdorff.compact_metrizable_dyadic, hnf⟩

end TopologyByExample.OpenProblems.Solutions.CuratedHewittGroupKinoshita

end
end _Consolidated_015

-- Source: TbeOp11109.lean
section _Consolidated_016

/-!
# A contractible Corson compact space without the fixed-point property (TBE-OP-11109)

The solution of TBE-OP-5386 gives a compact, contractible, separable, completely metrizable space
(Kinoshita's continuum) failing the fixed-point property. Every compact metrizable separable space
is Eberlein compact, hence Corson compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11109

/-- TBE-OP-11109 has a positive answer: Kinoshita's continuum is contractible and Corson compact
and fails the fixed-point property. -/
theorem curated100Frontier11109 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11109 := by
  obtain ⟨X, _, hc, hm, hcon, hfp, hsep⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5386.solution
  let := TopologicalSpace.upgradeIsCompletelyMetrizable X
  exact ⟨X, inferInstance, hcon, CompactHausdorff.eberleinCompact_corsonCompact
    (h := CompactHausdorff.compact_metrizable_eberleinCompact), hfp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11109

end
end _Consolidated_016

-- Source: TbeOp5103.lean
section _Consolidated_017

/-!
# TBE-OP-5103: a non-Hausdorff space without open orbits, fixed points or abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x090NotAbelianHomeomorphismGroupAndNotOpenOrbitH537D2E`.
The witness is `ℕ × Prop`, a countable sum of Sierpiński spaces. It is $T_0$ and not Hausdorff
(the Sierpiński factor is not $T_1$), it does not have open orbits (`TbeOp5590.disproved`), and
by library theorems an abelian homeomorphism group, or the homeomorphism fixed-point property, of
the product would pass to the discrete factor `ℕ`, where both fail (a discrete space with abelian
homeomorphism group is finite; one with the fixed-point property has at most one point).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5103

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5103 holds, witnessed by `ℕ × Prop`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x090NotAbelianHomeomorphismGroupAndNotOpenOrbitH537D2E := by
  refine ⟨ℕ × Prop, inferInstance, fun _ ↦ ?_, fun _ ↦ ?_, TbeOp5590.disproved, inferInstance,
    fun h ↦ ?_⟩
  · have : AbelianHomeomorphismGroup ℕ := (HomeoGroups.prod_abelian_reflects (X := ℕ) (Y := Prop)).1
    have : Finite ℕ := HomeoGroups.discrete_abelianHomeo_finite
    exact not_finite ℕ
  · have : HomeomorphismFixedPointProperty ℕ :=
      (HomeoGroups.prod_hfpp_reflects (X := ℕ) (Y := Prop)).1
    have : Subsingleton ℕ := HomeoGroups.discrete_hfpp_subsingleton
    exact zero_ne_one (Subsingleton.elim (0 : ℕ) 1)
  · exact Sierpinski.not_t1Space (t2Space_prod_iff.1 h).2.t1Space

end TopologyByExample.OpenProblems.Solutions.TbeOp5103

end
end _Consolidated_017

-- Source: TbeOp5665.lean
section _Consolidated_018

/-!
# Local homogeneity of Misra's E₀

A strongly locally homogeneous space has open homeomorphism orbits. In a scattered space
this makes every point isolated. Misra's E₀ is scattered and fails the Urysohn separation
axiom, whereas a discrete space satisfies it.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5665

/-- Misra's E₀ is not strongly locally homogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchMisraE0HasStronglyLocallyHomogeneous := by
  intro h
  let _ : StronglyLocallyHomogeneousSpace MisraE0 := h
  let _ : OpenOrbitsSpace MisraE0 := HomeoGroups.slh_openOrbits
  let _ : DiscreteTopology MisraE0 := TbeOp5591.discrete_of_scattered_open_orbits
  exact MisraE0.not_t25Space inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5665

end
end _Consolidated_018

-- Source: TbeOp5633.lean
section _Consolidated_019

/-!
# Discontinuous compact - open inversion on the infinite cage

In the band between heights `2` and `3`, every cage point lies on one of the vertical teeth
or on the axis. A tooth at `1 / (n + 1)` is locally isolated from all other vertical lines.
Take an increasing homeomorphism which changes height only on this tooth, between a lower
endpoint tending up to `5 / 2` and the fixed upper endpoint `11 / 4`. Send the point of height
`21 / 8` down to `5 / 2` and fix the other teeth.

Suppose a sequence of moved points, one on each of a subsequence of teeth, converges in the
cage. Its limit lies on the axis, between `5 / 2` and `11 / 4`. The only such cage point is the
upper endpoint of the first axis segment, at height `5 / 2`. Eventually the input heights are
below `21 / 8`. Their images are then squeezed between the moving lower endpoints and `5 / 2`, so
they have the same limit. Compactness now gives compact - open convergence of the maps to the
identity. The inverses take points of the convergent sequence at height `5 / 2` back up to
`21 / 8` and hence fail one fixed compact - open test.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5633

open _root_.TopologyByExample.InfiniteCage

private abbrev X := InfiniteCage
private abbrev R3 := ℝ × ℝ × ℝ
private noncomputable def a (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
private abbrev topY : ℝ := 5 / 2
private abbrev farY : ℝ := 21 / 8
private abbrev hi : ℝ := 11 / 4
private noncomputable def lo (n : ℕ) := topY - a n / 4
private theorem a_pos (n : ℕ) : 0 < a n := by dsimp [a]; positivity
private theorem a_small (n : ℕ) : a n ≤ 1 := by
  dsimp [a]
  apply (div_le_iff₀ n.cast_add_one_pos).2
  linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
private theorem lim_a : Tendsto a atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
private theorem lim_lo : Tendsto lo atTop (𝓝 topY) := by
  change Tendsto (fun n ↦ topY - a n / 4) atTop _
  simpa using ((tendsto_const_nhds (x := topY)).sub (lim_a.div_const 4))
private theorem lo_between (n : ℕ) : 2 < lo n ∧ lo n < topY := by
  dsimp [lo, topY]; constructor <;> linarith [a_small n, a_pos n]
private noncomputable def up (n : ℕ) : ℝ ≃o ℝ :=
  (TbeOp5645.exists_supported_interval_move (L := lo n) (y := topY) (x := farY) (R := hi)
    (lo_between n).2 (by norm_num) (by norm_num)).choose
private theorem up_spec (n : ℕ) : up n topY = farY ∧ (∀ t ≤ lo n, up n t = t) ∧
    (∀ t ≥ hi, up n t = t) := (TbeOp5645.exists_supported_interval_move (L := lo n) (y := topY)
    (x := farY) (R := hi) (lo_between n).2 (by norm_num) (by norm_num)).choose_spec
private theorem down_spec (n : ℕ) : (up n).symm farY = topY ∧
    (∀ t ≤ lo n, (up n).symm t = t) ∧ (∀ t ≥ hi, (up n).symm t = t) :=
  ⟨(up n).symm_apply_eq.2 (up_spec n).1.symm, fun t ht ↦ (up n).symm_apply_eq.2
    ((up_spec n).2.1 t ht).symm, fun t ht ↦ (up n).symm_apply_eq.2 ((up_spec n).2.2 t ht).symm⟩
private abbrev coord (p : X) : ℝ := p.val.1
private abbrev height (p : X) : ℝ := p.val.2.1
private abbrev last (p : X) : ℝ := p.val.2.2
private theorem cont_coord : Continuous coord := continuous_fst.comp continuous_subtypeVal
private theorem cont_y : Continuous height :=
  (continuous_fst.comp continuous_snd).comp continuous_subtypeVal
private theorem cont_z : Continuous last :=
  (continuous_snd.comp continuous_snd).comp continuous_subtypeVal

private theorem vertical {p : X} (hl : 2 < height p) (hr : height p < 3) :
    (coord p = 0 ∨ coord p ∈ KTopology.kSet) ∧ last p = 0 := by
  obtain ⟨k, h⟩ := mem_iUnion.1 p.property
  rcases h with (h | h) | h
  · obtain ⟨e, _, _, ez⟩ := mem_segA.1 h
    exact ⟨Or.inr ⟨k, by simpa [one_div] using e.symm⟩, ez⟩
  · obtain ⟨e, _, _, ez⟩ := mem_segB.1 h
    exact ⟨Or.inl e, ez⟩
  · have he := (mem_arcC.1 h).2.2.1
    change height p = _ at he
    cases k with
    | zero => norm_num at he; linarith
    | succ k => push_cast at he; linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]

private theorem locally_same {p : X} (n : ℕ) (he : coord p = a n) (hl : 2 < height p)
    (hr : height p < 3) : ∀ᶠ q in 𝓝 p, coord q = a n := by
  have ht : Tendsto coord (𝓝 p) (𝓝 (a n)) := he ▸ cont_coord.continuousAt (x := p)
  have hm : a n ∈ KTopology.kSet := ⟨n, by simp [a, one_div]⟩
  filter_upwards [ht (Ioi_mem_nhds (a_pos n)), ht (KTopology.eventually_mem_kSet_imp_eq hm),
    cont_y.continuousAt (x := p) (Ioo_mem_nhds hl hr)] with q hp hq hy
  rcases (vertical hy.1 hy.2).1 with hx | hx
  · exact (hp.ne' hx).elim
  · exact hq hx

private noncomputable def yMap (n : ℕ) (e : ℝ ≃o ℝ) (p : X) :=
  if coord p = a n then e (height p) else height p
private theorem y_cont (n : ℕ) (e : ℝ ≃o ℝ) (hL : ∀ t ≤ lo n, e t = t) (hR : ∀ t ≥ hi, e t = t) :
    Continuous (yMap n e) := by
  apply continuous_iff_continuousAt.2
  intro p
  by_cases he : coord p = a n
  · by_cases hs : height p ∈ Ioo (2 : ℝ) 3
    · apply (e.toHomeomorph.continuous.comp cont_y).continuousAt.congr
      filter_upwards [locally_same n he hs.1 hs.2] with q hq
      simp [yMap, hq]
    · have hh : height p ∉ Icc (lo n) hi := fun h ↦
        hs ⟨(lo_between n).1.trans_le h.1, h.2.trans_lt (by norm_num)⟩
      apply cont_y.continuousAt.congr
      filter_upwards [cont_y.continuousAt (x := p) (isClosed_Icc.isOpen_compl.mem_nhds hh)]
        with q hq
      have e' : e (height q) = height q := by
        rcases not_and_or.1 hq with h | h
        · exact hL _ (le_of_not_ge h)
        · exact hR _ (le_of_not_ge h)
      simp [yMap, e']
  · apply cont_y.continuousAt.congr
    filter_upwards [cont_coord.continuousAt (x := p) (isOpen_compl_singleton.mem_nhds he)] with q hq
    simp [yMap, show coord q ≠ a n from hq]

private theorem lift_mem (n : ℕ) (e : ℝ ≃o ℝ) (hL : ∀ t ≤ lo n, e t = t) (hR : ∀ t ≥ hi, e t = t)
    (p : X) : (coord p, yMap n e p, last p) ∈ cage := by
  by_cases hf : yMap n e p = height p
  · rw [hf]; exact p.property
  have hxy : coord p = a n ∧ lo n < height p ∧ height p < hi := by
    by_cases he : coord p = a n
    · refine ⟨he, lt_of_not_ge (fun h ↦ hf ?_), lt_of_not_ge (fun h ↦ hf ?_)⟩
      · simp [yMap, he, hL _ h]
      · simp [yMap, he, hR _ h]
    · exact (hf (by simp [yMap, he])).elim
  have hml : lo n < e (height p) := by simpa [hL _ le_rfl] using e.strictMono hxy.2.1
  have hmr : e (height p) < hi := by simpa [hR _ le_rfl] using e.strictMono hxy.2.2
  refine mem_iUnion.2 ⟨n, Or.inl (Or.inl (mem_segA.2 ?_))⟩
  rw [show yMap n e p = e (height p) by simp [yMap, hxy.1]]
  exact ⟨hxy.1, by linarith [(lo_between n).1], by
    dsimp [hi] at hmr
    linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)],
    (vertical ((lo_between n).1.trans hxy.2.1) (hxy.2.2.trans (by norm_num))).2⟩

private noncomputable def lift (n : ℕ) : X ≃ₜ X where
  toFun p := ⟨_, lift_mem n (up n).symm (down_spec n).2.1 (down_spec n).2.2 p⟩
  invFun p := ⟨_, lift_mem n (up n) (up_spec n).2.1 (up_spec n).2.2 p⟩
  left_inv p := by
    apply Subtype.ext
    refine Prod.ext rfl (Prod.ext ?_ rfl)
    by_cases h : coord p = a n <;> simp [yMap, h, height]
  right_inv p := by
    apply Subtype.ext
    refine Prod.ext rfl (Prod.ext ?_ rfl)
    by_cases h : coord p = a n <;> simp [yMap, h, height]
  continuous_toFun :=
    (cont_coord.prodMk
      ((y_cont n _ (down_spec n).2.1 (down_spec n).2.2).prodMk cont_z)).subtype_mk _
  continuous_invFun :=
    (cont_coord.prodMk ((y_cont n _ (up_spec n).2.1 (up_spec n).2.2).prodMk cont_z)).subtype_mk _

private theorem moved {p : X} {n : ℕ} (hne : lift n p ≠ p) :
    coord p = a n ∧ lo n < height p ∧ height p < hi ∧ last p = 0 := by
  have hf : yMap n (up n).symm p ≠ height p := fun he ↦
    hne (Subtype.ext (Prod.ext rfl (Prod.ext he rfl)))
  by_cases he : coord p = a n
  · have hl : lo n < height p := lt_of_not_ge fun h ↦ hf (by simp [yMap, he,(down_spec n).2.1 _ h])
    have hr : height p < hi := lt_of_not_ge fun h ↦ hf (by simp [yMap, he,(down_spec n).2.2 _ h])
    exact ⟨he, hl, hr,(vertical ((lo_between n).1.trans hl) (hr.trans (by norm_num))).2⟩
  · exact (hf (by simp [yMap, he])).elim

private theorem moved_converges {p : X} {k : ℕ → ℕ} {z : ℕ → X} (hk : Tendsto k atTop atTop)
    (hz : Tendsto z atTop (𝓝 p)) (hne : ∀ i, lift (k i) (z i) ≠ z i) :
    Tendsto (fun i ↦ lift (k i) (z i)) atTop (𝓝 p) := by
  have spec (i : ℕ) := moved (hne i)
  have hcx : Tendsto (coord ∘ z) atTop (𝓝 0) := (lim_a.comp hk).congr fun i ↦ (spec i).1.symm
  have hcz : Tendsto (last ∘ z) atTop (𝓝 0) := tendsto_const_nhds.congr fun i ↦ (spec i).2.2.2.symm
  have hp₁ := tendsto_nhds_unique (cont_coord.continuousAt.tendsto.comp hz) hcx
  have hp₃ := tendsto_nhds_unique (cont_z.continuousAt.tendsto.comp hz) hcz
  have hy := cont_y.continuousAt.tendsto.comp hz
  have hlo : topY ≤ height p := le_of_tendsto_of_tendsto (lim_lo.comp hk) hy
    (Eventually.of_forall fun i ↦ (spec i).2.1.le)
  have hhi : height p ≤ hi := le_of_tendsto hy (Eventually.of_forall fun i ↦ (spec i).2.2.1.le)
  have haxis : ((0, height p, 0) : R3) ∈ cage := by
    have heq : (p : R3) = (0, height p, 0) := Prod.ext hp₁ (Prod.ext rfl hp₃)
    exact heq ▸ p.property
  have hp₂ : height p = topY := le_antisymm (le_of_not_gt fun h ↦
    (not_mem_cage h (hhi.trans_lt (by norm_num))) haxis) hlo
  have he (i : ℕ) : height (lift (k i) (z i)) = (up (k i)).symm (height (z i)) := by
    change yMap _ _ _ = _
    simp [yMap,(spec i).1]
  have low (i : ℕ) : lo (k i) ≤ height (lift (k i) (z i)) := by
    rw [he]
    simpa only [(down_spec (k i)).2.1 _ le_rfl] using (up (k i)).symm.monotone (spec i).2.1.le
  have high : ∀ᶠ i in atTop, height (lift (k i) (z i)) ≤ topY := by
    filter_upwards [hy (Iio_mem_nhds (by rw [hp₂]; norm_num : height p < farY))] with i hi'
    rw [he]
    exact ((up (k i)).symm.monotone (show height (z i) ≤ farY from le_of_lt hi')).trans_eq
      (down_spec (k i)).1
  have lim : Tendsto (fun i ↦ height (lift (k i) (z i))) atTop (𝓝 topY) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le' (lim_lo.comp hk) tendsto_const_nhds
      (Eventually.of_forall low) high
  apply tendsto_subtype_rng.2
  change Tendsto (fun i ↦ (coord (z i), height (lift (k i) (z i)), last (z i))) atTop
    (𝓝 (coord p, height p, last p))
  rw [hp₁, hp₂, hp₃]
  exact hcx.prodMk_nhds (lim.prodMk_nhds hcz)

private theorem forward {K U : Set X} (hK : IsCompact K) (hU : IsOpen U) (sub : K ⊆ U) :
    ∀ᶠ n in atTop, MapsTo (lift n) K U := by
  by_contra hf
  have freq : ∃ᶠ n in atTop, ¬ MapsTo (lift n) K U := not_eventually.1 hf
  obtain ⟨k, hk, fail⟩ := exists_seq_forall_of_frequently freq
  have bad (i) : ∃ x ∈ K, lift (k i) x ∉ U := by
    by_contra! h
    exact fail i (fun _ hx ↦ h _ hx)
  choose z hz hbad using bad
  obtain ⟨p, hp, φ, hφ, ht⟩ := hK.tendsto_subseq hz
  have he := moved_converges (hk.comp hφ.tendsto_atTop) ht
    (fun i h ↦ hbad (φ i) (h ▸ sub (hz (φ i))))
  have ev : ∀ᶠ i in atTop, lift (k (φ i)) (z (φ i)) ∈ U := he (hU.mem_nhds (sub hp))
  obtain ⟨i, he'⟩ := ev.exists
  exact hbad (φ i) he'

private noncomputable def point (n : ℕ) : X := by
  refine ⟨(a n, topY, 0), mem_iUnion.2 ⟨n, Or.inl (Or.inl (mem_segA.2 ⟨rfl, ?_, ?_, rfl⟩))⟩⟩
  · norm_num
  · dsimp [topY]
    linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
private theorem tends_point : Tendsto point atTop (𝓝 corner) :=
  tendsto_subtype_rng.2 (lim_a.prodMk_nhds tendsto_const_nhds)

/-- Equip the homeomorphisms of the infinite cage with the compact - open topology. -/
local instance compactOpenTopology : TopologicalSpace (InfiniteCage ≃ₜ InfiniteCage) :=
  compactOpenHomeoTopology InfiniteCage

/-- Compact - open inversion on the infinite cage is discontinuous at the identity. -/
theorem not_continuousAt_symm :
    ¬ ContinuousAt (fun f : InfiniteCage ≃ₜ InfiniteCage ↦ f.symm)
      (Homeomorph.refl InfiniteCage) := by
  intro hinv
  have hind : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  have hl : Tendsto lift atTop (𝓝 (Homeomorph.refl X)) := by
    apply hind.tendsto_nhds_iff.2
    exact ContinuousMap.tendsto_nhds_compactOpen.2 fun _ hK _ hU hKU ↦ forward hK hU hKU
  have hsymm := hinv.tendsto.comp hl
  have htests := ContinuousMap.tendsto_nhds_compactOpen.1 (hind.tendsto_nhds_iff.1 hsymm)
  let U := height ⁻¹' Iio farY
  have he := htests _ tends_point.isCompact_insert_range U (isOpen_Iio.preimage cont_y)
    (fun x hx ↦ by
    rcases hx with rfl | ⟨n, rfl⟩ <;> exact (by norm_num : topY < farY))
  obtain ⟨n, hn⟩ := he.exists
  have bad := hn (x := point n) (mem_insert_of_mem _ (mem_range_self n))
  change yMap n (up n) (point n) < farY at bad
  simp [yMap, point, (up_spec n).1] at bad

/-- The infinite cage does not have a compact - open topological homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchInfiniteCageHasCompactOpenHomeoGroup :=
  fun h ↦ not_continuousAt_symm (CompactOpenHomeoGroup.continuous_symm (self := h)).continuousAt

end TopologyByExample.OpenProblems.Solutions.TbeOp5633

end
end _Consolidated_019

-- Source: CocompactOrders.lean
section _Consolidated_020

/-!
# The cocompact topology on the long line and the first uncountable ordinal

On an ω-bounded Hausdorff space, the cocompact topology does not change
convergent sequences. Thus if the original space is first countable, every
self-map continuous in the coarser topology was continuous originally.
Moreover, every originally closed subset becomes compact. In a noncompact
locally compact ordered example the closed tails witness failure of
well-filteredness.

The long line gives a homogeneous example with the fixed point property.
The ordinal space gives a totally path disconnected example.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CocompactOrders

open FrontierMined

private def Co (A : Type) := A

variable {A : Type} [TopologicalSpace A] [T2Space A]

private def e : A ≃ Co A := Equiv.refl _

private instance : TopologicalSpace (Co A) where
  IsOpen U := U.Nonempty → IsCompact (e ⁻¹' Uᶜ)
  isOpen_univ := by simp
  isOpen_inter U V hu hv h := by
    rw [compl_inter,preimage_union]
    exact (hu (h.mono inter_subset_left)).union (hv (h.mono inter_subset_right))
  isOpen_sUnion F hF h := by
    obtain ⟨x,U,hu,hx⟩ := h
    refine (hF U hu ⟨x,hx⟩).of_isClosed_subset ?_
      (preimage_mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))
    rw [sUnion_eq_biUnion,compl_iUnion₂,preimage_iInter₂]
    apply isClosed_biInter
    intro V hv
    rcases V.eq_empty_or_nonempty with rfl|hn
    · simp
    exact (hF V hv hn).isClosed

private theorem co_open {K : Set A} (hk : IsCompact K) : IsOpen (e '' K)ᶜ := by
  intro _
  simpa only [compl_compl,preimage_image_eq _ e.injective] using hk

private instance : T1Space (Co A) := by
  constructor
  intro x
  obtain ⟨y,rfl⟩ := e.surjective x
  exact isOpen_compl_iff.mp (by simpa using (co_open (isCompact_singleton (x := y))))

private theorem cont : Continuous (e : A → Co A) := by
  apply continuous_def.mpr
  intro U hu
  rcases U.eq_empty_or_nonempty with rfl|hn
  · simp
  rw [← isClosed_compl_iff,← preimage_compl]
  exact (hu hn).isClosed

private theorem compact {S : Set A} (hs : IsClosed S) : IsCompact (e '' S) := by
  classical
  rcases S.eq_empty_or_nonempty with rfl|⟨x,hx⟩
  · simp
  apply isCompact_of_finite_subcover
  intro ι U ho hU
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hU (mem_image_of_mem e hx))
  have hk := ((ho i ⟨_,hi⟩).inter_right hs).image cont
  obtain ⟨s,hs⟩ := hk.elim_finite_subcover U ho ((image_mono inter_subset_right).trans hU)
  refine ⟨insert i s,?_⟩
  rintro _ ⟨y,hy,rfl⟩
  by_cases h : e y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,h⟩
  obtain ⟨j,hj,hj'⟩ := mem_iUnion₂.mp (hs ⟨y,⟨h,hy⟩,rfl⟩)
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hj'⟩

private theorem obstruction [LinearOrder A] [OrderTopology A] [NoMaxOrder A] [Nonempty A]
    {Y : Type} [TopologicalSpace Y] [T1Space Y]
    {i : Co A → Y} (hi : Function.Injective i) (hc : Continuous i) :
    ¬WellFilteredSpace Y := by
  intro h
  let T (x : A) := i '' (e '' Ici x)
  have hd : DirectedOn (· ⊇ ·) (range T) := by
    rintro _ ⟨x,rfl⟩ _ ⟨y,rfl⟩
    exact ⟨_,mem_range_self (max x y),
      image_mono (image_mono (Ici_subset_Ici.mpr (le_max_left _ _))),
      image_mono (image_mono (Ici_subset_Ici.mpr (le_max_right _ _)))⟩
  have hk : ∀ S ∈ range T, IsCompact S ∧ IsSaturated S := by
    rintro _ ⟨a,rfl⟩
    exact ⟨(compact isClosed_Ici).image hc,SmythPowerdomain.isSaturated_of_t1Space _⟩
  have he : ⋂₀ range T ⊆ (∅ : Set Y) := by
    intro y hy
    obtain ⟨a⟩ := (inferInstance : Nonempty A)
    obtain ⟨_,⟨x,_,rfl⟩,rfl⟩ := hy _ (mem_range_self a)
    obtain ⟨b,hb⟩ := exists_gt x
    exact hb.not_ge (e.injective.mem_set_image.mp
      (hi.mem_set_image.mp (hy _ (mem_range_self b))))
  obtain ⟨_,⟨x,rfl⟩,hempty⟩ := h.exists_subset_of_sInter_subset (range T)
    (range_nonempty _) hd hk ∅ isOpen_empty he
  exact hempty (mem_image_of_mem i (mem_image_of_mem e (self_mem_Ici (a := x))))

private def Bounded (A : Type) [TopologicalSpace A] : Prop :=
  ∀ S : Set A, S.Countable → IsCompact (closure S)

private theorem restore {ι : Type} {l : Filter ι} {u : ι → Co A} {x : Co A}
    (hk : IsCompact (closure (range (e.symm ∘ u))))
    (h : Tendsto u l (𝓝 x)) : Tendsto (e.symm ∘ u) l (𝓝 (e.symm x)) := by
  apply tendsto_nhds.mpr
  intro U hu hx
  let K := closure (range (e.symm ∘ u))
  have ho := co_open (hk.inter_right hu.isClosed_compl)
  have hmem : x ∈ (e '' (K ∩ Uᶜ))ᶜ := by
    rintro ⟨y,⟨_,hy⟩,rfl⟩
    exact hy (by simpa only [Equiv.symm_apply_apply] using hx)
  filter_upwards [h.eventually (ho.mem_nhds hmem)] with n hn
  by_contra h'
  exact hn ⟨_,⟨subset_closure (mem_range_self n),h'⟩,e.apply_symm_apply (u n)⟩

private theorem original (hb : Bounded A) {u : ℕ → Co A} {x : Co A}
    (h : Tendsto u atTop (𝓝 x)) : Tendsto (e.symm ∘ u) atTop (𝓝 (e.symm x)) :=
  restore (hb _ (countable_range _)) h

private theorem us (hb : Bounded A) : UniqueSequentialLimitsSpace (Co A) :=
  ⟨fun h k ↦ e.symm.injective (tendsto_nhds_unique (original hb h) (original hb k))⟩

private theorem recover (hb : Bounded A) {Y : Type} [TopologicalSpace Y] [SequentialSpace Y]
    {f : Y → Co A} (hf : Continuous f) : Continuous (e.symm ∘ f) :=
  continuous_iff_seqContinuous.mpr fun _ _ hu ↦ original hb ((hf.tendsto _).comp hu)

private theorem move {f : A → A} (hf : IsClosedEmbedding f) :
    Continuous (e ∘ f ∘ e.symm : Co A → Co A) := by
  apply continuous_def.mpr
  intro U hu h
  have hn : U.Nonempty := ⟨_,h.choose_spec⟩
  exact hf.isCompact_preimage (hu hn)

private abbrev L := Co LongLine

private theorem bounded_line : Bounded LongLine := by
  intro S hs
  obtain ⟨⟨b,hb⟩,⟨a,ha⟩⟩ := LongLine.bddAbove_bddBelow_of_countable hs
  exact isCompact_Icc.of_isClosed_subset isClosed_closure
    (closure_minimal (show S ⊆ Icc a b from fun x hx ↦ ⟨ha hx,hb hx⟩) isClosed_Icc)

private instance : UniqueSequentialLimitsSpace L := us bounded_line

private theorem bad : ¬WellFilteredSpace L :=
  obstruction (i := id) Function.injective_id continuous_id

private instance : HomogeneousSpace L := by
  constructor
  intro x y
  obtain ⟨x',hx'⟩ := exists_gt (e.symm x : LongLine)
  obtain ⟨y',hy'⟩ := exists_gt (e.symm y : LongLine)
  obtain ⟨f,hf,-⟩ := TbeOp5650.exists_homeomorph_pair hx' hy'
  let g : L ≃ L := (e.symm.trans f.toEquiv).trans e
  exact ⟨⟨g,move f.isClosedEmbedding,move f.symm.isClosedEmbedding⟩,
    (congrArg e hf).trans (e.apply_symm_apply y)⟩

private instance : FixedPointProperty L := by
  constructor
  intro f hf
  obtain ⟨x,hx⟩ := LongLine.fixedPointProperty.out _ (recover bounded_line (hf.comp cont))
  exact ⟨e x,e.symm.injective (hx.trans (e.symm_apply_apply x).symm)⟩

private instance : InjectivelyPathConnectedSpace L := by
  constructor
  intro x y h
  obtain ⟨p,hp⟩ := (injectivelyPathConnectedSpace_of_t2_pathPreconnected (X
      := LongLine)).exists_injective_path
    _ _ (e.symm.injective.ne h)
  exact ⟨(p.map cont).cast (e.apply_symm_apply x).symm (e.apply_symm_apply y).symm,
    e.injective.comp hp⟩

private theorem card : Cardinal.mk L = Cardinal.continuum := LongSpaceCardinalities.longLine

private theorem no_beta : ¬ContainsBetaNat L := by
  rintro ⟨f,hf⟩
  have h := Cardinal.mk_le_of_injective hf.injective
  rw [card,Cardinal.mk_ultrafilter_of_infinite,Cardinal.mk_nat,Cardinal.two_power_aleph0] at h
  exact (Cardinal.cantor _).not_ge h


private abbrev W := Co OmegaOne

private instance : UniqueSequentialLimitsSpace W := us OmegaOne.omegaBounded

private theorem bad_w : ¬WellFilteredSpace W :=
  obstruction (i := id) Function.injective_id continuous_id

private instance : TotallyPathDisconnectedSpace W := by
  have := OmegaOne.scatteredSpace
  refine ⟨fun x y ⟨p⟩ ↦ e.symm.injective ?_⟩
  have h := (isPreconnected_range (recover OmegaOne.omegaBounded p.continuous)).subsingleton
  simpa using h (mem_range_self 0) (mem_range_self 1)

private theorem escape (x : W) : Tendsto (e : OmegaOne → W) atTop (𝓝 x) := by
  apply tendsto_nhds.mpr
  intro U hu hx
  obtain ⟨b,hb⟩ := (hu ⟨x,hx⟩).bddAbove
  filter_upwards [eventually_gt_atTop b] with n hn
  exact by_contra fun h ↦ hn.not_ge (hb h)

private instance : RadialSpace W := by
  apply RadialSpace.of_net
  intro S x hx
  by_cases h : BddAbove (e ⁻¹' S)
  · obtain ⟨b,hb⟩ := h
    have h' : e.symm x ∈ closure (e ⁻¹' S : Set OmegaOne) := by
      by_contra h'
      have hk := (OmegaOne.isCompact_Iic b).of_isClosed_subset isClosed_closure
        (closure_minimal (show e ⁻¹' S ⊆ Iic b from fun _ hy ↦ hb hy) isClosed_Iic)
      have ho := co_open hk
      have hn : x ∈ (e '' closure (e ⁻¹' S))ᶜ := by
        rintro ⟨a,ha,rfl⟩
        exact h' (by simpa using ha)
      obtain ⟨y,hy,hs⟩ := mem_closure_iff.mp hx _ ho hn
      exact hy ⟨e.symm y,subset_closure (by simpa),e.apply_symm_apply y⟩
    obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp h'
    refine ⟨ℕ,inferInstance,inferInstance,inferInstance,e ∘ u,hu,?_⟩
    simpa only [Equiv.apply_symm_apply] using (cont.tendsto _).comp ht
  have h' (a : OmegaOne) : ∃ b : OmegaOne, b ∈ e ⁻¹' S ∧ a < b := by
    by_contra! hn
    exact h ⟨a,fun _ hy ↦ hn _ hy⟩
  choose g hg hgt using h'
  exact ⟨OmegaOne,inferInstance,inferInstance,inferInstance,e ∘ g,hg,
    (escape x).comp (tendsto_atTop_mono (fun n ↦ (hgt n).le) tendsto_id)⟩

private instance : FixedPointProperty W := by
  constructor
  intro f hf
  let g : OmegaOne → OmegaOne := e.symm ∘ f ∘ e
  have hg : Continuous g := recover OmegaOne.omegaBounded (hf.comp cont)
  suffices ∃ x, g x = x by
    obtain ⟨x,hx⟩ := this
    exact ⟨e x,e.symm.injective (hx.trans (e.symm_apply_apply x).symm)⟩
  by_cases h : BddAbove (range g)
  · obtain ⟨b,hb⟩ := h
    have hk : IsCompact (closure (range g)) :=
      (OmegaOne.isCompact_Iic b).of_isClosed_subset isClosed_closure
        (closure_minimal (fun _ hy ↦ hb hy) isClosed_Iic)
    have ht (a) : Tendsto g atTop (𝓝 (g a)) :=
      restore (u := f ∘ e) hk ((hf.tendsto _).comp (escape (e a)))
    exact ⟨g ⊥,tendsto_nhds_unique (ht _) (ht ⊥)⟩
  have aux (a : OmegaOne) : ∃ b, a < b ∧ g a ≤ b ∧ a ≤ g b := by
    let m := max a (g a)
    obtain ⟨c,hc⟩ := ((OmegaOne.isCompact_Iic m).image hg).bddAbove
    by_contra! hn
    refine h ⟨max a c,?_⟩
    rintro _ ⟨b,rfl⟩
    rcases le_or_gt b m with hb|hb
    · exact le_max_of_le_right (hc (mem_image_of_mem g hb))
    exact le_max_of_le_left (hn b ((le_max_left _ _).trans_lt hb)
      ((le_max_right _ _).trans hb.le)).le
  choose step hs h₁ h₂ using aux
  let u (n : ℕ) := step^[n] ⊥
  have he (n) : u (n+1) = step (u n) := Function.iterate_succ_apply' _ _ _
  have hm : Monotone u := monotone_nat_of_le_succ fun n ↦ by rw [he]; exact (hs _).le
  have ht := tendsto_atTop_ciSup hm (OmegaOne.bddAbove_of_countable (countable_range u))
  have ht' := ht.comp (tendsto_add_atTop_nat 1)
  refine ⟨_,le_antisymm (le_of_tendsto_of_tendsto' ((hg.tendsto _).comp ht) ht'
    (fun n ↦ ?_)) (le_of_tendsto_of_tendsto' ht ((hg.tendsto _).comp ht') (fun n ↦ ?_))⟩
  · change g (u n) ≤ u (n+1)
    rw [he]; exact h₁ _
  · change u n ≤ g (u (n+1))
    rw [he]; exact h₂ _


private instance : SimplyConnectedSpace L := by
  have : Nonempty L := inferInstanceAs (Nonempty LongLine)
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨inferInstance,PathPreconnectedSpace.joined⟩,fun x p ↦ ?_⟩
  have hp := recover bounded_line p.continuous
  obtain ⟨a,ha⟩ := (isCompact_range hp).bddBelow
  obtain ⟨b,hb⟩ := (isCompact_range hp).bddAbove
  obtain ⟨c,hc⟩ := exists_gt b
  have hsub (t) : e.symm (p t) ∈ Icc a c :=
    ⟨ha (mem_range_self t),(hb (mem_range_self t)).trans hc.le⟩
  obtain ⟨g⟩ := LongLine.nonempty_homeomorph_Icc
    (lt_of_le_of_lt ((ha (mem_range_self 0)).trans (hb (mem_range_self 0))) hc)
  have : ContractibleSpace (Icc a c) :=
    g.contractibleSpace_iff.mpr ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0,by simp⟩)
  let y : Icc a c := ⟨e.symm x,by simpa using hsub 0⟩
  let q : Path y y := {
    toFun := fun t ↦ ⟨e.symm (p t),hsub t⟩
    continuous_toFun := hp.subtype_mk hsub
    source' := Subtype.ext (congrArg e.symm p.source)
    target' := Subtype.ext (congrArg e.symm p.target) }
  let m : C(Icc a c,L) := ⟨e ∘ Subtype.val,cont.comp continuous_subtypeVal⟩
  exact (SimplyConnectedSpace.paths_homotopic q (Path.refl y)).map m

/-- TBE-OP-8130. Cardinality excludes βℕ. -/
public theorem op8130 : Curated100Frontier8130 :=
  ⟨L,inferInstance,inferInstance,no_beta,bad⟩

/-- TBE-OP-9098. The cocompact long line has cardinality continuum. -/
public theorem op9098 : Curated100Frontier9098 :=
  ⟨L,inferInstance,card,inferInstance,bad⟩

/-- TBE-OP-9571. Every loop lifts to an ordinary compact interval. -/
public theorem op9571 : Curated100Frontier9571 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10098. Ordinary homeomorphisms preserve the cocompact topology. -/
public theorem op10098 : Curated100Frontier10098 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10110. Ordinary paths remain continuous. -/
public theorem op10110 : Curated100Frontier10110 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10424. Ordinary injective paths remain continuous. -/
public theorem op10424 : Curated100Frontier10424 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10481. Homogeneity and the fixed point property hold together. -/
public theorem op10481 : Curated100Frontier10481 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10490. Unbounded subsets of ω₁ converge along the ordinal order. -/
public theorem op10490 : Curated100Frontier10490 :=
  ⟨W,inferInstance,inferInstance,inferInstance,bad_w⟩

/-- TBE-OP-10586. The cocompact long line is T₁ with the fixed point property. -/
public theorem op10586 : Curated100Frontier10586 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10672. Unique sequential limits and the fixed point property hold together. -/
public theorem op10672 : Curated100Frontier10672 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10848. The ordinal version has the fixed point property and no nonconstant paths. -/
public theorem op10848 : Curated100Frontier10848 :=
  ⟨W,inferInstance,inferInstance,inferInstance,bad_w⟩

end TopologyByExample.OpenProblems.Solutions.CocompactOrders

end _Consolidated_020

-- Source: ExploitAudit/CuratedWitnessLongLine.lean
section _Consolidated_021

/-!
# Curated frontier rows witnessed by the long line

Each row below asks for a space with three listed properties. The long line has them: it is strongly
2-homogeneous (hence homogeneous), every continuous self-map has a fixed point, it is sequentially
compact and it fails the countable chain condition; the remaining properties follow by the library's
implication theorems.

Found by the leaderboard-exploit audit: the facts were already in the library, outside the content
layer.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine

open TopologyByExample.OpenProblems.FrontierMined

theorem derive10986Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X]
    :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive10986Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive10986Rule2 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_lindelof
theorem derive10986 (X : Type) [t : TopologicalSpace X] (h0 :
    ¬(TopologyByExample.WeaklyLindelofSpace X)) (h1 : TopologyByExample.FixedPointProperty X) (h2 :
    TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(LindelofSpace X)) := by
  have h3 : TopologyByExample.BihomogeneousSpace X := (@derive10986Rule1 X t h2)
  have h4 : TopologyByExample.HomogeneousSpace X := (@derive10986Rule0 X t h3)
  have h5 : ¬(LindelofSpace X) := (fun hx ↦ h0 (@derive10986Rule2 X t hx))
  exact ⟨h1, h4, h5⟩

/-- TBE-OP-10986: witnessed by the long line. -/
theorem op10986 : Curated100Frontier10986 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive10986 TopologyByExample.LongLine
      (TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦
          (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1))
      TopologyByExample.LongLine.fixedPointProperty
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

theorem derive10987Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X]
    :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive10987Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive10987Rule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X]
    [CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_metacompactSpace_of_countablyCompactSpace
theorem derive10987Rule3 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable →
    IsCompact (closure s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_omegaBounded h1
theorem derive10987 (X : Type) [t : TopologicalSpace X] (h0 : ¬(CompactSpace X)) (h1 : ∀ s : Set X,
    s.Countable → IsCompact (closure s)) (h2 : TopologyByExample.FixedPointProperty X) (h3 :
    TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(TopologyByExample.MetacompactSpace X)) := by
  have h4 : TopologyByExample.BihomogeneousSpace X := (@derive10987Rule1 X t h3)
  have h5 : TopologyByExample.HomogeneousSpace X := (@derive10987Rule0 X t h4)
  have h6 : CountablyCompactSpace X := (@derive10987Rule3 X t h1)
  have h7 : ¬(TopologyByExample.MetacompactSpace X) := (fun hx ↦ h0 (@derive10987Rule2 X t hx h6))
  exact ⟨h2, h5, h7⟩

/-- TBE-OP-10987: witnessed by the long line. -/
theorem op10987 : Curated100Frontier10987 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive10987 TopologyByExample.LongLine
      TopologyByExample.LongLine.not_compactSpace
      TopologyByExample.LongLine.omegaBounded
      TopologyByExample.LongLine.fixedPointProperty
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

theorem derive10988Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X]
    :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive10988Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive10988Rule2 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X,
    @OrderTopology X _ o.toPreorder) [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable h1
theorem derive10988Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilySeparable
theorem derive10988Rule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.ccc_of_countableSpread
theorem derive10988 (X : Type) [t : TopologicalSpace X] (h0 : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen
    s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h1 : ∃ o : LinearOrder X,
    @OrderTopology X _ o.toPreorder) (h2 : TopologyByExample.FixedPointProperty X) (h3 :
    TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(TopologicalSpace.SeparableSpace X)) := by
  have h4 : TopologyByExample.BihomogeneousSpace X := (@derive10988Rule1 X t h3)
  have h5 : TopologyByExample.HomogeneousSpace X := (@derive10988Rule0 X t h4)
  have h6 : ¬(TopologyByExample.CountableSpread X) := (fun hx ↦ h0 (@derive10988Rule4 X t hx))
  have h7 : ¬(TopologyByExample.HereditarilySeparableSpace X) := (fun hx ↦ h6 (@derive10988Rule3 X
      t hx))
  have h8 : ¬(TopologicalSpace.SeparableSpace X) := (fun hx ↦ h7 (@derive10988Rule2 X t h1 hx))
  exact ⟨h2, h5, h8⟩

/-- TBE-OP-10988: witnessed by the long line. -/
theorem op10988 : Curated100Frontier10988 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive10988 TopologyByExample.LongLine
      TopologyByExample.LongLine.not_countableChainCondition
      TopologyByExample.LongLine.exists_linearOrder_orderTopology
      TopologyByExample.LongLine.fixedPointProperty
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

theorem derive10989Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X]
    :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive10989Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive10989Rule2 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
theorem derive10989Rule3 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_lindelof
theorem derive10989 (X : Type) [t : TopologicalSpace X] (h0 :
    ¬(TopologyByExample.WeaklyLindelofSpace X)) (h1 : TopologyByExample.FixedPointProperty X) (h2 :
    TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(SigmaCompactSpace X)) := by
  have h3 : TopologyByExample.BihomogeneousSpace X := (@derive10989Rule1 X t h2)
  have h4 : TopologyByExample.HomogeneousSpace X := (@derive10989Rule0 X t h3)
  have h5 : ¬(LindelofSpace X) := (fun hx ↦ h0 (@derive10989Rule3 X t hx))
  have h6 : ¬(SigmaCompactSpace X) := (fun hx ↦ h5 (@derive10989Rule2 X t hx))
  exact ⟨h1, h4, h6⟩

/-- TBE-OP-10989: witnessed by the long line. -/
theorem op10989 : Curated100Frontier10989 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive10989 TopologyByExample.LongLine
      (TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦
          (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1))
      TopologyByExample.LongLine.fixedPointProperty
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

theorem derive11043Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X]
    :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive11043Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive11043 (X : Type) [t : TopologicalSpace X] (h0 : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen
    s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h1 :
    TopologyByExample.FixedPointProperty X) (h2 : TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : TopologyByExample.BihomogeneousSpace X := (@derive11043Rule1 X t h2)
  have h4 : TopologyByExample.HomogeneousSpace X := (@derive11043Rule0 X t h3)
  exact ⟨h1, h4, h0⟩

/-- TBE-OP-11043: witnessed by the long line. -/
theorem op11043 : Curated100Frontier11043 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive11043 TopologyByExample.LongLine
      TopologyByExample.LongLine.not_countableChainCondition
      TopologyByExample.LongLine.fixedPointProperty
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

theorem derive8930Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive8930Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive8930 (X : Type) [t : TopologicalSpace X] (h0 : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen
    s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h1 : SeqCompactSpace X) (h2 :
    TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (SeqCompactSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : TopologyByExample.BihomogeneousSpace X := (@derive8930Rule1 X t h2)
  have h4 : TopologyByExample.HomogeneousSpace X := (@derive8930Rule0 X t h3)
  exact ⟨h4, h1, h0⟩

/-- TBE-OP-8930: witnessed by the long line. -/
theorem op8930 : Curated100Frontier8930 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive8930 TopologyByExample.LongLine
      TopologyByExample.LongLine.not_countableChainCondition
      TopologyByExample.LongLine.instSeqCompactSpace
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine

end
end _Consolidated_021

-- Source: PseudoArcSwaps.lean
section _Consolidated_022

/-!
# Three consequences of interchanging points in a composant of the pseudo-arc

Bing's chain construction already interchanges pairs in distinct composants. The
remaining swaps in a single composant would yield bihomogeneity of both the pseudo-arc
and its countable power, and exhibit a totally path disconnected bihomogeneous Polish
space that fails countable dense homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcSwaps

open FrontierMined PolishSpaces PseudoArcConstruction TopologicalSpace

/-- The swaps needed for the pseudo-arc are precisely the ones inside a composant. -/
theorem bihomogeneous_iff_swaps_in_composants :
    PartialMatchPseudoArcHasBihomogeneous ↔
      ∀ x y : Space, y ∈ composant x → ∃ h : Space ≃ₜ Space, h x = y ∧ h y = x := by
  constructor
  · exact fun h x y _ => h.out x y
  · intro h
    refine ⟨fun x y => ?_⟩
    by_cases hxy : y ∈ composant x
    · exact h x y hxy
    · exact pseudoArc_homeomorph_of_not_mem_composant hxy (fun hyx => hxy (mem_composant_symm hyx))

/-- Bihomogeneity of the pseudo-arc passes to its countable power. -/
theorem countablePower_bihomogeneous (h : PartialMatchPseudoArcHasBihomogeneous) :
    PartialMatchCountablePowerPseudoArcHasBihomogeneous := by
  have : BihomogeneousSpace Space := h
  exact piNat_bihomogeneous

/-- A bihomogeneous pseudo-arc would witness the Polish existence question. -/
theorem polish_witness (h : PartialMatchPseudoArcHasBihomogeneous) :
    PolishSpacesRowMUA3x029TotallyPathDisconnectedAndBihomogeneousAndNotCountH2ABE74 := by
  have : IsCompletelyMetrizableSpace Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact ⟨Space, inferInstance, h, inferInstance,
    fun _ => not_locallyConnectedSpace connected_locallyCompact_polish_cdh_locallyConnected,
    inferInstance, totallyPathDisconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.PseudoArcSwaps

end
end _Consolidated_022

-- Source: TbeOp5112.lean
section _Consolidated_023

/-!
# TBE-OP-5112: a non-metrizable topological group with non-abelian homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x099NotAbelianHomeomorphismGroupAndAdmitsTopoloHF94D1C`:
there is a $T_0$ space admitting a topological group structure, not metrizable, whose
homeomorphism group is not abelian. The witness is the countable direct sum `RealDirectSum` of
real lines with the inductive-limit topology. It is a topological group and strongly locally
homogeneous (library facts), it is not metrizable (`TbeOp5708.disproved`), and it is not discrete
(a discrete space would have a compact-open topological homeomorphism group, which the library
shows fails here); a strongly locally homogeneous $T_0$ space with abelian homeomorphism group is
discrete (`HomeoGroups.slh_abelian_t0_discrete`), so the homeomorphism group is not abelian.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5112

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5112 holds, witnessed by the countable direct sum of real lines. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x099NotAbelianHomeomorphismGroupAndAdmitsTopoloHF94D1C := by
  refine ⟨RealDirectSum, inferInstance, ?_, RealDirectSum.admitsTopologicalGroupStructure,
    TbeOp5708.disproved, inferInstance⟩
  intro habel
  have : StronglyLocallyHomogeneousSpace RealDirectSum :=
    RealDirectSum.stronglyLocallyHomogeneousSpace
  have : DiscreteTopology RealDirectSum := HomeoGroups.slh_abelian_t0_discrete
  exact RealDirectSum.not_compactOpenHomeoGroup HomeoGroups.discrete_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5112

end
end _Consolidated_023

-- Source: TbeOp5074.lean
section _Consolidated_024

/-!
# TBE-OP-5074: bihomogeneous, not compact-open homeomorphism group, not strongly 2-homogeneous

We prove
`HomeomorphismGroupsRowMUA3x061NotCompactOpenHomeoGroupAndBihomogeneousAndHBB2BE5`.
The witness is `RealDirectSum ⊕ RealDirectSum`. Since `RealDirectSum` is strongly 2-homogeneous
(`TbeOp5709.proved`), it is bihomogeneous, so its self-sum is bihomogeneous. It is connected and
nontrivial, so its self-sum is not strongly 2-homogeneous; and its homeomorphism group is not
compact-open topological, which reflects to the self-sum. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5074

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5074 holds, witnessed by `RealDirectSum ⊕ RealDirectSum`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x061NotCompactOpenHomeoGroupAndBihomogeneousAndHBB2BE5 :=
  have : StronglyTwoHomogeneousSpace RealDirectSum := TbeOp5709.proved
  have : BihomogeneousSpace RealDirectSum := HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
  have : PreconnectedSpace RealDirectSum := RealDirectSum.connectedSpace.toPreconnectedSpace
  have : Nontrivial RealDirectSum := RealDirectSum.nontrivial
  have : Nonempty RealDirectSum := RealDirectSum.nonempty
  ⟨RealDirectSum ⊕ RealDirectSum, inferInstance, bihomogeneous_sum_self,
    not_compactOpenHomeoGroup_sum_left RealDirectSum.not_compactOpenHomeoGroup,
    not_s2h_sum_of_connected_nontrivial, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5074

end
end _Consolidated_024

-- Source: TbeOp5078.lean
section _Consolidated_025

/-!
# TBE-OP-5078: a connected strongly 2-homogeneous space, homeomorphism group not compact-open

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x065NotCompactOpenHomeoGroupAndStrongly2HomogenH9C1694`.
The witness is the countable direct sum `RealDirectSum` of real lines with the inductive-limit
topology: it is Hausdorff and contractible (hence connected), its homeomorphism group is not a
topological group in the compact-open topology (library facts), and it is strongly
2-homogeneous (`TbeOp5709.proved`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5078

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5078 holds, witnessed by the countable direct sum of real lines. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x065NotCompactOpenHomeoGroupAndStrongly2HomogenH9C1694 := by
  have : ContractibleSpace RealDirectSum := RealDirectSum.contractibleSpace
  exact ⟨RealDirectSum, inferInstance, RealDirectSum.not_compactOpenHomeoGroup, inferInstance,
    TbeOp5709.proved, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5078

end
end _Consolidated_025

-- Source: OtherReuse.lean
section _Consolidated_026

/-!
# Reusing witnesses for domain theory and covering properties

The right-order rational interval, the extension of the Bernstein set, the modified Helly
space and the scattered ordinal interval each realise several combinations. Products of the
Alexandroff duplicate of the Cantor set with the Cantor set and with the two-limit lattice
give further totally disconnected examples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.OtherReuse

open TopologicalSpace FrontierMined

/-- TBE-OP-5130. The Scott topology of the rational interval lacks a compact open basis. -/
theorem op5130 :
    NonHausdorffDomainTheoryRowMUA4x012ScottAndNotCompactOpenBasisAndCountablHEE2630 := by
  refine ⟨Topology.WithUpper (Set.Icc (0 : ℚ) 1), inferInstance,
    rightOrderRationalUnitInterval_not_prespectralSpace,
    RightOrderSourceRepresentatives.rational_interval_countable, ?_, TbeOp5723.proved,
    inferInstance⟩
  exact RightOrderTopologies.firstCountableTopology fun x ↦
    ⟨Set.Iio x, Set.Subset.rfl, Set.to_countable _, fun y hy ↦ ⟨y, hy, le_rfl⟩⟩

/-- TBE-OP-5149. This Baire C-space is not a B-space. -/
theorem op5149 :
    NonHausdorffDomainTheoryRowMUA4x032NotBSpaceAndCSpaceAndCountableAndBaire :=
  ⟨Topology.WithUpper (Set.Icc (0 : ℚ) 1), inferInstance,
    fun _ ↦ rightOrderRationalUnitInterval_not_prespectralSpace prespectralSpace_of_bSpace,
    TbeOp5722.proved, rightOrderRationalUnitInterval_cSpace,
    RightOrderSourceRepresentatives.rational_interval_countable, inferInstance⟩

/-- TBE-OP-5161. The Bernstein extension is connected but not locally path connected. -/
theorem op5161 :
    OtherPropertiesRowMUA5x014CompletelyNormalAndConnectedAndNotLocallyPathCoH5F00C1 :=
  ⟨OmegaOneTailBernstein, inferInstance, inferInstance, inferInstance,
    RightOrderOmegaOneTail.not_lindelofSpace, OmegaOneTailBernstein.not_locallyPathConnectedSpace,
    TailSweep.op5683⟩

/-- TBE-OP-5258. The Bernstein extension is even path connected. -/
theorem op5258 :
    OtherPropertiesRowMUA5x130CompletelyNormalAndPathConnectedAndNotLocallyPaH4047DC :=
  ⟨OmegaOneTailBernstein, inferInstance, inferInstance, RightOrderOmegaOneTail.not_lindelofSpace,
    OmegaOneTailBernstein.not_locallyPathConnectedSpace, inferInstance, TailSweep.op5683⟩

section Helly
open HellyModDoubleArrow

private theorem helly_seqCompact : SeqCompactSpace Space := by
  have := compactSpace
  have := t2Space
  have := frechetUrysohnSpace
  exact CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace

/-- TBE-OP-5191. The modified Helly space is locally path connected and sequentially compact. -/
theorem op5191 :
    OtherPropertiesRowMUA5x053RegularAndNotCompletelyNormalAndLocallyPathConnHBD5457 := by
  have := compactSpace
  have := t2Space
  exact ⟨Space, inferInstance, not_completelyNormalSpace, not_firstCountableTopology,
    Sweep29CHelly.locallyPathConnectedSpace, inferInstance, helly_seqCompact⟩

/-- TBE-OP-5292. This separable compact Hausdorff space fails first countability. -/
theorem op5292 :
    OtherPropertiesRowMUA5x170CompletelyRegularAndLocallyConnectedAndNotFirstH473236 := by
  have := compactSpace
  have := t2Space
  have := Sweep29CHelly.locallyPathConnectedSpace
  exact ⟨Space, inferInstance, inferInstance, not_firstCountableTopology, inferInstance,
    separableSpace, helly_seqCompact⟩

end Helly

section Scattered
open ScatteredOmegaOneInterval ScatteredIntervalProperties

private theorem not_path : ¬ PathPreconnectedSpace ScatteredOmegaOneInterval := by
  intro h
  have := scatteredSpace
  exact not_stronglyConnectedSpace stronglyConnectedSpace_of_pathPreconnectedSpace_scatteredSpace

private theorem not_regular : ¬ RegularSpace ScatteredOmegaOneInterval := by
  intro h
  have := scatteredSpace
  have := preconnectedSpace
  have : Subsingleton ScatteredOmegaOneInterval := subsingleton_of_preconnected_totallyDisconnected
  exact not_separable (inferInstance : SeparableSpace ScatteredOmegaOneInterval)

/-- TBE-OP-5195. The scattered ordinal interval lacks compact neighbourhoods at some points. -/
theorem op5195 :
    OtherPropertiesRowMUA6x058NotRegularAndNormalAndConnectedAndNotPathConnecHFB69D6 :=
  ⟨ScatteredOmegaOneInterval, inferInstance, preconnectedSpace, countablyCompactSpace,
    normalSpace, not_path, not_regular, not_weakly_locally_compact⟩

/-- TBE-OP-5236. Countable compactness and noncompactness rule out the Lindelöf property. -/
theorem op5236 :
    OtherPropertiesRowMUA7x108NotRegularAndNormalAndConnectedAndNotPathConnecH9069A3 := by
  have := countablyCompactSpace
  exact ⟨ScatteredOmegaOneInterval, inferInstance, preconnectedSpace, countablyCompactSpace,
    fun _ ↦ CompactParacompactProfiles.scatteredOmegaOneInterval_not_compactSpace
      LindelofSpace.compactSpace, normalSpace, not_path, not_regular, not_separable⟩

/-- TBE-OP-5253. The scattered ordinal interval is sequentially compact and nonseparable. -/
theorem op5253 :
    OtherPropertiesRowMUA7x125NotRegularAndNormalAndConnectedAndNotPathConnecH1897A8 :=
  ⟨ScatteredOmegaOneInterval, inferInstance,
    CompactParacompactProfiles.scatteredOmegaOneInterval_not_compactSpace, preconnectedSpace,
    normalSpace, not_path, not_regular, not_separable, sequentially_compact⟩

end Scattered

open Sweep29E1

/-- TBE-OP-5267. Katětov's theorem rules out complete normality of this compact product. -/
theorem op5267 :
    OtherPropertiesRowMUA5x145RegularAndNotCompletelyNormalAndTotallyDisconneHE79DA9 := by
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  exact ⟨AlexandroffDuplicateCantor.Space × (ℕ → Bool), inferInstance,
    not_completelyNormalSpace_prod alexandroffDuplicateCantor_not_perfectlyNormalSpace
      tendsto_indicator_singleton indicator_singleton_ne,
    inferInstance, inferInstance, inferInstance, inferInstance⟩

private theorem not_hausdorff : ¬ T2Space (AlexandroffDuplicateCantor.Space × TwoLimitLattice) := by
  intro h
  have := AlexandroffDuplicateCantor.nonempty
  have : T2Space TwoLimitLattice := (t2Space_prod_iff.mp h).2
  exact TwoLimitLattice.not_normalSpace inferInstance

/-- TBE-OP-5309. The two-limit factor destroys Hausdorffness while retaining compactness. -/
theorem op5309 :
    OtherPropertiesRowMUA5x195NotT2AndTotallyDisconnectedAndFirstCountableAndH6EA5B9 := by
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  have := TwoLimitLattice.scatteredSpace
  exact ⟨AlexandroffDuplicateCantor.Space × TwoLimitLattice, inferInstance, inferInstance,
    inferInstance, fun _ ↦ alexandroffDuplicateCantor_not_separableSpace
      (separableSpace_of_prod_left (Y := TwoLimitLattice)), not_hausdorff, inferInstance⟩

/-- TBE-OP-5335. The same product is σ-compact and fails the Urysohn axiom. -/
theorem op5335 :
    OtherPropertiesRowMUA5x221NotUrysohnAndTotallyDisconnectedAndFirstCountabHD63D43 := by
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  have := TwoLimitLattice.scatteredSpace
  exact ⟨AlexandroffDuplicateCantor.Space × TwoLimitLattice, inferInstance, inferInstance,
    fun _ ↦ alexandroffDuplicateCantor_not_separableSpace
      (separableSpace_of_prod_left (Y := TwoLimitLattice)), inferInstance, inferInstance,
    fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-5751. Apply coherence of upper Vietoris hyperspaces over Hausdorff bases. -/
theorem op5751 : PartialMatchSmythPowerdomainRationalsHasCoherent :=
  SmythPowerdomain.coherentSpace

/-- TBE-OP-5752. Subsequences with their limit give uncountably many compact sets. -/
theorem op5752 : ¬ PartialMatchSmythPowerdomainRationalsHasCountable :=
  SmythPowerdomain.not_countable

end TopologyByExample.OpenProblems.Solutions.OtherReuse

end
end _Consolidated_026

-- Source: TbeOp5095.lean
section _Consolidated_027

/-!
# TBE-OP-5095: a homogeneous space that is neither bihomogeneous nor strongly locally homogeneous

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x082NotAbelianHomeomorphismGroupAndHomogeneousAHF9BA82`.
The witness is the library's sharp layered space `Spaces.SharpLayeredSpace.X`: it is $T_0$ and
uniquely homogeneous (hence homogeneous), its homeomorphism group is not abelian (library facts),
and it is not bihomogeneous (`TbeOp5749.disproved`). It is not strongly locally homogeneous: a
strongly locally homogeneous, uniquely homogeneous $T_0$ space is discrete, and a discrete uniquely
homogeneous space has abelian homeomorphism group (library theorems).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5095

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5095 holds, witnessed by the sharp layered space. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x082NotAbelianHomeomorphismGroupAndHomogeneousAHF9BA82 := by
  have : UniquelyHomogeneousSpace Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.unique
  have : T0Space Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.t0Space
  refine ⟨Spaces.SharpLayeredSpace.X, inferInstance, Spaces.SharpLayeredSpace.noncomm,
    TbeOp5749.disproved, HomeoGroups.uniquelyHomogeneous_homogeneous, fun _ ↦ ?_, inferInstance⟩
  have : DiscreteTopology Spaces.SharpLayeredSpace.X :=
    HomeoGroups.slh_uniquelyHomogeneous_t0_discrete
  exact Spaces.SharpLayeredSpace.noncomm HomeoGroups.discrete_uniquelyHomogeneous_abelian

end TopologyByExample.OpenProblems.Solutions.TbeOp5095

end
end _Consolidated_027

-- Source: TbeOp5016.lean
section _Consolidated_028

/-!
# TBE-OP-5016: a countably infinite, non-abelian homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x003NotFiniteHomeomorphismGroupAndCountableHomeHF6FACD`.
The witness is the library's sharp layered space `Spaces.SharpLayeredSpace.X`: it is $T_0$,
uniquely homogeneous, and its homeomorphism group is not abelian (library facts) and countable
(`TbeOp5750.proved`). The group is not finite: a space with finite homeomorphism group and finitely
many orbits (here one, by homogeneity) is finite, a finite homogeneous $T_0$ space is discrete,
and a discrete uniquely homogeneous space has abelian homeomorphism group (library theorems).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5016

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5016 holds, witnessed by the sharp layered space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x003NotFiniteHomeomorphismGroupAndCountableHomeHF6FACD := by
  have : UniquelyHomogeneousSpace Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.unique
  have : T0Space Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.t0Space
  have : HomogeneousSpace Spaces.SharpLayeredSpace.X := HomeoGroups.uniquelyHomogeneous_homogeneous
  have : FinitelyManyOrbitsSpace Spaces.SharpLayeredSpace.X :=
    HomeoGroups.homogeneous_finitelyManyOrbits
  refine ⟨Spaces.SharpLayeredSpace.X, inferInstance, Spaces.SharpLayeredSpace.noncomm,
    TbeOp5750.proved, fun _ ↦ ?_, inferInstance⟩
  have : Finite Spaces.SharpLayeredSpace.X := HomeoGroups.finiteHomeo_finitelyManyOrbits_finite
  have : DiscreteTopology Spaces.SharpLayeredSpace.X := HomeoGroups.finite_t0_homogeneous_discrete
  exact Spaces.SharpLayeredSpace.noncomm HomeoGroups.discrete_uniquelyHomogeneous_abelian

end TopologyByExample.OpenProblems.Solutions.TbeOp5016

end
end _Consolidated_028

-- Source: TbeOp5596.lean
section _Consolidated_029

/-!
# TBE-OP-5596: Double of the Solomon space with repeated isolated levels is not countably compact

`SolomonVariant.Space` embeds as a closed subspace of `SolomonVariantDouble.Space` via
`DoubleGraph.isClosedEmbedding_lower`. Since `SolomonVariant.Space` is not countably compact
(TBE-OP-5753), neither is `SolomonVariantDouble.Space`. This is a short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5596

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5596: `SolomonVariantDouble.Space` is not countably compact. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchDoubleSolomonRepeatedIsolatedLevelsHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace SolomonVariantDouble.Space := h
  exact TbeOp5753.disproved (countablyCompactSpace_of_isClosedEmbedding
    (DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement))

end TopologyByExample.OpenProblems.Solutions.TbeOp5596

end
end _Consolidated_029

-- Source: TbeOp6653/Apex.lean
section _Consolidated_030

/-!
# Further properties of the countable-deletion space

The results below reuse one witness. Each proof records the additional properties
needed to verify its particular conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex

open FrontierMined CountableDeletionApex

/-- The witness space. -/
private abbrev X : Type := CountableDeletionApex

private theorem not_subsingleton_X : ¬Subsingleton X := not_subsingleton X

private theorem has_hasDispersionPoint : HasDispersionPoint X := inferInstance

private theorem has_anticompact : AnticompactSpace X := inferInstance

private theorem no_hasNontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence X) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_sequentiallyDiscrete : SequentiallyDiscreteSpace X := inferInstance

private theorem no_countablyParacompact : ¬(CountablyParacompactSpace X) := by
  intro h
  have := h
  apply not_countablyMetacompactSpace
  exact inferInstance

private theorem no_fullyT4 : ¬(FullyT4Space X) := by
  intro h
  have := h
  apply no_countablyParacompact
  exact FullyT4Space.countablyParacompactSpace

private theorem no_fullyNormal : ¬(FullyT4Space X ∧ T1Space X) := by
  intro h
  apply no_fullyT4
  exact fullyT4Space_of_fullyNormalSpace h

private theorem no_countable : ¬(Countable X) := by
  intro h
  have := h
  apply not_separableSpace
  exact inferInstance

private theorem no_regular : ¬(RegularSpace X) := by
  intro h
  have := h
  apply not_semiregularSpace
  exact inferInstance

private theorem no_completelyRegular : ¬(CompletelyRegularSpace X) := by
  intro h
  have := h
  apply no_regular
  exact inferInstance

private theorem has_stronglyConnected : StronglyConnectedSpace X := inferInstance

private theorem has_pseudocompact : PseudocompactSpace X :=
  inferInstance

private theorem no_normal : ¬(NormalSpace X) := by
  intro h
  have := h
  have := has_pseudocompact
  apply not_limitPointCompact
  exact limitPointCompact_of_normalSpace_of_pseudocompactSpace

private theorem no_completelyNormal : ¬(CompletelyNormalSpace X) := by
  intro h
  have := h
  apply no_normal
  exact inferInstance

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace X) := by
  intro h
  have := h
  apply no_countablyParacompact
  exact countablyParacompactSpace_of_perfectlyNormalSpace

private theorem no_countablyCompact : ¬(CountablyCompactSpace X) := by
  intro h
  have := h
  apply not_limitPointCompact
  exact limitPointCompact_of_countablyCompactSpace

private theorem no_compact : ¬(CompactSpace X) := by
  intro h
  have := h
  apply no_countablyCompact
  exact inferInstance

private theorem no_urysohn : ¬(T25Space X) := by
  intro h
  have := h
  apply not_t2Space
  exact inferInstance

private theorem no_functionallyHausdorff : ¬(FunctionallyHausdorffSpace X) := by
  intro h
  have := h
  apply not_subsingleton_X
  exact subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

private theorem no_paracompact : ¬(ParacompactSpace X) := by
  intro h
  have := h
  apply no_countablyParacompact
  exact inferInstance

private theorem has_t1 : T1Space X := inferInstance

private theorem has_wellFiltered : WellFilteredSpace X :=
  hasDispersionPoint_wellFilteredSpace

private theorem has_coherent : CoherentSpace X :=
  coherentSpace_of_anticompactSpace

private theorem no_locallyCompact : ¬(LocallyCompactSpace X) := by
  intro h
  have := has_wellFiltered
  have := has_coherent
  have := h
  apply not_t2Space
  exact t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk X < Cardinal.continuum) :=
  cardinalityContinuum_not_less cardinal

private theorem no_sigmaCompact : ¬(SigmaCompactSpace X) := by
  intro h
  have := h
  apply no_countable
  exact AnticompactSpace.countable

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) := by
  intro h
  apply no_sigmaCompact
  exact sigmaCompactSpace_of_sigmaLocallyCompact h

private theorem no_metacompact : ¬(MetacompactSpace X) := by
  intro h
  have := h
  apply not_countablyMetacompactSpace
  exact inferInstance

private theorem no_discrete : ¬(DiscreteTopology X) := by
  intro h
  have := h
  apply not_locallyConnectedSpace
  exact inferInstance

private theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace X) := by
  intro h
  have := h
  apply no_discrete
  exact discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace

private theorem no_locallyRelativelyCompact : ¬(LocallyRelativelyCompactSpace X) := by
  intro h
  have := h
  apply no_weaklyLocallyCompact
  exact inferInstance

private theorem no_submetrizable : ¬(SubmetrizableSpace X) := by
  intro h
  have := h
  apply no_functionallyHausdorff
  exact SubmetrizableSpace.functionallyHausdorffSpace

private theorem no_realcompact : ¬(RealcompactSpace X) := by
  intro h
  have := h
  apply not_t2Space
  exact inferInstance

private theorem has_biconnected : BiconnectedSpace X :=
  inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace X) := by
  intro h
  have := h
  apply not_separableSpace
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace X) := by
  intro h
  have := h
  apply no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem has_fixedPointProperty : FixedPointProperty X := inferInstance

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem has_kcSpace : KCSpace X :=
  kcSpace_of_anticompactSpace_of_t1Space

private theorem has_kcSquare : KCSquare X :=
  kcSquare_of_t1Space_of_anticompactSpace

private theorem has_hereditarilyLindelof : HereditarilyLindelofSpace X := inferInstance

private theorem has_hasCountableDispersionSet : HasCountableDispersionSet X :=
  inferInstance

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace X :=
  SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

/-- TBE-OP-6750 follows from the countable-deletion space. -/
theorem op6750 : Curated100Frontier6750 :=
  ⟨X, inferInstance, has_hasDispersionPoint, no_hasNontrivialConvergentSequence,
    not_locallyConnectedSpace⟩

/-- TBE-OP-6772 follows from the countable-deletion space. -/
theorem op6772 : Curated100Frontier6772 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_fullyNormal⟩

/-- TBE-OP-6773 follows from the countable-deletion space. -/
theorem op6773 : Curated100Frontier6773 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_countable⟩

/-- TBE-OP-6838 follows from the countable-deletion space. -/
theorem op6838 : Curated100Frontier6838 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_completelyRegular⟩

/-- TBE-OP-6839 follows from the countable-deletion space. -/
theorem op6839 : Curated100Frontier6839 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_normal⟩

/-- TBE-OP-6840 follows from the countable-deletion space. -/
theorem op6840 : Curated100Frontier6840 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_completelyNormal⟩

/-- TBE-OP-6841 follows from the countable-deletion space. -/
theorem op6841 : Curated100Frontier6841 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_perfectlyNormal⟩

/-- TBE-OP-6842 follows from the countable-deletion space. -/
theorem op6842 : Curated100Frontier6842 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_compact⟩

/-- TBE-OP-6903 follows from the countable-deletion space. -/
theorem op6903 : Curated100Frontier6903 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_t2Space⟩

/-- TBE-OP-6905 follows from the countable-deletion space. -/
theorem op6905 : Curated100Frontier6905 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_urysohn⟩

/-- TBE-OP-6908 follows from the countable-deletion space. -/
theorem op6908 : Curated100Frontier6908 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_functionallyHausdorff⟩

/-- TBE-OP-6909 follows from the countable-deletion space. -/
theorem op6909 : Curated100Frontier6909 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_regular⟩

/-- TBE-OP-6989 follows from the countable-deletion space. -/
theorem op6989 : Curated100Frontier6989 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_paracompact⟩

/-- TBE-OP-6991 follows from the countable-deletion space. -/
theorem op6991 : Curated100Frontier6991 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_limitPointCompact⟩

/-- TBE-OP-6994 follows from the countable-deletion space. -/
theorem op6994 : Curated100Frontier6994 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_locallyCompact⟩

/-- TBE-OP-6995 follows from the countable-deletion space. -/
theorem op6995 : Curated100Frontier6995 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_cardinalityLessThanC⟩

/-- TBE-OP-7066 follows from the countable-deletion space. -/
theorem op7066 : Curated100Frontier7066 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_countablyParacompact⟩

/-- TBE-OP-7080 follows from the countable-deletion space. -/
theorem op7080 : Curated100Frontier7080 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_sigmaLocallyCompact⟩

/-- TBE-OP-7151 follows from the countable-deletion space. -/
theorem op7151 : Curated100Frontier7151 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_metacompact⟩

/-- TBE-OP-7153 follows from the countable-deletion space. -/
theorem op7153 : Curated100Frontier7153 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_separableSpace⟩

/-- TBE-OP-7157 follows from the countable-deletion space. -/
theorem op7157 : Curated100Frontier7157 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_sigmaCompact⟩

/-- TBE-OP-7160 follows from the countable-deletion space. -/
theorem op7160 : Curated100Frontier7160 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_countablyTightSpace⟩

/-- TBE-OP-7162 follows from the countable-deletion space. -/
theorem op7162 : Curated100Frontier7162 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete,
    no_locallyRelativelyCompact⟩

/-- TBE-OP-7247 follows from the countable-deletion space. -/
theorem op7247 : Curated100Frontier7247 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-7252 follows from the countable-deletion space. -/
theorem op7252 : Curated100Frontier7252 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_semiregularSpace⟩

/-- TBE-OP-7253 follows from the countable-deletion space. -/
theorem op7253 : Curated100Frontier7253 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_weaklyLocallyCompact⟩

/-- TBE-OP-7266 follows from the countable-deletion space. -/
theorem op7266 : Curated100Frontier7266 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_submetrizable⟩

/-- TBE-OP-7267 follows from the countable-deletion space. -/
theorem op7267 : Curated100Frontier7267 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_pSpace⟩

/-- TBE-OP-7268 follows from the countable-deletion space. -/
theorem op7268 : Curated100Frontier7268 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_realcompact⟩

/-- TBE-OP-7313 follows from the countable-deletion space. -/
theorem op7313 : Curated100Frontier7313 :=
  ⟨X, inferInstance, has_anticompact, has_hasDispersionPoint, not_locallyConnectedSpace⟩

/-- TBE-OP-7319 follows from the countable-deletion space. -/
theorem op7319 : Curated100Frontier7319 :=
  ⟨X, inferInstance, has_biconnected, has_sequentiallyDiscrete, not_homogeneousSpace⟩

/-- TBE-OP-7376 follows from the countable-deletion space. -/
theorem op7376 : Curated100Frontier7376 :=
  ⟨X, inferInstance, cardinal, has_hasDispersionPoint, has_sequentiallyDiscrete⟩

/-- TBE-OP-7380 follows from the countable-deletion space. -/
theorem op7380 : Curated100Frontier7380 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_hereditarilySeparable⟩

/-- TBE-OP-7384 follows from the countable-deletion space. -/
theorem op7384 : Curated100Frontier7384 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete,
    no_hereditarilyParacompact⟩

/-- TBE-OP-7633 follows from the countable-deletion space. -/
theorem op7633 : Curated100Frontier7633 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_radialSpace⟩

/-- TBE-OP-7819 follows from the countable-deletion space. -/
theorem op7819 : Curated100Frontier7819 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, not_preirreducibleSpace⟩

/-- TBE-OP-7913 follows from the countable-deletion space. -/
theorem op7913 : Curated100Frontier7913 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_rigidSpace⟩

/-- TBE-OP-8034 follows from the countable-deletion space. -/
theorem op8034 : Curated100Frontier8034 :=
  ⟨X, inferInstance, has_anticompact, has_hasDispersionPoint, not_separableSpace⟩

/-- TBE-OP-8185 follows from the countable-deletion space. -/
theorem op8185 : Curated100Frontier8185 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, no_countable⟩

/-- TBE-OP-9043 follows from the countable-deletion space. -/
theorem op9043 : Curated100Frontier9043 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_uniqueSequentialLimits,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-9112 follows from the countable-deletion space. -/
theorem op9112 : Curated100Frontier9112 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_kcSpace, not_countablyMetacompactSpace⟩

/-- TBE-OP-9134 follows from the countable-deletion space. -/
theorem op9134 : Curated100Frontier9134 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_kcSquare, not_countablyMetacompactSpace⟩

/-- TBE-OP-9153 follows from the countable-deletion space. -/
theorem op9153 : Curated100Frontier9153 :=
  ⟨X, inferInstance, has_hasDispersionPoint, no_hasNontrivialConvergentSequence,
    not_separableSpace⟩

/-- TBE-OP-9214 follows from the countable-deletion space. -/
theorem op9214 : Curated100Frontier9214 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_t1, not_countablyMetacompactSpace⟩

/-- TBE-OP-9230 follows from the countable-deletion space. -/
theorem op9230 : Curated100Frontier9230 :=
  ⟨X, inferInstance, has_biconnected, no_hasNontrivialConvergentSequence, not_separableSpace⟩

/-- TBE-OP-9439 follows from the countable-deletion space. -/
theorem op9439 : Curated100Frontier9439 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, no_cardinalityLessThanC⟩

/-- TBE-OP-9464 follows from the countable-deletion space. -/
theorem op9464 : Curated100Frontier9464 :=
  ⟨X, inferInstance, has_anticompact, has_biconnected, not_separableSpace⟩

/-- TBE-OP-9468 follows from the countable-deletion space. -/
theorem op9468 : Curated100Frontier9468 :=
  ⟨X, inferInstance, has_biconnected, has_sequentiallyDiscrete, not_separableSpace⟩

/-- TBE-OP-9617 follows from the countable-deletion space. -/
theorem op9617 : Curated100Frontier9617 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, not_separableSpace⟩

/-- TBE-OP-9691 follows from the countable-deletion space. -/
theorem op9691 : Curated100Frontier9691 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, no_hereditarilySeparable⟩

/-- TBE-OP-9769 follows from the countable-deletion space. -/
theorem op9769 : Curated100Frontier9769 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-9888 follows from the countable-deletion space. -/
theorem op9888 : Curated100Frontier9888 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, not_countablyTightSpace⟩

/-- TBE-OP-10021 follows from the countable-deletion space. -/
theorem op10021 : Curated100Frontier10021 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, no_sigmaCompact⟩

/-- TBE-OP-10023 follows from the countable-deletion space. -/
theorem op10023 : Curated100Frontier10023 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, no_metacompact⟩

/-- TBE-OP-10133 follows from the countable-deletion space. -/
theorem op10133 : Curated100Frontier10133 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_hereditarilyLindelof, not_countablyTightSpace⟩

/-- TBE-OP-10202 follows from the countable-deletion space. -/
theorem op10202 : Curated100Frontier10202 :=
  ⟨X, inferInstance, has_biconnected, has_hereditarilyLindelof, not_countablyTightSpace⟩

/-- TBE-OP-10205 follows from the countable-deletion space. -/
theorem op10205 : Curated100Frontier10205 :=
  ⟨X, inferInstance, cardinal, has_fixedPointProperty, has_sequentiallyDiscrete⟩

/-- TBE-OP-10218 follows from the countable-deletion space. -/
theorem op10218 : Curated100Frontier10218 :=
  ⟨X, inferInstance, has_fixedPointProperty, no_hasNontrivialConvergentSequence,
    not_separableSpace⟩

/-- TBE-OP-10250 follows from the countable-deletion space. -/
theorem op10250 : Curated100Frontier10250 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_hereditarilyLindelof,
    not_countablyTightSpace⟩

/-- TBE-OP-10437 follows from the countable-deletion space. -/
theorem op10437 : Curated100Frontier10437 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete,
    not_locallyConnectedSpace⟩

/-- TBE-OP-10517 follows from the countable-deletion space. -/
theorem op10517 : Curated100Frontier10517 :=
  ⟨X, inferInstance, has_biconnected, cardinal, has_sequentiallyDiscrete⟩

/-- TBE-OP-10588 follows from the countable-deletion space. -/
theorem op10588 : Curated100Frontier10588 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, not_homogeneousSpace⟩

/-- TBE-OP-10752 follows from the countable-deletion space. -/
theorem op10752 : Curated100Frontier10752 :=
  ⟨X, inferInstance, has_fixedPointProperty, no_hasNontrivialConvergentSequence,
    not_locallyConnectedSpace⟩

/-- TBE-OP-10816 follows from the countable-deletion space. -/
theorem op10816 : Curated100Frontier10816 :=
  ⟨X, inferInstance, has_anticompact, has_fixedPointProperty, not_separableSpace⟩

/-- TBE-OP-10888 follows from the countable-deletion space. -/
theorem op10888 : Curated100Frontier10888 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_totallyPathDisconnected,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-10926 follows from the countable-deletion space. -/
theorem op10926 : Curated100Frontier10926 :=
  ⟨X, inferInstance, has_anticompact, has_fixedPointProperty, not_locallyConnectedSpace⟩

/-- TBE-OP-11062 follows from the countable-deletion space. -/
theorem op11062 : Curated100Frontier11062 :=
  ⟨X, inferInstance, has_sequentiallyDiscrete, has_stronglyConnected, not_homogeneousSpace⟩

/-- TBE-OP-11080 follows from the countable-deletion space. -/
theorem op11080 : Curated100Frontier11080 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_kcSquare, not_t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex

end
end _Consolidated_030

-- Source: TbeOp6655/Paths.lean
section _Consolidated_031

/-!
# Ultraconnected spaces containing a real line

We may add a copy of the Stone–Čech compactification of the natural numbers or
a large discrete space before forming the extension. The two paths along and
across the interval still cannot be deformed into each other.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths

open FrontierMined FiniteSupportExtension

/-- TBE-OP-7217. The second summand embeds as an open subspace. -/
theorem op7217 : Curated100Frontier7217 :=
  ⟨FiniteSupportExtension (ℝ ⊕ Ultrafilter ℕ), inferInstance,
    ⟨base ∘ Sum.inr, (isOpenEmbedding_base.comp IsOpenEmbedding.inr).isEmbedding⟩,
    inferInstance, not_simplyConnected_of_real IsOpenEmbedding.inl⟩

private abbrev Space := FiniteSupportExtension ℝ

/-- TBE-OP-7323. The isolated empty vertex rules out meagreness. -/
theorem op7323 : Curated100Frontier7323 :=
  ⟨Space, inferInstance, not_meagre, inferInstance, not_simplyConnected_real⟩

/-- TBE-OP-7324. The vertices leave the infinite cardinality unchanged. -/
theorem op7324 : Curated100Frontier7324 :=
  ⟨Space, inferInstance, mk_eq.trans mk_real, inferInstance, not_simplyConnected_real⟩

/-- TBE-OP-7325. No nonconstant arc can start at an isolated point. -/
theorem op7325 : Curated100Frontier7325 :=
  ⟨Space, inferInstance, inferInstance, (fun h ↦ not_injectivelyPathConnected
      (@ArcConnectedSpace.injectivelyPathConnectedSpace _ _ h)),
      not_simplyConnected_real⟩

/-- TBE-OP-7326. Two countable dense sets have different specialization orders. -/
theorem op7326 : Curated100Frontier7326 :=
  ⟨Space, inferInstance, inferInstance, not_cdh_real, not_simplyConnected_real⟩

/-- TBE-OP-7327. The extension has both isolated and nonisolated points. -/
theorem op7327 : Curated100Frontier7327 :=
  ⟨Space, inferInstance, inferInstance, not_homogeneous, not_simplyConnected_real⟩

private abbrev Labels := WithDiscreteTopology (Set ℝ)

private theorem large_weight : ¬ WeightAtMostContinuum (FiniteSupportExtension (ℝ ⊕ Labels)) := by
  intro hw
  obtain ⟨B, hB, hcard⟩ := hw.out
  let i : Labels → FiniteSupportExtension (ℝ ⊕ Labels) := base ∘ Sum.inr
  have he : IsOpenEmbedding i := isOpenEmbedding_base.comp IsOpenEmbedding.inr
  have hs (y : Labels) : {i y} ∈ B := by
    have ho : IsOpen {i y} := by simpa using he.isOpenMap {y} (isOpen_discrete _)
    obtain ⟨V, hv, hy, h⟩ := hB.exists_subset_of_mem_open (Set.mem_singleton _) ho
    exact Set.Subset.antisymm h (Set.singleton_subset_iff.mpr hy) ▸ hv
  let f : Labels → B := fun y ↦ ⟨{i y}, hs y⟩
  have hi : Function.Injective f := fun _ _ h ↦
    he.injective (Set.singleton_injective (congrArg Subtype.val h))
  have h := (mk_le_of_injective hi).trans hcard
  rw [mk_congr (WithTopology.equiv (Set ℝ) ⊥), mk_set, mk_real] at h
  exact (cantor _).not_ge h

/-- TBE-OP-7328. The isolated singletons in the second summand bound the weight below. -/
theorem op7328 : Curated100Frontier7328 :=
  ⟨FiniteSupportExtension (ℝ ⊕ Labels), inferInstance, inferInstance,
    not_simplyConnected_of_real IsOpenEmbedding.inl, large_weight⟩

/-- TBE-OP-11041. A contractible space would be simply connected. -/
theorem op11041 : Curated100Frontier11041 :=
  ⟨Space, inferInstance, not_meagre, inferInstance, fun _ ↦ not_simplyConnected_real inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths

end
end _Consolidated_031

-- Source: TbeOp6674/Punctures.lean
section _Consolidated_032

/-!
# Further properties of the sum of punctured rigid squares

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures

open FrontierMined PuncturedRigidSquareSum

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Space) := by
  intro h
  apply not_separableSpace
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Space) := by
  intro h
  apply not_lindelofSpace
  exact inferInstance

/-- TBE-OP-6705 follows from the sum of punctured rigid squares. -/
theorem op6705 : Curated100Frontier6705 :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, rigidSpace, not_secondCountableTopology⟩

/-- TBE-OP-7303 follows from the sum of punctured rigid squares. -/
theorem op7303 : Curated100Frontier7303 :=
  ⟨Space, inferInstance, rigidSpace, sigmaLocallyFiniteBase, not_secondCountableTopology⟩

/-- TBE-OP-8079 follows from the sum of punctured rigid squares. -/
theorem op8079 : Curated100Frontier8079 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace,
      not_secondCountableTopology⟩

/-- TBE-OP-8780 follows from the sum of punctured rigid squares. -/
theorem op8780 : Curated100Frontier8780 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_hereditarilySeparable⟩

/-- TBE-OP-8931 follows from the sum of punctured rigid squares. -/
theorem op8931 : Curated100Frontier8931 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace,
      not_countableChainCondition⟩

/-- TBE-OP-9014 follows from the sum of punctured rigid squares. -/
theorem op9014 : Curated100Frontier9014 :=
  ⟨Space, inferInstance, baireSpace, rigidSpace, not_countableChainCondition⟩

/-- TBE-OP-9044 follows from the sum of punctured rigid squares. -/
theorem op9044 : Curated100Frontier9044 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_hereditarilyLindelof⟩

/-- TBE-OP-9104 follows from the sum of punctured rigid squares. -/
theorem op9104 : Curated100Frontier9104 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, not_separableSpace⟩

/-- TBE-OP-9314 follows from the sum of punctured rigid squares. -/
theorem op9314 : Curated100Frontier9314 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, not_lindelofSpace⟩

/-- TBE-OP-10487 follows from the sum of punctured rigid squares. -/
theorem op10487 : Curated100Frontier10487 :=
  ⟨Space, inferInstance, locallyRelativelyCompactSpace, rigidSpace, not_sigmaCompactSpace⟩

/-- TBE-OP-11045 follows from the sum of punctured rigid squares. -/
theorem op11045 : Curated100Frontier11045 :=
  ⟨Space, inferInstance, rigidSpace, weightAtMostContinuum, not_countableChainCondition⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures

end
end _Consolidated_032

-- Source: TbeOp6691/Split.lean
section _Consolidated_033

/-!
# Further properties of the one-point extension with a distinguished root

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6691.Split

open FrontierMined RigidTreeExtensions

private theorem has_dispersionPoint : HasDispersionPoint SplitTree := inferInstance

private theorem has_rigid : RigidSpace SplitTree := inferInstance

private theorem has_biconnected : BiconnectedSpace SplitTree :=
  inferInstance

/-- TBE-OP-7843 follows from the one-point extension with a distinguished root. -/
theorem op7843 : Curated100Frontier7843 :=
  ⟨SplitTree, inferInstance, has_dispersionPoint, has_rigid, SplitTree.not_pathConnected⟩

/-- TBE-OP-8870 follows from the one-point extension with a distinguished root. -/
theorem op8870 : Curated100Frontier8870 :=
  ⟨SplitTree, inferInstance, has_biconnected, has_rigid, SplitTree.not_pathConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6691.Split

end
end _Consolidated_033

-- Source: TbeOp0235.lean
section _Consolidated_034

/-!
# A countably compact group topology on the free abelian group of rank `𝔠`, in ZFC

Problem TBE-OP-0235 (Tkachenko; Comfort's chapter of *Open Problems in Topology*, Question 3C.1)
asks whether the free abelian group on continuum many generators admits a Hausdorff countably
compact group topology in ZFC. Fraga and Rodrigues (arXiv:2608.17317, preprint) answer it
positively: every torsion-free abelian group of cardinality `𝔠` admits such a topology, which
moreover has no nontrivial convergent sequences. The catalogue statement quantifies over every
group `G` free on a family `ι : ℝ → G`; such a group is isomorphic to the free abelian group on
the initial ordinal of `𝔠`, and the topology is pulled back along the isomorphism.

The construction is in the modules `TopologyByExample.OpenProblems.Solutions.Wallace.*`, adapted
from the authors' Lean companion (Apache-2.0).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0235

open TopologyByExample.Wallace

/-- The free abelian group on `𝔠` generators admits a Hausdorff countably compact group
topology (Fraga–Rodrigues). -/
theorem proved :
    OpenProblems.Opit1GeneralContinuaAlgCp.TkachenkoFreeAbelianContinuumCountablyCompactZfc := by
  obtain ⟨t, htg, ht2, hcc⟩ := continuumFreeGroup_topology
  exact tkachenko_of_topology mk_continuumIndex_eq_mk_real t htg ht2 hcc

end TopologyByExample.OpenProblems.Solutions.TbeOp0235

end
end _Consolidated_034
