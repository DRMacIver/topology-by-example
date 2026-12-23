/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Conditions
public import TopologyByExample.Wip.EightModels.Iteration.UltraNames

/-!
# Posets with the same small conditions

Let `Q` be a poset in a model `N`, and let `M` be a smaller transitive model. The *core* of `Q`
consists of the conditions in `M`. Assume that every condition is equivalent to one in the core, and
that every name for a set of natural numbers is equivalent to a name in `M`. Then the statements
that `K` names an ultrafilter, that `e` is an entry, and that `e'` is stronger than `e`, for sets in
`M`, depend only on the core and its order. So they have the same meaning for two posets in
different models with the same core.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

variable {M N N' : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel N']
  {Q : ForcingPoset N} {Q' : ForcingPoset N'} {K a b c e e' p q r w x g : ZFSet.{u}}

/-- The conditions of `Q` which belong to `M`. -/
noncomputable def corePart (M : Set ZFSet.{u}) (Q : ForcingPoset N) : ZFSet.{u} :=
  open Classical in ZFSet.sep (· ∈ M) Q.P

/-- The order of the conditions of `Q` which belong to `M`. -/
noncomputable def coreLe (M : Set ZFSet.{u}) (Q : ForcingPoset N) : ZFSet.{u} :=
  open Classical in ZFSet.sep (fun z ↦ ∃ q p, z = ZFSet.pair q p ∧ q ∈ M ∧ p ∈ M) Q.le

omit [TransitiveModel M] in
theorem mem_corePart : p ∈ corePart M Q ↔ p ∈ Q.P ∧ p ∈ M := ZFSet.mem_sep

omit [TransitiveModel M] in
theorem mem_coreLe : ZFSet.pair q p ∈ coreLe M Q ↔ Q.Le q p ∧ q ∈ M ∧ p ∈ M := by
  refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨q, p, rfl, h⟩⟩)
  rintro ⟨q', p', h, h'⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact h'

omit [TransitiveModel M] in
theorem exists_pair_of_mem_coreLe {z : ZFSet.{u}} (hz : z ∈ coreLe M Q) :
    ∃ q p, z = ZFSet.pair q p := by
  obtain ⟨-, q, p, h, -⟩ := ZFSet.mem_sep.mp hz
  exact ⟨q, p, h⟩

/-- Every condition is equivalent to one in `M`, and every name for a set of natural numbers is
equivalent to one in `M`. -/
structure HasCore (M : Set ZFSet.{u}) (Q : ForcingPoset N) : Prop where
  dense : ∀ p ∈ Q.P, ∃ r ∈ Q.P, r ∈ M ∧ Q.Le r p ∧ Q.Le p r
  names : ∀ a ∈ N, ∃ a' ∈ M, ∀ q ∈ Q.P, SubName Q.P Q.le q a a' ∧ SubName Q.P Q.le q a' a

namespace HasCore

variable (hQ : HasCore M Q)
include hQ

omit [TransitiveModel M] in
private theorem exists_core (hp : p ∈ Q.P) : ∃ r ∈ corePart M Q, Q.Le r p ∧ Q.Le p r := by
  obtain ⟨r, hr, hrM, h⟩ := hQ.dense p hp
  exact ⟨r, mem_corePart.mpr ⟨hr, hrM⟩, h⟩

omit [TransitiveModel M] hQ in
private theorem le_core (hq : q ∈ corePart M Q) (hp : p ∈ corePart M Q) :
    ZFSet.pair q p ∈ coreLe M Q ↔ Q.Le q p :=
  mem_coreLe.trans (and_iff_left ⟨(mem_corePart.mp hq).2, (mem_corePart.mp hp).2⟩)

omit [TransitiveModel M] hQ in
private theorem core_P (hp : p ∈ corePart M Q) : p ∈ Q.P := (mem_corePart.mp hp).1

omit [TransitiveModel N] hQ in
private theorem right_mem (ha : a ∈ M) (h : ZFSet.pair w r ∈ a) : r ∈ M :=
  (of_pair_mem (trans ha h)).2

