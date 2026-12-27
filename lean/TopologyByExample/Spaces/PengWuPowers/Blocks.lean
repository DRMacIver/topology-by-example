/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Offsets
public import TopologyByExample.Spaces.PengWuPowers.Spacing

/-!
# An uncountable sequence of separated blocks

Select n + 1 columns above each new row. The first row in each block detects the tuple
from every later block, as well as its own.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open PengWu (count)

private theorem cofinal_arrays (n : ℕ) :
    ∃ A : Set Ω, (∀ γ, ∃ a ∈ A, γ < a) ∧ ∀ γ, ∃ b : Fin (n + 1) → Ω,
      (∀ j, γ < b j) ∧ ∀ a ∈ A, a ≤ γ → ∃ j, 1 ≤ column n (b j) a := by
  obtain ⟨X, hX, p, hp, hq⟩ := common_step n
  obtain ⟨A, hAX, hA, ht⟩ := consecutive _ _ PengWu.weight_coherent PengWu.traceBelowAxioms
    X hX (n * p)
  refine ⟨A, hA, fun γ ↦ ?_⟩
  obtain ⟨c, hc, hg, he⟩ := ht γ
  let f (i : Fin (n + 1)) : Fin (n * p + 1) :=
    ⟨i.val * p, Nat.lt_succ_of_le (Nat.mul_le_mul_right p (Nat.le_of_lt_succ i.isLt))⟩
  refine ⟨c ∘ f, fun i ↦ hg _, fun a ha h ↦ large_entry (fun i ↦ h.trans_lt (hg _))
    (hp a (hAX ha)) (fun i j ↦ hq _ (hc _) _ (hc _)) ?_⟩
  intro i
  have h0 : f 0 = 0 := Fin.ext (Nat.zero_mul _)
  rw [Function.comp_apply, Function.comp_apply, h0]
  exact he a ha (fun j ↦ h.trans_lt (hg _)) (f i)

private theorem jump (g : Ω → Ω) :
    ∃ f : Ω → Ω, (∀ ξ, ξ ≤ f ξ) ∧ ∀ ξ η, ξ < η → g (f ξ) ≤ f η := by
  let f : Ω → Ω := wellFounded_lt.fix fun ξ rec ↦
    max ξ (sSup {x | ∃ η, ∃ h : η < ξ, x = g (rec η h)})
  have he (ξ) : f ξ = max ξ (sSup {x | ∃ η, ∃ _ : η < ξ, x = g (f η)}) :=
    WellFounded.fix_eq _ _ _
  refine ⟨f, fun ξ ↦ (le_max_left _ _).trans_eq (he ξ).symm, fun ξ η h ↦ ?_⟩
  rw [he η]
  refine (le_csSup ?_ (show g (f ξ) ∈ {x | ∃ ζ, ∃ _ : ζ < η, x = g (f ζ)}
    from ⟨ξ, h, rfl⟩)).trans (le_max_right _ _)
  refine OmegaOne.bddAbove_of_countable (((OmegaOne.countable_Iio η).image (g ∘ f)).mono ?_)
  rintro _ ⟨ζ, hζ, rfl⟩
  exact ⟨ζ, hζ, rfl⟩

/-- Disjoint ordered blocks. The high entries concern the initial row of every
preceding block, including the current one. -/
structure Blocks (n : ℕ) where
  /-- The first row in a block. -/
  row : Ω → Ω
  /-- The following n + 1 columns. -/
  idx : Ω → Fin (n + 1) → Ω
  /-- The rows are cofinal. -/
  high : ∀ ξ, ξ < row ξ
  /-- The row is below its own columns. -/
  lt : ∀ ξ j, row ξ < idx ξ j
  /-- Older columns precede newer rows. -/
  sep : ∀ {ξ η}, ξ < η → ∀ j, idx ξ j < row η
  /-- Some value in each tuple is large at every earlier row. -/
  hit : ∀ {ξ η}, ξ ≤ η → ∃ j, 1 ≤ column n (idx η j) (row ξ)

theorem blocks_exist (n : ℕ) : Nonempty (Blocks n) := by
  obtain ⟨A, ha, hb⟩ := cofinal_arrays n
  choose r hr hu using ha
  choose b ht hh using fun ξ ↦ hb (r ξ)
  choose g hg using fun ξ ↦ (finite_range (b ξ)).bddAbove
  obtain ⟨f, hf, he⟩ := jump g
  have sep {ξ η} (h : ξ < η) (j) : b (f ξ) j < r (f η) :=
    ((hg _ (mem_range_self j)).trans (he ξ η h)).trans_lt (hu _)
  refine ⟨⟨r ∘ f, b ∘ f, fun ξ ↦ (hf ξ).trans_lt (hu _), fun ξ ↦ ht _, sep,
    fun {ξ η} h ↦ hh _ _ (hr _) ?_⟩⟩
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  · exact ((ht _ 0).trans (sep h 0)).le

/-- Fix one such sequence for each exponent. -/
def blocks (n : ℕ) : Blocks n := (blocks_exist n).some

end TopologyByExample.PengWuPowers
