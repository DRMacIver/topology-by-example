/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneContacts.Frame
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Applying a three-dimensional displacement in an affine frame

Apply the displacement in ordinary Cartesian coordinates and
return to the cylinder. The deformation still uses only finitely
many affine formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation

open Cancellation

variable {K D O : Set (E 2)} {a b : V 2} {ε : ℝ}

/-- The disjunction step in the sweep coordinates. -/
theorem DustAvoidance.avoid (h : DustAvoidance) (J : E 2 ≃ₜ E 2)
    (hd : Sparse D) (hk : IsCompact K) (hne : a ≠ b) (hs : K ⊆ base 2 '' segment ℝ a b)
    (ho : IsOpen O) (hu : K ⊆ O) (hε : 0 < ε) :
    ∃ g : E 2 ≃ₜ E 2, Inside g O ∧ (∀ z, dist (g z) z < ε) ∧ Rules univ g ∧
      Disjoint (g '' K) (J '' D) := by
  obtain ⟨W, hw, hw', huc, hline⟩ := source_frame hne hs
  obtain ⟨δ, hδ, hmod⟩ := Metric.uniformContinuous_iff.mp huc ε hε
  obtain ⟨hd', hp, hr⟩ := hd.coordinates
  let F := (planeFrame.toHomeomorph.trans J).trans W
  obtain ⟨g, ⟨T, ht, hT, hg⟩, hg', ⟨A, ha, hf⟩, hdis⟩ :=
    h F hd' hp hr (hk.image W.continuous) hline (W.isOpenMap O ho) (image_mono hu) hδ
  have ht' : W.symm '' T ⊆ O := by
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨x, hx, rfl⟩ := hT hz
    rwa [W.symm_apply_apply]
  have hr' : Rules univ g := by
    let toRule (p : (V 3 →L[ℝ] V 3) × V 3) := (p.1.toLinearMap, p.2)
    refine ⟨_, ha.image toRule, fun x _ ↦ ?_⟩
    obtain ⟨p, hpa, he⟩ := hf x
    exact ⟨_, mem_image_of_mem _ hpa, he⟩
  let G := (W.trans g).trans W.symm
  have he (z) : W (G z) = g (W z) := W.apply_symm_apply _
  refine ⟨G, ⟨_, ht', ht.image W.symm.continuous, fun z hz ↦ ?_⟩, fun z ↦ ?_,
    hw'.after (hr'.after hw), ?_⟩
  · have hn : W z ∉ T := fun h ↦ hz ⟨_, h, W.symm_apply_apply z⟩
    exact W.injective ((he z).trans (hg _ hn))
  · have ht'' := hmod (hg' (W z))
    rw [W.symm_apply_apply] at ht''
    exact ht''
  rw [disjoint_left]
  rintro _ ⟨z, hz, rfl⟩ ⟨y, hy, hy'⟩
  apply Set.disjoint_left.mp hdis (mem_image_of_mem g (mem_image_of_mem W hz))
  refine ⟨_, mem_image_of_mem _ hy, ?_⟩
  change W (J (planeFrame (planeFrame.symm y))) = g (W z)
  rw [planeFrame.apply_symm_apply, hy', he]

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
