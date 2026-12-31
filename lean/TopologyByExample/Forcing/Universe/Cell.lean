/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Profile

/-!
# Assembling a universe profile

Nine of the thirteen properties say which cell and row of the classification a model belongs to.
This file states them together, as `UniverseProfile.Cell`, and completes them to a full profile in
the presence of a Souslin tree when there is no uncountable `Q`-set. The passage from a model with a
suitable pair of Souslin trees to one without uncountable `Q`-sets keeps the cell.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- The model `M` has the truth values given by `v` for the cardinal conditions, Borel's
conjecture and the partition into closed sets. -/
structure Cell (v : UniverseProfile) (M : Set ZFSet.{u}) [TransitiveModel M] : Prop where
  ch : v.ch ↔ CHIn M
  largePower : v.largePower ↔ ¬ PowerAleph1EqContinuumIn M
  smallSplitting : v.smallSplitting ↔ SplittingNumberEqAleph1In M
  largeBounding : v.largeBounding ↔ ¬ BoundingNumberEqAleph1In M
  largeDominating : v.largeDominating ↔ ¬ DominatingNumberEqAleph1In M
  largeCovering : v.largeCovering ↔ ¬ MeagreCoveringEqAleph1In M
  largeUniformity : v.largeUniformity ↔ ¬ MeagreUniformityEqAleph1In M
  borel : v.borel ↔ BorelIn M
  closedPartition : v.closedPartition ↔ ClosedPartitionIn M

variable {v : UniverseProfile} {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A model with a Souslin tree, no uncountable `Q`-set and `𝔱 = ℵ₁` has the profile of its
cell. -/
theorem Cell.holds (h : v.Cell M) (hS : ExistsBinarySouslinTreeIn M) (hQ : ¬ ExistsQSetIn M)
    (ht : TowerNumberEqAleph1In M) (h1 : v.largeTower = false) (h2 : v.noQSet = true)
    (h3 : v.martin = false) (h4 : v.souslinHypothesis = false) : v.Holds M where
  ch := h.ch
  largePower := h.largePower
  smallSplitting := h.smallSplitting
  largeTower := by simp [h1, ht]
  largeBounding := h.largeBounding
  largeDominating := h.largeDominating
  largeCovering := h.largeCovering
  largeUniformity := h.largeUniformity
  noQSet := by simp [h2, hQ]
  borel := h.borel
  martin := by
    simpa [h3] using fun h ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h hS
  souslinHypothesis := by simp [h4, hS]
  closedPartition := h.closedPartition

/-- Adding a branch keeps the cell if it preserves a negative partition value. -/
theorem Cell.of_branch {N : Set ZFSet.{u}} [TransitiveModel N] (h : v.Cell M)
    (hN : BranchProperties M N) (hB : v.borel = true → v.largeBounding = true)
    (hP : v.closedPartition = false → ¬ ClosedPartitionIn N) : v.Cell N where
  ch := h.ch.trans hN.ch.symm
  largePower := h.largePower.trans (not_congr hN.power.symm)
  smallSplitting := h.smallSplitting.trans hN.splitting.symm
  largeBounding := h.largeBounding.trans (not_congr hN.bounding.symm)
  largeDominating := h.largeDominating.trans (not_congr hN.dominating.symm)
  largeCovering := h.largeCovering.trans (not_congr hN.covering.symm)
  largeUniformity := h.largeUniformity.trans (not_congr hN.uniformity.symm)
  borel := by
    refine ⟨fun hv ↦ hN.borel (h.largeBounding.mp (hB hv)) (h.borel.mp hv), fun hb ↦ ?_⟩
    by_contra hv
    exact hN.not_borel (fun h' ↦ hv (h.borel.mpr h')) hb
  closedPartition := by
    refine ⟨fun hv ↦ hN.partition (h.closedPartition.mp hv), fun hp ↦ ?_⟩
    by_contra hv
    exact hP (by simpa using hv) hp

/-- The case of a second Souslin tree surviving the branch extension. -/
theorem Cell.removesQSets {N : Set ZFSet.{u}} [TransitiveModel N] (h : v.Cell M)
    (hN : RemovesQSets M N) (hB : v.borel = true → v.largeBounding = true)
    (hP : v.closedPartition = false → ¬ ClosedPartitionIn N) : v.Cell N :=
  h.of_branch hN.toBranchProperties hB hP

end TopologyByExample.Forcing.UniverseProfile
