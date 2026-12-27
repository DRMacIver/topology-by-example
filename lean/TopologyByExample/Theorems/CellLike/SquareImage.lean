/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SquareGroup

/-!
# Square pastings with prescribed images

Pasting and reversal preserve the property of mapping into
a fixed subset. These operations commute with postcomposition,
so their effect on the second homotopy group can be computed
after a collapse in the target.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

variable {X Z : Type*} {S : Set X} {u v : I → I → X}

/-- All values of a square lie in S. -/
def SquareIn (S : Set X) (u : I → I → X) : Prop := ∀ s t, u s t ∈ S

/-- Postcompose a square with an arbitrary function. -/
def postSquare (Q : X → Z) (u : I → I → X) (s t : I) : Z := Q (u s t)

theorem postSquare_first (Q : X → Z) (u v : I → I → X) :
    postSquare Q (pasteS u v) = pasteS (postSquare Q u) (postSquare Q v) := by
  funext s t
  unfold postSquare pasteS
  split <;> rfl

theorem postSquare_second (Q : X → Z) (u v : I → I → X) :
    postSquare Q (pasteT u v) = pasteT (postSquare Q u) (postSquare Q v) := by
  funext s t
  unfold postSquare pasteT
  split <;> rfl

namespace SquareIn

theorem first (hu : SquareIn S u) (hv : SquareIn S v) : SquareIn S (pasteS u v) := by
  intro s t
  unfold pasteS
  split
  · exact hu _ _
  · exact hv _ _

theorem second (hu : SquareIn S u) (hv : SquareIn S v) : SquareIn S (pasteT u v) := by
  intro s t
  unfold pasteT
  split
  · exact hu _ _
  · exact hv _ _

theorem reverse (hu : SquareIn S u) : SquareIn S (fun s t ↦ u (σ s) t) := fun _ _ ↦ hu _ _

variable [TopologicalSpace X] [TopologicalSpace Z]

theorem post_cont (hu : SquareIn S u) (hc : SquareCont u) {Q : X → Z} (hQ : ContinuousOn Q S) :
    SquareCont (postSquare Q u) :=
  hQ.comp_continuous hc fun _ ↦ hu _ _

theorem post {a : X} (hu : SquareIn S u) (hb : BasedSquare a u)
    {Q : X → Z} (hQ : ContinuousOn Q S) {p : Z} (hp : Q a = p) :
    BasedSquare p (postSquare Q u) :=
  ⟨hu.post_cont hb.cont hQ, fun t ↦ (congrArg Q (hb.left t)).trans hp,
    fun t ↦ (congrArg Q (hb.right t)).trans hp, fun s ↦ (congrArg Q (hb.bottom s)).trans hp,
    fun s ↦ (congrArg Q (hb.top s)).trans hp⟩

end SquareIn

end TopologyByExample.CellLike
