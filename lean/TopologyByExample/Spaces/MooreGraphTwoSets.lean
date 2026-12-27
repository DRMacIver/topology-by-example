/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphCuts

/-!
# Separate two closed sets by testing their vertices

An isolated point can always be put on the required side of a
separation. Only incidences between the two sets of vertices matter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Topology Space

variable {V : Type} (A : Data V)

/-- Choice of thresholds with no star on one side meeting any star on the other. -/
def Across (S T : Set V) : Prop :=
  ∃ f g : V → ℕ, ∀ x ∈ S, ∀ y ∈ T, Disjoint (A.star x (f x)) (A.star y (g y))

variable {A} {Y Z : Set A.Space}

theorem labels_disjoint (hd : Disjoint Y Z) : Disjoint (A.labels Y) (A.labels Z) :=
  disjoint_left.mpr fun _ hx hy ↦ disjoint_left.mp hd hx hy

theorem across_of_separatedNhds (h : SeparatedNhds Y Z) :
    A.Across (A.labels Y) (A.labels Z) := by
  classical
  obtain ⟨U, W, hu, hw, hy, hz, hd⟩ := h
  choose! f hf using fun x (hx : vertex x ∈ Y) ↦ star_of_open hu (hy hx)
  choose! g hg using fun x (hx : vertex x ∈ Z) ↦ star_of_open hw (hz hx)
  exact ⟨f, g, fun x hx y hy ↦ hd.mono (hf x hx) (hg y hy)⟩

private def side (Y Z : Set A.Space) (f : V → ℕ) : Set A.Space :=
  ((⋃ x ∈ A.labels Y, A.star x (f x)) ∪ (Y \ A.vertices)) \ Z

private theorem open_side (Y : Set A.Space) (hz : IsClosed Z) (f : V → ℕ) :
    IsOpen (side Y Z f) := by
  have ho : IsOpen (Y \ A.vertices) :=
    isOpen_iff.mpr fun x h ↦ (h.2 (A.vertex_mem_vertices x)).elim
  exact ((isOpen_biUnion fun x _ ↦ A.isOpen_star x (f x)).union ho).sdiff hz

private theorem subset_side (hd : Disjoint Y Z) (f : V → ℕ) : Y ⊆ side Y Z f := by
  intro p hp
  refine ⟨?_, disjoint_left.mp hd hp⟩
  cases p with
  | vertex x =>
    exact .inl (mem_iUnion₂.mpr ⟨x, hp, vertex_mem_star.mpr rfl⟩)
  | edge e => exact .inr ⟨hp, A.edge_notMem_vertices e⟩

/-- The full separation test for two disjoint closed sets. -/
theorem separatedNhds_iff (hy : IsClosed Y) (hz : IsClosed Z) (hd : Disjoint Y Z) :
    SeparatedNhds Y Z ↔ A.Across (A.labels Y) (A.labels Z) := by
  refine ⟨across_of_separatedNhds, ?_⟩
  rintro ⟨f, g, hf⟩
  refine ⟨_, _, open_side Y hz f, open_side Z hy g, subset_side hd f,
    subset_side hd.symm g, disjoint_left.mpr ?_⟩
  rintro p ⟨hp | hp, hn⟩ ⟨hq | hq, hm⟩
  · obtain ⟨x, hx, hl⟩ := mem_iUnion₂.mp hp
    obtain ⟨y, hy, hr⟩ := mem_iUnion₂.mp hq
    exact disjoint_left.mp (hf x hx y hy) hl hr
  · exact hn hq.1
  · exact hm hp.1
  exact hm hp.1

/-- The normality test can be restricted to the closed discrete vertex set. -/
theorem normal_iff (A : Data V) :
    NormalSpace A.Space ↔ ∀ S T : Set V, Disjoint S T → A.Across S T := by
  constructor
  · intro h S T hd
    have hs : Disjoint ((vertex : V → A.Space) '' S) (vertex '' T) := by
      rw [disjoint_left]
      rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
      exact disjoint_left.mp hd hx (vertex.inj he ▸ hy)
    have he := across_of_separatedNhds (normal_separation (A.isClosed_vertex_image S)
      (A.isClosed_vertex_image T) hs)
    rwa [labels_image, labels_image] at he
  intro h
  exact ⟨fun Y Z hy hz hd ↦ (separatedNhds_iff hy hz hd).mpr
    (h _ _ (labels_disjoint hd))⟩

end TopologyByExample.MooreGraphs.Data
