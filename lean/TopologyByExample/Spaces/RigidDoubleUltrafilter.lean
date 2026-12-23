/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.Topology.Separation.AlexandrovDiscrete
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableClosed
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.RigidEnvelopeProperties

/-!
# A rigid sequentially discrete space with two compact sheets

Split a free ultrafilter in the compactification of the naturals and
embed the resulting space in its rigid envelope. The sheets stay compact
and their intersection stays noncompact. The envelope also contains an
open tree, which supplies the local and cardinal obstructions below.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Cardinal Topology TopologicalSpace
open scoped Filter

namespace TopologyByExample.RigidDoubleUltrafilter

open Spaces.RigidEnvelope Spaces.RigidEnvelope.Space

private abbrev D := DoubleUltrafilter.Space
private abbrev Y := Space D

local instance : Fact (#D ≤ 2 ^ 𝔠) := by
  let f : Ultrafilter ℕ × Bool → D := fun p ↦ WithOrigins.mk p.1 p.2
  have hs : Function.Surjective f := by
    intro x
    obtain ⟨u, i, he⟩ := WithOrigins.exists_mk x
    exact ⟨(u, i), he⟩
  constructor
  refine (mk_le_of_surjective hs).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0, mk_bool]
  have h := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (Cardinal.mul_eq_left h ((by simp : (2 : Cardinal) ≤ ℵ₀).trans h) (by simp)).le

local instance : SequentiallyDiscreteSpace D := DoubleUltrafilter.sequentiallyDiscreteSpace

local instance : UniqueSequentialLimitsSpace Y :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

local instance : ContainsBetaNat Y := by
  obtain ⟨f, hf⟩ := DoubleUltrafilter.containsBetaNat.out
  exact ⟨base ∘ f, baseEmbedding.isEmbedding.comp hf⟩

private theorem bad : ¬CoherentSpace Y :=
  notCoherent DoubleUltrafilter.not_coherentSpace

private theorem notKC : ¬KCSpace Y := fun _ ↦ bad coherentSpace_of_kcSpace

private theorem notSquare : ¬KCSquare Y := fun _ ↦ notKC kcSpace_of_kcSquare

private theorem notAnti : ¬AnticompactSpace Y :=
  fun _ ↦ notSquare kcSquare_of_t1Space_of_anticompactSpace

private theorem notHaus : ¬T2Space Y := fun _ ↦ notSquare kcSquare_of_t2Space

local instance : Nonempty Spaces.RigidEnvelope.Tree := ⟨Spaces.Branch.pt k []⟩

local instance : SoberSpace D where
  toT0Space := inferInstance
  sober := by
    intro S hs _
    obtain ⟨x, hx⟩ := hs.1
    obtain ⟨u, i, rfl⟩ := WithOrigins.exists_mk x
    have he : IsOpenEmbedding (WithOrigins.chart i : Ultrafilter ℕ → D) :=
      WithOrigins.isOpenEmbedding_chart i
    exact ⟨WithOrigins.chart i u, closure_singleton.trans
      (singleton_of_chart he hs.2 (a := u) hx).symm⟩

local instance : SoberSpace Y := sober

