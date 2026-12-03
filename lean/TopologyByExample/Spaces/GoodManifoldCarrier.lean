/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodDowkerOrdinal
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.CoherentOpenUnion

/-!
# The carrier and filtration for Good's surface

The carrier consists of the open long strip together with a half-open interval
at every positive countable ordinal. No interval is inserted at zero. The
initial stage is therefore an open square, while a positive stage adds exactly
one new interval to its old part. These definitions specify carriers only;
no surface topology or geometric existence is assumed here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology

namespace TopologyByExample.GoodManifold

/-- The ordinal index used by the combinatorial construction. -/
abbrev Index := OrdinalCombinatorics.OmegaOne

/-- The order identification with the index used by the long ray. -/
def indexEquiv : Index ≃o TopologyByExample.OmegaOne :=
  (Ordinal.ToType.mk.symm.trans (Set.orderIsoOfEq _ _ (by
    show Iio (Ordinal.omega ((0 : ℕ) + 1)) = Iio (Ordinal.omega 1)
    norm_num))).trans TopologyByExample.OmegaOne.mk

/-- The least countable ordinal. -/
def zero : Index := indexEquiv.symm ⊥

/-- The specified zero precedes every index. -/
theorem zero_le (a : Index) : zero ≤ a := by
  simpa only [zero, OrderIso.symm_apply_apply] using
    indexEquiv.symm.monotone (bot_le : ⊥ ≤ indexEquiv a)

