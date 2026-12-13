/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms

/-!
# TBE-OP-5053: a compact $T_0$ space with open homeomorphism orbits is $T_1$

We disprove `FrontierMined.HomeomorphismGroupsRowMUA3x040OpenOrbitsAndNotT1AndCompact`: there is
no compact $T_0$ space with open homeomorphism orbits that fails to be $T_1$. If all orbits are
open, each orbit is also closed (its complement is a union of orbits), so it contains a closed
point, as every nonempty closed subset of a compact $T_0$ space does. Homeomorphisms map closed
points to closed points, so every point of the orbit is closed.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5053

open Set TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5053 fails: every compact $T_0$ space with open homeomorphism orbits is $T_1$. -/
theorem disproved :
    ¬FrontierMined.HomeomorphismGroupsRowMUA3x040OpenOrbitsAndNotT1AndCompact := by
  rintro ⟨X, _, _, ho, _, h1⟩
  refine h1 ⟨fun y ↦ ?_⟩
  set O : Set X := {z | ∃ h : X ≃ₜ X, h y = z} with hO
  have hOc : IsClosed O := by
    refine isOpen_compl_iff.1 (isOpen_iff_forall_mem_open.2 fun z hz ↦ ?_)
    refine ⟨{w | ∃ h : X ≃ₜ X, h z = w}, ?_, ho.out z, ⟨Homeomorph.refl X, rfl⟩⟩
    rintro w ⟨k, rfl⟩ ⟨h, hh⟩
    exact hz ⟨h.trans k.symm, by simp [hh]⟩
  obtain ⟨x₀, ⟨h, rfl⟩, hx₀⟩ := hOc.exists_closed_singleton ⟨y, Homeomorph.refl X, rfl⟩
  have := h.symm.isClosedMap _ hx₀
  simpa [image_singleton] using this

end TopologyByExample.OpenProblems.Solutions.TbeOp5053
