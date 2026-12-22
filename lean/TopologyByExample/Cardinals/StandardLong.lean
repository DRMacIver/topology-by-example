/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Spaces.AlteredLongRay
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRationalRay
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.LongCircle

/-!
# The long line and its relatives

Bounded closed intervals in the long line are arcs, so a cover by ℵ₁
bounded open intervals yields weight at most ℵ₁. The long ray admits
the same argument with initial segments. On compactifying the open
long ray, a countable sequence at its short end supplies a countable
local π-base at infinity. The closed long ray has no such sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace Topology OrderDual

namespace TopologyByExample.Cardinals.Standard

/-- Replacing each ordinal by a rational interval still gives ℵ₁ points. -/
theorem mk_longRationalRay : #LongRationalRay = ℵ₁ := by
  apply le_antisymm
  · change #(OmegaOne × Ico (0 : ℚ) 1) ≤ ℵ₁
    simp only [mk_prod, mk_omegaOne, lift_id]
    exact (mul_le_mul' le_rfl (mk_le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le)
  · rw [← mk_omegaOne]
    exact mk_le_of_injective (f := fun α : OmegaOne ↦ (toLex (α, qIcoZero) : LongRationalRay))
      fun _ _ h ↦ congrArg (fun x : LongRationalRay ↦ (ofLex x).1) h

private def edge (α : OmegaOne) : LongRay := LongRay.ofOmegaOne (Order.succ α)

private theorem lt_edge (p : LongRay) : p < edge (ofLex p).1 := LongRay.lt_toLex_succ p

private theorem bot_lt_edge (α : OmegaOne) : (⊥ : LongRay) < edge α :=
  Prod.Lex.toLex_lt_toLex.mpr (Or.inl (bot_le.trans_lt (Order.lt_succ α)))

private theorem weight_le_of_arc {X : Type} [TopologicalSpace X] {U V : Set X}
    (hs : U ⊆ V) (h : Nonempty (V ≃ₜ unitInterval)) : weight U ≤ ℵ₁ := by
  obtain ⟨e⟩ := h
  exact (weight_le_of_embedding (IsEmbedding.inclusion hs)).trans
    ((weight_homeomorph e).trans_le
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))

/-- Initial segments bounded by block endpoints cover the long ray. -/
theorem weight_longRay : weight LongRay ≤ ℵ₁ := by
  refine weight_le_of_open_cover aleph0_lt_aleph_one.le mk_omegaOne.le
    (fun α ↦ Iio (edge α)) (fun _ ↦ isOpen_Iio) (fun p ↦ ⟨_, lt_edge p⟩) fun α ↦ ?_
  exact weight_le_of_arc (V := Icc ⊥ (edge α)) (fun _ h ↦ ⟨bot_le, le_of_lt h⟩)
    (LongRay.nonempty_homeomorph_Icc (bot_lt_edge α))

/-- The open long ray is a subspace of the long ray. -/
theorem weight_openLongRay : weight OpenLongRay ≤ ℵ₁ :=
  (weight_subtype_le _).trans weight_longRay

private def left (α : OmegaOne) : LongLine :=
  toLex (Sum.inl (toDual (⟨edge α, bot_lt_edge α⟩ : OpenLongRay)))

private def right (α : OmegaOne) : LongLine := toLex (Sum.inr (edge α))

/-- The long line is a union of ℵ₁ open subintervals of arcs. -/
theorem weight_longLine : weight LongLine ≤ ℵ₁ := by
  open Sum.Lex in
    refine weight_le_of_open_cover aleph0_lt_aleph_one.le mk_omegaOne.le
      (fun α ↦ Ioo (left α) (right α)) (fun _ ↦ isOpen_Ioo) ?_ (fun α ↦
        weight_le_of_arc Ioo_subset_Icc_self
          (LongLine.nonempty_homeomorph_Icc (inl_lt_inr _ _)))
  intro x
  obtain ⟨a | b, rfl⟩ := toLex.surjective x
  · exact ⟨(ofLex (ofDual a).val).1, Sum.Lex.inl_lt_inl_iff.mpr (lt_edge (ofDual a).val),
      Sum.Lex.inl_lt_inr _ _⟩
  · exact ⟨(ofLex b).1, Sum.Lex.inl_lt_inr _ _, Sum.Lex.inr_lt_inr_iff.mpr (lt_edge b)⟩

/-- The closed long ray has weight at most ℵ₁. -/
theorem weight_closedLongRay : weight (OnePoint LongRay) ≤ ℵ₁ :=
  (weight_onePoint_le _).trans weight_longRay

