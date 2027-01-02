/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Topology
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Transport of cubes and convergent subsequences between transitive models

The old finite-coordinate cylinders still give a basis when interpreted in the larger
cube. Old points are dense, and convergence along a fixed old set of indices is absolute.
A newly convergent subsequence of a previously bad sequence must use new indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  {I x y a F U : ZFSet.{u}}

/-- All old points are new-model points. -/
theorem points_mono (h : M ⊆ N) (hI : I ∈ M) : powersetIn M I ⊆ powersetIn N I := by
  intro y hy
  obtain ⟨hy, hs⟩ := (mem_powersetIn hI).mp hy
  exact (mem_powersetIn (h hI)).mpr ⟨h hy, hs⟩

/-- The trace of an interpreted cylinder on the old points is the old cylinder. -/
theorem cylinder_trace (h : M ⊆ N) (hI : I ∈ M) (F x : ZFSet.{u}) :
    cylinder N I F x ∩ powersetIn M I = cylinder M I F x := by
  apply ZFSet.ext
  intro y
  rw [ZFSet.mem_inter, mem_cylinder, mem_cylinder]
  exact ⟨fun ⟨⟨_, he⟩, hy⟩ ↦ ⟨hy, he⟩, fun ⟨hy, he⟩ ↦ ⟨⟨points_mono h hI hy, he⟩, hy⟩⟩

/-- Every new open neighbourhood contains a cylinder around its point coded by old data. -/
theorem exists_old_cylinder (h : M ⊆ N) (hI : I ∈ M) (hU : U ∈ opens N I) (hy : y ∈ U) :
    ∃ F ∈ finSubsetsIn M I, ∃ z ∈ powersetIn M I,
      y ∈ cylinder N I F z ∧ cylinder N I F z ⊆ U := by
  obtain ⟨⟨-, hUs⟩, ho⟩ := (mem_opens (h hI)).mp hU
  obtain ⟨F, hF, he⟩ := ho y hy
  rw [finSubsetsIn_eq_of_subset h hI] at hF
  have hz := mem_finSubsetsIn_of_subset (G := y ∩ F) hI hF fun _ hi ↦
    (ZFSet.mem_inter.mp hi).2
  have ha : Agrees F y (y ∩ F) := fun i hi ↦
    (and_iff_left hi).symm.trans ZFSet.mem_inter.symm
  refine ⟨F, hF, y ∩ F, (mem_powersetIn hI).mpr
    ⟨mem_of_mem_finSubsetsIn hI hz, subset_of_mem_finSubsetsIn hI hz⟩,
    mem_cylinder.mpr ⟨hUs hy, ha⟩, fun z hz ↦ ?_⟩
  obtain ⟨hz, hag⟩ := mem_cylinder.mp hz
  exact he z hz fun i hi ↦ (hag i hi).trans (ha i hi).symm

/-- The old points are dense in the recomputed cube. -/
theorem old_dense (h : M ⊆ N) (hI : I ∈ M) :
    ∀ y ∈ powersetIn N I, Internal.Adherent (opens N I) (powersetIn M I) y := by
  intro y _ U hU hyU
  obtain ⟨F, -, z, hz, -, hs⟩ := exists_old_cylinder h hI hU hyU
  exact ⟨z, hz, hs (self_mem_cylinder F (points_mono h hI hz))⟩

/-- All old sequences are sequences in the larger cube. -/
theorem sequences_mono (h : M ⊆ N) (hI : I ∈ M) :
    funsIn M ZFSet.omega (powersetIn M I) ⊆ funsIn N ZFSet.omega (powersetIn N I) := by
  intro x hx
  obtain ⟨hx, hf⟩ := (mem_funsIn omega_mem (powersetIn_mem hI)).mp hx
  exact (mem_funsIn omega_mem (powersetIn_mem (h hI))).mpr
    ⟨h hx, isFunc_mono hf (points_mono h hI)⟩

/-- Absolute convergence despite a possible change in the topology. -/
theorem convergesAlong_absolute (h : M ⊆ N) (hI : I ∈ M)
    (hx : x ∈ funsIn M ZFSet.omega (powersetIn M I)) (ha : a ⊆ ZFSet.omega)
    (hy : y ∈ powersetIn M I) :
    Internal.ConvergesAlong (opens N I) x a y ↔ Internal.ConvergesAlong (opens M I) x a y :=
  (convergesAlong_iff (h hI) (sequences_mono h hI hx) ha (points_mono h hI hy)).trans
    (convergesAlong_iff hI hx ha hy).symm

/-- An old sequence with an old infinite set of selected indices cannot acquire a new limit. -/
theorem limit_absolute (h : M ⊆ N) (hI : I ∈ M)
    (hx : x ∈ funsIn M ZFSet.omega (powersetIn M I)) (ha : a ∈ M) (hai : IsInfiniteSubOmega a)
    (hy : y ∈ powersetIn N I) (hc : Internal.ConvergesAlong (opens N I) x a y) :
    y ∈ powersetIn M I ∧ Internal.ConvergesAlong (opens M I) x a y := by
  have hc' := (convergesAlong_iff (h hI) (sequences_mono h hI hx) hai.1 hy).mp hc
  have hyo := hc'.reflect hI ((mem_funsIn omega_mem (powersetIn_mem hI)).mp hx).1 ha hai
    ((mem_powersetIn (h hI)).mp hy).2
  exact ⟨hyo, (convergesAlong_iff hI hx hai.1 hyo).mpr hc'⟩

/-- If the cube becomes sequentially compact, the extension must add an infinite real. -/
theorem new_indices (h : M ⊆ N) (hI : I ∈ M)
    (hm : ¬ Internal.SeqCompact M (powersetIn M I) (opens M I))
    (hn : Internal.SeqCompact N (powersetIn N I) (opens N I)) :
    ∃ a ∈ powersetIn N ZFSet.omega, IsInfiniteSubOmega a ∧ a ∉ M := by
  unfold Internal.SeqCompact at hm
  push Not at hm
  obtain ⟨x, hx, hb⟩ := hm
  obtain ⟨a, ha, hai, y, hy, hc⟩ := hn x (sequences_mono h hI hx)
  refine ⟨a, ha, hai, fun haM ↦ ?_⟩
  obtain ⟨hyo, ho⟩ := limit_absolute h hI hx haM hai hy hc
  exact hb a ((mem_powersetIn omega_mem).mpr ⟨haM, hai.1⟩) hai y hyo ho

/-- Forcing without new reals preserves failure of sequential compactness on old indices. -/
theorem not_seqCompact_of_same_reals (h : M ⊆ N) (hI : I ∈ M)
    (he : powersetIn N ZFSet.omega = powersetIn M ZFSet.omega)
    (hm : ¬ Internal.SeqCompact M (powersetIn M I) (opens M I)) :
    ¬ Internal.SeqCompact N (powersetIn N I) (opens N I) := by
  intro hn
  obtain ⟨a, ha, -, hna⟩ := new_indices h hI hm hn
  rw [he] at ha
  exact hna (trans (powersetIn_mem omega_mem) ha)

end TopologyByExample.Forcing.InternalCube
