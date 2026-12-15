/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardNetwork
public import TopologyByExample.Cardinals.StandardCofinality

/-!
# Separating at most ℵ₂ points from countable sets

We recursively construct ℵ₂ functions on ω₁. Each is eventually larger
than every earlier function. Their graphs have pairwise countable intersections
and so separate each function from every countable collection of the others.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Order

private abbrev Index := (ℵ₁ : Cardinal.{u}).ord.ToType
private abbrev Stage := (aleph (2 : Ordinal.{u})).ord.ToType

private theorem dominate (j : Stage.{u}) (p : ∀ i, i < j → Index.{u} → Index.{u}) :
    ∃ f : Index.{u} → Index.{u}, ∀ i, ∀ h : i < j, ∃ b, ∀ t, b < t → p i h t < f t := by
  have hj : #(Iio j) ≤ ℵ₁ := by
    have h := Cardinal.mk_Iio_lt j (by rw [mk_ord_toType, Ordinal.type_toType])
    exact Order.lt_succ_iff.mp (h.trans_eq
      (by rw [mk_ord_toType, succ_aleph, one_add_one_eq_two]))
  obtain ⟨e⟩ : Nonempty (Iio j ↪ Index.{u}) := hj.trans_eq (mk_ord_toType _).symm
  have hb (t : Index.{u}) : ∃ z : Index.{u},
      ∀ i : Iio j, e i < t → p i.val i.property t < z := by
    have ht : (Iio t).Countable := by
      have h := Cardinal.mk_Iio_lt t (by rw [mk_ord_toType, Ordinal.type_toType])
      exact le_aleph0_iff_set_countable.mp (Order.lt_succ_iff.mp
        (h.trans_eq (by rw [mk_ord_toType, succ_aleph0])))
    have hc := (ht.preimage e.injective).image fun i ↦ p i.val i.property t
    obtain ⟨z, hz⟩ := bound_countable isRegular_aleph_one aleph0_lt_aleph_one hc
    exact ⟨z, fun _ h ↦ hz (mem_image_of_mem _ h)⟩
  choose f hf using hb
  exact ⟨f, fun i h ↦ ⟨e ⟨i, h⟩, fun t ht ↦ hf t _ ht⟩⟩

private theorem exists_functions :
    ∃ F : Stage.{u} → Index.{u} → Index.{u}, ∀ i j, i ≠ j →
      {t | F i t = F j t}.Countable := by
  let d (j : Stage.{u}) (p : ∀ i, i < j → Index.{u} → Index.{u}) := (dominate j p).choose
  let F := wellFounded_lt.fix d
  have hf (j : Stage.{u}) : F j = d j (fun i _ ↦ F i) := WellFounded.fix_eq _ _ _
  have hc (i j : Stage.{u}) (h : i < j) : {t | F i t = F j t}.Countable := by
    obtain ⟨b, hb⟩ := (dominate j (fun i _ ↦ F i)).choose_spec i h
    have ht : (Iic b).Countable := by
      have hl := Cardinal.mk_Iic_lt b (by rw [mk_ord_toType, Ordinal.type_toType])
        (by rw [mk_ord_toType]; exact aleph0_lt_aleph_one.le)
      exact le_aleph0_iff_set_countable.mp (Order.lt_succ_iff.mp
        (hl.trans_eq (by rw [mk_ord_toType, succ_aleph0])))
    rw [hf j]
    exact ht.mono fun t he ↦ le_of_not_gt fun ht ↦ (hb t ht).ne he
  refine ⟨F, fun i j h ↦ ?_⟩
  rcases h.lt_or_gt with hij | hij
  · exact hc i j hij
  exact (hc j i hij).mono fun _ he ↦ Eq.symm he

/-- At most ℵ₂ points can be separated from countable sets using ℵ₁ coordinates. -/
theorem countableSeparation_le_aleph_one {X : Type u} (hx : #X ≤ aleph 2) :
    countableSeparation X ≤ ℵ₁ := by
  obtain ⟨e⟩ : Nonempty (X ↪ Stage.{u}) := hx.trans_eq (mk_ord_toType _).symm
  obtain ⟨F, hc⟩ := exists_functions.{u}
  let A (x : X) := {p : Index.{u} × Index.{u} | F (e x) p.1 = p.2}
  refine countableSeparation_le (A := A) ?_ aleph0_lt_aleph_one.le ?_
  · intro x s hs hx
    have ht := hs.biUnion (fun y hy ↦ hc (e x) (e y)
      (fun he ↦ hx ((e.injective he).symm ▸ hy)))
    obtain ⟨t, ht⟩ := bound_countable isRegular_aleph_one aleph0_lt_aleph_one ht
    exact ⟨(t, F (e x) t), rfl, fun y hy h ↦ lt_irrefl t
      (ht (mem_biUnion hy (Eq.symm h)))⟩
  · rw [mk_prod, mk_ord_toType, lift_id, mul_eq_self aleph0_lt_aleph_one.le]

theorem sepCountable_eq_aleph_one_of_le_aleph_two (h : (𝔠 : Cardinal.{0}) ≤ aleph 2) :
    countableSeparation ℝ = ℵ₁ :=
  le_antisymm (countableSeparation_le_aleph_one (mk_real.trans_le h)) aleph_one_le_sepCountable

end TopologyByExample.Cardinals.Standard
