/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Theorems.LindelofSubparacompact
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-0798 (and TBE-OP-0297): regular metacompact and subparacompact non-D-spaces under CH

Eisworth's Question 3 (*Open Problems in Topology II*, Ch. 13) asks for a regular `T₁` space that
is metacompact (`EisworthMetacompactNonDSpace`, `TBE-OP-0798`), respectively subparacompact
(`EisworthSubparacompactNonDSpace`, `TBE-OP-0297`), but not a D-space. Under CH, Tsaban's space
(Boaz Tsaban, *A consistent solution of the D-space Problem*, arXiv:2609.08039, 2026) is such a
space: it is regular, Hausdorff and Lindelöf, hence paracompact, hence metacompact, and
subparacompact, and it is not a D-space. Together with the consistency of CH
(`Forcing.chIndependentOfZFC`) this shows that both existence statements are consistent with ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0798

open GeneralAndOrdered Forcing

/-- Under CH, Tsaban's space is a regular `T₁` metacompact non-D-space, so
`EisworthMetacompactNonDSpace` (`TBE-OP-0798`) holds. -/
theorem eisworthMetacompactNonDSpace_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    EisworthMetacompactNonDSpace := by
  have := TsabanSpace.hereditarilyLindelofSpace hCH
  exact ⟨TsabanSpace, inferInstance, inferInstance, inferInstance, inferInstance,
    TsabanSpace.not_vanDouwenDSpace hCH⟩

/-- Under CH, Tsaban's space is a regular `T₁` subparacompact non-D-space, so
`EisworthSubparacompactNonDSpace` (`TBE-OP-0297`) holds. -/
theorem eisworthSubparacompactNonDSpace_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    EisworthSubparacompactNonDSpace := by
  have := TsabanSpace.hereditarilyLindelofSpace hCH
  exact ⟨TsabanSpace, inferInstance, inferInstance, inferInstance,
    SigmaDiscreteClosedRefinable.of_regularSpace_of_lindelofSpace TsabanSpace,
    TsabanSpace.not_vanDouwenDSpace hCH⟩

/-- Certified consistency of CH (`𝔠 = ℵ₁`), the hypothesis under which both existence statements
above hold. -/
def chConsistent : ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.TbeOp0798
