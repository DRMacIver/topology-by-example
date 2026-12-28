/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitHurewicz
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Theorems.HurewiczSelection
import TopologyByExample.OpenProblems.Resolved.LaverHurewicz
import TopologyByExample.Theorems.TsabanSelection.LargeCovers

/-!
# Unions and products of spaces whose large covers split

Every open large cover of a Hurewicz space splits into two large covers. Under combinatorial
principles that hold in the Miller model the converse is true for sets of reals, so there the
property is preserved by finite unions and by products with compact sets of reals.

The first statement is due to M. Scheepers, and the consistency of closure under unions to
L. Zdomskyy, *A semifilter approach to selection principles*, Comment. Math. Univ. Carolin. 46
(2005), 525–539.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.MillerSplitting

open SelectionPrinciples

/-- Every open large cover of a Hurewicz space splits into two large covers. -/
theorem split_of_hurewicz {X : Type} [TopologicalSpace X] (h : Hurewicz X) :
    SpmAndArxivSurveys.SplitCovers (SpmAndArxivSurveys.largeCovers X)
      (SpmAndArxivSurveys.largeCovers X) := by
  intro 𝒰 h𝒰
  have := h.lindelof
  have hX : Nonempty X := h𝒰.1.toIsCover.nonempty_type
  obtain ⟨V, hV, hVl, hVc⟩ := largeCovers_countable h𝒰
  have : Countable V := hVc.to_subtype
  have : Infinite V := ((hVl.2 hX.some).mono (sep_subset _ _)).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ V) := nonempty_equiv_of_countable
  let U (n : ℕ) : Set X := e n
  have hUinj : Function.Injective U := Subtype.val_injective.comp e.injective
  have hUV (n) : U n ∈ V := (e n).property
  have hφ (x : X) : {n | x ∈ U n}.Infinite := by
    refine fun hfin ↦ hVl.2 x ((hfin.image U).subset fun u hu ↦ ?_)
    obtain ⟨n, hn⟩ := e.surjective ⟨u, hu.1⟩
    have hn' : U n = u := congrArg Subtype.val hn
    exact ⟨n, (hn' ▸ hu.2 : x ∈ U n), hn'⟩
  obtain ⟨b, hb⟩ := h.exists_bound (fun m i ↦ U (m + i)) (fun m i ↦ hVl.1.isOpen _ (hUV _))
    fun m x ↦ by
      obtain ⟨n, hn, hmn⟩ := (hφ x).exists_gt m
      exact ⟨n - m, by rwa [Nat.add_sub_cancel' hmn.le]⟩
  let t : ℕ → ℕ := Nat.rec 0 fun _ m ↦ m + b m + 1
  have ht (n : ℕ) : t (n + 1) = t n + b (t n) + 1 := rfl
  have htm : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ by rw [ht]; omega
  have huniq {n i j : ℕ} (hi : n ∈ Ico (t i) (t (i + 1))) (hj : n ∈ Ico (t j) (t (j + 1))) :
      i = j := by
    by_contra hij
    rcases lt_or_gt_of_ne hij with hl | hl
    · exact absurd (hi.2.trans_le (htm.monotone hl)) (not_lt.mpr hj.1)
    · exact absurd (hj.2.trans_le (htm.monotone hl)) (not_lt.mpr hi.1)
  let A (c : ℕ) : Set ℕ := {n | ∃ j, n ∈ Ico (t (2 * j + c)) (t (2 * j + c + 1))}
  have hA (c : ℕ) : U '' A c ∈ SpmAndArxivSurveys.largeCovers X := by
    have hi (x : X) : {u ∈ U '' A c | x ∈ u}.Infinite := by
      have h1 : {n ∈ A c | x ∈ U n}.Infinite := by
        obtain ⟨M, hM⟩ := eventually_atTop.mp (hb x)
        refine infinite_of_forall_exists_gt fun k ↦ ?_
        obtain ⟨i, hi, hx⟩ := hM (t (2 * (M + k + 1) + c))
          ((show M ≤ 2 * (M + k + 1) + c by lia).trans htm.le_apply)
        refine ⟨_, ⟨⟨M + k + 1, Nat.le_add_right _ i, ?_⟩, hx⟩, ?_⟩
        · rw [ht]
          lia
        · have := htm.le_apply (x := 2 * (M + k + 1) + c)
          lia
      refine (h1.image hUinj.injOn).mono ?_
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨mem_image_of_mem U hn.1, hn.2⟩
    refine ⟨⟨⟨(hi hX.some).nonempty.imp fun _ hu ↦ hu.1, fun x ↦ (hi x).nonempty, ?_⟩, ?_⟩, hi⟩
    · rintro ⟨n, -, hn⟩
      exact hVl.1.not_univ (hn ▸ hUV n)
    · rintro _ ⟨n, -, rfl⟩
      exact hVl.1.isOpen _ (hUV n)
  have hsub (c : ℕ) : U '' A c ⊆ 𝒰 := by
    rintro _ ⟨n, -, rfl⟩
    exact hV (hUV n)
  refine ⟨U '' A 0, 𝒰 \ U '' A 0, disjoint_sdiff_right, union_sdiff_cancel (hsub 0),
    ⟨_, subset_rfl, hA 0⟩, U '' A 1, fun u hu ↦ ⟨hsub 1 hu, ?_⟩, hA 1⟩
  obtain ⟨n, ⟨j, hj⟩, rfl⟩ := hu
  rintro ⟨m, ⟨i, hi⟩, hmn⟩
  have := huniq (i := 2 * i + 0) (j := 2 * j + 1) (hUinj hmn ▸ hi) hj
  lia

/-- Under two principles that hold in the Miller model, the open large covers of a set of reals
split if and only if the set is a Hurewicz space. -/
theorem split_iff_hurewicz (hp : MillerPrinciples) {X : Set ℝ} :
    SpmAndArxivSurveys.SplitCovers (SpmAndArxivSurveys.largeCovers X)
      (SpmAndArxivSurveys.largeCovers X) ↔ Hurewicz X :=
  ⟨fun h ↦ LaverChains.hurewicz_of_boundedCovers (boundedCovers_of_split hp.1 hp.2.1 h),
    split_of_hurewicz⟩

/-- Consistently, the property that large covers split is preserved by unions of two sets of
reals. -/
theorem op2178 (hp : MillerPrinciples) :
    SpmAndArxivSurveys.SpmChSplitLambdaLambdaFiniteUnion := by
  intro X Y hX hY
  have h : Hurewicz (X ⊕ Y) :=
    Hurewicz.sum_iff.mpr ⟨(split_iff_hurewicz hp).mp hX, (split_iff_hurewicz hp).mp hY⟩
  refine split_of_hurewicz (h.image (f := Sum.elim (inclusion subset_union_left)
    (inclusion subset_union_right)) (by fun_prop) ?_)
  rintro ⟨z, hz | hz⟩
  · exact ⟨Sum.inl ⟨z, hz⟩, rfl⟩
  · exact ⟨Sum.inr ⟨z, hz⟩, rfl⟩

/-- Consistently, the property that large covers split is preserved by products of a set of reals
with a compact set of reals. -/
theorem op4629 (hp : MillerPrinciples) : SelectionAndReals.CompactTimesSplitLambdaLambda := by
  intro K Y hK hY
  have := isCompact_iff_compactSpace.mp hK
  exact split_of_hurewicz ((Hurewicz.invariant (Homeomorph.prodComm Y K)).mp
    ((split_iff_hurewicz hp).mp hY).prod_sigmaCompact)

end TopologyByExample.OpenProblems.Resolved.MillerSplitting