/-- The statement that one name is contained in another one only depends on the core. The names may
be names for subsets of any set `W`. -/
private theorem sub_iff {W : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hq : q ∈ corePart M Q) :
    (∀ n ∈ W, ∀ r ∈ Q.P, ZFSet.pair n r ∈ a → ∀ q' ∈ Q.P, ZFSet.pair q' q ∈ Q.le →
      ZFSet.pair q' r ∈ Q.le → ∃ q'' ∈ Q.P, ZFSet.pair q'' q' ∈ Q.le ∧ ∃ r' ∈ Q.P,
        ZFSet.pair q'' r' ∈ Q.le ∧ ZFSet.pair n r' ∈ b) ↔
    ∀ n ∈ W, ∀ r ∈ corePart M Q, ZFSet.pair n r ∈ a → ∀ q' ∈ corePart M Q,
      ZFSet.pair q' q ∈ coreLe M Q → ZFSet.pair q' r ∈ coreLe M Q → ∃ q'' ∈ corePart M Q,
        ZFSet.pair q'' q' ∈ coreLe M Q ∧ ∃ r' ∈ corePart M Q, ZFSet.pair q'' r' ∈ coreLe M Q ∧
          ZFSet.pair n r' ∈ b := by
  constructor
  · intro h n hn r hr hnr q' hq' h1 h2
    obtain ⟨q₁, hq₁, h3, r', hr', h4, h5⟩ := h n hn r (core_P hr) hnr q' (core_P hq')
      ((le_core hq' hq).mp h1) ((le_core hq' hr).mp h2)
    obtain ⟨q₂, hq₂, h6, -⟩ := hQ.exists_core hq₁
    have hr₁ : r' ∈ corePart M Q := mem_corePart.mpr ⟨hr', right_mem hb h5⟩
    exact ⟨q₂, hq₂, (le_core hq₂ hq').mpr (h6.trans h3), r', hr₁,
      (le_core hq₂ hr₁).mpr (h6.trans h4), h5⟩
  · intro h n hn r hr hnr q' hq' h1 h2
    have hr₁ : r ∈ corePart M Q := mem_corePart.mpr ⟨hr, right_mem ha hnr⟩
    obtain ⟨q₁, hq₁, h3, h4⟩ := hQ.exists_core hq'
    obtain ⟨q₂, hq₂, h5, r', hr', h6, h7⟩ := h n hn r hr₁ hnr q₁ hq₁
      ((le_core hq₁ hq).mpr (h3.trans h1)) ((le_core hq₁ hr₁).mpr (h3.trans h2))
    exact ⟨q₂, core_P hq₂, ForcingPoset.Le.trans ((le_core hq₂ hq₁).mp h5) h3, r', core_P hr',
      (le_core hq₂ hr').mp h6, h7⟩

private theorem subName_iff (ha : a ∈ M) (hb : b ∈ M) (hq : q ∈ corePart M Q) :
    SubName Q.P Q.le q a b ↔ SubName (corePart M Q) (coreLe M Q) q a b :=
  hQ.sub_iff ha hb hq

private theorem forcesSub_iff (ha : a ∈ M) (hb : b ∈ M) (hq : q ∈ corePart M Q) :
    ForcesSub Q.P Q.le q b a ↔ ForcesSub (corePart M Q) (coreLe M Q) q b a :=
  hQ.sub_iff ha hb hq

private theorem disjName_iff (ha : a ∈ M) (hb : b ∈ M) (hq : q ∈ corePart M Q) :
    DisjName Q.P Q.le q a b ↔ DisjName (corePart M Q) (coreLe M Q) q a b := by
  constructor
  · intro h n hn r hr r' hr' h1 h2 q' hq' h3 ⟨h4, h5⟩
    exact h n hn r (core_P hr) r' (core_P hr') h1 h2 q' (core_P hq') ((le_core hq' hq).mp h3)
      ⟨(le_core hq' hr).mp h4, (le_core hq' hr').mp h5⟩
  · intro h n hn r hr r' hr' h1 h2 q' hq' h3 ⟨h4, h5⟩
    have hr₁ : r ∈ corePart M Q := mem_corePart.mpr ⟨hr, right_mem ha h1⟩
    have hr₂ : r' ∈ corePart M Q := mem_corePart.mpr ⟨hr', right_mem hb h2⟩
    obtain ⟨q₁, hq₁, h6, -⟩ := hQ.exists_core hq'
    exact h n hn r hr₁ r' hr₂ h1 h2 q₁ hq₁ ((le_core hq₁ hq).mpr (h6.trans h3))
      ⟨(le_core hq₁ hr₁).mpr (h6.trans h4), (le_core hq₁ hr₂).mpr (h6.trans h5)⟩

omit hQ in
private theorem inName_iff (hK : ∀ z ∈ K, z ∈ M) (hq : q ∈ corePart M Q) :
    InName Q.P Q.le K q a ↔ InName (corePart M Q) (coreLe M Q) K q a := by
  constructor
  · rintro ⟨r, hr, h, h'⟩
    have hr₁ : r ∈ corePart M Q := mem_corePart.mpr ⟨hr, (of_pair_mem (hK _ h')).2⟩
    exact ⟨r, hr₁, (le_core hq hr₁).mpr h, h'⟩
  · rintro ⟨r, hr, h, h'⟩
    exact ⟨r, core_P hr, (le_core hq hr).mp h, h'⟩

omit hQ in
private theorem inName_mono (h : InName Q.P Q.le K q a) (hp : Q.Le p q) :
    InName Q.P Q.le K p a :=
  let ⟨r, hr, h1, h2⟩ := h
  ⟨r, hr, hp.trans h1, h2⟩

omit hQ in
private theorem subName_mono (h : SubName Q.P Q.le q a b) (hp : Q.Le p q) :
    SubName Q.P Q.le p a b := fun n hn r hr hnr q' hq' h1 ↦
  h n hn r hr hnr q' hq' (ForcingPoset.Le.trans h1 hp)

omit hQ in
private theorem subName_trans (h : SubName Q.P Q.le q a b) (h' : SubName Q.P Q.le q b c) :
    SubName Q.P Q.le q a c := by
  intro n hn r hr hnr q' hq' h1 h2
  obtain ⟨q₁, hq₁, h3, r₁, hr₁, h4, h5⟩ := h n hn r hr hnr q' hq' h1 h2
  obtain ⟨q₂, hq₂, h6, h7⟩ := h' n hn r₁ hr₁ h5 q₁ hq₁ (ForcingPoset.Le.trans h3 h1) h4
  exact ⟨q₂, hq₂, ForcingPoset.Le.trans h6 h3, h7⟩

omit hQ in
private theorem disjName_of_sub (h : DisjName Q.P Q.le q a b) (h' : SubName Q.P Q.le q c b) :
    DisjName Q.P Q.le q a c := by
  intro n hn r hr r' hr' h1 h2 q' hq' h3 ⟨h4, h5⟩
  obtain ⟨q₁, hq₁, h6, r₁, hr₁, h7, h8⟩ := h' n hn r' hr' h2 q' hq' h3 h5
  exact h n hn r hr r₁ hr₁ h1 h8 q₁ hq₁ (ForcingPoset.Le.trans h6 h3)
    ⟨ForcingPoset.Le.trans h6 h4, h7⟩

omit [TransitiveModel N] hQ in
private theorem name_mem {P le : ZFSet.{u}} (hK : ∀ z ∈ K, z ∈ M) (h : InName P le K q a) : a ∈ M :=
  let ⟨_, _, _, h⟩ := h
  (of_pair_mem (hK _ h)).1

omit [TransitiveModel M] hQ in
private theorem core_refl (hq : q ∈ corePart M Q) : ZFSet.pair q q ∈ coreLe M Q :=
  (le_core hq hq).mpr (Q.le_refl q (core_P hq))

/-- **Naming an ultrafilter depends only on the core.** -/
theorem ultraName_iff (hMN : M ⊆ N) (hK : ∀ z ∈ K, z ∈ M) :
    UltraName N Q.P Q.le K ↔ UltraName M (corePart M Q) (coreLe M Q) K := by
  constructor
  · intro h
    refine ⟨fun a ha q hq hqa m hm ↦ ?_, fun a ha b hb q hq hqa hqb ↦ ?_,
      fun a ha b hb q hq hqa hab ↦ ?_, fun b hb q hq ↦ ?_⟩
    · obtain ⟨q₁, hq₁, h1, n, hn, hmn, r, hr, h2, h3⟩ := h.often a (hMN ha) q (core_P hq)
        ((inName_iff hK hq).mpr hqa) m hm
      obtain ⟨q₂, hq₂, h4, -⟩ := hQ.exists_core hq₁
      have hr₁ : r ∈ corePart M Q := mem_corePart.mpr ⟨hr, right_mem ha h3⟩
      exact ⟨q₂, hq₂, (le_core hq₂ hq).mpr (h4.trans h1), n, hn, hmn, r, hr₁,
        (le_core hq₂ hr₁).mpr (h4.trans h2), h3⟩
    · obtain ⟨q₁, hq₁, h1, c, -, h2, h3, h4⟩ := h.inter a (hMN ha) b (hMN hb) q (core_P hq)
        ((inName_iff hK hq).mpr hqa) ((inName_iff hK hq).mpr hqb)
      obtain ⟨q₂, hq₂, h5, -⟩ := hQ.exists_core hq₁
      have hc := name_mem hK h2
      exact ⟨q₂, hq₂, (le_core hq₂ hq).mpr (h5.trans h1), c, hc,
        (inName_iff hK hq₂).mp (inName_mono h2 h5),
        (hQ.subName_iff hc ha hq₂).mp (subName_mono h3 h5),
        (hQ.subName_iff hc hb hq₂).mp (subName_mono h4 h5)⟩
    · obtain ⟨q₁, hq₁, h1, c, -, h2, h3, h4⟩ := h.upward a (hMN ha) b (hMN hb) q (core_P hq)
        ((inName_iff hK hq).mpr hqa) ((hQ.subName_iff ha hb hq).mpr hab)
      obtain ⟨q₂, hq₂, h5, -⟩ := hQ.exists_core hq₁
      have hc := name_mem hK h2
      exact ⟨q₂, hq₂, (le_core hq₂ hq).mpr (h5.trans h1), c, hc,
        (inName_iff hK hq₂).mp (inName_mono h2 h5),
        (hQ.subName_iff hc hb hq₂).mp (subName_mono h3 h5),
        (hQ.subName_iff hb hc hq₂).mp (subName_mono h4 h5)⟩
    · obtain ⟨q₁, hq₁, h1, c, -, h2, h3⟩ := h.ultra b (hMN hb) q (core_P hq)
      obtain ⟨q₂, hq₂, h5, -⟩ := hQ.exists_core hq₁
      have hc := name_mem hK h2
      refine ⟨q₂, hq₂, (le_core hq₂ hq).mpr (h5.trans h1), c, hc,
        (inName_iff hK hq₂).mp (inName_mono h2 h5), h3.imp (fun h3 ↦
          (hQ.subName_iff hc hb hq₂).mp (subName_mono h3 h5)) fun h3 ↦
            (hQ.disjName_iff hc hb hq₂).mp fun n hn r hr r' hr' h6 h7 q' hq' h8 ↦
              h3 n hn r hr r' hr' h6 h7 q' hq' (ForcingPoset.Le.trans h8 h5)⟩
  · intro h
    refine ⟨fun a _ q hq hqa m hm ↦ ?_, fun a _ b _ q hq hqa hqb ↦ ?_,
      fun a _ b hb q hq hqa hab ↦ ?_, fun b hb q hq ↦ ?_⟩ <;>
      obtain ⟨q₀, hq₀, h0, -⟩ := hQ.exists_core hq
    · have ha := name_mem hK hqa
      obtain ⟨q₁, hq₁, h1, n, hn, hmn, r, hr, h2, h3⟩ := h.often a ha q₀ hq₀
        ((inName_iff hK hq₀).mp (inName_mono hqa h0)) m hm
      exact ⟨q₁, core_P hq₁, ForcingPoset.Le.trans ((le_core hq₁ hq₀).mp h1) h0, n, hn, hmn, r,
        core_P hr, (le_core hq₁ hr).mp h2, h3⟩
    · have ha := name_mem hK hqa
      have hb := name_mem hK hqb
      obtain ⟨q₁, hq₁, h1, c, hc, h2, h3, h4⟩ := h.inter a ha b hb q₀ hq₀
        ((inName_iff hK hq₀).mp (inName_mono hqa h0)) ((inName_iff hK hq₀).mp (inName_mono hqb h0))
      exact ⟨q₁, core_P hq₁, ForcingPoset.Le.trans ((le_core hq₁ hq₀).mp h1) h0, c, hMN hc,
        (inName_iff hK hq₁).mpr h2, (hQ.subName_iff hc ha hq₁).mpr h3,
        (hQ.subName_iff hc hb hq₁).mpr h4⟩
    · have ha := name_mem hK hqa
      obtain ⟨b', hb', hbb⟩ := hQ.names b hb
      obtain ⟨q₁, hq₁, h1, c, hc, h2, h3, h4⟩ := h.upward a ha b' hb' q₀ hq₀
        ((inName_iff hK hq₀).mp (inName_mono hqa h0)) ((hQ.subName_iff ha hb' hq₀).mp
          (subName_trans (subName_mono hab h0) (hbb q₀ (core_P hq₀)).1))
      have h5 := hbb q₁ (core_P hq₁)
      exact ⟨q₁, core_P hq₁, ForcingPoset.Le.trans ((le_core hq₁ hq₀).mp h1) h0, c, hMN hc,
        (inName_iff hK hq₁).mpr h2, subName_trans ((hQ.subName_iff hc hb' hq₁).mpr h3) h5.2,
        subName_trans h5.1 ((hQ.subName_iff hb' hc hq₁).mpr h4)⟩
    · obtain ⟨b', hb', hbb⟩ := hQ.names b hb
      obtain ⟨q₁, hq₁, h1, c, hc, h2, h3⟩ := h.ultra b' hb' q₀ hq₀
      have h5 := hbb q₁ (core_P hq₁)
      exact ⟨q₁, core_P hq₁, ForcingPoset.Le.trans ((le_core hq₁ hq₀).mp h1) h0, c, hMN hc,
        (inName_iff hK hq₁).mpr h2, h3.imp
          (fun h3 ↦ subName_trans ((hQ.subName_iff hc hb' hq₁).mpr h3) h5.2)
          fun h3 ↦ disjName_of_sub ((hQ.disjName_iff hc hb' hq₁).mpr h3) h5.1⟩

/-- **Being an entry depends only on the core.** -/
theorem entry_iff (hMN : M ⊆ N) (hK : ∀ z ∈ K, z ∈ M) (he : e ∈ M) :
    Entry N Q.P Q.le K e ↔ Entry M (corePart M Q) (coreLe M Q) K e := by
  constructor
  · rintro ⟨s, hs, x, -, rfl, h1, h2⟩
    have hx := (of_pair_mem he).2
    refine ⟨s, hs, x, hx, rfl, fun z hz ↦ ?_, fun u hu p hp ↦ ?_⟩
    · obtain ⟨w, hw, r, hr, rfl⟩ := h1 z hz
      exact ⟨w, hw, r, mem_corePart.mpr ⟨hr, right_mem hx hz⟩, rfl⟩
    · obtain ⟨q, hq, hqp, a, -, h3, h4⟩ := h2 u hu p (core_P hp)
      have ha := name_mem hK (q := q) (le := Q.le) (P := Q.P) h3
      obtain ⟨q₁, hq₁, h5, -⟩ := hQ.exists_core hq
      refine ⟨q₁, hq₁, (le_core hq₁ hp).mpr (h5.trans hqp), a, ha,
        (inName_iff hK hq₁).mp (inName_mono h3 h5), fun k hk r hr r' hr' h6 h7 q' hq' h8 ⟨h9, h10⟩ ↦
          ?_⟩
      exact h4 k hk r (core_P hr) r' (core_P hr') h6 h7 q' (core_P hq')
        (ForcingPoset.Le.trans ((le_core hq' hq₁).mp h8) h5)
          ⟨(le_core hq' hr).mp h9, (le_core hq' hr').mp h10⟩
  · rintro ⟨s, hs, x, hx, rfl, h1, h2⟩
    refine ⟨s, hs, x, hMN hx, rfl, fun z hz ↦ ?_, fun u hu p hp ↦ ?_⟩
    · obtain ⟨w, hw, r, hr, rfl⟩ := h1 z hz
      exact ⟨w, hw, r, core_P hr, rfl⟩
    · obtain ⟨p₀, hp₀, h0, -⟩ := hQ.exists_core hp
      obtain ⟨q, hq, hqp, a, ha, h3, h4⟩ := h2 u hu p₀ hp₀
      refine ⟨q, core_P hq, ForcingPoset.Le.trans ((le_core hq hp₀).mp hqp) h0, a, hMN ha,
        (inName_iff hK hq).mpr h3, fun k hk r hr r' hr' h6 h7 q' hq' h8 ⟨h9, h10⟩ ↦ ?_⟩
      have hr₁ : r ∈ corePart M Q := mem_corePart.mpr ⟨hr, right_mem ha h6⟩
      have hr₂ : r' ∈ corePart M Q := mem_corePart.mpr ⟨hr', right_mem hx h7⟩
      obtain ⟨q₁, hq₁, h5, -⟩ := hQ.exists_core hq'
      exact h4 k hk r hr₁ r' hr₂ h6 h7 q₁ hq₁ ((le_core hq₁ hq).mpr (h5.trans h8))
        ⟨(le_core hq₁ hr₁).mpr (h5.trans h9), (le_core hq₁ hr₂).mpr (h5.trans h10)⟩

/-- **The order of entries depends only on the core.** -/
theorem entryLe_iff (hMN : M ⊆ N) (hK : ∀ z ∈ K, z ∈ M) (hp : p ∈ corePart M Q) (he' : e' ∈ M)
    (he : e ∈ M) :
    EntryLe N Q.P Q.le K p e' e ↔ EntryLe M (corePart M Q) (coreLe M Q) K p e' e := by
  unfold EntryLe
  rw [← hQ.entry_iff hMN hK he, ← hQ.entry_iff hMN hK he']
  have hall {s' s x : ZFSet.{u}} (hx : x ∈ M) : ForcesAllowed Q.P Q.le p s' s x ↔
      ForcesAllowed (corePart M Q) (coreLe M Q) p s' s x := by
    constructor
    · intro h u hu k hk h1 h2 r hr h3 q hq h4 h5
      exact h u hu k hk h1 h2 r (core_P hr) h3 q (core_P hq) ((le_core hq hp).mp h4)
        ((le_core hq hr).mp h5)
    · intro h u hu k hk h1 h2 r hr h3 q hq h4 h5
      have hr₁ : r ∈ corePart M Q := mem_corePart.mpr ⟨hr, right_mem hx h3⟩
      obtain ⟨q₁, hq₁, h6, -⟩ := hQ.exists_core hq
      exact h u hu k hk h1 h2 r hr₁ h3 q₁ hq₁ ((le_core hq₁ hp).mpr (h6.trans h4))
        ((le_core hq₁ hr₁).mpr (h6.trans h5))
  refine and_congr (iff_of_true (core_P hp) hp) (and_congr_right fun _ ↦
    and_congr_right fun _ ↦ ?_)
  constructor
  · rintro ⟨s', hs', x', -, s, hs, x, -, rfl, rfl, h1, h2, h3⟩
    have hx' := (of_pair_mem he').2
    have hx := (of_pair_mem he).2
    exact ⟨s', hs', x', hx', s, hs, x, hx, rfl, rfl, h1, (hQ.forcesSub_iff hx hx' hp).mp h2,
      (hall hx).mp h3⟩
  · rintro ⟨s', hs', x', hx', s, hs, x, hx, rfl, rfl, h1, h2, h3⟩
    exact ⟨s', hs', x', hMN hx', s, hs, x, hMN hx, rfl, rfl, h1,
      (hQ.forcesSub_iff hx hx' hp).mpr h2, (hall hx).mpr h3⟩

end HasCore

/-- Two posets in models which contain `M` have the same core, and the core determines both. -/
structure SameCore (M : Set ZFSet.{u}) (Q : ForcingPoset N) (Q' : ForcingPoset N') : Prop where
  left : HasCore M Q
  right : HasCore M Q'
  part : corePart M Q = corePart M Q'
  le : coreLe M Q = coreLe M Q'

/-- Posets with the same core have the same names in `M` for ultrafilters. -/
theorem SameCore.ultraName_iff (h : SameCore M Q Q') (hN : M ⊆ N) (hN' : M ⊆ N')
    (hK : ∀ z ∈ K, z ∈ M) : UltraName N Q.P Q.le K ↔ UltraName N' Q'.P Q'.le K := by
  rw [h.left.ultraName_iff hN hK, h.right.ultraName_iff hN' hK, h.part, h.le]

theorem SameCore.entry_iff (h : SameCore M Q Q') (hN : M ⊆ N) (hN' : M ⊆ N') (hK : ∀ z ∈ K, z ∈ M)
    (he : e ∈ M) : Entry N Q.P Q.le K e ↔ Entry N' Q'.P Q'.le K e := by
  rw [h.left.entry_iff hN hK he, h.right.entry_iff hN' hK he, h.part, h.le]

theorem SameCore.entryLe_iff (h : SameCore M Q Q') (hN : M ⊆ N) (hN' : M ⊆ N') (hK : ∀ z ∈ K, z ∈ M)
    (hp : p ∈ corePart M Q) (he' : e' ∈ M) (he : e ∈ M) :
    EntryLe N Q.P Q.le K p e' e ↔ EntryLe N' Q'.P Q'.le K p e' e := by
  rw [h.left.entryLe_iff hN hK hp he' he, h.right.entryLe_iff hN' hK (h.part ▸ hp) he' he, h.part,
    h.le]

end TopologyByExample.Forcing.EightModels

end
