/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.General.Bundle11
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle05
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# `TopologyByExample.Theorems.Polish.Bundle16`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CdhOrbits
section _Consolidated_001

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

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CdhLocalConnectedness
section _Consolidated_002

/-!
# A local connectedness criterion using countable dense homogeneity

If each point lies on a nondegenerate continuum, one can close a countable
dense set under the choice of nearby points in small connected pieces.
A component of an open set with empty interior then contradicts countable
dense homogeneity, by choosing a second dense set with just one point on it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] [T2Space X] [SecondCountableTopology X]
  [CountableDenseHomogeneousSpace X] [HomogeneousSpace X]

omit [CountableDenseHomogeneousSpace X] in
private theorem dense_with_companions (hn : ¬PunctiformSpace X) :
    ∃ E : Set X, E.Countable ∧ Dense E ∧ ∀ x ∈ E, ∀ U ∈ 𝓝 x,
      ∃ y ∈ E, y ≠ x ∧ y ∈ connectedComponentIn U x := by
  classical
  obtain ⟨K,hk,hc,hne⟩ : ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ ¬ K.Subsingleton := by
    by_contra! h
    exact hn ⟨h⟩
  obtain ⟨a,ha,b,hb,hab⟩ := not_subsingleton_iff.mp hne
  obtain ⟨D,hd,hd'⟩ := exists_countable_dense X
  obtain ⟨B,hB,_,hbase⟩ := exists_countable_basis X
  have := hB.to_subtype
  have step (x : X) (V : B) : ∃ y : X, x ∈ V.val → y ≠ x ∧ y ∈ connectedComponentIn V.val x := by
    by_cases hx : x ∈ V.val
    · obtain ⟨e,he⟩ := HomogeneousSpace.out a x
      obtain ⟨S,hsv,hxs,hs,hsn⟩ := exists_small_preconnected (hk.image e.continuous)
        (IsConnected.image ⟨⟨a,ha⟩,hc⟩ e e.continuous.continuousOn)
        (fun h ↦ hab (e.injective (h (mem_image_of_mem e ha) (mem_image_of_mem e hb))))
        (show x ∈ e '' K from ⟨a,ha,he⟩) ((hbase.isOpen V.property).mem_nhds hx)
      obtain ⟨y,hy,hne⟩ := (show ∃ y ∈ S, y ≠ x by
        by_contra! h
        exact hsn fun p hp q hq ↦ (h p hp).trans (h q hq).symm)
      exact ⟨y,fun _ ↦ ⟨hne,hs.subset_connectedComponentIn hxs hsv hy⟩⟩
    exact ⟨x,fun h ↦ (hx h).elim⟩
  choose f hf using step
  let A : ℕ → Set X := Nat.rec D (fun _ S ↦ ⋃ x ∈ S, range (f x))
  have count (n : ℕ) : (A n).Countable := by
    induction n with
    | zero => exact hd
    | succ n ih => exact ih.biUnion fun x _ ↦ countable_range (f x)
  refine ⟨⋃ n, A n,countable_iUnion count,hd'.mono (subset_iUnion A 0),?_⟩
  intro x hx U hu
  obtain ⟨n,hx⟩ := mem_iUnion.mp hx
  obtain ⟨V,hV,hxV,hvu⟩ := hbase.mem_nhds_iff.mp hu
  let i : B := ⟨V,hV⟩
  obtain ⟨hne,hmem⟩ := hf x i hxV
  exact ⟨f x i, mem_iUnion.mpr ⟨n+1,mem_iUnion₂.mpr ⟨x,hx,mem_range_self i⟩⟩,
    hne,connectedComponentIn_mono x hvu hmem⟩

/-- Every component of every open set has nonempty interior under the hypotheses. -/
theorem component_interior_of_homogeneous_cdh (hn : ¬PunctiformSpace X) {V : Set X}
    (hv : IsOpen V) {x : X} (hx : x ∈ V) :
    (interior (connectedComponentIn V x)).Nonempty := by
  obtain ⟨E,he,hd,hw⟩ := dense_with_companions hn
  by_contra h
  have hc := interior_eq_empty_iff_dense_compl.mp (not_nonempty_iff_eq_empty.mp h)
  obtain ⟨D,hs,hD,hdD⟩ := hc.exists_countable_dense_subset
  obtain ⟨f,hf⟩ := CountableDenseHomogeneousSpace.out E (insert x D) he hd (hD.insert x)
    (hdD.mono (subset_insert _ _))
  obtain ⟨a,ha,rfl⟩ := (show x ∈ f '' E by rw [hf]; exact mem_insert _ _)
  obtain ⟨b,hb,hne,hb'⟩ := hw a ha _ ((hv.preimage f.continuous).mem_nhds hx)
  have hm : f b ∈ connectedComponentIn V (f a) := by
    have hh := f.continuous.continuousOn.image_connectedComponentIn_subset
      (show a ∈ f ⁻¹' V from hx) (mem_image_of_mem f hb')
    rwa [image_preimage_eq _ f.surjective] at hh
  have hbD : f b ∈ insert (f a) D := hf ▸ mem_image_of_mem f hb
  exact hs (hbD.resolve_left fun h ↦ hne (f.injective h)) hm

