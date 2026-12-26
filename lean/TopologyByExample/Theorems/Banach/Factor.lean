/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.Basic

/-!
# Factoring operators through topological linear embeddings

Pointwise membership of every output in the range of a fixed embedding
already supplies a single bounded linear factor. No choice of a bounded
projection onto the range is required.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Banach

variable {𝕜 X E F : Type*} [NontriviallyNormedField 𝕜]
  [SeminormedAddCommGroup X] [NormedSpace 𝕜 X]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]

/-- Factorization through a bounded linear embedding. -/
theorem exists_factor_of_mem_range {j : E →L[𝕜] F} (hj : IsEmbedding j)
    (T : X →L[𝕜] F) (h : ∀ x, T x ∈ range j) :
    ∃ R : X →L[𝕜] E, ∀ x, j (R x) = T x := by
  choose g hg using h
  have hc : Continuous g := hj.continuous_iff.mpr (by
    rw [show j ∘ g = T from funext hg]
    exact T.continuous)
  let R : X →L[𝕜] E :=
    { toFun := g
      map_add' := fun x y ↦ hj.injective (by rw [hg, map_add, map_add, hg, hg])
      map_smul' := fun a x ↦ hj.injective (by
        change j (g (a • x)) = j (a • g x)
        rw [hg, map_smul, map_smul, hg])
      cont := hc }
  exact ⟨R, hg⟩

end TopologyByExample.Banach
