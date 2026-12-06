/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodDowker
public import TopologyByExample.Spaces.LongRay

/-!
# Good's manifold and Prüfer-attached spaces (part 1)

Consolidated module combining the initial manifold carrier, long-ray collar, and plane stage
(`GoodManifoldCarrier`, `GoodManifoldCollar`, `GoodManifoldInitial`).

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## The carrier and filtration for Good's surface -/

noncomputable section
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
end

/-! ## Stretching a bounded long-ray collar -/

noncomputable section
open Set Order Topology

namespace TopologyByExample.GoodManifold

/-- Closed bounded long-ray intervals of positive length have the same order type. -/
theorem nonempty_orderIso_longRay_Icc {c b d : LongRay} (hcb : c < b) (hcd : c < d) :
    Nonempty (Icc c b ≃o Icc c d) := by
  have interval (v : LongRay) (hcv : c < v) : Nonempty (Icc c v ≃o Icc (0 : ℝ) 1) := by
    let a := Order.succ (ofLex v).1
    apply nonempty_orderIso_Icc_of_countable_dense hcv (LongRay.countable_denseSet a)
    intro x y _ hxy hyv
    apply LongRay.exists_mem_denseSet hxy
    exact hyv.trans (LongRay.lt_toLex_succ v).le
  obtain ⟨e⟩ := interval b hcb
  obtain ⟨f⟩ := interval d hcd
  exact ⟨e.trans f.symm⟩

/-- An isomorphism of closed intervals preserves their common left endpoint. -/
theorem intervalIso_left {c b d : LongRay} (hcb : c ≤ b) (hcd : c ≤ d)
    (e : Icc c b ≃o Icc c d) : (e ⟨c, le_rfl, hcb⟩).val = c := by
  apply le_antisymm
  · have h := e.monotone (show (⟨c, le_rfl, hcb⟩ : Icc c b) ≤ e.symm ⟨c, le_rfl, hcd⟩
      from (e.symm _).property.1)
    change (e ⟨c, le_rfl, hcb⟩).val ≤ (e (e.symm ⟨c, le_rfl, hcd⟩)).val at h
    simpa only [OrderIso.apply_symm_apply] using h
  · exact (e _).property.1

/-- An isomorphism of closed intervals preserves their right endpoints. -/
theorem intervalIso_right {c b d : LongRay} (hcb : c ≤ b) (hcd : c ≤ d)
    (e : Icc c b ≃o Icc c d) : (e ⟨b, hcb, le_rfl⟩).val = d := by
  apply le_antisymm
  · exact (e _).property.2
  · have h := e.monotone (show e.symm ⟨d, hcd, le_rfl⟩ ≤ (⟨b, hcb, le_rfl⟩ : Icc c b)
      from (e.symm _).property.2)
    change (e (e.symm ⟨d, hcd, le_rfl⟩)).val ≤ (e ⟨b, hcb, le_rfl⟩).val at h
    simpa only [OrderIso.apply_symm_apply] using h

/-- Extend a closed terminal-interval isomorphism by the identity below its left endpoint. -/
def collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) : Ioo (⊥ : LongRay) d :=
  if h : p.val ≤ c then ⟨p.val, p.property.1, h.trans_lt hcd⟩ else
    ⟨e ⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩,
      hc.trans_le (e _).property.1, by
        have ht := e.strictMono (show (⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩ : Icc c b) <
          ⟨b, hcb.le, le_rfl⟩ from p.property.2)
        change (e ⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩).val <
          (e ⟨b, hcb.le, le_rfl⟩).val at ht
        simpa only [intervalIso_right hcb.le hcd.le e] using ht⟩

/-- The collar map fixes all points below the chosen collar. -/
theorem collarMap_of_le {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) (hp : p.val ≤ c) :
    (collarMap hc hcb hcd e p).val = p.val := by simp [collarMap, hp]

/-- A point strictly inside the changed collar stays strictly above its left endpoint. -/
theorem collarMap_gt {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) (hp : c < p.val) :
    c < (collarMap hc hcb hcd e p).val := by
  simp only [collarMap, not_le.mpr hp, dite_false]
  have h := e.strictMono (show (⟨c, le_rfl, hcb.le⟩ : Icc c b) <
    ⟨p.val, hp.le, p.property.2.le⟩ from hp)
  change (e ⟨c, le_rfl, hcb.le⟩).val < (e ⟨p.val, hp.le, p.property.2.le⟩).val at h
  simpa only [intervalIso_left hcb.le hcd.le e] using h

