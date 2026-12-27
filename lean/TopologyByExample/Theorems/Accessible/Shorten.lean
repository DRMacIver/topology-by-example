/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Accessible.Trace
import Mathlib.Data.Finset.Max

/-!
# Shortening a walk without changing its trace

A walk of bounded range can be stopped at its last first visit. One
can also delete any closed excursion to labels already seen at its
start. Both operations preserve every prefix range.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

variable {p : ℕ → ℤ} {i j n d : ℕ}

/-- A path padded constantly beyond its last vertex. -/
def Stops (p : ℕ → ℤ) (n : ℕ) : Prop := ∀ i, n ≤ i → p i = p n

theorem Stops.seen (h : Stops p n) (hi : n ≤ i) :
    Accessible.seen p i = Accessible.seen p n := by
  refine Subset.antisymm ?_ (seen_mono _ hi)
  rintro _ ⟨j, _, rfl⟩
  rcases le_total j n with hj | hj
  · exact mem_seen hj
  rw [h j hj]
  exact seen_self _ _

theorem Stops.no_fresh (h : Stops p n) (hi : n < i) : ¬ Fresh p i :=
  fun hf ↦ hf n hi (h _ hi.le).symm

private def stop (p : ℕ → ℤ) (n i : ℕ) := p (min i n)

theorem shorten_tail (hp : Leg p) (h : ∀ i, p i ∈ seen p n) :
    ∃ q, Leg q ∧ trace q = trace p ∧ Stops q n := by
  refine ⟨stop p n, ⟨by simp [stop, hp.zero], fun _ ↦ hp.close (by omega) (by omega)⟩,
    ?_, fun i hi ↦ by simp [stop, hi]⟩
  have he (i) : seen (stop p n) i = seen p i := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨j, hj, rfl⟩
      exact mem_seen ((min_le_left _ n).trans (mem_Iic.mp hj))
    rintro _ ⟨j, hj, rfl⟩
    have hj' := mem_Iic.mp hj
    rcases le_total j n with h' | h'
    · exact seen_iff.mpr ⟨j, hj', by simp [stop, h']⟩
    obtain ⟨k, hk, he⟩ := seen_iff.mp (h j)
    exact seen_iff.mpr ⟨k, by omega, by simp [stop, hk, he]⟩
  exact congrArg range (funext he)

theorem bounded_stop (hp : Leg p) {N : ℕ} (h : ∀ i, (p i).natAbs ≤ N) :
    ∃ n q, Leg q ∧ trace q = trace p ∧ Stops q n := by
  have hs := fresh_finite p N h
  have hne : hs.toFinset.Nonempty := ⟨0, hs.mem_toFinset.mpr (fresh_zero p)⟩
  refine ⟨hs.toFinset.max' hne, shorten_tail hp (fun i ↦ ?_)⟩
  obtain ⟨k, _, he, hf⟩ := first_visit (seen_self p i)
  exact seen_iff.mpr ⟨k, Finset.le_max' _ _ (hs.mem_toFinset.mpr hf), he⟩

private def skip (p : ℕ → ℤ) (i d n : ℕ) := if n ≤ i then p n else p (n + d)

private theorem skip_leg (hp : Leg p) (h : p (i + d) = p i) : Leg (skip p i d) := by
  refine ⟨by simp [skip, hp.zero], fun j ↦ ?_⟩
  unfold skip
  split_ifs with hj hk hk
  · exact hp.step j
  · omega
  · have hji : j = i := by omega
    subst j
    rw [← h, show i + 1 + d = i + d + 1 by omega]
    exact hp.step _
  exact hp.close (by omega) (by omega)

private theorem skip_seen (hh : ∀ k ≤ i + d, p k ∈ seen p i) (j : ℕ) :
    seen (skip p i d) j = seen p (if j ≤ i then j else j + d) := by
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨k, hk, rfl⟩
    replace hk := mem_Iic.mp hk
    unfold skip
    split_ifs <;> apply mem_seen <;> omega
  rintro _ ⟨k, hk, rfl⟩
  replace hk := mem_Iic.mp hk
  by_cases hki : k ≤ i
  · exact seen_iff.mpr ⟨k, by split at hk <;> omega, by simp [skip, hki]⟩
  have hji : i < j := by split at hk <;> omega
  by_cases hkd : k ≤ i + d
  · obtain ⟨l, hl, he⟩ := seen_iff.mp (hh _ hkd)
    exact seen_iff.mpr ⟨l, by omega, by simp [skip, hl, he]⟩
  exact seen_iff.mpr ⟨k - d, by split at hk <;> omega, by
    simp [skip, show ¬ k - d ≤ i by omega, Nat.sub_add_cancel (by omega : d ≤ k)]⟩

/-- Delete a loop consisting of labels already seen, retaining the same trace. -/
theorem delete_loop (hp : Leg p) (hn : Stops p n) (hi : i + d ≤ n)
    (he : p (i + d) = p i) (hh : ∀ k ≤ i + d, p k ∈ seen p i) :
    ∃ q, Leg q ∧ trace q = trace p ∧ Stops q (n - d) := by
  refine ⟨skip p i d, skip_leg hp he, trace_eq_iff.mpr ⟨?_, ?_⟩, ?_⟩
  · exact fun j ↦ ⟨_, (skip_seen hh j).symm⟩
  · intro j
    rcases le_or_gt j i with hj | hj
    · exact ⟨j, by rw [skip_seen hh, ite_eq_left hj]⟩
    rcases le_or_gt j (i + d) with hk | hk
    · refine ⟨i, ?_⟩
      rw [skip_seen hh, ite_eq_left le_rfl]
      refine Subset.antisymm (seen_mono _ hj.le) ?_
      rintro _ ⟨k, h, rfl⟩
      exact hh _ ((mem_Iic.mp h).trans hk)
    exact ⟨j - d, by
      rw [skip_seen hh, ite_eq_right (by omega), Nat.sub_add_cancel (by omega : d ≤ j)]⟩
  · have ht (j) (hj : n - d ≤ j) : skip p i d j = p n := by
      unfold skip
      split
      · have hji : j = i := by omega
        rw [hji, ← he, hn _ (by omega)]
      exact hn _ (by omega)
    exact fun j hj ↦ (ht _ hj).trans (ht _ le_rfl).symm

end TopologyByExample.Accessible
