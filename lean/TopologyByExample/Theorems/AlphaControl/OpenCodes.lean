/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.OpenDelete
public import TopologyByExample.Theorems.AlphaFanProfile

/-!
# Exact complexity of open sets from the finite fan game

On countable Hausdorff spaces the open codes are Fσ precisely when
only finitely many points are nonisolated and II wins the finite fan
game by a Markov strategy at each point. With these strategies alone,
infinitely many nonisolated points give Fσδ-completeness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

open Control Games

variable {X : Type*} [TopologicalSpace X] {f : ℕ → X}

namespace Control

/-- Every nondiscrete layer contributes a full row of independent bits.
The open set exposing a layer misses all subsequent rows. -/
theorem OpenLayers.hard [T1Space X] (hl : OpenLayers X)
    (hf : Surjective f) (h : ∀ x : X, FanMarkov .fin x) :
    FSigmaDeltaHard (openCodes f) := by
  obtain ⟨W, ho, hw⟩ := hl
  let D (i : ℕ) := W i \ ⋃ j < i, W j
  choose x hx ht using fun i ↦ not_discrete_iff.mp (hw i)
  choose B hb using fun i ↦ blocks_of_markov (h (x i)) (ht i)
  let E (a : ℕ × ℕ) := B a.1 a.2
  have earlier {y : X} {i j : ℕ} (hy : y ∈ D i) (hy' : y ∈ W j) : i ≤ j :=
    le_of_not_gt fun h ↦ hy.2 (mem_iUnion₂.mpr ⟨j, h, hy'⟩)
  have unique {y : X} {i j : ℕ} (hy : y ∈ D i) (hy' : y ∈ D j) : i = j :=
    le_antisymm (earlier hy hy'.1) (earlier hy' hy.1)
  have sub (a : ℕ × ℕ) : E a ⊆ D a.1 := ((hb a.1).sub a.2).trans sdiff_subset
  have hd : Pairwise (Disjoint on E) := by
    rintro ⟨i, j⟩ ⟨k, l⟩ hn
    refine disjoint_left.mpr fun y hy hz ↦ ?_
    obtain rfl : i = k := unique (sub _ hy) (sub _ hz)
    exact disjoint_left.mp ((hb i).disjoint (show j ≠ l from
      fun he ↦ hn (Prod.ext rfl he))) hy hz
  have hr : Reduces finiteRows (openCodes f) := by
    refine reduces_of_deleted (W := ⋃ i, W i) hf hd fun z ↦ ⟨?_, ?_⟩
    · intro hz
      refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
      obtain ⟨n, hn⟩ := mem_iUnion.mp hy.1
      refine deleted_mem (B := E) (fun a ↦ (hb a.1).finite a.2) hy ((ho n).mem_nhds hn)
        (subset_iUnion W n) ?_
      refine ((finite_Iic n).biUnion fun i _ ↦ (hz i).image (Prod.mk i)).subset ?_
      rintro ⟨i, j⟩ ⟨hij, y, hy, he⟩
      exact mem_iUnion₂.mpr ⟨i, earlier (sub _ he) hy, j, hij, rfl⟩
    intro hu i
    have hi : x i ∈ deleted (⋃ k, W k) E z := by
      refine ⟨mem_iUnion.mpr ⟨i, (hx i).1⟩, ?_⟩
      rintro ⟨k, j⟩ hm
      obtain rfl : i = k := unique (hx i) (sub _ hm)
      exact (((hb i).sub j hm).2 rfl).elim
    exact ((hb i).finite_deleted (hu.mem_nhds hi)).subset
      fun j hj ↦ deleted_disjoint (i := (i, j)) hj
  exact fun A ha ↦ (finiteRows_complete.2 A ha).trans hr

end Control

/-- On a countable Hausdorff space the finite Markov condition at
all points plus finitely many nonisolated points gives exactly an Fσ
topology. Arbitrary surjective enumerations are allowed. -/
theorem sigmaCompact_openCodes_iff [T2Space X] (hf : Surjective f) :
    IsSigmaCompact (openCodes f) ↔
      {x : X | ¬IsOpen ({x} : Set X)}.Finite ∧ ∀ x : X, FanMarkov .fin x := by
  refine ⟨fun ha ↦ ?_, fun ⟨hs, h⟩ ↦ fSigma_iff_sigmaCompact.mp
    (openCodes_fSigma_of_finite hf hs h)⟩
  have h := fanMarkov_of_sigmaCompact_opens hf ha
  refine ⟨not_infinite.mp fun hi ↦ ?_, h⟩
  exact ((openLayers_of_infinite hi).hard hf h).not_fSigma (fSigma_iff_sigmaCompact.mpr ha)

/-- In the presence of the strategies, infinitely many nonisolated
points suffice for Fσδ-completeness of the open codes. -/
theorem openCodes_complete_of_infinite [T2Space X] (hf : Surjective f)
    (h : ∀ x : X, FanMarkov .fin x) (hi : {x : X | ¬IsOpen ({x} : Set X)}.Infinite) :
    FSigmaDeltaComplete (openCodes f) :=
  ⟨openCodes_fSigmaDelta hf h, (openLayers_of_infinite hi).hard hf h⟩

/-- Finitely many nonisolated points, at least one, give Fσ-completeness.
For this direction T₁ suffices. -/
theorem openCodes_complete_of_finite [T1Space X] (hf : Surjective f)
    (h : ∀ x : X, FanMarkov .fin x) (hs : {x : X | ¬IsOpen ({x} : Set X)}.Finite)
    (hn : ∃ x : X, ¬IsOpen ({x} : Set X)) :
    FSigmaComplete (openCodes f) := by
  obtain ⟨x, hx⟩ := hn
  exact ⟨openCodes_fSigma_of_finite hf hs h, openCodes_hard hf hx (h x)⟩

end TopologyByExample.Alpha
