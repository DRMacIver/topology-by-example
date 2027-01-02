/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.InfinitePairs

/-!
# Centred covers under Martin's axiom

Suppose a preorder is covered by countably many pieces on each of which
all antichains are finite. Under Martin's axiom at ℵ₁ every family indexed
by at most ℵ₁ elements is covered by countably many centred sets.

A condition assigns indices to finitely many coordinates, requiring a
common upper bound in the preorder at each coordinate. The bounds are
witnesses rather than part of the condition, so the preorder may live in
a larger universe than the indexing set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

section

open Set Cardinal

namespace TopologyByExample.SetTheory

variable {P : Type*} [Preorder P] {ι : Type}

private theorem compatible_subset {α : Type*} (g : α → P) {A : Set α} (ha : A.Infinite)
    {C : Set P} (hc : ∀ x ∈ A, g x ∈ C)
    (hfin : ∀ B ⊆ C, IsForcingAntichain B → B.Finite) :
    ∃ B ⊆ A, B.Infinite ∧ B.Pairwise (fun x y ↦ Compatible (g x) (g y)) := by
  obtain ⟨B, hb, hi, hp | hp⟩ := infinite_pairwise_or_pairwise_not
    (R := fun x y ↦ Compatible (g x) (g y)) ha
    (by rintro x y ⟨z, hx, hy⟩; exact ⟨z, hy, hx⟩)
  · exact ⟨B, hb, hi, hp⟩
  have h : (g '' B).Finite := by
    refine hfin _ (image_subset_iff.mpr fun x hx ↦ hc x (hb hx)) ?_
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
    exact hp hx hy (fun e ↦ hxy (congrArg g e))
  obtain ⟨x, hx, y, hy, hne, he⟩ := hi.exists_ne_map_eq_of_mapsTo
    (show MapsTo g B (g '' B) from mapsTo_image _ _) h
  exact (hp hx hy hne ⟨g y, he.le, le_rfl⟩).elim

/-- Simultaneous compatibility on finitely many coordinates. -/
private theorem thin {α : Type*} (g : ℕ → α → P) (C : ℕ → Set P)
    (hfin : ∀ n, ∀ A ⊆ C n, IsForcingAntichain A → A.Finite)
    {A : Set α} (ha : A.Infinite) (m : ℕ)
    (hc : ∀ n < m, ∃ k, ∀ x ∈ A, g n x ∈ C k) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ n < m, B.Pairwise fun x y ↦ Compatible (g n x) (g n y) := by
  induction m with
  | zero => exact ⟨A, Subset.rfl, ha, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ m ih =>
    obtain ⟨B, hb, hi, hp⟩ := ih fun n hn ↦ hc n (Nat.lt_succ_of_lt hn)
    obtain ⟨k, hk⟩ := hc m (Nat.lt_succ_self _)
    obtain ⟨D, hd, hi', ht⟩ :=
      compatible_subset (g m) hi (fun x hx ↦ hk x (hb hx)) (hfin k)
    refine ⟨D, hd.trans hb, hi', fun n hn ↦ ?_⟩
    rcases (Nat.le_of_lt_succ hn).eq_or_lt with rfl | h
    · exact ht
    · exact (hp n h).mono hd

private abbrev Conditions (f : ι → P) :=
  {s : Set (ℕ × ι) // (∃ m, ∀ n i, (n, i) ∈ s → n < m) ∧
    ∀ n, ∃ u : P, ∀ i, (n, i) ∈ s → f i ≤ u}

private theorem ccc_conditions (f : ι → P) (C : ℕ → Set P)
    (hC : ∀ p, ∃ n, p ∈ C n) (hfin : ∀ n, ∀ A ⊆ C n, IsForcingAntichain A → A.Finite) :
    CCC (Conditions f) := by
  intro A ha
  choose size hs using fun p : Conditions f ↦ p.property.1
  choose g hg using fun n (p : Conditions f) ↦ p.property.2 n
  choose colour hcolour using hC
  let code (p : Conditions f) : Σ m : ℕ, Fin m → ℕ :=
    ⟨size p, fun n ↦ colour (g n p)⟩
  let B (d) := {p ∈ A | code p = d}
  have hb (d) : (B d).Finite := by
    by_contra hi
    have hc (n) (hn : n < d.1) : ∃ k, ∀ p ∈ B d, g n p ∈ C k := by
      refine ⟨d.2 ⟨n, hn⟩, fun p hp ↦ ?_⟩
      have he := hp.2
      subst d
      exact hcolour _
    obtain ⟨D, hd, hD, ht⟩ := thin g C hfin hi d.1 hc
    obtain ⟨p, hp, q, hq, hne⟩ := hD.nontrivial
    apply ha p (hd hp).1 q (hd hq).1 hne
    have hm (r : Conditions f) (hr : r ∈ D) : size r = d.1 :=
      congrArg Sigma.fst (hd hr).2
    have hsize : ∀ n i, (n, i) ∈ p.val ∪ q.val → n < d.1 := by
      rintro n i (h | h)
      · exact (hs p n i h).trans_eq (hm p hp)
      · exact (hs q n i h).trans_eq (hm q hq)
    refine ⟨⟨p.val ∪ q.val, ⟨d.1, hsize⟩, fun n ↦ ?_⟩, subset_union_left, subset_union_right⟩
    by_cases hn : n < d.1
    · obtain ⟨u, hu, hu'⟩ := ht n hn hp hq hne
      refine ⟨u, ?_⟩
      rintro i (h | h)
      · exact (hg n p i h).trans hu
      · exact (hg n q i h).trans hu'
    exact ⟨g n p, fun i h ↦ (hn (hsize n i h)).elim⟩
  have hcount : (⋃ d, B d).Countable := countable_iUnion fun d ↦ (hb d).countable
  exact hcount.mono fun p hp ↦ mem_iUnion_of_mem (code p) (show p ∈ B (code p) from ⟨hp, rfl⟩)