/-- The positive indices, which are exactly those receiving attached intervals. -/
abbrev PositiveIndex := {a : Index // zero < a}

/-- Successor in the common ordinal indexing. -/
def next (a : Index) : Index := indexEquiv.symm (Order.succ (indexEquiv a))

/-- Every index is strictly below its successor. -/
theorem lt_next (a : Index) : a < next a := by
  simpa only [next, OrderIso.symm_apply_apply] using
    indexEquiv.symm.strictMono (Order.lt_succ (indexEquiv a))

/-- Strict inequality at the successor is ordinary weak inequality. -/
theorem lt_next_iff (a b : Index) : a < next b ↔ a ≤ b := by
  rw [← indexEquiv.lt_iff_lt, next, OrderIso.apply_symm_apply, Order.lt_succ_iff,
    indexEquiv.le_iff_le]

/-- The long-ray cut at an ordinal. -/
def cut (a : Index) : LongRay := LongRay.ofOmegaOne (indexEquiv a)

/-- The ordinal cuts preserve strict order. -/
theorem strictMono_cut : StrictMono cut := LongRay.strictMono_ofOmegaOne.comp indexEquiv.strictMono

/-- The zeroth cut is the endpoint deleted from the open long ray. -/
theorem cut_zero : cut zero = ⊥ := by
  simp only [cut, zero, OrderIso.apply_symm_apply]
  rfl

/-- A positive ordinal cut lies in the open long ray. -/
def positiveCut (a : PositiveIndex) : OpenLongRay :=
  ⟨cut a.val, by
    change (⊥ : LongRay) < cut a.val
    simpa only [cut_zero] using strictMono_cut a.property⟩

/-- The open long strip. -/
abbrev Strip := OpenLongRay × Ioo (0 : ℝ) 1

/-- The interval attached at each positive index. -/
abbrev Fibre := Ico (0 : ℝ) 1

/-- The eventual carrier, before any surface topology is specified. -/
def Carrier := Strip ⊕ (PositiveIndex × Fibre)

/-- A point of the original strip in the eventual carrier. -/
def stripPoint (p : Strip) : Carrier := Sum.inl p

/-- A point of an attached interval in the eventual carrier. -/
def fibrePoint (a : PositiveIndex) (t : Fibre) : Carrier := Sum.inr (a, t)

/-- The origin of an attached interval. -/
def origin (a : PositiveIndex) : Carrier := fibrePoint a icoZero

/-- Everything strictly before an ordinal cut. -/
def prior (a : Index) : Set Carrier := {p | match (show Strip ⊕ (PositiveIndex × Fibre) from p) with
  | Sum.inl p => p.1.val < cut a
  | Sum.inr p => p.1.val < a}

/-- The old part of a successor attachment, including its new strip band. -/
def old (a : Index) : Set Carrier := {p | match (show Strip ⊕ (PositiveIndex × Fibre) from p) with
  | Sum.inl p => p.1.val < cut (next a)
  | Sum.inr p => p.1.val < a}

/-- A completed stage, up to and including the interval indexed by its cut. -/
def stage (a : Index) : Set Carrier := {p | match (show Strip ⊕ (PositiveIndex × Fibre) from p) with
  | Sum.inl p => p.1.val < cut (next a)
  | Sum.inr p => p.1.val ≤ a}

/-- The old part is contained in the completed stage. -/
theorem old_subset_stage (a : Index) : old a ⊆ stage a := by
  intro p hp
  cases p with
  | inl p => exact hp
  | inr p => exact le_of_lt (show p.1.val < a from hp)

/-- Earlier stages lie in later old parts. -/
theorem stage_subset_old {a b : Index} (h : a < b) : stage a ⊆ old b := by
  intro p hp
  cases p with
  | inl p =>
    exact lt_of_lt_of_le hp (strictMono_cut.monotone (by
      apply indexEquiv.le_iff_le.1
      simp only [next, OrderIso.apply_symm_apply]
      exact Order.succ_le_succ (indexEquiv.monotone h.le)))
  | inr p => exact lt_of_le_of_lt hp h

/-- The completed stages increase. -/
theorem monotone_stage : Monotone stage := by
  intro a b hab
  rcases hab.eq_or_lt with rfl | hab
  · exact subset_rfl
  · exact (stage_subset_old hab).trans (old_subset_stage b)

/-- Every strip point and every attached point belongs to a stage. -/
theorem cover_stage : ⋃ a, stage a = univ := by
  apply eq_univ_of_forall
  intro p
  cases p with
  | inl p =>
    let a := indexEquiv.symm (ofLex p.1.val).1
    refine mem_iUnion.2 ⟨a, ?_⟩
    change p.1.val < LongRay.ofOmegaOne (indexEquiv (next a))
    simpa only [next, a, OrderIso.apply_symm_apply, LongRay.ofOmegaOne] using
      LongRay.lt_toLex_succ p.1.val
  | inr p => exact mem_iUnion.2 ⟨p.1.val, (show p.1.val ≤ p.1.val from le_rfl)⟩

/-- The inserted interval is precisely what a positive attachment adds. -/
theorem stage_diff_old (a : PositiveIndex) :
    stage a.val \ old a.val = range (fibrePoint a) := by
  ext p
  cases p with
  | inl p =>
    change (p.1.val < cut (next a.val) ∧ ¬p.1.val < cut (next a.val)) ↔
      ∃ t, Sum.inr (a, t) = Sum.inl p
    simp
  | inr p =>
    change (p.1.val ≤ a.val ∧ ¬p.1.val < a.val) ↔ ∃ t, Sum.inr (a, t) = Sum.inr p
    simp only [Sum.inr.injEq]
    constructor
    · rintro ⟨hle, hnlt⟩
      have he : p.1 = a := Subtype.ext (le_antisymm hle (le_of_not_gt hnlt))
      exact ⟨p.2, Prod.ext he.symm rfl⟩
    · rintro ⟨t, he⟩
      have ha : a = p.1 := congrArg Prod.fst he
      rw [← ha]
      exact ⟨le_rfl, lt_irrefl _⟩

/-- There is no attached interval in the zero stage. -/
theorem not_fibre_mem_stage_zero (a : PositiveIndex) (t : Fibre) :
    fibrePoint a t ∉ stage zero := not_le_of_gt a.property

/-- Collapse each attached interval to height one at its ordinal cut. -/
def blowdown (p : Carrier) : LongRay × Ioc (0 : ℝ) 1 :=
  match p with
  | Sum.inl p => (p.1.val, ⟨p.2.val, p.2.property.1, p.2.property.2.le⟩)
  | Sum.inr p => (cut p.1.val, ⟨1, zero_lt_one, le_rfl⟩)

/-- The long coordinate of a strip point or attached interval. -/
def longitude (p : Carrier) : LongRay := (blowdown p).1

/-- The height is one along every attached interval. -/
def height (p : Carrier) : ℝ := (blowdown p).2.val

/-- The fixed completed stage is a strict longitude cut. -/
theorem stage_eq_longitude (a : Index) :
    stage a = {p : Carrier | longitude p < cut (next a)} := by
  ext p
  cases p with
  | inl p => rfl
  | inr p =>
    change p.1.val ≤ a ↔ cut p.1.val < cut (next a)
    rw [strictMono_cut.lt_iff_lt, lt_next_iff]

/-- A closed longitude cut fits inside a completed stage. -/
theorem longitude_le_subset_stage (a : Index) :
    {p : Carrier | longitude p ≤ cut a} ⊆ stage a := by
  rw [stage_eq_longitude]
  exact fun _ hp ↦ hp.trans_lt (strictMono_cut (lt_next a))

/-- Points below height one are exactly points of the original strip. -/
theorem height_lt_one_iff (p : Carrier) : height p < 1 ↔ p ∈ range stripPoint := by
  cases p with
  | inl p => exact ⟨fun _ ↦ ⟨p, rfl⟩, fun _ ↦ p.2.property.2⟩
  | inr p =>
    change (1 : ℝ) < 1 ↔ ∃ q, Sum.inl q = Sum.inr p
    simp

end TopologyByExample.GoodManifold
