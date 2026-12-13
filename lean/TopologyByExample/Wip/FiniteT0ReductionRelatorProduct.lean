/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Presentation
public import TopologyByExample.Crosswalk.AssertDecl

/-!
# Products of relators preserve the presented group

Replacing one relator by its product with an element of the normal closure of the other
relators preserves the normal closure of the entire set. In particular, the group is unchanged
by the reducer's relator products. Preservation of the homotopy type of the presentation
complex requires an additional argument about the attaching map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

variable {G : Type*} [Group G]

/-- Multiplying a relator by a consequence of the remaining relators keeps the normal closure. -/
theorem normalClosure_insert_relator_mul {rels : Set G} {r m : G}
    (hm : m ∈ Subgroup.normalClosure rels) :
    Subgroup.normalClosure (insert (r * m) rels) = Subgroup.normalClosure (insert r rels) := by
  apply le_antisymm
  · apply Subgroup.normalClosure_le_normal
    intro x hx
    rcases Set.mem_insert_iff.mp hx with he | hx
    · rw [he]
      exact (Subgroup.normalClosure (insert r rels)).mul_mem
        (Subgroup.subset_normalClosure (Set.mem_insert _ _))
        (Subgroup.normalClosure_mono (Set.subset_insert r rels) hm)
    · exact Subgroup.subset_normalClosure (Set.mem_insert_of_mem _ hx)
  · apply Subgroup.normalClosure_le_normal
    intro x hx
    rcases Set.mem_insert_iff.mp hx with he | hx
    · rw [he]
      have h := (Subgroup.normalClosure (insert (r * m) rels)).mul_mem
        (Subgroup.subset_normalClosure (Set.mem_insert _ _))
        ((Subgroup.normalClosure _).inv_mem
          (Subgroup.normalClosure_mono (Set.subset_insert (r * m) rels) hm))
      simpa using h
    · exact Subgroup.subset_normalClosure (Set.mem_insert_of_mem _ hx)

/-- A relator can be multiplied by a conjugate of another relator or its inverse. -/
theorem normalClosure_insert_relator_mul_conj {rels : Set G} {r s : G} (hs : s ∈ rels)
    (g : G) (inverse : Bool) :
    Subgroup.normalClosure (insert (r * (g * (if inverse then s⁻¹ else s) * g⁻¹)) rels) =
      Subgroup.normalClosure (insert r rels) := by
  apply normalClosure_insert_relator_mul
  have h : s ∈ Subgroup.normalClosure rels := Subgroup.subset_normalClosure hs
  apply (inferInstance : (Subgroup.normalClosure rels).Normal).conj_mem _ _ g
  cases inverse <;> simp [h, (Subgroup.normalClosure rels).inv_mem h]

assert_standard_axioms normalClosure_insert_relator_mul_conj

end TopologyByExample.FinitePoset
