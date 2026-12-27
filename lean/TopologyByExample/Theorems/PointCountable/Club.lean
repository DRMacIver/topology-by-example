/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointCountable.Limits
public import TopologyByExample.Theorems.CantorColouring.Successor

/-!
# Good cuts at successors of singular cardinals

For an uncountable set of entries below a cut, it suffices that the cut
capture the rows meeting just one countably infinite subset in infinitely
many places. A second club controls common entries of pairs of rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PointCountable

open Set
open Cardinal CantorColouring
open Order

variable {X L : Type} {R : X → Set X} [LinearOrder L]

theorem cut_of_good {r : X → L} {a : L} (hg : GoodCutFor (hits R) r a)
    (hp : ∀ x y, r x < a → r y < a → ∀ b ∈ common R x y, r b < a) :
    Cut R (r ⁻¹' Iio a) := by
  constructor
  · intro x hx
    by_contra hn
    obtain ⟨V, hv, hu, hd⟩ := hg (R x ∩ r ⁻¹' Iio a) (fun _ h ↦ h.2) hn
    obtain ⟨f, hf, hm⟩ := stream (show V.Infinite from fun ht ↦ hu ht.countable)
    obtain ⟨b, hb, h⟩ := hd _ (range_subset_iff.mpr hm) (countable_range _)
    have hi : x ∈ hits R (range f) := Set.Infinite.mono
      (subset_inter (range_subset_iff.mpr fun n ↦ (hv (hm n)).1) Subset.rfl)
      (infinite_range_of_injective hf)
    exact hx ((h x hi).trans_lt hb)
  exact fun x hx y hy hne b hb ↦ hp x y hx hy b ⟨hne, hb⟩

variable [WellFoundedLT L]

theorem club_before {C : Set L} (hc : IsClub C) (r : X → L)
    (h : ∀ a ∈ C, Cut R (r ⁻¹' Iio a)) (i : C) :
    Cut R (⋃ j : C, ⋃ (_ : j < i), r ⁻¹' Iio j.val) := by
  let T := Subtype.val '' Iio i
  by_cases hn : T.Nonempty
  · have hb : (upperBounds T).Nonempty := by
      refine ⟨i, ?_⟩
      rintro _ ⟨j, hj, rfl⟩
      exact le_of_lt hj
    let a := wellFounded_lt.min (upperBounds T) hb
    have ha : IsLUB T a :=
      ⟨wellFounded_lt.min_mem _ hb, fun _ hj ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ hj)⟩
    have hac : a ∈ C := hc.isLUB_mem (by rintro _ ⟨j, -, rfl⟩; exact j.property) hn ha
    have he : (⋃ j : C, ⋃ (_ : j < i), r ⁻¹' Iio j.val) = r ⁻¹' Iio a := by
      ext x
      constructor
      · intro hx
        obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp hx
        exact lt_of_lt_of_le hjx (ha.1 (mem_image_of_mem _ hj))
      intro hx
      obtain ⟨_, ⟨j, hj, rfl⟩, hjx, -⟩ := ha.exists_between (show r x < a from hx)
      exact mem_iUnion₂.mpr ⟨j, hj, hjx⟩
    rw [he]
    exact h a hac
  have he : (⋃ j : C, ⋃ (_ : j < i), r ⁻¹' Iio j.val) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨j, hj, -⟩ := mem_iUnion₂.mp hx
    exact hn ⟨_, mem_image_of_mem _ hj⟩
  rw [he]
  exact empty_cut

variable {μ : Cardinal.{0}}

/-- A single function on the index order bounds the ranks of all common
entries of distinct rows with rank at most the input. -/
theorem pair_control (hr : AlmostDisjointRows R) (hm : ℵ₀ ≤ μ)
    (e : X ≃ Idx (succ μ)) :
    ∃ f : Idx (succ μ) → Idx (succ μ), ∀ i x y, e x ≤ i → e y ≤ i →
      ∀ b ∈ common R x y, e b < f i := by
  have hc := cof_next hm
  have hg (x y : X) : ∃ i, ∀ b ∈ common R x y, e b < i := by
    have hi := le_aleph0_iff_set_countable.mpr (common_finite hr x y).countable
    obtain ⟨i, h⟩ := above (hi.trans_lt ((hm.trans_lt (lt_succ _)).trans_eq hc.symm))
      (fun b : common R x y ↦ e b)
    exact ⟨i, fun b hb ↦ h ⟨b, hb⟩⟩
  choose g hg using hg
  have hh (i : Idx (succ μ)) : ∃ k, ∀ x y, e x ≤ i → e y ≤ i →
      ∀ b ∈ common R x y, e b < k := by
    have hi : #(Iic i) ≤ μ := by
      apply lt_succ_iff.mp
      have hl := mk_Iic_lt i (by rw [mk_idx]; exact (Ordinal.type_toType _).symm)
        (hm.trans ((le_succ _).trans_eq (mk_idx _).symm))
      exact hl.trans_eq (mk_idx _)
    have hp : #(Iic i × Iic i) ≤ μ := by
      rw [mk_prod, lift_id]
      exact (mul_le_mul' hi hi).trans_eq (mul_eq_self hm)
    obtain ⟨k, hk⟩ := above (hp.trans_lt ((lt_succ _).trans_eq hc.symm))
      (fun z : Iic i × Iic i ↦ g (e.symm z.1) (e.symm z.2))
    refine ⟨k, fun x y hx hy b hb ↦ (hg _ _ _ hb).trans ?_⟩
    simpa only [Equiv.symm_apply_apply] using hk (⟨e x, hx⟩, ⟨e y, hy⟩)
  exact Classical.axiomOfChoice hh

end TopologyByExample.PointCountable
