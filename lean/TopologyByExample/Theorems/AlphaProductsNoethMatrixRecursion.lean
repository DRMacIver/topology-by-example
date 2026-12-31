/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsNoethMatrixFree
public import TopologyByExample.Theorems.AlphaProductsRecursion
import all TopologyByExample.Theorems.AlphaProductsRecursion

/-!
# Almost disjoint tests realizing a matrix plan

Assume 𝔭 = 𝔠 and schedule all requests. If a set meets infinitely many
final tests infinitely, then at the stage when we asked for a free part
one existed. The promise made at that stage survives all later tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Alpha.NoethMatrix

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

/-- Indices for the almost disjoint family. -/
abbrev Stage := continuum.{0}.ord.ToType

private theorem enumeration : ∃ e : Stage → Task, Surjective e := by
  have hsize : #Stage = 𝔠 := by simp [Stage]
  have he : #Task = #Stage := by
    simp only [Task, hsize, mk_prod, mk_arrow, mk_nat, lift_id, mk_set, mk_eq_aleph0 D,
      mk_eq_aleph0 (Option D), two_power_aleph0, continuum_power_aleph0, aleph0_mul_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  exact ⟨e, e.surjective⟩

/-- A matrix plan with almost disjoint tests on the underlying set. -/
structure Data where
  /-- The two selection rules for the matrix. -/
  plan : Plan
  /-- The closed sets prescribed by the construction. -/
  test : Stage → Set D
  /-- Each test meets each row in a finite set. -/
  rows : ∀ j n, (row n ∩ test j).Finite
  /-- Distinct tests have finite intersection. -/
  ad : ∀ i j, i ≠ j → (test i ∩ test j).Finite
  /-- Sets admissible at some point belong to the ideal. -/
  bound : ∀ x S, Passes test x S → plan.small S
  /-- Eligible admissible inputs have an admissible amalgamation. -/
  yes : ∀ x s, Eligible plan.yes s → (∀ n, Passes test x (s n)) →
    ∃ A ⊆ ⋃ n, s n, A.Infinite ∧ Passes test x A ∧ Captures s A plan.yes
  /-- A set with infinitely many infinite traces has an infinite subset with finite traces. -/
  escape : ∀ S, Many test S → ∃ W, Free test S W

variable (p : Plan) (hp : Suitable p)

private def stage (h : pseudoIntersectionNumber = 𝔠) (e : Stage → Task) : Stage → Step p :=
  wellFounded_lt.fix fun a old ↦
    (next_step p hp (PowerMatrices.small h a) (fun b ↦ old b.val b.property) (e a)).choose

include hp in
private theorem spec (h : pseudoIntersectionNumber = 𝔠) (e : Stage → Task) (a : Stage) :
    Works p (fun b : Iio a ↦ stage p hp h e b.val) (stage p hp h e a) (e a) := by
  conv => arg 3; rw [stage, WellFounded.fix_eq]
  exact (next_step p hp (PowerMatrices.small h a) (fun b ↦ stage p hp h e b.val)
    (e a)).choose_spec

include hp in
/-- Under 𝔭 = 𝔠 every suitable plan has a realization by almost disjoint tests. -/
theorem exists_data (h : pseudoIntersectionNumber = 𝔠) : ∃ m : Data, m.plan = p := by
  obtain ⟨e, he⟩ := enumeration
  let t := stage p hp h e
  let F (a) := (t a).test
  have hr (a n) : (row n ∩ F a).Finite := (t a).rows n
  have hcross (a b) (hab : a < b) : ((t a).keep ∩ F b).Finite ∧ (F a ∩ F b).Finite :=
    (spec p hp h e b).1 ⟨a, hab⟩
  have had (a b) (hn : a ≠ b) : (F a ∩ F b).Finite := by
    rcases lt_or_gt_of_ne hn with hab | hba
    · exact (hcross a b hab).2
    rw [inter_comm]
    exact (hcross b a hba).2
  have hb (x S) (hs : Passes F x S) : p.small S := by
    obtain ⟨a, ha⟩ := he (some x, fun _ ↦ S)
    have hw := (spec p hp h e a).2
    rw [ha] at hw
    by_contra hn
    exact (hw.1 hn).2 (hs a (hw.1 hn).1)
  have later (a b) (hab : a ≤ b) : ((t a).keep ∩ F b).Finite := by
    rcases hab.eq_or_lt with rfl | hlt
    · exact (t a).orth
    exact (hcross a b hlt).1
  refine ⟨⟨p, F, hr, had, hb, ?_, ?_⟩, rfl⟩
  · intro x s hs hu
    obtain ⟨a, ha⟩ := he (some x, s)
    have hw := (spec p hp h e a).2
    rw [ha] at hw
    obtain ⟨hsu, hi, hc, ho⟩ := hw.2 (hb _ _ (hu 0)) hs fun n j ↦ hu n j.val
    refine ⟨(t a).keep, hsu, hi, ?_, hc⟩
    intro b hn
    rcases le_or_gt a b with hab | hba
    · exact later a b hab
    exact ho ⟨b, hba⟩ hn
  intro S hs
  obtain ⟨a, ha⟩ := he (none, fun _ ↦ S)
  have hw := (spec p hp h e a).2
  rw [ha] at hw
  obtain ⟨hsu, hi, ho⟩ := hw
    (free_part p hp (PowerMatrices.small h a) hr had Subtype.val hs)
  refine ⟨(t a).keep, hsu, hi, fun b ↦ ?_⟩
  rcases le_or_gt a b with hab | hba
  · exact later a b hab
  exact ho ⟨b, hba⟩

/-- A matrix realizing a suitable plan under the tower-number hypothesis. -/
def model (h : towerNumber = 𝔠) : Data :=
  (exists_data p hp (pseudoIntersectionNumber_eq_continuum_of_t_eq_c h)).choose

/-- The chosen matrix uses the prescribed ideal and α-properties. -/
theorem model_plan (h : towerNumber = 𝔠) : (model p hp h).plan = p :=
  (exists_data p hp (pseudoIntersectionNumber_eq_continuum_of_t_eq_c h)).choose_spec

end TopologyByExample.Alpha.NoethMatrix
