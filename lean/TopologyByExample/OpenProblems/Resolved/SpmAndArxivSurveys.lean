/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

public import Mathlib.Algebra.Order.Group.End
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Order.ScottTopology
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer006
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.UncountableJohnstone
public import TopologyByExample.Theorems.Consolidated.CoSober
public import TopologyByExample.Theorems.Consolidated.GeneralLayer036
public import TopologyByExample.Theorems.Consolidated.GeneralLayer038
public import TopologyByExample.Theorems.TinyBundle031
import TopologyByExample.Theorems.SparseTwin089

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.SpmAndArxivSurveys`

Consolidated from 24 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: BardylaNyikosZdomskyyMrowka.lean
section _Consolidated_001

/-!
# Dense embeddings of small-weight first-countable spaces (TBE-OP-1726)

The statement of TBE-OP-1726 asks that every first-countable Tychonoff space of weight less than
`𝔠` embed densely in a first-countable countably compact Tychonoff space. Bardyla, Nyikos and
Zdomskyy (Proposition 5.1) give an almost disjoint family of size `𝔟` whose Mrówka space embeds in
no first-countable countably compact Hausdorff space
(`TopologyByExample.MrowkaBounding.exists_mrowka_weight_le_boundingNumber`), so the statement fails
whenever `𝔟 < 𝔠`. Such a model is certified by
`TopologyByExample.Forcing.cohenAleph2VanDouwenConsistentWithZFC`. The other side (the statement
under `CH`) is `TopologyByExample.OpenProblems.Solutions.TypeBEasyHalves.op1726`.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.BardylaNyikosZdomskyyMrowka

/-- TBE-OP-1726, negated whenever `𝔟 < 𝔠`. -/
theorem not_op1726_of_boundingNumber_lt
    (h : CardinalCharacteristics.boundingNumber < Cardinal.continuum.{0}) :
    ¬ SpmAndArxivSurveys.BardylaNyikosZdomskyyDenseEmbedFirstCountableCountablyCompact := by
  intro hQ
  obtain ⟨𝒜, h𝒜, ⟨𝔅, h𝔅, hcard⟩, hne⟩ := MrowkaBounding.exists_mrowka_weight_le_boundingNumber
  have := PsiSpace.t2Space h𝒜
  have := PsiSpace.zeroDimensionalSpace h𝒜
  have hw : topWeight (PsiSpace 𝒜) < Cardinal.continuum.{0} :=
    lt_of_le_of_lt ((csInf_le' (show #𝔅 ∈ {κ : Cardinal.{0} | ∃ B : Set (Set (PsiSpace 𝒜)),
      IsTopologicalBasis B ∧ #B = κ} from ⟨𝔅, h𝔅, rfl⟩)).trans hcard) h
  obtain ⟨Y, _, _, _, _, e, he, -⟩ := hQ (PsiSpace 𝒜) hw
  exact hne Y e he

/-- TBE-OP-1726, negated in the Cohen model `𝔠 = ℵ₂`, `𝔟 = ℵ₁`: the hypothesis is certified by
`TopologyByExample.Forcing.cohenAleph2VanDouwenConsistentWithZFC`. -/
theorem not_op1726
    (h : Cardinal.continuum.{0} = Cardinal.aleph 2 ∧
      CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 ∧
      CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
      ¬ CardinalCharacteristics.dominatingNumber = Cardinal.aleph 1) :
    ¬ SpmAndArxivSurveys.BardylaNyikosZdomskyyDenseEmbedFirstCountableCountablyCompact := by
  obtain ⟨hc, hb, -, -⟩ := h
  refine not_op1726_of_boundingNumber_lt ?_
  rw [hc, hb]
  exact Cardinal.aleph_lt_aleph.mpr (by norm_num)

end TopologyByExample.OpenProblems.Solutions.BardylaNyikosZdomskyyMrowka

end
end _Consolidated_001

-- Source: FubiniIdealPPoints.lean
section _Consolidated_002

/-!
# P-points are exactly the `Fin × Fin`-ultrafilters

For a family `ℐ` of subsets of `ℕ`, a free ultrafilter `u` on `ℕ` is an `ℐ`-ultrafilter when
for every map `f : ℕ → ℕ` some member of `u` has its image under `f` in `ℐ`. Take for `ℐ` the
Fubini ideal `Fin × Fin`, transported to `ℕ` by the pairing `Nat.pair`: a set belongs to it when
all but finitely many of its columns are finite. Then a free ultrafilter is an `ℐ`-ultrafilter
if and only if it is a P-point. Given a partition `(v n)` of `ℕ`, the map sending `k` to the pair
`(c k, k)`, where `c k` is the index of the piece containing `k`, sends each piece into a single
column; conversely, given `f`, the first coordinates of `f` define a partition.

This is a known fact (Filipów, Kowitz and Kwela record it, with a reference, as Theorem 2.4(1) of
the paper cited below). It answers positively the question of SPM Bulletin 22, Section 2,
catalogued as `TBE-OP-3427`,
`TopologyByExample.OpenProblems.SpmAndArxivSurveys.SpmIdealCharacterizingPPoints`.

## Main results

* `TopologyByExample.OpenProblems.Solutions.fubiniIdeal`: the ideal `Fin × Fin` on `ℕ`; it
  contains every singleton and is closed under subsets, as the question requires.
* `TopologyByExample.OpenProblems.Solutions.isFamilyUltrafilter_fubiniIdeal_iff`: a free
  ultrafilter is a `Fin × Fin`-ultrafilter if and only if it is a P-point.
* `TopologyByExample.OpenProblems.Solutions.spmIdealCharacterizingPPoints`: the catalogued
  statement holds.

## References

* R. Filipów, K. Kowitz and A. Kwela, *Characterizing existence of certain ultrafilters*,
  arXiv:2308.12594.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set

namespace TopologyByExample.OpenProblems.Solutions

open SpmAndArxivSurveys TopologyByExample.SetTheory TopologyByExample.CardinalCharacteristics

/-- The Fubini ideal `Fin × Fin` transported to `ℕ` by `Nat.pair`: a set `B` belongs to it when
all but finitely many of its columns `{m | Nat.pair n m ∈ B}` are finite. -/
def fubiniIdeal : Set (Set ℕ) :=
  {B | ∀ᶠ n in atTop, {m : ℕ | Nat.pair n m ∈ B}.Finite}

/-- A `Fin × Fin`-ultrafilter is a P-point. -/
theorem isPPointUltrafilter_of_isFamilyUltrafilter {u : Ultrafilter ℕ}
    (hfam : IsFamilyUltrafilter fubiniIdeal u) : IsPPointUltrafilter u := by
  refine ⟨hfam.1, fun v hv ↦ ?_⟩
  have hcov (k : ℕ) : ∃ n, k ∈ v n := mem_iUnion.1 (hv.1 ▸ mem_univ k)
  choose c hc using hcov
  obtain ⟨A, hA, hfin⟩ := hfam.2 (fun k ↦ Nat.pair (c k) k)
  have hev : ∀ᶠ n in atTop, (A ∩ v n).Finite := by
    refine hfin.mono fun n hn ↦ hn.subset fun m hm ↦ ?_
    have hcm : c m = n := by
      by_contra h
      have hmem : m ∈ v (c m) ∩ v n := ⟨hc m, hm.2⟩
      rw [hv.2 _ _ h] at hmem
      exact hmem
    exact ⟨m, hm.1, by simp only [hcm]⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 hev
  by_cases hex : ∃ n, v n ∈ u
  · obtain ⟨n₀, hn₀⟩ := hex
    refine Or.inl ⟨n₀, hn₀, fun m hm ↦ ?_⟩
    by_contra hne
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (Filter.inter_mem hm hn₀)
    rw [hv.2 m n₀ hne] at hx
    exact hx
  · push Not at hex
    have hx : A ∩ ⋂ n ∈ Finset.range N, (v n)ᶜ ∈ (u : Filter ℕ) :=
      Filter.inter_mem hA ((biInter_finset_mem _).2 fun n _ ↦
        Ultrafilter.compl_mem_iff_notMem.2 (hex n))
    refine Or.inr ⟨_, hx, fun n ↦ ?_⟩
    by_cases hn : n < N
    · refine Set.finite_empty.subset ?_
      rintro y ⟨hy, hyn⟩
      exact mem_iInter₂.1 hy.2 n (Finset.mem_range.2 hn) hyn
    · exact (hN n (not_lt.1 hn)).subset fun y hy ↦ ⟨hy.1.1, hy.2⟩

/-- A P-point is a `Fin × Fin`-ultrafilter. -/
theorem isFamilyUltrafilter_of_isPPointUltrafilter {u : Ultrafilter ℕ}
    (hp : IsPPointUltrafilter u) : IsFamilyUltrafilter fubiniIdeal u := by
  refine ⟨hp.1, fun f ↦ ?_⟩
  set w : ℕ → Set ℕ := fun n ↦ {k | (Nat.unpair (f k)).1 = n} with hw_def
  have hw : (⋃ n, w n) = univ ∧ ∀ m n, m ≠ n → w m ∩ w n = ∅ := by
    refine ⟨eq_univ_of_forall fun k ↦ mem_iUnion.2 ⟨(Nat.unpair (f k)).1, rfl⟩, ?_⟩
    intro m n hmn
    ext k
    simp only [hw_def, mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
    intro h1 h2
    exact hmn (h1.symm.trans h2)
  rcases hp.2 w hw with ⟨n₀, hn₀, -⟩ | ⟨x, hx, hxfin⟩
  · refine ⟨w n₀, hn₀, (eventually_ne_atTop n₀).mono fun n hn ↦ ?_⟩
    refine Set.finite_empty.subset ?_
    rintro m ⟨k, hk, hkeq⟩
    have h1 : (Nat.unpair (f k)).1 = n₀ := hk
    rw [hkeq, Nat.unpair_pair] at h1
    exact hn h1
  · refine ⟨x, hx, Eventually.of_forall fun n ↦ ?_⟩
    refine ((hxfin n).image fun k ↦ (Nat.unpair (f k)).2).subset ?_
    rintro m ⟨k, hkx, hkeq⟩
    have hkw : k ∈ w n := by
      change (Nat.unpair (f k)).1 = n
      simp only [hkeq, Nat.unpair_pair]
    exact ⟨k, ⟨hkx, hkw⟩, by simp only [hkeq, Nat.unpair_pair]⟩

/-- A free ultrafilter on `ℕ` is a `Fin × Fin`-ultrafilter if and only if it is a P-point. -/
theorem isFamilyUltrafilter_fubiniIdeal_iff {u : Ultrafilter ℕ} :
    IsFamilyUltrafilter fubiniIdeal u ↔ IsPPointUltrafilter u :=
  ⟨isPPointUltrafilter_of_isFamilyUltrafilter, isFamilyUltrafilter_of_isPPointUltrafilter⟩

/-- Every singleton belongs to `Fin × Fin`. -/
theorem singleton_mem_fubiniIdeal (k : ℕ) : {k} ∈ fubiniIdeal :=
  Eventually.of_forall fun n ↦ (Set.finite_singleton (Nat.unpair k).2).subset fun m hm ↦ by
    have hm : Nat.pair n m = k := hm
    simp only [← hm, Nat.unpair_pair, mem_singleton_iff]

/-- `Fin × Fin` is closed under subsets. -/
theorem mem_fubiniIdeal_of_subset {A B : Set ℕ} (hA : A ∈ fubiniIdeal) (hBA : B ⊆ A) :
    B ∈ fubiniIdeal :=
  Eventually.mono hA fun _ hn ↦ hn.subset fun _ hm ↦ hBA hm

/-- `TBE-OP-3427` holds: the ideal `Fin × Fin` contains all singletons, is closed under subsets,
and its ultrafilters are exactly the P-points. -/
theorem spmIdealCharacterizingPPoints : SpmIdealCharacterizingPPoints :=
  ⟨fubiniIdeal, singleton_mem_fubiniIdeal, fun _ hA _ hBA ↦ mem_fubiniIdeal_of_subset hA hBA,
    fun _ _ ↦ isFamilyUltrafilter_fubiniIdeal_iff⟩

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_002

-- Source: StrongD/Spec.lean
section _Consolidated_003

/-!
# The specialization order of an order-compatible topology

Two small facts about the specialization preorder `SpmAndArxivSurveys.SpecLe` (where `SpecLe x y`
means `x ∈ closure {y}`), used for the strong `d`-space counterexamples of this directory.

* `specLe_iff_le`: if every open set of a topology on a preorder is an upper set, and the
  complement of every principal down-set `Set.Iic y` is open, then `SpecLe x y ↔ x ≤ y`.
* `specLe_pi`: in a product space the specialization preorder is computed coordinatewise.

Both are standard and are used without comment in the paper of Jin, Miao and Li
(arXiv:2109.11299, preprint), Section 3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.StrongD

open TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- On a preorder whose opens are upper sets and in which every `(Set.Iic y)ᶜ` is open, the
specialization preorder is the given order. -/
theorem specLe_iff_le {α : Type*} [Preorder α] [TopologicalSpace α]
    (hup : ∀ U : Set α, IsOpen U → IsUpperSet U) (hc : ∀ y : α, IsOpen (Iic y)ᶜ) {x y : α} :
    SpecLe x y ↔ x ≤ y := by
  constructor
  · intro h
    have hcl : IsClosed (Iic y) := isOpen_compl_iff.1 (hc y)
    exact closure_minimal (singleton_subset_iff.2 (le_refl y)) hcl h
  · intro h
    rw [SpecLe, mem_closure_iff]
    intro U hU hxU
    exact ⟨y, hup U hU h hxU, rfl⟩

/-- In a product space the specialization preorder is coordinatewise. -/
theorem specLe_pi {ι : Type*} {X : ι → Type*} [∀ i, TopologicalSpace (X i)] {f g : ∀ i, X i} :
    SpecLe f g ↔ ∀ i, SpecLe (f i) (g i) := by
  simp only [SpecLe, ← specializes_iff_mem_closure]
  exact specializes_pi

end TopologyByExample.OpenProblems.Solutions.StrongD

end
end _Consolidated_003

-- Source: TbeOp0427.lean
section _Consolidated_004

/-!
# TBE-OP-0427

The construction and proof are in `TopologyByExample.Spaces.UncountableJohnstone`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0427

/-- **TBE-OP-0427** holds: there exists a dcpo whose Scott space is well-filtered yet not sober. -/
theorem proved : SpmAndArxivSurveys.XuZhaoWellFilteredDcpoNotSober :=
  ⟨UncountableJohnstone, UncountableJohnstone.instPartialOrder, UncountableJohnstone.scottTopology,
    UncountableJohnstone.isDCPO, UncountableJohnstone.isScottTopology_scottTopology,
    UncountableJohnstone.isWellFilteredSpace, UncountableJohnstone.not_isSoberSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0427

end
end _Consolidated_004

-- Source: TbeOp0626.lean
section _Consolidated_005

/-!
# A countable complete lattice whose Scott topology is not sober

Problem TBE-OP-0626 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 3.3, a question of Jung) asks whether some countable complete lattice has a non-sober
Scott topology. Miao, Xi, Li and Zhao (*Not every countable complete distributive lattice is
sober*, Math. Structures Comput. Sci. 2023) answered yes. This file formalizes a variant of their
construction.

* `TbeOp0626.Poset` builds a countable poset `Pt` made of rows, each a chain and a tree of
  finite words below a top, with extra comparisons from nodes to the tops of gadget rows. As in
  Example 4.1 of Miao–Xi–Li–Zhao, a gadget row is attached to every pair of rows and every
  finite word.
* `TbeOp0626.Lattice` takes the Dedekind–MacNeille completion `DedekindCut Pt`, a complete lattice,
  with its Scott topology. The completion is countable: the left set of a cut is everything, the
  principal ideal of a top, or finite. The set `A` of cuts other than the top is irreducible
  (Lemma 4.3 of Miao–Xi–Li–Zhao) and is not the closure of a point.
* `TbeOp0626.Closed` shows that `A` is Scott closed. A directed family of cuts other than the top
  is bounded by a principal cut, the counterpart of Lemma 4.4 of Miao–Xi–Li–Zhao.

The source differs in two ways. Miao–Xi–Li–Zhao index the rows by natural numbers through fixed
injections and use only pairs `n < m`; here the rows form an inductive type and every ordered
pair of rows has a gadget. They also adjoin a top to the meet-closure of the principal ideals;
here the Dedekind–MacNeille completion plays that role.

The arXiv version of the paper of Miao, Xi, Li and Zhao (arXiv:2205.00250) and the statement of
Question 3.3 in the arXiv version of Xu and Zhao's paper were read directly in writing these files;
the published version of Miao–Xi–Li–Zhao was not consulted.

## Main results

* `proved`: the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set DedekindCut

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0626

/-- **TBE-OP-0626** holds: the Dedekind–MacNeille completion of `Pt` is a countable complete
lattice whose Scott topology is not sober, since the cuts other than the top form an irreducible
closed set that is not the closure of a point. -/
theorem proved : SpmAndArxivSurveys.XuZhaoCountableCompleteLatticeNonSoberScott := by
  refine ⟨DedekindCut Pt, inferInstance, inferInstance, countable, fun U ↦ ?_, fun hsober ↦ ?_⟩
  · rw [isOpen_iff']
    exact ⟨fun h ↦ ⟨fun x hx y hxy ↦ h.1 hxy hx, fun D hD hdir s hs hsU ↦ h.2 hD hdir hs hsU⟩,
      fun h ↦ ⟨fun x y hxy hx ↦ h.1 x hx y hxy, fun D hD hdir s hs hsU ↦ h.2 D hD hdir s hs hsU⟩⟩
  · obtain ⟨X, hX, -⟩ := hsober A isClosed_A isIrreducible_A
    exact not_closure_singleton_eq_A X hX

end TopologyByExample.OpenProblems.Solutions.TbeOp0626

end
end _Consolidated_005

-- Source: TbeOp1852/ScottGlue.lean
section _Consolidated_006

/-!
# Scott topologies on posets and their products

* `isScott_of_isScottTopology`: a topology satisfying the catalogue's `IsScottTopology` is
  Mathlib's Scott topology `Topology.scott P univ`.
* Scott-continuous maps (monotone maps preserving existing suprema of nonempty directed sets)
  between posets with their Scott topologies are continuous. For the Scott topology of the
  product order on `α × β` this gives continuity of the projections, of the swap map and of
  the sections `x ↦ (x, d)` and `y ↦ (c, y)`.

The topology on `α × β` is the Scott topology of the product order, supplied as a local
instance; it is in general different from the product topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1852

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- A topology that is a Scott topology in the catalogue's sense is Mathlib's Scott topology. -/
theorem isScott_of_isScottTopology {P : Type*} [PartialOrder P] {t : TopologicalSpace P}
    (h : IsScottTopology t) : @IsScott P univ _ t := by
  refine ⟨TopologicalSpace.ext_iff.2 fun U ↦ ?_⟩
  rw [h U]
  let : TopologicalSpace P := scott P univ
  have : IsScott P univ := ⟨rfl⟩
  rw [IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]
  refine and_congr ⟨fun h a b hab ha ↦ h a ha b hab, fun h a ha b hab ↦ h hab ha⟩ ?_
  exact ⟨fun h _ hd hdir a ha haU ↦ h _ hd hdir a ha haU,
    fun h _ hd hdir a ha haU ↦ h hd hdir ha haU⟩

variable {α β : Type*} [PartialOrder α] [PartialOrder β]

/-- A Scott-continuous map between Scott spaces is continuous. -/
theorem continuous_of_scottContinuous [TopologicalSpace α] [IsScott α univ]
    [TopologicalSpace β] [IsScott β univ] {f : α → β} (hf : ScottContinuous f) :
    Continuous f :=
  (IsScott.scottContinuousOn_iff_continuous (D := univ) fun _ _ _ ↦ mem_univ _).1
    hf.scottContinuousOn

/-- The section `x ↦ (x, d)` is Scott-continuous for the product order. -/
theorem scottContinuous_mk_const_right (d : β) : ScottContinuous fun x : α ↦ (x, d) := by
  intro s hne _ a ha
  rw [isLUB_prod, image_image, image_image]
  refine ⟨by simpa only [image_id'] using ha, ?_⟩
  rw [hne.image_const]
  exact isLUB_singleton

/-- The section `y ↦ (c, y)` is Scott-continuous for the product order. -/
theorem scottContinuous_mk_const_left (c : α) : ScottContinuous fun y : β ↦ (c, y) := by
  intro s hne _ a ha
  rw [isLUB_prod, image_image, image_image]
  refine ⟨?_, by simpa only [image_id'] using ha⟩
  rw [hne.image_const]
  exact isLUB_singleton

/-- The first projection is Scott-continuous for the product order. -/
theorem scottContinuous_fst : ScottContinuous (Prod.fst : α × β → α) :=
  fun _ _ _ _ ha ↦ (isLUB_prod.1 ha).1

/-- The second projection is Scott-continuous for the product order. -/
theorem scottContinuous_snd : ScottContinuous (Prod.snd : α × β → β) :=
  fun _ _ _ _ ha ↦ (isLUB_prod.1 ha).2

/-- The swap map is Scott-continuous for the product orders. -/
theorem scottContinuous_swap : ScottContinuous (Prod.swap : α × β → β × α) := by
  intro s _ _ a ha
  rw [isLUB_prod, image_image, image_image]
  exact ⟨by simpa using (isLUB_prod.1 ha).2, by simpa using (isLUB_prod.1 ha).1⟩

section Scott

variable [TopologicalSpace α] [IsScott α univ] [TopologicalSpace β] [IsScott β univ]
  [TopologicalSpace (α × β)] [IsScott (α × β) univ]

omit [TopologicalSpace β] [IsScott β univ] in
/-- `x ↦ (x, d)` is continuous for the Scott topologies. -/
theorem continuous_mk_const_right (d : β) : Continuous fun x : α ↦ (x, d) :=
  continuous_of_scottContinuous (scottContinuous_mk_const_right d)

omit [TopologicalSpace α] [IsScott α univ] in
/-- `y ↦ (c, y)` is continuous for the Scott topologies. -/
theorem continuous_mk_const_left (c : α) : Continuous fun y : β ↦ (c, y) :=
  continuous_of_scottContinuous (scottContinuous_mk_const_left c)

omit [TopologicalSpace β] [IsScott β univ] in
/-- The first projection is continuous for the Scott topologies. -/
theorem continuous_fst_scott : Continuous (Prod.fst : α × β → α) :=
  continuous_of_scottContinuous scottContinuous_fst

omit [TopologicalSpace α] [IsScott α univ] in
/-- The second projection is continuous for the Scott topologies. -/
theorem continuous_snd_scott : Continuous (Prod.snd : α × β → β) :=
  continuous_of_scottContinuous scottContinuous_snd

omit [TopologicalSpace α] [IsScott α univ] [TopologicalSpace β] [IsScott β univ] in
/-- The swap map is continuous for the Scott topologies of the product orders. -/
theorem continuous_swap_scott [TopologicalSpace (β × α)] [IsScott (β × α) univ] :
    Continuous (Prod.swap : α × β → β × α) :=
  continuous_of_scottContinuous scottContinuous_swap

end Scott

end TopologyByExample.OpenProblems.Solutions.TbeOp1852

end
end _Consolidated_006

-- Source: TbeOp2447.lean
section _Consolidated_007

/-!
# A Rothberger subgroup of the Baer–Specker group with a non-Menger-bounded square

Under CH we answer Problem 4.1 of the SPM Bulletin 21 (June 2007), also Problem F761(B)
in the appendix of the preprint *Squares of Menger-bounded groups* by Machura, Shelah
and Tsaban. We obtain the Rothberger property even for arbitrary open covers.

At each countable stage we choose two new generators whose coordinatewise absolute maximum
exceeds a given function. All earlier selections of open sets must still cover the enlarged
group. For each linear combination of the new generators we can make its tail vanish while
respecting the lower bounds. Since the group contains every finitely supported sequence,
this makes each requirement dense in a suitable product of discrete spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Function Topology TopologicalSpace Cardinal
open TopologyByExample.SelectionPrinciples
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2447

private abbrev Seq := ℕ → ℤ

/-- The countable subgroup of sequences with finite support. -/
private def initial : AddSubgroup Seq where
  carrier := {x | ∀ᶠ n in atTop, x n = 0}
  zero_mem' := Eventually.of_forall fun _ ↦ rfl
  add_mem' := by
    intro x y hx hy
    exact (Eventually.and hx hy).mono fun n h ↦ by simp only [Pi.add_apply, h.1, h.2, add_zero]
  neg_mem' := by
    intro x hx
    exact Eventually.mono hx fun n h ↦ by simp only [Pi.neg_apply, h, neg_zero]

private theorem initial_countable : (initial : Set Seq).Countable := by
  let pad : (Σ m : ℕ, Fin m → ℤ) → Seq :=
    fun p n ↦ if h : n < p.1 then p.2 ⟨n, h⟩ else 0
  refine (countable_range pad).mono ?_
  intro x hx
  obtain ⟨m, hm⟩ := eventually_atTop.1 (show ∀ᶠ n in atTop, x n = 0 from hx)
  refine ⟨⟨m, fun i ↦ x i⟩, ?_⟩
  funext n
  by_cases hn : n < m
  · simp only [hn, ↓reduceDIte, pad]
  · simp only [hn, ↓reduceDIte, hm n (le_of_not_gt hn), pad]

private abbrev Choices (f : ℕ → ℕ) :=
  ∀ n : ℕ, {p : ℤ × ℤ // f n < max p.1.natAbs p.2.natAbs}

private theorem cancel_pair (m : ℕ) (k l : ℤ) :
    ∃ p : ℤ × ℤ, m < max p.1.natAbs p.2.natAbs ∧ k * p.1 + l * p.2 = 0 := by
  have hlarge (z : ℤ) (hz : z ≠ 0) : m < (((m + 1 : ℕ) : ℤ) * z).natAbs := by
    rw [Int.natAbs_mul, Int.natAbs_natCast]
    exact lt_of_lt_of_le (Nat.lt_succ_self m) (Nat.le_mul_of_pos_right _ (Int.natAbs_pos.2 hz))
  by_cases hk : k = 0
  · exact ⟨((m + 1 : ℕ), 0),
      lt_max_of_lt_left (by simp only [Int.natAbs_natCast, Nat.lt_succ_self]), by simp [hk]⟩
  · refine ⟨(((m + 1 : ℕ) : ℤ) * l, ((m + 1 : ℕ) : ℤ) * -k),
      lt_max_of_lt_right (hlarge _ (neg_ne_zero.mpr hk)), ?_⟩
    dsimp only [Int.natCast_add, Int.cast_ofNat_Int]
    ring

private def first {f : ℕ → ℕ} (p : Choices f) : Seq := fun n ↦ (p n).val.1

private def second {f : ℕ → ℕ} (p : Choices f) : Seq := fun n ↦ (p n).val.2

private theorem first_continuous (f : ℕ → ℕ) : Continuous (first (f := f)) :=
  continuous_pi fun n ↦ (continuous_subtypeVal.comp (continuous_apply n)).fst

private theorem second_continuous (f : ℕ → ℕ) : Continuous (second (f := f)) :=
  continuous_pi fun n ↦ (continuous_subtypeVal.comp (continuous_apply n)).snd

/-- One linear combination can be made finitely supported off any prescribed prefix. -/
private theorem dense_requirement (f : ℕ → ℕ) (H : AddSubgroup Seq) (hi : initial ≤ H)
    (O : Set Seq) (hO : (H : Set Seq) ⊆ O) (h : H) (k l : ℤ) :
    Dense {p : Choices f | h.val + (k • first p + l • second p) ∈ O} := by
  choose q hq hzero using fun n ↦ cancel_pair (f n) k l
  intro p
  let v : ℕ → Choices f := fun m n ↦ if n < m then p n else ⟨q n, hq n⟩
  have hv : Tendsto v atTop (𝓝 p) := by
    refine tendsto_pi_nhds.2 fun n ↦ tendsto_nhds_of_eventually_eq ?_
    exact (eventually_gt_atTop n).mono fun m hm ↦ ite_eq_left hm
  refine mem_closure_of_tendsto hv (Eventually.of_forall fun m ↦ ?_)
  apply hO
  apply H.add_mem h.property
  apply hi
  change ∀ᶠ n in atTop, (k • first (v m) + l • second (v m)) n = 0
  filter_upwards [eventually_ge_atTop m] with n hn
  simpa [first, second, v, not_lt.mpr hn] using hzero n

private def enlarge (H : AddSubgroup Seq) (a b : Seq) : AddSubgroup Seq :=
  H ⊔ (AddSubgroup.zmultiples a ⊔ AddSubgroup.zmultiples b)

private theorem enlarge_repr {H : AddSubgroup Seq} {a b x : Seq} (hx : x ∈ enlarge H a b) :
    ∃ (h : H) (k l : ℤ), h.val + (k • a + l • b) = x := by
  obtain ⟨h, hh, y, hy, rfl⟩ := AddSubgroup.mem_sup.1 hx
  obtain ⟨u, hu, v, hv, rfl⟩ := AddSubgroup.mem_sup.1 hy
  obtain ⟨k, rfl⟩ := AddSubgroup.mem_zmultiples_iff.1 hu
  obtain ⟨l, rfl⟩ := AddSubgroup.mem_zmultiples_iff.1 hv
  exact ⟨⟨h, hh⟩, k, l, rfl⟩

private theorem enlarge_countable {H : AddSubgroup Seq} (hc : (H : Set Seq).Countable)
    (a b : Seq) : (enlarge H a b : Set Seq).Countable := by
  let : Countable H := hc.to_subtype
  refine (countable_range fun t : H × ℤ × ℤ ↦ t.1.val + (t.2.1 • a + t.2.2 • b)).mono ?_
  intro x hx
  obtain ⟨h, k, l, he⟩ := enlarge_repr hx
  exact ⟨(h, k, l), he⟩

/-- A countable group with all the open sets in which it must stay. -/
private structure Stage where
  group : AddSubgroup Seq
  countable : (group : Set Seq).Countable
  initial_le : initial ≤ group
  opens : Set (Set Seq)
  countable_opens : opens.Countable
  isOpen : ∀ O ∈ opens, IsOpen O
  subset : ∀ O ∈ opens, (group : Set Seq) ⊆ O

/-- Preservation of all old covers and creation of a pair defeating a given bound. -/
private theorem extension (s : Stage) (f : ℕ → ℕ) :
    ∃ p : Choices f, ∀ O ∈ s.opens, (enlarge s.group (first p) (second p) : Set Seq) ⊆ O := by
  let : Countable s.group := s.countable.to_subtype
  let : Countable s.opens := s.countable_opens.to_subtype
  have : Nonempty (Choices f) := by
    choose q hq _ using fun n ↦ cancel_pair (f n) 0 0
    exact ⟨fun n ↦ ⟨q n, hq n⟩⟩
  let U (t : s.opens × s.group × ℤ × ℤ) : Set (Choices f) :=
    {p | t.2.1.val + (t.2.2.1 • first p + t.2.2.2 • second p) ∈ t.1.val}
  have ho : ∀ t, IsOpen (U t) := by
    rintro ⟨O, h, k, l⟩
    exact (s.isOpen O O.property).preimage
      ((continuous_const (y := h.val)).add
        (((first_continuous f).zsmul k).add ((second_continuous f).zsmul l)))
  have hd : ∀ t, Dense (U t) := by
    rintro ⟨O, h, k, l⟩
    exact dense_requirement f s.group s.initial_le O (s.subset O O.property) h k l
  obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  refine ⟨p, fun O hO x hx ↦ ?_⟩
  obtain ⟨h, k, l, rfl⟩ := enlarge_repr hx
  exact mem_iInter.1 hp (⟨O, hO⟩, h, k, l)

private instance : Preorder Stage where
  le s t := s.group ≤ t.group ∧ s.opens ⊆ t.opens
  le_refl _ := ⟨le_rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.trans k.2⟩

private def start : Stage where
  group := initial
  countable := initial_countable
  initial_le := le_rfl
  opens := ∅
  countable_opens := countable_empty
  isOpen _ h := h.elim
  subset _ h := h.elim

variable {ι : Type} [LinearOrder ι]

private theorem chain_directed {s : ι → Stage} (hs : Monotone s) :
    Directed (· ≤ ·) (fun i ↦ (s i).group) :=
  fun i j ↦ ⟨max i j, (hs (le_max_left i j)).1, (hs (le_max_right i j)).1⟩

/-- Each open requirement anywhere in the chain covers the union of all the groups. -/
private theorem chain_subset [Nonempty ι] {s : ι → Stage} (hs : Monotone s) (i : ι)
    {O : Set Seq} (hO : O ∈ (s i).opens) :
    (↑(⨆ j, (s j).group) : Set Seq) ⊆ O := by
  intro x hx
  obtain ⟨j, hj⟩ := (AddSubgroup.mem_iSup_of_directed (chain_directed hs)).1 hx
  exact (s (max i j)).subset O ((hs (le_max_left i j)).2 hO) ((hs (le_max_right i j)).1 hj)

private theorem upper_bound [Countable ι] {s : ι → Stage} (hs : Monotone s) :
    ∃ t : Stage, ∀ i, s i ≤ t := by
  cases isEmpty_or_nonempty ι with
  | inl h => exact ⟨start, fun i ↦ isEmptyElim i⟩
  | inr h =>
    obtain ⟨i⟩ := h
    have : Nonempty ι := ⟨i⟩
    refine ⟨{
      group := ⨆ j, (s j).group
      countable := ?_
      initial_le := (s i).initial_le.trans (le_iSup (fun j ↦ (s j).group) i)
      opens := ⋃ j, (s j).opens
      countable_opens := countable_iUnion fun j ↦ (s j).countable_opens
      isOpen := ?_
      subset := ?_
    }, fun j ↦ ⟨le_iSup (fun k ↦ (s k).group) j, subset_iUnion (fun k ↦ (s k).opens) j⟩⟩
    · rw [AddSubgroup.coe_iSup_of_directed (chain_directed hs)]
      exact countable_iUnion fun j ↦ (s j).countable
    · intro O hO
      obtain ⟨j, hj⟩ := mem_iUnion.1 hO
      exact (s j).isOpen O hj
    · intro O hO
      obtain ⟨j, hj⟩ := mem_iUnion.1 hO
      exact chain_subset hs j hj

private abbrev Index := (ℵ₁ : Cardinal.{0}).ord.ToType

private theorem index_countable (i : Index) : (Iio i).Countable := by
  rw [← le_aleph0_iff_set_countable, ← lt_aleph_one_iff]
  simpa [Index] using Cardinal.mk_Iio_lt i (by simp [Index])

/-- Recursion along the first uncountable ordinal meeting one requirement per step. -/
private theorem build_chain (P : Index → Stage → Prop)
    (step : ∀ i s, ∃ t ≥ s, P i t) :
    ∃ s : Index → Stage, Monotone s ∧ ∀ i, P i (s i) := by
  have next (i : Index) (r : (j : Index) → j < i → Stage) :
      ∃ t, P i t ∧ (Monotone (fun j : Iio i ↦ r j j.property) → ∀ j (h : j < i), r j h ≤ t) := by
    by_cases hm : Monotone (fun j : Iio i ↦ r j j.property)
    · have : Countable (Iio i) := (index_countable i).to_subtype
      obtain ⟨u, hu⟩ := upper_bound hm
      obtain ⟨t, ht, hp⟩ := step i u
      exact ⟨t, hp, fun _ j h ↦ (hu ⟨j, h⟩).trans ht⟩
    · obtain ⟨t, -, hp⟩ := step i start
      exact ⟨t, hp, fun h ↦ (hm h).elim⟩
  choose F hF using next
  let s : Index → Stage := wellFounded_lt.fix (C := fun _ ↦ Stage) F
  have he (i : Index) : s i = F i (fun j _ ↦ s j) := wellFounded_lt.fix_eq F i
  have hs (i : Index) : ∀ j, j < i → s j ≤ s i := by
    refine wellFounded_lt.induction (C := fun i ↦ ∀ j, j < i → s j ≤ s i) i ?_
    intro i ih j hj
    rw [he i]
    apply (hF i (fun k _ ↦ s k)).2 _ j hj
    intro a b hab
    rcases (show a.val ≤ b.val from hab).eq_or_lt with h | h
    · exact le_of_eq (congrArg s h)
    · exact ih b.val (mem_Iio.mp b.property) a.val h
  refine ⟨s, monotone_iff_forall_lt.2 (fun _ j h ↦ hs j _ h), fun i ↦ ?_⟩
  rw [he i]
  exact (hF i _).1

/-- Under CH the same index type can list both bounds and coded sequences of covers. -/
private theorem lists (hCH : continuum.{0} = ℵ₁) :
    ∃ (f : Index → ℕ → ℕ) (U : Index → ℕ → Set ℕ), Surjective f ∧ Surjective U := by
  obtain ⟨f⟩ : Nonempty (Index ≃ (ℕ → ℕ)) := by
    apply Cardinal.eq.1
    simpa only [Index, ord_aleph, mk_toType, Ordinal.card_omega, mk_pi, mk_eq_aleph0, prod_const,
        lift_eq_id, id_eq, aleph0_power_aleph0] using hCH.symm
  obtain ⟨U⟩ : Nonempty (Index ≃ (ℕ → Set ℕ)) := by
    apply Cardinal.eq.1
    simpa only [Index, ord_aleph, mk_toType, Ordinal.card_omega, mk_pi, mk_set, mk_eq_aleph0,
        two_power_aleph0, prod_const, lift_eq_id, id_eq, continuum_power_aleph0] using hCH.symm
  exact ⟨f, U, f.surjective, U.surjective⟩

private def Beats (f : ℕ → ℕ) (H : AddSubgroup Seq) : Prop :=
  ∃ a ∈ H, ∃ b ∈ H, ∀ n, f n < max (a n).natAbs (b n).natAbs

private def Covers (B : ℕ → Set Seq) (U : ℕ → Set ℕ) (H : AddSubgroup Seq) : Prop :=
  ∀ n, ∀ x ∈ H, ∃ m ∈ U n, x ∈ B m

private def Selected (B : ℕ → Set Seq) (U : ℕ → Set ℕ) (s : Stage) : Prop :=
  Covers B U s.group → ∃ k : ℕ → ℕ, (∀ n, k n ∈ U n) ∧ (⋃ n, B (k n)) ∈ s.opens

private theorem meet_pair (f : ℕ → ℕ) (s : Stage) :
    ∃ t ≥ s, Beats f t.group := by
  obtain ⟨p, hp⟩ := extension s f
  refine ⟨{
    group := enlarge s.group (first p) (second p)
    countable := enlarge_countable s.countable _ _
    initial_le := s.initial_le.trans le_sup_left
    opens := s.opens
    countable_opens := s.countable_opens
    isOpen := s.isOpen
    subset := hp
  }, ⟨le_sup_left, Subset.rfl⟩, first p, ?_, second p, ?_, fun n ↦ (p n).property⟩
  · exact (le_sup_left.trans le_sup_right : AddSubgroup.zmultiples (first p) ≤
      enlarge s.group (first p) (second p)) (AddSubgroup.mem_zmultiples _)
  · exact (le_sup_right.trans le_sup_right : AddSubgroup.zmultiples (second p) ≤
      enlarge s.group (first p) (second p)) (AddSubgroup.mem_zmultiples _)

private theorem meet_both (B : ℕ → Set Seq) (hB : ∀ m, IsOpen (B m))
    (f : ℕ → ℕ) (U : ℕ → Set ℕ) (s : Stage) :
    ∃ u ≥ s, Beats f u.group ∧ Selected B U u := by
  obtain ⟨t, hst, ht⟩ := meet_pair f s
  by_cases h : Covers B U t.group
  · have : Countable t.group := t.countable.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat t.group
    choose k hk hx using fun n ↦ h n (e n) (e n).property
    let O := ⋃ n, B (k n)
    have ho : IsOpen O := isOpen_iUnion fun n ↦ hB (k n)
    have hsub : (t.group : Set Seq) ⊆ O := by
      intro x hx'
      obtain ⟨n, hn⟩ := he ⟨x, hx'⟩
      refine mem_iUnion.2 ⟨n, ?_⟩
      simpa only [hn] using hx n
    refine ⟨{
      group := t.group
      countable := t.countable
      initial_le := t.initial_le
      opens := insert O t.opens
      countable_opens := t.countable_opens.insert O
      isOpen := ?_
      subset := ?_
    }, hst.trans ⟨le_rfl, subset_insert _ _⟩, ht, fun _ ↦ ⟨k, hk, mem_insert _ _⟩⟩
    · rintro V (rfl | hV)
      · exact ho
      · exact t.isOpen V hV
    · rintro V (rfl | hV)
      · exact hsub
      · exact t.subset V hV
  · exact ⟨t, hst, ht, fun h' ↦ (h h').elim⟩

private theorem construct (hCH : continuum.{0} = ℵ₁)
    (B : ℕ → Set Seq) (hB : ∀ m, IsOpen (B m)) :
    ∃ G : AddSubgroup Seq, (∀ f, Beats f G) ∧
      ∀ U, Covers B U G → ∃ k : ℕ → ℕ, (∀ n, k n ∈ U n) ∧ (G : Set Seq) ⊆ ⋃ n, B (k n) := by
  obtain ⟨f, U, hf, hU⟩ := lists hCH
  obtain ⟨s, hs, hp⟩ := build_chain
    (fun i t ↦ Beats (f i) t.group ∧ Selected B (U i) t)
    (fun i ↦ meet_both B hB (f i) (U i))
  have : Nonempty Index := (hf (fun _ ↦ 0)).elim fun i _ ↦ ⟨i⟩
  let G := ⨆ i, (s i).group
  have hG (i : Index) : (s i).group ≤ G := le_iSup (fun j ↦ (s j).group) i
  refine ⟨G, ?_, ?_⟩
  · intro g
    obtain ⟨i, rfl⟩ := hf g
    obtain ⟨a, ha, b, hb, hab⟩ := (hp i).1
    exact ⟨a, hG i ha, b, hG i hb, hab⟩
  · intro V hV
    obtain ⟨i, rfl⟩ := hU V
    obtain ⟨k, hk, hk'⟩ := (hp i).2 fun n x hx ↦ hV n x (hG i hx)
    exact ⟨k, hk, chain_subset hs i hk'⟩

/-- Allow covers containing the whole space so that translated neighbourhoods need no
special case. -/
private def SingleChoice (G : AddSubgroup Seq) : Prop :=
  ∀ A : ℕ → Set (Set G), (∀ n (x : G), ∃ V ∈ A n, IsOpen V ∧ x ∈ V) →
    ∃ V : ℕ → Set G, (∀ n, V n ∈ A n) ∧ ∀ x, ∃ n, x ∈ V n

private theorem singleChoice_of_basis (G : AddSubgroup Seq) (B : ℕ → Set Seq)
    (hB : IsTopologicalBasis (range B))
    (hselect : ∀ U, Covers B U G →
      ∃ k : ℕ → ℕ, (∀ n, k n ∈ U n) ∧ (G : Set Seq) ⊆ ⋃ n, B (k n)) :
    SingleChoice G := by
  intro A hA
  let U (n : ℕ) := {m | ∃ V ∈ A n, (Subtype.val : G → Seq) ⁻¹' B m ⊆ V}
  have hu : Covers B U G := by
    intro n x hx
    obtain ⟨V, hv, ho, hV⟩ := hA n ⟨x, hx⟩
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.1 ho
    obtain ⟨_, ⟨m, rfl⟩, hm, hsub⟩ := hB.exists_subset_of_mem_open (show x ∈ W from hV) hw
    exact ⟨m, ⟨_, hv, preimage_mono hsub⟩, hm⟩
  obtain ⟨k, hk, hcov⟩ := hselect U hu
  choose V hV hsub using fun n ↦ show ∃ V ∈ A n, (Subtype.val : G → Seq) ⁻¹' B (k n) ⊆ V
    from hk n
  refine ⟨V, hV, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hcov x.property)
  exact ⟨n, hsub n hn⟩

private theorem rothberger {G : AddSubgroup Seq} (h : SingleChoice G) :
    IsRothbergerSpace G := by
  intro A hA
  have hA' (n : ℕ) (x : G) : ∃ V ∈ A n, IsOpen V ∧ x ∈ V := by
    obtain ⟨V, hv, hx⟩ := (hA n).covers x
    exact ⟨V, hv, (hA n).isOpen V hv, hx⟩
  obtain ⟨V, hV, hcov⟩ := h A hA'
  refine ⟨V, hV, ⟨⟨range_nonempty _, fun x ↦ ?_, ?_⟩, ?_⟩⟩
  · obtain ⟨n, hn⟩ := hcov x
    exact ⟨V n, mem_range_self _, hn⟩
  · rintro ⟨n, hn⟩
    exact (hA n).not_univ (hn ▸ hV n)
  · rintro _ ⟨n, rfl⟩
    exact (hA n).isOpen _ (hV n)

private theorem rothberger_bounded {G : AddSubgroup Seq} (h : SingleChoice G) :
    IsRothbergerBoundedAddGroup G := by
  intro U hU
  let V (n : ℕ) (g : G) := {x : G | x - g ∈ U n}
  have hv (n : ℕ) (x : G) : ∃ W ∈ range (V n), IsOpen W ∧ x ∈ W := by
    refine ⟨V n x, mem_range_self _, (hU n).1.preimage (continuous_id.sub continuous_const), ?_⟩
    simpa [V] using (hU n).2
  obtain ⟨W, hW, hcov⟩ := h (fun n ↦ range (V n)) hv
  choose g hg using hW
  refine ⟨g, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hcov x
  rw [← hg n] at hn
  exact ⟨n, x - g n, hn, (add_sub_cancel _ _).symm⟩

private theorem square {G : AddSubgroup Seq} (h : ∀ f, Beats f G) :
    ¬ IsMengerBoundedAddGroup (G × G) := by
  let V (n : ℕ) := {p : G × G | p.1.val n = 0 ∧ p.2.val n = 0}
  have hv (n : ℕ) : IsOpen (V n) ∧ (0 : G × G) ∈ V n := by
    have ho : IsOpen {x : G | x.val n = 0} :=
      (isOpen_discrete ({0} : Set ℤ)).preimage (show Continuous (fun x : G ↦ x.val n) from
        (continuous_apply n).comp continuous_subtypeVal)
    exact ⟨(ho.preimage continuous_fst).inter (ho.preimage continuous_snd), rfl, rfl⟩
  intro hM
  obtain ⟨F, hF⟩ := hM V hv
  let size (n : ℕ) (p : G × G) := max (p.1.val n).natAbs (p.2.val n).natAbs
  obtain ⟨a, ha, b, hb, hab⟩ := h (fun n ↦ (F n).sup (size n))
  obtain ⟨n, p, hp, u, hu, he⟩ := hF (⟨a, ha⟩, ⟨b, hb⟩)
  have hsize : (F n).sup (size n) < size n (p + u) := by
    rw [← he]
    exact hab n
  have hu₁ : u.1.val n = 0 := hu.1
  have hu₂ : u.2.val n = 0 := hu.2
  have heq : size n (p + u) = size n p := by simp only [Prod.fst_add, AddSubgroup.coe_add,
      Pi.add_apply, hu₁, add_zero, Prod.snd_add, hu₂, size]
  rw [heq] at hsize
  exact (not_lt_of_ge (Finset.le_sup hp)) hsize

/-- Under CH there is a subgroup of the Baer–Specker group that is Rothberger as a space
and Rothberger-bounded as a group, and whose square fails Menger-boundedness. -/
theorem exists_rothberger_subgroup (hCH : continuum.{0} = ℵ₁) :
    ∃ G : AddSubgroup (ℕ → ℤ), IsRothbergerSpace G ∧
      IsRothbergerBoundedAddGroup G ∧ ¬ IsMengerBoundedAddGroup (G × G) := by
  obtain ⟨b, hc, -, hb⟩ := exists_countable_basis Seq
  obtain ⟨V, hV, -⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : Seq)) isOpen_univ
  obtain ⟨B, rfl⟩ := hc.exists_eq_range ⟨V, hV⟩
  obtain ⟨G, hg, hsel⟩ := construct hCH B fun m ↦ hb.isOpen (mem_range_self m)
  have hG := singleChoice_of_basis G B hb hsel
  exact ⟨G, rothberger hG, rothberger_bounded hG, square hg⟩

/-- The positive answer to SPM Bulletin 21, Problem 4.1 (TBE-OP-2447). -/
theorem proved : SpmChRothbergerBoundedGroupSquareNotMengerBounded := by
  intro hCH
  obtain ⟨G, -, hG⟩ := exists_rothberger_subgroup hCH
  exact ⟨G, hG⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2447

end
end _Consolidated_007

-- Source: TbeOp3103.lean
section _Consolidated_008

/-!
# TBE-OP-3103: the class of hypotopologies is not simple

A convergence `ξ : Filter X → X → Prop` is a *hypotopology* if it is centred, isotone, and
determined by the adherences of its countably complete filters
(`SpmAndArxivSurveys.IsHypotopology`). The class of hypotopologies is *simple* if it contains a
member `(Z, η)` that is initially dense: every hypotopology `ξ` is the initial convergence of the
family of all continuous maps from `ξ` to `η`. We prove that no such `(Z, η)` exists (`proved`).

This answers Problem 3 of J. Wojciechowski, *Three problems in convergence theory*,
arXiv:2110.03538, which asks whether it can be proved in ZFC that the class of hypotopologies is
not simple (only the statement of the problem and the relevant definitions were read). The
answer is due to F. Mynard and J. Wojciechowski, *When is a category of adherence-determined
convergences simple?*, arXiv:2112.11954v1 (2021, preprint), Corollary 15 (read in full). They
derive it from a characterisation of the classes of filters whose adherence-determined
convergences form a simple class (their Theorem 8), together with a lemma on the closed
unbounded filter on a regular cardinal (their Lemma 12); their Remark 14 sketches a direct proof
from that lemma, valid against any convergence `η`. Nothing here is claimed as new.

The argument below follows the direct route of their Remark 14, with the prime convergence used
in the proof of their Theorem 8 (a single non-isolated point `none`, to which exactly the
filters not meshing a fixed filter `C` converge). The following simplification is the agents'
own: in place of the closed unbounded filter we use the filter `coSmall` of sets whose
complement has cardinality at most `c` on a set of cardinality `2 ^ c`, for which the filter
required by their Lemma 12 can be taken principal (`exists_disjoint_map_eq`). As in their
Remark 14, no property of `η` is used.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Cardinal
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3103

/-! ### The co-small filter -/

section CoSmall

variable {S : Type} {c : Cardinal}

/-- The filter of subsets of `S` whose complement has cardinality at most `c`, for an infinite
cardinal `c`. -/
def coSmall (S : Type) (c : Cardinal.{0}) (hc : ℵ₀ ≤ c) : Filter S where
  sets := {B | #(Bᶜ : Set S) ≤ c}
  univ_sets := by simp only [mem_ofPred_eq, compl_univ, mk_eq_zero, zero_le]
  sets_of_superset {B B'} hB hBB' := (mk_le_mk_of_subset (compl_subset_compl.2 hBB')).trans hB
  inter_sets {B B'} hB hB' := by
    change #((B ∩ B')ᶜ : Set S) ≤ c
    rw [compl_inter]
    exact (mk_union_le _ _).trans (add_le_of_le hc hB hB')

/-- Membership in the co-small filter. -/
theorem mem_coSmall {hc : ℵ₀ ≤ c} {B : Set S} : B ∈ coSmall S c hc ↔ #(Bᶜ : Set S) ≤ c :=
  Iff.rfl

/-- The co-small filter is closed under countable intersections. -/
theorem iInter_mem_coSmall (hc : ℵ₀ ≤ c) (B : ℕ → Set S) (hB : ∀ n, B n ∈ coSmall S c hc) :
    (⋂ n, B n) ∈ coSmall S c hc := by
  rw [mem_coSmall, compl_iInter]
  refine (mk_iUnion_le _).trans ?_
  rw [mk_nat]
  calc ℵ₀ * ⨆ n, #((B n)ᶜ : Set S) ≤ c * c :=
        mul_le_mul' hc (ciSup_le' fun n => hB n)
    _ = c := mul_eq_self hc

/-- The co-small filter is proper on a set of cardinality greater than `c`. -/
theorem coSmall_neBot (hc : ℵ₀ ≤ c) (hS : c < #S) : (coSmall S c hc).NeBot := by
  refine ⟨fun h => ?_⟩
  have h' : (∅ : Set S) ∈ coSmall S c hc := empty_mem_iff_bot.2 h
  rw [mem_coSmall, compl_empty, mk_univ] at h'
  exact (lt_irrefl _ (hS.trans_le h'))

/-- The key lemma (a variant of Lemma 12 of Mynard--Wojciechowski): for every map `g` from `S`
to a set of cardinality at most `c`, some filter disjoint from the co-small filter has the same
image under `g`. -/
theorem exists_disjoint_map_eq {Z : Type} (hc : ℵ₀ ≤ c) (hZ : #Z ≤ c) (g : S → Z) :
    ∃ P : Filter S, Disjoint P (coSmall S c hc) ∧ map g P = map g (coSmall S c hc) := by
  set Z' : Set Z := {z | c < #(g ⁻¹' {z} : Set S)} with hZ'
  have hne : ∀ z ∈ Z', (g ⁻¹' {z}).Nonempty := by
    intro z hz
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    have hz' : c < #(g ⁻¹' {z} : Set S) := hz
    rw [h, mk_eq_zero_iff.2 (by simp only [isEmpty_coe_sort])] at hz'
    exact not_lt_zero hz'
  let σ : Z' → S := fun z => (hne z z.property).some
  have hσ : ∀ z : Z', g (σ z) = z := fun z => (hne z z.property).some_mem
  have hmap : map g (coSmall S c hc) = 𝓟 Z' := by
    ext B
    rw [mem_map, mem_coSmall, mem_principal, ← preimage_compl]
    constructor
    · intro hB z hz
      by_contra hzB
      have hsub : g ⁻¹' {z} ⊆ g ⁻¹' Bᶜ := preimage_mono (singleton_subset_iff.2 hzB)
      exact lt_irrefl _ (hz.trans_le ((mk_le_mk_of_subset hsub).trans hB))
    · intro hB
      have heq : g ⁻¹' Bᶜ = ⋃ z ∈ Bᶜ, g ⁻¹' {z} := by
        rw [← preimage_iUnion₂, biUnion_of_singleton]
      rw [heq]
      refine (mk_biUnion_le _ _).trans ?_
      calc #(Bᶜ : Set Z) * ⨆ z : (Bᶜ : Set Z), #(g ⁻¹' {z.val} : Set S) ≤ c * c := by
            refine mul_le_mul' ((mk_set_le _).trans hZ) (ciSup_le' fun z => ?_)
            exact not_lt.1 fun h => z.property (hB h)
        _ = c := mul_eq_self hc
  refine ⟨𝓟 (range σ), ?_, ?_⟩
  · rw [disjoint_principal_left, mem_coSmall, compl_compl]
    exact mk_range_le.trans ((mk_subtype_le _).trans hZ)
  · rw [hmap, map_principal, ← range_comp]
    congr 1
    ext z
    simp only [mem_range, Function.comp_apply, hσ]
    exact ⟨fun ⟨w, hw⟩ => hw ▸ w.property, fun hz => ⟨⟨z, hz⟩, rfl⟩⟩

end CoSmall

/-! ### The witness convergence -/

section Witness

variable {S : Type}

/-- The convergence on `Option S` in which every point `some t` is isolated and a filter
converges to `none` exactly when it does not mesh the image of `C`. -/
def xi (C : Filter S) (F : Filter (Option S)) : Option S → Prop
  | some t => F ≤ pure (some t)
  | none => Disjoint F (map some C)

/-- The witness convergence is a hypotopology when `C` is closed under countable
intersections. -/
theorem xi_isHypotopology (C : Filter S)
    (hC : ∀ B : ℕ → Set S, (∀ n, B n ∈ C) → (⋂ n, B n) ∈ C) : IsHypotopology (xi C) := by
  refine ⟨fun x => ?_, fun ℱ 𝒢 x h₁ h₂ => ?_, fun ℱ x h => ?_⟩
  · cases x with
    | some t => exact le_rfl
    | none =>
      change Disjoint (pure none) (map some C)
      rw [← principal_singleton, disjoint_principal_left, mem_map]
      convert univ_mem (f := C)
      ext s
      simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, reduceCtorEq,
          not_false_eq_true, mem_univ]
  · cases x with
    | some t => exact h₁.trans h₂
    | none => exact Disjoint.mono_left h₁ h₂
  · by_contra hn
    cases x with
    | some t =>
      have hcc : ∀ B : ℕ → Set (Option S), (∀ n, B n ∈ 𝓟 {some t}ᶜ) →
          (⋂ n, B n) ∈ 𝓟 {some t}ᶜ := fun B hB =>
        mem_principal.2 (subset_iInter fun n => mem_principal.1 (hB n))
      have hmesh : (𝓟 {some t}ᶜ ⊓ ℱ).NeBot := by
        rw [neBot_iff, inf_comm, Ne, inf_principal_eq_bot, compl_compl]
        exact fun h' => hn (le_pure_iff.2 h')
      obtain ⟨U, hU, hUt⟩ := h _ hcc hmesh
      have h1 : {some t}ᶜ ∈ (U : Filter (Option S)) := le_principal_iff.1 hU
      have h2 : {some t} ∈ (U : Filter (Option S)) := le_pure_iff.1 hUt
      have := (U : Filter (Option S)).inter_mem h1 h2
      rw [compl_inter_self] at this
      exact U.neBot.ne (empty_mem_iff_bot.1 this)
    | none =>
      have hcc : ∀ B : ℕ → Set (Option S), (∀ n, B n ∈ map some C) →
          (⋂ n, B n) ∈ map some C := fun B hB => by
        rw [mem_map, preimage_iInter]
        exact hC _ fun n => hB n
      have hmesh : (map some C ⊓ ℱ).NeBot := by
        rw [neBot_iff, inf_comm, Ne, ← disjoint_iff]
        exact hn
      obtain ⟨U, hU, hUn⟩ := h _ hcc hmesh
      have hUn' : Disjoint (U : Filter (Option S)) (map some C) := hUn
      exact U.neBot.ne (disjoint_self.1 (hUn'.mono_right hU))

/-- The image of a proper filter `C` does not converge to `none`. -/
theorem not_xi_map_some (C : Filter S) [C.NeBot] : ¬ xi C (map some C) none := by
  intro h
  have h' : Disjoint (map some C) (map some C) := h
  exact (map_neBot (f := C) (m := some)).ne (disjoint_self.1 h')

end Witness

/-- **TBE-OP-3103** (Mynard--Wojciechowski, arXiv:2112.11954, Corollary 15): the class of
hypotopologies is not simple; no hypotopology is initially dense in the class of all
hypotopologies. As in their Remark 14, the proof does not use that `η` is a hypotopology. -/
theorem proved : SpmAndArxivSurveys.WojciechowskiClassOfHypotopologiesNotSimpleZfc := by
  rintro ⟨Z, η, -, h⟩
  have hc : ℵ₀ ≤ #(Z ⊕ ℕ) := aleph0_le_mk _
  have hZ : #Z ≤ #(Z ⊕ ℕ) := mk_le_of_injective Sum.inl_injective
  have hS : #(Z ⊕ ℕ) < #(Set (Z ⊕ ℕ)) := by
    rw [mk_set]
    exact cantor _
  set C := coSmall (Set (Z ⊕ ℕ)) #(Z ⊕ ℕ) hc
  have : C.NeBot := coSmall_neBot hc hS
  refine not_xi_map_some C ((h _ (xi C) (xi_isHypotopology C (iInter_mem_coSmall hc))
    (map some C) none).2 fun f hf => ?_)
  obtain ⟨P, hPC, hPmap⟩ := exists_disjoint_map_eq hc hZ (f ∘ some)
  have hconv : xi C (map some P) none := (disjoint_map (Option.some_injective _)).2 hPC
  have := hf _ _ hconv
  rwa [map_map, hPmap, ← map_map] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp3103

end
end
end _Consolidated_008

-- Source: TbeOp3105/Space.lean
section _Consolidated_009

/-!
# A first-countable subspace of a compact Hausdorff product

Support for TBE-OP-3105.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology Filter
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3105

open AlexandroffDuplicate SpmAndArxivSurveys

/-- The Cantor space indexing the columns. -/
abbrev B := ℕ → Bool

/-- The ambient horizontal compactum, the Alexandroff duplicate of the Cantor space. -/
abbrev Y := AlexandroffDuplicate B

/-- At infinite height only the inner copy is retained. -/
abbrev Space := {p : Y × OnePoint ℕ // p.2 = ∞ → p.1 ∈ range inner}

/-- All sets in a T₁ space are saturated. -/
theorem saturated {A : Type} [TopologicalSpace A] [T1Space A] (K : Set A) :
    IsSaturatedSet K := by
  apply Subset.antisymm
  · intro x hx
    exact mem_sInter.mpr fun _ h => h.2 hx
  · intro x hx
    by_contra hn
    have hsub : K ⊆ {x}ᶜ := fun y hy e => hn (mem_singleton_iff.mp e ▸ hy)
    exact (mem_sInter.mp hx _ ⟨isOpen_compl_singleton, hsub⟩) rfl

/-- A full horizontal slice at finite height. -/
def level (n : ℕ) (y : Y) : Space := ⟨(y, n), by simp⟩

/-- The indicated point in an outer column. -/
def dot (b : B) (n : ℕ) := level n (outer b)

/-- A point on the top compact set. -/
def topPoint (b : B) : Space := ⟨(inner b, ∞), fun _ => mem_range_self b⟩

/-- The roof is continuously parametrized by the Cantor space. -/
theorem cont_top : Continuous topPoint :=
  (AlexandroffDuplicate.continuous_inner.prodMk continuous_const).subtype_mk _

/-- The top set as a point of the upper hyperspace. -/
def roof : SmythCarrier Space :=
  ⟨range topPoint, range_nonempty _, isCompact_range cont_top, saturated _⟩

private theorem heights : Tendsto ((↑) : ℕ → OnePoint ℕ) atTop (𝓝 ∞) := by
  simpa only [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop]
    using (OnePoint.tendsto_coe_infty (X := ℕ))

/-- A compact subset contains only boundedly many heights in each fixed outer column. -/
theorem eventually_misses (K : SmythCarrier Space) (b : B) :
    ∀ᶠ n in atTop, dot b n ∉ K.val := by
  let z : Y × OnePoint ℕ := (outer b, ∞)
  have hc := (K.property.2.1.image continuous_subtypeVal).isClosed
  have hout : z ∉ Subtype.val '' K.val := by
    rintro ⟨p, _, he⟩
    obtain ⟨c, hc⟩ := p.property (congrArg Prod.snd he)
    exact inner_ne_outer c b (hc.trans (congrArg Prod.fst he))
  have ht : Tendsto (fun n : ℕ => (outer b, (n : OnePoint ℕ))) atTop (𝓝 z) :=
    tendsto_const_nhds.prodMk_nhds heights
  filter_upwards [ht (hc.isOpen_compl.mem_nhds hout)] with n hn hm
  exact hn (mem_image_of_mem Subtype.val hm)

/-- There are more than countably many columns. -/
theorem not_countable_columns : ¬ (univ : Set B).Countable := by
  have he : Cardinal.mk B = Cardinal.continuum.{0} := by simp only [B, Cardinal.mk_pi,
      Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat, Cardinal.prod_const,
      Cardinal.lift_eq_id, id_eq, Cardinal.mk_eq_aleph0, Cardinal.two_power_aleph0]
  intro h
  let := countable_univ_iff.mp h
  have hle : Cardinal.mk B ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  exact Cardinal.aleph0_lt_continuum.not_ge (he ▸ hle)

private theorem finite_compl {V : Set Y} (hv : IsOpen V) (hi : range inner ⊆ V) :
    Vᶜ.Finite := by
  have hopen (z : ↥(Vᶜ : Set Y)) : IsOpen ({z.val} : Set Y) := by
    obtain ⟨y, hy⟩ : ∃ y, z.val = outer y := by
      have hz := z.property
      generalize he : z.val = q at hz ⊢
      induction q using AlexandroffDuplicate.induction with
      | inner b => exact (hz (hi (mem_range_self b))).elim
      | outer b => exact ⟨b, rfl⟩
    rw [hy]
    exact isOpen_singleton_outer y
  have hcov : Vᶜ ⊆ ⋃ z : ↥(Vᶜ : Set Y), ({z.val} : Set Y) := fun z hz =>
    mem_iUnion.mpr ⟨⟨z, hz⟩, rfl⟩
  obtain ⟨F, hf⟩ := hv.isClosed_compl.isCompact.elim_finite_subcover _ hopen hcov
  exact (F.finite_toSet.image Subtype.val).subset fun z hz => by simpa only [mem_image,
      SetLike.mem_coe, Subtype.exists, mem_compl_iff, exists_and_right, exists_eq_right,
      iUnion_coe_set, mem_iUnion, mem_singleton_iff, exists_prop, exists_eq_right'] using hf hz

/-- Every open neighborhood of the roof contains a compact slice missing at most n outer
columns at height n. -/
theorem slice_in_open (U : Set Space) (hu : IsOpen U) (hr : roof.val ⊆ U) :
    ∃ (L : SmythCarrier Space) (n : ℕ) (F : Finset B), L.val ⊆ U ∧
      F.card ≤ n ∧ ∀ b ∉ F, dot b n ∈ L.val := by
  classical
  obtain ⟨O, ho, he⟩ := isOpen_induced_iff.mp hu
  have htop : range (inner : B → Y) ×ˢ ({∞} : Set (OnePoint ℕ)) ⊆ O := by
    rintro ⟨_, _⟩ ⟨⟨b, rfl⟩, rfl⟩
    have := hr (mem_range_self (f := topPoint) b)
    rwa [← he] at this
  obtain ⟨V, W, hv, hw, hi, hinf, hrect⟩ :=
    generalized_tube_lemma (isCompact_range AlexandroffDuplicate.continuous_inner)
      isCompact_singleton ho htop
  have hfin := finite_compl hv hi
  have hclosed : IsClosed V := by
    rw [← isOpen_compl_iff]
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    induction y using AlexandroffDuplicate.induction with
    | inner b => exact (hy (hi (mem_range_self b))).elim
    | outer b =>
      exact mem_of_superset ((isOpen_singleton_outer b).mem_nhds rfl) (singleton_subset_iff.mpr hy)
  let F := (hfin.preimage (show Injective (outer : B → Y) from fun _ _ e => outer_inj.mp e).injOn
    ).toFinset
  obtain ⟨n, hn, hw'⟩ := ((eventually_ge_atTop F.card).and
    (heights (hw.mem_nhds (hinf rfl)))).exists
  have cont : Continuous (level n) := (continuous_id.prodMk continuous_const).subtype_mk _
  let K := level n '' V
  have hk : K.Nonempty := ⟨_, mem_image_of_mem _ (hi (mem_range_self (default : B)))⟩
  refine ⟨⟨K, hk, hclosed.isCompact.image cont, saturated _⟩, n, F, ?_, hn, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    rw [← he]
    exact hrect ⟨hy, hw'⟩
  · intro b hb
    apply mem_image_of_mem
    by_contra h
    exact hb (by simpa [F] using h)

end TopologyByExample.OpenProblems.Solutions.TbeOp3105

end
end _Consolidated_009

-- Source: TbeOp3307.lean
section _Consolidated_010

/-!
# TBE-OP-3307: transitive distal groups of homeomorphisms are left bounded

We prove `proved : SpmAndArxivSurveys.BanakhProtasovTransitiveDistalSubgroupLeftBounded`, a
positive answer to Protasov's Problem 5 in *Some open problems in topological algebra* by Banakh,
Choban, Guran and Protasov (2012): if `X` is compact Hausdorff and `H` is a group of
homeomorphisms of `X` that is distal (for distinct `x₁, x₂` and any `x` there is a neighbourhood
`U` of `x` with `{h x₁, h x₂} ⊄ U` for every `h ∈ H`, uniformly in `h`, as defined in the source),
then `H` is left bounded in the topology of pointwise convergence. Transitivity is not used.

The argument is the classical enveloping-semigroup method of Ellis. Let `E` be the closure of `H`
in `X^X`. It is closed under composition; distality makes every element of `E` injective; and
the Ellis–Numakura lemma, applied to the compact semigroup `E ∘ p`, gives an idempotent that
must be the identity, so every `p ∈ E` has a left inverse in `E`. Approximating that inverse by
elements of `H` covers `E` by open sets indexed by `H`; a finite subcover gives the finite set of
left translates. The deduction was written for this problem; it is a short consequence of Ellis's
theory and is not claimed as new.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3307

open Set Filter Topology TopologicalSpace Function

noncomputable section

open SpmAndArxivSurveys

variable {X : Type} [TopologicalSpace X]

private def maps (H : Set (X ≃ₜ X)) : Set (X → X) := (fun h : X ≃ₜ X ↦ (h : X → X)) '' H

private theorem right_cont (p : X → X) : Continuous (fun q : X → X ↦ q ∘ p) :=
  continuous_pi fun x ↦ continuous_apply (p x)

private theorem compose_closed {H : Set (X ≃ₜ X)}
    (hm : ∀ f ∈ H, ∀ g ∈ H, f.trans g ∈ H) {a b : X → X}
    (ha : a ∈ closure (maps H)) (hb : b ∈ closure (maps H)) : a ∘ b ∈ closure (maps H) := by
  apply Set.MapsTo.closure_left (f := fun a : X → X ↦ a ∘ b) _ (right_cont b) isClosed_closure ha
  rintro _ ⟨h, hh, rfl⟩
  apply map_mem_closure (t := maps H) (f := fun p : X → X ↦ h ∘ p)
    (continuous_pi fun x ↦ h.continuous.comp (continuous_apply x)) hb
  rintro _ ⟨g, hg, rfl⟩
  exact ⟨g.trans h, hm g hg h hh, rfl⟩

private theorem injective_limits {H : Set (X ≃ₜ X)}
    (hd : ∀ x y z : X, x ≠ y → ∃ U : Set X, IsOpen U ∧ z ∈ U ∧
      ∀ h ∈ H, ¬ (h x ∈ U ∧ h y ∈ U)) {p : X → X} (hp : p ∈ closure (maps H)) :
    Injective p := by
  intro x y he
  by_contra hn
  obtain ⟨U, ho, hx, hh⟩ := hd x y (p x) hn
  let W := {f : X → X | f x ∈ U} ∩ {f | f y ∈ U}
  have hw : IsOpen W := (ho.preimage (continuous_apply x)).inter (ho.preimage (continuous_apply y))
  obtain ⟨_, hw', h, hH, rfl⟩ := mem_closure_iff.mp hp W hw ⟨hx, show p y ∈ U from he ▸ hx⟩
  exact hh h hH hw'

variable [CompactSpace X] [T2Space X]

private theorem left_inverse {H : Set (X ≃ₜ X)} (hi : Homeomorph.refl X ∈ H)
    (hm : ∀ f ∈ H, ∀ g ∈ H, f.trans g ∈ H)
    (hinj : ∀ p ∈ closure (maps H), Injective p) {p : X → X} (hp : p ∈ closure (maps H)) :
    ∃ q ∈ closure (maps H), q ∘ p = id := by
  classical
  let E := closure (maps H)
  have hid : id ∈ E := subset_closure ⟨Homeomorph.refl X, hi, rfl⟩
  let S := (fun q : X → X ↦ q ∘ p) '' E
  have hc : IsCompact S := isClosed_closure.isCompact.image (right_cont p)
  have sub : S ⊆ E := by
    rintro _ ⟨q, hq, rfl⟩
    exact compose_closed hm hq hp
  let : Semigroup (X → X) := { mul := (· ∘ ·), mul_assoc := fun _ _ _ ↦ rfl }
  have hs (a : X → X) (ha : a ∈ S) (b : X → X) (hb : b ∈ S) : a * b ∈ S := by
    obtain ⟨q, hq, rfl⟩ := hb
    exact ⟨a ∘ q, compose_closed hm (sub ha) hq, rfl⟩
  obtain ⟨u, hu, he⟩ := exists_idempotent_in_compact_subsemigroup (fun q ↦ right_cont q)
    S ⟨_, id, hid, rfl⟩ hc hs
  have eqid : u = id := funext fun x ↦ hinj u (sub hu) (congrFun he x)
  exact eqid ▸ hu

/-- Pointwise identity neighborhoods of a distal action have finitely many left translates
covering the acting group. -/
theorem proved : BanakhProtasovTransitiveDistalSubgroupLeftBounded := by
  classical
  intro X t hc ht H hi hm hs _ hd F U hU
  let E := closure (maps H)
  let V (a : ↥H) := ⋂ x ∈ F, {p : X → X | a.val.symm (p x) ∈ U x}
  have vo (a : ↥H) : IsOpen (V a) := F.finite_toSet.isOpen_biInter fun x hx ↦
    (hU x hx).1.preimage (a.val.symm.continuous.comp (continuous_apply x))
  have cov : E ⊆ ⋃ a, V a := by
    intro p hp
    obtain ⟨q, hq, he⟩ := left_inverse hi hm (fun _ h ↦ injective_limits hd h) hp
    let W := ⋂ x ∈ F, {r : X → X | r (p x) ∈ U x}
    have wo : IsOpen W := F.finite_toSet.isOpen_biInter fun x hx ↦
      (hU x hx).1.preimage (continuous_apply (p x))
    have hqw : q ∈ W := by
      refine mem_iInter₂.mpr fun x hx ↦ ?_
      change q (p x) ∈ U x
      rw [show q (p x) = x from congrFun he x]
      exact (hU x hx).2
    obtain ⟨_, hw, g, hg, rfl⟩ := mem_closure_iff.mp hq W wo hqw
    refine mem_iUnion.mpr ⟨⟨g.symm, hs g hg⟩, mem_iInter₂.mpr fun x hx ↦ ?_⟩
    exact mem_iInter₂.mp hw x hx
  obtain ⟨K, hK⟩ := isClosed_closure.isCompact.elim_finite_subcover V vo cov
  refine ⟨K, fun h ↦ ?_⟩
  have hh : (h.val : X → X) ∈ E := subset_closure ⟨h.val, h.property, rfl⟩
  obtain ⟨a, ha, hv⟩ := mem_iUnion₂.mp (hK hh)
  refine ⟨a, ha, ⟨h.val.trans a.val.symm, hm _ h.property _ (hs _ a.property)⟩,
    fun x hx ↦ mem_iInter₂.mp hv x hx, fun x ↦ ?_⟩
  exact (a.val.apply_symm_apply (h.val x)).symm

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3307

end
end _Consolidated_010

-- Source: TbeOp3496.lean
section _Consolidated_011

/-!
# TBE-OP-3496: a σ-compact-finite weak base of a separable space is countable

We prove `SpmAndArxivSurveys.LinZhangSeparableRegularSigmaCompactFiniteWeakBaseCountable`, in
the stronger form that the given weak base is itself countable (regularity is not used). Each
local family is countable, and for each point `x` and compact-finite family `F` some member of
the local family at `x` meets only finitely many members of `F` (otherwise a sequence converging
to `x` would meet infinitely many members). Closing the local families at a countable dense set
under "add the finitely many members of `F n` meeting a chosen set" gives a countable family `A`;
the set of points whose whole local family lies in `A` is closed by the weak-base test and
contains the dense set.

The argument was proposed by OpenAI's Codex; no published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Filter Topology
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3496

variable {X : Type*} [TopologicalSpace X]

private def hits (F : Set (Set X)) (s : Set X) := {B ∈ F | (B ∩ s).Nonempty}

private lemma finite_hits {ℬ : X → Set (Set X)} (hb : IsWeakBase ℬ) {x : X}
    (hc : (ℬ x).Countable) {F : Set (Set X)} (hf : IsCompactFinite F) :
    ∃ B ∈ ℬ x, (hits F B).Finite := by
  classical
  let b : FilterBasis X := ⟨ℬ x, (hb.1 x).1, fun hA hB => (hb.1 x).2.2 _ hA _ hB⟩
  have : b.filter.IsCountablyGenerated :=
    (show b.filter.HasCountableBasis (· ∈ ℬ x) id from ⟨b.hasBasis, hc⟩).isCountablyGenerated
  obtain ⟨s, hs⟩ := b.filter.exists_antitone_basis
  by_contra! hbad
  let P (w : ℕ × Set X × X) := w.2.1 ∈ F ∧ w.2.2 ∈ w.2.1 ∧ w.2.2 ∈ s w.1
  let r (u v : ℕ × Set X × X) := u.1 < v.1 ∧ u.2.1 ≠ v.2.1
  have hchoice (t : Finset (ℕ × Set X × X)) (_ : ∀ w ∈ t, P w) :
      ∃ v, P v ∧ ∀ u ∈ t, r u v := by
    let k := t.sup Prod.fst + 1
    obtain ⟨B, hB, hBs⟩ := b.mem_filter_iff.mp (hs.mem k)
    obtain ⟨A, ⟨ha, y, hy, hyB⟩, hnew⟩ :=
      (hbad B hB).exists_notMem_finset (t.image fun w => w.2.1)
    refine ⟨(k, A, y), ⟨ha, hy, hBs hyB⟩, fun u hu => ⟨?_, ?_⟩⟩
    · exact Nat.lt_succ_of_le (Finset.le_sup hu)
    · exact fun heq => hnew (Finset.mem_image.mpr ⟨u, hu, heq⟩)
  obtain ⟨f, hp, hrel⟩ := exists_seq_of_forall_finset_exists P r hchoice
  have hinc : StrictMono fun n => (f n).1 := fun m n h => (hrel m n h).1
  let y (n : ℕ) := (f n).2.2
  have ht : Tendsto y atTop (𝓝 x) := by
    apply tendsto_nhds.mpr
    intro U hU hx
    obtain ⟨B, hB, hBU⟩ := (hb.2 U).mp hU x hx
    obtain ⟨k, hk⟩ := hs.mem_iff.mp (b.mem_filter_iff.mpr ⟨B, hB, hBU⟩)
    filter_upwards [eventually_ge_atTop k] with n hn
    exact hk (hs.antitone (hn.trans (hinc.id_le n)) (hp n).2.2)
  have hfin := hf _ ht.isCompact_insert_range
  have hi : Function.Injective (fun n => (f n).2.1) := by
    intro i j heq
    rcases lt_trichotomy i j with h | h | h
    · exact ((hrel i j h).2 heq).elim
    · exact h
    · exact ((hrel j i h).2 heq.symm).elim
  apply (infinite_range_of_injective hi)
  apply hfin.subset
  rintro _ ⟨n, rfl⟩
  exact ⟨(hp n).1, y n, (hp n).2.1, mem_insert_of_mem x (mem_range_self n)⟩

/-- In a separable regular space a σ-compact-finite weak base is countable. -/
theorem proved : LinZhangSeparableRegularSigmaCompactFiniteWeakBaseCountable := by
  classical
  intro X _ _ _ h
  obtain ⟨ℬ, hb, F, hF, hf⟩ := h
  have localCount (x : X) : (ℬ x).Countable := by
    apply (countable_iUnion fun n => (hf n {x} isCompact_singleton).countable).mono
    intro B hB
    have hmem : B ∈ ⋃ n, F n := hF ▸ mem_iUnion_of_mem x hB
    obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    exact mem_iUnion_of_mem n ⟨hn, x, (hb.1 x).2.1 B hB, mem_singleton x⟩
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  let grow (B : Set X) (n : ℕ) :=
    if (hits (F n) B).Finite then hits (F n) B else ∅
  have hg (B n) : (grow B n).Finite := by
    dsimp only [grow]
    split <;> simp_all
  let stage : ℕ → Set (Set X) :=
    Nat.rec (⋃ x ∈ D, ℬ x) fun _ E => ⋃ B ∈ E, ⋃ n, grow B n
  have hstage (k : ℕ) : (stage k).Countable := by
    induction k with
    | zero => exact hDc.biUnion fun x _ => localCount x
    | succ k ih => exact ih.biUnion fun B _ => countable_iUnion fun n => (hg B n).countable
  let A := ⋃ k, stage k
  have hA : A.Countable := countable_iUnion hstage
  have hclosed {B} (hB : B ∈ A) {n} (hfin : (hits (F n) B).Finite) :
      hits (F n) B ⊆ A := by
    obtain ⟨k, hk⟩ := mem_iUnion.mp hB
    intro V hV
    apply mem_iUnion_of_mem (k + 1)
    apply mem_iUnion₂_of_mem hk
    exact mem_iUnion_of_mem n (show V ∈ grow B n by simpa only [hfin, ↓reduceIte, grow] using hV)
  let Y := {y | ℬ y ⊆ A}
  have hDY : D ⊆ Y := by
    intro y hy B hB
    exact mem_iUnion_of_mem 0 (mem_iUnion₂_of_mem hy hB)
  have hare {y : X} (hy : y ∈ Y) {B : Set X} (hB : B ∈ ⋃ x, ℬ x) (hyB : y ∈ B) : B ∈ A := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hF ▸ hB)
    obtain ⟨C, hC, hfC⟩ := finite_hits hb (localCount y) (hf n)
    exact hclosed (hy hC) hfC ⟨hn, y, hyB, (hb.1 y).2.1 _ hC⟩
  have hclY : IsClosed Y := by
    apply isOpen_compl_iff.mp
    apply (hb.2 Yᶜ).mpr
    intro x hx
    obtain ⟨B, hBx, hBA⟩ := not_subset.mp hx
    exact ⟨B, hBx, fun y hyB hy => hBA (hare hy (mem_iUnion_of_mem x hBx) hyB)⟩
  have hevery : ∀ x, x ∈ Y := fun x => hclY.closure_eq ▸ closure_mono hDY (hDd x)
  refine ⟨ℬ, hb, hA.mono ?_⟩
  exact iUnion_subset fun x => hevery x

end TopologyByExample.OpenProblems.Solutions.TbeOp3496

end
end _Consolidated_011

-- Source: TbeOp4136.lean
section _Consolidated_012

/-!
# A sequentially quotient `s`-map on a metric space that is not pseudo-sequence-covering

Problem TBE-OP-4136 (Lin and Zhang, Question 4.1, taken from Lin's monograph on point-countable
covers, Question 3.5.21) asks whether every sequentially quotient `s`-map on a metric space is
pseudo-sequence-covering. The answer is no, already for a countable metric domain and a
metrizable (in particular Hausdorff) range.

## The example

Write `h(k, j) = 1 / (⟨k, j⟩ + 1)`, where `⟨k, j⟩` is the Cantor pairing of `ℕ × ℕ` with `ℕ`.
The domain `X` is the following countable subset of the plane:

* `a(k, j) = (1 / (k + 1), h(k, j))` and `b(k, j) = (-1 - 1 / (k + 1), h(k, j))` for `k, j : ℕ`;
* `c(k) = (1 / (k + 1), 0)` for `k : ℕ`, and `d = (-1, 0)`.

The map `f` is the second coordinate, onto its range `Y = {0} ∪ {1 / (n + 1)}` (a convergent
sequence, with the topology of the real line). Every fiber is countable, so `f` is an `s`-map.

* `f` is sequentially quotient: if `yₙ → y₀` and `yₙ = y₀` frequently, a constant sequence lifts
  a subsequence. Otherwise `y₀ = 0` and eventually `yₙ = h(kₙ, jₙ)`. If some `k` occurs
  frequently among the `kₙ`, the points `a(k, jₙ)` along those `n` converge to `c(k)`; if not,
  `kₙ → ∞` and `b(kₙ, jₙ) → d`.
* `f` is not pseudo-sequence-covering, for the sequence `1 / (n + 1) → 0`: a compact `K ⊆ X` with
  `f(K) = Y` meets every fiber `{a(k, j), b(k, j)}`. If for some `k` it contained no `a(k, j)`,
  it would contain every `b(k, j)` and hence their limit `(-1 - 1 / (k + 1), 0)`, which is not in
  `X`; so it contains some `a(k, jₖ)` for every `k`, and hence their limit `(0, 0)`, which is not
  in `X` either.

## Main result

* `disproved`: the negation of the problem's statement.

## Provenance

The question was read in Lin and Zhang, *Some new questions on covers and mappings*
(arXiv:1512.08686, v2), §4, where all spaces are assumed Hausdorff and maps continuous and onto;
their 2024 survey in *Axioms* (13, 728, Question 24) still lists it without an answer. Lin's
monograph, where the question first appears, was not read. No published source recording this
answer was found. The example and its proof are the agents' own argument (an earlier OpenAI
Codex literature search asserted, without an argument or a reference, that a countable metrizable
domain gives a counterexample); it is not claimed as new, may well be known, and has not been
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4136

/-- The height `1 / (⟨k, j⟩ + 1)` of the points `a(k, j)` and `b(k, j)`. -/
noncomputable def ht (k j : ℕ) : ℝ := 1 / ((Nat.pair k j : ℝ) + 1)

/-- The point `a(k, j) = (1 / (k + 1), h(k, j))`. -/
noncomputable def ptA (k j : ℕ) : ℝ × ℝ := (1 / ((k : ℝ) + 1), ht k j)

/-- The point `b(k, j) = (-1 - 1 / (k + 1), h(k, j))`. -/
noncomputable def ptB (k j : ℕ) : ℝ × ℝ := (-1 - 1 / ((k : ℝ) + 1), ht k j)

/-- The point `c(k) = (1 / (k + 1), 0)`. -/
noncomputable def ptC (k : ℕ) : ℝ × ℝ := (1 / ((k : ℝ) + 1), 0)

/-- The point `d = (-1, 0)`. -/
def ptD : ℝ × ℝ := (-1, 0)

/-- The domain, a countable subset of the plane. -/
noncomputable def carrier : Set (ℝ × ℝ) :=
  range (uncurry ptA) ∪ range (uncurry ptB) ∪ range ptC ∪ {ptD}

/-- The domain as a metric space. -/
abbrev Dom : Type := ↥carrier

/-- The range of the second coordinate on the domain. -/
abbrev Cod : Type := ↥(range fun p : Dom => (p : ℝ × ℝ).2)

/-- The map: the second coordinate, onto its range. -/
noncomputable def proj : Dom → Cod := rangeFactorization fun p : Dom => (p : ℝ × ℝ).2

lemma ht_pos (k j : ℕ) : 0 < ht k j := by unfold ht; positivity

lemma ht_injective {k j k' j' : ℕ} (h : ht k j = ht k' j') : k = k' ∧ j = j' := by
  unfold ht at h
  have h1 : (Nat.pair k j : ℝ) + 1 = Nat.pair k' j' + 1 := by
    have := congrArg (fun t : ℝ => t⁻¹) h
    simpa only [add_left_inj, Nat.cast_inj, Nat.pair_eq_pair, one_div, inv_inv] using this
  have h2 : Nat.pair k j = Nat.pair k' j' := by exact_mod_cast add_right_cancel h1
  have := congrArg Nat.unpair h2
  simp only [Nat.unpair_pair, Prod.mk.injEq] at this
  exact this

lemma ht_le_left (k j : ℕ) : ht k j ≤ 1 / ((k : ℝ) + 1) := by
  unfold ht
  gcongr
  exact_mod_cast Nat.left_le_pair k j

lemma ht_le_right (k j : ℕ) : ht k j ≤ 1 / ((j : ℝ) + 1) := by
  unfold ht
  gcongr
  exact_mod_cast Nat.right_le_pair k j

lemma ptA_mem (k j : ℕ) : ptA k j ∈ carrier := Or.inl <| Or.inl <| Or.inl ⟨(k, j), rfl⟩

lemma ptB_mem (k j : ℕ) : ptB k j ∈ carrier := Or.inl <| Or.inl <| Or.inr ⟨(k, j), rfl⟩

lemma ptC_mem (k : ℕ) : ptC k ∈ carrier := Or.inl <| Or.inr ⟨k, rfl⟩

lemma ptD_mem : ptD ∈ carrier := Or.inr rfl

lemma mem_carrier {p : ℝ × ℝ} (hp : p ∈ carrier) :
    (∃ k j, p = ptA k j) ∨ (∃ k j, p = ptB k j) ∨ (∃ k, p = ptC k) ∨ p = ptD := by
  rcases hp with ((⟨⟨k, j⟩, rfl⟩ | ⟨⟨k, j⟩, rfl⟩) | ⟨k, rfl⟩) | hp
  · exact Or.inl ⟨k, j, rfl⟩
  · exact Or.inr <| Or.inl ⟨k, j, rfl⟩
  · exact Or.inr <| Or.inr <| Or.inl ⟨k, rfl⟩
  · exact Or.inr <| Or.inr <| Or.inr hp

/-- A point of the domain at height `h(k, j)` is `a(k, j)` or `b(k, j)`. -/
lemma eq_of_snd_eq_ht {p : ℝ × ℝ} (hp : p ∈ carrier) {k j : ℕ} (h : p.2 = ht k j) :
    p = ptA k j ∨ p = ptB k j := by
  rcases mem_carrier hp with ⟨k', j', rfl⟩ | ⟨k', j', rfl⟩ | ⟨k', rfl⟩ | rfl
  · obtain ⟨rfl, rfl⟩ := ht_injective h
    exact Or.inl rfl
  · obtain ⟨rfl, rfl⟩ := ht_injective h
    exact Or.inr rfl
  · exact absurd h (ht_pos k j).ne
  · exact absurd h (ht_pos k j).ne

/-- A point of the domain at height `0` has first coordinate `1 / (k + 1)` or `-1`. -/
lemma fst_of_snd_eq_zero {p : ℝ × ℝ} (hp : p ∈ carrier) (h : p.2 = 0) :
    (∃ k : ℕ, p.1 = 1 / ((k : ℝ) + 1)) ∨ p.1 = -1 := by
  rcases mem_carrier hp with ⟨k', j', rfl⟩ | ⟨k', j', rfl⟩ | ⟨k', rfl⟩ | rfl
  · exact absurd h (ht_pos k' j').ne'
  · exact absurd h (ht_pos k' j').ne'
  · exact Or.inl ⟨k', rfl⟩
  · exact Or.inr rfl

lemma carrier_countable : carrier.Countable := by
  refine ((((countable_range _).union (countable_range _)).union (countable_range _)).union
    (countable_singleton _))

instance : Countable Dom := carrier_countable.to_subtype

lemma continuous_proj : Continuous proj :=
  (continuous_subtypeVal.snd).subtype_mk _

lemma surjective_proj : Surjective proj := rangeFactorization_surjective

lemma separable_fibers (y : Cod) : SeparableSpace (proj ⁻¹' {y} : Set Dom) := inferInstance

/-- Every value of the map is `0` or some `h(k, j)`. -/
lemma cod_cases (c : Cod) : (c : ℝ) = 0 ∨ ∃ k j, (c : ℝ) = ht k j := by
  obtain ⟨p, hp⟩ := c.property
  rcases mem_carrier p.property with ⟨k, j, h⟩ | ⟨k, j, h⟩ | ⟨k, h⟩ | h
  · exact Or.inr ⟨k, j, by rw [← hp]; simp only [h]; rfl⟩
  · exact Or.inr ⟨k, j, by rw [← hp]; simp only [h]; rfl⟩
  · exact Or.inl (by rw [← hp]; simp only [h]; rfl)
  · exact Or.inl (by rw [← hp]; simp only [h]; rfl)

/-- A sequence of naturals converging in `ℝ` to a natural is eventually equal to it. -/
lemma eventually_eq_of_tendsto_nat {m : ℕ → ℕ} {N : ℕ}
    (h : Tendsto (fun n => (m n : ℝ)) atTop (𝓝 (N : ℝ))) : ∀ᶠ n in atTop, m n = N := by
  have := (Metric.tendsto_nhds.1 h) (1 / 2) (by norm_num)
  filter_upwards [this] with n hn
  rw [Real.dist_eq] at hn
  have h1 : ((m n : ℤ) : ℝ) - (N : ℤ) < 1 := by push_cast; linarith [abs_lt.1 hn]
  have h2 : -1 < ((m n : ℤ) : ℝ) - (N : ℤ) := by push_cast; linarith [abs_lt.1 hn]
  have h1' : (m n : ℤ) - N < 1 := by exact_mod_cast h1
  have h2' : -1 < (m n : ℤ) - N := by exact_mod_cast h2
  omega

lemma isSequentiallyQuotientMap_proj : IsSequentiallyQuotientMap proj := by
  refine ⟨continuous_proj, surjective_proj, fun y y₀ hy => ?_⟩
  have hv : Tendsto (fun n => (y n : ℝ)) atTop (𝓝 (y₀ : ℝ)) :=
    (continuous_subtypeVal.tendsto _).comp hy
  by_cases hfr : ∃ᶠ n in atTop, y n = y₀
  · obtain ⟨φ, hφ, hφy⟩ := extraction_of_frequently_atTop hfr
    obtain ⟨x₀, hx₀⟩ := surjective_proj y₀
    exact ⟨φ, fun _ => x₀, x₀, hφ, tendsto_const_nhds, hx₀, fun n => by rw [hφy n, hx₀]⟩
  rw [not_frequently] at hfr
  -- decode every value `≠ 0` as some `h(k, j)`
  have hdec : ∀ n, ∃ k j : ℕ, (y n : ℝ) ≠ 0 → (y n : ℝ) = ht k j := by
    intro n
    rcases cod_cases (y n) with h | ⟨k, j, h⟩
    · exact ⟨0, 0, fun h' => absurd h h'⟩
    · exact ⟨k, j, fun _ => h⟩
  choose kk jj hkj using hdec
  -- the limit is `0`
  have hy₀ : (y₀ : ℝ) = 0 := by
    by_contra hne
    obtain ⟨K, J, hKJ⟩ := (cod_cases y₀).resolve_left hne
    have hne' : ∀ᶠ n in atTop, (y n : ℝ) ≠ 0 := hv.eventually_ne hne
    have hinv : Tendsto (fun n => ((y n : ℝ))⁻¹ - 1) atTop (𝓝 ((y₀ : ℝ)⁻¹ - 1)) :=
      (hv.inv₀ hne).sub_const 1
    have hlim : (y₀ : ℝ)⁻¹ - 1 = (Nat.pair K J : ℝ) := by rw [hKJ, ht]; simp only [one_div,
        inv_inv, add_sub_cancel_right]
    rw [hlim] at hinv
    have hinv' : Tendsto (fun n => (Nat.pair (kk n) (jj n) : ℝ)) atTop
        (𝓝 (Nat.pair K J : ℝ)) := by
      refine hinv.congr' ?_
      filter_upwards [hne'] with n hn
      rw [hkj n hn, ht]; simp only [one_div, inv_inv, add_sub_cancel_right]
    have hev := eventually_eq_of_tendsto_nat hinv'
    obtain ⟨n, hn1, hn2, hn3⟩ := (hev.and (hne'.and hfr)).exists
    apply hn3
    apply Subtype.ext
    rw [hkj n hn2, hKJ, ht, ht, hn1]
  have hne : ∀ᶠ n in atTop, (y n : ℝ) ≠ 0 := by
    filter_upwards [hfr] with n hn h0
    exact hn (Subtype.ext (h0.trans hy₀.symm))
  have hv0 : Tendsto (fun n => (y n : ℝ)) atTop (𝓝 0) := hy₀ ▸ hv
  by_cases hk : ∃ K, ∃ᶠ n in atTop, kk n = K
  · obtain ⟨K, hK⟩ := hk
    obtain ⟨φ, hφ, hφP⟩ := extraction_of_frequently_atTop (hK.and_eventually hne)
    refine ⟨φ, fun i => ⟨ptA K (jj (φ i)), ptA_mem _ _⟩, ⟨ptC K, ptC_mem K⟩, hφ, ?_, ?_, ?_⟩
    · rw [tendsto_subtype_rng]
      simp only [ptA, ptC]
      refine (tendsto_const_nhds).prodMk_nhds ?_
      refine (hv0.comp hφ.tendsto_atTop).congr fun i => ?_
      simp only [comp_apply]
      rw [hkj _ (hφP i).2, (hφP i).1]
    · exact Subtype.ext (hy₀.symm)
    · intro i
      apply Subtype.ext
      change ht K (jj (φ i)) = (y (φ i) : ℝ)
      rw [hkj _ (hφP i).2, (hφP i).1]
  · push Not at hk
    have hkt : Tendsto kk atTop atTop := by
      refine tendsto_atTop.2 fun K => ?_
      have : ∀ᶠ n in atTop, ∀ i ∈ Finset.range K, kk n ≠ i :=
        (eventually_all_finset _).2 fun i _ => hk i
      filter_upwards [this] with n hn
      by_contra hlt
      exact hn (kk n) (Finset.mem_range.2 (by omega)) rfl
    obtain ⟨N, hN⟩ := eventually_atTop.1 hne
    refine ⟨fun i => i + N, fun i => ⟨ptB (kk (i + N)) (jj (i + N)), ptB_mem _ _⟩,
      ⟨ptD, ptD_mem⟩, fun a b h => by simpa only [add_lt_add_iff_right] using h, ?_, ?_, ?_⟩
    · have hshift : Tendsto (fun i => i + N) atTop atTop := tendsto_add_atTop_nat N
      rw [tendsto_subtype_rng]
      simp only [ptB, ptD]
      refine Tendsto.prodMk_nhds ?_ ?_
      · have h1 : Tendsto (fun i => 1 / ((kk (i + N) : ℝ) + 1)) atTop (𝓝 0) :=
          (tendsto_one_div_add_atTop_nhds_zero_nat).comp (hkt.comp hshift)
        simpa only [one_div, sub_zero] using (tendsto_const_nhds (x := (-1 : ℝ))).sub h1
      · refine (hv0.comp hshift).congr fun i => ?_
        simp only [comp_apply]
        rw [hkj _ (hN _ (Nat.le_add_left N i))]
    · exact Subtype.ext (hy₀.symm)
    · intro i
      apply Subtype.ext
      change ht (kk (i + N)) (jj (i + N)) = (y (i + N) : ℝ)
      rw [hkj _ (hN _ (Nat.le_add_left N i))]

/-- The sequence `1 / (n + 1)` in the range, as images of the points `a(unpair n)`. -/
noncomputable def seqY (n : ℕ) : Cod := proj ⟨ptA n.unpair.1 n.unpair.2, ptA_mem _ _⟩

lemma seqY_val (n : ℕ) : (seqY n : ℝ) = 1 / ((n : ℝ) + 1) := by
  change ht n.unpair.1 n.unpair.2 = _
  rw [ht, Nat.pair_unpair]

lemma not_isPseudoSequenceCoveringMap_proj : ¬ IsPseudoSequenceCoveringMap proj := by
  rintro ⟨-, -, hpsc⟩
  have hconv : Tendsto seqY atTop (𝓝 (proj ⟨ptD, ptD_mem⟩)) := by
    rw [tendsto_subtype_rng]
    change Tendsto (fun n => (seqY n : ℝ)) atTop (𝓝 0)
    simp only [seqY_val]
    exact tendsto_one_div_add_atTop_nhds_zero_nat
  obtain ⟨K, hK, hKim⟩ := hpsc seqY _ hconv
  set K' : Set (ℝ × ℝ) := (↑) '' K with hK'def
  have hK'c : IsClosed K' := (hK.image continuous_subtypeVal).isClosed
  have hK'sub : K' ⊆ carrier := by
    rintro _ ⟨p, -, rfl⟩
    exact p.property
  -- every fiber `{a(k, j), b(k, j)}` meets `K'`
  have hfib : ∀ k j, ptA k j ∈ K' ∨ ptB k j ∈ K' := by
    intro k j
    have hmem : seqY (Nat.pair k j) ∈ proj '' K := by
      rw [hKim]
      exact Or.inl ⟨_, rfl⟩
    obtain ⟨p, hpK, hp⟩ := hmem
    have h2 : (p : ℝ × ℝ).2 = ht k j := by
      have := congrArg Subtype.val hp
      change (p : ℝ × ℝ).2 = (seqY (Nat.pair k j) : ℝ) at this
      rw [this, seqY_val, ht]
    rcases eq_of_snd_eq_ht p.property h2 with h | h
    · exact Or.inl ⟨p, hpK, h⟩
    · exact Or.inr ⟨p, hpK, h⟩
  -- for every `k`, some `a(k, j)` lies in `K'`
  have hA : ∀ k, ∃ j, ptA k j ∈ K' := by
    intro k
    by_contra hno
    push Not at hno
    have hB : ∀ j, ptB k j ∈ K' := fun j => (hfib k j).resolve_left (hno j)
    have hlim : Tendsto (fun j => ptB k j) atTop (𝓝 (-1 - 1 / ((k : ℝ) + 1), 0)) := by
      refine tendsto_const_nhds.prodMk_nhds ?_
      refine squeeze_zero (fun j => (ht_pos k j).le) (fun j => ht_le_right k j)
        tendsto_one_div_add_atTop_nhds_zero_nat
    have hmem := hK'sub (hK'c.mem_of_tendsto hlim (Eventually.of_forall hB))
    rcases fst_of_snd_eq_zero hmem rfl with ⟨m, hm⟩ | hm
    · have h1 : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      have h2 : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
      simp only at hm
      linarith
    · have h2 : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
      simp only at hm
      linarith
  choose jk hjk using hA
  have hlim : Tendsto (fun k => ptA k (jk k)) atTop (𝓝 (0, 0)) := by
    refine Tendsto.prodMk_nhds tendsto_one_div_add_atTop_nhds_zero_nat ?_
    exact squeeze_zero (fun k => (ht_pos k _).le) (fun k => ht_le_left k _)
      tendsto_one_div_add_atTop_nhds_zero_nat
  have hmem := hK'sub (hK'c.mem_of_tendsto hlim (Eventually.of_forall hjk))
  rcases fst_of_snd_eq_zero hmem rfl with ⟨m, hm⟩ | hm
  · have h1 : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
    simp only at hm
    linarith
  · simp only at hm
    linarith

