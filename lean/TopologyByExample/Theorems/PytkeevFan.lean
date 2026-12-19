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

private theorem thin_of_families {x : X} {A B : ℕ → Set X}
    (hp : (∀ y ∈ ⋃ n, B n, ¬ y ⤳ x) →
      ∃ C : ℕ → Set X, (∀ n, C n ⊆ (⋃ i, B i) ∧ (C n).Infinite) ∧
        ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, C n ⊆ U)
    (ha : ∀ n, x ∈ closure (A n)) (hs : ∀ n, B n ⊆ A n)
    (hf : ∀ n, (B n).Finite) :
    ∃ t : ℕ → X, (∀ n, t n ∈ A n) ∧ x ∈ closure (range t) := by
  choose d hd using fun n ↦ mem_closure_iff.mp (ha n) univ isOpen_univ (mem_univ x)
  by_cases h : ∃ y ∈ ⋃ n, B n, y ⤳ x
  · obtain ⟨y, hy, hyx⟩ := h
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    refine ⟨fun n ↦ if n = i then y else d n, ?_, ?_⟩
    · intro n
      change (if n = i then y else d n) ∈ A n
      split
      · subst n
        exact hs i hi
      exact (hd n).2
    · refine mem_closure_iff.mpr fun U ho hx ↦ ⟨y, hyx.mem_open ho hx, i, ?_⟩
      simp
  obtain ⟨C, hc, hu⟩ := hp fun y hy hyx ↦ h ⟨y, hy, hyx⟩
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

/-- To thin finite selections, Pytkeev families suffice at closure points
outside the closures of all singletons of the given set. -/
theorem strong_of_families
    (hp : ∀ (S : Set X) (x : X), x ∈ closure S → (∀ y ∈ S, ¬ y ⤳ x) →
      ∃ C : ℕ → Set X, (∀ n, C n ⊆ S ∧ (C n).Infinite) ∧
        ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, C n ⊆ U)
    (h : FanTightness .fin X) :
    FanTightness .one X := by
  constructor
  intro x A ha
  obtain ⟨B, hs, hf, hx⟩ := h.out x A ha
  obtain ⟨t, ht, hxt⟩ := thin_of_families (hp _ x hx) ha hs hf
  refine ⟨fun n ↦ {t n}, fun n ↦ singleton_subset_iff.mpr (ht n),
    fun n ↦ CoverGames.Size.allows_singleton _ _, ?_⟩
  exact closure_mono (range_subset_iff.mpr fun n ↦ mem_iUnion.mpr ⟨n, rfl⟩) hxt

/-- In a Pytkeev space, countable fan tightness implies countable strong fan tightness. -/
theorem strong_of_pytkeev [hp : PytkeevSpace X] (h : FanTightness .fin X) :
    FanTightness .one X :=
  strong_of_families (fun S x hx hn ↦ hp.out S x hx fun h ↦ hn x h (specializes_refl x)) h

end TopologyByExample.FanTightness
