/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.DeltaPytkeev
import all TopologyByExample.Theorems.CoverGames

/-!
# Thinning finite selections in Pytkeev spaces

An infinite subset of a union of finite sets meets arbitrarily late terms.
This lets us meet each of the Pytkeev witnesses using a different term.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X]

private theorem thin_of_pytkeev [hp : PytkeevSpace X] {x : X} {A B : ℕ → Set X}
    (ha : ∀ n, x ∈ closure (A n)) (hs : ∀ n, B n ⊆ A n)
    (hf : ∀ n, (B n).Finite) (hx : x ∈ closure (⋃ n, B n)) :
    ∃ t : ℕ → X, (∀ n, t n ∈ A n) ∧ x ∈ closure (range t) := by
  choose d hd using fun n ↦ mem_closure_iff.mp (ha n) univ isOpen_univ (mem_univ x)
  by_cases h : x ∈ ⋃ n, B n
  · obtain ⟨i, hi⟩ := mem_iUnion.mp h
    refine ⟨fun n ↦ if n = i then x else d n, ?_, subset_closure ⟨i, by simp⟩⟩
    intro n
    change (if n = i then x else d n) ∈ A n
    split
    · subst n
      exact hs i hi
    exact (hd n).2
  obtain ⟨C, hc, hu⟩ := hp.out _ _ hx h
  have fresh (m k : ℕ) : ∃ i > k, ∃ y ∈ B i, y ∈ C m := by
    obtain ⟨y, hy, hn⟩ :=
      ((hc m).2.sdiff ((finite_Iic k).biUnion fun i _ ↦ hf i)).nonempty
    obtain ⟨i, hi⟩ := mem_iUnion.mp ((hc m).1 hy)
    exact ⟨i, lt_of_not_ge fun e ↦ hn (mem_iUnion₂.mpr ⟨i, e, hi⟩), y, hi, hy⟩
  choose j hj y hy hcy using fresh
  let b : ℕ → ℕ := Nat.rec 0 j
  let g (m : ℕ) := b (m + 1)
  have hg : StrictMono g := strictMono_nat_of_lt_succ fun m ↦ hj (m + 1) (g m)
  let t := Function.extend g (fun m ↦ y m (b m)) d
  refine ⟨t, ?_, mem_closure_iff.mpr fun U ho hxu ↦ ?_⟩
  · intro n
    by_cases hn : ∃ m, g m = n
    · obtain ⟨m, rfl⟩ := hn
      unfold t
      rw [hg.injective.extend_apply]
      exact hs _ (hy m (b m))
    unfold t
    rw [Function.extend_apply' _ _ _ hn]
    exact (hd n).2
  obtain ⟨m, hm⟩ := hu U ho hxu
  refine ⟨t (g m), ?_, mem_range_self _⟩
  unfold t
  rw [hg.injective.extend_apply]
  exact hm (hcy m (b m))

/-- In a Pytkeev space, countable fan tightness implies countable strong fan tightness. -/
theorem strong_of_pytkeev [PytkeevSpace X] (h : FanTightness .fin X) :
    FanTightness .one X := by
  constructor
  intro x A ha
  obtain ⟨B, hs, hf, hx⟩ := h.out x A ha
  obtain ⟨t, ht, hxt⟩ := thin_of_pytkeev ha hs hf hx
  refine ⟨fun n ↦ {t n}, fun n ↦ singleton_subset_iff.mpr (ht n),
    fun n ↦ CoverGames.Size.allows_singleton _ _, ?_⟩
  exact closure_mono (range_subset_iff.mpr fun n ↦ mem_iUnion.mpr ⟨n, rfl⟩) hxt

end TopologyByExample.FanTightness
