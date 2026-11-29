/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Logic.Equiv.List
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Wip.SeparationTheorems
public import TopologyByExample.Wip.SeparationWellOrder

/-!
# Separation axioms of the existing example spaces

This file settles, for the example spaces of the earlier studies, the separation-axiom facts that
do not follow from facts already known about them by general implications: the facts specific to
each space, and the values whose proof applies a general theorem to a hypothesis that is not itself
one of the properties under study.

## Main statements

* `TopologyByExample.Sierpinski.not_t1Space`: the Sierpiński space is not T₁.
* `TopologyByExample.KTopology.instT25Space`: the K-topology is Urysohn (T₂½), being finer than
  the Euclidean topology.
* `TopologyByExample.SorgenfreyLine.instHereditarilyLindelofSpace`: the Sorgenfrey line is
  hereditarily Lindelöf, and so (`instPerfectlyNormalSpace`) perfectly normal.
* `TopologyByExample.DoubleArrow.instPerfectlyNormalSpace`: the double arrow is perfectly normal.
* `TopologyByExample.ArensFort.instPerfectlyNormalSpace`: the Arens–Fort space is perfectly
  normal.
* `TopologyByExample.LexicographicSquare.not_perfectlyNormalSpace`: the lexicographic square is not
  perfectly normal.
* `TopologyByExample.OmegaOne.not_perfectlyNormalSpace`: `ω₁` is not perfectly normal.
* `TopologyByExample.StoneCechNaturals.exists_discreteTopology_continuum_le_mk`: `βℕ` has a
  discrete subspace of cardinality `𝔠`, so (`not_completelyNormalSpace`) it is not completely
  normal.

## Implementation notes

The discrete subspace of `βℕ` comes from an almost disjoint family of size `𝔠`: for each
`f : ℕ → Bool`, the set of codes of the finite initial segments of `f`. Two different branches
share only finitely many initial segments. Each branch set lies in a non-principal ultrafilter,
the image of the cofinite ultrafilter under the enumeration of the branch, and the basic open set
of the branch set contains no other of these ultrafilters.

## Tags

separation axiom, Urysohn, perfectly normal, completely normal, hereditarily Lindelöf,
Sorgenfrey line, Stone–Čech compactification, almost disjoint family

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-! ### The Sierpiński space -/

namespace Sierpinski

/-- The Sierpiński space is not T₁: the only neighbourhood of `False` is the whole space, so
`True` specializes to `False`. -/
theorem not_t1Space : ¬T1Space Prop := fun _ ↦
  true_ne_false (specializes_iff_nhds.2 (nhds_false ▸ le_top : 𝓝 True ≤ 𝓝 False)).eq

end Sierpinski

/-! ### The K-topology -/

namespace KTopology

/-- The K-topology is Urysohn (T₂½): it is finer than the Euclidean topology of `ℝ`, which is. -/
instance instT25Space : T25Space KTopology :=
  T25Space.of_injective_continuous toReal.injective continuous_toReal

end KTopology

/-! ### The Sorgenfrey line -/

namespace SorgenfreyLine

/-- Every family of open subsets of the Sorgenfrey line has a countable subfamily with the same
union.

