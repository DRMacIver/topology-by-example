/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary.Lifting
public import TopologyByExample.Forcing.Tracked.Completion
public import TopologyByExample.Forcing.Tracked.Exception.Selection
import TopologyByExample.Forcing.Tracked.Compact

/-!
# Restoring the algebra condition after a step adding no countable sets

An escaping compact set of branches would contain an escaping countable
subset. The subset would be old, and so would its closure for the fixed
base of the completed space. Coverage of compact sets of branches thus
persists, permitting passage from closure back to the algebra condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {A : Boundary.{u}} {T : Space.{u}}

private theorem covered_of_old_countable (h : T.Good V) (hr : T.R = branches V)
    (hc : ∀ G ∈ V, T.Closed G → G ⊆ T.R → ∃ J ∈ exceptions V, G ⊆ J)
    (ho : aleph1In W = aleph1In V)
    (hn : ∀ D ∈ V, ∀ x ∈ W, x ⊆ D → IsCountableIn W x → x ∈ V) :
    ∀ G ∈ W, T.Closed G → G ⊆ T.R → ∃ J ∈ exceptions V, G ⊆ J := by
  intro G hG hg hs
  by_contra! he
  have hs' : G ⊆ branches W := by rw [branches_eq_of_aleph1_eq ho, ← hr]; exact hs
  obtain ⟨D, hD, hd, hd', -, -, hde⟩ := exists_sparse hG hs'
    (by rw [exceptions_eq ho]; exact he)
  have hDV := hn T.R h.r_mem D hD (hd.trans hs) hd'
  have hh : T.closure D ⊆ G :=
    fun _ hx ↦ hg.2 _ (Space.mem_closure.mp hx).1 ((Space.mem_closure.mp hx).2.mono hd)
  obtain ⟨J, hJ, hu⟩ := hc _ (Space.closure_mem h.toInternal hDV)
    (Space.closed_closure _ _) (hh.trans hs)
  exact hde J ((exceptions_eq ho).symm ▸ hJ) ((Space.subset_closure (hd.trans hg.1)).trans hu)

/-- Preservation of compact coverage and countable subsets restores
the condition on the ground algebra from closure of the completion. -/
theorem restores_of_covered (hA : A.T.Internal V) (h : T.Good V) (hl : A.Lifting T)
    (hj : A.J = exceptions V) (hr : T.R = branches V) (hp : T.Persists V)
    (hc : ∀ G ∈ V, T.Closed G → G ⊆ T.R → ∃ J ∈ A.J, G ⊆ J) : A.Restores T V := by
  intro W _ hsub ho hn hcl
  have ha : A.T.Internal W := ⟨hsub hA.k_mem, hsub hA.x_mem, hsub hA.r_mem,
    hsub hA.b_mem, hsub hA.tails_mem⟩
  refine holds_of_close ha (hp W hsub ho hn) hl ?_ hcl ?_
  · rw [hj, hr]
    exact fun _ hJ ↦ exception_sub hJ
  · rw [hj] at hc ⊢
    exact covered_of_old_countable h hr hc ho hn

end TopologyByExample.Forcing.Tracked.Boundary
