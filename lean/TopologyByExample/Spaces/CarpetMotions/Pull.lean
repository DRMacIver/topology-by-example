/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Generated
public import TopologyByExample.Theorems.OpenApproximation.Saturation

/-!
# Transporting a motion out of chart coordinates

Conjugation by an elementary homeomorphism preserves approximability and the
requirement to fix the exterior of the interior of the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMotions

open Metric CarpetPlane OpenApproximation

variable {B U : Set P} {g : P ≃ₜ P}

/-- Transport a continuous relation and its approximants back through a chart. -/
def pull (hg : Generated g) (D : Motion changes (g '' B)) : Motion changes B where
  value x := g ⁻¹' D.value (g x)
  closed := by
    convert D.closed.preimage
      ((g.continuous.comp continuous_fst).prodMk (g.continuous.comp continuous_snd)) using 1
    ext p
    simp only [mem_ofPred_eq, mem_preimage, comp_apply, g.injective.mem_set_image]
  lower := by
    rintro x hx U hU ⟨y, hy, hy'⟩
    obtain ⟨V, hV, hv, h⟩ := D.lower _ (mem_image_of_mem _ hx) (g '' U)
      (g.isOpenMap _ hU) ⟨g y, hy, mem_image_of_mem _ hy'⟩
    refine ⟨_, hV.preimage g.continuous, hv, ?_⟩
    intro z hz hz'
    obtain ⟨_, h₁, t, ht, rfl⟩ := h _ hz (mem_image_of_mem _ hz')
    exact ⟨t, h₁, ht⟩
  subset x hx y hy :=
    g.injective.mem_set_image.mp (D.subset _ (mem_image_of_mem _ hx) hy)
  nonempty x hx := ⟨x, D.refl _ (mem_image_of_mem _ hx)⟩
  refl x hx := D.refl _ (mem_image_of_mem _ hx)
  approx := by
    intro ι _ U V hu hv hh
    have h (i) : D.Hits (g '' U i) (g '' V i) := by
      obtain ⟨x, hx, hx', y, hy, hy'⟩ := hh i
      exact ⟨g x, mem_image_of_mem _ hx, mem_image_of_mem _ hx', g y, hy,
        mem_image_of_mem _ hy'⟩
    obtain ⟨l, hl, hs, hd, he⟩ := D.approx _ _ (fun i ↦ g.isOpenMap _ (hu i))
      (fun i ↦ g.isOpenMap _ (hv i)) h
    refine ⟨(g.trans l).trans g.symm, (hg.trans hl).trans hg.symm, ?_, ?_, ?_⟩
    · intro z hz
      have hn : g z ∉ interior (g '' B) := by
        rwa [← g.image_interior, g.injective.mem_set_image]
      exact (congrArg g.symm (hs _ hn)).trans (g.symm_apply_apply z)
    · intro z hz
      change g (g.symm (l (g z))) ∈ D.value (g z)
      rw [g.apply_symm_apply]
      exact hd _ (mem_image_of_mem _ hz)
    · intro i
      obtain ⟨_, hz, ⟨z, hzu, rfl⟩, y, hy, he'⟩ := he i
      refine ⟨z, g.injective.mem_set_image.mp hz, hzu, ?_⟩
      change g.symm (l (g z)) ∈ V i
      rwa [← he', g.symm_apply_apply]

theorem pull_within (hg : Generated g) {D : Motion changes (g '' B)} (hw : D.Within U) :
    (pull hg D).Within (g ⁻¹' U) := by
  intro x hx y hy
  exact (hw _ (mem_image_of_mem g hx) (g y) hy).imp_left (fun h ↦ g.injective h)

theorem within_mono {D : Motion changes B} {V : Set P} (hw : D.Within U) (hs : U ⊆ V) :
    D.Within V := fun x hx y hy ↦ (hw x hx y hy).imp_right fun h ↦ ⟨hs h.1, hs h.2⟩

end TopologyByExample.CarpetMotions