Let `Ω ⊆ ℝ` be the union of the Euclidean interiors of the members. Countably many members cover
the points of `Ω`, as `ℝ` is second countable. Any other point `x` of the union lies in some
`[x, b)` inside a member, so `(x, b) ⊆ Ω` while `x ∉ Ω`; there are only countably many such `x`. -/
theorem exists_countable_biUnion_eq {ι : Type*} (U : ι → Set ℝₗ) (hU : ∀ i, IsOpen (U i)) :
    ∃ r : Set ι, r.Countable ∧ ⋃ i ∈ r, U i = ⋃ i, U i := by
  set O : ι → Set ℝ := fun i ↦ {x | ∀ᶠ y in 𝓝 x, toReal.symm y ∈ U i}
  have hO (i : ι) : IsOpen (O i) := isOpen_setOfPred_eventually_nhds
  have hOU (i : ι) (p : ℝₗ) (hp : toReal p ∈ O i) : p ∈ U i := by
    simpa using (show ∀ᶠ y in 𝓝 (toReal p), toReal.symm y ∈ U i from hp).self_of_nhds
  obtain ⟨r₀, hr₀c, hr₀⟩ := isOpen_iUnion_countable O hO
  set Ω := ⋃ i, O i
  set R := (⋃ i, U i) \ toReal ⁻¹' Ω
  have hR : (toReal '' R).Countable := by
    refine (countable_setOf_notMem_Ioo_subset_right Ω).mono ?_
    rintro _ ⟨p, ⟨hpU, hpΩ⟩, rfl⟩
    obtain ⟨i, hpi⟩ := mem_iUnion.1 hpU
    obtain ⟨b, hpb, hbU⟩ := isOpen_iff.1 (hU i) p hpi
    refine ⟨hpΩ, toReal b, toReal_lt_toReal.2 hpb, fun z hz ↦ mem_iUnion.2 ⟨i, ?_⟩⟩
    filter_upwards [isOpen_Ioo.mem_nhds hz] with w hw
    refine hbU ⟨?_, ?_⟩
    · rw [← toReal_le_toReal, RingEquiv.apply_symm_apply]
      exact hw.1.le
    · rw [← toReal_lt_toReal, RingEquiv.apply_symm_apply]
      exact hw.2
  have hRc : R.Countable := by
    refine (hR.image toReal.symm).mono fun p hp ↦ ?_
    exact ⟨toReal p, mem_image_of_mem _ hp, toReal.symm_apply_apply p⟩
  have : ∀ p : R, ∃ i, (p : ℝₗ) ∈ U i := fun p ↦ mem_iUnion.1 p.property.1
  choose j hj using this
  have := hRc.to_subtype
  refine ⟨r₀ ∪ range j, hr₀c.union (countable_range j),
    (iUnion₂_subset fun i _ ↦ subset_iUnion U i).antisymm fun p hp ↦ ?_⟩
  by_cases hpΩ : toReal p ∈ Ω
  · rw [← hr₀, mem_iUnion₂] at hpΩ
    obtain ⟨i, hi, hpi⟩ := hpΩ
    exact mem_biUnion (.inl hi) (hOU i p hpi)
  · exact mem_biUnion (.inr ⟨⟨p, hp, hpΩ⟩, rfl⟩) (hj ⟨p, hp, hpΩ⟩)

/-- The Sorgenfrey line is hereditarily Lindelöf: every subspace is Lindelöf. -/
instance instHereditarilyLindelofSpace : HereditarilyLindelofSpace ℝₗ where
  isHereditarilyLindelof_univ _ _ := isLindelof_of_countable_subcover fun U hU htU ↦ by
    obtain ⟨r, hr, h⟩ := exists_countable_biUnion_eq U hU
    exact ⟨r, hr, h ▸ htU⟩

/-- The Sorgenfrey line is perfectly normal: it is regular (a completely normal T₁ space) and
hereditarily Lindelöf. -/
instance instPerfectlyNormalSpace : PerfectlyNormalSpace ℝₗ :=
  have : RegularSpace ℝₗ := regularSpace_of_t1Space_of_normalSpace
  perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

end SorgenfreyLine

/-! ### The double arrow -/

namespace DoubleArrow

/-- The double arrow is perfectly normal: it is regular (a compact Hausdorff space) and hereditarily
Lindelöf. -/
instance instPerfectlyNormalSpace : PerfectlyNormalSpace DoubleArrow :=
  perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

end DoubleArrow

/-! ### The Arens–Fort space -/

namespace ArensFort

/-- The Arens–Fort space is perfectly normal, being a countable normal T₁ space. -/
instance instPerfectlyNormalSpace : PerfectlyNormalSpace ArensFort :=
  perfectlyNormalSpace_of_countable

end ArensFort

/-! ### The lexicographic square -/

namespace LexicographicSquare

/-- The lexicographic square is not perfectly normal: a Lindelöf perfectly normal space is
hereditarily Lindelöf, hence satisfies the countable chain condition, which the lexicographic
square does not. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace LexicographicSquare := fun _ ↦
  have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
    (X := LexicographicSquare)
  not_countableChainCondition countableChainCondition_of_hereditarilyLindelofSpace

end LexicographicSquare

/-! ### The first uncountable ordinal -/

namespace OmegaOne

/-- `ω₁` is not perfectly normal: its set of limit points is closed but not a Gδ set, since
countable sets of countable ordinals are bounded. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace OmegaOne :=
  not_perfectlyNormalSpace_of_bddAbove_of_countable fun _ ↦ bddAbove_of_countable

end OmegaOne

/-! ### The Stone–Čech compactification of `ℕ` -/

namespace StoneCechNaturals

/-- The code of the initial segment of length `n` of a branch `f : ℕ → Bool`. -/
noncomputable def branchCode (f : ℕ → Bool) (n : ℕ) : ℕ :=
  Encodable.encode (List.ofFn fun i : Fin n ↦ f i)

/-- Initial segments of different lengths have different codes. -/
theorem branchCode_injective (f : ℕ → Bool) : Function.Injective (branchCode f) := fun m n h ↦ by
  simpa using congrArg List.length (Encodable.encode_injective h)