/-- Homogeneous countable dense homogeneous second-countable regular Hausdorff Baire spaces
are locally connected as soon as they contain a nondegenerate continuum. -/
theorem homogeneous_cdh_not_punctiform_locallyConnected [RegularSpace X] [BaireSpace X]
    (hn : ¬PunctiformSpace X) : LocallyConnectedSpace X := by
  obtain ⟨D,hd,ht⟩ := exists_countable_dense X
  obtain ⟨B,hB,_,hbase⟩ := exists_countable_basis X
  have := hd.to_subtype
  have := hB.to_subtype
  let F (i : B × D) := closure (connectedComponentIn i.1.val i.2.val)
  have hdense : Dense (⋂ i, (frontier (F i))ᶜ) := by
    refine dense_iInter_of_isOpen (fun _ ↦ isClosed_frontier.isOpen_compl) fun i ↦ ?_
    rw [← interior_eq_empty_iff_dense_compl]
    exact interior_frontier isClosed_closure
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro y U hU
  have : Nonempty X := ⟨y⟩
  obtain ⟨x,hx⟩ := hdense.nonempty
  obtain ⟨f,hf⟩ := HomogeneousSpace.out x y
  obtain ⟨V,hv,hxv,hsub⟩ := hbase.exists_closure_subset
    (show f ⁻¹' U ∈ 𝓝 x from f.continuous.continuousAt.preimage_mem_nhds (hf.symm ▸ hU))
  obtain ⟨d,hdd,hds⟩ := ht.exists_mem_open isOpen_interior
    (component_interior_of_homogeneous_cdh hn (hbase.isOpen hv) hxv)
  let i : B × D := (⟨V,hv⟩,⟨d,hdd⟩)
  have hxi : x ∈ F i := by
    apply subset_closure
    change x ∈ connectedComponentIn V d
    rw [← connectedComponentIn_eq (interior_subset hds)]
    exact mem_connectedComponentIn hxv
  have hmem : x ∈ interior (F i) := by
    by_contra h
    exact mem_iInter.mp hx i ⟨subset_closure hxi,h⟩
  refine ⟨f '' F i,?_,isPreconnected_connectedComponentIn.closure.image f
    f.continuous.continuousOn,image_subset_iff.mpr ?_⟩
  · rw [← hf]
    exact f.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hmem)
  exact (closure_mono (connectedComponentIn_subset V d)).trans hsub

end TopologyByExample.PolishSpaces

namespace TopologyByExample.PolishSpaces

open CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- A totally path disconnected Polish CDH space is punctiform. -/
theorem punctiform_of_polish_cdh_tpd [IsCompletelyMetrizableSpace X] [SeparableSpace X]
    [CountableDenseHomogeneousSpace X]
    [TotallyPathDisconnectedSpace X] : PunctiformSpace X := by
  let _ := upgradeIsCompletelyMetrizable X
  refine ⟨fun K hk hc x hx y hy ↦ ?_⟩
  obtain ⟨ho, hhom, hcdh⟩ := (CdhOrbits.decomposition X).2 x
  have hsub := hc.subset_isClopen ho ⟨x, hx, mem_orbit_self x⟩
  have hp : PunctiformSpace (orbit x) := by
    by_contra hn
    have : IsCompletelyMetrizableSpace (orbit x) := ho.isClosed.isCompletelyMetrizableSpace
    have : TotallyPathDisconnectedSpace (orbit x) :=
      TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal
    have := homogeneous_cdh_not_punctiform_locallyConnected hn
    have : DiscreteTopology (orbit x) :=
      locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
    exact hn totallyDisconnected_punctiform
  let T := (Subtype.val : orbit x → X) ⁻¹' K
  have he : Subtype.val '' T = K := image_preimage_eq_of_subset (by
    rwa [Subtype.range_val])
  have htk : IsCompact T := IsInducing.subtypeVal.isCompact_iff.mpr (he.symm ▸ hk)
  have htc : IsPreconnected T := IsInducing.subtypeVal.isPreconnected_image.mp (he.symm ▸ hc)
  exact congrArg Subtype.val (hp.out T htk htc (x := ⟨x, hsub hx⟩) hx (y := ⟨y, hsub hy⟩) hy)

