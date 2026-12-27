/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Theorems.PolishSpacesExclusionsV3

/-!
# Compactifying a countable sum of compact spaces

The one-point compactification is metrizable when the summands
are metrizable. Each summand is closed in the compactification.
A family of continuous maps extends summand by summand, since
each compact subset of the target sum meets only finitely many
summands.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.CellLike

open Set Topology TopologicalSpace
open scoped _root_.OnePoint

namespace CompactSum

variable {X Y : ℕ → Type*} [∀ i, TopologicalSpace (X i)] [∀ i, TopologicalSpace (Y i)]

/-- The sum with one point at infinity. -/
abbrev Space (X : ℕ → Type*) := OnePoint (Σ i, X i)

/-- Inclusion of a summand. -/
def incl (i : ℕ) (x : X i) : Space X := (Sigma.mk i x : Σ j, X j)

theorem embedding (i : ℕ) : IsOpenEmbedding (incl (X := X) i) :=
  OnePoint.isOpenEmbedding_coe.comp IsOpenEmbedding.sigmaMk

scoped instance local_compact [∀ i, CompactSpace (X i)] :
    WeaklyLocallyCompactSpace (Σ i, X i) where
  exists_compact_mem_nhds := by
    rintro ⟨i, x⟩
    have h : IsOpenEmbedding (@Sigma.mk ℕ X i) := IsOpenEmbedding.sigmaMk
    exact ⟨_, isCompact_range h.continuous, h.isOpen_range.mem_nhds (mem_range_self x)⟩

theorem closed_embedding [∀ i, CompactSpace (X i)] [∀ i, T2Space (X i)] (i : ℕ) :
    IsClosedEmbedding (incl (X := X) i) :=
  (embedding i).continuous.isClosedEmbedding (embedding i).injective

theorem metrizable [∀ i, CompactSpace (X i)] [∀ i, MetrizableSpace (X i)] :
    MetrizableSpace (Space X) := by
  have : SecondCountableTopology (Space X) :=
    PolishSpaces.secondCountableTopology_onePoint_of_locallyCompact
  exact metrizableSpace_of_t3_secondCountable _

variable (f : ∀ i, X i → Y i)

/-- Extend a family of maps by sending infinity to infinity. -/
def join : Space X → Space Y := OnePoint.map (Sigma.map id f)

theorem continuous_join [∀ i, CompactSpace (X i)] [∀ i, T2Space (X i)]
    [∀ i, T2Space (Y i)] (hf : ∀ i, Continuous (f i)) : Continuous (join f) := by
  refine OnePoint.continuous_map (continuous_sigma_map.mpr hf) ?_
  rw [Filter.coclosedCompact_eq_cocompact, Filter.coclosedCompact_eq_cocompact]
  intro U hU
  obtain ⟨K, hk, he⟩ := Filter.mem_cocompact.mp hU
  obtain ⟨s, t, hs, _, rfl⟩ := IsCompact.sigma_exists_finite_sigma_eq _ hk
  refine Filter.mem_cocompact.mpr ⟨s.sigma (fun i ↦ (univ : Set (X i))),
    Set.isCompact_sigma hs (fun _ _ ↦ isCompact_univ), ?_⟩
  rintro ⟨i, x⟩ hx
  exact he (fun h ↦ hx ⟨h.1, trivial⟩)

end CompactSum

end TopologyByExample.CellLike
