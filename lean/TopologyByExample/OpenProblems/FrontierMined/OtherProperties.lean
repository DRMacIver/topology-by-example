/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Other properties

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

/-- Other-Properties Frontier Triple #1: completely normal, countably compact, not weakly
locally compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #1; Type
A (ZFC)]. Does there exist in ZFC a topological space that is completely normal, countably
compact, not weakly locally compact? -/
def OtherPropsFrontier01T5AndCountCompactAndNotWlc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    CountablyCompactSpace X ∧
    ¬ WeaklyLocallyCompactSpace X

/-- Other-Properties Frontier Triple #2: completely normal, countably compact, not sequentially
compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #2; Type A
(ZFC)]. Does there exist in ZFC a topological space that is completely normal, countably
compact, not sequentially compact? -/
def OtherPropsFrontier02T5AndCountCompactAndNotSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    CountablyCompactSpace X ∧
    ¬ SeqCompactSpace X

/-- Other-Properties Frontier Triple #3: completely normal, sequentially compact, not weakly
locally compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #3; Type
A (ZFC)]. Does there exist in ZFC a topological space that is completely normal,
sequentially compact, not weakly locally compact? -/
def OtherPropsFrontier03T5AndSeqCompactAndNotWlc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    SeqCompactSpace X ∧
    ¬ WeaklyLocallyCompactSpace X

/-- Other-Properties Frontier Triple #4: perfectly normal, not separable, lindelof
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #4; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not separable, lindelof? -/
def OtherPropsFrontier04T6AndNotSeparableAndLindelof : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SeparableSpace X ∧
    LindelofSpace X

/-- Other-Properties Frontier Triple #5: regular, not completely regular, countably compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #5; Type A (ZFC)]. Does
there exist in ZFC a topological space that is regular, not completely regular, countably
compact? -/
def OtherPropsFrontier05RegularAndNotT35AndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬ CompletelyRegularSpace X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #6: perfectly normal, separable, not lindelof
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #6; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, separable, not lindelof? -/
def OtherPropsFrontier06T6AndSeparableAndNotLindelof : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    SeparableSpace X ∧
    ¬ LindelofSpace X

/-- Other-Properties Frontier Triple #7: regular, not completely regular, separable
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #7; Type A (ZFC)]. Does
there exist in ZFC a topological space that is regular, not completely regular, separable? -/
def OtherPropsFrontier07RegularAndNotT35AndSeparable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬ CompletelyRegularSpace X ∧
    SeparableSpace X

/-- Other-Properties Frontier Triple #8: perfectly normal, not lindelof, countably compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #8; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not lindelof, countably
compact? -/
def OtherPropsFrontier08T6AndNotLindelofAndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ LindelofSpace X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #9: perfectly normal, not lindelof, sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #9; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not lindelof, sequentially
compact? -/
def OtherPropsFrontier09T6AndNotLindelofAndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ LindelofSpace X ∧
    SeqCompactSpace X

/-- Other-Properties Frontier Triple #10: perfectly normal, not compact, countably compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #10; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not compact, countably
compact? -/
def OtherPropsFrontier10T6AndNotCompactAndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ CompactSpace X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #11: perfectly normal, not compact, sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #11; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not compact, sequentially
compact? -/
def OtherPropsFrontier11T6AndNotCompactAndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ CompactSpace X ∧
    SeqCompactSpace X

/-- Other-Properties Frontier Triple #12: perfectly normal, not sigma compact, countably compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #12; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not sigma compact,
countably compact? -/
def OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SigmaCompactSpace X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #13: perfectly normal, not sigma compact, sequentially
compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #13; Type A
(ZFC)]. Does there exist in ZFC a topological space that is perfectly normal, not sigma
compact, sequentially compact? -/
def OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SigmaCompactSpace X ∧
    SeqCompactSpace X

/-- Other-Properties Frontier Triple #14: perfectly normal, not separable, sigma compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #14; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not separable, sigma
compact? -/
def OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SeparableSpace X ∧
    SigmaCompactSpace X

/-- Other-Properties Frontier Triple #15: regular, not completely regular, first countable
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #15; Type A (ZFC)]. Does
there exist in ZFC a topological space that is regular, not completely regular, first
countable? -/
def OtherPropsFrontier15RegularAndNotT35AndC1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬ CompletelyRegularSpace X ∧
    FirstCountableTopology X

/-- Other-Properties Frontier Triple #16: regular, not completely regular, sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #16; Type A (ZFC)]. Does
there exist in ZFC a topological space that is regular, not completely regular, sequentially
compact? -/
def OtherPropsFrontier16RegularAndNotT35AndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬ CompletelyRegularSpace X ∧
    SeqCompactSpace X

/-- Other-Properties Frontier Triple #17: completely normal, compact, not sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #17; Type A (ZFC)]. Does
there exist in ZFC a topological space that is completely normal, compact, not sequentially
compact? -/
def OtherPropsFrontier17T5AndCompactAndNotSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    CompactSpace X ∧
    ¬ SeqCompactSpace X

/-- Other-Properties Frontier Triple #18: perfectly normal, not separable, countably compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #18; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not separable, countably
compact? -/
def OtherPropsFrontier18T6AndNotSeparableAndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SeparableSpace X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #19: perfectly normal, not separable, sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #19; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not separable, sequentially
compact? -/
def OtherPropsFrontier19T6AndNotSeparableAndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SeparableSpace X ∧
    SeqCompactSpace X

/-- Other-Properties Frontier Triple #20: perfectly normal, countably compact, not weakly
locally compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #20;
Type A (ZFC)]. Does there exist in ZFC a topological space that is perfectly normal,
countably compact, not weakly locally compact? -/
def OtherPropsFrontier20T6AndCountCompactAndNotWlc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    CountablyCompactSpace X ∧
    ¬ WeaklyLocallyCompactSpace X

/-- Other-Properties Frontier Triple #21: perfectly normal, sequentially compact, not weakly
locally compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #21;
Type A (ZFC)]. Does there exist in ZFC a topological space that is perfectly normal,
sequentially compact, not weakly locally compact? -/
def OtherPropsFrontier21T6AndSeqCompactAndNotWlc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    SeqCompactSpace X ∧
    ¬ WeaklyLocallyCompactSpace X

/-- Other-Properties Frontier Triple #22: t2, not urysohn, countably compact [steen-seebach-2e,
WIP Other Properties study minimal size-3 triple #22; Type A (ZFC)]. Does there exist in ZFC
a topological space that is t2, not urysohn, countably compact? -/
def OtherPropsFrontier22T2AndNotUrysohnAndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧
    ¬ T25Space X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #23: perfectly normal, not separable, compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #23; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not separable, compact? -/
def OtherPropsFrontier23T6AndNotSeparableAndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SeparableSpace X ∧
    CompactSpace X

/-- Other-Properties Frontier Triple #24: t2, not urysohn, sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #24; Type A (ZFC)]. Does
there exist in ZFC a topological space that is t2, not urysohn, sequentially compact? -/
def OtherPropsFrontier24T2AndNotUrysohnAndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧
    ¬ T25Space X ∧
    SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, completely normal, not perfectly normal, separable [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 280 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
regular, completely normal, not perfectly normal, separable? -/
def OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PerfectlyNormalSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): completely normal, not perfectly normal, countably compact, not weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 131 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, not perfectly normal, countably compact, not weakly
locally compact? -/
def OtherPropertiesRowMUA4x003CompletelyNormalAndNotPerfectlyNormalAndCountabH2ECEA0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      CountablyCompactSpace X ∧
      ¬(PerfectlyNormalSpace X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): completely normal, not perfectly normal, sequentially compact, not weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 4, 128 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely normal, not perfectly normal, sequentially
compact, not weakly locally compact? -/
def OtherPropertiesRowMUA4x004CompletelyNormalAndNotPerfectlyNormalAndSequentHE411A6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PerfectlyNormalSpace X) ∧
      SeqCompactSpace X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not totally separated, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 83 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not completely regular, not totally separated, countably