end TopologyByExample.PolishSpaces

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CdhStabilizers
section _Consolidated_003

/-!
# Cardinalities of finite pointwise stabilizers in CDH spaces

Encode sequences by their graphs outside a countable dense set. Countable dense homogeneity
transports all resulting sets to a fixed target. Normalizing the transports on a finite set
costs only a countable factor. In a Hausdorff space restriction to a dense set gives the
matching upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- The homeomorphisms fixing every point of a set. -/
def pointwiseStabilizer (F : Set X) : Set (X ≃ₜ X) := {h | ∀ x ∈ F, h x = x}

/-- Encode a family of distinct homeomorphisms by their restrictions to a set and
the residual homeomorphisms fixing that set pointwise. -/
private theorem nonempty_embedding_restriction_stabilizer {I : Type*} {F D : Set X}
    (g : I → (X ≃ₜ X)) (hg : Function.Injective g) (hm : ∀ i, MapsTo (g i) F D) :
    Nonempty (I ↪ ((F → D) × pointwiseStabilizer F)) := by
  classical
  let r : I → F → D := fun i x ↦ ⟨g i x, hm i x.property⟩
  choose rep hrep using fun t : range r ↦ t.property
  let k (i : I) := rep ⟨r i, mem_range_self i⟩
  have hk (i : I) : r (k i) = r i := hrep _
  have hfix (i : I) : (g i).trans (g (k i)).symm ∈ pointwiseStabilizer F := by
    intro x hx
    have he : g (k i) x = g i x := congrArg Subtype.val (congrFun (hk i) ⟨x, hx⟩)
    exact ((g (k i)).symm_apply_eq).mpr he.symm
  refine ⟨⟨fun i ↦ (r i, ⟨_, hfix i⟩), ?_⟩⟩
  intro i j he
  have hr : r i = r j := congrArg Prod.fst he
  have heq : k i = k j := congrArg rep (Subtype.ext hr)
  have ht : (g i).trans (g (k i)).symm = (g j).trans (g (k j)).symm :=
    congrArg (fun z ↦ z.2.val) he
  rw [heq] at ht
  apply hg
  ext x
  exact (g (k j)).symm.injective (congrArg (fun h : X ≃ₜ X ↦ h x) ht)

section Separable

variable [SeparableSpace X] [CountableDenseHomogeneousSpace X]

/-- With no separation assumption, the pointwise stabilizer of a finite set in a non-discrete
separable CDH space has at least as many elements as there are sequences in the space. -/
theorem power_aleph0_le_pointwiseStabilizer (hnd : ¬DiscreteTopology X)
    {F : Set X} (hF : F.Finite) : #X ^ ℵ₀ ≤ #(pointwiseStabilizer F) := by
  classical
  have : Uncountable X := by
    rw [uncountable_iff_not_countable]
    exact fun _ ↦ countable_not_discrete_not_cdh hnd inferInstance
  obtain ⟨S, hc, hd⟩ := exists_countable_dense X
  let D := S ∪ F
  have hD : D.Countable := hc.union hF.countable
  have hdD : Dense D := hd.mono subset_union_left
  have hsize : #(ℕ × X) = #(Dᶜ : Set X) := by
    rw [mk_compl_of_infinite D ((le_aleph0_iff_set_countable.mpr hD).trans_lt aleph0_lt_mk)]
    simp [mk_prod]
  obtain ⟨e⟩ := Cardinal.eq.mp hsize
  let code (s : ℕ → X) (n : ℕ) := (e (n, s n)).val
  let A (s : ℕ → X) := D ∪ range (code s)
  have hA : Function.Injective A := by
    intro s t h
    funext n
    have hm : code s n ∈ A t := h ▸ (show code s n ∈ A s from Or.inr (mem_range_self n))
    obtain ⟨m, he⟩ := hm.resolve_left (e (n, s n)).property
    have hp : (m, t m) = (n, s n) := e.injective (Subtype.ext he)
    obtain ⟨rfl, heq⟩ := Prod.mk.inj hp
    exact heq.symm
  choose g hg using fun s ↦ CountableDenseHomogeneousSpace.out (A s) D
    (hD.union (countable_range _)) (hdD.mono subset_union_left) hD hdD
  have hinj : Function.Injective g := by
    intro s t he
    apply hA
    apply Set.image_injective.mpr (g t).injective
    rw [hg t, ← he, hg s]
  have hm (s) : MapsTo (g s) F D := fun x hx ↦
    hg s ▸ mem_image_of_mem (g s) (show x ∈ A s from Or.inl (Or.inr hx))
  obtain ⟨emb⟩ := nonempty_embedding_restriction_stabilizer g hinj hm
  have hbound : #X ^ ℵ₀ ≤ #(F → D) * #(pointwiseStabilizer F) := by
    simpa [mk_prod, mk_arrow] using mk_le_of_injective emb.injective
  have : Finite F := hF.to_subtype
  have : Countable D := hD.to_subtype
  have hlt : ℵ₀ < #X ^ ℵ₀ := aleph0_lt_continuum.trans_le
    (power_le_power_right (two_le_iff.mpr (exists_pair_ne X)))
  exact le_of_not_gt fun h ↦ (mul_lt_of_lt hlt.le (mk_le_aleph0.trans_lt hlt) h).not_ge hbound

