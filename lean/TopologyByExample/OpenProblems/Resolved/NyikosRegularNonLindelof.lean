/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.SparseTwin008

/-!
# Nyikos's Problem 1 and its regular non-Lindelöf form

A first countable countably compact Hausdorff space is regular, and a regular Lindelöf countably
compact space is compact, so a witness to Nyikos's Problem 1 is a regular, first countable,
separable, countably compact, non-Lindelöf space. Conversely the Kolmogorov quotient of such a
space is Hausdorff and keeps the other properties, and it is not compact since compact spaces are
Lindelöf. Hence TBE-OP-5207 is equivalent to TBE-OP-0008.

This file was written by Claude Fable (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open TopologicalSpace Topology Set

namespace TopologyByExample.OpenProblems.Resolved.NyikosRegularNonLindelof

open FrontierMined

/-- TBE-OP-5207 ↔ TBE-OP-0008 (Nyikos's Problem 1). -/
public theorem op5207_iff_op0008 :
    OtherPropertiesRowMUA5x074RegularAndFirstCountableAndSeparableAndNotLindeH463865 ↔
      NyikosProblem1 := by
  constructor
  · rintro ⟨X, _, hcc, hfc, hnl, hr, hs⟩
    have : RegularSpace (SeparationQuotient X) := KolmogorovQuotient.regularSpace_iff.mpr hr
    refine ⟨SeparationQuotient X, inferInstance, inferInstance,
      KolmogorovQuotient.separableSpace_iff.mpr hs,
      KolmogorovQuotient.firstCountableTopology_iff.mpr hfc,
      KolmogorovQuotient.countablyCompactSpace_iff.mpr hcc, fun hc ↦ hnl ?_⟩
    have : CompactSpace X := KolmogorovQuotient.compactSpace_iff.mp hc
    infer_instance
  · rintro ⟨X, _, ht, hs, hfc, hcc, hnc⟩
    have : RegularSpace X := regularSpace_of_firstCountableTopology_of_countablyCompactSpace
    refine ⟨X, _, hcc, hfc, fun hl ↦ hnc ?_, inferInstance, hs⟩
    have : ParacompactSpace X := paracompactSpace_of_regularSpace_of_lindelofSpace
    exact compactSpace_of_paracompactSpace_of_countablyCompactSpace

end TopologyByExample.OpenProblems.Resolved.NyikosRegularNonLindelof
