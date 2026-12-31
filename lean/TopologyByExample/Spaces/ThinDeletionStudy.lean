/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionCoverBounds
public import TopologyByExample.Spaces.ThinDeletionCozero
public import TopologyByExample.Spaces.ThinDeletionDimension
public import TopologyByExample.Spaces.ThinDeletionFan
public import TopologyByExample.Spaces.ThinDeletionInterior
public import TopologyByExample.Spaces.ThinDeletionMarkov
public import TopologyByExample.Spaces.ThinDeletionModels
public import TopologyByExample.Spaces.ThinDeletionProfiles
public import TopologyByExample.Spaces.ThinDeletionRegular
public import TopologyByExample.Spaces.ThinDeletionRothberger
public import TopologyByExample.Spaces.ThinDeletionSquares
public import TopologyByExample.Spaces.ThinDeletionStrongZero
public import TopologyByExample.Spaces.ThinDeletionZeroPieces
public import TopologyByExample.Theorems.ThinDeletionCompactOpen

/-!
# Bounded nowhere dense deletions

This entry point combines the hypotheses for the four Polish
originals with their cardinal, covering and connectedness properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal

theorem plane_size {κ : Cardinal.{0}} : #(Space (ℝ × ℝ) κ) = 𝔠 := size

theorem torus_size {κ : Cardinal.{0}} : #(Space (Circle × Circle) κ) = 𝔠 :=
  have := torus_large
  have := torus_polish
  size

theorem cantor_model_size {κ : Cardinal.{0}} : #(Space Cantor κ) = 𝔠 :=
  have := cantor_large
  have := cantor_polish
  size

theorem baire_size {κ : Cardinal.{0}} : #(Space (ℕ → ℕ) κ) = 𝔠 :=
  have := baire_large
  size

end TopologyByExample.ThinDeletion
