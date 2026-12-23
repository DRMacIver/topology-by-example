/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.UltraNames

/-!
# The poset of the conditions in a given set

Let `Q` be a poset and let `B` be a set such that every condition of `Q` is equivalent to one in
`B`. The conditions in `B`, with the order of `Q`, form a poset with the same generic filters: a
generic filter for `Q` is determined by its part in `B`, and each generic filter for the smaller
poset is such a part.

The application follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M} {B : ZFSet.{u}}
  {G g : Set ZFSet.{u}} {p q : ZFSet.{u}}

/-- Every condition is equivalent to one in `B`. -/
@[expose] def CoreDense (Q : ForcingPoset M) (B : ZFSet.{u}) : Prop :=
  ∀ p ∈ Q.P, ∃ r ∈ Q.P, r ∈ B ∧ Q.Le r p ∧ Q.Le p r

/-- The poset of the conditions in `B`. -/
@[expose] noncomputable def corePoset (Q : ForcingPoset M) (B : ZFSet.{u}) (hB : B ∈ M)
    (h : CoreDense Q B) : ForcingPoset M where
  P := Q.P ∩ B
  le := Q.le ∩ ZFSet.prod B B
  one := (h Q.one Q.one_mem_P).choose
  P_mem := inter_mem Q.P_mem hB
  le_mem := inter_mem Q.le_mem (prod_mem hB hB)
  one_mem := trans Q.P_mem (h Q.one Q.one_mem_P).choose_spec.1
  one_mem_P := let h := (h Q.one Q.one_mem_P).choose_spec; ZFSet.mem_inter.mpr ⟨h.1, h.2.1⟩
  le_subset z hz := by
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hz
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp h2
    obtain ⟨h3, h4⟩ := ZFSet.pair_mem_prod.mp (Q.le_subset h1)
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_inter.mpr ⟨h3, hp⟩, ZFSet.mem_inter.mpr ⟨h4, hq⟩⟩
  le_refl p hp := by
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hp
    exact ZFSet.mem_inter.mpr ⟨Q.le_refl p h1, ZFSet.pair_mem_prod.mpr ⟨h2, h2⟩⟩
  le_trans p q r h1 h2 := by
    obtain ⟨h1, h3⟩ := ZFSet.mem_inter.mp h1
    obtain ⟨h2, h4⟩ := ZFSet.mem_inter.mp h2
    exact ZFSet.mem_inter.mpr ⟨Q.le_trans h1 h2, ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp h3).1, (ZFSet.pair_mem_prod.mp h4).2⟩⟩
  le_one p hp := by
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hp
    have h := (h Q.one Q.one_mem_P).choose_spec
    exact ZFSet.mem_inter.mpr ⟨Q.le_trans (Q.le_one p h1) h.2.2.2,
      ZFSet.pair_mem_prod.mpr ⟨h2, h.2.1⟩⟩

/-- The part of a filter in `B`. -/
@[expose] def coreFilter (G : Set ZFSet.{u}) (B : ZFSet.{u}) : Set ZFSet.{u} := {p ∈ G | p ∈ B}

section

variable {hB : B ∈ M} {h : CoreDense Q B}

theorem mem_corePoset : p ∈ (corePoset Q B hB h).P ↔ p ∈ Q.P ∧ p ∈ B := ZFSet.mem_inter

theorem corePoset_le : (corePoset Q B hB h).Le q p ↔ Q.Le q p ∧ q ∈ B ∧ p ∈ B :=
  ZFSet.mem_inter.trans (and_congr_right fun _ ↦ ZFSet.pair_mem_prod)

/-- The part of a generic filter in `B` is generic. -/
theorem isGeneric_coreFilter (hG : IsGeneric Q G) :
    IsGeneric (corePoset Q B hB h) (coreFilter G B) := by
  have hPM := Q.P_mem
  have hle := Q.le_mem
  refine ⟨⟨fun p hp ↦ mem_corePoset.mpr ⟨hG.subset hp.1, hp.2⟩, ?_, fun p q hp hq hpq ↦ ?_,
    fun p q hp hq ↦ ?_⟩, fun E hE hEd ↦ ?_⟩
  · have h1 := (h Q.one Q.one_mem_P).choose_spec
    exact ⟨hG.upward hG.one_mem h1.1 h1.2.2.2, h1.2.1⟩
  · obtain ⟨hq, hqB⟩ := mem_corePoset.mp hq
    exact ⟨hG.upward hp.1 hq (corePoset_le.mp hpq).1, hqB⟩
  · obtain ⟨r, hr, h1, h2⟩ := hG.directed hp.1 hq.1
    obtain ⟨s, hs, hsB, h3, h4⟩ := h r (hG.subset hr)
    exact ⟨s, ⟨hG.upward hr hs h4, hsB⟩, corePoset_le.mpr ⟨h3.trans h1, hsB, hp.2⟩,
      corePoset_le.mpr ⟨h3.trans h2, hsB, hq.2⟩⟩
  · obtain ⟨q, hq, h1⟩ := hG.meets_dense (ZFSet.sep (fun q ↦ ∃ e ∈ E, e ∈ Q.P ∧ e ∈ B ∧
      ZFSet.pair q e ∈ Q.le) Q.P) (sep_mem_of_definable (by zfdef) hPM) fun p hp ↦ by
        obtain ⟨r, hr, hrB, h1, -⟩ := h p hp
        obtain ⟨e, he, h2⟩ := hEd r (mem_corePoset.mpr ⟨hr, hrB⟩)
        obtain ⟨h2, heB, -⟩ := corePoset_le.mp h2
        have heP := h2.mem_left
        exact ⟨e, ZFSet.mem_sep.mpr ⟨heP, e, he, heP, heB, Q.le_refl e heP⟩, h2.trans h1⟩
    obtain ⟨-, e, he, heP, heB, h2⟩ := ZFSet.mem_sep.mp h1
    exact ⟨e, ⟨hG.upward hq heP h2, heB⟩, he⟩

