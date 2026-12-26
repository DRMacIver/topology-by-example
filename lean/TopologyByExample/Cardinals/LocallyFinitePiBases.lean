/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Cardinals.LocallyFiniteDegrees
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.SparseTwin002

/-!
# The size of a sigma-locally finite π-base

The π-weight is bounded by weak Lindelöf degree. It is bounded by extent
if closed points can be found in all singleton closures, for example under
the T₁⁄₂ separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Set Filter Topology

namespace TopologyByExample.Cardinals

universe u

variable {X ι : Type u} [TopologicalSpace X]

/-- A sigma-locally finite π-base has size at most the weak Lindelöf degree. -/
theorem piWeight_le_weakLindelofDegree (h : SigmaLocallyFinitePiBase X) :
    piWeight X ≤ weakLindelofDegree X := by
  obtain ⟨B, hb, hl⟩ := h
  have hk := aleph0_le_weakLindelofDegree X
  refine (piWeight_le_iff hk).mpr ⟨_, hb, mk_iUnion_nat_le_of_bounds hk fun n ↦ ?_⟩
  have h := mk_nonempty_le_weakLindelofDegree (hl n)
    (fun b ↦ (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).1)
  have he : {b : B n | (b : Set X).Nonempty} = univ :=
    eq_univ_of_forall fun b ↦ (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).2
  rwa [he, mk_univ] at h

/-- Count a locally finite family by locally finite closed singletons in the closures
of its members. -/
theorem mk_le_extent_of_locallyFinite
    (ht : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X))
    {U : ι → Set X} (hl : LocallyFinite U) (hn : ∀ i, (U i).Nonempty) :
    #ι ≤ extent X := by
  choose a ha using hn
  choose p hp hc using fun i ↦ ht (a i)
  have hs (i) : p i ∈ closure (U i) :=
    closure_mono (singleton_subset_iff.mpr (ha i)) (hp i)
  have hf : LocallyFinite (fun i ↦ ({p i} : Set X)) :=
    hl.closure.subset fun i ↦ singleton_subset_iff.mpr (hs i)
  have hd : IsClosed (range p) ∧ IsDiscrete (range p) := by
    refine isClosed_and_discrete_iff.mpr fun x ↦ ?_
    rw [disjoint_principal_right, mem_nhdsWithin_iff_exists_mem_nhds_inter]
    refine ⟨_, hf.iInter_compl_mem_nhds hc x, ?_⟩
    rintro _ ⟨hy, hn⟩ ⟨i, rfl⟩
    exact mem_iInter₂.mp hy i (Ne.symm hn) rfl
  have h := mk_iUnion_finite_le (aleph0_le_extent X) (mk_le_extent hd.1 hd.2)
    (fun x : range p ↦ hl.closure.point_finite x)
  rw [← mk_univ (α := ι)]
  exact (mk_le_mk_of_subset fun i _ ↦ mem_iUnion.mpr
    ⟨⟨p i, mem_range_self i⟩, hs i⟩).trans h

/-- A T₁⁄₂ space with a sigma-locally finite π-base has π-weight bounded by extent. -/
theorem piWeight_le_extent_of_sigmaLocallyFinitePiBase (ht : THalfSpace X)
    (h : SigmaLocallyFinitePiBase X) : piWeight X ≤ extent X := by
  have hc (x : X) : ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) := by
    by_cases hx : IsClosed ({x} : Set X)
    · exact ⟨x, subset_closure (mem_singleton x), hx⟩
    obtain ⟨y, hy, hne⟩ := not_subset.mp (fun hs ↦ hx (isClosed_of_closure_subset hs))
    refine ⟨y, hy, (ht y).resolve_left fun ho ↦ ?_⟩
    obtain ⟨z, rfl, hz⟩ := mem_closure_iff.mp hy _ ho (mem_singleton y)
    exact hne hz
  obtain ⟨B, hb, hl⟩ := h
  have hk := aleph0_le_extent X
  exact (piWeight_le_iff hk).mpr ⟨_, hb, mk_iUnion_nat_le_of_bounds hk fun n ↦
    mk_le_extent_of_locallyFinite hc (hl n) fun b ↦
      (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).2⟩

/-- Countable extent makes the π-base countable under T₁⁄₂. -/
theorem countablePiWeight_of_sigmaLocallyFinitePiBase (ht : THalfSpace X)
    (h : SigmaLocallyFinitePiBase X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : CountablePiWeight X :=
  CountablePiWeight.iff.mpr ((piWeight_le_extent_of_sigmaLocallyFinitePiBase ht h).trans_eq
    (extent_eq_aleph0_iff.mpr he))

end TopologyByExample.Cardinals
