/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Preserving
public import TopologyByExample.Theorems.UnknotGroup
public import Mathlib.Topology.ContinuousMap.Compact

/-!
# Density of homeomorphisms preserving all composants

Use the compact-open topology on both the map and its inverse. A single
open condition on the graph controls the two uniform distances.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension
open Unknot

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]

/-- Uniform approximation in both directions by a composant-preserving homeomorphism. -/
theorem approximate (hn : HasNestedSubcontinua X) (hf : FineChains X)
    (u : X ≃ₜ X) {ε : ℝ} (hε : 0 < ε) :
    ∃ v : X ≃ₜ X, dist (directions v) (directions u) < ε ∧ ∀ x, v x ∈ composant x := by
  let R := {p : X × X | dist p.2 (u p.1) < ε} ∩ {p : X × X | dist p.1 (u.symm p.2) < ε}
  have ho : IsOpen R :=
    (isOpen_lt (continuous_snd.dist (u.continuous.comp continuous_fst)) continuous_const).inter
      (isOpen_lt (continuous_fst.dist (u.symm.continuous.comp continuous_snd)) continuous_const)
  have hu (x : X) : (x, u x) ∈ R := by simp [R, hε]
  obtain ⟨v, q, -, hq, hv, hr⟩ := approximate_by_level hn hf u ho hu
  refine ⟨v, ?_, fun x ↦ ⟨q x, (q x).isCompact, (hq x).2.1.2, (hq x).2.2,
    (hq x).1, ?_⟩⟩
  · rw [Prod.dist_eq, max_lt_iff]
    refine ⟨(ContinuousMap.dist_lt_iff hε).mpr fun x ↦ (hr x).1,
      (ContinuousMap.dist_lt_iff hε).mpr fun y ↦ ?_⟩
    have h : dist (v.symm y) (u.symm (v (v.symm y))) < ε := (hr (v.symm y)).2
    rwa [v.apply_symm_apply] at h
  · rw [← hv x]
    exact (hq _).1

/-- Brechner's density statement, with setwise preservation of every composant. -/
theorem dense_preserving (hn : HasNestedSubcontinua X) (hf : FineChains X) :
    Dense {v : X ≃ₜ X | ∀ x, v '' composant x = composant x} := by
  intro u
  rw [inducing_directions.closure_eq_preimage_closure_image, mem_preimage, Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨v, hv, hp⟩ := approximate hn hf u hε
  exact ⟨directions v, ⟨v, image_composant hn v hp, rfl⟩, (dist_comm _ _).trans_lt hv⟩

end TopologyByExample.FibreInterpolation