/-- The extended map is strictly increasing across the unchanged and changed pieces. -/
theorem strictMono_collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : StrictMono (collarMap hc hcb hcd e) := by
  intro p q hpq
  change (collarMap hc hcb hcd e p).val < (collarMap hc hcb hcd e q).val
  by_cases hp : p.val ≤ c
  · rw [collarMap_of_le hc hcb hcd e p hp]
    by_cases hq : q.val ≤ c
    · rw [collarMap_of_le hc hcb hcd e q hq]
      exact hpq
    · exact hp.trans_lt (collarMap_gt hc hcb hcd e q (lt_of_not_ge hq))
  · have hq : ¬q.val ≤ c := not_le.mpr ((lt_of_not_ge hp).trans hpq)
    simp only [collarMap, hp, hq, dite_false]
    exact e.strictMono hpq

/-- The collar map reaches the entire enlarged open initial interval. -/
theorem surjective_collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : Function.Surjective (collarMap hc hcb hcd e) := by
  intro q
  by_cases hq : q.val ≤ c
  · refine ⟨⟨q.val, q.property.1, hq.trans_lt hcb⟩, ?_⟩
    apply Subtype.ext
    exact collarMap_of_le hc hcb hcd e _ hq
  · let r : Icc c b := e.symm ⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩
    have hcr : c < r.val := by
      have h := e.symm.strictMono (show (⟨c, le_rfl, hcd.le⟩ : Icc c d) <
        ⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩ from lt_of_not_ge hq)
      change (e.symm ⟨c, le_rfl, hcd.le⟩).val < r.val at h
      simpa only [intervalIso_left hcd.le hcb.le e.symm] using h
    have hrb : r.val < b := by
      have h := e.symm.strictMono (show (⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩ :
        Icc c d) < ⟨d, hcd.le, le_rfl⟩ from q.property.2)
      change r.val < (e.symm ⟨d, hcd.le, le_rfl⟩).val at h
      simpa only [intervalIso_right hcd.le hcb.le e.symm] using h
    refine ⟨⟨r.val, hc.trans hcr, hrb⟩, ?_⟩
    apply Subtype.ext
    simp only [collarMap, not_le.mpr hcr, dite_false]
    exact congrArg Subtype.val (e.apply_symm_apply _)

/-- The collar stretch as an order isomorphism of open initial intervals. -/
def collarOrderIso {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : Ioo (⊥ : LongRay) b ≃o Ioo (⊥ : LongRay) d :=
  StrictMono.orderIsoOfSurjective (collarMap hc hcb hcd e)
    (strictMono_collarMap hc hcb hcd e) (surjective_collarMap hc hcb hcd e)

end TopologyByExample.GoodManifold
end

/-! ## The actual initial plane stage -/

noncomputable section
open Set Order Topology TopologicalSpace Prod.Lex

namespace TopologyByExample.GoodManifold

/-- The horizontal interval of the zero stage. -/
abbrev InitialHorizontal := Ioo (⊥ : LongRay) (cut (next zero))

/-- The upper cut of the zero stage is the first successor ordinal. -/
theorem cut_next_zero : cut (next zero) = toLex (Order.succ (⊥ : TopologyByExample.OmegaOne),
    icoZero) := by
  simp only [cut, next, zero, OrderIso.apply_symm_apply, LongRay.ofOmegaOne]

/-- The usual unit interval inserted horizontally into the first long-ray band. -/
def initialHorizontalMap (t : Ioo (0 : ℝ) 1) : InitialHorizontal :=
  ⟨toLex (⊥, ⟨t.val, t.property.1.le, t.property.2⟩),
    toLex_lt_toLex.2 (Or.inr ⟨rfl, t.property.1⟩), by
      rw [cut_next_zero]
      exact toLex_lt_toLex.2 (Or.inl (Order.lt_succ _))⟩

/-- The horizontal insertion is strictly increasing. -/
theorem strictMono_initialHorizontalMap : StrictMono initialHorizontalMap := by
  intro s t hst
  exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hst⟩)

/-- Every point in the first long-ray band has zeroth ordinal coordinate. -/
theorem initialHorizontal_first (p : InitialHorizontal) : (ofLex p.val).1 = ⊥ := by
  have hp : p.val < toLex (Order.succ (⊥ : TopologyByExample.OmegaOne), icoZero) := by
    simpa only [cut_next_zero] using p.property.2
  obtain ⟨⟨a, t⟩, he⟩ := toLex.surjective p.val
  rw [← he] at hp ⊢
  rcases toLex_lt_toLex.1 hp with ha | ⟨_, ht⟩
  · exact le_antisymm (Order.lt_succ_iff.1 ha) bot_le
  · exact (not_lt_of_ge (icoZero_le t) ht).elim

