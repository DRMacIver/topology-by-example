/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofInduced

/-!
# A closed subspace reached by specialization

When each point specializes to a point of a closed subspace, a proper map
onto that subspace dominates the whole space by a continuous surjection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A continuous projection is proper if each point specializes to its section value. -/
theorem proper_of_specializing_section {p : Y → X} {s : X → Y} (hp : Continuous p)
    (hs : Continuous s) (he : RightInverse s p) (hd : ∀ y, y ⤳ s (p y)) : IsProperMap p := by
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr ⟨hp, ?_, ?_⟩
  · intro A ha
    have : p '' A = s ⁻¹' A := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩
        exact (hd y).mem_closed ha hy
      exact fun hx ↦ ⟨s x, hx, he x⟩
    rw [this]
    exact ha.preimage hs
  intro x
  refine isCompact_of_finite_subcover fun U ho hu ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu (a := s x) (he x))
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _, ?_⟩⟩
  exact (hd y).mem_open (ho i) ((show p y = x from hy).symm ▸ hi)

namespace LindelofProductAgreement

/-- A closed subspace has all four properties exactly when the containing space does,
if the latter is a continuous image of a proper preimage of the former. -/
theorem of_proper_image {e : X → Y} (he : IsClosedEmbedding e) {p : Z → X} {q : Z → Y}
    (hp : IsProperMap p) (hq : Continuous q) (hs : Surjective q) :
    LindelofProductAgreement Y X where
  alster := ⟨fun h ↦ h.preimage he.isProperMap, fun h ↦ (h.preimage hp).image hq hs⟩
  productive := ⟨fun h ↦ h.preimage he.isProperMap, fun h ↦ (h.preimage hp).image hq hs⟩
  powerful := ⟨fun h ↦ h.preimage he.isProperMap, fun h ↦ (h.preimage hp).image hq hs⟩
  square := ⟨fun h ↦ h.preimage he.isProperMap, fun h ↦ (h.preimage hp).image hq hs⟩

/-- A closed subspace to which every point specializes suffices. -/
theorem of_specialization {e : X → Y} (he : IsClosedEmbedding e)
    (hd : ∀ y, ∃ x, y ⤳ e x) : LindelofProductAgreement Y X := by
  let D := {z : X × Y | z.2 ⤳ e z.1}
  let s : X → D := fun x ↦ ⟨(x, e x), specializes_refl _⟩
  let p : D → X := fun z ↦ z.val.1
  have hp : IsProperMap p := by
    refine proper_of_specializing_section (continuous_fst.comp continuous_subtypeVal)
      (s := s) ((continuous_id.prodMk he.continuous).subtype_mk _) (fun _ ↦ rfl) ?_
    exact fun z ↦ (subtype_specializes_iff _ _).mpr ((specializes_refl _).prod z.property)
  refine of_proper_image he hp (q := fun z : D ↦ z.val.2)
    (continuous_snd.comp continuous_subtypeVal) ?_
  intro y
  obtain ⟨x, hx⟩ := hd y
  exact ⟨⟨(x, y), hx⟩, rfl⟩

end LindelofProductAgreement

end TopologyByExample
