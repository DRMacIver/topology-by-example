/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomogeneousCutPairs
import TopologyByExample.Theorems.HomeomorphismGroupExamples

/-!
# An obstruction in the connected CDH problem for ordered pairs

If transitivity fails for ordered pairs there is a continuous bijection
to the real line mapping every continuous Polish image to a meagre set.
In particular the original space contains no nontrivial connected
analytic subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomogeneousCut

variable {X : Type*} [TopologicalSpace X]

variable [RegularSpace X] [SeparableSpace X] [PreconnectedSpace X]
  [CountableDenseHomogeneousSpace X]

omit [RegularSpace X] in
private theorem homogeneous : HomogeneousSpace X := by
  constructor
  intro x y
  obtain ⟨e, _, he⟩ := move_off ∅ isPreconnected_univ (by simp) (mem_univ x) (mem_univ y)
  exact ⟨e, he⟩

omit [RegularSpace X] in
/-- A failure of strong 2-homogeneity forces a cut point in the connected CDH case. -/
theorem hasCutPoint_of_failure (h : ¬ StronglyTwoHomogeneousSpace X) : HasCutPoint X := by
  have : HomogeneousSpace X := homogeneous
  constructor
  by_contra! hn
  apply h
  constructor
  intro a b c d hab hcd
  obtain ⟨e, he⟩ := HomogeneousSpace.out a c
  obtain ⟨k, hk, hk'⟩ := move_off {c} (hn c) (by simp)
    (show e b ∈ ({c}ᶜ : Set X) from he ▸ e.injective.ne hab.symm) (show d ∈ _ from hcd.symm)
  exact ⟨e.trans k, by rw [Homeomorph.trans_apply, he, hk c (Finset.mem_singleton_self _)], hk'⟩

/-- Any connected regular CDH counterexample admits a continuous bijection
onto the line intertwining transitive homeomorphisms and carrying all
continuous Polish images to meagre sets. -/
theorem meagre_images_of_failure (h : ¬ StronglyTwoHomogeneousSpace X) :
    ∃ f : X ≃ ℝ, Continuous f ∧
      (∀ x y : X, ∃ (e : X ≃ₜ X) (d : ℝ ≃ₜ ℝ), e x = y ∧ ∀ z, f (e z) = d (f z)) ∧
      ∀ (P : Type*) [TopologicalSpace P] [PolishSpace P] (g : P → X),
        Continuous g → IsMeagre (range (f ∘ g)) := by
  have : T1Space X := OpenProblems.Solutions.CdhSeparation.t1_of_separable_cdh
  have : HomogeneousSpace X := homogeneous
  have hc := hasCutPoint_of_failure h
  obtain ⟨p, hp⟩ := hc.exists_point
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦
    hp (Set.Subsingleton.isPreconnected Set.subsingleton_of_subsingleton)
  have : Uncountable X := uncountable
  obtain ⟨o, ho, hside⟩ := HomogeneousOrder.exists_order_of_uncountable hc.exists_point
  obtain ⟨f, hf, he⟩ := HomogeneousOrder.exists_line hside
  refine ⟨f, hf, he, ?_⟩
  intro P _ _ g hg
  by_contra hm
  let e := f.toHomeomorphOfContinuousOpen hf
    (isOpenMap_of_nonmeagre_image f hf f.bijective he g hg hm)
  apply h
  exact (Homeomorph.stronglyTwoHomogeneousSpace_iff e).mpr HomeoGroups.real_stronglyTwoHomogeneous

/-- All connected analytic subspaces in a connected regular CDH counterexample
are singletons or empty. -/
theorem subsingleton_of_failure {P : Type*} [TopologicalSpace P] [PolishSpace P]
    (h : ¬ StronglyTwoHomogeneousSpace X) (g : P → X) (hg : Continuous g)
    (hs : IsPreconnected (range g)) : (range g).Subsingleton := by
  have : T1Space X := OpenProblems.Solutions.CdhSeparation.t1_of_separable_cdh
  have : HomogeneousSpace X := homogeneous
  have := hasCutPoint_of_failure h
  apply Set.not_nontrivial_iff.mp
  intro ht
  obtain ⟨e⟩ := line_of_connected_polish_image g hg hs ht
  apply h
  exact (Homeomorph.stronglyTwoHomogeneousSpace_iff e).mpr HomeoGroups.real_stronglyTwoHomogeneous

end TopologyByExample.HomogeneousCut
