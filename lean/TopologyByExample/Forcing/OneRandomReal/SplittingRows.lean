/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.DefinableInjection
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.ProperPreservation.Decided

/-!
# Turning definable rows into a splitting family

Take the infinite fibres of a relation between countable ordinals
and natural numbers. It suffices to find, for each infinite subset
of the naturals, one row on which both answers recur on this set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperPreservation

/-- Definable rows giving both answers arbitrarily late on each infinite
set of natural numbers witness the small splitting number. -/
theorem splitting_of_rows {V : Set ZFSet.{u}} [TransitiveModel V]
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (h : ∀ A ∈ V, IsInfiniteSubOmega A → ∃ l ∈ aleph1In V,
      (∀ N : ℕ, ∃ n ≥ N, zfNat n ∈ A ∧ R l (zfNat n)) ∧
      (∀ N : ℕ, ∃ n ≥ N, zfNat n ∈ A ∧ ¬ R l (zfNat n))) :
    SplittingNumberEqAleph1In V := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hi := definable1_infiniteSubOmega (M := V)
  let B (Y l : ZFSet.{u}) := ∀ n ∈ ZFSet.omega.{u}, n ∈ Y ↔ R l n
  have hB : Definable2 V B := by unfold B; zfdef [hR]
  let S := ZFSet.sep (fun Y ↦ IsInfiniteSubOmega Y ∧ ∃ l ∈ aleph1In V, B Y l)
    (powersetIn V ZFSet.omega)
  have hS : S ∈ V := sep_mem_of_definable (by zfdef [hi, hB]) (powersetIn_mem hω)
  refine ⟨S, hS, fun _ h ↦ (ZFSet.mem_sep.mp h).2.1, ?_, fun A hA hi ↦ ?_⟩
  · refine hasInjectionIn_of_selector hS h1 hB (fun _ h ↦ (ZFSet.mem_sep.mp h).2.2)
      fun Y hY Z hZ l _ hy hz ↦ ?_
    have hy' := (ZFSet.mem_sep.mp hY).2.1.1
    have hz' := (ZFSet.mem_sep.mp hZ).2.1.1
    exact ZFSet.ext fun n ↦ ⟨fun h ↦ (hz n (hy' h)).mpr ((hy n (hy' h)).mp h),
      fun h ↦ (hy n (hz' h)).mpr ((hz n (hz' h)).mp h)⟩
  · obtain ⟨l, hl, hy, hn⟩ := h A ((mem_powersetIn hω).mp hA).1 hi
    have hlV := trans h1 hl
    let Y := ZFSet.sep (R l) ZFSet.omega
    have hY : Y ∈ V := sep_mem_of_definable (by zfdef [hR]) hω
    have ha : IsInfiniteSubOmega (A ∩ Y) := by
      refine ⟨fun _ h ↦ hi.1 (ZFSet.mem_inter.mp h).1, fun N hN ↦ ?_⟩
      obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
      obtain ⟨n, hn, ha, hr⟩ := hy (N + 1)
      exact ⟨_, ZFSet.mem_inter.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hi.1 ha, hr⟩⟩, zfNat_mem_iff.mpr hn⟩
    have hy' : IsInfiniteSubOmega Y := by
      refine ⟨ZFSet.sep_subset, fun N hN ↦ ?_⟩
      obtain ⟨n, hn, h⟩ := ha.2 N hN
      exact ⟨n, (ZFSet.mem_inter.mp hn).2, h⟩
    refine ⟨Y, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hω).mpr ⟨hY, ZFSet.sep_subset⟩,
      hy', l, hl, fun n h ↦ ZFSet.mem_sep.trans (and_iff_right h)⟩, ha,
      fun _ h ↦ hi.1 (ZFSet.mem_sdiff.mp h).1, fun N hN ↦ ?_⟩
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨n, hn, ha, hr⟩ := hn (N + 1)
    exact ⟨_, ZFSet.mem_sdiff.mpr ⟨ha, fun h ↦ hr (ZFSet.mem_sep.mp h).2⟩, zfNat_mem_iff.mpr hn⟩

end TopologyByExample.Forcing
