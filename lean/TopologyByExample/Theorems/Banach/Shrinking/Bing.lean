/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Limit
public import TopologyByExample.Theorems.Banach.Shrinking.Diagonal

/-!
# Bing's shrinking criterion for maps of complete metric spaces

For a map with dense image it suffices to shrink the inverse images
of neighbourhoods of individual points. The shrinking maps themselves
need only be approximable by homeomorphisms. This is the sufficient
direction of H. Toruńczyk, *Characterizing Hilbert space topology*,
Theorem 1.5.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology Function Metric

namespace TopologyByExample.Banach.Shrinking

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y] {p : X → Y}

/-- The map `h` makes all inverse images locally small for `V`. -/
def Shrinks (p : X → Y) (h : X → X) (V : Set (X × X)) : Prop :=
  ∀ y, ∃ W ∈ 𝓝 y, ∀ a b, p a ∈ W → p b ∈ W → (h a, h b) ∈ V

/-- The two simultaneous controls needed in the shrinking criterion. -/
def CanShrink (p : X → Y) : Prop :=
  ∀ U : Set (Y × Y), IsOpen U → (∀ y, (y, y) ∈ U) →
    ∀ V : Set (X × X), IsOpen V → (∀ x, (x, x) ∈ V) →
      ∃ g : X → X, IsNearHomeomorphism g ∧
        (∀ x, (p x, p (g x)) ∈ U) ∧ Shrinks p g V

/-- A shrinking that is itself a near-homeomorphism may be replaced
by an actual homeomorphism, with control on both errors. -/
theorem exists_shrinking_homeomorph (hp : Continuous p)
    (h : CanShrink p)
    {U : Set (Y × Y)} (ho : IsOpen U) (hd : ∀ y, (y, y) ∈ U)
    {V : Set (X × X)} (hv : IsOpen V) (he : ∀ x, (x, x) ∈ V) :
    ∃ e : X ≃ₜ X, (∀ x, (p x, p (e x)) ∈ U) ∧ Shrinks p e V := by
  obtain ⟨U', hu, hd', ha⟩ := refine_two ho hd
  obtain ⟨V', hv', he', hb⟩ := refine_three hv he
  obtain ⟨g, hg, hh, hs⟩ := h U' hu hd' V' hv' he'
  obtain ⟨e, hm⟩ := hg (V' ∩ Prod.map p p ⁻¹' U')
    (hv'.inter (hu.preimage (hp.prodMap hp))) fun x ↦ ⟨he' _, hd' _⟩
  refine ⟨e, fun x ↦ ha (hh x) (hm x).2, fun y ↦ ?_⟩
  obtain ⟨W, hw, hW⟩ := hs y
  exact ⟨W, hw, fun a b h₁ h₂ ↦ hb (hW a b h₁ h₂) (hm a).1 (hm b).1⟩

/-- The class of maps obtained from `p` by a change of coordinates
in its domain. -/
def Orbit (p : X → Y) (f : X → Y) : Prop := ∃ e : X ≃ₜ X, f = p ∘ e

theorem CanShrink.canApproximate (h : CanShrink p) (hp : Continuous p) :
    CanApproximate (Orbit p) := by
  rintro f ⟨d, rfl⟩ U ho hd ε hε
  let V := {w : X × X | dist (d.symm w.1) (d.symm w.2) < ε}
  have hv : IsOpen V := isOpen_lt ((d.symm.continuous.comp continuous_fst).dist
    (d.symm.continuous.comp continuous_snd)) continuous_const
  obtain ⟨e, he, hs⟩ := exists_shrinking_homeomorph hp h (ho.preimage continuous_swap)
    (fun y ↦ hd y) hv fun x ↦ by simpa [V] using hε
  refine ⟨p ∘ d.trans e.symm, ⟨_, rfl⟩, hp.comp (d.trans e.symm).continuous,
    fun x ↦ ?_, fun y ↦ ?_⟩
  · have hx := he (e.symm (d x))
    rw [e.apply_symm_apply] at hx
    exact hx
  obtain ⟨W, hw, hh⟩ := hs y
  refine ⟨W, hw, fun a b ha hb ↦ ?_⟩
  have hab : (e (e.symm (d a)), e (e.symm (d b))) ∈ V := hh _ _ ha hb
  simpa [V] using hab

/-- Bing's criterion in the form for nonproper maps. -/
theorem CanShrink.isNearHomeomorphism [CompleteSpace X] [CompleteSpace Y]
    (h : CanShrink p) (hp : Continuous p) (hd : DenseRange p) :
    IsNearHomeomorphism p := by
  intro U ho hu
  obtain ⟨g, hg, hm, a, ha, ht⟩ := (h.canApproximate hp).exists_isClosedEmbedding
    (f := p) ⟨Homeomorph.refl X, rfl⟩ hp ho hu
  have hden : DenseRange g := Frechet.denseRange_of_uniform_limit ht fun n ↦ by
    obtain ⟨e, he⟩ := ha n
    rw [he]
    exact hd.comp e.surjective.denseRange hp
  have hsurj : Surjective g := fun y ↦
    show y ∈ range g from closure_minimal (Subset.refl _) hg.isClosed_range (hden y)
  exact ⟨hg.isEmbedding.toHomeomorphOfSurjective hsurj, hm⟩

end TopologyByExample.Banach.Shrinking
