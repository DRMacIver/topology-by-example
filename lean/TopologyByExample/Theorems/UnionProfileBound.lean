/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Data.Set.Lattice.Indexed

/-!
# Bounding the number of distinguishable unions of partial profiles

Orient each coordinate so that a change from the neutral value persists under sums.
For a summand `a`, let `lo a` be the known changes and `hi a` the changes not ruled out.
Any completion within these bounds preserves every distinction certified by a common
coordinate of two sums. The completions need not be realizable profiles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.UnionProfile

variable {ι σ κ β : Type*}

/-- All unions of subfamilies of a collection of sets, including the empty union. -/
def unions (G : Set (Set κ)) : Set (Set κ) :=
  {u | ∃ H ⊆ G, ⋃₀ H = u}

/-- Use every generator allowed by at least one of the selected summands. -/
def complete (G : Set (Set κ)) (hi : σ → Set κ) (s : Set σ) : unions G :=
  let H := {g ∈ G | ∃ a ∈ s, g ⊆ hi a}
  ⟨⋃₀ H, H, fun _ h ↦ h.1, rfl⟩

/-- The completion respects the lower and upper bounds for the sum if each required
change can be covered by an allowed generator. -/
theorem complete_bounds {G : Set (Set κ)} {lo hi : σ → Set κ}
    (cover : ∀ a, ∀ k ∈ lo a, ∃ g ∈ G, g ⊆ hi a ∧ k ∈ g) (s : Set σ) :
    (⋃ a ∈ s, lo a) ⊆ (complete G hi s).val ∧
      (complete G hi s).val ⊆ ⋃ a ∈ s, hi a := by
  constructor
  · intro k hk
    obtain ⟨a, ha, hka⟩ := mem_iUnion₂.mp hk
    obtain ⟨g, hg, hs, hkg⟩ := cover a k hka
    exact mem_sUnion.mpr ⟨g, ⟨hg, a, ha, hs⟩, hkg⟩
  · intro k hk
    obtain ⟨g, ⟨_, a, ha, hs⟩, hkg⟩ := mem_sUnion.mp hk
    exact mem_iUnion₂.mpr ⟨a, ha, hs hkg⟩

/-- A family distinguished by independent labels and known changes embeds into the
product of the labels and the unions. The distinguishing coordinate can depend on the pair. -/
theorem injective_completion {G : Set (Set κ)} {lo hi : σ → Set κ}
    (cover : ∀ a, ∀ k ∈ lo a, ∃ g ∈ G, g ⊆ hi a ∧ k ∈ g)
    {label : ι → β} {s : ι → Set σ}
    (sep : ∀ i j, label i = label j →
      (⋃ a ∈ s i, lo a) ⊆ (⋃ a ∈ s j, hi a) →
      (⋃ a ∈ s j, lo a) ⊆ (⋃ a ∈ s i, hi a) → i = j) :
    Injective (fun i ↦ (label i, complete G hi (s i))) := by
  intro i j h
  obtain ⟨hl, he⟩ := Prod.mk.inj h
  obtain ⟨li, ui⟩ := complete_bounds cover (s i)
  obtain ⟨lj, uj⟩ := complete_bounds cover (s j)
  rw [he] at li ui
  exact sep i j hl (li.trans uj) (lj.trans ui)

/-- A bound for direct use of partial sum laws with any additional finite label set. -/
theorem card_le [Finite β] [Finite κ] {G : Set (Set κ)} {lo hi : σ → Set κ}
    (cover : ∀ a, ∀ k ∈ lo a, ∃ g ∈ G, g ⊆ hi a ∧ k ∈ g)
    {label : ι → β} {s : ι → Set σ}
    (sep : ∀ i j, label i = label j →
      (⋃ a ∈ s i, lo a) ⊆ (⋃ a ∈ s j, hi a) →
      (⋃ a ∈ s j, lo a) ⊆ (⋃ a ∈ s i, hi a) → i = j) :
    Nat.card ι ≤ Nat.card β * Nat.card (unions G) := by
  rw [← Nat.card_prod]
  exact Nat.card_le_card_of_injective _ (injective_completion cover sep)

end TopologyByExample.UnionProfile
