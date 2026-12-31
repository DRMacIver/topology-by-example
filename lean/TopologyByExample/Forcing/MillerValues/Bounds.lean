/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Admissible
import Mathlib.Data.Set.Finite.Powerset
import TopologyByExample.Forcing.MillerValues.Selection

/-!
# Catching the values of infinitely many eligible terms

Choose eligible indices tending to infinity so that the values at each level `q` stabilize
after `q + 1` terms. The union at level `q` therefore costs a factor of at most `q + 2`
in width. Its width is still narrow. The sequence of sets which catches the admissible
values also catches this union, since the choice is arithmetic in the random point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.MeasuredQSet

open RandomKept PartitionTight RandomGuess CreatureQSet PointKept Filter

variable {𝒩 : Set (Set ℕ)} {y : ℕ → Bool} {S : ℕ → Set ℕ}
  {P : ℕ → ℕ → Prop} {H : ℕ → ℕ → ℕ → Set ℕ} {d : ℕ}

private theorem exists_joint
    (hw : ∀ i l, ∀ q ≥ d, ∃ L, Adm d q L ∧ ∀ v ∈ H i l q, v ∈ L) :
    ∃ e, ∀ (g : ℕ × ℕ → ℕ) (i q : ℕ), ∃ L, Adm e q L ∧
      (e ≤ q → ∀ n ≤ q + 1, ∀ v ∈ H i (g (i,n)) q, v ∈ L) := by
  have h : Narrow fun q ↦ q + 2 :=
    (narrow_two_pow 1).mono (.of_forall fun q ↦ by rw [pow_one]; exact Nat.lt_two_pow_self.le)
  obtain ⟨e, he, he'⟩ := (h.mul (narrow_width d)).exists_le_width d
  refine ⟨e, fun g i q ↦ ?_⟩
  by_cases hq : e ≤ q
  swap
  · exact ⟨[], ⟨by simp, ⟨0, by simp, by simp⟩⟩, fun h ↦ (hq h).elim⟩
  choose f hf hv using fun n ↦ hw i (g (i,n)) q (he.trans hq)
  have hlen (l : List ℕ) : (l.flatMap f).length ≤ l.length * maxWidth d q := by
    induction l with
    | nil => simp
    | cons a l ih =>
      have := narrowAt_iff.mp (hf a).2
      simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.succ_mul]
      omega
  refine ⟨(List.range (q + 2)).flatMap f, ⟨fun v h ↦ ?_, narrowAt_iff.mpr ?_⟩,
    fun _ n hn v h ↦ List.mem_flatMap.mpr ⟨n, List.mem_range.mpr (by omega), hv n v h⟩⟩
  · obtain ⟨n, -, hn⟩ := List.mem_flatMap.mp h
    exact (hf n).1 v hn
  · simpa using (hlen (List.range (q + 2))).trans (by simpa using he' q hq)

/-- If the eligible indices are eventually unbounded, so are the eligible indices whose
values are caught at every sufficiently high level, with the same cutoff as the row. -/
theorem exists_caught (ha : ArithClosed 𝒩) (hy : RandomOver 𝒩 y)
    (hS : ∀ e, Catches 𝒩 y S (Adm e))
    (hP : Ar (adjoin 𝒩 y) fun p : ℕ × ℕ ↦ P p.1 p.2)
    (hH : Ar (adjoin 𝒩 y) fun p : ℕ × ℕ × ℕ × ℕ ↦ p.2.2.2 ∈ H p.1 p.2.1 p.2.2.1)
    (hlt : ∀ i l q, ∀ v ∈ H i l q, v < Num.P q)
    (hw : ∀ i l, ∀ q ≥ d, ∃ L, Adm d q L ∧ ∀ v ∈ H i l q, v ∈ L)
    (hp : ∃ k, ∀ i ≥ k, ∀ b, ∃ l ≥ b, P i l) :
    ∃ k, ∀ i ≥ k, ∀ b, ∃ l ≥ b, P i l ∧ ∀ q ≥ i, H i l q ⊆ S q := by
  have ha' := arithClosed_adjoin ha y
  obtain ⟨g, hg, hgood⟩ := exists_stable ha' hP hH fun i q ↦ by
    refine (Set.finite_Iio (Num.P q)).powerset.subset ?_
    rintro _ ⟨l, rfl⟩
    exact fun v hv ↦ hlt i l q v hv
  obtain ⟨e, he⟩ := exists_joint hw
  let R (p : ℕ × ℕ) (L : List ℕ) := Adm e p.2 L ∧ (e ≤ p.2 → ∀ n ≤ p.2 + 1, ∀ l,
    g (p.1,n) = l → ∀ v ∈ H p.1 l p.2, v ∈ L)
  have har : Ar (adjoin 𝒩 y) fun p : (ℕ × ℕ) × List ℕ ↦ R p.1 p.2 := by
    obtain ⟨A, hA, eA⟩ : ∃ A, Ar (adjoin 𝒩 y) A ∧ ∀ i n l, g (i,n) = l ↔ A ((i,n),l) :=
      ⟨_, hg, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨B, hB, eB⟩ : ∃ B, Ar (adjoin 𝒩 y) B ∧ ∀ i l q v, v ∈ H i l q ↔ B (i,l,q,v) :=
      ⟨_, hH, fun _ _ _ _ ↦ Iff.rfl⟩
    refine .and ha' ((ar_adm ha').comp ha' (f := fun p : (ℕ × ℕ) × List ℕ ↦
      (e,p.1.2,p.2)) (by arith ha')) ?_
    simp only [eA, eB]
    arith ha' [hA, hB]
  obtain ⟨f, hf, hf'⟩ := exists_fun ha' (R := R) har fun p ↦ by
    obtain ⟨L, hL, hL'⟩ := he g p.1 p.2
    exact ⟨L, hL, fun hq n hn l h ↦ h ▸ hL' hq n hn⟩
  obtain ⟨k, hk⟩ := Catches.adjoin ha hy ((ar_adm ha).comp ha
    (f := fun p : ℕ × List ℕ ↦ (e,p)) (by arith ha)) (finite_adm e) (hS e)
    (R := fun i q l ↦ f (i,q) = l) (hf.comp ha'
      (f := fun p : ℕ × ℕ × List ℕ ↦ ((p.1,p.2.1),p.2.2)) (by arith ha'))
    (fun i q l h ↦ h ▸ (hf' (i,q)).1) (fun _ _ _ _ h h' ↦ h.symm.trans h')
  obtain ⟨j, hj⟩ := hp
  refine ⟨max (max k j) e, fun i hi b ↦ ?_⟩
  obtain ⟨h1, h2⟩ := hgood i (hj i (by omega))
  refine ⟨_, (h1 b).1, (h1 b).2, fun q hq v hv ↦ hk i (by omega) q hq _ rfl v ?_⟩
  have h3 := (hf' (i,q)).2 (show e ≤ q by omega)
  rcases Nat.lt_or_ge q b with h | h
  · rw [h2 q b h] at hv
    exact h3 (q + 1) le_rfl _ rfl v hv
  · exact h3 b (by omega) _ rfl v hv

end TopologyByExample.Forcing.MeasuredQSet
