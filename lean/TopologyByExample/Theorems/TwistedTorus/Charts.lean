/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Cover
public import TopologyByExample.Theorems.TwistedTorus.Tail
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Euclidean charts of the bundle

Pull a base chart to one sheet, adjoin the independent coordinates
of the hyperplane and descend along a local inverse of the projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Topology LocalModels

/-- Base and fibre chart dimensions add. -/
theorem bundle_chart {Γ X U : Type*} [Group Γ] [TopologicalSpace X] [TopologicalSpace U]
    [MulAction Γ U] {p : U → X} {m n : ℕ} (ρ : Γ →* Equiv.Perm (Fin (n + 1)))
    (hp : IsQuotientCoveringMap p Γ) (hc : ∀ y : X, At y (Fin m → ℝ))
    (z : Bundle ρ U) : At z (Fin (m + n) → ℝ) := by
  obtain ⟨⟨u, v⟩, rfl⟩ := q_surjective ρ z
  obtain ⟨l, hl, he⟩ := hp.isCoveringMap.isLocalHomeomorph u
  have hu : At u (Fin m → ℝ) := by
    obtain ⟨b, hb⟩ := hc (p u)
    refine ⟨l.trans b, ?_⟩
    rw [OpenPartialHomeomorph.trans_source]
    exact ⟨hl, by simpa [he] using hb⟩
  have hv : At v (Fin n → ℝ) := (LocalModels.self v).change (euclidean n).toHomeomorph
  obtain ⟨e, he⟩ := (hu.prod hv).change (Fin.appendHomeomorph m n)
  obtain ⟨f, hf, hq⟩ := (cover ρ hp).isCoveringMap.isLocalHomeomorph (u, v)
  refine ⟨f.symm.trans e, ?_⟩
  rw [hq, OpenPartialHomeomorph.trans_source]
  exact ⟨f.map_source hf, by simpa [f.left_inv hf] using he⟩

end TopologyByExample.TwistedTorus
