/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Order.Zorn
import Mathlib.Data.Set.Pairwise.Lattice
import Mathlib.Topology.Closure

/-!
# A tree of open sets which shows that a space is not a Baire space

Let `G p`, `p ∈ P`, be nonempty open subsets of a space `Y` and let `R` be a relation on `P`.
Suppose that for every `p` and every nonempty open `H ⊆ G p` there is `q` with `R p q` and
`G q ⊆ H`, and that the sets `G (p n)` have no common point whenever `R (p n) (p (n + 1))` for
all `n` and `p 0` is a given element. Then `Y` is not a Baire space. This is the easy direction of
J. C. Oxtoby's characterization of Baire spaces by the Banach–Mazur game.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.BanachMazurTree

variable {Y P : Type*} [TopologicalSpace Y] {G : P → Set Y} {R : P → P → Prop}

private theorem exists_layer (hG : ∀ p, IsOpen (G p) ∧ (G p).Nonempty)
    (hR : ∀ p H, IsOpen H → H.Nonempty → H ⊆ G p → ∃ q, R p q ∧ G q ⊆ H) (p : P) :
    ∃ S : Set P, (∀ q ∈ S, R p q ∧ G q ⊆ G p) ∧ S.PairwiseDisjoint G ∧
      G p ⊆ closure (⋃ q ∈ S, G q) := by
  obtain ⟨S, hS⟩ := zorn_subset
    {S : Set P | (∀ q ∈ S, R p q ∧ G q ⊆ G p) ∧ S.PairwiseDisjoint G} fun c hc hch ↦ by
      refine ⟨⋃₀ c, ⟨fun q ⟨s, hs, hq⟩ ↦ (hc hs).1 q hq, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
      exact (pairwiseDisjoint_sUnion hch.directedOn).2 fun s hs ↦ (hc hs).2
  refine ⟨S, hS.prop.1, hS.prop.2, ?_⟩
  by_contra h
  obtain ⟨y, hy, hyc⟩ := not_subset.1 h
  obtain ⟨q, hpq, hq⟩ := hR p (G p ∩ (closure (⋃ q ∈ S, G q))ᶜ)
    ((hG p).1.inter isClosed_closure.isOpen_compl) ⟨y, hy, hyc⟩ inter_subset_left
  have hd : ∀ s ∈ S, Disjoint (G q) (G s) := fun s hs ↦ by
    refine disjoint_left.2 fun z hz hzs ↦ (hq hz).2 (subset_closure ?_)
    exact mem_biUnion hs hzs
  have hmem : q ∈ S := by
    refine hS.le_of_ge (y := insert q S) ⟨?_, ?_⟩ (subset_insert _ _) (mem_insert _ _)
    · rintro r (rfl | hr)
      · exact ⟨hpq, hq.trans inter_subset_left⟩
      · exact hS.prop.1 r hr
    · exact hS.prop.2.insert fun s hs _ ↦ hd s hs
  obtain ⟨z, hz⟩ := (hG q).2
  exact disjoint_left.1 (hd q hmem) hz hz

/-- A tree of nonempty open sets, refining every open set, all of whose branches have empty
intersection, shows that a space is not a Baire space. -/
theorem not_baireSpace (hG : ∀ p, IsOpen (G p) ∧ (G p).Nonempty)
    (hR : ∀ p H, IsOpen H → H.Nonempty → H ⊆ G p → ∃ q, R p q ∧ G q ⊆ H) (p₀ : P)
    (h0 : ∀ p : ℕ → P, p 0 = p₀ → (∀ n, R (p n) (p (n + 1))) → ⋂ n, G (p n) = ∅) :
    ¬ BaireSpace Y := by
  intro hB
  choose S hS hSd hSc using exists_layer hG hR
  let W : ℕ → Set P := fun n ↦ Nat.rec {p₀} (fun _ A ↦ ⋃ p ∈ A, S p) n
  have hW : ∀ n, W (n + 1) = ⋃ p ∈ W n, S p := fun n ↦ rfl
  have hd : ∀ n, (W n).PairwiseDisjoint G := fun n ↦ by
    induction n with
    | zero => exact pairwiseDisjoint_singleton _ _
    | succ n ih =>
      intro q hq r hr hqr
      simp only [hW, mem_iUnion] at hq hr
      obtain ⟨a, ha, hq⟩ := hq
      obtain ⟨b, hb, hr⟩ := hr
      by_cases hab : a = b
      · subst hab
        exact hSd a hq hr hqr
      · exact (ih ha hb hab).mono (hS a q hq).2 (hS b r hr).2
  let U : ℕ → Set Y := fun n ↦ ⋃ p ∈ W n, G p
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_biUnion fun p _ ↦ (hG p).1
  have hUc : ∀ n, G p₀ ⊆ closure (U n) := fun n ↦ by
    induction n with
    | zero => exact (subset_biUnion_of_mem (u := G) (mem_singleton p₀)).trans subset_closure
    | succ n ih =>
      refine ih.trans (closure_minimal (iUnion₂_subset fun p hp ↦ (hSc p).trans
        (closure_mono ?_)) isClosed_closure)
      exact biUnion_subset_biUnion_left fun q hq ↦ mem_biUnion hp hq
  have hD : Dense (⋂ n, U n ∪ (closure (G p₀))ᶜ) := by
    refine dense_iInter_of_isOpen (fun n ↦ (hUo n).union isClosed_closure.isOpen_compl)
      fun n x ↦ ?_
    rw [closure_union]
    by_cases hx : x ∈ closure (G p₀)
    · exact .inl (closure_minimal (hUc n) isClosed_closure hx)
    · exact .inr (subset_closure hx)
  obtain ⟨x, hx0, hx⟩ := hD.inter_open_nonempty _ (hG p₀).1 (hG p₀).2
  have h1 : ∀ n, ∃ p ∈ W n, x ∈ G p := fun n ↦ by
    rcases mem_iInter.1 hx n with h | h
    · simpa only [U, mem_iUnion, exists_prop] using h
    · exact (h (subset_closure hx0)).elim
  choose p hp hxp using h1
  refine (h0 p (hp 0) fun n ↦ ?_).le (mem_iInter.2 hxp)
  have h2 := hp (n + 1)
  simp only [hW, mem_iUnion] at h2
  obtain ⟨q, hq, h2⟩ := h2
  have h3 : p n = q := by
    by_contra hne
    exact disjoint_left.1 (hd n (hp n) hq hne) (hxp n) ((hS q _ h2).2 (hxp (n + 1)))
  rw [h3]
  exact (hS q _ h2).1

end TopologyByExample.OpenProblems.Resolved.BanachMazurTree

end
