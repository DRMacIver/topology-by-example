/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.CozeroImages
public import TopologyByExample.Theorems.StarUltrafilters.Extension

/-!
# Cozero images of the first projection under full small projections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {X Y K J : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace K] {e : X → K × (J → Bool)} {κ θ : Cardinal.{0}}

/-- The first coordinate sends every cozero set to a cozero set.
The range need only be dense along each fibre once the given real
function extends to the full product. -/
theorem Full.cozero_image [CompactSpace K] [T2Space K]
    (h : Full e κ) (hi : IsInducing e) (hk : ℵ₀ ≤ κ) (hc : #K ≤ κ)
    {U : Set X} (hu : IsCozero U) : IsCozero ((fun x ↦ (e x).1) '' U) := by
  obtain ⟨f, hf, hv⟩ := hu
  obtain ⟨g, hg, he, -⟩ := h.extend_second_countable hi hk hc hf
  let V := (g ⁻¹' {0})ᶜ
  have hV : IsCozero V := ⟨_, hg, (compl_compl _).symm⟩
  have ha : e ⁻¹' V = U := by
    unfold V
    rw [preimage_compl, ← preimage_comp, he, hv, compl_compl]
  suffices (fun x ↦ (e x).1) '' U = Prod.fst '' V by rw [this]; exact project_cozero hV
  rw [← ha]
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨e x, hx, rfl⟩
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨F, hf, hw⟩ := window hV.isOpen hy
  obtain ⟨x, hx, hx'⟩ := h y.1 _ ((le_aleph0_iff_set_countable.mpr hf.countable).trans hk) y.2
  exact ⟨x, hw _ hx hx', hx⟩

theorem Full.complemented [CompactSpace K] [T2Space K] [CozeroComplementedSpace X]
    (h : Full e κ) (hi : IsInducing e) (hk : ℵ₀ ≤ κ) (hc : #K ≤ κ) :
    CozeroComplementedSpace K := by
  refine complemented_image hi.continuous.fst ?_ (fun _ ↦ h.cozero_image hi hk hc)
  intro k
  obtain ⟨x, hx, -⟩ := h k ∅
    ((le_aleph0_iff_set_countable.mpr countable_empty).trans hk) (fun _ ↦ false)
  exact ⟨x, hx⟩

end

end TopologyByExample.StarUltrafilters
