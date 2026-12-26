/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Filter
public import TopologyByExample.Forcing.RestrictedMartin.CoverValues
import TopologyByExample.Forcing.Capture.Frame.Start.Prepared
import TopologyByExample.Forcing.Examples.LaverModel

/-!
# Cardinals after a forcing with the `ℵ₂`-chain condition

Let `Q` be a poset of `M` with the `ℵ₂`-chain condition.

* `omegaCovers_of_noNew_aleph2CC`: if `Q` adds no countable subsets of old sets, then its extensions
  have the same `ω₁` and the same sequences of length `ω` of old elements as `M`, and old covers of
  size `ℵ₁` for the sets of size `ℵ₁`.
* `aleph2In_eq_of_aleph2CC` and `aleph3In_eq_of_aleph2CC`: if `Q` preserves `ω₁`, then it preserves
  `ω₂` and `ω₃`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel

/-- A forcing with the `ℵ₂`-chain condition which adds no countable subsets of old sets satisfies
`OmegaCovers`. -/
theorem omegaCovers_of_noNew_aleph2CC (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    (hno : NoNewReals.NoNew Q) (hcc : HasAleph2CC M.carrier Q)
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    OmegaCovers M.carrier (M.extend Q hH).carrier :=
  have h := CaptureStart.fixed_of_noNew hno hH
  .of_aleph2CC M hcc hH h.aleph1 fun _ hZ _ hf hff ↦
    h.func omega_mem isCountableIn_omega hZ hf hff

variable {M : CTM.{u}} (Q : ForcingPoset M.carrier) (hcc : HasAleph2CC M.carrier Q)
  {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
  (h1 : aleph1In (M.extend Q hH).carrier = aleph1In M.carrier)

include hcc h1

/-- A forcing with the `ℵ₂`-chain condition which preserves `ω₁` also preserves `ω₂`. -/
theorem aleph2In_eq_of_aleph2CC : aleph2In (M.extend Q hH).carrier = aleph2In M.carrier := by
  change cardSuccIn _ (aleph1In _) = _
  rw [h1]
  exact aleph2CC_preserves_cardSuccIn_ge_aleph1 M Q hcc hH aleph1In_mem isCardinalIn_aleph1In
    fun _ h ↦ h

/-- A forcing with the `ℵ₂`-chain condition which preserves `ω₁` also preserves `ω₃`. -/
theorem aleph3In_eq_of_aleph2CC :
    alephNatIn (M.extend Q hH).carrier 3 = alephNatIn M.carrier 3 := by
  change cardSuccIn _ (aleph2In _) = _
  rw [aleph2In_eq_of_aleph2CC Q hcc hH h1]
  exact aleph2CC_preserves_cardSuccIn_ge_aleph1 M Q hcc hH aleph2In_mem isCardinalIn_aleph2In
    (isOrdinal_aleph2In.subset_of_mem aleph1In_mem_aleph2In)

end TopologyByExample.Forcing.CaptureFinal
