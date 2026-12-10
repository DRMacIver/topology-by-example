/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2247.Window

/-!
# Independent choices of points in finite Wijsman tests

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2247

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 Metric

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanFrame : TopologicalSpace (VietorisHyperspace Y) :=
  wijsmanTopology Y

/-- A closed set hits the image of a test set in the compatible metric. -/
@[expose] def Hits (e : X ≃ₜ Y) (F : VietorisHyperspace Y) (S : Set X) : Prop :=
  ∃ x ∈ S, e x ∈ F.val

/-- Wijsman tests with finitely many independently movable witnesses. -/
structure Frame (e : X ≃ₜ Y) (A : VietorisHyperspace Y) (U : Set (VietorisHyperspace Y))
    (scale : ℝ) where
  /-- Balls in the compatible metric. -/
  balls : Finset (X × ℝ)
  /-- At least one witness will survive. -/
  inhabited : balls.Nonempty
  /-- Centers belong to the current set and radii respect the given scale. -/
  small : ∀ b ∈ balls, e b.1 ∈ A.val ∧ 0 < b.2 ∧ b.2 ≤ scale
  /-- The player's answer. -/
  answer : Set (VietorisHyperspace Y)
  /-- The answer is legal. -/
  legal : IsOpen[wijsmanTopology Y] answer ∧ A ∈ answer ∧ answer ⊆ U
  /-- The answer requires all tests to be hit. -/
  hits : ∀ F ∈ answer, ∀ b ∈ balls, Hits e F (ball b.1 b.2)
  /-- A forced test must contain an entire witness ball. -/
  forces : ∀ S : Set X, (∀ F ∈ answer, Hits e F S) → ∃ b ∈ balls, ball b.1 b.2 ⊆ S
  /-- Closed region enforcing lower bounds. -/
  safe : Set Y
  /-- The region absorbs limits. -/
  closed_safe : IsClosed safe
  /-- All points in an answering set are safe. -/
  inside : ∀ F ∈ answer, F.val ⊆ safe
  /-- Meeting the closures of the balls suffices inside the safe region. -/
  capture : ∀ F : VietorisHyperspace Y, F.val ⊆ safe →
    (∀ b ∈ balls, Hits e F (closure (ball b.1 b.2))) → F ∈ U

private theorem narrow (e : X ≃ₜ Y) {S : Set Y} (hS : IsOpen S)
    {y : Y} (hy : y ∈ S) {s : ℝ} (hs : 0 < s) :
    ∃ r, 0 < r ∧ r ≤ s ∧ closure (ball (e.symm y) r) ⊆ e ⁻¹' S := by
  obtain ⟨t, ht, hsub⟩ := Metric.isOpen_iff.mp (hS.preimage e.continuous) (e.symm y) (by
    simpa using hy)
  refine ⟨min s (t / 2), lt_min hs (by positivity), min_le_left .., ?_⟩
  apply Subset.trans closure_ball_subset_closedBall
  exact (closedBall_subset_ball ((min_le_right ..).trans_lt (by linarith))).trans hsub

/-- Legal moves admit independent finite ball tests at any positive scale. -/
theorem frame_exists (e : X ≃ₜ Y) {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) {s : ℝ} (hs : 0 < s) : Nonempty (Frame e A U s) := by
  classical
  let w := (window_exists hU hA).some
  let J := ↥w.needs
  choose y hy hyO using fun i : J ↦ (w.tests i i.property).2
  choose r hr hrs hsub using fun i : J ↦ narrow e
    ((w.tests i i.property).1.inter w.room_nhds.1) ⟨hyO i, w.room_nhds.2 (hy i)⟩ hs
  let b (i : J) : X × ℝ := (e.symm (y i), r i)
  let B := Finset.univ.image b
  let W := w.lower ∩ ⋂ i : J, {F : VietorisHyperspace Y | Hits e F (ball (b i).1 (b i).2)}
  have hmem (i : J) : b i ∈ B := Finset.mem_image_of_mem b (Finset.mem_univ i)
  have htest {F : VietorisHyperspace Y} (h : F ∈ W) (i : J) :
      Hits e F (ball (b i).1 (b i).2) := mem_iInter.mp h.2 i
  have inside {F : VietorisHyperspace Y} (h : F ∈ W) := w.inside F h.1
  have capture (F : VietorisHyperspace Y) (h : F.val ⊆ w.safe)
      (ht : ∀ z ∈ B, Hits e F (closure (ball z.1 z.2))) : F ∈ U := by
    apply w.capture F h
    intro S hS
    let i : J := ⟨S, hS⟩
    obtain ⟨x, hx, hF⟩ := ht (b i) (hmem i)
    exact ⟨e x, hF, (hsub i hx).1⟩
  obtain ⟨O, hO⟩ := w.inhabited
  let i₀ : J := ⟨O, hO⟩
  refine ⟨⟨B, ⟨_, hmem i₀⟩, ?_, W, ⟨?_, ?_, ?_⟩, ?_, ?_, w.safe, w.closed_safe,
    fun _ h ↦ inside h, capture⟩⟩
  · intro z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    exact ⟨by simpa [b] using hy i, hr i, hrs i⟩
  · apply w.neighborhood.1.inter (isOpen_iInter_of_finite fun i ↦ ?_)
    convert open_hits (e.isOpenMap _ (isOpen_ball (x := (b i).1) (ε := (b i).2))) using 1
    ext F
    simp only [mem_ofPred_eq, Hits, Set.Nonempty, mem_inter_iff, mem_image]
    aesop
  · refine ⟨w.neighborhood.2, mem_iInter.mpr fun i ↦ ⟨(b i).1, mem_ball_self (hr i), ?_⟩⟩
    simpa [b] using hy i
  · intro F h
    apply capture F (inside h)
    intro z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨x, hx, hxF⟩ := htest h i
    exact ⟨x, subset_closure hx, hxF⟩
  · intro F h z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    exact htest h i
  · intro S hf
    by_contra! hn
    choose p hp hpS using fun i : J ↦ not_subset.mp (hn (b i) (hmem i))
    let F : VietorisHyperspace Y :=
      ⟨range (fun i ↦ e (p i)), (finite_range _).isClosed, ⟨_, i₀, rfl⟩⟩
    have hF : F ∈ W := by
      refine ⟨w.free F ?_, mem_iInter.mpr fun i ↦ ⟨p i, hp i, i, rfl⟩⟩
      rintro _ ⟨i, rfl⟩
      exact (hsub i (subset_closure (hp i))).2
    obtain ⟨x, hx, i, he⟩ := hf F hF
    exact hpS i (e.injective he ▸ hx)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247

