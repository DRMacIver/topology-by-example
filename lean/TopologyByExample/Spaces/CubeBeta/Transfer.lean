/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Alpha
public import TopologyByExample.Spaces.CubeBeta.Beta
public import TopologyByExample.Spaces.CubeBeta.Size
public import TopologyByExample.Spaces.CubeBeta.Connected
public import TopologyByExample.Spaces.CubeBeta.Symmetry
public import TopologyByExample.Theorems.ClassGroup
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.OpenExtensionRegular
public import TopologyByExample.Theorems.PiCharacterTransfers
public import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Cardinals.Operators
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.OpenExtensionAlpha
public import TopologyByExample.Theorems.AlphaFiniteFactor
public import TopologyByExample.Operators.QuotientTests

/-!
# Transferring properties through an open extension with a finite factor

The labelled space has no focal point. After adjoining the new closed
point and multiplying by a finite marker, semiregularity remains available.
The marker need not have a separation axiom. For the compact-open group
property we require the marker's classes to have distinct sizes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

open Space Cardinals

variable {K L : Type} [TopologicalSpace K] (D : Diagram K L)
  {M : Type} [TopologicalSpace M]

theorem not_focal [Nonempty L] : ¬HasFocalPoint (Space D) := by
  intro h
  obtain ⟨z, hz⟩ := h.out
  obtain ⟨l⟩ := ‹Nonempty L›
  have blocks_all (m) : z ∉ wing D {m} := by
    intro he
    exact leaf_mem.mp ((hz (leaf m)).mem_open (open_wing _ _) he) (Finset.mem_singleton_self _)
  have ht := (hz tip).mem_open (open_basic z ∅) (basic_empty _)
  cases z with
  | hub | leaf _ | joint _ => simp [basic, fork] at ht
  | tip => exact blocks_all l (tip_mem _ _)
  | core x =>
    obtain ⟨m, hm⟩ := D.complements l
    by_cases hc : x ∈ D.test l
    · exact blocks_all m (core_one.mpr (by rw [hm]; exact not_not.mpr hc))
    exact blocks_all l (core_one.mpr hc)

theorem marked_semi [Infinite L] (hm : SemiregularSpace M) :
    SemiregularSpace (OpenExtension (Space D) × M) :=
  by
    have := OpenExtension.semiregularSpace_iff.mpr ⟨inferInstance, not_focal D⟩
    exact inferInstance

theorem marked_pseudo [Nonempty L] [CompactSpace K] [Nonempty M]
    (h : RadialMore.Pseudo (OpenExtension (Space D) × M)) : RadialMore.Pseudo K :=
  pseudo_core D (OpenExtension.pseudo_iff.mp (QuotientTests.pseudo_factors h).1)

variable [Finite M]

theorem marked_alpha [Nonempty L] [CompactSpace K] [Nonempty M] :
    Alpha.Space .four (OpenExtension (Space D) × M) ↔ Alpha.Space .four K := by
  rw [← alpha_four_iff D, ← Alpha.openExtension_iff (X := Space D)]
  obtain ⟨m⟩ := ‹Nonempty M›
  exact ⟨fun _ ↦ Alpha.of_embedding (isEmbedding_prodMkLeft m), Alpha.four_prod_finite⟩

theorem marked_group [Infinite L] [ConnectedSpace M] (hm : ClassSize.Distinct M) :
    CompactOpenHomeoGroup (OpenExtension (Space D) × M) := by
  have := HomeoGroups.openExtension_compactOpenHomeoGroup_iff.mpr (compact_open D)
  exact ClassSize.compactOpen_prod hm

theorem marked_orbits (h : Few D) : FinitelyManyOrbitsSpace (OpenExtension (Space D) × M) := by
  have := HomeoGroups.openExtension_finitelyManyOrbits_iff.mpr (finite_orbits h)
  have : FinitelyManyOrbitsSpace M := ⟨inferInstance⟩
  exact HomeoGroups.prod_finitelyManyOrbits

theorem marked_pi : CountablePiCharacter (OpenExtension (Space D) × M) :=
  CountablePiCharacter.prod (CountablePiCharacter.openExtension.mpr inferInstance)
    CountablePiCharacter.of_first

omit [TopologicalSpace M] in
theorem marked_card (h : #L ≤ 𝔠) : #(OpenExtension (Space D) × M) ≤ 2 ^ 𝔠 :=
  cardinalityAtMostTwoToContinuum_prod
    (GapTransfers.cardinalityAtMostTwoToContinuum_openExtension_iff.mpr (card_le D h))
    (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

theorem marked_density (h : #L ≤ 𝔠) : density (OpenExtension (Space D) × M) ≤ 𝔠 :=
  (density_prod_le _ _).trans <| max_le (SmallDensity.openExtension.mpr (density_le D h))
    (density_eq_aleph0_iff.mpr inferInstance |>.trans_le aleph0_le_continuum)

end TopologyByExample.CubeBeta
