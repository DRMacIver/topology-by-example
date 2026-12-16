/-
Copyright (c) 2026 David R. MacIver, Yury Kudryashov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Yury Kudryashov, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.Instances.Int
public import Mathlib.Topology.Instances.Irrational
import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Separation.NotNormal
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.RealAndMetric.Bundle06`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.RationalSequence
section _Consolidated_001

/-!
# The rational sequence topology

In this file we define `TopologyByExample.RationalSequence`, the real line with the *rational
sequence topology*. Each real number `x` is given a sequence of rationals converging to `x` in the
usual sense (`TopologyByExample.RationalSequence.approx`): the dyadic approximations
`⌊2 ^ k * x⌋ / 2 ^ k` if `x` is irrational, and the constant sequence `x` if `x` is rational. A
basic neighbourhood of `x` is `x` together with a tail of its sequence. So every rational is
isolated, and a set is open if it contains a tail of the sequence of each irrational it contains.

The topology is finer than the usual one, so it is Hausdorff. It is first countable, and separable
(the rationals are dense). Each basic neighbourhood is compact and open, so the space is locally
compact, and the basic neighbourhoods, being compact in a Hausdorff space, are clopen. The
irrationals form an uncountable closed discrete subset, so the space does not have countable
extent: it is not Lindelöf, and not compact. Being separable with a closed discrete subset of size
continuum, it is not normal (Jones's lemma).

A compact subset meets only finitely many irrationals, and is contained in finitely many basic
neighbourhoods. Consequently a sequence that has only finitely many terms in each basic
neighbourhood leaves every compact set. These facts are what is needed to study the one-point
compactification of the space.

## Main definitions

* `TopologyByExample.RationalSequence`: a type synonym for `ℝ`, carrying the rational sequence
  topology.
* `TopologyByExample.RationalSequence.toReal`: the identity equivalence with `ℝ`.
* `TopologyByExample.RationalSequence.approx`: the sequence of rationals assigned to a real number.
* `TopologyByExample.RationalSequence.seq`: the same sequence, as a sequence in the space.
* `TopologyByExample.RationalSequence.basicNhd`: the basic neighbourhood `{x} ∪ {seq x k | n ≤ k}`.
* `TopologyByExample.RationalSequence.irrationals`: the set of irrational points.

## Main statements

* `TopologyByExample.RationalSequence.nhds_eq`, `TopologyByExample.RationalSequence.hasBasis_nhds`,
  `TopologyByExample.RationalSequence.isOpen_iff`: neighbourhoods and open sets.
* `TopologyByExample.RationalSequence.continuous_toReal`: the topology is finer than the usual one.
* Instances: `FirstCountableTopology`, `TopologicalSpace.SeparableSpace`, `T2Space`,
  `LocallyCompactSpace` (hence `WeaklyLocallyCompactSpace`), `TotallySeparatedSpace`.
* `TopologyByExample.RationalSequence.isClosed_irrationals`,
  `TopologyByExample.RationalSequence.isDiscrete_irrationals`,
  `TopologyByExample.RationalSequence.cardinal_irrationals`,
  `TopologyByExample.RationalSequence.isClosed_isDiscrete_cardinal_irrationals`: the irrationals
  are a closed discrete set of size continuum.
* `TopologyByExample.RationalSequence.not_countableExtent`,
  `TopologyByExample.RationalSequence.not_lindelofSpace`,
  `TopologyByExample.RationalSequence.not_compactSpace`,
  `TopologyByExample.RationalSequence.not_countablyCompactSpace`,
  `TopologyByExample.RationalSequence.not_normalSpace`.
* `TopologyByExample.RationalSequence.finite_inter_irrationals_of_isCompact`,
  `TopologyByExample.RationalSequence.exists_finite_subset_biUnion_basicNhd_of_isCompact`,
  `TopologyByExample.RationalSequence.tendsto_cocompact_of_finite`,
  `TopologyByExample.RationalSequence.tendsto_of_forall_mem_basicNhd`: compact sets and
  convergence.

## References

* [L. A. Steen and J. A. Seebach, *Counterexamples in Topology*][steen-seebach], Example 65.

## Tags

rational sequence topology, counterexample, locally compact, separable, not normal, extent

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample

/-- The real line with the rational sequence topology: every rational is isolated, and a basic
neighbourhood of an irrational `x` is `x` together with a tail of a fixed sequence of rationals
converging to `x` in the usual sense. -/
def RationalSequence : Type := ℝ

namespace RationalSequence

/-- The identity equivalence between the rational sequence topology and the real line. -/
def toReal : RationalSequence ≃ ℝ := Equiv.refl ℝ

/-- The rational sequence topology has infinitely many points. -/
instance : Infinite RationalSequence := inferInstanceAs (Infinite ℝ)

/-! ### The sequences -/

open scoped Classical in
/-- The sequence of rationals assigned to a real number `x`: for irrational `x`, its dyadic
approximations `⌊x * 2 ^ k⌋ / 2 ^ k`; for rational `x`, the constant sequence `x`. -/
def approx (x : ℝ) (k : ℕ) : ℝ := if Irrational x then ⌊x * 2 ^ k⌋ / 2 ^ k else x

/-- For irrational `x`, the `k`-th term of `approx x` is `⌊x * 2 ^ k⌋ / 2 ^ k`. -/
theorem approx_of_irrational {x : ℝ} (hx : Irrational x) (k : ℕ) :
    approx x k = ⌊x * 2 ^ k⌋ / 2 ^ k := by
  simp only [approx, hx, ite_true]

/-- For rational `x`, `approx x` is the constant sequence `x`. -/
theorem approx_of_not_irrational {x : ℝ} (hx : ¬Irrational x) (k : ℕ) : approx x k = x := by
  simp only [approx, hx, ite_false]

/-- Every term of `approx x` is rational. -/
theorem not_irrational_approx (x : ℝ) (k : ℕ) : ¬Irrational (approx x k) := by
  by_cases hx : Irrational x
  · rw [approx_of_irrational hx]
    intro h
    exact h ⟨(⌊x * 2 ^ k⌋ : ℚ) / 2 ^ k, by push_cast; rfl⟩
  · rwa [approx_of_not_irrational hx]

/-- The sequence `approx x` converges to `x` in the usual topology of `ℝ`. -/
theorem tendsto_approx (x : ℝ) : Tendsto (approx x) atTop (𝓝 x) := by
  by_cases hx : Irrational x
  · have hlo : Tendsto (fun k : ℕ ↦ x - (1 / 2 : ℝ) ^ k) atTop (𝓝 x) := by
      simpa using tendsto_const_nhds.sub
        (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num))
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le hlo tendsto_const_nhds (fun k ↦ ?_)
      (fun k ↦ ?_)
    · have h2 : (0 : ℝ) < 2 ^ k := by positivity
      have h1 : (1 / 2 : ℝ) ^ k * 2 ^ k = 1 := by rw [← mul_pow]; norm_num
      rw [approx_of_irrational hx, le_div_iff₀ h2, sub_mul, h1]
      exact (Int.sub_one_lt_floor _).le
    · rw [approx_of_irrational hx, div_le_iff₀ (by positivity)]
      exact Int.floor_le _
  · rw [show approx x = fun _ ↦ x from funext (approx_of_not_irrational hx)]
    exact tendsto_const_nhds

/-- The sequence of rationals assigned to a point of the space (see
`TopologyByExample.RationalSequence.approx`). -/
def seq (x : RationalSequence) (k : ℕ) : RationalSequence := toReal.symm (approx (toReal x) k)

/-- `seq x` is `approx` of the underlying real number. -/
theorem toReal_seq (x : RationalSequence) (k : ℕ) : toReal (seq x k) = approx (toReal x) k := rfl

/-- Every term of `seq x` is a rational point. -/
theorem not_irrational_seq (x : RationalSequence) (k : ℕ) : ¬Irrational (toReal (seq x k)) :=
  not_irrational_approx (toReal x) k

/-- The sequence of a rational point is constant. -/
theorem seq_of_not_irrational {x : RationalSequence} (hx : ¬Irrational (toReal x)) (k : ℕ) :
    seq x k = x :=
  approx_of_not_irrational hx k

/-- The sequence of a term of a sequence is constant, that term being rational. -/
theorem seq_seq (x : RationalSequence) (k j : ℕ) : seq (seq x k) j = seq x k :=
  seq_of_not_irrational (not_irrational_seq x k) j

/-! ### The topology -/

/-- The neighbourhood filter of `x` in the rational sequence topology: the sets containing `x` and
a tail of `seq x`. -/
def nhdsFilter (x : RationalSequence) : Filter RationalSequence := pure x ⊔ map (seq x) atTop

/-- Membership in `nhdsFilter x`. -/
theorem mem_nhdsFilter {x : RationalSequence} {s : Set RationalSequence} :
    s ∈ nhdsFilter x ↔ x ∈ s ∧ ∀ᶠ k in atTop, seq x k ∈ s :=
  Iff.rfl

/-- The rational sequence topology, given by its neighbourhood filters. -/
instance : TopologicalSpace RationalSequence := .mkOfNhds nhdsFilter

/-- The neighbourhoods of `x` are the sets containing `x` and a tail of `seq x`. -/
theorem nhds_eq (x : RationalSequence) : 𝓝 x = pure x ⊔ map (seq x) atTop := by
  refine TopologicalSpace.nhds_mkOfNhds _ _ (fun _ ↦ le_sup_left) fun a s hs ↦ ?_
  rw [mem_nhdsFilter] at hs
  refine ⟨hs, hs.2.mono fun k hk ↦ ?_⟩
  exact mem_nhdsFilter.2 ⟨hk, .of_forall fun j ↦ by rwa [seq_seq]⟩

/-- A set is a neighbourhood of `x` if and only if it contains `x` and a tail of `seq x`. -/
theorem mem_nhds_iff' {x : RationalSequence} {s : Set RationalSequence} :
    s ∈ 𝓝 x ↔ x ∈ s ∧ ∀ᶠ k in atTop, seq x k ∈ s := by
  rw [nhds_eq]
  exact Iff.rfl

/-- A set is open in the rational sequence topology if and only if it contains a tail of the
sequence of each of its points. -/
theorem isOpen_iff {s : Set RationalSequence} :
    IsOpen s ↔ ∀ x ∈ s, ∀ᶠ k in atTop, seq x k ∈ s := by
  rw [isOpen_iff_mem_nhds]
  exact forall₂_congr fun x hx ↦ mem_nhds_iff'.trans (and_iff_right hx)

/-- A rational point is isolated. -/
theorem nhds_of_not_irrational {x : RationalSequence} (hx : ¬Irrational (toReal x)) :
    𝓝 x = pure x := by
  rw [nhds_eq]
  rw [show seq x = fun _ ↦ x from funext (seq_of_not_irrational hx), Filter.map_const, sup_idem]

/-- A rational point is isolated. -/
theorem isOpen_singleton_of_not_irrational {x : RationalSequence} (hx : ¬Irrational (toReal x)) :
    IsOpen {x} :=
  isOpen_singleton_iff_nhds_eq_pure _ |>.2 (nhds_of_not_irrational hx)

/-- `seq x` converges to `x` in the rational sequence topology. -/
theorem tendsto_seq (x : RationalSequence) : Tendsto (seq x) atTop (𝓝 x) := by
  rw [nhds_eq]
  exact le_sup_right

/-- The basic neighbourhood `{x} ∪ {seq x k | n ≤ k}` of `x`. -/
def basicNhd (x : RationalSequence) (n : ℕ) : Set RationalSequence := insert x (seq x '' Ici n)

/-- `x` lies in each of its basic neighbourhoods. -/
theorem mem_basicNhd_self (x : RationalSequence) (n : ℕ) : x ∈ basicNhd x n := mem_insert _ _

/-- The tail of `seq x` from `n` on lies in `basicNhd x n`. -/
theorem seq_mem_basicNhd {x : RationalSequence} {n k : ℕ} (hk : n ≤ k) :
    seq x k ∈ basicNhd x n :=
  mem_insert_of_mem _ ⟨k, hk, rfl⟩

/-- The basic neighbourhoods of a rational point are the singleton. -/
theorem basicNhd_of_not_irrational {x : RationalSequence} (hx : ¬Irrational (toReal x)) (n : ℕ) :
    basicNhd x n = {x} := by
  refine subset_antisymm ?_ (singleton_subset_iff.2 (mem_basicNhd_self x n))
  rintro y (rfl | ⟨k, -, rfl⟩)
  · rfl
  · exact seq_of_not_irrational hx k

/-- The sets `basicNhd x n` form a basis of the neighbourhoods of `x`. -/
theorem hasBasis_nhds (x : RationalSequence) :
    (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basicNhd x) := by
  rw [nhds_eq, sup_comm]
  have := (atTop_basis.map (seq x)).sup_pure x
  simp only [union_singleton] at this
  exact this

/-- A basic neighbourhood of `x` is a neighbourhood of `x`. -/
theorem basicNhd_mem_nhds (x : RationalSequence) (n : ℕ) : basicNhd x n ∈ 𝓝 x :=
  (hasBasis_nhds x).mem_of_mem trivial

/-- Each basic neighbourhood is open. -/
theorem isOpen_basicNhd (x : RationalSequence) (n : ℕ) : IsOpen (basicNhd x n) := by
  refine isOpen_iff.2 ?_
  rintro y (rfl | ⟨k, hk, rfl⟩)
  · exact (eventually_ge_atTop n).mono fun k hk ↦ seq_mem_basicNhd hk
  · exact .of_forall fun j ↦ by rw [seq_seq]; exact seq_mem_basicNhd hk

/-- Each basic neighbourhood is compact: it is a convergent sequence together with its limit. -/
theorem isCompact_basicNhd (x : RationalSequence) (n : ℕ) : IsCompact (basicNhd x n) := by
  have : seq x '' Ici n = range fun k ↦ seq x (k + n) := by
    ext y
    constructor
    · rintro ⟨k, hk, rfl⟩
      exact ⟨k - n, by simp only [Nat.sub_add_cancel (mem_Ici.1 hk)]⟩
    · rintro ⟨k, rfl⟩
      exact ⟨k + n, mem_Ici.2 (Nat.le_add_left n k), rfl⟩
  rw [basicNhd, this]
  exact ((tendsto_seq x).comp (tendsto_add_atTop_nat n)).isCompact_insert_range

/-! ### Separation and countability -/

/-- The rational sequence topology is finer than the usual topology of `ℝ`. -/
theorem continuous_toReal : Continuous toReal := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  rw [ContinuousAt, nhds_eq, tendsto_sup]
  exact ⟨tendsto_pure_nhds _ _, tendsto_map'_iff.2 (tendsto_approx (toReal x))⟩

/-- The rational sequence topology is Hausdorff, being finer than the usual topology. -/
instance instT2Space : T2Space RationalSequence :=
  .of_injective_continuous toReal.injective continuous_toReal

/-- The rational sequence topology is first countable: the basic neighbourhoods `basicNhd x n`
form a countable neighbourhood basis at `x`. -/
instance instFirstCountableTopology : FirstCountableTopology RationalSequence :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

/-- Every nonempty open set contains a rational point. -/
theorem exists_not_irrational_mem_of_isOpen {s : Set RationalSequence} (hs : IsOpen s)
    (hne : s.Nonempty) : ∃ x ∈ s, ¬Irrational (toReal x) := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨k, hk⟩ := (isOpen_iff.1 hs x hx).exists
  exact ⟨seq x k, hk, not_irrational_seq x k⟩

/-- The rational points are dense. -/
theorem dense_range_ratCast : Dense (range fun q : ℚ ↦ toReal.symm q) := by
  refine dense_iff_inter_open.2 fun s hs hne ↦ ?_
  obtain ⟨x, hx, hxq⟩ := exists_not_irrational_mem_of_isOpen hs hne
  obtain ⟨q, hq⟩ := not_not.1 hxq
  exact ⟨x, hx, q, hq⟩

/-- The rational sequence topology is separable: the rationals are a countable dense set. -/
instance instSeparableSpace : TopologicalSpace.SeparableSpace RationalSequence :=
  ⟨⟨_, countable_range _, dense_range_ratCast⟩⟩

/-- The rational sequence topology is locally compact: every point has a neighbourhood basis of
compact sets, its basic neighbourhoods. -/
instance instLocallyCompactSpace : LocallyCompactSpace RationalSequence :=
  .of_hasBasis hasBasis_nhds fun x n _ ↦ isCompact_basicNhd x n

/-- Each basic neighbourhood is clopen. -/
theorem isClopen_basicNhd (x : RationalSequence) (n : ℕ) : IsClopen (basicNhd x n) :=
  ⟨(isCompact_basicNhd x n).isClosed, isOpen_basicNhd x n⟩

/-! ### The irrationals -/

/-- The set of irrational points. -/
def irrationals : Set RationalSequence := {x | Irrational (toReal x)}

/-- Membership in `irrationals`. -/
theorem mem_irrationals {x : RationalSequence} : x ∈ irrationals ↔ Irrational (toReal x) :=
  Iff.rfl

/-- A basic neighbourhood of `x` contains no irrational point other than `x`. -/
theorem basicNhd_inter_irrationals_subset (x : RationalSequence) (n : ℕ) :
    basicNhd x n ∩ irrationals ⊆ {x} := by
  rintro y ⟨rfl | ⟨k, -, rfl⟩, hy⟩
  · rfl
  · exact absurd hy (not_irrational_seq x k)

/-- The set of rational points is open. -/
theorem isOpen_compl_irrationals : IsOpen irrationalsᶜ :=
  isOpen_iff.2 fun x hx ↦ .of_forall fun k ↦ by rwa [seq_of_not_irrational hx]

/-- The irrationals form a closed set. -/
theorem isClosed_irrationals : IsClosed irrationals :=
  isOpen_compl_iff.1 isOpen_compl_irrationals

/-- The irrationals form a discrete subspace. -/
theorem isDiscrete_irrationals : IsDiscrete irrationals := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun x hx ↦
    ⟨basicNhd x 0, isOpen_basicNhd x 0, ?_⟩
  exact subset_antisymm (basicNhd_inter_irrationals_subset x 0)
    (singleton_subset_iff.2 ⟨mem_basicNhd_self x 0, hx⟩)

/-- The irrationals, as a subspace, are discrete. -/
instance : DiscreteTopology irrationals := isDiscrete_irrationals.to_subtype

/-- The rational points form a discrete subspace. -/
theorem isDiscrete_compl_irrationals : IsDiscrete irrationalsᶜ :=
  isDiscrete_iff_forall_mem_exists_isOpen.2 fun x hx ↦
    ⟨{x}, isOpen_singleton_of_not_irrational hx, inter_eq_left.2 (singleton_subset_iff.2 hx)⟩

/-- There are only countably many rational points. -/
theorem countable_compl_irrationals : irrationalsᶜ.Countable :=
  (countable_range fun q : ℚ ↦ toReal.symm q).mono fun _ hx ↦ not_not.1 hx

/-- There are continuum many irrationals. -/
theorem cardinal_irrationals : #irrationals = 𝔠 := by
  have hc : #(irrationalsᶜ : Set RationalSequence) < #RationalSequence := by
    rw [show #RationalSequence = 𝔠 from (Cardinal.mk_congr toReal).trans Cardinal.mk_real]
    have := countable_compl_irrationals.to_subtype
    exact Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum
  rw [← compl_compl irrationals, Cardinal.mk_compl_of_infinite _ hc,
    (Cardinal.mk_congr toReal).trans Cardinal.mk_real]

/-- The irrationals are uncountable. -/
theorem not_countable_irrationals : ¬irrationals.Countable := by
  rw [← countable_coe_iff, ← Cardinal.mk_le_aleph0_iff, cardinal_irrationals, not_le]
  exact Cardinal.aleph0_lt_continuum

/-- The irrationals form a closed discrete set of cardinality `𝔠`. -/
theorem isClosed_isDiscrete_cardinal_irrationals :
    IsClosed irrationals ∧ IsDiscrete irrationals ∧ #irrationals = 𝔠 :=
  ⟨isClosed_irrationals, isDiscrete_irrationals, cardinal_irrationals⟩

/-- The rational sequence topology has a closed discrete subset of cardinality `𝔠`: the
irrationals. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set RationalSequence, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨irrationals, isClosed_irrationals, isDiscrete_irrationals, cardinal_irrationals.ge⟩

/-- The rational sequence topology does not have countable extent: the irrationals are an
uncountable set with no accumulation point (they form a closed discrete set). -/
theorem not_countableExtent :
    ¬∀ s : Set RationalSequence, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := fun h ↦
  not_countable_irrationals <|
    countableExtent_iff.1 h _ isClosed_irrationals isDiscrete_irrationals

/-- The rational sequence topology is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace RationalSequence := fun _ ↦
  not_countableExtent countableExtent_of_lindelofSpace

/-- The rational sequence topology is not compact. -/
theorem not_compactSpace : ¬CompactSpace RationalSequence := fun _ ↦
  not_lindelofSpace inferInstance

/-- The rational sequence topology is not countably compact: a countably compact space has
countable extent. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace RationalSequence := fun _ ↦
  not_countableExtent <|
    countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace

/-- The rational sequence topology is not normal: it is separable and has a closed discrete
subset of size continuum. -/
theorem not_normalSpace : ¬NormalSpace RationalSequence :=
  isClosed_irrationals.not_normal_of_continuum_le_mk cardinal_irrationals.ge

/-- The rational sequence topology is totally separated (so totally disconnected): two distinct
points are separated by a clopen set, a basic neighbourhood or a rational singleton. -/
instance instTotallySeparatedSpace : TotallySeparatedSpace RationalSequence := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  by_cases hx : Irrational (toReal x)
  · by_cases hy : Irrational (toReal y)
    · refine ⟨basicNhd x 0, isClopen_basicNhd x 0, mem_basicNhd_self x 0, fun hy' ↦ hxy ?_⟩
      exact (basicNhd_inter_irrationals_subset x 0 ⟨hy', hy⟩).symm
    · exact ⟨{y}ᶜ, ⟨isOpen_singleton_of_not_irrational hy |>.isClosed_compl,
        isClosed_singleton.isOpen_compl⟩, hxy, by simp⟩
  · exact ⟨{x}, ⟨isClosed_singleton, isOpen_singleton_of_not_irrational hx⟩, rfl,
      fun h ↦ hxy h.symm⟩

/-! ### Compact sets and convergence -/

/-- A compact set contains only finitely many irrationals. -/
theorem finite_inter_irrationals_of_isCompact {K : Set RationalSequence} (hK : IsCompact K) :
    (K ∩ irrationals).Finite :=
  (hK.inter_right isClosed_irrationals).finite (isDiscrete_irrationals.mono inter_subset_right)

/-- A compact set is contained in finitely many basic neighbourhoods `basicNhd x 0`. -/
theorem exists_finite_subset_biUnion_basicNhd_of_isCompact {K : Set RationalSequence}
    (hK : IsCompact K) : ∃ A : Set RationalSequence, A.Finite ∧ K ⊆ ⋃ x ∈ A, basicNhd x 0 := by
  set U := ⋃ x ∈ K ∩ irrationals, basicNhd x 0
  have hU : IsOpen U := isOpen_biUnion fun x _ ↦ isOpen_basicNhd x 0
  have hKU : K \ U ⊆ irrationalsᶜ := fun x hx hxi ↦
    hx.2 (mem_biUnion ⟨hx.1, hxi⟩ (mem_basicNhd_self x 0))
  have hfin : (K \ U).Finite := (hK.diff hU).finite (isDiscrete_compl_irrationals.mono hKU)
  refine ⟨K ∩ irrationals ∪ K \ U, (finite_inter_irrationals_of_isCompact hK).union hfin,
    fun x hx ↦ ?_⟩
  by_cases hxU : x ∈ U
  · exact biUnion_mono subset_union_left (fun _ _ ↦ Subset.rfl) hxU
  · exact mem_biUnion (Or.inr ⟨hx, hxU⟩) (mem_basicNhd_self x 0)

/-- A sequence with only finitely many terms in each basic neighbourhood `basicNhd x 0` leaves
every compact set. -/
theorem tendsto_cocompact_of_finite {u : ℕ → RationalSequence}
    (hu : ∀ x, {k | u k ∈ basicNhd x 0}.Finite) : Tendsto u atTop (cocompact RationalSequence) := by
  refine hasBasis_cocompact.tendsto_right_iff.2 fun K hK ↦ ?_
  obtain ⟨A, hA, hKA⟩ := exists_finite_subset_biUnion_basicNhd_of_isCompact hK
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
  refine (hA.biUnion fun x _ ↦ hu x).subset fun k hk ↦ ?_
  simpa using hKA (not_notMem.1 hk)

/-- A sequence lying in `basicNhd x 0`, each of whose values is taken only finitely often,
converges to `x`. -/
theorem tendsto_of_forall_mem_basicNhd {u : ℕ → RationalSequence} {x : RationalSequence}
    (hu : ∀ k, u k ∈ basicNhd x 0) (hfin : ∀ y, {k | u k = y}.Finite) :
    Tendsto u atTop (𝓝 x) := by
  refine (hasBasis_nhds x).tendsto_right_iff.2 fun n _ ↦ ?_
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
  refine ((finite_Iio n).biUnion fun j _ ↦ hfin (seq x j)).subset fun k hk ↦ ?_
  rcases hu k with h | ⟨j, -, hj⟩
  · exact absurd (h ▸ mem_basicNhd_self x n) hk
  · refine mem_biUnion (x := j) (mem_Iio.2 (not_le.1 fun hj' ↦ hk ?_)) hj.symm
    exact hj ▸ seq_mem_basicNhd hj'

end RationalSequence

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace
open scoped Cardinal

/-! ### The rational sequence topology -/

namespace RationalSequence

/-- The rational sequence topology is scattered. A nonempty set with a rational point has that
point isolated in it; a nonempty set of irrational points has each of them isolated in it, since a
basic neighbourhood of an irrational point contains no other irrational point. -/
theorem scatteredSpace : ScatteredSpace RationalSequence := by
  refine scatteredSpace_iff_exists_isolated.2 fun s ⟨x, hx⟩ ↦ ?_
  by_cases hq : ∃ y ∈ s, ¬Irrational (toReal y)
  · obtain ⟨y, hy, hyq⟩ := hq
    exact ⟨y, hy, {y}, (isOpen_singleton_of_not_irrational hyq).mem_nhds rfl,
      inter_subset_left⟩
  · push Not at hq
    exact ⟨x, hx, basicNhd x 0, basicNhd_mem_nhds x 0, fun y hy ↦
      basicNhd_inter_irrationals_subset x 0 ⟨hy.1, hq y hy.2⟩⟩

/-- The integers form a closed set of the rational sequence topology. -/
theorem isClosed_preimage_range_intCast :
    IsClosed (toReal ⁻¹' range ((↑) : ℤ → ℝ)) :=
  Int.isClosedEmbedding_coe_real.isClosed_range.preimage continuous_toReal

/-- The rational sequence topology is not pseudocompact: the integers form an infinite closed set
of isolated points. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace RationalSequence := by
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton ?_
    isClosed_preimage_range_intCast ?_
  · exact (infinite_range_of_injective Int.cast_injective).preimage
      (toReal.surjective.range_eq ▸ subset_univ _)
  · rintro x ⟨n, hn⟩
    exact isOpen_singleton_of_not_irrational (hn ▸ Int.not_irrational n)

/-- The rational sequence topology is not countably paracompact: it is separable, and the
irrationals form a closed discrete subset of cardinality `𝔠`. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace RationalSequence :=
  isClosed_irrationals.not_countablyParacompactSpace_of_continuum_le_mk cardinal_irrationals.ge

end RationalSequence

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.RationalSequenceCompactification
section _Consolidated_002

/-!
# The one-point compactification of the rational sequence topology

In this file we study `OnePoint RationalSequence`, the one-point compactification of the rational
sequence topology `TopologyByExample.RationalSequence`. It is compact (and, the rational sequence
topology being Hausdorff and locally compact, Hausdorff), and we show that it is sequentially
compact but not first countable at the point at infinity.

Both facts rest on one property of the rational sequence topology: a compact set lies in finitely
many basic neighbourhoods `{x} ∪ {seq x k | k}`.

* Sequential compactness. Given a sequence, either some point occurs infinitely often (giving a
  constant subsequence), or some basic neighbourhood `{x} ∪ {seq x k | k}` contains infinitely many
  terms (and those terms, taking each value finitely often, converge to `x`), or every basic
  neighbourhood contains only finitely many terms, and then the sequence leaves every compact set,
  so it converges to `∞`.
* No countable neighbourhood basis at `∞`. Countably many compact sets meet only countably many
  irrationals. For an irrational `y` outside them all, the complement of the compact set
  `{y} ∪ {seq y k | k}` is a neighbourhood of `∞` containing none of the corresponding
  neighbourhoods of `∞`.

## Main statements

* `TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint`: the one-point
  compactification is sequentially compact.
* `TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint`: it is not first
  countable.

## References

* [L. A. Steen and J. A. Seebach, *Counterexamples in Topology*][steen-seebach], Example 65.

## Tags

rational sequence topology, one-point compactification, sequentially compact, first countable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample.RationalSequence

/-- The one-point compactification of the rational sequence topology is sequentially compact. -/
instance instSeqCompactSpaceOnePoint : SeqCompactSpace (OnePoint RationalSequence) := by
  refine ⟨fun v _ ↦ ?_⟩
  -- A point taken infinitely often gives a constant subsequence.
  by_cases hconst : ∃ p, ∃ᶠ k in atTop, v k = p
  · obtain ⟨p, hp⟩ := hconst
    obtain ⟨φ, hφ, hφp⟩ := extraction_of_frequently_atTop hp
    refine ⟨p, mem_univ _, φ, hφ, ?_⟩
    rw [show v ∘ φ = fun _ ↦ p from funext hφp]
    exact tendsto_const_nhds
  push Not at hconst
  have hfin : ∀ p, {k | v k = p}.Finite := fun p ↦ by
    simpa [← Nat.cofinite_eq_atTop, eventually_cofinite] using hconst p
  -- A basic neighbourhood containing infinitely many terms gives a subsequence converging to its
  -- centre.
  by_cases hnbhd : ∃ x, ∃ᶠ k in atTop, v k ∈ ((↑) : RationalSequence → _) '' basicNhd x 0
  · obtain ⟨x, hx⟩ := hnbhd
    obtain ⟨φ, hφ, hφx⟩ := extraction_of_frequently_atTop hx
    choose u hu hvu using hφx
    have hufin : ∀ y, {k | u k = y}.Finite := fun y ↦
      ((hfin y).preimage hφ.injective.injOn).subset fun k hk ↦ by
        change v (φ k) = y
        rw [← hvu]
        exact congrArg _ hk
    refine ⟨x, mem_univ _, φ, hφ, ?_⟩
    have := (continuous_coe.tendsto x).comp (tendsto_of_forall_mem_basicNhd hu hufin)
    rwa [show ((↑) ∘ u : ℕ → OnePoint RationalSequence) = v ∘ φ from funext hvu] at this
  -- Otherwise the sequence leaves every compact set, so it converges to `∞`.
  push Not at hnbhd
  refine ⟨∞, mem_univ _, id, strictMono_id, ?_⟩
  change Tendsto v atTop (𝓝 ∞)
  refine hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
  obtain ⟨A, hA, hKA⟩ := exists_finite_subset_biUnion_basicNhd_of_isCompact hK.2
  filter_upwards [(eventually_all_finite hA).2 fun x _ ↦ hnbhd x] with k hk
  generalize v k = p at hk ⊢
  induction p using OnePoint.rec with
  | infty => exact Or.inr rfl
  | coe y =>
    refine Or.inl ⟨y, fun hy ↦ ?_, rfl⟩
    obtain ⟨x, hxA, hyx⟩ := mem_iUnion₂.1 (hKA hy)
    exact hk x hxA ⟨y, hyx, rfl⟩

/-- The one-point compactification of the rational sequence topology is not first countable: it
has no countable neighbourhood basis at `∞`. -/
theorem not_firstCountableTopology_onePoint :
    ¬FirstCountableTopology (OnePoint RationalSequence) := by
  intro h
  have := h
  obtain ⟨K, hK, hbasis⟩ := (hasBasis_nhds_infty (X := RationalSequence)).exists_antitone_subbasis
  have hc : (⋃ i, K i ∩ irrationals).Countable :=
    countable_iUnion fun i ↦ (finite_inter_irrationals_of_isCompact (hK i).2).countable
  obtain ⟨y, hyI, hyK⟩ : ∃ y ∈ irrationals, y ∉ ⋃ i, K i ∩ irrationals := by
    by_contra! H
    exact not_countable_irrationals (hc.mono H)
  have hmem : (↑) '' (basicNhd y 0)ᶜ ∪ {∞} ∈ 𝓝 (∞ : OnePoint RationalSequence) :=
    hasBasis_nhds_infty.mem_of_mem
      ⟨(isCompact_basicNhd y 0).isClosed, isCompact_basicNhd y 0⟩
  obtain ⟨i, -, hi⟩ := hbasis.toHasBasis.mem_iff.1 hmem
  refine hyK (mem_iUnion.2 ⟨i, ?_, hyI⟩)
  by_contra hyKi
  rcases hi (Or.inl ⟨y, hyKi, rfl⟩) with ⟨z, hz, hzy⟩ | h
  · exact hz (coe_injective hzy ▸ mem_basicNhd_self y 0)
  · exact coe_ne_infty y h

end TopologyByExample.RationalSequence

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SorgenfreyPlane
section _Consolidated_003

/-!
# The Sorgenfrey plane

The Sorgenfrey plane is the product `ℝₗ × ℝₗ` of two copies of the Sorgenfrey line
`TopologyByExample.SorgenfreyLine`. We introduce no new type for it, so results about products
apply to it directly.

We prove that each antidiagonal `{x | x.1 + x.2 = c}` is a closed discrete subset of cardinality
continuum. Hence the plane is neither Lindelöf nor normal, although the line is both.

## Main statements

* `TopologyByExample.SorgenfreyLine.isClosed_antidiagonal`
* `TopologyByExample.SorgenfreyLine.cardinal_antidiagonal`
* `TopologyByExample.SorgenfreyLine.exists_closed_discrete_continuum_le_prod`: the plane has a
  closed discrete subset of cardinality `𝔠`.
* `TopologyByExample.SorgenfreyLine.not_countableExtent_prod`: the plane does not have countable
  extent.
* `TopologyByExample.SorgenfreyLine.not_lindelofSpace_prod`: the plane is not Lindelöf.
* `TopologyByExample.SorgenfreyLine.not_normalSpace_prod`: the plane is not normal.
* `TopologyByExample.SorgenfreyLine.not_separatedNhds_rat_irrational_antidiag`: an explicit pair of
  disjoint closed sets that cannot be separated.

## Provenance

Everything here except `not_countable_antidiagonal`, `exists_closed_discrete_continuum_le_prod`,
`not_countableExtent_prod` and `not_lindelofSpace_prod` is adapted from
Mathlib's `Counterexamples/SorgenfreyLine.lean` by Yury Kudryashov, at the Mathlib commit this
project pins. The changes are the namespace (`Counterexample` became `TopologyByExample`) and the
split into a separate file; `not_separableSpace_antidiagonal` now goes through
`not_countable_antidiagonal`; Mathlib's derivation of non-metrizability and non-second-countability
of the line from `not_normalSpace_prod` is replaced by direct proofs in
`TopologyByExample.Spaces.SorgenfreyLine`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 84.
* R. H. Sorgenfrey, *On the topological product of paracompact spaces*,
  Bull. Amer. Math. Soc. 53 (1947), 631–632.

## Tags

Sorgenfrey plane, Lindelöf, normal space, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace
open scoped Topology Cardinal TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyLine

theorem isClosed_antidiagonal (c : ℝₗ) : IsClosed {x : ℝₗ × ℝₗ | x.1 + x.2 = c} :=
  isClosed_singleton.preimage continuous_add

theorem isClopen_Ici_prod (x : ℝₗ × ℝₗ) : IsClopen (Ici x) :=
  (Ici_prod_eq x).symm ▸ (isClopen_Ici _).prod (isClopen_Ici _)

theorem cardinal_antidiagonal (c : ℝₗ) : #{x : ℝₗ × ℝₗ | x.1 + x.2 = c} = 𝔠 := by
  rw [← Cardinal.mk_real]
  exact Equiv.cardinal_eq ⟨fun x ↦ toReal x.val.1,
    fun x ↦ ⟨(toReal.symm x, c - toReal.symm x), by simp⟩,
    fun ⟨x, hx⟩ ↦ by ext <;> simp [← hx.out], fun x ↦ rfl⟩

/-- An antidiagonal `{(x, y) : ℝₗ × ℝₗ | x + y = c}` is uncountable. -/
theorem not_countable_antidiagonal (c : ℝₗ) : ¬{x : ℝₗ × ℝₗ | x.1 + x.2 = c}.Countable := by
  rw [← countable_coe_iff, ← Cardinal.mk_le_aleph0_iff, cardinal_antidiagonal, not_le]
  exact Cardinal.aleph0_lt_continuum

/-- Any subset of an antidiagonal `{(x, y) : ℝₗ × ℝₗ | x + y = c}` is a closed set. -/
theorem isClosed_of_subset_antidiagonal {s : Set (ℝₗ × ℝₗ)} {c : ℝₗ} (hs : ∀ x ∈ s, x.1 + x.2 = c) :
    IsClosed s := by
  rw [← closure_subset_iff_isClosed]
  rintro ⟨x, y⟩ H
  obtain rfl : x + y = c := by
    change (x, y) ∈ {p : ℝₗ × ℝₗ | p.1 + p.2 = c}
    exact closure_minimal (fun x hx ↦ hs x hx) (isClosed_antidiagonal c) H
  rcases mem_closure_iff.1 H (Ici (x, y)) (isClopen_Ici_prod _).2 self_mem_Ici with
    ⟨⟨x', y'⟩, ⟨hx : x ≤ x', hy : y ≤ y'⟩, H⟩
  convert! H
  · refine hx.antisymm ?_
    rwa [← add_le_add_iff_right, hs _ H, add_le_add_iff_left]
  · refine hy.antisymm ?_
    rwa [← add_le_add_iff_left, hs _ H, add_le_add_iff_right]

open Subtype in
/-- Every antidiagonal `{(x, y) : ℝₗ × ℝₗ | x + y = c}` is discrete in the subspace topology, since
all its subsets are closed. -/
instance instDiscreteTopologyAntidiagonal (c : ℝₗ) :
    DiscreteTopology {x : ℝₗ × ℝₗ | x.1 + x.2 = c} :=
  discreteTopology_iff_forall_isClosed.2 fun C ↦ isClosed_induced_iff.2
    ⟨val '' C, isClosed_of_subset_antidiagonal <| coe_image_subset _ C,
      preimage_image_eq _ val_injective⟩

/-- The Sorgenfrey plane has a closed discrete subset of cardinality `𝔠`: the antidiagonal
through the origin. -/
theorem exists_closed_discrete_continuum_le_prod :
    ∃ s : Set (ℝₗ × ℝₗ), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨_, isClosed_antidiagonal 0, isDiscrete_iff_discreteTopology.2 inferInstance,
    (cardinal_antidiagonal 0).ge⟩

/-- The Sorgenfrey plane `ℝₗ × ℝₗ` does not have countable extent: the antidiagonal is an
uncountable set with no accumulation point (it is closed and discrete). -/
theorem not_countableExtent_prod :
    ¬∀ s : Set (ℝₗ × ℝₗ), ¬s.Countable → ∃ x, AccPt x (𝓟 s) := fun h ↦
  not_countable_antidiagonal 0 <| countableExtent_iff.1 h _ (isClosed_antidiagonal 0)
    (isDiscrete_iff_discreteTopology.2 inferInstance)

/-- The Sorgenfrey plane `ℝₗ × ℝₗ` is not a Lindelöf space: the antidiagonal is a closed,
discrete, uncountable subset. -/
theorem not_lindelofSpace_prod : ¬LindelofSpace (ℝₗ × ℝₗ) := fun _ ↦
  not_countableExtent_prod countableExtent_of_lindelofSpace

/-- The Sorgenfrey plane `ℝₗ × ℝₗ` is not a normal space. -/
theorem not_normalSpace_prod : ¬NormalSpace (ℝₗ × ℝₗ) :=
  (isClosed_antidiagonal 0).not_normal_of_continuum_le_mk (cardinal_antidiagonal _).ge

/-- An antidiagonal is a separable set but is not a separable space. -/
theorem isSeparable_antidiagonal (c : ℝₗ) : IsSeparable {x : ℝₗ × ℝₗ | x.1 + x.2 = c} :=
  .of_separableSpace _

/-- An antidiagonal is a separable set but is not a separable space. -/
theorem not_separableSpace_antidiagonal (c : ℝₗ) :
    ¬SeparableSpace {x : ℝₗ × ℝₗ | x.1 + x.2 = c} := by
  rw [separableSpace_iff_countable]
  exact not_countable_antidiagonal c

theorem nhds_prod_antitone_basis_inv_pnat (x y : ℝₗ) :
    (𝓝 (x, y)).HasAntitoneBasis fun n : ℕ+ => Ico x (x + (n : ℝₗ)⁻¹) ×ˢ Ico y (y + (n : ℝₗ)⁻¹) := by
  rw [nhds_prod_eq]
  exact (nhds_antitone_basis_Ico_inv_pnat x).prod (nhds_antitone_basis_Ico_inv_pnat y)

set_option backward.isDefEq.respectTransparency false in
/-- The sets of rational and irrational points of the antidiagonal `{(x, y) | x + y = 0}` cannot be
separated by open neighborhoods. This implies that `ℝₗ × ℝₗ` is not a normal space. -/
theorem not_separatedNhds_rat_irrational_antidiag :
    ¬SeparatedNhds {x : ℝₗ × ℝₗ | x.1 + x.2 = 0 ∧ ∃ r : ℚ, ↑r = x.1}
    {x : ℝₗ × ℝₗ | x.1 + x.2 = 0 ∧ Irrational (toReal x.1)} := by
  have h₀ : ∀ {n : ℕ+}, 0 < (n : ℝ)⁻¹ := inv_pos.2 (Nat.cast_pos.2 (PNat.pos _))
  have h₀' : ∀ {n : ℕ+} {x : ℝ}, x < x + (n : ℝ)⁻¹ := lt_add_of_pos_right _ h₀
  /- Let `S` be the set of points `(x, y)` on the line `x + y = 0` such that `x` is rational.
    Let `T` be the set of points `(x, y)` on the line `x + y = 0` such that `x` is irrational.
    These sets are closed, see `SorgenfreyLine.isClosed_of_subset_antidiagonal`, and disjoint. -/
  set S := {x : ℝₗ × ℝₗ | x.1 + x.2 = 0 ∧ ∃ r : ℚ, ↑r = x.1}
  set T := {x : ℝₗ × ℝₗ | x.1 + x.2 = 0 ∧ Irrational (toReal x.1)}
  -- Consider disjoint open sets `U ⊇ S` and `V ⊇ T`.
  rintro ⟨U, V, Uo, Vo, SU, TV, UV⟩
  /- For each point `(x, -x) ∈ T`, choose a neighborhood
    `Ico x (x + k⁻¹) ×ˢ Ico (-x) (-x + k⁻¹) ⊆ V`. -/
  have : ∀ x : ℝₗ, Irrational (toReal x) →
      ∃ k : ℕ+, Ico x (x + (k : ℝₗ)⁻¹) ×ˢ Ico (-x) (-x + (k : ℝₗ)⁻¹) ⊆ V := fun x hx ↦ by
    have hV : V ∈ 𝓝 (x, -x) := Vo.mem_nhds (@TV (x, -x) ⟨add_neg_cancel x, hx⟩)
    exact (nhds_prod_antitone_basis_inv_pnat _ _).mem_iff.1 hV
  choose! k hkV using this
  /- Since the set of irrational numbers is a dense Gδ set in the usual topology of `ℝ`, there
    exists `N > 0` such that the set `C N = {x : ℝ | Irrational x ∧ k x = N}` is dense in a nonempty
    interval. In other words, the closure of this set has a nonempty interior. -/
  set C : ℕ+ → Set ℝ := fun n => closure {x | Irrational x ∧ k (toReal.symm x) = n}
  have H : {x : ℝ | Irrational x} ⊆ ⋃ n, C n := fun x hx =>
    mem_iUnion.2 ⟨_, subset_closure ⟨hx, rfl⟩⟩
  have Hd : Dense (⋃ n, interior (C n)) :=
    IsGδ.setOfPred_irrational.dense_iUnion_interior_of_closed dense_irrational
      (fun _ => isClosed_closure) H
  obtain ⟨N, hN⟩ : ∃ n : ℕ+, (interior <| C n).Nonempty := nonempty_iUnion.mp Hd.nonempty
  /- Choose a rational number `r` in the interior of the closure of `C N`, then choose `n ≥ N > 0`
    such that `Ico r (r + n⁻¹) × Ico (-r) (-r + n⁻¹) ⊆ U`. -/
  rcases Rat.denseRange_cast.exists_mem_open isOpen_interior hN with ⟨r, hr⟩
  have hrU : ((r, -r) : ℝₗ × ℝₗ) ∈ U := @SU (r, -r) ⟨add_neg_cancel _, r, rfl⟩
  obtain ⟨n, hnN, hn⟩ :
      ∃ n, N ≤ n ∧ Ico (r : ℝₗ) (r + (n : ℝₗ)⁻¹) ×ˢ Ico (-r : ℝₗ) (-r + (n : ℝₗ)⁻¹) ⊆ U :=
    ((nhds_prod_antitone_basis_inv_pnat _ _).hasBasis_ge N).mem_iff.1 (Uo.mem_nhds hrU)
  /- Finally, choose `x ∈ Ioo (r : ℝ) (r + n⁻¹) ∩ C N`. Then `(x, -r)` belongs both to `U` and `V`,
    so they are not disjoint. This contradiction completes the proof. -/
  obtain ⟨x, hxn, hx_irr, rfl⟩ :
      ∃ x : ℝ, x ∈ Ioo (r : ℝ) (r + (n : ℝ)⁻¹) ∧ Irrational x ∧ k (toReal.symm x) = N := by
    have : (r : ℝ) ∈ closure (Ioo (r : ℝ) (r + (n : ℝ)⁻¹)) := by
      rw [closure_Ioo h₀'.ne, left_mem_Icc]
      exact h₀'.le
    rcases mem_closure_iff_nhds.1 this _ (mem_interior_iff_mem_nhds.1 hr) with ⟨x', hx', hx'ε⟩
    exact mem_closure_iff.1 hx' _ isOpen_Ioo hx'ε
  refine UV.le_bot (?_ : (toReal.symm x, -(r : ℝₗ)) ∈ _)
  refine ⟨hn ⟨?_, ?_⟩, hkV (toReal.symm x) hx_irr ⟨?_, ?_⟩⟩
  · exact Ioo_subset_Ico_self hxn
  · exact left_mem_Ico.2 h₀'
  · exact left_mem_Ico.2 h₀'
  · refine (nhds_antitone_basis_Ico_inv_pnat (-x)).antitone hnN ⟨neg_le_neg hxn.1.le, ?_⟩
    simp only [add_neg_lt_iff_le_add', lt_neg_add_iff_add_lt]
    exact hxn.2

end TopologyByExample.SorgenfreyLine

namespace TopologyByExample

open Set Filter Topology TopologicalSpace
open scoped Cardinal

/-! ### Category and countable paracompactness -/

namespace SorgenfreyLine

open scoped SorgenfreyLine

/-- The Sorgenfrey plane is a Baire space: every nonempty open set contains a half-open box
`[a, a') × [b, b')`, hence the preimage of the usual open box `(a, a') × (b, b')`. -/
theorem baireSpace_prod : BaireSpace (ℝₗ × ℝₗ) := by
  refine baireSpace_of_continuous_of_surjective
    (f := Prod.map toReal toReal) (continuous_toReal.prodMap continuous_toReal)
    (toReal.surjective.prodMap toReal.surjective) fun U hU ⟨⟨a, b⟩, hab⟩ ↦ ?_
  obtain ⟨⟨a', b'⟩, ⟨ha, hb⟩, hU'⟩ :=
    ((nhds_basis_Ico a).prod_nhds (nhds_basis_Ico b)).mem_iff.1 (hU.mem_nhds hab)
  refine ⟨Ioo (toReal a) (toReal a') ×ˢ Ioo (toReal b) (toReal b'),
    isOpen_Ioo.prod isOpen_Ioo, (nonempty_Ioo.2 (toReal_lt_toReal.2 ha)).prod
      (nonempty_Ioo.2 (toReal_lt_toReal.2 hb)), fun ⟨z, w⟩ hz ↦ hU' ?_⟩
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := hz
  exact ⟨⟨(toReal_lt_toReal.1 h1).le, toReal_lt_toReal.1 h2⟩,
    (toReal_lt_toReal.1 h3).le, toReal_lt_toReal.1 h4⟩

/-- The Sorgenfrey plane is of second category in itself. -/
theorem not_isMeagre_univ_prod : ¬IsMeagre (Set.univ : Set (ℝₗ × ℝₗ)) :=
  haveI := baireSpace_prod
  not_isMeagre_univ_of_baireSpace

/-- The Sorgenfrey plane is not countably paracompact: it is separable, and the antidiagonal
`x + y = 0` is a closed discrete subset of cardinality `𝔠`. -/
theorem not_countablyParacompactSpace_prod : ¬CountablyParacompactSpace (ℝₗ × ℝₗ) :=
  (isClosed_antidiagonal 0).not_countablyParacompactSpace_of_continuum_le_mk
    (cardinal_antidiagonal 0).ge

end SorgenfreyLine

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.UltraLine
section _Consolidated_004

/-!
# The real line with the topology of a free ultrafilter on the naturals

Let `F` be the image on `ℝ` of a free ultrafilter on `ℕ`, and give `ℝ` the topology whose open sets
are the members of `F` and the empty set.

* The dense sets are exactly the members of `F`; the natural numbers form a countable one.
* Let `D` and `E` be countable dense sets. Their intersection lies in `F`; remove from it an
  infinite set outside `F` to get `C ∈ F`. The sets `D \ C` and `E \ C` are countably infinite, so
  some bijection of `ℝ` fixes `C` pointwise and carries `D` onto `E` (the complement of a countable
  set of reals is as large as `ℝ`). A bijection fixing a member of `F` pointwise preserves `F`,
  so it is a homeomorphism.
* No well-ordered subset of `ℕ` converges to `-1`. Such a subset would have no largest element, so
  it would contain a strictly increasing cofinal sequence `v`; the union of the intervals
  `[v (2 n), v (2 n + 1))` and its complement in the subset are both cofinal, yet one of their
  images lies outside `F`, so its complement is a neighbourhood of `-1` that the subset does not
  eventually enter.

The space is separable and countable dense homogeneous but not radial. The declarations are in
the namespace `TopologyByExample.UltraLine`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample

/-- The real line with the ultrafilter topology of the image of a free ultrafilter on `ℕ`. -/
def UltraLine : Type := ℝ

namespace UltraLine

/-- The natural numbers inside the space. -/
def incl (n : ℕ) : UltraLine := (n : ℝ)

theorem incl_injective : Function.Injective incl := fun _ _ h ↦ Nat.cast_injective (R := ℝ) h

/-- The ultrafilter defining the topology. -/
def F : Ultrafilter UltraLine := (hyperfilter ℕ).map incl

theorem notMem_F_of_finite {s : Set UltraLine} (hs : s.Finite) : s ∉ F := fun h ↦
  notMem_hyperfilter_of_finite (hs.preimage incl_injective.injOn) h

theorem range_mem_F : range incl ∈ F := by
  change incl ⁻¹' range incl ∈ hyperfilter ℕ
  rw [preimage_range]
  exact univ_mem

/-- The open sets are the members of `F` and the empty set. -/
instance : TopologicalSpace UltraLine where
  IsOpen s := s ∈ F ∨ s = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter s t hs ht := by
    rcases hs with hs | rfl
    · rcases ht with ht | rfl
      · exact Or.inl (inter_mem hs ht)
      · exact Or.inr (inter_empty s)
    · exact Or.inr (empty_inter t)
  isOpen_sUnion S hS := by
    by_cases h : ∃ s ∈ S, s ∈ F
    · obtain ⟨s, hsS, hs⟩ := h
      exact Or.inl (mem_of_superset hs (subset_sUnion_of_mem hsS))
    · push Not at h
      refine Or.inr (sUnion_eq_empty.2 fun s hs ↦ ?_)
      exact (hS s hs).resolve_left (h s hs)

theorem isOpen_iff {s : Set UltraLine} : IsOpen s ↔ s ∈ F ∨ s = ∅ := Iff.rfl

theorem mem_F_of_dense {D : Set UltraLine} (hD : Dense D) : D ∈ F := by
  by_contra h
  rw [← Ultrafilter.compl_mem_iff_notMem] at h
  obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty Dᶜ (Or.inl h) (F.nonempty_of_mem h)
  exact hx hxD

theorem dense_of_mem_F {D : Set UltraLine} (hD : D ∈ F) : Dense D := by
  rw [dense_iff_inter_open]
  intro U hU hne
  rcases hU with hU | rfl
  · exact F.nonempty_of_mem (inter_mem hU hD)
  · exact (not_nonempty_empty hne).elim

theorem separableSpace : TopologicalSpace.SeparableSpace UltraLine :=
  ⟨⟨range incl, countable_range incl, dense_of_mem_F range_mem_F⟩⟩

/-- A bijection fixing a member of `F` pointwise is continuous. -/
theorem continuous_of_fix {g : UltraLine → UltraLine} {C : Set UltraLine} (hC : C ∈ F)
    (hg : ∀ x ∈ C, g x = x) : Continuous g := by
  refine ⟨fun U hU ↦ ?_⟩
  rcases hU with hU | rfl
  · refine Or.inl (mem_of_superset (inter_mem hU hC) fun x hx ↦ ?_)
    change g x ∈ U
    rw [hg x hx.2]
    exact hx.1
  · exact Or.inr (preimage_empty)

theorem mk_eq : #UltraLine = 𝔠 := Cardinal.mk_real

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UltraLine := by
  classical
  refine ⟨fun D E hD hDd hE hEd ↦ ?_⟩
  have hDF := mem_F_of_dense hDd
  have hEF := mem_F_of_dense hEd
  have hG : D ∩ E ∈ F := inter_mem hDF hEF
  have hGinf : (D ∩ E).Infinite := fun h ↦ notMem_F_of_finite h hG
  obtain ⟨C₂, hC₂G, hC₂inf, hC₂F⟩ := exists_infinite_subset_notMem hGinf F
  set C := (D ∩ E) \ C₂ with hCdef
  have hCF : C ∈ F := inter_mem hG (Ultrafilter.compl_mem_iff_notMem.2 hC₂F)
  have hCD : C ⊆ D := fun x hx ↦ hx.1.1
  have hCE : C ⊆ E := fun x hx ↦ hx.1.2
  set P := D \ C
  set Q := E \ C
  have hPinf : P.Infinite := hC₂inf.mono fun x hx ↦ ⟨(hC₂G hx).1, fun h ↦ h.2 hx⟩
  have hQinf : Q.Infinite := hC₂inf.mono fun x hx ↦ ⟨(hC₂G hx).2, fun h ↦ h.2 hx⟩
  have : Countable P := (hD.mono sdiff_subset).to_subtype
  have : Countable Q := (hE.mono sdiff_subset).to_subtype
  have : Infinite P := hPinf.to_subtype
  have : Infinite Q := hQinf.to_subtype
  obtain ⟨e⟩ : Nonempty (P ≃ Q) := nonempty_equiv_of_countable
  let f : D → UltraLine := fun x ↦ if hx : x.val ∈ P then (e ⟨x.val, hx⟩).val else x.val
  have hfP (x : D) (hx : x.val ∈ P) : f x = (e ⟨x.val, hx⟩).val := by
    simp only [f, hx, ↓reduceDIte]
  have hfC (x : D) (hx : x.val ∉ P) : f x = x.val := by
    simp only [f, hx, ↓reduceDIte]
  have hxC (x : D) (hx : x.val ∉ P) : x.val ∈ C := by
    by_contra h
    exact hx ⟨x.property, h⟩
  have hfinj : Function.Injective f := by
    intro x y hxy
    by_cases hx : x.val ∈ P <;> by_cases hy : y.val ∈ P
    · rw [hfP x hx, hfP y hy] at hxy
      have := e.injective (Subtype.ext hxy)
      exact Subtype.ext (Subtype.mk.inj this)
    · rw [hfP x hx, hfC y hy] at hxy
      exact ((e ⟨x.val, hx⟩).property.2 (hxy ▸ hxC y hy)).elim
    · rw [hfC x hx, hfP y hy] at hxy
      exact ((e ⟨y.val, hy⟩).property.2 (hxy ▸ hxC x hx)).elim
    · rw [hfC x hx, hfC y hy] at hxy
      exact Subtype.ext hxy
  have hlt : #D < #UltraLine := by
    rw [mk_eq]
    exact (mk_le_aleph0_iff.2 hD.to_subtype).trans_lt aleph0_lt_continuum
  obtain ⟨g, hg⟩ := extend_function_of_lt ⟨f, hfinj⟩ hlt ⟨Equiv.refl _⟩
  have hgf (x : D) : g x = f x := hg x
  have hgC (x : UltraLine) (hx : x ∈ C) : g x = x := by
    have hxP : (⟨x, hCD hx⟩ : D).val ∉ P := fun h ↦ h.2 hx
    rw [show x = (⟨x, hCD hx⟩ : D).val from rfl, hgf, hfC _ hxP]
  have hgC' (x : UltraLine) (hx : x ∈ C) : g.symm x = x := by
    rw [Equiv.symm_apply_eq]
    exact (hgC x hx).symm
  let h : UltraLine ≃ₜ UltraLine :=
    { toEquiv := g
      continuous_toFun := continuous_of_fix hCF hgC
      continuous_invFun := continuous_of_fix hCF hgC' }
  refine ⟨h, ?_⟩
  change g '' D = E
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    rw [show x = (⟨x, hx⟩ : D).val from rfl, hgf]
    by_cases hxP : (⟨x, hx⟩ : D).val ∈ P
    · rw [hfP _ hxP]
      exact (e ⟨x, hxP⟩).property.1
    · rw [hfC _ hxP]
      exact hCE (hxC _ hxP)
  · intro hy
    by_cases hyC : y ∈ C
    · exact ⟨y, hCD hyC, hgC y hyC⟩
    · let p := e.symm ⟨y, hy, hyC⟩
      refine ⟨p.val, p.property.1, ?_⟩
      rw [show p.val = (⟨p.val, p.property.1⟩ : D).val from rfl, hgf, hfP _ p.property]
      simp [p]

theorem not_radialSpace : ¬ RadialSpace UltraLine := by
  intro hR
  set x : UltraLine := ((-1 : ℝ) : UltraLine)
  have hx : x ∉ range incl := by
    rintro ⟨n, hn⟩
    have : ((n : ℝ)) = -1 := hn
    linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]
  have hcl : x ∈ closure (range incl) := by
    rw [(dense_of_mem_F range_mem_F).closure_eq]
    exact mem_univ x
  obtain ⟨S, hne, hlin, hwf, hSA, hT⟩ := hR.out _ x hcl
  have hev (N : Set UltraLine) (hN : N ∈ F) : ∀ᶠ s in (atTop : Filter S), s.val ∈ N := by
    have hopen : IsOpen (insert x N) := Or.inl (mem_of_superset hN (subset_insert x N))
    filter_upwards [hT (hopen.mem_nhds (mem_insert x N))] with s hs
    rcases hs with hs | hs
    · exact (hx (hs ▸ hSA s.property)).elim
    · exact hs
  have : Countable S := ((countable_range incl).mono hSA).to_subtype
  have hnomax : NoMaxOrder S := by
    by_contra hmax
    rw [noMaxOrder_iff] at hmax
    push Not at hmax
    obtain ⟨m, hm⟩ := hmax
    have h1 := hev {m.val}ᶜ (Ultrafilter.compl_mem_iff_notMem.2
      (notMem_F_of_finite (finite_singleton _)))
    obtain ⟨s, hs1, hs2⟩ := (h1.and (eventually_ge_atTop m)).exists
    exact hs1 (by rw [le_antisymm (hm hs2) hs2]; exact mem_singleton _)
  obtain ⟨B, hB, hBc⟩ := not_ultra_atTop (S := S)
  rcases F.mem_or_compl_mem (Subtype.val '' B) with h | h
  · refine hB ?_
    filter_upwards [hev _ h] with s hs
    obtain ⟨t, ht, hts⟩ := hs
    exact Subtype.ext hts ▸ ht
  · refine hBc ?_
    filter_upwards [hev _ h] with s hs hsB
    exact hs ⟨s, hsB, rfl⟩

end UltraLine

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.UnitIntervalUpperENat
section _Consolidated_005

/-!
# An arc-connected space with the fixed-point property that is not a $d$-space

Let `P = ℕ∞` with the topology whose open sets are the upper sets, and `X = [0, 1] × P`.

* `X` is not a $d$-space: the directed set `{(0, n) : n ∈ ℕ}` lies in the closed set
  `[0, 1] × ℕ`, and no point of that closed set is an upper bound of it.
* `X` has the fixed-point property. Since `(s, ⊤)` specialises to every `(s, q)` and continuous
  maps preserve specialisation, a self-map `g` sends each fibre `{s} × P` into a single fibre
  `{h s} × P`, where `h s` is the first coordinate of `g (s, ⊤)`. The map `h` is a continuous
  self-map of `[0, 1]`, so it has a fixed point `s₀`, and `g` restricts to a monotone self-map
  of the complete lattice `{s₀} × P`, which has a fixed point by the Knaster–Tarski theorem.
* `X` is arc connected. A step function `[0, 1] → P` which is `p` up to some point and `q ≥ p`
  afterwards is continuous. For points `(s, p), (t, q)` with `p ≤ q` and `s ≠ t`, pair a segment
  from `s` to `t` with the step `p, q, q, …`; if `s = t` and `p < q`, go from `(s, p)` to
  `(s', p)` along a segment, and come back from `(s', p)` to `(s, q)` along the reversed segment
  labelled by the step function.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.UnitIntervalUpperENat

/-- The extended natural numbers, to be given the upper-set topology. -/
def P : Type := ℕ∞

/-- The order on `P`. -/
noncomputable instance : CompleteLinearOrder P := inferInstanceAs (CompleteLinearOrder ℕ∞)

/-- The upper-set topology on `P`. -/
noncomputable instance : TopologicalSpace P := Topology.upperSet P

/-- The topology on `P` is the upper-set topology. -/
instance : Topology.IsUpperSet P := ⟨rfl⟩

/-- A natural number as an element of `P`. -/
noncomputable def nat (n : ℕ) : P := (n : ℕ∞)

/-- The space `[0, 1] × P`. -/
abbrev X := I × P

/-- The specialisation order of `X`. -/
theorem specializes_iff {x y : X} : x ⤳ y ↔ x.1 = y.1 ∧ y.2 ≤ x.2 := by
  have h1 : x.1 ⤳ y.1 ↔ x.1 = y.1 := specializes_iff_eq
  have h2 : x.2 ⤳ y.2 ↔ y.2 ≤ x.2 := Topology.IsUpperSet.specializes_iff_le
  rw [specializes_prod, h1, h2]

/-! ### Not a $d$-space -/

/-- `X` is not a $d$-space. -/
theorem not_dSpace : ¬ DSpace X := by
  intro h
  let D : Set X := range fun n : ℕ => ((0 : I), nat n)
  have hdir : DirectedOn SpecLE D := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    refine ⟨((0 : I), nat (max m n)), ⟨max m n, rfl⟩, ?_, ?_⟩ <;>
      refine specLE_iff_specializes.2 (specializes_iff.2 ⟨rfl, ?_⟩)
    · exact (Nat.cast_le (α := ℕ∞)).2 (le_max_left m n)
    · exact (Nat.cast_le (α := ℕ∞)).2 (le_max_right m n)
  obtain ⟨s, hs, hsc⟩ := h.exists_lub_and_mem_closure D ⟨_, 0, rfl⟩ hdir
  have hC : IsClosed {x : X | x.2 < ⊤} :=
    (Topology.IsUpperSet.isClosed_iff_isLower.2 (IsLowerSet.Iio (⊤ : P))).preimage continuous_snd
  have hDC : D ⊆ {x : X | x.2 < ⊤} := by
    rintro _ ⟨n, rfl⟩
    exact ENat.natCast_lt_top n
  have hs2 : s.2 < ⊤ := hC.closure_subset_iff.2 hDC hsc
  obtain ⟨k, hk⟩ := ENat.ne_top_iff_exists.1 hs2.ne
  have hle := (specializes_iff.1 (specLE_iff_specializes.1 (hs.1 _ ⟨k + 1, rfl⟩))).2
  change ((k + 1 : ℕ) : ℕ∞) ≤ s.2 at hle
  rw [← hk, Nat.cast_le] at hle
  omega

/-! ### The fixed-point property -/

/-- `X` has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty X := by
  refine ⟨fun g hg => ?_⟩
  let h : I → I := fun s => (g (s, ⊤)).1
  have hh : Continuous h := continuous_fst.comp (hg.comp (continuous_id.prodMk continuous_const))
  have hfib : ∀ s q, (g (s, q)).1 = h s := fun s q =>
    ((specializes_iff.1 ((specializes_iff.2 ⟨rfl, le_top⟩ : ((s, ⊤) : X) ⤳ (s, q)).map hg)).1).symm
  obtain ⟨s₀, -, hs₀⟩ := exists_mem_Icc_isFixedPt (f := h) hh.continuousOn
    (zero_le_one : (0 : I) ≤ 1) bot_le le_top
  let m : P →o P := ⟨fun q => (g (s₀, q)).2, fun q q' hqq' =>
    (specializes_iff.1 ((specializes_iff.2 ⟨rfl, hqq'⟩ : ((s₀, q') : X) ⤳ (s₀, q)).map hg)).2⟩
  refine ⟨(s₀, OrderHom.lfp m), Prod.ext ?_ (OrderHom.map_lfp m)⟩
  exact (hfib s₀ _).trans hs₀

/-! ### Arc connectedness -/

/-- The step function which is `p` up to `c` and `q` afterwards. -/
noncomputable def step (p q : P) (c : I) (u : I) : P := if u ≤ c then p else q

/-- For `p ≤ q`, the step function is continuous. -/
theorem continuous_step {p q : P} (hpq : p ≤ q) (c : I) : Continuous (step p q c) := by
  refine continuous_def.2 fun U hU => ?_
  rw [Topology.IsUpperSet.isOpen_iff_isUpperSet] at hU
  refine isOpen_iff_forall_mem_open.2 fun u hu => ?_
  by_cases huc : u ≤ c
  · have hp : p ∈ U := by simpa [step, huc] using hu
    refine ⟨univ, fun v _ => ?_, isOpen_univ, mem_univ _⟩
    by_cases hvc : v ≤ c
    · simpa [step, hvc] using hp
    · simpa [step, hvc] using hU hpq hp
  · have hq : q ∈ U := by simpa [step, huc] using hu
    refine ⟨{v | c < v}, fun v hv => ?_, isOpen_lt continuous_const continuous_id, not_le.1 huc⟩
    simpa [step, not_le.2 (show c < v from hv)] using hq

/-- An injective path between two points of `[0, 1]`. -/
theorem exists_injective_path_I {s t : I} (hst : s ≠ t) :
    ∃ α : Path s t, Function.Injective α :=
  arcJoined_of_segment_subset ((convex_Icc (0 : ℝ) 1).segment_subset s.property t.property) hst

/-- The path `u ↦ (α u, step p q 0 u)`. -/
noncomputable def labelled {s t : I} (α : Path s t) {p q : P} (hpq : p ≤ q) :
    Path ((s, p) : X) (t, q) where
  toFun u := (α u, step p q 0 u)
  continuous_toFun := α.continuous.prodMk (continuous_step hpq 0)
  source' := by simp [step]
  target' := by simp [step]

/-- A labelled path along an injective path is injective. -/
theorem injective_labelled {s t : I} {α : Path s t} (hα : Function.Injective α) {p q : P}
    (hpq : p ≤ q) : Function.Injective (labelled α hpq) :=
  fun _ _ huv => hα (congrArg Prod.fst huv)

/-- Points `x, y` with `x.2 ≤ y.2` are joined by an arc. -/
theorem arcJoined_of_le {x y : X} (hxy : x.2 ≤ y.2) : ArcJoined x y := by
  intro hne
  obtain ⟨s, p⟩ := x
  obtain ⟨t, q⟩ := y
  by_cases hst : s = t
  · subst hst
    have hpq : p ≠ q := fun h => hne (by rw [h])
    let s' : I := if s = 0 then 1 else 0
    have hs' : s ≠ s' := by
      by_cases h0 : s = 0
      · simp only [s', h0, ite_true]
        exact zero_ne_one
      · simp [s', h0]
    obtain ⟨α, hα⟩ := exists_injective_path_I hs'
    let β : Path ((s, p) : X) (s', p) := labelled α (le_refl p)
    let γ : Path ((s', p) : X) (s, q) := labelled α.symm hxy
    refine ⟨β.trans γ, injective_path_trans β γ (injective_labelled hα _)
      (injective_labelled (fun u v h => unitInterval.symm_bijective.injective (hα h)) _) ?_⟩
    intro u v huv
    have h1 : α u = α.symm v := congrArg Prod.fst huv
    have h2 : step p p 0 u = step p q 0 v := congrArg Prod.snd huv
    rw [show step p p 0 u = p by simp [step]] at h2
    have hv : v = 0 := by
      by_contra hv0
      have : ¬ v ≤ 0 := fun h => hv0 (le_antisymm h bot_le)
      exact hpq (by simpa [step, this] using h2)
    subst hv
    rw [α.symm.source] at h1
    exact ⟨hα (h1.trans α.target.symm), rfl⟩
  · obtain ⟨α, hα⟩ := exists_injective_path_I hst
    exact ⟨labelled α hxy, injective_labelled hα hxy⟩

/-- `X` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hne => ?_⟩
  rcases le_total x.2 y.2 with h | h
  · exact arcJoined_of_le h hne
  · exact (arcJoined_of_le h).symm hne

end TopologyByExample.UnitIntervalUpperENat

end

end _Consolidated_005
