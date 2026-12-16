/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Nat.Nth
import Mathlib.Order.Filter.Curry
public import Mathlib.Order.Filter.Finite
import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Order.Interval.Set.Nat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness.Bundle01
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.RealAndMetric.Bundle05`

Consolidated from 20 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.AppertSpace
section _Consolidated_001

/-!
# Appert space

A set `s ⊆ ℕ` has *density zero* (`TopologyByExample.IsDensityZero`) if the proportion of the
numbers below `n` that lie in `s` tends to `0`. The sets whose complement has density zero form a
filter (`TopologyByExample.densityOneFilter`).

Appert space (`TopologyByExample.Appert`) is `ℕ` with every positive number isolated and with
neighbourhoods of `0` the sets containing `0` whose complement has density zero: its topology is
`nhdsAdjoint 0 densityOneFilter`. It is usually described on the positive integers, with `1` as the
special point; the shift `n ↦ n + 1` is a homeomorphism between the two descriptions.

## Main definitions

* `TopologyByExample.countBelow`, `TopologyByExample.IsDensityZero`,
  `TopologyByExample.densityOneFilter`.
* `TopologyByExample.Appert`: Appert space, a type synonym for `ℕ`, with `Appert.ofNat` and the
  special point `Appert.point`.

## Main results

* `TopologyByExample.IsDensityZero.mono`, `.union`, `.of_finite`, `.image_of_le`: closure
  properties of the sets of density zero; `TopologyByExample.IsDensityZero.not_compl`: a set and
  its complement do not both have density zero.
* `TopologyByExample.IsDensityZero.exists_infinite_subset`: every infinite set has an infinite
  subset of density zero.
* `TopologyByExample.Appert.almostDiscreteSpace`, `TopologyByExample.Appert.totallySeparatedSpace`,
  `TopologyByExample.Appert.anticompactSpace`,
  `TopologyByExample.Appert.not_extremallyDisconnected`.

## References

* [L. A. Steen and J. A. Seebach, *Counterexamples in Topology*][steen-seebach], Example 98.

## Tags

Appert space, natural density, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-! ### Sets of density zero -/

/-- The number of elements of `s` that are less than `n`. -/
noncomputable def countBelow (s : Set ℕ) (n : ℕ) : ℕ := (s ∩ Iio n).ncard

/-- A set `s ⊆ ℕ` has density zero if the proportion `countBelow s n / n` of the numbers below `n`
that lie in `s` tends to `0`. -/
def IsDensityZero (s : Set ℕ) : Prop :=
  Tendsto (fun n : ℕ ↦ (countBelow s n : ℝ) / n) atTop (𝓝 0)

variable {s t : Set ℕ}

/-- The count is monotone in the set. -/
theorem countBelow_mono (h : s ⊆ t) (n : ℕ) : countBelow s n ≤ countBelow t n :=
  ncard_le_ncard (inter_subset_inter_left _ h) ((finite_Iio n).inter_of_right t)

/-- The count of a union is at most the sum of the counts. -/
theorem countBelow_union_le (s t : Set ℕ) (n : ℕ) :
    countBelow (s ∪ t) n ≤ countBelow s n + countBelow t n := by
  unfold countBelow
  rw [union_inter_distrib_right]
  exact ncard_union_le _ _

/-- The counts of a set and of its complement below `n` add up to `n`. -/
theorem countBelow_add_countBelow_compl (s : Set ℕ) (n : ℕ) :
    countBelow s n + countBelow sᶜ n = n := by
  have := ncard_inter_add_ncard_sdiff_eq_ncard (Iio n) s (finite_Iio n)
  rwa [sdiff_eq, ncard_Iio_nat, inter_comm (Iio n) s, inter_comm (Iio n) sᶜ] at this

/-- The count of a finite set is at most its cardinality. -/
theorem countBelow_le_ncard (hs : s.Finite) (n : ℕ) : countBelow s n ≤ s.ncard :=
  ncard_le_ncard inter_subset_left hs

/-- A comparison of counts gives a comparison of proportions. -/
theorem countBelow_div_le {f : ℕ → ℝ} (h : ∀ n, (countBelow s n : ℝ) ≤ f n) (n : ℕ) :
    (countBelow s n : ℝ) / n ≤ f n / n :=
  div_le_div_of_nonneg_right (h n) (Nat.cast_nonneg _)

namespace IsDensityZero

/-- A subset of a set of density zero has density zero. -/
theorem mono (ht : IsDensityZero t) (h : s ⊆ t) : IsDensityZero s :=
  squeeze_zero (fun _ ↦ by positivity)
    (countBelow_div_le fun n ↦ by exact_mod_cast countBelow_mono h n) ht

/-- The union of two sets of density zero has density zero. -/
theorem union (hs : IsDensityZero s) (ht : IsDensityZero t) : IsDensityZero (s ∪ t) := by
  refine squeeze_zero (fun _ ↦ by positivity) (fun n ↦ ?_) (by simpa using hs.add ht)
  rw [← add_div]
  exact div_le_div_of_nonneg_right (by exact_mod_cast countBelow_union_le s t n)
    (Nat.cast_nonneg _)

/-- A finite set has density zero. -/
theorem of_finite (hs : s.Finite) : IsDensityZero s :=
  squeeze_zero (fun _ ↦ by positivity)
    (countBelow_div_le fun n ↦ by exact_mod_cast countBelow_le_ncard hs n)
    (tendsto_const_div_atTop_nhds_zero_nat (s.ncard : ℝ))

/-- A set and its complement do not both have density zero: the two proportions add up to `1`. -/
theorem not_compl (hs : IsDensityZero s) : ¬IsDensityZero sᶜ := fun hc ↦ by
  have h := hs.add hc
  rw [add_zero] at h
  have h1 : Tendsto (fun n : ℕ ↦ (countBelow s n : ℝ) / n + (countBelow sᶜ n : ℝ) / n) atTop
      (𝓝 1) := by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with n hn
    rw [← add_div, ← Nat.cast_add, countBelow_add_countBelow_compl,
      div_self (Nat.cast_ne_zero.2 (by omega))]
  exact zero_ne_one (tendsto_nhds_unique h h1)

/-- The whole of `ℕ` does not have density zero. -/
theorem not_univ : ¬IsDensityZero univ := fun h ↦
  (of_finite finite_empty).not_compl (by rwa [compl_empty])

/-- If `e k ≥ k` for every `k`, the image under `e` of a set of density zero has density zero. -/
theorem image_of_le (hs : IsDensityZero s) {e : ℕ → ℕ} (he : ∀ k, k ≤ e k) :
    IsDensityZero (e '' s) := by
  refine squeeze_zero (fun _ ↦ by positivity) (countBelow_div_le fun n ↦ ?_) hs
  have hsub : e '' s ∩ Iio n ⊆ e '' (s ∩ Iio n) := by
    rintro _ ⟨⟨k, hk, rfl⟩, hkn⟩
    exact ⟨k, ⟨hk, lt_of_le_of_lt (he k) hkn⟩, rfl⟩
  exact_mod_cast (ncard_le_ncard hsub (((finite_Iio n).inter_of_right s).image e)).trans
    (ncard_image_le ((finite_Iio n).inter_of_right s))

/-- The set of squares has density zero: fewer than `√n + 1` squares lie below `n`. -/
theorem range_mul_self : IsDensityZero (range fun k : ℕ ↦ k * k) := by
  have hcount (n : ℕ) : (countBelow (range fun k : ℕ ↦ k * k) n : ℝ) ≤ √(n : ℝ) + 1 := by
    have hsub : (range fun k : ℕ ↦ k * k) ∩ Iio n ⊆ (fun k ↦ k * k) '' Iio (Nat.sqrt n + 1) := by
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      exact ⟨k, Nat.lt_succ_of_le (Nat.le_sqrt.2 (le_of_lt hk)), rfl⟩
    have h1 : countBelow (range fun k : ℕ ↦ k * k) n ≤ Nat.sqrt n + 1 :=
      (ncard_le_ncard hsub ((finite_Iio _).image _)).trans
        ((ncard_image_le (finite_Iio _)).trans (ncard_Iio_nat _).le)
    calc (countBelow (range fun k : ℕ ↦ k * k) n : ℝ) ≤ (Nat.sqrt n : ℝ) + 1 := by
          exact_mod_cast h1
      _ ≤ √(n : ℝ) + 1 := by gcongr; exact Real.nat_sqrt_le_real_sqrt
  have hlim : Tendsto (fun n : ℕ ↦ (√(n : ℝ))⁻¹ + 1 / (n : ℝ)) atTop (𝓝 0) := by
    simpa using (tendsto_inv_atTop_zero.comp
      (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop)).add
      (tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ))
  refine squeeze_zero (fun _ ↦ by positivity) (fun n ↦ ?_) hlim
  calc (countBelow (range fun k : ℕ ↦ k * k) n : ℝ) / n ≤ (√(n : ℝ) + 1) / n :=
        countBelow_div_le hcount n
    _ = (√(n : ℝ))⁻¹ + 1 / n := by rw [add_div, Real.sqrt_div_self', one_div]

/-- Every infinite set `A` has an infinite subset of density zero: list `A` in increasing order
and keep the terms whose index is a square. -/
theorem exists_infinite_subset {A : Set ℕ} (hA : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ IsDensityZero B := by
  have hmono : StrictMono (Nat.nth (· ∈ A)) := Nat.nth_strictMono hA
  refine ⟨Nat.nth (· ∈ A) '' range fun k : ℕ ↦ k * k, ?_, ?_,
    range_mul_self.image_of_le fun k ↦ hmono.id_le k⟩
  · rintro _ ⟨_, _, rfl⟩
    exact Nat.nth_mem_of_infinite hA _
  · exact (infinite_range_of_injective fun a b h ↦ Nat.mul_self_inj.1 h).image
      hmono.injective.injOn

end IsDensityZero

/-- The filter of sets whose complement has density zero. -/
def densityOneFilter : Filter ℕ where
  sets := {s | IsDensityZero sᶜ}
  univ_sets := by
    change IsDensityZero univᶜ
    rw [compl_univ]
    exact .of_finite finite_empty
  sets_of_superset hs h := IsDensityZero.mono hs (compl_subset_compl.2 h)
  inter_sets hs ht := by
    change IsDensityZero (_ ∩ _)ᶜ
    rw [compl_inter]
    exact IsDensityZero.union hs ht

/-- A set is in `densityOneFilter` if and only if its complement has density zero. -/
theorem mem_densityOneFilter : s ∈ densityOneFilter ↔ IsDensityZero sᶜ := Iff.rfl

/-! ### Appert space -/

/-- Appert space: `ℕ`, in which a set is open if it does not contain `0`, or if it contains `0`
and its complement has density zero. -/
def Appert : Type := ℕ

namespace Appert

/-- The identity equivalence between Appert space and `ℕ`. -/
def equivNat : Appert ≃ ℕ := Equiv.refl _

/-- Appert space is countable. -/
instance : Countable Appert := inferInstanceAs (Countable ℕ)

/-- The natural number `n` as a point of Appert space. -/
def ofNat (n : ℕ) : Appert := equivNat.symm n

/-- The special point `0` of Appert space, its only non-isolated point. -/
def point : Appert := ofNat 0

/-- Distinct natural numbers are distinct points. -/
theorem ofNat_injective : Function.Injective ofNat := equivNat.symm.injective

/-- A positive number is not the special point. -/
theorem ofNat_ne_point {n : ℕ} (hn : n ≠ 0) : ofNat n ≠ point := fun h ↦ hn (ofNat_injective h)

/-- Every point of Appert space is a natural number. -/
theorem exists_eq_ofNat (x : Appert) : ∃ n, x = ofNat n := ⟨equivNat x, rfl⟩

/-- The topology of Appert space: every positive number is isolated, and the neighbourhood filter
of `0` is `pure point ⊔ map ofNat densityOneFilter`. -/
instance : TopologicalSpace Appert := nhdsAdjoint point (map ofNat densityOneFilter)

/-- A set is open in Appert space if and only if, when it contains `0`, its complement has
density zero. -/
theorem isOpen_iff {s : Set Appert} : IsOpen s ↔ (point ∈ s → IsDensityZero (ofNat ⁻¹' s)ᶜ) :=
  Iff.rfl

/-- The neighbourhood filter of the special point. -/
theorem nhds_point : 𝓝 point = pure point ⊔ map ofNat densityOneFilter :=
  nhds_nhdsAdjoint_same _ _

/-- Every point other than `0` is isolated. -/
theorem isOpen_singleton_of_ne {x : Appert} (hx : x ≠ point) : IsOpen {x} :=
  isOpen_singleton_nhdsAdjoint _ hx

/-- A set not containing `0` whose trace has density zero is closed. -/
theorem isClosed_of_isDensityZero {s : Set Appert} (hs : IsDensityZero (ofNat ⁻¹' s)) :
    IsClosed s :=
  ⟨isOpen_iff.2 fun _ ↦ by rwa [preimage_compl, compl_compl]⟩

/-- The point `0` is not isolated. -/
theorem not_isOpen_singleton_point : ¬IsOpen {point} := fun h ↦ by
  have h0 : ofNat ⁻¹' {point} = {0} := by
    ext n
    exact ofNat_injective.eq_iff
  have := isOpen_iff.1 h rfl
  rw [h0] at this
  exact (IsDensityZero.of_finite (finite_singleton 0)).not_compl this

/-- Appert space is almost discrete: `0` is its only non-isolated point. -/
theorem almostDiscreteSpace : AlmostDiscreteSpace Appert :=
  ⟨⟨point, not_isOpen_singleton_point, fun _ ↦ isOpen_singleton_of_ne⟩⟩

/-- Every point other than `0` is clopen. -/
theorem isClopen_singleton_of_ne {x : Appert} (hx : x ≠ point) : IsClopen {x} :=
  ⟨isClosed_of_isDensityZero
    (.of_finite (subsingleton_singleton.preimage ofNat_injective).finite),
    isOpen_singleton_of_ne hx⟩

/-- Appert space is totally separated: its points other than `0` are clopen. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Appert := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  by_cases hx : x = point
  · have hy : y ≠ point := hx ▸ hxy.symm
    exact ⟨{y}ᶜ, (isClopen_singleton_of_ne hy).compl, hxy, by simp⟩
  · exact ⟨{x}, isClopen_singleton_of_ne hx, rfl, hxy.symm⟩

/-- The set of points other than `0` is discrete. -/
theorem isDiscrete_compl_point : IsDiscrete ({point}ᶜ : Set Appert) :=
  isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦
    ⟨{y}, isOpen_singleton_of_ne hy, inter_eq_left.2 (singleton_subset_iff.2 hy)⟩

/-- Every compact subset of Appert space is finite: an infinite set contains an infinite set of
positive numbers of density zero, which is closed and discrete. -/
theorem anticompactSpace : AnticompactSpace Appert := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hKi
  have hA : (ofNat ⁻¹' K \ {0}).Infinite := by
    refine (Infinite.sdiff ?_ (finite_singleton 0))
    intro hfin
    exact hKi ((hfin.image ofNat).subset fun x hx ↦ ⟨equivNat x, hx, rfl⟩)
  obtain ⟨B, hBA, hBi, hB⟩ := IsDensityZero.exists_infinite_subset hA
  set D := ofNat '' B
  have hD : IsClosed D :=
    isClosed_of_isDensityZero (by rwa [preimage_image_eq _ ofNat_injective])
  have hDK : D ⊆ K := by
    rintro _ ⟨n, hn, rfl⟩
    exact (hBA hn).1
  have hDp : D ⊆ {point}ᶜ := by
    rintro _ ⟨n, hn, rfl⟩
    exact ofNat_ne_point (hBA hn).2
  exact (hBi.image ofNat_injective.injOn)
    ((hK.of_isClosed_subset hD hDK).finite (isDiscrete_compl_point.mono hDp))

/-- Neither the even nor the odd numbers have density zero. -/
theorem not_isDensityZero_even_odd :
    ¬IsDensityZero {n | n % 2 = 0} ∧ ¬IsDensityZero {n | n % 2 = 1} := by
  have hEO : {n : ℕ | n % 2 = 0} ⊆ {0} ∪ (· + 1) '' {n | n % 2 = 1} := by
    intro n hn
    rcases n with _ | n
    · exact Or.inl rfl
    · exact Or.inr ⟨n, by simp only [mem_ofPred_eq] at hn ⊢; omega, rfl⟩
  have hOE : {n : ℕ | n % 2 = 1} ⊆ (· + 1) '' {n | n % 2 = 0} := by
    intro n hn
    rcases n with _ | n
    · simp at hn
    · exact ⟨n, by simp only [mem_ofPred_eq] at hn ⊢; omega, rfl⟩
  have hunion : {n : ℕ | n % 2 = 0} ∪ {n | n % 2 = 1} = univ :=
    eq_univ_of_forall fun n ↦ by simp only [mem_union, mem_ofPred_eq]; omega
  have hshift (s : Set ℕ) (hs : IsDensityZero s) : IsDensityZero ((· + 1) '' s) :=
    hs.image_of_le fun k ↦ Nat.le_succ k
  have hE (hE : IsDensityZero {n : ℕ | n % 2 = 0}) : False := by
    have hO := (hshift _ hE).mono hOE
    exact IsDensityZero.not_univ (hunion ▸ hE.union hO)
  refine ⟨hE, fun hO ↦ hE (((IsDensityZero.of_finite (finite_singleton 0)).union
    (hshift _ hO)).mono hEO)⟩

/-- Appert space is not extremally disconnected. The odd numbers form an open set `U` whose closure
contains `0` (the odd numbers do not have density zero) and no positive even number (those are
isolated); so the closure is not open, since the positive even numbers do not have density zero
either. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Appert := by
  intro hED
  set U : Set Appert := ofNat '' {n | n % 2 = 1}
  have hpU : point ∉ U := by
    rintro ⟨n, hn, h⟩
    have : n = 0 := ofNat_injective h
    simp only [mem_ofPred_eq] at hn
    omega
  have hU : IsOpen U := isOpen_iff.2 fun h ↦ absurd h hpU
  have hcl : point ∈ closure U := by
    by_contra hc
    obtain ⟨V, hV, hpV, hVU⟩ : ∃ V, IsOpen V ∧ point ∈ V ∧ V ∩ U = ∅ := by
      simpa [mem_closure_iff, not_nonempty_iff_eq_empty] using hc
    refine not_isDensityZero_even_odd.2 ((isOpen_iff.1 hV hpV).mono fun n hn hnV ↦ ?_)
    exact (eq_empty_iff_forall_notMem.1 hVU) (ofNat n) ⟨hnV, n, hn, rfl⟩
  have hopen := isOpen_iff.1 (hED.open_closure U hU) hcl
  refine not_isDensityZero_even_odd.1 ((hopen.union
    (IsDensityZero.of_finite (finite_singleton 0))).mono fun n hn ↦ ?_)
  rcases eq_or_ne n 0 with rfl | hn0
  · exact Or.inr rfl
  refine Or.inl fun hcn ↦ ?_
  have hcn' : ofNat n ∈ closure U := hcn
  obtain ⟨y, hyn, ⟨m, hm, hmy⟩⟩ := mem_closure_iff.1 hcn' ({ofNat n} : Set Appert)
    (isOpen_singleton_of_ne (ofNat_ne_point hn0)) rfl
  have hmn : m = n := ofNat_injective (hmy.trans hyn)
  simp only [mem_ofPred_eq] at hn hm
  omega

end Appert

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ArensFort
section _Consolidated_002

/-!
# The Arens–Fort space

In this file we define `TopologyByExample.ArensFort`, the Arens–Fort space. Its underlying set is
`ℕ × ℕ`. Write `p = (0, 0)` (`ArensFort.basePoint`) and call `{m} × ℕ` the `m`-th column. A set
`s` is open if `p ∉ s`, or if `p ∈ s` and, for all but finitely many `m`, all but finitely many
points of the `m`-th column lie in `s`.

The topology is `nhdsAdjoint p F`, where `F` (`ArensFort.columnFilter`) is the image of the curried
filter `cofinite.curry cofinite` on `ℕ × ℕ`: every point other than `p` is isolated, and the
neighbourhood filter of `p` is `pure p ⊔ F`.

It is a countable Hausdorff space (so separable and Lindelöf), and it is regular and normal, but
it is not weakly locally compact (so not compact) and not first countable. In fact it is not even
a sequential space: no sequence of points other than `p` converges to `p`, so `{p}ᶜ` is
sequentially closed, but it is not closed.

## Main definitions

* `TopologyByExample.ArensFort`: the Arens–Fort space, a type synonym for `ℕ × ℕ`.
* `TopologyByExample.ArensFort.equivProd`: the identity equivalence with `ℕ × ℕ`.
* `TopologyByExample.ArensFort.basePoint`: the special point `(0, 0)`.
* `TopologyByExample.ArensFort.columnFilter`: the filter of sets containing all but finitely many
  points of all but finitely many columns.

## Main results

* `TopologyByExample.ArensFort.isOpen_iff`, `TopologyByExample.ArensFort.isOpen_iff_finite`:
  characterisations of the open sets.
* `TopologyByExample.ArensFort.nhds_basePoint`, `TopologyByExample.ArensFort.nhds_of_ne`: the
  neighbourhood filters.
* Instances: `Countable`, `TopologicalSpace.SeparableSpace`, `LindelofSpace`, `T2Space`,
  `RegularSpace`, `NormalSpace`.
* `TopologyByExample.ArensFort.not_compactSpace`,
  `TopologyByExample.ArensFort.not_weaklyLocallyCompactSpace`.
* `TopologyByExample.ArensFort.not_tendsto_basePoint`: no sequence avoiding `p` converges to `p`.
* `TopologyByExample.ArensFort.basePoint_mem_closure_compl`: `p` lies in the closure of `{p}ᶜ`.
* `TopologyByExample.ArensFort.finite_of_isCompact`: every compact subset is finite.
* `TopologyByExample.ArensFort.not_sequentialSpace`,
  `TopologyByExample.ArensFort.not_frechetUrysohnSpace`,
  `TopologyByExample.ArensFort.not_firstCountableTopology`.

## Separation axioms

* `TopologyByExample.ArensFort.instPerfectlyNormalSpace`: the Arens–Fort space is perfectly
  normal.

## References

* [L. A. Steen and J. A. Seebach, *Counterexamples in Topology*][steen-seebach], Example 26.

## Tags

Arens–Fort space, counterexample, first countable, sequential space, locally compact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The Arens–Fort space: `ℕ × ℕ`, in which a set is open if it does not contain `(0, 0)`, or if
it contains `(0, 0)` and all but finitely many points of all but finitely many columns
`{m} × ℕ`. -/
def ArensFort : Type := ℕ × ℕ

namespace ArensFort

/-- The identity equivalence between the Arens–Fort space and `ℕ × ℕ`. -/
def equivProd : ArensFort ≃ ℕ × ℕ := Equiv.refl _

instance : Countable ArensFort := inferInstanceAs (Countable (ℕ × ℕ))

instance : DecidableEq ArensFort := inferInstanceAs (DecidableEq (ℕ × ℕ))

instance : Nonempty ArensFort := inferInstanceAs (Nonempty (ℕ × ℕ))

/-- The special point `(0, 0)` of the Arens–Fort space, the only point that is not isolated. -/
def basePoint : ArensFort := equivProd.symm (0, 0)

/-- The filter on the Arens–Fort space of sets containing all but finitely many points of all
but finitely many columns. -/
def columnFilter : Filter ArensFort := map equivProd.symm (cofinite.curry cofinite)

theorem mem_columnFilter {s : Set ArensFort} :
    s ∈ columnFilter ↔ ∀ᶠ m in cofinite, ∀ᶠ n in cofinite, equivProd.symm (m, n) ∈ s :=
  mem_map.trans mem_curry_iff

instance : TopologicalSpace ArensFort := nhdsAdjoint basePoint columnFilter

theorem nhds_basePoint : 𝓝 basePoint = pure basePoint ⊔ columnFilter :=
  nhds_nhdsAdjoint_same _ _

theorem nhds_of_ne {x : ArensFort} (hx : x ≠ basePoint) : 𝓝 x = pure x :=
  nhds_nhdsAdjoint_of_ne _ hx

theorem isOpen_singleton_of_ne {x : ArensFort} (hx : x ≠ basePoint) : IsOpen {x} :=
  isOpen_singleton_nhdsAdjoint _ hx

theorem columnFilter_le_nhds : columnFilter ≤ 𝓝 basePoint :=
  nhds_basePoint ▸ le_sup_right

/-- A set is open in the Arens–Fort space if and only if, when it contains the base point, it
contains all but finitely many points of all but finitely many columns. -/
theorem isOpen_iff {s : Set ArensFort} :
    IsOpen s ↔ (basePoint ∈ s → ∀ᶠ m in cofinite, ∀ᶠ n in cofinite, equivProd.symm (m, n) ∈ s) :=
  imp_congr_right fun _ ↦ mem_columnFilter

/-- A set is open in the Arens–Fort space if and only if, when it contains the base point, only
finitely many columns `{m} × ℕ` have infinitely many points outside it. -/
theorem isOpen_iff_finite {s : Set ArensFort} :
    IsOpen s ↔
      (basePoint ∈ s → {m | {n | equivProd.symm (m, n) ∉ s}.Infinite}.Finite) := by
  rw [isOpen_iff, eventually_cofinite]
  simp_rw [eventually_cofinite]
  rfl

/-- Every set containing the base point is closed. -/
theorem isClosed_of_basePoint_mem {s : Set ArensFort} (hs : basePoint ∈ s) : IsClosed s :=
  ⟨fun h ↦ absurd hs h⟩

/-- The complement of a point lies in the column filter. -/
theorem compl_singleton_mem_columnFilter (x : ArensFort) : {x}ᶜ ∈ columnFilter :=
  mem_columnFilter.2 <| .of_forall fun _ ↦
    (finite_singleton (equivProd x).2).eventually_cofinite_notMem.mono fun _ hn h ↦
      hn (congrArg Prod.snd (congrArg equivProd h))

instance instT2Space : T2Space ArensFort := by
  refine t2Space_iff_disjoint_nhds.2 fun x y hxy ↦ ?_
  wlog hy : y ≠ basePoint generalizing x y
  · exact (this y x hxy.symm fun h ↦ hxy (h.trans (not_not.1 hy).symm)).symm
  rw [nhds_of_ne hy, ← principal_singleton, disjoint_principal_right]
  rcases eq_or_ne x basePoint with rfl | hx
  · rw [nhds_basePoint]
    exact ⟨hxy, compl_singleton_mem_columnFilter y⟩
  · rw [nhds_of_ne hx]
    exact hxy

/-- The Arens–Fort space is regular: a neighbourhood of a point that contains the base point is
closed, and every other point is isolated. -/
instance instRegularSpace : RegularSpace ArensFort := by
  refine .of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  by_cases hp : basePoint ∈ s
  · exact ⟨s, hs, isClosed_of_basePoint_mem hp, subset_rfl⟩
  · have hx : x ≠ basePoint := fun h ↦ hp (h ▸ mem_of_mem_nhds hs)
    exact ⟨{x}, (isOpen_singleton_of_ne hx).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.2 (mem_of_mem_nhds hs)⟩

/-- The set of points other than the base point is discrete. -/
theorem isDiscrete_compl_basePoint : IsDiscrete ({basePoint}ᶜ : Set ArensFort) :=
  isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦
    ⟨{y}, isOpen_singleton_of_ne hy, inter_eq_left.2 (singleton_subset_iff.2 hy)⟩

/-- The points `(m + 1, 0)` form an infinite closed discrete set, so the Arens–Fort space is not
compact. -/
theorem not_compactSpace : ¬CompactSpace ArensFort := by
  intro _
  set S := range fun m : ℕ ↦ equivProd.symm (m + 1, 0)
  have hS : IsClosed S := by
    refine isOpen_compl_iff.1 (isOpen_iff.2 fun _ ↦ .of_forall fun m ↦ ?_)
    refine (finite_singleton 0).eventually_cofinite_notMem.mono fun n hn ⟨k, hk⟩ ↦ hn ?_
    exact (congrArg Prod.snd (equivProd.symm.injective hk)).symm
  have hSp : S ⊆ {basePoint}ᶜ := by
    rintro _ ⟨k, rfl⟩ h
    exact k.succ_ne_zero (congrArg Prod.fst (equivProd.symm.injective h))
  refine infinite_range_of_injective (fun a b h ↦ ?_) (hS.isCompact.finite
    (isDiscrete_compl_basePoint.mono hSp))
  exact Nat.succ_injective (congrArg Prod.fst (equivProd.symm.injective h))

/-- The base point has no compact neighbourhood, so the Arens–Fort space is not weakly locally
compact. A neighbourhood `K` of the base point meets infinitely many columns `{m} × ℕ` with
`m ≠ 0`; one point of `K` from each of them forms an infinite closed discrete subset of `K`. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace ArensFort := by
  intro _
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds basePoint
  rw [nhds_basePoint] at hKn
  set M := {m : ℕ | m ≠ 0 ∧ ∀ᶠ n in cofinite, equivProd.symm (m, n) ∈ K}
  have hM : M ∈ cofinite :=
    (finite_singleton 0).eventually_cofinite_notMem.and (mem_columnFilter.1 hKn.2)
  choose f hf using fun m : M ↦ m.property.2.exists
  set D := range fun m : M ↦ equivProd.symm (m.val, f m)
  have hD : IsClosed D := by
    refine isOpen_compl_iff.1 (isOpen_iff.2 fun _ ↦ .of_forall fun m ↦ ?_)
    have : {n | equivProd.symm (m, n) ∈ D}.Subsingleton := by
      rintro _ ⟨k, hk⟩ _ ⟨l, hl⟩
      obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 (equivProd.symm.injective hk)
      obtain ⟨hkl, rfl⟩ := Prod.ext_iff.1 (equivProd.symm.injective hl)
      rw [Subtype.ext hkl]
    exact eventually_cofinite.2 (by simpa using this.finite)
  have hDp : D ⊆ {basePoint}ᶜ := by
    rintro _ ⟨k, rfl⟩ h
    exact k.property.1 (congrArg Prod.fst (equivProd.symm.injective h))
  have hinj : Function.Injective fun m : M ↦ equivProd.symm (m.val, f m) := fun a b h ↦
    Subtype.ext (congrArg Prod.fst (equivProd.symm.injective h))
  have : Infinite M := (compl_compl M ▸ (mem_cofinite.1 hM).infinite_compl).to_subtype
  refine infinite_range_of_injective hinj ((hK.of_isClosed_subset hD ?_).finite
    (isDiscrete_compl_basePoint.mono hDp))
  rintro _ ⟨k, rfl⟩
  exact hf k

/-- The Arens–Fort space is separable, since it is countable. -/
instance instSeparableSpace : TopologicalSpace.SeparableSpace ArensFort := inferInstance

/-- The Arens–Fort space is Lindelöf, since it is countable. -/
instance instLindelofSpace : LindelofSpace ArensFort := inferInstance

/-- The Arens–Fort space is normal, being regular and Lindelöf. -/
instance instNormalSpace : NormalSpace ArensFort := inferInstance

/-- No sequence of points other than the base point converges to the base point. -/
theorem not_tendsto_basePoint {x : ℕ → ArensFort} (hx : ∀ k, x k ≠ basePoint) :
    ¬Tendsto x atTop (𝓝 basePoint) := by
  intro h
  -- Each column is visited only finitely often, since its complement together with the base point
  -- is a neighbourhood of the base point.
  have hcol (m : ℕ) : {k | (equivProd (x k)).1 = m}.Finite := by
    have hU : {y | y = basePoint ∨ (equivProd y).1 ≠ m} ∈ 𝓝 basePoint := by
      rw [nhds_basePoint]
      refine ⟨Or.inl rfl, mem_columnFilter.2 ?_⟩
      exact (finite_singleton m).eventually_cofinite_notMem.mono fun _ hm' ↦ .of_forall
        fun _ ↦ Or.inr hm'
    have := (h.eventually hU).mono fun k hk ↦ hk.resolve_left (hx k)
    rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at this
    simpa using this
  -- Hence the complement of the range of `x` is a neighbourhood of the base point.
  have hV : (range x)ᶜ ∈ 𝓝 basePoint := by
    rw [nhds_basePoint]
    refine ⟨fun ⟨k, hk⟩ ↦ hx k hk, mem_columnFilter.2 (.of_forall fun m ↦ ?_)⟩
    refine ((hcol m).image fun k ↦ (equivProd (x k)).2).eventually_cofinite_notMem.mono ?_
    rintro n hn ⟨k, hk⟩
    exact hn ⟨k, by simp only [mem_ofPred_eq, hk, Equiv.apply_symm_apply],
      by simp only [hk, Equiv.apply_symm_apply]⟩
  obtain ⟨k, hk⟩ := (h.eventually hV).exists
  exact hk ⟨k, rfl⟩

/-- The base point lies in the closure of the set of all other points. -/
theorem basePoint_mem_closure_compl : basePoint ∈ closure {basePoint}ᶜ := by
  have : columnFilter.NeBot := by
    rw [columnFilter, map_neBot_iff, ← forall_mem_nonempty_iff_neBot]
    intro s hs
    obtain ⟨m, hm⟩ := (mem_curry_iff.1 hs).exists
    obtain ⟨n, hn⟩ := hm.exists
    exact ⟨_, hn⟩
  exact mem_closure_of_tendsto (tendsto_id'.2 columnFilter_le_nhds)
    (compl_singleton_mem_columnFilter basePoint)

/-- The set of points other than the base point is sequentially closed. -/
theorem isSeqClosed_compl_basePoint : IsSeqClosed ({basePoint}ᶜ : Set ArensFort) :=
  fun _ _ hx h hp ↦ not_tendsto_basePoint hx (hp ▸ h)

/-- The Arens–Fort space is not a sequential space. -/
theorem not_sequentialSpace : ¬SequentialSpace ArensFort := fun _ ↦
  (isSeqClosed_compl_basePoint.isClosed.closure_eq ▸ basePoint_mem_closure_compl) rfl

/-- The Arens–Fort space is not a Fréchet–Urysohn space. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace ArensFort := fun _ ↦
  not_sequentialSpace inferInstance

/-- The Arens–Fort space is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology ArensFort := fun _ ↦
  not_frechetUrysohnSpace inferInstance

/-! ### Perfect normality -/

/-- The Arens–Fort space is perfectly normal, being a countable normal T₁ space. -/
instance instPerfectlyNormalSpace : PerfectlyNormalSpace ArensFort :=
  perfectlyNormalSpace_of_countable

end ArensFort

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace

/-! ### Further properties -/

namespace ArensFort

/-- The Arens–Fort space is scattered: every point other than the base point is isolated. -/
theorem scatteredSpace : ScatteredSpace ArensFort :=
  scatteredSpace_of_forall_ne_isOpen_singleton basePoint fun _ ↦ isOpen_singleton_of_ne

/-- The Arens–Fort space is not extremally disconnected. The points of the even columns other than
column `0` form an open set `E`; its closure contains the base point (every neighbourhood of the
base point meets almost every column) but no point of an odd column (those points are isolated),
so it is not open. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected ArensFort := by
  intro hED
  set E : Set ArensFort := {x | Even (equivProd x).1 ∧ (equivProd x).1 ≠ 0}
  have hEo : IsOpen E := isOpen_iff.2 fun h ↦ absurd rfl h.2
  have hp : basePoint ∈ closure E := by
    refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
    rw [nhds_basePoint] at hU
    have h2 : Function.Injective fun k : ℕ ↦ 2 * k + 2 := fun a b h ↦ by simp only at h; omega
    obtain ⟨k, hk⟩ := (h2.tendsto_cofinite.eventually (mem_columnFilter.1 hU.2)).exists
    obtain ⟨n, hn⟩ := hk.exists
    refine ⟨_, hn, ?_⟩
    simp only [E, mem_ofPred_eq, Equiv.apply_symm_apply]
    exact ⟨⟨k + 1, by omega⟩, by omega⟩
  have hodd (m n : ℕ) (hm : Odd m) : equivProd.symm (m, n) ∉ closure E := by
    have hne : equivProd.symm (m, n) ≠ basePoint := fun h ↦ by
      have := congrArg (fun x ↦ (equivProd x).1) h
      simp only [Equiv.apply_symm_apply, basePoint] at this
      exact Nat.not_even_iff_odd.2 hm (by rw [this]; exact ⟨0, rfl⟩)
    intro hc
    obtain ⟨y, hy, hyE⟩ :=
      mem_closure_iff.1 hc _ (isOpen_singleton_of_ne hne) (mem_singleton _)
    rw [mem_singleton_iff] at hy
    subst hy
    exact Nat.not_even_iff_odd.2 hm (by simpa using hyE.1)
  have hfin := isOpen_iff_finite.1 (hED.open_closure E hEo) hp
  refine (infinite_range_of_injective (f := fun k : ℕ ↦ 2 * k + 1)
    (fun a b h ↦ by simp only at h; omega)) (hfin.subset ?_)
  rintro _ ⟨k, rfl⟩
  have : {n | equivProd.symm (2 * k + 1, n) ∉ closure E} = univ :=
    eq_univ_of_forall fun n ↦ hodd _ n (odd_two_mul_add_one k)
  simp only [mem_ofPred_eq, this]
  exact infinite_univ

end ArensFort

end TopologyByExample

namespace TopologyByExample

open Set Filter

namespace ArensFort

/-- A set of points other than the base point that meets all but finitely many columns in finite
sets is closed. -/
theorem isClosed_of_finite_columns {D : Set ArensFort}
    (hD : ∀ᶠ m in cofinite, {n | equivProd.symm (m, n) ∈ D}.Finite) : IsClosed D :=
  isOpen_compl_iff.1 (isOpen_iff.2 fun _ ↦ hD.mono fun _ hm ↦ by simpa [eventually_cofinite])

/-- Every compact subset of the Arens–Fort space is finite. If a compact set met some column in
infinitely many points, or met infinitely many columns, it would contain an infinite closed
discrete set. -/
theorem finite_of_isCompact {K : Set ArensFort} (hK : IsCompact K) : K.Finite := by
  have hdisc (D : Set ArensFort) (hDK : D ⊆ K) (hDp : basePoint ∉ D)
      (hD : ∀ᶠ m in cofinite, {n | equivProd.symm (m, n) ∈ D}.Finite) : D.Finite :=
    (hK.of_isClosed_subset (isClosed_of_finite_columns hD) hDK).finite
      (isDiscrete_compl_basePoint.mono fun _ hx h ↦ hDp (h ▸ hx))
  by_cases hA : ∃ m, {n | equivProd.symm (m, n) ∈ K \ {basePoint}}.Infinite
  · obtain ⟨m, hm⟩ := hA
    set D := {x | x ∈ K \ {basePoint} ∧ (equivProd x).1 = m}
    have hfin : D.Finite := by
      refine hdisc D (fun _ h ↦ h.1.1) (fun h ↦ h.1.2 rfl)
        ((finite_singleton m).eventually_cofinite_notMem.mono fun k hk ↦ ?_)
      exact finite_empty.subset fun n hn ↦ hk (by simpa [D] using hn.2)
    have hinj : Function.Injective fun n ↦ equivProd.symm (m, n) := fun a b h ↦ by
      simpa using equivProd.symm.injective h
    refine absurd ((hfin.preimage hinj.injOn).subset fun n hn ↦ ?_) hm
    exact ⟨hn, by simp⟩
  · push Not at hA
    refine ((hdisc (K \ {basePoint}) sdiff_subset (fun h ↦ h.2 rfl)
      (.of_forall hA)).insert basePoint).subset fun x hx ↦ ?_
    by_cases h : x = basePoint
    · exact Or.inl h
    · exact Or.inr ⟨hx, h⟩

/-- Every cofinite set belongs to the column filter. -/
theorem columnFilter_le_cofinite : columnFilter ≤ cofinite :=
  le_cofinite_iff_compl_singleton_mem.2 compl_singleton_mem_columnFilter

/-- The column filter is not trivial. -/
instance columnFilter_neBot : columnFilter.NeBot := by
  rw [columnFilter, map_neBot_iff, ← forall_mem_nonempty_iff_neBot]
  intro s hs
  obtain ⟨m, hm⟩ := (mem_curry_iff.1 hs).exists
  obtain ⟨n, hn⟩ := hm.exists
  exact ⟨_, hn⟩

end ArensFort

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ArensSpace
section _Consolidated_003

/-!
# Arens space

In this file we define `TopologyByExample.ArensSpace`, Arens's space `S₂`. Its points are the
points `pt m n` (`m n : ℕ`), the points `lim m` (`m : ℕ`) and one further point `top`. The `m`-th
*column* is `{lim m} ∪ {pt m n | n : ℕ}`. A set `s` is open when it contains all but finitely
many points `pt m n` of the `m`-th column for each `lim m ∈ s`, and all but finitely many points
`lim m` if `top ∈ s`. So every `pt m n` is isolated, `pt m n → lim m` as `n → ∞`, and
`lim m → top` as `m → ∞`.

## Main definitions

* `TopologyByExample.ArensSpace`: Arens space.
* `TopologyByExample.ArensSpace.column`: the column of a point, or `none` for `top`.

## Main results

* `TopologyByExample.ArensSpace.isOpen_iff`: the open sets.
* Instances: `Countable`, `ZeroDimensionalSpace`, `SequentialSpace`.
* `TopologyByExample.ArensSpace.scatteredSpace`: Arens space is scattered.
* `TopologyByExample.ArensSpace.not_frechetUrysohnSpace`: `top` lies in the closure of the set
  of points `pt m n`, but no sequence of such points converges to it.
* `TopologyByExample.ArensSpace.not_sequentiallyDiscreteSpace`: each column converges.

## References

* [R. Arens, *Note on convergence in topology*][arens1950]

## Tags

Arens space, sequential space, Fréchet–Urysohn space, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Arens space `S₂`: isolated points `pt m n`, the points `lim m` (the limit of the `m`-th
column `pt m 0, pt m 1, …`) and the point `top` (the limit of `lim 0, lim 1, …`). -/
inductive ArensSpace : Type
  /-- The `n`-th isolated point of the `m`-th column. -/
  | pt (m n : ℕ) : ArensSpace
  /-- The limit of the `m`-th column. -/
  | lim (m : ℕ) : ArensSpace
  /-- The limit of the points `lim m`. -/
  | top : ArensSpace
  deriving DecidableEq

namespace ArensSpace

/-- The point `top` is the default point of Arens space. -/
instance : Inhabited ArensSpace := ⟨top⟩

/-- The open sets of Arens space: a set is open if, with each `lim m`, it contains all but
finitely many points of the `m`-th column, and with `top`, all but finitely many points
`lim m`. -/
def IsOpenSet (s : Set ArensSpace) : Prop :=
  (∀ m, lim m ∈ s → ∀ᶠ n in cofinite, pt m n ∈ s) ∧ (top ∈ s → ∀ᶠ m in cofinite, lim m ∈ s)

/-- The topology of Arens space, whose open sets are the sets satisfying `IsOpenSet`. -/
instance : TopologicalSpace ArensSpace where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨fun _ _ ↦ .of_forall fun _ ↦ trivial, fun _ ↦ .of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hs ht :=
    ⟨fun m hm ↦ (hs.1 m hm.1).and (ht.1 m hm.2), fun h ↦ (hs.2 h.1).and (ht.2 h.2)⟩
  isOpen_sUnion _ hS :=
    ⟨fun m ⟨t, htS, hm⟩ ↦ ((hS t htS).1 m hm).mono fun _ hn ↦ ⟨t, htS, hn⟩,
      fun ⟨t, htS, ht⟩ ↦ ((hS t htS).2 ht).mono fun _ hm ↦ ⟨t, htS, hm⟩⟩

/-- The open sets of Arens space. -/
theorem isOpen_iff {s : Set ArensSpace} :
    IsOpen s ↔
      (∀ m, lim m ∈ s → ∀ᶠ n in cofinite, pt m n ∈ s) ∧
        (top ∈ s → ∀ᶠ m in cofinite, lim m ∈ s) :=
  Iff.rfl

/-- The map from `(ℕ × ℕ) ⊕ ℕ ⊕ Unit` onto Arens space. -/
def ofSum : (ℕ × ℕ) ⊕ ℕ ⊕ Unit → ArensSpace :=
  Sum.elim (fun p ↦ pt p.1 p.2) (Sum.elim lim fun _ ↦ top)

/-- Every point of Arens space is the image of a point of `(ℕ × ℕ) ⊕ ℕ ⊕ Unit`. -/
theorem ofSum_surjective : Function.Surjective ofSum
  | pt m n => ⟨.inl (m, n), rfl⟩
  | lim m => ⟨.inr (.inl m), rfl⟩
  | top => ⟨.inr (.inr ()), rfl⟩

/-- Arens space is countable. -/
instance : Countable ArensSpace := ofSum_surjective.countable

/-- The column of a point: `some m` for `pt m n` and `lim m`, `none` for `top`. -/
def column : ArensSpace → Option ℕ
  | pt m _ => some m
  | lim m => some m
  | top => none

/-- Every point `pt m n` is isolated. -/
theorem isOpen_singleton_pt (m n : ℕ) : IsOpen {pt m n} :=
  ⟨fun _ h ↦ absurd h (by simp), fun h ↦ absurd h (by simp)⟩

/-- A point `pt m n` is open and closed. -/
theorem isClopen_singleton_pt (m n : ℕ) : IsClopen {pt m n} := by
  refine ⟨⟨⟨fun m' _ ↦ ?_, fun _ ↦ .of_forall fun _ ↦ by simp⟩⟩, isOpen_singleton_pt m n⟩
  refine ((finite_singleton n).eventually_cofinite_notMem).mono fun n' hn' ↦ ?_
  simp only [mem_compl_iff, mem_singleton_iff, pt.injEq, not_and]
  exact fun _ h ↦ hn' h

/-- The column of `pt m n` is `m`. -/
@[simp] theorem column_pt (m n : ℕ) : column (pt m n) = some m := rfl

/-- The column of `lim m` is `m`. -/
@[simp] theorem column_lim (m : ℕ) : column (lim m) = some m := rfl

/-- The point `top` lies in no column. -/
@[simp] theorem column_top : column top = none := rfl

/-- If an open set `u` contains `top`, the points of `u` whose column has its limit in `u` form an
open and closed set containing `top`. -/
theorem isClopen_trim {u : Set ArensSpace} (hu : IsOpen u) (htop : top ∈ u) :
    IsClopen {y | y ∈ u ∧ ∀ m, column y = some m → lim m ∈ u} := by
  refine ⟨⟨⟨fun m hm ↦ .of_forall fun n hn ↦ ?_, fun h ↦ ?_⟩⟩, ?_, ?_⟩
  · have hl : lim m ∉ u := fun hl ↦ hm ⟨hl, fun k hk ↦ by simp_all⟩
    exact hl (hn.2 m rfl)
  · exact absurd ⟨htop, fun k hk ↦ by simp at hk⟩ h
  · intro m hm
    exact (hu.1 m hm.1).mono fun n hn ↦ ⟨hn, fun k hk ↦ by simp_all⟩
  · intro h
    exact (hu.2 h.1).mono fun m hm ↦ ⟨hm, fun k hk ↦ by simp_all⟩

/-- If an open set `u` contains `lim m`, its points in the `m`-th column form an open and closed
set containing `lim m`. -/
theorem isClopen_inter_column {u : Set ArensSpace} (hu : IsOpen u) {m : ℕ} (hm : lim m ∈ u) :
    IsClopen {y | y ∈ u ∧ column y = some m} := by
  refine ⟨⟨⟨fun k hk ↦ .of_forall fun n hn ↦ ?_, fun _ ↦
    (finite_singleton m).eventually_cofinite_notMem.mono fun k hk hkv ↦
      hk (by simpa using hkv.2)⟩⟩, ?_, ?_⟩
  · have : k ≠ m := by
      rintro rfl
      exact hk ⟨hm, rfl⟩
    exact this (by simpa using hn.2)
  · intro k hk
    obtain rfl : k = m := by simpa using hk.2
    exact (hu.1 k hk.1).mono fun n hn ↦ ⟨hn, rfl⟩
  · intro h
    simp at h

/-- Arens space is zero-dimensional. -/
instance instZeroDimensionalSpace : ZeroDimensionalSpace ArensSpace := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ h ↦ h)
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x u hx hu ↦ ?_)
  cases x with
  | pt m n => exact ⟨{pt m n}, isClopen_singleton_pt m n, rfl, singleton_subset_iff.2 hx⟩
  | lim m => exact ⟨_, isClopen_inter_column hu hx, ⟨hx, rfl⟩, fun _ h ↦ h.1⟩
  | top => exact ⟨_, isClopen_trim hu hx, ⟨hx, fun _ h ↦ by simp at h⟩, fun _ h ↦ h.1⟩

/-- The `m`-th column, with its limit, is open. -/
theorem isOpen_column (m : ℕ) : IsOpen {y | column y = some m} :=
  ⟨fun _ _ ↦ .of_forall fun _ ↦ by simp_all, fun h ↦ by simp at h⟩

/-- Arens space is scattered: a nonempty set containing a point `pt m n` has it as an isolated
point; otherwise a point `lim m` of the set is isolated in it, through its column; otherwise the
set is `{top}`. -/
theorem scatteredSpace : ScatteredSpace ArensSpace := by
  refine scatteredSpace_iff_exists_isolated.2 fun s ⟨x, hx⟩ ↦ ?_
  by_cases hp : ∃ m n, pt m n ∈ s
  · obtain ⟨m, n, h⟩ := hp
    exact ⟨_, h, _, (isOpen_singleton_pt m n).mem_nhds rfl, inter_subset_left⟩
  push Not at hp
  by_cases hl : ∃ m, lim m ∈ s
  · obtain ⟨m, h⟩ := hl
    refine ⟨_, h, _, (isOpen_column m).mem_nhds rfl, fun y ⟨hy, hys⟩ ↦ ?_⟩
    cases y with
    | pt k n => exact absurd hys (hp k n)
    | lim k => simp_all
    | top => simp at hy
  push Not at hl
  cases x with
  | pt m n => exact absurd hx (hp m n)
  | lim m => exact absurd hx (hl m)
  | top =>
    refine ⟨top, hx, univ, univ_mem, fun y ⟨_, hy⟩ ↦ ?_⟩
    cases y with
    | pt k n => exact absurd hy (hp k n)
    | lim k => exact absurd hy (hl k)
    | top => rfl

/-- An injective sequence of points of the `m`-th column converges to `lim m`. -/
theorem tendsto_pt_lim (m : ℕ) {u : ℕ → ℕ} (hu : Function.Injective u) :
    Tendsto (fun k ↦ pt m (u k)) atTop (𝓝 (lim m)) := by
  refine tendsto_nhds.2 fun s hs hm ↦ ?_
  rw [← Nat.cofinite_eq_atTop]
  exact hu.tendsto_cofinite.eventually (hs.1 m hm)

/-- An injective sequence of points `lim m` converges to `top`. -/
theorem tendsto_lim_top {u : ℕ → ℕ} (hu : Function.Injective u) :
    Tendsto (fun k ↦ lim (u k)) atTop (𝓝 top) := by
  refine tendsto_nhds.2 fun s hs ht ↦ ?_
  rw [← Nat.cofinite_eq_atTop]
  exact hu.tendsto_cofinite.eventually (hs.2 ht)

/-- Arens space is sequential: a sequentially closed set contains `lim m` as soon as it contains
infinitely many points of the `m`-th column, and `top` as soon as it contains infinitely many
points `lim m`. -/
instance instSequentialSpace : SequentialSpace ArensSpace := by
  refine ⟨fun s hs ↦ ⟨⟨fun m hm ↦ ?_, fun ht ↦ ?_⟩⟩⟩
  · by_contra h
    have hinf : {n | pt m n ∈ s}.Infinite := by
      simpa [eventually_cofinite] using h
    have := hinf.to_subtype
    let e := Infinite.natEmbedding {n | pt m n ∈ s}
    exact hm (hs (fun k ↦ (e k).property)
      (tendsto_pt_lim m (Subtype.val_injective.comp e.injective)))
  · by_contra h
    have hinf : {m | lim m ∈ s}.Infinite := by
      simpa [eventually_cofinite] using h
    have := hinf.to_subtype
    let e := Infinite.natEmbedding {m | lim m ∈ s}
    exact ht (hs (fun k ↦ (e k).property)
      (tendsto_lim_top (Subtype.val_injective.comp e.injective)))

/-- Arens space is not sequentially discrete: the points of the first column converge to
`lim 0`. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace ArensSpace := by
  intro h
  obtain ⟨k, hk⟩ := (h.eventually_eq_of_tendsto _ _ (tendsto_pt_lim 0 Function.injective_id)).exists
  simp at hk

/-- The point `top` lies in the closure of the set of isolated points `pt m n`. -/
theorem top_mem_closure : top ∈ closure {y | ∃ m n, y = pt m n} := by
  refine mem_closure_iff.2 fun o ho ht ↦ ?_
  obtain ⟨m, hm⟩ := (ho.2 ht).exists
  obtain ⟨n, hn⟩ := (ho.1 m hm).exists
  exact ⟨_, hn, m, n, rfl⟩

/-- No sequence of points `pt m n` converges to `top`. Such a sequence visits each column only
finitely often, since the complement of a column is a neighbourhood of `top`; so the complement
of its range is a neighbourhood of `top` that it never enters. -/
theorem not_tendsto_top {u : ℕ → ArensSpace} (hu : ∀ k, ∃ m n, u k = pt m n) :
    ¬Tendsto u atTop (𝓝 top) := by
  intro h
  choose a b hab using hu
  have hcol (m : ℕ) : {k | a k = m}.Finite := by
    have hV : IsOpen {y | column y ≠ some m} :=
      ⟨fun k hk ↦ .of_forall fun n ↦ by simpa using hk, fun _ ↦
        (finite_singleton m).eventually_cofinite_notMem.mono fun k hk ↦ by simpa using hk⟩
    have := h.eventually (hV.mem_nhds (by simp))
    rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at this
    refine this.subset fun k hk ↦ ?_
    simp [hab, show a k = m from hk]
  have hW : IsOpen (range u)ᶜ := by
    refine ⟨fun m _ ↦ ?_, fun _ ↦ .of_forall fun m ⟨k, hk⟩ ↦ ?_⟩
    · refine ((hcol m).image b).eventually_cofinite_notMem.mono fun n hn ⟨k, hk⟩ ↦ hn ?_
      rw [hab k, pt.injEq] at hk
      exact ⟨k, hk.1, hk.2⟩
    · rw [hab k] at hk
      exact ArensSpace.noConfusion hk
  obtain ⟨k, hk⟩ := (h.eventually (hW.mem_nhds fun ⟨k, hk⟩ ↦ by simp [hab k] at hk)).exists
  exact hk ⟨k, rfl⟩

/-- Arens space is not a Fréchet–Urysohn space. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace ArensSpace := by
  intro _
  obtain ⟨u, hu, h⟩ := mem_closure_iff_seq_limit.1 top_mem_closure
  exact not_tendsto_top hu h

end ArensSpace

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CocountableReals
section _Consolidated_004

/-!
# The cocountable topology on the real line

The real line with the cocountable topology, `TopologyByExample.CocountableTopology ℝ`, is the
example of the cocountable topology on an uncountable set. Everything about it follows from the
general theory in `TopologyByExample.Theorems.CocountableTopology` once `ℝ` is known to be
uncountable; this file records that fact and the main consequences at `ℝ`.

## Main statements

* `TopologyByExample.CocountableReal.uncountable`: the reals are uncountable.
* `TopologyByExample.CocountableReal.preirreducibleSpace`,
  `TopologyByExample.CocountableReal.not_separableSpace`,
  `TopologyByExample.CocountableReal.not_isMeagre_univ`: the cocountable topology on `ℝ` is
  hyperconnected, not separable and of second category.

## Tags

cocountable topology, countable complement topology, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

namespace CocountableReal

/-- The reals are uncountable. -/
theorem uncountable : Uncountable ℝ := inferInstance

/-- The cocountable topology on `ℝ` is hyperconnected. -/
theorem preirreducibleSpace : PreirreducibleSpace (CocountableTopology ℝ) := inferInstance

/-- The cocountable topology on `ℝ` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (CocountableTopology ℝ) :=
  CocountableTopology.not_separableSpace

/-- The cocountable topology on `ℝ` is of second category. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set (CocountableTopology ℝ)) :=
  CocountableTopology.not_isMeagre_univ

end CocountableReal

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CofiniteReal
section _Consolidated_005

/-!
# The cofinite topology on the real line

Mathlib's `CofiniteTopology ℝ` is the set of real numbers with the *cofinite topology*: a set is
open if it is empty or its complement is finite. Its closed sets are the finite sets and the whole
space.

The general facts about cofinite topologies it relies on are in
`TopologyByExample.Theorems.CofiniteTopology`: Mathlib provides that the space is T₁ and compact
(indeed Noetherian); since `ℝ` is uncountable and has the cardinality of the continuum, it is
moreover not first countable, separable, sequentially compact, not Hausdorff, path connected and
locally path connected. This is where the reals differ from the cofinite topology on the natural
numbers, which is connected but not path connected.

## Main statements

* `TopologyByExample.CofiniteReal.t1Space`, `TopologyByExample.CofiniteReal.compactSpace`,
  `TopologyByExample.CofiniteReal.not_t2Space`,
  `TopologyByExample.CofiniteReal.not_firstCountableTopology`,
  `TopologyByExample.CofiniteReal.separableSpace`, `TopologyByExample.CofiniteReal.seqCompactSpace`,
  `TopologyByExample.CofiniteReal.joined`,
  `TopologyByExample.CofiniteReal.locallyPathConnectedSpace`,
  `TopologyByExample.CofiniteReal.preconnectedSpace`.
* `TopologyByExample.CofiniteReal.continuous_of_injective`: every injective map from a T₁ space,
  such as an interval, is continuous.
* `TopologyByExample.CofiniteReal.nonempty_inter`: two nonempty open sets meet.
* `TopologyByExample.CofiniteReal.isPathConnected_of_isOpen`: every nonempty open set is path
  connected.

## Tags

cofinite topology, finite complement topology, counterexample, path connected, T₁, not Hausdorff

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval Cardinal

namespace TopologyByExample

namespace CofiniteReal

/-- The reals have the cardinality of the continuum. -/
theorem continuum_le : 𝔠 ≤ #ℝ := mk_real.ge

/-- The cofinite topology on `ℝ` is T₁. -/
theorem t1Space : T1Space (_root_.CofiniteTopology ℝ) := inferInstance

/-- The cofinite topology on `ℝ` is compact. -/
theorem compactSpace : CompactSpace (_root_.CofiniteTopology ℝ) := inferInstance

/-- The cofinite topology on `ℝ` is connected. -/
theorem preconnectedSpace : PreconnectedSpace (_root_.CofiniteTopology ℝ) := inferInstance

/-- In the cofinite topology on `ℝ`, two nonempty open sets meet. -/
theorem nonempty_inter {U V : Set (_root_.CofiniteTopology ℝ)} (hU : IsOpen U) (hV : IsOpen V)
    (hU' : U.Nonempty) (hV' : V.Nonempty) : (U ∩ V).Nonempty :=
  CofiniteTopology.nonempty_inter hU hV hU' hV'

/-- The cofinite topology on `ℝ` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space (_root_.CofiniteTopology ℝ) := CofiniteTopology.not_t2Space

/-- The cofinite topology on `ℝ` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (_root_.CofiniteTopology ℝ) :=
  CofiniteTopology.not_firstCountableTopology

/-- The cofinite topology on `ℝ` is separable. -/
theorem separableSpace : SeparableSpace (_root_.CofiniteTopology ℝ) :=
  CofiniteTopology.separableSpace

/-- The cofinite topology on `ℝ` is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace (_root_.CofiniteTopology ℝ) :=
  CofiniteTopology.seqCompactSpace

/-- Every injective map from a T₁ space, such as an interval, to the cofinite topology on `ℝ` is
continuous. -/
theorem continuous_of_injective {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {f : Y → _root_.CofiniteTopology ℝ} (hf : Function.Injective f) : Continuous f :=
  CofiniteTopology.continuous_of_injective hf

/-- Any two points of the cofinite topology on `ℝ` are joined by a path. -/
theorem joined (x y : _root_.CofiniteTopology ℝ) : Joined x y :=
  CofiniteTopology.joined continuum_le x y

/-- In the cofinite topology on `ℝ`, every nonempty open set is path connected. -/
theorem isPathConnected_of_isOpen {U : Set (_root_.CofiniteTopology ℝ)} (hU : IsOpen U)
    (hne : U.Nonempty) : IsPathConnected U :=
  CofiniteTopology.isPathConnected_of_finite_compl continuum_le
    (_root_.CofiniteTopology.isOpen_iff.1 hU hne) hne

/-- The cofinite topology on `ℝ` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (_root_.CofiniteTopology ℝ) :=
  CofiniteTopology.locallyPathConnectedSpace continuum_le

end CofiniteReal

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.CountableClosureRefinedLine
section _Consolidated_006

/-!
# An anticompact hereditarily separable space of size continuum

Refine the topology of the real line by declaring open the sets `U \ C` with `U` open and `C` a
countable set whose closure is countable. These sets form a base of a finer topology.

* Every countable set with countable closure is closed. An infinite compact set is compact in the
  real line, so it contains a sequence of distinct points converging to one of its points; the
  range of such a sequence has countable closure, so all its subsets are closed, and it is an
  infinite compact discrete set, which is absurd. Hence compact sets are finite.
* Every subspace `Y` is separable: the points of `Y` having a rational interval around them that
  meets `Y` in a countable set form a countable set `Y₀`; add a countable subset `D` of `Y \ Y₀`
  dense in it for the usual topology. A basic set `U \ C` meeting `Y` at a point outside `Y₀`
  contains a rational interval meeting `Y` uncountably, hence a point of `Y \ Y₀` outside the
  closure of `C`, so it meets `D`.

The space has the cardinality of the continuum.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosureRefinedLine

/-- The underlying set: the real numbers. -/
def Space : Type := ℝ

/-- The identity map to the real line. -/
def toReal (x : Space) : ℝ := x

/-- The identity map from the real line. -/
def ofReal (x : ℝ) : Space := x

/-- The basic open sets `U \ C`, `U` open, `C` countable with countable closure. -/
def basis : Set (Set Space) :=
  {s | ∃ U C : Set ℝ, IsOpen U ∧ C.Countable ∧ (closure C).Countable ∧ s = toReal ⁻¹' (U \ C)}

/-- The refined topology. -/
instance : TopologicalSpace Space := generateFrom basis

/-- The basic sets form a base. -/
theorem isTopologicalBasis : IsTopologicalBasis basis := by
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨U, C, hU, hC, hcC, rfl⟩ _ ⟨U', C', hU', hC', hcC', rfl⟩ x hx
    refine ⟨_, ⟨U ∩ U', C ∪ C', hU.inter hU', hC.union hC', ?_, rfl⟩, ?_, ?_⟩
    · rw [closure_union]; exact hcC.union hcC'
    · exact ⟨⟨hx.1.1, hx.2.1⟩, fun h => h.elim hx.1.2 hx.2.2⟩
    · exact fun y hy => ⟨⟨hy.1.1, fun h => hy.2 (Or.inl h)⟩, ⟨hy.1.2, fun h => hy.2 (Or.inr h)⟩⟩
  · exact sUnion_eq_univ_iff.2 fun x => ⟨_, ⟨univ, ∅, isOpen_univ, countable_empty,
      by simp, rfl⟩, by simp⟩

/-- A basic set is open. -/
theorem isOpen_basic {U C : Set ℝ} (hU : IsOpen U) (hC : C.Countable)
    (hcC : (closure C).Countable) :
    IsOpen (toReal ⁻¹' (U \ C)) :=
  isTopologicalBasis.isOpen ⟨U, C, hU, hC, hcC, rfl⟩

/-- The refined topology is finer than the usual one. -/
theorem continuous_toReal : Continuous toReal :=
  continuous_def.2 fun U hU => by
    simpa using isOpen_basic hU countable_empty (by simp)

/-- A countable set with countable closure is closed. -/
theorem isClosed_of_countable {C : Set ℝ} (hC : C.Countable) (hcC : (closure C).Countable) :
    IsClosed (toReal ⁻¹' C) := by
  rw [← isOpen_compl_iff, ← preimage_compl, compl_eq_univ_sdiff]
  exact isOpen_basic isOpen_univ hC hcC

/-- Compact sets of the refined topology are finite. -/
theorem anticompactSpace : AnticompactSpace Space := by
  refine ⟨fun K hK => ?_⟩
  by_contra hinf
  have hK' : IsCompact (toReal '' K) := hK.image continuous_toReal
  have hinf' : (toReal '' K).Infinite := Set.Infinite.image (fun _ _ _ _ h => h) hinf
  obtain ⟨x, -, hx⟩ := hinf'.exists_accPt_of_subset_isCompact hK' subset_rfl
  have hxc : x ∈ closure (toReal '' K \ {x}) :=
    mem_closure_iff_clusterPt.2 (accPt_principal_iff_clusterPt.1 hx)
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 hxc
  have hrinf : (range u).Infinite := by
    intro hfin
    have hn : (range u)ᶜ ∈ 𝓝 x := hfin.isClosed.isOpen_compl.mem_nhds fun ⟨n, hn⟩ =>
      (hu n).2 hn
    obtain ⟨n, hn⟩ := (hlim.eventually hn).exists
    exact hn ⟨n, rfl⟩
  have hlim' : Tendsto u cofinite (𝓝 x) := Nat.cofinite_eq_atTop ▸ hlim
  have hcl : closure (range u) ⊆ insert x (range u) :=
    hlim'.isCompact_insert_range_of_cofinite.isClosed.closure_subset_iff.2 (subset_insert _ _)
  have hccl : ∀ F ⊆ range u, (closure F).Countable := fun F hF =>
    ((countable_range u).insert x).mono ((closure_mono hF).trans hcl)
  let E : Set Space := toReal ⁻¹' range u
  have hEK : E ⊆ K := by
    rintro y ⟨n, hn⟩
    obtain ⟨z, hz, hzn⟩ := (hu n).1
    have : z = y := hzn.trans hn
    exact this ▸ hz
  have hEc : IsCompact E :=
    hK.of_isClosed_subset (isClosed_of_countable (countable_range u) (hccl _ subset_rfl)) hEK
  have hEd : DiscreteTopology E := by
    refine discreteTopology_iff_isOpen_singleton.2 fun e => ?_
    have he : ({e} : Set E) =
        Subtype.val ⁻¹' (toReal ⁻¹' (range u \ {toReal e.val}))ᶜ := by
      ext y
      constructor
      · rintro rfl h
        exact h.2 rfl
      · intro h
        by_contra hne
        exact h ⟨y.property, fun h' => hne (Subtype.ext h')⟩
    rw [he]
    exact (isClosed_of_countable ((countable_range u).mono sdiff_subset)
      (hccl _ sdiff_subset)).isOpen_compl.preimage continuous_subtypeVal
  exact hrinf (((hEc.finite ⟨hEd⟩).image toReal).subset fun r hr => ⟨ofReal r, hr, rfl⟩)


/-- Every subspace of the refined line is separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace Space := by
  refine ⟨fun Y => ?_⟩
  let Z : Set ℝ := ofReal ⁻¹' Y
  let Y₀ : Set ℝ := {y ∈ Z | ∃ a b : ℚ, (a : ℝ) < y ∧ y < b ∧ (Z ∩ Ioo (a : ℝ) b).Countable}
  have hY₀ : Y₀.Countable := by
    have : Y₀ ⊆ ⋃ p ∈ {p : ℚ × ℚ | (Z ∩ Ioo (p.1 : ℝ) p.2).Countable}, Z ∩ Ioo (p.1 : ℝ) p.2 := by
      rintro y ⟨hy, a, b, hay, hyb, hc⟩
      exact mem_biUnion (x := (a, b)) hc ⟨hy, hay, hyb⟩
    exact (Set.Countable.biUnion (to_countable _) fun p hp => hp).mono this
  obtain ⟨D₁, hD₁sub, hD₁c, hD₁d⟩ :=
    (IsSeparable.of_separableSpace (Z \ Y₀)).exists_countable_dense_subset
  let D : Set ℝ := Y₀ ∪ D₁
  have hDZ : D ⊆ Z := union_subset (fun y hy => hy.1) (hD₁sub.trans sdiff_subset)
  have hDc : D.Countable := hY₀.union hD₁c
  have key : ∀ y ∈ Z, ofReal y ∈ closure (toReal ⁻¹' D) := by
    intro y hy
    rw [isTopologicalBasis.mem_closure_iff]
    rintro _ ⟨U, C, hU, hC, hcC, rfl⟩ ⟨hyU, hyC⟩
    by_cases hy₀ : y ∈ Y₀
    · exact ⟨ofReal y, ⟨hyU, hyC⟩, Or.inl hy₀⟩
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU y hyU
    obtain ⟨a, ha₁, ha₂⟩ := exists_rat_btwn (show y - ε < y by linarith)
    obtain ⟨b, hb₁, hb₂⟩ := exists_rat_btwn (show y < y + ε by linarith)
    have hIU : Ioo (a : ℝ) b ⊆ U := fun z hz => hball (by
      rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
      constructor <;> linarith [hz.1, hz.2])
    have hunc : ¬ (Z ∩ Ioo (a : ℝ) b).Countable := fun h => hy₀ ⟨hy, a, b, ha₂, hb₁, h⟩
    obtain ⟨w, hw⟩ : ((Z ∩ Ioo (a : ℝ) b) \ (Y₀ ∪ closure C)).Nonempty := by
      by_contra h
      refine hunc ((hY₀.union hcC).mono fun v hv => ?_)
      by_contra hv'
      exact h ⟨v, hv, hv'⟩
    have hwcl : w ∈ closure D₁ := hD₁d ⟨hw.1.1, fun h => hw.2 (Or.inl h)⟩
    obtain ⟨z, hzV, hzD⟩ := mem_closure_iff.1 hwcl (Ioo (a : ℝ) b \ closure C)
      (isOpen_Ioo.sdiff isClosed_closure) ⟨hw.1.2, fun h => hw.2 (Or.inr h)⟩
    exact ⟨ofReal z, ⟨hIU hzV.1, fun h => hzV.2 (subset_closure h)⟩, Or.inr hzD⟩
  refine ⟨⟨Subtype.val ⁻¹' (toReal ⁻¹' D),
    hDc.preimage (f := fun y : Y => toReal y.val) fun _ _ h => Subtype.ext h, ?_⟩⟩
  rw [IsInducing.subtypeVal.dense_iff]
  intro y
  refine closure_mono (fun d (hd : toReal d ∈ D) => ?_) (key _ y.property)
  exact ⟨⟨d, hDZ hd⟩, hd, rfl⟩

end TopologyByExample.CountableClosureRefinedLine

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.CountableSubsetsRealPSpace
section _Consolidated_007

/-!
# A countably compact P-space that is not weakly locally compact

The points are the countable subsets of `ℝ` together with one extra point `p`. A set `U` is open
when its countable-set part is closed under taking subsets and, if `p ∈ U`, all but countably many
singletons `{r}` lie in `U`. Both conditions survive countable intersections, so this is a
P-space.

It is countably compact: if a countable open cover `U₀, U₁, …` had no finite subcover, pick for
each `n` a countable set `Sₙ` missed by `U₀, …, Uₙ` (beyond the member containing `p`). The union
`S` of the `Sₙ` is a point, lying in some `Uₘ`, and then `Sₙ ∈ Uₘ` for every `n ≥ m` since `Uₘ` is
closed under subsets, a contradiction.

The point `p` has no compact neighbourhood. Let `K` be compact and contain an open `U ∋ p`, which
contains `{r}` for all `r` outside a countable set `C`. Covering `K` by the open set of `p`, `∅`
and all singletons, together with the down-sets of points, shows that every point of `K` with
two or more elements lies inside a countable set `A`. Choose a countably infinite `D` disjoint
from `C ∪ A`. Then `K` is covered by the open set of `p`, `∅` and the singletons outside `D`,
together with the down-set of `A` and the down-sets of the singletons `{r}`, `r ∈ D`; each of the
latter is needed to cover `{r} ∈ K`, so there is no finite subcover.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableSubsetsRealPSpace

/-- The countable subsets of `ℝ`. -/
abbrev CSet := {S : Set ℝ // S.Countable}

/-- The singleton `{r}` as a countable set. -/
def sing (r : ℝ) : CSet := ⟨{r}, countable_singleton r⟩

/-- The carrier: countable subsets of `ℝ` and an extra point `p`. -/
inductive Pt : Type
  /-- The extra point. -/
  | p : Pt
  /-- A countable subset of `ℝ`. -/
  | pt : CSet → Pt

/-- The open sets: down-closed on countable sets, and cocountable on singletons if they
contain `p`. -/
def IsOpenPt (U : Set Pt) : Prop :=
  (∀ S T : CSet, T.val ⊆ S.val → Pt.pt S ∈ U → Pt.pt T ∈ U) ∧
    (Pt.p ∈ U → {r : ℝ | Pt.pt (sing r) ∉ U}.Countable)

/-- The topology on `Pt`. -/
instance : TopologicalSpace Pt where
  IsOpen := IsOpenPt
  isOpen_univ := ⟨fun _ _ _ _ => mem_univ _, fun _ => by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun S T hTS h => ⟨hU.1 S T hTS h.1, hV.1 S T hTS h.2⟩, fun h => ?_⟩
    refine ((hU.2 h.1).union (hV.2 h.2)).mono fun r hr => ?_
    by_contra hc
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hc
    exact hr ⟨hc.1, hc.2⟩
  isOpen_sUnion F hF := by
    refine ⟨fun S T hTS h => ?_, fun h => ?_⟩
    · obtain ⟨U, hUF, hSU⟩ := mem_sUnion.1 h
      exact mem_sUnion.2 ⟨U, hUF, (hF U hUF).1 S T hTS hSU⟩
    · obtain ⟨U, hUF, hpU⟩ := mem_sUnion.1 h
      refine Set.Countable.mono ?_ ((hF U hUF).2 hpU)
      intro r hr hrU
      exact hr (mem_sUnion.2 ⟨U, hUF, hrU⟩)

/-- Unfolding the open sets. -/
theorem isOpen_iff (U : Set Pt) : IsOpen U ↔ IsOpenPt U := Iff.rfl

/-- The down-set of a countable set. -/
def down (S : CSet) : Set Pt := Pt.pt '' {T : CSet | T.val ⊆ S.val}

/-- Down-sets of points are open. -/
theorem isOpen_down (S : CSet) : IsOpen (down S) := by
  refine ⟨fun A B hBA hA => ?_, fun h => ?_⟩
  · obtain ⟨T, hT, hTA⟩ := hA
    cases hTA
    exact ⟨B, hBA.trans hT, rfl⟩
  · obtain ⟨T, _, hT⟩ := h
    cases hT

/-- Membership of a point in a down-set. -/
theorem pt_mem_down {S T : CSet} : Pt.pt T ∈ down S ↔ T.val ⊆ S.val := by
  constructor
  · rintro ⟨T', hT', h⟩
    cases h
    exact hT'
  · exact fun h => ⟨T, h, rfl⟩

/-- The open set made of `p` and the subsingletons disjoint from `D`, for countable `D`. -/
def small (D : Set ℝ) : Set Pt :=
  insert Pt.p (Pt.pt '' {T : CSet | T.val.Subsingleton ∧ Disjoint T.val D})

/-- The set `small D` is open for countable `D`. -/
theorem isOpen_small {D : Set ℝ} (hD : D.Countable) : IsOpen (small D) := by
  refine ⟨fun A B hBA hA => ?_, fun _ => ?_⟩
  · rcases hA with h | ⟨T, hT, hTA⟩
    · cases h
    · cases hTA
      exact mem_insert_of_mem _ ⟨B, ⟨hT.1.anti hBA, hT.2.mono_left hBA⟩, rfl⟩
  · refine hD.mono fun r hr => ?_
    by_contra hrD
    exact hr (mem_insert_of_mem _ ⟨sing r, ⟨subsingleton_singleton,
      disjoint_singleton_left.2 hrD⟩, rfl⟩)

/-- Membership of a point in `small D`. -/
theorem pt_mem_small {D : Set ℝ} {T : CSet} :
    Pt.pt T ∈ small D ↔ T.val.Subsingleton ∧ Disjoint T.val D := by
  constructor
  · rintro (h | ⟨T', hT', h⟩)
    · cases h
    · cases h
      exact hT'
  · exact fun h => mem_insert_of_mem _ ⟨T, h, rfl⟩

/-- The space is a P-space. -/
theorem pSpace : PSpace Pt := by
  refine ⟨fun s hs => ?_⟩
  obtain ⟨T, hTo, hTc, rfl⟩ := hs
  refine ⟨fun A B hBA h => mem_sInter.2 fun t ht => (hTo t ht).1 A B hBA (mem_sInter.1 h t ht),
    fun h => ?_⟩
  refine (hTc.biUnion fun t ht => (hTo t ht).2 (mem_sInter.1 h t ht)).mono fun r hr => ?_
  simp only [mem_sInter, not_forall, mem_ofPred_eq] at hr
  obtain ⟨t, ht, hrt⟩ := hr
  exact mem_biUnion ht hrt

/-- The space is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace Pt := by
  refine ⟨isCountablyCompact_iff_countable_open_cover.2 fun U hUo hcov => ?_⟩
  by_contra hfin
  push Not at hfin
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov (mem_univ Pt.p))
  have hx : ∀ n : ℕ, ∃ S : CSet, ∀ i ≤ n + j, Pt.pt S ∉ U i := by
    intro n
    obtain ⟨x, -, hx⟩ := not_subset.1 (hfin (Finset.range (n + j + 1)))
    simp only [mem_iUnion, Finset.mem_range, not_exists] at hx
    cases x with
    | p => exact absurd hj (hx j (by omega))
    | pt S => exact ⟨S, fun i hi => hx i (by omega)⟩
  choose S hS using hx
  let A : CSet := ⟨⋃ n, (S n).val, countable_iUnion fun n => (S n).property⟩
  obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov (mem_univ (Pt.pt A)))
  exact hS m m (by omega) ((hUo m).1 A (S m) (subset_iUnion (fun n => (S n).val) m) hm)

/-- The point `p` has no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Pt := by
  intro h
  obtain ⟨K, hK, hKn⟩ := h.exists_compact_mem_nhds Pt.p
  obtain ⟨U, hUK, hUo, hpU⟩ := mem_nhds_iff.1 hKn
  have hC := hUo.2 hpU
  -- First cover: `p`, the subsingletons, and the down-sets of all points.
  obtain ⟨t₁, ht₁⟩ := hK.elim_finite_subcover
    (fun i : Option CSet => i.elim (small ∅) down)
    (fun i => by cases i with
      | none => exact isOpen_small countable_empty
      | some S => exact isOpen_down S)
    (fun x _ => by
      cases x with
      | p => exact mem_iUnion.2 ⟨none, mem_insert _ _⟩
      | pt S => exact mem_iUnion.2 ⟨some S, pt_mem_down.2 subset_rfl⟩)
  let A : Set ℝ := ⋃ S ∈ {S : CSet | some S ∈ t₁}, S.val
  have hA : A.Countable :=
    ((t₁.finite_toSet.preimage (Option.some_injective _).injOn).countable).biUnion
      fun S _ => S.property
  have hbig : ∀ T : CSet, Pt.pt T ∈ K → ¬ T.val.Subsingleton → T.val ⊆ A := by
    intro T hT hns
    obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht₁ hT)
    cases i with
    | none => exact absurd (pt_mem_small.1 hi).1 hns
    | some S =>
      exact (pt_mem_down.1 hi).trans (subset_biUnion_of_mem (u := fun S : CSet => S.val)
        (show S ∈ {S : CSet | some S ∈ t₁} from hit))
  -- Choose a countably infinite `D` avoiding `C ∪ A`.
  have hinf : ({r : ℝ | Pt.pt (sing r) ∉ U} ∪ A)ᶜ.Infinite :=
    fun hfin => Cardinal.not_countable_real (by
      simpa only [union_compl_self] using (hC.union hA).union hfin.countable)
  let f := hinf.natEmbedding
  let D : Set ℝ := range fun n => (f n : ℝ)
  have hDc : D.Countable := countable_range _
  have hDinf : D.Infinite :=
    infinite_range_of_injective fun a b hab => f.injective (Subtype.ext hab)
  have hDU : ∀ r ∈ D, Pt.pt (sing r) ∈ U ∧ r ∉ A := by
    rintro r ⟨n, rfl⟩
    have := (f n).property
    simp only [mem_compl_iff, mem_union, mem_ofPred_eq, not_or, not_not] at this
    exact this
  let Aset : CSet := ⟨A, hA⟩
  -- Second cover.
  obtain ⟨t₂, ht₂⟩ := hK.elim_finite_subcover
    (fun i : Option (Option ℝ) => i.elim (small D) fun j => j.elim (down Aset) fun r =>
      down (sing r))
    (fun i => by
      rcases i with _ | _ | r
      · exact isOpen_small hDc
      · exact isOpen_down Aset
      · exact isOpen_down (sing r))
    (fun x hx => by
      cases x with
      | p => exact mem_iUnion.2 ⟨none, mem_insert _ _⟩
      | pt T =>
        by_cases hT : T.val.Subsingleton
        · rcases hT.eq_empty_or_singleton with he | ⟨r, hr⟩
          · exact mem_iUnion.2 ⟨none, pt_mem_small.2 ⟨hT, by simp [he]⟩⟩
          · by_cases hrD : r ∈ D
            · exact mem_iUnion.2 ⟨some (some r), pt_mem_down.2 (by simp [sing, hr])⟩
            · exact mem_iUnion.2 ⟨none, pt_mem_small.2 ⟨hT, by
                simpa [hr] using hrD⟩⟩
        · exact mem_iUnion.2 ⟨some none, pt_mem_down.2 (hbig T hx hT)⟩)
  refine hDinf ((t₂.finite_toSet.preimage
    ((Option.some_injective _).comp (Option.some_injective _)).injOn).subset fun r hr => ?_)
  obtain ⟨hrU, hrA⟩ := hDU r hr
  obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht₂ (hUK hrU))
  rcases i with _ | _ | r'
  · exact absurd hr (disjoint_singleton_left.1 (pt_mem_small.1 hi).2)
  · exact absurd ((pt_mem_down.1 hi) rfl) hrA
  · have : r = r' := (pt_mem_down.1 hi) rfl
    subst this
    exact hit

end TopologyByExample.CountableSubsetsRealPSpace

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.FortissimoCardinalities
section _Consolidated_008

/-!
# Fortissimo spaces of cardinality aleph one and aleph two

These representatives distinguish the two specified cardinalities from the
Fortissimo topology on the real numbers with a point added.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal Order
namespace TopologyByExample.FortissimoCardinalities

/-- A set of cardinality aleph one. -/
abbrev AlephOne := (Ordinal.omega (1 : Ordinal.{0})).ToType

/-- A set of cardinality aleph two. -/
abbrev AlephTwo := (Ordinal.omega (2 : Ordinal.{0})).ToType

/-- The first underlying set is uncountable. -/
theorem alephOne_uncountable : Uncountable AlephOne := by
  rw [← aleph0_lt_mk_iff, Cardinal.mk_toType, Ordinal.card_omega]
  exact aleph0_lt_aleph_one

/-- The second underlying set is uncountable. -/
theorem alephTwo_uncountable : Uncountable AlephTwo := by
  rw [← aleph0_lt_mk_iff, Cardinal.mk_toType, Ordinal.card_omega, ← aleph_zero, aleph_lt_aleph]
  norm_num

/-- Adding one point preserves the cardinality aleph one. -/
theorem alephOne_cardinal : #(Fortissimo AlephOne) = ℵ₁ := by
  change #(Option AlephOne) = ℵ₁
  rw [mk_option, mk_toType, Ordinal.card_omega, add_one_eq (aleph0_le_aleph _)]

/-- Adding one point preserves the cardinality aleph two. -/
theorem alephTwo_cardinal : #(Fortissimo AlephTwo) = aleph 2 := by
  change #(Option AlephTwo) = aleph 2
  rw [mk_option, mk_toType, Ordinal.card_omega, add_one_eq (aleph0_le_aleph _)]

/-- The first representative satisfies the upper chart bound. -/
theorem alephOne_atMost : CardinalityAtMostTwoToContinuum (Fortissimo AlephOne) := by
  unfold CardinalityAtMostTwoToContinuum
  rw [alephOne_cardinal]
  exact aleph_one_le_continuum.trans (cantor 𝔠).le

/-- The second representative satisfies the upper chart bound. -/
theorem alephTwo_atMost : CardinalityAtMostTwoToContinuum (Fortissimo AlephTwo) := by
  unfold CardinalityAtMostTwoToContinuum
  rw [alephTwo_cardinal]
  have h : succ (ℵ₁ : Cardinal) ≤ (2 : Cardinal) ^ 𝔠 :=
    succ_le_iff.mpr (aleph_one_le_continuum.trans_lt (cantor 𝔠))
  simpa only [succ_aleph, one_add_one_eq_two] using h

/-- Under CH the first representative has continuum cardinality. -/
theorem alephOne_continuum_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    CardinalityContinuum (Fortissimo AlephOne) := alephOne_cardinal.trans h.symm

/-- Without CH the first representative is smaller than continuum. -/
theorem alephOne_less_of_not_ch (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    CardinalityLessThanContinuum (Fortissimo AlephOne) := by
  unfold CardinalityLessThanContinuum
  rw [alephOne_cardinal]
  exact lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h)

/-- Under CH the first representative is not smaller than continuum. -/
theorem alephOne_not_less_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ CardinalityLessThanContinuum (Fortissimo AlephOne) :=
  cardinalityContinuum_not_less (alephOne_continuum_of_ch h)

/-- Without CH the first representative does not have continuum cardinality. -/
theorem alephOne_not_continuum_of_not_ch (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    ¬ CardinalityContinuum (Fortissimo AlephOne) := by
  unfold CardinalityContinuum
  rw [alephOne_cardinal]
  exact Ne.symm h

/-- The second representative has continuum cardinality exactly when continuum is aleph two. -/
theorem alephTwo_continuum_iff : CardinalityContinuum (Fortissimo AlephTwo) ↔
    (𝔠 : Cardinal.{0}) = aleph 2 := by
  unfold CardinalityContinuum
  rw [alephTwo_cardinal, eq_comm]

/-- The second representative is smaller than continuum exactly when continuum exceeds aleph two. -/
theorem alephTwo_less_iff : CardinalityLessThanContinuum (Fortissimo AlephTwo) ↔
    aleph 2 < (𝔠 : Cardinal.{0}) := by
  unfold CardinalityLessThanContinuum
  rw [alephTwo_cardinal]

end TopologyByExample.FortissimoCardinalities

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.FortissimoTwoToC
section _Consolidated_009

/-!
# The fortissimo space of cardinality `2 ^ 𝔠`

The fortissimo space on the set of all subsets of the real line, a set of cardinality `2 ^ 𝔠`.
Adding the distinguished point does not change the cardinality, so the space is larger than the
continuum outright, where for the smaller fortissimo spaces this depends on the continuum
hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
namespace TopologyByExample.FortissimoTwoToC

/-- The fortissimo space on the subsets of the real line has cardinality `2 ^ 𝔠`. -/
theorem cardinal : #(Fortissimo (Set ℝ)) = 2 ^ 𝔠 := by
  change #(Option (Set ℝ)) = 2 ^ 𝔠
  rw [mk_option, mk_set, mk_real]
  exact add_one_eq (aleph0_le_continuum.trans (cantor 𝔠).le)

/-- The underlying set is uncountable. -/
theorem uncountable : Uncountable (Set ℝ) := by
  rw [← aleph0_lt_mk_iff, mk_set, mk_real]
  exact aleph0_lt_continuum.trans (cantor 𝔠)

/-- The space does not have cardinality `𝔠`. -/
theorem not_continuum : ¬ CardinalityContinuum (Fortissimo (Set ℝ)) := by
  unfold CardinalityContinuum
  rw [cardinal]
  exact (cantor 𝔠).ne'

/-- The space has cardinality strictly above `𝔠`, so not strictly below. -/
theorem not_less : ¬ CardinalityLessThanContinuum (Fortissimo (Set ℝ)) := by
  unfold CardinalityLessThanContinuum
  rw [cardinal]
  exact not_lt.2 (cantor 𝔠).le

/-- The space satisfies the upper chart bound `2 ^ 𝔠`. -/
theorem atMost : CardinalityAtMostTwoToContinuum (Fortissimo (Set ℝ)) := by
  unfold CardinalityAtMostTwoToContinuum
  rw [cardinal]

end TopologyByExample.FortissimoTwoToC

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.InterlockingInterval
section _Consolidated_010

/-!
# The interlocking interval topology

Let `X = (0, ∞) \ ℤ`, the positive reals that are not integers, and for `n = 1, 2, 3, …` let
`Sₙ = (0, 1 / n) ∪ (n, n + 1)`. The *interlocking interval topology* on `X` is generated by the
sets `Sₙ`.

A point lies in only finitely many `Sₙ`, so every point has a smallest open neighbourhood, the
intersection of the `Sₙ` containing it, and the space is Alexandrov (a general fact about
topologies generated by point-finite families, `TopologyByExample.alexandrovDiscrete_generateFrom`).
For a point `x ∈ (n, n + 1)` the only `Sₙ` containing it is `Sₙ` itself, so the points of
`(n, n + 1)` are topologically indistinguishable and the space is not T₀. Every nonempty open set
contains an interval `(0, 1 / m)`, so any two nonempty open sets meet (the space is
hyperconnected), and the closed sets `X \ Sₙ`, which cover `X`, have empty interior (the space is
meagre in itself). The `Sₙ` cover `X` with no finite subcover (the space is not countably compact),
yet every nonempty set has an accumulation point (the space is limit point compact).

## Main definitions

* `TopologyByExample.InterlockingInterval`: the positive non-integer reals with the interlocking
  interval topology.
* `TopologyByExample.InterlockingInterval.S`: the generating sets `(0, 1 / n) ∪ (n, n + 1)`.

## Main statements

* `TopologyByExample.InterlockingInterval.inseparable_of_mem_Ioo`: the points of each
  `(n, n + 1)` are topologically indistinguishable.
* `TopologyByExample.InterlockingInterval.nhds_eq_principal_S`: `Sₙ` is the smallest neighbourhood
  of each point of `(n, n + 1)`.
* `TopologyByExample.InterlockingInterval.instPreirreducibleSpace`, `.instAlexandrovDiscrete`,
  `.instSecondCountableTopology`, `.not_t0Space`, `.not_countablyCompactSpace`,
  `.limitPointCompact`, `.not_ultraconnectedSpace`, `.not_not_isMeagre_univ`.

## Tags

interlocking interval topology, Alexandrov topology, hyperconnected, not T₀, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace
open scoped Topology

namespace TopologyByExample

/-- The positive real numbers that are not integers, with the *interlocking interval topology*,
generated by the sets `(0, 1 / n) ∪ (n, n + 1)` for `n = 1, 2, 3, …`. -/
def InterlockingInterval : Type := {x : ℝ // 0 < x ∧ ∀ n : ℤ, x ≠ n}

namespace InterlockingInterval

/-- The real number underlying a point of the interlocking interval topology. -/
def toReal (x : InterlockingInterval) : ℝ := Subtype.val x

/-- The real coordinate of a point is positive. -/
theorem toReal_pos (x : InterlockingInterval) : 0 < toReal x := x.property.1

/-- The real coordinate of a point is not an integer. -/
theorem toReal_ne_intCast (x : InterlockingInterval) (n : ℤ) : toReal x ≠ n := x.property.2 n

/-- A point is determined by its real coordinate. -/
theorem toReal_injective : Function.Injective toReal := Subtype.val_injective

/-- The point `r`, for `n < r < n + 1` with `n` a natural number. -/
def mk (r : ℝ) (n : ℕ) (h₁ : (n : ℝ) < r) (h₂ : r < n + 1) : InterlockingInterval :=
  ⟨r, (Nat.cast_nonneg n).trans_lt h₁, fun k hk ↦ by
    subst hk
    have h₁' : (n : ℤ) < k := by exact_mod_cast h₁
    have h₂' : k < (n : ℤ) + 1 := by exact_mod_cast h₂
    omega⟩

/-- The real coordinate of `mk r n h₁ h₂` is `r`. -/
@[simp] theorem toReal_mk (r : ℝ) (n : ℕ) (h₁ : (n : ℝ) < r) (h₂ : r < n + 1) :
    toReal (mk r n h₁ h₂) = r := rfl

/-- The generating set `Sₙ = (0, 1 / n) ∪ (n, n + 1)`. -/
def S (n : ℕ) : Set InterlockingInterval :=
  {x | toReal x < (n : ℝ)⁻¹ ∨ ((n : ℝ) < toReal x ∧ toReal x < n + 1)}

/-- The generating family `{Sₙ | n ≥ 1}`. -/
def subbasis : Set (Set InterlockingInterval) := {s | ∃ n : ℕ, 0 < n ∧ s = S n}

/-- The interlocking interval topology. -/
instance : TopologicalSpace InterlockingInterval := generateFrom subbasis

/-- The generating sets `Sₙ`, `n ≥ 1`, are open. -/
theorem isOpen_S {n : ℕ} (hn : 0 < n) : IsOpen (S n) :=
  isOpen_generateFrom_of_mem ⟨n, hn, rfl⟩

/-- A point of `(n, n + 1)` lies in `Sₘ` exactly when `m = n`. -/
theorem mem_S_iff_eq {n m : ℕ} (hn : 0 < n) (hm : 0 < m) {x : InterlockingInterval}
    (h₁ : (n : ℝ) < toReal x) (h₂ : toReal x < n + 1) : x ∈ S m ↔ m = n := by
  constructor
  · rintro (h | ⟨h₃, h₄⟩)
    · have : (m : ℝ)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by exact_mod_cast hm)
      have : (1 : ℝ) ≤ n := by exact_mod_cast hn
      linarith
    · have a₁ : (m : ℝ) < n + 1 := by linarith
      have a₂ : (n : ℝ) < m + 1 := by linarith
      have b₁ : m < n + 1 := by exact_mod_cast a₁
      have b₂ : n < m + 1 := by exact_mod_cast a₂
      omega
  · rintro rfl
    exact Or.inr ⟨h₁, h₂⟩

/-- Every point lies in some `Sₙ`, `n ≥ 1`. -/
theorem exists_mem_S (x : InterlockingInterval) : ∃ n, 0 < n ∧ x ∈ S n := by
  by_cases h : toReal x < 1
  · exact ⟨1, one_pos, Or.inl (by simpa using h)⟩
  · have h0 := (toReal_pos x).le
    have h₁ : (⌊toReal x⌋₊ : ℝ) ≤ toReal x := Nat.floor_le h0
    have h₂ : toReal x < ⌊toReal x⌋₊ + 1 := Nat.lt_floor_add_one _
    have h₃ : (⌊toReal x⌋₊ : ℝ) ≠ toReal x := fun e ↦
      toReal_ne_intCast x (⌊toReal x⌋₊ : ℤ) (by rw [Int.cast_natCast]; exact e.symm)
    exact ⟨⌊toReal x⌋₊, Nat.floor_pos.2 (not_lt.1 h), Or.inr ⟨lt_of_le_of_ne h₁ h₃, h₂⟩⟩

/-- A point `x` with `x > 1` lies in an interval `(n, n + 1)` with `n ≥ 1`. -/
theorem exists_mem_Ioo (x : InterlockingInterval) (h : 1 < toReal x) :
    ∃ n : ℕ, 0 < n ∧ (n : ℝ) < toReal x ∧ toReal x < n + 1 := by
  obtain ⟨n, hn, hx | hx⟩ := exists_mem_S x
  · have : (n : ℝ)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by exact_mod_cast hn)
    linarith
  · exact ⟨n, hn, hx⟩

/-- In the interlocking interval topology, `x` specializes to `y` (every open set containing `y`
contains `x`) as soon as every generating set containing `y` contains `x`. -/
theorem specializes_of_forall_mem {x y : InterlockingInterval}
    (h : ∀ n, 0 < n → y ∈ S n → x ∈ S n) : x ⤳ y := by
  have hy : 𝓝 y = ⨅ s ∈ {s | y ∈ s ∧ s ∈ subbasis}, 𝓟 s := nhds_generateFrom
  change 𝓝 x ≤ 𝓝 y
  rw [hy]
  refine le_iInf₂ fun s ⟨hys, n, hn, hs⟩ ↦ ?_
  subst hs
  exact le_principal_iff.2 ((isOpen_S hn).mem_nhds (h n hn hys))

/-- Two points of the same interval `(n, n + 1)` specialize to each other. -/
theorem specializes_of_mem_Ioo {n : ℕ} (hn : 0 < n) {x y : InterlockingInterval}
    (hx₁ : (n : ℝ) < toReal x) (hx₂ : toReal x < n + 1) (hy₁ : (n : ℝ) < toReal y)
    (hy₂ : toReal y < n + 1) : x ⤳ y :=
  specializes_of_forall_mem fun _ hm hy ↦
    (mem_S_iff_eq hn hm hx₁ hx₂).2 ((mem_S_iff_eq hn hm hy₁ hy₂).1 hy)

/-- The points of each interval `(n, n + 1)`, `n ≥ 1`, are topologically indistinguishable: every
open set containing one of them contains all of them. -/
theorem inseparable_of_mem_Ioo {n : ℕ} (hn : 0 < n) {x y : InterlockingInterval}
    (hx₁ : (n : ℝ) < toReal x) (hx₂ : toReal x < n + 1) (hy₁ : (n : ℝ) < toReal y)
    (hy₂ : toReal y < n + 1) : Inseparable x y :=
  (specializes_of_mem_Ioo hn hx₁ hx₂ hy₁ hy₂).antisymm
    (specializes_of_mem_Ioo hn hy₁ hy₂ hx₁ hx₂)

/-- The smallest neighbourhood of a point of `(n, n + 1)`, `n ≥ 1`, is `Sₙ`. -/
theorem nhds_eq_principal_S {n : ℕ} (hn : 0 < n) {x : InterlockingInterval}
    (hx₁ : (n : ℝ) < toReal x) (hx₂ : toReal x < n + 1) : 𝓝 x = 𝓟 (S n) := by
  have hx : 𝓝 x = ⨅ s ∈ {s | x ∈ s ∧ s ∈ subbasis}, 𝓟 s := nhds_generateFrom
  have heq : {s | x ∈ s ∧ s ∈ subbasis} = {S n} := by
    ext s
    simp only [mem_ofPred_eq, mem_singleton_iff]
    constructor
    · rintro ⟨hxs, m, hm, rfl⟩
      rw [(mem_S_iff_eq hn hm hx₁ hx₂).1 hxs]
    · rintro rfl
      exact ⟨Or.inr ⟨hx₁, hx₂⟩, n, hn, rfl⟩
  rw [hx, heq, iInf_singleton]

/-- The interlocking interval topology is not T₀: `3 / 2` and `5 / 4` are indistinguishable. -/
theorem not_t0Space : ¬T0Space InterlockingInterval := by
  intro h
  let a := mk (3 / 2) 1 (by norm_num) (by norm_num)
  let b := mk (5 / 4) 1 (by norm_num) (by norm_num)
  have hab : Inseparable a b := inseparable_of_mem_Ioo one_pos (by norm_num [a])
    (by norm_num [a]) (by norm_num [b]) (by norm_num [b])
  have := congrArg toReal (hab.eq)
  norm_num [a, b] at this

/-- The interlocking interval topology is Alexandrov: each point lies in only finitely many of the
generating sets. -/
instance instAlexandrovDiscrete : AlexandrovDiscrete InterlockingInterval := by
  refine alexandrovDiscrete_generateFrom fun x ↦ ?_
  refine ((finite_Iio (⌈toReal x + (toReal x)⁻¹⌉₊ + 1)).image S).subset ?_
  rintro _ ⟨hx, n, hn, rfl⟩
  refine ⟨n, ?_, rfl⟩
  have hxpos := toReal_pos x
  have hxinv := inv_pos.2 hxpos
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
  have hlt : (n : ℝ) < toReal x + (toReal x)⁻¹ := by
    rcases hx with h | ⟨h, _⟩
    · have := (lt_inv_comm₀ hxpos hnpos).1 h
      linarith
    · linarith
  have hB := Nat.le_ceil (toReal x + (toReal x)⁻¹)
  have : (n : ℝ) < ⌈toReal x + (toReal x)⁻¹⌉₊ + 1 := by linarith
  exact mem_Iio.2 (by exact_mod_cast this)

/-- The interlocking interval topology is second countable: it is generated by countably many
sets. -/
instance instSecondCountableTopology : SecondCountableTopology InterlockingInterval :=
  ⟨⟨subbasis, (countable_range S).mono (by rintro _ ⟨n, -, rfl⟩; exact ⟨n, rfl⟩), rfl⟩⟩

/-- A point of `(0, 1)`: `1 / (m + 2)`. -/
def small (m : ℕ) : InterlockingInterval :=
  mk ((m : ℝ) + 2)⁻¹ 0 (by rw [Nat.cast_zero]; positivity)
    (by simpa using inv_lt_one_of_one_lt₀ (by linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]))

/-- The real coordinate of `small m` is `1 / (m + 2)`. -/
@[simp] theorem toReal_small (m : ℕ) : toReal (small m) = ((m : ℝ) + 2)⁻¹ := rfl

/-- The interlocking interval topology is nonempty. -/
instance : Nonempty InterlockingInterval := ⟨small 0⟩

/-- `1 / (k + 2) < 1 / m` for `m ≤ k`, `m ≥ 1`. -/
theorem toReal_small_lt {m k : ℕ} (hm : 0 < m) (hk : m ≤ k) : toReal (small k) < (m : ℝ)⁻¹ := by
  rw [toReal_small]
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hk' : (m : ℝ) ≤ k := by exact_mod_cast hk
  exact inv_strictAnti₀ hm' (by linarith)

/-- Every open set containing a point contains an interval `(0, 1 / m)`. -/
theorem exists_Ioo_subset {U : Set InterlockingInterval} (hU : IsOpen U)
    {x : InterlockingInterval} (hx : x ∈ U) :
    ∃ m : ℕ, 0 < m ∧ ∀ y, toReal y < (m : ℝ)⁻¹ → y ∈ U := by
  have hU' : GenerateOpen subbasis U := hU
  clear hU
  induction hU' generalizing x with
  | basic s hs =>
    obtain ⟨n, hn, rfl⟩ := hs
    exact ⟨n, hn, fun y hy ↦ Or.inl hy⟩
  | univ => exact ⟨1, one_pos, fun _ _ ↦ trivial⟩
  | inter s u _ _ ihs ihu =>
    obtain ⟨m₁, hm₁, h₁⟩ := ihs hx.1
    obtain ⟨m₂, hm₂, h₂⟩ := ihu hx.2
    have hle₁ : ((m₁ + m₂ : ℕ) : ℝ)⁻¹ ≤ (m₁ : ℝ)⁻¹ :=
      inv_anti₀ (by exact_mod_cast hm₁) (by exact_mod_cast Nat.le_add_right m₁ m₂)
    have hle₂ : ((m₁ + m₂ : ℕ) : ℝ)⁻¹ ≤ (m₂ : ℝ)⁻¹ :=
      inv_anti₀ (by exact_mod_cast hm₂) (by exact_mod_cast Nat.le_add_left m₂ m₁)
    exact ⟨m₁ + m₂, by omega, fun y hy ↦ ⟨h₁ y (hy.trans_le hle₁), h₂ y (hy.trans_le hle₂)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨m, hm, h⟩ := ih s hs hxs
    exact ⟨m, hm, fun y hy ↦ ⟨s, hs, h y hy⟩⟩

/-- A nonempty open set contains `1 / (k + 2)` for all large `k`. -/
theorem small_mem_of_isOpen {U : Set InterlockingInterval} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ m, ∀ k, m ≤ k → small k ∈ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨m, hm, h⟩ := exists_Ioo_subset hU hx
  exact ⟨m, fun k hk ↦ h _ (toReal_small_lt hm hk)⟩

/-- The interlocking interval topology is hyperconnected: two nonempty open sets both contain
`1 / (k + 2)` for large `k`. -/
instance instPreirreducibleSpace : PreirreducibleSpace InterlockingInterval :=
  ⟨fun _ _ hU hV ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ by
    obtain ⟨m₁, h₁⟩ := small_mem_of_isOpen hU ⟨x, hxU⟩
    obtain ⟨m₂, h₂⟩ := small_mem_of_isOpen hV ⟨y, hyV⟩
    exact ⟨small (max m₁ m₂), trivial, h₁ _ (le_max_left _ _), h₂ _ (le_max_right _ _)⟩⟩

/-- The interlocking interval topology is not countably compact: the sets `Sₙ` cover the space,
and finitely many of them miss the interval `(M, M + 1)` for large `M`. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace InterlockingInterval := by
  intro h
  obtain ⟨t, ht⟩ := h.isCountablyCompact_univ.elim_finite_subcover (U := fun n : ℕ ↦ S (n + 1))
    (fun n ↦ isOpen_S n.succ_pos) fun x _ ↦ by
      obtain ⟨n, hn, hx⟩ := exists_mem_S x
      exact mem_iUnion.2 ⟨n - 1, by rwa [Nat.sub_add_cancel hn]⟩
  set M := t.sup id + 2 with hM
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht (mem_univ (mk ((M : ℝ) + 1 / 2) M
    (by linarith) (by linarith))))
  have hiM : i + 2 ≤ M := by
    have := Finset.le_sup (f := id) hi
    simp only [id] at this
    omega
  have hM2 : (2 : ℝ) ≤ M := by exact_mod_cast (show 2 ≤ M by omega)
  rcases hxi with h | ⟨h₁, h₂⟩
  · simp only [toReal_mk] at h
    have : ((i + 1 : ℕ) : ℝ)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by exact_mod_cast i.succ_pos)
    linarith
  · simp only [toReal_mk] at h₂
    have hiM' : ((i : ℝ) + 2) ≤ M := by exact_mod_cast hiM
    push_cast at h₂
    linarith

/-- Every nonempty set of the interlocking interval topology has an accumulation point: a point
`x ≠ a` every neighbourhood of which contains a given point `a` of the set. -/
theorem exists_accPt {s : Set InterlockingInterval} (hs : s.Nonempty) :
    ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨a, ha⟩ := hs
  suffices ∃ x, x ≠ a ∧ a ⤳ x by
    obtain ⟨x, hxa, hax⟩ := this
    refine ⟨x, accPt_iff_nhds.2 fun U hU ↦ ⟨a, ⟨?_, ha⟩, hxa.symm⟩⟩
    exact mem_of_mem_nhds ((show 𝓝 a ≤ 𝓝 x from hax) hU)
  by_cases h : toReal a < 1
  · refine ⟨mk (3 / 2) 1 (by norm_num) (by norm_num), fun e ↦ ?_, ?_⟩
    · have := congrArg toReal e
      simp only [toReal_mk] at this
      linarith
    · refine specializes_of_forall_mem fun n hn hx ↦ ?_
      rw [(mem_S_iff_eq one_pos hn (by norm_num) (by norm_num)).1 hx]
      exact Or.inl (by simpa using h)
  · have h1 : 1 < toReal a := lt_of_le_of_ne (not_lt.1 h) fun e ↦
      toReal_ne_intCast a 1 (by rw [← e]; norm_num)
    obtain ⟨n, hn, ha₁, ha₂⟩ := exists_mem_Ioo a h1
    by_cases he : toReal a = n + 1 / 2
    · refine ⟨mk (n + 1 / 4) n (by linarith) (by linarith), fun e ↦ ?_, ?_⟩
      · have := congrArg toReal e
        simp only [toReal_mk] at this
        linarith
      · exact specializes_of_mem_Ioo hn ha₁ ha₂ (by simp) (by simp; linarith)
    · refine ⟨mk (n + 1 / 2) n (by linarith) (by linarith), fun e ↦ he ?_, ?_⟩
      · have := congrArg toReal e
        simp only [toReal_mk] at this
        exact this.symm
      · exact specializes_of_mem_Ioo hn ha₁ ha₂ (by simp) (by simp; linarith)

/-- The interlocking interval topology is limit point compact. -/
theorem limitPointCompact :
    ∀ s : Set InterlockingInterval, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  fun _ hs ↦ exists_accPt hs.nonempty

/-- The interlocking interval topology is not ultraconnected: a point in the closures of both
`{3 / 2}` and `{5 / 2}` would lie in a generating set containing both, which does not exist. -/
theorem not_ultraconnectedSpace : ¬UltraconnectedSpace InterlockingInterval := by
  intro h
  let p := mk (3 / 2) 1 (by norm_num) (by norm_num)
  let q := mk (5 / 2) 2 (by norm_num) (by norm_num)
  obtain ⟨z, hzp, hzq⟩ := h.closure_inter_closure_nonempty p q
  obtain ⟨n, hn, hzn⟩ := exists_mem_S z
  have hp : p ∈ S n := (specializes_iff_mem_closure.2 hzp).mem_open (isOpen_S hn) hzn
  have hq : q ∈ S n := (specializes_iff_mem_closure.2 hzq).mem_open (isOpen_S hn) hzn
  have e₁ := (mem_S_iff_eq one_pos hn (by norm_num [p]) (by norm_num [p])).1 hp
  have e₂ := (mem_S_iff_eq two_pos hn (by norm_num [q]) (by norm_num [q])).1 hq
  omega

/-- The interlocking interval topology is meagre in itself: it is the union of the closed sets
`X \ Sₙ`, which have empty interior. -/
theorem isMeagre_univ : IsMeagre (univ : Set InterlockingInterval) := by
  have hcover : (univ : Set InterlockingInterval) ⊆ ⋃ n : ℕ, (S (n + 1))ᶜ := by
    intro x _
    refine mem_iUnion.2 ⟨⌈toReal x + (toReal x)⁻¹⌉₊, ?_⟩
    have hxpos := toReal_pos x
    have hxinv := inv_pos.2 hxpos
    have hB := Nat.le_ceil (toReal x + (toReal x)⁻¹)
    rintro (h | ⟨h, _⟩)
    · push_cast at h
      have := (lt_inv_comm₀ hxpos (by positivity)).1 h
      linarith
    · push_cast at h
      linarith
  refine (isMeagre_iUnion fun n ↦ ?_).mono hcover
  refine IsNowhereDense.isMeagre ?_
  rw [(isOpen_S n.succ_pos).isClosed_compl.isNowhereDense_iff]
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨m, hm⟩ := small_mem_of_isOpen isOpen_interior ⟨x, hx⟩
  have h₁ := interior_subset (hm (max m (n + 1)) (le_max_left _ _))
  exact h₁ (Or.inl (toReal_small_lt n.succ_pos (le_max_right _ _)))

/-- The interlocking interval topology is not of second category. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (univ : Set InterlockingInterval) :=
  fun h ↦ h isMeagre_univ

end InterlockingInterval

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.IntervalSuspension
section _Consolidated_011

/-!
# A suspension of continuum many open intervals

Take a bottom point, a top point, and for every real `i` an open spine `(0, 1)` joining them.
A set is open if its trace on every spine is open, if it contains the bottom point only when it
contains an initial segment of every spine and the whole of all but countably many spines, and
if it contains the top point only when it contains a final segment of every spine and the whole
of all but finitely many spines.

* Each spine, closed up by the two poles, is an arc, and the basic neighbourhoods are stars around
  a pole or intervals in a spine; so the space is locally arc connected.
* Two points other than the two poles have disjoint neighbourhoods. A sequence converging to both
  poles either visits one spine infinitely often, and then cannot approach both ends of it, or
  visits each spine finitely often, and then avoids a neighbourhood of the bottom point.
* The top point together with the midpoints of all spines is compact (every neighbourhood of the
  top contains all but finitely many midpoints) but not closed: every neighbourhood of the bottom
  contains whole spines, hence midpoints.

The declarations are in the namespace `TopologyByExample.IntervalSuspension`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.IntervalSuspension

/-- The open unit interval, the interior of a spine. -/
abbrev J : Type := Set.Ioo (0 : ℝ) 1

/-- The points: two poles and the interior points of the spines. -/
inductive Pt : Type
  /-- The bottom pole. -/
  | bot : Pt
  /-- The top pole. -/
  | top : Pt
  /-- The point at height `t` on spine `i`. -/
  | sp (i : ℝ) (t : J) : Pt

/-- The trace of a set on a spine. -/
def tr (U : Set Pt) (i : ℝ) : Set J := {t | Pt.sp i t ∈ U}

/-- The spines not contained in a set. -/
def exc (U : Set Pt) : Set ℝ := {i | ∃ t, Pt.sp i t ∉ U}

/-- The condition on a neighbourhood of the bottom pole. -/
def BotOK (U : Set Pt) : Prop :=
  (∀ i, ∃ ε > 0, ∀ t : J, (t : ℝ) < ε → Pt.sp i t ∈ U) ∧ (exc U).Countable

/-- The condition on a neighbourhood of the top pole. -/
def TopOK (U : Set Pt) : Prop :=
  (∀ i, ∃ ε > 0, ∀ t : J, 1 - ε < (t : ℝ) → Pt.sp i t ∈ U) ∧ (exc U).Finite

theorem excInter (U V : Set Pt) : exc (U ∩ V) ⊆ exc U ∪ exc V := by
  rintro i ⟨t, ht⟩
  by_cases hU : Pt.sp i t ∈ U
  · exact Or.inr ⟨t, fun hV ↦ ht ⟨hU, hV⟩⟩
  · exact Or.inl ⟨t, hU⟩

theorem excMono {U V : Set Pt} (h : U ⊆ V) : exc V ⊆ exc U :=
  fun _ ⟨t, ht⟩ ↦ ⟨t, fun hU ↦ ht (h hU)⟩

theorem excUniv : exc univ = ∅ := eq_empty_of_forall_notMem fun _ ⟨_, ht⟩ ↦ ht trivial

instance : TopologicalSpace Pt where
  IsOpen U := (∀ i, IsOpen (tr U i)) ∧ (Pt.bot ∈ U → BotOK U) ∧ (Pt.top ∈ U → TopOK U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ,
    fun _ ↦ ⟨fun _ ↦ ⟨1, one_pos, fun _ _ ↦ trivial⟩, by rw [excUniv]; exact countable_empty⟩,
    fun _ ↦ ⟨fun _ ↦ ⟨1, one_pos, fun _ _ ↦ trivial⟩, by rw [excUniv]; exact finite_empty⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun i ↦ (hU.1 i).inter (hV.1 i), fun hb ↦ ?_, fun ht ↦ ?_⟩
    · obtain ⟨hU1, hU2⟩ := hU.2.1 hb.1
      obtain ⟨hV1, hV2⟩ := hV.2.1 hb.2
      refine ⟨fun i ↦ ?_, (hU2.union hV2).mono (excInter U V)⟩
      obtain ⟨a, ha, hA⟩ := hU1 i
      obtain ⟨b, hb, hB⟩ := hV1 i
      exact ⟨min a b, lt_min ha hb, fun t h ↦
        ⟨hA t (h.trans_le (min_le_left _ _)), hB t (h.trans_le (min_le_right _ _))⟩⟩
    · obtain ⟨hU1, hU2⟩ := hU.2.2 ht.1
      obtain ⟨hV1, hV2⟩ := hV.2.2 ht.2
      refine ⟨fun i ↦ ?_, (hU2.union hV2).subset (excInter U V)⟩
      obtain ⟨a, ha, hA⟩ := hU1 i
      obtain ⟨b, hb, hB⟩ := hV1 i
      refine ⟨min a b, lt_min ha hb, fun t h ↦ ⟨hA t ?_, hB t ?_⟩⟩
      · linarith [min_le_left a b]
      · linarith [min_le_right a b]
  isOpen_sUnion F hF := by
    refine ⟨fun i ↦ ?_, fun hb ↦ ?_, fun ht ↦ ?_⟩
    · have : tr (⋃₀ F) i = ⋃ U ∈ F, tr U i := by ext t; simp [tr]
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hF U hU).1 i
    · obtain ⟨U, hUF, hbU⟩ := mem_sUnion.1 hb
      obtain ⟨h1, h2⟩ := (hF U hUF).2.1 hbU
      refine ⟨fun i ↦ ?_, h2.mono (excMono (subset_sUnion_of_mem hUF))⟩
      obtain ⟨a, ha, hA⟩ := h1 i
      exact ⟨a, ha, fun t h ↦ mem_sUnion.2 ⟨U, hUF, hA t h⟩⟩
    · obtain ⟨U, hUF, htU⟩ := mem_sUnion.1 ht
      obtain ⟨h1, h2⟩ := (hF U hUF).2.2 htU
      refine ⟨fun i ↦ ?_, h2.subset (excMono (subset_sUnion_of_mem hUF))⟩
      obtain ⟨a, ha, hA⟩ := h1 i
      exact ⟨a, ha, fun t h ↦ mem_sUnion.2 ⟨U, hUF, hA t h⟩⟩

theorem isOpenIff {U : Set Pt} :
    IsOpen U ↔ (∀ i, IsOpen (tr U i)) ∧ (Pt.bot ∈ U → BotOK U) ∧ (Pt.top ∈ U → TopOK U) :=
  Iff.rfl

/-- A set given by its membership conditions at the poles and on the spines. -/
def pred (b c : Prop) (f : ℝ → J → Prop) : Pt → Prop
  | .bot => b
  | .top => c
  | .sp i t => f i t

/-- The set with prescribed membership at the poles and on the spines. -/
def mkSet (b c : Prop) (f : ℝ → J → Prop) : Set Pt := {p | pred b c f p}

theorem isOpenMkSet {b c : Prop} {f : ℝ → J → Prop} (h1 : ∀ i, IsOpen {t | f i t})
    (h2 : b → (∀ i, ∃ ε > 0, ∀ t : J, (t : ℝ) < ε → f i t) ∧ {i | ∃ t, ¬ f i t}.Countable)
    (h3 : c → (∀ i, ∃ ε > 0, ∀ t : J, 1 - ε < (t : ℝ) → f i t) ∧ {i | ∃ t, ¬ f i t}.Finite) :
    IsOpen (mkSet b c f) :=
  ⟨h1, h2, h3⟩

theorem isOpenSpineLt (i : ℝ) (a : ℝ) (k : ℝ) :
    IsOpen {t : J | k ≠ i ∨ (t : ℝ) < a} := by
  by_cases h : k = i
  · simpa [h] using isOpen_lt continuous_subtypeVal continuous_const
  · simp [h]

theorem isOpenSpineGt (i : ℝ) (a : ℝ) (k : ℝ) :
    IsOpen {t : J | k ≠ i ∨ a < (t : ℝ)} := by
  by_cases h : k = i
  · simpa [h] using isOpen_lt continuous_const continuous_subtypeVal
  · simp [h]

theorem isOpenOnSpine (i : ℝ) (P : ℝ → Prop) (hP : IsOpen {x | P x}) (k : ℝ) :
    IsOpen {t : J | k = i ∧ P t} := by
  by_cases h : k = i
  · simpa [h] using hP.preimage continuous_subtypeVal
  · simp [h]

/-! ### Separation -/

theorem notTendstoOfDisjoint {u : ℕ → Pt} {a b : Pt} {U V : Set Pt} (hU : IsOpen U)
    (hV : IsOpen V) (ha : a ∈ U) (hb : b ∈ V) (hd : ∀ p, p ∈ U → p ∈ V → False)
    (hua : Tendsto u atTop (𝓝 a)) (hub : Tendsto u atTop (𝓝 b)) : False := by
  obtain ⟨n, hn1, hn2⟩ := ((hua.eventually (hU.mem_nhds ha)).and
    (hub.eventually (hV.mem_nhds hb))).exists
  exact hd _ hn1 hn2

/-- Two distinct points that are not the two poles are separated by disjoint open sets. -/
theorem separated (a b : Pt) (hab : a ≠ b) (h1 : ¬ (a = .bot ∧ b = .top))
    (h2 : ¬ (a = .top ∧ b = .bot)) : ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ b ∈ V ∧
      ∀ p, p ∈ U → p ∈ V → False := by
  -- a spine point against a pole
  have spBot (i : ℝ) (s : J) : ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ Pt.sp i s ∈ U ∧
      Pt.bot ∈ V ∧ ∀ p, p ∈ U → p ∈ V → False := by
    refine ⟨mkSet False False (fun k t ↦ k = i ∧ (s : ℝ) / 2 < t),
      mkSet True False (fun k t ↦ k ≠ i ∨ (t : ℝ) < (s : ℝ) / 2),
      isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_const continuous_id) k)
        False.elim False.elim,
      isOpenMkSet (fun k ↦ isOpenSpineLt i _ k) (fun _ ↦ ⟨fun k ↦ ⟨(s : ℝ) / 2,
        half_pos s.property.1, fun _ h ↦ Or.inr h⟩, (countable_singleton i).mono fun k ⟨t, ht⟩ ↦ by
          by_contra hk; exact ht (Or.inl hk)⟩) False.elim,
      ⟨rfl, half_lt_self s.property.1⟩, trivial, fun p hU hV ↦ ?_⟩
    cases p with
    | bot => exact hU
    | top => exact hU
    | sp k t =>
      obtain ⟨rfl, ht⟩ := hU
      rcases hV with hV | hV
      · exact hV rfl
      · linarith
  have spTop (i : ℝ) (s : J) : ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ Pt.sp i s ∈ U ∧
      Pt.top ∈ V ∧ ∀ p, p ∈ U → p ∈ V → False := by
    have hs := s.property
    refine ⟨mkSet False False (fun k t ↦ k = i ∧ (t : ℝ) < (1 + s) / 2),
      mkSet False True (fun k t ↦ k ≠ i ∨ (1 + s) / 2 < (t : ℝ)),
      isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_id continuous_const) k)
        False.elim False.elim,
      isOpenMkSet (fun k ↦ isOpenSpineGt i _ k) False.elim (fun _ ↦ ⟨fun k ↦ ⟨(1 - s) / 2,
        by linarith [hs.2], fun t h ↦ Or.inr (by linarith)⟩,
        (finite_singleton i).subset fun k ⟨t, ht⟩ ↦ by
          by_contra hk; exact ht (Or.inl hk)⟩),
      ⟨rfl, by linarith [hs.2]⟩, trivial, fun p hU hV ↦ ?_⟩
    cases p with
    | bot => exact hU
    | top => exact hU
    | sp k t =>
      obtain ⟨rfl, ht⟩ := hU
      rcases hV with hV | hV
      · exact hV rfl
      · linarith
  have spSp (i j : ℝ) (s r : J) (hne : Pt.sp i s ≠ Pt.sp j r) : ∃ U V : Set Pt, IsOpen U ∧
      IsOpen V ∧ Pt.sp i s ∈ U ∧ Pt.sp j r ∈ V ∧ ∀ p, p ∈ U → p ∈ V → False := by
    by_cases hij : i = j
    · subst hij
      have hsr : (s : ℝ) ≠ r := fun h ↦ hne (by rw [Subtype.ext h])
      rcases hsr.lt_or_gt with h | h
      · refine ⟨mkSet False False (fun k t ↦ k = i ∧ (t : ℝ) < (s + r) / 2),
          mkSet False False (fun k t ↦ k = i ∧ (s + r) / 2 < (t : ℝ)),
          isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_id continuous_const) k)
            False.elim False.elim,
          isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_const continuous_id) k)
            False.elim False.elim, ⟨rfl, by linarith⟩, ⟨rfl, by linarith⟩, fun p hU hV ↦ ?_⟩
        cases p with
        | bot => exact hU
        | top => exact hU
        | sp k t => exact absurd (hU.2.trans hV.2) (lt_irrefl _)
      · refine ⟨mkSet False False (fun k t ↦ k = i ∧ (s + r) / 2 < (t : ℝ)),
          mkSet False False (fun k t ↦ k = i ∧ (t : ℝ) < (s + r) / 2),
          isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_const continuous_id) k)
            False.elim False.elim,
          isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_id continuous_const) k)
            False.elim False.elim, ⟨rfl, by linarith⟩, ⟨rfl, by linarith⟩, fun p hU hV ↦ ?_⟩
        cases p with
        | bot => exact hU
        | top => exact hU
        | sp k t => exact absurd (hU.2.trans hV.2) (lt_irrefl _)
    · refine ⟨mkSet False False (fun k _ ↦ k = i), mkSet False False (fun k _ ↦ k = j),
        isOpenMkSet (fun _ ↦ isOpen_const) False.elim False.elim,
        isOpenMkSet (fun _ ↦ isOpen_const) False.elim False.elim, rfl, rfl, fun p hU hV ↦ ?_⟩
      cases p with
      | bot => exact hU
      | top => exact hU
      | sp k t => exact hij (hU.symm.trans hV)
  have flipSep {a b : Pt} (h : ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ b ∈ V ∧
      ∀ p, p ∈ U → p ∈ V → False) : ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ b ∈ U ∧ a ∈ V ∧
      ∀ p, p ∈ U → p ∈ V → False := by
    obtain ⟨U, V, hU, hV, ha, hb, hd⟩ := h
    exact ⟨V, U, hV, hU, hb, ha, fun p h1 h2 ↦ hd p h2 h1⟩
  cases a with
  | bot =>
    cases b with
    | bot => exact absurd rfl hab
    | top => exact absurd ⟨rfl, rfl⟩ h1
    | sp j r => exact flipSep (spBot j r)
  | top =>
    cases b with
    | bot => exact absurd ⟨rfl, rfl⟩ h2
    | top => exact absurd rfl hab
    | sp j r => exact flipSep (spTop j r)
  | sp i s =>
    cases b with
    | bot => exact spBot i s
    | top => exact spTop i s
    | sp j r => exact spSp i j s r hab

/-- The complement of the bottom pole is open. -/
theorem isOpenNeBot : IsOpen (mkSet False True fun _ _ ↦ True) :=
  isOpenMkSet (fun _ ↦ isOpen_univ) False.elim fun _ ↦
    ⟨fun _ ↦ ⟨1, one_pos, fun _ _ ↦ trivial⟩,
      (finite_empty).subset fun _ ⟨_, ht⟩ ↦ ht trivial⟩

/-- The height of a spine point on spine `k`, with a default elsewhere. -/
noncomputable def height (k : ℝ) : Pt → J
  | .sp i t => if i = k then t else ⟨1 / 2, by norm_num, by norm_num⟩
  | _ => ⟨1 / 2, by norm_num, by norm_num⟩

/-- No sequence converges to both poles. -/
theorem notBotTop {u : ℕ → Pt} (hb : Tendsto u atTop (𝓝 .bot))
    (ht : Tendsto u atTop (𝓝 .top)) : False := by
  by_cases hfreq : ∃ i, ∃ᶠ n in atTop, ∃ t, u n = .sp i t
  · obtain ⟨i, hi⟩ := hfreq
    have hB : IsOpen (mkSet True False fun k t ↦ k ≠ i ∨ (t : ℝ) < 1 / 2) :=
      isOpenMkSet (fun k ↦ isOpenSpineLt i _ k) (fun _ ↦ ⟨fun _ ↦ ⟨1 / 2, by norm_num,
        fun _ h ↦ Or.inr h⟩, (countable_singleton i).mono fun k ⟨t, ht⟩ ↦ by
          by_contra hk; exact ht (Or.inl hk)⟩) False.elim
    have hT : IsOpen (mkSet False True fun k t ↦ k ≠ i ∨ 1 / 2 < (t : ℝ)) :=
      isOpenMkSet (fun k ↦ isOpenSpineGt i _ k) False.elim (fun _ ↦ ⟨fun _ ↦ ⟨1 / 2,
        by norm_num, fun _ h ↦ Or.inr (by linarith)⟩, (finite_singleton i).subset
          fun k ⟨t, ht⟩ ↦ by by_contra hk; exact ht (Or.inl hk)⟩)
    obtain ⟨n, ⟨t, htn⟩, hn1, hn2⟩ := (hi.and_eventually ((hb.eventually (hB.mem_nhds trivial)).and
      (ht.eventually (hT.mem_nhds trivial)))).exists
    rw [htn] at hn1 hn2
    rcases hn1 with h | h
    · exact h rfl
    rcases hn2 with h' | h'
    · exact h' rfl
    linarith
  push Not at hfreq
  have hfin (k : ℝ) : {t : J | Pt.sp k t ∈ range u}.Finite := by
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hfreq k)
    refine ((finite_lt_nat N).image fun n ↦ height k (u n)).subset ?_
    rintro t ⟨n, hn⟩
    refine ⟨n, ?_, ?_⟩
    · by_contra h
      exact hN n (not_lt.1 h) t hn
    · simp [hn, height]
  have hB : IsOpen (mkSet True False fun k t ↦ Pt.sp k t ∉ range u) := by
    refine isOpenMkSet (fun k ↦ (hfin k).isClosed.isOpen_compl) (fun _ ↦ ⟨fun k ↦ ?_, ?_⟩)
      False.elim
    · have hc : IsOpen (Subtype.val '' {t : J | Pt.sp k t ∈ range u})ᶜ :=
        ((hfin k).image _).isClosed.isOpen_compl
      have h0 : (0 : ℝ) ∈ (Subtype.val '' {t : J | Pt.sp k t ∈ range u})ᶜ :=
        fun ⟨t, _, ht⟩ ↦ (ne_of_gt t.property.1) ht
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hc 0 h0
      refine ⟨ε, hε, fun t htε htu ↦ hball ?_ ⟨t, htu, rfl⟩⟩
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos t.property.1]
      exact htε
    · refine (countable_range fun n ↦ match u n with | .sp i _ => i | _ => 0).mono ?_
      rintro k ⟨t, ht⟩
      obtain ⟨n, hn⟩ := not_not.1 ht
      exact ⟨n, by simp [hn]⟩
  obtain ⟨n, hn1, hn2⟩ := ((hb.eventually (hB.mem_nhds trivial)).and
    (ht.eventually (isOpenNeBot.mem_nhds trivial))).exists
  cases hu : u n with
  | bot => rw [hu] at hn2; exact hn2
  | top => rw [hu] at hn1; exact hn1
  | sp k t => rw [hu] at hn1; exact hn1 ⟨n, hu⟩

/-- Sequential limits are unique. -/
theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace Pt := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  by_contra hab
  by_cases h1 : a = .bot ∧ b = .top
  · obtain ⟨rfl, rfl⟩ := h1
    exact notBotTop ha hb
  by_cases h2 : a = .top ∧ b = .bot
  · obtain ⟨rfl, rfl⟩ := h2
    exact notBotTop hb ha
  obtain ⟨U, V, hU, hV, haU, hbV, hd⟩ := separated a b hab h1 h2
  exact notTendstoOfDisjoint hU hV haU hbV hd ha hb


/-! ### Arcs -/

/-- Spine `i` parametrised by the real line, sent to the poles outside `(0, 1)`. -/
noncomputable def G (i : ℝ) (t : ℝ) : Pt :=
  if h : t ≤ 0 then .bot else if h' : 1 ≤ t then .top else .sp i ⟨t, not_le.1 h, not_le.1 h'⟩

theorem gLe (i : ℝ) {t : ℝ} (h : t ≤ 0) : G i t = .bot := by simp [G, h]

theorem gGe (i : ℝ) {t : ℝ} (h : 1 ≤ t) : G i t = .top := by
  have h0 : ¬ t ≤ 0 := fun h' ↦ by linarith
  simp [G, h0, h]

theorem gMem (i : ℝ) {t : ℝ} (h : t ∈ Ioo (0 : ℝ) 1) : G i t = .sp i ⟨t, h⟩ := by
  simp [G, not_le.2 h.1, not_le.2 h.2]

/-- The height of a point. -/
def pos : Pt → ℝ
  | .bot => 0
  | .top => 1
  | .sp _ t => t

/-- The spine of a point (`0` for the poles). -/
def lab : Pt → ℝ
  | .sp i _ => i
  | _ => 0

theorem gPosLab (p : Pt) : G (lab p) (pos p) = p := by
  cases p with
  | bot => exact gLe 0 le_rfl
  | top => exact gGe 0 le_rfl
  | sp i t => exact gMem i t.property

theorem posMem (p : Pt) : pos p ∈ Icc (0 : ℝ) 1 := by
  cases p with
  | bot => exact ⟨le_rfl, zero_le_one⟩
  | top => exact ⟨zero_le_one, le_rfl⟩
  | sp i t => exact ⟨t.property.1.le, t.property.2.le⟩

theorem posG (i : ℝ) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : pos (G i t) = t := by
  rcases eq_or_lt_of_le ht.1 with h | h
  · rw [← h, gLe i le_rfl]; rfl
  rcases eq_or_lt_of_le ht.2 with h' | h'
  · rw [h', gGe i le_rfl]; rfl
  · rw [gMem i ⟨h, h'⟩]; rfl

theorem labG (i : ℝ) {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) : lab (G i t) = i := by
  rw [gMem i ht]; rfl

theorem continuousG (i : ℝ) : Continuous (G i) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun t ht ↦ ?_
  rcases le_or_gt t 0 with h0 | h0
  · rw [mem_preimage, gLe i h0] at ht
    obtain ⟨ε, hε, hA⟩ := (hU.2.1 ht).1 i
    refine ⟨Iio (min ε 1), fun s hs ↦ ?_, isOpen_Iio, lt_of_le_of_lt h0 (lt_min hε one_pos)⟩
    have hs' : s < min ε 1 := hs
    rcases le_or_gt s 0 with hs0 | hs0
    · rw [mem_preimage, gLe i hs0]; exact ht
    · have hs1 : s < 1 := hs'.trans_le (min_le_right _ _)
      rw [mem_preimage, gMem i ⟨hs0, hs1⟩]
      exact hA _ (hs'.trans_le (min_le_left _ _))
  rcases le_or_gt 1 t with h1 | h1
  · rw [mem_preimage, gGe i h1] at ht
    obtain ⟨ε, hε, hA⟩ := (hU.2.2 ht).1 i
    refine ⟨Ioi (max (1 - ε) 0), fun s hs ↦ ?_, isOpen_Ioi,
      max_lt (by linarith) (by linarith)⟩
    have hs' : max (1 - ε) 0 < s := hs
    rcases le_or_gt 1 s with hs1 | hs1
    · rw [mem_preimage, gGe i hs1]; exact ht
    · have hs0 : 0 < s := (le_max_right _ _).trans_lt hs'
      rw [mem_preimage, gMem i ⟨hs0, hs1⟩]
      exact hA _ ((le_max_left _ _).trans_lt hs')
  · rw [mem_preimage, gMem i ⟨h0, h1⟩] at ht
    obtain ⟨W, hW, hWe⟩ := isOpen_induced_iff.1 (hU.1 i)
    have htW : t ∈ W := by
      have : (⟨t, h0, h1⟩ : J) ∈ Subtype.val ⁻¹' W := hWe ▸ ht
      exact this
    refine ⟨W ∩ Ioo 0 1, fun s ⟨hsW, hs⟩ ↦ ?_, hW.inter isOpen_Ioo, htW, h0, h1⟩
    rw [mem_preimage, gMem i hs]
    have : (⟨s, hs⟩ : J) ∈ Subtype.val ⁻¹' W := hsW
    rw [hWe] at this
    exact this

/-- The arc along spine `i` from height `a` to height `b`. -/
noncomputable def seg (i a b : ℝ) : Path (G i a) (G i b) :=
  (Path.segment a b).map (continuousG i)

theorem segMem (i a b : ℝ) (u : unitInterval) : ∃ v ∈ uIcc a b, seg i a b u = G i v := by
  refine ⟨Path.segment a b u, ?_, rfl⟩
  rw [← segment_eq_uIcc, ← Path.range_segment]
  exact mem_range_self u

theorem segInjective (i : ℝ) {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1)
    (hab : a ≠ b) : Injective (seg i a b) := by
  intro u w h
  obtain ⟨v, hv, hvu⟩ := segMem i a b u
  obtain ⟨v', hv', hvw⟩ := segMem i a b w
  have hsub : uIcc a b ⊆ Icc (0 : ℝ) 1 := uIcc_subset_Icc ha hb
  apply Path.segment_injective_of_ne hab
  have e1 : seg i a b u = G i (Path.segment a b u) := rfl
  have e2 : seg i a b w = G i (Path.segment a b w) := rfl
  rw [← posG i (hsub (show (Path.segment a b u : ℝ) ∈ uIcc a b by
      rw [← segment_eq_uIcc, ← Path.range_segment]; exact mem_range_self u)),
    ← posG i (hsub (show (Path.segment a b w : ℝ) ∈ uIcc a b by
      rw [← segment_eq_uIcc, ← Path.range_segment]; exact mem_range_self w)),
    ← e1, ← e2, h]

/-- A subspace missing at least one pole is Hausdorff. -/
theorem t2Space_of_notMem_pole {V : Set Pt} (hV : Pt.bot ∉ V ∨ Pt.top ∉ V) : T2Space V := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have h1 : ¬ (x.val = .bot ∧ y.val = .top) := fun ⟨hx, hy⟩ ↦
    hV.elim (fun hb ↦ hb (hx ▸ x.property)) (fun ht ↦ ht (hy ▸ y.property))
  have h2 : ¬ (x.val = .top ∧ y.val = .bot) := fun ⟨hx, hy⟩ ↦
    hV.elim (fun hb ↦ hb (hy ▸ y.property)) (fun ht ↦ ht (hx ▸ x.property))
  obtain ⟨U, W, hU, hW, hxU, hyW, hd⟩ :=
    separated x.val y.val (fun h ↦ hxy (Subtype.ext h)) h1 h2
  exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' W, hU.preimage continuous_subtypeVal,
    hW.preimage continuous_subtypeVal, hxU, hyW,
    Set.disjoint_left.2 fun z hzU hzW ↦ hd z.val hzU hzW⟩

/-- A Hausdorff subspace all of whose pairs of distinct points are joined by injective paths inside
`V` is arc connected as a subspace. -/
theorem arcSub {V : Set Pt} [T2Space V] (hV : ∀ x ∈ V, ∀ y ∈ V, x ≠ y →
    ∃ p : Path x y, Injective p ∧ ∀ u, p u ∈ V) : ArcConnectedSpace V := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpV⟩ := hV x x.property y y.property fun h ↦ hxy (Subtype.ext h)
  let q : Path x y :=
    ⟨⟨fun u ↦ ⟨p u, hpV u⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source, Subtype.ext p.target⟩
  exact ⟨q, (q.continuous.isClosedEmbedding fun u w h ↦ hp (congrArg Subtype.val h)).isEmbedding⟩

/-- Two points on a common spine whose connecting segment lies in `V` are joined by an arc in
`V`. -/
theorem segArc {V : Set Pt} (i : ℝ) {x y : Pt} (hxy : x ≠ y) (hx : G i (pos x) = x)
    (hy : G i (pos y) = y) (hV : ∀ v ∈ uIcc (pos x) (pos y), G i v ∈ V) :
    ∃ p : Path x y, Injective p ∧ ∀ u, p u ∈ V := by
  have hne : pos x ≠ pos y := fun h ↦ hxy (by rw [← hx, ← hy, h])
  refine ⟨(seg i (pos x) (pos y)).cast hx.symm hy.symm,
    segInjective i (posMem x) (posMem y) hne, fun u ↦ ?_⟩
  obtain ⟨v, hv, hvu⟩ := segMem i (pos x) (pos y) u
  change seg i (pos x) (pos y) u ∈ V
  rw [hvu]
  exact hV v hv

/-- A Hausdorff set star-shaped towards a pole (`e = 0` for the bottom, `e = 1` for the top) is
arc connected. -/
theorem starArc {V : Set Pt} [T2Space V] {e : ℝ} (he : e = 0 ∨ e = 1)
    (hstar : ∀ i t, t ∈ Icc (0 : ℝ) 1 → G i t ∈ V → ∀ v ∈ uIcc e t, G i v ∈ V) :
    ArcConnectedSpace V := by
  have hpole (i j : ℝ) : G i e = G j e := by
    rcases he with rfl | rfl
    · rw [gLe i le_rfl, gLe j le_rfl]
    · rw [gGe i le_rfl, gGe j le_rfl]
  have heI : e ∈ Icc (0 : ℝ) 1 := by rcases he with rfl | rfl <;> norm_num
  have hsplit {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1) :
      uIcc a b ⊆ uIcc e a ∪ uIcc e b := by
    intro v hv
    rw [mem_uIcc] at hv
    rcases he with rfl | rfl
    · rcases hv with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact Or.inr (mem_uIcc.2 (Or.inl ⟨ha.1.trans h1, h2⟩))
      · exact Or.inl (mem_uIcc.2 (Or.inl ⟨hb.1.trans h1, h2⟩))
    · rcases hv with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact Or.inl (mem_uIcc.2 (Or.inr ⟨h1, h2.trans hb.2⟩))
      · exact Or.inr (mem_uIcc.2 (Or.inr ⟨h1, h2.trans ha.2⟩))
  have hcase (i : ℝ) {x y : Pt} (hxV : x ∈ V) (hyV : y ∈ V) (hxy : x ≠ y)
      (hx : G i (pos x) = x) (hy : G i (pos y) = y) :
      ∃ p : Path x y, Injective p ∧ ∀ u, p u ∈ V :=
    segArc i hxy hx hy fun v hv ↦ by
      rcases hsplit (posMem x) (posMem y) hv with h | h
      · exact hstar i _ (posMem x) (by rw [hx]; exact hxV) v h
      · exact hstar i _ (posMem y) (by rw [hy]; exact hyV) v h
  have isPole (p : Pt) (h : p = .bot ∨ p = .top) (i : ℝ) : G i (pos p) = p := by
    rcases h with rfl | rfl
    · exact gLe i le_rfl
    · exact gGe i le_rfl
  refine arcSub fun x hxV y hyV hxy ↦ ?_
  by_cases hxp : x = .bot ∨ x = .top
  · exact hcase (lab y) hxV hyV hxy (isPole x hxp _) (gPosLab y)
  by_cases hyp : y = .bot ∨ y = .top
  · exact hcase (lab x) hxV hyV hxy (gPosLab x) (isPole y hyp _)
  by_cases hl : lab x = lab y
  · exact hcase (lab x) hxV hyV hxy (gPosLab x) (hl ▸ gPosLab y)
  -- two spine points on different spines: go through the pole
  have hxI : pos x ∈ Ioo (0 : ℝ) 1 := by
    cases x with
    | bot => exact absurd (Or.inl rfl) hxp
    | top => exact absurd (Or.inr rfl) hxp
    | sp i t => exact t.property
  have hyI : pos y ∈ Ioo (0 : ℝ) 1 := by
    cases y with
    | bot => exact absurd (Or.inl rfl) hyp
    | top => exact absurd (Or.inr rfl) hyp
    | sp i t => exact t.property
  have hxe : pos x ≠ e := by rcases he with rfl | rfl <;> [exact hxI.1.ne'; exact hxI.2.ne]
  have hye : e ≠ pos y := by rcases he with rfl | rfl <;> [exact hyI.1.ne; exact hyI.2.ne']
  let p : Path x (G (lab x) e) := (seg (lab x) (pos x) e).cast (gPosLab x).symm rfl
  let q : Path (G (lab x) e) y :=
    (seg (lab y) e (pos y)).cast (hpole (lab x) (lab y)) (gPosLab y).symm
  have hp : Injective p := segInjective _ (posMem x) heI hxe
  have hq : Injective q := segInjective _ heI (posMem y) hye
  -- a point of `p` on spine `lab y`, or a pole, is the pole `G _ e`
  have hmeet : ∀ s t, p s = q t → p s = G (lab x) e := by
    intro s t h
    obtain ⟨v, hv, hvs⟩ := segMem (lab x) (pos x) e s
    obtain ⟨w, hw, hwt⟩ := segMem (lab y) e (pos y) t
    change seg (lab x) (pos x) e s = seg (lab y) e (pos y) t at h
    change seg (lab x) (pos x) e s = G (lab x) e
    rw [hvs] at h ⊢
    rw [hwt] at h
    have hvI : v ∈ Icc (0 : ℝ) 1 := uIcc_subset_Icc (posMem x) heI hv
    have hwI : w ∈ Icc (0 : ℝ) 1 := uIcc_subset_Icc heI (posMem y) hw
    by_cases hvo : v ∈ Ioo (0 : ℝ) 1
    · by_cases hwo : w ∈ Ioo (0 : ℝ) 1
      · have := congrArg lab h
        rw [labG _ hvo, labG _ hwo] at this
        exact absurd this hl
      · have hw01 : w = 0 ∨ w = 1 := by
          rcases eq_or_lt_of_le hwI.1 with h0 | h0
          · exact Or.inl h0.symm
          · exact Or.inr (le_antisymm hwI.2 (not_lt.1 fun h1 ↦ hwo ⟨h0, h1⟩))
        have := congrArg pos h
        rw [posG _ hvI, posG _ hwI] at this
        rcases hw01 with rfl | rfl
        · exact absurd this hvo.1.ne'
        · exact absurd this hvo.2.ne
    · have hv01 : v = e := by
        rw [mem_uIcc] at hv
        rcases he with rfl | rfl
        · rcases hv with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · exact absurd (h1.trans h2) (not_le.2 hxI.1)
          · rcases eq_or_lt_of_le h1 with h0 | h0
            · exact h0.symm
            · exact absurd ⟨h0, h2.trans_lt hxI.2⟩ hvo
        · rcases hv with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · rcases eq_or_lt_of_le h2 with h0 | h0
            · exact h0
            · exact absurd ⟨hxI.1.trans_le h1, h0⟩ hvo
          · exact absurd (h1.trans h2) (not_le.2 hxI.2)
      rw [hv01]
  exact ⟨p.trans q, TopologyByExample.injective_trans hp hq hmeet, fun u ↦ by
    rw [Path.trans_apply]
    split_ifs
    · obtain ⟨v, hv, hvs⟩ := segMem (lab x) (pos x) e ⟨2 * (u : ℝ), _⟩
      change seg _ _ _ _ ∈ V
      rw [hvs]
      exact hstar (lab x) (pos x) (posMem x) ((gPosLab x).symm ▸ hxV) v
        (by rw [uIcc_comm]; exact hv)
    · obtain ⟨v, hv, hvs⟩ := segMem (lab y) e (pos y) ⟨2 * (u : ℝ) - 1, _⟩
      change seg _ _ _ _ ∈ V
      rw [hvs]
      exact hstar (lab y) (pos y) (posMem y) ((gPosLab y).symm ▸ hyV) v hv⟩


/-- The space is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace Pt := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  cases x with
  | bot =>
    obtain ⟨hε, hcount⟩ := hU.2.1 hx
    choose ε hεpos hεU using hε
    let E := exc U
    refine ⟨mkSet True False fun k t ↦ k ∉ E ∨ (t : ℝ) < ε k, isOpenMkSet
      (fun k ↦ isOpen_const.union (isOpen_lt continuous_subtypeVal continuous_const))
      (fun _ ↦ ⟨fun k ↦ ⟨ε k, hεpos k, fun _ h ↦ Or.inr h⟩, hcount.mono fun k ⟨t, ht⟩ ↦ by
        by_contra hk; exact ht (Or.inl hk)⟩) False.elim, trivial, fun p hp ↦ ?_, ?_⟩
    · cases p with
      | bot => exact hx
      | top => exact hp.elim
      | sp k t =>
        rcases hp with hk | hk
        · by_contra h; exact hk ⟨t, h⟩
        · exact hεU k t hk
    · have : T2Space (mkSet True False fun k t ↦ k ∉ E ∨ (t : ℝ) < ε k) :=
        t2Space_of_notMem_pole (Or.inr False.elim)
      refine starArc (e := 0) (Or.inl rfl) fun i t ht htV v hv ↦ ?_
      rw [mem_uIcc] at hv
      have hv' : 0 ≤ v ∧ v ≤ t := by
        rcases hv with h | h
        · exact h
        · exact ⟨le_trans ht.1 h.1, by linarith [ht.1, h.2]⟩
      rcases le_or_gt v 0 with hv0 | hv0
      · rw [gLe i hv0]; trivial
      rcases le_or_gt 1 t with ht1 | ht1
      · rw [gGe i ht1] at htV; exact htV.elim
      rw [gMem i ⟨hv0, hv'.2.trans_lt ht1⟩]
      rw [gMem i ⟨hv0.trans_le hv'.2, ht1⟩] at htV
      rcases htV with h | h
      · exact Or.inl h
      · exact Or.inr (lt_of_le_of_lt hv'.2 h)
  | top =>
    obtain ⟨hε, hfin⟩ := hU.2.2 hx
    choose ε hεpos hεU using hε
    let E := exc U
    refine ⟨mkSet False True fun k t ↦ k ∉ E ∨ 1 - ε k < (t : ℝ), isOpenMkSet
      (fun k ↦ isOpen_const.union (isOpen_lt continuous_const continuous_subtypeVal))
      False.elim (fun _ ↦ ⟨fun k ↦ ⟨ε k, hεpos k, fun _ h ↦ Or.inr h⟩, hfin.subset
        fun k ⟨t, ht⟩ ↦ by by_contra hk; exact ht (Or.inl hk)⟩), trivial, fun p hp ↦ ?_, ?_⟩
    · cases p with
      | bot => exact hp.elim
      | top => exact hx
      | sp k t =>
        rcases hp with hk | hk
        · by_contra h; exact hk ⟨t, h⟩
        · exact hεU k t hk
    · have : T2Space (mkSet False True fun k t ↦ k ∉ E ∨ 1 - ε k < (t : ℝ)) :=
        t2Space_of_notMem_pole (Or.inl False.elim)
      refine starArc (e := 1) (Or.inr rfl) fun i t ht htV v hv ↦ ?_
      rw [mem_uIcc] at hv
      have hv' : t ≤ v ∧ v ≤ 1 := by
        rcases hv with h | h
        · exact ⟨by linarith [ht.2, h.1], h.2.trans ht.2⟩
        · exact h
      rcases le_or_gt 1 v with hv1 | hv1
      · rw [gGe i hv1]; trivial
      rcases le_or_gt t 0 with ht0 | ht0
      · rw [gLe i ht0] at htV; exact htV.elim
      rw [gMem i ⟨ht0.trans_le hv'.1, hv1⟩]
      rw [gMem i ⟨ht0, hv'.1.trans_lt hv1⟩] at htV
      rcases htV with h | h
      · exact Or.inl h
      · exact Or.inr (lt_of_lt_of_le h hv'.1)
  | sp i s =>
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.1 i) s hx
    refine ⟨mkSet False False fun k t ↦ k = i ∧ dist (t : ℝ) (s : ℝ) < ε, isOpenMkSet
      (fun k ↦ isOpenOnSpine i (fun x ↦ dist x (s : ℝ) < ε) Metric.isOpen_ball k)
      False.elim False.elim, ⟨rfl, by simpa using hε⟩, fun p hp ↦ ?_, ?_⟩
    · cases p with
      | bot => exact hp.elim
      | top => exact hp.elim
      | sp k t =>
        obtain ⟨rfl, ht⟩ := hp
        exact hball ht
    · have : T2Space (mkSet False False fun k t ↦ k = i ∧ dist (t : ℝ) (s : ℝ) < ε) :=
        t2Space_of_notMem_pole (Or.inl False.elim)
      refine arcSub fun x hx y hy hxy ↦ ?_
      have hspine (z : Pt) (hz : z ∈ mkSet False False fun k t ↦ k = i ∧
          dist (t : ℝ) (s : ℝ) < ε) : G i (pos z) = z ∧ pos z ∈ Ioo (0 : ℝ) 1 ∧
          dist (pos z) (s : ℝ) < ε := by
        cases z with
        | bot => exact hz.elim
        | top => exact hz.elim
        | sp k t =>
          obtain ⟨rfl, ht⟩ := hz
          exact ⟨gMem k t.property, t.property, ht⟩
      obtain ⟨hxG, hxI, hxd⟩ := hspine x hx
      obtain ⟨hyG, hyI, hyd⟩ := hspine y hy
      refine segArc i hxy hxG hyG fun v hv ↦ ?_
      rw [Real.dist_eq, abs_lt] at hxd hyd
      have hvI : v ∈ Ioo (0 : ℝ) 1 := by
        rw [mem_uIcc] at hv
        rcases hv with h | h
        · exact ⟨hxI.1.trans_le h.1, h.2.trans_lt hyI.2⟩
        · exact ⟨hyI.1.trans_le h.1, h.2.trans_lt hxI.2⟩
      rw [gMem i hvI]
      refine ⟨rfl, ?_⟩
      change dist v (s : ℝ) < ε
      rw [Real.dist_eq, abs_lt]
      rw [mem_uIcc] at hv
      rcases hv with h | h
      · constructor <;> linarith [h.1, h.2]
      · constructor <;> linarith [h.1, h.2]

/-! ### Not KC -/

/-- The midpoint of spine `i`. -/
noncomputable def mid (i : ℝ) : Pt := .sp i ⟨1 / 2, by norm_num, by norm_num⟩

theorem notKCSpace : ¬ KCSpace Pt := by
  intro hKC
  have hcpt : IsCompact (insert Pt.top (range mid)) := by
    refine Tendsto.isCompact_insert_range_of_cofinite ?_
    refine (nhds_basis_opens Pt.top).tendsto_right_iff.2 fun U ⟨hUt, hU⟩ ↦ ?_
    exact mem_of_superset (hU.2.2 hUt).2.compl_mem_cofinite fun i hi ↦ by
      by_contra h
      exact hi ⟨_, h⟩
  have hcl := (KCSpace.isClosed_of_isCompact _ hcpt).isOpen_compl
  have hbot : Pt.bot ∈ (insert Pt.top (range mid))ᶜ := by
    rintro (h | ⟨i, h⟩) <;> cases h
  obtain ⟨-, hc⟩ := hcl.2.1 hbot
  obtain ⟨i, hi⟩ : ∃ i, i ∉ exc (insert Pt.top (range mid))ᶜ := by
    by_contra h
    push Not at h
    exact not_countable_univ (hc.mono fun i _ ↦ h i)
  exact (not_exists.1 hi ⟨1 / 2, by norm_num, by norm_num⟩) fun h ↦ h (Or.inr ⟨i, rfl⟩)

end TopologyByExample.IntervalSuspension

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.IrrationalCoordinatePlane
section _Consolidated_012

/-!
# The plane with rational-coordinate pairs removed

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Points of the real plane having at least one irrational coordinate. -/
def irrationalCoordinateSet : Set (ℝ × ℝ) := {p | Irrational p.1 ∨ Irrational p.2}

/-- The plane with the rational pairs removed, with its subspace topology. -/
abbrev IrrationalCoordinatePlane := ↥irrationalCoordinateSet

namespace IrrationalCoordinatePlane

/-- The defining subset is a countable intersection of open sets. -/
theorem isGδ_set : IsGδ irrationalCoordinateSet :=
  (IsGδ.setOfPred_irrational.preimage continuous_fst).union
    (IsGδ.setOfPred_irrational.preimage continuous_snd)

/-- The subspace admits a compatible complete metric and is second countable. -/
instance : PolishSpace IrrationalCoordinatePlane := isGδ_set.polishSpace

/-- Rectangles with rational pairs removed. -/
def frame (s t : Set ℝ) : Set (ℝ × ℝ) :=
  {p | p.1 ∈ s ∧ p.2 ∈ t ∧ (Irrational p.1 ∨ Irrational p.2)}

/-- A segment with a constant irrational first coordinate avoids every rational pair. -/
theorem segment_irrational_fst {x y : ℝ × ℝ} (h : x.1 = y.1) (hx : Irrational x.1) :
    segment ℝ x y ⊆ irrationalCoordinateSet := by
  rintro z ⟨a, b, _, _, hab, rfl⟩
  left
  change Irrational (a * x.1 + b * y.1)
  simpa only [← h, ← add_mul, hab, one_mul] using hx

/-- A segment with a constant irrational second coordinate avoids every rational pair. -/
theorem segment_irrational_snd {x y : ℝ × ℝ} (h : x.2 = y.2) (hx : Irrational x.2) :
    segment ℝ x y ⊆ irrationalCoordinateSet := by
  rintro z ⟨a, b, _, _, hab, rfl⟩
  right
  change Irrational (a * x.2 + b * y.2)
  simpa only [← h, ← add_mul, hab, one_mul] using hx

/-- Coordinate segments inside a convex rectangle remain in that rectangle. -/
theorem segment_frame {s t : Set ℝ} (hs : Convex ℝ s) (ht : Convex ℝ t)
    {x y : frame s t}
    (hirr : segment ℝ (x : ℝ × ℝ) (y : ℝ × ℝ) ⊆ irrationalCoordinateSet) :
    segment ℝ (x : ℝ × ℝ) (y : ℝ × ℝ) ⊆ frame s t := by
  intro p hp
  have hrect := (hs.prod ht).segment_subset ⟨x.property.1, x.property.2.1⟩
    ⟨y.property.1, y.property.2.1⟩ hp
  exact ⟨hrect.1, hrect.2, hirr hp⟩

/-- Every such convex rectangle containing an irrational grid point is arc connected. -/
theorem injectivelyPathConnectedSpace_frame {s t : Set ℝ} (hs : Convex ℝ s) (ht : Convex ℝ t)
    {a b : ℝ} (ha : a ∈ s) (hb : b ∈ t) (hia : Irrational a) (hib : Irrational b) :
    InjectivelyPathConnectedSpace (frame s t) := by
  let hub : frame s t := ⟨(a, b), ha, hb, Or.inl hia⟩
  have hj (x : frame s t) : ArcJoined x hub := by
    rcases x.property.2.2 with hx | hx
    · let elbow : frame s t := ⟨(x.val.1, b), x.property.1, hb, Or.inl hx⟩
      have h1 : ArcJoined x elbow := arcJoined_of_segment_subset
        (segment_frame hs ht (segment_irrational_fst rfl hx))
      have h2 : ArcJoined elbow hub := arcJoined_of_segment_subset
        (segment_frame hs ht (segment_irrational_snd rfl hib))
      exact h1.trans h2
    · let elbow : frame s t := ⟨(a, x.val.2), ha, x.property.2.1, Or.inl hia⟩
      have h1 : ArcJoined x elbow := arcJoined_of_segment_subset
        (segment_frame hs ht (segment_irrational_snd rfl hx))
      have h2 : ArcJoined elbow hub := arcJoined_of_segment_subset
        (segment_frame hs ht (segment_irrational_fst rfl hia))
      exact h1.trans h2
  exact ⟨fun x y ↦ (hj x).trans (hj y).symm⟩

end IrrationalCoordinatePlane
end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.IrrationalCoordinateArcs
section _Consolidated_013

/-!
# Global and local arcs in the irrational-coordinate plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.IrrationalCoordinatePlane

/-- The irrational-coordinate plane is nonempty. -/
instance : Nonempty IrrationalCoordinatePlane := by
  obtain ⟨a, ha, _⟩ := exists_irrational_btwn (show (0 : ℝ) < 1 by norm_num)
  exact ⟨⟨(a, 0), Or.inl ha⟩⟩

/-- The irrational-coordinate plane is arc connected. -/
instance : InjectivelyPathConnectedSpace IrrationalCoordinatePlane := by
  obtain ⟨a, ha, _⟩ := exists_irrational_btwn (show (0 : ℝ) < 1 by norm_num)
  have he : frame univ univ = irrationalCoordinateSet := by
    ext p
    simp [frame, irrationalCoordinateSet]
  change InjectivelyPathConnectedSpace irrationalCoordinateSet
  rw [← he]
  exact injectivelyPathConnectedSpace_frame convex_univ convex_univ (mem_univ a) (mem_univ a) ha ha

/-- The trace of a rectangle containing an irrational grid point is arc connected. -/
theorem injectivelyPathConnectedSpace_rectangle {s t : Set ℝ} (hs : Convex ℝ s) (ht : Convex ℝ t)
    {a b : ℝ} (ha : a ∈ s) (hb : b ∈ t) (hia : Irrational a) (hib : Irrational b) :
    InjectivelyPathConnectedSpace {p : IrrationalCoordinatePlane | p.val.1 ∈ s ∧ p.val.2 ∈ t} := by
  let V : Set IrrationalCoordinatePlane := {p | p.val.1 ∈ s ∧ p.val.2 ∈ t}
  let e := IsEmbedding.subtypeVal.homeomorphImage V
  apply (Homeomorph.injectivelyPathConnectedSpace_iff e).mpr
  have he : Subtype.val '' V = frame s t := by
    ext p
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨hx.1, hx.2, x.property⟩
    · rintro ⟨hp, hq, hi⟩
      exact ⟨⟨p, hi⟩, ⟨hp, hq⟩, rfl⟩
  rw [he]
  exact injectivelyPathConnectedSpace_frame hs ht ha hb hia hib

/-- Small open rectangles give a basis of arc-connected neighbourhoods. -/
instance : LocallyInjectivelyPathConnectedSpace IrrationalCoordinatePlane := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨W, hW, hWU⟩ := isOpen_induced_iff.mp hU
  have hxW : x.val ∈ W := by change x ∈ Subtype.val ⁻¹' W; rwa [hWU]
  obtain ⟨s, t, hs, ht, hxs, hxt, hst⟩ := isOpen_prod_iff.mp hW x.val.1 x.val.2 hxW
  obtain ⟨l, r, hxlr, hlr⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hs.mem_nhds hxs)
  obtain ⟨d, u, hxdu, hdu⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ht.mem_nhds hxt)
  let V : Set IrrationalCoordinatePlane := {p | p.val.1 ∈ Ioo l r ∧ p.val.2 ∈ Ioo d u}
  have hVo : IsOpen V := (isOpen_Ioo.prod isOpen_Ioo).preimage continuous_subtypeVal
  refine ⟨V, hVo, ⟨hxlr, hxdu⟩, ?_, ?_⟩
  · intro p hp
    rw [← hWU]
    exact hst ⟨hlr hp.1, hdu hp.2⟩
  · obtain ⟨a, ha, hal, har⟩ := exists_irrational_btwn (hxlr.1.trans hxlr.2)
    obtain ⟨b, hb, hbd, hbu⟩ := exists_irrational_btwn (hxdu.1.trans hxdu.2)
    exact injectivelyPathConnectedSpace_rectangle (convex_Ioo l r) (convex_Ioo d u)
      ⟨hal, har⟩ ⟨hbd, hbu⟩ ha hb

end TopologyByExample.IrrationalCoordinatePlane

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.IrrationalCoordinateCategory
section _Consolidated_014

/-!
# Compactness and category of the irrational-coordinate plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.IrrationalCoordinatePlane

/-- The irrational-coordinate plane is dense in the real plane. -/
theorem dense_set : Dense irrationalCoordinateSet := by
  have h : Dense ({x : ℝ | Irrational x} ×ˢ (univ : Set ℝ)) :=
    dense_irrational.prod dense_univ
  have hsub : ({x : ℝ | Irrational x} ×ˢ (univ : Set ℝ)) ⊆ irrationalCoordinateSet := by
    intro p hp
    exact Or.inl hp.1
  exact Dense.mono hsub h

/-- The rational pairs are also dense in the real plane. -/
theorem dense_compl : Dense irrationalCoordinateSetᶜ := by
  apply (Rat.denseRange_cast.prodMap Rat.denseRange_cast).mono
  rintro p ⟨⟨a, b⟩, rfl⟩ hp
  rcases hp with hp | hp
  · exact a.not_irrational hp
  · exact b.not_irrational hp

/-- No compact subset contains a neighbourhood of any point. -/
theorem not_mem_nhds_of_isCompact {K : Set IrrationalCoordinatePlane}
    (hK : IsCompact K) (x : IrrationalCoordinatePlane) : K ∉ 𝓝 x := by
  intro hx
  obtain ⟨t, ht, htK⟩ := (mem_nhds_subtype _ _ _).mp hx
  obtain ⟨U, hUt, hU, hxU⟩ := mem_nhds_iff.mp ht
  have hc : IsClosed (Subtype.val '' K : Set (ℝ × ℝ)) :=
    (hK.image continuous_subtypeVal).isClosed
  have hsub : U ⊆ Subtype.val '' K := by
    calc
      U ⊆ closure (U ∩ irrationalCoordinateSet) := dense_set.open_subset_closure_inter hU
      _ ⊆ Subtype.val '' K := closure_minimal (fun y hy ↦
        ⟨⟨y, hy.2⟩, htK (hUt hy.1), rfl⟩) hc
  obtain ⟨y, hyU, hyC⟩ := dense_compl.inter_open_nonempty U hU ⟨x.val, hxU⟩
  obtain ⟨z, _, hz⟩ := hsub hyU
  exact hyC (hz ▸ z.property)

/-- Every compact subset has empty interior. -/
theorem interior_compact_eq_empty {K : Set IrrationalCoordinatePlane} (hK : IsCompact K) :
    interior K = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  exact not_mem_nhds_of_isCompact hK x (mem_interior_iff_mem_nhds.mp hx)

/-- The space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace IrrationalCoordinatePlane := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty IrrationalCoordinatePlane)
  obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
  exact not_mem_nhds_of_isCompact hK x hx

/-- The space is of second category. -/
theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set IrrationalCoordinatePlane) :=
  not_isMeagre_of_isOpen isOpen_univ univ_nonempty

/-- The space is not a countable union of compact subsets. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace IrrationalCoordinatePlane := by
  intro h
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering
    (X := IrrationalCoordinatePlane)
  apply not_isMeagre_univ
  rw [← hcover]
  apply isMeagre_iUnion
  intro n
  apply IsNowhereDense.isMeagre
  change interior (closure (K n)) = ∅
  rw [(hK n).isClosed.closure_eq]
  exact interior_compact_eq_empty (hK n)

end TopologyByExample.IrrationalCoordinatePlane

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.IrrationalCoordinateProperties
section _Consolidated_015

/-!
# Cardinality of the irrational-coordinate plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.IrrationalCoordinatePlane

/-- Fixing an irrational coordinate embeds a real line in the underlying set. -/
theorem exists_injective_real :
    ∃ f : ℝ → IrrationalCoordinatePlane, Function.Injective f := by
  obtain ⟨a, ha, _⟩ := exists_irrational_btwn (show (0 : ℝ) < 1 by norm_num)
  refine ⟨fun r ↦ ⟨(a, r), Or.inl ha⟩, ?_⟩
  intro r s hrs
  exact congrArg (fun p : IrrationalCoordinatePlane ↦ p.val.2) hrs

/-- The plane has at least two points. -/
instance : Nontrivial IrrationalCoordinatePlane := by
  obtain ⟨f, hf⟩ := exists_injective_real
  exact hf.nontrivial

/-- The plane has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum IrrationalCoordinatePlane := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨f, hf⟩ := exists_injective_real
  simpa only [mk_real] using mk_le_of_injective hf

end TopologyByExample.IrrationalCoordinatePlane

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.ModifiedFort
section _Consolidated_016

/-!
# The modified Fort space

The *modified Fort space* on a set `X` is `X` with two new points `∞₀` and `∞₁` adjoined: every
subset of `X` is open, and a set containing `∞₀` or `∞₁` is open if it contains all but finitely
many points of `X`. We index the two new points by `Bool`.

Every point of `X` is clopen, and the space is compact (a member of a cover containing `∞₀` leaves
out finitely many points), T₁ and scattered. Every neighbourhood of a new point is cofinite, so an
injective sequence of points of `X` converges to both new points; in particular, for infinite `X`
the new points have no disjoint neighbourhoods, and the space is not Hausdorff. It is
Fréchet–Urysohn: a new point in the closure of a set not containing it is the limit of an injective
sequence in the set. For infinite `X`, a regular open set containing one new point contains the
other, so the space is not semiregular, and splitting `X` into two infinite sets `A` and `B`, the
closure of the open set `A` is `A` with both new points, which is not open: the space is not
extremally disconnected. For uncountable `X` it is not first countable and does not satisfy the
countable chain condition. Leaving out one new point gives an open subspace homeomorphic to the
Fort space on `X`.

## Main definitions

* `TopologyByExample.ModifiedFort X`: the modified Fort space on `X`, with its topology.
* `TopologyByExample.ModifiedFort.infty`: the two new points.
* `TopologyByExample.ModifiedFort.some`: the inclusion of `X`, also available as a coercion.

## Main statements

* `TopologyByExample.ModifiedFort.isOpen_iff`, `TopologyByExample.ModifiedFort.mem_nhds_infty_iff`:
  the open sets, and the neighbourhoods of the new points.
* `TopologyByExample.ModifiedFort.compactSpace`, `TopologyByExample.ModifiedFort.t1Space`,
  `TopologyByExample.ModifiedFort.scatteredSpace`,
  `TopologyByExample.ModifiedFort.frechetUrysohnSpace`: compact, T₁, scattered and
  Fréchet–Urysohn for every `X`.
* `TopologyByExample.ModifiedFort.not_semiregularSpace`,
  `TopologyByExample.ModifiedFort.not_extremallyDisconnected`: for infinite `X`, neither
  semiregular nor extremally disconnected.
* `TopologyByExample.ModifiedFort.not_firstCountableTopology`,
  `TopologyByExample.ModifiedFort.not_countableChainCondition`: for uncountable `X`, not first
  countable, and the countable chain condition fails.
* `TopologyByExample.ModifiedFort.tendsto_infty_of_injective`: an injective sequence converges to
  both new points.
* `TopologyByExample.ModifiedFort.nonempty_inter_of_infty_mem`: for infinite `X`, every open set
  containing one new point meets every open set containing the other.
* `TopologyByExample.ModifiedFort.exists_homeomorph_onePoint`: leaving out one new point gives the
  Fort space on `X`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 27.

## Tags

modified Fort space, Fort space, not Hausdorff, not semiregular, Fréchet–Urysohn

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The modified Fort space on `X`: `X` with two new points adjoined, the subsets of `X` open and
a set containing a new point open if it contains all but finitely many points of `X`. The topology
is the instance `ModifiedFort.instTopologicalSpace`. -/
def ModifiedFort (X : Type*) : Type _ := X ⊕ Bool

namespace ModifiedFort

variable {X : Type*}

/-- The inclusion of `X` in the modified Fort space. -/
@[coe, match_pattern] def some : X → ModifiedFort X := Sum.inl

/-- The two new points of the modified Fort space. -/
@[match_pattern] def infty : Bool → ModifiedFort X := Sum.inr

/-- The points of `X` are points of the modified Fort space. -/
instance : CoeTC X (ModifiedFort X) := ⟨some⟩

/-- The modified Fort space always has a point. -/
instance : Inhabited (ModifiedFort X) := ⟨infty false⟩

/-- Recursor for `ModifiedFort` using the forms `↑x` and `infty b`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : ModifiedFort X → Sort*} (coe : ∀ x : X, C x) (infty : ∀ b, C (infty b)) :
    ∀ z : ModifiedFort X, C z
  | Sum.inl x => coe x
  | Sum.inr b => infty b

/-- The inclusion of `X` in the modified Fort space is injective. -/
theorem some_injective : Function.Injective (some : X → ModifiedFort X) :=
  Sum.inl_injective

/-- Two points of `X` are equal in the modified Fort space if and only if they are equal. -/
@[simp, norm_cast]
theorem some_inj {x y : X} : (x : ModifiedFort X) = y ↔ x = y :=
  some_injective.eq_iff

/-- The two new points are distinct. -/
@[simp]
theorem infty_inj {b c : Bool} : (infty b : ModifiedFort X) = infty c ↔ b = c :=
  Sum.inr_injective.eq_iff

/-- A point of `X` is not a new point. -/
@[simp]
theorem some_ne_infty (x : X) (b : Bool) : (x : ModifiedFort X) ≠ infty b :=
  nofun

/-- A new point is not a point of `X`. -/
@[simp]
theorem infty_ne_some (x : X) (b : Bool) : infty b ≠ (x : ModifiedFort X) :=
  nofun

/-- The trace on `X` of a singleton of a point of `X`. -/
@[simp]
theorem preimage_some_singleton_some (x : X) : some ⁻¹' {(x : ModifiedFort X)} = {x} := by
  ext
  simp

/-- The trace on `X` of a new point is empty. -/
@[simp]
theorem preimage_some_singleton_infty (b : Bool) :
    some ⁻¹' {(infty b : ModifiedFort X)} = ∅ := by
  ext
  simp

/-- The topology of the modified Fort space: a set is open if, when it contains a new point, its
complement is finite. -/
instance instTopologicalSpace : TopologicalSpace (ModifiedFort X) where
  IsOpen s := ∀ b, infty b ∈ s → (some ⁻¹' s)ᶜ.Finite
  isOpen_univ _ _ := by simp
  isOpen_inter s t hs ht b := fun ⟨hbs, hbt⟩ ↦ by
    rw [preimage_inter, compl_inter]
    exact (hs b hbs).union (ht b hbt)
  isOpen_sUnion S hS b hb := by
    obtain ⟨s, hsS, hbs⟩ := mem_sUnion.1 hb
    exact (hS s hsS b hbs).subset
      (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hsS)))

/-- A set is open if and only if, when it contains a new point, its trace on `X` has finite
complement. -/
theorem isOpen_iff {s : Set (ModifiedFort X)} :
    IsOpen s ↔ ∀ b, infty b ∈ s → (some ⁻¹' s)ᶜ.Finite :=
  Iff.rfl

/-- A set whose trace on `X` has finite complement is open. -/
theorem isOpen_of_finite_compl {s : Set (ModifiedFort X)} (hs : (some ⁻¹' s)ᶜ.Finite) :
    IsOpen s :=
  fun _ _ ↦ hs

/-- Every subset of `X` is open. -/
theorem isOpen_image_some (A : Set X) : IsOpen (some '' A : Set (ModifiedFort X)) := by
  rintro b ⟨x, -, hx⟩
  exact absurd hx (some_ne_infty x b)

/-- Every point of `X` is isolated. -/
theorem isOpen_singleton_some (x : X) :
    IsOpen ({(x : ModifiedFort X)} : Set (ModifiedFort X)) := by
  simpa using isOpen_image_some (X := X) {x}

/-- The modified Fort space is T₁: the complement of a singleton has a trace with at most one
point missing. -/
instance t1Space : T1Space (ModifiedFort X) :=
  ⟨fun z ↦ by
    refine isOpen_compl_iff.1 (isOpen_of_finite_compl ?_)
    cases z with
    | coe x => simp
    | infty b => simp⟩

/-- The neighbourhoods of a new point are the sets containing it whose trace on `X` has finite
complement; all of them are open. -/
theorem mem_nhds_infty_iff {b : Bool} {s : Set (ModifiedFort X)} :
    s ∈ 𝓝 (infty b) ↔ infty b ∈ s ∧ (some ⁻¹' s)ᶜ.Finite := by
  refine ⟨fun hs ↦ ?_, fun ⟨hb, hc⟩ ↦ (isOpen_of_finite_compl hc).mem_nhds hb⟩
  obtain ⟨t, hts, ht, hbt⟩ := mem_nhds_iff.1 hs
  exact ⟨hts hbt, (ht b hbt).subset (compl_subset_compl.2 (preimage_mono hts))⟩

/-- Every neighbourhood of a new point is cofinite. -/
theorem cofinite_le_nhds_infty (b : Bool) : (cofinite : Filter (ModifiedFort X)) ≤ 𝓝 (infty b) := by
  intro s hs
  obtain ⟨hb, hfin⟩ := mem_nhds_infty_iff.1 hs
  rw [mem_cofinite]
  refine ((hfin.image some).union (finite_singleton (infty (!b)))).subset fun z hz ↦ ?_
  cases z with
  | coe x => exact Or.inl ⟨x, hz, rfl⟩
  | infty c =>
    refine Or.inr ?_
    cases b <;> cases c <;> simp_all

/-- **Injective sequences converge to both new points.** -/
theorem tendsto_infty_of_injective {u : ℕ → ModifiedFort X} (hu : u.Injective) (b : Bool) :
    Tendsto u atTop (𝓝 (infty b)) := by
  rw [← Nat.cofinite_eq_atTop]
  exact hu.tendsto_cofinite.mono_right (cofinite_le_nhds_infty b)

/-- The modified Fort space is compact: a member of an open cover containing a new point leaves
out only finitely many points. -/
instance compactSpace : CompactSpace (ModifiedFort X) := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcover ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover (mem_univ (infty false)))
  have hc : ((U i)ᶜ).Finite := by
    refine (((hU i false hi).image some).union (finite_singleton (infty true))).subset
      fun z hz ↦ ?_
    cases z with
    | coe x => exact Or.inl ⟨x, hz, rfl⟩
    | infty b =>
      cases b
      · exact absurd hi hz
      · exact Or.inr rfl
  obtain ⟨t, ht⟩ := hc.isCompact.elim_finite_subcover U hU fun z _ ↦ hcover (mem_univ z)
  refine ⟨insert i t, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hz⟩
  · obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.1 (ht hz)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hzj⟩

/-- The modified Fort space is scattered: a point of `X` is isolated in every set containing it,
and in a set of new points each is isolated, since the complement of the other is open. -/
instance scatteredSpace : ScatteredSpace (ModifiedFort X) := by
  refine ⟨fun s hs ↦ eq_empty_iff_forall_notMem.2 fun z hz ↦ ?_⟩
  have hsome (x : X) (hx : (x : ModifiedFort X) ∈ s) : False := by
    obtain ⟨y, ⟨hy, -⟩, hne⟩ :=
      accPt_iff_nhds.1 (hs _ hx) _ ((isOpen_singleton_some x).mem_nhds rfl)
    exact hne hy
  cases z with
  | coe x => exact hsome x hz
  | infty b =>
    obtain ⟨y, ⟨hy, hys⟩, hne⟩ := accPt_iff_nhds.1 (hs _ hz) _
      (isOpen_compl_singleton.mem_nhds (by cases b <;> simp : infty b ≠ infty (!b)))
    cases y with
    | coe x => exact hsome x hys
    | infty c => cases b <;> cases c <;> simp_all

/-- The modified Fort space is Fréchet–Urysohn: a point of `X` in the closure of a set lies in it,
and a new point in the closure of a set not containing it is the limit of an injective sequence of
points of the set, since the set contains infinitely many points of `X`. -/
instance frechetUrysohnSpace : FrechetUrysohnSpace (ModifiedFort X) := by
  refine ⟨fun s z hz ↦ ?_⟩
  by_cases hzs : z ∈ s
  · exact ⟨fun _ ↦ z, fun _ ↦ hzs, tendsto_const_nhds⟩
  cases z with
  | coe x =>
    obtain ⟨_, rfl, hxs⟩ := mem_closure_iff.1 hz _ (isOpen_singleton_some x) rfl
    exact absurd hxs hzs
  | infty b =>
    have hinf : (some ⁻¹' s).Infinite := by
      intro hfin
      have htr : some ⁻¹' (some '' (some ⁻¹' s)ᶜ ∪ {infty b}) = (some ⁻¹' s)ᶜ := by
        ext
        simp
      obtain ⟨y, hyV, hys⟩ := mem_closure_iff.1 hz (some '' (some ⁻¹' s)ᶜ ∪ {infty b})
        (isOpen_of_finite_compl (by rwa [htr, compl_compl])) (Or.inr rfl)
      rcases hyV with ⟨x, hx, rfl⟩ | rfl
      exacts [hx hys, hzs hys]
    have := hinf.to_subtype
    let e := Infinite.natEmbedding (some ⁻¹' s)
    refine ⟨fun n ↦ some (e n), fun n ↦ (e n).property, tendsto_infty_of_injective ?_ b⟩
    exact some_injective.comp (Subtype.val_injective.comp e.injective)

/-- A new point lies in the closure of every infinite set of points of `X`. -/
theorem infty_mem_closure {A : Set X} (hA : A.Infinite) (b : Bool) :
    infty b ∈ closure (some '' A : Set (ModifiedFort X)) := by
  refine mem_closure_iff.2 fun U hU hb ↦ ?_
  obtain ⟨x, hxA, hxU⟩ := (hA.sdiff (hU b hb)).nonempty
  exact ⟨x, not_not.1 hxU, x, hxA, rfl⟩

section Infinite

variable [Infinite X]

/-- **The new points have no disjoint neighbourhoods.** For infinite `X`, every open set containing
one new point meets every open set containing the other: both contain all but finitely many points
of `X`. -/
theorem nonempty_inter_of_infty_mem {U V : Set (ModifiedFort X)} (hU : IsOpen U) (hV : IsOpen V)
    (h₀ : infty false ∈ U) (h₁ : infty true ∈ V) : (U ∩ V).Nonempty := by
  obtain ⟨x, hx⟩ := ((hU false h₀).union (hV true h₁)).infinite_compl.nonempty
  rw [compl_union, compl_compl, compl_compl] at hx
  exact ⟨x, hx⟩

/-- For infinite `X` the modified Fort space is not semiregular: a regular open set containing
`infty false` contains `infty true`, since the union of the set and `infty true` is open and lies
in its closure. -/
theorem not_semiregularSpace : ¬SemiregularSpace (ModifiedFort X) := by
  intro h
  obtain ⟨v, hv, hfv, hvsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (a := infty false) (u := {infty true}ᶜ) (by simp) isOpen_compl_singleton
  have hv' : interior (closure v) = v := hv
  have hvo : IsOpen v := hv' ▸ isOpen_interior
  have hcl : infty true ∈ closure v := by
    refine mem_closure_iff.2 fun t ht htrue ↦ ?_
    simpa [inter_comm] using nonempty_inter_of_infty_mem hvo ht hfv htrue
  have htr : some ⁻¹' insert (infty true) v = some ⁻¹' v := by
    ext
    simp
  have hW : IsOpen (insert (infty true) v) :=
    isOpen_of_finite_compl (htr ▸ hvo false hfv)
  have : infty true ∈ v := hv' ▸
    interior_maximal (insert_subset hcl subset_closure) hW (mem_insert _ _)
  exact hvsub this rfl

/-- For infinite `X` the modified Fort space is not extremally disconnected: if `X` is the union of
two disjoint infinite sets `A` and `B`, the closure of the open set `A` contains the new points but
no point of `B`, so it is not open. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected (ModifiedFort X) := by
  intro h
  obtain ⟨e⟩ := nonempty_sum_self_equiv X
  have hinf {f : X → X} (hf : f.Injective) : (range f).Infinite := infinite_range_of_injective hf
  set A := range (e ∘ Sum.inl)
  have hc := h.open_closure (some '' A) (isOpen_image_some A) false
    (infty_mem_closure (hinf (e.injective.comp Sum.inl_injective)) false)
  refine hinf (e.injective.comp Sum.inr_injective) (hc.subset ?_)
  rintro _ ⟨y, rfl⟩ hy
  obtain ⟨_, hxo, x, ⟨w, hw⟩, rfl⟩ := mem_closure_iff.1 (hy : _ ∈ closure (some '' A)) _
    (isOpen_singleton_some (e (Sum.inr y))) rfl
  rw [mem_singleton_iff, some_inj, ← hw] at hxo
  exact Sum.inl_ne_inr (e.injective hxo)

end Infinite

section Uncountable

variable [Uncountable X]

/-- For uncountable `X` the modified Fort space is not first countable at a new point: the
neighbourhoods in a countable base would leave out only countably many points of `X`, and the
complement of a point not among them is a neighbourhood containing none of them. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (ModifiedFort X) := by
  intro _
  obtain ⟨V, hV⟩ := (𝓝 (infty false : ModifiedFort X)).exists_antitone_basis
  have hc : (⋃ n, (some ⁻¹' V n)ᶜ).Countable :=
    countable_iUnion fun n ↦ (mem_nhds_infty_iff.1 (hV.mem n)).2.countable
  obtain ⟨x, hx⟩ : (⋃ n, (some ⁻¹' V n)ᶜ)ᶜ.Nonempty := by
    by_contra h'
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h'
    rw [h', countable_univ_iff] at hc
    exact not_countable hc
  obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.1
    (isOpen_compl_singleton.mem_nhds (some_ne_infty x false).symm :
      {(x : ModifiedFort X)}ᶜ ∈ 𝓝 (infty false))
  exact hx (mem_iUnion.2 ⟨n, fun hxn ↦ hn hxn rfl⟩)

/-- For uncountable `X` the modified Fort space does not satisfy the countable chain condition: its
isolated points are uncountably many pairwise disjoint nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set (ModifiedFort X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hS := h (range fun x : X ↦ {(x : ModifiedFort X)})
    (by rintro _ ⟨x, rfl⟩; exact ⟨isOpen_singleton_some x, singleton_nonempty _⟩)
    (by
      rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
      exact disjoint_singleton.2 fun h ↦ hxy
        (show ({(x : ModifiedFort X)} : Set _) = {(y : ModifiedFort X)} by rw [h]))
  have := hS.preimage (f := fun x : X ↦ {(x : ModifiedFort X)})
    fun x y hxy ↦ some_injective (singleton_injective hxy)
  rw [preimage_range, countable_univ_iff] at this
  exact not_countable this

end Uncountable

/-! ### Leaving out one new point gives the Fort space -/

/-- The map from the Fort space on `X` onto the modified Fort space without `infty (!b)`: the
identity on `X`, and the point at infinity to `infty b`. -/
def ofOnePoint (b : Bool) (z : OnePoint X) : ModifiedFort X :=
  z.elim (infty b) some

/-- The map `ofOnePoint b` is injective. -/
theorem ofOnePoint_injective (b : Bool) : Function.Injective (ofOnePoint (X := X) b) := by
  intro z w h
  cases z using OnePoint.rec <;> cases w using OnePoint.rec <;>
    simp_all [ofOnePoint]

/-- The range of `ofOnePoint b` is everything but `infty (!b)`. -/
theorem range_ofOnePoint (b : Bool) : range (ofOnePoint (X := X) b) = {infty (!b)}ᶜ := by
  ext z
  cases z with
  | coe x => simpa using ⟨(x : OnePoint X), rfl⟩
  | infty c =>
    constructor
    · rintro ⟨w, hw⟩
      cases w using OnePoint.rec <;> cases b <;> simp_all [ofOnePoint]
    · intro hc
      refine ⟨OnePoint.infty, ?_⟩
      cases b <;> cases c <;> simp_all [ofOnePoint]

/-- The trace on `X` of the image of a set under `ofOnePoint b` is its trace on `X`. -/
theorem preimage_some_image_ofOnePoint (b : Bool) (s : Set (OnePoint X)) :
    some ⁻¹' (ofOnePoint b '' s) = ((↑) : X → OnePoint X) ⁻¹' s := by
  ext x
  constructor
  · rintro ⟨w, hw, hwx⟩
    cases w using OnePoint.rec
    · simp [ofOnePoint] at hwx
    · simp only [ofOnePoint, OnePoint.elim_some, some_inj] at hwx
      rwa [hwx] at hw
  · intro hx
    exact ⟨x, hx, rfl⟩

section OnePoint

variable [TopologicalSpace X] [DiscreteTopology X]

/-- The map `ofOnePoint b` is an open embedding: its open sets correspond, since the neighbourhoods
of the point at infinity of the Fort space and of `infty b` are the cofinite ones. -/
theorem isOpenEmbedding_ofOnePoint (b : Bool) : IsOpenEmbedding (ofOnePoint (X := X) b) := by
  refine .of_continuous_injective_isOpenMap ⟨fun t ht ↦ ?_⟩ (ofOnePoint_injective b) fun s hs ↦ ?_
  · rw [OnePoint.isOpen_def]
    refine ⟨fun hinf ↦ ?_, isOpen_discrete _⟩
    exact (isCompact_iff_finite.2 (ht b hinf))
  · intro c hc
    obtain ⟨w, hw, hwc⟩ := hc
    cases w using OnePoint.rec
    · rw [preimage_some_image_ofOnePoint]
      exact isCompact_iff_finite.1 ((OnePoint.isOpen_def.1 hs).1 hw)
    · exact absurd hwc (some_ne_infty _ c)

/-- **Leaving out one new point gives the Fort space.** For a discrete space `X`, the subspace of
the modified Fort space on `X` without `infty (!b)` is homeomorphic to the Fort space on `X` (the
one-point compactification of `X`), by a homeomorphism that is the identity on `X` and sends the
point at infinity to `infty b`. -/
theorem exists_homeomorph_onePoint (b : Bool) :
    ∃ e : OnePoint X ≃ₜ ({infty (!b)}ᶜ : Set (ModifiedFort X)),
      (e OnePoint.infty : ModifiedFort X) = infty b ∧
        ∀ x : X, (e x : ModifiedFort X) = x :=
  ⟨(isOpenEmbedding_ofOnePoint b).isEmbedding.toHomeomorph.trans
      (Homeomorph.setCongr (range_ofOnePoint b)), rfl, fun _ ↦ rfl⟩

end OnePoint

end ModifiedFort

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Spaces.MysiorPlane
section _Consolidated_017

/-!
# The Mysior plane

Off-axis points are isolated. At an axis point there are three approaching segments,
one vertical, one displaced by one, and one displaced by the square root of two.
This is the Mysior plane, distinct from the regular non-completely-regular Mysior space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology Filter TopologicalSpace
namespace TopologyByExample

/-- The underlying plane, with a topology defined below. -/
def MysiorPlane := ℝ × ℝ

namespace MysiorPlane

/-- A point with the given coordinates. -/
def point (a b : ℝ) : MysiorPlane := (a, b)

/-- Horizontal coordinate. -/
def horizontal (p : MysiorPlane) : ℝ := p.1
/-- Vertical coordinate. -/
def vertical (p : MysiorPlane) : ℝ := p.2
/-- A point on the horizontal axis. -/
def axis (x : ℝ) : MysiorPlane := (x, 0)

/-- A three-segment neighbourhood of an axis point. -/
def basic (x ε : ℝ) : Set MysiorPlane := {p |
  (horizontal p = x ∧ |vertical p| < ε) ∨
  (horizontal p = x + 1 + vertical p ∧ 0 < vertical p ∧ vertical p < ε) ∨
  (horizontal p = x + Real.sqrt 2 - vertical p ∧ vertical p < 0 ∧ -vertical p < ε)}

/-- Increasing the radius enlarges the basic set. -/
theorem basic_mono (x : ℝ) {ε δ : ℝ} (h : ε ≤ δ) : basic x ε ⊆ basic x δ := by
  rintro p (hp | hp | hp)
  · exact Or.inl ⟨hp.1, hp.2.trans_le h⟩
  · exact Or.inr (Or.inl ⟨hp.1, hp.2.1, hp.2.2.trans_le h⟩)
  · exact Or.inr (Or.inr ⟨hp.1, hp.2.1, hp.2.2.trans_le h⟩)

/-- An axis point lies in the basic set centred there. -/
theorem axis_mem_basic (x : ℝ) {ε : ℝ} (h : 0 < ε) : axis x ∈ basic x ε := by
  exact Or.inl ⟨rfl, by simpa [vertical, axis] using h⟩

/-- The only axis point in a basic set is its centre. -/
theorem axis_mem_basic_iff {x y ε : ℝ} (h : 0 < ε) : axis y ∈ basic x ε ↔ y = x := by
  change ((y = x ∧ |(0 : ℝ)| < ε) ∨
    (y = x + 1 + 0 ∧ 0 < (0 : ℝ) ∧ 0 < ε) ∨
    (y = x + Real.sqrt 2 - 0 ∧ (0 : ℝ) < 0 ∧ -0 < ε)) ↔ y = x
  simp [h]

/-- A set is open when it contains a basic neighbourhood of each of its axis points. -/
instance : TopologicalSpace MysiorPlane where
  IsOpen s := ∀ x, axis x ∈ s → ∃ ε > 0, basic x ε ⊆ s
  isOpen_univ := fun x _ => ⟨1, by norm_num, subset_univ _⟩
  isOpen_inter := by
    intro s t hs ht x hx
    obtain ⟨ε, hε, he⟩ := hs x hx.1
    obtain ⟨δ, hδ, hd⟩ := ht x hx.2
    exact ⟨min ε δ, lt_min hε hδ, fun p hp =>
      ⟨he (basic_mono x (min_le_left _ _) hp), hd (basic_mono x (min_le_right _ _) hp)⟩⟩
  isOpen_sUnion := by
    intro S hS x hx
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hx
    obtain ⟨ε, hε, he⟩ := hS s hs x hxs
    exact ⟨ε, hε, he.trans (subset_sUnion_of_mem hs)⟩

/-- Every basic neighbourhood is open. -/
theorem isOpen_basic (x : ℝ) {ε : ℝ} (h : 0 < ε) : IsOpen (basic x ε) := by
  intro y hy
  have : y = x := (axis_mem_basic_iff h).mp hy
  subst y
  exact ⟨ε, h, Subset.rfl⟩

/-- Off-axis points are isolated. -/
theorem isOpen_singleton {p : MysiorPlane} (hp : vertical p ≠ 0) :
    IsOpen ({p} : Set MysiorPlane) := by
  intro x hx
  have he : axis x = p := mem_singleton_iff.mp hx
  exact (hp (by rw [← he]; rfl)).elim

/-- Basic neighbourhoods have vertical coordinate smaller than their radius. -/
theorem abs_vertical_lt_of_mem_basic {x ε : ℝ} {p : MysiorPlane} (hp : p ∈ basic x ε) :
    |vertical p| < ε := by
  rcases hp with hp | hp | hp
  · exact hp.2
  · simpa [abs_of_pos hp.2.1] using hp.2.2
  · simpa [abs_of_neg hp.2.1] using hp.2.2

/-- The basic neighbourhoods form a local base at an axis point. -/
theorem hasBasis_axis (x : ℝ) : (𝓝 (axis x)).HasBasis (fun ε : ℝ => 0 < ε) (basic x) := by
  refine ⟨fun s => ⟨?_, ?_⟩⟩
  · intro hs
    obtain ⟨u, hus, hu, hxu⟩ := mem_nhds_iff.mp hs
    obtain ⟨ε, he, hε⟩ := hu x hxu
    exact ⟨ε, he, hε.trans hus⟩
  · rintro ⟨ε, he, hε⟩
    exact mem_of_superset ((isOpen_basic x he).mem_nhds (axis_mem_basic x he)) hε

/-- The Mysior plane is first countable. -/
instance : FirstCountableTopology MysiorPlane := by
  constructor
  intro p
  by_cases hp : vertical p = 0
  · have he : p = axis (horizontal p) := by
      change (p : ℝ × ℝ) = (p.1, 0)
      exact Prod.ext rfl hp
    rw [he]
    have h : (𝓝 (axis (horizontal p))).HasBasis (fun _ : ℕ => True)
        (fun n => basic (horizontal p) (1 / ((n : ℝ) + 1))) :=
      (hasBasis_axis _).to_hasBasis (fun ε hε => by
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        exact ⟨n, trivial, basic_mono _ hn.le⟩)
        (fun n _ => ⟨1 / ((n : ℝ) + 1), Nat.one_div_pos_of_nat, Subset.rfl⟩)
    exact h.isCountablyGenerated
  · have he : 𝓝 p = pure p := (isOpen_singleton_iff_nhds_eq_pure p).mp (isOpen_singleton hp)
    rw [he]
    infer_instance

/-- Every singleton is closed. -/
instance : T1Space MysiorPlane := by
  constructor
  intro p
  apply isOpen_compl_iff.mp
  intro x hx
  by_cases hp : vertical p = 0
  · refine ⟨1, by norm_num, ?_⟩
    intro q hq he
    have hqp : q = p := mem_singleton_iff.mp he
    subst q
    have haxis : p = axis (horizontal p) := by
      change (p : ℝ × ℝ) = (p.1, 0)
      exact Prod.ext rfl hp
    have hpx : horizontal p = x := (axis_mem_basic_iff (by norm_num)).mp (haxis ▸ hq)
    apply hx
    exact mem_singleton_iff.mpr (by rw [haxis, hpx])
  · refine ⟨|vertical p|, abs_pos.mpr hp, ?_⟩
    intro q hq he
    have hqp : q = p := mem_singleton_iff.mp he
    subst q
    exact (lt_irrefl _) (abs_vertical_lt_of_mem_basic hq)

/-- A point on the axis is determined by its horizontal coordinate. -/
theorem eq_axis_of_vertical_eq_zero {p : MysiorPlane} (hp : vertical p = 0) :
    p = axis (horizontal p) := Prod.ext rfl hp

/-- Every nonempty subset contains an isolated point in its subspace topology. -/
instance : ScatteredSpace MysiorPlane := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro s hs
  by_cases h : ∃ p ∈ s, vertical p ≠ 0
  · obtain ⟨p, hp, hpy⟩ := h
    exact ⟨p, hp, {p}, (isOpen_singleton hpy).mem_nhds rfl, inter_subset_left⟩
  · push Not at h
    obtain ⟨p, hp⟩ := hs
    have he := eq_axis_of_vertical_eq_zero (h p hp)
    refine ⟨p, hp, basic (horizontal p) 1, ?_, ?_⟩
    · exact (isOpen_basic _ (by norm_num)).mem_nhds (he ▸ axis_mem_basic _ (by norm_num))
    · intro q hq
      have hqe := eq_axis_of_vertical_eq_zero (h q hq.2)
      have hxy : horizontal q = horizontal p :=
        (axis_mem_basic_iff (by norm_num)).mp (hqe ▸ hq.1)
      exact mem_singleton_iff.mpr (by rw [hqe, he, hxy])

/-- Basic sets with different centres have finite intersection. -/
theorem finite_inter_basic {x y ε δ : ℝ} (hxy : x ≠ y) :
    (basic x ε ∩ basic y δ).Finite := by
  let t := Real.sqrt 2
  let A : Set MysiorPlane := {
    point x (x - y - 1), point x (y + t - x), point y (y - x - 1), point y (x + t - y),
    point (x + 1 + (y + t - x - 1) / 2) ((y + t - x - 1) / 2),
    point (y + 1 + (x + t - y - 1) / 2) ((x + t - y - 1) / 2)}
  apply (show A.Finite by dsimp [A]; simp).subset
  rintro p ⟨hp, hq⟩
  change horizontal p = x ∧ _ ∨ _ ∨ _ at hp
  change horizontal p = y ∧ _ ∨ _ ∨ _ at hq
  have hext (a b : ℝ) (ha : horizontal p = a) (hb : vertical p = b) :
      p = point a b := Prod.ext ha hb
  change p = _ ∨ p = _ ∨ p = _ ∨ p = _ ∨ p = _ ∨ p = _
  rcases hp with hp | hp | hp <;> rcases hq with hq | hq | hq
  · exact (hxy (hp.1.symm.trans hq.1)).elim
  · exact Or.inl (hext _ _ hp.1 (by linarith [hq.1]))
  · exact Or.inr (Or.inl (hext _ _ hp.1 (by dsimp [t]; linarith [hq.1])))
  · exact Or.inr (Or.inr (Or.inl (hext _ _ hq.1 (by linarith [hp.1]))))
  · exact (hxy (by linarith [hp.1, hq.1])).elim
  · right; right; right; right; left
    apply hext <;> dsimp [t] <;> linarith [hp.1, hq.1]
  · right; right; right; left
    exact hext _ _ hq.1 (by dsimp [t]; linarith [hp.1])
  · right; right; right; right; right
    apply hext <;> dsimp [t] <;> linarith [hp.1, hq.1]
  · exact (hxy (by linarith [hp.1, hq.1])).elim

/-- Basic neighbourhoods are closed. -/
theorem isClosed_basic (x : ℝ) {ε : ℝ} (hε : 0 < ε) : IsClosed (basic x ε) := by
  apply isOpen_compl_iff.mp
  intro y hy
  have hxy : x ≠ y := by
    intro h; subst y
    exact hy (axis_mem_basic x hε)
  have hfin := finite_inter_basic (ε := ε) (δ := 1) hxy
  have hopen : IsOpen (basic y 1 \ (basic x ε ∩ basic y 1)) :=
    (isOpen_basic y (by norm_num)).sdiff hfin.isClosed
  have hmem : axis y ∈ basic y 1 \ (basic x ε ∩ basic y 1) :=
    ⟨axis_mem_basic y (by norm_num), fun h => hy h.1⟩
  obtain ⟨δ, hδ, hsub⟩ := hopen y hmem
  exact ⟨δ, hδ, fun p hp hx => (hsub hp).2 ⟨hx, (hsub hp).1⟩⟩

/-- Clopen neighbourhoods give a zero-dimensional topology. -/
instance : ZeroDimensionalSpace MysiorPlane := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds
    (fun (s : Set MysiorPlane) (h : IsClopen s) => h.isOpen)
  intro p u hpu hu
  by_cases hp : vertical p = 0
  · have he := eq_axis_of_vertical_eq_zero hp
    obtain ⟨ε, hε, hsub⟩ := hu (horizontal p) (he ▸ hpu)
    exact ⟨basic (horizontal p) ε, ⟨isClosed_basic _ hε, isOpen_basic _ hε⟩,
      he ▸ axis_mem_basic _ hε, hsub⟩
  · exact ⟨{p}, ⟨isClosed_singleton, isOpen_singleton hp⟩, rfl,
      singleton_subset_iff.mpr hpu⟩

/-- An uncountable horizontal line of isolated points violates the countable chain condition. -/
theorem not_countableChainCondition :
    ¬ ∀ S : Set (Set MysiorPlane), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : ℝ → Set MysiorPlane := fun x => {point x 1}
  have hf : Function.Injective f := by
    intro x y hxy
    have hp := singleton_injective hxy
    exact congrArg horizontal hp
  have hc := h (range f) (by
    rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_singleton (by norm_num [point, vertical]), singleton_nonempty _⟩) (by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    exact disjoint_singleton.mpr (fun h => hne (congrArg singleton h)))
  have : (univ : Set ℝ).Countable :=
    countable_of_injective_of_countable_image hf.injOn (by simpa only [image_univ] using hc)
  exact not_countable_univ this

/-- The origin is not isolated. -/
theorem not_isOpen_singleton_axis : ¬ IsOpen ({axis 0} : Set MysiorPlane) := by
  intro h
  obtain ⟨ε, hε, he⟩ := h 0 rfl
  have hp : point 0 (ε / 2) ∈ basic 0 ε := by
    left
    exact ⟨rfl, by change |ε / 2| < ε; rw [abs_of_pos (half_pos hε)]; linarith⟩
  have hpoint := mem_singleton_iff.mp (he hp)
  have := congrArg vertical hpoint
  change ε / 2 = 0 at this
  linarith

/-- The plane is not discrete. -/
theorem not_discreteTopology : ¬ DiscreteTopology MysiorPlane := by
  intro h
  exact not_isOpen_singleton_axis (isOpen_discrete _)

/-- The plane has an isolated point. -/
theorem hasIsolatedPoint : HasIsolatedPoint MysiorPlane :=
  ⟨point 0 1, isOpen_singleton (by norm_num [point, vertical])⟩

instance : Nonempty MysiorPlane := ⟨axis 0⟩

/-- A point belongs to basic sets at only finitely many centres. -/
theorem finite_centres (p : MysiorPlane) (r : ℝ → ℝ) : {x | p ∈ basic x (r x)}.Finite := by
  apply (show ({horizontal p, horizontal p - 1 - vertical p,
    horizontal p - Real.sqrt 2 + vertical p} : Set ℝ).Finite by simp).subset
  intro x hx
  change x = _ ∨ x = _ ∨ x = _
  rcases hx with hx | hx | hx
  · exact Or.inl hx.1.symm
  · exact Or.inr (Or.inl (by linarith [hx.1]))
  · exact Or.inr (Or.inr (by linarith [hx.1]))

/-- The Mysior plane is metacompact. -/
instance : MetacompactSpace MysiorPlane := by
  classical
  constructor
  intro U hUo hU
  have ha : ∀ x : ℝ, ∃ ε > 0, ∃ u ∈ U, basic x ε ⊆ u := by
    intro x
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ (axis x))
    obtain ⟨ε, hε, he⟩ := hUo u hu x hxu
    exact ⟨ε, hε, u, hu, he⟩
  choose r hr u hu hru using ha
  let V : Set (Set MysiorPlane) := range (fun x => basic x (r x)) ∪
    (fun p => ({p} : Set MysiorPlane)) '' {p | vertical p ≠ 0}
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro v (⟨x, rfl⟩ | ⟨p, hp, rfl⟩)
    · exact isOpen_basic x (hr x)
    · exact isOpen_singleton hp
  · apply eq_univ_of_forall
    intro p
    by_cases hp : vertical p = 0
    · have he := eq_axis_of_vertical_eq_zero hp
      exact mem_sUnion.mpr ⟨basic (horizontal p) (r (horizontal p)),
        Or.inl (mem_range_self _), he ▸ axis_mem_basic _ (hr _)⟩
    · exact mem_sUnion.mpr ⟨{p}, Or.inr ⟨p, hp, rfl⟩, rfl⟩
  · intro p
    have hf : ((fun x => basic x (r x)) '' {x | p ∈ basic x (r x)} ∪
        {({p} : Set MysiorPlane)}).Finite :=
      (finite_centres p r).image _ |>.union (finite_singleton _)
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply hf.subset
    rintro v ⟨⟨v, hv⟩, hp, rfl⟩
    rcases hv with ⟨x, rfl⟩ | ⟨q, hq, rfl⟩
    · exact Or.inl ⟨x, hp, rfl⟩
    · have he : p = q := hp
      exact Or.inr (by simp only [mem_singleton_iff]; rw [he])
  · rintro v (⟨x, rfl⟩ | ⟨p, hp, rfl⟩)
    · exact ⟨u x, hu x, hru x⟩
    · obtain ⟨u, hu, hpu⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ p)
      exact ⟨u, hu, singleton_subset_iff.mpr hpu⟩

/-- Horizontal lines away from the axis are closed. -/
theorem isClosed_horizontal_one : IsClosed {p : MysiorPlane | vertical p = 1} := by
  apply isOpen_compl_iff.mp
  intro x _
  refine ⟨1, by norm_num, ?_⟩
  intro p hp he
  have hh := abs_vertical_lt_of_mem_basic hp
  change vertical p = 1 at he
  rw [he, abs_one] at hh
  exact (lt_irrefl _) hh

/-- The line at height one is a closed discrete set of continuum cardinality. -/
theorem closedDiscreteContinuum : ∃ s : Set MysiorPlane,
    IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := by
  let s : Set MysiorPlane := {p | vertical p = 1}
  refine ⟨s, isClosed_horizontal_one, ?_, ?_⟩
  · apply isDiscrete_iff_discreteTopology.mpr
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro p
    have hp : vertical (p : MysiorPlane) ≠ 0 := by rw [p.property]; norm_num
    have he : ({p} : Set s) = Subtype.val ⁻¹' ({(p : MysiorPlane)} : Set MysiorPlane) := by
      ext q
      exact ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩
    rw [he]
    exact (isOpen_singleton hp).preimage continuous_subtypeVal
  · let f : ℝ → s := fun x => ⟨point x 1, rfl⟩
    have hf : Function.Injective f := by
      intro x y h
      exact congrArg (fun p : s => horizontal p.val) h
    simpa only [Cardinal.mk_real] using Cardinal.mk_le_of_injective hf

/-- A set uniformly separated from the axis is closed. -/
theorem isClosed_of_vertical_bound {s : Set MysiorPlane} {δ : ℝ} (hδ : 0 < δ)
    (hs : ∀ p ∈ s, δ ≤ |vertical p|) : IsClosed s := by
  apply isOpen_compl_iff.mp
  intro x _
  refine ⟨δ, hδ, ?_⟩
  intro p hp hps
  exact (not_lt_of_ge (hs p hps)) (abs_vertical_lt_of_mem_basic hp)

/-- Every subset avoiding the axis is discrete. -/
theorem isDiscrete_of_vertical_ne_zero {s : Set MysiorPlane}
    (hs : ∀ p ∈ s, vertical p ≠ 0) : IsDiscrete s := by
  apply isDiscrete_iff_discreteTopology.mpr
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro p
  have he : ({p} : Set s) = Subtype.val ⁻¹' ({(p : MysiorPlane)} : Set MysiorPlane) := by
    ext q
    exact ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩
  rw [he]
  exact (isOpen_singleton (hs p p.property)).preimage continuous_subtypeVal

/-- No compact neighbourhood exists at the origin. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace MysiorPlane := by
  intro h
  obtain ⟨K, hK, hKn⟩ := h.exists_compact_mem_nhds (axis 0)
  obtain ⟨ε, hε, heK⟩ := (hasBasis_axis 0).mem_iff.mp hKn
  let s : Set MysiorPlane := (point 0) '' Ioo (ε / 2) ε
  have hsbound : ∀ p ∈ s, ε / 2 ≤ |vertical p| := by
    rintro p ⟨y, hy, rfl⟩
    change ε / 2 ≤ |y|
    exact hy.1.le.trans (le_abs_self y)
  have hsK : s ⊆ K := by
    rintro p ⟨y, hy, rfl⟩
    apply heK
    left
    refine ⟨rfl, ?_⟩
    change |y| < ε
    rw [abs_of_pos (by linarith [hy.1] : 0 < y)]
    exact hy.2
  have hsclosed := isClosed_of_vertical_bound (by linarith : 0 < ε / 2) hsbound
  have hsdiscrete := isDiscrete_of_vertical_ne_zero (s := s) (by
    intro p hp hzero
    have hb := hsbound p hp
    rw [hzero, abs_zero] at hb
    linarith)
  have hsfinite := (hK.of_isClosed_subset hsclosed hsK).finite hsdiscrete
  have hsinfinite : s.Infinite := by
    apply Set.Infinite.image ?_ ?_
    · intro x _ y _ hxy
      exact congrArg vertical hxy
    · exact Set.Ioo_infinite (by linarith)
  exact hsinfinite hsfinite

/-- A continuous unbounded real function, constant near the axis. -/
noncomputable def unboundedFunction : C(MysiorPlane, ℝ) where
  toFun p := if |vertical p| < 1 then 0 else horizontal p
  continuous_toFun := by
    apply continuous_def.mpr
    intro U _ x hx
    refine ⟨1, zero_lt_one, ?_⟩
    intro p hp
    have hx0 : (0 : ℝ) ∈ U := by
      change (if |(0 : ℝ)| < 1 then 0 else x) ∈ U at hx
      simpa using hx
    change (if |vertical p| < 1 then 0 else horizontal p) ∈ U
    simpa [abs_vertical_lt_of_mem_basic hp] using hx0

/-- The Mysior plane is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace MysiorPlane := by
  intro h
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range unboundedFunction).1
  have hm := hM (mem_range_self (point (M + 1) 1))
  change (if |(1 : ℝ)| < 1 then 0 else M + 1) ≤ M at hm
  norm_num at hm

/-- The underlying plane has continuum cardinality. -/
theorem cardinality_continuum : CardinalityContinuum MysiorPlane := by
  change Cardinal.mk (ℝ × ℝ) = Cardinal.continuum
  rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_continuum,
    Cardinal.continuum_mul_self]

end MysiorPlane
end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Spaces.MysiorPlaneCovering
section _Consolidated_018

/-!
# Closed sets on the axis of the Mysior plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.MysiorPlane

/-- Every subset of the axis is closed in the plane. -/
theorem isClosed_axis_image (s : Set ℝ) : IsClosed (axis '' s) := by
  rw [← isOpen_compl_iff]
  intro x hx
  refine ⟨1, by norm_num, ?_⟩
  rintro p hp ⟨y, hy, rfl⟩
  have hyx := (axis_mem_basic_iff (by norm_num : (0 : ℝ) < 1)).1 hp
  exact hx ⟨y, hy, congrArg axis hyx⟩

/-- An open neighbourhood of a Euclidean dense set of axis points has closure
containing a residual set of axis coordinates. -/
theorem eventually_axis_mem_closure {s : Set ℝ} (hd : Dense s)
    {G : Set MysiorPlane} (hG : IsOpen G) (hs : axis '' s ⊆ G) :
    ∀ᶠ x in residual ℝ, axis x ∈ closure G := by
  have hopen (q : s) : ∃ δ > 0, basic q δ ⊆ G := hG q (hs ⟨q, q.property, rfl⟩)
  choose δ hδ hsub using hopen
  let D (n : ℕ) : Set ℝ := ⋃ q : s, Ioo (q.val + 1) (q.val + 1 + min (δ q) (1 / (n + 1 : ℝ)))
  have hres (n : ℕ) : D n ∈ residual ℝ := by
    apply residual_of_dense_open (isOpen_iUnion fun _ ↦ isOpen_Ioo)
    apply dense_of_exists_between
    intro a b hab
    obtain ⟨q, hqs, haq, hqb⟩ := hd.exists_between (show a - 1 < b - 1 by linarith)
    let q' : s := ⟨q, hqs⟩
    have hpos : 0 < min (δ q') (1 / (n + 1 : ℝ)) := lt_min (hδ q') (by positivity)
    obtain ⟨z, hz₁, hz₂⟩ := exists_between (lt_min (show q + 1 < b by linarith)
      (show q + 1 < q + 1 + min (δ q') (1 / (n + 1 : ℝ)) by linarith))
    exact ⟨z, mem_iUnion.2 ⟨q', hz₁, lt_of_lt_of_le hz₂ (min_le_right _ _)⟩,
      (show a < q + 1 by linarith).trans hz₁, lt_of_lt_of_le hz₂ (min_le_left _ _)⟩
  filter_upwards [eventually_countable_forall.2 hres] with x hx
  refine (mem_closure_iff_nhds_basis' (hasBasis_axis x)).2 fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨q, hqx⟩ := mem_iUnion.1 (hx n)
  let t := x - (q.val + 1)
  have ht : 0 < t := sub_pos.2 hqx.1
  have htm : t < min (δ q) (1 / (n + 1 : ℝ)) := by
    have := hqx.2
    dsimp [t]
    linarith
  refine ⟨point x t, Or.inl ⟨rfl, ?_⟩, hsub q (Or.inr (Or.inl ⟨?_, ht, ?_⟩))⟩
  · change |t| < ε
    rw [abs_of_pos ht]
    exact (htm.trans_le (min_le_right _ _)).trans hn
  · change x = q.val + 1 + t
    dsimp [t]
    ring
  · exact htm.trans_le (min_le_left _ _)

/-- The rational and irrational parts of the horizontal axis cannot be separated. -/
theorem not_normalSpace : ¬ NormalSpace MysiorPlane := by
  intro hN
  let Q := range ((↑) : ℚ → ℝ)
  have hdisj : axis '' Q ⊆ (axis '' Qᶜ)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    have hyx : y = x := congrArg horizontal he
    exact hy (hyx.symm ▸ hx)
  obtain ⟨G, hG, hQG, hcl⟩ := normal_exists_closure_subset (isClosed_axis_image Q)
    (isClosed_axis_image Qᶜ).isOpen_compl hdisj
  obtain ⟨x, hxc, hxi⟩ := (dense_of_mem_residual
    ((eventually_axis_mem_closure Rat.denseRange_cast hG hQG).and
      eventually_residual_irrational)).nonempty
  exact hcl hxc ⟨x, hxi, rfl⟩

/-- The tails of an enumeration of the rational axis points violate the closed-set condition
for countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace MysiorPlane := by
  intro hcp
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  let f (n : ℕ) : ℝ := e n
  let S (n : ℕ) := range ((↑) : ℚ → ℝ) \ f '' Iio n
  let F (n : ℕ) := axis '' S n
  have hFc (n : ℕ) : IsClosed (F n) := isClosed_axis_image _
  have hd (n : ℕ) : Dense (S n) := Rat.denseRange_cast.sdiff_finite ((finite_Iio n).image f)
  have hFa : Antitone F := by
    intro m n hmn
    apply image_mono
    exact fun _ hx ↦ ⟨hx.1, fun hy ↦ hx.2 (image_mono (Iio_subset_Iio hmn) hy)⟩
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun p hp ↦ ?_
    obtain ⟨x, ⟨⟨q, rfl⟩, _⟩, rfl⟩ := mem_iInter.1 hp 0
    obtain ⟨k, rfl⟩ := he q
    obtain ⟨y, hy, hyq⟩ := mem_iInter.1 hp (k + 1)
    have heq := congrArg horizontal hyq
    exact hy.2 ⟨k, Nat.lt_succ_self k, (show y = f k from heq).symm⟩
  obtain ⟨G, hG, hFG, _, hcl⟩ := hcp.exists_open_iInter_closure_eq_empty hFc hFa hF
  have hr (n : ℕ) : ∀ᶠ x in residual ℝ, axis x ∈ closure (G n) :=
    eventually_axis_mem_closure (hd n) (hG n) (hFG n)
  obtain ⟨x, hx⟩ := (dense_of_mem_residual (eventually_countable_forall.2 hr)).nonempty
  exact (show axis x ∉ ⋂ n, closure (G n) by rw [hcl]; exact notMem_empty _) (mem_iInter.2 hx)

end TopologyByExample.MysiorPlane

end

end _Consolidated_018

-- Source: TopologyByExample.Spaces.OpcArensFort
section _Consolidated_019

/-!
# One-point compactification of the Arens–Fort space

In this file we study `OnePoint ArensFort`, the one-point compactification of the Arens–Fort
space. Every compact subset of the Arens–Fort space is finite
(`TopologyByExample.ArensFort.finite_of_isCompact`), so the open sets containing the point at
infinity are the cofinite open sets. Every regular open set containing the point at infinity
contains the base point `p` of the Arens–Fort space, while the point at infinity has the
neighbourhood `{p}ᶜ`; so the space is not semiregular.

## Main results

* `TopologyByExample.OpcArensFort.basePoint_mem_of_isRegularOpen`: a regular open set containing
  the point at infinity contains the base point.
* `TopologyByExample.OpcArensFort.not_semiregularSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace OpcArensFort

