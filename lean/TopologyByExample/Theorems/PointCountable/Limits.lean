/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointCountable.Operations

/-!
# Limits of chains closed under the two operations

A union of an increasing family of finite sets is countable whatever the
cofinality of the indexing order. This supplies the outside-row condition
even when full closure under countable inputs fails at the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PointCountable

open Set
open Cardinal CantorColouring

variable {X L : Type} {R : X → Set X} [LinearOrder L]

theorem chain_countable (A : L → Set X) (hm : Monotone A) (hf : ∀ i, (A i).Finite) :
    (⋃ i, A i).Countable := by
  have hc : (range A).Countable := by
    refine (mapsTo_univ Set.ncard _).countable_of_injOn ?_ Set.countable_univ
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    rcases le_total i j with h | h
    · exact eq_of_subset_of_ncard_le (hm h) he.ge (hf _)
    · exact (eq_of_subset_of_ncard_le (hm h) he.le (hf _)).symm
  rw [← sUnion_range]
  exact hc.sUnion (by rintro _ ⟨i, rfl⟩; exact (hf i).countable)

theorem cut_before (P : L → Set X) (hm : Monotone P) (hs : ∀ i, Closed R (P i)) (i : L) :
    Cut R (⋃ j < i, P j) := by
  constructor
  · intro x hx
    let A (j : Iio i) := R x ∩ P j.val
    have ha : Monotone A := fun _ _ h ↦ inter_subset_inter_right _ (hm h)
    have hf (j : Iio i) : (A j).Finite :=
      (hs _).outside (fun h ↦ hx (mem_iUnion₂.mpr ⟨_, j.property, h⟩))
    refine (chain_countable A ha hf).mono ?_
    rintro b ⟨hxb, hb⟩
    obtain ⟨j, hj, hjb⟩ := mem_iUnion₂.mp hb
    exact mem_iUnion.mpr ⟨⟨j, hj⟩, hxb, hjb⟩
  intro x hx y hy hne b hb
  obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp hx
  obtain ⟨k, hk, hky⟩ := mem_iUnion₂.mp hy
  exact mem_iUnion₂.mpr ⟨max j k, max_lt hj hk,
    (hs _).inside (hm (le_max_left j k) hjx) (hm (le_max_right j k) hky) hne hb⟩

/-- This step handles all uncountable cardinals closed under smaller
countable powers. -/
theorem regular_step (hr : AlmostDisjointRows R) (hx : ℵ₀ ≤ #X)
    (hb : Below #X) (ih : ∀ S : Set X, #S < #X → Trimmable R S) :
    Trimmable R Set.univ := by
  have : Infinite X := infinite_iff.mpr hx
  obtain ⟨e⟩ : Nonempty (Idx #X ≃ X) := Cardinal.eq.mp (mk_idx _)
  let P (i : Idx #X) := span R (e '' Iic i)
  have hm : Monotone P := fun _ _ h ↦ span_mono R (image_mono (Iic_subset_Iic.mpr h))
  refine PointCountable.of_chain P ?_ (cut_before P hm (fun _ ↦ closed_span R _)) ?_
  · intro x
    exact ⟨e.symm x, subset_span R _ ⟨e.symm x, self_mem_Iic, e.apply_symm_apply x⟩⟩
  intro i
  have hi := mk_Iic_lt i (by rw [mk_idx]; exact (Ordinal.type_toType _).symm)
    (hx.trans_eq (mk_idx _).symm)
  obtain ⟨μ, hμ, hl, he, hd⟩ := hb _ (hi.trans_eq (mk_idx _))
  exact ih _ ((mk_span hr hl he (mk_image_le.trans hd)).trans_lt hμ)

end TopologyByExample.PointCountable
