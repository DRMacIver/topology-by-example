/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.OpenProblems.AlphaImplications
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Theorems.BorelSelectionImages
public import TopologyByExample.Theorems.CohenAndRandomTopology
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.CompletelyNormalTightness
public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
public import TopologyByExample.Theorems.HittingPrinciples
public import TopologyByExample.Theorems.MillerProductPrinciples
public import TopologyByExample.Theorems.QSetExtent
public import TopologyByExample.Theorems.TopologicalAlternatives
public import TopologyByExample.Theorems.TowerTreeCompactum

/-!
# Topological properties of universes: definitions

Each of the 27 statements of `notes/forcing/universe-properties.yaml` is a proposition of the
namespace `UniverseProperty`, named by its code. For each statement that the library or the
catalogue of open problems already has, a theorem relates the two. The statement in the catalogue
is often the negation. The principles of `notes/forcing/universe-principles.yaml` are named in the
namespace `UniversePrinciple`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace Topology

namespace TopologyByExample.UniverseProperty

open OpenProblems OpenProblems.FrontierMined

/-- The countable chain condition. -/
@[expose] def Ccc (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

/-! ### Properties with a cardinal or combinatorial translation -/

/-- Every nonmetrizable dyadic compactum contains a copy of `βℕ`. -/
@[expose] def BN : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → DyadicSpace X →
    ¬MetrizableSpace X → ContainsBetaNat X

/-- Every extremally disconnected closed subspace of a separable compact Hausdorff space is
ccc. -/
@[expose] def X : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [SeparableSpace Y] (F : Set Y),
    IsClosed F → ExtremallyDisconnected F → Ccc F

/-- Every sequentially compact dyadic compactum is metrizable. -/
@[expose] def D : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [DyadicSpace X], SeqCompactSpace X → MetrizableSpace X

/-- Every countably compact, separable, first countable, locally compact, normal Hausdorff space
of size at most `ℵ₁` is compact. -/
@[expose] def C : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X] [NormalSpace X] [SeparableSpace X]
    [FirstCountableTopology X] [LocallyCompactSpace X],
    #X ≤ ℵ₁ → CountablyCompactSpace X → CompactSpace X

/-- Every Lindelöf space of size at most `ℵ₁` is Hurewicz. -/
@[expose] def Hu : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [LindelofSpace X], #X ≤ ℵ₁ → SelectionPrinciples.Hurewicz X

/-- Every Lindelöf space of size at most `ℵ₁` is Menger. -/
@[expose] def Me : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [LindelofSpace X], #X ≤ ℵ₁ →
    CoverGames.Wins .point .fin .sequence X

/-- Every Lindelöf space of size at most `ℵ₁` is Rothberger. -/
@[expose] def R : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [LindelofSpace X], #X ≤ ℵ₁ →
    CoverGames.Wins .point .one .sequence X

/-- Every crowded separable metrizable space of size at most `ℵ₁` is meagre in itself. -/
@[expose] def M : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [MetrizableSpace X] [SeparableSpace X],
    ¬HasIsolatedPoint X → #X ≤ ℵ₁ → IsMeagre (univ : Set X)

/-- Every separable, first countable, locally compact, normal Hausdorff space of size at most `ℵ₁`
has countable extent. -/
@[expose] def E : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X] [NormalSpace X] [SeparableSpace X]
    [FirstCountableTopology X] [LocallyCompactSpace X],
    #X ≤ ℵ₁ → ∀ D : Set X, IsClosed D → IsDiscrete D → D.Countable

/-- Every metrizable Rothberger space is countable. -/
@[expose] def Z : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [MetrizableSpace X],
    CoverGames.Wins .point .one .sequence X → Countable X

/-- Every ccc Corson compactum is metrizable. -/
@[expose] def Co : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CorsonCompactSpace X → Ccc X → MetrizableSpace X

/-- Every linearly ordered ccc space is separable. -/
@[expose] def O : Prop :=
  ∀ (X : Type) [TopologicalSpace X], (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) →
    Ccc X → SeparableSpace X

