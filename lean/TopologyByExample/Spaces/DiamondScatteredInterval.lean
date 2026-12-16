/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DiamondScatteredProperties
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.ScatteredZeroDimensional
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SparseTwin059

/-!
# Counterexamples to Conjectures 3a and 3b under the diamond principle

Assuming `Diamond`, we construct two perfectly normal, Hausdorff, scattered spaces that are not
zero-dimensional, by collapsing one or both endpoint fibres of the diamond scattered space
`BaseSpace h` over the unit interval `[0, 1]`:

* `SpaceTS h`: collapsing `proj⁻¹({0})` to a single point yields a Hausdorff, perfectly normal,
  totally separated, scattered, countably metacompact space that is not zero-dimensional.
* `SpaceNotTS h`: collapsing `proj⁻¹({0})` and `proj⁻¹({1})` to two distinct points yields a
  Hausdorff, perfectly normal, scattered, countably metacompact space that is neither totally
  separated nor zero-dimensional.

Both spaces refute Conjecture 3a (`PerfectlyNormal ∧ Scattered ⇒ ZeroDimensional`), Conjecture 3b
(`CompletelyNormal ∧ T₂ ∧ Scattered ⇒ ZeroDimensional`), and
`Normal ∧ T₂ ∧ Scattered ⇒ ZeroDimensional` under `Diamond`, and together witness both unresolved
perfectly normal rows in the 28-property study.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.Conj3ScatteredNormalZD

open OrdinalCombinatorics

/-! ### Instantiation from `Diamond` -/

/-- Fixed `DiamondData` chosen from `Diamond`. -/
def diamondData (h : Diamond) : DiamondData :=
  Classical.choice (Diamond.exists_diamondData h)

/-- The base diamond scattered space over `[0, 1]`. -/
abbrev BaseSpace (h : Diamond) : Type :=
  SpaceOf (diamondData h)

/-- The closed fibre over `0 ∈ [0, 1]`. -/
def zeroFibre (h : Diamond) : Set (BaseSpace h) :=
  projOf (diamondData h) ⁻¹' {(0 : I)}

/-- The closed fibre over `1 ∈ [0, 1]`. -/
def oneFibre (h : Diamond) : Set (BaseSpace h) :=
  projOf (diamondData h) ⁻¹' {(1 : I)}

theorem isClosed_zeroFibre (h : Diamond) : IsClosed (zeroFibre h) :=
  isClosed_singleton.preimage (continuous_projOf (diamondData h))

theorem isClosed_oneFibre (h : Diamond) : IsClosed (oneFibre h) :=
  isClosed_singleton.preimage (continuous_projOf (diamondData h))

theorem disjoint_zeroFibre_oneFibre (h : Diamond) : Disjoint (zeroFibre h) (oneFibre h) := by
  rw [Set.disjoint_left]
  intro p hp0 hp1
  exact zero_ne_one ((mem_singleton_iff.1 hp0).symm.trans (mem_singleton_iff.1 hp1))

theorem nonempty_zeroFibre (h : Diamond) : (zeroFibre h).Nonempty := by
  let ξ := (diamondData h).coord.symm (0 : I)
  let p0 : Point := ⟨ξ, ξ, 0, le_rfl⟩
  let p : BaseSpace h := p0
  exact ⟨p, (diamondData h).coord.apply_symm_apply (0 : I)⟩

theorem nonempty_oneFibre (h : Diamond) : (oneFibre h).Nonempty := by
  let ξ := (diamondData h).coord.symm (1 : I)
  let p0 : Point := ⟨ξ, ξ, 0, le_rfl⟩
  let p : BaseSpace h := p0
  exact ⟨p, (diamondData h).coord.apply_symm_apply (1 : I)⟩

/-! ### Space 1: Totally separated, perfectly normal, scattered, not zero-dimensional -/

