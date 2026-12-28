/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.NhdsWithin

/-!
# Point-countable determining covers

A determining cover tests openness on its members. If the only possible
missing limit point of a set is x, it suffices to check the closedness
of the traces on members containing x.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeterminingCover

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Michael's closed selection property. -/
def ASpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (A : ℕ → Set X), Antitone A → (∀ n, x ∈ closure (A n \ {x})) →
    ∃ B : ℕ → Set X, (∀ n, IsClosed (B n) ∧ B n ⊆ A n) ∧ ¬ IsClosed (⋃ n, B n)

/-- A cover which tests openness and contains each point only countably often. -/
structure Cover (X : Type u) [TopologicalSpace X] where
  /-- Members, considered as subspaces. -/
  family : Set (Set X)
  covers : ⋃₀ family = univ
  determines : ∀ U : Set X, IsOpen U ↔ ∀ P ∈ family, IsOpen ((Subtype.val : P → X) ⁻¹' U)
  small : ∀ x : X, {P ∈ family | x ∈ P}.Countable

namespace Cover

variable (c : Cover X)

/-- All members through one point. -/
def star (x : X) := {P ∈ c.family | x ∈ P}

theorem star_nonempty (x : X) : (c.star x).Nonempty := by
  have hx : x ∈ ⋃₀ c.family := c.covers.symm ▸ mem_univ _
  exact mem_sUnion.mp hx

theorem list_star (x : X) : ∃ P : ℕ → Set X, c.star x = range P :=
  (c.small x).exists_eq_range (c.star_nonempty x)

/-- Finitely many members through the given point cover a neighbourhood. -/
def Local (x : X) := ∃ F : Set (Set X), F.Finite ∧ F ⊆ c.star x ∧ ⋃₀ F ∈ 𝓝 x

theorem closed {A : Set X} (h : ∀ P ∈ c.family, IsClosed ((Subtype.val : P → X) ⁻¹' A)) :
    IsClosed A := by
  apply isOpen_compl_iff.mp
  rw [c.determines]
  intro P hp
  rw [preimage_compl]
  exact (h P hp).isOpen_compl

theorem closed_at {x : X} {A : Set X} (h : closure A ⊆ insert x A)
    (hc : ∀ P ∈ c.star x, IsClosed ((Subtype.val : P → X) ⁻¹' A)) : IsClosed A := by
  apply c.closed
  intro P hp
  by_cases hx : x ∈ P
  · exact hc P ⟨hp, hx⟩
  have he : (Subtype.val : P → X) ⁻¹' A = Subtype.val ⁻¹' closure A := by
    refine Subset.antisymm (preimage_mono subset_closure) ?_
    intro y hy
    exact (h hy).resolve_left (fun he ↦ hx (he ▸ y.property))
  rw [he]
  exact isClosed_closure.preimage continuous_subtypeVal

theorem closed_sdiff {x : X} {H : Set X} (hc : IsClosed H)
    (h : ∀ P ∈ c.star x, ∀ y ∈ P, y ∈ H → y = x) : IsClosed (H \ {x}) := by
  refine c.closed_at (x := x) ?_ ?_
  · intro y hy
    exact or_iff_not_imp_left.mpr fun hn ↦ ⟨closure_minimal sdiff_subset hc hy, hn⟩
  intro P hp
  have he : (Subtype.val : P → X) ⁻¹' (H \ {x}) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro y hy
    exact hy.2 (h P hp _ y.property hy.1)
  rw [he]
  exact isClosed_empty

end Cover

end TopologyByExample.DeterminingCover
