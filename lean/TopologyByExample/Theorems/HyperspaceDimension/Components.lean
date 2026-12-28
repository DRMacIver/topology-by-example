/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Nonvanishing
import TopologyByExample.Spaces.UniversalHI.Components
import Mathlib.Tactic.TypeStar

/-!
# Extension into the punctured plane on compact components

A solution on a component extends to a clopen neighbourhood.
By compactness we can paste finitely many such local solutions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X]

private theorem paste {A : Set X} (g : C(X, ℂ)) (U : X → Set X) (hU : ∀ i, IsClopen (U i))
    (f : X → C(X, ℂ)) (hf : ∀ i x, x ∈ U i → f i x ≠ 0) (he : ∀ i, EqOn (f i) g A)
    (s : Finset X) : ∃ h : C(X, ℂ), (∀ x ∈ ⋃ i ∈ s, U i, h x ≠ 0) ∧ EqOn h g A := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨g, by simp, fun _ _ ↦ rfl⟩
  | @insert i s _ ih =>
    obtain ⟨h, hn, hh⟩ := ih
    let q (x : X) := if x ∈ U i then f i x else h x
    have hc : Continuous q := by
      apply Continuous.if _ (f i).continuous h.continuous
      intro x hx
      change x ∈ frontier (U i) at hx
      rw [(hU i).frontier_eq] at hx
      exact hx.elim
    refine ⟨⟨q, hc⟩, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
    · change q x ≠ 0
      by_cases e : x ∈ U i
      · simpa only [q, ite_eq_left e] using hf i x e
      obtain ⟨j, hj, hu⟩ := mem_iUnion₂.mp hx
      have hj' : j ∈ s :=
        (Finset.mem_insert.mp hj).resolve_left fun heq ↦ e (heq ▸ hu)
      simpa only [q, ite_eq_right e] using hn x (mem_iUnion₂.mpr ⟨j, hj', hu⟩)
    · change q x = g x
      unfold q
      split_ifs
      · exact he i hx
      · exact hh hx

/-- The punctured-plane extension property on a compact Hausdorff space
can be checked component by component. -/
theorem avoidsZero_of_components [CompactSpace X] [T2Space X]
    (h : ∀ x : X, AvoidsZero (connectedComponent x)) : AvoidsZero X := by
  intro A g ha hg
  choose f hn he using fun x ↦ (h x).near isClosed_connectedComponent g ha hg
  have local_solution (x : X) : ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ ∀ y ∈ U, f x y ≠ 0 := by
    have hc : IsClosed (f x ⁻¹' {0}) := isClosed_singleton.preimage (f x).continuous
    obtain ⟨U, hu, hx, hd⟩ :=
      UniversalHI.clopen_separation (isClosed_singleton (x := x)) hc (by
        intro z hz y hy hxy
        rw [show z = x from hz] at hxy
        exact hn x y hxy hy)
    exact ⟨U, hu, hx rfl, fun _ hz heq ↦ disjoint_left.mp hd hz heq⟩
  choose U hU hu hf using local_solution
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U (fun i ↦ (hU i).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hu x⟩)
  obtain ⟨q, hq, hq'⟩ := paste g U hU f hf he s
  exact ⟨q, fun x ↦ hq x (hs (mem_univ x)), hq'⟩

end TopologyByExample.HyperspaceDimension
