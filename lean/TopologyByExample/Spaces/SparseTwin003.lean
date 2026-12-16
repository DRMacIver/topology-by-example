/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Nat.Nth
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Spaces.SparseTwin003`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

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

-- Source: TopologyByExample.Spaces.MetricFan
section _Consolidated_002

/-!
# The metric fan

In this file we define `TopologyByExample.MetricFan`, the metric fan: the subspace of `ℝ × ℝ`
consisting of the origin (the *vertex*) and the points `(1 / (m + 1), 1 / ((m + 1) (n + 1)))` for
`m n : ℕ` (`MetricFan.pt m n`, the `n`-th point of the `m`-th *spine*). Every point other than the
vertex is isolated. The `m`-th spine converges in the plane to `(1 / (m + 1), 0)`, which is not in
the fan, while the spines themselves approach the vertex as `m` grows.

## Main definitions

* `TopologyByExample.MetricFan.carrier`: the subset of the plane.
* `TopologyByExample.MetricFan`: the metric fan, a subspace of `ℝ × ℝ`.
* `TopologyByExample.MetricFan.vertex`, `TopologyByExample.MetricFan.pt`: its points.

## Main results

* Instances: `Countable`, `MetricSpace` (so `MetrizableSpace`), `AlmostDiscreteSpace`.
* `TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace`: no neighbourhood of the vertex is
  compact.
* `TopologyByExample.MetricFan.isOpen_iff`: a set containing the vertex is open if and only if it
  contains every point of the spines from some index on.
* `TopologyByExample.MetricFan.isCompact_iff`: a set is compact if and only if it is closed and
  meets each spine in a finite set.

## References

* [G. Gruenhage and B. Hughes, *Completeness properties in the compact-open topology on
  fans*][gruenhage-hughes]

## Tags

metric fan, counterexample, locally compact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample

namespace MetricFan

/-- The point `(1 / (m + 1), 1 / ((m + 1) (n + 1)))` of the plane, the `n`-th point of the `m`-th
spine of the metric fan. -/
noncomputable def fanPoint (m n : ℕ) : ℝ × ℝ :=
  (((m : ℝ) + 1)⁻¹, (((m : ℝ) + 1) * ((n : ℝ) + 1))⁻¹)

/-- The metric fan as a subset of the plane: the origin together with the points `fanPoint m n`. -/
noncomputable def carrier : Set (ℝ × ℝ) := insert 0 (range fun p : ℕ × ℕ ↦ fanPoint p.1 p.2)

end MetricFan

/-- The metric fan: the subspace of the plane consisting of the origin and the points
`(1 / (m + 1), 1 / ((m + 1) (n + 1)))` for `m n : ℕ`. -/
abbrev MetricFan : Type := MetricFan.carrier

namespace MetricFan

/-- The vertex of the metric fan, the origin. -/
def vertex : MetricFan := ⟨0, mem_insert _ _⟩

/-- The vertex is the default point of the metric fan. -/
instance : Inhabited MetricFan := ⟨vertex⟩

/-- The `n`-th point of the `m`-th spine of the metric fan. -/
noncomputable def pt (m n : ℕ) : MetricFan := ⟨fanPoint m n, mem_insert_of_mem _ ⟨(m, n), rfl⟩⟩

/-- The metric fan is countable. -/
instance : Countable MetricFan :=
  ((countable_range _).insert 0).to_subtype

/-- Every point of the metric fan is the vertex or a point of a spine. -/
theorem eq_vertex_or_exists_pt (x : MetricFan) : x = vertex ∨ ∃ m n, x = pt m n := by
  obtain ⟨x, hx | ⟨⟨m, n⟩, rfl⟩⟩ := x
  · exact Or.inl (Subtype.ext hx)
  · exact Or.inr ⟨m, n, rfl⟩

/-- The first coordinate of `fanPoint m n`. -/
theorem fanPoint_fst (m n : ℕ) : (fanPoint m n).1 = ((m : ℝ) + 1)⁻¹ := rfl

/-- The second coordinate of `fanPoint m n`. -/
theorem fanPoint_snd (m n : ℕ) : (fanPoint m n).2 = (((m : ℝ) + 1) * ((n : ℝ) + 1))⁻¹ := rfl

/-- The first coordinate of `fanPoint m n` is positive. -/
theorem fanPoint_fst_pos (m n : ℕ) : 0 < (fanPoint m n).1 := by
  rw [fanPoint_fst]
  positivity

/-- The second coordinate of `fanPoint m n` is positive. -/
theorem fanPoint_snd_pos (m n : ℕ) : 0 < (fanPoint m n).2 := by
  rw [fanPoint_snd]
  positivity

/-- A point of a spine is not the vertex. -/
theorem pt_ne_vertex (m n : ℕ) : pt m n ≠ vertex := fun h ↦
  (fanPoint_fst_pos m n).ne' (congrArg (fun x : MetricFan ↦ (x : ℝ × ℝ).1) h)

/-- Distinct reciprocals `1 / (a + 1)` and `1 / (b + 1)` are at least `1 / ((a + 1) (a + 2))`
apart. -/
theorem inv_le_abs_sub_inv {a b : ℕ} (h : a ≠ b) :
    (((a : ℝ) + 1) * ((a : ℝ) + 2))⁻¹ ≤ |((b : ℝ) + 1)⁻¹ - ((a : ℝ) + 1)⁻¹| := by
  have ha : (0 : ℝ) ≤ a := a.cast_nonneg
  have hb : (0 : ℝ) ≤ b := b.cast_nonneg
  rcases h.lt_or_gt with hab | hab
  · have hab' : (a : ℝ) + 1 ≤ b := by exact_mod_cast hab
    rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.2 (inv_anti₀ (by positivity) (by linarith)))]
    rw [inv_sub_inv (by positivity) (by positivity), inv_eq_one_div,
      div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg (sub_nonneg.2 hab') (mul_self_nonneg ((a : ℝ) + 1))]
  · have hab' : (b : ℝ) + 1 ≤ a := by exact_mod_cast hab
    rw [abs_of_nonneg (sub_nonneg.2 (inv_anti₀ (by positivity) (by linarith)))]
    rw [inv_sub_inv (by positivity) (by positivity), inv_eq_one_div,
      div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg (sub_nonneg.2 hab')
        (by positivity : (0 : ℝ) ≤ ((a : ℝ) + 1) * ((a : ℝ) + 2)),
      mul_nonneg (by positivity : (0 : ℝ) ≤ (a : ℝ) + 1) (by linarith : (0 : ℝ) ≤ (a : ℝ) - b + 1)]

/-- Every point of a spine is isolated in the metric fan. -/
theorem isOpen_singleton_pt (m n : ℕ) : IsOpen {pt m n} := by
  set ε : ℝ := (((m : ℝ) + 1) * ((m : ℝ) + 2) * (((n : ℝ) + 1) * ((n : ℝ) + 2)))⁻¹
  have hm : (0 : ℝ) ≤ m := m.cast_nonneg
  have hn : (0 : ℝ) ≤ n := n.cast_nonneg
  have hA : (1 : ℝ) ≤ (m : ℝ) + 2 := by linarith
  have hB : (1 : ℝ) ≤ ((n : ℝ) + 1) * ((n : ℝ) + 2) :=
    one_le_mul_of_one_le_of_one_le (by linarith) (by linarith)
  have h2 : ε ≤ (((m : ℝ) + 1) * ((m : ℝ) + 2))⁻¹ :=
    inv_anti₀ (by positivity) (le_mul_of_one_le_right (by positivity) hB)
  have h1 : ε ≤ ((m : ℝ) + 1)⁻¹ :=
    h2.trans (inv_anti₀ (by positivity) (le_mul_of_one_le_right (by positivity) hA))
  have h3 : ε ≤ ((m : ℝ) + 1)⁻¹ * (((n : ℝ) + 1) * ((n : ℝ) + 2))⁻¹ := by
    rw [← mul_inv]
    exact inv_anti₀ (by positivity) (mul_le_mul_of_nonneg_right
      (le_mul_of_one_le_right (by positivity) hA) (by positivity))
  refine Metric.isOpen_singleton_iff.2 ⟨ε, by positivity, fun y hy ↦ ?_⟩
  by_contra hne
  refine hy.not_ge ?_
  rw [Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  rcases eq_vertex_or_exists_pt y with rfl | ⟨m', n', rfl⟩
  · refine le_max_of_le_left (h1.trans_eq ?_)
    simp only [vertex, Prod.fst_zero, pt, fanPoint_fst, zero_sub, abs_neg, abs_inv, inv_inj]
    exact (abs_of_pos (by positivity)).symm
  · by_cases hmm : m' = m
    · subst hmm
      have hnn : n ≠ n' := fun h ↦ hne (h ▸ rfl)
      refine le_max_of_le_right (h3.trans ?_)
      simp only [pt, fanPoint_snd]
      rw [mul_inv ((m' : ℝ) + 1) ((n' : ℝ) + 1), mul_inv ((m' : ℝ) + 1) ((n : ℝ) + 1), ← mul_sub,
        abs_mul, abs_of_pos (by positivity : (0 : ℝ) < ((m' : ℝ) + 1)⁻¹)]
      gcongr
      exact inv_le_abs_sub_inv hnn
    · refine le_max_of_le_left (h2.trans ?_)
      exact inv_le_abs_sub_inv (Ne.symm hmm)

/-- The points `pt m 0` converge to the vertex. -/
theorem tendsto_pt_vertex : Tendsto (fun m ↦ pt m 0) atTop (𝓝 vertex) := by
  have h : Tendsto (fun m : ℕ ↦ ((m : ℝ) + 1)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
  refine tendsto_subtype_rng.2 ?_
  refine (h.prodMk_nhds (by simpa using h)).congr fun m ↦ ?_
  simp [pt, fanPoint]

/-- The vertex of the metric fan is not isolated. -/
theorem not_isOpen_singleton_vertex : ¬IsOpen ({vertex} : Set MetricFan) := by
  intro h
  obtain ⟨m, hm⟩ := (tendsto_pt_vertex.eventually (h.mem_nhds rfl)).exists
  exact pt_ne_vertex m 0 hm

/-- The metric fan is almost discrete: the vertex is its only non-isolated point. -/
instance instAlmostDiscreteSpace : AlmostDiscreteSpace MetricFan := by
  refine ⟨⟨vertex, not_isOpen_singleton_vertex, fun x hx ↦ ?_⟩⟩
  obtain ⟨m, n, rfl⟩ := (eq_vertex_or_exists_pt x).resolve_left hx
  exact isOpen_singleton_pt m n

/-- The vertex of the metric fan has no compact neighbourhood, so the metric fan is not weakly
locally compact. A neighbourhood of the vertex contains a whole spine, whose points converge in the
plane to a point outside the fan. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace MetricFan := by
  intro _
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds vertex
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hKn
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
  have hpt (n : ℕ) : pt m n ∈ K := by
    refine hball ?_
    rw [mem_ball, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    simp only [pt, vertex, Prod.fst_zero, Prod.snd_zero, sub_zero, fanPoint_fst, fanPoint_snd]
    rw [abs_of_pos (by positivity), abs_of_pos (by positivity), max_lt_iff, ← one_div]
    refine ⟨hm, lt_of_le_of_lt ?_ hm⟩
    rw [one_div]
    exact inv_anti₀ (by positivity) (le_mul_of_one_le_right (by positivity) (by
      have : (0 : ℝ) ≤ n := n.cast_nonneg
      linarith))
  have hc : IsClosed ((↑) '' K : Set (ℝ × ℝ)) := (hK.image continuous_subtypeVal).isClosed
  have hlim : Tendsto (fun n ↦ fanPoint m n) atTop (𝓝 ((((m : ℝ) + 1)⁻¹, 0) : ℝ × ℝ)) := by
    refine tendsto_const_nhds.prodMk_nhds (tendsto_inv_atTop_zero.comp ?_)
    exact (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds).const_mul_atTop
      (by positivity)
  obtain ⟨y, -, hy⟩ := hc.mem_of_tendsto hlim (.of_forall fun n ↦ ⟨pt m n, hpt n, rfl⟩)
  obtain ⟨y, hy' | ⟨⟨m', n'⟩, rfl⟩⟩ := y
  · have := congrArg Prod.fst (hy.symm.trans hy')
    simp only [Prod.fst_zero] at this
    exact (inv_pos.2 (by positivity : (0 : ℝ) < (m : ℝ) + 1)).ne' this
  · exact (fanPoint_snd_pos m' n').ne' (congrArg Prod.snd hy)

/-! ### The open and the compact sets -/

/-- Two points of the spines are equal exactly when their indices are. -/
theorem pt_inj {m n m' n' : ℕ} : pt m n = pt m' n' ↔ m = m' ∧ n = n' := by
  refine ⟨fun h ↦ ?_, fun ⟨h1, h2⟩ ↦ h1 ▸ h2 ▸ rfl⟩
  have h1 := congrArg (fun x : MetricFan ↦ (x : ℝ × ℝ).1) h
  have h2 := congrArg (fun x : MetricFan ↦ (x : ℝ × ℝ).2) h
  simp only [pt, fanPoint_fst, fanPoint_snd, inv_inj, add_left_inj, Nat.cast_inj] at h1 h2
  subst h1
  refine ⟨rfl, ?_⟩
  have := mul_left_cancel₀ (by positivity : (m : ℝ) + 1 ≠ 0) h2
  exact_mod_cast add_right_cancel this

/-- The distance from the `n`-th point of the `m`-th spine to the vertex is `1 / (m + 1)`. -/
theorem dist_pt_vertex (m n : ℕ) : dist (pt m n) vertex = ((m : ℝ) + 1)⁻¹ := by
  have hn : (0 : ℝ) ≤ n := n.cast_nonneg
  rw [Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  simp only [pt, vertex, Prod.fst_zero, Prod.snd_zero, sub_zero, fanPoint_fst, fanPoint_snd]
  rw [abs_of_pos (by positivity), abs_of_pos (by positivity), max_eq_left]
  exact inv_anti₀ (by positivity) (le_mul_of_one_le_right (by positivity) (by linarith))

/-- A set is a neighbourhood of the vertex if and only if it contains the vertex and every point
of the spines from some index on. -/
theorem mem_nhds_vertex_iff {s : Set MetricFan} :
    s ∈ 𝓝 vertex ↔ vertex ∈ s ∧ ∃ N, ∀ m n, N ≤ m → pt m n ∈ s := by
  constructor
  · intro hs
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hs
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨mem_of_mem_nhds hs, N, fun m n hm ↦ hball ?_⟩
    rw [mem_ball, dist_pt_vertex]
    refine lt_of_le_of_lt ?_ (one_div (N + 1 : ℝ) ▸ hN)
    exact inv_anti₀ (by positivity) (by exact_mod_cast Nat.add_le_add_right hm 1)
  · rintro ⟨hv, N, hN⟩
    refine Metric.mem_nhds_iff.2 ⟨((N : ℝ) + 1)⁻¹, by positivity, fun y hy ↦ ?_⟩
    rcases eq_vertex_or_exists_pt y with rfl | ⟨m, n, rfl⟩
    · exact hv
    · rw [mem_ball, dist_pt_vertex] at hy
      refine hN m n ?_
      have := (inv_lt_inv₀ (by positivity) (by positivity)).1 hy
      exact_mod_cast (by linarith : (N : ℝ) ≤ m)

/-- A set is open in the metric fan if and only if, when it contains the vertex, it contains every
point of the spines from some index on. -/
theorem isOpen_iff {s : Set MetricFan} :
    IsOpen s ↔ (vertex ∈ s → ∃ N, ∀ m n, N ≤ m → pt m n ∈ s) := by
  refine isOpen_iff_mem_nhds.trans ⟨fun h hv ↦ (mem_nhds_vertex_iff.1 (h _ hv)).2,
    fun h x hx ↦ ?_⟩
  rcases eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
  · exact mem_nhds_vertex_iff.2 ⟨hx, h hx⟩
  · exact mem_of_superset ((isOpen_singleton_pt m n).mem_nhds rfl) (singleton_subset_iff.2 hx)

/-- Each spine is closed in the metric fan. -/
theorem isClosed_spine (m : ℕ) : IsClosed {x | ∃ n, x = pt m n} := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 fun _ ↦ ⟨m + 1, fun k n hk ⟨n', h⟩ ↦ ?_⟩)
  have := (pt_inj.1 h).1
  omega

/-- A compact subset of the metric fan meets each spine in a finite set. -/
theorem finite_spine_of_isCompact {K : Set MetricFan} (hK : IsCompact K) (m : ℕ) :
    {n | pt m n ∈ K}.Finite := by
  have hD : (K ∩ {x | ∃ n, x = pt m n}).Finite := by
    refine (hK.inter_right (isClosed_spine m)).finite ?_
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun y ⟨hyK, n, hy⟩ ↦ ?_
    subst hy
    exact ⟨{pt m n}, isOpen_singleton_pt m n,
      inter_eq_left.2 (singleton_subset_iff.2 ⟨hyK, n, rfl⟩)⟩
  refine (hD.preimage (f := pt m) (fun a _ b _ h ↦ (pt_inj.1 h).2)).subset fun n hn ↦ ?_
  exact ⟨hn, n, rfl⟩

/-- A closed subset of the metric fan meeting each spine in a finite set is compact: it lies in
the vertex together with a sequence converging to the vertex. -/
theorem isCompact_of_isClosed {C : Set MetricFan} (hC : IsClosed C)
    (hfin : ∀ m, {n | pt m n ∈ C}.Finite) : IsCompact C := by
  set P := {p : ℕ × ℕ | pt p.1 p.2 ∈ C}
  let u : P → MetricFan := fun p ↦ pt p.val.1 p.val.2
  have hu : Tendsto u cofinite (𝓝 vertex) := by
    intro s hs
    obtain ⟨-, N, hN⟩ := mem_nhds_vertex_iff.1 hs
    refine mem_cofinite.2 ?_
    have : ((⋃ m ∈ Finset.range N, Prod.mk m '' {n | pt m n ∈ C}) : Set (ℕ × ℕ)).Finite :=
      (Finset.range N).finite_toSet.biUnion fun m _ ↦ (hfin m).image _
    refine (this.preimage Subtype.val_injective.injOn).subset fun p hp ↦ ?_
    simp only [mem_compl_iff, mem_preimage] at hp
    refine mem_iUnion₂.2 ⟨p.val.1, Finset.mem_range.2 ?_, p.val.2, p.property, rfl⟩
    by_contra h
    exact hp (hN _ _ (not_lt.1 h))
  refine (hu.isCompact_insert_range_of_cofinite).of_isClosed_subset hC fun x hx ↦ ?_
  rcases eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
  · exact mem_insert _ _
  · exact mem_insert_of_mem _ ⟨⟨(m, n), hx⟩, rfl⟩

/-- A subset of the metric fan is compact if and only if it is closed and meets each spine in a
finite set. -/
theorem isCompact_iff {K : Set MetricFan} :
    IsCompact K ↔ IsClosed K ∧ ∀ m, {n | pt m n ∈ K}.Finite :=
  ⟨fun hK ↦ ⟨hK.isClosed, finite_spine_of_isCompact hK⟩, fun h ↦ isCompact_of_isClosed h.1 h.2⟩

end MetricFan

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.SingleUltrafilter
section _Consolidated_003

/-!
# The single ultrafilter space

Let `F` be an ultrafilter on `ℕ`. The single ultrafilter space
`TopologyByExample.SingleUltrafilter F` is `ℕ` with one extra point `p`
(`SingleUltrafilter.point`): every natural number is isolated, and the neighbourhoods of `p` are
the sets containing `p` whose trace on `ℕ` belongs to `F`. Its topology is `nhdsAdjoint p F'`, where
`F'` is the image of `F` under the inclusion of `ℕ`.

