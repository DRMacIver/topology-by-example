/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.TietzeExtension
import Mathlib.SetTheory.Cardinal.SchroederBernstein
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Tactic.TypeStar

/-!
# Functionally countable spaces

Every real-valued continuous function has countable image. The condition is
stable under countable unions and continuous images. In normal spaces it is
inherited by closed subspaces, so it entails countable extent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample

/-- A space is functionally countable if all its continuous real images are countable. -/
def FunctionallyCountable (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : X → ℝ, Continuous f → (range f).Countable

namespace FunctionallyCountable

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Continuous surjections preserve functional countability. -/
theorem image (h : FunctionallyCountable X) {p : X → Y}
    (hc : Continuous p) (hs : Surjective p) : FunctionallyCountable Y := by
  intro f hf
  simpa only [range_comp, hs.range_eq, image_univ] using h (f ∘ p) (hf.comp hc)

/-- A continuous image is functionally countable as a subspace. -/
theorem range_image (h : FunctionallyCountable X) {p : X → Y} (hc : Continuous p) :
    FunctionallyCountable (range p) :=
  h.image hc.rangeFactorization rangeFactorization_surjective

/-- Functional countability is invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : FunctionallyCountable X ↔ FunctionallyCountable Y :=
  ⟨fun h ↦ h.image e.continuous e.surjective,
    fun h ↦ h.image e.symm.continuous e.symm.surjective⟩

/-- A countable space is functionally countable. -/
theorem of_countable [Countable X] : FunctionallyCountable X :=
  fun _ _ ↦ countable_range _

/-- A strongly connected space is functionally countable. -/
theorem of_stronglyConnected [h : StronglyConnectedSpace X] : FunctionallyCountable X := by
  intro f hf
  apply Set.Subsingleton.countable
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
  exact h.apply_eq_apply ⟨f, hf⟩ x y

/-- Functional countability passes to spaces covered by countably many continuous images. -/
theorem of_images {ι : Type*} [Countable ι] {A : ι → Type*}
    [∀ i, TopologicalSpace (A i)] (h : ∀ i, FunctionallyCountable (A i))
    (p : ∀ i, A i → X) (hc : ∀ i, Continuous (p i)) (hs : ∀ x, ∃ i, x ∈ range (p i)) :
    FunctionallyCountable X := by
  intro f hf
  apply (countable_iUnion fun i ↦ h i (f ∘ p i) (hf.comp (hc i))).mono
  rintro _ ⟨x, rfl⟩
  obtain ⟨i, y, rfl⟩ := hs x
  exact mem_iUnion.mpr ⟨i, y, rfl⟩

/-- A countable cover by functionally countable subspaces suffices. -/
theorem of_cover {ι : Type*} [Countable ι] (S : ι → Set X)
    (h : ∀ i, FunctionallyCountable (S i)) (hs : ∀ x, ∃ i, x ∈ S i) :
    FunctionallyCountable X := by
  refine of_images h (fun _ ↦ Subtype.val) (fun _ ↦ continuous_subtypeVal) fun x ↦ ?_
  obtain ⟨i, hi⟩ := hs x
  exact ⟨i, ⟨x, hi⟩, rfl⟩

/-- In a normal space closed subspaces inherit functional countability. -/
theorem closed [NormalSpace X] (h : FunctionallyCountable X) {S : Set X} (hc : IsClosed S) :
    FunctionallyCountable S := by
  intro f hf
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hc (⟨f, hf⟩ : C(S, ℝ))
  apply (h g g.continuous).mono
  rintro _ ⟨x, rfl⟩
  exact ⟨x, congr($hg x)⟩

/-- A discrete functionally countable space is countable. -/
theorem countable_of_discrete [DiscreteTopology X] (h : FunctionallyCountable X) : Countable X := by
  rcases Embedding.total X ℝ with he | he
  · obtain ⟨e⟩ := he
    exact countable_univ_iff.mp (by simpa only [preimage_range] using
      (h e continuous_of_discreteTopology).preimage e.injective)
  obtain ⟨e⟩ := he
  have hc := h (invFun e) continuous_of_discreteTopology
  rw [(leftInverse_invFun e.injective).surjective.range_eq] at hc
  exact (not_countable_univ hc).elim

/-- A normal functionally countable space has countable extent. -/
theorem countableExtent [NormalSpace X] (h : FunctionallyCountable X) :
    ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  intro S hs
  by_contra! hn
  have hc : IsClosed S := isClosed_iff_accPt.mpr fun x hx ↦ (hn x hx).elim
  have : DiscreteTopology S := discreteTopology_of_noAccPts fun x _ ↦ hn x
  exact hs (countable_coe_iff.mp (h.closed hc).countable_of_discrete)

end FunctionallyCountable

end TopologyByExample
