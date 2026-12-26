/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Isolate

/-!
# From the coded basis to regularity of the chart

Each membership calculation in the row chart reduces to a
calculation on the value of the name in the original basis.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises CoherentTree CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Reading

variable (D : Reading V) {M : CTM.{u}} (E : Reading M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open SmallCompact Parts

variable {H₀ : Set ZFSet.{u}} {l d e l₀ : ZFSet.{u}}

/-- Every basic neighbourhood is indexed. -/
theorem basis_index (hb : B ∈ D.basis G) : ∃ i ∈ D.I, B = D.basic G i := by
  obtain ⟨i, he⟩ := ZFSet.mem_range.mp hb
  exact ⟨_, i.property, he.symm⟩

/-- Membership of a point name in a basic open. -/
theorem name_basic (hg : IsGeneric D.poset G) (hy : y ∈ D.codes)
    (hx : x ∈ D.X) (hv : Value G y x) (hi : i ∈ D.I) :
    D.chart.Member G y i ↔ x ∈ D.basic G i := by
  rw [D.member hg hy hx hv hi, basic, ZFSet.mem_sep, and_iff_right hx]

/-- Basis refinement passes to the names. -/
theorem refines (hg : IsGeneric D.poset G) (hb : BaseAt D.X (D.basis G)) :
    D.chart.RefinesOn G := by
  intro y hy i hi j hj h₁ h₂
  obtain ⟨x, hx, hv⟩ := D.value hg hy
  obtain ⟨U, hu, hxu, h₁, h₂⟩ := hb.2.2 _ (D.mem_basis hi) _ (D.mem_basis hj) x
    ((D.name_basic hg hy hx hv hi).mp h₁) ((D.name_basic hg hy hx hv hj).mp h₂)
  obtain ⟨k, hk, rfl⟩ := D.basis_index hu
  refine ⟨k, hk, (D.name_basic hg hy hx hv hk).mpr hxu, fun z hz hzk ↦ ?_⟩
  obtain ⟨t, ht, hv⟩ := D.value hg hz
  have h := (D.name_basic hg hz ht hv hk).mp hzk
  exact ⟨(D.name_basic hg hz ht hv hi).mpr (h₁ h), (D.name_basic hg hz ht hv hj).mpr (h₂ h)⟩

/-- The basic regularity test gives the open pairs needed for the chart. -/
theorem regular (h : ∀ G, IsGeneric E.poset G →
    BaseAt E.X (E.basis G) ∧ RegularAt E.X (E.basis G)) : E.chart.Regular := by
  intro G hg y hy
  obtain ⟨hb, hr⟩ := h G hg
  obtain ⟨x, hx, hv⟩ := E.value hg hy
  obtain ⟨U, hu, hxu⟩ := hb.2.1 _ hx
  obtain ⟨W, hw, hxw, hh⟩ := hr U hu x hxu
  obtain ⟨i, hi, rfl⟩ := E.basis_index hw
  obtain ⟨j, hj, rfl⟩ := E.basis_index hu
  refine ⟨i, hi, j, hj, (E.name_basic hg hy hx hv hi).mpr hxw, fun z hz ↦ ?_⟩
  obtain ⟨t, ht, hzt⟩ := E.value hg hz
  by_cases h : t ∈ E.basic G j
  · exact .inl ((E.name_basic hg hz ht hzt hj).mpr h)
  obtain ⟨O, ho, hto, hs⟩ := hh _ ht h
  obtain ⟨k, hk, rfl⟩ := E.basis_index ho
  refine .inr ⟨k, hk, (E.name_basic hg hz ht hzt hk).mpr hto, fun a ha h₁ h₂ ↦ ?_⟩
  obtain ⟨b, hb, hab⟩ := E.value hg ha
  exact hs _ ((E.name_basic hg ha hb hab hi).mp h₁) ((E.name_basic hg ha hb hab hk).mp h₂)

end Reading

end TopologyByExample.Forcing.LevelSelection
