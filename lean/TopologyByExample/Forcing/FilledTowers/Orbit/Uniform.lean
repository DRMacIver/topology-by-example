/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Rows
public import TopologyByExample.Forcing.FilledTowers.Orbit.Codes
public import TopologyByExample.Forcing.FormulaMeta.Parameters
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Uniform definitions of the local coding relations

Both the order and the matching of codes at a free stage will be read
in an intermediate extension, using parameters in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open TreePoset FSFrame

private theorem uniform_together : Uniform.{u} fun _ _ ρ ↦
    Together (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Together Sign Agree Same
  uform_auto

theorem uniform_picks : Uniform.{u} fun _ _ ρ ↦
    Picks (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Picks
  uform_auto [uniform_together]

private theorem uniform_bans : Uniform.{u} fun _ _ ρ ↦
    Bans (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold Bans Sign Branch
  uform_auto [uniform_together]

theorem uniform_le : Uniform.{u} fun _ _ ρ ↦
    Le (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  unfold Le
  uform_auto [uniform_picks, uniform_bans]

theorem uniform_match : Uniform.{u} fun _ _ ρ ↦
    Match (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Match Move mix pos neg pairFst pairSnd
  uform_auto

/-- The row test expressed directly in its five parameters. -/
def FitsTable (f t p l n O C G X : ZFSet.{u}) :=
  (Layout.mk f t p l n).Gives O C G X

theorem uniform_fitsTable : Uniform.{u} fun _ _ ρ ↦
    FitsTable (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) := by
  simp only [FitsTable, Layout.Gives, Branch, Layout.Fits, Layout.Mark, Layout.left, Layout.right,
    Layout.Value, Layout.Bit, Toggle]
  uform_auto

end TopologyByExample.Forcing.MixedTower.Orbit
