/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ReadingGraphs

/-!
# Passing cofinal values through finite computations

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch

variable {T L : Type} [LinearOrder T] [LinearOrder L] {M : Frame T}
    {D : ℕ → Query} {p : List T} {b : T} {s : Scale T L} {r : Reading T L}

omit [LinearOrder T] in
theorem Reaches.mono {H K : Set T} (h : Reaches s M H) (hs : H ⊆ K) : Reaches s M K := by
  obtain ⟨F, hc, ht, he⟩ := h
  refine ⟨F, hc, ht, fun i hi ↦ ?_⟩
  obtain ⟨r, hr, v, hv, hh, hg⟩ := he i hi
  exact ⟨r, hr, v, hv, hh.mono hs, hg⟩

theorem Covers.reaches (hc : Covers M D p b) {K : Set T}
    (h : Reaches s M (span M D p K)) : Reaches s (chart M D p b) K := by
  obtain ⟨F, hf, ht, he⟩ := h
  let G := {t : Reading T L × Sketch | t.1 ∈ F ∧ t.2.width = t.1.arity}
  have hg : G.Countable := (hf.prod (countable_univ (α := Sketch))).mono
    (show G ⊆ F ×ˢ univ from fun _ ht ↦ ⟨ht.1, mem_univ _⟩)
  let f (t : Reading T L × Sketch) := t.1.along M D p t.2
  refine ⟨f '' G, hg.image _, ?_, fun i hi ↦ ?_⟩
  · rintro _ ⟨⟨r, a⟩, ⟨hr, ha⟩, rfl⟩
    exact (ht r hr).along hc ha
  obtain ⟨r, hr, w, hw, hi', y, hy, hl⟩ := he i hi
  obtain ⟨a, v, hv, he⟩ := represents hi'
  have ha : (r, a) ∈ G := ⟨hr, he.shape.2.symm.trans hw⟩
  exact ⟨_, mem_image_of_mem f ha, v, he.shape.1, hv, y, ⟨w, he, hy⟩, hl⟩

end TopologyByExample.Approachability
