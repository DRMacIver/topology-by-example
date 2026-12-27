/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Principal
public import TopologyByExample.Forcing.Capture.Signs.Projections.VariableMaps

/-!
# Selecting one representative of each germ

Start with a countable list of input positions containing each constant
position. The labels of the corresponding names may repeat. Retain the
first occurrence of each label. The constant positions ensure that the
remaining list is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter ForcingPoset

/-- Enumerate just the first occurrences. This is a total function even
when the range is finite. -/
def retain {L : Type*} (p : ℕ → L) : ℕ → ℕ :=
  Nat.nth fun n ↦ ∀ m < n, p m ≠ p n

/-- An infinite range can be listed without repetitions by retaining first occurrences. -/
theorem retain_spec {L : Type*} {p : ℕ → L} (h : (Set.range p).Infinite) :
    Function.Injective (p ∘ retain p) ∧ ∀ n, ∃ m, p (retain p m) = p n := by
  classical
  let first (n : ℕ) := ∀ m < n, p m ≠ p n
  have rep (n) : ∃ k, first k ∧ p k = p n := by
    have he : ∃ k, p k = p n := ⟨n, rfl⟩
    exact ⟨Nat.find he, fun _ hl hh ↦ Nat.find_min he hl (hh.trans (Nat.find_spec he)),
      Nat.find_spec he⟩
  have hf : (Set.ofPred first).Infinite := by
    intro hs
    apply h
    refine (hs.image p).subset ?_
    rintro _ ⟨n, rfl⟩
    exact rep n
  refine ⟨?_, fun n ↦ ?_⟩
  · intro i j he
    apply Nat.nth_injective hf
    rcases lt_trichotomy (Nat.nth first i) (Nat.nth first j) with hl | he' | hl
    · exact (Nat.nth_mem_of_infinite hf j _ hl he).elim
    · exact he'
    exact (Nat.nth_mem_of_infinite hf i _ hl he.symm).elim
  obtain ⟨k, hk, he⟩ := rep n
  obtain ⟨m, rfl⟩ := Nat.subset_range_nth (p := first) hk
  exact ⟨m, he⟩

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {S T : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}
  {v : Q.Generics → ℕ ↪ ZFSet.{u}} {w : Q.Generics → ℕ → ℕ}

/-- A list of variable names containing the base list determines representatives
for all its labels. -/
theorem Representatives.retain (A : GermMap f S T) (x : P.Generics)
    (a : ℕ → Q.ElementName S) (ha : ∀ j, ∀ᶠ y in germFilter f x, (a j).eval y = v y (w y j))
    (hb : ∀ i, ∃ j, ∀ᶠ y in germFilter f x, w y j = i)
    {p : ℕ → ZFSet.{u}} (hp : ∀ j, (A.label (a j)).eval x = p j) :
    Function.Injective (p ∘ Walsh.retain p) ∧
      Covers (germFilter f x) (fun y ↦ w y ∘ Walsh.retain p) w := by
  have eq {i j} (he : p i = p j) : ∀ᶠ y in germFilter f x, w y i = w y j := by
    rw [← hp i, ← hp j] at he
    filter_upwards [ha i, ha j, (A.eq_iff (a i) (a j) x).mp he] with y hi hj hy
    exact (v y).injective (hi.symm.trans (hy.trans hj))
  have hi : (Set.range p).Infinite := by
    choose b h using hb
    have hinj : Function.Injective (p ∘ b) := by
      intro i j he
      obtain ⟨y, ⟨hi, hj⟩, hy⟩ := (((h i).and (h j)).and (eq he)).exists
      exact hi.symm.trans (hy.trans hj)
    refine (Set.infinite_range_of_injective hinj).mono ?_
    rintro _ ⟨i, hi⟩
    exact ⟨b i, hi⟩
  obtain ⟨hr, hh⟩ := retain_spec hi
  refine ⟨hr, fun j ↦ ?_⟩
  obtain ⟨i, he⟩ := hh j
  exact ⟨i, eq he⟩

end TopologyByExample.Forcing.CaptureSmall.Walsh
