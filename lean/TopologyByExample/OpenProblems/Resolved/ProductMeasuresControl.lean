/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Preimage
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Lattice.Nat

/-!
# Finite control of functions on power sets

A set `J` has finite control if every function `F : J → Set J → ℕ` is bounded, for each `x` and up
to a prescribed number `k` of exceptions, by a number depending on `x` and `k` only, on sets with
arbitrary prescribed finite traces, and this simultaneously for any two points. In ZFC this
can fail; it holds after adding supercompact many Cohen reals.

The property passes to smaller sets, and it takes a more convenient form for functions
`A → Set C → ℕ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

open Finset

/-- Every function on `J` and its power set is controlled by finite sets and numbers: if `t` is a
finite set of size at most `l`, where `l` is at least the bound for `x` and `k`, and `t` contains at
most `k` points of the finite set `E x k`, then on `t` a set `z` can be prescribed in such a way
that `F x z` and `F y z` are at most the bounds for `x, k` and `y, l`. -/
def Controlled (J : Type) : Prop :=
  ∀ F : J → Set J → ℕ, ∃ (E : J → ℕ → Set J) (n : J → ℕ → ℕ), (∀ x k, (E x k).Finite) ∧
    ∀ (x y : J) (k l : ℕ) (t a : Finset J), n x k ≤ l → a ⊆ t → t.card ≤ l →
      (∀ c ⊆ t, (∀ i ∈ c, i ∈ E x k) → c.card ≤ k) →
      ∃ z : Set J, (∀ i ∈ t, i ∈ z ↔ i ∈ a) ∧ F x z ≤ n x k ∧ F y z ≤ n y l

/-- Every set has finite control. -/
def Principle : Prop := ∀ J : Type, Controlled J

variable {A C J K : Type}

/-- Finite control passes to smaller sets. -/
theorem Controlled.of_injective (h : Controlled K) {f : J → K} (hf : Function.Injective f) :
    Controlled J := by
  classical
  intro F
  let F' (x : K) (z : Set K) : ℕ := if h : ∃ i, f i = x then F h.choose (f ⁻¹' z) else 0
  have hF' (i : J) (z : Set K) : F' (f i) z = F i (f ⁻¹' z) := by
    have h : ∃ j, f j = f i := ⟨i, rfl⟩
    simp only [F', h, dite_true, hf h.choose_spec]
  obtain ⟨E, n, hE, hn⟩ := h F'
  refine ⟨fun x k ↦ f ⁻¹' E (f x) k, fun x ↦ n (f x),
    fun x k ↦ (hE _ k).preimage hf.injOn, fun x y k l t a h1 h2 h3 h4 ↦ ?_⟩
  obtain ⟨z, hz, hx, hy⟩ := hn (f x) (f y) k l (t.map ⟨f, hf⟩) (a.map ⟨f, hf⟩) h1
    (map_subset_map.mpr h2) (by rwa [card_map]) fun c hc hcE ↦ by
      obtain ⟨c, hct, rfl⟩ := subset_map_iff.mp hc
      rw [card_map]
      exact h4 c hct fun i hi ↦ hcE _ (mem_map_of_mem _ hi)
  refine ⟨f ⁻¹' z, fun i hi ↦ ?_, by rwa [hF'] at hx, by rwa [hF'] at hy⟩
  have := hz (f i) (mem_map_of_mem ⟨f, hf⟩ hi)
  rwa [show f i = (⟨f, hf⟩ : J ↪ K) i from rfl, mem_map'] at this

/-- The two-sorted form of finite control. -/
theorem Controlled.two (h : Controlled (A ⊕ C)) (F : A → Set C → ℕ) :
    ∃ (E : A → ℕ → Set C) (n : A → ℕ → ℕ), (∀ x k, (E x k).Finite) ∧
      ∀ (x y : A) (k l : ℕ) (t a : Finset C), n x k ≤ l → a ⊆ t → t.card ≤ l →
        (∀ c ⊆ t, (∀ i ∈ c, i ∈ E x k) → c.card ≤ k) →
        ∃ z : Set C, (∀ i ∈ t, i ∈ z ↔ i ∈ a) ∧ F x z ≤ n x k ∧ F y z ≤ n y l := by
  classical
  obtain ⟨E, n, hE, hn⟩ := h fun x z ↦ x.elim (fun x ↦ F x (Sum.inr ⁻¹' z)) fun _ ↦ 0
  refine ⟨fun x k ↦ Sum.inr ⁻¹' E (.inl x) k, fun x ↦ n (.inl x),
    fun x k ↦ (hE _ k).preimage Sum.inr_injective.injOn, fun x y k l t a h1 h2 h3 h4 ↦ ?_⟩
  obtain ⟨z, hz, hx, hy⟩ := hn (.inl x) (.inl y) k l (t.map ⟨_, Sum.inr_injective⟩)
    (a.map ⟨_, Sum.inr_injective⟩) h1 (map_subset_map.mpr h2) (by rwa [card_map])
    fun c hc hcE ↦ by
      obtain ⟨c, hct, rfl⟩ := subset_map_iff.mp hc
      rw [card_map]
      exact h4 c hct fun i hi ↦ hcE _ (mem_map_of_mem _ hi)
  refine ⟨Sum.inr ⁻¹' z, fun i hi ↦ ?_, hx, hy⟩
  have := hz (Sum.inr i) (mem_map_of_mem ⟨Sum.inr, Sum.inr_injective⟩ hi)
  rwa [show (Sum.inr i : A ⊕ C) = (⟨Sum.inr, Sum.inr_injective⟩ : C ↪ A ⊕ C) i from rfl,
    mem_map'] at this

/-- One bound for each point suffices for sets separating two given points. -/
theorem Controlled.pairs (h : Controlled (A ⊕ C)) (F : A → Set C → ℕ) :
    ∃ m : A → ℕ, ∀ (x y : A) (i j : C), i ≠ j →
      ∃ z : Set C, i ∈ z ∧ j ∉ z ∧ F x z ≤ m x ∧ F y z ≤ m y := by
  classical
  obtain ⟨E, n, -, hn⟩ := h.two F
  let m (x : A) : ℕ := max (n x 2) (n x (max 2 (n x 2)))
  have key (x y : A) (i j : C) (hij : i ≠ j) (a : Finset C)
      (ha : a ⊆ ({i, j} : Finset C)) (hxy : n x 2 ≤ n y 2) :
      ∃ z : Set C, (∀ i' ∈ ({i, j} : Finset C), i' ∈ z ↔ i' ∈ a) ∧ F x z ≤ m x ∧ F y z ≤ m y := by
    have hc : ({i, j} : Finset C).card = 2 := card_pair hij
    obtain ⟨z, hz, h1, h2⟩ := hn x y 2 (max 2 (n y 2)) {i, j} a
      (hxy.trans (le_max_right _ _)) ha (hc.le.trans (le_max_left _ _))
      fun c hct _ ↦ (card_le_card hct).trans hc.le
    exact ⟨z, hz, h1.trans (le_max_left _ _), h2.trans (le_max_right _ _)⟩
  refine ⟨m, fun x y i j hij ↦ ?_⟩
  have hs : ({i} : Finset C) ⊆ {i, j} := by simp
  have fin {z : Set C} (hz : ∀ i' ∈ ({i, j} : Finset C), i' ∈ z ↔ i' ∈ ({i} : Finset C)) :
      i ∈ z ∧ j ∉ z :=
    ⟨(hz i (by simp)).mpr (by simp), fun hj ↦
      hij (mem_singleton.mp ((hz j (by simp)).mp hj)).symm⟩
  rcases le_total (n x 2) (n y 2) with hxy | hxy
  · obtain ⟨z, hz, h1, h2⟩ := key x y i j hij _ hs hxy
    exact ⟨z, (fin hz).1, (fin hz).2, h1, h2⟩
  · obtain ⟨z, hz, h1, h2⟩ := key y x i j hij _ hs hxy
    exact ⟨z, (fin hz).1, (fin hz).2, h2, h1⟩

/-- For functions depending on a function `g : C → ℕ` there is a bound `m x` such that, for all but
finitely many `i`, the value `g i = m x` can be prescribed while `F x g ≤ m x` and `F y g` is
bounded in terms of `y` and `m x`. -/
theorem Controlled.functions (h : Controlled (A ⊕ C × ℕ)) (F : A → (C → ℕ) → ℕ) :
    ∃ (m : A → ℕ) (b : ℕ → A → ℕ), Monotone b ∧ ∀ x, ∃ s : Set C, s.Finite ∧
      ∀ i ∉ s, ∀ y, ∃ g : C → ℕ, g i = m x ∧ F x g ≤ m x ∧ F y g ≤ b (m x) y := by
  classical
  let G (z : Set (C × ℕ)) (i : C) : ℕ := sInf {j | (i, j) ∈ z}
  obtain ⟨E, n, hE, hn⟩ := h.two fun x z ↦ F x (G z)
  refine ⟨fun x ↦ n x 0, fun k y ↦ (range (k + 1)).sup fun j ↦ n y (j + 1),
    fun k k' hk y ↦ sup_mono (range_subset_range.mpr (by omega)), fun x ↦
      ⟨Prod.fst '' E x 0, (hE x 0).image _, fun i hi y ↦ ?_⟩⟩
  let e : ℕ ↪ C × ℕ := ⟨fun j ↦ (i, j), fun _ _ h ↦ (Prod.mk.inj h).2⟩
  obtain ⟨z, hz, h1, h2⟩ := hn x y 0 (n x 0 + 1) ((range (n x 0 + 1)).map e) {e (n x 0)}
    (Nat.le_succ _) (by simp) (by simp) fun c hct hcE ↦ by
      rw [Nat.le_zero, card_eq_zero, eq_empty_iff_forall_notMem]
      intro p hp
      obtain ⟨j, _, rfl⟩ := mem_map.mp (hct hp)
      exact hi ⟨_, hcE _ hp, rfl⟩
  refine ⟨G z, ?_, h1, h2.trans (le_sup (f := fun j ↦ n y (j + 1)) (by simp))⟩
  have hj (j : ℕ) (hj : j ≤ n x 0) : (i, j) ∈ z ↔ j = n x 0 := by
    have := hz (e j) (mem_map_of_mem _ (by simpa using Nat.lt_succ_of_le hj))
    rw [mem_singleton, e.injective.eq_iff] at this
    exact this
  have h0 : n x 0 ∈ {j | (i, j) ∈ z} := (hj _ le_rfl).mpr rfl
  change sInf {j | (i, j) ∈ z} = n x 0
  refine le_antisymm (Nat.sInf_le h0) (le_csInf ⟨_, h0⟩ fun j hjz ↦ ?_)
  by_contra hlt
  have := (hj j (by omega)).mp hjz
  omega

end TopologyByExample.OpenProblems.Resolved.FiniteControl
