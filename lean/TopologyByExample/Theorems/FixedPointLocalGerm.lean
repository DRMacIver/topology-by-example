/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Local realisations of a germ by homeomorphisms

A map at a point is locally realisable if a homeomorphism supported
in any prescribed neighbourhood agrees with it near that point.
This condition depends only on the germ and is preserved by a
change of ambient coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample.FixedPointIndex

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The germ of h at o can be realised by a homeomorphism supported
in an arbitrarily small neighbourhood of o. -/
@[expose] def CanLocalize (h : X → X) (o : X) : Prop :=
  ∀ U ∈ 𝓝 o, ∃ g : X ≃ₜ X, (∀ x, x ∉ U → g x = x) ∧ g =ᶠ[𝓝 o] h

namespace CanLocalize

variable {h k : X → X} {o : X}

theorem congr (hc : CanLocalize h o) (hk : h =ᶠ[𝓝 o] k) : CanLocalize k o := by
  intro U hu
  obtain ⟨g, hg, heq⟩ := hc _ hu
  exact ⟨g, hg, heq.trans hk⟩

theorem fixed [T1Space X] (hc : CanLocalize h o) : h o = o := by
  by_contra hne
  obtain ⟨g, hg, heq⟩ := hc _ (isClosed_singleton.isOpen_compl.mem_nhds
    (show o ∈ ({h o} : Set X)ᶜ from Ne.symm hne))
  exact hne (g.injective ((hg (h o) (not_not.mpr rfl)).trans heq.eq_of_nhds.symm))

/-- A homeomorphism transports the local realisations and their
support conditions. -/
theorem conjugate (hc : CanLocalize h o) (e : X ≃ₜ Y) :
    CanLocalize (e ∘ h ∘ e.symm) (e o) := by
  intro U hu
  obtain ⟨g, hg, heq⟩ := hc _ (e.continuous.continuousAt.preimage_mem_nhds hu)
  refine ⟨(e.symm.trans g).trans e, fun y hy ↦ ?_, ?_⟩
  · have h : e.symm y ∉ e ⁻¹' U := fun h ↦ hy ((e.apply_symm_apply y) ▸
      (show e (e.symm y) ∈ U from h))
    exact (congrArg e (hg _ h)).trans (e.apply_symm_apply y)
  have ht : Tendsto e.symm (𝓝 (e o)) (𝓝 o) := by
    simpa only [Homeomorph.symm_apply_apply] using
      (e.symm.continuous.tendsto (e o))
  exact (heq.comp_tendsto ht).mono (fun _ h ↦ congrArg e h)

end CanLocalize

end TopologyByExample.FixedPointIndex
