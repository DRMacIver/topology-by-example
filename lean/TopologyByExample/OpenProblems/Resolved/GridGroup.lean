/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.Theorems.Banach.ChainSpace.Grid
public import TopologyByExample.Theorems.Banach.ChainSpace.GridShuffle

/-!
# Uniform embedding in a reflexive space does not imply reflexive representability

The additive group of the grid chain space uniformly embeds in a
reflexive space by the identity. Its commuting arrays violate the
permutation test for reflexive representations. This answers TBE-OP-2407.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Metric Multiplicative
open TopologyByExample.Banach TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Resolved.GridGroup

/-- The identity is a uniform embedding of the additive group of a real
normed space into the space with its norm metric. -/
theorem reflexivelyRep_of_op2407 (h : MegrelishviliMetricGroupUnifInReflexiveIsReflexivelyRep)
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] (hE : IsReflexive E) :
    IsReflexivelyRep (Multiplicative E) := by
  have hd (x y : Multiplicative E) : dist x.toAdd y.toAdd = ‖(x⁻¹ * y).toAdd‖ := by
    rw [dist_comm, dist_eq_norm, sub_eq_neg_add]
    rfl
  refine h _ inferInstance inferInstance inferInstance
    ⟨E, inferInstance, inferInstance, toAdd,
      ⟨hE.completeSpace, isReflexive_iff_forall_exists.mp hE⟩, ?_, ?_⟩
  · intro ε hε
    refine ⟨toAdd ⁻¹' ball (0 : E) ε, isOpen_ball, mem_ball_self hε, fun x y hxy ↦ ?_⟩
    rw [hd]
    exact mem_ball_zero_iff.mp hxy
  · intro U ho hu
    obtain ⟨δ, hδ, hs⟩ := Metric.mem_nhds_iff.mp
      (show ofAdd ⁻¹' U ∈ 𝓝 (0 : E) from ho.mem_nhds hu)
    refine ⟨δ, hδ, fun x y hxy ↦ ?_⟩
    rw [hd] at hxy
    exact hs (mem_ball_zero_iff.mpr hxy)

/-- The additive group of the grid chain space is not reflexively representable. -/
theorem not_reflexivelyRep_grid :
    ¬ IsReflexivelyRep (Multiplicative (ChainSpace (ℕ × ℕ))) := by
  rintro ⟨V, _, _, π, hV, hπ, he⟩
  let ρ : StrongLinearAction (Multiplicative (ChainSpace (ℕ × ℕ))) V :=
    { act g :=
        { toFun := (π g).val
          map_add' := (π g).property.1
          map_smul' := (π g).property.2.1
          norm_map' := (π g).property.2.2.2 }
      one_act := hπ.2.1
      mul_act := hπ.2.2
      continuous_act v := (continuous_apply v).comp (continuous_subtypeVal.comp hπ.1) }
  exact ChainSpace.not_isEmbedding_grid (isReflexive_iff_forall_exists.mpr hV.2) ρ
    (IsEmbedding.subtypeVal.comp he)

/-- TBE-OP-2407. Even the additive group of a separable reflexive Banach
space need not be reflexively representable. -/
theorem op2407 : ¬ MegrelishviliMetricGroupUnifInReflexiveIsReflexivelyRep :=
  fun h ↦ not_reflexivelyRep_grid (reflexivelyRep_of_op2407 h ChainSpace.isReflexive_grid)

end TopologyByExample.OpenProblems.Resolved.GridGroup
