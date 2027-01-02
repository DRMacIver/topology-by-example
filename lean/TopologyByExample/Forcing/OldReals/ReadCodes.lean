/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Reading
public import TopologyByExample.Forcing.RandomGuess.PureArith

/-!
# Arithmetic tests for a reading

A set of words is represented by a single real. So is a sequence of sets of
words, by encoding the index together with the word. This reduces the reading
property to three arithmetic relations, each using at most two real parameters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OldReals.ReadingCode

open Filter PartitionTight RandomGuess Encodable
open scoped ENNReal

/-- If the test coded by `A` has finite weight, the point with ones at `Z`
eventually avoids it. -/
def Pass (A Z : Set ℕ) : Prop :=
  weight (strings A) ≠ ∞ → RandomGuess.Passes (pt Z) (strings A)

/-- The words at index `i` in the code `B` have a common length. -/
def Level (B : Set ℕ) (i : ℕ) : Prop :=
  ∃ l, ∀ s : Str, encode (i, s) ∈ B → s.length = l

/-- Some word at index `i` agrees with the even bits of the point. -/
def Hit (B Z : Set ℕ) (i : ℕ) : Prop :=
  ∃ l, encode (i, seg (evens (pt Z)) l) ∈ B

/-- Passing one test is arithmetic by the finite weight criterion. -/
theorem par_pass : PAr.{u} fun A Z (_ : ℕ) ↦ Pass A Z := by
  have hm : PAr.{u} fun A _ (p : ℕ × Str) ↦ p.2 ∈ strings A := by
    simp only [strings, Set.mem_ofPred_eq]
    parith
  unfold Pass
  refine (par_small (F := fun A _ _ ↦ strings A) hm).imp ?_
  simp only [passes_iff, Pre, strings, Set.mem_ofPred_eq]
  parith

/-- The level condition is arithmetic. -/
theorem par_level : PAr.{u} fun B _ i ↦ Level B i := by
  unfold Level
  parith

/-- To test a prefix of the even bits, look up the bit at twice each position. -/
theorem par_hit : PAr.{u} Hit := by
  refine PAr.of_iff (R := fun B Z i ↦ ∃ s : Str, Pre {j | 2 * j ∈ Z} s ∧
    encode (i, s) ∈ B) ?_ fun B Z i ↦ ?_
  · simp only [Pre, Set.mem_ofPred_eq]
    parith [Primrec.nat_mul]
  · have he : pt {j | 2 * j ∈ Z} = evens (pt Z) := rfl
    simp only [pre_iff, he]
    refine ⟨fun ⟨s, hs, hm⟩ ↦ ⟨s.length, hs ▸ hm⟩, ?_⟩
    rintro ⟨l, hm⟩
    exact ⟨_, by rw [length_seg], hm⟩

variable {D E : Set (Set ℕ)}

/-- On each genuine code the decoded predicate has its original truth value. -/
private theorem code {α : Type} [Primcodable α] {R : α → Prop} (h : Ar D R) :
    ∃ A ∈ D, ∀ a, encode a ∈ A ↔ R a := by
  refine ⟨_, h, fun a ↦ ?_⟩
  simp only [Set.mem_ofPred_eq, encodek, Option.some.injEq, exists_eq_left']

/-- Arithmetic closure handles arbitrary reals used as codes, even when they
contain numbers coding no word. -/
private theorem pass_iff (hD : ArithClosed D) {Z : Set ℕ} :
    OldReals.Passes D (pt Z) ↔ ∀ A ∈ D, Pass A Z := by
  constructor
  · exact fun h A hA hw ↦ eventually_atTop.mp
      (h (strings A) ((ar_mem hA).comp hD Primrec.encode) hw)
  · intro h S hS hw
    obtain ⟨A, hA, hc⟩ := code hS
    have he : strings A = S := Set.ext hc
    subst S
    exact eventually_atTop.mpr (h A hA hw)

/-- Express a reading entirely in sets of numbers, using one real for
the point and one for the whole level code. -/
theorem reads_iff (hD : ArithClosed D) :
    Reads D E ↔ ∀ X ∈ E, ∃ Z ∈ E, (∀ A ∈ D, Pass A Z) ∧
      ∃ B ∈ D, ∀ i, Level B i ∧ (i ∈ X ↔ Hit B Z i) := by
  constructor
  · intro h X hX
    obtain ⟨z, hz, hp, H, hH, hl, hx⟩ := h X hX
    obtain ⟨B, hB, hc⟩ := code hH
    refine ⟨_, hz, (pass_iff hD).mp (by rwa [pt_ones]), B, hB, fun i ↦ ⟨?_, ?_⟩⟩
    · obtain ⟨l, h⟩ := hl i
      exact ⟨l, fun s hs ↦ h s ((hc (i, s)).mp hs)⟩
    · rw [Hit, pt_ones, hx i]
      exact exists_congr fun l ↦ (hc (i, _)).symm
  · intro h X hX
    obtain ⟨Z, hZ, hp, B, hB, hc⟩ := h X hX
    have he : {i | pt Z i = true} = Z := by
      ext i
      simp only [Set.mem_ofPred_eq, pt, decide_eq_true_eq]
    exact ⟨pt Z, he.symm ▸ hZ, (pass_iff hD).mpr hp, fun i ↦ {s | encode (i, s) ∈ B},
      (ar_mem hB).comp hD Primrec.encode, fun i ↦ (hc i).1, fun i ↦ (hc i).2⟩

end TopologyByExample.Forcing.OldReals.ReadingCode
