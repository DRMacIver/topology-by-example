/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Active
public import TopologyByExample.Forcing.DiagonalQ.Order
public import TopologyByExample.Forcing.DiagonalQ.Translation

/-!
# The changing separation orders are equivariant

A comparison tests every positive promise but only active negative promises.
A simultaneous change of the filter and label preserves both tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel Orbit

local notation "ω" => ZFSet.omega

/-- The comparison written in terms of the table tests on individual rows. -/
@[expose] def Compare (Γ X e c a A F G i j : ZFSet.{u}) : Prop :=
  pos e j ⊆ pos e i ∧ ∀ k ∈ ω, ∀ x ∈ X, ZFSet.pair k x ∈ neg e j →
    Active Γ c a A F G k x → ZFSet.pair k x ∈ neg e i

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Γ X e c a A F G i j π σ g : ZFSet.{u}}

theorem compare_iff : Compare Γ X e c a A F G i j ↔
    pos e j ⊆ pos e i ∧ neg e j ∩ mask Γ c a A F G X ⊆ neg e i := by
  refine and_congr_right fun _ ↦ ⟨fun h z hz ↦ ?_, fun h _ hk _ hx hn ha ↦
    h (ZFSet.mem_inter.mpr ⟨hn, mem_mask.mpr ⟨hk, hx, ha⟩⟩)⟩
  obtain ⟨hn, hm⟩ := ZFSet.mem_inter.mp hz
  obtain ⟨k, hk, x, hx, rfl, ha⟩ := ZFSet.mem_pairSep.mp hm
  exact h k hk x hx hn ha

local notation "W" => aleph1In V
local notation "Δ" => finSubsetsIn V ω

private theorem Shift.reverse (hp : Perm ω Γ π) (hg : g ∈ Γ)
    {E D : ZFSet.{u}} (h : Shift π g X E D) : Shift π g X D E := by
  intro k hk x hx
  have h' := h _ (hp.mem hg hk) x hx
  rw [hp.twice hg hk] at h'
  exact h'.symm

theorem Compare.move (he : Labels V X e) (hr : Rows Δ c π) (ht : Translation W Δ X e π σ)
    {P : ForcingPoset V} {H : Set ZFSet.{u}} (hA : Action P ω A) (hH : IsGeneric P H)
    (hg : g ∈ Δ) (hi : i ∈ W) (hj : j ∈ W)
    (h : Compare Δ X e c a A F (genericSet P H) i j) :
    Compare Δ X e c a A F (genericSet P (Orbit.move P A g H)) (apply (apply σ g) i)
      (apply (apply σ g) j) := by
  obtain ⟨hi₁, hi₂⟩ := ht.moves _ hg _ hi
  obtain ⟨hj₁, hj₂⟩ := ht.moves _ hg _ hj
  constructor
  · intro z hz
    have hdom := ((mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).mp
      (he.parts (ht.perm.mem hg hj)).1).1
    obtain ⟨k, hk, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hdom hz)
    exact (hi₁.reverse hr.perm hg _ hk _ hs).mpr
      (h.1 ((hj₁.reverse hr.perm hg _ hk _ hs).mp hz))
  intro k hk x hx hn hv
  exact (hi₂.reverse hr.perm hg _ hk _ hx).mpr (h.2 _ (hr.perm.mem hg hk) _ hx
    ((hj₂.reverse hr.perm hg _ hk _ hx).mp hn) (hv.back hr hA hH hg))

end TopologyByExample.Forcing.DiagonalQ
