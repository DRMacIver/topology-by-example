/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectors
public import TopologyByExample.Theorems.AlphaProductsApproach
import all TopologyByExample.Theorems.AlphaProductsPlans
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Selecting a sequence of tuples for simultaneous fan tightness

A coordinate can use a previously protected set. Otherwise the new values
avoid each previous support, on both sides. We enforce this simultaneously
on an increasing number of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal Filter Function Topology

namespace TopologyByExample.Alpha.Crossed.Strong

open TopologyByExample.Alpha.Matrix CardinalCharacteristics
open PowerMatrices (Near)

/-- Coordinates of a countable power of the product of the two sides. -/
abbrev Coord := ℕ × Bool

/-- A candidate point of the power, expressed by its cell indices. -/
abbrev Tuple := Coord → D

/-- A list of countable families of candidates, with one family in each row. -/
abbrev Array := ℕ × ℕ → Tuple

/-- The left and right supports at a stage of the construction. -/
abbrev Supports (I : Type) := Bool → I → Set D

variable {I : Type} (F : Supports I) (x : Tuple) (s : Array)

/-- Each row can meet arbitrary finite requests involving opposite
supports and individual points. -/
def Feasible : Prop :=
  ∀ n (T : Finset (Coord × (I ⊕ D))), ∃ m, ∀ t ∈ T,
    Near (t.2.elim (F (!t.1.2)) (fun d ↦ {d})) (x t.1) (s (n, m) t.1)

/-- A set already protected as a converging set at a given coordinate. -/
def Basic (i : Coord) (B : Set D) : Prop :=
  B = {x i} ∨ (∃ j, B = row j) ∨ ∃ j, B = F i.2 j

/-- At an isolated coordinate eventually use the target. At a corner
each other cell must eventually be avoided. -/
def Stable (x : Tuple) (u : ℕ → Tuple) : Prop :=
  ∀ i d, ∀ᶠ n in atTop, Near {d} (x i) (u n i)

/-- Every preceding support and every row is an obstacle for new supports. -/
def obstacle : (Bool × I) ⊕ D → Set D :=
  Sum.elim (fun j ↦ F j.1 j.2) (fun d ↦ row d.1)

private abbrev Stage (I : Type) := Finset (Coord × (I ⊕ D)) × ℕ

private noncomputable def requests (I : Type) : Ultrafilter (Stage I) := by
  classical
  exact Ultrafilter.of atTop

private theorem approximate (hs : Feasible F x s) :
    ∃ w : Stage I → ℕ × ℕ, (∀ n, ∀ᶠ a in requests I, n ≤ (w a).1) ∧
      ∀ (i : Coord) (t : I ⊕ D), ∀ᶠ a in requests I,
        Near (t.elim (F (!i.2)) (fun d ↦ {d})) (x i) (s (w a) i) := by
  classical
  choose m hm using hs
  refine ⟨fun a ↦ (a.2, m a.2 a.1), fun n ↦ ?_, fun i t ↦ ?_⟩
  · exact ((eventually_ge_atTop ((∅, n) : Stage I)).mono fun _ h ↦ h.2).filter_mono
      (Ultrafilter.of_le _)
  exact ((eventually_ge_atTop (({(i, t)}, 0) : Stage I)).mono fun a ha ↦
    hm a.2 a.1 _ (ha.1 (Finset.mem_singleton_self _))).filter_mono (Ultrafilter.of_le _)

private def front (n : ℕ) : Set Coord := {i | i.1 ≤ n}

private theorem finite_front (n : ℕ) : (front n).Finite :=
  ((finite_Iic n).prod (finite_univ (α := Bool))).subset fun _ h ↦ ⟨h, trivial⟩

private def test (t : (Bool × I) ⊕ D) : D := t.elim (fun _ ↦ (0, 0)) id

