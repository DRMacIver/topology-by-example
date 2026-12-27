/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MappingCylinder

/-!
# Comparing quotient presentations

Quotients with the same equivalence classes have a canonical
homeomorphism commuting with the quotient maps. For mapping
cylinders over the same label space this reduces to comparing
the identifications at height zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample

variable {X Y K : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace K]

/-- Identify two quotients whenever exactly the same pairs agree. -/
theorem exists_homeomorph_of_same_fibres {q : K → X} {r : K → Y}
    (hq : IsQuotientMap q) (hr : IsQuotientMap r)
    (h : ∀ a b, q a = q b ↔ r a = r b) :
    ∃ e : X ≃ₜ Y, ∀ a, e (q a) = r a := by
  let f := r ∘ surjInv hq.surjective
  have hf (a : K) : f (q a) = r a := (h _ _).mp (surjInv_eq hq.surjective _)
  let g := q ∘ surjInv hr.surjective
  have hg (a : K) : g (r a) = q a := (h _ _).mpr (surjInv_eq hr.surjective _)
  refine ⟨⟨⟨f, g, ?_, ?_⟩, ?_, ?_⟩, hf⟩
  · intro x
    obtain ⟨a, rfl⟩ := hq.surjective x
    rw [hf, hg]
  · intro y
    obtain ⟨a, rfl⟩ := hr.surjective y
    rw [hg, hf]
  · exact hq.continuous_iff.mpr (hr.continuous.congr fun a ↦ (hf a).symm)
  · exact hr.continuous_iff.mpr (hq.continuous.congr fun a ↦ (hg a).symm)

namespace IsMappingCylinder

/-- The equivalence classes are specified by the base map. -/
theorem eq_iff {q : I × K → X} (hq : IsMappingCylinder q) (a b : I × K) :
    q a = q b ↔ a = b ∨ a.1 = 0 ∧ b.1 = 0 ∧ q (0, a.2) = q (0, b.2) := by
  have h (p : I × K) (hp : p.1 = 0) : q (0, p.2) = q p := by rw [← hp]
  constructor
  · intro he
    by_cases ha : a.1 = 0
    · by_cases hb : b.1 = 0
      · exact Or.inr ⟨ha, hb, by rwa [h a ha, h b hb]⟩
      exact Or.inl (hq.unique b a hb he.symm).symm
    exact Or.inl (hq.unique a b ha he)
  · rintro (rfl | ⟨ha, hb, he⟩)
    · rfl
    · rwa [h a ha, h b hb] at he

/-- Matching identifications on the base give a homeomorphism
which respects every height and label. -/
theorem exists_homeomorph {q : I × K → X} {r : I × K → Y}
    (hq : IsMappingCylinder q) (hr : IsMappingCylinder r)
    (h : ∀ a b, q (0, a) = q (0, b) ↔ r (0, a) = r (0, b)) :
    ∃ e : X ≃ₜ Y, ∀ a, e (q a) = r a :=
  exists_homeomorph_of_same_fibres hq.quotient hr.quotient fun a b ↦ by
    rw [hq.eq_iff, hr.eq_iff, h]

end IsMappingCylinder

end TopologyByExample
