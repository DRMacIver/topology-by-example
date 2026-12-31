/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Posets meeting countably many dense sets of a submodel

Consider countably many sets of conditions in a countable elementary submodel `N`, each of them
dense in the part of the poset in `N`. The sequence of these sets need not belong to `N`. We say
that the poset is meeting if they are predense below some condition, finitely meeting if finitely
many members of each set suffice, and finitely decisive if at most `2 ^ n` members of the `n`-th
set suffice. All these posets are proper.

* `Meeting`, `FinitelyMeeting`, `FinitelyDecisive`: the properties.
* `Meeting.isProper`: such posets are proper.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

/-- Countably many sets dense in the part of `Q` in `N` are predense below a single extension
of a given condition in `N`. The sequence of these sets need not belong to `N`. -/
def MeetingAt (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) (N : ZFSet.{u}) : Prop :=
  ∀ D ∈ V,
    (∀ n a, ZFSet.pair n a ∈ D → a ∈ N ∧ a ∈ Q.P) →
    (∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ N, r ∈ Q.P → ∃ a, ZFSet.pair n a ∈ D ∧ Q.Le a r) →
    ∀ p ∈ N, p ∈ Q.P → ∃ q, Q.Le q p ∧
      ∀ n : ℕ, ∀ r, Q.Le r q → ∃ a, ZFSet.pair (zfNat n) a ∈ D ∧ Q.Compat r a

