/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarCores
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Prefix-preserving permutations with controlled support

On the fixed set of columns, only finitely many positions in each row
are allowed to move. A position fixed for all inputs is also fixed by
the inverse, which permits back-and-forth matching.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {p : Ultrafilter ℕ} {J : Type} [Countable J] {A : Set ℕ}

/-- Fixing a coordinate on the entire power. -/
def Fixed (f : Power p J → Power p J) (j : J) (k : ℕ) : Prop :=
  ∀ x, (f x j).val k = (x j).val k

/-- A permutation preserving prefixes and moving only finitely many
positions in the given set per row. -/
structure Motion (p : Ultrafilter ℕ) (J : Type) [Countable J] (A : Set ℕ) where
  /-- The underlying permutation. -/
  bij : Power p J ≃ Power p J
  respects : ∀ n x y, Near n (bij x) (bij y) ↔ Near n x y
  control : ∀ j, {k ∈ A | ¬ Fixed bij j k}.Finite

namespace Motion

/-- The identity moves no positions. -/
def start : Motion p J A where
  bij := Equiv.refl _
  respects _ _ _ := Iff.rfl
  control _ := finite_empty.subset fun _ hx ↦ (hx.2 fun _ ↦ rfl).elim

variable (f g : Motion p J A)

theorem fixed_inverse (j : J) (k : ℕ) : Fixed f.bij.symm j k ↔ Fixed f.bij j k := by
  constructor
  · intro h x
    simpa using (h (f.bij x)).symm
  · intro h x
    simpa using (h (f.bij.symm x)).symm

/-- The inverse obeys the same restrictions. -/
def rev : Motion p J A where
  bij := f.bij.symm
  respects n x y := by simpa using (f.respects n (f.bij.symm x) (f.bij.symm y)).symm
  control j := (f.control j).subset fun k hk ↦
    ⟨hk.1, fun h ↦ hk.2 ((f.fixed_inverse j k).mpr h)⟩

/-- Composition moves positions only where at least one factor does. -/
def chain : Motion p J A where
  bij := f.bij.trans g.bij
  respects n x y := (g.respects n _ _).trans (f.respects n x y)
  control j := by
    apply ((f.control j).union (g.control j)).subset
    rintro k ⟨hk, h⟩
    by_cases he : Fixed f.bij j k
    · exact Or.inr ⟨hk, fun hg ↦ h fun x ↦ (hg (f.bij x)).trans (he x)⟩
    · exact Or.inl ⟨hk, he⟩

/-- A motion carries thick points to thick points. -/
theorem thick {x : Power p J} (h : Thick A x) : Thick A (f.bij x) := by
  intro j
  apply ((h j).union (f.control j)).subset
  rintro k ⟨hk, h'⟩
  by_cases he : k ∈ ones (x j).val
  · exact Or.inr ⟨hk, fun hg ↦ h' ((hg x).trans he)⟩
  · exact Or.inl ⟨hk, he⟩

end Motion

/-- The next permutation agrees to a prescribed depth and fixes the
protected columns still fixed in every active row. -/
def Update (n : ℕ) (L : Set ℕ) (f g : Motion p J A) : Prop :=
  (∀ x, Near n (f.bij x) (g.bij x)) ∧
    ∀ j, row j ≤ n → ∀ k ∈ L, Fixed f.bij j k → Fixed g.bij j k

namespace Update

variable {n : ℕ} {L M : Set ℕ} {f g h : Motion p J A}

theorem refl (n : ℕ) (L : Set ℕ) (f : Motion p J A) : Update n L f f :=
  ⟨fun _ ↦ Near.refl _ _, fun _ _ _ _ hf ↦ hf⟩

theorem trans (u : Update n L f g) (v : Update n L g h) : Update n L f h :=
  ⟨fun x ↦ (u.1 x).trans (v.1 x), fun j hj k hk ↦ (v.2 j hj k hk) ∘ (u.2 j hj k hk)⟩

theorem mono (u : Update n L f g) (hs : M ⊆ L) : Update n M f g :=
  ⟨u.1, fun j hj k hk ↦ u.2 j hj k (hs hk)⟩

/-- Both controls survive inversion. -/
theorem rev (u : Update n L f g) : Update n L f.rev g.rev := by
  refine ⟨fun x ↦ ?_, fun j hj k hk hf ↦ (g.fixed_inverse j k).mpr
    (u.2 j hj k hk ((f.fixed_inverse j k).mp hf))⟩
  apply (f.respects n (f.bij.symm x) (g.bij.symm x)).mp
  simpa using (u.1 (g.bij.symm x)).symm

end Update

end TopologyByExample.Canjar