compact? -/
def OtherPropertiesRowMUA4x005RegularAndNotCompletelyRegularAndNotTotallySepaHFBE8AF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      CountablyCompactSpace X ∧
      RegularSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): not regular, normal, connected, not path connected, not sequentially compact, weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 80 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not regular, normal, connected, not path connected, not
sequentially compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x006NotRegularAndNormalAndConnectedAndNotPathConnecH16148C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not totally disconnected, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 78 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not completely regular, not totally disconnected, countably
compact? -/
def OtherPropertiesRowMUA4x008RegularAndNotCompletelyRegularAndNotTotallyDiscHC1AD5B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      CountablyCompactSpace X ∧
      RegularSpace X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, normal, locally connected, separable, not lindelöf [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 5, 76 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
regular, normal, locally connected, separable, not lindelöf? -/
def OtherPropertiesRowMUA5x009RegularAndNormalAndLocallyConnectedAndSeparableH99CCED : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, locally connected, not locally path connected, separable, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 73 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, locally connected, not locally path connected,
separable, weakly locally compact? -/
def OtherPropertiesRowMUA5x010RegularAndLocallyConnectedAndNotLocallyPathConnH8D6418 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, locally connected, separable, not compact, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 5, 66 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is t₁, locally connected, separable, not compact, countably compact? -/
def OtherPropertiesRowMUA5x011T1AndLocallyConnectedAndSeparableAndNotCompactAHF96708 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, locally path connected, not separable, lindelöf, not sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 52 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, locally path connected, not separable, lindelöf, not sequentially
compact? -/
def OtherPropertiesRowMUA5x013T1AndLocallyPathConnectedAndNotSeparableAndLindH0E7556 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, connected, not locally path connected, separable, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 48 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, connected, not locally path connected, separable, not
lindelöf? -/
def OtherPropertiesRowMUA5x014CompletelyNormalAndConnectedAndNotLocallyPathCoH5F00C1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, not completely normal, locally path connected, not separable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 48 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, not completely normal, locally path connected, not separable,
lindelöf? -/
def OtherPropertiesRowMUA5x015T1AndNotCompletelyNormalAndLocallyPathConnectedHFA0ED8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): hausdorff, not completely regular, locally connected, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 65 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is hausdorff, not completely regular, locally connected, countably compact?
-/
def OtherPropertiesRowMUA4x018T2AndNotCompletelyRegularAndLocallyConnectedAndH5A2145 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      T2Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, not separable, lindelöf, not compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
perfectly normal, not separable, lindelöf, not compact? -/
def OtherPropertiesRowMUA4x019PerfectlyNormalAndNotSeparableAndLindelofAndNotCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      LindelofSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, connected, separable, not lindelöf, not countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, connected, separable, not lindelöf, not countably
compact? -/
def OtherPropertiesRowMUA5x020CompletelyNormalAndConnectedAndSeparableAndNotLHBCBFA6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(LindelofSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, not separable, lindelöf, not σ-compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
perfectly normal, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA4x021PerfectlyNormalAndNotSeparableAndLindelofAndNotH8F5961 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LindelofSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): hausdorff, not regular, locally connected, countably compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
hausdorff, not regular, locally connected, countably compact? -/
def OtherPropertiesRowMUA4x022T2AndNotRegularAndLocallyConnectedAndCountablyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(RegularSpace X) ∧
      T2Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, separable, not sequentially compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 54 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is regular, not completely regular, separable, not sequentially compact? -/
def OtherPropertiesRowMUA4x023RegularAndNotCompletelyRegularAndSeparableAndNoH6EB51E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not totally separated, first countable
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 51 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not completely regular, not totally separated, first countable?
-/
def OtherPropertiesRowMUA4x024RegularAndNotCompletelyRegularAndNotTotallySepaHD2C607 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      FirstCountableTopology X ∧
      RegularSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): not regular, normal, connected, not path connected, locally connected, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 52 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not regular, normal, connected, not path connected, locally connected,
not lindelöf? -/
def OtherPropertiesRowMUA6x025NotRegularAndNormalAndConnectedAndNotPathConnecH04DDEA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, locally connected, not locally path connected, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 34 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is perfectly normal, locally connected, not locally path connected,
σ-compact? -/
def OtherPropertiesRowMUA4x027PerfectlyNormalAndLocallyConnectedAndNotLocallyH3B335A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): not t₀, regular, locally path connected, not separable, lindelöf [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 5, 34 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is not t₀, regular, locally path connected, not separable, lindelöf? -/
def OtherPropertiesRowMUA5x028NotT0AndRegularAndLocallyPathConnectedAndNotSepH81D864 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(T0Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, totally disconnected, not zero-dimensional, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 36 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, totally disconnected, not zero-dimensional, countably compact?
-/
def OtherPropertiesRowMUA4x030RegularAndTotallyDisconnectedAndNotZeroDimensioH44ECBF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      RegularSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(ZeroDimensionalSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): urysohn, not regular, locally connected, σ-compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 4, 25
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is urysohn, not
regular, locally connected, σ-compact? -/
def OtherPropertiesRowMUA4x031UrysohnAndNotRegularAndLocallyConnectedAndSigmaCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(RegularSpace X) ∧
      SigmaCompactSpace X ∧
      T25Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not first countable, separable, not lindelöf, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 35 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is normal, connected, not first countable, separable, not lindelöf, weakly
locally compact? -/
def OtherPropertiesRowMUA6x032NormalAndConnectedAndNotFirstCountableAndSeparaH062151 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, connected, first countable, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 28 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, connected, first countable, weakly locally compact?
-/
def OtherPropertiesRowMUA5x033RegularAndNotNormalAndConnectedAndFirstCountablHE06EAB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not normal, locally path connected, sequentially compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 36 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is regular, not normal, locally path connected, sequentially compact? -/
def OtherPropertiesRowMUA4x036RegularAndNotNormalAndLocallyPathConnectedAndSeH71679C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyPathConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, locally connected, separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 38 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is normal, connected, not path connected, locally connected, separable,
σ-compact? -/
def OtherPropertiesRowMUA6x037NormalAndConnectedAndNotPathConnectedAndLocallyH5D0F06 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, path connected, separable, not lindelöf, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 44 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, path connected, separable, not lindelöf, weakly locally
compact? -/
def OtherPropertiesRowMUA5x038RegularAndPathConnectedAndSeparableAndNotLindelHFA04BF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LindelofSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): completely regular, not normal, locally path connected, sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, not normal, locally path connected, sequentially
compact? -/
def OtherPropertiesRowMUA4x039CompletelyRegularAndNotNormalAndLocallyPathConnH7D51C6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, locally connected, not locally path connected, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 22 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is perfectly normal, locally connected, not locally path connected, weakly
locally compact? -/
def OtherPropertiesRowMUA4x040PerfectlyNormalAndLocallyConnectedAndNotLocallyH506100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): completely regular, totally disconnected, not zero-dimensional, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 26 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, totally disconnected, not zero-dimensional,
countably compact? -/
def OtherPropertiesRowMUA4x041CompletelyRegularAndTotallyDisconnectedAndNotZeH267D00 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      CountablyCompactSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(ZeroDimensionalSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, first countable, not separable [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 36 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
regular, not completely regular, first countable, not separable? -/
def OtherPropertiesRowMUA4x043RegularAndNotCompletelyRegularAndFirstCountableHE41737 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      FirstCountableTopology X ∧
      RegularSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not first countable, separable [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 54 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
regular, not completely regular, not first countable, separable? -/
def OtherPropertiesRowMUA4x044RegularAndNotCompletelyRegularAndNotFirstCountaH78AA18 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): not completely normal, zero-dimensional, first countable, lindelöf [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 16 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is not completely normal, zero-dimensional, first countable, lindelöf? -/
def OtherPropertiesRowMUA4x046NotCompletelyNormalAndZeroDimensionalAndFirstCoH458E46 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): hausdorff, not urysohn, not locally connected, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 16 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is hausdorff, not urysohn, not locally connected, countably compact? -/
def OtherPropertiesRowMUA4x047T2AndNotUrysohnAndNotLocallyConnectedAndCountabHF0293C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): totally disconnected, first countable, not separable, lindelöf, not compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 16 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is totally disconnected, first countable, not separable, lindelöf, not
compact? -/
def OtherPropertiesRowMUA5x048TotallyDisconnectedAndFirstCountableAndNotSeparH0EDA18 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      TotallyDisconnectedSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, completely normal, not perfectly normal, path connected, first countable,
lindelöf [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 16 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, completely normal, not perfectly normal, path
connected, first countable, lindelöf? -/
def OtherPropertiesRowMUA6x049RegularAndCompletelyNormalAndNotPerfectlyNormalHCB66CF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(PerfectlyNormalSpace X) ∧
      RegularSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): completely regular, completely normal, path connected, first countable, not separable,
lindelöf [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 16 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely regular, completely normal, path connected,
first countable, not separable, lindelöf? -/
def OtherPropertiesRowMUA6x050CompletelyRegularAndCompletelyNormalAndPathConnHA47DDE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      CompletelyRegularSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): hausdorff, not urysohn, not locally path connected, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 28 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is hausdorff, not urysohn, not locally path connected, countably compact? -/
def OtherPropertiesRowMUA4x051T2AndNotUrysohnAndNotLocallyPathConnectedAndCouH1377C0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not completely normal, locally path connected, not first countable,
sequentially compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 5, 19 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, not completely normal, locally path connected,
not first countable, sequentially compact? -/
def OtherPropertiesRowMUA5x053RegularAndNotCompletelyNormalAndLocallyPathConnHBD5457 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): connected, not path connected, not locally connected, not separable, lindelöf, not
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 14 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is connected, not path connected, not locally
connected, not separable, lindelöf, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x054ConnectedAndNotPathConnectedAndNotLocallyConnecHAA2E6C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      LindelofSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, connected, not first countable, separable, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 30 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, connected, not first countable, separable, not
lindelöf? -/
def OtherPropertiesRowMUA5x055CompletelyNormalAndConnectedAndNotFirstCountablHCC34AF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, locally connected, not locally path connected, separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 42 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, locally connected, not locally path connected, separable,
σ-compact? -/
def OtherPropertiesRowMUA5x057RegularAndLocallyConnectedAndNotLocallyPathConnH9DC603 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): not regular, normal, connected, not path connected, countably compact, not weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 24 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not regular, normal, connected, not path connected,
countably compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x058NotRegularAndNormalAndConnectedAndNotPathConnecHFB69D6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, locally path connected, not first countable, not lindelöf,
sequentially compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 5, 12 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely regular, locally path connected, not first
countable, not lindelöf, sequentially compact? -/
def OtherPropertiesRowMUA5x059CompletelyRegularAndLocallyPathConnectedAndNotFH5E38E1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      LocallyPathConnectedSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): hausdorff, locally path connected, not separable, lindelöf, not compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 35 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is hausdorff, locally path connected, not separable, lindelöf, not compact?
-/
def OtherPropertiesRowMUA5x060T2AndLocallyPathConnectedAndNotSeparableAndLindH3282F1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T2Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): not completely normal, zero-dimensional, first countable, σ-compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is not completely normal, zero-dimensional, first countable, σ-compact? -/
def OtherPropertiesRowMUA4x061NotCompletelyNormalAndZeroDimensionalAndFirstCoH34F989 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      FirstCountableTopology X ∧
      SigmaCompactSpace X ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, locally connected, separable, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 36 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is normal, connected, not path connected, locally connected,
