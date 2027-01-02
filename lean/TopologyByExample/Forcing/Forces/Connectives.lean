/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Statement

/-!
# Reasoning below a condition

These rules use density and monotonicity directly, without a countability
assumption on the ground. A forced disjunction gives a dense set of
stronger conditions forcing one side or the other.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.IsNameDomain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} {p q : ZFSet.{u}} {G : Set ZFSet.{u}}
  {Q R : ZFProperty.{u}} {s : Statement Q} {t : Statement R}

variable {D : IsNameDomain P H}

theorem Forces.and (h : D.Forces p s) (k : D.Forces p t) : D.Forces p (s.and t) :=
  forces_and.mpr ⟨h, k⟩

theorem Forces.conflict (h : D.Forces p s) (k : D.Forces p s.not) : False :=
  (forces_not.mp k).2 p h.mem (.refl h.mem) h

theorem Forces.of_dense (hp : p ∈ P.P)
    (hd : ∀ q, P.Le q p → ∃ r, P.Le r q ∧ D.Forces r s) : D.Forces p s := by
  apply ForcesOver.of_dense hp
  intro q _ hq
  obtain ⟨r, hr, h⟩ := hd q hq
  exact ⟨r, hr.mem_left, hr, h⟩

/-- If a condition does not force a sentence, some extension forces its negation. -/
theorem exists_forces_not (hp : p ∈ P.P) (h : ¬ D.Forces p s) :
    ∃ q, P.Le q p ∧ D.Forces q s.not := by
  by_contra hn
  apply h
  refine .of_dense hp fun q hq ↦ ?_
  by_contra he
  exact hn ⟨q, hq, forces_not.mpr ⟨hq.mem_left, fun r _ hr h ↦ he ⟨r, hr, h⟩⟩⟩

theorem decides (D : IsNameDomain P H) (hp : p ∈ P.P) (s : Statement Q) :
    ∃ q, P.Le q p ∧ (D.Forces q s ∨ D.Forces q s.not) := by
  by_cases h : D.Forces p s
  · exact ⟨p, .refl hp, .inl h⟩
  obtain ⟨q, hq, h⟩ := exists_forces_not hp h
  exact ⟨q, hq, .inr h⟩

theorem forces_not_not : D.Forces p s.not.not ↔ D.Forces p s := by
  constructor
  · intro h
    by_contra hn
    obtain ⟨q, hq, hh⟩ := exists_forces_not h.mem hn
    exact hh.conflict (h.mono hq)
  exact fun h ↦ forces_not.mpr ⟨h.mem, fun _ _ hq ↦ (h.mono hq).conflict⟩

theorem forces_imp (hp : p ∈ P.P) :
    D.Forces p (s.imp t) ↔ ∀ q, P.Le q p → D.Forces q s → D.Forces q t := by
  change D.Forces p (s.and t.not).not ↔ _
  constructor
  · intro h q hq hs
    by_contra hn
    obtain ⟨r, hr, hh⟩ := exists_forces_not hq.mem_left hn
    exact ((hs.mono hr).and hh).conflict (h.mono (hr.trans hq))
  intro h
  refine forces_not.mpr ⟨hp, fun q _ hq hh ↦ ?_⟩
  obtain ⟨hs, ht⟩ := forces_and.mp hh
  exact (h q hq hs).conflict ht

theorem Forces.mp (h : D.Forces p (s.imp t)) (hs : D.Forces p s) : D.Forces p t :=
  (forces_imp h.mem).mp h _ (.refl h.mem) hs

theorem forces_or (hp : p ∈ P.P) :
    D.Forces p (s.or t) ↔ ∀ q, P.Le q p → ∃ r, P.Le r q ∧ (D.Forces r s ∨ D.Forces r t) := by
  change D.Forces p (s.not.and t.not).not ↔ _
  constructor
  · intro h q hq
    obtain ⟨r, hr, hs | hs⟩ := D.decides hq.mem_left s
    · exact ⟨r, hr, .inl hs⟩
    obtain ⟨v, hv, ht | ht⟩ := D.decides hr.mem_left t
    · exact ⟨v, hv.trans hr, .inr ht⟩
    exact (((hs.mono hv).and ht).conflict (h.mono ((hv.trans hr).trans hq))).elim
  intro h
  refine forces_not.mpr ⟨hp, fun q _ hq hh ↦ ?_⟩
  obtain ⟨hs, ht⟩ := forces_and.mp hh
  obtain ⟨r, hr, h | h⟩ := h q hq
  · exact h.conflict (hs.mono hr)
  exact h.conflict (ht.mono hr)

/-- Even an arbitrary raw name is forced equal to itself. -/
theorem _root_.TopologyByExample.Forcing.ForcesEq.refl {p : ZFSet.{u}}
    (hp : p ∈ P.P) (σ : ZFSet.{u}) :
    ForcesEq P p σ σ := by
  rw [forcesEq_iff]
  refine ⟨hp, ?_, ?_⟩
  all_goals
    intro π t he ht q hq _ hqt
    exact ⟨q, hq, .refl hq, π, t, he, ht, hqt, ForcesEq.refl hq π⟩
termination_by σ.rank
decreasing_by all_goals exact rank_lt_of_mem_dom (mem_dom.mpr ⟨t, he⟩)

theorem forces_trivial (D : IsNameDomain P H) (hp : p ∈ P.P) :
    D.Forces p Statement.trivial := by
  refine ⟨hp, fun q hq _ hh ↦ ?_⟩
  obtain ⟨r, hr, _, τ, _, _, hn⟩ := hh.2 q hq (.refl hq)
  exact hn.2 r hr (.refl hr) (ForcesEq.refl hr τ)

theorem forces_all {ι : Type*} {F : ι → ZFProperty.{u}} {u : ∀ i, Statement (F i)}
    (hp : p ∈ P.P) {l : List ι} :
    D.Forces p (Statement.all u l) ↔ ∀ i ∈ l, D.Forces p (u i) := by
  induction l with
  | nil =>
    rw [Statement.all]
    exact ⟨fun _ _ h ↦ (List.not_mem_nil h).elim, fun _ ↦ D.forces_trivial hp⟩
  | cons i l ih =>
    rw [Statement.all]
    change D.Forces p ((u i).and (Statement.all u l)) ↔ _
    rw [forces_and, ih]
    simp

end TopologyByExample.Forcing.IsNameDomain
