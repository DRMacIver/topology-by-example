/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Closed
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Theorems.RigidStarTree
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.Transversal.Grid.Large
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Two extensions of the Cantor cube of weight continuum

The tree of rigid stars is uniquely homogeneous and fails both
transversal dichotomies in every neighbourhood of every point.
The closed extension is biconnected. Its new point is a cut point,
a dispersion point and the only point where either dichotomy holds.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CantorCubeContinuum

open Alpha (FullAt PartialAt FullTransversalDichotomy PartialTransversalDichotomy)

/-- The continuum supplies sufficiently many non-indiscrete coordinates
to realise both obstructions. -/
theorem not_transversal :
    ¬FullTransversalDichotomy Space ∧ ¬PartialTransversalDichotomy Space :=
  Alpha.Transversal.Grid.failure_cube
    (Cardinal.mk_real.symm ▸ CardinalCharacteristics.boundingNumber_le_continuum)

/-- The uniquely homogeneous tree of rigid cylinder blocks over the cube. -/
abbrev HomogeneousStar := RigidStarTree.Extension Space

/-- Each singleton has closed trace in each star. -/
theorem star_t1 : T1Space HomogeneousStar :=
  (RigidStarTree.extension (X := Space)).1

/-- A unique homeomorphism takes any given vertex to any other. -/
theorem star_unique : UniquelyHomogeneousSpace HomogeneousStar :=
  (RigidStarTree.extension (X := Space)).2.1

/-- A star is a nontrivial hyperconnected subspace, ruling out Hausdorffness. -/
theorem star_not_t2 : ¬T2Space HomogeneousStar := by
  intro h
  let e := RigidStarTree.labeling Space
  have he : IsEmbedding (RigidStarTree.arm e 1) :=
    IsEmbedding.of_leftInverse (RigidStarTree.retract _ _)
      (RigidStarTree.project_cont _ _) (RigidStarTree.arm_cont _ _)
  have : T2Space (RigidStarTree.Block Space) := he.t2Space
  obtain ⟨a, b, hab⟩ := exists_pair_ne (RigidStarTree.Block Space)
  exact hab (PreirreducibleSpace.isPreirreducible_univ.subsingleton (mem_univ a) (mem_univ b))

/-- The embedded cube contains a copy of the Stone–Čech compactification of ℕ. -/
theorem star_beta : ContainsBetaNat HomogeneousStar := by
  obtain ⟨_, he⟩ := containsBetaNat.out
  exact ⟨_, (RigidStarTree.include_embedding (X := Space)).comp he⟩

/-- The full dichotomy fails on the copy of the cube at height zero. -/
theorem star_not_full : ¬FullTransversalDichotomy HomogeneousStar :=
  fun h ↦ not_transversal.1 (h.of_embedding RigidStarTree.include_embedding)

/-- The partial dichotomy fails on the same copy of the cube. -/
theorem star_not_partial : ¬PartialTransversalDichotomy HomogeneousStar :=
  fun h ↦ not_transversal.2 (h.of_embedding RigidStarTree.include_embedding)

/-- A uniquely homogeneous counterexample to both dichotomies. -/
theorem star_witness :
    UniquelyHomogeneousSpace HomogeneousStar ∧
    ¬FullTransversalDichotomy HomogeneousStar ∧
    ¬PartialTransversalDichotomy HomogeneousStar :=
  ⟨star_unique, star_not_full, star_not_partial⟩

/-- The two failures persist at each point in any of its neighbourhoods. -/
theorem star_neighbourhoods (x : HomogeneousStar) {U : Set HomogeneousStar} (h : U ∈ 𝓝 x) :
    ¬FullAt (⟨x, mem_of_mem_nhds h⟩ : U) ∧ ¬PartialAt (⟨x, mem_of_mem_nhds h⟩ : U) := by
  have := star_unique
  have : HomogeneousSpace HomogeneousStar := HomeoGroups.uniquelyHomogeneous_homogeneous
  obtain ⟨hf, hp⟩ := Alpha.transversalAt_iff_of_homogeneous x
  obtain ⟨hu, hv⟩ := Alpha.transversalAt_iff_of_mem_nhds h
  exact ⟨fun ht ↦ star_not_full (hf.mp (hu.mpr ht)),
    fun ht ↦ star_not_partial (hp.mp (hv.mpr ht))⟩

