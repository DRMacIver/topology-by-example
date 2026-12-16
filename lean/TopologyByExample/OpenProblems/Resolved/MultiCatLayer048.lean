/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.MetricSpace.Perfect
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ContractibleOrder
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HyperconnectedSobriety
public import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.SparseTwin021
import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Theorems.SparseTwin057
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.SparseTwin061
public import TopologyByExample.Theorems.SparseTwin064
public import TopologyByExample.Theorems.SparseTwin070
public import TopologyByExample.Theorems.SparseTwin076
public import TopologyByExample.Theorems.SparseTwin077
public import TopologyByExample.Theorems.SparseTwin078
public import TopologyByExample.Theorems.SparseTwin083
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.ZeroSetCompactness

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer048`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CuratedWitnesses/UltrafilterDiscreteExtension.lean
section _Consolidated_001

/-!
# Witnesses from the ultrafilter discrete extension by `ω₁`

Fix a free ultrafilter `F` on `ℕ` and topologise `ℕ ⊔ ω₁` by declaring a nonempty set open when
its trace on `ℕ` lies in `F`. The space is $T_1$, hyperconnected, locally connected, biconnected,
separable and countable dense homogeneous, but neither Hausdorff nor Lindelöf.

Every separation property that together with $T_1$ forces the Hausdorff property therefore fails.
A separable fully $T_4$ or metacompact space is Lindelöf, and so is a separable space with a
$\sigma$-locally finite base; a first-countable locally connected biconnected $T_1$ space is
trivial, as is a hyperconnected sober $T_1$ space; and a semiregular extremally disconnected
$T_0$ space is zero-dimensional and hence Hausdorff.

These facts settle in ZFC the twenty-two problems listed below, each asking for a separable
countable dense homogeneous space without a given property.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.UltrafilterDiscreteExtension

open FrontierMined TopologyByExample.UltrafilterDiscreteExtension TopologicalSpace

/-- The ultrafilter discrete extension by `ω₁`, as a carrier for the witnesses below. -/
abbrev X : Type := TopologyByExample.UltrafilterDiscreteExtension

attribute [local instance] separableSpace locallyConnectedSpace biconnectedSpace

private theorem not_of_t2 {P : Prop} (h : P → T2Space X) : ¬P := fun hP => not_t2Space (h hP)

private theorem not_of_lindelof {P : Prop} (h : P → LindelofSpace X) : ¬P := fun hP =>
  not_lindelofSpace (h hP)

private theorem not_fullyT4Space : ¬FullyT4Space X :=
  not_of_lindelof fun _ => lindelofSpace_of_separableSpace_of_fullyT4Space

private theorem not_metacompactSpace : ¬MetacompactSpace X :=
  not_of_lindelof fun _ => lindelofSpace_of_separableSpace_of_metacompactSpace

private theorem not_paracompactSpace : ¬ParacompactSpace X :=
  fun _ => not_metacompactSpace inferInstance

/-- The common shape of the problems below: a separable countable dense homogeneous space without
the property `P`. -/
private theorem witness {P : Prop} (h : ¬P) :
    CountableDenseHomogeneousSpace X ∧ SeparableSpace X ∧ ¬P :=
  ⟨countableDenseHomogeneousSpace, separableSpace, h⟩

/-- TBE-OP-7135: a separable countable dense homogeneous space that is not completely regular. -/
theorem op7135 : Curated100Frontier7135 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7141: a separable countable dense homogeneous space that is not regular. -/
theorem op7141 : Curated100Frontier7141 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7213: a separable countable dense homogeneous space that is not metrizable. -/
theorem op7213 : Curated100Frontier7213 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7220: a separable countable dense homogeneous space that is not fully normal. -/
theorem op7220 : Curated100Frontier7220 :=
  ⟨X, inferInstance, witness fun h => not_fullyT4Space h.1⟩

/-- TBE-OP-7226: a separable countable dense homogeneous space that is not perfectly normal. -/
theorem op7226 : Curated100Frontier7226 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7393: a separable countable dense homogeneous space that is not functionally
Hausdorff. -/
theorem op7393 : Curated100Frontier7393 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7401: a separable countable dense homogeneous space that is not Urysohn. -/
theorem op7401 : Curated100Frontier7401 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7406: a separable countable dense homogeneous space that is not Hausdorff. -/
theorem op7406 : Curated100Frontier7406 :=
  ⟨X, inferInstance, witness not_t2Space⟩

/-- TBE-OP-7592: a separable countable dense homogeneous space that is not realcompact. -/
theorem op7592 : Curated100Frontier7592 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7632: a separable countable dense homogeneous space that is not submetrizable. -/
theorem op7632 : Curated100Frontier7632 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7977: a separable countable dense homogeneous space without a `σ`-locally finite
base. -/
theorem op7977 : Curated100Frontier7977 :=
  ⟨X, inferInstance, witness <| not_of_lindelof fun _ =>
    have := secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc
      (countableChainCondition_of_separableSpace (X := X))
    inferInstance⟩

/-- TBE-OP-8154: a separable countable dense homogeneous space that is not fully `T₄`. -/
theorem op8154 : Curated100Frontier8154 :=
  ⟨X, inferInstance, witness not_fullyT4Space⟩

/-- TBE-OP-8254: a separable countable dense homogeneous space that is not sober. -/
theorem op8254 : Curated100Frontier8254 :=
  ⟨X, inferInstance, witness fun _ => not_subsingleton subsingleton_of_hyperconnected_t1_sober⟩

/-- TBE-OP-8357: a separable countable dense homogeneous space that is not hereditarily
paracompact. -/
theorem op8357 : Curated100Frontier8357 :=
  ⟨X, inferInstance, witness fun _ =>
    not_paracompactSpace CompactHausdorff.hereditarilyParacompact_paracompact⟩

/-- TBE-OP-8406: a separable countable dense homogeneous space that is not paracompact. -/
theorem op8406 : Curated100Frontier8406 :=
  ⟨X, inferInstance, witness not_paracompactSpace⟩

/-- TBE-OP-8856: a separable countable dense homogeneous space that is not first-countable. -/
theorem op8856 : Curated100Frontier8856 :=
  ⟨X, inferInstance, witness fun _ =>
    not_subsingleton subsingleton_of_firstCountable_locallyConnected_t1_biconnected⟩

/-- TBE-OP-8914: a separable countable dense homogeneous space that is not metacompact. -/
theorem op8914 : Curated100Frontier8914 :=
  ⟨X, inferInstance, witness not_metacompactSpace⟩

/-- TBE-OP-9061: a separable countable dense homogeneous space that is not Lindelöf. -/
theorem op9061 : Curated100Frontier9061 :=
  ⟨X, inferInstance, witness not_lindelofSpace⟩

/-- TBE-OP-9328: a separable countable dense homogeneous space that is not semiregular. -/
theorem op9328 : Curated100Frontier9328 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ =>
    have : ExtremallyDisconnected X := extremallyDisconnected_of_preirreducibleSpace
    have := zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace (X := X)
    inferInstance⟩

/-- TBE-OP-9347: a separable countable dense homogeneous space that is not completely normal. -/
theorem op9347 : Curated100Frontier9347 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-9645: a separable countable dense homogeneous space that is not normal. -/
theorem op9645 : Curated100Frontier9645 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-9683: a separable countable dense homogeneous space that is not hereditarily
Lindelöf. -/
theorem op9683 : Curated100Frontier9683 :=
  ⟨X, inferInstance, witness <| not_of_lindelof fun _ => inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.UltrafilterDiscreteExtension

end

end _Consolidated_001

-- Source: Dijkstra.lean
section _Consolidated_002

/-!
# A metrizable dispersion point space without the fixed point property

We adapt the construction in Jan J. Dijkstra, *An explosion point space
without the fixed point property*, Topology and its Applications 153
(2006), 2948–2951, doi:10.1016/j.topol.2006.01.013.

The height space is the graph of all iterates of a triangular wave in
the reciprocal variable. Its only possible separation boundaries occur
at a countable set of heights. The oscillations preclude isolated
boundary points, so the height space is connected.

Take a family of these spaces parametrized by Baire space, with all
origins identified. The wave acts on heights, and the labels shift
towards zero near the origin. A diagonal selection meets every closed
set projecting onto continuum many labels. We allow countable label
fibers, which suffice for total disconnectedness away from the origin.

Two further constructions use this dispersion point space. Deleting sets supported
on countably many heights gives a sequentially discrete refinement. Taking
copies indexed by the rationals sharing the origin gives a meagre metric example.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.Dijkstra

open FrontierMined

noncomputable section

private def wave (x : ℝ) := |2 * Int.fract x⁻¹ - 1|

private theorem wave_zero : wave 0 = 1 := by simp [wave]
private theorem wave_one : wave 1 = 1 := by simp [wave]

private theorem wave_cont {x : ℝ} (hx : x ≠ 0) : ContinuousAt wave x := by
  have hc : Continuous (fun t : ℝ ↦ |2 * Int.fract t - 1|) :=
    ContinuousOn.comp_fract'' (f := fun t : ℝ ↦ |2 * t - 1|) (by fun_prop) (by norm_num)
  exact hc.continuousAt.comp (continuousAt_inv₀ hx)

private theorem countable_preimage {S : Set ℝ} (hs : S.Countable) :
    (wave ⁻¹' S).Countable := by
  let key (x : ℝ) := (wave x, ⌊x⁻¹⌋, decide (2 * Int.fract x⁻¹ - 1 < 0))
  have hi : Injective key := by
    intro x y he
    simp only [key, Prod.mk.injEq, decide_eq_decide] at he
    obtain ⟨ha, hb, hc⟩ := he
    unfold wave at ha
    have hw : Int.fract x⁻¹ = Int.fract y⁻¹ := by
      by_cases h : 2 * Int.fract x⁻¹ - 1 < 0
      · rw [abs_of_neg h, abs_of_neg (hc.mp h)] at ha
        linarith
      · rw [abs_of_nonneg (not_lt.mp h), abs_of_nonneg (not_lt.mp (mt hc.mpr h))] at ha
        linarith
    apply inv_injective
    rw [← Int.floor_add_fract x⁻¹, ← Int.floor_add_fract y⁻¹, hb, hw]
  refine ((hs.prod (countable_univ (α := ℤ × Bool))).preimage hi).mono ?_
  exact fun _ hx ↦ ⟨hx, trivial⟩

private def orbit (x : ℝ) (n : ℕ) := wave^[n] x

private theorem orbit_succ (x : ℝ) (n : ℕ) : orbit x (n + 1) = wave (orbit x n) :=
  iterate_succ_apply' _ _ _

private theorem orbit_tail {x : ℝ} {n : ℕ} (hn : orbit x n = 1) :
    ∀ m ≥ n, orbit x m = 1 := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => exact hn
  | succ m _ ih => rw [orbit_succ, ih, wave_one]

private theorem countable_bad : {x | ∃ n, orbit x n = 0}.Countable := by
  have hc (n : ℕ) : {x | orbit x n = 0}.Countable := by
    induction n with
    | zero => exact countable_singleton 0
    | succ n ih => exact countable_preimage ih
  simp_rw [ofPred_exists]
  exact countable_iUnion hc

private def good (n : ℕ) := {x | ∀ i < n, orbit x i ≠ 0}

private theorem orbit_cont (n : ℕ) : IsOpen (good n) ∧
    ∀ x ∈ good n, ContinuousAt (fun t ↦ orbit t n) x := by
  induction n with
  | zero => exact ⟨by simp [good], fun _ _ ↦ continuousAt_id⟩
  | succ n ih =>
    have hg {x : ℝ} (h : x ∈ good (n + 1)) : x ∈ good n :=
      fun i hi ↦ h _ (Nat.lt_succ_of_lt hi)
    constructor
    · refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      filter_upwards [ih.1.mem_nhds (hg hx),
        (ih.2 _ (hg hx)).eventually_ne (hx n (Nat.lt_succ_self _))] with y hy hn i hi
      rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl | h
      · exact hn
      · exact hy _ h
    · intro x hx
      simp_rw [orbit_succ]
      exact (wave_cont (hx _ (Nat.lt_succ_self _))).comp (f := fun t ↦ orbit t n) (ih.2 x (hg hx))

private theorem crest (x : ℝ) (hx : x ≠ 0) : ∃ u ∈ uIcc 0 x, u ≠ 0 ∧ wave u = 1 := by
  obtain ⟨n, hn⟩ := exists_nat_gt |x|⁻¹
  have hn' : (0 : ℝ) < n := lt_trans (by positivity) hn
  have hu : (n : ℝ)⁻¹ < |x| := (inv_lt_comm₀ hn' (abs_pos.mpr hx)).mpr hn
  rcases hx.lt_or_gt with h | h
  · rw [abs_of_neg h] at hu
    refine ⟨-(n : ℝ)⁻¹, ?_, neg_ne_zero.mpr (by positivity), ?_⟩
    · rw [uIcc_of_ge h.le]
      constructor <;> linarith [inv_pos.mpr hn']
    · simp [wave, Int.fract_neg_eq_zero.mpr (Int.fract_natCast n : Int.fract (n : ℝ) = 0)]
  · rw [abs_of_pos h] at hu
    refine ⟨(n : ℝ)⁻¹, ?_, by positivity, ?_⟩
    · rw [uIcc_of_le h.le]
      exact ⟨(inv_pos.mpr hn').le, hu.le⟩
    · simp [wave]

private theorem recover {t : ℝ} {U : Set (ℕ → ℝ)} (ho : IsOpen U) (ht : orbit t ∈ U) :
    ∃ N ∈ 𝓝 t, ∀ b ∈ N, ∃ z ∈ uIcc t b, orbit z ∈ U ∧ (b ≠ t → z ≠ t) := by
  by_cases hbad : ∃ n, orbit t n = 0
  · obtain ⟨m, hm⟩ := hbad
    have htD : t ∈ good m := by
      intro i hi he
      have h := orbit_tail (x := t) (n := i + 1) (by rw [orbit_succ, he, wave_zero]) m hi
      exact zero_ne_one (hm.symm.trans h)
    let cut (z : ℝ) (n : ℕ) := if n ≤ m then orbit z n else 1
    have hcut : ContinuousAt cut t := by
      rw [continuousAt_pi]
      intro n
      by_cases h : n ≤ m
      · simp only [cut, ite_eq_left h]
        exact (orbit_cont n).2 _ fun i hi ↦ htD i (hi.trans_le h)
      · simp only [cut, ite_eq_right h]
        exact continuousAt_const
    have heq (z : ℝ) (hz : wave (orbit z m) = 1) : cut z = orbit z := by
      funext n
      unfold cut
      split
      · rfl
      · exact (orbit_tail (x := z) (n := m + 1) (by rw [orbit_succ, hz]) n (by omega)).symm
    have hu : cut ⁻¹' U ∈ 𝓝 t :=
      hcut (ho.mem_nhds (by rw [heq t (by rw [hm, wave_zero])]; exact ht))
    obtain ⟨a, c, hac, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      (inter_mem hu ((orbit_cont m).1.mem_nhds htD))
    refine ⟨Ioo a c, Ioo_mem_nhds hac.1 hac.2, ?_⟩
    intro b hb
    have hs := (ordConnected_Ioo (a := a) (b := c)).uIcc_subset hac hb
    have hz (z : ℝ) (h : z ∈ uIcc t b) (hw : wave (orbit z m) = 1) : orbit z ∈ U :=
      heq z hw ▸ (show cut z ∈ U from (hsub (hs h)).1)
    by_cases h : orbit b m = 0
    · exact ⟨b, right_mem_uIcc, hz b right_mem_uIcc (by rw [h, wave_zero]), id⟩
    have hc : ContinuousOn (fun z ↦ orbit z m) (uIcc t b) :=
      fun z h ↦ ((orbit_cont m).2 _ (hsub (hs h)).2).continuousWithinAt
    have him := isPreconnected_iff_ordConnected.mp (isPreconnected_uIcc.image _ hc)
    have h₀ : 0 ∈ (fun z ↦ orbit z m) '' uIcc t b := ⟨t, left_mem_uIcc, hm⟩
    obtain ⟨u, hu, hne, hw⟩ := crest _ h
    obtain ⟨z, hzt, he⟩ := him.uIcc_subset h₀ (mem_image_of_mem _ right_mem_uIcc) hu
    change orbit z m = u at he
    rw [← he] at hw
    exact ⟨z, hzt, hz z hzt hw, fun _ e ↦ hne (he.symm.trans (e ▸ hm))⟩
  · have hc : ContinuousAt orbit t := continuousAt_pi.mpr fun n ↦
      (orbit_cont n).2 _ fun i _ h ↦ hbad ⟨i, h⟩
    exact ⟨_, hc (ho.mem_nhds ht), fun b hb ↦ ⟨b, right_mem_uIcc, hb, id⟩⟩

private theorem boundary_acc {U V : Set (ℕ → ℝ)} (hu : IsOpen U)
    (hcov : range orbit ⊆ U ∪ V) (hd : ¬(range orbit ∩ (U ∩ V)).Nonempty)
    {t : ℝ} (ht : orbit t ∈ U) (htv : t ∈ closure (orbit ⁻¹' V)) :
    AccPt t (𝓟 (closure (orbit ⁻¹' U) ∩ closure (orbit ⁻¹' V))) := by
  obtain ⟨N, hn, hr⟩ := recover hu ht
  refine accPt_iff_nhds.mpr fun W hw ↦ ?_
  obtain ⟨a, c, hac, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (inter_mem hn hw)
  obtain ⟨b, hb, hbv⟩ := mem_closure_iff.mp htv _ isOpen_Ioo hac
  have hbt : b ≠ t := by
    rintro rfl
    exact hd ⟨_, mem_range_self _, ht, hbv⟩
  obtain ⟨z, hz, hzu, hzt⟩ := hr b (hs hb).1
  have hsub : uIcc z b ⊆ uIcc t b := uIcc_subset_uIcc hz right_mem_uIcc
  have hcov' : uIcc z b ⊆ closure (orbit ⁻¹' U) ∪ closure (orbit ⁻¹' V) :=
    fun x _ ↦ (hcov (mem_range_self x)).imp (fun h ↦ subset_closure h) (fun h ↦ subset_closure h)
  obtain ⟨y, hy, hf⟩ := isPreconnected_closed_iff.mp isPreconnected_uIcc _ _
    isClosed_closure isClosed_closure hcov'
    ⟨z, left_mem_uIcc, subset_closure hzu⟩ ⟨b, right_mem_uIcc, subset_closure hbv⟩
  refine ⟨y, ⟨(hs (ordConnected_Ioo.uIcc_subset hac hb (hsub hy))).2, hf⟩, ?_⟩
  have hne := hzt hbt
  rw [mem_uIcc] at hz hy
  grind only

private theorem height_connected : IsPreconnected (range orbit) := by
  rintro U V hu hv hcov ⟨_, ⟨x, rfl⟩, hx⟩ ⟨_, ⟨y, rfl⟩, hy⟩
  by_contra hd
  let F := closure (orbit ⁻¹' U) ∩ closure (orbit ⁻¹' V)
  have hF : F.Nonempty := by
    obtain ⟨z, _, hz⟩ := isPreconnected_closed_iff.mp (isPreconnected_univ (α := ℝ))
      (closure (orbit ⁻¹' U)) (closure (orbit ⁻¹' V)) isClosed_closure isClosed_closure
      (fun t _ ↦ (hcov (mem_range_self t)).imp (fun h ↦ subset_closure h)
        (fun h ↦ subset_closure h))
      ⟨x, trivial, subset_closure hx⟩ ⟨y, trivial, subset_closure hy⟩
    exact ⟨z, hz⟩
  have hc : F.Countable := by
    refine countable_bad.mono ?_
    intro t ht
    by_contra h
    have hcont : ContinuousAt orbit t := continuousAt_pi.mpr fun n ↦
      (orbit_cont n).2 _ fun i _ he ↦ h ⟨i, he⟩
    rcases hcov (mem_range_self t) with htu | htv
    · obtain ⟨W, hs, ho, hw⟩ := mem_nhds_iff.mp (hcont (hu.mem_nhds htu))
      obtain ⟨b, hb, hbv⟩ := mem_closure_iff.mp ht.2 W ho hw
      exact hd ⟨_, mem_range_self b, hs hb, hbv⟩
    · obtain ⟨W, hs, ho, hw⟩ := mem_nhds_iff.mp (hcont (hv.mem_nhds htv))
      obtain ⟨b, hb, hbu⟩ := mem_closure_iff.mp ht.1 W ho hw
      exact hd ⟨_, mem_range_self b, hbu, hs hb⟩
  have hp : Perfect F := by
    refine ⟨isClosed_closure.inter isClosed_closure, fun t ht ↦ ?_⟩
    rcases hcov (mem_range_self t) with htu | htv
    · exact boundary_acc hu hcov hd htu ht.2
    · rw [show F = _ from inter_comm (closure (orbit ⁻¹' U)) (closure (orbit ⁻¹' V))]
      exact boundary_acc hv (by rwa [union_comm]) (by rwa [inter_comm V U]) htv ht.1
  obtain ⟨f, hf, _, hi⟩ := hp.exists_nat_bool_injection hF
  have hh := (hc.mono hf).preimage hi
  rw [preimage_range] at hh
  have : Countable (ℕ → Bool) := countable_univ_iff.mp hh
  have hm : #(ℕ → Bool) ≤ ℵ₀ := mk_le_aleph0
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0] at hm
  exact aleph0_lt_continuum.not_ge hm


private abbrev P := ℕ → ℕ

private structure Cone where
  p : P
  t : ℝ
  zero : t = 0 → p = 0

private def point (p : P) (t : ℝ) : Cone :=
  ⟨if t = 0 then 0 else p, t, fun e ↦ by simp [e]⟩

private def tip := point 0 0

private theorem at_zero (p : P) : point p 0 = tip := by simp [point, tip]

private theorem point_eq (x : Cone) : point x.p x.t = x := by
  cases x with
  | mk p t h =>
    by_cases he : t = 0
    · simp [point, he, h he]
    · simp [point, he]

private def bit (x : Cone) (i n : ℕ) : ℝ := if x.p i = n then x.t else 0

private theorem bit_point (p : P) (t : ℝ) (i n : ℕ) :
    bit (point p t) i n = if p i = n then t else 0 := by
  by_cases ht : t = 0 <;> simp [point, bit, ht]

private def code (x : Cone) : (ℕ → ℝ) × (ℕ → ℕ → ℝ) := (orbit x.t, bit x)

private instance : TopologicalSpace Cone := induced code inferInstance

private theorem emb : IsEmbedding code := by
  refine ⟨⟨rfl⟩, ?_⟩
  intro x y he
  have ht : x.t = y.t := congrFun (congrArg Prod.fst he) 0
  have hp : x.p = y.p := by
    by_cases hz : y.t = 0
    · exact (x.zero (ht.trans hz)).trans (y.zero hz).symm
    funext i
    by_contra hn
    have h : bit x i (y.p i) = bit y i (y.p i) :=
      congrFun (congrFun (congrArg Prod.snd he) i) _
    simp [bit, hn] at h
    exact hz h.symm
  exact (point_eq x).symm.trans (by rw [hp, ht, point_eq])

private instance : SecondCountableTopology Cone := emb.secondCountableTopology
private instance : MetrizableSpace Cone := emb.metrizableSpace

private theorem cont_orbit (k : ℕ) : Continuous (fun x : Cone ↦ orbit x.t k) :=
  (continuous_apply _).comp emb.continuous.fst

private theorem cont_t : Continuous Cone.t := cont_orbit 0

private theorem cont_bit (i n : ℕ) : Continuous (fun x ↦ bit x i n) :=
  (continuous_apply n).comp ((continuous_apply i).comp emb.continuous.snd)

private theorem label_stable {x : Cone} (h : x.t ≠ 0) (i : ℕ) :
    ∀ᶠ y in 𝓝 x, y.p i = x.p i := by
  filter_upwards [(cont_bit i (x.p i)).continuousAt.eventually_ne
    (show bit x i (x.p i) ≠ 0 by simpa [bit])] with y hy
  by_contra hn
  exact hy (by simp [bit, hn])

private theorem point_cont (t : ℝ) : Continuous (fun p ↦ point p t) := by
  apply emb.isInducing.continuous_iff.mpr
  apply Continuous.prodMk (continuous_const (y := orbit t))
  rw [continuous_pi_iff]
  intro i
  rw [continuous_pi_iff]
  intro n
  change Continuous (fun p ↦ bit (point p t) i n)
  simp_rw [bit_point]
  exact (continuous_of_discreteTopology (f := fun k : ℕ ↦ if k = n then t else 0)).comp
    (continuous_apply i)

private theorem ray (p : P) : IsPreconnected (range (point p)) := by
  let f (s : ℕ → ℝ) := (s, fun i n ↦ if p i = n then s 0 else 0)
  have hc : Continuous f := by
    refine continuous_id.prodMk (continuous_pi fun i ↦ continuous_pi fun n ↦ ?_)
    by_cases he : p i = n <;> simp [he, continuous_apply, continuous_const]
  have he : code '' range (point p) = f '' range orbit := by
    rw [← range_comp, ← range_comp]
    congr 1
    funext x
    apply Prod.ext
    · rfl
    · funext i n
      exact bit_point p x i n
  apply emb.isInducing.isPreconnected_image.mp
  rw [he]
  exact height_connected.image _ hc.continuousOn

private def band (t : ℝ) : ℕ := ⌊t⁻¹ + 1 / 2⌋.natAbs

private theorem band_stable {t : ℝ} (h : t ≠ 0) (hw : wave t ≠ 0) :
    ∀ᶠ s in 𝓝 t, band s = band t := by
  let a := t⁻¹ + 1 / 2
  have ha : (⌊a⌋ : ℝ) < a := by
    apply lt_of_le_of_ne (Int.floor_le _)
    intro e
    have he : t⁻¹ = (⌊a⌋ : ℝ) + (-1 / 2 : ℝ) := by dsimp [a] at e ⊢; linarith
    apply hw
    unfold wave
    rw [he, Int.fract_intCast_add, Int.fract]
    norm_num
  have hc : ContinuousAt (fun s : ℝ ↦ s⁻¹ + 1 / 2) t := (continuousAt_inv₀ h).add continuousAt_const
  filter_upwards [hc (Ioo_mem_nhds ha (Int.lt_floor_add_one a))] with s hs
  exact congrArg Int.natAbs (Int.floor_eq_iff.mpr ⟨hs.1.le, hs.2⟩)

private theorem band_large (i : ℕ) :
    ∀ᶠ t in 𝓝 (0 : ℝ), t ≠ 0 → i < band t := by
  filter_upwards [Metric.ball_mem_nhds (0 : ℝ) (show 0 < ((i : ℝ) + 2)⁻¹ by positivity)]
    with t ht h
  rw [Metric.mem_ball, Real.dist_eq, sub_zero] at ht
  have hu := (lt_inv_comm₀ (abs_pos.mpr h) (show 0 < (i : ℝ) + 2 by positivity)).mp ht
  rw [← abs_inv] at hu
  by_contra! hn
  let k := ⌊t⁻¹ + 1 / 2⌋
  have hki : |(k : ℝ)| ≤ (i : ℝ) := by
    have hk : |k| ≤ (i : ℤ) := by
      rw [← Int.natCast_natAbs]
      exact_mod_cast hn
    exact_mod_cast hk
  have hl : (k : ℝ) ≤ t⁻¹ + 1 / 2 := Int.floor_le _
  have hg : t⁻¹ + 1 / 2 < (k : ℝ) + 1 := Int.lt_floor_add_one _
  rw [abs_le] at hki
  rcases lt_abs.mp hu with h' | h' <;> linarith

private def shift (k : ℕ) (p : P) (i : ℕ) := if i < k then 0 else p i + 1

private def move (x : Cone) : Cone :=
  point (if x.t = 0 then 0 else shift (band x.t) x.p) (wave x.t)

private theorem move_ne (x : Cone) : move x ≠ x := by
  intro h
  have he : wave x.t = x.t := congrArg Cone.t h
  by_cases ht : x.t = 0
  · rw [ht, wave_zero] at he
    exact one_ne_zero he
  have hp := congrFun (congrArg Cone.p h) (band x.t)
  simp [move, point, shift, he, ht] at hp


private theorem cont_wave : Continuous (fun x : Cone ↦ wave x.t) := cont_orbit 1

private theorem move_bit (i n : ℕ) : Continuous (fun x ↦ bit (move x) i n) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases hw : wave x.t = 0
  · have hu : Tendsto (fun y : Cone ↦ wave y.t) (𝓝 x) (𝓝 0) := hw ▸ cont_wave.continuousAt
    have hx : bit (move x) i n = 0 := by simp [move, bit_point, hw]
    rw [ContinuousAt, hx]
    refine squeeze_zero' (Eventually.of_forall fun y ↦ ?_)
      (Eventually.of_forall fun y ↦ ?_) hu
    · rw [move, bit_point]
      split_ifs <;> first | exact abs_nonneg _ | exact le_rfl
    · rw [move, bit_point]
      split_ifs <;> first | exact abs_nonneg _ | exact le_rfl
  let target (z : Cone) := if z.t = 0 then (0 : P) else shift (band z.t) z.p
  have hs : ∀ᶠ y in 𝓝 x, target y i = target x i := by
    by_cases ht : x.t = 0
    · have hh : ∀ᶠ t in 𝓝 x.t, t ≠ 0 → i < band t := ht.symm ▸ band_large i
      filter_upwards [cont_t.continuousAt.eventually hh] with y hy
      by_cases h : y.t = 0
      · simp [target, ht, h]
      · simp [target, ht, h, shift, hy h]
    · filter_upwards [label_stable ht i, cont_t.continuousAt.eventually_ne ht,
        cont_t.continuousAt.eventually (band_stable ht hw)] with y hy hn hb
      simp [target, hn, ht, shift, hb, hy]
  have hc : Continuous (fun y : Cone ↦ if target x i = n then wave y.t else 0) := by
    split <;> first | exact cont_wave | exact continuous_const
  refine hc.continuousAt.congr_of_eventuallyEq ?_
  filter_upwards [hs] with y hy
  change bit (point (target y) (wave y.t)) _ _ = _
  rw [bit_point, hy]

private theorem move_cont : Continuous move := by
  apply emb.isInducing.continuous_iff.mpr
  change Continuous (fun x ↦ (orbit (wave x.t), bit (move x)))
  exact (continuous_pi fun n ↦ (cont_orbit (n + 1))).prodMk
    (continuous_pi fun i ↦ continuous_pi (move_bit i))


private theorem labels_size : #P = 𝔠 := by
  rw [show #P = #(ℕ → ℕ) from rfl, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]

private theorem open_labels {U : Set P} (ho : IsOpen U) {p : P} (hp : p ∈ U) :
    𝔠 ≤ #U := by
  classical
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp ho p hp
  obtain ⟨m, hm⟩ := s.finite_toSet.bddAbove
  let f (q : P) (i : ℕ) := if i ≤ m then p i else q (i - (m+1))
  have hf (q : P) : f q ∈ U := by
    apply hs
    intro i hi
    simpa [f, hm hi] using (hu i hi).2
  have hi : Injective (fun q ↦ (⟨f q, hf q⟩ : U)) := by
    intro q r h
    funext i
    have he : f q (i + (m+1)) = f r (i + (m+1)) := congrFun (congrArg Subtype.val h) _
    simpa [f, show ¬i + (m+1) ≤ m by omega] using he
  exact labels_size ▸ mk_le_of_injective hi

private abbrev Test := {F : Set Cone // IsClosed F ∧ #(Cone.p '' F) = 𝔠}

private theorem tests_size : #Test ≤ 𝔠 := by
  let f (F : Test) := {U : countableBasis Cone | U.val ⊆ F.valᶜ}
  have hsub (F G : Test) (h : f F = f G) : F.valᶜ ⊆ G.valᶜ := by
    intro x hx
    obtain ⟨U, hu, hxU, hU⟩ := (isBasis_countableBasis Cone).exists_subset_of_mem_open
      hx F.property.1.isOpen_compl
    have hg : (⟨U, hu⟩ : countableBasis Cone) ∈ f G := h ▸
      (show (⟨U, hu⟩ : countableBasis Cone) ∈ f F from hU)
    exact hg hxU
  have hi : Injective f := fun F G h ↦ Subtype.ext
    (compl_injective (Subset.antisymm (hsub F G h) (hsub G F h.symm)))
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

private def Thin (S : Set Cone) := ∀ p, {x | x ∈ S ∧ x.p = p}.Countable

private def Hits (S : Set Cone) := ∀ F : Test, (F.val ∩ S).Nonempty

open BernsteinRecursion

private theorem seed : ∃ S, Thin S ∧ Hits S := by
  classical
  have : Nonempty Test := by
    have he : Cone.p '' Set.univ = Set.univ := eq_univ_of_forall fun p ↦
      ⟨point p 1, trivial, by simp [point]⟩
    exact ⟨⟨univ, isClosed_univ, by rw [he, mk_univ, labels_size]⟩⟩
  obtain ⟨j⟩ := (show Nonempty (Test ↪ Index) from tests_size.trans_eq cardinal_index.symm)
  let e := invFun j
  have he : Surjective e := (leftInverse_invFun j.injective).surjective
  let C (a : Index) := Cone.p '' (e a).val
  have hC (a) : #(C a) = 𝔠 := (e a).property.2
  have hw (a) : ∃ x ∈ (e a).val, x.p = (pairs C hC a).1 := (pairs_spec C hC a).1
  choose w hw₁ hw₂ using hw
  refine ⟨range w, fun p ↦ ?_, ?_⟩
  · suffices hs : {x | x ∈ range w ∧ x.p = p}.Subsingleton from hs.countable
    rintro _ ⟨⟨a, rfl⟩, ha⟩ _ ⟨⟨b, rfl⟩, hb⟩
    exact congrArg w (first_injective C hC
      ((hw₂ a).symm.trans ((ha.trans hb.symm).trans (hw₂ b))))
  · intro F
    obtain ⟨a, rfl⟩ := he F
    exact ⟨w a, hw₁ a, mem_range_self a⟩

private theorem shift_fiber (k : ℕ) (p : P) : {q | shift k q = p}.Countable := by
  let f (q : P) (i : Fin k) := q i
  have hi : InjOn f {q | shift k q = p} := by
    intro a ha b hb he
    funext n
    by_cases hn : n < k
    · exact congrFun he ⟨n, hn⟩
    · have hm := congrFun ((show shift k a = p from ha).trans (Eq.symm hb)) n
      simpa [shift, hn] using hm
  exact countable_of_injective_of_countable_image hi (to_countable _)

private theorem thin_image {S : Set Cone} (hs : Thin S) : Thin (move '' S) := by
  intro p
  let Z := ⋃ k : ℕ, ⋃ q ∈ {q | shift k q = p}, {x : Cone | x ∈ S ∧ x.p = q}
  have hz : Z.Countable := countable_iUnion fun k ↦
    (shift_fiber k p).biUnion fun q _ ↦ hs q
  refine (((hz.image move).insert tip).insert (move tip)).mono ?_
  rintro _ ⟨⟨x, hx, rfl⟩, he⟩
  by_cases h : x.t = 0
  · have htip : x = tip := (point_eq x).symm.trans (by rw [h, at_zero])
    exact Or.inl (congrArg move htip)
  by_cases hw : wave x.t = 0
  · exact Or.inr (.inl (by rw [move, hw, at_zero]))
  have hp : shift (band x.t) x.p = p := by simpa [move, point, hw, h] using he
  exact Or.inr (.inr ⟨x, mem_iUnion.mpr ⟨band x.t, mem_iUnion₂.mpr
    ⟨x.p, hp, hx, rfl⟩⟩, rfl⟩)


private theorem selection : ∃ S, Thin S ∧ Hits S ∧ Dense S ∧ tip ∈ S ∧ MapsTo move S S := by
  obtain ⟨C, hc, hh⟩ := seed
  obtain ⟨D, hd, hden⟩ := exists_countable_dense Cone
  let T := C ∪ insert tip D
  have ht : Thin T := by
    intro p
    refine ((hc p).union (hd.insert tip)).mono ?_
    rintro x ⟨h | h, he⟩
    · exact Or.inl ⟨h, he⟩
    · exact Or.inr h
  let E (n : ℕ) := move^[n] '' T
  let S := ⋃ n, E n
  have hsub : T ⊆ S := fun x hx ↦ mem_iUnion.mpr ⟨0, x, hx, rfl⟩
  have he (n : ℕ) : Thin (E n) := by
    induction n with
    | zero => simpa [E] using ht
    | succ n ih =>
      have he' : E (n + 1) = move '' E n := by
        simp only [E, image_image, iterate_succ_apply']
      exact he'.symm ▸ thin_image ih
  refine ⟨S, ?_, ?_, hden.mono (fun _ hx ↦ hsub (.inr (.inr hx))),
    hsub (.inr (.inl rfl)), ?_⟩
  · intro p
    refine (countable_iUnion fun n ↦ he n p).mono ?_
    rintro x ⟨hx, hp⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n, hn, hp⟩
  · intro F
    obtain ⟨x, hx, hxC⟩ := hh F
    exact ⟨x, hx, hsub (.inl hxC)⟩
  · intro x hx
    obtain ⟨n, y, hy, rfl⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n + 1, y, hy, iterate_succ_apply' _ _ _⟩

private theorem meet {S : Set Cone} (hh : Hits S) (ht : tip ∈ S)
    {U V : Set Cone} (hu : IsClosed U) (hv : IsClosed V) (hc : ∀ x, x ∈ U ∪ V)
    (htu : tip ∈ U) (hn : (S ∩ V).Nonempty) : (S ∩ (U ∩ V)).Nonempty := by
  by_contra hd
  have htip : tip ∉ V := fun h ↦ hd ⟨tip, ht, htu, h⟩
  obtain ⟨x, hx, hxv⟩ := hn
  let W := (fun p ↦ point p x.t) ⁻¹' Uᶜ
  have hw : 𝔠 ≤ #W := by
    apply open_labels (hu.isOpen_compl.preimage (point_cont x.t)) (p := x.p)
    change point x.p x.t ∉ U
    rw [point_eq]
    exact fun h ↦ hd ⟨x, hx, h, hxv⟩
  have hsub : W ⊆ Cone.p '' (U ∩ V) := by
    intro p hp
    have hv' : point p x.t ∈ V := (hc _).resolve_left hp
    obtain ⟨_, ⟨r, rfl⟩, h⟩ := isPreconnected_closed_iff.mp (ray p) U V hu hv
      (fun y _ ↦ hc y) ⟨tip, ⟨0, at_zero p⟩, htu⟩ ⟨_, mem_range_self x.t, hv'⟩
    have hr : r ≠ 0 := by
      rintro rfl
      rw [at_zero] at h
      exact htip h.2
    exact ⟨_, h, by simp [point, hr]⟩
  have hcard : #(Cone.p '' (U ∩ V)) = 𝔠 := by
    refine le_antisymm ?_ (hw.trans (mk_le_mk_of_subset hsub))
    exact (mk_subtype_le _).trans_eq labels_size
  exact hd (inter_comm S (U ∩ V) ▸ hh ⟨_, hu.inter hv, hcard⟩)

private theorem connected {S : Set Cone} (hh : Hits S) (hd : Dense S) (ht : tip ∈ S) :
    PreconnectedSpace S := by
  apply isPreconnected_iff_preconnectedSpace.mp
  apply isPreconnected_closed_iff.mpr
  intro U V hu hv hcov hsU hsV
  have hc (x) : x ∈ U ∪ V := closure_minimal hcov (hu.union hv) (hd x)
  rcases hc tip with h | h
  · exact meet hh ht hu hv hc h hsV
  · rw [inter_comm U V]
    exact meet hh ht hv hu (fun x ↦ Or.symm (hc x)) h hsU

private theorem dispersion_at {S : Set Cone} (hs : Thin S) (ht : tip ∈ S) :
    IsTotallyDisconnected ({⟨tip, ht⟩}ᶜ : Set S) := by
    intro C hC hc
    have hp : ContinuousOn Cone.p (Subtype.val '' C) := by
      rintro _ ⟨x, hx, rfl⟩
      have hne : x.val.t ≠ 0 := by
        intro h
        exact hC hx (Subtype.ext ((point_eq x.val).symm.trans (by rw [h, at_zero])))
      apply ContinuousAt.continuousWithinAt
      apply continuousAt_pi.mpr
      intro i
      exact continuousAt_const.congr_of_eventuallyEq (label_stable hne i)
    have hC' := hc.image Subtype.val continuous_subtypeVal.continuousOn
    have him := (hC'.image _ hp).subsingleton
    intro x hx y hy
    have hsub : Subtype.val '' C ⊆ {z : Cone | z ∈ S ∧ z.p = x.val.p} := by
      rintro _ ⟨z, hz, rfl⟩
      exact ⟨z.property, him (mem_image_of_mem _ (mem_image_of_mem _ hz))
        (mem_image_of_mem _ (mem_image_of_mem _ hx))⟩
    exact Subtype.ext ((hs _).isTotallyDisconnected _ hsub hC'
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

private theorem dispersion {S : Set Cone} (hs : Thin S) (ht : tip ∈ S)
    [PreconnectedSpace S] : HasDispersionPoint S where
  exists_point := ⟨⟨tip, ht⟩, dispersion_at hs ht⟩

private theorem witness : ∃ (Y : Type) (_ : TopologicalSpace Y),
    MetrizableSpace Y ∧ SecondCountableTopology Y ∧ Nonempty Y ∧ HasDispersionPoint Y ∧
      ¬FixedPointProperty Y := by
  obtain ⟨S, hs, hh, hd, ht, hm⟩ := selection
  have : PreconnectedSpace S := connected hh hd ht
  refine ⟨S, inferInstance, inferInstance, inferInstance, ⟨⟨tip, ht⟩⟩, dispersion hs ht, ?_⟩
  intro h
  obtain ⟨x, hx⟩ := h.out (fun x ↦ ⟨move x, hm x.property⟩)
    ((move_cont.comp continuous_subtypeVal).subtype_mk _)
  exact move_ne x (congrArg Subtype.val hx)

/-! ## A sequentially discrete refinement -/

private theorem rich {S : Set Cone} (hh : Hits S) (U : Set Cone) (hu : IsOpen U)
    (x : Cone) (hx : x ∈ U) (ht : x.t ≠ 0) : ∃ y ∈ S ∩ U, y.t = x.t := by
  obtain ⟨V, hv, hvx, hsub⟩ := isCompact_singleton.exists_isOpen_closure_subset
    (hu.mem_nhdsSet.mpr (singleton_subset_iff.mpr hx))
  let F := closure V ∩ {z : Cone | z.t = x.t}
  have hc : IsClosed F := isClosed_closure.inter (isClosed_eq cont_t continuous_const)
  have hcard : #(Cone.p '' F) = 𝔠 := by
    have hmem : point x.p x.t ∈ V := by rw [point_eq]; exact hvx rfl
    have hm := open_labels (hv.preimage (point_cont x.t)) (p := x.p) hmem
    refine le_antisymm ((mk_subtype_le _).trans_eq labels_size)
      (hm.trans (mk_le_mk_of_subset ?_))
    intro p hp
    exact ⟨point p x.t, ⟨subset_closure hp, rfl⟩, by simp [point, ht]⟩
  obtain ⟨y, ⟨h₁, h₂⟩, hy⟩ := hh ⟨F, hc, hcard⟩
  exact ⟨y, ⟨hy, hsub h₁⟩, h₂⟩

private theorem plentiful {S : Set Cone} (hh : Hits S) {V : Set S} (hv : IsOpen V)
    (hn : V.Nonempty) (E : Set ℝ) (he : E.Countable) :
    ∃ y ∈ V, y.val.t ∉ E := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
  by_contra h
  let z := point x.val.p (x.val.t + 1)
  have hz : x.val ≠ z := fun e ↦ (lt_add_one x.val.t).ne (congrArg Cone.t e)
  let W := U ∩ {z}ᶜ
  have hw : IsOpen W := hu.inter isClosed_singleton.isOpen_compl
  obtain ⟨f, hf, hfx, hfz⟩ := CompletelyRegularSpace.completely_regular x.val Wᶜ
    hw.isClosed_compl (not_not.mpr (show x.val ∈ W from ⟨hx, hz⟩))
  let g (r : ℝ) := f (point x.val.p r)
  have hsub : f '' range (point x.val.p) ⊆ insert 1 (g '' insert 0 E) := by
    rintro _ ⟨_, ⟨r, rfl⟩, rfl⟩
    by_cases hr : point x.val.p r ∈ W
    · refine Or.inr ⟨r, ?_, rfl⟩
      by_cases hr' : r = 0
      · exact Or.inl hr'
      obtain ⟨y, ⟨hy, hyu⟩, heq⟩ := rich hh U hu _ hr.1 hr'
      exact Or.inr (by
        by_contra hne
        exact h ⟨⟨y, hy⟩, hyu, fun hy' ↦ hne ((show y.t = r from heq) ▸ hy')⟩)
    · exact Or.inl (hfz hr)
  have hs := ((((he.insert 0).image g).insert 1).mono hsub).isTotallyDisconnected
    _ Subset.rfl ((ray _).image f hf.continuousOn)
  have h1 : x.val ∈ range (point x.val.p) := ⟨_, point_eq _⟩
  have h2 : z ∈ range (point x.val.p) := mem_range_self _
  exact zero_ne_one (hfx.symm.trans ((hs (mem_image_of_mem f h1) (mem_image_of_mem f h2)).trans
    (hfz (fun he ↦ he.2 rfl))))

private structure Fine (S : Set Cone) where
  val : S

variable {S : Set Cone}

private instance : TopologicalSpace (Fine S) where
  IsOpen A := ∀ x ∈ A, ∃ V : Set S, IsOpen V ∧ x.val ∈ V ∧ ∃ E : Set ℝ, E.Countable ∧
    ∀ y : Fine S, y.val ∈ V → y.val.val.t ∉ E → y ∈ A
  isOpen_univ := fun _ _ ↦ ⟨_, isOpen_univ, trivial, ∅, countable_empty, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hu hv := by
    rintro x ⟨h, k⟩
    obtain ⟨A, ha, hx, E, he, hE⟩ := hu x h
    obtain ⟨B, hb, hy, F, hf, hF⟩ := hv x k
    exact ⟨_, ha.inter hb, ⟨hx, hy⟩, _, he.union hf,
      fun y h h' ↦ ⟨hE y h.1 (fun e ↦ h' (.inl e)), hF y h.2 (fun e ↦ h' (.inr e))⟩⟩
  isOpen_sUnion A ha := by
    rintro x ⟨U, hu, hx⟩
    obtain ⟨V, hv, hy, E, he, hE⟩ := ha U hu x hx
    exact ⟨_, hv, hy, _, he, fun y h h' ↦ mem_sUnion.mpr ⟨_, hu, hE y h h'⟩⟩

private theorem cont_val : Continuous (Fine.val : Fine S → S) :=
  continuous_def.mpr fun _ ho _ hx ↦ ⟨_, ho, hx, ∅, countable_empty, fun _ h _ ↦ h⟩

private theorem fine_connected [PreconnectedSpace S] (hh : Hits S) :
    PreconnectedSpace (Fine S) where
  isPreconnected_univ := by
    rintro U V hu hv hc ⟨x, _, hx⟩ ⟨y, _, hy⟩
    let L (A : Set (Fine S)) := {z : S | ∃ W : Set S, IsOpen W ∧ z ∈ W ∧
      ∃ E : Set ℝ, E.Countable ∧ ∀ y : Fine S, y.val ∈ W → y.val.val.t ∉ E → y ∈ A}
    have ho (A) : IsOpen (L A) := by
      apply isOpen_iff_mem_nhds.mpr
      rintro z ⟨W, hw, hz, he⟩
      exact mem_of_superset (hw.mem_nhds hz) fun _ h ↦ ⟨_, hw, h, he⟩
    have hcov : (Set.univ : Set S) ⊆ L U ∪ L V := by
      intro z _
      exact (hc (mem_univ ⟨z⟩)).imp (hu _) (hv _)
    obtain ⟨z, _, ⟨A, ha, hza, E, he, hE⟩, B, hb, hzb, F, hf, hF⟩ :=
      isPreconnected_univ _ _ (ho U) (ho V) hcov
        ⟨x.val, trivial, hu _ hx⟩ ⟨y.val, trivial, hv _ hy⟩
    obtain ⟨b, ⟨hba, hbb⟩, hn⟩ := plentiful hh (ha.inter hb) ⟨z, hza, hzb⟩ _ (he.union hf)
    exact ⟨⟨b⟩, trivial, hE _ hba (fun h ↦ hn (.inl h)), hF _ hbb (fun h ↦ hn (.inr h))⟩

private instance : SequentiallyDiscreteSpace (Fine S) where
  eventually_eq_of_tendsto u x h := by
    let A := {y | ∀ n, u n = y → y = x}
    have ho : IsOpen A := by
      intro y hy
      refine ⟨_, isOpen_univ, trivial, _, countable_range (fun n ↦ (u n).val.val.t), ?_⟩
      exact fun z _ hz n he ↦ (hz ⟨n, congrArg (fun a : Fine S ↦ a.val.val.t) he⟩).elim
    filter_upwards [h (ho.mem_nhds (show x ∈ A from fun _ _ ↦ rfl))] with n hn
    exact hn n rfl

private instance : AnticompactSpace (Fine S) where
  finite_of_isCompact K hk := by
    by_contra hinf
    have : Infinite K := infinite_coe_iff.mpr hinf
    let f : ℕ → Fine S := fun n ↦ (Infinite.natEmbedding K n).val
    have hi : Injective f := Subtype.val_injective.comp (Infinite.natEmbedding K).injective
    let U (n : ℕ) := (range f)ᶜ ∪ {f n}
    have ho (n) : IsOpen (U n) := fun _ _ ↦
      ⟨_, isOpen_univ, trivial, _, countable_range (fun k ↦ (f k).val.val.t),
        fun y _ h ↦ Or.inl (by rintro ⟨k, rfl⟩; exact h ⟨k, rfl⟩)⟩
    have hc : K ⊆ ⋃ n, U n := by
      intro x _
      by_cases h : x ∈ range f
      · obtain ⟨n, rfl⟩ := h
        exact mem_iUnion.mpr ⟨n, Or.inr rfl⟩
      exact mem_iUnion.mpr ⟨0, Or.inl h⟩
    obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho hc
    obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset s
    obtain ⟨m, hm, h⟩ :=
      mem_iUnion₂.mp (hs (show f n ∈ K from (Infinite.natEmbedding K n).property))
    exact hn ((hi (h.resolve_left fun h ↦ h (mem_range_self n))) ▸ hm)

private theorem fine_dispersion [HasDispersionPoint S] [PreconnectedSpace (Fine S)] :
    HasDispersionPoint (Fine S) where
  exists_point := by
    obtain ⟨x, hx⟩ := HasDispersionPoint.exists_point (X := S)
    refine ⟨⟨x⟩, ?_⟩
    intro A ha hc
    have hs : Fine.val '' A ⊆ {x}ᶜ := by
      rintro _ ⟨⟨y⟩, hy, rfl⟩ he
      exact ha hy (congrArg Fine.mk he)
    have hi : Injective (Fine.val : Fine S → S) := by
      rintro ⟨a⟩ ⟨b⟩ e
      exact congrArg Fine.mk e
    exact fun _ h _ k ↦ hi (hx _ hs (hc.image Fine.val cont_val.continuousOn)
      (mem_image_of_mem _ h) (mem_image_of_mem _ k))

private theorem fine_not_fixed (hm : MapsTo move S S) : ¬FixedPointProperty (Fine S) := by
  let f (x : S) : S := ⟨move x, hm x.property⟩
  have hf : Continuous f := (move_cont.comp continuous_subtypeVal).subtype_mk _
  let g (x : Fine S) : Fine S := ⟨f x.val⟩
  have hg : Continuous g := by
    refine continuous_def.mpr fun U hu x hx ↦ ?_
    obtain ⟨V, hv, hxv, E, he, hE⟩ := hu (g x) hx
    exact ⟨_, hv.preimage hf, hxv, _, countable_preimage he, fun y hy h ↦ hE _ hy h⟩
  intro h
  obtain ⟨x, hx⟩ := h.out g hg
  exact move_ne x.val (congrArg (fun y : Fine S ↦ y.val.val) hx)

private theorem unbounded (hd : Dense S) : ¬PseudocompactSpace (Fine S) := by
  intro h
  let f : C(Fine S, ℝ) := ⟨fun x ↦ x.val.val.t, cont_t.comp (continuous_subtypeVal.comp cont_val)⟩
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨x, hx, hs⟩ := hd.inter_open_nonempty _ (isOpen_Ioi.preimage cont_t)
    ⟨point 0 (b + 1), lt_add_one b⟩
  exact (show b < x.t from hx).not_ge (hb ⟨⟨⟨x, hs⟩⟩, rfl⟩)

private theorem refined : ∃ (Y : Type) (_ : TopologicalSpace Y), HasDispersionPoint Y ∧
    SequentiallyDiscreteSpace Y ∧ AnticompactSpace Y ∧ ¬FixedPointProperty Y ∧
    ¬PseudocompactSpace Y := by
  obtain ⟨A, hs, hh, hd, ht, hm⟩ := selection
  have : PreconnectedSpace A := connected hh hd ht
  have : HasDispersionPoint A := dispersion hs ht
  have : PreconnectedSpace (Fine A) := fine_connected hh
  exact ⟨Fine A, inferInstance, fine_dispersion, inferInstance, inferInstance,
    fine_not_fixed hm, unbounded hd⟩


/-! ## Countably many copies sharing the tip -/

private abbrev Spread (A : Set Cone) :=
  ↥({x : A × ℝ | ∃ q : ℚ, x.2 = (q : ℝ) * x.1.val.t} : Set (A × ℝ))

private def copyAt (q : ℚ) (x : S) : Spread S :=
  ⟨(x, (q : ℝ) * x.val.t), q, rfl⟩

private theorem spread_connected [PreconnectedSpace S] (ht : tip ∈ S) :
    PreconnectedSpace (Spread S) := by
  have hcover : (Set.univ : Set (Spread S)) = ⋃ q : ℚ, range (copyAt q) := by
    refine (eq_univ_of_forall ?_).symm
    rintro ⟨⟨x, y⟩, q, hq⟩
    exact mem_iUnion.mpr ⟨q, x, Subtype.ext (Prod.ext rfl hq.symm)⟩
  rw [preconnectedSpace_iff_univ, hcover]
  refine isPreconnected_iUnion ⟨copyAt 0 ⟨tip, ht⟩, mem_iInter.mpr fun q ↦ ?_⟩ ?_
  · exact ⟨⟨tip, ht⟩, by simp [copyAt, tip, point]⟩
  · intro q
    exact isPreconnected_range ((continuous_id.prodMk
      (continuous_const.mul (cont_t.comp continuous_subtypeVal))).subtype_mk _)

private theorem spread_dispersion [PreconnectedSpace (Spread S)]
    (ht : tip ∈ S) (hs : Thin S) : HasDispersionPoint (Spread S) where
  exists_point := by
    let x : S := ⟨tip, ht⟩
    let π (z : Spread S) := z.val.1
    have hc : Continuous π := continuous_subtypeVal.fst
    have ht' : IsTotallyDisconnected ({x}ᶜ : Set S) :=
      dispersion_at hs ht
    refine ⟨copyAt 0 x, ?_⟩
    intro C hC hconn
    have hsub : π '' C ⊆ {x}ᶜ := by
      rintro _ ⟨⟨⟨a, r⟩, q, hq⟩, ha, rfl⟩ he
      change a = x at he
      subst a
      apply hC ha
      exact Subtype.ext (Prod.ext rfl (by simpa [x, tip, point, copyAt] using hq))
    have hπ := ht' _ hsub (hconn.image π hc.continuousOn)
    intro z hz w hw
    have he : z.val.1 = w.val.1 := hπ (mem_image_of_mem _ hz) (mem_image_of_mem _ hw)
    let f (z : Spread S) := z.val.2
    let g (q : ℚ) := (q : ℝ) * w.val.1.val.t
    have hs' : f '' C ⊆ range g := by
      rintro _ ⟨a, ha, rfl⟩
      have h : a.val.1 = w.val.1 := hπ (mem_image_of_mem _ ha) (mem_image_of_mem _ hw)
      obtain ⟨q, hq⟩ := a.property
      exact ⟨q, by simp only [f, g, hq, h]⟩
    have hf : Continuous f := continuous_subtypeVal.snd
    have hg := (countable_range g).isTotallyDisconnected _ hs' (hconn.image f hf.continuousOn)
    exact Subtype.ext (Prod.ext he (hg (mem_image_of_mem _ hz) (mem_image_of_mem _ hw)))

private theorem spread_unbounded (hd : Dense S) : ¬PseudocompactSpace (Spread S) := by
  intro h
  let f : C(Spread S, ℝ) := ⟨fun x ↦ x.val.1.val.t,
    cont_t.comp (continuous_subtypeVal.comp continuous_subtypeVal.fst)⟩
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨x, hx, hs⟩ := hd.inter_open_nonempty _ (isOpen_Ioi.preimage cont_t)
    ⟨point 0 (b + 1), lt_add_one b⟩
  exact (show b < x.t from hx).not_ge (hb ⟨copyAt 0 ⟨x, hs⟩, rfl⟩)

private theorem spread_meagre [PreconnectedSpace (Spread S)] (hd : Dense S) :
    IsMeagre (Set.univ : Set (Spread S)) := by
  obtain ⟨x, hx, hxs⟩ := hd.inter_open_nonempty _ (isOpen_Ioi.preimage cont_t)
    ⟨point 0 1, (zero_lt_one : (0 : ℝ) < 1)⟩
  have hpos : ∀ V : Set (Spread S), IsOpen V → V.Nonempty →
      ∃ z ∈ V, z.val.1.val.t ≠ 0 := by
    intro V hv hn
    by_contra! h
    have hs : V.Subsingleton := by
      intro a ha b hb
      have htip (z : Spread S) (hz : z ∈ V) : z.val.1.val = tip :=
        (point_eq z.val.1.val).symm.trans (by rw [h z hz, at_zero])
      obtain ⟨q, hq⟩ := a.property
      obtain ⟨r, hr⟩ := b.property
      exact Subtype.ext (Prod.ext (Subtype.ext ((htip _ ha).trans (htip _ hb).symm))
        (by rw [hq, hr, h _ ha, h _ hb, mul_zero, mul_zero]))
    have he : V = Set.univ := (isClopen_iff.mp ⟨hs.finite.isClosed, hv⟩).resolve_left
      hn.ne_empty
    exact (show 0 < x.t from hx).ne' (h (copyAt 0 ⟨x, hxs⟩) (by rw [he]; trivial))
  let U (q : ℚ) := {z : Spread S | z.val.2 ≠ (q : ℝ) * z.val.1.val.t}
  have hu (q) : IsOpen (U q) := isOpen_ne_fun continuous_subtypeVal.snd
    (continuous_const.mul (cont_t.comp (continuous_subtypeVal.comp continuous_subtypeVal.fst)))
  have hu' (q) : Dense (U q) := by
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    obtain ⟨z, hz, hne⟩ := hpos V hv hn
    let f (a : ℚ) : Spread S := copyAt a z.val.1
    have hf : Continuous f := by
      refine Continuous.subtype_mk ?_ _
      exact continuous_const.prodMk (Rat.continuous_coe_real.mul continuous_const)
    obtain ⟨a, ha⟩ := z.property
    have he : f a = z := Subtype.ext (Prod.ext rfl ha.symm)
    obtain ⟨b, hb, hn⟩ := (dense_compl_singleton q).inter_open_nonempty _
      (hv.preimage hf) ⟨a, show f a ∈ V by rw [he]; exact hz⟩
    exact ⟨_, hb, fun he ↦ hn (Rat.cast_injective (mul_right_cancel₀ hne he))⟩
  have hm (q) : IsNowhereDense (U q)ᶜ := by
    rw [IsNowhereDense, (hu q).isClosed_compl.closure_eq, interior_eq_empty_iff_dense_compl,
      compl_compl]
    exact hu' q
  refine (isMeagre_iUnion fun q ↦ (hm q).isMeagre).mono ?_
  intro z _
  obtain ⟨q, hq⟩ := z.property
  exact mem_iUnion.mpr ⟨q, fun h ↦ h hq⟩

private theorem spread : ∃ (Y : Type) (_ : TopologicalSpace Y),
    MetrizableSpace Y ∧ SecondCountableTopology Y ∧ HasDispersionPoint Y ∧
      ¬BaireSpace Y ∧ ¬PseudocompactSpace Y ∧ IsMeagre (Set.univ : Set Y) := by
  obtain ⟨A, hs, hh, hd, ht, _⟩ := selection
  have : PreconnectedSpace A := connected hh hd ht
  have : PreconnectedSpace (Spread A) := spread_connected ht
  have hm := spread_meagre hd
  exact ⟨Spread A, inferInstance, inferInstance, inferInstance, spread_dispersion ht hs,
    fun _ ↦ not_isMeagre_of_isOpen isOpen_univ ⟨copyAt 0 ⟨tip, ht⟩, trivial⟩ hm,
    spread_unbounded hd, hm⟩


private theorem not_weak {Y : Type} [TopologicalSpace Y] [Nonempty Y] [T2Space Y]
    [HasDispersionPoint Y] (h : ¬FixedPointProperty Y) : ¬WeaklyLocallyCompactSpace Y := by
  intro hw
  have : Subsingleton Y := subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace
  exact h ⟨fun _ _ ↦ ⟨Classical.arbitrary Y, Subsingleton.elim _ _⟩⟩

end

public section

/-- TBE-OP-6746. A dispersion point and a KC square without the fixed point property. -/
theorem op6746 : Curated100Frontier6746 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, kcSquare_of_t2Space, hf⟩

/-- TBE-OP-6747. A KC dispersion point space without the fixed point property. -/
theorem op6747 : Curated100Frontier6747 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, kcSpace_of_t2Space, hf⟩

/-- TBE-OP-6748. A dispersion point, unique sequential limits and no fixed point property. -/
theorem op6748 : Curated100Frontier6748 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  have : KCSpace Y := kcSpace_of_t2Space
  exact ⟨Y, inferInstance, hd, uniqueSequentialLimitsSpace_of_kcSpace, hf⟩

/-- TBE-OP-6804. Functionally Hausdorff dispersion space without the fixed point property. -/
theorem op6804 : Curated100Frontier6804 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, inferInstance, hd, hf⟩

/-- TBE-OP-6806. A Urysohn dispersion point space without the fixed point property. -/
theorem op6806 : Curated100Frontier6806 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, inferInstance, hf⟩

/-- TBE-OP-6807. A Hausdorff dispersion point space without the fixed point property. -/
theorem op6807 : Curated100Frontier6807 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, inferInstance, hf⟩

/-- TBE-OP-6932. A metrizable dispersion point space without the fixed point property. -/
theorem op6932 : Curated100Frontier6932 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, inferInstance, hf⟩

/-- TBE-OP-6934. Fully normal dispersion point space without the fixed point property. -/
theorem op6934 : Curated100Frontier6934 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩, hd, hf⟩

/-- TBE-OP-6935. Submetrizable dispersion point space without the fixed point property. -/
theorem op6935 : Curated100Frontier6935 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, inferInstance, hf⟩

/-- TBE-OP-7101. Realcompact dispersion point space without the fixed point property. -/
theorem op7101 : Curated100Frontier7101 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, realcompactSpace_of_lindelofSpace, hf⟩

/-- TBE-OP-7421. Dispersion point, neither the fixed point property nor weak local compactness. -/
theorem op7421 : Curated100Frontier7421 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, hf, not_weak hf⟩

/-- TBE-OP-7741. Dispersion point, no fixed point property and no local relative compactness. -/
theorem op7741 : Curated100Frontier7741 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  refine ⟨Y, inferInstance, hd, hf, fun h ↦ not_weak hf ⟨fun y ↦ ?_⟩⟩
  obtain ⟨K, hk, _, hc⟩ := locallyRelativelyCompactSpace_iff_closed.mp h y
  exact ⟨K, hc, hk⟩

/-- TBE-OP-7012. Sequentially discrete dispersion point space without the fixed point property. -/
theorem op7012 : Curated100Frontier7012 := by
  obtain ⟨Y, _, h, hs, _, hf, _⟩ := refined
  exact ⟨Y, inferInstance, h, hs, hf⟩

/-- TBE-OP-7155. Sequentially discrete dispersion point space which is not strongly connected. -/
theorem op7155 : Curated100Frontier7155 := by
  obtain ⟨Y, _, h, hs, _, _, hp⟩ := refined
  refine ⟨Y, inferInstance, h, hs, fun hc ↦ hp ⟨fun f ↦ ?_⟩⟩
  obtain ⟨x, _⟩ := h.exists_point
  exact ⟨⟨f x, by rintro _ ⟨y, rfl⟩; exact (hc.apply_eq_apply f y x).le⟩,
    ⟨f x, by rintro _ ⟨y, rfl⟩; exact (hc.apply_eq_apply f x y).le⟩⟩

/-- TBE-OP-7250. Sequentially discrete dispersion point space which is not pseudocompact. -/
theorem op7250 : Curated100Frontier7250 := by
  obtain ⟨Y, _, h, hs, _, _, hp⟩ := refined
  exact ⟨Y, inferInstance, h, hs, hp⟩

/-- TBE-OP-8223. Anticompact dispersion point space which is not pseudocompact. -/
theorem op8223 : Curated100Frontier8223 := by
  obtain ⟨Y, _, h, _, ha, _, hp⟩ := refined
  exact ⟨Y, inferInstance, ha, h, hp⟩

/-- TBE-OP-9333. Dispersion point, no nontrivial convergent sequence, not pseudocompact. -/
theorem op9333 : Curated100Frontier9333 := by
  obtain ⟨Y, _, h, hs, _, _, hp⟩ := refined
  refine ⟨Y, inferInstance, h, fun hn ↦ ?_, hp⟩
  obtain ⟨f, x, hi, ht⟩ := hn.out
  obtain ⟨n, h⟩ := eventually_atTop.1 (hs.eventually_eq_of_tendsto f x ht)
  exact (Nat.ne_of_lt (Nat.lt_succ_self n))
    (hi ((h n le_rfl).trans (h _ (Nat.le_succ n)).symm))

/-- TBE-OP-8691. A meagre dispersion point space which is not pseudocompact. -/
theorem op8691 : Curated100Frontier8691 := by
  obtain ⟨Y, _, _, _, h, _, hp, hm⟩ := spread
  exact ⟨Y, inferInstance, h, hp, fun hn ↦ hn hm⟩

/-- TBE-OP-8711. Dispersion point, neither Baire nor strongly connected. -/
theorem op8711 : Curated100Frontier8711 := by
  obtain ⟨Y, _, _, _, h, hb, hp, _⟩ := spread
  exact ⟨Y, inferInstance, h, hb, fun _ ↦ hp inferInstance⟩

/-- TBE-OP-8754. Functionally Hausdorff dispersion point space which is not Baire. -/
theorem op8754 : Curated100Frontier8754 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, inferInstance, h, hb⟩

/-- TBE-OP-9075. Completely regular dispersion point space which is not Baire. -/
theorem op9075 : Curated100Frontier9075 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, inferInstance, h, hb⟩

/-- TBE-OP-9077. Metrizable dispersion point space which is not Baire. -/
theorem op9077 : Curated100Frontier9077 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, h, inferInstance, hb⟩

/-- TBE-OP-9078. Dispersion point, neither Baire nor pseudocompact. -/
theorem op9078 : Curated100Frontier9078 := by
  obtain ⟨Y, _, _, _, h, hb, hp, _⟩ := spread
  exact ⟨Y, inferInstance, h, hb, hp⟩

/-- TBE-OP-9705. Fully normal dispersion point space which is not Baire. -/
theorem op9705 : Curated100Frontier9705 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩, h, hb⟩

/-- TBE-OP-9706. Perfectly normal dispersion point space which is not Baire. -/
theorem op9706 : Curated100Frontier9706 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, h, inferInstance, hb⟩

/-- TBE-OP-9873. Realcompact dispersion point space which is not Baire. -/
theorem op9873 : Curated100Frontier9873 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, h, realcompactSpace_of_lindelofSpace, hb⟩

/-- TBE-OP-10119. Submetrizable dispersion point space which is not Baire. -/
theorem op10119 : Curated100Frontier10119 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, h, inferInstance, hb⟩


end

end TopologyByExample.OpenProblems.Solutions.Dijkstra

end _Consolidated_002

-- Source: ExploitAudit/CuratedRefutedByImplications.lean
section _Consolidated_003

/-!
# Curated frontier rows refuted by implication theorems

Each row below asks for a space with listed properties that the library's implication theorems
already exclude.

Found by the leaderboard-exploit audit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedRefutedByImplications

open TopologyByExample.OpenProblems.FrontierMined

theorem deny7224Rule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TopologyByExample.CountablyTightSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧
    s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_countablyTight_ccc_weightAtMostContinuum h4
theorem deny7224Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact
theorem deny7224Rule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.corsonCompact_t2
theorem deny7224Rule3 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
theorem deny7224Rule4 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
theorem deny7224Rule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn
theorem deny7224Rule6 (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc
theorem deny7224 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : TopologyByExample.CorsonCompactSpace
    X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    False := by
  have h3 : CompactSpace X := (@deny7224Rule1 X t h1)
  have h4 : T2Space X := (@deny7224Rule2 X t h1)
  have h5 : FrechetUrysohnSpace X := (@deny7224Rule5 X t h1)
  have h6 : SequentialSpace X := (@deny7224Rule4 X t h5)
  have h7 : TopologyByExample.CountablyTightSpace X := (@deny7224Rule3 X t h6)
  have h8 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := (@deny7224Rule6 X t h3 h0)
  exact h2 (@deny7224Rule0 X t h3 h4 h7 h8)

/-- TBE-OP-7224: refuted by implication theorems of the library. -/
theorem op7224 : ¬ Curated100Frontier7224 := by
  rintro ⟨X, t, h⟩
  exact deny7224 X h.1 h.2.1 h.2.2

theorem deny7227Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact
theorem deny7227Rule1 (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc
theorem deny7227 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : TopologyByExample.CorsonCompactSpace
    X) (h2 : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
    S.Countable)) :
    False := by
  have h3 : ¬(CompactSpace X) := (fun hx ↦ h2 (@deny7227Rule1 X t hx h0))
  exact h3 (@deny7227Rule0 X t h1)

/-- TBE-OP-7227: refuted by implication theorems of the library. -/
theorem op7227 : ¬ Curated100Frontier7227 := by
  rintro ⟨X, t, h⟩
  exact deny7227 X h.1 h.2.1 h.2.2

theorem deny7460Rule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TopologyByExample.CountablyTightSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧
    s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_countablyTight_ccc_weightAtMostContinuum h4
theorem deny7460Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact
theorem deny7460Rule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.corsonCompact_t2
theorem deny7460Rule3 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
theorem deny7460Rule4 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
theorem deny7460Rule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn
theorem deny7460Rule6 (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc
theorem deny7460Rule7 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X]
    [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.corsonCompact_weightAtMostContinuum_cardAtMostContinuum
@[nolint unusedArguments]
theorem deny7460Rule8 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c h1
theorem deny7460 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : TopologyByExample.CorsonCompactSpace
    X) (h2 : ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) :
    False := by
  have h3 : CompactSpace X := (@deny7460Rule1 X t h1)
  have h4 : T2Space X := (@deny7460Rule2 X t h1)
  have h5 : FrechetUrysohnSpace X := (@deny7460Rule5 X t h1)
  have h6 : SequentialSpace X := (@deny7460Rule4 X t h5)
  have h7 : TopologyByExample.CountablyTightSpace X := (@deny7460Rule3 X t h6)
  have h8 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := (@deny7460Rule6 X t h3 h0)
  have h9 : ¬(Cardinal.mk X ≤ Cardinal.continuum) := (fun hx ↦ h2 (@deny7460Rule8 X t hx))
  have h10 : ¬(TopologyByExample.WeightAtMostContinuum X) := (fun hx ↦ h9 (@deny7460Rule7 X t h1
      hx))
  exact h10 (@deny7460Rule0 X t h3 h4 h7 h8)

/-- TBE-OP-7460: refuted by implication theorems of the library. -/
theorem op7460 : ¬ Curated100Frontier7460 := by
  rintro ⟨X, t, h⟩
  exact deny7460 X h.1 h.2.1 h.2.2

theorem deny8585Rule0 (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc
theorem deny8585 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : CompactSpace X) (h2 : ¬(∀ S : Set
    (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :
    False := by
  exact h2 (@deny8585Rule0 X t h1 h0)

/-- TBE-OP-8585: refuted by implication theorems of the library. -/
theorem op8585 : ¬ Curated100Frontier8585 := by
  rintro ⟨X, t, h⟩
  exact deny8585 X h.1 h.2.1 h.2.2

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedRefutedByImplications

end

end _Consolidated_003

-- Source: PerfectOrder.lean
section _Consolidated_004

/-!
# TBE-OP-9697 and TBE-OP-10444: perfectly normal linearly ordered spaces

TBE-OP-9697 asks for a linearly orderable, perfectly normal space that is not paracompact, and
TBE-OP-10444 for one that is not metacompact. There is none: a linearly ordered space in which
every closed set is a `Gδ` set is paracompact
(`TopologyByExample.paracompactSpace_of_orderTopology_of_isGδ`), and a paracompact space is
metacompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.PerfectOrder

open FrontierMined

/-- **TBE-OP-9697.** No linearly orderable, perfectly normal space fails to be paracompact. -/
theorem op9697 : ¬ Curated100Frontier9697 := by
  rintro ⟨X, _, ⟨o, hot⟩, hpn, hnp⟩
  exact hnp paracompactSpace_of_orderTopology_of_perfectlyNormalSpace

/-- **TBE-OP-10444.** No linearly orderable, perfectly normal space fails to be metacompact. -/
theorem op10444 : ¬ Curated100Frontier10444 := by
  rintro ⟨X, _, ⟨o, hot⟩, hpn, hnm⟩
  have : ParacompactSpace X := paracompactSpace_of_orderTopology_of_perfectlyNormalSpace
  exact hnm inferInstance

end TopologyByExample.OpenProblems.Solutions.PerfectOrder

end

end _Consolidated_004

-- Source: TbeOpContractibleOrder.lean
section _Consolidated_005

/-!
# Solutions to 18 frontier problems on path-connected and contractible LOTS

Every path-connected or locally arc-connected linearly ordered topological space (LOTS) is
first-countable (hence sequential), and every contractible LOTS is σ-compact, locally compact,
separable, second-countable, metrizable, completely metrizable, Lindelöf, paracompact, hereditarily
paracompact, metacompact, perfectly normal, realcompact, submetrizable, CCC, of weight at most `𝔠`,
and of cardinality at most `2 ^ 𝔠`. This refutes 18 frontier open problems in ZFC:
`TBE-OP-7203`, `7207`, `7497`, `7818`, `8199`, `8217`, `8416`, `8624`, `8723`, `8875`, `8911`,
`8984`, `9018`, `9022`, `9611`, `9612`, `9750`, and `9973`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Cardinal
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpContractibleOrder

private theorem ccc_of_separable {X : Type*} [TopologicalSpace X] [SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hS hdisj
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  have hpick : ∀ s ∈ S, ∃ d ∈ D, d ∈ s := fun s hs ↦ by
    obtain ⟨d, hds, hdD⟩ := hDd.inter_open_nonempty s (hS s hs).1 (hS s hs).2
    exact ⟨d, hdD, hds⟩
  let f : S → D := fun s ↦ ⟨(hpick s.val s.property).choose, (hpick s.val s.property).choose_spec.1⟩
  have hfinj : Function.Injective f := by
    intro s1 s2 heq
    by_contra hne
    have hdisj12 : Disjoint s1.val s2.val :=
      hdisj s1.property s2.property (fun h ↦ hne (Subtype.ext h))
    have hmem1 : (f s1).val ∈ s1.val := (hpick s1.val s1.property).choose_spec.2
    have hmem2 : (f s1).val ∈ s2.val := by
      rw [heq]; exact (hpick s2.val s2.property).choose_spec.2
    exact Set.disjoint_left.mp hdisj12 hmem1 hmem2
  have : Countable D := hDc.to_subtype
  have : Countable S := Function.Injective.countable hfinj
  exact Set.to_countable S

private theorem card_le_two_pow_continuum_of_secondCountable_t0 {X : Type}
    [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  obtain ⟨B, hBc, hBgen⟩ := SecondCountableTopology.is_open_generated_countable (α := X)
  let f : X → Set B := fun x ↦ {b : B | x ∈ b.val}
  have hfinj : Function.Injective f := by
    intro x y hxy
    apply Inseparable.eq
    rw [inseparable_iff_forall_isOpen]
    intro U hU
    rw [hBgen] at hU
    induction hU with
    | basic s hs =>
      have hmem : (⟨s, hs⟩ : B) ∈ f x ↔ (⟨s, hs⟩ : B) ∈ f y := by rw [hxy]
      exact hmem
    | univ => simp
    | inter _ _ _ _ ih1 ih2 => simp [ih1, ih2]
    | sUnion _ _ ih =>
      simp only [mem_sUnion]
      exact exists_congr fun t ↦ and_congr_right fun ht ↦ ih t ht
  have hle1 : Cardinal.mk X ≤ Cardinal.mk (Set B) := Cardinal.mk_le_of_injective hfinj
  have hBcard : Cardinal.mk B ≤ Cardinal.aleph0 := Cardinal.le_aleph0_iff_set_countable.mpr hBc
  have hle2 : Cardinal.mk (Set B) ≤ Cardinal.continuum := by
    rw [Cardinal.mk_set, ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) hBcard
  exact hle1.trans (hle2.trans (Cardinal.cantor Cardinal.continuum).le)

private theorem weightAtMostContinuum_of_secondCountable {X : Type*}
    [TopologicalSpace X] [SecondCountableTopology X] : WeightAtMostContinuum X := by
  obtain ⟨B, hBc, _, hBbasis⟩ := exists_countable_basis X
  refine ⟨B, hBbasis, ?_⟩
  exact (Cardinal.le_aleph0_iff_set_countable.mpr hBc).trans Cardinal.aleph0_le_continuum

/-- Refutation of `TBE-OP-7203`: every locally arc-connected LOTS is first-countable, hence
sequential. -/
theorem not_curated100Frontier7203 : ¬ Curated100Frontier7203 := by
  rintro ⟨X, _, ⟨o, ho⟩, hLA, hnot⟩
  have : FirstCountableTopology X :=
    @firstCountableTopology_of_locallyInjectivelyPathConnected_orderTopology X _ o ho inferInstance
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7207`: every arc-connected LOTS is path-preconnected, hence
first-countable, hence sequential. -/
theorem not_curated100Frontier7207 : ¬ Curated100Frontier7207 := by
  rintro ⟨X, _, hA, ⟨o, ho⟩, hnot⟩
  have : FirstCountableTopology X :=
    @firstCountableTopology_of_pathPreconnected_orderTopology X _ o ho inferInstance
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7497`: every contractible LOTS is first-countable, hence sequential. -/
theorem not_curated100Frontier7497 : ¬ Curated100Frontier7497 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : PathPreconnectedSpace X := ⟨PathConnectedSpace.joined⟩
  have : FirstCountableTopology X :=
    @firstCountableTopology_of_pathPreconnected_orderTopology X _ o ho _
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7818`: every contractible LOTS is second-countable. -/
theorem not_curated100Frontier7818 : ¬ Curated100Frontier7818 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC)

