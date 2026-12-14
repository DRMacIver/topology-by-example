/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Bridge.Poset

/-!
# Sets of conditions of a forcing poset as `ZFSet`s

Additions to `TopologyByExample.Forcing.Bridge.Poset`, for moving sets of conditions between
Lean and the universe of `ZFSet`s:

* `card_eq_mk_preorderCode_preimage`: a set of codes of elements of a preorder has the
  cardinality of the set of elements it codes;
* `ForcingPoset.valSet`: the `ZFSet` of the conditions belonging to a Lean set of conditions,
  with its membership lemmas and `ForcingPoset.card_valSet_le_aleph0_iff`.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal

namespace TopologyByExample.Forcing

/-- A subset of the set of codes of a preorder has the cardinality of the set of elements whose
codes it contains. -/
theorem card_eq_mk_preorderCode_preimage {P : Type u} {Z : ZFSet.{u}}
    (hZ : Z ⊆ preorderConditions P) : ZFSet.card Z = #{a : P | preorderCode a ∈ Z} :=
  card_eq_of_mem_iff_image preorderCode_injective fun x =>
    ⟨fun hx => by
      obtain ⟨a, rfl⟩ := mem_preorderConditions.mp (hZ hx)
      exact ⟨a, hx, rfl⟩, fun ⟨_, ha, he⟩ => he ▸ ha⟩

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)

/-- The `ZFSet` of the conditions belonging to a set of elements of `poset.Conditions`. -/
def valSet (S : Set poset.Conditions) : ZFSet.{u} :=
  ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, (⟨x, hx⟩ : poset.Conditions) ∈ S) poset.P

variable {poset}

theorem mem_valSet {S : Set poset.Conditions} {x : ZFSet.{u}} :
    x ∈ poset.valSet S ↔ ∃ a ∈ S, Subtype.val a = x := by
  rw [valSet, ZFSet.mem_sep]
  exact ⟨fun ⟨_, hx, h⟩ => ⟨⟨x, hx⟩, h, rfl⟩, fun ⟨a, ha, he⟩ => he ▸ ⟨a.property, a.property, ha⟩⟩

theorem val_mem_valSet_iff {S : Set poset.Conditions} {a : poset.Conditions} :
    a.val ∈ poset.valSet S ↔ a ∈ S :=
  mem_valSet.trans ⟨fun ⟨_, hb, he⟩ => Subtype.ext he ▸ hb, fun h => ⟨a, h, rfl⟩⟩

theorem valSet_subset (S : Set poset.Conditions) : poset.valSet S ⊆ poset.P :=
  ZFSet.sep_subset

/-- `valSet S` has countable cardinality iff `S` is countable. -/
theorem card_valSet_le_aleph0_iff {S : Set poset.Conditions} :
    ZFSet.card (poset.valSet S) ≤ ℵ₀ ↔ S.Countable := by
  have hS : ((poset.valSet S : ZFSet.{u}) : Set ZFSet.{u}) = Subtype.val '' S :=
    Set.ext fun x => mem_valSet.trans Iff.rfl
  have h1 : #(Subtype.val '' S) = #S :=
    Cardinal.mk_image_eq (Subtype.val_injective (p := (· ∈ poset.P)))
  have h2 : #((poset.valSet S : ZFSet.{u}) : Set ZFSet.{u}) =
      Cardinal.lift.{u + 1, u} (ZFSet.card (poset.valSet S)) := ZFSet.cardinalMk_coe_sort
  rw [← Cardinal.le_aleph0_iff_set_countable, ← h1, ← hS, h2, Cardinal.lift_le_aleph0]

end ForcingPoset

end TopologyByExample.Forcing