/-- In particular, the pointwise stabilizer of any finite set has size at least continuum. -/
theorem continuum_le_pointwiseStabilizer (hnd : ¬DiscreteTopology X)
    {F : Set X} (hF : F.Finite) : 𝔠 ≤ #(pointwiseStabilizer F) := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hnd inferInstance
  exact (power_le_power_right (two_le_iff.mpr (exists_pair_ne X))).trans
    (power_aleph0_le_pointwiseStabilizer hnd hF)

/-- For Hausdorff spaces the bound is exact, including for the empty fixed set. -/
theorem mk_pointwiseStabilizer [T2Space X] (hnd : ¬DiscreteTopology X)
    {F : Set X} (hF : F.Finite) : #(pointwiseStabilizer F) = #X ^ ℵ₀ := by
  refine le_antisymm ?_ (power_aleph0_le_pointwiseStabilizer hnd hF)
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let r : pointwiseStabilizer F → D → X := fun g x ↦ g.val x
  have hr : Function.Injective r := by
    intro g h he
    apply Subtype.ext
    exact Homeomorph.ext fun x ↦ congrFun (Continuous.ext_on hd g.val.continuous h.val.continuous
      (fun y hy ↦ congrFun he ⟨y, hy⟩)) x
  have : Nonempty X := not_isEmpty_iff.mp fun _ ↦ hnd inferInstance
  apply (mk_le_of_injective hr).trans
  rw [mk_arrow, lift_id, lift_id]
  exact power_le_power_left (mk_ne_zero _) (le_aleph0_iff_set_countable.mpr hc)

end Separable

