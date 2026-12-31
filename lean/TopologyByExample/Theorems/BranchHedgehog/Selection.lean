/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
import Mathlib.Tactic.TypeStar

/-!
# Selecting approximations in a monotonically normal space

Choose one point from each set approximating a designated point.
The monotone normality operator ensures that convergence of the
selected points to a fixed observer forces convergence of the
corresponding designated points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

/-- All neighbourhoods of the observer are respected by a single
choice of approximations. -/
theorem selection {X J : Type*} [TopologicalSpace X] [MonotonicallyNormalSpace X]
    (r : X) (p : J → X) (A : J → Set X) (hn : ∀ j, p j ≠ r)
    (ha : ∀ j, p j ∈ closure (A j)) :
    ∃ s : J → X, (∀ j, s j ∈ A j) ∧
      ∀ V, IsOpen V → r ∈ V → ∃ W, IsOpen W ∧ r ∈ W ∧ ∀ j, s j ∈ W → p j ∈ V := by
  obtain ⟨M, hm, he⟩ := MonotonicallyNormalSpace.operator (X := X)
  have ho : IsOpen ({r}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  have hh (j : J) : ∃ z ∈ M (p j) {r}ᶜ, z ∈ A j := by
    obtain ⟨hu, hx⟩ := hm _ _ ho (hn j)
    exact mem_closure_iff_nhds.mp (ha j) _ (hu.mem_nhds hx)
  choose s hs hs' using hh
  refine ⟨s, hs', fun V hv hx ↦ ⟨M r V, (hm _ _ hv hx).1, (hm _ _ hv hx).2, ?_⟩⟩
  intro j hj
  exact (he _ _ ho (hn j) _ _ hv hx ⟨_, hs j, hj⟩).resolve_right fun h ↦ h rfl

end TopologyByExample.BranchHedgehog
