/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Main
public import HSFormal.Prop92

@[expose] public section

/-!
Remaining hypotheses of the Hilbert–Smith theorem: the published inputs `NSSIsLie`, `CompactNonLieContainsPadic`,
`UniformNewman`, the lower L-theory interface `𝕃`, and `PinchSignature` (§11, Lemma 11.2).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal

open LTheory

theorem padicExclusion_of_pinchSignature (𝕃 : LowerLTheory) (F : FlagChoice) (hNew : UniformNewman)
    (hpinch : PinchSignature (fibreSignatureOf 𝕃 F) manifoldGerm) : PadicExclusion :=
  padicExclusion_of_remaining 𝕃 F hNew Prop92.classConstruction'_manifoldGerm hpinch

theorem hilbertSmith_of_pinchSignature (𝕃 : LowerLTheory) (F : FlagChoice) (hNSS : NSSIsLie)
    (hLee : CompactNonLieContainsPadic) (hNew : UniformNewman)
    (hpinch : PinchSignature (fibreSignatureOf 𝕃 F) manifoldGerm) :
    HilbertSmith ∧ HilbertSmithWithBoundary ∧ PadicExclusionWithBoundary :=
  hilbertSmith_of_remaining 𝕃 F hNSS hLee hNew Prop92.classConstruction'_manifoldGerm hpinch

end HSFormal
