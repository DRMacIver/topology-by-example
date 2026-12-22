/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianIdeals
public import TopologyByExample.Theorems.LocallyFreeFundamentalGroups
public import TopologyByExample.Theorems.PathDevelopment
import TopologyByExample.Theorems.ArtinianHomotopy
import TopologyByExample.Theorems.HomologyPairs
import all TopologyByExample.Theorems.LocallyFreeFundamentalGroups
import all TopologyByExample.Theorems.PathDevelopmentRoutes
import all TopologyByExample.Theorems.FundamentalGroupLifts
import TopologyByExample.Theorems.PartialLiftHomology
import TopologyByExample.Theorems.PathDevelopmentTrans
import TopologyByExample.Theorems.PerfectFundamentalGroups
import all TopologyByExample.Theorems.PerfectPartialLifts
import TopologyByExample.Theorems.TriageBatch4Theorems
import Mathlib.GroupTheory.FreeGroup.CyclicallyReduced
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.Topology.Subpath
import Mathlib.Tactic.TypeStar

/-!
# Free fundamental groups from a single cover of multiplicity at most two

A single open cover by simply connected sets suffices if no three members
meet. Use the endpoint labels and developments of the global refinement
theorem on this prescribed cover. This gives a section of the canonical
projection from the free group on the underlying set of the fundamental
group, without any separation or compactness assumptions. In an Artinian
space of dimension at most one the irredundant cover by ultraconnected
open sets provides the required cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X]

namespace FreeCharts

variable {U : ι → Set X} {G : Type*} [Group G]

/-- When the prescribed increments agree on overlaps, the endpoint of
a development beginning at one defines a homomorphism on based loops. -/
theorem development_hom (ho : ∀ i, IsOpen (U i)) (hc : ∀ z, ∃ i, z ∈ U i)
    (k : ι → X → G) (ha : ∀ p : I → X, Continuous p → Agree U k p) (x : X) :
    ∃ L : FundamentalGroup X x →* G, ∀ p : Path x x, ∀ D : I → G, Develops U k p D →
      D 0 = 1 → L (FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk p)) = D 1 := by
  classical
  choose D hz hd using fun p : Path x x ↦
    exists_development ho p.continuous (fun t ↦ hc _) (ha _ p.continuous)
  choose p hp using fun a : FundamentalGroup X x ↦
    Path.Homotopic.Quotient.mk_surjective a.toPath
  let f (a : FundamentalGroup X x) := D (p a) 1
  have val (a : FundamentalGroup X x) (q : Path x x)
      (hq : Path.Homotopic.Quotient.mk q = a.toPath) (E : I → G)
      (he : Develops U k q E) (h0 : E 0 = 1) : f a = E 1 := by
    obtain ⟨H⟩ := Path.Homotopic.Quotient.eq.mp ((hp a).trans hq.symm)
    exact same_endpoint ho ha H (fun z ↦ hc _) (hd _) he (hz _) h0
  have mul (a b : FundamentalGroup X x) : f (a * b) = f a * f b := by
    let q := (p b).trans (p a)
    have hq : Path.Homotopic.Quotient.mk q = (a * b).toPath := by
      unfold q
      rw [Path.Homotopic.Quotient.mk_trans, hp, hp]
      rfl
    exact (val _ q hq _ (hd q) (hz q)).trans
      (develops_trans _ _ (hd (p b)) (hd (p a)) (hd q) (hz _) (hz _) (hz _) ho
        (fun t ↦ hc _) (fun t ↦ hc _))
  have one : f 1 = 1 := mul_left_cancel
    (show f 1 * f 1 = f 1 * 1 by rw [← mul, one_mul, mul_one])
  exact ⟨⟨⟨f, one⟩, mul⟩, fun q E he h0 ↦ val _ q rfl E he h0⟩

