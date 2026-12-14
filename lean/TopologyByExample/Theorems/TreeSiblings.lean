/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Basic.Countable.Basic
public import Mathlib.Basic.Denumerable
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Data.Nat.Find

/-!
# Sibling pairs in the binary tree

Number the nonempty finite binary words by the natural numbers. Each path
meets one node per level. Two paths can contain a sibling pair only at their
first disagreement. Thus finitely many paths contain only finitely many such
pairs. Yet after cutting off any finite initial segment on each path we can
still find two remaining siblings. Indeed two paths must have chosen the
same cut node, and their first disagreement lies beyond it.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Spaces.Incidence.Tree

/-- An infinite binary path. -/
abbrev Path := ℕ → Bool

/-- Number the words, keeping the length as part of the code. -/
def number : (Σ n : ℕ, Fin (n + 1) → Bool) ≃ ℕ := by
  have : Infinite (Σ n : ℕ, Fin (n + 1) → Bool) :=
    Infinite.of_injective (fun n : ℕ ↦ (⟨n, fun _ ↦ false⟩ : Σ k : ℕ, Fin (k + 1) → Bool))
      (fun _ _ h ↦ congrArg Sigma.fst h)
  exact Classical.choice nonempty_equiv_of_countable

/-- The word formed by the first n + 1 bits. -/
def node (p : Path) (n : ℕ) : ℕ := number ⟨n, fun i ↦ p i⟩

private theorem level {p q : Path} {m n : ℕ} (h : node p m = node q n) : m = n :=
  congrArg Sigma.fst (number.injective h)

private theorem agree {p q : Path} {n : ℕ} (h : node p n = node q n)
    {k : ℕ} (hk : k ≤ n) : p k = q k := by
  have he : (fun i : Fin (n + 1) ↦ p i) = fun i : Fin (n + 1) ↦ q i :=
    eq_of_heq (Sigma.mk.inj (number.injective h)).2
  exact congrFun he ⟨k, Nat.lt_succ_of_le hk⟩

/-- Distinct levels have distinct codes. -/
theorem inj (p : Path) : Injective (node p) := fun _ _ h ↦ level h

/-- Ordered siblings, with the false child listed first. -/
def Bad : Set (ℕ × ℕ) := {z | ∃ (p q : Path) (n : ℕ),
  z = (node p n, node q n) ∧ (∀ k < n, p k = q k) ∧ p n = false ∧ q n = true}

/-- The two children have different labels. -/
theorem distinct {i j : ℕ} (h : (i, j) ∈ Bad) : i ≠ j := by
  obtain ⟨p, q, n, he, _, hp, hq⟩ := h
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
  intro hh
  have := agree hh le_rfl
  simp [hp, hq] at this

/-- No choice of finite cutoffs removes every sibling pair. -/
theorem collision (N : Path → ℕ) :
    ∃ p q n, N p ≤ n ∧ N q ≤ n ∧ (node p n, node q n) ∈ Bad := by
  classical
  have not_inj : ¬ Injective (fun p ↦ node p (N p)) := by
    intro h
    have : Countable Path := h.countable
    obtain ⟨f, hf⟩ := exists_surjective_nat Path
    obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
    have := congrFun hn n
    simp at this
  obtain ⟨p, q, he, hpq⟩ := not_injective_iff.mp not_inj
  have hN : N p = N q := level he
  have diff : ∃ n, p n ≠ q n := by_contra fun h ↦ hpq (funext fun _ ↦
    by_contra fun hh ↦ h ⟨_, hh⟩)
  let n := Nat.find diff
  have hd : p n ≠ q n := Nat.find_spec diff
  have ha (k : ℕ) (hk : k < n) : p k = q k := not_not.mp (Nat.find_min diff hk)
  have hn : N q ≤ n := le_of_not_gt fun h ↦ hd (agree
    (show node p (N q) = node q (N q) by rw [← hN] at he ⊢; exact he) h.le)
  have hn' : N p ≤ n := hN.symm ▸ hn
  cases hp : p n <;> cases hq : q n
  · exact (hd (hp.trans hq.symm)).elim
  · exact ⟨p, q, n, hn', hn, p, q, n, rfl, ha, hp, hq⟩
  · exact ⟨q, p, n, hn, hn', q, p, n, rfl, fun k hk ↦ (ha k hk).symm, hq, hp⟩
  · exact (hd (hp.trans hq.symm)).elim

