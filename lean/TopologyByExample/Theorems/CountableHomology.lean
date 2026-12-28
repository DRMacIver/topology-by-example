/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.Theorems.CountableHomologyImages
public import Mathlib.Topology.Compactness.Lindelof
import TopologyByExample.Spaces.PointStar

/-!
# Countability of homology of locally contractible spaces

With countable coefficients, every locally contractible hereditarily Lindelöf
space has countable singular homology in every degree. Induct on the degree,
using Mayer–Vietoris on finite unions of neighbourhoods contracting in the ambient
space. A countable cover and compact support take care of the passage to the union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Function CategoryTheory

namespace TopologyByExample

namespace CountableHomology

universe u

variable (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]

/-- Every point is in an open set whose inclusion is nullhomotopic. -/
theorem exists_open (h : LocallyContractibleSpace X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (mvInclUToX U).Nullhomotopic := by
  obtain ⟨A, ha, hx, hh⟩ := h x univ Filter.univ_mem
  exact ⟨interior A, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
    (hh.comp_left (ContinuousMap.inclusion interior_subset)).comp_right (mvInclUToX univ)⟩

/-- It is enough that the image of homology be countable on each finite
subunion of a Lindelöf cover. -/
theorem of_finite_unions [LindelofSpace X] (n : ℕ) {ι : Type*} (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (h : univ ⊆ ⋃ i, U i)
    (hf : ∀ s : Finset ι, ImageCountable R n (⋃ i ∈ s, U i)) :
    Countable (SingularHomology R X n) := by
  classical
  obtain ⟨J, hj, hc⟩ := LindelofSpace.isLindelof_univ.elim_countable_subcover U ho h
  have := hj.to_subtype
  let S (s : Finset J) := ⋃ i ∈ s.image (Subtype.val : J → ι), U i
  have hS (s : Finset J) : ImageCountable R n (S s) := hf _
  have ht : (⋃ s : Finset J, range (singularHomologyMap R (mvInclUToX (S s)) n)).Countable :=
    countable_iUnion hS
  apply countable_univ_iff.mp
  refine ht.mono ?_
  intro a _
  obtain ⟨K, hk, b, rfl⟩ := compact_support_singularHomology R n a
  have hm : K ⊆ ⋃ j : J, U j.val := by
    intro x _
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hc (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨i, hi⟩, hx⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover (fun j : J ↦ U j.val) (fun j ↦ ho _) hm
  have hsub : K ⊆ S s := by
    intro x hx
    obtain ⟨j, hj, hx'⟩ := mem_iUnion₂.mp (hs hx)
    exact mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem _ hj, hx'⟩
  let i := ContinuousMap.inclusion hsub
  apply mem_iUnion.mpr
  refine ⟨s, singularHomologyMap R i n b, ?_⟩
  change (singularHomologyMap R i n ≫ singularHomologyMap R (mvInclUToX (S s)) n) b = _
  rw [← singularHomologyMap_comp]
  rfl

/-- The result needs no separation axiom. In particular it applies to
second countable locally contractible spaces. -/
theorem countable [Countable R] [HereditarilyLindelofSpace X]
    (h : LocallyContractibleSpace X) (n : ℕ) : Countable (SingularHomology R X n) := by
  classical
  induction n using Nat.strong_induction_on generalizing X with
  | ind n ih =>
    have combine {S T : Set X} (hs : IsOpen S) (ht : IsOpen T)
        (has : ImageCountable R n S) (hat : ImageCountable R n T) :
        ImageCountable R n (S ∪ T) := by
      let U := (Subtype.val : ↥(S ∪ T) → X) ⁻¹' S
      let V := (Subtype.val : ↥(S ∪ T) → X) ⁻¹' T
      have hu : IsOpen U := hs.preimage continuous_subtypeVal
      have hv : IsOpen V := ht.preimage continuous_subtypeVal
      have huv : U ∪ V = univ := eq_univ_iff_forall.mpr fun y ↦ y.property
      refine countable_of_cover R n hu hv huv (mvInclUToX (S ∪ T))
        (has.map R _ (fun y ↦ y.property)) (hat.map R _ (fun y ↦ y.property)) ?_
      intro m hm
      exact ih m (by omega) (locallyContractibleSpace_of_isOpen
        (locallyContractibleSpace_of_isOpen h (hs.union ht)) (hu.inter hv))
    choose U ho hu hn using exists_open h
    refine of_finite_unions R n U ho (fun x _ ↦ mem_iUnion.mpr ⟨x, hu x⟩) ?_
    intro s
    induction s using Finset.induction_on with
    | empty =>
      simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
      have := isEmpty_singularHomology_subsingleton R (X := (∅ : Set X)) n
      exact countable_range _
    | @insert i s _ hs =>
      rw [Finset.set_biUnion_insert]
      exact combine (ho i) (isOpen_biUnion fun j _ ↦ ho j)
        (imageCountable_of_nullhomotopic R n (hn i)) hs

end CountableHomology

/-- An open subset of a second countable normed real space has countable
singular homology with countable coefficients. -/
theorem countable_singularHomology_of_isOpen (R : Type) [CommRing R] [Countable R]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SecondCountableTopology E] {U : Set E} (ho : IsOpen U) (n : ℕ) :
    Countable (SingularHomology R U n) := by
  have he : LocallyContractibleSpace E := by
    intro x V hv
    obtain ⟨r, hr, hrs⟩ := Metric.mem_nhds_iff.mp hv
    have := (convex_ball x r).contractibleSpace ⟨x, Metric.mem_ball_self hr⟩
    exact ⟨_, hrs, Metric.ball_mem_nhds x hr,
      (id_nullhomotopic _).comp_right (ContinuousMap.inclusion hrs)⟩
  exact CountableHomology.countable R (locallyContractibleSpace_of_isOpen he ho) n


end TopologyByExample
