/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.PartialModels
public import TopologyByExample.OpenProblems.Solutions.DimensionSum.CountableSum
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic

/-!
# Covering dimension of a union of compact matchings

A closed matching between compact Hausdorff spaces is homeomorphic to each of its
coordinate projections. In a metrizable output model, the countable union of these
projections inherits the dimension bound of the input model by the closed sum theorem.
This suffices for the Stone–Čech refinement argument when the union contains the images
of all points of the original output space.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions
open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions Solutions.TbeOp1242 CpDimensionQuotients
namespace TopologyByExample.OpenProblems.Solutions.CoordinateDim0015

/-- The union of the images of countably many closed matchings into a compact space of
covering dimension at most `n` has covering dimension at most `n`, provided the target
is compact metrizable. Points outside the union play no role. -/
theorem realization_dim {K L J : Type} [TopologicalSpace K] [TopologicalSpace L]
    [CompactSpace K] [T2Space K] [CompactSpace L] [MetrizableSpace L]
    [Countable J] [Nonempty J] {n : ℕ} (hd : CoveringDimLe n K)
    (R : J → Set (L × K)) (cl : ∀ j, IsClosed (R j))
    (left : ∀ j l x y, (l, x) ∈ R j → (l, y) ∈ R j → x = y)
    (right : ∀ j x s t, (s, x) ∈ R j → (t, x) ∈ R j → s = t) :
    CoveringDimLe n (⋃ j, Prod.fst '' R j : Set L) := by
  classical
  let D := ⋃ j, Prod.fst '' R j
  obtain ⟨a, onto⟩ := exists_surjective_nat J
  have compact (i : ℕ) : CompactSpace (R (a i)) := isCompact_iff_compactSpace.mp (cl _).isCompact
  let p (i : ℕ) (z : R (a i)) : D := ⟨z.val.1, mem_iUnion.mpr ⟨a i, z.val, z.prop, rfl⟩⟩
  let q (i : ℕ) (z : R (a i)) := z.val.2
  have hp (i) : IsClosedEmbedding (p i) := by
    apply ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).isClosedEmbedding
    rintro ⟨⟨l, x⟩, hx⟩ ⟨⟨l', x'⟩, hx'⟩ h
    obtain rfl : l = l' := congrArg Subtype.val h
    exact Subtype.ext (Prod.ext rfl (left _ _ _ _ hx hx'))
  have hq (i) : IsClosedEmbedding (q i) := by
    apply (continuous_snd.comp continuous_subtypeVal).isClosedEmbedding
    rintro ⟨⟨l, x⟩, hx⟩ ⟨⟨l', x'⟩, hx'⟩ h
    change x = x' at h
    subst x'
    exact Subtype.ext (Prod.ext (right _ _ _ _ hx hx') rfl)
  apply DimensionSum.coveringDimLe_of_closed_cover (fun i ↦ range (p i))
    (fun i ↦ (hp i).isClosed_range)
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨j, ⟨l, x⟩, hx, hl⟩ := mem_iUnion.mp z.prop
    obtain ⟨i, rfl⟩ := onto j
    exact mem_iUnion.mpr ⟨i, ⟨(l, x), hx⟩, Subtype.ext hl⟩
  · intro i
    exact coveringDimLe_of_homeomorph
      ((hq i).isEmbedding.toHomeomorph.symm.trans (hp i).isEmbedding.toHomeomorph)
      (coveringDimLe_subspace_of_isClosed hd (hq i).isClosed_range)

/-- Countable compact matchings covering all actual output points imply the cozero
dimension bound. -/
theorem sufficient_matchings {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}
    (M : ∀ S : Set (CpSpace (StoneCech Y)), S.Finite →
      ∃ (A : Set (CpSpace (StoneCech X))) (B : Set (CpSpace (StoneCech Y))),
        B.Countable ∧ S ⊆ B ∧ CoveringDimLe n (Image A) ∧
        ∃ R : ℕ → Set (Image B × Image A), (∀ j, IsClosed (R j)) ∧
          (∀ j l x y, (l, x) ∈ R j → (l, y) ∈ R j → x = y) ∧
          (∀ j x s t, (s, x) ∈ R j → (t, x) ∈ R j → s = t) ∧
          (∀ y : Y, ∃ j x, (project B (stoneCechUnit y), x) ∈ R j)) : CozeroCoveringDimLe n Y := by
  apply cozeroDim_of_partial_models
  intro S hS
  obtain ⟨A, B, hb, sub, hd, R, cl, left, right, covered⟩ := M S hS
  have : Countable B := hb.to_subtype
  have : MetrizableSpace (Image B) := modelMetric B
  refine ⟨B, ⋃ j, Prod.fst '' R j, sub, fun y ↦ ?_, inferInstance,
    realization_dim hd R cl left right⟩
  obtain ⟨j, x, h⟩ := covered y
  exact mem_iUnion.mpr ⟨j, (_, x), h, rfl⟩

end TopologyByExample.OpenProblems.Solutions.CoordinateDim0015
