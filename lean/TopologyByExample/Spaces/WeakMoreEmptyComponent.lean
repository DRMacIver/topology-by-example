/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductComponents

/-!
# The singleton component at finite activity

The all-inactive tuple exists precisely for finite centre activity.
It is then distinguished as the unique point whose component is a
singleton.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [One G] {L : Set I}

/-- Coordinates lying in the group summand at a tuple. -/
def live (x : Mixed G L) : Set I := {i | active (x.val i) = true}

theorem live_finite (h : L.Finite) (x : Mixed G L) : (live x).Finite := by
  refine (h.union (supp_finite x)).subset fun i hi ↦ or_iff_not_imp_right.mpr fun hn ↦ ?_
  exact (baseBit_true _ _).mp ((active_base L i).symm.trans
    ((congrArg active (not_ne_iff.mp hn)).symm.trans hi))

variable (G) in
/-- The all-inactive tuple. -/
def emptyTuple (h : L.Finite) : Mixed G L :=
  ⟨fun _ ↦ star, h.subset (by
    intro i hi
    by_contra hn
    exact hi (inactive (Bool.eq_false_iff.mpr (by simp [hn]))).symm)⟩

variable [TopologicalSpace G] [PreconnectedSpace G]

theorem empty_unique (h : L.Finite) {x : Mixed G L}
    (hx : x ∈ connectedComponent (emptyTuple G h)) : x = emptyTuple G h :=
  Subtype.ext (funext fun i ↦ inactive ((component_iff _ x).mp hx i))

theorem empty_component [Nontrivial G] (h : L.Finite) (x : Mixed G L)
    (hx : ∀ y ∈ connectedComponent x, y = x) : x = emptyTuple G h := by
  apply Subtype.ext
  funext i
  apply inactive
  apply Bool.eq_false_iff.mpr
  intro ha
  obtain ⟨t, ht⟩ := exists_ne (value (x.val i))
  let v := fun _ : I ↦ (Sum.inl t : Factor G)
  let y := replaceAt x {i} (finite_singleton i) v
  have he : y.val i = Sum.inl t := replaceAt_in x _ v (mem_singleton i)
  have hy : y ∈ connectedComponent x := by
    refine (component_iff _ _).mpr fun j ↦ ?_
    by_cases hj : j = i
    · rw [hj, he, ha]
      rfl
    rw [show y.val j = x.val j from replaceAt_out x _ v hj]
  rw [hx y hy] at he
  exact ht (congrArg value he.symm)

theorem fixed_empty_tuple [Nontrivial G] (h : L.Finite) (f : Mixed G L ≃ₜ Mixed G L) :
    f (emptyTuple G h) = emptyTuple G h := by
  refine empty_component h _ fun y hy ↦ ?_
  have ht := f.symm.continuous.mapsTo_connectedComponent _ hy
  rw [f.symm_apply_apply] at ht
  exact f.symm_apply_eq.mp (empty_unique h ht)

end TopologyByExample.WeakProduct.Switch
