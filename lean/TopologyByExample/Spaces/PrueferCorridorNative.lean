/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldCollar
public import TopologyByExample.Spaces.GoodManifoldInitial
public import TopologyByExample.Spaces.GoodManifoldBands
public import TopologyByExample.Theorems.PrueferCorridorCoefficient

/-!
# Native coordinates for the controlled slit placement

The bounded original strip has ordered real coordinates. Longitude is centered
at the new ordinal cut, so every earlier ladder band lies on its negative side.
The height coordinate tends to positive infinity at the upper edge of the strip.
These coordinates retain the central vertical line and give the quantitative
band control required by the relative slit map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The existing open unit interval coordinate is increasing. -/
theorem strictMono_openUnitHomeomorph : StrictMono openUnitHomeomorph := by
  have hres : StrictMono (SeparatedRealSubsets.intervalRescale 0 1 zero_lt_one) := by
    intro x y hxy
    change (2 * (x : ℝ) - 0 - 1) / (1 - 0) < (2 * (y : ℝ) - 0 - 1) / (1 - 0)
    simpa using (mul_lt_mul_of_pos_left (show (x : ℝ) < y from hxy) (by norm_num : (0 : ℝ) < 2))
  exact (orderIsoIooNegOneOne ℝ).symm.strictMono.comp hres

/-- The native height coordinate is an order isomorphism, so the upper edge corresponds
to positive infinity. -/
def nativeHeight : Ioo (0 : ℝ) 1 ≃o ℝ :=
  StrictMono.orderIsoOfSurjective openUnitHomeomorph strictMono_openUnitHomeomorph
    openUnitHomeomorph.surjective

/-- Every bounded open initial interval of the long ray has an ordered real coordinate.
The collar isomorphism reduces it to the already constructed first interval. -/
def longRayOpenIntervalReal (b : LongRay) (hb : ⊥ < b) : Ioo (⊥ : LongRay) b ≃o ℝ := by
  have hd : (⊥ : LongRay) < cut (next zero) := by
    simpa only [cut_zero] using strictMono_cut (lt_next zero)
  let c := Classical.choose (exists_between (lt_min hb hd))
  have hc := (Classical.choose_spec (exists_between (lt_min hb hd))).1
  have hcu := (Classical.choose_spec (exists_between (lt_min hb hd))).2
  let e := Classical.choice (nonempty_orderIso_longRay_Icc (hcu.trans_le (min_le_left _ _))
    (hcu.trans_le (min_le_right _ _)))
  exact ((collarOrderIso hc (hcu.trans_le (min_le_left _ _))
    (hcu.trans_le (min_le_right _ _)) e).trans initialHorizontalIso.symm).trans nativeHeight

/-- The actual horizontal interval of the old strip at a positive attachment stage. -/
abbrev NativeHorizontal (a : PositiveIndex) := Ioo (⊥ : LongRay) (cut (next a.val))

/-- The new cut is an interior point of the old strip's horizontal interval. -/
def nativeCut (a : PositiveIndex) : NativeHorizontal a :=
  ⟨cut a.val, by simpa only [cut_zero] using strictMono_cut a.property,
    strictMono_cut (lt_next a.val)⟩

/-- Native longitude is ordered and sends precisely the new cut to zero. -/
def nativeLongitude (a : PositiveIndex) : NativeHorizontal a ≃o ℝ := by
  let e := longRayOpenIntervalReal (cut (next a.val))
    ((nativeCut a).property.1.trans (nativeCut a).property.2)
  exact e.trans (OrderIso.addRight (-e (nativeCut a)))

/-- The central vertical line has longitude zero. -/
@[simp] theorem nativeLongitude_cut (a : PositiveIndex) : nativeLongitude a (nativeCut a) = 0 := by
  simp [nativeLongitude]

/-- Negative native longitude is exactly the portion preceding the new cut. -/
theorem nativeLongitude_neg_iff (a : PositiveIndex) (x : NativeHorizontal a) :
    nativeLongitude a x < 0 ↔ x.val < cut a.val := by
  calc
    nativeLongitude a x < 0 ↔ nativeLongitude a x < nativeLongitude a (nativeCut a) := by
      rw [nativeLongitude_cut]
    _ ↔ x < nativeCut a := (nativeLongitude a).lt_iff_lt
    _ ↔ x.val < cut a.val := by rfl

/-- The bounded native strip in its product coordinates. -/
abbrev NativeStrip (a : PositiveIndex) := NativeHorizontal a × Ioo (0 : ℝ) 1

/-- The native plane chart retains longitude order and the central vertical line. -/
def nativeStripChart (a : PositiveIndex) : NativeStrip a ≃ₜ (ℝ × ℝ) :=
  (nativeLongitude a).toHomeomorph.prodCongr nativeHeight.toHomeomorph

/-- Any approach to the top edge of the native strip has height tending to infinity. -/
theorem tendsto_nativeHeight {A : Type*} {l : Filter A} {r : A → Ioo (0 : ℝ) 1}
    (hr : Tendsto (fun i ↦ (r i : ℝ)) l (𝓝 1)) :
    Tendsto (fun i ↦ nativeHeight (r i)) l atTop := by
  apply tendsto_atTop.mpr
  intro b
  filter_upwards [(tendsto_order.mp hr).1 (nativeHeight.symm b).val
    (nativeHeight.symm b).property.2] with i hi
  simpa only [OrderIso.apply_symm_apply] using nativeHeight.monotone hi.le

