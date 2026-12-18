/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Theorems.DoubleJonesConnected
import Mathlib.Tactic.TypeStar

/-!
# The connected long-plank corkscrew

The level space is the closed long ray times the real unit interval, with the
upper-right corner removed. Its two closed edges are used in the double Jones
construction. A continuous map from the ordinal-plank corkscrew preserves both
ideal ends, transferring their indistinguishability by continuous real maps.

The deleted long plank is covered by countably many closed countably compact
subsets, so both the plank and the corkscrew are countably metacompact. Moreover,
no continuous path in the ordinary part of the corkscrew can cross between finite
and infinite longitude, forcing every path-connected ordinary subset to lie within
a bounded pair of adjacent levels.

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible
for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace OnePoint
open scoped unitInterval Cardinal

namespace TopologyByExample.ConnectedLongPlankCorkscrew

/-- The closed long ray times the real unit interval, with its upper-right corner removed. -/
abbrev Plank := ↥({(∞, (1 : unitInterval))}ᶜ : Set (OnePoint LongRay × unitInterval))

/-- Points in the finite-longitude part of the deleted plank. -/
def finitePoint (p : LongRay × unitInterval) : Plank := ⟨(p.1, p.2), by simp⟩

/-- The finite-longitude cylinder is continuously included in the plank. -/
theorem continuous_finitePoint : Continuous finitePoint :=
  ((continuous_coe.comp continuous_fst).prodMk continuous_snd).subtype_mk _

/-- The finite-longitude cylinder is dense in the deleted plank. -/
theorem denseRange_finitePoint : DenseRange finitePoint := by
  rw [DenseRange, Subtype.dense_iff, ← range_comp]
  have hd := (OnePoint.denseRange_coe (X := LongRay)).prodMap
    (Function.surjective_id.denseRange (α := unitInterval))
  intro p _
  exact hd p

instance : Nonempty Plank := ⟨finitePoint (⊥, 0)⟩

/-- The deleted long plank is connected. -/
instance : ConnectedSpace Plank := by
  let : PreconnectedSpace Plank := denseRange_finitePoint.preconnectedSpace continuous_finitePoint
  exact { toNonempty := inferInstance }

/-- The closed long ray is locally connected in its one-point compactification topology. -/
theorem locallyConnectedSpace_closedLongRay : LocallyConnectedSpace (OnePoint LongRay) := by
  let : LocallyConnectedSpace (WithTop LongRay) := locallyConnectedSpace_of_orderTopology
  exact ClosedLongRay.homeomorphWithTop.isOpenEmbedding.locallyConnectedSpace

/-- Deleting the corner leaves a locally connected open subspace of the product. -/
instance : LocallyConnectedSpace Plank := by
  let := locallyConnectedSpace_closedLongRay
  let : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  exact isClosed_singleton.isOpen_compl.locallyConnectedSpace

