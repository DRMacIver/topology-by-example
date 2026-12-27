/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoreCoverage
public import TopologyByExample.Cardinals.TinyBundle003
public import TopologyByExample.Forcing.CountablePower.Sentence
public import TopologyByExample.Forcing.LargeCardinals.SupercompactCardinals
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Theorems.BabelCubeRefinement
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Newly admitted frontier questions

`tools/expand_open_problems.py` appends statements here. The other files in this directory
group earlier questions by subject and named space.
Some space and cardinal imports are consolidated through bundled modules.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

/-- A first-countable space above the continuum with small cellularity and Lindelöf degree
[Topology by Example, the Classic Six, order 01122102; Type A (ZFC)]. Is there an infinite
first-countable Hausdorff space X with c(X) = L(X) = 𝔠 < d(X) = w(X) = |X|? -/
def FirstCountableSmallCellularityAndDegree : Prop :=
  TopologyByExample.Cardinals.Coverage.Realised TopologyByExample.Cardinals.Coverage.smallDegree

/-- Formalising a large countable power at ℵω from a supercompact cardinal [Topology by Example,
the Classic Six, the 32 orders excluded by the countable power bound; Type B (Conditional)]. Given
a countable transitive model of ZFC with a supercompact cardinal, construct a countable transitive
model of ZFC satisfying CH, 2^ℵ₁ = ℵ₂ and (ℵω)^ℵ₀ ≥ ℵ_(ω+3). -/
def ModelWithLargeCountablePowerAtAlephOmega : Prop :=
  (∃ M : TopologyByExample.Forcing.CTM.{0},
    ∃ κ, TopologyByExample.Forcing.IsSupercompactIn M.carrier κ) →
  ∃ N : TopologyByExample.Forcing.CTM.{0}, TopologyByExample.Forcing.CHIn N.carrier ∧
    TopologyByExample.Forcing.HasInjectionIn N.carrier
      (TopologyByExample.Forcing.TransitiveModel.powersetIn N.carrier
        (TopologyByExample.Forcing.aleph1In N.carrier))
      (TopologyByExample.Forcing.aleph2In N.carrier) ∧
    TopologyByExample.Forcing.Singular.CountablePowerIn N.carrier 3

/-- Formalising a Stone–Čech remainder of small π-character [Topology by Example, the Stone–Čech
remainder of the natural numbers; Type C (Consistency)]. Can one certify a model of ZFC in which
πχ(ℕ*) < 𝔠? -/
def SmallRemainderPiCharacter : Prop :=
  TopologyByExample.Cardinals.piCharacter TopologyByExample.StoneCechRemainder < (𝔠 :
    Cardinal.{0})

/-- Small tightness in the countable power of the real cofinite fan [Topology by Example, the
countable power of the real cofinite fan; Type C (Consistency)]. Is there a model of ZFC in which
t(R^ℕ) < 𝔠 for the real cofinite fan R? -/
def SmallCofiniteFanPowerTightness : Prop :=
  TopologyByExample.Cardinals.tightness (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)
    <
    (𝔠 : Cardinal.{0})

/-- Formalising two π-weights for the countable rigid tree layer [Topology by Example, the tree
layer and its attachments to the continuum power of the naturals and βℕ; Type C (Consistency)].
Can one certify a model with ℵ₁ < 𝔠 in which two admissible choices of ultrafilters for the tree
layer yield π-weights ℵ₁ and 𝔠 respectively? -/
def TreeLayerTwoPiWeights : Prop :=
  ℵ₁ < (𝔠 : Cardinal.{0}) ∧
    TopologyByExample.Cardinals.Standard.AdmitsTreePiWeight ℵ₁ ∧
    TopologyByExample.Cardinals.Standard.AdmitsTreePiWeight 𝔠

/-- Formalising two threshold cofinalities for the ordinal fan [Topology by Example, the character
and weight of the ordinal fan; Type C (Consistency)]. Can one certify a model with 2^ℵ₁ = ℵ₂ and
two choices of enumerations for the ordinal fan whose threshold orders have cofinalities ℵ₁ and ℵ₂
respectively? -/
def TwoOrdinalFanCofinalities : Prop :=
  2 ^ (ℵ₁ : Cardinal.{0}) = Cardinal.aleph 2 ∧
    TopologyByExample.Cardinals.Standard.AdmitsOrdinalFanCof ℵ₁ ∧
    TopologyByExample.Cardinals.Standard.AdmitsOrdinalFanCof (Cardinal.aleph 2)

