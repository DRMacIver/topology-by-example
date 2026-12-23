/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Chain
import TopologyByExample.Forcing.Layer018

/-!
# Events decided along a pattern

An event at a cut `k` is a set of pairs of a condition below `k` and a pattern above `k`. A pair
rejects the event if no stronger pair is below an element of the event. A pair `(s, t)` at an
earlier cut `i` is a *witness* for rejection if some condition below `k` has the prefix `s`, has its
guides between `i` and `k` in `t`, and together with the rest of `t` rejects the event.

If witnesses are dense below a pair, then after extending the pattern the pair is a witness itself.
This uses the countable chain condition at the earlier cut and mixing.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

namespace GuideData

section Definitions

variable {M : Set ZFSet.{u}} [TransitiveModel M] (D : GuideData M)

/-- The function `t` is a pattern on stages outside `k`. -/
@[expose] def Tail (k t : ZFSet.{u}) : Prop := t ∈ D.T ∧ ∀ j ∈ dom t, j ∉ k

/-- The pair `(p, t)` is below an element of the event `U`. -/
@[expose] def Below (k U p t : ZFSet.{u}) : Prop :=
  ∃ r ∈ D.conds k, ∃ s ∈ D.T, ZFSet.pair r s ∈ U ∧ D.Le p r ∧ s ⊆ t

/-- No pair stronger than `(p, t)` is below an element of the event `U`. -/
@[expose] def Rejects (k U p t : ZFSet.{u}) : Prop :=
  ∀ p' ∈ D.conds k, D.Le p' p → ∀ t' ∈ D.T, (∀ j ∈ dom t', j ∉ k) → t ⊆ t' → ¬ D.Below k U p' t'

/-- The set of all pairs which reject `U`. -/
@[expose] noncomputable def perp (k U : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p t ↦ (∀ j ∈ dom t, j ∉ k) ∧ D.Rejects k U p t) (D.conds k) D.T

/-- Some condition with the prefix `s` and with guides between `i` and `k` in `t` rejects `U`. -/
@[expose] def Wit (i k U s t : ZFSet.{u}) : Prop :=
  ∃ q ∈ D.conds k, restrict q i = s ∧ Along i q t ∧ D.Rejects k U q (above t k)

/-- The set of all pairs at the cut `i` which are witnesses. -/
@[expose] noncomputable def wit (i k U : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun s t ↦ (∀ j ∈ dom t, j ∉ i) ∧ D.Wit i k U s t) (D.conds i) D.T

