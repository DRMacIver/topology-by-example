/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Names
public import TopologyByExample.Forcing.Boolean.Joint.Semantics
public import TopologyByExample.Forcing.Boolean.Point
public import TopologyByExample.Forcing.RandomSouslin.Points

/-!
# Forcing and almost sure truth

In a measure representation, almost every point gives a generic filter. Conversely,
every nonzero Boolean value contains a condition, whose set has positive measure.
Hence testing a Boolean implication almost everywhere suffices to prove it in the
ground completion. A condition forces a formula exactly when the formula holds
almost everywhere on its set.

For assertions recognised by signed requests, this identifies truth at every
generic with almost sure truth and truth at some generic with positive probability.
The recognition hypothesis is essential for passing from an almost sure assertion
to a statement about arbitrary generic filters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.MeasureRep

open MeasureTheory Filter ForcingPoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)

attribute [local instance] MeasureRep.measurableSpace MeasureRep.isProbabilityMeasure

/-- Every nonzero Boolean value is witnessed on a set of positive measure. -/
theorem ne_bot_iff_frequently (a : P.completion) :
    a ≠ ⊥ ↔ ∃ᵐ x ∂m.μ, ∃ hx : IsGeneric P (m.pointFilter x), hx.point a := by
  constructor
  · intro h
    have ha : a.val ≠ ⊥ := fun e ↦ h (Subtype.ext e)
    obtain ⟨p, hp⟩ := RO.ne_bot_iff.mp ha
    have hpP := (OrderDual.ofDual p).property
    have hne := (measureReal_eq_zero_iff (measure_ne_top _ _)).not.mp (m.pos _ hpP).ne'
    refine ((frequently_ae_mem_iff.mpr hne).and_eventually m.ae_isGeneric).mono ?_
    rintro x ⟨hx, hg⟩
    exact ⟨hg, _, ⟨hpP, hx⟩, (mem_openCode hpP).mpr hp⟩
  · rintro h rfl
    obtain ⟨x, hx, ha⟩ := h.exists
    exact hx.point_bot ha

/-- Almost everywhere implication reflects the Boolean order. -/
theorem le_iff_ae (a b : P.completion) :
    a ≤ b ↔ ∀ᵐ x ∂m.μ, ∀ hx : IsGeneric P (m.pointFilter x), hx.point a → hx.point b := by
  constructor
  · exact fun h ↦ .of_forall fun _ hx ↦ OrderHomClass.mono hx.point h
  · intro h
    by_contra hne
    have hd : a ⊓ bᶜ ≠ ⊥ := by rwa [← sdiff_eq, ne_eq, sdiff_eq_bot_iff]
    obtain ⟨_, ⟨hx, he⟩, hi⟩ := (((m.ne_bot_iff_frequently _).mp hd).and_eventually h).exists
    rw [hx.point_inf, hx.point_compl] at he
    exact he.2 (hi hx he.1)

/-- Almost everywhere truth reflects the top Boolean value. -/
theorem eq_top_iff_ae (a : P.completion) :
    a = ⊤ ↔ ∀ᵐ x ∂m.μ, ∀ hx : IsGeneric P (m.pointFilter x), hx.point a := by
  rw [eq_top_iff, m.le_iff_ae]
  exact eventually_congr <| .of_forall fun _ ↦ forall_congr' fun hx ↦ imp_iff_right hx.point_top

