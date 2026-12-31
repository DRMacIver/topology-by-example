/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileUryFactor
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Minimality of the isometry group of the unbounded Urysohn space

A coarser Hausdorff group topology on the full isometry group is the
pointwise topology. The separation argument uses both universality for
finite spaces and the extension of finite partial isometries.

The result is due to Z. Ghadernezhad and J. de la Nuez González (arXiv:1909.03136v3,
Theorem C), who prove total minimality.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.UrysohnIsometries

@[expose] public noncomputable section

open RecentProgress3Part1

variable {U G : Type} [MetricSpace U] [Group G]


private theorem back {X Y : Type} [Group X] [Group Y] [TopologicalSpace X] [TopologicalSpace Y]
    [IsTopologicalGroup X] [IsTopologicalGroup Y] (f : X →* Y) (p : Y → U → U)
    (hi : IsInducing p) (h : Tendsto (p ∘ f) (𝓝 1) (𝓝 (p (f 1)))) : Continuous f :=
  continuous_of_continuousAt_one f (hi.tendsto_nhds_iff.mpr h)

/-- Any realization of the full isometry group with its pointwise topology
is a minimal topological group. -/
theorem Model.minimal (M : Model U G) [t : TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] (hi : IsInducing M.act) : IsMinimalGroup G := by
  have heq := hi.eq_induced
  refine ⟨inferInstance, inferInstance, fun s hle hs ht ↦ le_antisymm ?_ hle⟩
  have h : TopologicalSpace.induced M.act inferInstance ≤ s := heq.symm.le.trans hle
  have ha := M.at_one (t := s) h
  have hc : Continuous[s, t] (MonoidHom.id G) :=
    @back U _ G G _ _ s t hs _ _ M.act hi ha
  exact continuous_id_iff_le.mp hc

/-- The isometry group of the Urysohn universal separable metric space
with the topology of pointwise convergence is minimal. -/
theorem op0475 : IsometryGroupUrysohnSpaceIsMinimal := by
  intro U _ hu G _ _ e hg h₁ hm
  have := e.symm.t2Space
  let M : Model U G :=
    { univ := hu
      act := fun g ↦ (e g).val
      iso := fun g ↦ (e g).property.2
      one := h₁
      mul := hm
      full := fun f hf hi ↦ ⟨e.symm ⟨f, hf, hi⟩, by rw [e.apply_symm_apply]⟩ }
  apply M.minimal
  change IsInducing (Subtype.val ∘ e)
  have hsub : IsInducing (Subtype.val : {φ : U → U // Bijective φ ∧ Isometry φ} → U → U) :=
    ⟨rfl⟩
  exact hsub.comp e.isInducing

assert_standard_axioms op0475

end

end TopologyByExample.OpenProblems.Resolved.UrysohnIsometries
