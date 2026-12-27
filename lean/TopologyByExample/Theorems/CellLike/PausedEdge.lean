/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BubbleCycle
public import TopologyByExample.Theorems.CellLike.FacePullback

/-!
# A common pause on all labeled edges

Allow the edge parametrization to rest at its initial vertex
for the first half of the interval. A corresponding pause in
the second variable has no effect on a based square class.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open HalfInterval

/-- Delay the second parameter by half the interval. -/
def pause {X : Type*} (u : I → I → X) (s t : I) := u s (late t)

namespace BasedSquare

variable {X : Type*} [TopologicalSpace X] {p : X} {u : I → I → X}

theorem pause_eq (h : BasedSquare p u) : pause u = pasteT (fun _ _ ↦ p) u := by
  funext s t
  unfold pause pasteT
  split
  · rename_i ht
    rw [late_left ht, h.bottom]
  · rfl

theorem paused (h : BasedSquare p u) : BasedSquare p (pause u) :=
  h.pause_eq.symm ▸ (const p).paste_second h

theorem pause_class (h : BasedSquare p u) : squareClass p (pause u) = squareClass p u := by
  rw [h.pause_eq, (const p).add_second h, class_const, zero_add]

end BasedSquare

namespace Weights

variable {P : Type*} {a b : P}

/-- The edge with the agreed initial pause. -/
def delayed (a b : P) (t : I) : Weights P := path a b (late t)

@[fun_prop]
theorem continuous_delayed (a b : P) : Continuous (delayed a b) :=
  (continuous_path _ _).comp continuous_late

@[simp] theorem delayed_zero (a b : P) : delayed a b 0 = vertex a := by simp [delayed]

@[simp] theorem delayed_one (a b : P) : delayed a b 1 = vertex b := by simp [delayed]

theorem delayed_mem [Fintype P] {s : Finset P} (ha : a ∈ s) (hb : b ∈ s) (t : I) :
    delayed a b t ∈ Skel 2 s := path_mem ha hb _

end Weights

end TopologyByExample.CellLike
