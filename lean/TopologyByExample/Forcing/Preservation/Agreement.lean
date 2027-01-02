/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.ShortSequences
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Agreement below a sequence cutoff

A single comparison keeps track of the cutoff and of agreement on
countable sequences. A bound is always an injection *in the lower model*.
The codomain of a function on a bounded domain may be any old set.
Neither model needs Choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- An extension with no new sequences of ground objects shorter than
the cutoff. Include ω among the permitted lengths. -/
structure Agreement (M N : Set ZFSet.{u}) where
  /-- Strict upper bound on the lengths of the preserved sequences. -/
  cutoff : ZFSet.{u}
  short : ShortSequences M N cutoff
  omega : ZFSet.omega ∈ cutoff

namespace Agreement

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  {X Y A f : ZFSet.{u}} (e : Agreement M N)

/-- The domain injects into a permitted length inside the lower model. -/
def Bounded (X : ZFSet.{u}) : Prop :=
  X ∈ M ∧ ∃ δ ∈ e.cutoff, HasInjectionIn M X δ

include e

omit [TransitiveZF M] [TransitiveZF N] in
theorem subset : M ⊆ N := e.short.subset

omit [TransitiveZF N] in
theorem naturals : e.Bounded ZFSet.omega :=
  ⟨omega_mem, _, e.omega, hasInjectionIn_refl omega_mem⟩

theorem aleph1 : aleph1In N = aleph1In M := e.short.aleph1 e.omega

theorem countable (hx : X ∈ M) : IsCountableIn N X ↔ IsCountableIn M X :=
  e.short.injection_iff hx e.omega

theorem finite (hx : X ∈ M) : IsFiniteIn N X ↔ IsFiniteIn M X :=
  ⟨fun h ↦ isFiniteIn_of_finite hx h.finite,
    fun h ↦ isFiniteIn_of_finite (e.subset hx) h.finite⟩

theorem finsets (hx : X ∈ M) : finSubsetsIn N X = finSubsetsIn M X :=
  finSubsetsIn_eq_of_subset e.subset hx

theorem reals :
    powersetIn N ZFSet.omega = powersetIn M ZFSet.omega :=
  e.short.powersetIn_eq e.omega omega_mem (hasInjectionIn_refl omega_mem)

namespace Bounded

variable {e} (h : e.Bounded X)
include h

omit [TransitiveZF M] [TransitiveZF N] in
theorem mem : X ∈ M := h.1

omit [TransitiveZF N] in
theorem of_injection (hy : Y ∈ M) (hi : HasInjectionIn M Y X) : e.Bounded Y := by
  obtain ⟨hm, δ, hd, hf⟩ := h
  exact ⟨hy, δ, hd, hasInjectionIn_trans hy hm (trans e.short.bound hd) hi hf⟩

omit [TransitiveZF N] in
theorem of_subset (hy : Y ∈ M) (hs : Y ⊆ X) : e.Bounded Y :=
  h.of_injection hy (hasInjectionIn_of_subset hy hs)

omit [TransitiveZF N] in
theorem part (ha : A ∈ powersetIn M X) : e.Bounded A :=
  h.of_subset (trans (powersetIn_mem h.mem) ha) ((mem_powersetIn h.mem).mp ha).2

theorem powerset : powersetIn N X = powersetIn M X := by
  obtain ⟨hm, δ, hd, hi⟩ := h
  exact e.short.powersetIn_eq hd hm hi

theorem graph (hy : Y ∈ M) (hf : f ∈ N) (hu : ZFSet.IsFunc X Y f) : f ∈ M := by
  obtain ⟨hm, δ, hd, hi⟩ := h
  exact e.short.function hd hm hi hy hf hu

theorem functions (hy : Y ∈ M) : funsIn N X Y = funsIn M X Y := by
  ext f
  rw [mem_funsIn (e.subset h.mem) (e.subset hy), mem_funsIn h.mem hy]
  exact ⟨fun ⟨hf, hu⟩ ↦ ⟨h.graph hy hf hu, hu⟩, fun ⟨hf, hu⟩ ↦ ⟨e.subset hf, hu⟩⟩

theorem injection (hy : Y ∈ M) : HasInjectionIn N X Y ↔ HasInjectionIn M X Y := by
  refine ⟨?_, fun h ↦ h.mono e.subset⟩
  rintro ⟨f, hf, hi⟩
  exact ⟨f, h.graph hy hf hi.1, hi⟩

/-- A ground set which embeds in a bounded set upstairs was already bounded below. -/
theorem of_injection_up (hy : Y ∈ M) (hi : HasInjectionIn N Y X) : e.Bounded Y := by
  obtain ⟨hx, δ, hd, hf⟩ := h
  have hm := trans e.short.bound hd
  exact ⟨hy, δ, hd, (e.short.injection_iff hy hd).mp
    (hasInjectionIn_trans (e.subset hy) (e.subset hx) (e.subset hm) hi (hf.mono e.subset))⟩

/-- A bound on the target suffices as well as a bound on the source. -/
theorem injection_into (hy : Y ∈ M) : HasInjectionIn N Y X ↔ HasInjectionIn M Y X :=
  ⟨fun hi ↦ ((h.of_injection_up hy hi).injection h.mem).mp hi, fun hi ↦ hi.mono e.subset⟩

/-- Hartogs numbers agree on bounded sets, with no cardinal arithmetic assumptions. -/
theorem successor : cardSuccIn N X = cardSuccIn M X :=
  (eq_cardSuccIn_of_char (e.subset h.mem) (isOrdinal_cardSuccIn h.mem)
    (fun hi ↦ not_hasInjectionIn_cardSuccIn h.mem
      ((h.injection_into (cardSuccIn_mem h.mem)).mp hi))
    fun _ ha ↦ (hasInjectionIn_of_mem_cardSuccIn h.mem ha).mono e.subset).symm

end Bounded

/-- Keeping maps on the ground ω₁ suffices to keep ω₂. -/
theorem aleph2 (h : e.Bounded (aleph1In M)) : aleph2In N = aleph2In M := by
  rw [aleph2In, e.aleph1, h.successor, aleph2In]

end Agreement

end TopologyByExample.Forcing
