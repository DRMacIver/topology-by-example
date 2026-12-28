/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Generic colourings of pairs from finite matches

Let `I` be a well-ordered set. We say that `I` has finite matches if for each family, indexed by an
initial segment, of sequences of finite partial functions with disjoint domains from the segment to
a set with two elements there is one function on the segment which extends a member of each
sequence. This holds after adding many Cohen reals.

If moreover the countable sequences of finite tuples of elements of `I` can be enumerated by `I`,
then a recursion gives a colouring `G` of pairs with the following property. If `D` is a sequence of
disjoint finite tuples, then for all sufficiently large `j₁ < … < jₘ` and all patterns there are
infinitely many `k` such that `G jᵢ` has the `i`-th pattern on the tuple `D k` for all `i`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function
open Cardinal hiding univ

public section

namespace TopologyByExample.OpenProblems.Resolved.LevelSpace

variable {I : Type} [LinearOrder I]

/-- Small families of sequences of disjoint finite partial functions have a common match. The sets
`P x k` and `Q x k` are the sets where the `k`-th partial function takes the first and the second
value. -/
@[expose] def HasFiniteMatches (I : Type) [LinearOrder I] : Prop :=
  ∀ a : I, ∀ P Q : Iio a → ℕ → Set (Iio a), (∀ x k, (P x k ∪ Q x k).Finite) →
    (∀ x k, Disjoint (P x k) (Q x k)) →
    (∀ x k k', k ≠ k' → Disjoint (P x k ∪ Q x k) (P x k' ∪ Q x k')) →
    ∃ g : Set (Iio a), ∀ x, ∃ k, P x k ⊆ g ∧ Disjoint (Q x k) g

