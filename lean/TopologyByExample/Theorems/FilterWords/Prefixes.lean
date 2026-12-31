/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Predecessors
public import TopologyByExample.Theorems.FilterWords.Compact
public import TopologyByExample.Theorems.CountableCompactSubsets

/-!
# Compact sets and their prefixes

Adding all prefixes to a compact set preserves compactness. If only
countably many child cones at each node meet a set, there are only
countably many prefixes at each depth.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- The prefix closure includes all ancestors, not just the words
of the original set. -/
def prefixes (K : Set (Tree F)) : Set (Tree F) := {s | ∃ t ∈ K, t ∈ cone s}

/-- Compactness is preserved by prefix closure. -/
theorem compact_prefixes {K : Set (Tree F)} (hk : IsCompact K) :
    IsCompact (prefixes K) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {J} U ho hc ↦ ?_
  have aux (x : K) : ∃ A ∈ F, ∃ I : Finset J, ∀ y ∈ star x.val A, ∀ z,
      y ∈ cone z → z ∈ ⋃ i ∈ I, U i := by
    obtain ⟨j,hj⟩ := mem_iUnion.mp (hc (show x.val ∈ prefixes K from
      ⟨x.val,x.property,self_mem_cone _⟩))
    obtain ⟨I,hi⟩ := (finite_ancestors x.val).isCompact.elim_finite_subcover U ho
      (fun _ h ↦ hc ⟨_,x.property,h⟩)
    refine ⟨_,allowed_mem (ho j) hj,insert j I,fun y hy z hz ↦ ?_⟩
    rcases le_total (List.length x.val) (List.length z) with h | h
    · exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_self _ _,
        star_subset hj Subset.rfl (intermediate hy hz h)⟩
    obtain ⟨i,hm,hu⟩ := mem_iUnion₂.mp (hi
      (List.suffix_of_suffix_length_le hz (star_subset_cone _ _ hy) h))
    exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_of_mem hm,hu⟩
  choose A ha I hi using aux
  obtain ⟨E,he⟩ := hk.elim_finite_subcover (fun x : K ↦ star x.val (A x))
    (fun x ↦ isOpen_star _ (ha x))
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x,hx⟩,centre _ _⟩)
  refine ⟨E.biUnion I,?_⟩
  rintro z ⟨y,hy,hz⟩
  obtain ⟨x,hx,hm⟩ := mem_iUnion₂.mp (he hy)
  obtain ⟨i,hj,hu⟩ := mem_iUnion₂.mp (hi x _ hm _ hz)
  exact mem_iUnion₂.mpr ⟨i,Finset.mem_biUnion.mpr ⟨x,hx,hj⟩,hu⟩

/-- Countable branching bounds the number of words in a set. -/
theorem countable_of_branches {K : Set (Tree F)}
    (h : ∀ s, (branches s K).Countable) : K.Countable := by
  let P (n : ℕ) := {s ∈ prefixes K | List.length s = n}
  have hc (n : ℕ) : (P n).Countable := by
    induction n with
    | zero =>
      exact (countable_singleton ([] : Tree F)).mono fun _ hx ↦
        List.length_eq_zero_iff.mp hx.2
    | succ n ih =>
      refine (ih.biUnion fun s _ ↦ (h s).image fun a ↦ ext a s).mono ?_
      rintro x ⟨⟨y,hy,hm⟩,he⟩
      obtain ⟨_ | ⟨a,s⟩,rfl⟩ : ∃ l : List ι, x = l := ⟨x,rfl⟩
      · cases he
      have hs : y ∈ cone (ext a (show Tree F from s)) := hm
      exact mem_iUnion₂.mpr ⟨s,⟨⟨y,hy,cone_subset (ext_mem_cone _ _) hs⟩,
        Nat.succ.inj he⟩,a,⟨y,hy,hs⟩,rfl⟩
  refine (countable_iUnion hc).mono fun s hs ↦ ?_
  exact mem_iUnion.mpr ⟨List.length s,show s ∈ P (List.length s) from ⟨⟨_,hs,self_mem_cone _⟩,rfl⟩⟩

/-- Suppose every countable set of labels outside a fixed countable
exceptional set can be omitted. Then all compact subsets are countable. -/
theorem compact_sets_countable (ho : OmitsPoints F) {D : Set ι} (hd : D.Countable)
    (h : ∀ E : Set ι, E.Countable → Disjoint E D → Eᶜ ∈ F) :
    CompactSetsCountable (Tree F) := by
  intro K hk
  refine countable_of_branches fun s ↦ ?_
  have hf : (branches s K \ D).Finite := by
    by_contra hn
    obtain ⟨E,he,hc,hi⟩ := Set.Infinite.exists_subset_countable_infinite hn
    have hm : Disjoint E D := disjoint_left.mpr fun _ ha ↦ (he ha).2
    exact hi ((finite_branches_sdiff ho s hk (h E hc hm)).subset fun _ ha ↦
      ⟨(he ha).1,fun hn ↦ hn ha⟩)
  exact (hf.countable.union hd).mono fun _ hm ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hm,hn⟩

end TopologyByExample.FilterTree
