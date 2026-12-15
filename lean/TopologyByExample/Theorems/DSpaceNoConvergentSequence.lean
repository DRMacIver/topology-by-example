/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# A `T₀` space without injective convergent sequences is a $d$-space

In a `T₀` space with no injective convergent sequence, every nonempty directed set (for the
specialisation preorder) has a greatest element. Otherwise one builds a strictly increasing
sequence in the directed set; it is injective, and it converges to its first term, because every
open set containing the first term contains all later terms. A greatest element is a least upper
bound lying in the set itself, so the space is a $d$-space.

Main result: `TopologyByExample.dSpace_of_not_hasNontrivialConvergentSequence`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A sequence increasing for the specialisation preorder converges to its first term. -/
theorem tendsto_of_specLE_succ {x : ℕ → X} (hx : ∀ n, SpecLE (x n) (x (n + 1))) :
    Tendsto x atTop (𝓝 (x 0)) := by
  have h : ∀ n, SpecLE (x 0) (x n) := by
    intro n
    induction n with
    | zero => exact specLE_refl _
    | succ n ih =>
      rw [specLE_iff_specializes] at ih ⊢
      exact (hx n |> specLE_iff_specializes.mp).trans ih
  refine tendsto_nhds.mpr fun U hU h0 ↦ Eventually.of_forall fun n ↦ ?_
  exact (specLE_iff_forall_isOpen.mp (h n)) U hU h0

/-- A sequence strictly increasing for the specialisation preorder is injective. -/
theorem injective_of_strictSpec {x : ℕ → X} (hx : ∀ n, SpecLE (x n) (x (n + 1)))
    (hx' : ∀ n, ¬ SpecLE (x (n + 1)) (x n)) : Function.Injective x := by
  have hle : ∀ m k, SpecLE (x m) (x (m + k)) := by
    intro m k
    induction k with
    | zero => exact specLE_refl _
    | succ k ih =>
      rw [specLE_iff_specializes] at ih ⊢
      exact (hx (m + k) |> specLE_iff_specializes.mp).trans ih
  have key : ∀ m n, m < n → x m ≠ x n := by
    intro m n hmn heq
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hmn
    have h1 := hle (m + 1) k
    rw [show m + 1 + k = m + k + 1 by omega, ← heq] at h1
    exact hx' m h1
  intro m n hmn
  rcases lt_trichotomy m n with h | h | h
  · exact absurd hmn (key m n h)
  · exact h
  · exact absurd hmn.symm (key n m h)

/-- In a space without injective convergent sequences, every nonempty directed set has a
greatest element for the specialisation preorder. -/
theorem exists_greatest_of_directedOn
    (hX : ¬ TopologyByExample.HasNontrivialConvergentSequence X) {D : Set X} (hne : D.Nonempty)
    (hD : DirectedOn SpecLE D) : ∃ g ∈ D, ∀ d ∈ D, SpecLE d g := by
  by_contra hcon
  push Not at hcon
  have step : ∀ x : D, ∃ z : D, SpecLE (x : X) z ∧ ¬ SpecLE (z : X) x := by
    intro x
    obtain ⟨d, hd, hdx⟩ := hcon x x.property
    obtain ⟨z, hz, hxz, hdz⟩ := hD x x.property d hd
    refine ⟨⟨z, hz⟩, hxz, fun hzx ↦ hdx ?_⟩
    rw [specLE_iff_specializes] at hdz hzx ⊢
    exact hzx.trans hdz
  choose f hf1 hf2 using step
  let x : ℕ → X := fun n ↦ (f^[n] ⟨hne.some, hne.some_mem⟩ : D)
  have hs : ∀ n, x (n + 1) = f (f^[n] ⟨hne.some, hne.some_mem⟩) := fun n ↦ by
    simp only [x, Function.iterate_succ_apply']
  have h1 : ∀ n, SpecLE (x n) (x (n + 1)) := fun n ↦ by rw [hs]; exact hf1 _
  have h2 : ∀ n, ¬ SpecLE (x (n + 1)) (x n) := fun n ↦ by rw [hs]; exact hf2 _
  exact hX ⟨⟨x, x 0, injective_of_strictSpec h1 h2, tendsto_of_specLE_succ h1⟩⟩

/-- A `T₀` space without injective convergent sequences is a $d$-space. -/
theorem dSpace_of_not_hasNontrivialConvergentSequence [T0Space X]
    (hX : ¬ TopologyByExample.HasNontrivialConvergentSequence X) : TopologyByExample.DSpace X where
  t0 := inferInstance
  exists_lub_and_mem_closure D hne hD := by
    obtain ⟨g, hg, hgD⟩ := exists_greatest_of_directedOn hX hne hD
    exact ⟨g, ⟨hgD, fun u hu ↦ hu g hg⟩, subset_closure hg⟩

end TopologyByExample
