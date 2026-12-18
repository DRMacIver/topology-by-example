/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Two formulations of the Ferri–Galindo question

TBE-OP-1577 asks for a family of bounded linear maps and TBE-OP-1878 asks for a family
of functions with explicit identities. Bundling each linear isometry supplies continuity.
Injectivity of the parametrization is preserved in both directions by extensionality.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ReflexiveAbelianRepresentations

open Function

/-- The two versions ask for the same faithful representation on a reflexive real Banach space. -/
public theorem op1878 :
    RecentProgress3Part2.FerriGalindoAbelianGroupInjectiveReflexiveRep ↔
      RecentProgress3Part1.EveryAbelianGroupHasInjectiveReflexiveRepresentation := by
  constructor
  · intro h G _ _ ht h₂
    obtain ⟨V, v, s, π, ⟨hc, hr⟩, ⟨hπ, h₁, hmul, hcont⟩, hinj⟩ := h G ht h₂
    let T (g : G) : V →ₗᵢ[ℝ] V :=
      { toFun := π g
        map_add' := (hπ g).1
        map_smul' := (hπ g).2.1
        norm_map' := (hπ g).2.2.1 }
    let ρ (g : G) : {A : V →L[ℝ] V // Bijective A ∧ ∀ x, ‖A x‖ = ‖x‖} :=
      ⟨(T g).toContinuousLinearMap, (hπ g).2.2.2, (hπ g).2.2.1⟩
    refine ⟨V, v, s, ρ, hc, hr, ?_, hcont, h₁, hmul⟩
    intro a b hab
    apply hinj
    funext x
    exact congrArg (fun A : V →L[ℝ] V => A x) (congrArg Subtype.val hab)
  · intro h G _ _ ht h₂
    obtain ⟨V, v, s, ρ, hc, hr, hinj, hcont, h₁, hmul⟩ := h G ht h₂
    refine ⟨V, v, s, (fun g x => (ρ g).val x), ⟨hc, hr⟩,
      ⟨?_, h₁, hmul, hcont⟩, ?_⟩
    · exact fun g => ⟨map_add (ρ g).val, map_smul (ρ g).val, (ρ g).property.2,
        (ρ g).property.1⟩
    · intro a b hab
      exact hinj (Subtype.ext (ContinuousLinearMap.ext (congrFun hab)))

end TopologyByExample.OpenProblems.Solutions.ReflexiveAbelianRepresentations
