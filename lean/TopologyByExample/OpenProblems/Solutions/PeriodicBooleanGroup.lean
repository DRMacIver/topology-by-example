/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import all TopologyByExample.Spaces.PeriodicBooleanGroup.Matrix
import all TopologyByExample.Spaces.PeriodicBooleanGroup.Group
import TopologyByExample.Spaces.PeriodicBooleanGroup.Holes
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.CompactOpenTranslates
import TopologyByExample.Theorems.TinyBundle039
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismQuestions
import TopologyByExample.Theorems.TinyBundle055
import TopologyByExample.Theorems.TinyBundle063
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.CountableLocalOrder
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.TorsionLocalOrbits
import Mathlib.Topology.Instances.ZMod
import Mathlib.Algebra.Module.ZMod
import Mathlib.RingTheory.Finiteness.Cardinality
import Mathlib.SetTheory.Cardinal.Finsupp
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Dynamics.PeriodicPts.Lemmas

/-!
# Profiles of Boolean groups with periodic homeomorphisms

The groups and their punctured and refined subspaces are studied in
`TopologyByExample.Spaces.PeriodicBooleanGroup`. Here they are used to realize profiles of
properties, for a countable core and for a core of the size of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Cardinal Filter Topology TopologicalSpace Function Module

namespace TopologyByExample.OpenProblems.Solutions.PeriodicBooleanGroup

open TopologyByExample.PeriodicBooleanGroup
open HomeoGroups HomeomorphismProfiles FrontierMined

private theorem bool_not_hfpp : ¬HomeomorphismFixedPointProperty Bool := by
  intro _
  have : Subsingleton Bool := discrete_hfpp_subsingleton
  exact Bool.false_ne_true (Subsingleton.elim _ _)

section

local instance : Setup ℕ := ⟨inferInstance, inferInstance⟩

/-- A separable refinement after deleting two points. -/
public theorem op6268 : HomeomorphismProfile00001011101100001100000 := by
  obtain ⟨p, q, hpq, _, h⟩ := holes
  obtain ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, hncdh, _, ha⟩ :=
    refined ((finite_singleton q).insert p).isClosed.isOpen_compl h
  exact ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk,
    fun he ↦ h.pair p q hpq (compl_compl _) (hp.mp he), hs, hncdh inferInstance, ha⟩

/-- A separable refinement after deleting one point. -/
public theorem op6296 : HomeomorphismProfile00001011101110001100000 := by
  obtain ⟨p, _, _, h, _⟩ := holes
  obtain ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, hncdh, _, _⟩ :=
    refined isClosed_singleton.isOpen_compl h
  exact ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk,
    hp.mpr (h.one p (compl_compl _)), hs, hncdh inferInstance⟩

/-- The separable refinement excludes countable dense and strong local homogeneity. -/
public theorem op11508 : HomeomorphismObstructionRowMUA11508 := by
  obtain ⟨Z, t, h₂, _, _, hd, _, _, hg, _, _, hs, hn⟩ := op6296
  exact ⟨Z, t, inferInstance, hg, h₂, hs, hn⟩

/-- A periodic doubly transitive group need not permit local motions. -/
public theorem op11514 : HomeomorphismObstructionRowMUA11514 := by
  obtain ⟨Z, t, h₂, ht, _, hd, _, _, _, _, _, hs, _⟩ := op6296
  exact ⟨Z, t, inferInstance, ht, h₂, hs, hd⟩

/-- Two punctures permit a fixed-point-free homeomorphism while ruling out
every compatible group structure. -/
public theorem op6286 : HomeomorphismProfile00001011101101001100000 := by
  obtain ⟨p, q, hpq, _, h⟩ := holes
  exact ⟨↥({p, q}ᶜ : Set X), inferInstance, h.two, h.periodic, h.noncompact, inferInstance,
    h.disconnected, h.nonmetric, h.uncountable, h.nocog, h.pair p q hpq (compl_compl _),
    h.slh, fun hc ↦ h.cdh.mp hc inferInstance, h.nogroup⟩

/-- A single puncture forces a fixed point for every homeomorphism. -/
public theorem op6306 : HomeomorphismProfile00001011101111001100000 := by
  obtain ⟨p, _, _, h, _⟩ := holes
  exact ⟨↥({p}ᶜ : Set X), inferInstance, h.two, h.periodic, h.noncompact, inferInstance,
    h.disconnected, h.nonmetric, h.uncountable, h.nocog, h.one p (compl_compl _),
    h.slh, fun hc ↦ h.cdh.mp hc inferInstance⟩

