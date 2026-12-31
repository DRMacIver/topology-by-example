/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Incidence
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# All homeomorphisms of the ordered pair extension

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

universe u

namespace Extension

variable {X : Type u} [TopologicalSpace X]

/-- If the permutation agrees with a homeomorphism on the base and
respects incidence, then it is continuous. -/
private theorem continuous_of_ends (f : Extension X → Extension X) (g : X ≃ₜ X)
    (hb : ∀ a, f (base a) = base (g a))
    (he : ∀ a z, a ∈ endsOf z → g a ∈ endsOf (f z)) : Continuous f := by
  apply continuous_def.mpr
  intro V hv
  have hp : base ⁻¹' (f ⁻¹' V) = g ⁻¹' (base ⁻¹' V) := by
    ext x
    simp only [mem_preimage, hb]
  rw [open_iff, hp]
  refine ⟨((open_iff _).mp hv).1.preimage g.continuous, fun e hh ↦ ?_⟩
  have hm (a : X) (ha : a ∈ endsOf (tip e)) : g ⁻¹' (base ⁻¹' V) ∈ 𝓝[≠] a := by
    have h := limit_of_mem (he _ _ ha) (hv.mem_nhds hh)
    exact (show Tendsto g (𝓝[≠] a) (𝓝[≠] g a) from (g.map_punctured_nhds_eq a).le)
      (show base ⁻¹' V ∈ 𝓝[≠] (g a) from h)
  exact ⟨hm _ (Or.inl rfl), hm _ (Or.inr rfl)⟩

/-- A permutation of the extension of a crowded Hausdorff space is
a homeomorphism precisely when it restricts to a base homeomorphism
and takes each endpoint set to its image under that homeomorphism. -/
theorem automorphism_iff [T2Space X] [∀ x : X, (𝓝[≠] x).NeBot]
    (f : Equiv.Perm (Extension X)) :
    Continuous f ∧ Continuous f.symm ↔ ∃ g : X ≃ₜ X,
      (∀ a, f (base a) = base (g a)) ∧ ∀ a z, g a ∈ endsOf (f z) ↔ a ∈ endsOf z := by
  constructor
  · rintro ⟨hf, hi⟩
    let H : Extension X ≃ₜ Extension X := ⟨f, hf, hi⟩
    let i := (embedding (X := X)).isEmbedding.toHomeomorph
    let F := H.subtype (fun z ↦ (old_map H z).symm)
    let g := (i.trans F).trans i.symm
    have hg (a : X) : f (base a) = base (g a) :=
      congrArg Subtype.val (i.apply_symm_apply (F (i a))).symm
    refine ⟨g, hg, fun a z ↦ ?_⟩
    rw [← base_meet, ← hg, ← base_meet]
    exact meet_iff H _ _
  rintro ⟨g, hb, he⟩
  refine ⟨continuous_of_ends f g hb (fun a z ↦ (he a z).mpr),
    continuous_of_ends f.symm g.symm ?_ ?_⟩
  · intro a
    apply f.injective
    rw [f.apply_symm_apply, hb, g.apply_symm_apply]
  intro a z ha
  apply (he _ _).mp
  rwa [g.apply_symm_apply, f.apply_symm_apply]

end Extension

end TopologyByExample.OrderedCantorPairs
