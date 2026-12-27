/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinProductSize
public import TopologyByExample.Spaces.BernsteinProductPoints
public import TopologyByExample.Spaces.BernsteinProductDensity
public import TopologyByExample.Spaces.BernsteinProductTransitivity
public import TopologyByExample.Spaces.BernsteinProductSupport
public import TopologyByExample.Spaces.CDHBernsteinCompact

/-!
# Compact sets in products of incomparable Bernstein groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BernsteinCross

open BernsteinAction

variable (A : Set Index)

theorem preconnected : PreconnectedSpace (Product A) :=
  (product_connected A).toPreconnectedSpace

theorem hausdorff : T2Space (Product A) := inferInstance

theorem inhabited_product : Nonempty (Product A) := ⟨0⟩

theorem punctiform : PunctiformSpace (Product A) := by
  constructor
  intro K hk hp x hx y hy
  funext i
  have := (bernstein i.val).punctiform
  exact PunctiformSpace.out _ (hk.image (continuous_apply i))
    (hp.image _ (continuous_apply i).continuousOn) (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

theorem full_above (h : #A = 2 ^ 𝔠) : 𝔠 < #A :=
  (cantor _).trans_eq h.symm

variable [Nonempty A]

theorem nowhere_compact : NowhereLocallyCompactSpace (Product A) := by
  obtain ⟨i⟩ : Nonempty A := inferInstance
  have : PerfectSpace Plane := perfectSpace_of_module ℝ Plane
  have := (bernstein i.val).nowhere_compact
  constructor
  intro K hk
  apply not_nonempty_iff_eq_empty.mp
  intro hn
  have h := (hn.image _).mono ((isOpenMap_eval i).image_interior_subset K)
  rw [NowhereLocallyCompactSpace.out _ (hk.image (continuous_apply i))] at h
  exact not_nonempty_empty h

theorem not_compact : ¬CompactSpace (Product A) := by
  intro hc
  have := nowhere_compact A
  have h := NowhereLocallyCompactSpace.out (univ : Set (Product A)) isCompact_univ
  rw [interior_univ] at h
  exact univ_nonempty.ne_empty h

end TopologyByExample.BernsteinCross
