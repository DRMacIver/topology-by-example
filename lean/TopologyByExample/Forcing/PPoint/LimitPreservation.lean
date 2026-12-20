/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitGenerate
public import TopologyByExample.Forcing.PPoint.Proper
import TopologyByExample.Forcing.PPoint.LimitCompare
import TopologyByExample.Forcing.PPoint.LimitParameters

/-!
# Preserving a P-point at a countable support limit

This is the limit step of Blass and Shelah, Theorem 4.1 (1987).
An approximation to a homogeneous set at every earlier stage gives
a condition at the limit deciding all the requested bits. The
assumption at earlier stages is just ultrafilter generation. Properness
provides the P-point property needed in intermediate extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit


variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

/-- The homogeneous decision on a member of the filter, expressed by
density of single-bit decisions below one condition. -/
theorem OneColour.dense_bit (h : OneColour S hβ D U k p)
    (hp : CSIterAllProper M S) (hu : IsPPointIn M.carrier U) (he : Earlier S hβ U)
    (hl : ∀ j ∈ β, insert j j ∈ β) :
    ∃ q, (P S hβ).Le q p ∧ ∃ B ∈ U, ∀ i ∈ B, ∀ v, (P S hβ).Le v q →
      ∃ w, (P S hβ).Le w v ∧ ZFSet.pair w i ∈ D := by
  obtain ⟨B, θ, N, w, H⟩ := h.setup hp hu he hl
  obtain ⟨r, q, F, L⟩ := H.fusion
  obtain ⟨z, hzr, hzp, -⟩ := L.decide 0 ((P S hβ).le_refl _ L.mem)
  refine ⟨z, hzp, B, H.diagonal.mem, fun i hi v hv ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hu.subset H.diagonal.mem hi)
  obtain ⟨y, hyv, -, hh⟩ := L.decide (m + 1) (hv.trans hzr)
  exact ⟨y, hyv, hh _ hi (zfNat_mem_iff.mpr (Nat.lt_succ_self m))⟩

end TopologyByExample.Forcing.PPointLimit

namespace TopologyByExample.Forcing

/-- A countable support limit of proper forcing preserves generation
of the ground P-point if every shorter initial segment does. -/
theorem csIter_pPoint_limit {M : CTM.{u}} {κ : ZFSet.{u}} (S : CSIterSpec M κ)
    (hp : CSIterAllProper M S) {U β : ZFSet.{u}} (hu : IsPPointIn M.carrier U)
    (hβ : β ∈ insert κ κ) (hne : β ≠ ∅) (hl : ∀ k ∈ β, insert k k ∈ β)
    (he : PPointLimit.Earlier S hβ U) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S hβ) G) :
    PPointLimit.Generates (M.extend _ hG).carrier U := by
  refine PPointLimit.generates_of_decisions hu ?_ hG
  intro D E h r hr
  obtain ⟨k, p, hpr, h | h⟩ := h.one_colour he hu hne hr
  · obtain ⟨q, hqp, B, hB, hh⟩ := h.dense_bit hp hu he hl
    exact ⟨q, hqp.trans hpr, B, hB, .inl hh⟩
  obtain ⟨q, hqp, B, hB, hh⟩ := h.dense_bit hp hu he hl
  exact ⟨q, hqp.trans hpr, B, hB, .inr hh⟩

/-- The generated ultrafilter at the limit is itself a P-point. -/
theorem IsPPointIn.csIter_limit {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
    {U β : ZFSet.{u}} (hu : IsPPointIn M.carrier U) (hp : CSIterAllProper M S)
    (hβ : β ∈ insert κ κ) (hne : β ≠ ∅) (hl : ∀ k ∈ β, insert k k ∈ β)
    (he : PPointLimit.Earlier S hβ U) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S hβ) G) :
    IsPPointIn (M.extend _ hG).carrier (generatedPPoint (M.extend _ hG).carrier U) :=
  hu.extend (csIter_isProper_of_shelahIH S hβ (csIter_shelah_extension S hp hβ)) hG
    (csIter_pPoint_limit S hp hu hβ hne hl he hG)

end TopologyByExample.Forcing
