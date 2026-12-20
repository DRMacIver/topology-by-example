/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Fault
import TopologyByExample.Forcing.Internal.Selector

/-!
# Reading finite families and thresholds from arbitrary relations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U V B l m : ZFSet.{u}}

/-- The first l sections of U on the natural numbers are represented in B. -/
def Rows (U l B : ZFSet.{u}) : Prop :=
  ∀ a ∈ l, ∃ y ∈ B, ∀ j ∈ ZFSet.omega, (ZFSet.pair a j ∈ U ↔ j ∈ y)

/-- One threshold from each nonempty section of V. There is no constraint
on the value of the function at an empty section. -/
def Thresholds (V m : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega, ZFSet.pair k b ∈ m →
    ZFSet.pair k b ∈ V ∨ ∀ c ∈ ZFSet.omega, ZFSet.pair k c ∉ V

/-- Collect rows by induction, allowing repeated rows. -/
theorem exists_rows (hu : U ∈ N) (hl : l ∈ ZFSet.omega) :
    ∃ B ∈ powersetIn N (powersetIn N ZFSet.omega), IsFiniteIn N B ∧ Rows U l B := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hp := powersetIn_mem hw
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hl
  clear hl
  induction n with
  | zero =>
    exact ⟨∅, (mem_powersetIn hp).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩,
      isFiniteIn_empty, fun a h ↦ (ZFSet.notMem_empty a h).elim⟩
  | succ n ih =>
    obtain ⟨B, hB, hf, hr⟩ := ih
    obtain ⟨hb, hs⟩ := (mem_powersetIn hp).mp hB
    let y := ZFSet.sep (fun j ↦ ZFSet.pair (zfNat n) j ∈ U) ZFSet.omega
    have hd : Definable1 N (fun j ↦ ZFSet.pair (zfNat n) j ∈ U) :=
      ((Delta0Pred.pair_mem_const trans nonempty hu 0 1).spec
        (trans hw (zfNat_mem_omega n))).toDefinable
    have hy : y ∈ N := sep_mem_of_definable hd hw
    have hyp := (mem_powersetIn hw).mpr ⟨hy, ZFSet.sep_subset⟩
    refine ⟨insert y B, (mem_powersetIn hp).mpr ⟨insert_mem hy hb, ?_⟩,
      isFiniteIn_insert hy hb hf, fun a ha ↦ ?_⟩
    · intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | h
      · exact hyp
      exact hs h
    rcases ZFSet.mem_insert_iff.mp ha with rfl | h
    · exact ⟨y, ZFSet.mem_insert _ _, fun j hj ↦
        ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hj, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2⟩⟩
    obtain ⟨x, hx, he⟩ := hr _ h
    exact ⟨x, ZFSet.mem_insert_of_mem _ hx, he⟩

/-- A threshold function can be selected inside the model. -/
theorem exists_thresholds (hv : V ∈ N) : ∃ m ∈ omegaFunsIn N, Thresholds V m := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  let P (k b) := ZFSet.pair k b ∈ V ∨ ∀ c ∈ ZFSet.omega, ZFSet.pair k c ∉ V
  have hp : Definable2 N P :=
    ((Delta0Pred.pair_mem_const trans nonempty hv 0 1).or (Delta0Pred.ball_const trans hw
      (Delta0Pred.pair_mem_const trans nonempty hv 1 0).not)).toDefinable
  have hex : ∀ k ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, P k b := by
    intro k _
    by_cases h : ∃ b ∈ ZFSet.omega, ZFSet.pair k b ∈ V
    · obtain ⟨b, hb, he⟩ := h
      exact ⟨b, hb, .inl he⟩
    exact ⟨_, ZFSet.omega_zero, .inr fun b hb he ↦ h ⟨b, hb, he⟩⟩
  obtain ⟨m, hm, hf, hh⟩ := exists_selector_of_definable hw hw hp hex
  refine ⟨m, mem_omegaFunsIn.mpr ⟨hm, hf⟩, fun k hk b _ h ↦ ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf) h]
  exact hh k hk

end TopologyByExample.Forcing.MillerApprox
