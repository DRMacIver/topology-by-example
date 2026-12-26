/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Filter.Cofinite
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# Extending countable coherent families of involutions

Let `a i` be a countable family of sets of natural numbers which increases modulo finite sets, and
let `p i` be an involution which moves only points of `a i`. Suppose that `p j` agrees with `p i` at
almost all points of `a i` for `i ≤ j`. If all `a i` are almost contained in `b`, then some
involution which moves only points of `b` agrees with each `p i` at almost all points of `a i`. It
can be prescribed on a subset of `b` which is almost disjoint from all the sets `a i`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function

namespace TopologyByExample

namespace PointTower

/-- An involution which moves only points of `a` maps `a` into itself. -/
theorem apply_mem {a : Set ℕ} {p : ℕ → ℕ} (hp : Involutive p) (hs : ∀ x ∉ a, p x = x) {x : ℕ}
    (hx : x ∈ a) : p x ∈ a := by
  by_contra h
  have h1 := hs _ h
  rw [hp x] at h1
  exact h (h1 ▸ hx)

/-- A countable linear order with a member has a monotone cofinal sequence. -/
private theorem exists_monotone_cofinal (J : Type*) [LinearOrder J] [Countable J] [Nonempty J] :
    ∃ m : ℕ → J, Monotone m ∧ ∀ i, ∃ n, i ≤ m n := by
  obtain ⟨m, hm, h⟩ := exists_seq_monotone_tendsto_atTop_atTop J
  exact ⟨m, hm, fun i ↦ (h.eventually_ge_atTop i).exists⟩

