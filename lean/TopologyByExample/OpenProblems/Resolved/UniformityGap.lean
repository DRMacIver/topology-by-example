/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.GeneralAndOrdered
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Order.SymmDiff
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Tactic

/-!
# Two uniformities with no nonsymmetric quasi-uniformity between them

There are uniformities `𝒰 ⊂ 𝒱` on a countable set such that every quasi-uniformity `𝒬` with
`𝒰 ⊆ 𝒬 ⊆ 𝒱` is `𝒰` or `𝒱`. This answers in the negative Question 5 of Chapter 64 (Künzi) of
*Open Problems in Topology II*.

The points are triples `(n, A, B)` with `A` and `B` finite sets of natural numbers, and two
points are close if they have the same `n` and their sets differ in few elements compared with
`n`. The involution `(n, A, B) ↦ (n, B, A)` is an isometry. An increasing sequence of length `n`
gives a point by putting its terms alternately into `A` and `B`; leaving out the first term and
leaving out the last term give two sequences whose points are almost exchanged by the
involution. Iterating a nonprincipal ultrafilter on the natural numbers therefore gives an
ultrafilter `𝓦` of points each of whose members `W` contains `w` and `w'` with `w'` close to the
image of `w`. The coarser uniformity `𝒰` identifies `x` with its image for `x` far out along
`𝓦`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.UniformityGap

open TopologyByExample.OpenProblems.GeneralAndOrdered

/-! ### The general construction -/

/-- A countable base of symmetric entourages, an involution preserving them, and an ultrafilter
which is close to its image although its points are not. -/
private structure Gap (X : Type) where
  /-- The basic entourages. -/
  E : ℕ → Set (X × X)
  /-- The involution. -/
  τ : X → X
  /-- The ultrafilter. -/
  W : Ultrafilter X
  refl : ∀ k x, (x, x) ∈ E k
  symm : ∀ k x y, (x, y) ∈ E k → (y, x) ∈ E k
  anti : ∀ k l, k ≤ l → E l ⊆ E k
  comp : ∀ k x y z, (x, y) ∈ E (2 * k) → (y, z) ∈ E (2 * k) → (x, z) ∈ E k
  iso : ∀ k x y, (x, y) ∈ E k → (τ x, τ y) ∈ E k
  inv : ∀ x, τ (τ x) = x
  close : ∀ S ∈ W, ∀ k, ∃ w ∈ S, ∃ w' ∈ S, (w', τ w) ∈ E k
  sep : ∀ᶠ x in W, (x, τ x) ∉ E 1

namespace Gap

variable {X : Type} (G : Gap X)

/-- The finer uniformity. -/
private def fine : Filter (X × X) where
  sets := {S | ∃ k, G.E k ⊆ S}
  univ_sets := ⟨0, subset_univ _⟩
  sets_of_superset := by
    rintro S T ⟨k, hk⟩ hST
    exact ⟨k, hk.trans hST⟩
  inter_sets := by
    rintro S T ⟨k, hk⟩ ⟨l, hl⟩
    exact ⟨max k l, subset_inter ((G.anti _ _ (le_max_left _ _)).trans hk)
      ((G.anti _ _ (le_max_right _ _)).trans hl)⟩

private theorem mem_fine {S : Set (X × X)} : S ∈ G.fine ↔ ∃ k, G.E k ⊆ S := Iff.rfl

/-- The basic entourages of the coarser uniformity. -/
private def U (k : ℕ) (S : Set X) : Set (X × X) :=
  {p | p ∈ G.E k ∨ ∃ x, (x ∈ S ∨ G.τ x ∈ S) ∧ (p.1, x) ∈ G.E k ∧ (G.τ x, p.2) ∈ G.E k}

private theorem U_mono {k l : ℕ} {S T : Set X} (h : k ≤ l) (hST : T ⊆ S) :
    G.U l T ⊆ G.U k S := by
  rintro p (hp | ⟨x, hx, h1, h2⟩)
  · exact Or.inl (G.anti _ _ h hp)
  · exact Or.inr ⟨x, hx.imp (fun h ↦ hST h) (fun h ↦ hST h), G.anti _ _ h h1, G.anti _ _ h h2⟩

