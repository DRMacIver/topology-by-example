/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Ground
public import TopologyByExample.Forcing.LargeMASplitting.Splitting
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.LargeMAModel
import all TopologyByExample.Forcing.HechlerIteration.Ground

/-!
# Families of size `ℵ₂` almost all of whose members split

`ManySplitIn M` says that there is a family of `ℵ₂` sets of natural numbers such that each infinite
set is split by all but at most `ℵ₁` members of the family. So countably many infinite sets are all
split by one member of the family. Such a family gives `𝔰 ≤ ℵ₂`
(`ManySplitIn.splittingNumberLeAleph2In`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel LargeMASplitting

/-- There is a family of `ℵ₂` sets of natural numbers, the sections of `A` at the members of `S`,
such that each infinite set is split by all of them outside a set of size at most `ℵ₁`. -/
def ManySplitIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ S ∈ M, ∃ A ∈ M, ¬ IsSmall M S ∧ HasInjectionIn M S (aleph2In M) ∧
    ∀ x ∈ M, Hechler.Often (· ∈ x) → ∃ T ∈ M, IsSmall M T ∧
      ∀ ξ ∈ S, ξ ∉ T → Hechler.Cuts A ξ (· ∈ x)

/-- A family of `ℵ₂` sets which split each infinite set with at most `ℵ₁` exceptions gives
`𝔰 ≤ ℵ₂`. -/
theorem ManySplitIn.splittingNumberLeAleph2In {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : ManySplitIn N) : SplittingNumberLeAleph2In N := by
  obtain ⟨S', hS', A, hA, hn, hS'2, h⟩ := h
  have split : ∀ x ∈ N, Hechler.Often (· ∈ x) → ∃ ξ ∈ S', Hechler.Cuts A ξ (· ∈ x) := by
    intro x hx hxi
    obtain ⟨T, hT, hTs, hc⟩ := h x hx hxi
    by_contra! hno
    exact hn (hTs.subset hS' hT fun ξ hξ ↦ by_contra fun h ↦ hno ξ hξ (hc ξ hξ h))
  -- the family of the infinite ones
  have hwN : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨E, hE, hEi, hEs, hEe⟩ := Hechler.exists_family hA (hS') hwN
  let 𝒮 := ZFSet.sep (fun x ↦ ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ x, m ∈ j) E
  have h𝒮 : 𝒮 ∈ N := sep_mem_of_definable (by zfdef) hE
  refine ⟨𝒮, h𝒮, fun x hx ↦ ?_, hasInjectionIn_trans h𝒮 hE aleph2In_mem
    (hasInjectionIn_of_subset h𝒮 ZFSet.sep_subset)
    (hasInjectionIn_trans hE (hS') aleph2In_mem hEi hS'2), fun x hx hxi ↦ ?_⟩
  · obtain ⟨hx, hi⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨i, -, rfl⟩ := hEe x hx
    exact ⟨ZFSet.sep_subset, hi⟩
  · obtain ⟨ξ, hξ, h1, h2⟩ := split x (trans (powersetIn_mem hwN) hx) fun m hm ↦ by
      obtain ⟨j, hj, hmj⟩ := hxi.2 m hm
      exact ⟨j, hxi.1 hj, hmj, hj⟩
    have hm {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) :
        j ∈ Hechler.sec A ZFSet.omega ξ ↔ ZFSet.pair ξ j ∈ A :=
      ZFSet.mem_sep.trans (and_iff_right hj)
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hEs ξ hξ, fun m hm' ↦ ?_⟩, ⟨fun j hj ↦ hxi.1
      (ZFSet.mem_inter.mp hj).1, fun m hm' ↦ ?_⟩, fun j hj ↦ hxi.1 (ZFSet.mem_sdiff.mp hj).1,
      fun m hm' ↦ ?_⟩
    · obtain ⟨j, hj, hmj, hjA, -⟩ := h1 m hm'
      exact ⟨j, (hm hj).mpr hjA, hmj⟩
    · obtain ⟨j, hj, hmj, hjA, hjx⟩ := h1 m hm'
      exact ⟨j, ZFSet.mem_inter.mpr ⟨hjx, (hm hj).mpr hjA⟩, hmj⟩
    · obtain ⟨j, hj, hmj, hjA, hjx⟩ := h2 m hm'
      exact ⟨j, ZFSet.mem_sdiff.mpr ⟨hjx, fun h ↦ hjA ((hm hj).mp h)⟩, hmj⟩

end TopologyByExample.Forcing
