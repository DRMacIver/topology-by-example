/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Table
public import TopologyByExample.Forcing.Boolean.Replay
public import TopologyByExample.Forcing.BoundedQSet.Realised
public import TopologyByExample.Forcing.BoundedQSet.SouslinFree
public import TopologyByExample.Forcing.BoundedQSet.Uniformity
public import TopologyByExample.Forcing.CanjarIteration.Realised
public import TopologyByExample.Forcing.CanjarQSet.Model
public import TopologyByExample.Forcing.CreatureModel.Final
public import TopologyByExample.Forcing.CreatureTower.Final
public import TopologyByExample.Forcing.FilterMiller.Realised
public import TopologyByExample.Forcing.FiniteNorm.Instance
public import TopologyByExample.Forcing.HechlerQSet.Realised
public import TopologyByExample.Forcing.HechlerSouslin.Realised
public import TopologyByExample.Forcing.Mathias.Realised
public import TopologyByExample.Forcing.MeasuredModel.Final
public import TopologyByExample.Forcing.NoNewReals.Main
public import TopologyByExample.Forcing.PartitionForcing.Different.Model
public import TopologyByExample.Forcing.PartitionForcing.Model
public import TopologyByExample.Forcing.PartitionPromise.Model
public import TopologyByExample.Forcing.PartitionPromise.Uniformity
public import TopologyByExample.Forcing.PartitionQSet.Realised
public import TopologyByExample.Forcing.PartitionQSet.Uniformity
public import TopologyByExample.Forcing.ProperModels.CohenModel
public import TopologyByExample.Forcing.RandomGuess.Final
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Realised
public import TopologyByExample.Forcing.RandomTreeIteration.Model
public import TopologyByExample.Forcing.SouslinFree.Model
public import TopologyByExample.Forcing.TowerQSet.Realised
public import TopologyByExample.Forcing.Universe.AllLargePower
public import TopologyByExample.Forcing.Universe.RealisedCoherent
public import TopologyByExample.Forcing.Universe.RealisedHechler
public import TopologyByExample.Forcing.Universe.RealisedMixed
public import TopologyByExample.Forcing.Universe.RealisedNarrow
public import TopologyByExample.Forcing.Universe.RealisedQSet
public import TopologyByExample.Forcing.Universe.RealisedRandom
public import TopologyByExample.Forcing.Universe.RealisedRandomMartin
public import TopologyByExample.Forcing.Universe.RealisedSacks
public import TopologyByExample.Forcing.Universe.RealisedSouslinFree

/-!
# Agreement with the original Lean statements

Read the profile from the type of each original realisation in the thirteen-property
table at #1725. The list is ordered by cell, then by the two possible values of
Souslin's hypothesis, with the coding assignments collected at the end.
The construction theorem in `Table` is independent of this comparison.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- Recover the profile from a realisation theorem, without choosing a model. -/
@[expose] def profileOf {v : UniverseProfile} (_ : Realised.{0} v) : UniverseProfile := v