separable, weakly locally compact? -/
def OtherPropertiesRowMUA6x064NormalAndConnectedAndNotPathConnectedAndLocallyHB148BD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, connected, not separable, weakly locally compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is perfectly normal, connected, not separable, weakly locally compact? -/
def OtherPropertiesRowMUA4x065PerfectlyNormalAndConnectedAndNotSeparableAndWeH096B96 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, locally connected, separable, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 5, 23 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is regular, not normal, locally connected, separable, countably compact? -/
def OtherPropertiesRowMUA5x066RegularAndNotNormalAndLocallyConnectedAndSeparaHD7319C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): t₁, connected, separable, not lindelöf, countably compact, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, connected, separable, not lindelöf, countably compact, weakly
locally compact? -/
def OtherPropertiesRowMUA6x067T1AndConnectedAndSeparableAndNotLindelofAndCounH9646D6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T1Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, locally connected, separable, not lindelöf, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 47 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, locally connected, separable, not lindelöf,
countably compact? -/
def OtherPropertiesRowMUA5x068CompletelyRegularAndLocallyConnectedAndSeparablHAC05C3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, locally connected, first countable, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 25 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, locally connected, first countable, weakly locally
compact? -/
def OtherPropertiesRowMUA5x070RegularAndNotNormalAndLocallyConnectedAndFirstCHC09C5E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not regular, normal, connected, not path connected, locally connected, not compact,
σ-compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 8 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is not regular, normal, connected, not path connected, locally
connected, not compact, σ-compact? -/
def OtherPropertiesRowMUA7x071NotRegularAndNormalAndConnectedAndNotPathConnecHC1238F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, not normal, locally connected, first countable, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, not normal, locally connected, first countable,
countably compact? -/
def OtherPropertiesRowMUA5x072CompletelyRegularAndNotNormalAndLocallyConnecteH835956 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      CountablyCompactSpace X ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(NormalSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, first countable, separable, not lindelöf, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 5, 18 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is regular, first countable, separable, not lindelöf, countably compact? -/
def OtherPropertiesRowMUA5x074RegularAndFirstCountableAndSeparableAndNotLindeH463865 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not t₀, normal, not completely normal, connected, separable, not lindelöf, weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 7 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is not t₀, normal, not completely normal, connected, separable,
not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA7x075NotT0AndNormalAndNotCompletelyNormalAndConnecteH68DC72 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(T0Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): regular, completely normal, connected, not locally connected, not first countable, not
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 9 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is regular, completely normal, connected, not
locally connected, not first countable, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x076RegularAndCompletelyNormalAndConnectedAndNotLocH9B5D6F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LocallyConnectedSpace X) ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, first countable, separable, not compact, sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, first countable, separable, not compact,
sequentially compact? -/
def OtherPropertiesRowMUA5x077CompletelyRegularAndFirstCountableAndSeparableAH2084BB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyRegularSpace X ∧
      FirstCountableTopology X ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, not completely normal, locally path connected, not separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 32 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, not completely normal, locally path connected, not separable,
σ-compact? -/
def OtherPropertiesRowMUA5x078T1AndNotCompletelyNormalAndLocallyPathConnectedH6B5BEB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, countably compact, not sequentially compact, not
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 14 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is normal, connected, not path connected, countably compact,
not sequentially compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x081NormalAndConnectedAndNotPathConnectedAndCountabH9E4AAB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not regular, normal, connected, not lindelöf, countably compact, not sequentially
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 6 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is not regular, normal, connected, not lindelöf,
countably compact, not sequentially compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x082NotRegularAndNormalAndConnectedAndNotLindelofAnHEA97E4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): connected, not path connected, first countable, not second countable, separable,
lindelöf, not compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 6 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is connected, not path connected,
first countable, not second countable, separable, lindelöf, not compact, weakly locally compact?
-/
def OtherPropertiesRowMUA8x083ConnectedAndNotPathConnectedAndFirstCountableAnHFDF924 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, completely normal, not connected, locally connected, not locally path connected, not
second countable, separable, σ-compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 6 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, completely normal, not
connected, locally connected, not locally path connected, not second countable, separable,
σ-compact? -/
def OtherPropertiesRowMUA8x084T0AndCompletelyNormalAndNotConnectedAndLocallyCH75A8F4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PreconnectedSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, locally connected, countably compact, not weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 18 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is normal, connected, not path connected, locally connected,
countably compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x085NormalAndConnectedAndNotPathConnectedAndLocallyH899754 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not completely regular, normal, path connected, not compact, countably compact, not
sequentially compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 7, 6 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is not completely regular, normal,
path connected, not compact, countably compact, not sequentially compact, weakly locally compact?
-/
def OtherPropertiesRowMUA7x086NotCompletelyRegularAndNormalAndPathConnectedAnH9B5FEB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      ¬(CompletelyRegularSpace X) ∧
      CountablyCompactSpace X ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(SeqCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, locally connected, first countable, sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, locally connected, first countable, sequentially
compact? -/
def OtherPropertiesRowMUA5x087RegularAndNotNormalAndLocallyConnectedAndFirstCH300F82 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, connected, not lindelöf, weakly locally compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is perfectly normal, connected, not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA4x088PerfectlyNormalAndConnectedAndNotLindelofAndWeaHA3C0E1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      PerfectlyNormalSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): completely normal, connected, not path connected, locally connected, separable,
σ-compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 18 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely normal, connected, not path connected, locally
connected, separable, σ-compact? -/
def OtherPropertiesRowMUA6x091CompletelyNormalAndConnectedAndNotPathConnectedHEB38F3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, completely normal, not path connected, locally connected, not locally path
connected, not second countable, separable, σ-compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 6
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, completely
normal, not path connected, locally connected, not locally path connected, not second countable,
separable, σ-compact? -/
def OtherPropertiesRowMUA8x092T0AndCompletelyNormalAndNotPathConnectedAndLocaHBE83CC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): urysohn, not regular, locally connected, second countable [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
urysohn, not regular, locally connected, second countable? -/
def OtherPropertiesRowMUA4x093UrysohnAndNotRegularAndLocallyConnectedAndSeconH45C320 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(RegularSpace X) ∧
      SecondCountableTopology X ∧
      T25Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): connected, locally connected, not locally path connected, first countable, not second
