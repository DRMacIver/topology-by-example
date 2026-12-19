/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.OrderRealizationCW
public import TopologyByExample.Spaces.LeafBundle001
public import TopologyByExample.Spaces.CWWildAttach
public import TopologyByExample.Spaces.CWManifoldBase
public import TopologyByExample.Theorems.CWLefschetz
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.Consolidated.AsphericalCW
public import TopologyByExample.Theorems.ChainBases
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# The acyclic binary icosahedral 2-complex and its wedge are compact CW-complexes

The acyclic binary icosahedral 2-complex `K` (`PoincareMinusBall.Space`) and the wedge `K ∨ K`
(`WedgeTwoIcosahedral.Space`) are geometric realizations of order complexes of finite posets,
so they are compact (`McCord.compactSpace_realization`) and finite CW-complexes
(`McCord.Realization.cwComplexSpace`).

From the library's values (acyclic; `π₁ K` finite and nontrivial; `π₁ (K ∨ K)` infinite) we
derive the remaining fundamental-group values: both groups are nonabelian (an abelian group
would equal the trivial first homology), both have torsion (for `K ∨ K`, through the retraction
onto a summand of the finite-space wedge), so neither space is aspherical or an H-space.

Finally we attach the oscillating mapping cylinder to the prism `I × B` for `B = K, K ∨ K`
(`KOsc`, `WedgeOsc`): compact connected CW-complexes, homotopy equivalent to `B`, with the
fixed-point property (both summands are rationally acyclic compact CW-complexes), every
homeomorphism fixing the gluing point, and infinitely many homeomorphism orbits.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval


namespace TopologyByExample

/-- The order realization of a finite T₀ space is a CW-complex. -/
theorem FiniteT0.orderRealization_cwComplexSpace (X : Type*) [TopologicalSpace X] [Finite X]
    [T0Space X] : CWComplexSpace (FiniteT0.OrderRealization X) :=
  @McCord.Realization.cwComplexSpace X (specializationOrder X) (Fintype.ofFinite X)

/-- The order realization of a finite T₀ space is compact. -/
theorem FiniteT0.orderRealization_compactSpace (X : Type*) [TopologicalSpace X] [Finite X]
    [T0Space X] : CompactSpace (FiniteT0.OrderRealization X) :=
  @McCord.compactSpace_realization X (specializationOrder X) (Fintype.ofFinite X)

namespace PoincareMinusBall

/-- The acyclic binary icosahedral 2-complex is a CW-complex. -/
theorem cw : CWComplexSpace Space := FiniteT0.orderRealization_cwComplexSpace _

/-- The acyclic binary icosahedral 2-complex is compact. -/
theorem compact : CompactSpace Space := FiniteT0.orderRealization_compactSpace _

/-- The acyclic binary icosahedral 2-complex is connected. -/
theorem connected : PreconnectedSpace Space := inferInstance

end PoincareMinusBall

namespace WedgeTwoIcosahedral

/-- The wedge of two acyclic binary icosahedral 2-complexes is a CW-complex. -/
theorem cw : CWComplexSpace Space := FiniteT0.orderRealization_cwComplexSpace _

/-- The wedge of two acyclic binary icosahedral 2-complexes is compact. -/
theorem compact : CompactSpace Space := FiniteT0.orderRealization_compactSpace _

/-- The wedge of two acyclic binary icosahedral 2-complexes is connected. -/
theorem connected : PreconnectedSpace Space := inferInstance

end WedgeTwoIcosahedral

namespace IcosahedralWitnesses

open CWComplexes Wild GraphStick

attribute [local instance] PoincareMinusBall.cw PoincareMinusBall.compact WedgeTwoIcosahedral.cw
  WedgeTwoIcosahedral.compact CWManifolds.unitInterval_cwComplexSpace

local instance : T2Space PoincareMinusBall.Space := PoincareMinusBall.cw.t2
local instance : T2Space WedgeTwoIcosahedral.Space := WedgeTwoIcosahedral.cw.t2

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

/-! ### The acyclic binary icosahedral 2-complex `K` -/

namespace K

open PoincareMinusBall

/-- An abelian fundamental group would equal the trivial first homology. -/
theorem not_abelian : ¬AbelianFundamentalGroupSpace Space := fun _ ↦
  have : AcyclicSpace Space := acyclic
  have : TrivialFirstHomologySpace Space := acyclic_trivialFirstHomology
  not_simplyConnected simple_of_path_abelian_h1

