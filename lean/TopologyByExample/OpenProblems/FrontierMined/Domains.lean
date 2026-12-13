/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Non-Hausdorff spaces and domain theory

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

/-- Non-Hausdorff Frontier: core-compact d-space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal ZFC-unresolved size-3 combination; Type A (ZFC)]. Does there exist in ZFC a T_0
monotone convergence space (d-space) that is core-compact but not locally compact? -/
def NonHausdorffFrontierDSpaceCoreCompactNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧ TopologyByExample.DSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧ ¬ LocallyCompactSpace X

/-- Non-Hausdorff Frontier: first-countable Scott space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal ZFC-unresolved size-3 combination; Type A (ZFC)]. Does there exist in ZFC a
first-countable T_0 space carrying the Scott topology of its specialization order that is
not locally compact? -/
def NonHausdorffFrontierFirstCountableScottNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧ TopologyByExample.ScottTopologySpace X ∧
    FirstCountableTopology X ∧ ¬ LocallyCompactSpace X

/-- Non-Hausdorff Frontier: core-compact T_D space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal ZFC-unresolved size-3 combination; Type A (ZFC)]. Does there exist in ZFC a
core-compact T_D space that is not locally compact? -/
def NonHausdorffFrontierTDSpaceCoreCompactNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧ TopologyByExample.TDSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧ ¬ LocallyCompactSpace X

/-- Non-Hausdorff Frontier: countable core-compact T_0 space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal ZFC-unresolved size-3 combination; Type A (ZFC)]. Does there exist in ZFC a
countable core-compact T_0 space that is not locally compact? -/
def NonHausdorffFrontierCountableCoreCompactNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧ Countable X ∧
    TopologyByExample.CoreCompactSpace X ∧ ¬ LocallyCompactSpace X

/-- Existence of a T1 core-compact space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (t1, core-compact, ~locally-compact); Type A (ZFC)]. Does there
exist in ZFC a T1, core-compact topological space that is not locally compact? (Hofmann and Lawson
proved that every sober core-compact space is locally compact, and Jia, Jung, and Li / Erne
studied core-compact non-locally-compact spaces, leaving the T1 case as a sharp minimal ZFC
frontier combination in the non-Hausdorff domain theory study.) -/
def NonHausdorffFrontierT1CoreCompactNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Existence of a core-compact Scott space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (scott-topology, core-compact, ~locally-compact); Type A (ZFC)].
Does there exist in ZFC a T0 Scott topological space that is core-compact but not locally compact?
(Core-compactness coincides with local compactness for sober spaces, so any witness must be a
non-sober core-compact Scott space.) -/
def NonHausdorffFrontierScottCoreCompactNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X

/-- Existence of a first-countable well-filtered non-sober T0 space
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, ~sober, first-countable); Type A (ZFC)]. Does
there exist in ZFC a first-countable, well-filtered T0 topological space that is not sober?
(Well-filtered non-sober spaces such as Kou's space exist in ZFC, while restricting to
first-countable spaces remains unresolved in the non-Hausdorff domain theory study.) -/
def NonHausdorffFrontierWellFilteredNonSoberFirstCountable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a second-countable well-filtered non-sober T0 space
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, ~sober, second-countable); Type A (ZFC)]. Does
there exist in ZFC a second-countable, well-filtered T0 topological space that is not sober?
(Strengthens the first-countable well-filtered non-sober frontier question to second-countable
spaces.) -/
def NonHausdorffFrontierWellFilteredNonSoberSecondCountable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      SecondCountableTopology X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a sober Scott space that is not a Baire space
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (sober, scott-topology, ~baire); Type A (ZFC)]. Does there exist
in ZFC a sober Scott topological space that is not a Baire space? (Every locally compact sober
space is a Baire space, so any witness must be a sober non-locally-compact Scott space failing the
Baire category property.) -/
def NonHausdorffFrontierSoberScottNotBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(BaireSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.SoberSpace X ∧
      T0Space X

/-- Existence of a compact KC-space that is not sober
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (kc-space, compact, ~sober); Type A (ZFC)]. Does there exist in
ZFC a compact KC-space (every compact subset is closed) that is not sober? (Equivalently, does
there exist a nontrivial compact hyperconnected T1 space in which every compact subset is closed?)
-/
def NonHausdorffFrontierCompactKCNotSober : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologyByExample.KCSpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X

/-- Existence of a second-countable Scott space that is not core-compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (scott-topology, second-countable, ~core-compact); Type A
(ZFC)]. Does there exist in ZFC a second-countable T0 Scott topological space that is not
core-compact? -/
def NonHausdorffFrontierSecondCountableScottNotCoreCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      SecondCountableTopology X ∧
      T0Space X

