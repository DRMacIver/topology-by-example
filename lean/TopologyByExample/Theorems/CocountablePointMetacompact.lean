/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenPartCompactMetacompact
public import TopologyByExample.Spaces.RealsCocountablePoint

/-!
# Metacompactness of the real line with a cocountable point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.RealsCocountablePoint

/-- Adding the cocountable point preserves metacompactness of the real line. -/
theorem metacompactSpace : MetacompactSpace RealsCocountablePoint := by
  let O := range ofReal
  let e : ℝ ≃ₜ O := isOpenEmbedding_ofReal.isEmbedding.toHomeomorph
  let : MetacompactSpace O :=
    (TopologyByExample.Homeomorph.metacompactSpace_iff e).mp inferInstance
  apply metacompactSpace_of_open_of_compact_compl isOpen_range_ofReal
  have he : (range ofReal)ᶜ = {infty} := by
    ext x
    rcases eq_infty_or_exists x with rfl | ⟨y, rfl⟩
    · simp [ofReal_ne_infty]
    · simp [ofReal_ne_infty]
  rw [he]
  exact isCompact_singleton

end TopologyByExample.RealsCocountablePoint
