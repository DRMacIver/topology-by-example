/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Pointwise
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# A finite-vector description of strong neighborhoods

Test against one positive tolerance on a finite family of vectors.
This form works unchanged on every subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.Oscillation.Strong

universe u v w z

open TopologicalSpace

variable {𝕜 : Type u} [NormedField 𝕜] {E : Type v} [NormedAddCommGroup E]
  [NormedSpace 𝕜 E] {ι : Type w}

theorem finite_test {D : Type*} [TopologicalSpace D] {a : D → E ≃ₗᵢ[𝕜] E}
    (ha : IsEmbedding a) {d : D} {U : Set D} (hu : U ∈ 𝓝 d) :
    ∃ (F : Finset E) (ε : ℝ), 0 < ε ∧ ∀ b, (∀ x ∈ F, ‖a b x - a d x‖ < ε) → b ∈ U := by
  have hi := evaluation_embedding.comp ha
  rw [hi.isInducing.nhds_eq_comap, mem_comap] at hu
  obtain ⟨V, hv, hs⟩ := hu
  rw [nhds_pi] at hv
  obtain ⟨⟨I, r⟩, ⟨hI, hr⟩, he⟩ := (hasBasis_pi
    (fun x : E ↦ Metric.nhds_basis_ball (x := a d x))).mem_iff.mp hv
  have hp : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x ∈ I, ε < r x :=
    hI.eventually_all.mpr fun x hx ↦ mem_nhdsWithin_of_mem_nhds (gt_mem_nhds (hr x hx))
  obtain ⟨ε, hε, hδ⟩ := (hp.and self_mem_nhdsWithin).exists
  refine ⟨hI.toFinset, ε, hδ, fun b hb ↦ hs (he ?_)⟩
  intro x hx
  exact Metric.mem_ball.mpr ((dist_eq_norm _ _).trans_lt
    ((hb x (hI.mem_toFinset.mpr hx)).trans (hε x hx)))

theorem subgroup_test (S : Subgroup (E ≃ₗᵢ[𝕜] E)) {U : Set S} (hu : U ∈ 𝓝 1) :
    ∃ (F : Finset E) (ε : ℝ), 0 < ε ∧
      ∀ b : S, (∀ x ∈ F, ‖b.val x - x‖ < ε) → b ∈ U :=
  finite_test (a := (Subtype.val : S → E ≃ₗᵢ[𝕜] E)) IsEmbedding.subtypeVal hu

end TopologyByExample.Banach.Oscillation.Strong
