/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Admissible
import TopologyByExample.Forcing.RandomGuess.Fatou
import TopologyByExample.Forcing.MillerValues.Bounds

/-!
# Fatou's lemma for tests with values

First apply Fatou's lemma to the strings. From the resulting infinitely many choices
select unboundedly many indices whose values at each level are caught. Both the eligibility
condition on the strings and the sets of values are arithmetical in the random point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.MeasuredQSet

open RandomKept PartitionTight RandomGuess CreatureQSet

variable {𝒩 : Set (Set ℕ)} {y : ℕ → Bool} {S : ℕ → Set ℕ} {t : ℕ → ℕ → ℕ → ℕ → Test} {r : ℕ → ℕ}

private def Clears (y : ℕ → Bool) (c : ℕ) (t : ℕ → ℕ → ℕ → ℕ → Test) (i l : ℕ) :=
  ∀ e < c, ∀ m ≥ i, ∀ u, t i l e m = u → ∀ s ∈ u.1, ¬ seg y s.length = s

private def AtPoint (y : ℕ → Bool) (c : ℕ) (t : ℕ → ℕ → ℕ → ℕ → Test) (i l q : ℕ) : Set ℕ :=
  {v | ∃ e < c, ∃ m u, t i l e m = u ∧ ∃ s, (q,s,v) ∈ u.2 ∧ seg y s.length = s}

private theorem atPoint_bounds (c : ℕ) (hs : ∀ i l e m, Small (r e) m (t i l e m)) :
    ∃ d, ∀ i l, ∀ q ≥ d, ∃ L, Adm d q L ∧ ∀ v ∈ AtPoint y c t i l q, v ∈ L := by
  obtain ⟨d, -, hd⟩ := exists_adm r c 0
  refine ⟨d, fun i l q hq ↦ ?_⟩
  let F (e m : ℕ) := ((t i l e m).2.map fun p ↦ p.2.1.length).sum
  let b := (Finset.range c).sup fun e ↦ (Finset.range (q + 1)).sup (F e)
  obtain ⟨L, hL, hv⟩ := hd (fun e m u ↦ t i l e m = u)
    (fun _ _ _ _ h h' ↦ h.symm.trans h') (fun e m u h ↦ h ▸ hs i l e m)
    (List.replicate c 1) (by simp) q hq (seg y b)
  refine ⟨L, hL, ?_⟩
  rintro v ⟨e, he, m, u, rfl, s, h, hy⟩
  have hm := ((hs i l e m).level _ _ _ h).1
  have hb : s.length ≤ b := calc
    s.length ≤ F e m := List.le_sum_of_mem (List.mem_map_of_mem h)
    _ ≤ (Finset.range (q + 1)).sup (F e) := Finset.le_sup (Finset.mem_range.mpr (by omega))
    _ ≤ b := Finset.le_sup (f := fun e ↦ (Finset.range (q + 1)).sup (F e))
      (Finset.mem_range.mpr he)
  exact (hv v).mpr ⟨e, 0, m, _, by simp [he], Nat.zero_le _, hm, rfl,
    s, h, hy ▸ seg_prefix y hb⟩

/-- For almost all `i`, infinitely many `l` avoid all bad tests in the first `c` rows from
column `i` on. Each row has a fixed rate, independent of `i` and `l`. -/
theorem exists_fatou_values (ha : ArithClosed 𝒩) (hy : RandomOver 𝒩 y)
    (hS : ∀ e, Catches 𝒩 y S (Adm e)) (c : ℕ)
    (ht : Ar 𝒩 fun p : (ℕ × ℕ × ℕ × ℕ) × Test ↦ t p.1.1 p.1.2.1 p.1.2.2.1 p.1.2.2.2 = p.2)
    (hs : ∀ i l e m, Small (r e) m (t i l e m)) :
    ∃ k, ∀ i ≥ k, ∀ b, ∃ l ≥ b, ∀ e < c, ∀ m ≥ i, ¬ Bad y S (t i l e m) := by
  obtain ⟨A, hA, eA⟩ : ∃ A, Ar 𝒩 A ∧ ∀ i l e m u, t i l e m = u ↔ A ((i,l,e,m),u) :=
    ⟨_, ht, fun _ _ _ _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒩 fun p : (ℕ × ℕ × ℕ × ℕ) × Str ↦
      p.2 ∈ (t p.1.1 p.1.2.1 p.1.2.2.1 p.1.2.2.2).1 := by
    have h : Ar 𝒩 fun p : (ℕ × ℕ × ℕ × ℕ) × Str ↦ ∃ u : Test, A (p.1,u) ∧ p.2 ∈ u.1 :=
      by arith ha [hA]
    exact h.of_iff fun ⟨⟨i,l,e,m⟩,s⟩ ↦ by simp [← eA]
  obtain ⟨E, hE, hw, h⟩ := exists_fatou ha c (A := fun i l e m ↦ {s | s ∈ (t i l e m).1})
    h1 (fun i l e m ↦ ⟨((t i l e m).1.map List.length).sum, fun _ h ↦
      List.le_sum_of_mem (List.mem_map_of_mem h)⟩) (fun i l e m ↦ (hs i l e m).weight)
  obtain ⟨k, hk⟩ := h y (hy E hE hw)
  have hp : ∃ k, ∀ i ≥ k, ∀ b, ∃ l ≥ b, Clears y c t i l := by
    refine ⟨k, fun i hi b ↦ ?_⟩
    obtain ⟨l, hl, h⟩ := hk i hi b
    refine ⟨l, hl, ?_⟩
    rintro e he m hm u rfl s h' hy'
    exact h e he m hm s h' hy'.symm
  have ha' := arithClosed_adjoin ha y
  have hA' := ar_adjoin (a := y) ha hA
  obtain ⟨B, hB, eB⟩ : ∃ B, Ar (adjoin 𝒩 y) B ∧ ∀ n s, seg y n = s ↔ B (n,s) :=
    ⟨_, ar_adjoin_seg ha y, fun _ _ ↦ Iff.rfl⟩
  have hP : Ar (adjoin 𝒩 y) fun p : ℕ × ℕ ↦ Clears y c t p.1 p.2 := by
    simp only [Clears, eA, eB]
    arith ha' [hA', hB]
  have hH : Ar (adjoin 𝒩 y) fun p : ℕ × ℕ × ℕ × ℕ ↦ p.2.2.2 ∈ AtPoint y c t p.1 p.2.1 p.2.2.1 := by
    simp only [AtPoint, Set.mem_ofPred_eq, eA, eB]
    arith ha' [hA', hB]
  have hlt (i l q) : ∀ v ∈ AtPoint y c t i l q, v < Num.P q := by
    rintro v ⟨e, -, m, u, rfl, s, h, -⟩
    exact ((hs i l e m).level _ _ _ h).2
  obtain ⟨d, hd⟩ := atPoint_bounds (y := y) c hs
  obtain ⟨j, hj⟩ := exists_caught ha hy hS hP hH hlt hd hp
  refine ⟨j, fun i hi b ↦ ?_⟩
  obtain ⟨l, hl, hclear, hvals⟩ := hj i hi b
  refine ⟨l, hl, fun e he m hm hb ↦ ?_⟩
  rcases hb with ⟨s, h, h'⟩ | ⟨q, s, v, h, h', hbad⟩
  · exact hclear e he m hm _ rfl s h h'.symm
  exact hbad (hvals q (hm.trans ((hs i l e m).level _ _ _ h).1)
    ⟨e, he, m, _, rfl, s, h, h'.symm⟩)

end TopologyByExample.Forcing.MeasuredQSet
