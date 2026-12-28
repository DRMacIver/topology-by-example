/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LexicographicCubeAlmostP
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.LocalVolterra

/-!
# Removing the endpoints of the connected lexicographic cube

This open interval is an almost P-space. It is connected and has
no endpoints, so each of its points separates it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenLexicographicCube

/-- The interior interval of the connected lexicographic binary cube. -/
abbrev Space := Ioo (⊥ : ConnectedLexicographicCubeKappa.Space) ⊤

/-- The jump quotient is nontrivial and densely ordered. -/
theorem nonempty : Nonempty Space := by
  have := ConnectedLexicographicCubeKappa.nontrivial
  exact (nonempty_Ioo.mpr bot_lt_top).to_subtype

/-- An interval with no endpoints has more than one point. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨x⟩ := nonempty
  obtain ⟨y, hy⟩ := exists_gt x
  exact ⟨x, y, hy.ne⟩

/-- The open interval inherits the order topology. -/
theorem orderable : ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- The almost P property passes to this open subspace. -/
theorem almostP : AlmostPSpace Space :=
  AlmostPSpace.of_isOpenEmbedding isOpen_Ioo.isOpenEmbedding_subtypeVal
    ConnectedLexicographicCubeKappa.almostP

/-- Every point lies strictly between two others. -/
theorem cut : CutPointSpace Space := by
  have := ConnectedLexicographicCubeKappa.nontrivial
  have h : ConnectedSpace Space := isConnected_iff_connectedSpace.mp
    (isConnected_Ioo bot_lt_top)
  refine ⟨fun x he ↦ ?_⟩
  obtain ⟨a, ha⟩ := exists_lt x
  obtain ⟨b, hb⟩ := exists_gt x
  obtain ⟨z, hz, heq⟩ := he.intermediate_value ha.ne hb.ne' continuous_id.continuousOn
    (show x ∈ Icc a b from ⟨ha.le, hb.le⟩)
  exact hz heq

end TopologyByExample.OpenLexicographicCube
