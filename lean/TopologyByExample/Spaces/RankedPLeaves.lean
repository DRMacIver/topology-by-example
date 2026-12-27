/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPFamily

/-!
# Independent coordinates carried by terminal labels

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {A : Type}

/-- Labels with no children realize all possible ranks. -/
def leaf (a : A) (r : Height) : Label A :=
  .node r a ∅ (fun i ↦ False.elim i.property)

@[simp]
theorem rank_leaf (a : A) (r : Height) : rank (leaf a r) = r := rfl

@[simp]
theorem supp_leaf (a : A) (r : Height) : supp (leaf a r) = ∅ := by
  ext i
  exact ⟨fun ⟨j, _⟩ ↦ j.property, False.elim⟩

theorem valid_leaf (a : A) (r : Height) : Valid (leaf a r) := by
  rw [valid_iff, supp_leaf]
  exact ⟨fun _ hd ↦ hd.elim, fun _ _ _ ↦ ⟨∅, countable_empty, fun _ h _ ↦ h⟩⟩

theorem leaf_injective (a : A) : Function.Injective (leaf a) :=
  fun _ _ h ↦ congrArg rank h

theorem height_le_valids (A : Type) [Nonempty A] : Order.succ 𝔠 ≤ #(valids A) := by
  let a := Classical.arbitrary A
  rw [← height_card]
  exact mk_le_of_injective (f := fun r ↦ (⟨leaf a r, valid_leaf a r⟩ : valids A))
    (fun _ _ h ↦ leaf_injective a (congrArg Subtype.val h))

theorem independent (A : Type) [Nonempty A] :
    ∃ K ∈ parts (valids A), #K = ℵ₀ := by
  obtain ⟨g⟩ := (Cardinal.le_def ℕ Height).mp (by
    rw [mk_nat, height_card]
    exact aleph0_le_continuum.trans (Order.le_succ _))
  let a := Classical.arbitrary A
  let f := leaf a ∘ g
  refine ⟨range f, ⟨countable_range _, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact valid_leaf _ _
  exact (mk_range_eq f ((leaf_injective a).comp g.injective)).trans mk_nat

/-- Embedding a countable collection of valid labels as a point in any mode. -/
def includeSet (A : Type) [Nonempty A] (q : Mode) (S : parts (valids A)) : Space A q :=
  ⟨S.val, countable_subset q S.property⟩

instance (A : Type) [Nonempty A] (q : Mode) : Nonempty (Space A q) :=
  ⟨includeSet A q ⟨∅, countable_empty, empty_subset _⟩⟩

end TopologyByExample.RankedP
