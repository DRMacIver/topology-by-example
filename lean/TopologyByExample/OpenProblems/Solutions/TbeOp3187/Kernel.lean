/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Order.Filter.CountablyGenerated
public import Mathlib.Topology.Bases

/-!
# Condensation points of an uncountable first-countable compactum

A point of a space `X` is a *condensation point* if none of its neighbourhoods is countable. For
an uncountable compact Hausdorff first-countable space `X` the set of condensation points is
nonempty (`condensationPoints_nonempty`, which needs only compactness) and has no isolated points
in itself (`exists_mem_condensationPoints_ne`): every neighbourhood of a condensation point `x`
contains a condensation point other than `x`.

For the second fact: if a closed neighbourhood `C` of `x` contained no condensation point but
`x`, then removing from `C` the members of a countable neighbourhood base at `x` would leave
compact sets of non-condensation points, each countable, and `C` would be countable. Mathlib's
perfect-kernel results assume second countability, which is not available here. The argument is
the agents' own write-up; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3187

variable {X : Type*} [TopologicalSpace X]

/-- The condensation points of `X`: the points none of whose neighbourhoods is countable. -/
def condensationPoints (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∀ U ∈ 𝓝 x, ¬ U.Countable}

/-- A compact set all of whose points have a countable neighbourhood is countable. -/
theorem countable_of_isCompact_of_forall_nhds {K : Set X} (hK : IsCompact K)
    (h : ∀ y ∈ K, ∃ N ∈ 𝓝 y, N.Countable) : K.Countable := by
  choose! N hN hNc using h
  obtain ⟨t, htK, hcov⟩ := hK.elim_nhds_subcover N hN
  exact (t.countable_toSet.biUnion fun y hy ↦ hNc y (htK y hy)).mono hcov

/-- An uncountable compact space has a condensation point. -/
theorem condensationPoints_nonempty [CompactSpace X] (hX : ¬ Countable X) :
    (condensationPoints X).Nonempty := by
  by_contra h
  apply hX
  rw [← Set.countable_univ_iff]
  refine countable_of_isCompact_of_forall_nhds isCompact_univ fun x _ ↦ ?_
  by_contra hx
  push Not at hx
  exact h ⟨x, fun U hU hUc ↦ hx U hU hUc⟩

/-- In a compact Hausdorff first-countable space, every neighbourhood of a condensation point `x`
contains a condensation point other than `x`. -/
theorem exists_mem_condensationPoints_ne [CompactSpace X] [T2Space X] [FirstCountableTopology X]
    {x : X} (hx : x ∈ condensationPoints X) {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ y ∈ U ∩ condensationPoints X, y ≠ x := by
  by_contra! h
  obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset hU
  obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
  have hcount : ∀ n, (C \ interior (V n)).Countable := by
    intro n
    refine countable_of_isCompact_of_forall_nhds (hCc.sdiff isOpen_interior).isCompact
      fun y hy ↦ ?_
    have hyx : y ≠ x := by
      rintro rfl
      exact hy.2 (mem_interior_iff_mem_nhds.2 (hV.mem n))
    have hyc : y ∉ condensationPoints X := fun hyc ↦ hyx (h y ⟨hCU hy.1, hyc⟩)
    simp only [condensationPoints, mem_ofPred_eq, not_forall, not_not] at hyc
    obtain ⟨N, hN, hNc⟩ := hyc
    exact ⟨N, hN, hNc⟩
  have hsub : C ⊆ insert x (⋃ n, C \ interior (V n)) := by
    intro y hy
    by_cases hyx : y = x
    · exact Or.inl hyx
    · right
      obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.1 (isOpen_compl_singleton.mem_nhds (Ne.symm hyx))
      exact mem_iUnion.2 ⟨n, hy, fun hy' ↦ hn (interior_subset hy') rfl⟩
  exact hx C hC (((countable_iUnion hcount).insert x).mono hsub)

end TopologyByExample.OpenProblems.Solutions.TbeOp3187