/-- Every uncountable space with the cofinite topology has a nonconstant path. -/
@[expose] def Pa : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [HasCofiniteTopology X], Uncountable X →
    ¬TotallyPathDisconnectedSpace X

/-! ### Properties known through consistency results in each direction -/

/-- Every perfectly normal compact Hausdorff space is separable. -/
@[expose] def L : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → PerfectlyNormalSpace X →
    SeparableSpace X

/-- Every perfectly normal countably compact space is compact. No separation axiom is assumed. -/
@[expose] def N : Prop :=
  ∀ (X : Type) [TopologicalSpace X], PerfectlyNormalSpace X → CountablyCompactSpace X →
    CompactSpace X

/-- Every hereditarily separable compact Hausdorff space is perfectly normal. -/
@[expose] def K : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] [HereditarilySeparableSpace X],
    PerfectlyNormalSpace X

/-- Every compact Hausdorff space of size at most `𝔠` is sequentially compact. -/
@[expose] def T : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → #X ≤ 𝔠 → SeqCompactSpace X

/-- Every countably tight compact Hausdorff space is sequential. -/
@[expose] def A : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → CountablyTightSpace X →
    SequentialSpace X

/-- Every completely normal compact Hausdorff space is sequentially compact. -/
@[expose] def B : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → CompletelyNormalSpace X →
    SeqCompactSpace X

/-- Every separable completely normal compact Hausdorff space is countably tight. -/
@[expose] def J : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeparableSpace X]
    [CompletelyNormalSpace X], CountablyTightSpace X

/-- Every separable sequentially compact compact Hausdorff space has size at most `𝔠`. -/
@[expose] def V : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeparableSpace X]
    [SeqCompactSpace X], #X ≤ 𝔠

/-- Every infinite compact Hausdorff space contains a copy of `βℕ`, a point of countable
`π`-character or a nontrivial convergent sequence. -/
@[expose] def I : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    ContainsBetaNat X ∨ (∃ x : X, topPiCharacterAt X x ≤ (ℵ₀ : Cardinal.{0})) ∨
    HasNontrivialConvergentSequence X

/-- Every completely normal Corson compactum is hereditarily paracompact. -/
@[expose] def Hp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → CompletelyNormalSpace X →
    CorsonCompactSpace X → HereditarilyParacompactSpace X

/-- Every normal first countable `T₁` space is `ℵ₁`-collectionwise Hausdorff: the points of each
closed discrete set of size at most `ℵ₁` have disjoint neighbourhoods. -/
@[expose] def F : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X → FirstCountableTopology X →
    ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ (ℵ₁ : Cardinal.{0}) →
      ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
        Pairwise (fun x y ↦ Disjoint (U x) (U y))

/-- The product of two Menger subspaces of the real line is Menger. -/
@[expose] def Mp : Prop :=
  ∀ X Y : Set ℝ, IsMengerSpace X → IsMengerSpace Y → IsMengerSpace (↥X × ↥Y)

/-- Every `α₂` space is `α₁`. -/
@[expose] def Al : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Alpha.Space .two X → Alpha.Space .one X

/-- Every autohomeomorphism of `βℕ ∖ ℕ` is induced by a bijection between cofinite subsets of
`ℕ`. -/
@[expose] def Tr : Prop :=
  ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h

/-! ### Comparison with the statements of the library and the catalogue -/

/-- `BN` is the negation of the catalogue's statement. -/
theorem BN_iff_catalogue :
    BN ↔ ¬CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic := by
  simp only [BN, CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic]
  exact ⟨fun h ⟨X, _, hc, hb, hd, hm, h2⟩ ↦ hb (h X hc h2 hd hm),
    fun h X _ hc h2 hd hm ↦ by_contra fun hb ↦ h ⟨X, _, hc, hb, hd, hm, h2⟩⟩