/-- The first long-ray band is order-isomorphic to the open unit interval. -/
def initialHorizontalIso : Ioo (0 : ℝ) 1 ≃o InitialHorizontal :=
  StrictMono.orderIsoOfSurjective initialHorizontalMap strictMono_initialHorizontalMap (by
    intro p
    have hp0 : 0 < ((ofLex p.val).2 : ℝ) := by
      have hp := p.property.1
      obtain ⟨⟨a, t⟩, he⟩ := toLex.surjective p.val
      have ha : a = ⊥ := by simpa only [← he, ofLex_toLex] using initialHorizontal_first p
      rw [← he, ha] at hp ⊢
      rcases toLex_lt_toLex.1 hp with h | ⟨_, h⟩
      · exact (lt_irrefl _ h).elim
      · exact h
    refine ⟨⟨((ofLex p.val).2 : ℝ), hp0, (ofLex p.val).2.property.2⟩, ?_⟩
    apply Subtype.ext
    apply ofLex.injective
    apply Prod.ext
    · exact (initialHorizontal_first p).symm
    · exact Subtype.ext rfl)

/-- The open unit interval identified with the real line. -/
def openUnitHomeomorph : Ioo (0 : ℝ) 1 ≃ₜ ℝ :=
  SeparatedRealSubsets.intervalReal 0 1 zero_lt_one

/-- The initial carrier with its explicitly specified topology. -/
def InitialStage := stage zero

/-- The initial carrier is exactly the product of its two open intervals. -/
def initialStageEquiv : InitialStage ≃ (InitialHorizontal × Ioo (0 : ℝ) 1) where
  toFun p := by
    obtain ⟨p, hp⟩ := p
    cases p with
    | inl p => exact (⟨p.1.val, p.1.property, hp⟩, p.2)
    | inr p => exact (not_le_of_gt p.1.property hp).elim
  invFun p := ⟨stripPoint (⟨p.1.val, p.1.property.1⟩, p.2), p.1.property.2⟩
  left_inv p := by
    obtain ⟨p, hp⟩ := p
    cases p with
    | inl p => rfl
    | inr p => exact (not_le_of_gt p.1.property hp).elim
  right_inv p := rfl

instance : TopologicalSpace InitialStage :=
  TopologicalSpace.induced initialStageEquiv inferInstance

/-- The actual plane chart for the zero stage. -/
def initialChart : InitialStage ≃ₜ (ℝ × ℝ) :=
  (initialStageEquiv.toHomeomorphOfIsInducing ⟨rfl⟩).trans
    ((initialHorizontalIso.symm.toHomeomorph.trans openUnitHomeomorph).prodCongr openUnitHomeomorph)

/-- The horizontal first band as an open subspace of the open long ray. -/
def initialHorizontalInRay (p : InitialHorizontal) : OpenLongRay :=
  ⟨p.val, p.property.1⟩

/-- The initial horizontal topology is the existing long-ray topology. -/
theorem isOpenEmbedding_initialHorizontalInRay : IsOpenEmbedding initialHorizontalInRay :=
  IsOpenEmbedding.of_comp _ isOpen_Ioi.isOpenEmbedding_subtypeVal
    (show IsOpenEmbedding (Subtype.val : InitialHorizontal → LongRay) from
      isOpen_Ioo.isOpenEmbedding_subtypeVal)

/-- The initial stage's inclusion in the original strip. -/
def initialToStrip (p : InitialStage) : Strip :=
  (initialHorizontalInRay (initialStageEquiv p).1, (initialStageEquiv p).2)

/-- The specified initial topology agrees with the original open strip. -/
theorem isOpenEmbedding_initialToStrip : IsOpenEmbedding initialToStrip :=
  (isOpenEmbedding_initialHorizontalInRay.prodMap IsOpenEmbedding.id).comp
    (initialStageEquiv.toHomeomorphOfIsInducing ⟨rfl⟩).isOpenEmbedding

/-- The initial strip inclusion is the identity on the original carrier. -/
theorem stripPoint_initialToStrip (p : InitialStage) : stripPoint (initialToStrip p) = p.val := by
  obtain ⟨p, hp⟩ := p
  cases p with
  | inl p => rfl
  | inr p => exact (not_le_of_gt p.1.property hp).elim

/-- The collapse map is continuous on the explicitly constructed initial stage. -/
theorem continuous_initialBlowdown : Continuous (fun p : InitialStage ↦ blowdown p.val) := by
  let f : Strip → LongRay × Ioc (0 : ℝ) 1 := fun p ↦
    (p.1.val, ⟨p.2.val, p.2.property.1, p.2.property.2.le⟩)
  have hf : Continuous f := (continuous_subtypeVal.comp continuous_fst).prodMk
    ((continuous_subtypeVal.comp continuous_snd).subtype_mk _)
  convert hf.comp isOpenEmbedding_initialToStrip.continuous using 1
  funext p
  rw [← stripPoint_initialToStrip p]
  rfl

end TopologyByExample.GoodManifold
end
