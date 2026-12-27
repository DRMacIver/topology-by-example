/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinAlong

/-!
# A single old motion on the punctured colour

Agreement at one unambiguous point identifies the motion independently of the chosen line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

variable {p : Position}

theorem Complete.restricted (hp : Complete p) (h : off p.P ≃ₜ off p.P) :
    ∃ g ∈ p.G, ∀ x : off p.P, g x.val = (h x).val := by
  obtain ⟨G, hG, hc, A, ha, hh⟩ := hp.trapped h
  obtain ⟨u, hu, hd, hn⟩ := obtains_point G hp.bernstein ha
  let x : off p.P := ⟨u, hu⟩
  obtain ⟨g, hg⟩ := hh x hn
  refine ⟨g.val, hG g.property, fun y ↦ ?_⟩
  by_cases he : x.val = y.val
  · rw [← Subtype.ext he]
    exact hg
  obtain ⟨k, hk, hy⟩ := line_agrees hp.bernstein ha hh x y hd he
  rw [hd g k (hg.trans hk.symm)]
  exact hy

end TopologyByExample.VerticalBernstein
