/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciples
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SequentialModels.DenseFamilies

/-!
# Miller grouping when the tower number is large

If `𝔱 > ℵ₁` in a transitive model, then Miller grouping holds there. Each of the `ℵ₁` given
families contains, for every infinite set `X`, a member which meets `X` in an infinite set. So the
infinite sets which are contained in a member of the family are dense, and `ℵ₁` dense families have
a common almost lower bound.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A family satisfying the interval condition has, for each infinite set, a member which meets it
in an infinite set. -/
private theorem exists_infinite_inter {d X : ZFSet.{u}} (hX : X ∈ M) (hXi : IsInfiniteSubOmega X)
    (hd : ∀ f ∈ omegaFunsIn M, ∃ a ∈ d, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      k ⊆ n ∧ ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ apply f n → i ∈ a) :
    ∃ a ∈ d, IsInfiniteSubOmega (X ∩ a) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨f, hf, hff, hfX⟩ := exists_selector_of_definable (P := fun n i ↦ i ∈ X ∧ n ∈ i) hω hω
    (by zfdef) fun n hn ↦ by
      obtain ⟨i, hi, hni⟩ := hXi.2 n hn
      exact ⟨i, hXi.1 hi, hi, hni⟩
  obtain ⟨a, ha, h⟩ := hd f (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
  refine ⟨a, ha, fun i hi ↦ hXi.1 (ZFSet.mem_inter.mp hi).1, fun k hk ↦ ?_⟩
  obtain ⟨n, hn, hkn, hna⟩ := h k hk
  obtain ⟨hiX, hni⟩ := hfX n hn
  have hiω := hXi.1 hiX
  refine ⟨apply f n, ZFSet.mem_inter.mpr ⟨hiX, hna _ hiω ?_ fun _ h ↦ h⟩, ?_⟩
  · exact (isOrdinal_omega.mem hiω).isTransitive _ hni
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨i, hi⟩ := mem_omega_iff.mp hiω
    rw [hi] at hni ⊢
    exact zfNat_mem_iff.mpr ((zfNat_subset_iff.mp hkn).trans_lt (zfNat_mem_iff.mp hni))

/-- **If `𝔱 > ℵ₁` in a transitive model, then Miller grouping holds there.** -/
theorem millerGroupingIn_of_not_towerNumberEqAleph1In (ht : ¬ TowerNumberEqAleph1In M) :
    MillerGroupingIn M := by
  intro D hD hD1 hDi
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  -- the infinite sets which are contained in a member of the family `d`
  let R (d y : ZFSet.{u}) : Prop := ∃ a ∈ d, y ⊆ a
  obtain ⟨S, hS, hSi, h⟩ := exists_almostSubset_of_dense ht hD hD1
    (pairSep_mem (P := R) (by unfold R; zfdef) hD (powersetIn_mem hω)) fun d hd X hX hXi ↦ by
      obtain ⟨a, ha, hai⟩ :=
        exists_infinite_inter ((mem_powersetIn hω).mp hX).1 hXi (hDi d hd).2
      have hY := inter_mem ((mem_powersetIn hω).mp hX).1 (trans (trans hD hd) ha)
      have hY' := (mem_powersetIn hω).mpr ⟨hY, hai.1⟩
      exact ⟨_, hY', hai, fun _ h ↦ (ZFSet.mem_inter.mp h).1,
        ZFSet.mem_pairSep.mpr
          ⟨_, hd, _, hY', rfl, a, ha, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩⟩
  refine ⟨S, ((mem_powersetIn hω).mp hS).1, hSi, fun d hd ↦ ?_⟩
  obtain ⟨y, -, hy, hSy⟩ := h d hd
  obtain ⟨d', -, y', -, he, a, ha, hya⟩ := ZFSet.mem_pairSep.mp hy
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_injective he
  exact ⟨a, ha, hSy.trans (.of_subset hya) hSi.1⟩

end TopologyByExample.Forcing
