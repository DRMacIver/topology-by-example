/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Constructions.SumProd

/-!
# Connectedness from a section and connected fibres

A continuously chosen point in each fibre gives a connected
set meeting every fibre. We give both the connected and path
connected versions, without any continuity requirement on the
fibres themselves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {A : Set X} {F : X → Set Y} {s : X → Y}

/-- A continuous section over a connected base and connected
fibres suffice for connectedness of the graph. -/
theorem isConnected_graph_of_section (ha : IsConnected A) (hs : ContinuousOn s A)
    (hm : ∀ x ∈ A, s x ∈ F x) (hf : ∀ x ∈ A, IsPreconnected (F x)) :
    IsConnected ({p : X × Y | p.2 ∈ F p.1} ∩ Prod.fst ⁻¹' A) := by
  obtain ⟨x, hx⟩ := ha.nonempty
  let g (z : X) := (z, s z)
  have hg : IsPreconnected (g '' A) :=
    ha.isPreconnected.image _ (continuousOn_id.prodMk hs)
  refine ⟨⟨g x, hm _ hx, hx⟩, isPreconnected_of_forall (g x) ?_⟩
  rintro ⟨b, y⟩ ⟨hy, hb⟩
  have ht := (hf b hb).image (Prod.mk b) (continuous_const.prodMk continuous_id).continuousOn
  refine ⟨g '' A ∪ Prod.mk b '' F b, ?_, .inl (mem_image_of_mem g hx), .inr ⟨y, hy, rfl⟩,
    hg.union (g b) (mem_image_of_mem g hb) ⟨_, hm b hb, rfl⟩ ht⟩
  rintro _ (⟨a, h, rfl⟩ | ⟨w, h, rfl⟩)
  · exact ⟨hm a h, h⟩
  · exact ⟨h, hb⟩

/-- Paths in the base lift along the chosen section. Joining to
the section in the two endpoint fibres gives paths in the graph. -/
theorem isPathConnected_graph_of_section (ha : IsPathConnected A) (hs : ContinuousOn s A)
    (hm : ∀ x ∈ A, s x ∈ F x) (hf : ∀ x ∈ A, IsPathConnected (F x)) :
    IsPathConnected ({p : X × Y | p.2 ∈ F p.1} ∩ Prod.fst ⁻¹' A) := by
  obtain ⟨x, hx⟩ := ha.nonempty
  let g (z : X) := (z, s z)
  refine ⟨g x, ⟨hm _ hx, hx⟩, ?_⟩
  rintro ⟨b, y⟩ ⟨hy, hb⟩
  have h := (ha.joinedIn x hx b hb).map (f := g) (continuousOn_id.prodMk hs)
  have h' := ((hf b hb).joinedIn _ (hm b hb) y hy).map
    (f := Prod.mk b) (continuous_const.prodMk continuous_id).continuousOn
  refine (h.mono ?_).trans (h'.mono ?_)
  · rintro _ ⟨a, h, rfl⟩
    exact ⟨hm _ h, h⟩
  · rintro _ ⟨z, h, rfl⟩
    exact ⟨h, hb⟩

end TopologyByExample