/-- The old certificates in the order used by `listed`. -/
@[expose] def snapshot : List UniverseProfile :=
  [profileOf realised_continuumHypothesis_tree,
   profileOf NoNewReals.realised_continuumHypothesis_souslinHypothesis,
   profileOf realised_martinAxiom,
   profileOf realised_largeTowerNumber_tree, profileOf realised_largeTowerNumber_noTree,
   -- Four choices per cell, in the order power/tree, plain/tree, power/SH, plain/SH.
   profileOf realised_all_large_power, profileOf realised_all_large,
   profileOf realised_mathias_cohen_noTree_power, profileOf realised_all_large_noTree,
   profileOf realised_mathias_power, profileOf realised_mathias,
   profileOf realised_mathias_noTree_power, profileOf realised_mathias_noTree,
   profileOf CanjarIteration.realised_canjar_power, profileOf CanjarIteration.realised_canjar,
   profileOf realised_bigFamilies_cohen_noTree_power, profileOf realised_bigFamilies_cohen_noTree,
   profileOf realised_filterMiller_power, profileOf realised_filterMiller,
   profileOf realised_filterMiller_noTree_power, profileOf realised_filterMiller_noTree,
   profileOf realised_hechler_power, profileOf realised_hechler,
   profileOf realised_hechler_noTree_power, profileOf realised_hechler_noTree,
   profileOf realised_random_bounding_power, profileOf realised_random_bounding,
   profileOf realised_random_martin_power, profileOf realised_random_martin,
   profileOf realised_laver_power, profileOf realised_laver,
   profileOf realised_laver_noTree_power, profileOf realised_laver_noTree,
   profileOf realised_fsRandom_power, profileOf realised_fsRandom,
   profileOf realised_narrow_noTree_power, profileOf realised_noSouslin_narrow,
   profileOf realised_cohen_power, profileOf realised_cohen,
   profileOf realised_noSouslin_cohen_power, profileOf realised_noSouslin_cohen,
   profileOf realised_random_cohen_power, profileOf realised_random_cohen,
   profileOf realised_random_keeping_power, profileOf realised_random_keeping,
   profileOf realised_miller_power, profileOf realised_miller,
   profileOf realised_miller_noTree_power, profileOf realised_miller_noTree,
   profileOf realised_noPartition_uniformity_power, profileOf realised_noPartition_uniformity,
   profileOf realised_noPartition_uniformity_noTree_power,
   profileOf realised_noPartition_uniformity_noTree,
   profileOf realised_random_power, profileOf realised_random,
   profileOf realised_partition_uniformity_noTree_power,
   profileOf realised_partition_uniformity_noTree,
   profileOf realised_noPartition_power, profileOf realised_noPartition,
   profileOf realised_noPartition_noTree_power, profileOf realised_noPartition_noTree,
   profileOf realised_sacks_power, profileOf realised_sacks,
   profileOf realised_sacks_noTree_power, profileOf realised_sacks_noTree,
   -- An uncountable Q-set, first with a tree, then with Souslin's hypothesis.
   profileOf realised_tower_qset_tree, profileOf realised_tower_qset_noTree,
   profileOf realised_qSet_borel, profileOf realised_qSet_borel_noSouslin,
   profileOf realised_qset_largeSplitting_tree, profileOf realised_qset_largeSplitting_noTree,
   profileOf realised_qSet_unsplit, profileOf realised_qSet_unsplit_noSouslin,
   profileOf realised_hechler_qset_tree, profileOf realised_hechler_qset_noTree,
   profileOf realised_qSet_measured, profileOf realised_qSet_measured_noSouslin,
   profileOf realised_qset_narrow_tree, profileOf realised_qset_narrow_noTree,
   profileOf realised_qset_tree, profileOf realised_qset_noTree,
   profileOf realised_qSet_splitting, profileOf realised_qSet_splitting_noSouslin,
   profileOf realised_qSet_coding, profileOf realised_qSet_coding_noSouslin,
   profileOf realised_qSet_noPartition_uniformity,
   profileOf realised_qSet_noPartition_noSouslin_uniformity,
   profileOf realised_qSet_partition_uniformity,
   profileOf realised_qSet_partition_noSouslin_uniformity,
   profileOf realised_qSet_noPartition, profileOf realised_qSet_noPartition_noSouslin,
   profileOf realised_qSet_partition, profileOf realised_qSet_partition_noSouslin]

/-- The newly constructed list agrees definitionally with the profiles extracted from
the original realisation theorems. -/
theorem listed_eq_snapshot : listed = snapshot := rfl

/-- Each old certificate now has a strict uniform forcing realisation at every universe
level. -/
theorem uniformlyPresented_of_mem_snapshot {v : UniverseProfile} (h : v ∈ snapshot) :
    UniformlyPresented.{u} v :=
  uniformlyPresented_of_mem_listed (listed_eq_snapshot.symm ▸ h)

/-- Every branching recipe in the snapshot can use the canonical internal
Boolean completion at every step, retaining its length across all grounds. -/
theorem booleanRecipe_of_mem_snapshot {v : UniverseProfile} (h : v ∈ snapshot) :
    ∃ n : ℕ, ∀ M : CTM.{u}, CommonGround M →
      ∃ r : CTM.Recipe (fun N => v.Holds N.carrier) (n + 1) M, r.IsBoolean :=
  CTM.Builds.boolean (uniformlyPresented_of_mem_snapshot h)

/-- One and the same ground model supplies all 93 profiles. Each history is
nonempty, retains its generics and consists entirely of strict Boolean steps. -/
theorem boolean_snapshot :
    snapshot.length = 93 ∧ snapshot.Nodup ∧
      ∃ M : CTM.{u}, CommonGround M ∧ ∀ v ∈ snapshot, ∃ N : CTM.{u}, v.Holds N.carrier ∧
        ∃ t : M.History N, 0 < t.length ∧ t.StrictBoolean := by
  obtain ⟨M, hM⟩ := exists_commonGround.{u}
  refine ⟨listed_eq_snapshot ▸ listed_length, listed_eq_snapshot ▸ listed_nodup,
    M, hM, fun v hv => ?_⟩
  obtain ⟨n, h⟩ := booleanRecipe_of_mem_snapshot.{u} hv
  obtain ⟨_, hr⟩ := h M hM
  obtain ⟨N, hN, t, ht, hb⟩ := hr.run
  exact ⟨N, hN, t, ht.symm ▸ Nat.succ_pos n, hb⟩

end TopologyByExample.Forcing.UniverseProfile
