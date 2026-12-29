/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SparseBranches.SparseCuts
public import TopologyByExample.OpenProblems.Resolved.SparseBranches.Masked

/-!
# Continuity of the generator map at unselected cuts

At a generator different from a tested branch, the entire branch test on
generators is determined by a finite prefix, ending at their first divergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SparseBranches

open TopologicalSpace

open BranchParity

/-- The Boolean generator at a branch. -/
def letter (j : C) : G := Multiplicative.ofAdd (Finsupp.single j 1 : V)

theorem coefficient (j : C) : vec (letter j) = Finsupp.single j 1 := rfl

theorem letter_level (j : C) (n : ℕ) :
    level n (vec (letter j)) = Finsupp.single (node n j) 1 :=
  Finsupp.mapDomain_single

theorem letter_zero {m n : ℕ} {i j a : C} (hm : m ≤ n)
    (hi : node m j ≠ node m i) (ha : node n a = node n i) :
    bit (n + 1) (vec (letter j)) a = 0 := by
  rw [bit, letter_level]
  exact Finsupp.single_eq_of_ne' fun e ↦
    hi ((truncate (hm.trans (Nat.le_succ _)) e).trans (truncate hm ha))

theorem letter_agree {m : ℕ} {i j k : C} (hi : node m j ≠ node m i)
    (he : node m k = node m j) : Agree i (letter k) (letter j) := by
  have hk := he.trans_ne hi
  constructor
  · rw [coefficient, coefficient, Finsupp.single_eq_of_ne' (ne_of_apply_ne _ hk),
      Finsupp.single_eq_of_ne' (ne_of_apply_ne _ hi)]
  · intro n a ha
    rcases lt_or_ge n m with h | h
    · rw [bit, bit, letter_level, letter_level, truncate (Nat.succ_le_of_lt h) he]
    · rw [letter_zero h hk ha, letter_zero h hi ha]

/-- The generator associated with an irrational number. -/
def gen (A : Set P) (x : P) : R (cut '' A) := letter (cut x)

theorem gen_tendsto {X : Type} [TopologicalSpace X] {f : X → P} {x : X} {A : Set P}
    (hc : Continuous f) (h : f x ∈ A → ∀ᶠ y in 𝓝 x, f y = f x) :
    Tendsto (fun y ↦ gen A (f y)) (𝓝 x) (𝓝 (gen A (f x))) := by
  by_cases hx : f x ∈ A
  · exact tendsto_nhds_of_eventually_eq ((h hx).mono fun _ he ↦ congrArg _ he)
  have hp (n : ℕ) : ∀ᶠ y in 𝓝 x, node n (cut (f y)) = node n (cut (f x)) := by
    have ht : Continuous fun y ↦ node n (cut (f y)) :=
      continuous_pi fun i ↦ (continuous_apply i.val).comp (cut_continuous.comp hc)
    exact ht.continuousAt.preimage_mem_nhds (isOpen_discrete _ |>.mem_nhds
      (mem_singleton (node n (cut (f x)))))
  refine tendsto_nhds.mpr fun U hU hu ↦ ?_
  obtain ⟨n, S, hs, hsub⟩ := basic hU hu
  have hall : ∀ᶠ y in 𝓝 x, ∀ i ∈ (S : Set C),
      Agree i (letter (cut (f y))) (letter (cut (f x))) := by
    refine (eventually_all_finite S.finite_toSet).mpr fun i hi ↦ ?_
    have hn : cut (f x) ≠ i := by
      obtain ⟨z, hz, rfl⟩ := hs hi
      exact fun e ↦ hx (cut_injective e ▸ hz)
    obtain ⟨m, hm⟩ := Function.ne_iff.mp hn
    exact (hp (m + 1)).mono fun _ he ↦
      letter_agree (fun h' ↦ hm (congrFun h' ⟨m, Nat.lt_succ_self m⟩)) he
  filter_upwards [hall, hp n] with y hy he
  refine hsub ⟨?_, hy⟩
  intro k hk
  change level k (vec (letter (cut (f y)))) = level k (vec (letter (cut (f x))))
  rw [letter_level, letter_level, truncate hk he]

end TopologyByExample.OpenProblems.Resolved.SparseBranches
