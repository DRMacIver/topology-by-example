/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.UniformCollapse

/-!
# Recovering the original base point after contraction

Change the coordinates of the base by a homeomorphism. The collapse
then contracts the fibres over a copy of the lower face, without
changing the other base parameters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable (X F : Type*) [TopologicalSpace X] [TopologicalSpace F]

/-- A near-homeomorphism through which the original projection factors. -/
structure FibreMap where
  /-- The near-homeomorphism contracting the prescribed fibres. -/
  g : X × F → X × F
  near : IsNearHomeomorphism g
  cont : Continuous g
  /-- Recover the original base point from the image. -/
  ρ : X × F → X
  contρ : Continuous ρ
  recover : ∀ p, ρ (g p) = p.1

variable {X F}

namespace FibreMap

/-- Change the output coordinates and adjust the recovery map. -/
def post (h : FibreMap X F) (e : X × F ≃ₜ X × F) : FibreMap X F where
  g := e ∘ h.g
  near := by
    intro U ho hd
    obtain ⟨d, hm⟩ := h.near _ (ho.preimage (e.prodCongr e).continuous) fun p ↦ hd (e p)
    exact ⟨d.trans e, hm⟩
  cont := e.continuous.comp h.cont
  ρ := h.ρ ∘ e.symm
  contρ := h.contρ.comp e.symm.continuous
  recover := by simp [h.recover]

variable {Z E : Type*} [MetricSpace Z] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Carry the collapse across a parametrization of the base. -/
def fold (e : Z × I ≃ₜ X) : FibreMap X (Disk E) :=
  let a := e.prodCongr (Homeomorph.refl (Disk E))
  let hd : ∀ z : Z, 0 ≤ (0 : Z → ℝ) z := fun _ ↦ le_rfl
  { g := a ∘ Wedge.compress hd 0 ∘ a.symm
    near := by
      intro U ho hu
      obtain ⟨d, hm⟩ := Wedge.near_compress hd continuous_const _
        (ho.preimage (a.prodCongr a).continuous) fun p ↦ hu (a p)
      exact ⟨(a.symm.trans d).trans a, fun p ↦ hm (a.symm p)⟩
    cont := a.continuous.comp ((Wedge.continuous_compress hd continuous_const
      continuous_const).comp a.symm.continuous)
    ρ := e ∘ Wedge.recover hd 0 ∘ a.symm
    contρ := e.continuous.comp ((Wedge.continuous_recover hd continuous_const
      continuous_const).comp a.symm.continuous)
    recover := by
      intro p
      simp only [Function.comp_apply, a.symm_apply_apply, Wedge.recover_compress]
      exact e.apply_symm_apply _ }

theorem fold_contracts (e : Z × I ≃ₜ X) (z : Z) :
    Contracts (fold e).g (e (z, 0)) (e (z, 0), centre E) := by
  intro V hv
  let a := e.prodCongr (Homeomorph.refl (Disk E))
  have hm := Wedge.contracts (d := (0 : Z → ℝ)) (E := E) (fun _ ↦ le_rfl)
    continuous_const (z₀ := z) rfl _
    (a.continuous.continuousAt.preimage_mem_nhds hv)
  have h := e.symm.continuous.tendsto (e (z, 0))
  rw [e.symm_apply_apply] at h
  exact h.eventually hm

/-- The original and new base points agree in their horizontal coordinate. -/
theorem fold_fst (e : Z × I ≃ₜ X) (p : X × Disk E) :
    (e.symm ((fold e).g p).1).1 = (e.symm p.1).1 := by
  change (e.symm (e _)).1 = _
  rw [e.symm_apply_apply]
  rfl

end FibreMap

end TopologyByExample.Banach.Shrinking