/-- `D` is the library's statement. -/
theorem D_iff_library : D ↔ TopologicalAlternatives.DyadicMetrizability := Iff.rfl

/-- `C` is the library's statement. -/
theorem C_iff_library : C ↔ SmallNormalCompactness := Iff.rfl

/-- `R` is the library's statement. -/
theorem R_iff_library : R ↔ TopologicalAlternatives.SmallLindelofRothberger := Iff.rfl

/-- `M` is the library's statement. -/
theorem M_iff_library : M ↔ TopologicalAlternatives.SmallCrowdedMeagre := Iff.rfl

/-- `E` is the library's statement. -/
theorem E_iff_library : E ↔ SmallNormalExtent := Iff.rfl

/-- `Z` is the library's statement. -/
theorem Z_iff_library : Z ↔ TopologicalAlternatives.MetrizableRothbergerCountable := Iff.rfl

/-- `Co` is the negation of the catalogue's statement. -/
theorem Co_iff_catalogue : Co ↔ ¬Curated100Frontier7198 := by
  simp only [Co, Curated100Frontier7198]
  exact ⟨fun h ⟨X, _, hc, hs, hm⟩ ↦ hm (h X hc hs),
    fun h X _ hc hs ↦ by_contra fun hm ↦ h ⟨X, _, hc, hs, hm⟩⟩

/-- `O` is the library's statement. -/
theorem O_iff_library : O ↔ TopologicalAlternatives.OrderedSeparable := Iff.rfl

/-- `O` is the negation of the catalogue's statement. -/
theorem O_iff_catalogue : O ↔ ¬Curated100Frontier10084 := by
  simp only [O, Curated100Frontier10084]
  exact ⟨fun h ⟨X, _, hs, ho, hn⟩ ↦ hn (h X ho hs),
    fun h X _ ho hs ↦ by_contra fun hn ↦ h ⟨X, _, hs, ho, hn⟩⟩

/-- A `T₀` perfectly normal space is Hausdorff. -/
private theorem t2Space_of_t0 {X : Type*} [TopologicalSpace X] [T0Space X]
    [PerfectlyNormalSpace X] : T2Space X := by
  have : R0Space X := ⟨⟨fun x y h ↦ by
    by_contra hn
    rw [specializes_iff_forall_open] at hn
    push Not at hn
    obtain ⟨U, hU, hx, hy⟩ := hn
    obtain ⟨V, hV, hVU⟩ := isGδ_iff_eq_iInter_nat.mp
      (PerfectlyNormalSpace.closed_gdelta hU.isClosed_compl)
    have hxV : x ∉ ⋂ n, V n := hVU ▸ fun h ↦ h hx
    obtain ⟨n, hn⟩ := not_forall.mp fun h ↦ hxV (mem_iInter.mpr h)
    exact hn (h.mem_open (hV n) (mem_iInter.mp (hVU ▸ hy) n))⟩⟩
  have : T1Space X := inferInstance
  infer_instance

