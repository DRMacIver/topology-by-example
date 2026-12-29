/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Homology.Graph
public import TopologyByExample.Spaces.SmallCover.CubeIso

/-!
# The exceptional cubical support

A discrete pair and the discrete triple form a join. The corresponding
cubical space is a product of a circle with the edge graph of a cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Module

namespace TopologyByExample.PolygonCover.Core

open CubeManifold (Cubes Iso hm cut incl)

/-- The discrete pair in the pentagon. -/
abbrev A : Set V := {0, 2}

/-- The support after deleting the dominated vertex. -/
abbrev T := A ∪ B

/-- Rational homology on the indicated coordinates. -/
abbrev H (S : Set V) (n : ℕ) := SingularHomology ℚ (Cubes graph S) n

theorem disjoint : Disjoint A B := Set.disjoint_left.mpr (by decide +kernel)

theorem adjacent : ∀ i ∈ A, ∀ j ∈ B, graph i j ∧ graph j i := by decide +kernel

/-- Product decomposition. -/
def product : Cubes graph T ≃ₜ Circle × Y :=
  (CubeManifold.joinHomeo disjoint adjacent).trans
    ((CubeManifold.circleHomeo (by decide) (by decide) (by decide)).prodCongr
      (Homeomorph.refl _))

/-- Homology of a product with a circle. -/
def splitting (n : ℕ) : H T (n + 1) ≃ₗ[ℚ] H B (n + 1) × H B n :=
  (CubeManifold.homologyEquiv product _).trans (singularHomologyCircleProdSuccEquiv ℚ Y n)

theorem circle_one : finrank ℚ (H A 1) = 1 :=
  CubeManifold.circle_one (by decide) (by decide) (by decide)

theorem one : finrank ℚ (H T 1) = 6 := by
  have : PathConnectedSpace Y := CubeManifold.pathConnected
  have := graph_count.finite 1
  have := graph_count.finite 0
  rw [(splitting 0).finrank_eq, finrank_prod, graph_one,
    (pathConnectedSingularHomologyZeroEquiv (X := Y) ℚ).finrank_eq, finrank_self]

theorem two : finrank ℚ (H T 2) = 5 := by
  have := graph_count.finite 1
  have := graph_count.finite 2
  have := graph_high 2 le_rfl
  rw [(splitting 1).finrank_eq, finrank_prod, finrank_zero_of_subsingleton, graph_one]

theorem higher (n : ℕ) (hn : 2 < n) : Subsingleton (H T n) := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  have := graph_high n (by omega)
  have := graph_high (n + 1) (by omega)
  exact (splitting n).toEquiv.subsingleton

/-- Projection to some of the coordinates. -/
def projectH {S : Set V} (h : S ⊆ T) (n : ℕ) : H T n →ₗ[ℚ] H S n :=
  hm (cut h) n

/-- Section of the projection by putting the remaining signs equal to one. -/
def insertH {S : Set V} (h : S ⊆ T) (n : ℕ) : H S n →ₗ[ℚ] H T n :=
  hm (incl h) n

theorem project_insert {S : Set V} (h : S ⊆ T) {n : ℕ} (z : H S n) :
    projectH h n (insertH h n z) = z := by
  rw [projectH, insertH, ← CubeManifold.hm_comp, CubeManifold.cut_comp_incl,
    CubeManifold.hm_id]

theorem project_kills {S W : Set V} (h : S ⊆ T) (hw : T ⊆ W)
    {i : V} (hi : i ∈ T) (hi' : i ∉ S) {n : ℕ} {z : H T n} (hz : z ∈ Iso graph T W n) :
    projectH h n z = 0 := by
  have e := CubeManifold.hm_comp (cut h) (CubeManifold.flip i hi) n z
  rw [CubeManifold.cut_flip h hi hi', (hz i hi).1 (hw hi), map_neg] at e
  have zero : (2 : ℚ) • projectH h n z = 0 := by
    rw [two_smul]
    exact eq_neg_iff_add_eq_zero.mp e
  exact (smul_eq_zero.mp zero).resolve_left two_ne_zero

end TopologyByExample.PolygonCover.Core
