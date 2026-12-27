/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.Frame

/-!
# The order of a finite support iteration

The conditions of a stage of a finite support iteration are preordered, and the restrictions to an
earlier stage are conditions of that stage.

* `FSFrame.mem_le_iff`: the recursive description of the order.
* `FSFrame.poset`: the stages of the iteration given by a sequence of names.
* `FSFrame.iter_compat_of_le_restrict`: a condition of an earlier stage below the restriction of `p`
  is compatible with `p`.
* `FSFrame.iter_generic_restrict`: a generic filter gives generic filters of the earlier stages.
* `FSFrame.iter_generic_extend`: a generic filter of a stage extends to later stages.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace FSFrame

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M)

theorem restrict_mem_conds {α β p : ZFSet.{u}} (hαM : α ∈ M) (hβM : β ∈ M)
    (_hβSub : β ⊆ α) (hp : p ∈ I.conds α) : restrict p β ∈ I.conds β := by
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (I.mem_conds hαM).mp hp
  have hrM : restrict p β ∈ M := restrict_mem hpM hβM
  refine (I.mem_conds hβM).mpr ⟨hrM, fun z hz => ?_, isFunction_restrict hpFn, ?_⟩
  · obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hγβ, (ZFSet.pair_mem_prod.mp (hpSub hzp)).2⟩
  · exact isFiniteIn_of_subset (dom_mem hrM) (dom_mem hpM)
      (fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1) hpFin

theorem restrict_eq_self {α p : ZFSet.{u}} (hαM : α ∈ M) (hp : p ∈ I.conds α) :
    restrict p α = p := by
  have hpSub := ((I.mem_conds hαM).mp hp).2.1
  ext z; constructor
  · intro hz; exact (mem_restrict.mp hz).1
  · intro hz
    obtain ⟨γ, hγ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
    exact mem_restrict.mpr ⟨hz, γ, hγ, ξ, rfl⟩

/-- Unfolding characterization of `pair p q ∈ I.le book α`. -/
theorem mem_le_iff {book α p q : ZFSet.{u}}
    (hαSub : α ⊆ I.L) (hαM : α ∈ M) :
    ZFSet.pair p q ∈ I.le book α ↔
      p ∈ I.conds α ∧ q ∈ I.conds α ∧ dom q ⊆ dom p ∧
      ∀ β ∈ dom q,
        I.Good β (I.le book β) (apply book β) →
        FSNameMem (I.conds β) (I.le book β) (apply book β)
          (restrict p β) (apply p β) (apply q β) := by
  unfold le
  rw [wfRec_eq]; dsimp only [step]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, p', q', hpq, hpα, hqα, hdomSub, hCond⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    refine ⟨hpα, hqα, hdomSub, fun β hβq hGood => ?_⟩
    have hβα : β ∈ α := ((I.mem_conds_iff hαM I.L_mem hαSub).mp hqα).2 hβq
    have hApp : apply (wfRecGraph (I.step book) α) β = wfRec (I.step book) β :=
      apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
    rw [← hApp]; exact hCond β hβq (hApp ▸ hGood)
  · rintro ⟨hpα, hqα, hdomSub, hCond⟩
    refine ⟨⟨I.conds_mono hαM I.L_mem hαSub hpα,
      I.conds_mono hαM I.L_mem hαSub hqα⟩,
      p, q, rfl, hpα, hqα, hdomSub, fun β hβq hGood => ?_⟩
    have hβα : β ∈ α := ((I.mem_conds_iff hαM I.L_mem hαSub).mp hqα).2 hβq
    have hApp : apply (wfRecGraph (I.step book) α) β = wfRec (I.step book) β :=
      apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
    rw [hApp]; exact hCond β hβq (hApp ▸ hGood)

