/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingTable
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Ordinary
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Special
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Rows
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.FSRandom.Bounding

/-!
# The realised profiles of the thirteen properties

There are five profiles outside the sixteen cells, and each cell has six: `2^ℵ₁` and Souslin's
hypothesis vary freely without an uncountable Q-set, and Souslin's hypothesis alone with one.
Every profile in the list has a uniform recipe, and the implications between the thirteen
properties exclude every other profile.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open Pattern

/-- All profiles of the thirteen properties that occur in some model. -/
@[expose] def profiles : List UniverseProfile :=
  [continuumHypothesis false, continuumHypothesis true, martinAxiom,
    largeTowerNumber false, largeTowerNumber true] ++
  cells.flatMap fun x ↦ [x.ordinary true false, x.ordinary false false,
    x.ordinary true true, x.ordinary false true, x.coding false, x.coding true]

theorem profiles_length : profiles.length = 101 := by decide

theorem profiles_nodup : profiles.Nodup := by decide +kernel

/-- From every common ground there is a uniform recipe of strict steps
satisfying all thirteen entries for every choice of generics. -/
theorem uniformlyPresented_of_mem {v : UniverseProfile} (h : v ∈ profiles) :
    UniformlyPresented.{u} v := by
  simp only [profiles, List.mem_append, List.mem_flatMap, List.mem_cons, List.not_mem_nil,
    or_false] at h
  rcases h with (rfl | rfl | rfl | rfl | rfl) | ⟨x, hx, rfl | rfl | rfl | rfl | rfl | rfl⟩
  · exact uniform_ch_tree
  · exact uniform_ch_noTree
  · exact uniform_martin
  · exact uniform_tower_tree
  · exact uniform_tower_noTree
  all_goals first | exact four_of_mem x hx _ _ | exact bothCodes_of_mem x hx _

/-- Every recipe can use the canonical internal Boolean completion at every step, retaining its
length across all grounds. -/
theorem booleanRecipe_of_mem {v : UniverseProfile} (h : v ∈ profiles) :
    ∃ n : ℕ, ∀ M : CTM.{u}, CommonGround M →
      ∃ r : CTM.Recipe (fun N ↦ v.Holds N.carrier) (n + 1) M, r.IsBoolean :=
  CTM.Builds.boolean (uniformlyPresented_of_mem h)

/-- The implications between the thirteen properties, as a test on profiles. -/
private def consistent (v : UniverseProfile) : Bool :=
  (!v.ch || v.largePower && v.smallSplitting && !v.largeTower && !v.largeDominating &&
    !v.largeUniformity && v.closedPartition) &&
  (!v.largePower || v.noQSet) &&
  (!v.largeTower || v.largeCovering && !v.smallSplitting && !v.noQSet && v.largeBounding) &&
  (v.smallSplitting || v.largeUniformity && v.largeDominating) &&
  (!v.largeBounding || v.largeUniformity && v.largeDominating) &&
  (!v.largeCovering || v.largeDominating && !v.borel) &&
  (!v.borel || v.largeBounding) &&
  (!v.martin || v.largeTower && v.souslinHypothesis) &&
  (!v.closedPartition || !v.largeDominating)

private theorem mem_of_consistent : ∀ ch p s t b d c n q B m o P : Bool,
    (!consistent ⟨ch, p, s, t, b, d, c, n, q, B, m, o, P⟩ ||
      profiles.contains ⟨ch, p, s, t, b, d, c, n, q, B, m, o, P⟩) = true := by
  decide +kernel

/-- The implications between the thirteen properties leave only the listed profiles. -/
theorem Holds.mem_profiles {v : UniverseProfile} {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : v.Holds M) : v ∈ profiles := by
  have key : (v.ch → v.largePower ∧ v.smallSplitting ∧ ¬ v.largeTower ∧ ¬ v.largeDominating ∧
        ¬ v.largeUniformity ∧ v.closedPartition) ∧
      (v.largePower → v.noQSet) ∧
      (v.largeTower → v.largeCovering ∧ ¬ v.smallSplitting ∧ ¬ v.noQSet) ∧
      (¬ v.smallSplitting → v.largeUniformity ∧ v.largeDominating) ∧
      (v.largeTower → v.largeBounding) ∧
      (v.largeBounding → v.largeUniformity ∧ v.largeDominating) ∧
      (v.largeCovering → v.largeDominating ∧ ¬ v.borel) ∧
      (v.borel → v.largeBounding) ∧
      (v.martin → v.largeTower ∧ v.souslinHypothesis) ∧
      (v.closedPartition → ¬ v.largeDominating) := by
    rw [h.ch, h.largePower, h.smallSplitting, h.largeTower, h.largeBounding, h.largeDominating,
      h.largeCovering, h.largeUniformity, h.noQSet, h.borel, h.martin, h.souslinHypothesis,
      h.closedPartition]
    refine ⟨fun hc ↦ ⟨chIn_implies_not_powerAleph1EqContinuumIn hc,
        chIn_implies_splittingNumberEqAleph1In hc,
        not_not_intro (chIn_implies_towerNumberEqAleph1In hc),
        not_not_intro (chIn_implies_dominatingNumberEqAleph1In hc),
        not_not_intro (existsLuzinSetIn_implies_meagreUniformityEqAleph1In
          (chIn_implies_existsLuzinSetIn hc)), closedPartitionIn_of_chIn hc⟩,
      fun hp hQ ↦ hp hQ.powerAleph1EqContinuumIn,
      fun ht ↦ ⟨mt CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In ht,
        mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht,
        not_not_intro (existsQSetIn_of_not_towerNumberEqAleph1In ht)⟩,
      fun hs ↦ ⟨mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs,
        mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs⟩,
      mt boundingNumberEqAleph1In_implies_towerNumberEqAleph1In,
      fun hb ↦ ⟨mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb,
        mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb⟩,
      fun hc ↦ ⟨mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc,
        not_borelIn_of_not_meagreCoveringEqAleph1In hc⟩,
      fun hB hb ↦ not_borelIn_of_boundingNumberEqAleph1In hb hB,
      fun hM ↦ ⟨martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hM,
        martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hM⟩,
      fun hP hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP⟩
  have hc : consistent v = true := by
    simp only [consistent, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true']
    simp only [Bool.not_eq_true] at key
    grind
  have := mem_of_consistent v.ch v.largePower v.smallSplitting v.largeTower v.largeBounding
    v.largeDominating v.largeCovering v.largeUniformity v.noQSet v.borel v.martin
    v.souslinHypothesis v.closedPartition
  simpa [hc] using this

/-- A profile occurs in some countable transitive model if and only if it is in the list. -/
theorem realised_iff {v : UniverseProfile} : v.Realised.{u} ↔ v ∈ profiles :=
  ⟨fun ⟨_, h⟩ ↦ h.mem_profiles, fun h ↦ (uniformlyPresented_of_mem h).presented.realised⟩

end TopologyByExample.Forcing.UniverseProfile
