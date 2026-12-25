/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lottery.Selector
public import TopologyByExample.Forcing.Boolean.Joint.Strict
public import TopologyByExample.Forcing.Boolean.History

/-!
# Atomic choices do not enlarge the ground

Every generic for the selector is itself a ground set of conditions.
In particular the singleton forcing gives the identity step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace Lottery

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X x y z : ZFSet.{u}} (hX : X ∈ M)

theorem genericSet_mem {G} (hg : IsGeneric (selector hX) G) :
    genericSet (selector hX) G ∈ M := by
  by_cases h : ∃ x ∈ X, x ∈ G
  · obtain ⟨a, ha, hag⟩ := h
    suffices genericSet (selector hX) G = insert X ({a} : ZFSet.{u}) from
      this ▸ insert_mem hX (singleton_mem (trans hX ha))
    ext b
    rw [mem_genericSet hg.subset, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
    constructor
    · intro hb
      rcases ZFSet.mem_insert_iff.mp (hg.subset hb) with h' | h'
      · exact .inl h'
      · exact .inr (unique hX hg h' ha hb hag)
    · rintro (rfl | rfl)
      · exact hg.one_mem
      · exact hag
  · suffices genericSet (selector hX) G = {X} from this ▸ singleton_mem hX
    ext b
    rw [mem_genericSet hg.subset, ZFSet.mem_singleton]
    exact ⟨fun hb => (ZFSet.mem_insert_iff.mp (hg.subset hb)).resolve_right
      fun ha => h ⟨b, ha, hb⟩, fun e => e.symm ▸ hg.one_mem⟩

theorem extend_selector {N : CTM.{u}} {X} (hx : X ∈ N.carrier) {G}
    (hg : IsGeneric (selector hx) G) : N.extend _ hg = N := by
  apply CTM.eq_of_carrier_eq
  have hl := subset_genericExtension (selector hx) hg.one_mem
  refine Set.Subset.antisymm ?_ hl
  by_contra hn
  exact (Joint.strict_holds_iff_new hg).mp ((Joint.strict_holds_iff hg).mpr ⟨hl, hn⟩)
    (genericSet_mem hx hg)

end Lottery

/-- A presentation of the identity step by one condition. -/
def CTM.Step.unit (M : CTM.{u}) : CTM.Step M M := by
  let h : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  let P := Lottery.selector h
  have g := exists_generic M P P.one_mem_P
  exact ⟨P, g.choose, g.choose_spec.1, Lottery.extend_selector h g.choose_spec.1⟩

end TopologyByExample.Forcing
