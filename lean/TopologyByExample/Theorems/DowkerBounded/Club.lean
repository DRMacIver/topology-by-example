/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Oscillation
public import Mathlib.SetTheory.Cardinal.Cofinality.Club

/-!
# Stationary thinning on the countable ordinals

A stationary family has stationary subfamilies with a fixed regressive witness or a
fixed choice from a countable list. We also record the club of limit points needed for
the one-coordinate version of Moore's chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

open Cardinal Ordinal

theorem regular : IsRegularCardinalOrder Ω := by
  constructor
  change typeLT (ω₁ : Ordinal.{0}).ToType ≤ (Order.cof (ω₁ : Ordinal.{0}).ToType).ord
  rw [Ordinal.type_toType, Ordinal.cof_toType, Cardinal.cof_omega_one]
  simp

attribute [local instance] regular

theorem cof_ne : Order.cof Ω ≠ ℵ₀ := by
  rw [cof_eq_cardinalMk]
  exact (aleph0_lt_mk_iff.mpr inferInstance).ne'

/-- Stationary thinning for a choice of ordinal below each index. -/
theorem press {S : Set Ω} (hs : IsStationary S) {P : Ω → Ω → Prop}
    (h : ∀ b ∈ S, ∃ r < b, P b r) : ∃ r, IsStationary {b ∈ S | r < b ∧ P b r} := by
  classical
  choose! f hf hg using h
  obtain ⟨r, hr⟩ := exists_isStationary_preimage_singleton cof_ne hs hf
  refine ⟨r, hr.mono ?_⟩
  rintro b ⟨hb, he⟩
  change f b = r at he
  exact ⟨hb, he ▸ hf _ hb, he ▸ hg _ hb⟩

/-- Stationary thinning for a choice in a countable set. -/
theorem thin {X : Type} {S : Set Ω} (hs : IsStationary S)
    {T : Set X} (ht : T.Countable) {P : Ω → X → Prop}
    (h : ∀ b ∈ S, ∃ t ∈ T, P b t) : ∃ t ∈ T, IsStationary {b ∈ S | P b t} := by
  have : Countable T := ht
  have hu : IsStationary (⋃ t : T, {b ∈ S | P b t.val}) := by
    refine hs.mono fun b hb ↦ ?_
    obtain ⟨t, ht, hp⟩ := h b hb
    exact mem_iUnion.mpr ⟨⟨t, ht⟩, hb, hp⟩
  obtain ⟨t, hh⟩ := (isStationary_iUnion_iff_of_countable cof_ne).mp hu
  exact ⟨t, t.property, hh⟩

theorem unbounded {S : Set Ω} (hs : IsStationary S) : ¬BddAbove S := by
  rw [not_bddAbove_iff]
  intro b
  obtain ⟨x, hx, he⟩ := hs (isClub_Ioi b)
  exact ⟨x, hx, he⟩

theorem stationary_inter {S C : Set Ω} (hs : IsStationary S) (hc : IsClub C) :
    IsStationary (S ∩ C) := by
  intro T ht
  obtain ⟨x, hx, hy, hz⟩ := hs (hc.inter cof_ne ht)
  exact ⟨x, ⟨hx, hy⟩, hz⟩

/-- Nonzero countable limit ordinals form a club. -/
theorem limit_club : IsClub {d : Ω | IsSuccLimit d} := by
  have hc : IsClub {d : Ω | ∀ b < d, succ b < d} :=
    IsClub.diag cof_ne fun b ↦ isClub_Ioi (succ b)
  have he : {d : Ω | IsSuccLimit d} = {d : Ω | ∀ b < d, succ b < d} ∩ Ioi ⊥ := by
    ext d
    simp only [mem_ofPred_eq, mem_inter_iff, mem_Ioi,
      ← isSuccPrelimit_iff_succ_lt, isSuccLimit_iff_of_orderBot, ne_eq, ← bot_lt_iff_ne_bot]
    exact and_comm
  rw [he]
  exact hc.inter_Ioi _

/-- Unboundedly many closed limits below one limit, on a club. -/
theorem closed_limits (F : Ω → Set Ω) (hf : ∀ ν, (F ν).Countable) :
    ∃ C : Set Ω, IsClub C ∧ ∀ d ∈ C, IsSuccLimit d ∧ ClosedUnder F d ∧
      ∀ b < d, ∃ c, b < c ∧ c < d ∧ IsSuccLimit c ∧ ClosedUnder F c := by
  choose c hc hl hs _ using exists_closedUnder F hf
  have hd : IsClub {d : Ω | ∀ b < d, c b < d} :=
    IsClub.diag cof_ne fun b ↦ isClub_Ioi (c b)
  refine ⟨_, limit_club.inter cof_ne hd, fun d h ↦ ⟨h.1, ?_, ?_⟩⟩
  · exact fun b hb x hx ↦ (hs b b (hc b) x hx).trans (h.2 b hb)
  exact fun b hb ↦ ⟨c b, hc b, h.2 b hb, hl b, hs b⟩

end TopologyByExample.DowkerBounded
