/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Cauchy
public import Mathlib.Topology.MetricSpace.Defs
public import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.DenseEmbedding
import Mathlib.Tactic

/-!
# Extending a continuous map on a dense subspace to a Gδ domain

This is the zero-oscillation construction for complete metric codomains.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

/-- A continuous map into a complete metric space extends to a Gδ set containing
its original dense domain. -/
theorem extend_dense_to_gdelta {A B : Type} [TopologicalSpace A] [MetricSpace B]
    [CompleteSpace B] {X : Set A} (hX : Dense X) (f : X → B) (hf : Continuous f) :
    ∃ (S : Set A) (_ : IsGδ S) (hXS : X ⊆ S) (g : S → B), Continuous g ∧
      ∀ x : X, g ⟨x.val, hXS x.property⟩ = f x := by
  let r (n : ℕ) := (1 : ℝ) / (n + 1)
  let U (n : ℕ) : Set A := {u | ∃ W : Set A, IsOpen W ∧ u ∈ W ∧
    ∀ a b : X, a.val ∈ W → b.val ∈ W → dist (f a) (f b) < r n}
  have hU n : IsOpen (U n) := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro u ⟨W, hW, hu, H⟩
    exact ⟨W, fun z hz ↦ ⟨W, hW, hz, H⟩, hW, hu⟩
  let S := ⋂ n, U n
  have hXS : X ⊆ S := by
    intro x hx
    apply mem_iInter.mpr
    intro n
    let x' : X := ⟨x, hx⟩
    have hr : 0 < r n := by dsimp [r]; positivity
    obtain ⟨W, hW, he⟩ := isOpen_induced_iff.mp ((isOpen_ball (x := f x')
      (ε := r n / 2)).preimage hf)
    have hmem : x' ∈ Subtype.val ⁻¹' W := he.symm ▸ (mem_ball_self (half_pos hr))
    refine ⟨W, hW, hmem, fun a b ha hb ↦ ?_⟩
    have ha' : f a ∈ ball (f x') (r n / 2) := (Set.ext_iff.mp he a).mp ha
    have hb' : f b ∈ ball (f x') (r n / 2) := (Set.ext_iff.mp he b).mp hb
    linarith [dist_triangle_right (f a) (f b) (f x'), mem_ball.mp ha', mem_ball.mp hb']
  let i := inclusion hXS
  have hi : IsDenseInducing i := ⟨(Topology.IsEmbedding.inclusion hXS).isInducing,
    (denseRange_inclusion_iff hXS).mpr (by rw [hX.closure_eq]; exact subset_univ _)⟩
  refine ⟨S, IsGδ.iInter_of_isOpen hU, hXS, hi.extend f, hi.continuous_extend ?_, hi.extend_eq hf⟩
  intro s
  apply CompleteSpace.complete
  apply Metric.cauchy_iff.mpr
  refine ⟨Filter.NeBot.map (hi.comap_nhds_neBot s) _, fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨W, hW, hs, H⟩ := mem_iInter.mp s.property n
  let V : Set X := Subtype.val ⁻¹' W
  have hV : V ∈ comap i (𝓝 s) := by
    apply preimage_mem_comap (t := (Subtype.val : S → A) ⁻¹' W)
    exact (hW.preimage continuous_subtypeVal).mem_nhds hs
  refine ⟨f '' V, image_mem_map hV, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  exact (H a b ha hb).trans hn

end TopologyByExample.OpenProblems.Solutions.TbeOp4000
