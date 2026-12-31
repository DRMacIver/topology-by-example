/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAlphaTree
public import TopologyByExample.Spaces.DomainTheorySpaces

/-!
# Coding increasing words by binary strings

Prefix the characteristic bits by a one and stop at the final one.
An infinite extension of an increasing word becomes an extension of
the corresponding binary string.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set

namespace TopologyByExample.AlmostDisjointNoetherianNat

/-- Add an initial one, so that all our paths miss the one-letter word zero. -/
noncomputable def path (x : Set ℕ) : ℕ → Bool := by
  classical
  exact fun i ↦ match i with
    | 0 => true
    | j + 1 => decide (j ∈ x)

/-- Code the increasing word by its characteristic bits through the last entry. -/
noncomputable def code (d : Finset ℕ) : AlmostDisjointNoetherianNat :=
  ⟨List.ofFn fun i : Fin (d.sup Nat.succ + 1) ↦ path d i⟩

private theorem path_bit (x : Set ℕ) (j : ℕ) : path x (j + 1) = true ↔ j ∈ x := by
  classical
  simp only [path, decide_eq_true_eq]

private theorem initial_bits (d : Finset ℕ) (g : ℕ → Bool) :
    code d ∈ branch g ↔ ∀ j < d.sup Nat.succ + 1, g j = path d j := by
  constructor
  · rintro ⟨n, he⟩
    have hl := congrArg (fun w : AlmostDisjointNoetherianNat ↦ w.val.length) he
    simp only [code, List.length_ofFn] at hl
    subst n
    intro j hj
    have h := congrArg (fun w : AlmostDisjointNoetherianNat ↦ w.val[j]?) he
    simpa only [code, List.length_ofFn, getElem?_pos, List.getElem_ofFn, hj,
      Option.some.injEq] using h
  intro h
  refine ⟨d.sup Nat.succ + 1, congrArg AlmostDisjointNoetherianNat.mk ?_⟩
  exact congrArg List.ofFn (funext fun i ↦ h _ i.isLt)

/-- Reading the branch after its initial bit recovers an increasing word. -/
theorem code_on_branch (d : Finset ℕ) (g : ℕ → Bool) :
    code d ∈ branch g ↔ g 0 = true ∧ d ∈ Alpha.Tree.branch {j | g (j + 1) = true} := by
  rw [initial_bits]
  constructor
  · intro h
    refine ⟨h 0 (Nat.zero_lt_succ _), fun k hk j hj ↦ ?_⟩
    have hj' : j + 1 ≤ d.sup Nat.succ :=
      (Nat.succ_le_succ hj).trans (Finset.le_sup (f := Nat.succ) hk)
    change j ∈ (d : Set ℕ) ↔ g (j + 1) = true
    rw [h _ (Nat.lt_succ_of_le hj'), path_bit]
  rintro ⟨hg, hd⟩ (_ | j) hj
  · exact hg
  have hex : ∃ k ∈ d, j ≤ k := by
    by_contra! hn
    have hle : d.sup Nat.succ ≤ j := Finset.sup_le fun k hk ↦ hn k hk
    exact not_lt_of_ge (Nat.succ_le_succ hle) hj
  obtain ⟨k, hk, hjk⟩ := hex
  apply Bool.eq_iff_iff.mpr
  rw [path_bit]
  exact (hd k hk j hjk).symm

theorem code_on_path (d : Finset ℕ) (x : Set ℕ) :
    code d ∈ branch (path x) ↔ d ∈ Alpha.Tree.branch x := by
  have he : {j | path x (j + 1) = true} = x := Set.ext fun j ↦ path_bit _ j
  rw [code_on_branch, he, and_iff_right (show path x 0 = true from rfl)]

theorem code_injective : Injective code := by
  have hsub {d e : Finset ℕ} (h : code d = code e) : d ⊆ e := by
    have he : e ∈ Alpha.Tree.branch (e : Set ℕ) := fun _ _ _ _ ↦ Iff.rfl
    have hd : d ∈ Alpha.Tree.branch (e : Set ℕ) := by rwa [← code_on_path, h, code_on_path]
    exact fun k hk ↦ (hd k hk k le_rfl).mp hk
  exact fun _ _ h ↦ Finset.Subset.antisymm (hsub h) (hsub h.symm)

theorem path_misses (x : Set ℕ) : (⟨[false]⟩ : AlmostDisjointNoetherianNat) ∉
    branch (path x) := by
  rintro ⟨n, he⟩
  have hl := congrArg (fun w : AlmostDisjointNoetherianNat ↦ w.val.length) he
  simp only [List.length_ofFn, List.length_cons, List.length_nil] at hl
  subst n
  have h := congrArg (fun w : AlmostDisjointNoetherianNat ↦ w.val[0]?) he
  simp [path] at h

end TopologyByExample.AlmostDisjointNoetherianNat
