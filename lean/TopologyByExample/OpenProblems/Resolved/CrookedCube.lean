/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.CubeSlices
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Krasinkiewicz
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.Consolidated.Deep
import Mathlib.Tactic

/-!
# Decreasing sequences of sets in the Hilbert cube

For every sequence of piecewise affine functions with values between `-1 / 2` and `3 / 2` we
construct a decreasing sequence of connected finite unions of convex sets in the Hilbert cube. Each
of them is contained in the set of the points of the preceding one where a zigzag function of a new
coordinate agrees with the given function, and it cuts the preceding one in the direction of the
new coordinate. The first two coordinates are never used, and the theorem on partitions of the cube
shows that the intersection of the sequence has covering dimension greater than one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.ConvexPieces

open PolishSpaces

/-- The coordinate which is used in the step `j`, if the function of the step `k` depends on the
first `d k` coordinates. -/
def height (d : ℕ → ℕ) : ℕ → ℕ
  | 0 => d 0 + 2
  | j + 1 => height d j + d (j + 1) + 1

theorem two_le_height (d : ℕ → ℕ) (j : ℕ) : 2 ≤ height d j := by
  induction j with
  | zero => simp [height]
  | succ j ih => simp only [height]; omega

theorem lt_height (d : ℕ → ℕ) (j : ℕ) : d j < height d j := by
  cases j with
  | zero => simp [height]
  | succ j => simp only [height]; omega

/-- The members of the sequence. -/
structure IsStage (N : ℕ) (K : Set Q) : Prop where
  polyhedral : IsPolyhedral N K
  preconnected : IsPreconnected K
  nonempty : K.Nonempty
  essential : Essential N K

