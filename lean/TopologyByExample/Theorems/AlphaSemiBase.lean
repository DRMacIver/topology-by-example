/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakBaseLimits
public import TopologyByExample.Theorems.ParacompactWeakLimits
import all TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.WeakFiniteLimits

/-!
# Symmetric weak bases in Fréchet–Urysohn spaces

Whenever a converging set is almost contained in every ball at
its limit, Fréchet selection makes the balls neighbourhoods. The
same symmetric distance then witnesses semimetrizability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Develop

open WeakLimits

variable {X : Type*} [TopologicalSpace X] [Symmetrizable X] [FrechetUrysohnSpace X]

omit [Symmetrizable X] in
private theorem semi_of_balls [T1Space X] {B : ℕ → X → Set X}
    (hr : ∀ n x, x ∈ B n x) (hs : ∀ n x y, y ∈ B n x → x ∈ B n y)
    (ho : ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B n x ⊆ U)
    (ha : Absorbs fun x n ↦ B n x) : Semi X := by
  refine ⟨inferInstance, B, hs, fun x ↦ ?_⟩
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩
  · obtain ⟨V, hv, hoV, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨n, h⟩ := (ho V).mp hoV x hx
    exact ⟨n, trivial, h.trans hv⟩
  apply mem_of_superset _ hn
  by_contra h
  have hcl : x ∈ closure (B n x)ᶜ := by
    rwa [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
  obtain ⟨f, hf, ht⟩ := mem_closure_iff_seq_limit.mp hcl
  have he : range f ⊆ (B n x)ᶜ := range_subset_iff.mpr hf
  exact infinite_range ht (fun hx ↦ he hx (hr n x))
    ((ha (range_converges ht) n).subset fun _ hz ↦ ⟨hz, he hz⟩)

/-- A uniform finite bound on the numbers of simultaneous limits suffices. -/
theorem semi_of_bounded (h : Bounded X) : Semi X := by
  have : T1Space X := t1
  obtain ⟨B, hr, hs, hm, -, ho⟩ := Symmetrizable.out (X := X)
  exact semi_of_balls hr hs ho (absorbs_bounded hm ho (fun x n ↦ hr n x) h)

/-- Finite covering dimension gives a finite bound on simultaneous limits. -/
theorem semi_of_dimension [FiniteDimensionalSpace X] : Semi X := by
  have : T1Space X := t1
  exact semi_of_bounded bounded_of_dimension

/-- In a Hausdorff neighbourhood a converging set cannot have two limits. -/
theorem semi_of_local [LocallyHausdorffSpace X] : Semi X := by
  have : T1Space X := t1
  obtain ⟨B, hr, hs, hm, -, ho⟩ := Symmetrizable.out (X := X)
  exact semi_of_balls hr hs ho (absorbs_local hm ho (fun x n ↦ hr n x))

/-- Finiteness of the limit set suffices without a uniform bound. -/
theorem semi_of_finite_limits (h : FiniteLimits X) : Semi X := by
  have : T1Space X := t1
  obtain ⟨B, hr, hs, hm, -, ho⟩ := Symmetrizable.out (X := X)
  exact semi_of_balls hr hs ho (h.absorbs hm (fun x n ↦ hr n x) ho)

/-- Well-filtered hereditary paracompactness bounds the limits of
each infinite set separately. -/
theorem semi_of_filtered [HereditarilyParacompactSpace X] [WellFilteredSpace X] : Semi X := by
  have : T1Space X := t1
  exact semi_of_finite_limits finiteLimits_of_paracompact

end TopologyByExample.Develop
