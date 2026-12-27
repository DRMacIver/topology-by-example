/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DendroidTrees.Graph
public import TopologyByExample.Theorems.DendroidTrees.Hulls
import TopologyByExample.Theorems.TinyBundle020

/-!
# Component graphs and covers with cores

The vertices are the connected components of the disjoint union of the closed
sets in the cover. A finite retraction groups vertices of the same color into
closed sets with compatible connected cores.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
It was integrated into the library by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.DendroidTrees

variable {X ι : Type} [MetricSpace X] (F : ι → Set X)

/-- Disjoint union of the covering sets. -/
abbrev Pieces := Σ i, ↥(F i)

/-- Vertices of the compact component graph. -/
abbrev Vertices := ConnectedComponents (Pieces F)

/-- Projection forgetting which member of the cover holds the point. -/
def point (a : Pieces F) : X := a.2.val

/-- Continuity of the projection from the disjoint union. -/
theorem continuous_point : Continuous (point F) :=
  continuous_sigma_iff.mpr fun _ ↦ continuous_subtypeVal

/-- The subcontinuum of the original space represented by a vertex. -/
def piece (v : Vertices F) : Set X := point F '' (ConnectedComponents.mk ⁻¹' {v})

/-- Each vertex represents a connected set. -/
theorem connected_piece (v : Vertices F) : IsConnected (piece F v) := by
  obtain ⟨a, rfl⟩ := ConnectedComponents.surjective_coe v
  rw [piece, connectedComponents_preimage_singleton]
  exact isConnected_connectedComponent.image _ (continuous_point F).continuousOn

/-- Incidence relation with the diagonal included. -/
def touch (v w : Vertices F) : Prop := (piece F v ∩ piece F w).Nonempty

/-- The cover index is constant on each component and varies locally constantly. -/
theorem exists_colors : ∃ c : Vertices F → ι, IsLocallyConstant c ∧
    ∀ a : Pieces F, c (ConnectedComponents.mk a) = a.1 := by
  let : TopologicalSpace ι := ⊥
  let : DiscreteTopology ι := ⟨rfl⟩
  have hc : Continuous (fun a : Pieces F ↦ a.1) :=
    continuous_sigma_iff.mpr fun _ ↦ continuous_const
  exact ⟨hc.connectedComponentsLift, (IsLocallyConstant.iff_continuous _).mpr
    hc.connectedComponentsLift_continuous, fun _ ↦ rfl⟩

variable [Finite ι] [CompactSpace X]

/-- Each vertex represents a compact set. -/
theorem compact_piece (hF : ∀ i, IsClosed (F i)) (v : Vertices F) :
    IsCompact (piece F v) := by
  let : ∀ i, CompactSpace ↥(F i) := fun i ↦ isCompact_iff_compactSpace.mp (hF i).isCompact
  exact (isClosed_singleton.preimage ConnectedComponents.continuous_coe).isCompact.image
    (continuous_point F)

/-- The specified relation is the adjacency relation of a rooted graph with the
geometric properties used in the finite retraction theorem. -/
def HasTreeStructure {V : Type} [TopologicalSpace V] (R : V → V → Prop) : Prop :=
  ∃ G : RootedGraph V, G.adj = R ∧ Nonempty G.Geometry

/-- A component graph with the required geometry yields a finite cover with cores
of the same mesh. -/
theorem cores_of_components {δ : ℝ} (hF : ∀ i, IsClosed (F i))
    (hcov : ∀ x, ∃ i, x ∈ F i)
    (hmesh : ∀ i, ∀ x ∈ F i, ∀ y ∈ F i, dist x y < δ)
    (ht : HasTreeStructure (touch F)) :
    ∃ (κ : Type) (_ : Finite κ) (P D : κ → Set X), CoreCover P D δ := by
  let : ∀ i, CompactSpace ↥(F i) := fun i ↦ isCompact_iff_compactSpace.mp (hF i).isCompact
  obtain ⟨c, hc, hcolor⟩ := exists_colors F
  obtain ⟨G, hg, ⟨g⟩⟩ := ht
  have hd : G.Down {G.root} := by
    rintro x y (rfl : x = G.root) hy
    exact G.minimal y hy
  obtain ⟨f, hf, he⟩ :=
    RootedGraph.exists_retraction g hc (finite_singleton _) hd (mem_singleton _)
  let κ := range f
  let : Finite κ := hf.lc.range_finite
  let q : Pieces F → Vertices F := ConnectedComponents.mk
  let P (i : κ) := point F '' {a : Pieces F | f (q a) = i.val}
  let D (i : κ) := piece F i.val
  have hsub (i : κ) : P i ⊆ F (c i.val) := by
    rintro _ ⟨a, ha, rfl⟩
    rw [← show f (q a) = i.val from ha, hf.color _ (mem_univ _), hcolor a]
    exact a.2.property
  refine ⟨κ, inferInstance, P, D, ?_, ?_, ?_, fun i ↦ compact_piece F hF i.val,
    fun i ↦ connected_piece F i.val, ?_, ?_⟩
  · intro i
    have hp : IsClosed {a : Pieces F | f (q a) = i.val} :=
      (hf.lc.comp_continuous ConnectedComponents.continuous_coe).isClosed_fiber _
    exact (hp.isCompact.image (continuous_point F)).isClosed
  · intro x
    obtain ⟨i, hi⟩ := hcov x
    let a : Pieces F := ⟨i, x, hi⟩
    exact ⟨⟨f (q a), mem_range_self _⟩, a, rfl, rfl⟩
  · exact fun i x hx y hy ↦ hmesh _ x (hsub i hx) y (hsub i hy)
  · rintro ⟨_, v, rfl⟩ _ ⟨a, ha, rfl⟩
    refine ⟨a, ?_, rfl⟩
    change f (q a) = f v
    rw [show q a = f v from ha, he]
  · rintro i j ⟨x, ⟨a, ha, ea⟩, b, hb, eb⟩
    have e : touch F (q a) (q b) := ⟨x, ⟨a, rfl, ea⟩, b, rfl, eb⟩
    have h := hf.edge (q a) (mem_univ _) (q b) (mem_univ _)
    rw [hg, show f (q a) = i.val from ha, show f (q b) = j.val from hb] at h
    exact h e

end TopologyByExample.DendroidTrees

end
