/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Slim
public import TopologyByExample.Forcing.Sorted.Decoding
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedCCC
import TopologyByExample.Forcing.Sorted.Encoding
import TopologyByExample.Forcing.Sorted.Pullback
import TopologyByExample.Forcing.Sorted.Stages

/-!
# Slim orders with a sorting witness

The forcing axiom for a property witnessed by a small set applies to the class
of ccc sorted posets with countable traces. Here we verify the hypotheses on
the formula used to select the names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel

/-- The relation is slim and the given set witnesses its sorting. The parameters are
the witness, relation, field and natural numbers, in that order. -/
def WithSort (N : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Avoid.Slim N (ρ 2) (ρ 1) ∧ ∃ z ∈ ρ 3, z = ∅ ∧ SortCode N (ρ 3) (ρ 2) (ρ 1) (ρ 0) z

theorem pureFormula_withSort : PureFormula WithSort.{u} := by
  have hs : PureFormula.{u} fun N ρ ↦ Avoid.Slim N (ρ 2) (ρ 1) :=
    ((pureFormula_boundedPreorder' 1 2).and (pureDelta0_countableTraces 2 1).toPureFormula).of_iff
      fun _ _ _ _ ↦ ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.toBoundedPreorder, h.traces⟩⟩
  unfold WithSort
  exact hs.and (by pure_formula [pureFormula_sortCode, PureDelta0.isEmpty])

theorem WithSort.anti {N N' : Set ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (h : WithSort N' ρ) (hs : N ⊆ N') : WithSort N ρ := by
  obtain ⟨h, z, hz, rfl, he⟩ := h
  exact ⟨h.anti hs, _, hz, rfl, he.anti hs⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- In an extension where `ω₁` is unchanged, read the witness supplied by the iterand. -/
theorem isSorted_of_withSort {R : ZFSet.{u}}
    (h : SomeSet WithSort N (FSBook.env R (aleph1In N) ZFSet.omega)) :
    ∃ C Cl Bd, IsSorted N (aleph1In N) R C Cl Bd := by
  obtain ⟨Y, hY, hs, z, -, rfl, hc⟩ := h
  exact hc.isSorted hY hs.toBoundedPreorder.relCCC

theorem withSort_full : SomeSet WithSort N (FSBook.env
    (ZFSet.prod (aleph1In N) (aleph1In N)) (aleph1In N) ZFSet.omega) := by
  have hO := aleph1In_mem (M := N)
  have hz : ∅ ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨C, Cl, Bd, hs⟩ := exists_isSorted_of_linked (P := aleph1In N)
    (R := ZFSet.prod (aleph1In N) (aleph1In N)) (prod_mem omega_mem hO)
    (fun p hp ↦ ⟨_, ZFSet.omega_zero, ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hp⟩⟩)
    fun _ _ p hp q hq _ _ ↦
      ⟨_, hz, ZFSet.pair_mem_prod.mpr ⟨hz, hp⟩, ZFSet.pair_mem_prod.mpr ⟨hz, hq⟩⟩
  obtain ⟨Y, hY, -, he⟩ := hs.exists_sortCode
  exact ⟨Y, hY, Avoid.slim_full, ∅, ZFSet.omega_zero, rfl, he⟩

/-- Every induced order on `ω₁` has a witness coded by a ternary relation on `ω₁`. -/
theorem withSort_of_poset {Q : ForcingPoset N} (hQ : HasCCC N Q) (ht : HasCountableTraces N Q)
    (hs : ∃ C Cl Bd, IsSorted N Q.P Q.le C Cl Bd) {π l : ZFSet.{u}} (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc (aleph1In N) Q.P π) (hπ0 : apply π ∅ = Q.one)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    ∃ Y ∈ N, Y ⊆ ZFSet.prod (ZFSet.prod (aleph1In N) (aleph1In N)) (aleph1In N) ∧
      WithSort N (envCons Y (FSBook.env l (aleph1In N) ZFSet.omega)) := by
  have h := Avoid.slim_of_poset hQ ht hπ hπf hπ0 hπs hl
  obtain ⟨C, Cl, Bd, hs⟩ := hs
  obtain ⟨Y, hY, hYs, he⟩ :=
    (hs.pullback hπ hπf hπs hl h.toBoundedPreorder.relCCC).exists_sortCode
  exact ⟨Y, hY, hYs, h, ∅, ZFSet.omega_zero, rfl, he⟩

end TopologyByExample.Forcing.Sorted
