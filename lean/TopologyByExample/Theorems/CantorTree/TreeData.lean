/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedPart03

/-!
# Countable bundle families for the metric biconnected construction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

/-- The vertical size of a plane set is bounded by ε. -/
def Thin (A : Set (ℝ × ℝ)) (ε : ℝ) : Prop :=
  ∀ x y z : ℝ, (x, y) ∈ A → (x, z) ∈ A → dist y z ≤ ε

/-- Pins written in plane coordinates. -/
def pins (D : Core) : Set (ℝ × ℝ) := Subtype.val '' D.points

/-- A countable family of compact sets with pin-preserving refinements. -/
structure Tree (D : Core) where
  /-- Common ambient set. -/
  root : Set (ℝ × ℝ)
  /-- The ambient set is compact. -/
  compact_root : IsCompact root
  /-- The ambient set is nowhere dense relative to the continuum. -/
  thin_root : IsNowhereDense ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' root)
  /-- All nodes. -/
  nodes : Set (Set (ℝ × ℝ))
  /-- Only countably many tests are needed. -/
  countable : nodes.Countable
  /-- The root is a node. -/
  start : root ∈ nodes
  /-- Nested in the root. -/
  sub : ∀ B ∈ nodes, B ⊆ root
  /-- Compactness of all nodes. -/
  compact : ∀ B ∈ nodes, IsCompact B
  /-- Height bounds. -/
  height : ∀ B ∈ nodes, ∀ p ∈ B, p.2 ∈ Ioo (-1 : ℝ) 1
  /-- Every fibre is inhabited. -/
  covers : ∀ B ∈ nodes, ∀ x : cantorSet, ∃ y : ℝ, (x.val, y) ∈ B
  /-- Off the pins each point has a companion. -/
  thick : ∀ B ∈ nodes, ∀ p ∈ B, p ∉ pins D → ∃ y : ℝ, (p.1, y) ∈ B ∧ y ≠ p.2
  /-- Pin longitudes are dense. -/
  dense : ∀ B ∈ nodes, Dense {x : cantorSet | ∃ y : ℝ, (x.val, y) ∈ B ∩ pins D}
  /-- Nodes meeting off the pins are comparable. -/
  nested : ∀ B ∈ nodes, ∀ A ∈ nodes, B ⊆ A ∨ A ⊆ B ∨ B ∩ A ⊆ pins D
  /-- Two thin children retaining and excluding specified pins. -/
  fork : ∀ B ∈ nodes, ∀ F H : Finset (ℝ × ℝ), ↑F ⊆ B ∩ pins D →
    ↑H ⊆ pins D → Disjoint F H → ∀ ε : ℝ, 0 < ε →
    ∃ A ∈ nodes, ∃ E ∈ nodes, A ⊆ B ∧ E ⊆ B ∧ ↑F ⊆ A ∩ E ∧
      Disjoint (A ∪ E) (↑H : Set (ℝ × ℝ)) ∧ Thin A ε ∧ Thin E ε ∧ A ∩ E ⊆ pins D
  /-- Two children vertically separated on a smaller open window. -/
  split : ∀ B ∈ nodes, ∀ U : Set cantorSet, IsOpen U → U.Nonempty →
    ∃ A ∈ nodes, ∃ E ∈ nodes, A ⊆ B ∧ E ⊆ B ∧
    ∃ V : Set cantorSet, IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧
    ∃ q : ℝ, ∀ x ∈ V, ∀ y : ℝ, ((x.val, y) ∈ A → y < q) ∧ ((x.val, y) ∈ E → q < y)

end TopologyByExample.MetricZFC
