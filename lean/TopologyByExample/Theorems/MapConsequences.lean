/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Interval witnesses and transport of smallness properties

A nonconstant path in a Hausdorff space supplies a closed copy of the interval.
A nontrivial connected subset of a functionally Hausdorff space instead supplies
a continuous surjection onto the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set Topology TopologicalSpace

namespace TopologyByExample.MapConsequences

universe u v

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A Hausdorff space with a path between distinct points contains a closed arc. -/
theorem closedArc [T2Space X] (h : ¬ TotallyPathDisconnectedSpace X) :
    ∃ f : unitInterval → X, IsClosedEmbedding f := by
  by_contra hn
  apply h
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  by_contra hne
  obtain ⟨r, hr, _⟩ := PathLoopErasure.path_contains_injective p hne
  exact hn ⟨r, r.continuous.isClosedEmbedding hr⟩

/-- Separating two points of a preconnected subset gives a surjection onto the interval. -/
theorem ontoInterval [FunctionallyHausdorffSpace X] (h : ¬ TotallyDisconnectedSpace X) :
    ∃ f : X → unitInterval, Continuous f ∧ Function.Surjective f := by
  by_contra hn
  apply h
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hne
  obtain ⟨f, hzero, hone⟩ := FunctionallyHausdorffSpace.exists_continuousMap x y hne
  apply hn
  refine ⟨f, f.continuous, fun t ↦ ?_⟩
  have ht : t ∈ Icc (f x) (f y) := by
    rw [hzero, hone]
    exact ⟨bot_le, le_top⟩
  obtain ⟨a, _, ha⟩ := (hs.image f f.continuous.continuousOn).Icc_subset
    (mem_image_of_mem f hx) (mem_image_of_mem f hy) ht
  exact ⟨a, ha⟩

/-- Cardinal bounds below the continuum pull back along injections across universes. -/
theorem smallOfInjective {A : Type u} {B : Type v} {f : A → B} (hf : Function.Injective f)
    (h : #B < 𝔠) : #A < 𝔠 := by
  have hle := lift_mk_le_lift_mk_of_injective hf
  have hlt := hle.trans_lt (lift_lt.mpr h)
  rw [← lift_lt.{u, v}, lift_continuum]
  rwa [lift_continuum] at hlt

/-- Cardinal bounds below the continuum descend along surjections across universes. -/
theorem smallOfSurjective {A B : Type*} {f : A → B} (hf : Function.Surjective f)
    (h : #A < 𝔠) : #B < 𝔠 :=
  smallOfInjective (Function.injective_surjInv hf) h

/-- A continuous injection into an anticompact space has anticompact domain. -/
theorem anticompactOfInjection {f : X → Y} (hc : Continuous f) (hi : Function.Injective f)
    (h : AnticompactSpace Y) : AnticompactSpace X :=
  ⟨fun _ hs ↦ (h.finite_of_isCompact _ (hs.image hc)).of_finite_image hi.injOn⟩

/-- The interval has cardinality at least the continuum. -/
theorem intervalNotSmall : ¬ (#unitInterval < 𝔠) := by simp [mk_unitInterval]

/-- The interval itself witnesses failure of anticompactness. -/
theorem intervalNotAnticompact : ¬ AnticompactSpace unitInterval := by
  intro h
  have := UnitInterval.infinite
  exact infinite_univ (h.finite_of_isCompact _ isCompact_univ)

/-- Separable subspaces pull back along embeddings. -/
theorem hereditarySeparable {f : X → Y} (hf : IsEmbedding f)
    (h : HereditarilySeparableSpace Y) : HereditarilySeparableSpace X := by
  refine ⟨fun s ↦ ?_⟩
  have e := hf.comp (IsEmbedding.subtypeVal (p := fun x ↦ x ∈ s))
  have := h.out (range (f ∘ (Subtype.val : s → X)))
  exact e.toHomeomorph.symm.surjective.denseRange.separableSpace e.toHomeomorph.symm.continuous

/-- A discrete space of size at least the continuum cannot be hereditarily separable. -/
theorem largeDiscreteNotHereditarySeparable [DiscreteTopology X] (hsize : 𝔠 ≤ #X) :
    ¬ HereditarilySeparableSpace X := by
  intro h
  have := h.out univ
  have hs := (Homeomorph.Set.univ X).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ X).continuous
  exact aleph0_lt_continuum.not_ge (hsize.trans (mk_le_aleph0_iff.mpr
    (separableSpace_iff_countable.mp hs)))

/-- A discrete space of size at least the continuum is not Lindelöf. -/
theorem largeDiscreteNotLindelof [DiscreteTopology X] (hsize : 𝔠 ≤ #X) :
    ¬ LindelofSpace X := by
  intro h
  exact aleph0_lt_continuum.not_ge (hsize.trans (mk_le_aleph0_iff.mpr
    countable_of_Lindelof_of_discrete))

/-- The branch ultrafilters give an infinite subset of the compact space βℕ. -/
theorem betaNotAnticompact : ¬ AnticompactSpace (Ultrafilter ℕ) := by
  intro h
  have := Infinite.of_injective _ StoneCechNaturals.branchUltrafilter_injective
  exact infinite_univ (h.finite_of_isCompact _ isCompact_univ)

/-- The branch ultrafilters give a nonseparable subspace of βℕ. -/
theorem betaNotHereditarySeparable : ¬ HereditarilySeparableSpace (Ultrafilter ℕ) := by
  intro h
  obtain ⟨s, hd, hs⟩ := StoneCechNaturals.exists_discreteTopology_continuum_le_mk
  have hc : Countable s := separableSpace_iff_countable.mp (h.out s)
  exact aleph0_lt_continuum.not_ge (hs.trans (mk_le_aleph0_iff.mpr hc))

/-- The unit interval is not strongly connected. -/
theorem intervalNotStronglyConnected : ¬ StronglyConnectedSpace unitInterval := by
  intro h
  have he := h.apply_eq_apply ⟨Subtype.val, continuous_subtypeVal⟩ 0 1
  exact zero_ne_one (Subtype.ext he : (0 : unitInterval) = 1)

/-- A surjection cannot increase a cardinality bounded by the continuum. -/
theorem boundedOfSurjective {A : Type u} {B : Type v} {f : A → B}
    (hf : Function.Surjective f) (h : #A ≤ 𝔠) : #B ≤ 𝔠 := by
  have hle := (lift_mk_le_lift_mk_of_surjective hf).trans (lift_le.mpr h)
  rw [← lift_le.{u, v}, lift_continuum]
  rwa [lift_continuum] at hle

end TopologyByExample.MapConsequences
