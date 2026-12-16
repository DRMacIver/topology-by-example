/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Finset.Preimage
public import Mathlib.Order.Zorn
import Mathlib.Topology.Algebra.Indicator
public import Mathlib.Topology.Algebra.InfiniteSum.Module
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.Separation.AlexandrovDiscrete
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.Separation.PerfectlyNormal
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle02
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.General.Bundle07`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AntiSequential
section _Consolidated_001

/-!
# Anticompactness and Alexandrov spaces

In an anticompact space, convergent sequences have finite range and compact neighbourhoods
are finite. Either sequentiality or weak local compactness therefore makes the space Alexandrov.
No separation assumption is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*}

/-- A filter containing a finite set is closed under arbitrary intersections. -/
private theorem sInter_mem_of_finite_mem {F : Filter X} {K : Set X} (hK : K.Finite)
    (hKF : K ∈ F) {S : Set (Set X)} (hS : ∀ U ∈ S, U ∈ F) : ⋂₀ S ∈ F := by
  have hf : (𝒫 K ∩ F.sets).Finite := hK.powerset.subset inter_subset_left
  have hm := (Filter.sInter_mem hf (f := F)).2 fun _ h ↦ h.2
  refine mem_of_superset hm fun x hx U hU ↦ ?_
  exact (hx (K ∩ U) ⟨inter_subset_left, inter_mem hKF (hS U hU)⟩).2

variable [TopologicalSpace X]

/-- An anticompact space cannot contain an injective convergent sequence. -/
theorem not_hasNontrivialConvergentSequence_of_anticompactSpace [AnticompactSpace X] :
    ¬HasNontrivialConvergentSequence X := by
  rintro ⟨u, x, hu, hx⟩
  exact infinite_range_of_injective hu
    ((AnticompactSpace.finite_of_isCompact _ hx.isCompact_insert_range).subset
      (subset_insert x _))

/-- Without injective convergent sequences, every convergent sequence has finite range. -/
private theorem finite_range_of_tendsto {u : ℕ → X} {x : X}
    (h : ¬HasNontrivialConvergentSequence X) (hu : Tendsto u atTop (𝓝 x)) :
    (range u).Finite := by
  by_contra hi
  have : Infinite (range u) := Set.infinite_coe_iff.mpr hi
  let e := Infinite.natEmbedding (range u)
  choose φ hφ using fun n ↦ (e n).property
  have hinj : Function.Injective (u ∘ φ) := by
    intro i j hij
    exact e.injective (Subtype.ext ((hφ i).symm.trans (hij.trans (hφ j))))
  have ht : Tendsto φ atTop atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact (Function.Injective.of_comp hinj).tendsto_cofinite
  exact h ⟨u ∘ φ, x, hinj, hu.comp ht⟩

/-- A sequential space without injective convergent sequences is Alexandrov. -/
theorem alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence
    [SequentialSpace X] (h : ¬HasNontrivialConvergentSequence X) : AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    refine isClosed_compl_iff.mp (IsSeqClosed.isClosed fun u x hu hx hxs ↦ ?_)
    have hm : ⋂₀ S ∈ map u atTop :=
      sInter_mem_of_finite_mem (finite_range_of_tendsto h hx) range_mem_map
        fun U hU ↦ hx ((hS U hU).mem_nhds (hxs U hU))
    obtain ⟨n, hn⟩ := (eventually_mem_set.mpr (mem_map.mp hm)).exists
    exact hu n hn

/-- Sequential anticompact spaces are Alexandrov. -/
theorem alexandrovDiscrete_of_anticompactSpace_of_sequentialSpace
    [AnticompactSpace X] [SequentialSpace X] : AlexandrovDiscrete X :=
  alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence
    not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- Weak local compactness gives a finite neighbourhood at every point of an anticompact
space, so arbitrary intersections of open sets are open. -/
theorem alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
    [AnticompactSpace X] [WeaklyLocallyCompactSpace X] : AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
    exact sInter_mem_of_finite_mem (AnticompactSpace.finite_of_isCompact _ hK) hKx
      fun U hU ↦ (hS U hU).mem_nhds (hx U hU)

/-- A sequentially compact anticompact space is finite. -/
theorem finite_of_anticompactSpace_of_seqCompactSpace
    [AnticompactSpace X] [SeqCompactSpace X] : Finite X := by
  by_contra hi
  have : Infinite X := not_finite_iff_infinite.mp hi
  let e := Infinite.natEmbedding X
  obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq e
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace
    ⟨e ∘ φ, x, e.injective.comp hφ.injective, hx⟩

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.AnticompactCoherent
section _Consolidated_002

/-!
# Coherence without a separation assumption

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- An intersection with a compact set in an anticompact space is finite, hence compact. -/
theorem coherentSpace_of_anticompactSpace {X : Type*} [TopologicalSpace X]
    [AnticompactSpace X] : CoherentSpace X where
  isCompact_inter s _ hs _ _ _ :=
    ((AnticompactSpace.finite_of_isCompact s hs).subset Set.inter_subset_left).isCompact

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.AnticompactRadialPSpace
section _Consolidated_003

/-!
# Anticompact radial spaces are P-spaces

A radial anticompact space is a P-space; no separation axiom is needed. Let `x` lie in a
countable intersection `s` of open sets and in the closure of its complement. A well-ordered
subset `S` of the complement converges to `x`, so each of the open sets contains a final segment
of `S`. If the final segments have a common point, that point lies in `s`. Otherwise their
starting points are cofinal in `S`, and a sequence of them tends to infinity in `S` and to `x` in
the space. Its range together with `x` is compact, hence finite, so the sequence is bounded in
`S`, which contradicts its tending to infinity.

## Main results

* `TopologyByExample.AnticompactSpace.pSpace_of_radialSpace`

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A radial anticompact space is a P-space. -/
theorem AnticompactSpace.pSpace_of_radialSpace [AnticompactSpace X] [RadialSpace X] :
    PSpace X where
  isOpen_of_isGδ s hs := by
    obtain ⟨T, hTo, hTc, rfl⟩ := hs
    rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
    intro x hx
    by_contra hxs
    rw [mem_compl_iff, not_not] at hxs
    obtain ⟨S, _, _, _, hSA, hS⟩ := RadialSpace.out _ x hx
    have h1 : ∀ U ∈ T, ∃ a : S, ∀ b ≥ a, (b : X) ∈ U := fun U hU ↦
      eventually_atTop.1 (hS.eventually ((hTo U hU).mem_nhds (hxs U hU)))
    choose! a ha using h1
    by_cases hb : ∃ b : S, ∀ U ∈ T, a U ≤ b
    · obtain ⟨b, hb⟩ := hb
      exact hSA b.property fun U hU ↦ ha U hU b (hb U hU)
    · push Not at hb
      let C : Set S := a '' T
      have : Countable C := (hTc.image a).to_subtype
      have : Nonempty C := by
        obtain ⟨U, hU, -⟩ := hb (Classical.arbitrary S)
        exact ⟨⟨a U, mem_image_of_mem a hU⟩⟩
      have hincl : Tendsto (Subtype.val : C → S) atTop atTop :=
        tendsto_atTop_atTop_of_monotone (fun _ _ h ↦ h) fun b ↦ by
          obtain ⟨U, hU, hbU⟩ := hb b
          exact ⟨⟨a U, mem_image_of_mem a hU⟩, hbU.le⟩
      obtain ⟨u, hu⟩ := (atTop : Filter C).exists_seq_tendsto
      let v : ℕ → S := fun n ↦ (u n : S)
      have hv : Tendsto v atTop atTop := hincl.comp hu
      have hfin : (range fun n ↦ (v n : X)).Finite :=
        (AnticompactSpace.finite_of_isCompact _ (hS.comp hv).isCompact_insert_range).subset
          (subset_insert x _)
      have hfin' : (range v).Finite := by
        refine Set.Finite.of_finite_image ?_ Subtype.val_injective.injOn
        rwa [← range_comp]
      obtain ⟨b, hb'⟩ := hfin'.bddAbove
      obtain ⟨U, hU, hbU⟩ := hb b
      obtain ⟨n, hn⟩ := (hv.eventually (eventually_ge_atTop (a U))).exists
      exact (hn.trans (hb' (mem_range_self n))).not_gt hbU

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ApexConsequences
section _Consolidated_004

/-!
# Obstructions in one-point extensions

The open copy of the original space retains its disjoint open sets and its
lack of isolated points. If the added point cannot be separated by open sets
from any other point, then every neighbourhood of it meets every nonempty
open set. Consequently a locally finite open cover has only finitely many
nonempty members.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Apex

variable {X Y : Type*} [TopologicalSpace Y]

section Core

variable [TopologicalSpace X] (f : X → Y) (hf : IsOpenEmbedding f)
include hf

/-- The open copy contains two disjoint nonempty open sets. -/
theorem notPreirreducible [Nontrivial X] [T2Space X] : ¬PreirreducibleSpace Y := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hxy
  obtain ⟨_, ⟨a, ha, rfl⟩, b, hb, he⟩ := nonempty_preirreducible_inter
    (hf.isOpenMap _ hu) (hf.isOpenMap _ hv) ⟨_, x, hx, rfl⟩ ⟨_, y, hy, rfl⟩
  exact disjoint_left.mp hd ha (hf.injective he ▸ hb)

/-- Noetherianity would make the open copy compact. -/
theorem notNoetherian [Uncountable X] (hc : ∀ S : Set X, S.Countable → IsClosed S) :
    ¬NoetherianSpace Y := by
  intro h
  apply CountableClosed.notCompact hc
  apply isCompact_univ_iff.mp
  exact hf.toIsEmbedding.isCompact_iff.mpr (NoetherianSpace.isCompact _)

variable [Nonempty X] (hd : ∀ x : X, ¬IsOpen ({x} : Set X))
include hd

/-- The open copy is a nonempty preperfect set. -/
theorem notScattered : ¬ScatteredSpace Y := by
  intro h
  apply (range_nonempty f).ne_empty
  apply h.eq_empty_of_preperfect
  rw [preperfect_iff_nhds]
  rintro _ ⟨x, rfl⟩ U hu
  by_contra hn
  apply hd x
  apply isOpen_iff_mem_nhds.mpr
  rintro _ rfl
  apply mem_of_superset (mem_map.mp (hf.continuous.continuousAt hu))
  intro y hy
  exact by_contra fun he ↦ hn ⟨f y, ⟨hy, mem_range_self y⟩, hf.injective.ne he⟩

variable [TotallyDisconnectedSpace X]

/-- A connected open neighbourhood inside the original space would isolate its centre. -/
theorem notLocallyConnected : ¬LocallyConnectedSpace Y := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨V, hs, ho, hx, hv⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    (f x) _ (hf.isOpen_range.mem_nhds (mem_range_self x))
  have hpre : IsPreconnected (f ⁻¹' V) := by
    rw [← hf.toIsEmbedding.isInducing.isPreconnected_image, image_preimage_eq_of_subset hs]
    exact hv.isPreconnected
  have hsub := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre
  apply hd x
  rw [← hsub.eq_singleton_of_mem (show x ∈ f ⁻¹' V from hx)]
  exact ho.preimage hf.continuous

/-- Local path connectedness implies local connectedness. -/
theorem notLocPathConnected : ¬LocallyPathConnectedSpace Y :=
  fun _ ↦ notLocallyConnected f hf hd inferInstance

end Core

section AddedPoint

variable (p : Y) (f : X → Y) (hr : range f = {p}ᶜ)
  (hm : ∀ x, ¬Disjoint (𝓝 p) (𝓝 (f x)))
include hr hm

private theorem notHausdorff [Nonempty X] : ¬T2Space Y := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have hx : f x ∈ ({p} : Set Y)ᶜ := hr ▸ mem_range_self x
  exact hm x (disjoint_nhds_nhds.mpr (Ne.symm hx))

/-- Normality and the T₁ axiom would imply the Hausdorff axiom. -/
theorem notNormal [Nonempty X] [T1Space Y] : ¬NormalSpace Y :=
  fun _ ↦ notHausdorff p f hr hm inferInstance

/-- An Alexandrov T₁ space would be discrete. -/
theorem notAlexandrov [Nonempty X] [T1Space Y] : ¬AlexandrovDiscrete Y :=
  fun _ ↦ notHausdorff p f hr hm inferInstance

/-- A locally finite open refinement would give a finite subcover. -/
theorem notParacompact (hn : ¬CompactSpace Y) : ¬ParacompactSpace Y := by
  classical
  intro h
  apply hn
  apply isCompact_univ_iff.mp
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨V, hv, he, hlf, hs⟩ := precise_refinement U ho (univ_subset_iff.mp hcov)
  obtain ⟨W, hw, hfin⟩ := hlf p
  refine ⟨hfin.toFinset, fun y _ ↦ ?_⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp he y
  refine mem_iUnion₂.mpr ⟨i, hfin.mem_toFinset.mpr ?_, hs i hi⟩
  change (V i ∩ W).Nonempty
  by_cases hy : y = p
  · exact ⟨y, hi, hy.symm ▸ mem_of_mem_nhds hw⟩
  obtain ⟨x, rfl⟩ : y ∈ range f := by rw [hr]; exact hy
  exact Set.not_disjoint_iff_nonempty_inter.mp fun hd ↦
    hm x (Filter.disjoint_of_disjoint_of_mem hd.symm hw ((hv i).mem_nhds hi))

/-- The full space already witnesses failure of hereditary paracompactness. -/
theorem notHereditarilyParacompact (hn : ¬CompactSpace Y) :
    ¬HereditarilyParacompactSpace Y :=
  fun h ↦ notParacompact p f hr hm hn ((Homeomorph.Set.univ Y).paracompactSpace_iff.mp
    (h.out univ))

end AddedPoint

end TopologyByExample.Apex

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.BranchP
section _Consolidated_005

/-!
# Countable intersections and an unbounded function on the rigid tree

Each label is a successor cardinal. At a fixed vertex, even a countable union
of permitted sets of deleted branches is still small enough to delete.
Labelling countably many first-level branches by the natural numbers gives
an unbounded continuous function, constant zero off those branches.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal Order Topology

namespace TopologyByExample.Spaces.BranchCard

open Branch

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

/-- Deleting all the exceptional branches at once yields a neighbourhood in the intersection. -/
theorem pSpace : PSpace (X k) where
  isOpen_of_isGδ S hS := by
    obtain ⟨U, hu, rfl⟩ := hS.eq_iInter_nat
    intro x hx
    choose A hA hs using fun n ↦ (hu n) x (mem_iInter.mp hx n)
    refine ⟨⋃ n, A n, ?_, subset_iInter fun n ↦
      (basic_anti k x (subset_iUnion A n)).trans (hs n)⟩
    obtain ⟨c, hc, hk⟩ := successor (val k x)
    rw [hk]
    refine lt_succ_of_le ((mk_iUnion_le A).trans ?_)
    rw [mk_nat]
    exact (mul_le_mul' hc (ciSup_le fun n ↦
      le_of_lt_succ (hk ▸ hA n))).trans_eq (Cardinal.mul_eq_self hc)

/-- The first step from the root determines the value on each nonempty branch. -/
theorem not_pseudocompact : ¬PseudocompactSpace (X k) := by
  let e := Infinite.natEmbedding I
  let g : I → ℝ := Function.extend e (fun n ↦ (n : ℝ)) (fun _ ↦ 0)
  let f : X k → ℝ := fun x ↦ (val k x).getLast?.elim 0 g
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro V _ x hx
    refine ⟨range e, (mk_range_le (f := e)).trans_lt (by rw [mk_nat]; exact Branch.bound k x), ?_⟩
    rintro y (rfl | ⟨i, hi, hiy⟩)
    · exact hx
    have he : f y = f x := by
      obtain ⟨l, hl⟩ := hiy
      unfold f
      rw [← hl, List.getLast?_append_cons]
      cases h : val k x with
      | nil =>
          exact Function.extend_apply' (f := e) (fun n ↦ (n : ℝ)) (fun _ ↦ 0) i hi
      | cons j t => rw [← List.singleton_append, List.getLast?_append_of_ne_nil _ (by simp)]
    exact show f y ∈ V from he.symm ▸ (show f x ∈ V from hx)
  intro hp
  obtain ⟨a, ha⟩ := (hp.bddAbove_and_bddBelow_range ⟨f, hf⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt a
  exact hn.not_ge (ha ⟨pt k [e n],
    e.injective.extend_apply (fun m ↦ (m : ℝ)) (fun _ ↦ 0) n⟩)

end TopologyByExample.Spaces.BranchCard

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CozeroComplements
section _Consolidated_006

/-!
# Cozero complements and separation by zero sets

The separation of disjoint cozero sets by disjoint zero sets is stronger than
the disjoint-closures condition used in the definition of `FSpace`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

open ZeroSets

/-- A cozero set has a complementary zero set. -/
def IsCozero {X : Type*} [TopologicalSpace X] (U : Set X) : Prop := IsZeroSet Uᶜ

/-- Each cozero set admits a disjoint cozero set with dense union. -/
class CozeroComplementedSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Existence of a cozero complement. -/
  out : ∀ U : Set X, IsCozero U → ∃ V : Set X, IsCozero V ∧ Disjoint U V ∧ Dense (U ∪ V)

/-- Cozero sets have open closures. -/
class BasicallyDisconnectedSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The closure of a cozero set is open. -/
  out : ∀ U : Set X, IsCozero U → IsOpen (closure U)

/-- Disjoint cozero sets can be enlarged to disjoint zero sets. -/
class ZeroSetFSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The separating zero sets. -/
  out : ∀ U V : Set X, IsCozero U → IsCozero V → Disjoint U V →
    ∃ A B : Set X, IsZeroSet A ∧ IsZeroSet B ∧ U ⊆ A ∧ V ⊆ B ∧ Disjoint A B

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {U V : Set X}

/-- Cozero sets are open. -/
theorem IsCozero.isOpen (h : IsCozero U) : IsOpen U :=
  isClosed_compl_iff.mp (IsZeroSet.isClosed h)

/-- Continuous inverse images preserve cozero sets. -/
theorem IsCozero.preimage (h : IsCozero U) {f : Y → X} (hf : Continuous f) :
    IsCozero (f ⁻¹' U) :=
  IsZeroSet.preimage hf h

private theorem cozero_map (e : X ≃ₜ Y) [CozeroComplementedSpace X] :
    CozeroComplementedSpace Y := by
  constructor
  intro U hU
  obtain ⟨V, hV, hd, h⟩ := CozeroComplementedSpace.out _ (hU.preimage e.continuous)
  refine ⟨e.symm ⁻¹' V, hV.preimage e.symm.continuous, ?_, ?_⟩
  · exact disjoint_left.mpr fun {y} hy hy' ↦ disjoint_left.mp hd
      (show e.symm y ∈ e ⁻¹' U by simpa using hy) hy'
  · rw [dense_iff_closure_eq] at h ⊢
    have he : e.symm ⁻¹' (e ⁻¹' U) = U := by ext; simp
    have h' := congrArg (fun s ↦ e.symm ⁻¹' s) h
    simpa only [e.symm.preimage_closure, preimage_union, he, preimage_univ] using h'

/-- Being cozero complemented is invariant under homeomorphisms. -/
theorem Homeomorph.cozeroComplementedSpace_iff (e : X ≃ₜ Y) :
    CozeroComplementedSpace X ↔ CozeroComplementedSpace Y :=
  ⟨fun _ ↦ cozero_map e, fun _ ↦ cozero_map e.symm⟩

private theorem basically_map (e : X ≃ₜ Y) [BasicallyDisconnectedSpace X] :
    BasicallyDisconnectedSpace Y := by
  constructor
  intro U hU
  have h := BasicallyDisconnectedSpace.out _ (hU.preimage e.continuous)
  rw [← e.preimage_closure] at h
  simpa using h.preimage e.symm.continuous

/-- Basic disconnectedness is invariant under homeomorphisms. -/
theorem Homeomorph.basicallyDisconnectedSpace_iff (e : X ≃ₜ Y) :
    BasicallyDisconnectedSpace X ↔ BasicallyDisconnectedSpace Y :=
  ⟨fun _ ↦ basically_map e, fun _ ↦ basically_map e.symm⟩

private theorem zeroSetF_map (e : X ≃ₜ Y) [ZeroSetFSpace X] : ZeroSetFSpace Y := by
  constructor
  intro U V hU hV hd
  obtain ⟨A, B, hA, hB, ha, hb, hd'⟩ := ZeroSetFSpace.out _ _ (hU.preimage e.continuous)
    (hV.preimage e.continuous) (hd.preimage e)
  refine ⟨_, _, hA.preimage e.symm.continuous, hB.preimage e.symm.continuous,
    ?_, ?_, hd'.preimage e.symm⟩
  · exact fun y hy ↦ ha (show e.symm y ∈ e ⁻¹' U by simpa using hy)
  · exact fun y hy ↦ hb (show e.symm y ∈ e ⁻¹' V by simpa using hy)

/-- Separation of cozero sets by zero sets is invariant under homeomorphisms. -/
theorem Homeomorph.zeroSetFSpace_iff (e : X ≃ₜ Y) : ZeroSetFSpace X ↔ ZeroSetFSpace Y :=
  ⟨fun _ ↦ zeroSetF_map e, fun _ ↦ zeroSetF_map e.symm⟩

private theorem clopen_zero (h : IsClopen U) : IsZeroSet U := by
  classical
  refine ⟨Uᶜ.indicator (fun _ ↦ 1), h.compl.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ U <;> simp [hx]

/-- The closure of a cozero set is clopen under basic disconnectedness. -/
theorem IsCozero.isClopen_closure [BasicallyDisconnectedSpace X] (h : IsCozero U) :
    IsClopen (closure U) :=
  ⟨isClosed_closure, BasicallyDisconnectedSpace.out _ h⟩

/-- The exterior of a cozero set supplies a cozero complement. -/
theorem basicallyDisconnected_cozeroComplemented [BasicallyDisconnectedSpace X] :
    CozeroComplementedSpace X := by
  constructor
  intro U hU
  refine ⟨(closure U)ᶜ, ?_, disjoint_compl_right.mono_left subset_closure, ?_⟩
  · unfold IsCozero
    rw [compl_compl]
    exact clopen_zero hU.isClopen_closure
  · intro x
    rw [closure_union]
    exact (em (x ∈ closure U)).imp_right fun hx ↦ subset_closure hx

/-- The closure of one cozero set and its complement separate disjoint cozero sets. -/
theorem basicallyDisconnected_zeroSetF [BasicallyDisconnectedSpace X] : ZeroSetFSpace X := by
  constructor
  intro U V hU hV hd
  refine ⟨closure U, (closure U)ᶜ, clopen_zero hU.isClopen_closure,
    clopen_zero hU.isClopen_closure.compl, subset_closure, ?_, disjoint_compl_right⟩
  intro x hx h
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp h _ hV.isOpen hx
  exact disjoint_left.mp hd hy' hy

private theorem cozero_ne (f : C(X, ℝ)) : IsCozero {x | f x ≠ 0} := by
  refine ⟨f, f.continuous, ?_⟩
  ext x
  simp

/-- Zero sets are closed, so disjoint separating zero sets contain disjoint closures. -/
theorem zeroSetF_fSpace [ZeroSetFSpace X] : FSpace X := by
  constructor
  intro f g hd
  obtain ⟨A, B, hA, hB, ha, hb, hd'⟩ := ZeroSetFSpace.out _ _ (cozero_ne f) (cozero_ne g) hd
  exact hd'.mono (closure_minimal ha hA.isClosed) (closure_minimal hb hB.isClosed)

private theorem cozero_repr (h : IsCozero U) : ∃ f : C(X, ℝ), {x | f x ≠ 0} = U := by
  obtain ⟨f, hf, he⟩ := h
  refine ⟨⟨f, hf⟩, ?_⟩
  change (f ⁻¹' {0})ᶜ = _
  rw [he, compl_compl]

/-- Disjoint closures and cozero complements together imply basic disconnectedness. -/
theorem fSpace_cozeroComplemented_basicallyDisconnected [FSpace X] [CozeroComplementedSpace X] :
    BasicallyDisconnectedSpace X := by
  constructor
  intro U hU
  obtain ⟨V, hV, hd, h⟩ := CozeroComplementedSpace.out _ hU
  obtain ⟨f, hu⟩ := cozero_repr hU
  obtain ⟨g, hv⟩ := cozero_repr hV
  have hdisj := FSpace.out f g
  rw [hu, hv] at hdisj
  have hcl : closure U = (closure V)ᶜ := by
    ext x
    refine ⟨fun hx ↦ disjoint_left.mp (hdisj hd) hx, fun hx ↦ ?_⟩
    have hmem := h x
    rw [closure_union] at hmem
    exact hmem.resolve_right hx
  rw [hcl]
  exact isClosed_closure.isOpen_compl

/-- Cozero sets are open, so extremal disconnectedness implies basic disconnectedness. -/
theorem extremallyDisconnected_basicallyDisconnected [ExtremallyDisconnected X] :
    BasicallyDisconnectedSpace X :=
  ⟨fun _ h ↦ ExtremallyDisconnected.open_closure _ h.isOpen⟩

/-- In a P-space all zero sets are open. -/
theorem pSpace_basicallyDisconnected [PSpace X] : BasicallyDisconnectedSpace X := by
  constructor
  intro U hU
  have hu := hU.isOpen
  obtain ⟨f, hf, h⟩ := hU
  have ho : IsOpen Uᶜ := h ▸ isOpen_of_isGδ (isClosed_singleton.isGδ.preimage hf)
  rw [(isOpen_compl_iff.mp ho).closure_eq]
  exact hu

/-- On a strongly connected space a cozero set is empty or the entire space. -/
theorem stronglyConnected_basicallyDisconnected [StronglyConnectedSpace X] :
    BasicallyDisconnectedSpace X := by
  constructor
  intro U hU
  rcases U.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · simp
  obtain ⟨f, hf, h⟩ := hU
  have hu : U = univ := by
    apply eq_univ_of_forall
    intro y
    by_contra hy
    have hy' : y ∈ f ⁻¹' {0} := h.symm ▸ hy
    exact (show x ∈ Uᶜ from h ▸ (show x ∈ f ⁻¹' {0} from
      (StronglyConnectedSpace.apply_eq_apply ⟨f, hf⟩ x y).trans hy')) hx
  simp [hu]

/-- In a normal space disjoint closures can be enlarged to disjoint zero sets. -/
theorem normal_fSpace_zeroSetF [NormalSpace X] [FSpace X] : ZeroSetFSpace X := by
  constructor
  intro U V hU hV hd
  obtain ⟨f, rfl⟩ := cozero_repr hU
  obtain ⟨g, rfl⟩ := cozero_repr hV
  obtain ⟨k, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
    isClosed_closure (FSpace.out f g hd)
  refine ⟨_, _, ⟨k, k.continuous, rfl⟩, ⟨fun x ↦ k x - 1, k.continuous.sub continuous_const, rfl⟩,
    fun _ hx ↦ h0 (subset_closure hx), fun _ hx ↦ sub_eq_zero.mpr (h1 (subset_closure hx)), ?_⟩
  exact disjoint_left.mpr fun {x} (hx : k x = 0) (hy : k x - 1 = 0) ↦
    zero_ne_one (hx.symm.trans (sub_eq_zero.mp hy))

private theorem zero_fibre_pi {ι : Type*} [Countable ι] (f : ι → C(X, ℝ)) :
    IsZeroSet {x | ∀ i, f i x = 0} := by
  let _ : MetricSpace (ι → ℝ) := TopologicalSpace.metrizableSpaceMetric (ι → ℝ)
  refine ⟨fun x ↦ dist (fun i ↦ f i x) 0,
    (continuous_pi fun i ↦ (f i).continuous).dist continuous_const, ?_⟩
  ext x
  simp [funext_iff]

/-- In a perfectly normal space every closed set is a zero set. -/
theorem isZeroSet_of_closed_perfectlyNormal [PerfectlyNormalSpace X] (h : IsClosed U) :
    IsZeroSet U := by
  obtain ⟨W, ho, he⟩ := h.isGδ.eq_iInter_nat
  have hex (n : ℕ) : ∃ f : C(X, ℝ), EqOn f 0 U ∧ EqOn f 1 (W n)ᶜ := by
    have hs : U ⊆ W n := he.symm ▸ iInter_subset W n
    obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed h
      (ho n).isClosed_compl (disjoint_compl_right.mono_left hs)
    exact ⟨f, h0, h1⟩
  choose f hf hg using hex
  have hu : U = {x | ∀ n, f n x = 0} := by
    ext x
    refine ⟨fun hx n ↦ hf n hx, fun hx ↦ ?_⟩
    rw [he]
    refine mem_iInter.mpr fun n ↦ ?_
    by_contra hn
    exact zero_ne_one ((hx n).symm.trans (hg n hn))
  rw [hu]
  exact zero_fibre_pi f

/-- The exterior of a cozero set in a perfectly normal space is itself cozero. -/
theorem perfectlyNormal_cozeroComplemented [PerfectlyNormalSpace X] :
    CozeroComplementedSpace X := by
  constructor
  intro U _
  refine ⟨(closure U)ᶜ, ?_, disjoint_compl_right.mono_left subset_closure, ?_⟩
  · unfold IsCozero
    rw [compl_compl]
    exact isZeroSet_of_closed_perfectlyNormal isClosed_closure
  · intro x
    rw [closure_union]
    exact (em (x ∈ closure U)).imp_right fun hx ↦ subset_closure hx

/-- Countable unions of cozero sets are cozero. -/
theorem isCozero_sUnion {S : Set (Set X)} (hc : S.Countable) (h : ∀ s ∈ S, IsCozero s) :
    IsCozero (⋃₀ S) := by
  have := hc.to_subtype
  choose f hf using fun s : S ↦ cozero_repr (h _ s.property)
  have he : (⋃₀ S)ᶜ = {x | ∀ s : S, f s x = 0} := by
    ext x
    simp only [mem_compl_iff, mem_sUnion, not_exists, not_and, mem_ofPred_eq]
    have hh (s : S) : f s x = 0 ↔ x ∉ s.val := by
      have h' : f s x ≠ 0 ↔ x ∈ s.val := Set.ext_iff.mp (hf s) x
      exact (not_not.symm.trans (not_congr h'))
    simp only [hh, Subtype.forall]
  unfold IsCozero
  rw [he]
  exact zero_fibre_pi f

/-- A maximal disjoint family of nonempty cozero sets outside a prescribed cozero set
is countable and its union forms a cozero complement. -/
theorem completelyRegular_ccc_cozeroComplemented [CompletelyRegularSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CozeroComplementedSpace X := by
  classical
  constructor
  intro U _
  let good : Set (Set X) := {V | IsCozero V ∧ V.Nonempty ∧ Disjoint U V}
  obtain ⟨S, ⟨hs, hd⟩, hm⟩ :=
    zorn_subset {S : Set (Set X) | S ⊆ good ∧ S.PairwiseDisjoint id} fun c hc ht ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
      intro A ha B hb hne
      obtain ⟨s, hsc, has⟩ := mem_sUnion.mp ha
      obtain ⟨t, htc, hbt⟩ := mem_sUnion.mp hb
      rcases ht.total hsc htc with h | h
      · exact (hc htc).2 (h has) hbt hne
      · exact (hc hsc).2 has (h hbt) hne
  have hcount := hccc S (fun _ h ↦ ⟨(hs h).1.isOpen, (hs h).2.1⟩) hd
  refine ⟨⋃₀ S, isCozero_sUnion hcount (fun _ h ↦ (hs h).1),
    disjoint_sUnion_right.mpr (fun _ h ↦ (hs h).2.2), fun x ↦ ?_⟩
  by_contra hx
  obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular x _ isClosed_closure hx
  let k : C(X, ℝ) := ⟨fun y ↦ (f y : ℝ) - 1,
    (continuous_subtypeVal.comp hf).sub continuous_const⟩
  let V := {y | k y ≠ 0}
  have hxV : x ∈ V := by simp [V, k, h0]
  have hdisj : Disjoint (U ∪ ⋃₀ S) V := by
    refine disjoint_left.mpr fun {y} hy hyV ↦ hyV ?_
    have he : f y = 1 := h1 (subset_closure hy)
    simp [k, he]
  have hadd : insert V S ⊆ good ∧ (insert V S).PairwiseDisjoint id := by
    refine ⟨insert_subset ⟨cozero_ne k, ⟨x, hxV⟩, hdisj.mono_left subset_union_left⟩ hs, ?_⟩
    rw [pairwiseDisjoint_insert]
    exact ⟨hd, fun W hW _ ↦ hdisj.symm.mono_right
      ((subset_sUnion_of_mem hW).trans subset_union_right)⟩
  have hv : V ∈ S := hm hadd (subset_insert V S) (mem_insert V S)
  exact hx (subset_closure (Or.inr (mem_sUnion.mpr ⟨V, hv, hxV⟩)))

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CozeroTransfers
section _Consolidated_007

/-!
# Cozero complements in sums and products

An open summand inherits complements by restriction. For a product with a
separable factor, project a complement along that factor by taking countably
many sections through a dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CozeroComplementedSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem left [CozeroComplementedSpace (X ⊕ Y)] : CozeroComplementedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨f, hf, he⟩ := hu
  let g : X ⊕ Y → ℝ := Sum.elim f (fun _ ↦ 0)
  have cg : Continuous g := hf.sumElim continuous_const
  let W := {z | g z ≠ 0}
  have hw : IsCozero W := ⟨g, cg, by ext; simp [W]⟩
  have hwu : Sum.inl ⁻¹' W = U := by
    ext x
    have hx : f x = 0 ↔ x ∉ U := Set.ext_iff.mp he x
    exact (not_congr hx).trans not_not
  obtain ⟨V, hv, hd, hc⟩ := out _ hw
  refine ⟨_, hv.preimage continuous_inl, ?_, ?_⟩
  · rw [← hwu]
    exact hd.preimage _
  · rw [← hwu, ← preimage_union]
    exact fun x ↦ isOpenMap_inl.preimage_closure_subset_closure_preimage (hc (.inl x))

private theorem join {U : Set X} {V : Set Y} (hu : IsCozero U) (hv : IsCozero V) :
    IsCozero {p : X ⊕ Y | Sum.elim (· ∈ U) (· ∈ V) p} := by
  obtain ⟨f, hf, he⟩ := hu
  obtain ⟨g, hg, he'⟩ := hv
  refine ⟨Sum.elim f g, hf.sumElim hg, ?_⟩
  ext (x | y)
  · exact Set.ext_iff.mp he x
  · exact Set.ext_iff.mp he' y

/-- Cozero complements can be chosen separately on each summand. -/
theorem sum_iff :
    CozeroComplementedSpace (X ⊕ Y) ↔ CozeroComplementedSpace X ∧ CozeroComplementedSpace Y := by
  constructor
  · intro h
    have := (Homeomorph.cozeroComplementedSpace_iff (_root_.Homeomorph.sumComm X Y)).mp h
    exact ⟨left (Y := Y), left (Y := X)⟩
  · rintro ⟨hl, hr⟩
    refine ⟨fun U hu ↦ ?_⟩
    obtain ⟨A, ha, da, ca⟩ := hl.out _ (hu.preimage continuous_inl)
    obtain ⟨B, hb, db, cb⟩ := hr.out _ (hu.preimage continuous_inr)
    refine ⟨_, join ha hb, ?_, ?_⟩
    · apply disjoint_left.mpr
      rintro (x | y)
      · exact fun h k ↦ disjoint_left.mp da h k
      · exact fun h k ↦ disjoint_left.mp db h k
    · rintro (x | y)
      · exact continuous_inl.closure_preimage_subset _ (ca x)
      · exact continuous_inr.closure_preimage_subset _ (cb y)

/-- Project a cozero set along a nonempty separable factor by taking countably many sections. -/
theorem projection [Nonempty Y] [SeparableSpace Y] {V : Set (X × Y)} (hv : IsCozero V) :
    IsCozero (Prod.fst '' V) := by
  let F : ℕ → Set X := fun n ↦ (fun x ↦ (x, denseSeq Y n)) ⁻¹' V
  have he : Prod.fst '' V = ⋃₀ range F := by
    ext x
    constructor
    · rintro ⟨⟨x, y⟩, hp, rfl⟩
      obtain ⟨n, hn⟩ := (denseRange_denseSeq Y).exists_mem_open
        (hv.isOpen.preimage (continuous_const.prodMk continuous_id)) ⟨y, hp⟩
      exact mem_sUnion.mpr ⟨_, mem_range_self n, hn⟩
    · rintro ⟨_, ⟨n, rfl⟩, hn⟩
      exact ⟨(_, denseSeq Y n), hn, rfl⟩
  rw [he]
  refine isCozero_sUnion (countable_range F) ?_
  rintro _ ⟨n, rfl⟩
  exact hv.preimage (continuous_id.prodMk continuous_const)

/-- A cozero complement on the product projects to one on the first factor. -/
theorem fst [Nonempty Y] [SeparableSpace Y] (h : CozeroComplementedSpace (X × Y)) :
    CozeroComplementedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (hu.preimage continuous_fst)
  refine ⟨_, projection hv, ?_, dense_iff_inter_open.mpr ?_⟩
  · apply disjoint_left.mpr
    rintro _ hx ⟨p, hp, rfl⟩
    exact disjoint_left.mp hd hx hp
  · rintro W hw ⟨x, hx⟩
    obtain ⟨y⟩ := ‹Nonempty Y›
    obtain ⟨p, hp, h'⟩ := hc.inter_open_nonempty _ (hw.preimage continuous_fst) ⟨(x, y), hx⟩
    exact ⟨p.1, hp, h'.imp_right fun hv ↦ ⟨p, hv, rfl⟩⟩

/-- The same argument applies to the second projection. -/
theorem snd [Nonempty X] [SeparableSpace X] (h : CozeroComplementedSpace (X × Y)) :
    CozeroComplementedSpace Y :=
  fst ((Homeomorph.cozeroComplementedSpace_iff (_root_.Homeomorph.prodComm X Y)).mp h)

end TopologyByExample.CozeroComplementedSpace

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.DenseApex
section _Consolidated_008

/-!
# Open copies of the labelled tree

A closed discrete subset of a space without isolated points has empty
interior. Thus if the extension keeps closed nowhere dense sets closed,
an uncountable closed discrete subspace still obstructs Lindelöfness.

For the tree, the sets of points of depth at least n are open and dense
with empty intersection. Their images retain these properties when the
tree is a dense open subspace. The subtrees of the children of the root
are pairwise disjoint, giving a lower bound on the size of any basis.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Apex

variable {Y : Type} [TopologicalSpace Y]

section Core

variable {X : Type} [TopologicalSpace X] (f : X → Y) (hf : Function.Injective f)
  (hd : ∀ x : X, ¬IsOpen ({x} : Set X))
  (hi : ∀ A : Set X, IsClosed A → interior A = ∅ → IsClosed (f '' A))
  (hs : ∃ D : Set X, IsClosed D ∧ DiscreteTopology D ∧ Uncountable D)

include hf hd hi hs

/-- The closed discrete subspace remains closed and discrete in the extension. -/
theorem notLindelof : ¬LindelofSpace Y := by
  obtain ⟨D, hc, hD, hu⟩ := hs
  have he : interior D = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ hd x ?_
    obtain ⟨U, ho, he⟩ := discreteTopology_subtype_iff'.mp hD x (interior_subset hx)
    have hxU : x ∈ U := (show x ∈ U ∩ D by rw [he]; exact rfl).1
    have he' : U ∩ interior D = {x} :=
      Subset.antisymm ((inter_subset_inter_right _ interior_subset).trans he.subset)
        (singleton_subset_iff.mpr ⟨hxU, hx⟩)
    exact he' ▸ ho.inter isOpen_interior
  have : DiscreteTopology (f '' D) := by
    rw [discreteTopology_subtype_iff']
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨U, ho, heq⟩ := discreteTopology_subtype_iff'.mp hD x hx
    have hU : x ∈ U := (show x ∈ U ∩ D by rw [heq]; exact rfl).1
    have hclosed := hi (D ∩ Uᶜ) (hc.inter ho.isClosed_compl)
      (subset_empty_iff.mp ((interior_mono inter_subset_left).trans he.subset))
    refine ⟨_, hclosed.isOpen_compl, Subset.antisymm ?_ ?_⟩
    · rintro _ ⟨hn, y, hy, rfl⟩
      have hyU : y ∈ U := by_contra fun h ↦ hn ⟨y, ⟨hy, h⟩, rfl⟩
      exact congrArg f (show y = x from heq.subset ⟨hyU, hy⟩)
    · refine singleton_subset_iff.mpr ⟨?_, x, hx, rfl⟩
      rintro ⟨y, ⟨_, hn⟩, hy⟩
      exact hn (hf hy ▸ hU)
  have : Uncountable (f '' D) := by
    rw [← aleph0_lt_mk_iff, mk_image_eq hf]
    exact aleph0_lt_mk_iff.mpr hu
  exact CountableClosed.notLindelof _ (hi D hc he)

/-- In particular the extension is not hereditarily Lindelöf. -/
theorem notHereditarilyLindelof : ¬HereditarilyLindelofSpace Y :=
  fun _ ↦ notLindelof f hf hd hi hs inferInstance

end Core

section Tree

open Spaces.Branch Spaces.BranchCard

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

variable (f : X k → Y) (hf : IsOpenEmbedding f)
include hf

/-- The images of the sets of vertices of depth at least n are open and dense,
but no point belongs to every image. -/
theorem meagre (hr : DenseRange f) : IsMeagre (Set.univ : Set Y) := by
  let U := fun n : ℕ ↦ {x : X k | n ≤ (val k x).length}
  have ho (n : ℕ) : IsOpen (U n) := by
    intro x hx
    exact ⟨∅, empty_lt k x, fun _ hy ↦ le_trans hx (basic_suffix k hy).length_le⟩
  have hd (n : ℕ) : Dense (U n) := by
    induction n with
    | zero => exact fun x ↦ subset_closure (Nat.zero_le _)
    | succ n ih =>
      rw [dense_iff_inter_open]
      intro V hv hn
      obtain ⟨x, hx, hxu⟩ := ih.inter_open_nonempty V hv hn
      obtain ⟨S, hs, hsub⟩ := hv x hx
      have hs' : S ≠ Set.univ := by
        rintro rfl
        rw [mk_univ] at hs
        exact hs.not_ge (Spaces.BranchCard.bound _)
      obtain ⟨i, hi⟩ := nonempty_compl.mpr hs'
      exact ⟨pt k (i :: val k x), hsub (Or.inr ⟨i, hi, List.suffix_refl _⟩),
        Nat.succ_le_succ hxu⟩
  have hres : (⋂ n, f '' U n) ∈ residual Y :=
    countable_iInter_mem.mpr fun n ↦
      residual_of_dense_open (hf.isOpenMap _ (ho n)) (hr.dense_image hf.continuous (hd n))
  refine Filter.mem_of_superset hres fun y hy ↦ ?_
  obtain ⟨x, _, rfl⟩ := mem_iInter.mp hy 0
  obtain ⟨z, hz, he⟩ := mem_iInter.mp hy ((val k x).length + 1)
  have hzx := hf.injective he
  subst z
  exact (Nat.not_succ_le_self _ hz).elim

/-- A Baire space cannot contain a nonempty open copy of the meagre tree. -/
theorem notBaire : ¬BaireSpace Y := by
  intro h
  have : BaireSpace (X k) := hf.baireSpace
  exact not_isMeagre_of_isOpen isOpen_univ ⟨pt k [], trivial⟩
    (meagre id IsOpenEmbedding.id denseRange_id)

private theorem subtrees :
    ∃ U : I → Set Y, (∀ i, IsOpen (U i) ∧ (U i).Nonempty) ∧
      ∀ i j, (U i ∩ U j).Nonempty → i = j := by
  refine ⟨fun i ↦ f '' basic k (pt k [i]) ∅, fun i ↦ ?_, ?_⟩
  · exact ⟨hf.isOpenMap _ (basic_open k _ _ (empty_lt k _)),
      ⟨_, _, mem_basic k _ _, rfl⟩⟩
  rintro i j ⟨_, ⟨x, hx, rfl⟩, y, hy, he⟩
  have hxy := hf.injective he
  subst y
  have h := List.suffix_of_suffix_length_le (basic_suffix k hx) (basic_suffix k hy) le_rfl
  exact (List.cons.inj (h.eq_of_length rfl)).1

/-- The subtrees rooted at the children of the root violate the countable chain condition. -/
theorem notCCC :
    ¬(∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  intro hc
  obtain ⟨U, hu, hd⟩ := subtrees f hf
  have hi : Function.Injective U := by
    intro i j he
    apply hd i j
    rw [he, inter_self]
    exact (hu j).2
  have hs : (range U).Countable := by
    apply hc
    · rintro _ ⟨i, rfl⟩
      exact hu i
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact disjoint_left.mpr fun x hx hy ↦ h (congrArg U (hd i j ⟨x, hx, hy⟩))
  have hle := mk_le_aleph0_iff.mpr hs.to_subtype
  rw [mk_range_eq U hi] at hle
  exact (large []).not_ge ((Spaces.BranchCard.bound []).trans hle)

/-- A basis must provide a distinct member inside each subtree. -/
theorem notWeight (habove : 𝔠 < #I) : ¬WeightAtMostContinuum Y := by
  rintro ⟨B, hb, hB⟩
  obtain ⟨U, hu, hd⟩ := subtrees f hf
  choose x hx using fun i ↦ (hu i).2
  choose V hv hxv hs using fun i ↦ hb.exists_subset_of_mem_open (hx i) (hu i).1
  refine habove.not_ge ((mk_le_of_injective (f := fun i ↦ (⟨V i, hv i⟩ : B)) ?_).trans hB)
  intro i j he
  have he' : V i = V j := congrArg Subtype.val he
  exact hd i j ⟨x i, hx i, hs j (he' ▸ hxv i)⟩

end Tree

end TopologyByExample.Apex

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.Develop
section _Consolidated_009

/-!
# Developments and symmetric neighbourhood systems

Use a sequence of symmetric relations as the balls of a symmetric distance.
For a decreasing sequence the first failed relation, at index n, corresponds
to distance 1/(n+1). For neighbourhood bases one may first take successive
finite intersections. A development is recorded by choosing one cover
member at each point at each level, which can only shrink the stars.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
namespace TopologyByExample.Develop

/-- Neighbourhood bases coming from symmetric relations on a T₁ space. -/
class Semi (X : Type*) [TopologicalSpace X] : Prop where
  /-- Separation and a symmetric local base. -/
  out : T1Space X ∧ ∃ B : ℕ → X → Set X, (∀ n x y, y ∈ B n x → x ∈ B n y) ∧
    ∀ x, (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ B n x)

/-- Decreasing symmetric balls testing openness. -/
class Symmetrizable (X : Type*) [TopologicalSpace X] : Prop where
  /-- A symmetric system with intersection the diagonal. -/
  out : ∃ B : ℕ → X → Set X, (∀ n x, x ∈ B n x) ∧ (∀ n x y, y ∈ B n x → x ∈ B n y) ∧
    (∀ x, Antitone fun n ↦ B n x) ∧ (∀ x y, (∀ n, y ∈ B n x) → x = y) ∧
    ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B n x ⊆ U

/-- A development by open covers indexed by their chosen centres. -/
class Developable (X : Type*) [TopologicalSpace X] : Prop where
  /-- Each point has an assigned open set at each level and the stars refine neighbourhoods. -/
  out : ∃ V : ℕ → X → Set X, (∀ n x, IsOpen (V n x) ∧ x ∈ V n x) ∧
    ∀ x U, U ∈ 𝓝 x → ∃ n, ∀ y, x ∈ V n y → V n y ⊆ U

/-- A regular Hausdorff developable space. -/
class Moore (X : Type*) [TopologicalSpace X] : Prop where
  /-- The defining conditions. -/
  out : (RegularSpace X ∧ T2Space X) ∧ Developable X

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Semimetrizability is hereditary. -/
theorem semi_embedding [Semi Y] {f : X → Y} (hf : IsEmbedding f) : Semi X := by
  obtain ⟨h, B, hs, hb⟩ := Semi.out (X := Y)
  refine ⟨hf.t1Space, fun n x ↦ f ⁻¹' B n (f x), fun n x y ↦ hs n (f x) (f y), ?_⟩
  intro x
  rw [hf.isInducing.nhds_eq_comap]
  exact (hb _).comap _

/-- Semimetrizability is invariant under homeomorphisms. -/
theorem semi_iff (e : X ≃ₜ Y) : Semi X ↔ Semi Y :=
  ⟨fun _ ↦ semi_embedding e.symm.isEmbedding, fun _ ↦ semi_embedding e.isEmbedding⟩

private theorem symm_map (e : X ≃ₜ Y) (h : Symmetrizable Y) : Symmetrizable X := by
  obtain ⟨B, hr, hs, ha, hd, ho⟩ := h.out
  refine ⟨fun n x ↦ e ⁻¹' B n (e x), fun n x ↦ hr n _, fun n x y ↦ hs n _ _,
    fun x _ _ h ↦ preimage_mono (ha _ h), fun x y h ↦ e.injective (hd _ _ h), ?_⟩
  intro U
  rw [← e.isOpen_image, ho]
  constructor
  · intro hu x hx
    obtain ⟨n, hn⟩ := hu _ (mem_image_of_mem e hx)
    exact ⟨n, fun _ hy ↦ (e.injective.mem_set_image).mp (hn hy)⟩
  · rintro hu _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := hu x hx
    refine ⟨n, ?_⟩
    intro y hy
    obtain ⟨z, rfl⟩ := e.surjective y
    exact mem_image_of_mem e (hn hy)

/-- Symmetrizability is invariant under homeomorphisms. -/
theorem symm_iff (e : X ≃ₜ Y) : Symmetrizable X ↔ Symmetrizable Y :=
  ⟨symm_map e.symm, symm_map e⟩

/-- Developability is hereditary. -/
theorem embedding [Developable Y] {f : X → Y} (hf : IsEmbedding f) : Developable X := by
  obtain ⟨V, ho, hb⟩ := Developable.out (X := Y)
  refine ⟨fun n x ↦ f ⁻¹' V n (f x), fun n x ↦
    ⟨(ho n _).1.preimage hf.continuous, (ho n _).2⟩, ?_⟩
  intro x U hu
  rw [hf.isInducing.nhds_eq_comap] at hu
  obtain ⟨W, hw, hwu⟩ := hu
  obtain ⟨n, hn⟩ := hb (f x) W hw
  exact ⟨n, fun y hy ↦ (preimage_mono (hn (f y) hy)).trans hwu⟩

/-- Developability is invariant under homeomorphisms. -/
theorem dev_iff (e : X ≃ₜ Y) : Developable X ↔ Developable Y :=
  ⟨fun _ ↦ embedding e.symm.isEmbedding, fun _ ↦ embedding e.isEmbedding⟩

/-- The Moore property is invariant under homeomorphisms. -/
theorem moore_iff (e : X ≃ₜ Y) : Moore X ↔ Moore Y := by
  exact ⟨fun h ↦ ⟨(PropertyCombinations.RegularHausdorff.invariant e).mp h.out.1,
    (dev_iff e).mp h.out.2⟩, fun h ↦ ⟨(PropertyCombinations.RegularHausdorff.invariant e).mpr
      h.out.1, (dev_iff e).mpr h.out.2⟩⟩

/-- The two defining conditions of Moore spaces. -/
theorem moore (h : RegularSpace X ∧ T2Space X) [Developable X] : Moore X :=
  ⟨h, inferInstance⟩

/-- A Moore space is regular Hausdorff. -/
theorem regular [h : Moore X] : RegularSpace X ∧ T2Space X := h.out.1

/-- A Moore space has a development. -/
theorem developable [h : Moore X] : Developable X := h.out.2

/-- Stars give a symmetric neighbourhood basis. -/
theorem stars [Developable X] : ∃ B : ℕ → X → Set X, (∀ n x y, y ∈ B n x → x ∈ B n y) ∧
    ∀ x, (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ B n x) := by
  obtain ⟨V, ho, hb⟩ := Developable.out (X := X)
  refine ⟨fun n x ↦ {z | ∃ y, x ∈ V n y ∧ z ∈ V n y}, ?_, ?_⟩
  · rintro n x z ⟨y, hx, hz⟩
    exact ⟨y, hz, hx⟩
  · intro x
    apply hasBasis_iff.mpr
    intro U
    constructor
    · intro hu
      obtain ⟨n, hn⟩ := hb x U hu
      exact ⟨n, trivial, fun _ ⟨y, hy, hz⟩ ↦ hn y hy hz⟩
    · rintro ⟨n, -, hn⟩
      exact mem_of_superset ((ho n x).1.mem_nhds (ho n x).2)
        fun _ hz ↦ hn ⟨x, (ho n x).2, hz⟩

/-- Every developable space is first countable. -/
theorem first [Developable X] : FirstCountableTopology X := by
  obtain ⟨_, _, hb⟩ := stars (X := X)
  exact ⟨fun x ↦ (hb x).isCountablyGenerated⟩

/-- Every T₁ developable space is semimetrizable. -/
theorem semi [Developable X] [T1Space X] : Semi X := ⟨inferInstance, stars⟩

/-- Semimetrizable spaces are first countable. -/
theorem semi_first [Semi X] : FirstCountableTopology X := by
  obtain ⟨_, _, _, hb⟩ := Semi.out (X := X)
  exact ⟨fun x ↦ (hb x).isCountablyGenerated⟩

/-- The usual distance formulation, without any triangle inequality. -/
def IsSymmetricDistance {Z : Type*} (d : Z → Z → ℝ) : Prop :=
  (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = d y x) ∧ (∀ x y, d x y = 0 ↔ x = y)

private theorem distance {Z : Type*} (B : ℕ → Z → Set Z) (hr : ∀ n x, x ∈ B n x)
    (hs : ∀ n x y, y ∈ B n x → x ∈ B n y)
    (ha : ∀ x, Antitone fun n ↦ B n x) (hd : ∀ x y, (∀ n, y ∈ B n x) → x = y) :
    ∃ d : Z → Z → ℝ, IsSymmetricDistance d ∧
      ∀ (n : ℕ) x y, d x y < 1 / (n + 1 : ℝ) ↔ y ∈ B n x := by
  classical
  have h (x y : Z) (hne : x ≠ y) : ∃ n, y ∉ B n x :=
    not_forall.mp (mt (hd x y) hne)
  let d (x y : Z) := if he : x = y then (0 : ℝ) else 1 / (Nat.find (h x y he) + 1 : ℝ)
  refine ⟨d, ⟨?_, ?_, ?_⟩, ?_⟩
  · intro x y
    unfold d
    split <;> positivity
  · intro x y
    by_cases he : x = y
    · rw [he]
    have heq : Nat.find (h x y he) = Nat.find (h y x (Ne.symm he)) :=
      le_antisymm (Nat.find_min' _ (mt (hs _ _ _) (Nat.find_spec (h y x (Ne.symm he)))))
        (Nat.find_min' _ (mt (hs _ _ _) (Nat.find_spec (h x y he))))
    simp only [d, dite_eq_right he, dite_eq_right (Ne.symm he), heq]
  · intro x y
    by_cases he : x = y
    · simp [d, he]
    · simp only [d, dite_eq_right he, iff_false_intro he]
      simp only [iff_false]
      positivity
  · intro n x y
    by_cases he : x = y
    · subst y
      simp only [d, dite_eq_left rfl, hr, iff_true]
      positivity
    unfold d
    rw [dite_eq_right he]
    constructor
    · intro ht
      by_contra hn
      exact ht.not_ge (one_div_le_one_div_of_le (by positivity)
        (by exact_mod_cast Nat.add_le_add_right (Nat.find_min' (h x y he) hn) 1))
    · intro hy
      have hk : n < Nat.find (h x y he) :=
        lt_of_not_ge fun hl ↦ Nat.find_spec (h x y he) (ha x hl hy)
      exact one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.add_lt_add_right hk 1)

omit [TopologicalSpace X] in
private theorem separated (d : X → X → ℝ) (h : IsSymmetricDistance d) (x y : X)
    (hd : ∀ n : ℕ, d x y < 1 / (n + 1 : ℝ)) : x = y := by
  apply (h.2.2 _ _).mp
  by_contra he
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt ((h.1 x y).lt_of_ne (Ne.symm he))
  exact hn.not_ge (hd n).le

/-- Equivalence with the symmetric distance test for openness. -/
theorem symmetrizable_distance : Symmetrizable X ↔ ∃ d : X → X → ℝ,
    IsSymmetricDistance d ∧ ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, {y | d x y < r} ⊆ U := by
  constructor
  · rintro ⟨B, hr, hs, ha, hd, ho⟩
    obtain ⟨d, h, he⟩ := distance B hr hs ha hd
    refine ⟨d, h, fun U ↦ ?_⟩
    rw [ho]
    constructor
    · intro hu x hx
      obtain ⟨n, hn⟩ := hu x hx
      exact ⟨1 / (n + 1 : ℝ), by positivity, fun y hy ↦ hn ((he n x y).mp hy)⟩
    · intro hu x hx
      obtain ⟨r, hr, hu⟩ := hu x hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      exact ⟨n, fun y hy ↦ hu (((he n x y).mpr hy).trans hn)⟩
  · rintro ⟨d, h, ho⟩
    refine ⟨fun n x ↦ {y | d x y < 1 / (n + 1 : ℝ)}, ?_, ?_, ?_, separated d h, ?_⟩
    · intro n x
      exact ((h.2.2 x x).mpr rfl).trans_lt (by positivity)
    · intro n x y hy
      exact (h.2.1 y x).trans_lt hy
    · intro x n m h y hy
      change d x y < 1 / (n + 1 : ℝ)
      change d x y < 1 / (m + 1 : ℝ) at hy
      exact lt_of_lt_of_le hy (one_div_le_one_div_of_le (by positivity)
        (by exact_mod_cast Nat.add_le_add_right h 1))
    · intro U
      rw [ho]
      constructor
      · intro hu x hx
        obtain ⟨r, hr, hu⟩ := hu x hx
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
        exact ⟨n, fun _ hy ↦ hu (lt_trans hy hn)⟩
      · intro hu x hx
        obtain ⟨n, hn⟩ := hu x hx
        exact ⟨1 / (n + 1 : ℝ), by positivity, hn⟩

/-- Equivalence with the symmetric distance formulation of semimetrizability. -/
theorem semi_distance : Semi X ↔ ∃ d : X → X → ℝ,
    IsSymmetricDistance d ∧ ∀ x, (𝓝 x).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦
      {y | d x y < r} := by
  constructor
  · rintro ⟨h, B, hs, hb⟩
    let R := fun n x ↦ {y | ∀ i ≤ n, y ∈ B i x}
    have hR (n : ℕ) (x : X) : R n x ∈ 𝓝 x := by
      refine mem_of_superset ((biInter_mem (finite_Iic n)).mpr
        (fun i _ ↦ (hb x).mem_of_mem (i := i) trivial)) ?_
      exact fun _ hy i hi ↦ mem_iInter₂.mp hy i hi
    have hd (x y) (hy : ∀ n, y ∈ R n x) : x = y := by
      by_contra hxy
      obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp (isOpen_compl_singleton.mem_nhds hxy)
      exact hn (hy n n le_rfl) rfl
    obtain ⟨d, hd, he⟩ := distance R (fun n x ↦ mem_of_mem_nhds (hR n x))
      (fun n x y hy i hi ↦ hs i _ _ (hy i hi))
      (fun x _ _ h _ hy i hi ↦ hy i (hi.trans h)) hd
    refine ⟨d, hd, fun x ↦ hasBasis_iff.mpr fun U ↦ ?_⟩
    constructor
    · intro hu
      obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp hu
      exact ⟨1 / (n + 1 : ℝ), by positivity, fun y hy ↦ hn ((he n x y).mp hy n le_rfl)⟩
    · rintro ⟨r, hr, hu⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      exact mem_of_superset (hR n x) fun y hy ↦ hu (((he n x y).mpr hy).trans hn)
  · rintro ⟨d, h, hb⟩
    refine ⟨?_, fun n x ↦ {y | d x y < 1 / (n + 1 : ℝ)},
      fun _ x y hy ↦ (h.2.1 y x).trans_lt hy, ?_⟩
    · constructor
      intro y
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro x hx
      exact (hb x).mem_iff.mpr ⟨d x y, (h.1 _ _).lt_of_ne
        (Ne.symm (mt (h.2.2 _ _).mp hx)), subset_compl_singleton_iff.mpr (lt_irrefl (d x y))⟩
    · intro x
      refine hasBasis_iff.mpr fun U ↦ ?_
      rw [(hb x).mem_iff]
      constructor
      · rintro ⟨r, hr, hu⟩
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
        exact ⟨n, trivial, fun _ hy ↦ hu (lt_trans hy hn)⟩
      · rintro ⟨n, -, hn⟩
        exact ⟨1 / (n + 1 : ℝ), by positivity, hn⟩


/-- A symmetric neighbourhood basis gives a symmetric test for openness. -/
theorem symm [Semi X] : Symmetrizable X := by
  obtain ⟨d, hd, hb⟩ := semi_distance.mp (inferInstance : Semi X)
  refine symmetrizable_distance.mpr ⟨d, hd, fun U ↦ ?_⟩
  simp only [isOpen_iff_mem_nhds, (hb _).mem_iff]

/-- Singletons are closed in a symmetrizable space. -/
theorem t1 [Symmetrizable X] : T1Space X := by
  obtain ⟨B, _, _, _, hd, ho⟩ := Symmetrizable.out (X := X)
  constructor
  intro y
  rw [← isOpen_compl_iff, ho]
  intro x hx
  obtain ⟨n, hn⟩ := not_forall.mp (mt (hd x y) hx)
  exact ⟨n, subset_compl_singleton_iff.mpr hn⟩

/-- Small pseudometric balls give a development. -/
theorem pseudometric [PseudoMetrizableSpace X] : Developable X := by
  let := pseudoMetrizableSpacePseudoMetric X
  refine ⟨fun n x ↦ Metric.ball x (1 / (n + 1 : ℝ)), fun n x ↦
    ⟨Metric.isOpen_ball, Metric.mem_ball_self (by positivity)⟩, ?_⟩
  intro x U hu
  obtain ⟨ε, hε, hs⟩ := Metric.mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  refine ⟨n, fun y hy z hz ↦ hs ?_⟩
  rw [Metric.mem_ball, dist_comm] at hy
  rw [Metric.mem_ball] at hz ⊢
  exact (dist_triangle _ y _).trans_lt (by linarith)

/-- Every metrizable space is developable. -/
theorem metric [MetrizableSpace X] : Developable X := pseudometric

private theorem indexed {ι : Type*} [Countable ι] [Nonempty ι] (V : ι → X → Set X)
    (ho : ∀ i x, IsOpen (V i x) ∧ x ∈ V i x)
    (hb : ∀ x U, U ∈ 𝓝 x → ∃ i, ∀ y, x ∈ V i y → V i y ⊆ U) :
    Developable X := by
  obtain ⟨f, hf⟩ := exists_surjective_nat ι
  refine ⟨fun n ↦ V (f n), fun n ↦ ho _, ?_⟩
  intro x U hu
  obtain ⟨i, hi⟩ := hb x U hu
  obtain ⟨n, rfl⟩ := hf i
  exact ⟨n, hi⟩

/-- Every second-countable space in which open sets are F-sigma has a development. -/
theorem of_closed_pieces [SecondCountableTopology X]
    (h : ∀ U : Set X, IsOpen U → ∃ F : ℕ → Set X,
      (∀ i, IsClosed (F i) ∧ F i ⊆ U) ∧ ∀ x ∈ U, ∃ i, x ∈ F i) :
    Developable X := by
  classical
  obtain ⟨B, hb⟩ := exists_seq_basis X
  choose F hf hx using fun n ↦ h (B n) (hb.isOpen (mem_range_self n))
  apply indexed (fun p : ℕ × ℕ ↦ fun y ↦ if y ∈ B p.1 then B p.1 else (F p.1 p.2)ᶜ)
  · intro p y
    split
    · exact ⟨hb.isOpen (mem_range_self _), by assumption⟩
    · exact ⟨(hf _ _).1.isOpen_compl, mt (@(hf _ _).2 y) (by assumption)⟩
  · intro x U hu
    obtain ⟨_, ⟨n, rfl⟩, hn, hs⟩ := hb.mem_nhds_iff.mp hu
    obtain ⟨i, hi⟩ := hx n x hn
    refine ⟨(n, i), fun y hy ↦ ?_⟩
    split at *
    · rw [ite_eq_left (by assumption)]
      exact hs
    · exact (hy hi).elim

/-- A countable cover by closed images of perfectly normal spaces suffices here. -/
theorem of_closed_maps [SecondCountableTopology X]
    {Z : ℕ → Type*} [∀ n, TopologicalSpace (Z n)] [∀ n, PerfectlyNormalSpace (Z n)]
    (f : ∀ n, Z n → X) (hc : ∀ n, Continuous (f n)) (hf : ∀ n, IsClosedMap (f n))
    (hs : ∀ x, ∃ n z, f n z = x) : Developable X := by
  apply of_closed_pieces
  intro U hu
  choose G hg he using fun n ↦
    ((hu.isClosed_compl.preimage (hc n)).isGδ).eq_iInter_nat
  let F (p : ℕ × ℕ) := f p.1 '' (G p.1 p.2)ᶜ
  refine ⟨F ∘ Nat.pairEquiv.symm, ?_, ?_⟩
  · intro i
    obtain ⟨⟨n, k⟩, rfl⟩ := Nat.pairEquiv.surjective i
    rw [Function.comp_apply, Equiv.symm_apply_apply]
    refine ⟨hf n _ (hg n k).isClosed_compl, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    by_contra h
    exact hz (mem_iInter.mp (he n ▸ (show z ∈ f n ⁻¹' Uᶜ from h)) k)
  · intro x hx
    obtain ⟨n, z, rfl⟩ := hs x
    have h : z ∉ f n ⁻¹' Uᶜ := fun hn ↦ hn hx
    rw [he, mem_iInter] at h
    obtain ⟨k, hk⟩ := not_forall.mp h
    refine ⟨Nat.pairEquiv (n, k), ?_⟩
    rw [Function.comp_apply, Equiv.symm_apply_apply]
    exact ⟨z, hk, rfl⟩

/-- Compact subspaces are metrizable here, so can be used as closed pieces. -/
theorem sigma [SecondCountableTopology X] [T2Space X] [SigmaCompactSpace X] :
    Developable X := by
  have (n : ℕ) : CompactSpace (compactCovering X n) :=
    isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
  apply of_closed_maps (Z := fun n ↦ compactCovering X n) (fun _ ↦ Subtype.val)
    (fun _ ↦ continuous_subtypeVal)
    (fun n ↦ (isCompact_compactCovering X n).isClosed.isClosedMap_subtypeVal)
  intro x
  obtain ⟨n, hn⟩ := exists_mem_compactCovering x
  exact ⟨n, ⟨x, hn⟩, rfl⟩

open CompactComplement in
/-- Compact intervals have their usual topology when mapped into the compact complement. -/
theorem compactComplement : Developable CompactComplement := by
  apply of_closed_maps (Z := fun n ↦ compactCovering ℝ n) (fun _ ↦ ofReal ∘ Subtype.val)
    (fun _ ↦ continuous_ofReal.comp continuous_subtypeVal)
  · intro n s hs
    have : CompactSpace (compactCovering ℝ n) :=
      isCompact_iff_compactSpace.mp (isCompact_compactCovering ℝ n)
    apply CompactComplement.isClosed_iff.mpr
    right
    rw [image_comp, Set.preimage_image_eq _ (show Function.Injective ofReal from
      toReal.symm.injective)]
    exact hs.isCompact.image continuous_subtypeVal
  · intro x
    obtain ⟨n, hn⟩ := exists_mem_compactCovering (toReal x)
    exact ⟨n, ⟨toReal x, hn⟩, rfl⟩

/-- A family of neighbourhoods containing no mutual pair is countable when the
space is hereditarily Lindelöf and semimetrizable. -/
theorem asymmetric [HereditarilyLindelofSpace X] [Semi X] (D : Set X) (U : X → Set X)
    (ho : ∀ x ∈ D, U x ∈ 𝓝 x)
    (ha : ∀ x ∈ D, ∀ y ∈ D, x ∈ U y → y ∈ U x → x = y) : D.Countable := by
  obtain ⟨_, B, hs, hb⟩ := Semi.out (X := X)
  let S (n : ℕ) := {x ∈ D | B n x ⊆ U x}
  have hc (n : ℕ) : (S n).Countable := by
    apply (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    obtain ⟨V, hu, hv, hxv⟩ := mem_nhds_iff.mp ((hb x).mem_of_mem (i := n) trivial)
    refine ⟨V, hv, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hxv, hx⟩)⟩
    rintro y ⟨hy, hys⟩
    exact ha y hys.1 x hx.1 (hx.2 (hu hy)) (hys.2 (hs n _ _ (hu hy)))
  refine (countable_iUnion hc).mono ?_
  intro x hx
  obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp (ho x hx)
  exact mem_iUnion.mpr ⟨n, hx, hn⟩

/-- Only countably many points can have a closed upper ray as a neighbourhood. -/
theorem right_countable [PartialOrder X] [HereditarilyLindelofSpace X] [Semi X] :
    {x : X | Ici x ∈ 𝓝 x}.Countable :=
  asymmetric _ Ici (fun _ h ↦ h) (fun _ _ _ _ h g ↦ le_antisymm g h)

/-- All closed upper rays are open in the Sorgenfrey line. -/
theorem sorgenfrey : ¬Semi SorgenfreyLine := by
  intro _
  have h := right_countable (X := SorgenfreyLine)
  apply (not_countable_univ (α := ℝ))
  apply (h.image SorgenfreyLine.toReal).mono
  intro y _
  exact ⟨_, (SorgenfreyLine.isOpen_Ici _).mem_nhds self_mem_Ici,
    SorgenfreyLine.toReal.apply_symm_apply y⟩

/-- A horizontal copy obstructs semimetrizability. -/
theorem sorgenfreyPlane : ¬Semi (SorgenfreyLine × SorgenfreyLine) := by
  intro _
  exact sorgenfrey (semi_embedding
    (isEmbedding_graph (continuous_const (y := (0 : SorgenfreyLine)))))

open DoubleArrow in
/-- The upper point of each split pair has an open closed upper ray. -/
theorem doubleArrow : ¬Semi DoubleArrow := by
  intro _
  have hc := right_countable (X := DoubleArrow)
  have huniv : (univ : Set unitInterval).Countable := by
    refine ((hc.image proj).union ((countable_singleton (1 : unitInterval)).insert 0)).mono
      fun x _ ↦ ?_
    rcases (unitInterval.nonneg' (t := x)).lt_or_eq with h0 | rfl
    · rcases (unitInterval.le_one' (t := x)).lt_or_eq with h1 | rfl
      · have he : Ioi (lower x h0) = Ici (upper x h1) := lower_covBy_upper.Ioi_eq
        exact .inl ⟨upper x h1, (he ▸ isOpen_Ioi : IsOpen (Ici (upper x h1))).mem_nhds
          self_mem_Ici, rfl⟩
      · exact .inr (.inr rfl)
    · exact .inr (.inl rfl)
  have := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 huniv)
  rw [Cardinal.mk_Icc_real zero_lt_one] at this
  exact Cardinal.aleph0_lt_continuum.not_ge this

/-- A countable first-countable T₁ space has a development. -/
theorem countable [Countable X] [FirstCountableTopology X] [T1Space X] : Developable X := by
  apply of_closed_pieces
  intro U _
  obtain ⟨G, hg, he⟩ := (Set.to_countable U).isGδ_compl.eq_iInter_nat
  refine ⟨fun n ↦ (G n)ᶜ, fun n ↦ ⟨(hg n).isClosed_compl, ?_⟩, ?_⟩
  · intro x hx
    by_contra h
    exact hx (mem_iInter.mp (he ▸ (show x ∈ Uᶜ from h)) n)
  · intro x hx
    have hn : x ∉ Uᶜ := fun h ↦ h hx
    rw [he, mem_iInter] at hn
    exact not_forall.mp hn

/-- Adjoining a closed discrete G-delta to an open developable subspace. -/
theorem extension [FirstCountableTopology X] [Developable Y] {f : Y → X}
    (hf : IsOpenEmbedding f) (hd : IsDiscrete (range f)ᶜ) (hg : IsGδ (range f)ᶜ) :
    Developable X := by
  classical
  obtain ⟨V, hv, hb⟩ := Developable.out (X := Y)
  obtain ⟨G, ho, he⟩ := hg.eq_iInter_nat
  choose B hx hu using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  have h (x : X) (h : x ∉ range f) : ∃ U : Set X, IsOpen U ∧ U ∩ (range f)ᶜ = {x} :=
    isDiscrete_iff_forall_mem_exists_isOpen.mp hd x h
  choose W hw hw' using h
  let A (p : ℕ × ℕ) (x : X) : Set X :=
    if t : x ∈ range f then f '' V p.1 t.choose else B x p.1 ∩ W x t ∩ G p.2
  apply indexed A
  · intro p x
    unfold A
    split
    next t => exact ⟨hf.isOpenMap _ (hv _ _).1, _, (hv _ _).2, t.choose_spec⟩
    next t =>
      have ht : x ∈ W x t ∩ (range f)ᶜ := (hw' x t).symm ▸ mem_singleton _
      have hm : x ∈ ⋂ i, G i := he ▸ (show x ∈ (range f)ᶜ from t)
      exact ⟨((hx x _).2.inter (hw x t)).inter (ho _), ⟨(hx x _).1, ht.1⟩, mem_iInter.mp hm _⟩
  intro x U hU
  by_cases hxf : x ∈ range f
  · obtain ⟨z, rfl⟩ := hxf
    obtain ⟨n, hn⟩ := hb z (f ⁻¹' U) (hf.continuous.continuousAt hU)
    have ht : f z ∉ (range f)ᶜ := fun h ↦ h (mem_range_self _)
    rw [he, mem_iInter] at ht
    obtain ⟨k, hk⟩ := not_forall.mp ht
    refine ⟨(n, k), fun y hy ↦ ?_⟩
    unfold A at *
    split at *
    · rw [dite_eq_left (by assumption)]
      obtain ⟨w, hw, he⟩ := hy
      cases hf.injective he
      exact image_subset_iff.mpr (hn _ hw)
    · exact (hk hy.2).elim
  · obtain ⟨n, hn⟩ := (hu x).mem_iff.mp hU
    refine ⟨(n, 0), fun y hy ↦ ?_⟩
    unfold A at *
    split at *
    · exact (hxf (image_subset_range _ _ hy)).elim
    next t =>
      rw [dite_eq_right t]
      have hxy : x ∈ ({y} : Set X) :=
        (hw' y t) ▸ (show x ∈ W y t ∩ (range f)ᶜ from ⟨hy.1.2, hxf⟩)
      change x = y at hxy
      subst y
      exact fun _ hz ↦ hn hz.1.1

/-- In a first-countable T₁ space, a closed discrete set with countable complement suffices. -/
theorem of_countable_open [FirstCountableTopology X] [T1Space X] {S : Set X} (ho : IsOpen S)
    (hc : S.Countable) (hd : IsDiscrete Sᶜ) : Developable X := by
  have := hc.to_subtype
  have : Developable S := countable
  apply extension ho.isOpenEmbedding_subtypeVal
  · rwa [Subtype.range_coe]
  · rw [Subtype.range_coe]
    exact hc.isGδ_compl

open RationalSequence in
/-- The irrational points are closed discrete with countable complement. -/
theorem rationalSequence : Developable RationalSequence := by
  apply of_countable_open isOpen_compl_irrationals countable_compl_irrationals
  rw [compl_compl]
  exact isDiscrete_irrationals

open PointedExtension in
/-- Each exceptional point can be separated from all the others by deleting them. -/
theorem pointed : Developable PointedRationalExtension := by
  apply of_countable_open (S := toReal ⁻¹' range ((↑) : ℚ → ℝ)) isOpen_preimage
    ((countable_range _).preimage toReal.injective)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  refine ⟨_, isOpen_preimage_insert isOpen_univ (mem_univ (toReal x)), ?_⟩
  ext y
  exact ⟨fun ⟨h, hy⟩ ↦ toReal.injective (h.resolve_right fun h ↦ hy h.1),
    fun h ↦ h.symm ▸ (show toReal x ∈ insert (toReal x) (range ((↑) : ℚ → ℝ) ∩ univ) ∧
      x ∈ (toReal ⁻¹' range ((↑) : ℚ → ℝ))ᶜ from ⟨Or.inl rfl, hx⟩)⟩

open RationalExtensionPlane in
/-- In the plane with rational traces, the rational pairs are countable and open. -/
theorem rationalPlane : Developable RationalExtensionPlane := by
  apply of_countable_open isOpen_preimage_rationalPoints
    (countable_rationalPoints.preimage toPlane.injective)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  refine ⟨_, isOpen_preimage_insert isOpen_univ (mem_univ (toPlane x)), ?_⟩
  ext y
  constructor
  · rintro ⟨h, hy⟩
    exact toPlane.injective (h.resolve_right fun h ↦ hy h.1)
  · rintro rfl
    exact ⟨Or.inl rfl, hx⟩

open Niemytzki in
/-- The upper half-plane is open metrizable and its complement is a discrete G-delta. -/
theorem niemytzki : Developable Niemytzki := by
  have : Developable {q : ℝ × ℝ // 0 < q.2} := metric
  apply extension isOpenEmbedding_ofUpper
  · rw [range_ofUpper, compl_compl]
    exact isDiscrete_iff_discreteTopology.mpr discreteTopology_axis
  · rw [range_ofUpper, compl_compl]
    exact isClosed_singleton.isGδ.preimage (continuous_snd.comp continuous_toPlane)

open WithOrigins in
/-- Replacing a point of a metrizable space by arbitrarily many origins. -/
theorem origins [MetrizableSpace X] {I : Type*} [Nonempty I] {p : X} :
    Developable (WithOrigins X p I) := by
  let i : I := Classical.choice inferInstance
  have : Developable ({p}ᶜ : Set X) := metric
  let f : ({p}ᶜ : Set X) → WithOrigins X p I := chart i ∘ Subtype.val
  have he : (range f)ᶜ = proj ⁻¹' {p} := by
    ext q
    obtain ⟨x, j, rfl⟩ := exists_mk q
    constructor
    · intro hx
      by_contra h
      exact hx ⟨⟨x, h⟩, mk_eq_mk_of_ne h i j⟩
    · rintro hx ⟨y, hy⟩
      exact y.property ((mk_eq_mk_iff.mp hy).1.trans hx)
  have hf : IsOpenEmbedding f :=
    (isOpenEmbedding_chart i).comp isOpen_compl_singleton.isOpenEmbedding_subtypeVal
  apply extension hf
  · rw [he]
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro q hq
    obtain ⟨x, j, rfl⟩ := exists_mk q
    change x = p at hq
    subst x
    refine ⟨_, isOpen_range_chart j, ?_⟩
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨⟨p, rfl⟩, rfl⟩)
    rintro _ ⟨⟨y, rfl⟩, hy⟩
    change y = p at hy
    rw [hy]
    rfl
  · rw [he]
    exact isClosed_singleton.isGδ.preimage continuous_proj

/-- Lines with several origins are developable. -/
theorem lines {I : Type*} : Developable (LineWithOrigins I) := by
  cases isEmpty_or_nonempty I with
  | inl h => exact ⟨fun _ _ ↦ univ, fun _ _ ↦ ⟨isOpen_univ, trivial⟩, fun x ↦ isEmptyElim x⟩
  | inr h => exact origins

/-- A split endpoint does not obstruct a development. -/
theorem telophase : Developable Telophase := origins

/-- A circle with two origins is developable. -/
theorem circle : Developable CircleTwoOrigins := origins

open MysiorPlane in
/-- The axis is discrete and is the intersection of the shrinking open strips. -/
theorem mysior : Developable MysiorPlane := by
  let S := {x : MysiorPlane | vertical x ≠ 0}
  have ho : IsOpen S := isOpen_iff_forall_mem_open.mpr fun x hx ↦
    ⟨{x}, singleton_subset_iff.mpr hx, isOpen_singleton hx, rfl⟩
  have : DiscreteTopology S := (isDiscrete_of_vertical_ne_zero (fun _ h ↦ h)).to_subtype
  have : Developable S := metric
  apply extension ho.isOpenEmbedding_subtypeVal
  · rw [Subtype.range_coe]
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    have h : vertical x = 0 := not_not.mp hx
    rw [eq_axis_of_vertical_eq_zero h]
    refine ⟨_, isOpen_basic (horizontal x) zero_lt_one, ?_⟩
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨axis_mem_basic _ zero_lt_one, fun hn ↦ hn rfl⟩)
    rintro y ⟨hy, hn⟩
    rw [eq_axis_of_vertical_eq_zero (not_not.mp hn)] at hy ⊢
    rw [(axis_mem_basic_iff zero_lt_one).mp hy]
    rfl
  · rw [Subtype.range_coe]
    let F (n : ℕ) := {p : MysiorPlane | 1 / (n + 1 : ℝ) ≤ |vertical p|}
    have he : Sᶜ = ⋂ n, (F n)ᶜ := by
      ext x
      rw [mem_iInter]
      constructor
      · intro h n hn
        have he : vertical x = 0 := not_not.mp h
        exact (show 0 < 1 / (n + 1 : ℝ) by positivity).not_ge (by simpa [F, he] using hn)
      · intro h hn
        obtain ⟨n, hh⟩ := exists_nat_one_div_lt (abs_pos.mpr hn)
        exact h n hh.le
    rw [he]
    exact IsGδ.iInter fun n ↦
      (isClosed_of_vertical_bound (s := F n) (δ := 1 / (n + 1 : ℝ)) (by positivity)
        (fun _ h ↦ h)).isOpen_compl.isGδ

open ArensSpace

private def edge (n : ℕ) : ArensSpace → ArensSpace → Prop
  | .top, .lim m => n ≤ m
  | .lim m, .pt i j => i = m ∧ n ≤ j
  | _, _ => False

/-- Symmetrize the edges along the two levels of convergent sequences. -/
theorem arens : Symmetrizable ArensSpace := by
  let B (n : ℕ) (x : ArensSpace) := {y | x = y ∨ edge n x y ∨ edge n y x}
  refine ⟨B, fun n x ↦ Or.inl rfl, ?_, ?_, ?_, ?_⟩
  · rintro n x y (h | h | h)
    · exact Or.inl h.symm
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)
  · intro x n m h y
    cases x <;> cases y <;> simp [B, edge] <;> omega
  · intro x y h
    let level : ArensSpace → ℕ
      | .top => 0
      | .lim i => i
      | .pt _ j => j
    specialize h (level x + level y + 1)
    cases x <;> cases y <;> simp [B, edge, level] at h ⊢ <;> omega
  · intro U
    rw [ArensSpace.isOpen_iff, Nat.cofinite_eq_atTop]
    constructor
    · rintro ⟨hs, ht⟩ x hx
      cases x with
      | pt i j =>
        refine ⟨j + 1, fun y hy ↦ ?_⟩
        cases y <;> simp [B, edge] at hy
        grind
      | lim i =>
        obtain ⟨k, hk⟩ := eventually_atTop.1 (hs i hx)
        refine ⟨max k (i + 1), fun y hy ↦ ?_⟩
        cases y <;> simp [B, edge] at hy <;> grind
      | top =>
        obtain ⟨k, hk⟩ := eventually_atTop.1 (ht hx)
        refine ⟨k, fun y hy ↦ ?_⟩
        cases y <;> simp [B, edge] at hy <;> grind
    · intro h
      constructor
      · intro i hi
        obtain ⟨n, hn⟩ := h _ hi
        exact eventually_atTop.2 ⟨n, fun j hj ↦ hn (Or.inr (Or.inl ⟨rfl, hj⟩))⟩
      · intro hx
        obtain ⟨n, hn⟩ := h _ hx
        exact eventually_atTop.2 ⟨n, fun i hi ↦ hn (Or.inr (Or.inl hi))⟩

open IndiscreteExtension in
/-- The ordinary interior of each open set misses at most countably many of its points. -/
theorem indiscrete : Developable IndiscreteRationalExtension := by
  let D := range ((↑) : ℚ → ℝ)
  let f : IndiscreteRationalExtension ≃ ℝ := toReal
  apply of_closed_pieces
  intro U hu
  let V := interior (f.symm ⁻¹' U)
  have hs : (U \ f ⁻¹' V).Countable := by
    refine ((countable_range ((↑) : ℚ → ℝ)).preimage f.injective).mono ?_
    rintro x ⟨hx, hv⟩
    by_contra h
    have he : 𝓝 x = comap f (𝓝 (f x)) := by
      refine (nhds_inf (t₁ := induced f inferInstance)
        (t₂ := generateFrom {f ⁻¹' D})).trans ?_
      rw [nhds_induced, nhds_generateFrom]
      change f x ∉ D at h
      simp [h]
    have hm := hu.mem_nhds hx
    rw [he] at hm
    obtain ⟨s, hs, hsu⟩ := hm
    apply hv
    change f x ∈ interior (f.symm ⁻¹' U)
    exact mem_interior_iff_mem_nhds.mpr (mem_of_superset hs fun y hy ↦
      hsu (show f.symm y ∈ f ⁻¹' s by simpa using hy))
  have he : U = f ⁻¹' V ∪ (U \ f ⁻¹' V) := by
    have h : f ⁻¹' V ⊆ U := fun x hx ↦ by
      change f x ∈ interior (f.symm ⁻¹' U) at hx
      have hy : f x ∈ f.symm ⁻¹' U := interior_subset hx
      simpa using hy
    exact (union_sdiff_self.trans (union_eq_self_of_subset_left h)).symm
  have hg : IsGδ Uᶜ := by
    rw [he, compl_union, ← preimage_compl]
    exact ((isOpen_interior.isClosed_compl.isGδ.preimage continuous_toReal).inter
      hs.isGδ_compl)
  obtain ⟨G, hg, he⟩ := hg.eq_iInter_nat
  refine ⟨fun n ↦ (G n)ᶜ, fun n ↦ ⟨(hg n).isClosed_compl, ?_⟩, ?_⟩
  · intro x hx
    by_contra h
    exact hx (mem_iInter.mp (he ▸ (show x ∈ Uᶜ from h)) n)
  · intro x hx
    have hn : x ∉ Uᶜ := fun h ↦ h hx
    rw [he, mem_iInter] at hn
    exact not_forall.mp hn

open Cardinal in
/-- In the cofinite topology group the points into countably many copies of the unit interval.
An open set for the symmetric test contains all high levels, then misses only finitely many
coordinates, by compactness. -/
theorem cofiniteReal : Symmetrizable (_root_.CofiniteTopology ℝ) := by
  have he : #ℝ = #(ℕ × unitInterval) := by
    rw [mk_real, mk_prod, lift_id, lift_id, mk_nat, mk_Icc_real zero_lt_one, aleph0_mul_continuum]
  obtain ⟨g⟩ := Cardinal.eq.mp he
  let e := _root_.CofiniteTopology.of.symm.trans g
  let l (x : _root_.CofiniteTopology ℝ) := (e x).1
  let c (x : _root_.CofiniteTopology ℝ) := (e x).2
  let B (n : ℕ) (x : _root_.CofiniteTopology ℝ) :=
    {y | x = y ∨ n ≤ l x ∨ n ≤ l y ∨ (c x ≠ c y ∧ dist (c x) (c y) < 1 / (n + 1 : ℝ))}
  have ha (x) : Antitone fun n ↦ B n x := by
    rintro n m h y (hxy | hx | hy | ⟨hne, hd⟩)
    · exact Or.inl hxy
    · exact Or.inr (Or.inl (h.trans hx))
    · exact Or.inr (Or.inr (Or.inl (h.trans hy)))
    · exact Or.inr (Or.inr (Or.inr ⟨hne, hd.trans_le
        (one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right h 1))⟩))
  have hd (x y) (h : ∀ n, y ∈ B n x) : x = y := by
    by_contra hxy
    have ht (k : ℕ) : c x ≠ c y ∧ dist (c x) (c y) < 1 / (k + 1 : ℝ) := by
      have hh := h (l x + l y + k + 1)
      have hh' := (hh.resolve_left hxy).resolve_left (by omega)
      have hh'' := hh'.resolve_left (by omega)
      exact ⟨hh''.1, hh''.2.trans_le (one_div_le_one_div_of_le (by positivity)
        (add_le_add_left (by exact_mod_cast (show k ≤ l x + l y + k + 1 by omega)) _))⟩
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (dist_pos.mpr (ht 0).1)
    exact hk.not_ge (ht k).2.le
  refine ⟨B, fun _ _ ↦ Or.inl rfl, ?_, ha, hd, ?_⟩
  · rintro n x y (h | h | h | ⟨h, ht⟩)
    · exact Or.inl h.symm
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inr ⟨h.symm, (dist_comm _ _).trans_lt ht⟩))
  · intro U
    rw [_root_.CofiniteTopology.isOpen_iff]
    constructor
    · intro hu x hx
      have hev : ∀ᶠ n in atTop, ∀ y ∈ Uᶜ, y ∉ B n x := by
        apply (eventually_all_finite (hu ⟨x, hx⟩)).mpr
        intro y hy
        obtain ⟨n, hn⟩ := not_forall.mp (mt (hd x y) (fun h ↦ hy (h ▸ hx)))
        exact (eventually_ge_atTop n).mono fun _ h hk ↦ hn (ha x h hk)
      obtain ⟨n, hn⟩ := hev.exists
      exact ⟨n, fun y hy ↦ by_contra fun h ↦ hn y h hy⟩
    · rintro hu ⟨x, hx⟩
      obtain ⟨n, hn⟩ := hu x hx
      have hf : (c '' Uᶜ).Finite := by
        by_contra hi
        obtain ⟨z, hz⟩ := Set.Infinite.exists_accPt_principal hi
        obtain ⟨w, hw⟩ := e.surjective (n, z)
        have hl : l w = n := congrArg Prod.fst hw
        have hc : c w = z := congrArg Prod.snd hw
        obtain ⟨k, hk⟩ := hu w (hn (Or.inr (Or.inr (Or.inl hl.ge))))
        obtain ⟨_, ⟨hne, ⟨y, hy, rfl⟩⟩, ht⟩ := ((accPt_iff_frequently.mp hz).and_eventually
          (Metric.ball_mem_nhds z (show 0 < 1 / (k + 1 : ℝ) by positivity))).exists
        rw [dist_comm, ← hc] at ht
        rw [← hc] at hne
        exact hy (hk (Or.inr (Or.inr (Or.inr ⟨hne.symm, ht⟩))))
      apply (((finite_Iio n).prod hf).preimage e.injective.injOn).subset
      intro y hy
      exact ⟨lt_of_not_ge fun h ↦ hy (hn (Or.inr (Or.inr (Or.inl h)))), y, hy, rfl⟩

open DeletedDiscPlane in
/-- Every basic disc misses the horizontal radius to its right. -/
theorem radius : ¬Semi DeletedRadius := by
  intro _
  have := DeletedRadius.hereditarilyLindelofSpace
  let D := {x : DeletedRadius | (toPlane x).2 = 0}
  let B (x : DeletedRadius) : Set DeletedRadius :=
    ofPlane '' nbhd (Ioi (0 : ℝ)) (toPlane x) 1
  have hb (x) (_ : x ∈ D) : B x ∈ 𝓝 x :=
    (hasBasis_nhds DeletedRadius.zero_notMem DeletedRadius.add_notMem x).mem_of_mem one_pos
  have hl {x y : DeletedRadius} (hx : x ∈ D) (hy : y ∈ D) (h : x ∈ B y) :
      (toPlane x).1 ≤ (toPlane y).1 := by
    obtain ⟨z, hz, rfl⟩ := h
    exact le_of_not_gt fun ht ↦ hz.2 ⟨hx.trans hy.symm, sub_pos.mpr ht⟩
  have hc := asymmetric D B hb (fun x hx y hy h g ↦ toPlane_injective
    (Prod.ext (le_antisymm (hl hx hy h) (hl hy hx g)) (hx.trans hy.symm)))
  apply (not_countable_univ (α := ℝ))
  apply (hc.image (fun x ↦ (toPlane x).1)).mono
  exact fun r _ ↦ ⟨ofPlane (r, 0), rfl, rfl⟩

open DeletedDiscPlane in
/-- Deleted diameters are symmetric in the two points. -/
theorem diameter : Semi DeletedDiameter := by
  let S := {a : ℝ | a ≠ 0}
  let B (n : ℕ) (x : DeletedDiameter) : Set DeletedDiameter :=
    ofPlane '' nbhd S (toPlane x) (1 / (n + 1 : ℝ))
  refine ⟨inferInstance, B, ?_, ?_⟩
  · rintro n x _ ⟨z, ⟨hz, hd⟩, rfl⟩
    refine ⟨toPlane x, ⟨?_, ?_⟩, rfl⟩
    · change (z.1 - (toPlane x).1)^2 + (z.2 - (toPlane x).2)^2 < _ at hz
      rw [← neg_sub, ← neg_sub (toPlane x).2 z.2, neg_sq, neg_sq] at hz
      exact hz
    · exact fun h ↦ hd ⟨h.1.symm, sub_ne_zero.mpr (sub_ne_zero.mp h.2).symm⟩
  · intro x
    have hb := hasBasis_nhds DeletedDiameter.zero_notMem DeletedDiameter.add_notMem x
    apply hasBasis_iff.mpr
    intro U
    constructor
    · intro hu
      obtain ⟨r, hr, hs⟩ := hb.mem_iff.mp hu
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      exact ⟨n, trivial, (image_mono (nbhd_mono (by positivity) hn.le)).trans hs⟩
    · rintro ⟨n, -, hn⟩
      exact hb.mem_iff.mpr ⟨1 / (n + 1 : ℝ), by positivity, hn⟩

open DeletedDiscPlane in
/-- Euclidean interiors of each cover form a dense union, so some point is in such
interiors at every level and its stars cannot avoid the rest of its horizontal line. -/
theorem diameter_not_dev : ¬Developable DeletedDiameter := by
  rintro ⟨V, ho, hb⟩
  let f : ℝ × ℝ → DeletedDiameter := ofPlane
  let D (n : ℕ) := ⋃ y, interior (f ⁻¹' V n y)
  have hd (n : ℕ) : Dense (D n) := by
    apply dense_iff_inter_open.mpr
    rintro U hu ⟨x, hx⟩
    have hs : IsOpen (V n (f x) ∩ toPlane ⁻¹' U) :=
      (ho n _).1.inter (isOpen_preimage_toPlane hu)
    obtain ⟨W, hw, ⟨z, hz⟩, hsub⟩ :=
      exists_isOpen_subset hs ⟨f x, (ho n _).2, hx⟩
    exact ⟨z, (hsub ⟨z, hz, rfl⟩).2, mem_iUnion.mpr ⟨f x, interior_maximal
      (fun y hy ↦ (hsub ⟨y, hy, rfl⟩).1) hw hz⟩⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat
    (fun n ↦ isOpen_iUnion fun _ ↦ isOpen_interior) hd).nonempty
  have h := hasBasis_nhds DeletedDiameter.zero_notMem DeletedDiameter.add_notMem (f x)
  obtain ⟨n, hn⟩ := hb _ _ (h.mem_of_mem one_pos)
  obtain ⟨y, hy⟩ := mem_iUnion.mp (mem_iInter.mp hx n)
  let g (t : ℝ) := (t, x.2)
  have hg : Continuous g := continuous_id.prodMk continuous_const
  have hm : g ⁻¹' (f ⁻¹' V n y) ∈ 𝓝 x.1 :=
    hg.continuousAt (mem_interior_iff_mem_nhds.mp hy)
  obtain ⟨t, ht, hne⟩ := Filter.nonempty_of_mem
    (inter_mem (mem_nhdsWithin_of_mem_nhds hm) (self_mem_nhdsWithin (s := {x.1}ᶜ)))
  have hxy : x ∈ f ⁻¹' V n y := interior_subset hy
  obtain ⟨w, hw, he⟩ := hn y hxy (show f (g t) ∈ V n y from ht)
  change w = g t at he
  subst w
  exact hw.2 ⟨rfl, sub_ne_zero.mpr hne⟩

open EverywhereDoubledLine in
/-- The lower copies that miss the upper line at one fixed scale form a discrete set. -/
theorem doubled : ¬Symmetrizable EverywhereDoubledLine := by
  rintro ⟨B, _, hs, _, _, ho⟩
  let A (n : ℕ) := {x : ℝ | B n (lower x) ⊆ upperᶜ}
  have hclosed (n : ℕ) (C : Set ℝ) (hc : IsClosed C) (ha : C ⊆ A n) :
      IsClosed (lower '' C) := by
    rw [← isOpen_compl_iff, ho]
    intro q hq
    by_cases h : q ∈ EverywhereDoubledLine.upper
    · refine ⟨n, fun z hz hmem ↦ ?_⟩
      obtain ⟨y, hy, rfl⟩ := hmem
      exact ha hy (hs n _ _ hz) h
    · have ht : lower (coord q) = q := by
        have he : (toProd q).2 = false := by
          cases hi : (toProd q).2
          · rfl
          · exact (h ⟨coord q, by simpa only [hi] using pt_coord q⟩).elim
        simpa only [he, EverywhereDoubledLine.lower] using pt_coord q
      have hn : coord q ∉ C := fun hy ↦ hq ⟨_, hy, ht⟩
      obtain ⟨k, hk⟩ := (ho _).mp (hc.isOpen_compl.preimage continuous_coord) q hn
      refine ⟨k, fun z hz hmem ↦ ?_⟩
      obtain ⟨y, hy, rfl⟩ := hmem
      exact hk hz hy
  have hd (n : ℕ) : IsDiscrete (A n) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    have hn : x ∉ closure (A n \ {x}) := by
      intro h
      obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
      have hc := hclosed n _ ht.isCompact_insert_range.isClosed (insert_subset hx
        (range_subset_iff.mpr fun i ↦ (hu i).1))
      have hq : pt x true ∉ lower '' insert x (range u) := by
        rintro ⟨z, -, hz⟩
        exact Bool.false_ne_true (pt_injective.mp hz).2
      have hm := hc.isOpen_compl.mem_nhds hq
      rw [nhds_eq, coord_pt] at hm
      obtain ⟨i, hi⟩ := (ht.eventually (show ∀ᶠ t in 𝓝 x,
        chart (pt x true) t ∉ lower '' insert x (range u) from hm)).exists
      rw [chart_of_ne (show u i ≠ coord (pt x true) from (hu i).2)] at hi
      exact hi ⟨u i, Or.inr (mem_range_self _), rfl⟩
    refine ⟨_, isClosed_closure.isOpen_compl, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨hn, hx⟩)⟩
    exact fun _ h ↦ by_contra fun he ↦ h.1 (subset_closure ⟨h.2, he⟩)
  apply (not_countable_univ (α := ℝ))
  apply (countable_iUnion fun n ↦
    (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete (hd n)).mono
  intro x _
  apply mem_iUnion.mpr
  exact (ho _).mp isClosed_upper.isOpen_compl _ fun ⟨_, h⟩ ↦
    Bool.false_ne_true (pt_injective.mp h.symm).2

end TopologyByExample.Develop

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.DoubleJonesProperties
section _Consolidated_010

/-!
# Properties of the double Jones construction

Closed scattered levels give a scattered double Jones space. Boundedness and
countable compactness are controlled by the two tails and finitely many levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.DoubleJones.Data

variable {Y : Type*} [TopologicalSpace Y] (d : Data Y)

/-- The ordinary points whose original coordinates belong to a given subset. -/
noncomputable def levels (s : Set Y) : Set (Space d) := ⋃ n, d.chart n '' s

theorem preimage_levels (n : ℤ) (s : Set Y) : d.chart n ⁻¹' d.levels s = s := by
  ext y
  constructor
  · intro h
    obtain ⟨m, z, hz, he⟩ := mem_iUnion.mp h
    exact (Space.point.inj he).2 ▸ hz
  · intro h
    exact mem_iUnion.mpr ⟨n, y, h, rfl⟩

private theorem neg_notMem_levels (s : Set Y) : Space.neg ∉ d.levels s := by
  intro h
  obtain ⟨_, _, _, he⟩ := mem_iUnion.mp h
  contradiction

private theorem pos_notMem_levels (s : Set Y) : Space.pos ∉ d.levels s := by
  intro h
  obtain ⟨_, _, _, he⟩ := mem_iUnion.mp h
  contradiction

theorem isOpen_levels {s : Set Y} (hs : IsOpen s) : IsOpen (d.levels s) := by
  refine d.isOpen_iff.mpr ⟨fun n ↦ by rwa [d.preimage_levels], ?_, ?_⟩
  · exact fun h ↦ (d.neg_notMem_levels s h).elim
  · exact fun h ↦ (d.pos_notMem_levels s h).elim

theorem isSigmaCompact_levels {s : Set Y} (hs : IsSigmaCompact s) : IsSigmaCompact (d.levels s) :=
  isSigmaCompact_iUnion _ fun n ↦ hs.image (d.continuous_chart n)

/-- The complementary ordinary levels, together with both ideal ends, are countably compact
whenever the complementary part of a single level is. -/
theorem isCountablyCompact_compl_levels {s : Set Y} (hs : IsCountablyCompact sᶜ) :
    IsCountablyCompact (d.levels s)ᶜ := by
  classical
  apply isCountablyCompact_iff_countable_open_cover.mpr
  intro U hU hcover
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (d.neg_notMem_levels s))
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcover (d.pos_notMem_levels s))
  obtain ⟨a, ha⟩ := (d.isOpen_iff.mp (hU i)).2.1 hi
  obtain ⟨b, hb⟩ := (d.isOpen_iff.mp (hU j)).2.2 hj
  let F := Finset.Icc a b
  have hmid := F.isCountablyCompact_biUnion (f := fun n ↦ d.chart n '' sᶜ)
    fun n _ ↦ hs.image (d.continuous_chart n)
  have hsub : (⋃ n ∈ F, d.chart n '' sᶜ) ⊆ (d.levels s)ᶜ := by
    rintro x hx
    obtain ⟨n, _, y, hy, rfl⟩ := mem_iUnion₂.mp hx
    exact fun h ↦ hy (show y ∈ s from d.preimage_levels n s ▸
      (show y ∈ d.chart n ⁻¹' d.levels s from h))
  obtain ⟨T, hT⟩ := hmid.elim_finite_subcover hU (hsub.trans hcover)
  refine ⟨insert i (insert j T), fun x hx ↦ ?_⟩
  obtain ⟨(_ | _ | ⟨n, y⟩), rfl⟩ := d.surjective_quotient x
  · exact mem_iUnion₂.mpr ⟨i, by simp, hi⟩
  · exact mem_iUnion₂.mpr ⟨j, by simp, hj⟩
  · by_cases hna : n ≤ a
    · exact mem_iUnion₂.mpr ⟨i, by simp, ha n hna y⟩
    by_cases hnb : b ≤ n
    · exact mem_iUnion₂.mpr ⟨j, by simp, hb n hnb y⟩
    have hy : y ∈ sᶜ := fun hy ↦ hx (mem_iUnion.mpr ⟨n, y, hy, rfl⟩)
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp (hT (mem_iUnion₂.mpr
      ⟨n, Finset.mem_Icc.mpr ⟨by omega, by omega⟩, y, hy, rfl⟩))
    exact mem_iUnion₂.mpr ⟨k, by simp [hk], hxk⟩

/-- Pseudocompactness of all levels, together with the full tails at the ends,
bounds every continuous real function. -/
theorem pseudocompactSpace [PseudocompactSpace Y] : PseudocompactSpace (Space d) := by
  constructor
  intro f
  let I (x : Space d) := Ioo (f x - 1) (f x + 1)
  have hI (x : Space d) : IsOpen (f ⁻¹' I x) := isOpen_Ioo.preimage f.continuous
  have hxI (x : Space d) : f x ∈ I x := ⟨by linarith, by linarith⟩
  obtain ⟨a, ha⟩ := (d.isOpen_iff.mp (hI .neg)).2.1 (hxI _)
  obtain ⟨b, hb⟩ := (d.isOpen_iff.mp (hI .pos)).2.2 (hxI _)
  let t := ⋃ n ∈ Icc a b, range (f ∘ d.chart n)
  have hbd n := PseudocompactSpace.bddAbove_and_bddBelow_range
    (⟨f ∘ d.chart n, f.continuous.comp (d.continuous_chart n)⟩ : C(Y, ℝ))
  have ht : BddAbove t ∧ BddBelow t :=
    ⟨(finite_Icc a b).bddAbove_biUnion.mpr fun n _ ↦ (hbd n).1,
      (finite_Icc a b).bddBelow_biUnion.mpr fun n _ ↦ (hbd n).2⟩
  have hsub : range f ⊆ I .neg ∪ I .pos ∪ t := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨(_ | _ | ⟨n,y⟩), rfl⟩ := d.surjective_quotient x
    · exact Or.inl (Or.inl (hxI _))
    · exact Or.inl (Or.inr (hxI _))
    · by_cases hna : n ≤ a
      · exact Or.inl (Or.inl (ha n hna y))
      by_cases hnb : b ≤ n
      · exact Or.inl (Or.inr (hb n hnb y))
      exact Or.inr (mem_iUnion₂.mpr ⟨n, ⟨by omega, by omega⟩, y, rfl⟩)
  exact ⟨((bddAbove_Ioo.union bddAbove_Ioo).union ht.1).mono hsub,
    ((bddBelow_Ioo.union bddBelow_Ioo).union ht.2).mono hsub⟩

private theorem isolate_finite_charts [ScatteredSpace Y] (F : Finset ℤ) {s : Set (Space d)}
    (hs : s.Nonempty) (hsub : s ⊆ ⋃ n ∈ F, range (d.chart n)) :
    ∃ x ∈ s, ∃ U ∈ 𝓝 x, U ∩ s ⊆ {x} := by
  classical
  induction F using Finset.induction_on generalizing s with
  | empty =>
    exact (hs.ne_empty (by simpa using hsub)).elim
  | insert n F _ ih =>
    by_cases h : s ⊆ range (d.chart n)
    · exact ScatteredSpace.exists_isolated_of_isEmbedding
        (d.closedEmbedding_chart n).isEmbedding h hs
    have hsub' : s \ range (d.chart n) ⊆ ⋃ m ∈ F, range (d.chart m) := by
      intro x hx
      obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp (hsub hx.1)
      rcases Finset.mem_insert.mp hm with rfl | hm
      · exact (hx.2 hxm).elim
      · exact mem_iUnion₂.mpr ⟨m, hm, hxm⟩
    obtain ⟨x, hx, U, hUx, hUs⟩ := ih (sdiff_nonempty.mpr h) hsub'
    exact ⟨x, hx.1, U ∩ (range (d.chart n))ᶜ, inter_mem hUx
      ((d.closedEmbedding_chart n).isClosed_range.isOpen_compl.mem_nhds hx.2),
      fun _ hz ↦ hUs ⟨hz.1.1, hz.2, hz.1.2⟩⟩

/-- With T₁ scattered levels the entire glued space is scattered. -/
theorem scatteredSpace [T1Space Y] [ScatteredSpace Y] : ScatteredSpace (Space d) := by
  classical
  apply scatteredSpace_iff_exists_isolated.mpr
  intro s hs
  by_cases h : ∃ n y, d.chart n y ∈ s
  · obtain ⟨n, y, hy⟩ := h
    let F := Finset.Icc (n-1) (n+1)
    let O := ⋃ m ∈ F, range (Raw.layer (Y := Y) m)
    let W := kernImage d.quotient O
    have hO : IsOpen O := isOpen_biUnion fun m _ ↦
      (Raw.isOpenMap_layer m).isOpen_range
    have hW : IsOpen W := isClosedMap_iff_kernImage.mp d.isClosedMap hO
    have hw : d.chart n y ∈ W := by
      rintro (_ | _ | ⟨j, z⟩) he <;> try contradiction
      obtain ⟨he', he''⟩ := Space.point.inj he
      subst z
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_Icc.mpr (d.nearby he'.symm), y, rfl⟩
    have hsub : W ∩ s ⊆ ⋃ m ∈ F, range (d.chart m) := by
      intro x hx
      obtain ⟨z, rfl⟩ := d.surjective_quotient x
      obtain ⟨m, hm, y, rfl⟩ := mem_iUnion₂.mp (show z ∈ O from hx.1 rfl)
      exact mem_iUnion₂.mpr ⟨m, hm, y, rfl⟩
    obtain ⟨x, hx, V, hV, hVs⟩ := d.isolate_finite_charts F (s := W ∩ s) ⟨_, hw, hy⟩ hsub
    exact ⟨x, hx.2, V ∩ W, inter_mem hV (hW.mem_nhds hx.1),
      fun _ hz ↦ hVs ⟨hz.1.1, hz.1.2, hz.2⟩⟩
  · have hfin : s.Finite := by
      apply (toFinite {Space.neg (d := d), Space.pos}).subset
      intro x hx
      obtain ⟨(_ | _ | ⟨n, y⟩), rfl⟩ := d.surjective_quotient x
      · exact Or.inl rfl
      · exact Or.inr rfl
      · exact (h ⟨n,y,hx⟩).elim
    obtain ⟨x, hx⟩ := hs
    refine ⟨x, hx, (s \ {x})ᶜ, (hfin.sdiff.isClosed.isOpen_compl.mem_nhds (by simp)), ?_⟩
    exact fun _ hz ↦ by by_contra he; exact hz.1 ⟨hz.2, he⟩

end TopologyByExample.DoubleJones.Data

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.EllentuckVanDouwen
section _Consolidated_011

/-!
# The Ellentuck space and van Douwen's space Ω

Each space embeds as a closed subspace of the other. In particular, their
countable metacompactness questions are equivalent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- Van Douwen's Ω consists of all subsets of the natural numbers. -/
def VanDouwenOmega := Set ℕ

namespace VanDouwenOmega

/-- The subset represented by a point of Ω. -/
def val (A : VanDouwenOmega) : Set ℕ := A

/-- Retain all even numbers and record the complement of the argument on the odd numbers. -/
def toEllentuck (A : VanDouwenOmega) : Ellentuck := Ellentuck.code (val A)ᶜ

instance : TopologicalSpace VanDouwenOmega := .induced toEllentuck inferInstance

/-- A basic neighbourhood consists of supersets that miss a specified finite set. -/
def basic (A : VanDouwenOmega) (s : Finset ℕ) : Set VanDouwenOmega :=
  {B | val A ⊆ val B ∧ (s : Set ℕ) ⊆ (val B)ᶜ}

private def odd (n : ℕ) : ℕ := 2 * n + 1

private theorem odd_injective : Function.Injective odd := by
  intro a b h
  unfold odd at h
  omega

private theorem code_subset_iff {A B : Set ℕ} :
    Ellentuck.val (Ellentuck.code A) ⊆ Ellentuck.val (Ellentuck.code B) ↔ A ⊆ B := by
  constructor
  · intro h n hn
    exact (Ellentuck.odd_mem_code B n).mp (h ((Ellentuck.odd_mem_code A n).mpr hn))
  · intro h
    exact union_subset_union_right _ (image_mono h)

private theorem stem_subset_iff {s : Finset ℕ} {A : Set ℕ} :
    (s : Set ℕ) ⊆ Ellentuck.val (Ellentuck.code A) ↔
      (s.preimage odd odd_injective.injOn : Set ℕ) ⊆ A := by
  constructor
  · intro h n hn
    exact (Ellentuck.odd_mem_code A n).mp (h ((Finset.mem_preimage (f := odd)).mp hn))
  · intro h k hk
    by_cases he : k % 2 = 0
    · exact Or.inl ⟨k / 2, by dsimp; omega⟩
    · have ho : odd (k / 2) = k := by unfold odd; omega
      rw [← ho]
      apply (Ellentuck.odd_mem_code A _).mpr
      apply h
      apply Finset.mem_preimage.mpr
      simpa only [ho, Finset.mem_coe] using hk

private theorem preimage_basic (A : VanDouwenOmega) (s : Finset ℕ) :
    toEllentuck ⁻¹' Ellentuck.basic s (Ellentuck.val (toEllentuck A)) =
      basic A (s.preimage odd odd_injective.injOn) := by
  ext B
  change (_ ∧ _) ↔ (_ ∧ _)
  unfold toEllentuck
  rw [stem_subset_iff, code_subset_iff, compl_subset_compl]
  exact and_comm

private theorem preimage_image_odd (s : Finset ℕ) :
    (s.image odd).preimage odd odd_injective.injOn = s := by
  ext k
  simp [odd_injective.eq_iff]

/-- The defining neighbourhoods of Ω allow every finite forbidden set disjoint from the point. -/
theorem hasBasis (A : VanDouwenOmega) :
    (𝓝 A).HasBasis (fun s : Finset ℕ ↦ (s : Set ℕ) ⊆ (val A)ᶜ) (basic A) := by
  rw [nhds_induced]
  have h := (Ellentuck.hasBasis (toEllentuck A)).comap toEllentuck
  constructor
  intro U
  rw [h.mem_iff]
  constructor
  · rintro ⟨s, hs, hU⟩
    exact ⟨_, stem_subset_iff.mp hs, (preimage_basic A s) ▸ hU⟩
  · rintro ⟨s, hs, hU⟩
    refine ⟨s.image odd, stem_subset_iff.mpr ?_, ?_⟩
    · simpa only [preimage_image_odd] using hs
    · simpa only [preimage_basic, preimage_image_odd] using hU

private theorem range_toEllentuck :
    range toEllentuck = {B | range (fun n : ℕ ↦ 2 * n) ⊆ Ellentuck.val B} := by
  ext B
  constructor
  · rintro ⟨A, rfl⟩
    exact subset_union_left
  · intro hB
    let D : Set ℕ := odd ⁻¹' Ellentuck.val B
    refine ⟨(Dᶜ : Set ℕ), Ellentuck.val_injective ?_⟩
    change Ellentuck.val (Ellentuck.code Dᶜᶜ) = Ellentuck.val B
    rw [compl_compl]
    apply subset_antisymm (union_subset hB (image_preimage_subset _ _))
    intro k hk
    by_cases he : k % 2 = 0
    · exact Or.inl ⟨k / 2, by dsimp; omega⟩
    · have ho : odd (k / 2) = k := by unfold odd; omega
      exact Or.inr ⟨k / 2, show odd (k / 2) ∈ Ellentuck.val B by simpa only [ho] using hk, ho⟩

/-- The copy of Ω in the Ellentuck space consists of the sets containing all even numbers. -/
theorem isClosedEmbedding_toEllentuck : IsClosedEmbedding toEllentuck := by
  refine ⟨⟨⟨rfl⟩, fun A B h ↦ ?_⟩, ?_⟩
  · change val A = val B
    exact compl_injective (Ellentuck.code_injective h)
  · rw [range_toEllentuck, ← isOpen_compl_iff]
    intro B hB
    exact ⟨∅, by simp, fun C hC h ↦ hB (h.trans hC.2)⟩

/-- Complement embeds the Ellentuck space into Ω. -/
def ofEllentuck (B : Ellentuck) : VanDouwenOmega := ((Ellentuck.val B)ᶜ : Set ℕ)

private theorem preimage_basic_ofEllentuck (B : Ellentuck) (s : Finset ℕ) :
    ofEllentuck ⁻¹' basic (ofEllentuck B) s = Ellentuck.basic s (Ellentuck.val B) := by
  ext C
  change ((Ellentuck.val B)ᶜ ⊆ (Ellentuck.val C)ᶜ ∧ (s : Set ℕ) ⊆ (Ellentuck.val C)ᶜᶜ) ↔ (_ ∧ _)
  rw [compl_compl, compl_subset_compl]
  exact and_comm

private theorem range_ofEllentuck :
    range ofEllentuck = {A | (val A)ᶜ.Infinite} := by
  ext A
  constructor
  · rintro ⟨B, rfl⟩
    change (Ellentuck.val B)ᶜᶜ.Infinite
    simpa only [compl_compl] using Ellentuck.infinite_val B
  · intro hA
    refine ⟨⟨(val A)ᶜ, hA⟩, ?_⟩
    exact compl_compl (val A)

/-- The copy of the Ellentuck space in Ω consists of the points with infinite complement. -/
theorem isClosedEmbedding_ofEllentuck : IsClosedEmbedding ofEllentuck := by
  refine ⟨⟨isInducing_iff_nhds.mpr fun B ↦ ?_,
    fun _ _ h ↦ Ellentuck.val_injective (compl_injective h)⟩, ?_⟩
  · apply (Ellentuck.hasBasis B).eq_of_same_basis
    have h := (hasBasis (ofEllentuck B)).comap ofEllentuck
    simp only [preimage_basic_ofEllentuck] at h
    simpa only [ofEllentuck, val, compl_compl] using h
  · rw [range_ofEllentuck, ← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro A hA
    have hF : (val A)ᶜ.Finite := not_infinite.mp hA
    apply (hasBasis A).mem_iff.mpr
    refine ⟨∅, by simp, fun B hB ↦ ?_⟩
    exact fun h ↦ hF.not_infinite (h.mono (compl_subset_compl.mpr hB.1))

/-- The Ellentuck space is countably metacompact if and only if van Douwen's Ω is. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace Ellentuck ↔ CountablyMetacompactSpace VanDouwenOmega :=
  ⟨fun _ ↦ isClosedEmbedding_toEllentuck.countablyMetacompactSpace,
    fun _ ↦ isClosedEmbedding_ofEllentuck.countablyMetacompactSpace⟩

end VanDouwenOmega
end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.EndomorphismCuts
section _Consolidated_012

/-!
# Real cuts on the rational right order interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MoreEndomorphisms

open WithUpper

private abbrev Q := Icc (0 : ℚ) 1
private abbrev X := WithUpper Q

private local instance : Bot X := ⟨toUpper (⊥ : Q)⟩
private local instance : Top X := ⟨toUpper (⊤ : Q)⟩
private local instance : OrderBot X where bot_le x := (ofUpper x).property.1
private local instance : OrderTop X where le_top x := (ofUpper x).property.2

private theorem between {s t : ℝ} (hs : 0 ≤ s) (ht : t ≤ 1) (h : s < t) :
    ∃ x : X, s < ((ofUpper x).val : ℝ) ∧ ((ofUpper x).val : ℝ) < t := by
  obtain ⟨q, hl, hr⟩ := exists_rat_btwn h
  have h0 : (0 : ℝ) ≤ q := hs.trans hl.le
  have h1 : (q : ℝ) ≤ 1 := hr.le.trans ht
  exact ⟨toUpper (⟨q, by exact_mod_cast h0, by exact_mod_cast h1⟩ : Q), hl, hr⟩

private def cut (t : Ioo (0 : ℝ) 1) : C(X, X) where
  toFun x := if t.val < ((ofUpper x).val : ℝ) then ⊤ else ⊥
  continuous_toFun := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    change (if t.val < ((ofUpper x).val : ℝ) then (⊤ : X) else ⊥) ∈ U at hx
    split at hx
    next h =>
      have h1 : ((ofUpper x).val : ℝ) ≤ 1 := by exact_mod_cast (ofUpper x).property.2
      obtain ⟨y, hy, hyx⟩ := between t.property.1.le h1 h
      have hyx' : y < x := by
        change (ofUpper y).val < (ofUpper x).val
        exact_mod_cast hyx
      refine mem_of_superset (isOpen_Ioi.mem_nhds hyx') ?_
      intro z hz
      change (ofUpper y).val < (ofUpper z).val at hz
      rw [mem_preimage, ite_eq_left (hy.trans (by exact_mod_cast hz))]
      exact hx
    exact Eventually.of_forall fun z ↦ IsUpper.isUpperSet_of_isOpen hu bot_le hx


theorem right_interval : ¬CountableEndomorphisms (WithUpper (Icc (0 : ℚ) 1)) := by
  intro h
  have := h.out
  have aux {s t : Ioo (0 : ℝ) 1} (hst : s < t) : cut s ≠ cut t := by
    obtain ⟨x, hl, hr⟩ := between s.property.1.le t.property.2.le hst
    intro he
    have hh := DFunLike.congr_fun he x
    have hne : (⊤ : X) ≠ ⊥ := fun e ↦ one_ne_zero (α := ℚ)
      (congrArg (fun a : X ↦ (ofUpper a).val) e)
    exact hne (by simpa only [cut, ContinuousMap.coe_mk, ite_eq_left hl,
      ite_eq_right hr.not_gt] using hh)
  have hinj : Function.Injective cut := by
    intro s t h
    exact le_antisymm (le_of_not_gt (fun h' ↦ aux h' h.symm)) (le_of_not_gt (fun h' ↦ aux h' h))
  have := hinj.countable
  have hle : Cardinal.mk (Ioo (0 : ℝ) 1) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_Ioo_real zero_lt_one] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

end TopologyByExample.MoreEndomorphisms

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.EngelkingIntegration
section _Consolidated_013

/-!
# Theorems integrated from Engelking's *General Topology* and related gaps

This module formalises high-impact topological implications and operator transfer rules
surfaced while auditing and integrating the Tier-2 formalisation of Engelking's
*General Topology* against the canonical property database:

* `TopologyByExample.baireSpace_of_scatteredSpace`: every scattered space is a Baire space.
* `TopologyByExample.realcompactSpace_of_lindelofSpace`: every Tychonoff Lindelöf space is
  realcompact (Engelking 3.11.12).
* `TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace`: every
  countably compact submetrizable space is metrizable (generalising Engelking 3.1.13).
* `TopologyByExample.discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace`:
  every sequentially discrete sequential space is discrete.
* `TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace`:
  every first countable space with unique sequential limits is Hausdorff.
* `TopologyByExample.hereditarilyLindelofSpace_of_countable`: every countable space is
  hereditarily Lindelöf.
* `TopologyByExample.realcompactSpace_of_discreteTopology_of_mk_eq_continuum`: a discrete
  space of cardinality `𝔠` is realcompact (Engelking 3.11.13).
* Sum and product transfers for realcompactness, countability, paracompactness, countable
  paracompactness, metacompactness, Baire spaces, and hereditary Lindelöfness.
* `TopologyByExample.anticompactSpace_of_pSpace_of_t1Space`: every `T₁` P-space is anticompact.
* `TopologyByExample.submetrizableSpace_of_countable_of_functionallyHausdorffSpace`: every
  countable functionally Hausdorff space is submetrizable.
* `TopologyByExample.kcSpace_of_anticompactSpace_of_t1Space`: every `T₁` anticompact space is KC.
* `TopologyByExample.discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace`:
  every weakly locally compact `T₁` anticompact space is discrete.
* `realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum`:
  every completely regular submetrizable space of cardinality at most `2 ^ 𝔠` is realcompact
  (Ulam, Shirota, Gillman–Jerison 8.17, Engelking 3.11.B / 3.11.D).
* `TopologyByExample.firstCountableTopology_of_linearlyOrderable_of_ccc`,
  `TopologyByExample.hereditarilyLindelofSpace_of_linearlyOrderable_of_ccc`, and
  `TopologyByExample.secondCountableTopology_of_linearlyOrderable_of_preconnected_of_separable`:
  order-topology countability and Lindelöfness theorems (Engelking 3.12.4).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal TopologyByExample.SorgenfreyLine

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Scattered spaces are Baire -/

/-- Every scattered space is a Baire space: every nonempty open set contains a point isolated
in the space, and every dense open set contains every isolated point. -/
theorem baireSpace_of_scatteredSpace [hS : ScatteredSpace X] : BaireSpace X := by
  refine ⟨fun f _ hd ↦ dense_iff_inter_open.2 fun U hUo hUne ↦ ?_⟩
  have hnotp : ¬Preperfect U := fun hp ↦ hUne.ne_empty (hS.eq_empty_of_preperfect U hp)
  unfold Preperfect at hnotp
  push Not at hnotp
  obtain ⟨x, hxU, hxnotacc⟩ := hnotp
  rw [accPt_iff_nhds] at hxnotacc
  push Not at hxnotacc
  obtain ⟨V, hVx, hVU⟩ := hxnotacc
  have hsing_nhds : ({x} : Set X) ∈ 𝓝 x := by
    filter_upwards [hVx, hUo.mem_nhds hxU] with y hyV hyU
    exact hVU y ⟨hyV, hyU⟩
  have hsing_open : IsOpen ({x} : Set X) := (isOpen_singleton_iff_nhds_eq_pure x).2
    (le_antisymm (le_pure_iff.2 hsing_nhds) (pure_le_nhds x))
  refine ⟨x, hxU, mem_iInter.2 fun n ↦ ?_⟩
  obtain ⟨y, hyx, hyfn⟩ := (hd n).inter_open_nonempty {x} hsing_open (singleton_nonempty x)
  rwa [mem_singleton_iff.1 hyx] at hyfn

/-! ### Tychonoff Lindelöf spaces are realcompact (Engelking 3.11.12) -/

/-- Every Tychonoff Lindelöf space is realcompact (Engelking 3.11.12). -/
theorem realcompactSpace_of_lindelofSpace [CompletelyRegularSpace X] [T0Space X]
    [LindelofSpace X] : RealcompactSpace X := by
  classical
  have : T35Space X := ⟨⟩
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  by_contra hnoconv
  push Not at hnoconv
  have hopen : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ∉ F := by
    intro x
    have hnotle := hnoconv x
    rw [le_nhds_iff] at hnotle
    push Not at hnotle
    obtain ⟨U, hxU, hUo, hUF⟩ := hnotle
    exact ⟨U, hUo, hxU, hUF⟩
  choose U hUo hxU hUnF using hopen
  have hbump : ∀ x : X, ∃ g : C(X, ℝ),
      (∀ y, 0 ≤ g y ∧ g y ≤ 1) ∧ g x = 1 ∧ ∀ y ∈ (U x)ᶜ, g y = 0 := by
    intro x
    obtain ⟨f, hfcont, hfx, hfU⟩ :=
      CompletelyRegularSpace.completely_regular_isOpen x (U x) (hUo x) (hxU x)
    let g : C(X, ℝ) :=
      ⟨fun y ↦ 1 - (f y : ℝ), continuous_const.sub (continuous_subtypeVal.comp hfcont)⟩
    refine ⟨g, fun y ↦ ?_, ?_, fun y hy ↦ ?_⟩
    · have h0 : (0 : ℝ) ≤ (f y : ℝ) := (f y).property.1
      have h1 : (f y : ℝ) ≤ 1 := (f y).property.2
      exact ⟨sub_nonneg.2 h1, sub_le_self 1 h0⟩
    · simp [g, hfx]
    · have hf1 : (f y : ℝ) = 1 := congrArg Subtype.val (hfU hy)
      simp [g, hf1]
  choose g hg01 hgx hg0 using hbump
  let V : X → Set X := fun x ↦ {y : X | 0 < g x y}
  have hVo : ∀ x, IsOpen (V x) := fun x ↦ isOpen_lt continuous_const (g x).continuous
  have hcov : (univ : Set X) ⊆ ⋃ x : X, V x := by
    intro y _
    exact mem_iUnion.2 ⟨y, by simp [V, hgx y]⟩
  obtain ⟨s, hsc, hscov⟩ := isLindelof_univ.elim_countable_subcover V hVo hcov
  have hXne : Nonempty X := nonempty_iff_univ_nonempty.2 (F.neBot'.nonempty_of_mem univ_mem)
  have hsne : s.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    obtain ⟨x₀⟩ := hXne
    have := hscov (mem_univ x₀)
    simp [hemp] at this
  obtain ⟨e, he⟩ := hsc.exists_eq_range hsne
  have hgeom : Summable (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) :=
    summable_geometric_of_lt_one (by positivity) (by norm_num)
  have hterm_norm : ∀ (n : ℕ) (y : X), ‖(1 / 2 : ℝ) ^ n * g (e n) y‖ ≤ (1 / 2 : ℝ) ^ n := by
    intro n y
    have hnn : 0 ≤ (1 / 2 : ℝ) ^ n * g (e n) y :=
      mul_nonneg (by positivity) (hg01 (e n) y).1
    rw [Real.norm_of_nonneg hnn]
    exact mul_le_of_le_one_right (by positivity) (hg01 (e n) y).2
  have hterm_summable : ∀ y : X, Summable (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n * g (e n) y) :=
    fun y ↦ Summable.of_norm_bounded hgeom (fun n ↦ hterm_norm n y)
  let Gfun : X → ℝ := fun y ↦ ∑' n : ℕ, (1 / 2 : ℝ) ^ n * g (e n) y
  have hGcont : Continuous Gfun :=
    continuous_tsum (fun n ↦ continuous_const.mul (g (e n)).continuous) hgeom hterm_norm
  have hGpos : ∀ y : X, 0 < Gfun y := by
    intro y
    obtain ⟨x, hxs, hyV⟩ := mem_iUnion₂.1 (hscov (mem_univ y))
    rw [he] at hxs
    obtain ⟨k, rfl⟩ := hxs
    have hpos : 0 < (1 / 2 : ℝ) ^ k * g (e k) y := mul_pos (by positivity) hyV
    have hle : (1 / 2 : ℝ) ^ k * g (e k) y ≤ Gfun y :=
      (hterm_summable y).le_tsum k (fun j _ ↦ mul_nonneg (by positivity) (hg01 (e j) y).1)
    exact hpos.trans_le hle
  have hGzero : Tendsto Gfun (F : Filter X) (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N, hN⟩ : ∃ N : ℕ, (2 : ℝ) * (1 / 2 : ℝ) ^ N < ε := by
      have hlim : Tendsto (fun n : ℕ ↦ (2 : ℝ) * (1 / 2 : ℝ) ^ n) atTop (𝓝 ((2 : ℝ) * 0)) :=
        tendsto_const_nhds.mul (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) (by norm_num))
      rw [mul_zero] at hlim
      exact (hlim.eventually (gt_mem_nhds hε)).exists
    have hmem : (⋂ k : Fin N, (U (e k.val))ᶜ) ∈ (F : Filter X) :=
      Filter.iInter_mem.2 fun k ↦ Ultrafilter.compl_mem_iff_notMem.2 (hUnF (e k.val))
    filter_upwards [hmem] with y hy
    rw [Real.dist_eq, sub_zero, abs_of_pos (hGpos y)]
    have hsplit := (hterm_summable y).sum_add_tsum_nat_add N
    have hfinzero : ∑ k ∈ Finset.range N, (1 / 2 : ℝ) ^ k * g (e k) y = 0 := by
      refine Finset.sum_eq_zero fun k hk ↦ ?_
      have hyk : y ∈ (U (e k))ᶜ := mem_iInter.1 hy ⟨k, Finset.mem_range.1 hk⟩
      simp [hg0 (e k) y hyk]
    have htail_le : ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + N) * g (e (n + N)) y ≤
        ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + N) := by
      refine Summable.tsum_le_tsum (fun n ↦ ?_)
        ((hterm_summable y).comp_injective (add_left_injective N))
        (hgeom.comp_injective (add_left_injective N))
      exact mul_le_of_le_one_right (by positivity) (hg01 (e (n + N)) y).2
    have hgeom_tail : ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + N) = (2 : ℝ) * (1 / 2 : ℝ) ^ N := by
      have h1 : (fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + N)) =
          fun n : ℕ ↦ (1 / 2 : ℝ) ^ n * (1 / 2 : ℝ) ^ N := by
        ext n; rw [pow_add]
      rw [h1, tsum_mul_right, tsum_geometric_two, mul_comm]
    have hGeq : Gfun y = ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + N) * g (e (n + N)) y := by
      linarith
    linarith
  let H : C(X, ℝ) := ⟨fun y ↦ (Gfun y)⁻¹, hGcont.inv₀ fun y ↦ (hGpos y).ne'⟩
  have hHtop : Tendsto H (F : Filter X) atTop := by
    refine tendsto_inv_nhdsGT_zero.comp ?_
    rw [tendsto_nhdsWithin_iff]
    exact ⟨hGzero, Eventually.of_forall hGpos⟩
  obtain ⟨r, hr⟩ := hF H
  exact not_tendsto_atTop_of_tendsto_nhds hr hHtop

/-! ### Countably compact submetrizable spaces are metrizable -/

/-- In a metrizable space, a set is closed if every sequence in it has a cluster point in it. -/
private theorem isClosed_of_forall_seq_clusterPt [MetrizableSpace X] (s : Set X)
    (h : ∀ u : ℕ → X, (∀ n, u n ∈ s) → ∃ z ∈ s, ClusterPt z (map u atTop)) :
    IsClosed s := by
  refine IsSeqClosed.isClosed fun u x hu hux ↦ ?_
  obtain ⟨z, hzs, hcl⟩ := h u hu
  have hzx : z = x := eq_of_nhds_neBot (hcl.mono hux)
  exact hzx ▸ hzs

/-- Every countably compact submetrizable space is metrizable: the identity map to a coarser
metrizable topology is a closed continuous bijection, hence a homeomorphism. -/
theorem metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace
    {X : Type u} [τ : TopologicalSpace X]
    [hSub : @SubmetrizableSpace X τ] [hCC : @CountablyCompactSpace X τ] :
    @MetrizableSpace X τ := by
  obtain ⟨t, hle, hmet⟩ := hSub.exists_metrizable_le
  have heq : τ = t := by
    refine le_antisymm hle ?_
    rw [TopologicalSpace.le_def]
    intro U hUo
    rw [← @isClosed_compl_iff X τ] at hUo
    rw [← @isClosed_compl_iff X t]
    refine @isClosed_of_forall_seq_clusterPt X t hmet (Uᶜ) fun u hu ↦ ?_
    have hccF : @IsCountablyCompact X τ (Uᶜ) :=
      @IsCountablyCompact.of_isClosed_subset X τ _ _ hCC.isCountablyCompact_univ hUo (subset_univ _)
    have hle_p : map u atTop ≤ 𝓟 (Uᶜ) := le_principal_iff.2 (mem_map.2 (Eventually.of_forall hu))
    obtain ⟨z, hzF, hcl⟩ := hccF (f := map u atTop) hle_p
    refine ⟨z, hzF, ?_⟩
    exact Filter.NeBot.mono hcl (inf_le_inf_right (map u atTop) (nhds_mono hle))
  exact heq ▸ hmet

/-! ### Sequentially discrete sequential spaces are discrete -/

/-- Every sequential space that is sequentially discrete is discrete. -/
theorem discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace
    [SequentialSpace X] [hSD : SequentiallyDiscreteSpace X] : DiscreteTopology X := by
  rw [discreteTopology_iff_forall_isClosed]
  intro s
  refine IsSeqClosed.isClosed fun u x hu hux ↦ ?_
  obtain ⟨n, hn⟩ := (hSD.eventually_eq_of_tendsto u x hux).exists
  exact hn ▸ hu n

/-! ### First countable US spaces are Hausdorff -/

/-- Every first countable space with unique sequential limits is Hausdorff. -/
theorem t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace
    [FirstCountableTopology X] [hUS : UniqueSequentialLimitsSpace X] : T2Space X := by
  rw [t2Space_iff_nhds]
  intro x y hne
  by_contra hnb
  have hnebot : (𝓝 x ⊓ 𝓝 y).NeBot := by
    rw [neBot_iff]
    intro hbot
    obtain ⟨U, hU, V, hV, hUV⟩ := Filter.inf_eq_bot_iff.1 hbot
    exact hnb ⟨U, hU, V, hV, Set.disjoint_iff_inter_eq_empty.2 hUV⟩
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝 x ⊓ 𝓝 y)
  rw [tendsto_inf] at hu
  exact hne (hUS.eq_of_tendsto hu.1 hu.2)

/-! ### Countable spaces are hereditarily Lindelöf -/

/-- Every countable space is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace_of_countable [Countable X] : HereditarilyLindelofSpace X :=
  ⟨fun s _ ↦ (Set.to_countable s).isLindelof⟩

/-! ### Discrete spaces of cardinality continuum are realcompact (Engelking 3.11.13) -/

/-- A discrete space of cardinality continuum is realcompact, via the closed discrete
antidiagonal of the Sorgenfrey plane (Engelking 3.11.13). -/
theorem realcompactSpace_of_discreteTopology_of_mk_eq_continuum [DiscreteTopology X]
    (hcard : #X = 𝔠) : RealcompactSpace X := by
  have : RealcompactSpace ℝₗ := realcompactSpace_of_lindelofSpace
  have : RealcompactSpace (ℝₗ × ℝₗ) := RealcompactSpace.prod
  let A : Set (ℝₗ × ℝₗ) := {p : ℝₗ × ℝₗ | p.1 + p.2 = 0}
  have hAcl : IsClosed A := SorgenfreyLine.isClosed_antidiagonal 0
  have : RealcompactSpace A := TopologyByExample.IsClosed.realcompactSpace hAcl
  have : DiscreteTopology A := by
    rw [discreteTopology_iff_forall_isClosed]
    intro s
    have hs : IsClosed ((Subtype.val : A → ℝₗ × ℝₗ) '' s) :=
      SorgenfreyLine.isClosed_of_subset_antidiagonal (c := 0) fun p hp ↦ by
        obtain ⟨q, -, rfl⟩ := hp
        exact q.property
    have hpre : (Subtype.val : A → ℝₗ × ℝₗ) ⁻¹' ((Subtype.val : A → ℝₗ × ℝₗ) '' s) = s :=
      preimage_image_eq s Subtype.val_injective
    rw [← hpre]
    exact hs.preimage continuous_subtypeVal
  have hAcard : #(ULift.{u} A) = 𝔠 := by
    rw [Cardinal.mk_uLift, SorgenfreyLine.cardinal_antidiagonal 0, Cardinal.lift_continuum]
  have heq : Nonempty (X ≃ ULift.{u} A) := Cardinal.eq.1 (hcard.trans hAcard.symm)
  obtain ⟨e⟩ := heq
  let h : X ≃ₜ A :=
    { toEquiv := e.trans Equiv.ulift
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  exact (Homeomorph.realcompactSpace_iff h).2 inferInstance

/-! ### Sum and product transfers -/

/-- A binary disjoint sum is realcompact if and only if both summands are realcompact. -/
theorem realcompactSpace_sum_iff :
    RealcompactSpace (X ⊕ Y) ↔ RealcompactSpace X ∧ RealcompactSpace Y := by
  constructor
  · intro h
    exact ⟨RealcompactSpace.of_closedEmbedding (IsClosedEmbedding.inl (Y := Y)),
      RealcompactSpace.of_closedEmbedding (IsClosedEmbedding.inr (X := X))⟩
  · rintro ⟨hX, hY⟩
    let ι := (C(X, ℝ) ⊕ C(Y, ℝ)) ⊕ Unit
    let f : X ⊕ Y → ι → ℝ := fun p i ↦
      match p, i with
      | Sum.inl x, Sum.inl (Sum.inl fx) => fx x
      | Sum.inl _, Sum.inl (Sum.inr _) => 0
      | Sum.inl _, Sum.inr () => 0
      | Sum.inr _, Sum.inl (Sum.inl _) => 0
      | Sum.inr y, Sum.inl (Sum.inr fy) => fy y
      | Sum.inr _, Sum.inr () => 1
    have hfcont : Continuous f := by
      refine continuous_pi fun i ↦ ?_
      rcases i with (fx | fy) | ⟨⟩
      · exact continuous_sum_dom.2 ⟨fx.continuous, continuous_const⟩
      · exact continuous_sum_dom.2 ⟨continuous_const, fy.continuous⟩
      · exact continuous_sum_dom.2 ⟨continuous_const, continuous_const⟩
    have hcl_inl : IsClosedEmbedding (f ∘ Sum.inl) := by
      let pX : (ι → ℝ) → C(X, ℝ) → ℝ := fun z fx ↦ z (Sum.inl (Sum.inl fx))
      have hpX : Continuous pX := continuous_pi fun fx ↦ continuous_apply _
      have hcomp : pX ∘ (f ∘ Sum.inl) = realEvaluation (X := X) := rfl
      have hre := hX.isClosedEmbedding_realEvaluation
      have hprop := isProperMap_of_comp_of_t2 (hfcont.comp continuous_inl) hpX
        (hcomp.symm ▸ hre.isProperMap)
      exact .of_continuous_injective_isClosedMap (hfcont.comp continuous_inl)
        (Function.Injective.of_comp (f := pX) (hcomp.symm ▸ hre.injective)) hprop.isClosedMap
    have hcl_inr : IsClosedEmbedding (f ∘ Sum.inr) := by
      let pY : (ι → ℝ) → C(Y, ℝ) → ℝ := fun z fy ↦ z (Sum.inl (Sum.inr fy))
      have hpY : Continuous pY := continuous_pi fun fy ↦ continuous_apply _
      have hcomp : pY ∘ (f ∘ Sum.inr) = realEvaluation (X := Y) := rfl
      have hre := hY.isClosedEmbedding_realEvaluation
      have hprop := isProperMap_of_comp_of_t2 (hfcont.comp continuous_inr) hpY
        (hcomp.symm ▸ hre.isProperMap)
      exact .of_continuous_injective_isClosedMap (hfcont.comp continuous_inr)
        (Function.Injective.of_comp (f := pY) (hcomp.symm ▸ hre.injective)) hprop.isClosedMap
    have hfinj : Function.Injective f := by
      rintro (x₁ | y₁) (x₂ | y₂) h
      · exact congrArg Sum.inl (hcl_inl.injective h)
      · have := congrFun h (Sum.inr ())
        simp [f] at this
      · have := congrFun h (Sum.inr ())
        simp [f] at this
      · exact congrArg Sum.inr (hcl_inr.injective h)
    have hfclosed : IsClosedMap f := by
      intro s hs
      have h1 : IsClosed (Sum.inl ⁻¹' s) := hs.preimage continuous_inl
      have h2 : IsClosed (Sum.inr ⁻¹' s) := hs.preimage continuous_inr
      have himg : f '' s =
          ((f ∘ Sum.inl) '' (Sum.inl ⁻¹' s)) ∪ ((f ∘ Sum.inr) '' (Sum.inr ⁻¹' s)) := by
        ext z
        constructor
        · rintro ⟨x | y, hxy, rfl⟩
          · exact Or.inl ⟨x, hxy, rfl⟩
          · exact Or.inr ⟨y, hxy, rfl⟩
        · rintro (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩)
          · exact ⟨Sum.inl x, hx, rfl⟩
          · exact ⟨Sum.inr y, hy, rfl⟩
      rw [himg]
      exact (hcl_inl.isClosedMap _ h1).union (hcl_inr.isClosedMap _ h2)
    exact RealcompactSpace.of_isClosedEmbedding
      (.of_continuous_injective_isClosedMap hfcont hfinj hfclosed)

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- A product of nonempty spaces is countable if and only if both factors are countable. -/
theorem countable_prod_iff [Nonempty X] [Nonempty Y] :
    Countable (X × Y) ↔ Countable X ∧ Countable Y := by
  constructor
  · intro _
    obtain ⟨x₀⟩ := ‹Nonempty X›
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    exact ⟨Function.Injective.countable (Prod.mk_left_injective y₀),
      Function.Injective.countable (Prod.mk_right_injective x₀)⟩
  · rintro ⟨_, _⟩
    exact inferInstance

/-- A retract of a paracompact space is paracompact. -/
private theorem paracompactSpace_of_retract [ParacompactSpace Y] {i : X → Y} {r : Y → X}
    (hi : Continuous i) (hr : Continuous r) (hri : Function.LeftInverse r i) :
    ParacompactSpace X := by
  rw [paracompactSpace_iff_sets]
  intro U hUo hU
  let U' : Set (Set Y) := (fun u ↦ r ⁻¹' u) '' U
  have hU'o : ∀ u' ∈ U', IsOpen u' := by
    rintro _ ⟨u, hu, rfl⟩
    exact (hUo u hu).preimage hr
  have hU'c : ⋃₀ U' = univ := by
    ext y
    simp only [mem_sUnion, mem_univ, iff_true]
    obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ (r y))
    exact ⟨r ⁻¹' u, ⟨u, hu, rfl⟩, hyu⟩
  obtain ⟨V', hV'o, hV'c, hV'lf, hV'U⟩ := paracompactSpace_iff_sets.1 ‹_› U' hU'o hU'c
  let V : Set (Set X) := (fun v' ↦ i ⁻¹' v') '' V'
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v', hv', rfl⟩
    exact (hV'o v' hv').preimage hi
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    obtain ⟨v', hv', hxv'⟩ := mem_sUnion.1 (hV'c.symm ▸ mem_univ (i x))
    exact ⟨i ⁻¹' v', ⟨v', hv', rfl⟩, hxv'⟩
  · rw [locallyFinite_subtype_iff]
    intro x
    obtain ⟨t, ht, htf⟩ := (locallyFinite_subtype_iff.1 hV'lf) (i x)
    refine ⟨i ⁻¹' t, hi.continuousAt.preimage_mem_nhds ht, ?_⟩
    have hsub : {v ∈ V | (v ∩ i ⁻¹' t).Nonempty} ⊆
        (fun v' ↦ i ⁻¹' v') '' {v' ∈ V' | (v' ∩ t).Nonempty} := by
      rintro _ ⟨⟨v', hv', rfl⟩, ⟨z, hzv', hzt⟩⟩
      exact ⟨v', ⟨hv', ⟨i z, hzv', hzt⟩⟩, rfl⟩
    exact (htf.image _).subset hsub
  · rintro _ ⟨v', hv', rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hv'u⟩ := hV'U v' hv'
    exact ⟨u, hu, fun x hx ↦ by simpa [hri x] using hv'u hx⟩

/-- A retract of a countably paracompact space is countably paracompact. -/
private theorem countablyParacompactSpace_of_retract [CountablyParacompactSpace Y]
    {i : X → Y} {r : Y → X} (hi : Continuous i) (hr : Continuous r)
    (hri : Function.LeftInverse r i) : CountablyParacompactSpace X := by
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  let U' : Set (Set Y) := (fun u ↦ r ⁻¹' u) '' U
  have hU'c_cnt : U'.Countable := hUc.image _
  have hU'o : ∀ u' ∈ U', IsOpen u' := by
    rintro _ ⟨u, hu, rfl⟩
    exact (hUo u hu).preimage hr
  have hU'c : ⋃₀ U' = univ := by
    ext y
    simp only [mem_sUnion, mem_univ, iff_true]
    obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ (r y))
    exact ⟨r ⁻¹' u, ⟨u, hu, rfl⟩, hyu⟩
  obtain ⟨V', hV'o, hV'c, hV'lf, hV'U⟩ :=
    CountablyParacompactSpace.locallyFinite_refinement U' hU'c_cnt hU'o hU'c
  let V : Set (Set X) := (fun v' ↦ i ⁻¹' v') '' V'
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v', hv', rfl⟩
    exact (hV'o v' hv').preimage hi
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    obtain ⟨v', hv', hxv'⟩ := mem_sUnion.1 (hV'c.symm ▸ mem_univ (i x))
    exact ⟨i ⁻¹' v', ⟨v', hv', rfl⟩, hxv'⟩
  · rw [locallyFinite_subtype_iff]
    intro x
    obtain ⟨t, ht, htf⟩ := (locallyFinite_subtype_iff.1 hV'lf) (i x)
    refine ⟨i ⁻¹' t, hi.continuousAt.preimage_mem_nhds ht, ?_⟩
    have hsub : {v ∈ V | (v ∩ i ⁻¹' t).Nonempty} ⊆
        (fun v' ↦ i ⁻¹' v') '' {v' ∈ V' | (v' ∩ t).Nonempty} := by
      rintro _ ⟨⟨v', hv', rfl⟩, ⟨z, hzv', hzt⟩⟩
      exact ⟨v', ⟨hv', ⟨i z, hzv', hzt⟩⟩, rfl⟩
    exact (htf.image _).subset hsub
  · rintro _ ⟨v', hv', rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hv'u⟩ := hV'U v' hv'
    exact ⟨u, hu, fun x hx ↦ by simpa [hri x] using hv'u hx⟩

/-- If `X × Y` is paracompact and `Y` is nonempty, then `X` is paracompact (Engelking 5.1.29). -/
theorem paracompactSpace_of_paracompactSpace_prod_left [Nonempty Y]
    (_ : ParacompactSpace (X × Y)) : ParacompactSpace X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact paracompactSpace_of_retract
    (continuous_id.prodMk (continuous_const (y := y₀))) continuous_fst fun _ ↦ rfl

/-- If `X × Y` is paracompact and `X` is nonempty, then `Y` is paracompact (Engelking 5.1.29). -/
theorem paracompactSpace_of_paracompactSpace_prod_right [Nonempty X]
    (_ : ParacompactSpace (X × Y)) : ParacompactSpace Y := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  exact paracompactSpace_of_retract
    ((continuous_const (y := x₀)).prodMk continuous_id) continuous_snd fun _ ↦ rfl

/-- If `X × Y` is countably paracompact and `Y` is nonempty, then `X` is countably paracompact
(Engelking 5.2.2). -/
theorem countablyParacompactSpace_of_countablyParacompactSpace_prod_left [Nonempty Y]
    (_ : CountablyParacompactSpace (X × Y)) : CountablyParacompactSpace X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact countablyParacompactSpace_of_retract
    (continuous_id.prodMk (continuous_const (y := y₀))) continuous_fst fun _ ↦ rfl

/-- If `X × Y` is countably paracompact and `X` is nonempty, then `Y` is countably paracompact
(Engelking 5.2.2). -/
theorem countablyParacompactSpace_of_countablyParacompactSpace_prod_right [Nonempty X]
    (_ : CountablyParacompactSpace (X × Y)) : CountablyParacompactSpace Y := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  exact countablyParacompactSpace_of_retract
    ((continuous_const (y := x₀)).prodMk continuous_id) continuous_snd fun _ ↦ rfl

/-- A binary disjoint sum is a Baire space if and only if both summands are Baire spaces. -/
theorem baireSpace_sum_iff : BaireSpace (X ⊕ Y) ↔ BaireSpace X ∧ BaireSpace Y := by
  constructor
  · intro _
    exact ⟨(IsOpenEmbedding.inl (Y := Y)).baireSpace, (IsOpenEmbedding.inr (X := X)).baireSpace⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun f hf hd ↦ dense_iff_inter_open.2 fun U hUo hUne ↦ ?_⟩
    rcases hUne with ⟨x | y, hxy⟩
    · have h1 : Dense (⋂ n, Sum.inl ⁻¹' f n) :=
        hX.baire_property _ (fun n ↦ (hf n).preimage continuous_inl) fun n ↦
          dense_iff_inter_open.2 fun V hVo hVne ↦ by
            obtain ⟨z, hzV, hzf⟩ := (hd n).inter_open_nonempty (Sum.inl '' V)
              ((IsOpenEmbedding.inl (Y := Y)).isOpenMap _ hVo) (hVne.image Sum.inl)
            obtain ⟨v, hv, rfl⟩ := hzV
            exact ⟨v, hv, hzf⟩
      obtain ⟨x', hx'U, hx'f⟩ := h1.inter_open_nonempty (Sum.inl ⁻¹' U)
        (hUo.preimage continuous_inl) ⟨x, hxy⟩
      exact ⟨Sum.inl x', hx'U, mem_iInter.2 fun n ↦ mem_iInter.1 hx'f n⟩
    · have h2 : Dense (⋂ n, Sum.inr ⁻¹' f n) :=
        hY.baire_property _ (fun n ↦ (hf n).preimage continuous_inr) fun n ↦
          dense_iff_inter_open.2 fun V hVo hVne ↦ by
            obtain ⟨z, hzV, hzf⟩ := (hd n).inter_open_nonempty (Sum.inr '' V)
              ((IsOpenEmbedding.inr (X := X)).isOpenMap _ hVo) (hVne.image Sum.inr)
            obtain ⟨v, hv, rfl⟩ := hzV
            exact ⟨v, hv, hzf⟩
      obtain ⟨y', hy'U, hy'f⟩ := h2.inter_open_nonempty (Sum.inr ⁻¹' U)
        (hUo.preimage continuous_inr) ⟨y, hxy⟩
      exact ⟨Sum.inr y', hy'U, mem_iInter.2 fun n ↦ mem_iInter.1 hy'f n⟩

/-- A binary disjoint sum is hereditarily Lindelöf if and only if both summands are. -/
theorem hereditarilyLindelofSpace_sum_iff :
    HereditarilyLindelofSpace (X ⊕ Y) ↔
      HereditarilyLindelofSpace X ∧ HereditarilyLindelofSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun s _ ↦ ?_⟩, ⟨fun s _ ↦ ?_⟩⟩
    · have h1 : IsLindelof (Sum.inl '' s) :=
        h.isHereditarilyLindelof_univ.isLindelof_subset (subset_univ _)
      exact (IsOpenEmbedding.inl (Y := Y)).isInducing.isLindelof_iff.2 h1
    · have h2 : IsLindelof (Sum.inr '' s) :=
        h.isHereditarilyLindelof_univ.isLindelof_subset (subset_univ _)
      exact (IsOpenEmbedding.inr (X := X)).isInducing.isLindelof_iff.2 h2
  · rintro ⟨hX, hY⟩
    refine ⟨fun s _ ↦ ?_⟩
    have hs : s = (Sum.inl '' (Sum.inl ⁻¹' s)) ∪ (Sum.inr '' (Sum.inr ⁻¹' s)) := by
      ext (x | y) <;> simp
    rw [hs]
    exact ((hX.isHereditarilyLindelof_univ.isLindelof_subset (subset_univ _)).image
      continuous_inl).union
      ((hY.isHereditarilyLindelof_univ.isLindelof_subset (subset_univ _)).image continuous_inr)

/-- A binary disjoint sum is metacompact if and only if both summands are metacompact. -/
theorem metacompactSpace_sum_iff :
    MetacompactSpace (X ⊕ Y) ↔ MetacompactSpace X ∧ MetacompactSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun U hUo hU ↦ ?_⟩, ⟨fun U hUo hU ↦ ?_⟩⟩
    · let U' : Set (Set (X ⊕ Y)) := (fun u ↦ Sum.inl '' u) '' U ∪ {range Sum.inr}
      have hU'o : ∀ u ∈ U', IsOpen u := by
        rintro _ (⟨u, hu, rfl⟩ | rfl)
        · exact (IsOpenEmbedding.inl (Y := Y)).isOpenMap _ (hUo u hu)
        · exact isOpen_range_inr
      have hU'c : ⋃₀ U' = univ := by
        ext (x | y)
        · simp only [mem_sUnion, mem_univ, iff_true]
          obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ x)
          exact ⟨Sum.inl '' u, Or.inl ⟨u, hu, rfl⟩, ⟨x, hxu, rfl⟩⟩
        · simp only [mem_sUnion, mem_univ, iff_true]
          exact ⟨range Sum.inr, Or.inr rfl, ⟨y, rfl⟩⟩
      obtain ⟨V', hV'o, hV'c, hV'f, hV'U⟩ := h.pointFinite_refinement U' hU'o hU'c
      let V : Set (Set X) := {v | ∃ w ∈ V', v = Sum.inl ⁻¹' w ∧ v.Nonempty}
      refine ⟨V, ?_, ?_, ?_, ?_⟩
      · rintro v ⟨w, hw, rfl, -⟩
        exact (hV'o w hw).preimage continuous_inl
      · ext x
        simp only [mem_sUnion, mem_univ, iff_true]
        obtain ⟨w, hw, hxw⟩ := mem_sUnion.1 (hV'c.symm ▸ mem_univ (Sum.inl x))
        exact ⟨Sum.inl ⁻¹' w, ⟨w, hw, rfl, ⟨x, hxw⟩⟩, hxw⟩
      · intro x
        let f : {v : V | x ∈ (v : Set X)} → {w : V' | Sum.inl x ∈ (w : Set (X ⊕ Y))} :=
          fun v ↦
            ⟨⟨v.val.property.choose, v.val.property.choose_spec.1⟩, by
              change Sum.inl x ∈ v.val.property.choose
              have hx : x ∈ (v.val : Set X) := v.property
              rw [v.val.property.choose_spec.2.1] at hx
              exact hx⟩
        have hfinj : Function.Injective f := by
          intro a b hab
          have hchoose : a.val.property.choose = b.val.property.choose :=
            congrArg (fun z : {w : V' | Sum.inl x ∈ (w : Set (X ⊕ Y))} ↦ z.val.val) hab
          apply Subtype.ext
          apply Subtype.ext
          rw [a.val.property.choose_spec.2.1, b.val.property.choose_spec.2.1, hchoose]
        have : Finite {w : V' | Sum.inl x ∈ (w : Set (X ⊕ Y))} := (hV'f (Sum.inl x)).to_subtype
        exact Set.finite_coe_iff.1 (Finite.of_injective f hfinj)
      · rintro v ⟨w, hw, rfl, ⟨x, hxw⟩⟩
        obtain ⟨u', hu', hwu'⟩ := hV'U w hw
        rcases hu' with ⟨u, hu, rfl⟩ | rfl
        · refine ⟨u, hu, fun y hy ↦ ?_⟩
          obtain ⟨z, hz, hzy⟩ := hwu' hy
          exact Sum.inl_injective hzy ▸ hz
        · obtain ⟨y, hy⟩ := hwu' hxw
          exact absurd hy (by simp)
    · let U' : Set (Set (X ⊕ Y)) := (fun u ↦ Sum.inr '' u) '' U ∪ {range Sum.inl}
      have hU'o : ∀ u ∈ U', IsOpen u := by
        rintro _ (⟨u, hu, rfl⟩ | rfl)
        · exact (IsOpenEmbedding.inr (X := X)).isOpenMap _ (hUo u hu)
        · exact isOpen_range_inl
      have hU'c : ⋃₀ U' = univ := by
        ext (x | y)
        · simp only [mem_sUnion, mem_univ, iff_true]
          exact ⟨range Sum.inl, Or.inr rfl, ⟨x, rfl⟩⟩
        · simp only [mem_sUnion, mem_univ, iff_true]
          obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ y)
          exact ⟨Sum.inr '' u, Or.inl ⟨u, hu, rfl⟩, ⟨y, hyu, rfl⟩⟩
      obtain ⟨V', hV'o, hV'c, hV'f, hV'U⟩ := h.pointFinite_refinement U' hU'o hU'c
      let V : Set (Set Y) := {v | ∃ w ∈ V', v = Sum.inr ⁻¹' w ∧ v.Nonempty}
      refine ⟨V, ?_, ?_, ?_, ?_⟩
      · rintro v ⟨w, hw, rfl, -⟩
        exact (hV'o w hw).preimage continuous_inr
      · ext y
        simp only [mem_sUnion, mem_univ, iff_true]
        obtain ⟨w, hw, hyw⟩ := mem_sUnion.1 (hV'c.symm ▸ mem_univ (Sum.inr y))
        exact ⟨Sum.inr ⁻¹' w, ⟨w, hw, rfl, ⟨y, hyw⟩⟩, hyw⟩
      · intro y
        let f : {v : V | y ∈ (v : Set Y)} → {w : V' | Sum.inr y ∈ (w : Set (X ⊕ Y))} :=
          fun v ↦
            ⟨⟨v.val.property.choose, v.val.property.choose_spec.1⟩, by
              change Sum.inr y ∈ v.val.property.choose
              have hy : y ∈ (v.val : Set Y) := v.property
              rw [v.val.property.choose_spec.2.1] at hy
              exact hy⟩
        have hfinj : Function.Injective f := by
          intro a b hab
          have hchoose : a.val.property.choose = b.val.property.choose :=
            congrArg (fun z : {w : V' | Sum.inr y ∈ (w : Set (X ⊕ Y))} ↦ z.val.val) hab
          apply Subtype.ext
          apply Subtype.ext
          rw [a.val.property.choose_spec.2.1, b.val.property.choose_spec.2.1, hchoose]
        have : Finite {w : V' | Sum.inr y ∈ (w : Set (X ⊕ Y))} := (hV'f (Sum.inr y)).to_subtype
        exact Set.finite_coe_iff.1 (Finite.of_injective f hfinj)
      · rintro v ⟨w, hw, rfl, ⟨y, hyw⟩⟩
        obtain ⟨u', hu', hwu'⟩ := hV'U w hw
        rcases hu' with ⟨u, hu, rfl⟩ | rfl
        · refine ⟨u, hu, fun z hz ↦ ?_⟩
          obtain ⟨w', hw', hwz⟩ := hwu' hz
          exact Sum.inr_injective hwz ▸ hw'
        · obtain ⟨x, hx⟩ := hwu' hyw
          exact absurd hx (by simp)
  · rintro ⟨hX, hY⟩
    refine ⟨fun U hUo hU ↦ ?_⟩
    obtain ⟨VX, hVXo, hVXc, hVXf, hVXU⟩ := hX.pointFinite_refinement
      ((fun u ↦ Sum.inl ⁻¹' u) '' U)
      (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inl)
      (by
        ext x
        simp only [mem_sUnion, mem_univ, iff_true]
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ (Sum.inl x))
        exact ⟨Sum.inl ⁻¹' u, ⟨u, hu, rfl⟩, hxu⟩)
    obtain ⟨VY, hVYo, hVYc, hVYf, hVYU⟩ := hY.pointFinite_refinement
      ((fun u ↦ Sum.inr ⁻¹' u) '' U)
      (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inr)
      (by
        ext y
        simp only [mem_sUnion, mem_univ, iff_true]
        obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ (Sum.inr y))
        exact ⟨Sum.inr ⁻¹' u, ⟨u, hu, rfl⟩, hyu⟩)
    let V : Set (Set (X ⊕ Y)) := ((fun v ↦ Sum.inl '' v) '' VX) ∪ ((fun v ↦ Sum.inr '' v) '' VY)
    refine ⟨V, ?_, ?_, ?_, ?_⟩
    · rintro _ (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩)
      · exact (IsOpenEmbedding.inl (Y := Y)).isOpenMap _ (hVXo v hv)
      · exact (IsOpenEmbedding.inr (X := X)).isOpenMap _ (hVYo v hv)
    · ext (x | y)
      · simp only [mem_sUnion, mem_univ, iff_true]
        obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVXc.symm ▸ mem_univ x)
        exact ⟨Sum.inl '' v, Or.inl ⟨v, hv, rfl⟩, ⟨x, hxv, rfl⟩⟩
      · simp only [mem_sUnion, mem_univ, iff_true]
        obtain ⟨v, hv, hyv⟩ := mem_sUnion.1 (hVYc.symm ▸ mem_univ y)
        exact ⟨Sum.inr '' v, Or.inr ⟨v, hv, rfl⟩, ⟨y, hyv, rfl⟩⟩
    · rintro (x | y)
      · refine (hVXf x).of_surjective
          (f := fun v : {v : VX | x ∈ (v : Set X)} ↦
            ⟨⟨Sum.inl '' (v.val : Set X), Or.inl ⟨v.val, v.val.property, rfl⟩⟩,
              ⟨x, v.property, rfl⟩⟩) ?_
        rintro ⟨⟨w, (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩)⟩, hw⟩
        · obtain ⟨x', hx', hxx'⟩ := hw
          exact ⟨⟨⟨v, hv⟩, Sum.inl_injective hxx' ▸ hx'⟩, rfl⟩
        · obtain ⟨y, -, hy⟩ := hw
          exact absurd hy (by simp)
      · refine (hVYf y).of_surjective
          (f := fun v : {v : VY | y ∈ (v : Set Y)} ↦
            ⟨⟨Sum.inr '' (v.val : Set Y), Or.inr ⟨v.val, v.val.property, rfl⟩⟩,
              ⟨y, v.property, rfl⟩⟩) ?_
        rintro ⟨⟨w, (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩)⟩, hw⟩
        · obtain ⟨x, -, hx⟩ := hw
          exact absurd hx (by simp)
        · obtain ⟨y', hy', hyy'⟩ := hw
          exact ⟨⟨⟨v, hv⟩, Sum.inr_injective hyy' ▸ hy'⟩, rfl⟩
    · rintro _ (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩)
      · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVXU v hv
        exact ⟨u, hu, image_subset_iff.2 hvu⟩
      · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVYU v hv
        exact ⟨u, hu, image_subset_iff.2 hvu⟩

/-! ### P-spaces, anticompact spaces, and KC spaces -/

/-- Every `T₁` P-space is anticompact: any infinite compact subset contains a countably infinite
subset, which is closed and discrete in a `T₁` P-space. -/
theorem anticompactSpace_of_pSpace_of_t1Space [PSpace X] [T1Space X] : AnticompactSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have : Infinite K := Set.infinite_coe_iff.2 hinf
  let f : ℕ ↪ K := Infinite.natEmbedding K
  have hf : Function.Injective f := f.injective
  let A : Set X := range (Subtype.val ∘ f)
  have hAsub : A ⊆ K := by
    rintro _ ⟨n, rfl⟩
    exact (f n).property
  have hclosed : ∀ s : Set X, s.Countable → IsClosed s := by
    intro s hs
    rw [← isOpen_compl_iff]
    have heq : sᶜ = ⋂ x : s, ({(x : X)} : Set X)ᶜ := by
      ext y
      simp only [mem_compl_iff, mem_iInter, mem_singleton_iff, Subtype.forall]
      constructor
      · intro hy x hx heq; exact hy (heq ▸ hx)
      · intro h hy; exact h y hy rfl
    rw [heq]
    have : Countable s := hs.to_subtype
    exact PSpace.isOpen_iInter _ fun x ↦ isClosed_singleton.isOpen_compl
  have hAclosed : IsClosed A := hclosed A (countable_range _)
  have hAcomp : IsCompact A := hK.of_isClosed_subset hAclosed hAsub
  have hAopen : ∀ n : ℕ, IsOpen (A \ {(f n : X)})ᶜ := fun n ↦
    (hclosed (A \ {(f n : X)}) ((countable_range _).mono sdiff_subset)).isOpen_compl
  have hAcov : A ⊆ ⋃ n : ℕ, (A \ {(f n : X)})ᶜ := by
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.2 ⟨n, fun h ↦ h.2 rfl⟩
  obtain ⟨t, ht⟩ := hAcomp.elim_finite_subcover (fun n ↦ (A \ {(f n : X)})ᶜ) hAopen hAcov
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  have hmem := ht (mem_range_self m)
  rw [mem_iUnion₂] at hmem
  obtain ⟨k, hkt, hmk⟩ := hmem
  apply hmk
  refine ⟨mem_range_self m, ?_⟩
  intro heq
  have hmk_eq : m = k := hf (Subtype.ext heq)
  exact hm (hmk_eq ▸ hkt)

/-- Every `T₁` anticompact space is a KC space: compact sets are finite and hence closed. -/
theorem kcSpace_of_anticompactSpace_of_t1Space [AnticompactSpace X] [T1Space X] : KCSpace X :=
  ⟨fun s hs ↦ (AnticompactSpace.finite_of_isCompact s hs).isClosed⟩

/-- Every weakly locally compact `T₁` anticompact space is discrete: each point has a finite
compact neighbourhood, and removing the finitely many other points leaves an open singleton. -/
theorem discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace
    [AnticompactSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨K, hKc, hKx⟩ := exists_compact_mem_nhds x
  have hfin : (K \ {x}).Finite := (AnticompactSpace.finite_of_isCompact K hKc).subset sdiff_subset
  have hopen : IsOpen (K \ {x})ᶜ := hfin.isClosed.isOpen_compl
  have hmem : ({x} : Set X) ∈ 𝓝 x := by
    filter_upwards [hKx, hopen.mem_nhds (by simp)] with y hyK hyc
    by_contra hyx
    exact hyc ⟨hyK, hyx⟩
  exact (isOpen_singleton_iff_nhds_eq_pure x).2
    (le_antisymm (le_pure_iff.2 hmem) (pure_le_nhds x))

/-! ### Countable functionally Hausdorff spaces are submetrizable -/

/-- Every countable functionally Hausdorff space is submetrizable: the countably many continuous
real functions separating distinct pairs of points embed it continuously and injectively into a
countable power of `ℝ`, which is metrizable. -/
theorem submetrizableSpace_of_countable_of_functionallyHausdorffSpace
    [Countable X] [FunctionallyHausdorffSpace X] : SubmetrizableSpace X := by
  classical
  let P := {p : X × X // p.1 ≠ p.2}
  have : Countable P := Subtype.countable
  choose sep hsep using fun p : P ↦
    (functionallyHausdorffSpace_iff_real (X := X)).1 inferInstance p.val.1 p.val.2 p.property
  let e : X → (P → ℝ) := fun x p ↦ sep p x
  have hecont : Continuous e := continuous_pi fun p ↦ (sep p).continuous
  have heinj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    exact hsep ⟨(x, y), hne⟩ (congrFun hxy ⟨(x, y), hne⟩)
  refine ⟨⟨TopologicalSpace.induced e inferInstance, hecont.le_induced, ?_⟩⟩
  let _ : TopologicalSpace X := TopologicalSpace.induced e inferInstance
  exact Topology.IsEmbedding.metrizableSpace (f := e) ⟨⟨rfl⟩, heinj⟩

/-! ### Ulam's non-measurability step, Shirota's theorem, and submetrizable realcompactness -/

/-- If `X` is realcompact, every real-convergent ultrafilter on `X` converges to a point of `X`. -/
private theorem tendsto_of_realConvergent_of_realcompactSpace [RealcompactSpace X]
    {F : Ultrafilter X} (hF : RealConvergent (F : Filter X)) :
    ∃ x : X, (F : Filter X) ≤ 𝓝 x := by
  choose z hz using hF
  have hte : Tendsto (realEvaluation (X := X)) (F : Filter X) (𝓝 z) :=
    tendsto_pi_nhds.2 hz
  have hmem : z ∈ closure (range (realEvaluation (X := X))) :=
    mem_closure_of_tendsto hte (Eventually.of_forall fun x ↦ mem_range_self x)
  rw [RealcompactSpace.isClosedEmbedding_realEvaluation.isClosed_range.closure_eq] at hmem
  obtain ⟨x, hx⟩ := hmem
  refine ⟨x, ?_⟩
  have hle : Tendsto (realEvaluation (X := X)) (F : Filter X) (𝓝 (realEvaluation x)) :=
    hx.symm ▸ hte
  exact (RealcompactSpace.isClosedEmbedding_realEvaluation.isInducing.tendsto_nhds_iff
    (f := id)).2 hle

/-- Ulam's non-measurability step: if the discrete space `S` is realcompact, then the discrete
space `S → Bool` is also realcompact. -/
private theorem realcompactSpace_discrete_bool_fun {S : Type u} [TopologicalSpace S]
    [DiscreteTopology S] [RealcompactSpace S] [TopologicalSpace (S → Bool)]
    [DiscreteTopology (S → Bool)] : RealcompactSpace (S → Bool) := by
  classical
  rcases isEmpty_or_nonempty S with hS | hSne
  · have : Subsingleton (S → Bool) := inferInstance
    have : CompactSpace (S → Bool) := Finite.compactSpace
    exact inferInstance
  · obtain ⟨s₀⟩ := hSne
    refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
    let f : S → Bool := fun s ↦ decide ({x : S → Bool | x s = true} ∈ F)
    have hnot : ∀ s : S, {x : S → Bool | x s ≠ f s} ∉ F := by
      intro s
      by_cases hs : {x : S → Bool | x s = true} ∈ F
      · have hfs : f s = true := by simp [f, hs]
        intro hmem
        have : ({x : S → Bool | x s = true} ∩ {x : S → Bool | x s ≠ f s}) ∈ F :=
          Filter.inter_mem hs hmem
        obtain ⟨x, hx1, hx2⟩ := F.neBot'.nonempty_of_mem this
        exact hx2 (hx1.trans hfs.symm)
      · have hfs : f s = false := by simp [f, hs]
        intro hmem
        apply hs
        exact Filter.mem_of_superset hmem fun x hx ↦ by
          cases hxs : x s
          · exact absurd (hxs.trans hfs.symm) hx
          · exact hxs
    by_contra hnoconv
    push Not at hnoconv
    have hfnot : ({f} : Set (S → Bool)) ∉ F := by
      intro hmem
      exact hnoconv f (by rw [nhds_discrete]; exact le_pure_iff.2 hmem)
    have hfc : ({f} : Set (S → Bool))ᶜ ∈ F := Ultrafilter.compl_mem_iff_notMem.2 hfnot
    let g : (S → Bool) → S := fun x ↦
      if h : x ≠ f then (Function.ne_iff.1 h).choose else s₀
    have hGrc : RealConvergent ((F.map g : Ultrafilter S) : Filter S) := by
      intro φ
      exact hF ⟨φ ∘ g, φ.continuous.comp continuous_of_discreteTopology⟩
    obtain ⟨s, hs⟩ := tendsto_of_realConvergent_of_realcompactSpace hGrc
    have hs_mem : ({s} : Set S) ∈ F.map g := hs (by rw [nhds_discrete]; exact mem_pure.2 rfl)
    have hpre : g ⁻¹' {s} ∈ F := hs_mem
    have hinter : ({f}ᶜ ∩ g ⁻¹' {s}) ∈ F := Filter.inter_mem hfc hpre
    apply hnot s
    refine Filter.mem_of_superset hinter fun x hx ↦ ?_
    have hne : x ≠ f := hx.1
    have hgx : g x = s := hx.2
    have hspec : x (Function.ne_iff.1 hne).choose ≠ f (Function.ne_iff.1 hne).choose :=
      (Function.ne_iff.1 hne).choose_spec
    have hgs : (Function.ne_iff.1 hne).choose = s := by
      simpa [g, hne] using hgx
    rwa [hgs] at hspec

/-- Every discrete space of cardinality at most `2 ^ 𝔠` is realcompact (Ulam's theorem). -/
private theorem realcompactSpace_discrete_of_mk_le_two_pow_continuum [DiscreteTopology X]
    (hcard : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) : RealcompactSpace X := by
  let _ : TopologicalSpace (ULift.{u} ℕ) := ⊥
  have : DiscreteTopology (ULift.{u} ℕ) := ⟨rfl⟩
  have : Countable (ULift.{u} ℕ) := Equiv.ulift.countable_iff.2 inferInstance
  have : LindelofSpace (ULift.{u} ℕ) := inferInstance
  have : RealcompactSpace (ULift.{u} ℕ) := realcompactSpace_of_lindelofSpace
  let _ : TopologicalSpace (ULift.{u} ℕ → Bool) := ⊥
  have : DiscreteTopology (ULift.{u} ℕ → Bool) := ⟨rfl⟩
  have : RealcompactSpace (ULift.{u} ℕ → Bool) := realcompactSpace_discrete_bool_fun
  let _ : TopologicalSpace ((ULift.{u} ℕ → Bool) → Bool) := ⊥
  have : DiscreteTopology ((ULift.{u} ℕ → Bool) → Bool) := ⟨rfl⟩
  have : RealcompactSpace ((ULift.{u} ℕ → Bool) → Bool) := realcompactSpace_discrete_bool_fun
  have hmk : Cardinal.mk ((ULift.{u} ℕ → Bool) → Bool) = 2 ^ Cardinal.continuum.{u} := by
    simp [Cardinal.two_power_aleph0]
  rw [← hmk] at hcard
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hcard
  have hcl : IsClosedEmbedding e :=
    IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_of_discreteTopology e.injective
      fun s _ ↦ isClosed_discrete _
  exact RealcompactSpace.of_closedEmbedding hcl

/-- Stone's σ-discrete open refinement of an open cover of a metric space, equipped with
continuous bump functions `g n i` supported on `V n i` and locally finite weighted sums. -/
private theorem exists_sigma_discrete_metric_refinement {M : Type u} [MetricSpace M]
    (U : M → Set M) (hUo : ∀ x, IsOpen (U x)) (hxU : ∀ x, x ∈ U x) :
    ∃ (V : ℕ → M → Set M) (g : ℕ → M → M → ℝ) (sumWeight : ℕ → (M → ℝ) → M → ℝ),
      (∀ n i, V n i ⊆ U i) ∧
      (∀ n i j, i ≠ j → Disjoint (V n i) (V n j)) ∧
      (∀ n i z, 0 ≤ g n i z) ∧
      (∀ n i z, g n i z ≤ 1) ∧
      (∀ n i z, 0 < g n i z ↔ z ∈ V n i) ∧
      (∀ n (w : M → ℝ) i z, z ∈ V n i → sumWeight n w z = w i * g n i z) ∧
      (∀ n (w : M → ℝ) z, (¬∃ i, z ∈ V n i) → sumWeight n w z = 0) ∧
      (∀ n (w : M → ℝ), Continuous (sumWeight n w)) ∧
      (∀ z, ∃ n i, z ∈ V n i) := by
  classical
  let r : M → M → Prop := WellOrderingRel
  have hwf : WellFounded r := (inferInstance : IsWellOrder M WellOrderingRel).wf
  let C : ℕ → M → Set M := fun n i ↦
    {x : M | Metric.ball x ((1 / 2 : ℝ) ^ n) ⊆ U i} \ ⋃ (j : M) (_ : r j i), U j
  let V : ℕ → M → Set M := fun n i ↦
    ⋃ x ∈ C n i, Metric.ball x ((1 / 2 : ℝ) ^ (n + 2))
  have hVsub : ∀ n i, V n i ⊆ U i := by
    intro n i z hz
    obtain ⟨x, hxC, hzx⟩ := mem_iUnion₂.1 hz
    apply hxC.1
    exact Metric.ball_subset_ball
      (pow_le_pow_of_le_one (by positivity) (by norm_num) (by omega)) hzx
  have hCsep : ∀ n i j, i ≠ j → ∀ x ∈ C n i, ∀ y ∈ C n j, (1 / 2 : ℝ) ^ n ≤ dist x y := by
    intro n i j hij x hx y hy
    rcases trichotomous_of r i j with hlt | rfl | hgt
    · by_contra hdist
      push Not at hdist
      have hyUi : y ∈ U i := hx.1 (by simpa [Metric.mem_ball, dist_comm] using hdist)
      exact hy.2 (mem_iUnion₂.2 ⟨i, hlt, hyUi⟩)
    · exact absurd rfl hij
    · by_contra hdist
      push Not at hdist
      have hxUj : x ∈ U j := hy.1 (by simpa [Metric.mem_ball] using hdist)
      exact hx.2 (mem_iUnion₂.2 ⟨j, hgt, hxUj⟩)
  have hVsep : ∀ n i j, i ≠ j → ∀ a ∈ V n i, ∀ b ∈ V n j, (1 / 2 : ℝ) ^ (n + 1) < dist a b := by
    intro n i j hij a ha b hb
    obtain ⟨x, hxC, hax⟩ := mem_iUnion₂.1 ha
    obtain ⟨y, hyC, hby⟩ := mem_iUnion₂.1 hb
    have hxy := hCsep n i j hij x hxC y hyC
    have htri1 : dist x y ≤ dist x b + dist b y := dist_triangle x b y
    have htri2 : dist x b ≤ dist x a + dist a b := dist_triangle x a b
    rw [Metric.mem_ball] at hax hby
    rw [dist_comm] at hax
    have hpow : (1 / 2 : ℝ) ^ n =
        (1 / 2 : ℝ) ^ (n + 2) + (1 / 2 : ℝ) ^ (n + 1) + (1 / 2 : ℝ) ^ (n + 2) := by ring
    linarith
  have hball_uniq : ∀ n z₀ i j,
      (Metric.ball z₀ ((1 / 2 : ℝ) ^ (n + 2)) ∩ V n i).Nonempty →
      (Metric.ball z₀ ((1 / 2 : ℝ) ^ (n + 2)) ∩ V n j).Nonempty → i = j := by
    rintro n z₀ i j ⟨a, haB, haV⟩ ⟨b, hbB, hbV⟩
    by_contra hij
    have hgt := hVsep n i j hij a haV b hbV
    rw [Metric.mem_ball] at haB hbB
    have hle : dist a b < (1 / 2 : ℝ) ^ (n + 1) := by
      have htri : dist a b ≤ dist a z₀ + dist z₀ b := dist_triangle a z₀ b
      rw [dist_comm z₀ b] at htri
      have hpow : (1 / 2 : ℝ) ^ (n + 2) + (1 / 2 : ℝ) ^ (n + 2) = (1 / 2 : ℝ) ^ (n + 1) := by ring
      linarith
    linarith
  have hVdisj : ∀ n i j, i ≠ j → Disjoint (V n i) (V n j) := by
    intro n i j hij
    rw [Set.disjoint_left]
    intro a ha hb
    have hgt := hVsep n i j hij a ha a hb
    rw [dist_self] at hgt
    exact absurd hgt (not_lt.2 (by positivity))
  let g : ℕ → M → M → ℝ := fun n i z ↦
    if (C n i).Nonempty then max 0 ((1 / 2 : ℝ) ^ (n + 2) - Metric.infDist z (C n i)) else 0
  have hg_cont : ∀ n i, Continuous (g n i) := by
    intro n i
    dsimp only [g]
    split_ifs
    · exact continuous_const.max (continuous_const.sub (Metric.continuous_infDist_pt (C n i)))
    · exact continuous_const
  have hg_nonneg : ∀ n i z, 0 ≤ g n i z := by
    intro n i z
    dsimp only [g]
    split_ifs
    · exact le_max_left _ _
    · exact le_rfl
  have hg_le_one : ∀ n i z, g n i z ≤ 1 := by
    intro n i z
    dsimp only [g]
    split_ifs
    · refine max_le (by norm_num) ?_
      have h1 : (1 / 2 : ℝ) ^ (n + 2) ≤ 1 := pow_le_one₀ (by positivity) (by norm_num)
      have h2 : 0 ≤ Metric.infDist z (C n i) := Metric.infDist_nonneg
      linarith
    · norm_num
  have hg_pos_iff : ∀ n i z, 0 < g n i z ↔ z ∈ V n i := by
    intro n i z
    dsimp only [g]
    split_ifs with hne
    · rw [lt_max_iff, lt_self_iff_false, false_or, sub_pos, Metric.infDist_lt_iff hne]
      constructor
      · rintro ⟨x, hxC, hzx⟩; exact mem_iUnion₂.2 ⟨x, hxC, hzx⟩
      · intro hz; obtain ⟨x, hxC, hzx⟩ := mem_iUnion₂.1 hz; exact ⟨x, hxC, hzx⟩
    · constructor
      · intro h; exact absurd h (lt_irrefl 0)
      · intro hz; obtain ⟨x, hxC, -⟩ := mem_iUnion₂.1 hz; exact absurd ⟨x, hxC⟩ hne
  have hg_eq_zero_of_notMem : ∀ n i z, z ∉ V n i → g n i z = 0 := fun n i z hz ↦
    le_antisymm (not_lt.1 fun h ↦ hz ((hg_pos_iff n i z).1 h)) (hg_nonneg n i z)
  let sumWeight : ℕ → (M → ℝ) → M → ℝ := fun n w z ↦
    if h : ∃ i, z ∈ V n i then w h.choose * g n h.choose z else 0
  have hsumWeight_eq : ∀ n (w : M → ℝ) i z, z ∈ V n i → sumWeight n w z = w i * g n i z := by
    intro n w i z hz
    have hex : ∃ j, z ∈ V n j := ⟨i, hz⟩
    dsimp only [sumWeight]
    rw [dite_eq_left hex]
    have heq : hex.choose = i := by
      by_contra hne
      exact (Set.disjoint_left.1 (hVdisj n hex.choose i hne)) hex.choose_spec hz
    rw [heq]
  have hsumWeight_zero : ∀ n (w : M → ℝ) z, (¬∃ i, z ∈ V n i) → sumWeight n w z = 0 :=
    fun _ _ _ h ↦ dite_eq_right h
  have hsumWeight_cont : ∀ n (w : M → ℝ), Continuous (sumWeight n w) := by
    intro n w
    rw [continuous_iff_continuousAt]
    intro z₀
    by_cases hex : ∃ i, (Metric.ball z₀ ((1 / 2 : ℝ) ^ (n + 2)) ∩ V n i).Nonempty
    · obtain ⟨i, hi⟩ := hex
      have hEq : sumWeight n w =ᶠ[𝓝 z₀] fun z ↦ w i * g n i z := by
        filter_upwards [Metric.ball_mem_nhds z₀ (by positivity : (0 : ℝ) < (1 / 2 : ℝ) ^ (n + 2))]
          with z hzB
        by_cases hzV : z ∈ V n i
        · exact hsumWeight_eq n w i z hzV
        · have hnone : ¬∃ j, z ∈ V n j := by
            rintro ⟨j, hzj⟩
            exact hzV ((hball_uniq n z₀ j i ⟨z, hzB, hzj⟩ hi) ▸ hzj)
          rw [hsumWeight_zero n w z hnone, hg_eq_zero_of_notMem n i z hzV, mul_zero]
      exact (continuousAt_congr hEq).2 ((continuous_const.mul (hg_cont n i)).continuousAt)
    · have hEq : sumWeight n w =ᶠ[𝓝 z₀] fun _ ↦ 0 := by
        filter_upwards [Metric.ball_mem_nhds z₀ (by positivity : (0 : ℝ) < (1 / 2 : ℝ) ^ (n + 2))]
          with z hzB
        exact hsumWeight_zero n w z fun ⟨j, hzj⟩ ↦ hex ⟨j, z, hzB, hzj⟩
      exact (continuousAt_congr hEq).2 continuous_const.continuousAt
  refine ⟨V, g, sumWeight, hVsub, hVdisj, hg_nonneg, hg_le_one, hg_pos_iff, hsumWeight_eq,
    hsumWeight_zero, hsumWeight_cont, fun z ↦ ?_⟩
  have hex : ∃ i, z ∈ U i := ⟨z, hxU z⟩
  let i := hwf.min {i | z ∈ U i} hex
  have hzi : z ∈ U i := hwf.min_mem {i | z ∈ U i} hex
  have hmin : ∀ j, r j i → z ∉ U j := fun j hji hj ↦ hwf.not_lt_min {i | z ∈ U i} hj hji
  obtain ⟨ε, hεpos, hεball⟩ := Metric.isOpen_iff.1 (hUo i) z hzi
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hεpos (by norm_num : (1 / 2 : ℝ) < 1)
  have hzC : z ∈ C n i := by
    refine ⟨(Metric.ball_subset_ball hn.le).trans hεball, fun hmem ↦ ?_⟩
    obtain ⟨j, hji, hzj⟩ := mem_iUnion₂.1 hmem
    exact hmin j hji hzj
  exact ⟨n, i, mem_iUnion₂.2 ⟨z, hzC, Metric.mem_ball_self (by positivity)⟩⟩

/-- Every metric space of cardinality at most `2 ^ 𝔠` is realcompact (Shirota's theorem). -/
private theorem realcompactSpace_of_metricSpace_of_mk_le_two_pow_continuum
    {M : Type u} [MetricSpace M] (hcard : Cardinal.mk M ≤ 2 ^ Cardinal.continuum) :
    RealcompactSpace M := by
  classical
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  by_contra hnoconv
  push Not at hnoconv
  have hopen : ∀ x : M, ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ U ∉ F := by
    intro x
    have hnotle := hnoconv x
    rw [le_nhds_iff] at hnotle
    push Not at hnotle
    obtain ⟨U, hxU, hUo, hUF⟩ := hnotle
    exact ⟨U, hUo, hxU, hUF⟩
  choose U hUo hxU hUnF using hopen
  obtain ⟨V, g, sumWeight, hVsub, hVdisj, hg_nonneg, hg_le_one, hg_pos_iff,
    hsumWeight_eq, hsumWeight_zero, hsumWeight_cont, hVcov⟩ :=
    exists_sigma_discrete_metric_refinement U hUo hxU
  let f : ℕ → M → ℝ := fun n ↦ sumWeight n (fun _ ↦ 1)
  have hf_cont : ∀ n, Continuous (f n) := fun n ↦ hsumWeight_cont n (fun _ ↦ 1)
  have hf_nonneg : ∀ n z, 0 ≤ f n z := by
    intro n z
    by_cases h : ∃ i, z ∈ V n i
    · obtain ⟨i, hi⟩ := h
      rw [show f n z = 1 * g n i z from hsumWeight_eq n (fun _ ↦ 1) i z hi, one_mul]
      exact hg_nonneg n i z
    · rw [show f n z = 0 from hsumWeight_zero n (fun _ ↦ 1) z h]
  have hf_le_one : ∀ n z, f n z ≤ 1 := by
    intro n z
    by_cases h : ∃ i, z ∈ V n i
    · obtain ⟨i, hi⟩ := h
      rw [show f n z = 1 * g n i z from hsumWeight_eq n (fun _ ↦ 1) i z hi, one_mul]
      exact hg_le_one n i z
    · rw [show f n z = 0 from hsumWeight_zero n (fun _ ↦ 1) z h]; norm_num
  have hcover_pos : ∀ z : M, ∃ n, 0 < f n z := by
    intro z
    obtain ⟨n, i, hzV⟩ := hVcov z
    refine ⟨n, ?_⟩
    rw [show f n z = 1 * g n i z from hsumWeight_eq n (fun _ ↦ 1) i z hzV, one_mul]
    exact (hg_pos_iff n i z).2 hzV
  have hgeom : Summable (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) :=
    summable_geometric_of_lt_one (by positivity) (by norm_num)
  have hterm_norm : ∀ (n : ℕ) (z : M), ‖(1 / 2 : ℝ) ^ n * f n z‖ ≤ (1 / 2 : ℝ) ^ n := by
    intro n z
    rw [Real.norm_of_nonneg (mul_nonneg (by positivity) (hf_nonneg n z))]
    exact mul_le_of_le_one_right (by positivity) (hf_le_one n z)
  have hterm_summable : ∀ z : M, Summable (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n * f n z) :=
    fun z ↦ Summable.of_norm_bounded hgeom (fun n ↦ hterm_norm n z)
  let Gfun : M → ℝ := fun z ↦ ∑' n : ℕ, (1 / 2 : ℝ) ^ n * f n z
  have hGcont : Continuous Gfun :=
    continuous_tsum (fun n ↦ continuous_const.mul (hf_cont n)) hgeom hterm_norm
  have hGpos : ∀ z : M, 0 < Gfun z := by
    intro z
    obtain ⟨k, hk⟩ := hcover_pos z
    exact (mul_pos (by positivity) hk).trans_le
      ((hterm_summable z).le_tsum k fun j _ ↦ mul_nonneg (by positivity) (hf_nonneg j z))
  obtain ⟨L, hGL⟩ := hF ⟨Gfun, hGcont⟩
  have hLpos : 0 < L := by
    have hLnn : 0 ≤ L := ge_of_tendsto hGL (Eventually.of_forall fun z ↦ (hGpos z).le)
    rcases hLnn.eq_or_lt with rfl | hpos
    · obtain ⟨Mlim, hinv⟩ := hF ⟨fun z ↦ (Gfun z)⁻¹, hGcont.inv₀ fun z ↦ (hGpos z).ne'⟩
      have hmul : Tendsto (fun z ↦ Gfun z * (Gfun z)⁻¹) (F : Filter M) (𝓝 (0 * Mlim)) :=
        hGL.mul hinv
      have hone : (fun z ↦ Gfun z * (Gfun z)⁻¹) = fun _ ↦ (1 : ℝ) :=
        funext fun z ↦ mul_inv_cancel₀ (hGpos z).ne'
      rw [hone, zero_mul] at hmul
      exact absurd (tendsto_nhds_unique tendsto_const_nhds hmul) one_ne_zero
    · exact hpos
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < L / 4 by linarith)
    (by norm_num : (1 / 2 : ℝ) < 1)
  have htail : ∀ z : M, Gfun z ≤ (∑ k ∈ Finset.range N, (1 / 2 : ℝ) ^ k * f k z) + L / 2 := by
    intro z
    have hsplit := (hterm_summable z).sum_add_tsum_nat_add N
    dsimp only [Gfun]
    rw [← hsplit]
    have hle : (∑' k : ℕ, (1 / 2 : ℝ) ^ (k + N) * f (k + N) z) ≤ L / 2 := by
      have h1 : (∑' k : ℕ, (1 / 2 : ℝ) ^ (k + N) * f (k + N) z) ≤
          ∑' k : ℕ, (1 / 2 : ℝ) ^ N * (1 / 2 : ℝ) ^ k := by
        refine ((hterm_summable z).comp_injective (add_left_injective N)).tsum_le_tsum
          (fun k ↦ ?_) (hgeom.mul_left _)
        rw [pow_add, mul_comm ((1 / 2 : ℝ) ^ k) ((1 / 2 : ℝ) ^ N), mul_assoc]
        exact mul_le_mul_of_nonneg_left
          (mul_le_of_le_one_right (by positivity) (hf_le_one (k + N) z)) (by positivity)
      rw [tsum_mul_left, tsum_geometric_of_lt_one (by positivity) (by norm_num)] at h1
      have h2 : (1 / 2 : ℝ) ^ N * (1 - 1 / 2)⁻¹ = 2 * (1 / 2 : ℝ) ^ N := by ring
      linarith
    linarith
  choose c hc using fun k : ℕ ↦ hF ⟨f k, hf_cont k⟩
  have hsum_lim_all : ∀ K : ℕ, Tendsto (fun z ↦ ∑ k ∈ Finset.range K, (1 / 2 : ℝ) ^ k * f k z)
      (F : Filter M) (𝓝 (∑ k ∈ Finset.range K, (1 / 2 : ℝ) ^ k * c k)) := by
    intro K
    induction K with
    | zero => simp
    | succ k ih =>
      simp_rw [Finset.sum_range_succ]
      exact ih.add ((hc k).const_mul _)
  have hsum_ge : L / 2 ≤ ∑ k ∈ Finset.range N, (1 / 2 : ℝ) ^ k * c k := by
    have hle : L ≤ (∑ k ∈ Finset.range N, (1 / 2 : ℝ) ^ k * c k) + L / 2 :=
      le_of_tendsto_of_tendsto hGL ((hsum_lim_all N).add_const (L / 2)) (Eventually.of_forall htail)
    linarith
  have hex_pos : ∃ m ∈ Finset.range N, 0 < c m := by
    by_contra hall
    push Not at hall
    have hle0 : ∑ k ∈ Finset.range N, (1 / 2 : ℝ) ^ k * c k ≤ 0 :=
      Finset.sum_nonpos fun k hk ↦ mul_nonpos_of_nonneg_of_nonpos (by positivity) (hall k hk)
    linarith
  obtain ⟨m, -, hcm⟩ := hex_pos
  have hWmem : {z : M | 0 < f m z} ∈ F := hc m (Ioi_mem_nhds hcm)
  have hWex : ∀ z, 0 < f m z → ∃ i, z ∈ V m i := by
    intro z hz
    by_contra hnone
    have : f m z = 0 := hsumWeight_zero m (fun _ ↦ 1) z hnone
    linarith
  let I' := {i : M // (V m i).Nonempty}
  have hI'ne : Nonempty I' := by
    obtain ⟨z, hz⟩ := F.neBot'.nonempty_of_mem hWmem
    obtain ⟨i, hi⟩ := hWex z hz
    exact ⟨⟨i, ⟨z, hi⟩⟩⟩
  obtain ⟨i_def⟩ := hI'ne
  let hmap : M → I' := fun z ↦
    if h : ∃ i, z ∈ V m i then ⟨h.choose, ⟨z, h.choose_spec⟩⟩ else i_def
  let _ : TopologicalSpace I' := ⊥
  have : DiscreteTopology I' := ⟨rfl⟩
  have hI'card : Cardinal.mk I' ≤ 2 ^ Cardinal.continuum := by
    refine le_trans ?_ hcard
    refine (Cardinal.le_def _ _).2 ⟨⟨fun i ↦ i.property.choose, ?_⟩⟩
    intro a b hab
    dsimp only at hab
    apply Subtype.ext
    by_contra hne
    have ha : a.property.choose ∈ V m a.val := a.property.choose_spec
    rw [hab] at ha
    exact (Set.disjoint_left.1 (hVdisj m a.val b.val hne)) ha b.property.choose_spec
  have : RealcompactSpace I' := realcompactSpace_discrete_of_mk_le_two_pow_continuum hI'card
  have hG'rc : RealConvergent ((F.map hmap : Ultrafilter I') : Filter I') := by
    intro φ
    let w : M → ℝ := fun i ↦ if h : (V m i).Nonempty then φ ⟨i, h⟩ else 0
    obtain ⟨r₀, hr₀⟩ := hF ⟨sumWeight m w, hsumWeight_cont m w⟩
    refine ⟨r₀ / c m, ?_⟩
    have hdiv : Tendsto (fun z ↦ sumWeight m w z / f m z) (F : Filter M) (𝓝 (r₀ / c m)) :=
      hr₀.div (hc m) hcm.ne'
    refine hdiv.congr' ?_
    filter_upwards [hWmem] with z hz
    obtain ⟨i, hzi⟩ := hWex z hz
    have hhm : hmap z = ⟨i, ⟨z, hzi⟩⟩ := by
      have hex : ∃ j, z ∈ V m j := ⟨i, hzi⟩
      dsimp only [hmap]
      rw [dite_eq_left hex]
      apply Subtype.ext
      by_contra hne
      exact (Set.disjoint_left.1 (hVdisj m hex.choose i hne)) hex.choose_spec hzi
    have hsw : sumWeight m w z = φ ⟨i, ⟨z, hzi⟩⟩ * g m i z := by
      rw [hsumWeight_eq m w i z hzi]
      simp [w, show (V m i).Nonempty from ⟨z, hzi⟩]
    have hfm : f m z = g m i z := by
      rw [show f m z = 1 * g m i z from hsumWeight_eq m (fun _ ↦ 1) i z hzi, one_mul]
    have hgm_ne : g m i z ≠ 0 := by
      rw [← hfm]
      exact hz.ne'
    change sumWeight m w z / f m z = φ (hmap z)
    rw [hsw, hfm, mul_div_cancel_right₀ _ hgm_ne, hhm]
  obtain ⟨i₀, hi₀⟩ := tendsto_of_realConvergent_of_realcompactSpace hG'rc
  have hi₀mem : ({i₀} : Set I') ∈ F.map hmap :=
    hi₀ (by rw [nhds_discrete]; exact mem_pure.2 rfl)
  have hpre : hmap ⁻¹' {i₀} ∈ F := hi₀mem
  have hVmem : V m i₀.val ∈ F := by
    refine Filter.mem_of_superset (Filter.inter_mem hWmem hpre) fun z ⟨hzW, hzh⟩ ↦ ?_
    obtain ⟨i, hzi⟩ := hWex z hzW
    have hex : ∃ j, z ∈ V m j := ⟨i, hzi⟩
    have hval : (hmap z).val = i₀.val := congrArg Subtype.val hzh
    have hchoose : (hmap z).val = hex.choose := by simp [hmap, hex]
    rw [← hval, hchoose]
    exact hex.choose_spec
  exact hUnF i₀.val (Filter.mem_of_superset hVmem (hVsub m i₀.val))

/-- Gillman–Jerison 8.17: if a Tychonoff space admits a continuous injection into a realcompact
metric space, then it is realcompact. -/
private theorem realcompactSpace_of_continuous_injective_metric {M : Type u} [MetricSpace M]
    [RealcompactSpace M] [CompletelyRegularSpace X] {f : X → M}
    (hf : Continuous f) (hinj : Function.Injective f) : RealcompactSpace X := by
  classical
  have : T2Space X := T2Space.of_injective_continuous hinj hf
  have : T35Space X := ⟨⟩
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  have hF' : RealConvergent ((F.map f : Ultrafilter M) : Filter M) := fun φ ↦
    hF ⟨φ ∘ f, φ.continuous.comp hf⟩
  obtain ⟨y₀, hy₀⟩ := tendsto_of_realConvergent_of_realcompactSpace hF'
  by_cases hrange : ∃ x₀ : X, f x₀ = y₀
  · obtain ⟨x₀, rfl⟩ := hrange
    refine ⟨x₀, ?_⟩
    by_contra hnot
    rw [le_nhds_iff] at hnot
    push Not at hnot
    obtain ⟨V, hx₀V, hVo, hVnF⟩ := hnot
    have hVc : Vᶜ ∈ F := Ultrafilter.compl_mem_iff_notMem.2 hVnF
    obtain ⟨h, hhcont, hhx₀, hhV⟩ :=
      CompletelyRegularSpace.completely_regular_isOpen x₀ V hVo hx₀V
    let d : X → ℝ := fun x ↦ dist (f x) (f x₀)
    have hd_cont : Continuous d := hf.dist continuous_const
    have hd_tendsto : Tendsto d (F : Filter X) (𝓝 0) := by
      have h0 : Tendsto (fun y : M ↦ dist y (f x₀)) (F.map f : Filter M)
          (𝓝 (dist (f x₀) (f x₀))) :=
        (continuous_id.dist continuous_const).continuousAt.tendsto.comp hy₀
      simpa [d, Function.comp_def, dist_self] using h0
    let k : X → ℝ := fun x ↦ d x + (1 - (h x : ℝ))
    have hk_cont : Continuous k :=
      hd_cont.add (continuous_const.sub (continuous_subtypeVal.comp hhcont))
    have hk_pos : ∀ x : X, 0 < k x := by
      intro x
      have h1 : 0 ≤ 1 - (h x : ℝ) := sub_nonneg.2 (h x).property.2
      rcases eq_or_ne x₀ x with rfl | hne
      · have h0 : (h x₀ : ℝ) = 0 := congrArg Subtype.val hhx₀
        simp [k, d, h0]
      · have hdp : 0 < d x := dist_pos.2 (fun heq ↦ hne (hinj heq).symm)
        linarith
    have hk_zero : Tendsto k (F : Filter X) (𝓝 0) := by
      have hh_zero : Tendsto (fun x ↦ 1 - (h x : ℝ)) (F : Filter X) (𝓝 0) := by
        refine tendsto_nhds.2 fun s hs h0s ↦ Filter.mem_of_superset hVc fun x hx ↦ ?_
        have h1 : (h x : ℝ) = 1 := congrArg Subtype.val (hhV hx)
        simpa [h1] using h0s
      simpa [k] using hd_tendsto.add hh_zero
    obtain ⟨L, hL⟩ := hF ⟨fun x ↦ (k x)⁻¹, hk_cont.inv₀ fun x ↦ (hk_pos x).ne'⟩
    have hmul : Tendsto (fun x ↦ k x * (k x)⁻¹) (F : Filter X) (𝓝 (0 * L)) := hk_zero.mul hL
    have hone : (fun x ↦ k x * (k x)⁻¹) = fun _ ↦ (1 : ℝ) :=
      funext fun x ↦ mul_inv_cancel₀ (hk_pos x).ne'
    rw [hone, zero_mul] at hmul
    exact absurd (tendsto_nhds_unique tendsto_const_nhds hmul) one_ne_zero
  · exfalso
    let d : X → ℝ := fun x ↦ dist (f x) y₀
    have hd_cont : Continuous d := hf.dist continuous_const
    have hd_pos : ∀ x : X, 0 < d x := fun x ↦ dist_pos.2 fun heq ↦ hrange ⟨x, heq⟩
    have hd_zero : Tendsto d (F : Filter X) (𝓝 0) := by
      have h0 : Tendsto (fun y : M ↦ dist y y₀) (F.map f : Filter M) (𝓝 (dist y₀ y₀)) :=
        (continuous_id.dist continuous_const).continuousAt.tendsto.comp hy₀
      simpa [d, Function.comp_def, dist_self] using h0
    obtain ⟨L, hL⟩ := hF ⟨fun x ↦ (d x)⁻¹, hd_cont.inv₀ fun x ↦ (hd_pos x).ne'⟩
    have hmul : Tendsto (fun x ↦ d x * (d x)⁻¹) (F : Filter X) (𝓝 (0 * L)) := hd_zero.mul hL
    have hone : (fun x ↦ d x * (d x)⁻¹) = fun _ ↦ (1 : ℝ) :=
      funext fun x ↦ mul_inv_cancel₀ (hd_pos x).ne'
    rw [hone, zero_mul] at hmul
    exact absurd (tendsto_nhds_unique tendsto_const_nhds hmul) one_ne_zero

/-- Every completely regular submetrizable space of cardinality at most `2 ^ 𝔠` is realcompact
(Ulam, Shirota, Gillman–Jerison 8.17, Engelking 3.11.B). -/
theorem realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    [hsub : SubmetrizableSpace X] [CompletelyRegularSpace X]
    (hcard : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) : RealcompactSpace X := by
  obtain ⟨t', hle, hmet⟩ := hsub.exists_metrizable_le
  have hm : ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t' :=
    ⟨@metrizableSpaceMetric X t' hmet, rfl⟩
  obtain ⟨m, rfl⟩ := hm
  have hrc' : @RealcompactSpace X m.toUniformSpace.toTopologicalSpace :=
    @realcompactSpace_of_metricSpace_of_mk_le_two_pow_continuum X m hcard
  exact @realcompactSpace_of_continuous_injective_metric X _ X m hrc' _ id
    (@continuous_id_of_le X _ m.toUniformSpace.toTopologicalSpace hle) Function.injective_id

/-! ### Linearly orderable spaces with CCC or separability (Engelking 3.12.4) -/

/-- In a linear order with the order topology and the countable chain condition, every initial
segment `Set.Iio a` has a countable cofinal subset. -/
private theorem exists_countable_cofinal_Iio_of_ccc' {α : Type u} [LinearOrder α]
    [TopologicalSpace α] [OrderTopology α]
    (hccc : ∀ S : Set (Set α), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (a : α) : ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c := by
  classical
  by_cases hmax : ∃ m < a, ∀ b < a, b ≤ m
  · obtain ⟨m, hma, hm⟩ := hmax
    exact ⟨{m}, singleton_subset_iff.2 hma, countable_singleton m, fun b hb ↦ ⟨m, rfl, hm b hb⟩⟩
  · push Not at hmax
    let A : Set (Set α) :=
      {U | ∃ u v : α, u < v ∧ v < a ∧ U = Ioo u v ∧ U.Nonempty}
    let P : Set (Set (Set α)) := {S | S ⊆ A ∧ S.PairwiseDisjoint id}
    have hchain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ ub ∈ P, ∀ s ∈ c, s ⊆ ub := by
      intro c hcP hch
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
      · rintro U ⟨s, hsc, hUs⟩
        exact (hcP hsc).1 hUs
      · rintro U ⟨s₁, hs₁, hUs₁⟩ V ⟨s₂, hs₂, hVs₂⟩ hne
        rcases hch.total hs₁ hs₂ with h12 | h21
        · exact (hcP hs₂).2 (h12 hUs₁) hVs₂ hne
        · exact (hcP hs₁).2 hUs₁ (h21 hVs₂) hne
    obtain ⟨S, ⟨hSA, hSdisj⟩, hSmax⟩ := zorn_subset P hchain
    have hScnt : S.Countable := hccc S (fun U hU ↦ by
      obtain ⟨u, v, -, -, rfl, hne⟩ := hSA hU
      exact ⟨isOpen_Ioo, hne⟩) hSdisj
    have : Countable S := hScnt.to_subtype
    choose u v huv hva hUeq hUne using fun U : S ↦ hSA U.property
    refine ⟨range v, range_subset_iff.2 hva, countable_range v, fun b hba ↦ ?_⟩
    by_contra hnobd
    push Not at hnobd
    obtain ⟨c, hca, hbc⟩ := hmax b hba
    obtain ⟨d, hda, hcd⟩ := hmax c hca
    let W : Set α := Ioo b d
    have hWA : W ∈ A := ⟨b, d, hbc.trans hcd, hda, rfl, ⟨c, hbc, hcd⟩⟩
    have hWdisj : ∀ U ∈ S, Disjoint W U := by
      intro U hU
      rw [Set.disjoint_left]
      intro z hzW hzU
      have hUeq' : U = Ioo (u ⟨U, hU⟩) (v ⟨U, hU⟩) := hUeq ⟨U, hU⟩
      rw [hUeq'] at hzU
      have hvb : v ⟨U, hU⟩ < b := hnobd (v ⟨U, hU⟩) (mem_range_self _)
      exact (hzU.2.trans hvb).not_gt hzW.1
    have hWnot : W ∉ S := fun hWS ↦
      (Set.disjoint_left.1 (hWdisj W hWS)) ⟨hbc, hcd⟩ ⟨hbc, hcd⟩
    have hS'P : insert W S ∈ P := by
      refine ⟨insert_subset hWA hSA, ?_⟩
      rintro U (rfl | hU) V (rfl | hV) hne
      · exact absurd rfl hne
      · exact hWdisj V hV
      · exact (hWdisj U hU).symm
      · exact hSdisj hU hV hne
    have hsub : insert W S ⊆ S := hSmax hS'P (subset_insert W S)
    exact hWnot (hsub (mem_insert W S))

/-- Every linearly orderable space with the countable chain condition is first countable
(Engelking 3.12.4(a)). -/
theorem firstCountableTopology_of_linearlyOrderable_of_ccc
    (hord : ∃ o : LinearOrder X, letI := o; OrderTopology X)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    FirstCountableTopology X := by
  obtain ⟨o, ho⟩ := hord
  let _ : LinearOrder X := o
  have : OrderTopology X := ho
  refine firstCountableTopology_of_countable_cofinal (exists_countable_cofinal_Iio_of_ccc' hccc) ?_
  intro a
  have hccc_dual : ∀ S : Set (Set Xᵒᵈ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := hccc
  obtain ⟨s, hsa, hsc, hs⟩ :=
    exists_countable_cofinal_Iio_of_ccc' (α := Xᵒᵈ) hccc_dual (OrderDual.toDual a)
  exact ⟨s, hsa, hsc, fun b hb ↦ hs (OrderDual.toDual b) hb⟩

/-- Coinitial countable subset for sets with open half-open intervals `[x, y)` under CCC. -/
private theorem exists_countable_coinitial_of_isOpen_Ico {α : Type u} [LinearOrder α]
    [TopologicalSpace α]
    (hccc : ∀ S : Set (Set α), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (E : Set α) (hEopen : ∀ x ∈ E, ∀ y ∈ E, x < y → IsOpen (Ico x y)) :
    ∃ s ⊆ E, s.Countable ∧ ∀ y ∈ E, ∃ x ∈ s, x ≤ y := by
  classical
  by_cases hmin : ∃ m ∈ E, ∀ y ∈ E, m ≤ y
  · obtain ⟨m, hmE, hm⟩ := hmin
    exact ⟨{m}, singleton_subset_iff.2 hmE, countable_singleton m, fun y hy ↦ ⟨m, rfl, hm y hy⟩⟩
  · push Not at hmin
    let A : Set (Set α) := {U | ∃ a ∈ E, ∃ b ∈ E, a < b ∧ U = Ico a b}
    let P : Set (Set (Set α)) := {S | S ⊆ A ∧ S.PairwiseDisjoint id}
    have hchain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ ub ∈ P, ∀ s ∈ c, s ⊆ ub := by
      intro c hcP hch
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
      · rintro U ⟨s, hsc, hUs⟩
        exact (hcP hsc).1 hUs
      · rintro U ⟨s₁, hs₁, hUs₁⟩ V ⟨s₂, hs₂, hVs₂⟩ hne
        rcases hch.total hs₁ hs₂ with h12 | h21
        · exact (hcP hs₂).2 (h12 hUs₁) hVs₂ hne
        · exact (hcP hs₁).2 hUs₁ (h21 hVs₂) hne
    obtain ⟨S, ⟨hSA, hSdisj⟩, hSmax⟩ := zorn_subset P hchain
    have hScnt : S.Countable := hccc S (fun U hU ↦ by
      obtain ⟨a, haE, b, hbE, hab, rfl⟩ := hSA hU
      exact ⟨hEopen a haE b hbE hab, ⟨a, left_mem_Ico.2 hab⟩⟩) hSdisj
    have : Countable S := hScnt.to_subtype
    choose a haE b hbE hab hUeq using fun U : S ↦ hSA U.property
    refine ⟨range a, range_subset_iff.2 haE, countable_range a, fun y hyE ↦ ?_⟩
    by_contra hnobd
    push Not at hnobd
    obtain ⟨x, hxE, hxy⟩ := hmin y hyE
    let W : Set α := Ico x y
    have hWA : W ∈ A := ⟨x, hxE, y, hyE, hxy, rfl⟩
    have hWdisj : ∀ U ∈ S, Disjoint W U := by
      intro U hU
      rw [Set.disjoint_left]
      intro z hzW hzU
      have hUeq' : U = Ico (a ⟨U, hU⟩) (b ⟨U, hU⟩) := hUeq ⟨U, hU⟩
      rw [hUeq'] at hzU
      have hya : y < a ⟨U, hU⟩ := hnobd (a ⟨U, hU⟩) (mem_range_self _)
      exact (hzW.2.trans hya).not_ge hzU.1
    have hWnot : W ∉ S := fun hWS ↦
      (Set.disjoint_left.1 (hWdisj W hWS)) (left_mem_Ico.2 hxy) (left_mem_Ico.2 hxy)
    have hS'P : insert W S ∈ P := by
      refine ⟨insert_subset hWA hSA, ?_⟩
      rintro U (rfl | hU) V (rfl | hV) hne
      · exact absurd rfl hne
      · exact hWdisj V hV
      · exact (hWdisj U hU).symm
      · exact hSdisj hU hV hne
    exact hWnot ((hSmax hS'P (subset_insert W S)) (mem_insert W S))

/-- Cofinal countable subset for sets with open half-open intervals `(x, y]` under CCC. -/
private theorem exists_countable_cofinal_of_isOpen_Ioc {α : Type u} [LinearOrder α]
    [TopologicalSpace α]
    (hccc : ∀ S : Set (Set α), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (E : Set α) (hEopen : ∀ x ∈ E, ∀ y ∈ E, x < y → IsOpen (Ioc x y)) :
    ∃ s ⊆ E, s.Countable ∧ ∀ y ∈ E, ∃ x ∈ s, y ≤ x := by
  classical
  by_cases hmax : ∃ m ∈ E, ∀ y ∈ E, y ≤ m
  · obtain ⟨m, hmE, hm⟩ := hmax
    exact ⟨{m}, singleton_subset_iff.2 hmE, countable_singleton m, fun y hy ↦ ⟨m, rfl, hm y hy⟩⟩
  · push Not at hmax
    let A : Set (Set α) := {U | ∃ a ∈ E, ∃ b ∈ E, a < b ∧ U = Ioc a b}
    let P : Set (Set (Set α)) := {S | S ⊆ A ∧ S.PairwiseDisjoint id}
    have hchain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ ub ∈ P, ∀ s ∈ c, s ⊆ ub := by
      intro c hcP hch
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
      · rintro U ⟨s, hsc, hUs⟩
        exact (hcP hsc).1 hUs
      · rintro U ⟨s₁, hs₁, hUs₁⟩ V ⟨s₂, hs₂, hVs₂⟩ hne
        rcases hch.total hs₁ hs₂ with h12 | h21
        · exact (hcP hs₂).2 (h12 hUs₁) hVs₂ hne
        · exact (hcP hs₁).2 hUs₁ (h21 hVs₂) hne
    obtain ⟨S, ⟨hSA, hSdisj⟩, hSmax⟩ := zorn_subset P hchain
    have hScnt : S.Countable := hccc S (fun U hU ↦ by
      obtain ⟨a, haE, b, hbE, hab, rfl⟩ := hSA hU
      exact ⟨hEopen a haE b hbE hab, ⟨b, right_mem_Ioc.2 hab⟩⟩) hSdisj
    have : Countable S := hScnt.to_subtype
    choose a haE b hbE hab hUeq using fun U : S ↦ hSA U.property
    refine ⟨range b, range_subset_iff.2 hbE, countable_range b, fun y hyE ↦ ?_⟩
    by_contra hnobd
    push Not at hnobd
    obtain ⟨x, hxE, hyx⟩ := hmax y hyE
    let W : Set α := Ioc y x
    have hWA : W ∈ A := ⟨y, hyE, x, hxE, hyx, rfl⟩
    have hWdisj : ∀ U ∈ S, Disjoint W U := by
      intro U hU
      rw [Set.disjoint_left]
      intro z hzW hzU
      have hUeq' : U = Ioc (a ⟨U, hU⟩) (b ⟨U, hU⟩) := hUeq ⟨U, hU⟩
      rw [hUeq'] at hzU
      have hby : b ⟨U, hU⟩ < y := hnobd (b ⟨U, hU⟩) (mem_range_self _)
      exact (hzU.2.trans_lt hby).not_gt hzW.1
    have hWnot : W ∉ S := fun hWS ↦
      (Set.disjoint_left.1 (hWdisj W hWS)) (right_mem_Ioc.2 hyx) (right_mem_Ioc.2 hyx)
    have hS'P : insert W S ∈ P := by
      refine ⟨insert_subset hWA hSA, ?_⟩
      rintro U (rfl | hU) V (rfl | hV) hne
      · exact absurd rfl hne
      · exact hWdisj V hV
      · exact (hWdisj U hU).symm
      · exact hSdisj hU hV hne
    exact hWnot ((hSmax hS'P (subset_insert W S)) (mem_insert W S))

/-- Every open neighbourhood in an order topology contains an open order-convex neighbourhood. -/
private theorem exists_open_ordConnected_nhd {α : Type u} [LinearOrder α] [TopologicalSpace α]
    [OrderTopology α] {x : α} {u : Set α} (huo : IsOpen u) (hxu : x ∈ u) :
    ∃ J : Set α, IsOpen J ∧ x ∈ J ∧ OrdConnected J ∧ J ⊆ u := by
  have hmem : u ∈ 𝓝 x := huo.mem_nhds hxu
  rw [nhds_eq_order] at hmem
  obtain ⟨s₁, hs₁, s₂, hs₂, hsub⟩ := mem_inf_iff.1 hmem
  have h₁ : Nonempty (Iio x) →
      ∃ J₁ : Set α, IsOpen J₁ ∧ x ∈ J₁ ∧ OrdConnected J₁ ∧ J₁ ⊆ s₁ := by
    intro _
    rw [iInf_subtype', mem_iInf_of_directed] at hs₁
    · obtain ⟨⟨b, hba⟩, hb⟩ := hs₁
      exact ⟨Ioi b, isOpen_Ioi, hba, ordConnected_Ioi, hb⟩
    · intro ⟨b₁, hb₁⟩ ⟨b₂, hb₂⟩
      exact ⟨⟨max b₁ b₂, max_lt hb₁ hb₂⟩,
        principal_mono.2 (Ioi_subset_Ioi (le_max_left _ _)),
        principal_mono.2 (Ioi_subset_Ioi (le_max_right _ _))⟩
  have h₂ : Nonempty (Ioi x) →
      ∃ J₂ : Set α, IsOpen J₂ ∧ x ∈ J₂ ∧ OrdConnected J₂ ∧ J₂ ⊆ s₂ := by
    intro _
    rw [iInf_subtype', mem_iInf_of_directed] at hs₂
    · obtain ⟨⟨b, hba⟩, hb⟩ := hs₂
      exact ⟨Iio b, isOpen_Iio, hba, ordConnected_Iio, hb⟩
    · intro ⟨b₁, hb₁⟩ ⟨b₂, hb₂⟩
      exact ⟨⟨min b₁ b₂, lt_min hb₁ hb₂⟩,
        principal_mono.2 (Iio_subset_Iio (min_le_left _ _)),
        principal_mono.2 (Iio_subset_Iio (min_le_right _ _))⟩
  rcases isEmpty_or_nonempty (Iio x) with hIio | hIione
  · rcases isEmpty_or_nonempty (Ioi x) with hIoi | hIoine
    · refine ⟨univ, isOpen_univ, mem_univ x, ordConnected_univ, fun y _ ↦ ?_⟩
      have hyx : y = x := by
        rcases lt_trichotomy y x with hlt | rfl | hgt
        · exact absurd ⟨y, hlt⟩ (not_nonempty_iff.2 hIio)
        · rfl
        · exact absurd ⟨y, hgt⟩ (not_nonempty_iff.2 hIoi)
      exact hyx ▸ hxu
    · have hs₁u : s₁ = univ := by
        have : (⨅ b ∈ Iio x, 𝓟 (Ioi b)) = ⊤ :=
          iInf_eq_top.2 fun b ↦ iInf_eq_top.2 fun hb ↦ absurd ⟨b, hb⟩ (not_nonempty_iff.2 hIio)
        rw [this] at hs₁
        exact mem_top.1 hs₁
      obtain ⟨J₂, hJ₂o, hxJ₂, hJ₂c, hJ₂s⟩ := h₂ hIoine
      exact ⟨J₂, hJ₂o, hxJ₂, hJ₂c, fun y hy ↦ hsub.symm ▸ ⟨hs₁u.symm ▸ mem_univ y, hJ₂s hy⟩⟩
  · rcases isEmpty_or_nonempty (Ioi x) with hIoi | hIoine
    · have hs₂u : s₂ = univ := by
        have : (⨅ b ∈ Ioi x, 𝓟 (Iio b)) = ⊤ :=
          iInf_eq_top.2 fun b ↦ iInf_eq_top.2 fun hb ↦ absurd ⟨b, hb⟩ (not_nonempty_iff.2 hIoi)
        rw [this] at hs₂
        exact mem_top.1 hs₂
      obtain ⟨J₁, hJ₁o, hxJ₁, hJ₁c, hJ₁s⟩ := h₁ hIione
      exact ⟨J₁, hJ₁o, hxJ₁, hJ₁c, fun y hy ↦ hsub.symm ▸ ⟨hJ₁s hy, hs₂u.symm ▸ mem_univ y⟩⟩
    · obtain ⟨J₁, hJ₁o, hxJ₁, hJ₁c, hJ₁s⟩ := h₁ hIione
      obtain ⟨J₂, hJ₂o, hxJ₂, hJ₂c, hJ₂s⟩ := h₂ hIoine
      exact ⟨J₁ ∩ J₂, hJ₁o.inter hJ₂o, ⟨hxJ₁, hxJ₂⟩, hJ₁c.inter hJ₂c,
        fun y ⟨h1, h2⟩ ↦ hsub.symm ▸ ⟨hJ₁s h1, hJ₂s h2⟩⟩

/-- Helper covering the one-sided boundary piece `R_right` in a CCC linear order. -/
private theorem exists_countable_cover_right_piece {α : Type u} [LinearOrder α]
    [TopologicalSpace α] [OrderTopology α]
    (hccc : ∀ S : Set (Set α), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {U : Set (Set α)} {R V₂ : Set α} (hV₂conv : OrdConnected V₂) (hV₂disj : Disjoint R V₂)
    (J : R → Set α) (hJo : ∀ x, IsOpen (J x)) (hxJ : ∀ x, x.val ∈ J x)
    (hJc : ∀ x, OrdConnected (J x)) (uR : R → Set α) (huRU : ∀ x, uR x ∈ U)
    (hJuR : ∀ x, J x ⊆ uR x) :
    ∃ T ⊆ U, T.Countable ∧
      {x | ∃ hx : x ∈ R, (J ⟨x, hx⟩ ∩ Iio x) = ∅ ∧ (J ⟨x, hx⟩ ∩ Ioi x ∩ V₂).Nonempty} ⊆ ⋃₀ T := by
  classical
  let E : Set α :=
    {x | ∃ hx : x ∈ R, (J ⟨x, hx⟩ ∩ Iio x) = ∅ ∧ (J ⟨x, hx⟩ ∩ Ioi x ∩ V₂).Nonempty}
  have hopenIco : ∀ x ∈ E, ∀ y ∈ E, x < y → IsOpen (Ico x y) := by
    rintro x ⟨hx, hL, hRg⟩ y ⟨hy, -, hRgY⟩ hxy
    obtain ⟨z₂, ⟨hz₂J, -⟩, hz₂V₂⟩ := hRg
    obtain ⟨w₂, ⟨-, hw₂y⟩, hw₂V₂⟩ := hRgY
    have hyz₂ : y < z₂ := by
      by_contra hge
      push Not at hge
      exact Set.disjoint_left.1 hV₂disj hy (hV₂conv.out hz₂V₂ hw₂V₂ ⟨hge, hw₂y.le⟩)
    have heq : Ico x y = J ⟨x, hx⟩ ∩ Iio y := by
      ext z
      constructor
      · rintro ⟨hxz, hzy⟩
        exact ⟨(hJc ⟨x, hx⟩).out (hxJ ⟨x, hx⟩) hz₂J ⟨hxz, hzy.le.trans hyz₂.le⟩, hzy⟩
      · rintro ⟨hzJ, hzy⟩
        refine ⟨?_, hzy⟩
        by_contra hlt
        push Not at hlt
        have : z ∈ J ⟨x, hx⟩ ∩ Iio x := ⟨hzJ, hlt⟩
        rw [hL] at this
        exact this
    rw [heq]
    exact (hJo ⟨x, hx⟩).inter isOpen_Iio
  obtain ⟨s, hsE, hscnt, hscoin⟩ := exists_countable_coinitial_of_isOpen_Ico hccc E hopenIco
  have : Countable s := hscnt.to_subtype
  let f : s → Set α := fun z ↦ uR ⟨z.val, (hsE z.property).choose⟩
  refine ⟨range f, range_subset_iff.2 fun z ↦ huRU _, countable_range f, fun y hy ↦ ?_⟩
  obtain ⟨x, hxs, hxy⟩ := hscoin y hy
  refine mem_sUnion.2 ⟨f ⟨x, hxs⟩, mem_range_self _, hJuR _ ?_⟩
  obtain ⟨hx, -, hRg⟩ := hsE hxs
  obtain ⟨hyR, -, hRgY⟩ := hy
  rcases hxy.eq_or_lt with rfl | hlt
  · exact hxJ ⟨x, hx⟩
  · obtain ⟨z₂, ⟨hz₂J, -⟩, hz₂V₂⟩ := hRg
    obtain ⟨w₂, ⟨-, hw₂y⟩, hw₂V₂⟩ := hRgY
    have hyz₂ : y < z₂ := by
      by_contra hge
      push Not at hge
      exact Set.disjoint_left.1 hV₂disj hyR (hV₂conv.out hz₂V₂ hw₂V₂ ⟨hge, hw₂y.le⟩)
    exact (hJc ⟨x, hx⟩).out (hxJ ⟨x, hx⟩) hz₂J ⟨hlt.le, hyz₂.le⟩

/-- Helper covering the one-sided boundary piece `R_left` in a CCC linear order. -/
private theorem exists_countable_cover_left_piece {α : Type u} [LinearOrder α]
    [TopologicalSpace α] [OrderTopology α]
    (hccc : ∀ S : Set (Set α), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {U : Set (Set α)} {R V₁ : Set α} (hV₁conv : OrdConnected V₁) (hV₁disj : Disjoint R V₁)
    (J : R → Set α) (hJo : ∀ x, IsOpen (J x)) (hxJ : ∀ x, x.val ∈ J x)
    (hJc : ∀ x, OrdConnected (J x)) (uR : R → Set α) (huRU : ∀ x, uR x ∈ U)
    (hJuR : ∀ x, J x ⊆ uR x) :
    ∃ T ⊆ U, T.Countable ∧
      {x | ∃ hx : x ∈ R, (J ⟨x, hx⟩ ∩ Ioi x) = ∅ ∧ (J ⟨x, hx⟩ ∩ Iio x ∩ V₁).Nonempty} ⊆ ⋃₀ T := by
  classical
  let E : Set α :=
    {x | ∃ hx : x ∈ R, (J ⟨x, hx⟩ ∩ Ioi x) = ∅ ∧ (J ⟨x, hx⟩ ∩ Iio x ∩ V₁).Nonempty}
  have hopenIoc : ∀ x ∈ E, ∀ y ∈ E, x < y → IsOpen (Ioc x y) := by
    rintro x ⟨hx, -, hLx⟩ y ⟨hy, hRg, hLy⟩ hxy
    obtain ⟨z₁, ⟨hz₁J, -⟩, hz₁V₁⟩ := hLy
    obtain ⟨w₁, ⟨-, hw₁x⟩, hw₁V₁⟩ := hLx
    have hz₁x : z₁ < x := by
      by_contra hge
      push Not at hge
      exact Set.disjoint_left.1 hV₁disj hx (hV₁conv.out hw₁V₁ hz₁V₁ ⟨hw₁x.le, hge⟩)
    have heq : Ioc x y = J ⟨y, hy⟩ ∩ Ioi x := by
      ext z
      constructor
      · rintro ⟨hxz, hzy⟩
        exact ⟨(hJc ⟨y, hy⟩).out hz₁J (hxJ ⟨y, hy⟩) ⟨hz₁x.le.trans hxz.le, hzy⟩, hxz⟩
      · rintro ⟨hzJ, hxz⟩
        refine ⟨hxz, ?_⟩
        by_contra hgt
        push Not at hgt
        have : z ∈ J ⟨y, hy⟩ ∩ Ioi y := ⟨hzJ, hgt⟩
        rw [hRg] at this
        exact this
    rw [heq]
    exact (hJo ⟨y, hy⟩).inter isOpen_Ioi
  obtain ⟨s, hsE, hscnt, hscof⟩ := exists_countable_cofinal_of_isOpen_Ioc hccc E hopenIoc
  have : Countable s := hscnt.to_subtype
  let f : s → Set α := fun z ↦ uR ⟨z.val, (hsE z.property).choose⟩
  refine ⟨range f, range_subset_iff.2 fun z ↦ huRU _, countable_range f, fun y hy ↦ ?_⟩
  obtain ⟨x, hxs, hyx⟩ := hscof y hy
  refine mem_sUnion.2 ⟨f ⟨x, hxs⟩, mem_range_self _, hJuR _ ?_⟩
  obtain ⟨hx, -, hLx⟩ := hsE hxs
  obtain ⟨hyR, -, hLy⟩ := hy
  rcases hyx.eq_or_lt with rfl | hlt
  · exact hxJ ⟨y, hx⟩
  · obtain ⟨z₁, ⟨hz₁J, -⟩, hz₁V₁⟩ := hLx
    obtain ⟨w₁, ⟨-, hw₁y⟩, hw₁V₁⟩ := hLy
    have hz₁y : z₁ < y := by
      by_contra hge
      push Not at hge
      exact Set.disjoint_left.1 hV₁disj hyR (hV₁conv.out hw₁V₁ hz₁V₁ ⟨hw₁y.le, hge⟩)
    exact (hJc ⟨x, hx⟩).out hz₁J (hxJ ⟨x, hx⟩) ⟨hz₁y.le, hlt.le⟩

/-- In a CCC linearly ordered space, every family of open sets has a countable subfamily with
the same union. -/
private theorem exists_countable_subcover_union_of_ccc {α : Type u} [LinearOrder α]
    [TopologicalSpace α] [OrderTopology α]
    (hccc : ∀ S : Set (Set α), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (U : Set (Set α)) (hUo : ∀ u ∈ U, IsOpen u) :
    ∃ V ⊆ U, V.Countable ∧ ⋃₀ V = ⋃₀ U := by
  classical
  let W := ⋃₀ U
  let A : Set (Set α) :=
    {V | IsOpen V ∧ V.Nonempty ∧ OrdConnected V ∧ ∃ u ∈ U, V ⊆ u}
  let P : Set (Set (Set α)) := {S | S ⊆ A ∧ S.PairwiseDisjoint id}
  have hchain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ ub ∈ P, ∀ s ∈ c, s ⊆ ub := by
    intro c hcP hch
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro V ⟨s, hsc, hVs⟩
      exact (hcP hsc).1 hVs
    · rintro V₁ ⟨s₁, hs₁, hVs₁⟩ V₂ ⟨s₂, hs₂, hVs₂⟩ hne
      rcases hch.total hs₁ hs₂ with h12 | h21
      · exact (hcP hs₂).2 (h12 hVs₁) hVs₂ hne
      · exact (hcP hs₁).2 hVs₁ (h21 hVs₂) hne
  obtain ⟨S, ⟨hSA, hSdisj⟩, hSmax⟩ := zorn_subset P hchain
  have hScnt : S.Countable := hccc S (fun V hV ↦ ⟨(hSA hV).1, (hSA hV).2.1⟩) hSdisj
  have : Countable S := hScnt.to_subtype
  choose uS huSU hVuS using fun V : S ↦ (hSA V.property).2.2.2
  let V₀ : Set (Set α) := range uS
  have hV₀sub : V₀ ⊆ U := range_subset_iff.2 huSU
  have hV₀cnt : V₀.Countable := countable_range uS
  have hSsubV₀ : ∀ V ∈ S, V ⊆ ⋃₀ V₀ := fun V hV ↦
    (hVuS ⟨V, hV⟩).trans (subset_sUnion_of_mem (mem_range_self (⟨V, hV⟩ : S)))
  have hmeetsS : ∀ I : Set α, IsOpen I → I.Nonempty → OrdConnected I →
      (∃ u ∈ U, I ⊆ u) → ∃ V ∈ S, (I ∩ V).Nonempty := by
    intro I hIo hIne hIconv hIu
    by_contra hnone
    push Not at hnone
    have hIdisj : ∀ V ∈ S, Disjoint I V := fun V hV ↦
      Set.disjoint_iff_inter_eq_empty.2 (hnone V hV)
    have hInot : I ∉ S := fun hIS ↦ hIne.ne_empty (inter_self I ▸ hnone I hIS)
    have hS'P : insert I S ∈ P := by
      refine ⟨insert_subset ⟨hIo, hIne, hIconv, hIu⟩ hSA, ?_⟩
      rintro V₁ (rfl | hV₁) V₂ (rfl | hV₂) hne
      · exact absurd rfl hne
      · exact hIdisj V₂ hV₂
      · exact (hIdisj V₁ hV₁).symm
      · exact hSdisj hV₁ hV₂ hne
    exact hInot ((hSmax hS'P (subset_insert I S)) (mem_insert I S))
  let R : Set α := W \ ⋃₀ V₀
  have hJ : ∀ x ∈ R, ∃ J : Set α, IsOpen J ∧ x ∈ J ∧ OrdConnected J ∧ ∃ u ∈ U, J ⊆ u := by
    intro x hxR
    obtain ⟨u, huU, hxu⟩ := mem_sUnion.1 hxR.1
    obtain ⟨J, hJo, hxJ, hJc, hJu⟩ := exists_open_ordConnected_nhd (hUo u huU) hxu
    exact ⟨J, hJo, hxJ, hJc, u, huU, hJu⟩
  choose J hJo hxJ hJc uR huRU hJuR using fun x : R ↦ hJ x.val x.property
  let R_iso : Set α := {x | ∃ hx : x ∈ R, (J ⟨x, hx⟩ ∩ Iio x) = ∅ ∧ (J ⟨x, hx⟩ ∩ Ioi x) = ∅}
  have hRiso_open : ∀ x ∈ R_iso, IsOpen ({x} : Set α) := by
    rintro x ⟨hx, hL, hRg⟩
    have heq : J ⟨x, hx⟩ = {x} := by
      ext y
      constructor
      · intro hy
        rcases lt_trichotomy y x with hlt | rfl | hgt
        · have hmem : y ∈ J ⟨x, hx⟩ ∩ Iio x := ⟨hy, hlt⟩
          rw [hL] at hmem
          exact hmem.elim
        · rfl
        · have hmem : y ∈ J ⟨x, hx⟩ ∩ Ioi x := ⟨hy, hgt⟩
          rw [hRg] at hmem
          exact hmem.elim
      · rintro rfl; exact hxJ ⟨y, hx⟩
    exact heq ▸ hJo ⟨x, hx⟩
  have hRiso_cnt : R_iso.Countable := by
    have hsing : ((fun x ↦ ({x} : Set α)) '' R_iso).Countable :=
      hccc _ (by rintro _ ⟨x, hx, rfl⟩; exact ⟨hRiso_open x hx, singleton_nonempty x⟩)
        (by
          rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ hne
          exact disjoint_singleton.2 fun hxy ↦ hne (congrArg _ hxy))
    exact countable_of_injective_of_countable_image singleton_injective.injOn hsing
  let V_iso : Set (Set α) := {u | ∃ (x : R), x.val ∈ R_iso ∧ u = uR x}
  have hViso_sub : V_iso ⊆ U := by rintro _ ⟨x, -, rfl⟩; exact huRU x
  have hViso_cnt : V_iso.Countable := by
    have : Countable R_iso := hRiso_cnt.to_subtype
    have : Countable {x : R // x.val ∈ R_iso} :=
      Function.Injective.countable (f := fun z : {x : R // x.val ∈ R_iso} ↦
        (⟨z.val.val, z.property⟩ : R_iso))
        (fun a b hab ↦ Subtype.ext (Subtype.ext (congrArg (fun t : R_iso ↦ t.val) hab)))
    have heq : V_iso = range (fun x : {x : R // x.val ∈ R_iso} ↦ uR x.val) := by
      ext u
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨⟨x, hx⟩, rfl⟩
      · rintro ⟨⟨x, hx⟩, rfl⟩
        exact ⟨x, hx, rfl⟩
    rw [heq]; exact countable_range _
  let R_both (V₁ V₂ : S) : Set R :=
    {x : R | (J x ∩ Iio x.val ∩ V₁.val).Nonempty ∧ (J x ∩ Ioi x.val ∩ V₂.val).Nonempty}
  have hRboth_cov : ∀ p : S × S, ∃ T ⊆ U, T.Countable ∧ ∀ x ∈ R_both p.1 p.2, x.val ∈ ⋃₀ T := by
    rintro ⟨V₁, V₂⟩
    by_cases hne : (R_both V₁ V₂).Nonempty
    · by_cases htwo : ∃ a ∈ R_both V₁ V₂, ∃ b ∈ R_both V₁ V₂, a.val < b.val
      · obtain ⟨a, ha, b, hb, hab⟩ := htwo
        refine ⟨{uR a, uR b}, by rintro u (rfl | rfl); exacts [huRU a, huRU b],
          (countable_singleton _).insert _, fun y hy ↦ ?_⟩
        rcases le_or_gt y.val a.val with hya | hay
        · obtain ⟨z₁, ⟨hz₁J, hz₁b⟩, hz₁V₁⟩ := hb.1
          have hz₁y : z₁ < y.val := by
            obtain ⟨w₁, ⟨-, hw₁y⟩, hw₁V₁⟩ := hy.1
            by_contra hge
            push Not at hge
            have hyV₁ : y.val ∈ V₁.val := (hSA V₁.property).2.2.1.out hw₁V₁ hz₁V₁ ⟨hw₁y.le, hge⟩
            exact y.property.2 (hSsubV₀ V₁.val V₁.property hyV₁)
          have hyJb : y.val ∈ J b := (hJc b).out hz₁J (hxJ b) ⟨hz₁y.le, (hya.trans_lt hab).le⟩
          exact mem_sUnion.2 ⟨uR b, by simp, hJuR b hyJb⟩
        · obtain ⟨z₂, ⟨hz₂J, hz₂a⟩, hz₂V₂⟩ := ha.2
          have hyz₂ : y.val < z₂ := by
            obtain ⟨w₂, ⟨-, hw₂y⟩, hw₂V₂⟩ := hy.2
            by_contra hge
            push Not at hge
            have hyV₂ : y.val ∈ V₂.val := (hSA V₂.property).2.2.1.out hz₂V₂ hw₂V₂ ⟨hge, hw₂y.le⟩
            exact y.property.2 (hSsubV₀ V₂.val V₂.property hyV₂)
          have hyJa : y.val ∈ J a := (hJc a).out (hxJ a) hz₂J ⟨hay.le, hyz₂.le⟩
          exact mem_sUnion.2 ⟨uR a, by simp, hJuR a hyJa⟩
      · obtain ⟨a, ha⟩ := hne
        refine ⟨{uR a}, singleton_subset_iff.2 (huRU a), countable_singleton _, fun y hy ↦ ?_⟩
        have hya : y = a := by
          apply Subtype.ext
          rcases lt_trichotomy y.val a.val with hlt | heq | hgt
          · exact absurd ⟨y, hy, a, ha, hlt⟩ htwo
          · exact heq
          · exact absurd ⟨a, ha, y, hy, hgt⟩ htwo
        rw [hya]
        exact mem_sUnion.2 ⟨uR a, rfl, hJuR a (hxJ a)⟩
    · exact ⟨∅, empty_subset _, countable_empty, fun x hx ↦ absurd ⟨x, hx⟩ hne⟩
  choose Tboth hTboth_sub hTboth_cnt hTboth_cov using hRboth_cov
  have hRdisjS : ∀ V ∈ S, Disjoint R V := fun V hV ↦
    Set.disjoint_left.2 fun x hxR hxV ↦ hxR.2 (hSsubV₀ V hV hxV)
  choose Tright hTright_sub hTright_cnt hTright_cov using fun V₂ : S ↦
    exists_countable_cover_right_piece hccc (hSA V₂.property).2.2.1 (hRdisjS V₂.val V₂.property)
      J hJo hxJ hJc uR huRU hJuR
  choose Tleft hTleft_sub hTleft_cnt hTleft_cov using fun V₁ : S ↦
    exists_countable_cover_left_piece hccc (hSA V₁.property).2.2.1 (hRdisjS V₁.val V₁.property)
      J hJo hxJ hJc uR huRU hJuR
  let Vfinal : Set (Set α) :=
    V₀ ∪ V_iso ∪ (⋃ p : S × S, Tboth p) ∪ (⋃ V₂ : S, Tright V₂) ∪ (⋃ V₁ : S, Tleft V₁)
  refine ⟨Vfinal, ?_, ?_, subset_antisymm (sUnion_mono ?_) ?_⟩
  · refine union_subset (union_subset (union_subset (union_subset hV₀sub hViso_sub)
      (iUnion_subset hTboth_sub)) (iUnion_subset hTright_sub)) (iUnion_subset hTleft_sub)
  · exact (((hV₀cnt.union hViso_cnt).union (countable_iUnion hTboth_cnt)).union
      (countable_iUnion hTright_cnt)).union (countable_iUnion hTleft_cnt)
  · refine union_subset (union_subset (union_subset (union_subset hV₀sub hViso_sub)
      (iUnion_subset hTboth_sub)) (iUnion_subset hTright_sub)) (iUnion_subset hTleft_sub)
  · intro x hxW
    by_cases hxV₀ : x ∈ ⋃₀ V₀
    · exact sUnion_mono (subset_union_left.trans (subset_union_left.trans
        (subset_union_left.trans subset_union_left))) hxV₀
    · have hxR : x ∈ R := ⟨hxW, hxV₀⟩
      rcases (J ⟨x, hxR⟩ ∩ Iio x).eq_empty_or_nonempty with hL | hLne
      · rcases (J ⟨x, hxR⟩ ∩ Ioi x).eq_empty_or_nonempty with hRg | hRgne
        · have hmem : uR ⟨x, hxR⟩ ∈ V_iso := ⟨⟨x, hxR⟩, ⟨hxR, hL, hRg⟩, rfl⟩
          exact mem_sUnion.2 ⟨uR ⟨x, hxR⟩,
            Or.inl (Or.inl (Or.inl (Or.inr hmem))), hJuR ⟨x, hxR⟩ (hxJ ⟨x, hxR⟩)⟩
        · obtain ⟨V₂, hV₂S, hV₂m⟩ := hmeetsS (J ⟨x, hxR⟩ ∩ Ioi x)
            ((hJo ⟨x, hxR⟩).inter isOpen_Ioi) hRgne
            ((hJc ⟨x, hxR⟩).inter ordConnected_Ioi)
            ⟨uR ⟨x, hxR⟩, huRU ⟨x, hxR⟩, inter_subset_left.trans (hJuR ⟨x, hxR⟩)⟩
          have hcov := hTright_cov ⟨V₂, hV₂S⟩ ⟨hxR, hL, hV₂m⟩
          obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 hcov
          exact mem_sUnion.2 ⟨u, Or.inl (Or.inr (mem_iUnion.2 ⟨⟨V₂, hV₂S⟩, hu⟩)), hxu⟩
      · rcases (J ⟨x, hxR⟩ ∩ Ioi x).eq_empty_or_nonempty with hRg | hRgne
        · obtain ⟨V₁, hV₁S, hV₁m⟩ := hmeetsS (J ⟨x, hxR⟩ ∩ Iio x)
            ((hJo ⟨x, hxR⟩).inter isOpen_Iio) hLne
            ((hJc ⟨x, hxR⟩).inter ordConnected_Iio)
            ⟨uR ⟨x, hxR⟩, huRU ⟨x, hxR⟩, inter_subset_left.trans (hJuR ⟨x, hxR⟩)⟩
          have hcov := hTleft_cov ⟨V₁, hV₁S⟩ ⟨hxR, hRg, hV₁m⟩
          obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 hcov
          exact mem_sUnion.2 ⟨u, Or.inr (mem_iUnion.2 ⟨⟨V₁, hV₁S⟩, hu⟩), hxu⟩
        · obtain ⟨V₁, hV₁S, hV₁m⟩ := hmeetsS (J ⟨x, hxR⟩ ∩ Iio x)
            ((hJo ⟨x, hxR⟩).inter isOpen_Iio) hLne
            ((hJc ⟨x, hxR⟩).inter ordConnected_Iio)
            ⟨uR ⟨x, hxR⟩, huRU ⟨x, hxR⟩, inter_subset_left.trans (hJuR ⟨x, hxR⟩)⟩
          obtain ⟨V₂, hV₂S, hV₂m⟩ := hmeetsS (J ⟨x, hxR⟩ ∩ Ioi x)
            ((hJo ⟨x, hxR⟩).inter isOpen_Ioi) hRgne
            ((hJc ⟨x, hxR⟩).inter ordConnected_Ioi)
            ⟨uR ⟨x, hxR⟩, huRU ⟨x, hxR⟩, inter_subset_left.trans (hJuR ⟨x, hxR⟩)⟩
          have hcov := hTboth_cov (⟨V₁, hV₁S⟩, ⟨V₂, hV₂S⟩) ⟨x, hxR⟩ ⟨hV₁m, hV₂m⟩
          obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 hcov
          exact mem_sUnion.2 ⟨u, Or.inl (Or.inl (Or.inr
            (mem_iUnion.2 ⟨(⟨V₁, hV₁S⟩, ⟨V₂, hV₂S⟩), hu⟩))), hxu⟩

/-- Every linearly orderable space with the countable chain condition is hereditarily Lindelöf
(Engelking 3.12.4(c)). -/
theorem hereditarilyLindelofSpace_of_linearlyOrderable_of_ccc
    (hord : ∃ o : LinearOrder X, letI := o; OrderTopology X)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    HereditarilyLindelofSpace X := by
  classical
  obtain ⟨o, ho⟩ := hord
  let _ : LinearOrder X := o
  have : OrderTopology X := ho
  refine ⟨fun s _ ↦ ?_⟩
  rw [isLindelof_iff_countable_subcover]
  intro ι U hUo hsU
  obtain ⟨V, hVU, hVcnt, hVeq⟩ :=
    exists_countable_subcover_union_of_ccc hccc (range U) (forall_mem_range.2 hUo)
  choose idx hidx using fun v : V ↦ hVU v.property
  have : Countable V := hVcnt.to_subtype
  refine ⟨range idx, countable_range idx, fun x hxs ↦ ?_⟩
  have hxU : x ∈ ⋃₀ range U := by
    rw [sUnion_range]
    exact hsU hxs
  rw [← hVeq] at hxU
  obtain ⟨v, hvV, hxv⟩ := mem_sUnion.1 hxU
  exact mem_iUnion₂.2 ⟨idx ⟨v, hvV⟩, mem_range_self _, by rwa [hidx ⟨v, hvV⟩]⟩

/-- Every connected separable linearly orderable space is second countable. -/
theorem secondCountableTopology_of_linearlyOrderable_of_preconnected_of_separable
    [PreconnectedSpace X] [SeparableSpace X]
    (hord : ∃ o : LinearOrder X, letI := o; OrderTopology X) :
    SecondCountableTopology X := by
  classical
  obtain ⟨o, ho⟩ := hord
  let _ : LinearOrder X := o
  have : OrderTopology X := ho
  have hdense_ord : DenselyOrdered X := by
    refine ⟨fun a b hab ↦ ?_⟩
    by_contra hemp
    push Not at hemp
    have hcov : a ⋖ b := ⟨hab, fun c hac hcb ↦ (hemp c hac).not_gt hcb⟩
    have hclopen : IsClopen (Iic a) := ⟨isClosed_Iic, hcov.Iio_eq ▸ isOpen_Iio⟩
    rcases isClopen_iff.1 hclopen with h0 | h1
    · exact (h0.subset (le_refl a)).elim
    · have : b ∈ Iic a := h1.symm ▸ mem_univ b
      exact hab.not_ge this
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense X
  let B : Set (Set X) :=
    (fun p : X × X ↦ Ioo p.1 p.2) '' (D ×ˢ D) ∪ (Iio '' D) ∪ (Ioi '' D) ∪ {univ}
  have hBcnt : B.Countable :=
    (((hDcnt.prod hDcnt).image _).union (hDcnt.image _)).union (hDcnt.image _)
      |>.union (countable_singleton _)
  have hBopen : ∀ u ∈ B, IsOpen u := by
    rintro u (((⟨⟨a, b⟩, -, rfl⟩ | ⟨a, -, rfl⟩) | ⟨a, -, rfl⟩) | rfl)
    · exact isOpen_Ioo
    · exact isOpen_Iio
    · exact isOpen_Ioi
    · exact isOpen_univ
  have hBbasis : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds hBopen fun x U hxU hUo ↦ ?_
    have : Nonempty X := ⟨x⟩
    have hmem : U ∈ 𝓝 x := hUo.mem_nhds hxU
    rw [nhds_eq_order] at hmem
    obtain ⟨s₁, hs₁, s₂, hs₂, hsub⟩ := mem_inf_iff.1 hmem
    rcases isEmpty_or_nonempty (Iio x) with hIio | hIione
    · rcases isEmpty_or_nonempty (Ioi x) with hIoi | hIoine
      · refine ⟨univ, Or.inr rfl, mem_univ x, fun y _ ↦ ?_⟩
        have hyx : y = x := by
          rcases lt_trichotomy y x with hlt | rfl | hgt
          · exact absurd ⟨y, hlt⟩ (not_nonempty_iff.2 hIio)
          · rfl
          · exact absurd ⟨y, hgt⟩ (not_nonempty_iff.2 hIoi)
        exact hyx ▸ hxU
      · have hs₁u : s₁ = univ := by
          have : (⨅ b ∈ Iio x, 𝓟 (Ioi b)) = ⊤ :=
            iInf_eq_top.2 fun b ↦ iInf_eq_top.2 fun hb ↦ absurd ⟨b, hb⟩ (not_nonempty_iff.2 hIio)
          rw [this] at hs₁; exact mem_top.1 hs₁
        rw [iInf_subtype', mem_iInf_of_directed] at hs₂
        · obtain ⟨⟨b, hxb⟩, hb⟩ := hs₂
          obtain ⟨c, hxc, hcb⟩ := hdense_ord.dense x b hxb
          obtain ⟨d, hdI, hdD⟩ := hDdense.inter_open_nonempty (Ioo x b) isOpen_Ioo ⟨c, hxc, hcb⟩
          refine ⟨Iio d, Or.inl (Or.inl (Or.inr ⟨d, hdD, rfl⟩)), hdI.1, fun y hy ↦ ?_⟩
          exact hsub.symm ▸ ⟨hs₁u.symm ▸ mem_univ y, hb (hy.trans hdI.2)⟩
        · intro ⟨b₁, hb₁⟩ ⟨b₂, hb₂⟩
          exact ⟨⟨min b₁ b₂, lt_min hb₁ hb₂⟩,
            principal_mono.2 (Iio_subset_Iio (min_le_left _ _)),
            principal_mono.2 (Iio_subset_Iio (min_le_right _ _))⟩
    · rcases isEmpty_or_nonempty (Ioi x) with hIoi | hIoine
      · have hs₂u : s₂ = univ := by
          have : (⨅ b ∈ Ioi x, 𝓟 (Iio b)) = ⊤ :=
            iInf_eq_top.2 fun b ↦ iInf_eq_top.2 fun hb ↦ absurd ⟨b, hb⟩ (not_nonempty_iff.2 hIoi)
          rw [this] at hs₂; exact mem_top.1 hs₂
        rw [iInf_subtype', mem_iInf_of_directed] at hs₁
        · obtain ⟨⟨a, hax⟩, ha⟩ := hs₁
          obtain ⟨c, hac, hcx⟩ := hdense_ord.dense a x hax
          obtain ⟨d, hdI, hdD⟩ := hDdense.inter_open_nonempty (Ioo a x) isOpen_Ioo ⟨c, hac, hcx⟩
          refine ⟨Ioi d, Or.inl (Or.inr ⟨d, hdD, rfl⟩), hdI.2, fun y hy ↦ ?_⟩
          exact hsub.symm ▸ ⟨ha (hdI.1.trans hy), hs₂u.symm ▸ mem_univ y⟩
        · intro ⟨b₁, hb₁⟩ ⟨b₂, hb₂⟩
          exact ⟨⟨max b₁ b₂, max_lt hb₁ hb₂⟩,
            principal_mono.2 (Ioi_subset_Ioi (le_max_left _ _)),
            principal_mono.2 (Ioi_subset_Ioi (le_max_right _ _))⟩
      · rw [iInf_subtype', mem_iInf_of_directed] at hs₁
        · rw [iInf_subtype', mem_iInf_of_directed] at hs₂
          · obtain ⟨⟨a, hax⟩, ha⟩ := hs₁
            obtain ⟨⟨b, hxb⟩, hb⟩ := hs₂
            obtain ⟨c₁, hac₁, hc₁x⟩ := hdense_ord.dense a x hax
            obtain ⟨c₂, hxc₂, hc₂b⟩ := hdense_ord.dense x b hxb
            obtain ⟨d₁, hd₁I, hd₁D⟩ :=
              hDdense.inter_open_nonempty (Ioo a x) isOpen_Ioo ⟨c₁, hac₁, hc₁x⟩
            obtain ⟨d₂, hd₂I, hd₂D⟩ :=
              hDdense.inter_open_nonempty (Ioo x b) isOpen_Ioo ⟨c₂, hxc₂, hc₂b⟩
            refine ⟨Ioo d₁ d₂, Or.inl (Or.inl (Or.inl ⟨(d₁, d₂), ⟨hd₁D, hd₂D⟩, rfl⟩)),
              ⟨hd₁I.2, hd₂I.1⟩, fun y ⟨h1, h2⟩ ↦
                hsub.symm ▸ ⟨ha (hd₁I.1.trans h1), hb (h2.trans hd₂I.2)⟩⟩
          · intro ⟨b₁, hb₁⟩ ⟨b₂, hb₂⟩
            exact ⟨⟨min b₁ b₂, lt_min hb₁ hb₂⟩,
              principal_mono.2 (Iio_subset_Iio (min_le_left _ _)),
              principal_mono.2 (Iio_subset_Iio (min_le_right _ _))⟩
        · intro ⟨b₁, hb₁⟩ ⟨b₂, hb₂⟩
          exact ⟨⟨max b₁ b₂, max_lt hb₁ hb₂⟩,
            principal_mono.2 (Ioi_subset_Ioi (le_max_left _ _)),
            principal_mono.2 (Ioi_subset_Ioi (le_max_right _ _))⟩
  exact hBbasis.secondCountableTopology hBcnt

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.FiniteRankCover
section _Consolidated_014

/-!
# Countable paracompactness at finite Cantor–Bendixson rank

Given a decreasing sequence of closed sets with empty intersection,
choose open expansions whose closures have no common point on the last
derivative. Work backwards through the derivatives, removing the remaining
common points one discrete layer at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem limit_mem_derived {s t : Set X} (hs : IsClosed s) (ht : t ⊆ s)
    {x : X} (hx : x ∈ closure t) (h : x ∉ t) : x ∈ cbDerivedSet s :=
  ⟨closure_minimal ht hs hx, closure_mono (show t ⊆ s \ {x} from
    fun _ hy ↦ ⟨ht hy, fun he ↦ h (mem_singleton_iff.mp he ▸ hy)⟩) hx⟩

private theorem closed_level (n : ℕ) : IsClosed (cbDerivedSetIter n (univ : Set X)) := by
  induction n with
  | zero => exact isClosed_univ
  | succ n ih =>
    apply isClosed_of_closure_subset
    intro x hx
    by_contra h
    exact h (limit_mem_derived (t := cbDerivedSetIter (n+1) (univ : Set X))
      ih (fun _ hy ↦ hy.1) hx h)

private theorem avoid_level [NormalSpace X] (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (he : ⋂ n, F n = ∅) (k : ℕ)
    (G : ℕ → Set X) (ho : ∀ n, IsOpen (G n)) (hs : ∀ n, F n ⊆ G n)
    (hg : Disjoint (cbDerivedSetIter k (univ : Set X)) (⋂ n, closure (G n))) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ n, F n ⊆ U n) ∧ ⋂ n, closure (U n) = ∅ := by
  induction k generalizing G with
  | zero =>
    have he' : ⋂ n, closure (G n) = ∅ :=
      eq_empty_iff_forall_notMem.mpr fun x hx ↦ disjoint_left.mp hg (mem_univ x) hx
    exact ⟨G, ho, hs, he'⟩
  | succ k ih =>
    let S := cbDerivedSetIter k (univ : Set X)
    let B := S ∩ ⋂ n, closure (G n)
    have hb : IsClosed B := (closed_level k).inter (isClosed_iInter fun _ ↦ isClosed_closure)
    have hd (n) : IsClosed (B \ F n) := by
      apply isClosed_of_closure_subset
      intro x hx
      by_contra h
      exact disjoint_left.mp hg
        (limit_mem_derived (t := B \ F n) (closed_level k)
          (fun _ hy ↦ hy.1.1) hx h)
        (closure_minimal sdiff_subset hb hx).2
    choose W hw hfw hsub using fun n ↦ normal_exists_closure_subset (hc n)
      (hd n).isOpen_compl (fun x hx h ↦ h.2 hx)
    refine ih (fun n ↦ G n ∩ W n) (fun n ↦ (ho n).inter (hw n))
      (fun n x hx ↦ ⟨hs n hx, hfw n hx⟩) ?_
    apply disjoint_left.mpr
    intro x hx hx'
    have hxb : x ∈ B := ⟨hx, mem_iInter.mpr fun n ↦ closure_mono inter_subset_left
      (mem_iInter.mp hx' n)⟩
    have hxf : x ∈ ⋂ n, F n := mem_iInter.mpr fun n ↦ by
      by_contra h
      exact hsub n (closure_mono inter_subset_right (mem_iInter.mp hx' n)) ⟨hxb, h⟩
    exact (he ▸ hxf : x ∈ (∅ : Set X))

/-- Every normal space of finite Cantor–Bendixson rank is countably paracompact. -/
theorem countablyParacompact_of_normal_finiteRank [NormalSpace X]
    [FiniteCantorBendixsonRankSpace X] : CountablyParacompactSpace X := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc _ he
  exact avoid_level F hc he n (fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun _ ↦ subset_univ _) (by rw [hn]; simp)

end TopologyByExample

end

end _Consolidated_014