/-- A cover of multiplicity at most two on which parallel paths represent
the same class in the ambient space supplies a lift through the free group. -/
theorem section_of_orderTwo_cover (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ z, ∃ i, z ∈ U i) (hs : ∀ i {a b : X} (p q : Path a b),
      (∀ t, p t ∈ U i) → (∀ t, q t ∈ U i) → p.Homotopic q)
    (hm : ∀ z i j k, z ∈ U i → z ∈ U j → z ∈ U k → i = j ∨ i = k ∨ j = k) (x : X) :
    ∃ L : FundamentalGroup X x →* FreeGroup (FundamentalGroup X x),
      Function.LeftInverse (FreeGroup.lift id) L := by
  have hlocal : CWComplexes.SemilocallySimple X := by
    intro z
    obtain ⟨i, h⟩ := hc z
    exact ⟨U i, ho i, h, hs i⟩
  obtain ⟨_, _, v, -, -, -, ht, hl, -, hh⟩ := routes x hlocal
  choose g hg using fun i ↦ endpoint_labels (U i) (hs i) v ht hh
  obtain ⟨k, hk, hinc⟩ := liftCharts_of_order_two U g hm
  have ha (p : I → X) (h : Continuous p) : Agree U k p := by
    let r : Path (p 0) (p 1) := ⟨⟨p, h⟩, rfl, rfl⟩
    intro i j a b hab hi hj
    exact hinc i j _ _ (hi _ (left_mem_Icc.mpr hab)) (hj _ (left_mem_Icc.mpr hab))
      (hi _ (right_mem_Icc.mpr hab)) (hj _ (right_mem_Icc.mpr hab))
      ((hg i _ (subpath_mem r hab hi)).trans (hg j _ (subpath_mem r hab hj)).symm)
  obtain ⟨L, hL⟩ := development_hom ho hc k ha x
  refine ⟨L, fun a ↦ ?_⟩
  obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective a.toPath
  obtain ⟨D, hz, hd⟩ := exists_development ho p.continuous (fun t ↦ hc _) (ha _ p.continuous)
  have he : FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk p) = a :=
    congrArg FundamentalGroup.fromPath hp
  rw [← he, hL p D hd hz]
  exact (project v ht hh ho hg hk p (fun t ↦ hc _) hd hz).trans (hl p)

end FreeCharts

/-- The fundamental group at any point is free if there is an open cover by
simply connected sets with no point in three distinct members. -/
theorem isFreeGroup_fundamental_of_orderTwo_cover (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) (hs : ∀ i, SimplyConnectedSpace (U i))
    (hm : ∀ x i j k, x ∈ U i → x ∈ U j → x ∈ U k → i = j ∨ i = k ∨ j = k) (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  obtain ⟨L, hL⟩ := FreeCharts.section_of_orderTwo_cover U ho hc
    (fun i {_ _} p q ↦ by have := hs i; exact FreeCharts.parallel (S := U i) p q) hm x
  exact IsFreeGroup.ofMulEquiv (MonoidHom.ofInjective hL.injective).symm

namespace ArtinianSpace

variable [ArtinianSpace X] [DimAtMostOneSpace X]

/-- Every fundamental group of an Artinian space of covering dimension at most one is free. -/
theorem free_fundamentalGroup (x : X) : IsFreeGroup (FundamentalGroup X x) := by
  obtain ⟨m, U, ho, hc, hn, hu, hm⟩ := ultraconnected_cover (X := X)
  have := alexandrov (X := X)
  have := alexandrov_pSpace (X := X)
  refine isFreeGroup_fundamental_of_orderTwo_cover U ho hc (fun i ↦ ?_) hm x
  have := hu i
  have : Nonempty (U i) := (hn i).to_subtype
  exact LocalHomotopy.simplyConnected_of_weak PSpace.weakContractible_of_ultraconnected

/-- Freeness excludes torsion in every fundamental group. -/
theorem torsionFree_fundamentalGroup : TorsionFreeFundamentalGroupSpace X := by
  constructor
  intro x g n hn he
  have := free_fundamentalGroup x
  exact pow_left_injective hn (he.trans (one_pow n).symm)

/-- If first homology vanishes then the free fundamental groups are perfect, hence trivial. -/
theorem trivial_fundamentalGroup [TrivialFirstHomologySpace X] (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  have := free_fundamentalGroup x
  have h := trivial_free_of_perfect (mem_commutator_of_trivialFirstHomology x)
  exact ⟨fun a b ↦ (h a).trans (h b).symm⟩

/-- In particular trivial first homology implies finiteness of the fundamental groups. -/
theorem finite_fundamentalGroup [TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivial_fundamentalGroup x; infer_instance⟩

/-- Asphericity and freeness of the fundamental groups exclude torsion in every degree. -/
theorem torsionFree_homology [AsphericalSpace X] : TorsionFreeHomologySpace X := by
  apply LiftedGroups.torsionFree
  intro x
  have := free_fundamentalGroup x
  exact LocallyFree.partialLifts fun H _ ↦ inferInstance

end ArtinianSpace

end TopologyByExample
