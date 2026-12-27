/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Lift.Step
public import TopologyByExample.Forcing.Capture.Mixed.Masters.NoNew
public import TopologyByExample.Forcing.Capture.Mixed.Preserve.Product
public import TopologyByExample.Forcing.Capture.Mixed.Targets.Order
public import TopologyByExample.Forcing.Capture.Mixed.Transition.Quiet

/-!
# The recipe for marking all compatible trees

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages CaptureLift

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q : ForcingPoset M.carrier} {R : ForcedPosetData M P} {G J H : Set ZFSet.{u}}
  {A B C D E F I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {t₀ : Presented R i}

open CaptureMarks

/-- Take all trees passing the product test and form the simultaneous marking order. -/
def markAll : Recipe.{u} := ⟨rPoints, rOrder, rOne⟩

/-- The recipe specifies exactly the simultaneous marking order. -/
theorem markAll_spec (P : ForcingPoset V) : Describes markAll (marking P) P.P P.le P.one :=
  ⟨fun _ hx ↦ rPoints_iff P hx, fun _ hx ↦ rOrder_iff P hx, fun _ _ ↦ rOne_iff P⟩

/-- The recipe has a value even before the preservation hypotheses are known. -/
theorem markAll_total : Total markAll.{u} := fun _ Q ↦ ⟨_, markAll_spec Q⟩

/-- The interpreted successor forcing in the first extension. -/
theorem eval_marking (hr : Uses markAll Q R) (ho : P.one = ∅) (hg : IsGeneric P G) :
    R.eval hg = marking (later Q (W := (M.extend P hg).carrier)
      (subset_genericExtension _ hg.one_mem)) := by
  have he := hr.eval _ hg
  have ht : ∅ ∈ G := ho ▸ hg.one_mem
  rw [val_check ht, val_check ht, val_check ht] at he
  exact he.unique (markAll_spec _)

/-- If the first step preserves ccc of the patterns and adds no countable
sets, all hypotheses of the marking argument hold after that step. -/
theorem marking_data (hr : Uses markAll Q R) (ho : P.one = ∅) (hp : Quiet P)
    (hq : Quiet Q) (hc : Keeps P Q) : Marking R := by
  intro G hg
  exact ⟨_, _, sound (hc _ hg), quiet_horizontal hp hq hc hg, eval_marking hr ho hg⟩

/-- An entire successor is quiet before the next horizontal step. -/
theorem marking_quiet (t : Presented R i) (hn : Normal P) (hp : Quiet P)
    (hr : Marking R) : Quiet t.poset := by
  apply step_quiet t hn hp
  intro G hg
  obtain ⟨B, A, h, hf, he⟩ := hr _ hg
  rw [he]
  exact h.quiet hf

/-- The pattern order stays ccc through an entire successor. -/
theorem marking_step (t : Presented R i) (hn : Normal P) (hr : Uses markAll Q R)
    (ho : P.one = ∅) (hp : Quiet P) (hq : Quiet Q) (hc : Keeps P Q) :
    Keeps t.poset Q := by
  apply step_keeps t hn
  intro G hg
  rw [eval_marking hr ho hg]
  exact marking_keeps (sound (hc G hg)) (quiet_horizontal hp hq hc hg)

end TopologyByExample.Forcing.CaptureMixed
