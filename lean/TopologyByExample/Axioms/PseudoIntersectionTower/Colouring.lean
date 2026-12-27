/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Unbounded pair colours

On a set of size greater than an infinite cardinal κ, use κ colours so that no labelling
of the vertices by the same colours strictly bounds all edge colours within each label.
It suffices to colour pairs on κ⁺ by injecting each proper initial segment into κ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Ordinal Order

namespace TopologyByExample.CardinalCharacteristics.TowerArgument

universe u

private theorem large_initial {α : Type u} [LinearOrder α] [WellFoundedLT α]
    {κ : Cardinal.{u}} (h : κ < #α) : ∃ x : α, κ ≤ #(Iio x) := by
  have ht : κ.ord < typeLT α := (ord_lt_ord.2 h).trans_le (ord_le_type LT.lt)
  let x : α := enum LT.lt ⟨κ.ord, ht⟩
  have he : #(Iio x) = (typein LT.lt x).card := (card_typein (r := LT.lt) x).symm
  exact ⟨x, by rw [he, show typein LT.lt x = κ.ord from typein_enum _ _, card_ord]⟩

/-- For every labelling some pair of equally labelled vertices has colour at least their
common label. The two directions of an edge may have different colours. -/
theorem pair_colours {α : Type u} {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (hα : κ < #α) :
    ∃ q : α → α → κ.ord.ToType, ∀ f : α → κ.ord.ToType,
      ∃ i j, i ≠ j ∧ f i = f j ∧ f i ≤ q i j := by
  classical
  let X := (succ κ).ord.ToType
  let K := κ.ord.ToType
  have hx : #X = succ κ := mk_ord_toType _
  have hk : #K = κ := mk_ord_toType _
  have : Infinite K := aleph0_le_mk_iff.1 (hκ.trans_eq hk.symm)
  have : Infinite X := aleph0_le_mk_iff.1 ((hκ.trans (le_succ _)).trans_eq hx.symm)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 (hx.trans_le (succ_le_of_lt hα))
  have ht (x : X) : #(Iio x) ≤ #K := by
    rw [hk]
    exact Order.lt_succ_iff.1 ((mk_Iio_lt x (by rw [hx, Ordinal.type_toType])).trans_eq hx)
  let c := fun x ↦ ((Cardinal.le_def _ _).1 (ht x)).some
  let col (x y : X) : K := if h : x < y then c y ⟨x, h⟩ else Classical.arbitrary K
  let r : α → X := Function.invFun e
  have hre (x : X) : r (e x) = x := Function.leftInverse_invFun e.injective x
  refine ⟨fun i j ↦ col (r i) (r j), fun f ↦ ?_⟩
  let g : X → K := f ∘ e
  have hbig : ∃ k, κ < #(g ⁻¹' {k}) := by
    by_contra! hn
    have h := mk_le_mk_mul_of_mk_preimage_le g hn
    rw [hx, hk, mul_eq_self hκ] at h
    exact (lt_succ κ).not_ge h
  obtain ⟨k, hk'⟩ := hbig
  obtain ⟨y, hy⟩ := large_initial hk'
  let p (x : Iio y) : Iio y.val := ⟨x.val.val, x.property⟩
  have hp : Function.Injective p := fun _ _ he ↦
    Subtype.ext (Subtype.ext (congrArg (fun u : Iio y.val ↦ u.val) he))
  have he : ∃ x : Iio y, k ≤ c y.val (p x) := by
    by_contra! hn
    let t : Iio y → Iio k := fun x ↦ ⟨c y.val (p x), hn x⟩
    have ht : Function.Injective t :=
      fun _ _ H ↦ hp ((c y.val).injective (congrArg Subtype.val H))
    have hlt := mk_Iio_lt k (by rw [hk, Ordinal.type_toType])
    exact (hlt.trans_eq hk).not_ge (hy.trans (mk_le_of_injective ht))
  obtain ⟨x, hl⟩ := he
  have fx : f (e x.val.val) = k := x.val.property
  have fy : f (e y.val) = k := y.property
  have hxy : x.val.val < y.val := x.property
  refine ⟨_, _, e.injective.ne hxy.ne, fx.trans fy.symm, ?_⟩
  simp only [hre, fx]
  unfold col
  rw [dite_eq_left hxy]
  exact hl

end TopologyByExample.CardinalCharacteristics.TowerArgument
