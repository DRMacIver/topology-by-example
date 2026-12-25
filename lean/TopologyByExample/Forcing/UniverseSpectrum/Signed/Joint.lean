/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Snapshot
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Nodes
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Canjar
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Columns
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallMartin
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallTree
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallPadded
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallCoherent
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.PowerCohen
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.FillingBook
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.FillingMartin
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.FillingTower
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.ColouringModel
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.MathiasModel
public import TopologyByExample.Forcing.Tall.Models
public import TopologyByExample.Forcing.NarrowColumns.CoherentModel
public import TopologyByExample.Forcing.PaddedMartin.Mixed
public import TopologyByExample.Forcing.FilledTowers.MartinRow

/-!
# Joint requirements from the signed models

The original existence theorem fixes the whole predicate on the final
model, including every conjunct. The construction must meet that very
predicate uniformly over the same class of grounds. Each predicate may
use a different forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Signed

/-- A joint demand obtained from an original theorem and its recipe. -/
structure Joint where
  /-- The full conclusion at a single model. -/
  target : CTM.{u} → Prop
  /-- A construction of that very conclusion over every common ground. -/
  builds : CTM.Builds Ground target

/-- Unification checks that both theorems refer to the same predicate. -/
def joint {φ : CTM.{u} → Prop} (_ : ∃ N, φ N) (h : CTM.Builds Ground φ) : Joint.{u} :=
  ⟨φ, h⟩

/-- The nineteen additional joint records, in source order. -/
def requests : List Joint.{u} :=
  [joint PnRows.exists_ctm_coveredNodes_largeTowerNumber nodes_large,
   joint PnRows.exists_ctm_coveredNodes_tower_qset nodes_tower,
   joint PnRows.exists_ctm_coveredNodes_splitting_qset nodes_splitting,
   joint TopologyByExample.Forcing.exists_ctm_fillingMartinAxiom_largeTowerNumber
     builds_fillingMartinAxiom_largeTowerNumber,
   joint UniverseProfile.realised_largeTowerNumber_noTree_openColouring
     builds_largeTowerNumber_noTree_openColouring,
   joint UniverseProfile.exists_largeTowerNumber_noTree_nontrivialAutomorphism
     builds_largeTowerNumber_noTree_nontrivialAutomorphism,
   joint UniverseProfile.exists_martinAxiom_nontrivialAutomorphism
     builds_martinAxiom_nontrivialAutomorphism,
   joint TopologyByExample.Forcing.exists_ctm_model10_splitting_power
     builds_model10_splitting_power,
   joint PaddedMartin.exists_ctm_martin_towerFamily_dominating
     builds_martin_towerFamily_dominating,
   joint Tall.exists_martin_columns builds_martin_columns,
   joint Tall.exists_martin_columns_nsv builds_martin_columns_nsv,
   joint TopologyByExample.Forcing.exists_ctm_coherent_splittingColumns
     builds_coherent_splittingColumns,
   joint Tall.exists_sigma_columns_nsv builds_sigma_columns_nsv,
   joint Tall.exists_tree_columns builds_tree_columns,
   joint CanjarQSet.exists_ctm_coveredNodes_qset_largeSplitting nodes_canjar,
   joint TopologyByExample.Forcing.exists_ctm_largeTowerNumber_splitting_power
     builds_largeTowerNumber_splitting_power,
   joint (SplittingColumns.realised_qset_columns_steps false) (qset_columns false),
   joint (SplittingColumns.realised_qset_columns_steps true) (qset_columns true),
   joint ShortMathias.realised_sacks_towerFamily_ultrafilterTower
     builds_sacks_towerFamily_ultrafilterTower]

open UniverseProfile

/-- A strict Boolean recipe of positive length, with the ground fixed. -/
def Over (M : CTM.{u}) (φ : CTM.{u} → Prop) : Prop :=
  ∃ n : ℕ, ∃ r : CTM.Recipe φ (n + 1) M, r.IsBoolean

/-- A single common ground for the 93 original profiles and for all
nineteen joint requirements. -/
theorem all_recipes :
    snapshot.length = 93 ∧ snapshot.Nodup ∧ requests.{u}.length = 19 ∧
      ∃ M : CTM.{u}, Ground M ∧
        (∀ v ∈ snapshot, Over M fun N => v.Holds N.carrier) ∧
        (∀ j ∈ requests, Over M j.target) := by
  obtain ⟨M, hM⟩ := exists_ground.{u}
  refine ⟨boolean_snapshot.{u}.1, boolean_snapshot.{u}.2.1, rfl, M, hM, ?_, ?_⟩
  · intro v hv
    obtain ⟨n, hn⟩ := booleanRecipe_of_mem_snapshot.{u} hv
    exact ⟨n, hn M ⟨hM.1, diamondIn_implies_existsBinarySouslinTreeIn hM.2⟩⟩
  · intro j _
    obtain ⟨n, hn⟩ := j.builds.boolean
    exact ⟨n, hn M hM⟩

end Signed

end TopologyByExample.Forcing
