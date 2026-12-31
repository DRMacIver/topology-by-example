/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Interval
public import TopologyByExample.Theorems.LefschetzComparison
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Computing the contributions from interval maps

A map factoring through an interval has Lefschetz number one. When its
unclipped coordinate points outwards at both ends, the clipped map has
two extra fixed points where the map is locally constant. The fixed set
with parameter in the open interval therefore contributes minus one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Lefschetz

variable {X : Type} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]

/-- The Lefschetz number of a self-map factoring through an interval. -/
theorem number_interval (a : C(X, I)) (b : C(I, X)) : number (b.comp a) = 1 := by
  have : CWComplexSpace I := CWManifolds.unitInterval_cwComplexSpace
  have : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  have : RationallyAcyclicSpace I := CWComplexes.contractible_rationallyAcyclic
  exact (number_comp_comm a b).trans (number_acyclic _)

/-- The index of a fixed point where the map is locally constant. -/
theorem Index.locally_constant (J : Index X) {f : C(X, X)} {x : X}
    (hf : ∀ᶠ y in 𝓝 x, f y = x) : J.eval {x} f = 1 := by
  let g := ContinuousMap.const X x
  have hn : number g = 1 :=
    number_interval (ContinuousMap.const X 0) (ContinuousMap.const I x)
  refine (J.congr (g := g) ?_).trans ((J.support (fun y hy ↦ hy.symm)).trans hn)
  rintro _ rfl
  exact Or.inr hf

end TopologyByExample.Lefschetz

namespace TopologyByExample.FixedPointIndex.IntervalModel

open Lefschetz

variable {X : Type} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
  {M : IntervalModel X} {f : C(X, X)}

/-- The weight of a realized interval model is its local index. -/
theorem Realized.index (h : M.Realized f) (J : Index X) :
    J.eval M.locus f = M.weight := by
  obtain ⟨c, hc, he⟩ := h
  have hn : number (M.via c) = 1 := number_interval (clamp.comp c) M.path
  rw [J.congr (g := M.via c) (fun x hx ↦ Or.inr (he x hx)), weight]
  rcases M.ends with ⟨h₀, h₁⟩ | ⟨h₀, h₁⟩
  · have hs : J.eval M.locus (M.via c) = number (M.via c) := by
      apply J.support
      intro x hx
      rcases hc.cases hx with h | ⟨-, h⟩ | ⟨-, h⟩
      · exact h
      · exact (h₀.asymm h).elim
      · exact (h₁.asymm h).elim
    rw [hs, hn, ite_eq_right h₀.not_gt, Int.cast_one]
  have hl : J.eval {M.path 0} (M.via c) = 1 := by
    apply J.locally_constant
    have hs : c (M.path 0) < 0 := (hc 0).trans_lt h₀
    filter_upwards [c.continuous.continuousAt.eventually (gt_mem_nhds hs)] with x hx
    exact congrArg M.path (clamp_zero (le_of_lt hx))
  have hr : J.eval {M.path 1} (M.via c) = 1 := by
    apply J.locally_constant
    have hs : 1 < c (M.path 1) := h₁.trans_eq (hc 1).symm
    filter_upwards [c.continuous.continuousAt.eventually (lt_mem_nhds hs)] with x hx
    exact congrArg M.path (clamp_one (le_of_lt hx))
  have he' : M.path 0 ≠ M.path 1 := by
    intro h
    have : M.scalar 0 = M.scalar 1 := (hc 0).symm.trans ((congrArg c h).trans (hc 1))
    linarith
  have hd : Disjoint M.locus ({M.path 0} ∪ {M.path 1}) := by
    apply disjoint_left.mpr
    intro x hx ht
    have hm := hc.mem hx
    rcases ht with (rfl : x = _) | (rfl : x = _)
    · rw [hc] at hm
      exact h₀.asymm hm.1
    rw [hc] at hm
    exact h₁.asymm hm.2
  have hs : J.eval (M.locus ∪ ({M.path 0} ∪ {M.path 1})) (M.via c) = number (M.via c) := by
    apply J.support
    intro x hx
    rcases hc.cases hx with h | ⟨h, -⟩ | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  rw [J.union _ hd, J.union _ (disjoint_singleton.mpr he'), hl, hr, hn] at hs
  rw [ite_eq_left h₀, Int.cast_neg, Int.cast_one]
  linarith

assert_standard_axioms Realized.index

end TopologyByExample.FixedPointIndex.IntervalModel
