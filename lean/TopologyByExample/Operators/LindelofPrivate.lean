/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofInduced
public import TopologyByExample.Theorems.PrivateExtension

/-!
# Properness of the two-leaf projection

The image of a closed set can be read off on the original copy of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

/-- The projection of the private extension is proper even without separation assumptions. -/
theorem proper_proj : IsProperMap (proj : PrivateExtension X → X) := by
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr ⟨continuous_proj, ?_, ?_⟩
  · intro S hS
    have he : proj '' S = base ⁻¹' S := by
      ext x
      constructor
      · rintro ⟨(_ | ⟨z, i⟩), hz, rfl⟩
        · exact hz
        · exact by_contra fun h ↦ hS.isOpen_compl.2 z h i hz
      exact fun hx ↦ ⟨base x, hx, rfl⟩
    rw [he]
    exact hS.preimage embedding.continuous
  intro x
  refine Set.Finite.isCompact (((finite_range (leaf x)).insert (base x)).subset ?_)
  rintro (z | ⟨z, i⟩) (h : z = x) <;> subst z
  · exact mem_insert _ _
  · exact mem_insert_of_mem _ (mem_range_self i)

/-- A private pair of leaves over each point preserves and reflects the four conditions. -/
theorem productAgreement : LindelofProductAgreement (PrivateExtension X) X :=
  LindelofProductAgreement.of_proper proper_proj fun x ↦ ⟨base x, rfl⟩

end TopologyByExample.PrivateExtension
