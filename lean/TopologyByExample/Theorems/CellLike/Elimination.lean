/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Cutoff

/-!
# Elimination in a finite filtration

The second-page spanning property replaces a primitive by one of
filtration one higher at the cost of a sum of targets. Iterating proves
that any term appearing in the original differential below the cutoff
is itself such a target.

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
  {s : Finset I} {n p N : ℕ} {a : Co E}

/-- Second-page hypotheses needed for eliminating a primitive of degree n. -/
structure Ready (n N : ℕ) : Prop where
  complete : ∀ p ≤ n, p + 2 ≤ N → R.Complete n p
  independent : ∀ p < N, R.Independent (n + 1) p

/-- Remove the leading term of a cochain by second-page spanning. -/
theorem peel (hc : R.Complete n p) (ha : Pure n a) (hw : W f p a)
    (hd : W f (p + 2) (d a)) :
    ∃ s, R.Level n p s ∧ ∃ t, W f (p - 1) t ∧
      Pure n (a + R.combine s + d t) ∧ W f (p + 1) (a + R.combine s + d t) := by
  obtain ⟨u, hu, he⟩ := hc ha hw hd
  have h := R.pure_combine fun i hi ↦ (hu i hi).1
  obtain ⟨t, ht, hdt, hv⟩ := pure_correction ha h he
  exact ⟨u, hu, t, ht, (ha.add h).add hdt, hv⟩

theorem reached {p : ℕ} {a : Co E} {s : Finset I} (h : R.Ready n N) (ha : Pure n a) (hw : W f p a)
    (hs : R.Below (n + 1) N s) (he : W f N (d a + R.combine s)) :
    ∀ i ∈ s, R.Reached p i := by
  classical
  intro i hi
  have hiN := (hs _ hi).2
  by_cases hpn : p ≤ n
  · have hb := R.force h.independent hs hw he
    have hpN : p + 2 ≤ N := le_trans (hb i hi) hiN.le
    have hd : W f (p + 2) (d a) := by
      have h' := (he.mono hpN).add (R.weight_combine hb)
      rwa [cancel_right] at h'
    obtain ⟨u, hu, t, _, hv, hv'⟩ := R.peel (h.complete p hpn hpN) ha hw hd
    obtain ⟨r, hr, hr', hrm⟩ := R.low_targets hu N
    by_cases hir : i ∈ r
    · obtain ⟨⟨j, hj, hsrc, hdest⟩, _⟩ := (hrm i).mp hir
      exact ⟨j, hsrc, hdest, (hu _ hj).2.ge⟩
    · have e : W f N (d (a + R.combine u + d t) + R.combine (s ∆ r)) := by
        rw [map_add, map_add, d_d, add_zero, combine_add, add_add_add_comm]
        exact he.add hr
      obtain ⟨j, hj, hj', hj''⟩ := reached h hv hv' (R.below_add hs hr') e i
        (mem_symmDiff.mpr (.inl ⟨hi, hir⟩))
      exact ⟨j, hj, hj', Nat.le_of_succ_le hj''⟩
  · have hw' : W f N a := (hw.high_zero ha (not_le.mp hpn)).symm ▸ W.zero _ _
    have := R.force h.independent hs hw' he i hi
    omega
termination_by N - p
decreasing_by omega

/-- The correction of an element whose differential starts at N does
not introduce a target below N. -/
theorem peel_high (h : R.Ready n N) (hpn : p ≤ n) (hpN : p + 2 ≤ N)
    (ha : Pure n a) (hw : W f p a) (hd : W f N (d a)) :
    ∃ s, R.Level n p s ∧ W f N (d (R.combine s)) ∧
      (∀ i ∈ s, R.source i → N ≤ R.wt (R.dest i)) ∧
      ∃ t, W f (p - 1) t ∧
        Pure n (a + R.combine s + d t) ∧ W f (p + 1) (a + R.combine s + d t) := by
  obtain ⟨u, hu, t, ht, hv, hv'⟩ := R.peel (h.complete p hpn hpN) ha hw (hd.mono hpN)
  obtain ⟨r, hr, hr', hrm⟩ := R.low_targets hu N
  have e : W f N (d (a + R.combine u + d t) + R.combine r) := by
    rw [map_add, map_add, d_d, add_zero, add_assoc]
    exact hd.add hr
  have hz : r = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun i hi ↦ ?_
    obtain ⟨j, hj, hsrc, hdest⟩ := ((hrm i).mp hi).1
    obtain ⟨k, hk, hk', hl⟩ := R.reached h hv hv' hr' e i hi
    have he := R.inj hsrc hk (hdest.trans hk'.symm)
    rw [← he, (hu j hj).2] at hl
    omega
  rw [hz, combine_empty, add_zero] at hr
  refine ⟨u, hu, hr, ?_, t, ht, hv, hv'⟩
  intro j hj hsrc
  by_contra! he
  have := (hrm (R.dest j)).mpr ⟨⟨j, hj, hsrc, rfl⟩, he⟩
  rw [hz] at this
  exact notMem_empty _ this

end Resolution

end TopologyByExample.CellLike