/-- The deleted long plank is countably metacompact: it is covered by its closed top edge (a copy
of the sequentially compact long ray) together with the compact closed horizontal strips
`t ≤ 1 - 1 / (n + 2)`. -/
theorem countablyMetacompactSpace_plank : CountablyMetacompactSpace Plank := by
  let F : ℕ → Set Plank
    | 0 => {p | p.val.2 = 1}
    | n + 1 => {p | (p.val.2 : ℝ) ≤ 1 - 1 / ((n : ℝ) + 2)}
  refine countablyMetacompactSpace_of_closed_countablyCompact_cover F ?_ ?_ ?_
  · rintro (_ | n)
    · exact isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
    · exact isClosed_le (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal))
        continuous_const
  · rintro (_ | n)
    · have hrange : F 0 = range (fun x : LongRay ↦ finitePoint (x, 1)) := by
        ext ⟨⟨x, t⟩, hxt⟩
        constructor
        · intro ht
          change t = 1 at ht
          subst ht
          cases x using OnePoint.rec with
          | infty => exact (hxt rfl).elim
          | coe y => exact ⟨y, rfl⟩
        · rintro ⟨y, hy⟩
          exact congrArg (fun p : Plank ↦ p.val.2) hy.symm
      rw [hrange]
      have hcc : IsCountablyCompact (univ : Set LongRay) :=
        CountablyCompactSpace.isCountablyCompact_univ
      have hcont : Continuous (fun x : LongRay ↦ finitePoint (x, 1)) :=
        continuous_finitePoint.comp (continuous_id.prodMk continuous_const)
      simpa only [image_univ] using hcc.image hcont
    · let K : Set (OnePoint LongRay × unitInterval) :=
        {q | (q.2 : ℝ) ≤ 1 - 1 / ((n : ℝ) + 2)}
      have hK_closed : IsClosed K :=
        isClosed_le (continuous_subtypeVal.comp continuous_snd) continuous_const
      have hK_compact : IsCompact K := hK_closed.isCompact
      have himg : Subtype.val '' F (n + 1) = K := by
        ext ⟨x, t⟩
        constructor
        · rintro ⟨p, hp, hpe⟩
          exact hpe ▸ hp
        · intro ht
          have hne : (x, t) ≠ (∞, (1 : unitInterval)) := by
            intro heq
            have ht1 : (t : ℝ) = 1 := congrArg (fun q : OnePoint LongRay × unitInterval ↦
              (q.2 : ℝ)) heq
            have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
            change (t : ℝ) ≤ 1 - 1 / ((n : ℝ) + 2) at ht
            linarith
          exact ⟨⟨(x, t), hne⟩, ht, rfl⟩
      have hcomp : IsCompact (F (n + 1)) := by
        rw [IsInducing.subtypeVal.isCompact_iff, himg]
        exact hK_compact
      exact hcomp.isCountablyCompact
  · apply eq_univ_of_forall
    intro p
    rcases (unitInterval.le_one p.val.2).eq_or_lt with h1 | hlt
    · exact mem_iUnion.mpr ⟨0, Subtype.ext h1⟩
    · have hpos : 0 < 1 - (p.val.2 : ℝ) := sub_pos.mpr hlt
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
      refine mem_iUnion.mpr ⟨n + 1, ?_⟩
      change (p.val.2 : ℝ) ≤ 1 - 1 / ((n : ℝ) + 2)
      have hle : 1 / ((n : ℝ) + 2) ≤ 1 / ((n : ℝ) + 1) := by
        gcongr
        linarith
      linarith

/-- The long ray has the cardinality of the continuum. -/
theorem cardinal_longRay : #LongRay = 𝔠 := by
  apply le_antisymm
  · let e : LongRay ≃ OmegaOne × Ico (0 : ℝ) 1 := ofLex
    rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.lift_uzero, Cardinal.lift_uzero,
      OrdinalCardinalities.omegaOne]
    have hIco : #(Ico (0 : ℝ) 1) ≤ 𝔠 := (Cardinal.mk_set_le _).trans_eq Cardinal.mk_real
    calc Cardinal.aleph 1 * #(Ico (0 : ℝ) 1)
        ≤ 𝔠 * 𝔠 := mul_le_mul' Cardinal.aleph_one_le_continuum hIco
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · calc 𝔠 = #(Ico (0 : ℝ) 1) := (Cardinal.mk_Ico_real zero_lt_one).symm
      _ ≤ #LongRay := Cardinal.mk_le_of_injective
          (f := fun t : Ico (0 : ℝ) 1 ↦ toLex ((⊥ : OmegaOne), t))
          fun _ _ h ↦ (Prod.mk.inj (toLex.injective h)).2

/-- The deleted long plank has the cardinality of the continuum. -/
theorem cardinal_plank : #Plank = 𝔠 := by
  apply le_antisymm
  · calc #Plank ≤ #(OnePoint LongRay × unitInterval) := Cardinal.mk_set_le _
      _ = #(Option LongRay) * #unitInterval := by
          rw [Cardinal.mk_prod, Cardinal.lift_uzero, Cardinal.lift_uzero]; rfl
      _ ≤ 𝔠 * 𝔠 := by
          refine mul_le_mul' ?_ ((Cardinal.mk_set_le _).trans_eq Cardinal.mk_real)
          rw [Cardinal.mk_option, cardinal_longRay,
            Cardinal.add_eq_left Cardinal.aleph0_le_continuum
              (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)]
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · calc 𝔠 = #LongRay := cardinal_longRay.symm
      _ ≤ #Plank := Cardinal.mk_le_of_injective (f := fun x : LongRay ↦ finitePoint (x, 0))
          fun _ _ h ↦ OnePoint.coe_injective (congrArg (fun p : Plank ↦ p.val.1) h)

