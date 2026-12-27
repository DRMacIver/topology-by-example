/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsExtremes
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Cofinality.Basic

/-!
# The fixed-point property for unrestricted prefixes

The iterates of a continuous map starting at the empty word are increasing.
When the cofinality is uncountable their union belongs to the space of
unrestricted prefixes and is fixed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] [WellFoundedLT L]

private theorem chain_union (hL : ℵ₀ < Order.cof L)
    (p : ℕ → Point (univ : Set (L → Bool))) (hm : ∀ m n, m ≤ n → p n ⤳ p m) :
    ∃ x ∈ closure (range p), ∀ n, x ⤳ p n := by
  classical
  let T := {a : L | ∀ n, (p n).ht ≤ a}
  have hn : ¬IsCofinal (range fun n ↦ (p n).ht) := fun h ↦
    hL.not_ge ((Order.cof_le h).trans (le_aleph0_iff_set_countable.mpr
      (countable_range _)))
  obtain ⟨b, hb⟩ := not_isCofinal_iff.mp hn
  have ht : T.Nonempty := ⟨b, fun n ↦ (hb _ (mem_range_self n)).le⟩
  let a := wellFounded_lt.min T ht
  have ha : a ∈ T := wellFounded_lt.min_mem T ht
  let u (i : L) := if h : ∃ n, i < (p n).ht then (p h.choose).bit i else false
  let x := truncate a (⟨u, trivial⟩ : (univ : Set (L → Bool)))
  have hs (n : ℕ) : x ⤳ p n := by
    refine specializes_iff.mpr ⟨ha n, fun i hi ↦ ?_⟩
    have h : ∃ m, i < (p m).ht := ⟨n, hi⟩
    have e₁ := (specializes_iff.mp (hm h.choose (max h.choose n) (le_max_left _ _))).2 i
      h.choose_spec
    have e₂ := (specializes_iff.mp (hm n (max h.choose n) (le_max_right _ _))).2 i hi
    exact (ite_eq_left (hi.trans_le (ha n))).trans
      ((show u i = (p h.choose).bit i from dite_eq_left h).trans (e₁.symm.trans e₂))
  refine ⟨x, mem_closure_iff.mpr fun U hu hx ↦ ?_, hs⟩
  obtain ⟨F, hF, hf⟩ := window_mem (hu.mem_nhds hx)
  have he : ∃ n, Below (p n) F := by
    by_cases h : F.Nonempty
    · have hd : ¬ F.max' h ∈ T :=
        fun H ↦ wellFounded_lt.not_lt_min T H (hF _ (F.max'_mem h))
      obtain ⟨n, hn⟩ := not_forall.mp hd
      exact ⟨n, fun i hi ↦ (F.le_max' i hi).trans_lt (lt_of_not_ge hn)⟩
    exact ⟨0, fun i hi ↦ (h ⟨i, hi⟩).elim⟩
  obtain ⟨n, h⟩ := he
  exact ⟨p n, hf fun i hi ↦ ⟨h i hi, ((specializes_iff.mp (hs n)).2 i (h i hi)).symm⟩,
    mem_range_self _⟩

/-- The union of the iterates of the least prefix gives a fixed point. -/
theorem fixed_full [Nonempty L] (hL : ℵ₀ < Order.cof L) :
    FixedPointProperty (Point (univ : Set (L → Bool))) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨q, hq⟩ := (focal (dense_univ : Dense (univ : Set (L → Bool)))).out
  let p (n : ℕ) := (f^[n]) q
  have hs (n : ℕ) : f (p n) = p (n+1) := (iterate_succ_apply' f n q).symm
  have step (n : ℕ) : p (n+1) ⤳ p n := by
    induction n with
    | zero => exact hq _
    | succ n ih =>
      have he := ih.map hf
      rwa [hs, hs] at he
  have hm (m n : ℕ) (h : m ≤ n) : p n ⤳ p m := by
    induction n, h using Nat.le_induction with
    | base => exact specializes_refl _
    | succ n _ ih => exact (step n).trans ih
  obtain ⟨x, hx, h⟩ := chain_union hL p hm
  have h₁ : f x ⤳ x := by
    apply specializes_iff_mem_closure.mpr
    refine closure_minimal (s := range p) ?_ isClosed_closure hx
    rintro _ ⟨n, rfl⟩
    have he := (h n).map hf
    rw [hs] at he
    exact specializes_iff_mem_closure.mp (he.trans (step n))
  have h₂ : x ⤳ f x := by
    apply specializes_iff_mem_closure.mpr
    refine closure_minimal (s := f '' range p) ?_ isClosed_closure
      (image_closure_subset_closure_image hf (mem_image_of_mem _ hx))
    rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
    rw [hs]
    exact specializes_iff_mem_closure.mp (h _)
  exact ⟨x, (inseparable_iff_specializes_and.mpr ⟨h₁, h₂⟩).eq⟩

end TopologyByExample.InitialRows
