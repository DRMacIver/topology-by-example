/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottPairs
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Theorems.ScottPairs
import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Compact-open homeomorphisms of the continuum power of the Sierpiński space

A homeomorphism preserves nonempty intersections in the specialisation order.
This gives open coordinate tests for both forward and inverse evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SierpinskiPower

private def orderEquiv (e : Space ≃ₜ Space) : Space ≃o Space where
  toEquiv := e.toEquiv
  map_rel_iff' := by
    intro x y
    change (∀ i, e x i → e y i) ↔ ∀ i, x i → y i
    rw [← spec, ← spec, Homeomorph.specLE_iff e]

private theorem overlap (x y : Space) :
    (∃ i, x i ∧ y i) ↔ x ⊓ y ≠ ⊥ := by
  constructor
  · rintro ⟨i, h⟩ he
    exact (congrFun he i).mp h
  · intro h
    by_contra hn
    exact h (funext fun i ↦ propext ⟨fun hi ↦ hn ⟨i, hi⟩, False.elim⟩)

private theorem overlap_map (e : Space ≃ₜ Space) (x y : Space) :
    (∃ i, e x i ∧ e y i) ↔ ∃ i, x i ∧ y i := by
  rw [overlap, overlap]
  let g := orderEquiv e
  change g x ⊓ g y ≠ ⊥ ↔ x ⊓ y ≠ ⊥
  rw [← map_inf, ← map_bot g, g.injective.ne_iff, map_bot]

private def atom (i : Set ℕ) : Space := fun j ↦ j = i

private theorem inverse_test (e : Space ≃ₜ Space) (x : Space) (i : Set ℕ) :
    e.symm x i ↔ ∃ j, e (atom i) j ∧ x j := by
  have h := overlap_map e (atom i) (e.symm x)
  simpa [atom] using h.symm

private theorem forward_test (e : Space ≃ₜ Space) (x : Space) (i : Set ℕ) :
    e x i ↔ ∃ j, e (atom j) i ∧ x j := by
  have he (j : Set ℕ) : e.symm (atom i) j ↔ e (atom j) i := by
    simpa [atom] using inverse_test e (atom i) j
  simpa only [Homeomorph.symm_symm, he] using inverse_test e.symm x i

/-- Use the compact-open topology for the evaluation tests below. -/
local instance : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space

private theorem fixed_test (i j : Set ℕ) :
    IsOpen {p : (Space ≃ₜ Space) × Space | p.1 (atom i) j} := by
  have h : Continuous (fun e : Space ≃ₜ Space ↦ e.toContinuousMap) := continuous_induced_dom
  have he : Continuous (fun f : C(Space, Space) ↦ f (atom i)) := continuous_eval_const _
  exact continuous_Prop.mp ((continuous_apply j).comp (he.comp (h.comp continuous_fst)))

private theorem forward :
    Continuous (fun p : (Space ≃ₜ Space) × Space ↦ p.1 p.2) := by
  refine continuous_pi fun i ↦ continuous_Prop.mpr ?_
  have h : {p : (Space ≃ₜ Space) × Space | p.1 p.2 i} =
      {p | ∃ j, p.1 (atom j) i ∧ p.2 j} := by
    ext p
    exact forward_test p.1 p.2 i
  rw [h]
  simp only [ofPred_exists, ofPred_and]
  exact isOpen_iUnion fun j ↦ (fixed_test j i).inter
    (continuous_Prop.mp ((continuous_apply j).comp continuous_snd))

private theorem inverse :
    Continuous (fun p : (Space ≃ₜ Space) × Space ↦ p.1.symm p.2) := by
  refine continuous_pi fun i ↦ continuous_Prop.mpr ?_
  simp only [inverse_test, ofPred_exists, ofPred_and]
  exact isOpen_iUnion fun j ↦ (fixed_test i j).inter
    (continuous_Prop.mp ((continuous_apply j).comp continuous_snd))

/-- Joint continuity of forward and inverse evaluation gives both group laws. -/
theorem compactOpen : CompactOpenHomeoGroup Space := by
  constructor
  · rw [continuous_induced_rng]
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact forward.comp (continuous_fst.snd.prodMk
      (forward.comp (continuous_fst.fst.prodMk continuous_snd)))
  · rw [continuous_induced_rng]
    exact ContinuousMap.continuous_of_continuous_uncurry _ inverse

end TopologyByExample.SierpinskiPower
