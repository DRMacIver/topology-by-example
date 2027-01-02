/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.PeriodicBooleanGroup.PuncturedDenseOpen

/-!
# Periodic doubly transitive homeomorphism groups without Hausdorff separation

The dense open sets of a periodic Boolean group with one or two points removed answer two questions.
With one point removed each homeomorphism has a fixed point; with two points removed a translation
exchanges them and has none. The module `Spaces.PeriodicBooleanGroup.PuncturedDenseOpen` studies the
spaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Reorganised as a thin adapter to the library by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.PeriodicDenseOpen

open HomeomorphismProfiles PeriodicBooleanGroup PuncturedDenseOpen

/-- With two points removed there is a homeomorphism without fixed points. -/
public theorem op6285 : HomeomorphismProfile00001011101101001001000 := by
  obtain ⟨F, hF⟩ := exists_card 2
  have h : F.Nonempty := Finset.card_pos.1 (by omega)
  exact ⟨PuncturedDenseOpen F, _, stronglyTwoHomogeneousSpace h, torsionHomeomorphismGroup h,
    not_compactSpace h, not_t2Space, inferInstance, not_countableHomeomorphismGroup h,
    not_compactOpenHomeoGroup h, not_homeomorphismFixedPointProperty hF,
    stronglyLocallyHomogeneousSpace h, not_countableDenseHomogeneousSpace h⟩

/-- With one point removed every homeomorphism has a fixed point. -/
public theorem op6305 : HomeomorphismProfile00001011101111001001000 := by
  obtain ⟨F, hF⟩ := exists_card 1
  have h : F.Nonempty := Finset.card_pos.1 (by omega)
  exact ⟨PuncturedDenseOpen F, _, stronglyTwoHomogeneousSpace h, torsionHomeomorphismGroup h,
    not_compactSpace h, not_t2Space, inferInstance, not_countableHomeomorphismGroup h,
    not_compactOpenHomeoGroup h, homeomorphismFixedPointProperty hF,
    stronglyLocallyHomogeneousSpace h, not_countableDenseHomogeneousSpace h⟩

end TopologyByExample.OpenProblems.Resolved.PeriodicDenseOpen
