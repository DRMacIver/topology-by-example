/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Admissible
public import TopologyByExample.Forcing.Sorted.Filters
public import TopologyByExample.Forcing.Sorted.Witness
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Sorted orders preserving a tree

Augment the test for an admissible order by the existence of a sorting
witness. Bookkeeping for this more restrictive class suffices to find the
filters used in the coherent tree argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel HechlerSouslin

/-- The parameters are a sorting witness, an order, its field and a tree. -/
def AdmitsSort (N : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Admissible N (ρ 3) (ρ 2) (ρ 1) ∧ ∃ w ∈ ρ 2, w = ZFSet.omega ∧
    ∃ z ∈ w, z = ∅ ∧ SortCode N w (ρ 2) (ρ 1) (ρ 0) z

theorem pureFormula_admitsSort : PureFormula AdmitsSort.{u} := by
  unfold AdmitsSort
  exact (FormulaMeta.pf_shiftN pureFormula_adm 1).and
    (by pure_formula [pureFormula_sortCode, PureDelta0.isOmega, PureDelta0.isEmpty])

theorem AdmitsSort.anti {V W : Set ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (h : AdmitsSort W ρ) (hs : V ⊆ W) : AdmitsSort V ρ := by
  obtain ⟨ha, w, hw, he, z, hz, hz', hc⟩ := h
  exact ⟨ha.anti hs, w, hw, he, z, hz, hz', hc.anti hs⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S R : ZFSet.{u}}

/-- A fixed sorting witness can be used with any product test satisfied by the same order. -/
theorem admitsSort_of_withSort {Y : ZFSet.{u}}
    (h : WithSort V (envCons Y (FSBook.env R (aleph1In V) ZFSet.omega)))
    (ha : Admissible V S (aleph1In V) R) :
    AdmitsSort V (envCons Y (FSBook.env R (aleph1In V) S)) :=
  ⟨ha, _, omega_mem_aleph1In, rfl, h.2⟩

theorem admitsSort_full (hS : S ∈ V) (ht : IsBinarySouslinTreeIn V S) :
    SomeSet AdmitsSort V (FSBook.env (ZFSet.prod (aleph1In V) (aleph1In V)) (aleph1In V) S) :=
  let ⟨_, hY, h⟩ := withSort_full (N := V)
  ⟨_, hY, admitsSort_of_withSort h (admissible_full hS ht)⟩

omit [TransitiveModel V] in
theorem withSort_of_admitsSort {O : ZFSet.{u}}
    (h : SomeSet AdmitsSort V (FSBook.env R O S)) :
    SomeSet WithSort V (FSBook.env R O ZFSet.omega) := by
  obtain ⟨Y, hY, ha, w, _, rfl, hz⟩ := h
  exact ⟨Y, hY, ⟨ha.toBoundedPreorder, ha.traces⟩, hz⟩

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

/-- A sorting witness suffices when the order also has ccc product with the tree. -/
theorem hasFiltersFor_tree
    (hhit : B.SchedulesNames (SomeSet AdmitsSort) S) (hS : S ∈ M.carrier)
    (hkeep : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, IsBinarySouslinTreeIn (M.extend _ hK).carrier S)
    (hG : IsGeneric (B.poset B.index_top) G) {hSN : S ∈ (M.extend _ hG).carrier}
    {ht : IsBinarySouslinTreeIn (M.extend _ hG).carrier S}
    {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hp : HasCCC (M.extend _ hG).carrier (prodPoset Q (souslinTreePoset S hSN ht)))
    (hc : HasCountableTraces (M.extend _ hG).carrier Q)
    (hs : ∃ C Cl Bd, IsSorted (M.extend _ hG).carrier Q.P Q.le C Cl Bd) :
    HasFiltersFor (M.extend _ hG).carrier Q (aleph1In (M.extend _ hG).carrier) := by
  refine hhit.hasFiltersFor hS pureFormula_admitsSort (fun _ _ _ h ↦ h.1.toBoundedPreorder)
    (fun _ _ _ he h ↦ h.anti he) (fun α hα K hK ↦
      admitsSort_full (subset_genericExtension _ hK.one_mem hS) (hkeep α hα K hK)) hG hQ ?_
  intro π hπ l hf h0 hs' hl
  obtain ⟨Y, hY, hsub, hw⟩ := withSort_of_poset (hasCCC_of_prod hp) hc hs hπ hf h0 hs' hl
  exact ⟨Y, hY, hsub, admitsSort_of_withSort hw (admissible_of_poset hp hc hπ hf h0 hs' hl)⟩

end TopologyByExample.Forcing.Sorted
