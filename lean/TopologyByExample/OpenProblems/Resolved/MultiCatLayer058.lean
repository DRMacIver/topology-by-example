/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster
-/
module

import Mathlib.Order.CompleteLatticeIntervals
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Topology.Order.SuccPred
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.BiconnectedGroups.Example
public import TopologyByExample.Spaces.ForkPower
import TopologyByExample.Spaces.OmegaOnePlusOne
import TopologyByExample.Spaces.OrderedRigidity
public import TopologyByExample.Spaces.SigmaProduct.LargeIndex
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.FullParacompact
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SparseTwin003
import TopologyByExample.Theorems.SparseTwin006
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.SparseTwin016
import TopologyByExample.Theorems.SparseTwin028
import TopologyByExample.Theorems.SparseTwin059
import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.WeightConstructions

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer058`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: PathOrders.lean
section _Consolidated_001

/-!
# Size bounds and local properties of linearly ordered spaces

In an order topology, a path joining two endpoints covers the interval
between them. Thus each bounded interval has cardinality at most continuum
and cannot contain uncountably many pairwise disjoint nonempty open sets.

If no family indexed by the reals is cofinal we can recursively choose a strictly
increasing sequence of continuum many disjoint open intervals and still
bound them all above. This contradicts the second observation. Applying the
same argument to the reversed order bounds the cardinality of the space,
and hence its weight.

The local compactness and first countability consequences use the existing
theorems on locally connected and path-connected orders.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.PathOrders

open FrontierMined

variable {X : Type} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

private theorem cofinal [PathPreconnectedSpace X] (a : X) :
    ∃ f : ℝ → X, ∀ x, ∃ i, x ≤ f i := by
  classical
  by_contra! h
  choose bound hb using h
  let next (x : X) := bound (fun _ ↦ x)
  have hn (x : X) : x < next x := hb (fun _ ↦ x) 0
  let step (i : ℝ) (F : ∀ j, WellOrderingRel j i → X) :=
    bound (fun j ↦ if hji : WellOrderingRel j i then next (next (F j hji)) else a)
  have wf : WellFounded (WellOrderingRel : ℝ → ℝ → Prop) := WellOrderingRel.isWellOrder.wf
  let f := wf.fix (C := fun _ ↦ X) step
  have hstart (i) : a < f i := by
    have hs := hb (fun j ↦ if _ : WellOrderingRel j i then next (next (f j)) else a) i
    rw [show f i = step i (fun j _ ↦ f j) from wf.fix_eq step i]
    simpa [step, wf.irrefl.irrefl i] using hs
  have hinc (i j) (hij : WellOrderingRel i j) : next (next (f i)) < f j := by
    have hs := hb (fun k ↦ if _ : WellOrderingRel k j then next (next (f k)) else a) i
    rw [show f j = step j (fun k _ ↦ f k) from wf.fix_eq step j]
    simpa [step, hij] using hs
  let b := bound (fun i ↦ next (next (f i)))
  obtain ⟨p⟩ := PathPreconnectedSpace.joined a b
  have hp : Icc a b ⊆ range p :=
    (isPreconnected_range p.continuous).Icc_subset ⟨0, p.source⟩ ⟨1, p.target⟩
  obtain ⟨D, hc, hd⟩ := exists_countable_dense I
  have hit (i) : ∃ t : D, p t ∈ Ioo (f i) (next (next (f i))) := by
    obtain ⟨t, ht⟩ := hp (show next (f i) ∈ Icc a b from
      ⟨((hstart i).trans (hn _)).le, ((hn _).trans (hb (fun k ↦ next (next (f k))) i)).le⟩)
    obtain ⟨s, hs, hsd⟩ := hd.inter_open_nonempty _
      ((isOpen_Ioo (a := f i) (b := next (next (f i)))).preimage p.continuous)
      ⟨t, by rw [mem_preimage, ht]; exact ⟨hn _, hn _⟩⟩
    exact ⟨⟨s, hsd⟩, hs⟩
  choose t ht using hit
  have hne (i j) (hij : WellOrderingRel i j) : t i ≠ t j :=
    fun h ↦ (((ht i).2.trans (hinc i j hij)).trans (ht j).1).ne (by rw [h])
  have hi : Function.Injective t := fun i j hij ↦
    Std.Trichotomous.trichotomous (r := WellOrderingRel) i j
      (fun h ↦ hne i j h hij) (fun h ↦ hne j i h hij.symm)
  have : Countable D := hc
  exact not_countable (Function.Injective.countable hi)

private theorem interval_size [PathPreconnectedSpace X] (a b : X) : #(Icc a b) ≤ 𝔠 := by
  obtain ⟨p⟩ := PathPreconnectedSpace.joined a b
  have hp : Icc a b ⊆ range p :=
    (isPreconnected_range p.continuous).Icc_subset ⟨0, p.source⟩ ⟨1, p.target⟩
  exact (mk_le_mk_of_subset hp).trans (mk_range_le.trans
    ((mk_subtype_le _).trans mk_real.le))

private theorem union_size {X : Type} (S : ℝ × ℝ → Set X) (hs : ∀ i, #(S i) ≤ 𝔠) :
    #(⋃ i, S i) ≤ 𝔠 := by
  have hr : #(ℝ × ℝ) = 𝔠 := by
    rw [mk_prod, mk_real, lift_id, mul_eq_self aleph0_le_continuum]
  refine (mk_iUnion_le S).trans ?_
  rw [hr]
  have hk : (⨆ i, #(S i)) ≤ 𝔠 := ciSup_le hs
  exact (mul_le_mul' le_rfl hk).trans (mul_eq_self aleph0_le_continuum).le

private theorem card [PathPreconnectedSpace X] : #X ≤ 𝔠 := by
  rcases isEmpty_or_nonempty X with h | ⟨⟨a⟩⟩
  · simp
  obtain ⟨f, hf⟩ := cofinal a
  have : PathPreconnectedSpace Xᵒᵈ := (inferInstance : PathPreconnectedSpace X)
  obtain ⟨g, hg⟩ := cofinal (OrderDual.toDual a)
  let S (p : ℝ × ℝ) := Icc (OrderDual.ofDual (g p.1)) (f p.2)
  have hc : (⋃ p, S p) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := hg (OrderDual.toDual x)
    obtain ⟨j, hj⟩ := hf x
    exact mem_iUnion.mpr ⟨(i, j), hi, hj⟩
  rw [← mk_univ, ← hc]
  exact union_size S fun p ↦ interval_size (OrderDual.ofDual (g p.1)) (f p.2)

private theorem weight (h : #X ≤ 𝔠) : WeightAtMostContinuum X :=
  ⟨ClopenPatterns.WeightAtMost.order aleph0_le_continuum h⟩

public section

/-- Locally connected orders are locally compact Hausdorff and hence locally relatively compact. -/
theorem op7361 : ¬Curated100Frontier7361 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_locallyConnectedSpace_orderTopology
  exact h inferInstance

/-- Simply connected orders are locally compact. -/
theorem op7411 : ¬Curated100Frontier7411 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Simply connected orders are Baire. -/
theorem op7504 : ¬Curated100Frontier7504 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Simply connected orders are first countable and hence sequential. -/
theorem op7700 : ¬Curated100Frontier7700 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : PathPreconnectedSpace Y := ⟨PathConnectedSpace.joined⟩
  have : FirstCountableTopology Y := firstCountableTopology_of_pathPreconnected_orderTopology
  exact h inferInstance

/-- The fixed point property implies preconnectedness and hence the Baire property in orders. -/
theorem op7955 : ¬Curated100Frontier7955 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  have : PreconnectedSpace Y := PolishSpaces.fixedPointProperty_preconnected
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Locally connected orders are Baire. -/
theorem op8447 : ¬Curated100Frontier8447 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_locallyConnectedSpace_orderTopology
  exact h inferInstance

/-- Preconnected orders are Baire. -/
theorem op8470 : ¬Curated100Frontier8470 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Arc-connected orders have weight at most continuum. -/
theorem op9552 : ¬Curated100Frontier9552 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  exact h (weight card)

/-- Simply connected orders have cardinality at most continuum. -/
theorem op9630 : ¬Curated100Frontier9630 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : PathPreconnectedSpace Y := ⟨PathConnectedSpace.joined⟩
  exact h (card.trans (cantor _).le)

/-- Arc-connected orders have cardinality at most continuum. -/
theorem op9673 : ¬Curated100Frontier9673 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  exact h (card.trans (cantor _).le)

/-- Orders of size continuum have weight at most continuum. -/
theorem op9786 : ¬Curated100Frontier9786 := by
  rintro ⟨Y, _, he, ⟨o, ho⟩, h⟩
  exact h (weight he.le)

/-- Simply connected orders have weight at most continuum. -/
theorem op10105 : ¬Curated100Frontier10105 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : PathPreconnectedSpace Y := ⟨PathConnectedSpace.joined⟩
  exact h (weight card)

end

end TopologyByExample.OpenProblems.Solutions.PathOrders

end _Consolidated_001

-- Source: RationalSlices.lean
section _Consolidated_002

/-!
# Meagre ordered sums of rational intervals

Replace each point of a well-order by a closed rational interval. Every
fixed rational height is nowhere dense. The lower endpoints form a closed
copy of the original well-order, so a choice of index controls the size
of the space and witnesses failures of covering properties.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter Prod.Lex
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.RationalSlices

open FrontierMined

private abbrev B := Icc (0 : ℚ) 1
private abbrev X (A : Type) := A ×ₗ B
private instance : Fact ((0 : ℚ) ≤ 1) := ⟨zero_le_one⟩
private instance : Nontrivial B :=
  ⟨⟨0,le_rfl,zero_le_one⟩,⟨1,zero_le_one,le_rfl⟩,fun h ↦
    (zero_ne_one : (0 : ℚ) ≠ 1) (congrArg Subtype.val h)⟩

variable {A : Type} [LinearOrder A]

private instance : TopologicalSpace (X A) := Preorder.topology _
private instance : OrderTopology (X A) := ⟨rfl⟩

private theorem ordered (A : Type) [LinearOrder A] :
    ∃ o : LinearOrder (X A), @OrderTopology (X A) _ o.toPreorder :=
  ⟨inferInstance,inferInstance⟩

private def sectionAt (a : A) (q : B) : X A := toLex (a,q)

private theorem along (a : A) : StrictMono (sectionAt a) :=
  fun _ _ h ↦ toLex_lt_toLex.mpr (.inr ⟨rfl,h⟩)

private theorem between (a : A) {l r : B} {z : X A}
    (hz : z ∈ Ioo (sectionAt a l) (sectionAt a r)) :
    (ofLex z).1 = a ∧ (ofLex z).2 ∈ Ioo l r := by
  obtain ⟨⟨b,t⟩,rfl⟩ := toLex.surjective z
  have he : b = a := le_antisymm (monotone_fst _ _ hz.2.le) (monotone_fst _ _ hz.1.le)
  subst b
  exact ⟨rfl,(along a).lt_iff_lt.mp hz.1,(along a).lt_iff_lt.mp hz.2⟩

private theorem cont (a : A) : Continuous (sectionAt a) := by
  have hc : OrdConnected (range (sectionAt a)) := by
    constructor
    rintro _ ⟨l,rfl⟩ _ ⟨r,rfl⟩ z hz
    obtain ⟨⟨b,t⟩,rfl⟩ := toLex.surjective z
    have h : b = a := le_antisymm (monotone_fst _ _ hz.2) (monotone_fst _ _ hz.1)
    subst b
    exact ⟨t,rfl⟩
  exact ((along a).isEmbedding_of_ordConnected hc).continuous

private theorem many (q : B) {U : Set B} (hu : U ∈ 𝓝 q) : U.Infinite := by
  rcases eq_or_ne q ⊥ with h|h
  · obtain ⟨r,hr,hs⟩ := exists_Ico_subset_of_mem_nhds hu
      ⟨⊤, h.symm ▸ (bot_lt_top : (⊥ : B) < ⊤)⟩
    exact (Ioo_infinite hr).mono (Ioo_subset_Ico_self.trans hs)
  obtain ⟨l,hl,hs⟩ := exists_Ioc_subset_of_mem_nhds hu ⟨⊥,bot_lt_iff_ne_bot.mpr h⟩
  exact (Ioo_infinite hl).mono (Ioo_subset_Ioc_self.trans hs)

private theorem small (q : B) : IsNowhereDense {z : X A | (ofLex z).2 = q} := by
  let S := {z : X A | (ofLex z).2 = q}
  rw [IsNowhereDense,eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨⟨a,t⟩,rfl⟩ := toLex.surjective z
  have h := many t ((cont a).continuousAt.preimage_mem_nhds
    (mem_interior_iff_mem_nhds.mp hz))
  have hf : ({⊥,⊤,q} : Set B).Finite :=
    ((finite_singleton q).insert _).insert _
  obtain ⟨u,hu,hne⟩ := (h.sdiff hf).nonempty
  simp only [mem_insert_iff,mem_singleton_iff,not_or] at hne
  have l := bot_lt_iff_ne_bot.mpr hne.1
  have r := lt_top_iff_ne_top.mpr hne.2.1
  obtain ⟨w,hw,hwS⟩ := mem_closure_iff.mp (show sectionAt a u ∈ closure S from hu)
    _ (isOpen_Ioo.inter (isClosed_singleton (x := sectionAt a q)).isOpen_compl)
    ⟨⟨(along a) l,(along a) r⟩,fun he ↦ hne.2.2 ((along a).injective he)⟩
  have he := (between a hw.1).1
  apply hw.2
  exact ofLex.injective (Prod.ext he hwS)

private theorem meagre (A : Type) [LinearOrder A] : ¬¬IsMeagre (univ : Set (X A)) := by
  apply not_not.mpr
  exact (isMeagre_iUnion fun q ↦ (small (A := A) q).isMeagre).mono fun x _ ↦
    mem_iUnion.mpr ⟨(ofLex x).2,rfl⟩

private def lower (a : A) : X A := sectionAt a ⊥

private def proj (x : X A) : A := (ofLex x).1

private theorem cont_proj [TopologicalSpace A] [OrderTopology A] : Continuous (proj : X A → A) := by
  apply OrderTopology.continuous_iff.mpr
  intro a
  have he : proj ⁻¹' Ioi a = Ioi (sectionAt a ⊤) := by
    ext z
    obtain ⟨⟨b,t⟩,rfl⟩ := toLex.surjective z
    change a < b ↔ toLex (a,(⊤ : B)) < toLex (b,t)
    simp [toLex_lt_toLex]
  have he' : proj ⁻¹' Iio a = Iio (sectionAt a ⊥) := by
    ext z
    obtain ⟨⟨b,t⟩,rfl⟩ := toLex.surjective z
    change b < a ↔ toLex (b,t) < toLex (a,(⊥ : B))
    simp [toLex_lt_toLex]
  rw [he,he']
  exact ⟨isOpen_Ioi,isOpen_Iio⟩

private theorem closed_lower [TopologicalSpace A] [OrderTopology A] [SuccOrder A] :
    IsClosedEmbedding (lower : A → X A) := by
  apply (show Function.LeftInverse proj (lower : A → X A) from fun _ ↦ rfl).isClosedEmbedding
    cont_proj
  apply OrderTopology.continuous_iff.mpr
  intro z
  obtain ⟨⟨a,t⟩,rfl⟩ := toLex.surjective z
  have he : lower ⁻¹' Ioi (toLex (a,t)) = Ioi a := by
    ext b
    change toLex (a,t) < toLex (b,(⊥ : B)) ↔ a < b
    simp [toLex_lt_toLex]
  rw [he]
  refine ⟨isOpen_Ioi,?_⟩
  rcases eq_or_ne t ⊥ with rfl|ht
  · rw [show lower ⁻¹' Iio (toLex (a,(⊥ : B))) = Iio a from by
      ext b
      change toLex (b,(⊥ : B)) < toLex (a,(⊥ : B)) ↔ b < a
      simp [toLex_lt_toLex]]
    exact isOpen_Iio
  rw [show lower ⁻¹' Iio (toLex (a,t)) = Iic a from by
    ext b
    change toLex (b,(⊥ : B)) < toLex (a,t) ↔ b ≤ a
    simp [toLex_lt_toLex,bot_lt_iff_ne_bot.mpr ht,le_iff_lt_or_eq]]
  exact SuccOrder.isOpen_Iic


private theorem not_meta : ¬MetacompactSpace (X OmegaOne) := by
  intro h
  have : MetacompactSpace OmegaOne := closed_lower.metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

private theorem not_real : ¬RealcompactSpace (X OmegaOne) := by
  intro h
  have : RealcompactSpace OmegaOne := RealcompactSpace.of_closedEmbedding closed_lower
  exact OmegaOne.not_compactSpace RealcompactSpace.compactSpace

private abbrev K := WithTop OmegaOne

private theorem not_homogeneous : ¬HomogeneousSpace (X K) := by
  intro h
  let U := Ioo (sectionAt (⊤ : K) ⊥) (sectionAt ⊤ ⊤)
  have hc : U.Countable := by
    apply (countable_range (sectionAt (⊤ : K))).mono
    intro z hz
    exact ⟨(ofLex z).2,ofLex.injective (Prod.ext (between _ hz).1.symm rfl)⟩
  obtain ⟨t,hl,hr⟩ := exists_between (bot_lt_top : (⊥ : B) < ⊤)
  let u := sectionAt (⊤ : K) t
  have hu : u ∈ U := ⟨along _ hl,along _ hr⟩
  choose e he using h.out u
  let V (i : X K) := e i '' U
  have ho (i : X K) : IsOpen (V i) := (e i).isOpenMap U isOpen_Ioo
  have hk : IsCompact (range (lower : K → X K)) := isCompact_range closed_lower.continuous
  obtain ⟨s,hs⟩ := hk.elim_finite_subcover V ho fun i _ ↦ mem_iUnion.mpr ⟨i,u,hu,he i⟩
  have hrange := (s.finite_toSet.countable.biUnion
    (fun i _ ↦ hc.image (e i))).mono hs
  have hi : Function.Injective (fun i : OmegaOne ↦ lower (i : K)) :=
    closed_lower.injective.comp WithTop.coe_injective
  have hc' : Countable OmegaOne := countable_univ_iff.mp
    ((hrange.preimage hi).mono fun i _ ↦ mem_range_self _)
  exact (not_countable_iff.mpr (inferInstance : Uncountable OmegaOne)) hc'

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType

private theorem size : ¬ #(X J) ≤ 2 ^ 𝔠 := by
  have h : 2 ^ 𝔠 < #J := by
    rw [mk_ord_toType]
    exact Order.lt_succ _
  have hi : Function.Injective (lower : J → X J) :=
    fun _ _ he ↦ congrArg proj he
  exact (h.trans_le (mk_le_of_injective hi)).not_ge

/-- TBE-OP-9423. A meagre ordered space with a closed copy of ω₁. -/
public theorem op9423 : Curated100Frontier9423 :=
  ⟨X OmegaOne,inferInstance,ordered _,fun _ ↦ not_meta inferInstance,meagre _⟩

/-- TBE-OP-9925. Hereditary paracompactness also fails. -/
public theorem op9925 : Curated100Frontier9925 :=
  ⟨X OmegaOne,inferInstance,ordered _,fun _ ↦
    let := CompactHausdorff.hereditarilyParacompact_paracompact (X := X OmegaOne)
    not_meta inferInstance,meagre _⟩

/-- TBE-OP-9980. The closed copy of ω₁ prevents metacompactness. -/
public theorem op9980 : Curated100Frontier9980 :=
  ⟨X OmegaOne,inferInstance,ordered _,not_meta,meagre _⟩

/-- TBE-OP-9997. A countable open interval cannot move to cover a compact uncountable set. -/
public theorem op9997 : Curated100Frontier9997 :=
  ⟨X K,inferInstance,ordered _,not_homogeneous,meagre _⟩

/-- TBE-OP-11002. A meagre ordered space of weight greater than the continuum. -/
public theorem op11002 : Curated100Frontier11002 :=
  ⟨X J,inferInstance,ordered _,meagre _,fun _ ↦ size
    CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum⟩

/-- TBE-OP-11029. A meagre ordered space of cardinality greater than 2^𝔠. -/
public theorem op11029 : Curated100Frontier11029 :=
  ⟨X J,inferInstance,ordered _,size,meagre _⟩

/-- TBE-OP-11121. The closed copy of ω₁ prevents realcompactness. -/
public theorem op11121 : Curated100Frontier11121 :=
  ⟨X OmegaOne,inferInstance,ordered _,not_real,meagre _⟩

end TopologyByExample.OpenProblems.Solutions.RationalSlices

end _Consolidated_002

-- Source: RigidRay.lean
section _Consolidated_003

/-!
# A rigid linear continuum with an omitted endpoint

Complete the project's ordered tree by Dedekind cuts and keep the open
ray below the root. Each original vertex retains its own uncountable
minimum cardinality of a set accumulating there. Every new cut is
approached by a countable set. Thus homeomorphisms fix the dense set
of original vertices.

To recognize the new cuts, bound the length of the words. A cut
approached on both sides by words of bounded length must be an old
vertex. Indeed, the order of children on the left is a well-order, and
on the right it is its reverse. On the appropriate side we can select
the first child subtree reaching across the cut. The bounded lengths
give that subtree a minimum and maximum, so it too must approach the
cut on both sides. Passing to that subtree reduces the length bound.

The omitted root cannot be approached by a countable set. Every
countable subset of the ray is therefore bounded above and has compact
closure, whereas the ray itself has no greatest element.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.RigidRay

open FrontierMined Spaces Spaces.OrderedTree Spaces.LotKey DedekindCut

noncomputable section

private abbrev C := DedekindCut X
private instance : TopologicalSpace C := Preorder.topology C
private instance : OrderTopology C := ⟨rfl⟩

private def f (x : List J) : C := principal (pt x)

private theorem inside {a b : C} (h : a < b) : ∃ x, a < f x ∧ f x < b := by
  obtain ⟨c, h₁, h₂⟩ := exists_between h
  obtain ⟨x, hx, he⟩ := DedekindCut.lt_iff_exists.mp h₁
  exact ⟨word x, hx, he.trans_lt h₂⟩

private instance : WellFoundedLT Tie :=
  (inferInstance : IsWellOrder Tie WellOrderingRel).wf

private abbrev Index := BranchCard.I
private abbrev keyOf (x : List J) (i : Index) := code A x i

private theorem least {x : List J} {P : Index → Prop} (hp : ∃ i, P i) :
    ∃ i, P i ∧ ∀ j, P j → keyOf x i ≤ keyOf x j := by
  obtain ⟨_, ⟨i, hi, rfl⟩, h⟩ := wellFounded_lt.has_min (keyOf x '' {i | P i})
    ((show Set.Nonempty {i | P i} from hp).image _)
  exact ⟨i, hi, fun j hj ↦ le_of_not_gt (h _ (mem_image_of_mem _ hj))⟩

private def branch (x : List J) (s : Bool) (i : Index) (u : List J) :=
  f (x ++ (s, i) :: u)

private theorem below (x : List J) (i : Index) (u : List J) :
    branch x true i u < f x :=
  principal_lt_principal.mpr
    (LotOrder.before _ (key_injective A) x _ u (Sum.Lex.inl_lt_inr _ _))

private theorem above (x : List J) (i : Index) (u : List J) :
    f x < branch x false i u :=
  principal_lt_principal.mpr
    (LotOrder.after _ (key_injective A) x _ u (Sum.Lex.inr_lt_inr_iff.mpr
      (Sum.Lex.inl_lt_inr _ _)))

private theorem compare_left {x : List J} {i j : Index} (h : keyOf x i < keyOf x j)
    (u v : List J) : branch x true i u < branch x true j v :=
  principal_lt_principal.mpr (LotOrder.less _ (key_injective A) x _ _ u v
    (Sum.Lex.inl_lt_inl_iff.mpr h))

private theorem compare_right {x : List J} {i j : Index} (h : keyOf x i < keyOf x j)
    (u v : List J) : branch x false j u < branch x false i v :=
  principal_lt_principal.mpr (LotOrder.less _ (key_injective A) x _ _ u v
    (Sum.Lex.inr_lt_inr_iff.mpr (Sum.Lex.inr_lt_inr_iff.mpr h)))

private def level (x : List J) (n : ℕ) := {a : C | ∃ u : List J, u.length ≤ n ∧ f (x ++ u) = a}

private theorem extreme (x : List J) (n : ℕ) :
    ∃ a ∈ level x n, ∃ b ∈ level x n, ∀ c ∈ level x n, a ≤ c ∧ c ≤ b := by
  induction n generalizing x with
  | zero =>
    have hx : f x ∈ level x 0 := ⟨[], le_rfl, by simp⟩
    refine ⟨_, hx, _, hx, ?_⟩
    rintro _ ⟨u, h, rfl⟩
    simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero h)]
  | succ n ih =>
    obtain ⟨i, -, hi⟩ := least (x := x) (P := fun _ ↦ True) ⟨Classical.arbitrary _, trivial⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, _, -, hl⟩ := ih (x ++ [(true, i)])
    obtain ⟨_, -, _, ⟨v, hv, rfl⟩, hr⟩ := ih (x ++ [(false, i)])
    simp only [List.append_assoc, List.singleton_append] at hl hr
    have ha := below x i u
    have hb := above x i v
    refine ⟨_, ⟨(true, i) :: u, Nat.succ_le_succ hu, rfl⟩, _,
      ⟨(false, i) :: v, Nat.succ_le_succ hv, rfl⟩, ?_⟩
    rintro _ ⟨(_ | ⟨⟨(_ | _), j⟩, w⟩), hw, rfl⟩
    · simpa [branch] using And.intro ha.le hb.le
    · refine ⟨(ha.trans (above x j w)).le, ?_⟩
      rcases (hi j trivial).eq_or_lt with e | e
      · obtain rfl := (code A x).injective e
        exact (hr _ ⟨w, Nat.le_of_succ_le_succ hw, by simp⟩).2
      exact (compare_right e w v).le
    · refine ⟨?_, ((below x j w).trans hb).le⟩
      rcases (hi j trivial).eq_or_lt with e | e
      · obtain rfl := (code A x).injective e
        exact (hl _ ⟨w, Nat.le_of_succ_le_succ hw, by simp⟩).1
      exact (compare_left e u w).le


private def Straddle (S : Set C) (c : C) :=
  (∀ a < c, ∃ y ∈ S, a < y ∧ y < c) ∧ (∀ b > c, ∃ y ∈ S, c < y ∧ y < b)

private theorem narrow {x : List J} {j : J} {n : ℕ} {a b c : C}
    (h : Straddle (level x (n + 1)) c) (ha : a ∈ level (x ++ [j]) n)
    (hb : b ∈ level (x ++ [j]) n) (hac : a < c) (hcb : c < b) :
    Straddle (level (x ++ [j]) n) c := by
  have hh {y} (hy : y ∈ level x (n + 1)) (hay : a < y) (hyb : y < b) :
      y ∈ level (x ++ [j]) n := by
    obtain ⟨u, -, rfl⟩ := ha
    obtain ⟨v, -, rfl⟩ := hb
    obtain ⟨w, hw, rfl⟩ := hy
    by_cases hp : x ++ [j] <+: x ++ w
    · obtain ⟨t, ht⟩ := hp
      refine ⟨t, ?_, congrArg f ht⟩
      have := congrArg List.length ht
      simp only [List.length_append, List.length_singleton] at this
      omega
    have h₀ := LotOrder.outside _ (key_injective A) _ _ hp
    exact (hay.not_ge (principal_lt_principal.mpr
      ((h₀ u).mp ((h₀ v).mpr (principal_lt_principal.mp hyb)))).le).elim
  constructor
  · intro z hz
    obtain ⟨y, hy, hyz, hyc⟩ := h.1 _ (max_lt hz hac)
    exact ⟨y, hh hy (lt_of_le_of_lt (le_max_right _ _) hyz) (hyc.trans hcb),
      lt_of_le_of_lt (le_max_left _ _) hyz, hyc⟩
  · intro z hz
    obtain ⟨y, hy, hyc, hyz⟩ := h.2 _ (lt_min hz hcb)
    exact ⟨y, hh hy (hac.trans hyc) (hyz.trans_le (min_le_right _ _)),
      hyc, hyz.trans_le (min_le_left _ _)⟩

private theorem no_straddle {c : C} (hc : ∀ x, f x ≠ c) (x : List J) (n : ℕ) :
    ¬Straddle (level x n) c := by
  induction n generalizing x with
  | zero =>
    intro h
    rcases (hc x).lt_or_gt with h₁ | h₁
    · obtain ⟨_, ⟨u, hu, rfl⟩, hl, -⟩ := h.1 _ h₁
      simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hu)] at hl
    · obtain ⟨_, ⟨u, hu, rfl⟩, -, hl⟩ := h.2 _ h₁
      simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hu)] at hl
  | succ n ih =>
    intro h
    rcases (hc x).lt_or_gt with hx | hx
    · have step {y} (hy : y ∈ level x (n + 1)) (hl : f x < y) :
          ∃ i u, u.length ≤ n ∧ branch x false i u = y := by
        obtain ⟨(_ | ⟨⟨(_ | _), i⟩, u⟩), hu, rfl⟩ := hy
        · simp at hl
        · exact ⟨i, u, Nat.le_of_succ_le_succ hu, rfl⟩
        · exact ((below x i u).not_ge hl.le).elim
      obtain ⟨y, hy, hxy, hyc⟩ := h.1 _ hx
      obtain ⟨i, u, hu, rfl⟩ := step hy hxy
      obtain ⟨j, ⟨v, hv, hvc⟩, hj⟩ := least (x := x)
        (P := fun j ↦ ∃ v : List J, v.length ≤ n ∧ branch x false j v < c) ⟨i, u, hu, hyc⟩
      obtain ⟨_, -, b, hb, hmax⟩ := extreme (x ++ [(false, j)]) n
      have hv' : branch x false j v ∈ level (x ++ [(false, j)]) n :=
        ⟨v, hv, by simp [branch]⟩
      rcases lt_or_ge b c with hbc | hbc
      · obtain ⟨z, hz, hbz, hzc⟩ := h.1 _ hbc
        obtain ⟨k, w, hw, rfl⟩ := step hz
          ((above x j v).trans_le ((hmax _ hv').2.trans hbz.le))
        rcases (hj k ⟨w, hw, hzc⟩).eq_or_lt with e | e
        · obtain rfl := (code A x).injective e
          exact hbz.not_ge (hmax _ ⟨w, hw, by simp [branch]⟩).2
        exact hbz.not_ge ((compare_right e w v).le.trans (hmax _ hv').2)
      · apply ih _ (narrow h hv' hb hvc _)
        obtain ⟨_, -, rfl⟩ := hb
        exact lt_of_le_of_ne hbc (hc _).symm
    · have step {y} (hy : y ∈ level x (n + 1)) (hl : y < f x) :
          ∃ i u, u.length ≤ n ∧ branch x true i u = y := by
        obtain ⟨(_ | ⟨⟨(_ | _), i⟩, u⟩), hu, rfl⟩ := hy
        · simp at hl
        · exact ((above x i u).not_ge hl.le).elim
        · exact ⟨i, u, Nat.le_of_succ_le_succ hu, rfl⟩
      obtain ⟨y, hy, hyc, hxy⟩ := h.2 _ hx
      obtain ⟨i, u, hu, rfl⟩ := step hy hxy
      obtain ⟨j, ⟨v, hv, hvc⟩, hj⟩ := least (x := x)
        (P := fun j ↦ ∃ v : List J, v.length ≤ n ∧ c < branch x true j v) ⟨i, u, hu, hyc⟩
      obtain ⟨a, ha, _, -, hmin⟩ := extreme (x ++ [(true, j)]) n
      have hv' : branch x true j v ∈ level (x ++ [(true, j)]) n :=
        ⟨v, hv, by simp [branch]⟩
      rcases lt_or_ge c a with hca | hca
      · obtain ⟨z, hz, hzc, hza⟩ := h.2 _ hca
        obtain ⟨k, w, hw, rfl⟩ := step hz
          (hza.trans_le ((hmin _ hv').1.trans (below x j v).le))
        rcases (hj k ⟨w, hw, hzc⟩).eq_or_lt with e | e
        · obtain rfl := (code A x).injective e
          exact hza.not_ge (hmin _ ⟨w, hw, by simp [branch]⟩).1
        exact hza.not_ge ((hmin _ hv').1.trans (compare_left e v w).le)
      · apply ih _ (narrow h ha hv' _ hvc)
        obtain ⟨_, -, rfl⟩ := ha
        exact lt_of_le_of_ne hca (hc _)


-- An original vertex cannot lie in the closure of a countable set missing it.
private def Remote (c : C) :=
  ∀ S : Set C, S.Countable → c ∈ closure S → c ∈ S

private theorem remote_old {c : C} (h : Remote c) : ∃ x, f x = c := by
  by_contra! hc
  have leftClose : ∃ n, ∀ a < c, ∃ y ∈ level [] n, a < y ∧ y < c := by
    by_contra! h'
    choose a ha hs using h'
    have hl : IsLUB (range a) c := by
      refine ⟨by rintro _ ⟨n, rfl⟩; exact (ha n).le, fun z hz ↦ le_of_not_gt fun hz' ↦ ?_⟩
      obtain ⟨u, hzu, huc⟩ := inside hz'
      exact huc.not_ge (hs u.length (f u) ⟨u, le_rfl, rfl⟩
        ((hz (mem_range_self _)).trans_lt hzu))
    obtain ⟨n, hn⟩ := h _ (countable_range a) (hl.mem_closure (range_nonempty _))
    exact (ha n).ne hn
  have rightClose : ∃ n, ∀ b > c, ∃ y ∈ level [] n, c < y ∧ y < b := by
    by_contra! h'
    choose b hb ht using h'
    have hr : IsGLB (range b) c := by
      refine ⟨by rintro _ ⟨n, rfl⟩; exact (hb n).le, fun z hz ↦ le_of_not_gt fun hz' ↦ ?_⟩
      obtain ⟨u, hcu, huz⟩ := inside hz'
      exact (huz.trans_le (hz (mem_range_self _))).not_ge
        (ht u.length (f u) ⟨u, le_rfl, rfl⟩ hcu)
    obtain ⟨n, hn⟩ := h _ (countable_range b) (hr.mem_closure (range_nonempty _))
    exact (hb n).ne hn.symm
  obtain ⟨n, hn⟩ := leftClose
  obtain ⟨m, hm⟩ := rightClose
  apply no_straddle hc [] (max n m)
  constructor
  · intro a ha
    obtain ⟨_, ⟨u, hu, rfl⟩, h₁, h₂⟩ := hn a ha
    exact ⟨_, ⟨u, hu.trans (le_max_left _ _), rfl⟩, h₁, h₂⟩
  · intro b hb
    obtain ⟨_, ⟨u, hu, rfl⟩, h₁, h₂⟩ := hm b hb
    exact ⟨_, ⟨u, hu.trans (le_max_right _ _), rfl⟩, h₁, h₂⟩

-- Move each member of S strictly towards the vertex to obtain an old vertex.
private theorem lower_bound (x : List J) {S : Set C} (hn : f x ∉ S) (hc : f x ∈ closure S) :
    LotCard.label x ≤ #S := by
  have near (y : S) : ∃ z : X, z ≠ pt x ∧
      (y.val < principal z ∧ z < pt x ∨ pt x < z ∧ principal z < y.val) := by
    rcases lt_or_gt_of_ne (show y.val ≠ f x from fun e ↦ hn (e ▸ y.property)) with h | h
    · obtain ⟨z, hz, h'⟩ := inside h
      have ht := principal_lt_principal.mp h'
      exact ⟨pt z, ht.ne, Or.inl ⟨hz, ht⟩⟩
    · obtain ⟨z, hz, h'⟩ := inside h
      have ht := principal_lt_principal.mp hz
      exact ⟨pt z, ht.ne.symm, Or.inr ⟨ht, h'⟩⟩
  choose g hg hf using near
  refine (lower x (S := range g) ?_ ?_).trans mk_range_le
  · rintro ⟨y, hy⟩
    exact hg y hy
  apply mem_closure_iff.mpr
  intro U ho hx
  obtain ⟨a, b, ⟨ha, hb⟩, h⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
  obtain ⟨y, ⟨hy, hz⟩, hs⟩ := mem_closure_iff.mp hc _ isOpen_Ioo
    (show f x ∈ Ioo (principal a) (principal b) from
      ⟨principal_lt_principal.mpr ha, principal_lt_principal.mpr hb⟩)
  refine ⟨_, h ?_, mem_range_self (f := g) ⟨y, hs⟩⟩
  rcases hf ⟨y, hs⟩ with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
  · exact ⟨principal_lt_principal.mp (hy.trans h₁), h₂.trans hb⟩
  exact ⟨ha.trans h₁, principal_lt_principal.mp (h₂.trans hz)⟩

private theorem old_remote (x : List J) : Remote (f x) := by
  intro S hs hc
  by_contra hn
  exact (LotCard.large x).not_ge ((lower_bound x hn hc).trans
    (mk_le_aleph0_iff.mpr hs.to_subtype))

private abbrev Y := ↥(Iio (f []))

private theorem high (y : Y) : y.val < f [] := y.property

private theorem old_image (e : Y ≃ₜ Y) (x : List J) (y : Y) (hx : y.val = f x) :
    ∃ z, f z = (e y).val := by
  apply remote_old
  intro S hs hc
  have ho : IsOpenMap (Subtype.val : Y → C) := isOpen_Iio.isOpenMap_subtypeVal
  have he : e y ∈ closure ((Subtype.val : Y → C) ⁻¹' S) :=
    ho.preimage_closure_subset_closure_preimage hc
  let g : Y → C := Subtype.val ∘ e.symm
  have hmem := image_closure_subset_closure_image (show Continuous g from
    continuous_subtypeVal.comp e.symm.continuous) (mem_image_of_mem g he)
  have hg : g (e y) = f x := by simp [g, hx]
  rw [hg] at hmem
  obtain ⟨a, ha, h⟩ := old_remote x _ ((hs.preimage Subtype.val_injective).image g) hmem
  have h' : e.symm a = y := Subtype.ext (h.trans hx.symm)
  rw [← h', e.apply_symm_apply]
  exact ha


private theorem le_image (e : Y ≃ₜ Y) (x z : List J) (y : Y)
    (hx : f x = y.val) (hz : f z = (e y).val) :
    LotCard.label z ≤ LotCard.label x := by
  let v (a : A x) : Y := ⟨principal (lo x a),
    (principal_lt_principal.mpr (lo_lt x a)).trans (hx.trans_lt (high y))⟩
  have hw : y ∈ closure (range v) := by
    rw [closure_subtype, ← range_comp, ← hx]
    have h := image_closure_subset_closure_image
      (DedekindCut.continuous_principal (α := X)) (mem_image_of_mem _ (witness x))
    rw [← range_comp] at h
    exact h
  let g : Y → C := Subtype.val ∘ e
  have hm := image_closure_subset_closure_image
    (show Continuous g from continuous_subtypeVal.comp e.continuous) (mem_image_of_mem g hw)
  change g y ∈ closure (g '' range v) at hm
  rw [show g y = f z from hz.symm] at hm
  refine (lower_bound z ?_ hm).trans (mk_image_le.trans (mk_range_le.trans (sizeA x).le))
  rintro ⟨_, ⟨a, rfl⟩, he⟩
  have h : v a = y := e.injective (Subtype.ext (he.trans hz))
  exact (principal_lt_principal.mpr (lo_lt x a)).ne ((congrArg Subtype.val h).trans hx.symm)

private instance : Nonempty Y := ⟨⟨_, below [] (Classical.arbitrary _) []⟩⟩
private instance : NoMaxOrder Y where
  exists_gt y := by
    obtain ⟨a, ha, hb⟩ := inside (high y)
    exact ⟨⟨_, hb⟩, ha⟩

private instance : RigidSpace Y where
  out e := by
    let D := {y : Y | ∃ x, f x = y.val}
    have hd : Dense D := by
      apply dense_of_exists_between
      intro a b hab
      obtain ⟨x, ha, hb⟩ := inside (show a.val < b.val from hab)
      exact ⟨⟨_, hb.trans (high b)⟩, ⟨x, rfl⟩, ha, hb⟩
    apply Homeomorph.ext
    have he : D ⊆ {y | e y = y} := by
      rintro y ⟨x, hx⟩
      obtain ⟨z, hz⟩ := old_image e x y hx.symm
      have he := LotCard.inj (le_antisymm (le_image e x z y hx hz)
        (le_image e.symm z x (e y) hz (by simpa using hx)))
      exact Subtype.ext (hz.symm.trans ((congrArg f he).trans hx))
    exact fun x ↦ closure_minimal he (isClosed_eq e.continuous continuous_id) (hd x)

private theorem bdd (S : Set Y) (hs : S.Countable) : BddAbove S := by
  by_contra hn
  have h := not_bddAbove_iff.mp hn
  have hl : IsLUB (Subtype.val '' S) (f []) := by
    constructor
    · rintro _ ⟨y, -, rfl⟩
      exact (high y).le
    · intro z hz
      by_contra! hz'
      obtain ⟨y, hy, hzy⟩ := h (⟨z, hz'⟩ : Y)
      exact hzy.not_ge (hz (mem_image_of_mem _ hy))
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨a, ha, -⟩ := h y
  obtain ⟨t, -, ht⟩ := old_remote [] _ (hs.image Subtype.val)
    (hl.mem_closure ⟨_, mem_image_of_mem _ ha⟩)
  exact (high t).ne ht

private instance : OrderBot Y where
  bot := ⟨⊥, bot_lt_of_lt (high (Classical.arbitrary Y))⟩
  bot_le _ := show (⊥ : C) ≤ _ from bot_le

private instance : Inhabited Y := ⟨⊥⟩

private instance : CountablyCompactSpace Y :=
  countablyCompactSpace_of_omegaBounded (omegaBounded_of_countable_bddAbove bdd)

private theorem not_compact : ¬CompactSpace Y := by
  intro _
  obtain ⟨y, -, hy⟩ := isCompact_univ.exists_isGreatest (univ_nonempty (α := Y))
  obtain ⟨z, hz⟩ := exists_gt y
  exact hz.not_ge (hy (mem_univ z))

private theorem not_meta : ¬MetacompactSpace Y :=
  fun _ ↦ not_compact compactSpace_of_metacompactSpace_of_countablyCompactSpace

private theorem not_para : ¬ParacompactSpace Y := fun _ ↦ not_meta inferInstance

private theorem not_real : ¬RealcompactSpace Y := by
  intro _
  have : PseudocompactSpace Y := .of_countablyCompactSpace
  exact not_compact RealcompactSpace.compactSpace

private theorem not_seq : ¬SequentiallyDiscreteSpace Y := by
  intro _
  obtain ⟨u, hu⟩ := Nat.exists_strictMono Y
  have he := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    (tendsto_atTop_ciSup hu.monotone (bdd _ (countable_range u)))
  obtain ⟨n, hn⟩ := eventually_atTop.1 he
  exact (hu (Nat.lt_succ_self n)).ne ((hn n le_rfl).trans (hn (n+1) (Nat.le_succ n)).symm)

private theorem no_dispersion : ¬HasCountableDispersionSet Y := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  obtain ⟨x, hx⟩ := bdd D hd
  obtain ⟨y, hy⟩ := exists_gt x
  obtain ⟨z, hz⟩ := exists_gt y
  have hs : Icc y z ⊆ Dᶜ := fun _ hp hq ↦ hy.not_ge (hp.1.trans (hx hq))
  exact hz.ne (ht _ hs isPreconnected_Icc (left_mem_Icc.mpr hz.le) (right_mem_Icc.mpr hz.le))


private theorem ordered : ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

end

public section

/-- TBE-OP-6858. A rigid linearly ordered space failing paracompactness. -/
theorem op6858 : Curated100Frontier6858 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_para⟩

/-- TBE-OP-7014. A rigid linearly ordered space failing metacompactness. -/
theorem op7014 : Curated100Frontier7014 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_meta⟩

/-- TBE-OP-7045. A rigid linearly ordered space failing hereditary paracompactness. -/
theorem op7045 : Curated100Frontier7045 :=
  ⟨Y, inferInstance, ordered, inferInstance,
    fun _ ↦ not_para CompactHausdorff.hereditarilyParacompact_paracompact⟩

/-- TBE-OP-7318. A rigid linearly ordered space failing realcompactness. -/
theorem op7318 : Curated100Frontier7318 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_real⟩

/-- TBE-OP-8205. A rigid linearly ordered space failing total separation. -/
theorem op8205 : Curated100Frontier8205 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ no_dispersion inferInstance⟩

/-- TBE-OP-8218. A rigid linearly ordered space of nonzero dimension. -/
theorem op8218 : Curated100Frontier8218 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ no_dispersion inferInstance⟩

/-- TBE-OP-8256. A rigid linearly ordered space failing the P-space property. -/
theorem op8256 : Curated100Frontier8256 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ not_seq PSpace.sequentiallyDiscreteSpace⟩

/-- TBE-OP-8371. A rigid linearly ordered space failing total disconnectedness. -/
theorem op8371 : Curated100Frontier8371 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ no_dispersion inferInstance⟩

/-- TBE-OP-8388. A rigid linearly ordered space with a strictly increasing convergent sequence. -/
theorem op8388 : Curated100Frontier8388 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_seq⟩

/-- TBE-OP-8446. A rigid linearly ordered space with an infinite compact subspace. -/
theorem op8446 : Curated100Frontier8446 :=
  ⟨Y, inferInstance, ordered, inferInstance,
    fun _ ↦ not_seq AnticompactSpace.sequentiallyDiscreteSpace⟩

/-- TBE-OP-8525. A rigid linearly ordered space without a countable dispersion set. -/
theorem op8525 : Curated100Frontier8525 :=
  ⟨Y, inferInstance, ordered, inferInstance, no_dispersion⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidRay

end _Consolidated_003

-- Source: SigmaGroup/SigmaCases.lean
section _Consolidated_004

/-!
# Catalogue applications of a countably compact group with countable supports

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SigmaGroup

open FrontierMined TopologyByExample.SigmaProduct

private theorem no_sigmaCompact : ¬(SigmaCompactSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_lindelof
  exact inferInstance

private theorem has_bihomogeneous : BihomogeneousSpace LargeIndex.Space := by
  have := LargeIndex.has_admitsTopologicalGroupStructure
  exact PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

private theorem has_homogeneous : HomogeneousSpace LargeIndex.Space := by
  have := has_bihomogeneous
  exact PolishSpaces.bihomogeneous_homogeneous

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_lindelof
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_firstCountable
  exact inferInstance

private theorem has_sequential : SequentialSpace LargeIndex.Space := by
  have := LargeIndex.has_frechetUrysohn
  exact inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace LargeIndex.Space := by
  have := LargeIndex.has_totallySeparated
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_fullyT4 : ¬(FullyT4Space LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_paracompact
  exact FullyT4Space.paracompactSpace

private theorem no_locallyCompact : ¬(LocallyCompactSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_weaklyLocallyCompact
  exact weaklyLocallyCompactSpace_of_locallyCompactSpace

private theorem has_radial : RadialSpace LargeIndex.Space := by
  have := LargeIndex.has_frechetUrysohn
  exact CompactHausdorff.frechetUrysohn_radial

private theorem has_sober : SoberSpace LargeIndex.Space := by
  have := LargeIndex.has_t2
  exact soberSpace_of_t2Space

private theorem no_coreCompact : ¬(CoreCompactSpace LargeIndex.Space) := by
  intro h
  have := has_sober
  apply no_locallyCompact
  exact locallyCompactSpace_of_sober_of_coreCompact

private theorem has_pseudocompact : PseudocompactSpace LargeIndex.Space := by
  have := LargeIndex.has_countablyCompact
  exact inferInstance

private theorem no_locallyRelativelyCompact : ¬(LocallyRelativelyCompactSpace LargeIndex.Space)
    := by
  intro h
  apply LargeIndex.no_weaklyLocallyCompact
  exact inferInstance

/-- TBE-OP-6912 follows from the countable support subgroup of a Boolean cube. -/
theorem op6912 : Curated100Frontier6912 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_sigmaCompact⟩

/-- TBE-OP-7206 follows from the countable support subgroup of a Boolean cube. -/
theorem op7206 : Curated100Frontier7206 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_sigmaCompact⟩

/-- TBE-OP-7493 follows from the countable support subgroup of a Boolean cube. -/
theorem op7493 : Curated100Frontier7493 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_hereditarilyLindelof⟩

/-- TBE-OP-7506 follows from the countable support subgroup of a Boolean cube. -/
theorem op7506 : Curated100Frontier7506 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_totallySeparated, LargeIndex.no_realcompact⟩

/-- TBE-OP-7602 follows from the countable support subgroup of a Boolean cube. -/
theorem op7602 : Curated100Frontier7602 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7610 follows from the countable support subgroup of a Boolean cube. -/
theorem op7610 : Curated100Frontier7610 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, no_hereditarilyParacompact⟩

/-- TBE-OP-7616 follows from the countable support subgroup of a Boolean cube. -/
theorem op7616 : Curated100Frontier7616 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7624 follows from the countable support subgroup of a Boolean cube. -/
theorem op7624 : Curated100Frontier7624 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, LargeIndex.no_perfectlyNormal⟩

/-- TBE-OP-7650 follows from the countable support subgroup of a Boolean cube. -/
theorem op7650 : Curated100Frontier7650 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, LargeIndex.no_completelyNormal⟩

/-- TBE-OP-7653 follows from the countable support subgroup of a Boolean cube. -/
theorem op7653 : Curated100Frontier7653 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, no_hereditarilyParacompact⟩

/-- TBE-OP-7654 follows from the countable support subgroup of a Boolean cube. -/
theorem op7654 : Curated100Frontier7654 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_hereditarilyParacompact⟩

/-- TBE-OP-7678 follows from the countable support subgroup of a Boolean cube. -/
theorem op7678 : Curated100Frontier7678 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_perfectlyNormal⟩

/-- TBE-OP-7682 follows from the countable support subgroup of a Boolean cube. -/
theorem op7682 : Curated100Frontier7682 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_completelyNormal⟩

/-- TBE-OP-7697 follows from the countable support subgroup of a Boolean cube. -/
theorem op7697 : Curated100Frontier7697 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_completelyNormal⟩

/-- TBE-OP-7701 follows from the countable support subgroup of a Boolean cube. -/
theorem op7701 : Curated100Frontier7701 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_firstCountable⟩

/-- TBE-OP-7750 follows from the countable support subgroup of a Boolean cube. -/
theorem op7750 : Curated100Frontier7750 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, has_totallyDisconnected,
    LargeIndex.no_realcompact⟩

/-- TBE-OP-7764 follows from the countable support subgroup of a Boolean cube. -/
theorem op7764 : Curated100Frontier7764 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_hereditarilySeparable⟩

/-- TBE-OP-7778 follows from the countable support subgroup of a Boolean cube. -/
theorem op7778 : Curated100Frontier7778 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_totallySeparated,
    LargeIndex.no_realcompact⟩

/-- TBE-OP-7779 follows from the countable support subgroup of a Boolean cube. -/
theorem op7779 : Curated100Frontier7779 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    LargeIndex.no_separable⟩

/-- TBE-OP-7782 follows from the countable support subgroup of a Boolean cube. -/
theorem op7782 : Curated100Frontier7782 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, no_hereditarilyParacompact⟩

/-- TBE-OP-7790 follows from the countable support subgroup of a Boolean cube. -/
theorem op7790 : Curated100Frontier7790 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_totallyDisconnected, LargeIndex.no_realcompact⟩

/-- TBE-OP-7811 follows from the countable support subgroup of a Boolean cube. -/
theorem op7811 : Curated100Frontier7811 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, no_fullyT4⟩

/-- TBE-OP-7870 follows from the countable support subgroup of a Boolean cube. -/
theorem op7870 : Curated100Frontier7870 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countablyCompact, no_locallyCompact⟩

/-- TBE-OP-7894 follows from the countable support subgroup of a Boolean cube. -/
theorem op7894 : Curated100Frontier7894 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    no_hereditarilyParacompact⟩

/-- TBE-OP-7915 follows from the countable support subgroup of a Boolean cube. -/
theorem op7915 : Curated100Frontier7915 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7951 follows from the countable support subgroup of a Boolean cube. -/
theorem op7951 : Curated100Frontier7951 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    no_coreCompact⟩

/-- TBE-OP-7960 follows from the countable support subgroup of a Boolean cube. -/
theorem op7960 : Curated100Frontier7960 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    LargeIndex.no_weaklyLocallyCompact⟩

/-- TBE-OP-7973 follows from the countable support subgroup of a Boolean cube. -/
theorem op7973 : Curated100Frontier7973 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_pseudocompact, LargeIndex.no_weaklyLocallyCompact⟩

/-- TBE-OP-7974 follows from the countable support subgroup of a Boolean cube. -/
theorem op7974 : Curated100Frontier7974 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    no_fullyT4⟩

/-- TBE-OP-7975 follows from the countable support subgroup of a Boolean cube. -/
theorem op7975 : Curated100Frontier7975 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_hereditarilySeparable⟩

/-- TBE-OP-7984 follows from the countable support subgroup of a Boolean cube. -/
theorem op7984 : Curated100Frontier7984 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_coreCompact⟩

/-- TBE-OP-7995 follows from the countable support subgroup of a Boolean cube. -/
theorem op7995 : Curated100Frontier7995 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_separable⟩

/-- TBE-OP-8002 follows from the countable support subgroup of a Boolean cube. -/
theorem op8002 : Curated100Frontier8002 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, no_fullyT4⟩

/-- TBE-OP-8049 follows from the countable support subgroup of a Boolean cube. -/
theorem op8049 : Curated100Frontier8049 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, no_fullyT4⟩

/-- TBE-OP-8106 follows from the countable support subgroup of a Boolean cube. -/
theorem op8106 : Curated100Frontier8106 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    no_locallyCompact⟩

/-- TBE-OP-8146 follows from the countable support subgroup of a Boolean cube. -/
theorem op8146 : Curated100Frontier8146 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_locallyCompact⟩

/-- TBE-OP-8186 follows from the countable support subgroup of a Boolean cube. -/
theorem op8186 : Curated100Frontier8186 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_metacompact⟩

/-- TBE-OP-8303 follows from the countable support subgroup of a Boolean cube. -/
theorem op8303 : Curated100Frontier8303 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    no_locallyRelativelyCompact⟩

/-- TBE-OP-8307 follows from the countable support subgroup of a Boolean cube. -/
theorem op8307 : Curated100Frontier8307 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    LargeIndex.no_completelyNormal⟩

/-- TBE-OP-8351 follows from the countable support subgroup of a Boolean cube. -/
theorem op8351 : Curated100Frontier8351 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_normal, LargeIndex.no_paracompact⟩

/-- TBE-OP-8386 follows from the countable support subgroup of a Boolean cube. -/
theorem op8386 : Curated100Frontier8386 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, LargeIndex.no_metacompact⟩

/-- TBE-OP-8541 follows from the countable support subgroup of a Boolean cube. -/
theorem op8541 : Curated100Frontier8541 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_firstCountable⟩

/-- TBE-OP-8904 follows from the countable support subgroup of a Boolean cube. -/
theorem op8904 : Curated100Frontier8904 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, LargeIndex.no_metacompact⟩

/-- TBE-OP-9294 follows from the countable support subgroup of a Boolean cube. -/
theorem op9294 : Curated100Frontier9294 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_normal, LargeIndex.no_metacompact⟩

/-- TBE-OP-9316 follows from the countable support subgroup of a Boolean cube. -/
theorem op9316 : Curated100Frontier9316 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_weightAtMostC⟩

/-- TBE-OP-9320 follows from the countable support subgroup of a Boolean cube. -/
theorem op9320 : Curated100Frontier9320 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    LargeIndex.no_metacompact⟩

end TopologyByExample.OpenProblems.Solutions.SigmaGroup

end

end _Consolidated_004

-- Source: TbeOp6664/ConsequencesOfGroup.lean
section _Consolidated_005

/-!
# Further properties of the biconnected subgroup of a product of planes

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup

open FrontierMined BiconnectedGroups

private theorem closed_markers :
    ∃ s : Set Example, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := by
  obtain ⟨p, hp, hcl, hd⟩ := closed_discrete_example
  exact ⟨range p, hcl, isDiscrete_iff_discreteTopology.mpr hd,
    by rw [Cardinal.mk_range_eq p hp, Cardinal.mk_real]⟩

private theorem has_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Example :=
  inferInstance

private theorem has_biconnected : BiconnectedSpace Example := inferInstance

private theorem no_secondCountable : ¬(SecondCountableTopology Example) := by
  intro h
  apply not_firstCountable_example
  exact inferInstance

private theorem no_subsingleton : ¬(Subsingleton Example) := by
  intro h
  apply not_firstCountable_example
  exact inferInstance

private theorem no_fixedPointProperty : ¬(FixedPointProperty Example) := by
  intro h
  apply no_subsingleton
  exact PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton

private theorem has_t2 : T2Space Example := inferInstance

private theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace Example) := by
  intro h
  apply no_subsingleton
  exact subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace

private theorem no_countableExtent : ¬(∀ s : Set Example, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  not_countableExtent_of_exists_closed_discrete_continuum_le closed_markers

private theorem no_lindelof : ¬(LindelofSpace Example) := by
  intro h
  apply no_countableExtent
  exact countableExtent_of_lindelofSpace

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Example) := by
  intro h
  apply no_lindelof
  exact inferInstance

private theorem no_locallyRelativelyCompact : ¬(LocallyRelativelyCompactSpace Example) := by
  intro h
  apply no_weaklyLocallyCompact
  exact inferInstance

private theorem has_separable : SeparableSpace Example := inferInstance

private theorem no_normal : ¬(NormalSpace Example) :=
  not_normalSpace_of_exists_closed_discrete_continuum_le closed_markers

private theorem no_fullyT4 : ¬(FullyT4Space Example) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_countablyParacompact : ¬(CountablyParacompactSpace Example) :=
  not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le closed_markers

private theorem no_paracompact : ¬(ParacompactSpace Example) := by
  intro h
  apply no_countablyParacompact
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace Example) := by
  intro h
  apply no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem no_countablyCompact : ¬(CountablyCompactSpace Example) := by
  intro h
  apply not_pseudocompact_example
  exact inferInstance

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace Example) := by
  intro h
  apply no_countablyCompact
  exact inferInstance

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Example) := by
  intro h
  apply no_countablyParacompact
  exact countablyParacompactSpace_of_perfectlyNormalSpace

private theorem no_sequential : ¬(SequentialSpace Example) := by
  intro h
  apply not_countablyTight_example
  exact CompactHausdorff.sequential_countablyTight

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace Example) := by
  intro h
  apply no_sequential
  exact inferInstance

private theorem has_bihomogeneous : BihomogeneousSpace Example :=
  PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

private theorem has_homogeneous : HomogeneousSpace Example := by
  have := has_bihomogeneous
  exact PolishSpaces.bihomogeneous_homogeneous

private theorem no_stronglyConnected : ¬(StronglyConnectedSpace Example) := by
  intro h
  apply not_pseudocompact_example
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Example) := by
  intro h
  apply not_countablyTight_example
  exact CompactHausdorff.hereditarilySeparable_countablyTight

private theorem no_metacompact : ¬(MetacompactSpace Example) := by
  intro h
  apply no_lindelof
  exact lindelofSpace_of_separableSpace_of_metacompactSpace

private theorem no_completelyNormal : ¬(CompletelyNormalSpace Example) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_locallyConnected : ¬(LocallyConnectedSpace Example) := by
  intro h
  apply no_stronglyConnected
  exact stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace

private theorem no_hyperconnected : ¬(PreirreducibleSpace Example) := by
  intro h
  apply no_stronglyConnected
  exact inferInstance

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk Example < Cardinal.continuum) :=
  cardinalityContinuum_not_less cardinal_example

private theorem no_sigmaCompact : ¬(SigmaCompactSpace Example) := by
  intro h
  apply no_lindelof
  exact inferInstance

private theorem no_anticompact : ¬(AnticompactSpace Example) := by
  intro h
  have hneg : ¬(HasNontrivialConvergentSequence Example) :=
    not_hasNontrivialConvergentSequence_of_anticompactSpace
  exact hneg convergent_example

private theorem no_countable : ¬(Countable Example) := by
  intro h
  apply no_cardinalityLessThanC
  exact countable_cardinalityLessThanContinuum

private theorem has_cardinalityAtMostC : Cardinal.mk Example ≤ Cardinal.continuum :=
  CompactHausdorff.cardinalityContinuum_le cardinal_example

private theorem no_containsBetaNat : ¬(ContainsBetaNat Example) := by
  intro h
  have hneg : ¬(Cardinal.mk Example ≤ Cardinal.continuum) :=
    CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
  exact hneg has_cardinalityAtMostC

/-- TBE-OP-6900 follows from the biconnected subgroup of a product of planes. -/
theorem op6900 : Curated100Frontier6900 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_secondCountable⟩

/-- TBE-OP-6965 follows from the biconnected subgroup of a product of planes. -/
theorem op6965 : Curated100Frontier6965 :=
  ⟨Example, inferInstance, has_biconnected, no_fixedPointProperty, no_weaklyLocallyCompact⟩

/-- TBE-OP-6982 follows from the biconnected subgroup of a product of planes. -/
theorem op6982 : Curated100Frontier6982 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    not_firstCountable_example⟩

/-- TBE-OP-6984 follows from the biconnected subgroup of a product of planes. -/
theorem op6984 : Curated100Frontier6984 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7036 follows from the biconnected subgroup of a product of planes. -/
theorem op7036 : Curated100Frontier7036 :=
  ⟨Example, inferInstance, has_biconnected, no_fixedPointProperty, no_locallyRelativelyCompact⟩

/-- TBE-OP-7043 follows from the biconnected subgroup of a product of planes. -/
theorem op7043 : Curated100Frontier7043 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_fullyT4⟩

/-- TBE-OP-7049 follows from the biconnected subgroup of a product of planes. -/
theorem op7049 : Curated100Frontier7049 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_hereditarilyParacompact⟩

/-- TBE-OP-7054 follows from the biconnected subgroup of a product of planes. -/
theorem op7054 : Curated100Frontier7054 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_lindelof⟩

/-- TBE-OP-7062 follows from the biconnected subgroup of a product of planes. -/
theorem op7062 : Curated100Frontier7062 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_sequentiallyCompact⟩

/-- TBE-OP-7127 follows from the biconnected subgroup of a product of planes. -/
theorem op7127 : Curated100Frontier7127 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_perfectlyNormal⟩

/-- TBE-OP-7133 follows from the biconnected subgroup of a product of planes. -/
theorem op7133 : Curated100Frontier7133 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_frechetUrysohn⟩

/-- TBE-OP-7134 follows from the biconnected subgroup of a product of planes. -/
theorem op7134 : Curated100Frontier7134 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_stronglyConnected⟩

/-- TBE-OP-7136 follows from the biconnected subgroup of a product of planes. -/
theorem op7136 : Curated100Frontier7136 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_countablyCompact⟩

/-- TBE-OP-7138 follows from the biconnected subgroup of a product of planes. -/
theorem op7138 : Curated100Frontier7138 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_hereditarilySeparable⟩

/-- TBE-OP-7219 follows from the biconnected subgroup of a product of planes. -/
theorem op7219 : Curated100Frontier7219 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_countablyParacompact⟩

/-- TBE-OP-7222 follows from the biconnected subgroup of a product of planes. -/
theorem op7222 : Curated100Frontier7222 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_metacompact⟩

/-- TBE-OP-7229 follows from the biconnected subgroup of a product of planes. -/
theorem op7229 : Curated100Frontier7229 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_completelyNormal⟩

/-- TBE-OP-7232 follows from the biconnected subgroup of a product of planes. -/
theorem op7232 : Curated100Frontier7232 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_sequential⟩

/-- TBE-OP-7233 follows from the biconnected subgroup of a product of planes. -/
theorem op7233 : Curated100Frontier7233 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_locallyConnected⟩

/-- TBE-OP-7334 follows from the biconnected subgroup of a product of planes. -/
theorem op7334 : Curated100Frontier7334 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    not_countablyTight_example⟩

/-- TBE-OP-7337 follows from the biconnected subgroup of a product of planes. -/
theorem op7337 : Curated100Frontier7337 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_hyperconnected⟩

/-- TBE-OP-7338 follows from the biconnected subgroup of a product of planes. -/
theorem op7338 : Curated100Frontier7338 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_cardinalityLessThanC⟩

/-- TBE-OP-7348 follows from the biconnected subgroup of a product of planes. -/
theorem op7348 : Curated100Frontier7348 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_sigmaCompact⟩

/-- TBE-OP-7355 follows from the biconnected subgroup of a product of planes. -/
theorem op7355 : Curated100Frontier7355 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_anticompact⟩

/-- TBE-OP-7457 follows from the biconnected subgroup of a product of planes. -/
theorem op7457 : Curated100Frontier7457 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_normal⟩

/-- TBE-OP-7458 follows from the biconnected subgroup of a product of planes. -/
theorem op7458 : Curated100Frontier7458 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_countable⟩

/-- TBE-OP-7595 follows from the biconnected subgroup of a product of planes. -/
theorem op7595 : Curated100Frontier7595 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    not_pseudocompact_example⟩

/-- TBE-OP-7604 follows from the biconnected subgroup of a product of planes. -/
theorem op7604 : Curated100Frontier7604 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    convergent_example⟩

/-- TBE-OP-7608 follows from the biconnected subgroup of a product of planes. -/
theorem op7608 : Curated100Frontier7608 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    cardinal_example⟩

/-- TBE-OP-8296 follows from the biconnected subgroup of a product of planes. -/
theorem op8296 : Curated100Frontier8296 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, no_containsBetaNat,
    no_countablyParacompact⟩

/-- TBE-OP-8542 follows from the biconnected subgroup of a product of planes. -/
theorem op8542 : Curated100Frontier8542 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_hereditarilyLindelof⟩

/-- TBE-OP-8789 follows from the biconnected subgroup of a product of planes. -/
theorem op8789 : Curated100Frontier8789 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_hereditarilySeparable⟩

/-- TBE-OP-9114 follows from the biconnected subgroup of a product of planes. -/
theorem op9114 : Curated100Frontier9114 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_lindelof⟩

/-- TBE-OP-9220 follows from the biconnected subgroup of a product of planes. -/
theorem op9220 : Curated100Frontier9220 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, no_containsBetaNat, no_normal⟩

/-- TBE-OP-9606 follows from the biconnected subgroup of a product of planes. -/
theorem op9606 : Curated100Frontier9606 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, not_pseudocompact_example⟩

/-- TBE-OP-9986 follows from the biconnected subgroup of a product of planes. -/
theorem op9986 : Curated100Frontier9986 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_anticompact⟩

/-- TBE-OP-10069 follows from the biconnected subgroup of a product of planes. -/
theorem op10069 : Curated100Frontier10069 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, not_countablyTight_example⟩

/-- TBE-OP-10265 follows from the biconnected subgroup of a product of planes. -/
theorem op10265 : Curated100Frontier10265 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, cardinal_example,
    no_countablyParacompact⟩

/-- TBE-OP-10290 follows from the biconnected subgroup of a product of planes. -/
theorem op10290 : Curated100Frontier10290 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_metacompact⟩

/-- TBE-OP-10656 follows from the biconnected subgroup of a product of planes. -/
theorem op10656 : Curated100Frontier10656 :=
  ⟨Example, inferInstance, has_biconnected, cardinal_example, has_homogeneous⟩

/-- TBE-OP-10809 follows from the biconnected subgroup of a product of planes. -/
theorem op10809 : Curated100Frontier10809 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, cardinal_example, no_normal⟩

/-- TBE-OP-10825 follows from the biconnected subgroup of a product of planes. -/
theorem op10825 : Curated100Frontier10825 :=
  ⟨Example, inferInstance, has_biconnected, convergent_example, has_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup

end

end _Consolidated_005

-- Source: TbeOp6680/Powers.lean
section _Consolidated_006

/-!
# Further properties of the finite support space over the three-point fork

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ForkPowerExamples

open FrontierMined ForkPower

private theorem not_second_category : ¬¬IsMeagre (Set.univ : Set ForkPower) :=
  not_not.mpr meagre

private theorem has_anticompact : AnticompactSpace ForkPower := inferInstance

private theorem has_contractible : ContractibleSpace ForkPower := inferInstance

private theorem has_simplyConnected : SimplyConnectedSpace ForkPower := inferInstance

private theorem no_hasNontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence
    ForkPower) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_locallyPathConnected : LocallyPathConnectedSpace ForkPower := inferInstance

/-- TBE-OP-9223 follows from the finite support space over the three-point fork. -/
theorem op9223 : Curated100Frontier9223 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_ccc⟩

/-- TBE-OP-9513 follows from the finite support space over the three-point fork. -/
theorem op9513 : Curated100Frontier9513 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_second_category⟩

/-- TBE-OP-9549 follows from the finite support space over the three-point fork. -/
theorem op9549 : Curated100Frontier9549 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_ccc⟩

/-- TBE-OP-9577 follows from the finite support space over the three-point fork. -/
theorem op9577 : Curated100Frontier9577 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, not_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9593 follows from the finite support space over the three-point fork. -/
theorem op9593 : Curated100Frontier9593 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_separable⟩

/-- TBE-OP-9826 follows from the finite support space over the three-point fork. -/
theorem op9826 : Curated100Frontier9826 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_separable⟩

/-- TBE-OP-9829 follows from the finite support space over the three-point fork. -/
theorem op9829 : Curated100Frontier9829 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_baire⟩

/-- TBE-OP-9832 follows from the finite support space over the three-point fork. -/
theorem op9832 : Curated100Frontier9832 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_second_category⟩

/-- TBE-OP-9846 follows from the finite support space over the three-point fork. -/
theorem op9846 : Curated100Frontier9846 :=
  ⟨ForkPower, inferInstance, has_contractible, not_ccc, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10015 follows from the finite support space over the three-point fork. -/
theorem op10015 : Curated100Frontier10015 :=
  ⟨ForkPower, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_second_category⟩

/-- TBE-OP-10060 follows from the finite support space over the three-point fork. -/
theorem op10060 : Curated100Frontier10060 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_baire⟩

/-- TBE-OP-10062 follows from the finite support space over the three-point fork. -/
theorem op10062 : Curated100Frontier10062 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_separable⟩

/-- TBE-OP-10079 follows from the finite support space over the three-point fork. -/
theorem op10079 : Curated100Frontier10079 :=
  ⟨ForkPower, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_separable⟩

/-- TBE-OP-10118 follows from the finite support space over the three-point fork. -/
theorem op10118 : Curated100Frontier10118 :=
  ⟨ForkPower, inferInstance, has_contractible, not_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10131 follows from the finite support space over the three-point fork. -/
theorem op10131 : Curated100Frontier10131 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, not_ccc, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10139 follows from the finite support space over the three-point fork. -/
theorem op10139 : Curated100Frontier10139 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_second_category⟩

/-- TBE-OP-10770 follows from the finite support space over the three-point fork. -/
theorem op10770 : Curated100Frontier10770 :=
  ⟨ForkPower, inferInstance, has_locallyPathConnected, not_baire,
    no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10927 follows from the finite support space over the three-point fork. -/
theorem op10927 : Curated100Frontier10927 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_locallyPathConnected, not_baire⟩

end TopologyByExample.OpenProblems.Solutions.ForkPowerExamples

end

end _Consolidated_006

-- Source: WeightFibres.lean
section _Consolidated_007

/-!
# Bounding cardinality via the Kolmogorov quotient

The quotient has no greater weight. A countable dispersion set leaves
at most one point in each fibre. If there is no nontrivial convergent
sequence, all fibres are finite.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.WeightFibres

open FrontierMined CompactHausdorff

variable {X : Type} [TopologicalSpace X]

private abbrev q : X → SeparationQuotient X := SeparationQuotient.mk

private theorem bound [hw : WeightAtMostContinuum X]
    (hf : ∀ y, (q ⁻¹' ({y} : Set (SeparationQuotient X))).Countable) :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨B,hb,hs⟩ := hw.out
  have : WeightAtMostContinuum (SeparationQuotient X) :=
    ⟨Set.image q '' B,SeparationQuotient.isOpenQuotientMap_mk.isTopologicalBasis hb,
      mk_image_le.trans hs⟩
  have hn := aleph0_le_continuum.trans (cantor 𝔠).le
  have hl := weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum
    (X := SeparationQuotient X)
  exact (mk_le_mk_mul_of_mk_preimage_le q
    (fun y ↦ le_aleph0_iff_set_countable.mpr (hf y))).trans
      ((mul_le_mul' hl hn).trans_eq (mul_eq_self hn))

private theorem dispersion [WeightAtMostContinuum X] [h : HasCountableDispersionSet X] :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨S,hs,hd⟩ := h.exists_set
  apply bound
  intro y
  let F := q ⁻¹' ({y} : Set (SeparationQuotient X))
  have ht : (F \ S).Subsingleton := by
    apply hd _ (sdiff_subset_compl _ _)
    intro U V hu _ _ hU hV
    obtain ⟨a,ha,hua⟩ := hU
    obtain ⟨b,hb,hvb⟩ := hV
    have hq : Inseparable a b := SeparationQuotient.mk_eq_mk.mp
      ((show q a = y from ha.1).trans (show q b = y from hb.1).symm)
    exact ⟨b,hb,(hq.mem_open_iff hu).mp hua,hvb⟩
  exact (ht.countable.union hs).mono fun x hx ↦
    or_iff_not_imp_right.mpr fun h' ↦ ⟨hx,h'⟩

private theorem sequential [WeightAtMostContinuum X]
    (h : ¬HasNontrivialConvergentSequence X) : #X ≤ 2 ^ 𝔠 := by
  apply bound
  intro y
  apply Set.Finite.countable
  by_contra hi
  let F := q ⁻¹' ({y} : Set (SeparationQuotient X))
  have : Infinite F := Set.infinite_coe_iff.mpr hi
  let e := Infinite.natEmbedding F
  apply h
  refine ⟨fun n ↦ (e n).val,(e 0).val,Subtype.val_injective.comp e.injective,?_⟩
  intro U hU
  change ∀ᶠ n in atTop, (e n).val ∈ U
  apply Eventually.of_forall
  intro n
  have he : Inseparable (e n).val (e 0).val := SeparationQuotient.mk_eq_mk.mp
    ((show q (e n).val = y from (e n).property).trans
      (show q (e 0).val = y from (e 0).property).symm)
  exact mem_of_mem_nhds (he.specializes hU)

/-- TBE-OP-9712. A countable dispersion set bounds multiplicities of a countable base. -/
public theorem op9712 : ¬Curated100Frontier9712 := by
  rintro ⟨Y,t,hd,hb,hn⟩
  have := secondCountable_weightAtMostContinuum (X := Y)
  exact hn dispersion

/-- TBE-OP-10928. An anticompact space admits no injective convergent sequence. -/
public theorem op10928 : ¬Curated100Frontier10928 := by
  rintro ⟨Y,t,ha,hw,hn⟩
  apply hn
  apply sequential
  rintro ⟨f,x,hf,ht⟩
  exact (infinite_range_of_injective hf)
    ((ha.finite_of_isCompact _ ht.isCompact_insert_range).subset (subset_insert _ _))

/-- TBE-OP-11028. A countable dispersion set forces countable fibres. -/
public theorem op11028 : ¬Curated100Frontier11028 := by
  rintro ⟨Y,t,hd,hw,hn⟩
  exact hn dispersion

/-- TBE-OP-11030. An infinite fibre would supply an injective convergent sequence. -/
public theorem op11030 : ¬Curated100Frontier11030 := by
  rintro ⟨Y,t,hw,hn,hs⟩
  exact hn (sequential hs)

end TopologyByExample.OpenProblems.Solutions.WeightFibres

end _Consolidated_007
