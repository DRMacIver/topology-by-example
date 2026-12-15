/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Spaces.OmegaOnePlusOne
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.Order.SuccPred
import Mathlib.Order.Interval.Set.Infinite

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
