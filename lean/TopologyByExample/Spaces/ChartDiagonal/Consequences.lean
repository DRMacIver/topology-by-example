/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Compression
public import TopologyByExample.Spaces.ChartDiagonal.Manifold
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.RegularDiagonalCriteria

/-!
# Diagonal distinctions on the twisted line bundle

The bundle is a normal nondevelopable manifold. Its diagonal cannot
even be isolated by first taking sections and then closing them.
In particular its square fails normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface Cardinal

variable (h : (𝔠 : Cardinal.{0}) = ℵ₁)

/-- Path connectedness without the nonemptiness convention. -/
theorem path_connected : PathPreconnectedSpace (Space h) := ⟨(paths h).joined⟩

/-- The points carry three real labels. -/
theorem cardinality : #(Space h) = 𝔠 := by
  let f : Point ≃ ℝ × ℝ :=
    ⟨fun p ↦ (p.x, p.y), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  change #(Total Point) = 𝔠
  rw [mk_congr code.symm, mk_congr f, mk_prod, mk_real, lift_id, continuum_mul_self]

theorem not_developable : ¬ Develop.Developable (Space h) := by
  have := hausdorff h
  have := perfect h
  intro hd
  exact not_submetrizable h (small_submetrizable (cardinality h).le)

theorem not_closedSections : ¬ ClosedSections (Space h) := by
  have := (locally_euclidean h).withBoundary.variable.locally_compact
  have := connected_models (locally_euclidean h).withBoundary.variable
  exact fun hc ↦ not_developable h hc.development

theorem not_regular_diagonal : ¬ RegularGDeltaDiagonal (Space h) :=
  fun hr ↦ not_closedSections h (closedSections hr)

/-- A perfectly normal three-manifold whose square fails normality. -/
theorem not_normal_square : ¬ NormalSpace (Space h × Space h) := by
  have := hausdorff h
  intro hn
  exact not_regular_diagonal h (RegularGDeltaDiagonal.of_normal_square (gdelta h))

end TopologyByExample.ChartDiagonal
