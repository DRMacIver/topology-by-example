/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailJumps
public import TopologyByExample.Cardinals.Inequalities

/-!
# Cardinality, density, network weight and spread

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

theorem size (I : Type) [LinearOrder I] [Infinite I] : #(Space I) = #I := by
  have hs : #(Row (tails I)) ≤ #(tails I) :=
    mk_le_of_injective (f := fun x ↦ (⟨x.val, x.mem⟩ : tails I))
      (fun _ _ h ↦ Row.ext (congrArg Subtype.val h))
  exact le_antisymm (span_card.trans (max_le (aleph0_le_mk I) (hs.trans mk_range_le)))
    (mk_le_of_injective point_injective)

theorem density_eq (I : Type) [LinearOrder I] [WellFoundedLT I] [Infinite I] :
    density (Space I) = #I := by
  refine le_antisymm ((density_le_networkWeight _).trans ((networkWeight_le_card _).trans
    (max_le (aleph0_le_mk I) (size I).le))) ?_
  obtain ⟨D, hd, hs⟩ := exists_dense_mk_le_density (Space I)
  have ht : Set.univ ⊆ ⋃ x : D, jumps x.val.val := by
    intro i _
    obtain ⟨x, hx, he⟩ := mem_closure_iff.mp (hd (single i)) _ (open_jump i) (single_jump i)
    exact mem_iUnion.mpr ⟨⟨x, he⟩, hx⟩
  rw [← active_card I, ← mk_univ (α := active I)]
  have hk := aleph0_le_density (Space I)
  exact (mk_le_mk_of_subset ht).trans ((mk_iUnion_le _).trans
    (mul_le_of_le hk hs (ciSup_le' fun x ↦ (finite_jumps x.val).countable.le_aleph0.trans hk)))

theorem network (I : Type) [LinearOrder I] [WellFoundedLT I] [Infinite I] :
    networkWeight (Space I) = #I :=
  le_antisymm ((networkWeight_le_card _).trans (max_le (aleph0_le_mk I) (size I).le))
    ((density_eq I).symm.trans_le (density_le_networkWeight _))

theorem discrete_singles (I : Type) [LinearOrder I] [WellFoundedLT I] :
    IsDiscrete (range (single (I := I))) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, rfl⟩
  refine ⟨_, (test_clopen (addr i)).isOpen, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨rfl, mem_range_self _⟩)⟩
  rintro _ ⟨hx, j, rfl⟩
  exact congrArg single (addr_injective (show addr i = addr j from hx)).symm

theorem spread_eq (I : Type) [LinearOrder I] [WellFoundedLT I] [Infinite I] :
    spread (Space I) = #I := by
  refine le_antisymm (max_le (aleph0_le_mk I)
    (csSup_le ⟨0, ∅, inferInstance, by simp⟩ ?_)) ?_
  · rintro _ ⟨D, _, rfl⟩
    exact (mk_set_le _).trans_eq (size I)
  have hb : BddAbove {κ : Cardinal | ∃ D : Set (Space I), DiscreteTopology D ∧ #D = κ} :=
    ⟨#(Space I), by rintro _ ⟨E, _, rfl⟩; exact mk_set_le _⟩
  have hi : Function.Injective (single (I := I)) := fun _ _ h ↦
    addr_injective (singleton_injective (congrArg Row.val h))
  exact (le_csSup hb ⟨_, isDiscrete_iff_discreteTopology.mp (discrete_singles I),
    (mk_range_eq _ hi).trans (active_card I)⟩).trans (le_max_right _ _)

end TopologyByExample.OrdinalTail
