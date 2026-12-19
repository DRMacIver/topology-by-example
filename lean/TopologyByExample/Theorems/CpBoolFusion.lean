/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpBoolTree
public import TopologyByExample.Theorems.CpBoolSchedules

/-!
# From local to global diagonal convergence

For every increasing list of columns we have a clopen cover by sets on which further
subsequences work. Thin each of these covers to countably many choices preserving the
finite-set test, then apply the diagonal tree lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open DiagonalTree

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]
  [SequentialSpace (PointwiseFunctionSpace X Bool)]

/-- Countably many simultaneous choices turn local convergence on clopens around
finite subsets into one selection converging at all points. -/
theorem diagonal_of_schedules
    (hs : ∀ V : ℕ → ℕ → Set X, (∀ i m, IsClopen (V i m)) →
      (∀ i (F : Finset X), ∃ m, (F : Set X) ⊆ V i m) →
      ∃ a : ℕ → ℕ → ℕ → ℕ, ∀ x : X, ∃ d : ℕ, ∀ᶠ k in atTop, ∀ i ≤ k, x ∈ V i (a d k i))
    (W : ℕ → ℕ → Set X)
    (h : ∀ M : ℕ → ℕ, StrictMono M → ∀ F : Finset X,
      ∃ (H : Set X) (φ : ℕ → ℕ), IsClopen H ∧ (F : Set X) ⊆ H ∧ StrictMono φ ∧
        ∀ y ∈ H, ∀ᶠ k in atTop, ∀ i ≤ k, y ∉ W i (M (φ k))) :
    ∃ b : ℕ → ℕ, ∀ x : X, ∀ᶠ k in atTop, x ∉ W k (b k) := by
  choose H φ ho hF hφ hgood using fun u : Indices ↦ h u.val u.property
  choose sel hsel using fun u : Indices ↦
    countable_clopen_choices (H u) (ho u) (fun F ↦ ⟨F, hF u F⟩)
  refine DiagonalTree.diagonal W (fun u n ↦ H u (sel u n))
    (fun u n ↦ ⟨φ u (sel u n), hφ u (sel u n)⟩) (fun u n ↦ hgood u (sel u n)) ?_
  exact fun e ↦ hs _ (fun i m ↦ ho (e i) (sel (e i) m)) (fun i ↦ hsel (e i))

/-- In the presence of a nonopen countable intersection of clopens, sequentiality
of the Boolean pointwise space upgrades local choices to a single diagonal. -/
theorem clopen_diagonal {U : ℕ → Set X} (hu : ∀ n, IsClopen (U n)) (hm : Antitone U)
    (hn : ¬ IsOpen (⋂ n, U n))
    (W : ℕ → ℕ → Set X)
    (h : ∀ M : ℕ → ℕ, StrictMono M → ∀ F : Finset X,
      ∃ (H : Set X) (φ : ℕ → ℕ), IsClopen H ∧ (F : Set X) ⊆ H ∧ StrictMono φ ∧
        ∀ y ∈ H, ∀ᶠ k in atTop, ∀ i ≤ k, y ∉ W i (M (φ k))) :
    ∃ b : ℕ → ℕ, ∀ x : X, ∀ᶠ k in atTop, x ∉ W k (b k) :=
  diagonal_of_schedules (fun _ ↦ clopen_schedules hu hm hn) W h

end TopologyByExample.PointwiseFunctionSpace
