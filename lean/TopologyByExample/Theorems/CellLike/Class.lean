/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Splitting
import Mathlib.Tactic.TypeStar

/-!
# A linear choice of normalized cohomology representatives

The linear projection sends cocycles to cohomologous normalized cocycles and
kills all coboundaries. Once a splitting is fixed this gives a model of the
cohomology independent of any choice of bases for it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open scoped CharTwo

variable {X Y : SSet.{0}} {n : ℕ} {b c : Co X}

theorem twice_zero {A : Type*} [AddCommGroup A] [Module F A] (a : A) : a + a = 0 := by
  rw [← one_smul F a, ← add_smul, CharTwo.add_self_eq_zero, zero_smul]

/-- Projection of cochains onto a space of representatives for cohomology. -/
def rep : Co X →ₗ[F] Co X :=
  (normCo.comp (LinearMap.id + d.comp primitive + primitive.comp d)).comp normCo

theorem rep_def (b : Co X) : rep b =
    normCo (normCo b + d (primitive (normCo b)) + primitive (d (normCo b))) := rfl

@[simp] theorem normCo_normCo (b : Co X) : normCo (normCo b) = normCo b :=
  (nrm_normCo _).normCo_eq

@[simp] theorem rep_normCo (b : Co X) : rep (normCo b) = rep b := by
  rw [rep_def, normCo_normCo, rep_def]

theorem nrm_rep (b : Co X) : Nrm (rep b) := nrm_normCo _

@[simp] theorem d_rep (b : Co X) : d (rep b) = 0 := by
  rw [rep_def, d_normCo]
  rw [map_add d, map_add d, d_d, d_primitive_d, add_zero, twice_zero, map_zero]

@[simp] theorem rep_d (b : Co X) : rep (d b) = 0 := by
  rw [rep_def, ← d_normCo]
  rw [d_primitive_d, d_d, map_zero, twice_zero, add_zero, map_zero]

theorem part_rep (n : ℕ) (b : Co X) : part n (rep b) = rep (part n b) := by
  rw [rep_def, part_normCo, map_add (part n), map_add (part n), part_primitive, part_d,
    rep_def (part n b), ← part_normCo n b]
  cases n with
  | zero => rw [part_zero_d, primitive_part_zero, map_zero]
  | succ n => rw [part_d, part_primitive]

theorem Pure.on_rep (h : Pure n c) : Pure n (rep c) := by
  rw [← h.part_eq, ← part_rep]
  exact pure_part _ _

theorem rep_cycle (hc : d c = 0) :
    rep c = normCo c + d (normCo (primitive (normCo c))) := by
  rw [rep_def, d_normCo, hc, map_zero, map_zero, add_zero, map_add, d_normCo, normCo_normCo]

theorem rep_normal_cycle (hc : d c = 0) (h : Nrm c) :
    rep c = c + d (normCo (primitive c)) := by
  rw [rep_cycle hc, h.normCo_eq]

theorem rep_rep (hc : d c = 0) : rep (rep c) = rep c :=
  (congrArg rep (rep_cycle hc)).trans (by rw [map_add, rep_normCo, rep_d, add_zero])

theorem rep_pure_cycle (hc : d c = 0) (h : Pure n c) : ∃ a, rep c = c + d a := by
  obtain ⟨a, ha⟩ := h.normCo_cohomologous hc
  exact ⟨a + normCo (primitive (normCo c)), by rw [rep_cycle hc, ha, add_assoc, map_add d]⟩

theorem rep_pull_cycle (hc : d c = 0) (f : Y ⟶ X) : rep (pull f (rep c)) = rep (pull f c) := by
  rw [rep_cycle hc, map_add, ← d_pull, map_add, rep_d, add_zero,
    ← normCo_pull, rep_normCo]

end TopologyByExample.CellLike
