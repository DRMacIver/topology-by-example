/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Canjar
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.ColouringModel
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Columns
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.FillingBook
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.FillingMartin
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.FillingTower
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.MathiasModel
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Nodes
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallCoherent
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallMartin
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallPadded
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallTree
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Table

/-!
# Nineteen joint requirements

Each requirement is a conclusion about one model, with a uniform construction over every ground
satisfying GCH and diamond, and the profile of thirteen properties which it implies. All of them and
all realised profiles have strict Boolean recipes over a single ground.

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Signed

open UniverseProfile

/-- A joint requirement: a property of models which can be forced over every common ground, with a
profile which it implies. -/
structure Joint where
  /-- The full conclusion at a single model. -/
  target : CTM.{u} → Prop
  /-- A construction of that very conclusion over every common ground. -/
  builds : CTM.Builds Ground target
  /-- The values of the thirteen properties. -/
  profile : UniverseProfile
  /-- The profile is one of the realised profiles. -/
  mem_profiles : profile ∈ profiles
  /-- Every model meeting the full requirement has the profile. -/
  implies : ∀ N : CTM.{u}, target N → profile.Holds N.carrier

/-- The nineteen joint requirements. -/
def requests : List Joint.{u} :=
  [⟨_, nodes_large,
    largeTowerNumber true, by decide +kernel, fun _ h => h.1⟩,
   ⟨_, nodes_tower,
    withQSet false true true true true false false true, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨_, nodes_splitting,
    withQSet true true true true true false false true, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨_, builds_fillingMartinAxiom_largeTowerNumber,
    largeTowerNumber true, by decide +kernel, fun _ h => h.2.2⟩,
   ⟨_, builds_largeTowerNumber_noTree_openColouring,
    largeTowerNumber true, by decide +kernel, fun _ h => h.1⟩,
   ⟨_, builds_largeTowerNumber_noTree_nontrivialAutomorphism,
    largeTowerNumber true, by decide +kernel, fun _ h => h.1⟩,
   ⟨_, builds_martinAxiom_nontrivialAutomorphism,
    martinAxiom, by decide +kernel, fun _ h => h.1⟩,
   ⟨_, builds_martin_splitting_power,
    martinAxiom, by decide +kernel, fun _ h => h.1⟩,
   ⟨_, builds_martin_towerFamily_dominating,
    martinAxiom, by decide +kernel, fun _ h => h.1⟩,
   ⟨_, builds_martin_columns,
    martinAxiom, by decide +kernel, fun _ h => h.1⟩,
   ⟨_, builds_martin_columns_nsv,
    martinAxiom, by decide +kernel, fun _ h => h.1⟩,
   ⟨_, builds_coherent_splittingColumns,
    withoutTree false false true true true true false false, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨_, builds_sigma_columns_nsv,
    largeTowerNumber false, by decide +kernel, fun _ h => h.1⟩,
   ⟨_, builds_tree_columns,
    withTree false false true true true true false false, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨_, nodes_qset true,
    withQSet true false true true true false false true, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨_, nodes_canjar,
    withQSet false false true true true false false true, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨_, builds_largeTowerNumber_splitting_power,
    largeTowerNumber false, by decide +kernel, fun _ h => h.1⟩,
   ⟨_, qset_columns false,
    withQSet true false true true false false false false, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨_, qset_columns true,
    withQSet true false true true false false false true, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨_, builds_sacks_towerFamily_ultrafilterTower,
    withTree false true false false false false false true, by decide +kernel,
    fun _ h => h.1⟩]

/-- A strict Boolean recipe of positive length, with the ground fixed. -/
def Over (M : CTM.{u}) (φ : CTM.{u} → Prop) : Prop :=
  ∃ n : ℕ, ∃ r : CTM.Recipe φ (n + 1) M, r.IsBoolean

/-- A single common ground for all realised profiles and all joint requirements. -/
theorem all_recipes :
    ∃ M : CTM.{u}, Ground M ∧ (∀ v ∈ profiles, Over M fun N ↦ v.Holds N.carrier) ∧
      ∀ j ∈ requests, Over M j.target := by
  obtain ⟨M, hM⟩ := exists_ground.{u}
  refine ⟨M, hM, fun v hv ↦ ?_, fun j _ ↦ ?_⟩
  · obtain ⟨n, hn⟩ := booleanRecipe_of_mem.{u} hv
    exact ⟨n, hn M ⟨hM.1, diamondIn_implies_existsBinarySouslinTreeIn hM.2⟩⟩
  · obtain ⟨n, hn⟩ := j.builds.boolean
    exact ⟨n, hn M hM⟩

end Signed

end TopologyByExample.Forcing
