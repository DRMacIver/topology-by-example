/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Forcing.AlphaModels.HittingSubfamilies
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamond
public import TopologyByExample.Forcing.ConvergenceModels.TowerFamily
public import TopologyByExample.Forcing.OstaszewskiTrees.CompactBridge
public import TopologyByExample.Forcing.TreeNormality.Unpredictable
public import TopologyByExample.OpenProblems.Conditional.EfimovSplittingTower
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Null
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Theorems.BorelSelectionImages
public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.FanGuessing.Guessing
public import TopologyByExample.Theorems.HittingPrinciples
public import TopologyByExample.Theorems.MillerProductPrinciples
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SplittingCompacta.Supports
public import TopologyByExample.Theorems.UniverseProperties.ClubDominating
public import TopologyByExample.Theorems.UniverseProperties.MartinTower
public import TopologyByExample.Theorems.UniverseProperties.MonotoneFreeInjection
public import TopologyByExample.Theorems.UniverseProperties.SplittingColumns
public import TopologyByExample.Theorems.UniverseProperties.TowerTree
public import TopologyByExample.Theorems.UniverseProperties.TowerlessCompactum

/-!
# Topological properties of universes: principles

The principles of `notes/forcing/universe-principles.yaml`, each a proposition of the namespace
`UniversePrinciple` named by its code. They are axioms, values of cardinals and combinatorial or
topological statements which decide some of the properties of `UniverseProperty`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace Topology

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics OrdinalCombinatorics

/-! ### Axioms and trees -/

/-- Jensen's diamond principle on `ω₁`. -/
@[expose] def Dia : Prop := OrdinalCombinatorics.Diamond

/-- Diamond for all stationary systems. -/
@[expose] def DS : Prop := OrdinalCombinatorics.DiamondForStationarySystems

/-- The proper forcing axiom. -/
@[expose] def PF : Prop := SetTheory.PFA

/-- The open colouring axiom. -/
@[expose] def OC : Prop := SetTheory.OCA

/-- The open colouring axiom for sets of reals of size `ℵ₁`. -/
@[expose] def O1 : Prop := SetTheory.OCAAleph1

/-- Martin's axiom at `ℵ₁`. -/
@[expose] def MA1 : Prop := SetTheory.MartinsAxiomKappa ℵ₁

/-- Martin's axiom for `σ`-centred posets below `𝔠`. -/
@[expose] def MASigmaCentred : Prop := SetTheory.MartinsAxiomSigmaCentredFull

/-- The Borel conjecture. -/
@[expose] def BC : Prop := SelectionPrinciples.BorelConjecture

/-- The existence of a normal binary Souslin tree. -/
@[expose] def SouslinTree : Prop := SuslinLine.ExistsBinarySouslinTree

/-! ### Values of cardinals -/

/-- `𝔱 = 𝔠`. -/
@[expose] def TC : Prop := towerNumber = 𝔠

/-- `𝔠 = ℵ₂`. -/
@[expose] def C2 : Prop := 𝔠 = (ℵ_ 2 : Cardinal.{0})

/-- `BE`: `𝔟 = 𝔠`. -/
@[expose] def BE : Prop := boundingNumber = 𝔠

/-- `NE`: `cov(𝒩) = 𝔠`. -/
@[expose] def NE : Prop := nullCoveringNumber = 𝔠

/-- `NU`: `non(𝒩) = ℵ₁`. -/
@[expose] def NU : Prop := nullUniformityNumber = ℵ₁

/-- `CN`: `cof(𝒩) = ℵ₁`. -/
@[expose] def CN : Prop := ConeSpaces.NullCofinalityAlephOne

/-- `SL`: some cardinal `κ` with `𝔰 ≤ κ < 𝔠` has a set of at most `κ` countable subsets which is
cofinal in all its countable subsets. -/
@[expose] def SL : Prop :=
  ∃ κ : Cardinal.{0}, splittingNumber ≤ κ ∧ κ < 𝔠 ∧ EfimovSplitting.CofinalCountable κ

/-! ### Towers -/

/-- There is an increasing `ω₁`-tower whose club posets are ccc. -/
@[expose] def NT : Prop := OrdinalCombinatorics.ExistsNSVTower

/-- There is an increasing `ω₁`-tower whose club posets are `σ`-centred. -/
@[expose] def NS : Prop := OrdinalCombinatorics.ExistsSigmaCentredNSVTower

/-- `NM`: there is a tower of Nyikos, Soukup and Veličković whose posets are `σ`-centred and
satisfy, after restriction to given sets of triples, Martin's axiom for `ℵ₁` dense sets. -/
@[expose] def NM : Prop := OrdinalCombinatorics.ExistsMartinNSVTower

/-- `NB`: there is no tower of length `ω₂`. -/
@[expose] def NB : Prop := ¬ExistsTowerOfLength (ℵ_ 2)

/-- `TF`: there is a large tower family. -/
@[expose] def TF : Prop := LargeTowerFamily

/-- `TT`: there is a tower tree with more than `𝔠` branches. -/
@[expose] def TT : Prop := ExistsTowerTree

