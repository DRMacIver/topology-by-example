/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.MeasureTheory.MeasurableSpace.Basic
public import Mathlib.MeasureTheory.MeasurableSpace.Defs
public import Mathlib.Order.Filter.Finite
public import Mathlib.RingTheory.Ideal.Norm.AbsNorm
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.IsLUB
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.CompactCantorBiconnected
import all TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.CountableComplementExtension
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.NovakCofiniteExtension
import all TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SparseGapGrid
import all TopologyByExample.Spaces.SparseGapGrid
public import TopologyByExample.Spaces.SparseTwin025
import all TopologyByExample.Spaces.SparseTwin025
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.PolishSmallContinuum
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.SparseTwin012

/-!
# `TopologyByExample.Theorems.LeafBundle028`

Sparse DAG bundle of 16 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MultipleLimits
section _Consolidated_001

/-!
# Sequences with two limits in chains, extensions and doubled spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace MultipleLimits

variable {X Y : Type*} [TopologicalSpace X]

/-- An injective sequence in a common cofinite trace converges to both points. -/
theorem cofinite_trace [Infinite Y] (f : Y → X) {a b : X} (hne : a ≠ b)
    (ha : ∀ U : Set X, IsOpen U → a ∈ U → (f ⁻¹' U)ᶜ.Finite)
    (hb : ∀ U : Set X, IsOpen U → b ∈ U → (f ⁻¹' U)ᶜ.Finite) :
    ¬ UniqueSequentialLimitsSpace X := by
  intro h
  let e := Infinite.natEmbedding Y
  have ht := e.injective.tendsto_cofinite
  rw [Nat.cofinite_eq_atTop] at ht
  apply hne
  apply h.eq_of_tendsto (u := f ∘ e)
  · exact tendsto_nhds.mpr fun U ho hu ↦ ht (show f ⁻¹' U ∈ cofinite from ha U ho hu)
  · exact tendsto_nhds.mpr fun U ho hu ↦ ht (show f ⁻¹' U ∈ cofinite from hb U ho hu)

open CofiniteChain in
/-- Two points in a single cofinite link have common convergent sequences. -/
theorem chain (α : Type*) [Infinite α] : ¬ UniqueSequentialLimitsSpace (CofiniteChain α) := by
  obtain ⟨x,y,hxy⟩ := exists_pair_ne α
  exact cofinite_trace (link 0) (show link 0 x ≠ link 0 y from fun h ↦ hxy (link.inj h).2)
    (fun _ ho hu ↦ (CofiniteChain.isOpen_iff.mp ho).2 0 x hu)
    (fun _ ho hu ↦ (CofiniteChain.isOpen_iff.mp ho).2 0 y hu)

open CofiniteWithDiscreteTail in
/-- Distinct points of the tail are limits of a sequence on the cofinite line. -/
theorem tail : ¬ UniqueSequentialLimitsSpace CofiniteWithDiscreteTail := by
  apply cofinite_trace inl (inr_injective.ne (show (0 : ℕ) ≠ 1 by decide))
  all_goals
    exact fun U ho hu ↦ (CofiniteWithDiscreteTail.isOpen_iff.mp ho).resolve_left
      (Set.Nonempty.ne_empty ⟨_,hu⟩)

open Spaces.NovakCofiniteExtension in
/-- The extra summand supplies a sequence converging to every point. -/
theorem novak : ¬ UniqueSequentialLimitsSpace Space := by
  obtain ⟨a,b,h⟩ := exists_pair_ne A
  apply cofinite_trace (extra (X := NovakSpace.Carrier))
    (show extra a ≠ extra b from fun eq ↦ h (Sum.inr.inj eq))
  all_goals exact fun U ho hu ↦ ho.2 ⟨_,hu⟩

open Spaces.SparseGapGrid in
/-- A horizontal ray converges both to its starting point and to a predecessor. -/
theorem grid : ¬ UniqueSequentialLimitsSpace Spaces.SparseGapGrid.X := by
  let p : Spaces.SparseGapGrid.X := ⟨⟨0,0⟩⟩
  let q : Spaces.SparseGapGrid.X := ⟨⟨1,0⟩⟩
  have ht (x : Spaces.SparseGapGrid.X) (h : x.val ≤ q.val) :
      Tendsto (fun n : ℕ ↦ shift q n 0) atTop (𝓝 x) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    filter_upwards [Spaces.SparseGapGrid.isOpen_iff.mp ho x hu q h] with n hn
    exact hn.1
  intro h
  have he := h.eq_of_tendsto (ht p ⟨by decide, Or.inl rfl⟩) (ht q le_rfl)
  exact absurd (congrArg (fun x ↦ x.val.i) he) (by decide : (0 : ℤ) ≠ 1)

/-- A punctured neighbourhood in one copy also forced at another point. -/
theorem puncture [TopologicalSpace Y] (f : Y → X) (c : Y) {b : X} (hne : f c ≠ b)
    {u : ℕ → Y} (ht : Tendsto u atTop (𝓝[≠] c))
    (ha : ∀ U : Set X, IsOpen U → IsOpen (f ⁻¹' U))
    (hb : ∀ U : Set X, IsOpen U → b ∈ U →
      ∃ W : Set Y, IsOpen W ∧ c ∈ W ∧ ∀ y ∈ W, y ≠ c → f y ∈ U) :
    ¬ UniqueSequentialLimitsSpace X := by
  intro h
  apply hne
  apply h.eq_of_tendsto (u := f ∘ u)
  · exact ((continuous_def.mpr ha).tendsto c).comp (ht.mono_right nhdsWithin_le_nhds)
  · refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨W,hw,hc,hsub⟩ := hb U ho hu
    filter_upwards [ht (inter_mem_nhdsWithin _ (hw.mem_nhds hc))] with n hn
    exact hsub _ hn.2 hn.1

private theorem cantor_seq : ∃ u : ℕ → ℕ → Bool,
    Tendsto u atTop (𝓝[≠] (fun _ : ℕ ↦ false)) := by
  refine ⟨fun n i ↦ decide (n = i),tendsto_nhdsWithin_iff.mpr ⟨tendsto_pi_nhds.mpr ?_,?_⟩⟩
  · intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with n hn
    simp [hn.ne']
  · filter_upwards with n hn
    have he := congrFun (show (fun i ↦ decide (n = i)) = (fun _ ↦ false) from hn) n
    simp at he

open DispersionCantorChain in
/-- Points of layer zero converge to points of both layers zero and one. -/
theorem dispersion : ¬ UniqueSequentialLimitsSpace DispersionCantorChain := by
  let c : ℕ → Bool := fun _ ↦ false
  obtain ⟨u,ht⟩ := cantor_seq
  refine puncture (layer 0) c (b := layer 1 c) (by simp) ht
    (fun _ ho ↦ (DispersionCantorChain.isOpen_iff.mp ho).1 0) fun _ ho hu ↦ ?_
  obtain ⟨W,hw,hc,hh⟩ := (DispersionCantorChain.isOpen_iff.mp ho).2.2 0 c hu
  exact ⟨W,hw,hc,fun y hy h ↦ (hh y hy h).1⟩

open UltrafilterCantorChain in
/-- Points of layer one converge to points of both layers one and zero. -/
theorem ultra : ¬ UniqueSequentialLimitsSpace UltrafilterCantorChain := by
  let c : ℕ → Bool := fun _ ↦ false
  obtain ⟨u,ht⟩ := cantor_seq
  refine puncture (layer 1) c (b := layer 0 c) (by simp) ht
    (fun _ ho ↦ (UltrafilterCantorChain.isOpen_iff.mp ho).2.2.1 1) fun _ ho hu ↦ ?_
  exact ((UltrafilterCantorChain.isOpen_iff.mp ho).2.2.2.1 c hu).2

open T1NonLocallyConnectedBiconnected T1NonLocallyConnectedBiconnected.UltrafilterDoubleSpace

private theorem doubled [TopologicalSpace Y] {u : ℕ → Y} {y : Y} (ht : Tendsto u atTop (𝓝[≠] y)) :
    ¬ UniqueSequentialLimitsSpace (UltrafilterDoubleSpace Y) := by
  refine puncture base y (b := dup y) (by simp) ht
    (fun _ ho ↦ (UltrafilterDoubleSpace.isOpen_iff.mp ho).2.1) fun _ ho hu ↦ ?_
  obtain ⟨W,hw,hc,hh⟩ := ((UltrafilterDoubleSpace.isOpen_iff.mp ho).2.2 y hu).2
  exact ⟨W,hw,hc,fun _ hx h ↦ hh ⟨hx,h⟩⟩

/-- Both copies of zero are limits in the doubled rationals. -/
theorem rationals : ¬ UniqueSequentialLimitsSpace UltrafilterDoubledRationals := by
  obtain ⟨u,ht⟩ := Filter.exists_seq_tendsto (𝓝[≠] (0 : ℚ))
  exact doubled ht

/-- Fix a point of Rudin's space and use a punctured rational sequence. -/
theorem rudin : ¬ UniqueSequentialLimitsSpace UltrafilterDoubledRudinRationals := by
  obtain ⟨u,ht⟩ := Filter.exists_seq_tendsto (𝓝[≠] (0 : ℚ))
  obtain ⟨x⟩ := (inferInstance : Nonempty RudinDowker.Space)
  refine doubled (u := fun n ↦ (x,u n)) (y := (x,0)) (tendsto_nhdsWithin_iff.mpr ⟨?_,?_⟩)
  · exact tendsto_const_nhds.prodMk_nhds (ht.mono_right nhdsWithin_le_nhds)
  · filter_upwards [(tendsto_nhdsWithin_iff.mp ht).2] with n hn he
    exact hn (congrArg Prod.snd he)

end MultipleLimits

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CantorDoubleLimits
section _Consolidated_002

/-!
# Two limits from a binary expansion and other obstructions to KC

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CantorDoubleLimits

open MultipleLimits

/-- Every sequence of distinct real points converges to both added points. -/
theorem fort : ¬ UniqueSequentialLimitsSpace (ModifiedFort ℝ) := by
  refine cofinite_trace ModifiedFort.some
    (a := ModifiedFort.infty false) (b := ModifiedFort.infty true) (by nofun) ?_ ?_
  all_goals exact fun U ho hu ↦ ModifiedFort.isOpen_iff.mp ho _ hu

open Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- The sequence along the zero column converges to the apex and infinity. -/
theorem grid : ¬ UniqueSequentialLimitsSpace Point := by
  let f := fun n : ℕ ↦ Point.cell n 0
  have hi : Function.Injective f := fun _ _ h ↦ (Point.cell.inj h).1
  refine cofinite_trace f (a := Point.apex) (b := Point.infinity) (by nofun) ?_ ?_
  · intro U ho hu
    exact ((ho.2 hu).preimage hi.injOn).subset fun _ h ↦ ⟨by change (0 : ℤ) ≤ 0; exact le_rfl,h⟩
  · intro U ho hu
    exact (ho.1 hu).preimage hi.injOn

open CompactUltrafilterDoubledCantor in
/-- A punctured sequence in the base copy also tends to the twin point. -/
theorem doubled : ¬ UniqueSequentialLimitsSpace CompactUltrafilterDoubledCantor := by
  obtain ⟨u,ht⟩ := cantor_seq
  refine puncture base cantorBot (b := dup cantorBot) (by nofun) ht
    (fun _ ho ↦ (CompactUltrafilterDoubledCantor.isOpen_iff.mp ho).2.2.1) fun _ ho hu ↦ ?_
  obtain ⟨W,hw,hc,_,hh,_⟩ :=
    (CompactUltrafilterDoubledCantor.isOpen_iff.mp ho).2.2.2 cantorBot hu
  exact ⟨W,hw,hc,hh⟩

private def first (n : ℕ) := decide (n = 0)
private def rest (n : ℕ) := decide (n ≠ 0)

private theorem equal_height : cantorToUnit first = cantorToUnit rest := by
  have hf : cantorToUnit first = 1 / 2 := by
    unfold cantorToUnit
    rw [tsum_eq_single 0]
    · simp [first]
    · intro n hn
      simp [first,hn]
  have hall : cantorToUnit first + cantorToUnit rest = 1 := by
    unfold cantorToUnit
    rw [← (summable_cantorToUnit _).tsum_add (summable_cantorToUnit _)]
    refine Eq.trans ?_ hasSum_half_pow_succ.tsum_eq
    apply tsum_congr
    intro n
    by_cases hn : n = 0 <;> simp [first,rest,hn]
  linarith

private theorem limits : ∃ u : ℕ → CantorFiberSpace,
    Tendsto u atTop (𝓝 ⟨cantorBot,first⟩) ∧ Tendsto u atTop (𝓝 ⟨cantorBot,rest⟩) := by
  obtain ⟨u,ht⟩ := cantor_seq
  obtain ⟨ht,hn⟩ := tendsto_nhdsWithin_iff.mp ht
  have aux (y) (hy : cantorToUnit first = cantorToUnit y) :
      Tendsto (fun n ↦ (⟨u n,first⟩ : CantorFiberSpace)) atTop (𝓝 ⟨cantorBot,y⟩) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨A,B,J,ha,hx,_,_,_,hj,_,h⟩ := CantorFiberSpace.isOpen_iff.mp ho _ hu
    filter_upwards [ht (ha.mem_nhds hx),hn] with n h₁ h₂
    exact h _ h₁ h₂ _ (hy.symm ▸ hj)
  exact ⟨_,aux first rfl,aux rest equal_height⟩

private theorem different : (⟨cantorBot,first⟩ : CantorFiberSpace) ≠ ⟨cantorBot,rest⟩ := by
  intro h
  exact (by decide : true ≠ false) (congrArg (fun p : CantorFiberSpace ↦ p.snd 0) h)

open CompactDispersionCantor in
/-- The apex collapse does not identify the two points of height one half. -/
theorem dispersion : ¬ UniqueSequentialLimitsSpace CompactDispersionCantor := by
  intro h
  obtain ⟨u,hu,hv⟩ := limits
  have he := h.eq_of_tendsto ((continuous_mk.tendsto _).comp hu)
    ((continuous_mk.tendsto _).comp hv)
  exact different ((mk_eq_mk_of_ne_top
    (fun h ↦ Bool.false_ne_true (congrFun h 1))).mp he)

open CompactUltrafilterCantor in
/-- Both limits in the Cantor fibre space persist in the ultrafilter extension. -/
theorem ultra : ¬ UniqueSequentialLimitsSpace CompactUltrafilterCantor := by
  intro h
  obtain ⟨u,hu,hv⟩ := limits
  exact different (pt.inj (h.eq_of_tendsto ((continuous_pt.tendsto _).comp hu)
    ((continuous_pt.tendsto _).comp hv)))

/-- The compact non-Hausdorff factor has a nonclosed diagonal. -/
theorem rationalSquare : ¬ KCSpace (OnePoint ℚ × OnePoint ℚ) := by
  intro h
  have : KCSquare (OnePoint ℚ) := ⟨h⟩
  have := t2Space_of_compactSpace_of_kcSquare (X := OnePoint ℚ)
  exact OnePoint.coe_ne_infty (0 : ℚ) (OpcRationals.apply_eq_apply continuous_id _ _)

end CantorDoubleLimits

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CdhLocalConnectedness
section _Consolidated_003

/-!
# A local connectedness criterion using countable dense homogeneity

If each point lies on a nondegenerate continuum, one can close a countable
dense set under the choice of nearby points in small connected pieces.
A component of an open set with empty interior then contradicts countable
dense homogeneity, by choosing a second dense set with just one point on it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] [T2Space X] [SecondCountableTopology X]
  [CountableDenseHomogeneousSpace X] [HomogeneousSpace X]

omit [CountableDenseHomogeneousSpace X] in
private theorem dense_with_companions (hn : ¬PunctiformSpace X) :
    ∃ E : Set X, E.Countable ∧ Dense E ∧ ∀ x ∈ E, ∀ U ∈ 𝓝 x,
      ∃ y ∈ E, y ≠ x ∧ y ∈ connectedComponentIn U x := by
  classical
  obtain ⟨K,hk,hc,hne⟩ : ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ ¬ K.Subsingleton := by
    by_contra! h
    exact hn ⟨h⟩
  obtain ⟨a,ha,b,hb,hab⟩ := not_subsingleton_iff.mp hne
  obtain ⟨D,hd,hd'⟩ := exists_countable_dense X
  obtain ⟨B,hB,_,hbase⟩ := exists_countable_basis X
  have := hB.to_subtype
  have step (x : X) (V : B) : ∃ y : X, x ∈ V.val → y ≠ x ∧ y ∈ connectedComponentIn V.val x := by
    by_cases hx : x ∈ V.val
    · obtain ⟨e,he⟩ := HomogeneousSpace.out a x
      obtain ⟨S,hsv,hxs,hs,hsn⟩ := exists_small_preconnected (hk.image e.continuous)
        (IsConnected.image ⟨⟨a,ha⟩,hc⟩ e e.continuous.continuousOn)
        (fun h ↦ hab (e.injective (h (mem_image_of_mem e ha) (mem_image_of_mem e hb))))
        (show x ∈ e '' K from ⟨a,ha,he⟩) ((hbase.isOpen V.property).mem_nhds hx)
      obtain ⟨y,hy,hne⟩ := (show ∃ y ∈ S, y ≠ x by
        by_contra! h
        exact hsn fun p hp q hq ↦ (h p hp).trans (h q hq).symm)
      exact ⟨y,fun _ ↦ ⟨hne,hs.subset_connectedComponentIn hxs hsv hy⟩⟩
    exact ⟨x,fun h ↦ (hx h).elim⟩
  choose f hf using step
  let A : ℕ → Set X := Nat.rec D (fun _ S ↦ ⋃ x ∈ S, range (f x))
  have count (n : ℕ) : (A n).Countable := by
    induction n with
    | zero => exact hd
    | succ n ih => exact ih.biUnion fun x _ ↦ countable_range (f x)
  refine ⟨⋃ n, A n,countable_iUnion count,hd'.mono (subset_iUnion A 0),?_⟩
  intro x hx U hu
  obtain ⟨n,hx⟩ := mem_iUnion.mp hx
  obtain ⟨V,hV,hxV,hvu⟩ := hbase.mem_nhds_iff.mp hu
  let i : B := ⟨V,hV⟩
  obtain ⟨hne,hmem⟩ := hf x i hxV
  exact ⟨f x i, mem_iUnion.mpr ⟨n+1,mem_iUnion₂.mpr ⟨x,hx,mem_range_self i⟩⟩,
    hne,connectedComponentIn_mono x hvu hmem⟩

/-- Every component of every open set has nonempty interior under the hypotheses. -/
theorem component_interior_of_homogeneous_cdh (hn : ¬PunctiformSpace X) {V : Set X}
    (hv : IsOpen V) {x : X} (hx : x ∈ V) :
    (interior (connectedComponentIn V x)).Nonempty := by
  obtain ⟨E,he,hd,hw⟩ := dense_with_companions hn
  by_contra h
  have hc := interior_eq_empty_iff_dense_compl.mp (not_nonempty_iff_eq_empty.mp h)
  obtain ⟨D,hs,hD,hdD⟩ := hc.exists_countable_dense_subset
  obtain ⟨f,hf⟩ := CountableDenseHomogeneousSpace.out E (insert x D) he hd (hD.insert x)
    (hdD.mono (subset_insert _ _))
  obtain ⟨a,ha,rfl⟩ := (show x ∈ f '' E by rw [hf]; exact mem_insert _ _)
  obtain ⟨b,hb,hne,hb'⟩ := hw a ha _ ((hv.preimage f.continuous).mem_nhds hx)
  have hm : f b ∈ connectedComponentIn V (f a) := by
    have hh := f.continuous.continuousOn.image_connectedComponentIn_subset
      (show a ∈ f ⁻¹' V from hx) (mem_image_of_mem f hb')
    rwa [image_preimage_eq _ f.surjective] at hh
  have hbD : f b ∈ insert (f a) D := hf ▸ mem_image_of_mem f hb
  exact hs (hbD.resolve_left fun h ↦ hne (f.injective h)) hm

/-- Homogeneous countable dense homogeneous second-countable regular Hausdorff Baire spaces
are locally connected as soon as they contain a nondegenerate continuum. -/
theorem homogeneous_cdh_not_punctiform_locallyConnected [RegularSpace X] [BaireSpace X]
    (hn : ¬PunctiformSpace X) : LocallyConnectedSpace X := by
  obtain ⟨D,hd,ht⟩ := exists_countable_dense X
  obtain ⟨B,hB,_,hbase⟩ := exists_countable_basis X
  have := hd.to_subtype
  have := hB.to_subtype
  let F (i : B × D) := closure (connectedComponentIn i.1.val i.2.val)
  have hdense : Dense (⋂ i, (frontier (F i))ᶜ) := by
    refine dense_iInter_of_isOpen (fun _ ↦ isClosed_frontier.isOpen_compl) fun i ↦ ?_
    rw [← interior_eq_empty_iff_dense_compl]
    exact interior_frontier isClosed_closure
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro y U hU
  have : Nonempty X := ⟨y⟩
  obtain ⟨x,hx⟩ := hdense.nonempty
  obtain ⟨f,hf⟩ := HomogeneousSpace.out x y
  obtain ⟨V,hv,hxv,hsub⟩ := hbase.exists_closure_subset
    (show f ⁻¹' U ∈ 𝓝 x from f.continuous.continuousAt.preimage_mem_nhds (hf.symm ▸ hU))
  obtain ⟨d,hdd,hds⟩ := ht.exists_mem_open isOpen_interior
    (component_interior_of_homogeneous_cdh hn (hbase.isOpen hv) hxv)
  let i : B × D := (⟨V,hv⟩,⟨d,hdd⟩)
  have hxi : x ∈ F i := by
    apply subset_closure
    change x ∈ connectedComponentIn V d
    rw [← connectedComponentIn_eq (interior_subset hds)]
    exact mem_connectedComponentIn hxv
  have hmem : x ∈ interior (F i) := by
    by_contra h
    exact mem_iInter.mp hx i ⟨subset_closure hxi,h⟩
  refine ⟨f '' F i,?_,isPreconnected_connectedComponentIn.closure.image f
    f.continuous.continuousOn,image_subset_iff.mpr ?_⟩
  · rw [← hf]
    exact f.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hmem)
  exact (closure_mono (connectedComponentIn_subset V d)).trans hsub

end TopologyByExample.PolishSpaces

namespace TopologyByExample.PolishSpaces

open CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- A totally path disconnected Polish CDH space is punctiform. -/
theorem punctiform_of_polish_cdh_tpd [IsCompletelyMetrizableSpace X] [SeparableSpace X]
    [CountableDenseHomogeneousSpace X]
    [TotallyPathDisconnectedSpace X] : PunctiformSpace X := by
  let _ := upgradeIsCompletelyMetrizable X
  refine ⟨fun K hk hc x hx y hy ↦ ?_⟩
  obtain ⟨ho, hhom, hcdh⟩ := (CdhOrbits.decomposition X).2 x
  have hsub := hc.subset_isClopen ho ⟨x, hx, mem_orbit_self x⟩
  have hp : PunctiformSpace (orbit x) := by
    by_contra hn
    have : IsCompletelyMetrizableSpace (orbit x) := ho.isClosed.isCompletelyMetrizableSpace
    have : TotallyPathDisconnectedSpace (orbit x) :=
      TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal
    have := homogeneous_cdh_not_punctiform_locallyConnected hn
    have : DiscreteTopology (orbit x) :=
      locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
    exact hn totallyDisconnected_punctiform
  let T := (Subtype.val : orbit x → X) ⁻¹' K
  have he : Subtype.val '' T = K := image_preimage_eq_of_subset (by
    rwa [Subtype.range_val])
  have htk : IsCompact T := IsInducing.subtypeVal.isCompact_iff.mpr (he.symm ▸ hk)
  have htc : IsPreconnected T := IsInducing.subtypeVal.isPreconnected_image.mp (he.symm ▸ hc)
  exact congrArg Subtype.val (hp.out T htk htc (x := ⟨x, hsub hx⟩) hx (y := ⟨y, hsub hy⟩) hy)

end TopologyByExample.PolishSpaces

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CountableComplementExtensionBiconnected
section _Consolidated_004

/-!
# Connected rays in the countable complement extension of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CountableComplementExtension

/-- A continuous injective real function induces a continuous self-map of the countable
complement extension. -/
theorem continuous_lift_of_injective {f : ℝ → ℝ} (hf : Continuous f) (hi : Function.Injective f) :
    Continuous (fun x : CountableComplementExtension ↦ toReal.symm (f (toReal x))) := by
  apply continuous_def.mpr
  intro U hU
  obtain ⟨V, hV, C, hC, rfl⟩ := isOpen_iff.mp hU
  simpa only [preimage_sdiff, preimage_preimage, Function.comp_def, Equiv.apply_symm_apply] using
    isOpen_preimage_diff (hV.preimage hf) (hC.preimage hi)

/-- The positive and negative real rays contain disjoint nondegenerate connected subsets. -/
theorem not_biconnected : ¬ BiconnectedSpace CountableComplementExtension := by
  let f (x : CountableComplementExtension) := toReal.symm (Real.exp (toReal x))
  let g (x : CountableComplementExtension) := toReal.symm (-Real.exp (toReal x))
  have hf : Continuous f := continuous_lift_of_injective Real.continuous_exp Real.exp_injective
  have hg : Continuous g := continuous_lift_of_injective Real.continuous_exp.neg
    (neg_injective.comp Real.exp_injective)
  have hfi : Function.Injective f := toReal.symm.injective.comp (Real.exp_injective.comp
    toReal.injective)
  have hgi : Function.Injective g := toReal.symm.injective.comp (neg_injective.comp
    (Real.exp_injective.comp toReal.injective))
  let : PreconnectedSpace CountableComplementExtension := preconnectedSpace
  have hd : Disjoint (range f) (range g) := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, h⟩
    have he := toReal.symm.injective h
    change -Real.exp (toReal y) = Real.exp (toReal x) at he
    linarith [Real.exp_pos (toReal x), Real.exp_pos (toReal y)]
  intro _
  obtain ⟨x, y, hxy⟩ : ∃ x y : CountableComplementExtension, x ≠ y :=
    ⟨toReal.symm 0, toReal.symm 1, toReal.symm.injective.ne zero_ne_one⟩
  rcases BiconnectedSpace.subsingleton_or_subsingleton (isPreconnected_range hf)
      (isPreconnected_range hg) hd with h | h
  · exact hxy (hfi (h (mem_range_self x) (mem_range_self y)))
  · exact hxy (hgi (h (mem_range_self x) (mem_range_self y)))

end TopologyByExample.CountableComplementExtension

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.DenseTraceBiconnected
section _Consolidated_005

/-!
# Connected intervals in the rational and irrational extensions of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RealExtension.DenseTrace

variable {X : Type*} [TopologicalSpace X] {e : X ≃ ℝ} {D : Set ℝ}

/-- In a real-line extension with dense trace, Euclidean connected open sets remain connected. -/
theorem isPreconnected_preimage_of_isOpen (h : DenseTrace e D) {V : Set ℝ}
    (ho : IsOpen V) (hc : IsPreconnected V) : IsPreconnected (e ⁻¹' V) := by
  let f (x : e ⁻¹' V) := e x.val
  let t := induced f inferInstance
  have hr : range f = V := by
    ext r
    constructor
    · rintro ⟨x, rfl⟩
      exact x.property
    · intro hr
      exact ⟨⟨e.symm r, by simpa⟩, e.apply_symm_apply _⟩
  have hct : @PreconnectedSpace (e ⁻¹' V) t := by
    constructor
    have hi : @IsInducing _ _ t _ f := ⟨rfl⟩
    apply hi.isPreconnected_image.mp
    rwa [image_univ, hr]
  let : TopologicalSpace (e ⁻¹' V) := instTopologicalSpaceSubtype
  apply isPreconnected_iff_preconnectedSpace.mpr
  apply preconnectedSpace_of_closure_eq hct
  intro A hA
  have hAo := (ho.preimage h.continuous).isOpenEmbedding_subtypeVal.isOpenMap _ hA
  ext x
  rw [closure_subtype, closure_induced, h.closure_eq hAo]
  change e x.val ∈ closure (e '' (Subtype.val '' A)) ↔ e x.val ∈ closure (f '' A)
  rw [image_image]

/-- Every real-line extension with dense trace fails to be biconnected. -/
theorem not_biconnected (h : DenseTrace e D) : ¬ BiconnectedSpace X := by
  intro _
  let a := e ⁻¹' Iio 0
  let b := e ⁻¹' Ioi 0
  have ha : IsPreconnected a := h.isPreconnected_preimage_of_isOpen isOpen_Iio isPreconnected_Iio
  have hb : IsPreconnected b := h.isPreconnected_preimage_of_isOpen isOpen_Ioi isPreconnected_Ioi
  have hd : Disjoint a b := Set.disjoint_left.mpr fun _ h₁ h₂ ↦ lt_asymm h₁ h₂
  rcases BiconnectedSpace.subsingleton_or_subsingleton ha hb hd with hs | hs
  · have h₁ : e.symm (-1) ∈ a := by simp [a]
    have h₂ : e.symm (-2) ∈ a := by simp [a]
    exact (by norm_num : (-1 : ℝ) ≠ -2) (e.symm.injective (hs h₁ h₂))
  · have h₁ : e.symm 1 ∈ b := by simp [b]
    have h₂ : e.symm 2 ∈ b := by simp [b]
    exact (by norm_num : (1 : ℝ) ≠ 2) (e.symm.injective (hs h₁ h₂))

end TopologyByExample.RealExtension.DenseTrace

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.MathiasCones
section _Consolidated_006

/-!
# Finite stems and selective fusion

Mathias cones consist of infinite subsets with a prescribed finite initial
segment and a tail in an ultrafilter member. The fusion lemma gives simultaneous
tail containment for all finite subsets of one selective-ultrafilter member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.UltrafilterProperties

/-- Selective fusion for a family indexed by finite stems. -/
theorem IsSelective.fusion {U : Ultrafilter ℕ} (hU : IsSelective U)
    (A : Finset ℕ → Set ℕ) (hA : ∀ s, A s ∈ U) :
    ∃ H ∈ U, H ⊆ A ∅ ∧ ∀ s : Finset ℕ, (s : Set ℕ) ⊆ H →
      ∀ m ∈ H, s.sup Nat.succ ≤ m → m ∈ A s := by
  classical
  let B (n : ℕ) : Set ℕ := ⋂ s ∈ (Finset.range (n + 1)).powerset, A s
  have hB (n : ℕ) : B n ∈ U := by
    exact (Filter.biInter_finset_mem _).mpr (fun s _ ↦ hA s)
  obtain ⟨H, hH, hHB⟩ := hU.diagonalSelection B hB
  refine ⟨H ∩ A ∅, inter_mem hH (hA ∅), inter_subset_right, fun s hs m hm hsm ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with he | hne
  · simpa only [he] using hm.2
  · let n := s.max' hne
    have hn : n ∈ s := Finset.max'_mem s hne
    have hnm : n < m := lt_of_lt_of_le
      (Nat.lt_succ_of_le (le_refl n)) ((Finset.le_sup hn).trans hsm)
    have hmB := hHB n (hs hn).1 m hm.1 hnm
    have hsB : s ∈ (Finset.range (n + 1)).powerset := by
      apply Finset.mem_powerset.mpr
      intro k hk
      exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_max' s k hk))
    exact mem_iInter₂.mp hmB s hsB

end TopologyByExample.UltrafilterProperties

namespace TopologyByExample.Mathias

/-- The first possible tail coordinate after a finite stem. -/
def cut (s : Finset ℕ) : ℕ := s.sup Nat.succ

/-- An infinite subset with initial segment `s` and remaining elements in `A`. -/
def cone (s : Finset ℕ) (A : Set ℕ) : Set (Set ℕ) :=
  {X | X.Infinite ∧ (s : Set ℕ) ⊆ X ∧ X ⊆ (s : Set ℕ) ∪ (A ∩ Ici (cut s))}

/-- Every element of a finite stem lies below its cut. -/
theorem lt_cut_of_mem {s : Finset ℕ} {n : ℕ} (hn : n ∈ s) : n < cut s :=
  lt_of_lt_of_le (Nat.lt_succ_self _) (Finset.le_sup hn)

/-- Adjoining a point at or above the cut moves the cut just beyond that point. -/
theorem cut_insert {s : Finset ℕ} {n : ℕ} (hn : cut s ≤ n) :
    cut (insert n s) = n + 1 := by
  classical
  simp only [cut, Finset.sup_insert]
  exact max_eq_left (hn.trans (Nat.le_succ _))

/-- A smaller tail gives a smaller cone. -/
theorem cone_mono (s : Finset ℕ) {A B : Set ℕ} (h : A ⊆ B) : cone s A ⊆ cone s B := by
  intro X hX
  exact ⟨hX.1, hX.2.1, hX.2.2.trans (union_subset_union_right _
    (inter_subset_inter_left _ h))⟩

/-- A free ultrafilter member is infinite. -/
theorem infinite_of_mem {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    {A : Set ℕ} (hA : A ∈ U) : A.Infinite := by
  intro hfin
  exact (U : Filter ℕ).compl_notMem hA (hfree hfin.compl_mem_cofinite)

/-- Cutting off finitely many initial coordinates preserves membership in a free ultrafilter. -/
theorem tail_mem {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    {A : Set ℕ} (hA : A ∈ U) (n : ℕ) : A ∩ Ici n ∈ U := by
  apply inter_mem hA
  apply hfree
  simpa only [compl_Iio] using (finite_Iio n).compl_mem_cofinite

/-- Every cone with a free-ultrafilter tail is inhabited. -/
theorem cone_nonempty {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    (s : Finset ℕ) {A : Set ℕ} (hA : A ∈ U) : (cone s A).Nonempty := by
  refine ⟨(s : Set ℕ) ∪ (A ∩ Ici (cut s)), ?_, subset_union_left, subset_rfl⟩
  exact (infinite_of_mem hfree (tail_mem hfree hA _)).mono subset_union_right

/-- Cones with the same stem have a common member when both tails belong to one free ultrafilter. -/
theorem cone_inter_nonempty {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    (s : Finset ℕ) {A B : Set ℕ} (hA : A ∈ U) (hB : B ∈ U) :
    (cone s A ∩ cone s B).Nonempty := by
  obtain ⟨X, hX⟩ := cone_nonempty hfree s (inter_mem hA hB)
  exact ⟨X, cone_mono s inter_subset_left hX, cone_mono s inter_subset_right hX⟩

/-- Choosing the next stem point from the tail refines a cone. -/
theorem cone_insert_subset {s : Finset ℕ} {A : Set ℕ} {n : ℕ}
    (hnA : n ∈ A) (hn : cut s ≤ n) : cone (insert n s) A ⊆ cone s A := by
  intro X hX
  refine ⟨hX.1, (by exact subset_trans (by simp) hX.2.1), ?_⟩
  intro m hm
  rcases hX.2.2 hm with hms | hmA
  · rcases Finset.mem_insert.mp hms with rfl | hms
    · exact Or.inr ⟨hnA, hn⟩
    · exact Or.inl hms
  · exact Or.inr ⟨hmA.1, hn.trans ((Nat.le_succ n).trans (by
      simpa only [cut_insert hn, mem_Ici] using hmA.2))⟩

/-- Only the part of a tail at or above the stem cut affects its cone. -/
theorem cone_mono_tail (s : Finset ℕ) {A B : Set ℕ}
    (h : A ∩ Ici (cut s) ⊆ B) : cone s A ⊆ cone s B := by
  intro X hX
  refine ⟨hX.1, hX.2.1, fun n hn ↦ ?_⟩
  rcases hX.2.2 hn with hs | ha
  · exact Or.inl hs
  · exact Or.inr ⟨h ha, ha.2⟩

/-- Every member of a cone has a next point after its finite stem. -/
theorem exists_next_of_mem_cone {s : Finset ℕ} {A X : Set ℕ} (hX : X ∈ cone s A) :
    ∃ n ∈ A, cut s ≤ n ∧ X ∈ cone (insert n s) A := by
  classical
  have hex : ∃ n, n ∈ X ∧ n ∉ s :=
    (hX.1.sdiff s.finite_toSet).nonempty
  let n := Nat.find hex
  have hnX : n ∈ X := (Nat.find_spec hex).1
  have hns : n ∉ s := (Nat.find_spec hex).2
  have hnA : n ∈ A ∩ Ici (cut s) := (hX.2.2 hnX).resolve_left hns
  refine ⟨n, hnA.1, hnA.2, hX.1, ?_, ?_⟩
  · simpa only [Finset.coe_insert, insert_subset_iff] using And.intro hnX hX.2.1
  · intro m hm
    by_cases hms : m ∈ s
    · exact Or.inl (Finset.mem_insert_of_mem hms)
    by_cases hmn : m = n
    · exact Or.inl (hmn ▸ Finset.mem_insert_self n s)
    · right
      have hnm : n ≤ m := Nat.find_min' hex ⟨hm, hms⟩
      have hmA := (hX.2.2 hm).resolve_left hms
      refine ⟨hmA.1, ?_⟩
      rw [mem_Ici, cut_insert hnA.2]
      omega

/-- An infinite member of a cone has arbitrarily long finite extensions of its stem. -/
theorem exists_long_extension {s : Finset ℕ} {A X : Set ℕ} (hX : X ∈ cone s A)
    (k : ℕ) : ∃ t : Finset ℕ, (t : Set ℕ) ⊆ X \ (s : Set ℕ) ∧
      k < cut t ∧ X ∈ cone (s ∪ t) A := by
  classical
  have hex : ∃ n ∈ X, max k (cut s) ≤ n := by
    by_contra! h
    exact hX.1 ((finite_Iio (max k (cut s))).subset h)
  obtain ⟨n, hnX, hkn⟩ := hex
  have hsn : cut s ≤ n := (le_max_right _ _).trans hkn
  have hnns : n ∉ s := fun hn ↦ (not_lt_of_ge hsn) (lt_cut_of_mem hn)
  let t := (Finset.range (n + 1)).filter (fun m ↦ m ∈ X ∧ m ∉ s)
  have hnt : n ∈ t := Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.lt_succ_self _), hnX, hnns⟩
  have hct : cut t = n + 1 := by
    apply le_antisymm
    · exact Finset.sup_le fun m hm ↦ Nat.succ_le_succ
        (Nat.le_of_lt_succ (Finset.mem_range.mp (Finset.mem_filter.mp hm).1))
    · exact Finset.le_sup hnt
  have hcut : cut (s ∪ t) = n + 1 := by
    simp only [cut, Finset.sup_union]
    change max (cut s) (cut t) = n + 1
    rw [hct, max_eq_right (hsn.trans (Nat.le_succ _))]
  have htX : (t : Set ℕ) ⊆ X \ (s : Set ℕ) := fun m hm ↦
    (Finset.mem_filter.mp hm).2
  refine ⟨t, htX, ?_, hX.1, ?_, ?_⟩
  · rw [hct]
    exact Nat.lt_succ_of_le ((le_max_left _ _).trans hkn)
  · simpa only [Finset.coe_union] using union_subset hX.2.1 (htX.trans sdiff_subset)
  · intro m hmX
    by_cases hms : m ∈ s
    · exact Or.inl (Finset.mem_union_left _ hms)
    by_cases hmn : m < n + 1
    · exact Or.inl (Finset.mem_union_right _ (Finset.mem_filter.mpr
        ⟨Finset.mem_range.mpr hmn, hmX, hms⟩))
    · exact Or.inr ⟨((hX.2.2 hmX).resolve_left hms).1, by
        simpa only [hcut, mem_Ici] using le_of_not_gt hmn⟩

/-- A set of infinite subsets is completely Ramsey for an ultrafilter when each
cone has a homogeneous refinement with the same finite stem. -/
def CompletelyRamsey (U : Ultrafilter ℕ) (B : Set (Set ℕ)) : Prop :=
  ∀ s : Finset ℕ, ∀ A ∈ U, ∃ H ∈ U, H ⊆ A ∧
    (cone s H ⊆ B ∨ cone s H ⊆ Bᶜ)

/-- A Ramsey-null set can be avoided by refining the tail of every cone. -/
def RamseyNull (U : Ultrafilter ℕ) (B : Set (Set ℕ)) : Prop :=
  ∀ s : Finset ℕ, ∀ A ∈ U, ∃ H ∈ U, H ⊆ A ∧ cone s H ⊆ Bᶜ

/-- The completely Ramsey property is invariant under complementation. -/
theorem CompletelyRamsey.compl {U : Ultrafilter ℕ} {B : Set (Set ℕ)}
    (hB : CompletelyRamsey U B) : CompletelyRamsey U Bᶜ := by
  intro s A hA
  obtain ⟨H, hH, hHA, h⟩ := hB s A hA
  exact ⟨H, hH, hHA, by simpa only [compl_compl] using h.symm⟩

/-- Ramsey-null sets are completely Ramsey. -/
theorem RamseyNull.completelyRamsey {U : Ultrafilter ℕ} {B : Set (Set ℕ)}
    (hB : RamseyNull U B) : CompletelyRamsey U B := by
  intro s A hA
  obtain ⟨H, hH, hHA, h⟩ := hB s A hA
  exact ⟨H, hH, hHA, Or.inr h⟩

end TopologyByExample.Mathias

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.MathiasDecision
section _Consolidated_007

/-!
# Pure decisions for open partitions

Selective fusion stabilizes every decision that is available at a finite stem.
If a stem remains undecided, its undecided one-point extensions form an
ultrafilter member. A second fusion then handles open partitions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.Mathias
open UltrafilterProperties

/-- A set can be forced at a stem if one ultrafilter tail makes the cone homogeneous
in that set. -/
def CanForce (U : Ultrafilter ℕ) (s : Finset ℕ) (B : Set (Set ℕ)) : Prop :=
  ∃ A ∈ U, cone s A ⊆ B

/-- A stem is undecided if neither colour can be forced there. -/
def Undecided (U : Ultrafilter ℕ) (s : Finset ℕ) (B : Set (Set ℕ)) : Prop :=
  ¬CanForce U s B ∧ ¬CanForce U s Bᶜ

/-- Available decisions at all extensions of a fixed stem can be realized by one tail. -/
theorem exists_stabilizing_tail {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (s : Finset ℕ) (B : Set (Set ℕ))
    {A : Set ℕ} (hA : A ∈ U) :
    ∃ T ∈ U, T ⊆ A ∩ Ici (cut s) ∧ ∀ t : Finset ℕ, (t : Set ℕ) ⊆ T →
      (CanForce U (s ∪ t) B → cone (s ∪ t) T ⊆ B) ∧
      (CanForce U (s ∪ t) Bᶜ → cone (s ∪ t) T ⊆ Bᶜ) := by
  classical
  have hchoose (D : Set (Set ℕ)) (t : Finset ℕ) :
      ∃ C ∈ U, CanForce U (s ∪ t) D → cone (s ∪ t) C ⊆ D := by
    by_cases h : CanForce U (s ∪ t) D
    · obtain ⟨C, hC, hc⟩ := h
      exact ⟨C, hC, fun _ ↦ hc⟩
    · exact ⟨univ, univ_mem, fun hc ↦ (h hc).elim⟩
  choose P hP hp using hchoose B
  choose N hN hn using hchoose Bᶜ
  obtain ⟨H, hH, _, hHA⟩ := hU.fusion (fun t ↦ P t ∩ N t)
    (fun t ↦ inter_mem (hP t) (hN t))
  let T := H ∩ (A ∩ Ici (cut s))
  have hT : T ∈ U := inter_mem hH (tail_mem hfree hA _)
  refine ⟨T, hT, inter_subset_right, fun t ht ↦ ?_⟩
  have htail : T ∩ Ici (cut (s ∪ t)) ⊆ P t ∩ N t := by
    intro m hm
    apply hHA t (ht.trans inter_subset_left) m hm.1.1
    exact (Finset.sup_mono Finset.subset_union_right).trans hm.2
  exact ⟨fun h ↦ (cone_mono_tail (s ∪ t) (htail.trans inter_subset_left)).trans
      (hp t h),
    fun h ↦ (cone_mono_tail (s ∪ t) (htail.trans inter_subset_right)).trans (hn t h)⟩

/-- If a colour cannot be forced at a stem, its forceable immediate extensions
cannot form an ultrafilter member once available decisions have been stabilized. -/
theorem notMem_forceable_extensions {U : Ultrafilter ℕ} {s t : Finset ℕ}
    {B : Set (Set ℕ)} {T : Set ℕ} (ht : (t : Set ℕ) ⊆ T)
    (hstab : ∀ v : Finset ℕ, (v : Set ℕ) ⊆ T →
      CanForce U (s ∪ v) B → cone (s ∪ v) T ⊆ B)
    (hno : ¬CanForce U (s ∪ t) B) :
    {n | n ∈ T ∧ cut (s ∪ t) ≤ n ∧ CanForce U (s ∪ insert n t) B} ∉ U := by
  classical
  intro hD
  apply hno
  refine ⟨_, hD, fun X hX ↦ ?_⟩
  obtain ⟨n, hn, _, hnext⟩ := exists_next_of_mem_cone hX
  have hnt : (↑(insert n t) : Set ℕ) ⊆ T := by
    simpa only [Finset.coe_insert, insert_subset_iff] using And.intro hn.1 ht
  have hnextT : X ∈ cone (insert n (s ∪ t)) T :=
    cone_mono (insert n (s ∪ t))
      (A := {n | n ∈ T ∧ cut (s ∪ t) ≤ n ∧ CanForce U (s ∪ insert n t) B})
      (fun _ h ↦ h.1) hnext
  have he : insert n (s ∪ t) = s ∪ insert n t := by ext; simp
  rw [he] at hnextT
  exact hstab _ hnt hn.2.2 hnextT

/-- At an undecided stem, undecided immediate extensions form an ultrafilter member. -/
theorem undecided_extensions_mem {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    {s t : Finset ℕ} {B : Set (Set ℕ)} {T : Set ℕ} (hT : T ∈ U)
    (ht : (t : Set ℕ) ⊆ T)
    (hstab : ∀ v : Finset ℕ, (v : Set ℕ) ⊆ T →
      (CanForce U (s ∪ v) B → cone (s ∪ v) T ⊆ B) ∧
      (CanForce U (s ∪ v) Bᶜ → cone (s ∪ v) T ⊆ Bᶜ))
    (hno : Undecided U (s ∪ t) B) :
    {n | n ∈ T ∧ cut (s ∪ t) ≤ n ∧ Undecided U (s ∪ insert n t) B} ∈ U := by
  have hp := Ultrafilter.compl_mem_iff_notMem.mpr
    (notMem_forceable_extensions ht (fun v hv ↦ (hstab v hv).1) hno.1)
  have hn := Ultrafilter.compl_mem_iff_notMem.mpr
    (notMem_forceable_extensions ht (fun v hv ↦ (hstab v hv).2) hno.2)
  filter_upwards [tail_mem hfree hT (cut (s ∪ t)), hp, hn] with n hnt hnp hnn
  exact ⟨hnt.1, hnt.2, fun h ↦ hnp ⟨hnt.1, hnt.2, h⟩,
    fun h ↦ hnn ⟨hnt.1, hnt.2, h⟩⟩

/-- If no decision is possible at the initial stem, a selective tail keeps every
finite extension undecided. -/
theorem exists_all_undecided {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (s : Finset ℕ) (B : Set (Set ℕ))
    {T : Set ℕ} (hT : T ∈ U)
    (hstab : ∀ v : Finset ℕ, (v : Set ℕ) ⊆ T →
      (CanForce U (s ∪ v) B → cone (s ∪ v) T ⊆ B) ∧
      (CanForce U (s ∪ v) Bᶜ → cone (s ∪ v) T ⊆ Bᶜ))
    (hno : Undecided U s B) :
    ∃ H ∈ U, H ⊆ T ∧ ∀ t : Finset ℕ, (t : Set ℕ) ⊆ H →
      Undecided U (s ∪ t) B := by
  classical
  let E (t : Finset ℕ) : Set ℕ :=
    if (t : Set ℕ) ⊆ T ∧ Undecided U (s ∪ t) B then
      {n | n ∈ T ∧ cut (s ∪ t) ≤ n ∧ Undecided U (s ∪ insert n t) B}
    else T
  have hE (t : Finset ℕ) : E t ∈ U := by
    dsimp [E]
    split_ifs with h
    · exact undecided_extensions_mem hfree hT h.1 hstab h.2
    · exact hT
  obtain ⟨H, hH, _, hHE⟩ := hU.fusion E hE
  refine ⟨H ∩ T, inter_mem hH hT, inter_subset_right, fun t ↦ ?_⟩
  induction t using Finset.induction_on_max with
  | empty => simpa only [Finset.union_empty] using (fun _ ↦ hno)
  | insert n t hmax ih =>
    intro hnt
    have hn : n ∈ H ∩ T := hnt (Finset.mem_insert_self _ _)
    have ht : (t : Set ℕ) ⊆ H ∩ T := fun k hk ↦ hnt (Finset.mem_insert_of_mem hk)
    have htu := ih ht
    have hcut : cut t ≤ n := Finset.sup_le fun k hk ↦ Nat.succ_le_of_lt (hmax k hk)
    have hnE := hHE t (ht.trans inter_subset_left) n hn.1 hcut
    have he : (t : Set ℕ) ⊆ T ∧ Undecided U (s ∪ t) B :=
      ⟨ht.trans inter_subset_right, htu⟩
    simp only [E, ite_eq_left he] at hnE
    exact hnE.2.2

/-- A prefix-open family has arbitrarily long finite initial segments which
already determine membership of every infinite extension. -/
def PrefixOpen (B : Set (Set ℕ)) : Prop :=
  ∀ X ∈ B, X.Infinite → ∀ k : ℕ, ∃ t : Finset ℕ,
    X ∈ cone t univ ∧ k ≤ cut t ∧ cone t univ ⊆ B

/-- A pure decision exists if every positive member of a cone has a finite
extension at which the positive colour can be forced. -/
theorem canForce_or_compl_of_local {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (s : Finset ℕ) (B : Set (Set ℕ))
    {A : Set ℕ} (hA : A ∈ U)
    (hlocal : ∀ X ∈ cone s A, X ∈ B → ∃ t : Finset ℕ,
      (t : Set ℕ) ⊆ X \ (s : Set ℕ) ∧ CanForce U (s ∪ t) B) :
    CanForce U s B ∨ CanForce U s Bᶜ := by
  classical
  by_contra! hno
  obtain ⟨T, hT, hTA, hstab⟩ := exists_stabilizing_tail hU hfree s B hA
  obtain ⟨H, hH, hHT, hHu⟩ := exists_all_undecided hU hfree s B hT hstab hno
  have hnot : ¬cone s H ⊆ Bᶜ := fun h ↦ hno.2 ⟨H, hH, h⟩
  obtain ⟨X, hX, hXB⟩ := Set.not_subset.mp hnot
  have hXB : X ∈ B := not_not.mp hXB
  obtain ⟨t, htX, htB⟩ := hlocal X (cone_mono s
    (hHT.trans (hTA.trans inter_subset_left)) hX) hXB
  have htH : (t : Set ℕ) ⊆ H := by
    intro n hn
    exact ((hX.2.2 (htX hn).1).resolve_left (htX hn).2).1
  exact (hHu t htH).1 htB

/-- Prefix-open partitions have pure decisions for selective free ultrafilters. -/
theorem PrefixOpen.completelyRamsey {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {B : Set (Set ℕ)} (hB : PrefixOpen B) :
    CompletelyRamsey U B := by
  classical
  intro s A hA
  obtain ⟨T, hT, hTA, hstab⟩ := exists_stabilizing_tail hU hfree s B hA
  have hdec : CanForce U s B ∨ CanForce U s Bᶜ := by
    by_contra! hno
    obtain ⟨H, hH, _, hHu⟩ := exists_all_undecided hU hfree s B hT hstab hno
    have hnot : ¬cone s H ⊆ Bᶜ := fun h ↦ hno.2 ⟨H, hH, h⟩
    obtain ⟨X, hX, hXB⟩ := Set.not_subset.mp hnot
    have hXB : X ∈ B := not_not.mp hXB
    obtain ⟨t, htX, hst, htB⟩ := hB X hXB hX.1 (cut s)
    have hstsub : s ⊆ t := by
      intro n hn
      rcases htX.2.2 (hX.2.1 hn) with hnt | hnt
      · exact hnt
      · exact False.elim (not_le_of_gt ((lt_cut_of_mem hn).trans_le hst) hnt.2)
    have htsH : (↑(t \ s) : Set ℕ) ⊆ H := by
      intro n hn
      have hh := Finset.mem_sdiff.mp hn
      exact ((hX.2.2 (htX.2.1 hh.1)).resolve_left hh.2).1
    have htu := hHu (t \ s) htsH
    have he : s ∪ (t \ s) = t := Finset.union_sdiff_of_subset hstsub
    rw [he] at htu
    exact htu.1 ⟨univ, univ_mem, htB⟩
  refine ⟨T, hT, hTA.trans inter_subset_left, ?_⟩
  have hs := hstab ∅ (by simp)
  simp only [Finset.union_empty] at hs
  exact hdec.imp hs.1 hs.2

end TopologyByExample.Mathias

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.MathiasSigma
section _Consolidated_008

/-!
# The completely Ramsey sigma-algebra

Countable selective fusion closes the completely Ramsey sets under countable
unions, and closes the Ramsey-null ideal under countable unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.Mathias
open UltrafilterProperties

/-- Countably many completely Ramsey partitions can be decided simultaneously
at sufficiently long finite extensions of a given stem. -/
theorem exists_simultaneous_decisions {U : Ultrafilter ℕ} (hU : IsSelective U)
    (s : Finset ℕ) (B : ℕ → Set (Set ℕ)) (hB : ∀ n, CompletelyRamsey U (B n))
    {A : Set ℕ} (hA : A ∈ U) :
    ∃ H ∈ U, H ⊆ A ∧ ∀ t : Finset ℕ, (t : Set ℕ) ⊆ H →
      ∀ n < cut t, cone (s ∪ t) H ⊆ B n ∨ cone (s ∪ t) H ⊆ (B n)ᶜ := by
  classical
  choose C hC hCA hCB using fun t : Finset ℕ ↦ fun n : ℕ ↦ hB n (s ∪ t) A hA
  let D (t : Finset ℕ) : Set ℕ := A ∩ ⋂ n ∈ Finset.range (cut t), C t n
  have hD (t : Finset ℕ) : D t ∈ U :=
    inter_mem hA ((Filter.biInter_finset_mem _).mpr fun n _ ↦ hC t n)
  obtain ⟨H, hH, hHD, hHtail⟩ := hU.fusion D hD
  refine ⟨H, hH, hHD.trans inter_subset_left, fun t ht n hn ↦ ?_⟩
  have htail : H ∩ Ici (cut (s ∪ t)) ⊆ C t n := by
    intro m hm
    have hd := hHtail t ht m hm.1 ((Finset.sup_mono Finset.subset_union_right).trans hm.2)
    exact mem_iInter₂.mp hd.2 n (Finset.mem_range.mpr hn)
  exact (hCB t n).imp ((cone_mono_tail _ htail).trans) ((cone_mono_tail _ htail).trans)

/-- The completely Ramsey sets are closed under countable unions. -/
theorem CompletelyRamsey.iUnion {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {B : ℕ → Set (Set ℕ)}
    (hB : ∀ n, CompletelyRamsey U (B n)) : CompletelyRamsey U (⋃ n, B n) := by
  classical
  intro s A hA
  obtain ⟨H, hH, hHA, hdec⟩ := exists_simultaneous_decisions hU s B hB hA
  have hlocal (X : Set ℕ) (hX : X ∈ cone s H) (hXB : X ∈ ⋃ n, B n) :
      ∃ t : Finset ℕ, (t : Set ℕ) ⊆ X \ (s : Set ℕ) ∧ CanForce U (s ∪ t) (⋃ n, B n) := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hXB
    obtain ⟨t, htX, hnt, htcone⟩ := exists_long_extension hX n
    have htH : (t : Set ℕ) ⊆ H := fun m hm ↦
      ((hX.2.2 (htX hm).1).resolve_left (htX hm).2).1
    have hpos : cone (s ∪ t) H ⊆ B n := (hdec t htH n hnt).resolve_right
      (fun hneg ↦ hneg htcone hn)
    exact ⟨t, htX, H, hH, hpos.trans (subset_iUnion B n)⟩
  rcases canForce_or_compl_of_local hU hfree s (⋃ n, B n) hH hlocal with h | h
  · obtain ⟨K, hK, hk⟩ := h
    exact ⟨K ∩ A, inter_mem hK hA, inter_subset_right,
      Or.inl ((cone_mono _ inter_subset_left).trans hk)⟩
  · obtain ⟨K, hK, hk⟩ := h
    exact ⟨K ∩ A, inter_mem hK hA, inter_subset_right,
      Or.inr ((cone_mono _ inter_subset_left).trans hk)⟩

/-- Subsets of Ramsey-null sets are Ramsey-null. -/
theorem RamseyNull.mono {U : Ultrafilter ℕ} {B C : Set (Set ℕ)} (hB : RamseyNull U B)
    (hCB : C ⊆ B) : RamseyNull U C := by
  intro s A hA
  obtain ⟨H, hH, hHA, hh⟩ := hB s A hA
  exact ⟨H, hH, hHA, hh.trans (compl_subset_compl.mpr hCB)⟩

/-- A Ramsey-null set cannot contain a cone with a free-ultrafilter tail. -/
theorem RamseyNull.not_canForce {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    {B : Set (Set ℕ)} (hB : RamseyNull U B) (s : Finset ℕ) : ¬CanForce U s B := by
  rintro ⟨A, hA, hh⟩
  obtain ⟨H, hH, hHA, hneg⟩ := hB s A hA
  obtain ⟨X, hX⟩ := cone_nonempty hfree s hH
  exact hneg hX (hh (cone_mono _ hHA hX))

/-- Countable unions of Ramsey-null sets are Ramsey-null. -/
theorem RamseyNull.iUnion {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {B : ℕ → Set (Set ℕ)}
    (hB : ∀ n, RamseyNull U (B n)) : RamseyNull U (⋃ n, B n) := by
  intro s A hA
  obtain ⟨H, hH, hHA, hdec⟩ := exists_simultaneous_decisions hU s B
    (fun n ↦ (hB n).completelyRamsey) hA
  refine ⟨H, hH, hHA, fun X hX hXB ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hXB
  obtain ⟨t, htX, hnt, htcone⟩ := exists_long_extension hX n
  have htH : (t : Set ℕ) ⊆ H := fun m hm ↦
    ((hX.2.2 (htX hm).1).resolve_left (htX hm).2).1
  rcases hdec t htH n hnt with hp | hm
  · exact (hB n).not_canForce hfree (s ∪ t) ⟨H, hH, hp⟩
  · exact hm htcone hn

/-- The empty set is Ramsey-null. -/
theorem ramseyNull_empty (U : Ultrafilter ℕ) : RamseyNull U ∅ :=
  fun _ A hA ↦ ⟨A, hA, subset_rfl, by simp⟩

/-- The sigma-algebra of completely Ramsey sets associated with a selective free ultrafilter. -/
@[instance_reducible] def measurableSpace (U : Ultrafilter ℕ) (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) : MeasurableSpace (Set ℕ) where
  MeasurableSet' := CompletelyRamsey U
  measurableSet_empty := (ramseyNull_empty U).completelyRamsey
  measurableSet_compl := fun _ h ↦ h.compl
  measurableSet_iUnion := fun _ h ↦ CompletelyRamsey.iUnion hU hfree h

/-- Ramsey-null sets are closed under unions over any countable index type. -/
theorem RamseyNull.iUnion_countable {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {ι : Type*} [Countable ι]
    {B : ι → Set (Set ℕ)} (hB : ∀ i, RamseyNull U (B i)) : RamseyNull U (⋃ i, B i) := by
  classical
  cases isEmpty_or_nonempty ι with
  | inl h => simpa using ramseyNull_empty U
  | inr h =>
    let : Encodable ι := Encodable.ofCountable ι
    let f : ℕ → ι := fun n ↦ (Encodable.decode (α := ι) n).getD (Classical.choice h)
    have hf : Function.Surjective f := fun i ↦ ⟨Encodable.encode i, by simp [f]⟩
    have he : (⋃ i, B i) = ⋃ n, B (f n) := by
      ext X
      simp only [mem_iUnion]
      exact ⟨fun ⟨i, hi⟩ ↦ let ⟨n, hn⟩ := hf i; ⟨n, hn ▸ hi⟩,
        fun ⟨n, hn⟩ ↦ ⟨f n, hn⟩⟩
    rw [he]
    exact RamseyNull.iUnion hU hfree (fun n ↦ hB (f n))

/-- A completely Ramsey set is null if no positive colour can be forced at any stem. -/
theorem CompletelyRamsey.ramseyNull_of_not_canForce {U : Ultrafilter ℕ}
    {B : Set (Set ℕ)} (hB : CompletelyRamsey U B) (h : ∀ s, ¬CanForce U s B) :
    RamseyNull U B := by
  intro s A hA
  obtain ⟨H, hH, hHA, hp | hn⟩ := hB s A hA
  · exact (h s ⟨H, hH, hp⟩).elim
  · exact ⟨H, hH, hHA, hn⟩

/-- Removing a Ramsey-null subset from a completely Ramsey set preserves complete Ramseyness. -/
theorem CompletelyRamsey.of_sdiff_null {U : Ultrafilter ℕ} {B C : Set (Set ℕ)}
    (hB : CompletelyRamsey U B) (hCB : C ⊆ B) (hN : RamseyNull U (B \ C)) :
    CompletelyRamsey U C := by
  intro s A hA
  obtain ⟨H, hH, hHA, hh⟩ := hB s A hA
  obtain ⟨K, hK, hKH, hk⟩ := hN s H hH
  refine ⟨K, hK, hKH.trans hHA, ?_⟩
  rcases hh with hp | hn
  · left
    intro X hX
    by_contra hxc
    exact hk hX ⟨hp (cone_mono s hKH hX), hxc⟩
  · exact Or.inr ((cone_mono s hKH).trans (hn.trans (compl_subset_compl.mpr hCB)))

/-- The complement of a cone is prefix-open on the infinite subsets. -/
theorem prefixOpen_compl_cone (s : Finset ℕ) (A : Set ℕ) : PrefixOpen (cone s A)ᶜ := by
  classical
  intro X hX hXi k
  have hex : (∃ n ∈ s, n ∉ X) ∨ ∃ n ∈ X, n ∉ (s : Set ℕ) ∪ (A ∩ Ici (cut s)) := by
    by_contra! h
    exact hX ⟨hXi, h.1, h.2⟩
  rcases hex with ⟨n, hns, hnX⟩ | ⟨n, hnX, hnA⟩
  · have hbase : X ∈ cone ∅ univ := ⟨hXi, by simp, by
      intro n _
      exact Or.inr ⟨mem_univ _, Nat.zero_le _⟩⟩
    obtain ⟨t, htX, hkt, htcone⟩ := exists_long_extension hbase (max k n)
    have hnt : n < cut t := (le_max_right _ _).trans_lt hkt
    refine ⟨t, by simpa using htcone, (le_max_left _ _).trans hkt.le, fun Y hY hy ↦ ?_⟩
    have hnY : n ∈ Y := hy.2.1 hns
    rcases hY.2.2 hnY with hntm | hntm
    · exact hnX (htX hntm).1
    · exact (not_le_of_gt hnt) hntm.2
  · have hbase : X ∈ cone ∅ univ := ⟨hXi, by simp, by
      intro n _
      exact Or.inr ⟨mem_univ _, Nat.zero_le _⟩⟩
    obtain ⟨t, htX, hkt, htcone⟩ := exists_long_extension hbase (max k n)
    have htcone : X ∈ cone t univ := by simpa using htcone
    have hnt : n < cut t := (le_max_right _ _).trans_lt hkt
    have hntm : n ∈ t := (htcone.2.2 hnX).resolve_right (fun h ↦ (not_le_of_gt hnt) h.2)
    refine ⟨t, htcone, (le_max_left _ _).trans hkt.le, fun Y hY hy ↦ ?_⟩
    exact hnA (hy.2.2 (hY.2.1 hntm))

/-- Every individual cone is completely Ramsey for a selective free ultrafilter. -/
theorem completelyRamsey_cone {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (s : Finset ℕ) (A : Set ℕ) :
    CompletelyRamsey U (cone s A) := by
  simpa only [compl_compl] using ((prefixOpen_compl_cone s A).completelyRamsey hU hfree).compl

end TopologyByExample.Mathias

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.MathiasEnvelope
section _Consolidated_009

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
end _Consolidated_009

-- Source: TopologyByExample.Theorems.MathiasAnalytic
section _Consolidated_010

/-!
# Mathias's analytic partition theorem

For a selective free ultrafilter, every analytic or coanalytic family of infinite
subsets of the naturals has a homogeneous member of the ultrafilter. Infinite
subsets carry their usual topology as a subspace of the Cantor product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology MeasureTheory
namespace TopologyByExample.Mathias
open UltrafilterProperties

/-- The Boolean characteristic function of a subset of the naturals. -/
def encodeSet (A : Set ℕ) : ℕ → Bool := by classical exact fun n ↦ decide (n ∈ A)

/-- The subset represented by a point of the Cantor product. -/
def decodeSet (x : ℕ → Bool) : Set ℕ := {n | x n = true}

/-- Encoding a decoded Cantor point recovers that point. -/
theorem encode_decode (x : ℕ → Bool) : encodeSet (decodeSet x) = x := by
  funext n
  cases h : x n <;> simp [encodeSet, decodeSet, h]

/-- Decoding a characteristic function recovers the original subset. -/
theorem decode_encode (A : Set ℕ) : decodeSet (encodeSet A) = A := by
  ext n
  simp [encodeSet, decodeSet]

/-- Infinite subsets with the usual Cantor-product subspace topology. -/
abbrev InfiniteSubset := {x : ℕ → Bool // (decodeSet x).Infinite}

/-- A cone fixes membership of every coordinate below its stem cut. -/
theorem mem_iff_mem_stem {s : Finset ℕ} {A X : Set ℕ} (hX : X ∈ cone s A)
    {n : ℕ} (hn : n < cut s) : n ∈ X ↔ n ∈ s := by
  constructor
  · intro hx
    exact (hX.2.2 hx).resolve_right (fun h ↦ (not_le_of_gt hn) h.2)
  · exact fun hn ↦ hX.2.1 hn

/-- A Cantor-open family induces a prefix-open family of infinite subsets. -/
theorem prefixOpen_preimage_of_isOpen {B : Set (ℕ → Bool)} (hB : IsOpen B) :
    PrefixOpen (encodeSet ⁻¹' B) := by
  classical
  intro X hXB hXi k
  obtain ⟨_, ⟨y, n, rfl⟩, hXc, hcB⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hXB hB
  have hc : PiNat.cylinder (encodeSet X) n ⊆ B := by
    rwa [← PiNat.mem_cylinder_iff_eq.mp hXc] at hcB
  have hbase : X ∈ cone ∅ univ := ⟨hXi, by simp, by
    intro m _
    exact Or.inr ⟨mem_univ _, Nat.zero_le _⟩⟩
  obtain ⟨t, _, hkt, htX⟩ := exists_long_extension hbase (max k n)
  have htX : X ∈ cone t univ := by simpa using htX
  refine ⟨t, htX, (le_max_left _ _).trans hkt.le, fun Y hY ↦ hc ?_⟩
  apply PiNat.mem_cylinder_iff.mpr
  intro m hm
  have hmt : m < cut t := hm.trans_le ((le_max_right _ _).trans hkt.le)
  have he : (m ∈ Y) = (m ∈ X) := propext
    ((mem_iff_mem_stem hY hmt).trans (mem_iff_mem_stem htX hmt).symm)
  simp only [encodeSet, he]

/-- Pullbacks of Cantor-closed families are completely Ramsey. -/
theorem completelyRamsey_preimage_of_isClosed {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {B : Set (ℕ → Bool)} (hB : IsClosed B) :
    CompletelyRamsey U (encodeSet ⁻¹' B) := by
  simpa only [preimage_compl, compl_compl] using
    ((prefixOpen_preimage_of_isOpen hB.isOpen_compl).completelyRamsey hU hfree).compl

/-- The Baire-space cylinder described by a finite reversed prefix. -/
def listCylinder (s : List ℕ) : Set (ℕ → ℕ) := {f | PiNat.res f s.length = s}

/-- A finite-prefix cylinder is the union of its one-step extensions. -/
theorem listCylinder_eq_iUnion (s : List ℕ) :
    listCylinder s = ⋃ k : ℕ, listCylinder (k :: s) := by
  ext f
  simp only [listCylinder, mem_ofPred_eq, mem_iUnion, List.length_cons, PiNat.res_succ,
    List.cons.injEq]
  exact ⟨fun h ↦ ⟨f s.length, rfl, h⟩, fun ⟨_, _, h⟩ ↦ h⟩

/-- The closures of continuous images of shrinking cylinders identify the image
of their unique common branch. -/
theorem eq_of_mem_closure_images {g : (ℕ → ℕ) → (ℕ → Bool)} (hg : Continuous g)
    (f : ℕ → ℕ) {x : ℕ → Bool}
    (hx : ∀ n, x ∈ closure (g '' PiNat.cylinder f n)) : x = g f := by
  funext i
  have ho : IsOpen {a : ℕ → ℕ | g a i = g f i} :=
    (isOpen_discrete {g f i}).preimage ((continuous_apply i).comp hg)
  obtain ⟨_, ⟨a, n, rfl⟩, hf, hsub⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ ℕ)).exists_subset_of_mem_open
      (show f ∈ {a : ℕ → ℕ | g a i = g f i} from rfl) ho
  have hsub : PiNat.cylinder f n ⊆ {a : ℕ → ℕ | g a i = g f i} := by
    rwa [← PiNat.mem_cylinder_iff_eq.mp hf] at hsub
  have hc : IsClosed {z : ℕ → Bool | z i = g f i} :=
    isClosed_eq (continuous_apply i) continuous_const
  exact closure_minimal (image_subset_iff.mpr hsub) hc (hx n)

/-- Analytic families in the Cantor product are completely Ramsey for a selective
free ultrafilter. -/
theorem completelyRamsey_preimage_of_analytic {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {D : Set (ℕ → Bool)} (hD : AnalyticSet D) :
    CompletelyRamsey U (encodeSet ⁻¹' D) := by
  classical
  have hrep : D = ∅ ∨ ∃ g : (ℕ → ℕ) → (ℕ → Bool), Continuous g ∧ range g = D := by
    obtain ⟨Y, _, _, g, hg, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hD
    cases isEmpty_or_nonempty Y with
    | inl h => exact Or.inl (range_eq_empty g)
    | inr _ =>
      obtain ⟨f, hf, hsurj⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
      exact Or.inr ⟨g ∘ f, hg.comp hf, hsurj.range_comp g⟩
  rcases hrep with rfl | ⟨g, hg, rfl⟩
  · simpa only [preimage_empty] using (ramseyNull_empty U).completelyRamsey
  · let S (s : List ℕ) : Set (Set ℕ) := encodeSet ⁻¹' (g '' listCylinder s)
    let A (s : List ℕ) : Set (Set ℕ) := encodeSet ⁻¹' closure (g '' listCylinder s)
    have hroot : S [] = encodeSet ⁻¹' range g := by simp [S, listCylinder]
    rw [← hroot]
    apply completelyRamsey_of_tree hU hfree A S
    · exact fun s ↦ completelyRamsey_preimage_of_isClosed hU hfree isClosed_closure
    · exact fun s ↦ preimage_mono subset_closure
    · intro s
      simp only [S, listCylinder_eq_iUnion s, image_iUnion, preimage_iUnion]
    · intro f X hX
      have he : encodeSet X = g f := eq_of_mem_closure_images hg f (fun n ↦ by
        have hh := mem_iInter.mp hX n
        have hc : listCylinder (PiNat.res f n) = PiNat.cylinder f n := by
          simp only [listCylinder, PiNat.res_length, PiNat.cylinder_eq_res]
        simpa only [A, mem_preimage, hc] using hh)
      exact ⟨f, by simp [listCylinder], he.symm⟩

/-- Mathias's theorem for an analytic family of infinite subsets of the naturals. -/
theorem analytic_homogeneous {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {D : Set InfiniteSubset} (hD : AnalyticSet D) :
    ∃ H ∈ U, (∀ x : InfiniteSubset, decodeSet x.val ⊆ H → x ∈ D) ∨
      (∀ x : InfiniteSubset, decodeSet x.val ⊆ H → x ∉ D) := by
  have h := completelyRamsey_preimage_of_analytic hU hfree
    (hD.image_of_continuous continuous_subtypeVal)
  obtain ⟨H, hH, _, hp | hn⟩ := h ∅ univ univ_mem
  · refine ⟨H, hH, Or.inl fun x hx ↦ ?_⟩
    have hcone : decodeSet x.val ∈ cone ∅ H := ⟨x.property, by simp, fun n hn ↦
      Or.inr ⟨hx hn, Nat.zero_le _⟩⟩
    obtain ⟨y, hy, he⟩ := hp hcone
    rw [encode_decode] at he
    exact Subtype.val_injective he ▸ hy
  · refine ⟨H, hH, Or.inr fun x hx hxd ↦ ?_⟩
    have hcone : decodeSet x.val ∈ cone ∅ H := ⟨x.property, by simp, fun n hn ↦
      Or.inr ⟨hx hn, Nat.zero_le _⟩⟩
    exact hn hcone ⟨x, hxd, (encode_decode x.val).symm⟩

/-- An analytic/coanalytic two-colouring of infinite subsets has a homogeneous
member of every selective free ultrafilter. -/
theorem analytic_or_coanalytic_homogeneous {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {D : Set InfiniteSubset}
    (hD : AnalyticSet D ∨ AnalyticSet Dᶜ) :
    ∃ H ∈ U, (∀ x : InfiniteSubset, decodeSet x.val ⊆ H → x ∈ D) ∨
      (∀ x : InfiniteSubset, decodeSet x.val ⊆ H → x ∉ D) := by
  rcases hD with hp | hn
  · exact analytic_homogeneous hU hfree hp
  · obtain ⟨H, hH, hh⟩ := analytic_homogeneous hU hfree hn
    exact ⟨H, hH, by simpa only [mem_compl_iff, not_not] using hh.symm⟩

end TopologyByExample.Mathias

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.PolishGraph
section _Consolidated_011

/-!
# Polish graphs from coordinatewise approximation

A countable separating family of continuous coordinates detects equality
with the proposed graph value. Only the coordinates need to converge.
The topology of the target need not be induced by these coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Countable ι]

/-- A graph restricted to a Gδ domain is Gδ if a countable separating family of its
real coordinates are pointwise limits there of continuous functions on the ambient space. -/
theorem isGδ_graphOn_of_tendsto_coordinates {s : Set X} (hs : IsGδ s)
    {f : X → Y} {p : ι → Y → ℝ} (hp : ∀ i, Continuous (p i))
    (hsep : ∀ y z, (∀ i, p i y = p i z) → y = z)
    {u : ι → ℕ → X → ℝ} (hu : ∀ i n, Continuous (u i n))
    (h : ∀ x ∈ s, ∀ i, Tendsto (fun n ↦ u i n x) atTop (𝓝 (p i (f x)))) :
    IsGδ {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2} := by
  let V (i : ι) (k n : ℕ) := {z : X × Y | dist (u i n z.1) (p i z.2) < 1 / (k + 1 : ℝ)}
  have ho (i : ι) (k n : ℕ) : IsOpen (V i k n) :=
    isOpen_lt (((hu i n).comp continuous_fst).dist ((hp i).comp continuous_snd)) continuous_const
  suffices {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2} =
      Prod.fst ⁻¹' s ∩ ⋂ i, ⋂ k, ⋂ N, ⋃ n ≥ N, V i k n by
    rw [this]
    exact (hs.preimage continuous_fst).inter (IsGδ.iInter fun i ↦ IsGδ.iInter fun k ↦
      IsGδ.iInter_of_isOpen fun _ ↦ isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ho i k n)
  ext z
  simp only [mem_ofPred_eq, mem_inter_iff, mem_preimage, mem_iInter, mem_iUnion, V]
  refine and_congr_right fun hz ↦ ⟨fun he i k N ↦ ?_, fun H ↦ hsep _ _ fun i ↦ ?_⟩
  · rw [← he]
    obtain ⟨m, hm⟩ := eventually_atTop.1
      (Metric.tendsto_nhds.1 (h _ hz i) (1 / (k + 1 : ℝ)) (by positivity))
    exact ⟨max m N, le_max_right .., hm _ (le_max_left ..)⟩
  · by_contra hne
    have hd := half_pos (dist_pos.mpr hne)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hd
    obtain ⟨N, hN⟩ := eventually_atTop.1 (Metric.tendsto_nhds.1 (h _ hz i) _ hd)
    obtain ⟨n, hn, hnk⟩ := H i k N
    have hh := dist_triangle_left (p i (f z.1)) (p i z.2) (u i n z.1)
    have ha := hN n hn
    change dist (u i n z.1) _ < _ at ha
    linarith

/-- Countably many exceptional inputs are allowed when the graph over them is closed. -/
theorem polishSpace_graph_of_tendsto_coordinates [PolishSpace X] [PolishSpace Y]
    {s : Set X} (hs : s.Countable) {f : X → Y}
    (hc : IsClosed {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2})
    {p : ι → Y → ℝ} (hp : ∀ i, Continuous (p i))
    (hsep : ∀ y z, (∀ i, p i y = p i z) → y = z)
    {u : ι → ℕ → X → ℝ} (hu : ∀ i n, Continuous (u i n))
    (h : ∀ x ∈ sᶜ, ∀ i, Tendsto (fun n ↦ u i n x) atTop (𝓝 (p i (f x)))) :
    PolishSpace (Function.graph f) := by
  have he : Function.graph f = {z : X × Y | z.1 ∈ s ∧ f z.1 = z.2} ∪
      {z : X × Y | z.1 ∈ sᶜ ∧ f z.1 = z.2} := by
    ext z
    by_cases hz : z.1 ∈ s <;> simp [Function.graph, hz]
  rw [he]
  exact (hc.isGδ.union (isGδ_graphOn_of_tendsto_coordinates hs.isGδ_compl hp hsep hu h)).polishSpace

/-- A continuous bijection whose inverse preserves connected Polish subspaces reflects
and preserves total disconnectedness on Gδ sets. This applies simultaneously to the
complements of all countable sets in a Polish space. -/
theorem isTotallyDisconnected_preimage_iff_of_preconnected_lifts [PolishSpace X]
    (f : Y → X) (hf : Continuous f) (hb : Function.Bijective f)
    (hlift : ∀ C : Set X, PolishSpace C → IsPreconnected C → IsPreconnected (f ⁻¹' C))
    {s : Set X} (hs : IsGδ s) :
    IsTotallyDisconnected (f ⁻¹' s) ↔ IsTotallyDisconnected s := by
  constructor
  · intro ht t hts htc x hx y hy
    let C := connectedComponentIn s x
    have hC : IsGδ C := by
      obtain ⟨F, hF, he⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range
        (s := connectedComponent (⟨x, hts hx⟩ : s)) isClosed_connectedComponent
      unfold C
      rw [connectedComponentIn_eq_image (hts hx), he, Subtype.range_coe]
      exact hF.isGδ.inter hs
    have hsub : t ⊆ C := htc.subset_connectedComponentIn hx hts
    have hsmall := ht _ (preimage_mono (connectedComponentIn_subset s x))
      (hlift C hC.polishSpace isPreconnected_connectedComponentIn)
    obtain ⟨a, ha⟩ := hb.surjective x
    obtain ⟨b, hb'⟩ := hb.surjective y
    exact ha.symm.trans ((congrArg f (hsmall (x := a) (y := b)
      (show f a ∈ C from ha.symm ▸ hsub hx) (show f b ∈ C from hb'.symm ▸ hsub hy))).trans hb')
  · intro ht t hts htc x hx y hy
    exact hb.injective (ht _ (image_subset_iff.mpr hts) (htc.image f hf.continuousOn)
      (mem_image_of_mem f hx) (mem_image_of_mem f hy))

end TopologyByExample

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.PolishLineCompact
section _Consolidated_012

/-!
# Connected homogeneous spaces with a compact summand

A nontrivial connected homogeneous subspace of a linearly ordered space has no
endpoints. If it is closed, its complement cannot be both nonempty and compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.PolishSpaces

private theorem no_top_of_homogeneous {X : Type*} [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] [PreconnectedSpace X] [HomogeneousSpace X] [Nontrivial X]
    {t : X} (ht : IsTop t) : False := by
  have : DenselyOrdered X := denselyOrdered_of_preconnectedSpace
  obtain ⟨a, ha⟩ := exists_ne t
  obtain ⟨b, hab, hbt⟩ := exists_between (lt_of_le_of_ne (ht a) ha)
  obtain ⟨h, hh⟩ := HomogeneousSpace.out t b
  let c := max (h.symm a) (h.symm t)
  have hlt {z : X} (hz : z ≠ b) : h.symm z < t := by
    refine lt_of_le_of_ne (ht _) fun he ↦ hz ?_
    rw [← hh, ← he, h.apply_symm_apply]
  have hc : c < t := max_lt (hlt hab.ne) (hlt hbt.ne')
  let f (x : X) := h (min x c)
  have hf : Continuous f := h.continuous.comp (continuous_id.min continuous_const)
  have hfa : f (h.symm a) = a := by
    simp only [f, c, min_eq_left (le_max_left _ _), h.apply_symm_apply]
  have hft : f (h.symm t) = t := by
    simp only [f, c, min_eq_left (le_max_right _ _), h.apply_symm_apply]
  obtain ⟨z, hz⟩ := intermediate_value_univ (h.symm a) (h.symm t) hf
    (show b ∈ Icc (f (h.symm a)) (f (h.symm t)) by rw [hfa, hft]; exact ⟨hab.le, hbt.le⟩)
  exact (lt_of_le_of_lt (min_le_right z c) hc).ne (h.injective (hz.trans hh.symm))

private theorem no_complement_above {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] {s : Set Y} [Nontrivial s] [HomogeneousSpace s]
    (hs : IsPreconnected s) (hc : IsClosed s) (hk : IsCompact sᶜ)
    {x y : Y} (hx : x ∈ s) (hy : y ∉ s) (hge : x ≤ y) : False := by
  have : OrdConnected s := hs.ordConnected
  have : PreconnectedSpace s := isPreconnected_iff_preconnectedSpace.mp hs
  obtain ⟨p, hp⟩ := (hk.inter_right isClosed_Ici).exists_isLeast ⟨y, hy, hge⟩
  have hn : p ∉ s := hp.1.1
  have hlub : IsLUB s p := by
    constructor
    · intro z hz
      exact le_of_not_gt fun h ↦ hn (hs.Icc_subset hx hz ⟨hp.1.2, h.le⟩)
    · intro b hb
      refine hp.2 ⟨?_, hb hx⟩
      intro h
      exact no_top_of_homogeneous (t := (⟨b, h⟩ : s)) (fun z ↦ hb z.property)
  exact hn (hlub.mem_of_isClosed ⟨x, hx⟩ hc)

private theorem compact_complement_empty {X Y : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [HomogeneousSpace X] [Nontrivial X]
    [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y]
    {f : X → Y} (hf : Topology.IsEmbedding f) (hc : IsClosed (range f))
    (hk : IsCompact (range f)ᶜ) {y : Y} (hy : y ∉ range f) : False := by
  have hnt : Nontrivial (range f) := hf.toHomeomorph.injective.nontrivial
  have hhom := Homeomorph.homogeneousSpace_of_homeomorph hf.toHomeomorph
  have hs := isPreconnected_range hf.continuous
  obtain ⟨x, hx⟩ := range_nonempty f
  rcases le_total x y with h | h
  · exact no_complement_above hs hc hk hx hy h
  · exact @no_complement_above Yᵒᵈ _ _ _ (range f) hnt hhom hs hc hk x y hx hy h

/-- The topological sum of a connected homogeneous noncompact space and any
nonempty compact space is not linearly orderable. -/
theorem homogeneousSumCompact_not_linearlyOrderable {X K : Type*} [TopologicalSpace X]
    [TopologicalSpace K] [PreconnectedSpace X] [HomogeneousSpace X]
    [Nonempty K] [CompactSpace K] (hn : ¬CompactSpace X) :
    ¬∃ o : LinearOrder (X ⊕ K), @OrderTopology (X ⊕ K) _ o.toPreorder := by
  rintro ⟨o, ho⟩
  obtain ⟨k⟩ := ‹Nonempty K›
  rcases subsingleton_or_nontrivial X with h | h
  · exact hn inferInstance
  refine @compact_complement_empty X (X ⊕ K) _ _ _ h _ o ho Sum.inl .inl
    isClosed_range_inl ?_ (Sum.inr k) ?_
  · rw [compl_range_inl]
    exact isCompact_range continuous_inr
  · rintro ⟨x, h⟩
    exact Sum.inl_ne_inr h

end TopologyByExample.PolishSpaces

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.OrderNoMax
section _Consolidated_013

/-!
# Moving a gap to the end of an order

A noncompact linearly ordered space with both endpoints has a gap. Interchanging
the two sides of this gap gives a compatible order without a maximum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private theorem exists_gap [o : LinearOrder X] [OrderTopology X]
    (hn : ¬ CompactSpace X) (a b : X) (ha : ∀ x, a ≤ x) (hb : ∀ x, x ≤ b) :
    ∃ s : Set X, ¬ ∃ x, IsLUB s x := by
  by_contra! h
  let _ : SupSet X := ⟨fun s ↦ Classical.choose (h s)⟩
  let L : CompleteLattice X := completeLatticeOfSup X fun s ↦ Classical.choose_spec (h s)
  let _ : CompleteLattice X := L
  let _ : ConditionallyCompleteLinearOrder X :=
    { L.toConditionallyCompleteLattice with
      toOrd := o.toOrd
      le_total := o.le_total
      toDecidableLE := o.toDecidableLE
      toDecidableEq := o.toDecidableEq
      toDecidableLT := o.toDecidableLT
      csSup_of_not_bddAbove := fun _ hs ↦ absurd ⟨b, fun x _ ↦ hb x⟩ hs
      csInf_of_not_bddBelow := fun _ hs ↦ absurd ⟨a, fun x _ ↦ ha x⟩ hs
      compare_eq_compareOfLessAndEq := o.compare_eq_compareOfLessAndEq }
  have he : Icc a b = univ := eq_univ_of_forall fun x ↦ ⟨ha x, hb x⟩
  exact hn ⟨he ▸ (isCompact_Icc (a := a) (b := b))⟩

/-- Every noncompact linearly orderable space has a compatible order with no maximum. -/
theorem exists_order_noMax_of_noncompact (hn : ¬ CompactSpace X)
    (hX : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder ∧ (∀ x : X, ∃ y : X, o.lt x y) := by
  classical
  obtain ⟨o, ht⟩ := hX
  by_cases hmax : ∃ b : X, ∀ x, x ≤ b
  case neg =>
    push Not at hmax
    exact ⟨o, ht, hmax⟩
  by_cases hmin : ∃ a : X, ∀ x, a ≤ x
  case neg =>
    push Not at hmin
    exact ⟨inferInstanceAs (LinearOrder Xᵒᵈ), inferInstanceAs (OrderTopology Xᵒᵈ), hmin⟩
  obtain ⟨a, ha⟩ := hmin
  obtain ⟨b, hb⟩ := hmax
  obtain ⟨s, hs⟩ := exists_gap hn a b ha hb
  let U := upperBounds s
  have hlt : ∀ x ∈ U, ∃ y ∈ U, y < x := by
    intro x hx
    by_contra! h
    exact hs ⟨x, hx, fun y hy ↦ h y hy⟩
  have hgt : ∀ x ∈ Uᶜ, ∃ y ∈ Uᶜ, x < y := by
    intro x hx
    have h : ∃ y ∈ s, x < y := by
      by_contra! he
      exact hx fun y hy ↦ he y hy
    obtain ⟨y, hy, hxy⟩ := h
    exact ⟨y, fun hu ↦ hs ⟨y, hu, fun z hz ↦ hz hy⟩, hxy⟩
  have hu : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨y, hy, h⟩ := hlt x hx
    exact Filter.mem_of_superset (Ioi_mem_nhds h) fun z hz t ht' ↦ (hy ht').trans (le_of_lt hz)
  have hl : IsOpen Uᶜ := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨y, hy, h⟩ := hgt x hx
    exact Filter.mem_of_superset (Iio_mem_nhds h) fun z hz hz' ↦
      hy fun _ hw ↦ (hz' hw).trans (le_of_lt hz)
  have : OrdConnected U := ⟨fun _ hx _ _ _ hz _ hw ↦ (hx hw).trans hz.1⟩
  have : OrdConnected (Uᶜ : Set X) := ⟨fun _ _ _ hy _ hz hu' ↦
    hy fun _ hw ↦ (hu' hw).trans hz.2⟩
  have hb' : b ∈ U := fun x _ ↦ hb x
  have ha' : a ∈ Uᶜ := fun h ↦ hs ⟨a, h, fun x _ ↦ ha x⟩
  let e : U ⊕ (Uᶜ : Set X) ≃ X := Equiv.Set.sumCompl U
  let f := e.toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hu.isOpenMap_subtypeVal.sumElim hl.isOpenMap_subtypeVal)
  obtain ⟨ord, hord, hno⟩ := sum_linearlyOrderable_noMax
    (A := U) (B := (Uᶜ : Set X))
    (inferInstanceAs (LinearOrder U)) inferInstance (inferInstanceAs (LinearOrder (Uᶜ : Set X)))
    inferInstance ⟨⟨a, ha'⟩⟩ (fun x ↦ by
      obtain ⟨y, hy, h⟩ := hgt x x.property
      exact ⟨⟨y, hy⟩, h⟩)
    (.inl ⟨⟨⟨b, hb'⟩, fun x ↦ hb x⟩, ⟨⟨a, ha'⟩, fun x ↦ ha x⟩⟩)
  let _ := ord
  refine ⟨LinearOrder.lift' f.symm f.symm.injective, ?_, fun x ↦ ?_⟩
  · exact orderTopology_lift_of_homeomorph f.symm ord hord
  · obtain ⟨y, hy⟩ := hno (f.symm x)
    refine ⟨f y, ?_⟩
    change ord.lt (f.symm x) (f.symm (f y))
    rw [f.symm_apply_apply]
    exact hy

end TopologyByExample.PolishSpaces

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.PolishLineSums
section _Consolidated_014

/-!
# Disjoint sums of noncompact linearly orderable spaces

Give the first summand an order without a greatest element and the second an
order without a least element. Concatenation then leaves both summands open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PolishSpaces

/-- A disjoint sum of two noncompact linearly orderable spaces is linearly orderable. -/
theorem sum_linearlyOrderable_of_noncompact {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (hnX : ¬ CompactSpace X) (hnY : ¬ CompactSpace Y)
    (hX : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (hY : ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder) :
    ∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder := by
  obtain ⟨oX, htX, hmX⟩ := exists_order_noMax_of_noncompact hnX hX
  obtain ⟨oY, htY, hmY⟩ := exists_order_noMax_of_noncompact hnY hY
  obtain ⟨o, ho, _⟩ := sum_lex_orderTopology (A := X) (B := Yᵒᵈ) (Or.inr ⟨hmX, hmY⟩)
  exact ⟨o, ho⟩

end TopologyByExample.PolishSpaces

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.PolishSpacesZeroDimClose
section _Consolidated_015

/-!
# Zero-dimensional Polish closure and crowded wedge CDH transfers

This file proves the small set of sum and closed-point wedge transfer laws that complete the
classification of zero-dimensional Polish spaces (`20/20` patterns resolved with zero unresolved
candidates) and allow crowded locally compact summands to trigger wedge obstructions without an
explicit `Nontrivial` condition:

* `TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_left`,
  `TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_right`: disjoint sums with
  a non-discrete scattered summand are not countable dense homogeneous.
* `TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_lc_crowded_left`,
  `TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_lc_crowded_nlc`:
  crowded locally compact summands in a closed-point wedge witness failure of nowhere local
  compactness and homogeneity.
* `TopologyByExample.PolishSpaces.wedge_not_cdh_of_lc_crowded_nlc`:
  a closed-point wedge of a crowded locally compact Hausdorff space with a nowhere locally compact
  space has a non-closed invariant open locally compact locus and therefore fails countable dense
  homogeneity.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

private lemma nontrivial_of_hasClosedPoint_noIsolated {X : Type*} [TopologicalSpace X]
    [hX : HasClosedPoint X] (hno : ¬HasIsolatedPoint X) : Nontrivial X := by
  let x := ClosedPointWedge.canonicalBasepoint hX
  by_contra hnt
  rw [not_nontrivial_iff_subsingleton] at hnt
  have hopen : IsOpen ({x} : Set X) := by
    have : ({x} : Set X) = univ := eq_univ_of_forall fun y ↦ Subsingleton.elim y x
    rw [this]
    exact isOpen_univ
  exact hno ⟨x, hopen⟩

/-- A disjoint sum whose left summand is scattered and not discrete fails countable dense
homogeneity (the isolated points are not closed). -/
theorem sum_not_cdh_of_scattered_not_discrete_left {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology X] [SecondCountableTopology Y]
    [ScatteredSpace X] (hnd : ¬DiscreteTopology X) :
    ¬CountableDenseHomogeneousSpace (X ⊕ Y) := by
  intro _
  have hcl : IsClosed {z : X ⊕ Y | IsOpen ({z} : Set (X ⊕ Y))} :=
    (cdh_isClopen_isolatedPoints (X := X ⊕ Y)).isClosed
  have hnotall : ∃ x : X, ¬IsOpen ({x} : Set X) := by
    by_contra hall
    push Not at hall
    exact hnd (discreteTopology_iff_forall_isOpen.2 fun s ↦ by
      rw [← biUnion_of_singleton s]
      exact isOpen_biUnion fun x _ ↦ hall x)
  obtain ⟨x, hx⟩ := hnotall
  have hmem : Sum.inl x ∈ closure {z : X ⊕ Y | IsOpen ({z} : Set (X ⊕ Y))} := by
    rw [mem_closure_iff]
    intro U hUo hxU
    have hpre : IsOpen (Sum.inl ⁻¹' U : Set X) := hUo.preimage continuous_inl
    obtain ⟨u, huU, V, hVn, hVsub⟩ :=
      ScatteredSpace.exists_isolated (s := (Sum.inl ⁻¹' U : Set X)) ⟨x, hxU⟩
    obtain ⟨W, hWV, hWo, huW⟩ := mem_nhds_iff.1 hVn
    have huOpenX : IsOpen ({u} : Set X) := by
      have heq : ({u} : Set X) = W ∩ (Sum.inl ⁻¹' U) := by
        refine Subset.antisymm (singleton_subset_iff.2 ⟨huW, huU⟩) ?_
        rintro a ⟨haW, haU⟩
        exact hVsub ⟨hWV haW, haU⟩
      rw [heq]
      exact hWo.inter hpre
    refine ⟨Sum.inl u, huU, ?_⟩
    change IsOpen ({Sum.inl u} : Set (X ⊕ Y))
    rw [← image_singleton (f := Sum.inl)]
    exact Topology.IsOpenEmbedding.inl.isOpenMap _ huOpenX
  rw [hcl.closure_eq] at hmem
  have hxOpen : IsOpen ({x} : Set X) := by
    have : ({x} : Set X) = Sum.inl ⁻¹' ({Sum.inl x} : Set (X ⊕ Y)) := by
      ext y; simp
    rw [this]
    exact hmem.preimage continuous_inl
  exact hx hxOpen

/-- A disjoint sum whose right summand is scattered and not discrete fails countable dense
homogeneity. -/
theorem sum_not_cdh_of_scattered_not_discrete_right {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology X] [SecondCountableTopology Y]
    [ScatteredSpace Y] (hnd : ¬DiscreteTopology Y) :
    ¬CountableDenseHomogeneousSpace (X ⊕ Y) := fun _ ↦
  sum_not_cdh_of_scattered_not_discrete_left (X := Y) (Y := X) hnd
    ((Homeomorph.countableDenseHomogeneousSpace_iff (Homeomorph.sumComm X Y)).1 inferInstance)

/-- A closed-point wedge with a crowded locally compact Hausdorff left summand is not nowhere
locally compact. -/
theorem wedge_not_nowhereLocallyCompact_of_lc_crowded_left {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [HasClosedPoint X] [HasClosedPoint Y]
    [LocallyCompactSpace X] (hno : ¬HasIsolatedPoint X) :
    ¬NowhereLocallyCompactSpace (ClosedPointWedge X Y) := by
  have _ : Nontrivial X := nontrivial_of_hasClosedPoint_noIsolated hno
  exact wedge_not_nowhereLocallyCompact_of_locallyCompact_left

/-- A closed-point wedge mixing a crowded locally compact Hausdorff left summand with a nowhere
locally compact right summand is not homogeneous. -/
theorem wedge_not_homogeneous_of_lc_crowded_nlc {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [HasClosedPoint X] [HasClosedPoint Y]
    [LocallyCompactSpace X] (hno : ¬HasIsolatedPoint X)
    [NowhereLocallyCompactSpace Y] :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  have _ : Nontrivial X := nontrivial_of_hasClosedPoint_noIsolated hno
  exact wedge_not_homogeneous_of_locallyCompact_nowhereLocallyCompact

/-- A closed-point wedge mixing a crowded locally compact Hausdorff left summand with a nowhere
locally compact right summand fails countable dense homogeneity, since its locally compact locus
is a non-closed invariant open set. -/
theorem wedge_not_cdh_of_lc_crowded_nlc {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [SecondCountableTopology (ClosedPointWedge X Y)]
    [LocallyCompactSpace X] (hno : ¬HasIsolatedPoint X)
    [NowhereLocallyCompactSpace Y] :
    ¬CountableDenseHomogeneousSpace (ClosedPointWedge X Y) := by
  intro hcdh
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have hx₀ := ClosedPointWedge.isClosed_canonicalBasepoint hX
  have _ : CountableDenseHomogeneousSpace (WedgeAt X Y x₀ y₀) :=
    (Homeomorph.countableDenseHomogeneousSpace_iff
      (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).1 hcdh
  have _ : SecondCountableTopology (WedgeAt X Y x₀ y₀) :=
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.isInducing.secondCountableTopology
  let U : Set (WedgeAt X Y x₀ y₀) :=
    {z | ∃ K : Set (WedgeAt X Y x₀ y₀), IsCompact K ∧ K ∈ 𝓝 z}
  have hUo : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    rintro z ⟨K, hKc, hKz⟩
    exact Filter.mem_of_superset (interior_mem_nhds.2 hKz) fun w hw ↦
      ⟨K, hKc, mem_nhds_iff.2 ⟨interior K, interior_subset, isOpen_interior, hw⟩⟩
  have hUinv : ∀ h : WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀, h '' U = U := fun h ↦ by
    ext w
    constructor
    · rintro ⟨z, ⟨K, hKc, hKz⟩, rfl⟩
      exact ⟨h '' K, hKc.image h.continuous, h.isOpenMap.image_mem_nhds hKz⟩
    · intro ⟨K, hKc, hKw⟩
      refine ⟨h.symm w, ⟨h.symm '' K, hKc.image h.symm.continuous, ?_⟩, h.apply_symm_apply w⟩
      exact h.symm.isOpenMap.image_mem_nhds hKw
  have hUcl : IsClosed U := (cdh_secondCountable_invariant_open_isClopen hUo hUinv).isClosed
  have hg_notU : (WedgeAt.glue : WedgeAt X Y x₀ y₀) ∉ U := by
    rintro ⟨K, hKc, hKg⟩
    have hclR := WedgeAt.isClosedEmbedding_inr (Y := Y) (y₀ := y₀) hx₀
    exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.1 inferInstance) y₀
      ⟨WedgeAt.inr ⁻¹' K,
        WedgeAt.continuous_inr.continuousAt.preimage_mem_nhds
          (by rw [WedgeAt.inr_base]; exact hKg),
        hclR.isCompact_preimage hKc⟩
  have hg_cl : (WedgeAt.glue : WedgeAt X Y x₀ y₀) ∈ closure U := by
    rw [mem_closure_iff]
    intro V hVo hgV
    have hVpre : IsOpen (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V) :=
      hVo.preimage WedgeAt.continuous_inl
    have hx₀V : x₀ ∈ WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V := by
      change WedgeAt.inl x₀ ∈ V
      rwa [WedgeAt.inl_base]
    have hne : ((WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V) \ {x₀}).Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
      have heq : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V = {x₀} :=
        Subset.antisymm hempty (singleton_subset_iff.2 hx₀V)
      exact hno ⟨x₀, heq ▸ hVpre⟩
    obtain ⟨x, hxV, hxx₀⟩ := hne
    obtain ⟨K, hKn, hKsub, hKc⟩ := LocallyCompactSpace.local_compact_nhds x ({x₀}ᶜ)
      (hx₀.isOpen_compl.mem_nhds hxx₀)
    obtain ⟨W, hWK, hWo, hxW⟩ := mem_nhds_iff.1 hKn
    have hWo' : IsOpen (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' W) :=
      WedgeAt.isOpen_image_inl_of_notMem hWo (fun h ↦ hKsub (hWK h) rfl)
    have hxU : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) x ∈ U :=
      ⟨WedgeAt.inl '' K, hKc.image WedgeAt.continuous_inl,
        mem_nhds_iff.2 ⟨WedgeAt.inl '' W, image_mono hWK, hWo', ⟨x, hxW, rfl⟩⟩⟩
    exact ⟨WedgeAt.inl x, hxV, hxU⟩
  exact hg_notU (hUcl.closure_eq ▸ hg_cl)

end TopologyByExample.PolishSpaces

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.PrimeIdealBiconnected
section _Consolidated_016

/-!
# Connected partitions of the prime ideal topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.PrimeIdealTopology

/-- The spectrum of the integers is infinite. -/
theorem infinite_spectrum : Infinite (PrimeSpectrum ℤ) := by
  apply not_finite_iff_infinite.mp
  intro h
  let := h
  let := isEmpty_of_scatteredSpace_of_not_hasIsolatedPoint not_hasIsolatedPoint
  exact isEmptyElim generic

/-- Every nonempty open set in the spectrum of the integers has finite complement. -/
theorem finite_complement_of_isOpen {U : Set (PrimeSpectrum ℤ)} (hU : IsOpen U)
    (hne : U.Nonempty) : Uᶜ.Finite := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨_, ⟨n, rfl⟩, hn, hsub⟩ :=
    PrimeSpectrum.isTopologicalBasis_basic_opens.isOpen_iff.mp hU x hx
  have hn0 : n ≠ 0 := by
    intro h
    subst n
    simp at hn
  have hfin : {p : PrimeSpectrum ℤ | n ∈ p.asIdeal}.Finite :=
    (Ring.HasFiniteQuotients.finite_setOfPred_mem n hn0).preimage
      (f := PrimeSpectrum.asIdeal) (fun a _ b _ h ↦ PrimeSpectrum.ext h)
  apply hfin.subset
  intro p hp
  by_contra hnp
  exact hp (hsub hnp)

/-- The prime ideal topology is not biconnected. -/
theorem not_biconnected : ¬ BiconnectedSpace (PrimeSpectrum ℤ) := by
  let := infinite_spectrum
  exact not_biconnected_of_finite_complements fun _ hU hne ↦
    finite_complement_of_isOpen hU hne

end TopologyByExample.PrimeIdealTopology

end
end _Consolidated_016
