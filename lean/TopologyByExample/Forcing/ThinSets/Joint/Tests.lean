/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Family
public import TopologyByExample.Forcing.JointFar.Test
public import TopologyByExample.Forcing.JointPoints.All
import TopologyByExample.Forcing.CompactPoints.OneStep
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.JointFar.Stage

/-!
# Tests for splitting relations and omitted points

Both splitting and the existence of a sequentially compact family with an
omitted point are uniform tests which are preserved when no reals are added.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset CompactPoints

/-- A splitting relation of being far. -/
@[expose] def splitting : Test.{u} where
  holds V _ R :=
    IsFarOn ZFSet.omega (realsIn V) R ∧ IsSplittingFarOn ZFSet.omega (realsIn V) R
  uniform := by
    have hfar := Uniform.bounded (isFarOn_def.{u} 0 1 2)
    unfold IsSplittingFarOn realsIn
    uform_auto [hfar]
  lift _ hr _ h := hr ▸ h

/-- The forcing for all splitting relations of being far. -/
theorem splitting_hasStage : splitting.{u}.HasStage := by
  intro N hc
  obtain ⟨Q, ho, hp, ht, hf⟩ := exists_stagePoset N hc
  exact ⟨Q, ho, hp, ht, fun R hR hs h ↦ hf R hR hs h.1 h.2⟩

/-- A sequentially compact family omits a point. -/
@[expose] def omitted : Test.{u} where
  holds V _ R := ∃ F z, Omits V R F z
  uniform := by
    have h : Uniform.{u} fun V _ ρ ↦ ∃ F ∈ V, ∃ z ∈ V, Omits V (ρ 0) F z := by
      uform_auto [uniform_omits]
    exact h.of_iff fun _ _ _ _ ↦
      ⟨fun ⟨F, _, z, _, h⟩ ↦ ⟨F, z, h⟩, fun ⟨F, z, h⟩ ↦ ⟨F, h.fam_mem, z, h.set_mem, h⟩⟩
  lift hsub hr _ h := by
    obtain ⟨F, z, h⟩ := h
    exact ⟨F, z, h.lift hsub hr⟩

end TopologyByExample.Forcing.FarRelationRows.Joint
