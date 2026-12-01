/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingCardinality

/-!
# Discrete subsets and separation obstructions in Bing's spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter TopologicalSpace Cardinal
open scoped Topology
namespace TopologyByExample.BingExampleG

/-- Finite-support points are never principal evaluations. -/
theorem not_principal_of_finite {x : Space} (hx : x.support.Finite) : x ∉ range point := by
  rintro ⟨r, rfl⟩
  exact not_countable_support_point r hx.countable

/-- Every finite-support point is isolated. -/
theorem isOpen_singleton_finite (f : Finset Coord) :
    IsOpen ({(finitePoint f).val} : Set Space) :=
  isOpen_singleton_of_not_principal (not_principal_of_finite f.finite_toSet)

/-- Finite-support points remain isolated in Michael's subspace. -/
theorem michael_isOpen_singleton_finite (f : Finset Coord) :
    IsOpen ({finitePoint f} : Set Michael) := by
  have he : (Subtype.val ⁻¹' {(finitePoint f).val} : Set Michael) = {finitePoint f} := by
    ext x
    exact Subtype.val_inj
  rw [← he]
  exact (isOpen_singleton_finite f).preimage continuous_subtypeVal

/-- The principal evaluations form a closed discrete subset of size continuum. -/
theorem closed_discrete_continuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨range point, isClosed_principals, isDiscrete_principals, ?_⟩
  rw [← mk_real]
  exact mk_le_of_injective (f := fun r ↦ (⟨point r, mem_range_self _⟩ : range point))
    (fun _ _ h ↦ point_injective (congrArg Subtype.val h))

/-- The principal evaluations give the same obstruction in Michael's subspace. -/
theorem michael_closed_discrete_continuum :
    ∃ s : Set Michael, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨Subtype.val ⁻¹' range point, isClosed_principals.preimage continuous_subtypeVal,
    isDiscrete_principals.preimage continuous_subtypeVal.continuousOn Subtype.val_injective, ?_⟩
  rw [← mk_real]
  exact mk_le_of_injective
    (f := fun r ↦ (⟨mPoint r, mem_range_self _⟩ : Subtype.val ⁻¹' range point))
    (fun _ _ h ↦ mPoint_injective (congrArg Subtype.val h))

private theorem not_ccc_of_isolated_reals {X : Type*} [TopologicalSpace X]
    (e : ℝ → X) (he : Function.Injective e) (ho : ∀ r, IsOpen ({e r} : Set X)) :
    ¬ ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : ℝ → Set X := fun r ↦ {e r}
  have hf : Function.Injective f := fun _ _ hh ↦ he (singleton_injective hh)
  have hc := h (range f) (by
    rintro _ ⟨r, rfl⟩
    exact ⟨ho r, singleton_nonempty _⟩) (by
    rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
    exact disjoint_singleton.mpr (fun hh ↦ hne (congrArg singleton hh)))
  exact not_countable_univ (countable_of_injective_of_countable_image hf.injOn
    (by simpa only [image_univ] using hc))

/-- Michael's space contains uncountably many isolated points. -/
theorem michael_not_countableChainCondition :
    ¬ ∀ S : Set (Set Michael), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_isolated_reals (fun r ↦ finitePoint {({r} : Coord)})
    (singleton_support_injective.comp singleton_injective)
    (fun _ ↦ michael_isOpen_singleton_finite _)

/-- Bing's full space contains uncountably many isolated points. -/
theorem not_countableChainCondition :
    ¬ ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_isolated_reals (fun r ↦ (finitePoint {({r} : Coord)}).val)
    (fun _ _ h ↦ singleton_injective (singleton_support_injective (Subtype.ext h)))
    (fun _ ↦ isOpen_singleton_finite _)

/-- A principal singleton is not a countable intersection of open sets in the full cube. -/
theorem not_isGδ_singleton_point (r : ℝ) : ¬ IsGδ ({point r} : Set Space) := by
  intro h
  obtain ⟨U, ho, he⟩ := h.eq_iInter_nat
  have hp (n : ℕ) : point r ∈ U n := mem_iInter.1 (he ▸ mem_singleton _) n
  have hb (n : ℕ) := (nhds_point r).mem_iff.1 ((ho n).mem_nhds (hp n))
  choose f _ hf using hb
  let x : Space := ⟨(point r).support ∩ ⋃ n, (f n : Set Coord)⟩
  have hx : x ∈ ⋂ n, U n := mem_iInter.2 fun n ↦ hf n (fun q hq ↦
    ⟨And.left, fun hh ↦ ⟨hh, mem_iUnion.2 ⟨n, hq⟩⟩⟩)
  have hxr : x = point r := mem_singleton_iff.1 (he.symm ▸ hx)
  have hc : x.support.Countable :=
    (countable_iUnion fun n ↦ (f n).finite_toSet.countable).mono inter_subset_right
  exact not_countable_support_point r (hxr ▸ hc)

/-- Bing's full space is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬ PerfectlyNormalSpace Space := by
  intro h
  let := h
  exact not_isGδ_singleton_point 0 isClosed_singleton.isGδ

instance : ScatteredSpace Michael :=
  ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal

/-- Both examples have a principal point. -/
instance : Nonempty Space := ⟨point 0⟩

instance : Nonempty Michael := ⟨mPoint 0⟩

instance : Nontrivial Space := point_injective.nontrivial

instance : Nontrivial Michael := mPoint_injective.nontrivial

/-- Michael's cardinality is not smaller than the continuum. -/
theorem michael_not_cardinality_less : ¬ #Michael < 𝔠 := by
  rw [michael_cardinality]
  exact (cantor 𝔠).le.not_gt

end TopologyByExample.BingExampleG
