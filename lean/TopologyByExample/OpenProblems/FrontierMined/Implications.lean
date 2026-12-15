/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Implications and transfer questions

These statements belong to the research frontier catalogue in `OpenProblems.FrontierMined`.

The original catalogue was written by Antigravity (Google's AI model) with additions by
Claude (Anthropic's AI model). Codex (OpenAI's AI model) separated the statements into
modules under the direction of David R. MacIver, who reviews them and is responsible for them.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

/-- Does linearly orderable + hereditarily paracompact imply first countable without
compactness? [steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does
linearly orderable + hereditarily paracompact imply first countable without compactness? -/
def SharpnessLinearlyOrderableHparFirstCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) →
    HereditarilyParacompactSpace X → FirstCountableTopology X

/-- Is every metrizable zero-dimensional space linearly orderable (without compactness)?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Is every
metrizable zero-dimensional space linearly orderable (without compactness)? -/
def SharpnessMetrizableZdLinearlyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], MetrizableSpace X → ZeroDimensionalSpace X →
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder

/-- Does every separable metrizable biconnected space have a countable dispersion set?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does every
separable metrizable biconnected space have a countable dispersion set? -/
def SharpnessSeparableBiconnectedCountableDispersionSet : Prop :=
  ∀ (X : Type) [TopologicalSpace X], SeparableSpace X → MetrizableSpace X →
    BiconnectedSpace X → HasCountableDispersionSet X

/-- Does every completely metrizable biconnected space have a countable dispersion set?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does every
completely metrizable biconnected space have a countable dispersion set? -/
def SharpnessCompletelyMetrizableBiconnectedCountableDispersionSet : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsCompletelyMetrizableSpace X →
    BiconnectedSpace X → HasCountableDispersionSet X

/-- Does radial + ccc + Hausdorff imply |X| <= c without compactness? [steen-seebach-2e,
tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does radial + ccc + Hausdorff imply
|X| <= c without compactness? -/
def SharpnessCompactT2RadialCccCardLeCDropCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → RadialSpace X →
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) →
    CardinalityAtMostContinuum X

/-- Does Frechet-Urysohn + ccc + Hausdorff imply |X| <= c without compactness?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does
Frechet-Urysohn + ccc + Hausdorff imply |X| <= c without compactness? -/
def SharpnessT2FrechetCccCardLeCDropCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → FrechetUrysohnSpace X →
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) →
    CardinalityAtMostContinuum X

/-- Does countable tightness + ccc + Hausdorff imply weight <= c without compactness?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does countable
tightness + ccc + Hausdorff imply weight <= c without compactness? -/
def SharpnessT2CountablyTightCccWeightLeCDropCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → CountablyTightSpace X →
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) →
    WeightAtMostContinuum X

/-- Does F-space + ccc + Hausdorff imply extremally disconnected without complete regularity?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does F-space +
ccc + Hausdorff imply extremally disconnected without complete regularity? -/
def SharpnessFSpaceCccDropCompletelyRegular : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → FSpace X →
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) →
    ExtremallyDisconnected X

/-- Does regular + T1 + finite Cantor-Bendixson rank imply zero-dimensional without normality?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does regular + T1
+ finite Cantor-Bendixson rank imply zero-dimensional without normality? -/
def SharpnessRegularFiniteCbRankZdDropNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    FiniteCantorBendixsonRankSpace X → ZeroDimensionalSpace X

/-- Does Arhangel'skii's bound |X| <= c for compact first-countable spaces extend to T1 spaces?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does
Arhangel'skii's bound |X| <= c for compact first-countable spaces extend to T1 spaces? -/
def SharpnessCompactFirstCountableNotT2CardLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T1Space X →
    FirstCountableTopology X → CardinalityAtMostContinuum X

