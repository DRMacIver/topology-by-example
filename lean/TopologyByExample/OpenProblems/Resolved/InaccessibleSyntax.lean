/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InaccessibleModel

/-!
# A first-order sentence for the regular limit continuum with matching

The set of natural numbers and its relative power set are bound as variables, so that one closed
sentence expresses the principle in every transitive model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.InaccessibleContinuum

open Forcing Forcing.TransitiveModel Forcing.PureDelta0

private theorem hasInjection_def (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasInjectionIn T (ρ a) (ρ b)) :=
  PureFormula.ex ((isFunc (a + 1) (b + 1) 0).and (ball (a + 1) (ball (a + 2) (ball (b + 3)
    ((pair_mem 2 0 3).imp ((pair_mem 1 0 3).imp (eq 2 1))))))).toPureFormula

/-- A triple belongs to a set, with the pairs bound as variables. -/
private theorem triple_def (i k x t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ i) (ρ k)) (ρ x) ∈ ρ t) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ z ∈ ρ t, ∃ s ∈ z, ∃ a ∈ s,
      z = ZFSet.pair a (ρ x) ∧ a = ZFSet.pair (ρ i) (ρ k)) :=
    bex t (bex 0 (bex 0 ((isPair 0 (x + 3) 2).and (isPair (i + 3) (k + 3) 0))))
  refine h.of_iff fun ρ ↦ ⟨?_, fun hm ↦ ?_⟩
  · rintro ⟨z, hz, _, _, a, _, rfl, rfl⟩
    exact hz
  · exact ⟨_, hm, _, ZFSet.mem_pair.mpr (.inr rfl), _, ZFSet.mem_pair.mpr (.inl rfl), rfl, rfl⟩

private def MatchAt (N : Set ZFSet.{u}) (w κ : ZFSet.{u}) : Prop :=
  ∀ α ∈ κ, ∀ F ∈ N,
    (∀ ξ ∈ α, ∀ n ∈ w, ∃ m ∈ w, ZFSet.pair (ZFSet.pair ξ n) m ∈ F ∧
      ∀ m' ∈ w, ZFSet.pair (ZFSet.pair ξ n) m' ∈ F → m' = m) →
    ∃ g ∈ N, (∀ n ∈ w, ∀ m ∈ w, ∀ m' ∈ w, ZFSet.pair n m ∈ g → ZFSet.pair n m' ∈ g → m = m') ∧
      ∀ ξ ∈ α, ∃ n ∈ w, ∃ m ∈ w, ZFSet.pair (ZFSet.pair ξ n) m ∈ F ∧ ZFSet.pair n m ∈ g

private theorem match_def (w κ : ℕ) :
    PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦ MatchAt N (ρ w) (ρ κ)) :=
  PureFormula.ball κ (PureFormula.all ((ball 1 (ball (w + 3) (bex (w + 4)
    ((triple_def 2 1 0 3).and (ball (w + 5) ((triple_def 3 2 0 4).imp
      (eq 0 1))))))).toPureFormula.imp (PureFormula.ex
    ((ball (w + 3) (ball (w + 4) (ball (w + 5) ((pair_mem 2 1 3).imp
      ((pair_mem 2 0 3).imp (eq 1 0)))))).and
      (ball 2 (bex (w + 4) (bex (w + 5) ((triple_def 2 1 0 4).and
        (pair_mem 1 0 3)))))).toPureFormula)))

private theorem bounded_def (κ : ℕ) :
    PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦ BoundedIn N (ρ κ)) :=
  PureFormula.ball κ (PureFormula.all ((isFunc 1 (κ + 2) 0).imp
    (bex (κ + 2) (ball 2 (ball (κ + 4) ((pair_mem 1 0 3).imp (mem 0 2)))))).toPureFormula)

private def PowerAt (T : Set ZFSet.{u}) (a p : ZFSet.{u}) : Prop :=
  ∀ b ∈ T, b ∈ p ↔ b ⊆ a

private theorem power_def (a p : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ PowerAt T (ρ a) (ρ p)) :=
  PureFormula.all ((mem 0 (p + 1)).iff (subset 0 (a + 1))).toPureFormula

private def Expanded (N : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ N, w = ZFSet.omega ∧ ∃ V ∈ N, PowerAt N w V ∧ ∃ κ ∈ N, ZFSet.IsOrdinal κ ∧
    HasInjectionIn N κ V ∧ HasInjectionIn N V κ ∧ (∀ α ∈ κ, ¬ HasInjectionIn N κ α) ∧
    (∀ α ∈ κ, ∃ β ∈ κ, ¬ HasInjectionIn N β α) ∧ BoundedIn N κ ∧ MatchAt N w κ

private theorem expanded_def : PureFormula (fun N : Set ZFSet.{u} ↦ fun _ ↦ Expanded N) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.ex ((power_def 1 0).and
    (PureFormula.ex ((isOrdinal 0).toPureFormula.and ((hasInjection_def 0 1).and
      ((hasInjection_def 1 0).and ((PureFormula.ball 0 (hasInjection_def 1 0).not).and
        ((PureFormula.ball 0 (PureFormula.bex 1 (hasInjection_def 0 1).not)).and
          ((bounded_def 0).and (match_def 2 0)))))))))))

private theorem expanded_iff (N : Set ZFSet.{u}) [TransitiveModel N] :
    Expanded N ↔ HypothesisIn N := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  constructor
  · rintro ⟨_, _, rfl, V, hV, hP, κ, hκ, h⟩
    have he : V = powersetIn N ZFSet.omega := by
      ext b
      rw [mem_powersetIn hw]
      exact ⟨fun hb ↦ ⟨trans hV hb, (hP b (trans hV hb)).mp hb⟩, fun ⟨hb, h⟩ ↦ (hP b hb).mpr h⟩
    subst he
    exact ⟨κ, hκ, h⟩
  · rintro ⟨κ, hκ, h⟩
    exact ⟨_, hw, rfl, _, powersetIn_mem hw, fun b hb ↦ by rw [mem_powersetIn hw, and_iff_right hb],
      κ, hκ, h⟩

/-- A single closed first-order sentence expresses the principle in every transitive model. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ HypothesisIn N) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun N _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := N)) φ.freeBound φ (Expanded N)
    (hφ N trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem N)).trans (expanded_iff N)

end TopologyByExample.OpenProblems.Resolved.InaccessibleContinuum
