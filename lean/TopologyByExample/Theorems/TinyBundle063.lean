/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.TinyBundle024
public import TopologyByExample.Theorems.TinyBundle030

/-!
# `TopologyByExample.Theorems.TinyBundle063`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWNoncompactNotFPP
section _Consolidated_001

/-!
# Non-compact locally compact connected CW-complexes fail the fixed-point property

Separated from `CWComplexExclusions` so the CW-complex base does not transitively depend on
`PolishSpacesExclusionsV3`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CWComplexes

universe u

/-- Every non-compact locally compact connected CW-complex fails the fixed-point property. -/
theorem cw_connected_locallyCompact_noncompact_not_fixedPointProperty
    {X : Type u} [TopologicalSpace X] [CWComplexSpace X]
    [PreconnectedSpace X] [LocallyCompactSpace X] (hnc : ¬CompactSpace X) :
    ¬FixedPointProperty X := by
  obtain ⟨hcm, hsep⟩ := cw_connected_locallyCompact_polish (X := X)
  have : LocallyConnectedSpace X := cw_locallyConnected
  exact PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact hnc

end TopologyByExample.CWComplexes
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CdhOrbits
section _Consolidated_002

/-!
# Orbits and stabilizers in countable dense homogeneous spaces

In a separable countable dense homogeneous space, a single countable point stabilizer forces
the entire space to be countable. In particular, unique homogeneity forces discreteness.
The same holds for abelian groups, via invariance of dense sets under central elements.

In a second-countable CDH space each orbit is a clopen homogeneous CDH subspace.
This forces every countable open subspace to be discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- In a CDH space a central autohomeomorphism maps every countable dense set into itself. -/
theorem mapsTo_of_central [CountableDenseHomogeneousSpace X] (f : X ≃ₜ X)
    (hf : ∀ g : X ≃ₜ X, f.trans g = g.trans f)
    {D : Set X} (hc : D.Countable) (hd : Dense D) : MapsTo f D D := by
  let E := ⋃ n : ℕ, (f : X → X)^[n] '' D
  have hEc : E.Countable := countable_iUnion fun _ ↦ hc.image _
  have hEd : Dense E := hd.mono fun x hx ↦ mem_iUnion.2 ⟨0, x, hx, rfl⟩
  have hE : MapsTo f E E := by
    intro y hy
    obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.1 hy
    exact mem_iUnion.2 ⟨n + 1, x, hx, Function.iterate_succ_apply' _ _ _⟩
  obtain ⟨g, hg⟩ := CountableDenseHomogeneousSpace.out E D hEc hEd hc hd
  rw [← hg]
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨f x, hE hx, congrArg (fun h : X ≃ₜ X ↦ h x) (hf g)⟩

/-- A separable CDH space with abelian homeomorphism group is countable. -/
theorem separable_cdh_abelian_countable [SeparableSpace X] [CountableDenseHomogeneousSpace X]
    [AbelianHomeomorphismGroup X] : Countable X := by
  obtain ⟨D, hc, hd⟩ := SeparableSpace.exists_countable_dense (α := X)
  refine countable_univ_iff.1 (hc.mono fun x _ ↦ ?_)
  obtain ⟨g, hg⟩ := CountableDenseHomogeneousSpace.out D (insert x D) hc hd
    (hc.insert x) (hd.mono (subset_insert _ _))
  have hx : x ∈ g '' D := hg.symm ▸ mem_insert x D
  exact (mapsTo_of_central g (AbelianHomeomorphismGroup.out g) hc hd).image_subset hx

section Stabilizer

variable [SeparableSpace X] [CountableDenseHomogeneousSpace X]

/-- In a separable CDH space a single countable point stabilizer forces countability. -/
theorem countable_of_countable_stabilizer (x : X)
    (hx : {h : X ≃ₜ X | h x = x}.Countable) : Countable X := by
  have fiber (d : X) : {h : X ≃ₜ X | h x = d}.Countable := by
    by_cases he : ∃ g : X ≃ₜ X, g x = d
    · obtain ⟨g, rfl⟩ := he
      refine (hx.image fun h ↦ h.trans g).mono fun h hh ↦ ?_
      change h x = g x at hh
      exact ⟨h.trans g.symm, by simp [hh], by ext; simp⟩
    · exact countable_empty.mono fun h hh ↦ (he ⟨h, hh⟩).elim
  obtain ⟨D, hc, hd⟩ := SeparableSpace.exists_countable_dense (α := X)
  have hcov : (⋃ d ∈ D, ⋃ h ∈ {g : X ≃ₜ X | g x = d}, h.symm '' D).Countable :=
    hc.biUnion fun d _ ↦ (fiber d).biUnion fun h _ ↦ hc.image _
  refine countable_univ_iff.mp (hcov.mono fun y _ ↦ ?_)
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out (insert x (insert y D)) D
    ((hc.insert y).insert x) (hd.mono ((subset_insert _ _).trans (subset_insert _ _))) hc hd
  have hmem : ∀ z ∈ insert x (insert y D), h z ∈ D :=
    fun _ hz ↦ hh ▸ mem_image_of_mem h hz
  refine mem_biUnion (hmem x (mem_insert _ _)) (mem_biUnion (x := h) rfl ?_)
  exact ⟨h y, hmem y (by simp), h.symm_apply_apply y⟩