/-- Is every rigid zero-dimensional completely metrizable space discrete?
[steen-seebach-2e, tools/sharpness.py candidate sharpening of
zero-dim-polish-rigid-implies-discrete (drop second-countable); Type A (ZFC)]. Must every
rigid, zero-dimensional (ind = 0), completely metrizable topological space be discrete
without assuming second countability? -/
def SharpnessZeroDimCompletelyMetrizableRigidDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ZeroDimensionalSpace X → IsCompletelyMetrizableSpace X →
    TopologyByExample.RigidSpace X → DiscreteTopology X

/-- Does every noncompact locally connected Polish space fail the fixed-point property?
[steen-seebach-2e, Sharpness of
polish-locally-compact-locally-connected-noncompact-implies-not-fpp (drop locally-compact); Type A
(ZFC)]. Does every completely metrizable, separable, locally connected, noncompact space fail the
fixed-point property, dropping local compactness from Klee's ray-retraction theorem? -/
def SharpnessPolishLocallyConnectedNonCompactNotFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      LocallyConnectedSpace X →
      ¬(CompactSpace X) →
      ¬(TopologyByExample.FixedPointProperty X)

/-- Does every uniquely homogeneous space have an abelian homeomorphism group? [steen-seebach-2e,
Sharpness of discrete-uniquely-homogeneous-implies-abelian (drop discrete); Type A (ZFC)]. Does
every uniquely homogeneous topological space have an abelian autohomeomorphism group, dropping
discreteness from discrete-uniquely-homogeneous-implies-abelian? (Equivalently, can a non-abelian
group act sharply transitively as the full autohomeomorphism group of a topological space?) -/
def SharpnessUniquelyHomogeneousAbelianHomeoGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.UniquelyHomogeneousSpace X →
      TopologyByExample.AbelianHomeomorphismGroup X

/-- Does every zero-dimensional space have covering dimension at most one without Lindelofness?
[engelking-1989, Sharpness of zero-dimensional-lindelof-implies-dim-at-most-one (drop lindelof);
Type A (ZFC)]. Does every zero-dimensional (small inductive dimension zero) topological space have
covering dimension at most one, dropping the Lindelof hypothesis? (Relates to Dowker, Roy, Mrowka,
Pol, and Kulesza's zero-dimensional spaces with positive covering dimension.) -/
def SharpnessZeroDimensionalDimAtMostOneNoLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      ZeroDimensionalSpace X →
      TopologyByExample.DimAtMostOneSpace X

/-- Is every countable sober locally compact space second countable without coherence?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Sharpness of
countable-sober-locally-compact-coherent-implies-second-countable (drop coherent); Type A (ZFC)].
Is every countable, sober, locally compact topological space second countable, dropping the
coherence hypothesis? (By Batch 2, such spaces always have a basis of compact open sets, while the
second-countability proof via the compact Hausdorff patch topology uses coherence.) -/
def SharpnessCountableSoberLocallyCompactSecondCountableNoCoherent : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      Countable X →
      TopologyByExample.SoberSpace X →
      LocallyCompactSpace X →
      SecondCountableTopology X

/-- Is every compact scattered space sequentially compact without Hausdorffness?
[steen-seebach-2e, Sharpness of compact-t2-scattered-implies-sequentially-compact (drop t2); Type
A (ZFC)]. Is every compact, scattered topological space sequentially compact, dropping the
Hausdorff hypothesis? (In the Hausdorff setting regularity isolates a cluster point inside a
closed neighbourhood; without Hausdorffness cluster sets of subsequences may escape to the
boundary.) -/
def SharpnessCompactScatteredSeqCompactNoT2 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      CompactSpace X →
      TopologyByExample.ScatteredSpace X →
      SeqCompactSpace X

/-- Is every connected second-countable countable dense homogeneous space homogeneous without
Baire? [steen-seebach-2e, Sharpness of
connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous (drop baire);
Type A (ZFC)]. Is every connected, second-countable, countable dense homogeneous space
homogeneous, dropping the Baire category hypothesis? (Relates to Fitzpatrick and Zhou's programme
on homogeneity of connected CDH spaces.) -/
def SharpnessConnectedSecondCountableCdhHomogeneousNoBaire : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      PreconnectedSpace X →
      SecondCountableTopology X →
      TopologyByExample.CountableDenseHomogeneousSpace X →
      TopologyByExample.HomogeneousSpace X

