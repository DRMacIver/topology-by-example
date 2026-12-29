/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Hulls
import TopologyByExample.Forcing.Cardinals.Hessenberg

/-!
# Guessing all tests for one countable model

Select a pairing function on the first uncountable ordinal. For any given parameters the
diamond sequence guesses a table listing the elements of a suitable countable elementary
submodel. Since the model contains the pairing function, the code of each triple of
ordinals below its height is still below its height. The tests fixed at that level
therefore give the two trace properties for the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel PPointLimit FarRelationRows

/-- At the height of some model containing the prescribed parameters the table lists
all bit relations of that model. -/
@[expose] def Guesses (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : Prop :=
  ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ V) →
    ∃ θ K, Model V θ K ∧ ZFSet.omega ⊆ Model.height V K ∧ (∀ x ∈ l, x ∈ K) ∧
      ∀ R ∈ K, ∃ i ∈ Model.height V K, ∀ j ∈ Model.height V K, ∀ k ∈ Model.height V K,
        ZFSet.pair i (ZFSet.pair j k) ∈ apply T (Model.height V K) ↔ Bit {∅} R j k

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D T e i j k H J : ZFSet.{u}}

private theorem table (hD : D ∈ V) (he : e ∈ V) :
    ∃ T ∈ V, ∀ a ∈ aleph1In V, ∀ i ∈ a, ∀ j ∈ a, ∀ k ∈ a,
      ZFSet.pair i (ZFSet.pair j k) ∈ apply T a ↔
      apply e (ZFSet.pair i (apply e (ZFSet.pair j k))) ∈ apply D a := by
  let F (a : ZFSet.{u}) := ZFSet.sep (fun u ↦
    apply e (ZFSet.pair (fst u) (apply e (snd u))) ∈ apply D a) (triples a)
  have hm (a) (ha : a ∈ aleph1In V) : F a ∈ V :=
    sep_mem_of_definable (by have := trans aleph1In_mem ha; zfdef)
      (triples_mem (trans aleph1In_mem ha))
  obtain ⟨T, hT, _, _, ht⟩ := mkFuncIn_mem aleph1In_mem hm (by unfold F triples; zfdef)
  refine ⟨T, hT, ?_⟩
  intro a ha i hi j hj k hk
  rw [ht _ ha]
  simp only [F, triples, ZFSet.mem_sep, ZFSet.pair_mem_prod, hi, hj, hk, true_and,
    fst_pair, snd_pair]

private theorem pair_unique
    (h : IsInjection (ZFSet.prod (aleph1In V) (aleph1In V)) (aleph1In V) e)
    {i j k x y z} (hi : i ∈ aleph1In V) (hj : j ∈ aleph1In V) (hk : k ∈ aleph1In V)
    (hx : x ∈ aleph1In V) (hy : y ∈ aleph1In V) (hz : z ∈ aleph1In V)
    (he : apply e (ZFSet.pair i (apply e (ZFSet.pair j k))) =
        apply e (ZFSet.pair x (apply e (ZFSet.pair y z)))) :
    i = x ∧ j = y ∧ k = z := by
  have hjk := ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩
  have hyz := ZFSet.pair_mem_prod.mpr ⟨hy, hz⟩
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (h.apply_inj
    (ZFSet.pair_mem_prod.mpr ⟨hi, apply_mem_codomain h.1 hjk⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hx, apply_mem_codomain h.1 hyz⟩) he)
  exact ⟨h₁, ZFSet.pair_inj.mp (h.apply_inj hjk hyz h₂)⟩

/-- A diamond sequence supplies a table for all later systems. -/
theorem exists_guesses (h : DiamondIn V) : ∃ T ∈ V, Guesses V T := by
  obtain ⟨D, hD, _, _, hd⟩ := h
  have hw := aleph1In_mem (M := V)
  obtain ⟨e, he, hin⟩ := hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In
    omega_subset_aleph1In
  obtain ⟨T, hT, ht⟩ := table hD he
  refine ⟨T, hT, ?_⟩
  intro l hl
  obtain ⟨X, hX, B, hB, hh⟩ := exists_hull_table he hin l hl
  let A := ZFSet.sep (fun z ↦ ∃ i ∈ aleph1In V, ∃ j ∈ aleph1In V, ∃ k ∈ aleph1In V,
    z = apply e (ZFSet.pair i (apply e (ZFSet.pair j k))) ∧
      ∃ R ∈ X, ZFSet.pair i R ∈ B ∧ ZFSet.pair ∅ (ZFSet.pair j k) ∈ R) (aleph1In V)
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) hw
  obtain ⟨θ, K, hm, ha, heK, hK, hi⟩ := hh _
    (hd A ((mem_powersetIn hw).mpr ⟨hA, ZFSet.sep_subset⟩))
  obtain ⟨ha, hda⟩ := ZFSet.mem_sep.mp ha
  refine ⟨θ, K, hm, subset_height hm heK, hK, ?_⟩
  intro R hR
  obtain ⟨hRX, i, hi, hu⟩ := hi _ hR
  refine ⟨i, hi, ?_⟩
  intro j hj k hk
  have ho {x} (h : x ∈ Model.height V K) := (ZFSet.mem_inter.mp h).2
  have h₃ := pair_below hm heK hin hi (pair_below hm heK hin hj hk)
  rw [ht _ ha _ hi _ hj _ hk, hda, ZFSet.mem_inter,
    and_iff_left h₃, bit_singleton]
  constructor
  · intro h
    obtain ⟨_, x, hx, y, hy, z, hz, heq, S, _, hS, hs⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl, rfl⟩ := pair_unique hin (ho hi) (ho hj) (ho hk) hx hy hz heq
    exact (hu S).mp hS ▸ hs
  intro h
  exact ZFSet.mem_sep.mpr ⟨ho h₃, i, ho hi, j, ho hj, k, ho hk, rfl, R, hRX, (hu R).mpr rfl, h⟩

/-- The fixed answers alone provide the initial good models. -/
theorem Guesses.rich (ht : Guesses V T) (h : Instructions V T H J) : Rich V H J := by
  intro l hl
  obtain ⟨θ, K, hm, hs, hk, hh⟩ := ht l hl
  refine ⟨θ, K, hm, hk, ?_⟩
  intro R hR
  obtain ⟨i, hi, he⟩ := hh R hR
  exact tested_of_page (hs ZFSet.omega_zero) hi he (h.fixed _ hm.height_mem hs)

end TopologyByExample.Forcing.SplittingLimit