/-- The relation between a member of the sequence and the next one. -/
structure IsStep (n : ℕ) (v : Q → ℝ) (K K' : Set Q) : Prop where
  subset : K' ⊆ K
  cuts : CutsIn n K K'
  zig_eq : ∀ x ∈ K', zig (x n) = v x

/-- The sequence exists for all piecewise affine functions with values between `-1 / 2` and
`3 / 2`. -/
theorem exists_tower {v : ℕ → Q → ℝ} {d : ℕ → ℕ} (hv : ∀ j, IsPiecewise (d j) (v j))
    (hv0 : ∀ j x, -(1 / 2) < v j x) (hv1 : ∀ j x, v j x < 3 / 2) :
    ∃ K : ℕ → Set Q, (∀ j, IsStage (height d j) (K j)) ∧
      ∀ j, IsStep (height d j) (v j) (K j) (K (j + 1)) := by
  have hstep : ∀ (j : ℕ) (K : {K : Set Q // IsStage (height d j) K}),
      ∃ K' : {K : Set Q // IsStage (height d (j + 1)) K},
        IsStep (height d j) (v j) K.val K'.val := fun j ⟨K, hK⟩ ↦ by
    obtain ⟨K', h1, h2, h3, h4, h5, h6⟩ := exists_next le_rfl hK.polyhedral hK.preconnected
      hK.nonempty ((hv j).mono (lt_height d j).le) (hv0 j) (hv1 j)
    have hle : height d j + 1 ≤ height d (j + 1) := by
      simp only [height]
      omega
    exact ⟨⟨K', h2.mono hle, h3, h4, (h5.essential le_rfl (two_le_height d j) hK.polyhedral.free
      hK.polyhedral.isClosed hK.essential).mono hle⟩, h1, h5, h6⟩
  choose f hf using hstep
  let K : ∀ j, {K : Set Q // IsStage (height d j) K} := fun j ↦
    Nat.rec ⟨univ, isPolyhedral_univ.mono (Nat.zero_le _),
      (show IsConvex univ from fun _ _ _ _ _ ↦ mem_univ _).isPreconnected, univ_nonempty,
      essential_univ.mono (Nat.zero_le _)⟩ (fun j K ↦ f j K) j
  exact ⟨fun j ↦ (K j).val, fun j ↦ (K j).property, fun j ↦ hf j (K j)⟩

/-- Partitions of the Hilbert cube between all pairs of opposite faces have a common point. -/
theorem exists_mem_partitions {S : ℕ → Set Q}
    (hS : ∀ i, IsPartitionBetween (S i) {x | x i = 0} {x | x i = 1}) : (⋂ i, S i).Nonempty := by
  by_contra hne
  rw [not_nonempty_iff_eq_empty] at hne
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subfamily_closed S (fun n ↦ (hS n).1)
    (by rw [hne]; exact disjoint_empty _)
  let N : ℕ := s.sup id + 1
  let e : (Fin N → unitInterval) → Q := fun y i ↦ if h : i < N then y ⟨i, h⟩ else 0
  have he : Continuous e := continuous_pi fun i ↦ by
    by_cases h : i < N
    · simp only [e, h, dite_true]
      exact continuous_apply _
    · simp only [e, h, dite_false]
      exact continuous_const
  have hei : ∀ y (i : Fin N), e y i = y i := fun y i ↦ by simp [e]
  obtain ⟨y, hy⟩ := cube_partition_nonempty_iInter N (fun i ↦ e ⁻¹' S i) fun i ↦ by
    obtain ⟨h1, U, V, hU, hV, hUV, h2, h3, h4⟩ := hS i
    refine ⟨h1.preimage he, e ⁻¹' U, e ⁻¹' V, hU.preimage he, hV.preimage he, hUV.preimage e,
      fun y hy ↦ h2 ((hei y i).trans hy), fun y hy ↦ h3 ((hei y i).trans hy), ?_⟩
    rw [← preimage_union, h4, preimage_compl]
  refine disjoint_left.1 hs (mem_univ (e y)) (mem_iInter₂.2 fun i hi ↦ ?_)
  exact mem_iInter.1 hy ⟨i, Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)⟩

/-- If every neighbourhood of `X` contains an intersection of partitions of the cube in the
directions from `2` on, then the dimension of `X` is greater than one. -/
theorem not_coveringDimLe_one {X : Set Q} (h : ∀ O : Set Q, IsOpen O → X ⊆ O →
    ∃ N, ∃ S : ℕ → Set Q, (∀ i, IsPartitionBetween (S i) {x | x i = 0} {x | x i = 1}) ∧
      (⋂ i ∈ Ico 2 N, S i) ⊆ O) : ¬ CoveringDimLe 1 X := by
  classical
  intro hdim
  have hco : ∀ i, Continuous fun y : Q ↦ (y i : ℝ) := fun i ↦
    continuous_subtypeVal.comp (continuous_apply i)
  have hface : ∀ i (c : unitInterval), IsClosed {y : Q | y i = c} := fun i c ↦
    isClosed_eq (continuous_apply i) continuous_const
  let lo : ℕ → Set Q := fun i ↦ {y | (y i : ℝ) ≤ 1 / 4}
  let hi : ℕ → Set Q := fun i ↦ {y | 3 / 4 ≤ (y i : ℝ)}
  obtain ⟨P, hP, hPe⟩ :=
    OpenProblems.Solutions.Deep1PolishHighDimTD.exists_empty_iInter_partitions_of_coveringDimLe
      (DimBasic.coveringDimLe_iff.1 hdim) (fun i ↦ Subtype.val ⁻¹' lo i)
      (fun i ↦ Subtype.val ⁻¹' hi i)
      (fun i ↦ ⟨(isClosed_le (hco _) continuous_const).preimage continuous_subtypeVal,
        (isClosed_le continuous_const (hco _)).preimage continuous_subtypeVal,
        disjoint_left.2 fun x h1 h2 ↦ by
          have h1' : (x.val i : ℝ) ≤ 1 / 4 := h1
          have h2' : 3 / 4 ≤ (x.val i : ℝ) := h2
          linarith⟩)
  have hL : ∀ i : Fin 2, ∃ L : Set Q, IsPartitionBetween L {y | y i = 0} {y | y i = 1} ∧
      (Subtype.val ⁻¹' L : Set X) ⊆ P i := fun i ↦
    WobblingLines.exists_partition_extension (N₀ := {y | (y i : ℝ) < 1 / 4})
      (N₁ := {y | 3 / 4 < (y i : ℝ)}) (hface _ _) (hface _ _)
      (isOpen_lt (hco _) continuous_const) (isOpen_lt continuous_const (hco _))
      (fun y hy ↦ by
        have : y i = 0 := hy
        change (y i : ℝ) < 1 / 4
        rw [this]; norm_num)
      (fun y hy ↦ by
        have : y i = 1 := hy
        change 3 / 4 < (y i : ℝ)
        rw [this]; norm_num)
      (fun y hy ↦ le_of_lt (show (y i : ℝ) < 1 / 4 from hy))
      (fun y hy ↦ le_of_lt (show 3 / 4 < (y i : ℝ) from hy))
      (disjoint_left.2 fun y h1 h2 ↦ zero_ne_one ((show y i = 0 from h1).symm.trans h2)) (hP i)
  choose L hLp hLP using hL
  obtain ⟨N, S, hS, hSO⟩ := h (⋂ i, L i)ᶜ (isClosed_iInter fun i ↦ (hLp i).1).isOpen_compl
    fun x hx hxL ↦ by
      have hmem : (⟨x, hx⟩ : X) ∈ ⋂ i, P i := mem_iInter.2 fun i ↦ hLP i (mem_iInter.1 hxL i)
      rw [hPe] at hmem
      exact hmem
  let T : ℕ → Set Q := fun i ↦ if h : i < 2 then L ⟨i, h⟩ else S i
  obtain ⟨x, hx⟩ := exists_mem_partitions (S := T) fun i ↦ by
    by_cases h2 : i < 2
    · simp only [T, h2, dite_true]
      exact hLp ⟨i, h2⟩
    · simp only [T, h2, dite_false]
      exact hS i
  rw [mem_iInter] at hx
  refine hSO (a := x) (mem_iInter₂.2 fun i hi ↦ ?_) (mem_iInter.2 fun i ↦ ?_)
  · have := hx i
    simpa only [T, not_lt.2 hi.1, dite_false] using this
  · have := hx i
    simpa only [T, i.isLt, dite_true] using this

end TopologyByExample.OpenProblems.Resolved.ConvexPieces
