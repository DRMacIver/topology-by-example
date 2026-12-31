/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.AtPoint
import Mathlib.Tactic.Linarith

/-!
# Fusion inside decreasing closed sets

The auxiliary state determines a closed set of good nodes. As long as it
keeps a prescribed share of each level, the fusion mass restricted to the
diagonal of the closed sets is positive. This applies both to sections of
closed relations and to simultaneous bounds on bad decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.MeasuredTrees

open Forcing.PartitionTight Forcing.RandomGuess

/-- A summable budget leaving half the mass at the limit. -/
noncomputable def share (n : ℕ) : ℝ := 2⁻¹ + 2⁻¹ ^ (n + 2)

variable {𝒩 : Set (Set ℕ)} {α : Type} [Primcodable α] {A : ℕ → Str → ℝ}
  {D : ℕ → ℕ → Prop} {C : ℕ × α → Set Str} (h : ArithClosed 𝒩)
  (ha : ArR 𝒩 fun p : ℕ × Str ↦ A p.1 p.2)
  (hc : Ar 𝒩 fun p : (ℕ × α) × Str ↦ p.2 ∈ C p.1)

include h ha hc

theorem ar_retained : Ar 𝒩 fun p : ℕ × ℕ × α ↦
    ∀ k, share p.1 * A p.2.1 [] ≤ sumAt ((C p.2).indicator (A p.2.1)) [] k := by
  classical
  have hs : ArR 𝒩 share := ArR.add h
    (((ArR.halves h).comp h (f := fun _ : ℕ ↦ 1) (.const 1)).congr (fun _ ↦ (pow_one _).symm))
    ((ArR.halves h).comp h (f := fun n ↦ n + 2) (by arith h))
  let F (u : ℕ × α) := (C u).indicator (A u.1)
  have hF : ArR 𝒩 fun p : (ℕ × α) × Str ↦ F p.1 p.2 := by
    refine (ArR.ite h hc
      (ha.comp h (f := fun p : (ℕ × α) × Str ↦ (p.1.1, p.2)) (by arith h))
      (ArR.nought h)).congr fun p ↦ by unfold F; rw [Set.indicator_apply]
  exact Ar.all h (P := fun (p : ℕ × ℕ × α) n ↦ share p.1 * A p.2.1 [] ≤ sumAt (F p.2) [] n)
    (ArR.le h (ArR.mul h (hs.comp h (f := fun p : (ℕ × ℕ × α) × ℕ ↦ p.1.1) (by arith h))
      (ha.comp h (f := fun p : (ℕ × ℕ × α) × ℕ ↦ (p.1.2.1, [])) (by arith h)))
      ((ArR.sumAt h (f := F) hF).comp h
        (f := fun p : (ℕ × ℕ × α) × ℕ ↦ (p.1.2, [], p.2)) (by arith h)))

