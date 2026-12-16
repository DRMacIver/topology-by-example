/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
public import TopologyByExample.Theorems.PairLoops

/-!
# Ultraparacompact spaces have the homotopy type of their component spaces

Every component has a least point in the specialization preorder. Selecting one
such point per component gives a continuous section of the component quotient.
The resulting retraction is homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The blocks of a partition topology give disjoint refinements. -/
theorem PartitionTopologySpace.ultraparacompact_homotopy [h : PartitionTopologySpace X] :
    UltraparacompactSpace X := by
  have hop (x : X) : IsOpen (closure {x}) :=
    isClosed_compl_iff.mp (h.closed _ isClosed_closure.isOpen_compl)
  have sub {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) : closure {x} ⊆ U :=
    closure_minimal (singleton_subset_iff.mpr hx) (h.closed U ho)
  constructor
  intro U ho hc
  refine ⟨fun _ ↦ range (fun x : X ↦ closure {x}), fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact hop x
  · exact eq_univ_of_forall fun x ↦ ⟨_, ⟨x, rfl⟩, subset_closure rfl⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu, hx⟩ := Refinements.member hc x
    exact ⟨u, hu, sub (ho _ hu) hx⟩
  · rintro x _ ⟨⟨y, rfl⟩, hy⟩ _ ⟨⟨z, rfl⟩, hz⟩
    have he (a : X) (ha : x ∈ closure {a}) : closure {x} = closure {a} :=
      (sub (hop a) ha).antisymm (sub (hop x)
        ((specializes_iff_mem_closure.mpr ha).mem_open (hop x) (subset_closure rfl)))
    exact (he y hy).symm.trans (he z hz)

namespace UltraparacompactSpace

variable [h : UltraparacompactSpace X]

