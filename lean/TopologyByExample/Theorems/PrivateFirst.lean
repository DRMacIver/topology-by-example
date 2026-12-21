/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateLimits
import TopologyByExample.Theorems.CoherentLimits

/-!
# Coherence of private extensions over first countable spaces

The square of a first countable space is compactly generated. Over a
coherent well-filtered base this gives directed ultrafilter limits, a
property inherited by the private extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.PrivateExtension

/-- The private extension of a coherent, well-filtered, first countable
space is coherent. -/
theorem coherent_of_firstCountable {X : Type*} [TopologicalSpace X] [CoherentSpace X]
    [WellFilteredSpace X] [FirstCountableTopology X] : CoherentSpace (PrivateExtension X) := by
  have h : DirectedUltrafilterLimits X := directedUltrafilterLimits_iff.mpr
    ⟨inferInstance, keimelLawsonSpace_of_compactlyGenerated_sq⟩
  refine coherentSpace_of_directed_limits (directed_limits ?_)
  intro f x y hx hy
  obtain ⟨z, hz, hxz, hyz⟩ := h f x y hx hy
  exact ⟨z, hz, specLE_iff_specializes.mp hxz, specLE_iff_specializes.mp hyz⟩

end TopologyByExample.PrivateExtension
