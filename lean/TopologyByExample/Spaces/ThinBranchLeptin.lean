/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchPaths
public import TopologyByExample.Spaces.LeptinTwo
import TopologyByExample.Theorems.LeafBundle006

/-!
# The Leptin group on the letters as a retract

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP CoverGames

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

/-- The node corresponding to a single letter. -/
def single (i : I) : Node I := seg (fun _ ↦ i) 1

omit [Nonempty I] in
theorem single_inj : Function.Injective (single (I := I)) :=
  fun _ _ he ↦ seg_eq.mp he 0 Nat.zero_lt_one

theorem leptin (B : Set (ℕ → I)) :
    ∃ (p : Space B → Leptin.SumSpace I) (s : Leptin.SumSpace I → Space B),
      Continuous p ∧ Continuous s ∧ Function.LeftInverse p s := by
  let p (x : Space B) : Leptin.SumSpace I :=
    ⟨single ⁻¹' x.val, ((finite_level x 1).preimage single_inj.injOn).subset
      fun _ h ↦ ⟨h, rfl⟩⟩
  let s (y : Leptin.SumSpace I) : Space B := ⟨single '' y.val,
    finite_mem ((Leptin.finite y).image _)⟩
  refine ⟨p, s, continuous_def.mpr ?_, continuous_def.mpr ?_,
    fun y ↦ Row.ext (Set.preimage_image_eq _ single_inj)⟩
  · intro U ho
    refine isOpen_iff.mpr fun x hx ↦ ?_
    obtain ⟨K, hk, hs⟩ := isOpen_iff.mp ho (p x) hx
    exact ⟨_, hk.image single, fun y hy ↦ hs fun i hi ↦ hy _ (mem_image_of_mem single hi)⟩
  intro U ho
  refine isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨K, hk, hs⟩ := isOpen_iff.mp ho (s x) hx
  refine ⟨_, hk.preimage single_inj, fun y hy ↦ hs fun t ht ↦ ?_⟩
  exact ⟨fun ⟨i, hi, he⟩ ↦ ⟨i, (hy i (show single i ∈ K from he.symm ▸ ht)).mp hi, he⟩,
    fun ⟨i, hi, he⟩ ↦ ⟨i, (hy i (show single i ∈ K from he.symm ▸ ht)).mpr hi, he⟩⟩

theorem not_two [Uncountable I] : ¬ Wins .point .fin .two (Space B) := by
  obtain ⟨p, s, hp, _, he⟩ := leptin B
  have hs : Function.Surjective (fun x : Space B ↦ fun _ : Unit ↦ p x) := by
    intro y
    exact ⟨s (y ()), funext fun i ↦ he (y i)⟩
  exact fun h ↦ Leptin.not_two (SatX3.wins_of_surjective (continuous_pi fun _ ↦ hp) hs h)

end TopologyByExample.ThinBranch