/-- The long circle has weight at most ℵ₁. -/
theorem weight_longCircle : weight (OnePoint OpenLongRay) ≤ ℵ₁ :=
  (weight_onePoint_le _).trans weight_openLongRay

/-- Every countable set of ordinary points lies in a compact initial segment. -/
theorem piCharacter_closedLongRay : ℵ₁ ≤ piCharacter (OnePoint LongRay) := by
  apply aleph_one_le_piCharacter_onePoint
  intro S hs
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable hs
  exact ⟨Icc ⊥ b, isClosed_Icc, isCompact_Icc, fun _ h ↦ ⟨bot_le, hb h⟩⟩

/-- The short end of the open long ray gives a countable local π-base at infinity. -/
theorem piCharacter_longCircle : piCharacter (OnePoint OpenLongRay) = ℵ₀ := by
  refine le_antisymm ((piCharacter_le_iff le_rfl).mpr ?_) (aleph0_le_piCharacter _)
  have hc : piCharacter OpenLongRay ≤ ℵ₀ := (piCharacter_le_character _).trans_eq
    (character_eq_aleph0_iff.mpr inferInstance)
  rintro (_ | x)
  · let V (n : ℕ) := OnePoint.some '' Iio (OpenLongRay.r n)
    refine ⟨range V, ⟨?_, ?_⟩, mk_range_le.trans_eq mk_nat⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Iio,
        (show (Iio (OpenLongRay.r n)).Nonempty from
          ⟨_, OpenLongRay.r_strictAnti (Nat.lt_succ_self n)⟩).image _⟩
    · intro U ho hx
      obtain ⟨ab, _, h⟩ := LongCircle.hasBasis_nhds_infty.mem_iff.mp (ho.mem_nhds hx)
      obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt ab.1
      refine ⟨_, mem_range_self n, image_subset_iff.mpr ?_⟩
      intro y hy
      exact h (Or.inl (mem_image_of_mem _ (show y ∈ (Icc ab.1 ab.2)ᶜ from
        fun he ↦ (lt_trans hy hn).not_ge he.1)))
  · obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff le_rfl).mp hc x
    refine ⟨image OnePoint.some '' B, ⟨?_, ?_⟩, mk_image_le.trans hb⟩
    · rintro _ ⟨b, h, rfl⟩
      exact ⟨OnePoint.isOpenEmbedding_coe.isOpenMap _ (ho b h).1, (ho b h).2.image _⟩
    · intro U hu hx
      obtain ⟨b, h, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
      exact ⟨_, mem_image_of_mem _ h, image_subset_iff.mpr hs⟩

open AlteredLongRay in
/-- Add the prescribed ℵ₁ neighbourhoods of the extra point to a base on the long ray. -/
theorem weight_alteredLongRay : weight AlteredLongRay ≤ ℵ₁ := by
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp weight_longRay
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨(image ofLongRay '' B) ∪ range U, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_range_le.trans_eq mk_omegaOne)).trans_eq
      (add_eq_self aleph0_lt_aleph_one.le))⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨b, h, rfl⟩ | ⟨α, rfl⟩)
    · exact isOpenEmbedding_ofLongRay.isOpenMap _ (hb.isOpen h)
    · exact isOpen_U α
  intro x W hx hw
  rcases eq_infty_or_exists x with rfl | ⟨y, rfl⟩
  · obtain ⟨α, hα⟩ := (AlteredLongRay.isOpen_iff.mp hw).2 hx
    exact ⟨_, Or.inr (mem_range_self α), mem_insert _ _, hα⟩
  obtain ⟨b, h, hy, hsub⟩ := hb.exists_subset_of_mem_open hx (hw.preimage continuous_ofLongRay)
  exact ⟨_, Or.inl (mem_image_of_mem _ h), mem_image_of_mem _ hy, image_subset_iff.mpr hsub⟩

open AlteredLongRay in
/-- The new point still lies beyond every countable set of ordinary points. -/
theorem piCharacter_alteredLongRay : ℵ₁ ≤ piCharacter AlteredLongRay := by
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image denseRange_ofLongRay infty
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((le_aleph0_iff_set_countable.mp (hs.trans hc)).image fun x ↦ (ofLex x).1)
  obtain ⟨_, h, x, hS, rfl⟩ :=
    mem_closure_iff.mp hx _ (isOpen_U (Order.succ b)) (mem_insert _ _)
  exact (Order.lt_succ b).not_ge
    ((ofLongRay_mem_U.mp h).1.trans (hb (mem_image_of_mem _ hS)))

