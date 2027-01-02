/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Tails
public import TopologyByExample.Theorems.AlphaGameHistory
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Adaptive choice of disjoint rows

Require each new offer to be disjoint from every earlier answered
row. Unanswered offers can be repeated. With this rule the first
player has no winning strategy exactly at α₁ points, even with passes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Choice

open Games

variable {X : Type*} [TopologicalSpace X] {x : X} {P : Set ℕ → Prop}

/-- The stream at the nth answered inning. The arguments t and d
record the times of the replies and the cutoffs chosen. -/
def offered (σ : ℕ → List (ℕ × ℕ) → Stream x) (t d : ℕ → ℕ) (n : ℕ) :=
  σ (t n) (past (fun j ↦ (t j, d j)) n)

/-- The first player cannot prevent a successful choice, with disjointness
required on every play and only on the answered rows of that play. -/
def AdaptiveTails (x : X) (P : Set ℕ → Prop) : Prop :=
  ∀ σ : ℕ → List (ℕ × ℕ) → Stream x,
    (∀ t d : ℕ → ℕ, StrictMono t → Pairwise (Disjoint on (Stream.points ∘ offered σ t d))) →
    ∃ t : ℕ → ℕ, StrictMono t ∧ P (range t) ∧
      ∃ d : ℕ → ℕ, Converges x (⋃ i, (offered σ t d i).tail (d i))

/-- Waiting until the next cutoff is supplied restores the full
selection principle. -/
theorem AdaptiveTails.one (h : AdaptiveTails x P) : Selects .one x := by
  apply staticTails_all.mp
  intro a hd
  let σ (_ : ℕ) (l : List (ℕ × ℕ)) := a l.length
  have he (t d : ℕ → ℕ) : offered σ t d = a := by
    ext i : 1
    simp only [offered, σ, past_length]
  obtain ⟨t, -, -, d, ht⟩ := h σ (fun t d _ ↦ by rw [he]; exact hd)
  refine ⟨univ, rfl, d, ?_⟩
  rw [he] at ht
  simpa only [mem_univ, iUnion_true] using ht

/-- Enumerate all positions in which no passes have been made.
One application of α₁ gives a cutoff at each position. -/
theorem adaptiveTails_of_one (h : Selects .one x) (hp : P univ) : AdaptiveTails x P := by
  intro σ _
  let s (l : List ℕ) := σ l.length (interpret (fun h i ↦ (h.length, i)) l)
  obtain ⟨e, he⟩ := exists_surjective_nat (List ℕ)
  obtain ⟨A, -, -, -, ha, hc⟩ := h _ (stream_rows (s ∘ e)) (by nofun)
  have ex (l : List ℕ) : ∃ k, (s l).tail k ⊆ A := by
    obtain ⟨n, rfl⟩ := he l
    exact (s (e n)).cofinite.mp (hc n)
  choose r hr using ex
  obtain ⟨d, hd⟩ := follow r
  have heq (i) : offered σ id d i = s (past d i) := by
    unfold s
    rw [interpret_past]
    simp only [interpret_length, past_length, offered, id_eq]
  refine ⟨id, strictMono_id, by rwa [range_id], d, ha.subset (iUnion_subset fun i ↦ ?_)⟩
  rw [heq, hd i]
  exact hr _

/-- For every timing rule admitting all innings, adaptive cofinite
selection tests α₁. -/
theorem adaptiveTails_iff (hp : P univ) : AdaptiveTails x P ↔ Selects .one x :=
  ⟨AdaptiveTails.one, fun h ↦ adaptiveTails_of_one h hp⟩

end TopologyByExample.Alpha.Choice
