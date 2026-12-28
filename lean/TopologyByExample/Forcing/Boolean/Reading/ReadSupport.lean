/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace

/-!
# Support of a relation reading

A reading depends only on the generic filter on the domain of its
relation. This works across changes of both the forcing order and the
ambient model. When the range already lies inside the label set, the
reading is simply the image of the filter under the relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {P : ForcingPoset V} {Q : ForcingPoset W} {G H : Set ZFSet.{u}} {R X : ZFSet.{u}}

/-- Labels read from a relation lie in its range. -/
theorem readRelation_sub_ran (P : ForcingPoset V) (G : Set ZFSet.{u}) (X R : ZFSet.{u}) :
    P.readRelation G X R ⊆ ran R := by
  intro x hx
  obtain ⟨_, p, -, h⟩ := ZFSet.mem_sep.mp hx
  exact mem_ran.mpr ⟨p, h⟩

/-- The label set can be omitted when it includes the range. -/
theorem readRelation_eq_range (P : ForcingPoset V) (G : Set ZFSet.{u}) (h : ran R ⊆ X) :
    P.readRelation G X R = ran (restrict R (genericSet P G)) := by
  ext x
  rw [readRelation, ZFSet.mem_sep, mem_ran]
  constructor
  · rintro ⟨-, p, hp, hx⟩
    exact ⟨p, pair_mem_restrict.mpr ⟨hx, hp⟩⟩
  rintro ⟨p, hp⟩
  obtain ⟨hx, hg⟩ := pair_mem_restrict.mp hp
  exact ⟨h (mem_ran.mpr ⟨p, hx⟩), p, hg, hx⟩

/-- Agreement on the domain suffices even for orders in different models. -/
theorem readRelation_eq_of_agree (hg : G ⊆ P.P) (hh : H ⊆ Q.P)
    (h : ∀ p ∈ dom R, p ∈ G ↔ p ∈ H) (X : ZFSet.{u}) :
    P.readRelation G X R = Q.readRelation H X R := by
  ext x
  rw [mem_readRelation hg, mem_readRelation hh]
  refine and_congr_right fun _ ↦ exists_congr fun p ↦ ?_
  exact and_congr_left fun hr ↦ h p (mem_dom.mpr ⟨x, hr⟩)

end TopologyByExample.Forcing.ForcingPoset
