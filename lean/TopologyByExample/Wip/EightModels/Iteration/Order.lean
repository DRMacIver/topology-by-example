/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Conditions
import TopologyByExample.Forcing.Internal.Selector

/-!
# The order of an iteration with coherent countable supports

We prove that the conditions with stages below a cut form a preorder as soon as the earlier stages
are iterands. A stronger prefix can be attached to a condition, and two conditions whose guides
above a cut lie in one pattern are compatible below every common extension of their prefixes.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

theorem pair_mem_pairSep_iff {R : ZFSet.{u} → ZFSet.{u} → Prop} {a b x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ ZFSet.pairSep R a b ↔ x ∈ a ∧ y ∈ b ∧ R x y := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x', hx, y', hy, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hx, hy, h⟩
  · exact fun ⟨hx, hy, h⟩ ↦ ⟨x, hx, y, hy, rfl, h⟩

section Along

variable {i j p s t : ZFSet.{u}}

theorem Along.mono_cut (h : Along i p t) (hj : i ⊆ j) : Along j p t :=
  fun a e he ha ↦ h a e he fun h' ↦ ha (hj h')

theorem Along.mono_pattern (h : Along i p t) (hs : t ⊆ s) : Along i p s := fun a e he ha ↦
  let ⟨g, x, h₁, h₂⟩ := h a e he ha
  ⟨g, x, h₁, hs h₂⟩

theorem Along.above (h : Along i p t) : Along i p (above t i) := fun a e he ha ↦
  let ⟨g, x, h₁, h₂⟩ := h a e he ha
  ⟨g, x, h₁, pair_mem_above.mpr ⟨h₂, ha⟩⟩

end Along

namespace GuideData

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D : GuideData M} {i j k p q r s t : ZFSet.{u}}

/-- All stages below `k` are iterands, or belong to the base. -/
@[expose] def Good (D : GuideData M) (k : ZFSet.{u}) : Prop :=
  ∀ j ∈ k, ∃ Q, D.IsStage j Q ∧ EntryOrder Q (D.Ent j) (D.Rel j) ∧
    (j ∉ D.b → IsIterand Q (D.Ent j) (D.Rel j))

theorem Good.mono (h : D.Good k) (hi : i ⊆ k) : D.Good i := fun j hj ↦ h j (hi hj)

/-- An initial segment of the stages. -/
structure Cut (D : GuideData M) (k : ZFSet.{u}) : Prop where
  mem : k ∈ M
  ord : ZFSet.IsOrdinal k
  subset : k ⊆ D.κ

theorem Cut.of_mem (hk : D.Cut k) (hj : j ∈ k) : D.Cut j :=
  ⟨trans hk.mem hj, hk.ord.mem hj, (hk.ord.isTransitive _ hj).trans hk.subset⟩

theorem Cond.pair_entry (h : D.Cond p) {e : ZFSet.{u}} (he : ZFSet.pair j e ∈ p) : D.Ent j e :=
  h.subset he

theorem Cond.restrict (h : D.Cond p) (hi : i ∈ M) : D.Cond (restrict p i) := by
  obtain ⟨t, ht, hf⟩ := h.fits
  have hr := restrict_mem h.mem hi
  refine ⟨hr, fun _ hz ↦ h.subset (restrict_subset hz), isFunction_restrict h.isFunction,
    fun _ hz ↦ h.dom_subset (dom_mono restrict_subset hz),
    isCountableIn_of_subset (dom_mem hr) (dom_mem h.mem) (dom_mono restrict_subset) h.countable,
    Forcing.restrict t i, D.patterns.subset t ht _ (restrict_mem (D.patterns_mem ht) hi)
      restrict_subset, fun j g ↦ ?_⟩
  simp only [pair_mem_restrict, hf j g]
  constructor
  · rintro ⟨⟨h₁, x, h₂⟩, h₃⟩
    exact ⟨h₁, x, h₂, h₃⟩
  · rintro ⟨h₁, x, h₂, h₃⟩
    exact ⟨⟨h₁, x, h₂⟩, h₃⟩

theorem restrict_mem_conds (hp : D.Cond p) (hi : i ∈ M) : Forcing.restrict p i ∈ D.conds i :=
  D.mem_conds.mpr ⟨hp.restrict hi, fun j hj ↦ by
    rw [dom_restrict] at hj
    exact (ZFSet.mem_inter.mp hj).2⟩