/-- Existence of a sober Scott space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (sober, scott-topology, ~locally-compact); Type A (ZFC)]. Does
there exist in ZFC a sober Scott topological space that is not locally compact? (Equivalently, by
Hofmann-Lawson, a sober Scott space that is not core-compact.) -/
def NonHausdorffFrontierSoberScottNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.SoberSpace X ∧
      T0Space X

/-- Existence of a well-filtered non-sober Scott space
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, ~sober, scott); Type A (ZFC)]. Does there exist
in ZFC a T0 well-filtered topological space that has the Scott topology of its specialisation
preorder yet is not sober? (Well-filtered non-sober dcpo Scott spaces were studied by Kou,
Jia-Jung-Li, and Xu-Shen-Xi-Zhao; resolving this closes a central frontier boundary of the
non-Hausdorff domain theory study.) -/
def NonHausdorffFrontierWellFilteredNonSoberScott : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a well-filtered Scott space that is not core-compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, scott, ~core-compact); Type A (ZFC)]. Does there
exist in ZFC a T0 well-filtered Scott topological space that is not core-compact? -/
def NonHausdorffFrontierWellFilteredScottNotCoreCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a well-filtered Scott space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, scott, ~locally-compact); Type A (ZFC)]. Does
there exist in ZFC a T0 well-filtered Scott topological space that is not locally compact? -/
def NonHausdorffFrontierWellFilteredScottNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a well-filtered Scott space that is not a Baire space
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, scott, ~baire); Type A (ZFC)]. Does there exist
in ZFC a T0 well-filtered Scott topological space that is not a Baire space? -/
def NonHausdorffFrontierWellFilteredScottNotBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(BaireSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a second-countable Scott space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (scott, ~locally-compact, second-countable); Type A (ZFC)]. Does
there exist in ZFC a second-countable T0 Scott topological space that is not locally compact? -/
def NonHausdorffFrontierSecondCountableScottNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      SecondCountableTopology X ∧
      T0Space X

/-- Existence of a first-countable Scott space that is not core-compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (scott, ~core-compact, first-countable); Type A (ZFC)]. Does
there exist in ZFC a first-countable T0 Scott topological space that is not core-compact? -/
def NonHausdorffFrontierFirstCountableScottNotCoreCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      FirstCountableTopology X ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $C$-space,
core-compact, not has a basis of compact open sets, countable
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
unrealised assignment (size 4, 112 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not $C$-space, core-compact, not has a basis of compact open sets,
countable? -/
def NonHausdorffDomainTheoryRowMUA4x001NotCSpaceAndCoreCompactAndNotCompactOpHB310F8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CSpace X) ∧
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      Countable X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $C$-space, locally
compact, not has a basis of compact open sets, countable
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
unrealised assignment (size 4, 112 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not $C$-space, locally compact, not has a basis of compact open sets,
countable? -/
def NonHausdorffDomainTheoryRowMUA4x002NotCSpaceAndLocallyCompactAndNotCompacHA6B520 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CSpace X) ∧
      ¬(PrespectralSpace X) ∧
      Countable X ∧
      LocallyCompactSpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $d$-space, core-compact,
not locally compact, not countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 72 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is $d$-space, core-compact, not locally
compact, not countable? -/
def NonHausdorffDomainTheoryRowMUA4x003DSpaceAndCoreCompactAndNotLocallyCompaHA10CBC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      ¬(Countable X) ∧
      TopologyByExample.DSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $d$-space, not
well-filtered, scott topology, core-compact [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 88 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is $d$-space, not
well-filtered, scott topology, core-compact? -/
def NonHausdorffDomainTheoryRowMUA4x004DSpaceAndNotWellFilteredAndScottAndCorH1F63BF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $d$-space, not sober,
scott topology, locally compact [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 88 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is $d$-space, not sober, scott topology,
locally compact? -/
def NonHausdorffDomainTheoryRowMUA4x005DSpaceAndNotSoberAndScottAndLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.DSpace X ∧
      LocallyCompactSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $T_D$, core-compact, not
locally compact, not countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 72 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is $T_D$, core-compact, not locally compact,
not countable? -/
def NonHausdorffDomainTheoryRowMUA4x006TDAndCoreCompactAndNotLocallyCompactAnH3333A7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      ¬(Countable X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.TDSpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not well-filtered, scott
topology, not core-compact, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 48 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not well-filtered, scott
topology, not core-compact, first countable? -/
def NonHausdorffDomainTheoryRowMUA4x007NotWellFilteredAndScottAndNotCoreCompaHECCBE8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      FirstCountableTopology X ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): scott topology, not
locally compact, not countable, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 48 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is scott topology, not locally
compact, not countable, first countable? -/
def NonHausdorffDomainTheoryRowMUA4x008ScottAndNotLocallyCompactAndNotCountabHDB031C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(Countable X) ∧
      FirstCountableTopology X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, not well-filtered,
first countable, baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and
domain theory minimal unrealised assignment (size 4, 44 open rows); Type A (ZFC)]. Does there
exist in ZFC a t₀ topological space that is t₁, not well-filtered, first countable, baire? -/
def NonHausdorffDomainTheoryRowMUA4x009T1AndNotWellFilteredAndFirstCountableAndBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      BaireSpace X ∧
      FirstCountableTopology X ∧
      T0Space X ∧
      T1Space X ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): well-filtered, scott
