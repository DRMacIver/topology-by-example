/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeRamsey

/-!
# A partition relation for separated pairs

Choose a sequence on which the pair colouring is constant. At the same
time any two blocks of two consecutive entries are indistinguishable
to each other's local colourings. It suffices to homogenize triples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Resolved.BohrEmbedding

/-- A pair colour, together with a colouring attached to each pair. -/
def Rich (I X : Type) : Prop :=
  ∀ (p : I → I → X) (c : I → I → I → ℕ),
    ∃ (s : ℕ → I) (x : X), Injective s ∧
      (∀ i j, i < j → p (s i) (s j) = x) ∧
      ∀ n m : ℕ, n ≠ m →
        c (s (2 * n)) (s (2 * n + 1)) (s (2 * m)) =
        c (s (2 * n)) (s (2 * n + 1)) (s (2 * m + 1))

theorem rich (X : Type) [Inhabited X] : ∃ I : Type, Infinite I ∧ Rich I X := by
  obtain ⟨I, _, _, h⟩ := Cube.partition (X × ℕ × ℕ) ℕ 3
  have hi : Infinite I := by
    obtain ⟨s, hs, -⟩ := h (fun _ ↦ default)
    exact Infinite.of_injective s hs.injective
  refine ⟨I, hi, fun p c ↦ ?_⟩
  let f : List I → X × ℕ × ℕ
    | [k, j, i] => (p i j, c i j k, c j k i)
    | _ => default
  obtain ⟨s, hs, hm⟩ := h f
  have he (i j k : ℕ) (hij : i < j) (hjk : j < k) :
      (p (s i) (s j), c (s i) (s j) (s k), c (s j) (s k) (s i)) =
      (p (s 0) (s 1), c (s 0) (s 1) (s 2), c (s 1) (s 2) (s 0)) :=
    hm [k, j, i] [2, 1, 0] (by simp [hjk, hij, hij.trans hjk]) (by decide) rfl le_rfl
  refine ⟨s, _, hs.injective, fun i j h ↦ congrArg Prod.fst (he i j (j + 1) h (by omega)),
    fun n m hne ↦ ?_⟩
  rcases lt_or_gt_of_ne hne with hnm | hmn
  · exact congrArg (fun z ↦ z.2.1)
      ((he (2 * n) (2 * n + 1) (2 * m) (by omega) (by omega)).trans
        (he (2 * n) (2 * n + 1) (2 * m + 1) (by omega) (by omega)).symm)
  exact congrArg (fun z ↦ z.2.2)
    ((he (2 * m) (2 * n) (2 * n + 1) (by omega) (by omega)).trans
      (he (2 * m + 1) (2 * n) (2 * n + 1) (by omega) (by omega)).symm)

end TopologyByExample.OpenProblems.Resolved.BohrEmbedding