/-- Every generic filter for the poset of the conditions in `B` is the part of a generic filter. -/
theorem exists_eq_coreFilter (hg : IsGeneric (corePoset Q B hB h) g) :
    ∃ G, IsGeneric Q G ∧ g = coreFilter G B := by
  have hPM := Q.P_mem
  have hle := Q.le_mem
  have hgP {p : ZFSet.{u}} (hp : p ∈ g) := mem_corePoset.mp (hg.subset hp)
  refine ⟨{q | q ∈ Q.P ∧ ∃ p ∈ g, Q.Le p q}, ⟨⟨fun p hp ↦ hp.1, ?_, ?_, ?_⟩, fun E hE hEd ↦ ?_⟩, ?_⟩
  · exact ⟨Q.one_mem_P, _, hg.one_mem, Q.le_one _ (hgP hg.one_mem).1⟩
  · exact fun p q ⟨_, r, hr, h1⟩ hq hpq ↦ ⟨hq, r, hr, h1.trans hpq⟩
  · rintro p q ⟨-, r, hr, h1⟩ ⟨-, s, hs, h2⟩
    obtain ⟨t, ht, h3, h4⟩ := hg.directed hr hs
    exact ⟨t, ⟨(hgP ht).1, t, ht, Q.le_refl t (hgP ht).1⟩, (corePoset_le.mp h3).1.trans h1,
      (corePoset_le.mp h4).1.trans h2⟩
  · obtain ⟨p, hp, h1⟩ := hg.meets_dense (ZFSet.sep (fun q ↦ ∃ e ∈ E, e ∈ Q.P ∧
      ZFSet.pair q e ∈ Q.le) (Q.P ∩ B)) (sep_mem_of_definable (by zfdef) (inter_mem hPM hB))
      fun p hp ↦ by
        obtain ⟨hpP, hpB⟩ := mem_corePoset.mp hp
        obtain ⟨e, he, h1⟩ := hEd p hpP
        obtain ⟨r, hr, hrB, h2, -⟩ := h e h1.mem_left
        exact ⟨r, ZFSet.mem_sep.mpr ⟨ZFSet.mem_inter.mpr ⟨hr, hrB⟩, e, he, h1.mem_left, h2⟩,
          corePoset_le.mpr ⟨h2.trans h1, hrB, hpB⟩⟩
    obtain ⟨-, e, he, heP, h2⟩ := ZFSet.mem_sep.mp h1
    exact ⟨e, ⟨heP, p, hp, h2⟩, he⟩
  · ext p
    constructor
    · exact fun hp ↦ ⟨⟨(hgP hp).1, p, hp, Q.le_refl p (hgP hp).1⟩, (hgP hp).2⟩
    · rintro ⟨⟨hp, r, hr, h1⟩, hpB⟩
      exact hg.upward hr (mem_corePoset.mpr ⟨hp, hpB⟩) (corePoset_le.mpr ⟨h1, (hgP hr).2, hpB⟩)

end

/-- A name which uses only conditions in `B` has the same value for the part of the filter. -/
theorem ev_coreFilter {X a : ZFSet.{u}} (ha : ∀ w r, ZFSet.pair w r ∈ a → r ∈ B) :
    ev (coreFilter G B) X a = ev G X a := by
  ext w
  rw [mem_ev, mem_ev]
  exact and_congr_right fun _ ↦ ⟨fun ⟨r, hr, h⟩ ↦ ⟨r, hr.1, h⟩, fun ⟨r, hr, h⟩ ↦
    ⟨r, ⟨hr, ha w r h⟩, h⟩⟩

end TopologyByExample.Forcing.EightModels

end