end Definitions

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D : GuideData M}
  {i j k p q r s t w U U' A : ZFSet.{u}}

theorem mem_perp : ZFSet.pair p t ∈ D.perp k U ↔ p ∈ D.conds k ∧ D.Tail k t ∧ D.Rejects k U p t :=
  pair_mem_pairSep_iff.trans (by unfold Tail; tauto)

theorem mem_wit : ZFSet.pair s t ∈ D.wit i k U ↔ s ∈ D.conds i ∧ D.Tail i t ∧ D.Wit i k U s t :=
  pair_mem_pairSep_iff.trans (by unfold Tail; tauto)

/-! ### Definability -/

/-- Being a condition below a cut is definable. -/
theorem definable_mem_conds (D : GuideData M) : Definable2 M fun p k ↦ p ∈ D.conds k := by
  have h : Definable2 M fun p k ↦ D.Cond p ∧ dom p ⊆ k := by zfdef [D.definable_cond]
  exact h.of_iff fun _ _ ↦ D.mem_conds.symm

/-- Quantification over the conditions below a definable cut keeps definability. -/
theorem definablePred_bex_conds (D : GuideData M) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {P : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (ht : DefTerm M t)
    (hP : DefinablePred M (fun ρ ↦ P (ρ 0) (fun n ↦ ρ (n + 1)))) :
    DefinablePred M (fun ρ ↦ ∃ x ∈ D.conds (t ρ), P x ρ) := by
  have h : DefinablePred M (fun ρ ↦ ∃ x ∈ M, x ∈ D.conds (t ρ) ∧ P x ρ) := .ex' (.and
    (D.definable_mem_conds.app (.var 0) ht.shift) hP)
  exact h.of_iff fun ρ _ ↦ ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩,
    fun ⟨x, h⟩ ↦ ⟨x, (D.mem_conds.mp h.1).1.mem, h⟩⟩

/-- Quantification over the conditions below a definable cut keeps definability. -/
theorem definablePred_ball_conds (D : GuideData M) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {P : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (ht : DefTerm M t)
    (hP : DefinablePred M (fun ρ ↦ P (ρ 0) (fun n ↦ ρ (n + 1)))) :
    DefinablePred M (fun ρ ↦ ∀ x ∈ D.conds (t ρ), P x ρ) :=
  (D.definablePred_bex_conds (P := fun x ρ ↦ ¬ P x ρ) ht hP.not).not.of_iff fun _ _ ↦ by simp

/-- Derive definability of predicates about conditions and patterns of the given iteration. -/
syntax "gdef" term : tactic

macro_rules
| `(tactic| gdef $D) => `(tactic| (
    have hTT := (GuideData.patterns $D).mem
    try unfold Definable1
    try unfold Definable2
    try unfold Definable3
    repeat' ((try beta_reduce); first
      | with_reducible exact DefTerm.var _
      | with_reducible exact DefTerm.const (by assumption)
      | with_reducible exact DefTerm.const TransitiveModel.omega_mem
      | with_reducible refine DefTerm.pair ?_ ?_
      | with_reducible refine DefTerm.succ ?_
      | with_reducible refine DefTerm.dom ?_
      | with_reducible refine Forcing.DefTerm.restrict ?_ ?_
      | with_reducible refine EightModels.DefTerm.above ?_ ?_
      | with_reducible refine EightModels.DefTerm.union ?_ ?_
      | with_reducible refine Definable2.app (GuideData.definable_mem_conds $D) ?_ ?_
      | with_reducible refine Definable2.app (GuideData.definable_le $D) ?_ ?_
      | with_reducible refine Definable2.app (GuideData.definable_fits $D) ?_ ?_
      | with_reducible refine Definable3.app EightModels.definable_along ?_ ?_ ?_
      | with_reducible refine GuideData.definablePred_bex_conds $D ?_ ?_
      | with_reducible refine GuideData.definablePred_ball_conds $D ?_ ?_
      | with_reducible exact DefinablePred.prop' _
      | with_reducible refine DefinablePred.mem' ?_ ?_
      | with_reducible refine DefinablePred.eq' ?_ ?_
      | with_reducible refine DefinablePred.subset' ?_ ?_
      | with_reducible refine DefinablePred.not ?_
      | with_reducible refine DefinablePred.and ?_ ?_
      | with_reducible refine DefinablePred.or ?_ ?_
      | with_reducible refine DefinablePred.ex' ?_
      | with_reducible refine DefinablePred.all' ?_
      | with_reducible refine DefinablePred.bex' ?_ ?_
      | with_reducible refine DefinablePred.ball' ?_ ?_
      | with_reducible refine DefinablePred.imp ?_ ?_)))

theorem perp_mem (hk : k ∈ M) (hU : U ∈ M) : D.perp k U ∈ M := by
  refine pairSep_mem ?_ (D.conds_mem hk) D.patterns.mem
  unfold Rejects Below
  gdef D

theorem wit_mem (hi : i ∈ M) (hk : k ∈ M) (hU : U ∈ M) : D.wit i k U ∈ M := by
  refine pairSep_mem ?_ (D.conds_mem hi) D.patterns.mem
  unfold Wit Rejects Below
  gdef D

/-! ### Basic properties -/

theorem Cond.mem_conds (h : D.Cond p) : p ∈ D.conds D.κ := D.mem_conds.mpr ⟨h, h.dom_subset⟩

theorem cond_of_mem (h : p ∈ D.conds k) : D.Cond p := (D.mem_conds.mp h).1

theorem cut_top (D : GuideData M) : D.Cut D.κ := ⟨D.κ_mem, D.κ_ord, fun _ h ↦ h⟩

theorem Good.le_trans (h : D.Good D.κ) (hr : D.Cond r) (hq : D.Cond q) (hp : D.Cond p)
    (h₁ : D.Le r q) (h₂ : D.Le q p) : D.Le r p :=
  h.trans D.cut_top hr.mem_conds hq.mem_conds hp.mem_conds h₁ h₂

theorem Good.le_refl (h : D.Good D.κ) (hp : D.Cond p) : D.Le p p := h.refl D.cut_top hp.mem_conds

theorem Tail.above (ht : t ∈ D.T) (hi : i ∈ M) : D.Tail i (above t i) := by
  refine ⟨D.patterns.subset t ht _ (above_mem (D.patterns_mem ht) hi) above_subset, fun j hj ↦ ?_⟩
  obtain ⟨g, hg⟩ := mem_dom.mp hj
  exact (pair_mem_above.mp hg).2

theorem Tail.above_eq (ht : D.Tail i t) : EightModels.above t i = t := by
  have hf := D.patterns.isFunction t ht.1
  refine ext_pairs (fun z hz ↦ hf.1 z (above_subset hz)) hf.1 fun j g ↦ ?_
  rw [pair_mem_above]
  exact and_iff_left_of_imp fun h ↦ ht.2 j (dom_of_mem h)

theorem above_mono (h : s ⊆ t) : EightModels.above s i ⊆ EightModels.above t i := fun z hz ↦ by
  rw [EightModels.above, ZFSet.mem_sdiff] at hz ⊢
  refine ⟨h hz.1, fun h' ↦ hz.2 ?_⟩
  exact mem_restrict.mpr ⟨hz.1, (mem_restrict.mp h').2⟩

theorem above_above (ht : IsFunction t) (h : i ⊆ j) :
    EightModels.above (EightModels.above t i) j = EightModels.above t j := by
  refine ext_pairs (fun z hz ↦ ht.1 z (above_subset (above_subset hz)))
    (fun z hz ↦ ht.1 z (above_subset hz)) fun a b ↦ ?_
  simp only [pair_mem_above]
  exact ⟨fun h' ↦ ⟨h'.1.1, h'.2⟩, fun h' ↦ ⟨⟨h'.1, fun h'' ↦ h'.2 (h h'')⟩, h'.2⟩⟩

theorem Tail.mono_cut (ht : D.Tail k t) (h : i ⊆ k) : D.Tail i t :=
  ⟨ht.1, fun j hj hi ↦ ht.2 j hj (h hi)⟩

theorem Below.mono (h : D.Good D.κ) (hU : D.Below k U p t) (hq : D.Cond q) (hp : D.Cond p)
    (hqp : D.Le q p) (hs : t ⊆ s) : D.Below k U q s :=
  let ⟨r, hr, u, hu, h₁, h₂, h₃⟩ := hU
  ⟨r, hr, u, hu, h₁, h.le_trans hq hp (cond_of_mem hr) hqp h₂, h₃.trans hs⟩

theorem Rejects.mono (h : D.Good D.κ) (hU : D.Rejects k U p t) (hq : D.Cond q) (hp : D.Cond p)
    (hqp : D.Le q p) (hs : t ⊆ s) : D.Rejects k U q s := fun p' hp' h₁ t' ht' h₂ h₃ ↦
  hU p' hp' (h.le_trans (cond_of_mem hp') hq hp h₁ hqp) t' ht' h₂ (hs.trans h₃)

/-- A pair is below an element of the orthogonal complement if and only if it rejects the event. -/
theorem below_perp_iff (h : D.Good D.κ) (hp : p ∈ D.conds k) (ht : D.Tail k t) :
    D.Below k (D.perp k U) p t ↔ D.Rejects k U p t := by
  constructor
  · rintro ⟨r, hr, s, -, hrs, h₁, h₂⟩
    exact (mem_perp.mp hrs).2.2.mono h (cond_of_mem hp) (cond_of_mem hr) h₁ h₂
  · exact fun hr ↦ ⟨p, hp, t, ht.1, mem_perp.mpr ⟨hp, ht, hr⟩, h.le_refl (cond_of_mem hp),
      fun _ h ↦ h⟩

/-- Below every pair there is one which rejects the event or its complement. -/
theorem exists_rejects (h : D.Good D.κ) (hp : p ∈ D.conds k) (ht : D.Tail k t) :
    ∃ p' ∈ D.conds k, D.Le p' p ∧ ∃ t', D.Tail k t' ∧ t ⊆ t' ∧
      (D.Rejects k U p' t' ∨ D.Rejects k (D.perp k U) p' t') := by
  by_cases hr : D.Rejects k U p t
  · exact ⟨p, hp, h.le_refl (cond_of_mem hp), t, ht, fun _ h ↦ h, .inl hr⟩
  · unfold Rejects at hr
    push Not at hr
    obtain ⟨p', hp', h₁, t', ht', h₂, h₃, h₄⟩ := hr
    refine ⟨p', hp', h₁, t', ⟨ht', h₂⟩, h₃, .inr fun p'' hp'' h₅ t'' ht'' h₆ h₇ h₈ ↦ ?_⟩
    exact (below_perp_iff h hp'' ⟨ht'', h₆⟩).mp h₈ p'' hp'' (h.le_refl (cond_of_mem hp'')) t'' ht''
      h₆ (fun _ h ↦ h) (h₄.mono h (cond_of_mem hp'') (cond_of_mem hp') h₅ h₇)

/-! ### Countable predense sets of pairs -/

/-- The set `A` of pairs at the cut `i` is countable, its different elements are incompatible, and
every element of `S` is compatible with an element of `A`. -/
structure Selects (D : GuideData M) (i S A : ZFSet.{u}) : Prop where
  subset : A ⊆ S
  countable : IsCountableIn M A
  unique : ∀ p t p' t', ZFSet.pair p t ∈ A → ZFSet.pair p' t' ∈ A →
    (∃ r ∈ D.conds i, D.Le r p ∧ D.Le r p') → IsFunction (t ∪ t') →
      ZFSet.pair p t = ZFSet.pair p' t'
  meets : ∀ p t, ZFSet.pair p t ∈ S → ∃ p' t', ZFSet.pair p' t' ∈ A ∧ ∃ r ∈ D.conds i, ∃ w,
    D.Tail i w ∧ D.Le r p ∧ D.Le r p' ∧ t ⊆ w ∧ t' ⊆ w

/-- Every set of pairs at a cut has a countable subset of pairwise incompatible elements which is
predense in it. -/
theorem exists_selects (h : D.Good D.κ) (hi : i ∈ M) (hc : D.TailCCC i) {S : ZFSet.{u}}
    (hS : S ∈ M) (hSP : ∀ a ∈ S, ∃ p t, a = ZFSet.pair p t ∧ p ∈ D.conds i ∧ D.Tail i t) :
    ∃ A ∈ M, D.Selects i S A := by
  have hC := D.conds_mem hi
  have hT := D.patterns.mem
  let P := ZFSet.pairSep (fun _ t ↦ ∀ j ∈ dom t, j ∉ i) (D.conds i) D.T
  have hP : P ∈ M := pairSep_mem (by gdef D) hC hT
  have hPi {p t : ZFSet.{u}} : ZFSet.pair p t ∈ P ↔ p ∈ D.conds i ∧ D.Tail i t :=
    pair_mem_pairSep_iff
  have hPe {a : ZFSet.{u}} (ha : a ∈ P) :
      ∃ p t, a = ZFSet.pair p t ∧ p ∈ D.conds i ∧ D.Tail i t := by
    obtain ⟨p, hp, t, ht, rfl, h⟩ := ZFSet.mem_pairSep.mp ha
    exact ⟨p, t, rfl, hp, ht, h⟩
  let R (a b : ZFSet.{u}) : Prop := ∃ p ∈ M, ∃ t ∈ M, ∃ p' ∈ M, ∃ t' ∈ M, a = ZFSet.pair p t ∧
    b = ZFSet.pair p' t' ∧ D.Le p p' ∧ t' ⊆ t
  have hR : Definable2 M R := by
    unfold R
    gdef D
  have hRi {p t p' t' : ZFSet.{u}} (hp : p ∈ D.conds i) (ht : t ∈ D.T) (hp' : p' ∈ D.conds i)
      (ht' : t' ∈ D.T) : R (ZFSet.pair p t) (ZFSet.pair p' t') ↔ D.Le p p' ∧ t' ⊆ t := by
    constructor
    · rintro ⟨_, -, _, -, _, -, _, -, h₁, h₂, h₃⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
      exact h₃
    · exact fun h ↦ ⟨p, (cond_of_mem hp).mem, t, D.patterns_mem ht, p', (cond_of_mem hp').mem, t',
        D.patterns_mem ht', rfl, rfl, h⟩
  have h0 : ZFSet.pair ∅ ∅ ∈ P := hPi.mpr ⟨empty_mem_conds, empty_mem_patterns, fun j hj ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hj
    exact (ZFSet.notMem_empty _ hy).elim⟩
  let Q : ForcingPoset M :=
    { P := P
      le := ZFSet.pairSep R P P
      one := ZFSet.pair ∅ ∅
      P_mem := hP
      le_mem := pairSep_mem hR hP hP
      one_mem := trans hP h0
      one_mem_P := h0
      le_subset := fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      le_refl := fun a ha ↦ by
        obtain ⟨p, t, rfl, hp, ht⟩ := hPe ha
        exact pair_mem_pairSep_iff.mpr ⟨ha, ha, (hRi hp ht.1 hp ht.1).mpr
          ⟨h.le_refl (cond_of_mem hp), fun _ h ↦ h⟩⟩
      le_trans := fun a b c h₁ h₂ ↦ by
        obtain ⟨ha, hb, h₁⟩ := pair_mem_pairSep_iff.mp h₁
        obtain ⟨-, hc, h₂⟩ := pair_mem_pairSep_iff.mp h₂
        obtain ⟨p, t, rfl, hp, ht⟩ := hPe ha
        obtain ⟨p', t', rfl, hp', ht'⟩ := hPe hb
        obtain ⟨p'', t'', rfl, hp'', ht''⟩ := hPe hc
        obtain ⟨h₁, h₁'⟩ := (hRi hp ht.1 hp' ht'.1).mp h₁
        obtain ⟨h₂, h₂'⟩ := (hRi hp' ht'.1 hp'' ht''.1).mp h₂
        exact pair_mem_pairSep_iff.mpr ⟨ha, hc, (hRi hp ht.1 hp'' ht''.1).mpr
          ⟨h.le_trans (cond_of_mem hp) (cond_of_mem hp') (cond_of_mem hp'') h₁ h₂,
            h₂'.trans h₁'⟩⟩
      le_one := fun a ha ↦ by
        obtain ⟨p, t, rfl, hp, ht⟩ := hPe ha
        exact pair_mem_pairSep_iff.mpr ⟨ha, h0, (hRi hp ht.1 empty_mem_conds
          empty_mem_patterns).mpr ⟨fun j e he ↦ (ZFSet.notMem_empty _ he).elim,
            ZFSet.empty_subset _⟩⟩ }
  have hQ {p t p' t' : ZFSet.{u}} (hp : p ∈ D.conds i) (ht : D.Tail i t) (hp' : p' ∈ D.conds i)
      (ht' : D.Tail i t') : Q.Le (ZFSet.pair p t) (ZFSet.pair p' t') ↔ D.Le p p' ∧ t' ⊆ t := by
    refine pair_mem_pairSep_iff.trans ?_
    rw [hRi hp ht.1 hp' ht'.1]
    exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hPi.mpr ⟨hp, ht⟩, hPi.mpr ⟨hp', ht'⟩, h⟩⟩
  have hSP' {p t : ZFSet.{u}} (ha : ZFSet.pair p t ∈ S) : p ∈ D.conds i ∧ D.Tail i t := by
    obtain ⟨p', t', he, hp⟩ := hSP _ ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hp
  obtain ⟨A, hA, hAS, hm⟩ := exists_max_antichain_in_subset Q hS fun a ha ↦ by
    obtain ⟨p, t, rfl, hp⟩ := hSP a ha
    exact hPi.mpr hp
  obtain ⟨hAM, hA⟩ := (mem_antichainsIn Q).mp hA
  have hu : ∀ p t p' t', ZFSet.pair p t ∈ A → ZFSet.pair p' t' ∈ A →
      (∃ r ∈ D.conds i, D.Le r p ∧ D.Le r p') → IsFunction (t ∪ t') →
        ZFSet.pair p t = ZFSet.pair p' t' := by
    intro p t p' t' ha ha' ⟨r, hr, h₁, h₂⟩ hf
    obtain ⟨hp, ht⟩ := hSP' (hAS ha)
    obtain ⟨hp', ht'⟩ := hSP' (hAS ha')
    have hw : D.Tail i (t ∪ t') := ⟨D.patterns.union _ ht.1 _ ht'.1 hf, fun j hj ↦ by
      rw [dom_union, ZFSet.mem_union] at hj
      exact hj.elim (ht.2 j) (ht'.2 j)⟩
    by_contra hne
    exact hA.2 _ ha _ ha' hne ⟨ZFSet.pair r (t ∪ t'), hPi.mpr ⟨hr, hw⟩,
      (hQ hr hw hp ht).mpr ⟨h₁, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
      (hQ hr hw hp' ht').mpr ⟨h₂, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
  refine ⟨A, hAM, hAS, hc A hAM (fun a ha ↦ ?_) hu, hu, fun p t ha ↦ ?_⟩
  · obtain ⟨p, t, rfl, hp, ht⟩ := hSP a (hAS ha)
    exact ⟨p, hp, t, ht.1, ht.2, rfl⟩
  · obtain ⟨b, hb, c, hcP, h₁, h₂⟩ := hm _ ha
    obtain ⟨p', t', rfl, hp', ht'⟩ := hSP b (hAS hb)
    obtain ⟨r, w, rfl, hr, hw⟩ := hPe hcP
    obtain ⟨hp, ht⟩ := hSP' ha
    obtain ⟨h₁, h₁'⟩ := (hQ hr hw hp ht).mp h₁
    obtain ⟨h₂, h₂'⟩ := (hQ hr hw hp' ht').mp h₂
    exact ⟨p', t', hb, r, hr, w, hw, h₁, h₂, h₁', h₂'⟩

/-- The stages of the patterns occurring in a countable set of pairs form a countable set. -/
theorem countable_stages (hA : A ∈ M) (hc : IsCountableIn M A)
    (hAP : ∀ a ∈ A, ∃ p t, a = ZFSet.pair p t ∧ D.Tail i t) :
    ∃ C ∈ M, C ⊆ D.κ \ D.b ∧ IsCountableIn M C ∧ ∀ p t, ZFSet.pair p t ∈ A → dom t ⊆ C := by
  have hR := ran_mem hA
  have hRt {t : ZFSet.{u}} (ht : t ∈ ran A) : t ∈ D.T := by
    obtain ⟨p, hp⟩ := mem_ran.mp ht
    obtain ⟨p', t', he, ht'⟩ := hAP _ hp
    exact (ZFSet.pair_inj.mp he).2 ▸ ht'.1
  refine ⟨dom (ZFSet.sUnion (ran A)), dom_mem (sUnion_mem hR), fun j hj ↦ ?_,
    countable_dom_sUnion hR ?_ fun t ht ↦ D.patterns.countable t (hRt ht), fun p t h j hj ↦ ?_⟩
  · obtain ⟨g, hg⟩ := mem_dom.mp hj
    obtain ⟨t, ht, hgt⟩ := ZFSet.mem_sUnion.mp hg
    exact D.patterns.dom_subset t (hRt ht) (dom_of_mem hgt)
  · refine countable_of_rel hA hR hc (R := fun a t ↦ ∃ p ∈ M, a = ZFSet.pair p t) (by gdef D)
      (fun t ht ↦ ?_) ?_
    · obtain ⟨p, hp⟩ := mem_ran.mp ht
      exact ⟨_, hp, p, (of_pair_mem (TransitiveModel.trans hA hp)).1, rfl⟩
    · rintro a - t - t' - ⟨p, -, rfl⟩ ⟨p', -, he⟩
      exact (ZFSet.pair_inj.mp he).2
  · obtain ⟨g, hg⟩ := mem_dom.mp hj
    exact mem_dom.mpr ⟨g, ZFSet.mem_sUnion.mpr ⟨t, mem_ran.mpr ⟨p, h⟩, hg⟩⟩

/-- A pattern whose stages lie in the domain of `h`, and which is compatible with `h`, is contained
in `h`. -/
theorem subset_of_compatible {h : ZFSet.{u}} (ht : D.Tail i t) (hw : w ∈ D.T)
    (hd : dom t ⊆ dom h) (h₁ : above h i ⊆ w) (h₂ : t ⊆ w) : t ⊆ h := by
  intro z hz
  obtain ⟨j, g, rfl⟩ := (D.patterns.isFunction t ht.1).1 z hz
  obtain ⟨g', hg'⟩ := mem_dom.mp (hd (dom_of_mem hz))
  rwa [(D.patterns.isFunction w hw).2 _ _ _ (h₂ hz)
    (h₁ (pair_mem_above.mpr ⟨hg', ht.2 j (dom_of_mem hz)⟩))]

/-! ### Witnesses -/

theorem Wit.mono (h : D.Good D.κ) (hk : D.Cut k) (hb : D.b ⊆ i) (hik : i ⊆ k) (hi : D.Cut i)
    (hw : D.Wit i k U r t) (hs : s ∈ D.conds i) (hsr : D.Le s r) (htw : t ⊆ w) :
    D.Wit i k U s w := by
  obtain ⟨q, hq, rfl, ha, hr⟩ := hw
  obtain ⟨h₁, h₂, h₃, h₄⟩ := (h.mono hk.subset).attach hk hb hik hi.mem hi.ord hq hs hsr
  exact ⟨_, h₁, h₂, (h₃ t ha).mono_pattern htw,
    hr.mono h (cond_of_mem h₁) (cond_of_mem hq) h₄ (above_mono htw)⟩

/-- If witnesses are dense below the pair of `s` and the part of the pattern `h` above `i`, and the
domain of `h` contains the stages of a countable predense set of witnesses, then this pair is a
witness. -/
theorem wit_of_selects (hg : D.Good D.κ) (hk : D.Cut k) (hb : D.b ⊆ i) (hik : i ⊆ k)
    (hi : D.Cut i) (hA : A ∈ M) (hAS : D.Selects i (D.wit i k U) A) (hU : U ∈ M) {h : ZFSet.{u}}
    (hh : h ∈ D.T) (hd : ∀ p t, ZFSet.pair p t ∈ A → dom t ⊆ dom h) (hs : s ∈ D.conds i)
    (hdense : ∀ s' ∈ D.conds i, D.Le s' s → ∀ w, D.Tail i w → above h i ⊆ w →
      ∃ s'' ∈ D.conds i, D.Le s'' s' ∧ ∃ w', D.Tail i w' ∧ w ⊆ w' ∧ D.Wit i k U s'' w') :
    D.Wit i k U s h := by
  have hiM := hi.mem
  have hkM := hk.mem
  have hhM := D.patterns_mem hh
  have hCi := D.conds_mem hi.mem
  have hCk := D.conds_mem hk.mem
  have hgk := hg.mono hk.subset
  have hAw {p t : ZFSet.{u}} (ha : ZFSet.pair p t ∈ A) := mem_wit.mp (hAS.subset ha)
  let I := ZFSet.sep (fun p ↦ ∃ t ∈ D.T, ZFSet.pair p t ∈ A ∧ t ⊆ h) (D.conds i)
  have hI : I ∈ M := sep_mem_of_definable (by gdef D) hCi
  have hIc : IsCountableIn M I := by
    refine countable_of_rel hA hI hAS.countable (R := fun a p ↦ ∃ t ∈ M, a = ZFSet.pair p t)
      (by gdef D) (fun p hp ↦ ?_) ?_
    · obtain ⟨-, t, ht, ha, -⟩ := ZFSet.mem_sep.mp hp
      exact ⟨_, ha, t, D.patterns_mem ht, rfl⟩
    · rintro a - p - p' - ⟨t, -, rfl⟩ ⟨t', -, he⟩
      exact (ZFSet.pair_inj.mp he).1
  obtain ⟨f, hf, hff, hfP⟩ := exists_selector_of_definable (P := fun p q ↦ restrict q i = p ∧
      ∃ t ∈ D.T, ZFSet.pair p t ∈ A ∧ t ⊆ h ∧ Along i q t ∧ D.Rejects k U q (above t k)) hI hCk
    (by unfold Rejects Below; gdef D) fun p hp ↦ by
      obtain ⟨-, t, ht, ha, hth⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨-, -, q, hq, h₁, h₂, h₃⟩ := hAw ha
      exact ⟨q, hq, h₁, t, ht, ha, hth, h₂, h₃⟩
  have hfn := isFunction_of_isFunc hff
  have hfd := dom_eq_of_isFunc hff
  have hfe {a c : ZFSet.{u}} (hac : ZFSet.pair a c ∈ f) : a ∈ I ∧ c ∈ D.conds k ∧
      restrict c i = a ∧ ∃ t ∈ D.T, ZFSet.pair a t ∈ A ∧ t ⊆ h ∧ Along i c t ∧
        D.Rejects k U c (above t k) := by
    have ha : a ∈ I := hfd ▸ dom_of_mem hac
    have := hfP a ha
    rw [apply_eq_of_mem hfn hac] at this
    exact ⟨ha, (ZFSet.pair_mem_prod.mp (hff.1 hac)).2, this⟩
  obtain ⟨q', hq', h₁, h₂, h₃⟩ := hgk.mix hk hb hik hi.mem hi.ord hs hh hf hfn
    (hfd.symm ▸ hIc) (fun a c hac ↦ by
      obtain ⟨ha, hc, h₁, t, -, -, hth, h₂, -⟩ := hfe hac
      exact ⟨(ZFSet.mem_sep.mp ha).1, hc, h₁, h₂.mono_pattern hth⟩) fun a ha a' ha' hr ↦ by
        rw [hfd] at ha ha'
        obtain ⟨-, t, -, hat, hth⟩ := ZFSet.mem_sep.mp ha
        obtain ⟨-, t', -, hat', hth'⟩ := ZFSet.mem_sep.mp ha'
        exact (ZFSet.pair_inj.mp (hAS.unique _ _ _ _ hat hat' hr
          (isFunction_mono (D.patterns.isFunction h hh) fun z hz ↦
            (ZFSet.mem_union.mp hz).elim (hth ·) (hth' ·)))).1
  refine ⟨q', hq', h₁, h₂, fun c hc hcq w hwT hwk hhw hbel ↦ ?_⟩
  have hcc := cond_of_mem hc
  have hqc := cond_of_mem hq'
  have hci := restrict_mem_conds hcc hi.mem
  have hcs : D.Le (restrict c i) s := h₁ ▸ hcq.restrict hi.ord
  obtain ⟨s₁, hs₁, hs₁c, w₁, hw₁, hhw₁, hwit⟩ := hdense _ hci hcs _ (Tail.above hh hi.mem)
    fun _ h ↦ h
  obtain ⟨p, t, ha, r, hr, w₂, hw₂, hr₁, hr₂, hw₁₂, htw⟩ := hAS.meets s₁ w₁
    (mem_wit.mpr ⟨hs₁, hw₁, hwit⟩)
  have hth := subset_of_compatible (hAw ha).2.1 hw₂.1 (hd p t ha) (hhw₁.trans hw₁₂) htw
  have hpI : p ∈ I := ZFSet.mem_sep.mpr ⟨(hAw ha).1, t, (hAw ha).2.1.1, ha, hth⟩
  have hpf := pair_apply_mem hfn (hfd.symm ▸ hpI)
  obtain ⟨-, hc₁, -, t', -, -, hth', -, hrej⟩ := hfe hpf
  have hrc := hg.le_trans (cond_of_mem hr) (cond_of_mem hs₁) (cond_of_mem hci) hr₁ hs₁c
  obtain ⟨h₄, h₅, -, h₆⟩ := hgk.attach hk hb hik hi.mem hi.ord hc hr hrc
  have hqr : D.Le r (restrict q' i) := h₁.symm ▸
    hg.le_trans (cond_of_mem hr) (cond_of_mem hci) (cond_of_mem hs) hrc hcs
  have h₇ : D.Le (graft r i c) (graft r i q') := by
    have hle := hg.le_trans (cond_of_mem h₄) hcc hqc h₆ hcq
    intro j e he
    rcases pair_mem_graft.mp he with he | ⟨he, -⟩
    · have : D.Le (graft r i c) r := (le_restrict_iff hi.ord (D.mem_conds.mp hr).2).mp
        (h₅.symm ▸ hg.le_refl (cond_of_mem hr))
      exact this j e he
    · exact hle j e he
  have h₈ := hg.le_trans (cond_of_mem h₄)
    (cond_of_mem (hgk.attach hk hb hik hi.mem hi.ord hq' hr hqr).1) (cond_of_mem hc₁) h₇
    (h₃ _ _ hpf r hr hr₂)
  exact hrej _ h₄ h₈ w hwT hwk ((above_mono hth').trans hhw)
    (hbel.mono hg (cond_of_mem h₄) hcc h₆ fun _ h ↦ h)

/-- If the witnesses are predense below a pair, then after extending the pattern the pair is a
witness. -/
theorem exists_wit (hg : D.Good D.κ) (hk : D.Cut k) (hb : D.b ⊆ i) (hik : i ⊆ k) (hi : D.Cut i)
    (hc : D.TailCCC i) (hU : U ∈ M) (hs : s ∈ D.conds i) (ht : D.Tail i t)
    (hdense : D.Rejects i (D.perp i (D.wit i k U)) s t) :
    ∃ w, D.Tail i w ∧ t ⊆ w ∧ D.Wit i k U s w := by
  have hW := wit_mem (D := D) hi.mem hk.mem hU
  have hWe : ∀ a ∈ D.wit i k U, ∃ p t, a = ZFSet.pair p t ∧ p ∈ D.conds i ∧ D.Tail i t := by
    intro a ha
    obtain ⟨p, hp, t, ht, rfl, h, -⟩ := ZFSet.mem_pairSep.mp ha
    exact ⟨p, t, rfl, hp, ht, h⟩
  obtain ⟨A, hA, hAS⟩ := exists_selects hg hi.mem hc hW hWe
  obtain ⟨C, hC, hCκ, hCc, hCd⟩ := countable_stages (D := D) (i := i) hA hAS.countable fun a ha ↦ by
    obtain ⟨p, t, h, -, ht⟩ := hWe a (hAS.subset ha)
    exact ⟨p, t, h, ht⟩
  obtain ⟨h, hh, hth, hCh⟩ := D.patterns.cover t ht.1 C hC hCκ hCc
  have hta : t ⊆ above h i := by
    rw [← ht.above_eq]
    exact above_mono hth
  obtain ⟨q, hq, h₁, h₂, h₃⟩ := wit_of_selects hg hk hb hik hi hA hAS hU hh
    (fun p t ha ↦ (hCd p t ha).trans hCh) hs fun s' hs' hle w hw hhw ↦ by
      have h₁ := hdense s' hs' hle w hw.1 hw.2 (hta.trans hhw)
      rw [below_perp_iff hg hs' hw] at h₁
      unfold Rejects at h₁
      push Not at h₁
      obtain ⟨s'', hs'', h₂, w', hw', h₃, h₄, r, hr, u, hu, h₅, h₆, h₇⟩ := h₁
      exact ⟨s'', hs'', h₂, w', ⟨hw', h₃⟩, h₄,
        (mem_wit.mp h₅).2.2.mono hg hk hb hik hi hs'' h₆ h₇⟩
  exact ⟨_, Tail.above hh hi.mem, hta, q, hq, h₁, h₂.above, by
    rwa [above_above (D.patterns.isFunction h hh) hik]⟩

/-- Witnesses compose. -/
theorem Wit.glue (hij : i ⊆ j) (hjk : j ⊆ k) (ha : Along i q t) (ht : D.Tail i t)
    (hw : D.Tail j w) (htw : above t j ⊆ w)
    (h : D.Wit j k U q w) : ∃ w', D.Tail i w' ∧ t ⊆ w' ∧ D.Wit i k U (restrict q i) w' := by
  obtain ⟨c, hc, hcq, h₁, h₂⟩ := h
  have hf := D.patterns.isFunction t ht.1
  have hfw := D.patterns.isFunction w hw.1
  have hT : t ∪ w ∈ D.T := D.patterns.union t ht.1 w hw.1 (isFunction_union hf hfw
    fun a b b' h h' ↦ hfw.2 _ _ _ (htw (pair_mem_above.mpr ⟨h, hw.2 a (dom_of_mem h')⟩)) h')
  refine ⟨t ∪ w, ⟨hT, fun a h ↦ ?_⟩, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), c, hc, ?_, ?_, ?_⟩
  · rw [dom_union, ZFSet.mem_union] at h
    exact h.elim (ht.2 a) fun h h' ↦ hw.2 a h (hij h')
  · rw [← hcq, restrict_restrict' hij]
  · intro a e he hai
    by_cases haj : a ∈ j
    · obtain ⟨g, x, h₃, h₄⟩ := ha a e (hcq ▸ pair_mem_restrict.mpr ⟨he, haj⟩) hai
      exact ⟨g, x, h₃, ZFSet.mem_union.mpr (.inl h₄)⟩
    · obtain ⟨g, x, h₃, h₄⟩ := h₁ a e he haj
      exact ⟨g, x, h₃, ZFSet.mem_union.mpr (.inr h₄)⟩
  · convert h₂ using 1
    refine ext_pairs (fun z hz ↦ (D.patterns.isFunction _ hT).1 z (above_subset hz))
      (fun z hz ↦ hfw.1 z (above_subset hz)) fun a b ↦ ?_
    simp only [pair_mem_above, ZFSet.mem_union]
    constructor
    · rintro ⟨h | h, hak⟩
      · exact ⟨htw (pair_mem_above.mpr ⟨h, fun h' ↦ hak (hjk h')⟩), hak⟩
      · exact ⟨h, hak⟩
    · exact fun h ↦ ⟨.inr h.1, h.2⟩

/-- **Pure truth between two cuts.** Densely many pairs at the cut `i` are witnesses for rejecting
a given event at the cut `k`, or for rejecting its orthogonal complement. -/
@[expose] def PureTruth (D : GuideData M) (i k : ZFSet.{u}) : Prop :=
  ∀ U ∈ M, ∀ s ∈ D.conds i, ∀ t, D.Tail i t → ∃ s' ∈ D.conds i, D.Le s' s ∧ ∃ t', D.Tail i t' ∧
    t ⊆ t' ∧ (D.Wit i k U s' t' ∨ D.Wit i k (D.perp k U) s' t')

theorem pureTruth_refl (h : D.Good D.κ) : D.PureTruth i i := by
  intro U _ s hs t ht
  obtain ⟨s', hs', h₁, t', ht', h₂, h₃⟩ := exists_rejects (U := U) h hs ht
  have hc := D.mem_conds.mp hs'
  have ha : Along i s' t' := fun j e he hj ↦ (hj (hc.2 (dom_of_mem he))).elim
  have hr := restrict_eq_self' hc.1.isFunction hc.2
  refine ⟨s', hs', h₁, t', ht', h₂, h₃.imp ?_ ?_⟩ <;>
  · intro h
    exact ⟨s', hs', hr, ha, by rwa [ht'.above_eq]⟩

/-- Pure truth composes. -/
theorem PureTruth.trans (hg : D.Good D.κ) (hk : D.Cut k) (hj : D.Cut j) (hb : D.b ⊆ i)
    (hij : i ⊆ j) (hjk : j ⊆ k) (hc : D.TailCCC j) (h₁ : D.PureTruth i j)
    (h₂ : D.PureTruth j k) : D.PureTruth i k := by
  intro U hU s hs t ht
  have hp := perp_mem (D := D) hk.mem hU
  have hV := wit_mem (D := D) hj.mem hk.mem hp
  obtain ⟨s', hs', hle, t', ht', htt, h⟩ := h₁ _ hV s hs t ht
  have key {X : ZFSet.{u}} (hX : X ∈ M) {q : ZFSet.{u}} (hq : q ∈ D.conds j)
      (hqs : restrict q i = s') (ha : Along i q t')
      (hr : D.Rejects j (D.perp j (D.wit j k X)) q (above t' j)) :
      ∃ w, D.Tail i w ∧ t ⊆ w ∧ D.Wit i k X s' w := by
    obtain ⟨w, hw, htw, hwit⟩ := exists_wit hg hk (hb.trans hij) hjk hj hc hX hq
      (Tail.above ht'.1 hj.mem) hr
    obtain ⟨w', hw', htw', h⟩ := hwit.glue hij hjk ha ht' hw htw
    exact ⟨w', hw', htt.trans htw', hqs ▸ h⟩
  rcases h with ⟨q, hq, hqs, ha, hr⟩ | ⟨q, hq, hqs, ha, hr⟩
  · obtain ⟨w, hw, htw, h⟩ := key hU hq hqs ha fun p hp' hpq w hw hwj htw hbel ↦ by
      rw [below_perp_iff hg hp' ⟨hw, hwj⟩] at hbel
      obtain ⟨p', hp'', h₃, w', hw', h₄, h₅ | h₅⟩ := h₂ U hU p hp' w ⟨hw, hwj⟩
      · exact hbel p' hp'' h₃ w' hw'.1 hw'.2 h₄ ⟨p', hp'', w', hw'.1,
          mem_wit.mpr ⟨hp'', hw', h₅⟩, hg.le_refl (cond_of_mem hp''), fun _ h ↦ h⟩
      · exact hr p' hp'' (hg.le_trans (cond_of_mem hp'') (cond_of_mem hp') (cond_of_mem hq) h₃ hpq)
          w' hw'.1 hw'.2 (htw.trans h₄) ⟨p', hp'', w', hw'.1, mem_wit.mpr ⟨hp'', hw', h₅⟩,
            hg.le_refl (cond_of_mem hp''), fun _ h ↦ h⟩
    exact ⟨s', hs', hle, w, hw, htw, .inl h⟩
  · obtain ⟨w, hw, htw, h⟩ := key hp hq hqs ha hr
    exact ⟨s', hs', hle, w, hw, htw, .inr h⟩

end GuideData

end TopologyByExample.Forcing.EightModels

end