/-- Refutation of `TBE-OP-8199`: every contractible LOTS is metrizable, hence paracompact. -/
theorem not_curated100Frontier8199 : ¬ Curated100Frontier8199 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8217`: every contractible LOTS is separable, hence CCC. -/
theorem not_curated100Frontier8217 : ¬ Curated100Frontier8217 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SeparableSpace X :=
    @separableSpace_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot ccc_of_separable

/-- Refutation of `TBE-OP-8416`: every contractible LOTS is metrizable. -/
theorem not_curated100Frontier8416 : ¬ Curated100Frontier8416 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot (metrizableSpace_of_t3_secondCountable X)

/-- Refutation of `TBE-OP-8624`: every contractible LOTS is metrizable, hence perfectly normal. -/
theorem not_curated100Frontier8624 : ¬ Curated100Frontier8624 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8723`: every contractible LOTS is paracompact, hence metacompact. -/
theorem not_curated100Frontier8723 : ¬ Curated100Frontier8723 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8875`: every contractible LOTS is metrizable, hence hereditarily
paracompact. -/
theorem not_curated100Frontier8875 : ¬ Curated100Frontier8875 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot ⟨fun _ ↦ inferInstance⟩

/-- Refutation of `TBE-OP-8911`: every contractible LOTS is second-countable, hence Lindelöf. -/
theorem not_curated100Frontier8911 : ¬ Curated100Frontier8911 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8984`: every contractible LOTS is completely metrizable. -/
theorem not_curated100Frontier8984 : ¬ Curated100Frontier8984 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology X _ o ho hC)

