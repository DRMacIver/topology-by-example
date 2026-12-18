/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin062
import Mathlib.Tactic.TypeStar

/-!
# Isolated points and closed discrete kernels

In a separable scattered space the isolated points form a countable dense set.
Countable dense homogeneity forces this set to contain every point. In a locally
countable D-space, a closed discrete kernel for countable open neighbourhoods
must have at least continuum size if the space does.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Countable dense homogeneity forces a separable scattered space to be discrete. -/
theorem discrete_of_separable_scattered_cdh [SeparableSpace X] [ScatteredSpace X]
    [CountableDenseHomogeneousSpace X] : DiscreteTopology X := by
  let I := {x : X | IsOpen ({x} : Set X)}
  have hd : Dense I := by
    refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
    obtain ⟨x, hx, V, hv, hs⟩ := ScatteredSpace.exists_isolated hn
    refine ⟨x, hx, isOpen_iff_mem_nhds.mpr ?_⟩
    rintro _ rfl
    exact mem_of_superset (inter_mem hv (ho.mem_nhds hx)) hs
  obtain ⟨D, hc, hD⟩ := exists_countable_dense X
  have hi : I.Countable := by
    refine hc.mono fun x hx ↦ ?_
    obtain ⟨y, rfl, hy⟩ := hD.inter_open_nonempty _ hx (singleton_nonempty x)
    exact hy
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out I (insert x I) hi hd
    (hi.insert x) (hd.mono (subset_insert x I))
  have hx : x ∈ e '' I := he.symm ▸ mem_insert x I
  obtain ⟨y, hy, rfl⟩ := hx
  simpa only [image_singleton] using e.isOpenMap _ hy

/-- A locally countable D-space of at least continuum size has a closed discrete
subset of at least continuum size. -/
theorem closedDiscreteContinuum_of_vanDouwenD_locallyCountable (h : VanDouwenDSpace X)
    [LocallyCountableSpace X] (hX : ¬ #X < 𝔠) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  choose N hn hc using fun x : X ↦ LocallyCountableSpace.out x
  obtain ⟨D, hcl, hd, hcov⟩ := h (fun x ↦ interior (N x))
    fun x ↦ ⟨mem_interior_iff_mem_nhds.mpr (hn x), isOpen_interior⟩
  refine ⟨D, hcl, hd, le_of_not_gt fun hD ↦ hX ?_⟩
  rw [← mk_univ, ← hcov]
  refine (mk_biUnion_le _ _).trans_lt (mul_lt_of_lt aleph0_le_continuum hD ?_)
  refine lt_of_le_of_lt (ciSup_le' fun d : D ↦ ?_) aleph0_lt_continuum
  exact le_aleph0_iff_set_countable.mpr ((hc d.val).mono interior_subset)

end TopologyByExample