/-- **TBE-OP-4136** fails: the second-coordinate map on the countable planar set `carrier` is a
sequentially quotient `s`-map from a metric space onto a convergent sequence that is not
pseudo-sequence-covering. -/
theorem disproved : ¬ LinZhangSeqQuotientSMapOnMetricIsPseudoSeqCovering := fun h =>
  not_isPseudoSequenceCoveringMap_proj
    (h Dom Cod proj isSequentiallyQuotientMap_proj separable_fibers)

end TopologyByExample.OpenProblems.Solutions.TbeOp4136

end
end _Consolidated_012

-- Source: TbeOp4380/General.lean
section _Consolidated_013

/-!
# General facts about `k`-bounded sober spaces

Auxiliary lemmas for problem TBE-OP-4380, stated with the catalogue's definitions
`SpmAndArxivSurveys.SpecLe`, `SpmAndArxivSurveys.IsKBoundedSober` and
`SpmAndArxivSurveys.PreservesIrreducibleSup`.

* `specLe_map`: continuous maps are monotone for the specialization order.
* `upperBound_closure_iff`: a set and its closure have the same upper bounds in the
  specialization order (part (4) of Proposition 2.1 in Lu–Wang–Wu–Zhao).
* `mem_closure_of_isSup`: in a `k`-bounded sober space, the supremum of a nonempty
  preirreducible set (closed or not) lies in its closure.
