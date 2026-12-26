/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Constructions

/-!
# Separating open sets in a separable product

A countable initial segment of the coordinates suffices to separate any two disjoint
open sets of a separable product indexed by the countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.PengWuPowers

variable {Y : Type*} [TopologicalSpace Y]

/-- Restrict a function to an initial segment. -/
def cut (γ : OmegaOne) (f : OmegaOne → Y) : Iic γ → Y := fun i ↦ f i.val

theorem continuous_cut (γ : OmegaOne) : Continuous (cut (Y := Y) γ) :=
  continuous_pi fun i ↦ continuous_apply i.val

theorem open_cut (γ : OmegaOne) : IsOpenMap (cut (Y := Y) γ) := by
  intro U hU
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  let f (y : Iic γ → Y) (a : OmegaOne) := if h : a ≤ γ then y ⟨a, h⟩ else x a
  have hc : Continuous f := by
    refine continuous_pi fun a ↦ ?_
    by_cases ha : a ≤ γ
    · simpa only [f, ha, ↓reduceDIte] using (continuous_apply (A := fun _ : Iic γ ↦ Y) ⟨a, ha⟩)
    · simp only [f, ha, ↓reduceDIte]
      exact continuous_const
  have he : f (cut γ x) = x := by
    funext a
    unfold f cut
    split <;> rfl
  have hm : cut γ x ∈ f ⁻¹' U := show f (cut γ x) ∈ U by rwa [he]
  refine Filter.mem_of_superset ((hU.preimage hc).mem_nhds hm) fun y hy ↦ ⟨f y, hy, ?_⟩
  funext a
  simp [cut, f, show a.val ≤ γ from a.property]

theorem disjoint_cuts [SeparableSpace (OmegaOne → Y)] {U V : Set (OmegaOne → Y)}
    (hu : IsOpen U) (hv : IsOpen V) (hd : Disjoint U V) :
    ∃ γ, Disjoint (cut γ '' U) (cut γ '' V) := by
  obtain ⟨D, hc, hD⟩ := exists_countable_dense (OmegaOne → Y)
  have small (x) (hx : x ∈ D ∩ U) :
      ∃ γ : OmegaOne, ∀ y, cut γ y = cut γ x → y ∈ U := by
    obtain ⟨s, W, hw, hs⟩ := isOpen_pi_iff.mp hu x hx.2
    refine ⟨s.sup id, fun y hy ↦ hs ?_⟩
    intro a ha
    have he : y a = x a := congrFun hy ⟨a, Finset.le_sup (f := id) ha⟩
    rw [he]
    exact (hw _ ha).2
  choose! g hg using small
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hc.image g)
  refine ⟨γ, disjoint_left.mpr ?_⟩
  rintro _ ⟨x, hx, rfl⟩ h
  have ho := hu.inter (((open_cut γ) V hv).preimage (continuous_cut γ))
  obtain ⟨z, ⟨hz, y, hy, he⟩, hzd⟩ := hD.inter_open_nonempty _ ho ⟨x, hx, h⟩
  apply disjoint_left.mp hd (hg z ⟨hzd, hz⟩ y _) hy
  funext a
  exact congrFun he ⟨a.val, a.property.trans (hγ (mem_image_of_mem g hzd))⟩

end TopologyByExample.PengWuPowers
