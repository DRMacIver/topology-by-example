/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.Laver

/-!
# Miller trees of finite sequences

A Miller tree is closed under initial segments. Every node extends
to a splitting node, and every splitting node has infinitely many
immediate successors. We use arbitrary finite sequences of naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {S T s t u k : ZFSet.{u}}

/-- A node has unboundedly many immediate successor indices. -/
def MillerSplit (T t : ZFSet.{u}) : Prop :=
  ∀ N ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, N ∈ k ∧ snoc t k ∈ T

/-- The stem is a splitting node comparable with the entire tree. -/
def IsMillerStem (T s : ZFSet.{u}) : Prop :=
  s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧ MillerSplit T s

/-- The structural requirements on a family of finite sequences. -/
def MillerShape (T : ZFSet.{u}) : Prop :=
  ∅ ∈ T ∧ (∀ t ∈ T, ∀ u ∈ finSeqs ZFSet.omega, u ⊆ t → u ∈ T) ∧
    (∀ t ∈ T, ∃ u ∈ T, t ⊆ u ∧ MillerSplit T u) ∧
      ∀ t ∈ T, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ≠ j →
        snoc t i ∈ T → snoc t j ∈ T → MillerSplit T t

/-- Miller trees internal to the given model. -/
def IsMillerTree (M : Set ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  T ∈ M ∧ T ⊆ finSeqs ZFSet.omega ∧ MillerShape T

/-- A cone of a Miller tree, retaining all prefixes of its root. -/
abbrev millerSubtree (T t : ZFSet.{u}) : ZFSet.{u} := laverSubtree T t

section Structural

omit [TransitiveModel M]

/-- A splitting node stays splitting when its children are retained. -/
theorem MillerSplit.mono (h : MillerSplit S t) (hs : S ⊆ T) : MillerSplit T t := by
  intro N hn
  obtain ⟨k, hk, hnk, ht⟩ := h N hn
  exact ⟨k, hk, hnk, hs ht⟩

/-- Any finite prefix of a node of a Miller tree belongs to the tree. -/
theorem IsMillerTree.prefix_mem (h : IsMillerTree M T) (ht : t ∈ T)
    (hu : u ∈ finSeqs ZFSet.omega) (hut : u ⊆ t) : u ∈ T :=
  h.2.2.2.1 _ ht _ hu hut

/-- Every node extends to a splitting node. -/
theorem IsMillerTree.exists_split (h : IsMillerTree M T) (ht : t ∈ T) :
    ∃ u ∈ T, t ⊆ u ∧ MillerSplit T u := h.2.2.2.2.1 _ ht

/-- Distinct children already suffice for infinitely many children. -/
theorem IsMillerTree.split_of_two (h : IsMillerTree M T) (ht : t ∈ T)
    {i j : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega)
    (hne : i ≠ j) (hti : snoc t i ∈ T) (htj : snoc t j ∈ T) : MillerSplit T t :=
  h.2.2.2.2.2 _ ht _ hi _ hj hne hti htj

/-- Two immediate successors of a node on one branch agree. -/
theorem snoc_index_eq_of_subset {i j : ZFSet.{u}} (hu : u ∈ finSeqs ZFSet.omega)
    (hi : snoc t i ⊆ u) (hj : snoc t j ⊆ u) : i = j :=
  (finSeqs_isFunction hu).2 (dom t) i j (hi (mem_snoc.mpr (.inl rfl)))
    (hj (mem_snoc.mpr (.inl rfl)))

/-- A child comparable with another node must be a prefix of it,
unless that node is already a prefix of the parent. -/
theorem snoc_subset_of_comparable (ht : t ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hn : ¬ u ⊆ t) (hc : snoc t k ⊆ u ∨ u ⊆ snoc t k) : snoc t k ⊆ u := by
  rcases hc with h | h
  · exact h
  rcases (subset_snoc_iff hu ht hk).mp h with rfl | h
  · exact fun _ a ↦ a
  exact (hn h).elim

/-- Every node comparable with the entire tree is a prefix of each
splitting node. -/
theorem MillerSplit.above_trunk (h : MillerSplit T t) (hT : T ⊆ finSeqs ZFSet.omega)
    (ht : t ∈ T) (hu : u ∈ T) (hc : ∀ v ∈ T, v ⊆ u ∨ u ⊆ v) : u ⊆ t := by
  by_contra hn
  have hsub (k) (hk : k ∈ ZFSet.omega) (hm : snoc t k ∈ T) :=
    snoc_subset_of_comparable (hT ht) (hT hu) hk hn (hc _ hm)
  obtain ⟨i, hi, -, hti⟩ := h _ ZFSet.omega_zero
  obtain ⟨j, hj, hij, htj⟩ := h i hi
  have he := snoc_index_eq_of_subset (hT hu) (hsub i hi hti) (hsub j hj htj)
  exact ZFSet.mem_irrefl j (he ▸ hij)

/-- Stems extend when the tree is strengthened. -/
theorem IsMillerStem.subset_of_tree_subset (ht : IsMillerStem S t)
    (hT : T ⊆ finSeqs ZFSet.omega) (hsub : S ⊆ T) (hs : IsMillerStem T s) : s ⊆ t :=
  (ht.2.2.mono hsub).above_trunk hT (hsub ht.1) hs.1 hs.2.1

/-- A Miller tree has at most one stem. -/
theorem IsMillerStem.unique (hs : IsMillerStem T s) (hT : T ⊆ finSeqs ZFSet.omega)
    (ht : IsMillerStem T t) : s = t :=
  ZFSet.ext fun _ ↦ ⟨fun h ↦ ht.2.2.above_trunk hT ht.1 hs.1 hs.2.1 h,
    fun h ↦ hs.2.2.above_trunk hT hs.1 ht.1 ht.2.1 h⟩

/-- The cone keeps every split above its root. -/
theorem MillerSplit.subtree (h : MillerSplit T t) (hst : s ⊆ t) :
    MillerSplit (millerSubtree T s) t := by
  intro N hN
  obtain ⟨k, hk, hnk, hm⟩ := h N hN
  exact ⟨k, hk, hnk, ZFSet.mem_sep.mpr ⟨hm, .inr fun _ hx ↦ subset_snoc t k (hst hx)⟩⟩

/-- Restricting at a splitting node makes it the stem. -/
theorem MillerSplit.stem_subtree (h : MillerSplit T t) (ht : t ∈ T) :
    IsMillerStem (millerSubtree T t) t :=
  ⟨ZFSet.mem_sep.mpr ⟨ht, .inl fun _ hx ↦ hx⟩, fun _ hm ↦ (ZFSet.mem_sep.mp hm).2,
    h.subtree (fun _ hx ↦ hx)⟩

end Structural

/-- Restriction at any node of a Miller tree is a Miller tree. -/
theorem IsMillerTree.subtree (h : IsMillerTree M T) (ht : t ∈ T) :
    IsMillerTree M (millerSubtree T t) := by
  refine ⟨laverSubtree_mem h.1 (trans h.1 ht), fun _ hx ↦ h.2.1 (ZFSet.mem_sep.mp hx).1,
    ZFSet.mem_sep.mpr ⟨h.2.2.1, .inl (ZFSet.empty_subset _)⟩, ?_, ?_, ?_⟩
  · intro v hv w hw hwv
    obtain ⟨hv, hc⟩ := ZFSet.mem_sep.mp hv
    refine ZFSet.mem_sep.mpr ⟨h.prefix_mem hv hw hwv, ?_⟩
    rcases hc with hvt | htv
    · exact .inl fun _ hx ↦ hvt (hwv hx)
    exact finSeqs_prefix_linear hw (h.2.1 ht) (h.2.1 hv) hwv htv
  · intro v hv
    obtain ⟨hv, hvt | htv⟩ := ZFSet.mem_sep.mp hv
    · obtain ⟨w, hw, htw, hs⟩ := h.exists_split ht
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr htw⟩, fun _ hx ↦ htw (hvt hx), hs.subtree htw⟩
    obtain ⟨w, hw, hvw, hs⟩ := h.exists_split hv
    have htw : t ⊆ w := fun _ hx ↦ hvw (htv hx)
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr htw⟩, hvw, hs.subtree htw⟩
  intro v hv i hi j hj hne hvi hvj
  have hvt := (ZFSet.mem_sep.mp hv).1
  obtain ⟨hvi, hci⟩ := ZFSet.mem_sep.mp hvi
  obtain ⟨hvj, hcj⟩ := ZFSet.mem_sep.mp hvj
  apply (h.split_of_two hvt hi hj hne hvi hvj).subtree
  by_contra hn
  exact hne (snoc_index_eq_of_subset (h.2.1 ht)
    (snoc_subset_of_comparable (h.2.1 hvt) (h.2.1 ht) hi hn hci)
    (snoc_subset_of_comparable (h.2.1 hvt) (h.2.1 ht) hj hn hcj))

end TopologyByExample.Forcing
