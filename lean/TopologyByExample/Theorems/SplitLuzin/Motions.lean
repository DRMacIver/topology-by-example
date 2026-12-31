/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Supported homeomorphisms detect density through regular open sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

variable {X : Type*} [TopologicalSpace X] {D : Set X}
  (hD : ∀ V : Set X, IsOpen V → V.Nonempty → (D ∩ interior (closure V)).Nonempty)

include hD

theorem dense_of_semiregular [SemiregularSpace X] : Dense D := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hs⟩ :=
    SemiregularSpace.isTopologicalBasis.mem_nhds_iff.mp (hu.mem_nhds hx)
  have hr : IsRegularOpen V := hv
  obtain ⟨d, hd, h⟩ := hD V hr.isOpen ⟨x, hxv⟩
  exact ⟨d, hs ((isRegularOpen_iff.mp hr).subset h), hd⟩

variable [T2Space X]

/-- A homeomorphism of a Hausdorff space is determined by its values
on any set meeting every nonempty regular open set. -/
theorem fixes_all (e : X ≃ₜ X) (he : ∀ d ∈ D, e d = d) (x : X) : e x = x := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (Ne.symm hn)
  let W := U ∩ e ⁻¹' V
  obtain ⟨d, hm, h⟩ := hD W (hu.inter (hv.preimage e.continuous)) ⟨x, hx, hy⟩
  let R := interior (closure W)
  have hr : IsOpen (e ⁻¹' R) := isOpen_interior.preimage e.continuous
  have h' : d ∈ e ⁻¹' R := by
    change e d ∈ R
    rwa [he d hm]
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (interior_subset h) _ hr h'
  exact disjoint_left.mp (hd.closure_left hv)
    (closure_mono (show W ⊆ U from inter_subset_left) (interior_subset hz)) hz'.2

/-- In a strongly locally homogeneous Hausdorff space, the regular
open sets test density, with no regularity assumption. -/
theorem dense_of_supported [StronglyLocallyHomogeneousSpace X] : Dense D := by
  refine dense_iff_inter_open.mpr ?_
  rintro W hw ⟨x, hx⟩
  by_contra hn
  obtain ⟨U, hu, hy, hs, he⟩ := StronglyLocallyHomogeneousSpace.out x W hw hx
  have hU : U = {x} := by
    apply Subset.antisymm _ (singleton_subset_iff.mpr hy)
    intro y hm
    obtain ⟨e, hf, hfix⟩ := he y hm x hy
    exact (fixes_all hD e (fun d hd ↦ hfix d (fun h ↦ hn ⟨d, hs h, hd⟩)) y).symm.trans hf
  obtain ⟨d, hd, hm⟩ := hD U hu ⟨x, hy⟩
  have hc : IsClosed U := by rw [hU]; exact isClosed_singleton
  rw [hc.closure_eq, hu.interior_eq] at hm
  exact hn ⟨d, hs hm, hd⟩

end TopologyByExample.SplitLuzin