countable, separable, lindelöf, not compact, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 5 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
connected, locally connected, not locally path connected, first countable, not second countable,
separable, lindelöf, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA9x094ConnectedAndLocallyConnectedAndNotLocallyPathCoH791BBF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not connected, locally path connected, not first countable, sequentially
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 13 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, not connected, locally path connected, not first
countable, sequentially compact? -/
def OtherPropertiesRowMUA5x095RegularAndNotConnectedAndLocallyPathConnectedAnH858FDA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): path connected, locally connected, not locally path connected, first countable, not
second countable, separable, σ-compact, not countably compact, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 9, 5 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is path connected, locally connected, not locally path connected, first
countable, not second countable, separable, σ-compact, not countably compact, weakly locally
compact? -/
def OtherPropertiesRowMUA9x096PathConnectedAndLocallyConnectedAndNotLocallyPaH76474A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, locally connected, not second countable, compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is perfectly normal, locally connected, not second countable, compact? -/
def OtherPropertiesRowMUA4x098PerfectlyNormalAndLocallyConnectedAndNotSecondCHC85853 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      LocallyConnectedSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): hausdorff, totally disconnected, not totally separated, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 26 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is hausdorff, totally disconnected, not totally separated, countably
compact? -/
def OtherPropertiesRowMUA4x099T2AndTotallyDisconnectedAndNotTotallySeparatedAHEAC8E0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      T2Space X ∧
      TotallyDisconnectedSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, path connected, sequentially compact, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 11 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, path connected, sequentially compact, weakly
locally compact? -/
def OtherPropertiesRowMUA5x100RegularAndNotNormalAndPathConnectedAndSequentiaH9C8D38 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(NormalSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      SeqCompactSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): not t₀, not perfectly normal, zero-dimensional, first countable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not t₀, not perfectly normal, zero-dimensional, first countable,
lindelöf? -/
def OtherPropertiesRowMUA5x101NotT0AndNotPerfectlyNormalAndZeroDimensionalAndH03935B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(PerfectlyNormalSpace X) ∧
      ¬(T0Space X) ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): perfectly normal, locally connected, not second countable, separable, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is perfectly normal, locally connected, not second countable,
separable, weakly locally compact? -/
def OtherPropertiesRowMUA5x102PerfectlyNormalAndLocallyConnectedAndNotSecondCHB7EDCA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): not regular, completely normal, connected, not path connected, not lindelöf, weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 16 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not regular, completely normal, connected, not path
connected, not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA6x103NotRegularAndCompletelyNormalAndConnectedAndNotH21B16B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, not normal, path connected, not locally path connected, not countably compact,
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, not normal, path connected, not locally path
connected, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x104RegularAndNotNormalAndPathConnectedAndNotLocallHCE0D66 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CountablyCompactSpace X) ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(NormalSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, completely normal, locally path connected, not first countable, not lindelöf,
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, completely normal, locally path connected, not
first countable, not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA6x105RegularAndCompletelyNormalAndLocallyPathConnectHCEED2C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): t₁, not hausdorff, not connected, locally connected, sequentially compact, not weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is t₁, not hausdorff, not connected, locally connected,
sequentially compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x106T1AndNotT2AndNotConnectedAndLocallyConnectedAndH2977DF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      LocallyConnectedSpace X ∧
      SeqCompactSpace X ∧
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, not completely normal, locally path connected, first countable, not separable,
lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, not completely normal, locally path
connected, first countable, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA7x107NormalAndNotCompletelyNormalAndLocallyPathConneHCDEA7A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not regular, normal, connected, not path connected, not separable, not lindelöf,
countably compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is not regular, normal, connected, not path connected, not
separable, not lindelöf, countably compact? -/
def OtherPropertiesRowMUA7x108NotRegularAndNormalAndConnectedAndNotPathConnecH9069A3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, connected, not path connected, first countable, separable, not lindelöf, not
countably compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is normal, connected, not path connected, first countable,
separable, not lindelöf, not countably compact? -/
def OtherPropertiesRowMUA7x109NormalAndConnectedAndNotPathConnectedAndFirstCoH746E32 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, connected, not path connected, not locally connected, not first countable, not
countably compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 7, 10 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is normal, connected, not path
connected, not locally connected, not first countable, not countably compact, weakly locally
compact? -/
def OtherPropertiesRowMUA7x110NormalAndConnectedAndNotPathConnectedAndNotLocaH44DBC2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, not completely normal, connected, not path connected, locally connected, not
lindelöf, sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, not completely normal, connected, not
path connected, locally connected, not lindelöf, sequentially compact? -/
def OtherPropertiesRowMUA7x111NormalAndNotCompletelyNormalAndConnectedAndNotPHD5F8B6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): regular, completely normal, path connected, locally connected, not locally path
connected, first countable, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 7, 4
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is regular, completely
normal, path connected, locally connected, not locally path connected, first countable, weakly
locally compact? -/
def OtherPropertiesRowMUA7x112RegularAndCompletelyNormalAndPathConnectedAndLoH2A5AED : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): completely normal, connected, locally connected, not locally path connected, not second
countable, separable, not compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 4
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is completely normal,
connected, locally connected, not locally path connected, not second countable, separable, not
compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x113CompletelyNormalAndConnectedAndLocallyConnectedH004B13 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): normal, not completely normal, connected, not path connected, locally connected, not
lindelöf, not countably compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 4
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is normal, not
completely normal, connected, not path connected, locally connected, not lindelöf, not countably
compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x114NormalAndNotCompletelyNormalAndConnectedAndNotPH727ABF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, not urysohn, connected, not path connected, first countable, not separable,
lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, not urysohn, connected, not path
connected, first countable, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA8x115T1AndNotUrysohnAndConnectedAndNotPathConnectedAH9489FB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T1Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): not regular, normal, not completely normal, not connected, locally connected, not
locally path connected, not first countable, lindelöf, not σ-compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not
regular, normal, not completely normal, not connected, locally connected, not locally path
connected, not first countable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA9x116NotRegularAndNormalAndNotCompletelyNormalAndNotHD80E38 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, normal, not connected, locally connected, not locally path connected, not
separable, σ-compact, not weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 4
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, normal,
not connected, locally connected, not locally path connected, not separable, σ-compact, not weakly
locally compact? -/
def OtherPropertiesRowMUA9x117T0AndNotT1AndNormalAndNotConnectedAndLocallyConHDCDDAD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T0Space X ∧
      ¬(T1Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, not completely normal, connected, not path connected, separable, not countably
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, not completely normal, connected, not
path connected, separable, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x118NormalAndNotCompletelyNormalAndConnectedAndNotPH2CEE77 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, normal, not connected, locally connected, not locally path connected, not
first countable, lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 4 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, normal, not
connected, locally connected, not locally path connected, not first countable, lindelöf, not
σ-compact? -/
def OtherPropertiesRowMUA9x119T0AndNotT1AndNormalAndNotConnectedAndLocallyConH9FBD09 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, locally path connected, not second countable, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is perfectly normal, locally path connected, not second countable,
countably compact? -/
def OtherPropertiesRowMUA4x120PerfectlyNormalAndLocallyPathConnectedAndNotSecH6E8FD5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      LocallyPathConnectedSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): not completely regular, completely normal, connected, not path connected, not compact,
countably compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 8 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is not completely regular, completely normal, connected, not path
connected, not compact, countably compact? -/
def OtherPropertiesRowMUA6x121NotCompletelyRegularAndCompletelyNormalAndConneHD5F89B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(CompletelyRegularSpace X) ∧
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, path connected, separable, not lindelöf, not sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, path connected, separable, not lindelöf, not
sequentially compact? -/
def OtherPropertiesRowMUA5x122CompletelyNormalAndPathConnectedAndSeparableAndH9BE540 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(LindelofSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): not t₁, zero-dimensional, first countable, not separable, lindelöf [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is not t₁, zero-dimensional, first countable, not separable, lindelöf? -/
def OtherPropertiesRowMUA5x123NotT1AndZeroDimensionalAndFirstCountableAndNotSH6A99F3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(T1Space X) ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): perfectly normal, locally path connected, not second countable, lindelöf, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is perfectly normal, locally path connected, not second countable,
lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA5x124PerfectlyNormalAndLocallyPathConnectedAndNotSecH0310F6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not regular, normal, connected, not path connected, not separable, not compact,
sequentially compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not regular, normal, connected, not path connected, not
separable, not compact, sequentially compact? -/
def OtherPropertiesRowMUA7x125NotRegularAndNormalAndConnectedAndNotPathConnecH1897A8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): urysohn, totally disconnected, not totally separated, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 22 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is urysohn, totally disconnected, not totally separated, countably compact?
-/
def OtherPropertiesRowMUA4x126UrysohnAndTotallyDisconnectedAndNotTotallySeparHFBC84A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(TotallySeparatedSpace X) ∧
      T25Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): completely normal, path connected, locally connected, not locally path connected, not
