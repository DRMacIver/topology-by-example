/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionBasic

/-!
# Values on two directions

A continuous map to a second countable Hausdorff space separates
two fixed directions over only countably many centres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Pruefer Cardinal

variable {A : Set ℝ}

/-- The two directions agree at all but countably many centres. -/
theorem exceptional {Y : Type*} [TopologicalSpace Y] [SecondCountableTopology Y]
    [T2Space Y] {f : Domain A → Y} (hf : Continuous f) {s : ℝ} (hs : 0 < s) :
    {a : A | f (edge a 0) ≠ f (edge a s)}.Countable := by
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis Y
  let D := {p ∈ B ×ˢ B | Disjoint p.1 p.2}
  let E (p : Set Y × Set Y) := {a : A | f (edge a 0) ∈ p.1 ∧ f (edge a s) ∈ p.2}
  have he (p) (hp : p ∈ D) : (E p).Countable :=
    countable_crossings ((hb.isOpen hp.1.1).preimage hf)
      ((hb.isOpen hp.1.2).preimage hf) (Disjoint.preimage f hp.2) hs
  refine (((hc.prod hc).mono (show D ⊆ _ from sep_subset _ _)).biUnion he).mono ?_
  intro a ha
  obtain ⟨U, V, ho, hv, hU, hV, hd⟩ := t2_separation
    (show f (edge a 0) ≠ f (edge a s) from ha)
  obtain ⟨W, hw, hx, hs₁⟩ := hb.exists_subset_of_mem_open hU ho
  obtain ⟨Z, hz, hy, hs₂⟩ := hb.exists_subset_of_mem_open hV hv
  have hm : (W, Z) ∈ D := ⟨⟨hw, hz⟩, hd.mono hs₁ hs₂⟩
  exact mem_biUnion hm ⟨hx, hy⟩

theorem tests_of_continuum (h : #A = 𝔠) : FiniteTests (Domain A) := by
  obtain ⟨e⟩ : Nonempty (Domain A ↪ A) := ((cardinality A).trans h.symm).le
  let F (x : Domain A) : Set (Domain A) := {x, edge (e x) 0, edge (e x) 1}
  refine ⟨F, fun x ↦ by unfold F; exact ((finite_singleton _).insert _).insert _,
    fun x ↦ mem_insert _ _, fun f ↦ ?_⟩
  refine ((exceptional f.toContinuousMap.continuous zero_lt_one).preimage e.injective).mono ?_
  intro x hx he
  exact edge_ne A (e x) (hx (by simp [F]) (by simp [F]) he)

end TopologyByExample.PrueferFunction
