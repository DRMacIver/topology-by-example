/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Levels
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.NoCurves
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Metric

/-!
# Thinning a compactum while preserving failure of a selection problem

Given a sequence of covers without a disjoint selection, use one block to test
each real function in a separating family. On every compact C-subspace, some
level of the function is entirely covered. Thus the remainder has no nontrivial
connected compact C-subspace. If the remainder had property C, the reserved
block would complete a selection on the original space.

For property C we use the compact-subspace conclusion of Theorem 7.8 in
Fedorchuk, *Weakly infinite-dimensional spaces* (2007). The same argument for
binary covers gives a reduction to zero-dimensional fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1


variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]

/-- Restrict one infinite block to a closed set on which it still has no solution.
Every compact set that solves the other blocks meets this closed set in a totally
disconnected set. -/
theorem thin_covers {ι : ℕ → Type} {U : ∀ n, ι n → Set X} (hu : Rows U) (hn : ¬ Screens U) :
    ∃ S : Set X, IsClosed S ∧
      ¬ Screens (fun n i ↦ (Subtype.val : S → X) ⁻¹' U (Nat.pair 0 n) i) ∧
      ∀ K : Set X, IsCompact K →
        (∀ r, Screens (fun n i ↦ (Subtype.val : K → X) ⁻¹' U (Nat.pair (r + 1) n) i)) →
        IsTotallyDisconnected (S ∩ K) := by
  obtain ⟨t, ht, hsep⟩ := exists_separators X
  let e := Nat.pairEquiv
  let B (r n : ℕ) := U (e (r, n))
  choose W ho hd hc using fun r ↦
    select_compact_levels (U := B (r + 1)) (fun n ↦ hu _) (ht r)
  let S := (⋃ r, ⋃ n, ⋃ i, W r n i)ᶜ
  have hs : IsClosed S := (isOpen_iUnion fun r ↦ isOpen_iUnion fun n ↦
    isOpen_iUnion fun i ↦ (ho r n i).1).isClosed_compl
  refine ⟨S, hs, ?_, ?_⟩
  swap
  · intro K hk hK T hT hconn a ha b hb
    by_contra hne
    obtain ⟨r, h₀, h₁⟩ := hsep a b hne
    obtain ⟨c, hcc, hlev⟩ := hc r K hk (hK r)
    obtain ⟨x, hx, he⟩ := hconn.intermediate_value ha hb (ht r).continuousOn
      (show c ∈ Icc (t r a) (t r b) by rwa [h₀, h₁])
    obtain ⟨n, i, hi⟩ := hlev x (hT hx).2 he
    exact (hT hx).1 (mem_iUnion.mpr ⟨r, mem_iUnion₂.mpr ⟨n, i, hi⟩⟩)
  intro hS
  apply hn
  obtain ⟨V, hv, hvd, hcov⟩ := ambient_selections (S := S) (U := B 0) (fun n ↦ hu _) hS
  let Z : ∀ p : ℕ × ℕ, ι (e p) → Set X := fun
    | (0, n) => V n
    | (r + 1, n) => W r n
  refine ⟨Equiv.piCongrLeft (fun n ↦ ι n → Set X) e Z, ?_, ?_, fun x ↦ ?_⟩
  · intro n
    obtain ⟨⟨r, j⟩, rfl⟩ := e.surjective n
    rw [Equiv.piCongrLeft_apply_apply]
    cases r
    · exact hv j
    · exact ho _ j
  · intro n
    obtain ⟨⟨r, j⟩, rfl⟩ := e.surjective n
    rw [Equiv.piCongrLeft_apply_apply]
    cases r
    · exact hvd j
    · exact hd _ j
  · by_cases hx : x ∈ S
    · obtain ⟨n, i, hi⟩ := hcov x hx
      refine ⟨e (0, n), i, ?_⟩
      rw [Equiv.piCongrLeft_apply_apply]
      exact hi
    · obtain ⟨r, hr⟩ := mem_iUnion.mp (not_not.mp hx)
      obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hr
      refine ⟨e (r + 1, n), i, ?_⟩
      rw [Equiv.piCongrLeft_apply_apply]
      exact hi

/-- Extract a closed subspace still without property C in which every compact
C-subspace is totally disconnected. -/
theorem exists_nonC_remainder (hn : ¬ IsCSpace X) :
    ∃ S : Set X, IsClosed S ∧ ¬ IsCSpace S ∧
      ∀ K : Set X, K ⊆ S → IsCompact K → IsCSpace K → IsTotallyDisconnected K := by
  by_contra h
  apply hn
  apply propertyC_of_screens
  intro ι U hu
  by_contra hbad
  obtain ⟨S, hs, hS, ht⟩ := thin_covers hu hbad
  have localC (K : Set X) (hK : IsCSpace K) (r : ℕ) :
      Screens (fun n i ↦ (Subtype.val : K → X) ⁻¹' U (Nat.pair r n) i) :=
    screens_of_propertyC hK fun n ↦
      ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩
  refine h ⟨S, hs, fun hc ↦ hS (localC _ hc 0), fun K hsub hk hK ↦ ?_⟩
  simpa only [inter_eq_self_of_subset_right hsub] using ht K hk (fun r ↦ localC _ hK (r + 1))

/-- In a strongly infinite-dimensional compactum there is a closed strongly
infinite-dimensional subspace meeting each weakly infinite-dimensional compact
subset of the original space in a totally disconnected set. -/
theorem exists_strong_remainder (hn : ¬ IsWeaklyInfiniteDimensional X) :
    ∃ S : Set X, IsClosed S ∧ ¬ IsWeaklyInfiniteDimensional S ∧
      ∀ K : Set X, IsCompact K → IsWeaklyInfiniteDimensional K →
        IsTotallyDisconnected (S ∩ K) := by
  by_contra h
  apply hn
  apply weak_iff_binary_screens.mpr
  intro U hu
  by_contra hbad
  obtain ⟨S, hs, hS, ht⟩ := thin_covers hu hbad
  have localW (K : Set X) (hK : IsWeaklyInfiniteDimensional K) (r : ℕ) :
      Screens (fun n i ↦ (Subtype.val : K → X) ⁻¹' U (Nat.pair r n) i) :=
    binary_screens_of_weak hK fun n ↦
      ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩
  exact h ⟨S, hs, fun hw ↦ hS (localW _ hw 0), fun K hk hK ↦
    ht K hk (fun r ↦ localW _ hK (r + 1))⟩

/-- A negative answer to TBE-OP-0091 supplies the compactum in TBE-OP-0490. -/
theorem tbe_op_0490_of_not_0091 (h : ¬ WeaklyInfiniteDimCompactMetricIsCSpace) :
    ContinuaAndDimension.WeaklyInfiniteDimCompactumNoOneDimSubcompactum := by
  by_contra hn
  apply h
  intro X _ _ _ hw
  by_contra hc
  obtain ⟨S, hs, hbad, ht⟩ := exists_nonC_remainder hc
  exact hn (tbe_op_0490_of_no_C_pieces hw hs hbad ht)

end TopologyByExample.OpenProblems.CoverTests
