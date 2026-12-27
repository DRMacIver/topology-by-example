/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerScores

/-!
# Slow common growth for countably many functions

Choose a stage at which all functions in a finite initial segment
attain the corresponding bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Tree

open Set Filter Function


theorem slow_growth {I : Type} [Countable I] (F : I → ℕ → ℕ)
    (h : ∀ i, Tendsto (F i) atTop atTop) :
    ∃ g : ℕ → ℕ, Tendsto g atTop atTop ∧ ∀ i, ∀ᶠ n in atTop, g n ≤ F i n := by
  classical
  obtain ⟨e, he⟩ := exists_injective_nat I
  let P (n m : ℕ) := ∀ i, e i ≤ m → m ≤ F i n
  let g : ℕ → ℕ := fun n ↦ Nat.findGreatest (P n) n
  have hg : Tendsto g atTop atTop := by
    refine tendsto_atTop.mpr fun m ↦ ?_
    have hf := (finite_Iic m).preimage he.injOn
    have hm : ∀ᶠ n in atTop, ∀ i ∈ e ⁻¹' Iic m, m ≤ F i n :=
      hf.eventually_all.mpr fun i _ ↦ (h i).eventually (eventually_ge_atTop m)
    filter_upwards [eventually_ge_atTop m, hm] with n hn hn'
    exact Nat.le_findGreatest hn hn'
  refine ⟨g, hg, fun i ↦ ?_⟩
  filter_upwards [hg.eventually (eventually_ge_atTop (e i))] with n hn
  have hp : P n (g n) :=
    Nat.findGreatest_spec (Nat.zero_le n) (show P n 0 from fun _ _ ↦ Nat.zero_le _)
  exact hp i hn

end TopologyByExample.GammaTowers.Tree
