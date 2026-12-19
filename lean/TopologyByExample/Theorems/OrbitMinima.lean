/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianExceptionalPoints
public import TopologyByExample.Theorems.OrbitHeight
public import TopologyByExample.Theorems.ParacompactFiniteExceptions
public import TopologyByExample.Theorems.SmallClassRetraction
import all TopologyByExample.Theorems.MinimalSeparation
import all TopologyByExample.Theorems.NetworkMultiplicity
import all TopologyByExample.Theorems.OrbitHeight
import Mathlib.Tactic.TypeStar

/-!
# Minimal specialisations with finitely many orbits

When all homeomorphisms are periodic, finite orbit height gives a minimal
specialisation with finite closure below each point. Pseudonormality then
makes this a least specialisation. When homeomorphisms commute, only
finitely many points have indistinguishable partners.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OrbitMinima

variable {X : Type*} [TopologicalSpace X] [FinitelyManyOrbitsSpace X]

section Abelian

variable [AbelianHomeomorphismGroup X] [ParacompactSpace X] [CollectionwiseHausdorffSpace X]

/-- Finitely many exceptional points suffice for compactness in the pseudocompact case. -/
theorem compact_of_pseudocompact [PseudocompactSpace X] : CompactSpace X :=
  ExceptionalClosedPoints.compact_of_finite_exceptions
    AbelianExceptionalPoints.finite_inseparable_points
    fun _ y hx _ h ↦ by_contra fun hn ↦ hx ⟨y, Ne.symm hn, h⟩

/-- In the Lindelöf case we obtain star-finite refinements. -/
theorem stronglyParacompact [LindelofSpace X] : StronglyParacompactSpace X :=
  ExceptionalClosedPoints.stronglyParacompact_of_finite_exceptions
    AbelianExceptionalPoints.finite_inseparable_points
    fun _ y hx _ h ↦ by_contra fun hn ↦ hx ⟨y, Ne.symm hn, h⟩

end Abelian

variable [TorsionHomeomorphismGroup X]

/-- Each point specialises to a point whose closure consists of indistinguishable points. -/
theorem minimal (x : X) : ∃ y ∈ closure ({x} : Set X),
    ∀ z ∈ closure ({y} : Set X), Inseparable z y := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  obtain ⟨y, hy, hm⟩ := exists_maximal_of_finite_colouring
    (Quotient.mk (homeoOrbitSetoid X)) (fun x y ↦ SpecLE y x) specLE_refl
    (fun h₁ h₂ ↦ h₂.trans h₁) (fun h he ↦ h.reverse_of_sameOrbit he.symm)
    (show (closure ({x} : Set X)).Nonempty from ⟨x, subset_closure rfl⟩)
  refine ⟨y, hy, fun z hz ↦ inseparable_iff_specializes_and.mpr ⟨?_, ?_⟩⟩
  · exact specLE_iff_specializes.mp (hm z (SpecLE.trans hz hy) hz)
  exact specializes_iff_mem_closure.mpr hz

private theorem test (x : X) : ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨
    y ∈ {a : X | ∃ b ≠ a, Inseparable a b} := by
  obtain ⟨y, hy, hm⟩ := minimal x
  refine ⟨y, hy, or_iff_not_imp_right.mpr fun hn ↦ isClosed_of_closure_subset fun z hz ↦ ?_⟩
  exact by_contra fun h ↦ hn ⟨z, h, (hm z hz).symm⟩

section Abelian

variable [AbelianHomeomorphismGroup X]

/-- If no point is closed, the finite exceptional set controls all covers. -/
theorem compact_of_no_closed_point (hn : ¬ HasClosedPoint X) : CompactSpace X := by
  have he : nhdsKer {x : X | ∃ y ≠ x, Inseparable x y} = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨y, hy, h⟩ := test x
    exact mem_nhdsKer_iff_specializes.mpr
      ⟨y, h.resolve_left (fun h' ↦ hn ⟨y, h'⟩), specializes_iff_mem_closure.mpr hy⟩
  exact isCompact_univ_iff.mp
    (he ▸ AbelianExceptionalPoints.finite_inseparable_points.isCompact.nhdsKer)