/-- A finite torsion-free fundamental group is trivial. -/
theorem not_torsionFree : ¬TorsionFreeFundamentalGroupSpace Space := fun _ ↦
  not_simplyConnected pathPreconnected_nonempty_finite_torsionFree_simplyConnected

/-- Aspherical CW-complexes have torsion-free fundamental group. -/
theorem not_aspherical : ¬AsphericalSpace Space := fun _ ↦
  not_torsionFree AsphericalCW.torsionFree

/-- An H-space has abelian fundamental group. -/
theorem not_hSpace : ¬AdmitsHSpaceStructure Space := fun _ ↦
  not_abelian pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup

end K

/-! ### The wedge `K ∨ K` -/

namespace Wedge

open WedgeTwoIcosahedral FinitePoset FinitePoset.Pi1Cert.Examples

/-- A torsion-free fundamental group of the realization gives one of the finite space. -/
private theorem wedgePoset_torsionFree (h : TorsionFreeFundamentalGroupSpace Space) :
    TorsionFreeFundamentalGroupSpace WedgePoset := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  let : PartialOrder WedgePoset := specializationOrder WedgePoset
  let : Fintype WedgePoset := Fintype.ofFinite WedgePoset
  let : Topology.IsUpperSet WedgePoset := FiniteT0.isUpperSet_specializationOrder WedgePoset
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := WedgePoset)
  obtain ⟨w, hw⟩ := @McCord.Realization.comparison_surjective WedgePoset
    (specializationOrder WedgePoset) (Fintype.ofFinite WedgePoset) (e.symm x)
  have hx : e (@McCord.Realization.comparison WedgePoset
      (specializationOrder WedgePoset) (Fintype.ofFinite WedgePoset) w) = x := by
    rw [hw, e.apply_symm_apply]
  subst hx
  let φ : FundamentalGroup WedgePoset (e (@McCord.Realization.comparison WedgePoset
      (specializationOrder WedgePoset) (Fintype.ofFinite WedgePoset) w)) ≃*
      FundamentalGroup Space w := (fundamentalGroupMulEquiv w).symm
  apply φ.injective
  rw [map_one]
  exact h.out w _ n hn (by rw [← map_pow, hg, map_one])

/-- An abelian fundamental group would equal the trivial first homology. -/
theorem not_abelian : ¬AbelianFundamentalGroupSpace Space := fun _ ↦
  have : AcyclicSpace Space := acyclic
  have : TrivialFirstHomologySpace Space := acyclic_trivialFirstHomology
  have : SimplyConnectedSpace Space := simple_of_path_abelian_h1
  not_finiteFundamentalGroup simplyConnected_finiteFundamentalGroup

/-- The fundamental group of the summand `K` is a retract and has torsion. -/
theorem not_torsionFree : ¬TorsionFreeFundamentalGroupSpace Space := fun h ↦ by
  have hl := isOpenWedge.torsionFree_left (wedgePoset_torsionFree h)
  have : TorsionFreeFundamentalGroupSpace icosahedralCode.Space :=
    (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv
      leftHomeomorph.toHomotopyEquiv).mp hl
  have := icosahedral_pathConnectedSpace
  have := PoincareMinusBall.icosahedralCode_finiteFundamentalGroup
  exact PoincareMinusBall.icosahedralCode_not_simplyConnected
    pathPreconnected_nonempty_finite_torsionFree_simplyConnected

/-- Aspherical CW-complexes have torsion-free fundamental group. -/
theorem not_aspherical : ¬AsphericalSpace Space := fun _ ↦
  not_torsionFree AsphericalCW.torsionFree

/-- An H-space has abelian fundamental group. -/
theorem not_hSpace : ¬AdmitsHSpaceStructure Space := fun _ ↦
  not_abelian pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup

end Wedge

/-- The prism over `K` with an oscillating mapping cylinder attached at a vertex. -/
abbrev KOsc := Attach (point (I × PoincareMinusBall.Space))

/-- The prism over `K ∨ K` with an oscillating mapping cylinder attached at a vertex. -/
abbrev WedgeOsc := Attach (point (I × WedgeTwoIcosahedral.Space))

local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected

local instance : ContractibleSpace I := PolishSpaces.unitInterval_contractible

namespace KOsc

