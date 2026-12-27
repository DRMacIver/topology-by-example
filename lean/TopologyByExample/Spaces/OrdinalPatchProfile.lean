/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchBase
public import Mathlib.Topology.Spectral.Prespectral

/-!
# Separation and boundedness of ordinal patches

A compact subset is bounded. All standard patches are countable, and
there is always another one disjoint from a given countable family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.System

open Set Filter Topology TopologicalSpace Cardinal

variable (M : System)

instance : PrespectralSpace M.Space :=
  PrespectralSpace.of_isTopologicalBasis' M.basis M.piece_compact

instance : ZeroDimensionalSpace M.Space := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_ M.basis
  rintro _ ⟨p, rfl⟩
  exact ⟨(M.piece_compact p).isClosed, M.piece_open p⟩

theorem scattered : ScatteredSpace M.Space := by
  have := OmegaOne.scatteredSpace
  exact ScatteredSpace.of_injective M.point.symm.injective continuous_val

theorem cardinality : #M.Space = ℵ₁ :=
  (mk_congr M.point.symm).trans OrdinalCardinalities.omegaOne

instance : Uncountable M.Space := M.point.injective.uncountable

theorem noncompact : ¬CompactSpace M.Space := by
  intro h
  exact OmegaOne.not_compactSpace
    (M.point.symm.surjective.compactSpace (show Continuous M.point.symm from continuous_val))

theorem not_separable : ¬SeparableSpace M.Space := by
  intro h
  exact OmegaOne.not_separableSpace
    (M.point.symm.surjective.denseRange.separableSpace
      (show Continuous M.point.symm from continuous_val))

theorem compact_countable {K : Set M.Space} (hk : IsCompact K) : K.Countable := by
  obtain ⟨a, ha⟩ := (hk.image continuous_val).bddAbove
  exact ((OmegaOne.countable_Iic a).preimage M.point.symm.injective).mono fun y hy ↦
    ha (mem_image_of_mem _ hy)

theorem fresh {F : Set (Set M.Space)} (h : F ⊆ M.base) (hf : F.Countable) :
    ∃ B ∈ M.base, B.Nonempty ∧ Disjoint B (⋃₀ F) := by
  have hc : (⋃₀ F).Countable := hf.sUnion fun U hu ↦ by
    obtain ⟨p, rfl⟩ := h hu
    exact M.compact_countable (M.piece_compact p)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image Space.val)
  obtain ⟨a, hba⟩ := exists_gt b
  refine ⟨_, mem_range_self (a, b), ⟨_, M.piece_mem a b⟩, disjoint_left.mpr ?_⟩
  rintro _ ⟨x, hx, rfl⟩ hy
  have hxb : x ≤ b := hb (mem_image_of_mem _ hy)
  exact hxb.not_gt (show b < x by simpa [cut, hba] using hx.2)

end TopologyByExample.OrdinalPatches.System