second countable, separable, not countably compact, weakly locally compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 8, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is completely normal, path connected, locally connected, not locally path connected, not second
countable, separable, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x127CompletelyNormalAndPathConnectedAndLocallyConneH7861C5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not hausdorff, normal, not path connected, locally connected, not locally path
connected, not separable, σ-compact, not weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not
hausdorff, normal, not path connected, locally connected, not locally path connected, not
separable, σ-compact, not weakly locally compact? -/
def OtherPropertiesRowMUA9x128T0AndNotT2AndNormalAndNotPathConnectedAndLocallH4D295C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T0Space X ∧
      ¬(T2Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, connected, not path connected, separable, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, connected, not path connected, separable, not
lindelöf? -/
def OtherPropertiesRowMUA5x129CompletelyNormalAndConnectedAndNotPathConnectedHB7CFA7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, path connected, not locally path connected, separable, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, path connected, not locally path connected,
separable, not lindelöf? -/
def OtherPropertiesRowMUA5x130CompletelyNormalAndPathConnectedAndNotLocallyPaH4047DC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, locally connected, sequentially compact, not
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 12 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is normal, connected, not path connected, locally connected,
sequentially compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x132NormalAndConnectedAndNotPathConnectedAndLocallyHB82033 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      SeqCompactSpace X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, completely normal, locally path connected, not first countable, not compact,
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, completely normal, locally path connected, not
first countable, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x134RegularAndCompletelyNormalAndLocallyPathConnectHA93F0C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): t₁, not urysohn, not connected, locally connected, sequentially compact, not weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is t₁, not urysohn, not connected, locally connected, sequentially
compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x135T1AndNotUrysohnAndNotConnectedAndLocallyConnectHA86D58 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      LocallyConnectedSpace X ∧
      SeqCompactSpace X ∧
      T1Space X ∧
      ¬(T25Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₁, completely normal, connected, not locally connected, not first countable, not
lindelöf, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, completely normal, connected, not locally
connected, not first countable, not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA7x140T1AndCompletelyNormalAndConnectedAndNotLocallyCHE8BB93 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      T1Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): hausdorff, completely normal, connected, not locally connected, not first countable, not
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 6 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is hausdorff, completely normal, connected, not
locally connected, not first countable, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x141T2AndCompletelyNormalAndConnectedAndNotLocallyCH0A1A7F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LocallyConnectedSpace X) ∧
      T2Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): locally connected, not locally path connected, metrizable, σ-compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is locally connected, not locally path connected, metrizable, σ-compact? -/
def OtherPropertiesRowMUA4x142LocallyConnectedAndNotLocallyPathConnectedAndMeH640FAB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, locally connected, separable, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 29 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, locally connected, separable, weakly locally
compact? -/
def OtherPropertiesRowMUA5x143RegularAndNotNormalAndLocallyConnectedAndSeparaHF53372 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, locally path connected, first countable, not separable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, locally path connected, first countable, not separable,
lindelöf? -/
def OtherPropertiesRowMUA5x144RegularAndLocallyPathConnectedAndFirstCountableH14BBCE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not completely normal, totally disconnected, first countable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not completely normal, totally disconnected, first countable,
lindelöf? -/
def OtherPropertiesRowMUA5x145RegularAndNotCompletelyNormalAndTotallyDisconneHE79DA9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      RegularSpace X ∧
      TotallyDisconnectedSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, not normal, connected, separable, countably compact, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, connected, separable, countably compact, weakly
locally compact? -/
def OtherPropertiesRowMUA6x146RegularAndNotNormalAndConnectedAndSeparableAndCH65A47B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, normal, connected, separable, not lindelöf, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, normal, connected, separable, not lindelöf, weakly locally
compact? -/
def OtherPropertiesRowMUA6x147RegularAndNormalAndConnectedAndSeparableAndNotLH006B3C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): perfectly normal, connected, not path connected, not second countable, not compact,
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 2 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is perfectly normal, connected, not path connected, not
second countable, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x148PerfectlyNormalAndConnectedAndNotPathConnectedAH5B38AA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): hausdorff, not urysohn, locally path connected, not first countable, lindelöf, not
σ-compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is hausdorff, not urysohn, locally path connected, not first
countable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA6x149T2AndNotUrysohnAndLocallyPathConnectedAndNotFirH2894D5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, connected, not path connected, not locally connected, not lindelöf, countably
compact, not sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, connected, not path connected, not
locally connected, not lindelöf, countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA7x150NormalAndConnectedAndNotPathConnectedAndNotLocaH4A82E8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SeqCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₀, completely normal, locally connected, not locally path connected, separable, not
lindelöf, countably compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₀, completely normal, locally connected, not
locally path connected, separable, not lindelöf, countably compact? -/
def OtherPropertiesRowMUA7x151T0AndCompletelyNormalAndLocallyConnectedAndNotLHFB1B27 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₁, normal, not totally disconnected, separable, not lindelöf, countably compact, weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is t₁, normal, not totally disconnected, separable, not lindelöf,
countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x152T1AndNormalAndNotTotallyDisconnectedAndSeparablHFAFDFE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T1Space X ∧
      ¬(TotallyDisconnectedSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₀, perfectly normal, connected, not path connected, first countable, not separable, not
metrizable [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is t₀, perfectly normal, connected, not path connected, first
countable, not separable, not metrizable? -/
def OtherPropertiesRowMUA7x153T0AndPerfectlyNormalAndConnectedAndNotPathConneHA42841 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): not regular, normal, not completely normal, connected, not path connected, not first
countable, not separable, not lindelöf [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is not regular, normal, not
completely normal, connected, not path connected, not first countable, not separable, not
lindelöf? -/
def OtherPropertiesRowMUA8x154NotRegularAndNormalAndNotCompletelyNormalAndConHAD8189 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): regular, not completely normal, connected, not locally connected, first countable,
lindelöf, not compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is regular, not completely normal,
connected, not locally connected, first countable, lindelöf, not compact, weakly locally compact?
-/
def OtherPropertiesRowMUA8x155RegularAndNotCompletelyNormalAndConnectedAndNotHDD9431 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): normal, path connected, locally connected, not locally path connected, not lindelöf,
countably compact, not sequentially compact, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 8, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is normal,
path connected, locally connected, not locally path connected, not lindelöf, countably compact,
not sequentially compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x156NormalAndPathConnectedAndLocallyConnectedAndNotH0A017D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(SeqCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): regular, not completely normal, path connected, locally connected, not first countable,
not lindelöf, sequentially compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is regular, not
completely normal, path connected, locally connected, not first countable, not lindelöf,
sequentially compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x157RegularAndNotCompletelyNormalAndPathConnectedAnHF54334 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      SeqCompactSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, connected, not locally connected, first countable, not separable, lindelöf, not
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, connected, not locally connected, first
countable, not separable, lindelöf, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x158T1AndConnectedAndNotLocallyConnectedAndFirstCouHFAA57D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T1Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): hausdorff, not urysohn, connected, not path connected, locally connected, not first
countable, lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is hausdorff, not urysohn, connected, not path
connected, locally connected, not first countable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA8x159T2AndNotUrysohnAndConnectedAndNotPathConnectedAH148641 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): not regular, normal, not completely normal, not connected, locally path connected, first
countable, not second countable, lindelöf, not σ-compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not regular,
normal, not completely normal, not connected, locally path connected, first countable, not second
countable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA9x160NotRegularAndNormalAndNotCompletelyNormalAndNotHEAE1E6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): regular, normal, not completely normal, path connected, locally connected, not locally
path connected, not first countable, not lindelöf, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is regular,
normal, not completely normal, path connected, locally connected, not locally path connected, not
first countable, not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA9x161RegularAndNormalAndNotCompletelyNormalAndPathCoH16DA35 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, connected, not path connected, not locally connected, first countable, not
separable, not lindelöf, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, connected, not path
connected, not locally connected, first countable, not separable, not lindelöf, weakly locally
compact? -/
def OtherPropertiesRowMUA9x162T0AndNotT1AndConnectedAndNotPathConnectedAndNotH7DE5CC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T0Space X ∧
      ¬(T1Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): not regular, normal, not completely normal, not connected, locally connected, first