/-- Every separable uniquely homogeneous CDH space is discrete. -/
theorem separable_cdh_uniquelyHomogeneous_discrete [UniquelyHomogeneousSpace X] :
    DiscreteTopology X := by
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    obtain ⟨x⟩ := h
    obtain ⟨g, _, hg⟩ := UniquelyHomogeneousSpace.out x x
    have : Countable X := countable_of_countable_stabilizer x
      ((countable_singleton g).mono fun f hf ↦ hg f hf)
    exact Classical.byContradiction fun hnd ↦ countable_not_discrete_not_cdh hnd inferInstance

end Stabilizer

/-- Countably many maps applied to finitely many representatives cover the space. -/
theorem countableHomeo_finitelyManyOrbits_countable [CountableHomeomorphismGroup X]
    [FinitelyManyOrbitsSpace X] : Countable X := by
  have : Countable (X ≃ₜ X) := CountableHomeomorphismGroup.out
  obtain ⟨S, hS, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  have : Finite S := hS.to_subtype
  refine Function.Surjective.countable (f := fun p : (X ≃ₜ X) × S ↦ p.1 p.2.val) fun x ↦ ?_
  obtain ⟨s, hs, h, hh⟩ := hcov x
  exact ⟨(h, ⟨s, hs⟩), hh⟩

/-- In a separable CDH space a countable group suffices, even with infinitely many orbits. -/
theorem separable_cdh_countableHomeo_countable [SeparableSpace X]
    [CountableDenseHomogeneousSpace X] [CountableHomeomorphismGroup X] : Countable X := by
  have : Countable (X ≃ₜ X) := CountableHomeomorphismGroup.out
  rcases isEmpty_or_nonempty X with h | ⟨⟨x⟩⟩
  · infer_instance
  exact countable_of_countable_stabilizer x (Set.to_countable _)

end TopologyByExample.HomeoGroups

namespace TopologyByExample.CdhOrbits

open CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- Any union of open orbits is clopen. -/
theorem isClopen_of_invariant [OpenOrbitsSpace X] {S : Set X}
    (hs : ∀ (h : X ≃ₜ X) (x : X), x ∈ S ↔ h x ∈ S) : IsClopen S := by
  have aux : ∀ T : Set X, (∀ (h : X ≃ₜ X) (x : X), x ∈ T → h x ∈ T) → IsOpen T := by
    intro T ht
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    exact Filter.mem_of_superset ((OpenOrbitsSpace.out x).mem_nhds (mem_orbit_self x))
      fun y ⟨h, hh⟩ ↦ hh ▸ ht h x hx
  exact ⟨isOpen_compl_iff.mp (aux Sᶜ fun h x ↦ mt (hs h x).mpr),
    aux S fun h x ↦ (hs h x).mp⟩

/-- An orbit is homogeneous in its subspace topology. -/
theorem homogeneous_orbit (p : X) : HomogeneousSpace (orbit p) := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨h, hh⟩ := exists_map_eq x.property y.property
  exact ⟨h.subtype fun _ ↦ (map_mem_orbit_iff h).symm, Subtype.ext hh⟩

variable [SecondCountableTopology X] [CountableDenseHomogeneousSpace X]

/-- Every orbit of a second-countable CDH space is itself CDH. -/
theorem cdh_orbit (p : X) : CountableDenseHomogeneousSpace (orbit p) := by
  have aux : ∀ D : Set (orbit p), Dense D → orbit p ⊆ closure (Subtype.val '' D) :=
    fun D hd x hx ↦ image_closure_subset_closure_image continuous_subtypeVal
      ⟨⟨x, hx⟩, hd _, rfl⟩
  refine ⟨fun A B hA hdA hB hdB ↦ ?_⟩
  obtain ⟨h, hh⟩ := exists_homeomorph_image_eq
    (image_subset_iff.mpr fun x _ ↦ x.property) (image_subset_iff.mpr fun x _ ↦ x.property)
    (hA.image _) (hB.image _) (aux A hdA) (aux B hdB)
  refine ⟨h.subtype fun _ ↦ (map_mem_orbit_iff h).symm, ?_⟩
  apply Set.image_injective.mpr Subtype.val_injective
  rw [image_image, ← hh, image_image]
  rfl

