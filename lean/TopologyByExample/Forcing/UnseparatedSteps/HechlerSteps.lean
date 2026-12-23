/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UnseparatedSteps.Linked
public import TopologyByExample.Forcing.ProperModels.HechlerPoset
import TopologyByExample.Forcing.HechlerIteration.Step

/-!
# Hechler iterands and steps of towers

In the iterands which add a Hechler real, conditions with the same stem are compatible. So these
iterands have a colouring by natural numbers in which conditions of the same colour are compatible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration Hechler

variable {M : CTM.{u}}

/-- The Hechler iterands have a colouring in which conditions of the same colour are compatible. -/
theorem supplies_hechler_hasLinkedColouring {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) :
    Supplies (hechlerSpec M hκ ho) fun N Q ↦ HasLinkedColouring N.carrier Q :=
  (hechlerBounded M _ _).supplies hκ ho fun N hN ↦ by
    refine hasLinkedColouring_of_stems (fun x hx ↦ ?_) fun r hr x hx y hy hrx hry ↦ ?_
    · obtain ⟨s, hs, φ, -, h⟩ := hechler_reads _ _ hN hx
      exact ⟨s, hs, h.1⟩
    · obtain ⟨s, hs, φ, hφ, h⟩ := hechler_reads _ _ hN hx
      obtain ⟨t, ht, ψ, hψ, h'⟩ := hechler_reads _ _ hN hy
      obtain rfl := HasStem.unique hr hs hrx h.1
      obtain rfl := HasStem.unique hr ht hry h'.1
      obtain ⟨χ, hχ, hu⟩ := exists_upper hφ hψ
      obtain ⟨z, hz, hz'⟩ := exists_hechler _ _ hN hr hχ
      exact ⟨z, hz, (hechler_le _ _ hN hz hx hz' h hr hχ hφ).mpr
        (.of_values fun v hv ↦ (hu v hv).1), (hechler_le _ _ hN hz hy hz' h' hr hχ hψ).mpr
          (.of_values fun v hv ↦ (hu v hv).2)⟩

end TopologyByExample.Forcing.FarQSetRows
