/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OrderedTree
public import TopologyByExample.Theorems.CountableClosed

/-!
# Size and category of the ordered tree

The first-level subtrees are disjoint nonempty open sets, and each must
contain a different basis element. Even at a single rank there are
uncountably many first-level children. Their set is closed discrete because
a small enough interval about the root misses that rank.

Every nonempty open set contains vertices of arbitrarily large depth, so
the tree is a countable union of nowhere dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Spaces.OrderedTree

open LotKey
open BranchCard (I)

private def subtree (x : List J) : Set X := {y | x <+: word y}

private theorem subtree_open (x : List J) : IsOpen (subtree x) := by
  apply isOpen_iff_mem_nhds.mpr
  intro y hy
  obtain ⟨a⟩ : Nonempty (A (word y)) := inferInstance
  refine Filter.mem_of_superset (Ioo_mem_nhds (lo_lt (word y) a) (lt_hi (word y) a)) ?_
  exact fun z hz ↦ List.IsPrefix.trans hy (interval (word y) (word z) a hz)

private theorem unique_branch (i j : J) {z : X} (hi : z ∈ subtree [i])
    (hj : z ∈ subtree [j]) : i = j := by
  have h := List.prefix_of_prefix_length_le hi hj le_rfl
  exact (List.cons.inj (h.eq_of_length rfl)).1

private theorem large : 𝔠 < #J := by
  rw [size]
  exact (Cardinal.cantor _).trans BranchCard.huge

/-- The first-level subtrees form an uncountable disjoint family of open sets. -/
theorem notCCC :
    ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  intro h
  let U := fun i : J ↦ subtree [i]
  have hx (i : J) : pt [i] ∈ U i := List.prefix_refl _
  have hi : Function.Injective U := fun i j he ↦
    unique_branch i j (hx i) (show pt [i] ∈ U j from he ▸ hx i)
  have hc : (range U).Countable := by
    apply h
    · rintro _ ⟨i, rfl⟩
      exact ⟨subtree_open _, _, hx i⟩
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact disjoint_left.mpr fun _ ha hb ↦ hne (congrArg U (unique_branch _ _ ha hb))
  have hle := mk_le_aleph0_iff.mpr hc.to_subtype
  rw [mk_range_eq U hi] at hle
  exact large.not_ge (hle.trans aleph0_lt_continuum.le)

/-- Distinct first-level subtrees require distinct basis elements. -/
theorem notWeight : ¬WeightAtMostContinuum X := by
  rintro ⟨B, hb, hB⟩
  choose V hv hx hs using fun i : J ↦ hb.exists_subset_of_mem_open
    (show pt [i] ∈ subtree [i] from List.prefix_refl _) (subtree_open [i])
  refine large.not_ge ((mk_le_of_injective (f := fun i ↦ (⟨V i, hv i⟩ : B)) ?_).trans hB)
  intro i j he
  have he' : V i = V j := congrArg Subtype.val he
  exact unique_branch i j (hs i (hx i)) (hs j (he' ▸ hx i))

/-- At any fixed rank, the left children of the root form a closed discrete set. -/
theorem notLindelof : ¬LindelofSpace X := by
  obtain ⟨a⟩ : Nonempty (A []) := inferInstance
  obtain ⟨b, hb⟩ := next [] a
  let j (t : I) : J := (true, (code A []).symm (toLex (a, (t : Tie))))
  let child (t : I) := pt [j t]
  have hinj : Function.Injective child := by
    intro t u h
    have he : j t = j u := (List.cons.inj h).1
    have he' : toLex (a, (t : Tie)) = toLex (a, (u : Tie)) :=
      (code A []).symm.injective (congrArg Prod.snd he)
    exact congrArg (fun z ↦ (ofLex z).2) he'
  let D := range child
  have : Uncountable D := by
    apply aleph0_lt_mk_iff.mp
    rw [show #D = #I from mk_range_eq child hinj, ← size]
    exact aleph0_lt_continuum.trans large
  have avoid (t : I) : child t ∉ Ioo (lo [] b) (hi [] b) := by
    have hr : LotKey.rank A [] (j t) < b := by simpa [LotKey.rank, j] using hb
    intro h
    rcases LotKey.exclude A [] b _ hr with hl | hr'
    · exact h.1.not_ge (LotOrder.less _ (key_injective A) [] _ _ [] [] hl).le
    exact h.2.not_ge (LotOrder.less _ (key_injective A) [] _ _ [] [] hr').le
  have isolate (z : X) : ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ U ∩ D ⊆ {z} := by
    change ∃ U : Set X, IsOpen U ∧ pt (word z) ∈ U ∧ U ∩ D ⊆ {pt (word z)}
    cases word z with
    | nil =>
      refine ⟨_, isOpen_Ioo, ⟨lo_lt [] b, lt_hi [] b⟩, ?_⟩
      rintro _ ⟨h, t, rfl⟩
      exact (avoid t h).elim
    | cons i l =>
      refine ⟨_, subtree_open (i :: l), List.prefix_refl _, ?_⟩
      rintro _ ⟨h, t, rfl⟩
      have hp : i :: l <+: [j t] := h
      exact (hp.eq_of_length_le (by simp)).symm
  have hc : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro z hz
    obtain ⟨U, ho, hu, hs⟩ := isolate z
    refine Filter.mem_of_superset (ho.mem_nhds hu) ?_
    intro w hw hd
    exact hz ((show w = z from hs ⟨hw, hd⟩) ▸ hd)
  have : DiscreteTopology D := by
    rw [discreteTopology_subtype_iff']
    intro z hz
    obtain ⟨U, ho, hu, hs⟩ := isolate z
    exact ⟨U, ho, Subset.antisymm hs (singleton_subset_iff.mpr ⟨hu, hz⟩)⟩
  exact CountableClosed.notLindelof D hc

/-- The open dense sets of vertices of depth at least n have empty intersection. -/
theorem notBaire : ¬BaireSpace X := by
  intro h
  let U := fun n : ℕ ↦ {x : X | n ≤ (word x).length}
  have ho (n : ℕ) : IsOpen (U n) := by
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    refine Filter.mem_of_superset ((subtree_open (word x)).mem_nhds
      (show x ∈ subtree (word x) from List.prefix_refl _)) ?_
    exact fun _ hy ↦ le_trans hx (List.IsPrefix.length_le hy)
  have hd (n : ℕ) : Dense (U n) := by
    induction n with
    | zero => exact fun x ↦ subset_closure (Nat.zero_le _)
    | succ n ih =>
      rw [dense_iff_inter_open]
      intro V hv hn
      obtain ⟨x, hx, hxu⟩ := ih.inter_open_nonempty V hv hn
      obtain ⟨l, r, ⟨hl, hr⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds hx)
      obtain ⟨a, ha⟩ := approach (word x) (word l) hl
      refine ⟨lo (word x) a, hs ⟨ha, (lo_lt _ _).trans hr⟩, ?_⟩
      change n + 1 ≤ (word x ++ [left A (word x) a]).length
      simpa using Nat.succ_le_succ (show n ≤ (word x).length from hxu)
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat ho hd).nonempty
  exact Nat.not_succ_le_self _ (mem_iInter.mp hx ((word x).length + 1))

end TopologyByExample.Spaces.OrderedTree