/-- The meeting property holds at every countable elementary submodel containing the poset. -/
def Meeting (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ θ N, Model V θ N → Q.P ∈ N → Q.le ∈ N → MeetingAt V Q N

/-- Countably many requirements, each dense in a countable elementary submodel `N`, are met below
some condition by finite subsets of `N`. -/
def FinitelyMeeting (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ θ N, Model V θ N → Q.P ∈ N → Q.le ∈ N → ∀ D ∈ V,
    (∀ n a, ZFSet.pair n a ∈ D → a ∈ N ∧ a ∈ Q.P) →
    (∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ N, r ∈ Q.P → ∃ a, ZFSet.pair n a ∈ D ∧ Q.Le a r) →
    ∀ p ∈ N, p ∈ Q.P → ∃ q, Q.Le q p ∧ ∃ A ∈ V, A ⊆ D ∧ ∀ n : ℕ,
      {a | ZFSet.pair (zfNat n) a ∈ A}.Finite ∧
      ∀ r, Q.Le r q → ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧ Q.Compat r a

/-- Countably many requirements, each dense in a countable elementary submodel `N`, are met below
some condition by finite subsets of `N`, the `n`-th of size at most `2 ^ n`. -/
def FinitelyDecisive (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ θ N, Model V θ N → Q.P ∈ N → Q.le ∈ N → ∀ D ∈ V,
    (∀ n a, ZFSet.pair n a ∈ D → a ∈ N ∧ a ∈ Q.P) →
    (∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ N, r ∈ Q.P → ∃ a, ZFSet.pair n a ∈ D ∧ Q.Le a r) →
    ∀ p ∈ N, p ∈ Q.P → ∃ q, Q.Le q p ∧ ∃ A ∈ V, A ⊆ D ∧ ∀ n : ℕ,
      Set.encard {a | ZFSet.pair (zfNat n) a ∈ A} ≤ 2 ^ n ∧
      ∀ r, Q.Le r q → ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧ Q.Compat r a

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- Finitely decisive posets are finitely meeting. -/
theorem FinitelyDecisive.finitelyMeeting (hQ : FinitelyDecisive V Q) : FinitelyMeeting V Q :=
    fun θ N hm hP hl D hD hDN hd p hpN hp ↦ by
  obtain ⟨q, hq, A, hA, hAD, h⟩ := hQ θ N hm hP hl D hD hDN hd p hpN hp
  refine ⟨q, hq, A, hA, hAD, fun n ↦ ⟨Set.finite_of_encard_le_coe (k := 2 ^ n) ?_, (h n).2⟩⟩
  exact_mod_cast (h n).1

/-- Finitely meeting posets are meeting. -/
theorem FinitelyMeeting.meeting (hQ : FinitelyMeeting V Q) : Meeting V Q :=
    fun θ N hm hP hl D hD hDN hd p hpN hp ↦ by
  obtain ⟨q, hq, A, -, hA, h⟩ := hQ θ N hm hP hl D hD hDN hd p hpN hp
  refine ⟨q, hq, fun n r hr ↦ ?_⟩
  obtain ⟨a, ha, h1⟩ := (h n).2 r hr
  exact ⟨a, hA ha, h1⟩

/-- Finitely decisive posets are meeting. -/
theorem FinitelyDecisive.meeting (hQ : FinitelyDecisive V Q) : Meeting V Q :=
  hQ.finitelyMeeting.meeting

/-- Posets meeting countably many dense sets of a submodel are proper. -/
theorem Meeting.isProper (hQ : Meeting V Q) : IsProperIn V Q := by
  intro θ hθ hr h1 hpow N hel hP hL p hp hpN
  have hm : Model V θ N := ⟨hθ, hr, h1, hel⟩
  have hNV := hel.1
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hel.1 omega_mem hpN hel.2.1
  have hPV := Q.P_mem
  let D := ZFSet.pairSep (fun n a ↦ a ∈ N ∧ ∀ d ∈ N, ZFSet.pair n d ∈ e → d ⊆ Q.P →
    (∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x) → a ∈ d) ZFSet.omega Q.P
  have hD : D ∈ V := pairSep_mem (by zfdef [definable_le Q]) omega_mem Q.P_mem
  have hDi (n a) : ZFSet.pair n a ∈ D ↔ n ∈ ZFSet.omega ∧ a ∈ Q.P ∧ a ∈ N ∧
      ∀ d ∈ N, ZFSet.pair n d ∈ e → d ⊆ Q.P → (∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x) → a ∈ d := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  obtain ⟨q, hqp, hA⟩ := hQ θ N hm hP hL D hD
    (fun n a h ↦ ⟨((hDi n a).mp h).2.2.1, ((hDi n a).mp h).2.1⟩) (fun n hn r hrN hr' ↦ by
      obtain ⟨d, hd⟩ := mem_dom.mp ((dom_eq_of_isFunc hen.1).symm ▸ hn)
      have hdN := (ZFSet.pair_mem_prod.mp (hen.1.1 hd)).2
      have huniq {d'} (h : ZFSet.pair n d' ∈ e) : d' = d :=
        (isFunction_of_isFunc hen.1).2 _ _ _ h hd
      by_cases hden : d ⊆ Q.P ∧ ∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x
      · obtain ⟨a, had, haN, har⟩ := elemSubmodel_dense_witness hθ hr hel.2.2 Q hP hL hdN
          hden.2 hr' hrN
        exact ⟨a, (hDi n a).mpr ⟨hn, har.mem_left, haN, fun d' _ h _ _ ↦ huniq h ▸ had⟩, har⟩
      · exact ⟨r, (hDi n r).mpr ⟨hn, hr', hrN, fun d' _ h h₁ h₂ ↦
          (hden (huniq h ▸ ⟨h₁, h₂⟩)).elim⟩, .refl hr'⟩) p hpN hp
  refine ⟨q, hqp.mem_left, hqp, hqp.mem_left, fun d hdN hds hdd v hv ↦ ?_⟩
  obtain ⟨n, hn, hnd⟩ := hen.2 d hdN
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨a, ha, hc⟩ := hA n v hv
  have h := (hDi _ _).mp ha
  exact ⟨a, ZFSet.mem_inter.mpr ⟨h.2.2.2 d hdN hnd hds hdd, h.2.2.1⟩, hc⟩

/-- Finitely decisive posets are proper. -/
theorem FinitelyDecisive.isProper (hQ : FinitelyDecisive V Q) : IsProperIn V Q :=
  hQ.meeting.isProper

end TopologyByExample.Forcing.PartitionForcing
