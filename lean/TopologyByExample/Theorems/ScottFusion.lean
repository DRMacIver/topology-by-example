/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# Fusion of finite chains with countable certificates

Keep witnesses of unbounded countable rank at every finite stage. A countable
colouring suffices to fix the next index and all the certificates in a finite
square. Reading one chain from each stage gives eventual constancy separately
at each pair of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter

namespace TopologyByExample.SecondScott

private theorem cofinal_colour {C : Type} [Countable C] (f : OmegaOne → C) :
    ∃ a, ∀ b, ∃ d ≥ b, f d = f a := by
  by_contra! h
  have hb : ∀ c : C, ∃ b : OmegaOne, ∀ d ≥ b, f d ≠ c := by
    intro c
    by_cases hc : c ∈ range f
    · obtain ⟨a, rfl⟩ := hc
      exact h a
    exact ⟨⊥, fun d _ hd ↦ hc ⟨d, hd⟩⟩
  choose b hb using hb
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  exact hb (f d) d (hd (mem_range_self _)) rfl

variable {X : Type*} (r : X → X → Prop) (M : ℕ → Set X) (cert : ℕ → ℕ → X → ℕ)
  (D : OmegaOne → Set X)

private structure Stage (n : ℕ) where
  k : ℕ → ℕ
  c : ℕ → ℕ → ℕ
  bound : ∀ i ≤ n, i ≤ k i
  large : ∀ a : OmegaOne, ∃ f : ℕ → X,
    (∀ i ≤ n, f i ∈ M (k i)) ∧ (∀ i < n, r (f i) (f (i + 1))) ∧
    (∀ i < n, ∀ j < n, cert (k i) j (f i) = c i j) ∧ f n ∈ D a

private theorem extend (hd : Antitone D)
    (hs : ∀ i x a, x ∈ M i → x ∈ D a → ∀ β < a, ∃ j ≥ i + 1, ∃ y ∈ M j ∩ D β, r x y)
    (n : ℕ) (s : Stage r M cert D n) :
    ∃ t : Stage r M cert D (n + 1), (∀ i ≤ n, t.k i = s.k i) ∧
      ∀ i < n, ∀ j < n, t.c i j = s.c i j := by
  classical
  have he : ∀ a : OmegaOne, ∃ (f : ℕ → X) (l : ℕ) (y : X),
      (∀ i ≤ n, f i ∈ M (s.k i)) ∧ (∀ i < n, r (f i) (f (i + 1))) ∧
      (∀ i < n, ∀ j < n, cert (s.k i) j (f i) = s.c i j) ∧
      s.k n + 1 ≤ l ∧ y ∈ M l ∩ D a ∧ r (f n) y := by
    intro a
    obtain ⟨b, hab⟩ := exists_gt a
    obtain ⟨f, hm, hr, hc, hfb⟩ := s.large b
    obtain ⟨l, hl, y, hy, hf⟩ := hs _ _ _ (hm n le_rfl) hfb a hab
    exact ⟨f, l, y, hm, hr, hc, hl, hy, hf⟩
  choose f l y hm hr hc hl hy hf using he
  let col (a : OmegaOne) : ℕ × (Fin (n + 1) → Fin (n + 1) → ℕ) :=
    (l a, fun i j ↦ cert (s.k i) j (f a i))
  obtain ⟨a, ha⟩ := cofinal_colour col
  let k : ℕ → ℕ := fun i ↦ if i ≤ n then s.k i else l a
  let c : ℕ → ℕ → ℕ := fun i j ↦ cert (s.k i) j (f a i)
  refine ⟨⟨k, c, ?_, ?_⟩, fun i hi ↦ ite_eq_left hi, hc a⟩
  · intro i hi
    by_cases h : i ≤ n
    · simpa [k, h] using s.bound i h
    have hb := s.bound n le_rfl
    have hla := hl a
    simp only [k, ite_eq_right h]
    omega
  intro b
  obtain ⟨d, hbd, heq⟩ := ha b
  have hed : l d = l a := congrArg Prod.fst heq
  let g := fun i ↦ if i ≤ n then f d i else y d
  refine ⟨g, ?_, ?_, ?_, by simpa [g] using hd hbd (hy d).2⟩
  · intro i hi
    by_cases h : i ≤ n
    · simpa [g, k, h] using hm d i h
    simpa [g, k, h, hed] using (hy d).1
  · intro i hi
    rcases (Nat.lt_succ_iff.mp hi).eq_or_lt with h | h
    · subst i
      simpa [g] using hf d
    simpa [g, h.le, Nat.succ_le_of_lt h] using hr d i h
  · intro i hi j hj
    have e := congrFun (congrFun (congrArg Prod.snd heq) ⟨i, hi⟩) ⟨j, hj⟩
    simpa [g, k, c, col, Nat.lt_succ_iff.mp hi] using e

/-- Descending rank sets with arbitrarily extendible finite chains admit
an array of finite chains with eventually constant certificates. -/
theorem fusion (hd : Antitone D) (h0 : ∀ a, (M 0 ∩ D a).Nonempty)
    (hs : ∀ i x a, x ∈ M i → x ∈ D a → ∀ β < a, ∃ j ≥ i + 1, ∃ y ∈ M j ∩ D β, r x y) :
    ∃ (k : ℕ → ℕ) (f : ℕ → ℕ → X), (∀ i, i ≤ k i) ∧
      (∀ i, ∀ᶠ n in atTop, f n i ∈ M (k i) ∧ r (f n i) (f n (i + 1))) ∧
      (∀ i j, ∃ c, ∀ᶠ n in atTop, cert (k i) j (f n i) = c) := by
  classical
  let start : Stage r M cert D 0 :=
    ⟨fun _ ↦ 0, fun _ _ ↦ 0, fun _ h ↦ h, fun a ↦ by
      obtain ⟨x, hx, hy⟩ := h0 a
      exact ⟨fun _ ↦ x, fun _ _ ↦ hx, by simp, by simp, hy⟩⟩
  choose nextStep hk hc using extend r M cert D hd hs
  let s : ∀ n, Stage r M cert D n := Nat.rec start nextStep
  let k (i : ℕ) := (s i).k i
  have hki (i n : ℕ) (hin : i ≤ n) : (s n).k i = k i := by
    induction n, hin using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact (hk n (s n) i hn).trans ih
  choose f hm hr he _ using fun n ↦ (s n).large ⊥
  refine ⟨k, f, fun i ↦ (s i).bound i le_rfl, ?_, ?_⟩
  · intro i
    filter_upwards [eventually_gt_atTop i] with n hn
    rw [← hki i n hn.le]
    exact ⟨hm n i hn.le, hr n i hn⟩
  intro i j
  let m := max i j + 1
  have hi : i < m := Nat.lt_succ_of_le (le_max_left _ _)
  have hj : j < m := Nat.lt_succ_of_le (le_max_right _ _)
  refine ⟨(s m).c i j, ?_⟩
  filter_upwards [eventually_ge_atTop m] with n hn
  rw [← hki i n (hi.le.trans hn), he n i (hi.trans_le hn) j (hj.trans_le hn)]
  induction n, hn using Nat.le_induction with
  | base => rfl
  | succ n hn ih => exact (hc n (s n) i (hi.trans_le hn) j (hj.trans_le hn)).trans ih

end TopologyByExample.SecondScott
