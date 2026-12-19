/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VectorQuotient
public import TopologyByExample.Theorems.TinyBundle049

/-!
# Quasi-sobriety and the Kolmogorov quotient

Closed irreducible sets and their generic points correspond across the quotient.
This reduces finite-dimensional R₀ spaces to the T₁ case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Quasi-sobriety passes both ways across the Kolmogorov quotient. -/
theorem KolmogorovQuotient.quasiSober_iff :
    QuasiSober (SeparationQuotient X) ↔ QuasiSober X := by
  constructor
  · intro h
    refine ⟨fun {S} hi hc ↦ ?_⟩
    obtain ⟨z, hz⟩ := h.sober (hi.image mk continuous_mk.continuousOn) (isClosedMap_mk _ hc)
    obtain ⟨x, -, rfl⟩ := hz.mem
    refine ⟨x, isGenericPoint_def.mpr ?_⟩
    rw [isInducing_mk.closure_eq_preimage_closure_image, image_singleton, hz.def,
      preimage_image_mk_closed hc]
  intro h
  refine ⟨fun {S} hi hc ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.sober (hi.image KolmogorovQuotient.mkSection
    KolmogorovQuotient.continuous_mkSection.continuousOn).closure isClosed_closure
  refine ⟨mk x, isGenericPoint_def.mpr ?_⟩
  rw [← image_singleton, ← image_mk_closure, hx.def, image_mk_closure, image_image]
  simpa only [KolmogorovQuotient.mk_mkSection, image_id'] using hc.closure_eq

/-- A finite-dimensional R₀ space is quasi-sober. -/
theorem quasiSober_of_r0_finiteDimensional [hr : R0Space X] [hd : FiniteDimensionalSpace X] :
    QuasiSober X := by
  have := SeparationQuotient.t1Space_iff.mpr hr
  have := KolmogorovQuotient.finiteDimensional_iff.mpr hd
  exact KolmogorovQuotient.quasiSober_iff.mp soberSpace_of_t1_finiteDimensional.toQuasiSober

end TopologyByExample