private theorem sum_not_cdh (Y : Type) [TopologicalSpace Y] [Finite Y] [DiscreteTopology Y] :
    ¬CountableDenseHomogeneousSpace (X ⊕ Y) := by
  have : FiniteHomeomorphismGroup Y := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup Y := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : TorsionHomeomorphismGroup (X ⊕ Y) :=
    sum_torsion_of_inv (sum_preserves_inl_of_noIso_discrete crowded)
  intro _
  have : DiscreteTopology (X ⊕ Y) := separable_t1_cdh_torsion_discrete
  have : Finite (X ⊕ Y) := discrete_torsionHomeo_finite
  exact inf (Finite.of_injective (Sum.inl : X → X ⊕ Y) Sum.inl_injective)

/-- An infinite Boolean group with strong local homogeneity and periodic homeomorphisms. -/
public theorem op6288 : HomeomorphismProfile00001011101101011100000 :=
  ⟨X, inferInstance, inferInstance, torsion, not_compact, inferInstance, not_connected,
    not_metric, not_countable, not_cog, not_hfpp, inferInstance, not_cdh, inferInstance⟩

/-- Adjoining one isolated point gives a space that fails bihomogeneity. -/
public theorem op5091 :
    HomeomorphismGroupsRowMUA3x078TorsionHomeomorphismGroupAndNotBihomogeneouHEC3690 :=
  exists_slh_torsion_not_bihomogeneous_iff.mpr
    ⟨X, inferInstance, inferInstance, torsion, inferInstance, inf⟩

/-- A pair of isolated points allows a fixed-point-free homeomorphism. -/
public theorem op6584 : HomeomorphismProfile00001000001101001100000 := by
  exact ⟨X ⊕ Bool, inferInstance, sum_profile Bool (sum_not_hfpp_of_both not_hfpp bool_not_hfpp)
    (sum_not_cdh Bool)⟩

/-- A single isolated point is fixed by every homeomorphism. -/
public theorem op6592 : HomeomorphismProfile00001000001111001100000 :=
  ⟨X ⊕ Unit, inferInstance, sum_profile Unit (sum_unit_hfpp crowded) (sum_not_cdh Unit)⟩

/-- Every countable intersection of neighbourhoods of a nonzero point of the
dense core meets the complementary summand. -/
public theorem op11453 : RankedTriple0793 := by
  refine ⟨X, inferInstance, ?_, inferInstance, torsion⟩
  intro _
  obtain ⟨d, hd⟩ := exists_ne (0 : D)
  obtain ⟨U, ho, he⟩ := (GDeltaSpace.points (dPoint d)).eq_iInter_nat
  have hu : dPoint d ∈ ⋂ n, U n := he ▸ mem_singleton _
  choose I hi hs using fun n ↦ cylinder ((ho n).mem_nhds (mem_iInter.mp hu n))
  obtain ⟨r, hr⟩ := realize (⋃ n, I n) (small_countable (countable_iUnion fun n ↦
    (hi n).countable)) (phi (dPoint d))
  have h : rPoint r ∈ ({dPoint d} : Set X) := by
    rw [he]
    exact mem_iInter.mpr fun n ↦ hs n _ (fun j hj ↦ hr (mem_iUnion.mpr ⟨n, hj⟩))
  exact hd (congrArg (fun x : X ↦ x.val.1) (mem_singleton_iff.mp h).symm)

end

section

attribute [local instance] continuumSetup

/-- A nonseparable refinement after deleting two points. -/
public theorem op6277 : HomeomorphismProfile00001011101100101100000 := by
  obtain ⟨p, q, hpq, _, h⟩ := holes
  obtain ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, _, hcdh, ha⟩ :=
    refined ((finite_singleton q).insert p).isClosed.isOpen_compl h
  exact ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk,
    fun he ↦ h.pair p q hpq (compl_compl _) (hp.mp he), hs, hcdh large_core, ha⟩

/-- A nonseparable refinement after deleting one point. -/
public theorem op6301 : HomeomorphismProfile00001011101110101100000 := by
  obtain ⟨p, _, _, h, _⟩ := holes
  obtain ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, _, hcdh, _⟩ :=
    refined isClosed_singleton.isOpen_compl h
  exact ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk,
    hp.mpr (h.one p (compl_compl _)), hs, hcdh large_core⟩

/-- A nonseparable two-point deletion with periodic homeomorphisms. -/
public theorem op6291 : HomeomorphismProfile00001011101101101100000 := by
  obtain ⟨p, q, hpq, _, h⟩ := holes
  exact ⟨↥({p, q}ᶜ : Set X), inferInstance, h.two, h.periodic, h.noncompact, inferInstance,
    h.disconnected, h.nonmetric, h.uncountable, h.nocog, h.pair p q hpq (compl_compl _),
    h.slh, h.cdh.mpr large_core, h.nogroup⟩

/-- A nonseparable one-point deletion with the homeomorphism fixed-point property. -/
public theorem op6309 : HomeomorphismProfile00001011101111101100000 := by
  obtain ⟨p, _, _, h, _⟩ := holes
  exact ⟨↥({p}ᶜ : Set X), inferInstance, h.two, h.periodic, h.noncompact, inferInstance,
    h.disconnected, h.nonmetric, h.uncountable, h.nocog, h.one p (compl_compl _),
    h.slh, h.cdh.mpr large_core⟩