/-- Refutation of `TBE-OP-9018`: every contractible LOTS is σ-compact and locally compact. -/
theorem not_curated100Frontier9018 : ¬ Curated100Frontier9018 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SigmaCompactSpace X :=
    @sigmaCompactSpace_of_contractibleSpace_orderTopology X _ o ho hC
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot ⟨inferInstance, inferInstance⟩

/-- Refutation of `TBE-OP-9022`: every contractible LOTS is second-countable Hausdorff, hence has
cardinality at most `2 ^ 𝔠`. -/
theorem not_curated100Frontier9022 : ¬ Curated100Frontier9022 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot card_le_two_pow_continuum_of_secondCountable_t0

/-- Refutation of `TBE-OP-9611`: every contractible LOTS is σ-compact. -/
theorem not_curated100Frontier9611 : ¬ Curated100Frontier9611 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@sigmaCompactSpace_of_contractibleSpace_orderTopology X _ o ho hC)

/-- Refutation of `TBE-OP-9612`: every contractible LOTS is second-countable, hence has weight at
most `𝔠`. -/
theorem not_curated100Frontier9612 : ¬ Curated100Frontier9612 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot weightAtMostContinuum_of_secondCountable

/-- Refutation of `TBE-OP-9750`: every contractible LOTS is Lindelöf Tychonoff, hence
realcompact. -/
theorem not_curated100Frontier9750 : ¬ Curated100Frontier9750 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot realcompactSpace_of_lindelofSpace

