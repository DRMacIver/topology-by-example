/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardOmegaArens

/-!
# The isolated points in Arens–Fort at ω₁

Each column is closed discrete and the leaf singletons form a π-base.
A countable collection of nonempty open sets misses a whole neighbourhood
in the sense that none of them refines it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open OmegaOneArensFort

private theorem mk_pairs : #(OmegaOne × OmegaOne) = ℵ₁ := by
  rw [mk_prod, lift_id, mk_omegaOne, mul_eq_self aleph0_lt_aleph_one.le]

theorem omegaArens_size : #OmegaOneArensFort = ℵ₁ := by
  let f : Option (OmegaOne × OmegaOne) → OmegaOneArensFort
    | none => pt
    | some (a, b) => leaf a b
  have hf : Function.Bijective f := by
    constructor
    · rintro (_ | ⟨a, b⟩) (_ | ⟨c, d⟩) <;> simp [f]
    · rintro (_ | ⟨a, b⟩)
      · exact ⟨none, rfl⟩
      · exact ⟨some (a, b), rfl⟩
  rw [← mk_congr (Equiv.ofBijective f hf), mk_option, mk_pairs,
    add_one_eq aleph0_lt_aleph_one.le]

theorem omegaArens_cellularity : (ℵ₁ : Cardinal.{0}) ≤ cellularity OmegaOneArensFort := by
  have h : Function.Injective (leaf ⊥) := fun _ _ he ↦ (leaf.inj he).2
  exact mk_omegaOne.ge.trans (mk_le_cellularity_of_isolated h (isOpen_singleton_leaf ⊥))

private theorem open_except_columns {E : Set OmegaOne} (he : E.Countable) :
    IsOpen (⋃ a ∈ E, range (leaf a))ᶜ := by
  intro _
  refine ⟨E, he, fun a ha ↦ countable_empty.mono ?_⟩
  intro b hb
  obtain ⟨a', ha', h⟩ := mem_iUnion₂.mp (not_not.mp hb)
  obtain ⟨b', heq⟩ := h
  exact (ha ((leaf.inj heq).1 ▸ ha')).elim

theorem omegaArens_extent : (ℵ₁ : Cardinal.{0}) ≤ extent OmegaOneArensFort := by
  have hi : Function.Injective (leaf ⊥) := fun _ _ he ↦ (leaf.inj he).2
  have hc : IsClosed (range (leaf ⊥)) :=
    isOpen_compl_iff.mp (by simpa using open_except_columns (countable_singleton (⊥ : OmegaOne)))
  rw [← mk_omegaOne, ← mk_range_eq _ hi]
  refine mk_le_extent hc (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨b, rfl⟩
  exact ⟨_, isOpen_singleton_leaf _ _, inter_eq_left.mpr
    (singleton_subset_iff.mpr (mem_range_self _))⟩

theorem omegaArens_piWeight : piWeight OmegaOneArensFort ≤ ℵ₁ := by
  let f (p : OmegaOne × OmegaOne) := ({leaf p.1 p.2} : Set OmegaOneArensFort)
  refine (piWeight_le_iff aleph0_lt_aleph_one.le).mpr
    ⟨range f, ⟨?_, ?_⟩, mk_range_le.trans_eq mk_pairs⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨isOpen_singleton_leaf _ _, singleton_nonempty _⟩
  intro U ho hu
  obtain ⟨a, b, h⟩ := omegaArens_leaf ho hu
  exact ⟨_, mem_range_self (a, b), singleton_subset_iff.mpr h⟩

theorem omegaArens_piCharacter : (ℵ₁ : Cardinal.{0}) ≤ piCharacter OmegaOneArensFort := by
  apply aleph_one_le_iff.mpr
  by_contra! h
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff le_rfl).mp h pt
  have : Countable B := mk_le_aleph0_iff.mp hb
  choose a b h using fun U : B ↦ omegaArens_leaf (ho _ U.property).1 (ho _ U.property).2
  have hp : pt ∈ (⋃ i ∈ range a, range (leaf i))ᶜ := by simp
  obtain ⟨U, hB, hs⟩ := hr _ (open_except_columns (countable_range a)) hp
  exact hs (h ⟨U, hB⟩) (mem_iUnion₂.mpr ⟨_, mem_range_self _, mem_range_self _⟩)

end TopologyByExample.Cardinals.Standard
