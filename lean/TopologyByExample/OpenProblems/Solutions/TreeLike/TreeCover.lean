/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Combinatorics.SimpleGraph.Acyclic
public import Mathlib.Topology.Basic
public import Mathlib.Data.Set.Card

/-!
# Tree covers and tree-like refinement

A *tree cover* of a space is a finite family of nonempty open sets covering it, no three of which
(with distinct indices) meet, together with a tree on the index set whose edges are exactly the
pairs of distinct indices whose sets meet. In other words, the nerve of the cover is the tree.

`HasTreeRefinements X` says that every finite open cover of `X` is refined by a finite open cover
whose nerve is a tree, written out with covers indexed by `Fin m`: no triple intersections, the
nerve is connected (every two indices are joined by a chain of meeting sets), and it has exactly
`m - 1` edges. The main result, `hasTreeRefinements_of_treeCovers`, reduces this to producing a tree
cover (over any finite index type) refining each finite open cover. Tree covers pull back along
continuous surjections (`IsTreeCover.preimage`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike

variable {X : Type*} [TopologicalSpace X]

/-- Every finite open cover of `X` has a finite open refinement indexed by `Fin m` (`m > 0`) whose
nerve is a tree: no three distinct members meet, any two indices are joined by a chain of meeting
members, and exactly `m - 1` pairs of distinct indices meet. -/
def HasTreeRefinements (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
    ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
      (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
      (∀ a b c : Fin m, a ≠ b → b ≠ c → a ≠ c → U a ∩ U b ∩ U c = ∅) ∧
      (∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
        p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
        ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) ∧
      {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1

/-- A finite family `U` of nonempty open sets covering `X` whose nerve is the tree `G`: distinct
indices are adjacent in `G` exactly when their sets meet, and no three distinct sets meet. -/
structure IsTreeCover {ι : Type*} (G : SimpleGraph ι) (U : ι → Set X) : Prop where
  /-- The index graph is a tree. -/
  isTree : G.IsTree
  /-- The members are open. -/
  isOpen : ∀ i, IsOpen (U i)
  /-- The members are nonempty. -/
  nonempty : ∀ i, (U i).Nonempty
  /-- The members cover the space. -/
  iUnion_eq : ⋃ i, U i = univ
  /-- Distinct indices are adjacent exactly when their members meet. -/
  adj_iff : ∀ i j, i ≠ j → (G.Adj i j ↔ (U i ∩ U j).Nonempty)
  /-- No three distinct members meet. -/
  inter_inter_eq_empty : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → U i ∩ U j ∩ U k = ∅

namespace IsTreeCover

variable {ι : Type*} {G : SimpleGraph ι} {U : ι → Set X}

/-- Reindexing a tree cover along a bijection of index types. -/
theorem comap_equiv {κ : Type*} (h : IsTreeCover G U) (e : κ ≃ ι) :
    IsTreeCover (G.comap e) (U ∘ e) where
  isTree := (SimpleGraph.Iso.comap e G).isTree_iff.mpr h.isTree
  isOpen i := h.isOpen (e i)
  nonempty i := h.nonempty (e i)
  iUnion_eq := by
    rw [← h.iUnion_eq]
    exact e.surjective.iUnion_comp U
  adj_iff i j hij := h.adj_iff (e i) (e j) (e.injective.ne hij)
  inter_inter_eq_empty i j k hij hjk hik :=
    h.inter_inter_eq_empty _ _ _ (e.injective.ne hij) (e.injective.ne hjk) (e.injective.ne hik)

/-- A tree cover pulls back to a tree cover along a continuous surjection. -/
theorem preimage {Y : Type*} [TopologicalSpace Y] (h : IsTreeCover G U) {p : Y → X}
    (hp : Continuous p) (hs : Function.Surjective p) :
    IsTreeCover G (fun i ↦ p ⁻¹' U i) where
  isTree := h.isTree
  isOpen i := hp.isOpen_preimage _ (h.isOpen i)
  nonempty i := (h.nonempty i).preimage hs
  iUnion_eq := by rw [← preimage_iUnion, h.iUnion_eq, preimage_univ]
  adj_iff i j hij := by
    rw [h.adj_iff i j hij, ← preimage_inter]
    exact ⟨fun hn ↦ hn.preimage hs, fun ⟨y, hy⟩ ↦ ⟨p y, hy⟩⟩
  inter_inter_eq_empty i j k hij hjk hik := by
    simp only [← preimage_inter, h.inter_inter_eq_empty i j k hij hjk hik, preimage_empty]

/-- A walk in the index graph gives a chain of consecutively meeting members. -/
theorem exists_chain (h : IsTreeCover G U) {a b : ι} (w : G.Walk a b) :
    ∃ (l : ℕ) (p : Fin (l + 1) → ι), p 0 = a ∧ p (Fin.last l) = b ∧
      ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty := by
  induction w with
  | nil => exact ⟨0, fun _ ↦ _, rfl, rfl, fun r ↦ r.elim0⟩
  | @cons u v c hadj w ih =>
    obtain ⟨l, p, hp0, hpl, hp⟩ := ih
    refine ⟨l + 1, Fin.cons u p, rfl, by simpa [Fin.cons_last] using hpl, fun r ↦ ?_⟩
    refine Fin.cases ?_ (fun r ↦ ?_) r
    · simp only [Fin.castSucc_zero, Fin.cons_zero, Fin.succ_zero_eq_one, Fin.cons_one]
      rw [hp0]
      exact (h.adj_iff u v hadj.ne).mp hadj
    · simpa [← Fin.succ_castSucc] using hp r

end IsTreeCover

/-- Every finite open cover of `X` is refined by a tree cover over some finite index type. -/
def HasTreeCovers (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
    ∃ (ι : Type) (_ : Fintype ι) (G : SimpleGraph ι) (U : ι → Set X),
      IsTreeCover G U ∧ ∀ j, ∃ i, U j ⊆ W i

/-- If every finite open cover of `X` is refined by a tree cover (over some finite index type),
then `X` has tree refinements in the sense of `HasTreeRefinements`. -/
theorem hasTreeRefinements_of_treeCovers [Nonempty X] (h : HasTreeCovers X) :
    HasTreeRefinements X := by
  classical
  intro k W hWo hWc
  obtain ⟨ι, _, G₀, U₀, hT₀, hR₀⟩ := h k W hWo hWc
  set m := Fintype.card ι
  let e : Fin m ≃ ι := (Fintype.equivFin ι).symm
  set G := G₀.comap e
  set U := U₀ ∘ e
  have hT : IsTreeCover G U := hT₀.comap_equiv e
  have hm : 0 < m := by
    obtain ⟨x⟩ := ‹Nonempty X›
    have hx : x ∈ ⋃ i, U₀ i := by rw [hT₀.iUnion_eq]; trivial
    obtain ⟨i, -⟩ := mem_iUnion.mp hx
    exact Fintype.card_pos_iff.mpr ⟨i⟩
  refine ⟨m, U, hm, fun j ↦ ⟨hT.isOpen j, hT.nonempty j, hR₀ (e j)⟩, hT.iUnion_eq,
    hT.inter_inter_eq_empty, fun a b ↦ ?_, ?_⟩
  · obtain ⟨w⟩ := hT.isTree.connected.preconnected a b
    obtain ⟨l, p, hp0, hpl, hp⟩ := hT.exists_chain w
    exact ⟨l, p, hp0, hpl, hp⟩
  · -- count the meeting pairs through the edge set of the tree
    have hcard := hT.isTree.card_edgeFinset
    rw [Fintype.card_fin] at hcard
    have key : {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard =
        G.edgeFinset.card := by
      rw [← Set.ncard_coe_finset, SimpleGraph.coe_edgeFinset]
      refine Set.ncard_congr (fun e _ ↦ s(e.1, e.2)) ?_ ?_ ?_
      · rintro ⟨a, b⟩ ⟨hab, hn⟩
        exact (hT.adj_iff a b hab.ne).mpr hn
      · rintro ⟨a, b⟩ ⟨c, d⟩ ⟨hab, -⟩ ⟨hcd, -⟩ hs
        rcases Sym2.eq_iff.mp hs with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · rfl
        · exact absurd (hab.trans hcd) (lt_irrefl _)
      · intro s hs
        induction s using Sym2.ind with
        | _ a b =>
          have hadj : G.Adj a b := hs
          rcases lt_or_gt_of_ne hadj.ne with hab | hba
          · exact ⟨(a, b), ⟨hab, (hT.adj_iff a b hadj.ne).mp hadj⟩, rfl⟩
          · refine ⟨(b, a), ⟨hba, (hT.adj_iff b a hadj.symm.ne).mp hadj.symm⟩, Sym2.eq_swap⟩
    rw [key]
    omega

end TopologyByExample.TreeLike
