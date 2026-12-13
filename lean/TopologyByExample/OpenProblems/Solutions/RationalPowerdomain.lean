/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.Operators.SmythPowerdomain

/-!
# The upper Vietoris hyperspace of the rationals as a Scott space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.RationalPowerdomain

open FrontierMined SmythPowerdomain

/-- Resolution of TBE-OP-5127. -/
theorem op5127 : NonHausdorffDomainTheoryRowMUA4x008ScottAndNotLocallyCompactAndNotCountabHDB031C :=
  ⟨SmythPowerdomain ℚ, inferInstance, not_countable, firstCountableTopology,
    not_locallyCompactSpace, scottTopologySpace_metric, t0Space⟩

/-- Resolution of TBE-OP-5129. -/
theorem op5129 : NonHausdorffDomainTheoryRowMUA4x010WellFilteredAndScottAndNotCoreCompactAHAA8FCF :=
  ⟨SmythPowerdomain ℚ, inferInstance, not_coreCompactSpace, not_countable,
    scottTopologySpace_metric, t0Space, wellFilteredSpace inferInstance inferInstance⟩

/-- Resolution of TBE-OP-5136. -/
theorem op5136 : NonHausdorffDomainTheoryRowMUA4x018WellFilteredAndScottAndNotLocallyCompaH8EBF62 :=
  ⟨SmythPowerdomain ℚ, inferInstance, coherentSpace, not_locallyCompactSpace,
    scottTopologySpace_metric, t0Space, wellFilteredSpace inferInstance inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.RationalPowerdomain
