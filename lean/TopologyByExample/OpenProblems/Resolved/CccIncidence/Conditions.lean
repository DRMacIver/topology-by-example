/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Pic

/-!
# Forcings with a test attached to each entry

In the two promise forcings of Eisworth, Nyikos and Shelah, *Gently killing
S-spaces*, we keep a promise together with the positive points present at
its creation. Each entry of a condition imposes a hereditary test on the
whole set of entries. This formulation permits extension by inclusion.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A set of possible entries with a downward closed admission test per entry. -/
structure System (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The possible entries. -/
  base : ZFSet.{u}
  /-- The entries form a set in the model. -/
  mem : base ∈ V
  /-- The test imposed by the first argument on the entire second argument. -/
  test : ZFSet.{u} → ZFSet.{u} → Prop
  /-- The formula used by the model. -/
  formula : Definable2 V test
  /-- Removing entries can only relax a test. -/
  mono : ∀ ⦃x p q⦄, p ∈ V → q ∈ V → p ⊆ q → x ∈ p → test x q → test x p

namespace System

variable (S : System V) {p q r x : ZFSet.{u}}

/-- A condition is a countable set satisfying the tests of all its entries. -/
def conds : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ IsCountableIn V p ∧ ∀ x ∈ p, S.test x p) (powersetIn V S.base)

/-- The exact admission criterion for the poset. -/
theorem mem_conds : p ∈ S.conds ↔
    p ∈ V ∧ p ⊆ S.base ∧ IsCountableIn V p ∧ ∀ x ∈ p, S.test x p := by
  rw [conds, ZFSet.mem_sep, mem_powersetIn S.mem, and_assoc]

/-- The set of conditions belongs to the model. -/
theorem conds_mem : S.conds ∈ V := by
  have hd : Definable1 V (IsCountableIn V) := definable1_isCountableIn
  exact sep_mem_of_definable (by zfdef [hd, S.formula]) (powersetIn_mem S.mem)

/-- Strengthening adds entries. -/
def order : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ∃ p ∈ S.conds, ∃ q ∈ S.conds, a = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod S.conds S.conds)

/-- The order belongs to the model. -/
theorem order_mem : S.order ∈ V := by
  have h := S.conds_mem
  exact sep_mem_of_definable (by zfdef) (prod_mem h h)

/-- The extension test on two sets. -/
theorem pair_mem_order : ZFSet.pair p q ∈ S.order ↔ p ∈ S.conds ∧ q ∈ S.conds ∧ q ⊆ p := by
  constructor
  · intro h
    obtain ⟨-, a, ha, b, hb, he, hs⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, hs⟩
  · rintro ⟨hp, hq, hs⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, p, hp, q, hq, rfl, hs⟩

/-- The empty set has no tests to check. -/
theorem empty_mem_conds : ∅ ∈ S.conds :=
  S.mem_conds.mpr ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty,
    fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim⟩

/-- The forcing by simultaneous admission tests. -/
def poset : ForcingPoset V where
  P := S.conds
  le := S.order
  one := ∅
  P_mem := S.conds_mem
  le_mem := S.order_mem
  one_mem := empty_mem _
  one_mem_P := S.empty_mem_conds
  le_subset := fun _ h ↦ (ZFSet.mem_sep.mp h).1
  le_refl := fun _ h ↦ S.pair_mem_order.mpr ⟨h, h, fun _ hx ↦ hx⟩
  le_trans := by
    intro p q r hp hq
    obtain ⟨h, -, h₁⟩ := S.pair_mem_order.mp hp
    obtain ⟨-, h', h₂⟩ := S.pair_mem_order.mp hq
    exact S.pair_mem_order.mpr ⟨h, h', fun _ hx ↦ h₁ (h₂ hx)⟩
  le_one := fun _ h ↦ S.pair_mem_order.mpr ⟨h, S.empty_mem_conds, ZFSet.empty_subset _⟩

/-- The order is reverse inclusion on conditions. -/
theorem le_iff : S.poset.Le p q ↔ p ∈ S.poset.P ∧ q ∈ S.poset.P ∧ q ⊆ p :=
  S.pair_mem_order

/-- Subsets in the model are weaker conditions. -/
theorem le_subset (hp : p ∈ S.poset.P) (hq : q ∈ V) (hs : q ⊆ p) : S.poset.Le p q := by
  obtain ⟨hv, hb, hc, ht⟩ := S.mem_conds.mp hp
  exact S.le_iff.mpr ⟨hp, S.mem_conds.mpr ⟨hq, fun _ hx ↦ hb (hs hx),
    isCountableIn_of_subset hq hv hs hc, fun _ hx ↦ S.mono hq hv hs hx (ht _ (hs hx))⟩, hs⟩

end System

end TopologyByExample.Forcing.ENS