/-- `DL`: some family of at most `𝔠` functions from `ω₁` to `ω₁` bounds every such function on a
club. -/
@[expose] def DL : Prop := NSVTowers.ClubDominatingContinuum

/-! ### Principles of the Cohen, Laver and Miller models -/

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

/-- `HS`: every `ω`-hitting family has a hitting subfamily of size at most `ℵ₁`. -/
@[expose] def HS : Prop := Alpha.SmallHittingSubfamilies

/-! ### Guessing and prediction -/

/-- `DP`: the splitting diamond. -/
@[expose] def DP : Prop := SplittingDiamond

/-- `FG`: the fan guessing principle. -/
@[expose] def FG : Prop := Capturing.FanGuessing

/-- `CD`: there is a countably compact dense system of neighbourhoods on `ω₁`. -/
@[expose] def CD : Prop := ExistsCompactDenseSystem

/-- `WS`: for each stationary set `S` and each prediction `G` from restrictions of functions to
initial segments there is a set `A` which is predicted stationarily often in `S`, for every
function. A restriction to the ordinals below `e` is given by `e` and a function, and `G` may depend
only on the values below `e`. -/
@[expose] def WS : Prop :=
  ∀ S : Set OmegaOne, IsStationary S → ∀ G : OmegaOne → (OmegaOne → OmegaOne) → Prop,
    (∀ e r s, EqOn r s (Iio e) → (G e r ↔ G e s)) →
    ∃ A : Set OmegaOne, ∀ r : OmegaOne → OmegaOne, IsStationary {e ∈ S | e ∈ A ↔ G e r}

/-- `UC`: some relation can be predicted on a stationary set, the negation of the unpredictability
principle. -/
@[expose] def UC : Prop := ¬CoherentNormality.UnpredictabilityPrinciple

/-! ### Splitting, sets of reals and ultrafilters -/

/-- `SC`: the splitting columns condition. -/
@[expose] def SC : Prop := SplittingColumns

/-- `LS`: there are at least `𝔠` reals, supported by countable sets, which split each other's
data. -/
@[expose] def LS : Prop := SplittingCompacta.SupportedSplitting

/-- `MF`: some injection from an uncountable set of reals into the reals is monotone on no
uncountable set. -/
@[expose] def MF : Prop := ExistsMonotoneFreeInjection

/-- `LC`: there is a space of Lindelöf cones. -/
@[expose] def LC : Prop := ConeSpaces.LindelofCones

/-- `SU`: there is a selective nonprincipal ultrafilter on the natural numbers in which every family
of at most `ℵ₁` members has a pseudointersection belonging to the ultrafilter. -/
@[expose] def SU : Prop :=
  ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ UltrafilterProperties.IsSelective U ∧
    ∀ F : Set (Set ℕ), #F ≤ (ℵ₁ : Cardinal.{0}) → (∀ A ∈ F, A ∈ U) →
      ∃ P ∈ U, ∀ A ∈ F, (P \ A).Finite

/-! ### Principles about topological spaces -/

/-- `OZ`: there is an Ostaszewski topology on the countable ordinals: Hausdorff, locally compact and
not compact, with all initial segments open, in which every closed set is compact or has a countable
complement. -/
@[expose] def OZ : Prop :=
  ∃ _ : TopologicalSpace OmegaOne, T2Space OmegaOne ∧ LocallyCompactSpace OmegaOne ∧
    NoncompactSpace OmegaOne ∧ (∀ a : OmegaOne, IsOpen (Iio a)) ∧
    ∀ C : Set OmegaOne, IsClosed C → IsCompact C ∨ Cᶜ.Countable

/-- `SR`: every separable completely normal compact Hausdorff space has countable spread. -/
@[expose] def SR : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → SeparableSpace X →
    CompletelyNormalSpace X → CountableSpread X

/-- `SZ`: every countably tight compact Hausdorff space of countable spread is hereditarily
Lindelöf. -/
@[expose] def SZ : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → CountablyTightSpace X →
    CountableSpread X → HereditarilyLindelofSpace X

/-- `KC`: every nonempty countably tight compact Hausdorff space has a point of character at most
`ℵ₁`. -/
@[expose] def KC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → CompactSpace X → T2Space X →
    CountablyTightSpace X → ∃ (x : X) (B : Set (Set X)), (𝓝 x).HasBasis (· ∈ B) id ∧
      #B ≤ (ℵ₁ : Cardinal.{0})

/-- `Fp`: every normal `T₁` space in which each point has character at most `ℵ₁` is
`ℵ₁`-collectionwise Hausdorff. -/
@[expose] def Fp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∀ x : X, ∃ B : Set (Set X), (𝓝 x).HasBasis (· ∈ B) id ∧ #B ≤ (ℵ₁ : Cardinal.{0})) →
    ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ (ℵ₁ : Cardinal.{0}) →
      ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
        Pairwise (fun x y ↦ Disjoint (U x) (U y))

/-- `SA`: every countably tight compact Hausdorff space is sequentially compact. -/
@[expose] def SA : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → CountablyTightSpace X →
    SeqCompactSpace X

end TopologyByExample.UniversePrinciple
