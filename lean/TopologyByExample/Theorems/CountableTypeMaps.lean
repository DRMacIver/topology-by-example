/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import Mathlib.Topology.Inseparable
import Mathlib.Tactic.TypeStar

/-!
# Compact witnesses in sums and under inducing surjections

Continuous open maps push compact witnesses forward. Proper maps pull them
back. This includes closed embeddings and the map to the Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CountableTypeSpace

/-- A surjection inducing the topology on its source is both open and proper. -/
theorem open_proper {f : X → Y} (hi : IsInducing f) (hs : Function.Surjective f) :
    IsOpenMap f ∧ IsProperMap f := by
  refine ⟨hi.isOpenMap (hs.range_eq.symm ▸ isOpen_univ), ?_⟩
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨hi.continuous, hi.isClosedMap (hs.range_eq.symm ▸ isClosed_univ), fun y ↦ ?_⟩
  rw [hi.isCompact_iff, image_preimage_eq _ hs]
  exact isCompact_singleton

/-- Countable type survives replacing each point by a nonempty indiscrete fibre. -/
theorem induced_iff {f : X → Y} (hi : IsInducing f) (hs : Function.Surjective f) :
    CountableTypeSpace X ↔ CountableTypeSpace Y := by
  obtain ⟨ho, hp⟩ := open_proper hi hs
  exact ⟨fun h ↦ h.image hi.continuous ho fun K hk ↦
    ⟨_, hp.isCompact_preimage hk, (image_preimage_eq K hs).symm.subset⟩, fun h ↦ h.preimage hp⟩

/-- The sum has countable type if and only if both summands do. -/
theorem sum_iff : CountableTypeSpace (X ⊕ Y) ↔ CountableTypeSpace X ∧ CountableTypeSpace Y := by
  refine ⟨fun h ↦ ⟨h.preimage IsClosedEmbedding.inl.isProperMap,
    h.preimage IsClosedEmbedding.inr.isProperMap⟩, ?_⟩
  rintro ⟨hx, hy⟩ K hk
  obtain ⟨L, hs, hl, hb⟩ := hx _ (IsClosedEmbedding.inl.isProperMap.isCompact_preimage hk)
  obtain ⟨M, ht, hm, hc⟩ := hy _ (IsClosedEmbedding.inr.isProperMap.isCompact_preimage hk)
  refine ⟨_, ?_, (hl.image continuous_inl).union (hm.image continuous_inr), ?_⟩
  · rintro (x | y) h
    · exact .inl ⟨x, hs h, rfl⟩
    exact .inr ⟨y, ht h, rfl⟩
  rw [nhdsSet_union, ← isOpenMap_inl.map_nhdsSet_eq continuous_inl,
    ← isOpenMap_inr.map_nhdsSet_eq continuous_inr]
  infer_instance

end CountableTypeSpace

namespace HasCompactSetOfCountableCharacter

/-- Surjections inducing the topology preserve and reflect the existence property. -/
theorem induced_iff {f : X → Y} (hi : IsInducing f) (hs : Function.Surjective f) :
    HasCompactSetOfCountableCharacter X ↔ HasCompactSetOfCountableCharacter Y := by
  obtain ⟨ho, hp⟩ := CountableTypeSpace.open_proper hi hs
  exact ⟨fun h ↦ h.image hi.continuous ho, fun h ↦ h.preimage hp hs⟩

/-- A compact witness in the sum meets some clopen summand. -/
theorem sum_iff : HasCompactSetOfCountableCharacter (X ⊕ Y) ↔
    HasCompactSetOfCountableCharacter X ∨ HasCompactSetOfCountableCharacter Y := by
  refine ⟨?_, fun h ↦ h.elim (fun hx ↦ hx.image continuous_inl isOpenMap_inl)
    (fun hy ↦ hy.image continuous_inr isOpenMap_inr)⟩
  rintro ⟨K, ⟨x | y, h⟩, hk, hb⟩
  · refine .inl ⟨_, ⟨x, h⟩, IsClosedEmbedding.inl.isProperMap.isCompact_preimage hk, ?_⟩
    rw [← IsClosedEmbedding.inl.isClosedMap.comap_nhdsSet_eq continuous_inl]
    infer_instance
  · refine .inr ⟨_, ⟨y, h⟩, IsClosedEmbedding.inr.isProperMap.isCompact_preimage hk, ?_⟩
    rw [← IsClosedEmbedding.inr.isClosedMap.comap_nhdsSet_eq continuous_inr]
    infer_instance

end HasCompactSetOfCountableCharacter

namespace KolmogorovQuotient

/-- Countable type is invariant under the Kolmogorov quotient. -/
theorem countableType_iff : CountableTypeSpace (SeparationQuotient X) ↔ CountableTypeSpace X :=
  (CountableTypeSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- Compact witnesses of countable character are invariant under the Kolmogorov quotient. -/
theorem compactCountableCharacter_iff :
    HasCompactSetOfCountableCharacter (SeparationQuotient X) ↔
      HasCompactSetOfCountableCharacter X :=
  (HasCompactSetOfCountableCharacter.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

end KolmogorovQuotient
end TopologyByExample
