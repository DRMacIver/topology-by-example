/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster
-/
module

import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Order.Sum.Order
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.VanMillEberlein.Corson
public import TopologyByExample.Spaces.VanMillEberlein.Homogeneous
import TopologyByExample.Spaces.CompactHausdorffBatch7NyikosBella
import TopologyByExample.Spaces.FenceFanProperties
import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.SparseTwin072

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer046`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: LocalBaseProfiles.lean
section _Consolidated_001

/-!
# Local bases and three forms of connectedness

Ultraconnectedness turns a σ-locally finite basis into a countable basis.
The fan of fences shows that constancy of continuous real functions does
not suffice. In a locally arc connected zero-dimensional space the components
form a locally finite basis, and every open set is closed.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.LocalBaseProfiles

open FrontierMined Spaces.FenceFan

/-- TBE-OP-7005. The fan is pseudocompact but has uncountably many isolated points. -/
public theorem op7005 : Curated100Frontier7005 :=
  ⟨Space, inferInstance, pseudocompactSpace, sigmaLocallyFiniteBase, not_secondCountableTopology⟩

/-- TBE-OP-7094. Ultraconnectedness forces second countability and hence ccc. -/
public theorem op7094 : ¬ Curated100Frontier7094 := by
  rintro ⟨X, _, _, _, h⟩
  have : SecondCountableTopology X := LocalBaseBounds.secondCountable
  exact h countableChainCondition_of_separableSpace

/-- TBE-OP-7095. Strong connectedness allows a disjoint open family indexed by sets of reals. -/
public theorem op7095 : Curated100Frontier7095 :=
  ⟨Space, inferInstance, sigmaLocallyFiniteBase, stronglyConnectedSpace,
    not_countableChainCondition⟩

/-- TBE-OP-7452. The connected components form a locally finite basis. -/
public theorem op7452 : ¬ Curated100Frontier7452 := by
  rintro ⟨X, _, _, _, h⟩
  exact h LocalBaseBounds.sigmaLocallyFiniteBase

/-- TBE-OP-7453. Every open set is a union of components with open complement. -/
public theorem op7453 : ¬ Curated100Frontier7453 := by
  rintro ⟨X, _, _, _, h⟩
  exact h LocalBaseBounds.extremallyDisconnected

/-- TBE-OP-8516. Second countability bounds the weight. -/
public theorem op8516 : ¬ Curated100Frontier8516 := by
  rintro ⟨X, _, _, _, h⟩
  have : SecondCountableTopology X := LocalBaseBounds.secondCountable
  exact h CompactHausdorff.secondCountable_weightAtMostContinuum

/-- TBE-OP-8749. Each arm contributes a distinct singleton to any basis. -/
public theorem op8749 : Curated100Frontier8749 :=
  ⟨Space, inferInstance, sigmaLocallyFiniteBase, stronglyConnectedSpace, not_weightAtMostContinuum⟩

/-- TBE-OP-9338. Pseudocompactness still permits weight above the continuum. -/
public theorem op9338 : Curated100Frontier9338 :=
  ⟨Space, inferInstance, pseudocompactSpace, sigmaLocallyFiniteBase, not_weightAtMostContinuum⟩

/-- TBE-OP-8807. The height-zero row prevents σ-compactness. -/
public theorem op8807 : Curated100Frontier8807 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_sigmaCompactSpace⟩

/-- TBE-OP-8879. The fan lacks a countable compact cover. -/
public theorem op8879 : Curated100Frontier8879 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    fun h ↦ not_sigmaCompactSpace h.1⟩

/-- TBE-OP-8919. The apex has no compact neighbourhood. -/
public theorem op8919 : Curated100Frontier8919 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    fun h ↦ not_weaklyLocallyCompactSpace h.2⟩

/-- TBE-OP-8928. An infinite row has no accumulation point. -/
public theorem op8928 : Curated100Frontier8928 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_compactSpace⟩

/-- TBE-OP-9002. Every tail contains a closed discrete row. -/
public theorem op9002 : Curated100Frontier9002 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-9003. The height-zero row is uncountable and closed discrete. -/
public theorem op9003 : Curated100Frontier9003 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_lindelofSpace⟩

/-- TBE-OP-9278. Apex neighbourhoods have noncompact closure. -/
public theorem op9278 : Curated100Frontier9278 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_locallyRelativelyCompactSpace⟩

/-- TBE-OP-9279. The fan fails even countable compactness. -/
public theorem op9279 : Curated100Frontier9279 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_seqCompactSpace⟩

/-- TBE-OP-9476. Paracompactness permits an uncountable closed discrete row. -/
public theorem op9476 : Curated100Frontier9476 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_sigmaCompactSpace⟩

/-- TBE-OP-9798. Edge points at height zero have no accumulation point. -/
public theorem op9798 : Curated100Frontier9798 :=
  ⟨Space, inferInstance, hereditarilyParacompactSpace, stronglyConnectedSpace,
    not_limitPointCompact⟩

/-- TBE-OP-9940. No apex neighbourhood has compact closure. -/
public theorem op9940 : Curated100Frontier9940 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_locallyRelativelyCompactSpace⟩

/-- TBE-OP-9955. No compact set contains a tail. -/
public theorem op9955 : Curated100Frontier9955 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-9961. The fan is paracompact and fails the Lindelöf property. -/
public theorem op9961 : Curated100Frontier9961 :=
  ⟨Space, inferInstance, paracompactSpace, stronglyConnectedSpace,
    not_lindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.LocalBaseProfiles

end _Consolidated_001

-- Source: OrderedBlocks.lean
section _Consolidated_002

/-!
# A linearly ordered P-space with no point-finite refinement

Take the lexicographic sum of integer blocks indexed by the ordinals below
ω₂. Delete the negative integers in precisely those blocks whose index has
uncountable cofinality. Only the first points of these blocks can be
nonisolated. A countable intersection of their neighbourhoods still covers
a left-hand tail, giving a P-space.

Cover this space by bounded initial segments. A point-finite refinement
would assign to each block index i an upper bound g(i) on the indices
reached by sets containing its zero. Take an increasing ω₁-sequence of
indices, each beyond all earlier bounds. At its supremum a, any open set
containing the first point of the block must contain some earlier zero,
contradicting the bound at that zero.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.OpenProblems.Solutions.OrderedBlocks

open FrontierMined

private abbrev J : Type := (aleph 1).ord.ToType
private abbrev K : Type := (succ (aleph 1)).ord.ToType

private theorem small_bound {A B : Type} [LinearOrder B] (h : #A < Order.cof B)
    (f : A → B) : ∃ b, ∀ a, f a < b := by
  have hn : ¬IsCofinal (range f) := fun hc ↦
    h.not_ge ((Order.cof_le hc).trans mk_range_le)
  obtain ⟨b, hb⟩ := not_isCofinal_iff.mp hn
  exact ⟨b, fun a ↦ hb _ (mem_range_self a)⟩

private theorem bound_J (f : ℕ → J) : ∃ j, ∀ n, f n < j := by
  refine small_bound ?_ f
  rw [mk_nat, Ordinal.cof_toType, isRegular_aleph_one.cof_ord]
  exact aleph0_lt_aleph_one

private theorem bound_K {A : Type} (ha : #A ≤ #J) (f : A → K) :
    ∃ b, ∀ a, f a < b := by
  refine small_bound (ha.trans_lt ?_) f
  rw [mk_ord_toType, Ordinal.cof_toType, (isRegular_succ (aleph0_le_aleph 1)).cof_ord]
  exact lt_succ _

private def Good (a : K) : Prop := (∃ b, b < a) ∧
  ∀ f : ℕ → K, (∀ n, f n < a) → ∃ b < a, ∀ n, f n < b

private theorem limit (g : K → K) :
    ∃ a, Good a ∧ ∀ b < a, ∃ i < a, b < i ∧ g i < a := by
  classical
  have hJ : Nonempty J := by
    apply mk_ne_zero_iff.mp
    rw [mk_ord_toType]
    exact (aleph_pos _).ne'
  obtain ⟨j₀⟩ := hJ
  let step (j : J) (F : ∀ i, i < j → K) : K :=
    (bound_K (mk_subtype_le (· < j)) (fun i ↦ max (F i i.property) (g (F i i.property)))).choose
  let f := wellFounded_lt.fix (C := fun _ : J ↦ K) step
  have inc (i j : J) (h : i < j) : max (f i) (g (f i)) < f j := by
    rw [show f j = step j (fun k _ ↦ f k) from wellFounded_lt.fix_eq step j]
    exact (bound_K (mk_subtype_le (· < j)) (fun k ↦ max (f k) (g (f k)))).choose_spec ⟨i,h⟩
  let S := upperBounds (range f)
  have hs : S.Nonempty := by
    obtain ⟨b, hb⟩ := bound_K le_rfl f
    exact ⟨b, by rintro _ ⟨j, rfl⟩; exact (hb j).le⟩
  let a := wellFounded_lt.min S hs
  have ha : a ∈ S := wellFounded_lt.min_mem S hs
  have gt (i) : max (f i) (g (f i)) < a := by
    obtain ⟨j, hj⟩ := bound_J (fun _ ↦ i)
    exact (inc i j (hj 0)).trans_le (ha (mem_range_self _))
  have co (b) (hb : b < a) : ∃ i, b < f i := by
    by_contra! h
    exact wellFounded_lt.not_lt_min S (by rintro _ ⟨j, rfl⟩; exact h j) hb
  refine ⟨a, ⟨⟨_, gt j₀⟩, ?_⟩, ?_⟩
  · intro u hu
    choose i hi using fun n ↦ co _ (hu n)
    obtain ⟨j, hj⟩ := bound_J i
    exact ⟨f j, (le_max_left _ _).trans_lt (gt j),
      fun n ↦ (hi n).trans ((le_max_left _ _).trans_lt (inc _ _ (hj n)))⟩
  · intro b hb
    obtain ⟨j, hj⟩ := co _ hb
    exact ⟨f j, (le_max_left _ _).trans_lt (gt j), hj, (le_max_right _ _).trans_lt (gt j)⟩


private abbrev X := {p : K ×ₗ ℤ // Good (ofLex p).1 → 0 ≤ (ofLex p).2}

private noncomputable instance : TopologicalSpace X := Preorder.topology X
private instance : OrderTopology X := ⟨rfl⟩

private def idx (x : X) := (ofLex x.val).1
private def num (x : X) := (ofLex x.val).2
private def zero (a : K) : X := ⟨toLex (a, 0), fun _ ↦ le_rfl⟩

private theorem lt {x y : X} : x < y ↔ idx x < idx y ∨ idx x = idx y ∧ num x < num y :=
  Prod.Lex.lt_iff

private theorem idx_mono : Monotone idx := by
  intro x y h
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  exact (lt.mp h).elim LT.lt.le fun e ↦ e.1.le

private theorem le_of_idx {x y : X} (h : idx x = idx y) (k : num x ≤ num y) : x ≤ y :=
  Prod.Lex.le_iff.mpr (.inr ⟨h, k⟩)

private theorem left (x : X) :
    (∃ y, y < x) ∧ ∀ f : ℕ → X, (∀ n, f n < x) → ∃ y < x, ∀ n, f n ≤ y := by
  by_cases hx : Good (idx x) ∧ num x = 0
  · obtain ⟨a, ha⟩ := hx.1.1
    refine ⟨⟨zero a, lt.mpr (.inl ha)⟩, fun f hf ↦ ?_⟩
    have hh (n) : idx (f n) < idx x := by
      rcases lt.mp (hf n) with h | ⟨e,h⟩
      · exact h
      have hp : 0 ≤ num (f n) := (f n).property (show Good (idx (f n)) from e.symm ▸ hx.1)
      exact (h.not_ge (hx.2.le.trans hp)).elim
    obtain ⟨b, hb, h⟩ := hx.1.2 _ hh
    exact ⟨zero b, lt.mpr (.inl hb), fun n ↦ (lt.mpr (.inl (h n))).le⟩
  · have hprev : Good (idx x) → 0 ≤ num x - 1 := by
      intro h
      have : 0 ≤ num x := x.property h
      have : num x ≠ 0 := fun e ↦ hx ⟨h, e⟩
      omega
    let y : X := ⟨toLex (idx x, num x - 1), hprev⟩
    have hy : y < x := lt.mpr (.inr ⟨rfl, sub_one_lt _⟩)
    refine ⟨⟨_, hy⟩, fun f hf ↦ ⟨y, hy, fun n ↦ ?_⟩⟩
    rcases lt.mp (hf n) with h | ⟨e,h⟩
    · exact ((lt (x := f n) (y := y)).mpr (.inl h)).le
    · exact le_of_idx e (show num (f n) ≤ num x - 1 by omega)

private theorem tail {x y : X} (h : y < x) : Ioc y x ∈ 𝓝 x := by
  let z : X := ⟨toLex (idx x, num x + 1), fun h ↦
    (show 0 ≤ num x from x.property h).trans (le_add_of_nonneg_right zero_le_one)⟩
  have hz : x < z := lt.mpr (.inr ⟨rfl, lt_add_one _⟩)
  refine Filter.mem_of_superset (Ioo_mem_nhds h hz) fun w hw ↦ ⟨hw.1, ?_⟩
  rcases lt.mp hw.2 with h | ⟨e,h⟩
  · exact ((lt (x := w) (y := x)).mpr (.inl h)).le
  · change num w < num x + 1 at h
    exact le_of_idx e (by omega)

private instance : PSpace X where
  isOpen_of_isGδ S hs := by
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    choose f hf hsub using fun n ↦ exists_Ioc_subset_of_mem_nhds
      ((hu n).mem_nhds (mem_iInter.mp hx n)) (left x).1
    obtain ⟨y, hy, h⟩ := (left x).2 f hf
    exact Filter.mem_of_superset (tail hy) fun _ hz ↦ mem_iInter.mpr fun n ↦
      hsub n ⟨(h n).trans_lt hz.1, hz.2⟩

private instance : SequentiallyDiscreteSpace X := PSpace.sequentiallyDiscreteSpace
private instance : AnticompactSpace X := anticompactSpace_of_pSpace_of_t1Space

private theorem not_meta : ¬MetacompactSpace X := by
  intro h
  let U (x : X) := Iio x
  have ho : ∀ u ∈ range U, IsOpen u := by rintro _ ⟨x, rfl⟩; exact isOpen_Iio
  have hc : ⋃₀ range U = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    let z : X := ⟨toLex (idx x, num x + 1), fun h ↦
      (show 0 ≤ num x from x.property h).trans (le_add_of_nonneg_right zero_le_one)⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self z, lt.mpr (.inr ⟨rfl, lt_add_one _⟩)⟩
  obtain ⟨V, hv, he, hf, hr⟩ := h.pointFinite_refinement _ ho hc
  have bound (v : V) : ∃ i : K, ∀ x ∈ v.val, idx x ≤ i := by
    obtain ⟨_, ⟨y, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨idx y, fun _ hx ↦ idx_mono (le_of_lt (hs hx))⟩
  choose B hB using bound
  have hK : Nonempty K := mk_ne_zero_iff.mp (by rw [mk_ord_toType]; exact (succ_pos _).ne')
  choose g hg using fun i : K ↦ ((hf (zero i)).image B).bddAbove
  obtain ⟨a, ha, h⟩ := limit g
  obtain ⟨v, hV, hva⟩ := mem_sUnion.mp (show zero a ∈ ⋃₀ V by rw [he]; trivial)
  obtain ⟨y, hy, hsub⟩ := exists_Ioc_subset_of_mem_nhds
    ((hv v hV).mem_nhds hva) (left _).1
  have hb : idx y < a := by
    rcases lt.mp hy with h | ⟨e,h⟩
    · exact h
    exact ((show 0 ≤ num y from y.property (show Good (idx y) from e.symm ▸ ha)).not_gt h).elim
  obtain ⟨i, hi, hbi, hgi⟩ := h _ hb
  have hvi : zero i ∈ v := hsub
    ⟨lt.mpr (.inl hbi), ((lt (x := zero i) (y := zero a)).mpr (.inl hi)).le⟩
  exact hgi.not_ge ((hB ⟨v, hV⟩ _ hva).trans (hg i (mem_image_of_mem B
    (show (⟨v, hV⟩ : V) ∈ {u : V | zero i ∈ u.val} from hvi))))

private theorem not_para : ¬ParacompactSpace X := fun _ ↦ not_meta inferInstance
private theorem not_hered : ¬HereditarilyParacompactSpace X :=
  fun _ ↦ not_para CompactHausdorff.hereditarilyParacompact_paracompact

public section

/-- TBE-OP-7439. Linearly ordered, sequentially discrete, not paracompact. -/
theorem op7439 : Curated100Frontier7439 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_para⟩

/-- TBE-OP-8133. Linearly ordered, sequentially discrete, not hereditarily paracompact. -/
theorem op8133 : Curated100Frontier8133 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_hered⟩

/-- TBE-OP-8204. Linearly ordered, $P$-space, not paracompact. -/
theorem op8204 : Curated100Frontier8204 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_para⟩

/-- TBE-OP-8243. Anticompact, linearly ordered, not paracompact. -/
theorem op8243 : Curated100Frontier8243 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_para⟩

/-- TBE-OP-8515. Linearly ordered, $P$-space, not metacompact. -/
theorem op8515 : Curated100Frontier8515 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_meta⟩

/-- TBE-OP-8547. Anticompact, linearly ordered, not metacompact. -/
theorem op8547 : Curated100Frontier8547 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_meta⟩

/-- TBE-OP-8605. Linearly ordered, sequentially discrete, not metacompact. -/
theorem op8605 : Curated100Frontier8605 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_meta⟩

/-- TBE-OP-9054. Anticompact, linearly ordered, not hereditarily paracompact. -/
theorem op9054 : Curated100Frontier9054 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_hered⟩

/-- TBE-OP-9735. Linearly ordered, $P$-space, not hereditarily paracompact. -/
theorem op9735 : Curated100Frontier9735 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_hered⟩

end

end TopologyByExample.OpenProblems.Solutions.OrderedBlocks

end _Consolidated_002

-- Source: RadialQuestions.lean
section _Consolidated_003

/-!
# Two groups of questions about compact radial spaces

For radial spaces the Fréchet–Urysohn property, sequentiality and countable tightness
coincide. The separable example also witnesses the countable chain condition questions.
We keep the reverse implication out of the reductions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.RadialQuestions

open FrontierMined CompactHausdorff CompactaAndHomogeneity Cardinal

private theorem cellularity {X : Type} [TopologicalSpace X] :
    topCellularity X ≤ ℵ₀ ↔ ∀ S : Set (Set X),
      (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  constructor
  · intro h S ho hd
    apply Cardinal.mk_le_aleph0_iff.mp
    apply le_trans _ h
    refine le_csSup ?_ ⟨S, ho, hd, rfl⟩
    refine ⟨#(Set X), ?_⟩
    rintro _ ⟨T, -, -, rfl⟩
    exact Cardinal.mk_subtype_le _
  · intro h
    refine csSup_le' ?_
    rintro _ ⟨S, ho, hd, rfl⟩
    exact Cardinal.mk_le_aleph0_iff.mpr (h S ho hd)

/-- The cellularity formulation of 1776 is exactly the ccc formulation of 4820. -/
theorem op1776_iff_4820 : EgtCompactRadialCccNonFrechetZfc ↔ ChFrontier31CccAndNotFuAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hr, hm, hn⟩
    exact ⟨X, _, hc, ht, cellularity.mp hm, hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hr, cellularity.mpr hm, hn⟩

/-- On radial spaces, failure of sequentiality is equivalent to failure of countable tightness. -/
private theorem not_seq {X : Type} [TopologicalSpace X] [RadialSpace X] :
    ¬ SequentialSpace X ↔ ¬ CountablyTightSpace X :=
  not_congr ⟨fun _ ↦ sequential_countablyTight, fun _ ↦ by
    have := radial_countablyTight_frechetUrysohn (X := X)
    infer_instance⟩

private theorem not_fu {X : Type} [TopologicalSpace X] [RadialSpace X] :
    ¬ FrechetUrysohnSpace X ↔ ¬ CountablyTightSpace X :=
  not_congr ⟨fun _ ↦ sequential_countablyTight, fun _ ↦ radial_countablyTight_frechetUrysohn⟩

/-- Transfer 4820 to the tightness formulation. -/
theorem op4820_iff_4822 :
    ChFrontier31CccAndNotFuAndRadial ↔
      ChFrontier33CccAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mpr hn, hr⟩

/-- Transfer 4821 to the tightness formulation. -/
theorem op4821_iff_4822 :
    ChFrontier32CccAndNotSequentialAndRadial ↔
      ChFrontier33CccAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mpr hn, hr⟩

/-- Transfer 4841 to the tightness formulation. -/
theorem op4841_iff_4843 :
    ChFrontier40SeparableAndNotFuAndRadial ↔
      ChFrontier42SeparableAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mpr hn, hr⟩

/-- Transfer 4842 to the tightness formulation. -/
theorem op4842_iff_4843 :
    ChFrontier41SeparableAndNotSequentialAndRadial ↔
      ChFrontier42SeparableAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mpr hn, hr⟩

/-- A separable example also settles all the ccc cases. -/
theorem op4822_of_4843 (h : ChFrontier42SeparableAndNotCountTightAndRadial) :
    ChFrontier33CccAndNotCountTightAndRadial := by
  obtain ⟨X, _, hc, ht, hs, hn, hr⟩ := h
  exact ⟨X, _, hc, ht, countableChainCondition_of_separableSpace, hn, hr⟩

/-- The Nyikos–Bella compactum supplies the positive side of both groups under CH. -/
theorem op4843_of_ch (h : continuum.{0} = aleph 1) :
    ChFrontier42SeparableAndNotCountTightAndRadial :=
  ⟨NyikosBellaChRadial.Space h, inferInstance, NyikosBellaChRadial.compactSpace h,
    NyikosBellaChRadial.t2Space h, NyikosBellaChRadial.separableSpace h,
    NyikosBellaChRadial.not_countablyTightSpace h, NyikosBellaChRadial.radialSpace h⟩

end TopologyByExample.OpenProblems.Solutions.RadialQuestions

end

end _Consolidated_003

-- Source: RigidGraph.lean
section _Consolidated_004

/-!
# Large rigid spaces from a bipartite graph

Use two copies of a partially ordered set, joining a left vertex i to
a right vertex j exactly when i is not below j. The order is the disjoint
sum of an infinite well-order and the same well-order with a greatest
element. Every vertex has many neighbours, and the graph is rigid under
automorphisms preserving the two sides.

Replace each edge by the project's rigid dendrite. We choose two points
whose simultaneous deletion leaves a dense connected subset. Indeed,
a countable dense family of points can be joined to a fixed point by
countably many arcs. None has interior, since an open piece of an arc
would admit a nontrivial homeomorphism supported on that piece.

In the compact version, an edge uses one coordinate on each side of a
product of dendrites. The two coordinates vary together. Taking limits
adds the coordinate axes. The open edge interiors are exactly the points
with an open neighbourhood consisting of Gδ points. The axes obstruct
complete normality by the deleted plank argument.

In the completely metrizable version, use two copies of the Banach space
of bounded real functions on the vertex set. The distance to each endpoint
is recorded at the corresponding coordinate. This gives a closed graph
with no additional axes. Every vertex now meets uncountably many branches
in each neighbourhood, distinguishing it from the interior of an edge.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.RigidGraph

open FrontierMined

private abbrev X := RigidDendrite

attribute [local instance] RigidDendrite.compactSpace RigidDendrite.secondCountableTopology
  RigidDendrite.pathConnectedSpace RigidDendrite.rigidSpace RigidDendrite.nontrivial

private theorem fixed {f : X → X} (hc : Continuous f) (hb : Function.Bijective f) (x) :
    f x = x := by
  let e := (isHomeomorph_iff_continuous_bijective.mpr ⟨hc, hb⟩).homeomorph
  exact DFunLike.congr_fun (RigidSpace.out e) x

private theorem move {a b : I} (_h : a < b) :
    ∃ g : I → I, Continuous g ∧ Function.Bijective g ∧ ∀ t, g t ≠ t ↔ t ∈ Ioo a b := by
  let F (t : I) := max (t : ℝ) (min ((3*t - a)/2) ((t+b)/2))
  have hc : Continuous F := by unfold F; fun_prop
  have hm : StrictMono F := by
    intro x y hxy
    change (x : ℝ) < y at hxy
    unfold F
    apply max_lt
    · exact hxy.trans_le (le_max_left _ _)
    refine lt_of_lt_of_le ?_ (le_max_right _ _)
    exact lt_min (lt_of_le_of_lt (min_le_left _ _) (by linarith))
      (lt_of_le_of_lt (min_le_right _ _) (by linarith))
  have eq (t : I) : F t ≠ t ↔ t ∈ Ioo a b := by
    have H : (t : ℝ) ≤ F t := le_max_left _ _
    rw [ne_comm, ← H.lt_iff_ne, mem_Ioo]
    change _ ↔ (a : ℝ) < t ∧ (t : ℝ) < b
    unfold F
    rw [lt_max_iff, lt_min_iff, or_iff_right (lt_irrefl _)]
    constructor <;> rintro ⟨h,k⟩ <;> constructor <;> linarith
  have h₀ : F 0 = 0 := by simpa using not_not.mp ((eq 0).not.mpr (by simp))
  have h₁ : F 1 = 1 := by
    simpa only [
        Icc.coe_one] using not_not.mp ((eq 1).not.mpr (fun h ↦ (unitInterval.le_one b).not_gt h.2))
  let g : I → I := fun t ↦ ⟨F t, h₀ ▸ hm.monotone (unitInterval.nonneg t),
    h₁ ▸ hm.monotone (unitInterval.le_one t)⟩
  refine ⟨g, hc.subtype_mk _, ⟨fun _ _ e ↦ hm.injective (congrArg Subtype.val e), ?_⟩,
    fun t ↦ (not_congr Subtype.ext_iff).trans (eq t)⟩
  intro y
  obtain ⟨x, _, hx⟩ := intermediate_value_Icc (show (0 : I) ≤ 1 from zero_le_one)
    hc.continuousOn (show y.val ∈ Icc (F 0) (F 1) by rw [h₀,h₁]; exact y.property)
  exact ⟨x, Subtype.ext hx⟩

private theorem thin_arc {f : I → X} (hf : Continuous f) (hi : Function.Injective f) :
    IsNowhereDense (range f) := by
  classical
  have he := hf.isClosedEmbedding hi
  rw [IsNowhereDense, he.isClosed_range.closure_eq]
  by_contra hn
  obtain ⟨x,hx⟩ := ne_empty_iff_nonempty.mp hn
  obtain ⟨t,rfl⟩ := interior_subset hx
  obtain ⟨a,b,hab,hs⟩ :=
    (isOpen_interior.preimage hf).exists_Ioo_subset ⟨t,hx⟩
  obtain ⟨g,hc,hb,hg⟩ := move hab
  have ho : IsOpen (f '' Ioo a b) := by
    obtain ⟨U, hu, hu'⟩ := he.isInducing.image_eq_isOpen_inter_range isOpen_Ioo
    rw [hu']
    have sub : U ∩ range f ⊆ interior (range f) := by
      rw [← hu']
      exact image_subset_iff.mpr hs
    rw [show U ∩ range f = U ∩ interior (range f) from
      Subset.antisymm (subset_inter inter_subset_left sub)
        (inter_subset_inter_right U interior_subset)]
    exact hu.inter isOpen_interior
  let e := he.isEmbedding.toHomeomorph
  let H (z : X) := if h : z ∈ range f then f (g (e.symm ⟨z,h⟩)) else z
  have ha (u) : H (f u) = f (g u) := by
    unfold H
    rw [dite_eq_left (mem_range_self u)]
    exact congrArg (f ∘ g) (e.symm_apply_apply u)
  have hd (z) (hz : z ∉ range f) : H z = z := dite_eq_right hz
  have hcH : Continuous H := by
    have hr : ContinuousOn H (range f) := by
      refine continuousOn_iff_continuous_domRestrict.mpr
        ((hf.comp (hc.comp e.symm.continuous)).congr ?_)
      rintro ⟨_,u,rfl⟩
      exact (congrArg (f ∘ g) (e.symm_apply_apply u)).trans (ha u).symm
    have hs : ContinuousOn H (f '' Ioo a b)ᶜ := by
      refine continuous_id.continuousOn.congr ?_
      intro z hz
      by_cases h : z ∈ range f
      · obtain ⟨u,rfl⟩ := h
        rw [ha, not_not.mp ((hg u).not.mpr (fun h ↦ hz (mem_image_of_mem f h)))]
        rfl
      exact hd z h
    have h := hr.union_of_isClosed hs he.isClosed_range ho.isClosed_compl
    rw [show range f ∪ (f '' Ioo a b)ᶜ = univ from
      eq_univ_of_forall fun z ↦ (em (z ∈ f '' Ioo a b)).imp
        (fun h ↦ image_subset_range _ _ h) id] at h
    exact continuousOn_univ.mp h
  have hbH : Function.Bijective H := by
    constructor
    · intro x y h
      by_cases hx : x ∈ range f
      · obtain ⟨u,rfl⟩ := hx
        rw [ha] at h
        by_cases hy : y ∈ range f
        · obtain ⟨v,rfl⟩ := hy
          rw [ha] at h
          exact congrArg f (hb.1 (hi h))
        rw [hd _ hy] at h
        exact (hy ⟨_,h⟩).elim
      rw [hd _ hx] at h
      by_cases hy : y ∈ range f
      · obtain ⟨v,rfl⟩ := hy
        rw [ha] at h
        exact (hx ⟨_,h.symm⟩).elim
      rwa [hd _ hy] at h
    · intro z
      by_cases hz : z ∈ range f
      · obtain ⟨v,rfl⟩ := hz
        obtain ⟨u,rfl⟩ := hb.2 v
        exact ⟨_,ha u⟩
      exact ⟨z,hd z hz⟩
  obtain ⟨u,hu⟩ := exists_between hab
  exact (hg u).mpr hu (hi ((ha u).symm.trans (fixed hcH hbH _)))


private theorem anchors : ∃ a b : X, a ≠ b ∧ Dense {x | x ≠ a ∧ x ≠ b} ∧
    IsPreconnected {x | x ≠ a ∧ x ≠ b} := by
  have ha : InjectivelyPathConnectedSpace X := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  let r := denseSeq X 0
  have join (x : X) : ∃ U : Set X, r ∈ U ∧ x ∈ U ∧ IsPreconnected U ∧ IsNowhereDense U := by
    by_cases h : r = x
    · subst x
      obtain ⟨y,hy⟩ := exists_ne r
      obtain ⟨f,hf⟩ := ha.exists_injective_path _ _ hy.symm
      exact ⟨range f, ⟨0,f.source⟩, ⟨0,f.source⟩, isPreconnected_range f.continuous,
        thin_arc f.continuous hf⟩
    obtain ⟨f,hf⟩ := ha.exists_injective_path _ _ h
    exact ⟨range f, ⟨0,f.source⟩, ⟨1,f.target⟩, isPreconnected_range f.continuous,
      thin_arc f.continuous hf⟩
  choose U hr hx hu hn using fun n ↦ join (denseSeq X n)
  have hd : Dense (⋃ n, U n) :=
    (show Dense (range (denseSeq X)) from denseRange_denseSeq X).mono (by
      rintro _ ⟨n,rfl⟩; exact mem_iUnion.mpr ⟨_,hx n⟩)
  have hc : IsPreconnected (⋃ n, U n) := isPreconnected_iUnion ⟨r, mem_iInter.mpr hr⟩ hu
  have hm : IsMeagre (⋃ n, U n) := isMeagre_iUnion fun n ↦ (hn n).isMeagre
  have hd' : Dense (⋃ n, U n)ᶜ := dense_of_mem_residual hm
  obtain ⟨a,ha⟩ := hd'.nonempty
  obtain ⟨y,hy⟩ := exists_ne a
  obtain ⟨b,hb,hb'⟩ := hd'.inter_open_nonempty _ isClosed_singleton.isOpen_compl ⟨y,hy⟩
  have hs : (⋃ n, U n) ⊆ {x | x ≠ a ∧ x ≠ b} :=
    fun x hx ↦ ⟨fun h ↦ ha (h ▸ hx), fun h ↦ hb' (h ▸ hx)⟩
  exact ⟨a,b,Ne.symm hb, hd.mono hs, hc.subset_closure hs (fun x _ ↦ hd x)⟩

private noncomputable def a : X := anchors.choose
private noncomputable def b : X := anchors.choose_spec.choose
private def inner : Set X := {x | x ≠ a ∧ x ≠ b}
private theorem ab : a ≠ b := anchors.choose_spec.choose_spec.1
private theorem dense_inner : Dense inner := anchors.choose_spec.choose_spec.2.1
private theorem conn_inner : IsPreconnected inner := anchors.choose_spec.choose_spec.2.2

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType
private abbrev P := J ⊕ WithTop J

private theorem large : 2 ^ 𝔠 < #J := by
  rw [mk_ord_toType]
  exact Order.lt_succ _

private instance : Uncountable J := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large)

private instance : NoMaxOrder J := by
  refine ⟨fun i ↦ ?_⟩
  by_contra! h
  have hco : IsCofinal ({i} : Set J) := fun j ↦ ⟨i,rfl,h j⟩
  have hle := Order.cof_le hco
  rw [mk_singleton, Ordinal.cof_toType,
    (isRegular_succ (aleph0_lt_continuum.le.trans (cantor _).le)).cof_ord] at hle
  rw [← mk_ord_toType (Order.succ ((2 : Cardinal) ^ 𝔠))] at hle
  exact (aleph0_lt_mk_iff.mpr (inferInstance : Uncountable J)).not_ge
    (hle.trans one_le_aleph0)

private def rel (i j : P) := ¬i ≤ j

private theorem many (i : P) : ∃ f : J → P, Function.Injective f ∧
    ∀ j, rel i (f j) ∧ rel (f j) i := by
  cases i with
  | inl i =>
    exact ⟨fun j ↦ Sum.inr (j : WithTop J), Sum.inr_injective.comp WithTop.coe_injective,
      fun j ↦ by simp [rel]⟩
  | inr i => exact ⟨Sum.inl, Sum.inl_injective, fun j ↦ by simp [rel]⟩


private theorem order_fixed (e : P ≃o P) (i : P) : e i = i := by
  let z : P := Sum.inr ⊤
  have ez : e z = z := by
    have hm (j : P) (hj : e z ≤ j) : j ≤ e z := by
      obtain ⟨k,rfl⟩ := e.surjective j
      rw [e.le_iff_le] at hj ⊢
      cases k <;> simp [z] at *
    cases h : e z with
    | inl x =>
      obtain ⟨y,hy⟩ := exists_gt x
      have k := hm (.inl y) (by rw [h]; exact Sum.inl_le_inl_iff.mpr hy.le)
      rw [h] at k
      exact (hy.not_ge (Sum.inl_le_inl_iff.mp k)).elim
    | inr x =>
      have k := hm z (by rw [h]; exact Sum.inr_le_inr_iff.mpr le_top)
      rw [h] at k
      exact congrArg Sum.inr (top_unique (Sum.inr_le_inr_iff.mp k))
  have cmp (i j : P) : toLex i ≤ toLex j ↔ i ≤ j ∨ (¬ i ≤ z) ∧ j ≤ z := by
    cases i <;> cases j <;> simp [z]
  let e' : Lex P ≃o Lex P := {
    toEquiv := (toLex.symm.trans e.toEquiv).trans toLex
    map_rel_iff' := by
      intro x y
      change toLex (e (ofLex x)) ≤ toLex (e (ofLex y)) ↔ toLex (ofLex x) ≤ toLex (ofLex y)
      rw [cmp, cmp, ← ez]
      simp only [e.le_iff_le]
      rw [ez] }
  exact congrArg ofLex (DFunLike.congr_fun (Subsingleton.elim e' (OrderIso.refl _)) (toLex i))

private theorem graph_fixed (l r : P → P) (hl : Function.Surjective l)
    (hr : Function.Surjective r) (h : ∀ i j, rel (l i) (r j) ↔ rel i j) :
    (∀ i, l i = i) ∧ ∀ i, r i = i := by
  have hc (i j) : l i ≤ r j ↔ i ≤ j := not_iff_not.mp (h i j)
  have hm : Monotone l := by
    intro i j hij
    obtain ⟨k,hk⟩ := hr (l j)
    exact hk ▸ (hc _ _).mpr (hij.trans ((hc _ k).mp hk.ge))
  have eq (i) : l i = r i := by
    obtain ⟨k,hk⟩ := hl (r i)
    exact le_antisymm ((hc i i).mpr le_rfl) (hk ▸ hm ((hc k i).mp hk.le))
  have ho (i j) : l i ≤ l j ↔ i ≤ j := by rw [eq j, hc]
  have hi : Function.Injective l := fun i j h ↦
    le_antisymm ((ho i j).mp h.le) ((ho j i).mp h.ge)
  let e : P ≃o P := ⟨Equiv.ofBijective l ⟨hi,hl⟩, fun {i j} ↦ ho i j⟩
  exact ⟨order_fixed e, fun i ↦ (eq i).symm.trans (order_fixed e i)⟩


private abbrev Edge := {e : P × P // rel e.1 e.2}

private structure Frame (Y : Type) [TopologicalSpace Y] where
  line : Edge → X → Y
  left : P → Y
  right : P → Y
  injL : Function.Injective left
  injR : Function.Injective right
  first : ∀ e, line e b = left e.val.1
  second : ∀ e, line e a = right e.val.2
  emb : ∀ e, IsEmbedding (line e)
  op : ∀ e, IsOpen (line e '' inner)
  unique : ∀ e f, (line e '' inner ∩ line f '' inner).Nonempty → e = f
  inv : ∀ h : Y ≃ₜ Y, ∀ e, ∀ x ∈ inner, ∃ d, h (line e x) ∈ line d '' inner
  dense : Dense (⋃ e, range (line e))

namespace Frame

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] (F : Frame Y)

omit [T2Space Y] in
private theorem target (h : Y ≃ₜ Y) (e) :
    ∃ d, ∀ x ∈ inner, h (F.line e x) ∈ F.line d '' inner := by
  obtain ⟨x,hx⟩ := dense_inner.nonempty
  obtain ⟨d,hd⟩ := F.inv h e x hx
  let U := F.line d '' inner
  let V := ⋃ f ≠ d, F.line f '' inner
  let S := (h ∘ F.line e) '' inner
  have hs : IsPreconnected S :=
    conn_inner.image _ (h.continuous.comp (F.emb e).continuous).continuousOn
  have dis : Disjoint U V := by
    refine disjoint_left.mpr fun y hy hv ↦ ?_
    obtain ⟨f,hf,h⟩ := mem_iUnion₂.mp hv
    exact hf (F.unique _ _ ⟨_,h,hy⟩)
  have sub : S ⊆ U ∪ V := by
    rintro _ ⟨y,hy,rfl⟩
    obtain ⟨f,hf⟩ := F.inv h e y hy
    by_cases k : f = d
    · subst f; exact .inl hf
    exact .inr (mem_iUnion₂.mpr ⟨_,k,hf⟩)
  have hsub := hs.subset_left_of_subset_union (F.op d)
    (isOpen_iUnion fun f ↦ isOpen_iUnion fun _ ↦ F.op f) dis sub ⟨_,mem_image_of_mem _ hx,hd⟩
  exact ⟨d, fun _ hy ↦ hsub (mem_image_of_mem _ hy)⟩

private theorem extend (h : Y ≃ₜ Y) {e d}
    (he : ∀ x ∈ inner, h (F.line e x) ∈ F.line d '' inner) :
    ∀ x, h (F.line e x) ∈ range (F.line d) := by
  have hc : IsClosed {x | h (F.line e x) ∈ range (F.line d)} :=
    (isCompact_range (F.emb d).continuous).isClosed.preimage
      (h.continuous.comp (F.emb e).continuous)
  have hs : inner ⊆ {x | h (F.line e x) ∈ range (F.line d)} :=
    fun x hx ↦ image_subset_range (F.line d) inner (he x hx)
  exact fun x ↦ closure_minimal hs hc (dense_inner x)

private theorem maps (h : Y ≃ₜ Y) (e) : ∃ d, ∀ x, h (F.line e x) = F.line d x := by
  obtain ⟨d,hd⟩ := F.target h e
  obtain ⟨e',he'⟩ := F.target h.symm d
  obtain ⟨x,hx⟩ := dense_inner.nonempty
  obtain ⟨y,hy,he⟩ := hd x hx
  have hy' := he' y hy
  rw [he, h.symm_apply_apply] at hy'
  have : e' = e := F.unique _ _ ⟨_,hy',mem_image_of_mem _ hx⟩
  subst e'
  choose f hf using F.extend h hd
  have hc : Continuous f := (F.emb d).isInducing.continuous_iff.mpr
    ((h.continuous.comp (F.emb e).continuous).congr (fun x ↦ (hf x).symm))
  have hi : Function.Injective f := by
    intro x y eq
    apply (F.emb e).injective
    apply h.injective
    rw [← hf, ← hf, eq]
  have hs : Function.Surjective f := by
    intro y
    obtain ⟨x,hx⟩ := F.extend h.symm he' y
    refine ⟨x, (F.emb d).injective ?_⟩
    rw [hf, hx, h.apply_symm_apply]
  exact ⟨d, fun x ↦ (hf x).symm.trans (congrArg _ (fixed hc ⟨hi,hs⟩ x))⟩

private theorem vertices (h : Y ≃ₜ Y) : ∃ l r : P → P,
    (∀ i, h (F.left i) = F.left (l i)) ∧ ∀ i, h (F.right i) = F.right (r i) := by
  have both (i : P) : ∃ j k, h (F.left i) = F.left j ∧ h (F.right i) = F.right k := by
    obtain ⟨f,_,hf⟩ := many i
    obtain ⟨t⟩ := (inferInstance : Nonempty J)
    obtain ⟨d,hd⟩ := F.maps h ⟨(i,f t),(hf t).1⟩
    obtain ⟨e,he⟩ := F.maps h ⟨(f t,i),(hf t).2⟩
    exact ⟨_,_,by simpa only [F.first] using hd b, by simpa only [F.second] using he a⟩
  choose l r hl hr using both
  exact ⟨l,r,hl,hr⟩

include F in
private theorem rigid : RigidSpace Y := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨l,r,hl,hr⟩ := F.vertices h
  obtain ⟨l',r',hl',hr'⟩ := F.vertices h.symm
  have el (i) : l (l' i) = i := F.injL (by rw [← hl, ← hl', h.apply_symm_apply])
  have er (i) : r (r' i) = i := F.injR (by rw [← hr, ← hr', h.apply_symm_apply])
  have rels (i j) : rel (l i) (r j) ↔ rel i j := by
    constructor
    · intro H
      obtain ⟨e,he⟩ := F.maps h.symm ⟨(l i,r j),H⟩
      have ei : e.val.1 = i := F.injL (by
        rw [← F.first, ← he, F.first]
        exact (congrArg h.symm (hl i).symm).trans (h.symm_apply_apply _))
      have ej : e.val.2 = j := F.injR (by
        rw [← F.second, ← he, F.second]
        exact (congrArg h.symm (hr j).symm).trans (h.symm_apply_apply _))
      rw [← ei,← ej]
      exact e.property
    · intro H
      obtain ⟨e,he⟩ := F.maps h ⟨(i,j),H⟩
      have ei : e.val.1 = l i := F.injL (by rw [← F.first, ← he, F.first]; exact hl i)
      have ej : e.val.2 = r j := F.injR (by rw [← F.second, ← he, F.second]; exact hr j)
      rw [← ei,← ej]
      exact e.property
  obtain ⟨leq,req⟩ := graph_fixed l r (fun i ↦ ⟨_,el i⟩) (fun i ↦ ⟨_,er i⟩) rels
  have heq : (h : Y → Y) = id := by
    refine Continuous.ext_on F.dense h.continuous continuous_id ?_
    intro y hy
    obtain ⟨e,x,rfl⟩ := mem_iUnion.mp hy
    obtain ⟨d,hd⟩ := F.maps h e
    have hde : d = e := by
      refine Subtype.ext (Prod.ext (F.injL ?_) (F.injR ?_))
      · rw [← F.first, ← hd, F.first, hl, leq]
      · rw [← F.second, ← hd, F.second, hr, req]
    subst d
    exact hd x
  exact Homeomorph.ext fun x ↦ congrFun heq x

end Frame


private abbrev T := (P → X) × (P → X)

private def thin (c : X) (f : P → X) : Prop := ∀ i j, f i ≠ c → f j ≠ c → i = j

private def space : Set T := {z | thin a z.1 ∧ thin b z.2 ∧ ∀ i j, z.1 i ≠ a → z.2 j ≠ b →
  rel i j ∧ z.1 i = z.2 j}

private theorem closed_all {Z ι : Type} [TopologicalSpace Z] {p : ι → Z → Prop}
    (h : ∀ i, IsClosed {z | p i z}) : IsClosed {z | ∀ i, p i z} := by
  rw [show {z | ∀ i, p i z} = ⋂ i, {z | p i z} by ext; simp only [mem_ofPred_eq, mem_iInter]]
  exact isClosed_iInter h

private theorem closed_thin (c : X) : IsClosed {f | thin c f} := by
  refine closed_all (fun i ↦ closed_all fun j ↦ ?_)
  by_cases h : i = j
  · simp only [h, ne_eq, implies_true, ofPred_true, isClosed_univ]
  rw [show {f : P → X | f i ≠ c → f j ≠ c → i = j} =
      {f | f i = c} ∪ {f | f j = c} by ext; simp [h]; tauto]
  exact (isClosed_eq (continuous_apply _) continuous_const).union
    (isClosed_eq (continuous_apply _) continuous_const)

private instance : CompactSpace space := by
  apply isCompact_iff_compactSpace.mp
  refine IsClosed.isCompact ?_
  unfold space
  rw [ofPred_and, ofPred_and]
  refine ((closed_thin a).preimage continuous_fst).inter
    (((closed_thin b).preimage continuous_snd).inter ?_)
  refine closed_all (fun i ↦ closed_all fun j ↦ ?_)
  rw [show {z : T | z.1 i ≠ a → z.2 j ≠ b → rel i j ∧ z.1 i = z.2 j} =
    {z | z.1 i = a} ∪ {z | z.2 j = b} ∪ ({_z : T | rel i j} ∩ {z | z.1 i = z.2 j}) by
      ext; simp only [ne_eq, mem_ofPred_eq, mem_union, mem_inter_iff]; tauto]
  have hf : Continuous fun z : T ↦ z.1 i := (continuous_apply i).comp continuous_fst
  have hg : Continuous fun z : T ↦ z.2 j := (continuous_apply j).comp continuous_snd
  have ht : IsClosed {_z : T | rel i j} := by by_cases h : rel i j <;> simp [h]
  exact ((isClosed_eq hf continuous_const).union (isClosed_eq hg continuous_const)).union
    (ht.inter (isClosed_eq hf hg))

private noncomputable def spike (c : X) (i : P) (x : X) (k : P) :=
  open Classical in if k = i then x else c

@[simp] private theorem at_idx (c : X) (i : P) (x : X) : spike c i x i = x := by simp [spike]

@[simp] private theorem spike_const (c : X) (i : P) : spike c i c = fun _ ↦ c := by
  funext; simp only [spike, ite_self]

private theorem idx {c x : X} {i j : P} (h : spike c i x j ≠ c) : j = i := by
  by_contra hn
  exact h (by simp only [spike, hn, ↓reduceIte])

private theorem thin_spike (c : X) (i : P) (x : X) : thin c (spike c i x) :=
  fun _ _ h k ↦ (idx h).trans (idx k).symm

private theorem eq_spike {f : P → X} {c : X} {i : P} (h : thin c f) (hi : f i ≠ c) :
    f = spike c i (f i) := by
  funext j
  by_cases hj : f j = c
  · have hn : j ≠ i := fun he ↦ hi (he ▸ hj)
    simp only [hj, spike, hn, ↓reduceIte]
  rw [h j i hj hi, at_idx]

private theorem cont_spike (c : X) (i : P) : Continuous (spike c i) := by
  refine continuous_pi fun j ↦ ?_
  by_cases h : j = i
  · simp only [spike, h, ite_true]; fun_prop
  · simp only [spike, ite_eq_right h]; fun_prop

private noncomputable def row (i : P) (x : X) : space :=
  ⟨(spike a i x,fun _ ↦ b), thin_spike _ _ _, fun _ _ h ↦ (h rfl).elim,
    fun _ _ _ h ↦ (h rfl).elim⟩

private noncomputable def col (j : P) (x : X) : space :=
  ⟨(fun _ ↦ a,spike b j x), (fun _ _ h ↦ (h rfl).elim), thin_spike _ _ _,
    fun _ _ h ↦ (h rfl).elim⟩

private noncomputable def line (e : Edge) (x : X) : space :=
  ⟨(spike a e.val.1 x,spike b e.val.2 x), thin_spike _ _ _, thin_spike _ _ _, by
    intro i j hi hj
    change spike _ _ _ _ ≠ _ at hi hj
    rw [idx hi, idx hj]
    exact ⟨e.property, (at_idx _ _ _).trans (at_idx _ _ _).symm⟩⟩

private theorem line_cont (e) : Continuous (line e) :=
  ((cont_spike _ _).prodMk (cont_spike _ _)).subtype_mk _

private theorem line_inj (e) : Function.Injective (line e) := by
  intro x y h
  have he := congrArg (fun z : space ↦ z.val.1 e.val.1) h
  simpa only [line, at_idx] using he

private theorem row_inj {x} (hx : x ≠ a) : Function.Injective (fun i ↦ row i x) := by
  intro i j h
  apply idx (c := a) (x := x)
  have he := congrArg (fun z : space ↦ z.val.1 i) h
  simpa only [ne_eq, row] using (show (row j x).val.1 i ≠ a from he ▸ (by simpa? [row] using hx))

private theorem col_inj {x} (hx : x ≠ b) : Function.Injective (fun j ↦ col j x) := by
  intro i j h
  apply idx (c := b) (x := x)
  have he := congrArg (fun z : space ↦ z.val.2 i) h
  simpa only [ne_eq, col] using (show (col j x).val.2 i ≠ b from he ▸ (by simpa? [col] using hx))

private theorem cell {e : Edge} {z : space} :
    z ∈ line e '' inner ↔ z.val.1 e.val.1 ≠ a ∧ z.val.2 e.val.2 ≠ b := by
  constructor
  · rintro ⟨x,hx,rfl⟩
    simpa only [line, at_idx, ne_eq, inner, mem_ofPred_eq] using hx
  · rintro ⟨h,k⟩
    have he := (z.property.2.2 _ _ h k).2
    refine ⟨_,⟨h,he ▸ k⟩,Subtype.ext (Prod.ext (eq_spike z.property.1 h).symm ?_)⟩
    change spike _ _ _ = _
    rw [he, ← eq_spike z.property.2.1 k]

private theorem cell_open (e : Edge) : IsOpen (line e '' inner) := by
  rw [show line e '' inner = {z : space | z.val.1 e.val.1 ≠ a ∧ z.val.2 e.val.2 ≠ b} from
    Set.ext (fun _ ↦ cell)]
  exact (isClosed_eq ((continuous_apply _).comp continuous_subtypeVal.fst)
    continuous_const).isOpen_compl.inter
    (isClosed_eq ((continuous_apply _).comp continuous_subtypeVal.snd)
      continuous_const).isOpen_compl

private theorem unique (e d : Edge) (h : (line e '' inner ∩ line d '' inner).Nonempty) : e = d := by
  obtain ⟨z,he,hd⟩ := h
  exact Subtype.ext (Prod.ext (z.property.1 _ _ (cell.mp he).1 (cell.mp hd).1)
    (z.property.2.1 _ _ (cell.mp he).2 (cell.mp hd).2))


private theorem axes (z : space) (hz : ¬∃ e, z ∈ line e '' inner) :
    (∃ i x, x ≠ b ∧ z = row i x) ∨ (∃ j x, x ≠ a ∧ z = col j x) ∨
      (∃ i, z = row i b) ∨ (∃ j, z = col j a) := by
  by_cases h : ∃ i, z.val.1 i ≠ a
  · obtain ⟨i,hi⟩ := h
    have he : z = row i (z.val.1 i) := by
      refine Subtype.ext (Prod.ext (eq_spike z.property.1 hi) (funext fun j ↦ ?_))
      by_contra hj
      exact hz ⟨⟨(i,j),(z.property.2.2 _ _ hi hj).1⟩,cell.mpr ⟨hi,hj⟩⟩
    by_cases e : z.val.1 i = b
    · exact .inr (.inr (.inl ⟨i,he.trans (congrArg _ e)⟩))
    exact .inl ⟨i,_,e,he⟩
  push Not at h
  by_cases k : ∃ j, z.val.2 j ≠ b
  · obtain ⟨j,hj⟩ := k
    have he : z = col j (z.val.2 j) :=
      Subtype.ext (Prod.ext (funext h) (eq_spike z.property.2.1 hj))
    by_cases e : z.val.2 j = a
    · exact .inr (.inr (.inr ⟨j,he.trans (congrArg _ e)⟩))
    exact .inr (.inl ⟨j,_,e,he⟩)
  push Not at k
  obtain ⟨i⟩ := (inferInstance : Nonempty P)
  exact .inl ⟨i,a,ab,Subtype.ext (Prod.ext ((funext h).trans (spike_const a i).symm)
    (funext k))⟩

private theorem limit_spike {f : J → P} (hf : Function.Injective f) (c x : X) :
    Tendsto (fun t ↦ spike c (f t) x) cofinite (𝓝 (fun _ ↦ c)) := by
  refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [((finite_singleton j).preimage hf.injOn).compl_mem_cofinite] with t ht
  exact (not_not.mp fun h ↦ ht (show f t = j from (idx (Ne.symm h)).symm))

private def Approachable (z : space) :=
  ∃ F : J → space, Tendsto F cofinite (𝓝 z) ∧ ∀ t, F t ≠ z ∧ ∃ e, F t ∈ range (line e)

private theorem approach :
    (∀ i x, x ≠ b → Approachable (row i x)) ∧
      ∀ j x, x ≠ a → Approachable (col j x) := by
  have L (i : P) : ∃ f : J → P, Function.Injective f ∧ ∀ j, rel i (f j) := by
    obtain ⟨f,hi,h⟩ := many i
    exact ⟨f,hi,fun j ↦ (h j).1⟩
  have R (j : P) : ∃ f : J → P, Function.Injective f ∧ ∀ i, rel (f i) j := by
    obtain ⟨f,hi,h⟩ := many j
    exact ⟨f,hi,fun i ↦ (h i).2⟩
  have row_aux (i) (x : X) (hx : x ≠ b) :
      ∃ F : J → space, Tendsto F cofinite (𝓝 (row i x)) ∧
        ∀ t, F t ≠ row i x ∧ ∃ e, F t ∈ range (line e) := by
    obtain ⟨f,hi,hf⟩ := L i
    let E (t : J) : Edge := ⟨(i, f t), hf t⟩
    refine ⟨fun t ↦ line (E t) x, tendsto_subtype_rng.mpr
      (tendsto_const_nhds.prodMk_nhds (limit_spike hi b x)), fun t ↦
      ⟨fun ht ↦ hx ?_, E t, x, rfl⟩⟩
    simpa [line,E,row] using congrArg (fun z : space ↦ z.val.2 (f t)) ht
  have col_aux (j) (x : X) (hx : x ≠ a) :
      ∃ F : J → space, Tendsto F cofinite (𝓝 (col j x)) ∧
        ∀ t, F t ≠ col j x ∧ ∃ e, F t ∈ range (line e) := by
    obtain ⟨f,hi,hf⟩ := R j
    let E (t : J) : Edge := ⟨(f t, j), hf t⟩
    refine ⟨fun t ↦ line (E t) x, tendsto_subtype_rng.mpr
      ((limit_spike hi a x).prodMk_nhds tendsto_const_nhds), fun t ↦
      ⟨fun ht ↦ hx ?_, E t, x, rfl⟩⟩
    simpa [line,E,col] using congrArg (fun z : space ↦ z.val.1 (f t)) ht
  exact ⟨row_aux,col_aux⟩

private theorem axis_closure (z : space) (hz : ¬∃ e, z ∈ line e '' inner) :
    z ∈ closure {y | Approachable y} := by
  rcases axes z hz with ⟨i,x,hx,rfl⟩ | ⟨j,x,hx,rfl⟩ | ⟨i,rfl⟩ | ⟨j,rfl⟩
  · exact subset_closure (approach.1 _ _ hx)
  · exact subset_closure (approach.2 _ _ hx)
  · have hc : Continuous (row i) :=
      ((cont_spike _ _).prodMk continuous_const).subtype_mk _
    exact closure_mono (show row i '' inner ⊆ {y | Approachable y} by
      rintro _ ⟨x,hx,rfl⟩; exact approach.1 _ _ hx.2)
      (image_closure_subset_closure_image hc (mem_image_of_mem _ (dense_inner b)))
  · have hc : Continuous (col j) :=
      (continuous_const.prodMk (cont_spike _ _)).subtype_mk _
    exact closure_mono (show col j '' inner ⊆ {y | Approachable y} by
      rintro _ ⟨x,hx,rfl⟩; exact approach.2 _ _ hx.1)
      (image_closure_subset_closure_image hc (mem_image_of_mem _ (dense_inner a)))

private theorem no_gdelta (z : space) (hz : Approachable z) : ¬IsGδ ({z} : Set space) := by
  rintro h
  obtain ⟨U,hu,he⟩ := h.eq_iInter_nat
  obtain ⟨F,hf,hs⟩ := hz
  have hc (n : ℕ) : (F ⁻¹' U n)ᶜ.Countable :=
    (mem_cofinite.mp (hf ((hu n).mem_nhds (mem_iInter.mp (he ▸ mem_singleton z) n)))).countable
  obtain ⟨t,ht⟩ : ∃ t, t ∉ ⋃ n, (F ⁻¹' U n)ᶜ := by
    by_contra! h
    exact not_countable_univ ((countable_iUnion hc).mono fun t _ ↦ h t)
  apply (hs t).1
  change F t ∈ ({z} : Set space)
  rw [he]
  exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦ ht (mem_iUnion.mpr ⟨n,hn⟩)

private theorem cell_gdelta (e) (x) (hx : x ∈ inner) :
    IsGδ ({line e x} : Set space) := by
  let f (z : space) := z.val.1 e.val.1
  have hf : Continuous f := (continuous_apply _).comp continuous_subtypeVal.fst
  have he : ({line e x} : Set space) = (line e '' inner) ∩ f ⁻¹' {x} := by
    ext z
    constructor
    · rintro rfl
      exact ⟨mem_image_of_mem _ hx,at_idx _ _ _⟩
    · rintro ⟨⟨y,_,rfl⟩,hy⟩
      change f (line e y) = x at hy
      rw [← hy]
      exact congrArg _ (at_idx a e.val.1 y).symm
  rw [he]
  exact (cell_open e).isGδ.inter (isClosed_singleton.isGδ.preimage hf)

private noncomputable def compactFrame : Frame space where
  line := line
  left i := row i b
  right j := col j a
  injL := row_inj ab.symm
  injR := col_inj ab
  first e := by apply Subtype.ext; simp only [line, spike_const, row]
  second e := by apply Subtype.ext; simp only [line, spike_const, col]
  emb e := ((line_cont e).isClosedEmbedding (line_inj e)).isEmbedding
  op := cell_open
  unique := unique
  inv h e x hx := by
    by_contra hn
    obtain ⟨z, ⟨y,⟨w,hw,rfl⟩,rfl⟩, hz⟩ := mem_closure_iff.mp (axis_closure _ hn) _
      (h.isOpenMap _ (cell_open e)) (mem_image_of_mem _ (mem_image_of_mem _ hx))
    apply no_gdelta _ hz
    rw [show ({h (line e w)} : Set space) = h.symm ⁻¹' {line e w} by
      ext u; simp only [mem_singleton_iff, mem_preimage, h.symm_apply_eq]]
    exact (cell_gdelta _ _ hw).preimage h.symm.continuous
  dense z := by
    by_cases h : ∃ e, z ∈ line e '' inner
    · obtain ⟨e,he⟩ := h
      exact subset_closure (mem_iUnion.mpr ⟨e,image_subset_range _ _ he⟩)
    refine closure_minimal ?_ isClosed_closure (axis_closure z h)
    rintro y ⟨F,hf,hs⟩
    exact mem_closure_of_tendsto hf (Eventually.of_forall fun t ↦
      mem_iUnion.mpr (hs t).2)

private instance : RigidSpace space := compactFrame.rigid

private abbrev Γ := Bool × P × ℕ

private noncomputable def code (z : space) (t : Γ) : ℝ := if t.1 then
    ((z.val.1 t.2.1).val t.2.2 : ℝ) - (a.val t.2.2 : ℝ)
  else ((z.val.2 t.2.1).val t.2.2 : ℝ) - (b.val t.2.2 : ℝ)

private instance : CorsonCompactSpace space := by
  refine ⟨inferInstance,inferInstance, Γ, code, ?_, ?_⟩
  · have hc : Continuous code := by
      refine continuous_pi ?_
      rintro ⟨_ | _,i,n⟩
      · exact (continuous_subtypeVal.comp ((continuous_apply n).comp (continuous_subtypeVal.comp
          ((continuous_apply i).comp continuous_subtypeVal.snd)))).sub continuous_const
      · exact (continuous_subtypeVal.comp ((continuous_apply n).comp (continuous_subtypeVal.comp
          ((continuous_apply i).comp continuous_subtypeVal.fst)))).sub continuous_const
    refine (hc.isClosedEmbedding ?_).isEmbedding
    intro x y h
    refine Subtype.ext (Prod.ext (funext fun i ↦ Subtype.ext (funext fun n ↦ Subtype.ext ?_))
      (funext fun j ↦ Subtype.ext (funext fun n ↦ Subtype.ext ?_)))
    · exact sub_left_inj.mp (show ((x.val.1 i).val n : ℝ) - (a.val n : ℝ) = _
        from congrFun h (true,i,n))
    · exact sub_left_inj.mp (show ((x.val.2 j).val n : ℝ) - (b.val n : ℝ) = _
        from congrFun h (false,j,n))
  · intro z
    have one {c : X} {f : P → X} (hf : thin c f) : ∃ i, ∀ j, f j ≠ c → j = i := by
      by_cases h : ∃ i, f i ≠ c
      · obtain ⟨i,hi⟩ := h
        exact ⟨i,fun j hj ↦ hf j i hj hi⟩
      exact ⟨Classical.arbitrary _,fun j hj ↦ (h ⟨j,hj⟩).elim⟩
    obtain ⟨i,hi⟩ := one z.property.1
    obtain ⟨j,hj⟩ := one z.property.2.1
    refine ((countable_range fun n : ℕ ↦ (true,i,n)).union
      (countable_range fun n : ℕ ↦ (false,j,n))).mono ?_
    rintro ⟨_ | _,k,n⟩ h
    · exact .inr ⟨n,by rw [hj k (fun hk ↦ h (by simp [code,hk]))]⟩
    · exact .inl ⟨n,by rw [hi k (fun hk ↦ h (by simp only [code, ↓reduceIte, hk, sub_self]))]⟩


private theorem no_card : ¬#space ≤ 2 ^ 𝔠 :=
  (large.trans_le (mk_le_of_injective ((row_inj ab.symm).comp Sum.inl_injective))).not_ge

private theorem no_weight : ¬WeightAtMostContinuum space := fun _ ↦
  no_card CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem no_first : ¬FirstCountableTopology space := by
  intro h
  exact no_gdelta _ (approach.1 (Classical.arbitrary P) a ab) (finite_singleton _).isGδ

private theorem no_perfect : ¬PerfectlyNormalSpace space := by
  intro h
  exact no_gdelta _ (approach.1 (Classical.arbitrary P) a ab) isClosed_singleton.isGδ

private def cross (i j : J) : Edge :=
  ⟨(.inl i,.inr (j : WithTop J)),by simp only [rel, Sum.not_inl_le_inr, not_false_eq_true]⟩

private theorem no_ccc : ¬∀ U : Set (Set space), (∀ u ∈ U, IsOpen u ∧ u.Nonempty) →
    U.PairwiseDisjoint id → U.Countable := by
  intro h
  let V (i : J) := line (cross i i) '' inner
  have he (i j) (h : (V i ∩ V j).Nonempty) : i = j :=
    Sum.inl.inj (congrArg (fun e : Edge ↦ e.val.1) (unique _ _ h))
  have hn (i) : (V i).Nonempty := dense_inner.nonempty.image _
  have hi : Function.Injective V := fun i j e ↦ he i j (by rw [e, inter_self]; exact hn j)
  have hc : (range V).Countable := by
    refine h _ ?_ ?_
    · rintro _ ⟨i,rfl⟩; exact ⟨cell_open _,hn i⟩
    · rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ h
      exact disjoint_left.mpr fun _ hi hj ↦ h (congrArg V (he i j ⟨_,hi,hj⟩))
  exact not_countable_univ ((hc.preimage hi).mono fun i _ ↦
    (show V i ∈ range V from mem_range_self i))


private theorem no_cn : ¬CompletelyNormalSpace space := by
  intro h
  obtain ⟨x,hx⟩ := dense_inner.nonempty
  let L := range (fun i : J ↦ row (.inl i) x)
  let R := range (fun j : J ↦ col (.inr (j : WithTop J)) x)
  have h₁ : Disjoint (closure L) R := by
    refine disjoint_left.mpr ?_
    rintro _ hz ⟨j,rfl⟩
    have he : closure L ⊆ {z : space | z.val.2 = fun _ ↦ b} :=
      closure_minimal (by rintro _ ⟨_,rfl⟩; rfl)
        (isClosed_eq continuous_subtypeVal.snd continuous_const)
    exact hx.2 (by simpa [col] using congrFun (he hz) (.inr (j : WithTop J)))
  have h₂ : Disjoint L (closure R) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨i,rfl⟩ hz
    have he : closure R ⊆ {z : space | z.val.1 = fun _ ↦ a} :=
      closure_minimal (by rintro _ ⟨_,rfl⟩; rfl)
        (isClosed_eq continuous_subtypeVal.fst continuous_const)
    exact hx.1 (by simpa [row] using congrFun (he hz) (.inl i))
  obtain ⟨U,hu,V,hv,hd⟩ := Filter.disjoint_iff.mp (h.completely_normal h₁ h₂)
  have hU (i : J) : ∀ᶠ j : J in cofinite, line (cross i j) x ∈ U := by
    have ht : Tendsto (fun j ↦ line (cross i j) x) cofinite (𝓝 (row (.inl i) x)) :=
      tendsto_subtype_rng.mpr (tendsto_const_nhds.prodMk_nhds
        (limit_spike (Sum.inr_injective.comp WithTop.coe_injective) b x))
    exact ht (mem_nhdsSet_iff_forall.mp hu _ ⟨i,rfl⟩)
  have hV (j : J) : ∀ᶠ i : J in cofinite, line (cross i j) x ∈ V := by
    have ht : Tendsto (fun i ↦ line (cross i j) x) cofinite (𝓝 (col (.inr (j : WithTop J)) x)) :=
      tendsto_subtype_rng.mpr ((limit_spike Sum.inl_injective a x).prodMk_nhds tendsto_const_nhds)
    exact ht (mem_nhdsSet_iff_forall.mp hv _ ⟨j,rfl⟩)
  let k := Infinite.natEmbedding J
  have hc (n : ℕ) : {j : J | line (cross (k n) j) x ∉ U}.Countable :=
    (mem_cofinite.mp (hU (k n))).countable
  refine not_countable_univ ((countable_iUnion hc).mono ?_)
  intro j _
  obtain ⟨n,hn⟩ := (k.injective.tendsto_cofinite.eventually (hV j)).exists
  exact mem_iUnion.mpr ⟨n,fun hh ↦ disjoint_left.mp hd hh hn⟩

private theorem no_hp : ¬HereditarilyParacompactSpace space := by
  intro h
  apply no_cn
  exact CompletelyNormalSpace.of_forall_normalSpace fun s ↦ by
    have := h.out s
    infer_instance


namespace MetricGraph

private instance : TopologicalSpace P := ⊥
private instance : DiscreteTopology P := ⟨rfl⟩

private abbrev B := BoundedContinuousFunction P ℝ

private noncomputable def tag (i : P) : B :=
  open Classical in BoundedContinuousFunction.mkOfDiscrete (fun j ↦ if j = i then 1 else 0) 1
    (by intro x y; split <;> split <;> simp)

open Classical in
private theorem tag_apply (i j : P) :
    tag i j = if j = i then 1 else 0 := rfl

private theorem tag_eq (i) : tag i i = 1 := by classical simp only [tag_apply, ↓reduceIte]

private theorem tag_ne {i j} (h : j ≠ i) : tag i j = 0 := by classical simp only [tag_apply, h,
    ↓reduceIte]

private theorem tag_norm (i) : ‖tag i‖ = 1 := by
  refine le_antisymm ((BoundedContinuousFunction.norm_le zero_le_one).mpr fun j ↦ ?_) ?_
  · by_cases h : j = i
    · simp only [h, tag_eq, norm_one, Std.le_refl]
    · simp only [tag_ne h, norm_zero, zero_le_one]
  · simpa only [tag_eq, norm_one] using (tag i).norm_coe_le_norm i

private theorem eval_cont (i : P) : Continuous (fun f : B ↦ f i) :=
  (BoundedContinuousFunction.lipschitz_eval_const i).continuous

private def good (r : ℝ) (f : B) :=
  ‖f‖ = r ∧ (∀ i, f i = 0 ∨ f i = r) ∧ ∀ i j, f i ≠ 0 → f j ≠ 0 → i = j

private theorem closed_good {Z : Type} [TopologicalSpace Z] {r : Z → ℝ} {f : Z → B}
    (hr : Continuous r) (hf : Continuous f) :
    IsClosed {z | good (r z) (f z)} := by
  simp only [good,ofPred_and]
  refine (isClosed_eq hf.norm hr).inter (IsClosed.inter (closed_all fun i ↦ ?_)
    (closed_all fun i ↦ closed_all fun j ↦ ?_))
  · exact (isClosed_eq ((eval_cont i).comp hf) continuous_const).union
      (isClosed_eq ((eval_cont i).comp hf) hr)
  · by_cases h : i = j
    · simp only [h, ne_eq, implies_true, ofPred_true, isClosed_univ]
    rw [show {z | f z i ≠ 0 → f z j ≠ 0 → i = j} = {z | f z i = 0} ∪ {z | f z j = 0}
      by ext; simp only [ne_eq, h, imp_false, Decidable.not_not, mem_ofPred_eq, mem_union]; tauto]
    exact (isClosed_eq ((eval_cont i).comp hf) continuous_const).union
      (isClosed_eq ((eval_cont j).comp hf) continuous_const)

private theorem good_tag {r : ℝ} (hr : 0 ≤ r) (i : P) : good r (r • tag i) := by
  classical
  refine ⟨by rw [norm_smul, tag_norm, mul_one, Real.norm_eq_abs, abs_of_nonneg hr], ?_, ?_⟩
  · intro j
    by_cases h : j = i <;> simp [h,tag_apply]
  intro j k hj hk
  by_cases h : j = i
  · by_cases e : k = i
    · exact h.trans e.symm
    · simp only [smul_apply, tag_ne e, smul_eq_mul, mul_zero, ne_eq, not_true_eq_false] at hk
  simp only [smul_apply, tag_ne h, smul_eq_mul, mul_zero, ne_eq, not_true_eq_false] at hj

private theorem tag_of_good {r : ℝ} {f : B} (h : good r f) {i : P} (hi : f i ≠ 0) :
    f = r • tag i := by
  ext j
  by_cases e : j = i
  · simp only [e, (h.2.1 i).resolve_left hi, smul_apply, tag_eq, smul_eq_mul, mul_one]
  have he : f j = 0 := by_contra fun h' ↦ e (h.2.2 j i h' hi)
  simp only [he, smul_apply, tag_ne e, smul_eq_mul, mul_zero]

private noncomputable def radius (c x : X) : ℝ :=
  let _ := metrizableSpaceMetric X
  dist c x

private theorem rad_cont (c) : Continuous (radius c) := by
  let _ := metrizableSpaceMetric X
  exact continuous_const.dist continuous_id

private theorem rad_nonneg (c x) : 0 ≤ radius c x := by
  let _ := metrizableSpaceMetric X
  exact dist_nonneg

private theorem rad_eq (c x) : radius c x = 0 ↔ x = c := by
  let _ := metrizableSpaceMetric X
  exact dist_eq_zero.trans eq_comm

private abbrev Ambient := X × B × B

private def M : Set Ambient := {z | good (radius a z.1) z.2.1 ∧ good (radius b z.1) z.2.2 ∧
  ∀ i j, z.2.1 i ≠ 0 → z.2.2 j ≠ 0 → rel i j}

private theorem closed : IsClosed M := by
  unfold M
  rw [ofPred_and,ofPred_and]
  refine (closed_good ((rad_cont a).comp continuous_fst) continuous_snd.fst).inter
    ((closed_good ((rad_cont b).comp continuous_fst) continuous_snd.snd).inter
      (closed_all fun i ↦ closed_all fun j ↦ ?_))
  by_cases h : rel i j
  · simp only [ne_eq, h, implies_true, ofPred_true, isClosed_univ]
  rw [show {z : Ambient | z.2.1 i ≠ 0 → z.2.2 j ≠ 0 → rel i j} =
      {z | z.2.1 i = 0} ∪ {z | z.2.2 j = 0} by ext; simp [h]; tauto]
  exact (isClosed_eq ((eval_cont i).comp continuous_snd.fst) continuous_const).union
    (isClosed_eq ((eval_cont j).comp continuous_snd.snd) continuous_const)

private instance : IsCompletelyMetrizableSpace M := by
  have := RigidDendrite.isCompletelyMetrizableSpace
  exact closed.isCompletelyMetrizableSpace

private theorem idx {r : ℝ} {i j : P} (h : (r • tag i : B) j ≠ 0) : j = i := by
  by_contra hn
  simp only [smul_apply, tag_ne hn, smul_eq_mul, mul_zero, ne_eq, not_true_eq_false] at h

private noncomputable def arc (e : Edge) (x : X) : M :=
  ⟨(x, radius a x • tag e.val.1, radius b x • tag e.val.2),
    good_tag (rad_nonneg a x) _, good_tag (rad_nonneg b x) _, by
      intro i j hi hj
      rw [idx hi, idx hj]
      exact e.property⟩

private theorem arc_cont (e) : Continuous (arc e) :=
  (continuous_id.prodMk (((rad_cont _).smul continuous_const).prodMk
    ((rad_cont _).smul continuous_const))).subtype_mk _

private theorem arc_inj (e) : Function.Injective (arc e) :=
  fun _ _ h ↦ congrArg (fun z : M ↦ z.val.1) h

private theorem region {e : Edge} {z : M} :
    z ∈ arc e '' inner ↔ z.val.2.1 e.val.1 ≠ 0 ∧ z.val.2.2 e.val.2 ≠ 0 := by
  constructor
  · rintro ⟨x,hx,rfl⟩
    simpa only [arc, smul_apply, tag_eq, smul_eq_mul, mul_one, ne_eq, rad_eq, inner,
        mem_ofPred_eq] using hx
  · rintro ⟨h,k⟩
    have hn {f : B} {i : P} {c} (hg : good (radius c z.val.1) f) (hi : f i ≠ 0) :
        z.val.1 ≠ c := fun he ↦ hi (((hg.2.1 i).resolve_left hi).trans ((rad_eq _ _).mpr he))
    exact ⟨z.val.1,⟨hn z.property.1 h,hn z.property.2.1 k⟩, Subtype.ext (Prod.ext rfl
      (Prod.ext (tag_of_good z.property.1 h).symm (tag_of_good z.property.2.1 k).symm))⟩

private theorem region_open (e : Edge) : IsOpen (arc e '' inner) := by
  rw [show arc e '' inner =
    {z : M | z.val.2.1 e.val.1 ≠ 0 ∧ z.val.2.2 e.val.2 ≠ 0} from Set.ext (fun _ ↦ region)]
  exact (isClosed_eq ((eval_cont _).comp continuous_subtypeVal.snd.fst)
    continuous_const).isOpen_compl.inter
    (isClosed_eq ((eval_cont _).comp continuous_subtypeVal.snd.snd)
      continuous_const).isOpen_compl

private theorem unique (e d : Edge) (h : (arc e '' inner ∩ arc d '' inner).Nonempty) : e = d := by
  obtain ⟨z,he,hd⟩ := h
  exact Subtype.ext (Prod.ext (z.property.1.2.2 _ _ (region.mp he).1 (region.mp hd).1)
    (z.property.2.1.2.2 _ _ (region.mp he).2 (region.mp hd).2))


private theorem zero_good (c : X) : good (radius c c) 0 := by
  simpa only [(rad_eq c c).mpr rfl,
      zero_smul] using good_tag (rad_nonneg c c) (Classical.arbitrary P)

private noncomputable def left (i : P) : M :=
  ⟨(b, radius a b • tag i, 0), good_tag (rad_nonneg _ _) _, zero_good _, by simp⟩

private noncomputable def right (j : P) : M :=
  ⟨(a, 0, radius b a • tag j), zero_good _, good_tag (rad_nonneg _ _) _, by simp⟩

private theorem first (e) : arc e b = left e.val.1 := by
  apply Subtype.ext
  simp only [arc, (rad_eq b b).mpr rfl, zero_smul, left]

private theorem second (e) : arc e a = right e.val.2 := by
  apply Subtype.ext
  simp only [arc, (rad_eq a a).mpr rfl, zero_smul, right]

private theorem injL : Function.Injective left := by
  intro i j h
  apply idx (r := radius a b)
  have he := congrArg (fun z : M ↦ z.val.2.1 i) h
  simpa [left,tag_eq] using (show (left j).val.2.1 i ≠ 0 from he ▸ (by
    simp [left,tag_eq,rad_eq,ab.symm]))

private theorem injR : Function.Injective right := by
  intro i j h
  apply idx (r := radius b a)
  have he := congrArg (fun z : M ↦ z.val.2.2 i) h
  simpa [right,tag_eq] using (show (right j).val.2.2 i ≠ 0 from he ▸ (by
    simp [right,tag_eq,rad_eq,ab]))

private theorem vertex (z : M) (h : ¬∃ e, z ∈ arc e '' inner) :
    (∃ i, z = left i) ∨ ∃ j, z = right j := by
  have hz {c : X} {f : B} (hg : good (radius c z.val.1) f) (hf : ∀ i, f i = 0) :
      z.val.1 = c ∧ f = 0 := by
    have e : f = 0 := by ext i; exact hf i
    exact ⟨(rad_eq _ _).mp (hg.1.symm.trans (by rw [e,norm_zero])),e⟩
  by_cases hi : ∃ i, z.val.2.1 i ≠ 0
  · obtain ⟨i,hi⟩ := hi
    have he (j) : z.val.2.2 j = 0 := by_contra fun hj ↦
      h ⟨⟨(i,j),z.property.2.2 _ _ hi hj⟩,region.mpr ⟨hi,hj⟩⟩
    obtain ⟨hb,hh⟩ := hz z.property.2.1 he
    have ha := tag_of_good z.property.1 hi
    rw [hb] at ha
    exact .inl ⟨i,Subtype.ext (Prod.ext hb (Prod.ext ha hh))⟩
  push Not at hi
  obtain ⟨ha,hh⟩ := hz z.property.1 hi
  by_cases hj : ∃ j, z.val.2.2 j ≠ 0
  · obtain ⟨j,hj⟩ := hj
    have hb := tag_of_good z.property.2.1 hj
    rw [ha] at hb
    exact .inr ⟨j,Subtype.ext (Prod.ext ha (Prod.ext hh hb))⟩
  push Not at hj
  exact (ab (ha.symm.trans (hz z.property.2.1 hj).1)).elim

private theorem star (z : M) (h : ¬∃ e, z ∈ arc e '' inner) :
    ∃ f : J → Edge, Function.Injective f ∧ ∀ j, z ∈ range (arc (f j)) := by
  rcases vertex z h with ⟨i,rfl⟩ | ⟨k,rfl⟩
  · obtain ⟨f,hi,hf⟩ := many i
    exact ⟨fun j ↦ ⟨(i,f j),(hf j).1⟩,
      fun _ _ h ↦ hi (congrArg (fun e : Edge ↦ e.val.2) h), fun j ↦
        ⟨b,first ⟨(i,f j),(hf j).1⟩⟩⟩
  obtain ⟨f,hi,hf⟩ := many k
  exact ⟨fun j ↦ ⟨(f j,k),(hf j).2⟩,
    fun _ _ h ↦ hi (congrArg (fun e : Edge ↦ e.val.1) h), fun j ↦
      ⟨a,second ⟨(f j,k),(hf j).2⟩⟩⟩

private noncomputable def metricFrame : Frame M where
  line := arc
  left := left
  right := right
  injL := injL
  injR := injR
  first := first
  second := second
  emb e := ((arc_cont e).isClosedEmbedding (arc_inj e)).isEmbedding
  op := region_open
  unique := unique
  inv h e x hx := by
    by_contra hn
    obtain ⟨f,hi,hf⟩ := star _ hn
    have hit (j) : ∃ n, h (arc e (denseSeq X n)) ∈ arc (f j) '' inner := by
      obtain ⟨u,hu⟩ := hf j
      have hs : ((h ∘ arc e) ⁻¹' (arc (f j) '' inner)).Nonempty := by
        obtain ⟨y,hy,hy'⟩ := dense_inner.inter_open_nonempty _
          ((h.isOpenMap _ (region_open e)).preimage (arc_cont (f j)))
          ⟨u,by rw [mem_preimage,hu]; exact mem_image_of_mem _ (mem_image_of_mem _ hx)⟩
        obtain ⟨_,⟨v,_,rfl⟩,hv⟩ := hy
        exact ⟨v, y, hy', hv.symm⟩
      exact (denseRange_denseSeq X).exists_mem_open
        ((region_open (f j)).preimage (h.continuous.comp (arc_cont e))) hs
    choose n hn using hit
    have hni : Function.Injective n := by
      intro i j he
      exact hi (unique _ _ ⟨_,hn i,he.symm ▸ hn j⟩)
    exact (aleph0_lt_mk_iff.mpr (inferInstance : Uncountable J)).not_ge
      ((mk_le_of_injective hni).trans_eq mk_nat)
  dense z := by
    apply subset_closure
    by_cases h : ∃ e, z ∈ arc e '' inner
    · obtain ⟨e,he⟩ := h
      exact mem_iUnion.mpr ⟨e,image_subset_range _ _ he⟩
    obtain ⟨f,_,hf⟩ := star z h
    exact mem_iUnion.mpr ⟨_,hf (Classical.arbitrary J)⟩

private instance : RigidSpace M := metricFrame.rigid
private instance : SigmaLocallyFiniteBase M := sigmaLocallyFiniteBase_of_metrizableSpace

private theorem big : ¬#M ≤ 2 ^ 𝔠 :=
  (large.trans_le (mk_le_of_injective (injL.comp Sum.inl_injective))).not_ge

private theorem heavy : ¬WeightAtMostContinuum M := fun _ ↦
  big CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

end MetricGraph

public section

/-- TBE-OP-6862. Metrizable, rigid, weight above the continuum. -/
theorem op6862 : Curated100Frontier6862 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.heavy⟩

/-- TBE-OP-6913. Corson compact, rigid, not second countable. -/
theorem op6913 : Curated100Frontier6913 :=
  ⟨space, inferInstance, inferInstance, inferInstance, fun _ ↦ no_first inferInstance⟩

/-- TBE-OP-6925. Metrizable, rigid, size above $2^𝔠$. -/
theorem op6925 : Curated100Frontier6925 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.big⟩

/-- TBE-OP-6931. Completely metrizable, rigid, weight above the continuum. -/
theorem op6931 : Curated100Frontier6931 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.heavy⟩

/-- TBE-OP-7013. Completely metrizable, rigid, size above $2^𝔠$. -/
theorem op7013 : Curated100Frontier7013 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.big⟩

/-- TBE-OP-7108. Corson compact, rigid, weight above the continuum. -/
theorem op7108 : Curated100Frontier7108 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_weight⟩

/-- TBE-OP-7211. Corson compact, rigid, size above $2^𝔠$. -/
theorem op7211 : Curated100Frontier7211 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_card⟩

/-- TBE-OP-7236. Corson compact, rigid, fails the countable chain condition. -/
theorem op7236 : Curated100Frontier7236 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_ccc⟩

/-- TBE-OP-7262. Corson compact, rigid, not perfectly normal. -/
theorem op7262 : Curated100Frontier7262 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_perfect⟩

/-- TBE-OP-7360. Corson compact, rigid, not first countable. -/
theorem op7360 : Curated100Frontier7360 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_first⟩

/-- TBE-OP-7600. Corson compact, rigid, not completely normal. -/
theorem op7600 : Curated100Frontier7600 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_cn⟩

/-- TBE-OP-7617. Corson compact, rigid, not hereditarily paracompact. -/
theorem op7617 : Curated100Frontier7617 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_hp⟩

/-- TBE-OP-8397. Rigid, σ-locally finite base, size above $2^𝔠$. -/
theorem op8397 : Curated100Frontier8397 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.big⟩

/-- TBE-OP-8423. Rigid, σ-locally finite base, weight above the continuum. -/
theorem op8423 : Curated100Frontier8423 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.heavy⟩

/-- TBE-OP-9727. Fréchet–Urysohn, rigid, not first countable. -/
theorem op9727 : Curated100Frontier9727 :=
  ⟨space, inferInstance, CompactHausdorff.corsonCompact_frechetUrysohn, inferInstance, no_first⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidGraph

end _Consolidated_004

-- Source: TbeOpLocallyConnectedOrder.lean
section _Consolidated_005

/-!
# Solutions to `TBE-OP-6998`, `7002`, `7391`, `7398`, `7518`, `7615`, `8033`, `8440`

Every preconnected or locally connected linearly ordered topological space is locally compact
(`TopologyByExample.locallyCompactSpace_of_preconnectedSpace_orderTopology` and
`TopologyByExample.locallyCompactSpace_of_locallyConnectedSpace_orderTopology`). Since local
arc-connectedness implies local connectedness, and arc-connectedness, contractibility, and the
fixed-point property all imply preconnectedness, this refutes these frontier statements in ZFC;
for the Baire variants, a locally compact Hausdorff space is a Baire space.

The same argument gives a second proof that a contractible linearly ordered space is not meagre
in itself (`not_curated100Frontier7611`), through local compactness and the Baire category
theorem.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpLocallyConnectedOrder

private theorem preconnected_of_pathPreconnected {X : Type*} [TopologicalSpace X]
    [h : PathPreconnectedSpace X] : PreconnectedSpace X := by
  by_cases hne : Nonempty X
  · have : PathConnectedSpace X := ⟨hne, h.joined⟩
    infer_instance
  · exact ⟨fun _ _ _ _ _ ⟨x, _, _⟩ _ ↦ (hne ⟨x⟩).elim⟩

private theorem locallyConnected_of_locallyInjectivelyPathConnected {X : Type*} [TopologicalSpace X]
    [LocallyInjectivelyPathConnectedSpace X] : LocallyConnectedSpace X := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_,
    fun ⟨V, ⟨hVo, hxV, _⟩, hVs⟩ ↦ Filter.mem_of_superset (hVo.mem_nhds hxV) hVs⟩⟩⟩
  rw [mem_nhds_iff] at hs
  obtain ⟨U, hUs, hUopen, hxU⟩ := hs
  obtain ⟨V, hVopen, hxV, hVU, hVarc⟩
      := LocallyInjectivelyPathConnectedSpace.exists_open x U hUopen hxU
  have hVpre : PreconnectedSpace V := @preconnected_of_pathPreconnected V _ inferInstance
  have hVconn : IsPreconnected V := isPreconnected_iff_preconnectedSpace.mpr hVpre
  exact ⟨V, ⟨hVopen, hxV, ⟨x, hxV⟩, hVconn⟩, hVU.trans hUs⟩

private theorem preconnected_of_fixedPointProperty {X : Type*} [TopologicalSpace X]
    [hfp : FixedPointProperty X] : PreconnectedSpace X := by
  classical
  refine ⟨fun U V hU hV hcov ⟨u, _, huU⟩ ⟨v, _, hvV⟩ ↦ ?_⟩
  by_contra hdisj
  have hUV : Disjoint U V := by
    rw [Set.disjoint_left]
    intro x hxU hxV
    exact hdisj ⟨x, trivial, hxU, hxV⟩
  let f : X → X := fun x ↦ if x ∈ U then v else u
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro s _
    by_cases hv : v ∈ s <;> by_cases hu : u ∈ s
    · have : f ⁻¹' s = univ := by
        ext x; simp only [mem_preimage, f, mem_univ, iff_true]; split_ifs <;> assumption
      rw [this]; exact isOpen_univ
    · have : f ⁻¹' s = U := by
        ext x; simp only [mem_preimage, f]; split_ifs with hx <;> simp [hx, hv, hu]
      rw [this]; exact hU
    · have : f ⁻¹' s = V := by
        ext x
        simp only [mem_preimage, f]
        split_ifs with hx
        · simp only [hv, false_iff]
          exact fun hxV ↦ Set.disjoint_left.mp hUV hx hxV
        · simp only [hu, true_iff]
          rcases hcov (mem_univ x) with h1 | h2
          · exact (hx h1).elim
          · exact h2
      rw [this]; exact hV
    · have : f ⁻¹' s = ∅ := by
        ext x; simp only [mem_preimage, f, mem_empty_iff_false, iff_false]; split_ifs <;> assumption
      rw [this]; exact isOpen_empty
  obtain ⟨x, hx⟩ := hfp.out f hf_cont
  dsimp only [f] at hx
  split_ifs at hx with hxU
  · subst hx; exact Set.disjoint_left.mp hUV hxU hvV
  · subst hx; exact hxU huU

/-- Refutation of `TBE-OP-6998`: every locally arc-connected LOTS is locally connected, hence
locally compact. -/
theorem not_curated100Frontier6998 : ¬ Curated100Frontier6998 := by
  rintro ⟨X, _, ⟨o, ho⟩, hLA, hnot⟩
  have : LocallyConnectedSpace X := locallyConnected_of_locallyInjectivelyPathConnected
  exact hnot (@locallyCompactSpace_of_locallyConnectedSpace_orderTopology X _ o ho _)

/-- Refutation of `TBE-OP-7002`: every arc-connected LOTS is preconnected, hence locally
compact. -/
theorem not_curated100Frontier7002 : ¬ Curated100Frontier7002 := by
  rintro ⟨X, _, hA, ⟨o, ho⟩, hnot⟩
  have : PreconnectedSpace X := preconnected_of_pathPreconnected
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho _)

/-- Refutation of `TBE-OP-7391`: every contractible LOTS is preconnected, hence locally
compact. -/
theorem not_curated100Frontier7391 : ¬ Curated100Frontier7391 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho inferInstance)

/-- Refutation of `TBE-OP-7398`: every preconnected LOTS is locally compact. -/
theorem not_curated100Frontier7398 : ¬ Curated100Frontier7398 := by
  rintro ⟨X, _, hP, ⟨o, ho⟩, hnot⟩
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho hP)

/-- Refutation of `TBE-OP-8440`: every LOTS with the fixed-point property is preconnected, hence
locally compact. -/
theorem not_curated100Frontier8440 : ¬ Curated100Frontier8440 := by
  rintro ⟨X, _, hFP, ⟨o, ho⟩, hnot⟩
  have : PreconnectedSpace X := preconnected_of_fixedPointProperty
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho _)

/-- Refutation of `TBE-OP-7518`: every arc-connected LOTS is locally compact Hausdorff, hence
Baire. -/
theorem not_curated100Frontier7518 : ¬ Curated100Frontier7518 := by
  rintro ⟨X, _, hA, ⟨o, ho⟩, hnot⟩
  have : PreconnectedSpace X := preconnected_of_pathPreconnected
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho _
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7611`: every contractible LOTS is nonempty and locally compact Hausdorff,
hence Baire, hence non-meagre in itself. -/
theorem not_curated100Frontier7611 : ¬ Curated100Frontier7611 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho inferInstance
  have : BaireSpace X := inferInstance
  exact hnot (not_isMeagre_univ_of_baireSpace (X := X))

