/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Topology.Homeomorph.Defs

/-!
# Countable orbits under prescribed ambient homeomorphisms

Generate an invariant set from a countable set by finitely many applications
of countably many maps and their inverses. A disjoint invariant set remains
disjoint throughout.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.CDHBernstein

variable {V : Type} [TopologicalSpace V]

/-- Every member of the given family preserves the set in both directions. -/
def Preserves (G : Set (V ≃ₜ V)) (X : Set V) : Prop :=
  ∀ h ∈ G, ∀ x, h x ∈ X ↔ x ∈ X

/-- A family preserving one side also preserves the opposite side. -/
theorem Preserves.compl {G : Set (V ≃ₜ V)} {X : Set V} (h : Preserves G X) :
    Preserves G Xᶜ :=
  fun g hg x ↦ not_congr (h g hg x)

/-- The points reachable from a seed in exactly a given number of steps. -/
def level (G : Set (V ≃ₜ V)) (U : Set V) : ℕ → Set V
  | 0 => U
  | n + 1 => ⋃ h ∈ G, (h '' level G U n ∪ h.symm '' level G U n)

/-- A countable family of generators suffices to close a countable set
under their action without entering a forbidden invariant set. -/
theorem extend {G : Set (V ≃ₜ V)} {U Y : Set V}
    (hG : G.Countable) (hU : U.Countable) (hY : Preserves G Y) (hd : Disjoint U Y) :
    ∃ X : Set V, U ⊆ X ∧ X.Countable ∧ Preserves G X ∧ Disjoint X Y := by
  refine ⟨⋃ n, level G U n, fun x hx ↦ mem_iUnion.mpr ⟨0, hx⟩, ?_, ?_, ?_⟩
  · apply countable_iUnion
    intro n
    induction n with
    | zero => exact hU
    | succ n ih =>
      rw [level]
      exact hG.biUnion fun g _ ↦ (ih.image g).union (ih.image g.symm)
  · intro g hg x
    simp only [mem_iUnion]
    constructor
    · rintro ⟨n, hn⟩
      refine ⟨n + 1, ?_⟩
      rw [level]
      exact mem_biUnion hg (.inr ⟨g x, hn, g.symm_apply_apply x⟩)
    · rintro ⟨n, hn⟩
      refine ⟨n + 1, ?_⟩
      rw [level]
      exact mem_biUnion hg (.inl ⟨x, hn, rfl⟩)
  · apply disjoint_left.mpr
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    clear hx
    induction n generalizing x with
    | zero => exact disjoint_left.mp hd hn
    | succ n ih =>
      rw [level] at hn
      obtain ⟨g, hg, hm⟩ := mem_iUnion₂.mp hn
      rcases hm with ⟨y, hy, rfl⟩ | ⟨y, hy, rfl⟩
      · exact fun he ↦ ih hy ((hY g hg y).mp he)
      · exact fun he ↦ ih hy (by simpa using (hY g hg (g.symm y)).mpr he)

end TopologyByExample.CDHBernstein
