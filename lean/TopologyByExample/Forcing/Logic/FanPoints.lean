/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetAlgebra

/-!
# A compact fan coded without Replacement

One branch for each set E consists of a centre and a tip for each
member of E. The second coordinate distinguishes a centre from a tip
even if E contains itself. All points fit inside an explicit bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

namespace Fan

open scoped SetNotation

variable {M : MembershipModel.{u}} {A E D x y p : M.Domain}
variable [M.Has .pairing]

/-- The point associated to x on branch E. -/
abbrev tip (E x : M.Domain) : M.Domain := M.pair E {x}

theorem tip_inj : tip E x = tip D y ↔ E = D ∧ x = y := by
  constructor
  · intro e
    obtain ⟨h, k⟩ := pair_injective e
    exact ⟨h, single_injective k⟩
  · rintro ⟨rfl, rfl⟩
    rfl

variable [M.Has .separation]

/-- The distinguished centre of branch E. -/
abbrev centre (E : M.Domain) : M.Domain := M.pair E ∅

theorem centre_inj (e : centre E = centre D) : E = D := (pair_injective e).1

theorem tip_ne_centre : tip E x ≠ centre D :=
  fun e => single_ne_empty (pair_injective e).2

/-- A point on the branch for E. -/
abbrev On (E p : M.Domain) : Prop := p = centre E ∨ ∃ x ∈ E, p = tip E x

theorem centre_on (E : M.Domain) : On E (centre E) := .inl rfl

theorem tip_on (hx : x ∈ E) : On E (tip E x) := .inr ⟨x, hx, rfl⟩

theorem On.unique (h : On E p) (k : On D p) : E = D := by
  rcases h with rfl | ⟨x, _, rfl⟩
  · rcases k with e | ⟨_, _, e⟩
    · exact centre_inj e
    · exact (tip_ne_centre e.symm).elim
  · rcases k with e | ⟨_, _, e⟩
    · exact (tip_ne_centre e).elim
    · exact (tip_inj.mp e).1

theorem On.ne_empty (h : On E p) : p ≠ ∅ := by
  rcases h with rfl | ⟨_, _, rfl⟩ <;> exact pair_ne_empty

variable [M.Has .extensionality] [M.Has .union] [M.Has .powerset]

/-- The punctured fan. Use a bounded comprehension over a product. -/
def total (A : M.Domain) : M.Domain :=
  M.cut (M.product A (M.power (M.sUnion A))) fun p => ∃ E ∈ A, On E p

theorem mem_total : p ∈ total A ↔ ∃ E ∈ A, On E p := by
  refine mem_cut.trans ⟨And.right, fun h => ⟨?_, h⟩⟩
  obtain ⟨E, he, h⟩ := h
  rcases h with rfl | ⟨x, hx, rfl⟩
  · exact pair_mem_product.mpr ⟨he, mem_power.mpr (isZero_empty.subset _)⟩
  · refine pair_mem_product.mpr ⟨he, mem_power.mpr ?_⟩
    intro y hy
    obtain rfl := (M.mem_single x y).mp hy
    exact mem_sUnion.mpr ⟨E, he, hx⟩

theorem On.mem (h : On E p) (he : E ∈ A) : p ∈ total A := mem_total.mpr ⟨E, he, h⟩

theorem ne_empty (hp : p ∈ total A) : p ≠ ∅ := by
  obtain ⟨_, _, h⟩ := mem_total.mp hp
  exact h.ne_empty

/-- The empty set is the point at infinity. -/
def carrier (A : M.Domain) : M.Domain := M.insert ∅ (total A)

theorem mem_carrier : p ∈ carrier A ↔ p = ∅ ∨ p ∈ total A := mem_insert

theorem infinite_point (A : M.Domain) : M.empty ∈ carrier A := mem_carrier.mpr (.inl rfl)

theorem total_sub (A : M.Domain) : total A ⊆ carrier A :=
  fun _ hp => mem_carrier.mpr (.inr hp)

theorem On.in_carrier (h : On E p) (he : E ∈ A) : p ∈ carrier A :=
  total_sub A _ (h.mem he)

/-- The branch as a set, relative to the ambient family. -/
def branch (A E : M.Domain) : M.Domain := M.cut (total A) (On E)

theorem mem_branch (he : E ∈ A) : p ∈ branch A E ↔ On E p :=
  mem_cut.trans ⟨And.right, fun h => ⟨h.mem he, h⟩⟩

theorem branch_sub (A E : M.Domain) : branch A E ⊆ total A :=
  fun _ hp => (mem_cut.mp hp).1

end Fan

end Topology

end TopologyByExample.Forcing.MembershipModel