* `preservesIrreducibleSup_of_continuous`: every continuous map out of a `k`-bounded sober space
  preserves existing suprema of irreducible closed sets, since such a supremum is the largest
  element of the set. This is the special case of Propositions 2.4 and 2.6 of Lu–Wang–Wu–Zhao
  (taken there from Zhao–Ho) that the proof of their Proposition 3.8 uses; the short proof here is
  our own and does not pass through the irreducibly derived topology.

Reference (read directly): J. Lu, K. Wang, G. Wu, B. Zhao, *Nonexistence of k-bounded
sobrification*, arXiv:2011.11606 (preprint), Sections 2 and 3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4380

open SpmAndArxivSurveys

universe u

section General

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Continuous maps are monotone for the specialization order. -/
theorem specLe_map {f : X → Y} (hf : Continuous f) {x y : X} (h : SpecLe x y) :
    SpecLe (f x) (f y) := by
  have := image_closure_subset_closure_image hf ⟨x, h, rfl⟩
  simpa only [image_singleton] using this

/-- Every point lies below itself in the specialization order. -/
theorem specLe_refl (x : X) : SpecLe x x := subset_closure (mem_singleton x)

/-- Open sets are upper sets for the specialization order. -/
theorem specLe_mem_of_isOpen {U : Set X} (hU : IsOpen U) {x y : X} (h : SpecLe x y)
    (hx : x ∈ U) : y ∈ U := by
  obtain ⟨z, hzU, hz⟩ := mem_closure_iff.mp h U hU hx
  rw [mem_singleton_iff.mp hz] at hzU
  exact hzU

