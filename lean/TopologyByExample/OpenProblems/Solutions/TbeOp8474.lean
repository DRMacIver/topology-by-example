/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.KnasterKuratowskiSheets

/-!
# A meagre space with a dispersion point that is not strongly connected (TBE-OP-8474)

The union `S` of the rationally tilted sheets over the Knaster–Kuratowski fan has a dispersion
point. It is the countable union of its sheets, which are closed with empty interior, so it is
meagre in itself. The distance to the dispersion point is a nonconstant continuous real
function, so `S` is not strongly connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8474

open TopologyByExample.KnasterKuratowski TopologyByExample.KnasterKuratowskiSheets

/-- The space of sheets is meagre in itself. -/
theorem isMeagreUnivSheets : IsMeagre (univ : Set Sheets) := by
  rw [← iUnion_sheet]
  exact isMeagre_iUnion fun q ↦
    ((isClosed_sheet q).isNowhereDense_iff.2 (interior_sheet q)).isMeagre

/-- The space of sheets is not strongly connected. -/
theorem notStronglyConnectedSheets : ¬ StronglyConnectedSpace Sheets := by
  intro h
  obtain ⟨w, -, -⟩ := exists_toFan_near_apex baseParam (zero_lt_one' ℝ)
  have hwne : toFan w ≠ apexPt := fun h' ↦ (range_toFan.subset ⟨w, rfl⟩) h'
  let y : Sheets := ⟨sheetPt (toFan w) 0, ⟨(toFan w, 0), rfl⟩⟩
  have hyb : y ≠ base := by
    intro hyb
    have h1 := congrArg (fun x : Sheets ↦ x.val.1) hyb
    simp only [y, base, sheetPt] at h1
    exact hwne (Subtype.ext h1)
  have := h.apply_eq_apply ⟨fun x ↦ dist x base, continuous_id.dist continuous_const⟩ y base
  simp only [ContinuousMap.coe_mk, dist_self, dist_eq_zero] at this
  exact hyb this

/-- TBE-OP-8474 has a positive answer. -/
theorem curated100Frontier8474 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8474 :=
  ⟨Sheets, inferInstance, inferInstance, not_not.2 isMeagreUnivSheets, notStronglyConnectedSheets⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8474
