/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.CurveStack
import TopologyByExample.OpenProblems.Resolved.StackSmallBase
import TopologyByExample.OpenProblems.Resolved.Decomposition
import TopologyByExample.OpenProblems.Resolved.Frames
import TopologyByExample.OpenProblems.Resolved.ThresholdBlock
import TopologyByExample.OpenProblems.Resolved.TrLDim
import Mathlib.Tactic

/-!
# Compact spaces with `dim = 1`, `ind = 2` and arbitrary large inductive dimension

Starting with the interval we repeat the construction of `CurveStack`. Each step increases the
large inductive dimension, and all spaces have small inductive dimension at most two and are
unions of finitely many closed subsets of large inductive dimension at most one. So for each `n`
some closed subset of one of these spaces has large inductive dimension `n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.LargeIndAll

open ClosedUnions Solutions.TbeOp1242

/-- The spaces constructed in finitely many steps. -/
structure Tower (k : ℕ) (S : Type) [TopologicalSpace S] : Prop where
  compact : CompactSpace S
  t2 : T2Space S
  nonempty : Nonempty S
  cover : ∃ (ι : Type) (_ : Finite ι) (C : ι → Set S), (∀ c, IsClosed (C c)) ∧ ⋃ c, C c = univ ∧
    ∀ c, Cut 2 (C c)
  small : SmallInductiveDimLe 2 S
  large : ¬Cut k (univ : Set S)

theorem tower_interval : Tower 1 unitInterval where
  compact := inferInstance
  t2 := inferInstance
  nonempty := inferInstance
  cover := by
    refine ⟨Unit, inferInstance, fun _ ↦ univ, fun _ ↦ isClosed_univ, iUnion_const _, fun _ ↦ ?_⟩
    refine Splits.cut_two_of_small ?_
    exact Decomposition.coveringDimLe_iff_small.1 CircleExtensor.coveringDimLe_interval
  small := smallInductiveDimLe_mono
    (Decomposition.coveringDimLe_iff_small.1 CircleExtensor.coveringDimLe_interval) one_le_two
  large := fun h ↦ by
    have h1 := (Splits.cut_one_iff isClosed_univ).1 h univ subset_rfl isPreconnected_univ
    exact zero_ne_one (h1 (mem_univ (0 : unitInterval)) (mem_univ 1))

theorem Tower.next {k : ℕ} {S : Type} [TopologicalSpace S] (h : Tower k S) :
    ∃ (X : Type) (_ : TopologicalSpace X), Tower (k + 1) X := by
  have := h.compact
  have := h.t2
  have := h.nonempty
  obtain ⟨ι, _, C, h1, h2, h3⟩ := h.cover
  obtain ⟨A, e, IA, IB, hN, hF, hA, hB, hAB, hK⟩ := Curve.exists_stack S h1 h2 h3
  have : Nonempty A.S := ⟨e.symm (Classical.arbitrary S)⟩
  refine ⟨A.Next, inferInstance, inferInstance, inferInstance, ⟨A.bot hK.some⟩, A.exists_cover,
    A.small_next hN ?_, A.not_cut_next hF hA hB hAB fun h4 ↦ h.large ?_⟩
  · exact ThresholdBlock.small_of_isInducing e.isInducing h.small
  · have h5 := Splits.cut_image e.isClosedEmbedding h4
    rwa [image_univ, e.surjective.range_eq] at h5

theorem exists_tower : ∀ k, ∃ (X : Type) (_ : TopologicalSpace X), Tower (k + 1) X
  | 0 => ⟨_, _, tower_interval⟩
  | k + 1 => by
    obtain ⟨X, _, h⟩ := exists_tower k
    exact h.next

/-- A closed subset with a given large inductive dimension. -/
theorem exists_closed {X : Type} [TopologicalSpace X] {n : ℕ} (hn : ¬Cut n (univ : Set X)) :
    ∀ m, Cut (n + 1 + m) (univ : Set X) →
      ∃ Y : Set X, IsClosed Y ∧ Cut (n + 1) Y ∧ ¬Cut n Y := by
  suffices h : ∀ m (Y : Set X), IsClosed Y → ¬Cut n Y → Cut (n + 1 + m) Y →
      ∃ Y : Set X, IsClosed Y ∧ Cut (n + 1) Y ∧ ¬Cut n Y from fun m ↦ h m _ isClosed_univ hn
  intro m
  induction m with
  | zero => exact fun Y hY h h' ↦ ⟨Y, hY, h', h⟩
  | succ m ih =>
    intro Y hY h h'
    by_cases h1 : Cut (n + 1 + m) Y
    · exact ih Y hY h h1
    rw [show n + 1 + m = n + m + 1 by omega] at h1
    have h2 : ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧ ∀ P Q : Set X, IsClosed P →
        IsClosed Q → Y ⊆ P ∪ Q → Disjoint P B → Disjoint Q A → ¬Cut (n + m) (Y ∩ (P ∩ Q)) := by
      by_contra! hc
      exact h1 hc
    obtain ⟨A, B, hA, hB, hAB, h2⟩ := h2
    obtain ⟨P, Q, hP, hQ, hPQ, h3, h4, h5⟩ := h' A B hA hB hAB
    refine ih _ (hY.inter (hP.inter hQ)) (fun h6 ↦ h2 P Q hP hQ hPQ h3 h4 ?_) h5
    exact GeneralPosition.cut_le (Nat.le_add_right _ _) h6

/-- Resolution of 1175: for each `n ≥ 5` there is a compact Hausdorff space with `dim = 1`,
`ind = 2` and `Ind = n`. -/
theorem op1175 : ContinuaAndDimension.CompactDimOneIndTwoLargeIndN := by
  intro n hn
  obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  obtain ⟨X, _, h⟩ := exists_tower n
  have := h.compact
  have := h.t2
  obtain ⟨ι, _, C, h1, h2, h3⟩ := h.cover
  obtain ⟨m, hm⟩ : ∃ m, Cut m (univ : Set X) := by
    obtain ⟨N, ⟨e⟩⟩ := Finite.exists_equiv_fin ι
    have hN : N < 2 ^ N := Nat.lt_two_pow_self
    let Y : Fin (2 ^ N) → Set X := fun i ↦ if h : i.val < N then C (e.symm ⟨i, h⟩) else ∅
    have hY (i) : IsClosed (Y i) ∧ Cut 2 (Y i) := by
      by_cases hi : i.val < N
      · simpa only [Y, dite_eq_left hi] using ⟨h1 _, h3 _⟩
      · simp only [Y, dite_eq_right hi]
        exact ⟨isClosed_empty,
          GeneralPosition.cut_le (Nat.zero_le 2) (show Cut 0 (∅ : Set X) from rfl)⟩
    have h0 : ⋃ i, Y i = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨c, hc⟩ := mem_iUnion.1 (h2.ge (mem_univ x))
      refine mem_iUnion.2 ⟨⟨e c, (e c).isLt.trans hN⟩, ?_⟩
      simpa [Y] using hc
    have h4 := largeInductiveDimLe_of_closed_union N Y h0
      (fun i ↦ (hY i).1) fun i ↦ (cut_succ_iff (hY i).1).1 (hY i).2
    exact ⟨_, (cut_succ_iff isClosed_univ).2
      ((largeInductiveDimLe_congr (Homeomorph.Set.univ X)).2 h4)⟩
  obtain ⟨Y, hY, hY1, hY2⟩ := exists_closed (n := n + 1) h.large m
    (GeneralPosition.cut_le (Nat.le_add_left _ _) hm)
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hY.isCompact
  have hl : ¬LargeInductiveDimLe n Y := fun h4 ↦ hY2 ((cut_succ_iff hY).2 h4)
  have hle {k : ℕ} (hk : k ≤ n) : ¬LargeInductiveDimLe k Y :=
    fun h4 ↦ hl (largeInductiveDimLe_mono h4 hk)
  have hone {T : Type} [TopologicalSpace T] [CompactSpace T] [T2Space T]
      (h4 : Cut 2 (univ : Set T)) : LargeInductiveDimLe 1 T :=
    (largeInductiveDimLe_congr (Homeomorph.Set.univ T)).1 ((cut_succ_iff isClosed_univ).1 h4)
  refine ⟨Y, inferInstance, inferInstance, inferInstance, ?_, fun h4 ↦ ?_, ?_, fun h4 ↦ ?_,
    (cut_succ_iff hY).1 hY1, hl⟩
  · refine DimBasic.coveringDimLe_iff.2 (Frames.coveringDimLe_of_subset_iUnion hY C h1
      (fun x _ ↦ h2.ge (mem_univ x)) fun c ↦ ?_)
    have : CompactSpace (C c) := isCompact_iff_compactSpace.1 (h1 c).isCompact
    exact DimBasic.coveringDimLe_iff.1
      (DimensionGap.coveringDimLe_of_largeInductiveDimLe ((cut_succ_iff (h1 c)).1 (h3 c)))
  · exact hle (Nat.zero_le _) (largeInductiveDimLe_zero_of_coveringDimLe_zero h4)
  · exact ThresholdBlock.small_of_isInducing .subtypeVal h.small
  · exact hle (by omega) (hone (Splits.cut_two_of_small h4))

end TopologyByExample.OpenProblems.Resolved.LargeIndAll
