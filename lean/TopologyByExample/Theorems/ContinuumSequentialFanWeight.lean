/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Operators.CoreProductTransfers

/-!
# The continuum sequential fan has weight greater than the continuum

The continuum sequential fan has one spine for each `f : ℕ → ℕ`. Given at most continuum many
open sets containing the vertex, enumerate them by the spines; the open set that, on the spine of
`f`, omits the first point that the `f`-th listed set contains beyond its finitely many gaps, is a
neighbourhood of the vertex containing none of the listed sets. So no base has at most continuum
many members.

This diagonal argument is standard; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.CoreProductTransfers

open TopologyByExample TopologyByExample.CoreProductTransfers
open TopologyByExample.CoreProductTransfers.ContinuumSequentialFan

/-- The continuum sequential fan does not have a base of at most continuum many open sets. -/
theorem continuumSequentialFan_not_weightAtMostContinuum :
    ¬ WeightAtMostContinuum ContinuumSequentialFan := by
  rintro ⟨⟨B, hB, hcard⟩⟩
  let Bv : Set (Set ContinuumSequentialFan) := {b | b ∈ B ∧ vertex ∈ b}
  have hBv : #Bv ≤ #(ℕ → ℕ) := by
    have h1 : #Bv ≤ #B := mk_le_mk_of_subset fun b hb ↦ hb.1
    have h2 : #(ℕ → ℕ) = 𝔠 := by
      rw [← power_def, mk_nat, aleph0_power_aleph0]
    exact h1.trans (hcard.trans h2.ge)
  obtain ⟨b₀, hb₀B, hvb₀, -⟩ := hB.mem_nhds_iff.1 (Filter.univ_mem (f := nhds vertex))
  have : Nonempty Bv := ⟨⟨b₀, hb₀B, hvb₀⟩⟩
  obtain ⟨i⟩ := hBv
  let e : (ℕ → ℕ) → Bv := Function.invFun i
  have he : Function.Surjective e := Function.invFun_surjective i.injective
  -- the gaps of the listed sets along their own spines
  let S : (ℕ → ℕ) → Set ℕ := fun f ↦ {n | pt f n ∉ (e f : Set ContinuumSequentialFan)}
  have hS : ∀ f, (S f).Finite := fun f ↦
    isOpen_iff.1 (hB.isOpen (e f).property.1) (e f).property.2 f
  let N : (ℕ → ℕ) → ℕ := fun f ↦ sSup (S f) + 1
  have hN : ∀ f, pt f (N f) ∈ (e f : Set ContinuumSequentialFan) := by
    intro f
    by_contra h
    have : sSup (S f) + 1 ≤ sSup (S f) := le_csSup (hS f).bddAbove h
    omega
  let U : Set ContinuumSequentialFan := {x | ∀ f n, x = pt f n → N f < n}
  have hvU : vertex ∈ U := fun f n h ↦ (vertex_ne_pt f n h).elim
  have hU : IsOpen U := by
    refine isOpen_iff.2 fun _ g ↦ (Set.finite_Iic (N g)).subset ?_
    intro n hn
    simp only [U, mem_ofPred_eq, not_forall, not_lt] at hn
    obtain ⟨f, m, hfm, hle⟩ := hn
    obtain ⟨rfl, rfl⟩ := pt_inj.1 hfm
    exact hle
  obtain ⟨b, hbB, hvb, hbU⟩ := hB.mem_nhds_iff.1 (hU.mem_nhds hvU)
  obtain ⟨f, hf⟩ := he ⟨b, hbB, hvb⟩
  have hmem : pt f (N f) ∈ b := by
    have := hN f
    rw [hf] at this
    exact this
  exact lt_irrefl _ (hbU hmem f (N f) rfl)

end TopologyByExample.CoreProductTransfers
