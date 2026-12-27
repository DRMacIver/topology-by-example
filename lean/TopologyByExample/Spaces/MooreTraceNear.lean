/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceEmbedding
public import Mathlib.Topology.Compactness.Compact

/-!
# Traces near a compact set

Every neighbourhood of the old copy of a compact set contains the late
terms of each trace carried by a basic subset of that compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology Filter

variable {X : Type} [TopologicalSpace X] {M : Data X} {K : Set X} {U : Set M.Space}

theorem near_compact (hc : IsCompact K) {i : M.base} (hi : i.val ⊆ K)
    (ho : IsOpen U) (hu : old '' K ⊆ U) :
    ∀ᶠ n in atTop, n ∈ M.trace i → added n ∈ U := by
  choose j k hj ht using fun x : K ↦ patch_of_open ho (hu (mem_image_of_mem _ x.property))
  obtain ⟨T, hT⟩ := hc.elim_finite_subcover (fun x ↦ (j x).val)
    (fun x ↦ M.basis.isOpen (j x).property)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hj ⟨x, hx⟩⟩)
  have hs : i.val ⊆ ⋃ a ∈ j '' T, a.val := by
    intro y hy
    obtain ⟨x, hx, hp⟩ := mem_iUnion₂.mp (hT (hi hy))
    exact mem_iUnion₂.mpr ⟨j x, mem_image_of_mem _ hx, hp⟩
  have hk : ∀ᶠ n in atTop, ∀ x ∈ T, k x ≤ n :=
    T.eventually_all.mpr fun x _ ↦ eventually_ge_atTop (k x)
  filter_upwards [M.valid.finite_cover (T.finite_toSet.image j) i hs, hk] with n hn h
  intro hp
  obtain ⟨_, ⟨x, hx, rfl⟩, ha⟩ := hn hp
  exact ht x (added_patch.mpr ⟨ha, h x hx⟩)

end TopologyByExample.MooreTraces.Data
