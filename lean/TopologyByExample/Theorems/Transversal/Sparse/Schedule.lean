/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sparse.Step
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.UniverseProperties.AlphaHittingFamilies

/-!
# Repeating every request cofinally often

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sparse

open TopologyByExample.Alpha.Matrix

open Filter
open Cardinal hiding univ
open CardinalCharacteristics

/-- A repetition of every request beyond every countable list of
specified stages. -/
theorem enumerate (h : boundingNumber = 𝔠) :
    ∃ e : BoundingIndex → Request, ∀ t (c : ℕ → BoundingIndex),
      ∃ a, e a = t ∧ ∀ n, c n < a := by
  have hT : #(Request × BoundingIndex) = #BoundingIndex := by
    simp only [Request, mk_sum, mk_prod, mk_arrow, mk_nat, lift_id, mk_set, mk_eq_aleph0 D,
      two_power_aleph0, cardinal_boundingIndex, h, continuum_power_aleph0,
      add_eq_self aleph0_le_continuum, mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp hT
  refine ⟨fun i ↦ (e.symm i).1, fun t c ↦ ?_⟩
  obtain ⟨a, ha⟩ := exists_bound_index c
  have ex : ∃ j, a ≤ e (t, j) := by
    by_contra! hn
    let v (j : BoundingIndex) : Iio a := ⟨e (t, j), hn j⟩
    have hv : Injective v := fun _ _ he ↦
      (Prod.mk.inj (e.injective (congrArg Subtype.val he))).2
    exact (cardinal_initial_boundingIndex a).not_ge
      (cardinal_boundingIndex.ge.trans (mk_le_of_injective hv))
  obtain ⟨j, hj⟩ := ex
  exact ⟨e (t, j), congrArg Prod.fst (e.symm_apply_apply _), fun n ↦ (ha n).trans_le hj⟩

/-- The record of all previous choices at a given stage. -/
@[expose] def before (f : BoundingIndex → Step) (a : BoundingIndex) (i : Iio a) : Step := f i

private noncomputable def stage (e : BoundingIndex → Request) : BoundingIndex → Step :=
  wellFounded_lt.fix fun a old ↦
    (choose_step (cardinal_initial_boundingIndex a) (fun i ↦ old i.val i.property) (e a)).choose

/-- Each entry is valid against all its predecessors. -/
@[expose] def Valid (f : BoundingIndex → Step) : Prop :=
  ∀ a, ∃ d, Works (before f a) d (f a)

/-- Every task is performed beyond any given countable set of stages. -/
@[expose] def Complete (f : BoundingIndex → Step) : Prop :=
  ∀ d (c : ℕ → BoundingIndex), ∃ a, (∀ n, c n < a) ∧ Works (before f a) d (f a)

/-- The transfinite recursion meets all the compatibility and
repetition requirements. -/
theorem schedule (h : boundingNumber = 𝔠) :
    ∃ f : BoundingIndex → Step, Valid f ∧ Complete f := by
  obtain ⟨e, he⟩ := enumerate h
  have hw (a) : Works (before (stage e) a) (e a) (stage e a) := by
    conv => arg 3; rw [stage, WellFounded.fix_eq]
    exact (choose_step (cardinal_initial_boundingIndex a) (before (stage e) a) (e a)).choose_spec
  refine ⟨stage e, fun a ↦ ⟨e a, hw a⟩, fun d c ↦ ?_⟩
  obtain ⟨a, rfl, ha⟩ := he d c
  exact ⟨a, ha, hw a⟩

end TopologyByExample.Alpha.Transversal.Sparse