/-- The extension of a sequence of coherent involutions. -/
private theorem exists_extension_nat {a : ℕ → Set ℕ} {p : ℕ → ℕ → ℕ}
    (hp : ∀ n, Involutive (p n)) (hs : ∀ n, ∀ x ∉ a n, p n x = x)
    (hc : ∀ m n, m ≤ n → ∀ᶠ x in cofinite, x ∈ a m → p n x = p m x)
    {b r : Set ℕ} (hb : ∀ n, ∀ᶠ x in cofinite, x ∈ a n → x ∈ b)
    (hr : ∀ n, ∀ᶠ x in cofinite, x ∈ a n → x ∉ r) (hrb : r ⊆ b) {s : ℕ → ℕ} (h2 : Involutive s)
    (hsr : ∀ x ∉ r, s x = x) :
    ∃ q : ℕ → ℕ, Involutive q ∧ (∀ x ∉ b, q x = x) ∧
      (∀ n, ∀ᶠ x in cofinite, x ∈ a n → q x = p n x) ∧ ∀ x ∈ r, q x = s x := by
  classical
  let C (n : ℕ) : Set ℕ := {x | x ∈ a n ∧ (∀ k < n, x ∉ a k) ∧ x ∈ b ∧ x ∉ r}
  have hC {m n x : ℕ} (h : x ∈ C m) (h' : x ∈ C n) : m = n := by
    rcases lt_trichotomy m n with hlt | he | hlt
    · exact (h'.2.1 m hlt h.1).elim
    · exact he
    · exact (h.2.1 n hlt h'.1).elim
  let B (n : ℕ) : Set ℕ := {x | x ∈ C n ∧ p n x ∈ C n}
  have hB {n x : ℕ} (h : x ∈ B n) : p n x ∈ B n := ⟨h.2, (hp n x).symm ▸ h.1⟩
  let q (x : ℕ) : ℕ := if x ∈ r then s x else if h : ∃ n, x ∈ B n then p h.choose x else x
  have hq1 {x : ℕ} (h : x ∈ r) : q x = s x := ite_eq_left h
  have hq2 {n x : ℕ} (h : x ∈ B n) : q x = p n x := by
    have h' : ∃ n, x ∈ B n := ⟨n, h⟩
    have : q x = p h'.choose x := (ite_eq_right h.1.2.2.2).trans (dite_eq_left h')
    rw [this, hC h'.choose_spec.1 h.1]
  have hq3 {x : ℕ} (h : x ∉ r) (h' : ¬∃ n, x ∈ B n) : q x = x :=
    (ite_eq_right h).trans (dite_eq_right h')
  refine ⟨q, fun x ↦ ?_, fun x hx ↦ ?_, fun N ↦ ?_, fun x ↦ hq1⟩
  · by_cases h : x ∈ r
    · rw [hq1 h, hq1 (apply_mem h2 hsr h), h2 x]
    · by_cases h' : ∃ n, x ∈ B n
      · obtain ⟨n, hn⟩ := h'
        rw [hq2 hn, hq2 (hB hn), hp n x]
      · rw [hq3 h h', hq3 h h']
  · exact hq3 (fun h ↦ hx (hrb h)) fun ⟨n, hn⟩ ↦ hx hn.1.2.2.1
  · -- Almost all points of the pieces are treated.
    have hpt (n : ℕ) {P : ℕ → Prop} (h : ∀ᶠ x in cofinite, P x) :
        ∀ᶠ x in cofinite, P (p n x) := (hp n).injective.tendsto_cofinite.eventually h
    have hlow (n : ℕ) : ∀ᶠ x in cofinite, x ∈ a n → (∀ k < n, x ∉ a k) →
        ∀ k < n, p n x ∉ a k := by
      have : ∀ᶠ x in cofinite, ∀ k ∈ Finset.range n, p n x ∈ a k → p n (p n x) = p k (p n x) :=
        (eventually_all_finset _).mpr fun k hk ↦
          hpt n (hc k n (Finset.mem_range.mp hk).le)
      filter_upwards [this] with x hx _ hxk k hk hy
      refine hxk k hk ?_
      have h1 := hx k (Finset.mem_range.mpr hk) hy
      rw [hp n x] at h1
      exact h1 ▸ apply_mem (hp k) (hs k) hy
    have hBn (n : ℕ) : ∀ᶠ x in cofinite, x ∈ a n → (∀ k < n, x ∉ a k) → x ∈ B n := by
      filter_upwards [hb n, hr n, hpt n (hb n), hpt n (hr n), hlow n] with x h1 h3 h4 h5 h6 h7 h8
      have h9 := apply_mem (hp n) (hs n) h7
      exact ⟨⟨h7, h8, h1 h7, h3 h7⟩, h9, h6 h7 h8, h4 h9, h5 h9⟩
    have hall : ∀ᶠ x in cofinite, ∀ n ∈ Finset.range (N + 1),
        (x ∈ a n → (∀ k < n, x ∉ a k) → x ∈ B n) ∧ (x ∈ a n → p N x = p n x) :=
      (eventually_all_finset _).mpr fun n hn ↦
        (hBn n).and (hc n N (Nat.lt_succ_iff.mp (Finset.mem_range.mp hn)))
    filter_upwards [hall] with x hx hxN
    have hex : ∃ n, x ∈ a n := ⟨N, hxN⟩
    obtain ⟨h1, h3⟩ := hx (Nat.find hex)
      (Finset.mem_range.mpr (Nat.lt_succ_iff.mpr (Nat.find_min' hex hxN)))
    rw [hq2 (h1 (Nat.find_spec hex) fun k ↦ Nat.find_min hex), h3 (Nat.find_spec hex)]

/-- **Extension of coherent involutions.** A countable coherent family of involutions of sets which
are almost contained in `b` has a common extension to an involution of `b`, which can be prescribed
on a subset of `b` that is almost disjoint from all these sets. -/
theorem exists_extension {J : Type*} [LinearOrder J] [Countable J] {a : J → Set ℕ}
    {p : J → ℕ → ℕ} (hp : ∀ i, Involutive (p i)) (hs : ∀ i, ∀ x ∉ a i, p i x = x)
    (ha : ∀ i j, i ≤ j → ∀ᶠ x in cofinite, x ∈ a i → x ∈ a j)
    (hc : ∀ i j, i ≤ j → ∀ᶠ x in cofinite, x ∈ a i → p j x = p i x)
    {b r : Set ℕ} (hb : ∀ i, ∀ᶠ x in cofinite, x ∈ a i → x ∈ b)
    (hr : ∀ i, ∀ᶠ x in cofinite, x ∈ a i → x ∉ r) (hrb : r ⊆ b) {s : ℕ → ℕ} (h2 : Involutive s)
    (hsr : ∀ x ∉ r, s x = x) :
    ∃ q : ℕ → ℕ, Involutive q ∧ (∀ x ∉ b, q x = x) ∧
      (∀ i, ∀ᶠ x in cofinite, x ∈ a i → q x = p i x) ∧ ∀ x ∈ r, q x = s x := by
  rcases isEmpty_or_nonempty J with hJ | hJ
  · exact ⟨s, h2, fun x hx ↦ hsr x fun h ↦ hx (hrb h), isEmptyElim, fun _ _ ↦ rfl⟩
  · obtain ⟨m, hm, hcof⟩ := exists_monotone_cofinal J
    obtain ⟨q, h3, h4, h5, h6⟩ := exists_extension_nat (fun n ↦ hp (m n)) (fun n ↦ hs (m n))
      (fun k n hkn ↦ hc _ _ (hm hkn)) (fun n ↦ hb (m n)) (fun n ↦ hr (m n)) hrb h2 hsr
    refine ⟨q, h3, h4, fun i ↦ ?_, h6⟩
    obtain ⟨n, hn⟩ := hcof i
    filter_upwards [ha i _ hn, hc i _ hn, h5 n] with x h7 h8 h9 hx
    rw [h9 (h7 hx), h8 hx]

/-- Each infinite set has an involution, moving only its points, which fixes infinitely many points
and moves infinitely many points. -/
theorem exists_involutive {r : Set ℕ} (hr : r.Infinite) :
    ∃ s : ℕ → ℕ, Involutive s ∧ (∀ x ∉ r, s x = x) ∧ {x ∈ r | s x = x}.Infinite ∧
      {x ∈ r | s x ≠ x}.Infinite := by
  classical
  have := hr.to_subtype
  obtain ⟨e⟩ : Nonempty (r ≃ ℕ) := nonempty_equiv_of_countable
  let t (n : ℕ) : ℕ := if n % 4 = 1 then n + 2 else if n % 4 = 3 then n - 2 else n
  have ht : Involutive t := fun n ↦ by
    simp only [t]
    split_ifs <;> omega
  let s (x : ℕ) : ℕ := if h : x ∈ r then e.symm (t (e ⟨x, h⟩)) else x
  have h1 (n : ℕ) : s (e.symm n) = e.symm (t n) := by
    simp only [s, dite_eq_left (e.symm n).property, Subtype.coe_eta, Equiv.apply_symm_apply]
  have h2 {x : ℕ} (h : x ∉ r) : s x = x := dite_eq_right h
  have h3 (f : ℕ → ℕ) (hf : Injective f) : Injective fun n ↦ (e.symm (f n) : ℕ) :=
    Subtype.val_injective.comp (e.symm.injective.comp hf)
  refine ⟨s, fun x ↦ ?_, fun x ↦ h2, ?_, ?_⟩
  · by_cases h : x ∈ r
    · obtain ⟨n, hn⟩ := e.symm.surjective ⟨x, h⟩
      obtain rfl : (e.symm n : ℕ) = x := congrArg Subtype.val hn
      rw [h1, h1, ht n]
    · rw [h2 h, h2 h]
  · refine infinite_of_injective_forall_mem (h3 (fun n ↦ 2 * n) fun m n h ↦ by grind) fun n ↦
      ⟨(e.symm _).property, ?_⟩
    rw [h1]
    exact congrArg (fun k ↦ (e.symm k : ℕ)) (by simp only [t]; split_ifs <;> omega)
  · refine infinite_of_injective_forall_mem (h3 (fun n ↦ 4 * n + 1) fun m n h ↦ by grind) fun n ↦
      ⟨(e.symm _).property, fun h ↦ ?_⟩
    rw [h1] at h
    have h4 : t (4 * n + 1) = 4 * n + 1 := e.symm.injective (Subtype.ext h)
    simp only [t] at h4
    split_ifs at h4 <;> omega

end PointTower

end TopologyByExample
