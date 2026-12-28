/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBairePieces
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.SharedExtension
public import TopologyByExample.Theorems.FiniteLeafExtension
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Operators.DiscreteTailExtension
public import TopologyByExample.Operators.DuplicateDensity
public import TopologyByExample.Operators.LindelofExtension
public import TopologyByExample.Operators.SparseTwin001
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Operators.DuplicateTransfers
import Mathlib.Tactic.TypeStar

/-!
# Complete Baireness and Cantor copies in point extensions

We can adjoin isolated points or one closed point. In the Alexandroff
duplicate the isolated outer points also allow a simple sufficient condition
for the almost P property over homogeneous spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace PrivateExtension

private theorem outside (z : PrivateExtension X) (hz : z ∉ range base) : IsOpen {z} := by
  cases z with
  | base x => exact (hz (mem_range_self _)).elim
  | leaf x i => exact open_leaf x i

/-- Complete Baireness of the private extension. -/
theorem completelyBaire_iff : CompletelyBaire (PrivateExtension X) ↔ CompletelyBaire X :=
  CompletelyBaire.iff_isolated_complement embedding outside

/-- Cantor copies in the private extension. -/
theorem containsCantor_iff : ContainsCantorSet (PrivateExtension X) ↔ ContainsCantorSet X :=
  ContainsCantorSet.iff_isolated_complement embedding.isEmbedding outside

end PrivateExtension

namespace SharedExtension

private theorem outside (z : SharedExtension X) (hz : z ∉ range base) : IsOpen {z} := by
  cases z with
  | base x => exact (hz (mem_range_self _)).elim
  | leaf x => exact open_leaf x
  | hub n => exact open_hub n

/-- Complete Baireness of the shared extension. -/
theorem completelyBaire_iff : CompletelyBaire (SharedExtension X) ↔ CompletelyBaire X :=
  CompletelyBaire.iff_isolated_complement embedding outside

/-- Cantor copies in the shared extension. -/
theorem containsCantor_iff : ContainsCantorSet (SharedExtension X) ↔ ContainsCantorSet X :=
  ContainsCantorSet.iff_isolated_complement embedding.isEmbedding outside

end SharedExtension

namespace FiniteLeafExtension

private theorem outside (z : FiniteLeafExtension X) (hz : z ∉ range base) : IsOpen {z} := by
  cases z with
  | base x => exact (hz (mem_range_self _)).elim
  | leaf p => exact (clopen_leaf p).isOpen

/-- Complete Baireness of the finite leaf extension. -/
theorem completelyBaire_iff : CompletelyBaire (FiniteLeafExtension X) ↔ CompletelyBaire X :=
  CompletelyBaire.iff_isolated_complement embedding outside

/-- Cantor copies in the finite leaf extension. -/
theorem containsCantor_iff : ContainsCantorSet (FiniteLeafExtension X) ↔ ContainsCantorSet X :=
  ContainsCantorSet.iff_isolated_complement embedding.isEmbedding outside

end FiniteLeafExtension

namespace DiscreteTailExtension

/-- Complete Baireness of the discrete tail extension. -/
theorem completelyBaire_iff : CompletelyBaire (DiscreteTailExtension X) ↔ CompletelyBaire X :=
  CompletelyBaire.iff_isolated_complement embedding open_off_root

/-- Cantor copies in the discrete tail extension. -/
theorem containsCantor_iff : ContainsCantorSet (DiscreteTailExtension X) ↔ ContainsCantorSet X :=
  ContainsCantorSet.iff_isolated_complement embedding.isEmbedding open_off_root

end DiscreteTailExtension

namespace ClosedExtension

private theorem outside (z : ClosedExtension X) (hz : z ∉ range some) : IsOpen {z} := by
  rw [range_some, mem_compl_iff, not_not, mem_singleton_iff] at hz
  exact hz.symm ▸ isOpen_singleton_point

/-- Complete Baireness of the closed extension. -/
theorem completelyBaire_iff : CompletelyBaire (ClosedExtension X) ↔ CompletelyBaire X :=
  CompletelyBaire.iff_isolated_complement isClosedEmbedding_some outside