/-- If the initial segments of length `m` of `f` and of length `n` of `g` have the same code,
then `m = n` and `f` and `g` agree below `n`. -/
theorem eq_of_branchCode_eq {f g : ℕ → Bool} {m n : ℕ} (h : branchCode f m = branchCode g n) :
    m = n ∧ ∀ k < n, f k = g k := by
  have h' := Encodable.encode_injective h
  have hmn : m = n := by simpa using congrArg List.length h'
  subst hmn
  refine ⟨rfl, fun k hk ↦ ?_⟩
  simpa using congrFun (List.ofFn_injective h') ⟨k, hk⟩

/-- Two different branches share only finitely many initial segments. -/
theorem finite_range_branchCode_inter {f g : ℕ → Bool} (hfg : f ≠ g) :
    (range (branchCode f) ∩ range (branchCode g)).Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hfg
  refine ((finite_Iic k).image (branchCode f)).subset ?_
  rintro _ ⟨⟨m, rfl⟩, ⟨n, hn⟩⟩
  obtain ⟨rfl, h⟩ := eq_of_branchCode_eq hn.symm
  exact ⟨m, mem_Iic.2 (not_lt.1 fun hkm ↦ hk (h k hkm)), rfl⟩

/-- A non-principal ultrafilter on `ℕ` containing the initial segments of the branch `f`. -/
noncomputable def branchUltrafilter (f : ℕ → Bool) : Ultrafilter ℕ :=
  (hyperfilter ℕ).map (branchCode f)

/-- The ultrafilter of a branch contains the branch set. -/
theorem range_branchCode_mem (f : ℕ → Bool) : range (branchCode f) ∈ branchUltrafilter f :=
  Ultrafilter.mem_map.2 (by rw [preimage_range]; exact univ_mem)

/-- The ultrafilter of a branch is non-principal: it contains no finite set. -/
theorem notMem_branchUltrafilter_of_finite (f : ℕ → Bool) {s : Set ℕ} (hs : s.Finite) :
    s ∉ branchUltrafilter f := fun h ↦
  (hs.preimage (branchCode_injective f).injOn).notMem_hyperfilter (Ultrafilter.mem_map.1 h)

/-- The ultrafilter of the branch `g` contains the branch set of `f` only if `f = g`. -/
theorem range_branchCode_mem_branchUltrafilter_iff {f g : ℕ → Bool} :
    range (branchCode f) ∈ branchUltrafilter g ↔ f = g := by
  refine ⟨fun h ↦ by_contra fun hfg ↦ notMem_branchUltrafilter_of_finite g
    (finite_range_branchCode_inter hfg) (inter_mem h (range_branchCode_mem g)), ?_⟩
  rintro rfl
  exact range_branchCode_mem f

/-- Different branches have different ultrafilters. -/
theorem branchUltrafilter_injective : Function.Injective branchUltrafilter := fun f _ h ↦
  range_branchCode_mem_branchUltrafilter_iff.1 (h ▸ range_branchCode_mem f)

/-- The ultrafilters of the branches form a discrete subspace of `βℕ`. -/
instance instDiscreteTopologyRangeBranchUltrafilter :
    DiscreteTopology (range branchUltrafilter) := by
  refine discreteTopology_iff_isOpen_singleton.2 ?_
  rintro ⟨_, f, rfl⟩
  refine isOpen_induced_iff.2 ⟨_, ultrafilter_isOpen_basic (range (branchCode f)), ?_⟩
  ext ⟨_, g, rfl⟩
  simp [range_branchCode_mem_branchUltrafilter_iff, Subtype.ext_iff,
    branchUltrafilter_injective.eq_iff, eq_comm]

/-- There are `𝔠` branch ultrafilters. -/
theorem mk_range_branchUltrafilter : #(range branchUltrafilter) = 𝔠 := by
  rw [mk_range_eq _ branchUltrafilter_injective]
  simp

/-- `βℕ` has a discrete subspace of cardinality `𝔠`. -/
theorem exists_discreteTopology_continuum_le_mk :
    ∃ s : Set (Ultrafilter ℕ), DiscreteTopology s ∧ 𝔠 ≤ #s :=
  ⟨_, inferInstance, mk_range_branchUltrafilter.ge⟩

/-- `βℕ` is not completely normal: it is separable and has a discrete subspace of cardinality
`𝔠`, which Jones's lemma forbids in a separable completely normal space. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (Ultrafilter ℕ) :=
  have := separableSpace
  not_completelyNormalSpace_of_continuum_le_mk mk_range_branchUltrafilter.ge

end StoneCechNaturals

end TopologyByExample
