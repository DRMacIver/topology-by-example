/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionBasic

/-!
# Null sequences on isolated points

An injectively indexed family of isolated points can carry the successive
terms of a null sequence, with the value zero off that family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

variable {G : Type} [TopologicalSpace G]

/-- A nondiscrete metrizable group has a sequence of nonzero terms
converging to zero. -/
theorem null_sequence [AddGroup G] [IsTopologicalAddGroup G] [MetrizableSpace G]
    (h : ¬ DiscreteTopology G) :
    ∃ v : ℕ → G, (∀ n, v n ≠ 0) ∧ Tendsto v atTop (𝓝 0) := by
  have hc : (0 : G) ∈ closure ({0}ᶜ : Set G) := by
    by_contra hn
    apply h
    apply discreteTopology_iff_isOpen_singleton_zero.mpr
    have he : ({0} : Set G) = (closure ({0}ᶜ : Set G))ᶜ :=
      subset_antisymm (singleton_subset_iff.mpr hn)
        (compl_subset_comm.mp subset_closure)
    exact he.symm ▸ isClosed_closure.isOpen_compl
  exact mem_closure_iff_seq_limit.mp hc

variable [Zero G] {X : Type} [TopologicalSpace X] [T1Space X] {v : ℕ → G} {u : ℕ → X}

/-- Extend a null sequence by zero off the chosen isolated points. -/
theorem continuous_spikes (hv : Tendsto v atTop (𝓝 0)) (hu : Function.Injective u)
    (ho : ∀ n, IsOpen ({u n} : Set X)) :
    Continuous (Function.extend u v (0 : X → G)) := by
  classical
  refine continuous_def.mpr fun U hU ↦ ?_
  by_cases hz : 0 ∈ U
  · have hm : ∀ᶠ n in cofinite, v n ∈ U := by
      rw [Nat.cofinite_eq_atTop]
      exact hv.eventually (hU.mem_nhds hz)
    apply isClosed_compl_iff.mp
    refine (((eventually_cofinite.mp hm).image u).subset ?_).isClosed
    intro x hx
    by_cases he : ∃ n, u n = x
    · obtain ⟨n, rfl⟩ := he
      exact ⟨n, fun hn ↦ hx (show Function.extend u v (0 : X → G) (u n) ∈ U by
        rwa [hu.extend_apply]), rfl⟩
    exact (hx (show Function.extend u v (0 : X → G) x ∈ U by
      rw [Function.extend_apply' _ _ _ he]
      exact hz)).elim
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  by_cases he : ∃ n, u n = x
  · obtain ⟨n, rfl⟩ := he
    exact mem_of_superset ((ho n).mem_nhds (mem_singleton _)) (singleton_subset_iff.mpr hx)
  exact (hz (by
    change Function.extend u v (0 : X → G) x ∈ U at hx
    rw [Function.extend_apply' _ _ _ he] at hx
    exact hx)).elim

end TopologyByExample.OrdinalFunction
