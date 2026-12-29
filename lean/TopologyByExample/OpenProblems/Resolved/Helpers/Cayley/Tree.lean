/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Algebra.Group.TypeTags.Basic
public import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finsupp.Basic
import Mathlib.Order.Interval.Finset.Nat
public import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Data

/-!
# A locally finite tree with prescribed degrees

Each vertex receives the next block of children. Distinct degrees distinguish
the basis vectors in both the binary and ternary Cayley graphs.

The tree, its degree calculation and the bound for three fresh coordinates are adapted from
Evgenii Pavlov's `HomeomorphismProfilesPart03` and `HomeomorphismProfilesPart04`, written by
Antigravity (Google's Gemini 4 Neon) working under their direction. The bound is now stated
for any nontrivial coefficient semiring, and the construction of central translates from it
replaces separate calculations in those files.

This file was factored out and revised by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.Cayley

private def childStart : ℕ → ℕ
  | 0 => 1
  | n + 1 => childStart n + (if n = 0 then 10 else 5 * n + 9)

private theorem childStart_lt_succ (n : ℕ) : childStart n < childStart (n + 1) := by
  simp only [childStart]; split_ifs <;> omega

private theorem childStart_strictMono : StrictMono childStart :=
  strictMono_nat_of_lt_succ childStart_lt_succ

private theorem lt_childStart (n : ℕ) : n < childStart n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [childStart]; split_ifs <;> omega

private def isChild (p c : ℕ) : Prop :=
  childStart p ≤ c ∧ c < childStart (p + 1)

private instance (p c : ℕ) : Decidable (isChild p c) := by
  unfold isChild; infer_instance

private theorem isChild_lt {p c : ℕ} (h : isChild p c) : p < c :=
  lt_of_lt_of_le (lt_childStart p) h.1

private theorem isChild_unique {p₁ p₂ c : ℕ} (h1 : isChild p₁ c) (h2 : isChild p₂ c) :
    p₁ = p₂ := by
  rcases h1 with ⟨h1a, h1b⟩
  rcases h2 with ⟨h2a, h2b⟩
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hle : childStart (p₁ + 1) ≤ childStart p₂ := childStart_strictMono.monotone hlt
    omega
  · have hle : childStart (p₂ + 1) ≤ childStart p₁ := childStart_strictMono.monotone hgt
    omega

private theorem exists_parent {c : ℕ} (hc : 0 < c) : ∃ p : ℕ, isChild p c := by
  have hex : ∃ n : ℕ, c < childStart (n + 1) := ⟨c, lt_of_lt_of_le (lt_childStart c)
    (le_of_lt (childStart_lt_succ c))⟩
  let p := Nat.find hex
  have hp_spec : c < childStart (p + 1) := Nat.find_spec hex
  refine ⟨p, ?_, hp_spec⟩
  cases hp : p with
  | zero => exact hc
  | succ k =>
    have hnot : ¬(c < childStart (k + 1)) :=
      Nat.find_min hex (show k < Nat.find hex by omega)
    omega

/-- Two indices are adjacent when one is a child of the other. -/
public def treeAdj (i j : ℕ) : Prop :=
  isChild i j ∨ isChild j i

private instance (i j : ℕ) : Decidable (treeAdj i j) := by
  unfold treeAdj; infer_instance

/-- The tree has no loops. -/
public theorem treeAdj_irrefl (n : ℕ) : ¬treeAdj n n := by
  rintro (h | h) <;> exact Nat.lt_irrefl n (isChild_lt h)

/-- Adjacency in the tree is symmetric. -/
public theorem treeAdj_symm {i j : ℕ} (h : treeAdj i j) : treeAdj j i :=
  h.symm

/-- The endpoints of an edge are distinct. -/
public theorem treeAdj_ne {i j : ℕ} (h : treeAdj i j) : i ≠ j :=
  fun heq ↦ treeAdj_irrefl i (heq ▸ h)

/-- No three vertices form a triangle. -/
public theorem treeAdj_triangle_free {i j k : ℕ}
    (hij : treeAdj i j) (hjk : treeAdj j k) (hik : treeAdj i k) : False := by
  rcases hij with h1 | h1 <;> rcases hjk with h2 | h2 <;> rcases hik with h3 | h3
  · exact Nat.ne_of_lt (isChild_lt h1) (isChild_unique h3 h2)
  · have := isChild_lt h1; have := isChild_lt h2; have := isChild_lt h3; omega
  · exact Nat.ne_of_lt (isChild_lt h3) (isChild_unique h1 h2)
  · exact Nat.ne_of_gt (isChild_lt h3) (isChild_unique h1 h2)
  · exact Nat.ne_of_lt (isChild_lt h1) (isChild_unique h2 h3)
  · exact Nat.ne_of_lt (isChild_lt h2) (isChild_unique h1 h3)
  · have := isChild_lt h1; have := isChild_lt h2; have := isChild_lt h3; omega
  · exact Nat.ne_of_gt (isChild_lt h2) (isChild_unique h1 h3)

/-- A vertex property constant along edges is constant on the tree. -/
public theorem treeAdj_connected (P : ℕ → Prop)
    (hP : ∀ i j, treeAdj i j → (P i ↔ P j)) (n : ℕ) : P n ↔ P 0 := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rcases Nat.eq_zero_or_pos n with rfl | hpos
    · rfl
    · obtain ⟨p, hp⟩ := exists_parent hpos
      exact (hP p n (Or.inl hp)).symm.trans (ih p (isChild_lt hp))

/-- The children and the possible parent of a vertex. -/
public def treeNbrs (n : ℕ) : Finset ℕ :=
  Finset.Ico (childStart n) (childStart (n + 1)) ∪
    (Finset.range n).filter (fun p ↦ isChild p n)

/-- The finite neighbour list represents adjacency. -/
public theorem mem_treeNbrs_iff (n m : ℕ) : m ∈ treeNbrs n ↔ treeAdj n m := by
  simp only [treeNbrs, Finset.mem_union, Finset.mem_Ico, Finset.mem_filter, Finset.mem_range,
    treeAdj]
  constructor
  · rintro (h | ⟨_, h⟩)
    · exact Or.inl h
    · exact Or.inr h
  · rintro (h | h)
    · exact Or.inl h
    · exact Or.inr ⟨isChild_lt h, h⟩

/-- Vertex `n` has degree `5 * n + 10`, so its degree determines its index. -/
public theorem card_treeNbrs (n : ℕ) : (treeNbrs n).card = 5 * n + 10 := by
  have hdisj : Disjoint (Finset.Ico (childStart n) (childStart (n + 1)))
      ((Finset.range n).filter (fun p ↦ isChild p n)) := by
    rw [Finset.disjoint_left]
    intro m hm1 hm2
    rw [Finset.mem_Ico] at hm1
    rw [Finset.mem_filter, Finset.mem_range] at hm2
    have := lt_childStart n
    omega
  rw [treeNbrs, Finset.card_union_of_disjoint hdisj, Nat.card_Ico]
  cases n with
  | zero =>
    simp only [childStart, ↓reduceIte, Nat.reduceAdd, Nat.add_one_sub_one, Finset.range_zero,
        Finset.filter_empty, Finset.card_empty, add_zero, mul_zero, zero_add]
  | succ k =>
    obtain ⟨p, hp⟩ := exists_parent (Nat.succ_pos k)
    have hfilt : (Finset.range (k + 1)).filter (fun q ↦ isChild q (k + 1)) = {p} := by
      ext q
      simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_singleton]
      exact ⟨fun ⟨_, hq⟩ ↦ isChild_unique hq hp, fun hq ↦ hq ▸ ⟨isChild_lt hp, hp⟩⟩
    rw [hfilt, Finset.card_singleton]
    simp only [childStart, Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte]
    omega

