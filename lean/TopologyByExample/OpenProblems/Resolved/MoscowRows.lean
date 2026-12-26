/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# The Moscow property and countable g-tightness

Translating the Gδ witness to an ω-deep set gives a Gδ patch in the
closure of the regular open set. Apply this to regularizations of opens.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

open Set Topology ArhangelskiiTkachenkoGroups2

/-- A topological group of countable g-tightness is Moscow. -/
public theorem moscow_of_g {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    (h : HasCountableGTightness G) : IsMoscowSpace G := by
  intro U hu x hx
  obtain ⟨A, ⟨P, hp, h1, hdeep⟩, ha⟩ := h (interior (closure U)) x
    interior_closure_idem.symm (closure_mono hu.subset_interior_closure hx)
  let e := Homeomorph.mulLeft x
  refine ⟨e.symm ⁻¹' P, hp.preimage e.symm.continuous, ?_, ?_⟩
  · change x⁻¹ * x ∈ P
    rwa [inv_mul_cancel]
  intro y hy
  have hsub : MapsTo (fun a ↦ a * e.symm y) A (closure U) :=
    fun a hA ↦ interior_subset (hdeep a hA _ hy)
  have hb := hsub.closure (continuous_id.mul continuous_const) ha
  change e (e.symm y) ∈ closure (closure U) at hb
  rwa [e.apply_symm_apply, closure_closure] at hb

/-- Transport a Moscow witness through a homeomorphism. -/
public theorem transfer_moscow {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hm : IsMoscowSpace X) : IsMoscowSpace Y := by
  intro U hu y hy
  have hp : e.symm y ∈ closure (e ⁻¹' U) := by
    rw [← e.preimage_closure]
    simpa only [mem_preimage, e.apply_symm_apply] using hy
  obtain ⟨V, hv, hm', hs⟩ := hm _ (hu.preimage e.continuous) _ hp
  refine ⟨e.symm ⁻¹' V, hv.preimage e.symm.continuous, hm', fun z hz ↦ ?_⟩
  have ht := hs hz
  rw [← e.preimage_closure] at ht
  simpa only [mem_preimage, e.apply_symm_apply] using ht

/-- A negative answer for Moscow squares also rules out countable g-tightness. -/
public theorem no_g (hn : ¬ CountablyTightGroupSquareMoscow) :
    ¬ CountablyTightGroupSquareCountableGTightness :=
  fun h ↦ hn fun G _ _ hg ht hc ↦ moscow_of_g (h G hg ht hc)

/-- Two identical factors suffice to answer the arbitrary-product question. -/
public theorem no_product (hn : ¬ CountablyTightGroupSquareMoscow) :
    ¬ RecentProgress2.ArhangelskiiProductCountablyTightGroupsMoscow :=
  fun h ↦ hn fun G _ _ hg ht hc ↦ transfer_moscow Homeomorph.finTwoArrow
    (h (Fin 2) (fun _ ↦ G) fun _ ↦ ⟨hg, ht, hc⟩)

end TopologyByExample.OpenProblems.Resolved.Amplifier