When `F` is free (`(F : Filter ℕ) ≤ cofinite`), the space is the subspace of the Stone–Čech
compactification `Ultrafilter ℕ` consisting of the principal ultrafilters and `F`
(`SingleUltrafilter.isEmbedding_toUltrafilter`). Every value is proved for an arbitrary free
ultrafilter, then stated for the particular free ultrafilter `Filter.hyperfilter ℕ`.

## Main definitions

* `TopologyByExample.SingleUltrafilter F`: the space, a type synonym for `Option ℕ`.
* `TopologyByExample.SingleUltrafilter.nat`, `TopologyByExample.SingleUltrafilter.point`: its
  points.
* `TopologyByExample.SingleUltrafilter.toUltrafilter`: the map to `Ultrafilter ℕ`.

## Main results

* `TopologyByExample.exists_infinite_subset_notMem`: an infinite set has an infinite subset outside
  any given ultrafilter.

For every ultrafilter `F`:

* `TopologyByExample.SingleUltrafilter.isOpen_iff`: the open sets.
* `TopologyByExample.SingleUltrafilter.almostDiscreteSpace`: only `p` is not isolated.
* `TopologyByExample.SingleUltrafilter.extremallyDisconnected`;
* `TopologyByExample.SingleUltrafilter.anticompactSpace`: every compact set is finite.

