/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# H-space structures on pointwise function spaces

The multiplication and the two unit homotopies on the codomain act pointwise on continuous
maps. Continuity of these operations can be tested at each evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An H-space structure on the codomain induces one on the pointwise function space. -/
theorem admitsHSpaceStructure (h : AdmitsHSpaceStructure Y) :
    AdmitsHSpaceStructure (PointwiseFunctionSpace X Y) := by
  obtain ⟨H⟩ := h.out
  have ev (x : X) : Continuous fun f : PointwiseFunctionSpace X Y ↦ f.toFun x :=
    (continuous_apply x).comp isEmbedding_toFun.continuous
  exact ⟨⟨{
    hmul := ⟨fun p ↦ ⟨H.hmul.comp (p.1.toContinuousMap.prodMk p.2.toContinuousMap)⟩,
      continuous_induced_rng.mpr (continuous_pi fun x ↦
        H.hmul.continuous.comp (((ev x).comp continuous_fst).prodMk
          ((ev x).comp continuous_snd)))⟩
    e := ⟨ContinuousMap.const X H.e⟩
    hmul_e_e := isEmbedding_toFun.injective (funext fun _ ↦ H.hmul_e_e)
    eHmul := {
      toContinuousMap := ⟨fun p ↦ ⟨⟨fun x ↦ H.eHmul (p.1, p.2.toFun x),
        H.eHmul.continuous.comp (continuous_const.prodMk p.2.toContinuousMap.continuous)⟩⟩,
        continuous_induced_rng.mpr (continuous_pi fun x ↦
          H.eHmul.continuous.comp (continuous_fst.prodMk ((ev x).comp continuous_snd)))⟩
      map_zero_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.eHmul.map_zero_left (f.toFun x))
      map_one_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.eHmul.map_one_left (f.toFun x))
      prop' := fun t f hf ↦ by
        rw [Set.mem_singleton_iff] at hf
        subst f
        exact isEmbedding_toFun.injective
          (funext fun _ ↦ H.eHmul.prop' t H.e (Set.mem_singleton _))
    }
    hmulE := {
      toContinuousMap := ⟨fun p ↦ ⟨⟨fun x ↦ H.hmulE (p.1, p.2.toFun x),
        H.hmulE.continuous.comp (continuous_const.prodMk p.2.toContinuousMap.continuous)⟩⟩,
        continuous_induced_rng.mpr (continuous_pi fun x ↦
          H.hmulE.continuous.comp (continuous_fst.prodMk ((ev x).comp continuous_snd)))⟩
      map_zero_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.hmulE.map_zero_left (f.toFun x))
      map_one_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.hmulE.map_one_left (f.toFun x))
      prop' := fun t f hf ↦ by
        rw [Set.mem_singleton_iff] at hf
        subst f
        exact isEmbedding_toFun.injective
          (funext fun _ ↦ H.hmulE.prop' t H.e (Set.mem_singleton _))
    }
  }⟩⟩

end TopologyByExample.PointwiseFunctionSpace
