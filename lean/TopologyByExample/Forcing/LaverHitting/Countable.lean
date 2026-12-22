/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.SmallHitting
import TopologyByExample.Forcing.PPoint.Chain

/-!
# Countable systems of tests for ω-hitting families

Assign each test a separate row by a countability witness, padding all
unused rows with ω.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A single member of an ω-hitting family meets every infinite subset
of ω in any given countable set belonging to the model. -/
theorem OmegaHittingIn.countable {M : Set ZFSet.{u}} [TransitiveModel M]
    {F N : ZFSet.{u}} (h : OmegaHittingIn M F) (hn : N ∈ M) (hc : IsCountableIn M N) :
    ∃ B ∈ F, ∀ X ∈ N, IsInfiniteSubOmega X → ∃ i ∈ X, i ∈ B := by
  obtain ⟨e, he, hi⟩ := hc
  let R (n i : ZFSet.{u}) := ∀ X ∈ N, ZFSet.pair X n ∈ e → IsInfiniteSubOmega X → i ∈ X
  have hd : Definable2 M R :=
    DefinablePred.ball_const trans hn
      ((Delta0Pred.pair_mem_const trans nonempty he 0 1).toDefinable.imp
        (definable1_infiniteSubOmega.imp (Delta0Pred.mem nonempty 2 0).toDefinable))
  let D := ZFSet.pairSep R ZFSet.omega ZFSet.omega
  have hab (n i) (hn : n ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega) :
      ZFSet.pair n i ∈ D ↔ R n i := by
    unfold D
    rw [ZFSet.mem_pairSep]
    refine ⟨?_, fun hr ↦ ⟨n, hn, i, hi, rfl, hr⟩⟩
    rintro ⟨x, _, y, _, heq, hr⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hr
  have hf := isFunction_of_isFunc hi.1
  have ha : ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D := by
    intro n hn m hm
    by_cases hx : ∃ X ∈ N, ZFSet.pair X n ∈ e ∧ IsInfiniteSubOmega X
    · obtain ⟨X, hX, heX, hiX⟩ := hx
      obtain ⟨i, hi', hm'⟩ := hiX.2 m hm
      refine ⟨i, hiX.1 hi', hm', (hab n i hn (hiX.1 hi')).mpr ?_⟩
      intro Y hY heY _
      have hxy := hi.apply_inj hX hY
        ((apply_eq_of_mem hf heX).trans (apply_eq_of_mem hf heY).symm)
      exact hxy ▸ hi'
    exact ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert m m,
      (hab n _ hn (ZFSet.omega_succ hm)).mpr fun X hX heX hiX ↦
        (hx ⟨X, hX, heX, hiX⟩).elim⟩
  obtain ⟨B, hb, hb'⟩ := h D (pairSep_mem hd omega_mem omega_mem) ha
  refine ⟨B, hb, fun X hx hin ↦ ?_⟩
  have hn' := apply_mem_codomain hi.1 hx
  obtain ⟨i, hi', _, hiD, hib⟩ := hb' _ hn' ∅ ZFSet.omega_zero
  exact ⟨i, (hab _ i hn' hi').mp hiD X hx
    (pair_apply_mem hf ((dom_eq_of_isFunc hi.1).symm ▸ hx)) hin, hib⟩

end TopologyByExample.Forcing