For every free ultrafilter `F`:

* `TopologyByExample.SingleUltrafilter.totallySeparatedSpace`;
* `TopologyByExample.SingleUltrafilter.not_weaklyLocallyCompactSpace`;
* `TopologyByExample.SingleUltrafilter.isEmbedding_toUltrafilter`: the space is a subspace of
  `Ultrafilter ℕ`.

The statements at `Filter.hyperfilter ℕ` carry the suffix `_hyperfilter`.

## References

* [L. A. Steen and J. A. Seebach, *Counterexamples in Topology*][steen-seebach], Example 114.

## Tags

ultrafilter, Stone–Čech compactification, extremally disconnected, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Every infinite set `A` has an infinite subset that does not belong to a given ultrafilter:
split `A` into two disjoint infinite sets; they cannot both belong to it. -/
theorem exists_infinite_subset_notMem {α : Type*} {A : Set α} (hA : A.Infinite)
    (u : Ultrafilter α) : ∃ B ⊆ A, B.Infinite ∧ B ∉ u := by
  set e : ℕ → α := fun k ↦ hA.natEmbedding A k
  have he : Function.Injective e := fun a b h ↦ (hA.natEmbedding A).injective (Subtype.ext h)
  have heA (k : ℕ) : e k ∈ A := (hA.natEmbedding A k).property
  -- The images of the even and of the odd numbers are disjoint, so one of them is not in `u`.
  set E := range fun k ↦ e (2 * k)
  set O := range fun k ↦ e (2 * k + 1)
  have hE : E.Infinite := infinite_range_of_injective fun a b h ↦ by
    have := he h; omega
  have hO : O.Infinite := infinite_range_of_injective fun a b h ↦ by
    have := he h; omega
  by_cases hEu : E ∈ u
  · refine ⟨O, ?_, hO, fun hOu ↦ u.empty_notMem ?_⟩
    · rintro _ ⟨k, rfl⟩
      exact heA _
    · have hEO : E ∩ O = ∅ := by
        refine eq_empty_of_forall_notMem ?_
        rintro _ ⟨⟨a, rfl⟩, ⟨b, hb⟩⟩
        have := he hb; omega
      exact hEO ▸ inter_mem hEu hOu
  · refine ⟨E, ?_, hE, hEu⟩
    rintro _ ⟨k, rfl⟩
    exact heA _

