/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Symmetric.LimitLine
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Common properties of the symmetrizable test spaces

The real line is a closed subspace, so each test space is noncompact.
Over a countable space, a single infinite converging set gives all the
remaining properties, including nonuniqueness of sequential limits and
failure of coherence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

/-- Simultaneous topological properties of the two line examples. -/
structure SymmetricWitness (Y : Type) [TopologicalSpace Y] : Prop where
  /-- A symmetric distance presents the topology. -/
  symmetrizable : Develop.Symmetrizable Y
  /-- Singletons are closed. -/
  t1 : T1Space Y
  /-- Closure is detected by sequences. -/
  frechet : FrechetUrysohnSpace Y
  /-- Countably many compact sets cover the space. -/
  sigmaCompact : SigmaCompactSpace Y
  /-- The space has a countable network. -/
  network : CountableNetwork Y
  /-- Irreducible closed sets have generic points. -/
  sober : SoberSpace Y
  /-- The space is well-filtered. -/
  wellFiltered : WellFilteredSpace Y
  /-- The isolated points are dense. -/
  denseIsolated : DenseIsolatedPoints Y
  /-- A countable deletion leaves a totally disconnected space. -/
  countableDispersion : HasCountableDispersionSet Y
  /-- The size is continuum. -/
  cardinality : #Y = 𝔠
  /-- No finite subcover is possible for some open cover. -/
  notCompact : ¬CompactSpace Y
  /-- Some two compact saturated sets have noncompact intersection. -/
  notCoherent : ¬CoherentSpace Y
  /-- Some sequence has more than one limit. -/
  notUnique : ¬UniqueSequentialLimitsSpace Y
  /-- The space fails Hausdorff separation. -/
  notT2 : ¬T2Space Y
  /-- Two distinct points are joined by a path. -/
  notTotallyPathDisconnected : ¬TotallyPathDisconnectedSpace Y

namespace LimitLine

variable {X : Type} [TopologicalSpace X] {x : X}

/-- Removing the isolated copy of X leaves the real line as a closed subspace. -/
theorem closedEmbedding_line : IsClosedEmbedding (line : ℝ → LimitLine x) := by
  refine ⟨embedding_line, isOpen_compl_iff.mp (isOpen_iff.mpr ⟨?_, ?_⟩)⟩
  · rw [preimage_compl, preimage_range, compl_univ]
    exact isOpen_empty
  exact fun r h ↦ (h (mem_range_self r)).elim

/-- The line of common limits is never compact. -/
theorem not_compact : ¬CompactSpace (LimitLine x) :=
  not_compactSpace_iff.mpr closedEmbedding_line.noncompactSpace

variable [Countable X]

/-- One infinite converging set supplies all the topological conditions. -/
theorem witness {A : Set X} (hi : A.Infinite) (ha : Converges x A) :
    SymmetricWitness (LimitLine x) := by
  have : Develop.Symmetrizable (LimitLine x) := symmetrizable
  refine ⟨this, Develop.t1, frechet, sigmaCompact, countableNetwork, sober, wellFiltered,
    denseIsolated hi ha, countableDispersion, cardinality, not_compact, not_coherent hi ha,
    not_unique hi ha, ?_, not_totallyPathDisconnected⟩
  intro h
  have : KCSpace (LimitLine x) := kcSpace_of_t2Space
  exact not_unique hi ha uniqueSequentialLimitsSpace_of_kcSpace

/-- Failure of the full dichotomy supplies a converging row. -/
theorem witness_of_not_full (h : ¬FullAt x) : SymmetricWitness (LimitLine x) := by
  by_contra hn
  exact h fun s hs ↦ (hn (witness (hs 0).2.1 (hs 0).2.2)).elim

/-- Failure of the partial dichotomy supplies a converging row. -/
theorem witness_of_not_partial (h : ¬PartialAt x) : SymmetricWitness (LimitLine x) := by
  by_contra hn
  exact h fun s hs ↦ (hn (witness (hs 0).2.1 (hs 0).2.2)).elim

end LimitLine

end TopologyByExample.Alpha
