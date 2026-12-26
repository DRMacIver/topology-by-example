/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CozeroComplements

/-!
# Cozero sets in the Stone–Čech remainder of the natural numbers

The union of the clopens of the pairing columns is a cozero set.
Any clopen superset contains a graph clopen disjoint from that union,
so the closure is not open. Since the remainder is an F-space, this
also obstructs cozero complementation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Subspaces.Remainder

open StoneCechRemainder

/-- The free ultrafilters form a closed nowhere dense subspace of βℕ. -/
theorem inclusion :
    IsClosedEmbedding (Subtype.val : StoneCechRemainder → Ultrafilter ℕ) ∧
      IsNowhereDense (range (Subtype.val : StoneCechRemainder → Ultrafilter ℕ)) := by
  refine ⟨isOpen_range_pure.isClosed_compl.isClosedEmbedding_subtypeVal, ?_⟩
  change IsNowhereDense
    (range (Subtype.val : ((range (pure : ℕ → Ultrafilter ℕ))ᶜ : Set _) → Ultrafilter ℕ))
  rw [Subtype.range_val]
  exact (isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_range_pure, denseRange_pure⟩).2

private theorem cozero_basic (A : Set ℕ) : IsCozero (basicSet A) := by
  classical
  refine ⟨(basicSet A).indicator (fun _ ↦ 1),
    (isClopen_basicSet A).continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ basicSet A <;> simp [hx]

/-- The clopens corresponding to countably many disjoint infinite columns have a
cozero union whose closure is not open. -/
theorem not_basicallyDisconnected : ¬BasicallyDisconnectedSpace StoneCechRemainder := by
  intro h
  let C (n : ℕ) := basicSet (natPairColumn n)
  let U := ⋃ n, C n
  have hu : IsCozero U := by
    rw [show U = ⋃₀ range C from (sUnion_range C).symm]
    apply isCozero_sUnion (countable_range _)
    rintro _ ⟨n, rfl⟩
    exact cozero_basic _
  obtain ⟨A, hA⟩ := exists_basic_eq_of_isClopen hu.isClopen_closure
  have hcol (n : ℕ) : (natPairColumn n \ A).Finite := by
    rw [← basic_subset_iff, hA]
    exact (subset_iUnion C n).trans subset_closure
  have hchoose (n : ℕ) : ∃ x ∈ natPairColumn n, x ∈ A := by
    obtain ⟨x, hx, ha⟩ := ((infinite_natPairColumn n).sdiff (hcol n)).nonempty
    exact ⟨x, hx, by_contra fun h ↦ ha ⟨hx, h⟩⟩
  choose x hx ha using hchoose
  have hindex {m n : ℕ} (hm : x m ∈ natPairColumn n) : m = n :=
    by_contra fun h ↦ disjoint_left.mp (disjoint_natPairColumn h) (hx m) hm
  have hinj : Function.Injective x := fun _ n e ↦ hindex (e.symm ▸ hx n)
  obtain ⟨u, hu'⟩ := basic_nonempty_of_infinite (infinite_range_of_injective hinj)
  have hcl : u ∈ closure U := by
    rw [← hA]
    exact mem_of_superset hu' (range_subset_iff.mpr ha)
  obtain ⟨v, hv, hv'⟩ := mem_closure_iff.mp hcl _ (isClopen_basicSet _).isOpen hu'
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv'
  have hfin : (range x ∩ natPairColumn n).Finite := by
    refine (finite_singleton (x n)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact congrArg x (hindex hm)
  exact disjoint_left.mp (disjoint_basic_of_finite_inter hfin) hv hn

/-- Cozero complementation would force basic disconnectedness in this F-space. -/
theorem not_cozeroComplemented : ¬CozeroComplementedSpace StoneCechRemainder := by
  intro h
  have := CompactHausdorff.stoneCechRemainder_fSpace
  exact not_basicallyDisconnected fSpace_cozeroComplemented_basicallyDisconnected

end TopologyByExample.Subspaces.Remainder
