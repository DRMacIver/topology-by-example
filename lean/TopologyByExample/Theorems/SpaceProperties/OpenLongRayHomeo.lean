/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# TBE-OP-4928: a homogeneous space with the homeomorphism fixed-point property

We prove `disproved : ¬ ImplicationT0HomogeneousHfppBihomogeneous`, with the open long ray as
witness. It is homogeneous: below any point the ray is order-isomorphic to the real line, so a
translation there, extended by the identity above, moves any point to any other. Every
homeomorphism is strictly increasing, because a decreasing one would carry a sequence coinitial at
the deleted endpoint to a cofinal sequence, and countable sets are bounded. Hence no homeomorphism
interchanges two distinct points, and every homeomorphism fixes the supremum of each of its
two-sided orbits.

The construction and proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.SpaceProperties.OpenLongRayHomeo

open Set

private theorem realInterval :
    Nonempty (Icc (-1 : ℝ) 1 ≃o Icc (0 : ℝ) 1) := by
  apply nonempty_orderIso_Icc_of_countable_dense (by norm_num) (countable_range ((↑) : ℚ → ℝ))
  intro x y _ h _
  obtain ⟨q, h₁, h₂⟩ := exists_rat_btwn h
  exact ⟨q, ⟨q, rfl⟩, h₁, h₂⟩

private theorem initialChart (b : OpenLongRay) : Nonempty (Iio b ≃o ℝ) := by
  obtain ⟨D, hD, hd⟩ := LongRay.exists_countable_dense ⊥ b.val
  obtain ⟨u⟩ := nonempty_orderIso_Icc_of_countable_dense b.property hD hd
  obtain ⟨v⟩ := realInterval
  let e := u.trans v.symm
  let : Fact ((⊥ : LongRay) ≤ b.val) := ⟨bot_le⟩
  let : Fact ((-1 : ℝ) ≤ 1) := ⟨by norm_num⟩
  let coord (p : Iio b) : Icc (⊥ : LongRay) b.val := ⟨p.val.val, bot_le, le_of_lt p.property⟩
  have fmem (p : Iio b) : (e (coord p)).val ∈ Ioo (-1 : ℝ) 1 := by
    constructor
    · have h := e.strictMono (show ⊥ < coord p from p.val.property)
      simpa only [e.map_bot, Icc.coe_bot] using
        (show (e ⊥).val < (e (coord p)).val from h)
    · have h := e.strictMono (show coord p < ⊤ from p.property)
      simpa only [e.map_top, Icc.coe_top] using
        (show (e (coord p)).val < (e ⊤).val from h)
  let f (p : Iio b) : Ioo (-1 : ℝ) 1 := ⟨e (coord p), fmem p⟩
  have hmono : StrictMono f := fun _ _ h ↦ e.strictMono h
  have hsurj : Function.Surjective f := by
    intro q
    let t : Icc (-1 : ℝ) 1 := ⟨q.val, q.property.1.le, q.property.2.le⟩
    have hlo : (⊥ : LongRay) < (e.symm t).val := by
      have h := e.symm.strictMono (show ⊥ < t from q.property.1)
      simpa only [e.symm.map_bot, Icc.coe_bot] using
        (show (e.symm ⊥).val < (e.symm t).val from h)
    have hhi : (e.symm t).val < b.val := by
      have h := e.symm.strictMono (show t < ⊤ from q.property.2)
      simpa only [e.symm.map_top, Icc.coe_top] using
        (show (e.symm t).val < (e.symm ⊤).val from h)
    refine ⟨⟨⟨_, hlo⟩, hhi⟩, Subtype.ext ?_⟩
    exact congrArg (fun z : Icc (-1 : ℝ) 1 ↦ z.val) (e.apply_symm_apply t)
  exact ⟨(hmono.orderIsoOfSurjective f hsurj).trans (orderIsoIooNegOneOne ℝ).symm⟩

private theorem homogeneous : HomogeneousSpace OpenLongRay := by
  constructor
  intro x y
  obtain ⟨b, hb⟩ := exists_gt (max x y)
  have hx := (le_max_left x y).trans_lt hb
  have hy := (le_max_right x y).trans_lt hb
  obtain ⟨e⟩ := initialChart b
  let p : Iio b := ⟨x, hx⟩
  let q : Iio b := ⟨y, hy⟩
  let shift := (e.trans (OrderIso.addRight (e q - e p))).trans e.symm
  have hp : shift p = q := by simp [shift, OrderIso.addRight_apply]
  let split := OrderIso.sumLexIioIci b
  let g := (split.symm.trans (shift.sumLexCongr (OrderIso.refl (Ici b)))).trans split
  refine ⟨g.toHomeomorph, ?_⟩
  change split ((shift.sumLexCongr _) (split.symm x)) = y
  rw [OrderIso.sumLexIioIci_symm_apply_of_lt hx]
  change split (toLex (Sum.inl (shift p))) = y
  rw [hp]
  rfl

private theorem increasing (h : OpenLongRay ≃ₜ OpenLongRay) : StrictMono h := by
  refine (h.continuous.strictMono_of_inj h.injective).resolve_right fun ha ↦ ?_
  obtain ⟨b, hb⟩ := OpenLongRay.bddAbove_of_countable (countable_range (h ∘ OpenLongRay.r))
  obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt (h.symm b)
  have hgt := ha hn
  rw [h.apply_symm_apply] at hgt
  exact hgt.not_ge (hb (mem_range_self n))

private theorem fixedPoints : HomeomorphismFixedPointProperty OpenLongRay := by
  constructor
  intro h
  let e : OpenLongRay ≃o OpenLongRay :=
    { toEquiv := h.toEquiv, map_rel_iff' := (increasing h).le_iff_le }
  let x (n : ℤ) : OpenLongRay := (h ^ n) default
  have step (n : ℤ) : e (x n) = x (1 + n) := by
    simp [x, e, zpow_add, Homeomorph.mul_apply]
  have hinv : e '' range x = range x := by
    ext z
    constructor
    · rintro ⟨_, ⟨n, rfl⟩, rfl⟩
      exact ⟨_, (step n).symm⟩
    · rintro ⟨n, rfl⟩
      exact ⟨_, mem_range_self (n - 1), by simpa using step (n - 1)⟩
  have hb := OpenLongRay.bddAbove_of_countable (countable_range x)
  have hsup := isLUB_csSup (range_nonempty x) hb
  have hsup' := e.isLUB_image'.mpr hsup
  rw [hinv] at hsup'
  exact ⟨_, hsup'.unique hsup⟩

/-- The open long ray is homogeneous. -/
public theorem homogeneous_openLongRay : HomogeneousSpace OpenLongRay :=
  homogeneous

/-- The open long ray has the homeomorphism fixed-point property. -/
public theorem hfpp_openLongRay : HomeomorphismFixedPointProperty OpenLongRay :=
  fixedPoints

/-- The open long ray is not bihomogeneous. -/
public theorem not_bihomogeneous_openLongRay : ¬ BihomogeneousSpace OpenLongRay := by
  intro hbi
  obtain ⟨x, y, hxy⟩ := exists_pair_lt OpenLongRay
  obtain ⟨h, hx, hy⟩ := hbi.out x y
  exact (increasing h hxy).not_ge (by simpa only [hx, hy] using hxy.le)

end TopologyByExample.SpaceProperties.OpenLongRayHomeo