/-- The top and right edges of the deleted long plank. -/
def gluing : DoubleJones.Data Plank where
  H := {p | p.val.2 = 1}
  K := {p | p.val.1 = ∞}
  closedH := isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  closedK := isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  disjoint := disjoint_left.mpr fun p hH hK ↦ p.property (Prod.ext hK hH)

/-- The double-ended corkscrew built from the connected deleted long plank. -/
abbrev Space := DoubleJones.Space gluing

/-- The top gluing edge is nonempty. -/
theorem nonempty_top : gluing.H.Nonempty := ⟨finitePoint (⊥, 1), rfl⟩

/-- The right gluing edge is nonempty. -/
theorem nonempty_right : gluing.K.Nonempty := ⟨⟨(∞, 0), by simp⟩, rfl⟩

instance : Nontrivial Space := ⟨⟨.neg, .pos, by intro h; cases h⟩⟩

/-- The connected levels and their nonempty seams make the entire corkscrew connected. -/
instance : ConnectedSpace Space := gluing.connectedSpace nonempty_top nonempty_right

/-- Local connectedness holds both at seams and at the two ideal ends. -/
instance : LocallyConnectedSpace Space :=
  gluing.locallyConnectedSpace nonempty_top nonempty_right

/-- The corkscrew is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let _ := countablyMetacompactSpace_plank
  exact gluing.countablyMetacompactSpace

/-- The corkscrew is regular. -/
theorem regularSpace : RegularSpace Space := inferInstance

/-- The corkscrew is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- The closed ordinal ray maps to the block minima of the closed long ray. -/
def ordinalLongitude : OnePoint OmegaOne → OnePoint LongRay := OnePoint.map LongRay.ofOmegaOne

/-- The block-minimum map is continuous also at the added endpoints. -/
theorem continuous_ordinalLongitude : Continuous ordinalLongitude := by
  apply OnePoint.continuous_map LongRay.continuous_ofOmegaOne
  rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact,
    cocompact_eq_atTop, cocompact_eq_atTop]
  apply tendsto_atTop_atTop.mpr
  intro b
  refine ⟨Order.succ (ofLex b).1, fun a ha ↦ ?_⟩
  exact (LongRay.lt_toLex_succ b).le.trans (LongRay.strictMono_ofOmegaOne.monotone ha)

/-- Only the ordinal endpoint maps to the long-ray endpoint. -/
theorem ordinalLongitude_eq_infty_iff (p : OnePoint OmegaOne) :
    ordinalLongitude p = ∞ ↔ p = ∞ := by
  cases p using OnePoint.rec <;> simp [ordinalLongitude]

/-- A convergent sequence of heights, with its limit at the top of the unit interval. -/
def ordinalHeight (p : OnePoint ℕ) : unitInterval :=
  ⟨1 - (FortSpaces.harmonicMap p).val, by
    cases p using OnePoint.rec with
    | infty => norm_num [FortSpaces.harmonicMap]
    | coe n =>
      change 0 ≤ 1 - 1 / ((n : ℝ) + 1) ∧ 1 - 1 / ((n : ℝ) + 1) ≤ 1
      have h : 1 / ((n : ℝ) + 1) ≤ 1 :=
        (div_le_one (by positivity)).mpr (le_add_of_nonneg_left (Nat.cast_nonneg n))
      exact ⟨sub_nonneg.mpr h, sub_le_self _ (by positivity)⟩⟩

/-- The height map is continuous on the one-point compactification of the naturals. -/
theorem continuous_ordinalHeight : Continuous ordinalHeight :=
  (continuous_const.sub (continuous_subtypeVal.comp FortSpaces.continuous_harmonicMap)).subtype_mk _

