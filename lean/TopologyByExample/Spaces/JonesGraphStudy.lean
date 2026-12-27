/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphAdditive
public import TopologyByExample.Spaces.JonesGraphBasicProfile
public import TopologyByExample.Spaces.JonesGraphCategory
public import TopologyByExample.Spaces.JonesGraphComplete
public import TopologyByExample.Spaces.JonesGraphLocalNature
public import TopologyByExample.Spaces.JonesGraphOrientation
public import TopologyByExample.Spaces.JonesGraphPairs
public import TopologyByExample.Spaces.JonesGraphRigid
public import TopologyByExample.Spaces.JonesGraphSigma
public import TopologyByExample.Theorems.GridProperties

/-!
# Three Jones graphs

A rigid graph and an additive one realize two different failures
of countable dense homogeneity. Under CH there is a countable dense
homogeneous one with no order-reversing self-homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal

namespace Example

variable (A : Example)

theorem not_continuous : ¬Continuous A.value := by
  intro hc
  have ht : IsClosed A.graph := by
    have he : A.graph = {p : Plane | p.2 = A.value p.1} :=
      Set.ext fun p ↦ A.mem_iff_value
    rw [he]
    exact isClosed_eq continuous_snd (hc.comp continuous_fst)
  obtain ⟨y, hy⟩ := exists_ne (A.value 0)
  exact hy (A.mem_iff_value.mp <| ht.closure_subset <| A.dense (0, y))

theorem crowded : ¬HasIsolatedPoint A.graph := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨y, hy, hn⟩ := A.punctured_open hx (mem_singleton x)
  exact hn hy

theorem not_cdh_of_rigid (h : RigidSpace A.graph) :
    ¬CountableDenseHomogeneousSpace A.graph := by
  intro hc
  obtain ⟨D, hd, hu⟩ := exists_countable_dense A.graph
  have hd : D.Countable := hd
  obtain ⟨x, -, hx⟩ := BernsteinRecursion.exists_outside (A.open_card isOpen_univ univ_nonempty)
    ((le_aleph0_iff_set_countable.mpr hd).trans_lt aleph0_lt_continuum)
  obtain ⟨e, he⟩ := hc.out D (insert x D) hd hu (hd.insert x) (hu.mono (subset_insert _ _))
  have hi : x ∈ e '' D := by rw [he]; exact mem_insert _ _
  rw [h.out e] at hi
  exact hx (by simpa using hi)

end Example

/-- A rigid graph. -/
noncomputable def rigid : Example := exists_rigid.choose

theorem rigid_spec : RigidSpace rigid.graph := exists_rigid.choose_spec

/-- A rational vector space guarding the linear relations. -/
noncomputable def unmatched : Example := (PartialGraph.construct .linear).choose

theorem unmatched_linear : Linear unmatched.graph :=
  (PartialGraph.construct .linear).choose_spec.1 rfl

theorem unmatched_guarded : Guarded .linear unmatched.graph :=
  (PartialGraph.construct .linear).choose_spec.2

/-- A countable dense homogeneous graph admitting only increasing symmetries. -/
noncomputable def increasing (ch : continuum.{0} = ℵ₁) : Example :=
  (exists_increasing ch).choose

theorem increasing_cdh (ch : continuum.{0} = ℵ₁) :
    CountableDenseHomogeneousSpace (increasing ch).graph :=
  (exists_increasing ch).choose_spec.1

theorem increasing_oriented (ch : continuum.{0} = ℵ₁) :
    Oriented (increasing ch) :=
  (exists_increasing ch).choose_spec.2

end TopologyByExample.JonesGraph
