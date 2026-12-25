/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.UnitInterval
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.CrookedCover
import TopologyByExample.OpenProblems.Resolved.Krasinkiewicz
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.Consolidated.Deep
import Mathlib.Tactic

/-!
# The complement of countably many disjoint closed sets in a cube

Let `R 0, R 1, …` be pairwise disjoint closed subsets of the cube of dimension `m + 2`, and let two
opposite faces of the cube be contained in `R 0` and in `R 1`. Then the covering dimension of the
complement of the union of all `R i` is greater than `m`. Otherwise the other `m + 1` pairs of
opposite faces have partitions whose intersection `K` is contained in the union. By Alexandroff's
theorem on essential partitions a component of `K` meets both faces, and it is covered by the
sets `R i`, in contradiction to Sierpiński's theorem on continua.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Ribbon

open PolishSpaces

/-- If no subcontinuum of `K` joins two closed sets, then a partition between them avoids `K`. -/
theorem exists_partition_disjoint {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {K A B : Set X} (hK : IsClosed K) (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (h : ∀ C ⊆ K, IsCompact C → IsPreconnected C → (C ∩ A).Nonempty → (C ∩ B).Nonempty → False) :
    ∃ L : Set X, IsPartitionBetween L A B ∧ Disjoint K L := by
  obtain ⟨G, hGK, hG, hG', hPG, hGB⟩ := CrookedCover.exists_isClosed (P := K ∩ A) (Q := B) hK
    (hK.inter hA) hB inter_subset_left fun C hC hc hp h1 h2 ↦
      let ⟨x, hx, hxK, hxA⟩ := h1
      h C hC hc hp ⟨x, hx, hxA⟩ h2
  have hd : Disjoint (G ∪ A) (K \ G ∪ B) := by
    refine disjoint_left.2 ?_
    rintro x (h1 | h1) (h2 | h2)
    · exact h2.2 h1
    · exact disjoint_left.1 hGB h1 h2
    · exact h2.2 (hPG ⟨h2.1, h1⟩)
    · exact disjoint_left.1 hAB h1 h2
  obtain ⟨U, V, hU, hV, hGU, hKV, hUV⟩ := normal_separation (hG.union hA) (hG'.union hB) hd
  refine ⟨(U ∪ V)ᶜ, ⟨(hU.union hV).isClosed_compl, U, V, hU, hV, hUV,
    subset_union_right.trans hGU, subset_union_right.trans hKV, (compl_compl _).symm⟩, ?_⟩
  refine disjoint_compl_right_iff_subset.2 fun x hx ↦ ?_
  by_cases hxG : x ∈ G
  · exact Or.inl (hGU (Or.inl hxG))
  · exact Or.inr (hKV (Or.inl ⟨hx, hxG⟩))

variable {m : ℕ}

private theorem isClosed_face (i : Fin (m + 2)) (c : unitInterval) :
    IsClosed {y : Fin (m + 2) → unitInterval | y i = c} :=
  isClosed_eq (continuous_apply i) continuous_const

private theorem disjoint_face (i : Fin (m + 2)) :
    Disjoint {y : Fin (m + 2) → unitInterval | y i = 0} {y | y i = 1} :=
  disjoint_left.2 fun y h1 h2 ↦ zero_ne_one ((show y i = 0 from h1).symm.trans h2)

/-- Partitions between the first `m + 1` pairs of faces whose intersection avoids a set of
dimension at most `m`. -/
theorem exists_partitions {S : Set (Fin (m + 2) → unitInterval)} (hS : CoveringDimLe m S) :
    ∃ L : Fin (m + 1) → Set (Fin (m + 2) → unitInterval),
      (∀ i, IsPartitionBetween (L i) {y | y i.castSucc = 0} {y | y i.castSucc = 1}) ∧
        (⋂ i, L i) ⊆ Sᶜ := by
  have hco : ∀ i : Fin (m + 2), Continuous fun y : Fin (m + 2) → unitInterval ↦ (y i : ℝ) :=
    fun i ↦ continuous_subtypeVal.comp (continuous_apply i)
  let lo : Fin (m + 2) → Set (Fin (m + 2) → unitInterval) := fun i ↦ {y | (y i : ℝ) ≤ 1 / 4}
  let hi : Fin (m + 2) → Set (Fin (m + 2) → unitInterval) := fun i ↦ {y | 3 / 4 ≤ (y i : ℝ)}
  obtain ⟨P, hP, hPe⟩ :=
    OpenProblems.Solutions.Deep1PolishHighDimTD.exists_empty_iInter_partitions_of_coveringDimLe
      (DimBasic.coveringDimLe_iff.1 hS)
      (fun i ↦ Subtype.val ⁻¹' lo i.castSucc) (fun i ↦ Subtype.val ⁻¹' hi i.castSucc)
      (fun i ↦ ⟨(isClosed_le (hco _) continuous_const).preimage continuous_subtypeVal,
        (isClosed_le continuous_const (hco _)).preimage continuous_subtypeVal,
        disjoint_left.2 fun x h1 h2 ↦ by
          have h1' : (x.val i.castSucc : ℝ) ≤ 1 / 4 := h1
          have h2' : 3 / 4 ≤ (x.val i.castSucc : ℝ) := h2
          linarith⟩)
  have hL : ∀ i : Fin (m + 1), ∃ L : Set (Fin (m + 2) → unitInterval),
      IsPartitionBetween L {y | y i.castSucc = 0} {y | y i.castSucc = 1} ∧
        (Subtype.val ⁻¹' L : Set S) ⊆ P i := fun i ↦
    WobblingLines.exists_partition_extension (N₀ := {y | (y i.castSucc : ℝ) < 1 / 4})
      (N₁ := {y | 3 / 4 < (y i.castSucc : ℝ)}) (isClosed_face _ _) (isClosed_face _ _)
      (isOpen_lt (hco _) continuous_const) (isOpen_lt continuous_const (hco _))
      (fun y hy ↦ by
        have : y i.castSucc = 0 := hy
        change (y i.castSucc : ℝ) < 1 / 4
        rw [this]; norm_num)
      (fun y hy ↦ by
        have : y i.castSucc = 1 := hy
        change 3 / 4 < (y i.castSucc : ℝ)
        rw [this]; norm_num)
      (fun y hy ↦ le_of_lt (show (y i.castSucc : ℝ) < 1 / 4 from hy))
      (fun y hy ↦ le_of_lt (show 3 / 4 < (y i.castSucc : ℝ) from hy))
      (disjoint_face _) (hP i)
  choose L hLp hLP using hL
  refine ⟨L, hLp, fun y hy hyS ↦ ?_⟩
  have hmem : (⟨y, hyS⟩ : S) ∈ ⋂ i, P i := mem_iInter.2 fun i ↦ hLP i (mem_iInter.1 hy i)
  rw [hPe] at hmem
  exact hmem

/-- If two opposite faces of a cube lie in two members of a countable family of disjoint closed
sets, then the complement of the union has codimension at most one. -/
theorem not_coveringDimLe {R : ℕ → Set (Fin (m + 2) → unitInterval)} (hR : ∀ i, IsClosed (R i))
    (hd : Pairwise (Function.onFun Disjoint R)) {a b : ℕ} (hab : a ≠ b)
    (h0 : {y | y (Fin.last (m + 1)) = 0} ⊆ R a) (h1 : {y | y (Fin.last (m + 1)) = 1} ⊆ R b) :
    ¬ CoveringDimLe m ↥(⋃ i, R i)ᶜ := by
  intro hdim
  obtain ⟨L, hL, hLR⟩ := exists_partitions hdim
  rw [compl_compl] at hLR
  obtain ⟨M, hM, hMd⟩ := exists_partition_disjoint (isClosed_iInter fun i ↦ (hL i).1)
    (isClosed_face (Fin.last (m + 1)) 0) (isClosed_face _ 1) (disjoint_face _)
    fun C hC hc hp ⟨x, hx, hx0⟩ ⟨y, hy, hy1⟩ ↦
      hab (hp.subsingleton_setOf_inter_nonempty hR hd hc (hC.trans hLR)
        ⟨x, hx, h0 hx0⟩ ⟨y, hy, h1 hy1⟩)
  obtain ⟨y, hy⟩ := cube_partition_nonempty_iInter (m + 2)
    (Fin.snoc (α := fun _ ↦ Set (Fin (m + 2) → unitInterval)) L M) fun i ↦ by
      refine Fin.lastCases ?_ (fun i ↦ ?_) i
      · rw [Fin.snoc_last]
        exact hM
      · rw [Fin.snoc_castSucc]
        exact hL i
  rw [mem_iInter] at hy
  refine disjoint_left.1 hMd (mem_iInter.2 fun i ↦ ?_) (?_ : y ∈ M)
  · have := hy i.castSucc
    rwa [Fin.snoc_castSucc] at this
  · have := hy (Fin.last (m + 1))
    rwa [Fin.snoc_last] at this

end TopologyByExample.OpenProblems.Resolved.Ribbon