theorem exists_guarded_fusion (hd : Ar 𝒩 fun p : ℕ × ℕ ↦ D p.1 p.2)
    (hf : ∀ i, NearlyFair (A i)) {u : ℕ × α} (hp : 0 < A u.1 [])
    {R : ℕ → (ℕ × α) → (ℕ × α) → Prop}
    (hR : Ar 𝒩 fun p : ℕ × (ℕ × α) × ℕ × α ↦ R p.1 p.2.1 p.2.2)
    {J : ℕ → (ℕ × α) → Prop} (hu : J 0 u)
    (hs : ∀ n v, J n v → ∃ w : ℕ × α, Advance A D n (A v.1) (A w.1) ∧ R n v w)
    (hj : ∀ n v w, J n v → Advance A D n (A v.1) (A w.1) → R n v w →
      J (n + 1) w ∧ C w ⊆ C v)
    (hcl : ∀ n v, J n v → Closed (C v))
    (hk : ∀ n v, J n v → ∀ k, share n * A v.1 [] ≤ sumAt ((C v).indicator (A v.1)) [] k) :
    ∃ q ∈ masses 𝒩, 0 < q [] ∧ supp q ⊆ supp (A u.1) ∧ (∀ n, Front A (D n) q) ∧
      ∃ f : ℕ → ℕ × α, f 0 = u ∧ ∀ n, J n (f n) ∧ R n (f n) (f (n + 1)) ∧
        supp q ⊆ supp (A (f n).1) ∧ ∀ t ∈ supp q, n ≤ t.length → t ∈ C (f n) := by
  obtain ⟨G, hG, eg⟩ : ∃ G, Ar 𝒩 G ∧ ∀ i t, t ∈ C i ↔ G (i, t) :=
    ⟨_, hc, fun _ _ ↦ Iff.rfl⟩
  have hr : Ar 𝒩 fun p : ℕ × (ℕ × α) × ℕ × α ↦ C p.2.2 ⊆ C p.2.1 := by
    simp only [Set.subset_def, eg]
    arith h [hG]
  obtain ⟨q, hq, hs, he, hf, f, hfa, h0, hf'⟩ := exists_fusion h ha hd hf
    (R := fun n v w ↦ R n v w ∧ C w ⊆ C v) (Ar.and h hR hr) hu (fun n v h ↦ by
      obtain ⟨w, ha, hr⟩ := hs n v h
      exact ⟨w, ha, hr, (hj n v w h ha hr).2⟩)
    (fun n v w h h' h'' ↦ (hj n v w h h' h''.1).1)
  have ht : Antitone (fun n ↦ C (f n)) := antitone_nat_of_succ_le fun i ↦ (hf' i).2.1.2
  let T := {t : Str | t ∈ C (f t.length)}
  have hT : Closed T := fun t ht' s hs ↦ ht hs.length_le (hcl _ _ (hf' t.length).1 t ht' s hs)
  have hta : Ar 𝒩 fun s ↦ s ∈ T := by
    obtain ⟨F, hF, eh⟩ : ∃ F, Ar 𝒩 F ∧ ∀ i u, f i = u ↔ F (i, u) :=
      ⟨_, hfa, fun _ _ ↦ Iff.rfl⟩
    refine Ar.of_iff (R := fun s : Str ↦ ∃ u : ℕ × α, F (s.length, u) ∧ G (u, s))
      (by arith h [hF, hG]) fun s ↦ ?_
    simp [← eh, ← eg, T]
  have h1 : 0 < restrict q T [] := by
    have hpos : 0 < q [] := by rw [he]; exact hp
    refine (half_pos hpos).trans_le (le_restrict (s := []) hq.1.toIsMass hT 0 fun n _ ↦ ?_)
    have h2 := hk _ _ (hf' n).1 n
    refine le_trans ?_ (h2.trans_eq (sumAt_congr (g := T.indicator q) fun t _ ht ↦ ?_))
    · rw [← (hf' n).2.2.2 [] (Nat.zero_le n)]
      unfold share
      have h3 := hq.1.nonneg []
      have : (0 : ℝ) ≤ 2⁻¹ ^ (n + 2) * q [] := by positivity
      linarith only [this]
    · have h : t.length = n := by simpa using ht
      have e : t ∈ T ↔ t ∈ C (f n) := by simp [T, h]
      classical
      simp only [Set.indicator_apply, e, (hf' n).2.2.2 _ h.le]
  have hs' : supp (restrict q T) ⊆ supp q := fun _ h ↦ lt_of_lt_of_le h
    (restrict_le hq.1.toIsMass)
  exact ⟨_, restrict_mem h hq hT hta, h1, hs'.trans hs, fun n ↦ (hf n).mono hs', f, h0,
    fun n ↦ ⟨(hf' n).1, (hf' n).2.1.1, hs'.trans (hf' n).2.2.1, fun _ h h' ↦
      ht h' (mem_of_restrict (C := T) hq.1.toIsMass h)⟩⟩

end TopologyByExample.MeasuredTrees
