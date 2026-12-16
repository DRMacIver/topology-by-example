/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Rat.Init
public import Mathlib.Logic.Equiv.Sum
import Mathlib.MeasureTheory.MeasurableSpace.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Topology.Connected.Basic
import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.Lattice
import Mathlib.Topology.Order.Real
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle04
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle06
public import TopologyByExample.Theorems.General.Bundle09
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.MetricAndDimension.Bundle03
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle03
public import TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.General.Bundle10`

Consolidated from 27 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AbelianMinimal
section _Consolidated_001

/-!
# Dense orbits for abelian homeomorphism groups

A compact metrizable space with abelian homeomorphism group and finitely many
dense orbits covering it is homogeneous. A Baire argument supplies open sets
whose images under all homeomorphisms are uniformly small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.HomeoGroups

namespace AbelianMinimal

variable {X : Type*} [MetricSpace X] [CompactSpace X] [AbelianHomeomorphismGroup X]
  [FinitelyManyOrbitsSpace X]

omit [FinitelyManyOrbitsSpace X] [CompactSpace X] in
private theorem swap (f g : X ≃ₜ X) (x : X) : f (g x) = g (f x) :=
  DFunLike.congr_fun (AbelianHomeomorphismGroup.out g f) x

private theorem small_open [Nonempty X] {ε : ℝ} (hε : 0 < ε) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧
      ∀ x ∈ U, ∀ y ∈ U, ∀ g : X ≃ₜ X, dist (g x) (g y) ≤ ε := by
  obtain ⟨S, hS, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  have : Finite S := hS.to_subtype
  have : Nonempty C(X, X) := ⟨ContinuousMap.id X⟩
  let f := denseSeq C(X, X)
  let A (i : S × ℕ) := {x : X | ∀ g : X ≃ₜ X, dist (g x) (f i.2 (g i.1)) ≤ ε / 2}
  have hc (i : S × ℕ) : IsClosed (A i) := by
    simp only [A, ofPred_forall]
    exact isClosed_iInter fun g ↦ isClosed_le (g.continuous.dist continuous_const) continuous_const
  have hu : ⋃ i, A i = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨s, hs, h, rfl⟩ := hcov x
    obtain ⟨n, hn⟩ := Metric.denseRange_iff.mp (denseRange_denseSeq C(X, X))
      h.toContinuousMap _ (half_pos hε)
    refine mem_iUnion.mpr ⟨(⟨s, hs⟩, n), ?_⟩
    intro g
    rw [swap g h]
    exact (ContinuousMap.dist_apply_le_dist (f := h.toContinuousMap) (g := f n) (g s)).trans hn.le
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hc hu
  refine ⟨_, isOpen_interior, hi, fun x hx y hy g ↦ ?_⟩
  have hx' := (show x ∈ A i from interior_subset hx) g
  have hy' := (show y ∈ A i from interior_subset hy) g
  exact (dist_triangle_right (g x) (g y) (f i.2 (g i.1))).trans
    ((add_le_add hx' hy').trans_eq (add_halves ε))

private theorem cauchy_maps (x y : X) (hx : Dense (range fun g : X ≃ₜ X ↦ g x))
    (hy : Dense (range fun g : X ≃ₜ X ↦ g y)) (u : ℕ → X ≃ₜ X)
    (hu : Tendsto (fun n ↦ u n x) atTop (𝓝 y)) :
    CauchySeq (fun n ↦ (u n).toContinuousMap) := by
  have : Nonempty X := ⟨x⟩
  apply Metric.cauchySeq_iff.mpr
  intro ε hε
  obtain ⟨U, ho, hn, hsmall⟩ := small_open (X := X) (half_pos hε)
  obtain ⟨_, hz, g, rfl⟩ := dense_iff_inter_open.mp hy U ho hn
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hu.eventually
    ((ho.preimage g.continuous).eventually_mem hz))
  refine ⟨N, fun m hm n hn ↦ lt_of_le_of_lt ?_ (half_lt_self hε)⟩
  apply ContinuousMap.dist_le_iff_of_nonempty.mpr
  intro z
  refine closure_minimal ?_ (isClosed_le
    ((u m).continuous.dist (u n).continuous) (continuous_const (y := ε / 2))) (hx z)
  rintro _ ⟨k, rfl⟩
  change dist (u m (k x)) (u n (k x)) ≤ ε / 2
  rw [swap (u m) k, swap (u n) k]
  simpa using hsmall _ (hN m hm) _ (hN n hn) (g.symm.trans k)

omit [FinitelyManyOrbitsSpace X] in
private theorem cauchy_inverses (u : ℕ → X ≃ₜ X)
    (hu : CauchySeq (fun n ↦ (u n).toContinuousMap)) :
    CauchySeq (fun n ↦ (u n).symm.toContinuousMap) := by
  apply Metric.cauchySeq_iff.mpr
  intro ε hε
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu ε hε
  refine ⟨N, fun m hm n hn ↦ (ContinuousMap.dist_lt_iff hε).mpr ?_⟩
  intro x
  obtain ⟨z, rfl⟩ := ((u n).trans (u m)).surjective x
  change dist ((u m).symm (u m (u n z))) ((u n).symm (u m (u n z))) < ε
  rw [(u m).symm_apply_apply, swap (u m) (u n), (u n).symm_apply_apply]
  exact (ContinuousMap.dist_lt_iff hε).mp (hN n hn m hm) z

end AbelianMinimal

open AbelianMinimal

/-- In a compact metrizable space with abelian homeomorphism group and finitely many
orbits, density of each orbit implies homogeneity. -/
theorem homogeneous_of_dense_orbits {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [AbelianHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    (hd : ∀ x : X, Dense (range fun g : X ≃ₜ X ↦ g x)) : HomogeneousSpace X := by
  let := metrizableSpaceMetric X
  constructor
  intro x y
  obtain ⟨v, hv, hlim⟩ := mem_closure_iff_seq_limit.mp (hd x y)
  choose u hu using hv
  have ht : Tendsto (fun n ↦ u n x) atTop (𝓝 y) := by simpa only [hu] using hlim
  have hc := cauchy_maps x y (hd x) (hd y) u ht
  obtain ⟨f, hf⟩ := cauchySeq_tendsto_of_complete hc
  obtain ⟨g, hg⟩ := cauchySeq_tendsto_of_complete (cauchy_inverses u hc)
  let e : X ≃ₜ X :=
    { toFun := f
      invFun := g
      left_inv := fun z ↦ tendsto_nhds_unique
        (hg.eval (hf.eval (tendsto_const_nhds (x := z)))) (by simp)
      right_inv := fun z ↦ tendsto_nhds_unique
        (hf.eval (hg.eval (tendsto_const_nhds (x := z)))) (by simp)
      continuous_toFun := f.continuous
      continuous_invFun := g.continuous }
  exact ⟨e, tendsto_nhds_unique (hf.eval (tendsto_const_nhds (x := x))) ht⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.AbelianSummands
section _Consolidated_002

/-!
# Distinguishing summands by commutativity

A connected summand with nonabelian homeomorphism group cannot be moved
into a summand with abelian homeomorphism group, since commutativity
passes to clopen subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A connected nonabelian summand is invariant next to an abelian summand. -/
theorem sum_preserves_inl_of_nonabelian_abelian [PreconnectedSpace X]
    [AbelianHomeomorphismGroup Y] (hn : ¬AbelianHomeomorphismGroup X)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl := by
  have step (f : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : f '' range Sum.inl ⊆ range Sum.inl := by
    rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    cases hx : f (Sum.inl x) with
    | inl z => exact mem_range_self z
    | inr y =>
      exfalso
      have hpre : IsPreconnected (f '' range Sum.inl) :=
        (isPreconnected_range continuous_inl).image f f.continuous.continuousOn
      have hs : f '' range Sum.inl ⊆ range Sum.inr := hpre.subset_isClopen isClopen_range_inr
        ⟨Sum.inr y, ⟨_, mem_range_self x, hx⟩, mem_range_self y⟩
      have hg (z : X) : ∃ w : Y, Sum.inr w = f (Sum.inl z) := hs ⟨_, mem_range_self z, rfl⟩
      choose g hg using hg
      have he : (Sum.inr : Y → X ⊕ Y) ∘ g = f ∘ Sum.inl := funext hg
      have hi : IsEmbedding g := (IsEmbedding.inr (X := X)).of_comp_iff.mp
        (he.symm ▸ f.isEmbedding.comp IsEmbedding.inl)
      have hc : IsClopen (f '' range Sum.inl) :=
        ⟨f.isClosedMap _ isClopen_range_inl.1, f.isOpenMap _ isClopen_range_inl.2⟩
      have he' : range g = (Sum.inr : Y → X ⊕ Y) ⁻¹' (f '' range Sum.inl) := by
        rw [← range_comp, ← he, range_comp, preimage_image_eq _ Sum.inr_injective]
      have hcg : IsClopen (range g) := he'.symm ▸ hc.preimage continuous_inr
      exact hn ((Homeomorph.abelianHomeomorphismGroup_iff hi.toHomeomorph).mpr
        (abelianHomeomorphismGroup_of_isClopen hcg))
  refine Subset.antisymm (step h) fun z hz => ?_
  exact ⟨_, step h.symm ⟨z, hz, rfl⟩, h.apply_symm_apply z⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.BooleanIncidenceFactor
section _Consolidated_003

/-!
# An uncountable compact factor with Boolean homeomorphism group

The distinct spectra of the axes force sharp transitivity. This supplies
a compact uncountable factor for which every proper closed set is countable,
so homeomorphisms split off the factor in products with countable
hyperconnected T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.Spaces.Incidence.BooleanFactor

open Axes HomeoGroups

/-- The compact incidence space on the restricted product of Boolean groups. -/
abbrev X := AxisCompact.Point data

instance sharp : UniquelyHomogeneousSpace X := AxisCompact.sharpY data

instance comm : AbelianHomeomorphismGroup X where
  out f g := by
    obtain ⟨a, ha⟩ := AxisCompact.shiftY data f
    obtain ⟨b, hb⟩ := AxisCompact.shiftY data g
    apply Homeomorph.ext
    intro x
    change g (f x) = f (g x)
    rw [hb, ha, ha, hb]
    change b * (a * AxisCompact.val data x) = a * (b * AxisCompact.val data x)
    rw [← mul_assoc, ← mul_assoc, family_comm b a]

instance bi : BihomogeneousSpace X where
  out x y := by
    let a := AxisCompact.val data y * (AxisCompact.val data x)⁻¹
    have h : AxisCompact.val data y = a * AxisCompact.val data x :=
      (inv_mul_cancel_right _ _).symm
    refine ⟨AxisCompact.leftY data a, h.symm, ?_⟩
    change a * AxisCompact.val data y = AxisCompact.val data x
    rw [h, ← mul_assoc, ← sq, show a ^ 2 = 1 by
      simpa only [sq, family_inv a] using inv_mul_cancel a, one_mul]

instance torsionX : TorsionHomeomorphismGroup X := bihomogeneous_abelian_torsion

/-- All proper closed subsets of the first factor are countable. -/
theorem split (Y : Type) [TopologicalSpace Y] [T1Space Y] [Countable Y]
    [PreirreducibleSpace Y] [Nonempty Y] : SplitsProduct X Y :=
  splits_of_countable_closed fun _ ↦ AxisCompact.closed_countable data

end TopologyByExample.Spaces.Incidence.BooleanFactor

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.BouquetClassical
section _Consolidated_004

/-!
# Category, sequences and size in Knaster–Kuratowski bouquets

The open petals have dense union. A point selected at the same height and
position in each petal forms a closed discrete copy of the index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology Cardinal

namespace TopologyByExample.KnasterDowkerBouquet

variable {D : Type} [TopologicalSpace D]

private theorem meets_petal [Nonempty D] {U : Set (KnasterDowkerBouquet D)}
    (ho : IsOpen U) (hu : U.Nonempty) : ∃ d : D, (petal d ⁻¹' U).Nonempty := by
  obtain ⟨d, hm⟩ : ∃ d : D, (iota d ⁻¹' U).Nonempty := by
    obtain ⟨x,hx⟩ := hu
    cases x with
    | apex => exact ⟨Classical.ofNonempty,kApex,by simpa only [mem_preimage,iota_kApex]⟩
    | base d => exact ⟨d,kBase,by simpa only [mem_preimage,iota_kBase]⟩
    | petal d z => exact ⟨d,z.val,by simpa only [mem_preimage,iota_of_inner]⟩
  refine ⟨d,?_⟩
  by_contra hn
  have sub : iota d ⁻¹' U ⊆ {kApex,kBase} := by
    intro z hz
    by_contra h
    simp only [mem_insert_iff,mem_singleton_iff,not_or] at h
    exact hn ⟨⟨z,h⟩,by rwa [mem_preimage, ← iota_of_inner]⟩
  have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
  have hc : IsClopen (iota d ⁻¹' U) :=
    ⟨(((finite_singleton _).insert _).subset sub).isClosed,ho.preimage (continuous_iota d)⟩
  have he := (preconnectedSpace_iff_clopen.mp this _ hc).resolve_left hm.ne_empty
  exact hn ⟨witnessInner, by rw [mem_preimage, ← iota_of_inner]; exact
    (show witnessInner.val ∈ iota d ⁻¹' U from he.symm ▸ mem_univ _)⟩

/-- The open petals are Baire spaces and have dense union. -/
theorem baire [Nonempty D] : BaireSpace (KnasterDowkerBouquet D) := by
  have : BaireSpace K := KnasterKuratowskiFan.baireSpace
  have ho : IsOpen {z : K | z ≠ kApex ∧ z ≠ kBase} :=
    isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl
  have : BaireSpace KInner := ho.baireSpace
  refine ⟨fun f h hd ↦ dense_iff_inter_open.mpr ?_⟩
  intro U hU hu
  obtain ⟨d,hm⟩ := meets_petal hU hu
  have hi := dense_iInter_of_isOpen (fun n ↦ (h n).preimage (continuous_petal d))
    (fun n ↦ (hd n).preimage (isOpenEmbedding_petal d).isOpenMap)
  obtain ⟨z,hz,he⟩ := dense_iff_inter_open.mp hi _ (hU.preimage (continuous_petal d)) hm
  exact ⟨petal d z,hz,mem_iInter.mpr fun n ↦ mem_iInter.mp he n⟩

/-- An ordinary open petal contains an injective convergent sequence. -/
theorem sequence [Nonempty D] :
    HasNontrivialConvergentSequence (KnasterDowkerBouquet D) := by
  have h : HasNontrivialConvergentSequence KInner := by
    by_contra hn
    have := CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hn
    exact not_discreteTopology_kInner SequentiallyDiscreteSpace.discreteTopology
  obtain ⟨f,x,hi,ht⟩ := h.out
  let d : D := Classical.ofNonempty
  exact ⟨petal d ∘ f,petal d x,(petal_injective d).comp hi,
    ((continuous_petal d).tendsto x).comp ht⟩

private def mark (d : D) : KnasterDowkerBouquet D := petal d witnessInner

omit [TopologicalSpace D] in
private theorem inj : Function.Injective (mark (D := D)) :=
  fun _ _ h ↦ (petal.inj h).1

private theorem closed_marks {S : Set (KnasterDowkerBouquet D)} (hs : S ⊆ range mark) :
    IsClosed S := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff.mpr ⟨fun _ ↦ ⟨_,dist_kApex_pos witnessInner,?_⟩,
    fun d _ ↦ ⟨univ,isOpen_univ,trivial,_,dist_kBase_pos witnessInner,?_,?_⟩,fun d ↦ ?_⟩
  · intro d z hz he
    obtain ⟨x,hx⟩ := hs he
    exact hz.ne (congrArg (fun t : KInner ↦ dist t.val kApex) (petal.inj hx).2.symm)
  · intro x _ h
    obtain ⟨a,ha⟩ := hs h
    cases ha
  · intro d _ z hz he
    obtain ⟨x,hx⟩ := hs he
    exact hz.ne (congrArg (fun t : KInner ↦ dist t.val kBase) (petal.inj hx).2.symm)
  · rw [preimage_compl, isOpen_compl_iff]
    apply ((finite_singleton witnessInner).subset ?_).isClosed
    intro z hz
    obtain ⟨x,hx⟩ := hs hz
    exact (petal.inj hx).2.symm

/-- For an uncountable index set, the marked points have no accumulation point. -/
theorem not_extent [Uncountable D] : ¬ ∀ S : Set (KnasterDowkerBouquet D),
    ¬ S.Countable → ∃ x, AccPt x (𝓟 S) := by
  intro h
  obtain ⟨x,hx⟩ := h (range mark) (fun hc ↦ not_countable_univ
    (by simpa only [preimage_range] using hc.preimage inj))
  have ho := (closed_marks (D := D) (S := range mark \ {x}) sdiff_subset).isOpen_compl
  obtain ⟨y,⟨hy,hz⟩,hne⟩ := accPt_iff_nhds.mp hx _ (ho.mem_nhds (by simp))
  exact hy ⟨hz,hne⟩

/-- Petal interiors are pairwise disjoint nonempty open sets. -/
theorem not_ccc [Uncountable D] : ¬ ∀ S : Set (Set (KnasterDowkerBouquet D)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : D → Set (KnasterDowkerBouquet D) := fun d ↦ range (petal d)
  have hc := h (range f) (by
    rintro _ ⟨d,rfl⟩
    exact ⟨(isOpenEmbedding_petal d).isOpen_range,mark d,mem_range_self _⟩) (by
    rintro _ ⟨d,rfl⟩ _ ⟨e,rfl⟩ hn
    apply disjoint_left.mpr
    rintro _ ⟨z,rfl⟩ ⟨w,hw⟩
    exact hn (congrArg f (petal.inj hw).1.symm))
  have hi : Function.Injective f := by
    intro d e he
    obtain ⟨w,hw⟩ := (show mark d ∈ f e from he ▸ (show mark d ∈ f d from mem_range_self _))
    exact (petal.inj hw).1.symm
  exact not_countable_univ (α := D) (by simpa only [preimage_range] using hc.preimage hi)

/-- A closed discrete set, with one point per petal. -/
theorem closed_discrete (h : 𝔠 ≤ #D) :
    ∃ s : Set (KnasterDowkerBouquet D), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨range mark,closed_marks subset_rfl,?_,h.trans_eq (mk_congr (Equiv.ofInjective _ inj))⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨d,rfl⟩
  refine ⟨range (petal d),(isOpenEmbedding_petal d).isOpen_range,Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_range_self _,mem_range_self _⟩)⟩
  rintro _ ⟨⟨z,rfl⟩,e,he⟩
  rw [← he]
  exact congrArg mark (petal.inj he).1

private theorem inner_card : #KInner = 𝔠 := by
  have h : #K = 𝔠 := by
    refine le_antisymm ((mk_set_le _).trans_eq (by simp [mk_prod,mk_real,continuum_mul_self])) ?_
    exact (show #PuncturedKnasterKuratowskiFan = 𝔠 from FanCardinality.punctured).ge.trans
      (mk_le_mk_of_subset (subset_insert _ _))
  have hfin : ({kApex,kBase} : Set K).Finite := (finite_singleton _).insert _
  have hInf : (univ : Set K).Infinite :=
    aleph0_le_mk_set.mp (by rw [mk_univ,h];exact aleph0_le_continuum)
  have e : {z : K | z ≠ kApex ∧ z ≠ kBase} = Set.univ \ {kApex,kBase} := by
    ext; simp
  change #({z : K | z ≠ kApex ∧ z ≠ kBase} : Set K) = 𝔠
  rw [e,mk_sdiff_eq_left_of_finite hInf hfin,mk_univ,h]

omit [TopologicalSpace D] in
/-- The size is the larger of the size of the base and the continuum. -/
theorem card {D : Type*} [Nonempty D] :
    #(KnasterDowkerBouquet D) = max #D 𝔠 := by
  let d : D := Classical.ofNonempty
  refine le_antisymm ?_ (max_le (mk_le_of_injective base_injective)
    (by simpa [inner_card] using (lift_mk_le'.mpr ⟨⟨_, petal_injective d⟩⟩)))
  let a := max #D 𝔠
  have ha : ℵ₀ ≤ a := aleph0_le_continuum.trans (le_max_right _ _)
  let f : Unit ⊕ D ⊕ (D × KInner) → KnasterDowkerBouquet D :=
    Sum.elim (fun _ ↦ apex) (Sum.elim base fun p ↦ petal p.1 p.2)
  have hf : Function.Surjective f := by
    intro y
    cases y with
    | apex => exact ⟨.inl (),rfl⟩
    | base x => exact ⟨.inr (.inl x),rfl⟩
    | petal x z => exact ⟨.inr (.inr (x,z)),rfl⟩
  apply (mk_le_of_surjective hf).trans
  simp only [mk_sum,mk_prod,lift_id,inner_card,mk_unit,lift_continuum,lift_one,lift_uzero]
  have hd : #D ≤ a := le_max_left _ _
  have hp := (mul_le_mul' hd (show 𝔠 ≤ a from le_max_right _ _)).trans_eq (mul_eq_self ha)
  exact (add_le_add (one_le_aleph0.trans ha)
    ((add_le_add hd hp).trans_eq (Cardinal.add_eq_self ha))).trans_eq (Cardinal.add_eq_self ha)

/-- Countable collar and apex bases suffice whenever the index space is first countable. -/
theorem first {D : Type*} [TopologicalSpace D] [FirstCountableTopology D] :
    FirstCountableTopology (KnasterDowkerBouquet D) := by
  constructor
  intro x
  cases x with
  | petal d z =>
    rw [← (isOpenEmbedding_petal d).map_nhds_eq]
    infer_instance
  | apex =>
    suffices h : (𝓝 (apex : KnasterDowkerBouquet D)).HasBasis (fun _ ↦ True)
        (fun n : ℕ ↦ apexBall (1 / (n + 1 : ℝ))) from h.isCountablyGenerated
    constructor
    intro U
    constructor
    · intro hu
      obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨r, hr, h⟩ := (isOpen_iff.mp ho).1 hx
      obtain ⟨n,hn⟩ := exists_nat_one_div_lt hr
      refine ⟨n,trivial,?_⟩
      intro y hz
      cases y
      · exact hw hx
      · exact False.elim hz
      · rename_i d z
        exact hw (h d z (lt_trans hz hn))
    · rintro ⟨n,_,hn⟩
      exact mem_of_superset ((isOpen_apexBall (by positivity)).mem_nhds trivial) hn
  | base d =>
    obtain ⟨V,hv,hb⟩ := (nhds_basis_opens d).exists_antitone_subbasis
    suffices h : (𝓝 (base d)).HasBasis (fun _ ↦ True)
        (fun i : ℕ × ℕ ↦ baseNbhd (V i.1) (1 / (i.2 + 1 : ℝ))) from h.isCountablyGenerated
    constructor
    intro U
    constructor
    · intro hu
      obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨A, ha, hd, r, hr, h, h'⟩ := (isOpen_iff.mp ho).2.1 d hx
      obtain ⟨n,hn⟩ := exists_nat_one_div_lt hr
      obtain ⟨m,_,hm⟩ := hb.toHasBasis.mem_iff.mp (ha.mem_nhds hd)
      refine ⟨(m,n),trivial,?_⟩
      intro y hz
      cases y with
      | apex => exact False.elim hz
      | base e => exact hw (h e (hm hz))
      | petal e z => exact hw (h' e (hm hz.1) z (lt_trans hz.2 hn))
    · rintro ⟨⟨m,n⟩,_,hn⟩
      exact mem_of_superset ((isOpen_baseNbhd (hv m).2 (by positivity)).mem_nhds (hv m).1) hn

end TopologyByExample.KnasterDowkerBouquet

/-- Countable subsets of a T₁ P-space are closed, so countable tightness implies discreteness. -/
theorem TopologyByExample.PSpace.discrete_of_countablyTight {X : Type*} [TopologicalSpace X]
    [T1Space X] [PSpace X] [h : TopologyByExample.CountablyTightSpace X] : DiscreteTopology X := by
  apply discreteTopology_iff_forall_isClosed.mpr
  intro S
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨T, hs, hc, ht⟩ := h.out _ _ hx
  exact hs ((PSpace.isClosed_of_countable hc).closure_eq ▸ ht)

namespace TopologyByExample.KnasterDowkerBouquet

variable {D : Type} [TopologicalSpace D]

private theorem by_parts {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [hx : CountableDimensionalSpace X] [hy : CountableDimensionalSpace Y]
    {f : X → Z} {g : Y → Z} (hf : IsEmbedding f) (hg : IsEmbedding g) (p : Z)
    (h : ∀ z, z = p ∨ z ∈ range f ∨ z ∈ range g) : CountableDimensionalSpace Z := by
  obtain ⟨A,ha,za⟩ := hx.out
  obtain ⟨B,hb,zb⟩ := hy.out
  let G : ℕ ⊕ ℕ → Set Z := Sum.elim (fun i ↦ f '' A i) (fun i ↦ g '' B i)
  have hz : ∀ i, ZeroDimensionalSpace (G i) := by
    rintro (i|i)
    · exact (Homeomorph.zeroDimensionalSpace_iff (hf.homeomorphImage (A i))).mp (za i)
    · exact (Homeomorph.zeroDimensionalSpace_iff (hg.homeomorphImage (B i))).mp (zb i)
  obtain ⟨e,he⟩ := exists_surjective_nat (ℕ ⊕ ℕ)
  let C : ℕ → Set Z
    | 0 => {p}
    | n + 1 => G (e n)
  refine ⟨C,eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_,?_⟩
  · rcases h z with rfl | ⟨x,rfl⟩ | ⟨y,rfl⟩
    · exact ⟨0,rfl⟩
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, A i from ha.symm ▸ mem_univ _)
      obtain ⟨n,hn⟩ := he (.inl i)
      exact ⟨n+1,show f x ∈ G (e n) by rw [hn]; exact mem_image_of_mem _ hi⟩
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, B i from hb.symm ▸ mem_univ _)
      obtain ⟨n,hn⟩ := he (.inr i)
      exact ⟨n+1,show g y ∈ G (e n) by rw [hn]; exact mem_image_of_mem _ hi⟩
  · rintro (_|i)
    · exact inferInstanceAs (ZeroDimensionalSpace ({p} : Set Z))
    exact hz _

/-- The plane containing the fan provides a countable-dimensional model. -/
theorem fan_dimension : CountableDimensionalSpace K := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : CountableDimensionalSpace ℝ := PolishSpaces.embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (ℝ × ℝ) := PolishSpaces.prod_countableDimensional
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

/-- Taking all petals in parallel preserves countable dimension. -/
theorem dim [CountableDimensionalSpace D] : CountableDimensionalSpace (KnasterDowkerBouquet D) := by
  have := fan_dimension
  have : CountableDimensionalSpace KInner :=
    PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
  let E := WithTopology D ⊥
  let _ : TopologicalSpace E := ⊥
  have : DiscreteTopology E := ⟨rfl⟩
  have : CountableDimensionalSpace E := PolishSpaces.zeroDimensional_countableDimensional
  have : CountableDimensionalSpace (E × KInner) := PolishSpaces.prod_countableDimensional
  let f : E × KInner → KnasterDowkerBouquet D := fun p ↦ petal p.1.ofTopology p.2
  have he : IsOpenEmbedding f := by
    apply IsOpenEmbedding.of_continuous_injective_isOpenMap
    · exact continuous_prod_of_discrete_left.mpr fun d ↦ continuous_petal d.ofTopology
    · rintro ⟨⟨d⟩,z⟩ ⟨⟨d'⟩,z'⟩ h
      obtain ⟨rfl,rfl⟩ := petal.inj h
      rfl
    intro U hu
    apply isOpen_iff_forall_mem_open.mpr
    rintro _ ⟨⟨d,z⟩,hz,rfl⟩
    let V := (Prod.mk d : KInner → E × KInner) ⁻¹' U
    refine ⟨petal d.ofTopology '' V,?_,(isOpenEmbedding_petal d.ofTopology).isOpenMap _
      (hu.preimage (continuous_const.prodMk continuous_id)),z,hz,rfl⟩
    rintro _ ⟨w,hw,rfl⟩
    exact ⟨(d,w),hw,rfl⟩
  apply by_parts isClosedEmbedding_base.isEmbedding he.isEmbedding apex
  intro x
  cases x with
  | apex => exact Or.inl rfl
  | base d => exact Or.inr (Or.inl (mem_range_self _))
  | petal d z => exact Or.inr (Or.inr ⟨(WithTopology.toTopology ⊥ d,z),rfl⟩)

/-- In particular zero-dimensional bases suffice. -/
theorem dim_zero [ZeroDimensionalSpace D] : CountableDimensionalSpace (KnasterDowkerBouquet D) := by
  have : CountableDimensionalSpace D := PolishSpaces.zeroDimensional_countableDimensional
  exact dim

end TopologyByExample.KnasterDowkerBouquet

namespace TopologyByExample.KnasterDowkerBouquet

variable {D : Type} [TopologicalSpace D]

/-- An ordered net of petal points tending to a foot has countable cofinality.
Hence radiality of the bouquet forces countable tightness of the base. -/
theorem tight_of_radial [hr : RadialSpace (KnasterDowkerBouquet D)] : CountablyTightSpace D := by
  refine ⟨fun A x hx ↦ ?_⟩
  let S := ⋃ y ∈ A, range (petal y)
  have hc : base x ∈ closure S := by
    apply mem_closure_iff.mpr
    intro U hu hU
    obtain ⟨V,hv,hxv,_,_,hb,_⟩ := (isOpen_iff.mp hu).2.1 x hU
    obtain ⟨y,hy,ha⟩ := mem_closure_iff.mp hx V hv hxv
    by_contra hn
    have sub : iota y ⁻¹' U ⊆ {kApex,kBase} := by
      intro z hz
      by_contra he
      simp only [mem_insert_iff,mem_singleton_iff,not_or] at he
      let w : KInner := ⟨z,he⟩
      exact hn ⟨petal y w,by rw [← iota_of_inner]; exact hz,
        mem_iUnion₂.mpr ⟨y,ha,mem_range_self _⟩⟩
    have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
    have hcl : IsClopen (iota y ⁻¹' U) :=
      ⟨(((finite_singleton _).insert _).subset sub).isClosed,hu.preimage (continuous_iota y)⟩
    have ne : (iota y ⁻¹' U).Nonempty := ⟨kBase, by
      rw [mem_preimage, iota_kBase]; exact hb y hy⟩
    have he := (preconnectedSpace_iff_clopen.mp this _ hcl).resolve_left ne.ne_empty
    have hm := sub (show witnessInner.val ∈ iota y ⁻¹' U from he.symm ▸ mem_univ _)
    exact hm.elim witnessInner.property.1 witnessInner.property.2
  obtain ⟨T,_,_,_,hs,ht⟩ := hr.out S _ hc
  choose y hy z hz using fun t : T ↦ mem_iUnion₂.mp (hs t.property)
  have step (n : ℕ) : ∃ b : T, ∀ t ≥ b, dist (z t).val kBase < 1 / (n + 1 : ℝ) := by
    have hm : baseNbhd Set.univ (1 / (n + 1 : ℝ)) ∈ 𝓝 (base x) :=
      (isOpen_baseNbhd isOpen_univ (by positivity)).mem_nhds trivial
    obtain ⟨b,hb⟩ := eventually_atTop.mp (ht hm)
    refine ⟨b,fun t h ↦ ?_⟩
    have hw := hb t h
    rw [← hz t] at hw
    exact hw.2
  choose b hb using step
  refine ⟨range (y ∘ b),range_subset_iff.mpr fun n ↦ hy _,countable_range _,?_⟩
  apply mem_closure_iff.mpr
  intro U hu hU
  obtain ⟨t,ht'⟩ := eventually_atTop.mp
    (ht ((isOpen_strip hu).mem_nhds (x := base x) hU))
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt (dist_kBase_pos (z t))
  have hle : t ≤ b n := le_of_not_ge fun h ↦ hn.not_ge (hb n t h).le
  have hw := ht' (b n) hle
  rw [← hz] at hw
  exact ⟨y (b n),hw,⟨n,rfl⟩⟩

end TopologyByExample.KnasterDowkerBouquet

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CoherentOpenUnion
section _Consolidated_005

/-!
# Unions of coherent open stages

An increasing linearly ordered family of spaces, with open embedding inclusions,
has a topology on its union that restricts to the given topology on every stage.
Each stage remains open. This is the limit-stage construction for the Nyikos space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.CoherentOpenUnion

variable {X ι : Type*} [LinearOrder ι]

/-- Increasing coherent topologies on subsets that cover the eventual carrier. -/
structure Data (X ι : Type*) [LinearOrder ι] where
  /-- The carrier of each stage. -/
  stage : ι → Set X
  /-- Earlier carriers are included in later carriers. -/
  monotone : Monotone stage
  /-- Every eventual point appears at some stage. -/
  cover : ⋃ i, stage i = univ
  /-- The topology specified before forming the union. -/
  topology : ∀ i, TopologicalSpace (stage i)
  /-- The given topologies agree on earlier stages, which remain open. -/
  openEmbedding : ∀ i j (h : i ≤ j),
    @IsOpenEmbedding (stage i) (stage j) (topology i) (topology j)
      (fun x ↦ ⟨x.val, monotone h x.property⟩)

namespace Data

variable (D : Data X ι)

/-- A stage carrying its specified topology. -/
def Stage (i : ι) := D.stage i

instance (i : ι) : TopologicalSpace (D.Stage i) := D.topology i

/-- The coherent inclusion from an earlier stage to a later one. -/
def transition {i j : ι} (h : i ≤ j) : D.Stage i → D.Stage j :=
  fun x ↦ ⟨x.val, D.monotone h x.property⟩

/-- Every stage inclusion is an open embedding by coherence. -/
theorem isOpenEmbedding_transition {i j : ι} (h : i ≤ j) :
    IsOpenEmbedding (D.transition h) := D.openEmbedding i j h

/-- The union carrier, with its topology supplied by all the stages. -/
def Space (_D : Data X ι) := X

/-- The inclusion of a stage into the union carrier. -/
def inclusion (i : ι) : D.Stage i → D.Space := Subtype.val

instance : TopologicalSpace D.Space :=
  ⨆ i, TopologicalSpace.coinduced (D.inclusion i) inferInstance

/-- A set in the union is open precisely when all its traces are open. -/
theorem isOpen_iff (U : Set D.Space) :
    IsOpen U ↔ ∀ i, IsOpen (D.inclusion i ⁻¹' U) := by
  rw [isOpen_iSup_iff]
  rfl

/-- The stage inclusions are continuous. -/
theorem continuous_inclusion (i : ι) : Continuous (D.inclusion i) := by
  constructor
  intro U hU
  exact (D.isOpen_iff U).1 hU i

/-- The trace of an earlier-stage image on a later stage. -/
theorem preimage_inclusion_image_of_le {i j : ι} (h : i ≤ j) (U : Set (D.Stage i)) :
    D.inclusion j ⁻¹' (D.inclusion i '' U) = D.transition h '' U := by
  ext x
  constructor
  · rintro ⟨y, hy, he⟩
    exact ⟨y, hy, Subtype.ext he⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨y, hy, rfl⟩

/-- The trace of a later-stage image on an earlier stage. -/
theorem preimage_inclusion_image_of_ge {i j : ι} (h : j ≤ i) (U : Set (D.Stage i)) :
    D.inclusion j ⁻¹' (D.inclusion i '' U) = D.transition h ⁻¹' U := by
  ext x
  constructor
  · rintro ⟨y, hy, he⟩
    have : y = D.transition h x := Subtype.ext he
    change D.transition h x ∈ U
    exact this ▸ hy
  · intro hx
    exact ⟨D.transition h x, hx, rfl⟩

/-- The stage inclusions send open sets to open sets of the union. -/
theorem isOpenMap_inclusion (i : ι) : IsOpenMap (D.inclusion i) := by
  intro U hU
  rw [D.isOpen_iff]
  intro j
  rcases le_total i j with h | h
  · rw [D.preimage_inclusion_image_of_le h]
    exact (D.isOpenEmbedding_transition h).isOpenMap U hU
  · rw [D.preimage_inclusion_image_of_ge h]
    exact hU.preimage (D.isOpenEmbedding_transition h).continuous

/-- Every stage is an open subspace with exactly its specified topology. -/
theorem isOpenEmbedding_inclusion (i : ι) : IsOpenEmbedding (D.inclusion i) :=
  .of_continuous_injective_isOpenMap (D.continuous_inclusion i) Subtype.val_injective
    (D.isOpenMap_inclusion i)

/-- Every point of the union belongs to a stage. -/
theorem exists_stage (x : D.Space) : ∃ i, ∃ y : D.Stage i, D.inclusion i y = x := by
  obtain ⟨i, hi⟩ := mem_iUnion.1 (D.cover.symm ▸ mem_univ x)
  exact ⟨i, ⟨x, hi⟩, rfl⟩

/-- Two points always belong to a common stage. -/
theorem exists_common_stage (x y : D.Space) :
    ∃ i, ∃ a b : D.Stage i, D.inclusion i a = x ∧ D.inclusion i b = y := by
  obtain ⟨i, a, rfl⟩ := D.exists_stage x
  obtain ⟨j, b, rfl⟩ := D.exists_stage y
  exact ⟨max i j, D.transition (le_max_left i j) a,
    D.transition (le_max_right i j) b, rfl, rfl⟩

/-- First countability passes from all open stages to their union. -/
instance [∀ i, FirstCountableTopology (D.Stage i)] : FirstCountableTopology D.Space := by
  constructor
  intro x
  obtain ⟨i, y, rfl⟩ := D.exists_stage x
  rw [← (D.isOpenEmbedding_inclusion i).map_nhds_eq]
  infer_instance

/-- Compact neighbourhoods pass from all open stages to their union. -/
instance [∀ i, WeaklyLocallyCompactSpace (D.Stage i)] : WeaklyLocallyCompactSpace D.Space := by
  constructor
  intro x
  obtain ⟨i, y, rfl⟩ := D.exists_stage x
  obtain ⟨K, hKc, hKy⟩ := exists_compact_mem_nhds y
  exact ⟨D.inclusion i '' K, hKc.image (D.continuous_inclusion i),
    (D.isOpenEmbedding_inclusion i).image_mem_nhds.2 hKy⟩

/-- Hausdorffness passes to a linearly ordered union of open stages. -/
instance [∀ i, T2Space (D.Stage i)] : T2Space D.Space := by
  rw [t2Space_iff_disjoint_nhds]
  intro x y hxy
  obtain ⟨i, a, b, rfl, rfl⟩ := D.exists_common_stage x y
  have hab : a ≠ b := fun h ↦ hxy (congrArg (D.inclusion i) h)
  rw [← (D.isOpenEmbedding_inclusion i).map_nhds_eq,
    ← (D.isOpenEmbedding_inclusion i).map_nhds_eq]
  exact (disjoint_map (D.isOpenEmbedding_inclusion i).injective).2 (disjoint_nhds_nhds.2 hab)

/-- Local compactness passes to coherent open unions of locally compact Hausdorff stages. -/
instance [∀ i, T2Space (D.Stage i)] [∀ i, WeaklyLocallyCompactSpace (D.Stage i)] :
    LocallyCompactSpace D.Space := inferInstance

/-- Compact clopen local bases pass from the stages to their union. -/
instance [∀ i, T2Space (D.Stage i)] [∀ i, WeaklyLocallyCompactSpace (D.Stage i)]
    [∀ i, ZeroDimensionalSpace (D.Stage i)] : ZeroDimensionalSpace D.Space := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨i, y, rfl⟩ := D.exists_stage x
    obtain ⟨K, hK, hKU⟩ :=
      ((nhds_basis_compact_isClopen y).map (D.inclusion i)).mem_iff.1
        (((D.isOpenEmbedding_inclusion i).map_nhds_eq y).symm ▸ hU)
    exact ⟨D.inclusion i '' K, ⟨⟨(hK.1.image (D.continuous_inclusion i)).isClosed,
      D.isOpenMap_inclusion i _ hK.2.1.isOpen⟩, mem_image_of_mem _ hK.2.2⟩, hKU⟩
  · rintro ⟨K, ⟨hKo, hxK⟩, hKU⟩
    exact mem_of_superset (hKo.isOpen.mem_nhds hxK) hKU

end Data

end TopologyByExample.CoherentOpenUnion

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.BrownMonotoneCoherentUnion
section _Consolidated_006

/-!
# Countable cofinal unions of coherent open cells

Brown's theorem applies to the assembled topology of a coherent family of open
stages whenever a countable cofinal sequence of those stages consists of open
cells. This includes the countable limit stages in a transfinite construction
by planar attachments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BrownMonotone

variable {X : Type*} {ι : Type*} {E : Type*} [LinearOrder ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- A coherent union with a countable cofinal sequence of open cells is itself an open cell. -/
theorem nonempty_homeomorph_coherent_union_of_cofinal
    (D : CoherentOpenUnion.Data X ι) (c : ℕ → ι) (hc : Monotone c)
    (hcofinal : ∀ i, ∃ n, i ≤ c n) (e : ∀ n, D.Stage (c n) ≃ₜ E) :
    Nonempty (D.Space ≃ₜ E) := by
  let U : ℕ → Set D.Space := fun n ↦ range (D.inclusion (c n))
  have hU : ∀ n, IsOpen (U n) := fun n ↦ (D.isOpenEmbedding_inclusion (c n)).isOpen_range
  have hmono : Monotone U := by
    intro n m hnm x hx
    obtain ⟨y, rfl⟩ := hx
    exact ⟨D.transition (hc hnm) y, rfl⟩
  have hcover : ⋃ n, U n = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨i, y, rfl⟩ := D.exists_stage x
    obtain ⟨n, hn⟩ := hcofinal i
    exact mem_iUnion.2 ⟨n, D.transition hn y, rfl⟩
  let charts : ∀ n, U n ≃ₜ E := fun n ↦
    (D.isOpenEmbedding_inclusion (c n)).isEmbedding.toHomeomorph.symm.trans (e n)
  exact nonempty_homeomorph_of_open_exhaustion hU hmono hcover charts

/-- A coherent increasing sequence of open cells has union homeomorphic to the same cell. -/
theorem nonempty_homeomorph_coherent_union (D : CoherentOpenUnion.Data X ℕ)
    (e : ∀ n, D.Stage n ≃ₜ E) : Nonempty (D.Space ≃ₜ E) :=
  nonempty_homeomorph_coherent_union_of_cofinal D id monotone_id (fun n ↦ ⟨n, le_rfl⟩) e

end TopologyByExample.BrownMonotone

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CpDefinitions
section _Consolidated_007

/-!
# `C_p`-spaces as subtypes and `l`-equivalence

The pointwise function space `C_p(X, Y)` is `TopologyByExample.PointwiseFunctionSpace X Y`. It is
often convenient to work instead with the subtype `{f : X → Y // Continuous f}` of the product
`X → Y`, with the subspace topology. `PointwiseFunctionSpace.homeomorphSubtype` identifies the two.

`TopologyByExample.LEquivalent X Y` says that `C_p(X)` and `C_p(Y)` (real-valued functions, in
the subtype presentation) are linearly homeomorphic.

The definition of `l`-equivalence was written by Antigravity (Google's AI model); it was
factored out, and the homeomorphism added, by Claude (Anthropic's AI model) under the direction
of David R. MacIver, who reviews this file and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace

namespace TopologyByExample

universe u v

namespace PointwiseFunctionSpace

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- `C_p(X, Y)` is homeomorphic to the subspace of continuous functions in the product
`X → Y`. -/
def homeomorphSubtype : PointwiseFunctionSpace X Y ≃ₜ {f : X → Y // Continuous f} where
  toFun f := ⟨f.toFun, f.toContinuousMap.continuous⟩
  invFun f := ⟨⟨f.val, f.property⟩⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (isEmbedding_toFun.continuous).subtype_mk _
  continuous_invFun := by
    rw [isEmbedding_toFun.isInducing.continuous_iff]
    exact continuous_subtypeVal

/-- The function underlying the image of `f` is `f` itself. -/
@[simp]
theorem homeomorphSubtype_apply_coe (f : PointwiseFunctionSpace X Y) :
    (homeomorphSubtype f : X → Y) = f.toFun :=
  rfl

end PointwiseFunctionSpace

/-- Two spaces `X` and `Y` are *`l`-equivalent* if there is a linear homeomorphism between
`C_p(X)` and `C_p(Y)`, presented as spaces of continuous real-valued functions with the topology
of pointwise convergence. -/
def LEquivalent (X : Type u) [TopologicalSpace X] (Y : Type v) [TopologicalSpace Y] : Prop :=
  ∃ h : {f : X → ℝ // Continuous f} ≃ₜ {f : Y → ℝ // Continuous f},
    (∀ f g : {f : X → ℝ // Continuous f}, ∀ x : Y,
      (h ⟨fun t => f.val t + g.val t, f.property.add g.property⟩).val x =
      (h f).val x + (h g).val x) ∧
    (∀ (c : ℝ) (f : {f : X → ℝ // Continuous f}) (x : Y),
      (h ⟨fun t => c * f.val t,
        (continuous_const : Continuous fun _ : X => c).mul f.property⟩).val x =
      c * (h f).val x)

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.Developments
section _Consolidated_008

/-!
# Developments and discrete closed refinements

A development is a sequence of open covers whose point stars refine every
neighbourhood. A well ordering of any open cover assigns each point to its
first member. The closed points whose development stars lie in that member
form a discrete closed family at each stage; all stages together cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- A sequence of open covers whose point stars refine every neighbourhood. -/
structure Development (X : Type*) [TopologicalSpace X] where
  /-- The open cover at each stage. -/
  cover : ℕ → Set (Set X)
  /-- Every cover member is open. -/
  isOpen : ∀ n U, U ∈ cover n → IsOpen U
  /-- Every stage covers the whole space. -/
  sUnion_eq : ∀ n, ⋃₀ cover n = univ
  /-- At some stage, every cover member containing a point lies in its chosen neighbourhood. -/
  refines : ∀ x U, IsOpen U → x ∈ U → ∃ n, ∀ V ∈ cover n, x ∈ V → V ⊆ U

namespace Development

variable {X : Type*} [TopologicalSpace X] (D : Development X)

/-- A stage of the development covers each point. -/
theorem exists_mem (n : ℕ) (x : X) : ∃ V ∈ D.cover n, x ∈ V :=
  mem_sUnion.1 (D.sUnion_eq n ▸ mem_univ x)

section OrderedCover

variable {ι : Type*} [LinearOrder ι] (U : ι → Set X)

/-- The points first lying in a cover member and having their entire development star inside it. -/
def closedCell (n : ℕ) (i : ι) : Set X :=
  (⋃ j ∈ Iio i, U j)ᶜ ∩ (⋃₀ {V ∈ D.cover n | ¬V ⊆ U i})ᶜ

/-- Membership records both the first-cover and the star conditions. -/
theorem mem_closedCell_iff {n : ℕ} {i : ι} {x : X} :
    x ∈ D.closedCell U n i ↔
      (∀ j < i, x ∉ U j) ∧ ∀ V ∈ D.cover n, x ∈ V → V ⊆ U i := by
  simp only [closedCell, mem_inter_iff, mem_compl_iff, mem_iUnion, mem_Iio, mem_sUnion,
    mem_sep_iff, not_exists, not_and]
  constructor
  · rintro ⟨hfirst, hstar⟩
    exact ⟨hfirst, fun V hV hxV ↦ by_contra fun hsub ↦ hstar V ⟨hV, hsub⟩ hxV⟩
  · rintro ⟨hfirst, hstar⟩
    exact ⟨hfirst, fun V hV hxV ↦ hV.2 (hstar V hV.1 hxV)⟩

/-- Each cell is closed. -/
theorem isClosed_closedCell (hUo : ∀ i, IsOpen (U i)) (n : ℕ) (i : ι) :
    IsClosed (D.closedCell U n i) :=
  (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hUo j).isClosed_compl.inter
    (isOpen_sUnion (s := {V ∈ D.cover n | ¬V ⊆ U i})
      fun V hV ↦ D.isOpen n V hV.1).isClosed_compl

/-- Each closed cell lies in its assigned cover member. -/
theorem closedCell_subset (n : ℕ) (i : ι) : D.closedCell U n i ⊆ U i := by
  intro x hx
  obtain ⟨V, hV, hxV⟩ := D.exists_mem n x
  exact (D.mem_closedCell_iff U).1 hx |>.2 V hV hxV hxV

/-- Each development stage produces a discrete family of closed cells. -/
theorem isDiscreteFamily_closedCell (n : ℕ) : IsDiscreteFamily (D.closedCell U n) := by
  intro x
  obtain ⟨V, hV, hxV⟩ := D.exists_mem n x
  refine ⟨V, D.isOpen n V hV, hxV, ?_⟩
  rintro i j ⟨y, hyV, hyi⟩ ⟨z, hzV, hzj⟩
  have hi := (D.mem_closedCell_iff U).1 hyi
  have hj := (D.mem_closedCell_iff U).1 hzj
  rcases lt_trichotomy i j with hij | hij | hji
  · exact False.elim (hj.1 i hij (hi.2 V hV hyV hzV))
  · exact hij
  · exact False.elim (hi.1 j hji (hj.2 V hV hzV hyV))

variable [WellFoundedLT ι]

/-- All closed stages together cover the space. -/
theorem iUnion_closedCell (hUo : ∀ i, IsOpen (U i)) (hcover : ∀ x, ∃ i, x ∈ U i) :
    (⋃ n, ⋃ i, D.closedCell U n i) = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨i, hxi, hfirst⟩ := wellFounded_lt.has_min {i | x ∈ U i} (hcover x)
  obtain ⟨n, hn⟩ := D.refines x (U i) (hUo i) hxi
  refine mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨i, (D.mem_closedCell_iff U).2 ?_⟩⟩
  exact ⟨fun j hji hxj ↦ hfirst j hxj hji, hn⟩

end OrderedCover

include D

/-- Every open cover has a countable union of discrete closed families refining it. -/
theorem exists_discrete_closed_refinement {ι : Type*} (U : ι → Set X)
    (hUo : ∀ i, IsOpen (U i)) (hcover : ∀ x, ∃ i, x ∈ U i) :
    ∃ F : ℕ → ι → Set X, (∀ n i, IsClosed (F n i)) ∧
      (∀ n, IsDiscreteFamily (F n)) ∧ (∀ n i, F n i ⊆ U i) ∧
      (⋃ n, ⋃ i, F n i) = univ := by
  obtain ⟨horder, hwf⟩ := exists_wellFoundedLT ι
  let := horder
  let := hwf
  exact ⟨D.closedCell U, D.isClosed_closedCell U hUo,
    D.isDiscreteFamily_closedCell U, D.closedCell_subset U, D.iUnion_closedCell U hUo hcover⟩

/-- In a collectionwise-normal space, development refinements can be chosen open and discrete. -/
theorem exists_discrete_open_refinement [CollectionwiseNormalSpace X]
    {ι : Type*} (U : ι → Set X) (hUo : ∀ i, IsOpen (U i)) (hcover : ∀ x, ∃ i, x ∈ U i) :
    ∃ V : ℕ → ι → Set X, (∀ n i, IsOpen (V n i)) ∧
      (∀ n, IsDiscreteFamily (V n)) ∧ (∀ n i, V n i ⊆ U i) ∧
      (⋃ n, ⋃ i, V n i) = univ := by
  obtain ⟨F, hFc, hFd, hFU, hFcover⟩ := D.exists_discrete_closed_refinement U hUo hcover
  choose V hVo hFV hVU hVd using fun n ↦
    CollectionwiseNormalSpace.discrete_open_expansion (F n) U (hFc n) (hFd n) hUo (hFU n)
  refine ⟨V, hVo, hVd, hVU, ?_⟩
  apply eq_univ_of_forall
  intro x
  obtain ⟨n, i, hx⟩ := mem_iUnion₂.1 (hFcover ▸ mem_univ x)
  exact mem_iUnion₂.2 ⟨n, i, hFV n i hx⟩

end Development
end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.ExcludedPointTopologies
section _Consolidated_009

/-!
# Excluded point topologies

The *excluded point topology* on a set `X ∪ {p}` has as open sets the whole space and every set
not containing the excluded point `p`. It is the open extension of the discrete space `X`
(`TopologyByExample.OpenExtension X` with `[DiscreteTopology X]`), and this file proves what the
family of these spaces needs, for every discrete `X` or under conditions on its size.

Whatever `X` is, the space is compact and ultraconnected (instances of `OpenExtension`), and
Alexandrov (since a discrete space is). If `X` is nonempty it is almost discrete, and if `X` has at
least two points it is semiregular. (When `X` has one point the space is the Sierpiński space,
which is not semiregular: the closure of the isolated point is everything.)

## Main statements

* `TopologyByExample.OpenExtension.isOpen_iff_of_discrete`,
  `TopologyByExample.OpenExtension.isClosed_iff_of_discrete`: the open sets are the whole space
  and the sets missing the new point; the closed sets are the empty set and the sets containing it.
* `TopologyByExample.OpenExtension.closure_eq_insert_point`: the closure of a nonempty set is the
  set with the new point added.
* `TopologyByExample.OpenExtension.tendsto_nhds_some_iff`: a map converges along a filter to a
  point of `X` exactly when it eventually takes that value; so a sequence converges to a point
  exactly when the point is the new one or the sequence is eventually equal to it
  (`TopologyByExample.OpenExtension.tendsto_atTop_nhds_iff`).
* `TopologyByExample.OpenExtension.almostDiscreteSpace`,
  `TopologyByExample.OpenExtension.semiregularSpace`: the space is almost discrete if `X` is
  nonempty, and semiregular if `X` has two points.

## References

Steen and Seebach, *Counterexamples in Topology*, Examples 13–15.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- An uncountable type has two distinct elements. -/
theorem nontrivial_of_uncountable (X : Type*) [Uncountable X] : Nontrivial X :=
  not_subsingleton_iff_nontrivial.1 fun _ ↦ not_countable (α := X) inferInstance

namespace OpenExtension

variable {X : Type*} [TopologicalSpace X] [DiscreteTopology X]

/-- In the excluded point topology, a set is open if and only if it misses the new point or is the
whole space. -/
theorem isOpen_iff_of_discrete {s : Set (OpenExtension X)} :
    IsOpen s ↔ point ∉ s ∨ s = univ := by
  rw [isOpen_iff, ← imp_iff_not_or]
  exact and_iff_right (isOpen_discrete _)

/-- In the excluded point topology, a set is closed if and only if it is empty or contains the new
point. -/
theorem isClosed_iff_of_discrete {s : Set (OpenExtension X)} :
    IsClosed s ↔ s = ∅ ∨ point ∈ s := by
  rw [isClosed_iff, ← not_nonempty_iff_eq_empty, ← imp_iff_not_or]
  exact and_iff_right (isClosed_discrete _)

/-- In the excluded point topology, the closure of a nonempty set is the set with the new point
added. -/
theorem closure_eq_insert_point {s : Set (OpenExtension X)} (hs : s.Nonempty) :
    closure s = insert point s :=
  (closure_minimal (subset_insert _ _)
    (isClosed_iff_of_discrete.2 (Or.inr (mem_insert _ _)))).antisymm
    (insert_subset (point_mem_closure hs) subset_closure)

/-- In the excluded point topology, every point other than the new one is isolated. -/
theorem isOpen_singleton_some (x : X) : IsOpen ({(x : OpenExtension X)} : Set _) := by
  simpa using isOpen_image_some (X := X) (isOpen_discrete {x})

/-- In the excluded point topology, a map converges along a filter to a point other than the new
one exactly when it eventually takes that value. -/
theorem tendsto_nhds_some_iff {α : Type*} {f : Filter α} {u : α → OpenExtension X} {x : X} :
    Tendsto u f (𝓝 (x : OpenExtension X)) ↔ ∀ᶠ a in f, u a = x := by
  rw [nhds_some, nhds_discrete, map_pure, tendsto_pure]

/-- In the excluded point topology, a sequence converges to a point if and only if the point is the
new one or the sequence is eventually equal to it. -/
theorem tendsto_atTop_nhds_iff (u : ℕ → OpenExtension X) (z : OpenExtension X) :
    Tendsto u atTop (𝓝 z) ↔ z = point ∨ ∀ᶠ n in atTop, u n = z := by
  cases z with
  | point => exact iff_of_true (tendsto_nhds_point _ _) (Or.inl rfl)
  | coe x => rw [tendsto_nhds_some_iff, or_iff_right (some_ne_point x)]

/-- In the excluded point topology on a nonempty set, the new point is the only point that is not
isolated. -/
instance almostDiscreteSpace [Nonempty X] : AlmostDiscreteSpace (OpenExtension X) := by
  refine ⟨⟨point, fun h ↦ ?_, fun z hz ↦ ?_⟩⟩
  · rcases isOpen_iff_of_discrete.1 h with h | h
    · exact h rfl
    · exact some_ne_point (Classical.arbitrary X)
        (mem_singleton_iff.1 (h ▸ mem_univ (some (Classical.arbitrary X))))
  · cases z with
    | point => exact absurd rfl hz
    | coe x => exact isOpen_singleton_some x

/-- In the excluded point topology on a set with two points, every point other than the new one is
regular open: the interior of its closure, which is the point with the new point added, is the
point itself. -/
theorem interior_closure_singleton_some [Nontrivial X] (x : X) :
    interior (closure ({(x : OpenExtension X)} : Set _)) = {(x : OpenExtension X)} := by
  rw [closure_eq_insert_point (singleton_nonempty _)]
  refine Subset.antisymm (fun z hz ↦ ?_)
    (interior_maximal (subset_insert _ _) (isOpen_singleton_some x))
  obtain ⟨t, hts, ht, hzt⟩ := mem_interior.1 hz
  obtain ⟨y, hy⟩ := exists_ne x
  have hp : point ∉ t := fun hp ↦ by
    have := hts (eq_univ_of_isOpen_of_point_mem ht hp ▸ mem_univ (y : OpenExtension X))
    simp [hy] at this
  rcases hts hzt with rfl | h
  · exact absurd hzt hp
  · exact h

/-- The excluded point topology on a set with two points is semiregular: the whole space and the
points other than the new one are regular open, and they form a base. -/
instance semiregularSpace [Nontrivial X] : SemiregularSpace (OpenExtension X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior)
    fun z u hzu hu ↦ ?_⟩
  cases z with
  | point =>
    exact ⟨univ, by simp, mem_univ _, (eq_univ_of_isOpen_of_point_mem hu hzu).symm ▸ subset_rfl⟩
  | coe x =>
    exact ⟨_, interior_closure_singleton_some x, rfl, singleton_subset_iff.2 hzu⟩

end OpenExtension

/-- An infinite set of ordinary points gives an infinite excluded point space. -/
theorem openExtension_not_finite {X : Type*} [Infinite X] :
    ¬ Finite (OpenExtension X) := by
  intro h
  have : Finite X :=
    Finite.of_injective (β := OpenExtension X) _ (Option.some_injective X)
  exact not_finite X

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.GammaImplications
section _Consolidated_010

/-!
# Gamma-cover implications and small-cardinal selections

Increasing finite unions of a countable cover without finite subcovers form
a gamma cover. Consequently single selection from gamma covers gives the
corresponding finite-union selection from open covers on Lindelöf spaces.
Below the bounding number one can select a gamma family from gamma covers;
below the dominating number one can select an open cover from gamma covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X]

/-- The finite initial unions of an enumerated cover form a gamma cover. -/
theorem gammaCovers_initial_unions {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰)
    (hn : NoFiniteSubcover 𝒰) {U : ℕ → Set X} (hU : ∀ n, U n ∈ 𝒰)
    (hc : ∀ x, ∃ n, x ∈ U n) :
    range (fun k ↦ ⋃₀ (↑(initialSelection U k) : Set (Set X))) ∈ gammaCovers X := by
  have hF (k : ℕ) := initialSelection_subset hU k
  have hg := isGammaCover_range_of_eventually
    (fun k ↦ ⋃₀ (↑(initialSelection U k) : Set (Set X)))
    (fun k ↦ hn _ (hF k)) (by
      intro x
      obtain ⟨j, hx⟩ := hc x
      filter_upwards [eventually_ge_atTop j] with k hk
      exact mem_sUnion_initialSelection hk hx)
  refine ⟨⟨hg.toIsCover, ?_⟩, hg⟩
  rintro _ ⟨k, rfl⟩
  exact isOpen_sUnion_selection h𝒰 (hF k)

/-- Single gamma-cover selection yields finite-union selection from open covers. -/
theorem uFinite_open_of_sOne_gamma [LindelofSpace X] {ℬ : Set (Set (Set X))}
    (h : SOne (gammaCovers X) ℬ) : UFinite (openCovers X) ℬ := by
  intro 𝒰 h𝒰 hn
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  let V (n k : ℕ) := ⋃₀ (↑(initialSelection (U n) k) : Set (Set X))
  have hV (n : ℕ) : range (V n) ∈ gammaCovers X :=
    gammaCovers_initial_unions (h𝒰 n) (hn n) (hU n) (hc n)
  obtain ⟨W, hW, hout⟩ := h (fun n ↦ range (V n)) hV
  choose k hk using hW
  refine ⟨fun n ↦ initialSelection (U n) (k n),
    fun n ↦ initialSelection_subset (hU n) _, ?_⟩
  have he : (fun n ↦ V n (k n)) = W := funext hk
  change range (fun n ↦ V n (k n)) ∈ ℬ
  rwa [he]

/-- On Lindelöf spaces, single gamma-to-gamma selection implies Hurewicz selection. -/
theorem hurewicz_of_sOne_gamma_gamma [LindelofSpace X]
    (h : SOne (gammaCovers X) (gammaCovers X)) : Hurewicz X :=
  uFinite_open_of_sOne_gamma h

/-- On Lindelöf spaces, single gamma-to-open selection implies Menger selection. -/
theorem menger_of_sOne_gamma_open [LindelofSpace X]
    (h : SOne (gammaCovers X) (openCovers X)) : Menger X :=
  menger_of_uFinite_open_open (uFinite_open_of_sOne_gamma h)

omit [TopologicalSpace X] in
/-- Each gamma cover admits a distinct countable sequence of its members. -/
theorem IsGammaCover.exists_injective_sequence {𝒰 : Set (Set X)} (h𝒰 : IsGammaCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ Function.Injective U := by
  let e := h𝒰.infinite.natEmbedding 𝒰
  exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property,
    Subtype.val_injective.comp e.injective⟩

/-- Below b, single selections from gamma covers can still form a gamma cover. -/
theorem sOne_gamma_gamma_of_cardinal_lt_boundingNumber (hX : #X < boundingNumber) :
    SOne (gammaCovers X) (gammaCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  have he (x : X) (n : ℕ) : ∃ k, ∀ m ≥ k, x ∈ U n m :=
    eventually_atTop.mp ((h𝒰 n).2.eventually_mem_of_injective (hU n) (hi n) x)
  choose f hf using he
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (mk_range_le.trans_lt hX :
    #(range f) < boundingNumber)
  have hc (x : X) : ∀ᶠ n in atTop, x ∈ U n (g n) := by
    filter_upwards [hg (f x) (mem_range_self x)] with n hn
    exact hf x n (g n) hn
  have hproper (n : ℕ) : U n (g n) ≠ Set.univ := fun h ↦
    (h𝒰 n).1.not_univ (h ▸ hU n (g n))
  have hγ := isGammaCover_range_of_eventually (fun n ↦ U n (g n)) hproper hc
  refine ⟨fun n ↦ U n (g n), fun n ↦ hU n (g n), ⟨⟨hγ.toIsCover, ?_⟩, hγ⟩⟩
  rintro _ ⟨n, rfl⟩
  exact (h𝒰 n).1.isOpen _ (hU n (g n))

/-- Below d, single selections from gamma covers can cover the space. -/
theorem sOne_gamma_open_of_cardinal_lt_dominatingNumber (hX : #X < dominatingNumber) :
    SOne (gammaCovers X) (openCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  have he (x : X) (n : ℕ) : ∃ k, ∀ m ≥ k, x ∈ U n m :=
    eventually_atTop.mp ((h𝒰 n).2.eventually_mem_of_injective (hU n) (hi n) x)
  choose f hf using he
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hX :
    #(range f) < dominatingNumber)
  refine ⟨fun n ↦ U n (g n), fun n ↦ hU n (g n), ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩⟩
  · intro x
    have hex : ∃ n, f x n ≤ g n := by
      by_contra! h
      exact hg (f x) (mem_range_self x) (Eventually.of_forall fun n ↦ (h n).le)
    obtain ⟨n, hn⟩ := hex
    exact ⟨_, mem_range_self n, hf x n (g n) hn⟩
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).1.not_univ (hn ▸ hU n (g n))
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hU n (g n))

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.GdeltaSplitting
section _Consolidated_011

/-!
# Closed G-delta splitting under a lower character bound

An intersection of fewer than kappa closed G-delta sets cannot be a singleton
when kappa is uncountable and every local character is at least kappa. Two
points in such an intersection can be separated by disjoint closed G-delta
sets, using a continuous real-valued separator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A singleton intersection of G-delta sets has a character bound from the indexing cardinal. -/
theorem localCharacter_le_of_iInter_gdelta_eq_singleton {ι : Type u} {x : X}
    (F : ι → Set X) (hF : ∀ i, IsGδ (F i)) (heq : ⋂ i, F i = {x}) :
    localCharacter x ≤ max ℵ₀ #ι := by
  classical
  choose U hU hFU using fun i => isGδ_iff_eq_iInter_nat.mp (hF i)
  have hcard : #(ι × ℕ) ≤ max ℵ₀ #ι := by
    calc
      #(ι × ℕ) = #ι * ℵ₀ := by simp
      _ ≤ max ℵ₀ #ι * max ℵ₀ #ι := mul_le_mul' (le_max_right _ _) (le_max_left _ _)
      _ = max ℵ₀ #ι := mul_eq_self (le_max_left _ _)
  apply localCharacter_le_of_iInter_eq_singleton (le_max_left _ _) hcard
    (fun p : ι × ℕ => U p.1 p.2) (fun p => hU p.1 p.2)
  ext y
  rw [← heq]
  simp only [mem_iInter, hFU, Prod.forall]

/-- Fewer than kappa G-delta conditions cannot isolate a point of character at least kappa. -/
theorem nontrivial_iInter_gdelta {κ : Cardinal.{u}} (hκ : ℵ₀ < κ)
    (hχ : ∀ x : X, κ ≤ localCharacter x) {ι : Type u} (hι : #ι < κ)
    (F : ι → Set X) (hF : ∀ i, IsGδ (F i)) (hne : (⋂ i, F i).Nonempty) :
    (⋂ i, F i).Nontrivial := by
  classical
  by_contra hn
  have hs : (⋂ i, F i).Subsingleton := not_nontrivial_iff.mp hn
  obtain ⟨x, hx⟩ := hne
  have heq : ⋂ i, F i = {x} := hs.eq_singleton_of_mem hx
  have hsmall := (localCharacter_le_of_iInter_gdelta_eq_singleton F hF heq).trans_lt
    (max_lt hκ hι)
  exact hsmall.not_ge (hχ x)

namespace GdeltaSplitting

/-- A pair of disjoint closed G-delta sets. -/
structure Cuts (X : Type u) [TopologicalSpace X] where
  /-- The set on each of the two sides. -/
  carrier : Bool → Set X
  /-- Both sets are closed. -/
  isClosed : ∀ b, IsClosed (carrier b)
  /-- Both sets are countable intersections of opens. -/
  isGdelta : ∀ b, IsGδ (carrier b)
  /-- The two sides are disjoint. -/
  disjoint : Disjoint (carrier false) (carrier true)

/-- A harmless pair of empty sets, used only off the valid recursive histories. -/
def Cuts.empty : Cuts X :=
  ⟨fun _ => ∅, fun _ => isClosed_empty, fun _ => isOpen_empty.isGδ, disjoint_self.mpr rfl⟩

/-- Any two distinct points lie on opposite sides of a closed G-delta pair. -/
theorem exists_cuts {x y : X} (hxy : x ≠ y) :
    ∃ C : Cuts X, x ∈ C.carrier false ∧ y ∈ C.carrier true := by
  obtain ⟨f, hfx, hfy, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := x)) (isClosed_singleton (x := y))
    (disjoint_singleton.mpr hxy)
  have hzero : f x = 0 := hfx (mem_singleton x)
  have hone : f y = 1 := hfy (mem_singleton y)
  let C : Cuts X :=
    { carrier := fun b => f ⁻¹' {if b then (1 : ℝ) else 0}
      isClosed := fun _ => isClosed_singleton.preimage f.continuous
      isGdelta := fun _ => isClosed_singleton.isGδ.preimage f.continuous
      disjoint := by
        apply Set.disjoint_left.mpr
        intro z hz0 hz1
        have h0 : f z = 0 := hz0
        have h1 : f z = 1 := hz1
        exact zero_ne_one (h0.symm.trans h1) }
  exact ⟨C, hzero, hone⟩

/-- A nontrivial set meets both members of a suitable closed G-delta pair. -/
theorem exists_cuts_meeting {S : Set X} (hS : S.Nontrivial) :
    ∃ C : Cuts X, ∀ b, (S ∩ C.carrier b).Nonempty := by
  obtain ⟨x, hx, y, hy, hxy⟩ := hS
  obtain ⟨C, hxC, hyC⟩ := exists_cuts hxy
  refine ⟨C, fun b => ?_⟩
  cases b
  · exact ⟨x, hx, hxC⟩
  · exact ⟨y, hy, hyC⟩

end GdeltaSplitting

end TopologyByExample.CardinalFunctions

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.InfiniteRemoval
section _Consolidated_012

/-!
# Infinite removal from a prescribed set

We use disjoint open sides covering the complement of a deletion.
Thinning stabilizes the possibility of prescribing finite unions of
basic opens on the two sides. Keeping one nonempty open on each side
allows us to compare just two deletions at a time.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample
namespace InfiniteRemoval

variable {X : Type*}

/-- Thin an infinite set for countably many upward closed tests. Each test that succeeds
on the result still succeeds on every infinite subset with a fixed finite set restored. -/
theorem exists_infinite_stable_subset {ι : Type*} [Countable ι] [Nonempty ι]
    (p : ι → Set X → Prop) (hp : ∀ i, Monotone (p i)) {A : Set X} (hA : A.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ B.Infinite ∧ ∀ i, p i B →
      ∃ F ⊆ B, F.Finite ∧ ∀ E ⊆ B, E.Infinite → p i (F ∪ E) := by
  classical
  obtain ⟨e, he⟩ := (Set.countable_univ (α := ι)).exists_eq_range univ_nonempty
  let S := {s : Set X × Set X // s.1.Finite ∧ s.2.Infinite ∧ Disjoint s.1 s.2}
  have step (n : ℕ) (s : S) : ∃ t : S, s.val.1 ⊂ t.val.1 ∧
      t.val.1 ∪ t.val.2 ⊆ s.val.1 ∪ s.val.2 ∧
      (p (e n) (t.val.1 ∪ t.val.2) →
        ∀ E ⊆ s.val.2, E.Infinite → p (e n) (s.val.1 ∪ E)) := by
    obtain ⟨N, hN, hi, hh⟩ : ∃ N ⊆ s.val.2, N.Infinite ∧
        (p (e n) (s.val.1 ∪ N) → ∀ E ⊆ s.val.2, E.Infinite → p (e n) (s.val.1 ∪ E)) := by
      by_cases h : ∀ E ⊆ s.val.2, E.Infinite → p (e n) (s.val.1 ∪ E)
      · exact ⟨_, Subset.rfl, s.property.2.1, fun _ ↦ h⟩
      push Not at h
      obtain ⟨N, hn, hi, hno⟩ := h
      exact ⟨N, hn, hi, fun h ↦ (hno h).elim⟩
    obtain ⟨x, hx⟩ := hi.nonempty
    have hxf : x ∉ s.val.1 := fun h ↦ disjoint_left.mp s.property.2.2 h (hN hx)
    have hd := disjoint_left.mp s.property.2.2
    refine ⟨⟨(insert x s.val.1, N \ {x}), s.property.1.insert x, hi.sdiff (finite_singleton x),
      disjoint_left.mpr ?_⟩, ?_, ?_, ?_⟩
    · simp only [mem_insert_iff, Set.mem_sdiff, mem_singleton_iff]
      grind
    · exact ssubset_insert hxf
    · change insert x s.val.1 ∪ (N \ {x}) ⊆ _
      grind
    · change p _ (insert x s.val.1 ∪ (N \ {x})) → _
      rw [show insert x s.val.1 ∪ (N \ {x}) = s.val.1 ∪ N by grind]
      exact hh
  choose nextStage hn using step
  let s : ℕ → S := Nat.rec ⟨(∅, A), finite_empty, hA, by simp⟩ nextStage
  let F (n : ℕ) := (s n).val.1
  let M (n : ℕ) := (s n).val.2
  have hF : StrictMono F := strictMono_nat_of_lt_succ fun n ↦ (hn n (s n)).1
  have hM : Antitone fun n ↦ F n ∪ M n :=
    antitone_nat_of_succ_le fun n ↦ (hn n (s n)).2.1
  let B := ⋃ n, F n
  have hB (m : ℕ) : B ⊆ F m ∪ M m := by
    apply iUnion_subset
    intro n
    rcases le_total n m with h | h
    · exact (hF.monotone h).trans subset_union_left
    · exact subset_union_left.trans (hM h)
  have hfi (i : ℕ) : (F i).Finite := (s i).property.1
  have hfB (i : ℕ) : F i ⊆ B := subset_iUnion F i
  refine ⟨B, ?_, countable_iUnion fun n ↦ (hfi n).countable, ?_, ?_⟩
  · simpa [F, M, s] using hB 0
  · intro hfin
    exact (infinite_range_of_injective hF.injective)
      (hfin.powerset.subset (range_subset_iff.mpr hfB))
  · intro i hi
    obtain ⟨n, rfl⟩ := show i ∈ range e from he ▸ mem_univ i
    refine ⟨F n, hfB n, hfi n, fun E hE hEi ↦ ?_⟩
    have hsub : E \ F n ⊆ M n := by have := (hE.trans (hB n)); grind
    have hv := (hn n (s n)).2.2 (hp _ (hB (n + 1)) hi) _ hsub (hEi.sdiff (hfi n))
    exact hp _ (union_subset_union_right _ sdiff_subset) hv

private theorem splitInfinite {A : Set X} (h : A.Infinite) :
    ∃ E ⊆ A, ∃ G ⊆ A, E.Infinite ∧ G.Infinite ∧ Disjoint E G := by
  let f (n : ℕ) : X := h.natEmbedding A n
  have hi : Function.Injective f := Subtype.val_injective.comp (h.natEmbedding A).injective
  have hf (n : ℕ) : f n ∈ A := (h.natEmbedding A n).property
  refine ⟨range (fun n ↦ f (2 * n)), range_subset_iff.mpr fun _ ↦ hf _,
    range (fun n ↦ f (2 * n + 1)), range_subset_iff.mpr fun _ ↦ hf _,
    infinite_range_of_injective ?_, infinite_range_of_injective ?_, disjoint_left.mpr ?_⟩
  · intro i j hij
    have := hi hij
    omega
  · intro i j hij
    have := hi hij
    omega
  · rintro _ ⟨i, rfl⟩ ⟨j, hij⟩
    have := hi hij
    omega

variable [TopologicalSpace X]

/-- Two disjoint open sides whose union misses at most the specified deletion. -/
private structure Cut (D U V : Set X) : Prop where
  left : IsOpen U
  right : IsOpen V
  disj : Disjoint U V
  cover : Dᶜ ⊆ U ∪ V

private def Allows (U V D : Set X) : Prop :=
  ∃ P R, Cut D P R ∧ U ⊆ P ∧ V ⊆ R

private theorem allows_mono (U V : Set X) : Monotone (Allows U V) := by
  rintro D E h ⟨P, R, hc, hP, hR⟩
  exact ⟨P, R, { hc with cover := (compl_subset_compl.mpr h).trans hc.cover }, hP, hR⟩

private theorem noCut (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {D P R : Set X} (hd : D.Finite) (hc : Cut D P R) (hp : P.Nonempty) (hr : R.Nonempty) :
    False := by
  have he : (P ∪ R)ᶜ ⊆ D := compl_subset_comm.mp hc.cover
  have ht := hf _ (hd.subset he)
  rw [compl_compl] at ht
  obtain ⟨x, hx⟩ := hp
  obtain ⟨y, hy⟩ := hr
  obtain ⟨z, _, hz, hz'⟩ := ht P R hc.left hc.right Subset.rfl
    ⟨x, Or.inl hx, hx⟩ ⟨y, Or.inr hy, hy⟩
  exact disjoint_left.mp hc.disj hz hz'

private def Stable (B U V : Set X) : Prop :=
  Allows U V B → ∃ F ⊆ B, F.Finite ∧ ∀ E ⊆ B, E.Infinite → Allows U V (F ∪ E)

/-- Cuts with almost disjoint deletions that obey the same two prescriptions must
disagree somewhere, or their union would give a cut after finite deletion. -/
private theorem discrepancy (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {B U V : Set X} (hi : B.Infinite) (hs : Stable B U V) (ha : Allows U V B)
    (hu : U.Nonempty) (hv : V.Nonempty) :
    ∃ H K, Cut B H K ∧ H.Nonempty ∧ U ∪ V ⊆ K := by
  obtain ⟨F, hF, hfin, h⟩ := hs ha
  obtain ⟨E, hE, G, hG, hei, hgi, hd⟩ := splitInfinite hi
  obtain ⟨P, R, hpr, hup, hvr⟩ := h E hE hei
  obtain ⟨Q, S, hqs, huq, hvs⟩ := h G hG hgi
  have h₁ := hpr.cover
  have h₂ := hqs.cover
  have h₃ := disjoint_left.mp hpr.disj
  have h₄ := disjoint_left.mp hqs.disj
  have h₅ := disjoint_left.mp hd
  refine ⟨P ∩ S ∪ R ∩ Q, P ∩ Q ∪ R ∩ S,
    ⟨(hpr.left.inter hqs.right).union (hpr.right.inter hqs.left),
     (hpr.left.inter hqs.left).union (hpr.right.inter hqs.right),
     disjoint_left.mpr (by grind), by
       intro x hx
       have hP := h₁ (show x ∈ (F ∪ E)ᶜ from fun h ↦ hx (union_subset hF hE h))
       have hQ := h₂ (show x ∈ (F ∪ G)ᶜ from fun h ↦ hx (union_subset hF hG h))
       exact hP.elim (fun p ↦ hQ.elim (fun q ↦ .inr (.inl ⟨p, q⟩))
         (fun s ↦ .inl (.inl ⟨p, s⟩))) (fun r ↦ hQ.elim (fun q ↦ .inl (.inr ⟨r, q⟩))
         (fun s ↦ .inr (.inr ⟨r, s⟩)))⟩, ?_, union_subset_union (subset_inter hup huq)
           (subset_inter hvr hvs)⟩
  by_contra hn
  rw [Set.not_nonempty_iff_eq_empty] at hn
  exact noCut hf hfin (P := P ∪ Q) (R := R ∪ S)
    ⟨hpr.left.union hqs.left, hpr.right.union hqs.right,
      disjoint_left.mpr (by
        rintro x (p | q) (r | s)
        · exact h₃ p r
        · exact (show x ∈ (∅ : Set X) from hn ▸ (show x ∈ P ∩ S ∪ R ∩ Q from
            Or.inl ⟨p, s⟩)).elim
        · exact (show x ∈ (∅ : Set X) from hn ▸ (show x ∈ P ∩ S ∪ R ∩ Q from
            Or.inr ⟨r, q⟩)).elim
        · exact h₄ q s), by
          intro x hx
          by_cases hxe : x ∈ E
          · exact (h₂ (show x ∈ (F ∪ G)ᶜ from not_or.mpr ⟨hx, h₅ hxe⟩)).elim
              (fun q ↦ .inl (.inr q)) (fun s ↦ .inr (.inr s))
          · exact (h₁ (show x ∈ (F ∪ E)ᶜ from not_or.mpr ⟨hx, hxe⟩)).elim
              (fun p ↦ .inl (.inl p)) (fun r ↦ .inr (.inl r))⟩
    (hu.mono (hup.trans subset_union_left)) (hv.mono (hvr.trans subset_union_left))

private def Covered (B W : Set X) (x : X) : Prop :=
  ∃ H K, Cut B H K ∧ x ∈ H ∧ W ⊆ K

private theorem finite_uncovered (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {B O W : Set X} (hs : Stable B O W) (ha : Allows O W B)
    (ho : O.Nonempty) (hw : W.Nonempty) :
    {x ∈ B | ¬ Covered B W x}.Finite := by
  by_contra hi
  obtain ⟨F, hF, hfin, h⟩ := hs ha
  obtain ⟨E, hE, G, hG, hei, hgi, hd⟩ := splitInfinite (Set.not_finite.mp hi)
  have hEB : E ⊆ B := fun x hx ↦ (hE hx).1
  have hGB : G ⊆ B := fun x hx ↦ (hG hx).1
  obtain ⟨P, R, hpr, hop, hwr⟩ := h E hEB hei
  obtain ⟨Q, S, hqs, hoq, hws⟩ := h G hGB hgi
  have heq : Disjoint E Q := disjoint_left.mpr fun x hx hq ↦
    (hE hx).2 ⟨Q, S, { hqs with cover := (compl_subset_compl.mpr
      (union_subset hF hGB)).trans hqs.cover }, hq, hws⟩
  have hgp : Disjoint G P := disjoint_left.mpr fun x hx hp ↦
    (hG hx).2 ⟨P, R, { hpr with cover := (compl_subset_compl.mpr
      (union_subset hF hEB)).trans hpr.cover }, hp, hwr⟩
  have h₁ := hpr.cover
  have h₂ := hqs.cover
  have h₃ := disjoint_left.mp hpr.disj
  have h₄ := disjoint_left.mp hqs.disj
  have h₅ := disjoint_left.mp hd
  have h₆ := disjoint_left.mp heq
  have h₇ := disjoint_left.mp hgp
  exact noCut hf hfin (P := P ∩ Q) (R := R ∪ S)
    ⟨hpr.left.inter hqs.left, hpr.right.union hqs.right,
      disjoint_left.mpr (by grind), by
        intro x hx
        by_cases hr : x ∈ R
        · exact .inr (.inl hr)
        by_cases hs : x ∈ S
        · exact .inr (.inr hs)
        have hxe : x ∉ E := fun he ↦ h₆ he
          ((h₂ (show x ∈ (F ∪ G)ᶜ from not_or.mpr ⟨hx, h₅ he⟩)).resolve_right hs)
        have hp := (h₁ (show x ∈ (F ∪ E)ᶜ from not_or.mpr ⟨hx, hxe⟩)).resolve_right hr
        have hxg : x ∉ G := fun hg ↦ h₇ hg hp
        exact .inl ⟨hp, (h₂ (show x ∈ (F ∪ G)ᶜ from
          not_or.mpr ⟨hx, hxg⟩)).resolve_right hs⟩⟩
    (ho.mono (subset_inter hop hoq)) (hw.mono (hwr.trans subset_union_left))

private theorem patch (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {B P R : Set X} (hb : B.Countable) (hc : Cut B P R) (hr : R.Nonempty)
    {W : ℕ → Set X} (hw : ∀ n, IsOpen (W n)) (hm : Monotone W)
    (hp : P ⊆ ⋃ n, W n) (ha : (P ∩ W 0).Nonempty)
    (hbad : ∀ n, {x ∈ B | ¬ Covered B (W n) x}.Finite) : False := by
  classical
  let F := {x ∈ B | ¬ Covered B (W 0) x}
  let D := B \ F
  have hd : D.Countable := hb.mono sdiff_subset
  let := hd.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  let k (d : D) := Nat.findGreatest (fun n ↦ Covered B (W n) d.val) (e d)
  have hcov (d : D) : Covered B (W (k d)) d.val :=
    Nat.findGreatest_spec (P := fun n ↦ Covered B (W n) d.val) (Nat.zero_le (e d)) (by
      by_contra hn
      exact d.property.2 ⟨d.property.1, hn⟩)
  have hfin (m : ℕ) : {d : D | k d < m}.Finite := by
    have h₁ := (Set.finite_Iio m).preimage he.injOn
    have h₂ := (hbad m).preimage (Subtype.val_injective (p := fun x ↦ x ∈ D)).injOn
    apply (h₁.union h₂).subset
    intro d hlt
    rcases lt_or_ge (e d) m with h | h
    · exact Or.inl h
    · exact Or.inr ⟨d.property.1, fun hv ↦ not_lt.mpr (Nat.le_findGreatest h hv) hlt⟩
  unfold Covered at hcov
  choose H K c hH hK using hcov
  have hopen : IsOpen (P ∩ ⋂ d, K d) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨hx, hxK⟩
    obtain ⟨m, hxm⟩ := mem_iUnion.mp (hp hx)
    have hsmall : (⋂ d ∈ {d : D | k d < m}, K d) ∈ 𝓝 x :=
      (biInter_mem (hfin m)).mpr fun d _ ↦ (c d).right.mem_nhds (mem_iInter.mp hxK d)
    refine Filter.mem_of_superset
      (inter_mem (hc.left.mem_nhds hx) (inter_mem ((hw m).mem_nhds hxm) hsmall)) ?_
    rintro y ⟨hy, hym, hyk⟩
    refine ⟨hy, mem_iInter.mpr fun d ↦ ?_⟩
    rcases lt_or_ge (k d) m with h | h
    · exact mem_iInter₂.mp hyk d h
    · exact hK d (hm h hym)
  refine noCut hf (D := F) (P := P ∩ ⋂ d, K d) (R := R ∪ ⋃ d, H d) (hbad 0)
    ⟨hopen, hc.right.union (isOpen_iUnion fun d ↦ (c d).left), ?_, ?_⟩
    (ha.mono (inter_subset_inter_right _ (subset_iInter fun d ↦
      (hm (Nat.zero_le _)).trans (hK d)))) (hr.mono subset_union_left)
  · apply disjoint_left.mpr
    rintro x ⟨hx, h⟩ (r | u)
    · exact disjoint_left.mp hc.disj hx r
    obtain ⟨d, hd⟩ := mem_iUnion.mp u
    exact disjoint_left.mp (c d).disj hd (mem_iInter.mp h d)
  · intro x hx
    by_cases h : x ∈ ⋃ d, H d
    · exact Or.inr (Or.inr h)
    have hxb : x ∈ Bᶜ := fun h' ↦ h (mem_iUnion.mpr ⟨⟨x, h', hx⟩, hH _⟩)
    rcases hc.cover hxb with p | r
    · exact Or.inl ⟨p, mem_iInter.mpr fun d ↦
        ((c d).cover hxb).resolve_left (fun h' ↦ h (mem_iUnion.mpr ⟨d, h'⟩))⟩
    · exact Or.inr (Or.inl r)

private theorem finiteUnionBasis [SecondCountableTopology X] :
    ∃ b : Set (Set X), b.Countable ∧ b.Nonempty ∧
      (∀ U ∈ b, IsOpen U) ∧ (∀ U ∈ b, ∀ V ∈ b, U ∪ V ∈ b) ∧
      ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V ∈ b, x ∈ V ∧ V ⊆ U := by
  classical
  obtain ⟨b, hbc, _, hb⟩ := exists_countable_basis X
  let := hbc.to_subtype
  let f (s : Finset b) := ⋃ i ∈ s, (i : Set X)
  refine ⟨range f, countable_range _, range_nonempty _, ?_, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact isOpen_biUnion fun i _ ↦ hb.isOpen i.property
  · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩
    refine ⟨s ∪ t, ?_⟩
    ext x
    simp only [f, mem_iUnion, Finset.mem_union, mem_union]
    grind
  · intro U hu x hx
    obtain ⟨V, hv, hxv, hvu⟩ := hb.exists_subset_of_mem_open hx hu
    exact ⟨V, ⟨{⟨V, hv⟩}, by simp only [f, Finset.mem_singleton, iUnion_iUnion_eq_left]⟩, hxv, hvu⟩

private theorem exhaustion {b : Set (Set X)} (hbc : b.Countable)
    (hu : ∀ U ∈ b, ∀ V ∈ b, U ∪ V ∈ b)
    (hb : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V ∈ b, x ∈ V ∧ V ⊆ U)
    {P : Set X} (ho : IsOpen P) (hp : P.Nonempty) :
    ∃ U : ℕ → Set X, Monotone U ∧ P ⊆ ⋃ n, U n ∧
      ∀ n, U n ∈ b ∧ (U n).Nonempty ∧ U n ⊆ P := by
  let S := {V ∈ b | V.Nonempty ∧ V ⊆ P}
  have hs : S.Countable := hbc.mono fun _ h ↦ h.1
  obtain ⟨x, hx⟩ := hp
  obtain ⟨V, hv, hxv, hvp⟩ := hb P ho x hx
  obtain ⟨v, h⟩ := hs.exists_eq_range ⟨V, hv, ⟨x, hxv⟩, hvp⟩
  have hv' (n : ℕ) : v n ∈ S := h.symm ▸ mem_range_self n
  let U (n : ℕ) := ⋃ i ≤ n, v i
  refine ⟨U, fun i j hij ↦ iUnion₂_mono' fun k hk ↦ ⟨k, hk.trans hij, Subset.rfl⟩, ?_, ?_⟩
  · intro y hy
    obtain ⟨W, hw, hyw, hwp⟩ := hb P ho y hy
    obtain ⟨n, rfl⟩ := show W ∈ range v from h ▸ (show W ∈ S from ⟨hw, ⟨y, hyw⟩, hwp⟩)
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, hyw⟩⟩
  · intro n
    refine ⟨?_, (hv' n).2.1.mono (subset_iUnion₂ (s := fun i (_ : i ≤ n) ↦ v i) n le_rfl),
      iUnion₂_subset fun i _ ↦ (hv' i).2.2⟩
    induction n with
    | zero => simpa [U] using (hv' 0).1
    | succ n ih =>
      rw [show U (n + 1) = U n ∪ v (n + 1) by
        ext y
        simp only [U, mem_iUnion, mem_union]
        grind]
      exact hu _ ih _ (hv' _).1

end InfiniteRemoval

open InfiniteRemoval

variable {X : Type*}

/-- In a second-countable completely normal space connected after every finite deletion,
every infinite set has a countably infinite subset with preconnected complement. -/
theorem exists_infinite_isPreconnected_compl [TopologicalSpace X]
    [SecondCountableTopology X] [CompletelyNormalSpace X]
    (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ) {A : Set X} (hA : A.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ B.Infinite ∧ IsPreconnected Bᶜ := by
  obtain ⟨b, hbc, hbn, ho, hu, hb⟩ := finiteUnionBasis (X := X)
  let := hbc.to_subtype
  let := hbn.to_subtype
  obtain ⟨B, hBA, hB, hi, h⟩ := exists_infinite_stable_subset
    (fun i : b × b ↦ Allows i.1 i.2) (fun i ↦ allows_mono _ _) hA
  refine ⟨B, hBA, hB, hi, isPreconnected_of_forall_closedSeparator_inter_nonempty ?_⟩
  rintro S ⟨_, P, R, hp, hr, hd, hpn, hrn, he⟩
  by_contra hn
  have hc : Cut B P R := ⟨hp, hr, hd, by
    rw [he]
    exact fun x hx hxs ↦ hn ⟨x, hx, hxs⟩⟩
  obtain ⟨U, hm, hs, hU⟩ := exhaustion hbc hu hb hp hpn
  obtain ⟨x, hx⟩ := id hrn
  obtain ⟨V, hv, hxv, hvr⟩ := hb R hr x hx
  let W (n : ℕ) := U n ∪ V
  refine patch hf hB hc ⟨x, hx⟩ (W := W) (fun n ↦ (ho _ (hU n).1).union (ho _ hv))
    (fun i j hij ↦ union_subset_union (hm hij) Subset.rfl)
    (hs.trans (iUnion_mono fun _ ↦ subset_union_left))
    ((hU 0).2.1.mono (subset_inter (hU 0).2.2 subset_union_left)) ?_
  intro n
  obtain ⟨H, K, c, ⟨y, hy⟩, hk⟩ := discrepancy hf hi (U := U n) (V := V)
    (h (⟨_, (hU n).1⟩, ⟨V, hv⟩)) ⟨P, R, hc, (hU n).2.2, hvr⟩ (hU n).2.1 ⟨x, hxv⟩
  obtain ⟨O, ho', hyo, hoH⟩ := hb H c.left y hy
  exact finite_uncovered hf (O := O) (h (⟨O, ho'⟩, ⟨_, hu _ (hU n).1 _ hv⟩))
    ⟨H, K, c, hoH, hk⟩ ⟨y, hyo⟩ ((hU n).2.1.mono subset_union_left)

/-- Infinite removal in a Polish biconnected space without a dispersion point.
The surviving subspace retains all four hypotheses. -/
theorem exists_infinite_compl_polish_biconnected_not_dispersion [TopologicalSpace X]
    [PolishSpace X] [Nontrivial X] [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X)
    {A : Set X} (hA : A.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ B.Infinite ∧ Nontrivial (Bᶜ : Set X) ∧
      PolishSpace (Bᶜ : Set X) ∧ BiconnectedSpace (Bᶜ : Set X) ∧
      ¬HasDispersionPoint (Bᶜ : Set X) := by
  obtain ⟨L, hl, R, _, hli, hri, hd⟩ := splitInfinite hA
  obtain ⟨D, hdl, hdc, hdi, hconn⟩ := exists_infinite_isPreconnected_compl
    (fun _ ↦ isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hnd) hli
  have hi : Dᶜ.Infinite := hri.mono fun _ hr h ↦ disjoint_left.mp hd (hdl h) hr
  let := biconnectedSpace_of_isPreconnected hconn
  by_cases hdp : HasDispersionPoint (Dᶜ : Set X)
  case neg =>
    exact ⟨D, hdl.trans hl, hdc, hdi, nontrivial_coe_sort.mpr hi.nontrivial,
      hdc.isGδ_compl.polishSpace, inferInstance, hdp⟩
  obtain ⟨p, hp⟩ := hdp.exists_point
  let Y := ({p.val}ᶜ : Set X)
  let : Infinite X := infinite_univ_iff.mp (hA.mono (subset_univ _))
  let : Infinite Y := (finite_singleton p.val).infinite_compl.to_subtype
  let : BiconnectedSpace Y := biconnectedSpace_of_isPreconnected
    (isPreconnected_compl_singleton_of_biconnected_not_dispersion hnd p.val)
  have hy : ¬HasDispersionPoint Y :=
    not_hasDispersionPoint_compl_singleton_of_biconnected_not_dispersion hnd p.val
  have hdy : D ⊆ Y := fun x hx he ↦ p.property ((show x = p.val from he) ▸ hx)
  have hi' : (Subtype.val ⁻¹' D : Set Y).Infinite :=
    hdi.preimage (by rw [Subtype.range_val]; exact hdy)
  obtain ⟨E, he, hec, hei, hce⟩ := exists_infinite_isPreconnected_compl
    (fun _ ↦ isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hy) hi'
  let B := Subtype.val '' E
  have hbd : B ⊆ D := image_subset_iff.mpr he
  have hb : B.Countable := hec.image _
  have hsub := compl_subset_compl.mpr hbd
  have hlarge := hi.mono hsub
  have hpunct : IsPreconnected (Bᶜ \ {p.val}) := by
    have himg : Subtype.val '' Eᶜ = Bᶜ \ {p.val} := by
      ext x
      simp [B, Y]
      grind
    rw [← himg]
    exact IsInducing.subtypeVal.isPreconnected_image.mpr hce
  have hmany (z : X) : (Dᶜ \ {z}).Nontrivial :=
    (hi.sdiff (finite_singleton z)).nontrivial
  have hc : IsPreconnected Bᶜ := by
    obtain ⟨x, hx, _⟩ := hmany p.val
    rw [show Bᶜ = Dᶜ ∪ (Bᶜ \ {p.val}) from
      subset_antisymm (by have := p.property; grind) (union_subset hsub sdiff_subset)]
    exact hconn.union x hx.1 ⟨hsub hx.1, hx.2⟩ hpunct
  refine ⟨B, (hbd.trans hdl).trans hl, hb, hei.image Subtype.val_injective.injOn,
    nontrivial_coe_sort.mpr hlarge.nontrivial, hb.isGδ_compl.polishSpace,
    biconnectedSpace_of_isPreconnected hc, fun h ↦ ?_⟩
  obtain ⟨q, hq⟩ := h.exists_point
  have ht := IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr hq
  have htd : IsTotallyDisconnected (Bᶜ \ {q.val}) := fun t hs ↦ ht t fun x hxt ↦
    let hx := hs hxt
    ⟨⟨x, hx.1⟩, fun heq ↦ hx.2 (congrArg Subtype.val heq), rfl⟩
  obtain ⟨x, hx, y, hy', hxy⟩ := hmany q.val
  by_cases heq : q.val = p.val
  · rw [← heq] at hpunct
    exact hxy (htd _ Subset.rfl hpunct ⟨hsub hx.1, hx.2⟩ ⟨hsub hy'.1, hy'.2⟩)
  have hsmall : IsPreconnected (Dᶜ \ {q.val}) := by
    by_cases hqD : q.val ∈ D
    · rw [show Dᶜ \ {q.val} = Dᶜ by grind]
      exact hconn
    let r : (Dᶜ : Set X) := ⟨q.val, hqD⟩
    have hr : r ∉ ({p} : Set (Dᶜ : Set X)) := fun e ↦ heq (congrArg Subtype.val e)
    have hcomp : connectedComponentIn {p}ᶜ r = {r} := by
      have hmem := mem_connectedComponentIn (show r ∈ ({p}ᶜ : Set (Dᶜ : Set X)) from hr)
      exact subset_antisymm (fun _ hz ↦
        hp _ (connectedComponentIn_subset _ _) isPreconnected_connectedComponentIn hz hmem)
        (singleton_subset_iff.mpr hmem)
    have hcr := isPreconnected_compl_connectedComponentIn_compl isPreconnected_singleton hr
    rw [hcomp] at hcr
    have himg : Subtype.val '' ({r}ᶜ : Set (Dᶜ : Set X)) = Dᶜ \ {q.val} := by
      ext z
      simp [r]
    rw [← himg]
    exact IsInducing.subtypeVal.isPreconnected_image.mpr hcr
  exact hxy (htd _ (sdiff_subset_sdiff hsub Subset.rfl) hsmall hx hy')

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.IsolatedMore
section _Consolidated_013

/-!
# Isolated points and right rays

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.IsolatedMore

/-- Every irrational is isolated. -/
theorem michael : HasIsolatedPoint MichaelLine := by
  refine ⟨MichaelLine.toReal.symm (Real.sqrt 2), MichaelLine.isOpen_singleton ?_⟩
  simpa using irrational_sqrt_two

/-- The outer copy consists of isolated points. -/
theorem circles : HasIsolatedPoint ConcentricCircles :=
  ⟨_, AlexandroffDuplicate.isOpen_singleton_outer (1 : Circle)⟩

/-- The principal ultrafilter at zero is isolated. -/
theorem stone : HasIsolatedPoint (Ultrafilter ℕ) := by
  refine ⟨pure 0, ?_⟩
  have he : ({pure 0} : Set (Ultrafilter ℕ)) = {u | {0} ∈ u} := by
    ext u
    exact ⟨by rintro rfl; exact Ultrafilter.mem_pure.mpr rfl,
      KatetovSubspace.eq_pure_of_singleton_mem⟩
  rw [he]
  exact ultrafilter_isOpen_basic _

/-- Continuous injections from nontrivial connected T₁ spaces miss isolated points. -/
private theorem nonisolated {A X : Type*} [TopologicalSpace A] [T1Space A]
    [PreconnectedSpace A] [Nontrivial A] [TopologicalSpace X] {f : A → X}
    (hc : Continuous f) (hi : Function.Injective f) (a : A) : ¬IsOpen ({f a} : Set X) := by
  intro ho
  have h := ho.preimage hc
  rw [show f ⁻¹' {f a} = {a} from Set.ext fun _ ↦ hi.eq_iff] at h
  obtain ⟨b, hb⟩ := exists_ne a
  exact hb (isPreconnected_univ.subset_isClopen ⟨isClosed_singleton, h⟩
    ⟨a, mem_univ _, rfl⟩ (mem_univ b))

/-- The usual connected interval maps continuously and bijectively onto this space. -/
theorem overlapping : ¬HasIsolatedPoint OverlappingInterval := by
  rintro ⟨x, hx⟩
  have : Nontrivial (Icc (-1 : ℝ) 1) := by
    exact ⟨⟨⟨-1, by norm_num⟩, ⟨1, by norm_num⟩, fun he ↦ by
      have := congrArg Subtype.val he
      norm_num at this⟩⟩
  have : PreconnectedSpace (Icc (-1 : ℝ) 1) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  exact nonisolated OverlappingInterval.continuous_ofIcc
    OverlappingInterval.toIcc.symm.injective (OverlappingInterval.toIcc x) hx

/-- The parameter space has no isolated points. -/
theorem fan : ¬HasIsolatedPoint PuncturedKnasterKuratowskiFan := by
  rintro ⟨x, hx⟩
  have h := KnasterKuratowski.paramsHomeomorph.isOpenMap _ hx
  rw [image_singleton] at h
  exact KnasterKuratowski.not_isOpen_singleton_params _ h

open OpenExtension in
/-- Neither a point of the indiscrete pair nor the new point can be isolated. -/
theorem extension : ¬HasIsolatedPoint (OpenExtension (WithTopology Bool ⊤)) := by
  rintro ⟨x, hx⟩
  obtain ⟨ha, hb⟩ := isOpen_iff.mp hx
  cases x with
  | point =>
    exact some_ne_point (WithTopology.toTopology ⊤ false)
      (show OpenExtension.some _ ∈ ({point} : Set (OpenExtension (WithTopology Bool ⊤))) from
        (hb rfl).symm ▸ mem_univ _)
  | coe x =>
    rw [show OpenExtension.some ⁻¹' {OpenExtension.some x} =
        {x} from
      Set.ext fun _ ↦ some_injective.eq_iff] at ha
    rcases (IndiscreteTopology.isOpen_iff _).mp ha with h | h
    · exact (singleton_nonempty x).ne_empty h
    · have : Nontrivial (WithTopology Bool ⊤) :=
        ⟨⟨WithTopology.toTopology ⊤ false, WithTopology.toTopology ⊤ true, by simp⟩⟩
      exact Set.singleton_ne_univ _ h

private theorem upper {X : Type*} [LinearOrder X] [Nontrivial X]
    (hg : ∀ a x : X, a < x → IsTop x → ∃ y, a < y ∧ y < x) :
    ¬HasIsolatedPoint (WithUpper X) := by
  rintro ⟨x, hx⟩
  rcases IsUpper.exists_Ioi_subset_of_mem_nhds (hx.mem_nhds (mem_singleton x)) with
    ⟨a, ha, hs⟩ | he
  · have ht : IsTop x := by
      intro y
      by_contra! hy
      exact hy.ne (show y = x from hs (ha.trans hy)).symm
    obtain ⟨y, hy, hyx⟩ := hg a x ha ht
    exact hyx.ne (hs hy)
  · have : Nontrivial (WithUpper X) := inferInstanceAs (Nontrivial X)
    exact singleton_ne_univ _ he

/-- In a dense nontrivial order no open final ray is a singleton. -/
theorem denseOrder {X : Type*} [LinearOrder X] [Nontrivial X] [DenselyOrdered X] :
    ¬HasIsolatedPoint (WithUpper X) :=
  upper fun _ _ h _ ↦ exists_between h

/-- The last point of the convergent ordinal has no predecessor. -/
theorem omega : ¬HasIsolatedPoint (WithUpper (WithTop ℕ)) := by
  apply upper
  intro a x h hx
  rw [hx.eq_top] at h ⊢
  lift a to ℕ using h.ne
  exact ⟨↑(a + 1), WithTop.coe_lt_coe.mpr a.lt_succ_self, WithTop.coe_lt_top _⟩

open RightOrderSourceRepresentatives in
/-- The final reversed natural has an immediate predecessor. -/
theorem joined : HasIsolatedPoint (WithUpper JoinedOrder) := by
  let a : WithUpper JoinedOrder := toLex (Sum.inr (OrderDual.toDual 1))
  let b : WithUpper JoinedOrder := toLex (Sum.inr (OrderDual.toDual 0))
  have he : Ioi a = {b} := by
    ext y
    constructor
    · intro h
      change Sum.Lex (· < ·) (· < ·)
        (Sum.inr (OrderDual.toDual 1) : WithTop ℕ ⊕ ℕᵒᵈ) y at h
      cases h with
      | inr h =>
        have he := Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ h)
        exact congrArg (fun n : ℕ ↦
          (toLex (Sum.inr (OrderDual.toDual n)) : WithUpper JoinedOrder)) he
    · rintro rfl
      exact Sum.Lex.inr (show (OrderDual.toDual 1 : ℕᵒᵈ) < OrderDual.toDual 0 from
        Nat.zero_lt_one)
  exact ⟨b, he ▸ isOpen_Ioi⟩

open NestedRectangles

private theorem side {r : ℝ} (hr : 0 < r) {g : ℝ → ℝ × ℝ}
    (hc : Continuous g) (hi : Function.Injective g)
    (hg : ∀ t, |t| ≤ r → g t ∈ nestedRectangles) (t : ℝ) (ht : |t| ≤ r) :
    ¬IsOpen ({⟨g t, hg t ht⟩} : Set NestedRectangles) := by
  have h : -r < r := neg_lt_self hr
  have : Nontrivial (Icc (-r) r) :=
    ⟨⟨⟨-r, left_mem_Icc.mpr h.le⟩, ⟨r, right_mem_Icc.mpr h.le⟩,
      fun he ↦ h.ne (congrArg Subtype.val he)⟩⟩
  have : PreconnectedSpace (Icc (-r) r) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  let f : Icc (-r) r → NestedRectangles := fun x ↦ ⟨g x, hg x (abs_le.mpr x.property)⟩
  exact nonisolated (f := f) ((hc.comp continuous_subtypeVal).subtype_mk _)
    (fun _ _ he ↦ Subtype.ext (hi (congrArg Subtype.val he))) ⟨t, abs_le.mp ht⟩

/-- Every point lies on a nondegenerate segment. -/
theorem nested : ¬HasIsolatedPoint NestedRectangles := by
  rintro ⟨⟨⟨x, y⟩, hp⟩, ho⟩
  rcases hp with hl | hp
  · exact side (r := |y| + 1) (by positivity) (g := fun t ↦ (x, t)) (by fun_prop)
      (fun _ _ he ↦ congrArg Prod.snd he) (fun _ _ ↦ Or.inl hl) y (by linarith) ho
  obtain ⟨n, hn⟩ := mem_iUnion.mp hp
  rcases hn with ⟨hx, hy⟩ | ⟨hy, hx⟩
  · exact side (r := (n : ℝ) + 1) (by positivity) (g := fun t ↦ (x, t)) (by fun_prop)
      (fun _ _ he ↦ congrArg Prod.snd he)
      (fun _ ht ↦ Or.inr (mem_iUnion.mpr ⟨n, Or.inl ⟨hx, ht⟩⟩)) y hy ho
  · exact side (halfWidth_pos n) (g := fun t ↦ (t, y)) (by fun_prop)
      (fun _ _ he ↦ congrArg Prod.fst he)
      (fun _ ht ↦ Or.inr (mem_iUnion.mpr ⟨n, Or.inr ⟨hy, ht⟩⟩)) x hx ho

/-- No point is isolated in the upper topology on the unit interval. -/
theorem unit : ¬HasIsolatedPoint (WithUpper (Icc (0 : ℝ) 1)) := denseOrder

/-- The same argument works on the rational unit interval. -/
theorem rat : ¬HasIsolatedPoint (WithUpper (Icc (0 : ℚ) 1)) := by
  have : Nontrivial (Icc (0 : ℚ) 1) :=
    ⟨⟨⟨0, by norm_num⟩, ⟨1, by norm_num⟩, fun he ↦ by
      have := congrArg Subtype.val he
      norm_num at this⟩⟩
  exact denseOrder

end TopologyByExample.IsolatedMore

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.LinkedSequenceRequirements
section _Consolidated_014

/-!
# Resolving an entire sequence requirement

Each decreasing sequence is either excluded from the eventual ultrafilter or
given an OK refinement immediately. This avoids any regularity assumption on
the continuum or any need to enumerate a requirement repeatedly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.LinkedFilters

variable {ι α : Type*}

/-- A sequence is either excluded or supplied with an OK refinement in the filter. -/
def SequenceHandled (ι : Type*) (F : Filter α) (U : ℕ → Set α) : Prop :=
  (∃ n, (U n)ᶜ ∈ F) ∨ ∃ V : ι → Set α, (∀ x, V x ∈ F) ∧
    ∀ E : Finset ι, E.Nonempty → (finiteIntersection V E \ U E.card).Finite

/-- A handled requirement remains handled in every stronger filter. -/
theorem SequenceHandled.mono {F G : Filter α} {U : ℕ → Set α}
    (h : SequenceHandled ι F U) (hGF : G ≤ F) : SequenceHandled ι G U := by
  rcases h with ⟨n, hn⟩ | ⟨V, hV, hVU⟩
  · exact Or.inl ⟨n, hGF hn⟩
  · exact Or.inr ⟨V, fun x ↦ hGF (hV x), hVU⟩

/-- One decreasing sequence can be resolved at the cost of finitely many columns. -/
theorem Independent.handleSequence {A : ι → ι → ℕ → Set α}
    (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    {F : Filter α} {K : Set ι} (h : Independent A F K) (hK : K.Nonempty)
    (U : ℕ → Set α) (hU : Antitone U) :
    ∃ G : Filter α, ∃ D : Finset ι, G ≤ F ∧ (D : Set ι) ⊆ K ∧
      Independent A G (K \ D) ∧ SequenceHandled ι G U := by
  classical
  by_cases hall : ∀ n, Independent A (F ⊓ 𝓟 (U n)) K
  · let H := ⨅ n : ℕ, F ⊓ 𝓟 (U n)
    have hd : Directed (· ≥ ·) (fun n ↦ F ⊓ 𝓟 (U n)) := by
      intro n m
      exact ⟨max n m, inf_le_inf_left _ (principal_mono.mpr (hU (le_max_left _ _))),
        inf_le_inf_left _ (principal_mono.mpr (hU (le_max_right _ _)))⟩
    have hH : Independent A H K := Independent.iInf hall hd
    have hHF : H ≤ F := (iInf_le _ 0).trans inf_le_left
    have hUH (n : ℕ) : U n ∈ H := by
      have hle : H ≤ F ⊓ 𝓟 (U n) := iInf_le _ n
      exact hle (mem_inf_of_right (mem_principal_self _))
    obtain ⟨β, hβ⟩ := hK
    refine ⟨adjoinFamily H (okaySets A β U), {β}, (adjoinFamily_le _ _).trans hHF,
      by simpa using hβ, ?_, Or.inr ?_⟩
    · simpa using hH.adjoin_okaySets β hβ U hUH
    · exact ⟨okaySets A β U, mem_adjoinFamily _ _,
        okaySets_finite_error A hmono hfinite β U hU⟩
  · push Not at hall
    obtain ⟨n, hn⟩ := hall
    obtain ⟨G, D, hGF, hDK, hG, hnot⟩ := h.reject (U n) hn
    exact ⟨G, D, hGF, hDK, hG, Or.inl ⟨n, hnot⟩⟩

/-- Handling a constant sequence decides the corresponding set in a free filter. -/
theorem SequenceHandled.constant_decided [Nonempty ι] {F : Filter α}
    (hfree : F ≤ cofinite) (s : Set α) (h : SequenceHandled ι F (fun _ ↦ s)) :
    s ∈ F ∨ sᶜ ∈ F := by
  classical
  rcases h with ⟨_, hn⟩ | ⟨V, hV, hVU⟩
  · exact Or.inr hn
  · let x := Classical.arbitrary ι
    have he : (V x \ s).Finite := by
      simpa [finiteIntersection] using hVU {x} (Finset.singleton_nonempty x)
    apply Or.inl
    apply mem_of_superset (inter_mem (hV x) (hfree he.compl_mem_cofinite))
    intro z hz
    by_contra hzs
    exact hz.2 ⟨hz.1, hzs⟩

/-- Replacing a sequence by its finite initial intersections makes it decreasing. -/
def decreasingSequence (U : ℕ → Set α) (n : ℕ) : Set α := ⋂ k ≤ n, U k

/-- Initial finite intersections decrease with their index. -/
theorem decreasingSequence_antitone (U : ℕ → Set α) : Antitone (decreasingSequence U) := by
  intro n m hnm z hz
  exact mem_iInter₂.mpr fun k hk ↦ mem_iInter₂.mp hz k (hk.trans hnm)

/-- The normalized sequence refines each of its original terms. -/
theorem decreasingSequence_subset (U : ℕ → Set α) (n : ℕ) :
    decreasingSequence U n ⊆ U n := fun _ hz ↦ mem_iInter₂.mp hz n le_rfl

/-- Normalization preserves membership in any filter. -/
theorem decreasingSequence_mem {F : Filter α} {U : ℕ → Set α}
    (hU : ∀ n, U n ∈ F) (n : ℕ) : decreasingSequence U n ∈ F := by
  exact (biInter_mem (finite_Iic n)).mpr fun k _ ↦ hU k

end TopologyByExample.LinkedFilters

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.MathiasEnvelope
section _Consolidated_015

/-!
# Ramsey envelopes and countable trees

Every family of infinite subsets has a completely Ramsey envelope whose
measurable excess is null. Applying these envelopes to a countable tree
gives the closure argument needed for analytic partitions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.Mathias
open UltrafilterProperties

/-- Every set has a completely Ramsey envelope with no non-null completely
Ramsey subset in its excess. -/
theorem exists_envelope {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (S : Set (Set ℕ)) :
    ∃ B : Set (Set ℕ), CompletelyRamsey U B ∧ S ⊆ B ∧
      ∀ C, CompletelyRamsey U C → C ⊆ B \ S → RamseyNull U C := by
  classical
  let : MeasurableSpace (Set ℕ) := measurableSpace U hU hfree
  have hc (s : Finset ℕ) : ∃ A ∈ U, CanForce U s Sᶜ → cone s A ⊆ Sᶜ := by
    by_cases h : CanForce U s Sᶜ
    · obtain ⟨A, hA, ha⟩ := h
      exact ⟨A, hA, fun _ ↦ ha⟩
    · exact ⟨univ, univ_mem, fun hs ↦ (h hs).elim⟩
  choose A hA hAS using hc
  let O : Set (Set ℕ) := ⋃ s : {s : Finset ℕ // CanForce U s Sᶜ}, cone s.val (A s.val)
  have hO : MeasurableSet O := MeasurableSet.iUnion
    (fun s ↦ completelyRamsey_cone hU hfree s.val (A s.val))
  refine ⟨Oᶜ, hO.compl, ?_, fun C hC hCB ↦ ?_⟩
  · intro X hXS hXO
    obtain ⟨s, hs⟩ := mem_iUnion.mp hXO
    exact hAS s.val s.property hs hXS
  · apply hC.ramseyNull_of_not_canForce
    intro s hs
    obtain ⟨D, hD, hDC⟩ := hs
    have hforce : CanForce U s Sᶜ := ⟨D, hD, fun X hx ↦ (hCB (hDC hx)).2⟩
    obtain ⟨X, hxD, hxA⟩ := cone_inter_nonempty hfree s hD (hA s)
    exact (hCB (hDC hxD)).1 (mem_iUnion.mpr ⟨⟨s, hforce⟩, hxA⟩)

/-- A countable tree of completely Ramsey approximations determines a completely
Ramsey set when branches characterize its root. -/
theorem completelyRamsey_of_tree {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (A S : List ℕ → Set (Set ℕ))
    (hA : ∀ s, CompletelyRamsey U (A s)) (hSA : ∀ s, S s ⊆ A s)
    (hchildren : ∀ s, S s = ⋃ k : ℕ, S (k :: s))
    (hbranch : ∀ f : ℕ → ℕ, (⋂ n, A (PiNat.res f n)) ⊆ S []) :
    CompletelyRamsey U (S []) := by
  classical
  let : MeasurableSpace (Set ℕ) := measurableSpace U hU hfree
  choose B hB hSB hmin using fun s ↦ exists_envelope hU hfree (S s)
  let N (s : List ℕ) : Set (Set ℕ) := B s \ (A s ∩ ⋃ k : ℕ, B (k :: s))
  have hN (s : List ℕ) : RamseyNull U (N s) := by
    have hm : MeasurableSet (N s) := MeasurableSet.diff (hB s : MeasurableSet (B s))
      (MeasurableSet.inter (hA s : MeasurableSet (A s))
        (MeasurableSet.iUnion fun k ↦ hB (k :: s)))
    apply hmin s _ hm
    intro X hX
    refine ⟨hX.1, fun hxS ↦ hX.2 ⟨hSA s hxS, ?_⟩⟩
    rw [hchildren s] at hxS
    obtain ⟨k, hk⟩ := mem_iUnion.mp hxS
    exact mem_iUnion.mpr ⟨k, hSB (k :: s) hk⟩
  have hNull : RamseyNull U (⋃ s, N s) := RamseyNull.iUnion_countable hU hfree hN
  apply (hB []).of_sdiff_null (hSB [])
  apply hNull.mono
  intro X hX
  by_contra hXexc
  have hstep (s : List ℕ) (hs : X ∈ B s) : X ∈ A s ∧ ∃ k : ℕ, X ∈ B (k :: s) := by
    have hn : X ∉ N s := fun hn ↦ hXexc (mem_iUnion.mpr ⟨s, hn⟩)
    have hh : X ∈ A s ∩ ⋃ k : ℕ, B (k :: s) := by
      by_contra hh
      exact hn ⟨hs, hh⟩
    exact ⟨hh.1, mem_iUnion.mp hh.2⟩
  let next (s : List ℕ) : ℕ := if hs : X ∈ B s then (hstep s hs).2.choose else 0
  let g : ℕ → List ℕ := Nat.rec [] (fun _ s ↦ next s :: s)
  have hg (n : ℕ) : X ∈ B (g n) := by
    induction n with
    | zero => exact hX.1
    | succ n ih =>
      change X ∈ B (next (g n) :: g n)
      simpa only [next, dite_eq_left ih] using (hstep (g n) ih).2.choose_spec
  let f : ℕ → ℕ := fun n ↦ next (g n)
  have hres (n : ℕ) : PiNat.res f n = g n := by
    induction n with
    | zero => rfl
    | succ n ih => simp only [PiNat.res_succ, ih]; rfl
  apply hX.2
  apply hbranch f
  apply mem_iInter.mpr
  intro n
  rw [hres n]
  exact (hstep (g n) (hg n)).1

end TopologyByExample.Mathias

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.MonotoneImages
section _Consolidated_016

/-!
# Increasing output functions and bounds on infinite sets

A continuous recursive normalization majorizes each Baire-space function by
a strictly increasing one. For increasing functions, a common eventual bound
along an infinite set extends to a common eventual bound on all coordinates.
Both constructions retain explicit witnesses for the scale-space argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- A continuous pointwise majorant which increases strictly at every step. -/
def increasingMajorant (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => f 0
  | n + 1 => max (f (n + 1)) (increasingMajorant f n + 1)

/-- The normalized function majorizes the original function pointwise. -/
theorem le_increasingMajorant (f : ℕ → ℕ) (n : ℕ) : f n ≤ increasingMajorant f n := by
  cases n with
  | zero => exact le_rfl
  | succ n => exact le_max_left _ _

/-- The normalized function is strictly increasing. -/
theorem strictMono_increasingMajorant (f : ℕ → ℕ) : StrictMono (increasingMajorant f) :=
  strictMono_nat_of_lt_succ fun _ ↦ (Nat.lt_succ_self _).trans_le (le_max_right _ _)

/-- The entire normalization map is continuous in the product topology. -/
theorem continuous_increasingMajorant : Continuous increasingMajorant := by
  apply continuous_pi
  intro n
  induction n with
  | zero => exact continuous_apply 0
  | succ n ih =>
    exact (continuous_apply (n + 1)).max
      ((continuous_of_discreteTopology : Continuous (fun k : ℕ ↦ k + 1)).comp ih)

/-- Every infinite set of natural indices has a member at or above any given index. -/
theorem exists_mem_ge_of_infinite {I : Set ℕ} (hI : I.Infinite) (n : ℕ) :
    ∃ k ∈ I, n ≤ k := by
  obtain ⟨k, hk, hkn⟩ := (hI.sdiff (finite_Iio n)).nonempty
  exact ⟨k, hk, le_of_not_gt hkn⟩

/-- An eventual bound along an infinite set bounds every increasing family on all indices. -/
theorem isEventuallyBounded_of_monotone_of_bound_on_infinite
    {F : Set (ℕ → ℕ)} {I : Set ℕ} (hI : I.Infinite)
    (hmono : ∀ f ∈ F, Monotone f) (g : ℕ → ℕ)
    (hg : ∀ f ∈ F, ∀ᶠ n in atTop, n ∈ I → f n ≤ g n) : IsEventuallyBounded F := by
  choose k hkI hkn using exists_mem_ge_of_infinite hI
  refine ⟨fun n ↦ g (k n), ?_⟩
  intro f hf
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg f hf)
  filter_upwards [eventually_ge_atTop N] with n hn
  exact (hmono f hf (hkn n)).trans (hN (k n) (hn.trans (hkn n)) (hkI n))

/-- A bound on normalized image functions also bounds the original image. -/
theorem isEventuallyBounded_range_of_majorant {X : Type*} (f : X → ℕ → ℕ)
    (h : IsEventuallyBounded (range fun x ↦ increasingMajorant (f x))) :
    IsEventuallyBounded (range f) := by
  obtain ⟨g, hg⟩ := h
  refine ⟨g, ?_⟩
  rintro _ ⟨x, rfl⟩
  have hfx : f x ≤ᶠ[atTop] increasingMajorant (f x) :=
    Eventually.of_forall (le_increasingMajorant (f x))
  exact hfx.trans (hg _ (mem_range_self x))

end TopologyByExample.ScaleSets

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.MrowkaBoundingNonEmbedding
section _Consolidated_017

/-!
# A Mrówka space of weight `𝔟` that embeds in no first-countable countably compact space

Bardyla, Nyikos and Zdomskyy observed that there is an almost disjoint family of size `𝔟` whose
Mrówka space `ψ(𝒜)` embeds in no first-countable, countably compact Hausdorff space. This file
proves it. An unbounded family `H ⊆ ℕ → ℕ` of size `𝔟` is replaced by a family `B` of strictly
increasing functions that pairwise agree on finite sets only (via a prefix code, so no recursion of
length `𝔟` is needed). The family `𝒜` consists of the columns `{(i, m) | m ∈ ℕ}` and the graphs of
the members of `B`.

If `e : ψ(𝒜) → Y` were an embedding, the column points would have a convergent subsequence with
limit `y`. The columns along the subsequence converge to `y` uniformly in no bounded way, so a
function of `B` escapes the bound infinitely often; the graph point of that function then lies in
the closure of the preimage of every member of a neighbourhood basis of `y`, so it is mapped to `y`,
and a basic neighbourhood of the graph point contradicts the convergence of the columns.

## Main results

* `TopologyByExample.MrowkaBounding.not_isEmbedding`: for an unbounded family `B` of monotone
  functions with finite pairwise agreement sets, `ψ(𝒜)` embeds in no Hausdorff, first-countable,
  countably compact space.
* `TopologyByExample.MrowkaBounding.exists_mrowka_weight_le_boundingNumber`: such a family exists
  with `ψ(𝒜)` having a basis of cardinality at most `𝔟`.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MrowkaBounding

open CardinalCharacteristics PsiSpace

/-! ### The prefix code -/

/-- The prefix code of a function: `code h k` determines `h 0, …, h k`, and `code h` is strictly
increasing and bounds `h` pointwise. -/
def code (h : ℕ → ℕ) : ℕ → ℕ
  | 0 => h 0 + 1
  | k + 1 => Nat.pair (code h k) (h (k + 1)) + 1

theorem le_code (h : ℕ → ℕ) (k : ℕ) : h k ≤ code h k := by
  cases k with
  | zero => exact Nat.le_succ _
  | succ k => exact (Nat.right_le_pair _ _).trans (Nat.le_succ _)

theorem code_lt_succ (h : ℕ → ℕ) (k : ℕ) : code h k < code h (k + 1) :=
  Nat.lt_succ_of_le (Nat.left_le_pair _ _)

theorem strictMono_code (h : ℕ → ℕ) : StrictMono (code h) :=
  strictMono_nat_of_lt_succ (code_lt_succ h)

theorem eq_of_code_eq {h h' : ℕ → ℕ} :
    ∀ k, code h k = code h' k → ∀ i ≤ k, h i = h' i
  | 0, hk, i, hi => by
    obtain rfl : i = 0 := Nat.le_zero.mp hi
    simpa [code] using hk
  | k + 1, hk, i, hi => by
    have hk' : Nat.pair (code h k) (h (k + 1)) = Nat.pair (code h' k) (h' (k + 1)) :=
      Nat.succ_injective hk
    obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp hk'
    rcases Nat.lt_or_ge i (k + 1) with hlt | hge
    · exact eq_of_code_eq k h1 i (Nat.le_of_lt_succ hlt)
    · obtain rfl : i = k + 1 := le_antisymm hi hge
      exact h2

/-- Two distinct functions have codes that agree at only finitely many places. -/
theorem finite_agree_code {h h' : ℕ → ℕ} (hne : h ≠ h') :
    {k | code h k = code h' k}.Finite := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  refine (Set.finite_lt_nat i).subset fun k hk => ?_
  by_contra hki
  exact hi (eq_of_code_eq k hk i (not_lt.mp hki))

/-! ### The almost disjoint family -/

/-- The `i`-th column of `ℕ × ℕ`, coded in `ℕ`. -/
def col (i : ℕ) : Set ℕ := range (Nat.pair i)

/-- The graph of a function, coded in `ℕ`. -/
def graph (b : ℕ → ℕ) : Set ℕ := range fun k => Nat.pair k (b k)

/-- The family of all columns and of the graphs of members of `B`. -/
def fam (B : Set (ℕ → ℕ)) : Set (Set ℕ) := range col ∪ graph '' B

theorem col_mem_fam (B : Set (ℕ → ℕ)) (i : ℕ) : col i ∈ fam B := Or.inl ⟨i, rfl⟩

theorem graph_mem_fam {B : Set (ℕ → ℕ)} {b : ℕ → ℕ} (hb : b ∈ B) : graph b ∈ fam B :=
  Or.inr ⟨b, hb, rfl⟩

theorem col_injective : Function.Injective col := by
  intro i j hij
  have : Nat.pair i 0 ∈ col j := hij ▸ ⟨0, rfl⟩
  obtain ⟨m, hm⟩ := this
  exact (Nat.pair_eq_pair.mp hm).1.symm

theorem col_ne_graph (i : ℕ) (b : ℕ → ℕ) : col i ≠ graph b := by
  intro h
  have : Nat.pair i (b i + 1) ∈ graph b := h ▸ ⟨b i + 1, rfl⟩
  obtain ⟨k, hk⟩ := this
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk
  omega

theorem graph_injective_of {b b' : ℕ → ℕ} (h : graph b = graph b') : b = b' := by
  funext k
  have : Nat.pair k (b k) ∈ graph b' := h ▸ ⟨k, rfl⟩
  obtain ⟨k', hk'⟩ := this
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk'
  exact h2.symm

theorem infinite_col (i : ℕ) : (col i).Infinite :=
  Set.infinite_range_of_injective fun _ _ h => (Nat.pair_eq_pair.mp h).2

theorem infinite_graph (b : ℕ → ℕ) : (graph b).Infinite :=
  Set.infinite_range_of_injective fun _ _ h => (Nat.pair_eq_pair.mp h).1

theorem finite_inter_col_graph (i : ℕ) (b : ℕ → ℕ) : (col i ∩ graph b).Finite := by
  refine (Set.finite_singleton (Nat.pair i (b i))).subset ?_
  rintro x ⟨⟨m, rfl⟩, k, hk⟩
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk
  simp [h2]

theorem finite_inter_col_col {i j : ℕ} (hij : i ≠ j) : (col i ∩ col j).Finite := by
  refine (Set.finite_empty).subset ?_
  rintro x ⟨⟨m, rfl⟩, m', hm'⟩
  exact hij (Nat.pair_eq_pair.mp hm').1.symm

theorem finite_inter_graph_graph {b b' : ℕ → ℕ} (h : {k | b k = b' k}.Finite) :
    (graph b ∩ graph b').Finite := by
  refine (h.image fun k => Nat.pair k (b k)).subset ?_
  rintro x ⟨⟨k, rfl⟩, k', hk'⟩
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk'
  exact ⟨_, h2.symm, rfl⟩

/-- Under finite pairwise agreement, the family is almost disjoint. -/
theorem fam_pairwise {B : Set (ℕ → ℕ)}
    (hB : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' → {k | b k = b' k}.Finite) :
    (fam B).Pairwise fun A A' => (A ∩ A').Finite := by
  rintro A (⟨i, rfl⟩ | ⟨b, hb, rfl⟩) A' (⟨j, rfl⟩ | ⟨b', hb', rfl⟩) hne
  · exact finite_inter_col_col fun h => hne (h ▸ rfl)
  · exact finite_inter_col_graph i b'
  · rw [inter_comm]; exact finite_inter_col_graph j b
  · exact finite_inter_graph_graph (hB b hb b' hb' fun h => hne (h ▸ rfl))

/-! ### Non-embeddability -/

/-- The point of `ψ(fam B)` attached to the `i`-th column. -/
def colPt (B : Set (ℕ → ℕ)) (i : ℕ) : PsiSpace (fam B) :=
  PsiSpace.point ⟨col i, col_mem_fam B i⟩

/-- **Non-embedding.** If `B` is an unbounded family of monotone functions, then `ψ(fam B)`
embeds in no Hausdorff, first-countable, countably compact space. -/
theorem not_isEmbedding {B : Set (ℕ → ℕ)} (hmono : ∀ b ∈ B, Monotone b) (hunb : IsUnbounded B)
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] [FirstCountableTopology Y]
    [CountablyCompactSpace Y] (e : PsiSpace (fam B) → Y) : ¬ IsEmbedding e := by
  intro he
  -- a convergent subsequence of the column points
  obtain ⟨y, φ, hφ, hlim⟩ := SeqCompactSpace.tendsto_subseq fun i => e (colPt B i)
  obtain ⟨W, hW⟩ := (𝓝 y).exists_antitone_basis
  -- the open sets `O n`
  set O : ℕ → Set Y := fun n => interior (W n) with hO
  have hOopen : ∀ n, IsOpen (O n) := fun n => isOpen_interior
  have hOmem : ∀ n, O n ∈ 𝓝 y := fun n =>
    interior_mem_nhds.mpr (hW.toHasBasis.mem_of_mem trivial)
  -- step 7: tails of the columns along `φ` lie in `O n`
  have key : ∀ n, ∃ N, ∀ k, N ≤ k → ∃ M, ∀ m, M ≤ m →
      e (PsiSpace.nat (Nat.pair (φ k) m)) ∈ O n := by
    intro n
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually (hOmem n))
    refine ⟨N, fun k hk => ?_⟩
    have hopen : IsOpen (e ⁻¹' O n) := (hOopen n).preimage he.continuous
    have hfin := (PsiSpace.isOpen_iff.mp hopen) ⟨col (φ k), col_mem_fam B _⟩ (hN k hk)
    obtain ⟨M, hM⟩ := hfin.bddAbove
    refine ⟨M + 1, fun m hm => ?_⟩
    by_contra hnot
    have hmem : Nat.pair (φ k) m ∈ (col (φ k) \ PsiSpace.nat ⁻¹' (e ⁻¹' O n)) :=
      ⟨⟨m, rfl⟩, hnot⟩
    have := hM hmem
    have h2 := Nat.right_le_pair (φ k) m
    omega
  choose N hN using key
  have key2 : ∀ n k, ∃ M, N n ≤ k → ∀ m, M ≤ m →
      e (PsiSpace.nat (Nat.pair (φ k) m)) ∈ O n := by
    intro n k
    by_cases hk : N n ≤ k
    · obtain ⟨M, hM⟩ := hN n k hk
      exact ⟨M, fun _ => hM⟩
    · exact ⟨0, fun h => absurd h hk⟩
  choose f hf using key2
  -- step 8: the diagonal bound
  set g : ℕ → ℕ := fun k => (Finset.range (k + 1)).sup fun n => f n k with hg
  have hex : ∀ j, ∃ k, j ≤ φ k := fun j => ⟨j, hφ.id_le j⟩
  set κ : ℕ → ℕ := fun j => Nat.find (hex j) with hκ
  have hκspec : ∀ j, j ≤ φ (κ j) := fun j => Nat.find_spec (hex j)
  have hκlarge : ∀ j a, φ a < j → a < κ j := by
    intro j a hj
    by_contra hle
    have := hφ.monotone (not_lt.mp hle)
    have := hκspec j
    omega
  obtain ⟨b, hbB, hb⟩ : ∃ b ∈ B, ∃ᶠ j in atTop, g (κ j) < b j := by
    by_contra hcon
    refine hunb ⟨fun j => g (κ j), fun b hb => ?_⟩
    have h1 : ¬ ∃ᶠ j in atTop, g (κ j) < b j := fun h => hcon ⟨b, hb, h⟩
    rw [Filter.not_frequently] at h1
    exact h1.mono fun j hj => not_lt.mp hj
  have hbm := hmono b hbB
  -- infinitely many good indices
  have good : ∀ n a, ∃ k, a ≤ k ∧ n ≤ k ∧ N n ≤ k ∧ g k < b (φ k) := by
    intro n a
    obtain ⟨j, hj, hjb⟩ := frequently_atTop.mp hb (φ (max a (max n (N n))) + 1)
    have hlt : max a (max n (N n)) < κ j := hκlarge j _ (by omega)
    refine ⟨κ j, ?_, ?_, ?_, ?_⟩
    · exact (le_max_left _ _).trans hlt.le
    · exact ((le_max_left _ _).trans (le_max_right _ _)).trans hlt.le
    · exact ((le_max_right _ _).trans (le_max_right _ _)).trans hlt.le
    · exact hjb.trans_le (hbm (hκspec j))
  -- step 9: the graph point maps to `y`
  let A : fam B := ⟨graph b, graph_mem_fam hbB⟩
  have hclos : ∀ n, e (PsiSpace.point A) ∈ closure (O n) := by
    intro n
    have hcl : PsiSpace.point A ∈ closure (e ⁻¹' O n) := by
      rw [mem_closure_iff_nhds]
      intro t ht
      obtain ⟨F, hF⟩ := PsiSpace.mem_nhds_point_iff.mp ht
      obtain ⟨k, hak, hnk, hNk, hgk⟩ := good n (F.sup id + 1)
      have hfk : f n k ≤ g k :=
        Finset.le_sup (f := fun n => f n k) (Finset.mem_range.mpr (Nat.lt_succ_of_le hnk))
      have hO' := hf n k hNk (b (φ k)) (hfk.trans hgk.le)
      have hx : Nat.pair (φ k) (b (φ k)) ∈ graph b := ⟨φ k, rfl⟩
      have hxk : k ≤ Nat.pair (φ k) (b (φ k)) :=
        (hφ.id_le k).trans (Nat.left_le_pair _ _)
      have hxF : Nat.pair (φ k) (b (φ k)) ∉ F := by
        intro hxF
        have := Finset.le_sup (f := id) hxF
        simp only [id] at this
        omega
      exact ⟨PsiSpace.nat _, hF (PsiSpace.inl_mem_basic_iff.mpr ⟨hx, hxF⟩), hO'⟩
    exact map_mem_closure he.continuous hcl fun x hx => hx
  have hey : e (PsiSpace.point A) = y := by
    by_contra hne
    obtain ⟨P, P', hP, hP', hzP, hyP', hdis⟩ := t2_separation hne
    obtain ⟨n, -, hn⟩ := hW.toHasBasis.mem_iff.mp (hP'.mem_nhds hyP')
    have hsub : O n ⊆ P' := interior_subset.trans hn
    obtain ⟨x, hxP, hxO⟩ := mem_closure_iff_nhds.mp (hclos n) P (hP.mem_nhds hzP)
    exact Set.disjoint_left.mp hdis hxP (hsub hxO)
  -- step 10: a basic neighbourhood of the graph point contradicts the convergence
  obtain ⟨T, hT, hTe⟩ := he.isInducing.isOpen_iff.mp (PsiSpace.isOpen_basic A ∅)
  have hyT : y ∈ T := by
    rw [← hey]
    exact (Set.ext_iff.mp hTe (PsiSpace.point A)).mpr (PsiSpace.mem_basic A ∅)
  obtain ⟨k, hk⟩ := (hlim.eventually (hT.mem_nhds hyT)).exists
  have hmem : colPt B (φ k) ∈ PsiSpace.basic A ∅ := by
    rw [← hTe]; exact hk
  have := PsiSpace.inr_mem_basic_iff.mp hmem
  exact col_ne_graph (φ k) b (congrArg Subtype.val this)

/-! ### The weight -/

/-- A family space of an infinite-size-bounded family has a basis of at most that size. -/
theorem exists_basis_card_le {𝒜 : Set (Set ℕ)} {c : Cardinal.{0}} (hc : ℵ₀ ≤ c)
    (h𝒜 : #𝒜 ≤ c) :
    ∃ 𝔅 : Set (Set (PsiSpace 𝒜)), IsTopologicalBasis 𝔅 ∧ #𝔅 ≤ c := by
  refine ⟨range (fun n : ℕ => ({PsiSpace.nat n} : Set (PsiSpace 𝒜))) ∪
    range (fun p : 𝒜 × Finset ℕ => PsiSpace.basic p.1 p.2), ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨n, rfl⟩ | ⟨p, rfl⟩)
      · exact PsiSpace.isOpen_singleton_nat n
      · exact PsiSpace.isOpen_basic p.1 p.2
    · intro x U hxU hU
      cases x with
      | nat n =>
        exact ⟨{PsiSpace.nat n}, Or.inl ⟨n, rfl⟩, rfl, singleton_subset_iff.mpr hxU⟩
      | point A =>
        obtain ⟨F, hF⟩ := PsiSpace.exists_basic_subset hU hxU
        exact ⟨PsiSpace.basic A F, Or.inr ⟨(A, F), rfl⟩, PsiSpace.mem_basic A F, hF⟩
  · refine (Cardinal.mk_union_le _ _).trans (Cardinal.add_le_of_le hc ?_ ?_)
    · exact Cardinal.mk_range_le.trans (by simpa using hc)
    · refine Cardinal.mk_range_le.trans ?_
      rw [Cardinal.mk_prod, Cardinal.mk_finset_of_infinite]
      simp only [Cardinal.lift_id, Cardinal.mk_nat]
      exact Cardinal.mul_le_of_le hc h𝒜 hc

/-- There is an almost disjoint family on `ℕ` whose Mrówka space has a basis of size at most
`𝔟` and embeds in no Hausdorff, first-countable, countably compact space. -/
theorem exists_mrowka_weight_le_boundingNumber :
    ∃ 𝒜 : Set (Set ℕ), (𝒜.Pairwise fun A A' => (A ∩ A').Finite) ∧
      (∃ 𝔅 : Set (Set (PsiSpace 𝒜)), IsTopologicalBasis 𝔅 ∧ #𝔅 ≤ boundingNumber) ∧
      ∀ (Y : Type) [TopologicalSpace Y] [T2Space Y] [FirstCountableTopology Y]
        [CountablyCompactSpace Y] (e : PsiSpace 𝒜 → Y), ¬ IsEmbedding e := by
  obtain ⟨H, hH, hcH⟩ := exists_unbounded_cardinal_eq
  set B : Set (ℕ → ℕ) := code '' H with hBdef
  have hBun : IsUnbounded B := by
    rintro ⟨g, hg⟩
    refine hH ⟨g, fun h hh => ?_⟩
    exact (hg _ ⟨h, hh, rfl⟩).mono fun x hx => (le_code h x).trans hx
  have hBmono : ∀ b ∈ B, Monotone b := by
    rintro _ ⟨h, -, rfl⟩
    exact (strictMono_code h).monotone
  have hBfin : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' → {k | b k = b' k}.Finite := by
    rintro _ ⟨h, -, rfl⟩ _ ⟨h', -, rfl⟩ hne
    exact finite_agree_code fun heq => hne (heq ▸ rfl)
  have hℵ : ℵ₀ ≤ boundingNumber := aleph0_lt_boundingNumber.le
  have hBcard : #B ≤ boundingNumber := hcH ▸ Cardinal.mk_image_le
  have hfam : #(fam B) ≤ boundingNumber := by
    refine (Cardinal.mk_union_le _ _).trans (Cardinal.add_le_of_le
      hℵ ?_ ?_)
    · exact Cardinal.mk_range_le.trans (by simpa using
        hℵ)
    · exact Cardinal.mk_image_le.trans hBcard
  refine ⟨fam B, fam_pairwise hBfin,
    exists_basis_card_le hℵ hfam, ?_⟩
  intro Y _ _ _ _ e
  exact not_isEmbedding hBmono hBun e

end TopologyByExample.MrowkaBounding

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.NyikosPower
section _Consolidated_018

/-!
# Countable powers of examples for Nyikos's problem

Nyikos's Problem 1 asks for a separable, first countable, countably compact Hausdorff space that is
not compact, in ZFC. We show that the countable power of such a space is again such a space, and is
moreover not weakly locally compact. So an example of either kind gives one that is not weakly
locally compact.

## Main statements

* `TopologyByExample.nyikos_pi_nat`: if `Y` is first countable, separable, Hausdorff, countably
  compact and not compact, then so is `ℕ → Y`, which is moreover not weakly locally compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.

## Tags

Nyikos problem, countable power, countably compact
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample

/-- The countable power of a first countable, separable, countably compact Hausdorff space that is
not compact is again first countable, separable, Hausdorff, countably compact and not compact, and
it is not weakly locally compact. -/
theorem nyikos_pi_nat {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y]
    [SeparableSpace Y] [T2Space Y] [CountablyCompactSpace Y] (h : ¬CompactSpace Y) :
    FirstCountableTopology (ℕ → Y) ∧ SeparableSpace (ℕ → Y) ∧ T2Space (ℕ → Y) ∧
      CountablyCompactSpace (ℕ → Y) ∧ ¬CompactSpace (ℕ → Y) ∧
      ¬WeaklyLocallyCompactSpace (ℕ → Y) :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance,
    compactSpace_pi_nat_iff.not.2 h, weaklyLocallyCompactSpace_pi_nat_iff.not.2 h⟩

end TopologyByExample

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.OnePointTightness
section _Consolidated_019

/-!
# Relative compactness and tightness at infinity

For a space of countable tightness, the new point is countably tight precisely when
relative compactness can be tested on countable subsets. Sequential compactness of the
original noncompact space prevents sequentiality of the compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter OnePoint
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

theorem infty_notMem_closure_image_iff {S : Set X} :
    ∞ ∉ closure (((↑) : X → OnePoint X) '' S) ↔ IsCompact (closure S) := by
  constructor
  · intro h
    have hc := ((isClosed_iff_of_notMem h).mp isClosed_closure).2
    rw [← isOpenEmbedding_coe.isEmbedding.closure_eq_preimage_closure_image] at hc
    exact hc
  · intro h
    have hc := isClosed_image_coe.mpr ⟨isClosed_closure, h⟩
    exact fun hx ↦ infty_notMem_image_coe (closure_minimal (image_mono subset_closure) hc hx)

/-- A compactness test at infinity for the one-point compactification. -/
theorem countablyTightSpace_onePoint_iff [CountablyTightSpace X] :
    CountablyTightSpace (OnePoint X) ↔
    ∀ S : Set X, (∀ C ⊆ S, C.Countable → IsCompact (closure C)) → IsCompact (closure S) := by
  let j : X → OnePoint X := (↑)
  constructor
  · intro h S hS
    apply infty_notMem_closure_image_iff.mp
    intro hx
    obtain ⟨C, hC, hc, hm⟩ := h.out _ _ hx
    have hi : j ⁻¹' C ⊆ S := (preimage_mono hC).trans (preimage_image_eq _ coe_injective).le
    have ht := infty_notMem_closure_image_iff.mpr (hS _ hi (hc.preimage coe_injective))
    apply ht
    rwa [image_preimage_eq_of_subset (hC.trans (image_subset_range _ _))]
  · intro h
    constructor
    intro A x hx
    by_cases ha : x ∈ A
    · exact ⟨{x}, singleton_subset_iff.mpr ha, countable_singleton x, subset_closure rfl⟩
    induction x using OnePoint.rec with
    | coe x =>
      have ht : x ∈ closure (j ⁻¹' A) := by
        rw [← isOpenEmbedding_coe.isOpenMap.preimage_closure_eq_closure_preimage
          continuous_coe]
        exact hx
      obtain ⟨C, hC, hc, hm⟩ := CountablyTightSpace.out _ _ ht
      exact ⟨j '' C, image_subset_iff.mpr hC, hc.image _,
        image_closure_subset_closure_image continuous_coe (mem_image_of_mem _ hm)⟩
    | infty =>
      by_contra! hn
      have ht : IsCompact (closure (j ⁻¹' A)) := by
        apply h
        intro C hC hc
        exact infty_notMem_closure_image_iff.mp (hn _ (image_subset_iff.mpr hC) (hc.image _))
      apply infty_notMem_closure_image_iff.mpr ht
      have hsub : A ⊆ range j := by
        intro z hz
        induction z using OnePoint.rec with
        | coe y => exact mem_range_self y
        | infty => exact (ha hz).elim
      rwa [image_preimage_eq_of_subset hsub]

/-- The old space is sequentially closed but not closed. -/
theorem not_sequentialSpace_onePoint_of_seqCompactSpace [KCSpace X] [SeqCompactSpace X]
    (hn : ¬CompactSpace X) : ¬SequentialSpace (OnePoint X) := by
  intro hs
  have : NoncompactSpace X := not_compactSpace_iff.mp hn
  let j : X → OnePoint X := (↑)
  have hc : IsSeqClosed (range j) := by
    intro u y hu hy
    choose v hv using hu
    obtain ⟨x, -, f, hf, ht⟩ := isSeqCompact_univ (x := v) (fun _ ↦ mem_univ _)
    have h : Tendsto (j ∘ v ∘ f) atTop (𝓝 (j x)) := (continuous_coe.tendsto x).comp ht
    rw [← Function.comp_assoc, show j ∘ v = u from funext hv] at h
    exact ⟨x, (uniqueSequentialLimitsSpace_onePoint_of_kcSpace (X := X)).eq_of_tendsto h
      (hy.comp hf.tendsto_atTop)⟩
  have hx : (∞ : OnePoint X) ∈ closure (range j) := denseRange_coe _
  rw [hc.isClosed.closure_eq] at hx
  exact infty_notMem_range_coe hx

end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.ParticularPointTopologies
section _Consolidated_020

/-!
# Particular point topologies

The *particular point topology* on a set with a chosen point `p` has as open sets the empty set
and the sets containing `p`. Writing `X` for the set of the other points, it is the closed extension
`TopologyByExample.ClosedExtension X` of the discrete space `X`: the new point is `p`, and a set is
open exactly when it is empty or contains `p`, since every trace on `X` is open.

This file proves what the family of particular point topologies needs, for `X` discrete and under
conditions on its size:

* if `X` is discrete with two points, the closed extension is not ultraconnected
  (`TopologyByExample.ClosedExtension.not_ultraconnectedSpace_of_discreteTopology`);
* if `X` is discrete and infinite, the closed extension is not limit point compact
  (`TopologyByExample.ClosedExtension.not_limitPointCompact_of_discreteTopology`);
* if `X` is discrete and uncountable, the closed extension is not Lindelöf
  (`TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology`);
* two results about the family: the closed extension of a discrete space is compact if and only if
  `X` is finite, and each of its closed sets other than the whole space is a discrete subspace.

Hyperconnectedness and scatteredness need nothing new: they are instances of
`TopologyByExample.Operators.ClosedExtension`, for any `X` and for scattered `X` respectively.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

open Set Filter Topology

namespace ClosedExtension

variable {X : Type*} [TopologicalSpace X]

/-! ### Particular point topologies: the closed extension of a discrete space -/

section Discrete

variable [DiscreteTopology X]

/-- If `X` is discrete with at least two points, its closed extension is not ultraconnected: two
distinct points `a`, `b` of `X` are closed in `X`, so their closures there are the disjoint sets
`{a}` and `{b}`. -/
theorem not_ultraconnectedSpace_of_discreteTopology [Nontrivial X] :
    ¬UltraconnectedSpace (ClosedExtension X) := by
  rw [ultraconnectedSpace_iff]
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨z, ha, hb⟩ := h.closure_inter_closure_nonempty a b
  rw [(isClosed_discrete ({a} : Set X)).closure_eq, mem_singleton_iff] at ha
  rw [(isClosed_discrete ({b} : Set X)).closure_eq, mem_singleton_iff] at hb
  exact hab (ha.symm.trans hb)

/-- In the closed extension of a discrete space, the set of points of `X` has no accumulation point:
the new point is isolated, and a point `x` of `X` has the neighbourhood `{x, p}`, whose only point
of `X` is `x`. -/
theorem not_accPt_range_some (z : ClosedExtension X) :
    ¬AccPt z (𝓟 (range (some : X → ClosedExtension X))) := by
  rw [accPt_iff_nhds]
  intro h
  cases z with
  | point =>
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := h {point} (isOpen_singleton_point.mem_nhds rfl)
    exact hne hy
  | coe x =>
    have hU : IsOpen (insert point (some '' {x}) : Set (ClosedExtension X)) :=
      isOpen_insert_point_image (isOpen_discrete _)
    obtain ⟨y, ⟨hyU, x', rfl⟩, hne⟩ := h _ (hU.mem_nhds (mem_insert_of_mem _ ⟨x, rfl, rfl⟩))
    rcases hyU with hy | ⟨x'', rfl, hx⟩
    · exact some_ne_point x' hy
    · exact hne hx.symm

/-- If `X` is discrete and infinite, its closed extension is not limit point compact: the points of
`X` form an infinite set with no accumulation point. -/
theorem not_limitPointCompact_of_discreteTopology [Infinite X] :
    ¬∀ s : Set (ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s) := fun h ↦ by
  obtain ⟨z, hz⟩ := h _ (infinite_range_of_injective some_injective)
  exact not_accPt_range_some z hz

/-- If `X` is discrete and uncountable, its closed extension is not Lindelöf: it would make `X`
Lindelöf, and an uncountable discrete space is not. -/
theorem not_lindelofSpace_of_discreteTopology [Uncountable X] :
    ¬LindelofSpace (ClosedExtension X) := by
  rw [lindelofSpace_iff]
  intro _
  exact not_countable (countable_of_countableExtent (X := X) countableExtent_of_lindelofSpace)

/-- The closed extension of a discrete space is compact if and only if the space is finite. -/
theorem compactSpace_iff_finite : CompactSpace (ClosedExtension X) ↔ Finite X := by
  rw [compactSpace_iff]
  exact ⟨fun _ ↦ finite_of_compact_of_discrete, fun _ ↦ inferInstance⟩

/-- In the closed extension of a discrete space, every closed set other than the whole space is a
discrete subspace: it misses the new point, and each of its points `x` is cut out of it by the open
set `{x, p}`. -/
theorem discreteTopology_of_isClosed {s : Set (ClosedExtension X)} (hs : IsClosed s)
    (hne : s ≠ univ) : DiscreteTopology s := by
  have hp : point ∉ s := fun h ↦ hne (eq_univ_of_isClosed_of_point_mem hs h)
  refine discreteTopology_iff_isOpen_singleton.2 fun ⟨z, hz⟩ ↦ ?_
  cases z with
  | point => exact (hp hz).elim
  | coe x =>
    refine ⟨insert point (some '' {x}), isOpen_insert_point_image (isOpen_discrete _), ?_⟩
    ext ⟨w, hw⟩
    simp only [image_singleton, mem_preimage, mem_insert_iff, mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · rintro (rfl | rfl)
      · exact (hp hw).elim
      · rfl
    · intro h
      exact Or.inr h

end Discrete

end ClosedExtension

end TopologyByExample

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.FamilyMainClosures
section _Consolidated_021

/-!
# Main-property closures for topological families

This file supplies the Lean proofs closing the remaining main-property cells across the
topological families `indiscrete-spaces`, `closed-ray-topologies`, `cocountable-topology`,
`cofinite-topology`, `fortissimo-spaces`, `particular-point-topologies`, `lines-with-origins`,
`right-order-topologies`, and `incidence-spaces`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FamilyMainClosures

/-! ### Helper lemmas -/

/-- An uncountable hereditarily connected space has no countable dispersion set: the complement of
any countable set is uncountable (hence has at least two points) and connected. -/
theorem not_hasCountableDispersionSet_of_hereditarilyConnectedSpace {X : Type*}
    [TopologicalSpace X] [HereditarilyConnectedSpace X] [Uncountable X] :
    ¬ HasCountableDispersionSet X := by
  rintro ⟨D, hD, hDc⟩
  have hUnc : ¬ Dᶜ.Countable := fun hDc' ↦
    not_countable (α := X) <| by
      rw [← countable_univ_iff, ← union_compl_self D]
      exact hD.union hDc'
  have hNontriv : Dᶜ.Nontrivial := by
    by_contra h
    rw [not_nontrivial_iff] at h
    exact hUnc h.countable
  exact hNontriv.not_subsingleton (hDc Dᶜ Subset.rfl (HereditarilyConnectedSpace.isPreconnected Dᶜ))

/-- A linear order with no greatest element in which every countable subset is bounded above is
uncountable. -/
private theorem uncountable_of_noMaxOrder_of_countable_bounded {X : Type*} [LinearOrder X]
    [NoMaxOrder X] (h : ∀ s : Set X, s.Countable → BddAbove s) : Uncountable X := by
  rw [← not_countable_iff]
  intro hC
  obtain ⟨b, hb⟩ := h univ (to_countable univ)
  obtain ⟨y, hy⟩ := exists_gt b
  exact not_lt_of_ge (hb (mem_univ y)) hy

/-! ### Indiscrete spaces -/

/-- The indiscrete real line has no countable dispersion set. -/
theorem indiscreteReals_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet (WithTopology ℝ ⊤) := by
  have hOpenUniv : ∀ U : Set (WithTopology ℝ ⊤), IsOpen U → U.Nonempty → U = univ := by
    intro U hU ⟨x, hx⟩
    have hTop : IsOpen[⊤] (WithTopology.toTopology ⊤ ⁻¹' U) :=
      (WithTopology.isOpen_iff (⊤ : TopologicalSpace ℝ)).1 hU
    rcases (TopologicalSpace.isOpen_top_iff _).1 hTop with hEmpty | hUniv
    · have : x.ofTopology ∈ (∅ : Set ℝ) := hEmpty ▸ hx
      exact this.elim
    · ext y
      have hy : y.ofTopology ∈ WithTopology.toTopology ⊤ ⁻¹' U := hUniv ▸ trivial
      simpa using hy
  have : HereditarilyConnectedSpace (WithTopology ℝ ⊤) :=
    ⟨fun s U V hU hV _ ⟨a, haS, haU⟩ ⟨b, _, hbV⟩ ↦
      ⟨a, haS, hOpenUniv U hU ⟨a, haU⟩ ▸ trivial, hOpenUniv V hV ⟨b, hbV⟩ ▸ trivial⟩⟩
  have : Uncountable (WithTopology ℝ ⊤) :=
    (WithTopology.equiv ℝ ⊤).uncountable_iff.2 inferInstance
  exact not_hasCountableDispersionSet_of_hereditarilyConnectedSpace

/-! ### Closed-ray topologies -/

/-- The closed-ray topology on a linear order with no greatest element in which every countable
subset is bounded above has no countable dispersion set. -/
theorem closedRay_not_hasCountableDispersionSet {X : Type*} [LinearOrder X] [NoMaxOrder X]
    (h : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬ HasCountableDispersionSet (Topology.WithUpperSet X) := by
  have : Uncountable X := uncountable_of_noMaxOrder_of_countable_bounded h
  have : Uncountable (Topology.WithUpperSet X) :=
    (Topology.WithUpperSet.ofUpperSet (α := X)).uncountable_iff.2 inferInstance
  have : HereditarilyConnectedSpace (Topology.WithUpperSet X) :=
    Topology.IsUpperSet.hereditarilyConnectedSpace
  exact not_hasCountableDispersionSet_of_hereditarilyConnectedSpace

/-! ### Cocountable topology -/

/-- The cocountable topology on an uncountable set does not have countable tightness. -/
theorem cocountable_not_countablyTightSpace {X : Type*} [Uncountable X] :
    ¬ CountablyTightSpace (CocountableTopology X) := by
  have : Uncountable (CocountableTopology X) :=
    CocountableTopology.of.uncountable_iff.1 inferInstance
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty (CocountableTopology X))
  have hA : ¬ ({x}ᶜ : Set (CocountableTopology X)).Countable := fun hc ↦
    not_countable (α := CocountableTopology X) <| by
      rw [← countable_univ_iff, ← union_compl_self ({x} : Set _)]
      exact (countable_singleton x).union hc
  have hcl : x ∈ closure ({x}ᶜ : Set (CocountableTopology X)) := by
    have hcl_univ : closure ({x}ᶜ : Set (CocountableTopology X)) = univ := by
      rcases CocountableTopology.isClosed_iff.1 isClosed_closure with h1 | h2
      · exact h1
      · exact (hA (h2.mono subset_closure)).elim
    rw [hcl_univ]
    trivial
  obtain ⟨C, hCA, hCc, hxC⟩ := h.out {x}ᶜ x hcl
  rw [hCc.isClosed_cocountableTopology.closure_eq] at hxC
  exact hCA hxC rfl

/-- The cocountable topology on an uncountable set has no countable dispersion set. -/
theorem cocountable_not_hasCountableDispersionSet {X : Type*} [Uncountable X] :
    ¬ HasCountableDispersionSet (CocountableTopology X) := by
  have : Uncountable (CocountableTopology X) :=
    CocountableTopology.of.uncountable_iff.1 inferInstance
  rintro ⟨D, hD, hDc⟩
  have hUnc : ¬ Dᶜ.Countable := fun hDc' ↦
    not_countable (α := CocountableTopology X) <| by
      rw [← countable_univ_iff, ← union_compl_self D]
      exact hD.union hDc'
  have hNontriv : Dᶜ.Nontrivial := by
    by_contra h
    rw [not_nontrivial_iff] at h
    exact hUnc h.countable
  have hPre : IsPreconnected Dᶜ := by
    intro U V hU hV _ ⟨a, _, haU⟩ ⟨b, _, hbV⟩
    have hUc : Uᶜ.Countable := (CocountableTopology.isOpen_iff.1 hU) ⟨a, haU⟩
    have hVc : Vᶜ.Countable := (CocountableTopology.isOpen_iff.1 hV) ⟨b, hbV⟩
    by_contra hEmpty
    rw [not_nonempty_iff_eq_empty] at hEmpty
    have hSub : Dᶜ ⊆ Uᶜ ∪ Vᶜ := by
      intro z hz
      by_contra hUV
      rw [mem_union, not_or, mem_compl_iff, not_not, mem_compl_iff, not_not] at hUV
      have : z ∈ Dᶜ ∩ (U ∩ V) := ⟨hz, hUV.1, hUV.2⟩
      rw [hEmpty] at this
      exact this
    exact hUnc ((hUc.union hVc).mono hSub)
  exact hNontriv.not_subsingleton (hDc Dᶜ Subset.rfl hPre)

/-! ### Cofinite topology -/

/-- Every cofinite topology is Fréchet-Urysohn. -/
theorem cofinite_frechetUrysohnSpace {X : Type*} :
    FrechetUrysohnSpace (_root_.CofiniteTopology X) := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ hxA, tendsto_const_nhds⟩
  · have hInf : A.Infinite := by
      intro hFin
      have hCl : IsClosed A := _root_.CofiniteTopology.isClosed_iff.2 (Or.inr hFin)
      rw [hCl.closure_eq] at hx
      exact hxA hx
    have : Infinite A := hInf.to_subtype
    let u : ℕ → _root_.CofiniteTopology X := fun n ↦ (Infinite.natEmbedding A n).val
    refine ⟨u, fun n ↦ (Infinite.natEmbedding A n).property, ?_⟩
    exact TopologyByExample.CofiniteTopology.tendsto_of_injective
      (Subtype.val_injective.comp (Infinite.natEmbedding A).injective) x

/-- The cofinite topology on an infinite set does not have unique sequential limits. -/
theorem cofinite_not_uniqueSequentialLimitsSpace {X : Type*} [Infinite X] :
    ¬ UniqueSequentialLimitsSpace (_root_.CofiniteTopology X) := by
  have : Infinite (_root_.CofiniteTopology X) :=
    (_root_.CofiniteTopology.of (X := X)).infinite_iff.1 inferInstance
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne (_root_.CofiniteTopology X)
  let u : ℕ → _root_.CofiniteTopology X := Infinite.natEmbedding _
  have hu : Function.Injective u := (Infinite.natEmbedding _).injective
  exact hab (h.eq_of_tendsto
    (TopologyByExample.CofiniteTopology.tendsto_of_injective hu a)
    (TopologyByExample.CofiniteTopology.tendsto_of_injective hu b))

/-- The cofinite topology on an uncountable set has no countable dispersion set. -/
theorem cofinite_not_hasCountableDispersionSet {X : Type*} [Uncountable X] :
    ¬ HasCountableDispersionSet (_root_.CofiniteTopology X) := by
  have : Uncountable (_root_.CofiniteTopology X) :=
    (_root_.CofiniteTopology.of (X := X)).uncountable_iff.1 inferInstance
  rintro ⟨D, hD, hDc⟩
  have hUnc : ¬ Dᶜ.Countable := fun hDc' ↦
    not_countable (α := _root_.CofiniteTopology X) <| by
      rw [← countable_univ_iff, ← union_compl_self D]
      exact hD.union hDc'
  have hNontriv : Dᶜ.Nontrivial := by
    by_contra h
    rw [not_nontrivial_iff] at h
    exact hUnc h.countable
  have hPre : IsPreconnected Dᶜ := by
    intro U V hU hV _ ⟨a, _, haU⟩ ⟨b, _, hbV⟩
    have hUc : Uᶜ.Countable := (_root_.CofiniteTopology.isOpen_iff.1 hU ⟨a, haU⟩).countable
    have hVc : Vᶜ.Countable := (_root_.CofiniteTopology.isOpen_iff.1 hV ⟨b, hbV⟩).countable
    by_contra hEmpty
    rw [not_nonempty_iff_eq_empty] at hEmpty
    have hSub : Dᶜ ⊆ Uᶜ ∪ Vᶜ := by
      intro z hz
      by_contra hUV
      rw [mem_union, not_or, mem_compl_iff, not_not, mem_compl_iff, not_not] at hUV
      have : z ∈ Dᶜ ∩ (U ∩ V) := ⟨hz, hUV.1, hUV.2⟩
      rw [hEmpty] at this
      exact this
    exact hUnc ((hUc.union hVc).mono hSub)
  exact hNontriv.not_subsingleton (hDc Dᶜ Subset.rfl hPre)

/-! ### Fortissimo spaces -/

/-- The fortissimo space on an uncountable set does not have countable tightness. -/
theorem fortissimo_not_countablyTightSpace {X : Type*} [Uncountable X] :
    ¬ CountablyTightSpace (Fortissimo X) := by
  intro h
  let A : Set (Fortissimo X) := range (Fortissimo.some : X → Fortissimo X)
  have hcl : (Fortissimo.point : Fortissimo X) ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro U hU
    have hUc : (Fortissimo.some ⁻¹' U)ᶜ.Countable := (Fortissimo.mem_nhds_point_iff.1 hU).2
    by_contra hDisj
    rw [not_nonempty_iff_eq_empty] at hDisj
    have hEmpty : Fortissimo.some ⁻¹' U = ∅ := by
      ext x
      simp only [mem_preimage, mem_empty_iff_false, iff_false]
      intro hxu
      have : (Fortissimo.some x) ∈ U ∩ A := ⟨hxu, ⟨x, rfl⟩⟩
      rw [hDisj] at this
      exact this
    rw [hEmpty, compl_empty, countable_univ_iff] at hUc
    exact not_countable (α := X) hUc
  obtain ⟨C, hCA, hCc, hpC⟩ := h.out A Fortissimo.point hcl
  have hpNotMem : Fortissimo.point ∉ C := fun hp ↦ by
    obtain ⟨x, hx⟩ := hCA hp
    exact Fortissimo.some_ne_point x hx
  have hCcl : IsClosed C := Fortissimo.isClosed_iff.2 fun _ ↦ hCc.preimage Fortissimo.some_injective
  rw [hCcl.closure_eq] at hpC
  exact hpNotMem hpC

/-! ### Particular point topologies -/

/-- Every particular point topology is anticompact. -/
theorem particularPoint_anticompactSpace {X : Type*} [TopologicalSpace X] [DiscreteTopology X] :
    AnticompactSpace (ClosedExtension X) := by
  refine ⟨fun K hK ↦ ?_⟩
  let U : Option X → Set (ClosedExtension X) := fun i ↦
    match i with
    | none => {ClosedExtension.point}
    | some x => insert ClosedExtension.point (ClosedExtension.some '' {x})
  have hUopen : ∀ i, IsOpen (U i) := by
    intro i
    cases i with
    | none => exact ClosedExtension.isOpen_singleton_point
    | some x => exact ClosedExtension.isOpen_insert_point_image (isOpen_discrete _)
  have hCov : K ⊆ ⋃ i, U i := by
    intro z _
    cases z with
    | point => exact mem_iUnion.2 ⟨none, rfl⟩
    | coe x => exact mem_iUnion.2 ⟨some x, Or.inr ⟨x, rfl, rfl⟩⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U hUopen hCov
  refine (s.finite_toSet.biUnion fun i _ ↦ ?_).subset hs
  cases i with
  | none => exact finite_singleton _
  | some x => exact ((finite_singleton x).image _).insert _

/-! ### Lines with origins -/

/-- Every line with origins has a countable dispersion set, namely the nonzero rationals. -/
theorem lineWithOrigins_hasCountableDispersionSet {I : Type*} :
    HasCountableDispersionSet (LineWithOrigins I) := by
  have hEqOfProj : ∀ {z₁ z₂ : LineWithOrigins I},
      WithOrigins.proj z₁ = WithOrigins.proj z₂ → WithOrigins.proj z₁ ≠ 0 → z₁ = z₂ := by
    intro z₁ z₂ hEq hne
    obtain ⟨x₁, i₁, rfl⟩ := WithOrigins.exists_mk z₁
    obtain ⟨x₂, i₂, rfl⟩ := WithOrigins.exists_mk z₂
    simp only [WithOrigins.proj_mk] at hEq hne
    subst hEq
    exact WithOrigins.mk_eq_mk_of_ne hne i₁ i₂
  have hOrigOfProj : ∀ {z : LineWithOrigins I},
      WithOrigins.proj z = 0 → ∃ i : I, z = WithOrigins.origin i := by
    intro z hz
    obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
    simp only [WithOrigins.proj_mk] at hz
    subst hz
    exact ⟨i, rfl⟩
  let D : Set (LineWithOrigins I) :=
    {z | ∃ q : ℚ, q ≠ 0 ∧ WithOrigins.proj z = (q : ℝ)}
  refine ⟨D, ?_, ?_⟩
  · rw [← countable_coe_iff]
    let g : D → ℚ := fun z ↦ z.property.choose
    have hg : Function.Injective g := by
      intro z₁ z₂ hEq
      apply Subtype.ext
      have h1 := z₁.property.choose_spec
      have h2 := z₂.property.choose_spec
      have hProj : WithOrigins.proj z₁.val = WithOrigins.proj z₂.val := by
        rw [h1.2, h2.2]
        exact congrArg ((↑) : ℚ → ℝ) hEq
      have hne : WithOrigins.proj z₁.val ≠ 0 := by
        rw [h1.2]
        exact Rat.cast_ne_zero.2 h1.1
      exact hEqOfProj hProj hne
    exact hg.countable
  · intro S hSD hS u hu v hv
    have hProjEq : ∀ a ∈ S, ∀ b ∈ S, WithOrigins.proj a = WithOrigins.proj b := by
      intro a ha b hb
      by_contra hne
      have hConn : IsPreconnected (WithOrigins.proj '' S) :=
        hS.image WithOrigins.proj WithOrigins.continuous_proj.continuousOn
      have hRat : ∀ x y : ℝ, x < y → ∃ q : ℚ, q ≠ 0 ∧ x < (q : ℝ) ∧ (q : ℝ) < y := by
        intro x y hxy
        by_cases hy : 0 < y
        · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (max_lt hxy hy)
          refine ⟨q, ?_, (le_max_left x 0).trans_lt hq1, hq2⟩
          intro hq0
          have : (0 : ℝ) < (q : ℝ) := (le_max_right x 0).trans_lt hq1
          rw [hq0, Rat.cast_zero] at this
          exact lt_irrefl 0 this
        · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hxy
          refine ⟨q, ?_, hq1, hq2⟩
          intro hq0
          rw [hq0, Rat.cast_zero] at hq2
          exact hy hq2
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · obtain ⟨q, hq0, hq1, hq2⟩ := hRat _ _ hlt
        have hmem : (q : ℝ) ∈ WithOrigins.proj '' S :=
          hConn.ordConnected.out (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
            ⟨hq1.le, hq2.le⟩
        obtain ⟨w, hwS, hwq⟩ := hmem
        exact hSD hwS ⟨q, hq0, hwq⟩
      · obtain ⟨q, hq0, hq1, hq2⟩ := hRat _ _ hgt
        have hmem : (q : ℝ) ∈ WithOrigins.proj '' S :=
          hConn.ordConnected.out (mem_image_of_mem _ hb) (mem_image_of_mem _ ha)
            ⟨hq1.le, hq2.le⟩
        obtain ⟨w, hwS, hwq⟩ := hmem
        exact hSD hwS ⟨q, hq0, hwq⟩
    have huv := hProjEq u hu v hv
    by_cases hu0 : WithOrigins.proj u = 0
    · have hv0 : WithOrigins.proj v = 0 := huv.symm.trans hu0
      obtain ⟨i, rfl⟩ := hOrigOfProj hu0
      obtain ⟨j, rfl⟩ := hOrigOfProj hv0
      by_contra hij
      have hij' : i ≠ j := fun h ↦ hij (congrArg WithOrigins.origin h)
      let U : Set (LineWithOrigins I) := range (WithOrigins.chart i)
      let V : Set (LineWithOrigins I) := ⋃ k ∈ ({i}ᶜ : Set I), range (WithOrigins.chart k)
      have hUopen : IsOpen U := (WithOrigins.isOpenEmbedding_chart i).isOpen_range
      have hVopen : IsOpen V := isOpen_biUnion fun k _ ↦
        (WithOrigins.isOpenEmbedding_chart k).isOpen_range
      have hCov : S ⊆ U ∪ V := by
        intro w hw
        have hw0 : WithOrigins.proj w = 0 := (hProjEq w hw _ hu).trans hu0
        obtain ⟨k, rfl⟩ := hOrigOfProj hw0
        by_cases hk : k = i
        · exact Or.inl ⟨0, hk ▸ rfl⟩
        · exact Or.inr (mem_biUnion hk ⟨0, rfl⟩)
      have hSu : (S ∩ U).Nonempty := ⟨WithOrigins.origin i, hu, ⟨0, rfl⟩⟩
      have hSv : (S ∩ V).Nonempty := ⟨WithOrigins.origin j, hv, mem_biUnion hij'.symm ⟨0, rfl⟩⟩
      obtain ⟨w, hwS, ⟨x, hxw⟩, hwV⟩ := hS U V hUopen hVopen hCov hSu hSv
      obtain ⟨k, hki, y, hyw⟩ := mem_iUnion₂.1 hwV
      have hw0 : WithOrigins.proj w = 0 := (hProjEq w hwS _ hu).trans hu0
      have hx0 : x = 0 := by
        have := congrArg WithOrigins.proj hxw
        simpa [WithOrigins.chart_apply, WithOrigins.proj_mk, hw0] using this
      have hy0 : y = 0 := by
        have := congrArg WithOrigins.proj hyw
        simpa [WithOrigins.chart_apply, WithOrigins.proj_mk, hw0] using this
      subst hx0; subst hy0
      exact hki (WithOrigins.origin_injective (hyw.trans hxw.symm))
    · exact hEqOfProj huv hu0

/-! ### Right order topologies -/

/-- Every right order topology on a linear order is coherent: saturated sets are upper sets, which
form a chain under inclusion, so the intersection of two compact saturated sets is one of them. -/
theorem rightOrder_coherentSpace {X : Type*} [LinearOrder X] :
    CoherentSpace (Topology.WithUpper X) := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
  have hUpper : ∀ K : Set (Topology.WithUpper X), IsSaturated K → IsUpperSet K := by
    intro K hSK a b hab ha
    rw [← hSK]
    exact mem_saturation_iff.2 ⟨a, ha,
      specLE_iff_specializes.2 (Topology.IsUpper.specializes_iff.2 hab)⟩
  have hU₁ : IsUpperSet K₁ := hUpper K₁ hS₁
  have hU₂ : IsUpperSet K₂ := hUpper K₂ hS₂
  by_cases hSub : K₁ ⊆ K₂
  · rwa [inter_eq_left.2 hSub]
  · obtain ⟨a, ha₁, ha₂⟩ := not_subset.1 hSub
    have hSub₂ : K₂ ⊆ K₁ := fun b hb₂ ↦ by
      rcases le_total a b with hab | hba
      · exact hU₁ hab ha₁
      · exact (ha₂ (hU₂ hba hb₂)).elim
    rwa [inter_eq_right.2 hSub₂]

/-- Every right order topology on a linear order is locally compact. -/
theorem rightOrder_locallyCompactSpace {X : Type*} [LinearOrder X] :
    LocallyCompactSpace (Topology.WithUpper X) := by
  refine ⟨fun x s hs ↦ ?_⟩
  rcases Topology.IsUpper.exists_Ioi_subset_of_mem_nhds hs with ⟨a, hax, haU⟩ | rfl
  · by_cases hMid : ∃ b : Topology.WithUpper X, a < b ∧ b < x
    · obtain ⟨b, hab, hbx⟩ := hMid
      refine ⟨Ici b, Filter.mem_of_superset (isOpen_Ioi.mem_nhds hbx) Ioi_subset_Ici_self,
        (Ici_subset_Ioi.2 hab).trans haU, Topology.IsUpper.isCompact_Ici b⟩
    · push Not at hMid
      have hEq : Ioi a = Ici x := by
        ext y
        simp only [mem_Ioi, mem_Ici]
        constructor
        · intro hay
          by_contra hyx
          exact not_lt_of_ge (hMid y hay) (not_le.1 hyx)
        · exact lt_of_lt_of_le hax
      refine ⟨Ici x, hEq ▸ isOpen_Ioi.mem_nhds hax, hEq ▸ haU, Topology.IsUpper.isCompact_Ici x⟩
  · by_cases hBot : IsBot x
    · have hEq : Ici x = univ := eq_univ_of_forall fun y ↦ hBot y
      exact ⟨Ici x, hEq ▸ Filter.univ_mem, subset_univ _, Topology.IsUpper.isCompact_Ici x⟩
    · rw [IsBot] at hBot
      push Not at hBot
      obtain ⟨a, hax⟩ := hBot
      exact ⟨Ici a, Filter.mem_of_superset (isOpen_Ioi.mem_nhds hax) Ioi_subset_Ici_self,
        subset_univ _, Topology.IsUpper.isCompact_Ici a⟩

/-- The right order topology on a linear order with no greatest element in which every countable
subset is bounded above has no countable dispersion set. -/
theorem rightOrder_not_hasCountableDispersionSet {X : Type*} [LinearOrder X] [NoMaxOrder X]
    (h : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬ HasCountableDispersionSet (Topology.WithUpper X) := by
  have : Uncountable X := uncountable_of_noMaxOrder_of_countable_bounded h
  have : Uncountable (Topology.WithUpper X) :=
    (Topology.WithUpper.ofUpper (α := X)).uncountable_iff.2 inferInstance
  have : HereditarilyConnectedSpace (Topology.WithUpper X) :=
    Topology.IsUpper.hereditarilyConnectedSpace
  exact not_hasCountableDispersionSet_of_hereditarilyConnectedSpace

/-- The right order topology on `ℝ` has no countable dispersion set. -/
theorem rightOrderReals_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet (Topology.WithUpper ℝ) := by
  have : Uncountable (Topology.WithUpper ℝ) :=
    (Topology.WithUpper.ofUpper (α := ℝ)).uncountable_iff.2 inferInstance
  have : HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
    Topology.IsUpper.hereditarilyConnectedSpace
  exact not_hasCountableDispersionSet_of_hereditarilyConnectedSpace

/-- The right order topology on `[0, 1]` has no countable dispersion set. -/
theorem rightOrderUnitInterval_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have : Uncountable (Icc (0 : ℝ) 1) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
    exact Cardinal.aleph0_lt_continuum
  have : Uncountable (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
    (Topology.WithUpper.ofUpper (α := Icc (0 : ℝ) 1)).uncountable_iff.2 inferInstance
  have : HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
    Topology.IsUpper.hereditarilyConnectedSpace
  exact not_hasCountableDispersionSet_of_hereditarilyConnectedSpace

/-- The right order topology on `ℕᵒᵈ` is anticompact: every nonempty compact subset has a least
element `m`, so lies inside the finite closed ray `[m, →)`. -/
theorem rightOrderReverseNaturals_anticompactSpace :
    AnticompactSpace (Topology.WithUpper ℕᵒᵈ) := by
  refine ⟨fun K hK ↦ ?_⟩
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact finite_empty
  · have hMin : ∃ m ∈ K, ∀ x ∈ K, m ≤ x := by
      by_contra hNoMin
      push Not at hNoMin
      have hCov : K ⊆ ⋃ a : K, Ioi (a : Topology.WithUpper ℕᵒᵈ) := by
        intro x hx
        obtain ⟨a, haK, hax⟩ := hNoMin x hx
        exact mem_iUnion.2 ⟨⟨a, haK⟩, hax⟩
      obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun a : K ↦ Ioi (a : Topology.WithUpper ℕᵒᵈ))
        (fun _ ↦ isOpen_Ioi) hCov
      rcases s.eq_empty_or_nonempty with rfl | hsne
      · obtain ⟨x, hx⟩ := hne
        have := hs hx
        simp at this
      · obtain ⟨m, hm, hmin⟩ := s.exists_min_image (fun a : K ↦ (a : Topology.WithUpper ℕᵒᵈ)) hsne
        obtain ⟨a, ha, hma⟩ := mem_iUnion₂.1 (hs m.property)
        exact not_lt_of_ge (hmin a ha) hma
    obtain ⟨m, _, hm⟩ := hMin
    have hSub : K ⊆ Ici m := fun x hx ↦ hm x hx
    have hFin : (Ici m : Set (Topology.WithUpper ℕᵒᵈ)).Finite := by
      let n : ℕ := OrderDual.ofDual (Topology.WithUpper.ofUpper m)
      have hImg : (Ici m : Set (Topology.WithUpper ℕᵒᵈ)) ⊆
          (fun k : ℕ ↦ Topology.WithUpper.toUpper (OrderDual.toDual k)) '' Iic n := by
        intro x hx
        refine ⟨OrderDual.ofDual (Topology.WithUpper.ofUpper x), ?_, by simp⟩
        exact hx
      exact (finite_Iic n).image _ |>.subset hImg
    exact hFin.subset hSub

/-! ### Incidence spaces -/

private theorem incidence_block_inf {G : Type*} [Group G] {S : Set G}
    (h : Spaces.Incidence.Labels S) (i : G) : (Spaces.Incidence.block S i).Infinite := by
  intro hf
  apply h.infinite
  exact (hf.image (fun x ↦ i⁻¹ * x.val)).subset fun x hx ↦
    ⟨⟨i * x⟩, by simpa [Spaces.Incidence.block] using hx, by simp⟩

private theorem incidence_block_inter {G : Type*} [Group G] {S : Set G}
    (h : Spaces.Incidence.Labels S) (hc : Spaces.Incidence.FC G) {i j : G} (hne : i ≠ j) :
    (Spaces.Incidence.block S i ∩ Spaces.Incidence.block S j).Finite := by
  let d := j⁻¹ * i
  have hd : d ≠ 1 := by simp [d, inv_mul_eq_one, Ne.symm hne]
  have hf : (⋃ e ∈ range (fun x : G ↦ x⁻¹ * d * x), Spaces.Incidence.pairs S e).Finite := by
    apply (hc d).biUnion
    rintro _ ⟨x, rfl⟩
    apply h.finite
    intro he
    apply hd
    have := congrArg (fun t ↦ x * t * x⁻¹) he
    simpa [mul_assoc] using this
  apply (hf.image (fun x ↦ (⟨i * x⟩ : Spaces.Incidence.Point S))).subset
  rintro x ⟨hi, hj⟩
  let u := i⁻¹ * x.val
  refine ⟨u, mem_iUnion₂.mpr ⟨u⁻¹ * d * u, mem_range_self u, hi, ?_⟩, ?_⟩
  · change j⁻¹ * x.val ∈ S at hj
    rw [← mul_assoc, mul_inv_cancel_left]
    simpa [u, d, mul_assoc] using hj
  · simp [u]

/-- Every incidence space in the family is second countable: every nonempty open set is the
complement of finitely many blocks together with finitely many points, and the group is countable,
so the topology itself is countable. -/
theorem incidence_secondCountableTopology {M : Spaces.Incidence.Model} :
    SecondCountableTopology M.X := by
  classical
  let f : Finset M.G × Finset M.X → Set M.X := fun p ↦
    ((⋃ i ∈ p.1, Spaces.Incidence.block M.S i) ∪ (p.2 : Set M.X))ᶜ
  have hSub : {U : Set M.X | IsOpen U} ⊆ insert ∅ (range f) := by
    intro U hU
    rcases U.eq_empty_or_nonempty with rfl | hne
    · exact mem_insert _ _
    · right
      obtain ⟨hSmall, hBlock⟩ := Spaces.Incidence.isOpen_iff.1 hU
      obtain ⟨I, hIfin, hFfin⟩ := hSmall hne
      let I₀ : Set M.G := {i ∈ I | Disjoint (Spaces.Incidence.block M.S i) U}
      let I₁ : Set M.G := {i ∈ I | (Spaces.Incidence.block M.S i ∩ U).Nonempty}
      have hI₀fin : I₀.Finite := hIfin.subset fun _ h ↦ h.1
      have hI₁fin : I₁.Finite := hIfin.subset fun _ h ↦ h.1
      let F' : Set M.X :=
        (Uᶜ \ ⋃ i ∈ I, Spaces.Incidence.block M.S i) ∪
          ⋃ i ∈ I₁, (Spaces.Incidence.block M.S i \ U)
      have hF'fin : F'.Finite := by
        refine hFfin.union (hI₁fin.biUnion fun i hi ↦ ?_)
        obtain ⟨x, hxB, hxU⟩ := hi.2
        exact hBlock i x hxU hxB
      refine ⟨(hI₀fin.toFinset, hF'fin.toFinset), ?_⟩
      change ((⋃ i ∈ hI₀fin.toFinset, Spaces.Incidence.block M.S i) ∪
        (hF'fin.toFinset : Set M.X))ᶜ = U
      rw [← compl_compl U]
      congr 1
      ext z
      simp only [Finset.mem_coe, Finite.mem_toFinset, mem_union, mem_iUnion, mem_compl_iff]
      constructor
      · rintro (⟨i, hi₀, hzB⟩ | hzF')
        · exact disjoint_left.1 hi₀.2 hzB
        · rcases hzF' with ⟨hzU, _⟩ | hzB'
          · exact hzU
          · obtain ⟨i, _, _, hzU⟩ := mem_iUnion₂.1 hzB'
            exact hzU
      · intro hzU
        by_cases hMem : z ∈ ⋃ i ∈ I, Spaces.Incidence.block M.S i
        · obtain ⟨i, hiI, hzB⟩ := mem_iUnion₂.1 hMem
          by_cases hDisj : Disjoint (Spaces.Incidence.block M.S i) U
          · exact Or.inl ⟨i, ⟨hiI, hDisj⟩, hzB⟩
          · rw [Set.not_disjoint_iff_nonempty_inter] at hDisj
            exact Or.inr (Or.inr (mem_iUnion₂.2 ⟨i, ⟨hiI, hDisj⟩, hzB, hzU⟩))
        · exact Or.inr (Or.inl ⟨hzU, hMem⟩)
  have hCount : ({U : Set M.X | IsOpen U}).Countable :=
    ((countable_range f).insert ∅).mono hSub
  exact isTopologicalBasis_opens.secondCountableTopology hCount

/-- No incidence space in the family is biconnected: it can be partitioned into two disjoint
non-small subsets, both of which are infinite and connected. -/
theorem incidence_not_biconnectedSpace {M : Spaces.Incidence.Model} :
    ¬ BiconnectedSpace M.X := by
  classical
  intro hB
  let : Encodable M.G := Encodable.ofCountable M.G
  let e : ℕ ≃ M.G := (Denumerable.ofEncodableOfInfinite M.G).eqv.symm
  have hStep : ∀ n : ℕ,
      ∃ p : M.X × M.X, p.1 ≠ p.2 ∧
        p.1 ∈ Spaces.Incidence.block M.S (e n) \
          ⋃ k < n, Spaces.Incidence.block M.S (e k) ∧
        p.2 ∈ Spaces.Incidence.block M.S (e n) \
          ⋃ k < n, Spaces.Incidence.block M.S (e k) := by
    intro n
    have hFin : (Spaces.Incidence.block M.S (e n) ∩
        ⋃ k < n, Spaces.Incidence.block M.S (e k)).Finite := by
      rw [inter_iUnion₂]
      exact (finite_lt_nat n).biUnion fun k hk ↦
        incidence_block_inter M.labels M.fc (e.injective.ne (ne_of_gt hk))
    have hInf : (Spaces.Incidence.block M.S (e n) \
        ⋃ k < n, Spaces.Incidence.block M.S (e k)).Infinite := by
      have hEq : Spaces.Incidence.block M.S (e n) \
          ⋃ k < n, Spaces.Incidence.block M.S (e k) =
          Spaces.Incidence.block M.S (e n) \
          (Spaces.Incidence.block M.S (e n) ∩ ⋃ k < n, Spaces.Incidence.block M.S (e k)) := by
        ext x; simp
      rw [hEq]
      exact (incidence_block_inf M.labels (e n)).sdiff hFin
    obtain ⟨x, hx⟩ := hInf.nonempty
    obtain ⟨y, hy, hyx⟩ := (hInf.sdiff (finite_singleton x)).nonempty
    exact ⟨(x, y), Ne.symm hyx, hx, hy⟩
  choose p hpNe hp1 hp2 using hStep
  let a : ℕ → M.X := fun n ↦ (p n).1
  let b : ℕ → M.X := fun n ↦ (p n).2
  have haInj : Function.Injective a := by
    intro m n hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hm : a n ∈ Spaces.Incidence.block M.S (e m) := hmn ▸ (hp1 m).1
      exact (hp1 n).2 (mem_iUnion₂.2 ⟨m, hlt, hm⟩)
    · have hn : a m ∈ Spaces.Incidence.block M.S (e n) := hmn.symm ▸ (hp1 n).1
      exact (hp1 m).2 (mem_iUnion₂.2 ⟨n, hgt, hn⟩)
  have hbInj : Function.Injective b := by
    intro m n hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hm : b n ∈ Spaces.Incidence.block M.S (e m) := hmn ▸ (hp2 m).1
      exact (hp2 n).2 (mem_iUnion₂.2 ⟨m, hlt, hm⟩)
    · have hn : b m ∈ Spaces.Incidence.block M.S (e n) := hmn.symm ▸ (hp2 n).1
      exact (hp2 m).2 (mem_iUnion₂.2 ⟨n, hgt, hn⟩)
  have hDisj : Disjoint (range a) (range b) := by
    rw [disjoint_left]
    rintro _ ⟨m, rfl⟩ ⟨n, hmn⟩
    rcases lt_trichotomy m n with hlt | rfl | hgt
    · have hm : b n ∈ Spaces.Incidence.block M.S (e m) := hmn.symm ▸ (hp1 m).1
      exact (hp2 n).2 (mem_iUnion₂.2 ⟨m, hlt, hm⟩)
    · exact hpNe m hmn.symm
    · have hn : a m ∈ Spaces.Incidence.block M.S (e n) := hmn ▸ (hp2 n).1
      exact (hp1 m).2 (mem_iUnion₂.2 ⟨n, hgt, hn⟩)
  let s : Set M.X := range a
  let t : Set M.X := sᶜ
  have hNotSmall : ∀ (f : ℕ → M.X), Function.Injective f →
      (∀ n, f n ∉ ⋃ k < n, Spaces.Incidence.block M.S (e k)) →
      ∀ A : Set M.X, range f ⊆ A → ¬ Spaces.Incidence.Small A := by
    rintro f hfInj hfOut A hSub ⟨I, hIfin, hFfin⟩
    let J : Finset ℕ := hIfin.toFinset.image e.symm
    let N : ℕ := J.sup id + 1
    have hTail : (fun n : ℕ ↦ f (n + N)) '' univ ⊆
        A \ ⋃ i ∈ I, Spaces.Incidence.block M.S i := by
      rintro _ ⟨n, -, rfl⟩
      refine ⟨hSub ⟨n + N, rfl⟩, ?_⟩
      intro hMem
      obtain ⟨i, hiI, hiB⟩ := mem_iUnion₂.1 hMem
      have hkMem : e.symm i ∈ J :=
        Finset.mem_image.2 ⟨i, hIfin.mem_toFinset.2 hiI, rfl⟩
      have hkLt : e.symm i < n + N := by
        have hle : e.symm i ≤ J.sup id := Finset.le_sup (f := id) hkMem
        omega
      exact hfOut (n + N) (mem_iUnion₂.2 ⟨e.symm i, hkLt, by simpa using hiB⟩)
    have hInfTail : ((fun n : ℕ ↦ f (n + N)) '' univ).Infinite :=
      infinite_univ.image
        (hfInj.comp (add_left_injective N)).injOn
    exact hInfTail (hFfin.subset hTail)
  have hsNotSmall : ¬ Spaces.Incidence.Small s :=
    hNotSmall a haInj (fun n ↦ (hp1 n).2) s Subset.rfl
  have htNotSmall : ¬ Spaces.Incidence.Small t :=
    hNotSmall b hbInj (fun n ↦ (hp2 n).2) t (disjoint_right.1 hDisj)
  have hPreOfNotSmall : ∀ A : Set M.X, ¬ Spaces.Incidence.Small A → IsPreconnected A := by
    intro A hA U V hU hV _ ⟨x, _, hxU⟩ ⟨y, _, hyV⟩
    by_contra hEmpty
    rw [not_nonempty_iff_eq_empty] at hEmpty
    obtain ⟨I₁, hI₁, hF₁⟩ := (Spaces.Incidence.isOpen_iff.1 hU).1 ⟨x, hxU⟩
    obtain ⟨I₂, hI₂, hF₂⟩ := (Spaces.Incidence.isOpen_iff.1 hV).1 ⟨y, hyV⟩
    apply hA
    refine ⟨I₁ ∪ I₂, hI₁.union hI₂, (hF₁.union hF₂).subset ?_⟩
    rintro z ⟨hzA, hzB⟩
    have hzUV : z ∈ Uᶜ ∪ Vᶜ := by
      by_contra h
      rw [mem_union, not_or, mem_compl_iff, not_not, mem_compl_iff, not_not] at h
      have : z ∈ A ∩ (U ∩ V) := ⟨hzA, h.1, h.2⟩
      rw [hEmpty] at this
      exact this
    rcases hzUV with hzU | hzV
    · exact Or.inl ⟨hzU, fun h ↦ hzB (biUnion_mono subset_union_left (fun _ _ ↦ Subset.rfl) h)⟩
    · exact Or.inr ⟨hzV, fun h ↦ hzB (biUnion_mono subset_union_right (fun _ _ ↦ Subset.rfl) h)⟩
  rcases hB.partition_subsingleton s t (hPreOfNotSmall s hsNotSmall)
      (hPreOfNotSmall t htNotSmall) disjoint_compl_right (union_compl_self s) with hsSub | htSub
  · exact hsNotSmall ⟨∅, finite_empty, hsSub.finite.subset sdiff_subset⟩
  · exact htNotSmall ⟨∅, finite_empty, htSub.finite.subset sdiff_subset⟩

end TopologyByExample.FamilyMainClosures

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.PartitionTopology
section _Consolidated_022

/-!
# Arbitrary partition topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.PartitionTopology
variable {X I : Type*}

/-- The partition topology whose blocks are the fibres of a map. -/
@[instance_reducible]
def topology (f : X → I) : TopologicalSpace X := .induced f ⊥

/-- Open sets are exactly unions of whole fibres. -/
theorem isOpen_iff (f : X → I) (s : Set X) :
    IsOpen[topology f] s ↔ ∀ x y, f x = f y → x ∈ s → y ∈ s := by
  constructor
  · rintro ⟨t, _, rfl⟩ x y h hx
    simpa only [mem_preimage, ← h] using hx
  · intro h
    refine ⟨f '' s, trivial, ?_⟩
    ext x
    exact ⟨fun ⟨y, hy, he⟩ ↦ h y x he hy, fun hx ↦ ⟨x, hx, rfl⟩⟩

/-- Every open set in a partition topology is closed. -/
theorem isClosed_of_isOpen (f : X → I) {s : Set X} (hs : IsOpen[topology f] s) :
    IsClosed[topology f] s := by
  let : TopologicalSpace X := topology f
  apply isOpen_compl_iff.mp
  apply (isOpen_iff f _).mpr
  intro x y h hx hy
  exact hx ((isOpen_iff f s).mp hs y x h.symm hy)

/-- A block, equipped with the indiscrete topology. -/
abbrev Block (f : X → I) (i : I) := WithTopology {x // f x = i} ⊤

/-- The set-theoretic identification with the disjoint union of the fibres. -/
def blockEquiv (f : X → I) : (Σ i, Block f i) ≃ WithTopology X (topology f) :=
  ((Equiv.sigmaCongrRight fun i ↦ WithTopology.equiv {x // f x = i} ⊤).trans
    (Equiv.sigmaFiberEquiv f)).trans (WithTopology.equiv X (topology f)).symm

private theorem indiscrete_open_iff {A : Type*} (s : Set (WithTopology A ⊤)) :
    IsOpen s ↔ ∀ x y, x ∈ s → y ∈ s := by
  rw [WithTopology.isOpen_iff, TopologicalSpace.isOpen_top_iff]
  constructor
  · rintro (h | h) x y hx
    · have : WithTopology.ofTopology x ∈ (WithTopology.toTopology ⊤ ⁻¹' s) := hx
      rw [h] at this
      exact this.elim
    · have : WithTopology.ofTopology y ∈ (WithTopology.toTopology ⊤ ⁻¹' s) := by
        rw [h]; trivial
      exact this
  · intro h
    by_cases hn : s.Nonempty
    · right
      obtain ⟨x, hx⟩ := hn
      ext y
      exact iff_true_intro (h x (WithTopology.toTopology ⊤ y) hx)
    · left
      simp only [not_nonempty_iff_eq_empty] at hn
      simp [hn]

/-- A partition space is the topological sum of its indiscrete blocks. -/
def blockHomeomorph (f : X → I) : (Σ i, Block f i) ≃ₜ WithTopology X (topology f) :=
  (blockEquiv f).toHomeomorph (by
    intro s
    rw [isOpen_sigma_iff, WithTopology.isOpen_iff, isOpen_iff]
    constructor
    · intro h x y hxy hx
      have hi := (indiscrete_open_iff _).mp (h (f x))
      exact hi (WithTopology.toTopology ⊤ ⟨x, rfl⟩)
        (WithTopology.toTopology ⊤ ⟨y, hxy.symm⟩) hx
    · intro h i
      apply (indiscrete_open_iff _).mpr
      intro x y hx
      exact h (WithTopology.ofTopology x).val (WithTopology.ofTopology y).val
        ((WithTopology.ofTopology x).property.trans (WithTopology.ofTopology y).property.symm) hx)

/-- Equality classes give the discrete topology. -/
theorem topology_id : topology (id : X → X) = ⊥ := by
  exact @induced_id X ⊥

/-- A single block gives the indiscrete topology. -/
theorem topology_const (i : I) : topology (fun _ : X ↦ i) = ⊤ := by
  ext s
  rw [isOpen_iff, TopologicalSpace.isOpen_top_iff]
  constructor
  · intro h
    by_cases hs : s.Nonempty
    · right
      obtain ⟨x, hx⟩ := hs
      exact eq_univ_of_forall (fun y ↦ h x y rfl hx)
    · exact Or.inl (not_nonempty_iff_eq_empty.mp hs)
  · rintro (rfl | rfl) <;> simp

/-- The canonical odd–even topology is this fibre construction. -/
theorem oddEven_eq : topology (fun n : ℕ ↦ n / 2) = oddEvenTopology := rfl

/-- The deleted-integer topology is the partition into equal integer parts. -/
theorem deletedInteger_eq :
    topology (fun x : DeletedInteger.Carrier ↦ ⌊(x : ℝ)⌋) = deletedIntegerTopology := rfl

/-- Any equivalence relation gives the partition topology of its equivalence classes. -/
theorem isOpen_quotient_iff (r : Setoid X) (s : Set X) :
    IsOpen[topology (Quotient.mk r)] s ↔ ∀ x y, r x y → x ∈ s → y ∈ s := by
  simp only [isOpen_iff, Quotient.eq]

end TopologyByExample.PartitionTopology

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.PointwiseHSpace
section _Consolidated_023

/-!
# H-space structures on pointwise function spaces

The multiplication and the two unit homotopies on the codomain act pointwise on continuous
maps. Continuity of these operations can be tested at each evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An H-space structure on the codomain induces one on the pointwise function space. -/
theorem admitsHSpaceStructure (h : AdmitsHSpaceStructure Y) :
    AdmitsHSpaceStructure (PointwiseFunctionSpace X Y) := by
  obtain ⟨H⟩ := h.out
  have ev (x : X) : Continuous fun f : PointwiseFunctionSpace X Y ↦ f.toFun x :=
    (continuous_apply x).comp isEmbedding_toFun.continuous
  exact ⟨⟨{
    hmul := ⟨fun p ↦ ⟨H.hmul.comp (p.1.toContinuousMap.prodMk p.2.toContinuousMap)⟩,
      continuous_induced_rng.mpr (continuous_pi fun x ↦
        H.hmul.continuous.comp (((ev x).comp continuous_fst).prodMk
          ((ev x).comp continuous_snd)))⟩
    e := ⟨ContinuousMap.const X H.e⟩
    hmul_e_e := isEmbedding_toFun.injective (funext fun _ ↦ H.hmul_e_e)
    eHmul := {
      toContinuousMap := ⟨fun p ↦ ⟨⟨fun x ↦ H.eHmul (p.1, p.2.toFun x),
        H.eHmul.continuous.comp (continuous_const.prodMk p.2.toContinuousMap.continuous)⟩⟩,
        continuous_induced_rng.mpr (continuous_pi fun x ↦
          H.eHmul.continuous.comp (continuous_fst.prodMk ((ev x).comp continuous_snd)))⟩
      map_zero_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.eHmul.map_zero_left (f.toFun x))
      map_one_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.eHmul.map_one_left (f.toFun x))
      prop' := fun t f hf ↦ by
        rw [Set.mem_singleton_iff] at hf
        subst f
        exact isEmbedding_toFun.injective
          (funext fun _ ↦ H.eHmul.prop' t H.e (Set.mem_singleton _))
    }
    hmulE := {
      toContinuousMap := ⟨fun p ↦ ⟨⟨fun x ↦ H.hmulE (p.1, p.2.toFun x),
        H.hmulE.continuous.comp (continuous_const.prodMk p.2.toContinuousMap.continuous)⟩⟩,
        continuous_induced_rng.mpr (continuous_pi fun x ↦
          H.hmulE.continuous.comp (continuous_fst.prodMk ((ev x).comp continuous_snd)))⟩
      map_zero_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.hmulE.map_zero_left (f.toFun x))
      map_one_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.hmulE.map_one_left (f.toFun x))
      prop' := fun t f hf ↦ by
        rw [Set.mem_singleton_iff] at hf
        subst f
        exact isEmbedding_toFun.injective
          (funext fun _ ↦ H.hmulE.prop' t H.e (Set.mem_singleton _))
    }
  }⟩⟩

end TopologyByExample.PointwiseFunctionSpace

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.PrespectralPower
section _Consolidated_024

/-!
# Compact open bases for powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

/-- Products of compact prespectral spaces are prespectral. -/
theorem prespectralSpace_pi_of_compact {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, CompactSpace (Y i)] [∀ i, PrespectralSpace (Y i)] :
    PrespectralSpace (∀ i, Y i) := by
  classical
  apply PrespectralSpace.of_isTopologicalBasis (isTopologicalBasis_pi
    fun i ↦ PrespectralSpace.isTopologicalBasis (X := Y i))
  rintro _ ⟨U, F, hU, rfl⟩
  rw [← Set.univ_pi_ite]
  refine isCompact_univ_pi fun i ↦ ?_
  split
  · exact (hU i ‹_›).2
  · exact isCompact_univ

variable {X : Type*} [TopologicalSpace X]

/-- A countable power is prespectral exactly for compact prespectral factors. -/
theorem prespectralSpace_pi_nat_iff :
    PrespectralSpace (ℕ → X) ↔ PrespectralSpace X ∧ CompactSpace X := by
  refine ⟨fun h ↦ ⟨?_, weaklyLocallyCompactSpace_pi_nat_iff.mp inferInstance⟩,
    fun ⟨_, _⟩ ↦ prespectralSpace_pi_of_compact⟩
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro x U hx hU
  obtain ⟨K, ⟨ho, hc⟩, hxK, hK⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show (fun _ : ℕ ↦ x) ∈ Function.eval 0 ⁻¹' U from hx) (hU.preimage (continuous_apply 0))
  exact ⟨_, ⟨isOpenMap_eval 0 K ho, hc.image (continuous_apply 0)⟩,
    ⟨_, hxK, rfl⟩, image_subset_iff.mpr hK⟩

/-- A countable power is locally compact exactly for compact locally compact factors. -/
theorem locallyCompactSpace_pi_nat_iff :
    LocallyCompactSpace (ℕ → X) ↔ LocallyCompactSpace X ∧ CompactSpace X := by
  refine ⟨fun h ↦ ⟨⟨?_⟩, weaklyLocallyCompactSpace_pi_nat_iff.mp inferInstance⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩
  intro x U hx
  obtain ⟨K, hn, hK, hc⟩ := h.local_compact_nhds (fun _ ↦ x) (Function.eval 0 ⁻¹' U)
    ((continuous_apply 0).continuousAt.preimage_mem_nhds hx)
  exact ⟨_, (isOpenMap_eval 0).image_mem_nhds hn, image_subset_iff.mpr hK,
    hc.image (continuous_apply 0)⟩

end TopologyByExample

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.ScaleImageControl
section _Consolidated_025

/-!
# Compact-core control of continuous scale images

For a Cantor subspace containing every finite-support sequence, continuity
on compact finite-support cores bounds an output coordinate whenever every
input has few true coordinates before a suitable common cutoff. This is the
finite-prefix control lemma used to prove the finite-power scale properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

variable {ι : Type*} [Finite ι] {A : Set (ℕ → Bool)}

/-- Forget the subspace membership of every coordinate in a tuple. -/
def tupleVal (x : ι → A) : ι → ℕ → Bool := fun i ↦ (x i).val

omit [Finite ι] in
/-- Coordinatewise subspace inclusion is a topological embedding. -/
theorem isEmbedding_tupleVal : IsEmbedding (tupleVal (ι := ι) (A := A)) :=
  IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal

/-- A compact core bounds a continuous natural-valued function near sparse finite prefixes. -/
theorem exists_sparse_prefix_bound (hA : finiteSupport ⊆ A)
    (Ψ : (ι → A) → ℕ) (hΨ : Continuous Ψ) (n : ℕ) :
    ∃ g : ℕ, ∀ x : ι → A,
      (∀ i, ((Finset.range g).filter fun k ↦ (x i).val k = true).card ≤ n) → Ψ x ≤ g := by
  classical
  let K : Set (ι → ℕ → Bool) := Set.univ.pi fun _ ↦ supportBound n
  have hK : IsCompact K := by
    simpa only [K, Set.pi, mem_univ, forall_true_left] using
      (isCompact_pi_infinite (fun _ : ι ↦ isCompact_supportBound n))
  have hKR : K ⊆ range (tupleVal (ι := ι) (A := A)) := by
    intro x hx
    exact ⟨fun i ↦ ⟨x i, hA (supportBound_subset_finiteSupport n (hx i (mem_univ i)))⟩, rfl⟩
  let L := tupleVal (ι := ι) (A := A) ⁻¹' K
  have hL : IsCompact L := isEmbedding_tupleVal.isInducing.isCompact_preimage' hK hKR
  obtain ⟨b, hb⟩ := (hL.image hΨ).bddAbove
  have ho : IsOpen {x : ι → A | Ψ x ≤ b} :=
    (isOpen_discrete {k : ℕ | k ≤ b}).preimage hΨ
  obtain ⟨U, hU, he⟩ := isEmbedding_tupleVal.isInducing.isOpen_iff.mp ho
  have hKU : K ⊆ U := by
    intro x hx
    obtain ⟨z, rfl⟩ := hKR hx
    have hz : z ∈ L := hx
    have hbound : Ψ z ≤ b := hb (mem_image_of_mem Ψ hz)
    exact (congrArg (fun S : Set (ι → A) ↦ z ∈ S) he).mpr hbound
  obtain ⟨m, hm⟩ := IsCompact.exists_uniform_prefix hK hU hKU
  refine ⟨max m b, ?_⟩
  intro x hx
  let y (i : ι) := truncate (x i).val (max m b)
  have hy : y ∈ K := fun i _ ↦ truncate_mem_supportBound (hx i)
  have hxy : tupleVal x ∈ prefixBox y m := by
    intro i k hk
    exact (truncate_apply_of_lt (x i).val (hk.trans_le (le_max_left _ _))).symm
  have hxU := hm y hy hxy
  have hbound : Ψ x ≤ b := (congrArg (fun S : Set (ι → A) ↦ x ∈ S) he).mp hxU
  exact hbound.trans (le_max_right _ _)

/-- Every continuous Baire-space-valued map has a common sequence of sparse-prefix bounds. -/
theorem exists_sparse_prefix_control (hA : finiteSupport ⊆ A)
    (Ψ : (ι → A) → ℕ → ℕ) (hΨ : Continuous Ψ) :
    ∃ g : ℕ → ℕ, ∀ x : ι → A, ∀ n,
      (∀ i, ((Finset.range (g n)).filter fun k ↦ (x i).val k = true).card ≤ n) →
      Ψ x n ≤ g n := by
  choose g hg using fun n ↦ exists_sparse_prefix_bound hA (fun x ↦ Ψ x n)
    ((continuous_apply n).comp hΨ) n
  exact ⟨g, fun x n ↦ hg n x⟩

end TopologyByExample.ScaleSets

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.SequentialInverseLimit
section _Consolidated_026

/-!
# Sequential inverse limits

The carrier consists of compatible points in a countable product. No
surjectivity assumption is needed for nonemptiness or connectedness of limits
of nonempty compact Hausdorff continua.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- The compatible sequences of an inverse sequence. -/
def carrier : Set (∀ n, X n) := {x | ∀ n, f n (x (n + 1)) = x n}

/-- The inverse limit, with the subspace topology from the product. -/
abbrev Limit := {x : ∀ n, X n // x ∈ carrier f}

/-- The continuous coordinate projection. -/
def projection (n : ℕ) : C(Limit f, X n) where
  toFun x := x.val n
  continuous_toFun := (continuous_apply n).comp continuous_subtypeVal

/-- Successive projections obey the bonding equation. -/
@[simp] theorem bonding_projection (n : ℕ) (x : Limit f) :
    f n (projection f (n + 1) x) = projection f n x := x.property n

/-- A finite intersection of coordinate cylinders in the inverse limit. -/
def cylinder (s : Finset ℕ) (U : ∀ n, Set (X n)) : Set (Limit f) :=
  ⋂ n ∈ s, projection f n ⁻¹' U n

/-- Membership in a finite cylinder is coordinatewise. -/
@[simp] theorem mem_cylinder (s : Finset ℕ) (U : ∀ n, Set (X n)) (x : Limit f) :
    x ∈ cylinder f s U ↔ ∀ n ∈ s, projection f n x ∈ U n := by
  simp [cylinder]

/-- Open coordinate sets give an open finite cylinder. -/
theorem isOpen_cylinder (s : Finset ℕ) (U : ∀ n, Set (X n))
    (hU : ∀ n ∈ s, IsOpen (U n)) : IsOpen (cylinder f s U) :=
  isOpen_biInter_finset fun n hn ↦ (hU n hn).preimage (projection f n).continuous

/-- Finite open coordinate cylinders form a basis for the inverse-limit topology. -/
theorem isTopologicalBasis_cylinders :
    IsTopologicalBasis {S : Set (Limit f) | ∃ (s : Finset ℕ) (U : ∀ n, Set (X n)),
      (∀ n ∈ s, IsOpen (U n)) ∧ S = cylinder f s U} := by
  have h := (Topology.IsInducing.subtypeVal (t := carrier f)).isTopologicalBasis
    (isTopologicalBasis_pi fun n : ℕ ↦ isTopologicalBasis_opens (α := X n))
  convert h using 1
  ext S
  constructor
  · rintro ⟨s, U, hU, rfl⟩
    refine ⟨(s : Set ℕ).pi U, ⟨U, s, hU, rfl⟩, ?_⟩
    ext x
    simp [cylinder, projection, Set.mem_pi]
  · rintro ⟨T, ⟨U, s, hU, rfl⟩, rfl⟩
    refine ⟨s, U, hU, ?_⟩
    ext x
    simp [cylinder, projection, Set.mem_pi]

/-- A compatible family of continuous maps determines a continuous map into the limit. -/
def lift {Y : Type*} [TopologicalSpace Y] (g : ∀ n, C(Y, X n))
    (hg : ∀ n y, f n (g (n + 1) y) = g n y) : C(Y, Limit f) where
  toFun y := ⟨fun n ↦ g n y, fun n ↦ hg n y⟩
  continuous_toFun := (continuous_pi fun n ↦ (g n).continuous).subtype_mk _

/-- The lift has the prescribed coordinates. -/
@[simp] theorem projection_lift {Y : Type*} [TopologicalSpace Y] (g : ∀ n, C(Y, X n))
    (hg : ∀ n y, f n (g (n + 1) y) = g n y) (n : ℕ) (y : Y) :
    projection f n (lift f g hg y) = g n y := rfl

/-- Maps into the inverse limit are determined by their coordinate maps. -/
theorem ext_maps {Y : Type*} {g h : Y → Limit f}
    (he : ∀ n y, projection f n (g y) = projection f n (h y)) : g = h := by
  funext y
  apply Subtype.ext
  funext n
  exact he n y

/-- A finite prefix of the compatibility equations. -/
def compatibleThrough (n : ℕ) : Set (∀ i, X i) := {x | ∀ i < n, f i (x (i + 1)) = x i}

/-- Later finite compatibility conditions include all earlier ones. -/
theorem antitone_prefix : Antitone (compatibleThrough f) := by
  intro m n hmn x hx i hi
  exact hx i (hi.trans_le hmn)

/-- Full compatibility is the intersection of all finite prefix conditions. -/
theorem carrier_eq_iInter_prefix : carrier f = ⋂ n, compatibleThrough f n := by
  ext x
  constructor
  · intro hx
    exact mem_iInter.mpr fun _ i _ ↦ hx i
  · intro hx i
    exact mem_iInter.mp hx (i + 1) i (Nat.lt_succ_self i)

/-- Replace the first `n` coordinates by the backwards images of coordinate `n`. -/
def fill : ℕ → (∀ i, X i) → (∀ i, X i)
  | 0, x => x
  | n + 1, x => fill n (Function.update x n (f n (x (n + 1))))

/-- Filling a prefix leaves its last coordinate and all later coordinates unchanged. -/
theorem fill_eq_above (n : ℕ) (x : ∀ i, X i) (i : ℕ) (hi : n ≤ i) :
    fill f n x i = x i := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [fill, ih _ (by omega)]
    exact Function.update_of_ne (by omega) _ _

/-- Backwards filling satisfies all equations in the specified prefix. -/
theorem fill_mem_prefix (n : ℕ) (x : ∀ i, X i) : fill f n x ∈ compatibleThrough f n := by
  induction n generalizing x with
  | zero => intro i hi; omega
  | succ n ih =>
    intro i hi
    by_cases hin : i < n
    · exact ih _ i hin
    · have hieq : i = n := by omega
      subst i
      simp only [fill, fill_eq_above f n _ (n + 1) (by omega),
        fill_eq_above f n _ n le_rfl, Function.update_self,
        Function.update_of_ne (show n + 1 ≠ n by omega)]

/-- Already compatible prefixes are fixed by backwards filling. -/
theorem fill_eq_self (n : ℕ) (x : ∀ i, X i) (hx : x ∈ compatibleThrough f n) : fill f n x = x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [fill, hx n (Nat.lt_succ_self n), Function.update_eq_self]
    exact ih ((antitone_prefix f (Nat.le_succ n)) hx)

/-- The finite compatibility set is the range of a continuous backwards-filling map. -/
theorem range_fill (n : ℕ) : range (fill f n) = compatibleThrough f n := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    exact fill_mem_prefix f n y
  · intro hx
    exact ⟨x, fill_eq_self f n x hx⟩

/-- Backwards filling is continuous on the full product. -/
theorem continuous_fill (n : ℕ) : Continuous (fill f n) := by
  induction n with
  | zero => exact continuous_id
  | succ n ih =>
    exact ih.comp (continuous_id.update n ((f n).continuous.comp (continuous_apply (n + 1))))

/-- The compatibility equations are closed when the coordinate spaces are Hausdorff. -/
theorem isClosed_prefix [∀ n, T2Space (X n)] (n : ℕ) : IsClosed (compatibleThrough f n) := by
  simp only [compatibleThrough, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((f i).continuous.comp (continuous_apply (i + 1))) (continuous_apply i)

/-- The inverse-limit carrier is closed in the product of Hausdorff spaces. -/
theorem isClosed_carrier [∀ n, T2Space (X n)] : IsClosed (carrier f) := by
  rw [carrier_eq_iInter_prefix]
  exact isClosed_iInter (isClosed_prefix f)

/-- Compact Hausdorff coordinate spaces give a compact inverse-limit carrier. -/
theorem isCompact_carrier [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)] :
    IsCompact (carrier f) := (isClosed_carrier f).isCompact

instance [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)] : CompactSpace (Limit f) :=
  isCompact_iff_compactSpace.mp (isCompact_carrier f)

/-- Every finite compatibility condition has a solution if all factors are nonempty. -/
theorem nonempty_prefix [∀ n, Nonempty (X n)] (n : ℕ) : (compatibleThrough f n).Nonempty := by
  rw [← range_fill]
  exact range_nonempty _

/-- Nonempty compact Hausdorff factors have nonempty inverse limit, without onto bonding maps. -/
theorem nonempty_carrier [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] : (carrier f).Nonempty := by
  rw [carrier_eq_iInter_prefix]
  exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed (compatibleThrough f)
    (antitone_prefix f).directed_ge (nonempty_prefix f)
    (fun n ↦ (isClosed_prefix f n).isCompact) (isClosed_prefix f)

instance [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)] :
    Nonempty (Limit f) := (nonempty_carrier f).to_subtype

/-- Finite compatibility conditions preserve connectedness of the full product. -/
theorem isConnected_prefix [∀ n, ConnectedSpace (X n)] (n : ℕ) :
    IsConnected (compatibleThrough f n) := by
  rw [← range_fill, ← image_univ]
  exact isConnected_univ.image _ (continuous_fill f n).continuousOn

/-- The inverse limit of compact Hausdorff connected spaces is connected. -/
theorem isConnected_carrier [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, ConnectedSpace (X n)] : IsConnected (carrier f) := by
  rw [carrier_eq_iInter_prefix]
  exact CompactLimits.isConnected_iInter (compatibleThrough f) (antitone_prefix f)
    (fun n ↦ (isClosed_prefix f n).isCompact) (isClosed_prefix f) (isConnected_prefix f)

instance [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)] [∀ n, ConnectedSpace (X n)] :
    ConnectedSpace (Limit f) := isConnected_iff_connectedSpace.mp (isConnected_carrier f)

instance [∀ n, MetrizableSpace (X n)] : MetrizableSpace (Limit f) :=
  MetrizableSpace.subtype (carrier f)

instance [∀ n, SecondCountableTopology (X n)] : SecondCountableTopology (Limit f) := inferInstance

/-- Surjective bonding maps give surjective coordinate projections. -/
theorem surjective_projection [∀ n, Nonempty (X n)]
    (hsurj : ∀ n, Function.Surjective (f n)) (m : ℕ) :
    Function.Surjective (projection f m) := by
  classical
  intro y
  let g : ∀ n, X n → X (n + 1) := fun n x ↦ (hsurj n x).choose
  have hg (n : ℕ) (x : X n) : f n (g n x) = x := (hsurj n x).choose_spec
  let u : ∀ n, X n := fun n ↦ if h : m ≤ n then
    Nat.leRecOn h (fun {k} ↦ g k) y else Classical.choice inferInstance
  have hu (n : ℕ) (hn : m ≤ n) : f n (u (n + 1)) = u n := by
    simp only [u, dite_eq_left hn, dite_eq_left (show m ≤ n + 1 by omega), Nat.leRecOn_succ hn, hg]
  have hfill : fill f m u ∈ carrier f := by
    intro n
    by_cases hn : n < m
    · exact fill_mem_prefix f m u n hn
    · have hmn : m ≤ n := by omega
      rw [fill_eq_above f m u (n + 1) (by omega), fill_eq_above f m u n hmn]
      exact hu n hmn
  refine ⟨⟨fill f m u, hfill⟩, ?_⟩
  change fill f m u m = y
  simp [fill_eq_above f m u m le_rfl, u, Nat.leRecOn_self]

end TopologyByExample.SequentialInverseLimit

end
end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.InverseApproximationMaps
section _Consolidated_027

/-!
# Approximate coordinate maps for interval inverse sequences

Finite bonding compositions turn maps to later intervals into maps to earlier
ones. Extending each row constantly before its starting index gives ordinary
sequences of continuous maps, ready for uniform convergence arguments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.InverseApproximation

/-- Compose bonding maps from a later index down to an earlier one. -/
def transition (f : ℕ → C(I, I)) (i : ℕ) : ℕ → C(I, I)
  | 0 => ContinuousMap.id I
  | n + 1 => if i ≤ n then (transition f i n).comp (f n) else ContinuousMap.id I

/-- A transition through no later coordinate is the identity. -/
theorem transition_eq_id (f : ℕ → C(I, I)) (i n : ℕ) (hn : n ≤ i) :
    transition f i n = ContinuousMap.id I := by
  cases n with
  | zero => rfl
  | succ n => simp only [transition, ite_eq_right (show ¬i ≤ n by omega)]

/-- A later transition is obtained by adjoining the final bonding map. -/
theorem transition_succ (f : ℕ → C(I, I)) (i n : ℕ) (hin : i ≤ n) :
    transition f i (n + 1) = (transition f i n).comp (f n) := by
  simp only [transition, ite_eq_left hin]

/-- Transitions to successive earlier coordinates satisfy their bonding equation. -/
theorem bonding_transition (f : ℕ → C(I, I)) (i n : ℕ) (hin : i + 1 ≤ n) :
    (f i).comp (transition f (i + 1) n) = transition f i n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : n = i
    · subst n
      rw [transition_eq_id f (i + 1) (i + 1) le_rfl, transition_succ f i i le_rfl,
        transition_eq_id f i i le_rfl]
      rfl
    · have hn : i + 1 ≤ n := by omega
      rw [transition_succ f (i + 1) n hn, transition_succ f i n (by omega)]
      apply ContinuousMap.ext
      intro x
      exact congrArg (fun g : C(I, I) ↦ g (f n x)) (ih hn)

/-- Bonding transitions recover earlier coordinates of a limit point. -/
theorem transition_projection (f : ℕ → C(I, I)) (i n : ℕ) (hin : i ≤ n)
    (x : SequentialInverseLimit.Limit (X := fun _ ↦ I) f) :
    transition f i n (SequentialInverseLimit.projection (X := fun _ ↦ I) f n x) =
      SequentialInverseLimit.projection (X := fun _ ↦ I) f i x := by
  induction n with
  | zero =>
    have hi : i = 0 := by omega
    subst i
    rfl
  | succ n ih =>
    by_cases he : i = n + 1
    · subst i
      rw [transition_eq_id f (n + 1) (n + 1) le_rfl]
      rfl
    · have hn : i ≤ n := by omega
      rw [transition_succ f i n hn]
      change transition f i n
        (f n (SequentialInverseLimit.projection (X := fun _ ↦ I) f (n + 1) x)) = _
      rw [SequentialInverseLimit.bonding_projection (X := fun _ ↦ I) f n x]
      exact ih hn

/-- Approximate the ith coordinate using the nth map; indices before i keep the ith map. -/
def coordinateApproximation {X : Type*} [TopologicalSpace X]
    (f : ℕ → C(I, I)) (g : ℕ → C(X, I)) (i n : ℕ) : C(X, I) :=
  (transition f i n).comp (g (max i n))

/-- The initial part of each row is constant. -/
theorem coordinateApproximation_eq_initial {X : Type*} [TopologicalSpace X]
    (f : ℕ → C(I, I)) (g : ℕ → C(X, I)) (i n : ℕ) (hn : n ≤ i) :
    coordinateApproximation f g i n = g i := by
  rw [coordinateApproximation, transition_eq_id f i n hn, max_eq_left hn]
  rfl

/-- Later approximations use the map to the corresponding later interval. -/
theorem coordinateApproximation_eq_transition {X : Type*} [TopologicalSpace X]
    (f : ℕ → C(I, I)) (g : ℕ → C(X, I)) (i n : ℕ) (hin : i ≤ n) :
    coordinateApproximation f g i n = (transition f i n).comp (g n) := by
  rw [coordinateApproximation, max_eq_right hin]

/-- Every sufficiently late approximation satisfies the specified coordinate bonding equation. -/
theorem bonding_coordinateApproximation {X : Type*} [TopologicalSpace X]
    (f : ℕ → C(I, I)) (g : ℕ → C(X, I)) (i n : ℕ) (hin : i + 1 ≤ n) :
    (f i).comp (coordinateApproximation f g (i + 1) n) = coordinateApproximation f g i n := by
  rw [coordinateApproximation_eq_transition f g (i + 1) n hin,
    coordinateApproximation_eq_transition f g i n (by omega)]
  apply ContinuousMap.ext
  intro x
  exact congrArg (fun h : C(I, I) ↦ h (g n x)) (bonding_transition f i n hin)

end TopologyByExample.InverseApproximation

end
end

end _Consolidated_027