private theorem small_tags (hi : #I < pseudoIntersectionNumber) :
    #(ℕ × ((Bool × I) ⊕ D)) < pseudoIntersectionNumber := by
  apply PowerMatrices.countable_union
  apply PowerMatrices.add_countable
  rw [mk_prod, lift_id, lift_id]
  exact mul_lt_of_lt PowerMatrices.countable_lt.le
    (mk_le_aleph0.trans_lt PowerMatrices.countable_lt) hi

/-- Choose candidates with row indices tending to infinity. Every
coordinate eventually uses an old set, or is among the finitely many
points reserved for new supports at each step. -/
theorem choose_tuples (hi : #I < pseudoIntersectionNumber) (hs : Feasible F x s) :
    ∃ (v : ℕ → ℕ × ℕ) (G : ℕ → Set D),
      Tendsto (fun n ↦ (v n).1) atTop atTop ∧ Stable x (s ∘ v) ∧
      (∀ n, (G n).Finite) ∧ (∀ t, ∀ᶠ n in atTop, Disjoint (G n) (obstacle F t)) ∧
      ∀ i, (∃ A, Basic F x i A ∧ ∀ᶠ n in atTop, s (v n) i ∈ A) ∨
        ∀ᶠ n in atTop, s (v n) i ∈ G n := by
  classical
  obtain ⟨w, hw, ht⟩ := approximate F x s hs
  let old (i : Coord) (A : Set D) := Basic F x i A ∧ ∀ᶠ a in requests I, s (w a) i ∈ A
  let fresh (i) := ¬∃ A, old i A
  have ex (i) : ∃ A, ¬fresh i → old i A := by
    by_cases h : ∃ A, old i A
    · exact ⟨_, fun _ ↦ h.choose_spec⟩
    exact ⟨∅, fun hh ↦ (hh h).elim⟩
  choose B hB using ex
  have avoid (i) (hi : fresh i) (t) :
      ∀ᶠ a in requests I, s (w a) i ∉ obstacle F t := by
    apply Ultrafilter.eventually_not.mpr
    intro hh
    apply hi
    rcases t with ⟨b, j⟩ | d
    · by_cases hb : b = i.2
      · subst b
        exact ⟨_, .inr (.inr ⟨j, rfl⟩), hh⟩
      have hb' : b = !i.2 := by cases b <;> cases h : i.2 <;> simp [h] at hb ⊢
      subst b
      refine ⟨{x i}, .inl rfl, ?_⟩
      exact (hh.and (ht i (.inl j))).mono fun _ h ↦ h.2.resolve_right fun he ↦ he.2 h.1
    exact ⟨_, .inr (.inl ⟨d.1, rfl⟩), hh⟩
  let P (t : ℕ × ((Bool × I) ⊕ D)) (a : (ℕ × ℕ) × ℕ) :=
    t.1 ≤ a.1.1 ∧ t.1 ≤ a.2 ∧ ∀ i ∈ front a.2,
      Near {test t.2} (x i) (s a.1 i) ∧ (fresh i → s a.1 i ∉ obstacle F t.2) ∧
        (¬fresh i → s a.1 i ∈ B i)
  have feasible (T : Finset (ℕ × ((Bool × I) ⊕ D))) : ∃ a, ∀ t ∈ T, P t a := by
    obtain ⟨k, hk⟩ := (T.finite_toSet.image Prod.fst).bddAbove
    have hh : ∀ᶠ a in requests I, ∀ t ∈ T, P t (w a, k) := by
      refine (Finset.eventually_all T).mpr fun t ht' ↦ ?_
      refine (hw t.1).and (Eventually.and (Eventually.of_forall fun _ ↦
        hk (mem_image_of_mem _ ht')) ?_)
      refine (finite_front k).eventually_all.mpr fun i _ ↦ (ht i (.inr (test t.2))).and ?_
      by_cases h : fresh i
      · exact (avoid i h t.2).mono fun _ ha ↦ ⟨fun _ ↦ ha, fun hn ↦ (hn h).elim⟩
      exact (hB i h).2.mono fun _ ha ↦ ⟨fun hn ↦ (h hn).elim, fun _ ↦ ha⟩
    obtain ⟨a, ha⟩ := hh.exists
    exact ⟨_, ha⟩
  obtain ⟨u, hu⟩ := exists_eventually_of_lt_pseudoIntersectionNumber (small_tags hi) P feasible
  let v n := (u n).1
  let G n := s (v n) '' {i ∈ front (u n).2 | fresh i}
  have control (i : Coord) (t : (Bool × I) ⊕ D) :
      ∀ᶠ n in atTop, Near {test t} (x i) (s (v n) i) ∧
        (fresh i → s (v n) i ∈ G n) ∧ (¬fresh i → s (v n) i ∈ B i) :=
    (hu (i.1, t)).mono fun _ hn ↦
      ⟨(hn.2.2 i hn.2.1).1, fun h ↦ mem_image_of_mem _ ⟨hn.2.1, h⟩, (hn.2.2 i hn.2.1).2.2⟩
  refine ⟨v, G, tendsto_atTop.2 fun n ↦ (hu (n, .inr (0, 0))).mono fun _ h ↦ h.1,
    fun i d ↦ (control i (.inr d)).mono fun _ h ↦ h.1,
    fun _ ↦ ((finite_front _).subset (sep_subset _ _)).image _, fun t ↦ ?_, fun i ↦ ?_⟩
  · refine (hu (0, t)).mono fun n hn ↦ disjoint_left.mpr ?_
    rintro _ ⟨i, hi, rfl⟩
    exact (hn.2.2 i hi.1).2.1 hi.2
  have h := control i (.inr (0, 0))
  by_cases hi : fresh i
  · exact .inr (h.mono fun _ h ↦ h.2.1 hi)
  exact .inl ⟨B i, (hB i hi).1, h.mono fun _ h ↦ h.2.2 hi⟩

end TopologyByExample.Alpha.Crossed.Strong
