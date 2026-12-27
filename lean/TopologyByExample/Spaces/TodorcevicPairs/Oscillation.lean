/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Alternate

/-!
# A common interval of oscillation counts for a matrix of scale functions

After a finite number of alternating jumps, choose actual rows closing the construction.
A function at an intermediate scale rank bounds the left row and lies below the right row
on a common tail. This prevents any extra crossings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Order Filter
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs.Scale

local notation "Γ" => BoundingIndex
attribute [local instance] regular nonempty noMax

variable {I : Type} [Finite I] {x : Array I} {s t : Set Γ} {N : ℕ} {γ : Γ}

private theorem terminal_rows {p : Split s x} {q : Split t x} (h : p.Fits q N)
    (h₁ : ∀ a ∈ s, ∀ n, ∃ b ∈ s, (∀ i, x b i < γ) ∧ record x b n = record x a n)
    (h₂ : ∀ b ∈ t, ∀ j, γ < x b j ∧ ∀ k ≥ N, f γ k < f (x b j) k) :
    ∃ a ∈ s, ∃ b ∈ t, (∀ i j, x a i < x b j) ∧
      ∀ i j, oscillation (f (x a i)) (f (x b j)) = p.offsets q i j := by
  obtain ⟨n, hn⟩ := (finite_range p.len).bddAbove
  obtain ⟨a, ha, ha', he⟩ := h₁ p.row p.mem n
  have h₃ : ∀ᶠ k in atTop, ∀ i, f (x a i) k < f γ k :=
    eventually_all.mpr fun i ↦ eventually_lt (ha' i)
  obtain ⟨L, hL⟩ := eventually_atTop.mp h₃
  obtain ⟨M, hm⟩ := (finite_range fun i ↦ f (x a i) L).bddAbove
  obtain ⟨b, ⟨hb, hb'⟩, _⟩ := q.many M γ
  refine ⟨a, ha, b, hb, fun i j ↦ (ha' i).trans (h₂ b hb j).1, fun i j ↦ ?_⟩
  have htail (k : ℕ) (hk : q.last j < k) : f (x a i) k ≤ f (x b j) k := by
    rcases le_total L k with hkl | hkl
    · exact ((hL k hkl i).trans ((h₂ b hb j).2 k ((h.1 j).trans hk.le))).le
    · have hq : q.len j ≤ k := (q.last_succ j).symm.le.trans hk
      exact (increasing _).monotone hkl |>.trans
        (((hm (mem_range_self i)).trans (hb' j).2.le).trans ((increasing _).monotone hq))
  rw [crossings.terminal htail]
  refine crossings.congr (fun k hk ↦ record_eq he i ?_) fun k hk ↦
    (hb' j).1 k (hk.trans_lt (q.last_lt j))
  exact ((hk.trans_lt (h.2 i j)).trans (p.last_lt i)).trans_le (hn (mem_range_self i))

/-- Finite tuples going to infinity admit matrices of oscillation counts containing all
translates by natural numbers of a single matrix. The two rows can always be taken in block
order. -/
theorem oscillation_matrix (hs : IsCofinal s) (hx : Escapes s x) :
    ∃ h : I → I → ℕ, ∀ k : ℕ, ∃ a ∈ s, ∃ b ∈ s, (∀ i j, x a i < x b j) ∧
      ∀ i j, oscillation (f (x a i)) (f (x b j)) = h i j + k := by
  obtain ⟨γ, h₁⟩ := representatives s x
  obtain ⟨t, hts, ht, N, h₂⟩ := late_rows hx hs γ
  obtain ⟨p, q, h⟩ := Split.start hs ht hx (hx.mono hts) N
  refine ⟨p.offsets q, fun k ↦ ?_⟩
  obtain ⟨_, _, h', he⟩ := h.iterate hx (hx.mono hts) k
  obtain ⟨a, ha, b, hb, hlt, ho⟩ := terminal_rows h' h₁ h₂
  exact ⟨a, ha, b, hts hb, hlt, fun i j ↦ (ho i j).trans (he i j)⟩

end TopologyByExample.TodorcevicPairs.Scale
