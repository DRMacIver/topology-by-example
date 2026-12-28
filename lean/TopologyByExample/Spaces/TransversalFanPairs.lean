/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanTopology
public import TopologyByExample.Spaces.TransversalFanMonolithic
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Counting the basic neighbourhoods containing a pair

Two nodes determine a set of possible tips and a finite set of
possible cutoffs. The bound on the number of possible tips thus
transfers to a bound on the number of basic neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set TopologicalSpace Space

variable {K : Type} (M : Data K)

/-- Each pair of nodes has at most countably many common tips. -/
def Thin : Prop := ∀ u v : M.Node, u ≠ v → (u.points ∩ v.points).Countable

/-- Each pair of nodes has only finitely many common tips. -/
def Sharp : Prop := ∀ u v : M.Node, u ≠ v → (u.points ∩ v.points).Finite

/-- All branch tips whose basic neighbourhoods can contain this point. -/
def incident : M.Space → Set (ℕ → K)
  | tip x => {x}
  | node u => u.points

theorem incident_of_basic {p : M.Space} {x : ℕ → K} {k : ℕ} (hp : p ∈ M.basic x k) :
    x ∈ M.incident p := by
  cases p with
  | tip y => exact (tip_mem_basic.mp hp).symm
  | node u => exact (node_mem_basic.mp hp).2

theorem levels (p q : M.Space) (h : p ≠ q) :
    ∃ n : ℕ, ∀ x k, p ∈ M.basic x k → q ∈ M.basic x k → k ≤ n := by
  cases p with
  | node u => exact ⟨u.n, fun _ _ hp _ ↦ (node_mem_basic.mp hp).1⟩
  | tip y =>
    cases q with
    | node v => exact ⟨v.n, fun _ _ _ hq ↦ (node_mem_basic.mp hq).1⟩
    | tip z =>
      refine ⟨0, fun _ _ hp hq ↦ ?_⟩
      exact (h (congrArg tip ((tip_mem_basic.mp hp).trans (tip_mem_basic.mp hq).symm))).elim

theorem pair_bound (p q : M.Space) (h : p ≠ q) :
    ∃ n : ℕ, {U ∈ M.basis | p ∈ U ∧ q ∈ U} ⊆
      ⋃ x ∈ M.incident p ∩ M.incident q, M.basic x '' Iic n := by
  obtain ⟨n, hn⟩ := M.levels p q h
  refine ⟨n, ?_⟩
  rintro _ ⟨hu, hp, hq⟩
  obtain ⟨k, (x | u), rfl⟩ := mem_iUnion.mp hu
  · exact mem_iUnion₂.mpr ⟨x, ⟨M.incident_of_basic hp, M.incident_of_basic hq⟩,
      k, hn _ _ hp hq, rfl⟩
  exact (h ((mem_singleton_iff.mp hp).trans (mem_singleton_iff.mp hq).symm)).elim

variable {M}

theorem Sharp.thin (h : M.Sharp) : M.Thin := fun u v he ↦ (h u v he).countable

theorem Thin.basis (h : M.Thin) : CountablePairs M.basis := by
  intro p q he
  obtain ⟨n, hn⟩ := M.pair_bound p q he
  have hc : (M.incident p ∩ M.incident q).Countable := by
    cases p with
    | tip x => exact (countable_singleton x).mono inter_subset_left
    | node u =>
      cases q with
      | tip x => exact (countable_singleton x).mono inter_subset_right
      | node v => exact h u v fun h' ↦ he (congrArg node h')
  exact (hc.biUnion fun x _ ↦ ((finite_Iic n).image (M.basic x)).countable).mono hn

theorem Sharp.basis (h : M.Sharp) (p q : M.Space) (he : p ≠ q) :
    {U ∈ M.basis | p ∈ U ∧ q ∈ U}.Finite := by
  obtain ⟨n, hn⟩ := M.pair_bound p q he
  have hc : (M.incident p ∩ M.incident q).Finite := by
    cases p with
    | tip x => exact (finite_singleton x).subset inter_subset_left
    | node u =>
      cases q with
      | tip x => exact (finite_singleton x).subset inter_subset_right
      | node v => exact h u v fun h' ↦ he (congrArg node h')
  exact (hc.biUnion fun x _ ↦ (finite_Iic n).image (M.basic x)).subset hn

end TopologyByExample.TransversalFans.Data
