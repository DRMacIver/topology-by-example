/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Solutions.CpIntervalSquare.Matching
public import TopologyByExample.OpenProblems.Solutions.DimensionSum.CountableSum
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Covering dimension is preserved by t-equivalence of compact metrizable spaces

We answer the compact metrizable case of Arhangel'skii's dimension question, recorded in
Roman Pol's chapter of *Open Problems in Topology* (1990), Question 11.1. A continuous right
inverse between the pointwise function spaces produces countably many closed matchings.
Each is homeomorphic to both of its compact coordinate projections. The closed-subspace
and countable closed sum theorems for covering dimension transfer each dimension bound
from the input base to the output base. A homeomorphism gives the reverse inequality as well.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0056

open CpIntervalSquare TbeOp1242

/-- The output of a pointwise function space with a continuous section admits a
countable closed cover by spaces homeomorphic to closed subspaces of the input
base. Compactness makes the projections of the closed matchings embeddings. -/
theorem closed_copy_cover {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T35Space X] [T35Space Y]
    [SeparableSpace C(X, ℝ)] [SeparableSpace C(Y, ℝ)]
    (H : CpSpace X → CpSpace Y) (hH : Continuous H)
    (G : CpSpace Y → CpSpace X) (hG : Continuous G) (hs : RightInverse G H) :
    ∃ K : ℕ → Set Y, (∀ i, IsClosed (K i)) ∧ (⋃ i, K i) = univ ∧
      ∀ i, ∃ F : Set X, IsClosed F ∧ Nonempty (F ≃ₜ K i) := by
  classical
  obtain ⟨R, hcl, hfirst, hsecond, hcov⟩ := closed_matching_cover H hH G hG hs
  obtain ⟨φ, hφ⟩ := exists_surjective_nat (Code × ℕ × Code)
  let p (i : ℕ) (z : R (φ i)) := z.val.1
  let q (i : ℕ) (z : R (φ i)) := z.val.2
  have compact (i : ℕ) : CompactSpace (R (φ i)) := isCompact_iff_compactSpace.mp (hcl _).isCompact
  have hp (i : ℕ) : IsClosedEmbedding (p i) := by
    apply (continuous_fst.comp continuous_subtypeVal).isClosedEmbedding
    rintro ⟨⟨y, x⟩, hz⟩ ⟨⟨y', x'⟩, hz'⟩ hy
    change y = y' at hy
    subst y'
    exact Subtype.ext (Prod.ext rfl (hfirst _ y x x' hz hz'))
  have hq (i : ℕ) : IsClosedEmbedding (q i) := by
    apply (continuous_snd.comp continuous_subtypeVal).isClosedEmbedding
    rintro ⟨⟨y, x⟩, hz⟩ ⟨⟨y', x'⟩, hz'⟩ hx
    change x = x' at hx
    subst x'
    exact Subtype.ext (Prod.ext (hsecond _ x y y' hz hz') rfl)
  refine ⟨fun i ↦ range (p i), fun i ↦ (hp i).isClosed_range, ?_, fun i ↦
    ⟨range (q i), (hq i).isClosed_range,
      ⟨(hq i).isEmbedding.toHomeomorph.symm.trans (hp i).isEmbedding.toHomeomorph⟩⟩⟩
  apply eq_univ_of_forall
  intro y
  obtain ⟨j, x, h⟩ := hcov y
  obtain ⟨i, rfl⟩ := hφ j
  exact mem_iUnion.mpr ⟨i, ⟨⟨(y, x), h⟩, rfl⟩⟩

/-- A continuous section implies the output base satisfies each finite covering
dimension bound satisfied by the input base. -/
theorem dim_of_section {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T35Space X] [T35Space Y]
    [SeparableSpace C(X, ℝ)] [SeparableSpace C(Y, ℝ)] {n : ℕ}
    (H : CpSpace X → CpSpace Y) (hH : Continuous H)
    (G : CpSpace Y → CpSpace X) (hG : Continuous G) (hs : RightInverse G H)
    (hx : CoveringDimLe n X) : CoveringDimLe n Y := by
  obtain ⟨K, hK, hc, hF⟩ := closed_copy_cover H hH G hG hs
  apply DimensionSum.coveringDimLe_of_closed_cover K hK hc
  intro i
  obtain ⟨F, hcl, ⟨e⟩⟩ := hF i
  exact coveringDimLe_of_homeomorph e (coveringDimLe_subspace_of_isClosed hx hcl)

/-- Compact metrizable spaces with homeomorphic pointwise function spaces have equal
covering dimension. -/
theorem proved : ContinuaAndDimension.TEquivalencePreservesDimCompacta := by
  rintro X Y _ _ cX mX cY mY ⟨h⟩ n
  exact ⟨dim_of_section h h.continuous h.symm h.symm.continuous h.apply_symm_apply,
    dim_of_section h.symm h.symm.continuous h h.continuous h.symm_apply_apply⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0056