/-- Is every connected countable dense homogeneous Polish space bihomogeneous without local
compactness? [steen-seebach-2e, Sharpness of
connected-locally-compact-polish-cdh-implies-bihomogeneous (drop locally-compact); Type A (ZFC)].
Is every connected, countable dense homogeneous Polish (completely metrizable, separable) space
bihomogeneous, dropping the local compactness hypothesis? -/
def SharpnessPolishConnectedCdhBihomogeneousNoLc : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      PreconnectedSpace X →
      TopologyByExample.CountableDenseHomogeneousSpace X →
      TopologyByExample.BihomogeneousSpace X

/-- Is every connected countable dense homogeneous Polish space locally connected without local
compactness? [steen-seebach-2e, Sharpness of
connected-locally-compact-polish-cdh-implies-locally-connected (drop locally-compact); Type A
(ZFC)]. Is every connected, countable dense homogeneous Polish (completely metrizable, separable)
space locally connected, dropping the local compactness hypothesis? -/
def SharpnessPolishConnectedCdhLocallyConnectedNoLc : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      PreconnectedSpace X →
      TopologyByExample.CountableDenseHomogeneousSpace X →
      LocallyConnectedSpace X

/-- Does every noncompact locally compact Polish space fail the fixed-point property without local
connectedness? [steen-seebach-2e, Sharpness of
polish-locally-compact-locally-connected-noncompact-implies-not-fpp (drop locally-connected); Type
A (ZFC)]. Does every noncompact, locally compact Polish (completely metrizable, separable) space
fail the fixed-point property, dropping the local connectedness hypothesis from Klee's
ray-retraction theorem? -/
def SharpnessPolishLocallyCompactNonCompactNotFppNoLc : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      LocallyCompactSpace X →
      ¬(CompactSpace X) →
      ¬(TopologyByExample.FixedPointProperty X)

/-- Is every rigid nowhere locally compact Polish space discrete without zero-dimensionality?
[steen-seebach-2e, Sharpness of nlc-zero-dim-polish-rigid-implies-discrete (drop
zero-dimensional); Type A (ZFC)]. Is every rigid, nowhere locally compact Polish (completely
metrizable, separable) space discrete (equivalently, empty), dropping the zero-dimensionality
hypothesis? -/
def SharpnessPolishNowhereLocallyCompactRigidDiscreteNoZeroDim : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      TopologyByExample.NowhereLocallyCompactSpace X →
      TopologyByExample.RigidSpace X →
      DiscreteTopology X

/-- Is every sigma-compact second-countable Hausdorff CDH space locally compact without Baire?
[steen-seebach-2e, Sharpness of
sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact (drop baire); Type A (ZFC)].
Is every sigma-compact, second-countable, Hausdorff, countable dense homogeneous space locally
compact, dropping the Baire category hypothesis? (Relates to Hrusak-Zamora Aviles and
Fitzpatrick-Zhou's programme on Baireness and local compactness of analytic/sigma-compact CDH
spaces.) -/
def SharpnessSigmaCompactSecondCountableT2CdhLocallyCompactNoBaire : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      SigmaCompactSpace X →
      SecondCountableTopology X →
      T2Space X →
      TopologyByExample.CountableDenseHomogeneousSpace X →
      LocallyCompactSpace X

/-- Does every Polish space with a dispersion point have dimension at most one? [steen-seebach-2e,
Polish spaces implication miner: completely-metrizable, separable, has-dispersion-point =>
dim-at-most-one; Type A (ZFC)]. Does every completely metrizable, separable space with a
dispersion point have covering dimension at most one? -/
def ImplicationPolishDispersionPointDimAtMostOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      TopologyByExample.HasDispersionPoint X →
      TopologyByExample.DimAtMostOneSpace X

