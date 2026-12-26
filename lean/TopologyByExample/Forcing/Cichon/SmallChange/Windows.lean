/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.SmallChange.Witness
public import TopologyByExample.Forcing.Cichon.InternalNull.Increments

/-!
# Clopen differences from finite tree levels as arithmetic tests

Each level is decided by finitely many node tests. Hence the first
level meeting an approximation bound can be found using arithmetic
tests. A slot of the final clopen sequence uses at most two such
choices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open Preparation Preparation.Random MeasureTheory Arithmetic

private def used (k m : ℕ) : Finset ℕ :=
  Finset.univ.image fun v : Fin m → Bool => index (rankAt k, ⟨m, v⟩)

private theorem unchanged (x y : ℕ → ℕ) (k m : ℕ)
    (h : ∀ i ∈ used k m, x i = y i) : uncovered y k m = uncovered x k m := by
  classical
  have hs (v : Fin m → Bool) :
      x (index (rankAt k, ⟨m, v⟩)) = y (index (rankAt k, ⟨m, v⟩)) :=
    h _ (Finset.mem_image_of_mem _ (Finset.mem_univ v))
  simp only [uncovered, window, hs]

private theorem test_two {A : Type} (k m n : A → ℕ) (P : A → Set Bits → Set Bits → Prop) :
    Test.{u} fun a x => P a (uncovered x (k a) (m a)) (uncovered x (k a) (n a)) := by
  refine Test.of_finite fun a x h => ⟨used (k a) (m a) ∪ used (k a) (n a), fun y hy => ?_⟩
  rw [unchanged x y (k a) (m a) (fun i hi => hy i (Finset.mem_union_left _ hi)),
    unchanged x y (k a) (n a) (fun i hi => hy i (Finset.mem_union_right _ hi))]
  exact h

theorem test_cutoff : Test.{u} fun a : (ℕ × ℕ) × ℕ => fun z =>
    cutoff z a.1.1 a.1.2 = a.2 := by
  refine Test.first (r := fun (a : ℕ × ℕ) m z => Close z a.1 a.2 m) ?_
  refine (Test.const (fun a : (ℕ × ℕ) × ℕ => a.1.2 ≤ a.2)).conj ?_
  refine Test.all (r := fun (a : (ℕ × ℕ) × ℕ) n z => μ.real (uncovered z a.1.1 n) ≤
    μ.real (uncovered z a.1.1 a.2) + (2⁻¹ : ℝ) ^ Nat.pair a.1.1 (a.1.2 + 1)) ?_
  exact test_two (fun a : ((ℕ × ℕ) × ℕ) × ℕ => a.1.1.1) Prod.snd (fun a => a.1.2)
    fun a C D => μ.real C ≤ μ.real D + (2⁻¹ : ℝ) ^ Nat.pair a.1.1.1 (a.1.1.2 + 1)

private def gain : ℕ → Set Bits → Set Bits → Set Bits
  | 0, C, _ => C
  | _ + 1, C, D => C \ D

private theorem gain_eq (z : ℕ → ℕ) (k j : ℕ) :
    gain j (uncovered z k (cutoff z k j)) (uncovered z k (cutoff z k (j - 1))) =
      increment z k j := by
  cases j <;> rfl

private theorem test_samples {A : Type} (K J L : A → ℕ) (P : A → Set Bits → Set Bits → Prop) :
    Test.{u} fun a z => P a (uncovered z (K a) (cutoff z (K a) (J a)))
      (uncovered z (K a) (cutoff z (K a) (L a))) := by
  refine Test.select (F := fun a z => cutoff z (K a) (J a))
    (r := fun a m z => P a (uncovered z (K a) m) (uncovered z (K a) (cutoff z (K a) (L a))))
    (test_cutoff.{u}.reindex fun a : A × ℕ => ((K a.1, J a.1), a.2)) ?_
  refine Test.select (F := fun (a : A × ℕ) z => cutoff z (K a.1) (L a.1))
    (r := fun (a : A × ℕ) n z => P a.1 (uncovered z (K a.1) a.2) (uncovered z (K a.1) n))
    (test_cutoff.{u}.reindex fun a : (A × ℕ) × ℕ => ((K a.1.1, L a.1.1), a.2)) ?_
  exact test_two (fun a : (A × ℕ) × ℕ => K a.1.1)
    (fun a => a.1.2) Prod.snd (fun a => P a.1.1)

private theorem test_increments {A : Type} (K J : A → ℕ) (P : A → Set Bits → Prop) :
    Test.{u} fun a z => P a (increment z (K a) (J a)) := by
  refine (test_samples.{u} K J (fun a => J a - 1)
    (fun a C D => P a (gain (J a) C D))).congr ?_
  intro a z
  rw [gain_eq]

theorem test_backward : Test.{u} fun a : ℕ × ℕ => fun z => backward z a.1 = a.2 :=
  test_increments (fun a : ℕ × ℕ => a.1.unpair.1)
    (fun a => a.1.unpair.2) (fun a C => findPiece a.1 C = a.2)

end TopologyByExample.Forcing.Reflection.NullTrees
