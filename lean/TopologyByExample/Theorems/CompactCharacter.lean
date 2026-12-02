/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCharacter
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Compactness.Compact

/-!
# Character of singleton intersections in compact spaces

In a compact Hausdorff space, a singleton expressed as an intersection of
kappa many open sets has character at most kappa, for infinite kappa. Closed
neighbourhood refinements and compactness produce the required local base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u

/-- Finite subsets of a type of size at most an infinite cardinal satisfy the same bound. -/
theorem cardinal_finset_le {ι : Type u} {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (hι : #ι ≤ κ) :
    #(Finset ι) ≤ κ := by
  have : Infinite κ.out := infinite_iff.mpr (by simpa only [mk_out] using hκ)
  obtain ⟨e⟩ : Nonempty (ι ↪ κ.out) := by
    apply (Cardinal.le_def ι κ.out).mp
    simpa only [mk_out] using hι
  exact (Finset.mapEmbedding e).toEmbedding.cardinal_le.trans_eq
    (by simp only [mk_finset_of_infinite, mk_out])

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {x : X} {ι : Type u} {κ : Cardinal.{u}}

/-- A small open family isolating a point bounds its character in a compact Hausdorff space. -/
theorem localCharacter_le_of_iInter_eq_singleton (hκ : ℵ₀ ≤ κ) (hι : #ι ≤ κ)
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (heq : ⋂ i, U i = {x}) :
    localCharacter x ≤ κ := by
  classical
  have hxU (i : ι) : x ∈ U i := mem_iInter.mp (heq.symm ▸ mem_singleton x) i
  choose V hxV hVc hVU using
    fun i => exists_mem_nhds_isClosed_subset ((hU i).mem_nhds (hxU i))
  let F : Finset ι → Set X := fun a => ⋂ i ∈ a, V i
  have hFn (a : Finset ι) : F a ∈ 𝓝 x :=
    (biInter_mem a.finite_toSet).mpr fun i _ => hxV i
  have hFc (a : Finset ι) : IsClosed (F a) := isClosed_biInter fun i _ => hVc i
  have hdir : Directed (· ⊇ ·) F := by
    intro a b
    refine ⟨a ∪ b, ?_, ?_⟩
    · intro y hy
      exact mem_iInter₂.mpr fun i hi => mem_iInter₂.mp hy i (Finset.mem_union_left b hi)
    · intro y hy
      exact mem_iInter₂.mpr fun i hi => mem_iInter₂.mp hy i (Finset.mem_union_right a hi)
  have hFi : ⋂ a, F a = {x} := by
    apply Subset.antisymm
    · intro y hy
      rw [← heq]
      apply mem_iInter.mpr
      intro i
      exact hVU i (mem_iInter₂.mp (mem_iInter.mp hy {i}) i (Finset.mem_singleton_self i))
    · rintro y (rfl : y = x)
      exact mem_iInter.mpr fun a => mem_of_mem_nhds (hFn a)
  have hB : IsLocalBase x (range F) := by
    refine ⟨?_, ?_⟩
    · rintro W ⟨a, rfl⟩
      exact hFn a
    · intro W hW
      have hW' : W ∈ 𝓝ˢ (⋂ a, F a) := by rwa [hFi, nhdsSet_singleton]
      obtain ⟨a, ha⟩ := exists_subset_nhds_of_isCompact' hdir
        (fun a => (hFc a).isCompact) hFc hW'
      exact ⟨F a, mem_range_self a, ha⟩
  exact hB.localCharacter_le.trans (mk_range_le.trans (cardinal_finset_le hκ hι))

end TopologyByExample.CardinalFunctions