/-- Finite exceptions turn limit point compactness into countable compactness. -/
theorem countablyCompact (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X :=
  countablyCompact_of_limitPointCompact_closedPoints
    AbelianExceptionalPoints.finite_inseparable_points test hl

/-- The same closed point test applies to meta-Lindelöf spaces of countable extent. -/
theorem lindelof [MetaLindelofSpace X]
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_countableExtent_closedPoints
    AbelianExceptionalPoints.finite_inseparable_points.countable test hl

end Abelian

/-- Countability of indistinguishability classes provides small closed tests. -/
theorem smallTests : MinimalSeparation.SmallTests X := by
  intro x
  obtain ⟨y, hy, hm⟩ := minimal x
  exact ⟨closure {y}, ⟨y, subset_closure rfl⟩,
    (NetworkMultiplicity.torsion y).mono (fun a ha ↦ hm a ha), isClosed_closure,
    closure_minimal (singleton_subset_iff.mpr hy) isClosed_closure⟩

variable [PseudonormalSpace X]

/-- Small closed tests and Lindelöfness yield normality. -/
theorem normal [LindelofSpace X] : NormalSpace X :=
  MinimalSeparation.normal_lindelof smallTests

/-- The minimal specialisation of a point specialises from each point of its closure. -/
theorem least (x : X) : ∃ y ∈ closure ({x} : Set X),
    ∀ z ∈ closure ({x} : Set X), z ⤳ y := by
  obtain ⟨y, hy, hm⟩ := minimal x
  refine ⟨y, hy, fun z hz ↦ ?_⟩
  by_contra hn
  have hd : Disjoint (closure ({y} : Set X)) (closure ({z} : Set X)) := by
    refine disjoint_left.mpr fun a ha ha' ↦ hn ?_
    exact (specializes_iff_mem_closure.mpr ha').trans
      (inseparable_iff_specializes_and.mp (hm a ha)).1
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := PseudonormalSpace.out
    ((NetworkMultiplicity.torsion y).mono (fun a ha ↦ hm a ha)) isClosed_closure
    isClosed_closure hd
  exact disjoint_left.mp huv
    ((specializes_iff_mem_closure.mpr hy).mem_open hu (hU (subset_closure rfl)))
    ((specializes_iff_mem_closure.mpr hz).mem_open hv (hV (subset_closure rfl)))

/-- Every open set containing the least specialisation covers the entire point closure. -/
theorem compact_closure (x : X) : IsCompact (closure ({x} : Set X)) := by
  obtain ⟨y, hy, hm⟩ := least x
  refine isCompact_of_finite_subcover fun U ho hu ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu hy)
  exact ⟨{i}, fun z hz ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i,
    (hm z hz).mem_open (ho i) hi⟩⟩

/-- Shrink a compact neighbourhood at a minimal specialisation. -/
theorem locallyRelative [WeaklyLocallyCompactSpace X] : LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨y, hy, hm⟩ := minimal x
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds y
  have hs : closure ({y} : Set X) ⊆ interior K := fun a ha ↦
    (inseparable_iff_specializes_and.mp (hm a ha)).1.mem_open isOpen_interior
      (mem_interior_iff_mem_nhds.mpr hn)
  obtain ⟨U, ho, hU, hd⟩ := MinimalSeparation.separate smallTests isClosed_closure
    isOpen_interior.isClosed_compl (disjoint_compl_right.mono_left hs) ⟨y, subset_closure rfl⟩
  exact ⟨U, ho, (specializes_iff_mem_closure.mpr hy).mem_open ho hU,
    hk.of_isClosed_subset isClosed_closure fun _ h ↦ interior_subset
      (by_contra fun h' ↦ disjoint_left.mp hd h h')⟩

/-- Connected locally injectively path connected spaces admit global injective paths. -/
theorem paths [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X :=
  MinimalSeparation.paths smallTests

variable [DimAtMostOneSpace X]

/-- The Hausdorff retract in dimension at most one is aspherical. -/
theorem aspherical : AsphericalSpace X :=
  SmallClassRetraction.aspherical compact_closure NetworkMultiplicity.torsion

/-- The fundamental groups are torsion-free in dimension at most one. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  SmallClassRetraction.torsionFreeFundamentalGroup compact_closure NetworkMultiplicity.torsion

/-- Integral homology is torsion-free in dimension at most one. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace X :=
  SmallClassRetraction.torsionFreeHomology compact_closure NetworkMultiplicity.torsion

/-- Trivial first homology forces finite fundamental groups in dimension at most one. -/
theorem finite_of_trivial [TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X :=
  SmallClassRetraction.finite_of_trivial compact_closure NetworkMultiplicity.torsion

/-- Apply the semilocal criterion to finite generation of integral homology. -/
theorem semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  SmallClassRetraction.semiSimple_of_fg_homology compact_closure NetworkMultiplicity.torsion

/-- Apply the semilocal criterion to finiteness of rational Betti numbers. -/
theorem semiSimple_of_euler [EulerCharacteristicZeroSpace X] : LocalHomotopy.SemiSimple X :=
  SmallClassRetraction.semiSimple_of_euler compact_closure NetworkMultiplicity.torsion

/-- Apply the semilocal criterion to finite generation of the fundamental group. -/
theorem semiSimple_of_fg_pi [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X] :
    LocalHomotopy.SemiSimple X :=
  SmallClassRetraction.semiSimple_of_fg_pi compact_closure NetworkMultiplicity.torsion

end TopologyByExample.OrbitMinima