/-- `L` is the negation of the catalogue's statement, which does not ask for a Hausdorff space.
The points of a perfectly normal space with the same neighbourhoods can be identified. -/
theorem L_iff_catalogue : L ↔ ¬OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  refine ⟨fun h ⟨X, _, hp, hs, hc⟩ ↦ hs ?_,
    fun h X _ hc _ hp ↦ by_contra fun hs ↦ h ⟨X, _, hp, hs, hc⟩⟩
  have : PerfectlyNormalSpace (SeparationQuotient X) := ⟨fun S hS ↦ by
    obtain ⟨V, hV, hVS⟩ := isGδ_iff_eq_iInter_nat.mp (PerfectlyNormalSpace.closed_gdelta
      (hS.preimage SeparationQuotient.continuous_mk))
    refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ SeparationQuotient.mk '' V n,
      fun n ↦ SeparationQuotient.isOpenMap_mk _ (hV n), ?_⟩
    ext y
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk y
    have hx : SeparationQuotient.mk x ∈ S ↔ x ∈ ⋂ n, V n := by rw [← hVS]; rfl
    rw [hx, mem_iInter, mem_iInter]
    refine forall_congr' fun n ↦ ⟨mem_image_of_mem _, ?_⟩
    rintro ⟨z, hz, hzx⟩
    exact ((SeparationQuotient.mk_eq_mk.mp hzx).mem_open_iff (hV n)).mp hz⟩
  obtain ⟨s, hs, hd⟩ := h (SeparationQuotient X) inferInstance t2Space_of_t0 this
  refine ⟨Function.surjInv SeparationQuotient.surjective_mk '' s, hs.image _,
    dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_⟩
  obtain ⟨_, ⟨z, hz, rfl⟩, hy⟩ := hd.inter_open_nonempty (SeparationQuotient.mk '' U)
    (SeparationQuotient.isOpenMap_mk _ hU) ⟨_, x, hx, rfl⟩
  refine ⟨_, ((SeparationQuotient.mk_eq_mk.mp ?_).mem_open_iff hU).mp hz, _, hy, rfl⟩
  exact (Function.surjInv_eq SeparationQuotient.surjective_mk _).symm

/-- `N` is the negation of the catalogue's statement. -/
theorem N_iff_catalogue : N ↔ ¬OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  simp only [N, OtherPropsFrontier10T6AndNotCompactAndCountCompact]
  exact ⟨fun h ⟨X, _, hp, hc, hs⟩ ↦ hc (h X hp hs),
    fun h X _ hp hs ↦ by_contra fun hc ↦ h ⟨X, _, hp, hc, hs⟩⟩

/-- `K` is the library's statement. -/
theorem K_iff_library : K ↔ TopologicalAlternatives.HereditarilySeparablePerfectlyNormal := Iff.rfl

/-- `T` is the library's statement. -/
theorem T_iff_library : T ↔ TopologicalAlternatives.ContinuumSizeSequences :=
  ⟨fun h X _ hc h2 hx ↦ h X hc h2 hx, fun h X _ _ _ hx ↦ h X hx⟩

/-- `T` is the negation of the catalogue's statement. -/
theorem T_iff_catalogue : T ↔ ¬CompactHausdorffFrontierCardAtMostCNotSeqCompact := by
  simp only [T, CompactHausdorffFrontierCardAtMostCNotSeqCompact]
  exact ⟨fun h ⟨X, _, hc, h2, hx, hs⟩ ↦ hs (h X hc h2 hx),
    fun h X _ hc h2 hx ↦ by_contra fun hs ↦ h ⟨X, _, hc, h2, hx, hs⟩⟩

/-- `A` is the negation of the catalogue's statement. -/
theorem A_iff_catalogue : A ↔ ¬ChZfcBoundary02NotSequentialAndCountTight := by
  simp only [A, ChZfcBoundary02NotSequentialAndCountTight]
  exact ⟨fun h ⟨X, _, hc, h2, hs, ht⟩ ↦ hs (h X hc h2 ht),
    fun h X _ hc h2 ht ↦ by_contra fun hs ↦ h ⟨X, _, hc, h2, hs, ht⟩⟩

/-- `B` is the negation of the catalogue's statement. -/
theorem B_iff_catalogue : B ↔ ¬ChZfcBoundary05NotSeqCompactAndT5 := by
  simp only [B, ChZfcBoundary05NotSeqCompactAndT5]
  exact ⟨fun h ⟨X, _, hc, h2, hs, ht⟩ ↦ hs (h X hc h2 ht),
    fun h X _ hc h2 ht ↦ by_contra fun hs ↦ h ⟨X, _, hc, h2, hs, ht⟩⟩

/-- `J` is the library's statement. -/
theorem J_iff_library : J ↔ SeparableCompletelyNormalTightness := Iff.rfl

/-- `V` is the library's statement. -/
theorem V_iff_library : V ↔ SeparableSeqCompactCardinality := Iff.rfl

