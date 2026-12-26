/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingSupportOpens
public import TopologyByExample.Spaces.CpBoolExamples
import all TopologyByExample.Spaces.OscillatingSupports

/-!
# A pointwise function space inside the oscillating supports

Read the values on a Cantor set of codes at rank zero. A continuous
section is obtained by changing a single rank of a fixed baseline.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingSupports

private def extract (q : Code) (n : ℕ) : Bool := q (n, false, 0)

private def repeatBits (u : ℕ → Bool) : Code := fun d ↦ u d.1

private def restriction (x : Space) : CpBoolCantor.Space :=
  ⟨⟨fun u ↦ x.val (⊥, repeatBits u),
    (continuous_bottom x).comp (continuous_pi fun d ↦ continuous_apply d.1)⟩⟩

open Classical in
private theorem extend_functions (α : Ω) (f : CpBoolCantor.Space) :
    ∃ x : Space, ∀ d : Label, x.val d =
      if d ∈ earlier α then (if d.1 = ⊥ then f.toFun (extract d.2) else base α d)
      else false := by
  have hc : Continuous extract := continuous_pi fun n ↦ continuous_apply (n, false, 0)
  obtain ⟨a, ha, hv, he⟩ := modify_ranks α (finite_singleton ⊥)
    (fun _ q ↦ f.toFun (extract q)) (fun _ ↦ f.toContinuousMap.continuous.comp hc)
  refine ⟨pt a hv, fun d ↦ ?_⟩
  change row a d = _
  by_cases hd : d ∈ earlier α
  · simp only [row, hd, hd.2, ↓reduceIte, he d hd, mem_singleton_iff]
  rw [ite_eq_right hd]
  by_cases h : Valid d
  · have hle : a.1 ≤ d.1 := ha.trans_le (not_lt.mp fun h' ↦ hd ⟨h', h⟩)
    simp only [row, h, ↓reduceIte, above hle]
  simp [row, h]

/-- The Boolean function space of the Cantor set is a retract. -/
theorem function_retract :
    ∃ (i : CpBoolCantor.Space → Space) (p : Space → CpBoolCantor.Space),
      Continuous i ∧ Continuous p ∧ Function.LeftInverse p i := by
  obtain ⟨α, ha⟩ := exists_gt (⊥ : Ω)
  choose i hi using extend_functions α
  refine ⟨i, restriction, ?_, ?_, ?_⟩
  · apply continuous_induced_rng.mpr
    apply continuous_pi
    intro d
    change Continuous (fun f ↦ (i f).val d)
    simp only [hi]
    split_ifs
    · exact (continuous_apply _).comp PointwiseFunctionSpace.isEmbedding_toFun.continuous
    all_goals exact continuous_const
  · apply continuous_induced_rng.mpr
    exact continuous_pi fun u ↦
      (continuous_apply (⊥, repeatBits u)).comp continuous_subtypeVal
  intro f
  apply PointwiseFunctionSpace.isEmbedding_toFun.injective
  funext u
  change (i f).val (⊥, repeatBits u) = f.toFun u
  have hm : (⊥, repeatBits u) ∈ earlier α := ⟨ha, valid_bottom _⟩
  rw [hi, ite_eq_left hm, ite_eq_left rfl]
  rfl

end TopologyByExample.OscillatingSupports
