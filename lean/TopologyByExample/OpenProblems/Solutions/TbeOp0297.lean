/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Solutions.TsabanDSpace

/-!
# A subparacompact non-D-space under CH

The existence of a regular `T₁` subparacompact space that is not a D-space
(`EisworthSubparacompactNonDSpace`) is the negation of the statement that every regular `T₁`
subparacompact space is a D-space (`GruenhageSubparacompactDSpace`). Under CH the hereditarily
Lindelöf non-D-space of `TsabanDSpace` is regular, `T₁` and subparacompact, so such a space
exists.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0297

open GeneralAndOrdered SetTheoreticFlagship

/-- A regular `T₁` subparacompact non-D-space exists exactly when not every regular `T₁`
subparacompact space is a D-space. -/
theorem eisworthSubparacompactNonDSpace_iff_not_gruenhageSubparacompactDSpace :
    EisworthSubparacompactNonDSpace ↔ ¬ GruenhageSubparacompactDSpace := by
  constructor
  · rintro ⟨X, _, hR, hT, hS, hD⟩ h
    exact hD (h X hR hT hS)
  · intro h
    by_contra h'
    refine h fun X _ hR hT hS ↦ ?_
    by_contra hD
    exact h' ⟨X, inferInstance, hR, hT, hS, hD⟩

/-- Under CH there is a regular `T₁` subparacompact space that is not a D-space. -/
theorem eisworthSubparacompactNonDSpace_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    EisworthSubparacompactNonDSpace :=
  eisworthSubparacompactNonDSpace_iff_not_gruenhageSubparacompactDSpace.2
    (TsabanDSpace.not_gruenhageSubparacompact_of_ch hCH)

end TopologyByExample.OpenProblems.Solutions.TbeOp0297
