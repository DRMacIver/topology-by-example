/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionOrderCovers
public import TopologyByExample.Theorems.ProjectionOrderLocal
public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Theorems.ProjectionGenerators
import Mathlib.Tactic.FinCases
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.LeafBundle015
import TopologyByExample.Theorems.LeafBundle025
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.UltrametricPairs

/-!
# The projection of an attachment to the two-sphere

The generators from ordered spaces split into two cases. Most have a common
specialisation for each pair of points, and countable spread. The other has
a large closed discrete set. This dichotomy determines the values of three
coordinates, leaving six properties of the left summand to evaluate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal Topology

namespace TopologyByExample.IndependentProjection.OrderAttach

open WedgeAt CWComplexes CWManifolds PolishSpaces

/-- The pattern of an attachment satisfying the order hypotheses below. -/
@[expose] def pattern (A : Type) [TopologicalSpace A] : Pattern := fun i ↦
  i = 4 ∨ ((i = 0 ∨ i = 1 ∨ i = 15) ∧ ¬ UltraconnectedSpace A) ∨
  (i = 5 ∧ ¬ LindelofSpace A) ∨ (i = 6 ∧ ¬ VanDouwenDSpace A) ∨
  (i = 9 ∧ ¬ HasFocalPoint A) ∨ (i = 14 ∧ ¬ #A < 2 ^ 𝔠) ∨
  (i = 26 ∧ ¬ HereditarilyConnectedSpace A) ∨ (i = 30 ∧ ¬ CountableDimensionalSpace A)

private abbrev S := EuclSphere 2

private abbrev Large (A : Type) [TopologicalSpace A] : Prop :=
  ∃ s : Set A, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s

variable {A : Type} [TopologicalSpace A] {a : A} {s : EuclSphere 2}
section
include s a
local notation "W" => WedgeAt A S a s

private theorem large (h : Large A) : Large W := by
  obtain ⟨D, hc, hd, hm⟩ := h
  have hl : IsClosedEmbedding (inl : A → W) := WedgeAt.isClosedEmbedding_inl isClosed_singleton
  refine ⟨_, hl.isClosedMap _ hc, hd.image hl.isInducing, ?_⟩
  exact hm.trans_eq (mk_image_eq hl.injective).symm

private theorem bounds [HasGenericPoint A]
    (h : (UltraconnectedSpace A ∧ CountableSpread A) ∨ Large A) :
    (CollectionwiseNormalSpace W ↔ UltraconnectedSpace A) ∧
    (FiniteDimensionalSpace W ↔ UltraconnectedSpace A) ∧
    (Large W ↔ ¬ UltraconnectedSpace A) := by
  have := sphere_cwComplexSpace
  have : FiniteDimensionalSpace S := cw_compact_finiteDimensional
  have : CountableSpread S := countableSpread_of_hereditarilyLindelof
  rcases h with ⟨hu, hs⟩ | h
  · have : CountableSpread W := spread
    exact ⟨iff_of_true collectionwise hu, iff_of_true finiteDimension hu,
      iff_of_false (fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
        countableExtent_of_countableSpread) (not_not.mpr hu)⟩
  have : SeparableSpace A := HasGenericPoint.separable
  have : PreirreducibleSpace A := HasGenericPoint.hyperconnected
  have hn := not_normalSpace_of_exists_closed_discrete_continuum_le h
  have hu : ¬ UltraconnectedSpace A := by
    intro _
    have : NormalSpace W := normal
    exact hn (WedgeAt.isClosedEmbedding_inl (x₀ := a)
      (isClosed_singleton (x := s))).normalSpace
  have hl : IsClosedEmbedding (inl : A → W) := WedgeAt.isClosedEmbedding_inl isClosed_singleton
  refine ⟨iff_of_false (fun _ ↦ hn hl.normalSpace) hu, iff_of_false ?_ hu,
    iff_of_true (large h) hu⟩
  intro h'
  obtain ⟨n, hn⟩ := h'.out
  have : FiniteDimensionalSpace A := ⟨n, coveringDimLe_of_isClosedEmbedding hl hn⟩
  exact not_countableExtent_of_exists_closed_discrete_continuum_le h
    countableExtent_of_preirreducible_finiteDimensional

omit [TopologicalSpace A] in
private theorem cardinality (h : #A ≤ 𝔠 ∨ 2 ^ 𝔠 ≤ #A) : #W < 2 ^ 𝔠 ↔ #A < 2 ^ 𝔠 := by
  constructor
  · exact fun h ↦ lt_of_le_of_lt (mk_le_of_injective inl_injective) h
  intro h'
  exact (size (h.resolve_right h'.not_ge)
    CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum).trans_lt (cantor _)

end

/-- Attach the two-sphere at a generic point. Only size, dimension,
separation, and covering properties of the order remain to be supplied. -/
theorem inputs [FirstCountableTopology A] [CompactOpenHomeoGroup A]
    (hr : ∃ e : ℝ ↪ A, ∀ r x, e r ⤳ x)
    (hc : #A ≤ 𝔠 ∨ 2 ^ 𝔠 ≤ #A ∧ SecondCountableTopology A)
    (hu : (UltraconnectedSpace A ∧ CountableSpread A) ∨
      ∃ D : Set A, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) : Inputs (pattern A) := by
  obtain ⟨g, hg⟩ := hr
  let a := g 0
  have ha : ∀ x, a ⤳ x := hg _
  have : HasGenericPoint A := ⟨a, ha⟩
  have : PreirreducibleSpace A := HasGenericPoint.hyperconnected
  have : Nontrivial A := Function.Injective.nontrivial g.injective
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := PolishSpaces.sphere_homogeneous
  let s : S := Classical.arbitrary S
  let X := WedgeAt A S a s
  let e : ContinuousMap.HomotopyEquiv X S := equivalence ha
  have : SimplyConnectedSpace X := e.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  refine ⟨X, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ ?_, ?_⟩
  · obtain ⟨_, h⟩ := cw_compact_hasEuler_all S
    obtain ⟨N, hn⟩ := Filter.eventually_atTop.mp (h ℚ).bounded
    refine ⟨⟨N, fun n hN ↦ ?_⟩, fun n ↦ ?_⟩
    · have := hn n hN
      exact (homotopyEquivSingularHomologyEquiv ℚ e n).toEquiv.subsingleton
    · have := (h ℚ).finite n
      exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℚ e n).symm
  have : FirstCountableTopology X := first ha
  have : LocallyPathConnectedSpace S := cw_locallyPathConnected
  have : LocallyInjectivelyPathConnectedSpace S :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  have : CozeroComplementedSpace S := perfectlyNormal_cozeroComplemented
  have : CompactOpenHomeoGroup S := HomeoGroups.compact_t2_compactOpenHomeoGroup
  have : FiniteDimensionalSpace S := cw_compact_finiteDimensional
  have : CountableDimensionalSpace S :=
    finiteDimensional_secondCountable_regular_countableDimensional
  obtain ⟨h1, h2, h16⟩ := bounds (a := a) (s := s) hu
  have hw : LocalHomotopy.WeakLocalContractible X :=
    weakLocal ha (LocalHomotopy.weak_of_local (Local.localContractible (X := S)))
  intro i hi
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, pattern,
      true_and, false_and, false_or, or_false, not_false_eq_true, not_true_eq_false,
      not_not, iff_true, iff_false] at hi ⊢
  · exact h1
  · exact h2
  · exact LocalHomotopy.simple_of_weak hw
  · exact locallyInjective ha ⟨g, hg⟩
  · change ¬ ClosedRetracts X
    intro h
    have : T1Space X := t1_of_closedRetracts
    obtain ⟨x, hx⟩ := exists_ne a
    exact hx (inl_injective ((ha x).map (WedgeAt.continuous_inl (x₀ := a) (y₀ := s))).eq.symm)
  · exact metaL ha
  · exact vanDouwen
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking ha
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable))
  · exact fun h ↦ sphere_not_hSpace (hspace ha h)
  · exact cardinality (hc.imp_right And.left)
  · exact h16
  · exact weight ha (hc.imp_right And.right)
  · exact baire ha
  · exact LocalHomotopy.semi_of_weak hw
  · exact CountablePiCharacter.of_first
  · exact (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr sphere_trivialFirstHomology
  · exact cozero ha
  · exact (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr sphere_torsionFreeHomology
  · exact weakLindelof ha
  · change CompletelyNormalSpace X ↔ HereditarilyConnectedSpace A
    constructor
    · intro _
      have : CompletelyNormalSpace A :=
        (WedgeAt.isClosedEmbedding_inl (x₀ := a)
          (isClosed_singleton (x := s))).isInducing.completelyNormalSpace
      exact hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
    exact fun _ ↦ completeNormal ha HereditarilyConnectedSpace.specializes_or_specializes
  · exact (inferInstance : CompactlyCoherentSpace X)
  · exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
      sphere_finitelyGeneratedHomology
  · exact countableDimension
  · exact compactOpen ha

end TopologyByExample.IndependentProjection.OrderAttach
