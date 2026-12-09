/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.List.Infix
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Finite sequences of naturals as a tree

Finite sequences of natural numbers are stored as lists in reverse order, so that the one-step
extension `t⌢j` of a sequence `t` is the list `j :: t`, and "`s` is an initial segment of `t`"
is the suffix relation `s <:+ t`. The cone `cone s` is the set of extensions of `s`.

We fix an explicit injective index `idx` on lists, which increases along one-step extensions and
dominates the last added entry; sets of lists of bounded index are finite. For a function
`g : ℕ → ℕ` the set `U g` consists of the sequences that never take the step `g (idx u) + 1`
after an initial segment `u`. These are the open sets used by Dow to force uncountable
`π`-weight; the explicit definition replaces the recursion of Dow's Lemma 3.1 (A. Dow,
`π`-weight and the Fréchet–Urysohn property, Topology Appl. 174 (2014) 56–61), and
`mem_U_of_idx_lt` is a strengthening of property (c) of that lemma.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1292

/-- An injective index on finite sequences of naturals (stored in reverse). -/
def idx : List ℕ → ℕ
  | [] => 0
  | a :: l => Nat.pair a (idx l) + 1

/-- The index of `t⌢a` exceeds `a`. -/
theorem lt_idx_cons (a : ℕ) (l : List ℕ) : a < idx (a :: l) :=
  Nat.lt_succ_of_le (Nat.left_le_pair _ _)

/-- The index increases along one-step extensions. -/
theorem idx_lt_idx_cons (a : ℕ) (l : List ℕ) : idx l < idx (a :: l) :=
  Nat.lt_succ_of_le (Nat.right_le_pair _ _)

/-- The index is injective. -/
theorem idx_injective : Function.Injective idx := by
  intro x y h
  induction x generalizing y with
  | nil =>
    cases y with
    | nil => rfl
    | cons b m => exact absurd h (by simp [idx])
  | cons a l ih =>
    cases y with
    | nil => exact absurd h (by simp [idx])
    | cons b m =>
      simp only [idx, Nat.add_right_cancel_iff, Nat.pair_eq_pair] at h
      rw [h.1, ih h.2]

/-- The index is monotone along initial segments. -/
theorem idx_le_of_suffix {s x : List ℕ} (h : s <:+ x) : idx s ≤ idx x := by
  induction x with
  | nil => rw [List.suffix_nil.mp h]
  | cons a l ih =>
    rcases List.suffix_cons_iff.mp h with rfl | h
    · exact le_rfl
    · exact (ih h).trans (idx_lt_idx_cons a l).le

/-- Finitely many sequences have index below `N`. -/
theorem finite_idx_lt (N : ℕ) : {x | idx x < N}.Finite :=
  (Set.finite_lt_nat N).preimage idx_injective.injOn

/-- An infinite set of sequences contains sequences of arbitrarily large index. -/
theorem exists_le_idx {S : Set (List ℕ)} (hS : S.Infinite) (N : ℕ) : ∃ y ∈ S, N ≤ idx y := by
  by_contra! h
  exact hS ((finite_idx_lt N).subset fun y hy ↦ h y hy)

/-- The cone of all extensions of `s`. -/
def cone (s : List ℕ) : Set (List ℕ) := {x | s <:+ x}

/-- Membership in a cone. -/
theorem mem_cone {s x : List ℕ} : x ∈ cone s ↔ s <:+ x := Iff.rfl

/-- A sequence has finitely many initial segments. -/
theorem finite_suffixes (x : List ℕ) : {u | u <:+ x}.Finite :=
  x.tails.toFinset.finite_toSet.subset fun u hu ↦ by simpa [List.mem_tails] using hu

/-- A proper extension of `t` extends a one-step extension of `t`. -/
theorem exists_cons_suffix {t x : List ℕ} (h : t <:+ x) (hne : x ≠ t) :
    ∃ j, j :: t <:+ x := by
  induction x with
  | nil => exact absurd (List.suffix_nil.mp h).symm hne
  | cons a l ih =>
    rcases List.suffix_cons_iff.mp h with h | h
    · exact absurd h.symm hne
    · by_cases hl : l = t
      · exact ⟨a, by rw [hl]⟩
      · obtain ⟨j, hj⟩ := ih h hl
        exact ⟨j, hj.trans (List.suffix_cons a l)⟩

