/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsAxesSelect
public import TopologyByExample.Theorems.FrechetAlpha
import all TopologyByExample.Theorems.AlphaProductsStrongLimits

/-!
# All finite powers of the axes are strongly Fréchet–Urysohn

For each point of the selected sequence at most one axis is in use.
Two different axes therefore cannot both be eventually nonzero.
In a finite power this gives a bound on all the heights needed to
obtain convergence along a single block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Axes

open Crossed

variable {I : Type} {P : Supports I} {m : ℕ}

private def pad (x : Fin m → Point P) (k : ℕ) : Point P :=
  if h : k < m then x ⟨k, h⟩ else root P

private theorem pad_apply (x : Fin m → Point P) (i : Fin m) : pad x i.val = x i := by
  simp only [pad, dite_eq_left i.isLt]

private theorem continuous_pad : Continuous (pad (P := P) (m := m)) := by
  refine continuous_pi fun k ↦ ?_
  by_cases h : k < m
  · simpa only [pad, dite_eq_left h] using
      (continuous_apply (⟨k, h⟩ : Fin m) : Continuous fun x : Fin m → Point P ↦ x ⟨k, h⟩)
  simp only [pad, dite_eq_right h]
  exact continuous_const

private theorem bound (u : ℕ → Point P) :
    ∃ a, ∀ b, (∀ᶠ n in atTop, (u n).val b ≠ origin) → b ≤ a := by
  by_cases h : ∃ a, ∀ᶠ n in atTop, (u n).val a ≠ origin
  · obtain ⟨a, ha⟩ := h
    refine ⟨a, fun b hb ↦ ?_⟩
    obtain ⟨n, hn⟩ := (hb.and ha).exists
    exact ((u n).property b a hn.1 hn.2).le
  exact ⟨0, fun b hb ↦ (h ⟨b, hb⟩).elim⟩

private theorem high_block {x : Fin m → Point P} {u : ℕ → Fin m → Point P}
    (h : Settles (pad x) (pad ∘ u)) :
    ∃ a, Tendsto (fun t ↦ u (Nat.pair a t)) atTop (𝓝 x) := by
  choose f hf using fun i ↦ bound fun n ↦ u n i
  obtain ⟨a, ha⟩ := (finite_range f).bddAbove
  refine ⟨a, tendsto_pi_nhds.mpr fun i ↦
    tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun b ↦ ?_)⟩
  have hm := h i.val b
  simp only [comp_apply, pad_apply] at hm
  rcases hm with ht | ⟨hn, ht⟩
  · exact ht.comp (Strong.tends a)
  exact ht a ((hf i b hn).trans (ha (mem_range_self i)))

/-- All finite powers have strong Fréchet–Urysohn selection. -/
theorem finite_power (H : Complete P) (m : ℕ) : StronglyFrechetUrysohn (Fin m → Point P) := by
  intro S x hd hx
  have ne (n) : (S n).Nonempty := by
    by_contra hn
    have h := hx n
    rw [Set.not_nonempty_iff_eq_empty.mp hn, closure_empty] at h
    exact h
  choose u hu using fun n ↦ (to_countable (S n)).exists_eq_range (ne n)
  let s (a : ℕ × ℕ) := u a.1 a.2
  have hc (n) : pad x ∈ closure (range fun k ↦ pad (s (n, k))) := by
    have h := mem_closure_image continuous_pad.continuousAt (hx n)
    rwa [hu n, ← range_comp] at h
  obtain ⟨v, hv, hs⟩ := select H (s := pad ∘ s) hc
  obtain ⟨a, ha⟩ := high_block (u := s ∘ v) hs
  refine StronglyFrechetUrysohn.reindex hd
    (hv.tendsto_atTop.comp (Strong.tends a)) ha fun t ↦ ?_
  change s (v (Nat.pair a t)) ∈ S (v (Nat.pair a t)).1
  rw [hu]
  exact mem_range_self _

/-- In particular the axes themselves are strongly Fréchet–Urysohn. -/
theorem strong (H : Complete P) : StronglyFrechetUrysohn (Point P) :=
  (StronglyFrechetUrysohn.invariant (Homeomorph.piUnique
    fun _ : Fin 1 ↦ Point P)).mp (finite_power H 1)

/-- The binary square has the same strong selection property. -/
theorem square (H : Complete P) : StronglyFrechetUrysohn (Point P × Point P) :=
  (StronglyFrechetUrysohn.invariant Homeomorph.finTwoArrow).mp (finite_power H 2)

end TopologyByExample.Alpha.Axes
