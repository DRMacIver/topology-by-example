/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Control
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Counting parameters and records below a cut

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Cardinal Order Record Expr CantorColouring

variable {μ : Cardinal.{0}}

theorem word_bound {T : Type} {s : Set T} {I : Type} (h : ℵ₀ ≤ μ) (hs : #s ≤ μ)
    (w : I → List T) (hw : ∀ i, Inside s (w i)) :
    #(range w) ≤ μ := by
  let g (v : List s) := v.map Subtype.val
  have hg : range w ⊆ range g := by
    rintro _ ⟨i, rfl⟩
    obtain ⟨v, _, he⟩ := list_preimage (s := Set.univ) (f := (Subtype.val : s → T))
      (v := w i) (fun _ hx ↦ ⟨⟨_, hw i _ hx⟩, mem_univ _, rfl⟩)
    exact ⟨v, he⟩
  exact (mk_le_mk_of_subset hg).trans (mk_range_le.trans ((mk_list_le_max _).trans
    (max_le h hs)))

theorem record_bound {L : Type} [LinearOrder L] (h : 𝔠 ≤ μ) {a : L}
    (ha : #(Iio a) ≤ μ) : #(Iio (mark a)) ≤ μ := by
  let A := Iio (mark a)
  let w (x : A) := x.val.coords
  have hs (x : A) : Inside (Iio a) (w x) := fun _ hi ↦
    mark_lt_mark.mp (points_below x.property _ (List.mem_map_of_mem hi))
  let g (x : A) : Tag × range w := (x.val.tag, ⟨w x, mem_range_self x⟩)
  have hg : Function.Injective g := by
    intro x y he
    exact Subtype.ext (coords_ext (congrArg Prod.fst he) (congrArg (fun p ↦ p.2.val) he))
  refine (mk_le_of_injective hg).trans ?_
  rw [mk_prod, mk_tag, lift_id, lift_id]
  have h' := aleph0_le_continuum.trans h
  exact mul_le_of_le h' h (word_bound h' ha _ hs)

theorem record_bound_next (h : 𝔠 ≤ μ) (a : Idx (succ μ)) :
    #(Iio (mark a)) ≤ μ := record_bound h (lt_succ_iff.mp (mk_before a))

theorem mk_cut_next (h : ℵ₀ ≤ μ) (a : Idx (succ μ)) : #(Iic a) ≤ μ :=
  lt_succ_iff.mp ((mk_Iic_lt a (by rw [mk_idx]; exact (Ordinal.type_toType _).symm)
    ((h.trans (le_succ _)).trans_eq (mk_idx _).symm)).trans_eq (mk_idx _))

theorem base_size (h : 𝔠 ≤ μ) (m : Idx (succ μ)) : #(Iic (mark m)) ≤ μ := by
  have : NoMaxOrder (Idx (succ μ)) :=
    Cardinal.noMaxOrder ((aleph0_le_continuum.trans h).trans (le_succ _))
  obtain ⟨b, hb⟩ := exists_gt m
  exact (mk_le_mk_of_subset (Iic_subset_Iio.mpr (mark_lt_mark.mpr hb))).trans
    (record_bound_next h b)

end TopologyByExample.Approachability
