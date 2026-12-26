/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Minimality

/-!
# A set of values for the names at a successor stage

Apply the valuation recursion to the entire set of names. The
resulting graph can be used by bounded formulas in any larger
transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CSIter

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Represent a generic filter by separation using a definable
membership test on conditions in the larger transitive model. -/
theorem genericSet_mem {N : Set ZFSet.{u}} [TransitiveModel N] {P : ForcingPoset M}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hp : P.P ∈ N)
    {Q : ZFSet.{u} → Prop} (hd : Definable1 N Q) (he : ∀ p ∈ P.P, p ∈ G ↔ Q p) :
    genericSet P G ∈ N := by
  have hEq : genericSet P G = ZFSet.sep Q P.P := by
    refine ZFSet.ext fun p ↦ ?_
    rw [mem_genericSet hG.subset, ZFSet.mem_sep]
    exact ⟨fun h ↦ ⟨hG.subset h, (he _ (hG.subset h)).mp h⟩,
      fun h ↦ (he _ h.1).mpr h.2⟩
  rw [hEq]
  exact sep_mem_of_definable hd hp

end TopologyByExample.Forcing.CSIter
