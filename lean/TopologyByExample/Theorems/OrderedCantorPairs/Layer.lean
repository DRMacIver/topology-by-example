/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Changes
public import TopologyByExample.Theorems.OrderedCantorPairs.W

/-!
# Infinitely many marked coordinates in a countably supported power

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

universe u v

variable {I : Type u} {K : Type v}

/-- Coordinates different from the base point. -/
def support (d : K) (x : I → K) := {i | x i ≠ d}

/-- The countably supported tuples with infinitely many marked entries. -/
def layer (I : Type u) (d : K) (P : Set K) : Set (I → K) :=
  {x | (support d x).Countable ∧ (x ⁻¹' P).Infinite}

namespace Layer

variable {d : K} {P : Set K}

theorem countable_difference (x y : layer I d P) :
    {i | x.val i ≠ y.val i}.Countable := by
  refine (x.property.1.union y.property.1).mono ?_
  intro i hi
  by_cases hx : x.val i = d
  · exact Or.inr fun hy ↦ hi (hx.trans hy.symm)
  exact Or.inl hx

/-- Outside any countable coordinate set there is room to prescribe
infinitely many extra marked entries. -/
theorem prescribe [Uncountable I] (d : K) (hp : P.Nonempty)
    (C : Set I) (hc : C.Countable) (f : I → K) :
    ∃ x ∈ layer I d P, ∀ i ∈ C, x i = f i := by
  classical
  obtain ⟨b, hb⟩ := hp
  have hi : Cᶜ.Infinite := by
    intro hf
    have h := hc.union hf.countable
    rw [union_compl_self, countable_univ_iff] at h
    exact not_countable h
  obtain ⟨D, hd, hc', hi'⟩ := hi.exists_subset_countable_infinite
  let x i := if i ∈ C then f i else if i ∈ D then b else d
  refine ⟨x, ⟨(hc.union hc').mono ?_, hi'.mono ?_⟩, fun i h ↦ ite_eq_left h⟩
  · intro i h
    by_contra hn
    have h₁ : i ∉ C := fun h ↦ hn (Or.inl h)
    have h₂ : i ∉ D := fun h ↦ hn (Or.inr h)
    exact h (by simp [x, h₁, h₂])
  · intro i h
    have he : x i = b := by simp [x, (show i ∉ C from hd h), h]
    exact show x i ∈ P from he.symm ▸ hb

theorem nonempty [Uncountable I] (d : K) (hp : P.Nonempty) :
    (layer I d P).Nonempty := by
  obtain ⟨x, hx, -⟩ := prescribe d hp ∅ countable_empty (fun _ : I ↦ d)
  exact ⟨x, hx⟩

theorem projects [Uncountable I] (d : K) (hp : P.Nonempty) :
    Projects (layer I d P) := prescribe d hp

theorem changes (I : Type u) (d : K) (P : Set K) : Changes (layer I d P) := by
  classical
  intro x hx i b
  refine ⟨(hx.1.insert i).mono ?_, (hx.2.sdiff (finite_singleton i)).mono ?_⟩
  · intro j hj
    by_cases he : j = i
    · exact Or.inl he
    exact Or.inr fun hz ↦ hj ((update_of_ne he _ _).trans hz)
  · intro j hj
    change update x i b j ∈ P
    rw [update_of_ne (show j ≠ i from hj.2)]
    exact hj.1

variable [TopologicalSpace K]

theorem w [WSpace K] : WSpace (layer I d P) :=
  supported_w (fun _ ↦ inferInstance) countable_difference

theorem choquet [Uncountable I] [StronglyChoquetSpace K] (hp : P.Nonempty) :
    StronglyChoquetSpace (layer I d P) :=
  (projects d hp).strong (fun _ ↦ inferInstance)

end Layer

end TopologyByExample.OrderedCantorPairs