/-- Reflexivity and transitivity of `I.le book α` and restriction monotonicity, proved
simultaneously by transfinite induction on `α ∈ insert L L`. -/
theorem le_preorder_and_restrict {book : ZFSet.{u}} :
    ∀ α ∈ insert I.L I.L,
      (∀ p ∈ I.conds α, ZFSet.pair p p ∈ I.le book α) ∧
      (∀ p q r, ZFSet.pair p q ∈ I.le book α → ZFSet.pair q r ∈ I.le book α →
        ZFSet.pair p r ∈ I.le book α) ∧
      (∀ β ∈ α, ∀ p q, ZFSet.pair p q ∈ I.le book α →
        ZFSet.pair (restrict p β) (restrict q β) ∈ I.le book β) := by
  have hω2M : I.L ∈ M := I.L_mem
  have hω2Ord : ZFSet.IsOrdinal I.L := I.L_ord
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => γ ∈ insert I.L I.L →
      (∀ p ∈ I.conds γ, ZFSet.pair p p ∈ I.le book γ) ∧
      (∀ p q r, ZFSet.pair p q ∈ I.le book γ → ZFSet.pair q r ∈ I.le book γ →
        ZFSet.pair p r ∈ I.le book γ) ∧
      (∀ β ∈ γ, ∀ p q, ZFSet.pair p q ∈ I.le book γ →
        ZFSet.pair (restrict p β) (restrict q β) ∈ I.le book β)) α (fun α ih hα => ?_) hα
  have hαSub := I.stage_subset hα
  have hαM := I.stage_mem hα
  have hαOrd := I.ordinal hα
  have hRestr : ∀ β ∈ α, ∀ p q, ZFSet.pair p q ∈ I.le book α →
      ZFSet.pair (restrict p β) (restrict q β) ∈ I.le book β := by
    intro β hβα p q hpq
    obtain ⟨hpα, hqα, hdomSub, hCond⟩ := (I.mem_le_iff hαSub hαM).mp hpq
    have hβ2 : β ∈ I.L := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSub : β ⊆ I.L := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    rw [I.mem_le_iff hβSub hβM]
    refine ⟨I.restrict_mem_conds hαM hβM hβSubα hpα, I.restrict_mem_conds hαM hβM hβSubα hqα,
      fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · rw [dom_restrict] at hγ ⊢
      exact ZFSet.mem_inter.mpr ⟨hdomSub (ZFSet.mem_inter.mp hγ).1, (ZFSet.mem_inter.mp hγ).2⟩
    · rw [dom_restrict] at hγ
      obtain ⟨hγq, hγβ⟩ := ZFSet.mem_inter.mp hγ
      have hγSubβ : γ ⊆ β := fun δ hδ => (hω2Ord.mem hβ2).isTransitive _ hγβ hδ
      rw [restrict_restrict_of_subset hγSubβ,
        apply_restrict ((I.mem_conds hαM).mp hpα).2.2.1 (hdomSub hγq) hγβ,
        apply_restrict ((I.mem_conds hαM).mp hqα).2.2.1 hγq hγβ]
      exact hCond γ hγq hGood
  have hRefl : ∀ p ∈ I.conds α, ZFSet.pair p p ∈ I.le book α := by
    intro p hpα
    rw [I.mem_le_iff hαSub hαM]
    refine ⟨hpα, hpα, fun _ h => h, fun β hβp hGood => ?_⟩
    have hβα : β ∈ α := ((I.mem_conds_iff hαM hω2M hαSub).mp hpα).2 hβp
    have hβ2 : β ∈ I.L := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSub : β ⊆ I.L := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    have hpβ : restrict p β ∈ I.conds β := I.restrict_mem_conds hαM hβM hβSubα hpα
    have hξ1 : apply p β ∈ I.W := (ZFSet.pair_mem_prod.mp
      (((I.mem_conds hαM).mp hpα).2.1
        (pair_apply_mem ((I.mem_conds hαM).mp hpα).2.2.1 hβp))).2
    have h0le : ZFSet.pair (restrict p β) ∅ ∈ I.le book β := by
      rw [I.mem_le_iff hβSub hβM]
      refine ⟨hpβ, I.empty_mem_conds hβM, fun _ h => ?_, fun _ h => ?_⟩
      · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
      · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
    exact fsNameMem_of_le (ih β hβα (ZFSet.mem_insert_of_mem _ hβ2)).2.1 h0le
      ((I.good_preorder hGood).1 (apply p β) hξ1)
  have hTrans : ∀ p q r, ZFSet.pair p q ∈ I.le book α →
      ZFSet.pair q r ∈ I.le book α → ZFSet.pair p r ∈ I.le book α := by
    intro p q r hpq hqr
    obtain ⟨hpα, hqα, hdpq, hCpq⟩ := (I.mem_le_iff hαSub hαM).mp hpq
    obtain ⟨_, hrα, hdqr, hCqr⟩ := (I.mem_le_iff hαSub hαM).mp hqr
    rw [I.mem_le_iff hαSub hαM]
    refine ⟨hpα, hrα, fun γ hγ => hdpq (hdqr hγ), fun β hβr hGood => ?_⟩
    have hβq : β ∈ dom q := hdqr hβr
    have hβp : β ∈ dom p := hdpq hβq
    have hβα : β ∈ α := ((I.mem_conds_iff hαM hω2M hαSub).mp hrα).2 hβr
    have hβ2 : β ∈ I.L := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    have hpβ : restrict p β ∈ I.conds β := I.restrict_mem_conds hαM hβM hβSubα hpα
    have hξp := (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hpα).2.1
      (pair_apply_mem ((I.mem_conds hαM).mp hpα).2.2.1 hβp))).2
    have hξq := (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hqα).2.1
      (pair_apply_mem ((I.mem_conds hαM).mp hqα).2.2.1 hβq))).2
    have hξr := (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hrα).2.1
      (pair_apply_mem ((I.mem_conds hαM).mp hrα).2.2.1 hβr))).2
    have h1 := hCpq β hβq hGood
    have h2 := fsNameMem_of_le (ih β hβα (ZFSet.mem_insert_of_mem _ hβ2)).2.1
      (hRestr β hβα p q hpq) (hCqr β hβr hGood)
    exact (I.good_preorder hGood).2.2 (restrict p β) hpβ (apply p β) hξp (apply q β) hξq
      (apply r β) hξr h1 h2
  exact ⟨hRefl, hTrans, hRestr⟩

