/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Submodels.HTheta

/-!
# Bounds on choices of witnesses in a transitive model

Use Scott's trick to bound possible witnesses for an entire set of inputs.
The set of all least-rank witnesses is unique, so such bounds can be
iterated without a definable well-order of the universe.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R : ZFSet.{u} → ZFSet.{u} → Prop}
  {x y D : ZFSet.{u}}

/-- A witness with no alternative of smaller rank. -/
def Least (V : Set ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) (x y : ZFSet.{u}) :=
  R x y ∧ ∀ z ∈ V, R x z → ¬ z.rank < y.rank

omit [TransitiveModel V] in
/-- Each nonempty class of witnesses in a model has elements of least rank. -/
theorem exists_least (h : ∃ y ∈ V, R x y) : ∃ y ∈ V, Least V R x y := by
  let S : Set Ordinal.{u} := {o | ∃ y ∈ V, y.rank = o ∧ R x y}
  obtain ⟨y, hy, hr⟩ := h
  have hs : S.Nonempty := ⟨_, y, hy, rfl, hr⟩
  obtain ⟨z, hz, he, hz'⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hs
  refine ⟨z, hz, hz', fun w hw hd hwz ↦ ?_⟩
  exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
    ⟨w, hw, rfl, hd⟩ (he ▸ hwz)

/-- Least rank is a definable restriction. -/
theorem definable_least (hr : Definable2 V R) : Definable2 V (Least V R) := by
  have hd : Definable2 V fun x y ↦ R x y ∧ ∀ z ∈ V, R x z →
      ¬ ∃ i ∈ V, ∃ j ∈ V, i = z.rank.toZFSet ∧ j = y.rank.toZFSet ∧ i ∈ j := by
    zfdef [hr, definable2_rank (M := V)]
  refine hd.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · exact fun h z hz h' hlt ↦ h z hz h' ⟨_, rank_toZFSet_mem hz, _, rank_toZFSet_mem (hρ 1),
      rfl, rfl, Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt⟩
  rintro h z hz h' ⟨_, _, _, _, rfl, rfl, hlt⟩
  exact h z hz h' (Ordinal.toZFSet_mem_toZFSet_iff.mp hlt)

/-- The class of least-rank witnesses for a set of inputs is a set. -/
theorem exists_pool (hr : Definable2 V R) (hd : D ∈ V) :
    ∃ U ∈ V, ∀ y ∈ V, y ∈ U ↔ ∃ x ∈ D, Least V R x y := by
  have hl := definable_least hr
  let P (x y : ZFSet.{u}) := (∃ z ∈ V, R x z) → Least V R x y
  obtain ⟨B, hb, hs⟩ := collection_of_definable (P := P) (by unfold P; zfdef [hr, hl]) hd
    fun x _ ↦ by
      by_cases h : ∃ y ∈ V, R x y
      · obtain ⟨y, hy, hm⟩ := exists_least h
        exact ⟨y, hy, fun _ ↦ hm⟩
      exact ⟨_, empty_mem V, fun h' ↦ (h h').elim⟩
  have ho := rank_toZFSet_mem hb
  let S := vStageIn V B.rank.toZFSet
  let Q (y : ZFSet.{u}) := ∃ x ∈ D, Least V R x y
  refine ⟨ZFSet.sep Q S, sep_mem_of_definable (by unfold Q; zfdef [hl]) (vStageIn_mem ho),
    fun y hy ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right_iff_imp]
  rintro ⟨x, hx, hm⟩
  obtain ⟨z, hz, h⟩ := hs x hx
  refine (mem_vStageIn_iff ho (ZFSet.isOrdinal_toZFSet _)).mpr ⟨hy, ?_⟩
  rw [Ordinal.rank_toZFSet]
  exact lt_of_le_of_lt (le_of_not_gt (hm.2 z (trans hb hz) (h ⟨_, hy, hm.1⟩).1))
    (ZFSet.rank_lt_of_mem hz)

/-- The canonical pool used in the recursion. -/
def pool (hr : Definable2 V R) (D : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if hd : D ∈ V then (exists_pool hr hd).choose else ∅

/-- The pool belongs to the model. -/
theorem pool_mem (hr : Definable2 V R) (hd : D ∈ V) : pool hr D ∈ V := by
  rw [pool, dite_eq_left hd]
  exact (exists_pool hr hd).choose_spec.1

/-- A witness belongs to the pool exactly when it has least rank for some request. -/
theorem mem_pool (hr : Definable2 V R) (hd : D ∈ V) (hy : y ∈ V) :
    y ∈ pool hr D ↔ ∃ x ∈ D, Least V R x y := by
  rw [pool, dite_eq_left hd]
  exact (exists_pool hr hd).choose_spec.2 y hy

/-- The graph of the canonical pool operation is definable. -/
theorem definable_pool (hr : Definable2 V R) : Definable2 V fun D U ↦ U = pool hr D := by
  have hd : Definable2 V fun D U ↦ ∀ y ∈ V, y ∈ U ↔ ∃ x ∈ D, Least V R x y := by
    zfdef [definable_least hr]
  refine hd.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun y ↦ ?_, ?_⟩
  · by_cases hy : y ∈ V
    · exact (h y hy).trans (mem_pool hr (hρ 0) hy).symm
    exact ⟨fun h ↦ (hy (trans (hρ 1) h)).elim, fun h ↦ (hy (trans (pool_mem hr (hρ 0)) h)).elim⟩
  intro h y hy
  change ρ 1 = pool hr (ρ 0) at h
  rw [h]
  exact mem_pool hr (hρ 0) hy

end TopologyByExample.Forcing.StageChoice
