/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSignals
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Adjusting a discrete array of samples

Disjoint neighbourhoods allow independent changes on all the samples.
Continuity away from the neighbourhoods follows because, for each
positive tolerance, only finitely many changes exceed that tolerance.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CpSignals

variable {X : Type} [TopologicalSpace X] [T35Space X]

public theorem patch {I : Type} (p : I → X) (hi : Injective p) (U : X → Set X)
    (ho : ∀ x ∈ range p, IsOpen (U x) ∧ x ∈ U x) (hd : (range p).PairwiseDisjoint U)
    (δ : I → ℝ) (hδ : ∀ ε > 0, {i | ε ≤ |δ i|}.Finite)
    {F : Set X} (hf : F.Finite) :
    ∃ g : CpSpace X, (∀ i, g.val (p i) = δ i) ∧ ∀ x ∈ F, x ∉ range p → g.val x = 0 := by
  classical
  let V (i : I) := U (p i) \ (F \ range p)
  have hv (i : I) : IsOpen (V i) ∧ p i ∈ V i := by
    obtain ⟨hu, hp⟩ := ho (p i) (mem_range_self i)
    exact ⟨hu.sdiff (hf.sdiff.isClosed), hp, fun h ↦ h.2 (mem_range_self i)⟩
  have unique {x : X} {i j : I} (hi' : x ∈ V i) (hj' : x ∈ V j) : i = j := by
    apply hi
    by_contra ne
    exact disjoint_left.mp (hd (mem_range_self i) (mem_range_self j) ne) hi'.1 hj'.1
  choose v hc hz he using fun i ↦
    CompletelyRegularSpace.completely_regular_isOpen (p i) (V i) (hv i).1 (hv i).2
  let w (i : I) (x : X) := δ i * (1 - (v i x).val)
  have hw (i : I) : Continuous (w i) :=
    continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hc i)))
  have hw₀ (i : I) (x : X) (hx : x ∉ V i) : w i x = 0 := by
    have h : v i x = 1 := he i hx
    simp [w, h]
  have hw₁ (i : I) (x : X) : |w i x| ≤ |δ i| := by
    unfold w
    rw [abs_mul, abs_of_nonneg (sub_nonneg.mpr (v i x).property.2)]
    exact mul_le_of_le_one_right (abs_nonneg _) (sub_le_self _ (v i x).property.1)
  let g (x : X) := if h : ∃ i, x ∈ V i then w h.choose x else 0
  have eq {x : X} {i : I} (hx : x ∈ V i) : g x = w i x := by
    have h : ∃ j, x ∈ V j := ⟨i, hx⟩
    unfold g
    rw [dite_eq_left h, unique h.choose_spec hx]
  have hgc : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases h : ∃ i, x ∈ V i
    · obtain ⟨i, hi'⟩ := h
      exact (hw i).continuousAt.congr (EventuallyEq.symm
        (((hv i).1.eventually_mem hi').mono fun _ hy ↦ eq hy))
    · rw [ContinuousAt, Metric.tendsto_nhds]
      intro ε hε
      have hfinite : ∀ᶠ y in 𝓝 x, ∀ i ∈ {j | ε ≤ |δ j|}, |w i y| < ε := by
        refine (eventually_all_finite (hδ ε hε)).mpr fun i _ ↦ ?_
        have h₀ : |w i x| < ε := by rw [hw₀ i x (fun hi' ↦ h ⟨i, hi'⟩), abs_zero]; exact hε
        exact (hw i).abs.continuousAt.eventually (gt_mem_nhds h₀)
      filter_upwards [hfinite] with y hy
      have h₀ : g x = 0 := dite_eq_right h
      rw [Real.dist_eq, h₀, sub_zero]
      by_cases hy' : ∃ i, y ∈ V i
      · obtain ⟨i, hi'⟩ := hy'
        rw [eq hi']
        rcases lt_or_ge (|δ i|) ε with hlt | hge
        · exact (hw₁ i y).trans_lt hlt
        · exact hy i hge
      · rw [show g y = 0 from dite_eq_right hy', abs_zero]
        exact hε
  refine ⟨⟨g, hgc⟩, ?_, ?_⟩
  · intro i
    change g (p i) = _
    rw [eq (hv i).2]
    simp [w, hz i]
  · intro x hx hx'
    exact dite_eq_right (by rintro ⟨i, hi'⟩; exact hi'.2 ⟨hx, hx'⟩)

end TopologyByExample.OpenProblems.Resolved.CpSignals
