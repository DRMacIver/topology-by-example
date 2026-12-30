/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Transport
public import TopologyByExample.Theorems.ChartLoops.Extension
public import TopologyByExample.Theorems.SparseTwin029
public import Mathlib.GroupTheory.FreeGroup.Basic
import all TopologyByExample.Theorems.PathDevelopmentRoutes
import Mathlib.Tactic.Group

/-!
# Generators represented by paths across successive charts

Cross each new chart from the right-hand anchor to the left-hand
anchor. Close the path through the initial chart. Its transport is
the free generator assigned to the new chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Cover

open FreeCharts

variable {X ι : Type} [TopologicalSpace X] [LinearOrder ι] (C : Cover X ι)

include C in
/-- Use the simply connected open charts as neighbourhoods. -/
theorem semilocal : CWComplexes.SemilocallySimple X := by
  intro x
  obtain ⟨i, hi⟩ := C.covers x
  exact ⟨C.U i, C.isOpen i, hi, C.parallel i⟩

/-- Label paths with their true classes, after connecting both endpoints
to the basepoint. Normalise the chart labels on the left anchors. -/
theorem actual (r : X) :
    ∃ (w : Transport X (FundamentalGroup X r)) (g : WithBot ι → X → FundamentalGroup X r),
      C.Expresses g w ∧ (∀ p : Path r r, w.run p = FundamentalGroup.fromPath (.mk p)) ∧
      g ⊥ r = 1 ∧ ∀ i : ι, g i (C.anchor i false) = g ⊥ (C.anchor i false) := by
  obtain ⟨_, _, v, -, -, -, ht, hl, -, hh⟩ := routes r C.semilocal
  choose a ha using fun i ↦ endpoint_labels (C.U i) (C.parallel i) v ht hh
  let c : WithBot ι → FundamentalGroup X r
    | ⊥ => (a ⊥ r)⁻¹
    | (i : ι) => (a ⊥ r)⁻¹ * a ⊥ (C.anchor i false) * (a i (C.anchor i false))⁻¹
  refine ⟨⟨v, ht, hh⟩, fun i z ↦ c i * a i z, ?_, hl, ?_, ?_⟩
  · intro i x y p h
    rw [mul_inv_rev, mul_assoc, inv_mul_cancel_left]
    exact ha i p h
  · exact inv_mul_cancel _
  · intro i
    exact inv_mul_cancel_right _ _

/-- Incoming anchor value and outgoing anchor value for the free labels. -/
def letters (i : ι) : Bool → FreeGroup ι
  | false => 1
  | true => FreeGroup.of i

variable [WellFoundedLT ι]

/-- Every generator is represented by a bridge through one chart. -/
theorem generator {v : Transport X (FreeGroup ι)}
    (h : C.Expresses (C.labels letters) v) {r : X} (hr : r ∈ C.U ⊥) (i : ι) :
    ∃ p : Path r r, v.run p = FreeGroup.of i := by
  obtain ⟨p, hp⟩ := C.join hr (C.anchor_root i true)
  obtain ⟨q, hq⟩ := C.join (C.anchor_chart i true) (C.anchor_chart i false)
  obtain ⟨s, hs⟩ := C.join (C.anchor_root i false) hr
  refine ⟨(p.trans q).trans s, ?_⟩
  rw [v.trans, v.trans, ← h _ p hp, ← h _ q hq, ← h _ s hs]
  simp only [C.labels_root, C.labels_anchor, letters, inv_one, one_mul, mul_one]

/-- Bridge loops generate the entire target of the free transport. -/
theorem surjective {v : Transport X (FreeGroup ι)}
    (h : C.Expresses (C.labels letters) v) {r : X} (hr : r ∈ C.U ⊥) :
    Surjective (v.loops r) := by
  choose p hp using C.generator h hr
  let f (i : ι) := FundamentalGroup.fromPath (.mk (p i))
  have he : (v.loops r).comp (FreeGroup.lift f) = MonoidHom.id _ := by
    apply FreeGroup.ext_hom
    intro i
    simp [f, Transport.loops_run, hp]
  exact fun a ↦ ⟨_, DFunLike.congr_fun he a⟩

end Cover

end TopologyByExample.ChartLoops
