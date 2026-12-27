/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailJumps
public import TopologyByExample.Spaces.LeptinTwo
import TopologyByExample.Theorems.LeafBundle006

/-!
# A continuous homomorphic image on the nonmaximal coordinates

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

/-- Read the finite set of all successor changes. -/
def jumpMap (x : Space I) : Leptin.SumSpace (active I) := ⟨_, finite_jumps x⟩

theorem continuous_jumpMap : Continuous (jumpMap (I := I)) := by
  apply continuous_def.mpr
  intro U ho
  refine RankedP.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨K, hk, hs⟩ := basic (ho.mem_nhds (show jumpMap x ∈ U from hx))
  let v (i : active I) := (↑(succ i) : WithTop I)
  refine ⟨_, (hk.image addr).union (hk.image v), fun y hy ↦ hs ?_⟩
  intro i hi
  change (¬(addr i ∈ y.val ↔ v i ∈ y.val)) ↔ ¬(addr i ∈ x.val ↔ v i ∈ x.val)
  rw [hy _ (Or.inl (mem_image_of_mem _ hi)), hy _ (Or.inr (mem_image_of_mem _ hi))]

theorem jumpMap_mul (x y : Space I) :
    (jumpMap (x * y)).val = (jumpMap x).val ∆ (jumpMap y).val := by
  ext i
  change i ∈ jumps (x.val ∆ y.val) ↔ i ∈ jumps x.val ∆ jumps y.val
  simp only [mem_symmDiff, jumps, mem_ofPred_eq]
  tauto

theorem jumpMap_succ (i : active I) : (jumpMap (point (succ i))).val = {i} := by
  apply Subset.antisymm (fun _ h ↦ succ_injective (jumps_tail h))
  exact singleton_subset_iff.mpr
    (fun h ↦ (lt_succ i).not_ge (mem_tail.mp (h.mpr (mem_tail.mpr le_rfl))))

theorem jumpMap_onto : Function.Surjective (jumpMap (I := I)) := by
  have lift (S : Set (active I)) (hs : S.Finite) : ∃ x : Space I, (jumpMap x).val = S := by
    induction S, hs using Set.Finite.induction_on with
    | empty =>
      refine ⟨1, ?_⟩
      change jumps (∅ : Set (WithTop I)) = _
      simp [jumps]
    | @insert i S hi _ ih =>
      obtain ⟨x, hx⟩ := ih
      refine ⟨point (succ i) * x, ?_⟩
      rw [jumpMap_mul, jumpMap_succ, hx]
      ext j
      simp only [mem_symmDiff, mem_singleton_iff, mem_insert_iff]
      by_cases h : j = i
      · simp [h, hi]
      simp [h]
  intro u
  obtain ⟨x, hx⟩ := lift _ (Leptin.finite u)
  exact ⟨x, Row.ext hx⟩

theorem not_two [Uncountable I] : ¬ CoverGames.Wins .point .fin .two (Space I) := by
  have : Uncountable (active I) :=
    aleph0_lt_mk_iff.mp (aleph0_lt_mk.trans_eq (active_card I).symm)
  have hs : Function.Surjective (fun x : Space I ↦ fun _ : Unit ↦ jumpMap x) := by
    intro y
    obtain ⟨x, hx⟩ := jumpMap_onto (y ())
    exact ⟨x, funext fun i ↦ hx⟩
  exact fun h ↦ Leptin.not_two (SatX3.wins_of_surjective
    (continuous_pi fun _ ↦ continuous_jumpMap) hs h)

end TopologyByExample.OrdinalTail
