/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle07

/-!
# Four frontier problems equivalent to the existence of a measurable cardinal

TBE-OP-6657, TBE-OP-6721, TBE-OP-6722 and TBE-OP-6774 ask for a space that is not realcompact
and is, respectively, fully normal, completely metrizable, metrizable, or a CW-complex. Each
class consists of paracompact Hausdorff spaces and contains every discrete space, so each
statement is equivalent to the existence of a set carrying a countably complete ultrafilter
that is not principal, that is, to the existence of a measurable cardinal
(`TopologyByExample.exists_not_realcompactSpace_iff_exists_not_belowMeasurable`).

These equivalences are theorems about the ambient universe. They do not settle the four
statements, and this file contains no consistency certificate for either side.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Conditional

open FrontierMined

/-- TBE-OP-6657 (a fully normal space that is not realcompact) is equivalent to the existence
of a measurable cardinal. -/
theorem frontier6657_iff : Curated100Frontier6657 ↔ ∃ A : Type, ¬BelowMeasurable A :=
  exists_fullyNormalSpace_not_realcompactSpace_iff

/-- TBE-OP-6721 (a completely metrizable space that is not realcompact) is equivalent to the
existence of a measurable cardinal. -/
theorem frontier6721_iff : Curated100Frontier6721 ↔ ∃ A : Type, ¬BelowMeasurable A :=
  exists_isCompletelyMetrizableSpace_not_realcompactSpace_iff

/-- TBE-OP-6722 (a metrizable space that is not realcompact) is equivalent to the existence of
a measurable cardinal. -/
theorem frontier6722_iff : Curated100Frontier6722 ↔ ∃ A : Type, ¬BelowMeasurable A :=
  exists_metrizableSpace_not_realcompactSpace_iff

/-- TBE-OP-6774 (a CW-complex that is not realcompact) is equivalent to the existence of a
measurable cardinal. -/
theorem frontier6774_iff : Curated100Frontier6774 ↔ ∃ A : Type, ¬BelowMeasurable A :=
  exists_cwComplexSpace_not_realcompactSpace_iff

end TopologyByExample.OpenProblems.Conditional
