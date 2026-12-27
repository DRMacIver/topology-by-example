/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Order
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Centered families of binary sequences

A family of binary sequences is contained in a free ultrafilter exactly when
its finite subfamilies have common positive coordinates arbitrarily far out.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

/-- Cantor space, with sets of integers represented by their characteristic functions. -/
abbrev Bits := ℕ → Bool

/-- The subset of the naturals coded by a binary sequence. -/
def ones (x : Bits) : Set ℕ := {k | x k = true}

/-- Sets of natural numbers in a given ultrafilter, as points of Cantor space. -/
def members (p : Ultrafilter ℕ) : Set Bits := {x | ones x ∈ p}

/-- Swapping the two bits complements the represented subset of the naturals. -/
def opposite (x : Bits) : Bits := fun n ↦ !(x n)

/-- A centered family is contained in some free ultrafilter. -/
def Centered (T : Set Bits) : Prop :=
  ∃ p : Ultrafilter ℕ, p.toFilter ≤ cofinite ∧ T ⊆ members p

/-- The set of positive coordinates determines a binary sequence. -/
theorem ones_injective : Injective ones := by
  intro x y h
  funext n
  have hn : x n = true ↔ y n = true := Set.ext_iff.mp h n
  cases hx : x n <;> cases hy : y n <;> simp_all

/-- Complementation is continuous in the topology of pointwise convergence. -/
theorem continuous_opposite : Continuous opposite :=
  continuous_pi fun n ↦
    (show Continuous (fun b : Bool ↦ !b) from continuous_of_discreteTopology).comp
      (continuous_apply n)

/-- A free ultrafilter has arbitrarily late common coordinates on finite sets. -/
theorem common {p : Ultrafilter ℕ} (hp : p.toFilter ≤ cofinite)
    {s : Set Bits} (hs : s.Finite) (h : s ⊆ members p) (m : ℕ) :
    ∃ k ≥ m, ∀ x ∈ s, x k = true := by
  have hm : Ici m ∈ p.toFilter := hp (Nat.cofinite_eq_atTop ▸ Ici_mem_atTop m)
  have ht : (⋂ x ∈ s, ones x) ∈ p.toFilter := (biInter_mem hs).mpr fun _ hx ↦ h hx
  obtain ⟨k, hk, hks⟩ := Filter.nonempty_of_mem (inter_mem hm ht)
  exact ⟨k, hk, fun x hx ↦ mem_iInter₂.mp hks x hx⟩

/-- The strong finite intersection property suffices to obtain a free ultrafilter. -/
theorem centered_of_common {T : Set Bits}
    (h : ∀ s : Set Bits, s.Finite → s ⊆ T → ∀ m : ℕ, ∃ k ≥ m, ∀ x ∈ s, x k = true) :
    Centered T := by
  let S := ones '' T ∪ (cofinite : Filter ℕ).sets
  have hex : ∀ t : Finset (Set ℕ), ↑t ⊆ S → (⋂₀ (↑t : Set (Set ℕ))).Nonempty := by
    intro t ht
    have hf : (↑t ∩ (cofinite : Filter ℕ).sets : Set (Set ℕ)).Finite :=
      t.finite_toSet.inter_of_left _
    have hco : (⋂₀ (↑t ∩ (cofinite : Filter ℕ).sets : Set (Set ℕ))) ∈ cofinite :=
      (sInter_mem hf).mpr fun _ ha ↦ ha.2
    replace hco := (show (atTop : Filter ℕ) ≤ cofinite from Nat.cofinite_eq_atTop.ge) hco
    obtain ⟨m, hm⟩ := mem_atTop_sets.mp hco
    obtain ⟨k, hk, hk'⟩ := h _ ((t.finite_toSet.preimage ones_injective.injOn).inter_of_left T)
      inter_subset_right m
    refine ⟨k, fun a ha ↦ ?_⟩
    rcases ht ha with ⟨x, hx, rfl⟩ | ha'
    · exact hk' x ⟨ha, hx⟩
    · exact mem_sInter.mp (hm k hk) a ⟨ha, ha'⟩
  obtain ⟨p, hp⟩ := Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty S hex
  exact ⟨p, fun _ ha ↦ hp (Or.inr ha), fun x hx ↦ hp (Or.inl ⟨x, hx, rfl⟩)⟩

end TopologyByExample.Canjar
