/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.FiniteChoices
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SmallDiagonalLimits
import TopologyByExample.Theorems.DeLaVega.Traces

/-!
# Cardinality, weight and the diagonal of a filter tree

If filter members have countable complement, each basic neighbourhood
is specified by a word and at most countably many letters. The first
level converges to the root along the cocountable filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

open Cardinal hiding univ

/-- Finite words over an infinite alphabet have the same
cardinality as the alphabet. -/
theorem mk_tree (F : Filter ι) [Infinite ι] : #(Tree F) = #ι := mk_list_eq_mk ι

/-- A filter of cocountable sets on an infinite alphabet of size at most
the continuum gives a tree of weight at most the continuum. -/
theorem weight_le [Infinite ι] (h : cocountable ≤ F) (hi : #ι ≤ 𝔠) :
    WeightAtMostContinuum (Tree F) := by
  let I := Tree F × {D : Set ι // D.Countable}
  let f (p : I) := star p.1 p.2.valᶜ
  refine ⟨range f ∩ {U | IsOpen U},?_,?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hh ↦ hh.2) ?_
    intro s U hs hu
    have ha := allowed_mem hu hs
    refine ⟨star s (allowed s U),⟨?_,isOpen_star s ha⟩,centre _ _,
      star_subset hs Subset.rfl⟩
    refine ⟨(s,⟨(allowed s U)ᶜ,mem_cocountable.mp (h ha)⟩),?_⟩
    simp [f]
  · have hc : #{D : Set ι // D.Countable} ≤ 𝔠 := by
      simpa using OpenProblems.Solutions.TbeOp0080.mk_countable_subsets_le
        (D := (univ : Set ι)) ((mk_set_le _).trans hi)
    refine (mk_le_mk_of_subset inter_subset_left).trans ((mk_range_le (f := f)).trans ?_)
    change #(Tree F × {D : Set ι // D.Countable}) ≤ _
    rw [mk_prod,mk_tree,lift_id,lift_id]
    exact (mul_le_mul' hi hc).trans_eq continuum_mul_self

/-- If the alphabet is uncountable and every filter member is
cocountable, the tree fails the small diagonal property. -/
theorem not_small_diagonal [Uncountable ι] (h : cocountable ≤ F) :
    ¬ SmallDiagonal (Tree F) := by
  intro hd
  let s : Tree F := []
  refine not_countable (SmallDiagonal.countable_of_tendsto hd (x := s) ?_ (ext_injective s))
  refine (nhds_basis_opens s).tendsto_right_iff.mpr fun U hu ↦ ?_
  filter_upwards [h (allowed_mem hu.2 hu.1)] with a ha
  exact ha (self_mem_cone _)

end TopologyByExample.FilterTree
