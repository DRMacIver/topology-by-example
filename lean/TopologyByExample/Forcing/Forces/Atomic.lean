/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Names.Basic
public import TopologyByExample.Forcing.Poset.Basic

/-!
# The forcing relation for atomic formulas

The relations "`p` forces `σ = τ`" and "`p` forces `σ ∈ τ`", defined by recursion on the rank of the
names. Both pass to stronger conditions and hold at `p` if they hold densely below `p`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Kunen's weak forcing relation for atomic equality `p ⊩* σ = τ`, defined by well-founded
recursion on `σ.rank`. Both halves recurse strictly on pairs `(π, ρ)` with `π ∈ dom σ` and
`ρ ∈ dom τ`. -/
def ForcesEq (poset : ForcingPoset M) (p σ τ : ZFSet.{u}) : Prop :=
  p ∈ poset.P ∧
  (∀ π : dom σ, ∀ s ∈ poset.P, ZFSet.pair π.val s ∈ σ →
    ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
      ∃ r ∈ poset.P, poset.Le r q ∧ ∃ ρ : dom τ, ∃ t ∈ poset.P,
        ZFSet.pair ρ.val t ∈ τ ∧ poset.Le r t ∧ ForcesEq poset r π.val ρ.val) ∧
  (∀ ρ : dom τ, ∀ t ∈ poset.P, ZFSet.pair ρ.val t ∈ τ →
    ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
      ∃ r ∈ poset.P, poset.Le r q ∧ ∃ π : dom σ, ∃ s ∈ poset.P,
        ZFSet.pair π.val s ∈ σ ∧ poset.Le r s ∧ ForcesEq poset r π.val ρ.val)
termination_by σ.rank
decreasing_by all_goals exact rank_lt_of_mem_dom π.property

theorem forcesEq_iff (poset : ForcingPoset M) {p σ τ : ZFSet.{u}} :
    ForcesEq poset p σ τ ↔
      p ∈ poset.P ∧
      (∀ π s, ZFSet.pair π s ∈ σ → s ∈ poset.P →
        ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
          ∃ r ∈ poset.P, poset.Le r q ∧ ∃ ρ t, ZFSet.pair ρ t ∈ τ ∧ t ∈ poset.P ∧
            poset.Le r t ∧ ForcesEq poset r π ρ) ∧
      (∀ ρ t, ZFSet.pair ρ t ∈ τ → t ∈ poset.P →
        ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
          ∃ r ∈ poset.P, poset.Le r q ∧ ∃ π s, ZFSet.pair π s ∈ σ ∧ s ∈ poset.P ∧
            poset.Le r s ∧ ForcesEq poset r π ρ) := by
  rw [ForcesEq]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · constructor
    · intro h π s hπs hs q hq hqp hqs
      obtain ⟨r, hr, hrq, ⟨ρ, _⟩, t, ht, hρt, hrt, hfeq⟩ :=
        h ⟨π, mem_dom.mpr ⟨s, hπs⟩⟩ s hs hπs q hq hqp hqs
      exact ⟨r, hr, hrq, ρ, t, hρt, ht, hrt, hfeq⟩
    · intro h ⟨π, _⟩ s hs hπs q hq hqp hqs
      obtain ⟨r, hr, hrq, ρ, t, hρt, ht, hrt, hfeq⟩ := h π s hπs hs q hq hqp hqs
      exact ⟨r, hr, hrq, ⟨ρ, mem_dom.mpr ⟨t, hρt⟩⟩, t, ht, hρt, hrt, hfeq⟩
  · constructor
    · intro h ρ t hρt ht q hq hqp hqt
      obtain ⟨r, hr, hrq, ⟨π, _⟩, s, hs, hπs, hrs, hfeq⟩ :=
        h ⟨ρ, mem_dom.mpr ⟨t, hρt⟩⟩ t ht hρt q hq hqp hqt
      exact ⟨r, hr, hrq, π, s, hπs, hs, hrs, hfeq⟩
    · intro h ⟨ρ, _⟩ t ht hρt q hq hqp hqt
      obtain ⟨r, hr, hrq, π, s, hπs, hs, hrs, hfeq⟩ := h ρ t hρt ht q hq hqp hqt
      exact ⟨r, hr, hrq, ⟨π, mem_dom.mpr ⟨s, hπs⟩⟩, s, hs, hπs, hrs, hfeq⟩