/-- On the set representing a condition, test an assertion given its Boolean value. -/
theorem atCondition_le_iff_ae {a : P.completion} {φ : Set ZFSet.{u} → Prop}
    (ha : ∀ G (hg : IsGeneric P G), hg.point a ↔ φ G) {p : ZFSet.{u}} (hp : p ∈ P.P) :
    P.atCondition hp ≤ a ↔ ∀ᵐ x ∂m.μ, x ∈ m.c p → φ (m.pointFilter x) := by
  rw [m.le_iff_ae]
  constructor
  · intro h
    filter_upwards [h, m.ae_isGeneric] with x h hx hxp
    exact (ha _ hx).mp (h hx ((hx.point_atCondition hp).mpr ⟨hp, hxp⟩))
  · intro h
    filter_upwards [h] with x h hx hx'
    exact (ha _ hx).mpr (h ((hx.point_atCondition hp).mp hx').2)

/-- A condition forces a formula with name parameters just when it holds almost
everywhere on the set representing the condition. -/
theorem forces_iff_ae {p : ZFSet.{u}} (hp : p ∈ P.P) (φ : ZFFormula)
    {ρ : ℕ → ZFSet.{u}} (hm : ∀ n, ρ n ∈ M.carrier) (hn : ∀ n, IsName P.P (ρ n)) :
    Forces P φ p ρ ↔ ∀ᵐ x ∂m.μ, x ∈ m.c p →
      Realize (genericExtension M.carrier P.P (m.pointFilter x)) φ (val (m.pointFilter x) ∘ ρ) := by
  rw [← P.atCondition_le_truthValue φ hm hp]
  exact m.atCondition_le_iff_ae (fun _ hg ↦ P.point_truthValue φ hm hn hg) hp

/-- Test a list of signed requests on the same generic. -/
theorem joint_forced_iff_ae {p : ZFSet.{u}} (hp : p ∈ P.P) (rs : List (Joint.Request P)) :
    Joint.Forced rs p ↔ ∀ᵐ x ∂m.μ, x ∈ m.c p → Joint.Holds rs (m.pointFilter x) := by
  rw [Joint.forced_iff rs hp]
  exact m.atCondition_le_iff_ae (fun _ hg ↦ Joint.point_value rs hg) hp

/-- Any assertion about a generic with a ground Boolean value can be tested almost surely. -/
theorem forall_generic_iff_ae_of_value {φ : ∀ G, IsGeneric P G → Prop} {a : P.completion}
    (ha : ∀ G (hg : IsGeneric P G), hg.point a ↔ φ G hg) :
    (∀ G hg, φ G hg) ↔
      ∀ᵐ x ∂m.μ, ∀ hx : IsGeneric P (m.pointFilter x), φ (m.pointFilter x) hx := by
  refine ⟨fun h ↦ .of_forall fun _ hx ↦ h _ hx, fun h G hg ↦ (ha G hg).mp ?_⟩
  have ht : a = ⊤ := (m.eq_top_iff_ae a).mpr (h.mono fun _ h hx ↦ (ha _ hx).mpr (h hx))
  exact ht.symm ▸ hg.point_top

/-- Test a formula about the generic set and parameters from the ground. -/
theorem pureFormula_iff_ae {φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hφ : PureFormula φ) {σ : ℕ → ZFSet.{u}} (hσ : ∀ n, σ n ∈ M.carrier) :
    (∀ G (hg : IsGeneric P G), φ (M.extend P hg).carrier (envCons (genericSet P G) σ)) ↔
      ∀ᵐ x ∂m.μ, ∀ hx : IsGeneric P (m.pointFilter x),
        φ (M.extend P hx).carrier (envCons (genericSet P (m.pointFilter x)) σ) :=
  m.forall_generic_iff_ae_of_value (a := (hφ.genericRequest P hσ).value) fun _ hg ↦
    ((hφ.genericRequest P hσ).point_value hg).trans (hφ.genericRequest_holds hσ hg)

/-- For a recognised goal, an almost sure argument gives the conclusion at every generic. -/
theorem forall_generic_iff_ae {φ : CTM.{u} → Prop} (h : M.ByRequests φ) :
    (∀ G (hg : IsGeneric P G), φ (M.extend P hg)) ↔
      ∀ᵐ x ∂m.μ, ∀ hx : IsGeneric P (m.pointFilter x), φ (M.extend P hx) := by
  obtain ⟨rs, hr⟩ := h P
  exact m.forall_generic_iff_ae_of_value (a := Joint.value rs) fun G hg ↦
    (Joint.point_value rs hg).trans (hr G hg)

/-- For a recognised goal, one successful generic is equivalent to positive probability. -/
theorem exists_generic_iff_frequently {φ : CTM.{u} → Prop} (h : M.ByRequests φ) :
    (∃ G, ∃ hg : IsGeneric P G, φ (M.extend P hg)) ↔
      ∃ᵐ x ∂m.μ, ∃ hx : IsGeneric P (m.pointFilter x), φ (M.extend P hx) := by
  obtain ⟨rs, hr⟩ := h P
  trans Joint.value rs ≠ ⊥
  · rw [Joint.value_ne_bot_iff_exists_generic]
    exact exists_congr fun G ↦ ⟨fun ⟨hg, ht⟩ ↦ ⟨hg, (hr G hg).mpr ht⟩,
      fun ⟨hg, ht⟩ ↦ ⟨hg, (hr G hg).mp ht⟩⟩
  rw [m.ne_bot_iff_frequently]
  exact frequently_congr <| .of_forall fun _ ↦ exists_congr fun hx ↦
    (Joint.point_value rs hx).trans (hr _ hx)

end TopologyByExample.Forcing.MeasureRep