/-- A common match for an arbitrary small index set. -/
private theorem exists_match (hI : HasFiniteMatches I) {J : Type} {b : I} (hJ : #J ≤ #(Iio b))
    {P Q : J → ℕ → Set I} (hb : ∀ x k, P x k ∪ Q x k ⊆ Iio b) (hf : ∀ x k, (P x k ∪ Q x k).Finite)
    (hd : ∀ x k, Disjoint (P x k) (Q x k))
    (hdd : ∀ x k k', k ≠ k' → Disjoint (P x k ∪ Q x k) (P x k' ∪ Q x k')) :
    ∃ g : Set I, ∀ x, ∃ k, P x k ⊆ g ∧ Disjoint (Q x k) g := by
  obtain ⟨u⟩ := (le_def _ _).mp hJ
  let T (R : J → ℕ → Set I) (y : Iio b) (k : ℕ) : Set (Iio b) := {p | ∃ x, u x = y ∧ p.val ∈ R x k}
  have hT (R : J → ℕ → Set I) (x k) (p : Iio b) : p ∈ T R (u x) k ↔ p.val ∈ R x k :=
    ⟨fun ⟨x', h, hp⟩ ↦ u.injective h ▸ hp, fun hp ↦ ⟨x, rfl, hp⟩⟩
  have hempty (R : J → ℕ → Set I) {y : Iio b} (hy : y ∉ range u) (k) : T R y k = ∅ :=
    eq_empty_of_forall_notMem fun p ⟨x, hx, _⟩ ↦ hy ⟨x, hx⟩
  have hun (x k) : T P (u x) k ∪ T Q (u x) k = Subtype.val ⁻¹' (P x k ∪ Q x k) := by
    ext p
    simp only [mem_union, hT, mem_preimage]
  have h1 (y k) : (T P y k ∪ T Q y k).Finite := by
    by_cases hy : y ∈ range u
    · obtain ⟨x, rfl⟩ := hy
      rw [hun]
      exact (hf x k).preimage Subtype.val_injective.injOn
    · rw [hempty P hy, hempty Q hy, union_empty]
      exact finite_empty
  have h2 (y k) : Disjoint (T P y k) (T Q y k) := by
    by_cases hy : y ∈ range u
    · obtain ⟨x, rfl⟩ := hy
      exact disjoint_left.mpr fun p h1 h2 ↦
        disjoint_left.mp (hd x k) ((hT P x k p).mp h1) ((hT Q x k p).mp h2)
    · rw [hempty P hy]
      exact empty_disjoint _
  have h3 (y k k') (hk : k ≠ k') : Disjoint (T P y k ∪ T Q y k) (T P y k' ∪ T Q y k') := by
    by_cases hy : y ∈ range u
    · obtain ⟨x, rfl⟩ := hy
      rw [hun, hun]
      exact (hdd x k k' hk).preimage _
    · rw [hempty P hy, hempty Q hy, union_empty]
      exact empty_disjoint _
  obtain ⟨g, hg⟩ := hI b (T P) (T Q) h1 h2 h3
  refine ⟨Subtype.val '' g, fun x ↦ ?_⟩
  obtain ⟨k, h1, h2⟩ := hg (u x)
  refine ⟨k, fun p hp ↦ ⟨⟨p, hb x k (.inl hp)⟩, h1 ((hT P x k _).mpr hp), rfl⟩,
    disjoint_left.mpr ?_⟩
  rintro _ hp ⟨p, hpg, rfl⟩
  exact disjoint_left.mp h2 ((hT Q x k p).mpr hp) hpg

/-- The members of a sequence of tuples on which the colours have the given patterns. -/
@[expose] def Selected (G : I → I → Bool) {n : ℕ} (D : ℕ → Fin n → Option I)
    (L : List (I × Finset ℕ)) : Set ℕ :=
  {k | ∀ c ∈ L, ∀ l i, D k l = some i → (G c.1 i = true ↔ l.val ∈ c.2)}

/-- A pattern is consistent with a sequence of tuples if it does not distinguish equal entries. -/
@[expose] def Consistent {n : ℕ} (D : ℕ → Fin n → Option I) (t : Finset ℕ) : Prop :=
  ∀ k l l' i, D k l = some i → D k l' = some i → (l.val ∈ t ↔ l'.val ∈ t)

/-- One step of the construction. -/
private theorem exists_step (hI : HasFiniteMatches I)
    (hcap : ∀ j : I, ∃ b, j ≤ b ∧ max #(Iio j) ℵ₀ ≤ #(Iio b))
    (Φ : I → (n : ℕ) × (ℕ → Fin n → Option I)) (G : I → I → Bool) (j : I) :
    ∃ g : I → Bool, ∀ ξ < j, ∀ L : List (I × Finset ℕ), (∀ c ∈ L, c.1 < j) → ∀ t : Finset ℕ,
      (∀ k k' l l' i, (Φ ξ).2 k l = some i → (Φ ξ).2 k' l' = some i → k = k') →
      (∀ k l i, (Φ ξ).2 k l = some i → i < j) → Consistent (Φ ξ).2 t →
      (Selected G (Φ ξ).2 L).Infinite →
      {k ∈ Selected G (Φ ξ).2 L |
        ∀ l i, (Φ ξ).2 k l = some i → (g i = true ↔ l.val ∈ t)}.Infinite := by
  classical
  let J := Iio j × List (Iio j × Finset ℕ) × Finset ℕ × ℕ
  let list (x : J) : List (I × Finset ℕ) := x.2.1.map fun c ↦ (c.1.val, c.2)
  let Good (x : J) : Prop :=
    (∀ k k' l l' i, (Φ x.1).2 k l = some i → (Φ x.1).2 k' l' = some i → k = k') ∧
    (∀ k l i, (Φ x.1).2 k l = some i → i < j) ∧ Consistent (Φ x.1).2 x.2.2.1 ∧
      (Selected G (Φ x.1).2 (list x)).Infinite
  have hφ (x : J) : ∃ φ : ℕ → ℕ, Injective φ ∧
      (Good x → ∀ k, φ k ∈ Selected G (Φ x.1).2 (list x) ∧ x.2.2.2 ≤ φ k) := by
    by_cases hx : Good x
    · have h1 : {k ∈ Selected G (Φ x.1).2 (list x) | x.2.2.2 ≤ k}.Infinite := by
        have h2 : Selected G (Φ x.1).2 (list x) \ {k | k < x.2.2.2} ⊆
            {k ∈ Selected G (Φ x.1).2 (list x) | x.2.2.2 ≤ k} :=
          fun k hk ↦ ⟨hk.1, not_lt.mp hk.2⟩
        exact (hx.2.2.2.sdiff (Set.finite_lt_nat x.2.2.2)).mono h2
      exact ⟨fun k ↦ h1.natEmbedding _ k, Subtype.val_injective.comp (h1.natEmbedding _).injective,
        fun _ k ↦ (h1.natEmbedding _ k).property⟩
    · exact ⟨id, injective_id, fun h ↦ (hx h).elim⟩
  choose φ hφi hφ using hφ
  let P (x : J) (k : ℕ) : Set I :=
    {i | Good x ∧ ∃ l, (Φ x.1).2 (φ x k) l = some i ∧ l.val ∈ x.2.2.1}
  let Q (x : J) (k : ℕ) : Set I :=
    {i | Good x ∧ ∃ l, (Φ x.1).2 (φ x k) l = some i ∧ l.val ∉ x.2.2.1}
  have hPQ {x k i} (h : i ∈ P x k ∪ Q x k) : Good x ∧ ∃ l, (Φ x.1).2 (φ x k) l = some i := by
    rcases h with ⟨h, l, hl, -⟩ | ⟨h, l, hl, -⟩
    · exact ⟨h, l, hl⟩
    · exact ⟨h, l, hl⟩
  obtain ⟨b, hjb, hb⟩ := hcap j
  have hJ : #J ≤ #(Iio b) := by
    refine le_trans ?_ hb
    have h0 : ℵ₀ ≤ max #(Iio j) ℵ₀ := le_max_right _ _
    have h1 : #(Iio j × Finset ℕ) ≤ max #(Iio j) ℵ₀ := by
      rw [mk_prod, lift_id, lift_id]
      exact mul_le_of_le h0 (le_max_left _ _) (mk_le_aleph0.trans h0)
    have h2 : #(List (Iio j × Finset ℕ)) ≤ max #(Iio j) ℵ₀ :=
      (mk_list_le_max _).trans (max_le h0 h1)
    have h3 : #(Finset ℕ × ℕ) ≤ max #(Iio j) ℵ₀ := mk_le_aleph0.trans h0
    change #(Iio j × List (Iio j × Finset ℕ) × Finset ℕ × ℕ) ≤ _
    rw [mk_prod, lift_id, lift_id, mk_prod, lift_id, lift_id]
    exact mul_le_of_le h0 (le_max_left _ _) (mul_le_of_le h0 h2 h3)
  have h1 (x k) : P x k ∪ Q x k ⊆ Iio b := fun i hi ↦ by
    obtain ⟨h, l, hl⟩ := hPQ hi
    exact (h.2.1 _ _ _ hl).trans_le hjb
  have h2 (x k) : (P x k ∪ Q x k).Finite := by
    refine ((finite_range fun l ↦ (Φ x.1).2 (φ x k) l).preimage
      (Option.some_injective I).injOn).subset fun i hi ↦ ?_
    obtain ⟨-, l, hl⟩ := hPQ hi
    exact ⟨l, hl⟩
  have h3 (x k) : Disjoint (P x k) (Q x k) := by
    refine disjoint_left.mpr ?_
    rintro i ⟨h, l, hl, hlt⟩ ⟨-, l', hl', hlt'⟩
    exact hlt' ((h.2.2.1 _ _ _ _ hl hl').mp hlt)
  have h4 (x k k') (hk : k ≠ k') : Disjoint (P x k ∪ Q x k) (P x k' ∪ Q x k') := by
    refine disjoint_left.mpr fun i hi hi' ↦ ?_
    obtain ⟨h, l, hl⟩ := hPQ hi
    obtain ⟨-, l', hl'⟩ := hPQ hi'
    exact hk (hφi x (h.1 _ _ _ _ _ hl hl'))
  obtain ⟨g, hg⟩ := exists_match hI hJ h1 h2 h3 h4
  refine ⟨fun i ↦ decide (i ∈ g), fun ξ hξ L hL t h1 h2 h3 h4 ↦ ?_⟩
  refine infinite_of_not_bddAbove fun ⟨m, hm⟩ ↦ ?_
  let L' : List (Iio j × Finset ℕ) := L.attach.map fun c ↦ (⟨c.val.1, hL _ c.property⟩, c.val.2)
  let x : J := (⟨ξ, hξ⟩, L', t, m + 1)
  have hx : list x = L := by
    simp only [list, x, L', List.map_map]
    exact List.attach_map_subtype_val L
  have hgood : Good x := ⟨h1, h2, h3, hx.symm ▸ h4⟩
  obtain ⟨k, hkP, hkQ⟩ := hg x
  obtain ⟨hk, hmk⟩ := hφ x hgood k
  rw [hx] at hk
  refine (hm ⟨hk, fun l i hi ↦ ?_⟩).not_gt hmk
  rw [decide_eq_true_iff]
  refine ⟨fun hig ↦ ?_, fun hl ↦ hkP ⟨hgood, l, hi, hl⟩⟩
  by_contra hl
  exact disjoint_left.mp hkQ ⟨hgood, l, hi, hl⟩ hig

/-- **Generic colourings.** -/
theorem exists_coloring [WellFoundedLT I] (hI : HasFiniteMatches I)
    (hcap : ∀ j : I, ∃ b, j ≤ b ∧ max #(Iio j) ℵ₀ ≤ #(Iio b))
    (hbdd : ∀ s : Set I, s.Countable → BddAbove s)
    {Φ : I → (n : ℕ) × (ℕ → Fin n → Option I)} (hΦ : Surjective Φ) :
    ∃ G : I → I → Bool, ∀ (n : ℕ) (D : ℕ → Fin n → Option I),
      (∀ k k' l l' i, D k l = some i → D k' l' = some i → k = k') →
      ∃ b, (∀ k l i, D k l = some i → i ≤ b) ∧ ∀ L : List (I × Finset ℕ),
        L.Pairwise (fun c c' ↦ c'.1 < c.1) → (∀ c ∈ L, b < c.1 ∧ Consistent D c.2) →
          (Selected G D L).Infinite := by
  classical
  choose g hg using exists_step hI hcap Φ
  let G : I → I → Bool := WellFounded.fix (wellFounded_lt (α := I)) fun j rec ↦
    g (fun j' ↦ if h : j' < j then rec j' h else fun _ ↦ false) j
  have hG (j : I) : G j = g (fun j' ↦ if j' < j then G j' else fun _ ↦ false) j :=
    WellFounded.fix_eq _ _ _
  refine ⟨G, fun n D hD ↦ ?_⟩
  obtain ⟨ξ, hξ⟩ := hΦ ⟨n, D⟩
  obtain ⟨b, hb⟩ := hbdd (insert ξ {i | ∃ q : ℕ × Fin n, D q.1 q.2 = some i})
    (((countable_range fun q : ℕ × Fin n ↦ D q.1 q.2).preimage_of_injOn
      (Option.some_injective I).injOn).insert ξ)
  have hDb (k l i) (h : D k l = some i) : i ≤ b := hb (mem_insert_of_mem _ ⟨(k, l), h⟩)
  refine ⟨b, hDb, fun L ↦ ?_⟩
  induction L with
  | nil =>
    intro _ _
    rw [show Selected G D [] = univ from eq_univ_of_forall fun k c hc ↦ (List.not_mem_nil hc).elim]
    exact infinite_univ
  | cons c L ih =>
    intro hp hc
    obtain ⟨hcL, hp⟩ := List.pairwise_cons.mp hp
    have h1 := ih hp fun c' hc' ↦ hc c' (List.mem_cons_of_mem _ hc')
    obtain ⟨hbc, hcon⟩ := hc c List.mem_cons_self
    let G' : I → I → Bool := fun j' ↦ if j' < c.1 then G j' else fun _ ↦ false
    have hsel : Selected G' D L = Selected G D L := by
      ext k
      refine forall₂_congr fun c' hc' ↦ ?_
      simp only [G', hcL c' hc', ↓reduceIte]
    have h2 := hg G' c.1 ξ ((hb (mem_insert _ _)).trans_lt hbc) L hcL c.2
    rw [hξ] at h2
    refine (h2 hD (fun k l i h ↦ (hDb k l i h).trans_lt hbc) hcon (hsel ▸ h1)).mono ?_
    rintro k ⟨hk, hk'⟩ c' hc' l i hi
    rcases List.mem_cons.mp hc' with rfl | hc'
    · rw [hG]
      exact hk' l i hi
    · exact (hsel ▸ hk : k ∈ Selected G D L) c' hc' l i hi

end TopologyByExample.OpenProblems.Resolved.LevelSpace