/-- A set and its closure have the same upper bounds in the specialization order. -/
theorem upperBound_closure_iff {S : Set X} {y : X} :
    (∀ x ∈ closure S, SpecLe x y) ↔ ∀ x ∈ S, SpecLe x y :=
  ⟨fun h x hx => h x (subset_closure hx), fun h => closure_minimal h isClosed_closure⟩

/-- An upper bound of `f '' S` is an upper bound of `f '' closure S`, for continuous `f`. -/
theorem upperBound_image_closure {f : X → Y} (hf : Continuous f) {S : Set X} {w : Y}
    (h : ∀ x ∈ S, SpecLe (f x) w) : ∀ y ∈ f '' closure S, SpecLe y w := by
  intro y hy
  refine upperBound_closure_iff.2 ?_ y (image_closure_subset_closure_image hf hy)
  rintro _ ⟨x, hx, rfl⟩
  exact h x hx

/-- In a `k`-bounded sober space the supremum (in the specialization order) of a nonempty
preirreducible set lies in the closure of the set. -/
theorem mem_closure_of_isSup (hX : IsKBoundedSober X) {S : Set X} (hne : S.Nonempty)
    (hirr : IsPreirreducible S) {s : X} (hub : ∀ x ∈ S, SpecLe x s)
    (hlub : ∀ y, (∀ x ∈ S, SpecLe x y) → SpecLe s y) : s ∈ closure S := by
  obtain ⟨x, hx, -⟩ := hX.2 (closure S) hne.closure isClosed_closure hirr.closure
    ⟨s, upperBound_closure_iff.2 hub, fun y hy => hlub y (upperBound_closure_iff.1 hy)⟩
  have : SpecLe s x := hlub x fun z hz => by
    change z ∈ closure {x}
    rw [← hx]
    exact subset_closure hz
  rw [hx]
  exact this

/-- Every continuous map out of a `k`-bounded sober space preserves existing suprema of
nonempty irreducible closed sets: such a supremum belongs to the set, so it is its largest
element, and monotone maps preserve largest elements. -/
theorem preservesIrreducibleSup_of_continuous (hX : IsKBoundedSober X) {f : X → Y}
    (hf : Continuous f) : PreservesIrreducibleSup f := by
  refine ⟨hf, fun F s hne hcl hirr hub hlub => ?_⟩
  have hs : s ∈ F := by
    simpa only [IsClosed.closure_eq] using mem_closure_of_isSup hX hne hirr hub hlub
  refine ⟨?_, fun w hw => hw (f s) (mem_image_of_mem f hs)⟩
  rintro _ ⟨x, hx, rfl⟩
  exact specLe_map hf (hub x hx)

end General

end TopologyByExample.OpenProblems.Solutions.TbeOp4380

end
end _Consolidated_013

-- Source: TbeOp3497.lean
section _Consolidated_014

/-!
# TBE-OP-3497: products of co-sober spaces need not be co-sober

Following Xu–Ji (arXiv:2610.14434): for a `T₁` space `M` and a point `c`, the coarser topology
`τ_c` (open sets: `M`-open sets that are cofinite if they contain `c`) is `T₁` and co-sober
whenever every proper nonempty compact `k`-irreducible subset of `M` is a singleton. If `a ≠ b`,
the diagonal embeds `M` into `(M, τ_a) × (M, τ_b)` (here the `Bool`-indexed product), so if
`univ` is `k`-irreducible in `M` (and `M` is compact) the diagonal is a non-singleton
`k`-irreducible compact saturated subset of a `T₁` product: the product is not co-sober.
Van Douwen's space supplies `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology
open TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.OpenProblems.Solutions.CoSober

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3497

/-- Type synonym carrying the coarser topology `τ_c`. -/
@[nolint unusedArguments]
def Coarse (M : Type) (_c : M) : Type := M

variable {M : Type} [tM : TopologicalSpace M] [T1Space M]

set_option linter.unusedSectionVars false

instance instTopCoarse (c : M) : TopologicalSpace (Coarse M c) where
  IsOpen U := @IsOpen M tM U ∧ (c ∈ U → {x : M | x ∉ U}.Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ => (finite_empty).subset fun _ hx => hx trivial⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun h =>
      ((hU.2 h.1).union (hV.2 h.2)).subset fun x hx => by
        by_contra hn
        simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hn
        exact hx ⟨hn.1, hn.2⟩⟩
  isOpen_sUnion S hS := ⟨isOpen_sUnion fun U hU => (hS U hU).1, fun h => by
      obtain ⟨U, hUS, hcU⟩ := mem_sUnion.mp h
      exact ((hS U hUS).2 hcU).subset fun x hx hxU => hx (subset_sUnion_of_mem hUS hxU)⟩

omit [T1Space M] in
theorem isOpen_coarse {c : M} {U : Set (Coarse M c)} :
    IsOpen U ↔ @IsOpen M tM U ∧ (c ∈ U → {x : M | x ∉ U}.Finite) := Iff.rfl

/-- The identity map from `M` to `Coarse M c`. -/
def toC (c : M) : M → Coarse M c := id

omit [T1Space M] in
theorem continuous_toC (c : M) : Continuous (toC c) :=
  continuous_def.2 fun _ hU => hU.1

instance (c : M) : T1Space (Coarse M c) := by
  refine ⟨fun x => ?_⟩
  rw [← isOpen_compl_iff, isOpen_coarse]
  exact ⟨(isClosed_singleton (X := M) (x := x)).isOpen_compl,
    fun _ => (finite_singleton (x : M)).subset fun z hz => by_contra fun h => hz h⟩

omit [T1Space M] in
theorem isCompact_of_mem {c : M} {K : Set (Coarse M c)} (hc : c ∈ K) : IsCompact K := by
  apply isCompact_of_finite_subcover
  intro ι U hU hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hc)
  have hfin : (K \ U i).Finite := ((hU i).2 hi).subset (fun x hx => hx.2)
  obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hcov)
  classical
  refine ⟨insert i t, fun x hx => ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hxi⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht ⟨hx, hxi⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

theorem isCompact_coarse_iff {c : M} {K : Set M} (hc : c ∉ K) :
    IsCompact (X := Coarse M c) K ↔ IsCompact K := by
  constructor
  · intro hK
    apply isCompact_of_finite_subcover
    intro ι U hU hcov
    let V : ι → Set (Coarse M c) := fun i => U i \ {c}
    have hV : ∀ i, IsOpen (V i) := fun i =>
      ⟨(hU i).sdiff isClosed_singleton, fun h => (h.2 rfl).elim⟩
    have hcovV : K ⊆ ⋃ i, V i := by
      intro x hx
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
      exact mem_iUnion.mpr ⟨i, hi, fun h => hc ((mem_singleton_iff.mp h) ▸ hx)⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover V hV hcovV
    refine ⟨t, fun x hx => ?_⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx)
    exact mem_iUnion₂.mpr ⟨i, hi, hxi.1⟩
  · intro hK
    apply isCompact_of_finite_subcover
    intro ι U hU hcov
    exact hK.elim_finite_subcover (fun i => (U i : Set M)) (fun i => (hU i).1) hcov