/-- The orbit partition has a countable set of representatives. -/
theorem countable_orbitQuotient : Countable (Quotient (homeoOrbitSetoid X)) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have := hc.to_subtype
  refine Function.Surjective.countable (f := fun d : D ↦ Quotient.mk (homeoOrbitSetoid X) d.val) ?_
  intro q
  obtain ⟨x, rfl⟩ := Quotient.mk_surjective q
  obtain ⟨y, hyD, hy⟩ := hd.exists_mem_open (isOpen_orbit x) ⟨x, mem_orbit_self x⟩
  exact ⟨⟨y, hyD⟩, (Quotient.sound (s := homeoOrbitSetoid X) hy).symm⟩

/-- Decomposition into at most countably many clopen homogeneous CDH orbits. -/
theorem decomposition (X : Type*) [TopologicalSpace X] [SecondCountableTopology X]
    [CountableDenseHomogeneousSpace X] :
    Countable (Quotient (homeoOrbitSetoid X)) ∧ ∀ p : X,
      IsClopen (orbit p) ∧ HomogeneousSpace (orbit p) ∧ CountableDenseHomogeneousSpace (orbit p) :=
  ⟨countable_orbitQuotient, fun p ↦
    ⟨⟨isClosed_orbit p, isOpen_orbit p⟩, homogeneous_orbit p, cdh_orbit p⟩⟩

/-- Every point having a countable open neighbourhood is isolated. -/
theorem isOpen_singleton_of_countable_open {U : Set X} (ho : IsOpen U) (hc : U.Countable)
    {x : X} (hx : x ∈ U) : IsOpen ({x} : Set X) := by
  obtain ⟨s, hs, hcov⟩ := (isClosed_orbit x).isLindelof.elim_countable_subcover
    (fun h : X ≃ₜ X ↦ h '' U) (fun h ↦ h.isOpenMap U ho)
    (fun y ⟨h, hh⟩ ↦ mem_iUnion.mpr ⟨h, x, hx, hh⟩)
  have : Countable (orbit x) := ((hs.biUnion fun h _ ↦ hc.image h).mono hcov).to_subtype
  have : DiscreteTopology (orbit x) := Classical.byContradiction fun hnd ↦
    HomeoGroups.countable_not_discrete_not_cdh hnd (cdh_orbit x)
  simpa using (isOpen_orbit x).isOpenEmbedding_subtypeVal.isOpenMap
    {⟨x, mem_orbit_self x⟩} (isOpen_discrete _)

/-- Every countable open subspace is discrete. -/
theorem discrete_of_countable_open {U : Set X} (ho : IsOpen U) (hc : U.Countable) :
    DiscreteTopology U := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  rw [← preimage_image_eq {x} (Subtype.val_injective (p := (· ∈ U))), image_singleton]
  exact (isOpen_singleton_of_countable_open ho hc x.property).preimage continuous_subtypeVal

/-- A countable space open-embedded in a second-countable CDH space is discrete. -/
theorem discrete_of_isOpenEmbedding {Y : Type*} [TopologicalSpace Y] [Countable Y]
    {f : Y → X} (hf : IsOpenEmbedding f) : DiscreteTopology Y := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun y ↦ ?_
  rw [← preimage_image_eq {y} hf.injective, image_singleton]
  exact (isOpen_singleton_of_countable_open hf.isOpen_range
    (countable_range f) (mem_range_self y)).preimage hf.continuous

