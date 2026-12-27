/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinPartition
public import TopologyByExample.Spaces.CDHBernsteinRigid
public import Mathlib.Topology.Algebra.Module.PerfectSpace
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# Rigid and countable dense homogeneous Bernstein examples

Both constructions apply to the real line and to the real plane.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal

/-- One side of a Bernstein partition. -/
abbrev Color (V : Type) [TopologicalSpace V] := {X : Set V // Bernstein X}

variable (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
  [SeparableSpace V] [Nontrivial V]

/-- A Bernstein color with both sides rigid, constructed in ZFC. -/
noncomputable def fixed : Color V := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  exact ⟨(rigid_partition (V := V)).choose, (rigid_partition (V := V)).choose_spec.1⟩

theorem fixed_rigid : RigidSpace (fixed V).val := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  exact (rigid_partition (V := V)).choose_spec.2.1

/-- A Bernstein color with ambient matches for all its countable dense sets. -/
noncomputable def flexible (ch : continuum.{0} = ℵ₁) : Color V :=
  ⟨(partition (V := V) ch).choose, (partition (V := V) ch).choose_spec.1⟩

theorem flexible_matched (ch : continuum.{0} = ℵ₁) : Matched (flexible V ch).val :=
  (partition (V := V) ch).choose_spec.2.2.2.1

theorem higher_plane : 1 < Module.rank ℝ (ℝ × ℝ) := by
  rw [rank_prod', CommSemiring.rank_self]
  rw [one_add_one_eq_two]
  exact one_lt_two

/-- A subspace of a line admits an embedding into the real line. -/
theorem embeds_line {W : Type} [TopologicalSpace W] (A : Color W)
    (he : Nonempty (W ≃ₜ ℝ)) : EmbeddableInRealLine A.val := by
  obtain ⟨e⟩ := he
  exact ⟨e ∘ Subtype.val, e.isEmbedding.comp IsEmbedding.subtypeVal⟩

/-- Realizing a pair by an ambient match suffices for countable dense homogeneity. -/
theorem cdh (A : Color V) (h : Matched A.val) : CountableDenseHomogeneousSpace A.val := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  exact h.cdh A.property.dense

end TopologyByExample.CDHBernstein
