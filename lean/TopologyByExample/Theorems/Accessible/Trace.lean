/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Accessible.Walk

/-!
# Traces and first visits

A trace records the increasing sequence of ranges visited by a leg,
forgetting repetitions. Postcomposition preserves equality of traces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

variable {p q : ℕ → ℤ} {u v : ℤ → ℤ} {i j : ℕ} {x : ℤ}

theorem seen_iff : x ∈ seen p i ↔ ∃ j ≤ i, p j = x := Iff.rfl

theorem seen_self (p : ℕ → ℤ) (i : ℕ) : p i ∈ seen p i := mem_seen le_rfl

theorem Leg.zero_seen (h : Leg p) (i : ℕ) : 0 ∈ seen p i :=
  seen_iff.mpr ⟨0, Nat.zero_le _, h.zero⟩

theorem seen_comp (u : ℤ → ℤ) (p : ℕ → ℤ) (i : ℕ) :
    seen (u ∘ p) i = u '' seen p i := (image_image u p (Iic i)).symm

/-- The successive ranges of a leg, ignoring repetitions. -/
def trace (p : ℕ → ℤ) := range (seen p)

theorem seen_mem_trace (p : ℕ → ℤ) (i : ℕ) : seen p i ∈ trace p := mem_range_self i

theorem trace_eq_iff : trace p = trace q ↔
    (∀ i, ∃ j, seen q j = seen p i) ∧ (∀ j, ∃ i, seen p i = seen q j) :=
  Set.Subset.antisymm_iff.trans (by simp only [trace, range_subset_iff, mem_range])

theorem trace_comp (u : ℤ → ℤ) (p : ℕ → ℤ) :
    trace (u ∘ p) = (u '' ·) '' trace p := by
  simp only [trace, funext (seen_comp u p), ← range_comp]
  rfl

theorem trace_union {s t : Set ℤ} (hs : s ∈ trace p) (ht : t ∈ trace p) :
    s ∪ t ∈ trace p := by
  obtain ⟨i, rfl⟩ := hs
  obtain ⟨j, rfl⟩ := ht
  rcases le_total i j with h | h
  · rw [union_eq_self_of_subset_left (seen_mono p h)]
    exact seen_mem_trace _ _
  · rw [union_eq_self_of_subset_right (seen_mono p h)]
    exact seen_mem_trace _ _

/-- Equality of both oriented traces. -/
def Parallel (u v : ℤ → ℤ) : Prop :=
  trace (left u) = trace (left v) ∧ trace (right u) = trace (right v)

theorem Parallel.comp (h : Parallel u v) (w : ℤ → ℤ) : Parallel (w ∘ u) (w ∘ v) :=
  ⟨by change trace (w ∘ left u) = trace (w ∘ left v); rw [trace_comp, trace_comp, h.1],
    by change trace (w ∘ right u) = trace (w ∘ right v); rw [trace_comp, trace_comp, h.2]⟩

/-- The current value has not occurred earlier. -/
def Fresh (p : ℕ → ℤ) (j : ℕ) := ∀ i < j, p i ≠ p j

theorem fresh_zero (p : ℕ → ℤ) : Fresh p 0 := fun _ h ↦ False.elim (Nat.not_lt_zero _ h)

theorem Fresh.le_of_seen (hf : Fresh p j) (hx : p j ∈ seen p i) : j ≤ i := by
  obtain ⟨k, hk, he⟩ := seen_iff.mp hx
  exact (le_of_not_gt (fun h ↦ hf _ h he)).trans hk

theorem Fresh.not_seen (hf : Fresh p j) (h : i < j) : p j ∉ seen p i :=
  fun hx ↦ h.not_ge (hf.le_of_seen hx)

theorem first_visit (h : x ∈ seen p i) : ∃ j ≤ i, p j = x ∧ Fresh p j := by
  obtain ⟨k, hk, he⟩ := seen_iff.mp h
  have h' : ∃ n, p n = x := ⟨k, he⟩
  refine ⟨Nat.find h', (Nat.find_min' h' he).trans hk, Nat.find_spec h', fun n hn hne ↦ ?_⟩
  exact Nat.find_min h' hn (hne.trans (Nat.find_spec h'))

theorem Leg.fresh_pos (hp : Leg p) (hf : Fresh p j) (h : 0 < p j) (hi : i < j) :
    p i < p j := by
  by_contra! he
  exact hf.not_seen hi (hp.between (by omega) (by omega))

theorem Leg.fresh_neg (hp : Leg p) (hf : Fresh p j) (h : p j < 0) (hi : i < j) :
    p j < p i := by
  by_contra! he
  exact hf.not_seen hi (hp.between (by omega) (by omega))

theorem Leg.fresh_ne (hp : Leg p) (hf : Fresh p j) (h : 0 < j) : p j ≠ 0 :=
  fun he ↦ hf 0 h (hp.zero.trans he.symm)

/-- If a leg never sees more than `N` in magnitude then it has only
finitely many fresh visits. -/
theorem fresh_finite (p : ℕ → ℤ) (N : ℕ) (h : ∀ i, (p i).natAbs ≤ N) :
    {i | Fresh p i}.Finite := by
  have hi : InjOn p {i | Fresh p i} := by
    intro i hf j hg he
    exact le_antisymm ((show Fresh p i from hf).le_of_seen (he ▸ seen_self p _))
      ((show Fresh p j from hg).le_of_seen (he ▸ seen_self p _))
  refine Set.Finite.of_finite_image ((Set.finite_Icc (-(N : ℤ)) N).subset ?_) hi
  rintro _ ⟨i, _, rfl⟩
  have := h i
  exact ⟨by omega, by omega⟩

end TopologyByExample.Accessible
