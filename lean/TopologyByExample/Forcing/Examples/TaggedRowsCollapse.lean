/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsEncoding
public import TopologyByExample.Spaces.TaggedRowsDense

/-!
# The simultaneous collapse of the old continuum

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open Cardinal CohenSymmetry RankedP TopologyByExample.TaggedRows.Matrix

variable {T : Template} {P : ZFSet.{0}} (v : Coding (Condition T) P)

theorem total (p : Condition T) (j : OmegaOne) :
    ∃ q ≤ p, ∃ x, (j, x) ∈ q.collapse := by
  by_cases h : ∃ x, (j, x) ∈ p.collapse
  · exact ⟨p, le_rfl, h⟩
  let q : Condition T := { p with
    collapse := insert (j, 0) p.collapse
    hu := p.hu.insert _
    unique := by
      rintro k s t (hs | hs) (ht | ht)
      · exact (Prod.mk.inj hs).2.trans (Prod.mk.inj ht).2.symm
      · exact (h ⟨t, (Prod.mk.inj hs).1 ▸ ht⟩).elim
      · exact (h ⟨s, (Prod.mk.inj ht).1 ▸ hs⟩).elim
      exact p.unique hs ht }
  exact ⟨q, ⟨Set.Subset.rfl, Set.Subset.rfl, Set.subset_insert _ _, fun _ _ _ _ ↦ Iff.rfl,
    fun _ hd ↦ Condition.same hd fun _ _ ↦ Iff.rfl⟩, 0, Set.mem_insert _ _⟩

theorem collapse {C U : ZFSet.{0}} (c : Coding OmegaOne C) (u : Coding ℝ U) :
    Collapse Set.univ C U P (order v) (entries v c u Condition.collapse) := by
  refine ⟨persists v c u _ fun _ _ h ↦ h.graph, ?_, ?_, ?_⟩
  · intro p hp j hj x hx y hy hf hg
    obtain ⟨p, rfl⟩ := v.onto _ hp
    obtain ⟨j, rfl⟩ := c.onto _ hj
    obtain ⟨x, rfl⟩ := u.onto _ hx
    obtain ⟨y, rfl⟩ := u.onto _ hy
    rw [entry] at hf hg
    exact congrArg _ (p.unique hf hg)
  · intro j hj
    obtain ⟨j, rfl⟩ := c.onto _ hj
    refine dense_in v _ fun p ↦ ?_
    obtain ⟨q, hq, x, hx⟩ := total p j
    exact ⟨q, hq, _, u.mem x, (entry _ _ _ _ _ _ _).mpr hx⟩
  intro x hx
  obtain ⟨x, rfl⟩ := u.onto _ hx
  refine dense_in v _ fun p ↦ ?_
  obtain ⟨q, hq, j, hj⟩ := p.hit x
  exact ⟨q, hq, _, c.mem j, (entry _ _ _ _ _ _ _).mpr hj⟩

end TopologyByExample.Forcing.TaggedRows
