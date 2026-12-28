/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Topology.LocalAtTarget
import Mathlib.Tactic.TypeStar

/-!
# Countable networks in uniform cones

It suffices to take traces of a network for the part of the cylinder
above the directions used, together with the apex as a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- A subspace uses only the network of its set of directions. -/
theorem countableNetwork_of_directions {P : Set X} [CountableNetwork P]
    {S : Set (UniformCone X)} (h : ∀ p : X × ConeHeight, of p ∈ S → p.1 ∈ P) :
    CountableNetwork S := by
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := P)
  let q : P × ConeHeight → UniformCone X := fun p ↦ of (p.1.val, p.2)
  have hq : Continuous q :=
    continuous_of.comp ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  let F (b : Set P × Set ConeHeight) : Set S := Subtype.val ⁻¹' (q '' (b.1 ×ˢ b.2))
  refine ⟨insert {x : S | x.val = apex} (F '' (N ×ˢ countableBasis ConeHeight)),
    ((hc.prod (countable_countableBasis ConeHeight)).image F).insert _, ?_⟩
  rintro ⟨_ | ⟨x, t⟩, hs⟩ U ho hu
  · exact ⟨_, mem_insert _ _, rfl, fun y hy ↦ (Subtype.ext hy : y = ⟨apex, hs⟩).symm ▸ hu⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  let a : P := ⟨x, h (x, t) hs⟩
  obtain ⟨A, B, ha, hb, hx, ht, hab⟩ :=
    isOpen_prod_iff.mp (hv.preimage hq) a t hu
  obtain ⟨M, hm, ham, hma⟩ := hn a A ha hx
  obtain ⟨I, hi, hti, hib⟩ := (isBasis_countableBasis ConeHeight).exists_subset_of_mem_open ht hb
  refine ⟨F (M, I), Or.inr (mem_image_of_mem _ ⟨hm, hi⟩),
    ⟨(a, t), ⟨ham, hti⟩, rfl⟩, ?_⟩
  exact preimage_mono (image_subset_iff.mpr ((prod_mono hma hib).trans hab))

/-- A uniform cone has a countable network exactly when its base does. -/
theorem countableNetwork_iff : CountableNetwork (UniformCone X) ↔ CountableNetwork X := by
  refine ⟨fun _ ↦ CountableNetwork.of_isInducing isClosedEmbedding_base.isInducing, fun _ ↦ ?_⟩
  have : CountableNetwork (univ : Set X) := CountableNetwork.of_isInducing IsInducing.subtypeVal
  have hn : CountableNetwork (univ : Set (UniformCone X)) :=
    countableNetwork_of_directions (P := univ) fun _ _ ↦ mem_univ _
  exact (CountableNetwork.invariant (Homeomorph.Set.univ _)).mp hn

/-- If every separable subspace of the base has a countable network, then so
does every separable subspace of the uniform cone. -/
theorem countableNetwork_of_separable
    (h : ∀ A : Set X, SeparableSpace A → CountableNetwork A)
    (S : Set (UniformCone X)) [SeparableSpace S] : CountableNetwork S := by
  let f : (of ⁻¹' S) → X := fun z ↦ z.val.1
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have : SeparableSpace (of ⁻¹' S) :=
    (S.restrictPreimage_isOpenEmbedding isOpenEmbedding_of).separableSpace
  have : CountableNetwork (range f) :=
    h _ (rangeFactorization_surjective.denseRange.separableSpace hf.rangeFactorization)
  exact countableNetwork_of_directions (P := range f) fun p hp ↦ ⟨⟨p, hp⟩, rfl⟩

end TopologyByExample.UniformCone