open ArensFort

/-- In the one-point compactification of the Arens–Fort space, every regular open set containing
the point at infinity contains the base point. Such a set `R` is open, so it misses only a compact,
hence finite, part of the Arens–Fort space. Then every neighbourhood of the base point meets `R`,
and `R` together with the base point is open, so the base point lies in the interior of the closure
of `R`, which is `R`. -/
theorem basePoint_mem_of_isRegularOpen {R : Set (OnePoint ArensFort)} (hR : IsRegularOpen R)
    (hinf : (∞ : OnePoint ArensFort) ∈ R) : ((basePoint : ArensFort) : OnePoint ArensFort) ∈ R := by
  have hRo := hR.isOpen
  have hK : ((↑) ⁻¹' R : Set ArensFort)ᶜ.Finite :=
    finite_of_isCompact ((isOpen_def.1 hRo).1 hinf)
  have hRc : ((↑) ⁻¹' R : Set ArensFort) ∈ columnFilter :=
    columnFilter_le_cofinite (mem_cofinite.2 hK)
  -- The base point lies in the closure of `R`.
  have hcl : ((basePoint : ArensFort) : OnePoint ArensFort) ∈ closure R := by
    refine mem_closure_iff.2 fun o ho hpo ↦ ?_
    have hoc : ((↑) ⁻¹' o : Set ArensFort) ∈ columnFilter :=
      mem_columnFilter.2 (isOpen_iff.1 (isOpen_def.1 ho).2 hpo)
    obtain ⟨x, hxo, hxR⟩ := Filter.nonempty_of_mem (inter_mem hoc hRc)
    exact ⟨x, hxo, hxR⟩
  -- `R` together with the base point is open.
  have hWo : IsOpen (insert ((basePoint : ArensFort) : OnePoint ArensFort) R) := by
    refine isOpen_def.2 ⟨fun _ ↦
      (hK.subset (compl_subset_compl.2 (preimage_mono (subset_insert _ _)))).isCompact, ?_⟩
    refine isOpen_iff.2 fun _ ↦ mem_columnFilter.1 ?_
    exact mem_of_superset hRc fun x hx ↦ Or.inr hx
  rw [← hR]
  exact interior_maximal (insert_subset hcl subset_closure) hWo (mem_insert _ _)

/-- The one-point compactification of the Arens–Fort space is not semiregular: the point at
infinity has the neighbourhood `{p}ᶜ`, which contains no regular open set containing the point at
infinity. -/
theorem not_semiregularSpace : ¬SemiregularSpace (OnePoint ArensFort) := by
  intro h
  set p : OnePoint ArensFort := ((basePoint : ArensFort) : OnePoint ArensFort)
  have hU : IsOpen ({p}ᶜ : Set (OnePoint ArensFort)) := by
    refine isOpen_def.2 ⟨fun _ ↦ ?_, ?_⟩
    · convert isCompact_singleton (x := basePoint)
      ext x
      simp [p]
    · exact isOpen_iff.2 fun h ↦ (h (mem_singleton _)).elim
  obtain ⟨R, hR, hinf, hRU⟩ :=
    h.isTopologicalBasis.exists_subset_of_mem_open (a := ∞) (by simp [p]) hU
  exact hRU (basePoint_mem_of_isRegularOpen (isRegularOpen_iff.2 hR) hinf) rfl

end OpcArensFort

end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Spaces.PostOfficeMetric
section _Consolidated_020

/-!
# The post office metric

The plane, here the complex numbers, with the metric `d(x, y) = ‖x‖ + ‖y‖` for `x ≠ y` (and
`d(x, x) = 0`): every journey goes through the origin. Every point other than the origin is
isolated, and the neighbourhoods of the origin are the sets containing a Euclidean disc about it.

## Main definitions

* `TopologyByExample.PostOfficeMetric`: the space, with its metric.
* `TopologyByExample.PostOfficeMetric.toPO`: the identification of `ℂ` with the space.

## Main statements

* `TopologyByExample.PostOfficeMetric.instAlmostDiscreteSpace`: the origin is the only point that
  is not isolated.
* `TopologyByExample.PostOfficeMetric.zeroDimensionalSpace`: every ball is clopen.
* `TopologyByExample.PostOfficeMetric.exists_closed_discrete_continuum_le`: a closed discrete set
  of cardinality `𝔠`.
* `TopologyByExample.PostOfficeMetric.not_weaklyLocallyCompactSpace`: the origin has no compact
  neighbourhood.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal Complex

namespace TopologyByExample

/-- The **post office metric** space: the plane `ℂ`, with distance `‖x‖ + ‖y‖` between distinct
points. -/
def PostOfficeMetric : Type := ℂ

namespace PostOfficeMetric

/-- The identification of the plane with the post office metric space. -/
def toPO : ℂ ≃ PostOfficeMetric := Equiv.refl ℂ

/-- The space is nonempty. -/
instance : Nonempty PostOfficeMetric := ⟨toPO 0⟩

/-- The post office distance on the plane. -/
noncomputable def podist (x y : ℂ) : ℝ := if x = y then 0 else ‖x‖ + ‖y‖

theorem podist_of_ne {x y : ℂ} (h : x ≠ y) : podist x y = ‖x‖ + ‖y‖ := by simp [podist, h]

theorem podist_le (x y : ℂ) : podist x y ≤ ‖x‖ + ‖y‖ := by
  unfold podist
  split_ifs
  · positivity
  · exact le_rfl

/-- The post office metric. -/
noncomputable instance : MetricSpace PostOfficeMetric where
  dist x y := podist (toPO.symm x) (toPO.symm y)
  dist_self x := by simp [podist]
  dist_comm x y := by
    simp only [podist, eq_comm (a := toPO.symm x)]
    split_ifs <;> ring
  dist_triangle x y z := by
    set a := toPO.symm x
    set b := toPO.symm y
    set c := toPO.symm z
    by_cases hac : a = c
    · rw [hac]
      have : podist c c = 0 := by simp [podist]
      rw [this]
      unfold podist
      split_ifs <;> positivity
    · rw [podist_of_ne hac]
      by_cases hab : a = b
      · rw [← hab, podist_of_ne hac]
        simp [podist]
      · by_cases hbc : b = c
        · rw [hbc, podist_of_ne hac]
          simp [podist]
        · rw [podist_of_ne hab, podist_of_ne hbc]
          linarith [norm_nonneg b]
  eq_of_dist_eq_zero {x y} h := by
    change podist _ _ = 0 at h
    set a := toPO.symm x
    set b := toPO.symm y
    by_contra hxy
    have hne : a ≠ b := fun h' ↦ hxy (toPO.symm.injective h')
    rw [podist_of_ne hne] at h
    have ha := norm_nonneg a
    have hb := norm_nonneg b
    have hx : ‖a‖ = 0 := by linarith
    have hy : ‖b‖ = 0 := by linarith
    exact hne ((norm_eq_zero.1 hx).trans (norm_eq_zero.1 hy).symm)

theorem dist_eq (x y : ℂ) : dist (toPO x) (toPO y) = podist x y := rfl

theorem dist_zero (x : ℂ) : dist (toPO x) (toPO 0) = ‖x‖ := by
  rw [dist_eq, podist]
  split_ifs with h
  · simp [h]
  · simp

/-- A point other than the origin is isolated. -/
theorem isOpen_singleton {x : ℂ} (hx : x ≠ 0) : IsOpen ({toPO x} : Set PostOfficeMetric) := by
  refine Metric.isOpen_singleton_iff.2 ⟨‖x‖, norm_pos_iff.2 hx, fun y hy ↦ ?_⟩
  by_contra hne
  obtain ⟨y, rfl⟩ := toPO.surjective y
  rw [dist_eq, podist_of_ne fun h ↦ hne (congrArg toPO h)] at hy
  linarith [norm_nonneg y]

/-- A set not containing the origin is open. -/
theorem isOpen_of_zero_notMem {s : Set PostOfficeMetric} (hs : toPO 0 ∉ s) : IsOpen s := by
  rw [← biUnion_of_singleton s]
  refine isOpen_biUnion fun x hx ↦ ?_
  obtain ⟨x, rfl⟩ := toPO.surjective x
  exact isOpen_singleton fun h ↦ hs (h ▸ hx)

/-- The origin is the only point that is not isolated. -/
instance instAlmostDiscreteSpace : AlmostDiscreteSpace PostOfficeMetric := by
  refine ⟨⟨toPO 0, fun h ↦ ?_, fun x hx ↦ ?_⟩⟩
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_singleton_iff.1 h
    have hne : ((ε / 2 : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (half_pos hε).ne'
    have := hball (toPO ((ε / 2 : ℝ) : ℂ)) (by
      rw [dist_zero, norm_real, Real.norm_eq_abs, abs_of_pos (half_pos hε)]
      linarith)
    exact hne (toPO.injective this)
  · obtain ⟨x, rfl⟩ := toPO.surjective x
    exact isOpen_singleton fun h ↦ hx (h ▸ rfl)

/-- Every ball is clopen. -/
theorem isClopen_ball (x : PostOfficeMetric) (r : ℝ) : IsClopen (Metric.ball x r) := by
  refine ⟨?_, Metric.isOpen_ball⟩
  by_cases h0 : toPO 0 ∈ Metric.ball x r
  · exact isOpen_compl_iff.1 (isOpen_of_zero_notMem fun h ↦ h h0)
  · have : Metric.ball x r ⊆ {x} := by
      intro y hy
      by_contra hne
      obtain ⟨x', rfl⟩ := toPO.surjective x
      obtain ⟨y', rfl⟩ := toPO.surjective y
      rw [Metric.mem_ball, dist_eq, podist_of_ne fun h ↦ hne (congrArg toPO h)] at hy
      rw [Metric.mem_ball, dist_comm, dist_zero] at h0
      linarith [norm_nonneg y']
    rcases subset_singleton_iff_eq.1 this with h | h <;> rw [h]
    exacts [isClosed_empty, isClosed_singleton]

/-- The space is zero-dimensional: the balls form a base of clopen sets. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace PostOfficeMetric :=
  ZeroDimensionalSpace.of_hasBasis fun x ↦
    ⟨ℝ, fun r ↦ 0 < r, Metric.ball x, fun r _ ↦ isClopen_ball x r, Metric.nhds_basis_ball⟩

/-- The points `1 + t i`, for real `t`, are at distance at least `2` from each other. -/
theorem two_le_dist_line {s t : ℝ} (h : s ≠ t) :
    2 ≤ dist (toPO (1 + s * I)) (toPO (1 + t * I)) := by
  have hne : (1 + s * I : ℂ) ≠ 1 + t * I := fun h' ↦ h (by
    have := congrArg Complex.im h'
    simpa using this)
  rw [dist_eq, podist_of_ne hne]
  have h1 : ∀ u : ℝ, 1 ≤ ‖(1 + u * I : ℂ)‖ := fun u ↦ by
    have := Complex.abs_re_le_norm (1 + u * I)
    simpa using this
  linarith [h1 s, h1 t]

/-- The vertical line through `1` is a closed discrete set of cardinality `𝔠`. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set PostOfficeMetric, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  exists_closed_discrete_continuum_le_of_pairwise_le_dist two_pos
    (f := fun t : ℝ ↦ toPO (1 + t * I))
    (fun s t h ↦ by
      have := congrArg Complex.im (toPO.injective h)
      simpa using this)
    fun _ _ h ↦ two_le_dist_line h

/-- The origin has no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace PostOfficeMetric := by
  intro h
  obtain ⟨K, hK, hK0⟩ := h.exists_compact_mem_nhds (toPO 0)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hK0
  set c : ℝ := ε / 4 with hcε
  have hc : 0 < c := by positivity
  let f : ℕ → PostOfficeMetric := fun n ↦ toPO ((c : ℂ) + (c / (n + 1) : ℝ) * I)
  have hf : Function.Injective f := toPO.injective.comp (injective_seq hc)
  refine not_subset_isCompact_of_pairwise_le_dist (s := range f) (ε := 2 * c) (by positivity)
    ?_ (infinite_range_of_injective hf) hK ?_
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hmn
    have hne : ((c : ℂ) + (c / (m + 1) : ℝ) * I) ≠ (c : ℂ) + (c / (n + 1) : ℝ) * I :=
      fun h ↦ hmn (congrArg toPO h)
    change 2 * c ≤ dist (toPO ((c : ℂ) + (c / (m + 1) : ℝ) * I))
      (toPO ((c : ℂ) + (c / (n + 1) : ℝ) * I))
    rw [dist_eq, podist_of_ne hne]
    linarith [(norm_bounds_seq hc m).1, (norm_bounds_seq hc n).1]
  · rintro _ ⟨n, rfl⟩
    refine hball ?_
    rw [Metric.mem_ball, dist_zero]
    linarith [(norm_bounds_seq hc n).2]

end PostOfficeMetric

end TopologyByExample

end

end _Consolidated_020
