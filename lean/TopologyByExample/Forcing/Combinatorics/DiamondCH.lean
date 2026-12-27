/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Combinatorics.ClubRegular
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# `♢` implies the continuum hypothesis

In a transitive model of `♢` every subset of `ω` is guessed at some countable ordinal, so the
continuum hypothesis holds.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `♢` implies `CH` (every subset of `ω` appears as `D_α` for some `α ∈ ω₁^M`). -/
theorem diamondIn_implies_chIn (hD : DiamondIn M) : CHIn M := by
  obtain ⟨D, hDM, -, -, hD⟩ := hD
  have hO := aleph1In_mem (M := M)
  refine hasInjectionIn_of_selector (powersetIn_mem omega_mem) hO (P := fun A α ↦ apply D α = A)
    (by zfdef) (fun A hA ↦ ?_) fun A _ B _ α _ h h' ↦ h.symm.trans h'
  obtain ⟨hA, hAω⟩ := (mem_powersetIn omega_mem).mp hA
  obtain ⟨hC, hCc⟩ := isClubInAt_above hO isRegularUncountableIn_aleph1In omega_mem_aleph1In
  obtain ⟨α, hα, hαC⟩ := (hD A ((mem_powersetIn hO).mpr
    ⟨hA, fun _ h ↦ omega_subset_aleph1In (hAω h)⟩)).2 _ hC hCc
  obtain ⟨hα, h⟩ := ZFSet.mem_sep.mp hα
  refine ⟨α, hα, h.trans (ZFSet.ext fun x ↦ ?_)⟩
  exact ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦ ZFSet.mem_inter.mpr
    ⟨h, mem_aleph1In_trans hα (hAω h) (ZFSet.mem_sep.mp hαC).2⟩⟩

end TopologyByExample.Forcing