private theorem clopen_refinement (x : X) {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ v : Set X, IsClopen v ∧ x ∈ v ∧ ∃ u ∈ U, v ⊆ u := by
  obtain ⟨V, hv, hd⟩ := h.refineCover U ho hc
  obtain ⟨v, hm, hx⟩ := Refinements.member (hv 0).cover x
  refine ⟨v, ⟨isOpen_compl_iff.mp ?_, (hv 0).isOpen v hm⟩, hx, (hv 0).refines _ hm⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  obtain ⟨w, hw, hyw⟩ := Refinements.member (hv 0).cover y
  refine ⟨w, fun z hz hzv ↦ hy ?_, (hv 0).isOpen _ hw, hyw⟩
  exact (hd z ⟨hw, hz⟩ ⟨hm, hzv⟩ : w = v) ▸ hyw

/-- Each component lies in a clopen subset of any open set containing it. -/
theorem clopen_component (x : X) {U : Set X} (ho : IsOpen U) (hu : connectedComponent x ⊆ U) :
    ∃ v : Set X, IsClopen v ∧ x ∈ v ∧ v ⊆ U := by
  obtain ⟨v, hv, hx, u, hm, hs⟩ := clopen_refinement x (U := {U, (connectedComponent x)ᶜ})
    (by
      rintro _ (rfl | rfl)
      · exact ho
      exact isClosed_connectedComponent.isOpen_compl)
    (eq_univ_of_forall fun y ↦ by
      by_cases hy : y ∈ connectedComponent x
      · exact ⟨U, Or.inl rfl, hu hy⟩
      · exact ⟨_, Or.inr rfl, hy⟩)
  rcases hm with rfl | rfl
  · exact ⟨v, hv, hx, hs⟩
  exact (hs hx mem_connectedComponent).elim

/-- Distinct components can be separated by a clopen set. -/
theorem connectedQuasicomponents : ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  have hs : connectedComponent x ⊆ (connectedComponent y)ᶜ := by
    intro z hz hzy
    exact hy (connectedComponent_eq_iff_mem.mp
      ((connectedComponent_eq_iff_mem.mpr hzy).symm.trans (connectedComponent_eq_iff_mem.mpr hz)))
  obtain ⟨v, hv, hx, hvs⟩ := clopen_component x isClosed_connectedComponent.isOpen_compl hs
  exact ⟨v, hv, hx, fun h ↦ hvs h mem_connectedComponent⟩

/-- Every component has a point to which all its points specialize. -/
theorem least (x : X) : ∃ p : X, ∀ y ∈ connectedComponent x, y ⤳ p := by
  by_contra! hn
  let U := (fun y : X ↦ (closure {y})ᶜ) '' connectedComponent x
  obtain ⟨v, hv, hx, u, ⟨y, hy, rfl⟩, hs⟩ := clopen_refinement x (U := U)
    (by rintro _ ⟨_, _, rfl⟩; exact isClosed_closure.isOpen_compl)
    (eq_univ_of_forall fun p ↦ by
      obtain ⟨y, hy, hp⟩ := hn p
      exact ⟨_, ⟨y, hy, rfl⟩, fun h ↦ hp (specializes_iff_mem_closure.mpr h)⟩)
  exact hs (hv.connectedComponent_subset hx hy) (subset_closure rfl)

/-- A connected nonempty ultraparacompact space has a focal point. -/
theorem focal [PreconnectedSpace X] [Nonempty X] : HasFocalPoint X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨p, hp⟩ := least x
  rw [PreconnectedSpace.connectedComponent_eq_univ] at hp
  exact ⟨p, fun y ↦ hp y trivial⟩

/-- Selecting a least point in each component gives a homotopy inverse
to the quotient map onto connected components. -/
theorem homotopyEquiv : Nonempty (ContinuousMap.HomotopyEquiv X (ConnectedComponents X)) := by
  have hex (c : ConnectedComponents X) :
      ∃ p : X, ∀ x : X, ConnectedComponents.mk x = c → x ⤳ p := by
    obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe c
    obtain ⟨p, hp⟩ := least x
    exact ⟨p, fun y hy ↦ hp y (ConnectedComponents.coe_eq_coe'.mp hy)⟩
  choose s hs using hex
  have sec (x : X) : s (ConnectedComponents.mk x) ∈ connectedComponent x :=
    closure_minimal (singleton_subset_iff.mpr mem_connectedComponent) isClosed_connectedComponent
      (specializes_iff_mem_closure.mp (hs _ x rfl))
  have hcont : Continuous s := by
    rw [ConnectedComponents.isQuotientMap_coe.continuous_iff, continuous_def]
    intro U hu
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    have hsub : connectedComponent x ⊆ U := fun y hy ↦
      (hs _ y (ConnectedComponents.coe_eq_coe'.mpr hy)).mem_open hu hx
    obtain ⟨v, hv, hxv, hvU⟩ := clopen_component x hu hsub
    exact ⟨v, fun y hy ↦ hvU (hv.connectedComponent_subset hy (sec y)), hv.isOpen, hxv⟩
  let f : C(X, ConnectedComponents X) := ⟨_, ConnectedComponents.continuous_coe⟩
  let g : C(ConnectedComponents X, X) := ⟨s, hcont⟩
  have he : f.comp g = ContinuousMap.id _ := by
    ext c
    obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe c
    exact ConnectedComponents.coe_eq_coe'.mpr (sec x)
  exact ⟨f, g, (SpecializationContractions.homotopic_of_specializes
    (f := ContinuousMap.id X) (g := g.comp f) fun x ↦ hs _ x rfl).symm,
    he.symm ▸ ContinuousMap.Homotopic.refl _⟩

/-- The fundamental group vanishes at every point. -/
theorem fundamental (x : X) : Subsingleton (FundamentalGroup X x) := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  have := TotallyPathDisconnectedSpace.subsingleton_fundamentalGroup (e x)
  exact (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e x).injective.subsingleton

/-- All fundamental groups are abelian. -/
theorem abelian : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (fundamental x).elim _ _⟩

/-- All fundamental groups are finite. -/
theorem finitePiOne : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := fundamental x; infer_instance⟩

/-- All fundamental groups are torsion-free. -/
theorem torsionFreePiOne : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (fundamental x).elim _ _⟩

/-- Every loop contracts in the ambient space. -/
theorem semiSimple : LocalHomotopy.SemiSimple X := by
  have := finitePiOne (X := X)
  have := torsionFreePiOne (X := X)
  exact LocalHomotopy.semiSimple_of_finite_torsionFree

/-- All higher homotopy groups vanish. -/
theorem aspherical : AsphericalSpace X := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  have : AsphericalSpace (ConnectedComponents X) := TotallyPathDisconnectedSpace.asphericalSpace
  exact CWComplexes.asphericalSpace_of_homotopyEquiv e

/-- Positive singular homology vanishes over any commutative coefficient ring. -/
theorem positiveHomology (R : Type) [CommRing R] {n : ℕ} (hn : n ≠ 0) :
    Subsingleton (SingularHomology R X n) := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  have : Subsingleton (SingularHomology R (ConnectedComponents X) n) :=
    TotallyPathDisconnectedSpace.singularHomology_subsingleton R hn
  exact (CWComplexes.homotopyEquivSingularHomologyEquiv R e n).injective.subsingleton

/-- The first homology group vanishes. -/
theorem trivialFirst : TrivialFirstHomologySpace X :=
  ⟨positiveHomology ℤ one_ne_zero⟩

/-- Integer homology is torsion-free in every degree. -/
theorem torsionFree : TorsionFreeHomologySpace X := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  exact (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr
    TotallyPathDisconnectedSpace.torsionFreeHomologySpace

/-- Integral homology is finitely generated precisely when there are finitely many components. -/
theorem fg_iff : FinitelyGeneratedHomologySpace X ↔ Finite (ConnectedComponents X) := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  exact (CWComplexes.finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).trans
    TotallyPathDisconnectedSpace.finitelyGeneratedHomologySpace_iff_finite

/-- A nonempty ultraparacompact space cannot have Euler characteristic zero. -/
theorem not_eulerZero [Nonempty X] : ¬ EulerCharacteristicZeroSpace X := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  exact mt (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mp
    TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace

end UltraparacompactSpace

end TopologyByExample
