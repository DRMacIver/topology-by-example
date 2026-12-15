/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Theorems.LindelofSubparacompact
public import TopologyByExample.Theorems.Paracompactness

/-!
# Tsaban (2026): consistent negative resolution of the D-space problem under CH

This file formalizes Theorem 1.1 and its main covering-property consequences from
Boaz Tsaban, *A consistent solution of the D-space Problem* (arXiv:2609.08039, September 2026):

Assuming the Continuum Hypothesis (`𝔠 = ℵ₁`), there exists a zero-dimensional (hence regular,
`T₁`, `T₂`, `T₃.₅`), hereditarily Lindelöf (hence Lindelöf, paracompact, subparacompact)
topological space `X` that is not a D-space.

Combined with the library's certified consistency of CH (`Forcing.chIndependentOfZFC`), this
gives consistent negative answers under CH to:

* `TBE-OP-0012` (`VanDouwenLindelofDSpace`): van Douwen's Lindelöf D-space problem.
* `TBE-OP-0152` (`EisworthHereditarilyLindelofIsDSpace`): hereditarily Lindelöf D-space problem.
* `TBE-OP-0269` (`GruenhageParacompactDSpace`): paracompact Hausdorff D-space problem.
* `TBE-OP-0978` (`GruenhageSubparacompactDSpace`): regular subparacompact D-space problem.

The construction and its properties live in the library module
`TopologyByExample.Spaces.TsabanDSpace` (the space `TopologyByExample.TsabanSpace`); this file
applies them to the catalogue statements.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TsabanDSpace

open SetTheoreticFlagship Opit2Ch01To17 Forcing

/-- Under CH, `VanDouwenLindelofDSpace` (`TBE-OP-0012`) fails. -/
theorem not_vanDouwen_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ VanDouwenLindelofDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  intro h
  exact hnotD (h X inferInstance inferInstance inferInstance)

/-- Under CH, `EisworthHereditarilyLindelofIsDSpace` (`TBE-OP-0152`) fails. -/
theorem not_eisworth_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ EisworthHereditarilyLindelofIsDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  intro h
  exact hnotD (h X inferInstance inferInstance hHL)

/-- Under CH, `GruenhageParacompactDSpace` (`TBE-OP-0269`) fails. -/
theorem not_gruenhageParacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ GruenhageParacompactDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  have : ParacompactSpace X := ParacompactSpace.of_regularSpace_of_lindelofSpace
  intro h
  exact hnotD (h X inferInstance this)

/-- Under CH, `GruenhageSubparacompactDSpace` (`TBE-OP-0978`) fails. -/
theorem not_gruenhageSubparacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ GruenhageSubparacompactDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  have hSub : IsSubparacompact X :=
    SigmaDiscreteClosedRefinable.of_regularSpace_of_lindelofSpace X
  intro h
  exact hnotD (h X inferInstance inferInstance hSub)

/-- Certified consistency of CH (`𝔠 = ℵ₁`), witnessing that each of the four D-space statements
above is refutable under a hypothesis consistent with ZFC. -/
def chConsistent : ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.TsabanDSpace
