/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.MeasureRep
public import TopologyByExample.Forcing.RandomSouslin.Unbounded
import Mathlib.MeasureTheory.Measure.AEMeasurable

/-!
# Almost every point of a measure representation is generic

Let the conditions of a poset in a countable transitive model be represented by sets of positive
measure. Then for almost every point the conditions whose sets contain it form a generic filter.
So properties of all generic extensions translate into measure theoretic statements.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory Filter

namespace MeasureRep

section Transitive

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} (m : MeasureRep.{u, v} M P)

attribute [local instance] MeasureRep.measurableSpace MeasureRep.isProbabilityMeasure

/-- The conditions whose sets contain the point `x`. -/
@[expose] def pointFilter (x : m.X) : Set ZFSet.{u} := {p | p ∈ P.P ∧ x ∈ m.c p}

/-- Almost every point lies in the set of a member of a given predense set. -/
theorem ae_exists_mem {D : ZFSet.{u}} (hD : D ∈ M) (hDP : D ⊆ P.P)
    (h : ∀ p ∈ P.P, ∃ q ∈ D, P.Compat p q) : ∀ᵐ x ∂m.μ, ∃ q ∈ D, q ∈ m.pointFilter x := by
  have hd : Definable1 M (fun p ↦ ∃ q ∈ D, P.Le p q) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    exact (h.toDefinable1 (M := M) [D, P.le] (by simp [hD, P.le_mem])).of_iff fun _ _ ↦ Iff.rfl
  rw [ae_iff, ← measureReal_eq_zero_iff]
  refine le_antisymm (le_of_forall_pos_lt_add fun ε hε ↦ ?_) measureReal_nonneg
  obtain ⟨Q, hQ, -, hlt⟩ := m.exhaust_dense hd (fun p hp ↦ by
    obtain ⟨q, hq, r, -, hrp, hrq⟩ := h p hp
    exact ⟨r, hrp, q, hq, hrq⟩) hε
  rw [zero_add]
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans_lt hlt
  intro x hx hx'
  obtain ⟨r, hr, hxr⟩ := Set.mem_iUnion₂.mp hx'
  obtain ⟨-, q, hq, hrq⟩ := hQ r hr
  exact hx ⟨q, hq, hDP hq, m.mono _ _ hrq hxr⟩

end Transitive

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)

attribute [local instance] MeasureRep.measurableSpace MeasureRep.isProbabilityMeasure

