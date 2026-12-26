/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Rows
public import TopologyByExample.Forcing.CohenSymmetry.Thinning

/-!
# Thinning countable arrays

Two-dimensional tables and four-dimensional tables of bits are subsets
of countable products. Under CH a single such table occurs ω₂ often in
a family of size ω₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B J : ZFSet.{u}}

/-- Thin to a constant binary relation on two countable sets. -/
theorem Large.same_two (h : Large M J) (hCH : CHIn M)
    (ha : A ∈ M) (hc : IsCountableIn M A) (hb : B ∈ M) (hd : IsCountableIn M B)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable3 M R) :
    ∃ K ⊆ J, Large M K ∧ ∀ i ∈ K, ∀ j ∈ K, ∀ a ∈ A, ∀ b ∈ B, R i a b ↔ R j a b := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  let C (i z : ZFSet.{u}) := ∃ a ∈ A, ∃ b ∈ B, z = ZFSet.pair a b ∧ R i a b
  have defn : Definable2 M C :=
    DefinablePred.bex_const ht ha (DefinablePred.bex_const ht hb
      ((Delta0Pred.isPair ht hn 1 0 3).toDefinable.and
        (hr.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))
  obtain ⟨K, hk, hl, he⟩ := h.same_set hCH (prod_mem ha hb) (isCountableIn_prod ha hb hc hd) defn
  refine ⟨K, hk, hl, fun i hi j hj a ha b hb ↦ ?_⟩
  have eq (i : ZFSet.{u}) : C i (ZFSet.pair a b) ↔ R i a b := by
    constructor
    · rintro ⟨_, _, _, _, hp, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact h
    exact fun h ↦ ⟨a, ha, b, hb, rfl, h⟩
  exact (eq i).symm.trans ((he _ hi _ hj _ (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)).trans (eq j))

/-- Thin to a constant four-place relation on the natural numbers. -/
theorem Large.same_four (h : Large M J) (hCH : CHIn M)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : DefinablePred M (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4))) :
    ∃ K ⊆ J, Large M K ∧ ∀ i ∈ K, ∀ j ∈ K, ∀ a ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega,
      ∀ c ∈ ZFSet.omega, ∀ d ∈ ZFSet.omega, R i a b c d ↔ R j a b c d := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  let C (i x y : ZFSet.{u}) := ∃ a ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega,
    ∃ c ∈ ZFSet.omega, ∃ d ∈ ZFSet.omega, x = ZFSet.pair a b ∧
      y = ZFSet.pair c d ∧ R i a b c d
  have defn : Definable3 M C :=
    DefinablePred.bex_const ht hw (DefinablePred.bex_const ht hw
      (DefinablePred.bex_const ht hw (DefinablePred.bex_const ht hw
        ((Delta0Pred.isPair ht hn 3 2 5).toDefinable.and
          ((Delta0Pred.isPair ht hn 1 0 6).toDefinable.and
            (hr.reindex (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)))))))
  have hp := prod_mem hw hw
  have hc : IsCountableIn M (ZFSet.prod ZFSet.omega ZFSet.omega) := hasInjectionIn_omega_prod_omega
  obtain ⟨K, hk, hl, he⟩ := h.same_two hCH hp hc hp hc defn
  refine ⟨K, hk, hl, fun i hi j hj a ha b hb c hc d hd ↦ ?_⟩
  have eq (i : ZFSet.{u}) :
      C i (ZFSet.pair a b) (ZFSet.pair c d) ↔ R i a b c d := by
    constructor
    · rintro ⟨_, _, _, _, _, _, _, _, hx, hy, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
      exact h
    exact fun h ↦ ⟨a, ha, b, hb, c, hc, d, hd, rfl, rfl, h⟩
  exact (eq i).symm.trans ((he _ hi _ hj _ (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)
    _ (ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩)).trans (eq j))

end TopologyByExample.Forcing.CohenSymmetry
