/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseCubePatches
public import TopologyByExample.Theorems.ClosedRetracts
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Countable difference sets in products of finite groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DenseCube

noncomputable section

variable {I D : Type*} [TopologicalSpace D] [AddGroup D] [Finite D]

/-- In an infinite subgroup of a product of finite groups, zero is in
the closure of the nonzero differences of any infinite sequence of
distinct points. The topology of each finite factor is arbitrary. -/
theorem not_countableSetsClosed (H : AddSubgroup (I → D)) [Infinite H] :
    ¬CountableSetsClosed H := by
  classical
  let a : ℕ ↪ H := Infinite.natEmbedding H
  let A := (range fun p : ℕ × ℕ => a p.1 - a p.2) \ {(0 : H)}
  have ha : A.Countable := (countable_range _).mono sdiff_subset
  intro h
  have ho := (h.out _ ha).isOpen_compl
  have hz : (0 : H) ∈ Aᶜ := fun hy => hy.2 rfl
  obtain ⟨F, hf⟩ := refine (S := (H : Set (I → D))) ho hz
  let r (n : ℕ) (i : F) := (a n).val i.val
  have hn := not_injective_infinite_finite r
  unfold Function.Injective at hn
  push Not at hn
  obtain ⟨m, n, he, hne⟩ := hn
  have hm : a m - a n ∈ patch (H : Set (I → D)) (0 : I → D) F := by
    intro i hi
    change (a m).val i - (a n).val i = 0
    exact sub_eq_zero.mpr (congrFun he ⟨i, hi⟩)
  exact hf hm ⟨⟨(m, n), rfl⟩, fun hz' => hne (a.injective (sub_eq_zero.mp hz'))⟩

end

end TopologyByExample.DenseCube
