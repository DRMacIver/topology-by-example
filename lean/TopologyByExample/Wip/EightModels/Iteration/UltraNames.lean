/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Iterand
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Naming an ultrafilter is definable

Let `P` be a poset in a countable transitive model. We express by a formula about the conditions of
`P`, uniformly in `P`, that a set `K` of pairs of a name and a condition names an ultrafilter in all
generic extensions. This is needed in a recursion which chooses such a name at each stage.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel IndependentSplitting TopologyByExample.EightModels.Trees Hechler

/-- The condition `q` forces that `a` names a member of the family named by `K`. -/
@[expose] def InName (P le K q a : ZFSet.{u}) : Prop :=
  ∃ r ∈ P, ZFSet.pair q r ∈ le ∧ ZFSet.pair a r ∈ K

/-- The condition `q` forces that the set named by `a` is contained in the one named by `b`. -/
@[expose] def SubName (P le q a b : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ P, ZFSet.pair n r ∈ a → ∀ q' ∈ P, ZFSet.pair q' q ∈ le →
    ZFSet.pair q' r ∈ le → ∃ q'' ∈ P, ZFSet.pair q'' q' ∈ le ∧ ∃ r' ∈ P, ZFSet.pair q'' r' ∈ le ∧
      ZFSet.pair n r' ∈ b

/-- The condition `q` forces that the sets named by `a` and `b` are disjoint. -/
@[expose] def DisjName (P le q a b : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ P, ∀ r' ∈ P, ZFSet.pair n r ∈ a → ZFSet.pair n r' ∈ b →
    ∀ q' ∈ P, ZFSet.pair q' q ∈ le → ¬ (ZFSet.pair q' r ∈ le ∧ ZFSet.pair q' r' ∈ le)

/-- A formula which expresses that `K` names an ultrafilter over the poset `P` with the order
`le`. -/
structure UltraName (M : Set ZFSet.{u}) (P le K : ZFSet.{u}) : Prop where
  often : ∀ a ∈ M, ∀ q ∈ P, InName P le K q a → ∀ m ∈ ZFSet.omega.{u}, ∃ q' ∈ P,
    ZFSet.pair q' q ∈ le ∧ ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧ ∃ r ∈ P, ZFSet.pair q' r ∈ le ∧
      ZFSet.pair n r ∈ a
  inter : ∀ a ∈ M, ∀ b ∈ M, ∀ q ∈ P, InName P le K q a → InName P le K q b → ∃ q' ∈ P,
    ZFSet.pair q' q ∈ le ∧ ∃ c ∈ M, InName P le K q' c ∧ SubName P le q' c a ∧ SubName P le q' c b
  upward : ∀ a ∈ M, ∀ b ∈ M, ∀ q ∈ P, InName P le K q a → SubName P le q a b → ∃ q' ∈ P,
    ZFSet.pair q' q ∈ le ∧ ∃ c ∈ M, InName P le K q' c ∧ SubName P le q' c b ∧ SubName P le q' b c
  ultra : ∀ b ∈ M, ∀ q ∈ P, ∃ q' ∈ P, ZFSet.pair q' q ∈ le ∧ ∃ c ∈ M, InName P le K q' c ∧
    (SubName P le q' c b ∨ DisjName P le q' c b)

/-- Naming an ultrafilter is definable, uniformly in the poset. -/
theorem definable_ultraName {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable3 M fun P le K ↦ UltraName M P le K := by
  have h : Definable3 M fun P le K ↦
      (∀ a ∈ M, ∀ q ∈ P, InName P le K q a → ∀ m ∈ ZFSet.omega.{u}, ∃ q' ∈ P,
        ZFSet.pair q' q ∈ le ∧ ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧ ∃ r ∈ P, ZFSet.pair q' r ∈ le ∧
          ZFSet.pair n r ∈ a) ∧
      (∀ a ∈ M, ∀ b ∈ M, ∀ q ∈ P, InName P le K q a → InName P le K q b → ∃ q' ∈ P,
        ZFSet.pair q' q ∈ le ∧ ∃ c ∈ M, InName P le K q' c ∧ SubName P le q' c a ∧
          SubName P le q' c b) ∧
      (∀ a ∈ M, ∀ b ∈ M, ∀ q ∈ P, InName P le K q a → SubName P le q a b → ∃ q' ∈ P,
        ZFSet.pair q' q ∈ le ∧ ∃ c ∈ M, InName P le K q' c ∧ SubName P le q' c b ∧
          SubName P le q' b c) ∧
      ∀ b ∈ M, ∀ q ∈ P, ∃ q' ∈ P, ZFSet.pair q' q ∈ le ∧ ∃ c ∈ M, InName P le K q' c ∧
        (SubName P le q' c b ∨ DisjName P le q' c b) := by
    unfold InName SubName DisjName
    zfdef
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨h₁, h₂, h₃, h₄⟩,
    fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨h₁, h₂, h₃, h₄⟩⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {K a b q : ZFSet.{u}}

/-! ### Forcing statements about names -/

theorem InName.mem_family (hG : IsGeneric P G) (hK : K ∈ M.carrier) (hq : q ∈ G)
    (h : InName P.P P.le K q a) : ev G ZFSet.omega a ∈ family M P hG K :=
  let ⟨r, hr, hqr, har⟩ := h
  (_root_.TopologyByExample.EightModels.Trees.mem_family hG hK).mpr
    ⟨a, r, hG.upward hq hr hqr, har, rfl⟩

theorem SubName.subset (hG : IsGeneric P G) (hb : b ∈ M.carrier) (hq : q ∈ G)
    (h : SubName P.P P.le q a b) : ev G ZFSet.omega a ⊆ ev G ZFSet.omega b := by
  intro n hn
  obtain ⟨hnω, r, hr, hnr⟩ := mem_ev.mp hn
  obtain ⟨q₁, hq₁, h₁, h₂⟩ := hG.directed hq hr
  have hPM := P.P_mem
  have hle := P.le_mem
  have hnM : n ∈ M.carrier := trans omega_mem hnω
  rcases generic_dichotomy hG (R := fun q ↦ ∃ r ∈ P.P, ZFSet.pair q r ∈ P.le ∧ ZFSet.pair n r ∈ b)
    (by zfdef) with ⟨q₂, hq₂, r', hr', h₃, h₄⟩ | ⟨q₂, hq₂, h₃⟩
  · exact mem_ev.mpr ⟨hnω, r', hG.upward hq₂ hr' h₃, h₄⟩
  · obtain ⟨q₃, hq₃, h₄, h₅⟩ := hG.directed hq₁ hq₂
    obtain ⟨q₄, -, h₆, h₇⟩ := h n hnω r (hG.subset hr) hnr q₃ (hG.subset hq₃) (h₄.trans h₁)
      (h₄.trans h₂)
    exact (h₃ q₄ (ForcingPoset.Le.trans h₆ h₅) h₇).elim

theorem exists_subName (hG : IsGeneric P G) (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (h : ev G ZFSet.omega a ⊆ ev G ZFSet.omega b) : ∃ q ∈ G, SubName P.P P.le q a b := by
  have hPM := P.P_mem
  have hle := P.le_mem
  rcases generic_dichotomy hG (R := fun q ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ r ∈ P.P, ZFSet.pair n r ∈ a ∧
    ZFSet.pair q r ∈ P.le ∧ ∀ q' ∈ P.P, ZFSet.pair q' q ∈ P.le → ∀ r' ∈ P.P,
      ZFSet.pair q' r' ∈ P.le → ZFSet.pair n r' ∉ b) (by zfdef) with
    ⟨q, hq, n, hn, r, hr, h₁, h₂, h₃⟩ | ⟨q, hq, h₁⟩
  · obtain ⟨-, r', hr', h₄⟩ := mem_ev.mp (h (mem_ev.mpr ⟨hn, r, hG.upward hq hr h₂, h₁⟩))
    obtain ⟨q', hq', h₅, h₆⟩ := hG.directed hq hr'
    exact (h₃ q' (hG.subset hq') h₅ r' (hG.subset hr') h₆ h₄).elim
  · refine ⟨q, hq, fun n hn r hr h₂ q' hq' h₃ h₄ ↦ ?_⟩
    by_contra h₅
    push Not at h₅
    exact h₁ q' h₃ ⟨n, hn, r, hr, h₂, h₄, h₅⟩

theorem DisjName.disjoint (hG : IsGeneric P G) (hq : q ∈ G) (h : DisjName P.P P.le q a b)
    {n : ZFSet.{u}} (hn : n ∈ ev G ZFSet.omega a) : n ∉ ev G ZFSet.omega b := by
  intro hn'
  obtain ⟨hnω, r, hr, h₁⟩ := mem_ev.mp hn
  obtain ⟨-, r', hr', h₂⟩ := mem_ev.mp hn'
  obtain ⟨q₁, hq₁, h₃, h₄⟩ := hG.directed hq hr
  obtain ⟨q₂, hq₂, h₅, h₆⟩ := hG.directed hq₁ hr'
  exact h n hnω r (hG.subset hr) r' (hG.subset hr') h₁ h₂ q₂ (hG.subset hq₂)
    (ForcingPoset.Le.trans h₅ h₃) ⟨ForcingPoset.Le.trans h₅ h₄, h₆⟩

theorem exists_disjName (hG : IsGeneric P G) (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (h : ∀ n ∈ ev G ZFSet.omega a, n ∉ ev G ZFSet.omega b) :
    ∃ q ∈ G, DisjName P.P P.le q a b := by
  have hPM := P.P_mem
  have hle := P.le_mem
  rcases generic_dichotomy hG (R := fun q ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ r ∈ P.P, ∃ r' ∈ P.P,
    ZFSet.pair n r ∈ a ∧ ZFSet.pair n r' ∈ b ∧ ZFSet.pair q r ∈ P.le ∧ ZFSet.pair q r' ∈ P.le)
    (by zfdef) with ⟨q, hq, n, hn, r, hr, r', hr', h₁, h₂, h₃, h₄⟩ | ⟨q, hq, h₁⟩
  · exact (h n (mem_ev.mpr ⟨hn, r, hG.upward hq hr h₃, h₁⟩)
      (mem_ev.mpr ⟨hn, r', hG.upward hq hr' h₄, h₂⟩)).elim
  · exact ⟨q, hq, fun n hn r hr r' hr' h₂ h₃ q' _ h₄ h₅ ↦
      h₁ q' h₄ ⟨n, hn, r, hr, r', hr', h₂, h₃, h₅.1, h₅.2⟩⟩

/-- The family named by a set belongs to the extension. -/
theorem family_mem (hG : IsGeneric P G) (hK : K ∈ M.carrier) :
    family M P hG K ∈ (M.extend P hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hg : genericSet P G ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hK' := hsub hK
  have hw : ZFSet.omega.{u} ∈ (M.extend P hG).carrier := omega_mem
  have h : ZFSet.sep (fun D ↦ ∃ a ∈ (M.extend P hG).carrier, ∃ r ∈ genericSet P G,
      ZFSet.pair a r ∈ K ∧ ∀ n ∈ ZFSet.omega.{u}, n ∈ D ↔ ∃ s ∈ genericSet P G, ZFSet.pair n s ∈ a)
      (powersetIn (M.extend P hG).carrier ZFSet.omega) ∈ (M.extend P hG).carrier :=
    sep_mem_of_definable (by zfdef) (powersetIn_mem hw)
  convert h using 1
  ext D
  rw [mem_family hG hK, ZFSet.mem_sep, mem_powersetIn hw]
  constructor
  · rintro ⟨a, r, hr, har, rfl⟩
    have ha : a ∈ M.carrier := trans (dom_mem hK) (mem_dom.mpr ⟨r, har⟩)
    refine ⟨⟨ev_mem hG omega_mem ha, ev_subset⟩, a, hsub ha, r, (mem_genericSet hG.subset).mpr hr,
      har, fun n hn ↦ ?_⟩
    rw [mem_ev, and_iff_right hn]
    exact exists_congr fun s ↦ and_congr_left fun _ ↦ (mem_genericSet hG.subset).symm
  · rintro ⟨⟨-, hD⟩, a, -, r, hr, har, h⟩
    refine ⟨a, r, (mem_genericSet hG.subset).mp hr, har, ZFSet.ext fun n ↦ ?_⟩
    rw [mem_ev]
    constructor
    · intro hn
      obtain ⟨s, hs, hns⟩ := (h n (hD hn)).mp hn
      exact ⟨hD hn, s, (mem_genericSet hG.subset).mp hs, hns⟩
    · rintro ⟨hn, s, hs, hns⟩
      exact (h n hn).mpr ⟨s, (mem_genericSet hG.subset).mpr hs, hns⟩

/-- The generic filter meets every definable dense set below one of its members. -/
theorem exists_mem_generic (hG : IsGeneric P G) (hq : q ∈ G) {R : ZFSet.{u} → Prop}
    (hR : Definable1 M.carrier R) (h : ∀ p ∈ P.P, P.Le p q → ∃ p' ∈ P.P, P.Le p' p ∧ R p') :
    ∃ p ∈ G, R p := by
  rcases generic_dichotomy hG hR with h' | ⟨p, hp, h'⟩
  · exact h'
  · obtain ⟨p₁, hp₁, h₁, h₂⟩ := hG.directed hq hp
    obtain ⟨p₂, -, h₃, h₄⟩ := h p₁ (hG.subset hp₁) h₁
    exact (h' p₂ (h₃.trans h₂) h₄).elim

theorem InName.mono {q' : ZFSet.{u}} (h : InName P.P P.le K q a) (hq : P.Le q' q) :
    InName P.P P.le K q' a :=
  let ⟨r, hr, h₁, h₂⟩ := h
  ⟨r, hr, hq.trans h₁, h₂⟩

theorem SubName.mono {q' : ZFSet.{u}} (h : SubName P.P P.le q a b) (hq : P.Le q' q) :
    SubName P.P P.le q' a b := fun n hn r hr h₁ p hp h₂ h₃ ↦
  h n hn r hr h₁ p hp (ForcingPoset.Le.trans h₂ hq) h₃

theorem DisjName.mono {q' : ZFSet.{u}} (h : DisjName P.P P.le q a b) (hq : P.Le q' q) :
    DisjName P.P P.le q' a b := fun n hn r hr r' hr' h₁ h₂ p hp h₃ h₄ ↦
  h n hn r hr r' hr' h₁ h₂ p hp (ForcingPoset.Le.trans h₃ hq) h₄

/-! ### The formula is correct -/

theorem UltraName.names (hK : K ∈ M.carrier) (h : UltraName M.carrier P.P P.le K) :
    NamesUltrafilter P K := by
  have hPM := P.P_mem
  have hle := P.le_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  refine ⟨hK, fun G hG ↦ ?_⟩
  have hfam {a r : ZFSet.{u}} (hr : r ∈ G) (har : ZFSet.pair a r ∈ K) : InName P.P P.le K r a :=
    ⟨r, hG.subset hr, P.le_refl r (hG.subset hr), har⟩
  have hdom {a r : ZFSet.{u}} (har : ZFSet.pair a r ∈ K) : a ∈ M.carrier :=
    trans (dom_mem hK) (mem_dom.mpr ⟨r, har⟩)
  have hup {A B : ZFSet.{u}} (hA : A ∈ family M P hG K) (hB : B ∈ (M.extend P hG).carrier)
      (hBω : B ⊆ ZFSet.omega) (hAB : A ⊆ B) : B ∈ family M P hG K := by
    obtain ⟨a, r, hr, har, rfl⟩ := (mem_family hG hK).mp hA
    obtain ⟨b, hb, -, rfl⟩ := exists_ev_eq hG omega_mem hB hBω
    have ha := hdom har
    obtain ⟨q, hq, hqs⟩ := exists_subName hG ha hb hAB
    obtain ⟨q₁, hq₁, h₁, h₂⟩ := hG.directed hr hq
    obtain ⟨q₂, hq₂, c, hc, h₃, h₄, h₅⟩ := exists_mem_generic hG hq₁ (R := fun q ↦
      ∃ c ∈ M.carrier, InName P.P P.le K q c ∧ SubName P.P P.le q c b ∧ SubName P.P P.le q b c)
      (by unfold InName SubName; zfdef) fun p hp hpq ↦
        h.upward a ha b hb p hp ((hfam hr har).mono (hpq.trans h₁)) (hqs.mono (hpq.trans h₂))
    have := h₃.mem_family hG hK hq₂
    rwa [show ev G ZFSet.omega c = ev G ZFSet.omega b from
      (h₄.subset hG hb hq₂).antisymm (h₅.subset hG hc hq₂)] at this
  refine ⟨family_mem hG hK, fun A hA m hm ↦ ?_, fun A hA B hB ↦ ?_, fun A hA B ↦ hup hA,
    fun B hB hBω ↦ ?_⟩
  · obtain ⟨a, r, hr, har, rfl⟩ := (mem_family hG hK).mp hA
    have ha := hdom har
    have hmM := trans hw hm
    obtain ⟨q, hq, n, hn, hmn, r', hr', h₁, h₂⟩ := exists_mem_generic hG hr (R := fun q ↦
      ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧ ∃ r ∈ P.P, ZFSet.pair q r ∈ P.le ∧ ZFSet.pair n r ∈ a)
      (by zfdef) fun p hp hpr ↦ h.often a ha p hp ((hfam hr har).mono hpr) m hm
    exact ⟨n, hn, hmn, mem_ev.mpr ⟨hn, r', hG.upward hq hr' h₁, h₂⟩⟩
  · obtain ⟨a, r, hr, har, rfl⟩ := (mem_family hG hK).mp hA
    obtain ⟨b, s, hs, hbs, rfl⟩ := (mem_family hG hK).mp hB
    have ha := hdom har
    have hb := hdom hbs
    obtain ⟨q, hq, h₁, h₂⟩ := hG.directed hr hs
    obtain ⟨q₂, hq₂, c, hc, h₃, h₄, h₅⟩ := exists_mem_generic hG hq (R := fun q ↦
      ∃ c ∈ M.carrier, InName P.P P.le K q c ∧ SubName P.P P.le q c a ∧ SubName P.P P.le q c b)
      (by unfold InName SubName; zfdef) fun p hp hpq ↦
        h.inter a ha b hb p hp ((hfam hr har).mono (hpq.trans h₁))
          ((hfam hs hbs).mono (hpq.trans h₂))
    exact hup (h₃.mem_family hG hK hq₂) (inter_mem (ev_mem hG omega_mem ha)
      (ev_mem hG omega_mem hb)) (fun z hz ↦ ev_subset (ZFSet.mem_inter.mp hz).1) fun z hz ↦
        ZFSet.mem_inter.mpr ⟨h₄.subset hG ha hq₂ hz, h₅.subset hG hb hq₂ hz⟩
  · obtain ⟨b, hb, -, rfl⟩ := exists_ev_eq hG omega_mem hB hBω
    obtain ⟨q, hq, c, hc, h₁, h₂⟩ := exists_mem_generic hG hG.one_mem (R := fun q ↦
      ∃ c ∈ M.carrier, InName P.P P.le K q c ∧ (SubName P.P P.le q c b ∨ DisjName P.P P.le q c b))
      (by unfold InName SubName DisjName; zfdef) fun p hp _ ↦ h.ultra b hb p hp
    have h₃ := h₁.mem_family hG hK hq
    refine h₂.imp (fun h₂ ↦ hup h₃ hB hBω (h₂.subset hG hb hq)) fun h₂ ↦
      hup h₃ (sdiff_mem omega_mem hB) (fun z hz ↦ (ZFSet.mem_sdiff.mp hz).1) fun z hz ↦
        ZFSet.mem_sdiff.mpr ⟨ev_subset hz, h₂.disjoint hG hq hz⟩

/-- The formula holds for every name of an ultrafilter. -/
theorem ultraName_iff (hK : K ∈ M.carrier) :
    UltraName M.carrier P.P P.le K ↔ NamesUltrafilter P K := by
  refine ⟨UltraName.names hK, fun h ↦ ?_⟩
  have hgen {q : ZFSet.{u}} (hq : q ∈ P.P) : ∃ G, IsGeneric P G ∧ q ∈ G := exists_generic M P hq
  have hin {G : Set ZFSet.{u}} (hG : IsGeneric P G) {A : ZFSet.{u}} (hA : A ∈ family M P hG K) :
      ∃ c ∈ M.carrier, ∃ q ∈ G, InName P.P P.le K q c ∧ A = ev G ZFSet.omega c := by
    obtain ⟨a, r, hr, har, rfl⟩ := (mem_family hG hK).mp hA
    exact ⟨a, trans (dom_mem hK) (mem_dom.mpr ⟨r, har⟩), r, hr,
      ⟨r, hG.subset hr, P.le_refl r (hG.subset hr), har⟩, rfl⟩
  constructor
  · intro a ha q hq hqa m hm
    obtain ⟨G, hG, hqG⟩ := hgen hq
    obtain ⟨n, hn, hmn, hna⟩ := (h.2 G hG).often _ (hqa.mem_family hG hK hqG) m hm
    obtain ⟨-, r, hr, h₁⟩ := mem_ev.mp hna
    obtain ⟨q', hq', h₂, h₃⟩ := hG.directed hqG hr
    exact ⟨q', hG.subset hq', h₂, n, hn, hmn, r, hG.subset hr, h₃, h₁⟩
  · intro a ha b hb q hq hqa hqb
    obtain ⟨G, hG, hqG⟩ := hgen hq
    obtain ⟨c, hc, q₁, hq₁, h₁, he⟩ := hin hG ((h.2 G hG).inter _ (hqa.mem_family hG hK hqG) _
      (hqb.mem_family hG hK hqG))
    obtain ⟨q₂, hq₂, h₂⟩ := exists_subName hG hc ha (he ▸ fun z hz ↦ (ZFSet.mem_inter.mp hz).1)
    obtain ⟨q₃, hq₃, h₃⟩ := exists_subName hG hc hb (he ▸ fun z hz ↦ (ZFSet.mem_inter.mp hz).2)
    obtain ⟨p₁, hp₁, k₁, k₂⟩ := hG.directed hqG hq₁
    obtain ⟨p₂, hp₂, k₃, k₄⟩ := hG.directed hq₂ hq₃
    obtain ⟨p, hp, k₅, k₆⟩ := hG.directed hp₁ hp₂
    exact ⟨p, hG.subset hp, k₅.trans k₁, c, hc, h₁.mono (k₅.trans k₂), h₂.mono (k₆.trans k₃),
      h₃.mono (k₆.trans k₄)⟩
  · intro a ha b hb q hq hqa hab
    obtain ⟨G, hG, hqG⟩ := hgen hq
    obtain ⟨c, hc, q₁, hq₁, h₁, he⟩ := hin hG ((h.2 G hG).upward _ (hqa.mem_family hG hK hqG) _
      (ev_mem hG omega_mem hb) ev_subset (hab.subset hG hb hqG))
    obtain ⟨q₂, hq₂, h₂⟩ := exists_subName hG hc hb (he ▸ fun _ h ↦ h)
    obtain ⟨q₃, hq₃, h₃⟩ := exists_subName hG hb hc (he ▸ fun _ h ↦ h)
    obtain ⟨p₁, hp₁, k₁, k₂⟩ := hG.directed hqG hq₁
    obtain ⟨p₂, hp₂, k₃, k₄⟩ := hG.directed hq₂ hq₃
    obtain ⟨p, hp, k₅, k₆⟩ := hG.directed hp₁ hp₂
    exact ⟨p, hG.subset hp, k₅.trans k₁, c, hc, h₁.mono (k₅.trans k₂), h₂.mono (k₆.trans k₃),
      h₃.mono (k₆.trans k₄)⟩
  · intro b hb q hq
    obtain ⟨G, hG, hqG⟩ := hgen hq
    have key {c q₁ q₂ : ZFSet.{u}} (hc : c ∈ M.carrier) (hq₁ : q₁ ∈ G) (h₁ : InName P.P P.le K q₁ c)
        (hq₂ : q₂ ∈ G) (h₂ : SubName P.P P.le q₂ c b ∨ DisjName P.P P.le q₂ c b) : ∃ q' ∈ P.P,
          ZFSet.pair q' q ∈ P.le ∧ ∃ c ∈ M.carrier, InName P.P P.le K q' c ∧
            (SubName P.P P.le q' c b ∨ DisjName P.P P.le q' c b) := by
      obtain ⟨p₁, hp₁, k₁, k₂⟩ := hG.directed hqG hq₁
      obtain ⟨p, hp, k₃, k₄⟩ := hG.directed hp₁ hq₂
      exact ⟨p, hG.subset hp, k₃.trans k₁, c, hc, h₁.mono (k₃.trans k₂),
        h₂.imp (·.mono k₄) (·.mono k₄)⟩
    rcases (h.2 G hG).ultra _ (ev_mem hG omega_mem hb) ev_subset with h' | h'
    · obtain ⟨c, hc, q₁, hq₁, h₁, he⟩ := hin hG h'
      obtain ⟨q₂, hq₂, h₂⟩ := exists_subName hG hc hb (he ▸ fun _ h ↦ h)
      exact key hc hq₁ h₁ hq₂ (.inl h₂)
    · obtain ⟨c, hc, q₁, hq₁, h₁, he⟩ := hin hG h'
      obtain ⟨q₂, hq₂, h₂⟩ := exists_disjName hG hc hb fun n hn ↦ by
        rw [← he] at hn
        exact (ZFSet.mem_sdiff.mp hn).2
      exact key hc hq₁ h₁ hq₂ (.inr h₂)

end TopologyByExample.Forcing.EightModels

end
