/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Coding

/-!
# Gaps in almost contained rows

A sufficiently late cut for the larger row is also a cut for the smaller one. This applies
both to cuts at every sufficiently late point and to arbitrary late cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel Filter

variable {mode : GapDemand} {B C i j g : ZFSet.{u}}

/-- Gaps pass to an almost contained row, even with a different index. -/
theorem GapDemand.gaps.mono (h : mode.gaps B i g)
    (hle : ∀ᶠ k : ℕ in atTop, ZFSet.pair j (zfNat k) ∈ C → ZFSet.pair i (zfNat k) ∈ B) :
    mode.gaps C j g := by
  obtain ⟨a, ha⟩ := eventually_atTop.mp hle
  have row {x y} (hx : a ≤ x) (hy : y ∈ ZFSet.omega) (hyC : ZFSet.pair j y ∈ C)
      (hxy : zfNat x ∈ y) : ZFSet.pair i y ∈ B := by
    obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
    exact ha y (hx.trans (zfNat_mem_iff.mp hxy).le) hyC
  cases mode with
  | rapid =>
    refine ev_iff.mpr ?_
    filter_upwards [ev_iff.mp h, eventually_ge_atTop a] with x hx hax hxC y hy hyC hxy
    exact hx (ha x hax hxC) y hy (row hax hy hyC hxy) hxy
  | unbounded =>
    intro m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨x, hx, hmx, h⟩ := h _ (zfNat_mem_omega (max m a))
    obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨hmx, hax⟩ := max_le_iff.mp (zfNat_subset_iff.mp hmx)
    exact ⟨_, zfNat_mem_omega x, zfNat_subset_iff.mpr hmx, fun y hy hyC hxy ↦
      h y hy (row hax hy hyC hxy) hxy⟩

/-- A tower can always be represented by two subsets of the product of its index set with `ω`. -/
theorem IsTower.trim {V : Set ZFSet.{u}} {I A : ZFSet.{u}} (ho : I.IsOrdinal)
    (h : IsTower V I B A mode) :
    IsTower V I (B ∩ ZFSet.prod I ZFSet.omega) (A ∩ ZFSet.prod I ZFSet.omega) mode := by
  have mem {i} (hi : i ∈ I) (k : ℕ) {R : ZFSet.{u}} :
      ZFSet.pair i (zfNat k) ∈ R ∩ ZFSet.prod I ZFSet.omega ↔ ZFSet.pair i (zfNat k) ∈ R :=
    ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega k⟩))
  refine ⟨fun i hi j hj ↦ ev_iff.mpr ?_, fun i hi ↦ ev_iff.mpr ?_,
    fun i hi j hj ↦ ev_iff.mpr ?_, fun i hi m hm ↦ ?_, fun g hg hf ↦ ?_⟩
  · simpa only [mem hi, mem (ho.isTransitive _ hi hj)] using ev_iff.mp (h.1 i hi j hj)
  · simpa only [mem hi] using ev_iff.mp (h.2.1 i hi)
  · simpa only [mem hi, mem (ho.isTransitive _ hi hj)] using ev_iff.mp (h.2.2.1 i hi j hj)
  · obtain ⟨k, hk, hmk, hkA⟩ := h.2.2.2.1 i hi m hm
    exact ⟨k, hk, hmk, ZFSet.mem_inter.mpr ⟨hkA, ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩⟩⟩
  · obtain ⟨i, hi, hgap⟩ := h.2.2.2.2 g hg hf
    exact ⟨i, hi, hgap.mono (.of_forall fun _ hk ↦ (ZFSet.mem_inter.mp hk).1)⟩

end TopologyByExample.Forcing.BoundedQSet