/-- Refutation of `TBE-OP-7615`: every contractible LOTS is locally compact Hausdorff, hence
Baire. -/
theorem not_curated100Frontier7615 : ¬ Curated100Frontier7615 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho inferInstance
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8033`: every locally arc-connected LOTS is locally compact Hausdorff,
hence Baire. -/
theorem not_curated100Frontier8033 : ¬ Curated100Frontier8033 := by
  rintro ⟨X, _, ⟨o, ho⟩, hLA, hnot⟩
  have : LocallyConnectedSpace X := locallyConnected_of_locallyInjectivelyPathConnected
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_locallyConnectedSpace_orderTopology X _ o ho _
  exact hnot inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOpLocallyConnectedOrder

end

end _Consolidated_005

-- Source: VanMillEberlein.lean
section _Consolidated_006

/-!
# TBE-OP-7090, 7422 and 7839: van Mill's homogeneous Corson compactum

Van Mill's space [van Mill, *A homogeneous Eberlein compact space which is not metrizable*,
Pacific J. Math. 101 (1982)], in the coordinate model `TopologyByExample.VanMillEberlein.Space`, is
Corson compact, homogeneous and first countable, and it has an uncountable family of pairwise
disjoint nonempty open sets. Hence it is not ccc, not perfectly normal and not metrizable. This
settles three catalogue statements positively:

* `curated100Frontier7090`: Corson compact, homogeneous, not metrizable;
* `curated100Frontier7422`: Corson compact, homogeneous, not perfectly normal;
* `curated100Frontier7839`: Corson compact, homogeneous, not ccc.

The construction and the homogeneity argument are van Mill's; this is a formalization of a
published result.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.VanMillEberlein

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-7090: a Corson compact homogeneous space that is not metrizable. -/
theorem curated100Frontier7090 : Curated100Frontier7090 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_metrizableSpace⟩

/-- TBE-OP-7422: a Corson compact homogeneous space that is not perfectly normal. -/
theorem curated100Frontier7422 : Curated100Frontier7422 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_perfectlyNormalSpace⟩

/-- TBE-OP-7839: a Corson compact homogeneous space that does not satisfy the countable chain
condition. -/
theorem curated100Frontier7839 : Curated100Frontier7839 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_countableChainCondition⟩

end TopologyByExample.VanMillEberlein

end

end _Consolidated_006