private theorem split_at (p q : Path) {z : ℕ × ℕ}
    (h : z ∈ Bad ∩ (range (node p) ×ˢ range (node q))) :
    ∃ n, z = (node p n, node q n) ∧ (∀ k < n, p k = q k) ∧ p n ≠ q n := by
  obtain ⟨⟨r, s, n, rfl, hsame, hr, hs⟩, ⟨i, hi⟩, j, hj⟩ := h
  have hp : node p i = node r n := hi
  have hq : node q j = node s n := hj
  obtain rfl := level hp
  obtain rfl := level hq
  refine ⟨_, Prod.ext hp.symm hq.symm, fun k hk ↦ ?_, ?_⟩
  · exact (agree hp hk.le).trans ((hsame k hk).trans (agree hq hk.le).symm)
  · rw [agree hp le_rfl, agree hq le_rfl, hr, hs]
    decide

/-- A pair of paths has at most one first disagreement. -/
theorem finite (p q : Path) :
    (Bad ∩ (range (node p) ×ˢ range (node q))).Finite := by
  apply Set.Subsingleton.finite
  intro x hx y hy
  obtain ⟨i, rfl, hi, hi'⟩ := split_at p q hx
  obtain ⟨j, rfl, hj, hj'⟩ := split_at p q hy
  have : i = j := le_antisymm (le_of_not_gt (fun h ↦ hj' (hi j h)))
    (le_of_not_gt (fun h ↦ hi' (hj i h)))
  rw [this]

/-- Sets covered by finitely many paths. -/
def Small (S : Set ℕ) : Prop :=
  ∃ A : Set Path, A.Finite ∧ S ⊆ ⋃ p ∈ A, range (node p)

variable {S T : Set ℕ}

/-- A single path is small. -/
theorem small_path (p : Path) : Small (range (node p)) :=
  ⟨{p}, finite_singleton _, fun _ h ↦ mem_iUnion₂.mpr ⟨p, rfl, h⟩⟩

/-- Subsets of small sets are small. -/
theorem Small.mono (h : Small S) (ht : T ⊆ S) : Small T := by
  obtain ⟨A, ha, hs⟩ := h
  exact ⟨A, ha, ht.trans hs⟩

/-- Small sets are closed under binary unions. -/
theorem Small.union (h : Small S) (k : Small T) : Small (S ∪ T) := by
  obtain ⟨A, ha, hs⟩ := h
  obtain ⟨B, hb, ht⟩ := k
  refine ⟨A ∪ B, ha.union hb, union_subset ?_ ?_⟩
  · exact hs.trans (biUnion_mono subset_union_left fun _ _ ↦ Subset.rfl)
  exact ht.trans (biUnion_mono subset_union_right fun _ _ ↦ Subset.rfl)

/-- Every natural number codes a word on some path. -/
theorem exists_path (i : ℕ) : ∃ p, i ∈ range (node p) := by
  obtain ⟨⟨n, w⟩, rfl⟩ := number.surjective i
  let p (k : ℕ) := if h : k < n + 1 then w ⟨k, h⟩ else false
  have he : (fun j : Fin (n + 1) ↦ p j) = w := by
    funext j
    simp [p]
  exact ⟨p, n, by rw [node, he]⟩

/-- In particular all finite sets are small. -/
theorem small_finite (h : S.Finite) : Small S := by
  choose p hp using exists_path
  exact ⟨p '' S, h.image _, fun i hi ↦
    mem_iUnion₂.mpr ⟨p i, mem_image_of_mem _ hi, hp i⟩⟩

/-- A finite family of paths contains only finitely many ordered sibling pairs. -/
theorem Small.pairs (h : Small S) : (Bad ∩ (S ×ˢ S)).Finite := by
  obtain ⟨A, ha, hs⟩ := h
  apply (ha.biUnion (fun p _ ↦ ha.biUnion (fun q _ ↦ finite p q))).subset
  intro z hz
  obtain ⟨p, hp, hpz⟩ := mem_iUnion₂.mp (hs hz.2.1)
  obtain ⟨q, hq, hqz⟩ := mem_iUnion₂.mp (hs hz.2.2)
  exact mem_iUnion₂.mpr ⟨p, hp, mem_iUnion₂.mpr ⟨q, hq, hz.1, hpz, hqz⟩⟩

/-- No finite family of paths covers the whole tree. -/
theorem Small.ne_univ (h : Small S) : S ≠ univ := by
  rintro rfl
  let p : Path := fun _ ↦ false
  apply infinite_range_of_injective (inj p)
  apply (h.pairs.image Prod.fst).subset
  rintro _ ⟨n, rfl⟩
  let q : Path := fun k ↦ decide (k = n)
  have hb : (node p n, node q n) ∈ Bad :=
    ⟨p, q, n, rfl, fun k hk ↦ by simp [p, q, hk.ne], rfl, by simp [q]⟩
  exact ⟨_, ⟨hb, trivial, trivial⟩, rfl⟩

end TopologyByExample.Spaces.Incidence.Tree