/-- A second-countable T₀ space has at most continuum many homeomorphisms. Each is determined
by the pairs of basic opens for which it maps the first into the second. -/
theorem mk_homeomorph_le_continuum [SecondCountableTopology X] [T0Space X] :
    #(X ≃ₜ X) ≤ 𝔠 := by
  obtain ⟨b, hc, _, hb⟩ := exists_countable_basis X
  have : Countable b := hc.to_subtype
  let code : (X ≃ₜ X) → Set (b × b) := fun g ↦ {p | MapsTo g p.1.val p.2.val}
  have hinj : Function.Injective code := by
    intro g h he
    ext x
    apply hb.eq_iff.mpr
    intro V hV
    have aux (f : X ≃ₜ X) : f x ∈ V ↔ ∃ U : b, x ∈ U.val ∧ (U, ⟨V, hV⟩) ∈ code f := by
      refine ⟨fun hx ↦ ?_, fun ⟨_, hx, hm⟩ ↦ hm hx⟩
      obtain ⟨U, hU, hxU, hUV⟩ := hb.exists_subset_of_mem_open
        (show x ∈ f ⁻¹' V from hx) ((hb.isOpen hV).preimage f.continuous)
      exact ⟨⟨U, hU⟩, hxU, hUV⟩
    rw [aux g, aux h, he]
  apply (mk_le_of_injective hinj).trans
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

/-- Second countability gives an exact continuum bound without a separation assumption. -/
theorem mk_pointwiseStabilizer_of_secondCountable [SecondCountableTopology X]
    [CountableDenseHomogeneousSpace X] (hnd : ¬DiscreteTopology X) {F : Set X} (hF : F.Finite) :
    #(pointwiseStabilizer F) = 𝔠 := by
  have : T0Space X := separable_cdh_t0Space
  refine le_antisymm (le_trans ?_ (mk_homeomorph_le_continuum (X := X)))
    (continuum_le_pointwiseStabilizer hnd hF)
  exact mk_le_of_injective (Subtype.val_injective (p := (· ∈ pointwiseStabilizer F)))

end TopologyByExample.HomeoGroups

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PolishCdhPunctiform
section _Consolidated_004

/-!
# Orbits of Polish CDH spaces with countable dispersion sets

The clopen orbits of a Polish countable dense homogeneous space inherit any
countable dispersion set by restriction. An orbit containing a nondegenerate
continuum must then be locally connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

open CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- A countable dispersion set restricts to each subspace. -/
theorem hasCountableDispersionSet_subspace [HasCountableDispersionSet X] (S : Set X) :
    HasCountableDispersionSet S := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  refine ⟨Subtype.val ⁻¹' D, hd.preimage Subtype.val_injective, fun t hsub hc x hx y hy ↦ ?_⟩
  exact Subtype.ext (ht _ (image_subset_iff.mpr hsub)
    (hc.image Subtype.val continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

/-- In a totally path disconnected Polish CDH space a countable dispersion set
forces punctiformity. -/
theorem punctiform_of_polish_cdh_cds_tpd [IsCompletelyMetrizableSpace X] [SeparableSpace X]
    [CountableDenseHomogeneousSpace X] [HasCountableDispersionSet X]
    [TotallyPathDisconnectedSpace X] : PunctiformSpace X := by
  let _ := upgradeIsCompletelyMetrizable X
  refine ⟨fun K hk hc x hx y hy ↦ ?_⟩
  obtain ⟨ho, hhom, _⟩ := (CdhOrbits.decomposition X).2 x
  have hsub := hc.subset_isClopen ho ⟨x, hx, mem_orbit_self x⟩
  have hp : PunctiformSpace (orbit x) := by
    by_contra hn
    have : IsCompletelyMetrizableSpace (orbit x) := ho.isClosed.isCompletelyMetrizableSpace
    have := hasCountableDispersionSet_subspace (orbit x)
    have : TotallyPathDisconnectedSpace (orbit x) :=
      TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal
    have := locallyConnected_of_homogeneous_cds_not_punctiform hn
    have : DiscreteTopology (orbit x) :=
      locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
    exact hn totallyDisconnected_punctiform
  let T := (Subtype.val : orbit x → X) ⁻¹' K
  have he : Subtype.val '' T = K := image_preimage_eq_of_subset (by
    rwa [Subtype.range_val])
  have htk : IsCompact T := IsInducing.subtypeVal.isCompact_iff.mpr (he.symm ▸ hk)
  have htc : IsPreconnected T := IsInducing.subtypeVal.isPreconnected_image.mp (he.symm ▸ hc)
  exact congrArg Subtype.val (hp.out T htk htc (x := ⟨x, hsub hx⟩) hx (y := ⟨y, hsub hy⟩) hy)

/-- A locally connected Polish CDH space with a countable dispersion set is locally compact. -/
theorem locallyCompact_of_polish_cdh_cds_locallyConnected [IsCompletelyMetrizableSpace X]
    [SeparableSpace X] [CountableDenseHomogeneousSpace X] [HasCountableDispersionSet X]
    [LocallyConnectedSpace X] : LocallyCompactSpace X := by
  let _ := upgradeIsCompletelyMetrizable X
  have : WeaklyLocallyCompactSpace X := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨ho, hhom, hcdh⟩ := (CdhOrbits.decomposition X).2 x
    have : LocallyCompactSpace (orbit x) := by
      by_contra hn
      have := homogeneous_t2_not_locallyCompact_nowhereLocallyCompact hn
      have := hasCountableDispersionSet_subspace (orbit x)
      have : PunctiformSpace (orbit x) := punctiform_of_cdh_countableDispersionSet
      have : TotallyPathDisconnectedSpace (orbit x) := punctiform_totallyPathDisconnected
      have : IsCompletelyMetrizableSpace (orbit x) := ho.isClosed.isCompletelyMetrizableSpace
      have := ho.isOpen.locallyConnectedSpace
      have : DiscreteTopology (orbit x) :=
        locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
      exact hn inferInstance
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds (⟨x, mem_orbit_self x⟩ : orbit x)
    exact ⟨Subtype.val '' K, hk.image continuous_subtypeVal,
      ho.isOpen.isOpenEmbedding_subtypeVal.isOpenMap.image_mem_nhds hx⟩
  infer_instance

end TopologyByExample.PolishSpaces

end

end _Consolidated_004