/-- Every condition is below the empty condition. -/
theorem le_empty {book α p : ZFSet.{u}} (hα : α ∈ insert I.L I.L) (hp : p ∈ I.conds α) :
    ZFSet.pair p ∅ ∈ I.le book α := by
  rw [I.mem_le_iff (I.stage_subset hα) (I.stage_mem hα)]
  exact ⟨hp, I.empty_mem_conds (I.stage_mem hα), fun _ h ↦ by simp [mem_dom] at h,
    fun _ h ↦ by simp [mem_dom] at h⟩

/-- The stage `α ≤ L` of the iteration as a forcing poset. -/
def poset (book : ZFSet.{u}) (hBookM : book ∈ M) (_hBookFunc : ZFSet.IsFunc I.L I.names book)
    (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L) : ForcingPoset M where
  P := I.conds α
  le := I.le book α
  one := ∅
  P_mem := I.conds_mem (I.stage_mem hα)
  le_mem := I.le_mem hBookM hα
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := I.empty_mem_conds (I.stage_mem hα)
  le_subset := fun pr hpr => by
    unfold le at hpr; rw [wfRec_eq] at hpr
    obtain ⟨_, p, q, rfl, hp, hq, _⟩ := ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl := (I.le_preorder_and_restrict (book := book) α hα).1
  le_trans := fun p q r => (I.le_preorder_and_restrict (book := book) α hα).2.1 p q r
  le_one := fun _ hp => I.le_empty hα hp

theorem iter_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) (hpq : ZFSet.pair p q ∈ I.le book α) :
    ZFSet.pair (restrict p β) (restrict q β) ∈ I.le book β := by
  have hω2Ord := I.L_ord
  have hαOrd := I.ordinal hα
  have hβOrd := I.ordinal hβ
  have hαM := I.stage_mem hα
  have hαSub := I.stage_subset hα
  rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hαOrd with hlt | rfl | hgt
  · exact (I.le_preorder_and_restrict (book := book) α hα).2.2 β hlt p q hpq
  · obtain ⟨hp, hq, _⟩ := (I.mem_le_iff hαSub hαM).mp hpq
    rw [I.restrict_eq_self hαM hp, I.restrict_eq_self hαM hq]
    exact hpq
  · exact (ZFSet.mem_irrefl α (hβSubα hgt)).elim

theorem iter_le_iff_of_mem {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) (hp : p ∈ I.conds β) (hq : q ∈ I.conds β) :
    ZFSet.pair p q ∈ I.le book α ↔ ZFSet.pair p q ∈ I.le book β := by
  have hαM := I.stage_mem hα
  have hβM := I.stage_mem hβ
  have hαSub := I.stage_subset hα
  have hβSub : β ⊆ I.L := fun γ hγ => hαSub (hβSubα hγ)
  rw [I.mem_le_iff hαSub hαM, I.mem_le_iff hβSub hβM]
  exact ⟨fun ⟨_, _, h1, h2⟩ => ⟨hp, hq, h1, h2⟩,
    fun ⟨_, _, h1, h2⟩ =>
      ⟨I.conds_mono hβM hαM hβSubα hp, I.conds_mono hβM hαM hβSubα hq, h1, h2⟩⟩

