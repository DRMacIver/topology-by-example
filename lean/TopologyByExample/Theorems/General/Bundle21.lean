/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Order.WellFounded
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Homotopy.HomotopyGroup
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Order.AtTopBotIxx
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWManifoldLandmarks
import all TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWComplexes.Bundle03
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle11
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.CWComplexes.Bundle05
public import TopologyByExample.Spaces.SetTheoretic.Bundle08
import all TopologyByExample.Spaces.SetTheoretic.Bundle08
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle07
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheory.Bundle05
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle05
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle11
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle05
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle03
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PiBase.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.Polish.Bundle08
public import TopologyByExample.Theorems.Polish.Bundle17
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.General.Bundle21`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AdjoinIsolatedPoint
section _Consolidated_001

/-!
# Adjoining one isolated point

For a space without isolated points, the new point is fixed by every homeomorphism.
The sum inherits strong local homogeneity and countable dense homogeneity exactly
when the starting space has the respective property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- Adjoining a single isolated point preserves and reflects strong local homogeneity. -/
theorem sum_unit_slh_iff :
    StronglyLocallyHomogeneousSpace (X ⊕ Unit) ↔ StronglyLocallyHomogeneousSpace X :=
  sum_slh_iff.trans (and_iff_left subsingleton_stronglyLocallyHomogeneousSpace)

/-- Adjoining an isolated point preserves countable dense homogeneity. -/
theorem sum_unit_cdh [CountableDenseHomogeneousSpace X] :
    CountableDenseHomogeneousSpace (X ⊕ Unit) := by
  have : CountableDenseHomogeneousSpace Unit :=
    PolishSpaces.countableDenseHomogeneous_of_subsingleton
  exact PolishSpaces.sum_countableDenseHomogeneous

/-- On spaces without isolated points the same construction reflects countable dense
homogeneity, even without a separability assumption. -/
theorem sum_unit_cdh_iff (h : ¬HasIsolatedPoint X) :
    CountableDenseHomogeneousSpace (X ⊕ Unit) ↔ CountableDenseHomogeneousSpace X := by
  refine ⟨fun hc ↦ ?_, fun _ ↦ sum_unit_cdh⟩
  by_cases hs : SeparableSpace X
  · exact ((PolishSpaces.sum_cdh_iff_of_noIsolatedPoint_discrete h).mp hc).1
  · exact not_separable_countableDenseHomogeneous hs

/-- Every homeomorphism fixes the newly adjoined point if there were no isolated points. -/
theorem sum_unit_fix (h : ¬HasIsolatedPoint X) (e : (X ⊕ Unit) ≃ₜ (X ⊕ Unit)) :
    e (Sum.inr ()) = Sum.inr () := by
  obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv (sum_preserves_inl_of_noIso_discrete h) e
  exact congrArg Sum.inr (Subsingleton.elim (g ()) ())

/-- Adjoining an isolated point to a crowded space gives the homeomorphism fixed-point property. -/
theorem sum_unit_hfpp (h : ¬HasIsolatedPoint X) :
    HomeomorphismFixedPointProperty (X ⊕ Unit) :=
  ⟨fun e ↦ ⟨Sum.inr (), sum_unit_fix h e⟩⟩

/-- Adjoining an isolated point to a nonempty crowded space destroys homogeneity. -/
theorem sum_unit_not_homogeneous [Nonempty X] (h : ¬HasIsolatedPoint X) :
    ¬HomogeneousSpace (X ⊕ Unit) :=
  sum_not_homogeneous_of_inv (sum_preserves_inl_of_noIso_discrete h)

/-- Adjoining an isolated point to a homogeneous space gives open homeomorphism orbits. -/
theorem sum_unit_openOrbits [HomogeneousSpace X] : OpenOrbitsSpace (X ⊕ Unit) := by
  have : OpenOrbitsSpace X := homogeneous_openOrbits
  have : OpenOrbitsSpace Unit := subsingleton_openOrbitsSpace
  exact sum_openOrbits

/-- Nonmetrizability passes to the sum since the starting space embeds. -/
theorem sum_unit_not_metrizable (h : ¬MetrizableSpace X) :
    ¬MetrizableSpace (X ⊕ Unit) :=
  fun hm ↦ h (metrizableSpace_sum_iff.mp hm).1

/-- A homeomorphism of infinite order extends by fixing the new point. -/
theorem sum_unit_not_torsion (h : ¬TorsionHomeomorphismGroup X) :
    ¬TorsionHomeomorphismGroup (X ⊕ Unit) :=
  fun _ ↦ h (sum_torsion_reflects (Y := Unit)).1

end TopologyByExample.HomeoGroups

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.EmbeddedDoubleLimits
section _Consolidated_002

/-!
# Embedded double limits and compact sets that are not closed

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace EmbeddedDoubleLimits

private theorem transfer {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hi : Function.Injective f) (hc : Continuous f)
    (h : ¬ UniqueSequentialLimitsSpace X) : ¬ UniqueSequentialLimitsSpace Y := by
  intro hs
  exact h ⟨fun ha hb ↦ hi (hs.eq_of_tendsto ((hc.tendsto _).comp ha) ((hc.tendsto _).comp hb))⟩

open CorkscrewDispersionTree in
/-- Two limits in the starting space remain limits in the corkscrew tree. -/
theorem corkscrew : ¬ UniqueSequentialLimitsSpace S1ClusterCT1NonT2NonCM := by
  apply transfer base_injective continuous_base
  apply transfer Sum.inl_injective continuous_inl
  intro h
  have he := h.eq_of_tendsto (TwoLimitSequence.tendsto_nat false)
    (TwoLimitSequence.tendsto_nat true)
  cases he

open HewittBaseCondensation

open TelophaseBase in
/-- A sequence decreasing to zero tends to both origins in the base. -/
theorem telophase : ¬ UniqueSequentialLimitsSpace HewittTelophase := by
  have he := isClosedEmbedding_base (attach := HewittTelophase.starAttach)
  apply transfer he.injective he.continuous
  let u (n : ℕ) : Ioc (0 : ℝ) 1 :=
    ⟨1 / ((n : ℝ) + 1), by positivity, div_le_self zero_le_one (by simp)⟩
  have ht (b : Bool) : Tendsto (fun n ↦ pos (u n)) atTop (𝓝 (origin b)) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨ε,hε,hh⟩ := ho.1 b hu
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hε)] with n hn
    exact hh _ hn (by simp)
  intro h
  cases h.eq_of_tendsto (ht false) (ht true)

open CircleDoubledSequence in
/-- The two copies of the first doubled point both receive a punctured sequence. -/
theorem circleBase : ¬ UniqueSequentialLimitsSpace CircleDoubledSequence := by
  obtain ⟨s,hs⟩ := Filter.exists_seq_tendsto (𝓝[>] (seqAngle 0))
  obtain ⟨hts,hns⟩ := tendsto_nhdsWithin_iff.mp hs
  let u := Circle.exp ∘ s
  have ht : Tendsto u atTop (𝓝 (seqPt 0)) := (Circle.exp.continuous.tendsto _).comp hts
  have hn : ∀ᶠ n in atTop, u n ≠ seqPt 0 := by
    have hl : seqAngle 0 < 1 := by linarith [seqAngle_le_quarter 0]
    filter_upwards [hns,hts.eventually (gt_mem_nhds hl)] with n hn hm h
    have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hmem : s n ∈ Icc (0 : ℝ) 1 := ⟨(seqAngle_pos 0).le.trans (le_of_lt hn),hm.le⟩
    exact (ne_of_gt hn) (Circle.exp_injOn_Icc hlt hmem (seqAngle_mem_Icc 0) h)
  have htwin : Tendsto (pt ∘ u) atTop (𝓝 (twin 0)) := by
    refine tendsto_nhds.mpr fun U ho ha ↦ ?_
    obtain ⟨ε,hε,hh⟩ := ho.2 0 ha
    filter_upwards [Metric.tendsto_nhds.mp ht ε hε,hn] with n hd hne
    exact hh _ hd (fun h ↦ hne (pt.inj h))
  intro h
  cases h.eq_of_tendsto ((continuous_pt.tendsto _).comp ht) htwin

/-- The two limits in the doubled circle remain distinct in the condensation. -/
theorem circle : ¬ UniqueSequentialLimitsSpace HewittStarDoubledCircle := by
  have he := isClosedEmbedding_base (attach := HewittStarDoubledCircle.starAttach)
  apply transfer he.injective he.continuous
  exact circleBase

open Spaces.WilanskyUltrafilterSpace in
/-- The sequence together with its cofinite limit omits all ultrafilter points. -/
theorem wilansky : ¬ KCSpace Space := by
  intro h
  have ht : Tendsto nat atTop (𝓝 (tip none)) := by
    rw [← Nat.cofinite_eq_atTop]
    exact tendsto_nhds.mpr fun U ho hu ↦ ho none hu
  have hf := finite_trace (h.isClosed_of_isCompact _ ht.isCompact_insert_range)
    ht.isCompact_insert_range
  exact Set.infinite_univ (α := ℕ) (hf.subset fun n _ ↦ Or.inr (mem_range_self n))

open RealsCocountablePoint in
/-- The image of the unit interval is not closed at the extra point. -/
theorem reals : ¬ KCSpace RealsCocountablePoint := by
  intro h
  have hc := h.isClosed_of_isCompact _
    ((isCompact_Icc (a := (0 : ℝ)) (b := 1)).image continuous_ofReal)
  have hd := dense_of_mem_nhds_infty (hc.isOpen_compl.mem_nhds (infty_notMem_image _))
  obtain ⟨_,⟨x,hx,rfl⟩,hy⟩ := hd.inter_open_nonempty _
    (isOpenEmbedding_ofReal.isOpenMap _ isOpen_Ioo)
    ((Set.nonempty_Ioo.mpr (zero_lt_one : (0 : ℝ) < 1)).image ofReal)
  exact hy ⟨x,Ioo_subset_Icc_self hx,rfl⟩

end EmbeddedDoubleLimits

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.EndomorphismMore
section _Consolidated_003

/-!
# Many self-maps from lifts and pointwise choices

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MoreEndomorphisms

open HomeoGroups

private theorem lift {X : Type} [TopologicalSpace X]
    (h : CountableEndomorphisms (OnePoint X)) : CountableHomeomorphismGroup X := by
  have := (countableHomeos_of_countableEndomorphisms (X := OnePoint X)).out
  refine ⟨Function.Injective.countable (f := onePointHomeoLift (X := X)) ?_⟩
  intro f g he
  ext x
  exact Option.some.inj (DFunLike.congr_fun he (OnePoint.some x))

theorem rationals : ¬CountableEndomorphisms (OnePoint ℚ) :=
  fun h ↦ rat_not_countableHomeo (lift h)

theorem square : ¬CountableEndomorphisms (OnePoint ℚ × OnePoint ℚ) := by
  intro h
  have := h.out
  let g : C(OnePoint ℚ, OnePoint ℚ) → C(OnePoint ℚ × OnePoint ℚ, OnePoint ℚ × OnePoint ℚ) :=
    fun f ↦ ⟨fun p ↦ (f p.1, p.2), (f.continuous.comp continuous_fst).prodMk continuous_snd⟩
  apply rationals
  refine ⟨Function.Injective.countable (f := g) ?_⟩
  intro f f' he
  exact ContinuousMap.ext fun x ↦ congrArg Prod.fst (DFunLike.congr_fun he (x, x))

private theorem choices {X : Type} [TopologicalSpace X] (p : X) (A : Set X)
    (ha : A.Infinite) (hc : ∀ f : X → X, (∀ x, f x = x ∨ f x = p) →
      (∀ x ∉ A, f x = x) → Continuous f) : ¬CountableEndomorphisms X := by
  classical
  intro h
  have := h.out
  have := binary_uncountable
  let e := (ha.sdiff (finite_singleton p)).natEmbedding
  let g (b : ℕ → Bool) (x : X) := if ∃ n, e n = x ∧ b n then p else x
  let G (b : ℕ → Bool) : C(X, X) := ⟨g b, hc _ (fun x ↦ by unfold g; split <;> simp)
    (fun x hx ↦ ite_eq_right (by rintro ⟨n, rfl, _⟩; exact hx (e n).property.1))⟩
  apply not_injective_uncountable_countable G
  intro b c he
  funext n
  have hne : (e n : X) ≠ p := (e n).property.2
  have ht : g b (e n) = g c (e n) := DFunLike.congr_fun he _
  have inj (i : ℕ) : (e i : X) = e n ↔ i = n :=
    Subtype.val_injective.eq_iff.trans e.injective.eq_iff
  simp only [g, inj, exists_eq_left] at ht
  cases hb : b n <;> cases hc : c n <;> simp_all

theorem spectrum : ¬CountableEndomorphisms (PrimeSpectrum ℤ) := by
  rw [Homeomorph.countableEndomorphisms_iff
    DomainTheorySeedValues.primeSpectrumIntHomeomorphSpecInt]
  have := not_finite_iff_infinite.mp SpecIntSpace.not_finite
  apply choices (⟨none⟩ : SpecIntSpace) univ infinite_univ
  intro f hf _
  apply continuous_def.mpr
  intro U hU
  rcases SpecIntSpace.isOpen_iff.mp hU with rfl | ⟨hg, hfin⟩
  · simp
  refine SpecIntSpace.isOpen_iff.mpr (.inr ⟨?_, hfin.subset ?_⟩)
  · rw [mem_preimage, (hf ⟨none⟩).elim id id]
    exact hg
  intro x hx hu
  exact hx (by rw [mem_preimage]; rcases hf x with h | h <;> rw [h] <;> assumption)

open UltrafilterTopology in
theorem ultrafilter (F : Ultrafilter ℕ) : ¬CountableEndomorphisms (UltrafilterTopology F) := by
  let e := (equivNat F).symm
  let A := range (fun n : ℕ ↦ e (2*n))
  have ha : A.Infinite := infinite_range_of_injective (fun i j h ↦ by
    have := e.injective h; omega)
  have hb : Aᶜ.Infinite := by
    refine (infinite_range_of_injective (f := fun n : ℕ ↦ e (2*n+1))
      (fun i j h ↦ by have := e.injective h; omega)).mono ?_
    rintro _ ⟨n, rfl⟩ ⟨m, h⟩
    have := e.injective h
    omega
  obtain ⟨S, hs, hm⟩ : ∃ S : Set (UltrafilterTopology F), S.Infinite ∧ Sᶜ ∈ filter F := by
    by_cases h : A ∈ filter F
    · exact ⟨Aᶜ, hb, by simpa⟩
    exact ⟨A, ha, Ultrafilter.compl_mem_iff_notMem.mpr h⟩
  apply choices (e 0) S hs
  intro f _ hf
  apply continuous_def.mpr
  intro U hU
  rcases UltrafilterTopology.isOpen_iff.mp hU with h | rfl
  · apply UltrafilterTopology.isOpen_iff.mpr
    exact .inl (mem_of_superset (inter_mem h hm) fun x hx ↦ by
      rw [mem_preimage, hf x hx.2]; exact hx.1)
  simp



open ArensFort in
theorem arens : ¬CountableEndomorphisms (OnePoint ArensFort) := by
  let e (n : ℕ) : OnePoint ArensFort := OnePoint.some (equivProd.symm (1, n))
  have inj : Function.Injective e := fun _ _ h ↦
    (Prod.mk.inj (equivProd.symm.injective (Option.some.inj h))).2
  apply choices OnePoint.infty (range e) (infinite_range_of_injective inj)
  intro f hf he
  apply continuous_def.mpr
  intro U hU
  have hfi : f OnePoint.infty = OnePoint.infty := (hf _).elim id id
  by_cases hi : OnePoint.infty ∈ U
  · have hi' : OnePoint.infty ∈ f ⁻¹' U := by rwa [mem_preimage, hfi]
    apply (OnePoint.isOpen_iff_of_mem hi').mpr
    have hfin := finite_of_isCompact ((OnePoint.isOpen_iff_of_mem hi).mp hU).2
    have h : (OnePoint.some ⁻¹' (f ⁻¹' U))ᶜ.Finite := by
      refine hfin.subset ?_
      intro x hx hu
      apply hx
      rw [mem_preimage, mem_preimage]
      rcases hf (OnePoint.some x) with h | h <;> rw [h] <;> assumption
    exact ⟨h.isClosed, h.isCompact⟩
  have hi' : OnePoint.infty ∉ f ⁻¹' U := by rwa [mem_preimage, hfi]
  apply (OnePoint.isOpen_iff_of_notMem hi').mpr
  apply ArensFort.isOpen_iff.mpr
  intro hb
  have h : basePoint ∈ OnePoint.some ⁻¹' U := by
    rcases hf (OnePoint.some basePoint) with h | h
    · change OnePoint.some basePoint ∈ U
      exact h ▸ (show f (OnePoint.some basePoint) ∈ U from hb)
    exact (hi (h ▸ (show f (OnePoint.some basePoint) ∈ U from hb))).elim
  have hu := ArensFort.isOpen_iff.mp ((OnePoint.isOpen_iff_of_notMem hi).mp hU) h
  filter_upwards [hu, eventually_cofinite_ne 1] with m hm hne
  filter_upwards [hm] with n hn
  rw [mem_preimage, mem_preimage, he]
  · exact hn
  rintro ⟨k, hk⟩
  exact hne (Prod.mk.inj (equivProd.symm.injective (Option.some.inj hk))).1.symm

end TopologyByExample.MoreEndomorphisms

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.GoodManifoldPairs
section _Consolidated_004

/-!
# Open planar stages of Good's Dowker manifold

Open stages provide coordinates, strongly locally homogeneous neighbourhoods and
contractions of compact sets. The singular chain argument generalises the one
for the Warsaw circle in this library.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A sphere map has compact range, so it can be contracted in the chosen subspace. -/
theorem LocalHomotopy.weakContractible_of_compact_subsets
    (h : ∀ K : Set X, IsCompact K → ∃ U : Set X, K ⊆ U ∧ ContractibleSpace U) :
    LocalHomotopy.WeakContractible X := by
  obtain ⟨U, -, hu⟩ := h ∅ isCompact_empty
  refine ⟨Nonempty.map (Subtype.val : U → X) inferInstance, fun _ f ↦ ?_⟩
  obtain ⟨V, hv, hw⟩ := h (range f) (isCompact_range f.continuous)
  let g : C(_, V) := ⟨fun x ↦ ⟨f x, hv (mem_range_self x)⟩,
    f.continuous.subtype_mk fun x ↦ hv (mem_range_self x)⟩
  let i : C(V, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  exact ((id_nullhomotopic V).comp_left g).comp_right i

open CategoryTheory Convexity in
/-- Each positive-dimensional cycle has compact support in the space, and already
bounds in a contractible subspace containing this support. -/
theorem AcyclicSpace.of_compact_subsets
    (h : ∀ K : Set X, IsCompact K → ∃ U : Set X, K ⊆ U ∧ ContractibleSpace U) :
    AcyclicSpace X := by
  classical
  refine ⟨⟨(LocalHomotopy.weakContractible_of_compact_subsets h).1, fun x y ↦ ?_⟩, fun n hn ↦ ?_⟩
  · obtain ⟨S, hs, hc⟩ := h {x, y} (isCompact_singleton.insert x)
    exact (PathConnectedSpace.joined (⟨x, hs (by simp)⟩ : S) ⟨y, hs (by simp)⟩).map
      continuous_subtypeVal
  cases n with
  | zero => omega
  | succ m =>
    let K := concreteSingularChainComplex ℤ X
    let eH : SingularHomology ℤ X (m + 1) ≅
        (K.sc (m + 1)).moduleCatLeftHomologyData.H :=
      (singularHomologyIsoConcrete ℤ X (m + 1)) ≪≫
        (K.sc (m + 1)).moduleCatHomologyIso
    suffices hsub : Subsingleton (K.sc (m + 1)).moduleCatLeftHomologyData.H from
      eH.toLinearEquiv.toEquiv.subsingleton
    refine subsingleton_of_forall_eq 0 fun x ↦ ?_
    refine Submodule.Quotient.induction_on _ x fun a ↦ ?_
    let c : ConcreteChain ℤ X (m + 1) := a.val
    have hc : IsCompact (⋃ s ∈ c.support, range s) :=
      c.support.finite_toSet.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
    obtain ⟨U, hU, hu⟩ := h _ hc
    let ι : C(U, X) := ⟨Subtype.val, continuous_subtypeVal⟩
    have hmem : ∀ s ∈ c.support, ∀ t, s t ∈ U := fun s hs t ↦
      hU (mem_iUnion₂.mpr ⟨s, hs, mem_range_self t⟩)
    let liftSimplex : ∀ s, s ∈ c.support →
        C(StdSimplex ℝ (Fin (m + 2)), U) :=
      fun s hs ↦ ⟨fun t ↦ ⟨s t, hmem s hs t⟩, s.continuous.subtype_mk (hmem s hs)⟩
    let c' : ConcreteChain ℤ U (m + 1) :=
      ∑ s ∈ c.support.attach,
        Finsupp.single (liftSimplex s.val s.property) (c s.val)
    have hmap_c' : concreteMapChain ℤ ι (m + 1) c' = c := by
      simp only [c', map_sum, concreteMapChain_single]
      have hcomp : ∀ s : {x // x ∈ c.support},
          ι.comp (liftSimplex s.val s.property) = s.val := fun s ↦
        ContinuousMap.ext fun _ ↦ rfl
      simp_rw [hcomp]
      rw [Finset.sum_attach c.support (fun s ↦ Finsupp.single s (c s))]
      exact Finsupp.sum_single c
    let L := concreteSingularChainComplex ℤ U
    let φ : L ⟶ K := concreteSingularChainMap ℤ ι
    have hφ_inj : ∀ k, Function.Injective (φ.f k) := fun k ↦
      Finsupp.mapDomain_injective fun s₁ s₂ h ↦
        ContinuousMap.ext fun t ↦ Subtype.ext (ContinuousMap.congr_fun h t)
    have hc'_ker : (L.sc (m + 1)).g c' = 0 := by
      let q := (ComplexShape.down ℕ).next (m + 1)
      apply hφ_inj q
      rw [map_zero]
      have hcomm := congrArg (fun f : L.X (m + 1) ⟶ K.X q ↦ f c') (φ.comm (m + 1) q)
      change (L.d (m + 1) q ≫ φ.f q) c' = 0
      rw [← hcomm]
      change (K.sc (m + 1)).g ((φ.f (m + 1)) c') = 0
      have hEq : (φ.f (m + 1)) c' = a.val := hmap_c'
      rw [hEq]
      exact a.property
    have _ : Subsingleton (SingularHomology ℤ U (m + 1)) :=
      contractible_singularHomology_subsingleton ℤ (Nat.succ_pos m)
    let eL : SingularHomology ℤ U (m + 1) ≅
        (L.sc (m + 1)).moduleCatLeftHomologyData.H :=
      (singularHomologyIsoConcrete ℤ U (m + 1)) ≪≫
        (L.sc (m + 1)).moduleCatHomologyIso
    have hsubL : Subsingleton (L.sc (m + 1)).moduleCatLeftHomologyData.H :=
      eL.toLinearEquiv.toEquiv.symm.subsingleton
    have hq0 : (Submodule.Quotient.mk ⟨c', hc'_ker⟩ :
        (L.sc (m + 1)).moduleCatLeftHomologyData.H) = 0 :=
      hsubL.elim _ _
    rw [Submodule.Quotient.mk_eq_zero] at hq0
    obtain ⟨w', hw'⟩ := hq0
    have hw'_val : (L.sc (m + 1)).f w' = c' := congrArg Subtype.val hw'
    rw [Submodule.Quotient.mk_eq_zero]
    let p := (ComplexShape.down ℕ).prev (m + 1)
    refine ⟨(φ.f p) w', Subtype.ext ?_⟩
    change (K.d p (m + 1)) ((φ.f p) w') = a.val
    have hcomm := congrArg (fun f : L.X p ⟶ K.X (m + 1) ↦ f w') (φ.comm p (m + 1))
    change (φ.f p ≫ K.d p (m + 1)) w' = a.val
    rw [hcomm]
    change (φ.f (m + 1)) ((L.sc (m + 1)).f w') = a.val
    rw [hw'_val]
    exact hmap_c'


namespace LocalModels

private theorem half_model {x : X} {n : ℕ} (h : ModelAt false x n) : ModelAt true x n := by
  cases n with
  | zero => exact h
  | succ n =>
    let e : (Fin (n + 1) → ℝ) ≃L[ℝ] ((Fin n → ℝ) × ℝ) :=
      ContinuousLinearEquiv.ofFinrankEq (by simp [Module.finrank_prod])
    have hi := IsOpenEmbedding.inclusion (Ioi_subset_Ici_self (a := (0 : ℝ)))
      (isOpen_Ioi.preimage continuous_subtypeVal)
    have he := IsOpenEmbedding.id (X := Fin n → ℝ) |>.prodMap
      (hi.comp Real.expOrderIso.toHomeomorph.isOpenEmbedding)
    obtain ⟨c, hx⟩ := At.change (show At x (Fin (n + 1) → ℝ) from h) e.toHomeomorph
    exact ⟨c.trans (he.toOpenPartialHomeomorph _), by simpa using hx⟩

/-- Open Euclidean charts can be taken in the interior of the half-space. -/
theorem half_fixed_of_fixed (h : Fixed false X) : Fixed true X := by
  obtain ⟨n, hn⟩ := h.out
  exact ⟨n, fun x ↦ half_model (hn x)⟩

/-- The change of coordinates can be made separately at each point. -/
theorem half_variable_of_variable (h : Variable false X) : Variable true X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := h.out x
  exact ⟨n, half_model hn⟩

private theorem contractible_of_convex {Y E : Type*} [TopologicalSpace Y] [NormedAddCommGroup E]
    [NormedSpace ℝ E] {f : Y → E} (hf : IsEmbedding f) (hc : Convex ℝ (range f)) :
    LocalHomotopy.LocalContractible Y := by
  intro y U hu
  rw [hf.isInducing.nhds_eq_comap] at hu
  obtain ⟨V, hv, hs⟩ := mem_comap.mp hu
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp hv
  let S := f ⁻¹' Metric.ball (f y) r
  have ho : IsOpen S := Metric.isOpen_ball.preimage hf.continuous
  have hy : y ∈ S := Metric.mem_ball_self hr
  refine ⟨S, ho.mem_nhds hy, ho, (preimage_mono hb).trans hs,
    (Homeomorph.contractibleSpace_iff (hf.homeomorphImage S)).mpr ?_⟩
  refine Convex.contractibleSpace ?_ ⟨_, mem_image_of_mem _ hy⟩
  unfold S
  rw [image_preimage_eq_inter_range]
  exact (convex_ball _ _).inter hc

/-- A half-space chart restricts to contractible relatively open balls. -/
theorem localContractible_of_half (h : Variable true X) :
    LocalHomotopy.LocalContractible X := by
  have aux {Y : Type} [TopologicalSpace Y] {x : X} (hx : At x Y)
      (ch : LocalHomotopy.LocalContractible Y) :
      ∀ U ∈ 𝓝 x, ∃ S ∈ 𝓝 x, IsOpen S ∧ S ⊆ U ∧ ContractibleSpace S := by
    intro U hu
    obtain ⟨e, he⟩ := hx
    have hy := e.map_source he
    have hh : e.symm ⁻¹' U ∈ 𝓝 (e x) := by
      rw [← mem_map, e.symm.map_nhds_eq hy, e.left_inv he]
      exact hu
    obtain ⟨S, hs, ho, ht, hc⟩ := ch _ _ (inter_mem (e.open_target.mem_nhds hy) hh)
    have hm := image_mem_map (m := e.symm) hs
    rw [e.symm.map_nhds_eq hy, e.left_inv he] at hm
    have ht' := ht.trans inter_subset_left
    exact ⟨_, hm, e.isOpen_image_symm_of_subset_target ho ht',
      image_subset_iff.mpr (ht.trans inter_subset_right),
      (Homeomorph.contractibleSpace_iff
        (e.symm.homeomorphOfImageSubsetSource ht' rfl)).mp hc⟩
  intro x
  obtain ⟨n, hn⟩ := h.out x
  cases n with
  | zero =>
    exact aux (show At x (Fin 0 → ℝ) from hn)
      (contractible_of_convex IsEmbedding.id (by rw [range_id]; exact convex_univ))
  | succ n =>
    apply aux (show At x ((Fin n → ℝ) × Ici (0 : ℝ)) from hn)
    apply contractible_of_convex (IsEmbedding.id.prodMap IsEmbedding.subtypeVal)
    rw [range_prodMap, range_id, Subtype.range_coe]
    exact convex_univ.prod (convex_Ici _)

end LocalModels

open BrownMonotone in
/-- Strong local homogeneity passes from an open cover to a regular space. -/
theorem StronglyLocallyHomogeneousSpace.of_open_cover [RegularSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ StronglyLocallyHomogeneousSpace U) :
    StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨U, hu, hxu, hU⟩ := h x
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    ((hu.inter hw).mem_nhds ⟨hxu, hx⟩)
  obtain ⟨V, hv, hxv, hvk, hh⟩ := hU.out ⟨x, hxu⟩ (Subtype.val ⁻¹' interior K)
    (isOpen_interior.preimage continuous_subtypeVal) (mem_interior_iff_mem_nhds.mpr hk)
  have hv' : Subtype.val '' V ⊆ K := image_subset_iff.mpr
    (hvk.trans (preimage_mono interior_subset))
  refine ⟨_, hu.isOpenEmbedding_subtypeVal.isOpenMap V hv, mem_image_of_mem _ hxv,
    hv'.trans (hs.trans inter_subset_right), ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  obtain ⟨e, he, he'⟩ := hh _ ha _ hb
  have hf (y : U) (hy : y.val ∉ K) : e y = y :=
    he' y (fun hm ↦ hy (hv' (mem_image_of_mem _ hm)))
  refine ⟨extendHomeomorph hu hc (hs.trans inter_subset_left) e hf, ?_, fun z hz ↦ ?_⟩
  · simp only [extendHomeomorph_apply_mem, he]
  by_cases hzu : z ∈ U
  · refine (extendEquiv_apply_mem e (⟨z, hzu⟩ : U)).trans ?_
    exact congrArg Subtype.val (he' _ (fun hm ↦ hz (mem_image_of_mem _ hm)))
  exact extendEquiv_apply_notMem e hzu

namespace GoodManifold

open OrdinalCombinatorics

variable (h : ClubGuessingStar)

private abbrev stages := constructedStages (Classical.choice h) stationaryLevels

/-- Each compact subset lies in one of the open copies of the plane. -/
theorem compact_in_plane (K : Set (Space h)) (hk : IsCompact K) :
    ∃ U : Set (Space h), IsOpen U ∧ K ⊆ U ∧ Nonempty (U ≃ₜ (ℝ × ℝ)) := by
  let D := (stages h).unionData
  let U := fun a ↦ range (D.inclusion a)
  have hm : Monotone U := by
    rintro a b hab x ⟨y, rfl⟩
    exact ⟨D.transition hab y, rfl⟩
  have hs : K ⊆ ⋃ a, U a := fun x _ ↦ by
    obtain ⟨a, y, rfl⟩ := D.exists_stage x
    exact mem_iUnion.mpr ⟨a, mem_range_self y⟩
  have ho : ∀ a, IsOpen (U a) := fun a ↦ (D.isOpenEmbedding_inclusion a).isOpen_range
  obtain ⟨a, ha⟩ := hk.elim_directed_cover U ho hs hm.directed_le
  exact ⟨U a, ho a, ha, ⟨(D.isOpenEmbedding_inclusion a).isEmbedding.toHomeomorph.symm.trans
    ((stages h).planeChart a)⟩⟩

private theorem in_contractible (K : Set (Space h)) (hk : IsCompact K) :
    ∃ U : Set (Space h), K ⊆ U ∧ ContractibleSpace U := by
  obtain ⟨U, -, hs, ⟨e⟩⟩ := compact_in_plane h K hk
  exact ⟨U, hs, (Homeomorph.contractibleSpace_iff e).mpr inferInstance⟩

/-- All sphere maps contract in open plane stages. -/
theorem weakContractible : LocalHomotopy.WeakContractible (Space h) :=
  LocalHomotopy.weakContractible_of_compact_subsets (in_contractible h)

/-- Every positive-dimensional cycle bounds in a plane stage. -/
theorem acyclic : AcyclicSpace (Space h) :=
  AcyclicSpace.of_compact_subsets (in_contractible h)

/-- Plane stages are charts of dimension two. -/
theorem charts : LocalModels.Fixed false (Space h) := by
  refine ⟨2, fun x ↦ ?_⟩
  obtain ⟨U, ho, hx, ⟨e⟩⟩ := (stages h).locallyEuclidean x
  have he := (LocalModels.self (⟨x, hx⟩ : U)).change
    (e.trans _root_.Homeomorph.finTwoArrow.symm)
  exact he.push ho.isOpenEmbedding_subtypeVal

/-- The plane stages give strong local homogeneity. -/
theorem stronglyLocal : StronglyLocallyHomogeneousSpace (Space h) := by
  apply StronglyLocallyHomogeneousSpace.of_open_cover
  intro x
  obtain ⟨U, ho, hx, ⟨e⟩⟩ := (stages h).locallyEuclidean x
  exact ⟨U, ho, hx, (Homeomorph.stronglyLocallyHomogeneousSpace_iff e).mpr HomeoGroups.plane_slh⟩

/-- Any two points after deletion are in a common punctured plane stage. -/
theorem no_cut_point : ¬HasCutPoint (Space h) := by
  intro hp
  obtain ⟨p, hpc⟩ := hp.exists_point
  apply hpc
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  obtain ⟨U, -, hs, ⟨e⟩⟩ := compact_in_plane h {p, x, y}
    (isCompact_singleton.insert x |>.insert p)
  let q : U := ⟨p, hs (by simp)⟩
  have hc : IsPreconnected ({q}ᶜ : Set U) := by
    apply e.isPreconnected_image.mp
    rw [e.image_compl, image_singleton]
    exact (Plane.isPathConnected_compl_singleton _).isConnected.isPreconnected
  refine ⟨_, ?_, ?_, ?_, hc.image Subtype.val continuous_subtypeVal.continuousOn⟩
  · rintro _ ⟨z, hz, rfl⟩ he
    exact hz (Subtype.ext he)
  · exact ⟨⟨x, hs (by simp)⟩, fun he ↦ hx (congrArg Subtype.val he), rfl⟩
  · exact ⟨⟨y, hs (by simp)⟩, fun he ↦ hy (congrArg Subtype.val he), rfl⟩

end GoodManifold

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.IsolatedComponent
section _Consolidated_005

/-!
# Adjoining an isolated point to a space with compact components

The new point is fixed by every homeomorphism. Each old component remains
in the original summand, where a retraction identifies it with its old copy.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

/-- Adding a unique isolated point preserves the abelian torsion group condition,
infinitely many open orbits and compactness of connected components. -/
theorem sum_unit_components {Y : Type} [TopologicalSpace Y] (h : ¬HasIsolatedPoint Y)
    [AbelianHomeomorphismGroup Y] [TorsionHomeomorphismGroup Y] [OpenOrbitsSpace Y]
    (hn : ¬FinitelyManyOrbitsSpace Y) (hc : ∀ y : Y, IsCompact (connectedComponent y)) :
    AbelianHomeomorphismGroup (Y ⊕ Unit) ∧ TorsionHomeomorphismGroup (Y ⊕ Unit) ∧
    OpenOrbitsSpace (Y ⊕ Unit) ∧ ¬FinitelyManyOrbitsSpace (Y ⊕ Unit) ∧
    ∀ x : Y ⊕ Unit, IsCompact (connectedComponent x) := by
  have hinv := sum_preserves_inl_of_noIso_discrete (Y := Unit) h
  have : AbelianHomeomorphismGroup Unit := subsingleton_abelianHomeomorphismGroup
  have : TorsionHomeomorphismGroup Unit := subsingleton_torsionHomeomorphismGroup
  have : OpenOrbitsSpace Unit := subsingleton_openOrbitsSpace
  refine ⟨sum_abelian_of_inv hinv, sum_torsion_of_inv hinv, sum_openOrbits,
    fun _ ↦ hn (sum_finitelyManyOrbits_reflects_of_inv hinv).1, ?_⟩
  rintro (y | u)
  · have hr : Continuous (Sum.elim id (fun _ : Unit ↦ y)) :=
      continuous_id.sumElim continuous_const
    refine ((hc y).image continuous_inl).of_isClosed_subset isClosed_connectedComponent ?_
    intro z hz
    obtain ⟨w, rfl⟩ := isClopen_range_inl.connectedComponent_subset (mem_range_self y) hz
    exact ⟨w, hr.mapsTo_connectedComponent (Sum.inl y) hz, rfl⟩
  · exact (isCompact_range continuous_inr).of_isClosed_subset isClosed_connectedComponent
      (isClopen_range_inr.connectedComponent_subset (mem_range_self u))

end TopologyByExample.HomeoGroups

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.MiscMoreEmbedding
section _Consolidated_006

/-!
# Finite-dimensional embeddings

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace EuclideanEmbeddable

open PolishSpaces

/-- The compact Hilbert cube cannot embed in a finite real power. -/
theorem noCube : ¬ EuclideanEmbeddable (ℕ → unitInterval) := by
  rintro ⟨ι, hi, f, hf⟩
  let _ := Fintype.ofFinite ι
  let n := Fintype.card ι
  let e : Fin n ≃ ι := (Fintype.equivFin ι).symm
  let φ : ℝ ≃o Ioo (-1 : ℝ) 1 := orderIsoIooNegOneOne ℝ
  let g : (ℕ → unitInterval) → Metric.closedBall (0 : Fin n → ℝ) 1 :=
    fun x ↦ ⟨fun i ↦ (φ (f x (e i))).val, by
      rw [Metric.mem_closedBall, dist_zero_right]
      apply (pi_norm_le_iff_of_nonneg zero_le_one).mpr
      intro i
      rw [Real.norm_eq_abs, abs_le]
      exact ⟨(φ _).property.1.le, (φ _).property.2.le⟩⟩
  have hg : Continuous g := Continuous.subtype_mk
    (continuous_pi fun i ↦ continuous_subtypeVal.comp
      (φ.continuous.comp ((continuous_apply (e i)).comp hf.continuous))) _
  have hinj : Function.Injective g := by
    intro x y h
    refine hf.injective (funext fun i ↦ ?_)
    obtain ⟨j, rfl⟩ := e.surjective i
    exact φ.injective (Subtype.ext (congrFun (congrArg Subtype.val h) j))
  let _ := CWComplexes.finiteDimensional_closedBall_fin n
  exact not_finiteDimensionalSpace_hilbertCube
    (finiteDimensionalSpace_of_isClosedEmbedding (hg.isClosedEmbedding hinj))

/-- The countable real power contains a Hilbert cube. -/
theorem noRealPower : ¬ EuclideanEmbeddable (ℕ → ℝ) := by
  let f : (ℕ → unitInterval) → (ℕ → ℝ) := fun x n ↦ x n
  have hc : Continuous f := continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)
  have hi : Function.Injective f := fun _ _ h ↦ funext fun i ↦ Subtype.ext (congrFun h i)
  exact fun h ↦ noCube (of_embedding (hc.isClosedEmbedding hi).isEmbedding h)

private lemma same_nat {m n : ℕ} (h : dist (m : ℝ) (n : ℝ) < 1) : m = n := by
  rw [Real.dist_eq, abs_lt] at h
  rcases lt_trichotomy m n with hmn | hmn | hmn
  · have : (m : ℝ) + 1 ≤ n := by exact_mod_cast hmn
    linarith
  · exact hmn
  · have : (n : ℝ) + 1 ≤ m := by exact_mod_cast hmn
    linarith

/-- Two extra coordinates repair the inverse at a countable closed discrete set. -/
theorem of_exceptional {X Y : Type} [TopologicalSpace X] [MetrizableSpace X]
    [TopologicalSpace Y] (hY : EuclideanEmbeddable Y)
    (f : X → Y) (hf : Continuous f) (hi : Function.Injective f)
    (s : Set X) [Countable s] [DiscreteTopology s] (hs : IsClosed s)
    (ho : ∀ x ∉ s, 𝓝 x = comap f (𝓝 (f x))) : EuclideanEmbeddable X := by
  let _ := metrizableSpaceMetric X
  obtain ⟨k, hk⟩ := Countable.exists_injective_nat s
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hs
    (⟨fun x ↦ (k x : ℝ), continuous_of_discreteTopology⟩ : C(s, ℝ))
  have eq (x : s) : g x = k x := DFunLike.congr_fun hg x
  let t := (fun a ↦ (a, g a)) '' s
  let d := fun x ↦ Metric.infDist (x, g x) t
  have hd : Continuous d :=
    (Metric.continuous_infDist_pt t).comp (continuous_id.prodMk g.continuous)
  let F := fun x ↦ (f x, g x, d x)
  have hF : Continuous F := hf.prodMk (g.continuous.prodMk hd)
  refine of_embedding (f := F) ⟨isInducing_iff_nhds.mpr ?_, fun _ _ h ↦ hi
    (congrArg Prod.fst h)⟩ (prod hY (prod real real))
  intro x
  refine le_antisymm (tendsto_iff_comap.mp (hF.continuousAt)) ?_
  by_cases hx : x ∈ s
  · have ht : (x, g x) ∈ t := ⟨x, hx, rfl⟩
    have hz : d x = 0 := Metric.infDist_zero_of_mem ht
    have h₁ : Tendsto g (comap F (𝓝 (F x))) (𝓝 (g x)) :=
      (continuous_fst.comp continuous_snd).continuousAt.tendsto.comp tendsto_comap
    have h₂ : Tendsto d (comap F (𝓝 (F x))) (𝓝 (d x)) :=
      (continuous_snd.comp continuous_snd).continuousAt.tendsto.comp tendsto_comap
    rw [hz] at h₂
    refine Metric.nhds_basis_ball.ge_iff.mpr fun ε hε ↦ ?_
    have hp : 0 < min ε (1 / 2 : ℝ) := by positivity
    filter_upwards [h₁ (Metric.ball_mem_nhds _ (show 0 < (1 / 2 : ℝ) by norm_num)),
      h₂ (gt_mem_nhds hp)] with y hy hy'
    obtain ⟨_, ⟨a, ha, rfl⟩, h⟩ := (Metric.infDist_lt_iff
      (show t.Nonempty from ⟨_, ht⟩)).mp hy'
    rw [Prod.dist_eq, max_lt_iff] at h
    have hae : a = x := by
      apply congrArg Subtype.val (hk (a₁ := (⟨a, ha⟩ : s)) (a₂ := ⟨x, hx⟩) ?_)
      apply same_nat
      rw [← eq, ← eq]
      change dist (g a) (g x) < 1
      have h₃ : dist (g y) (g a) < 1 / 2 := lt_of_lt_of_le h.2 (min_le_right ..)
      change dist (g y) (g x) < 1 / 2 at hy
      linarith [dist_triangle_left (g a) (g x) (g y), dist_comm (g a) (g y),
        dist_comm (g x) (g y)]
    subst a
    exact lt_of_lt_of_le h.1 (min_le_left ..)
  · rw [ho x hx]
    exact tendsto_iff_comap.mp (show Tendsto (Prod.fst ∘ F) _ _ from
      continuous_fst.continuousAt.tendsto.comp tendsto_comap)

open RationalTangentDisc in
/-- The usual plane coordinates require correction only at the rational boundary. -/
theorem rationalTangent : EuclideanEmbeddable RationalTangentDisc := by
  have hc : axisPart.Countable := by
    apply (countable_range ofRat).mono
    intro x hx
    obtain ⟨q, hq⟩ := exists_rat_of_mem_carrier x.val_mem hx
    exact ⟨q, val_injective hq.symm⟩
  let _ := hc.to_subtype
  have hf := Niemytzki.continuous_toPlane.comp continuous_val
  refine of_exceptional (prod real real) _ hf
    (Niemytzki.toPlane_injective.comp val_injective) axisPart
    (isClosed_eq hf.snd continuous_const) ?_
  intro x hx
  rw [nhds_eq_comap, Niemytzki.nhds_of_ne_zero hx, comap_comap]
  rfl

end EuclideanEmbeddable

namespace NestedRectangles

/-- The limit line would occupy a real interval approached by other rectangles. -/
theorem noRealLine : ¬ EmbeddableInRealLine NestedRectangles := by
  rintro ⟨f, hf⟩
  let l : ℝ → NestedRectangles := fun y ↦ ⟨(1, y), Or.inl (by simp)⟩
  have hl : Continuous l := (continuous_const.prodMk continuous_id).subtype_mk _
  have ne : f (l 0) ≠ f (l 1) :=
    fun h ↦ zero_ne_one (congrArg (fun x : NestedRectangles ↦ x.val.2) (hf.injective h))
  obtain ⟨a, b, hab⟩ : ∃ a b : ℝ, f (l a) < f (l b) :=
    ne.lt_or_gt.elim (fun h ↦ ⟨0, 1, h⟩) (fun h ↦ ⟨1, 0, h⟩)
  have sub : Icc (f (l a)) (f (l b)) ⊆ range (f ∘ l) :=
    (isPreconnected_range (hf.continuous.comp hl)).Icc_subset ⟨a, rfl⟩ ⟨b, rfl⟩
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨y, rfl⟩ := sub ⟨hac.le, hcb.le⟩
  let p := fun n ↦ ((halfWidth n, y) : ℝ × ℝ)
  have ht : Tendsto p atTop (𝓝 (l y).val) := tendsto_halfWidth.prodMk_nhds tendsto_const_nhds
  have hm : f ⁻¹' Ioo (f (l a)) (f (l b)) ∈ 𝓝 (l y) :=
    hf.continuous.continuousAt (Ioo_mem_nhds hac hcb)
  rw [IsEmbedding.subtypeVal.nhds_eq_comap] at hm
  obtain ⟨u, hu, hsub⟩ := hm
  obtain ⟨n, hnu, hn⟩ := ((ht.eventually hu).and
    (tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop |y|))).exists
  have hpn : p n ∈ nestedRectangles := Or.inr (mem_iUnion.mpr
    ⟨n, Or.inl ⟨abs_of_pos (halfWidth_pos n), hn.trans (by simp)⟩⟩)
  have hh : f ⟨p n, hpn⟩ ∈ Ioo (f (l a)) (f (l b)) := hsub hnu
  obtain ⟨z, hz⟩ := sub (Ioo_subset_Icc_self hh)
  exact (halfWidth_lt_one n).ne' (congrArg (fun x : NestedRectangles ↦ x.val.1)
    (hf.injective hz))

end NestedRectangles

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.MiscMoreRadial
section _Consolidated_007

/-!
# A one-dimensional CW structure on the radial interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace RadialInterval
open CWManifolds Metric

private def branch' (d : Slope) (t : ℝ) : Wedge := Collapse.mk zeroSet (t, d)

private theorem continuous_branch' (d : Slope) : Continuous (branch' d) :=
  Collapse.continuous_mk.comp (continuous_id.prodMk continuous_const)

private def time : Wedge → ℝ :=
  Quotient.lift Prod.fst (by
    intro x y h
    rcases (show x = y ∨ x ∈ zeroSet ∧ y ∈ zeroSet from h) with rfl | h
    · rfl
    · exact (mem_zeroSet.mp h.1).trans (mem_zeroSet.mp h.2).symm)

private theorem continuous_time : Continuous time :=
  Collapse.isQuotientMap_mk.continuous_iff.mpr continuous_fst

private def edge (d : Slope) (k : ℤ) : PartialEquiv (Fin 1 → ℝ) Wedge where
  toFun v := branch' d (realCell1Map k v)
  invFun x := (realCell1Map k).symm (time x)
  source := ball 0 1
  target := branch' d '' (realCell1Map k).target
  map_source' v hv := mem_image_of_mem _ ((realCell1Map k).map_source hv)
  map_target' := by
    rintro _ ⟨t, ht, rfl⟩
    exact (realCell1Map k).map_target ht
  left_inv' v hv := (realCell1Map k).left_inv hv
  right_inv' := by
    rintro _ ⟨t, ht, rfl⟩
    exact congrArg (branch' d) ((realCell1Map k).right_inv ht)

private theorem closed_edge (d : Slope) (k : ℤ) :
    edge d k '' closedBall 0 1 = branch' d '' Icc (k : ℝ) (k + 1) := by
  rw [← realCell1Map_image_closedBall, image_image]
  rfl

private abbrev Vertices := {x : Wedge // ∃ k : ℤ, time x = k}

private def vertex' (d : Slope) (k : ℤ) : Vertices := ⟨branch' d k, k, rfl⟩

private def node (x : Vertices) : PartialEquiv (Fin 0 → ℝ) Wedge where
  toFun _ := x.val
  invFun _ := Fin.elim0
  source := ball 0 1
  target := {x.val}
  map_source' _ _ := rfl
  map_target' _ _ := by
    rw [mem_ball_zero_iff]
    simp [Pi.norm_def]
  left_inv' v _ := by ext i; exact i.elim0
  right_inv' _ hx := hx.symm

private theorem nonintegral {k j : ℤ} {v : Fin 1 → ℝ} (hv : v ∈ ball 0 1) :
    realCell1Map k v ≠ (j : ℝ) := by
  have h := (realCell1Map k).map_source hv
  change (k : ℝ) < realCell1Map k v ∧ realCell1Map k v < k + 1 at h
  intro eq
  rw [eq] at h
  have h₁ : k < j := by exact_mod_cast h.1
  have h₂ : j < k + 1 := by exact_mod_cast h.2
  omega

private theorem closed_by_edges (A : Set Wedge) (h : ∀ d k,
    IsClosed (A ∩ edge d k '' closedBall 0 1)) : IsClosed A := by
  have htop : Tendsto ((↑) : ℤ → ℝ) atTop atTop := by
    refine tendsto_atTop.mpr fun x ↦ ?_
    obtain ⟨n, hn⟩ := exists_int_gt x
    exact (eventually_ge_atTop n).mono fun _ hk ↦ hn.le.trans (by exact_mod_cast hk)
  have hbot : Tendsto ((↑) : ℤ → ℝ) atBot atBot := by
    refine tendsto_atBot.mpr fun x ↦ ?_
    obtain ⟨n, hn⟩ := exists_int_lt x
    exact (eventually_le_atBot n).mono fun _ hk ↦ le_trans (by exact_mod_cast hk) hn.le
  have hp (d : Slope) : IsClosed (branch' d ⁻¹' A) := by
    have hlf := locallyFinite_Icc_of_tendsto htop (tendsto_atBot_add_const_right _ 1 hbot)
    let B := branch' d ⁻¹' A
    have he : B = ⋃ k : ℤ, B ∩ Icc (k : ℝ) (k + 1) := by
      exact Subset.antisymm (fun x hx ↦ mem_iUnion.mpr
        ⟨⌊x⌋, hx, Int.floor_le _, (Int.lt_floor_add_one _).le⟩)
        (iUnion_subset fun _ ↦ inter_subset_left)
    change IsClosed B
    rw [he]
    apply (hlf.subset fun _ ↦ inter_subset_right).isClosed_iUnion
    intro k
    have hinj : Function.Injective (branch' d) := Function.LeftInverse.injective
      (g := time) (fun _ ↦ rfl)
    have hh := (h d k).preimage (continuous_branch' d)
    rw [closed_edge, preimage_inter, preimage_image_eq _ hinj] at hh
    exact hh
  rw [← Collapse.isQuotientMap_mk.isClosed_preimage, ← isOpen_compl_iff, isOpen_prod_iff]
  intro t d htd
  refine ⟨(branch' d ⁻¹' A)ᶜ, {d}, (hp _).isOpen_compl, isOpen_discrete _, htd, rfl, ?_⟩
  rintro ⟨s, d'⟩ ⟨hs, hd⟩
  obtain rfl : d' = d := hd
  exact hs

private theorem node_ne_edge (x : Vertices) (d : Slope) (k : ℤ) {v : Fin 1 → ℝ}
    (hv : v ∈ ball 0 1) : edge d k v ≠ x.val := by
  obtain ⟨j, hj⟩ := x.property
  exact fun h ↦ nonintegral hv ((congrArg time h).trans hj)

private theorem edge_eq {d e : Slope} {j k : ℤ} {v w : Fin 1 → ℝ}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (h : edge d j v = edge e k w) :
    (d, j) = (e, k) := by
  have eq : (realCell1Map j v, d) = (realCell1Map k w, e) :=
    Collapse.eq_of_mk_eq_mk_of_notMem h (fun hz ↦ nonintegral (k := j) (j := 0) hv
      ((mem_zeroSet.mp hz).trans Int.cast_zero.symm))
  have ha : realCell1Map j v ∈ Ioo (j : ℝ) (j + 1) := (realCell1Map j).map_source hv
  have hb : realCell1Map k w ∈ Ioo (k : ℝ) (k + 1) := (realCell1Map k).map_source hw
  rw [(Prod.mk.inj eq).1] at ha
  have h₁ : j < k + 1 := by exact_mod_cast ha.1.trans hb.2
  have h₂ : k < j + 1 := by exact_mod_cast hb.1.trans ha.2
  exact Prod.ext (Prod.mk.inj eq).2 (show j = k by omega)

/-- Give each line the integer subdivision and identify all zero vertices. -/
theorem cwComplex : CWComplexSpace RadialInterval := by
  classical
  apply (Homeomorph.cwComplexSpace_iff homeomorphWedge).mpr
  refine ⟨(Homeomorph.t2Space_iff homeomorphWedge).mp inferInstance, ⟨CWComplex.mk
    (cell := fun n ↦ match n with | 0 => Vertices | 1 => Slope × ℤ | _ + 2 => Empty)
    (map := fun n ↦ match n with
      | 0 => node
      | 1 => fun i ↦ edge i.1 i.2
      | _ + 2 => Empty.elim)
    (source_eq := fun n i ↦ match n, i with | 0, _ => rfl | 1, _ => rfl)
    (continuousOn := fun n i ↦ match n, i with
      | 0, _ => continuousOn_const
      | 1, ⟨d, k⟩ => ((continuous_branch' d).comp (continuous_const.add
          (((continuous_apply 0).add continuous_const).div_const 2))).continuousOn)
    (continuousOn_symm := fun n i ↦ match n, i with
      | 0, _ => continuousOn_const
      | 1, ⟨d, k⟩ => (continuous_pi fun _ ↦
          (continuous_const.mul (continuous_time.sub continuous_const)).sub
            continuous_const).continuousOn)
    (pairwiseDisjoint' := by
      rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
      dsimp only [Function.onFun]
      rw [Set.disjoint_left]
      match n, i, m, j with
      | 0, x, 0, y =>
        rintro _ ⟨_, _, rfl⟩ ⟨_, _, he⟩
        have : y = x := Subtype.ext he
        exact hne (by subst y; rfl)
      | 0, x, 1, ⟨d, k⟩ =>
        rintro _ ⟨_, _, rfl⟩ ⟨v, hv, he⟩
        exact node_ne_edge x d k hv he
      | 1, ⟨d, k⟩, 0, x =>
        rintro _ ⟨v, hv, rfl⟩ ⟨_, _, he⟩
        exact node_ne_edge x d k hv he.symm
      | 1, ⟨d, k⟩, 1, ⟨e, j⟩ =>
        rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
        have eq := edge_eq (d := e) (j := j) (e := d) (k := k) hw hv he
        exact hne (by obtain ⟨rfl, rfl⟩ := Prod.mk.inj eq; rfl))
    (mapsTo' := fun n i ↦ match n, i with
      | 0, _ => ⟨fun _ ↦ ∅, fun v hv ↦ by
          rw [mem_sphere_zero_iff_norm] at hv
          simp [Pi.norm_def] at hv⟩
      | 1, ⟨d, k⟩ =>
        ⟨fun m ↦ match m with | 0 => {vertex' d k, vertex' d (k + 1)} | _ + 1 => ∅,
          fun v hv ↦ by
          have hv1 := mem_sphere_zero_iff_norm.mp hv
          have h1 : |v 0| = 1 := le_antisymm
            (by simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_eq hv1)
            (by
              rw [← hv1]
              exact (pi_norm_le_iff_of_nonneg (abs_nonneg _)).mpr fun i ↦ by
                fin_cases i; simp [Real.norm_eq_abs])
          refine mem_iUnion₂.mpr ⟨0, Nat.zero_lt_one, ?_⟩
          rcases (abs_eq zero_le_one).mp h1 with hpos | hneg
          · refine mem_iUnion₂.mpr ⟨vertex' d (k + 1), by simp,
              ⟨0, mem_closedBall_self zero_le_one, ?_⟩⟩
            exact congrArg (branch' d) (show ((k + 1 : ℤ) : ℝ) = realCell1Map k v by
              dsimp [realCell1Map]; push_cast; linarith)
          · refine mem_iUnion₂.mpr ⟨vertex' d k, by simp,
              ⟨0, mem_closedBall_self zero_le_one, ?_⟩⟩
            exact congrArg (branch' d) (show (k : ℝ) = realCell1Map k v by
              dsimp [realCell1Map]; linarith)⟩)
    (closed' := fun A _ hA ↦ closed_by_edges A fun d k ↦ hA 1 (d, k))
    (union' := by
      ext x
      obtain ⟨⟨t, d⟩, rfl⟩ := Collapse.surjective_mk x
      simp only [mem_iUnion, mem_univ, iff_true]
      refine ⟨1, (d, ⌊t⌋), ?_⟩
      change branch' d t ∈ edge d ⌊t⌋ '' closedBall 0 1
      rw [closed_edge]
      exact mem_image_of_mem _ ⟨Int.floor_le _, (Int.lt_floor_add_one _).le⟩)⟩⟩

end RadialInterval

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.OpenExtensionNetworkTransfers
section _Consolidated_008

/-!
# Open extensions: countable `π`-weight and countable `k`-networks

* The open extension of `X` has a countable `π`-base exactly when `X` does.
* If `X` has a countable `k`-network, so does its open extension.
* The free ultrafilter topology has no countable `π`-base: a countable family of members of a free
  ultrafilter cannot be a base of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenExtension

namespace TopologyByExample.SatX3

section OpenExtension

local notation "σ" => TopologyByExample.OpenExtension.some

variable {X : Type*} [TopologicalSpace X]

/-- A countable `π`-base of `X` gives one of its open extension: add the whole space. -/
theorem countablePiWeight_openExtension [h : CountablePiWeight X] :
    CountablePiWeight (OpenExtension X) := by
  obtain ⟨B, ⟨hBo, hBπ⟩, hBc⟩ := h.out
  refine ⟨⟨insert univ ((fun b ↦ σ '' b) '' B), ⟨?_, ?_⟩, (hBc.image _).insert _⟩⟩
  · rintro b (rfl | ⟨b, hb, rfl⟩)
    · exact ⟨isOpen_univ, univ_nonempty⟩
    · exact ⟨isOpen_image_some (hBo b hb).1, ((hBo b hb).2).image _⟩
  · intro V hV hne
    by_cases hp : (point : OpenExtension X) ∈ V
    · exact ⟨univ, mem_insert _ _, by rw [eq_univ_of_isOpen_of_point_mem hV hp]⟩
    · have hsub : V ⊆ range σ := by
        rw [range_some]
        intro z hz hzp
        exact hp (by rwa [mem_singleton_iff.mp hzp] at hz)
      obtain ⟨z, hz⟩ := hne
      obtain ⟨x, rfl⟩ := hsub hz
      obtain ⟨b, hb, hbV⟩ := hBπ (σ ⁻¹' V) hV.1 ⟨x, hz⟩
      refine ⟨σ '' b, mem_insert_of_mem _ ⟨b, hb, rfl⟩, ?_⟩
      calc σ '' b ⊆ σ '' (σ ⁻¹' V) := image_mono hbV
        _ ⊆ V := image_preimage_subset _ _

/-- A countable `π`-base of the open extension of `X` gives one of `X`. -/
theorem countablePiWeight_of_openExtension [h : CountablePiWeight (OpenExtension X)] :
    CountablePiWeight X := by
  obtain ⟨B, ⟨hBo, hBπ⟩, hBc⟩ := h.out
  refine ⟨⟨(fun b ↦ σ ⁻¹' b) '' {b ∈ B | (point : OpenExtension X) ∉ b}, ⟨?_, ?_⟩,
    (hBc.mono (sep_subset _ _)).image _⟩⟩
  · rintro _ ⟨b, ⟨hb, hpb⟩, rfl⟩
    refine ⟨(hBo b hb).1.1, ?_⟩
    obtain ⟨z, hz⟩ := (hBo b hb).2
    have hsub : z ∈ range σ := by
      rw [range_some]
      rintro (hzp : z = point)
      exact hpb (hzp ▸ hz)
    obtain ⟨x, rfl⟩ := hsub
    exact ⟨x, hz⟩
  · intro U hU hne
    obtain ⟨b, hb, hbU⟩ := hBπ (σ '' U) (isOpen_image_some hU) (hne.image _)
    have hpb : (point : OpenExtension X) ∉ b := fun hpb ↦ by
      obtain ⟨x, -, hx⟩ := hbU hpb
      exact point_ne_some x hx.symm
    refine ⟨σ ⁻¹' b, ⟨b, ⟨hb, hpb⟩, rfl⟩, ?_⟩
    intro x hx
    obtain ⟨y, hy, hyx⟩ := hbU hx
    exact some_injective hyx ▸ hy

/-- The open extension has a countable `π`-base exactly when the space does. -/
theorem countablePiWeight_openExtension_iff :
    CountablePiWeight (OpenExtension X) ↔ CountablePiWeight X :=
  ⟨fun _ ↦ countablePiWeight_of_openExtension, fun _ ↦ countablePiWeight_openExtension⟩

/-- A countable `k`-network of `X` gives one of its open extension: add the whole space. -/
theorem countableKNetwork_openExtension [h : CountableKNetwork X] :
    CountableKNetwork (OpenExtension X) := by
  obtain ⟨N, hNc, hN⟩ := h.out
  refine ⟨⟨insert univ ((fun n ↦ σ '' n) '' N), (hNc.image _).insert _, ?_⟩⟩
  intro K hK U hU hKU
  by_cases hp : (point : OpenExtension X) ∈ U
  · have hU' := eq_univ_of_isOpen_of_point_mem hU hp
    refine ⟨{univ}, by simp, finite_singleton _, ?_, ?_⟩
    · simp only [sUnion_singleton, subset_univ]
    · simp [hU']
  · have hsub : U ⊆ range σ := by
      rw [range_some]
      intro z hz hzp
      exact hp (by rwa [mem_singleton_iff.mp hzp] at hz)
    have hK' : IsCompact (σ ⁻¹' K) := by
      rw [isOpenEmbedding_some.isEmbedding.isCompact_iff,
        image_preimage_eq_of_subset (hKU.trans hsub)]
      exact hK
    obtain ⟨F, hFN, hFfin, hKF, hFU⟩ := hN _ hK' (σ ⁻¹' U) hU.1 (preimage_mono hKU)
    refine ⟨(fun n ↦ σ '' n) '' F, ?_, hFfin.image _, ?_, ?_⟩
    · rintro _ ⟨n, hn, rfl⟩
      exact mem_insert_of_mem _ ⟨n, hFN hn, rfl⟩
    · intro z hz
      obtain ⟨x, rfl⟩ := (hKU.trans hsub) hz
      obtain ⟨n, hn, hxn⟩ := mem_sUnion.mp (hKF (show x ∈ σ ⁻¹' K from hz))
      exact mem_sUnion.mpr ⟨σ '' n, ⟨n, hn, rfl⟩, ⟨x, hxn, rfl⟩⟩
    · rintro z ⟨_, ⟨n, hn, rfl⟩, ⟨x, hxn, rfl⟩⟩
      exact hFU (mem_sUnion.mpr ⟨n, hn, hxn⟩)

end OpenExtension

section Ultrafilter

open TopologyByExample.UltrafilterTopology

/-- The free ultrafilter topology has no countable `π`-base. -/
theorem not_countablePiWeight_ultrafilterTopology {F : Ultrafilter ℕ}
    (hF : (F : Filter ℕ) ≤ cofinite) : ¬CountablePiWeight (UltrafilterTopology F) := by
  rintro ⟨⟨B, ⟨hBo, hBπ⟩, hBc⟩⟩
  obtain ⟨b0, hb0, -⟩ := hBπ univ isOpen_univ ⟨(0 : ℕ), mem_univ _⟩
  obtain ⟨e, rfl⟩ := hBc.exists_eq_range ⟨b0, hb0⟩
  have hmem : ∀ n, e n ∈ filter F := fun n ↦
    mem_filter_of_isOpen (hBo _ ⟨n, rfl⟩).1 (hBo _ ⟨n, rfl⟩).2
  have hd : ∀ n, (⋂ k ∈ Iic n, e k) ∈ filter F := fun n ↦
    (Filter.biInter_mem (finite_Iic n)).mpr fun k _ ↦ hmem k
  have hinf : ∀ n, {x : ℕ | (x : UltrafilterTopology F) ∈ ⋂ k ∈ Iic n, e k}.Infinite :=
    fun n h ↦ notMem_filter_of_finite hF h (hd n)
  obtain ⟨φ, hφ, hφd⟩ := Filter.extraction_forall_of_frequently
    (P := fun n m ↦ (m : UltrafilterTopology F) ∈ ⋂ k ∈ Iic n, e k)
    fun n ↦ Nat.frequently_atTop_iff_infinite.mpr (hinf n)
  have hφe : ∀ n k, k ≤ n → (φ n : UltrafilterTopology F) ∈ e k := fun n k hk ↦ by
    exact mem_iInter₂.mp (hφd n) k (mem_Iic.mpr hk)
  let S : Set (UltrafilterTopology F) := range fun k : ℕ ↦ φ (2 * k)
  by_cases hS : S ∈ filter F
  · obtain ⟨b, hb, hbS⟩ := hBπ S (isOpen_iff.mpr (Or.inl hS)) ⟨_, ⟨0, rfl⟩⟩
    obtain ⟨n, rfl⟩ := hb
    obtain ⟨k, hk⟩ := hbS (hφe (2 * n + 1) n (by omega))
    have := hφ.injective hk
    omega
  · have hSc : Sᶜ ∈ filter F := (filter F).compl_mem_iff_notMem.mpr hS
    obtain ⟨b, hb, hbS⟩ := hBπ Sᶜ (isOpen_iff.mpr (Or.inl hSc)) (Filter.nonempty_of_mem hSc)
    obtain ⟨n, rfl⟩ := hb
    exact hbS (hφe (2 * n) n (by omega)) ⟨n, rfl⟩

/-- The free ultrafilter topology (at the hyperfilter) has no countable `π`-base. -/
theorem not_countablePiWeight_hyperfilter :
    ¬CountablePiWeight (UltrafilterTopology (hyperfilter ℕ)) :=
  not_countablePiWeight_ultrafilterTopology hyperfilter_le_cofinite

end Ultrafilter

end TopologyByExample.SatX3

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.SizeThreeGapResolutions
section _Consolidated_009

/-!
# Resolutions of elementary size-3 main-68 frontier gaps

Elementary two-premise implication theorems (`anticompact ∧ arc-connected ⇒ discrete`,
`anticompact ∧ locally-arc-connected ⇒ discrete`,
`locally-relatively-compact ∧ ultraconnected ⇒ compact`,
`weakly-locally-compact ∧ kc ⇒ locally-relatively-compact`,
`sigma-compact ∧ kc ⇒ metacompact`,
`regular ∧ sigma-locally-finite-base ⇒ paracompact`),
product transfer theorems for `¬HasCountableDispersionSet`,
countable dispersion sets for `CircleTwoOrigins`, `CountableStar`, and
`CountableMetricHedgehog`, and the Banach space `ℓ¹(Set (Set ℝ))` (`L1SuperContinuum`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.SizeThreeGapResolutions

universe u v

/-! ### 1. Anticompact + (locally) arc connected -/

/-- An anticompact arc-connected space has at most one point, since any injective path from
`[0, 1]` has an infinite compact range. -/
theorem subsingleton_of_anticompact_injectivelyPathConnected {X : Type u} [TopologicalSpace X]
    [AnticompactSpace X] [InjectivelyPathConnectedSpace X] : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  have hcomp : IsCompact (range p) := isCompact_range p.continuous
  have hfin : (range p).Finite := AnticompactSpace.finite_of_isCompact (range p) hcomp
  have hinf : (range p).Infinite := infinite_range_of_injective hp
  exact hinf hfin

/-- Every anticompact arc-connected space is discrete (in fact, a subsingleton). -/
theorem discreteTopology_of_anticompact_injectivelyPathConnected {X : Type u} [TopologicalSpace X]
    [AnticompactSpace X] [InjectivelyPathConnectedSpace X] : DiscreteTopology X := by
  have : Subsingleton X := subsingleton_of_anticompact_injectivelyPathConnected
  infer_instance

/-- Every anticompact locally arc-connected space is discrete. -/
theorem discreteTopology_of_anticompact_locallyInjectivelyPathConnected {X : Type u}
    [TopologicalSpace X]
    [AnticompactSpace X] [LocallyInjectivelyPathConnectedSpace X] : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨V, hVo, hxV, _, hVarc⟩
      := LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ trivial
  have : InjectivelyPathConnectedSpace V := hVarc
  have : AnticompactSpace V := ⟨fun K hK ↦ by
    have hK' : IsCompact (((↑) : V → X) '' K) := hK.image continuous_subtypeVal
    have hfin := AnticompactSpace.finite_of_isCompact _ hK'
    exact hfin.of_finite_image Subtype.val_injective.injOn⟩
  have : Subsingleton V := subsingleton_of_anticompact_injectivelyPathConnected (X := V)
  have hVeq : V = {x} := by
    ext y
    constructor
    · intro hyV
      exact congrArg Subtype.val (Subsingleton.elim (⟨y, hyV⟩ : V) ⟨x, hxV⟩)
    · rintro rfl; exact hxV
  rwa [← hVeq]

/-! ### 2. Locally relatively compact + ultraconnected ⇒ compact -/

/-- Every locally relatively compact ultraconnected space is compact. -/
theorem compactSpace_of_locallyRelativelyCompact_ultraconnected {X : Type u} [TopologicalSpace X]
    [LocallyRelativelyCompactSpace X] [UltraconnectedSpace X] : CompactSpace X := by
  by_cases hne : Nonempty X
  · obtain ⟨x⟩ := hne
    obtain ⟨U, hUo, hxU, hK⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    refine isCompact_univ_iff.mp (isCompact_iff_finite_subcover.mpr fun {ι} V hVo hVcov ↦ ?_)
    have hKcov : closure U ⊆ ⋃ i, V i := fun y _ ↦ hVcov (mem_univ y)
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover V hVo hKcov
    refine ⟨t, fun y _ ↦ ?_⟩
    by_contra hy
    have hcl2 : IsClosed (⋃ i ∈ t, V i)ᶜ := (isOpen_biUnion fun i _ ↦ hVo i).isClosed_compl
    obtain ⟨z, hz1, hz2⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
    have hzU : z ∈ closure U :=
      closure_minimal (singleton_subset_iff.mpr (subset_closure hxU)) isClosed_closure hz1
    have hzV : z ∈ (⋃ i ∈ t, V i)ᶜ :=
      closure_minimal (singleton_subset_iff.mpr hy) hcl2 hz2
    exact hzV (ht hzU)
  · have : IsEmpty X := not_nonempty_iff.mp hne
    infer_instance

/-! ### 3. Weakly locally compact + KC ⇒ locally relatively compact -/

/-- In a KC space, every compact neighborhood is closed, so weak local compactness implies
local relative compactness. -/
theorem locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc {X : Type u} [TopologicalSpace X]
    [WeaklyLocallyCompactSpace X] [KCSpace X] : LocallyRelativelyCompactSpace X := by
  rw [locallyRelativelyCompactSpace_iff_closed]
  intro x
  obtain ⟨K, hKcomp, hKnhds⟩ := exists_compact_mem_nhds x
  exact ⟨K, hKnhds, KCSpace.isClosed_of_isCompact K hKcomp, hKcomp⟩

/-! ### 4. Sigma-compact + KC ⇒ metacompact -/

/-- Every σ-compact KC space is metacompact: writing `X = ⋃ n, K n` with each `K n` compact
(hence closed by KC), covering each `K n \ ⋃_{i < n} K i` by finitely many open sets disjoint
from `⋃_{i < n} K i` yields a point-finite open refinement. -/
theorem metacompactSpace_of_sigmaCompact_kc {X : Type u} [TopologicalSpace X]
    [SigmaCompactSpace X] [KCSpace X] : MetacompactSpace X := by
  classical
  refine ⟨fun U hUo hUcov ↦ ?_⟩
  let K : ℕ → Set X := compactCovering X
  have hKc : ∀ n, IsCompact (K n) := isCompact_compactCovering X
  have hKcl : ∀ n, IsClosed (K n) := fun n ↦ KCSpace.isClosed_of_isCompact _ (hKc n)
  have hKcov : ∀ x : X, ∃ n, x ∈ K n := fun x ↦ by
    have : x ∈ ⋃ n, K n := by rw [iUnion_compactCovering]; trivial
    exact mem_iUnion.mp this
  let P : ℕ → Set X := fun n ↦ ⋃ i < n, K i
  have hPcl : ∀ n, IsClosed (P n) := fun n ↦
    (finite_lt_nat n).isClosed_biUnion fun i _ ↦ hKcl i
  have hUcov' : ∀ n, K n ⊆ ⋃ u ∈ U, u := fun n x _ ↦ by
    rw [← sUnion_eq_biUnion, hUcov]; trivial
  have hfin_sub : ∀ n, ∃ F : Finset (Set X), (∀ u ∈ F, u ∈ U) ∧ K n ⊆ ⋃ u ∈ F, u := fun n ↦ by
    obtain ⟨F, hFU, hFfin, hFK⟩ := (hKc n).elim_finite_subcover_image
      (fun u hu ↦ hUo u hu) (hUcov' n)
    refine ⟨hFfin.toFinset, fun u hu ↦ hFU (hFfin.mem_toFinset.mp hu), ?_⟩
    intro x hx
    obtain ⟨u, huF, hxu⟩ := mem_iUnion₂.mp (hFK hx)
    exact mem_iUnion₂.mpr ⟨u, hFfin.mem_toFinset.mpr huF, hxu⟩
  choose F hFU hFK using hfin_sub
  let V : Set (Set X) := ⋃ n : ℕ, (fun u : Set X ↦ u \ P n) '' (F n : Set (Set X))
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro v hv
    obtain ⟨n, u, huF, rfl⟩ := by simpa [V] using hv
    exact (hUo u (hFU n u huF)).sdiff (hPcl n)
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    let m := Nat.find (hKcov x)
    have hxm : x ∈ K m := Nat.find_spec (hKcov x)
    have hxP : x ∉ P m := by
      simp only [P, mem_iUnion]
      rintro ⟨i, hi, hxi⟩
      exact Nat.find_min (hKcov x) hi hxi
    obtain ⟨u, huF, hxu⟩ := mem_iUnion₂.mp (hFK m hxm)
    exact ⟨u \ P m, mem_iUnion.mpr ⟨m, u, huF, rfl⟩, hxu, hxP⟩
  · intro x
    obtain ⟨m, hxm⟩ := hKcov x
    have hsub : {v : V | x ∈ (v : Set X)} ⊆
        Subtype.val ⁻¹' (⋃ n ≤ m, (fun u : Set X ↦ u \ P n) '' (F n : Set (Set X))) := by
      rintro ⟨v, hv⟩ hxv
      obtain ⟨n, u, huF, rfl⟩ := by simpa [V] using hv
      have hnm : n ≤ m := by
        by_contra hlt
        have hmlt : m < n := Nat.lt_of_not_ge hlt
        exact hxv.2 (mem_iUnion₂.mpr ⟨m, hmlt, hxm⟩)
      exact mem_iUnion₂.mpr ⟨n, hnm, u, huF, rfl⟩
    have hfin_rhs : (⋃ n ≤ m, (fun u : Set X ↦ u \ P n) '' (F n : Set (Set X))).Finite :=
      (finite_le_nat m).biUnion fun n _ ↦ (F n).finite_toSet.image _
    exact (hfin_rhs.preimage Subtype.val_injective.injOn).subset hsub
  · rintro v hv
    obtain ⟨n, u, huF, rfl⟩ := by simpa [V] using hv
    exact ⟨u, hFU n u huF, sdiff_subset⟩

/-! ### 5. Regular + σ-locally finite base ⇒ paracompact -/

/-- Every regular space with a σ-locally finite base is pseudometrizable (Nagata–Smirnov),
hence paracompact. -/
theorem paracompactSpace_of_regular_sigmaLocallyFiniteBase {X : Type u} [TopologicalSpace X]
    [RegularSpace X] [SigmaLocallyFiniteBase X] : ParacompactSpace X := by
  have : PseudoMetrizableSpace X := pseudoMetrizableSpace_of_sigmaLocallyFiniteBase (X := X)
  let := TopologicalSpace.pseudoMetrizableSpacePseudoMetric X
  infer_instance

/-! ### 6. Product transfer for `¬HasCountableDispersionSet` -/

/-- If `X` is uncountable and `Y` is not totally disconnected, then `X × Y` has no countable
dispersion set: removing any countable set leaves some fiber `{x} × C` untouched. -/
theorem not_hasCountableDispersionSet_prod_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬Countable X) (hY : ¬TotallyDisconnectedSpace Y) :
    ¬HasCountableDispersionSet (X × Y) := by
  intro h
  obtain ⟨D, hDc, hDtd⟩ := h.exists_set
  have hYnot : ¬IsTotallyDisconnected (univ : Set Y) := fun htd ↦ hY ⟨htd⟩
  rw [IsTotallyDisconnected] at hYnot
  push Not at hYnot
  obtain ⟨C, _, hCpre, hCnotSub⟩ := hYnot
  have hpi1 : (Prod.fst '' D).Countable := hDc.image Prod.fst
  have hex : ∃ x : X, x ∉ Prod.fst '' D := by
    by_contra hall
    push Not at hall
    have huniv : (univ : Set X) = Prod.fst '' D := (eq_univ_of_forall hall).symm
    have hcu : (univ : Set X).Countable := huniv ▸ hpi1
    exact hX (countable_univ_iff.mp hcu)
  obtain ⟨x, hx⟩ := hex
  let S : Set (X × Y) := (fun y ↦ (x, y)) '' C
  have hSsub : S ⊆ Dᶜ := by
    rintro ⟨a, b⟩ ⟨y, _, hxy⟩ hD
    simp only [Prod.mk.injEq] at hxy
    exact hx ⟨(a, b), hD, hxy.1.symm⟩
  have hSpre : IsPreconnected S :=
    hCpre.image _ (continuous_const.prodMk continuous_id).continuousOn
  have hSsubsing : S.Subsingleton := hDtd S hSsub hSpre
  obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := hCnotSub
  have := hSsubsing ⟨y₁, hy₁, rfl⟩ ⟨y₂, hy₂, rfl⟩
  exact hne (Prod.mk.inj this).2

/-- Symmetric form of `not_hasCountableDispersionSet_prod_left`. -/
theorem not_hasCountableDispersionSet_prod_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬TotallyDisconnectedSpace X) (hY : ¬Countable Y) :
    ¬HasCountableDispersionSet (X × Y) := by
  intro h
  exact not_hasCountableDispersionSet_prod_left hY hX
    (hasCountableDispersionSet_of_homeomorph (Homeomorph.prodComm X Y) h)

/-! ### 7. Countable dispersion sets for `CircleTwoOrigins`, `CountableStar`, and
`CountableMetricHedgehog` -/

/-- Helper: if `f : X → Y` is continuous and injective on `Dᶜ`, and `f '' Dᶜ` is totally
disconnected, then `Dᶜ` is totally disconnected. -/
private lemma isTotallyDisconnected_of_continuous_injOn {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Continuous f)
    {D : Set X} (hinj : InjOn f Dᶜ) (htd : IsTotallyDisconnected (f '' Dᶜ)) :
    IsTotallyDisconnected Dᶜ := by
  intro S hSD hSpre
  have hsub : (f '' S).Subsingleton :=
    htd (f '' S) (image_mono hSD) (hSpre.image f hf.continuousOn)
  intro x hx y hy
  exact hinj (hSD hx) (hSD hy) (hsub ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- The circle with two origins has a countable dispersion set (pull back a countable dispersion
set of the circle together with the doubled point). -/
theorem circleTwoOrigins_hasCountableDispersionSet :
    HasCountableDispersionSet CircleTwoOrigins := by
  obtain ⟨D₀, hD₀c, hD₀td⟩ := PolishSpaces.circle_hasCountableDispersionSet.exists_set
  let f : CircleTwoOrigins → Circle := WithOrigins.proj
  have hf : Continuous f := WithOrigins.continuous_proj
  let D_circle : Set Circle := {1} ∪ D₀
  have hD_circle_count : D_circle.Countable := (countable_singleton _).union hD₀c
  let D : Set CircleTwoOrigins := f ⁻¹' D_circle
  have hD_count : D.Countable := by
    have hsub : D ⊆ (fun p : Circle × Bool ↦ WithOrigins.mk p.1 p.2) '' (D_circle ×ˢ Set.univ) := by
      intro z hz
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
      exact ⟨(x, i), ⟨hz, trivial⟩, rfl⟩
    exact ((hD_circle_count.prod (Set.to_countable Set.univ)).image _).mono hsub
  refine ⟨D, hD_count, ?_⟩
  have hinj : InjOn f Dᶜ := by
    intro z₁ hz₁ z₂ hz₂ hfeq
    obtain ⟨x₁, i₁, rfl⟩ := WithOrigins.exists_mk z₁
    obtain ⟨x₂, i₂, rfl⟩ := WithOrigins.exists_mk z₂
    simp only [f, WithOrigins.proj_mk] at hfeq
    subst hfeq
    have hx1 : x₁ ≠ 1 := fun h ↦ hz₁ (Or.inl h)
    exact WithOrigins.mk_eq_mk_of_ne hx1 i₁ i₂
  refine isTotallyDisconnected_of_continuous_injOn hf hinj ?_
  have hsub : f '' Dᶜ ⊆ D₀ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ hmem
    exact hz (Or.inr hmem)
  exact fun S hS hSp ↦ hD₀td S (hS.trans hsub) hSp

/-- The countable CW-star `⋁_{n : ℕ} [0, 1]` has a countable dispersion set (delete the center
and the rational points on every spoke). -/
theorem countableStar_hasCountableDispersionSet :
    HasCountableDispersionSet CountableStar := by
  let D : Set CountableStar :=
    {CWStar.center} ∪
      {x : CountableStar | ∃ (n : ℕ) (q : ℚ) (hq : (q : ℝ) ∈ Ioc (0 : ℝ) 1),
        x = CWStar.pt n ⟨q, hq⟩}
  have hD_count : D.Countable := by
    refine (countable_singleton _).union ?_
    have hsub : {x : CountableStar | ∃ (n : ℕ) (q : ℚ) (hq : (q : ℝ) ∈ Ioc (0 : ℝ) 1),
        x = CWStar.pt n ⟨q, hq⟩} ⊆
        Set.range (fun p : ℕ × {q : ℚ // (q : ℝ) ∈ Ioc (0 : ℝ) 1} ↦
          CWStar.pt p.1 ⟨(p.2.val : ℝ), p.2.property⟩) := by
      rintro x ⟨n, q, hq, rfl⟩
      exact ⟨(n, ⟨q, hq⟩), rfl⟩
    exact (countable_range _).mono hsub
  refine ⟨D, hD_count, ?_⟩
  intro S hSD hSpre x hx y hy
  by_contra hxy
  have hx_ne : x ≠ CWStar.center := fun h ↦ hSD hx (Or.inl h)
  have hy_ne : y ≠ CWStar.center := fun h ↦ hSD hy (Or.inl h)
  cases x with
  | center => exact hx_ne rfl
  | pt n r =>
    cases y with
    | center => exact hy_ne rfl
    | pt m s =>
      by_cases hnm : n = m
      · subst hnm
        have hrs : r.val ≠ s.val := fun h ↦ hxy (congrArg (CWStar.pt n) (Subtype.ext h))
        have hsep : ∀ (r' s' : Ioc (0 : ℝ) 1), CWStar.pt n r' ∈ S → CWStar.pt n s' ∈ S →
            r'.val < s'.val → False := by
          intro r' s' hr' hs' hlt
          obtain ⟨q, hrq, hqs⟩ := exists_rat_btwn hlt
          have hq_mem : (q : ℝ) ∈ Ioc (0 : ℝ) 1 :=
            ⟨lt_trans r'.property.1 hrq, le_trans hqs.le s'.property.2⟩
          let U' : Set CountableStar :=
            {z | ∃ t : Ioc (0 : ℝ) 1, z = CWStar.pt n t ∧ (q : ℝ) < t.val}
          let V' : Set CountableStar := (U' ∪ {CWStar.pt n ⟨q, hq_mem⟩})ᶜ
          have hU'_open : IsOpen U' := by
            rw [CWStar.isOpen_iff]
            intro k
            by_cases hkn : k = n
            · subst hkn
              have heq : CWStar.spoke k ⁻¹' U' = {t : I | (q : ℝ) < t.val} := by
                ext t
                simp only [mem_preimage, mem_ofPred_eq, CWStar.spoke, U']
                split_ifs with ht
                · constructor
                  · rintro ⟨_, h, _⟩; cases h
                  · intro h; rw [ht] at h; exact (not_lt.mpr hq_mem.1.le h).elim
                · constructor
                  · rintro ⟨t', ht', hqt⟩
                    cases ht'; exact hqt
                  · intro hqt
                    exact ⟨⟨t.val, lt_of_le_of_ne t.property.1 (Ne.symm ht), t.property.2⟩,
                      rfl, hqt⟩
              rw [heq]
              exact isOpen_lt continuous_const continuous_subtypeVal
            · have heq : CWStar.spoke k ⁻¹' U' = ∅ := by
                ext t
                simp only [mem_preimage, mem_empty_iff_false, iff_false, CWStar.spoke, U']
                split_ifs
                · rintro ⟨_, h, _⟩; cases h
                · rintro ⟨_, h, _⟩; exact hkn (CWStar.pt.inj h).1
              rw [heq]; exact isOpen_empty
          have hV'_open : IsOpen V' := by
            rw [CWStar.isOpen_iff]
            intro k
            by_cases hkn : k = n
            · subst hkn
              have heq : CWStar.spoke k ⁻¹' V' = {t : I | t.val < (q : ℝ)} := by
                ext t
                simp only [mem_preimage, mem_compl_iff, mem_union, mem_singleton_iff,
                  mem_ofPred_eq, CWStar.spoke, V', U']
                split_ifs with ht
                · simp only [ht, hq_mem.1, iff_true]
                  rintro (⟨_, h, _⟩ | h) <;> cases h
                · constructor
                  · intro hnot
                    by_contra hge
                    push Not at hge
                    rcases lt_or_eq_of_le hge with hgt | heq_q
                    · exact hnot (Or.inl ⟨_, rfl, hgt⟩)
                    · apply hnot; right; congr 1; exact Subtype.ext heq_q.symm
                  · intro hlt_q hmem
                    rcases hmem with ⟨t', ht', hqt⟩ | heq_q
                    · cases ht'; exact not_lt.mpr hlt_q.le hqt
                    · have := congrArg Subtype.val (CWStar.pt.inj heq_q).2
                      exact ne_of_lt hlt_q this
              rw [heq]
              exact isOpen_lt continuous_subtypeVal continuous_const
            · have heq : CWStar.spoke k ⁻¹' V' = Set.univ := by
                ext t
                simp only [mem_preimage, mem_compl_iff, mem_union, mem_singleton_iff,
                  CWStar.spoke, V', U']
                split_ifs
                · simp only [mem_univ, iff_true]
                  rintro (⟨_, h, _⟩ | h) <;> cases h
                · simp only [mem_univ, iff_true]
                  rintro (⟨_, h, _⟩ | h)
                  · exact hkn (CWStar.pt.inj h).1
                  · exact hkn (CWStar.pt.inj h).1
              rw [heq]; exact isOpen_univ
          have hSsub : S ⊆ U' ∪ V' := by
            intro z hz
            by_cases hU : z ∈ U'
            · exact Or.inl hU
            · right
              intro hmem
              rcases hmem with hmem | rfl
              · exact hU hmem
              · exact hSD hz (Or.inr ⟨n, q, hq_mem, rfl⟩)
          have hU'S : (S ∩ U').Nonempty := ⟨CWStar.pt n s', hs', ⟨s', rfl, hqs⟩⟩
          have hV'S : (S ∩ V').Nonempty := by
            refine ⟨CWStar.pt n r', hr', ?_⟩
            rintro (⟨t', ht', hqt⟩ | heq_q)
            · cases ht'; exact not_lt.mpr hrq.le hqt
            · have := congrArg Subtype.val (CWStar.pt.inj heq_q).2
              exact ne_of_lt hrq this
          obtain ⟨z, _, hzU', hzV'⟩ := hSpre U' V' hU'_open hV'_open hSsub hU'S hV'S
          exact hzV' (Or.inl hzU')
        rcases lt_or_gt_of_ne hrs with hlt | hgt
        · exact hsep r s hx hy hlt
        · exact hsep s r hy hx hgt
      · let U' : Set CountableStar := {z | ∃ t : Ioc (0 : ℝ) 1, z = CWStar.pt n t}
        let V' : Set CountableStar := {z | ∃ k t, k ≠ n ∧ z = CWStar.pt k t}
        have hU'_open : IsOpen U' := by
          rw [CWStar.isOpen_iff]
          intro k
          by_cases hkn : k = n
          · subst hkn
            have heq : CWStar.spoke k ⁻¹' U' = {t : I | (0 : ℝ) < t.val} := by
              ext t
              simp only [mem_preimage, mem_ofPred_eq, CWStar.spoke, U']
              split_ifs with ht
              · simp only [ht, lt_self_iff_false, iff_false]
                rintro ⟨_, h⟩; cases h
              · exact ⟨fun _ ↦ lt_of_le_of_ne t.property.1 (Ne.symm ht), fun _ ↦ ⟨_, rfl⟩⟩
            rw [heq]
            exact isOpen_lt continuous_const continuous_subtypeVal
          · have heq : CWStar.spoke k ⁻¹' U' = ∅ := by
              ext t
              simp only [mem_preimage, mem_empty_iff_false, iff_false, CWStar.spoke, U']
              split_ifs
              · rintro ⟨_, h⟩; cases h
              · rintro ⟨_, h⟩; exact hkn (CWStar.pt.inj h).1
            rw [heq]; exact isOpen_empty
        have hV'_open : IsOpen V' := by
          rw [CWStar.isOpen_iff]
          intro k
          by_cases hkn : k = n
          · subst hkn
            have heq : CWStar.spoke k ⁻¹' V' = ∅ := by
              ext t
              simp only [mem_preimage, mem_empty_iff_false, iff_false, CWStar.spoke, V']
              split_ifs
              · rintro ⟨_, _, _, h⟩; cases h
              · rintro ⟨_, _, hne, h⟩; exact hne (CWStar.pt.inj h).1.symm
            rw [heq]; exact isOpen_empty
          · have heq : CWStar.spoke k ⁻¹' V' = {t : I | (0 : ℝ) < t.val} := by
              ext t
              simp only [mem_preimage, mem_ofPred_eq, CWStar.spoke, V']
              split_ifs with ht
              · simp only [ht, lt_self_iff_false, iff_false]
                rintro ⟨_, _, _, h⟩; cases h
              · exact ⟨fun _ ↦ lt_of_le_of_ne t.property.1 (Ne.symm ht),
                  fun _ ↦ ⟨k, _, hkn, rfl⟩⟩
            rw [heq]
            exact isOpen_lt continuous_const continuous_subtypeVal
        have hSsub : S ⊆ U' ∪ V' := by
          intro z hz
          cases z with
          | center => exact (hSD hz (Or.inl rfl)).elim
          | pt k t =>
            by_cases hkn : k = n
            · subst hkn; exact Or.inl ⟨t, rfl⟩
            · exact Or.inr ⟨k, t, hkn, rfl⟩
        have hU'S : (S ∩ U').Nonempty := ⟨CWStar.pt n r, hx, ⟨r, rfl⟩⟩
        have hV'S : (S ∩ V').Nonempty := ⟨CWStar.pt m s, hy, ⟨m, s, Ne.symm hnm, rfl⟩⟩
        obtain ⟨z, _, ⟨t₁, hz1⟩, ⟨k, t₂, hkn, hz2⟩⟩ := hSpre U' V' hU'_open hV'_open hSsub hU'S hV'S
        rw [hz1] at hz2
        exact hkn (CWStar.pt.inj hz2).1.symm

/-- The countable metric hedgehog in `ℓ¹(ℕ)` has a countable dispersion set (delete `0` and all
points with a rational nonzero coordinate). -/
theorem countableMetricHedgehog_hasCountableDispersionSet :
    HasCountableDispersionSet Spaces.CountableMetricHedgehog.Hedgehog := by
  let H := Spaces.CountableMetricHedgehog.Hedgehog
  let D : Set H := {x : H | (x : Spaces.CountableMetricHedgehog.E) = 0 ∨
    ∃ (n : ℕ) (q : ℚ), q ≠ 0 ∧ (x : Spaces.CountableMetricHedgehog.E) n = (q : ℝ)}
  have hD_count : D.Countable := by
    let S₀ : Set H := {x : H | (x : Spaces.CountableMetricHedgehog.E) = 0}
    have hS₀ : S₀.Countable :=
      Set.Subsingleton.countable fun a ha b hb ↦ Subtype.ext (ha.trans hb.symm)
    let S₁ : Set H := {x : H | ∃ (n : ℕ) (q : ℚ), q ≠ 0 ∧
      (x : Spaces.CountableMetricHedgehog.E) n = (q : ℝ)}
    have hS₁ : S₁.Countable := by
      have hsub : S₁ ⊆ ⋃ p : ℕ × {q : ℚ // q ≠ 0},
          {x : H | (x : Spaces.CountableMetricHedgehog.E) p.1 = (p.2.val : ℝ)} := by
        rintro x ⟨n, q, hq, hxn⟩
        exact mem_iUnion.mpr ⟨(n, ⟨q, hq⟩), hxn⟩
      refine (Set.countable_iUnion fun p ↦ Set.Subsingleton.countable fun a ha b hb ↦ ?_).mono hsub
      apply Subtype.ext
      ext j
      by_cases hjp : j = p.1
      · subst hjp; exact ha.trans hb.symm
      · have hne : ((p.2.val : ℚ) : ℝ) ≠ 0 := by exact_mod_cast p.2.property
        have ha0 : (a : Spaces.CountableMetricHedgehog.E) j = 0 :=
          (a.property.2 p.1 j (Ne.symm hjp)).resolve_left (by rw [ha]; exact hne)
        have hb0 : (b : Spaces.CountableMetricHedgehog.E) j = 0 :=
          (b.property.2 p.1 j (Ne.symm hjp)).resolve_left (by rw [hb]; exact hne)
        exact ha0.trans hb0.symm
    exact hS₀.union hS₁
  refine ⟨D, hD_count, ?_⟩
  intro S hSD hSpre x hx y hy
  by_contra hxy
  have hx0 : (x : Spaces.CountableMetricHedgehog.E) ≠ 0 := fun h ↦ hSD hx (Or.inl h)
  have hy0 : (y : Spaces.CountableMetricHedgehog.E) ≠ 0 := fun h ↦ hSD hy (Or.inl h)
  have hex_i : ∃ i : ℕ, (x : Spaces.CountableMetricHedgehog.E) i ≠ 0 := by
    by_contra hall; push Not at hall
    exact hx0 (by ext i; exact hall i)
  obtain ⟨i, hxi_ne⟩ := hex_i
  have hxi_pos : 0 < (x : Spaces.CountableMetricHedgehog.E) i :=
    lt_of_le_of_ne (x.property.1 i).1 (Ne.symm hxi_ne)
  have hcont_i : Continuous (fun z : H ↦ (z : Spaces.CountableMetricHedgehog.E) i) :=
    (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 i).continuous.comp continuous_subtypeVal
  by_cases hyi : (y : Spaces.CountableMetricHedgehog.E) i = 0
  · obtain ⟨q, hq0, hqx⟩ := exists_rat_btwn hxi_pos
    let U : Set H := {z | (q : ℝ) < (z : Spaces.CountableMetricHedgehog.E) i}
    let V : Set H := {z | (z : Spaces.CountableMetricHedgehog.E) i < (q : ℝ)}
    have hU : IsOpen U := isOpen_lt continuous_const hcont_i
    have hV : IsOpen V := isOpen_lt hcont_i continuous_const
    have hSsub : S ⊆ U ∪ V := by
      intro z hz
      rcases lt_trichotomy ((z : Spaces.CountableMetricHedgehog.E) i) (q : ℝ) with h | h | h
      · exact Or.inr h
      · exfalso
        have hqne : q ≠ 0 := by exact_mod_cast hq0.ne'
        exact hSD hz (Or.inr ⟨i, q, hqne, h⟩)
      · exact Or.inl h
    have hyV : y ∈ V := show (y : Spaces.CountableMetricHedgehog.E) i < (q : ℝ) by
      rw [hyi]; exact hq0
    obtain ⟨z, _, hzU, hzV⟩ := hSpre U V hU hV hSsub ⟨x, hx, hqx⟩ ⟨y, hy, hyV⟩
    exact lt_asymm (show (q : ℝ) < (z : Spaces.CountableMetricHedgehog.E) i from hzU)
      (show (z : Spaces.CountableMetricHedgehog.E) i < (q : ℝ) from hzV)
  · have hne_i : (x : Spaces.CountableMetricHedgehog.E) i ≠
        (y : Spaces.CountableMetricHedgehog.E) i := by
      intro heq
      apply hxy; apply Subtype.ext; ext j
      by_cases hji : j = i
      · subst hji; exact heq
      · have hxj := (x.property.2 i j (Ne.symm hji)).resolve_left hxi_ne
        have hyj := (y.property.2 i j (Ne.symm hji)).resolve_left hyi
        exact hxj.trans hyj.symm
    have hyi_pos : 0 < (y : Spaces.CountableMetricHedgehog.E) i :=
      lt_of_le_of_ne (y.property.1 i).1 (Ne.symm hyi)
    have hsep : ∀ (a b : H), a ∈ S → b ∈ S →
        0 < (a : Spaces.CountableMetricHedgehog.E) i →
        (a : Spaces.CountableMetricHedgehog.E) i < (b : Spaces.CountableMetricHedgehog.E) i →
        False := by
      intro a b ha hb hai_pos hlt
      obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hlt
      have hq0 : (0 : ℝ) < q := lt_trans hai_pos haq
      let U : Set H := {z | (q : ℝ) < (z : Spaces.CountableMetricHedgehog.E) i}
      let V : Set H := {z | (z : Spaces.CountableMetricHedgehog.E) i < (q : ℝ)}
      have hU : IsOpen U := isOpen_lt continuous_const hcont_i
      have hV : IsOpen V := isOpen_lt hcont_i continuous_const
      have hSsub : S ⊆ U ∪ V := by
        intro z hz
        rcases lt_trichotomy ((z : Spaces.CountableMetricHedgehog.E) i) (q : ℝ) with h | h | h
        · exact Or.inr h
        · exfalso
          have hqne : q ≠ 0 := by exact_mod_cast hq0.ne'
          exact hSD hz (Or.inr ⟨i, q, hqne, h⟩)
        · exact Or.inl h
      obtain ⟨z, _, hzU, hzV⟩ := hSpre U V hU hV hSsub ⟨b, hb, hqb⟩ ⟨a, ha, haq⟩
      exact lt_asymm (show (q : ℝ) < (z : Spaces.CountableMetricHedgehog.E) i from hzU)
        (show (z : Spaces.CountableMetricHedgehog.E) i < (q : ℝ) from hzV)
    rcases lt_or_gt_of_ne hne_i with hlt | hgt
    · exact hsep x y hx hy hxi_pos hlt
    · exact hsep y x hy hx hyi_pos hgt

/-! ### 8. The Banach space `ℓ¹(Set (Set ℝ))` (`L1SuperContinuum`) -/

/-- The Banach space `ℓ¹(Set (Set ℝ))`: completely metrizable, arc connected, locally arc
connected, and of cardinality strictly greater than `2^𝔠`. -/
abbrev L1SuperContinuum : Type := lp (fun _ : SizeTwoGapResolutions.SuperContinuum ↦ ℝ) 1

/-- `L1SuperContinuum` is completely metrizable (as a Banach space). -/
theorem l1SuperContinuum_completelyMetrizable :
    IsCompletelyMetrizableSpace L1SuperContinuum := inferInstance

/-- `L1SuperContinuum` is arc connected (every normed real vector space is). -/
theorem l1SuperContinuum_injectivelyPathConnected : InjectivelyPathConnectedSpace L1SuperContinuum
    := by
  refine ⟨fun x y hxy ↦ ?_⟩
  refine ⟨⟨⟨fun t ↦ (1 - (t : ℝ)) • x + (t : ℝ) • y, ?_⟩, ?_, ?_⟩, ?_⟩
  · fun_prop
  · simp
  · simp
  · intro s t hst
    apply Subtype.ext
    have hdiff : ((t : ℝ) - (s : ℝ)) • (y - x) = 0 := by
      have h1 : (1 - (s : ℝ)) • x + (s : ℝ) • y = (1 - (t : ℝ)) • x + (t : ℝ) • y := hst
      calc ((t : ℝ) - (s : ℝ)) • (y - x)
          = ((1 - (t : ℝ)) • x + (t : ℝ) • y) - ((1 - (s : ℝ)) • x + (s : ℝ) • y) := by
            module
        _ = 0 := sub_eq_zero.mpr h1.symm
    rcases smul_eq_zero.mp hdiff with hst0 | hyx
    · linarith
    · exact (hxy (sub_eq_zero.mp hyx).symm).elim

/-- `L1SuperContinuum` is locally arc connected (every normed real vector space is). -/
theorem l1SuperContinuum_locallyInjectivelyPathConnected : LocallyInjectivelyPathConnectedSpace
    L1SuperContinuum :=
  locallyInjectivelyPathConnectedSpace_of_normedSpace

/-- `L1SuperContinuum` has cardinality strictly greater than `2^𝔠`, via the basis vectors
`lp.single 1 i 1`. -/
theorem l1SuperContinuum_not_cardinalityAtMostTwoToC :
    ¬(Cardinal.mk L1SuperContinuum ≤ 2 ^ Cardinal.continuum) := by
  intro hle
  have hinj : Function.Injective (fun i : SizeTwoGapResolutions.SuperContinuum ↦
      lp.single (p := 1) (E := fun _ : SizeTwoGapResolutions.SuperContinuum ↦ ℝ) i (1 : ℝ)) := by
    intro i j hij
    by_contra hne
    have h1 := congrArg (fun f : L1SuperContinuum ↦ f i) hij
    simp [lp.single_apply, hne] at h1
  have hle' : Cardinal.mk SizeTwoGapResolutions.SuperContinuum ≤ 2 ^ continuum :=
    le_trans (Cardinal.mk_le_of_injective hinj) hle
  exact SizeTwoGapResolutions.superContinuum_not_cardinalityAtMostTwoToContinuum hle'

/-! ### 9. Continuum Hypothesis: cardinality `< 𝔠` implies countable -/

/-- Under the Continuum Hypothesis (`𝔠 = ℵ₁`), every type of cardinality strictly less than `𝔠`
is countable. -/
theorem countable_of_ch_cardinalityLessThanContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) {X : Type u}
    (h : Cardinal.mk X < Cardinal.continuum.{u}) : Countable X := by
  have hCHu : Cardinal.continuum.{u} = Cardinal.aleph.{u} 1 := by
    have := congrArg Cardinal.lift.{u, 0} hCH
    simpa [Cardinal.lift_continuum, Cardinal.lift_aleph] using this
  rw [hCHu, ← Cardinal.succ_aleph0] at h
  exact Cardinal.mk_le_aleph0_iff.mp (Order.lt_succ_iff.mp h)

end TopologyByExample.SizeThreeGapResolutions

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CuratedHundredResolutions
section _Consolidated_010

/-!
# High-leverage resolutions for the curated 100-property frontier

Elementary theorems and rigidity facts closing top-impact hubs in the curated 100-property
size $\le 3$ frontier:

* `TopologyByExample.subsingleton_rigidSpace`: every subsingleton space is rigid.
* `TopologyByExample.anticompact_injectivelyPathConnected_subsingleton`: an anticompact
arc-connected space
  is a subsingleton.
* `TopologyByExample.injectivelyPathConnected_not_hasNontrivialConvergentSequence_subsingleton`: an
  arc-connected space without a nontrivial convergent sequence is a subsingleton.
* `TopologyByExample.finite_wellFilteredSpace`: every finite topological space is well-filtered.
* `TopologyByExample.closedRayOmegaOne_rigidSpace`,
  `TopologyByExample.rightOrderOmegaOne_rigidSpace`,
  `TopologyByExample.leftRayOmegaOne_rigidSpace`: the closed-ray, right-order, and left-ray
  topologies on $\omega_1$ are rigid.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

universe u

/-- Every subsingleton topological space is rigid. -/
theorem subsingleton_rigidSpace {X : Type u} [TopologicalSpace X] [Subsingleton X] :
    RigidSpace X :=
  ⟨fun _ ↦ Homeomorph.ext fun _ ↦ Subsingleton.elim _ _⟩

/-- Every anticompact arc-connected space is a subsingleton. -/
theorem anticompact_injectivelyPathConnected_subsingleton {X : Type u} [TopologicalSpace X]
    [AnticompactSpace X] [InjectivelyPathConnectedSpace X] : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp_inj⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  have hfin : (range p).Finite :=
    AnticompactSpace.finite_of_isCompact (range p) (isCompact_range p.continuous)
  have hinf : (range p).Infinite := Set.infinite_range_of_injective hp_inj
  exact hinf hfin

/-- Every arc-connected space with no nontrivial convergent sequence is a subsingleton. -/
theorem injectivelyPathConnected_not_hasNontrivialConvergentSequence_subsingleton {X : Type u}
    [TopologicalSpace X] [InjectivelyPathConnectedSpace X]
        (hno : ¬ HasNontrivialConvergentSequence X) :
    Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp_inj⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  apply hno
  let u : ℕ → unitInterval := fun n ↦
    ⟨1 / ((n : ℝ) + 1), by positivity, by
      rw [div_le_one (by positivity)]
      linarith⟩
  have hu_inj : Function.Injective u := by
    intro m n hmn
    have hval : (1 : ℝ) / ((m : ℝ) + 1) = 1 / ((n : ℝ) + 1) := congrArg Subtype.val hmn
    have h1 : (m : ℝ) + 1 = (n : ℝ) + 1 := by
      have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
      have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      field_simp at hval
      linarith
    exact Nat.cast_injective (by linarith : (m : ℝ) = (n : ℝ))
  have hu_tend : Tendsto u atTop (𝓝 (0 : unitInterval)) := by
    rw [tendsto_subtype_rng]
    simpa [u] using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  refine ⟨p ∘ u, p 0, hp_inj.comp hu_inj, ?_⟩
  exact (p.continuous.tendsto 0).comp hu_tend

/-- Every finite topological space is well-filtered. -/
theorem finite_wellFilteredSpace {X : Type u} [TopologicalSpace X] [Finite X] :
    WellFilteredSpace X := by
  refine ⟨fun 𝒦 hne hdir _ U _ hsub ↦ ?_⟩
  classical
  let s : Finset (Set X) := (Set.toFinite 𝒦).toFinset
  have hs_ne : s.Nonempty := by
    obtain ⟨K, hK⟩ := hne
    exact ⟨K, (Set.Finite.mem_toFinset _).mpr hK⟩
  have hs_sub : ∀ K ∈ s, K ∈ 𝒦 := fun K hK ↦ (Set.Finite.mem_toFinset _).mp hK
  obtain ⟨K₀, hK₀, hmin⟩ : ∃ K₀ ∈ 𝒦, ∀ K ∈ s, K₀ ⊆ K := by
    revert hs_ne hs_sub
    refine Finset.induction_on s (fun h _ ↦ absurd h Finset.not_nonempty_empty) ?_
    intro a t hat ih _ hsub_at
    have ha : a ∈ 𝒦 := hsub_at a (Finset.mem_insert_self a t)
    by_cases ht : t.Nonempty
    · obtain ⟨K₁, hK₁, hK₁min⟩ := ih ht (fun K hK ↦ hsub_at K (Finset.mem_insert_of_mem hK))
      obtain ⟨K₂, hK₂, hK₂a, hK₂1⟩ := hdir a ha K₁ hK₁
      refine ⟨K₂, hK₂, fun K hK ↦ ?_⟩
      rcases Finset.mem_insert.mp hK with rfl | hKt
      · exact hK₂a
      · exact hK₂1.trans (hK₁min K hKt)
    · refine ⟨a, ha, fun K hK ↦ ?_⟩
      rcases Finset.mem_insert.mp hK with rfl | hKt
      · exact Subset.rfl
      · exact absurd ⟨K, hKt⟩ ht
  refine ⟨K₀, hK₀, Subset.trans (fun x hx ↦ ?_) hsub⟩
  exact mem_sInter.mpr fun K hK ↦ hmin K ((Set.Finite.mem_toFinset _).mpr hK) hx

/-- Every order automorphism of a well-ordered type is the identity. -/
private theorem orderIso_eq_refl_of_wellFoundedLT {α : Type u} [LinearOrder α] [WellFoundedLT α]
    (e : α ≃o α) : ∀ x : α, e x = x := by
  have hle : ∀ (g : α ≃o α) (x : α), x ≤ g x := fun g x ↦ by
    induction x using WellFoundedLT.induction with
    | ind x ih =>
      by_contra h
      have hlt : g x < x := lt_of_not_ge h
      have h1 : g x ≤ g (g x) := ih (g x) hlt
      exact (not_le_of_gt hlt) (g.le_iff_le.mp h1)
  intro x
  exact le_antisymm (by simpa using hle e.symm (e x)) (hle e x)

/-- The closed-ray (upper-set Alexandrov) topology on `ω₁` is rigid. -/
theorem closedRayOmegaOne_rigidSpace :
    RigidSpace (Topology.WithUpperSet OmegaOne) := by
  have : WellFoundedLT (Topology.WithUpperSet OmegaOne) :=
    inferInstanceAs (WellFoundedLT OmegaOne)
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ ?_⟩
  have hmono : ∀ (g : Topology.WithUpperSet OmegaOne ≃ₜ Topology.WithUpperSet OmegaOne)
      (a b : Topology.WithUpperSet OmegaOne), a ≤ b → g a ≤ g b := by
    intro g a b hab
    have hUo : IsOpen (Ici (g a)) :=
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (_root_.IsUpperSet.Ici (g a))
    have hpre : IsOpen (g ⁻¹' Ici (g a)) := hUo.preimage g.continuous
    have ha : a ∈ g ⁻¹' Ici (g a) := mem_preimage.mpr (mem_Ici.mpr le_rfl)
    exact mem_Ici.mp (mem_preimage.mp ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hpre) hab ha))
  let e : Topology.WithUpperSet OmegaOne ≃o Topology.WithUpperSet OmegaOne :=
    { toEquiv := h.toEquiv
      map_rel_iff' := fun {a b} ↦
        ⟨fun hab ↦ by
          have h1 := hmono h.symm (h a) (h b) hab
          have ha : h.symm (h (a : Topology.WithLowerSet OmegaOne)) = a := h.symm_apply_apply _
          have hb : h.symm (h (b : Topology.WithLowerSet OmegaOne)) = b := h.symm_apply_apply _
          exact ha ▸ hb ▸ h1,
         hmono h a b⟩ }
  exact orderIso_eq_refl_of_wellFoundedLT e x

/-- The right-order topology on `ω₁` is rigid. -/
theorem rightOrderOmegaOne_rigidSpace :
    RigidSpace (Topology.WithUpper OmegaOne) := by
  have : WellFoundedLT (Topology.WithUpper OmegaOne) :=
    inferInstanceAs (WellFoundedLT OmegaOne)
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ ?_⟩
  have hmono : ∀ (g : Topology.WithUpper OmegaOne ≃ₜ Topology.WithUpper OmegaOne)
      (a b : Topology.WithUpper OmegaOne), a ≤ b → g a ≤ g b := by
    intro g a b hab
    by_contra hlt
    have hba : g b < g a := lt_of_not_ge hlt
    have hUo : IsOpen (Ioi (g b)) := isOpen_Ioi
    have hpre : IsOpen (g ⁻¹' Ioi (g b)) := hUo.preimage g.continuous
    have ha : a ∈ g ⁻¹' Ioi (g b) := mem_preimage.mpr (mem_Ioi.mpr hba)
    have hb_mem : b ∈ g ⁻¹' Ioi (g b) :=
      (Topology.IsUpper.isUpperSet_of_isOpen hpre) hab ha
    exact lt_irrefl (g b) (mem_Ioi.mp (mem_preimage.mp hb_mem))
  let e : Topology.WithUpper OmegaOne ≃o Topology.WithUpper OmegaOne :=
    { toEquiv := h.toEquiv
      map_rel_iff' := fun {a b} ↦
        ⟨fun hab ↦ by
          have h1 := hmono h.symm (h a) (h b) hab
          have ha : h.symm (h (a : Topology.WithLowerSet OmegaOne)) = a := h.symm_apply_apply _
          have hb : h.symm (h (b : Topology.WithLowerSet OmegaOne)) = b := h.symm_apply_apply _
          exact ha ▸ hb ▸ h1,
         hmono h a b⟩ }
  exact orderIso_eq_refl_of_wellFoundedLT e x

/-- The left-ray (lower-set Alexandrov) topology on `ω₁` is rigid. -/
theorem leftRayOmegaOne_rigidSpace : RigidSpace LeftRay := by
  change RigidSpace (Topology.WithLowerSet OmegaOne)
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ ?_⟩
  have hmono : ∀ (g : Topology.WithLowerSet OmegaOne ≃ₜ Topology.WithLowerSet OmegaOne)
      (a b : OmegaOne), a ≤ b →
      (g a : OmegaOne) ≤ (g b : OmegaOne) := by
    intro g a b hab
    have hUo : IsOpen (Iic (g b)) :=
      Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (_root_.IsLowerSet.Iic (g b))
    have hpre : IsOpen (g ⁻¹' Iic (g b)) := hUo.preimage g.continuous
    have hb : (b : Topology.WithLowerSet OmegaOne) ∈ g ⁻¹' Iic (g b) :=
      mem_preimage.mpr (mem_Iic.mpr le_rfl)
    exact mem_Iic.mp (mem_preimage.mp ((Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hpre) hab hb))
  let e : OmegaOne ≃o OmegaOne :=
    { toEquiv := h.toEquiv
      map_rel_iff' := fun {a b} ↦
        ⟨fun hab ↦ by
          have h1 := hmono h.symm (h a) (h b) hab
          have ha : h.symm (h (a : Topology.WithLowerSet OmegaOne)) = a := h.symm_apply_apply _
          have hb : h.symm (h (b : Topology.WithLowerSet OmegaOne)) = b := h.symm_apply_apply _
          exact ha ▸ hb ▸ h1,
         hmono h a b⟩ }
  exact orderIso_eq_refl_of_wellFoundedLT e x

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.CuratedPruningPass1
section _Consolidated_011

/-!
# Pruning Pass 1: elementary resolutions for the curated 100-property frontier

Elementary implication theorems resolving high-leverage size-2 and size-3 gaps in the
curated 100-property frontier:

* `TopologyByExample.regular_wellFilteredSpace`: every regular space (not necessarily $T_0$)
  is well-filtered.
* `TopologyByExample.anticompact_wellFilteredSpace`: every anticompact space is well-filtered.
* `TopologyByExample.fixedPointProperty_t0Space`: every space with the fixed-point property
  is $T_0$.
* `TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup`: every space
  admitting a topological group structure has abelian fundamental groups (at all basepoints,
  without assuming path-connectedness).
* `TopologyByExample.linearlyOrderable_abelianFundamentalGroup`,
  `TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup`,
  `TopologyByExample.linearlyOrderable_aspherical`: every linearly orderable topological space
  has trivial homotopy groups $\pi_n(X, x)$ for all $n \ge 1$ and all $x \in X$.
* `TopologyByExample.containsBetaNat_not_pSpace`: a space containing $\beta\mathbb{N}$ is not
  a $P$-space.
* `TopologyByExample.containsBetaNat_not_hereditarilyParacompact`: a space containing
  $\beta\mathbb{N}$ is not hereditarily paracompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample

universe u

/-! ### 1. Well-filteredness from regularity and anticompactness -/

/-- In any regular space (not necessarily $T_0$), every compact saturated set is closed. -/
private theorem isClosed_of_isCompact_of_isSaturated {X : Type u} [TopologicalSpace X]
    [RegularSpace X] {K : Set X} (hK : IsCompact K) (hKsat : IsSaturated K) : IsClosed K := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have hnot : x ∉ saturation K := by rwa [hKsat]
  simp only [saturation, mem_sInter, not_forall] at hnot
  obtain ⟨V, ⟨hVo, hKV⟩, hxV⟩ := hnot
  have hcov : ∀ y ∈ K, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ closure W ⊆ V := fun y hy ↦ by
    obtain ⟨W, hWy, hWc, hWV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem_nhds (hKV hy))
    obtain ⟨U, hUW, hUo, hyU⟩ := mem_nhds_iff.mp hWy
    exact ⟨U, hUo, hyU, (closure_minimal hUW hWc).trans hWV⟩
  choose W hWo hWmem hWcl using hcov
  classical
  let W' : X → Set X := fun y ↦ if h : y ∈ K then W y h else ∅
  obtain ⟨t, htK, htfin, ht⟩ := hK.elim_finite_subcover_image (c := W')
    (fun y (hy : y ∈ K) ↦ by simpa [W', hy] using hWo y hy)
    (fun y hy ↦ mem_iUnion₂.mpr ⟨y, hy, by simpa [W', hy] using hWmem y hy⟩)
  let F : Set X := ⋃ y ∈ t, closure (W' y)
  have hFcl : IsClosed F := by
    dsimp only [F]
    exact htfin.isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hKF : K ⊆ F := fun z hz ↦ by
    obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.mp (ht hz)
    exact mem_iUnion₂.mpr ⟨y, hyt, subset_closure hzy⟩
  have hFV : F ⊆ V := iUnion₂_subset fun y hyt ↦ by
    have hyK : y ∈ K := htK hyt
    simpa [W', hyK] using hWcl y hyK
  exact Filter.mem_of_superset (hFcl.isOpen_compl.mem_nhds fun hxF ↦ hxV (hFV hxF))
    (compl_subset_compl.mpr hKF)

/-- Every regular topological space (not necessarily $T_0$) is well-filtered. -/
theorem regular_wellFilteredSpace {X : Type u} [TopologicalSpace X] [RegularSpace X] :
    WellFilteredSpace X := by
  refine ⟨fun 𝒦 hne hdir hK U hUo hsub ↦ ?_⟩
  by_contra hnone
  push Not at hnone
  obtain ⟨K₀, hK₀⟩ := hne
  have hcl : ∀ K ∈ 𝒦, IsClosed (K ∩ Uᶜ) := fun K hKm ↦
    (isClosed_of_isCompact_of_isSaturated (hK K hKm).1 (hK K hKm).2).inter hUo.isClosed_compl
  have hne_inter : ∀ t : Finset (Set X), (↑t : Set (Set X)) ⊆ 𝒦 →
      (K₀ ∩ ⋂ K ∈ t, (K ∩ Uᶜ)).Nonempty := by
    intro t ht
    obtain ⟨K₁, hK₁, hK₁_sub⟩ : ∃ K₁ ∈ 𝒦, K₁ ⊆ K₀ ∧ ∀ K ∈ t, K₁ ⊆ K := by
      revert ht
      refine Finset.induction_on t
        (fun _ ↦ ⟨K₀, hK₀, Subset.rfl, fun _ h ↦ absurd h (Finset.notMem_empty _)⟩) ?_
      intro a s _ ih hsub_as
      obtain ⟨K₁, hK₁, hK₁0, hK₁s⟩ := ih (fun K hK ↦ hsub_as (Finset.mem_insert_of_mem hK))
      have ha : a ∈ 𝒦 := hsub_as (Finset.mem_insert_self a s)
      obtain ⟨K₂, hK₂, hK₂a, hK₂1⟩ := hdir a ha K₁ hK₁
      refine ⟨K₂, hK₂, hK₂1.trans hK₁0, fun K hK ↦ ?_⟩
      rcases Finset.mem_insert.mp hK with rfl | hKs
      · exact hK₂a
      · exact hK₂1.trans (hK₁s K hKs)
    obtain ⟨x, hxK₁, hxU⟩ := Set.not_subset.mp (hnone K₁ hK₁)
    refine ⟨x, hK₁_sub.1 hxK₁, mem_iInter₂.mpr fun K hK ↦ ⟨hK₁_sub.2 K hK hxK₁, hxU⟩⟩
  have hfin_ip : ∀ t : Finset 𝒦, (K₀ ∩ ⋂ i ∈ t, ((i : Set X) ∩ Uᶜ)).Nonempty := by
    intro t
    classical
    obtain ⟨x, hx0, hx⟩ := hne_inter (t.image Subtype.val) (by
      intro K hK
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hK
      exact i.property)
    exact ⟨x, hx0, mem_iInter₂.mpr fun i hi ↦
      mem_iInter₂.mp hx i.val (Finset.mem_image_of_mem _ hi)⟩
  obtain ⟨x, -, hx_all⟩ := (hK K₀ hK₀).1.inter_iInter_nonempty
    (fun i : 𝒦 ↦ (i : Set X) ∩ Uᶜ) (fun i ↦ hcl i.val i.property) hfin_ip
  have hx_sInter : x ∈ ⋂₀ 𝒦 := mem_sInter.mpr fun K hKm ↦ (mem_iInter.mp hx_all ⟨K, hKm⟩).1
  have hx_notU : x ∉ U := (mem_iInter.mp hx_all ⟨K₀, hK₀⟩).2
  exact hx_notU (hsub hx_sInter)

/-- Every anticompact space is well-filtered. -/
theorem anticompact_wellFilteredSpace {X : Type u} [TopologicalSpace X] [AnticompactSpace X] :
    WellFilteredSpace X := by
  refine ⟨fun 𝒦 hne hdir hK U _ hsub ↦ ?_⟩
  obtain ⟨K₀, hK₀⟩ := hne
  have hK₀_fin : K₀.Finite := AnticompactSpace.finite_of_isCompact K₀ (hK K₀ hK₀).1
  have hsub_fin : {S : Set X | ∃ K ∈ 𝒦, S = K ∩ K₀}.Finite :=
    (hK₀_fin.powerset).subset fun S ⟨_, _, hS⟩ ↦ by rw [hS]; exact inter_subset_right
  classical
  let s : Finset (Set X) := hsub_fin.toFinset
  have hs_ne : s.Nonempty := ⟨K₀ ∩ K₀, hsub_fin.mem_toFinset.mpr ⟨K₀, hK₀, rfl⟩⟩
  have hs_mem : ∀ S ∈ s, ∃ K ∈ 𝒦, S = K ∩ K₀ := fun S hS ↦ hsub_fin.mem_toFinset.mp hS
  obtain ⟨K₁, hK₁, hK₁_min⟩ : ∃ K₁ ∈ 𝒦, ∀ S ∈ s, K₁ ⊆ S := by
    revert hs_ne hs_mem
    refine Finset.induction_on s (fun h _ ↦ absurd h Finset.not_nonempty_empty) ?_
    intro a t _ ih _ hmem_at
    obtain ⟨Ka, hKa, ha_eq⟩ := hmem_at a (Finset.mem_insert_self a t)
    obtain ⟨Ka', hKa', hKa'_a, hKa'_0⟩ := hdir Ka hKa K₀ hK₀
    by_cases ht : t.Nonempty
    · obtain ⟨K₁, hK₁, hK₁_t⟩ := ih ht (fun S hS ↦ hmem_at S (Finset.mem_insert_of_mem hS))
      obtain ⟨K₂, hK₂, hK₂_a, hK₂_1⟩ := hdir Ka' hKa' K₁ hK₁
      refine ⟨K₂, hK₂, fun S hS ↦ ?_⟩
      rcases Finset.mem_insert.mp hS with rfl | hSt
      · rw [ha_eq]
        exact subset_inter (hK₂_a.trans hKa'_a) (hK₂_a.trans hKa'_0)
      · exact hK₂_1.trans (hK₁_t S hSt)
    · refine ⟨Ka', hKa', fun S hS ↦ ?_⟩
      rcases Finset.mem_insert.mp hS with rfl | hSt
      · rw [ha_eq]; exact subset_inter hKa'_a hKa'_0
      · exact absurd ⟨S, hSt⟩ ht
  refine ⟨K₁, hK₁, Subset.trans (fun x hx ↦ mem_sInter.mpr fun K hKm ↦ ?_) hsub⟩
  exact (hK₁_min (K ∩ K₀) (hsub_fin.mem_toFinset.mpr ⟨K, hKm, rfl⟩) hx).1

/-! ### 2. Fixed-point property implies $T_0$ -/

/-- Every topological space with the fixed-point property is $T_0$. -/
theorem fixedPointProperty_t0Space {X : Type u} [TopologicalSpace X] [hFPP : FixedPointProperty X] :
    T0Space X := by
  by_contra hnot
  rw [t0Space_iff_inseparable] at hnot
  push Not at hnot
  obtain ⟨x, y, hinsep, hxy⟩ := hnot
  classical
  let f : X → X := fun z ↦ if z = x then y else x
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hUo
    by_cases hxU : x ∈ U
    · have hyU : y ∈ U := (hinsep.mem_open_iff hUo).mp hxU
      have hpre : f ⁻¹' U = univ := by
        ext z; simp only [mem_preimage, mem_univ, iff_true, f]
        split_ifs <;> assumption
      rw [hpre]; exact isOpen_univ
    · have hyU : y ∉ U := fun h ↦ hxU ((hinsep.mem_open_iff hUo).mpr h)
      have hpre : f ⁻¹' U = ∅ := by
        ext z; simp only [mem_preimage, mem_empty_iff_false, iff_false, f]
        split_ifs <;> assumption
      rw [hpre]; exact isOpen_empty
  obtain ⟨z, hz⟩ := hFPP.out f hf_cont
  by_cases hzx : z = x
  · subst hzx; simp [f] at hz; exact hxy hz.symm
  · simp [f, hzx] at hz; exact hzx hz.symm

/-! ### 3. Topological groups have abelian fundamental groups (without path-connectedness) -/

/-- Every topological space admitting a topological group structure has abelian fundamental
groups at all basepoints. -/
theorem admitsTopologicalGroupStructure_abelianFundamentalGroup {X : Type u} [TopologicalSpace X]
    [hG : AdmitsTopologicalGroupStructure X] : AbelianFundamentalGroupSpace X := by
  obtain ⟨_, _⟩ := hG.out
  refine ⟨fun x a b ↦ ?_⟩
  -- Conjugate loops at `x` to loops at `1` via left multiplication by `x⁻¹`
  have hmul : ∀ (p q : Path x x), Path.Homotopic (p.trans q) (q.trans p) := by
    intro p q
    let shift (r : Path x x) : Path (1 : X) 1 :=
      ⟨⟨fun t ↦ x⁻¹ * r t, continuous_const.mul r.continuous⟩,
        by simp, by simp⟩
    let mulLoop (r s : Path (1 : X) 1) : Path (1 : X) 1 :=
      ⟨⟨fun t ↦ r t * s t, r.continuous.mul s.continuous⟩, by simp, by simp⟩
    have h_trans_eq_mul : ∀ (r s : Path (1 : X) 1),
        Path.Homotopic (r.trans s) (mulLoop r s) := fun r s ↦ by
      have heq : r.trans s = mulLoop (r.trans (Path.refl 1)) ((Path.refl 1).trans s) := by
        ext t
        simp only [Path.trans_apply, Path.refl_apply, mulLoop, ContinuousMap.coe_mk, Path.coe_mk']
        split_ifs <;> simp
      rw [heq]
      obtain ⟨Hr⟩ := Path.Homotopic.trans_refl r
      obtain ⟨Hs⟩ := Path.Homotopic.refl_trans s
      refine ⟨{
        toFun := fun z ↦ Hr z * Hs z
        continuous_toFun := Hr.continuous.mul Hs.continuous
        map_zero_left := fun t ↦ by simp [mulLoop]
        map_one_left := fun t ↦ by simp [mulLoop]
        prop' := fun t u hu ↦ by rcases hu with rfl | rfl <;> simp [mulLoop]
      }⟩
    have h_trans_eq_mul' : ∀ (r s : Path (1 : X) 1),
        Path.Homotopic (s.trans r) (mulLoop r s) := fun r s ↦ by
      have heq : s.trans r = mulLoop ((Path.refl 1).trans r) (s.trans (Path.refl 1)) := by
        ext t
        simp only [Path.trans_apply, Path.refl_apply, mulLoop, ContinuousMap.coe_mk, Path.coe_mk']
        split_ifs <;> simp
      rw [heq]
      obtain ⟨Hr⟩ := Path.Homotopic.refl_trans r
      obtain ⟨Hs⟩ := Path.Homotopic.trans_refl s
      refine ⟨{
        toFun := fun z ↦ Hr z * Hs z
        continuous_toFun := Hr.continuous.mul Hs.continuous
        map_zero_left := fun t ↦ by simp [mulLoop]
        map_one_left := fun t ↦ by simp [mulLoop]
        prop' := fun t u hu ↦ by rcases hu with rfl | rfl <;> simp [mulLoop]
      }⟩
    obtain ⟨H⟩ := (h_trans_eq_mul (shift p) (shift q)).trans
      (h_trans_eq_mul' (shift p) (shift q)).symm
    refine ⟨{
      toFun := fun z ↦ x * H z
      continuous_toFun := continuous_const.mul H.continuous
      map_zero_left := fun t ↦ by
        change x * H (0, t) = (p.trans q) t
        have h0 : H (0, t) = ((shift p).trans (shift q)) t := H.apply_zero t
        rw [h0, Path.trans_apply, Path.trans_apply]
        split_ifs <;> simp [shift]
      map_one_left := fun t ↦ by
        change x * H (1, t) = (q.trans p) t
        have h1 : H (1, t) = ((shift q).trans (shift p)) t := H.apply_one t
        rw [h1, Path.trans_apply, Path.trans_apply]
        split_ifs <;> simp [shift]
      prop' := fun t u hu ↦ by
        rcases hu with rfl | rfl <;> simp
    }⟩
  change FundamentalGroup.fromPath (Path.Homotopic.Quotient.trans b.toPath a.toPath) =
    FundamentalGroup.fromPath (Path.Homotopic.Quotient.trans a.toPath b.toPath)
  apply congrArg FundamentalGroup.fromPath
  exact Quot.inductionOn a.toPath fun p ↦
    Quot.inductionOn b.toPath fun q ↦
      Quotient.sound (hmul q p)

/-! ### 4. Linearly orderable spaces have trivial homotopy groups $\pi_n$ ($n \ge 1$) -/

/-- Every linearly orderable topological space has trivial homotopy group `π_n(X, x)` for every
`n ≥ 1` and every basepoint `x : X`. -/
theorem linearlyOrderable_subsingleton_homotopyGroup {X : Type u} [TopologicalSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (x : X) (n : ℕ) [NeZero n] :
    Subsingleton (HomotopyGroup (Fin n) X x) := by
  obtain ⟨o, ho⟩ := hlo
  let _ : LinearOrder X := o
  have : OrderTopology X := ho
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun f g ↦ ?_⟩
  have hconst : ∀ h : GenLoop (Fin n) X x,
      GenLoop.Homotopic h (GenLoop.const : GenLoop (Fin n) X x) := by
    intro h
    have hcomp : IsCompact (univ : Set (Fin n → I)) := isCompact_univ
    have hne : (univ : Set (Fin n → I)).Nonempty := ⟨fun _ ↦ 0, trivial⟩
    obtain ⟨z_m, -, hz_m⟩ := hcomp.exists_isMinOn hne h.val.continuous.continuousOn
    obtain ⟨z_M, -, hz_M⟩ := hcomp.exists_isMaxOn hne h.val.continuous.continuousOn
    let b₀ : Fin n → I := fun _ ↦ 0
    have hb₀_mem : b₀ ∈ Cube.boundary (Fin n) := ⟨⟨0, NeZero.pos n⟩, Or.inl rfl⟩
    have hb₀_val : h b₀ = x := h.property b₀ hb₀_mem
    let seg (p q : Fin n → I) : Path p q :=
      ⟨⟨fun t i ↦ ⟨(1 - (t : ℝ)) * (p i : ℝ) + (t : ℝ) * (q i : ℝ),
          by nlinarith [t.property.1, t.property.2, (p i).property.1, (q i).property.1],
          by nlinarith [t.property.1, t.property.2, (p i).property.2, (q i).property.2]⟩,
        continuous_pi fun i ↦ Continuous.subtype_mk
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)) _⟩,
        by ext i; simp, by ext i; simp⟩
    let α : Path z_m b₀ := seg z_m b₀
    let β : Path b₀ z_M := seg b₀ z_M
    let h_pos : GenLoop (Fin n) X x :=
      ⟨⟨fun y ↦ max (h y) x, h.val.continuous.max continuous_const⟩,
        fun y hy ↦ by
          have hyx : h y = x := h.property y hy
          change max (h y) x = x
          rw [hyx, max_self]⟩
    have h1 : GenLoop.Homotopic h h_pos := by
      refine ⟨{
        toFun := fun p ↦ max (h p.2) (min (h (α p.1)) x)
        continuous_toFun :=
          (h.val.continuous.comp continuous_snd).max
            ((h.val.continuous.comp (α.continuous.comp continuous_fst)).min continuous_const)
        map_zero_left := fun y ↦ by
          change max (h y) (min (h (α 0)) x) = h y
          rw [α.source]
          have hle : h z_m ≤ h y := hz_m trivial
          exact max_eq_left ((min_le_left _ _).trans hle)
        map_one_left := fun y ↦ by
          change max (h y) (min (h (α 1)) x) = max (h y) x
          rw [α.target, hb₀_val, min_self]
        prop' := fun t y hy ↦ by
          have hyx : h y = x := h.property y hy
          change max (h y) (min (h (α t)) x) = h y
          rw [hyx]
          exact max_eq_left (min_le_right _ _)
      }⟩
    have h2 : GenLoop.Homotopic h_pos (GenLoop.const : GenLoop (Fin n) X x) := by
      refine ⟨{
        toFun := fun p ↦ min (h_pos p.2) (max (h (β (σ p.1))) x)
        continuous_toFun :=
          (h_pos.val.continuous.comp continuous_snd).min
            ((h.val.continuous.comp
              (β.continuous.comp (unitInterval.continuous_symm.comp continuous_fst))).max
              continuous_const)
        map_zero_left := fun y ↦ by
          change min (max (h y) x) (max (h (β (σ 0))) x) = max (h y) x
          rw [unitInterval.symm_zero, β.target]
          have hle : h y ≤ h z_M := hz_M trivial
          exact min_eq_left (max_le_max_right x hle)
        map_one_left := fun y ↦ by
          change min (max (h y) x) (max (h (β (σ 1))) x) = x
          rw [unitInterval.symm_one, β.source, hb₀_val, max_self]
          exact min_eq_right (le_max_right _ _)
        prop' := fun t y hy ↦ by
          have hyx : h_pos y = x := h_pos.property y hy
          change min (h_pos y) (max (h (β (σ t))) x) = h_pos y
          rw [hyx]
          exact min_eq_left (le_max_right _ _)
      }⟩
    exact h1.trans h2
  exact Quotient.sound ((hconst f).trans (hconst g).symm)

/-- Every linearly orderable space has abelian fundamental groups. -/
theorem linearlyOrderable_abelianFundamentalGroup {X : Type u} [TopologicalSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    AbelianFundamentalGroupSpace X := by
  refine ⟨fun x _ _ ↦ ?_⟩
  have := linearlyOrderable_subsingleton_homotopyGroup hlo x 1
  have : Subsingleton (FundamentalGroup X x) :=
    (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton
  exact Subsingleton.elim _ _

/-- Every linearly orderable space has torsion-free fundamental groups. -/
theorem linearlyOrderable_torsionFreeFundamentalGroup {X : Type u} [TopologicalSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x _ _ _ _ ↦ ?_⟩
  have := linearlyOrderable_subsingleton_homotopyGroup hlo x 1
  have : Subsingleton (FundamentalGroup X x) :=
    (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton
  exact Subsingleton.elim _ _

/-- Every linearly orderable space is aspherical. -/
theorem linearlyOrderable_aspherical {X : Type u} [TopologicalSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have : NeZero n := ⟨by omega⟩
  exact linearlyOrderable_subsingleton_homotopyGroup hlo x n

/-! ### 5. Spaces containing `βℕ` are not P-spaces or hereditarily paracompact -/

/-- A space containing a topological copy of `βℕ` is not a P-space. -/
theorem containsBetaNat_not_pSpace {X : Type u} [TopologicalSpace X]
    [hB : ContainsBetaNat X] : ¬ PSpace X := by
  intro hP
  obtain ⟨f, hf⟩ := hB.out
  have hP_beta : PSpace (Ultrafilter ℕ) := by
    refine ⟨fun s hs ↦ ?_⟩
    obtain ⟨U, hUo, hUc, rfl⟩ := hs
    have hV : ∀ u ∈ U, ∃ V : Set X, IsOpen V ∧ f ⁻¹' V = u := fun u hu ↦
      hf.isOpen_iff.mp (hUo u hu)
    choose V hVo hVpre using hV
    let W : Set (Set X) := {w | ∃ u, ∃ hu : u ∈ U, w = V u hu}
    have hW_gdelta : IsGδ (⋂₀ W) := by
      refine ⟨W, fun w ⟨u, hu, hw⟩ ↦ hw ▸ hVo u hu, ?_, rfl⟩
      have hsub : W ⊆ (fun u : U ↦ V u.val u.property) '' univ := fun w ⟨u, hu, hw⟩ ↦
        ⟨⟨u, hu⟩, trivial, hw.symm⟩
      have : Countable U := hUc.to_subtype
      exact (countable_univ.image _).mono hsub
    have hW_open : IsOpen (⋂₀ W) := hP.isOpen_of_isGδ (⋂₀ W) hW_gdelta
    have hpre_eq : f ⁻¹' (⋂₀ W) = ⋂₀ U := by
      ext u
      simp only [mem_preimage, mem_sInter, W, mem_ofPred_eq]
      constructor
      · intro h s hs
        rw [← hVpre s hs]
        exact h (V s hs) ⟨s, hs, rfl⟩
      · rintro h w ⟨s, hs, rfl⟩
        have hm := h s hs
        rwa [← hVpre s hs] at hm
    rw [← hpre_eq]
    exact hW_open.preimage hf.continuous
  let S : Set (Ultrafilter ℕ) := ⋂ n : ℕ, ({(pure n : Ultrafilter ℕ)}ᶜ)
  have hS_gdelta : IsGδ S :=
    IsGδ.iInter_of_isOpen fun n ↦ (isClosed_singleton (x := (pure n : Ultrafilter ℕ))).isOpen_compl
  have hS_open : IsOpen S := hP_beta.isOpen_of_isGδ S hS_gdelta
  obtain ⟨u, hu_free⟩ : ∃ u : Ultrafilter ℕ, ∀ n : ℕ, u ≠ pure n := by
    let u : Ultrafilter ℕ := Ultrafilter.of (Filter.cofinite : Filter ℕ)
    refine ⟨u, fun n h ↦ ?_⟩
    have h1 : ({n}ᶜ : Set ℕ) ∈ (Filter.cofinite : Filter ℕ) :=
      (Set.finite_singleton n).compl_mem_cofinite
    have h2 : ({n}ᶜ : Set ℕ) ∈ u := Ultrafilter.of_le _ h1
    rw [h] at h2
    exact h2 rfl
  have huS : u ∈ S := mem_iInter.mpr fun n ↦ hu_free n
  obtain ⟨v, hvS, m, rfl⟩ :=
    Dense.inter_open_nonempty denseRange_pure S hS_open ⟨u, huS⟩
  exact (mem_iInter.mp hvS m) rfl

/-- A space containing a topological copy of `βℕ` is not hereditarily paracompact. -/
theorem containsBetaNat_not_hereditarilyParacompact {X : Type u} [TopologicalSpace X]
    [hB : ContainsBetaNat X] : ¬ HereditarilyParacompactSpace X := by
  intro hHP
  obtain ⟨f, hf⟩ := hB.out
  apply StoneCechNaturals.not_completelyNormalSpace
  rw [completelyNormalSpace_iff_forall_normalSpace]
  intro s
  have hP : ParacompactSpace (f '' s) := hHP.out (f '' s)
  let g : s → f '' s := fun x ↦ ⟨f x.val, mem_image_of_mem f x.property⟩
  let ginv : f '' s → s := fun y ↦
    ⟨Classical.choose y.property, (Classical.choose_spec y.property).1⟩
  have hginv_val : ∀ y : f '' s, f (ginv y).val = y.val :=
    fun y ↦ (Classical.choose_spec y.property).2
  have hleft : Function.LeftInverse ginv g := fun x ↦
    Subtype.ext (hf.injective (hginv_val (g x)))
  have hright : Function.RightInverse ginv g := fun y ↦
    Subtype.ext (hginv_val y)
  have hg_cont : Continuous g := (hf.continuous.comp continuous_subtypeVal).subtype_mk _
  have hginv_cont : Continuous ginv := by
    rw [continuous_induced_rng, hf.continuous_iff]
    have hfg : f ∘ Subtype.val ∘ ginv = Subtype.val := by
      ext y; exact hginv_val y
    rw [hfg]
    exact continuous_subtypeVal
  let e : s ≃ₜ f '' s :=
    { toFun := g, invFun := ginv, left_inv := hleft, right_inv := hright,
      continuous_toFun := hg_cont, continuous_invFun := hginv_cont }
  have : ParacompactSpace s := e.isClosedEmbedding.paracompactSpace
  infer_instance

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.CuratedPruningPass2
section _Consolidated_012

/-!
# Curated-100 pruning pass 2 theorems

Three elementary implications resolving high-leverage curated-100 pairs and triples:

* `TopologyByExample.t0_hasDispersionPoint_soberSpace`: every $T_0$ space with a dispersion point
  is sober.
* `TopologyByExample.hasDispersionPoint_wellFilteredSpace`: every space with a dispersion point
  is well-filtered.
* `TopologyByExample.containsBetaNat_not_radialSpace`: no radial space contains a copy of
  $\beta\mathbb{N}$.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology

namespace TopologyByExample

universe u

/-! ### 1. Every $T_0$ space with a dispersion point is sober -/

/-- Every $T_0$ space with a dispersion point is sober. -/
theorem t0_hasDispersionPoint_soberSpace {X : Type u} [TopologicalSpace X]
    [T0Space X] [HasDispersionPoint X] : SoberSpace X := by
  refine { toT0Space := inferInstance, sober := ?_ }
  intro F hFirr hFcl
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  by_cases hpF : p ∈ F
  · by_cases hFeq : closure ({p} : Set X) = F
    · exact ⟨p, hFeq⟩
    · have hsub : closure ({p} : Set X) ⊆ F :=
        closure_minimal (singleton_subset_iff.mpr hpF) hFcl
      have hne_diff : (F ∩ (closure ({p} : Set X))ᶜ).Nonempty := by
        by_contra hempty
        rw [not_nonempty_iff_eq_empty] at hempty
        apply hFeq
        exact Subset.antisymm hsub fun x hx ↦ by
          by_contra hxcl
          have : x ∈ F ∩ (closure ({p} : Set X))ᶜ := ⟨hx, hxcl⟩
          rw [hempty] at this
          exact this
      have hFU_irr : IsIrreducible (F ∩ (closure ({p} : Set X))ᶜ) := by
        refine ⟨hne_diff, fun U V hUo hVo hU hV ↦ ?_⟩
        have hFpre := hFirr.isPreirreducible
        have hU' : (F ∩ (U ∩ (closure ({p} : Set X))ᶜ)).Nonempty := by
          simpa [inter_assoc, inter_left_comm, inter_comm] using hU
        have hV' : (F ∩ (V ∩ (closure ({p} : Set X))ᶜ)).Nonempty := by
          simpa [inter_assoc, inter_left_comm, inter_comm] using hV
        obtain ⟨z, hzF, ⟨hzU, hzcl⟩, hzV, _⟩ :=
          hFpre (U ∩ (closure ({p} : Set X))ᶜ) (V ∩ (closure ({p} : Set X))ᶜ)
            (hUo.inter isClosed_closure.isOpen_compl)
            (hVo.inter isClosed_closure.isOpen_compl) hU' hV'
        exact ⟨z, ⟨hzF, hzcl⟩, hzU, hzV⟩
      have hFU_sub : F ∩ (closure ({p} : Set X))ᶜ ⊆ ({p} : Set X)ᶜ := fun z hz hzp ↦
        hz.2 (subset_closure (mem_singleton_iff.mpr hzp))
      have hFU_sing : (F ∩ (closure ({p} : Set X))ᶜ).Subsingleton :=
        hp _ hFU_sub hFU_irr.isPreirreducible.isPreconnected
      obtain ⟨y, hyF, hycl⟩ := hne_diff
      refine ⟨y, ?_⟩
      have hy_sub : closure ({y} : Set X) ⊆ F :=
        closure_minimal (singleton_subset_iff.mpr hyF) hFcl
      have hF_cov : F ⊆ closure ({y} : Set X) ∪ closure ({p} : Set X) := by
        intro z hz
        by_cases hzcl : z ∈ closure ({p} : Set X)
        · exact Or.inr hzcl
        · left
          have hzy : z = y := hFU_sing ⟨hz, hzcl⟩ ⟨hyF, hycl⟩
          rw [hzy]
          exact subset_closure rfl
      have hFy : F ⊆ closure ({y} : Set X) := by
        by_contra hnot
        obtain ⟨z, hzF, hzy⟩ := not_subset.mp hnot
        have h1 : (F ∩ (closure ({y} : Set X))ᶜ).Nonempty := ⟨z, hzF, hzy⟩
        have h2 : (F ∩ (closure ({p} : Set X))ᶜ).Nonempty := ⟨y, hyF, hycl⟩
        obtain ⟨w, hwF, hwy, hwp⟩ :=
          hFirr.isPreirreducible _ _ isClosed_closure.isOpen_compl
            isClosed_closure.isOpen_compl h1 h2
        rcases hF_cov hwF with h | h
        · exact hwy h
        · exact hwp h
      exact Subset.antisymm hy_sub hFy
  · have hFsub : F ⊆ ({p} : Set X)ᶜ := fun z hz hzp ↦ hpF (hzp ▸ hz)
    have hFsing : F.Subsingleton := hp F hFsub hFirr.isPreirreducible.isPreconnected
    obtain ⟨y, hyF⟩ := hFirr.nonempty
    refine ⟨y, Subset.antisymm
      (closure_minimal (singleton_subset_iff.mpr hyF) hFcl) (fun z hz ↦ ?_)⟩
    rw [hFsing hz hyF]
    exact subset_closure rfl

/-! ### 2. Every space with a dispersion point is well-filtered -/

/-- Every topological space with a dispersion point is well-filtered. -/
theorem hasDispersionPoint_wellFilteredSpace {X : Type u} [TopologicalSpace X]
    [HasDispersionPoint X] : WellFilteredSpace X := by
  by_cases hT0 : T0Space X
  · have : SoberSpace X := t0_hasDispersionPoint_soberSpace
    exact wellFilteredSpace_of_soberSpace
  · have : IndiscreteTopology X := indiscreteTopology_of_hasDispersionPoint_not_t0 hT0
    have : RegularSpace X := inferInstance
    exact regular_wellFilteredSpace

/-! ### 3. No radial space contains a copy of $\beta\mathbb{N}$ -/

/-- No radial topological space contains a topological copy of `βℕ`. -/
theorem containsBetaNat_not_radialSpace {X : Type u} [TopologicalSpace X]
    [hB : ContainsBetaNat X] : ¬ RadialSpace X := by
  intro hR
  obtain ⟨f, hf⟩ := hB.out
  let u : Ultrafilter ℕ := Ultrafilter.of (Filter.cofinite : Filter ℕ)
  have hu_free : ∀ n : ℕ, u ≠ pure n := by
    intro n h
    have h1 : ({n}ᶜ : Set ℕ) ∈ (Filter.cofinite : Filter ℕ) :=
      (Set.finite_singleton n).compl_mem_cofinite
    have h2 : ({n}ᶜ : Set ℕ) ∈ u := Ultrafilter.of_le _ h1
    rw [h] at h2
    exact h2 rfl
  let A : Set X := range (f ∘ (pure : ℕ → Ultrafilter ℕ))
  have hfu_cl : f u ∈ closure A := by
    have hcl : u ∈ closure (range (pure : ℕ → Ultrafilter ℕ)) := by
      rw [denseRange_pure.closure_eq]
      exact mem_univ u
    have hmap := image_closure_subset_closure_image hf.continuous ⟨u, hcl, rfl⟩
    simpa [A, range_comp] using hmap
  obtain ⟨S, hSne, hSlo, hSwf, hSA, hStend⟩ := hR.out A (f u) hfu_cl
  let : Nonempty S := hSne
  let : LinearOrder S := hSlo
  let : WellFoundedLT S := hSwf
  have hS_no_top : ∀ s : S, ∃ t : S, s < t := by
    intro s
    by_contra hmax
    push Not at hmax
    have hfu_mem : ∀ U : Set X, IsOpen U → f u ∈ U → s.val ∈ U := fun U hUo hU ↦ by
      obtain ⟨a, ha⟩ := eventually_atTop.mp (hStend.eventually (hUo.mem_nhds hU))
      exact ha s (hmax a)
    obtain ⟨n, hn⟩ := hSA s.property
    have hne : (pure n : Ultrafilter ℕ) ≠ u := (hu_free n).symm
    obtain ⟨V, W, _, hWo, hnV, huW, hdisj⟩ := t2_separation hne
    obtain ⟨U, hUo, hUpre⟩ := hf.isInducing.isOpen_iff.mp hWo
    have hfuU : f u ∈ U := by rwa [← mem_preimage, hUpre]
    have hsU : s.val ∈ U := hfu_mem U hUo hfuU
    have hnW : (pure n : Ultrafilter ℕ) ∈ W := by
      rw [← hUpre, mem_preimage]
      have : f (pure n) = s.val := hn
      rwa [this]
    exact Set.disjoint_left.mp hdisj hnV hnW
  have hA_count : A.Countable := countable_range _
  have hS_count : Countable S := (hA_count.mono hSA).to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat S
  let seq : ℕ → S := Nat.rec (enum 0) fun n prev ↦
    Classical.choose (hS_no_top (max prev (enum (n + 1))))
  have hseq_gt : ∀ n : ℕ, seq n < seq (n + 1) := fun n ↦
    lt_of_le_of_lt (le_max_left _ _)
      (Classical.choose_spec (hS_no_top (max (seq n) (enum (n + 1)))))
  have hseq_enum : ∀ n : ℕ, enum n ≤ seq n := by
    intro n
    cases n with
    | zero => exact le_rfl
    | succ k =>
      exact le_of_lt (lt_of_le_of_lt (le_max_right _ _)
        (Classical.choose_spec (hS_no_top (max (seq k) (enum (k + 1))))))
  have hseq_strict : StrictMono seq := strictMono_nat_of_lt_succ hseq_gt
  have hseq_cofinal : Tendsto seq atTop atTop := by
    rw [tendsto_atTop_atTop]
    intro s
    obtain ⟨n, rfl⟩ := henum s
    exact ⟨n, fun m hm ↦ (hseq_enum n).trans (hseq_strict.monotone hm)⟩
  have hval_tend : Tendsto (fun n ↦ (seq n).val) atTop (𝓝 (f u)) :=
    hStend.comp hseq_cofinal
  have hnat : ∀ n : ℕ, ∃ k : ℕ, f (pure k) = (seq n).val := fun n ↦ hSA (seq n).property
  choose g hg using hnat
  have hg_inj : Function.Injective g := by
    intro i j hij
    have h1 : (seq i).val = (seq j).val := by rw [← hg i, ← hg j, hij]
    exact hseq_strict.injective (Subtype.ext h1)
  have hg_tend : Tendsto (fun n ↦ (pure (g n) : Ultrafilter ℕ)) atTop (𝓝 u) := by
    rw [hf.isInducing.tendsto_nhds_iff]
    simpa [Function.comp_def, hg] using hval_tend
  let E : Set ℕ := range (fun n ↦ g (2 * n))
  rcases Ultrafilter.mem_or_compl_mem u E with hE | hEc
  · have hopen : IsOpen {v : Ultrafilter ℕ | E ∈ v} := ultrafilter_isOpen_basic E
    have hev : ∀ᶠ n in atTop, E ∈ (pure (g n) : Ultrafilter ℕ) :=
      hg_tend.eventually (hopen.mem_nhds hE)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    have hmem : g (2 * N + 1) ∈ E := hN (2 * N + 1) (by omega)
    obtain ⟨m, hm⟩ := hmem
    have hEq := hg_inj hm
    omega
  · have hopen : IsOpen {v : Ultrafilter ℕ | Eᶜ ∈ v} := ultrafilter_isOpen_basic Eᶜ
    have hev : ∀ᶠ n in atTop, Eᶜ ∈ (pure (g n) : Ultrafilter ℕ) :=
      hg_tend.eventually (hopen.mem_nhds hEc)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    have hnotmem : g (2 * N) ∉ E := hN (2 * N) (by omega)
    exact hnotmem ⟨N, rfl⟩

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.CuratedPruningPass3
section _Consolidated_013

/-!
# Curated-100 pruning pass 3 theorems

Four elementary implications resolving high-leverage curated-100 size-3 clusters:

* `TopologyByExample.firstCountable_pSpace_alexandrovDiscrete`: every first-countable P-space is
  Alexandrov.
* `TopologyByExample.firstCountable_pSpace_locallyCompactSpace`: every first-countable P-space is
  locally compact.
* `TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_anticompact`: every
  first-countable space with no nontrivial convergent sequence is anticompact.
* `TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov`: every
  first-countable space with no nontrivial convergent sequence is Alexandrov.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology

namespace TopologyByExample

universe u

/-! ### 1. First-countable P-spaces are Alexandrov and locally compact -/

/-- Every first-countable P-space is Alexandrov. -/
theorem firstCountable_pSpace_alexandrovDiscrete {X : Type u} [TopologicalSpace X]
    [FirstCountableTopology X] [hP : PSpace X] : AlexandrovDiscrete X := by
  refine ⟨fun S hS ↦ ?_⟩
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨u, hbasis, _⟩ := exists_antitone_basis (𝓝 x)
  have hopen_n : ∀ n : ℕ, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ u n := fun n ↦ by
    obtain ⟨V, hVu, hVo, hxV⟩ := mem_nhds_iff.mp (hbasis.mem_iff.mpr ⟨n, trivial, Subset.rfl⟩)
    exact ⟨V, hVo, hxV, hVu⟩
  choose V hVo hxV hVu using hopen_n
  have hIo : IsOpen (⋂ n : ℕ, V n) := hP.isOpen_of_isGδ _ (IsGδ.iInter_of_isOpen hVo)
  have hxI : x ∈ ⋂ n : ℕ, V n := mem_iInter.mpr hxV
  have hIsub : (⋂ n : ℕ, V n) ⊆ ⋂₀ S := by
    intro y hy U hUS
    obtain ⟨n, _, hn⟩ := hbasis.mem_iff.mp ((hS U hUS).mem_nhds (hx U hUS))
    exact hn (hVu n (mem_iInter.mp hy n))
  exact Filter.mem_of_superset (hIo.mem_nhds hxI) hIsub

/-- Every first-countable P-space is locally compact. -/
theorem firstCountable_pSpace_locallyCompactSpace {X : Type u} [TopologicalSpace X]
    [FirstCountableTopology X] [hP : PSpace X] : LocallyCompactSpace X := by
  have hA : AlexandrovDiscrete X := firstCountable_pSpace_alexandrovDiscrete
  refine ⟨fun x s hs ↦ ?_⟩
  let M : Set X := ⋂₀ {U : Set X | IsOpen U ∧ x ∈ U}
  have hMo : IsOpen M := hA.isOpen_sInter _ fun _ h ↦ h.1
  have hxM : x ∈ M := fun _ h ↦ h.2
  have hMsub : ∀ U : Set X, IsOpen U → x ∈ U → M ⊆ U := fun U hUo hxU ↦
    sInter_subset_of_mem ⟨hUo, hxU⟩
  have hMc : IsCompact M := by
    refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hxM)
    exact ⟨{i}, fun y hy ↦
      mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, hMsub (U i) (hUo i) hi hy⟩⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  exact ⟨M, hMo.mem_nhds hxM, (hMsub U hUo hxU).trans hUs, hMc⟩

/-! ### 2. First-countable spaces with no nontrivial convergent sequence -/

/-- In a first-countable space with no nontrivial convergent sequence, every point has a finite
open neighbourhood. -/
private theorem exists_finite_open_nhds_of_firstCountable_not_ncs {X : Type u} [TopologicalSpace X]
    [FirstCountableTopology X] (hncs : ¬ HasNontrivialConvergentSequence X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Finite := by
  obtain ⟨u, hbasis, hu_anti⟩ := exists_antitone_basis (𝓝 x)
  by_contra hinf
  push Not at hinf
  have hu_inf : ∀ n : ℕ, (u n).Infinite := fun n ↦ by
    obtain ⟨V, hVu, hVo, hxV⟩ := mem_nhds_iff.mp (hbasis.mem_iff.mpr ⟨n, trivial, Subset.rfl⟩)
    exact (hinf V hVo hxV).mono hVu
  -- Recursively choose pairwise distinct points `seq n ∈ u n`.
  let P : ℕ → Type u := fun n ↦ {l : List X // l.length = n ∧ l.Nodup ∧
      ∀ (i : ℕ) (hi : i < l.length), l[i] ∈ u i}
  let build : ∀ n : ℕ, P n := Nat.rec
    ⟨[], rfl, List.nodup_nil, fun _ hi ↦ absurd hi (Nat.not_lt_zero _)⟩
    fun n prev ↦
      let ⟨l, hlen, hnd, hmem⟩ := prev
      have hne : (u n \ {y | y ∈ l}).Nonempty :=
        ((hu_inf n).sdiff l.finite_toSet).nonempty
      let y : X := Classical.choose hne
      have hy : y ∈ u n \ {z | z ∈ l} := Classical.choose_spec hne
      ⟨l ++ [y], by simp [hlen], by
        rw [List.nodup_append]
        refine ⟨hnd, List.nodup_singleton y, fun a ha b hb heq ↦ ?_⟩
        rw [List.mem_singleton] at hb
        subst hb; subst heq
        exact hy.2 ha,
       fun i hi ↦ by
        rw [List.length_append, List.length_singleton, hlen] at hi
        by_cases hlt : i < n
        · have hi' : i < l.length := by omega
          rw [List.getElem_append_left hi']
          exact hmem i hi'
        · have hi_eq : i = n := by omega
          subst hi_eq
          have hget : (l ++ [y])[l.length] = y := by simp
          simpa [hlen] using hy.1⟩
  let seq : ℕ → X := fun n ↦
    (build (n + 1)).val[n]'(by rw [(build (n + 1)).property.1]; omega)
  have hprefix : ∀ (m n : ℕ) (hnm : n < m),
      (build m).val[n]'(by rw [(build m).property.1]; exact hnm) = seq n := by
    intro m
    induction m with
    | zero => intro _ h; exact absurd h (Nat.not_lt_zero _)
    | succ k ih =>
      intro n hnk
      by_cases hlt : n < k
      · have hlen : n < (build k).val.length := by rw [(build k).property.1]; omega
        have h1 : (build (k + 1)).val[n]'(by rw [(build (k + 1)).property.1]; omega) =
            (build k).val[n]'hlen :=
          List.getElem_append_left hlen
        exact h1.trans (ih n hlt)
      · have hkn : n = k := by omega
        subst hkn
        rfl
  have hseq_mem : ∀ n : ℕ, seq n ∈ u n := fun n ↦
    (build (n + 1)).property.2.2 n (by rw [(build (n + 1)).property.1]; omega)
  have hseq_inj : Function.Injective seq := by
    intro i j hij
    let m := max i j + 1
    have hi : i < m := by omega
    have hj : j < m := by omega
    have hi' : i < (build m).val.length := by rw [(build m).property.1]; exact hi
    have hj' : j < (build m).val.length := by rw [(build m).property.1]; exact hj
    have heq : (build m).val[i]'hi' = (build m).val[j]'hj' := by
      rw [hprefix m i hi, hprefix m j hj, hij]
    exact (List.Nodup.getElem_inj_iff (build m).property.2.1).mp heq
  have hseq_tend : Tendsto seq atTop (𝓝 x) := by
    rw [hbasis.tendsto_right_iff]
    intro N _
    rw [eventually_atTop]
    exact ⟨N, fun n hn ↦ hu_anti hn (hseq_mem n)⟩
  exact hncs ⟨seq, x, hseq_inj, hseq_tend⟩

/-- Every first-countable space with no nontrivial convergent sequence is anticompact. -/
theorem firstCountable_not_hasNontrivialConvergentSequence_anticompact {X : Type u}
    [TopologicalSpace X] [FirstCountableTopology X]
    (hncs : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  refine ⟨fun K hKc ↦ ?_⟩
  have hcov : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Finite :=
    exists_finite_open_nhds_of_firstCountable_not_ncs hncs
  choose U hUo hxU hUfin using hcov
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩
  exact (t.finite_toSet.biUnion fun x _ ↦ hUfin x).subset ht

/-- Every first-countable space with no nontrivial convergent sequence is Alexandrov. -/
theorem firstCountable_not_hasNontrivialConvergentSequence_alexandrov {X : Type u}
    [TopologicalSpace X] [FirstCountableTopology X]
    (hncs : ¬ HasNontrivialConvergentSequence X) : AlexandrovDiscrete X := by
  refine ⟨fun S hS ↦ ?_⟩
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U₀, hU₀o, hxU₀, hU₀fin⟩ :=
    exists_finite_open_nhds_of_firstCountable_not_ncs hncs x
  let T : Set (Set X) := (fun W ↦ U₀ ∩ W) '' S
  have hTfin : T.Finite := by
    have hsub : T ⊆ 𝒫 U₀ := by
      rintro _ ⟨W, _, rfl⟩
      exact inter_subset_left
    exact hU₀fin.powerset.subset hsub
  have hTo : ∀ V ∈ T, IsOpen V := by
    rintro _ ⟨W, hWS, rfl⟩
    exact hU₀o.inter (hS W hWS)
  have hIo : IsOpen (U₀ ∩ ⋂₀ T) := hU₀o.inter (hTfin.isOpen_sInter hTo)
  have hxI : x ∈ U₀ ∩ ⋂₀ T := ⟨hxU₀, by rintro _ ⟨W, hWS, rfl⟩; exact ⟨hxU₀, hx W hWS⟩⟩
  have hIsub : U₀ ∩ ⋂₀ T ⊆ ⋂₀ S := fun y ⟨_, hyT⟩ W hWS ↦
    (hyT (U₀ ∩ W) ⟨W, hWS, rfl⟩).2
  exact Filter.mem_of_superset (hIo.mem_nhds hxI) hIsub

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.SampleTrivialResolutions
section _Consolidated_014

/-!
# Elementary resolutions from the 1,000-triple size-3 sample audit

Elementary implication theorems:
* `noetherian ∧ unique-sequential-limits ⇒ finite`
* `t0 ∧ has-dispersion-point ⇒ has-closed-point`
* `noetherian ∧ scattered ⇒ finite`
* `strongly-2-homogeneous ∧ uniquely-homogeneous ⇒ finite`
* `strongly-locally-homogeneous ∧ uniquely-homogeneous ⇒ finite`
* `uniquely-homogeneous ∧ homeomorphism-fixed-point-property ⇒ finite`
* `homogeneous ∧ abelian-homeomorphism-group ⇒ uniquely-homogeneous`
* `compact-open-basis ∧ regular ⇒ zero-dimensional`
* `scattered ⇒ t-d`
* `almost-discrete ⇒ scattered`

Plus elementary space witnesses on `L1SuperContinuum` (`contractible`,
`admits-topological-group-structure`, `¬abelian-homeomorphism-group`,
`¬torsion-homeomorphism-group`) and `CocountableTopology` (`p-space`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SampleTrivialResolutions

universe u

/-! ### 1. Noetherian + unique sequential limits ⇒ finite -/

/-- A Noetherian space with unique sequential limits is finite: any minimal infinite closed set
would carry the cofinite topology, so any injective sequence in it would converge to every point. -/
theorem finite_of_noetherian_uniqueSequentialLimits {X : Type u} [TopologicalSpace X]
    [NoetherianSpace X] [UniqueSequentialLimitsSpace X] : Finite X := by
  classical
  by_contra hinf
  have : Infinite X := not_finite_iff_infinite.mp hinf
  let S : Set (Closeds X) := {F : Closeds X | (F : Set X).Infinite}
  have hSne : S.Nonempty := ⟨⊤, Set.infinite_univ⟩
  obtain ⟨K, hKinf, hKmin⟩ := (wellFounded_lt (α := Closeds X)).has_min S hSne
  have hprop_fin : ∀ F : Closeds X, (F : Set X) ⊂ (K : Set X) → (F : Set X).Finite := by
    intro F hFK
    by_contra hFinf
    exact hKmin F hFinf hFK
  have : Infinite (K : Set X) := Set.infinite_coe_iff.mpr hKinf
  let emb : ℕ ↪ (K : Set X) := Infinite.natEmbedding (K : Set X)
  let f : ℕ → X := fun n ↦ (emb n).val
  have hf_inj : Function.Injective f := Subtype.val_injective.comp emb.injective
  have hf_mem : ∀ n, f n ∈ (K : Set X) := fun n ↦ (emb n).property
  have ha_ne_b : f 0 ≠ f 1 := fun h ↦ by
    have := hf_inj h; omega
  have htend : ∀ y ∈ (K : Set X), Tendsto f atTop (𝓝 y) := by
    intro y hy
    rw [tendsto_nhds]
    intro U hUo hyU
    let F : Closeds X := ⟨(K : Set X) \ U, K.isClosed.sdiff hUo⟩
    have hFsub : (F : Set X) ⊂ (K : Set X) :=
      ssubset_iff_subset_ne.mpr ⟨sdiff_subset, fun heq ↦ by
        have hmem : y ∈ (F : Set X) := heq.symm ▸ hy
        exact hmem.2 hyU⟩
    have hFfin : (F : Set X).Finite := hprop_fin F hFsub
    have hpre_fin : (f ⁻¹' (F : Set X)).Finite := hFfin.preimage hf_inj.injOn
    have hev : ∀ᶠ n in (atTop : Filter ℕ), n ∉ f ⁻¹' (F : Set X) := by
      rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
      convert hpre_fin using 1
      ext n; simp
    filter_upwards [hev] with n hn
    by_contra hnotU
    exact hn ⟨hf_mem n, hnotU⟩
  exact ha_ne_b (UniqueSequentialLimitsSpace.eq_of_tendsto
    (htend (f 0) (hf_mem 0)) (htend (f 1) (hf_mem 1)))

/-! ### 2. T₀ + dispersion point ⇒ has closed point -/

/-- Every T₀ space with a dispersion point has a closed point. -/
theorem hasClosedPoint_of_t0_hasDispersionPoint {X : Type u} [TopologicalSpace X]
    [T0Space X] [HasDispersionPoint X] : HasClosedPoint X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  by_cases hpc : IsClosed ({p} : Set X)
  · exact ⟨p, hpc⟩
  · have hne : (closure ({p} : Set X) \ {p}).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hempty
      have heq : closure ({p} : Set X) = {p} :=
        Subset.antisymm hempty subset_closure
      exact hpc (heq ▸ isClosed_closure)
    obtain ⟨y, hyp, hyp_ne⟩ := hne
    have hpy : p ∉ closure ({y} : Set X) := by
      intro hmem
      have h_insep : Inseparable y p := by
        rw [inseparable_iff_closure_eq]
        exact Subset.antisymm
          (closure_minimal (singleton_subset_iff.mpr hyp) isClosed_closure)
          (closure_minimal (singleton_subset_iff.mpr hmem) isClosed_closure)
      exact hyp_ne (h_insep.eq)
    have hsub : closure ({y} : Set X) ⊆ ({p} : Set X)ᶜ := fun z hz hzp ↦ by
      subst hzp; exact hpy hz
    have hpre : IsPreconnected (closure ({y} : Set X)) :=
      isPreconnected_singleton.closure
    have hss : (closure ({y} : Set X)).Subsingleton := hp _ hsub hpre
    have hcl : closure ({y} : Set X) = {y} :=
      Subset.antisymm (fun z hz ↦ hss hz (subset_closure rfl)) subset_closure
    exact ⟨y, hcl ▸ isClosed_closure⟩

/-! ### 3. Noetherian + scattered ⇒ finite -/

/-- Every Noetherian scattered space is finite (without any separation axiom). -/
theorem finite_of_noetherian_scattered {X : Type u} [TopologicalSpace X]
    [NoetherianSpace X] [ScatteredSpace X] : Finite X := by
  classical
  by_contra hinf
  have : Infinite X := not_finite_iff_infinite.mp hinf
  let S : Set (Closeds X) := {F : Closeds X | (F : Set X).Infinite}
  obtain ⟨K, hKinf, hKmin⟩ :=
    (wellFounded_lt (α := Closeds X)).has_min S ⟨⊤, Set.infinite_univ⟩
  have hnotpp : ¬Preperfect (K : Set X) := fun hpp ↦
    hKinf.nonempty.ne_empty (ScatteredSpace.eq_empty_of_preperfect (K : Set X) hpp)
  rw [Preperfect] at hnotpp
  push Not at hnotpp
  obtain ⟨x, hxK, hxnot⟩ := hnotpp
  rw [accPt_iff_nhds] at hxnot
  push Not at hxnot
  obtain ⟨U, hUmem, hUdisj⟩ := hxnot
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hUmem
  let K' : Closeds X := ⟨(K : Set X) \ V, K.isClosed.sdiff hVo⟩
  have hK'sub : (K' : Set X) ⊂ (K : Set X) :=
    ssubset_iff_subset_ne.mpr ⟨sdiff_subset, fun heq ↦ by
      have hmem : x ∈ (K' : Set X) := heq.symm ▸ hxK
      exact hmem.2 hxV⟩
  have hK'eq : (K' : Set X) = (K : Set X) \ {x} := by
    ext z
    simp only [K', Closeds.coe_mk, Set.mem_sdiff]
    constructor
    · rintro ⟨hzK, hzV⟩
      exact ⟨hzK, fun hzx ↦ hzV (hzx ▸ hxV)⟩
    · rintro ⟨hzK, hzx⟩
      exact ⟨hzK, fun hzV ↦ hzx (hUdisj z ⟨hVU hzV, hzK⟩)⟩
  have hK'inf : (K' : Set X).Infinite := by
    rw [hK'eq]
    exact hKinf.sdiff (finite_singleton x)
  exact hKmin K' hK'inf hK'sub

/-! ### 4. Strongly 2-homogeneous + uniquely homogeneous ⇒ finite -/

/-- Every strongly 2-homogeneous, uniquely homogeneous space has at most 2 points (hence is
finite). -/
theorem finite_of_stronglyTwoHomogeneous_uniquelyHomogeneous {X : Type u} [TopologicalSpace X]
    [StronglyTwoHomogeneousSpace X] [UniquelyHomogeneousSpace X] : Finite X := by
  classical
  by_contra hinf
  have : Infinite X := not_finite_iff_infinite.mp hinf
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨c, hc⟩ := Infinite.exists_notMem_finset ({a, b} : Finset X)
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hc
  obtain ⟨h, ha, hb⟩ := StronglyTwoHomogeneousSpace.out a b a c hab (Ne.symm hc.1)
  have heq : h = Homeomorph.refl X :=
    (UniquelyHomogeneousSpace.out a a).unique ha rfl
  rw [heq] at hb
  exact hc.2 hb.symm

/-! ### 5. Strongly locally homogeneous + uniquely homogeneous ⇒ finite -/

/-- Helper: a space where every bijection is a homeomorphism and that is uniquely homogeneous
has at most 2 points. -/
private lemma finite_of_all_equiv_homeo_uniquelyHomogeneous {X : Type u} [TopologicalSpace X]
    [UniquelyHomogeneousSpace X] (hall : ∀ e : X ≃ X, Continuous e ∧ Continuous e.symm) :
    Finite X := by
  classical
  by_contra hinf
  have : Infinite X := not_finite_iff_infinite.mp hinf
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨c, hc⟩ := Infinite.exists_notMem_finset ({a, b} : Finset X)
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hc
  let e : X ≃ X := Equiv.swap b c
  let h : X ≃ₜ X := ⟨e, (hall e).1, (hall e).2⟩
  have ha : h a = a := Equiv.swap_apply_of_ne_of_ne hab (Ne.symm hc.1)
  have heq : h = Homeomorph.refl X := (UniquelyHomogeneousSpace.out a a).unique ha rfl
  have hb : h b = c := Equiv.swap_apply_left b c
  rw [heq] at hb
  exact hc.2 hb.symm

/-- Every strongly locally homogeneous, uniquely homogeneous space is finite. -/
theorem finite_of_stronglyLocallyHomogeneous_uniquelyHomogeneous {X : Type u} [TopologicalSpace X]
    [StronglyLocallyHomogeneousSpace X] [UniquelyHomogeneousSpace X] : Finite X := by
  classical
  by_cases hproper : ∃ (U : Set X) (x y z : X),
      IsOpen U ∧ x ∈ U ∧ y ∈ U ∧ x ≠ y ∧ z ∉ U ∧
      (∀ a ∈ U, ∀ b ∈ U, ∃ h : X ≃ₜ X, h a = b ∧ ∀ w, w ∉ U → h w = w)
  · obtain ⟨U, x, y, z, _, hxU, hyU, hxy, hzU, htrans⟩ := hproper
    obtain ⟨h, hxy', hfix⟩ := htrans x hxU y hyU
    have hz : h z = z := hfix z hzU
    have heq : h = Homeomorph.refl X := (UniquelyHomogeneousSpace.out z z).unique hz rfl
    rw [heq] at hxy'
    exact (hxy hxy').elim
  · by_cases hsing : ∃ x : X, IsOpen ({x} : Set X)
    · obtain ⟨x₀, hx₀⟩ := hsing
      have : DiscreteTopology X := by
        rw [discreteTopology_iff_isOpen_singleton]
        intro x
        obtain ⟨h, hh, _⟩ := UniquelyHomogeneousSpace.out x₀ x
        have heq : ({x} : Set X) = h '' {x₀} := by simp [hh]
        rw [heq]
        exact h.isOpenMap _ hx₀
      exact finite_of_all_equiv_homeo_uniquelyHomogeneous fun e ↦
        ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩
    · have hind : ∀ W : Set X, IsOpen W → W.Nonempty → W = Set.univ := by
        intro W hWo ⟨x, hxW⟩
        obtain ⟨U, hUo, hxU, hUW, htrans⟩ := StronglyLocallyHomogeneousSpace.out x W hWo hxW
        by_contra hWne
        have hUne : U ≠ Set.univ := fun h ↦
          hWne (Set.eq_univ_of_subset hUW (by rw [h]))
        obtain ⟨z, hzU⟩ : ∃ z, z ∉ U := by
          by_contra hall; push Not at hall; exact hUne (Set.eq_univ_of_forall hall)
        have hUnotSing : ∃ y ∈ U, x ≠ y := by
          by_contra hall; push Not at hall
          have hUeq : U = {x} := Set.Subset.antisymm (fun y hy ↦ (hall y hy).symm)
            (singleton_subset_iff.mpr hxU)
          exact hsing ⟨x, hUeq ▸ hUo⟩
        obtain ⟨y, hyU, hxy⟩ := hUnotSing
        exact hproper ⟨U, x, y, z, hUo, hxU, hyU, hxy, hzU, htrans⟩
      exact finite_of_all_equiv_homeo_uniquelyHomogeneous fun e ↦
        ⟨continuous_def.mpr fun s hs ↦ by
            rcases s.eq_empty_or_nonempty with rfl | hne
            · simp
            · rw [hind s hs hne]; exact isOpen_univ,
         continuous_def.mpr fun s hs ↦ by
            rcases s.eq_empty_or_nonempty with rfl | hne
            · simp
            · rw [hind s hs hne]; exact isOpen_univ⟩

/-! ### 6. Uniquely homogeneous + homeomorphism fixed-point property ⇒ finite -/

/-- A uniquely homogeneous space with the homeomorphism fixed-point property has at most one
point, hence is finite. -/
theorem finite_of_uniquelyHomogeneous_homeomorphismFixedPointProperty {X : Type u}
    [TopologicalSpace X] [UniquelyHomogeneousSpace X] [HomeomorphismFixedPointProperty X] :
    Finite X := by
  have : Subsingleton X := ⟨fun x y ↦ by
    obtain ⟨h, hxy, _⟩ := UniquelyHomogeneousSpace.out x y
    obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out h
    have heq : h = Homeomorph.refl X := (UniquelyHomogeneousSpace.out z z).unique hz rfl
    rw [heq] at hxy
    exact hxy⟩
  infer_instance

/-! ### 7. Homogeneous + abelian homeomorphism group ⇒ uniquely homogeneous -/

/-- If `Homeo(X)` is abelian and acts transitively on `X`, then it acts sharply transitively:
every homogeneous space with an abelian homeomorphism group is uniquely homogeneous. -/
theorem uniquelyHomogeneous_of_homogeneous_abelianHomeo {X : Type u} [TopologicalSpace X]
    [HomogeneousSpace X] [AbelianHomeomorphismGroup X] : UniquelyHomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨h, hxy⟩ := HomogeneousSpace.out x y
  refine ⟨h, hxy, fun g hgy ↦ ?_⟩
  ext z
  obtain ⟨k, hkz⟩ := HomogeneousSpace.out x z
  have hgk : k.trans g = g.trans k := AbelianHomeomorphismGroup.out k g
  have hhk : k.trans h = h.trans k := AbelianHomeomorphismGroup.out k h
  have h1 : g z = k (g x) := by
    have := congrArg (fun f : X ≃ₜ X ↦ f x) hgk
    simpa [Homeomorph.trans_apply, hkz] using this
  have h2 : h z = k (h x) := by
    have := congrArg (fun f : X ≃ₜ X ↦ f x) hhk
    simpa [Homeomorph.trans_apply, hkz] using this
  rw [h1, h2, hgy, hxy]

/-! ### 8. Compact open basis + regular ⇒ zero-dimensional -/

/-- In a regular space, every compact open set is clopen, so a basis of compact open sets is a
basis of clopen sets. -/
theorem zeroDimensional_of_prespectral_regular {X : Type u} [TopologicalSpace X]
    [PrespectralSpace X] [RegularSpace X] : ZeroDimensionalSpace X := by
  have hclopen : ∀ K : Set X, IsOpen K → IsCompact K → IsClopen K := by
    intro K hKo hKc
    refine ⟨?_, hKo⟩
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    have hsep : ∀ x : K, ∃ U V : Set X,
        IsOpen U ∧ IsOpen V ∧ (x : X) ∈ U ∧ y ∈ V ∧ Disjoint U V := by
      intro ⟨x, hx⟩
      have hKcl : IsClosed Kᶜ := hKo.isClosed_compl
      have hxnot : x ∉ Kᶜ := fun h ↦ h hx
      have hdisj := RegularSpace.regular hKcl hxnot
      rw [((hasBasis_nhdsSet Kᶜ).disjoint_iff (nhds_basis_opens x))] at hdisj
      obtain ⟨V, ⟨hVo, hKV⟩, U, ⟨hxU, hUo⟩, hUV⟩ := hdisj
      exact ⟨U, V, hUo, hVo, hxU, hKV hy, hUV.symm⟩
    choose U V hUo hVo hxU hyV hdisj using hsep
    obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo fun x hx ↦
      mem_iUnion.mpr ⟨⟨x, hx⟩, hxU ⟨x, hx⟩⟩
    refine mem_nhds_iff.mpr ⟨⋂ x ∈ t, V x, ?_, isOpen_biInter_finset fun x _ ↦ hVo x,
      mem_iInter₂.mpr fun x _ ↦ hyV x⟩
    intro z hz hzK
    obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.mp (ht hzK)
    exact Set.disjoint_left.mp (hdisj x) hzx (mem_iInter₂.mp hz x hxt)
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.2) fun x U hxU hUo ↦ ?_
  obtain ⟨K, ⟨hKo, hKc⟩, hxK, hKU⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxU hUo
  exact ⟨K, hclopen K hKo hKc, hxK, hKU⟩

/-! ### 9. Scattered ⇒ T_D -/

/-- Every scattered space is T_D (every singleton is locally closed, without any separation
axiom). -/
theorem tdSpace_of_scattered {X : Type u} [TopologicalSpace X] [ScatteredSpace X] :
    TDSpace X := by
  refine ⟨fun x ↦ ?_⟩
  let F : Set X := closure ({x} : Set X)
  have hFne : F.Nonempty := ⟨x, subset_closure rfl⟩
  have hnotpp : ¬Preperfect F := fun hpp ↦
    hFne.ne_empty (ScatteredSpace.eq_empty_of_preperfect F hpp)
  rw [Preperfect] at hnotpp
  push Not at hnotpp
  obtain ⟨y, hyF, hynot⟩ := hnotpp
  rw [accPt_iff_nhds] at hynot
  push Not at hynot
  obtain ⟨U, hUmem, hUdisj⟩ := hynot
  obtain ⟨V, hVU, hVo, hyV⟩ := mem_nhds_iff.mp hUmem
  have hxV : x ∈ V := by
    have hne := mem_closure_iff.mp hyF V hVo hyV
    obtain ⟨z, hzV, hzx⟩ := hne
    rwa [mem_singleton_iff.mp hzx] at hzV
  have hxy : x = y := hUdisj x ⟨hVU hxV, subset_closure rfl⟩
  subst hxy
  have heq : ({x} : Set X) = V ∩ F := by
    ext z
    simp only [mem_singleton_iff, mem_inter_iff]
    constructor
    · rintro rfl; exact ⟨hxV, subset_closure rfl⟩
    · rintro ⟨hzV, hzF⟩
      exact hUdisj z ⟨hVU hzV, hzF⟩
  rw [heq]
  exact hVo.isLocallyClosed.inter isClosed_closure.isLocallyClosed

/-! ### 10. Almost discrete ⇒ scattered -/

/-- Every almost discrete space is scattered: any nonempty subset either contains an isolated
point of the space, or is the singleton of the unique non-isolated point. -/
theorem scattered_of_almostDiscrete {X : Type u} [TopologicalSpace X] [AlmostDiscreteSpace X] :
    ScatteredSpace X := by
  obtain ⟨p, _, hiso⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hne
  by_cases hxp : x = p
  · subst hxp
    have hacc : AccPt x (𝓟 s) := hs x hx
    rw [accPt_iff_nhds] at hacc
    obtain ⟨y, ⟨_, hyS⟩, hyp⟩ := hacc univ univ_mem
    have hyacc : AccPt y (𝓟 s) := hs y hyS
    rw [accPt_iff_nhds] at hyacc
    obtain ⟨z, ⟨hzy, _⟩, hzne⟩ := hyacc {y} ((hiso y hyp).mem_nhds rfl)
    exact hzne (mem_singleton_iff.mp hzy)
  · have hxacc : AccPt x (𝓟 s) := hs x hx
    rw [accPt_iff_nhds] at hxacc
    obtain ⟨z, ⟨hzx, _⟩, hzne⟩ := hxacc {x} ((hiso x hxp).mem_nhds rfl)
    exact hzne (mem_singleton_iff.mp hzx)

/-! ### 11. Space witnesses on `L1SuperContinuum` and `CocountableTopology` -/

/-- `L1SuperContinuum` is contractible (as a real normed vector space). -/
theorem l1SuperContinuum_contractible :
    ContractibleSpace SizeThreeGapResolutions.L1SuperContinuum := inferInstance

/-- `L1SuperContinuum` admits a topological group structure (under vector addition). -/
theorem l1SuperContinuum_admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure SizeThreeGapResolutions.L1SuperContinuum := by
  let g : Group SizeThreeGapResolutions.L1SuperContinuum := {
    mul := (· + ·)
    one := 0
    inv := Neg.neg
    mul_assoc := add_assoc
    one_mul := zero_add
    mul_one := add_zero
    inv_mul_cancel := neg_add_cancel
  }
  exact ⟨g, @IsTopologicalGroup.mk _ _ g { continuous_mul := continuous_add }
    { continuous_inv := continuous_neg }⟩

/-- `L1SuperContinuum` does not have an abelian homeomorphism group: scaling by `2` does not
commute with translation by a nonzero vector. -/
theorem l1SuperContinuum_not_abelianHomeo :
    ¬AbelianHomeomorphismGroup SizeThreeGapResolutions.L1SuperContinuum := by
  intro ⟨hcomm⟩
  let e : SizeThreeGapResolutions.L1SuperContinuum :=
    lp.single (p := 1) (E := fun _ : SizeTwoGapResolutions.SuperContinuum ↦ ℝ) ∅ (1 : ℝ)
  have he0 : e ≠ 0 := by
    intro h
    have h1 := congrArg (fun f : SizeThreeGapResolutions.L1SuperContinuum ↦ f ∅) h
    simp [e, lp.single_apply] at h1
  let h1 : SizeThreeGapResolutions.L1SuperContinuum ≃ₜ SizeThreeGapResolutions.L1SuperContinuum :=
    Homeomorph.addRight e
  let h2 : SizeThreeGapResolutions.L1SuperContinuum ≃ₜ SizeThreeGapResolutions.L1SuperContinuum :=
    Homeomorph.smulOfNeZero (2 : ℝ) two_ne_zero
  have h := congrArg (fun f ↦ f 0) (hcomm h1 h2)
  change (2 : ℝ) • (0 + e) = (2 : ℝ) • 0 + e at h
  rw [zero_add, smul_zero, zero_add] at h
  have h2e : (2 : ℝ) • e = e + e := two_smul ℝ e
  rw [h2e] at h
  have : e = 0 := by
    have := congrArg (fun x ↦ x - e) h
    simpa using this
  exact he0 this

/-- `L1SuperContinuum` does not have a torsion homeomorphism group: scaling by `2` has infinite
order. -/
theorem l1SuperContinuum_not_torsionHomeo :
    ¬TorsionHomeomorphismGroup SizeThreeGapResolutions.L1SuperContinuum := by
  intro ⟨htors⟩
  let e : SizeThreeGapResolutions.L1SuperContinuum :=
    lp.single (p := 1) (E := fun _ : SizeTwoGapResolutions.SuperContinuum ↦ ℝ) ∅ (1 : ℝ)
  let h : SizeThreeGapResolutions.L1SuperContinuum ≃ₜ SizeThreeGapResolutions.L1SuperContinuum :=
    Homeomorph.smulOfNeZero (2 : ℝ) two_ne_zero
  obtain ⟨n, hn, hpow⟩ := htors h
  have hiter : ∀ k : ℕ, (⇑h)^[k] e = ((2 : ℝ) ^ k) • e := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Function.iterate_succ_apply', ih, pow_succ', mul_smul]
      rfl
  have heq : ((2 : ℝ) ^ n) • e = e := by
    rw [← hiter n, hpow]
    rfl
  have hval := congrArg (fun f : SizeThreeGapResolutions.L1SuperContinuum ↦ f ∅) heq
  simp only [lp.coeFn_smul, Pi.smul_apply, smul_eq_mul, e, lp.single_apply,
    Pi.single_eq_same, mul_one] at hval
  have hgt : (1 : ℝ) < (2 : ℝ) ^ n := one_lt_pow₀ (by norm_num) (Nat.pos_iff_ne_zero.mp hn)
  exact hgt.ne' hval

/-- Every cocountable topology is a P-space: a countable intersection of open sets is either empty
or has a countable union of countable complements. -/
theorem cocountableTopology_pSpace {X : Type u} :
    PSpace (CocountableTopology X) := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨U, hUo, hUc, rfl⟩ := hs
  rw [CocountableTopology.isOpen_iff]
  intro hne
  rw [Set.compl_sInter, Set.sUnion_image]
  refine hUc.biUnion fun u hu ↦ ?_
  have hune : u.Nonempty := hne.mono (Set.sInter_subset_of_mem hu)
  exact (CocountableTopology.isOpen_iff.mp (hUo u hu)) hune

/-! ### 12. Elementary operator transfers (`submetrizable`, `p-space`) and `TwoPointIndiscrete` -/

/-- A product of two submetrizable spaces is submetrizable. -/
theorem submetrizableSpace_prod {X Y : Type u} [tX : TopologicalSpace X] [tY : TopologicalSpace Y]
    [SubmetrizableSpace X] [SubmetrizableSpace Y] : SubmetrizableSpace (X × Y) := by
  obtain ⟨mX, hleX, hmetX⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
  obtain ⟨mY, hleY, hmetY⟩ := SubmetrizableSpace.exists_metrizable_le (X := Y)
  have hmetProd : @MetrizableSpace (X × Y) (@instTopologicalSpaceProd X Y mX mY) := by
    let : TopologicalSpace X := mX
    let : TopologicalSpace Y := mY
    infer_instance
  refine @SubmetrizableSpace.mk (X × Y) (@instTopologicalSpaceProd X Y tX tY)
    ⟨@instTopologicalSpaceProd X Y mX mY, ?_, hmetProd⟩
  intro s hs
  rw [@isOpen_prod_iff X Y tX tY]
  intro x y hxy
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := (@isOpen_prod_iff X Y mX mY s).mp hs x y hxy
  exact ⟨u, v, hleX u hu, hleY v hv, hxu, hyv, huv⟩

/-- If `X × Y` is submetrizable and `Y` is nonempty, then `X` is submetrizable. -/
theorem submetrizableSpace_of_prod_left {X Y : Type u} [tX : TopologicalSpace X]
    [tY : TopologicalSpace Y] [Nonempty Y] [SubmetrizableSpace (X × Y)] :
    SubmetrizableSpace X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  obtain ⟨m, hle, hmet⟩ := SubmetrizableSpace.exists_metrizable_le (X := X × Y)
  let f : X → X × Y := fun x ↦ (x, y₀)
  refine @SubmetrizableSpace.mk X tX ⟨TopologicalSpace.induced f m, ?_, ?_⟩
  · intro s ⟨u, hu, hsu⟩
    rw [← hsu]
    have hu' : @IsOpen (X × Y) (@instTopologicalSpaceProd X Y tX tY) u := hle u hu
    rw [@isOpen_iff_mem_nhds X tX]
    intro x hx
    obtain ⟨a, b, ha, hb, hxa, hyb, hab⟩ := (@isOpen_prod_iff X Y tX tY u).mp hu' x y₀ hx
    exact Filter.mem_of_superset (IsOpen.mem_nhds ha hxa) fun x' hx' ↦ hab ⟨hx', hyb⟩
  · let : TopologicalSpace (X × Y) := m
    let : TopologicalSpace X := TopologicalSpace.induced f m
    have hfinj : Function.Injective f := fun _ _ h ↦ (Prod.mk.inj h).1
    exact (Topology.IsEmbedding.mk ⟨rfl⟩ hfinj).metrizableSpace

/-- If `X × Y` is submetrizable and `X` is nonempty, then `Y` is submetrizable. -/
theorem submetrizableSpace_of_prod_right {X Y : Type u} [tX : TopologicalSpace X]
    [tY : TopologicalSpace Y] [Nonempty X] [SubmetrizableSpace (X × Y)] :
    SubmetrizableSpace Y := by
  have : SubmetrizableSpace (Y × X) :=
    (TopologyByExample.Homeomorph.submetrizableSpace_iff (Homeomorph.prodComm X Y)).mp inferInstance
  exact submetrizableSpace_of_prod_left (X := Y) (Y := X)

/-- A disjoint union `X ⊕ Y` is submetrizable iff both `X` and `Y` are submetrizable. -/
theorem sum_submetrizableSpace_iff {X Y : Type u} [tX : TopologicalSpace X]
    [tY : TopologicalSpace Y] :
    SubmetrizableSpace (X ⊕ Y) ↔ SubmetrizableSpace X ∧ SubmetrizableSpace Y := by
  constructor
  · intro h
    obtain ⟨m, hle, hmet⟩ := h.exists_metrizable_le
    constructor
    · refine @SubmetrizableSpace.mk X tX ⟨TopologicalSpace.induced Sum.inl m, ?_, ?_⟩
      · intro s ⟨u, hu, hsu⟩
        rw [← hsu]
        exact ((@isOpen_sum_iff X Y tX tY u).mp (hle u hu)).1
      · let : TopologicalSpace (X ⊕ Y) := m
        let : TopologicalSpace X := TopologicalSpace.induced Sum.inl m
        exact (Topology.IsEmbedding.mk ⟨rfl⟩ Sum.inl_injective).metrizableSpace
    · refine @SubmetrizableSpace.mk Y tY ⟨TopologicalSpace.induced Sum.inr m, ?_, ?_⟩
      · intro s ⟨u, hu, hsu⟩
        rw [← hsu]
        exact ((@isOpen_sum_iff X Y tX tY u).mp (hle u hu)).2
      · let : TopologicalSpace (X ⊕ Y) := m
        let : TopologicalSpace Y := TopologicalSpace.induced Sum.inr m
        exact (Topology.IsEmbedding.mk ⟨rfl⟩ Sum.inr_injective).metrizableSpace
  · rintro ⟨hX, hY⟩
    obtain ⟨mX, hleX, hmetX⟩ := hX.exists_metrizable_le
    obtain ⟨mY, hleY, hmetY⟩ := hY.exists_metrizable_le
    have hmetSum : @MetrizableSpace (X ⊕ Y) (@instTopologicalSpaceSum X Y mX mY) := by
      let : TopologicalSpace X := mX
      let : TopologicalSpace Y := mY
      infer_instance
    refine @SubmetrizableSpace.mk (X ⊕ Y) (@instTopologicalSpaceSum X Y tX tY)
      ⟨@instTopologicalSpaceSum X Y mX mY, ?_, hmetSum⟩
    intro s hs
    exact (@isOpen_sum_iff X Y tX tY s).mpr
      ⟨hleX _ ((@isOpen_sum_iff X Y mX mY s).mp hs).1,
       hleY _ ((@isOpen_sum_iff X Y mX mY s).mp hs).2⟩

/-- The closed extension of `X` is a P-space iff `X` is a P-space. -/
theorem closedExtension_pSpace_iff {X : Type u} [TopologicalSpace X] :
    PSpace (ClosedExtension X) ↔ PSpace X := by
  constructor
  · intro h
    refine ⟨fun s hs ↦ ?_⟩
    obtain ⟨U, hUo, hUc, rfl⟩ := hs
    let V : Set (Set (ClosedExtension X)) :=
      (fun u : Set X ↦ insert ClosedExtension.point (ClosedExtension.some '' u)) '' U
    have hVo : ∀ v ∈ V, IsOpen v := by
      rintro _ ⟨u, huU, rfl⟩
      rw [ClosedExtension.isOpen_iff]
      refine ⟨?_, fun _ ↦ mem_insert _ _⟩
      have hpre : ClosedExtension.some ⁻¹'
          insert ClosedExtension.point (ClosedExtension.some '' u) = u := by
        ext x
        constructor
        · rintro (h | ⟨y, hyu, hyx⟩)
          · exact absurd h (Option.some_ne_none x)
          · exact Option.some.inj hyx ▸ hyu
        · intro hx; exact Or.inr ⟨x, hx, rfl⟩
      rw [hpre]
      exact hUo u huU
    have hVopen : IsOpen (⋂₀ V) := h.isOpen_of_isGδ (⋂₀ V) ⟨V, hVo, hUc.image _, rfl⟩
    have hpre : ClosedExtension.some ⁻¹' (⋂₀ V) = ⋂₀ U := by
      ext x
      simp only [mem_preimage, mem_sInter, V, mem_image, forall_exists_index, and_imp,
        forall_apply_eq_imp_iff₂]
      constructor
      · intro h u hu
        rcases h u hu with hpt | ⟨y, hyu, hyx⟩
        · exact absurd hpt (Option.some_ne_none x)
        · exact Option.some.inj hyx ▸ hyu
      · intro h u hu
        exact Or.inr ⟨x, h u hu, rfl⟩
    rw [← hpre]
    exact (ClosedExtension.isOpen_iff.mp hVopen).1
  · intro h
    refine ⟨fun s hs ↦ ?_⟩
    obtain ⟨U, hUo, hUc, rfl⟩ := hs
    rw [ClosedExtension.isOpen_iff]
    constructor
    · have hG : IsGδ (ClosedExtension.some ⁻¹' (⋂₀ U)) := by
        refine ⟨(fun u ↦ ClosedExtension.some ⁻¹' u) '' U, ?_, hUc.image _, ?_⟩
        · rintro _ ⟨u, huU, rfl⟩
          exact (ClosedExtension.isOpen_iff.mp (hUo u huU)).1
        · ext x; simp
      exact h.isOpen_of_isGδ _ hG
    · intro hne u huU
      exact (ClosedExtension.isOpen_iff.mp (hUo u huU)).2
        (hne.mono (Set.sInter_subset_of_mem huU))

/-- The two-point indiscrete space `WithTopology Bool ⊤`. -/
abbrev TwoPointIndiscrete : Type := WithTopology Bool ⊤

/-- The two-point indiscrete space is uniquely homogeneous. -/
theorem twoPointIndiscrete_uniquelyHomogeneous :
    UniquelyHomogeneousSpace TwoPointIndiscrete := by
  refine ⟨fun x y ↦ ?_⟩
  let e : TwoPointIndiscrete ≃ Bool := WithTopology.equiv Bool ⊤
  let bnot : Bool ≃ Bool := ⟨Bool.not, Bool.not, Bool.not_not, Bool.not_not⟩
  let f : TwoPointIndiscrete ≃ TwoPointIndiscrete :=
    if x = y then Equiv.refl _ else (e.trans bnot).trans e.symm
  have hcont : ∀ g : TwoPointIndiscrete ≃ TwoPointIndiscrete, Continuous g := fun g ↦
    IndiscreteTopology.continuous g
  refine ⟨⟨f, hcont f, hcont f.symm⟩, ?_, fun g hg ↦ ?_⟩
  · change f x = y
    by_cases hxy : x = y
    · simp [f, hxy]
    · simp only [f, hxy, ↓reduceIte, Equiv.trans_apply, bnot, Equiv.coe_fn_mk]
      apply e.injective
      rw [e.apply_symm_apply]
      have hne : e x ≠ e y := fun h ↦ hxy (e.injective h)
      cases hx : e x <;> cases hy : e y <;> simp_all
  · apply Homeomorph.ext; intro z
    have hxy_eq : g x = f x := by
      rw [hg]
      by_cases hxy : x = y
      · simp [f, hxy]
      · simp only [f, hxy, ↓reduceIte, Equiv.trans_apply, bnot, Equiv.coe_fn_mk]
        apply e.injective
        rw [e.apply_symm_apply]
        have hne : e x ≠ e y := fun h ↦ hxy (e.injective h)
        cases hx : e x <;> cases hy : e y <;> simp_all
    by_cases hzx : z = x
    · subst hzx; exact hxy_eq
    · apply e.injective
      have hgz : e (g z) ≠ e (g x) := fun h ↦ hzx (g.injective (e.injective h))
      have hfz : e (f z) ≠ e (f x) := fun h ↦ hzx (f.injective (e.injective h))
      rw [hxy_eq] at hgz
      cases h1 : e (g z) <;> cases h2 : e (f z) <;> cases h3 : e (f x) <;> simp_all

/-- The two-point indiscrete space has an abelian homeomorphism group. -/
theorem twoPointIndiscrete_abelianHomeo :
    AbelianHomeomorphismGroup TwoPointIndiscrete := by
  let e : TwoPointIndiscrete ≃ Bool := WithTopology.equiv Bool ⊤
  refine ⟨fun f g ↦ ?_⟩
  apply Homeomorph.ext; intro x
  have hcase : ∀ h : TwoPointIndiscrete ≃ₜ TwoPointIndiscrete,
      (∀ z, e (h z) = e z) ∨ (∀ z, e (h z) = !(e z)) := by
    intro h
    by_cases h0 : e (h (e.symm false)) = false
    · left
      intro z
      cases hz : e z
      · have hze : z = e.symm false := e.injective (by simpa using hz)
        subst hze; exact h0
      · have hze : z = e.symm true := e.injective (by simpa using hz)
        subst hze
        cases h1 : e (h (e.symm true))
        · exfalso
          have := h.injective (e.injective (h0.trans h1.symm))
          have := congrArg e this
          simp at this
        · rfl
    · right
      have h0' : e (h (e.symm false)) = true := by
        cases hv : e (h (e.symm false))
        · exact (h0 hv).elim
        · rfl
      intro z
      cases hz : e z
      · have hze : z = e.symm false := e.injective (by simpa using hz)
        subst hze; exact h0'
      · have hze : z = e.symm true := e.injective (by simpa using hz)
        subst hze
        cases h1 : e (h (e.symm true))
        · rfl
        · exfalso
          have := h.injective (e.injective (h0'.trans h1.symm))
          have := congrArg e this
          simp at this
  apply e.injective
  rcases hcase f with hf | hf <;> rcases hcase g with hg | hg <;>
    simp [Homeomorph.trans_apply, hf, hg]

end TopologyByExample.SampleTrivialResolutions

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.SolenoidProducts
section _Consolidated_015

/-!
# Products of the dyadic solenoid with the real line and with a two-point space

The dyadic solenoid `S` is a compact metrizable connected topological group that is not locally
connected. By Ungar's theorem (a connected, locally compact, countable dense homogeneous Polish
space is locally connected) it is not countable dense homogeneous. We show:

* `S × ℝ` is a non-compact bihomogeneous Polish space that is not countable dense homogeneous:
  it is connected and locally compact, and it is not locally connected because local connectedness
  passes to the open continuous image `S`.
* `S × Bool` (two disjoint copies of `S`) is a disconnected bihomogeneous Polish space that is not
  countable dense homogeneous: for a connected space `Y`, countable dense homogeneity passes from
  `Y × Bool` to `Y`, since an autohomeomorphism of `Y × Bool` carries `Y × {true}` onto one of the
  two copies of `Y`, and taking countable dense sets of the form `D × Bool` lets its restriction
  carry `D₁` onto `D₂`.

Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SolenoidProducts

open TopologyByExample TopologyByExample.PolishSpaces

/-- The dyadic solenoid (a local abbreviation). -/
abbrev S : Type := DyadicSolenoid.Space


/-- The dyadic solenoid is completely metrizable (it is compact and metrizable). -/
instance : IsCompletelyMetrizableSpace S :=
  isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

/-- The dyadic solenoid is not locally connected (it is an indecomposable continuum). -/
theorem solenoid_not_locallyConnected : ¬ LocallyConnectedSpace S :=
  DyadicSolenoid.indecomposable.not_locallyConnectedSpace

/-- The dyadic solenoid is bihomogeneous (it is a topological group). -/
theorem solenoid_bihomogeneous : BihomogeneousSpace S :=
  have := dyadicSolenoid_admitsTopologicalGroupStructure
  admitsTopologicalGroupStructure_bihomogeneous

/-- The real line is bihomogeneous: `t ↦ x + y - t` swaps `x` and `y`. -/
theorem real_bihomogeneous : BihomogeneousSpace ℝ :=
  ⟨fun x y => ⟨Homeomorph.subLeft (x + y), by simp, by simp⟩⟩

/-- The two-point discrete space is bihomogeneous. -/
theorem bool_bihomogeneous : BihomogeneousSpace Bool :=
  ⟨fun x y => ⟨(Equiv.swap x y).toHomeomorph (fun s => by simp only [isOpen_discrete]),
    by simp, by simp⟩⟩

/-- Local connectedness passes from `X × Y` to `X` when `Y` is nonempty. -/
theorem locallyConnected_of_prod_left {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty Y] [LocallyConnectedSpace (X × Y)] : LocallyConnectedSpace X :=
  (isOpenMap_fst.isQuotientMap continuous_fst (Prod.fst_surjective (α := X) (β := Y))).isCoinducing
    |>.locallyConnectedSpace

/-- The dyadic solenoid is not countable dense homogeneous. -/
theorem solenoid_not_cdh : ¬ CountableDenseHomogeneousSpace S := fun _ =>
  solenoid_not_locallyConnected connected_locallyCompact_polish_cdh_locallyConnected

/-- The product of the dyadic solenoid and the real line is not countable dense homogeneous. -/
theorem solenoidReal_not_cdh : ¬ CountableDenseHomogeneousSpace (S × ℝ) := fun _ =>
  have : LocallyConnectedSpace (S × ℝ) := connected_locallyCompact_polish_cdh_locallyConnected
  solenoid_not_locallyConnected (locallyConnected_of_prod_left (Y := ℝ))

/-- The product of the dyadic solenoid and the real line is not compact. -/
theorem solenoidReal_not_compact : ¬ CompactSpace (S × ℝ) := fun h =>
  noncompact_univ ℝ (by
    simpa [Set.image_univ, Prod.snd_surjective.range_eq] using
      (isCompact_univ (X := S × ℝ)).image continuous_snd)

/-- CDH passes from `Y × Bool` to a preconnected `Y`. -/
theorem cdh_of_prod_bool {Y : Type*} [TopologicalSpace Y] [PreconnectedSpace Y]
    [CountableDenseHomogeneousSpace (Y × Bool)] : CountableDenseHomogeneousSpace Y := by
  refine ⟨fun D₁ D₂ h1c h1d h2c h2d => ?_⟩
  rcases isEmpty_or_nonempty Y with hY | ⟨⟨y₀⟩⟩
  · exact ⟨Homeomorph.refl Y, by simp [Set.eq_empty_of_isEmpty]⟩
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out (D₁ ×ˢ (Set.univ : Set Bool))
    (D₂ ×ˢ (Set.univ : Set Bool))
    (h1c.prod Set.countable_univ) (h1d.prod dense_univ)
    (h2c.prod Set.countable_univ) (h2d.prod dense_univ)
  set c := (h (y₀, true)).2 with hc_def
  have hc : ∀ y, (h (y, true)).2 = c := fun y =>
    (continuous_snd.comp (h.continuous.comp (continuous_id.prodMk continuous_const))
      ).isConst_of_preconnectedSpace y y₀
  have hd : ∀ y, (h.symm (y, c)).2 = true := by
    intro y
    have h0 : (h.symm ((h (y₀, true)).1, c)).2 = true := by
      have : ((h (y₀, true)).1, c) = h (y₀, true) := Prod.ext rfl rfl
      rw [this, h.symm_apply_apply]
    rw [← h0]
    exact (continuous_snd.comp (h.symm.continuous.comp (continuous_id.prodMk continuous_const))
      ).isConst_of_preconnectedSpace _ _
  have hfwd : ∀ y, h (y, true) = ((h (y, true)).1, c) := fun y => Prod.ext rfl (hc y)
  have hbwd : ∀ y, h.symm (y, c) = ((h.symm (y, c)).1, true) := fun y => Prod.ext rfl (hd y)
  let G : Y ≃ₜ Y :=
    { toFun := fun y => (h (y, true)).1
      invFun := fun y => (h.symm (y, c)).1
      left_inv := fun y => by
        simp only
        rw [← hfwd, h.symm_apply_apply]
      right_inv := fun y => by
        simp only
        rw [← hbwd, h.apply_symm_apply]
      continuous_toFun :=
        continuous_fst.comp (h.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun :=
        continuous_fst.comp (h.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  refine ⟨G, Set.ext fun y => ⟨?_, fun hy => ?_⟩⟩
  · rintro ⟨z, hz, rfl⟩
    have : h (z, true) ∈ D₂ ×ˢ (Set.univ : Set Bool) :=
      hh ▸ Set.mem_image_of_mem h ⟨hz, Set.mem_univ _⟩
    exact this.1
  · have hmem : (y, c) ∈ h '' (D₁ ×ˢ (Set.univ : Set Bool)) := hh ▸ ⟨hy, Set.mem_univ _⟩
    obtain ⟨p, hp, hpy⟩ := hmem
    have hp' : p = ((h.symm (y, c)).1, true) := by rw [← hbwd, ← hpy, h.symm_apply_apply]
    refine ⟨(h.symm (y, c)).1, ?_, ?_⟩
    · rw [hp'] at hp
      exact hp.1
    · change (h ((h.symm (y, c)).1, true)).1 = y
      rw [← hbwd, h.apply_symm_apply]


/-- Two disjoint copies of the dyadic solenoid do not form a countable dense homogeneous space. -/
theorem solenoidBool_not_cdh : ¬ CountableDenseHomogeneousSpace (S × Bool) := fun _ =>
  solenoid_not_cdh cdh_of_prod_bool

/-- Two disjoint copies of the dyadic solenoid do not form a connected space. -/
theorem solenoidBool_not_preconnected : ¬ PreconnectedSpace (S × Bool) := fun _ => by
  obtain ⟨s⟩ := (inferInstance : Nonempty S)
  have := (continuous_snd (X := S) (Y := Bool)).isConst_of_preconnectedSpace (s, true) (s, false)
  simp at this

/-- The product of the dyadic solenoid and the real line is bihomogeneous. -/
theorem solenoidReal_bihomogeneous : BihomogeneousSpace (S × ℝ) :=
  have := solenoid_bihomogeneous
  have := real_bihomogeneous
  prod_bihomogeneous

/-- Two disjoint copies of the dyadic solenoid form a bihomogeneous space. -/
theorem solenoidBool_bihomogeneous : BihomogeneousSpace (S × Bool) :=
  have := solenoid_bihomogeneous
  have := bool_bihomogeneous
  prod_bihomogeneous


end TopologyByExample.OpenProblems.Solutions.SolenoidProducts

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.TriageBatch4Theorems
section _Consolidated_016

/-!
# Sharpenings and Counterexamples from Open-Problem Triage Batch 4

This module formalizes five knock-out results surfaced in Batch 4:

1. `clopenDispersionTree_not_subsingleton`: the clopen dispersion tree has at least two points
   (resolving eleven `biconnected` frontier pairs in the Polish spaces study).
2. `rigid_t0Space`: every rigid space is `T₀` (swapping two indistinguishable points gives a
   nontrivial autohomeomorphism, knocking out `t1` sharpness on rigid zero-dimensional spaces).
3. `alexandrov_pSpace`: every Alexandrov space is a P-space (knocking out `p-space => anticompact`
   and `p-space => sequentially-discrete` without `T₁`).
4. `finite_hereditarilyParacompactSpace`: every finite space is hereditarily paracompact (knocking
   out `hereditarily-paracompact => completely-normal` without `T₂` via `pseudocircle`).
5. `connected_locallyCompact_metrizable_sigmaCompact` (Alexandroff 1924): every connected, locally
   compact, metrizable space is `σ`-compact (and hence separable, knocking out dropping `separable`
   from connected/locally-compact Polish theorems).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ## 1. Clopen dispersion tree is not a subsingleton -/

/-- The clopen dispersion tree has at least two points. -/
theorem clopenDispersionTree_not_subsingleton :
    ¬ Subsingleton ClopenDispersionTree.Space :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-! ## 2. Every rigid space is `T₀` -/

/-- Every rigid topological space is `T₀`: if two distinct points were topologically
indistinguishable, transposing them would be a non-identity autohomeomorphism. -/
theorem rigid_t0Space {X : Type*} [TopologicalSpace X] [RigidSpace X] : T0Space X := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  have hcont : Continuous (Equiv.swap x y) := by
    rw [continuous_def]
    intro U hU
    have hpre : (Equiv.swap x y) ⁻¹' U = U := by
      ext z
      simp only [mem_preimage]
      by_cases hzx : z = x
      · subst hzx
        simp only [Equiv.swap_apply_left]
        exact hxy.mem_open_iff hU |>.symm
      · by_cases hzy : z = y
        · subst hzy
          simp only [Equiv.swap_apply_right]
          exact hxy.mem_open_iff hU
        · simp [Equiv.swap_apply_of_ne_of_ne hzx hzy]
    rwa [hpre]
  let h : X ≃ₜ X :=
    { toEquiv := Equiv.swap x y
      continuous_toFun := hcont
      continuous_invFun := by simpa [Equiv.symm_swap] using hcont }
  have hEq : h = Homeomorph.refl X := RigidSpace.out h
  have hx : h x = x := congrArg (fun f : X ≃ₜ X ↦ f x) hEq
  simpa [h] using hx.symm

/-! ## 3. Every Alexandrov space is a P-space -/

/-- Every Alexandrov topological space is a P-space: arbitrary (hence countable) intersections of
open sets are open. -/
theorem alexandrov_pSpace {X : Type*} [TopologicalSpace X] [AlexandrovDiscrete X] :
    PSpace X where
  isOpen_of_isGδ _ h := by
    obtain ⟨T, hT, _, rfl⟩ := h
    exact isOpen_sInter hT

/-! ## 4. Every finite space is hereditarily paracompact -/

/-- Every finite topological space is hereditarily paracompact: every subspace is finite, hence
compact, hence paracompact. -/
theorem finite_hereditarilyParacompactSpace {X : Type*} [TopologicalSpace X] [Finite X] :
    HereditarilyParacompactSpace X where
  out S := by
    have : CompactSpace S := inferInstance
    infer_instance

/-! ## 5. Alexandroff's theorem: connected, locally compact, metrizable implies `σ`-compact -/

/-- Every connected, locally compact, metrizable space is `σ`-compact (Alexandroff 1924). -/
theorem connected_locallyCompact_metrizable_sigmaCompact {X : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [LocallyCompactSpace X] [MetrizableSpace X] : SigmaCompactSpace X := by
  classical
  rcases isEmpty_or_nonempty X with hE | hNE
  · exact ⟨⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty, by ext x; exact (hE.false x).elim⟩⟩
  obtain ⟨x₀⟩ := hNE
  have : ConnectedSpace X := { toPreconnectedSpace := inferInstance, toNonempty := ⟨x₀⟩ }
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  -- Cover `X` by open sets with compact closure.
  have hloc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsCompact (closure U) := by
    intro x
    obtain ⟨K, hKcomp, hKnhds⟩ := exists_compact_mem_nhds x
    obtain ⟨U, hUK, hUopen, hxU⟩ := mem_nhds_iff.mp hKnhds
    exact ⟨U, hUopen, hxU, hKcomp.of_isClosed_subset isClosed_closure
      (closure_minimal hUK hKcomp.isClosed)⟩
  choose s hsOpen hxs hsComp using hloc
  have hsCov : (⋃ x : X, s x) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hxs x⟩
  obtain ⟨β, t, htOpen, htCov, htLF, htSub⟩ :=
    ParacompactSpace.locallyFinite_refinement X s hsOpen hsCov
  have htComp : ∀ b : β, IsCompact (closure (t b)) := fun b ↦ by
    obtain ⟨a, hba⟩ := htSub b
    exact (hsComp a).of_isClosed_subset isClosed_closure (closure_mono hba)
  -- Build an ascending sequence of compact sets starting from a basepoint `x₀`.
  let step : Set X → Set X := fun A ↦ ⋃ b : {b : β // (t b ∩ A).Nonempty}, closure (t b.val)
  let K : ℕ → Set X := Nat.rec {x₀} (fun _ A ↦ A ∪ step A)
  have hKcomp : ∀ n : ℕ, IsCompact (K n) := by
    intro n
    induction n with
    | zero => exact isCompact_singleton
    | succ n ih =>
      refine ih.union ?_
      have hfin : {b : β | (t b ∩ K n).Nonempty}.Finite :=
        htLF.finite_nonempty_inter_compact ih
      have : Finite {b : β // (t b ∩ K n).Nonempty} := hfin.to_subtype
      exact isCompact_iUnion (fun b ↦ htComp b.val)
  let W : Set X := ⋃ n : ℕ, K n
  have hWne : W.Nonempty := ⟨x₀, mem_iUnion.mpr ⟨0, mem_singleton x₀⟩⟩
  have hWopen : IsOpen W := by
    rw [isOpen_iff_forall_mem_open]
    intro y hy
    obtain ⟨n, hyn⟩ := mem_iUnion.mp hy
    have hyCov : y ∈ ⋃ b : β, t b := by rw [htCov]; trivial
    obtain ⟨b, hyb⟩ := mem_iUnion.mp hyCov
    refine ⟨t b, ?_, htOpen b, hyb⟩
    intro z hzb
    refine mem_iUnion.mpr ⟨n + 1, Or.inr ?_⟩
    exact mem_iUnion.mpr ⟨⟨b, y, hyb, hyn⟩, subset_closure hzb⟩
  have hWclosed : IsClosed W := by
    rw [← closure_subset_iff_isClosed]
    intro y hy
    have hyCov : y ∈ ⋃ b : β, t b := by rw [htCov]; trivial
    obtain ⟨b, hyb⟩ := mem_iUnion.mp hyCov
    obtain ⟨w, hwb, hwW⟩ := mem_closure_iff.mp hy (t b) (htOpen b) hyb
    obtain ⟨n, hwn⟩ := mem_iUnion.mp hwW
    refine mem_iUnion.mpr ⟨n + 1, Or.inr ?_⟩
    exact mem_iUnion.mpr ⟨⟨b, w, hwb, hwn⟩, subset_closure hyb⟩
  have hWuniv : W = univ := IsClopen.eq_univ ⟨hWclosed, hWopen⟩ hWne
  exact ⟨⟨K, hKcomp, hWuniv⟩⟩

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.TwoPointClassification
section _Consolidated_017

/-!
# The three spaces on two points

Only the two singletons are optional open sets. Interchanging the two points
identifies the cases with just one open singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal Set Topology TopologicalSpace

namespace TopologyByExample.SmallCardinalities

variable {X : Type*} [TopologicalSpace X]

private theorem sierpinski {x y : X} (h : x ≠ y) (ht : ∀ z, z = x ∨ z = y)
    (hx : IsOpen ({x} : Set X)) (hy : ¬ IsOpen ({y} : Set X)) :
    Nonempty (X ≃ₜ Prop) := by
  classical
  let f : X → Prop := fun z ↦ z = x
  let g : Prop → X := fun p ↦ if p then x else y
  have hfg : Function.LeftInverse g f := by
    intro z
    rcases ht z with rfl | rfl <;> simp [f, g, h.symm]
  have hgf : Function.RightInverse g f := by
    intro p
    by_cases hp : p <;> simp [f, g, hp, h.symm]
  refine ⟨⟨⟨f, g, hfg, hgf⟩, continuous_Prop.mpr hx, ?_⟩⟩
  apply continuous_def.mpr
  intro U hu
  by_cases h1 : y ∈ U
  · have h2 : x ∈ U := by
      by_contra h2
      have he : U = {y} := by
        ext z
        rcases ht z with rfl | rfl <;> simp [h1, h2, h]
      exact hy (he ▸ hu)
    have he : g ⁻¹' U = Set.univ := by
      ext p
      by_cases hp : p <;> simp [hp, g, h1, h2]
    rw [he]
    exact isOpen_univ
  by_cases h2 : x ∈ U
  · have he : g ⁻¹' U = {True} := by
      ext p
      by_cases hp : p <;> simp [hp, g, h1, h2]
    rw [he]
    exact isOpen_singleton_true
  · have he : g ⁻¹' U = ∅ := by
      ext p
      by_cases hp : p <;> simp [hp, g, h1, h2]
    rw [he]
    exact isOpen_empty

/-- The two-point spaces are discrete, indiscrete or Sierpiński. -/
theorem classify_pair [Nontrivial X] (h : ¬ 3 ≤ #X) :
    Nonempty (X ≃ₜ Bool) ∨ Nonempty (X ≃ₜ SampleTrivialResolutions.TwoPointIndiscrete) ∨
      Nonempty (X ≃ₜ Prop) := by
  classical
  have he : #X = 2 := by
    refine le_antisymm (le_of_not_gt ?_)
      (two_le_iff_one_lt.mpr (one_lt_iff_nontrivial.mpr inferInstance))
    intro hlt
    apply h
    rw [← Order.succ_le_iff, (by norm_cast : Order.succ (2 : Cardinal) = 3)] at hlt
    exact hlt
  obtain ⟨x, y, hxy, hu⟩ := mk_eq_two_iff.mp he
  have ht (z : X) : z = x ∨ z = y := by
    have : z ∈ ({x, y} : Set X) := hu.symm ▸ mem_univ z
    simpa using this
  let e : Bool ≃ X := Equiv.ofBijective (fun b ↦ if b then x else y) (by
    constructor
    · intro a b
      cases a <;> cases b <;> simp [hxy, hxy.symm]
    · intro z
      rcases ht z with rfl | rfl
      · exact ⟨true, rfl⟩
      · exact ⟨false, rfl⟩)
  by_cases hx : IsOpen ({x} : Set X)
  · by_cases hy : IsOpen ({y} : Set X)
    · have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun z ↦ by
        rcases ht z with rfl | rfl <;> assumption
      exact Or.inl ⟨⟨e.symm, continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩
    · exact Or.inr (Or.inr (sierpinski hxy ht hx hy))
  by_cases hy : IsOpen ({y} : Set X)
  · exact Or.inr (Or.inr (sierpinski hxy.symm (fun z ↦ (ht z).symm) hy hx))
  let f := e.symm.trans (WithTopology.equiv Bool ⊤).symm
  refine Or.inr (Or.inl ⟨⟨f, continuous_of_indiscreteTopology, ?_⟩⟩)
  apply continuous_def.mpr
  intro U hu'
  have he' : U = ∅ ∨ U = Set.univ := by
    by_cases h1 : x ∈ U <;> by_cases h2 : y ∈ U
    · exact Or.inr (eq_univ_of_forall fun z ↦ (ht z).elim (fun h ↦ h.symm ▸ h1)
        (fun h ↦ h.symm ▸ h2))
    · have he : U = {x} := by
        ext z
        rcases ht z with rfl | rfl <;> simp [h1, h2, hxy.symm]
      exact (hx (he ▸ hu')).elim
    · have he : U = {y} := by
        ext z
        rcases ht z with rfl | rfl <;> simp [h1, h2, hxy]
      exact (hy (he ▸ hu')).elim
    · left
      ext z
      rcases ht z with rfl | rfl <;> simp [h1, h2]
  rcases he' with rfl | rfl <;> simp

end TopologyByExample.SmallCardinalities

end

end _Consolidated_017
