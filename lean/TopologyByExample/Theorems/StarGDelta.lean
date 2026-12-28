/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.StarCovering
import Mathlib.Tactic.TypeStar

/-!
# The countable chain condition from countable point stars

When open sets are countable unions of closed sets, a point-star
selection can be made for an arbitrary family of open sets.
For a disjoint family the resulting countable set meets every member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.StarCover.StronglyStarLindelof

variable {X : Type*} [TopologicalSpace X] [GDeltaSpace X]

/-- A countable point selection suffices also for a family covering only an open subspace. -/
theorem open_family (h : StronglyStarLindelof X) {S : Set (Set X)}
    (ho : ∀ U ∈ S, IsOpen U) : ∃ A : Set X, A.Countable ∧ ⋃₀ S ⊆ star A S := by
  obtain ⟨V, hv, he⟩ := (GDeltaSpace.out (isOpen_sUnion ho).isClosed_compl).eq_iInter_nat
  have hc (n) : ⋃₀ insert (V n) S = univ := by
    rw [sUnion_insert]
    refine eq_univ_of_forall fun x ↦ or_iff_not_imp_right.mpr fun hx ↦ ?_
    exact mem_iInter.mp (he ▸ (show x ∈ (⋃₀ S)ᶜ from hx)) n
  have hu (n) : ∀ U ∈ insert (V n) S, IsOpen U := by
    rintro U (rfl | hU)
    · exact hv n
    exact ho U hU
  choose A ha hs using fun n ↦ h _ (hu n) (hc n)
  refine ⟨⋃ n, A n, countable_iUnion ha, fun x hx ↦ ?_⟩
  have hn : x ∉ ⋂ n, V n := by rw [← he]; exact fun hn ↦ hn hx
  rw [mem_iInter, not_forall] at hn
  obtain ⟨n, hnx⟩ := hn
  obtain ⟨U, hU, hm, ht⟩ := mem_star.mp ((hs n).ge (mem_univ x))
  have hU' : U ∈ S := hU.resolve_left fun heq ↦ hnx (heq ▸ hm)
  exact star_mono (subset_iUnion A n) (mem_star.mpr ⟨U, hU', hm, ht⟩)

theorem ccc (h : StronglyStarLindelof X) : ∀ S : Set (Set X),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S ho hd
  obtain ⟨A, ha, hs⟩ := open_family h fun U hU ↦ (ho U hU).1
  have hit (U : S) : (A ∩ U.val).Nonempty := by
    obtain ⟨x, hx⟩ := (ho U U.property).2
    obtain ⟨V, hv, hV, hm⟩ := mem_star.mp (hs (mem_sUnion.mpr ⟨U, U.property, hx⟩))
    have he : V = U.val := by
      by_contra hn
      exact disjoint_left.mp (hd hv U.property hn) hV hx
    exact he ▸ hm
  choose f hf using hit
  have hi : Function.Injective f := by
    intro U V he
    apply Subtype.ext
    by_contra hn
    exact disjoint_left.mp (hd U.property V.property hn) (hf U).2 (he.symm ▸ (hf V).2)
  exact countable_coe_iff.mp (countable_univ_iff.mp
    ((ha.preimage hi).mono fun U _ ↦ (hf U).1))

end TopologyByExample.StarCover.StronglyStarLindelof
