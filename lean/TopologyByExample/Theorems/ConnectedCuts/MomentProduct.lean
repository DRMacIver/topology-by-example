/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.MomentNorm
public import TopologyByExample.Theorems.ConnectedCuts.MomentSupport

/-!
# Failure of multiplicative closure

The even and odd subspaces have infinite dimension and meet only at the
origin. The product of their indicators is the singleton indicator at
zero, excluded by the support condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- The subspace spanned by the odd basis vectors. -/
def oddSpace : Flat where
  carrier := {v | ∀ i, v (2 * i) = 0}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy i
    simp [hx i, hy i]
  smul_mem' := by
    intro c x hx i
    simp [Finsupp.smul_apply, hx i]

theorem odd_infinite : (oddSpace : Set V).Infinite := by
  let f := fun i ↦ (basisPoint (2 * i + 1)).val
  have hf : Injective f := by
    intro i j he
    have h := @basisPoint_injective (2 * i + 1) (2 * j + 1) (Subtype.ext he)
    omega
  refine (Set.infinite_range_of_injective hf).mono ?_
  rintro _ ⟨i, rfl⟩ j
  exact Finsupp.single_eq_of_ne (by omega)

theorem even_odd {x : V} (he : x ∈ masked ∅) (ho : x ∈ oddSpace) : x = 0 := by
  ext i
  change x i = 0
  rcases (show i = 2 * (i / 2) ∨ i = 2 * (i / 2) + 1 by omega) with hi | hi
  · exact Eq.trans (congrArg x hi) (ho _)
  · exact Eq.trans (congrArg x hi) (he _ (notMem_empty _))

theorem indicator_mem {L : Flat} (h : (L : Set V).Infinite) :
    Conj5PolishCutSubgroup.indicator L ∈ full :=
  fullHull_le (fullSubgroup_le_hull (Submodule.subset_span ⟨⟨L, h⟩, rfl⟩))

theorem not_mul_closed : ∃ f ∈ full, ∃ g ∈ full, f * g ∉ full := by
  classical
  refine ⟨_, indicator_mem (masked_infinite ∅), _, indicator_mem odd_infinite, fun h ↦ ?_⟩
  have hz := full_finFree h ((Set.finite_singleton (0 : V)).subset (by
    intro x hx
    apply even_odd
    · by_contra he
      exact hx (by simp [Conj5PolishCutSubgroup.indicator, he])
    · by_contra ho
      exact hx (by simp [Conj5PolishCutSubgroup.indicator, ho])))
  have he := congrFun hz 0
  simp [Conj5PolishCutSubgroup.indicator] at he

end Moment

end TopologyByExample.ConnectedCuts.Boolean