open ClosedExtension (point)

/-- A vertex of the cube and the added point are distinct. -/
theorem closed_nontrivial : Nontrivial (ClosedExtension Space) :=
  ⟨_, _, ClosedExtension.some_ne_point (fun _ : ℝ ↦ false)⟩

/-- The new point is at once generic, a cut point and a dispersion point. -/
theorem closed_puncture :
    Dense ({point} : Set (ClosedExtension Space)) ∧
    ¬IsPreconnected ({point}ᶜ : Set (ClosedExtension Space)) ∧
    IsTotallyDisconnected ({point}ᶜ : Set (ClosedExtension Space)) := by
  refine ⟨ClosedExtension.dense_singleton_point, ?_, ?_⟩
  · rw [← ClosedExtension.range_some, ← image_univ,
      ClosedExtension.isEmbedding_some.isInducing.isPreconnected_image,
      ← preconnectedSpace_iff_univ]
    exact not_preconnectedSpace
  · rw [← ClosedExtension.range_some]
    exact ClosedExtension.isEmbedding_some.isTotallyDisconnected_range.mpr inferInstance

/-- A biconnected counterexample to both dichotomies with a cut point
and a dispersion point. -/
theorem closed_witness :
    BiconnectedSpace (ClosedExtension Space) ∧ HasCutPoint (ClosedExtension Space) ∧
    HasDispersionPoint (ClosedExtension Space) ∧
    ¬FullTransversalDichotomy (ClosedExtension Space) ∧
    ¬PartialTransversalDichotomy (ClosedExtension Space) := by
  have hd : HasDispersionPoint (ClosedExtension Space) :=
    { exists_point := ⟨point, closed_puncture.2.2⟩ }
  exact ⟨inferInstance, { exists_point := ⟨point, closed_puncture.2.1⟩ }, hd,
    fun h ↦ not_transversal.1 (ClosedExtension.fullTransversalDichotomy_iff.mp h),
    fun h ↦ not_transversal.2 (ClosedExtension.partialTransversalDichotomy_iff.mp h)⟩

private theorem cube_homogeneous : HomogeneousSpace Space := by
  constructor
  intro x y
  let e (r : ℝ) := (Equiv.swap (x r) (y r)).toHomeomorphOfDiscrete
  exact ⟨Homeomorph.piCongrRight e, funext fun r ↦ Equiv.swap_apply_left (x r) (y r)⟩

/-- Only the added point satisfies either local dichotomy, even after
restricting to an arbitrary neighbourhood of the point being tested. -/
theorem closed_neighbourhoods (z : ClosedExtension Space) {U : Set (ClosedExtension Space)}
    (h : U ∈ 𝓝 z) :
    (FullAt (⟨z, mem_of_mem_nhds h⟩ : U) ↔ z = point) ∧
    (PartialAt (⟨z, mem_of_mem_nhds h⟩ : U) ↔ z = point) := by
  obtain ⟨hu, hv⟩ := Alpha.transversalAt_iff_of_mem_nhds h
  rw [← hu, ← hv]
  cases z with
  | point =>
    exact ⟨iff_of_true ClosedExtension.transversalAt_point.1 rfl,
      iff_of_true ClosedExtension.transversalAt_point.2 rfl⟩
  | coe x =>
    have := cube_homogeneous
    obtain ⟨hf, hp⟩ := Alpha.transversalAt_iff_of_homogeneous x
    obtain ⟨hs, ht⟩ := ClosedExtension.transversalAt_some x
    exact ⟨iff_of_false (mt (hs.trans hf).mp not_transversal.1) (ClosedExtension.some_ne_point x),
      iff_of_false (mt (ht.trans hp).mp not_transversal.2) (ClosedExtension.some_ne_point x)⟩

end TopologyByExample.CantorCubeContinuum