/-- The coarser uniformity. -/
private def coarse : Filter (X × X) where
  sets := {A | ∃ k, ∃ S ∈ G.W, G.U k S ⊆ A}
  univ_sets := ⟨0, univ, univ_mem, subset_univ _⟩
  sets_of_superset := by
    rintro A B ⟨k, S, hS, hk⟩ hAB
    exact ⟨k, S, hS, hk.trans hAB⟩
  inter_sets := by
    rintro A B ⟨k, S, hS, hk⟩ ⟨l, T, hT, hl⟩
    exact ⟨max k l, S ∩ T, inter_mem hS hT,
      subset_inter ((G.U_mono (le_max_left _ _) inter_subset_left).trans hk)
      ((G.U_mono (le_max_right _ _) inter_subset_right).trans hl)⟩

private theorem mem_coarse {A : Set (X × X)} :
    A ∈ G.coarse ↔ ∃ k, ∃ S ∈ G.W, G.U k S ⊆ A := Iff.rfl

private theorem fine_symmetric : IsSymmetricQuasiUniformity G.fine := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rintro U ⟨k, hk⟩ x
    exact hk (G.refl k x)
  · rintro U ⟨k, hk⟩
    exact ⟨G.E (2 * k), ⟨_, Subset.rfl⟩, fun x y z h1 h2 ↦ hk (G.comp k x y z h1 h2)⟩
  · rintro U ⟨k, hk⟩
    exact ⟨k, fun p hp ↦ hk (G.symm k _ _ hp)⟩

