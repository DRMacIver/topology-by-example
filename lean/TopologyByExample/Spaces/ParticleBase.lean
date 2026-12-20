/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParticlePositions

/-!
# Configurations and matchings

The positions in a configuration are pairwise at distance one. A matching
moves the positions a bounded distance. Only finitely many labels can
change, all on live particles. Extra outputs must be frozen.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Particles

/-- One particle with a real label. -/
@[ext] structure Pt where
  /-- The position. -/
  pos : Pos
  /-- The label. -/
  val : ℝ

/-- A configuration and its distinguished set of live particles. -/
@[ext] structure Space where
  /-- All the particles. -/
  all : Set Pt
  /-- Those whose labels may change. -/
  live : Set Pt
  /-- Live particles belong to the configuration. -/
  sub : live ⊆ all
  /-- Distinct particles occupy compatible positions. -/
  sep : ∀ ⦃p⦄, p ∈ all → ∀ ⦃q⦄, q ∈ all → p ≠ q → dist p.pos q.pos = 1

/-- The empty configuration. -/
def empty : Space := ⟨∅, ∅, Subset.rfl, by simp⟩

/-- A matching that moves positions and labels by at most `r`. Its values
outside the source configuration are immaterial. -/
structure Match (x y : Space) (r : ℝ) (f : Pt → Pt) : Prop where
  /-- Every particle is matched. -/
  maps : MapsTo f x.all y.all
  /-- Every live output comes from a live input. -/
  live : y.live ⊆ f '' x.live
  /-- The positions move by at most the specified amount. -/
  pos : ∀ p ∈ x.all, dist p.pos (f p).pos ≤ r
  /-- The labels move by at most the specified amount. -/
  val : ∀ p ∈ x.all, dist p.val (f p).val ≤ r
  /-- Frozen particles retain their labels. -/
  fixed : ∀ p ∈ x.all, p ∉ x.live → (f p).val = p.val
  /-- Only finitely many labels change. -/
  fin : {p ∈ x.all | (f p).val ≠ p.val}.Finite

/-- Reachability by a matching with a margin to spare. -/
def Ball (x : Space) (ε : ℝ) : Set Space :=
  {y | ∃ r : ℝ, 0 ≤ r ∧ r < ε ∧ ∃ f, Match x y r f}

end TopologyByExample.Particles
