/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFan
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PiBases

/-!
# The punctured star and its dimension

The punctured star is the product of a punctured arm with the
discrete index set. Its dimension bounds pass to the whole star
with an allowance of one for the centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.IndependentProjection.Fan

open Space PolishSpaces

variable {ι X : Type} {F : Filter ι} {P : Set X} {o : X}

/-- The sum of all the punctured arms, away from the centre. -/
@[expose] def away (p : WithDiscreteTopology ι × {x : X // x ≠ o}) : Space F P o :=
  pt p.1.ofTopology p.2

/-- These points account for the whole complement of the hub. -/
theorem cover (z : Space F P o) : z = hub ∨ z ∈ range away := by
  cases z with
  | hub => exact .inl rfl
  | pt i y => exact .inr ⟨(WithTopology.toTopology ⊥ i, y), rfl⟩

variable [TopologicalSpace X] [T1Space X]

/-- The topology off the hub is independent of the filter. -/
theorem away_open : IsOpenEmbedding (away : _ → Space F P o) := by
  have hi : Function.Injective (away : _ → Space F P o) := by
    rintro ⟨i, y⟩ ⟨j, z⟩ he
    exact Prod.ext (congrArg (WithTopology.toTopology ⊥) (pt.inj he).1) (pt.inj he).2
  have hc : Continuous (away : _ → Space F P o) := by
    rw [continuous_prod_of_discrete_left]
    intro i
    refine ((continuous_arm i.ofTopology).comp continuous_subtypeVal).congr ?_
    intro y
    exact arm_ne _ y.prop
  refine .of_continuous_injective_isOpenMap hc hi ?_
  intro U hu
  let V (i : WithDiscreteTopology ι) := Prod.mk i ⁻¹' U
  have he : away '' U = ⋃ i, (arm i.ofTopology : X → Space F P o) '' (Subtype.val '' V i) := by
    ext z
    constructor
    · rintro ⟨⟨i, y⟩, hy, rfl⟩
      exact mem_iUnion.mpr ⟨i, y, ⟨y, hy, rfl⟩, arm_ne _ y.prop⟩
    intro hz
    obtain ⟨i, _, ⟨y, hy, rfl⟩, rfl⟩ := mem_iUnion.mp hz
    exact ⟨(i, y), hy, (arm_ne _ y.prop).symm⟩
  rw [he]
  apply isOpen_iUnion
  intro i
  refine open_arm _ (isOpen_compl_singleton.isOpenMap_subtypeVal _
    (hu.preimage (continuous_const.prodMk continuous_id))) ?_
  rintro ⟨y, _, he⟩
  exact y.prop he

/-- A uniform bound on all the punctured arms suffices. -/
theorem dim [FiniteDimensionalSpace {x : X // x ≠ o}] :
    FiniteDimensionalSpace (Space F P o) := by
  obtain ⟨n, hn⟩ := (prod_finiteDimensional_of_discrete (X := WithDiscreteTopology ι)
    (Y := {x : X // x ≠ o})).out
  exact ⟨_, CoveringDimLe.of_openEmbedding_finite_remainder away_open
    (finite_singleton hub) cover hn⟩

/-- A countable-dimensional punctured arm gives a countable-dimensional star. -/
theorem countableDim [CountableDimensionalSpace {x : X // x ≠ o}] :
    CountableDimensionalSpace (Space F P o) := by
  have : CountableDimensionalSpace (WithDiscreteTopology ι) := zeroDimensional_countableDimensional
  exact (countableDimensional_iff_of_extra_point away_open.isEmbedding hub cover).mpr
    prod_countableDimensional

/-- One arm witnesses countable local π-character at the hub. -/
theorem pi [Nonempty ι] [Nontrivial X] [ConnectedSpace X] [FirstCountableTopology X] :
    CountablePiCharacter (Space F P o) := by
  have := CountablePiCharacter.of_first (X := X)
  constructor
  intro z
  obtain ⟨i, y, rfl⟩ := covered z
  exact Tag.pi_at (continuous_arm i) o (dense_compl_singleton o) (fun _ ↦ open_arm i) y

end TopologyByExample.IndependentProjection.Fan
