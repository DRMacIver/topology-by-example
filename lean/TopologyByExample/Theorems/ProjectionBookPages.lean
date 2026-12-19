/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBookAttach
public import TopologyByExample.Theorems.ProjectionFanLocal
public import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle030

/-!
# The cylinder on a shrinking bouquet

Before identifying the top of the book, its pages form the product of a shrinking
bouquet of circles and an interval. We obtain the covering dimension bound by
parametrising it with a convergent sequence times a single cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval OnePoint
noncomputable section
namespace TopologyByExample.IndependentProjection.Book

open Fan Fan.Space CWComplexes CWManifolds

/-- The shrinking bouquet of circles. -/
abbrev E := Space (cofinite : Filter ℕ) univ (1 : Circle)

instance : T2Space E := Fan.hausdorff le_rfl

instance : LocallyPathConnectedSpace E := by
  have := circle_cwComplexSpace
  have := cw_locallyPathConnected (X := Circle)
  exact Fan.locallyPathConnected isPathConnected_univ (mem_univ _)

/-- Parametrise the bouquet with the circle at infinity collapsed to the hub. -/
def rings (p : OnePoint ℕ × Circle) : E := p.1.elim hub fun i ↦ arm i p.2

theorem rings_continuous : Continuous rings := by
  apply continuous_def.mpr
  intro U hu
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨i, z⟩ h
  cases i with
  | infty =>
    let s := {n : ℕ | MapsTo (arm n) univ U}
    have hs : sᶜ.Finite := (hu.2 h).2
    have hv := OnePoint.isOpen_compl_image_coe.mpr ⟨hs.isClosed, hs.isCompact⟩
    refine mem_of_superset ((hv.preimage continuous_fst).mem_nhds
      (show (∞, z) ∈ _ from OnePoint.infty_notMem_image_coe)) ?_
    rintro ⟨j, w⟩ hj
    cases j with
    | infty => exact h
    | coe n =>
      have hn : n ∈ s := by
        by_contra hn
        exact hj ⟨n, hn, rfl⟩
      exact hn (mem_univ w)
  | coe n =>
    have hv := OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({n} : Set ℕ))
    refine mem_of_superset ((hv.prod (hu.1 n)).mem_nhds ⟨⟨n, rfl, rfl⟩, h⟩) ?_
    rintro ⟨_, w⟩ ⟨⟨_, rfl, rfl⟩, hw⟩
    exact hw

theorem rings_surjective : Function.Surjective rings := by
  intro e
  obtain ⟨n, z, rfl⟩ := covered e
  exact ⟨((n : OnePoint ℕ), z), rfl⟩

instance : CompactSpace E := rings_surjective.compactSpace rings_continuous

private theorem countable_basis : SecondCountableTopology (OnePoint ℕ) := by
  let B (s : Finset ℕ) := ((↑) '' (s : Set ℕ) : Set (OnePoint ℕ))ᶜ
  let C (n : ℕ) := ({(n : OnePoint ℕ)} : Set (OnePoint ℕ))
  have hb : IsTopologicalBasis (range C ∪ range B) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ (⟨n, rfl⟩ | ⟨s, rfl⟩)
      · simpa only [image_singleton, C] using
          OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({n} : Set ℕ))
      · exact OnePoint.isOpen_compl_image_coe.mpr
          ⟨isClosed_discrete _, s.finite_toSet.isCompact⟩
    · intro x U hx hu
      cases x with
      | coe n => exact ⟨C n, Or.inl ⟨n, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
      | infty =>
        have hs : (((↑) : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ.Finite :=
          ((OnePoint.isOpen_iff_of_mem' hx).mp hu).1.finite_of_discrete
        refine ⟨B hs.toFinset, Or.inr ⟨_, rfl⟩, OnePoint.infty_notMem_image_coe, ?_⟩
        intro y hy
        cases y with
        | infty => exact hx
        | coe n =>
          by_contra hn
          exact hy ⟨n, hs.mem_toFinset.mpr hn, rfl⟩
  exact hb.secondCountableTopology ((countable_range _).union (countable_range _))

instance : SecondCountableTopology E := by
  have := countable_basis
  exact secondCountable_of_compact_surjection rings_continuous rings_surjective

theorem cylinder_dim : FiniteDimensionalSpace (Circle × I) := by
  have := circle_cwComplexSpace
  have := unitInterval_cwComplexSpace
  have : CWComplexSpace (Circle × I) := prod_cwComplex_of_locallyCompact_left
  exact cw_compact_finiteDimensional

theorem pages_dim : FiniteDimensionalSpace (E × I) := by
  have := unitInterval_cwComplexSpace
  have := cw_compact_finiteDimensional (X := I)
  have := cylinder_dim
  have : ZeroDimensionalSpace ℕ := zeroDimensional_of_alexandrov_r0
  have : FiniteDimensionalSpace (OnePoint ℕ × Circle × I) :=
    PolishSpaces.prod_finiteDimensional_of_compact_zeroDimensional_compact
  let j (p : OnePoint ℕ × Circle × I) := (rings (p.1, p.2.1), p.2.2)
  have hj : Continuous j :=
    (rings_continuous.comp (continuous_fst.prodMk continuous_snd.fst)).prodMk continuous_snd.snd
  let D := {p | (j p).1 ≠ hub}
  have hd : IsOpen D := isOpen_ne_fun hj.fst continuous_const
  have inj : InjOn j D := by
    rintro ⟨i, a, t⟩ h ⟨k, b, u⟩ hk he
    cases i with
    | infty => exact (h rfl).elim
    | coe n =>
      cases k with
      | infty => exact (hk rfl).elim
      | coe m =>
        have ha : a ≠ 1 := by
          rintro rfl
          exact h (arm_root n)
        obtain ⟨rfl, rfl⟩ := arm_inj (F := cofinite) (P := univ) ha
          (show (arm n a : E) = arm m b from congrArg Prod.fst he)
        obtain rfl : t = u := congrArg Prod.snd he
        rfl
  have surj : Function.Surjective j := by
    rintro ⟨e, t⟩
    obtain ⟨⟨i, a⟩, rfl⟩ := rings_surjective e
    exact ⟨(i, a, t), rfl⟩
  refine finiteDimensional (fun t ↦ (hub, t)) Prod.snd j D
    (continuous_const.prodMk continuous_id) continuous_snd hj (fun _ ↦ rfl) ?_ inj ?_
  · intro V hv
    convert (hj.isClosedMap _ (hv.inter hd).isClosed_compl).isOpen_compl using 1
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩ ⟨q, hq, he⟩
      have hdq : q ∈ D := by
        change (j q).1 ≠ hub
        rw [he]
        exact hp.2
      exact hq (inj hp.2 hdq he.symm ▸ hp)
    · intro h
      obtain ⟨p, rfl⟩ := surj y
      exact mem_image_of_mem _ (by by_contra hv; exact h ⟨p, hv, rfl⟩)
  · intro y
    by_cases h : y.1 = hub
    · exact Or.inl ⟨y.2, Prod.ext h.symm rfl⟩
    · obtain ⟨p, rfl⟩ := surj y
      exact Or.inr ⟨p, h, rfl⟩

end TopologyByExample.IndependentProjection.Book
