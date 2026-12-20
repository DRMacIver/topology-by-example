/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.RigidAttachmentOp
public import TopologyByExample.Theorems.CoveringDimCountableSum

/-!
# Dimension of rigid attachments

Using the countable closed sum theorem for covering dimension
(`TopologyByExample.PolishSpaces.coveringDimLe_of_iUnion_isClosed`), the rigid attachment
`RigidAttachment K d` of a metrizable space `K` has covering dimension at most `max n 1` when `K`
has covering dimension at most `n`, and is countable-dimensional when `K` is. Hence the
dimension properties of `K` and of its rigid attachment agree (for `K` with at least two points),
which gives the remaining transfer statements for the rigid-attachment operator.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample.RigidDendriteConstruction

universe u

namespace TopologyByExample


namespace RigidSubtree

open RigidAttachmentsConstruction

/-- The inclusion of the `n`-th subtree in the rigid dendrite (restoring the root coordinate). -/
def toDendrite (n : ℕ) (z : RigidSubtree n) : RigidDendrite :=
  ⟨unshift n z.val, isSubtreePoint_isDendritePoint_unshift z.property⟩

theorem isClosedEmbedding_toDendrite (n : ℕ) : IsClosedEmbedding (toDendrite n) := by
  refine Continuous.isClosedEmbedding ?_ fun a b h ↦ ?_
  · exact ((continuous_unshift n).comp continuous_subtypeVal).subtype_mk _
  · have h' := congrArg Subtype.val h
    apply Subtype.ext
    funext e
    rcases eq_or_ne e 0 with rfl | he
    · rw [isSubtreePoint_coord_zero a.property, isSubtreePoint_coord_zero b.property]
    · have := congrFun h' e
      simpa [toDendrite, unshift, update_of_ne he] using this

/-- The subtrees of the rigid dendrite have covering dimension at most one. -/
theorem coveringDimLe_one (n : ℕ) : CoveringDimLe (RigidSubtree n) 1 :=
  PolishSpaces.coveringDimLe_of_isClosedEmbedding (isClosedEmbedding_toDendrite n)
    RigidDendrite.dimAtMostOneSpace.out

theorem countableDimensionalSpace (n : ℕ) : CountableDimensionalSpace (RigidSubtree n) := by
  have : SecondCountableTopology (RigidSubtree n) :=
    (⟨rfl⟩ : IsInducing (Subtype.val : RigidSubtree n → ℕ → I)).secondCountableTopology
  have : FiniteDimensionalSpace (RigidSubtree n) := ⟨1, coveringDimLe_one n⟩
  exact PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional

end RigidSubtree

namespace RigidAttachment

open RigidAttachmentsConstruction

variable {K : Type u} [TopologicalSpace K] {d : ℕ → K}

theorem isClosedEmbedding_fiberIncl [T2Space K] (n : ℕ) :
    IsClosedEmbedding (fiberIncl (d := d) n) :=
  (continuous_fiberIncl n).isClosedEmbedding (isEmbedding_fiberIncl n).injective

/-- The closed pieces of the attachment space: the base and the attached subtrees. -/
def piece (d : ℕ → K) : ℕ → Set (RigidAttachment K d)
  | 0 => range baseIncl
  | n + 1 => range (fiberIncl n)

theorem isClosed_piece [T2Space K] : ∀ k, IsClosed (piece d k)
  | 0 => isClosedEmbedding_baseIncl.isClosed_range
  | n + 1 => (isClosedEmbedding_fiberIncl n).isClosed_range

omit [TopologicalSpace K] in
theorem mem_piece (x : RigidAttachment K d) : ∃ k, x ∈ piece d k := by
  by_cases h0 : x.val.2 = 0
  · exact ⟨0, x.val.1, Subtype.ext (Prod.ext rfl h0.symm)⟩
  · obtain ⟨n, h1, hsub⟩ := x.property.resolve_left h0
    exact ⟨n + 1, ⟨x.val.2, hsub⟩, Subtype.ext (Prod.ext h1.symm rfl)⟩

omit [TopologicalSpace K] in
theorem iUnion_piece : ⋃ k, piece d k = univ :=
  eq_univ_of_forall fun x ↦ mem_iUnion.2 (mem_piece x)

/-- The attachment space over a normal base of covering dimension at most `n ≥ 1` has covering
dimension at most `n`. -/
theorem coveringDimLe [T2Space K] [NormalSpace (RigidAttachment K d)] {n : ℕ}
    (hK : CoveringDimLe K n) (hn : 1 ≤ n) : CoveringDimLe (RigidAttachment K d) n := by
  refine PolishSpaces.coveringDimLe_of_iUnion_isClosed (piece d) isClosed_piece iUnion_piece ?_
  rintro (_ | k)
  · exact PolishSpaces.coveringDimLe_range isClosedEmbedding_baseIncl.isEmbedding hK
  · exact PolishSpaces.coveringDimLe_range (isEmbedding_fiberIncl k)
      ((RigidSubtree.coveringDimLe_one k).mono hn)

