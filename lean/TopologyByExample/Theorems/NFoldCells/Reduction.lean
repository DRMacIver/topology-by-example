/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NFoldCells.Frontier
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Fintype.BigOperators

/-!
# Extracting independent arms from partition obstructions

At each step two parameters that cannot be separated by a low-dimensional
boundary differ in one component. Pass to a frontier in that component,
extract arms there by induction, and then add a further arm in that component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {P X : Type*} [TopologicalSpace P] [CompactSpace P] [T2Space P]
  [CompletelyNormalSpace P] [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {k m : ℕ} {H : Fin k → Set X} {F : Fin k → P → Set X}

/-- A jointly distinguishing family with controlled connected extensions
supports as many independent arms as the number of essential tests.
Here no single bound H i already contains the required m arms. -/
theorem extract (hf : ∀ i, Family (F i))
    (hi : ∀ x y, (∀ i, F i x = F i y) → x = y)
    (hm : 1 ≤ m) (hno : ∀ i, ¬ HasOd (H i) ∅ m)
    (d : ℕ) (K : Set P) (hk : IsClosed K) (hn : ¬ Thin K d)
    (L : Fin k → Set X) (hl : ∀ i, L i ⊆ H i) (hc : ∀ i, Control K (L i) (F i)) :
    ∃ p ∈ K, ∃ r : Fin k → ℕ, (∑ i, r i) = d ∧
      ∀ i, HasOd (L i) (F i p) (r i) := by
  induction d generalizing K L with
  | zero =>
    obtain ⟨p, hp⟩ := nonempty_of_not_thin hn
    exact ⟨p, hp, fun _ ↦ 0, by simp, fun i ↦
      hasOd_zero ((hf i).compact p) ((hf i).connected p) ((hc i).subset p hp)⟩
  | succ d ih =>
    obtain ⟨x, hx, y, hy, hxy, hcut⟩ := exists_no_cut hk hn
    obtain ⟨j, hne⟩ : ∃ j, F j x ≠ F j y := by
      by_contra! h
      exact hxy (hi x y h)
    obtain ⟨T, ht, htc, htn, G, hg, hgc, hle⟩ :=
      (hf j).step (hc j) hk hx hy hcut hne (hno j) (hl j)
    let M := Function.update L j G
    have he : M j = G := Function.update_self ..
    have he' {i} (hij : i ≠ j) : M i = L i := Function.update_of_ne hij ..
    have hmh (i) : M i ⊆ H i := by
      by_cases hij : i = j
      · rw [hij, he]
        exact hg.trans (hl j)
      · rw [he' hij]
        exact hl i
    have hmc (i) : Control T (M i) (F i) := by
      by_cases hij : i = j
      · rwa [hij, he]
      · rw [he' hij]
        exact (hc i).mono ht
    obtain ⟨p, hp, r, hs, hr⟩ := ih T htc htn M hmh hmc
    refine ⟨p, ht hp, fun i ↦ r i + if i = j then 1 else 0, ?_, ?_⟩
    · simp [Finset.sum_add_distrib, hs]
    · intro i
      by_cases hij : i = j
      · subst i
        have hj := hr j
        rw [he] at hj
        simpa using hj.extend hm (hno j) (hl j) hg ((hf j).connected p) (hle p hp)
      · simpa only [ite_eq_right hij, add_zero, he' hij] using hr i

end TopologyByExample.NFoldCells