countable, not second countable, separable, lindelöf, not σ-compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 10, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not
regular, normal, not completely normal, not connected, locally connected, first countable, not
second countable, separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA10x163NotRegularAndNormalAndNotCompletelyNormalAndNoH33070D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): hausdorff, not completely normal, connected, not locally connected, first countable,
σ-compact, not countably compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is hausdorff, not
completely normal, connected, not locally connected, first countable, σ-compact, not countably
compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x164T2AndNotCompletelyNormalAndConnectedAndNotLocalH5718C8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      SigmaCompactSpace X ∧
      T2Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not hausdorff, completely normal, not connected, locally connected, not locally path
connected, not second countable, separable, lindelöf [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not hausdorff,
completely normal, not connected, locally connected, not locally path connected, not second
countable, separable, lindelöf? -/
def OtherPropertiesRowMUA9x165T0AndNotT2AndCompletelyNormalAndNotConnectedAndH93A595 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PreconnectedSpace X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₀, completely normal, locally connected, not first countable, separable, not compact,
sequentially compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is t₀, completely normal, locally connected, not first
countable, separable, not compact, sequentially compact? -/
def OtherPropertiesRowMUA7x166T0AndCompletelyNormalAndLocallyConnectedAndNotFH3CC9A9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, not path connected, locally path connected, not separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 22 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, not path connected, locally path connected, not separable,
σ-compact? -/
def OtherPropertiesRowMUA5x167T1AndNotPathConnectedAndLocallyPathConnectedAndHA93020 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyPathConnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): t₀, not t₁, normal, not completely normal, not connected, locally connected, not
locally path connected, not second countable, lindelöf, not σ-compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 10, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not
t₁, normal, not completely normal, not connected, locally connected, not locally path connected,
not second countable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA10x168T0AndNotT1AndNormalAndNotCompletelyNormalAndNoH1630CC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      ¬(SigmaCompactSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, connected, not path connected, not locally connected, first countable, not
separable, not compact, countably compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, connected, not path
connected, not locally connected, first countable, not separable, not compact, countably compact?
-/
def OtherPropertiesRowMUA9x169T0AndNotT1AndConnectedAndNotPathConnectedAndNotH06714F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, locally connected, not first countable, separable, sequentially
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 21 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely regular, locally connected, not first
countable, separable, sequentially compact? -/
def OtherPropertiesRowMUA5x170CompletelyRegularAndLocallyConnectedAndNotFirstH473236 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, locally path connected, separable, not lindelöf, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 14 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely regular, locally path connected, separable,
not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA5x171CompletelyRegularAndLocallyPathConnectedAndSepaH3BC22A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyPathConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not connected, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is regular, not completely regular, not connected, countably compact? -/
def OtherPropertiesRowMUA4x172RegularAndNotCompletelyRegularAndNotConnectedAnHAC2248 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      CountablyCompactSpace X ∧
      RegularSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): completely regular, connected, first countable, separable, not σ-compact, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is completely regular, connected, first countable, separable, not
σ-compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x173CompletelyRegularAndConnectedAndFirstCountableAH41CD68 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, locally path connected, not first countable, not compact, sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 16 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, locally path connected, not first countable, not compact,
sequentially compact? -/
def OtherPropertiesRowMUA5x175RegularAndLocallyPathConnectedAndNotFirstCountaHD6C27A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not connected, first countable [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
regular, not completely regular, not connected, first countable? -/
def OtherPropertiesRowMUA4x176RegularAndNotCompletelyRegularAndNotConnectedAnH6E1D19 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      RegularSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): regular, not perfectly normal, connected, not locally connected, first countable,
σ-compact, not countably compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is regular, not
perfectly normal, connected, not locally connected, first countable, σ-compact, not countably
compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x177RegularAndNotPerfectlyNormalAndConnectedAndNotLH4A5548 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(PerfectlyNormalSpace X) ∧
      RegularSpace X ∧
      SigmaCompactSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): completely regular, connected, separable, not lindelöf, countably compact, weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 6 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is completely regular, connected, separable, not lindelöf,
countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x178CompletelyRegularAndConnectedAndSeparableAndNotHE20DC0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): completely regular, not completely normal, path connected, locally connected, not
locally path connected, not first countable, not σ-compact, not countably compact, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 9, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is completely regular, not completely normal, path connected,
locally connected, not locally path connected, not first countable, not σ-compact, not countably
compact, weakly locally compact? -/
def OtherPropertiesRowMUA9x179CompletelyRegularAndNotCompletelyNormalAndPathCH8A822F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      CompletelyRegularSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₁, perfectly normal, connected, not path connected, first countable, not lindelöf, not
metrizable [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is t₁, perfectly normal, connected, not path connected, first
countable, not lindelöf, not metrizable? -/
def OtherPropertiesRowMUA7x180T1AndPerfectlyNormalAndConnectedAndNotPathConneH16EF2D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, path connected, not first countable, separable, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 18 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, path connected, not first countable, separable, not
lindelöf? -/
def OtherPropertiesRowMUA5x183CompletelyNormalAndPathConnectedAndNotFirstCounH1D2856 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): hausdorff, not urysohn, connected, not path connected, locally connected, not separable,
lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is hausdorff, not urysohn, connected, not path
connected, locally connected, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA8x185T2AndNotUrysohnAndConnectedAndNotPathConnectedAH472BC8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, locally connected, second countable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is normal, connected, not path connected, locally connected, second
countable, σ-compact? -/
def OtherPropertiesRowMUA6x186NormalAndConnectedAndNotPathConnectedAndLocallyHD28A81 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      SecondCountableTopology X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): perfectly normal, connected, not path connected, not second countable, not countably
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 6, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is perfectly normal, connected, not path
connected, not second countable, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x187PerfectlyNormalAndConnectedAndNotPathConnectedAH52540F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, not perfectly normal, connected, not path connected, separable, not countably
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, not perfectly normal, connected, not
path connected, separable, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x189NormalAndNotPerfectlyNormalAndConnectedAndNotPaHA4D176 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(PerfectlyNormalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, not hausdorff, connected, not path connected, first countable, not separable,
lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, not hausdorff, connected, not path
connected, first countable, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA8x192T1AndNotT2AndConnectedAndNotPathConnectedAndFirH5C03BB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): locally connected, zero-dimensional, not second countable, separable [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is locally connected, zero-dimensional, not second countable, separable? -/
def OtherPropertiesRowMUA4x194LocallyConnectedAndZeroDimensionalAndNotSecondCHF2381B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): not hausdorff, totally disconnected, first countable, not separable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not hausdorff, totally disconnected, first countable, not separable,
lindelöf? -/
def OtherPropertiesRowMUA5x195NotT2AndTotallyDisconnectedAndFirstCountableAndH6EA5B9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(T2Space X) ∧
      TotallyDisconnectedSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₀, perfectly normal, locally connected, not metrizable, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₀, perfectly normal, locally connected, not metrizable, weakly locally