/-- A sequence extends at most one one-step extension of `t`. -/
theorem eq_of_cons_suffix {j j' : ℕ} {t x : List ℕ} (h : j :: t <:+ x) (h' : j' :: t <:+ x) :
    j = j' := by
  have h1 : j :: t <:+ j' :: t := List.suffix_of_suffix_length_le h h' (by simp)
  exact (List.cons.inj (h1.eq_of_length (by simp))).1

/-- `t⌢j` is not an initial segment of `t`. -/
theorem not_cons_suffix_self (j : ℕ) (t : List ℕ) : ¬ j :: t <:+ t := fun h ↦ by
  have := h.length_le
  simp at this
  omega

/-- The sequences having a forbidden step `u⌢(g (idx u) + 1)`. -/
def W (g : ℕ → ℕ) : Set (List ℕ) := {x | ∃ u, (g (idx u) + 1) :: u <:+ x}

/-- The sequences with no forbidden step. -/
def U (g : ℕ → ℕ) : Set (List ℕ) := (W g)ᶜ

/-- The empty sequence lies in every `U g`. -/
theorem nil_mem_U (g : ℕ → ℕ) : [] ∈ U g := by
  rintro ⟨u, hu⟩
  exact List.cons_ne_nil _ _ (List.suffix_nil.mp hu)

/-- `W g` is a union of cones. -/
theorem W_eq_iUnion (g : ℕ → ℕ) : W g = ⋃ u, cone ((g (idx u) + 1) :: u) := by
  ext x
  simp [W, cone]

/-- `W g` is closed under extension. -/
theorem mem_W_of_suffix {g : ℕ → ℕ} {y x : List ℕ} (hy : y ∈ W g) (h : y <:+ x) : x ∈ W g := by
  obtain ⟨u, hu⟩ := hy
  exact ⟨u, hu.trans h⟩

/-- `U g` is closed under initial segments. -/
theorem mem_U_of_suffix {g : ℕ → ℕ} {y x : List ℕ} (hx : x ∈ U g) (h : y <:+ x) : y ∈ U g :=
  fun hy ↦ hx (mem_W_of_suffix hy h)

/-- From a sequence in `U g`, the step `g (idx t) + 1` leaves `U g` (Dow's Lemma 3.1(b)). -/
theorem cons_not_mem_U (g : ℕ → ℕ) (t : List ℕ) : (g (idx t) + 1) :: t ∉ U g :=
  fun h ↦ h ⟨t, List.suffix_refl _⟩

/-- Property (c) of Dow's Lemma 3.1, strengthened: below index `g (idx (t⌢j))`, the cone over
`t⌢j` stays in `U g` unless `j` is the forbidden step at `t`. -/
theorem mem_U_of_idx_lt {g : ℕ → ℕ} (hg : Monotone g) {t y : List ℕ} {j : ℕ} (ht : t ∈ U g)
    (hj : j ≠ g (idx t) + 1) (hy : j :: t <:+ y) (hlt : idx y < g (idx (j :: t))) : y ∈ U g := by
  rintro ⟨u, hu⟩
  rcases List.suffix_or_suffix_of_suffix hu hy with h | h
  · rcases List.suffix_cons_iff.mp h with h | h
    · obtain ⟨h1, rfl⟩ := List.cons.inj h
      exact hj h1.symm
    · exact ht ⟨u, h⟩
  · rcases List.suffix_cons_iff.mp h with h | h
    · obtain ⟨h1, rfl⟩ := List.cons.inj h
      exact hj h1
    · have h1 := hg (idx_le_of_suffix h)
      have h2 := idx_le_of_suffix hu
      have h3 := lt_idx_cons (g (idx u) + 1) u
      omega

/-- The set of initial segments of members of `S`. -/
def down (S : Set (List ℕ)) : Set (List ℕ) := {u | ∃ x ∈ S, u <:+ x}

/-- Every set is contained in its set of initial segments. -/
theorem subset_down (S : Set (List ℕ)) : S ⊆ down S := fun x hx ↦ ⟨x, hx, List.suffix_refl _⟩

/-- Initial segments of a finite set form a finite set. -/
theorem down_finite {S : Set (List ℕ)} (hS : S.Finite) : (down S).Finite := by
  have : down S = ⋃ x ∈ S, {u | u <:+ x} := by ext u; simp [down]
  rw [this]
  exact hS.biUnion fun x _ ↦ finite_suffixes x

end TopologyByExample.OpenProblems.Solutions.TbeOp1292