private theorem coarse_symmetric : IsSymmetricQuasiUniformity G.coarse := by
  have h42 (k : ℕ) : G.E (2 * (2 * (2 * k))) ⊆ G.E (2 * k) := G.anti _ _ (by omega)
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rintro A ⟨k, S, -, hk⟩ x
    exact hk (Or.inl (G.refl k x))
  · rintro A ⟨k, S, hS, hk⟩
    refine ⟨G.U (2 * (2 * (2 * k))) S, ⟨_, S, hS, Subset.rfl⟩, fun u v w h1 h2 ↦ hk ?_⟩
    rcases h1 with h1 | ⟨x, hx, h1, h1'⟩
    · rcases h2 with h2 | ⟨y, hy, h2, h2'⟩
      · exact Or.inl (G.comp k u v w (h42 k h1) (h42 k h2))
      · exact Or.inr ⟨y, hy, G.comp k u v y (h42 k h1) (h42 k h2),
          G.anti _ _ (by omega) h2'⟩
    · rcases h2 with h2 | ⟨y, hy, h2, h2'⟩
      · exact Or.inr ⟨x, hx, G.anti _ _ (by omega) h1, G.comp k _ v w (h42 k h1') (h42 k h2)⟩
      · have h3 := G.iso _ _ _ (G.comp (2 * (2 * k)) _ _ _ h1' h2)
        rw [G.inv] at h3
        have h4 := G.comp (2 * k) u x _ (G.anti _ _ (by omega) h1) h3
        exact Or.inl (G.comp k _ _ _ h4 (h42 k h2'))
  · rintro A ⟨k, S, hS, hk⟩
    refine ⟨k, S, hS, ?_⟩
    rintro ⟨u, v⟩ h
    refine hk ?_
    rcases h with h | ⟨x, hx, h1, h2⟩
    · exact Or.inl (G.symm k _ _ h)
    · refine Or.inr ⟨G.τ x, ?_, G.symm k _ _ h2, ?_⟩
      · rw [G.inv]
        exact hx.symm
      · rw [G.inv]
        exact G.symm k _ _ h1

private theorem coarse_sub_fine {A : Set (X × X)} (hA : A ∈ G.coarse) : A ∈ G.fine := by
  obtain ⟨k, S, -, hk⟩ := hA
  exact ⟨k, fun p hp ↦ hk (Or.inl hp)⟩

private theorem coarse_ne_fine : G.coarse ≠ G.fine := by
  intro h
  have h1 : G.E 1 ∈ G.coarse := by
    rw [h]
    exact ⟨1, Subset.rfl⟩
  obtain ⟨k, S, hS, hk⟩ := h1
  obtain ⟨x, hx, hx'⟩ := Filter.nonempty_of_mem (inter_mem hS G.sep)
  exact hx' (hk (Or.inr ⟨x, Or.inl hx, G.refl k x, G.refl k _⟩))

/-- Three steps inside a member of a quasi-uniformity. -/
private theorem exists_three {Q : Filter (X × X)} (hQ : IsQuasiUniformity Q)
    (hQf : ∀ A ∈ Q, A ∈ G.fine) {A : Set (X × X)} (hA : A ∈ Q) :
    ∃ B ∈ Q, ∃ k, ∀ x y z w, (x, y) ∈ G.E k → (y, z) ∈ B → (z, w) ∈ G.E k → (x, w) ∈ A := by
  obtain ⟨B, hB, hBA⟩ := hQ.2 A hA
  obtain ⟨C, hC, hCB⟩ := hQ.2 B hB
  obtain ⟨k, hk⟩ := hQf (B ∩ C) (inter_mem hB hC)
  exact ⟨C, hC, k, fun x y z w h1 h2 h3 ↦
    hBA x z w (hCB x y z (hk h1).2 h2) (hk h3).1⟩

/-- The set of points related by `A` to their images. -/
private def fwd (A : Set (X × X)) : Set X := {x | (x, G.τ x) ∈ A}

/-- The set of points to which their images are related by `A`. -/
private def bwd (A : Set (X × X)) : Set X := {x | (G.τ x, x) ∈ A}

private theorem fwd_bwd {A B : Set (X × X)} {k : ℕ}
    (h : ∀ x y z w, (x, y) ∈ G.E k → (y, z) ∈ B → (z, w) ∈ G.E k → (x, w) ∈ A) :
    (G.fwd B ∈ G.W → G.bwd A ∈ G.W) ∧ (G.bwd B ∈ G.W → G.fwd A ∈ G.W) := by
  constructor
  · intro hB
    by_contra hA
    obtain ⟨w, hw, w', hw', hc⟩ :=
      G.close _ (inter_mem hB (Ultrafilter.compl_mem_iff_notMem.mpr hA)) k
    have hc' := G.iso _ _ _ hc
    rw [G.inv] at hc'
    exact hw'.2 (h _ _ _ _ hc' hw.1 (G.symm _ _ _ hc))
  · intro hB
    by_contra hA
    obtain ⟨w, hw, w', hw', hc⟩ :=
      G.close _ (inter_mem hB (Ultrafilter.compl_mem_iff_notMem.mpr hA)) k
    have hc' := G.iso _ _ _ hc
    rw [G.inv] at hc'
    exact hw'.2 (h _ _ _ _ hc hw.1 (G.symm _ _ _ hc'))

/-- Nothing lies strictly between the two uniformities. -/
private theorem eq_or_eq {Q : Filter (X × X)} (hQ : IsQuasiUniformity Q)
    (hcQ : ∀ A ∈ G.coarse, A ∈ Q) (hQf : ∀ A ∈ Q, A ∈ G.fine) :
    Q = G.coarse ∨ Q = G.fine := by
  by_cases hall : ∀ A ∈ Q, G.fwd A ∈ G.W
  · refine Or.inl (Filter.ext fun A ↦ ⟨fun hA ↦ ?_, hcQ A⟩)
    obtain ⟨B, hB, k, hk⟩ := G.exists_three hQ hQf hA
    obtain ⟨C, hC, l, hl⟩ := G.exists_three hQ hQf hB
    have hb : G.bwd B ∈ G.W := (G.fwd_bwd hl).1 (hall C hC)
    obtain ⟨j, hj⟩ := hQf A hA
    refine ⟨max k j, G.fwd B ∩ G.bwd B, inter_mem (hall B hB) hb, ?_⟩
    rintro ⟨u, v⟩ (h | ⟨x, hx, h1, h2⟩)
    · exact hj (G.anti _ _ (le_max_right _ _) h)
    · refine hk u x (G.τ x) v (G.anti _ _ (le_max_left _ _) h1) ?_
        (G.anti _ _ (le_max_left _ _) h2)
      rcases hx with hx | hx
      · exact hx.1
      · have := hx.2
        change (G.τ (G.τ x), G.τ x) ∈ B at this
        rwa [G.inv] at this
  · push Not at hall
    obtain ⟨A, hA, hAW⟩ := hall
    refine Or.inr (Filter.ext fun D ↦ ⟨hQf D, fun hD ↦ ?_⟩)
    obtain ⟨B, hB, k, hk⟩ := G.exists_three hQ hQf hA
    obtain ⟨C, hC, l, hl⟩ := G.exists_three hQ hQf hB
    have hbB : G.bwd B ∉ G.W := fun h ↦ hAW ((G.fwd_bwd hk).2 h)
    have hfB : G.fwd B ∉ G.W := fun h ↦ hAW (mem_of_superset h fun x hx ↦
      hk x x _ _ (G.refl _ _) hx (G.refl _ _))
    obtain ⟨m, hm⟩ := hD
    have hS : (G.fwd B)ᶜ ∩ (G.bwd B)ᶜ ∈ G.W :=
      inter_mem (Ultrafilter.compl_mem_iff_notMem.mpr hfB)
        (Ultrafilter.compl_mem_iff_notMem.mpr hbB)
    have hU : G.U (max l m) ((G.fwd B)ᶜ ∩ (G.bwd B)ᶜ) ∈ Q := hcQ _ ⟨_, _, hS, Subset.rfl⟩
    refine mem_of_superset (inter_mem hU hC) ?_
    rintro ⟨u, v⟩ ⟨h | ⟨x, hx, h1, h2⟩, huv⟩
    · exact hm (G.anti _ _ (le_max_right _ _) h)
    · exfalso
      have h3 : (x, G.τ x) ∈ B := hl x u v _ (G.symm _ _ _ (G.anti _ _ (le_max_left _ _) h1)) huv
        (G.symm _ _ _ (G.anti _ _ (le_max_left _ _) h2))
      rcases hx with hx | hx
      · exact hx.1 h3
      · refine hx.2 ?_
        change (G.τ (G.τ x), G.τ x) ∈ B
        rwa [G.inv]

include G in
private theorem refutes : ¬ KunziNonsymmetricQuasiUniformityBetweenUniformities := by
  intro h
  obtain ⟨Q, hQ, hns, h1, h2⟩ := h X G.coarse G.fine G.coarse_symmetric G.fine_symmetric
    G.coarse_ne_fine (fun _ ↦ G.coarse_sub_fine)
  rcases G.eq_or_eq hQ h1 h2 with h | h
  · exact hns (h ▸ G.coarse_symmetric)
  · exact hns (h ▸ G.fine_symmetric)

end Gap

/-! ### Iterated ultrafilters on lists -/

/-- The `n`-fold iterate of the nonprincipal ultrafilter, on lists of length `n`. -/
private noncomputable def iter : ℕ → Ultrafilter (List ℕ)
  | 0 => pure []
  | n + 1 => (hyperfilter ℕ).bind fun a ↦ (iter n).map (List.cons a)

private theorem mem_iter_succ {n : ℕ} {S : Set (List ℕ)} :
    S ∈ iter (n + 1) ↔ ∀ᶠ a in (hyperfilter ℕ : Filter ℕ), {l | a :: l ∈ S} ∈ iter n := Iff.rfl

private theorem length_iter : ∀ n, {l : List ℕ | l.length = n} ∈ iter n
  | 0 => show [] ∈ {l : List ℕ | l.length = 0} from rfl
  | n + 1 => mem_iter_succ.mpr (Eventually.of_forall fun a ↦
      mem_of_superset (length_iter n) fun l hl ↦ by
        change (a :: l).length = n + 1
        rw [List.length_cons, show l.length = n from hl])

private theorem notMem_iter (a : ℕ) : ∀ n, {l : List ℕ | a ∉ l} ∈ iter n
  | 0 => show [] ∈ {l : List ℕ | a ∉ l} from List.not_mem_nil
  | n + 1 => by
      have h : ∀ᶠ b in (hyperfilter ℕ : Filter ℕ), b ≠ a :=
        hyperfilter_le_cofinite (by simp)
      refine mem_iter_succ.mpr (h.mono fun b hb ↦ mem_of_superset (notMem_iter a n) fun l hl ↦ ?_)
      change a ∉ b :: l
      rw [List.mem_cons, not_or]
      exact ⟨hb.symm, hl⟩

private theorem nodup_iter : ∀ n, {l : List ℕ | l.Nodup} ∈ iter n
  | 0 => show [] ∈ {l : List ℕ | l.Nodup} from List.nodup_nil
  | n + 1 => mem_iter_succ.mpr (Eventually.of_forall fun a ↦
      mem_of_superset (inter_mem (notMem_iter a n) (nodup_iter n)) fun _ hl ↦
        List.nodup_cons.mpr hl)

private theorem tail_iter {n : ℕ} {S : Set (List ℕ)} (hS : S ∈ iter n) :
    {l | l.tail ∈ S} ∈ iter (n + 1) :=
  mem_iter_succ.mpr (Eventually.of_forall fun _ ↦ hS)

private theorem dropLast_iter : ∀ {n : ℕ} {S : Set (List ℕ)}, S ∈ iter n →
    {l | l.dropLast ∈ S} ∈ iter (n + 1)
  | 0, S, hS => mem_iter_succ.mpr (Eventually.of_forall fun a ↦
      show [] ∈ {l : List ℕ | (a :: l).dropLast ∈ S} from hS)
  | n + 1, S, hS => by
      refine mem_iter_succ.mpr ((mem_iter_succ.mp hS).mono fun a ha ↦ ?_)
      refine mem_of_superset (inter_mem (dropLast_iter ha) (length_iter (n + 1))) ?_
      rintro l ⟨hl, hlen⟩
      have hne : l ≠ [] := by
        rintro rfl
        simp at hlen
      change (a :: l).dropLast ∈ S
      rw [List.dropLast_cons_of_ne_nil hne]
      exact hl

/-! ### The space of pairs of finite sets -/

/-- The terms of a list put alternately into two sets. -/
private def split : List ℕ → Finset ℕ × Finset ℕ
  | [] => (∅, ∅)
  | a :: l => (insert a (split l).2, (split l).1)

/-- The number of differences between two pairs of sets. -/
private def diff (p q : Finset ℕ × Finset ℕ) : ℕ :=
  (symmDiff p.1 q.1).card + (symmDiff p.2 q.2).card

private theorem diff_self (p : Finset ℕ × Finset ℕ) : diff p p = 0 := by simp [diff]

private theorem diff_comm (p q : Finset ℕ × Finset ℕ) : diff p q = diff q p := by
  simp only [diff, symmDiff_comm]

private theorem diff_swap (p q : Finset ℕ × Finset ℕ) : diff p.swap q.swap = diff p q := by
  simp only [diff, Prod.fst_swap, Prod.snd_swap, Nat.add_comm]

private theorem card_symmDiff_triangle (A B C : Finset ℕ) :
    (symmDiff A C).card ≤ (symmDiff A B).card + (symmDiff B C).card :=
  (Finset.card_le_card (symmDiff_triangle A B C)).trans (Finset.card_union_le _ _)

private theorem diff_triangle (p q r : Finset ℕ × Finset ℕ) :
    diff p r ≤ diff p q + diff q r := by
  have h1 := card_symmDiff_triangle p.1 q.1 r.1
  have h2 := card_symmDiff_triangle p.2 q.2 r.2
  simp only [diff]
  omega

private theorem card_symmDiff_insert (a : ℕ) (A : Finset ℕ) :
    (symmDiff A (insert a A)).card ≤ 1 := by
  refine (Finset.card_le_card (t := {a}) fun x hx ↦ ?_).trans (Finset.card_singleton a).le
  rw [Finset.mem_symmDiff, Finset.mem_insert] at hx
  rw [Finset.mem_singleton]
  tauto

private theorem card_symmDiff_insert_insert (a : ℕ) (A B : Finset ℕ) :
    (symmDiff (insert a A) (insert a B)).card ≤ (symmDiff A B).card := by
  refine Finset.card_le_card fun x hx ↦ ?_
  rw [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_insert] at hx
  rw [Finset.mem_symmDiff]
  tauto

private theorem diff_tail : ∀ l : List ℕ, diff (split l.tail) (split l).swap ≤ 1
  | [] => by simp [split, diff]
  | a :: l => by
      have := card_symmDiff_insert a (split l).2
      simpa [split, diff] using this

private theorem diff_dropLast : ∀ l : List ℕ, diff (split l.dropLast) (split l) ≤ 1
  | [] => by simp [diff_self]
  | [a] => by
      have := card_symmDiff_insert a ∅
      simpa [split, diff] using this
  | a :: b :: l => by
      have h1 := diff_dropLast (b :: l)
      have h2 := card_symmDiff_insert_insert a (split (b :: l).dropLast).2 (split (b :: l)).2
      rw [List.dropLast_cons_of_ne_nil (List.cons_ne_nil b l)]
      change (symmDiff (insert a (split (b :: l).dropLast).2) (insert a (split (b :: l)).2)).card +
        (symmDiff (split (b :: l).dropLast).1 (split (b :: l)).1).card ≤ 1
      simp only [diff] at h1
      omega

private theorem mem_split {x : ℕ} : ∀ {l : List ℕ}, x ∈ (split l).1 ∨ x ∈ (split l).2 → x ∈ l
  | [], h => by simp [split] at h
  | a :: l, h => by
      have ih := @mem_split x l
      simp only [split, Finset.mem_insert] at h
      rw [List.mem_cons]
      tauto

private theorem card_split : ∀ {l : List ℕ}, l.Nodup →
    Disjoint (split l).1 (split l).2 ∧ (split l).1.card + (split l).2.card = l.length
  | [], _ => by simp [split]
  | a :: l, h => by
      rw [List.nodup_cons] at h
      obtain ⟨h1, h2⟩ := card_split h.2
      have ha1 : a ∉ (split l).1 := fun h' ↦ h.1 (mem_split (Or.inl h'))
      have ha2 : a ∉ (split l).2 := fun h' ↦ h.1 (mem_split (Or.inr h'))
      constructor
      · simp only [split, Finset.disjoint_insert_left]
        exact ⟨ha1, h1.symm⟩
      · simp only [split, Finset.card_insert_of_notMem ha2, List.length_cons]
        omega