/-- The single ultrafilter space of an ultrafilter `F` on `ℕ`: `ℕ` together with one new point,
every natural number isolated, the neighbourhoods of the new point being the sets containing it
whose trace on `ℕ` lies in `F`. -/
@[nolint unusedArguments]
def SingleUltrafilter (_F : Ultrafilter ℕ) : Type := Option ℕ

namespace SingleUltrafilter

variable {F : Ultrafilter ℕ}

/-- The identity equivalence between the single ultrafilter space and `Option ℕ`. -/
def equivOption (F : Ultrafilter ℕ) : SingleUltrafilter F ≃ Option ℕ := Equiv.refl _

/-- The single ultrafilter space is countable. -/
instance : Countable (SingleUltrafilter F) := inferInstanceAs (Countable (Option ℕ))

/-- The natural number `n` as a point of the single ultrafilter space. -/
def nat (F : Ultrafilter ℕ) (n : ℕ) : SingleUltrafilter F := (equivOption F).symm (some n)

/-- The point of the single ultrafilter space that is not a natural number. -/
def point (F : Ultrafilter ℕ) : SingleUltrafilter F := (equivOption F).symm none

/-- Distinct natural numbers are distinct points. -/
theorem nat_injective : Function.Injective (nat F) := Option.some_injective ℕ

