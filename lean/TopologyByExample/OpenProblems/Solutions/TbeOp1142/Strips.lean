/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1142.Plane
public import Mathlib.Topology.Order.IsLUB

/-!
# Matching convergent sequences with vertical strips

Partition the real line at each term of a strictly increasing convergent sequence and its
limit. Matching corresponding strips gives an area-preserving bijection of the plane.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

private def label (u : ℕ → ℝ) (x : ℝ) : Option ℕ := by
  classical
  exact if h : ∃ n, x < u n then some (Nat.find h) else none

private theorem label_some {u : ℕ → ℝ} {x : ℝ} {n : ℕ} :
    label u x = some n ↔ x < u n ∧ ∀ m < n, u m ≤ x := by
  classical
  unfold label
  split_ifs with h
  · simp [Nat.find_eq_iff]
  · simp only [false_iff, not_and]
    exact fun hx ↦ (h ⟨n, hx⟩).elim

private theorem label_none {u : ℕ → ℝ} {a x : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) : label u x = none ↔ a ≤ x := by
  classical
  have hle n : u n ≤ a := ge_of_tendsto ha ((eventually_ge_atTop n).mono fun _ h ↦ hu.monotone h)
  unfold label
  split_ifs with h
  · obtain ⟨n, hn⟩ := h
    simp [(hn.trans_le (hle n)).not_ge]
  · simp only [true_iff]
    exact le_of_tendsto' ha fun n ↦ le_of_not_gt fun hn ↦ h ⟨n, hn⟩

private theorem label_succ {u : ℕ → ℝ} (hu : StrictMono u) (x : ℝ) (n : ℕ) :
    label u x = some (n + 1) ↔ u n ≤ x ∧ x < u (n + 1) := by
  rw [label_some]
  exact ⟨fun h ↦ ⟨h.2 _ n.lt_succ_self, h.1⟩,
    fun h ↦ ⟨h.2, fun m hm ↦ (hu.monotone (Nat.le_of_lt_succ hm)).trans h.1⟩⟩

private theorem label_cut {u : ℕ → ℝ} (hu : StrictMono u) (x : ℝ) (n : ℕ) :
    x < u n ↔ ∃ k ≤ n, label u x = some k := by
  classical
  constructor
  · intro hx
    have he : ∃ k, x < u k := ⟨n, hx⟩
    exact ⟨Nat.find he, Nat.find_min' he hx, by simp [label, he]⟩
  · rintro ⟨k, hk, hh⟩
    exact (label_some.mp hh).1.trans_le (hu.monotone hk)

private theorem measurable_labels {u : ℕ → ℝ} {a : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) (k : Option ℕ) :
    MeasurableSet ((fun p : Plane ↦ label u p.1) ⁻¹' {k}) := by
  cases k with
  | none =>
    simpa only [preimage, mem_singleton_iff, label_none hu ha] using
      (measurableSet_le (measurable_const (a := a)) measurable_fst)
  | some n =>
    cases n with
    | zero =>
      simpa [preimage, label_some] using
        (measurableSet_lt (show Measurable (Prod.fst : Plane → ℝ) from measurable_fst)
          (measurable_const (a := u 0)))
    | succ n =>
      simpa only [preimage, mem_singleton_iff, label_succ hu, inter_def, mem_ofPred_eq] using
        ((measurableSet_le (measurable_const (a := u n)) measurable_fst).inter
          (measurableSet_lt measurable_fst (measurable_const (a := u (n + 1)))))

/-- Match the cutoff half-planes at all sequence terms and at their limits, keeping the
horizontal coordinate independent of the vertical coordinate and commuting with vertical
reflection. -/
theorem exists_match_strips {u v : ℕ → ℝ} {a b : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) (hv : StrictMono v) (hb : Tendsto v atTop (𝓝 b)) :
    ∃ M : Motion,
      (∀ p : Plane, M.e (p.1, -p.2) = ((M.e p).1, -(M.e p).2)) ∧
      (∀ (p : Plane) n, p.1 < u n ↔ (M.e p).1 < v n) ∧
      (∀ p : Plane, p.1 < a ↔ (M.e p).1 < b) := by
  let c n := (v (n + 1) - v n) / (u (n + 1) - u n)
  have hc n : 0 < c n := div_pos (sub_pos.mpr (hv n.lt_succ_self))
    (sub_pos.mpr (hu n.lt_succ_self))
  let f : Option ℕ → Motion
    | none => stretch 1 (b - a) zero_lt_one
    | some 0 => stretch 1 (v 0 - u 0) zero_lt_one
    | some (n + 1) => stretch (c n) (v n - c n * u n) (hc n)
  have hm k (p : Plane) : label u p.1 = k ↔ label v ((f k).e p).1 = k := by
    cases k with
    | none =>
      rw [label_none hu ha, label_none hv hb]
      change a ≤ p.1 ↔ b ≤ 1 * p.1 + (b - a)
      constructor <;> intro h <;> linarith
    | some n =>
      cases n with
      | zero =>
        simp only [label_some, Nat.not_lt_zero, IsEmpty.forall_iff, implies_true, and_true]
        change p.1 < u 0 ↔ 1 * p.1 + (v 0 - u 0) < v 0
        constructor <;> intro h <;> linarith
      | succ n =>
        rw [label_succ hu, label_succ hv]
        change _ ↔ v n ≤ c n * p.1 + (v n - c n * u n) ∧
          c n * p.1 + (v n - c n * u n) < v (n + 1)
        have ht : c n * (u (n + 1) - u n) = v (n + 1) - v n :=
          div_mul_cancel₀ _ (sub_ne_zero.mpr (hu n.lt_succ_self).ne')
        rw [mul_sub] at ht
        constructor
        · rintro ⟨hl, hr⟩
          constructor
          · linarith [mul_le_mul_of_nonneg_left hl (hc n).le]
          · linarith [mul_lt_mul_of_pos_left hr (hc n)]
        · rintro ⟨hl, hr⟩
          exact ⟨le_of_mul_le_mul_left (by linarith : c n * u n ≤ c n * p.1) (hc n),
            lt_of_mul_lt_mul_left (by linarith : c n * p.1 < c n * u (n + 1)) (hc n).le⟩
  let M := paste _ _ (measurable_labels hu ha) (measurable_labels hv hb) f hm
  have he p : label u p.1 = label v (M.e p).1 := ((hm _ p).mp rfl).symm
  refine ⟨M, ?_, ?_, ?_⟩
  · intro p
    change (f (label u p.1)).e (p.1, -p.2) =
      (((f (label u p.1)).e p).1, -((f (label u p.1)).e p).2)
    cases label u p.1 with
    | none => simp [f, stretch]
    | some n => cases n <;> simp [f, stretch]
  · intro p n
    rw [label_cut hu, label_cut hv, he]
  · intro p
    rw [lt_iff_not_ge, lt_iff_not_ge, ← label_none hu ha, ← label_none hv hb, he]

end TopologyByExample.OpenProblems.Solutions.TbeOp1142
