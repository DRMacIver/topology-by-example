/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Increments

/-!
# Consistent labellings by well-founded recursion

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Cover

variable {X ι G : Type} [TopologicalSpace X] [LinearOrder ι] [Group G]
    (C : Cover X ι) (d : ι → Bool → G)

/-- The initial label is constantly one. In later charts prescribe
only the values at the two anchors. -/
def Fits : WithBot ι → (X → G) → Prop
  | ⊥, k => ∀ x, k x = 1
  | (i : ι), k => ∀ b, k (C.anchor i b) = d i b

/-- The extension step, with a default labelling for incoherent input. -/
theorem step (i : WithBot ι) (k : Iio i → X → G) :
    ∃ f : X → G, Coherent (C.earlier i) k → C.Fits d i f ∧
      ∀ j : Iio i, Match (C.U i) (C.U j.val) f (k j) := by
  by_cases h : Coherent (C.earlier i) k
  · induction i using WithBot.recBotCoe with
    | bot =>
      refine ⟨fun _ ↦ 1, fun _ ↦ ⟨fun _ ↦ rfl, fun j ↦ ?_⟩⟩
      exact (not_lt_bot (show j.val < (⊥ : WithBot ι) from j.property)).elim
    | coe i =>
      obtain ⟨f, hf⟩ := C.extend_chart i k h (d i)
      exact ⟨f, fun _ ↦ hf⟩
  exact ⟨fun _ ↦ 1, fun hc ↦ (h hc).elim⟩

variable [WellFoundedLT ι]

/-- Apply the one-chart extension at every stage. -/
def labels : WithBot ι → X → G :=
  wellFounded_lt.fix fun i k ↦ (C.step d i fun j ↦ k j.val j.property).choose

private theorem labels_spec (i : WithBot ι) :
    C.Fits d i (C.labels d i) ∧
      ∀ j : WithBot ι, j < i → Match (C.U i) (C.U j) (C.labels d i) (C.labels d j) := by
  induction i using (wellFounded_lt (α := WithBot ι)).induction with
  | h i ih =>
    let k (j : Iio i) := C.labels d j.val
    have hc : Coherent (C.earlier i) k :=
      coherent_of_lt fun j l hl ↦ (ih _ j.property).2 _ hl
    have he : C.labels d i = (C.step d i k).choose := by
      rw [labels, WellFounded.fix_eq]
      rfl
    rw [he]
    obtain ⟨h, hm⟩ := (C.step d i k).choose_spec hc
    exact ⟨h, fun j hj ↦ hm ⟨j, hj⟩⟩

/-- The labels have consistent increments on all overlaps. -/
theorem coherent_labels : Coherent C.U (C.labels d) :=
  coherent_of_lt fun i ↦ (C.labels_spec d i).2

/-- No increments occur in the initial chart. -/
theorem labels_root (x : X) : C.labels d ⊥ x = 1 :=
  (C.labels_spec d ⊥).1 x

/-- Prescribed labels at the anchors. -/
theorem labels_anchor (i : ι) (b : Bool) : C.labels d i (C.anchor i b) = d i b :=
  (C.labels_spec d i).1 b

end Cover

end TopologyByExample.ChartLoops
