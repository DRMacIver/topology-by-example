/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Stages
public import TopologyByExample.Forcing.FilledTowers.Orbit.Uniform
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Reading the image of a generic filter

The test for corresponding codes at a coding stage is just translation of
their finite sets. At all other stages it is the test for towers with
single bits and Hechler forcing. Recovery of a filter is expressed by a
single formula, so the sign assigned by a name to the transformed filter
can be used in defining the order at a later stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open FSFrame TreePoset CaptureFormula

/-- The matching test with a single parameter. -/
def Check (V : Set ZFSet.{u}) (r O g β G H i j : ZFSet.{u}) :=
  (Config.unpack r).Test V O g β G H i j

/-- The local image test with a single parameter. -/
def HasImage (V : Set ZFSet.{u}) (r O g β G H j : ZFSet.{u}) :=
  (Config.unpack r).Image V O g β G H j

/-- The filter recovery test with a single parameter. -/
def Recovers (V : Set ZFSet.{u}) (r O g α G H : ZFSet.{u}) :=
  (Config.unpack r).Read V O g α G H

theorem term_fst : Term.{u} fun _ _ ρ ↦ pairFst (ρ 0) := by unfold pairFst; uform_auto

theorem term_snd : Term.{u} fun _ _ ρ ↦ pairSnd (ρ 0) := by unfold pairSnd; uform_auto

private theorem uniform_check : Uniform.{u} fun V _ ρ ↦
    Check V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  simp only [Check, Config.Test, Config.Coding, Config.Task, Config.unpack]
  uform_auto [term_fst, term_snd, term_changes, WithHechler.uniform_test, uniform_match]

private theorem check_eq (V : Set ZFSet.{u}) (r O g β G H i j : ZFSet.{u}) :
    (Config.unpack r).Test V O g β G H i j = Check V r O g β G H i j := rfl

theorem uniform_image : Uniform.{u} fun V _ ρ ↦
    HasImage V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  simp only [HasImage, Config.Image, Seen, check_eq]
  uform_auto [uniform_check]

private theorem image_eq (V : Set ZFSet.{u}) (r O g β G H j : ZFSet.{u}) :
    (Config.unpack r).Image V O g β G H j = HasImage V r O g β G H j := rfl

theorem uniform_recovers : Uniform.{u} fun V _ ρ ↦
    Recovers V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  simp only [Recovers, Config.Read, Seen, check_eq, image_eq]
  simp only [Config.unpack]
  uform_auto [term_fst, term_snd, uniform_check, uniform_image]

end TopologyByExample.Forcing.MixedTower.Orbit
