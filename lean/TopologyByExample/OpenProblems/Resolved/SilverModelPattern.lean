/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelBlocks

/-!
# Realizing shifts inside the gaps

Order free places by their initial count. Assign one to the first places
needed for the shift and leave the next place free, as in the argument of
Chodounský and Guzmán, *There are no P-points in Silver extensions*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

open Forcing.PartitionTight Forcing.PointKept Forcing.MeasuredModel Forcing.PartitionForcing

variable {𝒩 : Set (Set ℕ)} {W X r : Set ℕ} {g : ZFSet.{u}} {a c t : ℕ → ℕ}

/-- A place in the given gap precedes the spare position, or is that position itself. -/
def mark (W : Set ℕ) (a c t : ℕ → ℕ) (E : ℕ × ℕ → Prop) (k : ℕ) : Prop :=
  ∃ n, a n ≤ k ∧ k < c n ∧ E (tally W k + t n, tally W (a n) + t (n + 1))

/-- Places to receive ones, among the free places. -/
def ones (W : Set ℕ) (a c t : ℕ → ℕ) := mark W a c t (fun p ↦ p.1 < p.2)

/-- Places that will remain free, among the free places. -/
def spare (W : Set ℕ) (a c t : ℕ → ℕ) := mark W a c t (fun p ↦ p.1 = p.2)

/-- The selection of places uses only arithmetic parameters. -/
theorem ar_mark (h : ArithClosed 𝒩) (hw : Ar 𝒩 (· ∈ W)) (hb : Blocks 𝒩 W g a c)
    (ht : Graph 𝒩 t) {E : ℕ × ℕ → Prop} (he : Ar 𝒩 E) :
    Ar 𝒩 (mark W a c t E) := by
  have hl := hb.left
  have hr := hb.right
  have hg := graph_tally h hw
  unfold Graph at hl hr ht hg
  have aux : Ar 𝒩 fun p : ℕ × ℕ ↦ ∃ b d u v x y : ℕ,
      At a (p.1, b) ∧ At c (p.1, d) ∧ b ≤ p.2 ∧ p.2 < d ∧
      At t (p.1, u) ∧ At t (p.1 + 1, v) ∧ At (tally W) (p.2, x) ∧
      At (tally W) (b, y) ∧ E (x + u, y + v) := by arith h [hl, hr, ht, hg, he]
  have haux : Ar 𝒩 fun p : ℕ × ℕ ↦ a p.1 ≤ p.2 ∧ p.2 < c p.1 ∧
      E (tally W p.2 + t p.1, tally W (a p.1) + t (p.1 + 1)) :=
    aux.of_iff fun p ↦ by simp [At]
  exact Ar.ex h (P := fun k n ↦ a n ≤ k ∧ k < c n ∧
    E (tally W k + t n, tally W (a n) + t (n + 1))) (haux.comp h (f := fun p : ℕ × ℕ ↦
      (p.2, p.1)) (by arith h))

/-- Each gap is uniquely determined by any one of its places. -/
theorem Blocks.mark_iff (hb : Blocks 𝒩 W g a c) {n k : ℕ} (ha : a n ≤ k) (hc : k < c n)
    {E : ℕ × ℕ → Prop} : mark W a c t E k ↔
    E (tally W k + t n, tally W (a n) + t (n + 1)) := by
  refine ⟨?_, fun h ↦ ⟨n, ha, hc, h⟩⟩
  rintro ⟨j, h₁, h₂, hj⟩
  have h₃ := hb.mono.lt_iff_lt.mp (ha.trans_lt (h₂.trans (hb.next j)))
  have h₄ := hb.mono.lt_iff_lt.mp (h₁.trans_lt (hc.trans (hb.next n)))
  rwa [show j = n by omega] at hj

/-- There are unboundedly many spare free places. -/
theorem spares (hb : Blocks 𝒩 W g a c)
    (ht : ∀ n, t n ≤ t (n + 1) ∧ t (n + 1) ≤ t n + modulus n) (m : ℕ) :
    ∃ k > m, k ∈ W ∧ spare W a c t k := by
  let n := m + 1
  have hmn : m < a n := hb.mono.id_le n
  have h₁ := ht n
  have h₂ := hb.room n
  have key (i : ℕ) (hi : a n ≤ i) (hi' : tally W (a n) + t (n + 1) < tally W i + t n) :
      ∃ k, a n ≤ k ∧ k < i ∧ k ∈ W ∧ tally W k + t n = tally W (a n) + t (n + 1) := by
    induction i, hi using Nat.le_induction with
    | base => omega
    | succ i hi ih =>
      by_cases h : tally W (a n) + t (n + 1) < tally W i + t n
      · obtain ⟨k, hk, hk', hw, he⟩ := ih h
        exact ⟨k, hk, by omega, hw, he⟩
      rw [tally_step] at hi'
      split at hi'
      · exact ⟨i, hi, by omega, by assumption, by omega⟩
      omega
  obtain ⟨k, hl, hr, hw, he⟩ := key (c n) (hb.lt n).le (by omega)
  exact ⟨k, hmn.trans_le hl, hw, n, hl, hr, he⟩

/-- A completion of the assignments to the row with ones X and free places W. -/
structure Follows (W X r : Set ℕ) (a c t : ℕ → ℕ) : Prop where
  /-- Existing assignments are unchanged. -/
  fixed : ∀ k, k ∉ W → (k ∈ r ↔ k ∈ X)
  /-- Assignments in W are new. -/
  disjoint : ∀ k, k ∈ W → k ∉ X
  /-- Among previously unassigned bits only the spares remain unconstrained. -/
  fill : ∀ k, k ∈ W → ¬ spare W a c t k → (k ∈ r ↔ ones W a c t k)

/-- Outside the gaps every formerly free place receives zero. -/
theorem Follows.outside (hf : Follows W X r a c t) {k : ℕ}
    (h : ∀ n, a n ≤ k → c n ≤ k) : k ∈ r ↔ k ∈ X := by
  by_cases hw : k ∈ W
  · have hno {E : ℕ × ℕ → Prop} : ¬ mark W a c t E k := fun ⟨n, ha, hc, _⟩ ↦
      hc.not_ge (h n ha)
    exact iff_of_false (fun hr ↦ hno ((hf.fill k hw hno).mp hr)) (hf.disjoint k hw)
  exact hf.fixed k hw

end TopologyByExample.OpenProblems.Resolved.Silver
