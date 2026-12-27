/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.Theorems.Banach.Reflexivity.UniversalObstruction
import TopologyByExample.Theorems.Banach.Reflexivity.StableRepresentation

/-!
# No universal reflexively representable Polish group

Every proposed universal group omits the additive group of a separable
complete stable normed group. The omitted group has a reflexive
representation by the compactification and interpolation construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace
open TopologyByExample.Banach TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Resolved.StableGroups

/-- The catalogue definition of reflexive representability is equivalent
to a strong linear action embedding in the topology of pointwise convergence. -/
theorem reflexivelyRep_iff {G : Type} [Group G] [TopologicalSpace G] :
    IsReflexivelyRep G ↔ ∃ (V : Type) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V)
      (π : StrongLinearAction G V), IsReflexive V ∧ IsEmbedding (fun g ↦ (π.act g : V → V)) := by
  constructor
  · rintro ⟨V, _, _, π, hV, hπ, he⟩
    let ρ : StrongLinearAction G V :=
      { act g :=
          { toFun := (π g).val
            map_add' := (π g).property.1
            map_smul' := (π g).property.2.1
            norm_map' := (π g).property.2.2.2 }
        one_act := hπ.2.1
        mul_act := hπ.2.2
        continuous_act v := (continuous_apply v).comp (continuous_subtypeVal.comp hπ.1) }
    exact ⟨V, inferInstance, inferInstance, ρ, isReflexive_iff_forall_exists.mpr hV.2,
      IsEmbedding.subtypeVal.comp he⟩
  · rintro ⟨V, _, _, π, hV, he⟩
    have hb (g : G) : Function.Bijective (π.act g) :=
      ⟨(π.act g).injective, fun v ↦ ⟨π.act g⁻¹ v, by rw [← π.mul_act, mul_inv_cancel, π.one_act]⟩⟩
    let ρ : G → LinIsoOp V := fun g ↦
      ⟨π.act g, map_add _, map_smul _, hb g, (π.act g).norm_map⟩
    have he' : IsEmbedding ρ := IsEmbedding.subtypeVal.of_comp_iff.mp he
    exact ⟨V, inferInstance, inferInstance, ρ,
      ⟨hV.completeSpace, isReflexive_iff_forall_exists.mp hV⟩,
      ⟨he'.continuous, π.one_act, π.mul_act⟩, he'⟩

/-- The additive group of a separable group with a stable norm
is reflexively representable. -/
theorem reflexivelyRep_of_stable {E : Type} [NormedAddCommGroup E] [SeparableSpace E]
    (h : HasStableNorm E) : IsReflexivelyRep (Multiplicative E) :=
  reflexivelyRep_iff.mpr h.exists_reflexive_representation

/-- TBE-OP-1976. No reflexively representable Polish group contains every
reflexively representable Polish group as a topological subgroup. -/
theorem op1976 : ¬ MegrelishviliUniversalReflexivelyRepresentablePolishGroup := by
  rintro ⟨G, _, _, _, _, hG, hall⟩
  obtain ⟨V, _, _, π, hV, he⟩ := reflexivelyRep_iff.mp hG
  obtain ⟨E, hE⟩ := SequenceTest.exists_stableGroup_not_isEmbedding π hV he
  have hp : PolishSpace (Multiplicative E.Carrier) := inferInstanceAs (PolishSpace E.Carrier)
  obtain ⟨φ, hφ⟩ := hall _ inferInstance hp (reflexivelyRep_of_stable E.stable)
  exact hE φ hφ

end TopologyByExample.OpenProblems.Resolved.StableGroups
