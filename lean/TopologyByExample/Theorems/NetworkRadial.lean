/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.RadialMore
import Mathlib.Tactic.TypeStar

/-!
# Pseudoradial spaces with a σ-locally finite network

A convergent linearly ordered net has a countable set of terms whose closure contains
its limit. For each network layer take the first term of a tail meeting only finitely
many members, and a term from each such member. This suffices to reduce radial closure
to closure under limits of countable subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.NetworkRadial

variable {X : Type*} [TopologicalSpace X] [SigmaLocallyFiniteNetwork X]

/-- For a convergent linearly ordered net, the limit belongs to the closure of
a countable subset of its range. -/
theorem countable_subset_of_limit {I : Type*} [Nonempty I] [LinearOrder I]
    {f : I → X} {x : X} (ht : Tendsto f atTop (𝓝 x)) :
    ∃ D ⊆ range f, D.Countable ∧ x ∈ closure D := by
  obtain ⟨B, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  choose U hu hfin using fun n ↦ hf n x
  choose i hi using fun n ↦ eventually_atTop.1 (ht.eventually (hu n))
  let J (n : ℕ) := {A : B n | ∃ j : I, i n ≤ j ∧ f j ∈ (A : Set X)}
  have hc (n : ℕ) : Countable (J n) := by
    apply Set.Countable.to_subtype
    refine (hfin n).countable.mono ?_
    rintro A ⟨j, hj, ha⟩
    exact ⟨f j, ha, hi n j hj⟩
  choose j _ hj using fun (n : ℕ) (A : J n) ↦ A.property
  let D := range (fun n ↦ f (i n)) ∪ ⋃ n, range (fun A : J n ↦ f (j n A))
  refine ⟨D, union_subset (range_subset_iff.mpr fun n ↦ mem_range_self (i n))
    (iUnion_subset fun n ↦ range_subset_iff.mpr fun A ↦ mem_range_self (j n A)),
    (countable_range _).union (countable_iUnion fun n ↦ ?_), ?_⟩
  · have := hc n
    exact countable_range _
  rw [mem_closure_iff]
  intro V hv hx
  obtain ⟨k, hk⟩ := eventually_atTop.1 (ht.eventually (hv.mem_nhds hx))
  by_cases h : ∃ n, k ≤ i n
  · obtain ⟨n, hn⟩ := h
    exact ⟨f (i n), hk _ hn, Or.inl (mem_range_self n)⟩
  obtain ⟨A, hA, ha, hav⟩ := hn (f k) V hv (hk k le_rfl)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hA
  let a : J n := ⟨⟨A, hn⟩, k, le_of_not_ge (fun he ↦ h ⟨n, he⟩), ha⟩
  exact ⟨_, hav (hj n a), Or.inr (mem_iUnion.mpr ⟨n, mem_range_self a⟩)⟩

/-- A pseudoradial space with a σ-locally finite network has countable tightness. -/
theorem countablyTight [RadialMore.Pseudo X] : CountablyTightSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  let B := {y : X | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  have hab : A ⊆ B := fun a ha ↦
    ⟨{a}, singleton_subset_iff.mpr ha, countable_singleton a, subset_closure rfl⟩
  suffices IsClosed B from closure_minimal hab this hx
  apply RadialMore.Pseudo.out
  intro S _ _ _ hs y ht
  obtain ⟨D, hd, hc, hy⟩ := countable_subset_of_limit ht
  have hdb : D ⊆ B := hd.trans (range_subset_iff.mpr fun s ↦ hs s.property)
  have : Countable D := hc.to_subtype
  choose C hC hct hcl using fun d : D ↦ hdb d.property
  refine ⟨⋃ d, C d, iUnion_subset hC, countable_iUnion hct, ?_⟩
  refine closure_minimal (fun d hd ↦ ?_) isClosed_closure hy
  exact closure_mono (subset_iUnion C ⟨d, hd⟩) (hcl ⟨d, hd⟩)

/-- A radial space with a σ-locally finite network is Fréchet–Urysohn. -/
theorem frechetUrysohn [RadialSpace X] : FrechetUrysohnSpace X := by
  have : RadialMore.Pseudo X := RadialMore.pseudo_radial
  have : CountablyTightSpace X := countablyTight
  exact CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- A well-based space with a σ-locally finite network is first countable. -/
theorem firstCountable [RadialMore.WellBased X] : FirstCountableTopology X := by
  have : RadialSpace X := RadialMore.radial
  have : RadialMore.Pseudo X := RadialMore.pseudo_radial
  have : CountablyTightSpace X := countablyTight
  exact RadialMore.tight

end TopologyByExample.NetworkRadial