/-- `I` is the catalogue's statement. -/
theorem I_iff_catalogue :
    I ↔ PearlTopologyProceedings1.PearlC52CompactContainsBetaNatOrPiCharOrConvSeq := Iff.rfl

/-- `Hp` is the negation of the catalogue's statement. -/
theorem Hp_iff_catalogue : Hp ↔ ¬ChFrontier24NotHparAndT5AndCorson := by
  simp only [Hp, ChFrontier24NotHparAndT5AndCorson]
  exact ⟨fun h ⟨X, _, hc, h2, hp, hn, hx⟩ ↦ hp (h X hc h2 hn hx),
    fun h X _ hc h2 hn hx ↦ by_contra fun hp ↦ h ⟨X, _, hc, h2, hp, hn, hx⟩⟩

/-- `F` is the catalogue's statement. -/
theorem F_iff_catalogue :
    F ↔ Opit1SetTheoretic.WatsonDiamondAllStationaryNormalFcAlephOneCwh := Iff.rfl

/-- `Mp` is the catalogue's statement. -/
theorem Mp_iff_catalogue : Mp ↔ SelectionAndReals.MengerConsistentlyProductive := Iff.rfl

/-- `Al` is the catalogue's statement. -/
theorem Al_iff_catalogue : Al ↔ AlphaImplications.twoOne := Iff.rfl

end TopologyByExample.UniverseProperty

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics

/-! ### Set-theoretic principles -/

/-- Jensen's diamond principle on `ω₁`. -/
@[expose] def Dia : Prop := OrdinalCombinatorics.Diamond

/-- Diamond for all stationary systems. -/
@[expose] def DS : Prop := OrdinalCombinatorics.DiamondForStationarySystems

/-- `𝔱 = 𝔠`. -/
@[expose] def TC : Prop := towerNumber = 𝔠

/-- `𝔠 = ℵ₂`. -/
@[expose] def C2 : Prop := 𝔠 = (ℵ_ 2 : Cardinal.{0})

/-- The proper forcing axiom. -/
@[expose] def PF : Prop := SetTheory.PFA

/-- The open colouring axiom. -/
@[expose] def OC : Prop := SetTheory.OCA

/-- The open colouring axiom for sets of reals of size `ℵ₁`. -/
@[expose] def O1 : Prop := SetTheory.OCAAleph1

/-- There is an increasing `ω₁`-tower whose club posets are ccc. -/
@[expose] def NT : Prop := OrdinalCombinatorics.ExistsNSVTower

/-- There is an increasing `ω₁`-tower whose club posets are `σ`-centred. -/
@[expose] def NS : Prop := OrdinalCombinatorics.ExistsSigmaCentredNSVTower

/-- The combinatorial principle of the Cohen model about two columns. -/
@[expose] def CT : Prop := CompactHausdorff.Cohen.Hypothesis

/-- The reaping principle of the Miller model. -/
@[expose] def MR : Prop := SelectionPrinciples.MillerReaping

/-- The grouping principle of the Miller model. -/
@[expose] def MG : Prop := SelectionPrinciples.MillerGrouping

/-- The approximation principle of the Miller model. -/
@[expose] def MB : Prop := SelectionPrinciples.MillerApproximation

/-- The small hitting principle of the Laver model. -/
@[expose] def SH : Prop := Alpha.SmallHitting

/-- The existence of a normal binary Souslin tree. -/
@[expose] def SouslinTree : Prop := SuslinLine.ExistsBinarySouslinTree

/-- Martin's axiom at `ℵ₁`. -/
@[expose] def MA1 : Prop := SetTheory.MartinsAxiomKappa ℵ₁

/-- Martin's axiom for `σ`-centred posets below `𝔠`. -/
@[expose] def MASigmaCentred : Prop := SetTheory.MartinsAxiomSigmaCentredFull

/-- The Borel conjecture. -/
@[expose] def BC : Prop := SelectionPrinciples.BorelConjecture

end TopologyByExample.UniversePrinciple
