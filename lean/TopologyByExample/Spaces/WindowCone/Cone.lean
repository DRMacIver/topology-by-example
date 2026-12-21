/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.Spaces.OmegaOne

/-!
# A cone with only open intervals retained at height one

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.WindowCone

open UniformCone

variable {L : Type}

/-- Remove the part of the top outside the chosen open set. -/
def region (W : Set L) : Set (UniformCone L) :=
  {z | height z < 1} ∪ of '' (W ×ˢ univ)

/-- The resulting subspace. -/
abbrev Space (W : Set L) := ↥(region W)

variable [TopologicalSpace L]

/-- The windows are pairwise disjoint second-countable open sets. -/
structure Windows (W : Set L) where
  /-- The open subset retained over each ordinal. -/
  piece : OmegaOne → Set L
  nonempty : ∀ i, (piece i).Nonempty
  isOpen : ∀ i, IsOpen (piece i)
  disjoint : Pairwise (fun i j ↦ Disjoint (piece i) (piece j))
  small : ∀ i, SecondCountableTopology (piece i)
  cover : (⋃ i, piece i) = W

theorem Windows.open_union {W : Set L} (w : Windows W) : IsOpen W :=
  w.cover ▸ isOpen_iUnion w.isOpen

theorem open_region {W : Set L} (h : IsOpen W) : IsOpen (region W) :=
  (isOpen_lt continuous_height continuous_const).union
    (isOpenEmbedding_of.isOpenMap _ (h.prod isOpen_univ))

/-- The open complement of every closed separable subset has a countable
cover by open convex sets. -/
def CountableGaps (L : Type) [LinearOrder L] [TopologicalSpace L] : Prop :=
  ∀ B : Set L, B.Countable → ∃ V : ℕ → Set L,
    (∀ n, IsOpen (V n)) ∧ (∀ n, OrdConnected (V n)) ∧ (⋃ n, V n) = (closure B)ᶜ

end TopologyByExample.WindowCone
