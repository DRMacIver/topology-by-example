/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Parts
public import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Meeting countably many indexed requirements inside a model

Construct a chain starting at any prescribed condition, using an injection
of the index set into the natural numbers. We use this both on the finite
bit patterns of a row and on the forcing of countable matrices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {D p : ZFSet.{u}}

/-- A decreasing sequence starting at a prescribed condition, meeting all
the dense requirements of a definable countable family. -/
theorem meet (P : ForcingPoset V) (hp : p ∈ P.P)
    (hd : D ∈ V) (hc : IsCountableIn V D)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 V R)
    (dense : ∀ d ∈ D, ∀ a ∈ P.P, ∃ b, P.Le b a ∧ R d b) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega P.P f ∧ apply f ∅ = p ∧
      (∀ i j : ℕ, i ≤ j → P.Le (apply f (zfNat j)) (apply f (zfNat i))) ∧
      ∀ d ∈ D, ∃ q ∈ ran f, R d q := by
  obtain ⟨e, he, hi⟩ := hc
  obtain ⟨f, hf, hf₀, hs⟩ := exists_omega_chain_of_step P.P_mem hp
    (Step := fun n a b ↦ P.Le b a ∧ ∀ d ∈ D, ZFSet.pair d n ∈ e → R d b)
    (by zfdef [definable_le P, hr]) fun n hn a ha ↦ by
      by_cases h : ∃ d ∈ D, ZFSet.pair d n ∈ e
      · obtain ⟨d, hD, hdn⟩ := h
        obtain ⟨b, hab, hb⟩ := dense d hD a ha
        exact ⟨b, hab.mem_left, hab, fun t ht htn ↦ hi.2 d hD t ht n hn hdn htn ▸ hb⟩
      exact ⟨a, ha, P.le_refl _ ha, fun d hD hdn ↦ (h ⟨d, hD, hdn⟩).elim⟩
  obtain ⟨hm, hfn⟩ := (mem_funsIn omega_mem P.P_mem).mp hf
  refine ⟨_, hm, hfn, hf₀, fun i j h ↦ ?_, fun d hD ↦ ?_⟩
  · induction j, h using Nat.le_induction with
    | base => exact P.le_refl _ (apply_mem_codomain hfn (zfNat_mem_omega i))
    | succ j _ ih => exact (hs j).1.trans ih
  obtain ⟨n, hn, -⟩ := hi.1.2 d hD
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hi.1.1 hn)).2
  exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hfn (zfNat_mem_omega (i + 1))⟩,
    (hs i).2 _ hD hn⟩

theorem ran_omega {P f : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega P f) :
    p ∈ ran f ↔ ∃ i : ℕ, apply f (zfNat i) = p := by
  refine ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨x, hx⟩ := mem_ran.mp h
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hf.1 hx)).1
    exact ⟨i, apply_eq_of_mem (isFunction_of_isFunc hf) hx⟩
  rintro ⟨i, rfl⟩
  exact mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hf (zfNat_mem_omega i)⟩

theorem pattern_countable {Y : ZFSet.{u}} (hy : Y ∈ V) (hp : p ∈ patterns V Y) :
    IsCountableIn V p := by
  obtain ⟨hm, -, hf, hc⟩ := (mem_patterns hy).mp hp
  exact isCountableIn_of_isFiniteIn hm (isFiniteIn_of_isFunction_dom_finite hm hf hc)

end TopologyByExample.Forcing.FinalRows
