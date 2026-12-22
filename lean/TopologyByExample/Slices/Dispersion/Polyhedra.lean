/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Summand
public import TopologyByExample.Slices.Dispersion.Indices
public import TopologyByExample.Slices.Dispersion.FiveRoot
import TopologyByExample.Slices.Dispersion.Prism
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.CWLefschetz
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.SparseTwin031
import all TopologyByExample.Slices.Dispersion.TailCover

/-!
# Prisms over rationally acyclic compact CW complexes

Crossing with an interval removes all cut points. Every countable deletion
misses a whole copy of the complex. The homotopy type is unchanged and
Lefschetz gives a fixed point for every continuous self-map of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.PilotPolyhedra

open CWComplexes Pilot PolishSpaces LocalHomotopy Refinements

/-- Only the torsion and first homology signs vary. -/
def signs (t h : Bool) : Signs :=
  ⟨true, true, true, true, true, false, true, true, true, true, t, h,
    true, true, true, false⟩

/-- Input data for the profile and an attachment point. -/
structure PrismData (X : Type) [TopologicalSpace X] (t h : Bool) : Prop where
  /-- The product is a CW complex. -/
  cw : CWComplexSpace X
  /-- The product is compact. -/
  compact : CompactSpace X
  /-- Rational acyclicity supplies fixed points. -/
  rational : RationallyAcyclicSpace X
  /-- The torsion sign of the base. -/
  torsion : TorsionFreeFundamentalGroupSpace X ↔ t
  /-- The first homology sign of the base. -/
  first : TrivialFirstHomologySpace X ↔ h
  /-- Some nondegenerate connected set survives any countable deletion. -/
  not_dispersion : ¬ HasCountableDispersionSet X
  /-- Removing one point leaves a connected space. -/
  punctured : ∀ p : X, IsPreconnected ({p}ᶜ : Set X)

/-- A countable deletion misses a nondegenerate connected slice. -/
private theorem no_dispersion (X : Type) [TopologicalSpace X] [Nontrivial X]
    [PreconnectedSpace X] : ¬HasCountableDispersionSet (I × X) := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  obtain ⟨a, _, ha⟩ := not_subset.mp fun hsub ↦
    PilotCorner.open_uncountable isOpen_univ univ_nonempty ((hd.image Prod.fst).mono hsub)
  let f : X → I × X := fun x ↦ (a, x)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have he := ht (range f) (by rintro _ ⟨t, rfl⟩ hm; exact ha ⟨f t, hm, rfl⟩)
    (isPreconnected_range (continuous_const.prodMk continuous_id))
    (mem_range_self x) (mem_range_self y)
  exact hxy (congrArg Prod.snd he)

/-- Projection onto the base is a homotopy equivalence. The interval is locally
compact, so the product is again a CW complex. -/
theorem prism {X : Type} [TopologicalSpace X] {t h : Bool}
    [CWComplexSpace X] [CompactSpace X] [Nontrivial X] [a : RationallyAcyclicSpace X]
    (ht : TorsionFreeFundamentalGroupSpace X ↔ t) (hh : TrivialFirstHomologySpace X ↔ h) :
    PrismData (I × X) t h := by
  have := CWManifolds.unitInterval_cwComplexSpace
  have := unitInterval_contractible
  have := a.pathConnected
  let e := prodContractibleSndHomotopyEquiv I X
  exact ⟨prod_cwComplex_of_locallyCompact_left, inferInstance,
    (rationallyAcyclicSpace_iff_of_homotopyEquiv e).mpr a,
    (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).trans ht,
    (trivialFirstHomologySpace_iff_of_homotopyEquiv e).trans hh,
    no_dispersion X, preconnected_punctured_prod⟩

namespace PrismData

variable {X : Type} [TopologicalSpace X] {t h : Bool} (P : PrismData X t h)

include P

/-- Compact CW complexes are metrizable. -/
theorem metrizable : MetrizableSpace X := by
  have := P.cw
  have := P.compact
  exact cw_compact_metrizable

/-- The prism has the T₁ separation property. -/
theorem t1Space : T1Space X := by
  have := P.cw.t2
  infer_instance

/-- Rational acyclicity includes path connectedness. -/
theorem preconnected : PreconnectedSpace X := by
  have := P.rational.pathConnected
  infer_instance

/-- Lefschetz applies to the entire product. -/
theorem fixedPointProperty : FixedPointProperty X := by
  have := P.cw
  have := P.compact
  have := P.rational
  exact cw_compact_rationallyAcyclic_fixedPointProperty

/-- Erasing loops gives embedded arcs because the prism is Hausdorff. -/
theorem arcConnectedSpace : ArcConnectedSpace X := by
  have := P.cw.t2
  have := P.rational.pathConnected
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := X)
  infer_instance

/-- The same argument applies inside the open path components of neighbourhoods. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace X := by
  have := P.cw
  have := P.cw.t2
  have := cw_locallyPathConnected (X := X)
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := X)
  infer_instance

/-- The prism has no cut point. -/
theorem not_hasCutPoint : ¬ HasCutPoint X := by
  intro k
  obtain ⟨p, hp⟩ := k.exists_point
  exact hp (P.punctured p)

/-- A marked point in an open cell of highest dimension. -/
def root : X := by
  have := P.cw
  have := P.compact
  have := P.rational.pathConnected
  exact (PilotFive.exists_root X).choose

/-- The marked point is closed. -/
theorem closed_root : IsClosed ({P.root} : Set X) := by
  have := P.t1Space
  exact isClosed_singleton

/-- The marked point is a countable intersection of open subsets. -/
theorem isGδ_root : IsGδ ({P.root} : Set X) := by
  have := P.metrizable
  exact IsGδ.singleton _

/-- A neighbourhood contracts onto the root while fixing it throughout. -/
theorem pointed_root : ∃ A : Set X, IsOpen A ∧
    ∃ hx : P.root ∈ A, Nonempty (WedgeAt.PointedContraction (⟨P.root, hx⟩ : A)) := by
  have := P.cw
  have := P.compact
  have := P.rational.pathConnected
  exact (PilotFive.exists_root X).choose_spec

/-- The signs needed when the prism is used as a disjoint summand. -/
theorem summand : Summand X True False t h := by
  have := P.cw
  have := P.compact
  have := P.metrizable
  let _ := metrizableSpaceMetric X
  have := P.rational.pathConnected
  exact ⟨inferInstance, Alpha.firstCountable, inferInstance, CWComplexes.countableDimensional,
    CountablePiWeight.of_second, iff_true_intro cw_compact_finitelyGeneratedHomology,
    iff_false_intro P.not_dispersion, semi_of_lc Lefschetz.cw_compact_locallyContractible,
    strong_of_paracompact, subparacompact_compact, P.torsion, P.first,
    ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
      (countable_countableBasis _)).trans aleph0_le_continuum⟩⟩

/-- The full sixteen-coordinate profile. -/
theorem profile : (signs t h).Matches X := by
  obtain ⟨_, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw⟩ := P.summand
  simp only [Signs.Matches, signs, Bool.false_eq_true, iff_true, iff_false]
  exact ⟨ha, hb, hz, hp, hg.mpr trivial, fun he ↦ hd.mp he, P.locallyArcConnectedSpace, hm, hs,
    hc, ht, hh, hw, P.arcConnectedSpace, P.fixedPointProperty, P.not_hasCutPoint⟩

end PrismData

end TopologyByExample.PilotPolyhedra
