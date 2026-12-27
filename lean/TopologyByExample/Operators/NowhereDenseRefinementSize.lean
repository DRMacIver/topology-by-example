/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinement
public import TopologyByExample.Theorems.BelowMeasurable
import Mathlib.Tactic.TypeStar

/-!
# The underlying set of the nowhere dense refinement

All cardinal comparisons are unchanged by refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.NowhereDenseRefinement

variable {X : Type*} [TopologicalSpace X]

/-- The underlying cardinal, including finite values, is unchanged. -/
theorem mk_eq : #(NowhereDenseRefinement X) = #X := Cardinal.mk_congr forget

/-- Emptiness is unchanged. -/
theorem empty_iff : IsEmpty (NowhereDenseRefinement X) ↔ IsEmpty X :=
  ⟨fun _ ↦ ⟨fun x ↦ isEmptyElim (forget.symm x)⟩, fun _ ↦ ⟨fun x ↦ isEmptyElim (forget x)⟩⟩

/-- Having at most one point is unchanged. -/
theorem subsingleton_iff : Subsingleton (NowhereDenseRefinement X) ↔ Subsingleton X :=
  forget.subsingleton_congr

/-- Finiteness is unchanged. -/
theorem finite_iff : Finite (NowhereDenseRefinement X) ↔ Finite X :=
  ⟨fun _ ↦ .of_injective _ forget.symm.injective, fun _ ↦ .of_injective _ forget.injective⟩

/-- The condition on countably complete ultrafilters is unchanged. -/
theorem belowMeasurable_iff : BelowMeasurable (NowhereDenseRefinement X) ↔ BelowMeasurable X :=
  ⟨BelowMeasurable.of_injective forget.symm.injective,
    BelowMeasurable.of_injective forget.injective⟩

end TopologyByExample.NowhereDenseRefinement