theorem ForcesEq.mem_P {poset : ForcingPoset M} {p σ τ : ZFSet.{u}}
    (h : ForcesEq poset p σ τ) : p ∈ poset.P :=
  (forcesEq_iff poset).mp h |>.1

theorem ForcesEq.mono {poset : ForcingPoset M} {p q σ τ : ZFSet.{u}}
    (h : ForcesEq poset p σ τ) (hqp : poset.Le q p) : ForcesEq poset q σ τ := by
  rw [forcesEq_iff] at h ⊢
  refine ⟨hqp.mem_left, fun π s hπs hs u hu huq hus => h.2.1 π s hπs hs u hu (huq.trans hqp) hus,
    fun ρ t hρt ht u hu huq hut => h.2.2 ρ t hρt ht u hu (huq.trans hqp) hut⟩

theorem ForcesEq.of_dense {poset : ForcingPoset M} {p σ τ : ZFSet.{u}} (hp : p ∈ poset.P)
    (hdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ ForcesEq poset r σ τ) :
    ForcesEq poset p σ τ := by
  rw [forcesEq_iff]
  refine ⟨hp, fun π s hπs hs q hq hqp hqs => ?_, fun ρ t hρt ht q hq hqp hqt => ?_⟩
  · obtain ⟨u, hu, huq, huF⟩ := hdense q hq hqp
    obtain ⟨r, hr, hru, rest⟩ := ((forcesEq_iff poset).mp huF).2.1 π s hπs hs u hu
      (poset.le_refl u hu) (huq.trans hqs)
    exact ⟨r, hr, hru.trans huq, rest⟩
  · obtain ⟨u, hu, huq, huF⟩ := hdense q hq hqp
    obtain ⟨r, hr, hru, rest⟩ := ((forcesEq_iff poset).mp huF).2.2 ρ t hρt ht u hu
      (poset.le_refl u hu) (huq.trans hqt)
    exact ⟨r, hr, hru.trans huq, rest⟩

/-- Kunen's weak forcing relation for atomic membership `p ⊩* σ ∈ τ`. -/
def ForcesMem (poset : ForcingPoset M) (p σ τ : ZFSet.{u}) : Prop :=
  p ∈ poset.P ∧
  ∀ q ∈ poset.P, poset.Le q p →
    ∃ r ∈ poset.P, poset.Le r q ∧ ∃ ρ t, ZFSet.pair ρ t ∈ τ ∧ t ∈ poset.P ∧
      poset.Le r t ∧ ForcesEq poset r σ ρ

theorem ForcesMem.mem_P {poset : ForcingPoset M} {p σ τ : ZFSet.{u}}
    (h : ForcesMem poset p σ τ) : p ∈ poset.P := h.1

theorem ForcesMem.mono {poset : ForcingPoset M} {p q σ τ : ZFSet.{u}}
    (h : ForcesMem poset p σ τ) (hqp : poset.Le q p) : ForcesMem poset q σ τ :=
  ⟨hqp.mem_left, fun u hu huq => h.2 u hu (huq.trans hqp)⟩

theorem ForcesMem.of_dense {poset : ForcingPoset M} {p σ τ : ZFSet.{u}} (hp : p ∈ poset.P)
    (hdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ ForcesMem poset r σ τ) :
    ForcesMem poset p σ τ := by
  refine ⟨hp, fun q hq hqp => ?_⟩
  obtain ⟨u, hu, huq, huF⟩ := hdense q hq hqp
  obtain ⟨r, hr, hru, rest⟩ := huF.2 u hu (poset.le_refl u hu)
  exact ⟨r, hr, hru.trans huq, rest⟩

end TopologyByExample.Forcing