/-- The quotient of `BaseSpace h` obtained by collapsing the zero fibre to a single point. -/
abbrev SpaceTS (h : Diamond) : Type :=
  CollapseOne (BaseSpace h) (zeroFibre h)

namespace SpaceTS

variable (h : Diamond)

instance instNonempty : Nonempty (SpaceTS h) := ⟨.pt⟩

instance instNontrivial : Nontrivial (SpaceTS h) := by
  obtain ⟨p, hp1⟩ := nonempty_oneFibre h
  have hp0 : p ∉ zeroFibre h := Set.disjoint_right.1 (disjoint_zeroFibre_oneFibre h) hp1
  exact ⟨⟨.pt, .of ⟨p, hp0⟩, by intro heq; cases heq⟩⟩

instance instT2Space : T2Space (SpaceTS h) :=
  t2Space_collapseOne (isClosed_zeroFibre h) (nonempty_zeroFibre h)

instance instPerfectlyNormalSpace : PerfectlyNormalSpace (SpaceTS h) :=
  perfectlyNormalSpace_collapseOne (isClosed_zeroFibre h) (nonempty_zeroFibre h)

instance instScatteredSpace : ScatteredSpace (SpaceTS h) :=
  scatteredSpace_collapseOne (isClosed_zeroFibre h)

instance instTotallySeparatedSpace : TotallySeparatedSpace (SpaceTS h) :=
  totallySeparatedSpace_collapseOne (isClosed_zeroFibre h)

theorem t0Space : T0Space (SpaceTS h) := inferInstance
theorem t1Space : T1Space (SpaceTS h) := inferInstance
theorem t2Space : T2Space (SpaceTS h) := inferInstance
theorem t25Space : T25Space (SpaceTS h) := inferInstance
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace (SpaceTS h) := inferInstance
theorem regularSpace : RegularSpace (SpaceTS h) := inferInstance
theorem completelyRegularSpace : CompletelyRegularSpace (SpaceTS h) := inferInstance
theorem normalSpace : NormalSpace (SpaceTS h) := inferInstance
theorem completelyNormalSpace : CompletelyNormalSpace (SpaceTS h) := inferInstance
theorem perfectlyNormalSpace : PerfectlyNormalSpace (SpaceTS h) := inferInstance
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace (SpaceTS h) := inferInstance
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace (SpaceTS h) := inferInstance
theorem totallySeparatedSpace : TotallySeparatedSpace (SpaceTS h) := inferInstance
theorem scatteredSpace : ScatteredSpace (SpaceTS h) := inferInstance

theorem countablyMetacompactSpace : CountablyMetacompactSpace (SpaceTS h) :=
  inferInstance

theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace (SpaceTS h) :=
  not_zeroDimensionalSpace_collapseOne (isClosed_oneFibre h)
    (disjoint_zeroFibre_oneFibre h) (not_clopen_sep_zero_one (diamondData h))

theorem not_discreteTopology : ¬ DiscreteTopology (SpaceTS h) := fun _ ↦
  not_zeroDimensionalSpace h inferInstance

theorem not_metrizableSpace : ¬ MetrizableSpace (SpaceTS h) := fun _ ↦
  not_zeroDimensionalSpace h zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace

theorem not_isCompletelyMetrizableSpace : ¬ IsCompletelyMetrizableSpace (SpaceTS h) := fun _ ↦
  not_metrizableSpace h inferInstance

theorem not_preconnectedSpace : ¬ PreconnectedSpace (SpaceTS h) := fun hpc ↦
  not_subsingleton (SpaceTS h)
    ⟨fun x y ↦ hpc.isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y)⟩

theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace (SpaceTS h) := fun _ ↦
  not_preconnectedSpace h inferInstance

theorem not_injectivelyPathConnectedSpace : ¬ InjectivelyPathConnectedSpace (SpaceTS h) := fun _ ↦
  not_pathPreconnectedSpace h inferInstance

