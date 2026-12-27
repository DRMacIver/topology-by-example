/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveClosed
public import TopologyByExample.Theorems.Collectionwise

/-!
# Projective properties of closed discrete subspaces

An expansion of a closed discrete set by pairwise disjoint open sets
yields a continuous map from a closed Gδ subspace onto that set. This
allows the discrete cardinal criteria to control extent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.Projectively

universe u

variable {X : Type u} [TopologicalSpace X]
  {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}

/-- A closed discrete set in a normal collectionwise Hausdorff space
is an image of a closed Gδ subspace. -/
theorem closed_gdelta_onto [NormalSpace X] [CollectionwiseHausdorffSpace X]
    {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ Z : Set X, IsClosed Z ∧ IsGδ Z ∧ ∃ f : Z → D, Continuous f ∧ Surjective f := by
  obtain ⟨U, ho, hm, hp⟩ := CollectionwiseHausdorffSpace.expand D hc hd
  have hs : D ⊆ ⋃ i, U i := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hm _⟩
  obtain ⟨g, h0, h1, _⟩ := exists_continuous_zero_one_of_isClosed hc
    (isOpen_iUnion ho).isClosed_compl (disjoint_compl_right.mono_left hs)
  let Z := g ⁻¹' {0}
  have hz (x : Z) : ∃ i, x.val ∈ U i := by
    apply mem_iUnion.mp
    by_contra hn
    exact zero_ne_one ((show g x = 0 from x.property).symm.trans (h1 hn))
  choose f hf using hz
  have he (x : Z) (i : D) (hi : x.val ∈ U i) : f x = i := by
    by_contra hn
    exact disjoint_left.mp (hp hn) (hf x) hi
  refine ⟨Z, isClosed_singleton.preimage g.continuous,
    isClosed_singleton.isGδ.preimage g.continuous, f, ?_, fun i ↦ ?_⟩
  · refine continuous_def.mpr fun S _ ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    refine ⟨Subtype.val ⁻¹' U (f x), fun y hy ↦ ?_,
      (ho _).preimage continuous_subtypeVal, hf x⟩
    change f y ∈ S
    rw [he y _ hy]
    exact hx
  exact ⟨⟨i.val, h0 i.property⟩, he _ _ (hm i)⟩

/-- Projective properties tested by closed hereditary properties pass to
closed discrete subspaces of normal collectionwise Hausdorff spaces. -/
theorem ClosedHereditary.closed_discrete [NormalSpace X] [CollectionwiseHausdorffSpace X]
    (hp : ClosedHereditary P) (h : Projectively P X)
    {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) : Projectively P D := by
  obtain ⟨Z, hZ, hg, f, hf, hs⟩ := closed_gdelta_onto hc hd
  exact (hp.closed_gdelta h hZ hg).image hf hs

private theorem countableExtent_of_heredity
    (hd : ∀ D : Set X, IsClosed D → IsDiscrete D → Projectively P D)
    (hm : ∀ {Y : Type u} [TopologicalSpace Y] [DiscreteTopology Y],
      Projectively P Y → Countable Y) :
    ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  intro S hs
  by_contra! hn
  obtain ⟨hc, he⟩ := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr hn
  have : DiscreteTopology S := discreteTopology_of_noAccPts fun x _ ↦ hn x
  exact hs (countable_coe_iff.mp (hm (hd S hc he)))

/-- In perfectly normal spaces a countability criterion on discrete spaces
gives countable extent. -/
theorem ClosedHereditary.extent_perfect [PerfectlyNormalSpace X]
    (hp : ClosedHereditary P) (h : Projectively P X)
    (hm : ∀ {Y : Type u} [TopologicalSpace Y] [DiscreteTopology Y],
      Projectively P Y → Countable Y) :
    ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S) :=
  countableExtent_of_heredity (fun _ hc _ ↦ hp.closed h hc) hm

/-- In normal collectionwise Hausdorff spaces a countability criterion on
discrete spaces gives countable extent. -/
theorem ClosedHereditary.extent_collectionwise [NormalSpace X] [CollectionwiseHausdorffSpace X]
    (hp : ClosedHereditary P) (h : Projectively P X)
    (hm : ∀ {Y : Type u} [TopologicalSpace Y] [DiscreteTopology Y],
      Projectively P Y → Countable Y) :
    ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S) :=
  countableExtent_of_heredity (fun _ ↦ hp.closed_discrete h) hm

end TopologyByExample.Projectively