/-- Amalgamation / complete-embedding lemma: if `p ∈ P_α`, `q ∈ P_β` (`β ⊆ α`), and
`q ≤_β restrict p β`, then `r := q ∪ (p \ restrict p β) ∈ P_α` satisfies `restrict r β = q`,
`r ≤_α q`, and `r ≤_α p`. -/
theorem iter_compat_of_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) (hp : p ∈ I.conds α) (hq : q ∈ I.conds β)
    (hqle : ZFSet.pair q (restrict p β) ∈ I.le book β) :
    let r := q ∪ (p \ restrict p β)
    r ∈ I.conds α ∧ restrict r β = q ∧
      ZFSet.pair r q ∈ I.le book α ∧ ZFSet.pair r p ∈ I.le book α := by
  have hω2M : I.L ∈ M := I.L_mem
  have hω2Ord : ZFSet.IsOrdinal I.L := I.L_ord
  have hαM := I.stage_mem hα
  have hβM := I.stage_mem hβ
  have hαSub := I.stage_subset hα
  have hβSub : β ⊆ I.L := fun γ hγ => hαSub (hβSubα hγ)
  have hβOrd := I.ordinal hβ
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (I.mem_conds hαM).mp hp
  obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (I.mem_conds hβM).mp hq
  let r := q ∪ (p \ restrict p β)
  have hrM : r ∈ M :=
    TransitiveModel.union_mem hqM (TransitiveModel.sdiff_mem hpM (restrict_mem hpM hβM))
  have hrSub : r ⊆ ZFSet.prod α I.W := fun z hz => by
    rcases ZFSet.mem_union.mp hz with hzq | hzs
    · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hqSub hzq)
      exact ZFSet.pair_mem_prod.mpr ⟨hβSubα hγ, hξ⟩
    · exact hpSub (ZFSet.mem_sdiff.mp hzs).1
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => by
      obtain ⟨γ, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hz); exact ⟨γ, ξ, rfl⟩,
      fun γ ξ₁ ξ₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1q | h1s <;> rcases ZFSet.mem_union.mp h2 with h2q | h2s
    · exact hqFn.2 γ ξ₁ ξ₂ h1q h2q
    · have hγβ := (ZFSet.pair_mem_prod.mp (hqSub h1q)).1
      exact ((ZFSet.mem_sdiff.mp h2s).2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h2s).1, γ, hγβ, ξ₂, rfl⟩)).elim
    · have hγβ := (ZFSet.pair_mem_prod.mp (hqSub h2q)).1
      exact ((ZFSet.mem_sdiff.mp h1s).2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h1s).1, γ, hγβ, ξ₁, rfl⟩)).elim
    · exact hpFn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1s).1 (ZFSet.mem_sdiff.mp h2s).1
  have hrDomSub : dom r ⊆ dom q ∪ dom p := fun γ hγ => by
    obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
    rcases ZFSet.mem_union.mp hγξ with h | h
    · exact ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ, h⟩))
    · exact ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨ξ, (ZFSet.mem_sdiff.mp h).1⟩))
  have hrDom : r ∈ I.conds α :=
    (I.mem_conds hαM).mpr ⟨hrM, hrSub, hrFn,
      isFiniteIn_of_subset (dom_mem hrM) (TransitiveModel.union_mem (dom_mem hqM) (dom_mem hpM))
        hrDomSub (isFiniteIn_union (dom_mem hqM) (dom_mem hpM) hqFin hpFin)⟩
  have hRestrR : restrict r β = q := by
    ext z; constructor
    · intro hz
      obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_union.mp hzr with hzq | hzs
      · exact hzq
      · exact ((ZFSet.mem_sdiff.mp hzs).2
          (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp hzs).1, γ, hγβ, ξ, rfl⟩)).elim
    · intro hzq
      obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hqSub hzq)
      exact mem_restrict.mpr ⟨ZFSet.mem_union.mpr (Or.inl hzq), γ, hγβ, ξ, rfl⟩
  have hrq : ZFSet.pair r q ∈ I.le book α := by
    rw [I.mem_le_iff hαSub hαM]
    refine ⟨hrDom, I.conds_mono hβM hαM hβSubα hq, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
      exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩
    · have hγβ : γ ∈ β := ((I.mem_conds_iff hβM hω2M hβSub).mp hq).2 hγ
      have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
      have hrEq : restrict r γ = restrict q γ := by
        rw [← restrict_restrict_of_subset hγSubβ, hRestrR]
      have hAppEq : apply r γ = apply q γ := by
        rw [← apply_restrict hrFn (by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
          exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩) hγβ, hRestrR]
      rw [hrEq, hAppEq]
      have hqq := (I.le_preorder_and_restrict (book := book) β hβ).1 q hq
      exact ((I.mem_le_iff hβSub hβM).mp hqq).2.2.2 γ hγ hGood
  have hrp : ZFSet.pair r p ∈ I.le book α := by
    rw [I.mem_le_iff hαSub hαM]
    have hdomq : dom (restrict p β) ⊆ dom q := ((I.mem_le_iff hβSub hβM).mp hqle).2.2.1
    refine ⟨hrDom, hp, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · by_cases hγβ : γ ∈ β
      · have hγq : γ ∈ dom q := hdomq (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩)
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγq
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩
      · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
        refine mem_dom.mpr
          ⟨ξ, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => ?_⟩))⟩
        obtain ⟨_, γ', hγ'β, ξ', hEq⟩ := mem_restrict.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β
    · by_cases hγβ : γ ∈ β
      · have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
        have hγrp : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
        have hγq : γ ∈ dom q := hdomq hγrp
        have hrEq : restrict r γ = restrict q γ := by
          rw [← restrict_restrict_of_subset hγSubβ, hRestrR]
        have hAppR : apply r γ = apply q γ := by
          rw [← apply_restrict hrFn (by
            obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγq
            exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩) hγβ, hRestrR]
        have hAppP : apply p γ = apply (restrict p β) γ :=
          (apply_restrict hpFn hγ hγβ).symm
        rw [hrEq, hAppR, hAppP]
        exact ((I.mem_le_iff hβSub hβM).mp hqle).2.2.2 γ hγrp hGood
      · have hγα : γ ∈ α := ((I.mem_conds_iff hαM hω2M hαSub).mp hp).2 hγ
        have hγ2 : γ ∈ I.L := hαSub hγα
        have hγOrd : ZFSet.IsOrdinal γ := hω2Ord.mem hγ2
        have hβSubγ : β ⊆ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with hlt | rfl | hgt
          · exact fun δ hδ => hγOrd.isTransitive _ hlt hδ
          · exact fun _ h => h
          · exact (hγβ hgt).elim
        have hγM : γ ∈ M := TransitiveModel.trans hω2M hγ2
        have hγSub : γ ⊆ I.L := fun δ hδ => hω2Ord.isTransitive _ hγ2 hδ
        have hγSubα : γ ⊆ α := fun δ hδ =>
          (by
            rcases ZFSet.mem_insert_iff.mp hα with rfl | h
            · exact hω2Ord
            · exact hω2Ord.mem h : ZFSet.IsOrdinal α).isTransitive _ hγα hδ
        have hAppEq : apply r γ = apply p γ := by
          have hγξ := pair_apply_mem hpFn hγ
          have hMemR : ZFSet.pair γ (apply p γ) ∈ r :=
            ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
              obtain ⟨_, γ', hγ'β, _, hEq⟩ := mem_restrict.mp h
              obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β⟩))
          exact apply_eq_of_mem hrFn hMemR
        rw [hAppEq]
        have hξ1 := (ZFSet.pair_mem_prod.mp (hpSub (pair_apply_mem hpFn hγ))).2
        have hrγ : restrict r γ ∈ I.conds γ := I.restrict_mem_conds hαM hγM hγSubα hrDom
        have h0le : ZFSet.pair (restrict r γ) ∅ ∈ I.le book γ := by
          rw [I.mem_le_iff hγSub hγM]
          refine ⟨hrγ, I.empty_mem_conds hγM, fun _ h => ?_, fun _ h => ?_⟩
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
        exact fsNameMem_of_le
          (I.le_preorder_and_restrict (book := book) γ
            (ZFSet.mem_insert_of_mem _ hγ2)).2.1 h0le ((I.good_preorder hGood).1 (apply p γ) hξ1)
  exact ⟨hrDom, hRestrR, hrq, hrp⟩