private theorem cofinal_coord (f : ι → P) (i : ι) :
    IsCofinal {p : Conditions f | ∃ n, (n, i) ∈ p.val} := by
  intro p
  obtain ⟨m, hm⟩ := p.property.1
  refine ⟨⟨insert (m, i) p.val, ⟨m + 1, ?_⟩, ?_⟩, ⟨m, mem_insert _ _⟩, subset_insert _ _⟩
  · rintro n j (h | h)
    · exact (congrArg Prod.fst h).trans_lt (Nat.lt_succ_self m)
    exact Nat.lt_succ_of_lt (hm _ _ h)
  · intro n
    by_cases hn : n = m
    · subst n
      refine ⟨f i, ?_⟩
      rintro j (h | h)
      · exact (congrArg f (congrArg Prod.snd h)).le
      exact (lt_irrefl m (hm _ _ h)).elim
    obtain ⟨u, hu⟩ := p.property.2 n
    exact ⟨u, fun j hj ↦ hu j (hj.resolve_left fun he ↦ hn (congrArg Prod.fst he))⟩

private def coord (f : ι → P) (G : Set (Conditions f)) (n : ℕ) : Set P :=
  {x | ∃ p ∈ G, ∃ i, (n, i) ∈ p.val ∧ x = f i}

private theorem centred_coord (f : ι → P) {G : Set (Conditions f)}
    (hG : IsPosetFilter G) (n : ℕ) : IsCentred (coord f G n) := by
  classical
  intro F hF
  have hb : ∃ p ∈ G, ∀ x ∈ F, ∃ i, (n, i) ∈ p.val ∧ x = f i := by
    induction F using Finset.induction_on with
    | empty => exact ⟨_, hG.1.choose_spec, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
    | @insert x F _ ih =>
      obtain ⟨p, hp, i, hi, he⟩ := hF (Finset.mem_insert_self x F)
      obtain ⟨q, hq, hq'⟩ := ih fun _ hx ↦ hF (Finset.mem_insert_of_mem hx)
      obtain ⟨r, hr, hpr, hqr⟩ := hG.2.1 p hp q hq
      refine ⟨r, hr, fun y hy ↦ ?_⟩
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact ⟨i, hpr hi, he⟩
      obtain ⟨j, hj, he'⟩ := hq' y hy
      exact ⟨j, hqr hj, he'⟩
  obtain ⟨p, _, hp⟩ := hb
  obtain ⟨u, hu⟩ := p.property.2 n
  refine ⟨u, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, rfl⟩ := hp x hx
  exact hu i hi

/-- Under MA at ℵ₁ a family of size at most ℵ₁ in a preorder with the σ-finite
chain condition can be covered by countably many centred subsets of the preorder. -/
public theorem centred_cover_of_ma [Nonempty P] (hMA : MartinsAxiomKappa ℵ₁)
    (f : ι → P) (hι : #ι ≤ ℵ₁) (C : ℕ → Set P) (hC : ∀ p, ∃ n, p ∈ C n)
    (hfin : ∀ n, ∀ A ⊆ C n, IsForcingAntichain A → A.Finite) :
    ∃ D : ℕ → Set P, (∀ n, IsCentred (D n)) ∧ ∀ i, ∃ n, f i ∈ D n := by
  have : Nonempty (Conditions f) :=
    ⟨⟨∅, ⟨0, fun _ _ h ↦ h.elim⟩, fun _ ↦ ⟨Classical.arbitrary P, fun _ h ↦ h.elim⟩⟩⟩
  let dense (i : ι) := {p : Conditions f | ∃ n, (n, i) ∈ p.val}
  obtain ⟨G, hG, hmeet⟩ := (martinsAxiomKappa_iff_cofinal ℵ₁).mp hMA (Conditions f)
    (ccc_conditions f C hC hfin) (range dense)
    (by rintro _ ⟨i, rfl⟩; exact cofinal_coord f i) (mk_range_le.trans hι)
  refine ⟨coord f G, centred_coord f hG, fun i ↦ ?_⟩
  obtain ⟨p, hp, n, hn⟩ := hmeet (dense i) (mem_range_self _)
  exact ⟨n, p, hp, i, hn, rfl⟩

end TopologyByExample.SetTheory

end
