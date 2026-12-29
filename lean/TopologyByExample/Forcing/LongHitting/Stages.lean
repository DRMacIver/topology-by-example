/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongHitting.Book
public import TopologyByExample.Forcing.LongHitting.Tests
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept

/-!
# The initial segments of the long iteration

We use stages strictly below the length. The regularity of the length will give a final
transfer, as every real belongs to a proper initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

namespace Schedule

variable {M : CTM.{u}} {B α β : ZFSet.{u}} (s : Schedule M B) {G : Set ZFSet.{u}}
  (hG : IsGeneric s.poset G)

/-- The forcing up to but not including a given stage. -/
abbrev part (hα : α ∈ (frame M).L) := (frame M).before s.mem s.func hα

/-- The generic filter up to a given stage. -/
abbrev generic (hα : α ∈ (frame M).L) : IsGeneric (s.part hα) ((frame M).res G α) :=
  (frame M).isGeneric_stage s.mem s.func hα hG

/-- The extension up to a given stage. -/
abbrev model (hα : α ∈ (frame M).L) : CTM.{u} :=
  M.extend _ (s.generic hG hα)

/-- All earlier stages are generic extensions preserving `ω₁`. -/
theorem extension (hα : α ∈ (frame M).L) :
    IndependentSplitting.IsGenExt M.carrier (s.model hG hα).carrier
      (s.part hα).P (s.part hα).le ((frame M).res G α) :=
  .of_isGeneric (s.generic hG hα) (ccc_aleph1In_eq M _ (s.before _ hα) _)

/-- The extensions are increasing. -/
theorem mono (hα : α ∈ (frame M).L) (hβ : β ∈ (frame M).L) (hab : α ∈ β) :
    (s.model hG hα).carrier ⊆ (s.model hG hβ).carrier :=
  Tall.stage_mono hG hα hβ hab

/-- Each stage is part of the full extension. -/
theorem subset (hα : α ∈ (frame M).L) :
    (s.model hG hα).carrier ⊆ (M.extend _ hG).carrier :=
  (frame M).stage_subset_final s.mem s.func hα hG

/-- The filter of the earlier stage as a set. -/
abbrev filterSet (G : Set ZFSet.{u}) (hα : α ∈ (frame M).L) :=
  genericSet (s.part hα) ((frame M).res G α)

theorem filterSet_mem (hα : α ∈ (frame M).L) :
    s.filterSet G hα ∈ (s.model hG hα).carrier :=
  genericSet_mem_genericExtension _ (s.generic hG hα).toIsFilter

include hG in
theorem mem_filterSet (hα : α ∈ (frame M).L) {p : ZFSet.{u}} :
    p ∈ s.filterSet G hα ↔ p ∈ G ∧ p ∈ (frame M).conds α :=
  mem_genericSet (s.generic hG hα).subset

end Schedule

end TopologyByExample.LongHitting
