/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.Theorems.Banach.CompactAction.NilpotentFactor

/-!
# Models of compact group actions

The weak-star embedding condition in the catalogue amounts to
injectivity and continuity of scalar evaluations on a compact space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace
open TopologyByExample.Banach TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Resolved.CompactAction

variable {G X V : Type} [Group G] [TopologicalSpace G] [TopologicalSpace X]
  [NormedAddCommGroup V] [NormedSpace ℝ V] {a : G → X → X}

/-- The catalogue's topology of pointwise convergence is the weak-star topology. -/
theorem weakStarTop_eq (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] :
    weakStarTop V = inferInstanceAs (TopologicalSpace (WeakDual ℝ V)) := by
  change _ = TopologicalSpace.induced (fun f : V →L[ℝ] ℝ ↦ fun x ↦ f x) Pi.topologicalSpace
  simp only [Pi.topologicalSpace, induced_iInf, induced_compose, weakStarTop]
  rfl

/-- Characterization by the bounded, injective weak-star model. -/
theorem repOnBanach_iff :
    IsRepOnBanach (V := V) a ↔ CompactSpace X ∧ T2Space X ∧ IsContinuousAction a ∧
      ∃ (π : StrongLinearAction G V) (α : X → StrongDual ℝ V), IsWeakStarModel a π α := by
  constructor
  · rintro ⟨hc, ht, ha, h, α, hπ, he, hb, hα⟩
    let π : StrongLinearAction G V :=
      { act g :=
          { toFun := (h g).val
            map_add' := (h g).property.1
            map_smul' := (h g).property.2.1
            norm_map' := (h g).property.2.2.2 }
        one_act := hπ.2.1
        mul_act := hπ.2.2
        continuous_act v := (continuous_apply v).comp (continuous_subtypeVal.comp hπ.1) }
    rw [weakStarTop_eq] at he
    have he' : IsEmbedding (fun x ↦ StrongDual.toWeakDual (α x)) := he
    exact ⟨hc, ht, ha, π, α, WeakDual.continuous_eval he'.continuous, he'.injective, hb, hα⟩
  · rintro ⟨hc, ht, ha, π, α, hα⟩
    have hb (g : G) : Function.Bijective (π.act g) :=
      ⟨(π.act g).injective, fun v ↦ ⟨π.act g⁻¹ v, by rw [← π.mul_act, mul_inv_cancel, π.one_act]⟩⟩
    let h : G → LinIsoOp V := fun g ↦
      ⟨π.act g, map_add _, map_smul _, hb g, (π.act g).norm_map⟩
    refine ⟨hc, ht, ha, h, α, ⟨?_, π.one_act, π.mul_act⟩, ?_, hα.bounded, hα.equivariant⟩
    · exact (continuous_pi π.continuous_act).subtype_mk _
    · rw [weakStarTop_eq]
      have he' : Continuous (fun x ↦ StrongDual.toWeakDual (α x)) :=
        WeakDual.continuous_of_continuous_eval hα.continuous
      exact (he'.isClosedEmbedding hα.injective).isEmbedding

/-- The catalogue definition of Hilbert representability expressed in terms of a model. -/
theorem hilbertCompact_iff :
    IsHilbertCompactGSpace a ↔ CompactSpace X ∧ T2Space X ∧ IsContinuousAction a ∧
      HasHilbertModel a := by
  constructor
  · rintro ⟨H, _, _, hH, h⟩
    obtain ⟨hc, ht, ha, π, α, hα⟩ := repOnBanach_iff.mp h
    exact ⟨hc, ht, ha, H, inferInstance, inferInstance, hH, π, α, hα⟩
  · rintro ⟨hc, ht, ha, H, _, _, hH, π, α, hα⟩
    exact ⟨H, inferInstance, inferInstance, hH, repOnBanach_iff.mpr ⟨hc, ht, ha, π, α, hα⟩⟩

end TopologyByExample.OpenProblems.Resolved.CompactAction
