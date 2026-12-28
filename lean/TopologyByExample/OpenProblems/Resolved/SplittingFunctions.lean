/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Two-valued functions splitting countable sets of countable ordinals

Under the continuum hypothesis there are two-valued functions `f h` on `ω₁`, for `h < ω₁`, such
that for every infinite countable set `b` of countable ordinals there is a countable ordinal `z`
with the following property: for every finite set `G` of ordinals `h ≥ z` and each of the two
values, infinitely many elements of `b` are sent to this value by all functions `f h` with `h`
in `G`. The functions are chosen by recursion, each splitting the countably many sets which come
from the earlier functions and the earlier members of a list of all infinite countable sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.SplittingFunctions

/-- Countably many infinite sets have an injective system of representatives. -/
public theorem exists_representatives {α : Type*} (S : ℕ → Set α) (hS : ∀ n, (S n).Infinite) :
    ∃ φ : ℕ → α, Injective φ ∧ ∀ n, φ n ∈ S n := by
  classical
  choose next hnext hnot using fun (n : ℕ) (s : Finset α) ↦ (hS n).exists_notMem_finset s
  let F : ℕ → Finset α := fun n ↦ Nat.rec ∅ (fun n s ↦ insert (next n s) s) n
  have hF (n : ℕ) : F (n + 1) = insert (next n (F n)) (F n) := rfl
  have hm : Monotone F := monotone_nat_of_le_succ fun n ↦ hF n ▸ Finset.subset_insert _ _
  have hlt {m n : ℕ} (hmn : m < n) : next m (F m) ≠ next n (F n) := fun h ↦
    hnot n (F n) (h ▸ hm (Nat.succ_le_of_lt hmn) (hF m ▸ Finset.mem_insert_self _ _))
  refine ⟨fun n ↦ next n (F n), fun m n h ↦ ?_, fun n ↦ hnext n _⟩
  by_contra hne
  rcases lt_or_gt_of_ne hne with h' | h'
  · exact hlt h' h
  · exact hlt h' h.symm

