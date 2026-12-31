/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DenseChains.Recursion
public import TopologyByExample.Forcing.Poset.Generic
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Dense families indexed by conditions and reals

Let `E` record the decisions about membership in the families of a generic extension.
The task at a pair `(p,i)` is to pick a set which some extension of `p` forces into
family `i`, or one below which no extension can force a hit. Every such task is dense
in the ground model. In particular the construction works without any assumption on
other interpretations of the name.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DenseChain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
  {E R : ZFSet.{u}}

/-- A possible hit, or a set below which a hit is impossible. -/
@[expose] def Task (R E p i B : ZFSet.{u}) : Prop :=
  (∃ q ∈ P.P, P.Le q p ∧ ZFSet.pair q (ZFSet.pair i B) ∈ E) ∨
    ∀ A ∈ R, IsInfiniteSubOmega A → A ⊆ B →
      ∀ q ∈ P.P, P.Le q p → ZFSet.pair q (ZFSet.pair i A) ∉ E

private theorem exists_tasks (hR : R ∈ M) (hE : E ∈ M) :
    ∃ D ∈ M, ∀ p ∈ P.P, ∀ i ∈ R, ∀ B ∈ R,
      ZFSet.pair (ZFSet.pair p i) B ∈ D ↔ Task P R E p i B := by
  let S (z : ZFSet.{u}) := ∃ p ∈ P.P, ∃ i ∈ R, ∃ B ∈ R,
    z = ZFSet.pair (ZFSet.pair p i) B ∧ Task P R E p i B
  have hS : Definable1 M S := by
    have hP := P.P_mem
    have hle := definable_le P
    have hi := definable1_infiniteSubOmega (M := M)
    unfold S Task
    zfdef [hle, hi]
  refine ⟨_, sep_mem_of_definable hS (prod_mem (prod_mem P.P_mem hR) hR),
    fun p hp i hi B hB ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, q, -, j, -, A, -, h, ha⟩
    obtain ⟨he, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ha
  exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hi⟩, hB⟩,
    p, hp, i, hi, B, hB, rfl, h⟩

/-- A single ground chain solves all tasks for an order of size at most the continuum. -/
theorem chain_for_tasks (ht : TowerNumberEqContinuumIn M) (hc : ContinuumEqAleph2In M)
    (hp : HasInjectionIn M P.P (aleph2In M)) (hE : E ∈ M) :
    ∃ C ∈ M, Chain C ∧ ∀ p ∈ P.P, ∀ i ∈ powersetIn M ZFSet.omega,
      ∃ B ∈ C, Task P (powersetIn M ZFSet.omega) E p i B := by
  have hR := powersetIn_mem (M := M) omega_mem
  obtain ⟨D, hD, hd⟩ := exists_tasks P hR hE
  have hs := hasInjectionIn_prod_of_bounds aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) P.P_mem hR hp hc.2
  have hw : ZFSet.omega ∈ powersetIn M ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨omega_mem, subset_rfl⟩
  obtain ⟨C, hC, hch, hh⟩ := exists_chain ht hc (prod_mem P.P_mem hR)
    ⟨_, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hw⟩⟩ hs hD (by
      intro j hj A hA ha
      obtain ⟨p, hp, i, hi, rfl⟩ := ZFSet.mem_prod.mp hj
      by_cases h : ∃ B ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega B ∧
          B ⊆ A ∧ ∃ q ∈ P.P, P.Le q p ∧ ZFSet.pair q (ZFSet.pair i B) ∈ E
      · obtain ⟨B, hB, hb, hba, hq⟩ := h
        exact ⟨B, hB, hb, hba, (hd p hp i hi B hB).mpr (.inl hq)⟩
      exact ⟨A, hA, ha, subset_rfl, (hd p hp i hi A hA).mpr (.inr fun B hB hb hba q hq hqp he ↦
        h ⟨B, hB, hb, hba, q, hq, hqp, he⟩)⟩)
  refine ⟨C, hC, hch, fun p hpp i hi ↦ ?_⟩
  obtain ⟨B, hB, h⟩ := hh _ (ZFSet.pair_mem_prod.mpr ⟨hpp, hi⟩)
  exact ⟨B, hB, (hd p hpp i hi B ((mem_powersetIn omega_mem).mpr
    ⟨trans hC hB, (hch.1 B hB).1⟩)).mp h⟩

end TopologyByExample.Forcing.DenseChain
