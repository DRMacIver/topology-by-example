/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.Words
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Tactic.TypeStar

/-!
# A convergent branch from property α₂

Give each finite word a countably infinite row converging to
the same point. An infinite branch reads one label from each
row it visits. An α₂ amalgamation allows the digit at every
step to avoid any prescribed finite set of labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

variable {X : Type*} [TopologicalSpace X]

/-- Each choice of a digit at every word determines a branch. -/
private def visit (k : Word → ℕ) : ℕ → Word
  | 0 => []
  | n + 1 => visit k n ++ [k (visit k n)]

theorem follow (k : Word → ℕ) : ∃ h : Branch, ∀ n, h n = k (cut h n) := by
  let h (n : ℕ) := k (visit k n)
  have he (n : ℕ) : cut h n = visit k n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [cut, visit, ih]
  exact ⟨h, fun n ↦ congrArg k (he n).symm⟩

/-- A choice at level n comes from the row determined by the
previous n choices. -/
def ConvergentBranch (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∀ f : Word → ℕ → X,
    (∀ w, (range (f w)).Infinite ∧ Alpha.Converges x (range (f w))) →
    ∃ h : Branch, Tendsto (fun n ↦ f (cut h n) (h n)) atTop (𝓝 x)

theorem find_branch (ha : Alpha.Space .two X) : ConvergentBranch X := by
  intro x f hf
  obtain ⟨r, hr⟩ := exists_surjective_nat Word
  obtain ⟨A, -, hc, -, ht, he⟩ := ha.out x (fun i ↦ range (f (r i)))
    (fun i ↦ ⟨countable_range _, hf _⟩) (by intro h; cases h)
  have hi (w : Word) : (range (f w) ∩ A).Infinite := by
    obtain ⟨i, rfl⟩ := hr w
    exact he i
  have := hc.to_subtype
  obtain ⟨e, hin⟩ := Countable.exists_injective_nat A
  have large (w : Word) : ∃ k, ∃ hv : f w k ∈ A, w.length ≤ e ⟨_, hv⟩ := by
    have hb := ((finite_Iio w.length).preimage hin.injOn).image Subtype.val
    obtain ⟨_, ⟨⟨k, rfl⟩, hk⟩, hn⟩ := (hi w).exists_notMem_finite hb
    exact ⟨k, hk, le_of_not_gt fun h ↦ hn ⟨⟨_, hk⟩, h, rfl⟩⟩
  choose k hk hk' using large
  obtain ⟨h, hh⟩ := follow k
  refine ⟨h, tendsto_def.mpr fun U hu ↦ ?_⟩
  have hb := ((ht _ hu).preimage (Subtype.val_injective (p := (· ∈ A))).injOn).image e
  obtain ⟨m, hm⟩ := hb.bddAbove
  filter_upwards [eventually_gt_atTop m] with n hn
  change f (cut h n) (h n) ∈ U
  rw [hh]
  by_contra hu
  have he' := hk' (cut h n)
  rw [cut_length] at he'
  exact hn.not_ge (he'.trans (hm ⟨⟨_, hk _⟩, ⟨hk _, hu⟩, rfl⟩))

end TopologyByExample.BranchHedgehog
