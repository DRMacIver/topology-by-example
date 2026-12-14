/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.GameLimit
public import TopologyByExample.Theorems.GameCounting
public import Mathlib.Data.Nat.Pairing

/-!
# A tree of plays for dense selection

A move assigned to a cell may be delayed by playing a finite legal continuation.
On a large set of available moves we separate the choices across the entire
level of the tree. On a small set we remember a finite list of branches to
avoid from then on. This guarantees eventual success in that cell.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.BranchGame

variable {U : ℕ → Set Word} {D : List Word → Set Word} {R : Set Path}

/-- A legal history with a finite list of branches excluded from future choices. -/
private structure State (D : List Word → Set Word) (R : Set Path) where
  hist : List Word
  legal : Legal D hist
  old : Finset Path
  sub : (↑old : Set Path) ⊆ R

private def avail (s : State D R) (V : Set Word) (n : ℕ) : Set Word :=
  {x | x ∈ V ∧ n ≤ x.1 ∧ misses x s.old ∧
    ∃ t : List Word, s.hist <+: t ∧ Legal D t ∧ x ∈ D t}

/-- Taking a step also records how to handle a cell with finitely covered choices. -/
private structure Step (s : State D R) (V : Set Word) (n : ℕ) (x : Word)
    (q : State D R) : Prop where
  mem : x ∈ avail s V n
  saved : x ∈ q.hist
  ext : s.hist <+: q.hist
  longer : s.hist.length < q.hist.length
  keep : s.old ⊆ q.old
  remember : ¬ Large (avail s V n) → ∃ K : Finset Path,
    (∀ y ∈ avail s V n, ∃ b ∈ K, y ∈ line b) ∧ ∀ b ∈ K, b ∈ R → b ∈ q.old

private theorem advance {s : State D R} {V : Set Word} {n : ℕ} {x : Word}
    (hx : x ∈ avail s V n) : ∃ q, Step s V n x q := by
  classical
  have hc : ∃ K : Finset Path, ¬ Large (avail s V n) →
      ∀ y ∈ avail s V n, ∃ b ∈ K, y ∈ line b := by
    by_cases h : Large (avail s V n)
    · exact ⟨∅, fun hn ↦ (hn h).elim⟩
    obtain ⟨K, hk⟩ := covered h
    exact ⟨K, fun _ ↦ hk⟩
  obtain ⟨K, hk⟩ := hc
  obtain ⟨t, hst, ht, hxt⟩ := hx.2.2.2
  let q : State D R := ⟨t ++ [x], legal_append ht hxt, s.old ∪ K.filter (· ∈ R), by
    intro b hb
    exact (Finset.mem_union.mp hb).elim (fun h ↦ s.sub h)
      (fun h ↦ (Finset.mem_filter.mp h).2)⟩
  refine ⟨q, hx, by simp [q], hst.trans (List.prefix_append _ _), ?_,
    Finset.subset_union_left, fun h ↦ ⟨K, hk h, ?_⟩⟩
  · simpa [q] using Nat.lt_succ_of_le hst.length_le
  · exact fun b hb hr ↦ Finset.mem_union.mpr (Or.inr (Finset.mem_filter.mpr ⟨hb, hr⟩))

private abbrev Level (D : List Word → Set Word) (R : Set Path) (n : ℕ) :=
  (Fin n → Bool) → State D R