theorem conds_mono (h : i ⊆ k) : D.conds i ⊆ D.conds k := fun _ hp ↦
  have hp := D.mem_conds.mp hp
  D.mem_conds.mpr ⟨hp.1, hp.2.trans h⟩

theorem dom_of_mem {e : ZFSet.{u}} (h : ZFSet.pair j e ∈ p) : j ∈ dom p := mem_dom.mpr ⟨e, h⟩

/-! ### Preorder -/

theorem Good.refl (h : D.Good k) (hk : D.Cut k) (hp : p ∈ D.conds k) : D.Le p p := by
  intro j e he
  have hp' := D.mem_conds.mp hp
  have hj := hp'.2 (dom_of_mem he)
  obtain ⟨Q, hQ, hE, -⟩ := h j hj
  exact ⟨e, he, hE.refl _ (hQ.P_eq ▸ restrict_mem_conds hp'.1 (hk.of_mem hj).mem) e
    (hp'.1.pair_entry he)⟩

theorem Le.of_subset (h : D.Le q p) (hr : r ⊆ p) : D.Le q r := fun _ _ he ↦ h _ _ (hr he)

theorem Le.dom_subset (h : D.Le q p) (hp : IsFunction p) : dom p ⊆ dom q := by
  intro j hj
  obtain ⟨e', he, -⟩ := h j _ (pair_apply_mem hp hj)
  exact dom_of_mem he

/-- Restricting both conditions to a cut keeps their order. -/
theorem Le.restrict (h : D.Le q p) (hi : ZFSet.IsOrdinal i) :
    D.Le (Forcing.restrict q i) (Forcing.restrict p i) := by
  intro j e he
  obtain ⟨he, hj⟩ := pair_mem_restrict.mp he
  obtain ⟨e', he', hr⟩ := h j e he
  exact ⟨e', pair_mem_restrict.mpr ⟨he', hj⟩, by
    rwa [restrict_restrict' (hi.isTransitive _ hj)]⟩

/-- Comparison with a condition at a cut depends only on the restriction to the cut. -/
theorem le_restrict_iff (hi : ZFSet.IsOrdinal i) (hp : dom p ⊆ i) :
    D.Le (Forcing.restrict q i) p ↔ D.Le q p := by
  constructor
  · intro h j e he
    obtain ⟨e', he', hr⟩ := h j e he
    obtain ⟨he', hj⟩ := pair_mem_restrict.mp he'
    rw [restrict_restrict' (hi.isTransitive _ hj)] at hr
    exact ⟨e', he', hr⟩
  · intro h j e he
    obtain ⟨e', he', hr⟩ := h j e he
    have hj := hp (dom_of_mem he)
    exact ⟨e', pair_mem_restrict.mpr ⟨he', hj⟩, by
      rwa [restrict_restrict' (hi.isTransitive _ hj)]⟩

/-- Order at a stage of a good cut. -/
theorem IsStage.le {Q : ForcingPoset M} (hQ : D.IsStage j Q) (hj : D.Cut j) (hq : D.Cond q)
    (hp : D.Cond p) (h : D.Le q p) : Q.Le (Forcing.restrict q j) (Forcing.restrict p j) :=
  (hQ.le_iff _ _).mpr
    ⟨restrict_mem_conds hq hj.mem, restrict_mem_conds hp hj.mem, h.restrict hj.ord⟩

theorem Good.trans (h : D.Good k) (hk : D.Cut k) (hr : r ∈ D.conds k) (hq : q ∈ D.conds k)
    (hp : p ∈ D.conds k) (hrq : D.Le r q) (hqp : D.Le q p) : D.Le r p := by
  intro j e he
  have hj := (D.mem_conds.mp hp).2 (dom_of_mem he)
  have hr' := (D.mem_conds.mp hr).1
  have hq' := (D.mem_conds.mp hq).1
  obtain ⟨Q, hQ, hE, -⟩ := h j hj
  obtain ⟨e₁, he₁, h₁⟩ := hqp j e he
  obtain ⟨e₂, he₂, h₂⟩ := hrq j e₁ he₁
  have hjM := hk.of_mem hj
  exact ⟨e₂, he₂, hE.trans _ (hQ.P_eq ▸ restrict_mem_conds hr' hjM.mem) _ _ _ h₂
    (hE.mono _ _ _ _ (hQ.le hjM hr' hq' hrq) h₁)⟩

theorem empty_mem_conds : ∅ ∈ D.conds k := by
  have h0 : dom (∅ : ZFSet.{u}) = ∅ := by
    ext z
    simp [mem_dom]
  obtain ⟨t, ht⟩ := D.patterns.nonempty
  refine D.mem_conds.mpr ⟨⟨empty_mem M, ZFSet.empty_subset _, ⟨by simp, by simp⟩, ?_, ?_,
    ∅, D.patterns.subset t ht _ (empty_mem M) (ZFSet.empty_subset _), by simp [Fits]⟩, ?_⟩ <;>
  rw [h0]
  · exact ZFSet.empty_subset _
  · exact isCountableIn_empty
  · exact ZFSet.empty_subset _

/-- The conditions with stages below a good cut form a forcing poset. -/
theorem Good.exists_stage (h : D.Good k) (hk : D.Cut k) : ∃ Q, D.IsStage k Q ∧ Q.one = ∅ := by
  have hC := D.conds_mem hk.mem
  let L := ZFSet.pairSep D.Le (D.conds k) (D.conds k)
  have hL {q p : ZFSet.{u}} : ZFSet.pair q p ∈ L ↔ q ∈ D.conds k ∧ p ∈ D.conds k ∧ D.Le q p :=
    pair_mem_pairSep_iff
  refine ⟨⟨D.conds k, L, ∅, hC, pairSep_mem D.definable_le hC hC, empty_mem M,
    empty_mem_conds, fun z hz ↦ ?_, fun p hp ↦ hL.mpr ⟨hp, hp, h.refl hk hp⟩,
    fun p q r h₁ h₂ ↦ ?_, fun p hp ↦ hL.mpr ⟨hp, empty_mem_conds, fun j e he ↦
      (ZFSet.notMem_empty _ he).elim⟩⟩, ⟨rfl, fun _ _ ↦ hL⟩, rfl⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨hp, hq, hpq⟩ := hL.mp h₁
    obtain ⟨-, hr, hqr⟩ := hL.mp h₂
    exact hL.mpr ⟨hp, hr, h.trans hk hp hq hr hpq hqr⟩

/-! ### Attaching a prefix -/

/-- A function which is a condition below a cut and follows a pattern above it is a condition. -/
theorem cond_of_along (hb : D.b ⊆ i) (hp : p ∈ M) (hE : p ⊆ D.E) (hf : IsFunction p)
    (hd : dom p ⊆ D.κ) (hc : IsCountableIn M (dom p)) (hi : D.Cond (Forcing.restrict p i))
    (ht : t ∈ D.T) (ha : Along i p t) : D.Cond p := by
  obtain ⟨t₁, ht₁, hf₁⟩ := hi.fits
  have htM := D.patterns_mem ht
  have hiv {y : ZFSet.{u}} (hy : y ∈ t) : ∃ j g, y = ZFSet.pair j g :=
    (D.patterns.isFunction t ht).1 y hy
  obtain ⟨t₂, h₂, h₂'⟩ : ∃ t₂ ∈ D.T, ∀ j g, ZFSet.pair j g ∈ t₂ ↔
      j ∉ i ∧ ∃ x, ZFSet.pair j (ZFSet.pair g x) ∈ p := by
    have hrM := hi.mem
    let t₂ := ZFSet.sep (fun y ↦ ∃ j ∈ M, ∃ g ∈ M, ∃ x ∈ M, y = ZFSet.pair j g ∧
      ZFSet.pair j (ZFSet.pair g x) ∈ p ∧
        ZFSet.pair j (ZFSet.pair g x) ∉ Forcing.restrict p i) t
    refine ⟨t₂, D.patterns.subset t ht _ (sep_mem_of_definable (by zfdef) htM)
      ZFSet.sep_subset, fun j g ↦ ?_⟩
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, j', -, g', -, x, -, he, h₁, h₂⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨fun hj ↦ h₂ (pair_mem_restrict.mpr ⟨h₁, hj⟩), x, h₁⟩
    · rintro ⟨hj, x, hx⟩
      obtain ⟨g', x', he, hg⟩ := ha j _ hx hj
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hm := of_pair_mem (TransitiveModel.trans hp hx)
      have hm' := of_pair_mem hm.2
      exact ⟨hg, j, hm.1, g, hm'.1, x, hm'.2, rfl, hx,
        fun h ↦ hj (pair_mem_restrict.mp h).2⟩
  have hf₁' (j g : ZFSet.{u}) (h : ZFSet.pair j g ∈ t₁) : j ∈ i := by
    obtain ⟨-, x, hx⟩ := (hf₁ j g).mp h
    exact (pair_mem_restrict.mp hx).2
  refine ⟨hp, hE, hf, hd, hc, t₁ ∪ t₂, D.patterns.union _ ht₁ _ h₂ (isFunction_union
    (D.patterns.isFunction _ ht₁) (D.patterns.isFunction _ h₂) fun j g g' h h' ↦
      (((h₂' j g').mp h').1 (hf₁' j g h)).elim), fun j g ↦ ?_⟩
  rw [ZFSet.mem_union, hf₁, h₂']
  constructor
  · rintro (⟨h₁, x, hx⟩ | ⟨h₁, x, hx⟩)
    · exact ⟨h₁, x, (pair_mem_restrict.mp hx).1⟩
    · exact ⟨fun h ↦ h₁ (hb h), x, hx⟩
  · rintro ⟨h₁, x, hx⟩
    by_cases hj : j ∈ i
    · exact .inl ⟨h₁, x, pair_mem_restrict.mpr ⟨hx, hj⟩⟩
    · exact .inr ⟨hj, x, hx⟩

/-- The guides of a condition above the base are given by its pattern. -/
theorem along_of_fits (h : D.Good k) (hp : p ∈ D.conds k) (ht : D.Fits p t) :
    Along D.b p t := by
  intro j e he hj
  have hp' := D.mem_conds.mp hp
  obtain ⟨Q, -, -, hI⟩ := h j (hp'.2 (dom_of_mem he))
  obtain ⟨g, x, rfl⟩ := (hI hj).entry e (hp'.1.pair_entry he)
  exact ⟨g, x, rfl, (ht j g).mpr ⟨hj, x, he⟩⟩

/-- The condition `q` with its part below `i` replaced by `s`. -/
@[expose] def graft (s i q : ZFSet.{u}) : ZFSet.{u} := s ∪ above q i

theorem pair_mem_graft {e : ZFSet.{u}} :
    ZFSet.pair j e ∈ graft s i q ↔ ZFSet.pair j e ∈ s ∨ ZFSet.pair j e ∈ q ∧ j ∉ i := by
  rw [graft, ZFSet.mem_union, pair_mem_above]

/-- Gluing a condition below a cut and a function above it. -/
theorem glue_mem (hb : D.b ⊆ i) (hik : i ⊆ k) (hi : i ∈ M) (hk : D.Cut k) (hs : s ∈ D.conds i)
    (hq : q ∈ M) (hE : ∀ j e, ZFSet.pair j e ∈ q → j ∉ i → j ∈ k ∧ D.Ent j e)
    (hf : IsFunction q) (hc : IsCountableIn M (dom q)) (ht : t ∈ D.T) (ha : Along i q t) :
    graft s i q ∈ D.conds k ∧ Forcing.restrict (graft s i q) i = s ∧
      Along i (graft s i q) t := by
  have hs' := D.mem_conds.mp hs
  have hsi {j e : ZFSet.{u}} (h : ZFSet.pair j e ∈ s) : j ∈ i := hs'.2 (dom_of_mem h)
  have hm : graft s i q ∈ M := union_mem hs'.1.mem (above_mem hq hi)
  have haf : IsFunction (above q i) := isFunction_mono hf above_subset
  have hF : IsFunction (graft s i q) := isFunction_union hs'.1.isFunction haf
    fun j e e' h h' ↦ ((pair_mem_above.mp h').2 (hsi h)).elim
  have hr : Forcing.restrict (graft s i q) i = s := by
    refine ext_pairs (fun z hz ↦ hF.1 z (restrict_subset hz)) hs'.1.isFunction.1 fun j e ↦ ?_
    rw [pair_mem_restrict, pair_mem_graft]
    exact ⟨fun h ↦ h.1.elim id fun h' ↦ (h'.2 h.2).elim, fun h ↦ ⟨.inl h, hsi h⟩⟩
  have hal : Along i (graft s i q) t := fun j e he hj ↦
    (pair_mem_graft.mp he).elim (fun h ↦ (hj (hsi h)).elim) fun h ↦ ha j e h.1 hj
  have hdk : dom (graft s i q) ⊆ k := by
    intro j hj
    obtain ⟨e, he⟩ := mem_dom.mp hj
    exact (pair_mem_graft.mp he).elim (fun h ↦ hik (hsi h)) fun h ↦ (hE j e h.1 h.2).1
  refine ⟨D.mem_conds.mpr ⟨cond_of_along hb hm (fun z hz ↦ ?_) hF (hdk.trans hk.subset) ?_
    (hr.symm ▸ hs'.1) ht hal, hdk⟩, hr, hal⟩
  · obtain ⟨j, e, rfl⟩ := hF.1 z hz
    exact (pair_mem_graft.mp hz).elim (fun h ↦ hs'.1.subset h) fun h ↦ (hE j e h.1 h.2).2
  · rw [graft, dom_union]
    have h₁ := dom_mem (above_mem hq hi)
    exact isCountableIn_union (dom_mem hs'.1.mem) h₁ hs'.1.countable
      (isCountableIn_of_subset h₁ (dom_mem hq) (dom_mono above_subset) hc)

/-- **Attaching a prefix.** A stronger prefix can be attached to a condition. -/
theorem Good.attach (h : D.Good k) (hk : D.Cut k) (hb : D.b ⊆ i) (hi : i ⊆ k) (hiM : i ∈ M)
    (hio : ZFSet.IsOrdinal i) (hq : q ∈ D.conds k) (hs : s ∈ D.conds i)
    (hsq : D.Le s (Forcing.restrict q i)) :
    graft s i q ∈ D.conds k ∧
      Forcing.restrict (graft s i q) i = s ∧
      (∀ t, Along i q t → Along i (graft s i q) t) ∧
      D.Le (graft s i q) q := by
  have hq' := D.mem_conds.mp hq
  obtain ⟨t, ht, hf⟩ := hq'.1.fits
  have ha := (along_of_fits h hq hf).mono_cut hb
  obtain ⟨h₁, h₂, h₃⟩ := glue_mem hb hi hiM hk hs hq'.1.mem
    (fun j e he _ ↦ ⟨hq'.2 (dom_of_mem he), hq'.1.pair_entry he⟩) hq'.1.isFunction hq'.1.countable
    ht ha
  refine ⟨h₁, h₂, fun t' ht' j e he hj ↦ (pair_mem_graft.mp he).elim
    (fun h ↦ (hj ((D.mem_conds.mp hs).2 (dom_of_mem h))).elim) fun h ↦ ht' j e h.1 hj, ?_⟩
  intro j e he
  by_cases hj : j ∈ i
  · obtain ⟨e', he', hr⟩ := hsq j e (pair_mem_restrict.mpr ⟨he, hj⟩)
    refine ⟨e', pair_mem_graft.mpr (.inl he'), ?_⟩
    rwa [← restrict_restrict' (hio.isTransitive _ hj), h₂]
  · have hjk := hq'.2 (dom_of_mem he)
    obtain ⟨Q, hQ, hE, -⟩ := h j hjk
    exact ⟨e, pair_mem_graft.mpr (.inr ⟨he, hj⟩), hE.refl _ (hQ.P_eq ▸ restrict_mem_conds
      (D.mem_conds.mp h₁).1 (hk.of_mem hjk).mem) e (hq'.1.pair_entry he)⟩

/-- **Amalgamation.** Two conditions whose guides above a cut lie in one pattern have a common
extension with any prescribed common extension of their prefixes, along the same pattern. -/
theorem Good.amalgamate (h : D.Good k) (hk : D.Cut k) (hb : D.b ⊆ i) (hi : i ⊆ k) (hiM : i ∈ M)
    (hio : ZFSet.IsOrdinal i) (hp : p ∈ D.conds k) (hq : q ∈ D.conds k) (hs : s ∈ D.conds i)
    (hsp : D.Le s (Forcing.restrict p i)) (hsq : D.Le s (Forcing.restrict q i)) (ht : t ∈ D.T)
    (hpt : Along i p t) (hqt : Along i q t) :
    ∃ r ∈ D.conds k, Forcing.restrict r i = s ∧ Along i r t ∧ D.Le r p ∧ D.Le r q := by
  have hp' := D.mem_conds.mp hp
  have hq' := D.mem_conds.mp hq
  have hpM := hp'.1.mem
  have hqM := hq'.1.mem
  have htM := D.patterns_mem ht
  have hCM := D.conds_mem hk.mem
  have hLM := D.L_mem
  have hEM := D.E_mem
  let I := dom p ∪ dom q
  have hI : I ∈ M := union_mem (dom_mem hpM) (dom_mem hqM)
  let P (j e : ZFSet.{u}) : Prop := j ∉ i → D.Ent j e ∧ (∃ g ∈ M, ∃ x ∈ M, e = ZFSet.pair g x ∧
    ZFSet.pair j g ∈ t) ∧ ∀ c ∈ D.conds k, dom c ⊆ j → ∀ e₁ ∈ M,
      ZFSet.pair j e₁ ∈ p ∨ ZFSet.pair j e₁ ∈ q → D.Rel j c e e₁
  have hP : Definable2 M P := by
    unfold P Ent Rel
    zfdef
  have hIk : I ⊆ k := fun j hj ↦ (ZFSet.mem_union.mp hj).elim (hp'.2 ·) (hq'.2 ·)
  have hex : ∀ j ∈ I, ∃ e ∈ ran D.E, P j e := by
    intro j hj
    by_cases hji : j ∈ i
    · rcases ZFSet.mem_union.mp hj with hj | hj
      · exact ⟨_, mem_ran.mpr ⟨j, hp'.1.subset (pair_apply_mem hp'.1.isFunction hj)⟩,
          fun h ↦ (h hji).elim⟩
      · exact ⟨_, mem_ran.mpr ⟨j, hq'.1.subset (pair_apply_mem hq'.1.isFunction hj)⟩,
          fun h ↦ (h hji).elim⟩
    · obtain ⟨Q, hQ, hE, hIt⟩ := h j (hIk hj)
      have hIt := hIt fun hjb ↦ hji (hb hjb)
      have hcQ {c : ZFSet.{u}} (hc : c ∈ D.conds k) (hcj : dom c ⊆ j) : c ∈ Q.P :=
        hQ.P_eq ▸ D.mem_conds.mpr ⟨(D.mem_conds.mp hc).1, hcj⟩
      have hsingle {p q : ZFSet.{u}} (hp : D.Cond p) (hpt : Along i p t) (hjp : j ∈ dom p)
          (hjq : j ∉ dom q) : ∃ e, D.Ent j e ∧ (∃ g ∈ M, ∃ x ∈ M, e = ZFSet.pair g x ∧
            ZFSet.pair j g ∈ t) ∧ ∀ c ∈ D.conds k, dom c ⊆ j → ∀ e₁ ∈ M,
              ZFSet.pair j e₁ ∈ p ∨ ZFSet.pair j e₁ ∈ q → D.Rel j c e e₁ := by
        have he := pair_apply_mem hp.isFunction hjp
        obtain ⟨g, x, hgx, hg⟩ := hpt j _ he hji
        have hm := of_pair_mem (hgx ▸ (of_pair_mem (TransitiveModel.trans hp.mem he)).2)
        refine ⟨_, hp.pair_entry he, ⟨g, hm.1, x, hm.2, hgx, hg⟩, fun c hc hcj e₁ _ h₁ ↦ ?_⟩
        rcases h₁ with h₁ | h₁
        · rw [← hp.isFunction.2 _ _ _ he h₁]
          exact hE.refl c (hcQ hc hcj) _ (hp.pair_entry he)
        · exact (hjq (dom_of_mem h₁)).elim
      suffices ∃ e, D.Ent j e ∧ (∃ g ∈ M, ∃ x ∈ M, e = ZFSet.pair g x ∧ ZFSet.pair j g ∈ t) ∧
          ∀ c ∈ D.conds k, dom c ⊆ j → ∀ e₁ ∈ M, ZFSet.pair j e₁ ∈ p ∨ ZFSet.pair j e₁ ∈ q →
            D.Rel j c e e₁ by
        obtain ⟨e, he, h⟩ := this
        exact ⟨e, mem_ran.mpr ⟨j, he⟩, fun _ ↦ ⟨he, h⟩⟩
      by_cases hjp : j ∈ dom p <;> by_cases hjq : j ∈ dom q
      · have he := pair_apply_mem hp'.1.isFunction hjp
        have he' := pair_apply_mem hq'.1.isFunction hjq
        obtain ⟨g, x, hgx, hg⟩ := hpt j _ he hji
        obtain ⟨g', y, hgy, hg'⟩ := hqt j _ he' hji
        obtain rfl := (D.patterns.isFunction t ht).2 _ _ _ hg hg'
        rw [hgx] at he
        rw [hgy] at he'
        obtain ⟨z, hz, hz'⟩ := hIt.inter g x y (hp'.1.pair_entry he) (hq'.1.pair_entry he')
        have hm := of_pair_mem (of_pair_mem (TransitiveModel.trans D.E_mem hz)).2
        refine ⟨_, hz, ⟨g, hm.1, z, hm.2, rfl, hg⟩, fun c hc hcj e₁ _ h₁ ↦ ?_⟩
        rcases h₁ with h₁ | h₁
        · rw [← hp'.1.isFunction.2 _ _ _ he h₁]
          exact (hz' c (hcQ hc hcj)).1
        · rw [← hq'.1.isFunction.2 _ _ _ he' h₁]
          exact (hz' c (hcQ hc hcj)).2
      · exact hsingle hp'.1 hpt hjp hjq
      · obtain ⟨e, h₁, h₂, h₃⟩ := hsingle hq'.1 hqt hjq hjp
        exact ⟨e, h₁, h₂, fun c hc hcj e₁ hm he ↦ h₃ c hc hcj e₁ hm he.symm⟩
      · exact ((ZFSet.mem_union.mp hj).elim hjp hjq).elim
  obtain ⟨m, hm, hmf, hmP⟩ := exists_selector_of_definable hI (ran_mem D.E_mem) hP hex
  have hmF := isFunction_of_isFunc hmf
  have hmd := dom_eq_of_isFunc hmf
  have hme {j e : ZFSet.{u}} (he : ZFSet.pair j e ∈ m) : j ∈ I ∧ P j e := by
    have hj : j ∈ I := hmd ▸ dom_of_mem he
    exact ⟨hj, apply_eq_of_mem hmF he ▸ hmP j hj⟩
  obtain ⟨h₁, h₂, h₃⟩ := glue_mem (q := m) hb hi hiM hk hs hm
    (fun j e he hj ↦ ⟨hIk (hme he).1, ((hme he).2 hj).1⟩) hmF
    (hmd ▸ isCountableIn_union (dom_mem hpM) (dom_mem hqM) hp'.1.countable hq'.1.countable) ht
    fun j e he hj ↦ by
      obtain ⟨-, ⟨g, -, x, -, h⟩, -⟩ := (hme he).2 hj
      exact ⟨g, x, h⟩
  have key {p' : ZFSet.{u}} (hpc : D.Cond p') (hpI : dom p' ⊆ I)
      (hsp : D.Le s (Forcing.restrict p' i)) (hsub : ∀ j e, ZFSet.pair j e ∈ p' →
        ZFSet.pair j e ∈ p ∨ ZFSet.pair j e ∈ q) :
      D.Le (graft s i m) p' := by
    intro j e he
    by_cases hj : j ∈ i
    · obtain ⟨e', he', hr⟩ := hsp j e (pair_mem_restrict.mpr ⟨he, hj⟩)
      refine ⟨e', pair_mem_graft.mpr (.inl he'), ?_⟩
      rwa [← restrict_restrict' (hio.isTransitive _ hj), h₂]
    · have hjI := hpI (dom_of_mem he)
      have hjm := pair_apply_mem hmF (hmd.symm ▸ hjI)
      have hc := restrict_mem_conds (D.mem_conds.mp h₁).1 (hk.of_mem (hIk hjI)).mem
      exact ⟨_, pair_mem_graft.mpr (.inr ⟨hjm, hj⟩), ((hme hjm).2 hj).2.2 _
        (conds_mono (hk.ord.isTransitive _ (hIk hjI)) hc) (D.mem_conds.mp hc).2 e
        (of_pair_mem (TransitiveModel.trans hpc.mem he)).2 (hsub j e he)⟩
  exact ⟨_, h₁, h₂, h₃, key hp'.1 (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hsp fun _ _ ↦ .inl,
    key hq'.1 (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hsq fun _ _ ↦ .inr⟩

end GuideData

end TopologyByExample.Forcing.EightModels

end