/-- The first two children of the root are not adjacent. -/
public theorem not_treeAdj_1_2 : ¬treeAdj 1 2 := by decide

/-- A vector with a single specified coordinate has at most one support point. -/
public theorem card_support_single_le {α M : Type*} [Zero M] (a : α) (b : M) :
    (Finsupp.single a b).support.card ≤ 1 :=
  (Finset.card_le_card Finsupp.support_single_subset).trans (by simp)

/-- A vector supported at one index vanishes elsewhere. -/
public theorem single_ne {α M : Type*} [Zero M] {a a' : α} {b : M} (h : a ≠ a') :
    Finsupp.single a b a' = 0 :=
  Finsupp.single_eq_of_ne h.symm

/-- Three fresh basis vectors give at least three support points over any nontrivial
coefficient semiring. -/
public theorem fresh_support_ge_three {R : Type*} [Semiring R] [Nontrivial R]
    {u : ℕ →₀ R} {N : ℕ}
    (hu : ∀ k ∈ u.support, k < N) :
    3 ≤ (u + (Finsupp.single N 1 + Finsupp.single (N + 1) 1 +
        Finsupp.single (N + 2) 1)).support.card := by
  have hsub : ({N, N + 1, N + 2} : Finset ℕ) ⊆
      (u + (Finsupp.single N 1 + Finsupp.single (N + 1) 1 +
        Finsupp.single (N + 2) 1)).support := by
    intro x hx
    rw [Finsupp.mem_support_iff]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    have hu0 : u x = 0 := by
      by_contra h
      have hlt := hu x (Finsupp.mem_support_iff.mpr h)
      rcases hx with rfl | rfl | rfl <;> omega
    rcases hx with rfl | rfl | rfl <;>
      simp [hu0, Finsupp.single_eq_same, Finsupp.single_eq_of_ne]
  have hcard : ({N, N + 1, N + 2} : Finset ℕ).card = 3 := by
    rw [Finset.card_insert_of_notMem, Finset.card_pair] <;> simp
  exact hcard.symm.le.trans (Finset.card_le_card hsub)