/-- The attachment space over a metrizable base is normal. -/
theorem normalSpace [MetrizableSpace K] : NormalSpace (RigidAttachment K d) := by
  have := metrizableSpace (K := K) (d := d)
  let := metrizableSpaceMetric (RigidAttachment K d)
  infer_instance

/-- The attachment space over a metrizable base of covering dimension at most one has covering
dimension at most one. -/
theorem dimAtMostOneSpace [MetrizableSpace K] [DimAtMostOneSpace K] :
    DimAtMostOneSpace (RigidAttachment K d) :=
  have := normalSpace (K := K) (d := d)
  ⟨coveringDimLe DimAtMostOneSpace.out le_rfl⟩

/-- The attachment space over a finite-dimensional metrizable base is finite-dimensional. -/
theorem finiteDimensionalSpace_of_metrizableSpace [MetrizableSpace K] [FiniteDimensionalSpace K] :
    FiniteDimensionalSpace (RigidAttachment K d) := by
  have := normalSpace (K := K) (d := d)
  obtain ⟨m, hm⟩ := FiniteDimensionalSpace.out (X := K)
  exact ⟨max m 1, coveringDimLe (hm.mono (le_max_left _ _)) (le_max_right _ _)⟩

/-- The attachment space over a countable-dimensional base is countable-dimensional. -/
theorem countableDimensionalSpace [CountableDimensionalSpace K] :
    CountableDimensionalSpace (RigidAttachment K d) := by
  obtain ⟨A, hAcov, hAzd⟩ := CountableDimensionalSpace.out (X := K)
  choose B hBcov hBzd using fun n ↦ (RigidSubtree.countableDimensionalSpace n).out
  let C : ℕ ⊕ ℕ × ℕ → Set (RigidAttachment K d) :=
    Sum.elim (fun j ↦ baseIncl '' A j) fun p ↦ fiberIncl p.1 '' B p.1 p.2
  have hC : ∀ c, ZeroDimensionalSpace (C c) := by
    rintro (j | ⟨n, j⟩)
    · have := hAzd j
      exact PolishSpaces.zeroDimensionalSpace_image_of_isEmbedding
        isClosedEmbedding_baseIncl.isEmbedding
    · have := hBzd n j
      exact PolishSpaces.zeroDimensionalSpace_image_of_isEmbedding (isEmbedding_fiberIncl n)
  have hCcov : ∀ x, ∃ c, x ∈ C c := by
    intro x
    obtain ⟨k, hk⟩ := mem_piece x
    rcases k with _ | n
    · obtain ⟨y, rfl⟩ := hk
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hAcov ▸ mem_univ y)
      exact ⟨Sum.inl j, y, hj, rfl⟩
    · obtain ⟨z, rfl⟩ := hk
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hBcov n ▸ mem_univ z)
      exact ⟨Sum.inr (n, j), z, hj, rfl⟩
  let e : ℕ ≃ ℕ ⊕ ℕ × ℕ := (Denumerable.eqv (ℕ ⊕ ℕ × ℕ)).symm
  refine ⟨⟨fun k ↦ C (e k), eq_univ_of_forall fun x ↦ ?_, fun k ↦ hC (e k)⟩⟩
  obtain ⟨c, hc⟩ := hCcov x
  exact mem_iUnion.2 ⟨e.symm c, by simpa using hc⟩

end RigidAttachment

namespace RigidAttachmentOp

variable {K : Type u} [TopologicalSpace K]

/-- Covering dimension at most one transfers to the rigid attachment. -/
theorem dimAtMostOne_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → DimAtMostOneSpace K →
      Subsingleton K ∨ DimAtMostOneSpace (RigidAttachmentOp K) := by
  intro _ _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ DimAtMostOneSpace Y).2 RigidAttachment.dimAtMostOneSpace)

/-- Finite-dimensionality transfers to the rigid attachment. -/
theorem finiteDimensional_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → FiniteDimensionalSpace K →
      Subsingleton K ∨ FiniteDimensionalSpace (RigidAttachmentOp K) := by
  intro _ _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ FiniteDimensionalSpace Y).2
      RigidAttachment.finiteDimensionalSpace_of_metrizableSpace)

/-- Countable-dimensionality transfers to the rigid attachment. -/
theorem countableDimensional_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → CountableDimensionalSpace K →
      Subsingleton K ∨ CountableDimensionalSpace (RigidAttachmentOp K) := by
  intro _ _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ CountableDimensionalSpace Y).2
      RigidAttachment.countableDimensionalSpace)

end RigidAttachmentOp

end TopologyByExample