topology, not core-compact, not countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 32 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is well-filtered, scott
topology, not core-compact, not countable? -/
def NonHausdorffDomainTheoryRowMUA4x010WellFilteredAndScottAndNotCoreCompactAHAA8FCF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      ¬(Countable X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): scott topology, not has a
basis of compact open sets, countable, first countable
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
unrealised assignment (size 4, 47 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is scott topology, not has a basis of compact open sets, countable, first
countable? -/
def NonHausdorffDomainTheoryRowMUA4x012ScottAndNotCompactOpenBasisAndCountablHEE2630 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PrespectralSpace X) ∧
      Countable X ∧
      FirstCountableTopology X ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): well-filtered, scott
topology, not core-compact, countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 24 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is well-filtered, scott
topology, not core-compact, countable? -/
def NonHausdorffDomainTheoryRowMUA4x013WellFilteredAndScottAndNotCoreCompactAH99D4CB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      Countable X ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $T_D$, $d$-space,
core-compact, not locally compact [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 24 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is not $T_D$, $d$-space, core-compact, not
locally compact? -/
def NonHausdorffDomainTheoryRowMUA4x014NotTDAndDSpaceAndCoreCompactAndNotLocaHF31EFB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      TopologyByExample.DSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $T_D$, not t₁,
core-compact, not locally compact [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 48 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is $T_D$, not t₁, core-compact, not locally
compact? -/
def NonHausdorffDomainTheoryRowMUA4x015TDAndNotT1AndCoreCompactAndNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.TDSpace X ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, not core-compact,
compact, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology
and domain theory minimal unrealised assignment (size 4, 24 open rows); Type A (ZFC)]. Does there
exist in ZFC a t₀ topological space that is t₁, not core-compact, compact, first countable? -/
def NonHausdorffDomainTheoryRowMUA4x016T1AndNotCoreCompactAndCompactAndFirstCH27F3F3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      FirstCountableTopology X ∧
      T0Space X ∧
      T1Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, compact, not locally
compact, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology
and domain theory minimal unrealised assignment (size 4, 32 open rows); Type A (ZFC)]. Does there
exist in ZFC a t₀ topological space that is t₁, compact, not locally compact, first countable? -/
def NonHausdorffDomainTheoryRowMUA4x017T1AndCompactAndNotLocallyCompactAndFirHDAE1EB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      FirstCountableTopology X ∧
      ¬(LocallyCompactSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): well-filtered, scott
topology, not locally compact, coherent [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 28 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is well-filtered, scott
topology, not locally compact, coherent? -/
def NonHausdorffDomainTheoryRowMUA4x018WellFilteredAndScottAndNotLocallyCompaH8EBF62 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoherentSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): well-filtered, scott
topology, not locally compact, not coherent [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 28 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is well-filtered, scott
topology, not locally compact, not coherent? -/
def NonHausdorffDomainTheoryRowMUA4x019WellFilteredAndScottAndNotLocallyCompaH5762F4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoherentSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, not sober, countable,
baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal unrealised assignment (size 4, 29 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is t₁, not sober, countable, baire? -/
def NonHausdorffDomainTheoryRowMUA4x020T1AndNotSoberAndCountableAndBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      BaireSpace X ∧
      Countable X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): scott topology,
core-compact, countable, not first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 36 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is scott topology,
core-compact, countable, not first countable? -/
def NonHausdorffDomainTheoryRowMUA4x021ScottAndCoreCompactAndCountableAndNotFHB176F0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): scott topology, locally
compact, countable, not second countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 36 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is scott topology, locally
compact, countable, not second countable? -/
def NonHausdorffDomainTheoryRowMUA4x022ScottAndLocallyCompactAndCountableAndNHCBE7AB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      Countable X ∧
      LocallyCompactSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(SecondCountableTopology X) ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not scott topology,
