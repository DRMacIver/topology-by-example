/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.In
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# Reflecting detecting bounds

The tests and witnesses are relations on the natural numbers. At a
suitable intermediate stage each sequence of tests there has a witness
in the same model, working for the family in the entire final extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open StageReflect ProperIteration Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {H : ZFSet.{u}}

private theorem def_detects (hh : H ∈ V) : Definable2 V (Detects H) := by
  unfold Detects
  zfdef

/-- A stage at which tests from that stage have bounds working throughout
the final family. -/
theorem reflect_bounded (hAll : AllPic S) (hCH : CHIn M.carrier) (hG : IsGeneric (full S) G)
    (hh : H ∈ (finalModel hG).carrier) (hs : ∀ x ∈ H, x ⊆ ZFSet.omega)
    {D : ZFSet.{u}} (hD : D ∈ powersetIn (finalModel hG).carrier
      (ZFSet.prod ZFSet.omega ZFSet.omega)) (hb : Bounded (finalModel hG).carrier H) :
    ∃ α, ∃ ha : α ∈ aleph2In M.carrier,
      D ∈ (stage hG ha).carrier ∧ Bounded (stage hG ha).carrier H := by
  let W := (finalModel hG).carrier
  let Z := ZFSet.prod ZFSet.omega.{u} ZFSet.omega
  have hz : Z ∈ M.carrier := prod_mem omega_mem omega_mem
  have hc : IsCountableIn M.carrier Z := hasInjectionIn_omega_prod_omega
  obtain ⟨hd, hdz⟩ := (mem_powersetIn (ground_subset hG hz)).mp hD
  let R (A α : ZFSet.{u}) := Appears S G Z D α ∧
    ∃ f ∈ omegaFunsIn W, Detects H A f ∧ Appears S G Z f α
  have hΩ : omegaFunsIn W ∈ W := omegaFunsIn_mem
  have hr : Definable2 W R := by
    unfold R
    zfdef [def_detects hh, appears_def hG hz]
  have ht (A) (hA : A ∈ powersetIn W Z) : ∃ β ∈ aleph2In M.carrier, R A β := by
    obtain ⟨f, hf, hd⟩ := hb A ((mem_powersetIn (ground_subset hG hz)).mp hA).1
    obtain ⟨hf', hff⟩ := mem_omegaFunsIn.mp hf
    obtain ⟨β, hβ, hp⟩ := appears hG hAll hCH hz hc hf' hff.1
    obtain ⟨γ, hγ, hq⟩ := appears hG hAll hCH hz hc
      ((mem_powersetIn (ground_subset hG hz)).mp hD).1 hdz
    rcases (isOrdinal_aleph2In.mem hβ).subset_total (isOrdinal_aleph2In.mem hγ) with h | h
    · exact ⟨γ, hγ, hq, f, hf, hd, hp.mono h⟩
    exact ⟨β, hβ, hq.mono h, f, hf, hd, hp⟩
  obtain ⟨α, ha, -, hu⟩ := reflect hG hAll hCH hz hc hr ht (by
    rintro A - β γ hle ⟨hp, f, hf, hd, hβ⟩
    exact ⟨hp.mono hle, f, hf, hd, hβ.mono hle⟩)
  have hz' := ground_stage hG ha hz
  have hda := (hu _ ((mem_powersetIn hz').mpr ⟨empty_mem _, ZFSet.empty_subset _⟩)).1
  refine ⟨α, ha, (appears_iff hG ha hz hdz).mp hda, fun A hA ↦ ?_⟩
  obtain ⟨-, f, hf, ⟨h0, ht⟩, hp⟩ := hu (A ∩ Z)
    ((mem_powersetIn hz').mpr ⟨inter_mem hA hz', fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩)
  have hff := (mem_omegaFunsIn.mp hf).2
  refine ⟨f, mem_omegaFunsIn.mpr ⟨(appears_iff hG ha hz hff.1).mp hp, hff⟩,
    fun i hi he ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨x, hx, hsub⟩ := h0 i hi he
    exact ⟨x, hx, fun j hj ↦ (ZFSet.mem_inter.mp (hsub j hj)).1⟩
  obtain ⟨N, hN, he⟩ := ht x hx
  refine ⟨N, hN, fun i hi hni ↦ (he i hi hni).imp_right ?_⟩
  rintro ⟨j, hj, hjx, hn⟩
  exact ⟨j, hj, hjx, fun hu ↦ hn (ZFSet.mem_inter.mpr
    ⟨hu, ZFSet.pair_mem_prod.mpr ⟨hi, hs x hx hjx⟩⟩)⟩

end LaverMasks

end TopologyByExample.Forcing
