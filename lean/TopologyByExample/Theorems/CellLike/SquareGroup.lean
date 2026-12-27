/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SquarePaste

/-!
# Pasting and the additive class

Identify each of the two pastings with the corresponding
coordinate product on the second homotopy group. Reflection
of a parameter gives the negative class.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace BasedSquare

variable {X : Type*} [TopologicalSpace X] {p : X} {u v : I → I → X}
  (hu : BasedSquare p u) (hv : BasedSquare p v)

theorem loop_first :
    (hu.paste_first hv).loop = GenLoop.transAt false hu.loop hv.loop := by
  apply GenLoop.ext
  intro x
  rw [GenLoop.transAt, GenLoop.coe_copy]
  change pasteS u v (x false) (x true) = _
  rfl

theorem loop_second :
    (hu.paste_second hv).loop = GenLoop.transAt true hu.loop hv.loop := by
  apply GenLoop.ext
  intro x
  rw [GenLoop.transAt, GenLoop.coe_copy]
  change pasteT u v (x false) (x true) = _
  rfl

theorem loop_reverse : hu.reverse_first.loop = GenLoop.symmAt false hu.loop := by
  apply GenLoop.ext
  intro x
  rw [GenLoop.symmAt, GenLoop.coe_copy]
  rfl

include hu hv in
theorem add_first :
    squareClass p (pasteS u v) = squareClass p u + squareClass p v := by
  rw [add_comm, (hu.paste_first hv).class_eq, hu.loop_first hv, hu.class_eq, hv.class_eq,
    ← HomotopyGroup.mul_spec]
  rfl

include hu hv in
theorem add_second :
    squareClass p (pasteT u v) = squareClass p u + squareClass p v := by
  rw [add_comm, (hu.paste_second hv).class_eq, hu.loop_second hv, hu.class_eq, hv.class_eq,
    ← HomotopyGroup.mul_spec]
  rfl

include hu in
theorem neg_first : squareClass p (fun s t ↦ u (σ s) t) = -squareClass p u := by
  rw [hu.reverse_first.class_eq, loop_reverse, hu.class_eq, ← HomotopyGroup.inv_spec]
  rfl

end BasedSquare

end TopologyByExample.CellLike