compact? -/
def OtherPropertiesRowMUA5x196T0AndPerfectlyNormalAndLocallyConnectedAndNotMeHDB3D7A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      PerfectlyNormalSpace X ∧
      T0Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, connected, not locally connected, separable, not lindelöf, not countably
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, connected, not locally connected,
separable, not lindelöf, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x197NormalAndConnectedAndNotLocallyConnectedAndSepaHA13DFC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): hausdorff, not regular, connected, not path connected, separable, countably compact, not
sequentially compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 7, 1 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is hausdorff, not regular, connected, not path connected,
separable, countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA7x198T2AndNotRegularAndConnectedAndNotPathConnectedAH025303 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      T2Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, not t₁, connected, not path connected, not locally connected, not separable,
compact, not sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₀, not t₁, connected, not path connected, not
locally connected, not separable, compact, not sequentially compact? -/
def OtherPropertiesRowMUA8x199T0AndNotT1AndConnectedAndNotPathConnectedAndNotH9CDE57 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, normal, not connected, not locally connected, first countable, separable, countably
compact, not weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, normal, not connected, not
locally connected, first countable, separable, countably compact, not weakly locally compact? -/
def OtherPropertiesRowMUA8x200T0AndNormalAndNotConnectedAndNotLocallyConnecteHDC6D97 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      CountablyCompactSpace X ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, normal, not connected, locally path connected, first countable, separable, countably
compact, not weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, normal, not connected,
locally path connected, first countable, separable, countably compact, not weakly locally compact?
-/
def OtherPropertiesRowMUA8x201T0AndNormalAndNotConnectedAndLocallyPathConnectH27D6F5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      CountablyCompactSpace X ∧
      FirstCountableTopology X ∧
      LocallyPathConnectedSpace X ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): normal, connected, locally connected, not locally path connected, separable, not
lindelöf, countably compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is normal, connected,
locally connected, not locally path connected, separable, not lindelöf, countably compact, weakly
locally compact? -/
def OtherPropertiesRowMUA8x202NormalAndConnectedAndLocallyConnectedAndNotLocaHE61756 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, completely normal, not connected, locally connected, not locally path connected, not
first countable, separable, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 3
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, completely
normal, not connected, locally connected, not locally path connected, not first countable,
separable, weakly locally compact? -/
def OtherPropertiesRowMUA8x203T0AndCompletelyNormalAndNotConnectedAndLocallyCHE1A354 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): urysohn, not regular, connected, not path connected, locally connected, not first
countable, separable, lindelöf [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is urysohn, not regular, connected, not path
connected, locally connected, not first countable, separable, lindelöf? -/
def OtherPropertiesRowMUA8x204UrysohnAndNotRegularAndConnectedAndNotPathConneHDFFA3E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T25Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, normal, not connected, not totally disconnected, separable, not lindelöf, countably
compact, not sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, normal, not connected, not totally
disconnected, separable, not lindelöf, countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA8x205T1AndNormalAndNotConnectedAndNotTotallyDisconneH993ED7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      T1Space X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): not t₀, normal, connected, locally connected, not locally path connected, separable, not
lindelöf, countably compact, not sequentially compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not t₀, normal,
connected, locally connected, not locally path connected, separable, not lindelöf, countably
compact, not sequentially compact? -/
def OtherPropertiesRowMUA9x206NotT0AndNormalAndConnectedAndLocallyConnectedAnHC91058 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      ¬(T0Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, not connected, locally connected, not locally path connected, not first
countable, separable, lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 3 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, not connected,
locally connected, not locally path connected, not first countable, separable, lindelöf, not
σ-compact? -/
def OtherPropertiesRowMUA9x207T0AndNotT1AndNotConnectedAndLocallyConnectedAndH8C64C8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, normal, not connected, locally connected, not locally path connected, first
countable, not second countable, separable, compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, normal, not
connected, locally connected, not locally path connected, first countable, not second countable,
separable, compact? -/
def OtherPropertiesRowMUA9x208T0AndNormalAndNotConnectedAndLocallyConnectedAnH42FD0A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, normal, not completely normal, not connected, locally path connected, not first
countable, not separable, σ-compact, not weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀,
normal, not completely normal, not connected, locally path connected, not first countable, not
separable, σ-compact, not weakly locally compact? -/
def OtherPropertiesRowMUA9x209T0AndNormalAndNotCompletelyNormalAndNotConnecteH25B84B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyPathConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T0Space X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, normal, connected, not locally connected, first countable, separable, not
lindelöf, not countably compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 9, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₀, not t₁, normal, connected, not locally
connected, first countable, separable, not lindelöf, not countably compact? -/
def OtherPropertiesRowMUA9x210T0AndNotT1AndNormalAndConnectedAndNotLocallyConH30EE17 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₁, not hausdorff, connected, not path connected, not locally connected, first
countable, not separable, lindelöf, not compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₁, not hausdorff, connected,
not path connected, not locally connected, first countable, not separable, lindelöf, not compact?
-/
def OtherPropertiesRowMUA9x211T1AndNotT2AndConnectedAndNotPathConnectedAndNotH25F65B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): not regular, normal, not completely normal, not connected, locally connected, not
locally path connected, not first countable, not separable, lindelöf, not weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 10, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not regular, normal, not completely normal, not connected, locally
connected, not locally path connected, not first countable, not separable, lindelöf, not weakly
locally compact? -/
def OtherPropertiesRowMUA10x212NotRegularAndNormalAndNotCompletelyNormalAndNoHB74309 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): not t₀, normal, not completely normal, connected, locally path connected, first
countable, not separable, lindelöf, not compact, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 10, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not t₀,
normal, not completely normal, connected, locally path connected, first countable, not separable,
lindelöf, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA10x213NotT0AndNormalAndNotCompletelyNormalAndConnectHA6BC03 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(T0Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): t₀, not t₁, normal, not completely normal, not connected, not locally connected, first
countable, separable, not lindelöf, not weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 10, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not
t₁, normal, not completely normal, not connected, not locally connected, first countable,
separable, not lindelöf, not weakly locally compact? -/
def OtherPropertiesRowMUA10x214T0AndNotT1AndNormalAndNotCompletelyNormalAndNoH79242D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(T1Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 11): not t₀, not regular, normal, not completely normal, connected, locally connected, first
countable, not separable, lindelöf, not compact, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 11, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not t₀,
not regular, normal, not completely normal, connected, locally connected, first countable, not
separable, lindelöf, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA11x215NotT0AndNotRegularAndNormalAndNotCompletelyNorHE5D74C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(T0Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): locally path connected, zero-dimensional, not second countable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is locally path connected, zero-dimensional, not second countable,
lindelöf? -/
def OtherPropertiesRowMUA4x216LocallyPathConnectedAndZeroDimensionalAndNotSecH4AA794 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(SecondCountableTopology X) ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): hausdorff, not perfectly normal, connected, not locally path connected, first countable,
separable, not compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is hausdorff, not perfectly
normal, connected, not locally path connected, first countable, separable, not compact, weakly
locally compact? -/
def OtherPropertiesRowMUA8x217T2AndNotPerfectlyNormalAndConnectedAndNotLocallHC83F5B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(PerfectlyNormalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T2Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, path connected, not locally connected, separable, not σ-compact, not
sequentially compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 7, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is normal, path connected, not
locally connected, separable, not σ-compact, not sequentially compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x218NormalAndPathConnectedAndNotLocallyConnectedAndHE4CD55 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₀, completely normal, locally path connected, not first countable, separable, not
lindelöf, countably compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₀, completely normal, locally path connected,
not first countable, separable, not lindelöf, countably compact? -/
def OtherPropertiesRowMUA7x219T0AndCompletelyNormalAndLocallyPathConnectedAndHCF5FEB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      CountablyCompactSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      LocallyPathConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, locally path connected, first countable, not separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 14 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, locally path connected, first countable, not
separable, σ-compact? -/
def OtherPropertiesRowMUA5x220CompletelyRegularAndLocallyPathConnectedAndFirsH3B800E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      FirstCountableTopology X ∧
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): not urysohn, totally disconnected, first countable, not separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not urysohn, totally disconnected, first countable, not separable,
σ-compact? -/
def OtherPropertiesRowMUA5x221NotUrysohnAndTotallyDisconnectedAndFirstCountabHD63D43 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, perfectly normal, locally path connected, not metrizable, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, perfectly normal, locally path connected, not metrizable, weakly
locally compact? -/
def OtherPropertiesRowMUA5x222T1AndPerfectlyNormalAndLocallyPathConnectedAndNHC20CAC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      PerfectlyNormalSpace X ∧
      T1Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): normal, path connected, locally connected, not locally path connected, separable, not