/-- The native strip parametrization has the exact labels of the old stage. -/
def nativeStripInOld (a : PositiveIndex) (p : NativeStrip a) : old a.val :=
  ⟨stripPoint (⟨p.1.val, p.1.property.1⟩, p.2), p.1.property.2⟩

variable (G : ClubGuessingStarSequence) (a : LimitStage)

/-- The midpoint of a ladder band as a point in the native horizontal interval. -/
def nativeBandPoint (n : ℕ) : NativeHorizontal (positiveLimit G a) :=
  ⟨bandMid G a n, bot_le.trans_lt (ladder_cut_lt_bandMid G a n),
    ((bandMid_lt_ladder_cut G a n).trans (strictMono_cut ((G.ladder a).below (n + 1)))).trans
      (strictMono_cut (lt_next a.val))⟩

/-- The real longitude of a ladder-band boundary. -/
def nativeBandLongitude (n : ℕ) : ℝ :=
  nativeLongitude (positiveLimit G a) (nativeBandPoint G a n)

/-- Every ladder-band boundary lies strictly to the left of the central line. -/
theorem nativeBandLongitude_neg (n : ℕ) : nativeBandLongitude G a n < 0 :=
  (nativeLongitude_neg_iff (positiveLimit G a) _).mpr
    ((bandMid_lt_ladder_cut G a n).trans (strictMono_cut ((G.ladder a).below (n + 1))))

/-- The native real band boundaries converge to the central cut. -/
theorem tendsto_nativeBandLongitude : Tendsto (nativeBandLongitude G a) atTop (𝓝 0) := by
  have ht : Tendsto (nativeBandPoint G a) atTop (𝓝 (nativeCut (positiveLimit G a))) :=
    tendsto_subtype_rng.mpr (tendsto_bandMid G a)
  have hc :=
    (nativeLongitude (positiveLimit G a)).toHomeomorph.continuous.continuousAt.tendsto.comp ht
  change Tendsto (nativeBandLongitude G a) atTop
    (𝓝 (nativeLongitude (positiveLimit G a) (nativeCut (positiveLimit G a)))) at hc
  simpa only [nativeLongitude_cut] using hc

/-- A closed real interval enclosing one open longitude band. -/
def nativeLongitudeBand (n : ℕ) : Set ℝ :=
  Icc (nativeBandLongitude G a n) (nativeBandLongitude G a (n + 1))

/-- The closed longitude bands are compact. -/
theorem isCompact_nativeLongitudeBand (n : ℕ) : IsCompact (nativeLongitudeBand G a n) :=
  isCompact_Icc

/-- The closed longitude bands shrink uniformly to zero. -/
theorem nativeLongitudeBand_shrink (U : Set ℝ) (hU : U ∈ 𝓝 0) :
    ∀ᶠ n : ℕ in atTop, nativeLongitudeBand G a n ⊆ U :=
  tendsto_smallSets_iff.mp ((tendsto_nativeBandLongitude G a).Icc
    ((tendsto_nativeBandLongitude G a).comp (tendsto_add_atTop_nat 1))) U hU

/-- The bands satisfy exactly the local finiteness hypothesis of the flat coefficient
construction: accumulation is permitted only at the new central cut. -/
theorem locallyFinite_nativeLongitudeBand :
    LocallyFinite fun n ↦
      (Subtype.val : PrueferAttachment.PuncturedLongitude → ℝ) ⁻¹' nativeLongitudeBand G a n := by
  apply PrueferAttachment.locallyFinite_of_missing_limit continuous_subtypeVal
    (show (0 : ℝ) ∉ range (Subtype.val : PrueferAttachment.PuncturedLongitude → ℝ) from
      fun ⟨x, hx⟩ ↦ x.property hx)
  intro U hU
  filter_upwards [nativeLongitudeBand_shrink G a U hU] with n hn
  exact preimage_mono hn

/-- The real height of the lower edge of the nth high strip band. -/
def nativeBandHeight (n : ℕ) : ℝ :=
  nativeHeight ⟨NestedRectangles.halfWidth n, NestedRectangles.halfWidth_pos n,
    NestedRectangles.halfWidth_lt_one n⟩

/-- The height bounds in successive bands tend to positive infinity. -/
theorem tendsto_nativeBandHeight : Tendsto nativeBandHeight atTop atTop :=
  tendsto_nativeHeight NestedRectangles.tendsto_halfWidth

/-- Native coordinates of a point in an actual old-stage band have the required longitude
and height bounds. These follow from the original strip labels, not an arbitrary plane chart. -/
theorem nativeStripChart_mem_band {n : ℕ} {p : NativeStrip (positiveLimit G a)}
    (hp : nativeStripInOld (positiveLimit G a) p ∈ oldBand G a n) :
    (nativeStripChart (positiveLimit G a) p).1 ∈ nativeLongitudeBand G a n ∧
      nativeBandHeight n < (nativeStripChart (positiveLimit G a) p).2 := by
  have hpl : nativeBandPoint G a n < p.1 := hp.1.1
  have hpu : p.1 < nativeBandPoint G a (n + 1) := hp.1.2
  refine ⟨⟨((nativeLongitude (positiveLimit G a)).strictMono hpl).le,
    ((nativeLongitude (positiveLimit G a)).strictMono hpu).le⟩, ?_⟩
  exact nativeHeight.strictMono hp.2

end TopologyByExample.GoodManifold
