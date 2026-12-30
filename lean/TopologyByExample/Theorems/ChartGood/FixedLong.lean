/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartGood.Stability

/-!
# Common fixed points on long orders

A countable collection of continuous self-maps which tend to the
upper end has an unbounded set of common fixed points. The proof
allows a further separable parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open TopologicalSpace

variable {L : Type*} [ConditionallyCompleteLinearOrder L] [TopologicalSpace L]
  [OrderTopology L] [Nonempty L] (bound : ∀ S : Set L, S.Countable → BddAbove S)

include bound

/-- Arbitrarily high common fixed points for countably many
continuous self-maps tending to infinity. -/
theorem common_fixed {ι : Type*} [Countable ι] (f : ι → L → L)
    (hf : ∀ i, Continuous (f i)) (ht : ∀ i, Tendsto (f i) atTop atTop) (b : L) :
    ∃ x ≥ b, ∀ i, f i x = x := by
  have step (x : L) : ∃ y ≥ x, (∀ i, f i x ≤ y) ∧ (∀ i, ∀ z ≥ y, x ≤ f i z) := by
    choose m hm using fun i ↦ eventually_atTop.1 ((ht i).eventually (eventually_ge_atTop x))
    obtain ⟨y, hy⟩ := bound _ (((countable_range m).union
      (countable_range fun i ↦ f i x)).insert x)
    refine ⟨y, hy (.inl rfl), fun i ↦ hy (.inr (.inr (mem_range_self i))), ?_⟩
    exact fun i z hz ↦ hm i z ((hy (.inr (.inl (mem_range_self i)))).trans hz)
  choose g hg hu hl using step
  let u : ℕ → L := Nat.rec b fun _ ↦ g
  have hm : Monotone u := monotone_nat_of_le_succ fun n ↦ hg (u n)
  have hs := isLUB_ciSup (bound _ (countable_range u))
  have htu := tendsto_atTop_ciSup hm (bound _ (countable_range u))
  refine ⟨_, hs.1 (mem_range_self 0), fun i ↦ ?_⟩
  have htf := ((hf i).tendsto _).comp htu
  apply le_antisymm
  · exact le_of_tendsto htf (Eventually.of_forall fun n ↦
      (hu (u n) i).trans (hs.1 (mem_range_self (n + 1))))
  exact le_of_tendsto_of_tendsto' htu (htf.comp (tendsto_add_atTop_nat 1))
    fun n ↦ hl (u n) i (u (n + 1)) le_rfl

/-- Countably many separable families of continuous self-maps of a
long order also have common fixed points arbitrarily high. -/
theorem family_fixed {ι Y : Type*} [Countable ι] [TopologicalSpace Y] [SeparableSpace Y]
    (f : ι → L × Y → L) (hf : ∀ i, Continuous (f i))
    (ht : ∀ i t, Tendsto (fun x ↦ f i (x, t)) atTop atTop) (b : L) :
    ∃ x ≥ b, ∀ i t, f i (x, t) = x := by
  obtain ⟨A, hc, hd⟩ := exists_countable_dense Y
  have := hc.to_subtype
  obtain ⟨x, hx, he⟩ := common_fixed bound (fun z : ι × A ↦ fun x ↦ f z.1 (x, z.2.val))
    (fun z ↦ (hf _).comp (continuous_id.prodMk continuous_const)) (fun z ↦ ht _ _) b
  refine ⟨x, hx, fun i t ↦ ?_⟩
  have hc : IsClosed {t | f i (x, t) = x} :=
    isClosed_eq ((hf _).comp (continuous_const.prodMk continuous_id)) continuous_const
  exact closure_minimal (fun t h ↦ he (i, ⟨t, h⟩)) hc (hd t)

end TopologyByExample.ChartGood