open PoincareMinusBall

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace KOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace KOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace KOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The space is homotopy equivalent to `K`. -/
def equiv : ContinuousMap.HomotopyEquiv KOsc Space :=
  (attachEquiv _).trans (prodContractibleSndHomotopyEquiv I Space)

/-- The space is acyclic. -/
theorem acyclic : AcyclicSpace KOsc :=
  (acyclicSpace_iff_of_homotopyEquiv equiv).mpr PoincareMinusBall.acyclic

/-- A compact rationally acyclic CW-complex has the fixed-point property. -/
theorem fpp : FixedPointProperty KOsc := by
  have := cw
  have := compact
  have : RationallyAcyclicSpace KOsc := (acyclic_rationallyAcyclic (h := acyclic))
  exact cw_compact_rationallyAcyclic_fixedPointProperty

/-- The fundamental group is that of `K`. -/
theorem simply : ¬SimplyConnectedSpace KOsc := by
  rw [equiv.simplyConnectedSpace_iff]
  exact not_simplyConnected

/-- The fundamental group is that of `K`, which is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KOsc := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv equiv]
  exact K.not_abelian

/-- The fundamental group is that of `K`, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KOsc :=
  (attach_finite_iff.mpr (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv
    (prodContractibleSndHomotopyEquiv I Space) |>.mpr finiteFundamentalGroup))

/-- The fundamental group is that of `K`, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KOsc := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv equiv]
  exact K.not_torsionFree

/-- The homotopy groups are those of `K`. -/
theorem asph : ¬AsphericalSpace KOsc := by
  rw [asphericalSpace_iff_of_homotopyEquiv equiv]
  exact K.not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KOsc := fun _ ↦
  have := cw
  have := connected
  have : PathPreconnectedSpace KOsc := cw_connected_pathPreconnected
  nonabelian pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup

/-- A rationally acyclic space has Euler characteristic one. -/
theorem euler : ¬EulerCharacteristicZeroSpace KOsc :=
  have : RationallyAcyclicSpace KOsc := (acyclic_rationallyAcyclic (h := acyclic))
  rationallyAcyclic_not_eulerCharacteristicZero

end KOsc

namespace WedgeOsc

open WedgeTwoIcosahedral

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WedgeOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WedgeOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WedgeOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WedgeOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WedgeOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The space is homotopy equivalent to `K ∨ K`. -/
def equiv : ContinuousMap.HomotopyEquiv WedgeOsc Space :=
  (attachEquiv _).trans (prodContractibleSndHomotopyEquiv I Space)

/-- The space is acyclic. -/
theorem acyclic : AcyclicSpace WedgeOsc :=
  (acyclicSpace_iff_of_homotopyEquiv equiv).mpr WedgeTwoIcosahedral.acyclic

/-- A compact rationally acyclic CW-complex has the fixed-point property. -/
theorem fpp : FixedPointProperty WedgeOsc := by
  have := cw
  have := compact
  have : RationallyAcyclicSpace WedgeOsc := (acyclic_rationallyAcyclic (h := acyclic))
  exact cw_compact_rationallyAcyclic_fixedPointProperty

/-- The fundamental group is that of `K ∨ K`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WedgeOsc := by
  rw [attach_finite_iff,
    FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv
      (prodContractibleSndHomotopyEquiv I Space)]
  exact not_finiteFundamentalGroup

/-- The fundamental group is that of `K ∨ K`, which is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WedgeOsc := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv equiv]
  exact Wedge.not_abelian

/-- The fundamental group is that of `K ∨ K`, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WedgeOsc := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv equiv]
  exact Wedge.not_torsionFree

/-- The homotopy groups are those of `K ∨ K`. -/
theorem asph : ¬AsphericalSpace WedgeOsc := by
  rw [asphericalSpace_iff_of_homotopyEquiv equiv]
  exact Wedge.not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WedgeOsc := fun _ ↦
  have := cw
  have := connected
  have : PathPreconnectedSpace WedgeOsc := cw_connected_pathPreconnected
  nonabelian pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup

/-- A rationally acyclic space has Euler characteristic one. -/
theorem euler : ¬EulerCharacteristicZeroSpace WedgeOsc :=
  have : RationallyAcyclicSpace WedgeOsc := (acyclic_rationallyAcyclic (h := acyclic))
  rationallyAcyclic_not_eulerCharacteristicZero

end WedgeOsc

end IcosahedralWitnesses

end TopologyByExample