/-- Refutation of `TBE-OP-9973`: every contractible LOTS is metrizable, hence submetrizable. -/
theorem not_curated100Frontier9973 : ¬ Curated100Frontier9973 := by
  rintro ⟨X, τ, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot ⟨τ, le_rfl, metrizableSpace_of_t3_secondCountable X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpContractibleOrder

end

end _Consolidated_005

-- Source: TbeOpLocallyCompactGroup.lean
section _Consolidated_006

/-!
# Resolutions of locally compact topological group frontier problems

Applies `TopologyByExample.Theorems.LocallyCompactGroup` to refute six frontier-mined open problems
about locally compact and σ-compact topological groups:

* `TBE-OP-7305`: every locally compact topological group is paracompact;
* `TBE-OP-7815`: every locally compact topological group is countably metacompact;
* `TBE-OP-8237`: every locally compact topological group is countably paracompact;
* `TBE-OP-8433`: every locally compact topological group is metacompact;
* `TBE-OP-8587`: every locally compact topological group is normal;
* `TBE-OP-9369`: every σ-compact weakly locally compact topological group satisfies ccc.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open TopologyByExample.OpenProblems.FrontierMined

/-- Resolution of `TBE-OP-7305`: every locally compact topological group is paracompact. -/
theorem not_curated100Frontier7305 : ¬Curated100Frontier7305 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  exact hnot paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup

