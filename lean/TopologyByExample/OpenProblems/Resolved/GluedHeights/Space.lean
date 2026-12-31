/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Topology
import Mathlib.Tactic

/-!
# The Hausdorff and local compactness properties of the identified union

Every point belongs to a clopen locally compact Hausdorff piece or
is an isolated label. The open embeddings ensure that no additional
isolated points are introduced.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

namespace Diagram

variable {I : Type} {a : I → Ordinal.{0}} {P : ∀ i, Example (a i)} (d : Diagram P)

theorem upper_eq (i : I) (x : (P i).X) (hx : x ∉ iso (P i).X) :
    (Point.upper i x hx : d.Point) = d.incl i x := by simp [incl, hx]

instance : T2Space d.Point := by
  constructor
  intro x y hne
  cases x with
  | base l =>
    exact ⟨{.base l}, {Point.base l}ᶜ, d.base_open l, (d.base_closed l).isOpen_compl,
      rfl, hne.symm, disjoint_compl_right⟩
  | upper i x hx =>
    rw [d.upper_eq i x hx] at hne ⊢
    by_cases h : y ∈ range (d.incl i)
    · obtain ⟨z, rfl⟩ := h
      obtain ⟨U, V, hu, hv, hx, hz, hd⟩ := t2_separation (show x ≠ z from
        fun e ↦ hne (congrArg _ e))
      exact ⟨d.incl i '' U, d.incl i '' V, (d.open_embedding i).isOpenMap _ hu,
        (d.open_embedding i).isOpenMap _ hv, mem_image_of_mem _ hx, mem_image_of_mem _ hz,
        disjoint_image_of_injective (d.injective i) hd⟩
    exact ⟨_, _, (d.open_embedding i).isOpen_range, (d.closed_range i).isOpen_compl,
      mem_range_self _, h, disjoint_compl_right⟩

instance : WeaklyLocallyCompactSpace d.Point where
  exists_compact_mem_nhds
    | .base l => ⟨_, isCompact_singleton, (d.base_open l).mem_nhds rfl⟩
    | .upper i x hx => by
      rw [d.upper_eq i x hx]
      obtain ⟨K, hk, h⟩ := exists_compact_mem_nhds x
      exact ⟨_, hk.image (d.open_embedding i).continuous,
        (d.open_embedding i).isOpenMap.image_mem_nhds h⟩

theorem size : #(iso d.Point) = ℵ₁ := by
  have h : iso d.Point = range Point.base := by
    ext x
    cases x with
    | base l => exact iff_of_true (mem_iso.mpr (d.base_open l)) (mem_range_self _)
    | upper i x hx =>
      have h : (Point.upper i x hx : d.Point) ∉ iso d.Point := by
        rw [d.upper_eq i x hx]
        intro hh
        apply hx
        apply mem_iso.mpr
        have ho := (mem_iso.mp hh).preimage (d.open_embedding i).continuous
        rwa [← image_singleton, (d.injective i).preimage_image] at ho
      exact iff_of_false h (by simp)
  rw [h, mk_range_eq _ (fun _ _ e ↦ Point.base.inj e), size_labels]

end Diagram

end TopologyByExample.OpenProblems.Resolved.GluedHeights
