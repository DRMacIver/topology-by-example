/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.ColumnModels.RandomReadingsInternal
public import TopologyByExample.Forcing.LindelofCones.Syntax
import all TopologyByExample.Forcing.ColumnModels.RandomReadingsInternal
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax

/-!
# Random readings below the continuum

The principle of this file says that `𝔠 = μ⁺ = 2 ^ μ` for some uncountable cardinal `μ`, and that
there is a system of random readings with supports in `𝔠` and at most `μ` types at each point. It
is expressed by a sentence, and it implies that every separable sequentially compact compact
Hausdorff space has at most `𝔠` points. If `𝔠 = ℵ₂ = 2 ^ ℵ₁`, the principle follows from the
existence of random readings with supports in `ω₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- *Random readings below the continuum* inside `T`: for some `μ ≥ ω₁` we have `μ⁺ ≤ 𝔠` and
`2 ^ μ ≤ μ⁺`, and there is a system of random readings with supports in `μ⁺` and at most `μ` types
at each point. -/
@[expose] def ContinuumReadingsIn (T : Set ZFSet.{u}) [TransitiveModel T] : Prop :=
  ∃ μ ∈ T, aleph1In T ⊆ μ ∧ HasInjectionIn T (cardSuccIn T μ) (powersetIn T ZFSet.omega) ∧
    HasInjectionIn T (powersetIn T μ) (cardSuccIn T μ) ∧ RandomReadingsAt T μ (cardSuccIn T μ)

/-- If `𝔠 = ℵ₂ = 2 ^ ℵ₁`, random readings with supports in `ω₂` are enough. -/
theorem RandomReadingsIn.continuumReadingsIn {T : Set ZFSet.{u}} [TransitiveModel T]
    (h : RandomReadingsIn T) (hc : ContinuumEqAleph2In T) (hp : PowerAleph1EqContinuumIn T) :
    ContinuumReadingsIn T :=
  ⟨_, aleph1In_mem, fun _ h ↦ h, hc.1, hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
    (powersetIn_mem omega_mem) aleph2In_mem hp hc.2, h⟩

section Syntax

open PureDelta0 SparseAgreementIn

private def PowerAt (T : Set ZFSet.{u}) (w P : ZFSet.{u}) : Prop := ∀ x ∈ T, x ∈ P ↔ x ⊆ w

private theorem power_def (w P : ℕ) :
    PureFormula fun (T : Set ZFSet.{u}) ρ ↦ PowerAt T (ρ w) (ρ P) :=
  .all ((mem 0 (P + 1)).iff (subset 0 (w + 1))).toPureFormula

private theorem powerAt_iff {T : Set ZFSet.{u}} [TransitiveModel T] {w P : ZFSet.{u}} (hw : w ∈ T)
    (hP : P ∈ T) : PowerAt T w P ↔ P = powersetIn T w := by
  constructor
  · refine fun h ↦ ZFSet.ext fun x ↦ ?_
    rw [mem_powersetIn hw]
    exact ⟨fun hx ↦ ⟨trans hP hx, (h _ (trans hP hx)).mp hx⟩, fun hx ↦ (h _ hx.1).mpr hx.2⟩
  · rintro rfl x hx
    rw [mem_powersetIn hw, and_iff_right hx]

private theorem alephAt_iff {T : Set ZFSet.{u}} [TransitiveModel T] {w a : ZFSet.{u}} (hw : w ∈ T) :
    PureFormula.AlephAt T w a ↔ a = cardSuccIn T w := by
  constructor
  · exact fun ⟨ho, hn, h⟩ ↦ eq_cardSuccIn_of_char hw ho hn h
  · rintro rfl
    exact ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn hw hb⟩

private def ExpandedC (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ P ∈ T, PowerAt T w P ∧ ∃ a ∈ T, PureFormula.AlephAt T w a ∧
    ∃ μ ∈ T, a ⊆ μ ∧ ∃ κ ∈ T, PureFormula.AlephAt T μ κ ∧ ∃ Q ∈ T, PowerAt T μ Q ∧ HasInjectionIn T
      κ P ∧
      HasInjectionIn T Q κ ∧
    ∃ S ∈ T, ∃ Θ ∈ T, ∃ O ∈ T, ∃ C ∈ T, ∃ D ∈ T, ∃ E ∈ T, ∃ Y ∈ T, ∃ L ∈ T, ∃ B ∈ T,
      IsReadings T w P μ κ S Θ O C D E Y L B

private theorem expandedC_def : PureFormula fun (T : Set ZFSet.{u}) _ ↦ ExpandedC T :=
  .ex ((isOmega 0).toPureFormula.and (.ex ((power_def 1 0).and (.ex ((PureFormula.alephAt 2 0).and
    (.ex ((subset 1 0).toPureFormula.and (.ex ((PureFormula.alephAt 1 0).and (.ex ((power_def 2
      0).and
      ((hasInjection_def 1 4).and ((hasInjection_def 0 1).and
        (.ex (.ex (.ex (.ex (.ex (.ex (.ex (.ex (.ex (isReadings_def 14 13 11 10 8 7 6 5 4 3 2 1
          0)))))))))))))))))))))))

private theorem expandedC_iff (T : Set ZFSet.{u}) [TransitiveModel T] :
    ExpandedC T ↔ ContinuumReadingsIn T := by
  have hw : ZFSet.omega.{u} ∈ T := omega_mem
  constructor
  · rintro ⟨_, -, rfl, P, hP, hPe, a, -, ha, μ, hμ, haμ, κ, -, hκ, Q, hQ, hQe, h1, h2, h⟩
    obtain rfl := (powerAt_iff hw hP).mp hPe
    obtain rfl := (alephAt_iff hw).mp ha
    obtain rfl := (alephAt_iff hμ).mp hκ
    obtain rfl := (powerAt_iff hμ hQ).mp hQe
    exact ⟨μ, hμ, haμ, h1, h2, h⟩
  · rintro ⟨μ, hμ, haμ, h1, h2, h⟩
    have hP := powersetIn_mem hw
    have hQ := powersetIn_mem hμ
    exact ⟨_, hw, rfl, _, hP, (powerAt_iff hw hP).mpr rfl, _, aleph1In_mem,
      (alephAt_iff hw).mpr rfl, μ, hμ, haμ, _, cardSuccIn_mem hμ, (alephAt_iff hμ).mpr rfl, _, hQ,
      (powerAt_iff hμ hQ).mpr rfl, h1, h2, h⟩

/-- Random readings below the continuum are expressed by a sentence. -/
theorem ContinuumReadingsIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ ContinuumReadingsIn N) := by
  obtain ⟨φ, hφ⟩ := expandedC_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun N _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := N)) φ.freeBound φ (ExpandedC N)
    (hφ N trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem N)).trans (expandedC_iff N)

end Syntax

open Cardinal Set in
/-- **Random readings below the continuum in the universe of all sets** imply that every separable
sequentially compact compact Hausdorff space has at most `𝔠` points. -/
theorem ContinuumReadingsIn.separableSeqCompactCardinality
    (h : ContinuumReadingsIn (univ : Set ZFSet.{0})) : SeparableSeqCompactCardinality := by
  obtain ⟨μ, -, h1, hκ, hp, h⟩ := h
  have hs : ZFSet.card (cardSuccIn (univ : Set ZFSet.{0}) μ) = Order.succ (ZFSet.card μ) := by
    rw [cardSuccIn_univ, Ordinal.card_toZFSet, card_ord]
  have h1' : ℵ₁ ≤ ZFSet.card μ := card_aleph1In_univ ▸ ZFSet.card_mono h1
  rw [hasInjectionIn_univ_iff, hs, powersetIn_univ, card_powerset_omega] at hκ
  rw [hasInjectionIn_univ_iff, hs, powersetIn_univ, ZFSet.card_powerset] at hp
  have hc : 𝔠 = Order.succ (ZFSet.card μ) := by
    refine le_antisymm (le_trans ?_ hp) hκ
    rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero ((aleph0_le_aleph 1).trans h1')
  exact h.separableSeqCompactCardinality h1' hc (hc ▸ hp)

end TopologyByExample.Forcing

assert_standard_axioms
  TopologyByExample.Forcing.ContinuumReadingsIn.separableSeqCompactCardinality
