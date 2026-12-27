/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Maximal cliques inside a transitive model

Greedy selection along a well-order of the vertices. The recursion
returns an empty set or a singleton at each stage, so its rule tests
adjacency against all members of all earlier outputs. See also
`exists_max_antichain_in_subset` for a related recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : ZFSet.{u}}

/-- A definable symmetric relation on an old set admits a maximal clique
in the model. The relation need not be irreflexive. -/
theorem exists_max_clique_in (hS : S ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M R) (hsymm : ∀ x ∈ S, ∀ y ∈ S, R x y → R y x) :
    ∃ A ∈ M, A ⊆ S ∧
      (∀ x ∈ A, ∀ y ∈ A, x ≠ y → R x y) ∧
      ∀ x ∈ S, (∀ y ∈ A, R x y) → x ∈ A := by
  obtain ⟨γ, hγ, ho, e, he, hf, hs⟩ := TransitiveModel.choice hS
  let E := pairSep R S S
  have hE : E ∈ M := pairSep_mem hR hS hS
  have hr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      pair (ρ 1) (ρ 0) ∈ ρ 3 ∧ ∀ B ∈ ran (ρ 2), ∀ y ∈ B, pair (ρ 0) y ∈ ρ 4) :=
    (PureDelta0.pair_mem 1 0 3).and
      (PureDelta0.ball_ran 2 (PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 6)))
  obtain ⟨hg, hd⟩ := sep_wfRec_mem_and_def hr hS [e, E] (by simp [he, hE])
  let F (ξ r : ZFSet.{u}) := ZFSet.sep
    (fun x ↦ pair ξ x ∈ e ∧ ∀ B ∈ ran r, ∀ y ∈ B, pair x y ∈ E) S
  let A := sUnion (ran (wfRecGraph F γ))
  have ha : A ∈ M := sUnion_mem (ran_mem (wfRecGraph_mem hg hd hγ))
  have stage {ξ x : ZFSet.{u}} : x ∈ wfRec F ξ ↔
      x ∈ S ∧ pair ξ x ∈ e ∧ ∀ η ∈ ξ, ∀ y ∈ wfRec F η, pair x y ∈ E := by
    rw [wfRec_eq]
    simp only [F, mem_sep]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨fun h η hη ↦ ?_, ?_⟩
    · exact h _ (mem_ran.mpr ⟨η, mem_wfRecGraph.mpr ⟨η, hη, rfl⟩⟩)
    · intro h B hB
      obtain ⟨η, hp⟩ := mem_ran.mp hB
      obtain ⟨η', hη', heq⟩ := mem_wfRecGraph.mp hp
      obtain ⟨rfl, rfl⟩ := pair_inj.mp heq
      exact h _ hη'
  have selected {x : ZFSet.{u}} : x ∈ A ↔ ∃ ξ ∈ γ, x ∈ wfRec F ξ := by
    constructor
    · intro hx
      obtain ⟨B, hB, h⟩ := mem_sUnion.mp hx
      obtain ⟨ξ, hp⟩ := mem_ran.mp hB
      obtain ⟨ξ', hξ', heq⟩ := mem_wfRecGraph.mp hp
      obtain ⟨rfl, rfl⟩ := pair_inj.mp heq
      exact ⟨_, hξ', h⟩
    · rintro ⟨ξ, hξ, hx⟩
      exact mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨ξ, mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩⟩, hx⟩
  have hsub : A ⊆ S := by
    intro x hx
    obtain ⟨ξ, -, h⟩ := selected.mp hx
    exact (stage.mp h).1
  have edge {x y : ZFSet.{u}} (h : pair x y ∈ E) : R x y := by
    obtain ⟨a, -, b, -, heq, hxy⟩ := mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := pair_inj.mp heq
    exact hxy
  refine ⟨A, ha, hsub, ?_, ?_⟩
  · intro x hx y hy hn
    obtain ⟨ξ, hξ, hxξ⟩ := selected.mp hx
    obtain ⟨η, hη, hyη⟩ := selected.mp hy
    obtain ⟨-, he₁, hr₁⟩ := stage.mp hxξ
    obtain ⟨-, he₂, hr₂⟩ := stage.mp hyη
    rcases (ho.mem hξ).mem_trichotomous (ho.mem hη) with h | rfl | h
    · exact hsymm y (hsub hy) x (hsub hx) (edge (hr₂ ξ h x hxξ))
    · exact (hn ((hf.2 ξ hξ).unique he₁ he₂)).elim
    · exact edge (hr₁ η h y hyη)
  · intro x hx h
    obtain ⟨ξ, hξ, heξ⟩ := hs x hx
    refine selected.mpr ⟨ξ, hξ, stage.mpr ⟨hx, heξ, fun η hη y hy ↦ ?_⟩⟩
    have hyA := selected.mpr ⟨η, ho.isTransitive _ hξ hη, hy⟩
    exact mem_pairSep.mpr ⟨x, hx, y, hsub hyA, rfl, h y hyA⟩

end TopologyByExample.Forcing
