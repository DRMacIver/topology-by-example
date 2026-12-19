/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementSlalomDecision
public import TopologyByExample.Forcing.Laver.AgreementSlalomFinite

/-!
# A definable requirement on slalom decisions

At entries already specified by the stem, ask only that some
stronger condition decide a suitable list. This suffices for pure
decisions at the next node when the requirement holds throughout
a cone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.AgreementSlalom

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A definable property true of every condition in the generic
filter holds throughout the cone below some member of the filter. -/
theorem eventually_below {P : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {Q : ZFSet.{u} → Prop} (hd : Definable1 M Q)
    (h : ∀ V ∈ G, Q V) : ∃ T ∈ G, ∀ U, P.Le U T → Q U := by
  let D (T : ZFSet.{u}) := ¬ Q T ∨ ∀ U ∈ P.P, P.Le U T → Q U
  have hD : Definable1 M D :=
    hd.not.or (DefinablePred.ball_const trans P.P_mem
      ((P.delta0_le 0 1).toDefinable.imp hd))
  obtain ⟨T, hT, he, -⟩ := hG.meets_definable_denseBelow hG.one_mem hD
    fun V hV _ ↦ by
      by_cases he : ∀ U ∈ P.P, P.Le U V → Q U
      · exact ⟨V, hV, P.le_refl _ hV, .inr he⟩
      push Not at he
      obtain ⟨U, hu, hle, hf⟩ := he
      exact ⟨U, hu, hle, .inl hf⟩
  exact ⟨T, hT, fun U hu ↦ (Or.resolve_left he (not_not.mpr (h T hT))) U hu.mem_left hu⟩

/-- Every coordinate assigned by the stem admits a refinement
deciding a list within the prescribed bounds. -/
def Refinable (M : Set ZFSet.{u}) [TransitiveModel M] (τ w U : ZFSet.{u}) : Prop :=
  ∀ u ∈ U, ((laverPoset M).Le U (laverPoset M).one ∧ IsLaverStem U u) →
    ∀ n ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega, ZFSet.pair n b ∈ w →
      ∀ k ∈ ZFSet.omega, ZFSet.pair n k ∈ u →
        ∃ V ∈ laverP M, (laverPoset M).Le V U ∧
          ∃ a ∈ powersetIn M ZFSet.omega, a ⊆ insert k k ∧ HasInjectionIn M a b ∧ Entry M τ n a V

private theorem in_succ (a k : ℕ) :
    Delta0Pred M fun ρ ↦ ρ a ⊆ insert (ρ k) (ρ k) := by
  have hd : Delta0Pred M (fun ρ ↦ ∀ i ∈ ρ a, i = ρ k ∨ i ∈ ρ k) :=
    Delta0Pred.ball trans a ((Delta0Pred.eq nonempty 0 (k + 1)).or
      (Delta0Pred.mem nonempty 0 (k + 1)))
  exact hd.of_iff fun _ _ ↦ ⟨fun h _ hi ↦ ZFSet.mem_insert_iff.mpr (h _ hi),
    fun h _ hi ↦ ZFSet.mem_insert_iff.mp (h hi)⟩

/-- The refinement requirement is definable in the model. -/
theorem definable_refinable {τ w : ZFSet.{u}} (hτ : τ ∈ M) (hw : w ∈ M) :
    Definable1 M (Refinable M τ w) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have ht : IsLaverTree M (laverPoset M).one := mem_laverP.mp (laverPoset M).one_mem_P
  have hwid : DefinablePred M (fun ρ ↦ HasInjectionIn M (ρ 0) (ρ 3)) :=
    DefinablePred.ex (Delta0Pred.isInjection h hn 1 4 0).toDefinable
  have hentry := (in_succ (M := M) 0 2).toDefinable.and (hwid.and (definable_entry hτ 4 0 1))
  have haux := DefinablePred.bex_const h laverP_mem
    (((laverPoset M).delta0_le 0 5).toDefinable.and
      (DefinablePred.bex_const h (powersetIn_mem hω) hentry))
  exact DefinablePred.ball h 0 ((definable2_laver_le_stem ht).imp
    (DefinablePred.ball_const h hω (DefinablePred.ball_const h hω
      ((Delta0Pred.pair_mem_const h hn hw 1 0).toDefinable.imp
        (DefinablePred.ball_const h hω ((Delta0Pred.pair_mem h hn 2 0 3).toDefinable.imp
          haux))))))

end TopologyByExample.Forcing.AgreementSlalom