compact, sequentially compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is normal, path
connected, locally connected, not locally path connected, separable, not compact, sequentially
compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x223NormalAndPathConnectedAndLocallyConnectedAndNotHE772D9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, path connected, not locally connected, first countable, not separable, σ-compact,
not countably compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₁, path connected, not locally
connected, first countable, not separable, σ-compact, not countably compact, weakly locally
compact? -/
def OtherPropertiesRowMUA8x224T1AndPathConnectedAndNotLocallyConnectedAndFirsH7E711D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T1Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, normal, not path connected, not totally separated, separable, not compact, countably
compact, not sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, normal, not path connected, not totally
separated, separable, not compact, countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA8x225T1AndNormalAndNotPathConnectedAndNotTotallySepaH283B6F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CountablyCompactSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      T1Space X ∧
      ¬(TotallySeparatedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 11): not t₀, not completely regular, normal, not completely normal, path connected, locally
connected, first countable, not separable, σ-compact, not countably compact, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 11, 1 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not t₀, not completely regular, normal, not completely
normal, path connected, locally connected, first countable, not separable, σ-compact, not
countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA11x226NotT0AndNotCompletelyRegularAndNormalAndNotComH4FD19A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(CompletelyRegularSpace X) ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      ¬(T0Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not hausdorff, normal, path connected, not locally connected, first countable,
separable, not lindelöf, not sequentially compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not hausdorff,
normal, path connected, not locally connected, first countable, separable, not lindelöf, not
sequentially compact? -/
def OtherPropertiesRowMUA9x227T0AndNotT2AndNormalAndPathConnectedAndNotLocallHA3CA25 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not hausdorff, completely normal, not connected, locally connected, not locally path
connected, not first countable, lindelöf, not weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not
hausdorff, completely normal, not connected, locally connected, not locally path connected, not
first countable, lindelöf, not weakly locally compact? -/
def OtherPropertiesRowMUA9x228T0AndNotT2AndCompletelyNormalAndNotConnectedAndHF78155 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      T0Space X ∧
      ¬(T2Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): not completely regular, normal, not completely normal, not path connected, locally
connected, not locally path connected, not first countable, not separable, σ-compact, not weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 10, 1 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not completely regular, normal, not completely normal,
not path connected, locally connected, not locally path connected, not first countable, not
separable, σ-compact, not weakly locally compact? -/
def OtherPropertiesRowMUA10x229NotCompletelyRegularAndNormalAndNotCompletelyNH06CFD3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(CompletelyRegularSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): t₀, not hausdorff, normal, not completely normal, not connected, locally connected,
first countable, not separable, lindelöf, not σ-compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 10, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not hausdorff,
normal, not completely normal, not connected, locally connected, first countable, not separable,
lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA10x231T0AndNotT2AndNormalAndNotCompletelyNormalAndNoH3204C1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₀, completely normal, locally connected, not locally path connected, separable, not
compact, sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₀, completely normal, locally connected, not
locally path connected, separable, not compact, sequentially compact? -/
def OtherPropertiesRowMUA7x232T0AndCompletelyNormalAndLocallyConnectedAndNotLH9E6AC0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): urysohn, not completely regular, connected, not path connected, separable, countably
compact, not sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is urysohn, not completely regular, connected,
not path connected, separable, countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA7x233UrysohnAndNotCompletelyRegularAndConnectedAndNoH78013B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      T25Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, normal, not path connected, not locally connected, first countable, separable,
sequentially compact, not weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, normal, not
path connected, not locally connected, first countable, separable, sequentially compact, not
weakly locally compact? -/
def OtherPropertiesRowMUA8x234T0AndNormalAndNotPathConnectedAndNotLocallyConnH2DA195 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X ∧
      T0Space X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): not t₀, normal, path connected, locally connected, not locally path connected,
separable, not compact, countably compact, not sequentially compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not t₀,
normal, path connected, locally connected, not locally path connected, separable, not compact,
countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA9x236NotT0AndNormalAndPathConnectedAndLocallyConnectH325D8E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      ¬(T0Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₁, not hausdorff, connected, not path connected, not locally connected, first
countable, not separable, σ-compact, not countably compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₁, not hausdorff,
connected, not path connected, not locally connected, first countable, not separable, σ-compact,
not countably compact? -/
def OtherPropertiesRowMUA9x238T1AndNotT2AndConnectedAndNotPathConnectedAndNotHA97F99 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): not completely regular, normal, not completely normal, not connected, locally
connected, not locally path connected, not second countable, separable, lindelöf, not σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 10, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not completely regular, normal, not completely normal, not connected,
locally connected, not locally path connected, not second countable, separable, lindelöf, not
σ-compact? -/
def OtherPropertiesRowMUA10x239NotCompletelyRegularAndNormalAndNotCompletelyNH0391EA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(CompletelyRegularSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): t₀, not hausdorff, normal, not completely normal, not path connected, not locally
connected, first countable, separable, not lindelöf, not weakly locally compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 10, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is t₀, not hausdorff, normal, not completely normal, not path connected, not locally connected,
first countable, separable, not lindelöf, not weakly locally compact? -/
def OtherPropertiesRowMUA10x240T0AndNotT2AndNormalAndNotCompletelyNormalAndNoHB9B0C7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(T2Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, completely normal, not path connected, locally connected, not locally path
connected, not first countable, separable, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 8, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀,
completely normal, not path connected, locally connected, not locally path connected, not first
countable, separable, weakly locally compact? -/
def OtherPropertiesRowMUA8x241T0AndCompletelyNormalAndNotPathConnectedAndLocaH3A7D1F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): hausdorff, not urysohn, connected, not path connected, first countable, not separable,
lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is hausdorff, not urysohn, connected, not path
connected, first countable, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA8x242T2AndNotUrysohnAndConnectedAndNotPathConnectedAH6EA13B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, connected, not path connected, not locally connected, first countable, not
separable, not compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, connected, not path
connected, not locally connected, first countable, not separable, not compact, weakly locally
compact? -/
def OtherPropertiesRowMUA9x244T0AndNotT1AndConnectedAndNotPathConnectedAndNotH3983AE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T0Space X ∧
      ¬(T1Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, normal, not path connected, locally connected, not locally path connected, first
countable, not second countable, separable, compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, normal, not
path connected, locally connected, not locally path connected, first countable, not second
countable, separable, compact? -/
def OtherPropertiesRowMUA9x245T0AndNormalAndNotPathConnectedAndLocallyConnectH4B3CEC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X

end TopologyByExample.OpenProblems.FrontierMined
