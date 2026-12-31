/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Principle
public import TopologyByExample.Forcing.EfimovTree.Stages
import TopologyByExample.Forcing.EfimovTree.Cohesive

/-!
# Staged systems are cohesive

A system built along a well-ordered set of stages is cohesive. The first two clauses follow from
the criterion of `HasHoods.isCohesive`. The clause on sequences follows for a branch whose stages
exceed that of the sequence, see `exists_frequently_of_goodOn`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.EfimovTree

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System

variable {S : System} {L : Type*} [LinearOrder L] {stage : OmegaOne → Branch → L}

/-- If the node of `x` at `a` splits the levels of an infinite set `H` of first differences, then
some node of `x` separates infinitely many members of `H`. -/
theorem exists_frequently_of_goodOn {x : Branch} {D : ℕ → OmegaOne} {a : OmegaOne}
    (hD : Function.Injective D) (ha : ∀ n, D n < a) (hg : GoodOn S (range D) x a) :
    ∃ b, ∃ᶠ n in atTop, D n < b ∧ S.real b x (S.level x b (D n)) ≠ x b := by
  by_contra! h
  have hne (b) : ∀ᶠ n in atTop, D n ≠ b := by
    rw [← Nat.cofinite_eq_atTop]
    exact hD.tendsto_cofinite.eventually (finite_singleton b).compl_mem_cofinite
  have hinf : (S.level x a '' range D).Infinite := by
    refine infinite_of_forall_exists_gt fun m ↦ ?_
    obtain ⟨n, hn⟩ := ((eventually_all_finite (finite_index_le S a m)).mpr fun b _ ↦
      (h b).and (hne b)).exists
    refine ⟨_, ⟨_, ⟨n, rfl⟩, rfl⟩, not_le.mp fun hle ↦ ?_⟩
    obtain ⟨b, hb, hbi, hne⟩ := exists_index_eq_level (S := S) (isDiff_flip x (D n)) (ha n)
    obtain ⟨h₁, h₂⟩ := hn b ⟨hb, hbi.trans_le hle⟩
    rcases lt_or_gt_of_ne h₂ with hlt | hlt
    · exact hne ((side_of_isDiff (isDiff_flip x _) hlt).trans (h₁ hlt))
    · refine hne ((side_of_agree ((isDiff_flip x _).1.mono hlt.le)).trans ?_)
      exact ((isDiff_flip x _).1 b hlt).symm
  obtain ⟨k, hk⟩ := eventually_atTop.mp (h a)
  refine hg hinf (!x a) (((finite_Iio k).image fun n ↦ S.level x a (D n)).subset ?_)
  rintro _ ⟨⟨_, ⟨n, rfl⟩, rfl⟩, hm⟩
  refine ⟨n, mem_Iio.mpr (not_le.mp fun hkn ↦ ?_), rfl⟩
  exact Bool.not_ne_self _ (hm.symm.trans (hk n hkn (ha n)))

/-! ### Cohesion -/

private theorem IsStaged.separates (hS : IsStaged S stage) (x : Branch) (y : ℕ → Branch)
    (hy : ∀ n, y n ≠ x) : ∃ a, ∃ᶠ n in atTop, y n ∉ nb S x a := by
  have hdiff (n) : ∃ d, IsDiff x (y n) d := by
    obtain ⟨b, hb⟩ := Function.ne_iff.mp (hy n).symm
    obtain ⟨d, -, hd⟩ := exists_isDiff_of_ne hb
    exact ⟨d, hd⟩
  choose D hD using hdiff
  by_cases hr : (range D).Finite
  · have := hr.to_subtype
    obtain ⟨⟨d, hd⟩, hinf⟩ := Finite.exists_infinite_fiber (rangeFactorization D)
    refine ⟨d, (Nat.frequently_atTop_iff_infinite.mpr (infinite_coe_iff.mp hinf)).mono ?_⟩
    intro n hn hmem
    have hn : D n = d := congrArg Subtype.val hn
    exact side_ne_of_isDiff (S := S) (hD n) (hn ▸ hmem)
  have : Infinite (range D) := infinite_coe_iff.mpr hr
  let e := Infinite.natEmbedding (range D)
  choose φ hφ using fun k ↦ (e k).property
  have hinj : Function.Injective (D ∘ φ) := fun k l h ↦
    e.injective (Subtype.ext ((hφ k).symm.trans (h.trans (hφ l))))
  obtain ⟨a, ha⟩ := hS.separate x _ hinj
  refine ⟨a, (hinj.of_comp.nat_tendsto_atTop).frequently (ha.mono fun k hk hmem ↦ hk.2 ?_)⟩
  exact (side_of_isDiff (hD _) hk.1).symm.trans hmem

variable [WellFoundedLT L]

/-- **A staged system is cohesive.** -/
theorem IsStaged.isCohesive (hS : IsStaged S stage) : IsCohesive S := by
  refine HasHoods.isCohesive ⟨fun hy hd N hN ↦ ?_,
    fun hA h _ _ ↦ h.exists_hood hS hA⟩ hS.separates
  obtain ⟨N', hN', h⟩ := exists_isDiff_hood hS hy hd
  obtain ⟨u, hu⟩ : ∃ u, u ∉ N ∪ N' := by
    by_contra! h
    exact not_countable ((hN.union hN').mono fun u _ ↦ h u)
  rw [mem_union, not_or] at hu
  exact ⟨u, hu.1, h u hu.2⟩

/-- A staged system gives the tree splitting principle. -/
theorem IsStaged.treeSplitting (hS : IsStaged S stage) : TreeSplitting := ⟨S, hS.isCohesive⟩

end TopologyByExample.EfimovTree