/-- Only the limit of the convergent height sequence is the top endpoint. -/
theorem ordinalHeight_eq_one_iff (p : OnePoint ℕ) : ordinalHeight p = 1 ↔ p = ∞ := by
  cases p using OnePoint.rec with
  | infty => simp only [ordinalHeight, FortSpaces.harmonicMap, one_div, elim_infty, sub_zero,
      Icc.mk_one]
  | coe n =>
    constructor
    · intro h
      have he := congrArg Subtype.val h
      change 1 - 1 / ((n : ℝ) + 1) = 1 at he
      have hp : 0 < 1 / ((n : ℝ) + 1) := by positivity
      linarith
    · intro h
      exact (coe_ne_infty n h).elim

/-- The classical deleted ordinal plank maps into the connected deleted long plank. -/
def ordinalPlankMap (p : DeletedTychonoffPlank) : Plank :=
  ⟨(ordinalLongitude p.val.1, ordinalHeight p.val.2), by
    intro h
    exact p.property (Prod.ext
      ((ordinalLongitude_eq_infty_iff _).mp (congrArg Prod.fst h))
      ((ordinalHeight_eq_one_iff _).mp (congrArg Prod.snd h)))⟩

/-- The level map from the classical deleted plank is continuous. -/
theorem continuous_ordinalPlankMap : Continuous ordinalPlankMap :=
  ((continuous_ordinalLongitude.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
    (continuous_ordinalHeight.comp (continuous_snd.comp continuous_subtypeVal))).subtype_mk _

/-- The level map exactly preserves the top gluing locus. -/
theorem preimage_top : ordinalPlankMap ⁻¹' gluing.H = TychonoffCorkscrew.gluing.H := by
  ext p
  exact ordinalHeight_eq_one_iff p.val.2

/-- The level map exactly preserves the right gluing locus. -/
theorem preimage_right : ordinalPlankMap ⁻¹' gluing.K = TychonoffCorkscrew.gluing.K := by
  ext p
  exact ordinalLongitude_eq_infty_iff p.val.1

/-- The map of corkscrews induced by the concrete ordinal-plank map. -/
def fromOrdinal : TychonoffCorkscrew.Space → Space :=
  TychonoffCorkscrew.gluing.map gluing ordinalPlankMap

/-- The map of corkscrews is continuous and fixes the two ideal ends. -/
theorem continuous_fromOrdinal : Continuous fromOrdinal :=
  TychonoffCorkscrew.gluing.continuous_map gluing continuous_ordinalPlankMap
    preimage_top preimage_right

/-- Every continuous metric-valued map takes the same value at the two ideal ends. -/
theorem ideal_values_eq {M : Type*} [MetricSpace M] {f : Space → M} (hf : Continuous f) :
    f .neg = f .pos :=
  TychonoffCorkscrew.ideal_values_eq (hf.comp continuous_fromOrdinal)

/-- The two ideal ends cannot be separated by a continuous real-valued function. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h .neg .pos (by intro h; cases h)
  exact hf (ideal_values_eq f.continuous)

/-- A Hausdorff completely regular space would separate the two ideal ends by a real map. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace Space := by
  intro h
  let := h
  exact not_functionallyHausdorffSpace inferInstance

/-! ### Path obstruction and bounded levels -/

/-- The longitude coordinate of an ordinary point in the connected long-plank corkscrew. -/
def projLong : {z : Space // z ≠ .neg ∧ z ≠ .pos} → OnePoint LongRay
  | ⟨.neg, h⟩ => (h.1 rfl).elim
  | ⟨.pos, h⟩ => (h.2 rfl).elim
  | ⟨.point _ p, _⟩ => p.val.1

/-- Projecting the ordinary part of the corkscrew to the closed long ray is continuous. -/
theorem continuous_projLong : Continuous projLong := by
  have hopen_ord : IsOpen {z : Space | z ≠ .neg ∧ z ≠ .pos} := by
    have hfin : ({DoubleJones.Space.neg, .pos} : Set Space).Finite := by simp only [finite_insert,
        finite_singleton]
    have heq : {z : Space | z ≠ .neg ∧ z ≠ .pos} =
        ({DoubleJones.Space.neg, .pos} : Set Space)ᶜ := by
      ext z; simp only [ne_eq, mem_ofPred_eq, mem_compl_iff, mem_insert_iff, mem_singleton_iff,
          not_or]
    rw [heq]
    exact hfin.isClosed.isOpen_compl
  refine continuous_def.mpr fun U hU ↦ ?_
  rw [hopen_ord.isOpenEmbedding_subtypeVal.isOpen_iff_image_isOpen, gluing.isOpen_iff]
  refine ⟨fun n ↦ ?_, ?_, ?_⟩
  · convert hU.preimage (continuous_fst.comp continuous_subtypeVal) using 1
    ext p
    constructor
    · rintro ⟨⟨x, hx⟩, hxu, hxe⟩
      cases x with
      | neg => exact (hx.1 rfl).elim
      | pos => exact (hx.2 rfl).elim
      | point k q =>
        have hq : q = p := (DoubleJones.Space.point.inj hxe).2
        subst hq
        exact hxu
    · intro hp
      have hne : gluing.chart n p ≠ .neg ∧ gluing.chart n p ≠ .pos := by
        simp only [DoubleJones.Data.chart, ne_eq, reduceCtorEq, not_false_eq_true, and_self]
      exact ⟨⟨gluing.chart n p, hne⟩, hp, rfl⟩
  · rintro ⟨x, -, hx⟩
    exact (x.property.1 hx).elim
  · rintro ⟨x, -, hx⟩
    exact (x.property.2 hx).elim

private def pairH (m : ℤ) : Set Space :=
  gluing.chart (2 * m) '' gluing.Kᶜ ∪ gluing.chart (2 * m + 1) '' gluing.Kᶜ

private def pairK (m : ℤ) : Set Space :=
  gluing.chart (2 * m - 1) '' gluing.Hᶜ ∪ gluing.chart (2 * m) '' gluing.Hᶜ

private theorem preimage_pairH (m k : ℤ) :
    gluing.chart k ⁻¹' pairH m = if k = 2 * m ∨ k = 2 * m + 1 then gluing.Kᶜ else ∅ := by
  ext p
  constructor
  · rintro (⟨q, hq, heq⟩ | ⟨q, hq, heq⟩)
    · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj heq
      have hq' : q ∉ gluing.K := hq
      have hkm : k = 2 * m ∨ k = 2 * m + 1 := by
        by_cases hH : q ∈ gluing.H
        · simp [DoubleJones.Data.slot, hH] at hs; omega
        · simp [DoubleJones.Data.slot, hH, hq'] at hs; omega
      simpa only [hkm, ↓reduceIte, mem_compl_iff] using hq
    · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj heq
      have hq' : q ∉ gluing.K := hq
      have hkm : k = 2 * m ∨ k = 2 * m + 1 := by
        by_cases hH : q ∈ gluing.H
        · simp [DoubleJones.Data.slot, hH] at hs; omega
        · simp [DoubleJones.Data.slot, hH, hq'] at hs; omega
      simpa only [hkm, ↓reduceIte, mem_compl_iff] using hq
  · split_ifs with hk
    · intro hp
      rcases hk with rfl | rfl
      · exact Or.inl ⟨p, hp, rfl⟩
      · exact Or.inr ⟨p, hp, rfl⟩
    · simp only [mem_empty_iff_false, mem_preimage, IsEmpty.forall_iff]

private theorem isOpen_pairH (m : ℤ) : IsOpen (pairH m) := by
  apply gluing.isOpen_iff.mpr
  refine ⟨fun k ↦ ?_, by simp [pairH, DoubleJones.Data.chart],
    by simp [pairH, DoubleJones.Data.chart]⟩
  rw [preimage_pairH]
  split_ifs
  · exact gluing.closedK.isOpen_compl
  · exact isOpen_empty

private theorem preimage_pairK (m k : ℤ) :
    gluing.chart k ⁻¹' pairK m = if k = 2 * m - 1 ∨ k = 2 * m then gluing.Hᶜ else ∅ := by
  ext p
  constructor
  · rintro (⟨q, hq, heq⟩ | ⟨q, hq, heq⟩)
    · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj heq
      have hq' : q ∉ gluing.H := hq
      have hkm : k = 2 * m - 1 ∨ k = 2 * m := by
        by_cases hK : q ∈ gluing.K
        · simp [DoubleJones.Data.slot, hq', hK] at hs; omega
        · simp [DoubleJones.Data.slot, hq', hK] at hs; omega
      simpa only [hkm, ↓reduceIte, mem_compl_iff] using hq
    · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj heq
      have hq' : q ∉ gluing.H := hq
      have hkm : k = 2 * m - 1 ∨ k = 2 * m := by
        by_cases hK : q ∈ gluing.K
        · simp [DoubleJones.Data.slot, hq', hK] at hs; omega
        · simp [DoubleJones.Data.slot, hq', hK] at hs; omega
      simpa only [hkm, ↓reduceIte, mem_compl_iff] using hq
  · split_ifs with hk
    · intro hp
      rcases hk with rfl | rfl
      · exact Or.inl ⟨p, hp, rfl⟩
      · exact Or.inr ⟨p, hp, rfl⟩
    · simp only [mem_empty_iff_false, mem_preimage, IsEmpty.forall_iff]

private theorem isOpen_pairK (m : ℤ) : IsOpen (pairK m) := by
  apply gluing.isOpen_iff.mpr
  refine ⟨fun k ↦ ?_, by simp [pairK, DoubleJones.Data.chart],
    by simp [pairK, DoubleJones.Data.chart]⟩
  rw [preimage_pairK]
  split_ifs
  · exact gluing.closedH.isOpen_compl
  · exact isOpen_empty

private theorem disjoint_pairH {m₁ m₂ : ℤ} (hne : m₁ ≠ m₂) : Disjoint (pairH m₁) (pairH m₂) := by
  refine disjoint_left.mpr fun x hx₁ hx₂ ↦ ?_
  rcases hx₁ with ⟨p, _, rfl⟩ | ⟨p, _, rfl⟩
  · have hp : p ∈ gluing.chart (2 * m₁) ⁻¹' pairH m₂ := hx₂
    rw [preimage_pairH] at hp
    split_ifs at hp with h
    · omega
    · exact hp
  · have hp : p ∈ gluing.chart (2 * m₁ + 1) ⁻¹' pairH m₂ := hx₂
    rw [preimage_pairH] at hp
    split_ifs at hp with h
    · omega
    · exact hp

private theorem disjoint_pairK {m₁ m₂ : ℤ} (hne : m₁ ≠ m₂) : Disjoint (pairK m₁) (pairK m₂) := by
  refine disjoint_left.mpr fun x hx₁ hx₂ ↦ ?_
  rcases hx₁ with ⟨p, _, rfl⟩ | ⟨p, _, rfl⟩
  · have hp : p ∈ gluing.chart (2 * m₁ - 1) ⁻¹' pairK m₂ := hx₂
    rw [preimage_pairK] at hp
    split_ifs at hp with h
    · omega
    · exact hp
  · have hp : p ∈ gluing.chart (2 * m₁) ⁻¹' pairK m₂ := hx₂
    rw [preimage_pairK] at hp
    split_ifs at hp with h
    · omega
    · exact hp

private theorem notMem_tails_of_chart_bound {j N : ℤ} {p : Plank}
    (hhi : j + 2 ≤ N) (hlo : -N ≤ j - 2) :
    gluing.chart j p ∉ gluing.upperTail N ∧ gluing.chart j p ∉ gluing.lowerTail (-N) := by
  constructor
  · rintro (h | h)
    · cases h
    · obtain ⟨k, hk, q, hq⟩ := mem_iUnion₂.mp h
      obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj hq
      have hnb := gluing.nearby hs
      have hkN : N ≤ k := mem_Ici.mp hk
      omega
  · rintro (h | h)
    · cases h
    · obtain ⟨k, hk, q, hq⟩ := mem_iUnion₂.mp h
      obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj hq
      have hnb := gluing.nearby hs
      have hkN : k ≤ -N := mem_Iic.mp hk
      omega

/-- Every continuous map from a path-connected space into the ordinary part of the connected
long-plank corkscrew avoids both a sufficiently high upper tail and a sufficiently low lower
tail. -/
theorem exists_tail_disjoint_of_pathConnected {α : Type*} [TopologicalSpace α]
    [PathConnectedSpace α] {δ : α → Space} (hδ : Continuous δ)
    (hord : ∀ a, δ a ≠ .neg ∧ δ a ≠ .pos) :
    ∃ N : ℤ, ∀ a, δ a ∉ gluing.upperTail N ∧ δ a ∉ gluing.lowerTail (-N) := by
  classical
  let a₀ : α := Classical.arbitrary α
  let δ' : α → {z : Space // z ≠ .neg ∧ z ≠ .pos} := fun a ↦ ⟨δ a, hord a⟩
  have hδ' : Continuous δ' := hδ.subtype_mk hord
  let f : α → OnePoint LongRay := projLong ∘ δ'
  have hf : Continuous f := continuous_projLong.comp hδ'
  have hsame (a : α) : f a = ∞ ↔ f a₀ = ∞ := by
    have hjoin : Joined (f a₀) (f a) := (PathConnectedSpace.joined a₀ a).map hf
    have hiff : f a₀ ∈ range ((↑) : LongRay → OnePoint LongRay) ↔
        f a ∈ range ((↑) : LongRay → OnePoint LongRay) :=
      ⟨Joined.mem_of_isOpen_of_isSeqClosed OnePoint.isOpen_range_coe
          ClosedLongRay.isSeqClosed_range_coe hjoin,
       Joined.mem_of_isOpen_of_isSeqClosed OnePoint.isOpen_range_coe
          ClosedLongRay.isSeqClosed_range_coe hjoin.symm⟩
    have hne_iff (w : OnePoint LongRay) :
        w ∈ range ((↑) : LongRay → OnePoint LongRay) ↔ w ≠ ∞ := by
      cases w using OnePoint.rec with
      | infty => simp only [mem_range, coe_ne_infty, exists_const, ne_eq, not_true_eq_false]
      | coe y => simp only [mem_range, some_eq_iff, exists_eq, ne_eq, coe_ne_infty,
          not_false_eq_true]
    rw [hne_iff, hne_iff] at hiff
    exact not_iff_not.mp hiff.symm
  have hchart_of_ord (a : α) : ∃ n : ℤ, ∃ p : Plank, δ a = gluing.chart n p ∧ f a = p.val.1 := by
    obtain ⟨z, hz⟩ := gluing.surjective_quotient (δ a)
    cases z with
    | neg => exact ((hord a).1 hz.symm).elim
    | pos => exact ((hord a).2 hz.symm).elim
    | layer n p =>
      refine ⟨n, p, hz.symm, ?_⟩
      have hsub : (⟨δ a, hord a⟩ : {z : Space // z ≠ .neg ∧ z ≠ .pos}) =
          ⟨.point (gluing.slot n p) p, by simp⟩ := Subtype.ext hz.symm
      change projLong ⟨δ a, hord a⟩ = p.val.1
      rw [hsub]
      rfl
  by_cases hinf : f a₀ = ∞
  · have hcov (a : α) : ∃ m : ℤ, δ a ∈ pairK m := by
      obtain ⟨n, p, heq, hfp⟩ := hchart_of_ord a
      have hpK : p ∈ gluing.K := hfp.symm.trans ((hsame a).mpr hinf)
      have hpH : p ∉ gluing.H := disjoint_right.mp gluing.disjoint hpK
      refine ⟨(n + 1) / 2, ?_⟩
      rw [heq]
      rcases (show n = 2 * ((n + 1) / 2) - 1 ∨ n = 2 * ((n + 1) / 2) by omega) with hn | hn
      · exact Or.inl ⟨p, hpH, by rw [← hn]⟩
      · exact Or.inr ⟨p, hpH, by rw [← hn]⟩
    obtain ⟨m₀, hm₀⟩ := hcov a₀
    have hclopen : IsClopen (δ ⁻¹' pairK m₀) := by
      refine ⟨?_, (isOpen_pairK m₀).preimage hδ⟩
      rw [← isOpen_compl_iff]
      have hcompl : (δ ⁻¹' pairK m₀)ᶜ = ⋃ (m : ℤ) (_ : m ≠ m₀), δ ⁻¹' pairK m := by
        ext a
        constructor
        · intro ha
          obtain ⟨m, hm⟩ := hcov a
          have hne : m ≠ m₀ := fun h ↦ ha (h ▸ hm)
          exact mem_iUnion₂.mpr ⟨m, hne, hm⟩
        · intro ha hmem
          obtain ⟨m, hne, hm⟩ := mem_iUnion₂.mp ha
          exact disjoint_left.mp (disjoint_pairK hne) hm hmem
      rw [hcompl]
      exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ (isOpen_pairK m).preimage hδ
    have hall : δ ⁻¹' pairK m₀ = univ :=
      hclopen.eq_univ ⟨a₀, hm₀⟩
    have hle : 2 * m₀ ≤ |2 * m₀| := le_abs_self _
    have hge : -|2 * m₀| ≤ 2 * m₀ := neg_abs_le _
    refine ⟨|2 * m₀| + 4, fun a ↦ ?_⟩
    have ha : δ a ∈ pairK m₀ := by
      change a ∈ δ ⁻¹' pairK m₀
      rw [hall]
      trivial
    rcases ha with ⟨p, -, heq⟩ | ⟨p, -, heq⟩
    · rw [← heq]
      exact notMem_tails_of_chart_bound (by omega) (by omega)
    · rw [← heq]
      exact notMem_tails_of_chart_bound (by omega) (by omega)
  · have hcov (a : α) : ∃ m : ℤ, δ a ∈ pairH m := by
      obtain ⟨n, p, heq, hfp⟩ := hchart_of_ord a
      have hpK : p ∉ gluing.K := fun h ↦ hinf ((hsame a).mp (hfp.trans h))
      refine ⟨n / 2, ?_⟩
      rw [heq]
      rcases (show n = 2 * (n / 2) ∨ n = 2 * (n / 2) + 1 by omega) with hn | hn
      · exact Or.inl ⟨p, hpK, by rw [← hn]⟩
      · exact Or.inr ⟨p, hpK, by rw [← hn]⟩
    obtain ⟨m₀, hm₀⟩ := hcov a₀
    have hclopen : IsClopen (δ ⁻¹' pairH m₀) := by
      refine ⟨?_, (isOpen_pairH m₀).preimage hδ⟩
      rw [← isOpen_compl_iff]
      have hcompl : (δ ⁻¹' pairH m₀)ᶜ = ⋃ (m : ℤ) (_ : m ≠ m₀), δ ⁻¹' pairH m := by
        ext a
        constructor
        · intro ha
          obtain ⟨m, hm⟩ := hcov a
          have hne : m ≠ m₀ := fun h ↦ ha (h ▸ hm)
          exact mem_iUnion₂.mpr ⟨m, hne, hm⟩
        · intro ha hmem
          obtain ⟨m, hne, hm⟩ := mem_iUnion₂.mp ha
          exact disjoint_left.mp (disjoint_pairH hne) hm hmem
      rw [hcompl]
      exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ (isOpen_pairH m).preimage hδ
    have hall : δ ⁻¹' pairH m₀ = univ :=
      hclopen.eq_univ ⟨a₀, hm₀⟩
    have hle : 2 * m₀ ≤ |2 * m₀| := le_abs_self _
    have hge : -|2 * m₀| ≤ 2 * m₀ := neg_abs_le _
    refine ⟨|2 * m₀| + 4, fun a ↦ ?_⟩
    have ha : δ a ∈ pairH m₀ := by
      change a ∈ δ ⁻¹' pairH m₀
      rw [hall]
      trivial
    rcases ha with ⟨p, -, heq⟩ | ⟨p, -, heq⟩
    · rw [← heq]
      exact notMem_tails_of_chart_bound (by omega) (by omega)
    · rw [← heq]
      exact notMem_tails_of_chart_bound (by omega) (by omega)

end TopologyByExample.ConnectedLongPlankCorkscrew
