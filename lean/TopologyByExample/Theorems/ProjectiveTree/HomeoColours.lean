/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.MapCones

/-!
# Recovering the colour space from the tree topology

A homeomorphism between two coloured trees acts on all sufficiently
high cones by homeomorphisms of the colours. The inverse map first
supplies continuous left inverses. Applying that result to the inverse
itself then makes the left inverses injective as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

namespace Data

variable {Y Z : Type} {D : Data Y} {E : Data Z}

variable [TopologicalSpace Y] [SecondCountableTopology Y] [PreconnectedSpace Y]
  [TopologicalSpace Z] [SecondCountableTopology Z] [T0Space Z]

/-- On sufficiently high cones we can arrange the prescribed factor
of the inverse homeomorphism to be a left inverse of the forward factor. -/
private theorem pair_factors (e : D.Space ≃ₜ E.Space) (R : (Z → Y) → Prop)
    (h : ∃ a, ∀ t, a ≤ E.tree.height t → ∃ G : Z → Y, Continuous G ∧ R G ∧
      ∀ y, E.tree.Prefix t y → D.colour (e.symm y) = G (E.colour y)) :
    ∃ b, ∀ s, b ≤ D.tree.height s → ∃ (F : Y → Z) (G : Z → Y),
      Continuous F ∧ Continuous G ∧ R G ∧ LeftInverse G F ∧
      ∀ x, D.tree.Prefix s x → E.colour (e x) = F (D.colour x) := by
  obtain ⟨a,ha⟩ := h
  obtain ⟨b,hb⟩ := map_cones e.continuous e.injective a
  obtain ⟨c,hc⟩ := D.presentation.factor (E.continuous_colour.comp e.continuous)
  refine ⟨max b c,fun s hs ↦ ?_⟩
  obtain ⟨t,ht,hp⟩ := hb s ((le_max_left _ _).trans hs)
  obtain ⟨G,hG,hr,hG'⟩ := ha t ht.ge
  obtain ⟨F,hF,hF'⟩ := hc s ((le_max_right _ _).trans hs)
  have he (x) (hx : D.tree.Prefix s x) : E.colour (e x) = F (D.colour x) := hF' x hx
  refine ⟨F,G,hF,hG,hr,fun y ↦ ?_,he⟩
  obtain ⟨x,hx,rfl⟩ := D.presentation.full s y
  change G (F (D.colour x)) = D.colour x
  rw [← he x hx,← hG' _ (hp x hx)]
  exact congrArg D.colour (e.symm_apply_apply x)

variable [T0Space Y]

/-- The colour factors on all sufficiently high cones are injective. -/
theorem injective_factors (e : D.Space ≃ₜ E.Space) :
    ∃ b, ∀ s, b ≤ D.tree.height s → ∃ F : Y → Z, Continuous F ∧ Injective F ∧
      ∀ x, D.tree.Prefix s x → E.colour (e x) = F (D.colour x) := by
  obtain ⟨a,ha⟩ := E.presentation.factor (D.continuous_colour.comp e.symm.continuous)
  obtain ⟨b,hb⟩ := pair_factors e (fun _ ↦ True) ⟨a,fun s hs ↦ by
    obtain ⟨G,hG,he⟩ := ha s hs
    exact ⟨G,hG,trivial,he⟩⟩
  refine ⟨b,fun s hs ↦ ?_⟩
  obtain ⟨F,G,hF,-,-,hl,he⟩ := hb s hs
  exact ⟨F,hF,hl.injective,he⟩

variable [PreconnectedSpace Z]

/-- Every homeomorphism acts on the colours of each sufficiently high
cone by a homeomorphism of colour spaces. -/
theorem homeomorphism_factors (e : D.Space ≃ₜ E.Space) :
    ∃ b, ∀ s, b ≤ D.tree.height s → ∃ F : Y ≃ₜ Z,
      ∀ x, D.tree.Prefix s x → E.colour (e x) = F (D.colour x) := by
  obtain ⟨b,hb⟩ := pair_factors e Injective (injective_factors e.symm)
  refine ⟨b,fun s hs ↦ ?_⟩
  obtain ⟨F,G,hF,hG,hi,hl,he⟩ := hb s hs
  have hr : RightInverse G F := fun z ↦ hi (hl (G z))
  exact ⟨⟨⟨F,G,hl,hr⟩,hF,hG⟩,he⟩

/-- The topology of the whole space determines the homeomorphism
type of the colour space. -/
theorem recover_colours (e : D.Space ≃ₜ E.Space) : Nonempty (Y ≃ₜ Z) := by
  obtain ⟨b,hb⟩ := homeomorphism_factors e
  obtain ⟨s,hs⟩ := (SouslinDowker.ofBinary D.tree).onto b
  obtain ⟨F,-⟩ := hb s hs.ge
  exact ⟨F⟩

/-- A homeomorphism acts on the colours of each sufficiently high cone by
a homeomorphism, so the two colour spaces are homeomorphic. -/
theorem homeomorphism_colours (e : D.Space ≃ₜ E.Space) :
    (∃ b, ∀ s, b ≤ D.tree.height s → ∃ F : Y ≃ₜ Z,
      ∀ x, D.tree.Prefix s x → E.colour (e x) = F (D.colour x)) ∧ Nonempty (Y ≃ₜ Z) :=
  ⟨homeomorphism_factors e, recover_colours e⟩

end Data

end TopologyByExample.ProjectiveTree
