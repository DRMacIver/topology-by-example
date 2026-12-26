/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Theorems.LCEmbedding.Main

/-!
# A locally compact group without a compactly generated locally compact envelope

Apply the obstruction for almost height-preserving permutations to the closed embedding
question.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.LCEmbedding

open TopologyByExample.LCEmbedding

/-- A locally compact σ-compact Hausdorff group need not embed as a closed subgroup of a
compactly generated locally compact Hausdorff group (TBE-OP-2415). -/
theorem refuted :
    ¬ PorterWoodsMonkSetTheory.LocallyCompactSigmaCompactGroupEmbedsInCompactlyGenerated := by
  intro h
  obtain ⟨H, _, _, f, _, _, _, ⟨K, hK, hg⟩, he⟩ :=
    h S inferInstance inferInstance inferInstance inferInstance
  have hgen : Subgroup.closure K = ⊤ :=
    SetLike.coe_injective <| hg (Subgroup.closure K) (Subgroup.one_mem _)
      (fun _ ha _ hb ↦ Subgroup.mul_mem _ ha hb) (fun _ ha ↦ Subgroup.inv_mem _ ha)
      Subgroup.subset_closure
  exact not_injective hK hgen f he.continuous he.injective

end TopologyByExample.OpenProblems.Solutions.LCEmbedding