core-compact, not has a basis of compact open sets, countable
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
unrealised assignment (size 4, 88 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not scott topology, core-compact, not has a basis of compact open sets,
countable? -/
def NonHausdorffDomainTheoryRowMUA4x023NotScottAndCoreCompactAndNotCompactOpeHF5C9BF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      Countable X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, well-filtered, not
sober, compact [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain
theory minimal unrealised assignment (size 4, 8 open rows); Type A (ZFC)]. Does there exist in ZFC
a t₀ topological space that is t₁, well-filtered, not sober, compact? -/
def NonHausdorffDomainTheoryRowMUA4x024T1AndWellFilteredAndNotSoberAndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X ∧
      T1Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $B$-space, $C$-space,
not compact, countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and
domain theory minimal unrealised assignment (size 4, 8 open rows); Type A (ZFC)]. Does there exist
in ZFC a t₀ topological space that is not $B$-space, $C$-space, not compact, countable? -/
def NonHausdorffDomainTheoryRowMUA4x025NotBSpaceAndCSpaceAndNotCompactAndCountable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BSpace X) ∧
      TopologyByExample.CSpace X ∧
      ¬(CompactSpace X) ∧
      Countable X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, not well-filtered,
countable, baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and
domain theory minimal unrealised assignment (size 4, 24 open rows); Type A (ZFC)]. Does there
exist in ZFC a t₀ topological space that is t₁, not well-filtered, countable, baire? -/
def NonHausdorffDomainTheoryRowMUA4x026T1AndNotWellFilteredAndCountableAndBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      BaireSpace X ∧
      Countable X ∧
      T0Space X ∧
      T1Space X ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 5): t₁, not kc,
well-filtered, coherent, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 5, 6 open rows); Type
A (ZFC)]. Does there exist in ZFC a t₀ topological space that is t₁, not kc, well-filtered,
coherent, first countable? -/
def NonHausdorffDomainTheoryRowMUA5x027T1AndNotKcSpaceAndWellFilteredAndCoherHE40CF9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.KCSpace X) ∧
      T0Space X ∧
      T1Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $B$-space, $C$-space,
not coherent, countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology
and domain theory minimal unrealised assignment (size 4, 8 open rows); Type A (ZFC)]. Does there
exist in ZFC a t₀ topological space that is not $B$-space, $C$-space, not coherent, countable? -/
def NonHausdorffDomainTheoryRowMUA4x029NotBSpaceAndCSpaceAndNotCoherentAndCountable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BSpace X) ∧
      TopologyByExample.CSpace X ∧
      ¬(TopologyByExample.CoherentSpace X) ∧
      Countable X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $d$-space, noetherian,
not countable, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is $d$-space, noetherian, not countable, first
countable? -/
def NonHausdorffDomainTheoryRowMUA4x030DSpaceAndNoetherianAndNotCountableAndFH1AA3FF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(Countable X) ∧
      TopologyByExample.DSpace X ∧
      FirstCountableTopology X ∧
      TopologicalSpace.NoetherianSpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $B$-space, $C$-space,
countable, not baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and
domain theory minimal unrealised assignment (size 4, 8 open rows); Type A (ZFC)]. Does there exist
in ZFC a t₀ topological space that is not $B$-space, $C$-space, countable, not baire? -/
def NonHausdorffDomainTheoryRowMUA4x031NotBSpaceAndCSpaceAndCountableAndNotBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BSpace X) ∧
      ¬(BaireSpace X) ∧
      TopologyByExample.CSpace X ∧
      Countable X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $B$-space, $C$-space,
countable, baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and
domain theory minimal unrealised assignment (size 4, 8 open rows); Type A (ZFC)]. Does there exist
in ZFC a t₀ topological space that is not $B$-space, $C$-space, countable, baire? -/
def NonHausdorffDomainTheoryRowMUA4x032NotBSpaceAndCSpaceAndCountableAndBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BSpace X) ∧
      BaireSpace X ∧
      TopologyByExample.CSpace X ∧
      Countable X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): kc, not sober, countable,
baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is kc, not sober, countable, baire? -/
def NonHausdorffDomainTheoryRowMUA4x034KcSpaceAndNotSoberAndCountableAndBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      BaireSpace X ∧
      Countable X ∧
      TopologyByExample.KCSpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X

end TopologyByExample.OpenProblems.FrontierMined