private theorem cdh {Y : Type} [TopologicalSpace Y] (hy : ¬SeparableSpace Y) :
    CountableDenseHomogeneousSpace Y :=
  ⟨fun D _ hc hd _ _ ↦ (hy ⟨D, hc, hd⟩).elim⟩

private theorem sum_cdh (Y : Type) [TopologicalSpace Y] :
    CountableDenseHomogeneousSpace (X ⊕ Y) :=
  cdh fun hs ↦ large_core (separableSpace_sum_iff.mp hs).1

/-- Increasing the size of the core yields a nonseparable group, so countable dense
homogeneity holds vacuously. -/
public theorem op6293 : HomeomorphismProfile00001011101101111100000 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, Space.not_compactSpace, inferInstance,
    Space.not_preconnectedSpace, not_metric, not_countable, not_cog, not_hfpp, inferInstance,
    cdh large_core, inferInstance⟩

/-- The sum with two isolated points is still nonseparable. -/
public theorem op6586 : HomeomorphismProfile00001000001101101100000 :=
  ⟨X ⊕ Bool, inferInstance, sum_profile Bool (sum_not_hfpp_of_both not_hfpp bool_not_hfpp)
    (sum_cdh Bool)⟩

/-- The sum with one isolated point is still nonseparable. -/
public theorem op6594 : HomeomorphismProfile00001000001111101100000 :=
  ⟨X ⊕ Unit, inferInstance, sum_profile Unit (sum_unit_hfpp crowded) (sum_cdh Unit)⟩

end

/-- The refined punctured group is homogeneous and nonmetrizable but fails countable dense
homogeneity. -/
public theorem op11511 : HomeomorphismObstructionRowMUA11511 := by
  obtain ⟨Z, t, h₂, _, _, hd, _, hm, _, _, hp, _, hn⟩ := op6296
  have : BihomogeneousSpace Z := stronglyTwoHomogeneous_bihomogeneous
  exact ⟨Z, t, inferInstance, PolishSpaces.bihomogeneous_homogeneous, hp, hn, hd, hm⟩

/-- The refined punctured group is disconnected and homogeneous, and every homeomorphism fixes
a point. -/
public theorem op11521 : HomeomorphismObstructionRowMUA11521 := by
  obtain ⟨Z, t, h₂, _, _, hd, hdis, _, _, _, hp, _, hn⟩ := op6296
  have : BihomogeneousSpace Z := stronglyTwoHomogeneous_bihomogeneous
  exact ⟨Z, t, inferInstance, PolishSpaces.bihomogeneous_homogeneous, hp, hn, hdis⟩

/-- Deleting a point forces fixed points while preserving periodicity and transitivity. -/
public theorem op11525 : HomeomorphismObstructionRowMUA11525 := by
  obtain ⟨Z, t, h₂, ht, _, hd, hdis, _, _, _, hp, _, _⟩ := op6296
  have : BihomogeneousSpace Z := stronglyTwoHomogeneous_bihomogeneous
  exact ⟨Z, t, inferInstance, ht, PolishSpaces.bihomogeneous_homogeneous, hp, hdis⟩

/-- The nonseparable Boolean group has periodic homeomorphisms and fails the compact-open
condition. -/
public theorem op11540 : HomeomorphismObstructionRowMUA11540 := by
  obtain ⟨Z, t, _, ht, _, hd, _, _, _, hk, _, _, _, ha⟩ := op6293
  exact ⟨Z, t, inferInstance, ht, hk, ha⟩

/-- In the nonseparable Boolean group, countable dense homogeneity holds vacuously. -/
public theorem op11541 : HomeomorphismObstructionRowMUA11541 := by
  obtain ⟨Z, t, _, ht, _, hd, _, hm, _, _, _, _, hn, ha⟩ := op6293
  exact ⟨Z, t, inferInstance, ht, hn, ha, hm⟩

/-- Removing two points from the separable group rules out a compatible group law. -/
public theorem op11542 : HomeomorphismObstructionRowMUA11542 := by
  obtain ⟨Z, t, h₂, _, _, hd, hdis, _, _, _, _, _, hn, ha⟩ := op6286
  exact ⟨Z, t, inferInstance, h₂, hn, ha, hdis⟩

/-- The refined punctured group admits double transitivity without strong local homogeneity. -/
public theorem op11561 : HomeomorphismObstructionRowMUA11561 := by
  obtain ⟨Z, t, h₂, _, _, hd, hdis, _, _, _, hp, hs, _⟩ := op6296
  exact ⟨Z, t, inferInstance, h₂, hp, hs, hdis⟩

end TopologyByExample.OpenProblems.Solutions.PeriodicBooleanGroup
