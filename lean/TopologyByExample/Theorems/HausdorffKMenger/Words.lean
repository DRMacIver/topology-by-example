/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Basic

/-!
# Finite words for the binary tree of compact tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CoverGames.Hausdorff

/-- A finite binary word, paired with its length. -/
abbrev Word := (n : ℕ) × (Fin n → Bool)

/-- All branches passing through the given node. -/
abbrev cylinder (t : Word) : Set (ℕ → Bool) :=
  {b | ∀ i : Fin t.1, b i = t.2 i}

/-- The first `n` letters of a branch. -/
abbrev word (b : ℕ → Bool) (n : ℕ) : Word :=
  ⟨n, fun i ↦ b i⟩

/-- A branch lies in the cylinder of each of its prefixes. -/
theorem mem_cylinder_word (b : ℕ → Bool) (n : ℕ) : b ∈ cylinder (word b n) :=
  fun _ ↦ rfl

/-- The cylinder condition identifies a prefix, including its length. -/
theorem word_eq_of_mem {b : ℕ → Bool} {t : Word} (h : b ∈ cylinder t) :
    word b t.1 = t := by
  rcases t with ⟨n, f⟩
  exact congrArg (Sigma.mk n) (funext h)

end TopologyByExample.CoverGames.Hausdorff
