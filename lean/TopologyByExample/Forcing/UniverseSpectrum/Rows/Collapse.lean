/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Pattern
import TopologyByExample.Forcing.PowerCollapse.Realised

/-!
# A uniform operation on the power coordinate

If the continuum is `ℵ₂` and the power of `ℵ₁` is larger, force the latter down to
`ℵ₂`. This changes exactly one of the thirteen values. The proof uses the preservation
theorems for extensions without new `ω₁`-sequences and works for every generic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- Lower the power of `ℵ₁`, retaining the witnessing forcing. -/
theorem Holds.collapse {v : UniverseProfile} {W : CTM.{u}} (h : v.Holds W.carrier)
    (hv : v.largePower = true) (hc : ContinuumEqAleph2In W.carrier) :
    Next {v with largePower := false} W := by
  exact CTM.Next.of_change W (powerCollapsePoset W.carrier)
    (fun h' ↦ Bool.false_ne_true (h'.largePower.mpr (h.largePower.mp hv)))
    fun _ hG ↦ h.powerCollapse hv hc hG

/-- Each raised construction supplies both choices of the power of `ℵ₁`. -/
theorem Pattern.Raised.both {x : Pattern} {sh : Bool} (h : x.Raised.{u} sh) (power : Bool) :
    UniformlyPresented.{u} (x.ordinary power sh) := by
  cases power
  · apply CTM.Builds.step h
    rintro N ⟨hc, hv⟩
    exact hv.collapse rfl hc
  · exact CTM.Builds.mono h fun _ hN ↦ hN.2

end TopologyByExample.Forcing.UniverseProfile