/-- Restricting an `M`-generic filter `G` on `P_α` to `P_β` (`β ⊆ α`) yields an `M`-generic filter
`G ∩ P_β` on `P_β`. -/
theorem iter_generic_restrict {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hBookM hBookFunc α hα) G) :
    IsGeneric (I.poset book hBookM hBookFunc β hβ)
      { p | p ∈ G ∧ p ∈ I.conds β } := by
  have hβM := I.stage_mem hβ
  have hαM := I.stage_mem hα
  let Pα := I.poset book hBookM hBookFunc α hα
  let Pβ := I.poset book hBookM hBookFunc β hβ
  refine ⟨⟨fun p hp => hp.2, ⟨hG.toIsFilter.one_mem, Pβ.one_mem_P⟩, ?_, ?_⟩, ?_⟩
  · intro p q hp hqP hle
    refine ⟨hG.toIsFilter.upward hp.1 (I.conds_mono hβM hαM hβSubα hqP)
      ((I.iter_le_iff_of_mem hα hβ hβSubα hp.2 hqP).mpr hle), hqP⟩
  · intro p q hp hq
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.toIsFilter.directed hp.1 hq.1
    have hrα : r ∈ I.conds α := hG.toIsFilter.subset hrG
    have hαSub := I.stage_subset hα
    have hrβ : restrict r β ∈ I.conds β := I.restrict_mem_conds hαM hβM hβSubα hrα
    have hrrβ : Pα.Le r (restrict r β) := by
      rw [ForcingPoset.Le]; change ZFSet.pair r (restrict r β) ∈ I.le book α
      rw [I.mem_le_iff hαSub hαM]
      refine ⟨hrα, I.conds_mono hβM hαM hβSubα hrβ,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hGood => ?_⟩
      obtain ⟨hγr, hγβ⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((I.mem_conds hαM).mp hrα).2.2.1 hγr hγβ]
      exact ((I.mem_le_iff hαSub hαM).mp (Pα.le_refl r hrα)).2.2.2 γ hγr hGood
    refine ⟨restrict r β,
      ⟨hG.toIsFilter.upward hrG (I.conds_mono hβM hαM hβSubα hrβ) hrrβ, hrβ⟩, ?_, ?_⟩
    · have h1 := I.iter_le_restrict hα hβ hβSubα hrp
      rwa [I.restrict_eq_self hβM hp.2] at h1
    · have h2 := I.iter_le_restrict hα hβ hβSubα hrq
      rwa [I.restrict_eq_self hβM hq.2] at h2
  · intro D hDM hDDense
    -- Lift `D ⊆ P_β` to `D' := { p ∈ P_α | restrict p β ∈ D } ∈ M`, dense in `P_α`.
    let D' := ZFSet.sep (fun p => restrict p β ∈ D) (I.conds α)
    have hD'M : D' ∈ M := by
      have hd : Definable1 M fun p ↦ restrict p β ∈ D := by zfdef
      exact sep_mem_of_definable hd (I.conds_mem hαM)
    have hD'Dense : Pα.IsDense D' := by
      intro p hp
      obtain ⟨q, hqD, hqle⟩ := hDDense (restrict p β) (I.restrict_mem_conds hαM hβM hβSubα hp)
      have hqβ : q ∈ I.conds β := hqle.mem_left
      obtain ⟨hrα, hRestrR, _, hrp⟩ := I.iter_compat_of_le_restrict hα hβ hβSubα hp hqβ hqle
      exact ⟨q ∪ (p \ restrict p β), ZFSet.mem_sep.mpr ⟨hrα, by rw [hRestrR]; exact hqD⟩, hrp⟩
    obtain ⟨p, hpG, hpD'⟩ := hG.meets_dense D' hD'M hD'Dense
    obtain ⟨hpα, hRestrD⟩ := ZFSet.mem_sep.mp hpD'
    have hrβ : restrict p β ∈ I.conds β := I.restrict_mem_conds hαM hβM hβSubα hpα
    have hαSub := I.stage_subset hα
    have hprβ : Pα.Le p (restrict p β) := by
      rw [ForcingPoset.Le]; change ZFSet.pair p (restrict p β) ∈ I.le book α
      rw [I.mem_le_iff hαSub hαM]
      refine ⟨hpα, I.conds_mono hβM hαM hβSubα hrβ,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hGood => ?_⟩
      obtain ⟨hγp, hγβ⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((I.mem_conds hαM).mp hpα).2.2.1 hγp hγβ]
      exact ((I.mem_le_iff hαSub hαM).mp (Pα.le_refl p hpα)).2.2.2 γ hγp hGood
    exact ⟨restrict p β,
      ⟨hG.toIsFilter.upward hpG (I.conds_mono hβM hαM hβSubα hrβ) hprβ, hrβ⟩, hRestrD⟩

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M) {book α β : ZFSet.{u}}
  (hb : book ∈ M) (hbf : ZFSet.IsFunc I.L I.names book)
  {hα : α ∈ insert I.L I.L} {hβ : β ∈ insert I.L I.L}

