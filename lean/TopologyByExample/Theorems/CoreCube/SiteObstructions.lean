/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SiteExtension
public import TopologyByExample.Theorems.CoreCube.RowClosed
public import TopologyByExample.Theorems.CoreCube.RowCompact
public import TopologyByExample.Theorems.CoreCube.RowSeparation
import TopologyByExample.Theorems.ArtinianSumActions
import TopologyByExample.Theorems.FixedPointRetractions
import TopologyByExample.Theorems.RetractGames
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.TinyBundle048
import Mathlib.Topology.DiscreteSubset

/-!
# Obstructions from marked rows in an arbitrary site extension

The bare row space is both an open subspace and a retract. The closed
tail beyond a branch still has no closed point in the larger space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CoreCube.SiteExtension

open Space

variable {A : Design} {Y : Type} [TopologicalSpace Y] (L : SiteExtension A Y)

include L

theorem not_fixedPointProperty : ¬FixedPointProperty Y :=
  fun _ ↦ Space.not_fixedPointProperty
    (FixedPointProperty.of_retraction ⟨L.r, L.cont⟩ ⟨L.i, L.emb.continuous⟩ L.left)

theorem not_semiregularSpace : ¬SemiregularSpace Y :=
  fun _ ↦ Space.not_semiregularSpace (SemiregularSpace.of_isOpenEmbedding L.emb)

theorem not_tdSpace (ha : A.active.Nonempty) : ¬TDSpace Y := by
  rintro h
  obtain ⟨d, hd⟩ := ha
  apply Space.not_isLocallyClosed_active (S := Empty) (T := Empty) hd
  have he (b : Bare A) : L.i ⁻¹' {L.i b} = {b} := by ext; exact L.emb.injective.eq_iff
  rw [← he]
  exact (h.isLocallyClosed_singleton _).preimage L.emb.continuous

theorem not_vanDouwenDSpace : ¬VanDouwenDSpace Y := by
  intro h
  let s : A.Index := (A.p, 0)
  let x : Bare A := row s (some (A.code s + 1))
  obtain ⟨y, hy, hc⟩ := h.closed_point (isClosed_closure (s := {L.i x}))
    (singleton_nonempty _).closure
  have hs := (specializes_iff_mem_closure.mpr hy).map L.cont
  rw [L.left] at hs
  obtain ⟨m, hm, _⟩ := above_row hs
  have he : y = L.i (L.r y) := (L.row_unique hm).trans (congrArg L.i hm.symm)
  apply Space.no_closed_specialization (Nat.lt_succ_self _) hs
  have hp : L.i ⁻¹' {y} = {L.r y} := by
    ext b
    exact ⟨fun hb ↦ L.emb.injective ((show L.i b = y from hb).trans he),
      fun hb ↦ (congrArg L.i (show b = L.r y from hb)).trans he.symm⟩
  rw [← hp]
  exact hc.preimage L.emb.continuous

theorem not_weaklyLocallyCompactSpace (ha : A.active.Nonempty) :
    ¬WeaklyLocallyCompactSpace Y := by
  intro h
  apply Space.not_weaklyLocallyCompactSpace (S := Empty) (T := Empty) ha
  constructor
  intro x
  obtain ⟨K, hk, hm⟩ := h.exists_compact_mem_nhds (L.i x)
  refine ⟨_, hk.image L.cont, Filter.mem_of_superset
    (L.emb.continuous.continuousAt.preimage_mem_nhds hm) ?_⟩
  exact fun b hb ↦ ⟨L.i b, hb, L.left b⟩

theorem not_coreCompactSpace (ha : A.active.Nonempty) : ¬CoreCompactSpace Y :=
  fun _ ↦ Space.not_coreCompactSpace ha
    (coreCompactSpace_of_retract L.i L.r L.emb.continuous L.cont L.left)

theorem not_kMenger (ha : A.active.Nonempty) :
    ¬CoverGames.Wins .compact .fin .sequence Y :=
  fun h ↦ Space.not_kMenger ha (h.of_retract L.emb.continuous L.cont L.left)

end TopologyByExample.CoreCube.SiteExtension
