/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneRetractions
public import TopologyByExample.Theorems.EmbeddingHeredity

/-!
# Restricting a retraction to an invariant subset

If a retraction onto a subspace preserves a subset, it induces a retraction
of that subset onto its trace on the subspace. In particular contractible
invariant neighbourhoods cut out contractible subspace neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {K U : Set X} {r : X → X}

/-- Restriction of a retraction to a subset that is mapped to itself. -/
theorem exists_retraction_of_mapsTo (hc : Continuous r) (hm : ∀ x, r x ∈ K)
    (hf : ∀ x ∈ K, r x = x) (hu : MapsTo r U U) :
    ∃ i : C((Subtype.val : K → X) ⁻¹' U, U),
      ∃ p : C(U, (Subtype.val : K → X) ⁻¹' U), ∀ x, p (i x) = x := by
  let i : C((Subtype.val : K → X) ⁻¹' U, U) :=
    ⟨fun x ↦ ⟨x.val.val, x.property⟩,
      (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _⟩
  let p : C(U, (Subtype.val : K → X) ⁻¹' U) :=
    ⟨fun y ↦ ⟨⟨r y, hm y⟩, hu y.property⟩,
      ((hc.comp continuous_subtypeVal).subtype_mk (fun y : U ↦ hm y)).subtype_mk _⟩
  exact ⟨i, p, fun x ↦ Subtype.ext (Subtype.ext (hf _ x.val.property))⟩

namespace IsMonotoneRetraction

/-- The continuous left inverse of the subtype inclusion. -/
theorem exists_continuousMap (hr : IsMonotoneRetraction r K) :
    ∃ p : C(X, K), ∀ x : K, p x = x :=
  ⟨⟨fun y ↦ ⟨r y, hr.mem y⟩, hr.continuous.subtype_mk _⟩,
    fun x ↦ Subtype.ext (hr.fix _ x.property)⟩

/-- A monotone retract of a contractible space is contractible. -/
theorem contractibleSpace [ContractibleSpace X] (hr : IsMonotoneRetraction r K) :
    ContractibleSpace K := by
  obtain ⟨p, hp⟩ := hr.exists_continuousMap
  exact contractibleSpace_of_retract (ContinuousMap.subtypeVal K) p hp

/-- A contractible invariant subset has a contractible trace on the retract. -/
theorem contractibleSpace_of_mapsTo [ContractibleSpace U] (hr : IsMonotoneRetraction r K)
    (hu : MapsTo r U U) : ContractibleSpace ↥((Subtype.val : K → X) ⁻¹' U) := by
  obtain ⟨i, p, h⟩ := exists_retraction_of_mapsTo hr.continuous hr.mem hr.fix hu
  exact contractibleSpace_of_retract i p h

end IsMonotoneRetraction

end TopologyByExample
