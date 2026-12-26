/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CompactNumbers

/-!
# Bounds on the sizes of subfamilies of open covers

A cover may have to pass one test at the outset and a weaker one after
thinning. The same cardinal argument computes the bound in both cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} {κ : Cardinal.{u}}

/-- The union of at most `κ` sets of size at most `κ`, for `κ` infinite. -/
theorem mk_iUnion_le_of_bounds {ι : Type u} (hκ : ℵ₀ ≤ κ) (hi : #ι ≤ κ)
    {s : ι → Set X} (hs : ∀ i, #(s i) ≤ κ) : #(⋃ i, s i) ≤ κ := by
  refine (mk_iUnion_le s).trans ((mul_le_mul' hi (ciSup_le' hs)).trans_eq (mul_eq_self hκ))

/-- A countable union preserves any infinite bound. -/
theorem mk_iUnion_nat_le_of_bounds (hκ : ℵ₀ ≤ κ)
    {s : ℕ → Set X} (hs : ∀ i, #(s i) ≤ κ) : #(⋃ i, s i) ≤ κ := by
  have h := mk_iUnion_le_lift s
  simp only [lift_id', mk_nat, lift_aleph0] at h
  exact h.trans ((mul_le_mul' hκ (ciSup_le' hs)).trans_eq (mul_eq_self hκ))

/-- A binary union preserves any infinite bound. -/
theorem mk_union_le_of_bounds (hκ : ℵ₀ ≤ κ) {s t : Set X} (hs : #s ≤ κ) (ht : #t ≤ κ) :
    #(s ∪ t : Set X) ≤ κ :=
  (mk_union_le _ _).trans ((add_le_add hs ht).trans_eq (add_eq_self hκ))

/-- Lift a small subfamily of an image, choosing one preimage per member. -/
theorem lift_subfamily {f : X → Y} {U : Set X} {V : Set Y} (h : V ⊆ f '' U) :
    ∃ W ⊆ U, #W ≤ #V ∧ f '' W = V := by
  choose g hg he using fun v : V ↦ h v.property
  refine ⟨range g, forall_mem_range.mpr hg, mk_range_le, ?_⟩
  ext y
  constructor
  · rintro ⟨_, ⟨v, rfl⟩, rfl⟩
    rw [he]
    exact v.property
  intro hy
  exact ⟨_, mem_range_self (f := g) ⟨y, hy⟩, he ⟨y, hy⟩⟩

variable [TopologicalSpace X]

/-- The least infinite size bound on subfamilies satisfying `Q` of open
families satisfying `P`. We use this only if `P` implies `Q`. -/
def coverReduction (P Q : Set (Set X) → Prop) : Cardinal.{u} :=
  max ℵ₀ (sInf {k | ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → P U →
    ∃ V ⊆ U, #V ≤ k ∧ Q V})

/-- Characterization of the least size bound when thinning an open cover. -/
theorem coverReduction_le_iff {P Q : Set (Set X) → Prop}
    (hPQ : ∀ U, P U → Q U) (hκ : ℵ₀ ≤ κ) :
    coverReduction P Q ≤ κ ↔ ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → P U →
      ∃ V ⊆ U, #V ≤ κ ∧ Q V := by
  let S := {k | ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → P U → ∃ V ⊆ U, #V ≤ k ∧ Q V}
  constructor
  · intro h U ho hu
    have hs : S.Nonempty := ⟨#(Set X), fun U _ hp ↦
      ⟨U, Subset.rfl, mk_set_le _, hPQ U hp⟩⟩
    obtain ⟨V, hv, hm, hq⟩ := (show sInf S ∈ S from csInf_mem hs) U ho hu
    exact ⟨V, hv, hm.trans ((le_max_right _ _).trans h), hq⟩
  · exact fun h ↦ max_le hκ (csInf_le (OrderBot.bddBelow _) h)

end TopologyByExample.Cardinals
