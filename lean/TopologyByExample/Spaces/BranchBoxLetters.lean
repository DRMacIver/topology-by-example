/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Topology.UniformSpace.Basic
public import Mathlib.Topology.Constructions

/-!
# A countable alphabet with levels and branch tests

For Nyikos's Problem 3 in *Proximal and semi-proximal spaces*, p. 83.
We vary a uniformity on a countable discrete set by adding binary tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

/-- Branches, also used to prescribe a sequence of data. -/
abbrev Branch := ℕ → ℕ

/-- Finite words, padded with zeros. -/
abbrev Word := ℕ →₀ ℕ

/-- At level n record the part of the graph of the branch in an n by n
square. Positive entries distinguish recorded values from blanks. -/
def word (y : Branch) (n : ℕ) : Word :=
  Finsupp.ofSupportFinite (fun i ↦ if i < n ∧ y i < n then y i + 1 else 0) (by
    refine (Finset.range n).finite_toSet.subset fun i hi ↦ Finset.mem_range.mpr ?_
    by_contra hn
    exact hi (ite_eq_right (fun h ↦ hn h.1)))

theorem value (y : Branch) (n i : ℕ) :
    word y n i = if i < n ∧ y i < n then y i + 1 else 0 := rfl

/-- Agreement on a prefix gives the same word. -/
theorem word_eq {t y : Branch} {n : ℕ} (h : ∀ i < n, t i = y i) :
    word t n = word y n := by
  ext i
  by_cases hi : i < n
  · simp [value, hi, h i hi]
  simp [value, hi]

/-- A level, a word and a datum. The parameter determines the available
tests in the uniformity. -/
structure Letter (A : Set Branch) where
  /-- The level of the letter. -/
  level : ℕ
  /-- The word read by the branch tests. -/
  text : Word
  /-- An extra symbol that the branch tests ignore. -/
  datum : ℕ

namespace Letter

variable {A : Set Branch}

instance : Countable (Letter A) :=
  (show Injective (fun x : Letter A ↦ (x.level, x.text, x.datum)) from by
    rintro ⟨a, b, c⟩ ⟨a', b', c'⟩ h
    simpa using h).countable

instance : Infinite (Letter A) := Infinite.of_injective
  (fun n ↦ (⟨n, 0, 0⟩ : Letter A)) fun _ _ e ↦ congrArg level e

/-- The test for a given branch at the current level. -/
def tests (x : Letter A) (a : A) := x.text = word a x.level

/-- Compare levels, read the entire low levels and perform finitely many
branch tests everywhere. -/
def agrees (N : ℕ) (F : Set A) (x y : Letter A) :=
  x.level = y.level ∧ (x.level < N → x = y) ∧ ∀ a ∈ F, (x.tests a ↔ y.tests a)

variable {N M : ℕ} {F G : Set A} {x y z : Letter A}

theorem agrees.refl (N : ℕ) (F : Set A) (x : Letter A) : agrees N F x x :=
  ⟨rfl, fun _ ↦ rfl, fun _ _ ↦ Iff.rfl⟩

theorem agrees.symm (h : agrees N F x y) : agrees N F y x :=
  ⟨h.1.symm, fun hy ↦ (h.2.1 (h.1 ▸ hy)).symm, fun a ha ↦ (h.2.2 a ha).symm⟩

theorem agrees.trans (h : agrees N F x y) (g : agrees N F y z) : agrees N F x z :=
  ⟨h.1.trans g.1, fun hx ↦ (h.2.1 hx).trans (g.2.1 (h.1 ▸ hx)),
    fun a ha ↦ (h.2.2 a ha).trans (g.2.2 a ha)⟩

theorem agrees.mono (h : agrees N F x y) (hn : M ≤ N) (hf : G ⊆ F) :
    agrees M G x y :=
  ⟨h.1, fun hx ↦ h.2.1 (hx.trans_le hn), fun a ha ↦ h.2.2 a (hf ha)⟩

end Letter

end TopologyByExample.BranchBox
