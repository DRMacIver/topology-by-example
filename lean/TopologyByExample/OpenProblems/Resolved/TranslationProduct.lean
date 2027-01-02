/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.PeriodicBooleanGroup.VanMillProduct
import TopologyByExample.Theorems.TinyBundle062

/-!
# A product of two groups with periodic homeomorphisms

The space is the product of van Mill's connected Boolean group and the nonseparable totally
separated Boolean group of `TopologyByExample.Spaces.PeriodicBooleanGroup.Group`. Matching of
countable dense sets holds vacuously in the product.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster. The application to TBE-OP-11651 was written by Codex
(OpenAI's GPT-6 model) working under the direction of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.TranslationProduct

open VanMillProduct

private theorem admits :
    AdmitsTopologicalGroupStructure (VanMill.Carrier × PeriodicBooleanGroup.Space) := by
  obtain ⟨g₁, h₁⟩ := (inferInstance : AdmitsTopologicalGroupStructure VanMill.Carrier).out
  obtain ⟨g₂, h₂⟩ :=
    (inferInstance : AdmitsTopologicalGroupStructure PeriodicBooleanGroup.Space).out
  exact ⟨⟨inferInstance, inferInstance⟩⟩

/-- **TBE-OP-11656.** There is a T₀ topological group in which countable dense sets are matched
and all homeomorphisms are periodic, and which is not strongly 2-homogeneous. -/
public theorem op11656 : FrontierMined.HomeomorphismObstructionRowMUA11656 :=
  ⟨VanMill.Carrier × PeriodicBooleanGroup.Space, inferInstance, inferInstance, inferInstance,
    not_stronglyTwoHomogeneousSpace,
    ⟨fun D _ hc hd _ _ ↦ (not_separableSpace ⟨D, hc, hd⟩).elim⟩, admits⟩

/-- **TBE-OP-11651.** The same product as in TBE-OP-11656 has discontinuous compact-open
group operations. Otherwise continuity would descend to the totally separated factor. -/
public theorem op11651 : FrontierMined.HomeomorphismObstructionRowMUA11651 :=
  ⟨VanMill.Carrier × PeriodicBooleanGroup.Space, inferInstance, inferInstance, inferInstance,
    fun _ ↦ PeriodicBooleanGroup.Space.not_compactOpenHomeoGroup
      (HomeoGroups.prod_compactOpenHomeoGroup_right (X := VanMill.Carrier)),
    not_stronglyTwoHomogeneousSpace, admits⟩

end TopologyByExample.OpenProblems.Resolved.TranslationProduct
