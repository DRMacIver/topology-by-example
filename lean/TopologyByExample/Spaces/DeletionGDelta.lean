/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces

/-!
# Countable closures and the G-delta property

When the original topology has countable closures of countable sets, a
refined closed set differs from an old closed superset by only countably
many points. This applies to Moore's L-space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

/-- The G-delta property survives countable deletions when countable sets
have countable closure in the original space. -/
theorem gdeltaSpace {X : Type} [TopologicalSpace X] [HereditarilyLindelofSpace X]
    [GDeltaSpace X] (hc : ∀ C : Set X, C.Countable → (closure C).Countable) :
    GDeltaSpace (CountableDeletion X) := by
  constructor
  intro A ha
  obtain ⟨U, hu, hs, ht⟩ := open_difference ha.isOpen_compl
  let C := out '' (out ⁻¹' U \ Aᶜ)
  let K := (out : CountableDeletion X → _) ⁻¹' (Uᶜ ∪ closure C)
  have hk : IsGδ K :=
    (GDeltaSpace.out (hu.isClosed_compl.union isClosed_closure)).preimage continuousOut
  have hsub : A ⊆ K := by
    intro p hp
    by_cases he : out p ∈ U
    · exact .inr (subset_closure (mem_image_of_mem _ ⟨he, fun h ↦ h hp⟩))
    exact .inl he
  have hdiff : (K \ A).Countable := by
    apply ((hc C (ht.image _)).preimage bijective_out.1).mono
    intro p hp
    exact Or.resolve_left hp.1 (fun h ↦ h (hs hp.2))
  have he : A = K ∩ (K \ A)ᶜ := by
    ext p
    exact ⟨fun hp ↦ ⟨hsub hp, fun h ↦ h.2 hp⟩, fun h ↦ by_contra fun e ↦ h.2 ⟨h.1, e⟩⟩
  rw [he]
  exact hk.inter (isClosedOfCountable hdiff).isOpen_compl.isGδ

namespace Moore

open OpenProblemFrontierSpaces OpenProblems.Solutions.MooreLSpace

/-- Countable sets in Moore's L-space have countable closure, since their
indices are bounded and an initial segment is closed. -/
theorem countable_closure (C : Set MooreZfcLSpace) (hc : C.Countable) :
    (closure C).Countable := by
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (hc.image MooreSpace.toΩ)
  let c := osc OmegaOne.coherentSeq lowerTrace
  let f (x : MooreZfcLSpace) := embed mooreZ c x δ
  have hf : Continuous f := (continuous_apply δ).comp (isInducing_embed mooreZ c).continuous
  have hz : C ⊆ f ⁻¹' {0} := by
    intro x hx
    have h : x.toΩ ≤ δ := hδ (mem_image_of_mem _ hx)
    change f x = 0
    exact ite_eq_right h.not_gt
  have hs := closure_minimal hz (isClosed_singleton.preimage hf)
  apply ((OmegaOne.countable_Iic δ).image fun α ↦ (⟨α⟩ : MooreZfcLSpace)).mono
  rintro ⟨α⟩ hx
  refine ⟨α, mem_Iic.mpr (le_of_not_gt fun h ↦ ?_), rfl⟩
  have hzero : f ⟨α⟩ = 0 := hs hx
  simp only [f, embed, point, h, ite_true] at hzero
  exact nsmul_ne_zero_of_linearIndependent mooreZ_linearIndependent δ
    (Nat.succ_ne_zero _) hzero

/-- The original L-space has the G-delta property by perfect normality. -/
theorem original_gdelta : GDeltaSpace MooreZfcLSpace := by
  have := mooreZfcLSpace_perfectlyNormal
  exact GDeltaSpace.of_perfectlyNormal

end Moore

end TopologyByExample.CountableDeletion