/-- For countably many infinite sets there is a two-valued function taking both values infinitely
often on each of them. -/
private theorem exists_splitting {α ι : Type*} [Countable ι] (P : ι → Set α) :
    ∃ g : α → Bool, ∀ i, (P i).Infinite → ∀ j, {a ∈ P i | g a = j}.Infinite := by
  classical
  cases isEmpty_or_nonempty {i // (P i).Infinite} with
  | inl he => exact ⟨fun _ ↦ false, fun i hi ↦ (he.false ⟨i, hi⟩).elim⟩
  | inr hne =>
    obtain ⟨e, he⟩ := exists_surjective_nat ({i // (P i).Infinite} × ℕ × Bool)
    obtain ⟨φ, hφ, hφS⟩ := exists_representatives (fun n ↦ P (e n).1) fun n ↦ (e n).1.property
    let ψ := φ ∘ surjInv he
    have hψ : Injective ψ := hφ.comp (injective_surjInv he)
    have hψP (t : {i // (P i).Infinite} × ℕ × Bool) : ψ t ∈ P t.1 := by
      have := hφS (surjInv he t)
      rwa [surjInv_eq he t] at this
    refine ⟨fun a ↦ decide (∃ i m, ψ (i, m, true) = a), fun i hi j ↦ ?_⟩
    refine (infinite_range_of_injective (f := fun m : ℕ ↦ ψ (⟨i, hi⟩, m, j)) fun m n h ↦ ?_).mono ?_
    · exact congrArg (fun t ↦ t.2.1) (hψ h)
    · rintro _ ⟨m, rfl⟩
      refine ⟨hψP (⟨i, hi⟩, m, j), ?_⟩
      cases j with
      | true => exact decide_eq_true ⟨_, _, rfl⟩
      | false =>
        refine decide_eq_false ?_
        rintro ⟨i', m', h⟩
        exact Bool.noConfusion (congrArg (fun t ↦ t.2.2) (hψ h))

/-- The elements of the `x`-th countable set on which finitely many functions have the value
`j`. -/
private def trace (g : OmegaOne → ℕ → OmegaOne) (f : OmegaOne → OmegaOne → Bool) (x : OmegaOne)
    (j : Bool) (G : Finset OmegaOne) : Set OmegaOne :=
  {a ∈ range (g x) | ∀ k ∈ G, f k a = j}

private theorem exists_family (g : OmegaOne → ℕ → OmegaOne) : ∃ f : OmegaOne → OmegaOne → Bool,
    ∀ h, ∀ x < h, ∀ j, ∀ G : Finset OmegaOne, (∀ k ∈ G, k < h) → (trace g f x j G).Infinite →
      ∀ i, {a ∈ trace g f x j G | f h a = i}.Infinite := by
  classical
  have hc (h : OmegaOne) : Countable (Iio h) := (OmegaOne.countable_Iio h).to_subtype
  let P (h : OmegaOne) (r : ∀ k, k < h → OmegaOne → Bool)
      (t : Iio h × Bool × Finset (Iio h)) : Set OmegaOne :=
    {a ∈ range (g t.1) | ∀ k ∈ t.2.2, r k k.property a = t.2.1}
  let step (h : OmegaOne) (r : ∀ k, k < h → OmegaOne → Bool) : OmegaOne → Bool :=
    (exists_splitting (P h r)).choose
  let f : OmegaOne → OmegaOne → Bool := wellFounded_lt.fix step
  have hf (h : OmegaOne) : f h = step h fun k _ ↦ f k := wellFounded_lt.fix_eq step h
  refine ⟨f, fun h x hx j G hG hinf i ↦ ?_⟩
  have hP : P h (fun k _ ↦ f k) (⟨x, hx⟩, j, G.subtype (· ∈ Iio h)) = trace g f x j G := by
    ext a
    refine and_congr_right fun _ ↦ ⟨fun H k hk ↦ ?_, fun H k hk ↦ ?_⟩
    · exact H ⟨k, hG k hk⟩ (Finset.mem_subtype.mpr hk)
    · exact H k (Finset.mem_subtype.mp hk)
  have := (exists_splitting (P h fun k _ ↦ f k)).choose_spec _ (hP ▸ hinf) i
  rw [hP] at this
  rw [hf h]
  exact this

/-- Under the continuum hypothesis there are two-valued functions on `ω₁` such that every finite
set of sufficiently late functions has each constant value infinitely often on a given infinite
countable set. -/
public theorem exists_functions (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ f : OmegaOne → OmegaOne → Bool, ∀ b : Set OmegaOne, b.Infinite → b.Countable →
      ∃ z, b ⊆ Iio z ∧ ∀ G : Finset OmegaOne, (∀ h ∈ G, z ≤ h) → ∀ i,
        {a ∈ b | ∀ h ∈ G, f h a = i}.Infinite := by
  classical
  have hmk : Cardinal.mk OmegaOne = Cardinal.continuum := by
    rw [hCH]
    exact (Cardinal.mk_toType _).trans (Ordinal.card_omega 1)
  obtain ⟨g, hg⟩ : ∃ g : OmegaOne → ℕ → OmegaOne, Surjective g := by
    obtain ⟨e⟩ : Nonempty (OmegaOne ≃ (ℕ → OmegaOne)) := Cardinal.eq.mp (by
      rw [← Cardinal.power_def, hmk, Cardinal.mk_nat, Cardinal.continuum_power_aleph0])
    exact ⟨e, e.surjective⟩
  obtain ⟨f, hf⟩ := exists_family g
  refine ⟨f, fun b hb hbc ↦ ?_⟩
  obtain ⟨u, rfl⟩ := hbc.exists_eq_range hb.nonempty
  obtain ⟨x, rfl⟩ := hg u
  obtain ⟨y, hy⟩ := OmegaOne.bddAbove_of_countable (countable_range (g x))
  obtain ⟨z, hz⟩ := exists_gt (max x y)
  refine ⟨z, fun a ha ↦ (hy ha).trans_lt ((le_max_right _ _).trans_lt hz), fun G ↦ ?_⟩
  induction G using Finset.induction_on_max with
  | empty => exact fun _ i ↦ hb.mono fun a ha ↦ ⟨ha, by simp⟩
  | insert h G hG ih =>
    intro hz' i
    have h1 := ih (fun k hk ↦ hz' k (Finset.mem_insert_of_mem hk)) i
    have hxh : x < h := ((le_max_left _ _).trans_lt hz).trans_le
      (hz' h (Finset.mem_insert_self _ _))
    refine Infinite.mono ?_ (hf h x hxh i G hG h1 i)
    rintro a ⟨⟨ha, hG'⟩, hh⟩
    refine ⟨ha, fun k hk ↦ ?_⟩
    obtain rfl | hk := Finset.mem_insert.mp hk
    · exact hh
    · exact hG' k hk

end TopologyByExample.OpenProblems.Resolved.SplittingFunctions