/-- A convergent transfinite sequence missing its limit witnesses
uncountable pseudocharacter at that point. -/
theorem aleph_one_le_pseudocharacter {X : Type} [TopologicalSpace X] [T1Space X]
    (f : OmegaOne → X) (x : X) (hne : ∀ α, f α ≠ x)
    (ht : ∀ U : Set X, IsOpen U → x ∈ U → ∃ α, ∀ β ≥ α, f β ∈ U) :
    ℵ₁ ≤ pseudocharacter X := by
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff le_rfl).mp hc x
  have hx : x ∈ ⋂₀ B := he.symm ▸ mem_singleton x
  choose g hg using fun b : B ↦ ht b.val (ho _ b.property) (mem_sInter.mp hx _ b.property)
  have : Countable B := mk_le_aleph0_iff.mp hb
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
  apply hne α
  exact mem_singleton_iff.mp (show f α ∈ ({x} : Set X) from he ▸
    mem_sInter.mpr fun b h ↦ hg ⟨b, h⟩ α (hα (mem_range_self _)))

open AlteredLongRay in
/-- Every neighbourhood of the extra point contains a tail of the half-height points. -/
theorem pseudocharacter_alteredLongRay : ℵ₁ ≤ pseudocharacter AlteredLongRay := by
  let := T2Space.of_injective_continuous toClosedLongRay_injective continuous_toClosedLongRay
  apply aleph_one_le_pseudocharacter (fun α ↦ ofLongRay (toLex (α, icoHalf))) infty
    (fun _ ↦ ofLongRay_ne_infty _)
  intro W ho hx
  obtain ⟨α, h⟩ := (AlteredLongRay.isOpen_iff.mp ho).2 hx
  exact ⟨α, fun β hβ ↦ h (ofLongRay_mem_U.mpr
    (LongRay.upper_anti hβ (LongRay.toLex_half_mem_upper β)))⟩

open LongRationalRay Filter in
/-- Every closed discrete subset of the long rational ray is bounded, hence countable. -/
theorem extent_longRationalRay : extent LongRationalRay = ℵ₀ := by
  refine le_antisymm ((extent_le_iff le_rfl).mpr ?_) (aleph0_le_extent _)
  intro D hc hd
  rw [le_aleph0_iff_set_countable]
  by_contra hn
  have hex (α : OmegaOne) : ∃ x ∈ D, α < (ofLex x).1 := by
    by_contra! h
    exact hn ((LongRationalRay.countable_Iio (embOmegaOne (Order.succ α))).mono
      fun x hx ↦ Prod.Lex.toLex_lt_toLex.mpr (Or.inl ((h x hx).trans_lt (Order.lt_succ α))))
  choose f hD hf using hex
  let a : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ b ↦ (ofLex (f b)).1) n
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hf (a n)
  have hb := OmegaOne.bddAbove_of_countable (countable_range a)
  let p := embOmegaOne (⨆ n, a n)
  have he : Tendsto (embOmegaOne ∘ a) atTop (𝓝 p) :=
    (isEmbedding_embOmegaOne.continuous.tendsto _).comp (tendsto_atTop_ciSup ha.monotone hb)
  have hle (n : ℕ) : f (a n) < embOmegaOne (a (n + 2)) :=
    Prod.Lex.toLex_lt_toLex.mpr (Or.inl (ha (Nat.lt_succ_self (n + 1))))
  have ht : Tendsto (fun n ↦ f (a n)) atTop (𝓝 p) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le he (he.comp (tendsto_add_atTop_nat 2))
      (fun n ↦ Prod.Lex.toLex_le_toLex.mpr (Or.inl (hf (a n)))) (fun n ↦ (hle n).le)
  have hp := hc.mem_of_tendsto ht (.of_forall fun n ↦ hD _)
  obtain ⟨U, hu, heq⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ hp
  have hpu : p ∈ U := (show p ∈ U ∩ D from heq.symm ▸ mem_singleton _).1
  obtain ⟨n, h⟩ := (ht.eventually (hu.mem_nhds hpu)).exists
  apply ((hle n).trans_le (embOmegaOne_strictMono.monotone (le_ciSup hb (n + 2)))).ne
  exact mem_singleton_iff.mp (heq ▸ (show f (a n) ∈ U ∩ D from ⟨h, hD _⟩))

assert_standard_axioms extent_longRationalRay
assert_standard_axioms pseudocharacter_alteredLongRay
assert_standard_axioms weight_longLine
assert_standard_axioms piCharacter_longCircle
assert_standard_axioms piCharacter_alteredLongRay

end TopologyByExample.Cardinals.Standard