/-- Below a condition whose restriction belongs to a generic filter, each dense set of the later
stage has a member whose restriction belongs to the filter. -/
theorem exists_mem_dense_of_restrict (hs : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hb hbf β hβ) K) {q D : ZFSet.{u}} (hq : q ∈ I.conds α)
    (hqK : restrict q β ∈ K) (hD : D ∈ M) (hd : (I.poset book hb hbf α hα).IsDense D) :
    ∃ r ∈ D, (I.poset book hb hbf α hα).Le r q ∧ restrict r β ∈ K := by
  let P := I.poset book hb hbf α hα
  let Q := I.poset book hb hbf β hβ
  have hαM := I.stage_mem hα
  have hβM := I.stage_mem hβ
  have hqM : q ∈ M := trans (I.conds_mem hαM) hq
  let E := ZFSet.sep (fun u ↦ (∃ r ∈ D, P.Le r q ∧ Q.Le u (restrict r β)) ∨
    ∀ v ∈ Q.P, ¬ (Q.Le v u ∧ Q.Le v (restrict q β))) Q.P
  have hE : E ∈ M := by
    have hP := definable_le P
    have hQ := definable_le Q
    have hQP := Q.P_mem
    have h : Definable1 M fun u ↦ (∃ r ∈ D, P.Le r q ∧ Q.Le u (restrict r β)) ∨
      ∀ v ∈ Q.P, ¬ (Q.Le v u ∧ Q.Le v (restrict q β)) := by zfdef [hP, hQ]
    exact sep_mem_of_definable h hQP
  obtain ⟨u, huK, hu⟩ := hK.meets_dense E hE fun w hw ↦ by
    by_cases h : ∃ v ∈ Q.P, Q.Le v w ∧ Q.Le v (restrict q β)
    · obtain ⟨v, hv, hvw, hvq⟩ := h
      obtain ⟨h1, h2, -, h3⟩ := I.iter_compat_of_le_restrict hα hβ hs hq hv hvq
      obtain ⟨r, hr, hrq⟩ := hd _ h1
      have hr' := I.restrict_mem_conds hαM hβM hs hrq.mem_left
      have h4 := I.iter_le_restrict hα hβ hs hrq
      rw [h2] at h4
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hr', .inl ⟨r, hr, P.le_trans hrq h3, Q.le_refl _ hr'⟩⟩,
        Q.le_trans h4 hvw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr fun v hv h' ↦ h ⟨v, hv, h'⟩⟩, Q.le_refl w hw⟩
  obtain ⟨hu, ⟨r, hr, hrq, hur⟩ | h⟩ := ZFSet.mem_sep.mp hu
  · exact ⟨r, hr, hrq, hK.upward huK (I.restrict_mem_conds hαM hβM hs hrq.mem_left) hur⟩
  · obtain ⟨v, hv, h'⟩ := hK.directed huK hqK
    exact (h v (hK.subset hv) h').elim

end

/-- Every generic filter `K` on the stage `β ≤ α` extends to a generic filter on the stage `α` that
contains a given condition whose restriction belongs to `K`. -/
theorem iter_generic_extend (M : CTM.{u}) (I : FSFrame M.carrier) {book α β p₀ : ZFSet.{u}}
    (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book) (hα : α ∈ insert I.L I.L)
    (hβ : β ∈ insert I.L I.L) (hs : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hb hbf β hβ) K) (hp₀ : p₀ ∈ I.conds α)
    (hp₀K : restrict p₀ β ∈ K) :
    ∃ K' : Set ZFSet.{u}, IsGeneric (I.poset book hb hbf α hα) K' ∧ p₀ ∈ K' ∧
      {p | p ∈ K' ∧ p ∈ I.conds β} = K := by
  let P := I.poset book hb hbf α hα
  let Q := I.poset book hb hbf β hβ
  let N := M.extend Q hK
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension Q hK.one_mem
  have hαM := I.stage_mem hα
  have hβM := I.stage_mem hβ
  have hKN : genericSet Q K ∈ N.carrier := genericSet_mem_genericExtension Q hK.toIsFilter
  let R := ZFSet.sep (fun p ↦ restrict p β ∈ genericSet Q K) P.P
  have hR {p : ZFSet.{u}} : p ∈ R ↔ p ∈ I.conds α ∧ restrict p β ∈ K := by
    rw [ZFSet.mem_sep, mem_genericSet hK.subset]; rfl
  have hRN : R ∈ N.carrier := by
    have hβN := hMN hβM
    have h : Definable1 N.carrier fun p ↦ restrict p β ∈ genericSet Q K := by zfdef
    exact sep_mem_of_definable h (hMN P.P_mem)
  have h0 : (∅ : ZFSet.{u}) ∈ R := by
    have h : restrict (∅ : ZFSet.{u}) β = ∅ := by ext; simp [mem_restrict]
    exact hR.mpr ⟨P.one_mem_P, by rw [h]; exact hK.one_mem⟩
  let S : ForcingPoset N.carrier :=
    { P := R
      le := P.le ∩ ZFSet.prod R R
      one := ∅
      P_mem := hRN
      le_mem := inter_mem (hMN P.le_mem) (prod_mem hRN hRN)
      one_mem := empty_mem _
      one_mem_P := h0
      le_subset := fun _ h ↦ (ZFSet.mem_inter.mp h).2
      le_refl := fun p hp ↦ ZFSet.mem_inter.mpr
        ⟨P.le_refl p (hR.mp hp).1, ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩⟩
      le_trans := fun p q r h1 h2 ↦ by
        obtain ⟨h1, h3⟩ := ZFSet.mem_inter.mp h1
        obtain ⟨h2, h4⟩ := ZFSet.mem_inter.mp h2
        exact ZFSet.mem_inter.mpr ⟨P.le_trans h1 h2, ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.pair_mem_prod.mp h3).1, (ZFSet.pair_mem_prod.mp h4).2⟩⟩
      le_one := fun p hp ↦ ZFSet.mem_inter.mpr ⟨P.le_one p (hR.mp hp).1,
        ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩⟩ }
  have hS {p q : ZFSet.{u}} : S.Le p q ↔ P.Le p q ∧ p ∈ R ∧ q ∈ R := by
    change _ ∈ P.le ∩ _ ↔ _
    rw [ZFSet.mem_inter, ZFSet.pair_mem_prod]; rfl
  have hup {p q : ZFSet.{u}} (hp : p ∈ R) (h : P.Le p q) : q ∈ R := by
    have hq := h.mem_right
    exact hR.mpr ⟨hq, hK.upward (hR.mp hp).2 (I.restrict_mem_conds hαM hβM hs hq)
      (I.iter_le_restrict hα hβ hs h)⟩
  obtain ⟨K', hK', hpK'⟩ := exists_generic N S (hR.mpr ⟨hp₀, hp₀K⟩ : p₀ ∈ S.P)
  refine ⟨K', ⟨⟨fun p hp ↦ (hR.mp (hK'.subset hp)).1, hK'.one_mem, fun p q hp hq h ↦ ?_,
    fun p q hp hq ↦ ?_⟩, fun D hD hd ↦ ?_⟩, hpK', ?_⟩
  · have hp' := hK'.subset hp
    exact hK'.upward hp (hup hp' h) (hS.mpr ⟨h, hp', hup hp' h⟩)
  · obtain ⟨r, hr, h1, h2⟩ := hK'.directed hp hq
    exact ⟨r, hr, (hS.mp h1).1, (hS.mp h2).1⟩
  · obtain ⟨p, hp, hpD⟩ := hK'.meets_dense (D ∩ R) (inter_mem (hMN hD) hRN) fun q hq ↦ by
      obtain ⟨r, hr, hrq, hrK⟩ :=
        I.exists_mem_dense_of_restrict hb hbf hs hK (hR.mp hq).1 (hR.mp hq).2 hD hd
      have hrR := hR.mpr ⟨hrq.mem_left, hrK⟩
      exact ⟨r, ZFSet.mem_inter.mpr ⟨hr, hrR⟩, hS.mpr ⟨hrq, hrR, hq⟩⟩
    exact ⟨p, hp, (ZFSet.mem_inter.mp hpD).1⟩
  ext k
  constructor
  · rintro ⟨hk, hkβ⟩
    have h := (hR.mp (hK'.subset hk)).2
    rwa [I.restrict_eq_self hβM hkβ] at h
  · intro hk
    have hkβ : k ∈ I.conds β := hK.subset hk
    have hkM := trans Q.P_mem hkβ
    have hkα := I.conds_mono hβM hαM hs hkβ
    have hkR : k ∈ R := hR.mpr ⟨hkα, by rwa [I.restrict_eq_self hβM hkβ]⟩
    obtain ⟨p, hp, hpD⟩ := hK'.meets_dense (ZFSet.sep (fun p ↦ S.Le p k) R) (by
      have h1 := definable_le S
      have h2 := hMN hkM
      have h : Definable1 N.carrier fun p ↦ S.Le p k := by zfdef [h1]
      exact sep_mem_of_definable h hRN) fun q hq ↦ by
        obtain ⟨hqα, hqK⟩ := hR.mp hq
        obtain ⟨u, hu, huk, huq⟩ := hK.directed hk hqK
        obtain ⟨h1, h2, h3, h4⟩ := I.iter_compat_of_le_restrict hα hβ hs hqα (hK.subset hu) huq
        have hr := hR.mpr ⟨h1, by rwa [h2]⟩
        refine ⟨_, ZFSet.mem_sep.mpr ⟨hr, hS.mpr ⟨P.le_trans h3 ?_, hr, hkR⟩⟩,
          hS.mpr ⟨h4, hr, hq⟩⟩
        exact (I.iter_le_iff_of_mem hα hβ hs (hK.subset hu) hkβ).mpr huk
    exact ⟨hK'.upward hp hkR (ZFSet.mem_sep.mp hpD).2, hkβ⟩

end FSFrame

end TopologyByExample.Forcing
