/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Bounds
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Disjoint supports for an uncountable sequence of choices

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {t : Scale}

variable {A X : Type} {u : X → Ultrafilter A}

/-- When each demand can still be met outside any small support, meet
them all on pairwise disjoint supports. -/
theorem disjoint_choices (small : ∀ x, ∃ S : Set A, #S ≤ t.κ ∧ S ∈ u x)
    {P : t.Stage → X → Prop}
    (avoid : ∀ (i : t.Stage) (S : Set A), #S ≤ t.κ → ∃ x, P i x ∧ S ∉ u x) :
    ∃ (q : t.Stage → X) (S : t.Stage → Set A), (∀ i, P i (q i)) ∧
      (∀ i, S i ∈ u (q i)) ∧ (∀ i, #(S i) ≤ t.κ) ∧ Pairwise (Function.onFun Disjoint S) := by
  classical
  let R := {z : X × Set A // #z.2 ≤ t.κ ∧ z.2 ∈ u z.1}
  have next (i : t.Stage) (f : ∀ j, j < i → R) :
      ∃ r : R, P i r.val.1 ∧ ∀ j (hj : j < i), Disjoint (f j hj).val.2 r.val.2 := by
    let U (j : Iio i) := (f j.val j.property).val.2
    have hm : #(Iio i) ≤ t.κ := (mk_set_le _).trans_eq t.mk_stage
    obtain ⟨x, hx, he⟩ := avoid i (⋃ j, U j)
      (small_union t.unc.le hm fun j ↦ (f j j.property).property.1)
    obtain ⟨S, hs, hu⟩ := small x
    refine ⟨⟨(x, S \ ⋃ j, U j), (mk_le_mk_of_subset sdiff_subset).trans hs,
      (u x).sdiff_mem_iff.mpr ⟨hu, he⟩⟩, hx, fun j hj ↦ ?_⟩
    exact disjoint_left.mpr fun _ h h' ↦ h'.2 (mem_iUnion.mpr ⟨⟨j, hj⟩, h⟩)
  choose step hp hd using next
  let r : t.Stage → R := wellFounded_lt.fix step
  have hr (i) : r i = step i (fun j _ ↦ r j) := WellFounded.fix_eq _ _ _
  let S (i) := (r i).val.2
  have hlt (i j) (h : i < j) : Disjoint (S i) (S j) := by
    unfold S
    rw [hr j]
    exact hd j (fun k _ ↦ r k) i h
  refine ⟨fun i ↦ (r i).val.1, S, fun i ↦ ?_, fun i ↦ (r i).property.2,
    fun i ↦ (r i).property.1, fun i j hn ↦ ?_⟩
  · change P i (r i).val.1
    rw [hr i]
    exact hp _ _
  exact (lt_or_gt_of_ne hn).elim (hlt i j) fun h ↦ (hlt j i h).symm

end

end TopologyByExample.StarUltrafilters