private theorem diff_split_swap {l : List ℕ} (h : l.Nodup) :
    diff (split l) (split l).swap = 2 * l.length := by
  obtain ⟨h1, h2⟩ := card_split h
  simp only [diff, Prod.fst_swap, Prod.snd_swap]
  rw [h1.symmDiff_eq_sup, h1.symm.symmDiff_eq_sup,
    Finset.card_union_of_disjoint h1, Finset.card_union_of_disjoint h1.symm]
  omega

/-- The points: a size and two finite sets. -/
private abbrev Pt : Type := ℕ × Finset ℕ × Finset ℕ

/-- The ultrafilter of points given by long sequences. -/
private noncomputable def ptFilter : Ultrafilter Pt :=
  (hyperfilter ℕ).bind fun n ↦ (iter n).map fun l ↦ (n, split l)

private theorem mem_ptFilter {S : Set Pt} :
    S ∈ ptFilter ↔ ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), {l | (n, split l) ∈ S} ∈ iter n := Iff.rfl

private theorem eventually_ge (N : ℕ) : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), N ≤ n := by
  refine hyperfilter_le_cofinite ?_
  rw [mem_cofinite]
  exact (finite_Iio N).subset fun n hn ↦ mem_Iio.mpr (not_le.mp hn)

/-- The space of pairs of finite sets has the properties needed. -/
private noncomputable def ptGap : Gap Pt where
  E k := {p | p.1.1 = p.2.1 ∧ k * diff p.1.2 p.2.2 ≤ p.1.1}
  τ x := (x.1, x.2.swap)
  W := ptFilter
  refl k x := ⟨rfl, by simp [diff_self]⟩
  symm k x y h := ⟨h.1.symm, by
    rw [diff_comm, ← h.1]
    exact h.2⟩
  anti k l h p hp := ⟨hp.1, (Nat.mul_le_mul_right _ h).trans hp.2⟩
  comp k x y z h1 h2 := by
    refine ⟨h1.1.trans h2.1, ?_⟩
    have h3 := h1.2
    have h4 := h2.2
    have h5 := h1.1
    have h6 := Nat.mul_le_mul_left k (diff_triangle x.2 y.2 z.2)
    simp only at h3 h4 h5 ⊢
    rw [Nat.mul_add] at h6
    rw [Nat.mul_assoc] at h3 h4
    omega
  iso k x y h := ⟨h.1, by
    rw [diff_swap]
    exact h.2⟩
  inv x := rfl
  close S hS k := by
    obtain ⟨n, hn, hkn⟩ := ((mem_ptFilter.mp hS).and (eventually_ge (k * 2))).exists
    obtain ⟨l, h1, h2⟩ := Filter.nonempty_of_mem (inter_mem (dropLast_iter hn) (tail_iter hn))
    refine ⟨_, h1, _, h2, rfl, ?_⟩
    refine (Nat.mul_le_mul_left k ?_).trans hkn
    have h3 := diff_tail l
    have h4 := diff_dropLast l
    rw [← diff_swap, diff_comm] at h4
    exact (diff_triangle _ (split l).swap _).trans (Nat.add_le_add h3 h4)
  sep := by
    refine mem_ptFilter.mpr ((eventually_ge 1).mono fun n hn ↦ ?_)
    refine mem_of_superset (inter_mem (nodup_iter n) (length_iter n)) ?_
    rintro l ⟨h1, h2⟩ ⟨-, h3⟩
    change 1 * diff (split l) (split l).swap ≤ n at h3
    rw [diff_split_swap h1, show l.length = n from h2] at h3
    omega

/-- **TBE-OP-4312**, answered in the negative: there are uniformities `𝒰 ⊂ 𝒱` on a countable set
such that every quasi-uniformity between them is one of the two, and so is symmetric. -/
public theorem op4312 : ¬ KunziNonsymmetricQuasiUniformityBetweenUniformities := ptGap.refutes

end TopologyByExample.OpenProblems.Resolved.UniformityGap
