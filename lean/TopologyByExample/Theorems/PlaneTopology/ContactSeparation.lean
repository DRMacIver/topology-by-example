/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.MonotoneDomains
public import Mathlib.Analysis.Complex.Basic
public import TauCetiPlane.Topology.FilledHull
import TopologyByExample.Theorems.PlaneTopology.UnlinkedFrontier
import TauCetiPlane.Analysis.Complex.PlaneSeparation.Basic
import TauCetiPlane.Topology.ConnectedComponents
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Contact between continua in different interior components

Suppose two full subcontinua of a full bounded plane set have
their differences in distinct components of its interior. Then
their intersection is preconnected. Otherwise their union encloses
a bounded complementary domain which cannot be enclosed by either
one alone. This domain joins the two components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Set TauCeti Topology

namespace TopologyByExample

variable {K A B : Set ℂ} {x y : ℂ}

/-- When two full compact sets together separate the plane, any
bounded complementary component has points of both differences
on its frontier. -/
theorem frontier_meets_sdiff_of_mem_filledHull_union (ha : IsCompact A) (hb : IsCompact B)
    (hu : IsPreconnected Bᶜ) (hx : x ∈ filledHull (A ∪ B) \ (A ∪ B)) :
    (frontier (connectedComponentIn (A ∪ B)ᶜ x) ∩ (A \ B)).Nonempty := by
  let V := connectedComponentIn (A ∪ B)ᶜ x
  have hv : IsBounded V := mem_filledHull_iff.mp hx.1
  have hf : frontier V ⊆ A ∪ B := by
    simpa only [compl_compl] using
      frontier_connectedComponentIn_subset_compl (ha.union hb).isClosed.isOpen_compl x
  have hn : ¬ frontier V ⊆ B := by
    intro h
    have hsub := (subset_filledHull_of_frontier_subset hv h).trans
      (filledHull_eq_of_isPreconnected_compl hb.isBounded hu).le
    exact hx.2 (Or.inr (hsub (mem_connectedComponentIn hx.2)))
  obtain ⟨a, ha, ha'⟩ := not_subset.mp hn
  exact ⟨a, ha, (hf ha).resolve_right ha', ha'⟩

/-- Contacts of full subcontinua across distinct interior components
of a full bounded set are preconnected. The sets may also be disjoint. -/
theorem isPreconnected_inter_of_separate_components (hk : IsBounded K)
    (hu : IsPreconnected Kᶜ) (ha : IsCompact A) (hb : IsCompact B)
    (hca : IsPreconnected A) (hcb : IsPreconnected B)
    (hua : IsPreconnected Aᶜ) (hub : IsPreconnected Bᶜ) (hs : A ∪ B ⊆ K)
    (hax : A \ B ⊆ connectedComponentIn (interior K) x)
    (hby : B \ A ⊆ connectedComponentIn (interior K) y)
    (hne : connectedComponentIn (interior K) x ≠ connectedComponentIn (interior K) y) :
    IsPreconnected (A ∩ B) := by
  by_contra h
  have hsep := not_isPreconnected_compl_union_of_not_isPreconnected_inter
    ha.isClosed hb.isClosed hca hcb (ha.isBounded.subset inter_subset_left) h
  have hex : ¬ filledHull (A ∪ B) ⊆ A ∪ B := by
    intro hsub
    have he := Subset.antisymm hsub subset_filledHull
    apply hsep
    rw [← he]
    exact (isConnected_compl_filledHull
      (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two)
      (ha.union hb).isBounded).isPreconnected
  obtain ⟨z, hz, hz'⟩ := not_subset.mp hex
  have hm : z ∈ filledHull (A ∪ B) \ (A ∪ B) := ⟨hz, hz'⟩
  let V := connectedComponentIn (A ∪ B)ᶜ z
  have hv : V ⊆ interior K := by
    apply Subset.trans _ (filledHull_sdiff_subset_interior hk hu hs (ha.union hb).isClosed)
    exact fun _ hw ↦ ⟨(mem_filledHull_iff_of_mem_connectedComponentIn hw).mpr hz,
      connectedComponentIn_subset _ _ hw⟩
  have ht := isPreconnected_connectedComponentIn.subset_connectedComponentIn
    (mem_connectedComponentIn hz') hv
  have hcomp {a b : ℂ} (ha : a ∈ frontier V) (hb : a ∈ connectedComponentIn (interior K) b) :
      connectedComponentIn (interior K) b = connectedComponentIn (interior K) z := by
    have hw : a ∈ connectedComponentIn (interior K) z := by
      rw [← closure_connectedComponentIn_inter_self]
      exact ⟨closure_mono ht ha.1, connectedComponentIn_subset _ _ hb⟩
    exact (connectedComponentIn_eq hb).trans (connectedComponentIn_eq hw).symm
  obtain ⟨a, ha', ha''⟩ := frontier_meets_sdiff_of_mem_filledHull_union ha hb hub hm
  obtain ⟨b, hb', hb''⟩ := frontier_meets_sdiff_of_mem_filledHull_union hb ha hua
    (show z ∈ filledHull (B ∪ A) \ (B ∪ A) by rwa [union_comm])
  rw [union_comm] at hb'
  exact hne ((hcomp ha' (hax ha'')).trans (hcomp hb' (hby hb'')).symm)

end TopologyByExample