/-- Is every totally path disconnected Polish space with a countable dispersion set punctiform?
[steen-seebach-2e, Polish spaces implication miner: completely-metrizable, separable,
totally-path-disconnected, has-countable-dispersion-set => punctiform; Type A (ZFC)]. Is every
completely metrizable, separable, totally path disconnected space with a countable dispersion set
punctiform? -/
def ImplicationPolishTotallyPathDiscCountableDispersionPunctiform : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      TopologyByExample.TotallyPathDisconnectedSpace X →
      TopologyByExample.HasCountableDispersionSet X →
      TopologyByExample.PunctiformSpace X

/-- Is every compact totally path disconnected metrizable space weakly infinite-dimensional?
[steen-seebach-2e, Polish spaces implication miner: completely-metrizable, separable,
totally-path-disconnected, compact => weakly-infinite-dimensional; Type A (ZFC)]. Is every
compact, completely metrizable, separable, totally path disconnected space weakly
infinite-dimensional? (Equivalently, does there exist a strongly infinite-dimensional totally path
disconnected compact metrizable space?) -/
def ImplicationPolishCompactTotallyPathDiscWeaklyInfiniteDim : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      TopologyByExample.TotallyPathDisconnectedSpace X →
      CompactSpace X →
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Does every compact T₁ space have a compact-open topological homeomorphism group?
[steen-seebach-2e, Homeomorphism groups implication miner: t0, t1, compact =>
compact-open-homeo-group; Type A (ZFC)]. Does every compact T₁ (and T₀) space have a compact-open
topological homeomorphism group, dropping the Hausdorff hypothesis from Arens's theorem? -/
def ImplicationCompactT1CompactOpenHomeoGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      T1Space X →
      CompactSpace X →
      TopologyByExample.CompactOpenHomeoGroup X

