/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.SumMetric

/-!
# Component traces of the Wijsman hyperspace

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire Metric QagtPartQ2

/-- A closed component trace is allowed to be empty. -/
@[ext] structure State (i : ℕ) where
  /-- The part of the closed set in this component. -/
  carrier : Set (Component i)
  /-- Closedness in the component topology. -/
  closed : IsClosed carrier

/-- Use distance four for the trace that is empty. -/
@[expose] def value {i : ℕ} (s : State i) (x : Component i) : ℝ := by
  classical exact if s.carrier.Nonempty then infDist x s.carrier else 4

instance (i : ℕ) : TopologicalSpace (State i) := induced value inferInstance

/-- The trace in each component. -/
@[expose] def traces (F : VietorisHyperspace Whole) (i : ℕ) : State i :=
  ⟨inc i ⁻¹' F.val, F.property.1.preimage (inc_openEmbedding i).continuous⟩

private theorem recovers (F : VietorisHyperspace Whole) (i : ℕ) (x : Component i) :
    value (traces F i) x = infDist (inc i x) F.val := by
  classical
  by_cases h : (traces F i).carrier.Nonempty
  · simp only [value, h, ↓reduceIte]
    apply le_antisymm
    · apply (le_infDist F.property.2).mpr
      rintro ⟨j, y⟩ hy
      by_cases e : i = j
      · subst j
        rw [show (⟨i, y⟩ : Whole) = inc i y from rfl, dist_inc]
        exact infDist_le_dist_of_mem (show y ∈ (traces F i).carrier from hy)
      · obtain ⟨a, ha⟩ := h
        change _ ≤ dist (inc i x) (inc j y)
        rw [dist_other e]
        exact (infDist_le_dist_of_mem ha).trans ((dist_component_le x a).trans (by norm_num))
    · apply (le_infDist h).mpr
      intro y hy
      rw [← dist_inc i]
      exact infDist_le_dist_of_mem (show inc i y ∈ F.val from hy)
  · simp only [value, h, ↓reduceIte]
    have other {z : Whole} (hz : z ∈ F.val) : dist (inc i x) z = 4 := by
      obtain ⟨j, y⟩ := z
      apply dist_other
      rintro rfl
      exact h ⟨y, hz⟩
    obtain ⟨z, hz⟩ := F.property.2
    exact le_antisymm ((le_infDist F.property.2).mpr fun _ hz ↦ (other hz).ge)
      ((infDist_le_dist_of_mem hz).trans (other hz).le)

/-- The Wijsman topology on the hyperspace of the sum, used locally in this file. -/
local instance instWijsmanTraces : TopologicalSpace (VietorisHyperspace Whole) :=
  wijsmanTopology Whole

/-- The Wijsman topology of the sum is induced by its joint trace map. -/
theorem traces_inducing : IsInducing traces := by
  let phot (s : ∀ i, State i) (x : Whole) := value (s x.1) x.2
  have cv (i : ℕ) : Continuous (value (i := i)) := continuous_induced_dom
  have hphot : Continuous phot := continuous_pi fun x ↦ (continuous_apply x.2).comp
    ((cv x.1).comp (continuous_apply x.1))
  have eq : phot ∘ traces = wijsmanMap Whole := by
    funext F x
    exact (recovers F x.1 x.2).trans
      ((isGLB_infDist F.property.2).csInf_eq (F.property.2.image _)).symm
  have hi : IsInducing (phot ∘ traces) := eq ▸ ⟨rfl⟩
  apply IsInducing.of_comp _ hphot hi
  apply continuous_pi
  intro i
  apply continuous_induced_rng.mpr
  apply continuous_pi
  intro x
  have hc : Continuous (wijsmanMap Whole) := continuous_induced_dom
  exact ((continuous_apply (inc i x)).comp hc).congr fun F ↦
    (congrFun (congrFun eq F) (inc i x)).symm

private theorem realise (s : ∀ i, State i) (hne : ∃ i, (s i).carrier.Nonempty) :
    ∃ F, traces F = s := by
  let A := {x : Whole | x.2 ∈ (s x.1).carrier}
  have closed : IsClosed A := closed_of_traces fun i ↦ (s i).closed
  obtain ⟨i, x, hx⟩ := hne
  exact ⟨⟨A, closed, inc i x, hx⟩, funext fun _ ↦ State.ext rfl⟩

/-- The only absent trace tuple is the all-empty tuple, and the traces are dense. -/
theorem traces_dense : DenseRange traces := by
  rw [DenseRange, dense_iff_inter_open]
  intro U ho ⟨s, hs⟩
  obtain ⟨I, w, hw, sub⟩ := isOpen_pi_iff.mp ho s hs
  let k := I.sup id + 1
  have hk : k ∉ I := fun h ↦ by have := Finset.le_sup (f := id) h; dsimp [k] at *; omega
  let t := Function.update s k (⟨univ, isClosed_univ⟩ : State k)
  have he : (t k).carrier = univ := by simp [t]
  obtain ⟨F, hf⟩ := realise t ⟨k, he ▸ ⟨auxPt none, mem_univ _⟩⟩
  refine ⟨t, sub (fun i hi ↦ ?_), F, hf⟩
  have ne : i ≠ k := fun e ↦ hk (e ▸ (show i ∈ I from hi))
  simpa [t, Function.update_of_ne ne] using (hw i hi).2

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

