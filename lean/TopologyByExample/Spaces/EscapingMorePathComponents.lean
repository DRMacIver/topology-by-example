/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingMoreComponents
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.GridProperties

/-!
# The components in an escaping extension

The closed embedding carries components onto components, and the same
holds for path components. Every additional point is its own component.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology Space

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem components (x : X) :
    connectedComponent (old x : M.Space) = old '' connectedComponent x ∧
    pathComponent (old x : M.Space) = old '' pathComponent x := by
  constructor
  · have hs := subset_old (M := M) (x := x) isPreconnected_connectedComponent mem_connectedComponent
    have hc : IsPreconnected (old ⁻¹' connectedComponent (old x : M.Space)) := by
      rw [← M.embedding.isEmbedding.isInducing.isPreconnected_image,
        image_preimage_eq_of_subset hs]
      exact isPreconnected_connectedComponent
    refine Subset.antisymm ?_ ?_
    swap
    · exact (isPreconnected_connectedComponent.image _ M.embedding.continuous.continuousOn)
        |>.subset_connectedComponent ⟨_, mem_connectedComponent, rfl⟩
    intro p hp
    obtain ⟨y, rfl⟩ := hs hp
    exact ⟨y, hc.subset_connectedComponent (show x ∈ _ from mem_connectedComponent) hp, rfl⟩
  have hs : pathComponent (old x : M.Space) ⊆ range old :=
    (pathComponent_subset_component _).trans
      (subset_old isPreconnected_connectedComponent mem_connectedComponent)
  have hc : IsPathConnected (old ⁻¹' pathComponent (old x : M.Space)) := by
    rw [M.embedding.isEmbedding.isInducing.isPathConnected_iff, image_preimage_eq_of_subset hs]
    exact isPathConnected_pathComponent
  refine Subset.antisymm ?_ (M.embedding.continuous.image_pathComponent_subset x)
  intro p hp
  obtain ⟨y, rfl⟩ := hs hp
  exact ⟨y, hc.mem_pathComponent (mem_pathComponent_self _) hp, rfl⟩

theorem outsider {p : M.Space} (hn : p ∉ range old) :
    connectedComponent p = {p} ∧ pathComponent p = {p} := by
  have hs := new_subsingleton isPreconnected_connectedComponent mem_connectedComponent hn
  exact ⟨hs.antisymm (singleton_subset_iff.mpr mem_connectedComponent),
    ((pathComponent_subset_component p).trans hs).antisymm
      (singleton_subset_iff.mpr (mem_pathComponent_self _))⟩

theorem quasi_connected [PreconnectedSpace X] : ConnectedQuasicomponents M.Space := by
  constructor
  intro p q h
  have hne : p ≠ q := fun he ↦ h (he ▸ mem_connectedComponent)
  by_cases hp : p ∈ range old
  · have hq : q ∉ range old := fun hq ↦ h
      ((isPreconnected_range M.embedding.continuous).subset_connectedComponent hp hq)
    obtain ⟨U, hu, h₁, h₂⟩ := separate_new hq hne.symm
    exact ⟨_, hu.compl, h₂, fun h₃ ↦ h₃ h₁⟩
  exact separate_new hp hne

theorem totally_path_iff :
    TotallyPathDisconnectedSpace M.Space ↔ TotallyPathDisconnectedSpace X := by
  constructor
  · intro h
    exact ⟨fun x y hxy ↦ M.embedding.injective
      (h.eq_of_joined _ _ (hxy.map M.embedding.continuous))⟩
  intro h
  constructor
  intro p q hq
  change q ∈ pathComponent p at hq
  by_cases hp : p ∈ range old
  · obtain ⟨x, rfl⟩ := hp
    rw [(M.components x).2] at hq
    obtain ⟨y, hy, rfl⟩ := hq
    exact congrArg _ (h.eq_of_joined x y hy)
  rw [(M.outsider hp).2] at hq
  exact (mem_singleton_iff.mp hq).symm

end TopologyByExample.EscapingTraces.Data
