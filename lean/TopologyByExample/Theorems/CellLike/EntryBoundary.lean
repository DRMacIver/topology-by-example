/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Entries

/-!
# The leading boundary in the product basis

Multiply the boundary of the fibre word by the chosen representative of
the base coefficient. Changing from the cup of two base representatives
to the chosen representative of their product costs one step of
filtration in the primitive.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I J K : Type*} [LinearOrder K] {V : Family X I}

namespace Transgressive

variable (T : Transgressive C K) (U : Family B J) (L : Lifts C V)

theorem replace_base (z : Row J K I) (k : K) :
    EqF f ((T.extended U).deg z.1 + T.base.deg k) ((T.extended U).deg z.1 + T.base.deg k - 1)
      (cup (pull f ((T.extended U).val z.1).val)
        (cup (pull f (T.a k)) (word T.b (L.b z.2.2) (z.2.1.erase k))))
      (T.entry U L (z.move k)) := by
  have hu := Normal.from_class ((T.extended U).pure z.1)
  have ha : Normal (T.base.deg k) (T.a k) := T.norm_a k
  have hv := Normal.from_class ((T.extended U).pure (z.move k).1)
  rw [T.move_wt] at hv
  have hd : d (cup ((T.extended U).val z.1).val (T.a k)) = 0 :=
    cycle_cup (H.d_val _) (T.cycle_a k)
  have hc : cl (cup ((T.extended U).val z.1).val (T.a k)) =
      cl ((T.extended U).val (z.move k).1).val := by
    rw [H.cl_val_eq, T.move_val, ← H.cl_mul (H.d_val _) (T.cycle_a k), H.cl_val_eq]
  have hw := ((T.lifts L).normal (z.move k).2).pure
  change Pure _ (word T.b (L.b z.2.2) (z.2.1.erase k)) at hw
  rw [← (hu.pure.pull f).cup_assoc (ha.pure.pull f) hw, cup_pull]
  have he := EqF.elementary (hu.cup ha) hv hd ((T.extended U).val (z.move k).1).d_val hc
    ((T.lifts L).weight (z.move k).2)
  exact he

theorem entry_boundary (hL : L.Closed) (z : Row J K I) {q : ℕ}
    (hs : ∀ k ∈ z.2.1, q ≤ T.base.deg k) :
    EqF f ((T.extended U).deg z.1 + q) ((T.extended U).deg z.1 + q - 1)
      (d (T.entry U L z)) (∑ k ∈ z.2.1 with T.base.deg k = q, T.entry U L (z.move k)) := by
  have hd : W f ((T.extended U).deg z.1 + 1)
      (d (pull f ((T.extended U).val z.1).val)) := by
    rw [d_pull, H.d_val, map_zero]
    exact W.zero _ _
  have hw := weight_pull f ((T.extended U).pure z.1) (H.normal _)
  have he := (T.word_boundary L hL z.2.2 hs).cup_left hw hd (by omega)
  rw [map_sum] at he
  rw [T.d_entry]
  refine (he.weaken le_rfl (Nat.sub_le _ 1)).trans (EqF.sum fun k hk ↦ ?_)
  rw [← (mem_filter.mp hk).2]
  exact T.replace_base U L z k

theorem entry_leading (hT : Monotone T.deg) (hL : L.Closed) {z : Row J K I}
    {k : K} (hz : Row.Select z k) :
    ∃ s, Lifts.At (T.extended U) (T.attached V)
      ((T.extended U).deg (z.move k).1) ((T.attached V).deg (z.move k).2) s ∧
      (∀ w ∈ s, Row.Source w) ∧
      EqF f ((T.extended U).deg (z.move k).1) ((T.extended U).deg (z.move k).1 - 1)
        (d (T.entry U L z)) (T.entry U L (z.move k) + ∑ w ∈ s, T.entry U L w) := by
  let t := z.2.1.filter fun j ↦ T.base.deg j = T.base.deg k
  have hk : k ∈ t := mem_filter.mpr ⟨hz.1, rfl⟩
  let e : K ↪ Row J K I := ⟨z.move, z.move_injective⟩
  refine ⟨(t.erase k).map e, ?_, ?_, ?_⟩
  · intro w hw
    obtain ⟨j, hj, rfl⟩ := mem_map.mp hw
    obtain ⟨hj, he⟩ := mem_filter.mp (mem_of_mem_erase hj)
    exact T.move_same U V hj hz.1 he
  · intro w hw
    obtain ⟨j, hj, rfl⟩ := mem_map.mp hw
    exact hz.other (mem_filter.mp (mem_of_mem_erase hj)).1 (mem_erase.mp hj).1.symm
  · rw [T.move_wt, sum_map]
    have he := T.entry_boundary U L hL z (q := T.base.deg k) fun j hj ↦
      Nat.succ_le_succ (hT (hz.2 j (Row.mem_support.mpr (.inr hj))))
    rw [← add_sum_erase t _ hk] at he
    exact he

theorem compatible (hT : Monotone T.deg) (hL : L.Closed) :
    (T.matching U V).Compatible (T.lifts L) where
  weight z hz := by
    obtain ⟨k, hk⟩ := hz
    change W f ((T.extended U).deg (Row.dest z).1) _
    rw [hk.dest_eq]
    exact T.d_entry_weight U L hL hT hk
  cycle _ := T.d_entry_free U L hL
  leading z hz := by
    obtain ⟨k, hk⟩ := hz
    have he := T.entry_leading U L hT hL hk
    rw [← hk.dest_eq] at he
    exact he

end Transgressive

end TopologyByExample.CellLike