theorem not_biconnectedSpace : ¬ BiconnectedSpace (SpaceTS h) := fun _ ↦
  not_preconnectedSpace h BiconnectedSpace.toPreconnectedSpace

theorem not_hasDispersionPoint : ¬ HasDispersionPoint (SpaceTS h) := fun _ ↦
  not_preconnectedSpace h HasDispersionPoint.toPreconnectedSpace

theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace (SpaceTS h) := fun _ ↦
  not_preconnectedSpace h inferInstance

theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace (SpaceTS h) := fun _ ↦ by
  have : DiscreteTopology (SpaceTS h) :=
    discreteTopology_iff_isOpen_singleton.2 fun x ↦ by
      have hc : connectedComponent x = {x} :=
        (isPreconnected_connectedComponent.subsingleton).eq_singleton_of_mem
          mem_connectedComponent
      exact hc ▸ isOpen_connectedComponent
  exact not_discreteTopology h this

theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace (SpaceTS h) := fun _ ↦
  not_locallyConnectedSpace h inferInstance

theorem not_locallyInjectivelyPathConnectedSpace : ¬ LocallyInjectivelyPathConnectedSpace
    (SpaceTS h) := fun _ ↦
  not_locallyPathConnectedSpace h inferInstance

end SpaceTS

/-! ### Space 2: Not totally separated, perfectly normal, scattered, not zero-dimensional -/

/-- The quotient of `BaseSpace h` obtained by collapsing both endpoint fibres `0` and `1` to
distinct points. -/
abbrev SpaceNotTS (h : Diamond) : Type :=
  CollapseTwo (BaseSpace h) (zeroFibre h) (oneFibre h)

namespace SpaceNotTS

variable (h : Diamond)

instance instNonempty : Nonempty (SpaceNotTS h) := ⟨.ptA⟩

instance instNontrivial : Nontrivial (SpaceNotTS h) :=
  ⟨⟨.ptA, .ptB, by intro heq; cases heq⟩⟩

instance instT2Space : T2Space (SpaceNotTS h) :=
  t2Space_collapseTwo (isClosed_zeroFibre h) (isClosed_oneFibre h)
    (disjoint_zeroFibre_oneFibre h) (nonempty_zeroFibre h) (nonempty_oneFibre h)

instance instPerfectlyNormalSpace : PerfectlyNormalSpace (SpaceNotTS h) :=
  perfectlyNormalSpace_collapseTwo (isClosed_zeroFibre h) (isClosed_oneFibre h)
    (disjoint_zeroFibre_oneFibre h) (nonempty_zeroFibre h) (nonempty_oneFibre h)

instance instScatteredSpace : ScatteredSpace (SpaceNotTS h) :=
  scatteredSpace_collapseTwo (isClosed_zeroFibre h) (isClosed_oneFibre h)
    (disjoint_zeroFibre_oneFibre h) (nonempty_zeroFibre h) (nonempty_oneFibre h)

theorem t0Space : T0Space (SpaceNotTS h) := inferInstance
theorem t1Space : T1Space (SpaceNotTS h) := inferInstance
theorem t2Space : T2Space (SpaceNotTS h) := inferInstance
theorem t25Space : T25Space (SpaceNotTS h) := inferInstance
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace (SpaceNotTS h) := inferInstance
theorem regularSpace : RegularSpace (SpaceNotTS h) := inferInstance
theorem completelyRegularSpace : CompletelyRegularSpace (SpaceNotTS h) := inferInstance
theorem normalSpace : NormalSpace (SpaceNotTS h) := inferInstance
theorem completelyNormalSpace : CompletelyNormalSpace (SpaceNotTS h) := inferInstance
theorem perfectlyNormalSpace : PerfectlyNormalSpace (SpaceNotTS h) := inferInstance
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace (SpaceNotTS h) := inferInstance
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace (SpaceNotTS h) := inferInstance
theorem scatteredSpace : ScatteredSpace (SpaceNotTS h) := inferInstance
theorem countablyMetacompactSpace : CountablyMetacompactSpace (SpaceNotTS h) := inferInstance

theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace (SpaceNotTS h) :=
  not_totallySeparatedSpace_collapseTwo (disjoint_zeroFibre_oneFibre h)
    (not_clopen_sep_zero_one (diamondData h))

theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace (SpaceNotTS h) :=
  not_zeroDimensionalSpace_collapseTwo (isClosed_zeroFibre h) (isClosed_oneFibre h)
    (disjoint_zeroFibre_oneFibre h) (nonempty_zeroFibre h) (nonempty_oneFibre h)
    (not_clopen_sep_zero_one (diamondData h))

theorem not_discreteTopology : ¬ DiscreteTopology (SpaceNotTS h) := fun _ ↦
  not_zeroDimensionalSpace h inferInstance

theorem not_metrizableSpace : ¬ MetrizableSpace (SpaceNotTS h) := fun _ ↦
  not_zeroDimensionalSpace h zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace

theorem not_isCompletelyMetrizableSpace : ¬ IsCompletelyMetrizableSpace (SpaceNotTS h) := fun _ ↦
  not_metrizableSpace h inferInstance

theorem not_preconnectedSpace : ¬ PreconnectedSpace (SpaceNotTS h) := fun hpc ↦
  not_subsingleton (SpaceNotTS h)
    ⟨fun x y ↦ hpc.isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y)⟩

theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace (SpaceNotTS h) := fun _ ↦
  not_preconnectedSpace h inferInstance

theorem not_injectivelyPathConnectedSpace : ¬ InjectivelyPathConnectedSpace (SpaceNotTS h)
    := fun _ ↦
  not_pathPreconnectedSpace h inferInstance

theorem not_biconnectedSpace : ¬ BiconnectedSpace (SpaceNotTS h) := fun _ ↦
  not_preconnectedSpace h BiconnectedSpace.toPreconnectedSpace

theorem not_hasDispersionPoint : ¬ HasDispersionPoint (SpaceNotTS h) := fun _ ↦
  not_preconnectedSpace h HasDispersionPoint.toPreconnectedSpace

theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace (SpaceNotTS h) := fun _ ↦
  not_preconnectedSpace h inferInstance

theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace (SpaceNotTS h) := fun _ ↦ by
  have : DiscreteTopology (SpaceNotTS h) :=
    discreteTopology_iff_isOpen_singleton.2 fun x ↦ by
      have hc : connectedComponent x = {x} :=
        (isPreconnected_connectedComponent.subsingleton).eq_singleton_of_mem
          mem_connectedComponent
      exact hc ▸ isOpen_connectedComponent
  exact not_discreteTopology h this

theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace (SpaceNotTS h) := fun _ ↦
  not_locallyConnectedSpace h inferInstance

theorem not_locallyInjectivelyPathConnectedSpace : ¬ LocallyInjectivelyPathConnectedSpace
    (SpaceNotTS h) := fun _ ↦
  not_locallyPathConnectedSpace h inferInstance

end SpaceNotTS

/-! ### Explicit refutation of Conjectures 3a and 3b under `Diamond` -/

/-- Under `Diamond`, there exists a perfectly normal, Hausdorff, scattered space that is not
zero-dimensional (refuting Conjecture 3a and Conjecture 3b). -/
theorem exists_perfectlyNormal_t2_scattered_not_zeroDimensional (h : Diamond) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      PerfectlyNormalSpace X ∧ T2Space X ∧ ScatteredSpace X ∧ ¬ ZeroDimensionalSpace X :=
  ⟨SpaceTS h, inferInstance, inferInstance, inferInstance, inferInstance,
    SpaceTS.not_zeroDimensionalSpace h⟩

end TopologyByExample.Conj3ScatteredNormalZD
