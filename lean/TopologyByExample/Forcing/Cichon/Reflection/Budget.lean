/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.FiniteCharts
public import TopologyByExample.Forcing.Model.Elements

/-!
# Expressing a dyadic measure bound in the language of sets

A set W of binary words of length m defines a clopen of measure at most
two to the power minus n exactly when W times the power set of n injects
into the power set of m. In a transitive model these finite cardinal
comparisons agree with ordinary arithmetic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet PartitionForcing

namespace Expresses

open PureDelta0 in
theorem prod (i j k : ℕ) :
    Expresses.{u} (fun _ ρ => ρ k = ZFSet.prod (ρ i) (ρ j)) := by
  have hp : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ k, ∃ a ∈ ρ i, ∃ b ∈ ρ j, z = pair a b) ∧
        ∀ a ∈ ρ i, ∀ b ∈ ρ j, pair a b ∈ ρ k) :=
    (PureDelta0.ball k (PureDelta0.bex (i + 1) (PureDelta0.bex (j + 2) (isPair 1 0 2)))).and
      (PureDelta0.ball i (PureDelta0.ball (j + 1) (pair_mem 1 0 (k + 2))))
  refine of_delta (hp.of_iff fun ρ => ⟨?_, ?_⟩)
  · rintro ⟨ha, hb⟩
    refine ZFSet.ext fun z => ⟨fun hz => mem_prod.mpr (ha z hz), fun hz => ?_⟩
    obtain ⟨a, ha, b, hb', rfl⟩ := mem_prod.mp hz
    exact hb a ha b hb'
  · intro h
    rw [h]
    exact ⟨fun _ hz => mem_prod.mp hz, fun _ ha _ hb => pair_mem_prod.mpr ⟨ha, hb⟩⟩

end Expresses

/-- An internal power set, described without a model type class. -/
def powerSet (N : Set ZFSet.{u}) (a b : ZFSet.{u}) : Prop :=
  ∀ z ∈ N, z ∈ b ↔ z ⊆ a

/-- The dyadic measure bound expressed by a comparison of finite sets. -/
def budget (N : Set ZFSet.{u}) (n m W : ZFSet.{u}) : Prop :=
  ∃ p ∈ N, ∃ q ∈ N, ∃ t ∈ N,
    powerSet N n p ∧ powerSet N m q ∧ t = prod W p ∧ HasInjectionIn N t q

theorem powerSet_syntax (a b : ℕ) :
    Expresses.{u} (fun N ρ => powerSet N (ρ a) (ρ b)) :=
  ((Expresses.of_delta (PureDelta0.mem 0 (b + 1))).iff
    (Expresses.of_delta (PureDelta0.subset 0 (a + 1)))).forall_set

theorem budget_syntax (n m W : ℕ) :
    Expresses.{u} (fun N ρ => budget N (ρ n) (ρ m) (ρ W)) :=
  ((powerSet_syntax (n + 3) 2).and ((powerSet_syntax (m + 3) 1).and
    ((Expresses.prod (W + 3) 2 0).and (Expresses.of_pure
      (PureFormula.hasInjectionIn 0 1))))).exists_set.exists_set.exists_set

variable {N : Set ZFSet.{u}} [TransitiveModel N]

open TransitiveModel in
theorem powerSet_iff {a b : ZFSet.{u}} (ha : a ∈ N) (hb : b ∈ N) :
    powerSet N a b ↔ b = powersetIn N a := by
  constructor
  · intro h
    refine ZFSet.ext fun z => ?_
    rw [mem_powersetIn ha]
    exact ⟨fun hz => ⟨trans hb hz, (h z (trans hb hz)).mp hz⟩,
      fun hz => (h z hz.1).mpr hz.2⟩
  · rintro rfl z hz
    rw [mem_powersetIn ha, and_iff_right hz]

open TransitiveModel in
theorem budget_iff {W : ZFSet.{u}} (hW : W ∈ N) (n m : ℕ) :
    budget N (zfNat n) (zfNat m) W ↔ size W * 2 ^ n ≤ 2 ^ m := by
  have hn := powersetIn_mem (zfNat_mem (M := N) n)
  have hm := powersetIn_mem (zfNat_mem (M := N) m)
  have ht := TransitiveModel.prod_mem hW hn
  have hi := hasInjectionIn_iff_size ht hm (by
    rw [size_powersetIn]
    exact_mod_cast ENat.natCast_ne_top (2 ^ m))
  rw [size_prod, size_powersetIn, size_powersetIn] at hi
  constructor
  · rintro ⟨p, hp, q, hq, t, _, ha, hb, rfl, hc⟩
    rw [(powerSet_iff (zfNat_mem _) hp).mp ha, (powerSet_iff (zfNat_mem _) hq).mp hb] at hc
    exact hi.mp hc
  · intro h
    exact ⟨_, hn, _, hm, _, ht, (powerSet_iff (zfNat_mem _) hn).mpr rfl,
      (powerSet_iff (zfNat_mem _) hm).mpr rfl, rfl, hi.mpr h⟩

end TopologyByExample.Forcing.Reflection