/-- Properties of the rigid envelope of the doubled ultrafilter space. -/
public structure Profile (X : Type) [TopologicalSpace X] : Prop where
  /-- The space is rigid. -/
  rigid : RigidSpace X
  /-- Every convergent sequence is eventually constant. -/
  seqDisc : SequentiallyDiscreteSpace X
  /-- Every sequence has at most one limit. -/
  uniqueSeqLim : UniqueSequentialLimitsSpace X
  /-- The space contains a copy of `βℕ`. -/
  containsBetaNat : ContainsBetaNat X
  /-- The space is sober. -/
  sober : SoberSpace X
  /-- The space is well-filtered. -/
  wellFiltered : WellFilteredSpace X
  /-- The space is not coherent. -/
  notCoherent : ¬CoherentSpace X
  /-- The space is not KC. -/
  notKC : ¬KCSpace X
  /-- The square of the space is not KC. -/
  notKCSquare : ¬KCSquare X
  /-- The space is not anticompact. -/
  notAnticompact : ¬AnticompactSpace X
  /-- The space is not Hausdorff. -/
  notT2 : ¬T2Space X
  /-- The space is not locally relatively compact. -/
  notLocRelCompact : ¬LocallyRelativelyCompactSpace X
  /-- The space is not strongly connected. -/
  notStronglyConnected : ¬StronglyConnectedSpace X
  /-- The space is not pseudocompact. -/
  notPseudocompact : ¬PseudocompactSpace X
  /-- The space is not path preconnected. -/
  notPathPreconnected : ¬PathPreconnectedSpace X
  /-- The space is not preconnected. -/
  notPreconnected : ¬PreconnectedSpace X
  /-- The space is not extremally disconnected. -/
  notExtremallyDisconnected : ¬ExtremallyDisconnected X
  /-- The space is not ultraconnected. -/
  notUltraconnected : ¬UltraconnectedSpace X
  /-- The space is not weakly locally compact. -/
  notWeaklyLocallyCompact : ¬WeaklyLocallyCompactSpace X
  /-- The space is not fully `T₄`. -/
  notFullyT4 : ¬FullyT4Space X
  /-- The space is not completely normal. -/
  notCompletelyNormal : ¬CompletelyNormalSpace X
  /-- The space is not compact. -/
  notCompact : ¬CompactSpace X
  /-- The space is meagre. -/
  meagre : IsMeagre (Set.univ : Set X)
  /-- The space fails the countable chain condition. -/
  notCCC : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable)
  /-- The space is not second countable. -/
  notSecondCountable : ¬SecondCountableTopology X
  /-- The space is not simply connected. -/
  notSimplyConnected : ¬SimplyConnectedSpace X
  /-- The space has no nontrivial convergent sequence. -/
  notHasNontrivialSeq : ¬HasNontrivialConvergentSequence X
  /-- The space is not limit point compact. -/
  notLimitPointCompact : ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))
  /-- The space is not Alexandrov discrete. -/
  notAlexandrov : ¬AlexandrovDiscrete X
  /-- The space is not contractible. -/
  notContractible : ¬ContractibleSpace X
  /-- The space is not countably compact. -/
  notCountablyCompact : ¬CountablyCompactSpace X
  /-- The space lacks the fixed-point property. -/
  notFixedPointProperty : ¬FixedPointProperty X
  /-- The space is not Baire. -/
  notBaire : ¬BaireSpace X
  /-- The space is not core-compact. -/
  notCoreCompact : ¬CoreCompactSpace X
  /-- The space is not `σ`-compact. -/
  notSigmaCompact : ¬SigmaCompactSpace X
  /-- The space is not Fréchet–Urysohn. -/
  notFrechetUrysohn : ¬FrechetUrysohnSpace X
  /-- The space is not scattered. -/
  notScattered : ¬ScatteredSpace X
  /-- The space is not locally compact. -/
  notLocallyCompact : ¬LocallyCompactSpace X
  /-- The space is not `σ`-locally compact. -/
  notSigmaLocallyCompact : ¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)
  /-- The cardinality is at least `𝔠`. -/
  card_ge_continuum : ¬(Cardinal.mk X < Cardinal.continuum)
  /-- The space is not countably tight. -/
  notCountablyTight : ¬CountablyTightSpace X
  /-- The space is not a P-space. -/
  notPSpace : ¬PSpace X
  /-- The space is not locally path connected. -/
  notLocallyPathConnected : ¬LocallyPathConnectedSpace X
  /-- The space is not sequential. -/
  notSequential : ¬SequentialSpace X
  /-- The space is not locally connected. -/
  notLocallyConnected : ¬LocallyConnectedSpace X
  /-- The space is not sequentially compact. -/
  notSeqCompact : ¬SeqCompactSpace X
  /-- The space is not radial. -/
  notRadial : ¬RadialSpace X
  /-- The cardinality strictly exceeds `2 ^ 𝔠`. -/
  card_gt_two_pow_continuum : ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)
  /-- The cardinality differs from `𝔠`. -/
  card_ne_continuum : ¬(Cardinal.mk X = Cardinal.continuum)

