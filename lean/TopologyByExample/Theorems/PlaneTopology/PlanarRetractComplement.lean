/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractDomains
import TopologyByExample.Theorems.PlaneTopology.FrontierInfinity
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# Finiteness of complementary domains

A compact locally connected planar set with common argument
neighbourhoods has only finitely many complementary domains. The
bounded components give independent directions, and there can be at
most one unbounded component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Function Set TauCeti

namespace TopologyByExample

/-- A compact locally connected planar set with common argument
neighbourhoods has finitely many complementary components. -/
theorem HasLocalArguments.finite_connectedComponents_compl {K : Set ℂ}
    (h : HasLocalArguments K) (hk : IsCompact K) [LocallyConnectedSpace K] :
    Finite (ConnectedComponents ↥(Kᶜ)) := by
  let U := ConnectedComponents.carrierIn (s := Kᶜ)
  have hd : Pairwise (Disjoint on U) := ConnectedComponents.pairwise_disjoint_carrierIn
  have ho (i : ConnectedComponents ↥(Kᶜ)) : IsOpen (U i) := by
    obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe i
    rw [show U (ConnectedComponents.mk x) = _ from ConnectedComponents.carrierIn_mk x]
    exact hk.isClosed.isOpen_compl.connectedComponentIn
  have hs (i : ConnectedComponents ↥(Kᶜ)) : frontier (U i) ⊆ K := by
    obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe i
    rw [show U (ConnectedComponents.mk x) = _ from ConnectedComponents.carrierIn_mk x]
    simpa only [compl_compl] using
      frontier_connectedComponentIn_subset_compl hk.isClosed.isOpen_compl x.val
  let H := {i | IsBounded (U i)}
  have hh : H.Finite := by
    refine h.finite_of_disjoint_bounded_domains hk (fun i : H ↦ U i)
      (fun i ↦ ho i) (fun i ↦ i.val.carrierIn_nonempty) (fun i ↦ i.property)
      (fun _ _ hij ↦ hd (Subtype.val_injective.ne hij))
      (fun i ↦ i.val.carrierIn_subset) (fun i ↦ hs i)
  have hu : Hᶜ.Subsingleton := by
    intro i hi j hj
    by_contra hij
    have hb := (isBounded_or_isBounded_compl_of_isBounded_frontier
      (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two)
      (hk.isBounded.subset (hs i))).resolve_left hi
    exact hj (hb.subset (fun _ hx ↦ disjoint_left.mp (hd hij).symm hx))
  exact hh.finite_of_compl hu.finite

end TopologyByExample