/-- No natural number is the point `point F`. -/
theorem nat_ne_point (n : ℕ) : nat F n ≠ point F := Option.some_ne_none n

/-- Every point is `point F` or a natural number. -/
theorem eq_point_or_exists_nat (x : SingleUltrafilter F) : x = point F ∨ ∃ n, x = nat F n := by
  rcases x with _ | n
  exacts [Or.inl rfl, Or.inr ⟨n, rfl⟩]

/-- The topology of the single ultrafilter space: the natural numbers are isolated, and the
neighbourhood filter of `point F` is `pure (point F) ⊔ map (nat F) F`. -/
instance : TopologicalSpace (SingleUltrafilter F) := nhdsAdjoint (point F) (map (nat F) F)

/-- A set is open if and only if, when it contains `point F`, its trace on `ℕ` lies in `F`. -/
theorem isOpen_iff {s : Set (SingleUltrafilter F)} :
    IsOpen s ↔ (point F ∈ s → nat F ⁻¹' s ∈ F) :=
  Iff.rfl

/-- The neighbourhood filter of `point F`. -/
theorem nhds_point : 𝓝 (point F) = pure (point F) ⊔ map (nat F) F :=
  nhds_nhdsAdjoint_same _ _

/-- Every point other than `point F` is isolated. -/
theorem isOpen_singleton_of_ne {x : SingleUltrafilter F} (hx : x ≠ point F) : IsOpen {x} :=
  isOpen_singleton_nhdsAdjoint _ hx

/-- Every natural number is isolated. -/
theorem isOpen_singleton_nat (n : ℕ) : IsOpen {nat F n} :=
  isOpen_singleton_of_ne (nat_ne_point n)

/-- The point `point F` is not isolated. -/
theorem not_isOpen_singleton_point : ¬IsOpen {point F} := fun h ↦ by
  have : nat F ⁻¹' {point F} = ∅ := eq_empty_of_forall_notMem fun n hn ↦ nat_ne_point n hn
  exact F.empty_notMem (this ▸ isOpen_iff.1 h rfl)

/-- The single ultrafilter space is almost discrete: `point F` is its only non-isolated point. -/
theorem almostDiscreteSpace : AlmostDiscreteSpace (SingleUltrafilter F) :=
  ⟨⟨point F, not_isOpen_singleton_point, fun _ ↦ isOpen_singleton_of_ne⟩⟩

/-- A set whose trace on `ℕ` is not in `F` is closed. -/
theorem isClosed_of_preimage_notMem {s : Set (SingleUltrafilter F)} (hs : nat F ⁻¹' s ∉ F) :
    IsClosed s :=
  ⟨isOpen_iff.2 fun _ ↦ by rwa [preimage_compl, Ultrafilter.compl_mem_iff_notMem]⟩

/-- The single ultrafilter space is extremally disconnected, for every ultrafilter `F`. If the
trace of an open set `U` on `ℕ` lies in `F`, so does the trace of its closure, which is therefore
open; otherwise `U` is closed. -/
theorem extremallyDisconnected : ExtremallyDisconnected (SingleUltrafilter F) := by
  refine ⟨fun U hU ↦ ?_⟩
  by_cases h : nat F ⁻¹' U ∈ F
  · exact isOpen_iff.2 fun _ ↦ mem_of_superset h (preimage_mono subset_closure)
  · rwa [(isClosed_of_preimage_notMem h).closure_eq]

/-- The set of natural numbers is discrete. -/
theorem isDiscrete_compl_point : IsDiscrete ({point F}ᶜ : Set (SingleUltrafilter F)) :=
  isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦
    ⟨{y}, isOpen_singleton_of_ne hy, inter_eq_left.2 (singleton_subset_iff.2 hy)⟩

/-! ### Free ultrafilters -/

section Free

variable (hF : (F : Filter ℕ) ≤ cofinite)
include hF

/-- For a free ultrafilter, no finite set of natural numbers lies in `F`. -/
theorem notMem_of_finite {s : Set ℕ} (hs : s.Finite) : s ∉ F := fun h ↦
  F.compl_notMem_iff.2 h (hF hs.compl_mem_cofinite)

/-- For a free ultrafilter, every natural number is closed (and open). -/
theorem isClopen_singleton_of_ne {x : SingleUltrafilter F} (hx : x ≠ point F) : IsClopen {x} := by
  refine ⟨isClosed_of_preimage_notMem (notMem_of_finite hF ?_), isOpen_singleton_of_ne hx⟩
  exact (subsingleton_singleton.preimage nat_injective).finite

/-- For a free ultrafilter, the single ultrafilter space is totally separated: the natural numbers
are clopen points. -/
theorem totallySeparatedSpace : TotallySeparatedSpace (SingleUltrafilter F) := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  by_cases hx : x = point F
  · have hy : y ≠ point F := hx ▸ hxy.symm
    exact ⟨{y}ᶜ, (isClopen_singleton_of_ne hF hy).compl, hxy, by simp⟩
  · exact ⟨{x}, isClopen_singleton_of_ne hF hx, rfl, hxy.symm⟩

omit hF in
/-- Every compact subset of the single ultrafilter space is finite. If a
set `K` contains infinitely many natural numbers, split them into two disjoint infinite sets; one
of them is not in `F`, so it is closed, and it is discrete, so it is not compact. -/
theorem anticompactSpace : AnticompactSpace (SingleUltrafilter F) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hKi
  set A := nat F ⁻¹' K
  have hA : A.Infinite := by
    refine fun hfin ↦ hKi ((hfin.image (nat F)).insert (point F) |>.subset fun x hx ↦ ?_)
    rcases eq_point_or_exists_nat x with rfl | ⟨n, rfl⟩
    exacts [mem_insert _ _, mem_insert_of_mem _ ⟨n, hx, rfl⟩]
  obtain ⟨B, hBA, hBi, hBF⟩ := exists_infinite_subset_notMem hA F
  set D := nat F '' B
  have hD : IsClosed D :=
    isClosed_of_preimage_notMem (by rwa [preimage_image_eq _ nat_injective])
  have hDK : D ⊆ K := by
    rintro _ ⟨n, hn, rfl⟩
    exact hBA hn
  have hDp : D ⊆ {point F}ᶜ := by
    rintro _ ⟨n, -, rfl⟩
    exact nat_ne_point n
  exact (hBi.image nat_injective.injOn)
    ((hK.of_isClosed_subset hD hDK).finite (isDiscrete_compl_point.mono hDp))

/-- For a free ultrafilter, the single ultrafilter space is not weakly locally compact: a compact
neighbourhood of `point F` would be finite, but its trace on `ℕ` lies in `F`. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace (SingleUltrafilter F) := by
  intro _
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (point F)
  rw [nhds_point] at hKn
  have hfin := anticompactSpace.finite_of_isCompact K hK
  exact notMem_of_finite hF (hfin.preimage nat_injective.injOn) (mem_map.1 hKn.2)

/-! ### The single ultrafilter space as a subspace of `βℕ` -/

omit hF in
/-- The map from the single ultrafilter space to the space of ultrafilters on `ℕ`: `n` goes to
the principal ultrafilter at `n`, and `point F` to `F`. -/
def toUltrafilter (F : Ultrafilter ℕ) (x : SingleUltrafilter F) : Ultrafilter ℕ :=
  Option.elim ((equivOption F) x) F pure

omit hF in
/-- A natural number goes to its principal ultrafilter. -/
theorem toUltrafilter_nat (n : ℕ) : toUltrafilter F (nat F n) = pure n := rfl

omit hF in
/-- The point `point F` goes to `F`. -/
theorem toUltrafilter_point : toUltrafilter F (point F) = F := rfl

omit hF in
/-- The map to the space of ultrafilters is continuous. -/
theorem continuous_toUltrafilter : Continuous (toUltrafilter F) := by
  refine ultrafilterBasis_is_basis.continuous_iff.2 ?_
  rintro _ ⟨s, rfl⟩
  exact isOpen_iff.2 fun h ↦ h

/-- For a free ultrafilter `F`, the single ultrafilter space is homeomorphic to its image in the
space of ultrafilters on `ℕ`: the subspace of the principal ultrafilters and `F`. -/
theorem isEmbedding_toUltrafilter : Topology.IsEmbedding (toUltrafilter F) := by
  have hpure (n : ℕ) : toUltrafilter F (point F) ≠ pure n := fun h ↦
    notMem_of_finite hF (finite_singleton n) (by
      rw [toUltrafilter_point] at h
      rw [h]
      exact Ultrafilter.mem_pure.2 rfl)
  refine ⟨Topology.isInducing_iff_nhds.2 fun x ↦ le_antisymm ?_ ?_, fun x y h ↦ ?_⟩
  · exact (continuous_toUltrafilter.tendsto x).le_comap
  · rcases eq_point_or_exists_nat x with rfl | ⟨n, rfl⟩
    · intro s hs
      rw [nhds_point] at hs
      refine ⟨{u | nat F ⁻¹' s ∈ u}, (ultrafilter_isOpen_basic _).mem_nhds hs.2, ?_⟩
      intro y hy
      rcases eq_point_or_exists_nat y with rfl | ⟨m, rfl⟩
      · exact hs.1
      · exact hy
    · intro s hs
      refine ⟨{u | {n} ∈ u}, (ultrafilter_isOpen_basic _).mem_nhds
        (Ultrafilter.mem_pure.2 rfl), ?_⟩
      intro y hy
      rcases eq_point_or_exists_nat y with rfl | ⟨m, rfl⟩
      · exact absurd hy (notMem_of_finite hF (finite_singleton n))
      · have : m = n := Ultrafilter.mem_pure.1 hy
        subst this
        exact mem_of_mem_nhds hs
  · rcases eq_point_or_exists_nat x with rfl | ⟨m, rfl⟩ <;>
      rcases eq_point_or_exists_nat y with rfl | ⟨n, rfl⟩
    · rfl
    · exact absurd h (hpure n)
    · exact absurd h.symm (hpure m)
    · exact congrArg _ (Ultrafilter.pure_injective h)

end Free

/-! ### The space at the hyperfilter -/

/-- The single ultrafilter space of the hyperfilter is totally separated. -/
theorem totallySeparatedSpace_hyperfilter :
    TotallySeparatedSpace (SingleUltrafilter (hyperfilter ℕ)) :=
  totallySeparatedSpace hyperfilter_le_cofinite

/-- The single ultrafilter space of the hyperfilter is extremally disconnected. -/
theorem extremallyDisconnected_hyperfilter :
    ExtremallyDisconnected (SingleUltrafilter (hyperfilter ℕ)) :=
  extremallyDisconnected

/-- The single ultrafilter space of the hyperfilter is almost discrete. -/
theorem almostDiscreteSpace_hyperfilter :
    AlmostDiscreteSpace (SingleUltrafilter (hyperfilter ℕ)) :=
  almostDiscreteSpace

/-- The single ultrafilter space of the hyperfilter is anticompact. -/
theorem anticompactSpace_hyperfilter : AnticompactSpace (SingleUltrafilter (hyperfilter ℕ)) :=
  anticompactSpace

/-- The single ultrafilter space of the hyperfilter is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace_hyperfilter :
    ¬WeaklyLocallyCompactSpace (SingleUltrafilter (hyperfilter ℕ)) :=
  not_weaklyLocallyCompactSpace hyperfilter_le_cofinite

/-- The single ultrafilter space of the hyperfilter embeds in the space of ultrafilters on `ℕ`. -/
theorem isEmbedding_toUltrafilter_hyperfilter :
    Topology.IsEmbedding (toUltrafilter (hyperfilter ℕ)) :=
  isEmbedding_toUltrafilter hyperfilter_le_cofinite

end SingleUltrafilter

end TopologyByExample

end
end _Consolidated_003
