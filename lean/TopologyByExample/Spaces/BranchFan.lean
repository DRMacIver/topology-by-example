/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.DiscreteSubset

/-!
# The countably branching fan

The nodes of a countably branching tree are isolated. All branches converge
to one additional point. Deleting the minimal nodes outside each compact
set gives a k-cover which cannot be thinned to a countable k-cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BranchFan

/-- Write words with the most recently chosen letter first. -/
abbrev Node := List ℕ

/-- The tree and its single limit point. -/
inductive Space
  | pt (s : Node)
  | tip

open Space

instance : Nontrivial Space := ⟨pt [], tip, by simp⟩

instance : Countable Space := by
  let f : Space → Option Node
    | pt x => some x
    | tip => none
  exact Function.Injective.countable (f := f) (by
    intro a b h
    cases a <;> cases b <;> simp_all [f])

/-- Each step adds a single letter. -/
def Branch (s : ℕ → Node) : Prop := ∀ n, ∃ a, s (n+1) = a :: s n

private theorem grows {s : ℕ → Node} (h : Branch s) {i j : ℕ} (hij : i < j) :
    s i <:+ s j ∧ (s i).length < (s j).length := by
  induction j, hij using Nat.le_induction with
  | base =>
    obtain ⟨a, ha⟩ := h i
    rw [ha]
    exact ⟨List.suffix_cons _ _, by simp⟩
  | succ j _ ih =>
    obtain ⟨a, ha⟩ := h j
    rw [ha]
    exact ⟨ih.1.trans (List.suffix_cons _ _), by simpa using ih.2.le⟩

instance : TopologicalSpace Space where
  IsOpen U := tip ∈ U → ∀ s, Branch s → ∀ᶠ n in atTop, pt (s n) ∈ U
  isOpen_univ := fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial
  isOpen_inter U V hu hv h s hs := (hu h.1 s hs).and (hv h.2 s hs)
  isOpen_sUnion U hu h s hs := by
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp h
    exact ((hu V hv) ht s hs).mono fun _ hm ↦ mem_sUnion.mpr ⟨_, hv, hm⟩

/-- Neighbourhoods of the tip contain tails of all branches. -/
theorem open_iff {U : Set Space} :
    IsOpen U ↔ tip ∈ U → ∀ s, Branch s → ∀ᶠ n in atTop, pt (s n) ∈ U := Iff.rfl

private theorem tendsto {s : ℕ → Node} (h : Branch s) :
    Tendsto (pt ∘ s) atTop (𝓝 tip) :=
  tendsto_nhds.mpr fun _ ho ht ↦ (open_iff.mp ho) ht s h

private theorem closed_antichain (A : Set Space)
    (h : ∀ s t : Node, pt s ∈ A → pt t ∈ A → s <:+ t → ¬s.length < t.length) :
    IsClosed A := by
  refine isOpen_compl_iff.mp (open_iff.mpr ?_)
  intro _ s hs
  by_cases he : ∃ i, pt (s i) ∈ A
  · obtain ⟨i, hi⟩ := he
    filter_upwards [eventually_gt_atTop i] with j hj
    exact fun hm ↦ h _ _ hi hm (grows hs hj).1 (grows hs hj).2
  exact Eventually.of_forall fun i hp ↦ he ⟨i, hp⟩

instance : T1Space Space := by
  constructor
  intro x
  apply closed_antichain
  intro s t hs ht
  have he : s = t := pt.inj (hs.trans ht.symm)
  simp [he]

instance : AlmostDiscreteSpace Space := by
  refine ⟨tip, ?_, ?_⟩
  · intro h
    have hb : Branch (fun n ↦ List.replicate n 0) :=
      fun n ↦ ⟨0, List.replicate_succ⟩
    obtain ⟨n, hn⟩ := ((open_iff.mp h) (mem_singleton _) _ hb).exists
    simp at hn
  rintro (s | _) h
  · exact open_iff.mpr (by simp)
  exact (h rfl).elim

private theorem missing_child {K : Set Space} (hk : IsCompact K) (s : Node) :
    ∃ a, pt (a :: s) ∉ K := by
  let C := range (fun a ↦ pt (a :: s))
  have hc (A : Set Space) (h : A ⊆ C) : IsClosed A := by
    apply closed_antichain
    intro x y hx hy
    obtain ⟨a, ha⟩ := h hx
    obtain ⟨b, hb⟩ := h hy
    rw [← pt.inj ha, ← pt.inj hb]
    simp
  have hd : IsDiscrete C := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun A h ↦ ⟨A, hc _ h, inter_eq_self_of_subset_left h⟩
  have hi : C.Infinite := infinite_range_of_injective fun _ _ he ↦ by simpa using he
  by_contra! hall
  exact hi ((hk.of_isClosed_subset (hc _ Subset.rfl) (range_subset_iff.mpr hall)).finite hd)

