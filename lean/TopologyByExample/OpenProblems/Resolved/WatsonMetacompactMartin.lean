/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CoveringBridges
public import TopologyByExample.OpenProblems.Resolved.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# Watson's Problem 17 under Martin's axiom

Lucas Wiman's formalisation of the theorem of Gruenhage and Koszmider for
meta-Lindelöf spaces (TBE-OP-3691) covers metacompact spaces in particular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal TopologyByExample.SetTheory

namespace TopologyByExample.OpenProblems.Solutions.WatsonMetacompact

/-- Under `MA(ℵ₁)` every normal locally compact metacompact Hausdorff space is
paracompact. This is the positive direction of TBE-OP-0273. -/
theorem op0273_of_martinsAxiom (h : MartinsAxiomKappa (ℵ₁ : Cardinal.{0})) :
    SetTheoreticFlagship.WatsonLocallyCompactNormalMetacompactParacompact := by
  intro X _ ht hl hn _
  exact TbeOp3691.proved h X ht hl hn (isMetaLindelof_iff_metaLindelofSpace.2 meta_of_metacompact)

end TopologyByExample.OpenProblems.Solutions.WatsonMetacompact
