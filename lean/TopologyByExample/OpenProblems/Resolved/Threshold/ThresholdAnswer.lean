/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Threshold.ThresholdLower

/-!
# The finite-power threshold for the point game under diamond

At the power with one coordinate per colour, ONE plays diagonal tuples
of ordinals, omitting earlier responses. The resulting sequence lies below
a countable stage where the finitely many colours jointly obstruct convergence.

For two colours, compare Example 1 of J. Gerlits and Zs. Nagy, Products of convergence
properties, Comment. Math. Univ. Carolin. 23 (1982), 747–756.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Threshold

open OrdinalCombinatorics Opit2Ch01To17 Order

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {q : ℕ}

open Point

variable [NeZero q] (c : Ω → Ω → Fin q)

/-- Use the same ordinal in all summands. -/
def diagonal (x : Ω) (i : Fin q) : Point c := low i x

theorem diagonal_injective : Injective (diagonal c) :=
  fun _ _ h ↦ (low.inj (congrFun h 0)).2

theorem cluster_fresh {m : ℕ} (v : Fin m → Fin q → Point c) :
    range (diagonal c) \ range v ∈ pointClusterFamilies (tip : Fin q → Point c) := by
  constructor
  · refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨F, hf⟩ := pi_contains hu
    have hv := (finite_range v).preimage (diagonal_injective c).injOn
    obtain ⟨x, hx⟩ := OrdinalCombinatorics.exists_bound_of_countable
      (F.finite_toSet.union hv).countable
    refine ⟨diagonal c x, hf _ (fun i ↦ ?_), mem_range_self x, ?_⟩
    · refine ⟨rfl, fun b hb ↦ ?_⟩
      have hl : b < x := hx (Or.inl hb)
      exact ⟨hl.ne', fun h ↦ (hl.not_ge h.le).elim⟩
    · exact fun h ↦ lt_irrefl x (hx (Or.inr h))
  · rintro ⟨⟨x, hx⟩, _⟩
    have h : (low 0 x : Point c) = tip 0 := congrFun hx 0
    contradiction

theorem win : OneWinsG1 (pointClusterFamilies (tip : Fin q → Point c))
    (pointConvergeFamilies (tip : Fin q → Point c)) := by
  refine ⟨fun _ v ↦ range (diagonal c) \ range v, fun _ v ↦ cluster_fresh c v, ?_⟩
  intro t ht hconv
  have hne (m n : ℕ) (hmn : m < n) : t m ≠ t n :=
    fun h ↦ (ht n).2 ⟨⟨m, hmn⟩, h⟩
  have hi : Injective t := by
    intro m n he
    rcases lt_trichotomy m n with h | h | h
    · exact (hne _ _ h he).elim
    · exact h
    · exact (hne _ _ h he.symm).elim
  choose e he using fun n ↦ (ht n).1
  obtain ⟨a, ha⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range e)
  let U (i : Fin q) := {p : Fin q → Point c | p i ∈ around (tip i) {a}}
  have hf (i : Fin q) : (range t \ U i).Finite :=
    hconv _ ((around_open (tip i) {a}).preimage (continuous_apply i)) rfl
  apply infinite_range_of_injective hi
  refine (finite_iUnion hf).subset ?_
  rintro _ ⟨n, rfl⟩
  let i := c a (e n)
  refine mem_iUnion.mpr ⟨i, mem_range_self n, fun h ↦ ?_⟩
  rw [← he n] at h
  have h' : (low i (e n) : Point c) ∈ around (tip i) {a} := h
  exact (h'.2 a (Finset.mem_singleton_self _)).2 (ha (mem_range_self n)) rfl

/-- TBE-OP-2160 holds under diamond. -/
theorem of_diamond (hd : OrdinalCombinatorics.Diamond) : GruenhageFinitePowerGameThresholdZfc := by
  intro n _
  obtain ⟨c, hc⟩ := exists_escape (q := n+1) hd.some
  exact ⟨Point c, inferInstance, inferInstance, inferInstance, not_one (Nat.lt_succ_self _) hc,
    tip, win c⟩

end TopologyByExample.OpenProblems.Resolved.Threshold
