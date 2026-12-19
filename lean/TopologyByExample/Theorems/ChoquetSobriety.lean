/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetPartitions
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Strong Choquet games and irreducible closed sets

When every point closure is Gδ, every point of an irreducible closed
set is generic for that set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.StronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X] [StronglyChoquetSpace X]

/-- A countable closed cover detects a generic point of each irreducible closed set. -/
theorem quasiSober_of_point_closures (h : ∀ x : X, IsGδ (closure ({x} : Set X))) :
    QuasiSober X := by
  constructor
  intro D hd hc
  obtain ⟨x, hx⟩ := hd.nonempty
  refine ⟨x, Set.Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) ?_⟩
  obtain ⟨U, hu, he⟩ := (h x).eq_iInter_nat
  let F (n : ℕ) := closure ({x} : Set X) ∪ (U n)ᶜ
  have hcov (z : X) : ∃ n, z ∈ F n := by
    by_cases hz : z ∈ closure ({x} : Set X)
    · exact ⟨0, Or.inl hz⟩
    rw [he, mem_iInter] at hz
    obtain ⟨n, hn⟩ := not_forall.mp hz
    exact ⟨n, Or.inr hn⟩
  obtain ⟨V, hv, hm, n, hn⟩ := exists_relative_open_of_closed_cover F
    (fun n ↦ isClosed_closure.union (hu n).isClosed_compl) hcov hd.nonempty
  have hxu : x ∈ U n := mem_iInter.mp (he ▸ subset_closure (mem_singleton x)) n
  have hi := hd.2 V (U n) hv (hu n) (inter_comm V D ▸ hm) ⟨x, hx, hxu⟩
  refine (subset_closure_inter_of_isPreirreducible_of_isOpen hd.2 (hv.inter (hu n)) hi).trans
    (closure_minimal ?_ isClosed_closure)
  exact fun z hz ↦ (hn ⟨hz.2.1, hz.1⟩).resolve_right fun h ↦ h hz.2.2

/-- Strongly Choquet Gδ spaces are quasi-sober. -/
theorem quasiSober_of_gdeltaSpace [GDeltaSpace X] : QuasiSober X :=
  quasiSober_of_point_closures fun _ ↦ GDeltaSpace.out isClosed_closure

/-- Strongly Choquet spaces with Gδ points are sober. -/
theorem sober_of_gdeltaPoints (h : ∀ x : X, IsGδ ({x} : Set X)) : SoberSpace X := by
  have := t1Space_of_gdeltaPoints h
  have : QuasiSober X := quasiSober_of_point_closures fun x ↦ by
    rw [isClosed_singleton.closure_eq]
    exact h x
  exact sober_of_quasiSober

end TopologyByExample.StronglyChoquetSpace
