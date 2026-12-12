/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Newman.Transfer
public import HSFormal.Newman.Main

@[expose] public section

/-!
# Newman's theorem for prime-order periodic homeomorphisms

`HSFormal.NewmanPrimeOrder` (the published input of `HSFormal.WeakInputs`), proved: the mod-`p`
transfer `degreeEqZeroOfFree` (N7) combined with Claims 1, 2′ and the main argument (N8, N9).
See `blueprint/newman.md`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Newman

theorem newmanPrimeOrder : NewmanPrimeOrder :=
  newmanPrimeOrder_of_degreeEqZeroOfFree degreeEqZeroOfFree

end HSFormal.Newman