/-- The factor `Coarse M c` is co-sober when every proper nonempty compact `k`-irreducible
subset of `M` is a singleton. -/
theorem isCoSober_coarse
    (hirr : ∀ K : Set M, K.Nonempty → IsCompact K → K ≠ univ → IsKIrr K → ∃ q, K = {q})
    (c : M) : IsCoSoberSpace (Coarse M c) := by
  refine ⟨inferInstance, fun K hne hK _ hKirr => ?_⟩
  suffices h : ∃ q, K = {q} by
    obtain ⟨q, rfl⟩ := h
    exact existsUnique_of_eq_specLe (x := q) (by ext y; simp [specLe_iff_eq])
  by_cases hcK : c ∈ K
  · refine ⟨c, ?_⟩
    ext x
    refine ⟨fun hx => ?_, fun hx => (mem_singleton_iff.mp hx) ▸ hcK⟩
    by_contra hxc
    have hxc' : x ≠ c := hxc
    rcases hKirr {x} (K \ {x}) (singleton_nonempty x) isCompact_singleton
      (isSaturatedSet_of_t1Space _) ⟨c, hcK, fun h => hxc' (mem_singleton_iff.mp h).symm⟩
      (isCompact_of_mem ⟨hcK, fun h => hxc' (mem_singleton_iff.mp h).symm⟩)
      (isSaturatedSet_of_t1Space _)
      (by rw [union_sdiff_self, union_eq_right.mpr (singleton_subset_iff.mpr hx)]) with h | h
    · exact hxc' (mem_singleton_iff.mp (h ▸ hcK)).symm
    · exact (h ▸ hx : x ∈ K \ {x}).2 rfl
  · have hKM : IsCompact (X := M) K := (isCompact_coarse_iff (M := M) (c := c) (K := K) hcK).mp hK
    refine hirr K hne hKM (fun h => hcK (h ▸ mem_univ c)) ?_
    intro K₁ K₂ hn₁ hc₁ _ hn₂ hc₂ _ heq
    have h₁ : c ∉ K₁ := fun h => hcK (heq ▸ Or.inl h)
    have h₂ : c ∉ K₂ := fun h => hcK (heq ▸ Or.inr h)
    exact hKirr K₁ K₂ hn₁ ((isCompact_coarse_iff h₁).mpr hc₁) (isSaturatedSet_of_t1Space _)
      hn₂ ((isCompact_coarse_iff h₂).mpr hc₂) (isSaturatedSet_of_t1Space _) heq

/-- The two distinguished points. -/
def pt (a b : M) (i : Bool) : M := if i then a else b

/-- The two factors. -/
abbrev Fam (a b : M) : Bool → Type := fun i => Coarse M (pt a b i)

/-- The diagonal map. -/
def diag (a b : M) (x : M) : ∀ i, Fam a b i := fun _ => x

omit [T1Space M] in
theorem continuous_diag (a b : M) : Continuous (diag a b) :=
  continuous_pi fun i => continuous_toC (pt a b i)

theorem isInducing_diag {a b : M} (hab : a ≠ b) : IsInducing (diag a b) := by
  refine ⟨le_antisymm (continuous_iff_le_induced.mp (continuous_diag a b)) ?_⟩
  rw [TopologicalSpace.le_def]
  intro U hU
  rw [isOpen_induced_iff]
  refine ⟨{f | f true ∈ (U \ {a} : Set M)} ∪ {f | f false ∈ (U \ {b} : Set M)}, ?_, ?_⟩
  · have ht : Continuous fun f : (∀ i, Fam a b i) => f true := continuous_apply true
    have hf : Continuous fun f : (∀ i, Fam a b i) => f false := continuous_apply false
    have hoa : IsOpen (U \ {a} : Set (Coarse M (pt a b true))) :=
      ⟨hU.sdiff isClosed_singleton, fun h => (h.2 rfl).elim⟩
    have hob : IsOpen (U \ {b} : Set (Coarse M (pt a b false))) :=
      ⟨hU.sdiff isClosed_singleton, fun h => (h.2 rfl).elim⟩
    exact (ht.isOpen_preimage _ hoa).union (hf.isOpen_preimage _ hob)
  · ext x
    simp only [diag, mem_preimage, mem_union, mem_ofPred_eq]
    constructor
    · rintro (h | h) <;> exact h.1
    · intro hx
      by_cases hxa : x = a
      · exact Or.inr ⟨hx, fun hxb => hab (hxa ▸ hxb)⟩
      · exact Or.inl ⟨hx, hxa⟩

theorem not_coSober_pi [CompactSpace M] {a b : M} (hirrU : IsKIrr (univ : Set M)) (hab : a ≠ b) :
    ¬ IsCoSoberSpace (∀ i, Fam a b i) := by
  intro h
  have hind := isInducing_diag hab
  have hD : (range (diag a b)).Nonempty := ⟨_, mem_range_self a⟩
  have hDc : IsCompact (range (diag a b)) := isCompact_range (continuous_diag a b)
  have hDirr : IsKIrr (range (diag a b)) := by
    intro K₁ K₂ hn₁ hc₁ _ hn₂ hc₂ _ heq
    have h₁ : K₁ ⊆ range (diag a b) := heq ▸ subset_union_left
    have h₂ : K₂ ⊆ range (diag a b) := heq ▸ subset_union_right
    have hu : (univ : Set M) = diag a b ⁻¹' K₁ ∪ diag a b ⁻¹' K₂ := by
      rw [← preimage_union, ← heq, preimage_range]
    rcases hirrU _ _ (hn₁.preimage' h₁) (hind.isCompact_preimage' hc₁ h₁)
      (isSaturatedSet_of_t1Space _) (hn₂.preimage' h₂) (hind.isCompact_preimage' hc₂ h₂)
      (isSaturatedSet_of_t1Space _) hu with h | h
    · left; rw [← image_univ, h, image_preimage_eq_of_subset h₁]
    · right; rw [← image_univ, h, image_preimage_eq_of_subset h₂]
  obtain ⟨x, hx, -⟩ := h.2 _ hD hDc (isSaturatedSet_of_t1Space _) hDirr
  have ha : diag a b a ∈ {y | SpecLe x y} := hx ▸ mem_range_self a
  have hb : diag a b b ∈ {y | SpecLe x y} := hx ▸ mem_range_self b
  rw [mem_ofPred_eq, specLe_iff_eq] at ha hb
  exact hab (congrFun (ha.symm.trans hb) true)

open TopologyByExample in
/-- Verified resolution of TBE-OP-3497. -/
public theorem disproved : ¬ XuZhaoProductOfCoSoberIsCoSober := by
  intro h
  let d := MADSlicing.labelledFamily
  exact not_coSober_pi (M := VanDouwen.Space d) (a := (0 : ℕ)) (b := (1 : ℕ))
    (OpenProblems.Solutions.CoSober.VanDouwen.isKIrr_univ d) (show (0 : ℕ) ≠ 1 by decide)
    (h Bool (Fam (M := VanDouwen.Space d) (0 : ℕ) (1 : ℕ)) (fun i => isCoSober_coarse
      (fun _ hne hK hKu hirr =>
        OpenProblems.Solutions.CoSober.VanDouwen.eq_singleton_of_isKIrr d hne hK hKu
        hirr) _))

end TopologyByExample.OpenProblems.Solutions.TbeOp3497

end _Consolidated_014

-- Source: TbeOp2270/Reflection.lean
section _Consolidated_015

/-!
# Basic facts about `d`-reflections

Let `μ : X → R` be a `d`-reflection: `R` is a `d`-space (monotone convergence space) and every
continuous map from `X` into a `d`-space factors uniquely through `μ`. Since the Sierpiński space
`Prop` is a `d`-space (`isMonotoneConvergenceSpace_prop`), the open sets of `R` correspond exactly
to those of `X` under `μ⁻¹` (`exists_open_preimage_eq`, `eq_of_preimage_eq`). Hence for `r : R`
the set `μ⁻¹ (closure {r})` meets `μ⁻¹ W` (with `W` open) exactly when `r ∈ W`
(`inter_preimage_nonempty_iff`); it is nonempty, and its image under a continuous map `h` into a
`d`-space has the generic point `h̄ r`, where `h̄` is the extension of `h`
(`hasImageProp_preimage_closure`). Moreover `μ` reflects the specialization order
(`mem_closure_of_map_mem_closure`), and products of `d`-spaces are `d`-spaces
(`isMonotoneConvergenceSpace_pi`).

These facts are used in `TopologyByExample.OpenProblems.Solutions.TbeOp2270` to show that a product
of `d`-reflections is a `d`-reflection, answering Xu and Zhao, *Some open problems on well-filtered
spaces and sober spaces*, arXiv:2005.00539, Question 7.16 (read directly). X. Xu, *K-reflections of
product spaces*, Topology Appl. 289 (2021) 107571, reportedly treats this question; it was not
read. The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2270

open Set Function Topology TopologyByExample.OpenProblems
  TopologyByExample.OpenProblems.SpmAndArxivSurveys
  TopologyByExample.OpenProblems.Solutions.GenericPoints

/-- The class of `d`-spaces (monotone convergence spaces). -/
abbrev dClass : ∀ Y : Type, TopologicalSpace Y → Prop :=
  fun Y t => @IsMonotoneConvergenceSpace Y t

/-- In the Sierpiński space `Prop`, the specialization order is implication. -/
theorem mem_closure_singleton_prop {p q : Prop} : p ∈ closure ({q} : Set Prop) ↔ (p → q) := by
  have key : ¬(pure True : Filter Prop) = ⊤ := fun h => by
    have h' := h ▸ (Filter.mem_pure.2 rfl : ({True} : Set Prop) ∈ (pure True : Filter Prop))
    rw [Filter.mem_top] at h'
    exact cast (mem_singleton_iff.1 (h' ▸ mem_univ False : False ∈ ({True} : Set Prop))).symm
      trivial
  rw [← specializes_iff_mem_closure, specializes_iff_nhds]
  by_cases hp : p <;> by_cases hq : q <;> simp [hp, hq, key]

/-- The Sierpiński space `Prop` is a `d`-space. -/
theorem isMonotoneConvergenceSpace_prop : IsMonotoneConvergenceSpace Prop := by
  refine ⟨inferInstance, fun D hD _ => ⟨∃ p ∈ D, p, ?_, ?_, ?_⟩⟩
  · exact fun x hx => mem_closure_singleton_prop.2 fun h => ⟨x, hx, h⟩
  · exact fun u hu => mem_closure_singleton_prop.2 fun ⟨x, hx, h⟩ =>
      mem_closure_singleton_prop.1 (hu x hx) h
  · intro U _ hs
    by_cases h : ∃ p ∈ D, p
    · obtain ⟨p, hp, hpp⟩ := h
      refine ⟨p, hp, ?_⟩
      have : p = (∃ p ∈ D, p) := propext ⟨fun hpp' => ⟨p, hp, hpp'⟩, fun _ => hpp⟩
      rwa [this]
    · obtain ⟨p, hp⟩ := hD
      refine ⟨p, hp, ?_⟩
      have : p = (∃ p ∈ D, p) :=
        propext ⟨fun hpp => (h ⟨p, hp, hpp⟩).elim, fun hh => (h hh).elim⟩
      rwa [this]

/-- Specialization in a product is coordinatewise. -/
theorem mem_closure_singleton_pi_iff {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    {x z : ∀ i, Y i} :
    x ∈ closure ({z} : Set (∀ i, Y i)) ↔ ∀ i, x i ∈ closure ({z i} : Set (Y i)) := by
  simp only [← specializes_iff_mem_closure, specializes_pi]

/-- A nonempty directed set contains an upper bound of any finitely many of its elements. -/
theorem exists_ub_finset {Y κ : Type*} [TopologicalSpace Y] {D : Set Y} (hDne : D.Nonempty)
    (hD : ∀ x ∈ D, ∀ y ∈ D, ∃ z ∈ D, x ∈ closure ({z} : Set Y) ∧ y ∈ closure ({z} : Set Y))
    (I : Finset κ) (e : κ → Y) (he : ∀ k ∈ I, e k ∈ D) :
    ∃ d ∈ D, ∀ k ∈ I, e k ∈ closure ({d} : Set Y) := by
  classical
  induction I using Finset.induction_on with
  | empty =>
    obtain ⟨d, hd⟩ := hDne
    exact ⟨d, hd, by simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true]⟩
  | insert j I _ ih =>
    obtain ⟨d, hd, hdI⟩ := ih fun k hk => he k (Finset.mem_insert_of_mem hk)
    obtain ⟨d', hd', h₁, h₂⟩ := hD (e j) (he j (Finset.mem_insert_self _ _)) d hd
    refine ⟨d', hd', fun k hk => ?_⟩
    rcases Finset.mem_insert.1 hk with rfl | hk
    · exact h₁
    · exact mem_closure_singleton_trans (hdI k hk) h₂

/-- A product of `d`-spaces is a `d`-space. -/
theorem isMonotoneConvergenceSpace_pi {ι : Type} {Y : ι → Type} [∀ i, TopologicalSpace (Y i)]
    (h : ∀ i, IsMonotoneConvergenceSpace (Y i)) : IsMonotoneConvergenceSpace (∀ i, Y i) := by
  have : ∀ i, T0Space (Y i) := fun i => (h i).1
  refine ⟨inferInstance, fun D hDne hD => ?_⟩
  have hDi : ∀ i, ∃ s : Y i, (∀ x ∈ eval i '' D, x ∈ closure {s}) ∧
      (∀ u, (∀ x ∈ eval i '' D, x ∈ closure {u}) → s ∈ closure {u}) ∧
      ∀ U, IsOpen U → s ∈ U → (eval i '' D ∩ U).Nonempty := fun i =>
    (h i).2 _ (hDne.image _) (by
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      obtain ⟨z, hz, hxz, hyz⟩ := hD x hx y hy
      exact ⟨z i, mem_image_of_mem _ hz, mem_closure_singleton_pi_iff.1 hxz i,
        mem_closure_singleton_pi_iff.1 hyz i⟩)
  choose s hub hlub hconv using hDi
  refine ⟨s, fun x hx => mem_closure_singleton_pi_iff.2 fun i => hub i _ (mem_image_of_mem _ hx),
    fun u hu => mem_closure_singleton_pi_iff.2 fun i => hlub i (u i) ?_, fun U hU hsU => ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact mem_closure_singleton_pi_iff.1 (hu x hx) i
  · obtain ⟨I, O, hO, hIO⟩ := isOpen_pi_iff.1 hU s hsU
    have hex : ∀ i ∈ I, ∃ d ∈ D, d i ∈ O i := fun i hi => by
      obtain ⟨_, ⟨d, hd, rfl⟩, hdO⟩ := hconv i (O i) (hO i hi).1 (hO i hi).2
      exact ⟨d, hd, hdO⟩
    have : Nonempty (∀ i, Y i) := ⟨s⟩
    choose! e heD heO using hex
    obtain ⟨d, hd, hed⟩ := exists_ub_finset hDne hD I e heD
    refine ⟨d, hd, hIO fun i hi => ?_⟩
    have hi' := Finset.mem_coe.1 hi
    exact mem_closure_singleton_iff.1 (mem_closure_singleton_pi_iff.1 (hed i hi') i) (O i)
      (hO i hi').1 (heO i hi')

/-- A point of a product lying in finitely many prescribed sets `U i ∩ A i` and in all `A i`. -/
theorem exists_mem_pi_inter {ι : Type*} {Y : ι → Type*} {A U : ∀ i, Set (Y i)}
    (hne : ∀ i, (A i).Nonempty) (I : Finset ι) (hI : ∀ i ∈ I, (A i ∩ U i).Nonempty) :
    ∃ y, y ∈ pi univ A ∧ y ∈ (I : Set ι).pi U := by
  classical
  have : ∀ i, ∃ y ∈ A i, i ∈ I → y ∈ U i := fun i => by
    by_cases hi : i ∈ I
    · obtain ⟨y, hy, hyU⟩ := hI i hi
      exact ⟨y, hy, fun _ => hyU⟩
    · obtain ⟨y, hy⟩ := hne i
      exact ⟨y, hy, fun h => absurd h hi⟩
  choose y hy hyU using this
  exact ⟨y, fun i _ => hy i, fun i hi => hyU i hi⟩

section Reflection

variable {X R : Type} [TopologicalSpace X] [TopologicalSpace R] {μ : X → R}

/-- Every open set of `X` is the preimage of an open set of its `d`-reflection. -/
theorem exists_open_preimage_eq (hμ : IsReflectionIn dClass X R μ) {U : Set X} (hU : IsOpen U) :
    ∃ W : Set R, IsOpen W ∧ μ ⁻¹' W = U := by
  obtain ⟨g, ⟨hg, hgμ⟩, -⟩ :=
    hμ.2.2 Prop isMonotoneConvergenceSpace_prop (· ∈ U) (isOpen_iff_continuous_mem.1 hU)
  exact ⟨{r | g r}, continuous_Prop.1 hg, ext fun x => Iff.of_eq (congrFun hgμ x)⟩

/-- Open sets of a `d`-reflection with the same preimage are equal. -/
theorem eq_of_preimage_eq (hμ : IsReflectionIn dClass X R μ) {W W' : Set R} (hW : IsOpen W)
    (hW' : IsOpen W') (h : μ ⁻¹' W = μ ⁻¹' W') : W = W' := by
  obtain ⟨g, -, hu⟩ := hμ.2.2 Prop isMonotoneConvergenceSpace_prop (fun x => μ x ∈ W)
    ((isOpen_iff_continuous_mem.1 hW).comp hμ.2.1)
  have h₁ := hu (· ∈ W) ⟨isOpen_iff_continuous_mem.1 hW, rfl⟩
  have h₂ := hu (· ∈ W') ⟨isOpen_iff_continuous_mem.1 hW', funext fun x => by
    change (x ∈ μ ⁻¹' W') = (x ∈ μ ⁻¹' W)
    rw [h]⟩
  exact ext fun r => Iff.of_eq (congrFun (h₁.trans h₂.symm) r)

/-- Taking preimages under a `d`-reflection reflects inclusion of open sets. -/
theorem subset_of_preimage_subset (hμ : IsReflectionIn dClass X R μ) {W W' : Set R}
    (hW : IsOpen W) (hW' : IsOpen W') (h : μ ⁻¹' W ⊆ μ ⁻¹' W') : W ⊆ W' :=
  union_eq_right.1 (eq_of_preimage_eq hμ (hW.union hW') hW'
    (by rw [preimage_union, union_eq_right.2 h]))

/-- The set `μ⁻¹ (closure {r})` meets `μ⁻¹ W`, for `W` open, exactly when `r ∈ W`. -/
theorem inter_preimage_nonempty_iff (hμ : IsReflectionIn dClass X R μ) {W : Set R}
    (hW : IsOpen W) (r : R) : (μ ⁻¹' closure {r} ∩ μ ⁻¹' W).Nonempty ↔ r ∈ W := by
  constructor
  · rintro ⟨x, hx, hxW⟩
    exact mem_closure_singleton_iff.1 hx W hW hxW
  · intro hr
    by_contra hne
    have hsub : W ⊆ (closure {r})ᶜ := subset_of_preimage_subset hμ hW
      isClosed_closure.isOpen_compl fun x hxW hx => hne ⟨x, hx, hxW⟩
    exact hsub hr (subset_closure rfl)

/-- The set `μ⁻¹ (closure {r})` is nonempty. -/
theorem preimage_closure_nonempty (hμ : IsReflectionIn dClass X R μ) (r : R) :
    (μ ⁻¹' closure {r}).Nonempty :=
  ((inter_preimage_nonempty_iff hμ isOpen_univ r).2 (mem_univ r)).mono inter_subset_left

/-- The set `μ⁻¹ (closure {r})` has the image property for `d`-spaces. -/
theorem hasImageProp_preimage_closure (hμ : IsReflectionIn dClass X R μ) (r : R) :
    HasImageProp dClass (μ ⁻¹' closure {r}) := by
  intro Z _ hZ h hh
  obtain ⟨hbar, ⟨hc, hcomp⟩, -⟩ := hμ.2.2 Z hZ h hh
  refine ⟨hbar r, fun V hV => ?_⟩
  have hpre : μ ⁻¹' (hbar ⁻¹' V) = h ⁻¹' V := by rw [← preimage_comp, hcomp]
  change r ∈ hbar ⁻¹' V ↔ _
  rw [← inter_preimage_nonempty_iff hμ (hV.preimage hc), hpre, image_inter_nonempty_iff]

/-- A `d`-reflection reflects the specialization order. -/
theorem mem_closure_of_map_mem_closure (hμ : IsReflectionIn dClass X R μ) {x y : X}
    (h : μ y ∈ closure ({μ x} : Set R)) : y ∈ closure ({x} : Set X) := by
  refine mem_closure_singleton_iff.2 fun U hU hyU => ?_
  obtain ⟨W, hW, rfl⟩ := exists_open_preimage_eq hμ hU
  exact mem_closure_singleton_iff.1 h W hW hyU

end Reflection

end TopologyByExample.OpenProblems.Solutions.TbeOp2270

end
end _Consolidated_015

-- Source: TbeOp3866.lean
section _Consolidated_016

/-!
# TBE-OP-3866: arbitrary products of well-filtered determined spaces

Xu and Zhao (*Some open problems on well-filtered spaces and sober spaces*, arXiv:2005.00539,
Question 5.24, read directly) ask whether the product of an arbitrary family of well-filtered
determined (`WD`) spaces is `WD`. The answer is yes. For finitely many factors this is Theorem 6.30
of Xu, Shen, Xi and Zhao, *On `T₀` spaces determined by well-filtered spaces*, arXiv:1909.09303
(read directly).

The catalogue's `IsWDSet` tests against all well-filtered target spaces, not only `T₀` ones, and
asks for some rather than a unique generic point. For a `T₀` target the point is unique anyway,
and a space is well-filtered exactly when its `T₀` quotient is, so this is the published notion;
the proof below does not use `T₀` of the targets.

A nonempty irreducible closed set `F` of the product is the product of the closures of its
projections (`eq_pi_closure_image`). Each factor is a nonempty irreducible closed set of a `WD`
space, hence `WD`; and a product of `WD` sets is `WD` because well-filtered spaces have generic
points for directed sets (`TopologyByExample.OpenProblems.Solutions.GenericPoints.hasImageProp_pi`).

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean; no published source recording this answer was found or read. Not claimed as
new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3866

open Set Function Topology TopologyByExample.OpenProblems
  TopologyByExample.OpenProblems.SpmAndArxivSurveys
  TopologyByExample.OpenProblems.Solutions.GenericPoints

/-- A nonempty preirreducible set meets every finite intersection of open sets that it meets
individually. -/
theorem inter_biInter_nonempty_of_isPreirreducible {Y ι : Type*} [TopologicalSpace Y] {F : Set Y}
    (hF : IsPreirreducible F) (hne : F.Nonempty) {U : ι → Set Y} (I : Finset ι)
    (hU : ∀ i ∈ I, IsOpen (U i) ∧ (F ∩ U i).Nonempty) : (F ∩ ⋂ i ∈ I, U i).Nonempty := by
  classical
  induction I using Finset.induction_on with
  | empty => simpa only [Finset.notMem_empty, iInter_of_empty, iInter_univ, subset_univ,
      inf_of_le_left] using hne
  | insert j I _ ih =>
    have ih' := ih fun i hi => hU i (Finset.mem_insert_of_mem hi)
    have hj := hU j (Finset.mem_insert_self j I)
    have hopen : IsOpen (⋂ i ∈ I, U i) :=
      isOpen_biInter_finset fun i hi => (hU i (Finset.mem_insert_of_mem hi)).1
    simpa only [Finset.mem_insert, iInter_iInter_eq_or_left] using hF _ _ hj.1 hopen hj.2 ih'

variable {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)]

/-- A nonempty preirreducible closed set of a product is the product of the closures of its
projections. -/
theorem eq_pi_closure_image {F : Set (∀ i, X i)} (hne : F.Nonempty) (hcl : IsClosed F)
    (hirr : IsPreirreducible F) : F = pi univ fun i => closure (eval i '' F) := by
  refine Subset.antisymm (fun x hx i _ => subset_closure (mem_image_of_mem _ hx)) fun x hx => ?_
  rw [← hcl.closure_eq, mem_closure_iff]
  intro o ho hxo
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 ho x hxo
  have hmeet : ∀ i ∈ I, IsOpen (eval i ⁻¹' u i) ∧ (F ∩ eval i ⁻¹' u i).Nonempty := by
    intro i hi
    refine ⟨(hu i hi).1.preimage (continuous_apply i), ?_⟩
    obtain ⟨_, hyu, y, hyF, rfl⟩ :=
      mem_closure_iff.1 (hx i (mem_univ i)) (u i) (hu i hi).1 (hu i hi).2
    exact ⟨y, hyF, hyu⟩
  obtain ⟨y, hyF, hyI⟩ := inter_biInter_nonempty_of_isPreirreducible hirr hne I hmeet
  refine ⟨y, hIu fun i hi => ?_, hyF⟩
  exact mem_iInter₂.1 hyI i (Finset.mem_coe.1 hi)

/-- A nonempty preirreducible closed set of a product of `WD` spaces is `WD`. -/
theorem isWDSet_of_pi {F : Set (∀ i, X i)} (hX : ∀ i, IsWDSpace (X i)) (hne : F.Nonempty)
    (hcl : IsClosed F) (hirr : IsPreirreducible F) : IsWDSet F := by
  have hA : ∀ i, (closure (eval i '' F)).Nonempty ∧
      HasImageProp (fun Y t => @IsWellFilteredSpace Y t) (closure (eval i '' F)) := by
    intro i
    have hWD := (hX i).2 _ ((hne.image _).closure) isClosed_closure
      ((hirr.image _ (continuous_apply i).continuousOn).closure)
    refine ⟨hWD.1, fun Y _ hY f hf => ?_⟩
    obtain ⟨y, hy⟩ := hWD.2 Y hY f hf
    exact ⟨y, isGen_iff_closure_eq.2 hy⟩
  have hP := hasImageProp_pi directedGenerics_wellFiltered (fun i => (hA i).1) fun i => (hA i).2
  rw [← eq_pi_closure_image hne hcl hirr] at hP
  refine ⟨hne, fun Y _ hY f hf => ?_⟩
  obtain ⟨y, hy⟩ := hP Y hY f hf
  exact ⟨y, isGen_iff_closure_eq.1 hy⟩

open TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- **TBE-OP-3866 is proved.** The product of an arbitrary family of well-filtered determined
spaces is well-filtered determined. -/
theorem proved : XuZhaoArbitraryProductWDSpacesIsWD := by
  intro ι X _ hX
  have : ∀ i, T0Space (X i) := fun i => (hX i).1
  exact ⟨inferInstance, fun F hne hcl hirr => isWDSet_of_pi hX hne hcl hirr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3866

end
end _Consolidated_016

-- Source: StrongD/Space.lean
section _Consolidated_017

/-!
# The spaces of Jin, Miao and Li's strong `d`-space examples

Jin, Miao and Li (arXiv:2109.11299, preprint, Section 3) answer two questions of Xu and Zhao on
strong `d`-spaces with four closely related posets `L`, `P`, `Q` and `M` (their Examples 3.2,
3.4, 3.5 and 3.6). Each consists of a chain `1 < 2 < 3 < ⋯` with a supremum `ω`, an extra point
`a`, maximal points `a₁, a₂, …` with `n ≤ aₖ` exactly when `n ≤ k` and `a ≤ aₖ` for all `k`, and
a set of maximal points above both `ω` and `a`: countably many points `βₙ` in `L`, one point `β` in
`P`, none in `Q`, and two points `α, β` in `M`.

Here these are a single type `Pt fine T`, whose points above `ω` and `a` are indexed by `T`. The
chain and the points `aₖ` are indexed from `0` (the paper indexes from `1`). The open sets are
the upper sets `U` such that `ω ∈ U` forces some point of the chain into `U`, and such that either
all but finitely many `aₖ` lie in `U`, or `U` consists of points `aₖ` only; when `fine = false`,
the second alternative is restricted to `U = ∅`. For this order, an upper set satisfies the
condition on `ω` exactly when it is Scott open, so `Pt true ℕ` is the space `(L, τ_L)` of Example
3.2 (with `τ_L = τ₁ ∪ τ₂`), and `Pt false T` for `T = Unit`, `Empty`, `Bool` are the spaces `P`,
`Q`, `M` of Examples 3.4–3.6. The Lean definition states the condition on `ω` directly instead of
Scott openness; their equivalence for this order is a remark and is not formalized.

## Main results

* `Pt.specLe_iff`: the specialization order of `Pt fine T` is the defining order.
* `Pt.instT0Space`: each `Pt fine T` is `T₀`.
* `Pt.isStrongDSpace`: if `T` is nonempty, `Pt fine T` is a strong `d`-space. This is Claim 3
  of Example 3.2 (for `L`) and the statements of Examples 3.4 and 3.6 (for `P`, `M`), whose proofs
  the paper describes as similar. The proof follows the four cases of the paper, preceded by the
  reduction (stated in the paper without proof) to directed sets that are infinite subsets of the
  chain.
* `Pt.continuous_map`: relabelling the top points along any function `T → T'` is continuous.
  This covers the inclusions `Q → P`, `P → M` and the map `h : P → M` of the proof of Theorem 3.7.
* `Pt.omega_mem_closure`: `ω` lies in the closure of the chain.

The paper was read directly (arXiv version) in writing this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.StrongD

open TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- The points of Jin–Miao–Li's posets: a chain `nat i`, maximal points `an k`, the supremum
`omega` of the chain, an extra point `a`, and maximal points `top t` above `omega` and `a`. The
parameter `fine` only selects the topology. -/
inductive Pt (fine : Bool) (T : Type) : Type
  /-- The points `0 < 1 < 2 < ⋯` of the chain. -/
  | nat : ℕ → Pt fine T
  /-- The maximal points `aₖ`. -/
  | an : ℕ → Pt fine T
  /-- The supremum `ω` of the chain. -/
  | omega : Pt fine T
  /-- The extra point `a`, below every `aₖ` and every top point. -/
  | a : Pt fine T
  /-- The maximal points above `ω` and `a`. -/
  | top : T → Pt fine T

namespace Pt

variable {fine : Bool} {T : Type}

/-- The order of `Pt fine T`. -/
def Le : Pt fine T → Pt fine T → Prop
  | nat i, nat j => i ≤ j
  | nat _, omega => True
  | nat i, an k => i ≤ k
  | nat _, top _ => True
  | omega, omega => True
  | omega, top _ => True
  | a, a => True
  | a, an _ => True
  | a, top _ => True
  | an k, an l => k = l
  | top s, top t => s = t
  | _, _ => False

/-- Reflexivity of `Pt.Le`. -/
theorem Le.refl' (x : Pt fine T) : Le x x := by
  cases x <;> simp [Le]

/-- Transitivity of `Pt.Le`. -/
theorem Le.trans' {x y z : Pt fine T} (h₁ : Le x y) (h₂ : Le y z) : Le x z := by
  cases x <;> cases y <;> cases z <;> simp_all [Le] <;> omega

/-- Antisymmetry of `Pt.Le`. -/
theorem Le.antisymm' {x y : Pt fine T} (h₁ : Le x y) (h₂ : Le y x) : x = y := by
  cases x <;> cases y <;> simp_all [Le]; omega

/-- `Pt fine T` is partially ordered by `Pt.Le`. -/
instance : PartialOrder (Pt fine T) where
  le := Le
  le_refl := Le.refl'
  le_trans _ _ _ := Le.trans'
  le_antisymm _ _ := Le.antisymm'

/-- The order of `Pt fine T` is `Pt.Le`. -/
theorem le_def {x y : Pt fine T} : x ≤ y ↔ Le x y := Iff.rfl

/-- The open sets of `Pt fine T`. -/
def IsOpenPt (U : Set (Pt fine T)) : Prop :=
  IsUpperSet U ∧ (omega ∈ U → ∃ i, nat i ∈ U) ∧
    ((∃ N, ∀ k, N ≤ k → an k ∈ U) ∨ (U ⊆ range an ∧ (fine = false → U = ∅)))

/-- The chain is increasing. -/
theorem nat_le_nat {i j : ℕ} (h : i ≤ j) : (nat i : Pt fine T) ≤ nat j := h

/-- The topology of `Pt fine T`, whose open sets are given by `Pt.IsOpenPt`. -/
instance : TopologicalSpace (Pt fine T) where
  IsOpen := IsOpenPt
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ ⟨0, trivial⟩, Or.inl ⟨0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter := by
    rintro U V ⟨hU, hUo, hUc⟩ ⟨hV, hVo, hVc⟩
    refine ⟨hU.inter hV, fun h ↦ ?_, ?_⟩
    · obtain ⟨i, hi⟩ := hUo h.1
      obtain ⟨j, hj⟩ := hVo h.2
      exact ⟨max i j, hU (nat_le_nat (le_max_left i j)) hi,
        hV (nat_le_nat (le_max_right i j)) hj⟩
    · rcases hUc with ⟨N, hN⟩ | ⟨hUs, hUe⟩
      · rcases hVc with ⟨M, hM⟩ | ⟨hVs, hVe⟩
        · exact Or.inl ⟨max N M, fun k hk ↦
            ⟨hN k (le_of_max_le_left hk), hM k (le_of_max_le_right hk)⟩⟩
        · exact Or.inr ⟨inter_subset_right.trans hVs, fun hf ↦ by simp [hVe hf]⟩
      · exact Or.inr ⟨inter_subset_left.trans hUs, fun hf ↦ by simp [hUe hf]⟩
  isOpen_sUnion := by
    intro S hS
    refine ⟨isUpperSet_sUnion fun U hU ↦ (hS U hU).1, ?_, ?_⟩
    · rintro ⟨U, hU, hoU⟩
      obtain ⟨i, hi⟩ := (hS U hU).2.1 hoU
      exact ⟨i, U, hU, hi⟩
    · by_cases h : ∃ U ∈ S, ∃ N, ∀ k, N ≤ k → an k ∈ U
      · obtain ⟨U, hU, N, hN⟩ := h
        exact Or.inl ⟨N, fun k hk ↦ ⟨U, hU, hN k hk⟩⟩
      · push Not at h
        have hs : ∀ U ∈ S, U ⊆ range an ∧ (fine = false → U = ∅) := fun U hU ↦
          ((hS U hU).2.2.resolve_left fun ⟨N, hN⟩ ↦ by
            obtain ⟨k, hk, hk'⟩ := h U hU N
            exact hk' (hN k hk))
        refine Or.inr ⟨sUnion_subset fun U hU ↦ (hs U hU).1, fun hf ↦ ?_⟩
        exact sUnion_eq_empty.2 fun U hU ↦ (hs U hU).2 hf

/-- The open sets of `Pt fine T` are those satisfying `Pt.IsOpenPt`. -/
theorem isOpen_iff {U : Set (Pt fine T)} : IsOpen U ↔ IsOpenPt U := Iff.rfl

/-- Open sets of `Pt fine T` are upper sets. -/
theorem isUpperSet_of_isOpen {U : Set (Pt fine T)} (hU : IsOpen U) : IsUpperSet U := hU.1

/-- The complement of a principal down-set is open. -/
theorem isOpen_compl_Iic (y : Pt fine T) : IsOpen (Iic y)ᶜ := by
  refine ⟨fun x z hxz hx hz ↦ hx (le_trans hxz hz), fun ho ↦ ?_, ?_⟩
  · cases y with
    | nat j => exact ⟨j + 1, fun h ↦ by simp [le_def, Le] at h⟩
    | an k => exact ⟨k + 1, fun h ↦ by simp [le_def, Le] at h⟩
    | omega => simp_all only [mem_compl_iff, mem_Iic, Std.le_refl, not_true_eq_false]
    | a => exact ⟨0, fun h ↦ by simp only [mem_Iic, le_def, Le] at h⟩
    | top t => exact (ho trivial).elim
  · left
    cases y with
    | an j => exact ⟨j + 1, fun k hk h ↦ by simp only [mem_Iic, le_def, Le] at h; omega⟩
    | _ => exact ⟨0, fun k _ h ↦ by simp [le_def, Le] at h⟩

/-- The specialization order of `Pt fine T` is its defining order. -/
theorem specLe_iff {x y : Pt fine T} : SpecLe x y ↔ x ≤ y :=
  specLe_iff_le (fun _ hU ↦ isUpperSet_of_isOpen hU) isOpen_compl_Iic

/-- Each `Pt fine T` is `T₀`. -/
instance instT0Space : T0Space (Pt fine T) := by
  refine ⟨fun x y h ↦ ?_⟩
  rw [inseparable_iff_specializes_and, specializes_iff_mem_closure,
    specializes_iff_mem_closure] at h
  exact le_antisymm (specLe_iff.1 h.2) (specLe_iff.1 h.1)

/-- The points `aₖ` are maximal. -/
theorem an_maximal {k : ℕ} {z : Pt fine T} (h : an k ≤ z) : z = an k := by
  cases z <;> simp_all [le_def, Le]

/-- The top points are maximal. -/
theorem top_maximal {t : T} {z : Pt fine T} (h : top t ≤ z) : z = top t := by
  cases z <;> simp_all [le_def, Le]

/-- In a directed subset of `Pt fine T` without a greatest element, every point is a point of
the chain, and the chain points of the set are unbounded. -/
theorem directed_nat {D : Set (Pt fine T)} (hDne : D.Nonempty)
    (hdir : ∀ x ∈ D, ∀ y ∈ D, ∃ z ∈ D, x ≤ z ∧ y ≤ z) (hg : ∀ g ∈ D, ∃ d ∈ D, ¬ d ≤ g) :
    (∀ d ∈ D, ∃ j, d = nat j) ∧ ∀ k, ∃ j, k ≤ j ∧ nat j ∈ D := by
  have hmax : ∀ z ∈ D, (∀ w, z ≤ w → w = z) → False := by
    intro z hz hzm
    obtain ⟨e, he, hez⟩ := hg z hz
    obtain ⟨w, hw, hzw, hew⟩ := hdir z hz e he
    exact hez (hzm w hzw ▸ hew)
  have hnat : ∀ d ∈ D, ∃ j, d = nat j := by
    intro d hd
    obtain ⟨e, he, hed⟩ := hg d hd
    obtain ⟨z, hz, hdz, hez⟩ := hdir d hd e he
    cases d with
    | nat j => exact ⟨j, rfl⟩
    | an k => exact (hmax _ hd fun _ ↦ an_maximal).elim
    | top t => exact (hmax _ hd fun _ ↦ top_maximal).elim
    | omega =>
      cases z with
      | omega => exact (hed hez).elim
      | top t => exact (hmax _ hz fun _ ↦ top_maximal).elim
      | _ => simp [le_def, Le] at hdz
    | a =>
      cases z with
      | a => exact (hed hez).elim
      | top t => exact (hmax _ hz fun _ ↦ top_maximal).elim
      | an k => exact (hmax _ hz fun _ ↦ an_maximal).elim
      | _ => simp [le_def, Le] at hdz
  refine ⟨hnat, ?_⟩
  have hup : ∀ j, nat j ∈ D → ∃ j', j < j' ∧ nat j' ∈ D := by
    intro j hj
    obtain ⟨e, he, hej⟩ := hg _ hj
    obtain ⟨z, hz, hjz, hez⟩ := hdir _ hj e he
    obtain ⟨j'', rfl⟩ := hnat z hz
    obtain ⟨i, rfl⟩ := hnat e he
    simp only [le_def, Le] at hej hjz hez
    exact ⟨j'', by omega, hz⟩
  intro k
  induction k with
  | zero =>
    obtain ⟨d, hd⟩ := hDne
    obtain ⟨j, rfl⟩ := hnat d hd
    exact ⟨j, Nat.zero_le j, hd⟩
  | succ k ih =>
    obtain ⟨j, hkj, hj⟩ := ih
    obtain ⟨j', hjj', hj'⟩ := hup j hj
    exact ⟨j', by omega, hj'⟩

/-- If `T` is nonempty, `Pt fine T` is a strong `d`-space (Jin–Miao–Li, Example 3.2, Claim 3,
and Examples 3.4 and 3.6). -/
theorem isStrongDSpace [Nonempty T] : IsStrongDSpace (Pt fine T) := by
  refine ⟨inferInstance, ?_⟩
  intro D x U hDne hDdir hU hsub
  have hdir : ∀ x ∈ D, ∀ y ∈ D, ∃ z ∈ D, x ≤ z ∧ y ≤ z := by
    intro x hx y hy
    obtain ⟨z, hz, h₁, h₂⟩ := hDdir x hx y hy
    exact ⟨z, hz, specLe_iff.1 h₁, specLe_iff.1 h₂⟩
  simp only [specLe_iff] at hsub ⊢
  by_cases hg : ∃ g ∈ D, ∀ d ∈ D, d ≤ g
  · obtain ⟨g, hgD, hg⟩ := hg
    exact ⟨g, hgD, fun z hz ↦ hsub ⟨fun d hd ↦ le_trans (hg d hd) hz.1, hz.2⟩⟩
  push Not at hg
  obtain ⟨hnat, hunb⟩ := directed_nat hDne hdir hg
  have hom : ∀ d ∈ D, d ≤ omega := by
    intro d hd
    obtain ⟨j, rfl⟩ := hnat d hd
    trivial
  have htop : ∀ t, ∀ d ∈ D, d ≤ top t := by
    intro t d hd
    obtain ⟨j, rfl⟩ := hnat d hd
    trivial
  -- the case of a point `x` of the chain or `x = ω`
  have hcase1 : x ≤ omega → ∃ d ∈ D, {z | d ≤ z ∧ x ≤ z} ⊆ U := by
    intro hx
    obtain ⟨i, hi⟩ := hU.2.1 (hsub ⟨hom, hx⟩)
    obtain ⟨j, hij, hj⟩ := hunb i
    exact ⟨nat j, hj, fun z hz ↦ hU.1 (le_trans (nat_le_nat hij) hz.1) hi⟩
  cases x with
  | nat i => exact hcase1 trivial
  | omega => exact hcase1 trivial
  | top t =>
    obtain ⟨d, hd⟩ := hDne
    refine ⟨d, hd, fun z hz ↦ ?_⟩
    rw [top_maximal hz.2]
    exact hsub ⟨htop t, le_rfl⟩
  | an k =>
    obtain ⟨j, hkj, hj⟩ := hunb (k + 1)
    refine ⟨nat j, hj, fun z hz ↦ ?_⟩
    have h := hz.1
    rw [an_maximal hz.2] at h
    simp only [le_def, Le] at h
    omega
  | a =>
    obtain ⟨t₀⟩ := ‹Nonempty T›
    have ht₀ : top t₀ ∈ U := hsub ⟨htop t₀, trivial⟩
    obtain ⟨N, hN⟩ : ∃ N, ∀ k, N ≤ k → an k ∈ U := by
      refine hU.2.2.resolve_right fun h ↦ ?_
      obtain ⟨k, hk⟩ := h.1 ht₀
      cases hk
    obtain ⟨j, hNj, hj⟩ := hunb N
    refine ⟨nat j, hj, fun z hz ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := hz
    cases z with
    | an k =>
      simp only [le_def, Le] at h₁
      exact hN k (by omega)
    | top t => exact hsub ⟨htop t, trivial⟩
    | _ => simp [le_def, Le] at h₁ h₂

/-- Relabelling the top points of `Pt fine T` along `φ`. -/
def map {T' : Type} (φ : T → T') : Pt fine T → Pt fine T'
  | nat i => nat i
  | an k => an k
  | omega => omega
  | a => a
  | top t => top (φ t)

/-- Relabelling the top points is monotone. -/
theorem map_mono {T' : Type} (φ : T → T') : Monotone (map (fine := fine) φ) := by
  intro x y h
  cases x <;> cases y <;> simp_all [le_def, Le, map]

/-- Relabelling the top points is continuous. -/
theorem continuous_map {T' : Type} (φ : T → T') : Continuous (map (fine := fine) φ) := by
  refine ⟨fun U ⟨hU, hUo, hUc⟩ ↦ ⟨fun x y hxy hx ↦ hU (map_mono φ hxy) hx, fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨i, hi⟩ := hUo h
    exact ⟨i, hi⟩
  · rcases hUc with ⟨N, hN⟩ | ⟨hUs, hUe⟩
    · exact Or.inl ⟨N, hN⟩
    · refine Or.inr ⟨fun x hx ↦ ?_, fun hf ↦ by simp only [hUe hf, preimage_empty]⟩
      obtain ⟨k, hk⟩ := hUs hx
      cases x <;> simp_all [map]

/-- The point `ω` lies in the closure of the chain. -/
theorem omega_mem_closure : (omega : Pt fine T) ∈ closure (range nat) := by
  rw [mem_closure_iff]
  intro U hU hoU
  obtain ⟨i, hi⟩ := hU.2.1 hoU
  exact ⟨nat i, hi, i, rfl⟩

end Pt

end TopologyByExample.OpenProblems.Solutions.StrongD

end
end _Consolidated_017

-- Source: TbeOp2268.lean
section _Consolidated_018

/-!
# TBE-OP-2268: a lattice of closed sets with a non-sober Scott topology

Problem TBE-OP-2268 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 3.5) asks whether some complete lattice with enough co-primes, that is, the lattice of all
closed subsets of a topological space, has a non-sober Scott topology. We prove that it does.

Let `L` be a complete lattice with its Scott topology `ΣL`, and let `C` be the lattice of closed
subsets of `ΣL`, ordered by inclusion, with its own Scott topology. The maps `a ↦ Iic a` from `L`
to `C` and `F ↦ sSup F` from `C` to `L` are Scott continuous and the second undoes the first, so
`ΣL` is a retract of `ΣC`. If `ΣC` is sober, so is `ΣL`: the generic point of the closure of the
image of an irreducible closed set of `ΣL` is sent back to a generic point of that set
(`closure_singleton_sSup_eq`). Applied to the countable complete lattice of TBE-OP-0626, whose
Scott topology is not sober, this answers the question.

H. Miao, Q. Li and D. Zhao, *On two problems about sobriety of topological spaces*, Topology Appl.
295 (2021) 107667, answer the question (their Problem 1.2, p. 2): by their Lemma 5.1 (p. 6) every
complete lattice is a Scott retract of its lattice of Scott closed sets, through the same pair of
maps, and their Corollary 5.2 (p. 6) applies this to Isbell's complete lattice. The proof here
follows the same route with the lattice of TBE-OP-0626 in place of Isbell's, and transfers generic
points directly instead of citing the fact that a retract of a sober space is sober. The same pair
of maps is used in the proof of Theorem 4.7 in H. Miao, X. Xi, Q. Li and D. Zhao, *Not every
countable complete lattice is sober*, arXiv:2205.00250v1 (2022), for a lattice of finitely
generated lower sets. Both papers and Question 3.5 in the arXiv version of Xu and Zhao's paper were
read directly. The use of the lattice of closed sets of `ΣL` was proposed by an AI model (OpenAI's
Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
checked by a human. Not claimed as new.

## Main results

* `closure_singleton_sSup_eq`: the retraction transfers generic points.
* `TbeOp2268.proved`: the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2268

open TopologyByExample.OpenProblems SpmAndArxivSurveys

section Retract

variable {L : Type*} [CompleteLattice L] [TopologicalSpace L] [IsScott L univ]

/-- The closed subsets of `L`, ordered by inclusion. -/
abbrev Cl (L : Type*) [TopologicalSpace L] : Type _ := {F : Set L // IsClosed F}

/-- The principal ideal of `a`, as a closed set. -/
def iic (a : L) : Cl L := ⟨Iic a, isClosed_Iic⟩

/-- The supremum of the principal ideal of `a` is `a`. -/
lemma sSup_iic (a : L) : sSup (iic a : Cl L).val = a := csSup_Iic

/-- `a ↦ Iic a` preserves suprema of nonempty directed sets. -/
lemma scottContinuous_iic : ScottContinuous (iic (L := L)) := by
  intro d hd hdir s hs
  refine ⟨?_, fun G hG ↦ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact Iic_subset_Iic.2 (hs.1 hx)
  · have hdG : d ⊆ G.val := fun x hx ↦ hG ⟨x, hx, rfl⟩ (mem_Iic.2 le_rfl)
    have hsG : s ∈ G.val := IsScott.dirSupClosed_of_isClosed G.property hdG hd hdir hs
    exact fun y hy ↦ IsScott.isLowerSet_of_isClosed G.property (mem_Iic.1 hy) hsG

/-- `F ↦ sSup F` preserves suprema of nonempty directed sets of closed sets. -/
lemma scottContinuous_sSup : ScottContinuous (fun F : Cl L ↦ sSup F.val) := by
  intro d _ _ S hS
  refine ⟨?_, fun y hy ↦ ?_⟩
  · rintro _ ⟨F, hF, rfl⟩
    exact sSup_le_sSup (hS.1 hF)
  · have hle : S ≤ iic y := hS.2 fun F hF ↦ fun x hx ↦
      mem_Iic.2 ((le_sSup hx).trans (hy ⟨F, hF, rfl⟩))
    exact sSup_le fun x hx ↦ mem_Iic.1 (hle hx)

variable [TopologicalSpace (Cl L)] [IsScott (Cl L) univ]

/-- If `G` is a generic point of the closure of the image of a closed set `A` under `a ↦ Iic a`,
then `sSup G` is a generic point of `A`. -/
theorem closure_singleton_sSup_eq {A : Set L} (hA : IsClosed A) {G : Cl L}
    (hG : closure {G} = closure (iic '' A)) : closure {sSup G.val} = A := by
  have hf : Continuous (iic (L := L)) :=
    (IsScott.scottContinuousOn_iff_continuous (D := univ) (by simp only [mem_univ, implies_true])).1
      (scottContinuousOn_univ.2 scottContinuous_iic)
  have hg : Continuous (fun F : Cl L ↦ sSup F.val) :=
    (IsScott.scottContinuousOn_iff_continuous (D := univ) (by simp only [mem_univ, implies_true])).1
      (scottContinuousOn_univ.2 scottContinuous_sSup)
  have hGA : sSup G.val ∈ A := by
    have hmem : G ∈ closure (iic '' A) := hG ▸ subset_closure rfl
    have := map_mem_closure hg hmem (t := A) (by
      rintro _ ⟨a, ha, rfl⟩
      simpa only [sSup_iic] using ha)
    exact hA.closure_eq ▸ this
  rw [IsScott.closure_singleton]
  refine Subset.antisymm (fun x hx ↦ ?_) fun a ha ↦ ?_
  · exact IsScott.isLowerSet_of_isClosed hA (mem_Iic.1 hx) hGA
  · have h1 : iic a ∈ closure {G} := hG ▸ subset_closure ⟨a, ha, rfl⟩
    rw [IsScott.closure_singleton] at h1
    exact le_sSup (mem_Iic.1 h1 (mem_Iic.2 le_rfl))

end Retract

/-- **TBE-OP-2268** holds: the lattice of closed sets of the Scott space of the countable complete
lattice of TBE-OP-0626 has a non-sober Scott topology. -/
theorem proved : SpmAndArxivSurveys.XuZhaoClosedSetLatticeNonSoberScott := by
  let t : TopologicalSpace (Cl (DedekindCut TbeOp0626.Pt)) := Topology.scott _ univ
  have : IsScott (Cl (DedekindCut TbeOp0626.Pt)) univ := ⟨rfl⟩
  refine ⟨DedekindCut TbeOp0626.Pt, inferInstance, t, fun U ↦ ?_, fun hsober ↦ ?_⟩
  · rw [IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)]
    exact ⟨fun h ↦ ⟨fun x hx y hxy ↦ h.1 hxy hx,
        fun D hD hdir s hs hsU ↦ h.2 trivial hD hdir hs hsU⟩,
      fun h ↦ ⟨fun x y hxy hx ↦ h.1 x hx y hxy,
        fun D _ hD hdir s hs hsU ↦ h.2 D hD hdir s hs hsU⟩⟩
  · obtain ⟨G, hG, -⟩ := hsober _ isClosed_closure
      ((TbeOp0626.isIrreducible_A.image _ (by
        exact ((IsScott.scottContinuousOn_iff_continuous (D := univ) (by simp)).1
          (scottContinuousOn_univ.2 scottContinuous_iic)).continuousOn)).closure)
    exact TbeOp0626.not_closure_singleton_eq_A _
      (closure_singleton_sSup_eq TbeOp0626.isClosed_A hG)

end TopologyByExample.OpenProblems.Solutions.TbeOp2268

end
end _Consolidated_018

-- Source: TbeOp1581.lean
section _Consolidated_019

/-!
# TBE-OP-1581: a compact set with `A - A` a neighbourhood of `0` and null `A + A + A + A`

T. Banakh asked (Problem 12 of Banakh, Choban, Guran and Protasov, *Some open problems in
topological algebra*, arXiv:1202.1619) whether `A + A + A + A` must have nonempty interior whenever
`A ⊆ ℝ` is compact and `A - A` is a neighbourhood of `0`. We prove
`disproved : ¬ SpmAndArxivSurveys.BanakhCompactRealDiffNhdZeroImpliesFourfoldSumInterior`.

The answer is recorded in the introduction of M. Filipczak and T. Filipczak, *Some algebraic
properties of finite binary sequences*, Tatra Mt. Math. Publ. 65 (2016), 93–104: they attribute to
D. Connolly and J. H. Williamson, building on J. A. Haight's difference covers, compact sets
`A ⊆ ℝ` with `A - A` containing an interval and `k`-fold sumset of measure zero, for every `k`.
That paper was not read; the argument here is the following one.

* **Finite step** (`HaightRuzsa.lean`). By the Haight–Ruzsa construction there are `q` and
  `D ⊆ ZMod q` with `D - D = ZMod q` and fewer than `q / 4` fourfold sums.
* **Digit set.** Let `C` be the set of reals `∑ dₙ / q ^ (n + 1)` with all digits in `D`
  (read as integers in `[0, q)`). It is compact. Finite digit strings realise every residue
  modulo `q ^ m`, so the translates of `C - C` by integers cover `ℝ`, and by the Baire category
  theorem `C - C` contains a ball around some `t`. Then `A = C ∪ (C + t)` is compact and `A - A`
  contains a ball around `0`.
* **Null sumset.** The integer fourfold digit sums number fewer than `q` (at most four integers in
  `[0, 4q)` share a residue), so `C + C + C + C` is covered by `qᵐ`-adic intervals of total
  length tending to `0`, hence is null, and `A + A + A + A` is a union of five translates of it.

The route (Nathanson's form of the Haight–Ruzsa lemma, the digit construction and the translation
by `t`) was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by
Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1581

open Finset MeasureTheory

section Digits

variable {q : ℕ}

/-- The real number `∑ₙ d n / q ^ (n + 1)` with digit sequence `d`. -/
noncomputable def digitVal (q : ℕ) (d : ℕ → ℝ) : ℝ := ∑' n, d n / (q : ℝ) ^ (n + 1)

lemma summable_digit (hq : 2 ≤ q) {d : ℕ → ℝ} {B : ℝ} (hB : ∀ n, |d n| ≤ B) :
    Summable fun n ↦ d n / (q : ℝ) ^ (n + 1) := by
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have hq0 : (0 : ℝ) < q := by linarith
  have hg : Summable fun n : ℕ ↦ B / q * (1 / (q : ℝ)) ^ n :=
    (summable_geometric_of_lt_one (by positivity) ((div_lt_one hq0).2 hq1)).mul_left _
  refine Summable.of_norm_bounded hg fun n ↦ ?_
  rw [Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : (0 : ℝ) < (q : ℝ) ^ (n + 1)),
    one_div, inv_pow, pow_succ]
  calc |d n| / ((q : ℝ) ^ n * q) ≤ B / ((q : ℝ) ^ n * q) := by
        gcongr; exact hB n
    _ = B / q * ((q : ℝ) ^ n)⁻¹ := by field_simp

lemma tsum_geom_digit (hq : 2 ≤ q) (m : ℕ) :
    ∑' n, (1 : ℝ) / (q : ℝ) ^ (n + m + 1) = 1 / ((q - 1) * (q : ℝ) ^ m) := by
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have hq0 : (0 : ℝ) < q := by linarith
  have : (fun n : ℕ ↦ (1 : ℝ) / (q : ℝ) ^ (n + m + 1)) =
      fun n ↦ 1 / ((q : ℝ) ^ m * q) * (1 / (q : ℝ)) ^ n := by
    ext n
    rw [one_div_pow, pow_add, pow_add, pow_one]
    field_simp
  rw [this, tsum_mul_left, tsum_geometric_of_lt_one (by positivity) ((div_lt_one hq0).2 hq1)]
  have : (q : ℝ) - 1 ≠ 0 := by linarith
  field_simp

/-- Splitting a digit expansion with nonnegative digits at most `B`: the tail after `m` digits is
at most `B / ((q - 1) q ^ m)`. -/
lemma digitVal_mem_Icc (hq : 2 ≤ q) {d : ℕ → ℝ} {B : ℝ} (h0 : ∀ n, 0 ≤ d n) (hB : ∀ n, d n ≤ B)
    (m : ℕ) :
    digitVal q d ∈ Set.Icc (∑ n ∈ range m, d n / (q : ℝ) ^ (n + 1))
      (∑ n ∈ range m, d n / (q : ℝ) ^ (n + 1) + B / ((q - 1) * (q : ℝ) ^ m)) := by
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have hq0 : (0 : ℝ) < q := by linarith
  have hs := summable_digit hq (d := d) (B := B) fun n ↦ by
    rw [abs_of_nonneg (h0 n)]; exact hB n
  unfold digitVal
  rw [← hs.sum_add_tsum_nat_add m]
  have hs' : Summable fun n ↦ d (n + m) / (q : ℝ) ^ (n + m + 1) :=
    (summable_nat_add_iff m).2 hs
  have hg : Summable fun n : ℕ ↦ B * (1 / (q : ℝ) ^ (n + m + 1)) := by
    refine Summable.mul_left _ ?_
    have := summable_digit hq (d := fun _ ↦ (1 : ℝ)) (B := 1) (fun _ ↦ by simp)
    exact (summable_nat_add_iff m).2 this
  constructor
  · have : 0 ≤ ∑' n, d (n + m) / (q : ℝ) ^ (n + m + 1) :=
      tsum_nonneg fun n ↦ div_nonneg (h0 _) (by positivity)
    linarith
  · have hle : ∑' n, d (n + m) / (q : ℝ) ^ (n + m + 1) ≤
        ∑' n, B * (1 / (q : ℝ) ^ (n + m + 1)) :=
      hs'.tsum_le_tsum (fun n ↦ by
        rw [mul_one_div]
        exact div_le_div_of_nonneg_right (hB _) (by positivity)) hg
    rw [tsum_mul_left, tsum_geom_digit hq m, mul_one_div] at hle
    linarith

/-- A digit expansion whose digits vanish from `m` on is a finite sum. -/
lemma digitVal_eq_sum {d : ℕ → ℝ} {m : ℕ} (hd : ∀ n, m ≤ n → d n = 0) :
    digitVal q d = ∑ n ∈ range m, d n / (q : ℝ) ^ (n + 1) := by
  unfold digitVal
  refine tsum_eq_sum fun n hn ↦ ?_
  rw [hd n (by simpa only [mem_range, not_lt] using hn), zero_div]

/-- The compact set of digit expansions with digits in a finite set `E ⊆ ℕ`. -/
def digitSet (q : ℕ) (E : Finset ℕ) : Set ℝ :=
  {x | ∃ d : ℕ → ℕ, (∀ n, d n ∈ E) ∧ digitVal q (fun n ↦ (d n : ℝ)) = x}

lemma isCompact_digitSet (hq : 2 ≤ q) (E : Finset ℕ) : IsCompact (digitSet q E) := by
  let Φ : (ℕ → E) → ℝ := fun d ↦ digitVal q (fun n ↦ ((d n : ℕ) : ℝ))
  have hΦ : Continuous Φ := by
    refine continuous_tsum (u := fun n ↦ ((E.sup id : ℕ) : ℝ) / q * (1 / (q : ℝ)) ^ n)
      (fun n ↦ ?_) ?_ (fun n d ↦ ?_)
    · exact (continuous_of_discreteTopology
        (f := fun e : E ↦ ((e : ℕ) : ℝ) / (q : ℝ) ^ (n + 1))).comp (continuous_apply n)
    · have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
      have hq0 : (0 : ℝ) < q := by linarith
      exact (summable_geometric_of_lt_one (by positivity) ((div_lt_one hq0).2 hq1)).mul_left _
    · have hq0 : (0 : ℝ) < q := by
        have : (1 : ℝ) < q := by exact_mod_cast hq
        linarith
      rw [Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : (0 : ℝ) < (q : ℝ) ^ (n + 1)),
        Nat.abs_cast, one_div, inv_pow, pow_succ]
      have : ((d n : ℕ) : ℝ) ≤ (E.sup id : ℕ) := by
        exact_mod_cast le_sup (f := id) (d n).property
      calc ((d n : ℕ) : ℝ) / ((q : ℝ) ^ n * q) ≤ (E.sup id : ℕ) / ((q : ℝ) ^ n * q) := by
            gcongr
        _ = _ := by field_simp
  have : digitSet q E = Set.range Φ := by
    ext x
    constructor
    · rintro ⟨d, hd, rfl⟩
      exact ⟨fun n ↦ ⟨d n, hd n⟩, rfl⟩
    · rintro ⟨d, rfl⟩
      exact ⟨fun n ↦ d n, fun n ↦ (d n).property, rfl⟩
  rw [this]
  exact isCompact_range hΦ

end Digits

section Construction

variable {q : ℕ} [NeZero q]

/-- The digits `{d.val : d ∈ D}` of a set `D ⊆ ZMod q`. -/
def natDigits (D : Finset (ZMod q)) : Finset ℕ := D.image ZMod.val

/-- The integer sums of four digits. -/
def fourSums (E : Finset ℕ) : Finset ℕ :=
  (E ×ˢ E ×ˢ E ×ˢ E).image fun x ↦ x.1 + x.2.1 + x.2.2.1 + x.2.2.2

lemma lt_of_mem_natDigits {D : Finset (ZMod q)} {n : ℕ} (hn : n ∈ natDigits D) : n < q := by
  obtain ⟨d, -, rfl⟩ := mem_image.1 hn
  exact ZMod.val_lt d

lemma le_of_mem_fourSums {D : Finset (ZMod q)} {n : ℕ} (hn : n ∈ fourSums (natDigits D)) :
    n ≤ 4 * (q - 1) := by
  obtain ⟨⟨a, b, c, d⟩, hx, rfl⟩ := mem_image.1 hn
  simp only [mem_product] at hx
  have := lt_of_mem_natDigits hx.1
  have := lt_of_mem_natDigits hx.2.1
  have := lt_of_mem_natDigits hx.2.2.1
  have := lt_of_mem_natDigits hx.2.2.2
  dsimp only
  omega

/-- At most four integers in `[0, 4q)` share a residue modulo `q`, so the integer fourfold digit
sums number at most four times the fourfold sums in `ZMod q`. -/
lemma card_fourSums_le (D : Finset (ZMod q)) :
    #(fourSums (natDigits D)) ≤
      4 * #((D ×ˢ D ×ˢ D ×ˢ D).image fun x ↦ x.1 + x.2.1 + x.2.2.1 + x.2.2.2) := by
  classical
  have hq : 0 < q := Nat.pos_of_ne_zero (NeZero.ne q)
  refine (card_le_mul_card_image (fourSums (natDigits D)) 4 (f := fun n : ℕ ↦ (n : ZMod q))
    fun r _ ↦ ?_).trans (Nat.mul_le_mul_left 4 (card_le_card ?_))
  · refine (card_le_card_of_injOn (fun n ↦ n / q) (t := range 4) (fun n hn ↦ ?_)
      (fun n hn m hm hnm ↦ ?_)).trans (by simp only [card_range, Std.le_refl])
    · have := le_of_mem_fourSums (mem_filter.1 hn).1
      simp only [coe_range, Set.mem_Iio]
      exact Nat.div_lt_of_lt_mul (by omega)
    · have h1 := (mem_filter.1 hn).2
      have h2 := (mem_filter.1 hm).2
      have h3 : n % q = m % q := (ZMod.natCast_eq_natCast_iff' n m q).1 (h1.trans h2.symm)
      have hnm' : n / q = m / q := hnm
      rw [← Nat.div_add_mod n q, ← Nat.div_add_mod m q, hnm', h3]
  · intro r hr
    obtain ⟨n, hn, rfl⟩ := mem_image.1 hr
    obtain ⟨⟨a, b, c, d⟩, hx, rfl⟩ := mem_image.1 hn
    simp only [mem_product, natDigits, mem_image] at hx
    obtain ⟨⟨a', ha', rfl⟩, ⟨b', hb', rfl⟩, ⟨c', hc', rfl⟩, ⟨d', hd', rfl⟩⟩ := hx
    refine mem_image.2 ⟨(a', b', c', d'), by simp [ha', hb', hc', hd'], ?_⟩
    simp only [Nat.cast_add, ZMod.natCast_val, ZMod.cast_id', id_eq]

omit [NeZero q] in
/-- Digit expansions add digitwise. -/
lemma digitVal_add (hq : 2 ≤ q) {d e : ℕ → ℝ} {B : ℝ} (hd : ∀ n, |d n| ≤ B)
    (he : ∀ n, |e n| ≤ B) : digitVal q d + digitVal q e = digitVal q (fun n ↦ d n + e n) := by
  unfold digitVal
  rw [← (summable_digit hq hd).tsum_add (summable_digit hq he)]
  congr 1
  ext n
  ring

omit [NeZero q] in
/-- Digit expansions subtract digitwise. -/
lemma digitVal_sub (hq : 2 ≤ q) {d e : ℕ → ℝ} {B : ℝ} (hd : ∀ n, |d n| ≤ B)
    (he : ∀ n, |e n| ≤ B) : digitVal q d - digitVal q e = digitVal q (fun n ↦ d n - e n) := by
  unfold digitVal
  rw [← (summable_digit hq hd).tsum_sub (summable_digit hq he)]
  congr 1
  ext n
  ring

lemma abs_digit_le {D : Finset (ZMod q)} {d : ℕ → ℕ} (hd : ∀ n, d n ∈ natDigits D) (n : ℕ) :
    |(d n : ℝ)| ≤ q := by
  rw [Nat.abs_cast]
  exact_mod_cast (lt_of_mem_natDigits (hd n)).le

/-- Sums of four points of the digit set lie in the digit set of the fourfold digit sums. -/
lemma add_four_mem (hq : 2 ≤ q) {D : Finset (ZMod q)} {a b c d : ℝ}
    (ha : a ∈ digitSet q (natDigits D)) (hb : b ∈ digitSet q (natDigits D))
    (hc : c ∈ digitSet q (natDigits D)) (hd : d ∈ digitSet q (natDigits D)) :
    a + b + c + d ∈ digitSet q (fourSums (natDigits D)) := by
  obtain ⟨da, hda, rfl⟩ := ha
  obtain ⟨db, hdb, rfl⟩ := hb
  obtain ⟨dc, hdc, rfl⟩ := hc
  obtain ⟨dd, hdd, rfl⟩ := hd
  refine ⟨fun n ↦ da n + db n + dc n + dd n, fun n ↦ mem_image.2
    ⟨(da n, db n, dc n, dd n), by simp [hda n, hdb n, hdc n, hdd n], rfl⟩, ?_⟩
  have h1 := abs_digit_le hda
  have h2 := abs_digit_le hdb
  have h3 := abs_digit_le hdc
  have h4 := abs_digit_le hdd
  rw [digitVal_add hq (B := 2 * q) (fun n ↦ by linarith [h1 n, abs_nonneg ((da n : ℝ))])
      (fun n ↦ by linarith [h2 n, abs_nonneg ((db n : ℝ))]),
    digitVal_add hq (B := 4 * q) (fun n ↦ by
        have := abs_add_le (da n : ℝ) (db n : ℝ); linarith [h1 n, h2 n])
      (fun n ↦ by linarith [h3 n, abs_nonneg ((dc n : ℝ))]),
    digitVal_add hq (B := 4 * q) (fun n ↦ by
        have := abs_add_le ((da n : ℝ) + db n) (dc n : ℝ)
        have := abs_add_le (da n : ℝ) (db n : ℝ); linarith [h1 n, h2 n, h3 n])
      (fun n ↦ by linarith [h4 n, abs_nonneg ((dd n : ℝ))])]
  congr 1
  ext n
  push_cast
  ring

/-- The digit set of the fourfold digit sums is Lebesgue-null when there are fewer than `q` of
them. -/
lemma volume_digitSet_eq_zero (hq : 2 ≤ q) (D : Finset (ZMod q))
    (hcard : #(fourSums (natDigits D)) < q) :
    volume (digitSet q (fourSums (natDigits D))) = 0 := by
  set E := fourSums (natDigits D) with hE
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have hq0 : (0 : ℝ) < q := by linarith
  have hbound : ∀ m : ℕ, volume (digitSet q E) ≤
      ENNReal.ofReal (4 * ((#E : ℝ) / q) ^ m) := by
    intro m
    let P : (Fin m → ℕ) → ℝ := fun u ↦ ∑ i : Fin m, (u i : ℝ) / (q : ℝ) ^ ((i : ℕ) + 1)
    have hsub : digitSet q E ⊆ ⋃ u ∈ Fintype.piFinset (fun _ : Fin m ↦ E),
        Set.Icc (P u) (P u + 4 / (q : ℝ) ^ m) := by
      rintro x ⟨s, hs, rfl⟩
      have hmem := digitVal_mem_Icc hq (d := fun n ↦ (s n : ℝ)) (B := 4 * ((q : ℝ) - 1))
        (fun n ↦ by positivity) (fun n ↦ by
          have := le_of_mem_fourSums (hs n)
          have h1 : ((4 * (q - 1) : ℕ) : ℝ) = 4 * ((q : ℝ) - 1) := by
            rw [Nat.cast_mul, Nat.cast_sub (by omega)]; simp only [Nat.cast_ofNat, Nat.cast_one]
          rw [← h1]; exact_mod_cast this) m
      refine Set.mem_biUnion (x := fun i : Fin m ↦ s i)
        (Fintype.mem_piFinset.2 fun i ↦ hs i) ?_
      have hP : P (fun i : Fin m ↦ s i) = ∑ n ∈ range m, (s n : ℝ) / (q : ℝ) ^ (n + 1) :=
        Fin.sum_univ_eq_sum_range (fun n ↦ (s n : ℝ) / (q : ℝ) ^ (n + 1)) m
      have h4 : 4 * ((q : ℝ) - 1) / ((q - 1) * (q : ℝ) ^ m) = 4 / (q : ℝ) ^ m := by
        have : (q : ℝ) - 1 ≠ 0 := by linarith
        field_simp
      rw [hP]
      rw [h4] at hmem
      exact hmem
    calc volume (digitSet q E)
        ≤ volume (⋃ u ∈ Fintype.piFinset (fun _ : Fin m ↦ E),
            Set.Icc (P u) (P u + 4 / (q : ℝ) ^ m)) := measure_mono hsub
      _ ≤ ∑ u ∈ Fintype.piFinset (fun _ : Fin m ↦ E),
            volume (Set.Icc (P u) (P u + 4 / (q : ℝ) ^ m)) := measure_biUnion_finset_le _ _
      _ = ∑ _u ∈ Fintype.piFinset (fun _ : Fin m ↦ E), ENNReal.ofReal (4 / (q : ℝ) ^ m) := by
          refine sum_congr rfl fun u _ ↦ ?_
          rw [Real.volume_Icc]
          ring_nf
      _ = ENNReal.ofReal (4 * ((#E : ℝ) / q) ^ m) := by
          rw [sum_const, Fintype.card_piFinset, prod_const, card_univ, Fintype.card_fin,
            nsmul_eq_mul, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (by positivity)]
          congr 1
          rw [div_pow]
          push_cast
          ring
  have hr0 : (0 : ℝ) ≤ (#E : ℝ) / q := by positivity
  have hr1 : (#E : ℝ) / q < 1 := by
    rw [div_lt_one hq0]; exact_mod_cast hcard
  have hlim : Filter.Tendsto (fun m : ℕ ↦ ENNReal.ofReal (4 * ((#E : ℝ) / q) ^ m))
      Filter.atTop (nhds (ENNReal.ofReal (4 * 0))) :=
    ENNReal.tendsto_ofReal ((tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1).const_mul 4)
  have := ge_of_tendsto' hlim hbound
  simpa only [mul_zero, ENNReal.ofReal_zero, nonpos_iff_eq_zero] using this

/-- Points of the digit set lie in `[0, 1]`. -/
lemma digitSet_subset_Icc (hq : 2 ≤ q) (D : Finset (ZMod q)) :
    digitSet q (natDigits D) ⊆ Set.Icc 0 1 := by
  rintro x ⟨d, hd, rfl⟩
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have h := digitVal_mem_Icc hq (d := fun n ↦ (d n : ℝ)) (B := (q : ℝ) - 1)
    (fun n ↦ by positivity) (fun n ↦ by
      have := lt_of_mem_natDigits (hd n)
      have h1 : ((d n : ℕ) : ℝ) ≤ ((q - 1 : ℕ) : ℝ) := by exact_mod_cast (by omega)
      rw [Nat.cast_sub (by omega)] at h1; simpa only [ge_iff_le, Nat.cast_one] using h1) 0
  simp only [range_zero, sum_empty, pow_zero, mul_one, zero_add] at h
  rw [div_self (by linarith)] at h
  exact h

/-- Finite digit strings with digits in `D` realise every residue: for every `m` and every
integer `N` there are digit sequences `a, b`, equal from `m` on, with
`∑_{n < m} (a n - b n) / q ^ (n + 1) ≡ N / q ^ m` modulo `1`. -/
lemma exists_digits_residue {D : Finset (ZMod q)} (hD : ∀ z, ∃ a ∈ D, ∃ b ∈ D, a - b = z)
    (m : ℕ) (N : ℤ) :
    ∃ a b : ℕ → ℕ, (∀ n, a n ∈ natDigits D) ∧ (∀ n, b n ∈ natDigits D) ∧
      (∀ n, m ≤ n → a n = b n) ∧
      ∃ j : ℤ, ∑ n ∈ range m, ((a n : ℝ) - b n) / (q : ℝ) ^ (n + 1) = N / (q : ℝ) ^ m + j := by
  have hq0 : (0 : ℝ) < q := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne q)
  induction m generalizing N with
  | zero =>
    obtain ⟨a, ha, -, -, -⟩ := hD 0
    refine ⟨fun _ ↦ a.val, fun _ ↦ a.val, fun _ ↦ mem_image_of_mem _ ha,
      fun _ ↦ mem_image_of_mem _ ha, fun _ _ ↦ rfl, -N, ?_⟩
    simp only [range_zero, ZMod.natCast_val, sub_self, zero_div, sum_const_zero, pow_zero, div_one,
        Int.cast_neg, add_neg_cancel]
  | succ m ih =>
    obtain ⟨a', ha', b', hb', hab⟩ := hD (N : ZMod q)
    have hdvd : (q : ℤ) ∣ N - ((a'.val : ℤ) - b'.val) := by
      rw [← ZMod.intCast_eq_intCast_iff_dvd_sub]
      push_cast
      simp only [ZMod.natCast_val, ZMod.cast_id', id_eq, hab]
    obtain ⟨N', hN'⟩ := hdvd
    obtain ⟨a, b, ha, hb, hab', j, hj⟩ := ih N'
    refine ⟨fun n ↦ if n = m then a'.val else a n, fun n ↦ if n = m then b'.val else b n,
      fun n ↦ ?_, fun n ↦ ?_, fun n hn ↦ ?_, j, ?_⟩
    · dsimp only
      split_ifs
      · exact mem_image_of_mem _ ha'
      · exact ha n
    · dsimp only
      split_ifs
      · exact mem_image_of_mem _ hb'
      · exact hb n
    · have hne : ¬ n = m := by omega
      simp only [hne, ↓reduceIte]
      exact hab' n (by omega)
    · simp only [sum_range_succ, ↓reduceIte]
      have hrest : ∑ n ∈ range m, (((if n = m then a'.val else a n : ℕ) : ℝ) -
          ((if n = m then b'.val else b n : ℕ) : ℝ)) / (q : ℝ) ^ (n + 1) =
          ∑ n ∈ range m, ((a n : ℝ) - b n) / (q : ℝ) ^ (n + 1) := by
        refine sum_congr rfl fun n hn ↦ ?_
        have hne : ¬ n = m := by simp only [mem_range] at hn; omega
        simp only [hne, ↓reduceIte]
      rw [hrest, hj]
      have hN : (N : ℝ) = q * N' + ((a'.val : ℝ) - b'.val) := by
        have : (N : ℤ) = q * N' + ((a'.val : ℤ) - b'.val) := by linarith
        exact_mod_cast this
      rw [hN, pow_succ]
      field_simp
      ring

/-- The difference set of the digit set, together with its translates by `-1, 0, 1`, covers
`[0, 1)`. -/
lemma mem_sub_of_mem_Ico (hq : 2 ≤ q) {D : Finset (ZMod q)}
    (hD : ∀ z, ∃ a ∈ D, ∃ b ∈ D, a - b = z) {x : ℝ} (hx : x ∈ Set.Ico 0 1) :
    ∃ k : ℤ, x - k ∈ (fun p : ℝ × ℝ ↦ p.1 - p.2) ''
      (digitSet q (natDigits D) ×ˢ digitSet q (natDigits D)) := by
  set C := digitSet q (natDigits D)
  set S := (fun p : ℝ × ℝ ↦ p.1 - p.2) '' (C ×ˢ C)
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have hq0 : (0 : ℝ) < q := by linarith
  have hSc : IsClosed S :=
    (((isCompact_digitSet hq _).prod (isCompact_digitSet hq _)).image continuous_sub).isClosed
  let F : Set ℝ := ⋃ k ∈ ({-1, 0, 1} : Finset ℤ), (fun y ↦ y - k) ⁻¹' S
  have hFc : IsClosed F :=
    isClosed_biUnion_finset fun k _ ↦ hSc.preimage (continuous_sub_right _)
  have hxF : x ∈ closure F := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε ((div_lt_one hq0).2 hq1 : 1 / (q : ℝ) < 1)
    set N : ℤ := ⌊x * (q : ℝ) ^ m⌋ with hNdef
    obtain ⟨a, b, ha, hb, hab, j, hj⟩ := exists_digits_residue hD m N
    set z := digitVal q (fun n ↦ (a n : ℝ)) - digitVal q (fun n ↦ (b n : ℝ)) with hz
    have hzS : z ∈ S := ⟨(_, _), ⟨⟨a, ha, rfl⟩, ⟨b, hb, rfl⟩⟩, rfl⟩
    have hzval : z = N / (q : ℝ) ^ m + j := by
      rw [hz, digitVal_sub hq (abs_digit_le ha) (abs_digit_le hb), digitVal_eq_sum
        (m := m) (fun n hn ↦ by rw [hab n hn, sub_self])]
      exact hj
    have hzI : z ∈ Set.Icc (-1 : ℝ) 1 := by
      have h1 := digitSet_subset_Icc hq D ⟨a, ha, rfl⟩
      have h2 := digitSet_subset_Icc hq D ⟨b, hb, rfl⟩
      constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
    have hqm : (0 : ℝ) < (q : ℝ) ^ m := by positivity
    have hN1 : (N : ℝ) ≤ x * (q : ℝ) ^ m := Int.floor_le _
    have hN2 : x * (q : ℝ) ^ m < N + 1 := Int.lt_floor_add_one _
    have hNq1 : (N : ℝ) / (q : ℝ) ^ m ≤ x := by rw [div_le_iff₀ hqm]; exact hN1
    have hNq2 : x < (N : ℝ) / (q : ℝ) ^ m + 1 / (q : ℝ) ^ m := by
      rw [← add_div, lt_div_iff₀ hqm]; exact hN2
    have hpow : 1 / (q : ℝ) ^ m = (1 / (q : ℝ)) ^ m := by rw [one_div_pow]
    have hsmall : 1 / (q : ℝ) ^ m ≤ 1 := by
      rw [div_le_one hqm]; exact one_le_pow₀ hq1.le
    have hjr : (-j : ℝ) ∈ Set.Ioo (-2 : ℝ) 2 := by
      constructor <;> linarith [hx.1, hx.2, hzI.1, hzI.2]
    have hjZ : -j ∈ ({-1, 0, 1} : Finset ℤ) := by
      have h1 : (-2 : ℤ) < -j := by exact_mod_cast hjr.1
      have h2 : -j < (2 : ℤ) := by exact_mod_cast hjr.2
      simp only [mem_insert, mem_singleton]
      omega
    refine ⟨z + (-j : ℤ), Set.mem_biUnion hjZ (by simpa using hzS), ?_⟩
    rw [Real.dist_eq, abs_lt]
    push_cast
    constructor <;> linarith
  obtain ⟨k, hk, hkS⟩ := Set.mem_iUnion₂.1 (hFc.closure_eq ▸ hxF)
  exact ⟨k, hkS⟩

/-- The difference set of the digit set has nonempty interior. -/
lemma exists_ball_subset_sub (hq : 2 ≤ q) {D : Finset (ZMod q)}
    (hD : ∀ z, ∃ a ∈ D, ∃ b ∈ D, a - b = z) :
    ∃ t : ℝ, ∃ ε > 0, Metric.ball t ε ⊆ (fun p : ℝ × ℝ ↦ p.1 - p.2) ''
      (digitSet q (natDigits D) ×ˢ digitSet q (natDigits D)) := by
  set S := (fun p : ℝ × ℝ ↦ p.1 - p.2) ''
    (digitSet q (natDigits D) ×ˢ digitSet q (natDigits D))
  have hSc : IsClosed S :=
    (((isCompact_digitSet hq _).prod (isCompact_digitSet hq _)).image continuous_sub).isClosed
  let f : ℤ → Set ℝ := fun k ↦ (fun y ↦ y - k) ⁻¹' S
  have hcov : ⋃ k, f k = Set.univ := by
    refine Set.eq_univ_of_forall fun x ↦ Set.mem_iUnion.2 ?_
    obtain ⟨k, hk⟩ := mem_sub_of_mem_Ico hq hD (x := Int.fract x)
      ⟨Int.fract_nonneg x, Int.fract_lt_one x⟩
    refine ⟨⌊x⌋ + k, ?_⟩
    change x - ((⌊x⌋ + k : ℤ) : ℝ) ∈ S
    rw [Int.fract] at hk
    push_cast
    convert hk using 1
    ring
  obtain ⟨k, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (fun k ↦ hSc.preimage (continuous_sub_right _)) hcov
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 isOpen_interior y hy
  refine ⟨y - k, ε, hε, fun w hw ↦ ?_⟩
  have : w + k ∈ f k := interior_subset (hball (by
    rw [Metric.mem_ball, Real.dist_eq] at hw ⊢
    convert hw using 2; ring))
  simpa [f] using this

end Construction

/-- **Banakh's Problem 12 has a negative answer.** There is a compact set `A ⊆ ℝ` with `A - A` a
neighbourhood of `0` whose fourfold sumset `A + A + A + A` is Lebesgue-null, hence has empty
interior. -/
theorem disproved :
    ¬ SpmAndArxivSurveys.BanakhCompactRealDiffNhdZeroImpliesFourfoldSumInterior := by
  intro H
  obtain ⟨q, hq, D, hD, hcard⟩ := exists_diffCover_small_fourSums 4
  set S4 := (D ×ˢ D ×ˢ D ×ˢ D).image fun x ↦ x.1 + x.2.1 + x.2.2.1 + x.2.2.2
  have hS4 : 0 < #S4 := by
    obtain ⟨a, ha, -, -, -⟩ := hD 0
    exact card_pos.2 ⟨a + a + a + a, mem_image.2 ⟨(a, a, a, a), by simp [ha], rfl⟩⟩
  have hq2 : 2 ≤ q := by omega
  have hE : #(fourSums (natDigits D)) < q := by
    calc #(fourSums (natDigits D)) ≤ 4 * #S4 := card_fourSums_le D
      _ < q := by omega
  set C := digitSet q (natDigits D)
  obtain ⟨t, ε, hε, hball⟩ := exists_ball_subset_sub hq2 hD
  set A : Set ℝ := C ∪ (fun x ↦ x + t) '' C
  have hA : IsCompact A :=
    (isCompact_digitSet hq2 _).union
      ((isCompact_digitSet hq2 _).image (continuous_id.add continuous_const))
  have hdiff : (0 : ℝ) ∈ interior {z : ℝ | ∃ a ∈ A, ∃ b ∈ A, z = a - b} := by
    rw [mem_interior_iff_mem_nhds]
    refine Filter.mem_of_superset (Metric.ball_mem_nhds 0 hε) fun w hw ↦ ?_
    have : w + t ∈ Metric.ball t ε := by
      rw [Metric.mem_ball, Real.dist_eq] at hw ⊢
      convert hw using 2; ring
    obtain ⟨⟨c, c'⟩, ⟨hc, hc'⟩, hcc⟩ := hball this
    refine ⟨c, Or.inl hc, c' + t, Or.inr ⟨c', hc', rfl⟩, ?_⟩
    simp only at hcc
    linarith
  obtain ⟨y, hy⟩ := H A hA hdiff
  set T := digitSet q (fourSums (natDigits D))
  have hT : volume T = 0 := volume_digitSet_eq_zero hq2 D hE
  have hmemA : ∀ a ∈ A, ∃ c ∈ C, ∃ i : ℕ, i ≤ 1 ∧ a = c + i * t := by
    rintro a (ha | ⟨c, hc, rfl⟩)
    · exact ⟨a, ha, 0, by norm_num, by simp only [CharP.cast_eq_zero, zero_mul, add_zero]⟩
    · exact ⟨c, hc, 1, le_rfl, by simp only [Nat.cast_one, one_mul]⟩
  have hsub : {z : ℝ | ∃ a ∈ A, ∃ b ∈ A, ∃ c ∈ A, ∃ d ∈ A, z = a + b + c + d} ⊆
      ⋃ j : Fin 5, (fun x ↦ x + -((j : ℕ) * t)) ⁻¹' T := by
    rintro z ⟨a, ha, b, hb, c, hc, d, hd, rfl⟩
    obtain ⟨a', ha', ia, hia, rfl⟩ := hmemA a ha
    obtain ⟨b', hb', ib, hib, rfl⟩ := hmemA b hb
    obtain ⟨c', hc', ic, hic, rfl⟩ := hmemA c hc
    obtain ⟨d', hd', id, hid, rfl⟩ := hmemA d hd
    refine Set.mem_iUnion.2 ⟨⟨ia + ib + ic + id, by omega⟩, ?_⟩
    have := add_four_mem hq2 ha' hb' hc' hd'
    simp only [Set.mem_preimage]
    convert this using 1
    push_cast
    ring
  have hnull : volume {z : ℝ | ∃ a ∈ A, ∃ b ∈ A, ∃ c ∈ A, ∃ d ∈ A, z = a + b + c + d} = 0 :=
    measure_mono_null hsub (measure_iUnion_null_iff.2 fun j ↦ by
      rw [measure_preimage_add_right]; exact hT)
  have hpos := isOpen_interior.measure_pos volume ⟨y, hy⟩
  exact hpos.ne' (measure_mono_null interior_subset hnull)

end TopologyByExample.OpenProblems.Solutions.TbeOp1581

end
end _Consolidated_019

-- Source: TbeOp1852/Product.lean
section _Consolidated_020

/-!
# The Scott space of a product of two posets with well-filtered Scott spaces

Let `P` and `Q` be posets and give `P`, `Q` and `P × Q` (with the product order) their Scott
topologies. If the Scott spaces of `P` and `Q` are well-filtered, so is the Scott space of
`P × Q` (`isWellFilteredSpace_prod`).

This is the binary case of Theorem 3.5 of Zhengmao He (preprint, *A study for
well-filtered spaces*, arXiv:2611.01518, stated there for arbitrary products of dcpos), whose
Section 3 was read directly; the proof follows the preprint's Lemma 3.4. Let `A` be a closed
set of `P × Q` minimal among the closed sets meeting every member of a nonempty filtered
family `𝒦` of compact sets.

* `snd_image_eq_fiberSet` (Claims 2 and 3 of the paper): for each `K ∈ 𝒦`, the projection
  `Prod.snd '' A` equals the set of `t` with `(q, t) ∈ A` for some `q` in the first projection
  of `A ∩ K`, and that set is Scott closed.
* `isMinimalMeeting_snd_image` (Claim 4): `Prod.snd '' A` is closed and minimal among the
  closed sets meeting the second projections of the sets `A ∩ K`.
* `mk_mem_of_mem_fst_image_of_mem_snd_image` (Claim 5): `A` contains the rectangle
  `Prod.fst '' A ×ˢ Prod.snd '' A`.

The first coordinate is handled by transport along the swap map. In the paper the
projections are shown minimal for the upper closures of the projected sets; here the
projected sets themselves are used, which is equivalent and needs no saturation. With two
factors no induction over finite sets of coordinates is needed: if the projections are the
principal ideals of `p₁` and `p₂`, the rectangle claim puts `(p₁, p₂)` in `A`, so `A` is the
principal ideal of `(p₁, p₂)`. The argument never uses the existence of directed suprema, so
the result is stated for arbitrary posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1852

open TopologyByExample.OpenProblems

section Transport

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Minimal meeting closed sets are preserved by preimages under homeomorphisms. -/
theorem IsMinimalMeeting.preimage_homeomorph (g : Y ≃ₜ X) {𝒦 : Set (Set X)} {A : Set X}
    (hA : IsMinimalMeeting 𝒦 A) : IsMinimalMeeting ((g ⁻¹' ·) '' 𝒦) (g ⁻¹' A) := by
  refine ⟨hA.1.preimage g.continuous, ?_, fun C hC hCA hCK ↦ ?_⟩
  · rintro _ ⟨K, hK, rfl⟩
    obtain ⟨x, hxA, hxK⟩ := hA.2.1 K hK
    exact ⟨g.symm x, by simpa using hxA, by simpa using hxK⟩
  have hC' : g.symm ⁻¹' C = A := by
    refine hA.2.2 _ (hC.preimage g.symm.continuous) (fun x hx ↦ ?_) fun K hK ↦ ?_
    · simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hCA hx
    · obtain ⟨y, hyC, hyK⟩ := hCK _ ⟨K, hK, rfl⟩
      exact ⟨g y, by simpa only [mem_preimage, Homeomorph.symm_apply_apply] using hyC, hyK⟩
  ext y
  rw [mem_preimage, ← hC', mem_preimage, Homeomorph.symm_apply_apply]

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- Filtered families are preserved by taking preimages. -/
theorem FilteredFamily.preimage (g : Y → X) {𝒦 : Set (Set X)} (h : FilteredFamily 𝒦) :
    FilteredFamily ((g ⁻¹' ·) '' 𝒦) := by
  rintro _ ⟨K₁, h₁, rfl⟩ _ ⟨K₂, h₂, rfl⟩
  obtain ⟨K₃, h₃, hs⟩ := h K₁ h₁ K₂ h₂
  exact ⟨_, ⟨K₃, h₃, rfl⟩, fun x hx ↦ hs hx⟩

end Transport

variable {P Q : Type*} [PartialOrder P] [PartialOrder Q]
  [TopologicalSpace P] [IsScott P univ] [TopologicalSpace Q] [IsScott Q univ]
  [TopologicalSpace (P × Q)] [IsScott (P × Q) univ]

/-- The set of second coordinates `t` with `(q, t) ∈ A` for some `q` in the first projection
of `A ∩ K` (the set `E_λ` of He's Lemma 3.4). -/
def fiberSet (A K : Set (P × Q)) : Set Q :=
  {t | ∃ q ∈ Prod.fst '' (A ∩ K), (q, t) ∈ A}

/-- He's Claim 2: for `A` closed and `K` compact, `fiberSet A K` is Scott closed. -/
theorem isClosed_fiberSet {A K : Set (P × Q)} (hA : IsClosed A) (hK : IsCompact K) :
    IsClosed (fiberSet A K) := by
  have hlow : IsLowerSet A := IsScott.isLowerSet_of_isClosed hA
  rw [IsScott.isClosed_iff_isLowerSet_and_dirSupClosed]
  constructor
  · rintro a b hba ⟨q, hq, hqa⟩
    exact ⟨q, hq, hlow (Prod.mk_le_mk.2 ⟨le_rfl, hba⟩) hqa⟩
  intro d hd hne hdir t ht
  have hH : IsCompact (Prod.fst '' (A ∩ K)) := (hK.inter_left hA).image continuous_fst_scott
  have : (Prod.fst '' (A ∩ K) ∩ ⋂ e : d, (fun q ↦ (q, (e : Q))) ⁻¹' A).Nonempty := by
    refine hH.inter_iInter_nonempty _ (fun e ↦ hA.preimage (continuous_mk_const_right _))
      fun u ↦ ?_
    obtain ⟨e₀, he₀, hu⟩ := exists_ub_of_finset_of_directedOn (r := (· ≤ ·))
      (fun _ _ _ ↦ le_trans) hdir hne u
    obtain ⟨q, hq, hqe⟩ := hd he₀
    exact ⟨q, hq, mem_iInter₂.2 fun i hi ↦ hlow (Prod.mk_le_mk.2 ⟨le_rfl, hu i hi⟩) hqe⟩
  obtain ⟨q, hq, hall⟩ := this
  have hcl : IsClosed ((fun y ↦ (q, y)) ⁻¹' A) := hA.preimage (continuous_mk_const_left q)
  exact ⟨q, hq, IsScott.dirSupClosed_of_isClosed hcl
    (fun e he ↦ mem_iInter.1 hall ⟨e, he⟩) hne hdir ht⟩

section Claims

variable {𝒦 : Set (Set (P × Q))} {A : Set (P × Q)}

/-- He's Claim 3: the second projection of `A` is `fiberSet A K` for every `K ∈ 𝒦`; in
particular it is Scott closed. -/
theorem snd_image_eq_fiberSet (h𝒦 : ∀ K ∈ 𝒦, IsCompact K) (hfilt : FilteredFamily 𝒦)
    (hA : IsMinimalMeeting 𝒦 A) {K : Set (P × Q)} (hK : K ∈ 𝒦) :
    Prod.snd '' A = fiberSet A K := by
  refine subset_antisymm ?_ fun t ⟨q, _, hqt⟩ ↦ ⟨(q, t), hqt, rfl⟩
  have hsub : A ⊆ Prod.snd ⁻¹' fiberSet A K := by
    refine (hA.closure_inter_eq hfilt hK).symm.subset.trans (closure_minimal ?_ ?_)
    · exact fun x hx ↦ ⟨x.1, ⟨x, hx, rfl⟩, by simpa only [Prod.mk.eta] using hx.1⟩
    · exact (isClosed_fiberSet hA.1 (h𝒦 K hK)).preimage continuous_snd_scott
  rintro _ ⟨x, hx, rfl⟩
  exact hsub hx

/-- The family of second projections of the sets `A ∩ K`, `K ∈ 𝒦`. -/
def sndFamily (𝒦 : Set (Set (P × Q))) (A : Set (P × Q)) : Set (Set Q) :=
  (fun K ↦ Prod.snd '' (A ∩ K)) '' 𝒦

omit [TopologicalSpace P] [IsScott P univ] in
/-- The family of second projections is a nonempty filtered family of compact sets. -/
theorem sndFamily_props (hne : 𝒦.Nonempty) (h𝒦 : ∀ K ∈ 𝒦, IsCompact K)
    (hfilt : FilteredFamily 𝒦) (hA : IsClosed A) :
    (sndFamily 𝒦 A).Nonempty ∧ (∀ M ∈ sndFamily 𝒦 A, IsCompact M) ∧
      FilteredFamily (sndFamily 𝒦 A) := by
  refine ⟨hne.image _, ?_, ?_⟩
  · rintro _ ⟨K, hK, rfl⟩
    exact ((h𝒦 K hK).inter_left hA).image continuous_snd_scott
  · rintro _ ⟨K₁, h₁, rfl⟩ _ ⟨K₂, h₂, rfl⟩
    obtain ⟨K₃, h₃, hs⟩ := hfilt K₁ h₁ K₂ h₂
    exact ⟨_, ⟨K₃, h₃, rfl⟩, subset_inter
      (image_mono (inter_subset_inter_right _ (hs.trans inter_subset_left)))
      (image_mono (inter_subset_inter_right _ (hs.trans inter_subset_right)))⟩

/-- He's Claim 4: the second projection of `A` is closed and minimal among the closed sets
meeting every second projection of `A ∩ K`, `K ∈ 𝒦`. -/
theorem isMinimalMeeting_snd_image (hne : 𝒦.Nonempty) (h𝒦 : ∀ K ∈ 𝒦, IsCompact K)
    (hfilt : FilteredFamily 𝒦) (hA : IsMinimalMeeting 𝒦 A) :
    IsMinimalMeeting (sndFamily 𝒦 A) (Prod.snd '' A) := by
  obtain ⟨K₀, hK₀⟩ := hne
  refine ⟨?_, ?_, fun C hC hCA hCK ↦ ?_⟩
  · rw [snd_image_eq_fiberSet h𝒦 hfilt hA hK₀]
    exact isClosed_fiberSet hA.1 (h𝒦 K₀ hK₀)
  · rintro _ ⟨K, hK, rfl⟩
    obtain ⟨x, hx⟩ := hA.2.1 K hK
    exact ⟨x.2, ⟨x, hx.1, rfl⟩, ⟨x, hx, rfl⟩⟩
  have hC' : A ∩ Prod.snd ⁻¹' C = A := by
    refine hA.2.2 _ (hA.1.inter (hC.preimage continuous_snd_scott)) inter_subset_left
      fun K hK ↦ ?_
    obtain ⟨_, hcC, x, hx, rfl⟩ := hCK _ ⟨K, hK, rfl⟩
    exact ⟨x, ⟨hx.1, hcC⟩, hx.2⟩
  refine subset_antisymm hCA ?_
  rintro _ ⟨x, hx, rfl⟩
  rw [← hC'] at hx
  exact hx.2

/-- If the Scott space of `Q` is well-filtered, the second projection of `A` is the closure of a
point. -/
theorem exists_closure_singleton_eq_snd_image (hQ : IsWellFilteredSpace Q)
    (hne : 𝒦.Nonempty) (h𝒦 : ∀ K ∈ 𝒦, IsCompact K) (hfilt : FilteredFamily 𝒦)
    (hA : IsMinimalMeeting 𝒦 A) : ∃ p, closure ({p} : Set Q) = Prod.snd '' A := by
  obtain ⟨h1, h2, h3⟩ := sndFamily_props hne h𝒦 hfilt hA.1
  exact exists_closure_singleton_eq_of_isWellFilteredSpace hQ h1 h2 h3
    (isMinimalMeeting_snd_image hne h𝒦 hfilt hA)

/-- He's Claim 5: `A` contains the product of its two projections. -/
theorem mk_mem_of_mem_fst_image_of_mem_snd_image
    (h𝒦 : ∀ K ∈ 𝒦, IsCompact K) (hfilt : FilteredFamily 𝒦) (hA : IsMinimalMeeting 𝒦 A)
    {q : P} {t : Q} (hq : q ∈ Prod.fst '' A) (ht : t ∈ Prod.snd '' A) : (q, t) ∈ A := by
  have hB : IsClosed ((fun y ↦ (y, t)) ⁻¹' A) := hA.1.preimage (continuous_mk_const_right t)
  have hC : A ∩ Prod.fst ⁻¹' ((fun y ↦ (y, t)) ⁻¹' A) = A := by
    refine hA.2.2 _ (hA.1.inter (hB.preimage continuous_fst_scott)) inter_subset_left
      fun K hK ↦ ?_
    rw [snd_image_eq_fiberSet h𝒦 hfilt hA hK] at ht
    obtain ⟨_, ⟨x, hx, rfl⟩, hxt⟩ := ht
    exact ⟨x, ⟨hx.1, hxt⟩, hx.2⟩
  obtain ⟨y, hy, rfl⟩ := hq
  rw [← hC] at hy
  exact hy.2

end Claims

/-- The swap homeomorphism between the Scott spaces of `Q × P` and `P × Q`. -/
def swapHomeomorph [TopologicalSpace (Q × P)] [IsScott (Q × P) univ] : Q × P ≃ₜ P × Q where
  toEquiv := Equiv.prodComm Q P
  continuous_toFun := continuous_swap_scott
  continuous_invFun := continuous_swap_scott

/-- **He's Theorem 3.5, binary case.** If the Scott spaces of the posets `P` and `Q` are
well-filtered, so is the Scott space of `P × Q` with the product order. -/
theorem isWellFilteredSpace_prod (hP : IsWellFilteredSpace P) (hQ : IsWellFilteredSpace Q) :
    IsWellFilteredSpace (P × Q) := by
  let _ : TopologicalSpace (Q × P) := scott (Q × P) univ
  have _ : IsScott (Q × P) univ := ⟨rfl⟩
  refine isWellFilteredSpace_of_forall_isMinimalMeeting fun 𝒦 A hne h𝒦 hfilt hA ↦ ?_
  have hc : ∀ K ∈ 𝒦, IsCompact K := fun K hK ↦ (h𝒦 K hK).2.1
  obtain ⟨p₂, hp₂⟩ := exists_closure_singleton_eq_snd_image hQ hne hc hfilt hA
  let g : Q × P ≃ₜ P × Q := swapHomeomorph
  obtain ⟨p₁, hp₁⟩ := exists_closure_singleton_eq_snd_image hP (hne.image _)
    (by
      rintro _ ⟨K, hK, rfl⟩
      exact g.isCompact_preimage.2 (hc K hK))
    (hfilt.preimage g) (hA.preimage_homeomorph g)
  have he : Prod.snd '' (g ⁻¹' A) = Prod.fst '' A := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.swap, hy, rfl⟩
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.swap, (show (y.swap.swap) ∈ A by simpa only [Prod.swap_swap] using hy), rfl⟩
  rw [he, IsScott.closure_singleton] at hp₁
  rw [IsScott.closure_singleton] at hp₂
  have hp : (p₁, p₂) ∈ A := mk_mem_of_mem_fst_image_of_mem_snd_image hc hfilt hA
    (hp₁ ▸ mem_Iic.2 le_rfl) (hp₂ ▸ mem_Iic.2 le_rfl)
  refine ⟨(p₁, p₂), ?_⟩
  rw [IsScott.closure_singleton]
  refine subset_antisymm (fun x hx ↦ IsScott.isLowerSet_of_isClosed hA.1 hx hp) fun x hx ↦ ?_
  exact Prod.mk_le_mk.2 ⟨(hp₁.symm ▸ ⟨x, hx, rfl⟩ : x.1 ∈ Iic p₁),
    (hp₂.symm ▸ ⟨x, hx, rfl⟩ : x.2 ∈ Iic p₂)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1852

end
end _Consolidated_020

-- Source: TbeOp2872.lean
section _Consolidated_021

/-!
# A right `ω`-bounded Hausdorff paratopological group that is not left `ω`-bounded

Problem TBE-OP-2872 (Guran's Problem 10 in T. Banakh, M. Choban, I. Guran and I. Protasov,
*Some open problems in topological algebra*) asks whether every right `ω`-bounded paratopological
group (every neighbourhood `U` of the identity has `U * F = G` for some countable `F`) is left
`ω`-bounded (`F * U = G`). The answer is no, already for Hausdorff groups.

Let `L` be the lexicographic sum of `ω₁` copies of the rationals: a homogeneous linear order with
a countable coinitial subset in which every countable set is bounded above. Let `G` be the free
group on pairs `(e, n)` with `e` an order automorphism of `L` and `n` a natural number, acting on
`L` through the first coordinates. A basic neighbourhood of `g` fixes the image of `g` under the
projection onto the free group on a finite set of generators, and requires the action to move
finitely many given points of `L` no higher than `g` does. This topology is Hausdorff and
multiplication is jointly continuous. Downward movement can be undone from the right with
countably many correcting elements because `L` has countable coinitiality, while a cover by
countably many left translates of the neighbourhood `{u | u • p ≤ p}` would give a countable
cofinal subset of `L`.

The group is not regular, and the question for regular paratopological groups is not addressed
here. For the question as printed the answer is elementary.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean. No published source recording this answer was found. Not
claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2872

variable (L : Type) [LinearOrder L]

private abbrev Letter := (L ≃o L) × ℕ
private abbrev Words := FreeGroup (Letter L)

private def act : Words L →* (L ≃o L) := FreeGroup.lift Prod.fst

variable {L}

private def basic (g : Words L) (P : Finset L) (J : Finset (Letter L)) : Set (Words L) :=
  {h | project J h = project J g ∧ ∀ p ∈ P, act L h p ≤ act L g p}

private lemma basic_self (g : Words L) (P J) : g ∈ basic g P J :=
  ⟨rfl, fun _ _ => le_rfl⟩

private lemma basic_subset {g h : Words L} {P J} (hm : h ∈ basic g P J) :
    basic h P J ⊆ basic g P J :=
  fun _ hk => ⟨hk.1.trans hm.1, fun p hp => (hk.2 p hp).trans (hm.2 p hp)⟩

private instance wordsTopology : TopologicalSpace (Words L) where
  IsOpen U := ∀ g ∈ U, ∃ P J, basic g P J ⊆ U
  isOpen_univ := fun _ _ => ⟨∅, ∅, subset_univ _⟩
  isOpen_inter := by
    classical
    intro U V hu hv g hg
    obtain ⟨P, J, hp⟩ := hu g hg.1
    obtain ⟨Q, K, hq⟩ := hv g hg.2
    refine ⟨P ∪ Q, J ∪ K, fun t ht => ⟨hp ?_, hq ?_⟩⟩
    · exact ⟨project_eq_of_subset Finset.subset_union_left ht.1,
        fun p h => ht.2 p (Finset.mem_union_left _ h)⟩
    · exact ⟨project_eq_of_subset Finset.subset_union_right ht.1,
        fun p h => ht.2 p (Finset.mem_union_right _ h)⟩
  isOpen_sUnion := by
    rintro S hS g ⟨U, hu, hg⟩
    obtain ⟨P, J, hPJ⟩ := hS U hu g hg
    exact ⟨P, J, hPJ.trans (subset_sUnion_of_mem hu)⟩

private lemma isOpen_basic (g : Words L) (P J) : IsOpen (basic g P J) :=
  fun _ h => ⟨P, J, basic_subset h⟩

private instance wordsT2 : T2Space (Words L) where
  t2 x y hxy := by
    obtain ⟨J, hJ⟩ := exists_project_ne hxy
    exact ⟨_, _, isOpen_basic x ∅ J, isOpen_basic y ∅ J, basic_self .., basic_self ..,
      Set.disjoint_left.mpr fun _ hx hy => hJ (hx.1.symm.trans hy.1)⟩

private lemma para : IsParatopologicalGroup (Words L) := by
  classical
  apply continuous_def.mpr
  intro U hu
  apply isOpen_prod_iff.mpr
  intro g h hmul
  obtain ⟨P, J, hPJ⟩ := hu (g * h) hmul
  refine ⟨_, _, isOpen_basic g (P.image (act L h)) J, isOpen_basic h P J,
    basic_self .., basic_self .., ?_⟩
  rintro ⟨s, t⟩ ⟨hs, ht⟩
  apply hPJ
  refine ⟨by simp only [map_mul, hs.1, ht.1], ?_⟩
  intro p hp
  simp only [map_mul, RelIso.mul_apply]
  exact ((act L s).monotone (ht.2 p hp)).trans (hs.2 _ (Finset.mem_image_of_mem _ hp))

private lemma lift_move
    (homog : ∀ x y : L, ∃ e : L ≃o L, e x = y) (J : Finset (Letter L))
    (w : FreeGroup J) (c m : L) : ∃ a : Words L, project J a = w ∧ act L a c = m := by
  classical
  let b : Words L := FreeGroup.map Subtype.val w
  obtain ⟨e, he⟩ := homog (act L b c) m
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (J.image Prod.snd)
  have hJ : (e, n) ∉ J := fun h => hn (Finset.mem_image_of_mem _ h)
  refine ⟨FreeGroup.of (e, n) * b, ?_, ?_⟩
  · simp only [map_mul, project_of_notMem hJ, project_include, one_mul, b]
  · simpa only [act, map_mul, FreeGroup.lift_apply_of, RelIso.coe_mul, Function.comp_apply] using he

private lemma rightBounded [Nonempty L] (homog : ∀ x y : L, ∃ e : L ≃o L, e x = y)
    (coi : ∃ C : Set L, C.Countable ∧ ∀ x : L, ∃ c ∈ C, c ≤ x) :
    IsRightOmegaBounded (Words L) := by
  classical
  intro U hu h1
  obtain ⟨P, J, hPJ⟩ := hu 1 h1
  let S := insert (Classical.arbitrary L) P
  have hS : S.Nonempty := Finset.insert_nonempty ..
  let m := S.min' hS
  let M := S.max' hS
  obtain ⟨C, hC, hc⟩ := coi
  have := hC.to_subtype
  choose a ha hm using fun q : FreeGroup J × C => lift_move homog J q.1 q.2.val M
  refine ⟨range a, countable_range a, ?_⟩
  intro g
  obtain ⟨c, hcC, hcg⟩ := hc ((act L g).symm m)
  let q : FreeGroup J × C := (project J g, ⟨c, hcC⟩)
  refine ⟨a q, mem_range_self q, g * (a q)⁻¹, hPJ ⟨?_, ?_⟩, by group⟩
  · simp only [map_mul, map_inv, ha, mul_inv_cancel, map_one, q]
  · intro p hp
    have hpS : p ∈ S := Finset.mem_insert_of_mem hp
    have hpa : (act L (a q)).symm p ≤ c := by
      apply (act L (a q)).le_iff_le.mp
      rw [OrderIso.apply_symm_apply]
      exact (S.le_max' p hpS).trans_eq (hm q).symm
    change act L (g * (a q)⁻¹) p ≤ act L 1 p
    simp only [map_mul, map_inv, map_one, RelIso.mul_apply, RelIso.one_apply]
    change act L g ((act L (a q)).symm p) ≤ p
    apply ((act L g).monotone (hpa.trans hcg)).trans
    simpa only [OrderIso.apply_symm_apply] using S.min'_le p hpS

private lemma not_leftBounded [Nonempty L] (homog : ∀ x y : L, ∃ e : L ≃o L, e x = y)
    (cf : ∀ S : Set L, S.Countable → ∃ x : L, ∀ s ∈ S, s < x) :
    ¬ IsLeftOmegaBounded (Words L) := by
  classical
  intro left
  let p := Classical.arbitrary L
  obtain ⟨F, hF, hcov⟩ := left _ (isOpen_basic (1 : Words L) {p} ∅) (basic_self ..)
  obtain ⟨x, hx⟩ := cf _ (hF.image fun a => act L a p)
  obtain ⟨e, he⟩ := homog p x
  obtain ⟨a, ha, u, hu, hprod⟩ := hcov (FreeGroup.of (e, 0))
  have hp := hu.2 p (Finset.mem_singleton_self p)
  have hle := (act L a).monotone hp
  have heq : act L a (act L u p) = x := by
    rw [← RelIso.mul_apply, ← map_mul, ← hprod]
    simpa only [act, FreeGroup.lift_apply_of] using he
  rw [heq, map_one, RelIso.one_apply] at hle
  exact (hx _ (mem_image_of_mem _ ha)).not_ge hle

/-- Right countable boundedness does not force left countable boundedness for a Hausdorff
paratopological group. -/
theorem disproved : ¬ BanakhGuranRightOmegaBoundedParatopGroupIsLeftOmegaBounded := by
  intro h
  obtain ⟨L, _, hL, homog, coi, cf⟩ := exists_asymmetric_order
  exact not_leftBounded homog cf (h (Words L) para (rightBounded homog coi))

end TopologyByExample.OpenProblems.Solutions.TbeOp2872

end
end _Consolidated_021

-- Source: TbeOp3105.lean
section _Consolidated_022

/-!
# TBE-OP-3105: upper Vietoris and Scott topologies differ for a first-countable sober space

We prove `disproved : ¬ XuZhaoFirstCountableWellFilteredUpperVietorisEqualsScott`, a negative
answer to Question 6.13 of Xu and Zhao, *Some open problems on well-filtered spaces and sober
spaces*: there is a first-countable well-filtered space `X` (in fact Hausdorff) for which the
upper Vietoris topology on the nonempty compact saturated subsets `K(X)` is strictly coarser than
the Scott topology of `K(X)` ordered by reverse inclusion.

`X` is the product of the Alexandroff duplicate `Y` of the Cantor space with the convergent
sequence `ℕ ∪ {∞}`, minus the points `(outer b, ∞)` (see `TbeOp3105.Space`). A compact set meets
each outer column `{outer b} × ℕ` in a bounded set, and hence (since there are uncountably many
columns) fails only finitely many of the conditions "at height `n` it misses more than `n` outer
columns". The family of compact sets satisfying all of them is Scott open and contains the roof
`range inner × {∞}`; but by the tube lemma every open set around the roof contains a whole slice
`V × {n}` with `V ⊇ range inner` cofinite in `Y` and `n` as large as wanted, so no upper Vietoris
neighbourhood of the roof is contained in the family.

The example and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology Filter
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3105

open SpmAndArxivSurveys

private abbrev KSpace := SmythCarrier Space

/-- Reverse inclusion on `K(X)`, the same order the catalogue statement installs with `letI`. -/
local instance (priority := 10000) : PartialOrder (SmythCarrier Space) where
  le A B := B.val ⊆ A.val
  lt A B := B.val ⊆ A.val ∧ ¬ A.val ⊆ B.val
  lt_iff_le_not_ge _ _ := Iff.rfl
  le_refl _ := Subset.rfl
  le_trans _ _ _ h₁ h₂ := h₂.trans h₁
  le_antisymm _ _ h₁ h₂ := Subtype.ext (Subset.antisymm h₂ h₁)

private def good (K : KSpace) (n : ℕ) : Prop :=
  ∃ F : Finset B, n < F.card ∧ ∀ b ∈ F, dot b n ∉ K.val

private theorem good_mono {K L : KSpace} (h : L.val ⊆ K.val) {n} (hg : good K n) : good L n := by
  obtain ⟨F, hf, hF⟩ := hg
  exact ⟨F, hf, fun b hb he => hF b hb (h he)⟩

private theorem finite_failures (K : KSpace) : {n | ¬ good K n}.Finite := by
  let A := {n | ¬ good K n}
  have hf (n : A) : {b | dot b n.val ∉ K.val}.Finite := by
    by_contra h
    obtain ⟨F, hF, hc⟩ := Set.Infinite.exists_subset_card_eq h (n.val+1)
    exact n.property ⟨F, by omega, fun b hb => hF hb⟩
  let C := ⋃ n : A, {b | dot b n.val ∉ K.val}
  have hc : C.Countable := countable_iUnion fun n => (hf n).countable
  obtain ⟨b, hb⟩ : ∃ b, b ∉ C := by
    by_contra! h
    exact not_countable_columns (hc.mono fun b _ => h b)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_misses K b)
  refine (finite_Iio N).subset ?_
  intro n hn
  by_contra h
  exact hb (mem_iUnion.mpr ⟨⟨n, hn⟩, hN n (le_of_not_gt h)⟩)

private theorem collect {J : Type} {D : Set KSpace} (hd : DirectedOn (fun a b => b.val ⊆ a.val) D)
    (d : KSpace) (hD : d ∈ D) (P : J → KSpace → Prop)
    (hm : ∀ j (a b : KSpace), b.val ⊆ a.val → P j a → P j b) (F : Finset J)
    (hw : ∀ j ∈ F, ∃ a ∈ D, P j a) : ∃ a ∈ D, a.val ⊆ d.val ∧ ∀ j ∈ F, P j a := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨d, hD, Subset.rfl, by simp⟩
  | insert j F _ ih =>
    obtain ⟨a, ha, hda, hF⟩ := ih fun k hk => hw k (Finset.mem_insert_of_mem hk)
    obtain ⟨b, hb, hj⟩ := hw j (Finset.mem_insert_self ..)
    obtain ⟨c, hc, hac, hbc⟩ := hd _ ha _ hb
    refine ⟨c, hc, hac.trans hda, ?_⟩
    intro k hk
    rcases Finset.mem_insert.mp hk with rfl | h
    · exact hm _ _ _ hbc hj
    · exact hm _ _ _ hac (hF _ h)

private theorem scott : IsScottOpen {K : KSpace | ∀ n, good K n} := by
  refine ⟨fun _ h _ hle n => good_mono hle (h n), ?_⟩
  rintro D ⟨d, hd⟩ hdir k hk hg
  have missing (z : Space) (hz : z ∉ k.val) : ∃ a ∈ D, z ∉ a.val := by
    by_contra! h
    let pt : KSpace := ⟨{z}, singleton_nonempty _, isCompact_singleton, saturated _⟩
    have hub : ∀ a ∈ D, pt.val ⊆ a.val := fun a ha => singleton_subset_iff.mpr (h a ha)
    have hs : pt.val ⊆ k.val := hk.2 hub
    exact hz (hs (mem_singleton z))
  have hg' (n : ℕ) : ∃ a ∈ D, good a n := by
    obtain ⟨F, hF, h₁⟩ := hg n
    obtain ⟨a, ha, _, h₂⟩ := collect hdir d hd (fun b a => dot b n ∉ a.val)
      (fun _ _ _ hle hnot he => hnot (hle he)) F (fun b hb => missing _ (h₁ b hb))
    exact ⟨a, ha, F, hF, h₂⟩
  let F := (finite_failures d).toFinset
  obtain ⟨a, ha, hda, hF⟩ := collect hdir d hd (fun n a => good a n)
    (fun _ _ _ hle hgood => good_mono hle hgood) F (fun n _ => hg' n)
  refine ⟨a, ha, fun n => ?_⟩
  by_cases hn : good d n
  · exact good_mono hda hn
  · exact hF n (by simpa only [Finite.mem_toFinset, mem_ofPred_eq, F] using hn)

private theorem basic {G : Set KSpace} (hg : @IsOpen _ (smythTopology Space) G)
    (hr : roof ∈ G) :
    ∃ U : Set Space, IsOpen U ∧ roof.val ⊆ U ∧ ∀ L : KSpace, L.val ⊆ U → L ∈ G := by
  change TopologicalSpace.GenerateOpen _ G at hg
  induction hg with
  | basic _ h =>
    obtain ⟨U, hu, rfl⟩ := h
    exact ⟨U, hu, hr, fun _ h => h⟩
  | univ => exact ⟨univ, isOpen_univ, subset_univ _, fun _ _ => trivial⟩
  | inter _ _ _ _ ih₁ ih₂ =>
    obtain ⟨U, hu, hU, h₁⟩ := ih₁ hr.1
    obtain ⟨V, hv, hV, h₂⟩ := ih₂ hr.2
    exact ⟨U ∩ V, hu.inter hv, subset_inter hU hV, fun L h =>
      ⟨h₁ L (h.trans inter_subset_left), h₂ L (h.trans inter_subset_right)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨V, hv, hV⟩ := hr
    obtain ⟨U, hu, hU, h⟩ := ih V hv hV
    exact ⟨U, hu, hU, fun L hL => mem_sUnion_of_mem (h L hL) hv⟩

/-- The first-countable Hausdorff space obtained by puncturing the outer columns separates the
Scott topology from the upper Vietoris topology on its nonempty compact subsets. -/
theorem disproved : ¬ XuZhaoFirstCountableWellFilteredUpperVietorisEqualsScott := by
  classical
  intro H
  let : SoberSpace Space := soberSpace_of_t2Space
  have hw := TbeOp1852.isWellFilteredSpace_iff_wellFilteredSpace.mpr
    (wellFilteredSpace_of_soberSpace (X := Space))
  have : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  have : FirstCountableTopology Space :=
    (Topology.IsEmbedding.subtypeVal).firstCountableTopology
  have ho := (H Space hw _).mpr scott
  have hr (n : ℕ) : good roof n := by
    obtain ⟨F, hF⟩ := Infinite.exists_subset_card_eq B (n+1)
    refine ⟨F, by omega, ?_⟩
    rintro b _ ⟨c, he⟩
    have hz : (∞ : OnePoint ℕ) = (n : OnePoint ℕ) :=
      congrArg (fun t : Space => t.val.2) he
    simp only [OnePoint.infty_ne_coe] at hz
  obtain ⟨U, hu, hU, h⟩ := basic ho hr
  obtain ⟨L, n, F, hL, hcard, hp⟩ := slice_in_open U hu hU
  obtain ⟨E, hE, he⟩ := h L hL n
  have hsub : E ⊆ F := fun b hb => by
    by_contra hn
    exact he b hb (hp b hn)
  exact (hE.trans_le (Finset.card_le_card hsub)).not_ge hcard

end TopologyByExample.OpenProblems.Solutions.TbeOp3105

end
end _Consolidated_022

-- Source: CoSober/SmythPower.lean
section _Consolidated_023

/-!
# The Smyth power space of the block space is not co-sober

This file completes the counterexample of Xu, Xu, Ji and Qiu, *Smyth power space of a co-sober
space is not always co-sober* (arXiv:2608.02047, preprint; Sections 4 and 5 were read directly).
Let `(M, τ)` be a compact `T₁` space with at least two points which is `k`-irreducible in itself,
and let `X` be the block space of `SmythBlocks`, which is co-sober. In the Smyth power space
`P_S(X)` (the catalogue's `SmythCarrier` with `smythTopology`, the upper Vietoris topology):

* `Smyth.specLe_smyth_iff`: the specialization order is reverse inclusion.
* `Smyth.continuous_kptS`, `Smyth.isInducing_kptS`: the map `φ : m ↦ K_m` is continuous and
  inducing, hence a homeomorphism onto its image `M*` (Lemma 4.5(1) of the preprint).
* `Smyth.isCompact_setA`, `Smyth.isSaturatedSet_setA`: the upper set `A` of `M*` is compact and
  saturated (Lemma 4.5(2)).
* `Smyth.mem_range_of_mem_closure`: a point of `A` in the closure of `M*` lies in `M*`, that is,
  `M*` is closed in `A` (Lemma 4.5(2)).
* `Smyth.isKIrr_setA`: `A` is `k`-irreducible (Theorem 5.1(6)).
* `Smyth.not_isCoSoberSpace_smyth`: `A` is not the upper set of a point, so `P_S(X)` is not
  co-sober (Theorem 5.1(6)).
* `Smyth.not_xuZhaoSmythPowerCoSober_of`: hence any such `M` refutes the catalogue statement.

Departures from the preprint: we do not state that `φ` is a homeomorphism onto `M*` but use that
it is continuous and inducing; for the compactness of `A` we cover the compact image of `φ`
directly instead of quoting the compactness of the upper set of a compact set; and at the end, in
place of the preprint's use of the minimal elements of `A`, we argue directly that if `A` were
the upper set of `K` then every `K_m` would be contained in one fixed `K_{m₀}`, forcing `m = m₀`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CoSober.Smyth

open SpmAndArxivSurveys

attribute [local instance] smythTopology

section General

variable {Y : Type*} [TopologicalSpace Y]

/-- The basic open sets `□U = {K | K ⊆ U}` of the upper Vietoris topology. -/
theorem isOpen_smyth_basic {U : Set Y} (hU : IsOpen U) :
    IsOpen {K : SmythCarrier Y | K.val ⊆ U} :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨U, hU, rfl⟩

/-- Open sets of the upper Vietoris topology are closed under passing to smaller sets. -/
theorem smyth_mem_of_subset {G : Set (SmythCarrier Y)} (hG : IsOpen G)
    {K L : SmythCarrier Y} (hK : K ∈ G) (hLK : L.val ⊆ K.val) : L ∈ G := by
  change TopologicalSpace.GenerateOpen _ G at hG
  induction hG generalizing K with
  | basic s hs =>
    obtain ⟨U, _, rfl⟩ := hs
    exact hLK.trans hK
  | univ => trivial
  | inter s t _ _ ihs iht => exact ⟨ihs hK.1 hLK, iht hK.2 hLK⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hKs⟩ := hK
    exact ⟨s, hs, ih s hs hKs hLK⟩

/-- The specialization order of the Smyth power space is reverse inclusion. -/
theorem specLe_smyth_iff {K L : SmythCarrier Y} : SpecLe K L ↔ L.val ⊆ K.val := by
  constructor
  · intro h y hy
    have hsat := K.property.2.2
    unfold IsSaturatedSet at hsat
    rw [hsat]
    rintro U ⟨hU, hKU⟩
    exact specLe_iff_forall_isOpen.mp h _ (isOpen_smyth_basic hU) hKU hy
  · exact fun h ↦ specLe_iff_forall_isOpen.mpr fun G hG hK ↦ smyth_mem_of_subset hG hK h

end General

variable {M : Type} [TopologicalSpace M]

open Carrier

/-- The point `K_m` of the Smyth power space of the block space. -/
def kptS (m : M) : SmythCarrier (Carrier M) :=
  ⟨kpt m, ⟨inf, inf_mem_kpt m⟩, isCompact_kpt m, isSaturatedSet_of_t1Space _⟩

/-- `K_m' ⊆ K_m` forces `m' = m` (look at the block indexed by the whole space). -/
theorem eq_of_kpt_subset {m m' : M} (h : kpt m' ⊆ kpt m) : m' = m :=
  pt_mem_kpt_iff.mp (h (pt_mem_kpt ⟨univ, isOpen_univ⟩ m'))

/-- In a `T₁` space every `δ_U`-open set is open (Lemma 4.1(2) of the preprint). -/
theorem isOpen_of_dOpen [T1Space M] {U V : Set M} (hU : IsOpen U) (h : DOpen U V) :
    IsOpen V := by
  rcases h with rfl | h | ⟨hVU, hfin⟩
  · exact isOpen_empty
  · simpa only [compl_compl] using h.isClosed.isOpen_compl
  · rw [← sdiff_sdiff_cancel_left hVU]
    exact hU.sdiff hfin.isClosed

/-- The map `φ : m ↦ K_m` is continuous (Lemma 4.5(1) of the preprint). -/
theorem continuous_kptS [T1Space M] : Continuous (kptS : M → SmythCarrier (Carrier M)) := by
  rw [continuous_generateFrom_iff]
  rintro s ⟨W, hW, rfl⟩
  by_cases hinf : inf ∈ W
  · have : kptS ⁻¹' {K | K.val ⊆ W} = ⋂ U ∈ {U | trace W U ≠ univ}, trace W U := by
      ext m
      simp only [mem_preimage, mem_ofPred_eq, mem_iInter]
      constructor
      · exact fun h U _ ↦ h (pt_mem_kpt U m)
      · intro h x hx
        rcases hx with rfl | ⟨U, rfl⟩
        · exact hinf
        · by_cases hU : trace W U = univ
          · have : m ∈ trace W U := hU ▸ mem_univ m
            exact this
          · exact h U hU
    rw [this]
    exact (hW.2 hinf).isOpen_biInter fun U _ ↦ isOpen_of_dOpen U.property (hW.1 U)
  · have : kptS ⁻¹' {K | K.val ⊆ W} = ∅ :=
      eq_empty_of_forall_notMem fun m hm ↦ hinf (hm (inf_mem_kpt m))
    rw [this]
    exact isOpen_empty

/-- The open set `W_V = X \ ((M \ V) × {V})` of the preprint's proof of Lemma 4.5(1). -/
def wV (V : Idx M) : Set (Carrier M) := (pt V '' V.valᶜ)ᶜ

/-- The trace of `W_V` on the blocks. -/
theorem trace_wV (V U : Idx M) : trace (wV V) U = if U = V then V.val else univ := by
  ext m
  simp only [trace, wV, mem_ofPred_eq, mem_compl_iff, mem_image, pt.injEq, not_exists, not_and]
  split_ifs with h
  · subst h
    exact ⟨fun h' ↦ by_contra fun hm ↦ h' m hm rfl rfl, fun h' m' hm' _ hmm ↦ hm' (hmm ▸ h')⟩
  · exact ⟨fun _ ↦ trivial, fun _ _ _ hUV ↦ absurd hUV.symm h⟩

/-- The set `W_V` is open. -/
theorem isOpen_wV (V : Idx M) : IsOpen (wV V) := by
  refine ⟨fun U ↦ ?_, fun _ ↦ (finite_singleton V).subset fun U hU ↦ ?_⟩
  · rw [trace_wV]
    split_ifs with h
    · subst h
      exact Or.inr (Or.inr ⟨subset_rfl, by simp⟩)
    · exact dOpen_univ _
  · by_contra hne
    simp only [mem_singleton_iff] at hne
    exact hU (by simp only [trace_wV, hne, ↓reduceIte])

/-- The preimage of `□W_V` under `φ` is `V`. -/
theorem preimage_wV (V : Idx M) :
    kptS ⁻¹' {K : SmythCarrier (Carrier M) | K.val ⊆ wV V} = V.val := by
  ext m
  simp only [mem_preimage, mem_ofPred_eq]
  constructor
  · intro h
    have : m ∈ trace (wV V) V := h (pt_mem_kpt V m)
    simpa only [trace_wV, ↓reduceIte] using this
  · intro hm x hx
    rcases hx with rfl | ⟨U, rfl⟩
    · rintro ⟨_, _, h⟩
      cases h
    · change m ∈ trace (wV V) U
      rw [trace_wV]
      split_ifs
      · exact hm
      · trivial

/-- The map `φ : m ↦ K_m` is inducing, so it is a homeomorphism onto its image `M*`
(Lemma 4.5(1) of the preprint). -/
theorem isInducing_kptS [T1Space M] : IsInducing (kptS : M → SmythCarrier (Carrier M)) := by
  refine ⟨le_antisymm (continuous_iff_le_induced.mp continuous_kptS) fun V hV ↦ ?_⟩
  exact isOpen_induced_iff.mpr ⟨_, isOpen_smyth_basic (isOpen_wV ⟨V, hV⟩), preimage_wV ⟨V, hV⟩⟩

/-- The upper set `A` of `M* = {K_m | m ∈ M}` in the Smyth power space. -/
def setA : Set (SmythCarrier (Carrier M)) := {K | ∃ m, K.val ⊆ kpt m}

/-- Every `K_m` lies in `A`. -/
theorem kptS_mem_setA (m : M) : kptS m ∈ setA := ⟨m, subset_rfl⟩

/-- `A` is compact when `M` is compact (Lemma 4.5(2) of the preprint). -/
theorem isCompact_setA [T1Space M] [CompactSpace M] :
    IsCompact (setA : Set (SmythCarrier (Carrier M))) := by
  apply isCompact_of_finite_subcover
  intro ι G hG hcov
  obtain ⟨t, ht⟩ := (isCompact_range continuous_kptS).elim_finite_subcover G hG
    (by rintro _ ⟨m, rfl⟩; exact hcov (kptS_mem_setA m))
  refine ⟨t, fun K ⟨m, hKm⟩ ↦ ?_⟩
  obtain ⟨i, hi, hKi⟩ := mem_iUnion₂.mp (ht ⟨m, rfl⟩)
  exact mem_iUnion₂.mpr ⟨i, hi, smyth_mem_of_subset (hG i) hKi hKm⟩

/-- `A` is saturated. -/
theorem isSaturatedSet_setA : IsSaturatedSet (setA : Set (SmythCarrier (Carrier M))) :=
  isSaturatedSet_iff.mpr fun _ ⟨m, hm⟩ _ hKL ↦ ⟨m, (specLe_smyth_iff.mp hKL).trans hm⟩

/-- A point of `A` outside `M*` has an open neighbourhood missing `M*` (Lemma 4.5(2) of the
preprint). -/
theorem exists_isOpen_of_notMem_range {K : SmythCarrier (Carrier M)} (hKA : K ∈ setA)
    (hK : K ∉ range kptS) : ∃ G, IsOpen G ∧ K ∈ G ∧ ∀ m, kptS m ∉ G := by
  obtain ⟨m₀, hKm⟩ := hKA
  by_cases hinf : inf ∈ K.val
  · have : ∃ U, pt U m₀ ∉ K.val := by
      by_contra hc
      push Not at hc
      exact hK ⟨m₀, Subtype.ext (subset_antisymm
        (insert_subset hinf (range_subset_iff.mpr hc)) hKm)⟩
    obtain ⟨U, hU⟩ := this
    refine ⟨{L | L.val ⊆ (block U)ᶜ}, isOpen_smyth_basic (isOpen_compl_block U), ?_, ?_⟩
    · rintro x hx ⟨m, rfl⟩
      obtain rfl := pt_mem_kpt_iff.mp (hKm hx)
      exact hU hx
    · exact fun m h ↦ h (pt_mem_kpt U m) ⟨m, rfl⟩
  · refine ⟨{L | L.val ⊆ {inf}ᶜ}, isOpen_smyth_basic isOpen_compl_singleton,
      fun x hx hxi ↦ hinf (hxi ▸ hx), fun m h ↦ h (inf_mem_kpt m) rfl⟩

/-- `M*` is closed in `A`: a point of `A` in the closure of `M*` lies in `M*`. -/
theorem mem_range_of_mem_closure {K : SmythCarrier (Carrier M)} (hKA : K ∈ setA)
    (hK : K ∈ closure (range kptS)) : K ∈ range kptS := by
  by_contra hn
  obtain ⟨G, hG, hKG, hGm⟩ := exists_isOpen_of_notMem_range hKA hn
  obtain ⟨_, hG', ⟨m, rfl⟩⟩ := mem_closure_iff.mp hK G hG hKG
  exact hGm m hG'

/-- If `M` is `T₁` and `k`-irreducible in itself, then `A` is `k`-irreducible
(Theorem 5.1(6) of the preprint). -/
theorem isKIrr_setA [T1Space M] (hM : IsKIrr (univ : Set M)) :
    IsKIrr (setA : Set (SmythCarrier (Carrier M))) := by
  intro A₁ A₂ _ hc₁ hs₁ _ hc₂ hs₂ hA
  have h₁A : A₁ ⊆ setA := by rw [hA]; exact subset_union_left
  have h₂A : A₂ ⊆ setA := by rw [hA]; exact subset_union_right
  have hpiece : ∀ B : Set (SmythCarrier (Carrier M)), IsCompact B → B ⊆ setA →
      IsCompact (kptS ⁻¹' B) := by
    intro B hB hBA
    rw [isInducing_kptS.isCompact_iff, image_preimage_eq_inter_range]
    have : B ∩ range kptS = B ∩ closure (range kptS) :=
      subset_antisymm (inter_subset_inter_right _ subset_closure)
        fun K ⟨hKB, hKc⟩ ↦ ⟨hKB, mem_range_of_mem_closure (hBA hKB) hKc⟩
    rw [this]
    exact hB.inter_right isClosed_closure
  have hun : (univ : Set M) = kptS ⁻¹' A₁ ∪ kptS ⁻¹' A₂ := by
    ext m
    simp only [mem_univ, mem_union, mem_preimage, true_iff]
    have := kptS_mem_setA m
    rwa [hA] at this
  have hsub : ∀ B : Set (SmythCarrier (Carrier M)), IsSaturatedSet B → B ⊆ setA →
      univ = kptS ⁻¹' B → setA = B := by
    intro B hsB hBA hB
    refine subset_antisymm (fun K ⟨m, hKm⟩ ↦ ?_) hBA
    have hmB : m ∈ kptS ⁻¹' B := hB ▸ mem_univ m
    exact isSaturatedSet_iff.mp hsB _ hmB K (specLe_smyth_iff.mpr hKm)
  rcases hM.eq_or_eq (hpiece A₁ hc₁ h₁A) (isSaturatedSet_of_t1Space _) (hpiece A₂ hc₂ h₂A)
    (isSaturatedSet_of_t1Space _) hun with h | h
  · exact Or.inl (hsub A₁ hs₁ h₁A h)
  · exact Or.inr (hsub A₂ hs₂ h₂A h)

/-- If `M` is a compact `T₁` space with at least two points which is `k`-irreducible in itself,
then the Smyth power space of the block space is not co-sober (Theorem 5.1(6) of the
preprint). -/
theorem not_isCoSoberSpace_smyth [T1Space M] [CompactSpace M] [Nontrivial M]
    (hM : IsKIrr (univ : Set M)) : ¬IsCoSoberSpace (SmythCarrier (Carrier M)) := by
  intro h
  obtain ⟨m₀, m₁, hne⟩ := exists_pair_ne M
  obtain ⟨K, hK, -⟩ := h.2 setA ⟨kptS m₀, kptS_mem_setA m₀⟩ isCompact_setA isSaturatedSet_setA
    (isKIrr_setA hM)
  have hKA : K ∈ setA := by rw [hK]; exact specLe_refl K
  obtain ⟨m, hKm⟩ := hKA
  have heq : ∀ m', m' = m := fun m' ↦ by
    have : kptS m' ∈ {L | SpecLe K L} := hK ▸ kptS_mem_setA m'
    exact eq_of_kpt_subset ((specLe_smyth_iff.mp this).trans hKm)
  exact hne ((heq m₀).trans (heq m₁).symm)

/-- The counterexample of Xu, Xu, Ji and Qiu (Theorem 5.1 of the preprint): for a compact `T₁`
space `M` with at least two points which is `k`-irreducible in itself, the block space is
co-sober but its Smyth power space is not. -/
theorem smyth_counterexample (M : Type) [TopologicalSpace M] [T1Space M] [CompactSpace M]
    [Nontrivial M] (hM : IsKIrr (univ : Set M)) :
    IsCoSoberSpace (Carrier M) ∧ ¬@IsCoSoberSpace (SmythCarrier (Carrier M)) (smythTopology _) :=
  ⟨isCoSoberSpace_carrier, not_isCoSoberSpace_smyth hM⟩

/-- Any compact `T₁` space with at least two points which is `k`-irreducible in itself refutes
the catalogue statement that Smyth power spaces of co-sober spaces are co-sober. -/
theorem not_xuZhaoSmythPowerCoSober_of (M : Type) [TopologicalSpace M] [T1Space M]
    [CompactSpace M] [Nontrivial M] (hM : IsKIrr (univ : Set M)) :
    ¬XuZhaoSmythPowerCoSober := fun h ↦
  (smyth_counterexample M hM).2 (h _ (smyth_counterexample M hM).1)

end TopologyByExample.OpenProblems.Solutions.CoSober.Smyth

end
end _Consolidated_023

-- Source: TbeOp1852.lean
section _Consolidated_024

/-!
# The Scott space of a product of two Scott well-filtered dcpos is well-filtered

Problem TBE-OP-1852 (Xu and Zhao, *Some open problems on well-filtered spaces and sober
spaces*, Topology Appl. 301 (2021), Question 4.7) asks whether, for dcpos `P` and `Q`, the
Scott space of the product `P × Q` must be well-filtered. Xu and Zhao state the question for
"well-filtered dcpos"; their Definition 4.1 calls a poset well-filtered when it admits some
well-filtered topology compatible with its order. The formal statement takes the hypotheses
to be that the Scott spaces of `P` and `Q` are well-filtered, as in the neighbouring
Questions 4.6 and 4.9, and as Zhengmao He does when he answers Question 4.7.

Zhengmao He (preprint, *A study for well-filtered spaces*, arXiv:2611.01518, Theorem 3.5)
proves that the Scott space of any product of dcpos with well-filtered Scott spaces is
well-filtered. Section 3 of the preprint was read directly. The binary case is formalized in
`TbeOp1852.Product`. The criterion of Xu, Shen, Xi and Zhao that it relies on (both
directions) is re-proved in `TbeOp1852.Rudin` by the standard argument. The proof does not use
that `P` and `Q` are dcpos.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1852

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- **TBE-OP-1852** (Xu–Zhao, Question 4.7), answered positively: the Scott space of the
product of two dcpos whose Scott spaces are well-filtered is well-filtered (Zhengmao He,
preprint, Theorem 3.5). -/
theorem proved : XuZhaoProductTwoScottWellFilteredDcpos := by
  intro P Q _ _ tP tQ tPQ _ _ hP hQ hPQ hwP hwQ
  have := isScott_of_isScottTopology hP
  have := isScott_of_isScottTopology hQ
  have := isScott_of_isScottTopology hPQ
  exact @isWellFilteredSpace_prod P Q _ _ tP _ tQ _ tPQ _ hwP hwQ

end TopologyByExample.OpenProblems.Solutions.TbeOp1852

end
end _Consolidated_024
