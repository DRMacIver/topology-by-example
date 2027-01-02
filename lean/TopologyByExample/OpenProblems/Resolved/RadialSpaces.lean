/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.RadialTopology.Spaces

/-!
# Strong local homogeneity and periodic homeomorphisms

The Boolean direct sum with its radial topology, either intact or with the origin deleted, answers
two questions. The module `Spaces.RadialTopology.Spaces` studies both spaces.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a thin adapter to the library by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Radial

open TopologyByExample.RadialTopology BooleanSum

/-- The direct sum with all points retained, for use also as a clopen summand. -/
public theorem unpunctured :
    ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧ ¬ T2Space X ∧
      PreirreducibleSpace X ∧ StronglyTwoHomogeneousSpace X ∧
      TorsionHomeomorphismGroup X ∧ ¬ CompactSpace X ∧
      ¬ CountableHomeomorphismGroup X ∧ ¬ CompactOpenHomeoGroup X ∧
      ¬ HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      ¬ TopologicalSpace.SeparableSpace X := by
  exact ⟨BooleanSum true, _, inferInstance, not_t2Space, inferInstance, inferInstance,
    inferInstance, not_compactSpace, not_countableHomeomorphismGroup, not_compactOpenHomeoGroup,
    not_homeomorphismFixedPointProperty rfl, inferInstance, not_separableSpace⟩

/-- TBE-OP-6290. Translations can avoid all fixed points on the full direct sum. -/
public theorem op6290 : HomeomorphismProfile00001011101101101001000 :=
  ⟨BooleanSum true, _, inferInstance, inferInstance, not_compactSpace, not_t2Space, inferInstance,
    not_countableHomeomorphismGroup, not_compactOpenHomeoGroup,
    not_homeomorphismFixedPointProperty rfl, inferInstance, inferInstance⟩

/-- TBE-OP-6308. On the punctured direct sum every homeomorphism has a fixed point. -/
public theorem op6308 : HomeomorphismProfile00001011101111101001000 :=
  ⟨BooleanSum false, _, inferInstance, inferInstance, not_compactSpace, not_t2Space, inferInstance,
    not_countableHomeomorphismGroup, not_compactOpenHomeoGroup,
    homeomorphismFixedPointProperty rfl, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.Radial
