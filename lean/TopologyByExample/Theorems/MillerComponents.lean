/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerOperations

/-!
# Counterexamples from families of finite additive orders

For a field of sets a self-dual countably closed additive level also exhausts
the alternating hierarchy. Components with unbounded finite additive orders
therefore suffice for a counterexample on a countable ordinal sum.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Reorganized by Codex (GPT-6, OpenAI's AI model) under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Miller

variable {X : Type*} {D : Set (Set X)}

/-- Countable closure without any uniform finite bound for the alternating levels. -/
structure Counterexample (D : Set (Set X)) : Prop where
  union : ∀ A ∈ D, ∀ B ∈ D, A ∪ B ∈ D
  inter : ∀ A ∈ D, ∀ B ∈ D, A ∩ B ∈ D
  closed : CountablyClosed (finiteLevels D)
  unbounded : ∀ n, finiteLevels D ≠ alt D n

/-- An alternating level over an algebra is contained in the next additive level. -/
theorem alt_le (h : Algebra D) (n : ℕ) : alt D n ⊆ Lev D (n + 1) := by
  intro A ha
  have H := (alt_iff h n A).mp ha
  split at H
  · simpa only [compl_compl] using lev_compl h H
  · exact lev_mono h (Nat.le_succ _) H

/-- An algebra closed under countable unions also admits countable intersections. -/
theorem Algebra.countablyClosed (h : Algebra D)
    (hu : ∀ f : ℕ → Set X, (∀ i, f i ∈ D) → (⋃ i, f i) ∈ D) : CountablyClosed D := by
  intro f hf
  refine ⟨hu f hf, ?_⟩
  have he := h.compl (hu _ (fun i ↦ h.compl (hf i)))
  rwa [← compl_iInter, compl_compl] at he

/-- A countably closed additive level that is an algebra exhausts the alternating hierarchy. -/
theorem finiteLevels_eq_lev (h : Algebra D) {m : ℕ} (hm : Algebra (Lev D m))
    (hc : CountablyClosed (Lev D m)) : finiteLevels D = Lev D m := by
  refine Subset.antisymm (finiteLevels_min (lev_mono h (Nat.zero_le m)) hc) ?_
  rw [← alt_eq_lev h (fun _ ha ↦ hm.compl ha)]
  exact subset_iUnion (alt D) m

/-- The ordinal sum of prescribed fields with unbounded finite additive orders
is a counterexample to uniform finite stabilization. -/
theorem ordinalSum_counterexample_of_unbounded {Y : ℕ → Type*}
    {R : ∀ n, Set (Set (Y n))} (hR : ∀ n, Algebra (R n))
    (h : ∀ n, ∃ m, Algebra (Lev (R n) m) ∧
      (∀ f : ℕ → Set (Y n), (∀ i, f i ∈ Lev (R n) m) → (⋃ i, f i) ∈ Lev (R n) m) ∧
      ∃ A ∈ Lev (R n) m, A ∉ Lev (R n) n) :
    Counterexample (ordinalSum R) := by
  choose m hm hu hw using h
  have hc (i : ℕ) := (hm i).countablyClosed (hu i)
  have he (i : ℕ) := finiteLevels_eq_lev (hR i) (hm i) (hc i)
  have ends (i : ℕ) := (hR i).containsEnds
  constructor
  · exact fun _ ha _ hb ↦ ordinalSum_union (fun i _ hi _ hj ↦ (hR i).union hi hj) ha hb
  · exact fun _ ha _ hb ↦ ordinalSum_inter (fun i _ hi _ hj ↦ (hR i).inter hi hj) ha hb
  · apply (countablyClosed_finiteLevels_ordinalSum_iff ends).mpr
    intro i
    rw [he i]
    exact hc i
  · intro n hn
    have hs := (finiteLevels_eq_alt_ordinalSum_iff ends n).mp hn (n + 1)
    obtain ⟨D, hd, hbad⟩ := hw (n + 1)
    rw [← he (n + 1), hs] at hd
    exact hbad (alt_le (hR _) n hd)

/-- Unbounded finite additive orders suffice to build a counterexample.
The carriers may depend on the index. -/
theorem exists_of_unbounded {Y : ℕ → Type*}
    (h : ∀ n : ℕ, ∃ R : Set (Set (Y n)), Algebra R ∧
      ∃ m, Algebra (Lev R m) ∧
        (∀ f : ℕ → Set (Y n), (∀ i, f i ∈ Lev R m) → (⋃ i, f i) ∈ Lev R m) ∧
        ∃ A ∈ Lev R m, A ∉ Lev R n) :
    ∃ F : Set (Set (Σ n, Y n)), Counterexample F := by
  choose R hR h using h
  exact ⟨ordinalSum R, ordinalSum_counterexample_of_unbounded hR h⟩

end TopologyByExample.Miller
