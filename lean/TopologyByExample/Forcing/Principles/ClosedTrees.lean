/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.CantorTrees

/-!
# Closed sets as bodies of binary trees

The finite prefix tests used in the forcing language code exactly
the closed subsets of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CantorTree

open Set TransitiveModel

/-- The body is closed even when the code is not closed under initial segments. -/
theorem isClosed_body (T : ZFSet.{0}) : IsClosed (body T) := by
  refine isClosed_of_closure_subset fun x hx s hs hsub ↦ ?_
  obtain ⟨_, hy, hb⟩ := mem_closure_iff_nhds.mp hx _
    ((isOpen_basic hs).mem_nhds (show x ∈ basic s from hsub))
  exact hb s hs hy

/-- A point lies in the body of the prefix tree exactly when every cylinder
around the point meets the set. -/
theorem body_tree (A : Set (ℕ → Bool)) : body (tree A) = closure A := by
  refine Subset.antisymm ?_ (closure_minimal (subset_body_tree A) (isClosed_body _))
  intro x hx
  by_contra h
  obtain ⟨n, hn⟩ := exists_initial isClosed_closure.isOpen_compl (show x ∈ (closure A)ᶜ from h)
  obtain ⟨_, hy, hsub⟩ := (ZFSet.mem_sep.mp
    (hx _ (initial_mem x n) fun _ hp ↦ (mem_restrict.mp hp).1)).2
  exact hn hsub (subset_closure hy)

theorem body_tree_of_closed {K : Set (ℕ → Bool)} (hk : IsClosed K) : body (tree K) = K :=
  (body_tree K).trans hk.closure_eq

end TopologyByExample.Forcing.CantorTree