/-- Cantor copies in the closed extension. -/
theorem containsCantor_iff : ContainsCantorSet (ClosedExtension X) ↔ ContainsCantorSet X :=
  ContainsCantorSet.iff_isolated_complement isClosedEmbedding_some.isEmbedding outside

end ClosedExtension

namespace AlexandroffDuplicate

private theorem outside (z : AlexandroffDuplicate X) (hz : z ∉ range inner) : IsOpen {z} := by
  induction z using AlexandroffDuplicate.induction with
  | inner x => exact (hz (mem_range_self x)).elim
  | outer x => exact isOpen_singleton_outer x

/-- Complete Baireness of the Alexandroff duplicate. -/
theorem completelyBaire_iff : CompletelyBaire (AlexandroffDuplicate X) ↔ CompletelyBaire X :=
  CompletelyBaire.iff_isolated_complement closedInnerEmbedding outside

/-- Cantor copies in the Alexandroff duplicate. -/
theorem containsCantor_iff : ContainsCantorSet (AlexandroffDuplicate X) ↔ ContainsCantorSet X :=
  ContainsCantorSet.iff_isolated_complement closedInnerEmbedding.isEmbedding outside

/-- Over a homogeneous T₁ space, the duplicate is almost P whenever some
point of the original space is not a Gδ. -/
theorem almostP_of_homogeneous [T1Space X] [HomogeneousSpace X] :
    (∀ x : X, IsGδ ({x} : Set X)) ∨ AlmostPSpace (AlexandroffDuplicate X) := by
  refine or_iff_not_imp_left.mpr fun h ↦ almostP_iff_t1.mpr fun x hx ↦ ?_
  exfalso
  apply h
  intro y
  obtain ⟨e, he⟩ := HomogeneousSpace.out y x
  rw [← preimage_image_eq {y} e.injective, image_singleton, he]
  exact hx.preimage e.continuous

end AlexandroffDuplicate

namespace OpenExtension

/-- Complete Baireness of the open extension. -/
theorem completelyBaire_iff : CompletelyBaire (OpenExtension X) ↔ CompletelyBaire X :=
  CompletelyBaire.iff_one_point isOpenEmbedding_some
    (by rw [range_some, compl_compl]; exact subsingleton_singleton)

/-- Cantor copies in the open extension. -/
theorem containsCantor_iff : ContainsCantorSet (OpenExtension X) ↔ ContainsCantorSet X :=
  ContainsCantorSet.iff_one_point isOpenEmbedding_some
    (by rw [range_some, compl_compl]; exact subsingleton_singleton)

end OpenExtension

namespace LindelofExtension

/-- Complete Baireness of the one-point Lindelöf extension. -/
theorem completelyBaire_iff : CompletelyBaire (LindelofExtension X) ↔ CompletelyBaire X :=
  CompletelyBaire.iff_one_point isOpenEmbedding_point
    (by rw [range_point, compl_compl]; exact subsingleton_singleton)

/-- Cantor copies in the one-point Lindelöf extension. -/
theorem containsCantor_iff : ContainsCantorSet (LindelofExtension X) ↔ ContainsCantorSet X :=
  ContainsCantorSet.iff_one_point isOpenEmbedding_point
    (by rw [range_point, compl_compl]; exact subsingleton_singleton)

end LindelofExtension

/-- Complete Baireness of the one-point compactification. -/
theorem CompletelyBaire.onePoint_iff : CompletelyBaire (OnePoint X) ↔ CompletelyBaire X :=
  iff_one_point OnePoint.isOpenEmbedding_coe
    (by rw [OnePoint.compl_range_coe]; exact subsingleton_singleton)

/-- Cantor copies in the one-point compactification. -/
theorem ContainsCantorSet.onePoint_iff : ContainsCantorSet (OnePoint X) ↔ ContainsCantorSet X :=
  iff_one_point OnePoint.isOpenEmbedding_coe
    (by rw [OnePoint.compl_range_coe]; exact subsingleton_singleton)

end TopologyByExample