/-- The rigid envelope of `DoubleUltrafilter.Space` witnesses `Profile`. -/
public theorem exists_space : ∃ (X : Type) (_ : TopologicalSpace X), Profile X :=
  ⟨Y, inferInstance, {
    rigid := inferInstance
    seqDisc := inferInstance
    uniqueSeqLim := inferInstance
    containsBetaNat := inferInstance
    sober := inferInstance
    wellFiltered := wellFilteredSpace_of_soberSpace
    notCoherent := bad
    notKC := notKC
    notKCSquare := notSquare
    notAnticompact := notAnti
    notT2 := notHaus
    notLocRelCompact := notRelative
    notStronglyConnected := fun _ ↦ notConnected (Z := D) inferInstance
    notPseudocompact := notPseudo
    notPathPreconnected := fun _ ↦ notConnected (Z := D) inferInstance
    notPreconnected := notConnected
    notExtremallyDisconnected :=
      notExtremal (WithOrigins.chart false (pure 0) : D)
    notUltraconnected := fun _ ↦ notConnected (Z := D) inferInstance
    notWeaklyLocallyCompact := notWeak
    notFullyT4 := fun _ ↦ notHaus inferInstance
    notCompletelyNormal := fun _ ↦ notHaus inferInstance
    notCompact := fun _ ↦ notLindelof (Z := D) inferInstance
    meagre := meagre
    notCCC := notCCC
    notSecondCountable := fun _ ↦ notLindelof (Z := D) inferInstance
    notSimplyConnected := fun _ ↦ notConnected (Z := D) inferInstance
    notHasNontrivialSeq :=
      CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
    notLimitPointCompact := notLimitPointCompact
    notAlexandrov := fun h ↦ notHaus (by have := h; infer_instance)
    notContractible := fun _ ↦ notConnected (Z := D) inferInstance
    notCountablyCompact := notCountablyCompact
    notFixedPointProperty := fun _ ↦
      notConnected (Z := D) PolishSpaces.fixedPointProperty_preconnected
    notBaire := notBaire
    notCoreCompact := notCore
    notSigmaCompact := fun _ ↦ notLindelof (Z := D) inferInstance
    notFrechetUrysohn := fun _ ↦
      notCountablyTight (Z := D) CompactHausdorff.sequential_countablyTight
    notScattered := Apex.notScattered node treeEmbedding crowded
    notLocallyCompact := fun _ ↦ notWeak (Z := D) inferInstance
    notSigmaLocallyCompact := fun h ↦ notWeak (Z := D) h.2
    card_ge_continuum := ((Cardinal.cantor _).trans huge).le.not_gt
    notCountablyTight := notCountablyTight
    notPSpace := fun _ ↦
      notAnti (CountableClosed.anticompact fun _ hc ↦ PSpace.isClosed_of_countable hc)
    notLocallyPathConnected := Apex.notLocPathConnected node treeEmbedding crowded
    notSequential := fun _ ↦
      notCountablyTight (Z := D) CompactHausdorff.sequential_countablyTight
    notLocallyConnected := Apex.notLocallyConnected node treeEmbedding crowded
    notSeqCompact := fun _ ↦ notCountablyCompact (Z := D) inferInstance
    notRadial := containsBetaNat_not_radialSpace
    card_gt_two_pow_continuum := huge.not_ge
    card_ne_continuum := ((Cardinal.cantor _).trans huge).ne'
  }⟩

end TopologyByExample.RigidDoubleUltrafilter
