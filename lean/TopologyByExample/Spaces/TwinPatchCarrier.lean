/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchScattered
public import TopologyByExample.Theorems.Subspaces.Separation
public import TopologyByExample.Theorems.Subspaces.Closed
public import TopologyByExample.Theorems.Subspaces.LocallyClosed

/-!
# Closed carriers of paired patch spaces

The whole system and the closures of certain countable samples
have the same cardinality. Work with either kind of closed carrier.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Filter Topology TopologicalSpace Cardinal

/-- A continuum-sized closed carrier in a space of paired Cantor patches. -/
structure Carrier where
  /-- The ambient patch system. -/
  system : System
  /-- The part retained as points. -/
  region : Set system.Space
  closed : IsClosed region
  size : #region = 𝔠

namespace Carrier

/-- The space with the relative topology. -/
abbrev Space (D : Carrier) := ↥D.region

/-- The full carrier of the given system. -/
def full (M : System) : Carrier :=
  ⟨M, Set.univ, isClosed_univ, mk_univ.trans M.cardinality⟩

variable (D : Carrier)

/-- Each carrier has the same cardinality as the Cantor set. -/
theorem cardinality : #D.Space = 𝔠 := D.size

theorem embedding : IsClosedEmbedding (Subtype.val : D.Space → D.system.Space) :=
  D.closed.isClosedEmbedding_subtypeVal

theorem uncountable : ¬D.region.Countable :=
  fun h ↦ aleph0_lt_continuum.not_ge (D.size.symm.trans_le h.le_aleph0)

theorem diagonal : IsGδ (Set.diagonal D.Space) :=
  Subspaces.gdeltaDiagonal D.embedding.isEmbedding D.system.diagonal

theorem locally_compact : LocallyCompactSpace D.Space := D.embedding.locallyCompactSpace

theorem compact_basis : PrespectralSpace D.Space := by
  have := D.system.compact_basis
  exact PrespectralSpace.of_isClosedEmbedding _ D.embedding

theorem clopen_basis : ZeroDimensionalSpace D.Space := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (D.embedding.isInducing.isTopologicalBasis D.system.cuts_basis)
  rintro _ ⟨_, ⟨⟨x, n⟩, rfl⟩, rfl⟩
  exact (show IsClopen (D.system.cut x n) from
    ⟨(D.system.cut_compact _ _).isClosed, D.system.open_cut _ _⟩).preimage continuous_subtypeVal

theorem compact_countable {K : Set D.Space} (h : IsCompact K) : K.Countable :=
  countable_of_injective_of_countable_image Subtype.val_injective.injOn
    (D.system.compact_countable (h.image continuous_subtypeVal))

theorem locally_countable : LocallyCountableSpace D.Space := by
  have := D.locally_compact
  constructor
  intro x
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds x
  exact ⟨K, hm, D.compact_countable hk⟩

theorem scattered : ScatteredSpace D.Space := by
  constructor
  intro S hs
  have hp : Preperfect (Subtype.val '' S) := by
    apply preperfect_iff_nhds.mpr
    rintro _ ⟨x, hx, rfl⟩ U hu
    obtain ⟨y, ⟨hy, hy'⟩, hn⟩ := preperfect_iff_nhds.mp hs x hx _
      (continuous_subtypeVal.continuousAt hu)
    exact ⟨_, ⟨hy, ⟨y, hy', rfl⟩⟩, fun e ↦ hn (Subtype.ext e)⟩
  exact image_eq_empty.mp (D.system.scattered.eq_empty_of_preperfect _ hp)

theorem not_lindelof : ¬LindelofSpace D.Space := by
  intro h
  obtain ⟨s, hs, ht⟩ := isLindelof_univ.elim_countable_subcover
    (fun i ↦ (Subtype.val : D.Space → D.system.Space) ⁻¹' D.system.sheet i)
    (fun i ↦ (D.system.open_sheet i).preimage continuous_subtypeVal)
    (fun x _ ↦ mem_iUnion.mpr ⟨x.val.val, D.system.sheet_mem _⟩)
  apply D.uncountable
  refine (hs.biUnion fun i _ ↦ D.system.sheet_countable i).mono ?_
  intro x hx
  obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp (ht (mem_univ (⟨x, hx⟩ : D.Space)))
  exact mem_iUnion₂.mpr ⟨i, hi, hh⟩

end Carrier

end TopologyByExample.TwinPatches
