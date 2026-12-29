/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Directions
public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Connected

/-!
# Coding countable projections of the large power

A sequence of distinct subsets of the reals can already be
distinguished by their traces on a countable set. Store the test
points and the traces. The code gives a common section for all
projections producing it. Thus continuum many codes suffice for all
countable projections of a product of 2^𝔠 lines.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace
open Cardinal hiding univ


/-- The index set for the real factors of the large product. -/
abbrev Index := ℝ → Bool

theorem large_index : 𝔠 < #Index := by
  rw [Index,mk_arrow,lift_id,lift_id,mk_bool,mk_real]
  exact cantor _

private abbrev Code := (ℕ → ℝ) × (ℕ → ℕ → Bool)

private theorem code_card : #Code ≤ 𝔠 := by
  simp only [Code,mk_prod,mk_arrow,lift_id,mk_real,mk_nat,mk_bool,two_power_aleph0,
    continuum_power_aleph0,continuum_mul_self,le_refl]

private def expand (c : Code) (z : ℕ → ℝ) (i : Index) :=
  z (invFun c.2 (i ∘ c.1))

private theorem section_code {σ : ℕ → Index} (hs : Injective σ) :
    ∃ c : Code, ∀ z, expand c z ∘ σ = z := by
  have h (i j : ℕ) : ∃ x, i ≠ j → σ i x ≠ σ j x := by
    by_cases hij : i = j
    · exact ⟨0,fun h ↦ (h hij).elim⟩
    obtain ⟨x,hx⟩ := Function.ne_iff.mp (hs.ne hij)
    exact ⟨x,fun _ ↦ hx⟩
  choose x hx using h
  let m (n : ℕ) := x n.unpair.1 n.unpair.2
  let v (n : ℕ) := σ n ∘ m
  have hv : Injective v := by
    intro i j he
    by_contra hij
    apply hx i j hij
    simpa only [v,comp_apply,m,Nat.unpair_pair] using congrFun he (Nat.pair i j)
  refine ⟨(m,v),fun z ↦ funext fun n ↦ ?_⟩
  exact congrArg z (leftInverse_invFun hv n)

/-- A dense, connected graph into the large power. -/
theorem large_graph : ∃ f : G →ₗ[ℚ] (Index → ℝ),
    Dense (f.graph : Set (G × (Index → ℝ))) ∧ BiconnectedSpace f.graph := by
  have : Infinite Index := aleph0_le_mk_iff.mp (aleph0_lt_continuum.trans large_index).le
  obtain ⟨D,hd,hb⟩ := enough_sample (X := G × (ℕ → ℝ))
  obtain ⟨f,hf⟩ := many_hits D (@id (ℕ → ℝ)) hb code_card expand
  let A := (f.graph : Set (G × (Index → ℝ)))
  have hh (σ : ℕ → Index) (hs : Injective σ) :
      Hits D id (restrictTo σ '' A) := by
    obtain ⟨c,hc⟩ := section_code hs
    intro b ha
    obtain ⟨x,z,hz,he⟩ := hf c ⟨b,ha⟩
    refine ⟨(x,z),⟨(x,f x),rfl,Prod.ext rfl ?_⟩,hz⟩
    change f x ∘ σ = z
    rw [he,hc]
  have ha : Dense A := dense_of_restrictTo fun σ hs ↦ (hh σ hs).dense hd denseRange_id
  refine ⟨f,ha,graph_biconnected f (connected_of_restrictTo ha fun σ hs ↦ ?_)⟩
  refine (hh σ hs).connected hd denseRange_id ?_ ?_
  · rw [range_id]
    exact isPreconnected_univ
  exact fun x _ ↦ ⟨_,mem_image_of_mem _ (show (x,f x) ∈ A from rfl),rfl⟩

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