/-- Each countable summand of a second-countable CDH sum is discrete. -/
theorem sum_discrete {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [SecondCountableTopology Y] [SecondCountableTopology Z]
    [CountableDenseHomogeneousSpace (Y ⊕ Z)] :
    (Countable Y → DiscreteTopology Y) ∧ (Countable Z → DiscreteTopology Z) :=
  ⟨fun _ ↦ discrete_of_isOpenEmbedding (X := Y ⊕ Z) IsOpenEmbedding.inl,
    fun _ ↦ discrete_of_isOpenEmbedding (X := Y ⊕ Z) IsOpenEmbedding.inr⟩

/-- Adding Baire space cannot make the rational numbers CDH. -/
theorem rationals_sum_baire_not_cdh : ¬CountableDenseHomogeneousSpace (ℚ ⊕ (ℕ → ℕ)) := by
  intro h
  have : DiscreteTopology ℚ := (sum_discrete (Y := ℚ) (Z := ℕ → ℕ)).1 inferInstance
  exact not_isOpen_singleton (0 : ℚ) (isOpen_discrete _)

end TopologyByExample.CdhOrbits
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.AdjoinIsolatedPoint
section _Consolidated_003

/-!
# Adjoining one isolated point

For a space without isolated points, the new point is fixed by every homeomorphism.
The sum inherits strong local homogeneity and countable dense homogeneity exactly
when the starting space has the respective property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- Adjoining a single isolated point preserves and reflects strong local homogeneity. -/
theorem sum_unit_slh_iff :
    StronglyLocallyHomogeneousSpace (X ⊕ Unit) ↔ StronglyLocallyHomogeneousSpace X :=
  sum_slh_iff.trans (and_iff_left subsingleton_stronglyLocallyHomogeneousSpace)

/-- Adjoining an isolated point preserves countable dense homogeneity. -/
theorem sum_unit_cdh [CountableDenseHomogeneousSpace X] :
    CountableDenseHomogeneousSpace (X ⊕ Unit) := by
  have : CountableDenseHomogeneousSpace Unit :=
    PolishSpaces.countableDenseHomogeneous_of_subsingleton
  exact PolishSpaces.sum_countableDenseHomogeneous

/-- On spaces without isolated points the same construction reflects countable dense
homogeneity, even without a separability assumption. -/
theorem sum_unit_cdh_iff (h : ¬HasIsolatedPoint X) :
    CountableDenseHomogeneousSpace (X ⊕ Unit) ↔ CountableDenseHomogeneousSpace X := by
  refine ⟨fun hc ↦ ?_, fun _ ↦ sum_unit_cdh⟩
  by_cases hs : SeparableSpace X
  · exact ((PolishSpaces.sum_cdh_iff_of_noIsolatedPoint_discrete h).mp hc).1
  · exact not_separable_countableDenseHomogeneous hs

/-- Every homeomorphism fixes the newly adjoined point if there were no isolated points. -/
theorem sum_unit_fix (h : ¬HasIsolatedPoint X) (e : (X ⊕ Unit) ≃ₜ (X ⊕ Unit)) :
    e (Sum.inr ()) = Sum.inr () := by
  obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv (sum_preserves_inl_of_noIso_discrete h) e
  exact congrArg Sum.inr (Subsingleton.elim (g ()) ())

/-- Adjoining an isolated point to a crowded space gives the homeomorphism fixed-point property. -/
theorem sum_unit_hfpp (h : ¬HasIsolatedPoint X) :
    HomeomorphismFixedPointProperty (X ⊕ Unit) :=
  ⟨fun e ↦ ⟨Sum.inr (), sum_unit_fix h e⟩⟩

/-- Adjoining an isolated point to a nonempty crowded space destroys homogeneity. -/
theorem sum_unit_not_homogeneous [Nonempty X] (h : ¬HasIsolatedPoint X) :
    ¬HomogeneousSpace (X ⊕ Unit) :=
  sum_not_homogeneous_of_inv (sum_preserves_inl_of_noIso_discrete h)

/-- Adjoining an isolated point to a homogeneous space gives open homeomorphism orbits. -/
theorem sum_unit_openOrbits [HomogeneousSpace X] : OpenOrbitsSpace (X ⊕ Unit) := by
  have : OpenOrbitsSpace X := homogeneous_openOrbits
  have : OpenOrbitsSpace Unit := subsingleton_openOrbitsSpace
  exact sum_openOrbits

/-- Nonmetrizability passes to the sum since the starting space embeds. -/
theorem sum_unit_not_metrizable (h : ¬MetrizableSpace X) :
    ¬MetrizableSpace (X ⊕ Unit) :=
  fun hm ↦ h (metrizableSpace_sum_iff.mp hm).1

/-- A homeomorphism of infinite order extends by fixing the new point. -/
theorem sum_unit_not_torsion (h : ¬TorsionHomeomorphismGroup X) :
    ¬TorsionHomeomorphismGroup (X ⊕ Unit) :=
  fun _ ↦ h (sum_torsion_reflects (Y := Unit)).1

end TopologyByExample.HomeoGroups
end

end _Consolidated_003
