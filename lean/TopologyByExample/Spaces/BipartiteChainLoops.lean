/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BipartiteChain
public import TopologyByExample.Theorems.PseudocircleRetractions
import Mathlib.Tactic.TypeStar

/-!
# Independent loops along a chain of bipartite orders

Each bipartite block retracts onto a pseudocircle. The maximal points
marked by the retractions form a locally finite family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BipartiteChain

open Space Pseudocircle

private theorem joined_of_le {x y : Space} (h : x ≤ y) : Joined x y :=
  ((Topology.IsUpperSet.specializes_iff_le.mpr h).joinedIn (mem_univ _) (mem_univ _)).joined.symm

private theorem joined_high (n : ℕ) : Joined (high 0) (high n) := by
  induction n with
  | zero => exact Joined.refl _
  | succ n ih =>
    have hl : low n 0 ≤ high n := Or.inr (Or.inl rfl)
    have hr : low n 0 ≤ high (n + 1) := Or.inr (Or.inr rfl)
    exact ih.trans ((joined_of_le hl).symm.trans (joined_of_le hr))

private theorem joined (x : Space) : Joined (high 0) x := by
  cases x with
  | high n => exact joined_high n
  | low n i =>
    have hl : low n i ≤ high n := Or.inr (Or.inl rfl)
    exact (joined_high n).trans (joined_of_le hl).symm

/-- Every point is joined to the first maximal point. -/
theorem pathConnected : PathPreconnectedSpace Space :=
  ⟨fun x y ↦ (joined x).symm.trans (joined y)⟩

private def circle (n : ℕ) : Pseudocircle → Space
  | a₀ => low n 0
  | a₁ => low n 1
  | b₀ => high n
  | b₁ => high (n + 1)

private def retract (n : ℕ) : Space → Pseudocircle
  | low m i => if m = n ∧ i.val = 0 then a₀ else a₁
  | high m => if m = n then b₀ else b₁

private theorem circle_mono (n : ℕ) : Monotone (circle n) := by
  rintro x y (rfl | h)
  · exact le_rfl
  cases x <;> cases y <;> simp [IsLow] at h
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)
  · exact Or.inr (Or.inl rfl)
  exact Or.inr (Or.inr rfl)

private theorem retract_mono (n : ℕ) : Monotone (retract n) := by
  rintro x y (rfl | h)
  · exact le_rfl
  cases x <;> cases y <;> try contradiction
  simp only [retract]
  split <;> split <;> decide

/-- A finite list of loops misses the marked upper points in all late
blocks and cannot generate the fundamental group. -/
theorem not_finitelyGenerated : ¬ FinitelyGeneratedFundamentalGroupSpace Space := by
  refine PseudocircleRetractions.not_finitelyGenerated (high 0)
    (fun n ↦ ⟨retract n, Topology.IsUpperSet.monotone_iff_continuous.mp (retract_mono n)⟩)
    (fun n ↦ ⟨circle n, Topology.IsUpperSet.monotone_iff_continuous.mp (circle_mono n)⟩)
    (fun n a ↦ ?_) (fun n ↦ joined _) high (fun n z h ↦ ?_) fun z ↦ ?_
  · change retract n (circle n a) = a
    cases a <;> simp [retract, circle]
  · change retract n z = b₀ at h
    cases z with
    | low m i => simp only [retract] at h; split at h <;> contradiction
    | high m =>
      simp only [retract] at h
      split at h
      · exact congrArg high ‹m = n›
      contradiction
  exact ⟨Ici z, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici z),
    self_mem_Ici, (finite_above z).preimage
      (show Function.Injective high from fun _ _ h ↦ high.inj h).injOn⟩

end TopologyByExample.BipartiteChain
