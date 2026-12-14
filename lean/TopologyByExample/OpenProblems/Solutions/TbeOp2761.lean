/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof

/-!
# TBE-OP-2761: a submetacompact `C_p(X)` need not be Lindelöf

Problem TBE-OP-2761 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, 2014, Open Problem 4.5.21) asks: if `C_p(X)` is submetacompact for a Tychonoff space
`X`, must `C_p(X)` be Lindelöf? The question is taken from the catalogue's statement.

The answer is no. For `X = [0, ω₁]` the function space is metacompact
(`TopologyByExample.CpOrdinal.metacompact_cp`), hence submetacompact (repeat one point-finite
refinement in every layer), but not Lindelöf
(`TopologyByExample.CpOrdinal.not_lindelofSpace_cpSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2761

/-- A metacompact space is submetacompact. -/
theorem isSubmetacompact_of_metacompactSpace {Z : Type*} [TopologicalSpace Z]
    [MetacompactSpace Z] : IsSubmetacompact Z := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, hopen, hcov', hfin, href⟩ :=
    MetacompactSpace.pointFinite_refinement 𝒰 h𝒰 hcov
  refine ⟨fun _ ↦ 𝒱, fun _ ↦ ⟨fun V hV ↦ ⟨hopen V hV, href V hV⟩, hcov'⟩, fun z ↦ ⟨0, ?_⟩⟩
  exact ((hfin z).image (Subtype.val : 𝒱 → Set Z)).subset fun V hV ↦ ⟨⟨V, hV.1⟩, hV.2, rfl⟩

/-- `C_p([0, ω₁])` is submetacompact. -/
theorem isSubmetacompact_cpSpace : IsSubmetacompact (CpSpace (OnePoint OmegaOne)) :=
  @isSubmetacompact_of_metacompactSpace _ _ CpOrdinal.metacompact_cp

/-- A submetacompact function space need not be Lindelöf: `X = [0, ω₁]`. -/
theorem disproved : ¬ CpSubmetacompactImpliesLindelof := fun h ↦
  CpOrdinal.not_lindelofSpace_cpSpace (h (OnePoint OmegaOne) inferInstance isSubmetacompact_cpSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp2761
