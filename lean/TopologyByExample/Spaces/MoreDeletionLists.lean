/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics

/-!
# Finite lists of deleted points

At round n the player can remember finitely many points from each
earlier exceptional set. Every exception appears on all sufficiently
late lists.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

theorem finite_lists {Y : Type} {C : Set Y} (hc : C.Countable) :
    ∃ F : ℕ → Set Y, (∀ n, (F n).Finite) ∧ (∀ n, F n ⊆ C) ∧
      ∀ x ∈ C, ∀ᶠ n in atTop, x ∈ F n := by
  have := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  refine ⟨fun n ↦ Subtype.val '' (e ⁻¹' Iic n),
    fun n ↦ ((finite_Iic n).preimage he.injOn).image _, ?_, ?_⟩
  · rintro n _ ⟨y, _, rfl⟩
    exact y.property
  intro x hx
  filter_upwards [eventually_ge_atTop (e ⟨x, hx⟩)] with n hn
  exact ⟨⟨x, hx⟩, hn, rfl⟩

namespace Choquet

/-- The neighbourhood and the point chosen in it. -/
abbrev Move (X : Type) := X × Set X

variable {X : Type} [TopologicalSpace X]

/-- An original open set behind a refined neighbourhood, with a finite
schedule of the points needing removal. -/
structure Ordinary (p : Move (CountableDeletion X)) where
  /-- The original open set. -/
  carrier : Set X
  /-- Openness in the unrefined topology. -/
  isOpen : IsOpen carrier
  /-- A legal move has its marked point inside this set. -/
  mem : p.2 ∈ 𝓝 p.1 → out p.1 ∈ carrier
  /-- Points to avoid at each stage. -/
  omitAt : ℕ → Set X
  /-- The list at one round is finite. -/
  finite : ∀ n, (omitAt n).Finite
  /-- Only points outside the marked neighbourhood are removed. -/
  outside : ∀ n y, y ∈ omitAt n → mk y ∉ p.2
  /-- Every point missed by the neighbourhood is eventually removed. -/
  exhaustive : ∀ y ∈ carrier, mk y ∉ p.2 → ∀ᶠ n in atTop, y ∈ omitAt n

theorem ordinary_exists (p : Move (CountableDeletion X)) : Nonempty (Ordinary p) := by
  by_cases h : p.2 ∈ 𝓝 p.1
  · obtain ⟨V, hv, hx, hc⟩ := near_open isOpen_interior (mem_interior_iff_mem_nhds.mpr h)
    let C := V \ (mk ⁻¹' p.2)
    have he : C.Countable := by
      refine (hc.image out).mono ?_
      intro y hy
      have hi : interior p.2 ⊆ p.2 := interior_subset
      exact ⟨mk y, ⟨hy.1, fun h ↦ hy.2 (hi h)⟩, rfl⟩
    obtain ⟨F, hf, hs, hm⟩ := finite_lists he
    exact ⟨⟨V, hv, fun _ ↦ hx, F, hf, fun n _ h ↦ (hs n h).2,
      fun y hy hm' ↦ hm y ⟨hy, hm'⟩⟩⟩
  exact ⟨⟨∅, isOpen_empty, fun h' ↦ (h h').elim, fun _ ↦ ∅, fun _ ↦ finite_empty,
    fun _ _ h ↦ h.elim, fun _ h ↦ h.elim⟩⟩

/-- Choose all the original open sets and exception lists before play. -/
noncomputable def ordinary (p : Move (CountableDeletion X)) : Ordinary p :=
  Classical.choice (ordinary_exists p)

end Choquet

end TopologyByExample.CountableDeletion
