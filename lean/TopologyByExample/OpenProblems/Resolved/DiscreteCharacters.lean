/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.DiscreteCharacter
public import TopologyByExample.OpenProblems.Resolved.RosenthalTrivial
public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert

/-!
# Trivial representations and discretization

One Polish group answers the reflexive and Asplund questions. All its
strongly continuous representations on Rosenthal spaces are trivial.
Its underlying discrete group acts nontrivially by rotations of the real
Hilbert plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.RosenthalRepresentations

private theorem reflexive_plane : IsReflexiveBanach ℂ :=
  ⟨inferInstance, isReflexive_iff_forall_exists.mp (isReflexive_hilbert ℂ)⟩

private theorem isLinearIsometry_plane (e : ℂ ≃ₗᵢ[ℝ] ℂ) : IsLinearIsometry e :=
  ⟨map_add e, map_smul e, e.norm_map, e.bijective⟩

/-- TBE-OP-3893. A reflexively trivial Polish group has a nontrivial discrete
representation on the real Hilbert plane. -/
theorem op3893 : GlasnerMegrelishviliReflexivelyTrivialPolishDiscreteNontrivial := by
  obtain ⟨G, _, _, ht, hp, h, ρ, h₁, hm, he⟩ := exists_rosenthal_trivial_discrete_rotation.{0}
  refine ⟨G, inferInstance, inferInstance, ht, hp, ?_, ℂ, inferInstance, inferInstance,
    fun g ↦ ρ g, reflexive_plane, inferInstance, fun g ↦ isLinearIsometry_plane (ρ g),
    h₁, hm, he⟩
  intro V _ _ π hV hπ
  exact h V (rosenthal_of_asplund (asplund_of_reflexive hV)).2 (actionOfRep hπ)

/-- TBE-OP-4391. The same group is Asplund-trivial and the plane is Asplund. -/
theorem op4391 : GlasnerMegrelishviliAsplundTrivialPolishDiscreteNontrivial := by
  obtain ⟨G, _, _, ht, hp, h, ρ, h₁, hm, he⟩ := exists_rosenthal_trivial_discrete_rotation.{0}
  refine ⟨G, inferInstance, inferInstance, ht, hp, ?_, ℂ, inferInstance, inferInstance,
    fun g ↦ ρ g, asplund_of_reflexive reflexive_plane, inferInstance,
    fun g ↦ isLinearIsometry_plane (ρ g), h₁, hm, he⟩
  intro V _ _ π hV hπ
  exact h V (rosenthal_of_asplund hV).2 (actionOfRep hπ)

/-- TBE-OP-3270. The reflexive result with operators given as a subtype
of the space of all self-maps. -/
theorem op3270 :
    Opit2Ch38To55.GlasnerMegrelishviliReflexivelyTrivialPolishNontrivialDiscreteRep := by
  obtain ⟨G, _, _, ht, hp, h, W, _, _, ρ, hW, hs, hi, h₁, hm, he⟩ := op3893
  let f : G → Opit2Ch38To55.LinIsoOp W :=
    fun g ↦ ⟨ρ g, (hi g).1, (hi g).2.1, (hi g).2.2.2, (hi g).2.2.1⟩
  refine ⟨G, inferInstance, inferInstance, ht, hp, ?_, W, inferInstance, inferInstance,
    f, hW, hs, h₁, hm, he⟩
  intro V _ _ π hV hπ
  refine h V (fun g ↦ (π g).val) hV ⟨fun g ↦ ?_, hπ.2.1, hπ.2.2, fun v ↦ ?_⟩
  · exact ⟨(π g).property.1, (π g).property.2.1, (π g).property.2.2.2,
      (π g).property.2.2.1⟩
  · exact (continuous_apply v).comp (continuous_subtypeVal.comp hπ.1)

end TopologyByExample.OpenProblems.Resolved.RosenthalRepresentations
