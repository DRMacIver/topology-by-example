/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DomainTheory.Bundle01
public import TopologyByExample.Spaces.General.Bundle22
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle05
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle18
import all TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle09
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.General.Bundle25`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.QuasicomponentPairs
section _Consolidated_001

/-!
# Local homogeneity and disconnected quasicomponents

A disconnected quasicomponent in a strongly locally homogeneous space would be
open as well as closed. In contrast an abelian group of finitely supported
vectors can be totally disconnected with disconnected quasicomponents.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-- Strong local homogeneity makes every quasicomponent connected. -/
theorem StronglyLocallyHomogeneousSpace.connectedQuasicomponents
    {X : Type*} [TopologicalSpace X] [StronglyLocallyHomogeneousSpace X] :
    ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  by_contra h
  let Q := ⋂ U : {U : Set X // IsClopen U ∧ x ∈ U}, U.val
  have hq : IsClosed Q := isClosed_iInter fun U ↦ U.property.1.1
  have hx : x ∈ Q := mem_iInter.mpr fun U ↦ U.property.2
  have hy' : y ∈ Q := mem_iInter.mpr fun U ↦
    by_contra fun h' ↦ h ⟨_, U.property.1, U.property.2, h'⟩
  have agree {a b : X} (ha : a ∈ Q) (hb : b ∈ Q) {V : Set X} (hv : IsClopen V)
      (ha' : a ∈ V) : b ∈ V := by
    have hx' : x ∈ V := by
      by_contra hn
      exact (mem_iInter.mp ha ⟨_, hv.compl, hn⟩) ha'
    exact mem_iInter.mp hb ⟨_, hv, hx'⟩
  have op : IsOpen Q := by
    refine isOpen_iff_forall_mem_open.mpr fun a ha ↦ ?_
    have : ∃ b ∈ Q, a ∉ connectedComponent b := by
      by_cases he : a ∈ connectedComponent x
      · refine ⟨y, hy', fun hn ↦ hy ?_⟩
        rw [connectedComponent_eq he, ← connectedComponent_eq hn]
        exact mem_connectedComponent
      exact ⟨x, hx, he⟩
    obtain ⟨b, hb, hne⟩ := this
    obtain ⟨U, hu, hax, hs, hm⟩ := StronglyLocallyHomogeneousSpace.out
      a _ isClosed_connectedComponent.isOpen_compl hne
    refine ⟨U, fun w hw ↦ ?_, hu, hax⟩
    obtain ⟨e, he, hf⟩ := hm a hax w hw
    have he' := hf b fun h ↦ hs h mem_connectedComponent
    refine mem_iInter.mpr fun V ↦ ?_
    have hv : b ∈ e ⁻¹' V.val := by
      rw [mem_preimage, he']
      exact mem_iInter.mp hb V
    simpa only [mem_preimage, he] using agree hb ha (V.property.1.preimage e.continuous) hv
  have hc : IsPreconnected Q := by
    rintro U V hu hv hcov ⟨a, ha, hU⟩ ⟨b, hb, hV⟩
    by_contra hn
    have hu' : IsClopen (Q ∩ U) := by
      have he : Q ∩ U = Q ∩ Vᶜ := by
        ext z
        exact ⟨fun hz ↦ ⟨hz.1, fun h' ↦ hn ⟨z, hz.1, hz.2, h'⟩⟩,
          fun hz ↦ ⟨hz.1, (hcov hz.1).resolve_right hz.2⟩⟩
      exact ⟨he.symm ▸ hq.inter hv.isClosed_compl, op.inter hu⟩
    exact hn ⟨b, hb, (agree ha hb hu' ⟨ha, hU⟩).2, hV⟩
  exact hy (hc.subset_connectedComponent hx hy')

namespace WeightedIntegerGroup

/-- Coordinate indices, with the first coordinate the weight. -/
abbrev Index := ℝ × ℝ

/-- An integer and a finitely supported family of integers. -/
def Space := ℤ × (Index →₀ ℤ)

noncomputable instance : AddCommGroup Space := inferInstanceAs (AddCommGroup (ℤ × (Index →₀ ℤ)))

/-- Read the data without the induced topology. -/
def read : Space ≃ ℤ × (Index →₀ ℤ) := Equiv.refl _

instance : Nontrivial Space := read.symm.injective.nontrivial

noncomputable section

/-- A real-valued homomorphism on the integer vectors. -/
def height (x : Space) : ℝ :=
  (read x).1 + (read x).2.sum fun a n ↦ a.1 * n

/-- The height together with all the discrete coefficients. -/
def display : Space →+ ℝ × (Index → ℤ) where
  toFun x := (height x, (read x).2)
  map_zero' := by
    change ((↑(0 : ℤ) : ℝ) + (0 : Index →₀ ℤ).sum _, ⇑(0 : Index →₀ ℤ)) = _
    simp
  map_add' x y := by
    refine Prod.ext ?_ rfl
    change (↑((read x).1 + (read y).1) : ℝ) +
      ((read x).2 + (read y).2).sum (fun a n ↦ a.1 * (n : ℝ)) = height x + height y
    rw [Finsupp.sum_add_index' (by simp) (by simp [mul_add]), Int.cast_add]
    unfold height
    abel

instance : TopologicalSpace Space := induced display inferInstance
instance : IsTopologicalAddGroup Space := isTopologicalAddGroup_induced display

/-- A compatible group structure is given by addition. -/
theorem group : AdmitsTopologicalGroupStructure Space :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

private theorem display_continuous : Continuous display := continuous_induced_dom

/-- The discrete coordinates are constant on connected sets and leave only
a translate of the integers as possible heights. -/
theorem disconnected : TotallyDisconnectedSpace Space := by
  refine ⟨fun S _ hs x hx y hy ↦ ?_⟩
  have hf (z) (hz : z ∈ S) : (read z).2 = (read x).2 :=
    Finsupp.ext fun i ↦ hs.constant ((continuous_apply i).comp
      display_continuous.snd).continuousOn hz hx
  have hc : Continuous (fun z ↦ height z - height x) :=
    display_continuous.fst.sub continuous_const
  have hm : MapsTo (fun z ↦ height z - height x) S (range ((↑) : ℤ → ℝ)) := by
    intro z hz
    refine ⟨(read z).1 - (read x).1, ?_⟩
    simp [height, hf z hz]
  have he := hs.constant_of_mapsTo Int.isClosedEmbedding_coe_real.isEmbedding.isDiscrete_range
    hc.continuousOn hm hy hx
  have hp := hf y hy
  apply read.injective
  refine Prod.ext ?_ hp.symm
  simp [height, hp, sub_eq_zero] at he
  exact he.symm

/-- A lift of a real number using one coordinate. -/
def lift (a i : ℝ) : Space := read.symm (0, Finsupp.single (a, i) 1)

private theorem lift_height (a i : ℝ) : height (lift a i) = a := by
  simp [height, lift, Finsupp.sum_single_index]

private theorem lift_zero {a i : ℝ} {p : Index} (h : p.2 ≠ i) :
    (display (lift a i)).2 p = 0 :=
  Finsupp.single_eq_of_ne fun e ↦ h (congrArg Prod.snd e)

private theorem basic {U : Set Space} (hu : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ n : ℕ, ∃ F : Set ℝ, F.Finite ∧ ∀ y : Space,
      height y ∈ Metric.ball (height x) (1 / (n + 1 : ℝ)) →
      (∀ p : Index, p.2 ∈ F → (display y).2 p = (display x).2 p) → y ∈ U := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp (hw.mem_nhds (x := display x) hx)
  obtain ⟨n, _, hn⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp ha
  rw [nhds_pi, Filter.mem_pi] at hb
  obtain ⟨J, hj, V, hv, hV⟩ := hb
  refine ⟨n, _, hj.image Prod.snd, fun y hy h ↦ hs ⟨hn hy, hV ?_⟩⟩
  intro p hp
  rw [h p (mem_image_of_mem _ hp)]
  exact mem_of_mem_nhds (hv p)

private theorem correction (a b i j k : ℝ) :
    height (lift b j + lift a i + lift (-a) k) = b := by
  change (display _).1 = _
  rw [map_add, map_add, Prod.fst_add, Prod.fst_add]
  change height (lift b j) + height (lift a i) + height (lift (-a) k) = _
  simp [lift_height]

/-- Heights with uncountably many one-coordinate lifts in a specified set. -/
def large (U : Set Space) : Set ℝ := {a | ¬{i | lift a i ∈ U}.Countable}

private theorem choose_outside {A B : Set ℝ} (ha : ¬A.Countable) (hb : B.Countable) :
    ∃ i ∈ A, i ∉ B := by
  by_contra! hn
  exact ha (hb.mono hn)

private theorem nearby {U : Set Space} (hu : IsClopen U) {a : ℝ} (ha : a ∈ large U) :
    (large Uᶜ)ᶜ ∈ 𝓝 a := by
  classical
  let L := {i | lift a i ∈ U}
  choose n F hf hF using fun i : L ↦ basic hu.2 i.property
  let J (m : ℕ) := {i | ∃ h : i ∈ L, n ⟨i, h⟩ = m}
  obtain ⟨m, hm⟩ : ∃ m, (J m).Infinite := by
    by_contra! hn
    have hj : (⋃ m, J m).Countable := countable_iUnion fun m ↦ (hn m).countable
    apply ha
    apply hj.mono
    exact fun i hi ↦ mem_iUnion.mpr ⟨n ⟨i, hi⟩, hi, rfl⟩
  let e := hm.natEmbedding (J m)
  let f (q : ℕ) := (e q).val
  have hL (q) : f q ∈ L := (e q).property.choose
  have hN (q) : n ⟨f q, hL q⟩ = m := (e q).property.choose_spec
  have hct : (⋃ q, F ⟨f q, hL q⟩).Countable :=
    countable_iUnion fun _ ↦ (hf _).countable
  refine mem_of_superset (Metric.ball_mem_nhds a (show 0 < 1 / (m + 1 : ℝ) by positivity)) ?_
  intro b hb hn
  obtain ⟨j, hj, hn'⟩ := choose_outside (show ¬{j | lift b j ∈ Uᶜ}.Countable from hn) hct
  obtain ⟨r, G, hg, hG⟩ := basic hu.1.isOpen_compl hj
  have hi : (range f).Infinite := infinite_range_of_injective
    (Subtype.val_injective.comp e.injective)
  obtain ⟨q, hq⟩ : ∃ q, f q ∉ G := by
    by_contra! hh
    exact hi (hg.subset (range_subset_iff.mpr hh))
  let I : L := ⟨f q, hL q⟩
  obtain ⟨k, _, hk⟩ := choose_outside not_countable_univ (hg.union (hf I)).countable
  let z := lift b j + lift a I + lift (-a) k
  have hz : height z = b := correction _ _ _ _ _
  have hout : z ∈ Uᶜ := by
    apply hG z
    · rw [hz, lift_height]
      exact Metric.mem_ball_self (by positivity)
    intro p hp
    have e₁ : p.2 ≠ I.val := fun e ↦ hq (show I.val ∈ G from e ▸ hp)
    have e₂ : p.2 ≠ k := fun e ↦ hk (.inl (e ▸ hp))
    simp only [z, map_add, Prod.snd_add, Pi.add_apply, lift_zero e₁, lift_zero e₂, add_zero]
  apply hout
  apply hF I z
  · rw [hz, lift_height, show n I = m from hN q]
    exact hb
  intro p hp
  have e₁ : p.2 ≠ j := fun e ↦ hn' (mem_iUnion.mpr ⟨q, e ▸ hp⟩)
  have e₂ : p.2 ≠ k := fun e ↦ hk (.inr (e ▸ hp))
  simp only [z, map_add, Prod.snd_add, Pi.add_apply, lift_zero e₁, lift_zero e₂, zero_add, add_zero]

private theorem either_large (U : Set Space) (a : ℝ) : a ∈ large U ∨ a ∈ large Uᶜ := by
  by_contra! h
  have h1 : {i | lift a i ∈ U}.Countable := by_contra h.1
  have h2 : {i | lift a i ∈ Uᶜ}.Countable := by_contra h.2
  exact not_countable_univ ((h1.union h2).mono fun i _ ↦ em (lift a i ∈ U))

/-- The choice of a clopen set gives a clopen set of heights. -/
theorem large_clopen {U : Set Space} (hu : IsClopen U) : IsClopen (large U) := by
  have he : large Uᶜ = (large U)ᶜ := by
    ext a
    exact ⟨fun h ha ↦ mem_of_mem_nhds (nearby hu ha) h,
      fun h ↦ (either_large _ _).resolve_left h⟩
  have ho : ∀ {S : Set Space}, IsClopen S → IsOpen (large S) := by
    intro S hs
    exact isOpen_iff_mem_nhds.mpr fun a ha ↦ mem_of_superset (nearby hs ha)
      fun b hb ↦ (either_large S b).resolve_right hb
  exact ⟨isOpen_compl_iff.mp (he ▸ ho hu.compl), ho hu⟩

/-- The distinguished integer subgroup with zero coefficient vector. -/
def integer (n : ℤ) : Space := read.symm (n, 0)

private theorem integer_large {U : Set Space} (hu : IsOpen U) {n : ℤ} (hn : integer n ∈ U) :
    (n : ℝ) ∈ large U := by
  intro hc
  obtain ⟨m, F, hf, h⟩ := basic hu hn
  obtain ⟨i, _, hi⟩ := choose_outside not_countable_univ (hf.countable.union hc)
  apply hi
  right
  apply h
  · rw [lift_height, show height (integer n) = (n : ℝ) by simp [height, integer]]
    exact Metric.mem_ball_self (by positivity)
  intro p hp
  exact lift_zero fun e ↦ hi (.inl (e ▸ hp))

/-- All points with zero coefficient vector lie in one quasicomponent. -/
theorem integer_agree {U : Set Space} (hu : IsClopen U) (n m : ℤ)
    (hn : integer n ∈ U) : integer m ∈ U := by
  have he := (large_clopen hu).eq_univ ⟨_, integer_large hu.2 hn⟩
  by_contra h
  have hm : (m : ℝ) ∈ large U := he.symm ▸ mem_univ _
  exact mem_of_mem_nhds (nearby hu hm) (integer_large hu.1.isOpen_compl h)

/-- Components are singletons, while the quasicomponent of zero contains all integers. -/
theorem not_connectedQuasicomponents : ¬ ConnectedQuasicomponents Space := by
  intro h
  have := disconnected
  have hn : integer 1 ∉ connectedComponent (integer 0) := by
    intro he
    have he' := isPreconnected_connectedComponent.subsingleton mem_connectedComponent he
    simp [integer] at he'
  obtain ⟨U, hu, h0, h1⟩ := ConnectedQuasicomponents.out hn
  exact h1 (integer_agree hu 0 1 h0)

end

end WeightedIntegerGroup

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.SelectorTopology
section _Consolidated_002

/-!
# A Noetherian space failing the fourth α-property

A maximal almost disjoint family of partial selectors obstructs convergence
of diagonals. Every block has the cofinite topology or a coarser topology.
The whole space outside any nonempty open set lies in finitely many blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SelectorTopology

/-- The rows of a countable array, with one distinguished point. -/
@[ext]
structure Point where
  /-- The row number. -/
  row : ℕ
  /-- The position in the row. -/
  slot : ℕ

instance : Countable Point := by
  apply Function.Injective.countable (f := fun p : Point ↦ (p.row, p.slot))
  rintro ⟨i, j⟩ ⟨k, l⟩
  simp

instance : Nontrivial Point := ⟨⟨0, 0⟩, ⟨0, 1⟩, by simp⟩

/-- The simultaneous limit of the positive rows. -/
def hub : Point := ⟨0, 0⟩

/-- Almost disjoint families of partial selectors avoiding the limit. -/
def Good (F : Set (Set Point)) : Prop :=
  (∀ A ∈ F, hub ∉ A ∧ A.InjOn Point.row) ∧ F.Pairwise (fun A B ↦ (A ∩ B).Finite)

/-- Existence of a maximal such family. -/
theorem maximal : ∃ F, Maximal Good F := by
  refine zorn_subset {F | Good F} ?_
  intro c hc hch
  refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
  · rintro A ⟨s, hs, ha⟩
    exact (hc hs).1 A ha
  · rintro A ⟨s, hs, ha⟩ B ⟨t, ht, hb⟩ hne
    rcases hch.total hs ht with h | h
    · exact (hc ht).2 (h ha) hb hne
    · exact (hc hs).2 ha (h hb) hne

/-- Fix a maximal family of partial selectors. -/
def blocks := maximal.choose

private theorem good : Good blocks := maximal.choose_spec.1

private theorem meets {A : Set Point} (ha : hub ∉ A) (hi : A.InjOn Point.row)
    (hin : A.Infinite) : ∃ B ∈ blocks, (A ∩ B).Infinite := by
  by_contra! h
  have hg : Good (insert A blocks) := by
    constructor
    · rintro B (rfl | hb)
      · exact ⟨ha, hi⟩
      exact good.1 B hb
    · rintro B (rfl | hb) C (rfl | hc) hne
      · exact (hne rfl).elim
      · exact h C hc
      · rw [inter_comm]; exact h B hb
      exact good.2 hb hc hne
  have hm : A ∈ blocks := maximal.choose_spec.2 hg (subset_insert _ _) (mem_insert _ _)
  exact hin (by simpa using h A hm)

/-- Nonempty opens have small complements and relatively cofinite traces where they meet a block. -/
def OpenPred (U : Set Point) : Prop :=
  (U.Nonempty → ∃ F ⊆ blocks, F.Finite ∧ Uᶜ ⊆ ⋃₀ F) ∧
    ∀ B ∈ blocks, (B ∩ U).Nonempty → (B \ U).Finite

instance : TopologicalSpace Point where
  IsOpen := OpenPred
  isOpen_univ := ⟨fun _ ↦ ⟨∅, empty_subset _, finite_empty, by simp⟩, by simp⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun ⟨x, hx, hy⟩ ↦ ?_, fun B hb ⟨x, hx, hy, hz⟩ ↦ ?_⟩
    · obtain ⟨F, hf, hf', hfU⟩ := hu.1 ⟨x, hx⟩
      obtain ⟨G, hg, hg', hgV⟩ := hv.1 ⟨x, hy⟩
      exact ⟨F ∪ G, union_subset hf hg, hf'.union hg', by
        rw [sUnion_union, compl_inter]; exact union_subset_union hfU hgV⟩
    rw [sdiff_inter]
    exact (hu.2 B hb ⟨x, hx, hy⟩).union (hv.2 B hb ⟨x, hx, hz⟩)
  isOpen_sUnion S h := by
    refine ⟨fun ⟨x, U, hu, hx⟩ ↦ ?_, fun B hb ⟨x, hx, U, hu, hU⟩ ↦ ?_⟩
    · obtain ⟨F, hf, hf', hU⟩ := (h U hu).1 ⟨x, hx⟩
      exact ⟨F, hf, hf', (compl_subset_compl.mpr (subset_sUnion_of_mem hu)).trans hU⟩
    exact ((h U hu).2 B hb ⟨x, hx, hU⟩).subset (sdiff_subset_sdiff_right
      (subset_sUnion_of_mem hu))

private theorem outside {B : Set Point} (hb : B ∈ blocks) : Bᶜ ∈ 𝓝 hub := by
  refine IsOpen.mem_nhds (s := Bᶜ) ?_ (good.1 B hb).1
  refine ⟨fun _ ↦ ⟨{B}, singleton_subset_iff.mpr hb, finite_singleton _, by simp⟩,
    fun A ha ⟨x, hx, hy⟩ ↦ ?_⟩
  rw [sdiff_compl]
  exact good.2 ha hb fun h ↦ hy (h ▸ hx)

private theorem compact_aux (s : Set Point)
    (h : ∀ U : Set Point, IsOpen U → (s ∩ U).Nonempty → IsCompact (s \ U)) :
    IsCompact s := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨J, hj⟩ := (h _ (ho i) ⟨x, hx, hi⟩).elim_finite_subcover U ho
    (sdiff_subset.trans hc)
  refine ⟨insert i J, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hU⟩ := mem_iUnion₂.mp (hj ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hU⟩

private theorem compact_in_block {B s : Set Point} (hb : B ∈ blocks) (hs : s ⊆ B) :
    IsCompact s := by
  refine compact_aux s fun U hu ⟨x, hx, hy⟩ ↦ ?_
  exact (((show OpenPred U from hu).2 B hb ⟨x, hs hx, hy⟩).subset
    (sdiff_subset_sdiff_left hs)).isCompact

/-- Every subset of the selector space is compact. -/
theorem noetherian : NoetherianSpace Point := by
  apply noetherianSpace_iff_isCompact.mpr
  intro s
  refine compact_aux s fun U hu ⟨x, _, hx⟩ ↦ ?_
  obtain ⟨F, hf, hfin, hsub⟩ := (show OpenPred U from hu).1 ⟨x, hx⟩
  have he : s \ U = ⋃ B ∈ F, (s \ U) ∩ B := by
    rw [← inter_iUnion₂, ← sUnion_eq_biUnion, inter_eq_self_of_subset_left]
    exact fun _ hy ↦ hsub hy.2
  rw [he]
  exact hfin.isCompact_biUnion fun B hb ↦ compact_in_block (hf hb) inter_subset_right

private def line (n : ℕ) : Set Point := {p | p.row = n + 1}

private theorem line_limit (n : ℕ) : Alpha.Converges hub (line n) := by
  intro U hu
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hf, hfin, hsub⟩ := (show OpenPred V from ho).1 ⟨_, hm⟩
  have h (B : Set Point) (hb : B ∈ F) : (line n ∩ B).Finite := by
    apply Set.Subsingleton.finite
    intro p hp q hq
    exact (good.1 B (hf hb)).2 hp.2 hq.2
      ((show p.row = n + 1 from hp.1).trans (show q.row = n + 1 from hq.1).symm)
  apply (hfin.biUnion h).subset
  intro p hp
  obtain ⟨B, hb, hm⟩ := hsub (show p ∈ Vᶜ from fun h ↦ hp.2 (hv h))
  exact mem_iUnion₂.mpr ⟨B, hb, hp.1, hm⟩

/-- No converging set can meet infinitely many of the rows. -/
theorem not_four : ¬Alpha.Space .four Point := by
  intro h
  have hi (n : ℕ) : (line n).Infinite := by
    let f (m : ℕ) : Point := ⟨n + 1, m⟩
    exact (infinite_range_of_injective (f := f) (by intro x y h; exact congrArg Point.slot h)).mono
      (range_subset_iff.mpr fun _ ↦ rfl)
  obtain ⟨A, _, _, _, ha, hc⟩ := h.out hub line
    (fun n ↦ ⟨to_countable _, hi n, line_limit n⟩) (by simp)
  let I := {n | (line n ∩ A).Nonempty}
  have hI : I.Infinite := hc
  choose f hf using fun n : I ↦ n.property
  have hr (n : I) : (f n).row = n.val + 1 := (hf n).1
  have hinj {i j : I} (he : (f i).row = (f j).row) : i = j :=
    Subtype.ext (Nat.succ.inj ((hr i).symm.trans (he.trans (hr j))))
  have h0 : hub ∉ range f := by
    rintro ⟨n, hn⟩
    have := hr n
    rw [hn] at this
    exact Nat.succ_ne_zero _ this.symm
  have h1 : (range f).InjOn Point.row := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact congrArg f (hinj he)
  let : Infinite I := hI.to_subtype
  obtain ⟨B, hb, hB⟩ := meets h0 h1
    (infinite_range_of_injective (fun _ _ h ↦ hinj (congrArg Point.row h)))
  have hfin := ha _ (outside hb)
  rw [sdiff_compl] at hfin
  exact hB (hfin.subset (inter_subset_inter_left _ (range_subset_iff.mpr fun i ↦ (hf i).2)))

end TopologyByExample.SelectorTopology

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SingularToronto
section _Consolidated_003

/-!
# The topology of complements of small sets at a singular cardinal

A countable cover by closed discrete sets, together with closedness
of countable subsets, prevents transfinite sequences from converging
outside their ranges. On the aleph-omega example this prevents
pseudoradiality even though every full-sized subspace is homeomorphic
to the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample

/-- In a countable union of closed discrete sets where countable sets are
closed, every subset is radially closed. -/
theorem chainClosed_of_countable_closed_cover {X : Type*} [TopologicalSpace X]
    [CountableSetsClosed X] (D : ℕ → Set X) (hd : ∀ n, ∀ S ⊆ D n, IsClosed S)
    (hc : ⋃ n, D n = univ) (A : Set X) : RadialMore.ChainClosed A := by
  intro S _ _ _ hs x h
  by_contra hx
  have avoid (n : ℕ) : ∃ b : S, ∀ i ≥ b, (i : X) ∉ A ∩ D n :=
    eventually_atTop.1 (h ((hd n _ inter_subset_right).isOpen_compl.mem_nhds
      (fun he ↦ hx he.1)))
  choose b hb using avoid
  let F : Set X := range (fun n ↦ (b n : X))
  have hF : IsClosed F := CountableSetsClosed.out _ (countable_range _)
  have hn : x ∉ F := by
    rintro ⟨n, rfl⟩
    exact hx (hs (b n).property)
  obtain ⟨i, hi⟩ := eventually_atTop.1 (h (hF.isOpen_compl.mem_nhds hn))
  obtain ⟨n, hn'⟩ := mem_iUnion.mp (show (i : X) ∈ ⋃ n, D n from hc.symm ▸ mem_univ _)
  rcases le_total (b n) i with he | he
  · exact hb n i he ⟨hs i.property, hn'⟩
  exact hi (b n) he (mem_range_self n)

namespace SingularToronto

/-- The first limit cardinal after aleph zero. -/
abbrev κ := aleph.{0} Ordinal.omega0

/-- The nth layer has the nth infinite cardinality. -/
abbrev Layer (n : ℕ) := (aleph.{0} n).ord.ToType

/-- Underlying set, partitioned into successively larger layers. -/
def Space := Σ n, Layer n

/-- Include one layer. -/
def inc (n : ℕ) : Layer n → Space := Sigma.mk n

private theorem large : ℵ₀ < κ := aleph0_lt_aleph.mpr Ordinal.omega0_pos

private theorem layer_lt (n : ℕ) : #(Layer n) < κ := by
  rw [Layer, mk_ord_toType]
  exact aleph.strictMono (Ordinal.lt_omega0.mpr ⟨n, rfl⟩)

private theorem cover : ⋃ n, range (inc n) = univ := by
  apply eq_univ_of_forall
  rintro ⟨n, x⟩
  exact mem_iUnion.mpr ⟨n, x, rfl⟩

/-- The union of the layers has cardinality aleph omega. -/
theorem size : #Space = κ := by
  apply le_antisymm
  · have he : #(⋃ n, range (inc n)) ≤ κ := by
      refine (mk_iUnion_le _).trans ?_
      rw [mk_nat]
      exact (mul_le_mul' large.le (ciSup_le' fun n ↦
        (mk_range_le.trans_lt (layer_lt n)).le)).trans_eq (mul_eq_self large.le)
    rwa [cover, mk_univ] at he
  rw [κ, aleph_limit Ordinal.isSuccLimit_omega0]
  apply ciSup_le'
  intro a
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 a.property
  have hi : Function.Injective (inc n) := sigma_mk_injective
  simpa only [Layer, mk_ord_toType, hn] using mk_le_of_injective hi

instance : Uncountable Space := by
  rw [← aleph0_lt_mk_iff, size]
  exact large

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → #(Uᶜ : Set Space) < κ
  isOpen_univ := fun _ ↦ by rw [compl_univ]; exact finite_empty.lt_aleph0.trans large
  isOpen_inter U V hu hv h := by
    rw [compl_inter]
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt large.le
      (hu (h.mono inter_subset_left)) (hv (h.mono inter_subset_right)))
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩
    exact (mk_le_mk_of_subset (compl_subset_compl.mpr
      (subset_sUnion_of_mem hu))).trans_lt (hs U hu ⟨x, hx⟩)

private theorem closed {S : Set Space} (h : #S < κ) : IsClosed S := by
  apply isOpen_compl_iff.mp
  intro _
  rwa [compl_compl]

private theorem small {S : Set Space} (h : IsClosed S) (hne : S ≠ univ) : #S < κ := by
  have ht : #(Sᶜᶜ : Set Space) < κ := h.isOpen_compl (by
    by_contra h'
    exact hne (eq_univ_of_forall fun z ↦ by_contra fun hz ↦ h' ⟨z, hz⟩))
  rwa [compl_compl] at ht

/-- The closed-set criterion passes through any bijection onto a subspace. -/
theorem toronto : TorontoSpace Space := by
  constructor
  rintro s ⟨e⟩
  refine ⟨⟨e, continuous_iff_isClosed.mpr ?_, continuous_iff_isClosed.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isClosed_induced_iff.mp hv
    by_cases he : U = univ
    · simp [he]
    exact closed ((mk_preimage_of_injective _ _ e.injective).trans_lt
      ((mk_preimage_of_injective _ _ Subtype.val_injective).trans_lt (small hu he)))
  intro U hu
  by_cases he : U = univ
  · simp [he]
  have hv : #(e.symm ⁻¹' U) < κ :=
    (mk_preimage_of_injective _ _ e.symm.injective).trans_lt (small hu he)
  exact isClosed_induced_iff.mpr ⟨_, closed (mk_image_le.trans_lt hv),
    preimage_image_eq _ Subtype.val_injective⟩

/-- All countable sets are smaller than the whole space. -/
theorem countable_closed : CountableSetsClosed Space :=
  ⟨fun _ h ↦ closed ((le_aleph0_iff_set_countable.mpr h).trans_lt large)⟩

/-- A singleton complement is radially closed but has full cardinality. -/
theorem not_pseudo : ¬ RadialMore.Pseudo Space := by
  intro h
  have := countable_closed
  let x := Classical.arbitrary Space
  have hs : ∀ n, ∀ S ⊆ range (inc n), IsClosed S := fun n _ h' ↦
    closed ((mk_le_mk_of_subset h').trans_lt (mk_range_le.trans_lt (layer_lt n)))
  have hc := h.out {x}ᶜ (chainClosed_of_countable_closed_cover _ hs cover _)
  have ht := small hc (by
    intro he
    have hn : x ∈ ({x}ᶜ : Set Space) := he.symm ▸ mem_univ x
    exact hn rfl)
  have hf : #↥(({x}ᶜ : Set Space) ∪ {x}) < κ :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt large.le ht
      ((finite_singleton x).lt_aleph0.trans large))
  rw [compl_union_self, mk_univ, size] at hf
  exact lt_irrefl _ hf

end SingularToronto

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.SwingleProfiles
section _Consolidated_004

/-!
# Biconnected expansions of the Swingle space

Replace one point of the widely connected metric space by a totally disconnected
fibre, then refine the open graph by a maximal filter of dense sets. Refining
the whole graph and fibre together gives countable metacompactness. Restricting
the refinement to the graph preserves the closed fibre, which contains a closed
copy of the continuum power of the discrete naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace Swingle

/-- A point to replace by the closed fibre. -/
def basePoint : Space := Classical.arbitrary Space

variable (D : Type) [TopologicalSpace D] [Nonempty D] [SeparableSpace D]

/-- The open graph in the radial replacement of a point. -/
abbrev graphCore : Set (RadialGraph basePoint D) := range (RadialGraph.graph (p := basePoint))

local instance : SecondCountableTopology (graphCore D) :=
  RadialGraph.isOpenEmbedding_graph.isEmbedding.toHomeomorph.symm.isEmbedding
    |>.secondCountableTopology

/-- Filter data based on the second countable graph. -/
def graphData [T2Space D] [TotallyDisconnectedSpace D] :
    DenseFilterExpansion.Data (RadialGraph basePoint D) :=
  DenseFilterExpansion.ofCore (graphCore D) RadialGraph.isOpenEmbedding_graph.isOpen_range
    RadialGraph.denseRange_graph

@[simp] theorem graphData_core [T2Space D] [TotallyDisconnectedSpace D] :
    (graphData D).core = graphCore D := DenseFilterExpansion.ofCore_core ..

private theorem not_strong_graph : ¬StronglyConnectedSpace (RadialGraph basePoint D) := by
  intro hs
  obtain ⟨x, hx⟩ := exists_ne basePoint
  let f : C(RadialGraph basePoint D, ℝ) :=
    ⟨fun z ↦ dist (RadialGraph.proj z) basePoint, RadialGraph.continuous_proj.dist continuous_const⟩
  have he := hs.apply_eq_apply f (RadialGraph.fibre (Classical.arbitrary D))
    (RadialGraph.graph ⟨x, hx⟩)
  change dist basePoint basePoint = dist x basePoint at he
  rw [dist_self] at he
  exact (dist_pos.mpr hx).ne he

private theorem not_t25_graph (h : ¬T25Space D) : ¬T25Space (RadialGraph basePoint D) :=
  fun _ ↦ h (RadialGraph.isClosedEmbedding_fibre (p := basePoint) (D := D)).isEmbedding.t25Space

private theorem not_fh_graph (h : ¬FunctionallyHausdorffSpace D) :
    ¬FunctionallyHausdorffSpace (RadialGraph basePoint D) :=
  fun _ ↦ h (FunctionallyHausdorffSpace.of_injective_continuous
    (RadialGraph.fibre_injective (p := basePoint)) RadialGraph.isClosedEmbedding_fibre.continuous)

private theorem t25_graph [T25Space D] : T25Space (RadialGraph basePoint D) := by
  let : T25Space (UniformCone D) := UniformCone.t25Space
  exact IsEmbedding.subtypeVal.t25Space

private theorem fh_graph [FunctionallyHausdorffSpace D] :
    FunctionallyHausdorffSpace (RadialGraph basePoint D) := by
  let : FunctionallyHausdorffSpace (UniformCone D) := UniformCone.functionallyHausdorffSpace
  exact FunctionallyHausdorffSpace.of_injective_continuous Subtype.val_injective
    continuous_subtypeVal

variable [T2Space D] [TotallyDisconnectedSpace D]

/-- Refine only the graph, preserving the closed fibre. -/
abbrev Local := (graphData D).Space (graphData D).core

/-- Refine the graph and its closed fibre together. -/
abbrev Global := (graphData D).Space univ

private theorem not_cm_local (h : ¬CountablyMetacompactSpace D) :
    ¬CountablyMetacompactSpace (Local D) := by
  intro hs
  apply h
  apply ((graphData D).isClosedEmbedding_lift (graphData D).core
    (RadialGraph.isClosedEmbedding_fibre (p := basePoint) (D := D)) ?_).countablyMetacompactSpace
  intro y
  rw [graphData_core]
  exact fun he ↦ (RadialGraph.mem_range_graph_iff _).mp he rfl

private theorem not_cm_sum {Y : Type} [TopologicalSpace Y] :
    ¬CountablyMetacompactSpace (NaturalsContinuumPower ⊕ Y) := fun _ ↦
  NaturalsPowerMetacompact.not_countablyMetacompactContinuum
    (IsClosedEmbedding.inl (X := NaturalsContinuumPower) (Y := Y)).countablyMetacompactSpace

end Swingle

open Swingle

local instance : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace

/-- The local dense-filter expansion with fibre the Arens square and the power of the naturals. -/
abbrev SwingleArensLocal := Swingle.Local (NaturalsContinuumPower ⊕ ArensSquare)

namespace SwingleArensLocal

theorem nonempty : Nonempty SwingleArensLocal :=
  inferInstance

theorem nontrivial : Nontrivial SwingleArensLocal :=
  inferInstance

theorem t2Space : T2Space SwingleArensLocal :=
  inferInstance

theorem not_regularSpace : ¬RegularSpace SwingleArensLocal :=
  (graphData _).not_regular _ Subset.rfl (graphData _).isOpen_core

theorem biconnectedSpace : BiconnectedSpace SwingleArensLocal :=
  (graphData _).biconnectedSpace _ Subset.rfl

theorem not_hasDispersionPoint : ¬HasDispersionPoint SwingleArensLocal :=
  (graphData _).not_hasDispersionPoint _ Subset.rfl

theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace SwingleArensLocal :=
  (graphData _).not_stronglyConnected _ (not_strong_graph _)

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace SwingleArensLocal :=
  not_cm_local _ not_cm_sum

theorem not_t25Space : ¬T25Space SwingleArensLocal :=
  fun _ ↦ not_t25_graph (NaturalsContinuumPower ⊕ ArensSquare)
    (fun h ↦ ArensSquare.not_t25Space (t25Space_sum_iff.mp h).2)
    ((graphData _).t25Space_of_expansion (graphData _).core)

end SwingleArensLocal

/-- The global dense-filter expansion with fibre the Arens square and the power of the naturals. -/
abbrev SwingleArensGlobal := Swingle.Global (NaturalsContinuumPower ⊕ ArensSquare)

namespace SwingleArensGlobal

theorem nonempty : Nonempty SwingleArensGlobal :=
  inferInstance

theorem nontrivial : Nontrivial SwingleArensGlobal :=
  inferInstance

theorem t2Space : T2Space SwingleArensGlobal :=
  inferInstance

theorem not_regularSpace : ¬RegularSpace SwingleArensGlobal :=
  (graphData _).not_regular univ (subset_univ _) isOpen_univ

theorem biconnectedSpace : BiconnectedSpace SwingleArensGlobal :=
  (graphData _).biconnectedSpace univ (subset_univ _)

theorem not_hasDispersionPoint : ¬HasDispersionPoint SwingleArensGlobal :=
  (graphData _).not_hasDispersionPoint univ (subset_univ _)

theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace SwingleArensGlobal :=
  (graphData _).not_stronglyConnected univ (not_strong_graph _)

theorem countablyMetacompactSpace : CountablyMetacompactSpace SwingleArensGlobal :=
  (graphData _).countablyMetacompactSpace

theorem not_t25Space : ¬T25Space SwingleArensGlobal :=
  fun _ ↦ not_t25_graph (NaturalsContinuumPower ⊕ ArensSquare)
    (fun h ↦ ArensSquare.not_t25Space (t25Space_sum_iff.mp h).2)
    ((graphData _).t25Space_of_expansion univ)

end SwingleArensGlobal

/-- The local dense-filter expansion with fibre Scott's square and the power of the naturals. -/
abbrev SwingleScottLocal := Swingle.Local (NaturalsContinuumPower ⊕ ScottArensSquare)

namespace SwingleScottLocal

theorem nonempty : Nonempty SwingleScottLocal :=
  inferInstance

theorem nontrivial : Nontrivial SwingleScottLocal :=
  inferInstance

theorem t2Space : T2Space SwingleScottLocal :=
  inferInstance

theorem not_regularSpace : ¬RegularSpace SwingleScottLocal :=
  (graphData _).not_regular _ Subset.rfl (graphData _).isOpen_core

theorem biconnectedSpace : BiconnectedSpace SwingleScottLocal :=
  (graphData _).biconnectedSpace _ Subset.rfl

theorem not_hasDispersionPoint : ¬HasDispersionPoint SwingleScottLocal :=
  (graphData _).not_hasDispersionPoint _ Subset.rfl

theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace SwingleScottLocal :=
  (graphData _).not_stronglyConnected _ (not_strong_graph _)

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace SwingleScottLocal :=
  not_cm_local _ not_cm_sum

theorem t25Space : T25Space SwingleScottLocal := by
  let : T25Space (NaturalsContinuumPower ⊕ ScottArensSquare) :=
    t25Space_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  let := t25_graph (NaturalsContinuumPower ⊕ ScottArensSquare)
  infer_instance

theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace SwingleScottLocal :=
  fun h ↦ not_fh_graph _ (fun h' ↦ ScottArensSquare.not_functionallyHausdorffSpace
    (functionallyHausdorffSpace_sum_iff.mp h').2)
    (((graphData _).functionallyHausdorff_iff _).mp h)

end SwingleScottLocal

/-- The global dense-filter expansion with fibre Scott's square and the power of the naturals. -/
abbrev SwingleScottGlobal := Swingle.Global (NaturalsContinuumPower ⊕ ScottArensSquare)

namespace SwingleScottGlobal

theorem nonempty : Nonempty SwingleScottGlobal :=
  inferInstance

theorem nontrivial : Nontrivial SwingleScottGlobal :=
  inferInstance

theorem t2Space : T2Space SwingleScottGlobal :=
  inferInstance

theorem not_regularSpace : ¬RegularSpace SwingleScottGlobal :=
  (graphData _).not_regular univ (subset_univ _) isOpen_univ

theorem biconnectedSpace : BiconnectedSpace SwingleScottGlobal :=
  (graphData _).biconnectedSpace univ (subset_univ _)

theorem not_hasDispersionPoint : ¬HasDispersionPoint SwingleScottGlobal :=
  (graphData _).not_hasDispersionPoint univ (subset_univ _)

theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace SwingleScottGlobal :=
  (graphData _).not_stronglyConnected univ (not_strong_graph _)

theorem countablyMetacompactSpace : CountablyMetacompactSpace SwingleScottGlobal :=
  (graphData _).countablyMetacompactSpace

theorem t25Space : T25Space SwingleScottGlobal := by
  let : T25Space (NaturalsContinuumPower ⊕ ScottArensSquare) :=
    t25Space_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  let := t25_graph (NaturalsContinuumPower ⊕ ScottArensSquare)
  infer_instance

theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace SwingleScottGlobal :=
  fun h ↦ not_fh_graph _ (fun h' ↦ ScottArensSquare.not_functionallyHausdorffSpace
    (functionallyHausdorffSpace_sum_iff.mp h').2)
    (((graphData _).functionallyHausdorff_iff univ).mp h)

end SwingleScottGlobal

/-- The local dense-filter expansion with fibre the continuum power of the naturals. -/
abbrev SwinglePowerLocal := Swingle.Local NaturalsContinuumPower

namespace SwinglePowerLocal

theorem nonempty : Nonempty SwinglePowerLocal :=
  inferInstance

theorem nontrivial : Nontrivial SwinglePowerLocal :=
  inferInstance

theorem t2Space : T2Space SwinglePowerLocal :=
  inferInstance

theorem not_regularSpace : ¬RegularSpace SwinglePowerLocal :=
  (graphData _).not_regular _ Subset.rfl (graphData _).isOpen_core

theorem biconnectedSpace : BiconnectedSpace SwinglePowerLocal :=
  (graphData _).biconnectedSpace _ Subset.rfl

theorem not_hasDispersionPoint : ¬HasDispersionPoint SwinglePowerLocal :=
  (graphData _).not_hasDispersionPoint _ Subset.rfl

theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace SwinglePowerLocal :=
  (graphData _).not_stronglyConnected _ (not_strong_graph _)

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace SwinglePowerLocal :=
  not_cm_local _ NaturalsPowerMetacompact.not_countablyMetacompactContinuum

theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace SwinglePowerLocal :=
  ((graphData _).functionallyHausdorff_iff _).mpr (fh_graph _)

end SwinglePowerLocal

/-- The global dense-filter expansion with fibre the continuum power of the naturals. -/
abbrev SwinglePowerGlobal := Swingle.Global NaturalsContinuumPower

namespace SwinglePowerGlobal

theorem nonempty : Nonempty SwinglePowerGlobal :=
  inferInstance

theorem nontrivial : Nontrivial SwinglePowerGlobal :=
  inferInstance

theorem t2Space : T2Space SwinglePowerGlobal :=
  inferInstance

theorem not_regularSpace : ¬RegularSpace SwinglePowerGlobal :=
  (graphData _).not_regular univ (subset_univ _) isOpen_univ

theorem biconnectedSpace : BiconnectedSpace SwinglePowerGlobal :=
  (graphData _).biconnectedSpace univ (subset_univ _)

theorem not_hasDispersionPoint : ¬HasDispersionPoint SwinglePowerGlobal :=
  (graphData _).not_hasDispersionPoint univ (subset_univ _)

theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace SwinglePowerGlobal :=
  (graphData _).not_stronglyConnected univ (not_strong_graph _)

theorem countablyMetacompactSpace : CountablyMetacompactSpace SwinglePowerGlobal :=
  (graphData _).countablyMetacompactSpace

theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace SwinglePowerGlobal :=
  ((graphData _).functionallyHausdorff_iff univ).mpr (fh_graph _)

end SwinglePowerGlobal

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.TorontoRows
section _Consolidated_005

/-!
# A Toronto space without the fourth α-property

Proper closed sets meet each row in a finite set. Schröder–Bernstein
gives a bijection onto each full-sized subspace such that each row
maps into at most two rows, in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.TorontoRows

/-- Countably many rows with increasing infinite cardinalities. -/
def Space := Σ n, SingularToronto.Layer n

/-- Index of a point's row. -/
def row : Space → ℕ := Sigma.fst

/-- The rows together have cardinality aleph omega. -/
theorem size : #Space = SingularToronto.κ := SingularToronto.size

instance : Uncountable Space := by
  rw [← aleph0_lt_mk_iff, size]
  exact aleph0_lt_aleph.mpr Ordinal.omega0_pos

/-- A small set meets every row in a finite set. -/
def Small (S : Set Space) := ∀ n, (S ∩ {x | row x = n}).Finite

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → Small Uᶜ
  isOpen_univ := fun _ n ↦ by simp
  isOpen_inter U V hu hv h n := by
    rw [compl_inter, union_inter_distrib_right]
    exact (hu (h.mono inter_subset_left) _).union (hv (h.mono inter_subset_right) _)
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩ n
    exact (hs U hu ⟨x, hx⟩ n).subset (inter_subset_inter_left _
      (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))

private theorem closed {S : Set Space} (h : Small S) : IsClosed S := by
  apply isOpen_compl_iff.mp
  intro _
  rwa [compl_compl]

private theorem small {S : Set Space} (h : IsClosed S) (hne : S ≠ univ) : Small S := by
  have ht : Small Sᶜᶜ := h.isOpen_compl (by
    by_contra h'
    exact hne (eq_univ_of_forall fun z ↦ by_contra fun hz ↦ h' ⟨z, hz⟩))
  rwa [compl_compl] at ht

instance : T1Space Space :=
  ⟨fun x ↦ closed fun _ ↦ (finite_singleton x).subset inter_subset_left⟩

private theorem row_size (n : ℕ) : #{x | row x = n} = aleph n := by
  let inc : SingularToronto.Layer n → Space := Sigma.mk n
  have he : {x | row x = n} = range (inc) := by
    ext ⟨i, x⟩
    change i = n ↔ _
    constructor
    · rintro rfl
      exact ⟨x, rfl⟩
    rintro ⟨y, he⟩
    exact (congrArg row he).symm
  rw [he, mk_range_eq inc (show Function.Injective (inc)
    from sigma_mk_injective), SingularToronto.Layer, mk_ord_toType]

private theorem target {Y : Set Space} (e : Space ≃ Y) (k : ℕ) :
    ∃ j : ℕ, k < j ∧ aleph k < #{y : Y | row y.val = j} := by
  have he : ∃ j : ℕ, aleph k < #{y : Y | row y.val = j} := by
    by_contra! h
    have hu : ⋃ j, {y : Y | row y.val = j} = univ :=
      eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨row y.val, rfl⟩
    have hl := aleph0_le_aleph (k : Ordinal)
    have hle : #(⋃ j, {y : Y | row y.val = j}) ≤ aleph k := by
      refine (mk_iUnion_le _).trans ?_
      rw [mk_nat]
      exact (mul_le_mul' hl (ciSup_le' h)).trans_eq (mul_eq_self hl)
    rw [hu, mk_univ, ← mk_congr e, size] at hle
    exact (aleph.strictMono (Ordinal.lt_omega0.mpr ⟨k, rfl⟩)).not_ge hle
  obtain ⟨j, hj⟩ := he
  refine ⟨j, ?_, hj⟩
  have hlt : aleph.{0} k < aleph j := by
    rw [← row_size j]
    exact hj.trans_le (mk_preimage_of_injective _ _ Subtype.val_injective)
  simpa using aleph.strictMono.lt_iff_lt.mp hlt

private theorem matching {Y : Set Space} (e : Space ≃ Y) :
    ∃ (j : ℕ → ℕ) (b : Space ≃ Y), Function.Injective j ∧
      ∀ x, row (b x).val = row x ∨ row (b x).val = j (row x) := by
  choose J hJ using target e
  let a : ℕ → ℕ := fun n ↦ J^[n] 0
  have ha : StrictMono a := by
    refine strictMono_nat_of_lt_succ fun n ↦ ?_
    change a n < J^[n.succ] 0
    rw [Function.iterate_succ_apply']
    exact (hJ (a n)).1
  let j := J ∘ a
  have hij : Function.Injective j := by
    have heq : j = fun n ↦ a n.succ := funext fun n ↦
      (Function.iterate_succ_apply' J n 0).symm
    rw [heq]
    exact fun _ _ he ↦ Nat.succ.inj (ha.injective he)
  have hle (n : ℕ) : #{x | row x = n} ≤ #{y : Y | row y.val = j n} := by
    rw [row_size]
    exact (aleph.monotone (Nat.cast_le.mpr (ha.id_le n))).trans (hJ (a n)).2.le
  let F := fun n ↦ Classical.choice ((Cardinal.le_def _ _).mp (hle n))
  let f : Space → Y := fun x ↦ (F (row x) ⟨x, rfl⟩).val
  have hf (x : Space) : row (f x).val = j (row x) := (F (row x) ⟨x, rfl⟩).property
  have hi : Function.Injective f := by
    rintro ⟨k, x⟩ ⟨l, y⟩ h
    have he : k = l := hij ((hf _).symm.trans
      ((congrArg (fun y : Y ↦ row y.val) h).trans (hf _)))
    subst l
    exact congrArg Subtype.val ((F k).injective (Subtype.ext h))
  obtain ⟨b, hb, hr⟩ := Function.Embedding.schroeder_bernstein_of_rel hi
    (Subtype.val_injective (p := fun y ↦ y ∈ Y))
    (fun x y ↦ row y.val = row x ∨ row y.val = j (row x))
    (fun x ↦ Or.inr (hf x)) (fun _ ↦ Or.inl rfl)
  exact ⟨j, Equiv.ofBijective b hb, hij, hr⟩

/-- Each full-sized subset is a homeomorphic copy of the whole space. -/
theorem toronto : TorontoSpace Space := by
  constructor
  rintro Y ⟨b⟩
  obtain ⟨j, e, hj, he⟩ := matching b
  let g : Space → Space := Subtype.val ∘ e
  have hg : Function.Injective g := Subtype.val_injective.comp e.injective
  refine ⟨⟨e, continuous_iff_isClosed.mpr ?_, continuous_iff_isClosed.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isClosed_induced_iff.mp hv
    by_cases hu' : U = univ
    · simp [hu']
    have h := small hu hu'
    apply closed
    intro n
    refine ((h n).union (h (j n)) |>.preimage hg.injOn).subset ?_
    rintro x ⟨hx, rfl⟩
    exact (he x).elim (fun h ↦ Or.inl ⟨hx, h⟩) (fun h ↦ Or.inr ⟨hx, h⟩)
  intro U hu
  by_cases hu' : U = univ
  · simp [hu']
  have h := small hu hu'
  refine isClosed_induced_iff.mpr ⟨Subtype.val '' (e.symm ⁻¹' U), closed ?_,
    preimage_image_eq _ Subtype.val_injective⟩
  intro n
  let m := Function.invFun j n
  refine (((h n).union (h m)).image g).subset ?_
  rintro _ ⟨⟨y, hy, rfl⟩, hn⟩
  obtain ⟨x, rfl⟩ := e.surjective y
  have hx : x ∈ U := by simpa using hy
  refine ⟨x, ?_, rfl⟩
  rcases he x with heq | heq
  · exact Or.inl ⟨hx, heq.symm.trans hn⟩
  have hn' := heq.symm.trans (show row (e x).val = n from hn)
  refine Or.inr ⟨hx, ?_⟩
  change row x = Function.invFun j n
  rw [← hn', Function.leftInverse_invFun hj _]

/-- A set converges to a point exactly when it meets only finitely many rows. -/
theorem converges_iff (x : Space) (A : Set Space) :
    Alpha.Converges x A ↔ (row '' A).Finite := by
  constructor
  · intro h
    have hh (i : row '' A) : ∃ y ∈ A, row y = i.val := i.property
    choose f hf hr using hh
    have hi : Function.Injective f := fun i j he ↦ Subtype.ext
      ((hr i).symm.trans ((congrArg row he).trans (hr j)))
    have hs : Small (range f) := by
      intro n
      apply Set.Subsingleton.finite
      rintro _ ⟨⟨i, rfl⟩, hi⟩ _ ⟨⟨j, rfl⟩, hj⟩
      exact congrArg f (Subtype.ext ((hr i).symm.trans
        ((show row (f i) = n from hi).trans ((show row (f j) = n from hj).symm.trans (hr j)))))
    have hc : IsClosed (range f \ {x}) :=
      closed fun n ↦ (hs n).subset (inter_subset_inter_left _ sdiff_subset)
    have ht := h _ (hc.isOpen_compl.mem_nhds (by simp))
    refine finite_coe_iff.mp ((finite_range_iff hi).mp (.of_sdiff ?_ (finite_singleton x)))
    exact ht.subset fun y hy ↦ ⟨range_subset_iff.mpr hf hy.1, not_not.mpr hy⟩
  intro h U hu
  obtain ⟨V, hvu, ho, hx⟩ := mem_nhds_iff.mp hu
  have hs : Small Vᶜ := ho ⟨x, hx⟩
  refine (h.biUnion (fun i _ ↦ hs i)).subset ?_
  rintro y ⟨hy, hn⟩
  exact mem_iUnion₂.mpr ⟨row y, ⟨y, hy, rfl⟩, fun h ↦ hn (hvu h), rfl⟩

/-- Take one countably infinite set in each row. -/
theorem not_alpha_four : ¬Alpha.Space .four Space := by
  intro h
  let x : Space := Classical.arbitrary _
  have hinf (n : ℕ) : {y | row y = n}.Infinite := by
    rw [← infinite_coe_iff, ← aleph0_le_mk_iff, row_size]
    exact aleph0_le_aleph _
  choose s hs hc hi using fun n ↦ (hinf n).exists_subset_countable_infinite
  have ht (n : ℕ) : Alpha.Converges x (s n) := by
    rw [converges_iff]
    apply (finite_singleton n).subset
    rintro _ ⟨y, hy, rfl⟩
    exact hs n hy
  obtain ⟨A, _, _, _, hA, hh⟩ := h.out x s (fun n ↦ ⟨hc n, hi n, ht n⟩) (by simp)
  apply hh
  refine ((converges_iff x A).mp hA).subset ?_
  rintro n ⟨y, hy, hy'⟩
  exact ⟨y, hy', hs n hy⟩

end TopologyByExample.TorontoRows

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.TwoEndedQuadrant
section _Consolidated_006

/-!
# Two-ended quadrant

The first quadrant `[0, ∞)²` with its Euclidean topology, adjoined with two ends: a column end `c`
whose basic neighbourhoods are `{c} ∪ {x > N}` and a row end `r` whose basic neighbourhoods are
`{r} ∪ {y > N}`.

This space is contractible, embedded-arc connected, first countable, locally Hausdorff,
semiregular, and sober, while failing unique sequential limits and closed retracts.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped NNReal unitInterval

namespace TopologyByExample

/-- The two-ended quadrant: the closed first quadrant `ℝ≥0 × ℝ≥0` together with a horizontal end
`colEnd` (`x → ∞`) and a vertical end `rowEnd` (`y → ∞`). -/
inductive TwoEndedQuadrant : Type
  /-- A point in the Euclidean quadrant `[0, ∞)²`. -/
  | pt : ℝ≥0 × ℝ≥0 → TwoEndedQuadrant
  /-- The end as the first coordinate tends to `∞`. -/
  | colEnd : TwoEndedQuadrant
  /-- The end as the second coordinate tends to `∞`. -/
  | rowEnd : TwoEndedQuadrant

namespace TwoEndedQuadrant

instance : Nonempty TwoEndedQuadrant := ⟨pt (0, 0)⟩

/-- A set is open if its trace on the quadrant is Euclidean-open and it contains a horizontal
half-plane whenever it contains `colEnd` and a vertical half-plane whenever it contains
`rowEnd`. -/
instance : TopologicalSpace TwoEndedQuadrant where
  IsOpen U :=
    IsOpen (pt ⁻¹' U) ∧
      (colEnd ∈ U → ∃ N : ℝ≥0, ∀ p : ℝ≥0 × ℝ≥0, N < p.1 → pt p ∈ U) ∧
      (rowEnd ∈ U → ∃ N : ℝ≥0, ∀ p : ℝ≥0 × ℝ≥0, N < p.2 → pt p ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩,
    fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun ⟨hcU, hcV⟩ ↦ ?_, fun ⟨hrU, hrV⟩ ↦ ?_⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.1 hcU
      obtain ⟨N₂, hN₂⟩ := hV.2.1 hcV
      exact ⟨max N₁ N₂, fun p hp ↦ ⟨hN₁ p (lt_of_le_of_lt (le_max_left _ _) hp),
        hN₂ p (lt_of_le_of_lt (le_max_right _ _) hp)⟩⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.2 hrU
      obtain ⟨N₂, hN₂⟩ := hV.2.2 hrV
      exact ⟨max N₁ N₂, fun p hp ↦ ⟨hN₁ p (lt_of_le_of_lt (le_max_left _ _) hp),
        hN₂ p (lt_of_le_of_lt (le_max_right _ _) hp)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨U, hUS, hcU⟩
      obtain ⟨N, hN⟩ := (hS U hUS).2.1 hcU
      exact ⟨N, fun p hp ↦ ⟨U, hUS, hN p hp⟩⟩
    · rintro ⟨U, hUS, hrU⟩
      obtain ⟨N, hN⟩ := (hS U hUS).2.2 hrU
      exact ⟨N, fun p hp ↦ ⟨U, hUS, hN p hp⟩⟩

theorem isOpen_iff {U : Set TwoEndedQuadrant} :
    IsOpen U ↔
      IsOpen (pt ⁻¹' U) ∧
        (colEnd ∈ U → ∃ N : ℝ≥0, ∀ p : ℝ≥0 × ℝ≥0, N < p.1 → pt p ∈ U) ∧
        (rowEnd ∈ U → ∃ N : ℝ≥0, ∀ p : ℝ≥0 × ℝ≥0, N < p.2 → pt p ∈ U) :=
  Iff.rfl

/-- The inclusion of the Euclidean quadrant is injective. -/
theorem pt_injective : Function.Injective pt := fun _ _ h ↦ by injection h

/-- The inclusion of the Euclidean quadrant is an open embedding. -/
theorem isOpenEmbedding_pt : IsOpenEmbedding pt := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ pt_injective ?_
  · rw [continuous_def]
    exact fun U hU ↦ (isOpen_iff.mp hU).1
  · intro V hV
    rw [isOpen_iff]
    refine ⟨by rwa [preimage_image_eq _ pt_injective], ?_, ?_⟩
    · rintro ⟨_, _, h⟩; cases h
    · rintro ⟨_, _, h⟩; cases h

/-- Basic open neighbourhood `{colEnd} ∪ {pt p | N < p.1}` of `colEnd`. -/
def colNbhd (N : ℝ≥0) : Set TwoEndedQuadrant :=
  {x | match x with
    | pt p => N < p.1
    | colEnd => True
    | rowEnd => False}

/-- Basic open neighbourhood `{rowEnd} ∪ {pt p | N < p.2}` of `rowEnd`. -/
def rowNbhd (N : ℝ≥0) : Set TwoEndedQuadrant :=
  {x | match x with
    | pt p => N < p.2
    | colEnd => False
    | rowEnd => True}

theorem isOpen_colNbhd (N : ℝ≥0) : IsOpen (colNbhd N) := by
  rw [isOpen_iff]
  refine ⟨?_, fun _ ↦ ⟨N, fun _ hp ↦ hp⟩, fun h ↦ False.elim h⟩
  change IsOpen {p : ℝ≥0 × ℝ≥0 | N < p.1}
  exact isOpen_lt continuous_const continuous_fst

theorem isOpen_rowNbhd (N : ℝ≥0) : IsOpen (rowNbhd N) := by
  rw [isOpen_iff]
  refine ⟨?_, fun h ↦ False.elim h, fun _ ↦ ⟨N, fun _ hp ↦ hp⟩⟩
  change IsOpen {p : ℝ≥0 × ℝ≥0 | N < p.2}
  exact isOpen_lt continuous_const continuous_snd

/-- The coordinate-swap involution of the two-ended quadrant. -/
def swapFun : TwoEndedQuadrant → TwoEndedQuadrant
  | pt p => pt (p.2, p.1)
  | colEnd => rowEnd
  | rowEnd => colEnd

theorem swapFun_involutive : Function.Involutive swapFun := by
  intro x
  cases x with
  | pt p => rfl
  | colEnd => rfl
  | rowEnd => rfl

theorem continuous_swapFun : Continuous swapFun := by
  rw [continuous_def]
  intro U hU
  obtain ⟨hpt, hcol, hrow⟩ := isOpen_iff.mp hU
  rw [isOpen_iff]
  refine ⟨?_, fun hc ↦ ?_, fun hr ↦ ?_⟩
  · have heq : pt ⁻¹' (swapFun ⁻¹' U) = Prod.swap ⁻¹' (pt ⁻¹' U) := rfl
    rw [heq]
    exact hpt.preimage continuous_swap
  · obtain ⟨N, hN⟩ := hrow hc
    exact ⟨N, fun p hp ↦ hN (p.2, p.1) hp⟩
  · obtain ⟨N, hN⟩ := hcol hr
    exact ⟨N, fun p hp ↦ hN (p.2, p.1) hp⟩

/-- The coordinate-swap homeomorphism exchanging `colEnd` and `rowEnd`. -/
def swap : TwoEndedQuadrant ≃ₜ TwoEndedQuadrant where
  toFun := swapFun
  invFun := swapFun
  left_inv := swapFun_involutive
  right_inv := swapFun_involutive
  continuous_toFun := continuous_swapFun
  continuous_invFun := continuous_swapFun

/-- Any quadrant point is Hausdorff-separated from every other point of `TwoEndedQuadrant`. -/
theorem t2_separation_pt (p : ℝ≥0 × ℝ≥0) {y : TwoEndedQuadrant} (hy : pt p ≠ y) :
    ∃ U V : Set TwoEndedQuadrant, IsOpen U ∧ IsOpen V ∧ pt p ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  cases y with
  | pt q =>
    have hpq : p ≠ q := fun h ↦ hy (congrArg pt h)
    obtain ⟨U, V, hU, hV, hpU, hqV, hUV⟩ := t2_separation hpq
    exact ⟨pt '' U, pt '' V, isOpenEmbedding_pt.isOpenMap _ hU,
      isOpenEmbedding_pt.isOpenMap _ hV, ⟨p, hpU, rfl⟩, ⟨q, hqV, rfl⟩,
      disjoint_image_of_injective pt_injective hUV⟩
  | colEnd =>
    let U := pt '' {q : ℝ≥0 × ℝ≥0 | q.1 < p.1 + 1}
    refine ⟨U, colNbhd (p.1 + 1),
      isOpenEmbedding_pt.isOpenMap _ (isOpen_lt continuous_fst continuous_const),
      isOpen_colNbhd _, ⟨p, lt_add_one p.1, rfl⟩, trivial, ?_⟩
    rw [Set.disjoint_iff]
    rintro _ ⟨⟨q, hq, rfl⟩, hq'⟩
    exact not_lt_of_gt hq hq'
  | rowEnd =>
    let U := pt '' {q : ℝ≥0 × ℝ≥0 | q.2 < p.2 + 1}
    refine ⟨U, rowNbhd (p.2 + 1),
      isOpenEmbedding_pt.isOpenMap _ (isOpen_lt continuous_snd continuous_const),
      isOpen_rowNbhd _, ⟨p, lt_add_one p.2, rfl⟩, trivial, ?_⟩
    rw [Set.disjoint_iff]
    rintro _ ⟨⟨q, hq, rfl⟩, hq'⟩
    exact not_lt_of_gt hq hq'

/-- The two-ended quadrant is T₁. -/
instance t1Space : T1Space TwoEndedQuadrant := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  cases x with
  | pt p =>
    obtain ⟨U, _, hU, _, hpU, hyV, hUV⟩ := t2_separation_pt p hxy
    exact ⟨U, hU, hpU, fun hyU ↦ disjoint_left.mp hUV hyU hyV⟩
  | colEnd =>
    cases y with
    | pt q => exact ⟨colNbhd (q.1 + 1), isOpen_colNbhd _, trivial, not_lt_of_gt (lt_add_one q.1)⟩
    | colEnd => exact absurd rfl hxy
    | rowEnd => exact ⟨colNbhd 0, isOpen_colNbhd 0, trivial, id⟩
  | rowEnd =>
    cases y with
    | pt q => exact ⟨rowNbhd (q.2 + 1), isOpen_rowNbhd _, trivial, not_lt_of_gt (lt_add_one q.2)⟩
    | colEnd => exact ⟨rowNbhd 0, isOpen_rowNbhd 0, trivial, id⟩
    | rowEnd => exact absurd rfl hxy

/-- The sets `colNbhd (n : ℝ≥0)` form a countable neighbourhood basis at `colEnd`. -/
theorem hasBasis_nhds_colEnd :
    (𝓝 colEnd).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ colNbhd (n : ℝ≥0)) := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨V, hVU, hVopen, hcV⟩ := mem_nhds_iff.mp hU
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hVopen).2.1 hcV
    obtain ⟨n, hn⟩ := exists_nat_gt N
    refine ⟨n, trivial, fun x hx ↦ hVU ?_⟩
    cases x with
    | colEnd => exact hcV
    | rowEnd => exact False.elim hx
    | pt p => exact hN p (lt_trans hn hx)
  · rintro ⟨n, -, hsub⟩
    exact mem_nhds_iff.mpr ⟨colNbhd (n : ℝ≥0), hsub, isOpen_colNbhd _, trivial⟩

/-- The two-ended quadrant is first countable. -/
theorem firstCountableTopology : FirstCountableTopology TwoEndedQuadrant := by
  constructor
  intro x
  cases x with
  | pt p =>
    rw [← isOpenEmbedding_pt.map_nhds_eq p]
    infer_instance
  | colEnd => exact hasBasis_nhds_colEnd.isCountablyGenerated
  | rowEnd =>
    have h := (swap.map_nhds_eq colEnd).symm
    change 𝓝 rowEnd = Filter.map swap (𝓝 colEnd) at h
    rw [h]
    have := hasBasis_nhds_colEnd.isCountablyGenerated
    infer_instance

/-- The open subspace `TwoEndedQuadrant \ {rowEnd}` is Hausdorff. -/
theorem t2Space_ne_rowEnd : T2Space {x : TwoEndedQuadrant // x ≠ rowEnd} := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hval : x.val ≠ y.val := fun h ↦ hxy (Subtype.ext h)
  cases hx : x.val with
  | pt p =>
    obtain ⟨U, V, hU, hV, hpU, hyV, hUV⟩ := t2_separation_pt p (hx ▸ hval)
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V,
      hU.preimage continuous_subtypeVal, hV.preimage continuous_subtypeVal,
      by change x.val ∈ U; rwa [hx], hyV, hUV.preimage Subtype.val⟩
  | colEnd =>
    cases hy : y.val with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hxV, hUV⟩ := t2_separation_pt q (hy ▸ hval.symm)
      exact ⟨Subtype.val ⁻¹' V, Subtype.val ⁻¹' U,
        hV.preimage continuous_subtypeVal, hU.preimage continuous_subtypeVal,
        hxV, by change y.val ∈ U; rwa [hy], hUV.symm.preimage Subtype.val⟩
    | colEnd => exact absurd (hx.trans hy.symm) hval
    | rowEnd => exact absurd hy y.property
  | rowEnd => exact absurd hx x.property

/-- The two-ended quadrant is locally Hausdorff. -/
theorem locallyHausdorffSpace : LocallyHausdorffSpace TwoEndedQuadrant := by
  constructor
  intro x
  cases x with
  | pt p =>
    refine ⟨{z | z ≠ rowEnd}, ?_, t2Space_ne_rowEnd⟩
    exact (isClosed_singleton (x := rowEnd)).isOpen_compl.mem_nhds (by simp)
  | colEnd =>
    refine ⟨{z | z ≠ rowEnd}, ?_, t2Space_ne_rowEnd⟩
    exact (isClosed_singleton (x := rowEnd)).isOpen_compl.mem_nhds (by simp)
  | rowEnd =>
    refine ⟨{z | z ≠ colEnd}, (isClosed_singleton (x := colEnd)).isOpen_compl.mem_nhds (by simp),
      ?_⟩
    have e : {z : TwoEndedQuadrant // z ≠ colEnd} ≃ₜ {z : TwoEndedQuadrant // z ≠ rowEnd} :=
      { toFun := fun z ↦ ⟨swap z.val, fun h ↦ z.property (by
          have h' := congrArg swap h
          have h1 : swap (swap z.val) = z.val := swapFun_involutive z.val
          rw [h1] at h'
          exact h')⟩
        invFun := fun z ↦ ⟨swap z.val, fun h ↦ z.property (by
          have h' := congrArg swap h
          have h1 : swap (swap z.val) = z.val := swapFun_involutive z.val
          rw [h1] at h'
          exact h')⟩
        left_inv := fun z ↦ Subtype.ext (swapFun_involutive z.val)
        right_inv := fun z ↦ Subtype.ext (swapFun_involutive z.val)
        continuous_toFun := (swap.continuous.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := (swap.continuous.comp continuous_subtypeVal).subtype_mk _ }
    let : T2Space {z : TwoEndedQuadrant // z ≠ rowEnd} := t2Space_ne_rowEnd
    exact e.isEmbedding.t2Space

/-- For `N > 0`, `colNbhd N` is regular open. -/
theorem isRegularOpen_colNbhd {N : ℝ≥0} (hN : 0 < N) : IsRegularOpen (colNbhd N) := by
  rw [isRegularOpen_iff]
  refine subset_antisymm ?_ (interior_maximal subset_closure (isOpen_colNbhd N))
  have hcl : closure (colNbhd N) ⊆ {x | match x with
      | pt p => N ≤ p.1
      | colEnd => True
      | rowEnd => True} := by
    refine closure_minimal (fun x hx ↦ ?_) ?_
    · cases x with
      | pt p => exact le_of_lt hx
      | colEnd => trivial
      | rowEnd => trivial
    · rw [← isOpen_compl_iff, isOpen_iff]
      refine ⟨?_, fun h ↦ False.elim (h trivial), fun h ↦ False.elim (h trivial)⟩
      have heq : pt ⁻¹' ({x | match x with
          | pt p => N ≤ p.1
          | colEnd => True
          | rowEnd => True}ᶜ) = {p : ℝ≥0 × ℝ≥0 | p.1 < N} := by
        ext p
        simp
      rw [heq]
      exact isOpen_lt continuous_fst continuous_const
  intro x hx
  cases x with
  | colEnd => trivial
  | rowEnd =>
    obtain ⟨M, hM⟩ := (isOpen_iff.mp isOpen_interior).2.2 hx
    have h0 : pt (0, M + 1) ∈ closure (colNbhd N) :=
      interior_subset (hM (0, M + 1) (lt_add_one M))
    have hle : N ≤ (0 : ℝ≥0) := hcl h0
    exact absurd (lt_of_lt_of_le hN hle) (lt_irrefl 0)
  | pt p =>
    have hopen : IsOpen (pt ⁻¹' interior (closure (colNbhd N))) :=
      (isOpen_iff.mp isOpen_interior).1
    have hp : p ∈ pt ⁻¹' interior (closure (colNbhd N)) := hx
    by_contra hnot
    have hple : p.1 ≤ N := le_of_not_gt hnot
    have hge : N ≤ p.1 := hcl (interior_subset hx)
    have hpeq : p.1 = N := le_antisymm hple hge
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen p hp
    let δ : ℝ≥0 := min (N / 2) (Real.toNNReal (ε / 2))
    have hδpos : 0 < δ := lt_min (half_pos hN) (Real.toNNReal_pos.mpr (half_pos hε))
    have hδleN : δ ≤ N := le_trans (min_le_left _ _) (half_le_self zero_le)
    let q : ℝ≥0 × ℝ≥0 := (N - δ, p.2)
    have hdist : dist q p < ε := by
      rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, NNReal.dist_eq, hpeq]
      rw [NNReal.coe_sub hδleN, sub_sub_cancel_left, abs_neg, abs_of_nonneg δ.coe_nonneg]
      have hδle : (δ : ℝ) ≤ ε / 2 := by
        calc (δ : ℝ) ≤ ((Real.toNNReal (ε / 2) : ℝ≥0) : ℝ) := by exact_mod_cast min_le_right _ _
          _ = ε / 2 := Real.coe_toNNReal _ (half_pos hε).le
      linarith
    have hq : pt q ∈ closure (colNbhd N) := interior_subset (hball hdist)
    have hqge : N ≤ N - δ := hcl hq
    have hlt : N - δ < N := tsub_lt_self hN hδpos
    exact not_lt_of_ge hqge hlt

/-- The two-ended quadrant is semiregular. -/
theorem semiregularSpace : SemiregularSpace TwoEndedQuadrant := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x U hx hU
  cases x with
  | colEnd =>
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2.1 hx
    refine ⟨colNbhd (max N 1), ?_, trivial, fun y hy ↦ ?_⟩
    · exact isRegularOpen_colNbhd (lt_of_lt_of_le zero_lt_one (le_max_right N 1))
    · cases y with
      | colEnd => exact hx
      | rowEnd => exact False.elim hy
      | pt p => exact hN p (lt_of_le_of_lt (le_max_left N 1) hy)
  | rowEnd =>
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2.2 hx
    have hreg : IsRegularOpen (rowNbhd (max N 1)) := by
      have heq : rowNbhd (max N 1) = swap ⁻¹' colNbhd (max N 1) := by
        ext z; cases z <;> rfl
      rw [heq, isRegularOpen_iff, ← swap.preimage_closure, ← swap.preimage_interior,
        isRegularOpen_iff.mp
          (isRegularOpen_colNbhd (lt_of_lt_of_le zero_lt_one (le_max_right N 1)))]
    refine ⟨rowNbhd (max N 1), hreg, trivial, fun y hy ↦ ?_⟩
    cases y with
    | rowEnd => exact hx
    | colEnd => exact False.elim hy
    | pt p => exact hN p (lt_of_le_of_lt (le_max_left N 1) hy)
  | pt p =>
    have hptU : IsOpen (pt ⁻¹' U) := (isOpen_iff.mp hU).1
    obtain ⟨δ, hδ, hcb⟩ := Metric.mem_nhds_iff.mp (hptU.mem_nhds hx)
    let r := δ / 2
    have hr : 0 < r := half_pos hδ
    have hcbSub : Metric.closedBall p r ⊆ pt ⁻¹' U :=
      Subset.trans (Metric.closedBall_subset_ball (half_lt_self hδ)) hcb
    let W : Set (ℝ≥0 × ℝ≥0) := interior (closure (Metric.ball p r))
    have hpW : p ∈ W := interior_maximal subset_closure Metric.isOpen_ball (Metric.mem_ball_self hr)
    have hWsub : W ⊆ Metric.closedBall p r :=
      Subset.trans interior_subset
        (closure_minimal Metric.ball_subset_closedBall Metric.isClosed_closedBall)
    have hcbClosed : IsClosed (pt '' Metric.closedBall p r) := by
      rw [← isOpen_compl_iff, isOpen_iff]
      refine ⟨?_, ?_, ?_⟩
      · have heq : pt ⁻¹' (pt '' Metric.closedBall p r)ᶜ = (Metric.closedBall p r)ᶜ := by
          rw [preimage_compl, preimage_image_eq _ pt_injective]
        rw [heq]
        exact Metric.isClosed_closedBall.isOpen_compl
      · intro _
        refine ⟨p.1 + Real.toNNReal r + 1, fun q hq hmem ↦ ?_⟩
        obtain ⟨q', hq'cb, hEq⟩ := hmem
        have hqeq : q' = q := pt_injective hEq
        rw [hqeq] at hq'cb
        have hd : dist q p ≤ r := Metric.mem_closedBall.mp hq'cb
        have h1 : (q.1 : ℝ) - (p.1 : ℝ) ≤ r := by
          calc (q.1 : ℝ) - (p.1 : ℝ) ≤ |(q.1 : ℝ) - (p.1 : ℝ)| := le_abs_self _
            _ = dist q.1 p.1 := (NNReal.dist_eq _ _).symm
            _ ≤ dist q p := le_max_left _ _
            _ ≤ r := hd
        have hq' : (p.1 : ℝ) + r + 1 < (q.1 : ℝ) := by
          have : ((p.1 + Real.toNNReal r + 1 : ℝ≥0) : ℝ) < (q.1 : ℝ) := hq
          simpa [Real.coe_toNNReal r hr.le] using this
        linarith
      · intro _
        refine ⟨p.2 + Real.toNNReal r + 1, fun q hq hmem ↦ ?_⟩
        obtain ⟨q', hq'cb, hEq⟩ := hmem
        have hqeq : q' = q := pt_injective hEq
        rw [hqeq] at hq'cb
        have hd : dist q p ≤ r := Metric.mem_closedBall.mp hq'cb
        have h2 : (q.2 : ℝ) - (p.2 : ℝ) ≤ r := by
          calc (q.2 : ℝ) - (p.2 : ℝ) ≤ |(q.2 : ℝ) - (p.2 : ℝ)| := le_abs_self _
            _ = dist q.2 p.2 := (NNReal.dist_eq _ _).symm
            _ ≤ dist q p := le_max_right _ _
            _ ≤ r := hd
        have hq' : (p.2 : ℝ) + r + 1 < (q.2 : ℝ) := by
          have : ((p.2 + Real.toNNReal r + 1 : ℝ≥0) : ℝ) < (q.2 : ℝ) := hq
          simpa [Real.coe_toNNReal r hr.le] using this
        linarith
    have hclSub : closure (pt '' W) ⊆ range pt :=
      Subset.trans (closure_minimal (image_mono hWsub) hcbClosed) (image_subset_range _ _)
    have hclEq : closure (pt '' W) = pt '' closure W := by
      refine subset_antisymm ?_ (image_closure_subset_closure_image isOpenEmbedding_pt.continuous)
      intro y hy
      obtain ⟨q, rfl⟩ := hclSub hy
      refine ⟨q, ?_, rfl⟩
      rw [mem_closure_iff]
      intro V hV hqV
      obtain ⟨z, hzV, hzW⟩ := mem_closure_iff.mp hy (pt '' V) (isOpenEmbedding_pt.isOpenMap _ hV)
        ⟨q, hqV, rfl⟩
      obtain ⟨q', hq'V, rfl⟩ := hzV
      obtain ⟨q'', hq''W, hEq⟩ := hzW
      exact ⟨q', hq'V, pt_injective hEq ▸ hq''W⟩
    have hintEq : interior (closure (pt '' W)) = pt '' interior (closure W) := by
      refine subset_antisymm ?_ ?_
      · intro y hy
        obtain ⟨q, rfl⟩ := hclSub (interior_subset hy)
        refine ⟨q, ?_, rfl⟩
        have hopen : IsOpen (pt ⁻¹' interior (closure (pt '' W))) :=
          isOpen_interior.preimage isOpenEmbedding_pt.continuous
        have hsub : pt ⁻¹' interior (closure (pt '' W)) ⊆ closure W := by
          intro q' hq'
          have hmem : pt q' ∈ pt '' closure W := hclEq ▸ interior_subset hq'
          obtain ⟨q'', hq'', hEq⟩ := hmem
          exact pt_injective hEq ▸ hq''
        exact interior_maximal hsub hopen hy
      · rw [hclEq]
        exact interior_maximal (image_mono interior_subset)
          (isOpenEmbedding_pt.isOpenMap _ isOpen_interior)
    refine ⟨pt '' W, ?_, ⟨p, hpW, rfl⟩, image_subset_iff.mpr (Subset.trans hWsub hcbSub)⟩
    rw [mem_ofPred_eq, isRegularOpen_iff, hintEq,
      isRegularOpen_iff.mp (isRegularOpen_interior_closure (Metric.ball p r))]

/-- The diagonal sequence `(n, n)` converges to both `colEnd` and `rowEnd`, so the two-ended
quadrant does not have unique sequential limits. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace TwoEndedQuadrant := by
  intro h
  let u : ℕ → TwoEndedQuadrant := fun n ↦ pt (n, n)
  have hcol : Tendsto u atTop (𝓝 colEnd) := by
    rw [hasBasis_nhds_colEnd.tendsto_right_iff]
    intro N _
    filter_upwards [eventually_gt_atTop N] with n hn
    change (N : ℝ≥0) < (n : ℝ≥0)
    exact_mod_cast hn
  have hrow : Tendsto u atTop (𝓝 rowEnd) := by
    have hsw : swap ∘ u = u := by ext n; rfl
    rw [← hsw]
    exact (swap.continuous.tendsto colEnd).comp hcol
  exact absurd (h.eq_of_tendsto hcol hrow) (by simp)

/-- The two-ended quadrant does not have closed retracts: projecting `(x, y)` to
`(max x y, max x y)` and sending both ends to `rowEnd` retracts onto a non-closed set. -/
theorem not_closedRetracts : ¬ ClosedRetracts TwoEndedQuadrant := by
  intro h
  let ρ : TwoEndedQuadrant → TwoEndedQuadrant := fun x ↦
    match x with
    | pt p => pt (max p.1 p.2, max p.1 p.2)
    | colEnd => rowEnd
    | rowEnd => rowEnd
  let A : Set TwoEndedQuadrant :=
    {x | match x with
      | pt p => p.1 = p.2
      | colEnd => False
      | rowEnd => True}
  have hρ_cont : Continuous ρ := by
    rw [continuous_def]
    intro U hU
    obtain ⟨hpt, _, hrow⟩ := isOpen_iff.mp hU
    rw [isOpen_iff]
    refine ⟨?_, fun hc ↦ ?_, fun hr ↦ ?_⟩
    · have heq : pt ⁻¹' (ρ ⁻¹' U) =
          (fun p : ℝ≥0 × ℝ≥0 ↦ (max p.1 p.2, max p.1 p.2)) ⁻¹' (pt ⁻¹' U) := rfl
      rw [heq]
      exact hpt.preimage ((continuous_fst.max continuous_snd).prodMk
        (continuous_fst.max continuous_snd))
    · obtain ⟨N, hN⟩ := hrow hc
      exact ⟨N, fun p hp ↦ hN (max p.1 p.2, max p.1 p.2) (lt_of_lt_of_le hp (le_max_left _ _))⟩
    · obtain ⟨N, hN⟩ := hrow hr
      exact ⟨N, fun p hp ↦ hN (max p.1 p.2, max p.1 p.2) (lt_of_lt_of_le hp (le_max_right _ _))⟩
  have hρ_mem : ∀ x, ρ x ∈ A := by
    intro x
    cases x with
    | pt p => exact rfl
    | colEnd => trivial
    | rowEnd => trivial
  have hρ_eqOn : EqOn ρ id A := by
    intro x hx
    cases x with
    | pt p =>
      have hEq : p.1 = p.2 := hx
      change pt (max p.1 p.2, max p.1 p.2) = pt p
      congr 1
      ext
      · simp [hEq]
      · simp [hEq]
    | colEnd => exact False.elim hx
    | rowEnd => rfl
  have hAclosed : IsClosed A := h.out A ρ hρ_cont hρ_mem hρ_eqOn
  have hcA : colEnd ∈ Aᶜ := id
  obtain ⟨N, hN⟩ := (isOpen_iff.mp hAclosed.isOpen_compl).2.1 hcA
  exact hN (N + 1, N + 1) (lt_add_one N) rfl

/-- The two-ended quadrant is sober. -/
theorem soberSpace : SoberSpace TwoEndedQuadrant := by
  refine { toT0Space := inferInstance, toQuasiSober := ⟨fun {S} hSirr _ ↦ ?_⟩ }
  obtain ⟨x, hxS⟩ := hSirr.nonempty
  refine ⟨x, ?_⟩
  rw [IsGenericPoint, isClosed_singleton.closure_eq]
  refine subset_antisymm (singleton_subset_iff.mpr hxS) ?_
  intro y hyS
  by_contra hyx
  have hne : x ≠ y := fun h ↦ hyx (h.symm)
  cases x with
  | pt p =>
    obtain ⟨U, V, hU, hV, hpU, hyV, hUV⟩ := t2_separation_pt p hne
    obtain ⟨z, _, hzU, hzV⟩ := hSirr.isPreirreducible U V hU hV ⟨pt p, hxS, hpU⟩ ⟨y, hyS, hyV⟩
    exact disjoint_left.mp hUV hzU hzV
  | colEnd =>
    cases y with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hcV, hUV⟩ := t2_separation_pt q hne.symm
      obtain ⟨z, _, hzU, hzV⟩ :=
        hSirr.isPreirreducible U V hU hV ⟨pt q, hyS, hqU⟩ ⟨colEnd, hxS, hcV⟩
      exact disjoint_left.mp hUV hzU hzV
    | colEnd => exact hne rfl
    | rowEnd =>
      obtain ⟨z, hzS, hzU, hzV⟩ := hSirr.isPreirreducible (colNbhd 0) (rowNbhd 0)
        (isOpen_colNbhd 0) (isOpen_rowNbhd 0) ⟨colEnd, hxS, trivial⟩ ⟨rowEnd, hyS, trivial⟩
      cases z with
      | colEnd => exact False.elim hzV
      | rowEnd => exact False.elim hzU
      | pt q =>
        obtain ⟨U, V, hU, hV, hqU, hcV, hUV⟩ :=
          t2_separation_pt q (y := colEnd) (fun h ↦ by cases h)
        obtain ⟨w, _, hwU, hwV⟩ := hSirr.isPreirreducible U V hU hV ⟨pt q, hzS, hqU⟩
          ⟨colEnd, hxS, hcV⟩
        exact disjoint_left.mp hUV hwU hwV
  | rowEnd =>
    cases y with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hrV, hUV⟩ := t2_separation_pt q hne.symm
      obtain ⟨z, _, hzU, hzV⟩ :=
        hSirr.isPreirreducible U V hU hV ⟨pt q, hyS, hqU⟩ ⟨rowEnd, hxS, hrV⟩
      exact disjoint_left.mp hUV hzU hzV
    | rowEnd => exact hne rfl
    | colEnd =>
      obtain ⟨z, hzS, hzU, hzV⟩ := hSirr.isPreirreducible (colNbhd 0) (rowNbhd 0)
        (isOpen_colNbhd 0) (isOpen_rowNbhd 0) ⟨colEnd, hyS, trivial⟩ ⟨rowEnd, hxS, trivial⟩
      cases z with
      | colEnd => exact False.elim hzV
      | rowEnd => exact False.elim hzU
      | pt q =>
        obtain ⟨U, V, hU, hV, hqU, hrV, hUV⟩ :=
          t2_separation_pt q (y := rowEnd) (fun h ↦ by cases h)
        obtain ⟨w, _, hwU, hwV⟩ := hSirr.isPreirreducible U V hU hV ⟨pt q, hzS, hqU⟩
          ⟨rowEnd, hxS, hrV⟩
        exact disjoint_left.mp hUV hwU hwV

/-! ### Embedded-arc connectedness -/

/-- Embedded arc from a quadrant point `pt p` to `colEnd` along the horizontal ray. -/
private theorem exists_arc_pt_colEnd (p : ℝ≥0 × ℝ≥0) :
    ∃ γ : Path (pt p) colEnd, IsEmbedding γ := by
  let f : I → TwoEndedQuadrant := fun t ↦
    if (t : ℝ) < 1 then
      pt (p.1 + Real.toNNReal ((t : ℝ) / (1 - (t : ℝ))), p.2)
    else colEnd
  have hf0 : f 0 = pt p := by simp [f]
  have hf1 : f 1 = colEnd := by simp [f]
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht : (t : ℝ) < 1
    · have hopen : IsOpen {s : I | (s : ℝ) < 1} := isOpen_lt continuous_subtypeVal continuous_const
      let g : I → TwoEndedQuadrant := fun s ↦
        pt (p.1 + Real.toNNReal ((s : ℝ) / (1 - (s : ℝ))), p.2)
      have hg_cont : ContinuousAt g t := by
        refine (isOpenEmbedding_pt.continuous.continuousAt).comp ?_
        refine ContinuousAt.prodMk ?_ continuousAt_const
        refine continuousAt_const.add ?_
        refine continuous_real_toNNReal.continuousAt.comp ?_
        exact continuous_subtypeVal.continuousAt.div
          (continuousAt_const.sub continuous_subtypeVal.continuousAt) (sub_ne_zero.mpr ht.ne')
      refine hg_cont.congr ?_
      filter_upwards [hopen.mem_nhds ht] with s hs
      have hs' : (s : ℝ) < 1 := hs
      simp only [f, g, hs', ↓reduceIte]
    · have ht1 : (t : ℝ) = 1 := le_antisymm t.property.2 (le_of_not_gt ht)
      have hft : f t = colEnd := by simp only [f, ht, ↓reduceIte]
      rw [ContinuousAt, hft, hasBasis_nhds_colEnd.tendsto_right_iff]
      intro N _
      have hpos : (0 : ℝ) < 2 * ((N : ℝ) + 1) := by positivity
      let δ : ℝ := 1 / (2 * ((N : ℝ) + 1))
      have hδpos : 0 < δ := div_pos one_pos hpos
      have hopen : IsOpen {s : I | 1 - δ < (s : ℝ)} :=
        isOpen_lt continuous_const continuous_subtypeVal
      filter_upwards [hopen.mem_nhds (by change 1 - δ < (t : ℝ); linarith)] with s hs
      by_cases hs1 : (s : ℝ) < 1
      · simp only [f, hs1, ↓reduceIte, colNbhd, mem_ofPred_eq]
        have hsub_pos : 0 < 1 - (s : ℝ) := sub_pos.mpr hs1
        have hdiv_nn : 0 ≤ (s : ℝ) / (1 - (s : ℝ)) := div_nonneg s.property.1 hsub_pos.le
        change (N : ℝ) < ((p.1 + Real.toNNReal ((s : ℝ) / (1 - (s : ℝ))) : ℝ≥0) : ℝ)
        rw [NNReal.coe_add, Real.coe_toNNReal _ hdiv_nn]
        have hsub_lt : 1 - (s : ℝ) < δ := by
          have : 1 - δ < (s : ℝ) := hs
          linarith
        have hs_ge : 1 / 2 ≤ (s : ℝ) := by
          have : δ ≤ 1 / 2 := by
            rw [div_le_div_iff₀ hpos two_pos]
            linarith [Nat.cast_nonneg (α := ℝ) N]
          have : 1 - δ < (s : ℝ) := hs
          linarith
        have hdiv : (N : ℝ) < (s : ℝ) / (1 - (s : ℝ)) := by
          rw [lt_div_iff₀ hsub_pos]
          have h1 : (N : ℝ) * (1 - (s : ℝ)) ≤ (N : ℝ) * δ :=
            mul_le_mul_of_nonneg_left hsub_lt.le (Nat.cast_nonneg N)
          have h2 : (N : ℝ) * δ < 1 / 2 := by
            rw [show (N : ℝ) * δ = (N : ℝ) / (2 * ((N : ℝ) + 1)) by ring]
            rw [div_lt_div_iff₀ hpos two_pos]
            linarith [Nat.cast_nonneg (α := ℝ) N]
          linarith
        linarith [p.1.coe_nonneg]
      · simp only [f, hs1, ↓reduceIte]; trivial
  have hf_inj : Function.Injective f := by
    intro s t hst
    by_cases hs : (s : ℝ) < 1 <;> by_cases ht : (t : ℝ) < 1
    · simp only [f, hs, ht, ↓reduceIte] at hst
      have h1 : p.1 + Real.toNNReal ((s : ℝ) / (1 - (s : ℝ))) =
          p.1 + Real.toNNReal ((t : ℝ) / (1 - (t : ℝ))) :=
        congrArg Prod.fst (pt_injective hst)
      have h2 := congrArg NNReal.toReal (add_left_cancel h1)
      rw [Real.coe_toNNReal _ (div_nonneg s.property.1 (sub_nonneg.mpr s.property.2)),
        Real.coe_toNNReal _ (div_nonneg t.property.1 (sub_nonneg.mpr t.property.2))] at h2
      have h1s : 1 - (s : ℝ) ≠ 0 := sub_ne_zero.mpr hs.ne'
      have h1t : 1 - (t : ℝ) ≠ 0 := sub_ne_zero.mpr ht.ne'
      rw [div_eq_div_iff h1s h1t] at h2
      exact Subtype.ext (by linarith)
    · simp only [f, hs, ht, ↓reduceIte] at hst; cases hst
    · simp only [f, hs, ht, ↓reduceIte] at hst; cases hst
    · exact Subtype.ext ((le_antisymm s.property.2 (le_of_not_gt hs)).trans
        (le_antisymm t.property.2 (le_of_not_gt ht)).symm)
  have hf_ne : ∀ t, f t ≠ rowEnd := fun t ↦ by
    dsimp only [f]
    split_ifs <;> intro h <;> cases h
  let fSub : I → {x : TwoEndedQuadrant // x ≠ rowEnd} := fun t ↦ ⟨f t, hf_ne t⟩
  have hfSub_emb : IsEmbedding fSub :=
    haveI := t2Space_ne_rowEnd
    ((hf_cont.subtype_mk hf_ne).isClosedEmbedding
      (fun s t h ↦ hf_inj (congrArg Subtype.val h))).isEmbedding
  exact ⟨⟨⟨f, hf_cont⟩, hf0, hf1⟩, IsEmbedding.subtypeVal.comp hfSub_emb⟩

/-- The axes together with the two ends form a Hausdorff subspace of `TwoEndedQuadrant`. -/
private def axesSubspace : Set TwoEndedQuadrant :=
  {x | match x with
    | pt p => p.1 = 0 ∨ p.2 = 0
    | colEnd => True
    | rowEnd => True}

private theorem t2Space_axesSubspace : T2Space axesSubspace := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hval : x.val ≠ y.val := fun h ↦ hxy (Subtype.ext h)
  cases hx : x.val with
  | pt p =>
    obtain ⟨U, V, hU, hV, hpU, hyV, hUV⟩ := t2_separation_pt p (hx ▸ hval)
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V,
      hU.preimage continuous_subtypeVal, hV.preimage continuous_subtypeVal,
      by change x.val ∈ U; rwa [hx], hyV, hUV.preimage Subtype.val⟩
  | colEnd =>
    cases hy : y.val with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hxV, hUV⟩ := t2_separation_pt q (hy ▸ hval.symm)
      exact ⟨Subtype.val ⁻¹' V, Subtype.val ⁻¹' U,
        hV.preimage continuous_subtypeVal, hU.preimage continuous_subtypeVal,
        hxV, by change y.val ∈ U; rwa [hy], hUV.symm.preimage Subtype.val⟩
    | colEnd => exact absurd (hx.trans hy.symm) hval
    | rowEnd =>
      refine ⟨Subtype.val ⁻¹' colNbhd 0, Subtype.val ⁻¹' rowNbhd 0,
        (isOpen_colNbhd 0).preimage continuous_subtypeVal,
        (isOpen_rowNbhd 0).preimage continuous_subtypeVal,
        by change x.val ∈ colNbhd 0; rw [hx]; trivial,
        by change y.val ∈ rowNbhd 0; rw [hy]; trivial, ?_⟩
      rw [Set.disjoint_iff]
      rintro ⟨z, hz⟩ ⟨hzc, hzr⟩
      cases z with
      | colEnd => exact False.elim hzr
      | rowEnd => exact False.elim hzc
      | pt p =>
        rcases hz with h1 | h2
        · exact absurd h1 (ne_of_gt hzc)
        · exact absurd h2 (ne_of_gt hzr)
  | rowEnd =>
    cases hy : y.val with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hxV, hUV⟩ := t2_separation_pt q (hy ▸ hval.symm)
      exact ⟨Subtype.val ⁻¹' V, Subtype.val ⁻¹' U,
        hV.preimage continuous_subtypeVal, hU.preimage continuous_subtypeVal,
        hxV, by change y.val ∈ U; rwa [hy], hUV.symm.preimage Subtype.val⟩
    | rowEnd => exact absurd (hx.trans hy.symm) hval
    | colEnd =>
      refine ⟨Subtype.val ⁻¹' rowNbhd 0, Subtype.val ⁻¹' colNbhd 0,
        (isOpen_rowNbhd 0).preimage continuous_subtypeVal,
        (isOpen_colNbhd 0).preimage continuous_subtypeVal,
        by change x.val ∈ rowNbhd 0; rw [hx]; trivial,
        by change y.val ∈ colNbhd 0; rw [hy]; trivial, ?_⟩
      rw [Set.disjoint_iff]
      rintro ⟨z, hz⟩ ⟨hzr, hzc⟩
      cases z with
      | colEnd => exact False.elim hzr
      | rowEnd => exact False.elim hzc
      | pt p =>
        rcases hz with h1 | h2
        · exact absurd h1 (ne_of_gt hzc)
        · exact absurd h2 (ne_of_gt hzr)

/-- Embedded arc from `colEnd` to `rowEnd` along the two coordinate axes. -/
private theorem exists_arc_colEnd_rowEnd : ∃ γ : Path colEnd rowEnd, IsEmbedding γ := by
  let f : I → TwoEndedQuadrant := fun t ↦
    if (t : ℝ) = 0 then colEnd
    else if (t : ℝ) = 1 then rowEnd
    else if (t : ℝ) ≤ 1 / 2 then
      pt (Real.toNNReal ((1 / 2 - (t : ℝ)) / (t : ℝ)), 0)
    else
      pt (0, Real.toNNReal (((t : ℝ) - 1 / 2) / (1 - (t : ℝ))))
  have hf0 : f 0 = colEnd := by simp [f]
  have hf1 : f 1 = rowEnd := by simp [f]
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht0 : (t : ℝ) = 0
    · have hft : f t = colEnd := by simp only [f, ht0, ↓reduceIte]
      rw [ContinuousAt, hft, hasBasis_nhds_colEnd.tendsto_right_iff]
      intro N _
      have hpos : (0 : ℝ) < 2 * ((N : ℝ) + 1) := by positivity
      let δ : ℝ := 1 / (2 * ((N : ℝ) + 1))
      have hδpos : 0 < δ := div_pos one_pos hpos
      have hδlt : δ ≤ 1 / 2 := by
        rw [div_le_div_iff₀ hpos two_pos]
        linarith [Nat.cast_nonneg (α := ℝ) N]
      have hopen : IsOpen {s : I | (s : ℝ) < δ} := isOpen_lt continuous_subtypeVal continuous_const
      filter_upwards [hopen.mem_nhds (by change (t : ℝ) < δ; linarith)] with s hs
      have hs' : (s : ℝ) < δ := hs
      by_cases hs0 : (s : ℝ) = 0
      · simp only [f, hs0, ↓reduceIte]; trivial
      · have hs1 : (s : ℝ) ≠ 1 := by linarith
        have hshalf : (s : ℝ) ≤ 1 / 2 := by linarith
        simp only [f, hs0, hs1, hshalf, ↓reduceIte, colNbhd, mem_ofPred_eq]
        have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
        change (N : ℝ) < (Real.toNNReal ((1 / 2 - (s : ℝ)) / (s : ℝ)) : ℝ)
        rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr hshalf) hspos.le)]
        rw [lt_div_iff₀ hspos]
        have h1 : ((N : ℝ) + 1) * (s : ℝ) < ((N : ℝ) + 1) * δ :=
          mul_lt_mul_of_pos_left hs' (by positivity)
        have h2 : ((N : ℝ) + 1) * δ = 1 / 2 := by
          dsimp [δ]
          field_simp
        linarith
    · by_cases ht1 : (t : ℝ) = 1
      · have hft : f t = rowEnd := by simp only [f, ht1, one_ne_zero, ↓reduceIte]
        have hswap : ContinuousAt (swap ∘ f) t → ContinuousAt f t := fun h ↦ by
          have h1 : ContinuousAt (swap ∘ (swap ∘ f)) t :=
            (swap.continuous.continuousAt (x := (swap ∘ f) t)).comp h
          refine h1.congr (Eventually.of_forall fun s ↦ ?_)
          exact swapFun_involutive (f s)
        apply hswap
        rw [ContinuousAt, Function.comp_apply, hft, show swap rowEnd = colEnd from rfl,
          hasBasis_nhds_colEnd.tendsto_right_iff]
        intro N _
        have hpos : (0 : ℝ) < 2 * ((N : ℝ) + 1) := by positivity
        let δ : ℝ := 1 / (2 * ((N : ℝ) + 1))
        have hδpos : 0 < δ := div_pos one_pos hpos
        have hδlt : δ ≤ 1 / 2 := by
          rw [div_le_div_iff₀ hpos two_pos]
          linarith [Nat.cast_nonneg (α := ℝ) N]
        have hopen : IsOpen {s : I | 1 - δ < (s : ℝ)} :=
          isOpen_lt continuous_const continuous_subtypeVal
        filter_upwards [hopen.mem_nhds (by change 1 - δ < (t : ℝ); linarith)] with s hs
        have hs' : 1 - δ < (s : ℝ) := hs
        by_cases hs1 : (s : ℝ) = 1
        · change swap (f s) ∈ colNbhd (N : ℝ≥0)
          simp only [f, hs1, one_ne_zero, ↓reduceIte]
          trivial
        · have hs0 : (s : ℝ) ≠ 0 := by linarith
          have hshalf : ¬ ((s : ℝ) ≤ 1 / 2) := by linarith
          change swap (f s) ∈ colNbhd (N : ℝ≥0)
          simp only [f, hs0, hs1, hshalf, ↓reduceIte]
          have hsubpos : 0 < 1 - (s : ℝ) := sub_pos.mpr (lt_of_le_of_ne s.property.2 hs1)
          change (N : ℝ) < (Real.toNNReal (((s : ℝ) - 1 / 2) / (1 - (s : ℝ))) : ℝ)
          rw [Real.coe_toNNReal _ (div_nonneg (by linarith) hsubpos.le)]
          rw [lt_div_iff₀ hsubpos]
          have h1 : ((N : ℝ) + 1) * (1 - (s : ℝ)) < ((N : ℝ) + 1) * δ :=
            mul_lt_mul_of_pos_left (by linarith) (by positivity)
          have h2 : ((N : ℝ) + 1) * δ = 1 / 2 := by
            dsimp [δ]
            field_simp
          linarith
      · have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
        have htlt1 : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 ht1
        let g : I → TwoEndedQuadrant := fun s ↦
          pt (Real.toNNReal ((1 / 2 - (s : ℝ)) / (s : ℝ)),
              Real.toNNReal (((s : ℝ) - 1 / 2) / (1 - (s : ℝ))))
        have hg_cont : ContinuousAt g t := by
          refine (isOpenEmbedding_pt.continuous.continuousAt).comp ?_
          refine ContinuousAt.prodMk ?_ ?_
          · refine continuous_real_toNNReal.continuousAt.comp ?_
            exact (continuousAt_const.sub continuous_subtypeVal.continuousAt).div
              continuous_subtypeVal.continuousAt ht0
          · refine continuous_real_toNNReal.continuousAt.comp ?_
            exact (continuous_subtypeVal.continuousAt.sub continuousAt_const).div
              (continuousAt_const.sub continuous_subtypeVal.continuousAt)
              (sub_ne_zero.mpr htlt1.ne')
        refine hg_cont.congr ?_
        have hopen : IsOpen {s : I | 0 < (s : ℝ) ∧ (s : ℝ) < 1} :=
          (isOpen_lt continuous_const continuous_subtypeVal).inter
            (isOpen_lt continuous_subtypeVal continuous_const)
        filter_upwards [hopen.mem_nhds ⟨htpos, htlt1⟩] with s ⟨hspos, hslt1⟩
        have hs0 : (s : ℝ) ≠ 0 := hspos.ne'
        have hs1 : (s : ℝ) ≠ 1 := hslt1.ne
        by_cases hshalf : (s : ℝ) ≤ 1 / 2
        · simp only [g, f, hs0, hs1, hshalf, ↓reduceIte]
          congr 1
          refine Prod.ext rfl ?_
          exact Real.toNNReal_of_nonpos
            (div_nonpos_of_nonpos_of_nonneg (by linarith) (sub_nonneg.mpr hslt1.le))
        · simp only [g, f, hs0, hs1, hshalf, ↓reduceIte]
          congr 1
          refine Prod.ext ?_ rfl
          exact Real.toNNReal_of_nonpos
            (div_nonpos_of_nonpos_of_nonneg (by linarith) hspos.le)
  have hf_inj : Function.Injective f := by
    intro s t hst
    by_cases hs0 : (s : ℝ) = 0 <;> by_cases ht0 : (t : ℝ) = 0
    · exact Subtype.ext (hs0.trans ht0.symm)
    · simp only [f, hs0, ht0, ↓reduceIte] at hst
      split_ifs at hst
    · simp only [f, hs0, ht0, ↓reduceIte] at hst
      split_ifs at hst
    · by_cases hs1 : (s : ℝ) = 1 <;> by_cases ht1 : (t : ℝ) = 1
      · exact Subtype.ext (hs1.trans ht1.symm)
      · simp only [f, hs0, ht0, ht1, ↓reduceIte] at hst
        split_ifs at hst
      · simp only [f, hs0, ht0, hs1, ↓reduceIte] at hst
        split_ifs at hst
      · by_cases hsh : (s : ℝ) ≤ 1 / 2 <;> by_cases hth : (t : ℝ) ≤ 1 / 2
        · simp only [f, hs0, ht0, hs1, ht1, hsh, hth, ↓reduceIte] at hst
          have h1 := congrArg NNReal.toReal (congrArg Prod.fst (pt_injective hst))
          rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr hsh) s.property.1),
            Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr hth) t.property.1)] at h1
          rw [div_eq_div_iff hs0 ht0] at h1
          exact Subtype.ext (by linarith)
        · simp only [f, hs0, ht0, hs1, ht1, hsh, hth, ↓reduceIte] at hst
          have h2 := congrArg NNReal.toReal (congrArg Prod.snd (pt_injective hst))
          rw [NNReal.coe_zero,
            Real.coe_toNNReal _ (div_nonneg (by linarith) (sub_nonneg.mpr t.property.2))] at h2
          have hpos : 0 < ((t : ℝ) - 1 / 2) / (1 - (t : ℝ)) :=
            div_pos (by linarith) (sub_pos.mpr (lt_of_le_of_ne t.property.2 ht1))
          linarith
        · simp only [f, hs0, ht0, hs1, ht1, hsh, hth, ↓reduceIte] at hst
          have h2 := congrArg NNReal.toReal (congrArg Prod.snd (pt_injective hst))
          rw [NNReal.coe_zero,
            Real.coe_toNNReal _ (div_nonneg (by linarith) (sub_nonneg.mpr s.property.2))] at h2
          have hpos : 0 < ((s : ℝ) - 1 / 2) / (1 - (s : ℝ)) :=
            div_pos (by linarith) (sub_pos.mpr (lt_of_le_of_ne s.property.2 hs1))
          linarith
        · simp only [f, hs0, ht0, hs1, ht1, hsh, hth, ↓reduceIte] at hst
          have h2 := congrArg NNReal.toReal (congrArg Prod.snd (pt_injective hst))
          rw [Real.coe_toNNReal _ (div_nonneg (by linarith) (sub_nonneg.mpr s.property.2)),
            Real.coe_toNNReal _ (div_nonneg (by linarith) (sub_nonneg.mpr t.property.2))] at h2
          have h1s : 1 - (s : ℝ) ≠ 0 := sub_ne_zero.mpr (Ne.symm hs1)
          have h1t : 1 - (t : ℝ) ≠ 0 := sub_ne_zero.mpr (Ne.symm ht1)
          rw [div_eq_div_iff h1s h1t] at h2
          exact Subtype.ext (by linarith)
  have hf_mem : ∀ t, f t ∈ axesSubspace := fun t ↦ by
    dsimp only [f]
    split_ifs <;> simp [axesSubspace]
  let fSub : I → axesSubspace := fun t ↦ ⟨f t, hf_mem t⟩
  have hfSub_emb : IsEmbedding fSub :=
    haveI := t2Space_axesSubspace
    ((hf_cont.subtype_mk hf_mem).isClosedEmbedding
      (fun s t h ↦ hf_inj (congrArg Subtype.val h))).isEmbedding
  exact ⟨⟨⟨f, hf_cont⟩, hf0, hf1⟩, IsEmbedding.subtypeVal.comp hfSub_emb⟩

/-- Reversing an embedded arc yields an embedded arc. -/
private theorem isEmbedding_symm {X : Type*} [TopologicalSpace X] {x y : X}
    {γ : Path x y} (hγ : IsEmbedding γ) : IsEmbedding γ.symm := by
  have hcont : Continuous (unitInterval.symm : I → I) :=
    (continuous_const.sub continuous_subtypeVal).subtype_mk _
  let e : I ≃ₜ I :=
    { toFun := unitInterval.symm
      invFun := unitInterval.symm
      left_inv := unitInterval.symm_symm
      right_inv := unitInterval.symm_symm
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : (γ.symm : I → X) = (γ : I → X) ∘ e := rfl
  rw [heq]
  exact hγ.comp e.isEmbedding

/-- The two-ended quadrant is connected by embedded arcs. -/
theorem embeddedArcConnected : ArcConnectedSpace TwoEndedQuadrant := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | pt p =>
    cases y with
    | pt q =>
      have hpq : p ≠ q := fun h ↦ hxy (congrArg pt h)
      let seg : I → ℝ≥0 × ℝ≥0 := fun t ↦
        (Real.toNNReal ((1 - (t : ℝ)) * (p.1 : ℝ) + (t : ℝ) * (q.1 : ℝ)),
         Real.toNNReal ((1 - (t : ℝ)) * (p.2 : ℝ) + (t : ℝ) * (q.2 : ℝ)))
      have hseg_cont : Continuous seg := by
        refine Continuous.prodMk ?_ ?_
        · exact continuous_real_toNNReal.comp
            (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
              (continuous_subtypeVal.mul continuous_const))
        · exact continuous_real_toNNReal.comp
            (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
              (continuous_subtypeVal.mul continuous_const))
      have hseg_inj : Function.Injective seg := by
        intro s t hst
        have h1 := congrArg NNReal.toReal (congrArg Prod.fst hst)
        have h2 := congrArg NNReal.toReal (congrArg Prod.snd hst)
        have hs0 : 0 ≤ (s : ℝ) := s.property.1
        have ht0 : 0 ≤ (t : ℝ) := t.property.1
        have hs1 : 0 ≤ 1 - (s : ℝ) := sub_nonneg.mpr s.property.2
        have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
        rw [Real.coe_toNNReal _ (by positivity), Real.coe_toNNReal _ (by positivity)] at h1
        rw [Real.coe_toNNReal _ (by positivity), Real.coe_toNNReal _ (by positivity)] at h2
        have h1' : ((s : ℝ) - (t : ℝ)) * ((q.1 : ℝ) - (p.1 : ℝ)) = 0 := by linarith
        have h2' : ((s : ℝ) - (t : ℝ)) * ((q.2 : ℝ) - (p.2 : ℝ)) = 0 := by linarith
        by_contra hne
        have hst' : (s : ℝ) - (t : ℝ) ≠ 0 := sub_ne_zero.mpr (fun h ↦ hne (Subtype.ext h))
        have hq1 : (q.1 : ℝ) = (p.1 : ℝ) := sub_eq_zero.mp ((mul_eq_zero.mp h1').resolve_left hst')
        have hq2 : (q.2 : ℝ) = (p.2 : ℝ) := sub_eq_zero.mp ((mul_eq_zero.mp h2').resolve_left hst')
        exact hpq (Prod.ext (Subtype.ext hq1.symm) (Subtype.ext hq2.symm))
      have hseg_emb : IsEmbedding seg := (hseg_cont.isClosedEmbedding hseg_inj).isEmbedding
      refine ⟨⟨⟨pt ∘ seg, isOpenEmbedding_pt.continuous.comp hseg_cont⟩, ?_, ?_⟩,
        isOpenEmbedding_pt.isEmbedding.comp hseg_emb⟩
      · apply congrArg pt; ext <;> simp [seg]
      · apply congrArg pt; ext <;> simp [seg]
    | colEnd => exact exists_arc_pt_colEnd p
    | rowEnd =>
      obtain ⟨γ, hγ⟩ := exists_arc_pt_colEnd (p.2, p.1)
      exact ⟨γ.map swap.continuous, swap.isEmbedding.comp hγ⟩
  | colEnd =>
    cases y with
    | pt q =>
      obtain ⟨γ, hγ⟩ := exists_arc_pt_colEnd q
      exact ⟨γ.symm, isEmbedding_symm hγ⟩
    | colEnd => exact absurd rfl hxy
    | rowEnd => exact exists_arc_colEnd_rowEnd
  | rowEnd =>
    cases y with
    | pt q =>
      obtain ⟨γ, hγ⟩ := exists_arc_pt_colEnd (q.2, q.1)
      exact ⟨(γ.map swap.continuous).symm, isEmbedding_symm (swap.isEmbedding.comp hγ)⟩
    | colEnd =>
      obtain ⟨γ, hγ⟩ := exists_arc_colEnd_rowEnd
      exact ⟨γ.symm, isEmbedding_symm hγ⟩
    | rowEnd => exact absurd rfl hxy

/-! ### Contractibility -/

/-- Auxiliary contraction map `ψ_s` on the quadrant for `s ≥ 1`. -/
noncomputable def psi (s : ℝ≥0) (p : ℝ≥0 × ℝ≥0) : ℝ≥0 × ℝ≥0 :=
  let m := max p.1 p.2
  let d := max m s
  let lam : ℝ≥0 := (s / d) ^ 2
  ((1 - lam) * s + lam * p.1, (1 - lam) * s + lam * p.2)

private theorem psi_eq_self {s : ℝ≥0} {p : ℝ≥0 × ℝ≥0} (hs : 0 < s) (h : max p.1 p.2 ≤ s) :
    psi s p = p := by
  have hd : max (max p.1 p.2) s = s := max_eq_right h
  have hlam : (s / max (max p.1 p.2) s) ^ 2 = 1 := by
    rw [hd, div_self hs.ne', one_pow]
  ext <;> simp [psi, hlam]

private theorem psi_coord_sub {s : ℝ≥0} (p : ℝ≥0 × ℝ≥0) :
    ((psi s p).1 : ℝ) - (s : ℝ) =
      (((s / max (max p.1 p.2) s) ^ 2 : ℝ≥0) : ℝ) * ((p.1 : ℝ) - (s : ℝ)) ∧
    ((psi s p).2 : ℝ) - (s : ℝ) =
      (((s / max (max p.1 p.2) s) ^ 2 : ℝ≥0) : ℝ) * ((p.2 : ℝ) - (s : ℝ)) := by
  set d := max (max p.1 p.2) s
  set lam : ℝ≥0 := (s / d) ^ 2
  have hsd : s / d ≤ 1 := div_le_one_of_le₀ (le_max_right _ _) zero_le
  have hlam1 : lam ≤ 1 := by
    simpa [lam] using pow_le_one₀ zero_le hsd
  constructor
  · change (((1 - lam) * s + lam * p.1 : ℝ≥0) : ℝ) - (s : ℝ) = (lam : ℝ) * ((p.1 : ℝ) - (s : ℝ))
    push_cast [NNReal.coe_sub hlam1]
    ring
  · change (((1 - lam) * s + lam * p.2 : ℝ≥0) : ℝ) - (s : ℝ) = (lam : ℝ) * ((p.2 : ℝ) - (s : ℝ))
    push_cast [NNReal.coe_sub hlam1]
    ring

private theorem psi_fst_gt {s N : ℝ≥0} {p : ℝ≥0 × ℝ≥0} (hs : N < s) (hp : N < p.1) :
    N < (psi s p).1 := by
  set d := max (max p.1 p.2) s
  set lam : ℝ≥0 := (s / d) ^ 2
  have hsd : s / d ≤ 1 := div_le_one_of_le₀ (le_max_right _ _) zero_le
  have hlam1 : lam ≤ 1 := by simpa [lam] using pow_le_one₀ zero_le hsd
  change (N : ℝ) < (((1 - lam) * s + lam * p.1 : ℝ≥0) : ℝ)
  push_cast [NNReal.coe_sub hlam1]
  have h1 : (N : ℝ) < (s : ℝ) := hs
  have h2 : (N : ℝ) < (p.1 : ℝ) := hp
  have hlam0 : (0 : ℝ) ≤ (lam : ℝ) := lam.coe_nonneg
  have hlam1' : (lam : ℝ) ≤ 1 := hlam1
  by_cases h0 : (lam : ℝ) = 0
  · rw [h0]; linarith
  · have hpos : (0 : ℝ) < (lam : ℝ) := lt_of_le_of_ne hlam0 (Ne.symm h0)
    nlinarith

private theorem psi_swap (s : ℝ≥0) (p : ℝ≥0 × ℝ≥0) :
    psi s (p.2, p.1) = ((psi s p).2, (psi s p).1) := by
  simp only [psi, max_comm p.2 p.1]

/-- First stage of the contraction: deforms the identity on `TwoEndedQuadrant` into `range pt`. -/
noncomputable def contractStage1Fun (z : I × TwoEndedQuadrant) : TwoEndedQuadrant :=
  if (z.1 : ℝ) = 0 then z.2
  else
    let s : ℝ≥0 := Real.toNNReal (1 / (z.1 : ℝ))
    match z.2 with
    | pt p => pt (psi s p)
    | colEnd => pt (s, s)
    | rowEnd => pt (s, s)

private theorem contractStage1_swap (t : I) (x : TwoEndedQuadrant) :
    contractStage1Fun (t, swap x) = swap (contractStage1Fun (t, x)) := by
  by_cases ht : (t : ℝ) = 0
  · simp [contractStage1Fun, ht]
  · cases x with
    | pt p =>
      simp only [contractStage1Fun, ht, ↓reduceIte]
      change pt (psi _ (p.2, p.1)) = pt ((psi _ p).2, (psi _ p).1)
      rw [psi_swap]
    | colEnd => simp only [contractStage1Fun, ht, ↓reduceIte]; rfl
    | rowEnd => simp only [contractStage1Fun, ht, ↓reduceIte]; rfl

private theorem continuousAt_contractStage1_colEnd_pos {t₀ : I} (ht₀ : (t₀ : ℝ) ≠ 0) :
    ContinuousAt contractStage1Fun (t₀, colEnd) := by
  have ht₀pos : 0 < (t₀ : ℝ) := lt_of_le_of_ne t₀.property.1 (Ne.symm ht₀)
  let s₀ : ℝ≥0 := Real.toNNReal (1 / (t₀ : ℝ))
  have hs₀_coe : (s₀ : ℝ) = 1 / (t₀ : ℝ) :=
    Real.coe_toNNReal _ (div_nonneg zero_le_one t₀.property.1)
  have hval : contractStage1Fun (t₀, colEnd) = pt (s₀, s₀) := by
    simp [contractStage1Fun, ht₀, s₀]
  rw [ContinuousAt, hval, ← isOpenEmbedding_pt.map_nhds_eq (s₀, s₀)]
  rw [nhds_prod_eq, (Metric.nhds_basis_ball.map pt).tendsto_right_iff]
  intro ε hε
  have hinv : ContinuousAt (fun t : I ↦ (1 : ℝ) / (t : ℝ)) t₀ :=
    continuousAt_const.div continuous_subtypeVal.continuousAt ht₀
  have h1 : ∀ᶠ t : I in 𝓝 t₀, |(1 : ℝ) / (t : ℝ) - (s₀ : ℝ)| < ε / 2 :=
    hinv.eventually (Metric.isOpen_ball.mem_nhds (by simp [hs₀_coe, half_pos hε]))
  have h2 : ∀ᶠ t : I in 𝓝 t₀, (1 : ℝ) / (t : ℝ) ≤ (s₀ : ℝ) + 1 :=
    (hinv.eventually ((isOpen_lt continuous_id continuous_const).mem_nhds
      (by simp [hs₀_coe] : (1 : ℝ) / (t₀ : ℝ) < (s₀ : ℝ) + 1))).mono fun _ h ↦ le_of_lt h
  have h3 : ∀ᶠ t : I in 𝓝 t₀, 0 < (t : ℝ) :=
    (isOpen_lt continuous_const continuous_subtypeVal).mem_nhds ht₀pos
  let S : ℝ := (s₀ : ℝ) + 1
  have hSpos : 0 < S := by positivity
  let M : ℝ≥0 := Real.toNNReal (max S (4 * S ^ 2 / ε))
  have hM_coe : (M : ℝ) = max S (4 * S ^ 2 / ε) :=
    Real.coe_toNNReal _ (le_trans hSpos.le (le_max_left _ _))
  have hM_nbhd : colNbhd M ∈ 𝓝 colEnd := (isOpen_colNbhd M).mem_nhds trivial
  filter_upwards [(h1.and (h2.and h3)).prod_mk hM_nbhd] with ⟨t, x⟩ ⟨⟨htε, htS, htpos⟩, hxM⟩
  have htne : (t : ℝ) ≠ 0 := htpos.ne'
  let s : ℝ≥0 := Real.toNNReal (1 / (t : ℝ))
  have hs_coe : (s : ℝ) = 1 / (t : ℝ) := Real.coe_toNNReal _ (div_nonneg zero_le_one t.property.1)
  cases x with
  | rowEnd => exact False.elim hxM
  | colEnd =>
    refine ⟨(s, s), ?_, by simp [contractStage1Fun, htne, s]⟩
    rw [Metric.mem_ball, Prod.dist_eq, max_self, NNReal.dist_eq, hs_coe]
    exact lt_trans htε (half_lt_self hε)
  | pt p =>
    refine ⟨psi s p, ?_, by simp [contractStage1Fun, htne, s]⟩
    have hm : (M : ℝ) < ((max p.1 p.2 : ℝ≥0) : ℝ) := by
      have hp1 : (M : ℝ) < (p.1 : ℝ) := hxM
      exact lt_of_lt_of_le hp1 (by exact_mod_cast le_max_left p.1 p.2)
    have hms : (s : ℝ) < ((max p.1 p.2 : ℝ≥0) : ℝ) := by
      have : S ≤ (M : ℝ) := hM_coe ▸ le_max_left _ _
      linarith
    have hM4 : 4 * S ^ 2 / ε ≤ (M : ℝ) := hM_coe ▸ le_max_right _ _
    have hmpos : (0 : ℝ) < ((max p.1 p.2 : ℝ≥0) : ℝ) := lt_trans (by positivity) hm
    have hmax_eq : max (max p.1 p.2) s = max p.1 p.2 := max_eq_left (le_of_lt hms)
    have hbound : ∀ a : ℝ≥0, a ≤ max p.1 p.2 →
        |(((s / max (max p.1 p.2) s) ^ 2 : ℝ≥0) : ℝ) * ((a : ℝ) - (s : ℝ))| < ε / 2 := by
      intro a ha
      rw [hmax_eq]
      have hlam_eq : (((s / max p.1 p.2) ^ 2 : ℝ≥0) : ℝ) =
          ((s : ℝ) / ((max p.1 p.2 : ℝ≥0) : ℝ)) ^ 2 := by push_cast; rfl
      rw [abs_mul, abs_of_nonneg (NNReal.coe_nonneg _), hlam_eq]
      have habs : |(a : ℝ) - (s : ℝ)| ≤ 2 * ((max p.1 p.2 : ℝ≥0) : ℝ) := by
        have ha' : (a : ℝ) ≤ ((max p.1 p.2 : ℝ≥0) : ℝ) := ha
        rw [abs_le]
        constructor <;> linarith [a.coe_nonneg, s.coe_nonneg]
      have hsq : ((s : ℝ) / ((max p.1 p.2 : ℝ≥0) : ℝ)) ^ 2 ≤
          (S / ((max p.1 p.2 : ℝ≥0) : ℝ)) ^ 2 :=
        pow_le_pow_left₀ (div_nonneg s.coe_nonneg hmpos.le)
          (div_le_div_of_nonneg_right (hs_coe ▸ htS) hmpos.le) 2
      calc ((s : ℝ) / ((max p.1 p.2 : ℝ≥0) : ℝ)) ^ 2 * |(a : ℝ) - (s : ℝ)|
          ≤ (S / ((max p.1 p.2 : ℝ≥0) : ℝ)) ^ 2 * (2 * ((max p.1 p.2 : ℝ≥0) : ℝ)) :=
            mul_le_mul hsq habs (abs_nonneg _) (by positivity)
        _ = 2 * S ^ 2 / ((max p.1 p.2 : ℝ≥0) : ℝ) := by field_simp
        _ < ε / 2 := by
          rw [div_lt_div_iff₀ hmpos two_pos]
          have h4 : 4 * S ^ 2 / ε < ((max p.1 p.2 : ℝ≥0) : ℝ) := lt_of_le_of_lt hM4 hm
          have h4' : 4 * S ^ 2 < ((max p.1 p.2 : ℝ≥0) : ℝ) * ε := (div_lt_iff₀ hε).mp h4
          linarith
    obtain ⟨hc1, hc2⟩ := psi_coord_sub (s := s) p
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    constructor
    · rw [NNReal.dist_eq]
      calc |((psi s p).1 : ℝ) - (s₀ : ℝ)|
          = |(((psi s p).1 : ℝ) - (s : ℝ)) + ((s : ℝ) - (s₀ : ℝ))| := by ring_nf
        _ ≤ |((psi s p).1 : ℝ) - (s : ℝ)| + |(s : ℝ) - (s₀ : ℝ)| := abs_add_le _ _
        _ < ε / 2 + ε / 2 := add_lt_add (hc1 ▸ hbound p.1 (le_max_left _ _)) (hs_coe ▸ htε)
        _ = ε := add_halves ε
    · rw [NNReal.dist_eq]
      calc |((psi s p).2 : ℝ) - (s₀ : ℝ)|
          = |(((psi s p).2 : ℝ) - (s : ℝ)) + ((s : ℝ) - (s₀ : ℝ))| := by ring_nf
        _ ≤ |((psi s p).2 : ℝ) - (s : ℝ)| + |(s : ℝ) - (s₀ : ℝ)| := abs_add_le _ _
        _ < ε / 2 + ε / 2 := add_lt_add (hc2 ▸ hbound p.2 (le_max_right _ _)) (hs_coe ▸ htε)
        _ = ε := add_halves ε

private theorem continuousAt_contractStage1_colEnd_zero {t : I} (ht : (t : ℝ) = 0) :
    ContinuousAt contractStage1Fun (t, colEnd) := by
  have hval : contractStage1Fun (t, colEnd) = colEnd := by simp [contractStage1Fun, ht]
  rw [ContinuousAt, hval, nhds_prod_eq, hasBasis_nhds_colEnd.tendsto_right_iff]
  intro N _
  have hpos : (0 : ℝ) < (N : ℝ) + 1 := by positivity
  have hU_t : ∀ᶠ s : I in 𝓝 t, (s : ℝ) < 1 / ((N : ℝ) + 1) :=
    (isOpen_lt continuous_subtypeVal continuous_const).mem_nhds
      (by change (t : ℝ) < 1 / ((N : ℝ) + 1); rw [ht]; exact div_pos one_pos hpos)
  have hU_x : ∀ᶠ y in 𝓝 colEnd, y ∈ colNbhd (N : ℝ≥0) := (isOpen_colNbhd _).mem_nhds trivial
  filter_upwards [hU_t.prod_mk hU_x] with ⟨s, y⟩ ⟨hsN, hyN⟩
  by_cases hs0 : (s : ℝ) = 0
  · simpa [contractStage1Fun, hs0] using hyN
  · have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
    let s' : ℝ≥0 := Real.toNNReal (1 / (s : ℝ))
    have hNs' : (N : ℝ≥0) < s' := by
      change (N : ℝ) < (Real.toNNReal (1 / (s : ℝ)) : ℝ)
      rw [Real.coe_toNNReal _ (div_nonneg zero_le_one s.property.1), lt_div_iff₀ hspos]
      have := (lt_div_iff₀ hpos).mp hsN
      linarith
    cases y with
    | rowEnd => exact False.elim hyN
    | colEnd => simpa [contractStage1Fun, hs0, s', colNbhd] using hNs'
    | pt q =>
      simp only [contractStage1Fun, hs0, colNbhd, mem_ofPred_eq, ↓reduceIte]
      exact psi_fst_gt hNs' hyN

private theorem continuous_contractStage1 : Continuous contractStage1Fun := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t, x⟩
  by_cases ht : (t : ℝ) = 0
  · cases x with
    | pt p =>
      let B : ℝ≥0 := max p.1 p.2 + 1
      have hBpos : (0 : ℝ) < (B : ℝ) := by exact_mod_cast lt_of_le_of_lt zero_le (lt_add_one _)
      have hU_t : ∀ᶠ s : I in 𝓝 t, (s : ℝ) < 1 / (B : ℝ) :=
        (isOpen_lt continuous_subtypeVal continuous_const).mem_nhds
          (by change (t : ℝ) < 1 / (B : ℝ); rw [ht]; exact div_pos one_pos hBpos)
      have hU_x : ∀ᶠ y in 𝓝 (pt p), y ∈ pt '' {q : ℝ≥0 × ℝ≥0 | max q.1 q.2 < B} :=
        (isOpenEmbedding_pt.isOpenMap _
          (isOpen_lt (continuous_fst.max continuous_snd) continuous_const)).mem_nhds
          ⟨p, lt_add_one (max p.1 p.2), rfl⟩
      refine continuous_snd.continuousAt.congr ?_
      rw [nhds_prod_eq]
      filter_upwards [hU_t.prod_mk hU_x] with ⟨s, y⟩ ⟨hsB, q, hqB, hqy⟩
      change pt q = y at hqy
      subst hqy
      by_cases hs0 : (s : ℝ) = 0
      · simp [contractStage1Fun, hs0]
      · have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
        let s' : ℝ≥0 := Real.toNNReal (1 / (s : ℝ))
        have hs'pos : 0 < s' := Real.toNNReal_pos.mpr (div_pos one_pos hspos)
        have hBs' : (B : ℝ) < (s' : ℝ) := by
          change (B : ℝ) < (Real.toNNReal (1 / (s : ℝ)) : ℝ)
          rw [Real.coe_toNNReal _ (div_nonneg zero_le_one s.property.1), lt_div_iff₀ hspos]
          have := (lt_div_iff₀ hBpos).mp hsB
          linarith
        have hle : max q.1 q.2 ≤ s' := le_of_lt (lt_trans hqB (by exact_mod_cast hBs'))
        simp only [contractStage1Fun, hs0, ↓reduceIte]
        exact (congrArg pt (psi_eq_self hs'pos hle)).symm
    | colEnd => exact continuousAt_contractStage1_colEnd_zero ht
    | rowEnd =>
      have h1 : ContinuousAt contractStage1Fun ((fun z : I × TwoEndedQuadrant ↦
          (z.1, swap z.2)) (t, rowEnd)) :=
        continuousAt_contractStage1_colEnd_zero ht
      have h2 : ContinuousAt (fun z : I × TwoEndedQuadrant ↦ (z.1, swap z.2)) (t, rowEnd) :=
        continuous_fst.continuousAt.prodMk
          (swap.continuous.continuousAt.comp continuous_snd.continuousAt)
      have hcomp : ContinuousAt (fun z : I × TwoEndedQuadrant ↦
          swap (contractStage1Fun (z.1, swap z.2))) (t, rowEnd) :=
        swap.continuous.continuousAt.comp
          (ContinuousAt.comp (g := contractStage1Fun)
            (f := fun z : I × TwoEndedQuadrant ↦ (z.1, swap z.2)) h1 h2)
      refine hcomp.congr (Eventually.of_forall fun ⟨s, y⟩ ↦ ?_)
      change swap (contractStage1Fun (s, swap y)) = contractStage1Fun (s, y)
      rw [contractStage1_swap]
      exact swapFun_involutive _
  · cases x with
    | pt p =>
      have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht)
      let g : I × (ℝ≥0 × ℝ≥0) → TwoEndedQuadrant := fun ⟨s, q⟩ ↦
        pt (psi (Real.toNNReal (1 / (s : ℝ))) q)
      have hpsi_cont : ContinuousAt (fun z : I × (ℝ≥0 × ℝ≥0) ↦
          psi (Real.toNNReal (1 / (z.1 : ℝ))) z.2) (t, p) := by
        have hs_cont : ContinuousAt (fun z : I × (ℝ≥0 × ℝ≥0) ↦
            Real.toNNReal (1 / (z.1 : ℝ))) (t, p) :=
          continuous_real_toNNReal.continuousAt.comp
            (continuousAt_const.div
              (continuous_subtypeVal.continuousAt.comp continuous_fst.continuousAt) ht)
        have hm_cont : ContinuousAt (fun z : I × (ℝ≥0 × ℝ≥0) ↦ max z.2.1 z.2.2) (t, p) :=
          (continuous_fst.comp continuous_snd).continuousAt.max
            (continuous_snd.comp continuous_snd).continuousAt
        have hd_cont : ContinuousAt (fun z : I × (ℝ≥0 × ℝ≥0) ↦
            max (max z.2.1 z.2.2) (Real.toNNReal (1 / (z.1 : ℝ)))) (t, p) :=
          hm_cont.max hs_cont
        have hd_ne : max (max p.1 p.2) (Real.toNNReal (1 / (t : ℝ))) ≠ 0 := by
          have : (0 : ℝ≥0) < Real.toNNReal (1 / (t : ℝ)) :=
            Real.toNNReal_pos.mpr (div_pos one_pos htpos)
          exact (lt_of_lt_of_le this (le_max_right _ _)).ne'
        have hlam_cont : ContinuousAt (fun z : I × (ℝ≥0 × ℝ≥0) ↦
            (Real.toNNReal (1 / (z.1 : ℝ)) /
              max (max z.2.1 z.2.2) (Real.toNNReal (1 / (z.1 : ℝ)))) ^ 2) (t, p) :=
          (hs_cont.div hd_cont hd_ne).pow 2
        refine ContinuousAt.prodMk ?_ ?_
        · exact ((continuousAt_const.sub hlam_cont).mul hs_cont).add
            (hlam_cont.mul (continuous_fst.comp continuous_snd).continuousAt)
        · exact ((continuousAt_const.sub hlam_cont).mul hs_cont).add
            (hlam_cont.mul (continuous_snd.comp continuous_snd).continuousAt)
      have hg_cont : ContinuousAt g (t, p) :=
        isOpenEmbedding_pt.continuous.continuousAt.comp hpsi_cont
      have hopenEmb : IsOpenEmbedding (fun z : I × (ℝ≥0 × ℝ≥0) ↦ (z.1, pt z.2)) :=
        IsOpenEmbedding.id.prodMap isOpenEmbedding_pt
      rw [ContinuousAt, ← hopenEmb.map_nhds_eq (t, p)]
      have hmem : {z : I × (ℝ≥0 × ℝ≥0) | 0 < (z.1 : ℝ)} ∈ 𝓝 (t, p) :=
        (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)).mem_nhds htpos
      have hEq : contractStage1Fun ∘ (fun z : I × (ℝ≥0 × ℝ≥0) ↦ (z.1, pt z.2)) =ᶠ[𝓝 (t, p)] g := by
        filter_upwards [hmem] with ⟨s, q⟩ hs
        have hs' : (s : ℝ) ≠ 0 := ne_of_gt hs
        simp [contractStage1Fun, hs', g]
      have hval : contractStage1Fun (t, pt p) = g (t, p) := by simp [contractStage1Fun, ht, g]
      rw [hval, Filter.tendsto_map'_iff]
      exact hg_cont.tendsto.congr' hEq.symm
    | colEnd => exact continuousAt_contractStage1_colEnd_pos ht
    | rowEnd =>
      have h1 : ContinuousAt contractStage1Fun ((fun z : I × TwoEndedQuadrant ↦
          (z.1, swap z.2)) (t, rowEnd)) :=
        continuousAt_contractStage1_colEnd_pos ht
      have h2 : ContinuousAt (fun z : I × TwoEndedQuadrant ↦ (z.1, swap z.2)) (t, rowEnd) :=
        continuous_fst.continuousAt.prodMk
          (swap.continuous.continuousAt.comp continuous_snd.continuousAt)
      have hcomp : ContinuousAt (fun z : I × TwoEndedQuadrant ↦
          swap (contractStage1Fun (z.1, swap z.2))) (t, rowEnd) :=
        swap.continuous.continuousAt.comp
          (ContinuousAt.comp (g := contractStage1Fun)
            (f := fun z : I × TwoEndedQuadrant ↦ (z.1, swap z.2)) h1 h2)
      refine hcomp.congr (Eventually.of_forall fun ⟨s, y⟩ ↦ ?_)
      change swap (contractStage1Fun (s, swap y)) = contractStage1Fun (s, y)
      rw [contractStage1_swap]
      exact swapFun_involutive _

/-- The two-ended quadrant is contractible. -/
theorem contractibleSpace : ContractibleSpace TwoEndedQuadrant := by
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨pt (0, 0), Nonempty.intro ?_⟩
  let f1 : C(TwoEndedQuadrant, TwoEndedQuadrant) :=
    ⟨fun x ↦ contractStage1Fun (1, x),
      continuous_contractStage1.comp (continuous_const.prodMk continuous_id)⟩
  let H1 : ContinuousMap.Homotopy (ContinuousMap.id TwoEndedQuadrant) f1 :=
    { toFun := contractStage1Fun
      continuous_toFun := continuous_contractStage1
      map_zero_left := fun x ↦ by simp [contractStage1Fun]
      map_one_left := fun x ↦ rfl }
  let g : TwoEndedQuadrant → ℝ≥0 × ℝ≥0 := fun x ↦
    match x with
    | pt p => psi 1 p
    | colEnd => (1, 1)
    | rowEnd => (1, 1)
  have hf1_eq : ∀ x, f1 x = pt (g x) := fun x ↦ by
    cases x <;> simp [f1, g, contractStage1Fun]
  have hg_cont : Continuous g := by
    have : Continuous (pt ∘ g) := by
      have hEq : pt ∘ g = f1 := funext fun x ↦ (hf1_eq x).symm
      rw [hEq]
      exact f1.continuous
    exact isOpenEmbedding_pt.isInducing.continuous_iff.mpr this
  let H2 : ContinuousMap.Homotopy f1 (ContinuousMap.const TwoEndedQuadrant (pt (0, 0))) :=
    { toFun := fun ⟨t, x⟩ ↦
        pt (Real.toNNReal ((1 - (t : ℝ)) * ((g x).1 : ℝ)),
            Real.toNNReal ((1 - (t : ℝ)) * ((g x).2 : ℝ)))
      continuous_toFun := by
        refine isOpenEmbedding_pt.continuous.comp (Continuous.prodMk ?_ ?_)
        · exact continuous_real_toNNReal.comp
            ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
              (continuous_subtypeVal.comp (continuous_fst.comp (hg_cont.comp continuous_snd))))
        · exact continuous_real_toNNReal.comp
            ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
              (continuous_subtypeVal.comp (continuous_snd.comp (hg_cont.comp continuous_snd))))
      map_zero_left := fun x ↦ by
        rw [hf1_eq x]
        apply congrArg pt
        ext <;> simp
      map_one_left := fun x ↦ by
        apply congrArg pt
        ext <;> simp }
  exact H1.trans H2

end TwoEndedQuadrant

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.SpineOfTwoEndedQuadrants
section _Consolidated_007

/-!
# Spine of two-ended quadrants

Copies `Q_k` (`k : ℕ`) of the two-ended quadrant `TwoEndedQuadrant`, with the origin of `Q_k`
attached to `1 / (k + 1)` on the unit interval `I = [0, 1]`, shrinking to `0`.

This space is embedded-arc connected and semi-Hausdorff, while failing local Hausdorffness (at `0`)
and unique sequential limits (in each `Q_k`).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped NNReal unitInterval

namespace TopologyByExample

/-- The spine of two-ended quadrants: the unit interval `I` with a copy of
`TwoEndedQuadrant \ {pt (0, 0)}` attached at each `1 / (k + 1)`. -/
inductive SpineOfQuadrants : Type
  /-- A point on the spine `I = [0, 1]`. -/
  | spine : I → SpineOfQuadrants
  /-- A non-origin point in the `k`-th attached copy of `TwoEndedQuadrant`. -/
  | branch : ℕ → {q : TwoEndedQuadrant // q ≠ TwoEndedQuadrant.pt (0, 0)} → SpineOfQuadrants

namespace SpineOfQuadrants

instance : Nonempty SpineOfQuadrants := ⟨spine 0⟩

/-- The attachment point `1 / (k + 1) ∈ I` of the `k`-th quadrant copy. -/
noncomputable def attachPt (k : ℕ) : I :=
  ⟨1 / ((k : ℝ) + 1), by positivity, by
    rw [div_le_one (by positivity)]
    linarith [Nat.cast_nonneg (α := ℝ) k]⟩

theorem attachPt_pos (k : ℕ) : 0 < (attachPt k : ℝ) := by
  change 0 < 1 / ((k : ℝ) + 1)
  positivity

theorem attachPt_injective : Function.Injective attachPt := by
  intro j k h
  have h1 : (1 : ℝ) / ((j : ℝ) + 1) = 1 / ((k : ℝ) + 1) := congrArg Subtype.val h
  have h2 : (j : ℝ) = (k : ℝ) := by
    have hj : (j : ℝ) + 1 ≠ 0 := by positivity
    have hk : (k : ℝ) + 1 ≠ 0 := by positivity
    rw [div_eq_div_iff hj hk] at h1
    linarith
  exact Nat.cast_injective h2

/-- Embedding of the `k`-th copy of `TwoEndedQuadrant` into `SpineOfQuadrants`, sending `pt (0, 0)`
to `spine (attachPt k)`. -/
noncomputable def embedQ (k : ℕ) (q : TwoEndedQuadrant) : SpineOfQuadrants := by
  classical
  exact if h : q = TwoEndedQuadrant.pt (0, 0) then spine (attachPt k)
  else branch k ⟨q, h⟩

theorem embedQ_origin (k : ℕ) : embedQ k (TwoEndedQuadrant.pt (0, 0)) = spine (attachPt k) := by
  classical
  simp [embedQ]

theorem embedQ_of_ne (k : ℕ) {q : TwoEndedQuadrant} (hq : q ≠ TwoEndedQuadrant.pt (0, 0)) :
    embedQ k q = branch k ⟨q, hq⟩ := by
  classical
  simp [embedQ, hq]

theorem embedQ_injective (k : ℕ) : Function.Injective (embedQ k) := by
  intro q₁ q₂ h
  by_cases h1 : q₁ = TwoEndedQuadrant.pt (0, 0) <;>
    by_cases h2 : q₂ = TwoEndedQuadrant.pt (0, 0)
  · exact h1.trans h2.symm
  · rw [h1, embedQ_origin, embedQ_of_ne k h2] at h; cases h
  · rw [embedQ_of_ne k h1, h2, embedQ_origin] at h; cases h
  · rw [embedQ_of_ne k h1, embedQ_of_ne k h2] at h
    injection h with _ hsub
    exact congrArg Subtype.val hsub

theorem embedQ_ne_of_ne_idx {j k : ℕ} (hjk : j ≠ k) (q₁ q₂ : TwoEndedQuadrant) :
    embedQ j q₁ ≠ embedQ k q₂ := by
  intro h
  by_cases h1 : q₁ = TwoEndedQuadrant.pt (0, 0) <;>
    by_cases h2 : q₂ = TwoEndedQuadrant.pt (0, 0)
  · rw [h1, h2, embedQ_origin, embedQ_origin] at h
    injection h with hat
    exact hjk (attachPt_injective hat)
  · rw [h1, embedQ_origin, embedQ_of_ne k h2] at h; cases h
  · rw [embedQ_of_ne j h1, h2, embedQ_origin] at h; cases h
  · rw [embedQ_of_ne j h1, embedQ_of_ne k h2] at h
    injection h with hEq _
    exact hjk hEq

/-- Projection onto the spine `I`, collapsing the `k`-th quadrant onto `attachPt k`. -/
noncomputable def proj : SpineOfQuadrants → I
  | spine t => t
  | branch k _ => attachPt k

theorem proj_embedQ (k : ℕ) (q : TwoEndedQuadrant) : proj (embedQ k q) = attachPt k := by
  by_cases h : q = TwoEndedQuadrant.pt (0, 0)
  · rw [h, embedQ_origin]; rfl
  · rw [embedQ_of_ne k h]; rfl

/-- Topology on `SpineOfQuadrants`: open traces on `I` and each `Q_k`, and every open neighbourhood
of `spine 0` contains `[0, ε)` and all `Q_k` with `attachPt k < ε` for some `ε > 0`. -/
instance : TopologicalSpace SpineOfQuadrants where
  IsOpen U :=
    IsOpen (spine ⁻¹' U) ∧
      (∀ k : ℕ, IsOpen (embedQ k ⁻¹' U)) ∧
      (spine 0 ∈ U → ∃ ε : ℝ, 0 < ε ∧
        (∀ t : I, (t : ℝ) < ε → spine t ∈ U) ∧
        (∀ k : ℕ, (attachPt k : ℝ) < ε → ∀ q : TwoEndedQuadrant, embedQ k q ∈ U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ,
    fun _ ↦ ⟨1, zero_lt_one, fun _ _ ↦ mem_univ _, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun k ↦ (hU.2.1 k).inter (hV.2.1 k), fun ⟨h0U, h0V⟩ ↦ ?_⟩
    obtain ⟨ε₁, hε₁, hs₁, hq₁⟩ := hU.2.2 h0U
    obtain ⟨ε₂, hε₂, hs₂, hq₂⟩ := hV.2.2 h0V
    refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂,
      fun t ht ↦ ⟨hs₁ t (lt_of_lt_of_le ht (min_le_left _ _)),
        hs₂ t (lt_of_lt_of_le ht (min_le_right _ _))⟩,
      fun k hk q ↦ ⟨hq₁ k (lt_of_lt_of_le hk (min_le_left _ _)) q,
        hq₂ k (lt_of_lt_of_le hk (min_le_right _ _)) q⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun k ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.1 k
    · rintro ⟨U, hUS, h0U⟩
      obtain ⟨ε, hε, hs, hq⟩ := (hS U hUS).2.2 h0U
      exact ⟨ε, hε, fun t ht ↦ ⟨U, hUS, hs t ht⟩, fun k hk q ↦ ⟨U, hUS, hq k hk q⟩⟩

theorem isOpen_iff {U : Set SpineOfQuadrants} :
    IsOpen U ↔
      IsOpen (spine ⁻¹' U) ∧
        (∀ k : ℕ, IsOpen (embedQ k ⁻¹' U)) ∧
        (spine 0 ∈ U → ∃ ε : ℝ, 0 < ε ∧
          (∀ t : I, (t : ℝ) < ε → spine t ∈ U) ∧
          (∀ k : ℕ, (attachPt k : ℝ) < ε → ∀ q : TwoEndedQuadrant, embedQ k q ∈ U)) :=
  Iff.rfl

/-- The projection `proj : SpineOfQuadrants → I` is continuous. -/
theorem continuous_proj : Continuous proj := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff]
  refine ⟨hU, fun k ↦ ?_, fun h0 ↦ ?_⟩
  · by_cases hk : attachPt k ∈ U
    · have heq : embedQ k ⁻¹' (proj ⁻¹' U) = univ := by
        ext q; simp [proj_embedQ, hk]
      rw [heq]; exact isOpen_univ
    · have heq : embedQ k ⁻¹' (proj ⁻¹' U) = ∅ := by
        ext q; simp [proj_embedQ, hk]
      rw [heq]; exact isOpen_empty
  · have h0U : (0 : I) ∈ U := h0
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 h0U
    refine ⟨ε, hε, fun t ht ↦ ?_, fun k hk q ↦ ?_⟩
    · change t ∈ U
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
        abs_of_nonneg t.property.1]
      exact ht
    · change proj (embedQ k q) ∈ U
      rw [proj_embedQ]
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
        abs_of_nonneg (attachPt k).property.1]
      exact hk

/-- The inclusion of the spine `I` is a closed embedding. -/
theorem isClosedEmbedding_spine : IsClosedEmbedding spine := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap ?_ (fun _ _ h ↦ by injection h) ?_
  · rw [continuous_def]
    exact fun U hU ↦ (isOpen_iff.mp hU).1
  · intro F hF
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun k ↦ ?_, fun h0 ↦ ?_⟩
    · have heq : spine ⁻¹' (spine '' F)ᶜ = Fᶜ := by
        rw [preimage_compl, preimage_image_eq _ (fun _ _ h ↦ by injection h)]
      rw [heq]
      exact hF.isOpen_compl
    · by_cases hk : attachPt k ∈ F
      · have heq : embedQ k ⁻¹' (spine '' F)ᶜ =
            ({TwoEndedQuadrant.pt (0, 0)} : Set TwoEndedQuadrant)ᶜ := by
          ext q
          by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
          · subst hq; simp [embedQ_origin, hk]
          · simp [embedQ_of_ne k hq, hq]
        rw [heq]
        exact isClosed_singleton.isOpen_compl
      · have heq : embedQ k ⁻¹' (spine '' F)ᶜ = univ := by
          ext q
          by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
          · subst hq; simp [embedQ_origin, hk]
          · simp [embedQ_of_ne k hq]
        rw [heq]
        exact isOpen_univ
    · have h0F : (0 : I) ∈ Fᶜ := fun h ↦ h0 ⟨0, h, rfl⟩
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hF.isOpen_compl 0 h0F
      refine ⟨ε, hε, fun t ht hmem ↦ ?_, fun k hk q hmem ↦ ?_⟩
      · obtain ⟨t', ht'F, hEq⟩ := hmem
        injection hEq with ht'
        rw [ht'] at ht'F
        have hdist : dist t 0 < ε := by
          rw [Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero, abs_of_nonneg t.property.1]
          exact ht
        exact hball hdist ht'F
      · obtain ⟨t', ht'F, hEq⟩ := hmem
        by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq
          rw [embedQ_origin] at hEq
          injection hEq with ht'
          subst ht'
          have hdist : dist (attachPt k) 0 < ε := by
            rw [Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
              abs_of_nonneg (attachPt k).property.1]
            exact hk
          exact hball hdist ht'F
        · rw [embedQ_of_ne k hq] at hEq
          cases hEq

/-- The inclusion `embedQ k` of each two-ended quadrant copy is a closed embedding. -/
theorem isClosedEmbedding_embedQ (k : ℕ) : IsClosedEmbedding (embedQ k) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap ?_ (embedQ_injective k) ?_
  · rw [continuous_def]
    exact fun U hU ↦ (isOpen_iff.mp hU).2.1 k
  · intro F hF
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun j ↦ ?_, fun _ ↦ ?_⟩
    · by_cases h0 : TwoEndedQuadrant.pt (0, 0) ∈ F
      · have heq : spine ⁻¹' (embedQ k '' F)ᶜ = ({attachPt k} : Set I)ᶜ := by
          ext t
          simp only [mem_preimage, mem_compl_iff, mem_image, mem_singleton_iff]
          constructor
          · intro h ht
            subst ht
            exact h ⟨TwoEndedQuadrant.pt (0, 0), h0, embedQ_origin k⟩
          · rintro ht ⟨q, hqF, hEq⟩
            by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
            · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'; exact ht hEq'.symm
            · rw [embedQ_of_ne k hq] at hEq; cases hEq
        rw [heq]
        exact isClosed_singleton.isOpen_compl
      · have heq : spine ⁻¹' (embedQ k '' F)ᶜ = univ := by
          ext t
          simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
          rintro ⟨q, hqF, hEq⟩
          by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
          · subst hq; exact h0 hqF
          · rw [embedQ_of_ne k hq] at hEq; cases hEq
        rw [heq]
        exact isOpen_univ
    · by_cases hjk : j = k
      · subst hjk
        have heq : embedQ j ⁻¹' (embedQ j '' F)ᶜ = Fᶜ := by
          rw [preimage_compl, preimage_image_eq _ (embedQ_injective j)]
        rw [heq]
        exact hF.isOpen_compl
      · have heq : embedQ j ⁻¹' (embedQ k '' F)ᶜ = univ := by
          ext q
          simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
          rintro ⟨q', _, hEq⟩
          exact embedQ_ne_of_ne_idx hjk q q' hEq.symm
        rw [heq]
        exact isOpen_univ
    · refine ⟨(attachPt k : ℝ), attachPt_pos k, fun t ht hmem ↦ ?_, fun j hj q hmem ↦ ?_⟩
      · obtain ⟨q, _, hEq⟩ := hmem
        by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'
          exact lt_irrefl _ (hEq' ▸ ht)
        · rw [embedQ_of_ne k hq] at hEq; cases hEq
      · obtain ⟨q', _, hEq⟩ := hmem
        have hjk : j ≠ k := fun h ↦ lt_irrefl _ (h ▸ hj)
        exact embedQ_ne_of_ne_idx hjk q q' hEq.symm

/-- Pushing forward an open subset of `TwoEndedQuadrant` not containing the origin gives an open
subset of `SpineOfQuadrants`. -/
theorem isOpen_embedQ_image_of_notMem {k : ℕ} {U : Set TwoEndedQuadrant}
    (hU : IsOpen U) (h0 : TwoEndedQuadrant.pt (0, 0) ∉ U) : IsOpen (embedQ k '' U) := by
  rw [isOpen_iff]
  refine ⟨?_, fun j ↦ ?_, ?_⟩
  · have heq : spine ⁻¹' (embedQ k '' U) = ∅ := by
      ext t
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
      rintro ⟨q, hqU, hEq⟩
      by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
      · subst hq; exact h0 hqU
      · rw [embedQ_of_ne k hq] at hEq; cases hEq
    rw [heq]
    exact isOpen_empty
  · by_cases hjk : j = k
    · subst hjk
      rw [preimage_image_eq _ (embedQ_injective j)]
      exact hU
    · have heq : embedQ j ⁻¹' (embedQ k '' U) = ∅ := by
        ext q
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨q', _, hEq⟩
        exact embedQ_ne_of_ne_idx hjk q q' hEq.symm
      rw [heq]
      exact isOpen_empty
  · rintro ⟨q, hqU, hEq⟩
    by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
    · subst hq; exact False.elim (h0 hqU)
    · rw [embedQ_of_ne k hq] at hEq; cases hEq

/-! ### Failure of unique sequential limits -/

/-- The spine of two-ended quadrants does not have unique sequential limits, as `Q_0` embeds into
it. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace SpineOfQuadrants := by
  intro h
  have hQ : UniqueSequentialLimitsSpace TwoEndedQuadrant := by
    refine ⟨fun {u a b} ha hb ↦ ?_⟩
    have ha' := ((isClosedEmbedding_embedQ 0).continuous.tendsto a).comp ha
    have hb' := ((isClosedEmbedding_embedQ 0).continuous.tendsto b).comp hb
    exact embedQ_injective 0 (h.eq_of_tendsto ha' hb')
  exact TwoEndedQuadrant.not_uniqueSequentialLimitsSpace hQ

/-! ### Failure of local Hausdorffness -/

/-- Every neighbourhood of `spine 0` contains a full copy `Q_k`, hence an inseparable pair, so the
space is not locally Hausdorff. -/
theorem not_locallyHausdorffSpace : ¬ LocallyHausdorffSpace SpineOfQuadrants := by
  intro h
  obtain ⟨S, hS_nhds, hS_t2⟩ := h.out (spine 0)
  obtain ⟨U, hUS, hUopen, h0U⟩ := mem_nhds_iff.mp hS_nhds
  obtain ⟨ε, hε, -, hq⟩ := (isOpen_iff.mp hUopen).2.2 h0U
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / ε)
  have hattach : (attachPt k : ℝ) < ε := by
    change 1 / ((k : ℝ) + 1) < ε
    rw [div_lt_iff₀ (by positivity)]
    have hk' : 1 < (k : ℝ) * ε := (div_lt_iff₀ hε).mp hk
    nlinarith
  have hQsub : ∀ q : TwoEndedQuadrant, embedQ k q ∈ S := fun q ↦ hUS (hq k hattach q)
  let c : S := ⟨embedQ k TwoEndedQuadrant.colEnd, hQsub _⟩
  let r : S := ⟨embedQ k TwoEndedQuadrant.rowEnd, hQsub _⟩
  have hne : c ≠ r := fun hEq ↦ by
    have h1 := embedQ_injective k (congrArg Subtype.val hEq)
    cases h1
  let : T2Space S := hS_t2
  obtain ⟨V₁, V₂, hV₁, hV₂, hcV₁, hrV₂, hdisj⟩ := t2_separation hne
  obtain ⟨W₁, hW₁, rfl⟩ := isOpen_induced_iff.mp hV₁
  obtain ⟨W₂, hW₂, rfl⟩ := isOpen_induced_iff.mp hV₂
  have hW₁' : IsOpen (embedQ k ⁻¹' W₁) := (isOpen_iff.mp hW₁).2.1 k
  have hW₂' : IsOpen (embedQ k ⁻¹' W₂) := (isOpen_iff.mp hW₂).2.1 k
  obtain ⟨N₁, hN₁⟩ := (TwoEndedQuadrant.isOpen_iff.mp hW₁').2.1 hcV₁
  obtain ⟨N₂, hN₂⟩ := (TwoEndedQuadrant.isOpen_iff.mp hW₂').2.2 hrV₂
  let p : ℝ≥0 × ℝ≥0 := (N₁ + 1, N₂ + 1)
  have hp1 : embedQ k (TwoEndedQuadrant.pt p) ∈ W₁ := hN₁ p (lt_add_one N₁)
  have hp2 : embedQ k (TwoEndedQuadrant.pt p) ∈ W₂ := hN₂ p (lt_add_one N₂)
  exact disjoint_left.mp hdisj
    (show (⟨embedQ k (TwoEndedQuadrant.pt p), hQsub _⟩ : S) ∈ Subtype.val ⁻¹' W₁ from hp1)
    (show (⟨embedQ k (TwoEndedQuadrant.pt p), hQsub _⟩ : S) ∈ Subtype.val ⁻¹' W₂ from hp2)

/-! ### Semi-Hausdorffness -/

/-- An open set around `spine (attachPt k)` built from an open neighbourhood `U` of `pt (0, 0)` in
`TwoEndedQuadrant` and a small open interval around `attachPt k` avoiding `0` and all other
`attachPt j`. -/
private theorem exists_open_around_origin (k : ℕ) {U : Set TwoEndedQuadrant}
    (hU : IsOpen U) (h0 : TwoEndedQuadrant.pt (0, 0) ∈ U) :
    ∃ W : Set SpineOfQuadrants, IsOpen W ∧ spine (attachPt k) ∈ W ∧
      embedQ k ⁻¹' W = U ∧ ∀ x ∈ W, proj x = attachPt k → x ∈ embedQ k '' U := by
  let δ : ℝ := 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2))
  have hδpos : 0 < δ := by positivity
  let J : Set I := {t : I | |(t : ℝ) - (attachPt k : ℝ)| < δ}
  have hJopen : IsOpen J :=
    isOpen_lt (continuous_abs.comp (continuous_subtypeVal.sub continuous_const)) continuous_const
  have hJ_mem : attachPt k ∈ J := by simp [J, hδpos]
  have hJ_not_zero : (0 : I) ∉ J := by
    simp only [J, mem_ofPred_eq, Set.Icc.coe_zero, zero_sub, abs_neg,
      abs_of_pos (attachPt_pos k), not_lt]
    change 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤ 1 / ((k : ℝ) + 1)
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [Nat.cast_nonneg (α := ℝ) k]
  have hJ_only_k : ∀ j : ℕ, attachPt j ∈ J → j = k := by
    intro j hj
    by_contra hne
    have hdiff : δ ≤ |(attachPt j : ℝ) - (attachPt k : ℝ)| := by
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have hle : (j : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hlt
        have hpos : 0 < (attachPt j : ℝ) - (attachPt k : ℝ) := by
          change 0 < 1 / ((j : ℝ) + 1) - 1 / ((k : ℝ) + 1)
          rw [sub_pos, div_lt_div_iff₀ (by positivity) (by positivity)]
          linarith
        rw [abs_of_pos hpos]
        change 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤ 1 / ((j : ℝ) + 1) - 1 / ((k : ℝ) + 1)
        have hsub : 1 / ((j : ℝ) + 1) - 1 / ((k : ℝ) + 1) =
            ((k : ℝ) - (j : ℝ)) / (((j : ℝ) + 1) * ((k : ℝ) + 1)) := by
          field_simp; ring
        rw [hsub, div_le_div_iff₀ (by positivity) (by positivity)]
        have hk1 : (1 : ℝ) ≤ (k : ℝ) - (j : ℝ) := by linarith
        have hj0 : (0 : ℝ) ≤ (j : ℝ) := Nat.cast_nonneg j
        have hk0 : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
        have hjk : (j : ℝ) + 1 ≤ (k : ℝ) + 2 := by linarith
        have h1 : ((j : ℝ) + 1) * ((k : ℝ) + 1) ≤ (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          nlinarith
        have h2 : 2 * ((k : ℝ) + 1) * ((k : ℝ) + 2) ≤
            ((k : ℝ) - (j : ℝ)) * (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          exact le_mul_of_one_le_left (by positivity) hk1
        linarith
      · have hle : (k : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast hgt
        have hpos : 0 < (attachPt k : ℝ) - (attachPt j : ℝ) := by
          change 0 < 1 / ((k : ℝ) + 1) - 1 / ((j : ℝ) + 1)
          rw [sub_pos, div_lt_div_iff₀ (by positivity) (by positivity)]
          linarith
        rw [abs_sub_comm, abs_of_pos hpos]
        change 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤ 1 / ((k : ℝ) + 1) - 1 / ((j : ℝ) + 1)
        have h1 : 1 / ((j : ℝ) + 1) ≤ 1 / ((k : ℝ) + 2) := by
          rw [div_le_div_iff₀ (by positivity) (by positivity)]
          linarith
        have h2 : 1 / ((k : ℝ) + 1) - 1 / ((k : ℝ) + 2) =
            1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          field_simp; ring
        have h3 : 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤
            1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          rw [div_le_div_iff₀ (by positivity) (by positivity)]
          nlinarith [Nat.cast_nonneg (α := ℝ) k]
        linarith
    exact not_lt_of_ge hdiff hj
  let W : Set SpineOfQuadrants := (embedQ k '' U) ∪ (spine '' J)
  refine ⟨W, ?_, Or.inr ⟨attachPt k, hJ_mem, rfl⟩, ?_, ?_⟩
  · rw [isOpen_iff]
    refine ⟨?_, fun j ↦ ?_, ?_⟩
    · have heq : spine ⁻¹' W = J := by
        ext t
        simp only [W, mem_preimage, mem_union, mem_image]
        constructor
        · rintro (⟨q, hqU, hEq⟩ | ⟨t', ht'J, hEq⟩)
          · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
            · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'; exact hEq' ▸ hJ_mem
            · rw [embedQ_of_ne k hq] at hEq; cases hEq
          · injection hEq with hEq'; exact hEq' ▸ ht'J
        · intro ht; exact Or.inr ⟨t, ht, rfl⟩
      rw [heq]; exact hJopen
    · by_cases hjk : j = k
      · subst hjk
        have heq : embedQ j ⁻¹' W = U := by
          ext q
          simp only [W, mem_preimage, mem_union, mem_image]
          constructor
          · rintro (⟨q', hq'U, hEq⟩ | ⟨t, _, hEq⟩)
            · exact embedQ_injective j hEq ▸ hq'U
            · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
              · subst hq; exact h0
              · rw [embedQ_of_ne j hq] at hEq; cases hEq
          · intro hqU; exact Or.inl ⟨q, hqU, rfl⟩
        rw [heq]; exact hU
      · have heq : embedQ j ⁻¹' W = ∅ := by
          ext q
          simp only [W, mem_preimage, mem_union, mem_image, mem_empty_iff_false, iff_false]
          rintro (⟨q', _, hEq⟩ | ⟨t, htJ, hEq⟩)
          · exact embedQ_ne_of_ne_idx hjk q q' hEq.symm
          · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
            · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'
              exact hjk (hJ_only_k j (hEq' ▸ htJ))
            · rw [embedQ_of_ne j hq] at hEq; cases hEq
        rw [heq]; exact isOpen_empty
    · rintro (⟨q, _, hEq⟩ | ⟨t, htJ, hEq⟩)
      · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'
          exact absurd (congrArg Subtype.val hEq') (attachPt_pos k).ne'
        · rw [embedQ_of_ne k hq] at hEq; cases hEq
      · injection hEq with hEq'; exact False.elim (hJ_not_zero (hEq' ▸ htJ))
  · ext q
    simp only [W, mem_preimage, mem_union, mem_image]
    constructor
    · rintro (⟨q', hq'U, hEq⟩ | ⟨t, _, hEq⟩)
      · exact embedQ_injective k hEq ▸ hq'U
      · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq; exact h0
        · rw [embedQ_of_ne k hq] at hEq; cases hEq
    · intro hqU; exact Or.inl ⟨q, hqU, rfl⟩
  · rintro x (hxU | ⟨t, _, rfl⟩) hproj
    · exact hxU
    · change t = attachPt k at hproj
      rw [hproj]
      exact ⟨TwoEndedQuadrant.pt (0, 0), h0, embedQ_origin k⟩

/-- Regular open separation from two disjoint open neighbourhoods. -/
private theorem exists_regularOpen_of_disjoint {x y : SpineOfQuadrants}
    {U V : Set SpineOfQuadrants} (hU : IsOpen U) (hV : IsOpen V) (hx : x ∈ U) (hy : y ∈ V)
    (hd : Disjoint U V) :
    ∃ W : Set SpineOfQuadrants, IsRegularOpen W ∧ x ∈ W ∧ y ∉ W := by
  refine ⟨interior (closure U), isRegularOpen_interior_closure U,
    interior_maximal subset_closure hU hx, fun hy' ↦ ?_⟩
  obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.mp (interior_subset hy') V hV hy
  exact disjoint_left.mp hd hzU hzV

/-- `embedQ k '' colNbhd 1` is regular open in `SpineOfQuadrants`. -/
private theorem isRegularOpen_embedQ_colNbhd (k : ℕ) :
    IsRegularOpen (embedQ k '' TwoEndedQuadrant.colNbhd 1) := by
  have hnot0 : TwoEndedQuadrant.pt (0, 0) ∉ TwoEndedQuadrant.colNbhd 1 := by
    change ¬ ((1 : ℝ≥0) < 0); exact not_lt_of_ge zero_le
  have hopen : IsOpen (embedQ k '' TwoEndedQuadrant.colNbhd 1) :=
    isOpen_embedQ_image_of_notMem (TwoEndedQuadrant.isOpen_colNbhd 1) hnot0
  rw [isRegularOpen_iff]
  refine subset_antisymm ?_ (interior_maximal subset_closure hopen)
  have hcl : closure (embedQ k '' TwoEndedQuadrant.colNbhd 1) ⊆
      embedQ k '' closure (TwoEndedQuadrant.colNbhd 1) :=
    closure_minimal (image_mono subset_closure)
      ((isClosedEmbedding_embedQ k).isClosedMap _ isClosed_closure)
  intro x hx
  obtain ⟨q, hqcl, rfl⟩ := hcl (interior_subset hx)
  have hpre_open :
      IsOpen (embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.colNbhd 1))) :=
    (isOpen_iff.mp isOpen_interior).2.1 k
  have hpre_sub : embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.colNbhd 1)) ⊆
      closure (TwoEndedQuadrant.colNbhd 1) := by
    intro q' hq'
    obtain ⟨q'', hq''cl, hEq⟩ := hcl (interior_subset hq')
    exact embedQ_injective k hEq ▸ hq''cl
  have hq_int : q ∈ interior (closure (TwoEndedQuadrant.colNbhd 1)) :=
    interior_maximal hpre_sub hpre_open hx
  have hreg : interior (closure (TwoEndedQuadrant.colNbhd 1)) = TwoEndedQuadrant.colNbhd 1 :=
    isRegularOpen_iff.mp (TwoEndedQuadrant.isRegularOpen_colNbhd zero_lt_one)
  exact ⟨q, hreg ▸ hq_int, rfl⟩

/-- `embedQ k '' rowNbhd 1` is regular open in `SpineOfQuadrants`. -/
private theorem isRegularOpen_embedQ_rowNbhd (k : ℕ) :
    IsRegularOpen (embedQ k '' TwoEndedQuadrant.rowNbhd 1) := by
  have hnot0 : TwoEndedQuadrant.pt (0, 0) ∉ TwoEndedQuadrant.rowNbhd 1 := by
    change ¬ ((1 : ℝ≥0) < 0); exact not_lt_of_ge zero_le
  have hopen : IsOpen (embedQ k '' TwoEndedQuadrant.rowNbhd 1) :=
    isOpen_embedQ_image_of_notMem (TwoEndedQuadrant.isOpen_rowNbhd 1) hnot0
  rw [isRegularOpen_iff]
  refine subset_antisymm ?_ (interior_maximal subset_closure hopen)
  have hcl : closure (embedQ k '' TwoEndedQuadrant.rowNbhd 1) ⊆
      embedQ k '' closure (TwoEndedQuadrant.rowNbhd 1) :=
    closure_minimal (image_mono subset_closure)
      ((isClosedEmbedding_embedQ k).isClosedMap _ isClosed_closure)
  intro x hx
  obtain ⟨q, hqcl, rfl⟩ := hcl (interior_subset hx)
  have hpre_open :
      IsOpen (embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.rowNbhd 1))) :=
    (isOpen_iff.mp isOpen_interior).2.1 k
  have hpre_sub : embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.rowNbhd 1)) ⊆
      closure (TwoEndedQuadrant.rowNbhd 1) := by
    intro q' hq'
    obtain ⟨q'', hq''cl, hEq⟩ := hcl (interior_subset hq')
    exact embedQ_injective k hEq ▸ hq''cl
  have hq_int : q ∈ interior (closure (TwoEndedQuadrant.rowNbhd 1)) :=
    interior_maximal hpre_sub hpre_open hx
  have hreg_row : IsRegularOpen (TwoEndedQuadrant.rowNbhd 1) := by
    have heq :
        TwoEndedQuadrant.rowNbhd 1 = TwoEndedQuadrant.swap ⁻¹' TwoEndedQuadrant.colNbhd 1 := by
      ext z; cases z <;> rfl
    rw [heq, isRegularOpen_iff, ← TwoEndedQuadrant.swap.preimage_closure,
      ← TwoEndedQuadrant.swap.preimage_interior,
      isRegularOpen_iff.mp (TwoEndedQuadrant.isRegularOpen_colNbhd zero_lt_one)]
  exact ⟨q, isRegularOpen_iff.mp hreg_row ▸ hq_int, rfl⟩

/-- The spine of two-ended quadrants is semi-Hausdorff. -/
theorem semiHausdorffSpace : SemiHausdorffSpace SpineOfQuadrants := by
  constructor
  intro x y hxy
  by_cases hproj : proj x ≠ proj y
  · obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hproj
    exact exists_regularOpen_of_disjoint (hU.preimage continuous_proj) (hV.preimage continuous_proj)
      hxU hyV (hUV.preimage proj)
  · push Not at hproj
    -- Both `x` and `y` lie in the same copy `embedQ k`.
    have hsame : ∃ k q₁ q₂, x = embedQ k q₁ ∧ y = embedQ k q₂ := by
      cases x with
      | spine s =>
        cases y with
        | spine t => exact absurd (congrArg spine hproj) hxy
        | branch k q =>
          have hs : s = attachPt k := hproj
          exact ⟨k, TwoEndedQuadrant.pt (0, 0), q.val, by rw [hs, embedQ_origin],
            (embedQ_of_ne k q.property).symm⟩
      | branch k q =>
        cases y with
        | spine t =>
          have ht : attachPt k = t := hproj
          exact ⟨k, q.val, TwoEndedQuadrant.pt (0, 0), (embedQ_of_ne k q.property).symm,
            by rw [← ht, embedQ_origin]⟩
        | branch j r =>
          have hkj : k = j := attachPt_injective hproj
          subst hkj
          exact ⟨k, q.val, r.val, (embedQ_of_ne k q.property).symm,
            (embedQ_of_ne k r.property).symm⟩
    obtain ⟨k, q₁, q₂, rfl, rfl⟩ := hsame
    have hq12 : q₁ ≠ q₂ := fun h ↦ hxy (congrArg (embedQ k) h)
    have hsep_of_t2 : ∀ U V : Set TwoEndedQuadrant, IsOpen U → IsOpen V →
        q₁ ∈ U → q₂ ∈ V → Disjoint U V →
        ∃ W : Set SpineOfQuadrants, IsRegularOpen W ∧ embedQ k q₁ ∈ W ∧ embedQ k q₂ ∉ W := by
      intro U V hU hV hq₁ hq₂ hUV
      by_cases h0U : TwoEndedQuadrant.pt (0, 0) ∈ U
      · have h0V : TwoEndedQuadrant.pt (0, 0) ∉ V := fun h ↦ disjoint_left.mp hUV h0U h
        obtain ⟨W, hWopen, _, hWpre, hWproj⟩ := exists_open_around_origin k hU h0U
        have hVopen : IsOpen (embedQ k '' V) := isOpen_embedQ_image_of_notMem hV h0V
        have hdisj : Disjoint W (embedQ k '' V) := by
          rw [Set.disjoint_iff]
          rintro z ⟨hzW, q, hqV, rfl⟩
          exact disjoint_left.mp hUV (hWpre ▸ hzW) hqV
        have hq₁W : embedQ k q₁ ∈ W := by rw [← mem_preimage, hWpre]; exact hq₁
        exact exists_regularOpen_of_disjoint hWopen hVopen hq₁W ⟨q₂, hq₂, rfl⟩ hdisj
      · by_cases h0V : TwoEndedQuadrant.pt (0, 0) ∈ V
        · obtain ⟨W, hWopen, _, hWpre, _⟩ := exists_open_around_origin k hV h0V
          have hUopen : IsOpen (embedQ k '' U) := isOpen_embedQ_image_of_notMem hU h0U
          have hdisj : Disjoint (embedQ k '' U) W := by
            rw [Set.disjoint_iff]
            rintro z ⟨⟨q, hqU, rfl⟩, hzW⟩
            exact disjoint_left.mp hUV hqU (hWpre ▸ hzW)
          have hq₂W : embedQ k q₂ ∈ W := by rw [← mem_preimage, hWpre]; exact hq₂
          exact exists_regularOpen_of_disjoint hUopen hWopen ⟨q₁, hq₁, rfl⟩ hq₂W hdisj
        · exact exists_regularOpen_of_disjoint (isOpen_embedQ_image_of_notMem hU h0U)
            (isOpen_embedQ_image_of_notMem hV h0V) ⟨q₁, hq₁, rfl⟩ ⟨q₂, hq₂, rfl⟩
            (disjoint_image_of_injective (embedQ_injective k) hUV)
    cases q₁ with
    | pt p =>
      obtain ⟨U, V, hU, hV, hpU, hqV, hUV⟩ := TwoEndedQuadrant.t2_separation_pt p hq12
      exact hsep_of_t2 U V hU hV hpU hqV hUV
    | colEnd =>
      cases q₂ with
      | pt p =>
        obtain ⟨U, V, hU, hV, hpU, hcV, hUV⟩ := TwoEndedQuadrant.t2_separation_pt p hq12.symm
        exact hsep_of_t2 V U hV hU hcV hpU hUV.symm
      | colEnd => exact absurd rfl hq12
      | rowEnd =>
        refine ⟨embedQ k '' TwoEndedQuadrant.colNbhd 1, isRegularOpen_embedQ_colNbhd k,
          ⟨TwoEndedQuadrant.colEnd, trivial, rfl⟩, ?_⟩
        rintro ⟨q, hq, hEq⟩
        have := embedQ_injective k hEq
        subst this
        exact False.elim hq
    | rowEnd =>
      cases q₂ with
      | pt p =>
        obtain ⟨U, V, hU, hV, hpU, hrV, hUV⟩ := TwoEndedQuadrant.t2_separation_pt p hq12.symm
        exact hsep_of_t2 V U hV hU hrV hpU hUV.symm
      | rowEnd => exact absurd rfl hq12
      | colEnd =>
        refine ⟨embedQ k '' TwoEndedQuadrant.rowNbhd 1, isRegularOpen_embedQ_rowNbhd k,
          ⟨TwoEndedQuadrant.rowEnd, trivial, rfl⟩, ?_⟩
        rintro ⟨q, hq, hEq⟩
        have := embedQ_injective k hEq
        subst this
        exact False.elim hq

/-! ### Embedded-arc connectedness -/

/-- Concatenating two closed-embedded paths that meet only at the shared endpoint yields a
closed-embedded path. -/
private theorem isClosedEmbedding_trans {X : Type*} [TopologicalSpace X] {a b c : X}
    {γ₁ : Path a b} {γ₂ : Path b c}
    (h₁ : IsClosedEmbedding γ₁) (h₂ : IsClosedEmbedding γ₂)
    (hmeet : ∀ s t : I, γ₁ s = γ₂ t → s = 1 ∧ t = 0) :
    IsClosedEmbedding (γ₁.trans γ₂) := by
  have hinj : Function.Injective (γ₁.trans γ₂) := by
    intro s t hst
    by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      have hEq := h₁.injective hst
      exact Subtype.ext (by
        have := congrArg Subtype.val hEq
        dsimp at this
        linarith)
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      obtain ⟨hs1, ht0⟩ := hmeet _ _ hst
      have h1 : 2 * (s : ℝ) = 1 := congrArg Subtype.val hs1
      have h2 : 2 * (t : ℝ) - 1 = 0 := congrArg Subtype.val ht0
      exact Subtype.ext (by linarith)
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      obtain ⟨ht1, hs0⟩ := hmeet _ _ hst.symm
      have h1 : 2 * (t : ℝ) = 1 := congrArg Subtype.val ht1
      have h2 : 2 * (s : ℝ) - 1 = 0 := congrArg Subtype.val hs0
      exact Subtype.ext (by linarith)
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      have hEq := h₂.injective hst
      exact Subtype.ext (by
        have := congrArg Subtype.val hEq
        dsimp at this
        linarith)
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap (γ₁.trans γ₂).continuous hinj ?_
  intro F hF
  let F₁ : Set I := F ∩ {t : I | (t : ℝ) ≤ 1 / 2}
  let F₂ : Set I := F ∩ {t : I | 1 / 2 ≤ (t : ℝ)}
  have hF_eq : F = F₁ ∪ F₂ := by
    ext t
    simp only [F₁, F₂, mem_union, mem_inter_iff, mem_ofPred_eq]
    constructor
    · intro ht
      rcases le_total (t : ℝ) (1 / 2) with h | h
      · exact Or.inl ⟨ht, h⟩
      · exact Or.inr ⟨ht, h⟩
    · rintro (⟨ht, _⟩ | ⟨ht, _⟩) <;> exact ht
  have hF₁_comp : IsCompact F₁ :=
    (hF.inter (isClosed_le continuous_subtypeVal continuous_const)).isCompact
  have hF₂_comp : IsCompact F₂ :=
    (hF.inter (isClosed_le continuous_const continuous_subtypeVal)).isCompact
  let φ₁ : I → I := fun t ↦ ⟨min 1 (2 * (t : ℝ)), le_min zero_le_one (by linarith [t.property.1]),
    min_le_left _ _⟩
  let φ₂ : I → I := fun t ↦ ⟨max 0 (2 * (t : ℝ) - 1), le_max_left _ _,
    max_le zero_le_one (by linarith [t.property.2])⟩
  have hφ₁_cont : Continuous φ₁ :=
    (continuous_const.min (continuous_const.mul continuous_subtypeVal)).subtype_mk _
  have hφ₂_cont : Continuous φ₂ :=
    (continuous_const.max
      ((continuous_const.mul continuous_subtypeVal).sub continuous_const)).subtype_mk _
  have himg₁ : (γ₁.trans γ₂) '' F₁ = γ₁ '' (φ₁ '' F₁) := by
    ext x
    simp only [mem_image]
    constructor
    · rintro ⟨t, ⟨htF, htle⟩, rfl⟩
      have htle' : (t : ℝ) ≤ 1 / 2 := htle
      refine ⟨φ₁ t, ⟨t, ⟨htF, htle⟩, rfl⟩, ?_⟩
      simp only [Path.trans_apply, htle', ↓reduceDIte]
      congr 1
      exact Subtype.ext (by dsimp [φ₁]; exact min_eq_right (by linarith))
    · rintro ⟨_, ⟨t, ⟨htF, htle⟩, rfl⟩, rfl⟩
      have htle' : (t : ℝ) ≤ 1 / 2 := htle
      refine ⟨t, ⟨htF, htle⟩, ?_⟩
      simp only [Path.trans_apply, htle', ↓reduceDIte]
      congr 1
      exact Subtype.ext (by dsimp [φ₁]; exact (min_eq_right (by linarith)).symm)
  have himg₂ : (γ₁.trans γ₂) '' F₂ = γ₂ '' (φ₂ '' F₂) := by
    ext x
    simp only [mem_image]
    constructor
    · rintro ⟨t, ⟨htF, htge⟩, rfl⟩
      refine ⟨φ₂ t, ⟨t, ⟨htF, htge⟩, rfl⟩, ?_⟩
      by_cases hlt : (t : ℝ) ≤ 1 / 2
      · have hhalf : (t : ℝ) = 1 / 2 := le_antisymm hlt htge
        simp only [Path.trans_apply, hlt, ↓reduceDIte]
        have h1 : (⟨2 * (t : ℝ), by linarith [t.property.1], by linarith⟩ : I) = 1 :=
          Subtype.ext (by dsimp; linarith)
        have h2 : φ₂ t = 0 := Subtype.ext (by dsimp [φ₂]; rw [hhalf]; norm_num)
        rw [h1, h2, γ₁.target, γ₂.source]
      · simp only [Path.trans_apply, hlt, ↓reduceDIte]
        congr 1
        exact Subtype.ext (by dsimp [φ₂]; exact max_eq_right (by linarith))
    · rintro ⟨_, ⟨t, ⟨htF, htge⟩, rfl⟩, rfl⟩
      refine ⟨t, ⟨htF, htge⟩, ?_⟩
      by_cases hlt : (t : ℝ) ≤ 1 / 2
      · have hhalf : (t : ℝ) = 1 / 2 := le_antisymm hlt htge
        simp only [Path.trans_apply, hlt, ↓reduceDIte]
        have h1 : (⟨2 * (t : ℝ), by linarith [t.property.1], by linarith⟩ : I) = 1 :=
          Subtype.ext (by dsimp; linarith)
        have h2 : φ₂ t = 0 := Subtype.ext (by dsimp [φ₂]; rw [hhalf]; norm_num)
        rw [h1, h2, γ₁.target, γ₂.source]
      · simp only [Path.trans_apply, hlt, ↓reduceDIte]
        congr 1
        exact Subtype.ext (by dsimp [φ₂]; exact (max_eq_right (by linarith)).symm)
  rw [hF_eq, image_union, himg₁, himg₂]
  exact (h₁.isClosedMap _ (hF₁_comp.image hφ₁_cont).isClosed).union
    (h₂.isClosedMap _ (hF₂_comp.image hφ₂_cont).isClosed)

/-- Reversing a closed-embedded path yields a closed-embedded path. -/
private theorem isClosedEmbedding_symm {X : Type*} [TopologicalSpace X] {a b : X}
    {γ : Path a b} (hγ : IsClosedEmbedding γ) : IsClosedEmbedding γ.symm := by
  have hcont : Continuous (unitInterval.symm : I → I) :=
    (continuous_const.sub continuous_subtypeVal).subtype_mk _
  let e : I ≃ₜ I :=
    { toFun := unitInterval.symm
      invFun := unitInterval.symm
      left_inv := unitInterval.symm_symm
      right_inv := unitInterval.symm_symm
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : (γ.symm : I → X) = (γ : I → X) ∘ e := rfl
  rw [heq]
  exact hγ.comp e.isClosedEmbedding

/-- Closed-embedded path in `TwoEndedQuadrant` from `colEnd` to `pt (0, 0)` along the horizontal
axis. -/
private theorem exists_closedArc_colEnd_origin_Q :
    ∃ γ : Path TwoEndedQuadrant.colEnd (TwoEndedQuadrant.pt (0, 0)), IsClosedEmbedding γ := by
  let f : I → TwoEndedQuadrant := fun t ↦
    if (t : ℝ) = 0 then TwoEndedQuadrant.colEnd
    else TwoEndedQuadrant.pt (Real.toNNReal ((1 - (t : ℝ)) / (t : ℝ)), 0)
  have hf0 : f 0 = TwoEndedQuadrant.colEnd := by simp [f]
  have hf1 : f 1 = TwoEndedQuadrant.pt (0, 0) := by simp [f]
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht0 : (t : ℝ) = 0
    · have hft : f t = TwoEndedQuadrant.colEnd := by simp only [f, ht0, ↓reduceIte]
      rw [ContinuousAt, hft, TwoEndedQuadrant.hasBasis_nhds_colEnd.tendsto_right_iff]
      intro N _
      have hpos : (0 : ℝ) < (N : ℝ) + 2 := by positivity
      let δ : ℝ := 1 / ((N : ℝ) + 2)
      have hopen : IsOpen {s : I | (s : ℝ) < δ} := isOpen_lt continuous_subtypeVal continuous_const
      filter_upwards [hopen.mem_nhds (by change (t : ℝ) < δ; rw [ht0]; exact div_pos one_pos hpos)]
        with s hs
      have hs' : (s : ℝ) < δ := hs
      by_cases hs0 : (s : ℝ) = 0
      · simp only [f, hs0, ↓reduceIte]; trivial
      · simp only [f, hs0, ↓reduceIte, TwoEndedQuadrant.colNbhd, mem_ofPred_eq]
        have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
        change (N : ℝ) < (Real.toNNReal ((1 - (s : ℝ)) / (s : ℝ)) : ℝ)
        rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr s.property.2) hspos.le),
          lt_div_iff₀ hspos]
        have h1 : ((N : ℝ) + 2) * (s : ℝ) < ((N : ℝ) + 2) * δ :=
          mul_lt_mul_of_pos_left hs' hpos
        have h2 : ((N : ℝ) + 2) * δ = 1 := by dsimp [δ]; field_simp
        linarith
    · let g : I → TwoEndedQuadrant := fun s ↦
        TwoEndedQuadrant.pt (Real.toNNReal ((1 - (s : ℝ)) / (s : ℝ)), 0)
      have hg_cont : ContinuousAt g t := by
        refine TwoEndedQuadrant.isOpenEmbedding_pt.continuous.continuousAt.comp ?_
        refine ContinuousAt.prodMk ?_ continuousAt_const
        exact continuous_real_toNNReal.continuousAt.comp
          ((continuousAt_const.sub continuous_subtypeVal.continuousAt).div
            continuous_subtypeVal.continuousAt ht0)
      refine hg_cont.congr ?_
      have hpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
      filter_upwards [(isOpen_lt continuous_const continuous_subtypeVal).mem_nhds hpos] with s hs
      have hs0 : (s : ℝ) ≠ 0 := ne_of_gt hs
      simp only [f, g, hs0, ↓reduceIte]
  have hf_inj : Function.Injective f := by
    intro s t hst
    by_cases hs0 : (s : ℝ) = 0 <;> by_cases ht0 : (t : ℝ) = 0
    · exact Subtype.ext (hs0.trans ht0.symm)
    · simp only [f, hs0, ht0, ↓reduceIte] at hst; cases hst
    · simp only [f, hs0, ht0, ↓reduceIte] at hst; cases hst
    · simp only [f, hs0, ht0, ↓reduceIte] at hst
      have h1 := congrArg NNReal.toReal (congrArg Prod.fst (TwoEndedQuadrant.pt_injective hst))
      rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr s.property.2) s.property.1),
        Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr t.property.2) t.property.1),
        div_eq_div_iff hs0 ht0] at h1
      exact Subtype.ext (by linarith)
  have hclosed_range : IsClosed (range f) := by
    rw [← isOpen_compl_iff, TwoEndedQuadrant.isOpen_iff]
    refine ⟨?_, fun h ↦ False.elim (h ⟨0, hf0⟩), fun _ ↦ ⟨0, fun p hp ⟨t, ht⟩ ↦ ?_⟩⟩
    · have heq : TwoEndedQuadrant.pt ⁻¹' (range f)ᶜ = {p : ℝ≥0 × ℝ≥0 | 0 < p.2} := by
        ext p
        simp only [mem_preimage, mem_compl_iff, mem_range, mem_ofPred_eq]
        constructor
        · intro hnot
          by_contra hle
          have hp2 : p.2 = 0 := le_antisymm (le_of_not_gt hle) zero_le
          let t : I := ⟨1 / ((p.1 : ℝ) + 1), by positivity, by
            rw [div_le_one (by positivity)]; linarith [p.1.coe_nonneg]⟩
          apply hnot
          refine ⟨t, ?_⟩
          have ht0 : (t : ℝ) ≠ 0 := by change 1 / ((p.1 : ℝ) + 1) ≠ 0; positivity
          simp only [f, ht0, ↓reduceIte]
          apply congrArg TwoEndedQuadrant.pt
          refine Prod.ext (Subtype.ext ?_) (by exact hp2.symm)
          change (Real.toNNReal ((1 - (t : ℝ)) / (t : ℝ)) : ℝ) = (p.1 : ℝ)
          rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr t.property.2) t.property.1)]
          change (1 - 1 / ((p.1 : ℝ) + 1)) / (1 / ((p.1 : ℝ) + 1)) = (p.1 : ℝ)
          have hpos : (p.1 : ℝ) + 1 ≠ 0 := by positivity
          field_simp
          ring
        · rintro hp2 ⟨t, ht⟩
          by_cases ht0 : (t : ℝ) = 0
          · simp only [f, ht0, ↓reduceIte] at ht; cases ht
          · simp only [f, ht0, ↓reduceIte] at ht
            have h0 := congrArg Prod.snd (TwoEndedQuadrant.pt_injective ht)
            exact absurd h0.symm (ne_of_gt hp2)
      rw [heq]
      exact isOpen_lt continuous_const continuous_snd
    · by_cases ht0 : (t : ℝ) = 0
      · simp only [f, ht0, ↓reduceIte] at ht; cases ht
      · simp only [f, ht0, ↓reduceIte] at ht
        have h0 := congrArg Prod.snd (TwoEndedQuadrant.pt_injective ht)
        exact absurd h0.symm (ne_of_gt hp)
  have hf_ne : ∀ t, f t ≠ TwoEndedQuadrant.rowEnd := fun t ↦ by
    by_cases ht0 : (t : ℝ) = 0 <;> simp only [f, ht0, ↓reduceIte] <;> intro h <;> cases h
  let fSub : I → {x : TwoEndedQuadrant // x ≠ TwoEndedQuadrant.rowEnd} := fun t ↦ ⟨f t, hf_ne t⟩
  have hfSub_cont : Continuous fSub := hf_cont.subtype_mk hf_ne
  have hf_emb : IsEmbedding f :=
    let : T2Space {x : TwoEndedQuadrant // x ≠ TwoEndedQuadrant.rowEnd} :=
      TwoEndedQuadrant.t2Space_ne_rowEnd
    IsEmbedding.subtypeVal.comp
      ((hfSub_cont.isClosedEmbedding
        (fun s t h ↦ hf_inj (congrArg Subtype.val h))).isEmbedding)
  exact ⟨⟨⟨f, hf_cont⟩, hf0, hf1⟩, ⟨hf_emb, hclosed_range⟩⟩

/-- Every non-origin point `q` of `TwoEndedQuadrant` is joined to `pt (0, 0)` by a closed-embedded
path. -/
private theorem exists_closedArc_to_origin_Q (q : TwoEndedQuadrant)
    (hq : q ≠ TwoEndedQuadrant.pt (0, 0)) :
    ∃ γ : Path q (TwoEndedQuadrant.pt (0, 0)), IsClosedEmbedding γ := by
  cases q with
  | pt p =>
    have hp0 : p ≠ (0, 0) := fun h ↦ hq (congrArg TwoEndedQuadrant.pt h)
    let seg : I → ℝ≥0 × ℝ≥0 := fun t ↦
      (Real.toNNReal ((1 - (t : ℝ)) * (p.1 : ℝ)),
       Real.toNNReal ((1 - (t : ℝ)) * (p.2 : ℝ)))
    have hseg_cont : Continuous seg := by
      refine Continuous.prodMk ?_ ?_
      · exact continuous_real_toNNReal.comp
          ((continuous_const.sub continuous_subtypeVal).mul continuous_const)
      · exact continuous_real_toNNReal.comp
          ((continuous_const.sub continuous_subtypeVal).mul continuous_const)
    have hseg_inj : Function.Injective seg := by
      intro s t hst
      have h1 := congrArg NNReal.toReal (congrArg Prod.fst hst)
      have h2 := congrArg NNReal.toReal (congrArg Prod.snd hst)
      have hs1 : 0 ≤ 1 - (s : ℝ) := sub_nonneg.mpr s.property.2
      have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
      rw [Real.coe_toNNReal _ (mul_nonneg hs1 p.1.coe_nonneg),
        Real.coe_toNNReal _ (mul_nonneg ht1 p.1.coe_nonneg)] at h1
      rw [Real.coe_toNNReal _ (mul_nonneg hs1 p.2.coe_nonneg),
        Real.coe_toNNReal _ (mul_nonneg ht1 p.2.coe_nonneg)] at h2
      by_contra hne
      have hst' : (t : ℝ) - (s : ℝ) ≠ 0 := sub_ne_zero.mpr (fun h ↦ hne (Subtype.ext h.symm))
      have hp1 : (p.1 : ℝ) = 0 :=
        (mul_eq_zero.mp (show ((t : ℝ) - (s : ℝ)) * (p.1 : ℝ) = 0 by linarith)).resolve_left hst'
      have hp2 : (p.2 : ℝ) = 0 :=
        (mul_eq_zero.mp (show ((t : ℝ) - (s : ℝ)) * (p.2 : ℝ) = 0 by linarith)).resolve_left hst'
      exact hp0 (Prod.ext (Subtype.ext hp1) (Subtype.ext hp2))
    have hclosed : IsClosedMap (TwoEndedQuadrant.pt ∘ seg) := by
      intro F hF
      have hcomp : IsCompact (seg '' F) := hF.isCompact.image hseg_cont
      rw [image_comp, ← isOpen_compl_iff, TwoEndedQuadrant.isOpen_iff]
      refine ⟨?_, ?_, ?_⟩
      · rw [preimage_compl, preimage_image_eq _ TwoEndedQuadrant.pt_injective]
        exact hcomp.isClosed.isOpen_compl
      · intro _
        refine ⟨p.1 + 1, fun r hr ⟨q', ⟨t, _, hqt⟩, hEq⟩ ↦ ?_⟩
        have hseg_r : seg t = r := hqt.trans (TwoEndedQuadrant.pt_injective hEq)
        have h1 := congrArg NNReal.toReal (congrArg Prod.fst hseg_r)
        have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
        rw [Real.coe_toNNReal _ (mul_nonneg ht1 p.1.coe_nonneg)] at h1
        have hle : (1 - (t : ℝ)) * (p.1 : ℝ) ≤ (p.1 : ℝ) := by
          nlinarith [t.property.1, p.1.coe_nonneg]
        have hr' : (p.1 : ℝ) + 1 < (r.1 : ℝ) := by exact_mod_cast hr
        linarith
      · intro _
        refine ⟨p.2 + 1, fun r hr ⟨q', ⟨t, _, hqt⟩, hEq⟩ ↦ ?_⟩
        have hseg_r : seg t = r := hqt.trans (TwoEndedQuadrant.pt_injective hEq)
        have h2 := congrArg NNReal.toReal (congrArg Prod.snd hseg_r)
        have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
        rw [Real.coe_toNNReal _ (mul_nonneg ht1 p.2.coe_nonneg)] at h2
        have hle : (1 - (t : ℝ)) * (p.2 : ℝ) ≤ (p.2 : ℝ) := by
          nlinarith [t.property.1, p.2.coe_nonneg]
        have hr' : (p.2 : ℝ) + 1 < (r.2 : ℝ) := by exact_mod_cast hr
        linarith
    refine ⟨⟨⟨TwoEndedQuadrant.pt ∘ seg,
        TwoEndedQuadrant.isOpenEmbedding_pt.continuous.comp hseg_cont⟩,
      ?_, ?_⟩, IsClosedEmbedding.of_continuous_injective_isClosedMap
      (TwoEndedQuadrant.isOpenEmbedding_pt.continuous.comp hseg_cont)
      (TwoEndedQuadrant.pt_injective.comp hseg_inj) hclosed⟩
    · apply congrArg TwoEndedQuadrant.pt; ext <;> simp [seg]
    · apply congrArg TwoEndedQuadrant.pt; ext <;> simp [seg]
  | colEnd => exact exists_closedArc_colEnd_origin_Q
  | rowEnd =>
    obtain ⟨γ, hγ⟩ := exists_closedArc_colEnd_origin_Q
    refine ⟨γ.map TwoEndedQuadrant.swap.continuous, TwoEndedQuadrant.swap.isClosedEmbedding.comp hγ⟩

/-- Closed-embedded path along the spine between two distinct points `s, t ∈ I`. -/
private theorem exists_closedArc_spine {s t : I} (hst : s ≠ t) :
    ∃ γ : Path (spine s) (spine t), IsClosedEmbedding γ ∧ range γ ⊆ range spine := by
  let seg : I → I := fun u ↦
    ⟨(1 - (u : ℝ)) * (s : ℝ) + (u : ℝ) * (t : ℝ), by
      have hu0 : 0 ≤ (u : ℝ) := u.property.1
      have hu1 : 0 ≤ 1 - (u : ℝ) := sub_nonneg.mpr u.property.2
      have hs0 : 0 ≤ (s : ℝ) := s.property.1
      have ht0 : 0 ≤ (t : ℝ) := t.property.1
      positivity, by
      have := sub_nonneg.mpr u.property.2
      nlinarith [u.property.1, u.property.2, s.property.2, t.property.2]⟩
  have hseg_cont : Continuous seg :=
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  have hseg_inj : Function.Injective seg := by
    intro u v huv
    have h1 := congrArg Subtype.val huv
    dsimp [seg] at h1
    have h2 : ((u : ℝ) - (v : ℝ)) * ((t : ℝ) - (s : ℝ)) = 0 := by linarith
    have hts : (t : ℝ) - (s : ℝ) ≠ 0 := sub_ne_zero.mpr (fun h ↦ hst (Subtype.ext h.symm))
    exact Subtype.ext (sub_eq_zero.mp ((mul_eq_zero.mp h2).resolve_right hts))
  have hseg_closed : IsClosedEmbedding seg := hseg_cont.isClosedEmbedding hseg_inj
  refine ⟨⟨⟨spine ∘ seg, isClosedEmbedding_spine.continuous.comp hseg_cont⟩,
    congrArg spine (Subtype.ext (by simp [seg])),
    congrArg spine (Subtype.ext (by simp [seg]))⟩,
    isClosedEmbedding_spine.comp hseg_closed, ?_⟩
  rintro _ ⟨u, rfl⟩
  exact ⟨seg u, rfl⟩

/-- The spine of two-ended quadrants is connected by embedded arcs. -/
theorem embeddedArcConnected : ArcConnectedSpace SpineOfQuadrants := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | spine s =>
    cases y with
    | spine t =>
      have hst : s ≠ t := fun h ↦ hxy (congrArg spine h)
      obtain ⟨γ, hγ, _⟩ := exists_closedArc_spine hst
      exact ⟨γ, hγ.isEmbedding⟩
    | branch k q =>
      obtain ⟨γQ, hγQ⟩ := exists_closedArc_to_origin_Q q.val q.property
      let γBranch : Path (spine (attachPt k)) (branch k q) :=
        (γQ.symm.map (isClosedEmbedding_embedQ k).continuous).cast
          (embedQ_origin k).symm (embedQ_of_ne k q.property).symm
      have hγBranch : IsClosedEmbedding γBranch :=
        (isClosedEmbedding_embedQ k).comp (isClosedEmbedding_symm hγQ)
      by_cases hs : s = attachPt k
      · subst hs
        exact ⟨γBranch, hγBranch.isEmbedding⟩
      · obtain ⟨γS, hγS, hγS_sub⟩ := exists_closedArc_spine hs
        refine ⟨γS.trans γBranch, (isClosedEmbedding_trans hγS hγBranch ?_).isEmbedding⟩
        intro u v huv
        have hv_spine : γBranch v ∈ range spine := huv ▸ hγS_sub ⟨u, rfl⟩
        have hv0 : v = 0 := by
          obtain ⟨r, hr⟩ := hv_spine
          have heq : γBranch v = embedQ k (γQ.symm v) := rfl
          rw [heq] at hr
          by_cases h0 : γQ.symm v = TwoEndedQuadrant.pt (0, 0)
          · have hsymm : γQ (unitInterval.symm v) = γQ 1 := by
              change γQ.symm v = γQ 1; rw [h0, γQ.target]
            have := hγQ.injective hsymm
            have hvv : (1 : ℝ) - (v : ℝ) = 1 := congrArg Subtype.val this
            exact Subtype.ext (by rw [Set.Icc.coe_zero]; linarith)
          · rw [embedQ_of_ne k h0] at hr; cases hr
        subst hv0
        have hu1 : γS u = γS 1 := by rw [huv, γBranch.source, γS.target]
        exact ⟨hγS.injective hu1, rfl⟩
  | branch k q =>
    cases y with
    | spine t =>
      obtain ⟨γQ, hγQ⟩ := exists_closedArc_to_origin_Q q.val q.property
      let γBranch : Path (branch k q) (spine (attachPt k)) :=
        (γQ.map (isClosedEmbedding_embedQ k).continuous).cast
          (embedQ_of_ne k q.property).symm (embedQ_origin k).symm
      have hγBranch : IsClosedEmbedding γBranch :=
        (isClosedEmbedding_embedQ k).comp hγQ
      by_cases ht : attachPt k = t
      · subst ht
        exact ⟨γBranch, hγBranch.isEmbedding⟩
      · obtain ⟨γS, hγS, hγS_sub⟩ := exists_closedArc_spine ht
        refine ⟨γBranch.trans γS, (isClosedEmbedding_trans hγBranch hγS ?_).isEmbedding⟩
        intro u v huv
        have hu_spine : γBranch u ∈ range spine := huv.symm ▸ hγS_sub ⟨v, rfl⟩
        have hu1 : u = 1 := by
          obtain ⟨r, hr⟩ := hu_spine
          have heq : γBranch u = embedQ k (γQ u) := rfl
          rw [heq] at hr
          by_cases h0 : γQ u = TwoEndedQuadrant.pt (0, 0)
          · exact hγQ.injective (h0.trans γQ.target.symm)
          · rw [embedQ_of_ne k h0] at hr; cases hr
        subst hu1
        have hv0 : γS 0 = γS v := γS.source.trans (γBranch.target.symm.trans huv)
        exact ⟨rfl, (hγS.injective hv0).symm⟩
    | branch j r =>
      by_cases hkj : k = j
      · subst hkj
        have hqr : q.val ≠ r.val := fun h ↦ hxy (congrArg (branch k) (Subtype.ext h))
        obtain ⟨γQ, hγQ⟩ := TwoEndedQuadrant.embeddedArcConnected.exists_arc q.val r.val hqr
        let γ : Path (branch k q) (branch k r) :=
          (γQ.map (isClosedEmbedding_embedQ k).continuous).cast
            (embedQ_of_ne k q.property).symm (embedQ_of_ne k r.property).symm
        exact ⟨γ, (isClosedEmbedding_embedQ k).isEmbedding.comp hγQ⟩
      · obtain ⟨γQ₁, hγQ₁⟩ := exists_closedArc_to_origin_Q q.val q.property
        obtain ⟨γQ₂, hγQ₂⟩ := exists_closedArc_to_origin_Q r.val r.property
        let γ₁ : Path (branch k q) (spine (attachPt k)) :=
          (γQ₁.map (isClosedEmbedding_embedQ k).continuous).cast
            (embedQ_of_ne k q.property).symm (embedQ_origin k).symm
        let γ₃ : Path (spine (attachPt j)) (branch j r) :=
          (γQ₂.symm.map (isClosedEmbedding_embedQ j).continuous).cast
            (embedQ_origin j).symm (embedQ_of_ne j r.property).symm
        have hγ₁ : IsClosedEmbedding γ₁ := (isClosedEmbedding_embedQ k).comp hγQ₁
        have hγ₃ : IsClosedEmbedding γ₃ :=
          (isClosedEmbedding_embedQ j).comp (isClosedEmbedding_symm hγQ₂)
        have hat : attachPt k ≠ attachPt j := fun h ↦ hkj (attachPt_injective h)
        obtain ⟨γ₂, hγ₂, hγ₂_sub⟩ := exists_closedArc_spine hat
        have h12 : IsClosedEmbedding (γ₁.trans γ₂) := by
          refine isClosedEmbedding_trans hγ₁ hγ₂ fun u v huv ↦ ?_
          have hu_spine : γ₁ u ∈ range spine := huv.symm ▸ hγ₂_sub ⟨v, rfl⟩
          have hu1 : u = 1 := by
            obtain ⟨s, hs⟩ := hu_spine
            have heq : γ₁ u = embedQ k (γQ₁ u) := rfl
            rw [heq] at hs
            by_cases h0 : γQ₁ u = TwoEndedQuadrant.pt (0, 0)
            · exact hγQ₁.injective (h0.trans γQ₁.target.symm)
            · rw [embedQ_of_ne k h0] at hs; cases hs
          subst hu1
          have hv0 : γ₂ 0 = γ₂ v := γ₂.source.trans (γ₁.target.symm.trans huv)
          exact ⟨rfl, (hγ₂.injective hv0).symm⟩
        refine ⟨(γ₁.trans γ₂).trans γ₃, (isClosedEmbedding_trans h12 hγ₃ ?_).isEmbedding⟩
        intro u v huv
        have hv0 : v = 0 := by
          have heq : γ₃ v = embedQ j (γQ₂.symm v) := rfl
          by_cases h0 : γQ₂.symm v = TwoEndedQuadrant.pt (0, 0)
          · have hsymm : γQ₂ (unitInterval.symm v) = γQ₂ 1 := by
              change γQ₂.symm v = γQ₂ 1; rw [h0, γQ₂.target]
            have := hγQ₂.injective hsymm
            have hvv : (1 : ℝ) - (v : ℝ) = 1 := congrArg Subtype.val this
            exact Subtype.ext (by rw [Set.Icc.coe_zero]; linarith)
          · exfalso
            rw [heq, embedQ_of_ne j h0] at huv
            by_cases hu : (u : ℝ) ≤ 1 / 2
            · simp only [Path.trans_apply, hu, ↓reduceDIte] at huv
              have heq1 : γ₁ ⟨2 * (u : ℝ), by linarith [u.property.1], by linarith⟩ =
                  embedQ k (γQ₁ _) := rfl
              rw [heq1] at huv
              exact embedQ_ne_of_ne_idx hkj _ _ (huv.trans (embedQ_of_ne j h0).symm)
            · simp only [Path.trans_apply, hu, ↓reduceDIte] at huv
              obtain ⟨s, hs⟩ := hγ₂_sub ⟨_, rfl⟩
              rw [← hs] at huv
              cases huv
        subst hv0
        have hu1 : (γ₁.trans γ₂) u = (γ₁.trans γ₂) 1 := by
          rw [huv, γ₃.source, (γ₁.trans γ₂).target]
        exact ⟨h12.injective hu1, rfl⟩

end SpineOfQuadrants

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.WalledTwoEndedQuadrant
section _Consolidated_008

/-!
# Walled two-ended quadrant

The first quadrant `[0, ∞)²` with its Euclidean topology, adjoined with two ends `c` and `r` whose
basic neighbourhoods avoid thick vertical walls `⋃_m [m, m + 1/2] × [0, ∞)` and thick horizontal
walls `⋃_n [0, ∞) × [n, n + 1/2]`, respectively.

This space is semiregular and has closed retracts (hence is T₁ and semi-Hausdorff), while failing
unique sequential limits (hence failing KC, k₁-Hausdorff, k₂-Hausdorff, and KC square) and failing
path connectedness.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped NNReal unitInterval

namespace TopologyByExample

/-- The walled two-ended quadrant: the Euclidean quadrant `ℝ≥0 × ℝ≥0` with two ends `colEnd` and
`rowEnd` whose neighbourhoods avoid the vertical and horizontal walls respectively. -/
inductive WalledQuadrant : Type
  /-- A point in the Euclidean quadrant `[0, ∞)²`. -/
  | pt : ℝ≥0 × ℝ≥0 → WalledQuadrant
  /-- The horizontal end avoiding vertical walls. -/
  | colEnd : WalledQuadrant
  /-- The vertical end avoiding horizontal walls. -/
  | rowEnd : WalledQuadrant

namespace WalledQuadrant

instance : Nonempty WalledQuadrant := ⟨pt (0, 0)⟩

/-- Membership in the `m`-th open strip `(m + 1/2, m + 1)`. -/
def inStrip (m : ℕ) (x : ℝ≥0) : Prop :=
  (m : ℝ) + 1 / 2 < (x : ℝ) ∧ (x : ℝ) < (m : ℝ) + 1

private theorem inStrip_inj {m k : ℕ} {x : ℝ≥0} (hm : inStrip m x) (hk : inStrip k x) :
    m = k := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hle : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hlt
    linarith [hm.2, hk.1]
  · have hle : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hgt
    linarith [hk.2, hm.1]

/-- A set is open if its trace on the quadrant is Euclidean-open and it contains tails of open
vertical (resp. horizontal) strips whenever it contains `colEnd` (resp. `rowEnd`). -/
instance : TopologicalSpace WalledQuadrant where
  IsOpen U :=
    IsOpen (pt ⁻¹' U) ∧
      (colEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ m ≥ N, inStrip m p.1) → pt p ∈ U) ∧
      (rowEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ n ≥ N, inStrip n p.2) → pt p ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩,
    fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun ⟨hcU, hcV⟩ ↦ ?_, fun ⟨hrU, hrV⟩ ↦ ?_⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.1 hcU
      obtain ⟨N₂, hN₂⟩ := hV.2.1 hcV
      refine ⟨max N₁ N₂, fun p ⟨m, hm, hms⟩ ↦ ⟨hN₁ p ⟨m, le_trans (le_max_left _ _) hm, hms⟩,
        hN₂ p ⟨m, le_trans (le_max_right _ _) hm, hms⟩⟩⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.2 hrU
      obtain ⟨N₂, hN₂⟩ := hV.2.2 hrV
      refine ⟨max N₁ N₂, fun p ⟨n, hn, hns⟩ ↦ ⟨hN₁ p ⟨n, le_trans (le_max_left _ _) hn, hns⟩,
        hN₂ p ⟨n, le_trans (le_max_right _ _) hn, hns⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨U, hUS, hcU⟩
      obtain ⟨N, hN⟩ := (hS U hUS).2.1 hcU
      exact ⟨N, fun p hp ↦ ⟨U, hUS, hN p hp⟩⟩
    · rintro ⟨U, hUS, hrU⟩
      obtain ⟨N, hN⟩ := (hS U hUS).2.2 hrU
      exact ⟨N, fun p hp ↦ ⟨U, hUS, hN p hp⟩⟩

theorem isOpen_iff {U : Set WalledQuadrant} :
    IsOpen U ↔
      IsOpen (pt ⁻¹' U) ∧
        (colEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ m ≥ N, inStrip m p.1) → pt p ∈ U) ∧
        (rowEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ n ≥ N, inStrip n p.2) → pt p ∈ U) :=
  Iff.rfl

theorem pt_injective : Function.Injective pt := fun _ _ h ↦ by injection h

theorem isOpenEmbedding_pt : IsOpenEmbedding pt := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ pt_injective ?_
  · rw [continuous_def]
    exact fun U hU ↦ (isOpen_iff.mp hU).1
  · intro V hV
    rw [isOpen_iff]
    refine ⟨by rwa [preimage_image_eq _ pt_injective], ?_, ?_⟩
    · rintro ⟨_, _, h⟩; cases h
    · rintro ⟨_, _, h⟩; cases h

/-- Basic open neighbourhood `{colEnd} ∪ ⋃_{m ≥ N} S_m` of `colEnd`. -/
def colNbhd (N : ℕ) : Set WalledQuadrant :=
  {x | match x with
    | pt p => ∃ m ≥ N, inStrip m p.1
    | colEnd => True
    | rowEnd => False}

/-- Basic open neighbourhood `{rowEnd} ∪ ⋃_{n ≥ N} T_n` of `rowEnd`. -/
def rowNbhd (N : ℕ) : Set WalledQuadrant :=
  {x | match x with
    | pt p => ∃ n ≥ N, inStrip n p.2
    | colEnd => False
    | rowEnd => True}

/-- The `m`-th open vertical strip `S_m = (m + 1/2, m + 1) × [0, ∞)`. -/
def vStrip (m : ℕ) : Set WalledQuadrant :=
  pt '' {p : ℝ≥0 × ℝ≥0 | inStrip m p.1}

/-- The `n`-th open horizontal strip `T_n = [0, ∞) × (n + 1/2, n + 1)`. -/
def hStrip (n : ℕ) : Set WalledQuadrant :=
  pt '' {p : ℝ≥0 × ℝ≥0 | inStrip n p.2}

private theorem isOpen_inStrip_fst (m : ℕ) : IsOpen {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} :=
  (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)).inter
    (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const)

private theorem isOpen_inStrip_snd (n : ℕ) : IsOpen {p : ℝ≥0 × ℝ≥0 | inStrip n p.2} :=
  (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)).inter
    (isOpen_lt (continuous_subtypeVal.comp continuous_snd) continuous_const)

theorem isOpen_vStrip (m : ℕ) : IsOpen (vStrip m) :=
  isOpenEmbedding_pt.isOpenMap _ (isOpen_inStrip_fst m)

theorem isOpen_hStrip (n : ℕ) : IsOpen (hStrip n) :=
  isOpenEmbedding_pt.isOpenMap _ (isOpen_inStrip_snd n)

theorem isOpen_colNbhd (N : ℕ) : IsOpen (colNbhd N) := by
  rw [isOpen_iff]
  refine ⟨?_, fun _ ↦ ⟨N, fun _ hp ↦ hp⟩, fun h ↦ False.elim h⟩
  have heq : pt ⁻¹' colNbhd N = ⋃ m ≥ N, {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} := by
    ext p; simp [colNbhd]
  rw [heq]
  exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ isOpen_inStrip_fst m

theorem isOpen_rowNbhd (N : ℕ) : IsOpen (rowNbhd N) := by
  rw [isOpen_iff]
  refine ⟨?_, fun h ↦ False.elim h, fun _ ↦ ⟨N, fun _ hp ↦ hp⟩⟩
  have heq : pt ⁻¹' rowNbhd N = ⋃ n ≥ N, {p : ℝ≥0 × ℝ≥0 | inStrip n p.2} := by
    ext p; simp [rowNbhd]
  rw [heq]
  exact isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ isOpen_inStrip_snd n

/-- The coordinate-swap involution of the walled quadrant. -/
def swapFun : WalledQuadrant → WalledQuadrant
  | pt p => pt (p.2, p.1)
  | colEnd => rowEnd
  | rowEnd => colEnd

theorem swapFun_involutive : Function.Involutive swapFun := by
  intro x; cases x <;> rfl

theorem continuous_swapFun : Continuous swapFun := by
  rw [continuous_def]
  intro U hU
  obtain ⟨hpt, hcol, hrow⟩ := isOpen_iff.mp hU
  rw [isOpen_iff]
  refine ⟨?_, fun hc ↦ ?_, fun hr ↦ ?_⟩
  · have heq : pt ⁻¹' (swapFun ⁻¹' U) = Prod.swap ⁻¹' (pt ⁻¹' U) := rfl
    rw [heq]
    exact hpt.preimage continuous_swap
  · obtain ⟨N, hN⟩ := hrow hc
    exact ⟨N, fun p hp ↦ hN (p.2, p.1) hp⟩
  · obtain ⟨N, hN⟩ := hcol hr
    exact ⟨N, fun p hp ↦ hN (p.2, p.1) hp⟩

/-- The coordinate-swap homeomorphism exchanging `colEnd` and `rowEnd`. -/
def swap : WalledQuadrant ≃ₜ WalledQuadrant where
  toFun := swapFun
  invFun := swapFun
  left_inv := swapFun_involutive
  right_inv := swapFun_involutive
  continuous_toFun := continuous_swapFun
  continuous_invFun := continuous_swapFun

/-- Any quadrant point is Hausdorff-separated from every other point of `WalledQuadrant`. -/
theorem t2_separation_pt (p : ℝ≥0 × ℝ≥0) {y : WalledQuadrant} (hy : pt p ≠ y) :
    ∃ U V : Set WalledQuadrant, IsOpen U ∧ IsOpen V ∧ pt p ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  cases y with
  | pt q =>
    have hpq : p ≠ q := fun h ↦ hy (congrArg pt h)
    obtain ⟨U, V, hU, hV, hpU, hqV, hUV⟩ := t2_separation hpq
    exact ⟨pt '' U, pt '' V, isOpenEmbedding_pt.isOpenMap _ hU,
      isOpenEmbedding_pt.isOpenMap _ hV, ⟨p, hpU, rfl⟩, ⟨q, hqV, rfl⟩,
      disjoint_image_of_injective pt_injective hUV⟩
  | colEnd =>
    obtain ⟨N, hN⟩ := exists_nat_gt (p.1 : ℝ)
    let U := pt '' {q : ℝ≥0 × ℝ≥0 | (q.1 : ℝ) < N}
    refine ⟨U, colNbhd N,
      isOpenEmbedding_pt.isOpenMap _
        (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const),
      isOpen_colNbhd N, ⟨p, hN, rfl⟩, trivial, ?_⟩
    rw [Set.disjoint_iff]
    rintro _ ⟨⟨q, hq, rfl⟩, ⟨m, hm, hms⟩⟩
    have hmN : (N : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
    have hq' : (q.1 : ℝ) < (N : ℝ) := hq
    linarith [hq', hms.1]
  | rowEnd =>
    obtain ⟨N, hN⟩ := exists_nat_gt (p.2 : ℝ)
    let U := pt '' {q : ℝ≥0 × ℝ≥0 | (q.2 : ℝ) < N}
    refine ⟨U, rowNbhd N,
      isOpenEmbedding_pt.isOpenMap _
        (isOpen_lt (continuous_subtypeVal.comp continuous_snd) continuous_const),
      isOpen_rowNbhd N, ⟨p, hN, rfl⟩, trivial, ?_⟩
    rw [Set.disjoint_iff]
    rintro _ ⟨⟨q, hq, rfl⟩, ⟨n, hn, hns⟩⟩
    have hnN : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    have hq' : (q.2 : ℝ) < (N : ℝ) := hq
    linarith [hq', hns.1]

instance t1Space : T1Space WalledQuadrant := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  cases x with
  | pt p =>
    obtain ⟨U, _, hU, _, hpU, hyV, hUV⟩ := t2_separation_pt p hxy
    exact ⟨U, hU, hpU, fun hyU ↦ disjoint_left.mp hUV hyU hyV⟩
  | colEnd =>
    cases y with
    | pt q =>
      obtain ⟨U, V, _, hV, hqU, hcV, hUV⟩ := t2_separation_pt q hxy.symm
      exact ⟨V, hV, hcV, fun hqV ↦ disjoint_left.mp hUV hqU hqV⟩
    | colEnd => exact absurd rfl hxy
    | rowEnd => exact ⟨colNbhd 0, isOpen_colNbhd 0, trivial, id⟩
  | rowEnd =>
    cases y with
    | pt q =>
      obtain ⟨U, V, _, hV, hqU, hrV, hUV⟩ := t2_separation_pt q hxy.symm
      exact ⟨V, hV, hrV, fun hqV ↦ disjoint_left.mp hUV hqU hqV⟩
    | colEnd => exact ⟨rowNbhd 0, isOpen_rowNbhd 0, trivial, id⟩
    | rowEnd => exact absurd rfl hxy

/-- The sets `colNbhd N` form a neighbourhood basis at `colEnd`. -/
theorem hasBasis_nhds_colEnd :
    (𝓝 colEnd).HasBasis (fun _ : ℕ ↦ True) colNbhd := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨V, hVU, hVopen, hcV⟩ := mem_nhds_iff.mp hU
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hVopen).2.1 hcV
    refine ⟨N, trivial, fun x hx ↦ hVU ?_⟩
    cases x with
    | colEnd => exact hcV
    | rowEnd => exact False.elim hx
    | pt p => exact hN p hx
  · rintro ⟨N, -, hsub⟩
    exact mem_nhds_iff.mpr ⟨colNbhd N, hsub, isOpen_colNbhd N, trivial⟩

/-! ### Semiregularity -/

/-- Every basic neighbourhood `colNbhd N` is regular open. -/
theorem isRegularOpen_colNbhd (N : ℕ) : IsRegularOpen (colNbhd N) := by
  rw [isRegularOpen_iff]
  refine subset_antisymm ?_ (interior_maximal subset_closure (isOpen_colNbhd N))
  let F : Set WalledQuadrant :=
    {x | match x with
      | pt p => ∃ m ≥ N, (m : ℝ) + 1 / 2 ≤ (p.1 : ℝ) ∧ (p.1 : ℝ) ≤ (m : ℝ) + 1
      | colEnd => True
      | rowEnd => True}
  have hFclosed : IsClosed F := by
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun h ↦ False.elim (h trivial), fun h ↦ False.elim (h trivial)⟩
    have heq : pt ⁻¹' Fᶜ = {p : ℝ≥0 × ℝ≥0 | (p.1 : ℝ) < (N : ℝ) + 1 / 2} ∪
        ⋃ m ≥ N, {p : ℝ≥0 × ℝ≥0 | (m : ℝ) + 1 < (p.1 : ℝ) ∧ (p.1 : ℝ) < (m : ℝ) + 3 / 2} := by
      ext p
      simp only [mem_preimage, mem_compl_iff, mem_union, mem_iUnion, mem_ofPred_eq, F]
      constructor
      · intro hnot
        by_cases hlt : (p.1 : ℝ) < (N : ℝ) + 1 / 2
        · exact Or.inl hlt
        · right
          have hge : (N : ℝ) + 1 / 2 ≤ (p.1 : ℝ) := le_of_not_gt hlt
          let m : ℕ := Nat.floor ((p.1 : ℝ) - 1 / 2)
          have hmN : N ≤ m := by
            exact Nat.le_floor (by linarith)
          have hmle : (m : ℝ) ≤ (p.1 : ℝ) - 1 / 2 := Nat.floor_le (by linarith)
          have hmlt : (p.1 : ℝ) - 1 / 2 < (m : ℝ) + 1 := Nat.lt_floor_add_one _
          refine ⟨m, hmN, ?_, by linarith⟩
          by_contra hle
          exact hnot ⟨m, hmN, by linarith, le_of_not_gt hle⟩
      · rintro (hlt | ⟨m, hmN, hgt, hlt⟩) ⟨k, hkN, hkle, hkge⟩
        · have : (N : ℝ) ≤ (k : ℝ) := by exact_mod_cast hkN
          linarith
        · rcases lt_trichotomy k m with hkm | rfl | hmk
          · have : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hkm
            linarith
          · linarith
          · have : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hmk
            linarith
    rw [heq]
    refine (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const).union ?_
    exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦
      (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)).inter
        (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const)
  have hcl : closure (colNbhd N) ⊆ F := by
    refine closure_minimal (fun x hx ↦ ?_) hFclosed
    cases x with
    | colEnd => trivial
    | rowEnd => exact False.elim hx
    | pt p =>
      obtain ⟨m, hmN, hms⟩ := hx
      exact ⟨m, hmN, hms.1.le, hms.2.le⟩
  intro x hx
  cases x with
  | colEnd => trivial
  | rowEnd =>
    obtain ⟨M, hM⟩ := (isOpen_iff.mp isOpen_interior).2.2 hx
    let q : ℝ≥0 × ℝ≥0 := (0, Real.toNNReal ((M : ℝ) + 3 / 4))
    have hq_strip : inStrip M q.2 := by
      have hnn : 0 ≤ (M : ℝ) + 3 / 4 := by positivity
      change (M : ℝ) + 1 / 2 < (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) ∧
        (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) < (M : ℝ) + 1
      rw [Real.coe_toNNReal _ hnn]
      constructor <;> linarith
    have hqF : pt q ∈ F := hcl (interior_subset (hM q ⟨M, le_rfl, hq_strip⟩))
    obtain ⟨m, _, hmle, _⟩ := hqF
    have h0 : (q.1 : ℝ) = 0 := rfl
    linarith [Nat.cast_nonneg (α := ℝ) m]
  | pt p =>
    have hpF : pt p ∈ F := hcl (interior_subset hx)
    obtain ⟨m, hmN, hle1, hle2⟩ := hpF
    have hopen : IsOpen (pt ⁻¹' interior (closure (colNbhd N))) :=
      (isOpen_iff.mp isOpen_interior).1
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen p hx
    let δ : ℝ := min (1 / 4) (ε / 2)
    have hδpos : 0 < δ := lt_min (by norm_num) (half_pos hε)
    have hδlt : δ < ε := lt_of_le_of_lt (min_le_right _ _) (half_lt_self hε)
    have hδ4 : δ ≤ 1 / 4 := min_le_left _ _
    refine ⟨m, hmN, ?_, ?_⟩
    · by_contra hnot
      have heq1 : (p.1 : ℝ) = (m : ℝ) + 1 / 2 := le_antisymm (le_of_not_gt hnot) hle1
      have hqnn : 0 ≤ (p.1 : ℝ) - δ := by linarith [Nat.cast_nonneg (α := ℝ) m]
      let q : ℝ≥0 × ℝ≥0 := (Real.toNNReal ((p.1 : ℝ) - δ), p.2)
      have hdist : dist q p < ε := by
        rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, NNReal.dist_eq]
        change |(Real.toNNReal ((p.1 : ℝ) - δ) : ℝ) - (p.1 : ℝ)| < ε
        rw [Real.coe_toNNReal _ hqnn, sub_sub_cancel_left, abs_neg, abs_of_pos hδpos]
        exact hδlt
      obtain ⟨k, _, hkle, hkge⟩ := hcl (interior_subset (hball hdist))
      have hq1 : (q.1 : ℝ) = (m : ℝ) + 1 / 2 - δ := by
        change (Real.toNNReal ((p.1 : ℝ) - δ) : ℝ) = (m : ℝ) + 1 / 2 - δ
        rw [Real.coe_toNNReal _ hqnn, heq1]
      rcases lt_trichotomy k m with hkm | rfl | hmk
      · have : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hkm
        linarith
      · linarith
      · have : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hmk
        linarith
    · by_contra hnot
      have heq2 : (p.1 : ℝ) = (m : ℝ) + 1 := le_antisymm hle2 (le_of_not_gt hnot)
      have hqnn : 0 ≤ (p.1 : ℝ) + δ := by positivity
      let q : ℝ≥0 × ℝ≥0 := (Real.toNNReal ((p.1 : ℝ) + δ), p.2)
      have hdist : dist q p < ε := by
        rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, NNReal.dist_eq]
        change |(Real.toNNReal ((p.1 : ℝ) + δ) : ℝ) - (p.1 : ℝ)| < ε
        rw [Real.coe_toNNReal _ hqnn, add_sub_cancel_left, abs_of_pos hδpos]
        exact hδlt
      obtain ⟨k, _, hkle, hkge⟩ := hcl (interior_subset (hball hdist))
      have hq1 : (q.1 : ℝ) = (m : ℝ) + 1 + δ := by
        change (Real.toNNReal ((p.1 : ℝ) + δ) : ℝ) = (m : ℝ) + 1 + δ
        rw [Real.coe_toNNReal _ hqnn, heq2]
      rcases lt_trichotomy k m with hkm | rfl | hmk
      · have : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hkm
        linarith
      · linarith
      · have : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hmk
        linarith

/-- The walled two-ended quadrant is semiregular. -/
theorem semiregularSpace : SemiregularSpace WalledQuadrant := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x U hx hU
  cases x with
  | colEnd =>
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2.1 hx
    refine ⟨colNbhd N, isRegularOpen_colNbhd N, trivial, fun y hy ↦ ?_⟩
    cases y with
    | colEnd => exact hx
    | rowEnd => exact False.elim hy
    | pt p => exact hN p hy
  | rowEnd =>
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2.2 hx
    have hreg : IsRegularOpen (rowNbhd N) := by
      have heq : rowNbhd N = swap ⁻¹' colNbhd N := by ext z; cases z <;> rfl
      rw [heq, isRegularOpen_iff, ← swap.preimage_closure, ← swap.preimage_interior,
        isRegularOpen_iff.mp (isRegularOpen_colNbhd N)]
    refine ⟨rowNbhd N, hreg, trivial, fun y hy ↦ ?_⟩
    cases y with
    | rowEnd => exact hx
    | colEnd => exact False.elim hy
    | pt p => exact hN p hy
  | pt p =>
    have hptU : IsOpen (pt ⁻¹' U) := (isOpen_iff.mp hU).1
    obtain ⟨δ, hδ, hcb⟩ := Metric.mem_nhds_iff.mp (hptU.mem_nhds hx)
    let r := δ / 2
    have hr : 0 < r := half_pos hδ
    have hcbSub : Metric.closedBall p r ⊆ pt ⁻¹' U :=
      Subset.trans (Metric.closedBall_subset_ball (half_lt_self hδ)) hcb
    let W : Set (ℝ≥0 × ℝ≥0) := interior (closure (Metric.ball p r))
    have hpW : p ∈ W := interior_maximal subset_closure Metric.isOpen_ball (Metric.mem_ball_self hr)
    have hWsub : W ⊆ Metric.closedBall p r :=
      Subset.trans interior_subset
        (closure_minimal Metric.ball_subset_closedBall Metric.isClosed_closedBall)
    have hcbClosed : IsClosed (pt '' Metric.closedBall p r) := by
      rw [← isOpen_compl_iff, isOpen_iff]
      refine ⟨?_, ?_, ?_⟩
      · have heq : pt ⁻¹' (pt '' Metric.closedBall p r)ᶜ = (Metric.closedBall p r)ᶜ := by
          rw [preimage_compl, preimage_image_eq _ pt_injective]
        rw [heq]
        exact Metric.isClosed_closedBall.isOpen_compl
      · intro _
        obtain ⟨N, hN⟩ := exists_nat_gt ((p.1 : ℝ) + r + 1)
        refine ⟨N, fun q ⟨m, hm, hms⟩ hmem ↦ ?_⟩
        obtain ⟨q', hq'cb, hEq⟩ := hmem
        rw [pt_injective hEq] at hq'cb
        have hd : dist q p ≤ r := Metric.mem_closedBall.mp hq'cb
        have h1 : (q.1 : ℝ) - (p.1 : ℝ) ≤ r := by
          calc (q.1 : ℝ) - (p.1 : ℝ) ≤ |(q.1 : ℝ) - (p.1 : ℝ)| := le_abs_self _
            _ = dist q.1 p.1 := (NNReal.dist_eq _ _).symm
            _ ≤ dist q p := le_max_left _ _
            _ ≤ r := hd
        have hmN : (N : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
        linarith [hms.1]
      · intro _
        obtain ⟨N, hN⟩ := exists_nat_gt ((p.2 : ℝ) + r + 1)
        refine ⟨N, fun q ⟨n, hn, hns⟩ hmem ↦ ?_⟩
        obtain ⟨q', hq'cb, hEq⟩ := hmem
        rw [pt_injective hEq] at hq'cb
        have hd : dist q p ≤ r := Metric.mem_closedBall.mp hq'cb
        have h2 : (q.2 : ℝ) - (p.2 : ℝ) ≤ r := by
          calc (q.2 : ℝ) - (p.2 : ℝ) ≤ |(q.2 : ℝ) - (p.2 : ℝ)| := le_abs_self _
            _ = dist q.2 p.2 := (NNReal.dist_eq _ _).symm
            _ ≤ dist q p := le_max_right _ _
            _ ≤ r := hd
        have hnN : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
        linarith [hns.1]
    have hclSub : closure (pt '' W) ⊆ range pt :=
      Subset.trans (closure_minimal (image_mono hWsub) hcbClosed) (image_subset_range _ _)
    have hclEq : closure (pt '' W) = pt '' closure W := by
      refine subset_antisymm ?_ (image_closure_subset_closure_image isOpenEmbedding_pt.continuous)
      intro y hy
      obtain ⟨q, rfl⟩ := hclSub hy
      refine ⟨q, ?_, rfl⟩
      rw [mem_closure_iff]
      intro V hV hqV
      obtain ⟨z, hzV, hzW⟩ := mem_closure_iff.mp hy (pt '' V) (isOpenEmbedding_pt.isOpenMap _ hV)
        ⟨q, hqV, rfl⟩
      obtain ⟨q', hq'V, rfl⟩ := hzV
      obtain ⟨q'', hq''W, hEq⟩ := hzW
      exact ⟨q', hq'V, pt_injective hEq ▸ hq''W⟩
    have hintEq : interior (closure (pt '' W)) = pt '' interior (closure W) := by
      refine subset_antisymm ?_ ?_
      · intro y hy
        obtain ⟨q, rfl⟩ := hclSub (interior_subset hy)
        refine ⟨q, ?_, rfl⟩
        have hopen : IsOpen (pt ⁻¹' interior (closure (pt '' W))) :=
          isOpen_interior.preimage isOpenEmbedding_pt.continuous
        have hsub : pt ⁻¹' interior (closure (pt '' W)) ⊆ closure W := by
          intro q' hq'
          have hmem : pt q' ∈ pt '' closure W := hclEq ▸ interior_subset hq'
          obtain ⟨q'', hq'', hEq⟩ := hmem
          exact pt_injective hEq ▸ hq''
        exact interior_maximal hsub hopen hy
      · rw [hclEq]
        exact interior_maximal (image_mono interior_subset)
          (isOpenEmbedding_pt.isOpenMap _ isOpen_interior)
    refine ⟨pt '' W, ?_, ⟨p, hpW, rfl⟩, image_subset_iff.mpr (Subset.trans hWsub hcbSub)⟩
    rw [mem_ofPred_eq, isRegularOpen_iff, hintEq,
      isRegularOpen_iff.mp (isRegularOpen_interior_closure (Metric.ball p r))]

/-! ### Failure of unique sequential limits -/

/-- The sequence `(n + 3/4, n + 3/4)` converges to both `colEnd` and `rowEnd`. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace WalledQuadrant := by
  intro h
  let u : ℕ → WalledQuadrant := fun n ↦
    pt (Real.toNNReal ((n : ℝ) + 3 / 4), Real.toNNReal ((n : ℝ) + 3 / 4))
  have hcol : Tendsto u atTop (𝓝 colEnd) := by
    rw [hasBasis_nhds_colEnd.tendsto_right_iff]
    intro N _
    filter_upwards [eventually_ge_atTop N] with n hn
    refine ⟨n, hn, ?_⟩
    have hnn : 0 ≤ (n : ℝ) + 3 / 4 := by positivity
    change (n : ℝ) + 1 / 2 < (Real.toNNReal ((n : ℝ) + 3 / 4) : ℝ) ∧
      (Real.toNNReal ((n : ℝ) + 3 / 4) : ℝ) < (n : ℝ) + 1
    rw [Real.coe_toNNReal _ hnn]
    constructor <;> linarith
  have hrow : Tendsto u atTop (𝓝 rowEnd) := by
    have hsw : swap ∘ u = u := by ext n; rfl
    rw [← hsw]
    exact (swap.continuous.tendsto colEnd).comp hcol
  exact absurd (h.eq_of_tendsto hcol hrow) (by simp)

/-! ### Failure of path connectedness -/

/-- The complement of `hStrip n` inside `rowNbhd 0` is open in `WalledQuadrant`. -/
private theorem isOpen_rowNbhd_diff_hStrip (n : ℕ) :
    IsOpen (rowNbhd 0 \ hStrip n) := by
  have heq : rowNbhd 0 \ hStrip n = rowNbhd (n + 1) ∪ ⋃ k < n, hStrip k := by
    ext x
    cases x with
    | colEnd => simp [rowNbhd, hStrip]
    | rowEnd => simp [rowNbhd, hStrip]
    | pt p =>
      simp only [Set.mem_sdiff, mem_union, mem_iUnion, rowNbhd, hStrip, mem_image, mem_ofPred_eq]
      constructor
      · rintro ⟨⟨k, -, hks⟩, hnot⟩
        rcases lt_trichotomy k n with hlt | rfl | hgt
        · exact Or.inr ⟨k, hlt, p, hks, rfl⟩
        · exact absurd ⟨p, hks, rfl⟩ hnot
        · exact Or.inl ⟨k, hgt, hks⟩
      · rintro (⟨k, hk, hks⟩ | ⟨k, hk, q, hqs, hEq⟩)
        · refine ⟨⟨k, Nat.zero_le k, hks⟩, ?_⟩
          rintro ⟨q, hqs, hEq⟩
          have hqn := pt_injective hEq ▸ hqs
          have hkn := inStrip_inj hks hqn
          omega
        · have hpk := pt_injective hEq ▸ hqs
          refine ⟨⟨k, Nat.zero_le k, hpk⟩, ?_⟩
          rintro ⟨q', hq's, hEq'⟩
          have hpn := pt_injective hEq' ▸ hq's
          have hkn := inStrip_inj hpk hpn
          omega
  rw [heq]
  exact (isOpen_rowNbhd (n + 1)).union (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ isOpen_hStrip k)

/-- No path joins `rowEnd` to `pt (0, 0)`, so the walled quadrant is not path connected. -/
theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace WalledQuadrant := by
  intro h
  obtain ⟨γ⟩ := h.joined rowEnd (pt (0, 0))
  let S : Set ℝ := {r : ℝ | ∃ hr : r ∈ I, γ ⟨r, hr⟩ = rowEnd}
  have hS0 : (0 : ℝ) ∈ S := ⟨unitInterval.zero_mem, γ.source⟩
  have hSsub : S ⊆ I := fun _ hr ↦ hr.1
  have hSbdd : BddAbove S := ⟨1, fun _ hr ↦ hr.1.2⟩
  have hSclosed : IsClosed S := by
    have heq : S = Subtype.val '' (γ ⁻¹' ({rowEnd} : Set WalledQuadrant)) := by
      ext r
      simp only [S, mem_ofPred_eq, mem_image, mem_preimage, mem_singleton_iff]
      exact ⟨fun ⟨hr, hγ⟩ ↦ ⟨⟨r, hr⟩, hγ, rfl⟩, fun ⟨t, ht, hEq⟩ ↦ ⟨hEq ▸ t.property, by
        subst hEq; exact ht⟩⟩
    rw [heq]
    have hcl : IsClosed (γ ⁻¹' ({rowEnd} : Set WalledQuadrant)) :=
      isClosed_singleton.preimage γ.continuous
    exact (isClosed_Icc.isClosedEmbedding_subtypeVal.isClosedMap _ hcl)
  let r₀ : ℝ := sSup S
  have hr₀S : r₀ ∈ S := hSclosed.csSup_mem ⟨0, hS0⟩ hSbdd
  let t₀ : I := ⟨r₀, hr₀S.1⟩
  have hγt₀ : γ t₀ = rowEnd := hr₀S.2
  have ht₀_lt1 : (t₀ : ℝ) < 1 := by
    refine lt_of_le_of_ne t₀.property.2 fun h1 ↦ ?_
    have ht1 : t₀ = 1 := Subtype.ext h1
    rw [ht1, γ.target] at hγt₀
    cases hγt₀
  have hopen : IsOpen (γ ⁻¹' rowNbhd 0) := (isOpen_rowNbhd 0).preimage γ.continuous
  have ht₀_mem : t₀ ∈ γ ⁻¹' rowNbhd 0 := by change γ t₀ ∈ rowNbhd 0; rw [hγt₀]; trivial
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen t₀ ht₀_mem
  let r₁ : ℝ := min 1 ((t₀ : ℝ) + ε / 2)
  have hr₀_lt_r₁ : (t₀ : ℝ) < r₁ := lt_min ht₀_lt1 (by linarith)
  have hr₁_le1 : r₁ ≤ 1 := min_le_left _ _
  have hr₁_mem : r₁ ∈ I := ⟨le_trans t₀.property.1 hr₀_lt_r₁.le, hr₁_le1⟩
  let t₁ : I := ⟨r₁, hr₁_mem⟩
  have hIoc_sub : ∀ s : I, (t₀ : ℝ) < (s : ℝ) → (s : ℝ) ≤ r₁ → γ s ∈ rowNbhd 0 ∧ γ s ≠ rowEnd := by
    intro s hs1 hs2
    have hdist : dist s t₀ < ε := by
      rw [Subtype.dist_eq, Real.dist_eq, abs_of_pos (sub_pos.mpr hs1)]
      have : r₁ ≤ (t₀ : ℝ) + ε / 2 := min_le_right _ _
      linarith
    refine ⟨hball hdist, fun hEq ↦ ?_⟩
    have hsS : (s : ℝ) ∈ S := ⟨s.property, hEq⟩
    exact not_le_of_gt hs1 (le_csSup hSbdd hsS)
  obtain ⟨ht₁_row, ht₁_ne⟩ := hIoc_sub t₁ hr₀_lt_r₁ le_rfl
  cases hγt₁ : γ t₁ with
  | colEnd => rw [hγt₁] at ht₁_row; exact False.elim ht₁_row
  | rowEnd => exact ht₁_ne hγt₁
  | pt p =>
    rw [hγt₁] at ht₁_row
    obtain ⟨n, -, hpn⟩ := ht₁_row
    let J : Set I := {s : I | (t₀ : ℝ) < (s : ℝ) ∧ (s : ℝ) ≤ r₁}
    have hJconn : IsPreconnected J := by
      let clamp : ℝ → I := fun x ↦ ⟨max 0 (min 1 x), le_max_left _ _,
        max_le zero_le_one (min_le_left _ _)⟩
      have hclamp_cont : Continuous clamp :=
        (continuous_const.max (continuous_const.min continuous_id)).subtype_mk _
      have himg : clamp '' Ioc (t₀ : ℝ) r₁ = J := by
        ext s
        simp only [J, mem_image, mem_Ioc, mem_ofPred_eq]
        constructor
        · rintro ⟨x, ⟨hx1, hx2⟩, rfl⟩
          have hx0 : 0 ≤ x := le_trans t₀.property.1 hx1.le
          have hxle1 : x ≤ 1 := le_trans hx2 hr₁_le1
          have hceq : (clamp x : ℝ) = x := by
            dsimp [clamp]
            rw [min_eq_right hxle1, max_eq_right hx0]
          rw [hceq]
          exact ⟨hx1, hx2⟩
        · rintro ⟨hs1, hs2⟩
          refine ⟨(s : ℝ), ⟨hs1, hs2⟩, Subtype.ext ?_⟩
          dsimp [clamp]
          rw [min_eq_right s.property.2, max_eq_right s.property.1]
      exact himg ▸ isPreconnected_Ioc.image clamp hclamp_cont.continuousOn
    have hγJ_conn : IsPreconnected (γ '' J) := hJconn.image γ γ.continuous.continuousOn
    have hγJ_sub : γ '' J ⊆ hStrip n ∪ (rowNbhd 0 \ hStrip n) := by
      rintro _ ⟨s, ⟨hs1, hs2⟩, rfl⟩
      by_cases hmem : γ s ∈ hStrip n
      · exact Or.inl hmem
      · exact Or.inr ⟨(hIoc_sub s hs1 hs2).1, hmem⟩
    have hdisj : Disjoint (hStrip n) (rowNbhd 0 \ hStrip n) := disjoint_sdiff_self_right
    have hmeet : (γ '' J ∩ hStrip n).Nonempty :=
      ⟨γ t₁, ⟨t₁, ⟨hr₀_lt_r₁, le_rfl⟩, rfl⟩, hγt₁ ▸ ⟨p, hpn, rfl⟩⟩
    have hnot_meet : ¬ (γ '' J ∩ (rowNbhd 0 \ hStrip n)).Nonempty := by
      intro hmeet2
      obtain ⟨z, hzJ, hz1, hz2⟩ :=
        hγJ_conn (hStrip n) (rowNbhd 0 \ hStrip n) (isOpen_hStrip n) (isOpen_rowNbhd_diff_hStrip n)
          hγJ_sub hmeet hmeet2
      exact disjoint_left.mp hdisj hz1 hz2
    have hopen2 : IsOpen (γ ⁻¹' rowNbhd (n + 1)) := (isOpen_rowNbhd (n + 1)).preimage γ.continuous
    have ht₀_mem2 : t₀ ∈ γ ⁻¹' rowNbhd (n + 1) := by
      change γ t₀ ∈ rowNbhd (n + 1); rw [hγt₀]; trivial
    obtain ⟨δ, hδ, hball2⟩ := Metric.isOpen_iff.mp hopen2 t₀ ht₀_mem2
    let r₂ : ℝ := min r₁ ((t₀ : ℝ) + δ / 2)
    have hr₀_lt_r₂ : (t₀ : ℝ) < r₂ := lt_min hr₀_lt_r₁ (by linarith)
    have hr₂_le_r₁ : r₂ ≤ r₁ := min_le_left _ _
    let t₂ : I := ⟨r₂, le_trans t₀.property.1 hr₀_lt_r₂.le, le_trans hr₂_le_r₁ hr₁_le1⟩
    have hdist2 : dist t₂ t₀ < δ := by
      rw [Subtype.dist_eq, Real.dist_eq, abs_of_pos (sub_pos.mpr hr₀_lt_r₂)]
      have : r₂ ≤ (t₀ : ℝ) + δ / 2 := min_le_right _ _
      linarith
    have hγt₂_n1 : γ t₂ ∈ rowNbhd (n + 1) := hball2 hdist2
    have hγt₂_not_hn : γ t₂ ∉ hStrip n := by
      rintro ⟨q, hqn, hEq⟩
      rw [← hEq] at hγt₂_n1
      obtain ⟨k, hk, hkq⟩ := hγt₂_n1
      have hkn := inStrip_inj hkq hqn
      omega
    exact hnot_meet ⟨γ t₂, ⟨t₂, ⟨hr₀_lt_r₂, hr₂_le_r₁⟩, rfl⟩,
      (hIoc_sub t₂ hr₀_lt_r₂ hr₂_le_r₁).1, hγt₂_not_hn⟩

/-! ### Closed retracts -/

/-- Every vertical strip `vStrip m` is preconnected. -/
private theorem isPreconnected_vStrip (m : ℕ) : IsPreconnected (vStrip m) := by
  have heq : {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} =
      {x : ℝ≥0 | inStrip m x} ×ˢ (univ : Set ℝ≥0) := by
    ext p; simp
  have h1 : IsPreconnected {x : ℝ≥0 | inStrip m x} := by
    have himg : Real.toNNReal '' Ioo ((m : ℝ) + 1 / 2) ((m : ℝ) + 1) = {x : ℝ≥0 | inStrip m x} := by
      ext x
      simp only [mem_image, mem_Ioo, mem_ofPred_eq, inStrip]
      constructor
      · rintro ⟨r, ⟨hr1, hr2⟩, rfl⟩
        have hr0 : 0 ≤ r := by linarith [Nat.cast_nonneg (α := ℝ) m]
        rw [Real.coe_toNNReal r hr0]
        exact ⟨hr1, hr2⟩
      · rintro ⟨hx1, hx2⟩
        exact ⟨(x : ℝ), ⟨hx1, hx2⟩, Real.toNNReal_coe⟩
    exact himg ▸ isPreconnected_Ioo.image Real.toNNReal continuous_real_toNNReal.continuousOn
  have hprod : IsPreconnected {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} :=
    heq ▸ h1.prod isPreconnected_univ
  exact hprod.image pt isOpenEmbedding_pt.continuous.continuousOn

/-- Key step for `ClosedRetracts`: no retraction can have `colEnd ∈ closure A \ A` with
`ρ colEnd = rowEnd`. -/
private theorem not_colEnd_closure_diff {A : Set WalledQuadrant}
    {ρ : WalledQuadrant → WalledQuadrant} (hρ : Continuous ρ)
    (hA : ∀ x, ρ x ∈ A) (hEq : EqOn ρ id A)
    (hc_cl : colEnd ∈ closure A) (hc_not : colEnd ∉ A) (hρc : ρ colEnd = rowEnd) : False := by
  have hrA : rowEnd ∈ A := hρc ▸ hA colEnd
  have hρr : ρ rowEnd = rowEnd := hEq hrA
  have hopen1 : IsOpen (ρ ⁻¹' rowNbhd 0) := (isOpen_rowNbhd 0).preimage hρ
  obtain ⟨N, hN⟩ := (isOpen_iff.mp hopen1).2.1 (by change ρ colEnd ∈ rowNbhd 0; rw [hρc]; trivial)
  obtain ⟨a, haN, haA⟩ := mem_closure_iff.mp hc_cl (colNbhd N) (isOpen_colNbhd N) trivial
  cases a with
  | colEnd => exact hc_not haA
  | rowEnd => exact False.elim haN
  | pt p =>
    obtain ⟨m, hmN, hpm⟩ := haN
    have hρp : ρ (pt p) = pt p := hEq haA
    have hp_row : pt p ∈ rowNbhd 0 := hρp ▸ hN p ⟨m, hmN, hpm⟩
    obtain ⟨n, -, hpn⟩ := hp_row
    have hρSm_sub : ρ '' vStrip m ⊆ hStrip n ∪ (rowNbhd 0 \ hStrip n) := by
      rintro _ ⟨_, ⟨q, hqm, rfl⟩, rfl⟩
      have hq_row : ρ (pt q) ∈ rowNbhd 0 := hN q ⟨m, hmN, hqm⟩
      by_cases hmem : ρ (pt q) ∈ hStrip n
      · exact Or.inl hmem
      · exact Or.inr ⟨hq_row, hmem⟩
    have hρSm_conn : IsPreconnected (ρ '' vStrip m) :=
      (isPreconnected_vStrip m).image ρ hρ.continuousOn
    have hmeet : (ρ '' vStrip m ∩ hStrip n).Nonempty :=
      ⟨pt p, ⟨pt p, ⟨p, hpm, rfl⟩, hρp⟩, ⟨p, hpn, rfl⟩⟩
    have hnot_meet : ¬ (ρ '' vStrip m ∩ (rowNbhd 0 \ hStrip n)).Nonempty := by
      intro hmeet2
      obtain ⟨z, _, hz1, hz2⟩ :=
        hρSm_conn (hStrip n) (rowNbhd 0 \ hStrip n) (isOpen_hStrip n) (isOpen_rowNbhd_diff_hStrip n)
          hρSm_sub hmeet hmeet2
      exact hz2.2 hz1
    have hopen2 : IsOpen (ρ ⁻¹' rowNbhd (n + 1)) := (isOpen_rowNbhd (n + 1)).preimage hρ
    obtain ⟨M, hM⟩ := (isOpen_iff.mp hopen2).2.2
      (by change ρ rowEnd ∈ rowNbhd (n + 1); rw [hρr]; trivial)
    let q : ℝ≥0 × ℝ≥0 := (Real.toNNReal ((m : ℝ) + 3 / 4), Real.toNNReal ((M : ℝ) + 3 / 4))
    have hqm : inStrip m q.1 := by
      have hnn : 0 ≤ (m : ℝ) + 3 / 4 := by positivity
      change (m : ℝ) + 1 / 2 < (Real.toNNReal ((m : ℝ) + 3 / 4) : ℝ) ∧
        (Real.toNNReal ((m : ℝ) + 3 / 4) : ℝ) < (m : ℝ) + 1
      rw [Real.coe_toNNReal _ hnn]
      constructor <;> linarith
    have hqM : inStrip M q.2 := by
      have hnn : 0 ≤ (M : ℝ) + 3 / 4 := by positivity
      change (M : ℝ) + 1 / 2 < (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) ∧
        (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) < (M : ℝ) + 1
      rw [Real.coe_toNNReal _ hnn]
      constructor <;> linarith
    have hρq_n1 : ρ (pt q) ∈ rowNbhd (n + 1) := hM q ⟨M, le_rfl, hqM⟩
    have hρq_not_hn : ρ (pt q) ∉ hStrip n := by
      rintro ⟨r, hrn, hEqr⟩
      rw [← hEqr] at hρq_n1
      obtain ⟨k, hk, hkr⟩ := hρq_n1
      have hkn := inStrip_inj hkr hrn
      omega
    exact hnot_meet ⟨ρ (pt q), ⟨pt q, ⟨q, hqm, rfl⟩, rfl⟩, hN q ⟨m, hmN, hqm⟩, hρq_not_hn⟩

/-- Every retract of the walled two-ended quadrant is closed. -/
theorem closedRetracts : ClosedRetracts WalledQuadrant := by
  constructor
  intro A ρ hρ hA hEq
  rw [← closure_subset_iff_isClosed]
  intro z hz
  by_contra hzA
  have hnot_t2 : ∀ U V : Set WalledQuadrant, IsOpen U → IsOpen V →
      z ∈ U → ρ z ∈ V → ¬ Disjoint U V := by
    intro U V hU hV hzU hρzV hdisj
    have hopen : IsOpen (U ∩ ρ ⁻¹' V) := hU.inter (hV.preimage hρ)
    obtain ⟨a, ⟨haU, haV⟩, haA⟩ := mem_closure_iff.mp hz (U ∩ ρ ⁻¹' V) hopen ⟨hzU, hρzV⟩
    have hρa : ρ a = a := hEq haA
    exact disjoint_left.mp hdisj haU (hρa ▸ haV)
  have hne : z ≠ ρ z := fun h ↦ hzA (h ▸ hA z)
  cases z with
  | pt p =>
    obtain ⟨U, V, hU, hV, hpU, hρV, hUV⟩ := t2_separation_pt p hne
    exact hnot_t2 U V hU hV hpU hρV hUV
  | colEnd =>
    cases hρc : ρ colEnd with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hcV, hUV⟩ := t2_separation_pt q (hρc ▸ hne.symm)
      exact hnot_t2 V U hV hU hcV (hρc ▸ hqU) hUV.symm
    | colEnd => exact hne hρc.symm
    | rowEnd => exact not_colEnd_closure_diff hρ hA hEq hz hzA hρc
  | rowEnd =>
    cases hρr : ρ rowEnd with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hrV, hUV⟩ := t2_separation_pt q (hρr ▸ hne.symm)
      exact hnot_t2 V U hV hU hrV (hρr ▸ hqU) hUV.symm
    | rowEnd => exact hne hρr.symm
    | colEnd =>
      have hρ' : Continuous (swap ∘ ρ ∘ swap) :=
        swap.continuous.comp (hρ.comp swap.continuous)
      have hA' : ∀ x, (swap ∘ ρ ∘ swap) x ∈ swap ⁻¹' A := fun x ↦ by
        change swapFun (swapFun (ρ (swap x))) ∈ A
        rw [swapFun_involutive]
        exact hA (swap x)
      have hEq' : EqOn (swap ∘ ρ ∘ swap) id (swap ⁻¹' A) := fun x hx ↦ by
        change swapFun (ρ (swap x)) = x
        rw [hEq hx]
        exact swapFun_involutive x
      have hc_cl' : colEnd ∈ closure (swap ⁻¹' A) := by
        rw [← swap.preimage_closure]
        exact hz
      have hc_not' : colEnd ∉ swap ⁻¹' A := hzA
      have hρc' : (swap ∘ ρ ∘ swap) colEnd = rowEnd := by
        change swap (ρ rowEnd) = rowEnd
        rw [hρr]
        rfl
      exact not_colEnd_closure_diff hρ' hA' hEq' hc_cl' hc_not' hρc'

end WalledQuadrant

end TopologyByExample

end

end _Consolidated_008