/-- Is every T₀ countable dense homogeneous topological group strongly locally homogeneous?
[steen-seebach-2e, Homeomorphism groups implication miner: t0, countable-dense-homogeneous,
admits-topological-group-structure => strongly-locally-homogeneous; Type A (ZFC)]. Is every T₀,
countable dense homogeneous space that admits a topological group structure necessarily strongly
locally homogeneous? -/
def ImplicationT0CdhGroupStronglyLocallyHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      TopologyByExample.CountableDenseHomogeneousSpace X →
      TopologyByExample.AdmitsTopologicalGroupStructure X →
      TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- Is every compact T₀ homogeneous space bihomogeneous? [steen-seebach-2e, Homeomorphism groups
implication miner: t0, homogeneous, compact => bihomogeneous; Type A (ZFC)]. Is every compact, T₀,
homogeneous topological space bihomogeneous? (Knaster's 1922 problem in compact homogeneity,
resolved negatively by Kuperberg's 1990 continuum.) -/
def ImplicationCompactT0HomogeneousBihomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      TopologyByExample.HomogeneousSpace X →
      CompactSpace X →
      TopologyByExample.BihomogeneousSpace X

/-- Is every T₀ homogeneous space with the homeomorphism fixed-point property bihomogeneous?
[steen-seebach-2e, Homeomorphism groups implication miner: t0, homogeneous,
homeomorphism-fixed-point-property => bihomogeneous; Type A (ZFC)]. Is every T₀ homogeneous space
in which every autohomeomorphism has a fixed point necessarily bihomogeneous? -/
def ImplicationT0HomogeneousHfppBihomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      TopologyByExample.HomogeneousSpace X →
      TopologyByExample.HomeomorphismFixedPointProperty X →
      TopologyByExample.BihomogeneousSpace X

/-- Does every T₀ uniquely homogeneous space have an abelian homeomorphism group?
[steen-seebach-2e, Homeomorphism groups implication miner: t0, uniquely-homogeneous =>
abelian-homeomorphism-group; Type A (ZFC)]. Does every T₀ space on which the autohomeomorphism
group acts sharply transitively necessarily have an abelian homeomorphism group? -/
def ImplicationT0UniquelyHomogeneousAbelianHomeo : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      TopologyByExample.UniquelyHomogeneousSpace X →
      TopologyByExample.AbelianHomeomorphismGroup X

/-- Is every T₀ homogeneous space with a compact-open topological homeomorphism group necessarily
T₁? [steen-seebach-2e, Homeomorphism groups implication miner: t0, compact-open-homeo-group,
homogeneous => t1; Type A (ZFC)]. Is every T₀ homogeneous space whose autohomeomorphism group is a
topological group in the compact-open topology necessarily T₁? -/
def ImplicationT0HomogeneousCompactOpenHomeoGroupT1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      TopologyByExample.CompactOpenHomeoGroup X →
      TopologyByExample.HomogeneousSpace X →
      T1Space X

/-- Does the one-point compactification preserve unique sequential limits? [steen-seebach-2e,
Unary operator transfer miner: one-point-compactification preserves unique-sequential-limits; Type
A (ZFC)]. If a topological space X has unique sequential limits (is US), must its one-point
compactification X^+ also have unique sequential limits? -/
def TransferOnePointUniqueSequentialLimits : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.UniqueSequentialLimitsSpace X →
      TopologyByExample.UniqueSequentialLimitsSpace (OnePoint X)

/-- Does the one-point compactification preserve radiality? [steen-seebach-2e, Unary operator
transfer miner: one-point-compactification preserves radial; Type A (ZFC)]. If a topological space
X is radial, must its one-point compactification X^+ also be radial? -/
def TransferOnePointRadial : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.RadialSpace X →
      TopologyByExample.RadialSpace (OnePoint X)

/-- Does a countable power preserve coherence? [steen-seebach-2e, Unary operator transfer miner:
countable-power preserves coherent; Type A (ZFC)]. If a topological space X is coherent (the
intersection of any two compact saturated sets is compact), must its countable power X^ℕ also be
coherent? -/
def TransferCountablePowerCoherent : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.CoherentSpace X →
      TopologyByExample.CoherentSpace (ℕ → X)

/-- Is the countable power of every Baire space necessarily a Baire space? [steen-seebach-2e,
Unary operator transfer miner: countable-power preserves baire; Type A (ZFC)]. If X is a Baire
space, must its countable product X^ℕ be a Baire space? (Oxtoby–Cohen–Fleissner–Kunen problem on
productivity of the Baire property.) -/
def TransferCountablePowerBaire : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      BaireSpace X →
      BaireSpace (ℕ → X)

/-- Is the countable power of every countably paracompact space countably paracompact?
[steen-seebach-2e, Unary operator transfer miner: countable-power preserves countably-paracompact;
Type A (ZFC)]. If X is a countably paracompact space, must its countable product X^ℕ be countably
paracompact? (Zenor–Nagami productivity theory for countable paracompactness.) -/
def TransferCountablePowerCountablyParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.CountablyParacompactSpace X →
      TopologyByExample.CountablyParacompactSpace (ℕ → X)

/-- Does a countable power reflect injectively path connectedness? [steen-seebach-2e, Unary operator
transfer miner: countable-power reflects injectively path connected; Type A (ZFC)]. If the countable
power X^ℕ of a topological space X is injectively path connected, must X itself be injectively path
connected? -/
def TransferCountablePowerReflectsArcConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.InjectivelyPathConnectedSpace (ℕ → X) →
      TopologyByExample.InjectivelyPathConnectedSpace X

/-- Is the binary product of two Baire spaces necessarily a Baire space? [steen-seebach-2e, Binary
operator transfer miner: product preserves baire; Type A (ZFC)]. If X and Y are Baire spaces, must
their product X × Y be a Baire space? (Oxtoby–Cohen–Fleissner–Kunen problem on binary products of
Baire spaces.) -/
def TransferProductBaire : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      BaireSpace X → BaireSpace Y → BaireSpace (X × Y)

/-- Does the binary product preserve having a compact-open topological homeomorphism group?
[steen-seebach-2e, Binary operator transfer miner: product preserves compact-open-homeo-group;
Type A (ZFC)]. If X and Y both have compact-open topological homeomorphism groups, must their
product X × Y also have a compact-open topological homeomorphism group? -/
def TransferProductCompactOpenHomeoGroup : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      TopologyByExample.CompactOpenHomeoGroup X →
      TopologyByExample.CompactOpenHomeoGroup Y →
      TopologyByExample.CompactOpenHomeoGroup (X × Y)

/-- Is the binary product of two countably metacompact spaces necessarily countably metacompact?
[steen-seebach-2e, Binary operator transfer miner: product preserves countably-metacompact; Type A
(ZFC)]. If X and Y are countably metacompact spaces, must their product X × Y be countably
metacompact? -/
def TransferProductCountablyMetacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      TopologyByExample.CountablyMetacompactSpace X →
      TopologyByExample.CountablyMetacompactSpace Y →
      TopologyByExample.CountablyMetacompactSpace (X × Y)

/-- Does the disjoint sum preserve having a compact-open topological homeomorphism group?
[steen-seebach-2e, Binary operator transfer miner: sum preserves compact-open-homeo-group; Type A
(ZFC)]. If X and Y both have compact-open topological homeomorphism groups, must their disjoint
sum X ⊕ Y also have a compact-open topological homeomorphism group without invariant-summand
assumptions? -/
def TransferSumCompactOpenHomeoGroup : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      TopologyByExample.CompactOpenHomeoGroup X →
      TopologyByExample.CompactOpenHomeoGroup Y →
      TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y)

