/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Adjoin
public import TopologyByExample.Theorems.FixedPointBoxLimit
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Evict
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Reducing strip cancellation to a prescribed image arc

Separate the open arcs, protect the endpoint boxes and match the image
to the upper edge. This reduces the problem to the case of an exact
graph on the entire closed horizontal interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

variable [CompactSpace X]

local notation "V" => Fin (2 + n) → ℝ

theorem Room.limit (hn : 2 ≤ n)
    (hX : ∀ x : X, ∃ j : V → X, IsOpenEmbedding j ∧ j 0 = x)
    {r d : ℝ} (a : Room f e F r d) (h : Ready f e F) :
    AmbientLimit (e '' boxPatch F r) (f ∘ bottom e) (upper e tent) := by
  obtain ⟨s, t, hst, he, ho⟩ := a.active h
  exact ambient_limit hn hX h.chart h.finite a.pos (a.lt.trans a.small) a.clear
    ((bottom_lines h.chart).move f) (upper_lines h.chart tent_continuous).embedding.continuous
    (range_subset_iff.mpr fun s ↦ h.mapped _ s.property)
    (range_subset_iff.mpr fun _ ↦ mem_range_self _) hst he ho

theorem strip_of_matched (hn : 2 ≤ n)
    (hX : ∀ x : X, ∃ j : V → X, IsOpenEmbedding j ∧ j 0 = x)
    (k : ∀ (f : X ≃ₜ X) (e : Space n → X) (F : Set (Space n)), Ready f e F → Matched f e →
      Removable f (range e) (e (0, 0, 0)) (e (1, 0, 0))) :
    StripRemoval X n := by
  intro f e F h
  apply h.after_separating hn
  intro g h' hs
  obtain ⟨_, _, a⟩ := h'.room hs
  exact a.after_limit hn hX h' (a.limit hn hX h') (fun u ↦ k u e F)

assert_standard_axioms strip_of_matched

end TopologyByExample.FixedPointIndex.Cancellation
