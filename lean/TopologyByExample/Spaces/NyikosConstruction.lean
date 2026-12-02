/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosRecursion

/-!
# The recursively constructed Nyikos topology

The final topology is the coherent open union of the completed ordinal blocks.
Its underlying point set is identified with the original ordinal strip. All
stages keep their exact chosen topology, and the local compactness, Hausdorff,
first-countability and zero-dimensionality conclusions follow from the actual
recursive construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

/-- The coherent open family of all actual completed stages. -/
def globalData (E : StripEnumeration) (G : GuessingLadderSystem) :
    CoherentOpenUnion.Data Point OmegaOne where
  stage a := {x | x.1 ≤ a}
  monotone := fun _ _ h _ hx ↦ hx.trans h
  cover := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true, mem_ofPred_eq]
    exact ⟨x.1, le_rfl⟩
  topology a := (stageFamily E G a).topology
  openEmbedding a b h := by
    rcases lt_or_eq_of_le h with hab | rfl
    · exact (stageFamily_good E G b).coherent a hab
    · let : TopologicalSpace (Through a) := (stageFamily E G a).topology
      exact IsOpenEmbedding.id

/-- The final space in the exact block coordinates of the original ordinal strip. -/
def BlockSpace (E : StripEnumeration) (G : GuessingLadderSystem) := (globalData E G).Space

instance (E : StripEnumeration) (G : GuessingLadderSystem) : TopologicalSpace (BlockSpace E G) :=
  inferInstanceAs (TopologicalSpace (globalData E G).Space)

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- The original inclusion of a completed stage into the final space. -/
def stageInclusion (a : OmegaOne) : (stageFamily E G a).Space → BlockSpace E G := Subtype.val

/-- Every completed stage remains an open subspace with its exact chosen topology. -/
theorem isOpenEmbedding_stageInclusion (a : OmegaOne) : IsOpenEmbedding (stageInclusion E G a) :=
  (globalData E G).isOpenEmbedding_inclusion a

/-- First countability holds at every point of the recursively constructed space. -/
instance : FirstCountableTopology (BlockSpace E G) := by
  let (a : OmegaOne) : FirstCountableTopology ((globalData E G).Stage a) :=
    (stageFamily_good E G a).firstCountable
  exact inferInstanceAs (FirstCountableTopology (globalData E G).Space)

/-- The recursively constructed space is Hausdorff. -/
instance : T2Space (BlockSpace E G) := by
  let (a : OmegaOne) : T2Space ((globalData E G).Stage a) :=
    (stageFamily_good E G a).hausdorff
  exact inferInstanceAs (T2Space (globalData E G).Space)

/-- The recursively constructed space is locally compact. -/
instance : LocallyCompactSpace (BlockSpace E G) := by
  let (a : OmegaOne) : T2Space ((globalData E G).Stage a) :=
    (stageFamily_good E G a).hausdorff
  let (a : OmegaOne) : LocallyCompactSpace ((globalData E G).Stage a) :=
    (stageFamily_good E G a).locallyCompact
  exact inferInstanceAs (LocallyCompactSpace (globalData E G).Space)

/-- The recursively constructed space has a clopen basis. -/
instance : ZeroDimensionalSpace (BlockSpace E G) := by
  let (a : OmegaOne) : T2Space ((globalData E G).Stage a) :=
    (stageFamily_good E G a).hausdorff
  let (a : OmegaOne) : LocallyCompactSpace ((globalData E G).Stage a) :=
    (stageFamily_good E G a).locallyCompact
  let (a : OmegaOne) : ZeroDimensionalSpace ((globalData E G).Stage a) :=
    (stageFamily_good E G a).zeroDimensional
  exact inferInstanceAs (ZeroDimensionalSpace (globalData E G).Space)

/-- Every point has a countable open neighbourhood. -/
theorem exists_countable_open_nhds (x : BlockSpace E G) :
    ∃ U : Set (BlockSpace E G), U.Countable ∧ IsOpen U ∧ x ∈ U := by
  let a : OmegaOne := x.1
  let y : (stageFamily E G a).Space := ⟨x, le_rfl⟩
  have : Countable (stageFamily E G a).Space := inferInstanceAs (Countable (Through a))
  exact ⟨range (stageInclusion E G a), countable_range _,
    (isOpenEmbedding_stageInclusion E G a).isOpen_range, ⟨y, rfl⟩⟩

/-- The original ordinal strip has the topology transported from its exact block coordinates. -/
def PhysicalSpace (_E : StripEnumeration) (_G : GuessingLadderSystem) := OrdinalStrip

instance : TopologicalSpace (PhysicalSpace E G) :=
  TopologicalSpace.induced (show PhysicalSpace E G → BlockSpace E G from physicalEquiv.symm)
    inferInstance

/-- Exact identification of the final topology with the original `ω₁ × ℕ` carrier. -/
def physicalHomeomorph : PhysicalSpace E G ≃ₜ BlockSpace E G :=
  Equiv.toHomeomorphOfIsInducing
    (show PhysicalSpace E G ≃ BlockSpace E G from physicalEquiv.symm) ⟨rfl⟩

/-- The original carrier has cardinality exactly `ℵ₁`. -/
theorem cardinal_physicalSpace : Cardinal.mk (PhysicalSpace E G) = ℵ₁ := cardinal_ordinalStrip

/-- The original-carrier construction is first countable. -/
instance : FirstCountableTopology (PhysicalSpace E G) :=
  (physicalHomeomorph E G).isEmbedding.firstCountableTopology

/-- The original-carrier construction is Hausdorff. -/
instance : T2Space (PhysicalSpace E G) := (physicalHomeomorph E G).isEmbedding.t2Space

/-- The original-carrier construction is locally compact. -/
instance : LocallyCompactSpace (PhysicalSpace E G) :=
  (physicalHomeomorph E G).isOpenEmbedding.locallyCompactSpace

/-- The original-carrier construction has a clopen basis. -/
instance : ZeroDimensionalSpace (PhysicalSpace E G) :=
  zeroDimensionalSpace_of_isInducing (physicalHomeomorph E G).isInducing

end TopologyByExample.NyikosDowker