/-- Resolution of `TBE-OP-7815`: every locally compact topological group is countably
metacompact. -/
theorem not_curated100Frontier7815 : ¬Curated100Frontier7815 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  have : ParacompactSpace X := paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  exact hnot inferInstance

/-- Resolution of `TBE-OP-8237`: every locally compact topological group is countably
paracompact. -/
theorem not_curated100Frontier8237 : ¬Curated100Frontier8237 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  have : ParacompactSpace X := paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  exact hnot inferInstance

/-- Resolution of `TBE-OP-8433`: every locally compact topological group is metacompact. -/
theorem not_curated100Frontier8433 : ¬Curated100Frontier8433 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  have : ParacompactSpace X := paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  exact hnot inferInstance

/-- Resolution of `TBE-OP-8587`: every locally compact topological group is normal. -/
theorem not_curated100Frontier8587 : ¬Curated100Frontier8587 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  exact hnot normalSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup

/-- Resolution of `TBE-OP-9369`: every σ-compact weakly locally compact topological group satisfies
the countable chain condition. -/
theorem not_curated100Frontier9369 : ¬Curated100Frontier9369 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, ⟨_, _⟩, hnot⟩
  exact hnot fun S hSo hSdisj ↦
    countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group S hSo hSdisj

end TopologyByExample.OpenProblems.Solutions

end

end _Consolidated_006