/-- The conditions whose sets contain a given point form a generic filter, for almost every
point. -/
theorem ae_isGeneric : ∀ᵐ x ∂m.μ, IsGeneric P (m.pointFilter x) := by
  have hc : {p | p ∈ P.P}.Countable := M.countable.mono fun p hp ↦ trans P.P_mem hp
  -- incompatible conditions
  have h1 : ∀ᵐ x ∂m.μ, ∀ p ∈ {p | p ∈ P.P}, ∀ q ∈ {q | q ∈ P.P}, ¬ P.Compat p q →
      ¬ (x ∈ m.c p ∧ x ∈ m.c q) := by
    refine (ae_ball_iff hc).mpr fun p hp ↦ (ae_ball_iff hc).mpr fun q hq ↦ ?_
    by_cases h : P.Compat p q
    · exact .of_forall fun _ h' ↦ (h' h).elim
    · have := (measureReal_eq_zero_iff (measure_ne_top _ _)).mp (m.null_of_not_compat hp hq h)
      filter_upwards [measure_eq_zero_iff_ae_notMem.mp this] with x hx _ using hx
  -- dense sets
  have h2 : ∀ᵐ x ∂m.μ, ∀ D ∈ M.carrier, D ⊆ P.P → (∀ p ∈ P.P, ∃ q ∈ D, P.Compat p q) →
      ∃ q ∈ D, q ∈ m.pointFilter x := by
    refine (ae_ball_iff M.countable).mpr fun D hD ↦ ?_
    by_cases h : D ⊆ P.P ∧ ∀ p ∈ P.P, ∃ q ∈ D, P.Compat p q
    · filter_upwards [m.ae_exists_mem hD h.1 h.2] with x hx _ _ using hx
    · exact .of_forall fun _ h1 h2 ↦ (h ⟨h1, h2⟩).elim
  filter_upwards [h1, h2] with x h1 h2
  have hdense (D : ZFSet.{u} → Prop) (hD : Definable1 M.carrier D)
      (h : ∀ p ∈ P.P, ∃ q, P.Le q p ∧ D q) : ∃ q, D q ∧ q ∈ m.pointFilter x := by
    obtain ⟨q, hq, hqx⟩ := h2 _ (sep_mem_of_definable hD P.P_mem) ZFSet.sep_subset fun p hp ↦ by
      obtain ⟨q, hqp, hq⟩ := h p hp
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqp.mem_left, hq⟩, q, hqp.mem_left, hqp, .refl hqp.mem_left⟩
    exact ⟨q, (ZFSet.mem_sep.mp hq).2, hqx⟩
  refine ⟨⟨fun p hp ↦ hp.1, ?_, fun p q hp hq hpq ↦ ⟨hq, m.mono _ _ hpq hp.2⟩,
    fun p q hp hq ↦ ?_⟩, fun D hD hd ↦ ?_⟩
  · obtain ⟨q, hq, hqx⟩ := h2 {P.one} (singleton_mem P.one_mem)
      (fun q hq ↦ ZFSet.mem_singleton.mp hq ▸ P.one_mem_P) fun p hp ↦
      ⟨P.one, ZFSet.mem_singleton.mpr rfl, p, hp, .refl hp, P.le_one p hp⟩
    exact ZFSet.mem_singleton.mp hq ▸ hqx
  · have hpM := trans P.P_mem hp.1
    have hqM := trans P.P_mem hq.1
    have hd : Definable1 M.carrier (fun r ↦ (P.Le r p ∧ P.Le r q) ∨
        (∀ s ∈ P.P, P.Le s r → ¬ P.Le s p) ∨ ∀ s ∈ P.P, P.Le s r → ¬ P.Le s q) := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
          (ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 3 ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 3) ∨
          (∀ s ∈ ρ 4, ZFSet.pair s (ρ 0) ∈ ρ 3 → ¬ ZFSet.pair s (ρ 1) ∈ ρ 3) ∨
          ∀ s ∈ ρ 4, ZFSet.pair s (ρ 0) ∈ ρ 3 → ¬ ZFSet.pair s (ρ 2) ∈ ρ 3) :=
        ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 2 3)).or
          ((PureDelta0.ball 4 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.pair_mem 0 2 4).not)).or
            (PureDelta0.ball 4 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.pair_mem 0 3 4).not)))
      exact (h.toDefinable1 (M := M.carrier) [p, q, P.le, P.P]
        (by simp [hpM, hqM, P.le_mem, P.P_mem])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨r, hr, hrx⟩ := hdense _ hd fun s hs ↦ by
      by_cases h : ∃ t ∈ P.P, P.Le t s ∧ P.Le t p
      · obtain ⟨t, ht, hts, htp⟩ := h
        by_cases h : ∃ r ∈ P.P, P.Le r t ∧ P.Le r q
        · obtain ⟨r, hr, hrt, hrq⟩ := h
          exact ⟨r, hrt.trans hts, .inl ⟨hrt.trans htp, hrq⟩⟩
        · push Not at h
          exact ⟨t, hts, .inr (.inr h)⟩
      · push Not at h
        exact ⟨s, .refl hs, .inr (.inl h)⟩
    rcases hr with h | h | h
    · exact ⟨r, hrx, h⟩
    · exact (h1 r hrx.1 p hp.1 (fun ⟨s, hs, h3, h4⟩ ↦ h s hs h3 h4) ⟨hrx.2, hp.2⟩).elim
    · exact (h1 r hrx.1 q hq.1 (fun ⟨s, hs, h3, h4⟩ ↦ h s hs h3 h4) ⟨hrx.2, hq.2⟩).elim
  · obtain ⟨q, hq, hqx⟩ := hdense (· ∈ D) (DefinablePred.mem_const hD 0) fun p hp ↦
      let ⟨q, hq, hqp⟩ := hd p hp
      ⟨q, hqp, hq⟩
    exact ⟨q, hqx, hq⟩

end MeasureRep

end TopologyByExample.Forcing
