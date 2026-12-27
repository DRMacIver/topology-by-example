/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Generated

/-!
# Plane maps with a dense set of elementary germs

A map on an open region need only have elementary germs on a dense open subset for
subsequent localization. This accommodates changes of the maximum-norm radius, where
the diagonals separate the four elementary charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

/-- Agreement with an elementary plane map throughout some neighbourhood. -/
def SimpleAt (f : P → P) (x : P) : Prop := ∃ g : P ≃ₜ P, Generated g ∧ f =ᶠ[𝓝 x] g

/-- Every nonempty open subset of the region contains an elementary germ. -/
def RegularOn (f : P → P) (S : Set P) : Prop :=
  ∀ U : Set P, IsOpen U → U.Nonempty → U ⊆ S → ∃ x ∈ U, SimpleAt f x

/-- A plane homeomorphism with a dense open set of elementary germs. -/
def Regular (g : P ≃ₜ P) : Prop := RegularOn g univ

variable {f h : P → P} {g k : P ≃ₜ P} {S T U : Set P} {x : P}

theorem SimpleAt.comp (hh : SimpleAt h (f x)) (hf : SimpleAt f x) : SimpleAt (h ∘ f) x := by
  obtain ⟨g, hg, eg⟩ := hf
  obtain ⟨k, hk, ek⟩ := hh
  rw [eg.eq_of_nhds] at ek
  refine ⟨g.trans k, hg.trans hk, ?_⟩
  filter_upwards [eg, g.continuous.continuousAt.eventually ek] with z hz hz'
  exact (congrArg h hz).trans hz'

theorem SimpleAt.inverse (hg : SimpleAt g x) : SimpleAt g.symm (g x) := by
  obtain ⟨k, hk, h⟩ := hg
  refine ⟨k.symm, hk.symm, ?_⟩
  have he : Tendsto g.symm (𝓝 (g x)) (𝓝 x) := by
    simpa using g.symm.continuous.tendsto (g x)
  filter_upwards [he.eventually h] with z hz
  exact k.injective (hz.symm.trans ((g.apply_symm_apply z).trans (k.apply_symm_apply z).symm))

theorem RegularOn.patch (hf : RegularOn f S) (hu : IsOpen U) (hne : U.Nonempty) (h : U ⊆ S) :
    ∃ V : Set P, IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧ ∃ g : P ≃ₜ P, Generated g ∧ EqOn f g V := by
  obtain ⟨x, hx, g, hg, eg⟩ := hf U hu hne h
  obtain ⟨V, hv, hv', hxv⟩ := mem_nhds_iff.mp (eg.and (hu.mem_nhds hx))
  exact ⟨V, hv', ⟨x, hxv⟩, fun _ hz ↦ (hv hz).2, g, hg, fun _ hz ↦ (hv hz).1⟩

theorem RegularOn.comp (hh : RegularOn h T) (hf : RegularOn f S) (hm : MapsTo f S T) :
    RegularOn (h ∘ f) S := by
  intro U hu hne hs
  obtain ⟨V, hv, hv', hvu, g, hg, e⟩ := hf.patch hu hne hs
  have hsub : g '' V ⊆ T := by
    rintro _ ⟨x, hx, rfl⟩
    exact e hx ▸ hm (hs (hvu hx))
  obtain ⟨_, ⟨x, hx, rfl⟩, hx'⟩ := hh _ (g.isOpenMap _ hv) (hv'.image _) hsub
  rw [← e hx] at hx'
  exact ⟨x, hvu hx, hx'.comp ⟨g, hg, e.eventuallyEq_of_mem (hv.mem_nhds hx)⟩⟩

theorem RegularOn.mono (hf : RegularOn f S) (h : T ⊆ S) : RegularOn f T :=
  fun U hu hn ht ↦ hf U hu hn (ht.trans h)

theorem Generated.regular (hg : Generated g) : Regular g := by
  rintro _ _ ⟨x, hx⟩ _
  exact ⟨x, hx, g, hg, EventuallyEq.rfl⟩

theorem Regular.trans (hg : Regular g) (hk : Regular k) : Regular (g.trans k) :=
  RegularOn.comp (h := k) (f := g) hk hg (mapsTo_univ _ _)

theorem Regular.symm (hg : Regular g) : Regular g.symm := by
  intro U hu hn _
  obtain ⟨x, hx, hx'⟩ := hg _ (hu.preimage g.continuous)
    (hn.preimage g.surjective) (subset_univ _)
  exact ⟨g x, hx, hx'.inverse⟩

end TopologyByExample.CarpetPlane
