/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# Implications with a premise requiring the failure of CH

Each implication holds under CH because its premise fails. The converse consistency
question asks for the premise together with a counterexample to the conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ContinuumPremises

open CompactaAndHomogeneity EncyclopediaAndHandbook Opit1SetTheoretic PearlTopologyProceedings1
open PearlTopologyProceedings2 SetTheoreticFlagship

variable (h : (𝔠 : Cardinal.{0}) = ℵ₁)

include h

/-- TBE-OP-0289 holds under CH. -/
theorem efimov : HartEfimovMaNotCh :=
  fun hm => (hm.2 h).elim

/-- TBE-OP-0405 holds under CH. -/
theorem compactSize : PearlClassic5MaNotChSepCompactT5CardLtTwoPowC :=
  fun hm => (hm.2 h).elim

/-- TBE-OP-0551 holds under CH. -/
theorem dowker : MaNotChNoAlephOneDowker :=
  fun hm => (hm.2 h).elim

/-- TBE-OP-1018 holds under CH. -/
theorem metrizable : PearlK06MaNotChPerfectlyNormalLcCompactMetric :=
  fun hm => (hm.2 h).elim

/-- TBE-OP-1352 holds under CH. -/
theorem sequential : PearlClassic5MaNotChSepCompactT5SeqCompact :=
  fun hm => (hm.2 h).elim

/-- TBE-OP-1356 holds under CH. -/
theorem tight : ArhangelskiiS32P1MaNotChCompactCccCountablyTightCardLeC :=
  fun _ hn => (hn h).elim

/-- TBE-OP-2110 holds under CH. -/
theorem reed : ReedMaNotChPerfectlyNormalLocallyCompactSubparacompact :=
  fun _ hn => (hn.ne h.symm).elim

/-- TBE-OP-2955 holds under CH. -/
theorem separable : ArhangelskiiS32P2MaNotChCountablyCompactHereditarilySeparableCardLeC :=
  fun _ hn => (hn h).elim

/-- TBE-OP-2974 holds under CH. -/
theorem character : WatsonNotChNormalNonCwhCharContinuum :=
  fun hn => (hn h).elim

/-- TBE-OP-3039 holds under CH. -/
theorem maps : HartEfimovMaMapsOntoCubeAleph1 :=
  fun hm => (hm.2 h).elim

end TopologyByExample.OpenProblems.Resolved.ContinuumPremises
