/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Split
public import TopologyByExample.Spaces.TodorcevicPairs.Crossing

/-!
# Alternating simultaneous jumps

Prolong two splits in turn. Every pair of their coordinates acquires exactly one more
upward crossing. Iteration gives prescribed common increments of all the counts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Order Filter
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs.Scale.Split

local notation "Γ" => BoundingIndex

variable {I : Type} {x : Array I} {s t : Set Γ} (p : Split s x) (q : Split t x)

/-- The last fixed index in the indicated coordinate. -/
def last (i : I) : ℕ := p.len i - 1

theorem last_succ (i : I) : p.last i + 1 = p.len i := Nat.sub_add_cancel (p.pos i)

theorem last_lt (i : I) : p.last i < p.len i := Nat.sub_lt (p.pos i) Nat.one_pos

theorem mono_val (i : I) : Monotone (p.val i) := (increasing _).monotone

/-- The counts through the last right entries of both rows. -/
def offsets (i j : I) : ℕ := crossings (p.val i) (q.val j) (q.last j)

/-- Right prefixes go beyond the threshold and are shorter than all left prefixes. -/
def Fits (N : ℕ) : Prop :=
  (∀ j, N ≤ q.last j) ∧ ∀ i j, q.last j < p.last i

variable [Finite I]

/-- Start with one split above the threshold and another strictly beyond it. -/
theorem start (hs : IsCofinal s) (ht : IsCofinal t) (hx : Escapes s x) (hy : Escapes t x)
    (N : ℕ) : ∃ p : Split s x, ∃ q : Split t x, p.Fits q N := by
  obtain ⟨q, hq⟩ := exists_split ht hy N
  obtain ⟨M, hm⟩ := (finite_range q.len).bddAbove
  obtain ⟨p, hp⟩ := exists_split hs hx M
  refine ⟨p, q, fun j ↦ ?_, fun i j ↦ ?_⟩
  · exact Nat.le_sub_one_of_lt (hq j)
  · exact (q.last_lt j).trans_le ((hm (mem_range_self j)).trans (Nat.le_sub_one_of_lt (hp i)))

private theorem leap (hy : Escapes t x) (N : ℕ) :
    ∃ q' : Split t x, (∀ j, N ≤ q'.last j) ∧ (∀ i j, p.last i < q'.last j) ∧
      (∀ j k, k ≤ q.last j → q'.val j k = q.val j k) ∧
      ∀ i j, p.val i (p.last i) < q'.val j (q.last j + 1) := by
  obtain ⟨L, hl⟩ := (finite_range p.len).bddAbove
  obtain ⟨M, hm⟩ := (finite_range fun i ↦ p.val i (p.last i)).bddAbove
  obtain ⟨q', hq, h⟩ := q.extend hy (max L N) M
  refine ⟨q', fun j ↦ ?_, fun i j ↦ ?_, fun j k hk ↦ ?_, fun i j ↦ ?_⟩
  · exact (le_max_right _ _).trans (Nat.le_sub_one_of_lt (hq j))
  · exact (p.last_lt i).trans_le (((hl (mem_range_self i)).trans
      (le_max_left _ _)).trans (Nat.le_sub_one_of_lt (hq j)))
  · exact (h j).1 _ (hk.trans_lt (q.last_lt j))
  · rw [q.last_succ]
    exact (hm (mem_range_self i)).trans_lt (h j).2

variable {p q} {N : ℕ}

/-- A single pair of alternating prolongations increments every count by one. -/
theorem Fits.step (h : p.Fits q N) (hx : Escapes s x) (hy : Escapes t x) :
    ∃ p' : Split s x, ∃ q' : Split t x, p'.Fits q' N ∧
      ∀ i j, p'.offsets q' i j = p.offsets q i j + 1 := by
  obtain ⟨q', hN, hL, he, h₁⟩ := p.leap q hy N
  obtain ⟨p', _, hR, hd, h₂⟩ := q'.leap p hx N
  refine ⟨p', q', ⟨hN, fun i j ↦ hR j i⟩, fun i j ↦ ?_⟩
  unfold offsets
  have hl := h.2 i j
  have hleft : p'.val i (p.last i) < q'.val j (q.last j + 1) :=
    (hd _ _ le_rfl).trans_lt (h₁ i j)
  rw [crossings.cycle (p'.mono_val i) (q'.mono_val j) hl (hL i j) hleft (h₂ j i),
    crossings.congr (fun k hk ↦ hd i k (hk.trans hl.le)) (he j)]

/-- Simultaneously add any prescribed natural number to the entire matrix. -/
theorem Fits.iterate (h : p.Fits q N) (hx : Escapes s x) (hy : Escapes t x) (k : ℕ) :
    ∃ p' : Split s x, ∃ q' : Split t x, p'.Fits q' N ∧
      ∀ i j, p'.offsets q' i j = p.offsets q i j + k := by
  induction k with
  | zero => exact ⟨p, q, h, fun _ _ ↦ rfl⟩
  | succ k ih =>
    obtain ⟨p₁, q₁, hf, he⟩ := ih
    obtain ⟨p₂, q₂, hf', he'⟩ := hf.step hx hy
    exact ⟨p₂, q₂, hf', fun i j ↦ by rw [he', he, Nat.add_assoc]⟩

end TopologyByExample.TodorcevicPairs.Scale.Split
