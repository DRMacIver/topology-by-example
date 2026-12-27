/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SharpAlgebra

/-!
# The graphs are connected

A continuous map which is the identity on a clopen set and constant on the complement is affine in
the visible coordinate, so one of the two sets is empty.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SharpGraphs

variable {F : Type} [NormedField F] [TrivialNorm F] [Countable F] [CompleteSpace F]
  {M' : Type} [AddCommGroup M'] [Module F M']
  [TopologicalSpace M'] [IsTopologicalAddGroup M'] [ContinuousConstSMul F M']
  [IsCompletelyMetrizableSpace M'] {M : Submodule F M'} [PathConnectedSpace M]
  {U : Type} [AddCommGroup U] [Module F U] [TopologicalSpace U] [IsTopologicalAddGroup U]
  [T2Space U] [ContinuousConstSMul F U] [PathConnectedSpace U]
  {q : Quadratic F M U} {A : Unit → Type} {a : ∀ k, A k → M} {w : A () → U}
  {S : Skeleton M Unit () U q.Q a w} {refl : Unit → Prop}

omit [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U] in
private theorem subsingleton_compl {s : Set (Sharp S refl)} (hs : IsClopen s)
    {x y : Sharp S refl} (hx : x ∈ s) (hy : y ∈ s) (hxy : x ≠ y) : sᶜ = ∅ := by
  classical
  by_contra! hne
  obtain ⟨z, hz⟩ := hne
  have key (p : Sharp S refl) : vis () z.val = vis () p.val := by
    let f : Sharp S refl → Sharp S refl := s.piecewise id fun _ ↦ p
    have hf : Continuous f := continuous_id.piecewise
      (by rw [hs.frontier_eq]; simp) continuous_const
    obtain ⟨t, c, h⟩ := exists_affine (F := F) (fun k ↦ continuous_vis k)
      sharp_meets sharp_escapes sharp_tripod f hf ()
      ⟨x, y, fun h ↦ hxy (sharp_ext fun _ ↦ h)⟩
    have h1 (u : Sharp S refl) (hu : u ∈ s) : vis () u.val = t • vis () u.val + c := by
      have := h u
      rwa [show f u = u from s.piecewise_eq_of_mem _ _ hu] at this
    have ht : t = 1 := by
      by_contra ht
      refine hxy (sharp_ext fun _ ↦ ?_)
      have h2 : (1 - t) • (vis () x.val - vis () y.val) = 0 := by
        have h3 : (1 - t) • vis () x.val = c := by
          rw [sub_smul, one_smul, sub_eq_iff_eq_add, add_comm]
          exact h1 x hx
        have h4 : (1 - t) • vis () y.val = c := by
          rw [sub_smul, one_smul, sub_eq_iff_eq_add, add_comm]
          exact h1 y hy
        rw [smul_sub, h3, h4, sub_self]
      exact sub_eq_zero.mp ((smul_eq_zero.mp h2).resolve_left (sub_ne_zero.mpr (Ne.symm ht)))
    have hc : c = 0 := by
      have := h1 x hx
      rwa [ht, one_smul, left_eq_add] at this
    have := h z
    rw [show f z = p from s.piecewise_eq_of_notMem _ _ hz, ht, hc, one_smul, add_zero] at this
    exact this.symm
  exact hxy (sharp_ext fun _ ↦ (key x).symm.trans (key y))

omit [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U] in
/-- The graph is connected if there is only one visible coordinate. -/
theorem preconnectedSpace_sharp (S : Skeleton M Unit () U q.Q a w) (refl : Unit → Prop) :
    PreconnectedSpace (Sharp S refl) := by
  refine preconnectedSpace_iff_clopen.mpr fun s hs ↦ ?_
  have := uncountable_sharp S refl
  by_cases h : s.Subsingleton
  · left
    have h1 : ¬ sᶜ.Subsingleton := fun h1 ↦
      not_countable (α := Sharp S refl) (countable_univ_iff.mp
        ((h.countable.union h1.countable).mono fun x _ ↦ em (x ∈ s)))
    obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp h1
    simpa using subsingleton_compl hs.compl hx hy hxy
  · obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp h
    exact .inr (compl_empty_iff.mp (subsingleton_compl hs hx hy hxy))

end TopologyByExample.SharpGraphs
