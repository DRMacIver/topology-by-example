/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Flags
public import TopologyByExample.Theorems.ConeSquare.ArmFactor

/-!
# A finite order cone is a Hilbert cube factor

Adding a vertex attaches an interval over the subcone on the comparable
vertices. Both smaller cones are Hilbert cube factors by induction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

namespace flags

variable {α : Type*} [PartialOrder α] {s : Set α} {a : α}

section

variable [DecidableEq α]

private theorem delete_mem (x : flags (insert a s)) : update x.val a 0 ∈ flags s := by
  have hp (i : α) (hi : update x.val a 0 i ≠ 0) : i ≠ a ∧ x.val i ≠ 0 := by
    have hn : i ≠ a := fun h ↦ hi (h.symm ▸ update_self ..)
    exact ⟨hn, by rwa [update_of_ne hn] at hi⟩
  exact ⟨fun i hi ↦ (mem_insert_iff.mp (x.property.1 i (hp i hi).2)).resolve_left
    (hp i hi).1, fun i j hi hj ↦ x.property.2 i j (hp i hi).2 (hp j hj).2⟩

private def peel (x : flags (insert a s)) : Arm (link a s) := by
  refine ⟨(⟨update x.val a 0, delete_mem x⟩, x.val a), or_iff_not_imp_left.mpr ?_⟩
  intro ha i hi
  change update x.val a 0 i ≠ 0 at hi
  by_cases h : i = a
  · exact .inl h.ge
  rw [update_of_ne h] at hi
  exact x.property.2 a i ha hi

private theorem fill_mem (z : Arm (link a s)) :
    update z.val.1.val a z.val.2 ∈ flags (insert a s) := by
  let x := z.val.1
  let t := z.val.2
  have hp (i : α) (hi : update x.val a t i ≠ 0) :
      (i = a ∧ t ≠ 0) ∨ x.val i ≠ 0 := by
    by_cases he : i = a
    · exact .inl ⟨he, by rwa [he, update_self] at hi⟩
    · exact .inr (by rwa [update_of_ne he] at hi)
  refine ⟨fun i hi ↦ ?_, fun i j hi hj ↦ ?_⟩
  · rcases hp i hi with ⟨he, -⟩ | h
    · exact mem_insert_iff.mpr (.inl he)
    · exact mem_insert_of_mem _ (x.property.1 _ h)
  · rcases hp i hi with ⟨rfl, ht⟩ | h
    · rcases hp j hj with ⟨he, -⟩ | h'
      · exact .inr he.le
      · exact (z.property.resolve_left ht) j h'
    · rcases hp j hj with ⟨rfl, ht⟩ | h'
      · exact ((z.property.resolve_left ht) i h).symm
      · exact x.property.2 i j h h'

/-- The added coordinate parametrizes precisely the attached cylinder. -/
private def peelHomeomorph (ha : a ∉ s) : flags (insert a s) ≃ₜ Arm (link a s) where
  toFun := peel
  invFun z := ⟨update z.val.1.val a z.val.2, fill_mem z⟩
  left_inv x := by
    apply Subtype.ext
    change update (update x.val a 0) a (x.val a) = x.val
    rw [update_idem, update_eq_self]
  right_inv z := by
    refine Subtype.ext (Prod.ext (Subtype.ext ?_) (update_self ..))
    change update (update z.val.1.val a z.val.2) a 0 = z.val.1.val
    rw [update_idem]
    exact (congrArg (update z.val.1.val a) (off z.val.1 ha).symm).trans (update_eq_self ..)
  continuous_toFun := by
    unfold peel
    exact (((continuous_subtypeVal.update a continuous_const).subtype_mk _).prodMk
      ((continuous_apply a).comp continuous_subtypeVal)).subtype_mk _
  continuous_invFun :=
    (continuous_subtypeVal.fst.subtypeVal.update a continuous_subtypeVal.snd).subtype_mk _

end

/-- Every finite cubical order cone is a Hilbert cube factor. -/
theorem factor [Finite α] (s : Set α) : IsFactor (flags s) := by
  classical
  induction s using WellFoundedLT.induction with
  | ind s ih =>
    rcases s.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · exact isFactor_point _
    let t := s \ {a}
    have ht : t < s := sdiff_singleton_ssubset.mpr ha
    have he : insert a t = s := insert_sdiff_singleton.trans (insert_eq_of_mem ha)
    have hb : IsFactor (link a t) :=
      (ih _ (lt_of_le_of_lt inter_subset_left ht)).of_homeomorph (linkHomeomorph a t)
    rw [← he]
    exact (Arm.factor (link_closed a t) (ih t ht) hb).of_homeomorph
      (peelHomeomorph (fun h ↦ h.2 rfl))

end flags

/-- Taking the cubical cone on a finite partial order and multiplying by
the Hilbert cube gives the Hilbert cube. -/
theorem orderCone_factor (α : Type*) [PartialOrder α] [Finite α] : IsFactor (OrderCone α) :=
  flags.factor univ

end TopologyByExample.ConeSquare