/-- Does the disjoint sum reflect having open homeomorphism orbits? [steen-seebach-2e, Binary
operator transfer miner: sum reflects open-orbits; Type A (ZFC)]. If the disjoint sum X ⊕ Y has
open homeomorphism orbits, must X necessarily have open homeomorphism orbits? -/
def TransferSumReflectsOpenOrbits : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      TopologyByExample.OpenOrbitsSpace (X ⊕ Y) →
      TopologyByExample.OpenOrbitsSpace X

/-- Is the binary product of two Hausdorff countably metacompact spaces necessarily countably
metacompact? (Hausdorff follow-up to `TBE-OP-4939`) [steen-seebach-2e, Binary operator transfer
miner: product preserves countably-metacompact (Hausdorff); Type A (ZFC)]. If X and Y are
Hausdorff countably metacompact spaces, must their product X × Y be countably metacompact? -/
def TransferProductHausdorffCountablyMetacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      T2Space X → T2Space Y →
      TopologyByExample.CountablyMetacompactSpace X →
      TopologyByExample.CountablyMetacompactSpace Y →
      TopologyByExample.CountablyMetacompactSpace (X × Y)

/-- Is the binary product of two Tychonoff countably metacompact spaces necessarily countably
metacompact? (Tychonoff follow-up to `TBE-OP-4939`) [steen-seebach-2e, Binary operator transfer
miner: product preserves countably-metacompact (Tychonoff); Type A (ZFC)]. If X and Y are
Tychonoff countably metacompact spaces, must their product X × Y be countably metacompact? -/
def TransferProductTychonoffCountablyMetacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      T35Space X → T35Space Y →
      TopologyByExample.CountablyMetacompactSpace X →
      TopologyByExample.CountablyMetacompactSpace Y →
      TopologyByExample.CountablyMetacompactSpace (X × Y)

/-! ### Follow-ups with arcs as embeddings -/

/-- TBE-OP-11224: Does a countable power reflect arc-connectedness? (with arcs). If the countable
power X^ℕ of a topological space X is arc-connected, must X itself be arc-connected, where arcs are
embeddings of [0, 1]? -/
def TransferCountablePowerReflectsArcs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.ArcConnectedSpace (ℕ → X) →
      TopologyByExample.ArcConnectedSpace X

end TopologyByExample.OpenProblems.FrontierMined
