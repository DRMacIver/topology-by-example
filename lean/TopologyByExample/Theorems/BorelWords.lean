/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelSequencesCantor
import all TopologyByExample.Theorems.BorelSequencesCantor
import Mathlib.Topology.Instances.CantorSet

/-!
# Strong measure zero in products of countable alphabets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.SelectionPrinciples.BorelConjecture

/-- In a sequence space over a countable alphabet, strong measure zero
for the usual prefix metric implies countability under Borel's conjecture. -/
theorem countable_of_prefixes {ι : Type*} [Countable ι] (h : BorelConjecture)
    {X : Set (ℕ → ι)} (hx : ∀ m : ℕ → ℕ, ∃ c : ℕ → ℕ → ι,
      ∀ x ∈ X, ∃ n, ∀ k < m n, x k = c n k) : X.Countable := by
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat ι
  let u (a : ℕ → Bool) := (cantorSetHomeomorphNatToBool.symm a).val
  have hu : Continuous u := continuous_subtypeVal.comp cantorSetHomeomorphNatToBool.symm.continuous
  have hinj : Injective u := Subtype.val_injective.comp cantorSetHomeomorphNatToBool.symm.injective
  let g (x : ℕ → ι) := u (bits (i ∘ x))
  have hg : Injective g := fun x y e ↦
    funext fun k ↦ hi (congrFun (bits_injective (hinj e)) k)
  apply countable_of_injective_of_countable_image hg.injOn
  apply h
  intro ε hε
  choose m hm using fun n ↦ small_cylinders u hu (hε n)
  obtain ⟨c, hc⟩ := hx (fun n ↦ m n + 1)
  refine ⟨g ∘ c, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨n, hn⟩ := hc x hx
  refine mem_iUnion.mpr ⟨n, Metric.mem_ball.mpr (hm n _ _ ?_)⟩
  intro k hk
  simp only [bits, comp_apply, hn _ (Nat.lt_succ_of_le ((Nat.unpair_left_le k).trans hk))]

end TopologyByExample.SelectionPrinciples.BorelConjecture