/-- Remove exactly the minimal nodes outside the compact set. -/
private def neighbourhood (K : Set Space) : Set Space := insert tip
  {p | ∃ s, p = pt s ∧ (pt s ∈ K ∨ ∃ t : Node, t <:+ s ∧ t.length < s.length ∧ pt t ∉ K)}

private theorem node_mem {s : Node} {K : Set Space} :
    pt s ∈ neighbourhood K ↔ pt s ∈ K ∨
      ∃ t : Node, t <:+ s ∧ t.length < s.length ∧ pt t ∉ K := by
  simp [neighbourhood]

private theorem neighbourhood_open (K : Set Space) : IsOpen (neighbourhood K) := by
  apply isClosed_compl_iff.mp
  apply closed_antichain
  intro s t hs ht hst hlt
  exact ht (node_mem.mpr (.inr ⟨s, hst, hlt, fun h ↦ hs (node_mem.mpr (.inl h))⟩))

private theorem escape (K : ℕ → Set Space) (hk : ∀ n, IsCompact (K n)) :
    ∃ A : Set Space, IsCompact A ∧ ∀ n, ¬A ⊆ neighbourhood (K n) := by
  choose d hd using fun n s ↦ missing_child (hk n) s
  let s : ℕ → Node := Nat.rec [] fun n x ↦ d n x :: x
  have hs : Branch s := fun n ↦ ⟨d n (s n), rfl⟩
  refine ⟨_, (tendsto hs).isCompact_insert_range, fun n hn ↦ ?_⟩
  have ha (i : ℕ) := node_mem.mp (hn (Or.inr (mem_range_self i)))
  have h (i : ℕ) (t : Node) (ht : t <:+ s i) : pt t ∈ K n := by
    induction i generalizing t with
    | zero =>
      have he : t = [] := by simpa [s] using ht
      rw [he]
      simpa [s] using ha 0
    | succ i ih =>
      obtain ⟨a, he⟩ := hs i
      rw [he] at ht
      rcases List.suffix_cons_iff.mp ht with rfl | h'
      · rcases ha (i+1) with h' | ⟨y, hy, hy', hy''⟩
        · exact he ▸ h'
        rw [he] at hy hy'
        rcases List.suffix_cons_iff.mp hy with rfl | h''
        · exact (lt_irrefl _ hy').elim
        exact (hy'' (ih _ h'')).elim
      exact ih _ h'
  exact hd n (s n) (h (n+1) (s (n+1)) (by rfl))

/-- The neighbourhoods obtained by removing minimal omitted nodes form a k-cover,
but a single branch defeats any countable selection. -/
theorem not_kLindelof : ¬ CoverGames.CountableSubcover .compact Space := by
  intro h
  let U := neighbourhood '' {K | IsCompact K}
  have cover : CoverGames.Covers .compact U := by
    intro K hk
    refine ⟨_, ⟨K, hk, rfl⟩, ?_⟩
    rintro (s | _) hs
    · exact node_mem.mpr (.inl hs)
    exact mem_insert _ _
  have hu : CoverGames.Legal .compact U := by
    refine ⟨⟨_, ∅, isCompact_empty, rfl⟩, ?_, ?_, cover⟩
    · rintro _ ⟨K, _, rfl⟩
      exact neighbourhood_open _
    rintro _ ⟨K, hk, he⟩
    obtain ⟨A, _, ha⟩ := escape (fun _ ↦ K) (fun _ ↦ hk)
    exact ha 0 (he.symm ▸ subset_univ A)
  obtain ⟨V, hv, hc, hf⟩ := h.out U hu
  obtain ⟨v, hm, _⟩ := hf _ isCompact_empty
  have : Nonempty V := ⟨⟨v, hm⟩⟩
  have : Countable V := hc
  obtain ⟨e, he⟩ := exists_surjective_nat V
  choose K hk heq using fun n ↦ hv (e n).property
  obtain ⟨A, ha, hn⟩ := escape K hk
  obtain ⟨w, hw, hs⟩ := hf _ ha
  obtain ⟨n, hn'⟩ := he ⟨w, hw⟩
  exact hn n (by rw [heq, hn']; exact hs)

end TopologyByExample.BranchFan