private theorem level_step (hd : ∀ s, Hit U R (D s)) (i n : ℕ) (s : Level D R n) :
    ∃ (f : (Fin n → Bool) → Word) (q : Level D R n),
      (∀ j, Step (s j) (U i) n (f j) (q j)) ∧
      ∀ j k, Large (avail (s j) (U i) n) → Large (avail (s k) (U i) n) →
        j ≠ k → ∀ b, f j ∈ line b → f k ∉ line b := by
  classical
  let A (j : Fin n → Bool) := avail (s j) (U i) n
  obtain ⟨g, hg, hsep⟩ := choose_incomparable
    (fun j : {j // Large (A j)} ↦ A j.val) (fun j ↦ j.property)
  have he (j) : (A j).Nonempty := by
    obtain ⟨x, hx, hu, hn, hm⟩ := hd (s j).hist i (s j).old (s j).sub n
    exact ⟨x, hu, hn, hm, _, List.prefix_rfl, (s j).legal, hx⟩
  let f (j) := if hj : Large (A j) then g ⟨j, hj⟩ else (he j).choose
  have hf (j) : f j ∈ A j := by
    unfold f
    split
    · exact hg _
    · exact (he j).choose_spec
  choose q hq using fun j ↦ advance (hf j)
  refine ⟨f, q, hq, fun j k hj hk hne ↦ ?_⟩
  rw [show f j = g ⟨j, hj⟩ from dite_eq_left hj, show f k = g ⟨k, hk⟩ from dite_eq_left hk]
  exact hsep _ _ (fun h ↦ hne (congrArg Subtype.val h))

private def bits (a : Path) (n : ℕ) : Fin n → Bool := fun i ↦ a i.val

private def cellAt (U : ℕ → Set Word) (n : ℕ) := U (Nat.unpair n).1

private theorem tree (hd : ∀ s, Hit U R (D s)) :
    ∃ (s : Path → ℕ → State D R) (f : Path → ℕ → Word),
      (∀ a n, Step (s a n) (cellAt U n) n (f a n) (s a (n + 1))) ∧
      ∀ a b n, Large (avail (s a n) (cellAt U n) n) →
        Large (avail (s b n) (cellAt U n) n) →
        ∀ c, f a n ∈ line c → f b n ∈ line c → initialWord a n = initialWord b n := by
  classical
  choose f q hq hsep using fun n ↦ level_step hd (Nat.unpair n).1 n
  let root : State D R := ⟨[], fun j ↦ Fin.elim0 j, ∅, by simp⟩
  let L : ∀ n, Level D R n := Nat.rec (motive := Level D R)
    (fun _ ↦ root) (fun n l j ↦ q n l (fun i ↦ j i.castSucc))
  refine ⟨fun a n ↦ L n (bits a n), fun a n ↦ f n (L n) (bits a n),
    fun a n ↦ hq n (L n) (bits a n), ?_⟩
  intro a b n ha hb c hx hy
  have he : bits a n = bits b n := by
    by_contra h
    exact hsep n (L n) _ _ ha hb h c hx hy
  exact congrArg (Sigma.mk n) he

private theorem later {s : ℕ → State D R} {f : ℕ → Word}
    (hs : ∀ n, Step (s n) (cellAt U n) n (f n) (s (n + 1))) (m k : ℕ) (hle : m ≤ k) :
    (s m).hist <+: (s k).hist ∧ (s m).old ⊆ (s k).old := by
  induction k, hle using Nat.le_induction with
  | base => exact ⟨List.prefix_rfl, Finset.Subset.refl _⟩
  | succ k _ ih => exact ⟨ih.1.trans (hs k).ext, ih.2.trans (hs k).keep⟩

/-- A path missing a prescribed patch must always have had large choices
on visits to its cell. Once a finite cover is available, future choices
avoid all its branches in R and eventually escape any other finite deletion. -/
private theorem large_of_miss {s : ℕ → State D R} {f : ℕ → Word}
    (hs : ∀ n, Step (s n) (cellAt U n) n (f n) (s (n + 1)))
    {i l : ℕ} {F : Finset Path} (hf : (↑F : Set Path) ⊆ R)
    (hm : ∀ n, cellAt U n = U i → l ≤ n → ¬ misses (f n) F)
    {n : ℕ} (hi : cellAt U n = U i) : Large (avail (s n) (cellAt U n) n) := by
  by_contra h
  obtain ⟨K, hcover, hsave⟩ := (hs n).remember h
  obtain ⟨m, hcut⟩ := cutoff K F
  let k := Nat.pair i (max (n + 1) (max l m))
  have hk : cellAt U k = U i := by simp [k, cellAt]
  have hb : max (n + 1) (max l m) ≤ k := Nat.right_le_pair _ _
  obtain ⟨hn, hrem⟩ := max_le_iff.mp hb
  obtain ⟨hl, hm'⟩ := max_le_iff.mp hrem
  obtain ⟨hu, hlen, hmiss, t, hst, ht, hxt⟩ := (hs k).mem
  have ha : f k ∈ avail (s n) (cellAt U n) n := by
    obtain ⟨hp, ho⟩ := later hs n k (Nat.le_of_lt hn)
    exact ⟨by rwa [hi, ← hk], (Nat.le_of_lt hn).trans hlen, fun b h ↦ hmiss b (ho h),
      t, hp.trans hst, ht, hxt⟩
  exact hm k hk hl (hcut _ (hm'.trans hlen) (hcover _ ha)
    fun b hb hbf ↦ hmiss b ((later hs _ _ hn).2 (hsave b hb (hf hbf))))

/-- For fewer than continuum many branches, every tree of dense response sets
has a legal play meeting all the density tests. -/
theorem select_play (hr : #R < 𝔠) (hd : ∀ s, Hit U R (D s)) :
    ∃ x : ℕ → Word, (∀ n, x n ∈ D (List.ofFn fun i : Fin n ↦ x i.val)) ∧ Hit U R (range x) := by
  classical
  obtain ⟨s, f, hs, sep⟩ := tree hd
  let Bad (i : ℕ) (F : Finset Path) (l : ℕ) :=
    {a : Path | ∀ n, cellAt U n = U i → l ≤ n → ¬ misses (f a n) F}
  have hf (i : ℕ) (F : Finset Path) (hF : (↑F : Set Path) ⊆ R) (l : ℕ) :
      (Bad i F l).Finite := by
    apply finite_bad _ F
    intro m
    let k := Nat.pair i (max l m)
    have hk : cellAt U k = U i := by simp [cellAt, k]
    have hl : max l m ≤ k := Nat.right_le_pair _ _
    have lab (a : Path) (ha : a ∈ Bad i F l) : ∃ b ∈ F, f a k ∈ line b := by
      have h := ha k hk ((le_max_left _ _).trans hl)
      unfold misses at h
      push Not at h
      exact h
    choose! g hg hline using lab
    refine ⟨k, (le_max_right _ _).trans hl, g, hg, ?_⟩
    intro a ha b hb he
    exact sep a b k (large_of_miss (hs a) hF ha hk) (large_of_miss (hs b) hF hb hk)
      (g b) (he ▸ hline a ha) (hline b hb)
  obtain ⟨a, ha⟩ := good_path R hr Bad hf
  have hl (n : ℕ) : n ≤ (s a n).hist.length := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact Nat.lt_of_le_of_lt ih (hs a n).longer
  obtain ⟨x, hx, hm⟩ := limit_play (fun n ↦ (s a n).hist)
    (fun n ↦ (s a n).legal) (fun n ↦ (hs a n).ext) hl
  refine ⟨x, hx, fun i F hF l ↦ ?_⟩
  have h : ¬ ∀ n, cellAt U n = U i → l ≤ n → ¬ misses (f a n) F := ha i F hF l
  push Not at h
  obtain ⟨n, hn, hln, hmiss⟩ := h
  exact ⟨f a n, hm _ _ (hs a n).saved, hn ▸ (hs a n).mem.1,
    hln.trans (hs a n).mem.2.1, hmiss⟩

end TopologyByExample.BranchGame
