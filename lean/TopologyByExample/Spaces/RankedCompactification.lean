/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedBlocks
public import TopologyByExample.Spaces.RelabelledRegularOpen
public import TopologyByExample.Spaces.RelabelledTests
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.TinyBundle025

/-!
# The compactification of the family with ranked labels

Countably many supporting blocks suffice to test adherence at infinity, even
though the intersections with compact Hausdorff subspaces fail to detect it.
The bottom level consists of continuum many isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.RelabelledBlocks

/-- Adherence at infinity is already detected by countably many supporting blocks. -/
theorem countablyTight (f : Labels) : CountablyTightSpace (OnePoint (Space f)) := by
  have : CountablyTightSpace (Space f) := CompactHausdorff.sequential_countablyTight
  apply countablyTightSpace_onePoint_iff.mpr
  intro s h
  apply compact_closure
  by_contra! hi
  obtain ⟨T, hT, htc, hti⟩ := hi.exists_subset_countable_infinite
  let C := ⋃ A ∈ T, block f A ∩ s
  have hs : C ⊆ s := iUnion₂_subset fun _ _ ↦ inter_subset_right
  have hc : C.Countable :=
    htc.biUnion fun A _ ↦ (InjectiveMAD.countable_block A).mono inter_subset_left
  apply hti
  refine (finite_support (h C hs hc)).subset fun A ha ↦ ?_
  refine (show (block f A ∩ s).Infinite from hT ha).mono ?_
  exact fun x hx ↦ ⟨hx.1, (show C ⊆ closure C from subset_closure) (mem_biUnion ha hx)⟩

end TopologyByExample.RelabelledBlocks

namespace TopologyByExample.RankedBlocks

/-- The compactification also has size continuum. -/
theorem cardinal_space : #Space = 𝔠 := by
  change #(Option InjectiveMAD.Space) = 𝔠
  rw [mk_option, cardinal_carrier, add_one_eq aleph0_le_continuum]

/-- Points of rank zero are isolated. -/
theorem isolated {x : Ground} (hx : rank x = ⊥) :
    IsOpen ({(x : Space)} : Set Space) := by
  have ho : IsOpen ({x} : Set Ground) := by
    intro A ha
    obtain ⟨y, hy⟩ := (InjectiveMAD.infinite_block A).nonempty
    have hlt := rank_lt (A := A) (x := y) hy
    exact (not_lt_of_ge (show rank y ≥ rank (RelabelledBlocks.label labels A) by
      rw [show RelabelledBlocks.label labels A = x from ha, hx]
      exact bot_le) hlt).elim
  simpa only [image_singleton] using OnePoint.isOpenEmbedding_coe.isOpenMap _ ho

/-- The isolated bottom level gives an uncountable disjoint family of opens. -/
theorem not_ccc :
    ¬ ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  let p (y : InjectiveMAD.Space) : Ground := levels.symm (⊥, y)
  let U (y : InjectiveMAD.Space) := ({(p y : Space)} : Set Space)
  have hc : (range U).Countable := by
    apply h
    · rintro _ ⟨y, rfl⟩
      have hp : rank (p y) = ⊥ := by
        change (levels (levels.symm (⊥, y))).1 = ⊥
        rw [Equiv.apply_symm_apply]
      exact ⟨isolated hp, singleton_nonempty _⟩
    · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
      exact disjoint_singleton.mpr fun he ↦ hne (congrArg singleton he)
  have hi : Function.Injective U := fun _ _ h ↦
    congrArg Prod.snd (levels.symm.injective (OnePoint.coe_injective (singleton_injective h)))
  have : Countable InjectiveMAD.Space := countable_univ_iff.mp
    ((hc.preimage hi).mono fun x _ ↦ (⟨x, rfl⟩ : U x ∈ range U))
  exact aleph0_lt_continuum.not_ge (cardinal_carrier ▸ mk_le_aleph0 (α := InjectiveMAD.Space))

end TopologyByExample.RankedBlocks