/-- If every generator has at most two support points, then translating by three fresh
basis vectors moves a finite set off itself without creating an edge back to it. -/
public theorem of_support_le_two {R : Type} [Ring R] [Nontrivial R]
    {P : Multiplicative (ℕ →₀ R) → Prop}
    (hP : ∀ g, P g → (Multiplicative.toAdd g).support.card ≤ 2) :
    HasCentralTranslates P ∅ := by
  intro D
  let N := (D.sup fun g ↦ (Multiplicative.toAdd g).support.sup id) + 1
  let w : ℕ →₀ R :=
    Finsupp.single N 1 + Finsupp.single (N + 1) 1 + Finsupp.single (N + 2) 1
  have bound (d) (hd : d ∈ D) {k} (hk : k ∈ (Multiplicative.toAdd d).support) : k < N :=
    Nat.lt_succ_of_le ((Finset.le_sup (f := id) hk).trans
      (Finset.le_sup (f := fun g ↦ (Multiplicative.toAdd g).support.sup id) hd))
  refine ⟨Multiplicative.ofAdd w, fun t ↦ mul_comm _ _, fun t ht ↦ ?_⟩
  have far (d) (hd : d ∈ D) :
      3 ≤ (Multiplicative.toAdd (d⁻¹ * (t * Multiplicative.ofAdd w))).support.card := by
    rw [toAdd_mul, toAdd_inv, toAdd_mul, toAdd_ofAdd, ← add_assoc]
    apply fresh_support_ge_three
    intro k hk
    rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk | hk
    · rw [Finsupp.support_neg] at hk
      exact bound d hd hk
    · exact bound t ht hk
  refine ⟨fun ht' ↦ ?_, Set.notMem_empty _, fun d hd hg ↦ ?_⟩
  · simpa using far _ ht'
  · exact absurd ((far d hd).trans (hP _ hg)) (by decide)

end TopologyByExample.OpenProblems.Solutions.Cayley
