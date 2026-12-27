/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Elimination
public import TopologyByExample.Theorems.CellLike.Family

/-!
# Cohomology on the permanent representatives

When the paired family is complete and independent on the second page,
the unpaired terms give a basis of the total cohomology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset
open scoped symmDiff

namespace Resolution

variable {I : Type*} {B E : SSet.{0}} {f : E ⟶ B} (R : Resolution f I)
  {s : Finset I} {n p : ℕ} {a : Co E}

/-- The unpaired family in cohomology. -/
def permanent : Family E {i // R.Permanent i} :=
  ⟨fun i ↦ R.deg i, fun i ↦ cl (R.term i), fun i ↦ (R.pure i.val).on_cl⟩

theorem permanent_at (h : ∀ i ∈ s, R.deg i = n) [DecidablePred R.Permanent] :
    R.permanent.At n (s.subtype R.Permanent) := by
  intro i hi
  exact h i.val (by simpa using hi)

theorem permanent_sum (h : ∀ i ∈ s, ¬R.source i) [DecidablePred R.Permanent] :
    R.permanent.total (s.subtype R.Permanent) = cl (R.combine s) := by
  change ∑ i ∈ s.subtype R.Permanent, cl (R.term i.val) = _
  rw [sum_subtype_eq_sum_filter (fun i ↦ cl (R.term i)), combine, map_sum]
  apply sum_filter_of_ne
  intro i hi he
  refine ⟨h i hi, ?_⟩
  rintro ⟨j, hj, rfl⟩
  exact he (by rw [← R.boundary hj, cl_d])

theorem top_zero (h : W f (n + 2) (d a)) (ha : Pure n a) : d a = 0 :=
  h.high_zero ha.d (Nat.lt_succ_self _)

theorem no_source (hs : R.Level n p s)
    (h : ∀ i ∈ s, R.source i → n + 2 ≤ R.wt (R.dest i)) :
    ∀ i ∈ s, ¬R.source i := by
  intro i hi he
  have h' := (h i hi he).trans (R.le _)
  rw [R.degree he, (hs i hi).1] at h'
  omega

theorem permanent_span_aux (h : R.Ready n (n + 2)) {a : Co E} {p : ℕ}
    (ha : Pure n a) (hw : W f p a) (hd : d a = 0) :
    ∃ s, R.permanent.At n s ∧ R.permanent.total s = cl a := by
  classical
  by_cases hp : p ≤ n
  · obtain ⟨u, hu, hu', hsrc, t, _, hv, hv'⟩ := R.peel_high h hp (Nat.add_le_add_right hp _)
      ha hw (by rw [hd]; exact W.zero _ _)
    have hu₀ := R.no_source hu hsrc
    have hz := top_zero hu' (R.pure_combine fun i hi ↦ (hu i hi).1)
    obtain ⟨v, hpv, hev⟩ := permanent_span_aux h hv hv'
      (by rw [map_add, map_add, d_d, hz, hd, zero_add, zero_add])
    refine ⟨_, R.permanent.at_add hpv (R.permanent_at fun i hi ↦ (hu i hi).1), ?_⟩
    rw [Family.total_add, hev, R.permanent_sum hu₀, map_add, map_add, cl_d, add_zero, cancel_right]
  · refine ⟨∅, by simp [Family.At], ?_⟩
    rw [hw.high_zero ha (not_le.mp hp), map_zero, Family.total_empty]
termination_by n + 1 - p
decreasing_by omega

theorem permanent_spans (h : R.Ready n (n + 2)) : R.permanent.Spans n := by
  intro x hx
  obtain ⟨s, hs, he⟩ := R.permanent_span_aux h hx (W.base f _) x.d_val
  exact ⟨s, hs, he.trans x.cl_val_eq⟩

theorem reached_of_exact (h : ∀ m, R.Ready m (m + 2)) (h₀ : R.Independent 0 0)
    (hs : ∀ i ∈ s, R.deg i = n) (he : cl (R.combine s) = 0)
    (hd : d (R.combine s) = 0) : ∀ i ∈ s, R.Reached 0 i := by
  obtain ⟨u, hu⟩ := (cl_eq_zero_iff hd).mp he
  have hp := R.pure_combine hs
  have hb : R.Below n (n + 1) s := by
    intro i hi
    exact ⟨hs i hi, Nat.lt_succ_of_le ((R.le i).trans (hs i hi).le)⟩
  cases n with
  | zero =>
    intro i hi
    have hz : R.combine s = 0 := by rw [← hp.part_eq, hu, part_zero_d]
    have he := h₀ (s := s) (fun j hj ↦ ⟨hs j hj, Nat.eq_zero_of_le_zero
      ((R.le _).trans (hs j hj).le)⟩) (EqF.of_eq hz)
    rw [he] at hi
    exact False.elim (notMem_empty _ hi)
  | succ n =>
    have hv : d (part n u) = R.combine s := by rw [← part_d, ← hu, hp.part_eq]
    exact R.reached (h n) (pure_part _ _) (W.base _ _) hb
      (by rw [hv, twice_zero]; exact W.zero _ _)

theorem permanent_independent (h : ∀ m, R.Ready m (m + 2)) (h₀ : R.Independent 0 0) :
    R.permanent.Independent n := by
  intro s hs he
  let t := s.map (Function.Embedding.subtype _)
  have hd : ∀ i ∈ t, R.deg i = n := by
    intro i hi
    obtain ⟨x, hx, rfl⟩ := mem_map.mp hi
    exact hs x hx
  have hc : d (R.combine t) = 0 := by
    rw [combine, map_sum]
    refine sum_eq_zero fun i hi ↦ ?_
    obtain ⟨x, _, rfl⟩ := mem_map.mp hi
    exact R.cycle x.property.1
  have hz : cl (R.combine t) = 0 := by
    rw [combine, map_sum, sum_map]
    exact he
  refine eq_empty_iff_forall_notMem.mpr fun i hi ↦ ?_
  obtain ⟨j, hj, hj', _⟩ := R.reached_of_exact h h₀ hd hz hc i.val (mem_map.mpr ⟨i, hi, rfl⟩)
  exact i.property.2 ⟨j, hj, hj'⟩

/-- Filtered cohomology theorem for paired representatives. -/
theorem permanent_basis (h : ∀ m, R.Ready m (m + 2)) (h₀ : R.Independent 0 0) :
    R.permanent.Basis :=
  ⟨fun n ↦ R.permanent_spans (h n), fun _ ↦ R.permanent_independent h h₀⟩

end Resolution

end TopologyByExample.CellLike
