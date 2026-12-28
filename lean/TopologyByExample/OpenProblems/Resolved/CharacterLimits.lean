/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.SolenoidFiber
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Pointwise sequential limits of characters

A sequence of continuous circle characters on a compact group has
continuous pointwise limit whenever it has a pointwise limit. On one
open set, all sufficiently late terms land in a common small closed
ball by the Baire theorem. Translating back to zero gives continuity.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Solenoid

open TopologicalSpace

/-- Pointwise limits of a sequence of continuous characters on a
compact group are continuous characters. -/
theorem limit_character {E : Type} [AddGroup E] [TopologicalSpace E] [IsTopologicalAddGroup E]
    [CompactSpace E] (f : ℕ → E →+ T) (hf : ∀ n, Continuous (f n)) (g : E → T)
    (hg : ∀ x, Tendsto (fun n ↦ f n x) atTop (𝓝 (g x))) :
    ∃ φ : E →+ T, Continuous φ ∧ ∀ x, φ x = g x := by
  let φ := addMonoidHomOfTendsto g f (tendsto_pi_nhds.mpr hg)
  refine ⟨φ, ?_, fun _ ↦ rfl⟩
  apply continuous_of_continuousAt_zero φ
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  have h3 : 0 < ε / 3 := by linarith
  let c : ℕ → T := denseSeq T
  let F : ℕ × ℕ → Set E := fun i ↦ {x | ∀ n ≥ i.1, dist (f n x) (c i.2) ≤ ε / 3}
  have hc : ∀ i, IsClosed (F i) := by
    intro i
    simp only [F, ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_le ((hf n).dist continuous_const) continuous_const
  have hu : ⋃ i, F i = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨k, hk⟩ := (denseRange_denseSeq T).exists_dist_lt (g x) h3
    have hm : Metric.ball (c k) (ε / 3) ∈ 𝓝 (g x) :=
      Metric.isOpen_ball.mem_nhds hk
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((hg x).eventually hm)
    exact mem_iUnion.mpr ⟨(N, k), fun n hn ↦ (Metric.mem_ball.mp (hN n hn)).le⟩
  obtain ⟨i, x, hx⟩ := nonempty_interior_of_iUnion_of_closed hc hu
  have hsmall {z : E} (hz : z ∈ F i) : dist (φ z) (c i.2) ≤ ε / 3 := by
    apply le_of_tendsto ((hg z).dist tendsto_const_nhds)
    exact eventually_atTop.mpr ⟨i.1, hz⟩
  have ht : Tendsto (fun y : E ↦ y + x) (𝓝 0) (𝓝 x) := by
    have ha : Continuous (fun y : E ↦ y + x) := continuous_id.add continuous_const
    simpa only [zero_add] using ha.tendsto (0 : E)
  filter_upwards [ht.eventually (mem_interior_iff_mem_nhds.mp hx)] with y hy
  rw [map_zero]
  have he : dist (φ (y + x)) (φ x) = dist (φ y) 0 := by
    rw [map_add, ← dist_add_right (φ y) 0 (φ x), zero_add]
  rw [← he]
  exact (dist_triangle_right _ _ (c i.2)).trans_lt
    ((add_le_add (hsmall hy) (hsmall (interior_subset hx))).trans_lt (by linarith))

end TopologyByExample.OpenProblems.Resolved.Solenoid
