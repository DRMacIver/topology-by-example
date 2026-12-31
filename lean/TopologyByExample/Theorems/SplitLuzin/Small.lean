/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Words
public import TopologyByExample.Theorems.LuzinSets

/-!
# Avoiding meagre sets with finite integer combinations

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

open LuzinPair

variable {x : OmegaOne → ℝ}

private theorem avoid (hx : TailGeneric x) {n : ℕ} {c : Fin (n + 1) → ℤ}
    (hc : ∀ i, c i ≠ 0) {M : Set ℝ} (hm : IsMeagre M) :
    ∃ a : OmegaOne, ∀ t : Fin (n + 1) → OmegaOne, Injective t →
      (∑ i, c i • x (t i)) ∈ M → ∃ i, t i < a := by
  have h : (linear c) ⁻¹' Mᶜ ∈ residual (Fin (n + 1) → ℝ) :=
    tendsto_residual_of_isOpenMap (linear c).continuous_of_finiteDimensional
      (linear_open (hc 0)) hm
  obtain ⟨a, ha⟩ := BooleanLuzin.generic_injective hx h
  refine ⟨a, fun t ht hs ↦ ?_⟩
  by_contra! hn
  exact ha t ht hn (by rw [linear_apply]; exact hs)

/-- For every fixed nonzero coefficient list, the finite sums that
hit a given meagre set form a countable set. -/
theorem words_countable (hx : TailGeneric x) {n : ℕ} {c : Fin n → ℤ}
    (hc : ∀ i, c i ≠ 0) {M : Set ℝ} (hm : IsMeagre M) :
    (words x c ∩ M).Countable := by
  induction n generalizing M with
  | zero =>
    refine (countable_singleton (0 : ℝ)).mono ?_
    rintro _ ⟨⟨t, -, rfl⟩, -⟩
    simp
  | succ n ih =>
    obtain ⟨a, ha⟩ := avoid hx hc hm
    let add (i : Fin (n + 1)) (j : OmegaOne) := Homeomorph.addLeft (c i • x j)
    let S (i : Fin (n + 1)) (j : OmegaOne) :=
      add i j '' (words x (c ∘ i.succAbove) ∩ (add i j) ⁻¹' M)
    have h (i : Fin (n + 1)) (j : OmegaOne) : (S i j).Countable := by
      have ht : IsMeagre ((add i j) ⁻¹' M) :=
        tendsto_residual_of_isOpenMap (add i j).continuous (add i j).isOpenMap hm
      exact (ih (c := c ∘ i.succAbove) (fun k ↦ hc _) ht).image _
    refine (countable_iUnion fun i ↦ (OmegaOne.countable_Iio a).biUnion
      (fun j _ ↦ h i j)).mono ?_
    rintro _ ⟨⟨t, ht, rfl⟩, hmem⟩
    obtain ⟨i, hi⟩ := ha t ht hmem
    rw [Fin.sum_univ_succAbove _ i] at hmem ⊢
    exact mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨t i, hi, _,
      ⟨⟨t ∘ i.succAbove, ht.comp Fin.succAbove_right_injective, rfl⟩, hmem⟩, rfl⟩⟩

/-- A generic sequence generates a Luzin subgroup. -/
theorem luzin (hx : TailGeneric x) : IsLuzinSet (group x : Set ℝ) := by
  constructor
  · intro h
    let c : Fin 1 → ℤ := fun _ ↦ 1
    obtain ⟨a, ha⟩ := avoid hx (c := c) (fun _ ↦ one_ne_zero)
      (LuzinCH.isMeagre_of_countable h)
    obtain ⟨i, hi⟩ := ha (fun _ ↦ a) (fun (i j : Fin 1) _ ↦ Subsingleton.elim i j)
      (by simpa [c] using generator x a)
    exact lt_irrefl a hi
  intro M hm
  let W (n : ℕ) (c : {c : Fin n → ℤ // ∀ i, c i ≠ 0}) := words x c.val ∩ M
  refine (countable_iUnion fun n ↦ countable_iUnion fun c ↦
    (show (W n c).Countable from words_countable hx c.property hm)).mono ?_
  intro y hy
  obtain ⟨n, c, hc, hw⟩ := represent x hy.1
  exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨⟨c, hc⟩, hw, hy.2⟩⟩

end TopologyByExample.SplitLuzin
