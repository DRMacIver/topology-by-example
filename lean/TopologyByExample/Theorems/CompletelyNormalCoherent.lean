/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Completely normal spaces are coherent

A space is *coherent* if the intersection of two compact saturated sets is compact. This holds
whenever any two points that cannot be separated by disjoint open sets are comparable in the
specialisation preorder: an ultrafilter on the intersection `K₁ ∩ K₂` converges to a point `a` of
`K₁` and to a point `b` of `K₂`, so `a` and `b` have no disjoint neighbourhoods; they are then
comparable, and the larger of the two lies in both sets because each is saturated.

The hypothesis holds in a completely normal space (two incomparable points form a pair of
separated singletons) and in an R₁ space. No separation axiom is assumed: a completely normal space
here need not be T₁.

## Main statements

* `TopologyByExample.CoherentSpace.of_specLE_or_specLE`: a space in which points without disjoint
  neighbourhoods are comparable in the specialisation preorder is coherent.
* `TopologyByExample.CompletelyNormalSpace.coherentSpace`: a completely normal space is coherent.
* `TopologyByExample.R1Space.coherentSpace`: an R₁ space is coherent.

## Tags

coherent, completely normal, compact saturated, specialisation preorder

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If any two points without disjoint neighbourhoods are comparable in the specialisation
preorder, then the intersection of two compact saturated sets is compact. -/
theorem CoherentSpace.of_specLE_or_specLE
    (h : ∀ a b : X, ¬Disjoint (𝓝 a) (𝓝 b) → SpecLE a b ∨ SpecLE b a) : CoherentSpace X := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ isCompact_iff_ultrafilter_le_nhds.2 fun f hf ↦ ?_⟩
  obtain ⟨a, ha, hfa⟩ :=
    hK₁.ultrafilter_le_nhds f (hf.trans (principal_mono.2 inter_subset_left))
  obtain ⟨b, hb, hfb⟩ :=
    hK₂.ultrafilter_le_nhds f (hf.trans (principal_mono.2 inter_subset_right))
  have hab : ¬Disjoint (𝓝 a) (𝓝 b) := fun hd ↦ f.neBot.ne (le_bot_iff.1 (hd hfa hfb))
  rcases h a b hab with h' | h'
  · exact ⟨b, ⟨isSaturated_iff_forall_specLE.1 hS₁ a ha b h', hb⟩, hfb⟩
  · exact ⟨a, ⟨ha, isSaturated_iff_forall_specLE.1 hS₂ b hb a h'⟩, hfa⟩

/-- A completely normal space is coherent. No separation axiom is assumed. -/
instance (priority := 100) CompletelyNormalSpace.coherentSpace [CompletelyNormalSpace X] :
    CoherentSpace X := by
  refine CoherentSpace.of_specLE_or_specLE fun a b hab ↦ ?_
  by_contra hcon
  rw [not_or] at hcon
  refine hab ?_
  have hd : Disjoint (𝓝ˢ ({a} : Set X)) (𝓝ˢ ({b} : Set X)) :=
    CompletelyNormalSpace.completely_normal (disjoint_singleton_right.2 hcon.2)
      (disjoint_singleton_left.2 hcon.1)
  simpa only [nhdsSet_singleton] using hd

/-- An R₁ space is coherent. -/
theorem R1Space.coherentSpace [R1Space X] : CoherentSpace X :=
  CoherentSpace.of_specLE_or_specLE fun a b hab ↦
    (specializes_or_disjoint_nhds a b).elim (fun h ↦ Or.inr (specLE_iff_specializes.2 h))
      fun h ↦ (hab h).elim

end TopologyByExample
