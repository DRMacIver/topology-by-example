/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InaccessibleSyntax
public import TopologyByExample.OpenProblems.Resolved.FiniteMatchModel
import all TopologyByExample.OpenProblems.Resolved.InaccessibleSyntax
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# A first-order sentence for the regular limit continuum with finite matches

Finiteness of the partial functions in a family is expressed by an enumeration in the model. As in
the case of functions on the natural numbers, one closed sentence expresses the principle in every
transitive model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FiniteMatch

open Forcing Forcing.TransitiveModel Forcing.PureDelta0 Forcing.CohenSymmetry
open InaccessibleContinuum

/-- The places of the partial functions in a family are enumerated in the model. -/
private def Enumerated (N : Set ZFSet.{u}) (w α R S : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ α, ∀ k ∈ w, ∃ n ∈ w, ∃ h ∈ N, ∀ η ∈ α, (Bit R ξ k η ∨ Bit S ξ k η) →
    ∃ m ∈ n, ZFSet.pair m η ∈ h ∧ ∀ η' ∈ α, ZFSet.pair m η' ∈ h → η' = η

private theorem enumerated_def (w a r s : ℕ) : PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦
    Enumerated N (ρ w) (ρ a) (ρ r) (ρ s)) :=
  PureFormula.ball a (PureFormula.ball (w + 1) (PureFormula.bex (w + 2) (PureFormula.ex
    (ball (a + 4) (((triple_def 4 3 0 (r + 5)).or (triple_def 4 3 0 (s + 5))).imp
      (bex 2 ((pair_mem 0 1 2).and (ball (a + 6)
        ((pair_mem 1 0 3).imp (eq 0 2))))))).toPureFormula)))

/-- The places of the partial functions in a family are different and have one value. -/
private def Separated (w α R S : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ α, ∀ k ∈ w, ∀ k' ∈ w, ∀ η ∈ α,
    (Bit R ξ k η ∨ Bit S ξ k η) → (Bit R ξ k' η ∨ Bit S ξ k' η) → k = k') ∧
  ∀ ξ ∈ α, ∀ k ∈ w, ∀ η ∈ α, Bit R ξ k η → ¬ Bit S ξ k η

private theorem separated_def (w a r s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Separated (ρ w) (ρ a) (ρ r) (ρ s)) :=
  (ball a (ball (w + 1) (ball (w + 2) (ball (a + 3)
    (((triple_def 3 2 0 (r + 4)).or (triple_def 3 2 0 (s + 4))).imp
      (((triple_def 3 1 0 (r + 4)).or (triple_def 3 1 0 (s + 4))).imp (eq 2 1))))))).and
  (ball a (ball (w + 1) (ball (a + 2)
    ((triple_def 2 1 0 (r + 3)).imp (triple_def 2 1 0 (s + 3)).not))))

private theorem isFamily_iff (N : Set ZFSet.{u}) [TransitiveModel N] {α R S : ZFSet.{u}}
    (hα : α ∈ N) : Enumerated N ZFSet.omega α R S ∧ Separated ZFSet.omega α R S ↔
      IsFamily α R S := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun ξ hξ k hk ↦ ?_, h2, h3⟩
    obtain ⟨n, hn, h, -, hm⟩ := h1 ξ hξ k hk
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hm' (η : ZFSet.{u}) : ∃ m, η ∈ α ∧ (Bit R ξ k η ∨ Bit S ξ k η) →
        m ∈ zfNat.{u} n ∧ ZFSet.pair m η ∈ h ∧ ∀ η' ∈ α, ZFSet.pair m η' ∈ h → η' = η := by
      by_cases hη : η ∈ α ∧ (Bit R ξ k η ∨ Bit S ξ k η)
      · obtain ⟨m, hm⟩ := hm η hη.1 hη.2
        exact ⟨m, fun _ ↦ hm⟩
      · exact ⟨∅, fun h ↦ absurd h hη⟩
    choose f hf using hm'
    have hfin : {m | m ∈ zfNat.{u} n}.Finite := by
      refine ((Set.finite_lt_nat n).image zfNat.{u}).subset fun m hm ↦ ?_
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hm)
      exact ⟨k, zfNat_mem_iff.mp hm, rfl⟩
    refine Set.Finite.of_injOn (f := f) (fun η hη ↦ (hf η hη).1) (fun η hη η' hη' he ↦ ?_) hfin
    exact ((hf η hη).2.2 η' hη'.1 (he ▸ (hf η' hη').2.1)).symm
  · intro h
    refine ⟨fun ξ hξ k hk ↦ ?_, h.disjoint, h.consistent⟩
    obtain ⟨u, -, ⟨n, f, hf, hfb⟩, hu⟩ := exists_isFiniteIn_of_finite (M := N) (h.finite ξ hξ k hk)
      fun η hη ↦ trans hα hη.1
    refine ⟨_, zfNat_mem_omega n, f, hf, fun η hη hb ↦ ?_⟩
    obtain ⟨m, hm, hmη⟩ := hfb.2.2 η ((hu η).mpr ⟨hη, hb⟩)
    exact ⟨m, hm, hmη, fun η' _ h' ↦ (isFunction_of_isFunc hfb.1.1).2 _ _ _ h' hmη⟩

private def MatchAt (N : Set ZFSet.{u}) (w κ : ZFSet.{u}) : Prop :=
  ∀ α ∈ κ, ∀ R ∈ N, ∀ S ∈ N, Enumerated N w α R S ∧ Separated w α R S →
    ∃ g ∈ N, ∀ ξ ∈ α, ∃ k ∈ w, ∀ η ∈ α, (Bit R ξ k η → η ∈ g) ∧ (Bit S ξ k η → η ∉ g)

private theorem match_def (w κ : ℕ) :
    PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦ MatchAt N (ρ w) (ρ κ)) :=
  PureFormula.ball κ (PureFormula.all (PureFormula.all
    (((enumerated_def (w + 3) 2 1 0).and (separated_def (w + 3) 2 1 0).toPureFormula).imp
      (PureFormula.ex (ball 3 (bex (w + 5) (ball 5
        (((triple_def 2 1 0 5).imp (mem 0 3)).and
          ((triple_def 2 1 0 4).imp (mem 0 3).not))))).toPureFormula))))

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

private theorem matchAt_iff (N : Set ZFSet.{u}) [TransitiveModel N] {κ : ZFSet.{u}} (hκ : κ ∈ N) :
    MatchAt N ZFSet.omega κ ↔ FiniteMatchIn N κ :=
  forall₂_congr fun _ hα ↦ forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦
    imp_congr_left (isFamily_iff N (trans hκ hα))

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
    rw [matchAt_iff N hκ] at h
    exact ⟨κ, hκ, h⟩
  · rintro ⟨κ, hκ, h⟩
    rw [← matchAt_iff N hκ] at h
    exact ⟨_, hw, rfl, _, powersetIn_mem hw, fun b hb ↦ by rw [mem_powersetIn hw, and_iff_right hb],
      κ, hκ, h⟩

/-- A single closed first-order sentence expresses the principle in every transitive model. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ HypothesisIn N) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun N _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := N)) φ.freeBound φ (Expanded N)
    (hφ N trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem N)).trans (expanded_iff N)

end TopologyByExample.OpenProblems.Resolved.FiniteMatch
