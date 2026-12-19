/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.Basic

/-!
# Ground-model approximations by ultrafilter limits

Take the ultrafilter limit of a table of bit values, then use the
ultrafilter once more to keep one colour of that limit. Each finite
segment of the retained colour is realized arbitrarily late.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace IsPPointIn

variable {U B : ZFSet.{u}} {Q : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem finite_hits (hu : IsPPointIn M U)
    (h : ∀ i ∈ B, ∃ A ∈ U, ∀ m ∈ A, Q i m)
    (n : ℕ) : ∃ A ∈ U, ∀ m ∈ A, ∀ i ∈ B, i ∈ zfNat n → Q i m := by
  induction n with
  | zero => exact ⟨_, hu.omega_mem, fun _ _ i _ hi ↦ (ZFSet.notMem_empty i hi).elim⟩
  | succ j ih =>
    obtain ⟨A, ha, hm⟩ := ih
    by_cases hb : zfNat j ∈ B
    · obtain ⟨C, hc, hq⟩ := h _ hb
      refine ⟨_, hu.inter ha hc, fun m hmc i hi hij ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hij with rfl | hij
      · exact hq m (ZFSet.mem_inter.mp hmc).2
      exact hm m (ZFSet.mem_inter.mp hmc).1 i hi hij
    refine ⟨A, ha, fun m hma i hi hij ↦ hm m hma i hi ?_⟩
    exact (ZFSet.mem_insert_iff.mp hij).resolve_left (fun he ↦ hb (he ▸ hi))

private theorem arbitrarily_late (hu : IsPPointIn M U)
    (h : ∀ i ∈ B, ∃ A ∈ U, ∀ m ∈ A, Q i m) :
    ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∀ i ∈ B, i ∈ n → Q i m := by
  intro n hn
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨A, ha, hm⟩ := hu.finite_hits h j
  obtain ⟨m, hma, hl⟩ := (hu.infinite ha).2 _ hn
  exact ⟨m, hu.subset ha hma, hl, hm m hma⟩

/-- Arbitrarily late columns of a two-coloured table realize each finite
initial segment of a fixed ultrafilter member in one colour. -/
theorem finite_segments (hu : IsPPointIn M U) (hQ : Definable2 M Q) :
    (∃ B ∈ U, ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∀ i ∈ B, i ∈ n → Q i m) ∨
    (∃ B ∈ U, ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∀ i ∈ B, i ∈ n → ¬ Q i m) := by
  have hw : ZFSet.omega ∈ M := TransitiveModel.omega_mem
  let R (i) := ∃ A ∈ U, ∀ m ∈ ZFSet.omega, m ∈ A ↔ Q i m
  have hr : Definable1 M R := DefinablePred.bex_const trans hu.mem
    (DefinablePred.ball_const trans hw ((DefinablePred.mem TransitiveModel.nonempty 0 1).iff
      (hQ.reindex (fun | 0 => 2 | _ => 0))))
  rcases hu.dichotomy (sep_mem_of_definable hr hw) ZFSet.sep_subset with h | h
  · refine .inl ⟨_, h, hu.arbitrarily_late fun i hi ↦ ?_⟩
    obtain ⟨-, A, ha, ha'⟩ := ZFSet.mem_sep.mp hi
    exact ⟨A, ha, fun m hm ↦ (ha' m (hu.subset ha hm)).mp hm⟩
  refine .inr ⟨_, h, hu.arbitrarily_late fun i hi ↦ ?_⟩
  obtain ⟨hi, hn⟩ := ZFSet.mem_sdiff.mp hi
  have hd : Definable1 M (Q i) := hQ.spec (trans hw hi)
  rcases hu.dichotomy (sep_mem_of_definable hd hw) ZFSet.sep_subset with ha | ha
  · exact (hn (ZFSet.mem_sep.mpr ⟨hi, _, ha, fun _ hm ↦
      ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hm, h⟩⟩⟩)).elim
  exact ⟨_, ha, fun _ hm h ↦ (ZFSet.mem_sdiff.mp hm).2
    (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hm).1, h⟩)⟩

end IsPPointIn

end TopologyByExample.Forcing