/-- Formalising two extents for the square and countable power of Novák’s space [Topology by
Example, Novák’s space and the cofinite extension; Type A (ZFC)]. Can one make two admissible
selections in Novák’s construction, one giving extent ℵ₀ both in the square and in the countable
power, and the other giving extent 𝔠 in both? -/
def NovakTwoExtentPairs : Prop :=
  TopologyByExample.Cardinals.Standard.AdmitsNovakExtents ℵ₀ ℵ₀ ∧
    TopologyByExample.Cardinals.Standard.AdmitsNovakExtents 𝔠 𝔠

/-- Bounding character in the countable modification of Novák’s space [Topology by Example, the
countable tightness modification of Novák’s space; Type A (ZFC)]. Does every admissible selection
in Novák’s construction give χ(T) ≤ 2^𝔠? -/
def TightNovakCharacterBound : Prop :=
  ∀ f, TopologyByExample.Cardinals.Standard.NovakSelection f →
    let X := ↥(TopologyByExample.NovakAccumulation.principals ∪ Set.range f)
    TopologyByExample.Cardinals.character (TopologyByExample.CountableModification X) ≤ 2 ^ 𝔠

/-- Isolating points in the countable modification of Novák’s space [Topology by Example, the
countable tightness modification of Novák’s space; Type A (ZFC)]. For every admissible selection
in Novák’s construction, is each point of T a countable intersection of open sets? -/
def TightNovakCountablePseudocharacter : Prop :=
  ∀ f, TopologyByExample.Cardinals.Standard.NovakSelection f →
    let X := ↥(TopologyByExample.NovakAccumulation.principals ∪ Set.range f)
    TopologyByExample.Cardinals.pseudocharacter (TopologyByExample.CountableModification X) = ℵ₀

/-- Single compact open finite-factor splitting for disconnected second-countable spectral spaces
[Topology by Example, Babel cube Brouwer-type characterisation; Type A (ZFC)]. Let X be a nonempty
second-countable spectral space in which every single compact open subset depends on a finite T0
direct factor of X. Must every finite family of compact open subsets of X depend on a single
finite T0 direct factor (equivalently, must X be homeomorphic to a countable product of nonempty
finite T0 spaces)? -/
def SingleCompactOpenFactorSplitting : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [Nonempty X] [SecondCountableTopology X] [SpectralSpace X],
      TopologyByExample.BabelCubeRefinement.DependsOnSingleFiniteFactor X →
      TopologyByExample.BabelCubeBrouwer.DependsOnFiniteFactor X

/-- Single compact open characterisation of the Babel cube [Topology by Example, Babel cube
Brouwer-type characterisation; Type A (ZFC)]. Let X be a nonempty second-countable spectral space
in which every single compact open subset depends on a finite T0 direct factor of X and every
nonempty finite T0 space is a direct factor of X. Must X be homeomorphic to the Babel cube? -/
def BabelCubeSingleFactorCharacterisation : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [Nonempty X] [SecondCountableTopology X] [SpectralSpace X],
      TopologyByExample.BabelCubeRefinement.DependsOnSingleFiniteFactor X →
      TopologyByExample.FinitePoset.Refinement.AllFactors X →
      Nonempty (X ≃ₜ TopologyByExample.BabelCube)

/-- Uniquely homogeneous biconnected space without a dispersion point [Topology by Example, Lipham
spaces study (biconnected T1 spaces without a dispersion point); Type A (ZFC)]. Does there exist a
nondegenerate T1 biconnected space without a dispersion point that is uniquely homogeneous, that
is, in which for any two points x and y exactly one homeomorphism carries x to y? -/
def LiphamUniquelyHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧ Nontrivial X ∧
    TopologyByExample.BiconnectedSpace X ∧ ¬TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.UniquelyHomogeneousSpace X

/-- Biconnected Hausdorff Boolean topological group [Topology by Example, Lipham spaces study
(uniquely homogeneous examples); Type A (ZFC)]. Does there exist a nontrivial Hausdorff
topological group of exponent 2 (a Boolean group) that is biconnected? -/
def BiconnectedBooleanGroup : Prop :=
  ∃ (G : Type) (_ : TopologicalSpace G) (_ : AddCommGroup G), IsTopologicalAddGroup G ∧
    T2Space G ∧ Nontrivial G ∧ TopologyByExample.BiconnectedSpace G ∧ ∀ x : G, x + x = 0

/-- Countably compact Hausdorff biconnected space without a dispersion point [Topology by Example,
Lipham spaces study (compactness-type properties); Type A (ZFC)]. Does there exist a nondegenerate
countably compact Hausdorff biconnected space without a dispersion point? -/
def LiphamCountablyCompactHausdorff : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ Nontrivial X ∧
    TopologyByExample.BiconnectedSpace X ∧ ¬TopologyByExample.HasDispersionPoint X ∧
    CountablyCompactSpace X

end TopologyByExample.OpenProblems.FrontierMined
