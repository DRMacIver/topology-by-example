/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.Closure
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Recovering the regular ground of a modified layered space

When the labels have joins and the original space is extremally
disconnected, all continuous maps to regular spaces are already
continuous for the original topology. Hence homeomorphisms of
the modification act by homeomorphisms on the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

open Sapirovskii CountableModification Cardinals

variable {X P : Type} [TopologicalSpace X] {ℓ : X → P}
variable [SemilatticeSup P] [Spread ℓ] [T1Space X] [RegularSpace X] [PerfectSpace X]
  [CountablePiWeight X]

variable [ExtremallyDisconnected X]

/-- Continuous maps to regular spaces do not change under these two refinements. -/
theorem continuous_iff {Y : Type} [TopologicalSpace Y] [RegularSpace Y]
    {f : Modified ℓ → Y} : Continuous f ↔ Continuous (f ∘ tag ℓ) := by
  constructor
  · intro hf
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨C,hc,he,hs⟩ := exists_mem_nhds_isClosed_subset
      (hu.mem_nhds (show f (tag ℓ x) ∈ U from hx))
    let V := f ⁻¹' interior C
    have hv : IsOpen V := isOpen_interior.preimage hf
    have hx' : tag ℓ x ∈ closure V := subset_closure (mem_interior_iff_mem_nhds.mpr hc)
    rw [closure_eq hv] at hx'
    have hm : closure V ⊆ f ⁻¹' C :=
      closure_minimal (preimage_mono interior_subset) (he.preimage hf)
    rw [closure_eq hv] at hm
    refine mem_of_superset ((ExtremallyDisconnected.open_closure _
      (region_open V)).mem_nhds (show x ∈ closure (region V) from hx')) fun y hy ↦ ?_
    exact hs (hm (show tag ℓ y ∈ (tag ℓ).symm ⁻¹' closure (region V) from hy))
  intro h
  exact h.comp continuous_forget

/-- Rigidity of the extremally disconnected ground passes to the modification. -/
theorem rigid [hr : RigidSpace X] : RigidSpace (Modified ℓ) := by
  have lift (e : Modified ℓ ≃ₜ Modified ℓ) :
      Continuous (fun x ↦ (tag ℓ).symm (e (tag ℓ x))) :=
    continuous_iff.mp (continuous_forget.comp e.continuous)
  constructor
  intro e
  let h : X ≃ₜ X :=
    ⟨(tag ℓ).trans (e.toEquiv.trans (tag ℓ).symm),lift e,lift e.symm⟩
  refine Homeomorph.ext fun z ↦ (tag ℓ).symm.injective ?_
  exact congrArg (fun f : X ≃ₜ X ↦ f ((tag ℓ).symm z)) (hr.out h)

end TopologyByExample.SpreadClosure
