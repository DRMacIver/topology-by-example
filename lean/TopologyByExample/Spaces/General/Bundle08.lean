/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

import Mathlib.Analysis.Real.Cardinality
import Mathlib.Basic.NNReal.Basic
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Set.Card
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Sum.Order
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.Spectrum.Prime.Topology
import Mathlib.Topology.Algebra.Indicator
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Connected.PathConnected
import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.DerivedSet
import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Instances.Rat
import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Spaces.GroupsAndActions.Bundle01
public import TopologyByExample.Spaces.GroupsAndActions.Bundle02
import all TopologyByExample.Spaces.GroupsAndActions.Bundle02
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.General.Bundle08`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.MarkerSeparation
section _Consolidated_001

/-!
# Separation and compactness for the marker and Wilansky examples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

open Point

/-- The first marker and apex suffice to test a cover. -/
theorem compact : CompactSpace Point where
  isCompact_univ := by
    apply isCompact_iff_finite_subcover.mpr
    intro ι A ho h
    obtain ⟨i, hi⟩ := mem_iUnion.mp (h (mem_univ apex))
    obtain ⟨j, hj⟩ := mem_iUnion.mp (h (mem_univ (mark 0)))
    classical
    refine ⟨{i, j}, fun x _ ↦ ?_⟩
    cases x with
    | apex => exact mem_iUnion₂.mpr ⟨i, by simp, hi⟩
    | mark n => exact mem_iUnion₂.mpr ⟨j, by simp, (ho j).1 0 hj (Nat.zero_le n)⟩
    | leaf n t => exact mem_iUnion₂.mpr ⟨j, by simp, (ho j).1 0 hj (Nat.zero_le n)⟩

/-- A higher marker specialises to the first one. -/
theorem not_t1 : ¬ T1Space Point := by
  intro h
  have e : mark 1 = mark 0 :=
    specializes_iff_eq.mp ((specializes_mark _ 0).mpr (show mark 1 ∈ tail 0 from Nat.zero_le 1))
  contradiction

/-- A countable union of finite levels together with the apex. -/
theorem countable : Countable Point := by
  let f : Point → Option (ℕ × Option (Fin 3))
    | apex => none
    | mark n => some (n, none)
    | leaf n t => some (n, some t)
  exact (show Function.Injective f by
    intro a b
    cases a <;> cases b <;> simp [f]).countable

/-- The markers are isolated within their closures. -/
theorem td : TDSpace Point where
  isLocallyClosed_singleton x := by
    cases x with
    | apex =>
      have he : ({apex} : Set Point)ᶜ = tail 0 := by
        ext x
        cases x <;> simp [tail]
      exact (isOpen_compl_iff.mp (he.symm ▸ tail_open 0)).isLocallyClosed
    | leaf n t => exact (leaf_open n t).isLocallyClosed
    | mark m =>
      refine ⟨tail m, closure {mark m}, tail_open m, isClosed_closure, ?_⟩
      ext x
      simp only [mem_inter_iff, mem_singleton_iff, ← specializes_iff_mem_closure]
      cases x with
      | apex => simp [tail]
      | mark j => simp [specializes_mark, tail]; omega
      | leaf n t =>
        have hn : ¬ mark m ⤳ leaf n t := by
          intro h
          have he : mark m = leaf n t := h.mem_open (leaf_open n t) rfl
          contradiction
        simp [hn]

end TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

namespace TopologyByExample.Spaces.WilanskyUltrafilterSpace

/-- A closed compact subset contains only finitely many natural numbers. -/
theorem not_compact : ¬ CompactSpace Space := by
  intro h
  exact Set.infinite_univ (α := ℕ) (finite_trace isClosed_univ isCompact_univ)

/-- Two distinct tips with the same ultrafilter cannot be separated. -/
theorem not_t2 : ¬ T2Space Space := by
  intro h
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite : Filter ℕ)
  let a : Free := ⟨u, hu⟩
  have ht (n : ℕ) : Tendsto nat (u : Filter ℕ) (𝓝 (tip (some (a, n)))) :=
    tendsto_nhds.mpr fun _ ho hx ↦ ho _ hx
  have e := tendsto_nhds_unique (ht 0) (ht 1)
  simp [tip] at e

/-- Each tip is in the closure of the natural numbers. -/
theorem separable : SeparableSpace Space := by
  refine ⟨range nat, countable_range _, ?_⟩
  rintro (n | b)
  · exact subset_closure (mem_range_self n)
  apply mem_closure_iff.mpr
  intro U ho hx
  have ne : NeBot (traceFilter b) := by
    cases b <;> simp only [traceFilter] <;> infer_instance
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (ho b hx)
  exact ⟨_, hn, mem_range_self n⟩

end TopologyByExample.Spaces.WilanskyUltrafilterSpace

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.MixedLimits
section _Consolidated_002

/-!
# A dispersion point and two kinds of limits

Mixing cofinite and cocountable limits forces certain self-maps to
be constant. The translation maps of an H-space would then give
two different absorbing elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- A point below a dense set of isolated points, with two distinct
limits for each of the two filters. -/
inductive MixedLimits
  | hub
  | dot (i : ℕ ⊕ ℝ)
  | tip (kind label : Bool)

namespace MixedLimits

instance : Nonempty MixedLimits := ⟨hub⟩

instance : Nontrivial MixedLimits := ⟨hub, dot (.inl 0), by simp⟩

instance : TopologicalSpace MixedLimits where
  IsOpen U := (hub ∈ U → ∀ i, dot i ∈ U) ∧
    (∀ b, tip false b ∈ U → {n : ℕ | dot (.inl n) ∉ U}.Finite) ∧
    (∀ b, tip true b ∈ U → {r : ℝ | dot (.inr r) ∉ U}.Countable)
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv := by
    refine ⟨fun h i ↦ ⟨hu.1 h.1 i, hv.1 h.2 i⟩, fun b h ↦ ?_, fun b h ↦ ?_⟩
    · apply ((hu.2.1 b h.1).union (hv.2.1 b h.2)).subset
      intro n hn
      exact not_and_or.mp hn
    · apply ((hu.2.2 b h.1).union (hv.2.2 b h.2)).mono
      intro r hr
      exact not_and_or.mp hr
  isOpen_sUnion _ hs := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨U, hu, hh⟩ i
      exact ⟨U, hu, (hs U hu).1 hh i⟩
    · rintro b ⟨U, hu, hh⟩
      exact ((hs U hu).2.1 b hh).subset fun _ h hn ↦ h ⟨U, hu, hn⟩
    · rintro b ⟨U, hu, hh⟩
      refine Set.Countable.mono ?_ ((hs U hu).2.2 b hh)
      exact fun _ h hn ↦ h ⟨U, hu, hn⟩

private theorem closed_tip (a b : Bool) : IsClosed ({tip a b} : Set MixedLimits) := by
  apply isOpen_compl_iff.mp
  exact ⟨by simp, by simp, by simp⟩

private theorem open_dot (i : ℕ ⊕ ℝ) : IsOpen ({dot i} : Set MixedLimits) :=
  ⟨by simp, by simp, by simp⟩

private theorem open_without (i : ℕ ⊕ ℝ) :
    IsOpen ({hub, dot i}ᶜ : Set MixedLimits) := by
  cases i <;> exact ⟨by simp, by simp, by simp⟩

private theorem open_no_hub : IsOpen ({hub}ᶜ : Set MixedLimits) :=
  ⟨by simp, by simp, by simp⟩

private theorem open_tip (a b : Bool) : IsOpen (insert (tip a b) (range dot)) :=
  ⟨by simp, by simp, by simp⟩

private theorem dense_dots : DenseRange dot := by
  intro x
  apply mem_closure_iff.mpr
  intro U hu hx
  cases x with
  | hub => exact ⟨_, hu.1 hx (.inl 0), mem_range_self _⟩
  | dot i => exact ⟨_, hx, mem_range_self i⟩
  | tip a b =>
    cases a with
    | false =>
      obtain ⟨n, hn⟩ := (hu.2.1 b hx).exists_notMem
      exact ⟨_, not_not.mp hn, mem_range_self (Sum.inl n)⟩
    | true =>
      obtain ⟨r, hr⟩ : ∃ r : ℝ, dot (.inr r) ∈ U := by
        by_contra! h
        exact not_countable_univ ((hu.2.2 b hx).mono (fun r _ ↦ h r))
      exact ⟨_, hr, mem_range_self (Sum.inr r)⟩

private theorem all_of_closed {S : Set MixedLimits} (hs : IsClosed S)
    (h : ∀ i, dot i ∈ S) : S = univ :=
  eq_univ_of_forall fun x ↦ closure_minimal (range_subset_iff.mpr h) hs (dense_dots x)

private theorem connected : PreconnectedSpace MixedLimits := by
  apply preconnectedSpace_iff_clopen.mpr
  intro S hs
  by_cases h : hub ∈ S
  · exact Or.inr (all_of_closed hs.1 (hs.2.1 h))
  have hc := all_of_closed hs.2.isClosed_compl (hs.1.isOpen_compl.1 h)
  left
  simpa using congrArg (fun s : Set MixedLimits ↦ sᶜ) hc

private theorem deleted : IsTotallyDisconnected ({hub}ᶜ : Set MixedLimits) := by
  intro S hs hc
  by_cases hd : ∃ i, dot i ∈ S
  · obtain ⟨i, hi⟩ := hd
    have hh : S ⊆ {dot i} ∪ ({hub, dot i}ᶜ : Set MixedLimits) := by
      intro x hx
      by_cases he : x = dot i
      · exact .inl he
      exact .inr (fun h ↦ h.elim (hs hx) he)
    have hd : Disjoint ({dot i} : Set MixedLimits) {hub, dot i}ᶜ := by simp
    exact (subsingleton_singleton.anti (hc.subset_left_of_subset_union (open_dot i)
      (open_without i) hd hh ⟨_, hi, rfl⟩))
  push Not at hd
  rintro (_ | i | ⟨a,b⟩) hx y hy
  · exact (hs hx rfl).elim
  · exact (hd i hx).elim
  by_contra he
  have hu : S ⊆ insert (tip a b) (range dot) ∪ ({tip a b}ᶜ : Set MixedLimits) :=
    fun z _ ↦ (eq_or_ne z (tip a b)).imp (fun h ↦ Or.inl h) id
  obtain ⟨z, hz, hz', hn⟩ := hc _ _ (open_tip a b) (closed_tip a b).isOpen_compl hu
    ⟨_, hx, mem_insert _ _⟩ ⟨_, hy, Ne.symm he⟩
  rcases hz' with rfl | ⟨i, rfl⟩
  · exact hn rfl
  exact hd i hz

/-- The hub is a dispersion point. -/
theorem dispersion : HasDispersionPoint MixedLimits := by
  have := connected
  exact ⟨hub, deleted⟩

/-- A path ending at any of the four limit points is constant. -/
theorem isolated_path (a b : Bool) (f : I → MixedLimits) (hf : Continuous f)
    (he : f 1 = tip a b) : ∀ t, f t = tip a b := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let S := f ⁻¹' {tip a b}
  have hs : IsOpen S := by
    apply isOpen_iff_mem_nhds.mpr
    intro t ht
    have ht' : f t = tip a b := ht
    obtain ⟨V, hv, ho, hm, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace I) t _
      ((open_no_hub.preimage hf).mem_nhds (show f t ≠ hub by simp [ht']))
    have hsub := deleted (f '' V) (image_subset_iff.mpr hv)
      (hc.isPreconnected.image f hf.continuousOn)
    exact Filter.mem_of_superset (ho.mem_nhds hm) fun x hx ↦
      (hsub (mem_image_of_mem f hx) (mem_image_of_mem f hm)).trans ht'
  have hall : S = univ := IsClopen.eq_univ ⟨(closed_tip a b).preimage hf, hs⟩ ⟨1, he⟩
  intro t
  exact show t ∈ S from hall ▸ mem_univ t


private theorem const_of_hub {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {a b : Bool} (h : f hub = tip a b) : ∀ x, f x = tip a b := by
  have he (i) : f (dot i) = tip a b := by
    have hm (U : Set MixedLimits) (hu : IsOpen U) (ht : tip a b ∈ U) : f (dot i) ∈ U :=
      (hu.preimage hf).1 (show f hub ∈ U from h.symm ▸ ht) i
    rcases hm _ (open_tip a b) (mem_insert _ _) with he | ⟨j, hj⟩
    · exact he
    have hn := hm _ (open_without j) (by simp)
    exact (hn (Or.inr hj.symm)).elim
  have hs := all_of_closed ((closed_tip a b).preimage hf) he
  intro x
  exact (show x ∈ f ⁻¹' {tip a b} from hs ▸ mem_univ x)

private theorem const_of_dot {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {i : ℕ ⊕ ℝ} {a b : Bool} (h : f (dot i) = tip a b) : ∀ x, f x = tip a b := by
  apply const_of_hub hf
  by_contra hn
  exact (closed_tip a b).isOpen_compl.preimage hf |>.1 hn i <| h

private theorem large_patch (b : Bool) (B : Set ℝ) (hb : B.Countable) :
    IsOpen (insert (tip true b) ((fun r ↦ dot (.inr r)) '' Bᶜ)) := by
  refine ⟨by simp, by simp, fun _ _ ↦ ?_⟩
  refine Set.Countable.mono ?_ hb
  intro r hr
  exact by_contra fun hn ↦ hr (Or.inr ⟨r, hn, rfl⟩)

private theorem small_patch (b : Bool) (n : ℕ) :
    IsOpen (insert (tip false b) ((fun j ↦ dot (.inl j)) '' {n}ᶜ)) := by
  refine ⟨by simp, fun _ _ ↦ ?_, by simp⟩
  exact (finite_singleton n).subset fun j hj ↦
    by_contra fun hn ↦ hj (Or.inr ⟨j, hn, rfl⟩)

private theorem small_to_large {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {a b : Bool} (h : f (tip false a) = tip true b) : ∀ x, f x = tip true b := by
  let g (r : ℝ) := dot (.inr r)
  let B := g ⁻¹' range (fun n ↦ f (dot (.inl n)))
  have hb : B.Countable := (countable_range _).preimage (show Function.Injective g by
    intro x y he
    simpa [g] using he)
  have ho := (large_patch b B hb).preimage hf
  obtain ⟨n, hn⟩ := (ho.2.1 a (Or.inl h)).exists_notMem
  rcases not_not.mp hn with he | ⟨r, hr, he⟩
  · exact const_of_dot hf he
  exact (hr ⟨n, he.symm⟩).elim

private theorem large_to_small {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {a b : Bool} (h : f (tip true a) = tip false b) : ∀ x, f x = tip false b := by
  let U (n : ℕ) := insert (tip false b) ((fun j ↦ dot (.inl j)) '' {n}ᶜ)
  have hc (n : ℕ) : {r : ℝ | f (dot (.inr r)) ∉ U n}.Countable :=
    ((small_patch b n).preimage hf).2.2 a (Or.inl h)
  obtain ⟨r, hr⟩ : ∃ r : ℝ, ∀ n, f (dot (.inr r)) ∈ U n := by
    by_contra! hn
    apply not_countable_univ (α := ℝ)
    apply (countable_iUnion hc).mono
    intro r _
    obtain ⟨n, h⟩ := hn r
    exact mem_iUnion.mpr ⟨n, h⟩
  apply const_of_dot hf (i := .inr r)
  rcases hr 0 with he | ⟨n, _, hn⟩
  · exact he
  rcases hr n with he | ⟨k, hk, he⟩
  · exact he
  exact (hk (show k = n by simpa using he.trans hn.symm)).elim

/-- Maps between the two kinds of limits are constant. -/
theorem forced (e : MixedLimits) :
    ∃ a : Bool, ∀ b : Bool, ∀ f : MixedLimits → MixedLimits, Continuous f →
      f e = tip a b → ∀ x, f x = tip a b := by
  cases e with
  | hub => exact ⟨false, fun _ _ hf ↦ const_of_hub hf⟩
  | dot i => exact ⟨false, fun _ _ hf ↦ const_of_dot hf⟩
  | tip a b =>
    cases a with
    | false => exact ⟨true, fun _ _ hf ↦ small_to_large hf⟩
    | true => exact ⟨false, fun _ _ hf ↦ large_to_small hf⟩

/-- The two forced values of the multiplication at a single pair of limits disagree. -/
theorem not_hspace : ¬AdmitsHSpaceStructure MixedLimits := by
  rintro ⟨⟨H⟩⟩
  obtain ⟨a, ha⟩ := forced H.e
  let y := tip a false
  let z := tip a true
  have hy : H.hmul (H.e, y) = y :=
    (H.eHmul.map_zero_left y).symm.trans <| isolated_path a false (fun t ↦ H.eHmul (t,y))
      (H.eHmul.continuous.comp (continuous_id.prodMk continuous_const))
      (H.eHmul.map_one_left y) 0
  have hz : H.hmul (z, H.e) = z :=
    (H.hmulE.map_zero_left z).symm.trans <| isolated_path a true (fun t ↦ H.hmulE (t,z))
      (H.hmulE.continuous.comp (continuous_id.prodMk continuous_const))
      (H.hmulE.map_one_left z) 0
  have h1 := ha false (fun x ↦ H.hmul (x,y))
    (H.hmul.continuous.comp (continuous_id.prodMk continuous_const)) hy z
  have h2 := ha true (fun x ↦ H.hmul (z,x))
    (H.hmul.continuous.comp (continuous_const.prodMk continuous_id)) hz y
  exact Bool.false_ne_true (tip.inj (h1.symm.trans h2)).2

end MixedLimits

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.Mysior
section _Consolidated_003

/-!
# Mysior's space

In this file we define `TopologyByExample.Mysior`, Mysior's example of a regular space that is
not completely regular.

The points are those of the closed upper half-plane `ℝ × [0, ∞)` (`Mysior.mk x y`), together with
one further point `Mysior.infty`. For `x : ℝ`, the *wedge* `Mysior.wedge x` is the union of two
segments of height `2` based at `(x, 0)`: the vertical one `{(x, t) | 0 ≤ t < 2}` and the slanted
one `{(x + t, t) | 0 ≤ t < 2}`. The topology is as follows.

* Every point `(x, y)` with `y > 0` is isolated.
* A neighbourhood of a point `(x, 0)` of the base line is a set containing it and all but finitely
  many points of its wedge.
* A neighbourhood of `infty` is a set containing `infty` and every point `(x, y)` with `x > n`,
  for some `n` (`Mysior.tail n`).

The wedges are clopen, which gives regularity at the points of the base line, and the closure of
`tail (n + 2)` lies in `tail n`, since a wedge reaches only `2` to the right of its base; this
gives regularity at `infty`.

The space is not completely regular. Let `f` be a continuous real function. At a point `(x, 0)`,
`f` agrees with `f (x, 0)` at all but countably many points of the wedge at `x`. So if `f` maps
infinitely many points `(k, 0)`, `m < k < m + 1`, into a closed set `C`, then for all but
countably many `y` with `m + 1 < y < m + 2` the points `(y, y - k)`, which lie on the slanted
segments based at the `(k, 0)` and on the vertical segment based at `(y, 0)`, are mapped into `C`,
and so is their limit `(y, 0)`. Moving to the right in steps of `1`, `f infty ∈ C`. Consequently
`f` takes the value `f infty` at all but countably many points of the base line, and `infty`
cannot be separated from the closed set of points `(x, 0)` with `x ≤ 0`.

The space is nevertheless totally separated. It is not first countable (a neighbourhood of
`(x, 0)` may omit any point of the uncountable wedge), not separable (it has uncountably many
isolated points), and the points `(x, 0)` with `0 < x < 1` form an uncountable closed discrete set,
so it is not Lindelöf and not countably compact. The point `infty` has no compact neighbourhood,
while each wedge is compact.

## Main definitions

* `TopologyByExample.Mysior`: Mysior's space.
* `TopologyByExample.Mysior.wedge`: the two segments based at a point of the base line.
* `TopologyByExample.Mysior.tail`: the basic neighbourhoods of `infty`.
* `TopologyByExample.Mysior.base`: a set of points of the base line.

## Main statements

* `TopologyByExample.Mysior.isOpen_iff`, `TopologyByExample.Mysior.mem_nhds_mk_zero_iff`,
  `TopologyByExample.Mysior.hasBasis_nhds_infty`: open sets and neighbourhoods.
* Instances: `T1Space`, `RegularSpace` (hence `T3Space`, `T25Space`, `T2Space`),
  `TotallySeparatedSpace`.
* `TopologyByExample.Mysior.isClopen_wedge`, `TopologyByExample.Mysior.isCompact_wedge`.
* `TopologyByExample.Mysior.apply_infty_mem_of_infinite`: the key lemma above.
* `TopologyByExample.Mysior.countable_setOf_apply_ne`: a continuous real function equals
  `f infty` on all but countably many points of the base line.
* `TopologyByExample.Mysior.not_completelyRegularSpace`, and so `not_normalSpace`,
  `not_completelyNormalSpace`, `not_perfectlyNormalSpace`, `not_zeroDimensionalSpace`.
* `TopologyByExample.Mysior.not_isCountablyGenerated_nhds_mk_zero`,
  `TopologyByExample.Mysior.not_firstCountableTopology`, `not_secondCountableTopology`,
  `not_metrizableSpace`, `not_separableSpace`.
* `TopologyByExample.Mysior.isClosed_isDiscrete_not_countable_base_Ioo`,
  `TopologyByExample.Mysior.not_countableExtent`, and so `not_lindelofSpace`,
  `not_sigmaCompactSpace`, `not_compactSpace`, `not_countablyCompactSpace`,
  `not_seqCompactSpace`.
* `TopologyByExample.Mysior.not_weaklyLocallyCompactSpace`.

## References

* A. Mysior, *A regular space which is not completely regular*, Proc. Amer. Math. Soc. 81
  (1981), no. 4, 652–653, doi:10.1090/S0002-9939-1981-0601748-4. The space here is the one
  constructed there (with `infty` for the extra point), and the proofs of regularity and of the
  failure of complete regularity follow the paper's argument.

## Tags

Mysior's space, regular space, completely regular space, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace
open scoped NNReal

namespace TopologyByExample

/-- Mysior's space: the points `(x, y)` of the closed upper half-plane, and one further point
`infty`. Points with `y > 0` are isolated; a neighbourhood of `(x, 0)` contains all but finitely
many points of the two segments `{(x, t) | t < 2}` and `{(x + t, t) | t < 2}`; and a
neighbourhood of `infty` contains every point `(x, y)` with `x > n`, for some `n`. -/
inductive Mysior : Type
  /-- The point `(x, y)` of the closed upper half-plane. -/
  | mk (x : ℝ) (y : ℝ≥0) : Mysior
  /-- The extra point. -/
  | infty : Mysior

namespace Mysior

/-- The first coordinate of a point of the half-plane (and `0` for `infty`). -/
def fst : Mysior → ℝ
  | mk x _ => x
  | infty => 0

/-- The first coordinate of `(x, y)` is `x`. -/
@[simp]
theorem fst_mk (x : ℝ) (y : ℝ≥0) : fst (mk x y) = x := rfl

/-- Distinct reals give distinct points of the base line. -/
theorem mk_zero_injective : Injective fun x : ℝ ↦ mk x 0 := fun _ _ h ↦ by
  simpa using h

/-! ### Wedges and tails -/

/-- The wedge at `x`: the union of the vertical segment `{(x, t) | 0 ≤ t < 2}` and the slanted
segment `{(x + t, t) | 0 ≤ t < 2}`, both based at `(x, 0)`. -/
def wedge (x : ℝ) : Set Mysior := {p | ∃ t : ℝ≥0, t < 2 ∧ (p = mk x t ∨ p = mk (x + t) t)}

/-- `(a, s)` lies in the wedge at `x` iff `s < 2` and `a = x` or `a = x + s`. -/
@[simp]
theorem mk_mem_wedge {a x : ℝ} {s : ℝ≥0} : mk a s ∈ wedge x ↔ s < 2 ∧ (a = x ∨ a = x + s) := by
  constructor
  · rintro ⟨t, ht, h | h⟩ <;> simp only [mk.injEq] at h <;> obtain ⟨rfl, rfl⟩ := h <;> simp [ht]
  · rintro ⟨hs, rfl | rfl⟩
    · exact ⟨s, hs, Or.inl rfl⟩
    · exact ⟨s, hs, Or.inr rfl⟩

/-- The point `infty` lies in no wedge. -/
@[simp]
theorem infty_notMem_wedge (x : ℝ) : infty ∉ wedge x := by
  rintro ⟨t, -, h | h⟩ <;> cases h

/-- The only point of the base line in the wedge at `x` is `(x, 0)`. -/
theorem mk_zero_mem_wedge {a x : ℝ} : mk a 0 ∈ wedge x ↔ a = x := by
  simp

/-- The wedge at `x` contains `(x, 0)`. -/
theorem mk_mem_wedge_self (x : ℝ) : mk x 0 ∈ wedge x := mk_zero_mem_wedge.2 rfl

/-- A point of the wedge at `x` has first coordinate in `[x, x + 2)`. -/
theorem le_fst_of_mem_wedge {x : ℝ} {p : Mysior} (hp : p ∈ wedge x) :
    x ≤ fst p ∧ fst p < x + 2 := by
  obtain ⟨t, ht, rfl | rfl⟩ := hp
  · simp
  · have : (t : ℝ) < 2 := by exact_mod_cast ht
    simp [this]

/-- The only point of the base line in the wedge at `x` is `(x, 0)`. -/
theorem eq_of_mem_wedge {x : ℝ} {p : Mysior} (hp : p ∈ wedge x) (hne : p ≠ mk x 0) :
    ∃ a y, y ≠ 0 ∧ p = mk a y := by
  obtain ⟨t, ht, rfl | rfl⟩ := hp
  · exact ⟨x, t, fun h ↦ hne (h ▸ rfl), rfl⟩
  · exact ⟨x + t, t, fun h ↦ hne (by simp [h]), rfl⟩

/-- The basic neighbourhood `tail n` of `infty`: the point `infty` and the points `(x, y)` with
`x > n`. -/
def tail (n : ℝ) : Set Mysior := {p | ∀ x y, p = mk x y → n < x}

/-- `(x, y)` lies in `tail n` iff `n < x`. -/
@[simp]
theorem mk_mem_tail {n x : ℝ} {y : ℝ≥0} : mk x y ∈ tail n ↔ n < x := by
  simp [tail]

/-- Every `tail n` contains `infty`. -/
@[simp]
theorem infty_mem_tail (n : ℝ) : infty ∈ tail n := by
  simp [tail]

/-- The sets `tail n` decrease as `n` increases. -/
theorem tail_anti {m n : ℝ} (h : m ≤ n) : tail n ⊆ tail m := fun _ hp x y hxy ↦
  h.trans_lt (hp x y hxy)

/-! ### The topology -/

/-- A set is open if, with each point `(x, 0)` of the base line, it contains all but finitely
many points of the wedge at `x`, and, if it contains `infty`, it contains `tail n` for some
`n`. -/
instance : TopologicalSpace Mysior where
  IsOpen s := (∀ x, mk x 0 ∈ s → (wedge x \ s).Finite) ∧ (infty ∈ s → ∃ n : ℕ, tail n ⊆ s)
  isOpen_univ := ⟨fun _ _ ↦ by simp, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun x hx ↦ ((hs.1 x hx.1).union (ht.1 x hx.2)).subset ?_, fun h ↦ ?_⟩
    · rintro p ⟨hp, hst⟩
      by_cases hps : p ∈ s
      · exact Or.inr ⟨hp, fun hpt ↦ hst ⟨hps, hpt⟩⟩
      · exact Or.inl ⟨hp, hps⟩
    · obtain ⟨m, hm⟩ := hs.2 h.1
      obtain ⟨n, hn⟩ := ht.2 h.2
      refine ⟨m + n, fun p hp ↦ ⟨hm ?_, hn ?_⟩⟩ <;> refine tail_anti ?_ hp <;> push_cast <;>
        linarith [(m.cast_nonneg : (0 : ℝ) ≤ m), (n.cast_nonneg : (0 : ℝ) ≤ n)]
  isOpen_sUnion S hS := by
    refine ⟨fun x hx ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 hx
      exact ((hS s hsS).1 x hxs).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hsS))
    · obtain ⟨s, hsS, hs⟩ := mem_sUnion.1 h
      obtain ⟨n, hn⟩ := (hS s hsS).2 hs
      exact ⟨n, hn.trans (subset_sUnion_of_mem hsS)⟩

/-- The open sets of Mysior's space. -/
theorem isOpen_iff {s : Set Mysior} :
    IsOpen s ↔ (∀ x, mk x 0 ∈ s → (wedge x \ s).Finite) ∧ (infty ∈ s → ∃ n : ℕ, tail n ⊆ s) :=
  Iff.rfl

/-- A set containing neither `infty` nor any point of the base line is open. -/
theorem isOpen_of_forall_notMem {s : Set Mysior} (hs : ∀ x, mk x 0 ∉ s) (hi : infty ∉ s) :
    IsOpen s :=
  ⟨fun x hx ↦ absurd hx (hs x), fun h ↦ absurd h hi⟩

/-- A point `(x, y)` with `y ≠ 0` is isolated. -/
theorem isOpen_singleton_mk {x : ℝ} {y : ℝ≥0} (hy : y ≠ 0) : IsOpen {mk x y} :=
  isOpen_of_forall_notMem (fun a h ↦ hy (by simp_all)) (by simp)

/-- The neighbourhood filter of an isolated point `(x, y)`, `y ≠ 0`. -/
theorem nhds_mk_of_ne_zero {x : ℝ} {y : ℝ≥0} (hy : y ≠ 0) : 𝓝 (mk x y) = pure (mk x y) :=
  isOpen_singleton_iff_nhds_eq_pure _ |>.1 (isOpen_singleton_mk hy)

/-- Every wedge is open. -/
theorem isOpen_wedge (x : ℝ) : IsOpen (wedge x) :=
  ⟨fun _ ha ↦ by rw [mk_zero_mem_wedge.1 ha, sdiff_self]; exact finite_empty,
    fun h ↦ absurd h (infty_notMem_wedge x)⟩

/-- Every `tail n` is open. -/
theorem isOpen_tail (n : ℝ) : IsOpen (tail n) := by
  refine ⟨fun x hx ↦ ?_, fun _ ↦ ⟨⌈n⌉₊, tail_anti (Nat.le_ceil n)⟩⟩
  convert finite_empty
  refine eq_empty_of_forall_notMem fun p ⟨hp, hpn⟩ ↦ hpn ?_
  obtain ⟨t, -, rfl | rfl⟩ := hp
  · exact mk_mem_tail.2 (mk_mem_tail.1 hx)
  · simp only [mk_mem_tail] at hx ⊢
    linarith [t.coe_nonneg]

/-- Every `tail n` is a neighbourhood of `infty`. -/
theorem tail_mem_nhds (n : ℝ) : tail n ∈ 𝓝 infty := (isOpen_tail n).mem_nhds (infty_mem_tail n)

/-- A set is a neighbourhood of `(x, 0)` if and only if it contains `(x, 0)` and all but finitely
many points of the wedge at `x`. -/
theorem mem_nhds_mk_zero_iff {x : ℝ} {s : Set Mysior} :
    s ∈ 𝓝 (mk x 0) ↔ mk x 0 ∈ s ∧ (wedge x \ s).Finite := by
  constructor
  · intro hs
    obtain ⟨t, hts, ht, hxt⟩ := mem_nhds_iff.1 hs
    exact ⟨hts hxt, (ht.1 x hxt).subset (sdiff_subset_sdiff_right hts)⟩
  · rintro ⟨hxs, hfin⟩
    refine mem_of_superset ((?_ : IsOpen (wedge x ∩ s)).mem_nhds ⟨mk_mem_wedge_self x, hxs⟩)
      inter_subset_right
    refine ⟨fun a ha ↦ ?_, fun h ↦ absurd h.1 (infty_notMem_wedge x)⟩
    obtain rfl := mk_zero_mem_wedge.1 ha.1
    simpa using hfin

/-- The sets `tail n`, `n : ℕ`, form a basis of neighbourhoods of `infty`. -/
theorem hasBasis_nhds_infty : (𝓝 infty).HasBasis (fun _ : ℕ ↦ True) fun n ↦ tail n := by
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset (tail_mem_nhds n) hn⟩⟩
  obtain ⟨t, hts, ht, hxt⟩ := mem_nhds_iff.1 hs
  obtain ⟨n, hn⟩ := ht.2 hxt
  exact ⟨n, trivial, hn.trans hts⟩

/-! ### Separation -/

/-- Mysior's space is T₁. -/
instance instT1Space : T1Space Mysior := by
  refine ⟨fun p ↦ isOpen_compl_iff.1 ⟨fun x _ ↦ (finite_singleton p).subset ?_, fun h ↦ ?_⟩⟩
  · rintro q ⟨-, hq⟩
    simpa using hq
  · cases p with
    | infty => exact absurd rfl h
    | mk x y =>
      refine ⟨⌈x⌉₊, fun q hq (hqe : q = mk x y) ↦ ?_⟩
      subst hqe
      exact (Nat.le_ceil x).not_gt (mk_mem_tail.1 hq)

/-- A set of points off the base line, not containing `infty`, is clopen if it is finite. -/
theorem isClopen_of_finite {s : Set Mysior} (hs : s.Finite) (h0 : ∀ x, mk x 0 ∉ s)
    (hi : infty ∉ s) : IsClopen s :=
  ⟨hs.isClosed, isOpen_of_forall_notMem h0 hi⟩

/-- Every wedge is closed: two wedges meet in at most two points. -/
theorem isClosed_wedge (x : ℝ) : IsClosed (wedge x) := by
  refine isOpen_compl_iff.1 ⟨fun z hz ↦ ?_, fun _ ↦ ⟨⌈x + 2⌉₊, fun p hp hpw ↦ ?_⟩⟩
  · have hzx : z ≠ x := fun h ↦ hz (h ▸ mk_mem_wedge_self z)
    refine ((finite_singleton (mk z (z - x).toNNReal)).insert (mk x (x - z).toNNReal)).subset ?_
    rintro p ⟨hpz, hpx⟩
    simp only [mem_compl_iff, not_not] at hpx
    obtain ⟨t, -, rfl | rfl⟩ := hpz <;> simp only [mk_mem_wedge] at hpx <;>
      obtain ⟨-, h | h⟩ := hpx
    · exact absurd h hzx
    · right
      rw [mem_singleton_iff, mk.injEq]
      exact ⟨rfl, by rw [h, add_sub_cancel_left, Real.toNNReal_coe]⟩
    · left
      rw [mk.injEq]
      exact ⟨h, by rw [← h, add_sub_cancel_left, Real.toNNReal_coe]⟩
    · exact absurd (by linarith : z = x) hzx
  · cases p with
    | infty => exact infty_notMem_wedge x hpw
    | mk a s =>
      have h1 := (le_fst_of_mem_wedge hpw).2
      have h2 := mk_mem_tail.1 hp
      simp only [fst_mk] at h1
      linarith [Nat.le_ceil (x + 2)]

/-- Every wedge is clopen. -/
theorem isClopen_wedge (x : ℝ) : IsClopen (wedge x) := ⟨isClosed_wedge x, isOpen_wedge x⟩

/-- The closure of `tail (n + 2)` lies in `tail n`. -/
theorem closure_tail_subset (n : ℝ) : closure (tail (n + 2)) ⊆ tail n := by
  intro p hp
  by_contra hpn
  cases p with
  | infty => exact hpn (infty_mem_tail n)
  | mk x y =>
    have hx : x ≤ n := not_lt.1 fun h ↦ hpn (mk_mem_tail.2 h)
    by_cases hy : y = 0
    · subst hy
      obtain ⟨q, hqw, hqt⟩ :=
        mem_closure_iff.1 hp _ (isOpen_wedge x) (mk_mem_wedge_self x)
      cases q with
      | infty => exact infty_notMem_wedge x hqw
      | mk a s =>
        have h1 := (le_fst_of_mem_wedge hqw).2
        have h2 := mk_mem_tail.1 hqt
        simp only [fst_mk] at h1
        linarith
    · obtain ⟨q, rfl, hqt⟩ :=
        mem_closure_iff.1 hp _ (isOpen_singleton_mk (x := x) hy) rfl
      exact hpn (tail_anti (by linarith) hqt)

/-- Mysior's space is regular. At a point off the base line the singleton is a closed
neighbourhood; at `(x, 0)`, a neighbourhood contains its wedge minus a finite set of isolated
points, which is closed; at `infty`, the closure of `tail (n + 2)` lies in `tail n`. -/
instance instRegularSpace : RegularSpace Mysior := by
  refine .of_exists_mem_nhds_isClosed_subset fun p s hs ↦ ?_
  cases p with
  | infty =>
    obtain ⟨n, -, hn⟩ := hasBasis_nhds_infty.mem_iff.1 hs
    exact ⟨closure (tail (n + 2)), mem_of_superset (tail_mem_nhds _) subset_closure,
      isClosed_closure, (closure_tail_subset n).trans hn⟩
  | mk x y =>
    by_cases hy : y = 0
    · subst hy
      obtain ⟨hxs, hfin⟩ := mem_nhds_mk_zero_iff.1 hs
      have hF : IsOpen (wedge x \ s) := isOpen_of_forall_notMem
        (fun a ⟨ha, has⟩ ↦ has (mk_zero_mem_wedge.1 ha ▸ hxs)) fun h ↦ infty_notMem_wedge x h.1
      refine ⟨wedge x \ (wedge x \ s), mem_nhds_mk_zero_iff.2 ⟨⟨mk_mem_wedge_self x,
        fun h ↦ h.2 hxs⟩, hfin.subset ?_⟩, (isClosed_wedge x).sdiff hF, ?_⟩
      · rintro q ⟨hq, hq'⟩
        exact ⟨hq, fun hqs ↦ hq' ⟨hq, fun h ↦ h.2 hqs⟩⟩
      · rintro q ⟨hq, hq'⟩
        by_contra hqs
        exact hq' ⟨hq, hqs⟩
    · exact ⟨{mk x y}, (isOpen_singleton_mk hy).mem_nhds rfl, isClosed_singleton,
        singleton_subset_iff.2 (mem_of_mem_nhds hs)⟩

/-! ### Subsets of the base line -/

/-- The points `(x, 0)` with `x ∈ s`. -/
def base (s : Set ℝ) : Set Mysior := (fun x ↦ mk x 0) '' s

/-- `(x, 0)` lies in `base s` iff `x ∈ s`. -/
theorem mk_mem_base {s : Set ℝ} {x : ℝ} : mk x 0 ∈ base s ↔ x ∈ s :=
  mk_zero_injective.mem_set_image

/-- The point `infty` is not on the base line. -/
theorem infty_notMem_base (s : Set ℝ) : infty ∉ base s := by
  rintro ⟨x, -, h⟩
  cases h

/-- A set of points of the base line is discrete: the wedge at `x` meets the base line only in
`(x, 0)`. -/
theorem isDiscrete_base (s : Set ℝ) : IsDiscrete (base s) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
  rintro _ ⟨x, hx, rfl⟩
  refine ⟨wedge x, isOpen_wedge x, subset_antisymm ?_
    (singleton_subset_iff.2 ⟨mk_mem_wedge_self x, x, hx, rfl⟩)⟩
  rintro _ ⟨hw, a, -, rfl⟩
  rw [mk_zero_mem_wedge.1 hw]
  rfl

/-- A set of points of the base line whose first coordinates are bounded above is closed. -/
theorem isClosed_base {s : Set ℝ} (hs : BddAbove s) : IsClosed (base s) := by
  obtain ⟨b, hb⟩ := hs
  refine isOpen_compl_iff.1 ⟨fun z hz ↦ ?_, fun _ ↦ ⟨⌈b⌉₊, ?_⟩⟩
  · convert finite_empty
    refine eq_empty_of_forall_notMem fun p ⟨hp, hps⟩ ↦ ?_
    rw [mem_compl_iff, not_not] at hps
    obtain ⟨a, ha, rfl⟩ := hps
    have haz : a = z := mk_zero_mem_wedge.1 hp
    exact hz (haz ▸ mk_mem_base.2 ha)
  · rintro p hp ⟨a, ha, rfl⟩
    exact (hb ha).not_gt ((Nat.le_ceil b).trans_lt (mk_mem_tail.1 hp))

/-- For `a < b`, there are uncountably many points `(x, 0)` with `a < x < b`. -/
theorem not_countable_base_Ioo {a b : ℝ} (h : a < b) : ¬(base (Ioo a b)).Countable := by
  intro hc
  have := hc.preimage mk_zero_injective
  rw [base, preimage_image_eq _ mk_zero_injective, Cardinal.Real.Ioo_countable_iff] at this
  exact this.not_gt h

/-! ### Continuous real functions -/

/-- A sequence of distinct points of the wedge at `x` converges to `(x, 0)`. -/
theorem tendsto_cofinite_of_injective {ι : Type*} {x : ℝ} {q : ι → Mysior} (hq : Injective q)
    (hqw : ∀ i, q i ∈ wedge x) : Tendsto q cofinite (𝓝 (mk x 0)) := fun s hs ↦ by
  refine mem_cofinite.2 (((mem_nhds_mk_zero_iff.1 hs).2.preimage hq.injOn).subset ?_)
  exact fun i hi ↦ ⟨hqw i, hi⟩

/-- A function continuous at `(x, 0)` agrees with its value there at all but countably many points
of the wedge at `x`. -/
theorem countable_wedge_inter_ne {x : ℝ} {f : Mysior → ℝ} (hf : ContinuousAt f (mk x 0)) :
    (wedge x ∩ {p | f p ≠ f (mk x 0)}).Countable := by
  have ht : Tendsto (f ∘ ((↑) : wedge x → Mysior)) cofinite (𝓝 (f (mk x 0))) :=
    hf.tendsto.comp (tendsto_cofinite_of_injective Subtype.val_injective Subtype.prop)
  have hc := ht.countable_compl_preimage_ker
  rw [ker_nhds] at hc
  refine (hc.image (↑)).mono ?_
  rintro p ⟨hp, hne⟩
  exact ⟨⟨p, hp⟩, hne, rfl⟩

/-- The key step. Let `f` be a continuous real function and `C` a closed set of reals. If `f`
maps infinitely many points `(x, 0)` with `m < x < m + 1` into `C`, then it maps uncountably
many points `(y, 0)` with `m + 1 < y < m + 2` into `C`. Indeed, take distinct such `x = k j`; for
all but countably many `y`, the points `(y, y - k j)` of the slanted segments of the wedges at
the `k j` take the same values as the `(k j, 0)`, and they converge to `(y, 0)`. -/
theorem infinite_of_infinite {f : Mysior → ℝ} (hf : Continuous f) {C : Set ℝ} (hC : IsClosed C)
    {m : ℝ} (h : {x ∈ Ioo m (m + 1) | f (mk x 0) ∈ C}.Infinite) :
    {x ∈ Ioo (m + 1) (m + 1 + 1) | f (mk x 0) ∈ C}.Infinite := by
  have := h.to_subtype
  set e := Infinite.natEmbedding {x ∈ Ioo m (m + 1) | f (mk x 0) ∈ C}
  set k : ℕ → ℝ := fun j ↦ e j
  have hk j : k j ∈ Ioo m (m + 1) ∧ f (mk (k j) 0) ∈ C := (e j).property
  have hkinj : Injective k := Subtype.val_injective.comp e.injective
  set E : Set ℝ := ⋃ j, fst '' (wedge (k j) ∩ {p | f p ≠ f (mk (k j) 0)})
  have hE : E.Countable :=
    countable_iUnion fun j ↦ (countable_wedge_inter_ne hf.continuousAt).image _
  have hsub : Ioo (m + 1) (m + 1 + 1) \ E ⊆ {x ∈ Ioo (m + 1) (m + 1 + 1) | f (mk x 0) ∈ C} := by
    rintro y ⟨hy, hyE⟩
    refine ⟨hy, ?_⟩
    have hpos j : 0 ≤ y - k j := by linarith [(hk j).1.2, hy.1]
    set q : ℕ → Mysior := fun j ↦ mk y (y - k j).toNNReal
    have hq2 j : (y - k j).toNNReal < 2 := by
      rw [← NNReal.coe_lt_coe, Real.coe_toNNReal _ (hpos j)]
      push_cast
      linarith [(hk j).1.1, hy.2]
    have hqw j : q j ∈ wedge y := mk_mem_wedge.2 ⟨hq2 j, Or.inl rfl⟩
    have hqk j : q j ∈ wedge (k j) := mk_mem_wedge.2 ⟨hq2 j, Or.inr (by
      rw [Real.coe_toNNReal _ (hpos j)]
      ring)⟩
    have hfq j : f (q j) ∈ C := by
      by_cases hfe : f (q j) = f (mk (k j) 0)
      · exact hfe ▸ (hk j).2
      · exact absurd (mem_iUnion.2 ⟨j, mem_image_of_mem fst
          (show q j ∈ wedge (k j) ∩ {p | f p ≠ f (mk (k j) 0)} from ⟨hqk j, hfe⟩)⟩) hyE
    have hqinj : Injective q := fun i j hij ↦ by
      have h' := congrArg ((↑) : ℝ≥0 → ℝ) (mk.inj hij).2
      rw [Real.coe_toNNReal _ (hpos i), Real.coe_toNNReal _ (hpos j)] at h'
      exact hkinj (by linarith)
    exact hC.mem_of_tendsto ((hf.tendsto _).comp (tendsto_cofinite_of_injective hqinj hqw))
      (.of_forall hfq)
  intro hfin
  rw [sdiff_subset_iff] at hsub
  exact (Cardinal.Real.Ioo_countable_iff.1 ((hE.union hfin.countable).mono hsub)).not_gt
    (by linarith)

/-- **Mysior's lemma.** Let `f` be a continuous real function and `C` a closed set of reals. If
`f` maps infinitely many points `(x, 0)` with `m < x < m + 1` into `C`, then `f infty ∈ C`. -/
theorem apply_infty_mem_of_infinite {f : Mysior → ℝ} (hf : Continuous f) {C : Set ℝ}
    (hC : IsClosed C) {m : ℝ} (h : {x ∈ Ioo m (m + 1) | f (mk x 0) ∈ C}.Infinite) :
    f infty ∈ C := by
  have hall (j : ℕ) : {x ∈ Ioo (m + j) (m + j + 1) | f (mk x 0) ∈ C}.Infinite := by
    induction j with
    | zero => simpa using h
    | succ j ih =>
      have e : m + ((j + 1 : ℕ) : ℝ) = m + j + 1 := by push_cast; ring
      rw [e]
      exact infinite_of_infinite hf hC ih
  by_contra hne
  obtain ⟨n, -, hn⟩ := hasBasis_nhds_infty.mem_iff.1
    ((hC.isOpen_compl.preimage hf).mem_nhds hne)
  obtain ⟨j, hj⟩ := exists_nat_gt (n - m)
  obtain ⟨x, hx, hxC⟩ := (hall j).nonempty
  exact hn (mk_mem_tail.2 (by linarith [hx.1])) hxC

/-- Every continuous real function on Mysior's space takes the value `f infty` at all but
countably many points of the base line. -/
theorem countable_setOf_apply_ne {f : Mysior → ℝ} (hf : Continuous f) :
    {x | f (mk x 0) ≠ f infty}.Countable := by
  have key (q : ℚ) (j : ℕ) :
      {x ∈ Ioo (q : ℝ) (q + 1) |
        f (mk x 0) ∈ {z | 1 / (j + 1 : ℝ) ≤ dist z (f infty)}}.Finite := by
    by_contra h
    have := apply_infty_mem_of_infinite hf
      (isClosed_le continuous_const (continuous_id.dist continuous_const)) h
    have h2 : (1 : ℝ) / (j + 1) ≤ 0 := by simpa using this
    exact h2.not_gt (by positivity)
  refine (countable_iUnion fun q : ℚ ↦ countable_iUnion fun j : ℕ ↦ (key q j).countable).mono ?_
  intro x hx
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show x - 1 < x by linarith)
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt (dist_pos.2 hx)
  exact mem_iUnion₂.2 ⟨q, j, ⟨⟨hq2, by linarith⟩, hj.le⟩⟩

/-- A continuous real function that is constant, equal to `c`, on the points `(x, 0)` with
`x ≤ 0` takes the value `c` at `infty`. -/
theorem apply_infty_eq_of_eqOn {f : Mysior → ℝ} (hf : Continuous f) {c : ℝ}
    (h : ∀ x ≤ 0, f (mk x 0) = c) : f infty = c := by
  refine apply_infty_mem_of_infinite hf isClosed_singleton (m := -1) ?_
  refine (Ioo_infinite (by norm_num : (-1 : ℝ) < -1 + 1)).mono fun x hx ↦ ⟨hx, h x ?_⟩
  linarith [hx.2]

/-- Mysior's space is not completely regular: `infty` cannot be separated by a continuous
function from the closed set of points `(x, 0)` with `x ≤ 0`. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace Mysior := by
  intro h
  obtain ⟨g, hg, hg0, hg1⟩ := h.completely_regular infty (base (Iic 0))
    (isClosed_base bddAbove_Iic) (infty_notMem_base _)
  have := apply_infty_eq_of_eqOn (c := 1) (continuous_subtypeVal.comp hg) fun x hx ↦ by
    simp [hg1 (mk_mem_base.2 hx)]
  simp [hg0] at this

/-- Mysior's space is not normal: a normal T₁ space is completely regular. -/
theorem not_normalSpace : ¬NormalSpace Mysior := fun _ ↦
  not_completelyRegularSpace inferInstance

/-- Mysior's space is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Mysior := fun _ ↦
  not_normalSpace inferInstance

/-- Mysior's space is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace Mysior := fun _ ↦
  not_normalSpace inferInstance

/-- Mysior's space is not zero-dimensional: a space with a basis of clopen sets is completely
regular. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace Mysior := fun _ ↦
  not_completelyRegularSpace inferInstance

/-- A clopen set containing `infty` contains all but countably many points of the base line. -/
theorem countable_setOf_mk_notMem_of_isClopen {U : Set Mysior} (hU : IsClopen U)
    (h : infty ∈ U) : {x | mk x 0 ∉ U}.Countable := by
  classical
  have hf : Continuous (U.indicator fun _ ↦ (1 : ℝ)) :=
    continuous_indicator (by simp [hU.frontier_eq]) continuousOn_const
  refine (countable_setOf_apply_ne hf).mono fun x hx ↦ ?_
  simpa [indicator_of_mem h] using hx

/-! ### Clopen sets and compact sets -/

/-- A point other than `infty` lies in a clopen set that does not contain a given other point. -/
theorem exists_isClopen_mem_notMem {p q : Mysior} (hp : p ≠ infty) (hpq : p ≠ q) :
    ∃ U, IsClopen U ∧ p ∈ U ∧ q ∉ U := by
  cases p with
  | infty => exact absurd rfl hp
  | mk x y =>
    by_cases hy : y = 0
    · subst hy
      by_cases hq : q ∈ wedge x
      · obtain ⟨a, s, hs, rfl⟩ := eq_of_mem_wedge hq (Ne.symm hpq)
        exact ⟨{mk a s}ᶜ,
          ⟨(isOpen_singleton_mk hs).isClosed_compl, isClosed_singleton.isOpen_compl⟩,
          hpq, fun h ↦ h rfl⟩
      · exact ⟨wedge x, isClopen_wedge x, mk_mem_wedge_self x, hq⟩
    · exact ⟨{mk x y}, ⟨isClosed_singleton, isOpen_singleton_mk hy⟩, rfl, Ne.symm hpq⟩

/-- Mysior's space is totally separated: two distinct points are separated by a clopen set (a
wedge, a singleton, or the complement of one of these). Nevertheless it is not completely
regular. -/
instance instTotallySeparatedSpace : TotallySeparatedSpace Mysior := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun p q hpq ↦ ?_
  by_cases hp : p = infty
  · subst hp
    obtain ⟨U, hU, hqU, hpU⟩ := exists_isClopen_mem_notMem (p := q) (q := infty)
      (Ne.symm hpq) (Ne.symm hpq)
    exact ⟨Uᶜ, hU.compl, hpU, by simpa using hqU⟩
  · obtain ⟨U, hU, hpU, hqU⟩ := exists_isClopen_mem_notMem hp hpq
    exact ⟨U, hU, hpU, hqU⟩

/-- Every wedge is compact: it is a set of isolated points together with `(x, 0)`, to which it
converges along the cofinite filter. -/
theorem isCompact_wedge (x : ℝ) : IsCompact (wedge x) := by
  have ht : Tendsto ((↑) : ↥(wedge x \ {mk x 0}) → Mysior) cofinite (𝓝 (mk x 0)) :=
    tendsto_cofinite_of_injective Subtype.val_injective fun i ↦ i.property.1
  convert ht.isCompact_insert_range_of_cofinite using 1
  rw [Subtype.range_coe, insert_sdiff_singleton, insert_eq_of_mem (mk_mem_wedge_self x)]

/-! ### Countability and compactness -/

/-- The point `(x, 0)` does not have a countable basis of neighbourhoods: a neighbourhood may omit
any point of the uncountable wedge at `x` other than `(x, 0)`. -/
theorem not_isCountablyGenerated_nhds_mk_zero (x : ℝ) : ¬(𝓝 (mk x 0)).IsCountablyGenerated := by
  intro _
  obtain ⟨s, hs⟩ := (𝓝 (mk x 0)).exists_antitone_basis
  have hc : (⋃ j, wedge x \ s j).Countable :=
    countable_iUnion fun j ↦ (mem_nhds_mk_zero_iff.1 (hs.mem j)).2.countable
  obtain ⟨t, ht, htU⟩ : ∃ t ∈ Ioo (0 : ℝ) 2, mk x t.toNNReal ∉ ⋃ j, wedge x \ s j := by
    by_contra! hall
    refine (Cardinal.Real.Ioo_countable_iff.1
      ((?_ : MapsTo (fun t : ℝ ↦ mk x t.toNNReal) _ _).countable_of_injOn ?_ hc)).not_gt two_pos
    · exact fun t ht ↦ hall t ht
    · intro a ha b hb hab
      have h' := congrArg ((↑) : ℝ≥0 → ℝ) (mk.inj hab).2
      rwa [Real.coe_toNNReal _ ha.1.le, Real.coe_toNNReal _ hb.1.le] at h'
  have ht0 : t.toNNReal ≠ 0 := by simpa using ht.1
  have hw : mk x t.toNNReal ∈ wedge x := mk_mem_wedge.2 ⟨by
    rw [← NNReal.coe_lt_coe, Real.coe_toNNReal _ ht.1.le]
    exact_mod_cast ht.2, Or.inl rfl⟩
  have hn : {mk x t.toNNReal}ᶜ ∈ 𝓝 (mk x 0) :=
    isClosed_singleton.isOpen_compl.mem_nhds fun h ↦ ht0 (mk.inj h).2.symm
  obtain ⟨j, -, hj⟩ := hs.toHasBasis.mem_iff.1 hn
  refine hj ?_ rfl
  by_contra hj'
  exact htU (mem_iUnion.2 ⟨j, hw, hj'⟩)

/-- Mysior's space is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Mysior := fun _ ↦
  not_isCountablyGenerated_nhds_mk_zero 0 inferInstance

/-- Mysior's space is not second countable. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology Mysior := fun _ ↦
  not_firstCountableTopology inferInstance

/-- Mysior's space is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace Mysior := fun _ ↦
  letI := metrizableSpaceMetric Mysior
  not_firstCountableTopology inferInstance

/-- Mysior's space is not separable: a dense set contains every isolated point, and the points
`(x, 1)` are isolated and uncountably many. -/
theorem not_separableSpace : ¬SeparableSpace Mysior := by
  rintro ⟨D, hD, hDd⟩
  have hsub : range (fun x : ℝ ↦ mk x 1) ⊆ D := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨_, rfl, h⟩ := hDd.inter_open_nonempty {mk x 1} (isOpen_singleton_mk one_ne_zero)
      (singleton_nonempty _)
    exact h
  have := (hD.mono hsub).preimage (f := fun x : ℝ ↦ mk x 1) fun a b h ↦ by simpa using h
  rw [preimage_range] at this
  exact Cardinal.not_countable_real this

/-- The points `(x, 0)` with `0 < x < 1` form an uncountable closed discrete set. -/
theorem isClosed_isDiscrete_not_countable_base_Ioo :
    IsClosed (base (Ioo 0 1)) ∧ IsDiscrete (base (Ioo 0 1)) ∧ ¬(base (Ioo 0 1)).Countable :=
  ⟨isClosed_base bddAbove_Ioo, isDiscrete_base _, not_countable_base_Ioo zero_lt_one⟩

/-- Mysior's space does not have countable extent. -/
theorem not_countableExtent : ¬∀ s : Set Mysior, ¬s.Countable → ∃ p, AccPt p (𝓟 s) := fun h ↦
  not_countable_base_Ioo zero_lt_one <|
    countableExtent_iff.1 h _ (isClosed_base bddAbove_Ioo) (isDiscrete_base _)

/-- Mysior's space is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace Mysior := fun _ ↦
  not_countableExtent countableExtent_of_lindelofSpace

/-- Mysior's space is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Mysior := fun _ ↦
  not_lindelofSpace inferInstance

/-- Mysior's space is not compact. -/
theorem not_compactSpace : ¬CompactSpace Mysior := fun _ ↦
  not_lindelofSpace inferInstance

/-- Mysior's space is not countably compact. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace Mysior := fun _ ↦
  not_countableExtent <|
    countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace

/-- Mysior's space is not sequentially compact. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace Mysior := fun _ ↦
  not_countablyCompactSpace inferInstance

/-- The point `infty` has no compact neighbourhood: a neighbourhood contains `tail n`, and so the
infinite closed discrete set of points `(x, 0)` with `n < x < n + 1`. Every other point has a
compact open neighbourhood, a wedge or a singleton. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Mysior := by
  intro _
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds infty
  obtain ⟨n, -, hn⟩ := hasBasis_nhds_infty.mem_iff.1 hKn
  have hsub : base (Ioo (n : ℝ) (n + 1)) ⊆ K :=
    image_subset_iff.2 fun x hx ↦ hn (mk_mem_tail.2 hx.1)
  have hfin := (hK.of_isClosed_subset (isClosed_base bddAbove_Ioo) hsub).finite (isDiscrete_base _)
  have := hfin.preimage mk_zero_injective.injOn
  rw [base, preimage_image_eq _ mk_zero_injective] at this
  exact Ioo_infinite (lt_add_one (n : ℝ)) this

end Mysior

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Function
open scoped NNReal

/-! ### Mysior's space -/

namespace Mysior

/-- Mysior's space does not satisfy the countable chain condition: the singletons `{(x, 1)}` are
uncountably many disjoint nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Mysior), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hc := h (range fun x : ℝ ↦ ({mk x 1} : Set Mysior))
    (forall_mem_range.2 fun x ↦ ⟨isOpen_singleton_mk one_ne_zero, singleton_nonempty _⟩) (by
      rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
      exact disjoint_singleton.2 fun h ↦ hne (by simp only [h]))
  refine Cardinal.not_countable_real
    (MapsTo.countable_of_injOn (f := fun x : ℝ ↦ ({mk x 1} : Set Mysior))
      (fun x _ ↦ mem_range_self x) (fun a _ b _ hab ↦ ?_) hc)
  simpa using hab

/-- Mysior's space is scattered: a nonempty set has an isolated point off the base line, or a point
of the base line, isolated in it by its wedge, or else it is `{infty}`. -/
instance instScatteredSpace : ScatteredSpace Mysior := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases hup : ∃ x y, y ≠ 0 ∧ mk x y ∈ s
  · obtain ⟨x, y, hy, hxy⟩ := hup
    exact ⟨mk x y, hxy, {mk x y}, (isOpen_singleton_mk hy).mem_nhds rfl, inter_subset_left⟩
  push Not at hup
  by_cases hb : ∃ x, mk x 0 ∈ s
  · obtain ⟨x, hx⟩ := hb
    refine ⟨mk x 0, hx, wedge x, (isOpen_wedge x).mem_nhds (mk_mem_wedge_self x), ?_⟩
    rintro p ⟨hpw, hps⟩
    cases p with
    | infty => exact absurd hpw (infty_notMem_wedge x)
    | mk a t =>
      by_cases ht : t = 0
      · subst ht
        rw [mk_zero_mem_wedge.1 hpw]
        rfl
      · exact absurd hps (hup a t ht)
  push Not at hb
  obtain ⟨p, hp⟩ := hs
  cases p with
  | infty => exact ⟨infty, hp, univ, univ_mem, fun q ⟨_, hq⟩ ↦ by
      cases q with
      | infty => rfl
      | mk a t =>
        by_cases ht : t = 0
        · subst ht
          exact absurd hq (hb a)
        · exact absurd hq (hup a t ht)⟩
  | mk a t =>
    by_cases ht : t = 0
    · subst ht
      exact absurd hp (hb a)
    · exact absurd hp (hup a t ht)

/-- The points `(-n, 1)`, `n : ℕ`, form a closed set: a wedge contains at most two of them, and
`tail 0` contains none. -/
theorem isClosed_range_mk_neg_one : IsClosed (range fun n : ℕ ↦ mk (-n) 1) := by
  refine isOpen_compl_iff.1 ⟨fun x _ ↦ ?_, fun _ ↦ ⟨0, ?_⟩⟩
  · refine ((finite_singleton (mk (x + 1) 1)).insert (mk x 1)).subset ?_
    rintro p ⟨hpw, hp⟩
    rw [mem_compl_iff, not_not] at hp
    obtain ⟨n, rfl⟩ := hp
    obtain ⟨-, h | h⟩ := mk_mem_wedge.1 hpw
    · exact .inl (by simp [h])
    · exact .inr (by simp [h])
  · rintro p hp ⟨n, rfl⟩
    have := mk_mem_tail.1 hp
    push_cast at this
    linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]

/-- Mysior's space is not pseudocompact: the points `(-n, 1)` form an infinite closed set of
isolated points. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Mysior := by
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
    (infinite_range_of_injective fun m n h ↦ ?_) isClosed_range_mk_neg_one ?_
  · simpa using h
  · rintro _ ⟨n, rfl⟩
    exact isOpen_singleton_mk one_ne_zero

/-- The abscissae `1 / (k + 1)` used in the proof that Mysior's space is not countably
paracompact. -/
noncomputable def abscissa (k : ℕ) : ℝ := 1 / (k + 1)

/-- The abscissae are positive. -/
theorem abscissa_pos (k : ℕ) : 0 < abscissa k := by
  unfold abscissa
  positivity

/-- The abscissae are at most `1`. -/
theorem abscissa_le_one (k : ℕ) : abscissa k ≤ 1 := by
  unfold abscissa
  rw [div_le_one (by positivity)]
  linarith [(k.cast_nonneg : (0 : ℝ) ≤ k)]

/-- The abscissae are distinct. -/
theorem abscissa_injective : Injective abscissa := fun j k h ↦ by
  unfold abscissa at h
  rw [one_div, one_div, inv_inj, add_left_inj] at h
  exact_mod_cast h

/-- The point `(z, z - 1 / (k + 1))`, which for `1 < z < 2` lies on the vertical segment of the
wedge at `z` and on the slanted segment of the wedge at `1 / (k + 1)`. -/
noncomputable def crossing (k : ℕ) (z : ℝ) : Mysior := mk z (z - abscissa k).toNNReal

/-- For `1 < z < 2`, the crossing point lies in the wedge at `z`. -/
theorem crossing_mem_wedge {k : ℕ} {z : ℝ} (hz : z ∈ Ioo 1 2) : crossing k z ∈ wedge z := by
  refine mk_mem_wedge.2 ⟨?_, Or.inl rfl⟩
  rw [← NNReal.coe_lt_coe, Real.coe_toNNReal _ (by linarith [abscissa_le_one k, hz.1])]
  push_cast
  linarith [abscissa_pos k, hz.2]

/-- For `1 < z < 2`, the crossing point lies in the wedge at `1 / (k + 1)`. -/
theorem crossing_mem_wedge_abscissa {k : ℕ} {z : ℝ} (hz : z ∈ Ioo 1 2) :
    crossing k z ∈ wedge (abscissa k) := by
  have h0 : 0 ≤ z - abscissa k := by linarith [abscissa_le_one k, hz.1]
  refine mk_mem_wedge.2 ⟨(crossing_mem_wedge (k := k) hz |> mk_mem_wedge.1).1, Or.inr ?_⟩
  rw [Real.coe_toNNReal _ h0]
  ring

/-- For fixed `z` with `1 < z < 2`, the crossing points are distinct. -/
theorem crossing_injective {z : ℝ} (hz : z ∈ Ioo 1 2) : Injective fun k ↦ crossing k z :=
  fun j k h ↦ by
    have h' := congrArg ((↑) : ℝ≥0 → ℝ) (mk.inj h).2
    rw [Real.coe_toNNReal _ (by linarith [abscissa_le_one j, hz.1]),
      Real.coe_toNNReal _ (by linarith [abscissa_le_one k, hz.1])] at h'
    exact abscissa_injective (by linarith)

/-- **Mysior's space is not countably paracompact.** The closed sets `Fₙ` of points of the base
line at the abscissae `1 / (k + 1)`, `k ≥ n`, decrease to the empty set. If `Gₙ ⊇ Fₙ` are open,
then for all but countably many `z` with `1 < z < 2`, every `Gₙ` contains the points
`(z, z - 1 / (k + 1))`, `k ≥ n`, which converge to `(z, 0)`; so `(z, 0)` lies in the closure of
every `Gₙ`. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Mysior := by
  intro hX
  set F : ℕ → Set Mysior := fun n ↦ base {y | ∃ k, n ≤ k ∧ y = abscissa k}
  have hFc n : IsClosed (F n) := isClosed_base ⟨1, by
    rintro _ ⟨k, -, rfl⟩
    exact abscissa_le_one k⟩
  have hFa : Antitone F := fun m n hmn ↦
    image_mono fun y ⟨k, hk, hy⟩ ↦ ⟨k, hmn.trans hk, hy⟩
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun p hp ↦ ?_
    rw [mem_iInter] at hp
    obtain ⟨_, ⟨k, -, rfl⟩, rfl⟩ := hp 0
    obtain ⟨_, ⟨j, hj, rfl⟩, h⟩ := hp (k + 1)
    have := abscissa_injective (mk_zero_injective h)
    omega
  obtain ⟨G, hGo, hFG, -, hG⟩ := hX.exists_open_iInter_closure_eq_empty hFc hFa hF
  -- The bad values of `z`: those for which some crossing point is missing from some `Gₙ`.
  set E : ℕ → ℕ → Set ℝ := fun n k ↦ {z | z ∈ Ioo 1 2 ∧ n ≤ k ∧ crossing k z ∉ G n}
  have hE n k : (E n k).Countable := by
    by_cases hnk : n ≤ k
    · have hfin : (wedge (abscissa k) \ G n).Finite :=
        (hGo n).1 _ (hFG n ⟨abscissa k, ⟨k, hnk, rfl⟩, rfl⟩)
      refine MapsTo.countable_of_injOn (f := fun z ↦ crossing k z) (t := wedge (abscissa k) \ G n)
        (fun z hz ↦ ⟨crossing_mem_wedge_abscissa hz.1, hz.2.2⟩) ?_ hfin.countable
      exact fun a _ b _ h ↦ (mk.inj h).1
    · exact countable_empty.mono fun z hz ↦ absurd hz.2.1 hnk
  obtain ⟨z, hz, hzE⟩ : ∃ z ∈ Ioo (1 : ℝ) 2, z ∉ ⋃ n, ⋃ k, E n k := by
    by_contra! h
    exact (Cardinal.Real.Ioo_countable_iff.1
      ((countable_iUnion fun n ↦ countable_iUnion fun k ↦ hE n k).mono h)).not_gt
      (by norm_num)
  refine (eq_empty_iff_forall_notMem.1 hG) (mk z 0) (mem_iInter.2 fun n ↦ ?_)
  have hmem k : crossing (k + n) z ∈ G n := by
    by_contra hk
    exact hzE (mem_iUnion₂.2 ⟨n, k + n, hz, Nat.le_add_left n k, hk⟩)
  have hinj : Injective fun k ↦ crossing (k + n) z :=
    (crossing_injective hz).comp fun a b h ↦ by simpa using h
  exact mem_closure_of_tendsto
    (tendsto_cofinite_of_injective hinj fun k ↦ crossing_mem_wedge hz)
    (Eventually.of_forall hmem)

end Mysior

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.NonUrysohn
section _Consolidated_004

/-!
# A countable Hausdorff space that is not Urysohn

In this file we define `TopologyByExample.NonUrysohn`, a countable space that is Hausdorff but not
Urysohn (T₂½). Its points are two *poles* `pole i` (`i : Bool`), points `mid n` (`n : ℕ`), and
points `iso i n m` (`i : Bool`, `n m : ℕ`), which are isolated.

* A basic neighbourhood of `pole i` is `pole i` together with all `iso i n m` with `N ≤ n`.
* A basic neighbourhood of `mid n` is `mid n` together with all `iso i n m` (`i` arbitrary) with
  `M ≤ m`.

So the points `iso i n m`, for fixed `i` and `n`, form a sequence converging to `mid n`, and the
points `mid n` converge to neither pole but lie in the closure of every neighbourhood of each pole.
Two distinct points have disjoint neighbourhoods (the poles have neighbourhoods on different sides
`i`, and a neighbourhood of a pole can be chosen to avoid the column `n` of a given `mid n`), so
the space is Hausdorff. But the closures of any neighbourhood of `pole false` and of any
neighbourhood of `pole true` meet (both contain `mid n` for every large `n`), so the space is not
Urysohn. In particular every continuous map from it to a Urysohn space, such as `ℝ`, takes the same
value at the two poles.

The space is countable, and each point has a countable neighbourhood base, so it is second
countable. The points `mid n` form a sequence with no cluster point, so the space is not countably
compact.

## Main definitions

* `TopologyByExample.NonUrysohn`: the space.
* `TopologyByExample.NonUrysohn.poleNhd`, `TopologyByExample.NonUrysohn.midNhd`: the basic
  neighbourhoods of the poles and of the points `mid n`.

## Main statements

* `TopologyByExample.NonUrysohn.isOpen_iff`, `TopologyByExample.NonUrysohn.hasBasis_nhds_pole`,
  `TopologyByExample.NonUrysohn.hasBasis_nhds_mid`, `TopologyByExample.NonUrysohn.nhds_iso`:
  open sets and neighbourhoods.
* Instances: `Countable`, `FirstCountableTopology`, `SecondCountableTopology`, `T2Space`.
* `TopologyByExample.NonUrysohn.closure_inter_closure_nonempty`: the closures of a neighbourhood
  of `pole false` and a neighbourhood of `pole true` meet.
* `TopologyByExample.NonUrysohn.not_t25Space`: the space is not Urysohn.
* `TopologyByExample.NonUrysohn.eq_of_continuous`: a continuous map to a Urysohn space agrees on
  the two poles.
* `TopologyByExample.NonUrysohn.not_countablyCompactSpace`: the space is not countably compact.

## Connectedness

The space is totally disconnected
(`TopologyByExample.NonUrysohn.instTotallyDisconnectedSpace`): its isolated points are clopen,
and a set containing two points that are not isolated splits into two open pieces. Not being
Urysohn, it is not totally separated.

## Tags

Urysohn space, T₂½, completely Hausdorff, Hausdorff, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The points of a countable Hausdorff space that is not Urysohn: two poles, a point `mid n` for
each `n : ℕ`, and isolated points `iso i n m`. The point `iso i n m` lies on the side `i` (it is
near `pole i`) and in the column `n` (it is near `mid n`). -/
inductive NonUrysohn : Type
  /-- The two poles. -/
  | pole (i : Bool)
  /-- The points in the closure of every neighbourhood of either pole. -/
  | mid (n : ℕ)
  /-- The isolated points. -/
  | iso (i : Bool) (n m : ℕ)
  deriving DecidableEq

namespace NonUrysohn

/-- An encoding of the points, used to show that there are countably many. -/
def encode : NonUrysohn → Bool ⊕ ℕ ⊕ (Bool × ℕ × ℕ)
  | pole i => .inl i
  | mid n => .inr (.inl n)
  | iso i n m => .inr (.inr (i, n, m))

/-- The encoding of the points is injective. -/
theorem encode_injective : Function.Injective encode := by
  rintro (_ | _ | _) (_ | _ | _) h <;> simp_all [encode]

/-- The space is countable. -/
instance : Countable NonUrysohn := encode_injective.countable

/-- A set is open if, whenever it contains `pole i`, it contains `iso i n m` for all large `n` and
all `m`, and whenever it contains `mid n`, it contains `iso i n m` for both `i` and all large
`m`. -/
instance : TopologicalSpace NonUrysohn where
  IsOpen U := (∀ i, pole i ∈ U → ∀ᶠ n in atTop, ∀ m, iso i n m ∈ U) ∧
    ∀ n, mid n ∈ U → ∀ᶠ m in atTop, ∀ i, iso i n m ∈ U
  isOpen_univ := by simp
  isOpen_inter s t hs ht :=
    ⟨fun i hi ↦ ((hs.1 i hi.1).and (ht.1 i hi.2)).mono fun _ h m ↦ ⟨h.1 m, h.2 m⟩,
      fun n hn ↦ ((hs.2 n hn.1).and (ht.2 n hn.2)).mono fun _ h i ↦ ⟨h.1 i, h.2 i⟩⟩
  isOpen_sUnion S hS :=
    ⟨fun i ⟨t, ht, hi⟩ ↦ ((hS t ht).1 i hi).mono fun _ h m ↦ ⟨t, ht, h m⟩,
      fun n ⟨t, ht, hn⟩ ↦ ((hS t ht).2 n hn).mono fun _ h i ↦ ⟨t, ht, h i⟩⟩

/-- The open sets of the space, by definition. -/
theorem isOpen_iff {U : Set NonUrysohn} :
    IsOpen U ↔ (∀ i, pole i ∈ U → ∀ᶠ n in atTop, ∀ m, iso i n m ∈ U) ∧
      ∀ n, mid n ∈ U → ∀ᶠ m in atTop, ∀ i, iso i n m ∈ U :=
  Iff.rfl

/-! ### Basic neighbourhoods -/

/-- The basic neighbourhood of `pole i`: the pole together with all `iso i n m` with `N ≤ n`. -/
def poleNhd (i : Bool) (N : ℕ) : Set NonUrysohn :=
  {x | match x with
    | pole j => j = i
    | mid _ => False
    | iso j n _ => j = i ∧ N ≤ n}

/-- The basic neighbourhood of `mid n`: the point together with all `iso i n m` with `M ≤ m`. -/
def midNhd (n M : ℕ) : Set NonUrysohn :=
  {x | match x with
    | pole _ => False
    | mid k => k = n
    | iso _ k m => k = n ∧ M ≤ m}

/-- The only pole in `poleNhd i N` is `pole i`. -/
@[simp] theorem pole_mem_poleNhd {i j : Bool} {N : ℕ} : pole j ∈ poleNhd i N ↔ j = i := Iff.rfl

/-- `poleNhd i N` contains no point `mid k`. -/
@[simp] theorem mid_notMem_poleNhd {i : Bool} {N k : ℕ} : mid k ∉ poleNhd i N := id

/-- The isolated points of `poleNhd i N` are those on the side `i` in columns `n ≥ N`. -/
@[simp] theorem iso_mem_poleNhd {i j : Bool} {N n m : ℕ} :
    iso j n m ∈ poleNhd i N ↔ j = i ∧ N ≤ n := Iff.rfl

/-- `midNhd n M` contains no pole. -/
@[simp] theorem pole_notMem_midNhd {j : Bool} {n M : ℕ} : pole j ∉ midNhd n M := id

/-- The only point `mid k` in `midNhd n M` is `mid n`. -/
@[simp] theorem mid_mem_midNhd {n M k : ℕ} : mid k ∈ midNhd n M ↔ k = n := Iff.rfl

/-- The isolated points of `midNhd n M` are those in the column `n` with `m ≥ M`. -/
@[simp] theorem iso_mem_midNhd {j : Bool} {n M k m : ℕ} :
    iso j k m ∈ midNhd n M ↔ k = n ∧ M ≤ m := Iff.rfl

/-- The basic neighbourhoods of the poles are open. -/
theorem isOpen_poleNhd (i : Bool) (N : ℕ) : IsOpen (poleNhd i N) := by
  refine ⟨fun j hj ↦ ?_, fun k hk ↦ absurd hk mid_notMem_poleNhd⟩
  rw [pole_mem_poleNhd] at hj
  exact (eventually_ge_atTop N).mono fun n hn m ↦ iso_mem_poleNhd.2 ⟨hj, hn⟩

/-- The basic neighbourhoods of the points `mid n` are open. -/
theorem isOpen_midNhd (n M : ℕ) : IsOpen (midNhd n M) := by
  refine ⟨fun j hj ↦ absurd hj pole_notMem_midNhd, fun k hk ↦ ?_⟩
  rw [mid_mem_midNhd] at hk
  exact (eventually_ge_atTop M).mono fun m hm i ↦ iso_mem_midNhd.2 ⟨hk, hm⟩

/-- The sets `poleNhd i N` form a base of neighbourhoods of `pole i`. -/
theorem hasBasis_nhds_pole (i : Bool) : (𝓝 (pole i)).HasBasis (fun _ ↦ True) (poleNhd i) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨N, _, hN⟩ ↦
    mem_of_superset ((isOpen_poleNhd i N).mem_nhds (by simp)) hN⟩⟩
  obtain ⟨V, hVt, hV, hiV⟩ := mem_nhds_iff.1 ht
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hV.1 i hiV)
  refine ⟨N, trivial, fun x hx ↦ hVt ?_⟩
  rcases x with j | k | ⟨j, n, m⟩
  · rw [pole_mem_poleNhd] at hx
    exact hx ▸ hiV
  · exact absurd hx mid_notMem_poleNhd
  · obtain ⟨rfl, hn⟩ := iso_mem_poleNhd.1 hx
    exact hN n hn m

/-- The sets `midNhd n M` form a base of neighbourhoods of `mid n`. -/
theorem hasBasis_nhds_mid (n : ℕ) : (𝓝 (mid n)).HasBasis (fun _ ↦ True) (midNhd n) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨M, _, hM⟩ ↦
    mem_of_superset ((isOpen_midNhd n M).mem_nhds (by simp)) hM⟩⟩
  obtain ⟨V, hVt, hV, hnV⟩ := mem_nhds_iff.1 ht
  obtain ⟨M, hM⟩ := eventually_atTop.1 (hV.2 n hnV)
  refine ⟨M, trivial, fun x hx ↦ hVt ?_⟩
  rcases x with j | k | ⟨j, k, m⟩
  · exact absurd hx pole_notMem_midNhd
  · rw [mid_mem_midNhd] at hx
    exact hx ▸ hnV
  · obtain ⟨rfl, hm⟩ := iso_mem_midNhd.1 hx
    exact hM m hm j

/-- The points `iso i n m` are isolated. -/
theorem isOpen_singleton_iso (i : Bool) (n m : ℕ) : IsOpen ({iso i n m} : Set NonUrysohn) :=
  ⟨fun _ h ↦ by simp at h, fun _ h ↦ by simp at h⟩

/-- The points `iso i n m` are closed. -/
theorem isClosed_singleton_iso (i : Bool) (n m : ℕ) : IsClosed ({iso i n m} : Set NonUrysohn) := by
  refine ⟨fun j _ ↦ (eventually_gt_atTop n).mono fun k hk m' ↦ ?_,
    fun k _ ↦ (eventually_gt_atTop m).mono fun m' hm' j ↦ ?_⟩
  · simp only [mem_compl_iff, mem_singleton_iff, iso.injEq, not_and]
    omega
  · simp only [mem_compl_iff, mem_singleton_iff, iso.injEq, not_and]
    omega

/-- The neighbourhood filter of an isolated point. -/
theorem nhds_iso (i : Bool) (n m : ℕ) : 𝓝 (iso i n m) = pure (iso i n m) :=
  (isOpen_singleton_iff_nhds_eq_pure _).1 (isOpen_singleton_iso i n m)

/-! ### Countability -/

/-- The space is first countable: each point has a neighbourhood base indexed by `ℕ`. -/
instance : FirstCountableTopology NonUrysohn where
  nhds_generated_countable
    | pole i => (hasBasis_nhds_pole i).isCountablyGenerated
    | mid n => (hasBasis_nhds_mid n).isCountablyGenerated
    | iso i n m => by rw [nhds_iso]; infer_instance

/-- The space is second countable: it is countable and first countable. -/
instance : SecondCountableTopology NonUrysohn := inferInstance

/-! ### Separation -/

/-- An isolated point and any other point have disjoint open neighbourhoods. -/
theorem exists_open_iso {i : Bool} {n m : ℕ} {y : NonUrysohn} (h : iso i n m ≠ y) :
    ∃ u v : Set NonUrysohn, IsOpen u ∧ IsOpen v ∧ iso i n m ∈ u ∧ y ∈ v ∧ Disjoint u v :=
  ⟨{iso i n m}, {iso i n m}ᶜ, isOpen_singleton_iso i n m,
    (isClosed_singleton_iso i n m).isOpen_compl, rfl, h.symm, disjoint_compl_right⟩

/-- The space is Hausdorff. Two poles are separated by `poleNhd false 0` and `poleNhd true 0`;
`pole i` and `mid k` by `poleNhd i (k + 1)` and `midNhd k 0`; `mid n` and `mid k` by `midNhd n 0`
and `midNhd k 0`; an isolated point by its singleton and the complement. -/
instance : T2Space NonUrysohn where
  t2 x y hxy := by
    rcases x with i | n | ⟨i, n, m⟩
    · rcases y with j | k | ⟨j, k, m⟩
      · refine ⟨poleNhd i 0, poleNhd j 0, isOpen_poleNhd i 0, isOpen_poleNhd j 0, by simp, by simp,
          disjoint_left.2 fun z hz hz' ↦ ?_⟩
        rcases z with _ | _ | _ <;> simp_all
      · refine ⟨poleNhd i (k + 1), midNhd k 0, isOpen_poleNhd _ _, isOpen_midNhd _ _, by simp,
          by simp, disjoint_left.2 fun z hz hz' ↦ ?_⟩
        rcases z with _ | _ | _ <;> simp_all
      · obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := exists_open_iso (Ne.symm hxy)
        exact ⟨v, u, hv, hu, hyv, hxu, huv.symm⟩
    · rcases y with j | k | ⟨j, k, m⟩
      · refine ⟨midNhd n 0, poleNhd j (n + 1), isOpen_midNhd _ _, isOpen_poleNhd _ _, by simp,
          by simp, disjoint_left.2 fun z hz hz' ↦ ?_⟩
        rcases z with _ | _ | _ <;> simp_all
      · refine ⟨midNhd n 0, midNhd k 0, isOpen_midNhd _ _, isOpen_midNhd _ _, by simp, by simp,
          disjoint_left.2 fun z hz hz' ↦ ?_⟩
        rcases z with _ | _ | _ <;> simp_all
      · obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := exists_open_iso (Ne.symm hxy)
        exact ⟨v, u, hv, hu, hyv, hxu, huv.symm⟩
    · exact exists_open_iso hxy

/-- For `N ≤ n`, the point `mid n` lies in the closure of the basic neighbourhood `poleNhd i N`
of either pole. -/
theorem mid_mem_closure_poleNhd {i : Bool} {N n : ℕ} (h : N ≤ n) :
    mid n ∈ closure (poleNhd i N) :=
  (mem_closure_iff_nhds_basis' (hasBasis_nhds_mid n)).2 fun M _ ↦ ⟨iso i n M, by simp [h]⟩

/-- The closures of a neighbourhood of `pole false` and of a neighbourhood of `pole true`
always meet. -/
theorem closure_inter_closure_nonempty {s t : Set NonUrysohn} (hs : s ∈ 𝓝 (pole false))
    (ht : t ∈ 𝓝 (pole true)) : (closure s ∩ closure t).Nonempty := by
  obtain ⟨N, -, hN⟩ := (hasBasis_nhds_pole false).mem_iff.1 hs
  obtain ⟨N', -, hN'⟩ := (hasBasis_nhds_pole true).mem_iff.1 ht
  exact ⟨mid (max N N'), closure_mono hN (mid_mem_closure_poleNhd (le_max_left N N')),
    closure_mono hN' (mid_mem_closure_poleNhd (le_max_right N N'))⟩

/-- The space is not Urysohn: the two poles have no neighbourhoods with disjoint closures. -/
theorem not_t25Space : ¬T25Space NonUrysohn := fun _ ↦ by
  obtain ⟨s, hs, t, ht, hst⟩ :=
    exists_nhds_disjoint_closure (x := pole false) (y := pole true) (by simp)
  exact (closure_inter_closure_nonempty hs ht).ne_empty hst.inter_eq

/-- A continuous map from the space to a Urysohn space (such as `ℝ`) takes the same value at the
two poles. -/
theorem eq_of_continuous {Y : Type*} [TopologicalSpace Y] [T25Space Y] {f : NonUrysohn → Y}
    (hf : Continuous f) : f (pole false) = f (pole true) := by
  by_contra hne
  obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure hne
  obtain ⟨z, hzs, hzt⟩ := closure_inter_closure_nonempty (hf.continuousAt.preimage_mem_nhds hs)
    (hf.continuousAt.preimage_mem_nhds ht)
  exact hst.le_bot ⟨hf.closure_preimage_subset s hzs, hf.closure_preimage_subset t hzt⟩

/-! ### Compactness -/

/-- Every point has a neighbourhood containing `mid n` for at most one `n`. -/
theorem exists_mem_nhds_eventually_mid_notMem (x : NonUrysohn) :
    ∃ U ∈ 𝓝 x, ∀ᶠ n in atTop, mid n ∉ U := by
  rcases x with i | k | ⟨i, k, m⟩
  · exact ⟨poleNhd i 0, (hasBasis_nhds_pole i).mem_of_mem trivial,
      Eventually.of_forall fun _ ↦ mid_notMem_poleNhd⟩
  · exact ⟨midNhd k 0, (hasBasis_nhds_mid k).mem_of_mem trivial,
      (eventually_gt_atTop k).mono fun n hn h ↦ hn.ne' (mid_mem_midNhd.1 h)⟩
  · exact ⟨{iso i k m}, (isOpen_singleton_iso i k m).mem_nhds rfl,
      Eventually.of_forall fun _ h ↦ by simp at h⟩

/-- The space is not countably compact: the sequence `mid n` has no cluster point. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace NonUrysohn := fun h ↦ by
  obtain ⟨x, -, hx⟩ := h.isCountablyCompact_univ.seq_clusterPt mid (by simp)
  obtain ⟨U, hU, hmid⟩ := exists_mem_nhds_eventually_mid_notMem x
  obtain ⟨n, hn, hn'⟩ := ((hx.frequently hU).and_eventually hmid).exists
  exact hn' hn

/-! ### Total disconnectedness -/

/-- A set containing every isolated point is open. -/
theorem isOpen_of_forall_iso_mem {U : Set NonUrysohn} (h : ∀ i n m, iso i n m ∈ U) : IsOpen U :=
  isOpen_iff.2 ⟨fun i _ ↦ .of_forall fun _ m ↦ h i _ m, fun _ _ ↦ .of_forall fun _ i ↦ h i _ _⟩

/-- The countable non-Urysohn space is totally disconnected. A preconnected set containing an
isolated point is that point, since the point is clopen. A preconnected set with no isolated
points and containing a point `x` lies in the union of the open sets `{x} ∪ I` and `{x}ᶜ`, where
`I` is the set of isolated points; it meets both only in points of `I`, so it is `{x}`. -/
instance instTotallyDisconnectedSpace : TotallyDisconnectedSpace NonUrysohn := by
  refine (totallyDisconnectedSpace_iff _).2 fun t _ ht x hx y hy ↦ ?_
  by_cases hiso : ∃ i n m, iso i n m ∈ t
  · obtain ⟨i, n, m, h⟩ := hiso
    have hsub := ht.subset_isClopen ⟨isClosed_singleton_iso i n m, isOpen_singleton_iso i n m⟩
      ⟨_, h, rfl⟩
    exact (hsub hx).trans (hsub hy).symm
  · simp only [not_exists] at hiso
    by_contra hxy
    obtain ⟨z, hzt, hz₁, hz₂⟩ := ht (insert x (range fun p : Bool × ℕ × ℕ ↦ iso p.1 p.2.1 p.2.2))
      {x}ᶜ (isOpen_of_forall_iso_mem fun i n m ↦ .inr ⟨(i, n, m), rfl⟩)
      (isOpen_of_forall_iso_mem fun i n m h ↦ hiso i n m (h ▸ hx)) (fun z _ ↦ by
        by_cases h : z = x
        · exact .inl (.inl h)
        · exact .inr h) ⟨x, hx, mem_insert _ _⟩ ⟨y, hy, Ne.symm hxy⟩
    rcases hz₁ with rfl | ⟨p, rfl⟩
    · exact hz₂ rfl
    · exact hiso _ _ _ hzt

end NonUrysohn

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Function
open scoped NNReal

/-! ### The countable non-Urysohn space -/

namespace NonUrysohn

/-- A point of the closure of a set that is isolated lies in the set. -/
theorem iso_mem_of_mem_closure {s : Set NonUrysohn} {i : Bool} {n m : ℕ}
    (h : iso i n m ∈ closure s) : iso i n m ∈ s := by
  obtain ⟨_, rfl, hx⟩ := mem_closure_iff.1 h _ (isOpen_singleton_iso i n m) rfl
  exact hx

/-- The basic neighbourhood `midNhd n M` is closed. -/
theorem isClosed_midNhd (n M : ℕ) : IsClosed (midNhd n M) := by
  refine closure_subset_iff_isClosed.1 fun x hx ↦ ?_
  rcases x with j | k | ⟨j, k, m⟩
  · obtain ⟨y, hy, hy'⟩ := mem_closure_iff.1 hx _ (isOpen_poleNhd j (n + 1)) (by simp)
    rcases y with _ | _ | _ <;> simp_all
  · obtain ⟨y, hy, hy'⟩ := mem_closure_iff.1 hx _ (isOpen_midNhd k 0) (by simp)
    rcases y with _ | _ | _ <;> simp_all
  · exact iso_mem_of_mem_closure hx

/-- The basic neighbourhood `poleNhd i N` is regular open: the closure adds only points `mid n`,
and every neighbourhood of `mid n` contains points on the other side. -/
theorem isRegularOpen_poleNhd (i : Bool) (N : ℕ) : IsRegularOpen (poleNhd i N) := by
  refine subset_antisymm (fun x hx ↦ ?_)
    (interior_maximal subset_closure (isOpen_poleNhd i N))
  have hxc := interior_subset hx
  rcases x with j | k | ⟨j, k, m⟩
  · obtain ⟨y, hy, hy'⟩ := mem_closure_iff.1 hxc _ (isOpen_poleNhd j 0) (by simp)
    rcases y with _ | _ | _ <;> simp_all
  · obtain ⟨M, -, hM⟩ := (hasBasis_nhds_mid k).mem_iff.1 (mem_interior_iff_mem_nhds.1 hx)
    have := iso_mem_of_mem_closure (hM (a := iso (!i) k M) (by simp))
    simp at this
  · exact iso_mem_of_mem_closure hxc

/-- The countable non-Urysohn space is semiregular: its basic neighbourhoods are regular open. -/
instance instSemiregularSpace : SemiregularSpace NonUrysohn := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs)
    fun x U hx hU ↦ ?_
  rcases x with i | n | ⟨i, n, m⟩
  · obtain ⟨N, -, hN⟩ := (hasBasis_nhds_pole i).mem_iff.1 (hU.mem_nhds hx)
    exact ⟨poleNhd i N, isRegularOpen_poleNhd i N, by simp, hN⟩
  · obtain ⟨M, -, hM⟩ := (hasBasis_nhds_mid n).mem_iff.1 (hU.mem_nhds hx)
    exact ⟨midNhd n M, IsClopen.isRegularOpen ⟨isClosed_midNhd n M, isOpen_midNhd n M⟩,
      by simp, hM⟩
  · exact ⟨{iso i n m},
      IsClopen.isRegularOpen ⟨isClosed_singleton_iso i n m, isOpen_singleton_iso i n m⟩, rfl,
      singleton_subset_iff.2 hx⟩

/-- The countable non-Urysohn space is scattered: a nonempty set contains an isolated point, or a
point `mid n`, isolated in it by `midNhd n 0`, or else a pole, isolated in it by `poleNhd i 0`. -/
instance instScatteredSpace : ScatteredSpace NonUrysohn := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases hiso : ∃ i n m, iso i n m ∈ s
  · obtain ⟨i, n, m, h⟩ := hiso
    exact ⟨_, h, _, (isOpen_singleton_iso i n m).mem_nhds rfl, inter_subset_left⟩
  push Not at hiso
  by_cases hmid : ∃ n, mid n ∈ s
  · obtain ⟨n, h⟩ := hmid
    refine ⟨_, h, _, (hasBasis_nhds_mid n).mem_of_mem (i := 0) trivial, ?_⟩
    rintro (j | k | ⟨j, k, m⟩) ⟨hy, hy'⟩
    · simp at hy
    · simp_all
    · exact absurd hy' (hiso j k m)
  push Not at hmid
  obtain ⟨x, hx⟩ := hs
  rcases x with i | n | ⟨i, n, m⟩
  · refine ⟨_, hx, _, (hasBasis_nhds_pole i).mem_of_mem (i := 0) trivial, ?_⟩
    rintro (j | k | ⟨j, k, m⟩) ⟨hy, hy'⟩
    · simp_all
    · exact absurd hy' (hmid k)
    · exact absurd hy' (hiso j k m)
  · exact absurd hx (hmid n)
  · exact absurd hx (hiso i n m)

/-- The column `n` with its limit `mid n` is compact. -/
theorem isCompact_column (n : ℕ) :
    IsCompact (insert (mid n) (range (iso false n)) ∪ insert (mid n) (range (iso true n))) := by
  have ht (i : Bool) : Tendsto (iso i n) atTop (𝓝 (mid n)) :=
    (hasBasis_nhds_mid n).tendsto_right_iff.2 fun M _ ↦
      (eventually_ge_atTop M).mono fun m hm ↦ iso_mem_midNhd.2 ⟨rfl, hm⟩
  exact (ht false).isCompact_insert_range.union (ht true).isCompact_insert_range

/-- **The countable non-Urysohn space is pseudocompact.** Continuity at the poles bounds a
continuous real function on the columns from some `N` on, together with their limits `mid n`, which
lie in the closure of the basic neighbourhoods of the poles; the finitely many columns before `N`
are compact. -/
instance instPseudocompactSpace : PseudocompactSpace NonUrysohn := by
  refine ⟨fun f ↦ ?_⟩
  suffices h : Bornology.IsBounded (range f) from ⟨h.bddAbove, h.bddBelow⟩
  have hN (i : Bool) : ∃ N, poleNhd i N ⊆ f ⁻¹' Metric.ball (f (pole i)) 1 := by
    obtain ⟨N, -, hN⟩ := (hasBasis_nhds_pole i).mem_iff.1
      (f.continuous.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ one_pos))
    exact ⟨N, hN⟩
  choose N hN using hN
  set M := max (N false) (N true)
  have hmono (i : Bool) (hi : N i ≤ M) : poleNhd i M ⊆ poleNhd i (N i) := by
    rintro (j | k | ⟨j, k, m⟩) h
    · exact h
    · exact h
    · exact ⟨h.1, hi.trans h.2⟩
  set U := poleNhd false M ∪ poleNhd true M
  have hU : Bornology.IsBounded (f '' U) := by
    refine ((Metric.isBounded_ball (x := f (pole false)) (r := 1)).union
      (Metric.isBounded_ball (x := f (pole true)) (r := 1))).subset ?_
    rintro _ ⟨p, hp | hp, rfl⟩
    · exact .inl (hN false (hmono false (le_max_left _ _) hp))
    · exact .inr (hN true (hmono true (le_max_right _ _) hp))
  have hcl : Bornology.IsBounded (f '' closure U) :=
    hU.closure.subset (image_closure_subset_closure_image f.continuous)
  set K := ⋃ n < M, (insert (mid n) (range (iso false n)) ∪ insert (mid n) (range (iso true n)))
  have hK : IsCompact K := (finite_lt_nat M).isCompact_biUnion fun n _ ↦ isCompact_column n
  refine (hcl.union (hK.image f.continuous).isBounded).subset ?_
  rintro _ ⟨p, rfl⟩
  rcases p with i | n | ⟨i, n, m⟩
  · refine .inl (mem_image_of_mem f (subset_closure ?_))
    cases i
    · exact .inl (by simp)
    · exact .inr (by simp)
  · by_cases h : n < M
    · exact .inr (mem_image_of_mem f (mem_iUnion₂.2 ⟨n, h, Or.inl (mem_insert _ _)⟩))
    · exact .inl (mem_image_of_mem f
        (closure_mono subset_union_left (mid_mem_closure_poleNhd (not_lt.1 h))))
  · by_cases h : n < M
    · refine .inr (mem_image_of_mem f (mem_iUnion₂.2 ⟨n, h, ?_⟩))
      cases i
      · exact Or.inl (Or.inr ⟨m, rfl⟩)
      · exact Or.inr (Or.inr ⟨m, rfl⟩)
    · refine .inl (mem_image_of_mem f (subset_closure ?_))
      cases i
      · exact .inl (by simp [not_lt.1 h])
      · exact .inr (by simp [not_lt.1 h])

end NonUrysohn

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.MinimalHausdorffIdentification
section _Consolidated_005

/-!
# The ordered-column presentation of the minimal Hausdorff space

The ordered column has order type `ω + 1 + ω*`. Its left and right points are indexed
from zero: index `m` represents the positive integer `m + 1` or its negative.
Columns are also indexed from zero. Adding two poles with the prescribed one-sided
column tails gives a space homeomorphic to `NonUrysohn`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MinimalHausdorff

/-- The ordered set `1, 2, …, ω, …, -2, -1`, with finite indices shifted down by one. -/
def Column := WithTop ℕ ⊕ₗ ℕᵒᵈ

instance : LinearOrder Column := inferInstanceAs (LinearOrder (WithTop ℕ ⊕ₗ ℕᵒᵈ))
instance : TopologicalSpace Column := Preorder.topology Column
instance : OrderTopology Column := ⟨rfl⟩

/-- The central point of the ordered column. -/
def center : Column := toLex (Sum.inl ⊤)

/-- A point on the increasing left side. -/
def left (m : ℕ) : Column := toLex (Sum.inl (m : WithTop ℕ))

/-- A point on the decreasing right side. -/
def right (m : ℕ) : Column := toLex (Sum.inr (OrderDual.toDual m))

/-- Every column point is central or lies on one of the two sides. -/
theorem column_cases (x : Column) : x = center ∨ (∃ m, x = left m) ∨ ∃ m, x = right m := by
  obtain ⟨x | x, rfl⟩ := toLex.surjective x
  · cases x with
    | top => exact .inl rfl
    | coe m => exact .inr (.inl ⟨m, rfl⟩)
  · exact .inr (.inr ⟨x, rfl⟩)

/-- The left points are ordered by their indices. -/
@[simp] theorem left_lt_left {m n : ℕ} : left m < left n ↔ m < n := by
  exact Sum.Lex.inl_lt_inl_iff.trans WithTop.coe_lt_coe

/-- The right points are ordered by the reverse of their indices. -/
@[simp] theorem right_lt_right {m n : ℕ} : right m < right n ↔ n < m :=
  Sum.Lex.inr_lt_inr_iff

/-- Every left point is below the centre. -/
@[simp] theorem left_lt_center (m : ℕ) : left m < center := by
  exact Sum.Lex.inl_lt_inl_iff.2 (WithTop.coe_lt_top m)

/-- Every right point is above the centre. -/
@[simp] theorem center_lt_right (m : ℕ) : center < right m := Sum.Lex.inl_lt_inr _ _

/-- Every left point is below every right point. -/
@[simp] theorem left_lt_right (m n : ℕ) : left m < right n := Sum.Lex.inl_lt_inr _ _

/-- Distinct indices give distinct left points. -/
@[simp] theorem left_inj {m n : ℕ} : left m = left n ↔ m = n := by
  change toLex (Sum.inl (m : WithTop ℕ) : WithTop ℕ ⊕ ℕᵒᵈ) =
    toLex (Sum.inl (n : WithTop ℕ)) ↔ m = n
  simp

/-- Distinct indices give distinct right points. -/
@[simp] theorem right_inj {m n : ℕ} : right m = right n ↔ m = n := by
  change toLex (Sum.inr (OrderDual.toDual m) : WithTop ℕ ⊕ ℕᵒᵈ) =
    toLex (Sum.inr (OrderDual.toDual n)) ↔ m = n
  simp

/-- Every point on the left side is isolated in the order topology. -/
theorem isOpen_singleton_left (m : ℕ) : IsOpen ({left m} : Set Column) := by
  cases m with
  | zero =>
    have h : Iio (left 1) = ({left 0} : Set Column) := by
      ext x
      rcases column_cases x with rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩
      · simp [ne_of_gt (left_lt_center 0), not_lt_of_gt (left_lt_center 1)]
      · simp only [mem_Iio, left_lt_left, mem_singleton_iff, left_inj]
        omega
      · simp [ne_of_gt (left_lt_right 0 n), not_lt_of_gt (left_lt_right 1 n)]
    rw [← h]
    exact isOpen_Iio
  | succ m =>
    have h : Ioo (left m) (left (m + 2)) = ({left (m + 1)} : Set Column) := by
      ext x
      rcases column_cases x with rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩
      · simp [ne_of_gt (left_lt_center (m + 1)), not_lt_of_gt (left_lt_center (m + 2))]
      · simp only [mem_Ioo, left_lt_left, mem_singleton_iff, left_inj]
        omega
      · simp [ne_of_gt (left_lt_right (m + 1) n),
          not_lt_of_gt (left_lt_right (m + 2) n)]
    rw [← h]
    exact isOpen_Ioo

/-- Every point on the right side is isolated in the order topology. -/
theorem isOpen_singleton_right (m : ℕ) : IsOpen ({right m} : Set Column) := by
  cases m with
  | zero =>
    have h : Ioi (right 1) = ({right 0} : Set Column) := by
      ext x
      rcases column_cases x with rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩
      · simp [ne_of_lt (center_lt_right 0), not_lt_of_gt (center_lt_right 1)]
      · simp [ne_of_lt (left_lt_right n 0), not_lt_of_gt (left_lt_right n 1)]
      · simp only [mem_Ioi, right_lt_right, mem_singleton_iff, right_inj]
        omega
    rw [← h]
    exact isOpen_Ioi
  | succ m =>
    have h : Ioo (right (m + 2)) (right m) = ({right (m + 1)} : Set Column) := by
      ext x
      rcases column_cases x with rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩
      · simp [ne_of_lt (center_lt_right (m + 1)), not_lt_of_gt (center_lt_right (m + 2))]
      · simp [ne_of_lt (left_lt_right n (m + 1)),
          not_lt_of_gt (left_lt_right n (m + 2))]
      · simp only [mem_Ioo, right_lt_right, mem_singleton_iff, right_inj]
        omega
    rw [← h]
    exact isOpen_Ioo

/-- The left side converges to the central point in the order topology. -/
theorem tendsto_left : Tendsto left atTop (𝓝 center) := by
  rw [tendsto_order]
  constructor
  · intro x hx
    rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩
    · exact (lt_irrefl _ hx).elim
    · exact (eventually_gt_atTop m).mono fun n hn ↦ left_lt_left.2 hn
    · exact (not_lt_of_gt (center_lt_right m) hx).elim
  · intro x hx
    rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩
    · exact (lt_irrefl _ hx).elim
    · exact (not_lt_of_gt (left_lt_center m) hx).elim
    · exact .of_forall fun n ↦ left_lt_right n m

/-- The right side converges to the central point in the order topology. -/
theorem tendsto_right : Tendsto right atTop (𝓝 center) := by
  rw [tendsto_order]
  constructor
  · intro x hx
    rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩
    · exact (lt_irrefl _ hx).elim
    · exact .of_forall fun n ↦ left_lt_right m n
    · exact (not_lt_of_gt (center_lt_right m) hx).elim
  · intro x hx
    rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩
    · exact (lt_irrefl _ hx).elim
    · exact (not_lt_of_gt (left_lt_center m) hx).elim
    · exact (eventually_gt_atTop m).mono fun n hn ↦ right_lt_right.2 hn

/-- A subset of the ordered column is open exactly when, if it contains the centre,
it contains a tail of each side. -/
theorem isOpen_column_iff {U : Set Column} :
    IsOpen U ↔ (center ∈ U → (∀ᶠ m in atTop, left m ∈ U) ∧
      ∀ᶠ m in atTop, right m ∈ U) := by
  constructor
  · intro hU hc
    exact ⟨tendsto_left.eventually (hU.mem_nhds hc),
      tendsto_right.eventually (hU.mem_nhds hc)⟩
  · intro hU
    rw [isOpen_iff_mem_nhds]
    intro x hx
    rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩
    · obtain ⟨hl, hr⟩ := hU hx
      obtain ⟨M, hM⟩ := eventually_atTop.1 (hl.and hr)
      refine mem_of_superset (Ioo_mem_nhds (left_lt_center M) (center_lt_right M)) ?_
      intro y hy
      rcases column_cases y with rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩
      · exact hx
      · exact (hM n (le_of_lt (left_lt_left.1 hy.1))).1
      · exact (hM n (le_of_lt (right_lt_right.1 hy.2))).2
    · exact mem_of_superset ((isOpen_singleton_left m).mem_nhds rfl)
        (singleton_subset_iff.2 hx)
    · exact mem_of_superset ((isOpen_singleton_right m).mem_nhds rfl)
        (singleton_subset_iff.2 hx)

/-- Side `false` is the positive side, and side `true` is the negative side. -/
def side (i : Bool) (m : ℕ) : Column := if i then right m else left m

/-- The open sets of the product with a discrete set of column indices are precisely
those whose sections in every column are open. -/
theorem isOpen_product_iff {U : Set (Column × ℕ)} :
    IsOpen U ↔ ∀ n, IsOpen ((fun x ↦ (x, n)) ⁻¹' U) := by
  constructor
  · intro h n
    exact h.preimage (continuous_id.prodMk continuous_const)
  · intro h
    rw [isOpen_prod_iff]
    intro x n hx
    refine ⟨(fun x ↦ (x, n)) ⁻¹' U, {n}, h n, isOpen_discrete _, hx, rfl, ?_⟩
    rintro ⟨y, m⟩ ⟨hy, hm⟩
    obtain rfl := mem_singleton_iff.1 hm
    exact hy

/-- The product of the ordered column with the discrete natural numbers, with two
additional poles. Index `n` denotes the positive column number `n + 1`. -/
def Space := Bool ⊕ (Column × ℕ)

/-- The topology extends the product topology by one-sided tails at the two poles. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (Sum.inr ⁻¹' U : Set (Column × ℕ)) ∧
    ∀ i, Sum.inl i ∈ U → ∀ᶠ n in atTop, ∀ m, Sum.inr (side i m, n) ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ .of_forall fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1,
    fun i hi ↦ ((hU.2 i hi.1).and (hV.2 i hi.2)).mono fun n hn m ↦ ⟨hn.1 m, hn.2 m⟩⟩
  isOpen_sUnion S hS := by
    constructor
    · rw [isOpen_iff_mem_nhds]
      rintro x ⟨U, hUS, hxU⟩
      exact mem_of_superset ((hS U hUS).1.mem_nhds hxU) fun y hy ↦ ⟨U, hUS, hy⟩
    · rintro i ⟨U, hUS, hiU⟩
      exact ((hS U hUS).2 i hiU).mono fun n hn m ↦ ⟨U, hUS, hn m⟩

/-- The topology of the ordered-column presentation, stated directly. -/
theorem isOpen_space_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (Sum.inr ⁻¹' U : Set (Column × ℕ)) ∧
      ∀ i, Sum.inl i ∈ U → ∀ᶠ n in atTop, ∀ m, Sum.inr (side i m, n) ∈ U := Iff.rfl

/-- The reindexing from the ordered-column presentation to the two-pole presentation. -/
def toNonUrysohn : Space → NonUrysohn
  | .inl i => .pole i
  | .inr (x, n) => match ofLex x with
    | .inl none => .mid n
    | .inl (some m) => .iso false n m
    | .inr m => .iso true n m

/-- The inverse reindexing, sending each pair of convergent sequences to its ordered column. -/
def fromNonUrysohn : NonUrysohn → Space
  | .pole i => .inl i
  | .mid n => .inr (center, n)
  | .iso i n m => .inr (side i m, n)

/-- The positive and negative poles map to the corresponding poles. -/
@[simp] theorem toNonUrysohn_pole (i : Bool) : toNonUrysohn (.inl i) = .pole i := rfl

/-- The central point of column `n` maps to its limit point. -/
@[simp] theorem toNonUrysohn_center (n : ℕ) :
    toNonUrysohn (.inr (center, n)) = .mid n := rfl

/-- The side points map to the corresponding isolated points. -/
@[simp] theorem toNonUrysohn_side (i : Bool) (n m : ℕ) :
    toNonUrysohn (.inr (side i m, n)) = .iso i n m := by cases i <;> rfl

/-- The two point correspondences are inverse. -/
theorem from_to (x : Space) : fromNonUrysohn (toNonUrysohn x) = x := by
  rcases x with i | ⟨x, n⟩
  · rfl
  · rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩ <;> rfl

/-- The two point correspondences are inverse. -/
theorem to_from (x : NonUrysohn) : toNonUrysohn (fromNonUrysohn x) = x := by
  cases x with
  | pole i => rfl
  | mid n => rfl
  | iso i n m => exact toNonUrysohn_side i n m

/-- The point correspondence is a bijection. -/
def equiv : Space ≃ NonUrysohn where
  toFun := toNonUrysohn
  invFun := fromNonUrysohn
  left_inv := from_to
  right_inv := to_from

/-- The reindexing preserves and reflects open sets. -/
theorem isOpen_preimage_iff {U : Set NonUrysohn} :
    IsOpen (toNonUrysohn ⁻¹' U) ↔ IsOpen U := by
  rw [isOpen_space_iff, isOpen_product_iff, NonUrysohn.isOpen_iff]
  constructor
  · rintro ⟨hcol, hpole⟩
    refine ⟨?_, fun n hn ↦ ?_⟩
    · intro i hi
      exact (hpole i hi).mono fun n hn m ↦ by
        have h := hn m
        change toNonUrysohn (.inr (side i m, n)) ∈ U at h
        simpa only [toNonUrysohn_side] using h
    · have h := isOpen_column_iff.1 (hcol n) hn
      exact (h.1.and h.2).mono fun m hm i ↦ by
        cases i
        · exact hm.1
        · exact hm.2
  · rintro ⟨hpole, hmid⟩
    refine ⟨fun n ↦ isOpen_column_iff.2 fun hn ↦ ?_, ?_⟩
    · exact ⟨(hmid n hn).mono fun m hm ↦ hm false,
        (hmid n hn).mono fun m hm ↦ hm true⟩
    · intro i hi
      exact (hpole i hi).mono fun n hn m ↦ by
        change toNonUrysohn (.inr (side i m, n)) ∈ U
        rw [toNonUrysohn_side]
        exact hn m

/-- The ordered-column presentation is homeomorphic to the countable non-Urysohn space. -/
def homeomorph : Space ≃ₜ NonUrysohn where
  toEquiv := equiv
  continuous_toFun := continuous_def.2 fun U hU ↦ isOpen_preimage_iff.2 hU
  continuous_invFun := continuous_def.2 fun U hU ↦ isOpen_preimage_iff.1 (by
    change IsOpen (toNonUrysohn ⁻¹' (fromNonUrysohn ⁻¹' U))
    simpa only [preimage_preimage, Function.comp_def, from_to, preimage_id'] using hU)

end TopologyByExample.MinimalHausdorff

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.NonUrysohnMinimal
section _Consolidated_006

/-!
# Minimality of the countable non-Urysohn topology

Every Hausdorff topology coarser than the topology of `NonUrysohn` equals it.
Separation from the poles confines a neighbourhood of any other point to finitely
many compact columns. At a pole, separation from the other pole confines the part
outside a prescribed original neighbourhood to finitely many columns. Compact
subsets remain closed in the coarser Hausdorff topology, which recovers every
original open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NonUrysohn

/-- The union of the first `N` columns, including their limit points. -/
def initialColumns (N : ℕ) : Set NonUrysohn := ⋃ n < N, midNhd n 0

/-- Neither pole lies in a finite union of columns. -/
@[simp] theorem pole_notMem_initialColumns (i : Bool) (N : ℕ) :
    pole i ∉ initialColumns N := by simp [initialColumns]

/-- A column limit belongs to the initial columns exactly when its index is small. -/
@[simp] theorem mid_mem_initialColumns (n N : ℕ) : mid n ∈ initialColumns N ↔ n < N := by
  simp [initialColumns]

/-- An isolated point belongs to the initial columns exactly when its column index is small. -/
@[simp] theorem iso_mem_initialColumns (i : Bool) (n m N : ℕ) :
    iso i n m ∈ initialColumns N ↔ n < N := by simp [initialColumns]

/-- A whole column is compact. -/
theorem isCompact_midNhd_zero (n : ℕ) : IsCompact (midNhd n 0) := by
  convert isCompact_column n using 1
  ext x
  rcases x with i | k | ⟨i, k, m⟩ <;> simp [midNhd]
  cases i <;> simp [eq_comm]

/-- Finitely many whole columns form a compact set. -/
theorem isCompact_initialColumns (N : ℕ) : IsCompact (initialColumns N) :=
  (finite_lt_nat N).isCompact_biUnion fun n _ ↦ isCompact_midNhd_zero n

/-- In a coarser Hausdorff topology, every original compact set is closed. -/
theorem isClosed_of_isCompact_coarser (t : TopologicalSpace NonUrysohn)
    (ht : instTopologicalSpace ≤ t) (h₂ : @T2Space NonUrysohn t)
    {K : Set NonUrysohn} (hK : @IsCompact NonUrysohn instTopologicalSpace K) : IsClosed[t] K := by
  have h : @Continuous NonUrysohn NonUrysohn instTopologicalSpace t id :=
    continuous_id_iff_le.2 ht
  have hK' := @IsCompact.image NonUrysohn NonUrysohn instTopologicalSpace t K id hK h
  simpa using hK'.isClosed

/-- A neighbourhood in a coarser Hausdorff topology can be confined to any prescribed
original open neighbourhood, apart from finitely many columns. -/
theorem exists_isOpen_subset_union_initialColumns (t : TopologicalSpace NonUrysohn)
    (ht : instTopologicalSpace ≤ t) (h₂ : @T2Space NonUrysohn t)
    {O : Set NonUrysohn} (hO : IsOpen[instTopologicalSpace] O) {x : NonUrysohn} (hx : x ∈ O) :
    ∃ U N, IsOpen[t] U ∧ x ∈ U ∧ U ⊆ O ∪ initialColumns N := by
  have hopen : ∀ {U : Set NonUrysohn}, IsOpen[t] U → IsOpen[instTopologicalSpace] U :=
    fun h ↦ ht _ h
  have hsep : ∀ i, x ≠ pole i → ∃ U V : Set NonUrysohn,
      IsOpen[t] U ∧ IsOpen[t] V ∧ x ∈ U ∧ pole i ∈ V ∧ Disjoint U V := by
    exact fun i hi ↦ t2_separation hi
  rcases x with i | k | ⟨i, k, m⟩
  · obtain ⟨U, V, hU, hV, hiU, hjV, hUV⟩ := hsep (!i) (by simp)
    obtain ⟨NO, hNO⟩ := eventually_atTop.1 (hO.1 i hx)
    obtain ⟨NV, hNV⟩ := eventually_atTop.1 ((hopen hV).1 (!i) hjV)
    refine ⟨U, max NO NV, hU, hiU, ?_⟩
    rintro (j | n | ⟨j, n, l⟩) hy
    · by_cases hji : j = i
      · exact .inl (hji ▸ hx)
      · have hj : j = !i := by cases i <;> cases j <;> simp_all
        exact False.elim (Set.disjoint_left.1 hUV hy (hj ▸ hjV))
    · by_cases hn : n < max NO NV
      · exact .inr (by simpa using hn)
      · obtain ⟨M, hM⟩ := eventually_atTop.1 ((hopen hU).2 n hy)
        exact False.elim (Set.disjoint_left.1 hUV (hM M le_rfl (!i))
          (hNV n ((le_max_right NO NV).trans (not_lt.1 hn)) M))
    · by_cases hn : n < max NO NV
      · exact .inr (by simpa using hn)
      · by_cases hji : j = i
        · exact .inl (hji ▸ hNO n ((le_max_left NO NV).trans (not_lt.1 hn)) l)
        · have hj : j = !i := by cases i <;> cases j <;> simp_all
          exact False.elim (Set.disjoint_left.1 hUV hy
            (hj ▸ hNV n ((le_max_right NO NV).trans (not_lt.1 hn)) l))
  all_goals
    obtain ⟨U₀, V₀, hU₀, hV₀, hxU₀, hpV₀, hd₀⟩ := hsep false (by simp)
    obtain ⟨U₁, V₁, hU₁, hV₁, hxU₁, hpV₁, hd₁⟩ := hsep true (by simp)
    obtain ⟨N₀, hN₀⟩ := eventually_atTop.1 ((hopen hV₀).1 false hpV₀)
    obtain ⟨N₁, hN₁⟩ := eventually_atTop.1 ((hopen hV₁).1 true hpV₁)
    refine ⟨U₀ ∩ U₁, max N₀ N₁, hU₀.inter hU₁, ⟨hxU₀, hxU₁⟩, ?_⟩
    rintro (j | n | ⟨j, n, l⟩) hy
    · cases j
      · exact False.elim (Set.disjoint_left.1 hd₀ hy.1 hpV₀)
      · exact False.elim (Set.disjoint_left.1 hd₁ hy.2 hpV₁)
    · by_cases hn : n < max N₀ N₁
      · exact .inr (by simpa using hn)
      · obtain ⟨M, hM⟩ := eventually_atTop.1 ((hopen hU₀).2 n hy.1)
        exact False.elim (Set.disjoint_left.1 hd₀ (hM M le_rfl false)
          (hN₀ n ((le_max_left N₀ N₁).trans (not_lt.1 hn)) M))
    · by_cases hn : n < max N₀ N₁
      · exact .inr (by simpa using hn)
      · cases j
        · exact False.elim (Set.disjoint_left.1 hd₀ hy.1
            (hN₀ n ((le_max_left N₀ N₁).trans (not_lt.1 hn)) l))
        · exact False.elim (Set.disjoint_left.1 hd₁ hy.2
            (hN₁ n ((le_max_right N₀ N₁).trans (not_lt.1 hn)) l))

/-- Every Hausdorff topology coarser than the countable non-Urysohn topology is equal to it. -/
theorem minimal_hausdorff (t : TopologicalSpace NonUrysohn)
    (ht : instTopologicalSpace ≤ t) (h₂ : @T2Space NonUrysohn t) :
    t = instTopologicalSpace := by
  apply le_antisymm _ ht
  intro O hO
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U, N, hU, hxU, hsub⟩ :=
    exists_isOpen_subset_union_initialColumns t ht h₂ hO hx
  have hK : @IsCompact NonUrysohn instTopologicalSpace (initialColumns N \ O) :=
    @IsCompact.diff NonUrysohn instTopologicalSpace _ _ (isCompact_initialColumns N) hO
  have hclosed := isClosed_of_isCompact_coarser t ht h₂ hK
  refine mem_of_superset ((hU.sdiff hclosed).mem_nhds ⟨hxU, fun h ↦ h.2 hx⟩) ?_
  intro y hy
  rcases hsub hy.1 with h | h
  · exact h
  · by_contra hnot
    exact hy.2 ⟨h, hnot⟩

end TopologyByExample.NonUrysohn

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.PosetTwoZeros
section _Consolidated_007

/-!
# A poset with two zeros

The set `{-1, 0₀, 0₁} ∪ {1/n : n ≥ 1}`, partially ordered so that `-1` is the least element, the
two zeros `0₀` and `0₁` are incomparable and lie below every `1/n`, and the points `1/n` are
ordered as real numbers, with the upper set topology: the open sets are the upper sets.

## Choice of type

`TopologyByExample.PosetTwoZeros` is an inductive type with constructors `neg` (the point `-1`),
`zero₀`, `zero₁` and `frac n` (the point `1/(n + 1)`), carrying the order above and the topology
`Topology.upperSet`, with the instance `Topology.IsUpperSet`.

## The values

* `instAlexandrovDiscrete` (by instance), `instCountable`;
* `compactSpace`: the only open set containing `-1` is the whole space;
* `preirreducibleSpace`: every nonempty open set contains `1`;
* `scatteredSpace`: there is no infinite strictly increasing sequence;
* `normalSpace`: every nonempty closed set contains `-1`;
* `not_completelyNormalSpace`: the two zeros are separated, but every neighbourhood of either
  contains `1`.

## References

The space is π-Base's S000152 (CC BY 4.0).

## Tags

Alexandrov topology, upper set topology, partial order

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The poset `{-1, 0₀, 0₁} ∪ {1/n : n ≥ 1}` with its upper set topology: `-1` is least, the two
zeros are incomparable and lie below every `1/n`, and the points `1/n` have the order of the
reals. -/
inductive PosetTwoZeros : Type
  /-- The least point `-1`. -/
  | neg
  /-- The first zero. -/
  | zero₀
  /-- The second zero. -/
  | zero₁
  /-- The point `1/(n + 1)`. -/
  | frac (n : ℕ)
  deriving DecidableEq

namespace PosetTwoZeros

/-- The order relation. -/
def Le : PosetTwoZeros → PosetTwoZeros → Prop
  | neg, _ => True
  | zero₀, zero₀ => True
  | zero₀, frac _ => True
  | zero₁, zero₁ => True
  | zero₁, frac _ => True
  | frac m, frac n => n ≤ m
  | _, _ => False

/-- The partial order: `-1` least, the zeros incomparable below every `1/n`, and
`1/(m + 1) ≤ 1/(n + 1)` iff `n ≤ m`. -/
instance : PartialOrder PosetTwoZeros where
  le := Le
  le_refl x := by cases x <;> simp [Le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> first | (simp [Le]; done) | (simp [Le]; omega)
  le_antisymm x y := by
    cases x <;> cases y <;> first | (simp [Le]; done) | (simp [Le]; omega)

/-- `-1` is the least point. -/
theorem neg_le (x : PosetTwoZeros) : neg ≤ x := trivial

/-- The order, unfolded. -/
theorem le_def {x y : PosetTwoZeros} : x ≤ y ↔ Le x y := Iff.rfl

/-- `1` is the greatest point. -/
theorem le_frac_zero (x : PosetTwoZeros) : x ≤ frac 0 := by
  rw [le_def]
  cases x <;> simp [Le]

/-- The topology whose open sets are the upper sets. -/
instance : TopologicalSpace PosetTwoZeros := Topology.upperSet PosetTwoZeros

/-- The topology is the upper set topology. -/
instance : Topology.IsUpperSet PosetTwoZeros := ⟨rfl⟩

/-- The space is nonempty. -/
instance : Nonempty PosetTwoZeros := ⟨neg⟩

/-- An injection into `ℕ`. -/
def encode : PosetTwoZeros → ℕ
  | neg => 0
  | zero₀ => 1
  | zero₁ => 2
  | frac n => n + 3

/-- The encoding into `ℕ` is injective. -/
theorem encode_injective : Function.Injective encode := by
  intro x y h
  cases x <;> cases y <;> simp_all [encode]

/-- The space is countable. -/
instance instCountable : Countable PosetTwoZeros := encode_injective.countable

/-- The space is Alexandrov: its open sets are the upper sets. -/
instance instAlexandrovDiscrete : AlexandrovDiscrete PosetTwoZeros := inferInstance

/-- The only open set containing `-1` is the whole space, so the space is compact. -/
theorem compactSpace : CompactSpace PosetTwoZeros := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds.2 fun f _ ↦ ⟨neg, mem_univ _, ?_⟩⟩
  rw [Topology.IsUpperSet.nhds_eq_principal_Ici,
    show Ici neg = univ from eq_univ_of_forall neg_le, principal_univ]
  exact le_top

/-- The space is hyperconnected: every nonempty open set contains the greatest point `1`. -/
theorem preirreducibleSpace : PreirreducibleSpace PosetTwoZeros := by
  refine ⟨fun u v hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ⟨frac 0, trivial, ?_, ?_⟩⟩
  · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hu (le_frac_zero x) hx
  · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hv (le_frac_zero y) hy

/-- Every point `1/(n + 1)` is accessible for the reversed order. -/
theorem acc_frac (n : ℕ) : Acc (· > ·) (frac n) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    refine Acc.intro _ fun y hy ↦ ?_
    obtain ⟨hle, hne⟩ := lt_iff_le_and_ne.1 hy
    cases y with
    | frac m =>
      have hmn : m ≤ n := hle
      exact ih m (lt_of_le_of_ne hmn fun h ↦ hne (h ▸ rfl))
    | _ => exact absurd hle (by simp [le_def, Le])

/-- The order has no infinite strictly increasing sequence. -/
instance : WellFoundedGT PosetTwoZeros := by
  have hz : ∀ y : PosetTwoZeros, (y = zero₀ ∨ y = zero₁) → Acc (· > ·) y := by
    rintro y hy
    refine Acc.intro _ fun z hlt ↦ ?_
    obtain ⟨hle, hne⟩ := lt_iff_le_and_ne.1 hlt
    cases z with
    | frac m => exact acc_frac m
    | _ => rcases hy with rfl | rfl <;> simp_all [LE.le, Le]
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | neg =>
    refine Acc.intro _ fun z hlt ↦ ?_
    obtain ⟨-, hne⟩ := lt_iff_le_and_ne.1 hlt
    cases z with
    | neg => exact absurd rfl hne
    | zero₀ => exact hz zero₀ (Or.inl rfl)
    | zero₁ => exact hz zero₁ (Or.inr rfl)
    | frac m => exact acc_frac m
  | zero₀ => exact hz _ (Or.inl rfl)
  | zero₁ => exact hz _ (Or.inr rfl)
  | frac n => exact acc_frac n

/-- The space is scattered: a maximal element of a nonempty set is isolated in it. -/
theorem scatteredSpace : ScatteredSpace PosetTwoZeros := Topology.IsUpperSet.scatteredSpace

/-- The space is normal: every nonempty closed set is a lower set and so contains `-1`, so of two
disjoint closed sets one is empty. -/
theorem normalSpace : NormalSpace PosetTwoZeros := by
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  have hneg : ∀ u : Set PosetTwoZeros, IsClosed u → u.Nonempty → neg ∈ u := fun u hu ⟨x, hx⟩ ↦
    Topology.IsUpperSet.isClosed_iff_isLower.1 hu (neg_le x) hx
  rcases s.eq_empty_or_nonempty with rfl | hs'
  · exact SeparatedNhds.empty_left t
  rcases t.eq_empty_or_nonempty with rfl | ht'
  · exact SeparatedNhds.empty_right s
  exact absurd hst (not_disjoint_iff.2 ⟨neg, hneg s hs hs', hneg t ht ht'⟩)

/-- The space is not completely normal: the two zeros are separated, but every neighbourhood of
either contains `1`. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace PosetTwoZeros := fun h ↦ by
  have h₀₁ : ¬zero₀ ≤ zero₁ := by simp [le_def, Le]
  have h₁₀ : ¬zero₁ ≤ zero₀ := by simp [le_def, Le]
  have := h.completely_normal (s := {zero₀}) (t := {zero₁})
    (by rw [Topology.IsUpperSet.closure_singleton, disjoint_singleton_right]; exact h₁₀)
    (by rw [Topology.IsUpperSet.closure_singleton, disjoint_singleton_left]; exact h₀₁)
  rw [nhdsSet_singleton, nhdsSet_singleton, Topology.IsUpperSet.nhds_eq_principal_Ici,
    Topology.IsUpperSet.nhds_eq_principal_Ici, disjoint_principal_principal] at this
  exact this.ne_of_mem (mem_Ici.2 (le_frac_zero zero₀)) (mem_Ici.2 (le_frac_zero zero₁)) rfl

end PosetTwoZeros

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.PrimeIdealTopology
section _Consolidated_008

/-!
# The prime ideal topology

The prime ideal topology is `PrimeSpectrum ℤ`, the prime ideals of `ℤ` with the Zariski topology.
It has a generic point, the zero ideal (`TopologyByExample.PrimeIdealTopology.generic`), whose
closure is the whole space, so it is locally path connected and a Baire space. It is second
countable, since the basic open sets `D(n)`, `n ∈ ℤ`, form a countable base. It is not R₀, not
normal, and has no isolated point. It is *not* the closed extension of the cofinite topology on
`ℕ`: in a closed extension the new point is isolated, while here no point is.

## Main statements

* `TopologyByExample.PrimeIdealTopology.secondCountableTopology`,
  `TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace`,
  `TopologyByExample.PrimeIdealTopology.baireSpace`;
* `TopologyByExample.PrimeIdealTopology.not_r0Space`,
  `TopologyByExample.PrimeIdealTopology.not_normalSpace`,
  `TopologyByExample.PrimeIdealTopology.not_hasIsolatedPoint`.

## Tags

prime spectrum, Zariski topology, generic point, Baire space

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### The prime ideal topology -/

namespace PrimeIdealTopology

/-- The zero ideal of `ℤ`, as a point of the prime spectrum: its generic point. -/
def generic : PrimeSpectrum ℤ := ⟨⊥, Ideal.isPrime_bot⟩

/-- The prime ideal generated by a prime number. -/
def ofPrime (p : ℕ) (hp : p.Prime) : PrimeSpectrum ℤ :=
  ⟨Ideal.span {(p : ℤ)}, (Ideal.span_singleton_prime (by exact_mod_cast hp.ne_zero)).2
    (Nat.prime_iff_prime_int.1 hp)⟩

/-- The zero ideal specialises to every prime ideal: every point lies in its closure. -/
theorem generic_specializes (x : PrimeSpectrum ℤ) : generic ⤳ x :=
  (PrimeSpectrum.le_iff_specializes _ _).1 (show (⊥ : Ideal ℤ) ≤ x.asIdeal from bot_le)

/-- The ideal generated by a prime number is maximal, so it is a closed point. -/
theorem isClosed_singleton_ofPrime (p : ℕ) (hp : p.Prime) :
    IsClosed ({ofPrime p hp} : Set (PrimeSpectrum ℤ)) :=
  (PrimeSpectrum.isClosed_singleton_iff_isMaximal _).2
    (PrincipalIdealRing.isMaximal_of_irreducible (Nat.prime_iff_prime_int.1 hp).irreducible)

/-- The ideal generated by a prime number is not the zero ideal. -/
theorem ofPrime_ne_generic (p : ℕ) (hp : p.Prime) : ofPrime p hp ≠ generic := fun h ↦ by
  have hmem : (p : ℤ) ∈ (ofPrime p hp).asIdeal := Ideal.subset_span rfl
  rw [h] at hmem
  exact (by exact_mod_cast hp.ne_zero : (p : ℤ) ≠ 0) ((Submodule.mem_bot ℤ).1 hmem)

/-- The prime ideal topology is second countable: the basic open sets `D(n)`, `n ∈ ℤ`, form a
countable base. -/
theorem secondCountableTopology : SecondCountableTopology (PrimeSpectrum ℤ) :=
  PrimeSpectrum.isTopologicalBasis_basic_opens.secondCountableTopology (countable_range _)

/-- The prime ideal topology is locally path connected, since it has a point whose closure is the
whole space. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (PrimeSpectrum ℤ) :=
  locallyPathConnectedSpace_of_forall_specializes generic generic_specializes

/-- The prime ideal topology is a Baire space, since it has a point whose closure is the whole
space. -/
theorem baireSpace : BaireSpace (PrimeSpectrum ℤ) :=
  baireSpace_of_forall_specializes generic generic_specializes

/-- The prime ideal topology is not R₀: the zero ideal specialises to the ideal `(2)`, but not
conversely. -/
theorem not_r0Space : ¬R0Space (PrimeSpectrum ℤ) := fun _ ↦
  ofPrime_ne_generic 2 Nat.prime_two
    ((generic_specializes _).symm.antisymm (generic_specializes _)).eq

/-- The prime ideal topology is not normal: `{(2)}` and `{(3)}` are disjoint closed sets, while
any two nonempty open sets meet, since both contain the zero ideal. -/
theorem not_normalSpace : ¬NormalSpace (PrimeSpectrum ℤ) := fun _ ↦ by
  have h23 : ofPrime 2 Nat.prime_two ≠ ofPrime 3 Nat.prime_three := fun h ↦ by
    have hmem : (2 : ℤ) ∈ (ofPrime 3 Nat.prime_three).asIdeal := h ▸ Ideal.subset_span rfl
    obtain ⟨k, hk⟩ := Ideal.mem_span_singleton.1 hmem
    omega
  obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ := normal_separation
    (isClosed_singleton_ofPrime 2 Nat.prime_two) (isClosed_singleton_ofPrime 3 Nat.prime_three)
    (disjoint_singleton.2 h23)
  have hgU := (generic_specializes _).mem_open hU (hsU rfl)
  have hgV := (generic_specializes _).mem_open hV (htV rfl)
  exact hUV.ne_of_mem hgU hgV rfl

/-- A nonzero integer lies outside the ideal generated by some prime number. -/
theorem exists_notMem_ofPrime {n : ℤ} (hn : n ≠ 0) :
    ∃ (p : ℕ) (hp : p.Prime), n ∉ (ofPrime p hp).asIdeal := by
  obtain ⟨p, hle, hp⟩ := Nat.exists_infinite_primes (n.natAbs + 1)
  refine ⟨p, hp, fun hmem ↦ ?_⟩
  have hdvd : p ∣ n.natAbs := Int.natCast_dvd.1 (Ideal.mem_span_singleton.1 hmem)
  have := Nat.le_of_dvd (Int.natAbs_pos.2 hn) hdvd
  omega

/-- The prime ideal topology has no isolated point. An open point would be the zero ideal, which
lies in every nonempty open set; but the zero ideal lies in the closure of the nonzero prime ideals,
since only `0` belongs to every ideal `(p)` with `p` prime. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint (PrimeSpectrum ℤ) := by
  rintro ⟨x, hx⟩
  have hgx : generic = x := (generic_specializes x).mem_open hx rfl
  subst hgx
  obtain ⟨s, hs⟩ := (PrimeSpectrum.isClosed_iff_zeroLocus _).1 hx.isClosed_compl
  have hsub : s ⊆ (generic : PrimeSpectrum ℤ).asIdeal := by
    intro n hn
    by_contra hn0
    obtain ⟨p, hp, hnp⟩ := exists_notMem_ofPrime (n := n) (fun h ↦ hn0 (h ▸ Submodule.zero_mem _))
    have hpmem : ofPrime p hp ∈ ({generic}ᶜ : Set (PrimeSpectrum ℤ)) := ofPrime_ne_generic p hp
    rw [hs, PrimeSpectrum.mem_zeroLocus] at hpmem
    exact hnp (hpmem hn)
  have hgen : generic ∈ ({generic}ᶜ : Set (PrimeSpectrum ℤ)) := by
    rw [hs, PrimeSpectrum.mem_zeroLocus]
    exact hsub
  exact hgen rfl

end PrimeIdealTopology

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.RankExtension
section _Consolidated_009

/-!
# Two points at infinity with neighbourhoods defined by finite derived sets

Adjoin two points to the countable ordinals. A neighbourhood of either contains
the complement of a closed set with only finitely many accumulation points.
The resulting compact space has countable tightness and unique sequential limits.
It fails coherence and local compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The ordinal half-line with two extra points. -/
inductive RankExtension
  /-- A countable ordinal. -/
  | pt (α : OmegaOne)
  /-- One of the two points at infinity. -/
  | apex (i : Bool)

namespace RankExtension

private theorem finite_derived_of_finite {s : Set OmegaOne} (hs : s.Finite) :
    (derivedSet s).Finite :=
  hs.subset ((isClosed_iff_derivedSet_subset s).mp hs.isClosed)

/-- A closed set of countable ordinals with finite derived set is compact. Outside
a bounded clopen set containing its accumulation points, only finitely many points remain. -/
theorem compact_of_finite_derived {s : Set OmegaOne} (hs : IsClosed s)
    (hf : (derivedSet s).Finite) : IsCompact s := by
  obtain ⟨a, ha⟩ := hf.bddAbove
  have hfin : (s \ Iic a).Finite := by
    by_contra hi
    obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
      (subset_univ _) hi
    have hx' := derivedSet_subset_closure _ (show x ∈ derivedSet (s \ Iic a) from hx)
    rw [(hs.sdiff (OmegaOne.isOpen_Iic a)).closure_eq] at hx'
    exact hx'.2 (ha (derivedSet_mono _ s sdiff_subset hx))
  have h := ((OmegaOne.isCompact_Iic a).inter_left hs).union hfin.isCompact
  rwa [inter_union_sdiff] at h

private theorem infinite_derived : (derivedSet (univ : Set OmegaOne)).Infinite :=
  fun h ↦ OmegaOne.not_compactSpace (isCompact_univ_iff.mp (compact_of_finite_derived
    isClosed_univ h))

/-- A convergent sequence and its limit have at most one accumulation point. -/
theorem finite_derived_sequence {v : ℕ → OmegaOne} {x : OmegaOne}
    (hv : Tendsto v atTop (𝓝 x)) : (derivedSet (insert x (range v))).Finite := by
  refine (finite_singleton x).subset fun y hy ↦ ?_
  by_contra hne
  obtain ⟨U, V, hU, hV, hyU, hxV, hd⟩ := t2_separation (show y ≠ x from hne)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hv.eventually (hV.eventually_mem hxV))
  apply Set.Infinite.of_accPt ((mem_derivedSet.mp hy).nhds_inter (hU.mem_nhds hyU))
  refine ((finite_lt_nat N).image v).subset ?_
  rintro z ⟨hz, rfl | ⟨n, rfl⟩⟩
  · exact (disjoint_left.mp hd hz hxV).elim
  exact ⟨n, lt_of_not_ge fun hn ↦ disjoint_left.mp hd hz (hN n hn), rfl⟩

instance : TopologicalSpace RankExtension where
  IsOpen U := IsOpen (pt ⁻¹' U) ∧ ∀ i, apex i ∈ U → (derivedSet (pt ⁻¹' U)ᶜ).Finite
  isOpen_univ := by
    simp only [preimage_univ, compl_univ]
    exact ⟨isOpen_univ, fun _ _ ↦ finite_derived_of_finite finite_empty⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun i hi ↦ ?_⟩
    rw [preimage_inter, compl_inter, derivedSet_union]
    exact (hu.2 i hi.1).union (hv.2 i hi.2)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs U hU).1
    intro i hi
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hi
    exact ((hs U hU).2 i hu).subset
      (derivedSet_mono _ _ (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hU))))

private theorem pt_injective : Function.Injective pt := fun _ _ ↦ pt.inj

/-- The ordinal half-line is open and has its original topology. -/
theorem openEmbedding_pt : IsOpenEmbedding pt := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) pt_injective ?_
  intro s hs
  refine ⟨by rwa [preimage_image_eq _ pt_injective], ?_⟩
  rintro i ⟨x, _, he⟩
  cases he

private theorem closed_image {A : Set OmegaOne} (ha : IsClosed A)
    (hf : (derivedSet A).Finite) : IsClosed (pt '' A) := by
  apply isOpen_compl_iff.mp
  constructor <;> rw [preimage_compl, preimage_image_eq _ pt_injective]
  · exact ha.isOpen_compl
  · rw [compl_compl]
    exact fun _ _ ↦ hf

private theorem closed_apex (i : Bool) : IsClosed {apex i} := by
  apply isOpen_compl_iff.mp
  have he : pt ⁻¹' ({apex i}ᶜ : Set RankExtension) = univ := by ext; simp
  constructor <;> rw [he]
  · exact isOpen_univ
  · rw [compl_univ]
    exact fun _ _ ↦ finite_derived_of_finite finite_empty

instance : T1Space RankExtension where
  t1 x := by
    cases x with
    | apex i => exact closed_apex i
    | pt a =>
      rw [← image_singleton]
      exact closed_image isClosed_singleton (finite_derived_of_finite (finite_singleton a))

private def sheet (i : Bool) : Set RankExtension := insert (apex i) (range pt)

private theorem open_sheet (i : Bool) : IsOpen (sheet i) := by
  have he : sheet i = {apex (!i)}ᶜ := by
    ext x
    cases x <;> cases i <;> simp [sheet]
  rw [he]
  exact (closed_apex _).isOpen_compl

/-- Either apex together with the ordinals forms a compact open subspace. -/
theorem compact_sheet (i : Bool) : IsCompact (insert (apex i) (range pt)) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hcov ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
  have hc := (compact_of_finite_derived (ho j).1.isClosed_compl ((ho j).2 i hj)).image
    openEmbedding_pt.continuous
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U ho
    ((image_subset_range _ _).trans ((subset_insert _ _).trans hcov))
  refine ⟨insert j t, fun z hz ↦ ?_⟩
  by_cases hu : z ∈ U j
  · exact mem_biUnion (Finset.mem_insert_self _ _) hu
  obtain ⟨x, rfl⟩ := hz.resolve_left (by rintro rfl; exact hu hj)
  obtain ⟨k, hk, hkx⟩ := mem_iUnion₂.mp (ht ⟨x, hu, rfl⟩)
  exact mem_biUnion (Finset.mem_insert_of_mem hk) hkx

/-- The two compact sheets cover the space. -/
theorem compactSpace : CompactSpace RankExtension := by
  have he : univ = sheet true ∪ sheet false := by
    ext x
    cases x with
    | pt a => simp [sheet]
    | apex i => cases i <;> simp [sheet]
  rw [← isCompact_univ_iff, he]
  exact (compact_sheet _).union (compact_sheet _)

/-- The compact open sheets intersect in the noncompact ordinal half-line. -/
theorem not_coherentSpace : ¬CoherentSpace RankExtension := by
  intro h
  have he : sheet true ∩ sheet false = range pt := by
    ext x
    cases x with
    | pt a => simp [sheet]
    | apex i => cases i <;> simp [sheet]
  have hc := h.isCompact_inter _ _ (compact_sheet _) (IsOpen.isSaturated (open_sheet true))
    (compact_sheet _) (IsOpen.isSaturated (open_sheet false))
  change IsCompact (sheet true ∩ sheet false) at hc
  rw [he, ← image_univ] at hc
  exact OmegaOne.not_compactSpace (isCompact_univ_iff.mp
    (openEmbedding_pt.isEmbedding.isCompact_iff.mpr hc))

private theorem closed_sequence {v : ℕ → OmegaOne} {x : OmegaOne}
    (hv : Tendsto v atTop (𝓝 x)) : IsClosed (pt '' insert x (range v)) :=
  closed_image hv.isCompact_insert_range.isClosed (finite_derived_sequence hv)

private theorem eventually_apex {u : ℕ → RankExtension} {i : Bool}
    (hu : Tendsto u atTop (𝓝 (apex i))) : ∀ᶠ n in atTop, u n = apex i := by
  by_contra he
  have hf := (not_eventually.mp he).and_eventually
    (hu.eventually ((open_sheet i).eventually_mem (mem_insert _ _)))
  obtain ⟨φ, hφ, h⟩ := frequently_iff_seq_forall.mp hf
  choose v hv using fun n ↦ (h n).2.resolve_left (h n).1
  obtain ⟨x, ψ, hψ, ht⟩ := SeqCompactSpace.tendsto_subseq v
  have hm := (closed_sequence ht).mem_of_tendsto (hu.comp (hφ.comp hψ.tendsto_atTop))
    (.of_forall fun n ↦ ⟨v (ψ n), mem_insert_of_mem _ (mem_range_self n), hv (ψ n)⟩)
  obtain ⟨_, _, he⟩ := hm
  cases he

/-- Sequences converging to either apex are eventually equal to it, and limits
inside the ordinal half-line are unique by Hausdorffness. -/
theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace RankExtension where
  eq_of_tendsto {u x y} hx hy := by
    cases x with
    | apex i => exact ((closed_apex i).mem_of_tendsto hy (eventually_apex hx) :
        y = apex i).symm
    | pt a =>
      cases y with
      | apex i => exact (closed_apex i).mem_of_tendsto hx (eventually_apex hy)
      | pt b =>
        obtain ⟨N, hN⟩ := eventually_atTop.mp
          (hx.eventually (openEmbedding_pt.isOpen_range.eventually_mem (mem_range_self a)))
        choose v hv using fun n ↦ hN (n + N) (Nat.le_add_left _ _)
        have ht (c) (h : Tendsto u atTop (𝓝 (pt c))) : Tendsto v atTop (𝓝 c) :=
          openEmbedding_pt.isEmbedding.tendsto_nhds_iff.mpr
            ((h.comp (tendsto_add_atTop_nat N)).congr fun n ↦ (hv n).symm)
        exact congrArg pt (tendsto_nhds_unique (ht _ hx) (ht _ hy))

private theorem closed_trace {K : Set RankExtension} (hc : IsCompact K) :
    IsClosed (pt ⁻¹' K) := by
  refine IsSeqClosed.isClosed fun v x hv hx ↦ ?_
  have hi := hc.inter_right (closed_sequence hx)
  have hh := openEmbedding_pt.isInducing.isCompact_preimage' hi
    (inter_subset_right.trans (image_subset_range _ _))
  rw [preimage_inter, preimage_image_eq _ pt_injective] at hh
  exact (hh.isClosed.mem_of_tendsto hx
    (.of_forall fun n ↦ ⟨hv n, mem_insert_of_mem _ (mem_range_self n)⟩)).1

/-- A compact neighbourhood of an apex cannot avoid an accumulation point
of the set of limit ordinals. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace RankExtension := by
  intro h
  obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ _) infinite_derived
  obtain ⟨K, hK, hp, hsub⟩ := exists_compact_subset
    (isClosed_singleton (x := pt x)).isOpen_compl
    (show apex true ∈ ({pt x} : Set RankExtension)ᶜ by simp)
  have hW := (closed_trace hK).isOpen_compl
  have hWx : x ∈ (pt ⁻¹' K)ᶜ := fun hk ↦ hsub hk rfl
  have hio : IsOpen (interior K) := isOpen_interior
  have hf := (hio.2 true hp).subset
    (derivedSet_mono _ _ (compl_subset_compl.mpr (preimage_mono interior_subset)))
  apply Set.Infinite.of_accPt (hx.nhds_inter (hW.mem_nhds hWx))
  refine hf.subset fun y hy ↦ ?_
  have ha := (mem_derivedSet.mp hy.2).nhds_inter (hW.mem_nhds hy.1)
  rw [inter_univ] at ha
  exact ha

private theorem countable_of_infinite_derived {A : Set OmegaOne}
    (hd : (derivedSet A).Infinite) :
    ∃ D ⊆ A, D.Countable ∧ (derivedSet D).Infinite := by
  obtain ⟨S, hS, hc, hi⟩ := hd.exists_subset_countable_infinite
  have : Countable S := hc.to_subtype
  have hm (x : S) : x.val ∈ closure (A \ {x.val}) :=
    mem_closure_iff_clusterPt.mpr (accPt_principal_iff_clusterPt.mp (hS x.property))
  choose v hv ht using fun x : S ↦ mem_closure_iff_seq_limit.mp (hm x)
  let D := ⋃ x : S, range (v x)
  refine ⟨D, iUnion_subset fun x ↦ range_subset_iff.mpr fun n ↦ (hv x n).1,
    countable_iUnion fun _ ↦ countable_range _, hi.mono ?_⟩
  intro a ha
  let x : S := ⟨a, ha⟩
  exact accPt_principal_iff_clusterPt.mpr (mem_closure_iff_clusterPt.mp
    (mem_closure_of_tendsto (ht x) (.of_forall fun n ↦
      ⟨mem_iUnion_of_mem x (mem_range_self n), (hv x n).2⟩)))

/-- Countably many sequences suffice to preserve infinitely many accumulation
points, which is what forces an apex into the closure. -/
theorem countablyTightSpace : CountablyTightSpace RankExtension where
  out A x hx := by
    cases x with
    | pt a =>
      have hm : a ∈ closure (pt ⁻¹' A) := by
        rw [← openEmbedding_pt.isOpenMap.preimage_closure_eq_closure_preimage
          openEmbedding_pt.continuous]
        exact hx
      obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp hm
      exact ⟨range (pt ∘ v), range_subset_iff.mpr hv, countable_range _,
        mem_closure_of_tendsto ((openEmbedding_pt.continuous.tendsto a).comp ht)
          (.of_forall fun n ↦ mem_range_self n)⟩
    | apex i =>
      by_cases hm : apex i ∈ A
      · exact ⟨_, singleton_subset_iff.mpr hm, countable_singleton _, subset_closure rfl⟩
      have hd : (derivedSet (pt ⁻¹' A)).Infinite := by
        intro hf
        have hc := closed_image (isClosed_closure (s := pt ⁻¹' A)) (by rwa [derivedSet_closure])
        have hsub : A ⊆ pt '' closure (pt ⁻¹' A) ∪ {apex (!i)} := by
          rintro (a | j) ha
          · exact Or.inl ⟨a, subset_closure ha, rfl⟩
          have hne : j ≠ i := by rintro rfl; contradiction
          cases i <;> cases j <;> simp_all
        have h := closure_minimal hsub (hc.union (closed_apex _)) hx
        cases i <;> simp at h
      obtain ⟨D, hs, hc, hi⟩ := countable_of_infinite_derived hd
      refine ⟨pt '' D, image_subset_iff.mpr hs, hc.image _, mem_closure_iff.mpr ?_⟩
      intro U hU hu
      by_contra hn
      exact hi ((hU.2 i hu).subset
        (derivedSet_mono D _ fun a ha hpt ↦ hn ⟨pt a, hpt, a, ha, rfl⟩))

end RankExtension
end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.RoyLattice
section _Consolidated_010

/-!
# Roy's lattice space and its punctured subspace

The lines have positive numbers. Their indices below start at zero, so the
neighbourhoods at index zero meet indices zero and one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RoyLattice

/-- A disjoint sequence of dense subsets of the rational line exists. -/
theorem exists_dense_levels :
    ∃ C : ℕ → Set ℚ, (∀ n a b, a < b → ∃ r ∈ C n, r ∈ Ioo a b) ∧
      ∀ i j r, r ∈ C i → r ∈ C j → i = j := by
  classical
  let B := ℕ × {v : ℚ × ℚ // v.1 < v.2}
  have : Nonempty B := ⟨0, ⟨(0, 1), by norm_num⟩⟩
  obtain ⟨b, hb⟩ := exists_surjective_nat B
  obtain ⟨u, hu⟩ := Set.seq_of_forall_finite_exists
    (P := fun (r : ℚ) s ↦ r ∈ Ioo (b s.ncard).2.val.1 (b s.ncard).2.val.2 ∧ r ∉ s)
    (fun s hs ↦ (Ioo_infinite (b s.ncard).2.property).exists_notMem_finite hs)
  have hinj : Function.Injective u := by
    intro i j h
    rcases lt_trichotomy i j with h' | h' | h'
    · exact False.elim ((hu j).2 ⟨i, h', h⟩)
    · exact h'
    · exact False.elim ((hu i).2 ⟨j, h', h.symm⟩)
  refine ⟨fun i ↦ u '' {n | (b n).1 = i}, ?_, ?_⟩
  · intro n a c hac
    obtain ⟨k, hk⟩ := hb (n, ⟨(a, c), hac⟩)
    refine ⟨u k, ⟨k, congrArg Prod.fst hk, rfl⟩, ?_⟩
    have hn : (u '' Iio k).ncard = k := by rw [ncard_image_of_injective _ hinj]; simp
    simpa only [hn, hk] using (hu k).1
  · rintro i j _ ⟨n, hn, rfl⟩ ⟨m, hm, h⟩
    exact hn.symm.trans (hinj h ▸ hm)

/-- Fix a disjoint family of dense rational levels. Index zero denotes line one. -/
noncomputable def levels : ℕ → Set ℚ := exists_dense_levels.choose

/-- Every nonempty rational interval meets each level. -/
theorem level_meets (i : ℕ) {a b : ℚ} (h : a < b) : ∃ r ∈ levels i, r ∈ Ioo a b :=
  exists_dense_levels.choose_spec.1 i a b h

/-- A horizontal coordinate occurs on only one level. -/
theorem unique_level {i j : ℕ} {r : ℚ} (hi : r ∈ levels i) (hj : r ∈ levels j) : i = j :=
  exists_dense_levels.choose_spec.2 i j r hi hj

/-- A point of Roy's ordinary lattice. -/
def Point := {p : ℕ × ℚ // p.2 ∈ levels p.1}

/-- Index of a line, one less than its printed positive number. -/
def idx (p : Point) : ℕ := p.val.1

/-- Rational horizontal coordinate. -/
def coord (p : Point) : ℚ := p.val.2

/-- Distinct ordinary points have distinct horizontal coordinates. -/
theorem coord_injective : Function.Injective coord := by
  intro p q h
  apply Subtype.ext
  have hq : coord q ∈ levels (idx q) := q.property
  rw [← h] at hq
  exact Prod.ext (unique_level p.property hq) h

/-- Indices occurring in a neighbourhood centered at index `i`. -/
def Near (i j : ℕ) : Prop :=
  i = j ∨ (i % 2 = 0 ∧ j % 2 = 1 ∧ i ≤ j + 1 ∧ j ≤ i + 1)

private theorem near_trans {i j k : ℕ} (h : Near i j) (h' : Near j k) : Near i k := by
  unfold Near at *
  omega

/-- A rational interval on the indicated neighbouring lines. -/
def strip (i : ℕ) (a b : ℚ) : Set Point := {p | Near i (idx p) ∧ coord p ∈ Ioo a b}

/-- The ideal point together with the ordinary points. -/
def Space := Option Point

/-- Ordinary points in the full space. -/
def ordinary (p : Point) : Space := some p

/-- The ideal point. -/
def infinity : Space := none

/-- The ideal point and all lines from the even-numbered line `2n+2` upwards. -/
def tail (n : ℕ) : Set Space := {x | ∀ p, x = ordinary p → 2*n+1 ≤ idx p}

private theorem mem_tail (n : ℕ) (p : Point) : ordinary p ∈ tail n ↔ 2*n+1 ≤ idx p := by
  change (∀ q, some p = some q → _) ↔ _
  simp

private theorem infinity_mem_tail (n : ℕ) : infinity ∈ tail n := by
  rintro p ⟨⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ p, ordinary p ∈ U → ∃ a b, coord p ∈ Ioo a b ∧
    ordinary '' strip (idx p) a b ⊆ U) ∧ (infinity ∈ U → ∃ n, tail n ⊆ U)
  isOpen_univ := ⟨fun p _ ↦ ⟨coord p - 1, coord p + 1, by constructor <;> linarith,
    subset_univ _⟩, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter := by
    rintro U V ⟨hU, hUi⟩ ⟨hV, hVi⟩
    constructor
    · intro p hp
      obtain ⟨a, b, hab, hu⟩ := hU p hp.1
      obtain ⟨c, d, hcd, hv⟩ := hV p hp.2
      refine ⟨max a c, min b d, ⟨max_lt hab.1 hcd.1, lt_min hab.2 hcd.2⟩, ?_⟩
      rintro _ ⟨q, hq, rfl⟩
      exact ⟨hu ⟨q, ⟨hq.1, (max_lt_iff.mp hq.2.1).1, (lt_min_iff.mp hq.2.2).1⟩, rfl⟩,
        hv ⟨q, ⟨hq.1, (max_lt_iff.mp hq.2.1).2, (lt_min_iff.mp hq.2.2).2⟩, rfl⟩⟩
    · intro h
      obtain ⟨n, hn⟩ := hUi h.1
      obtain ⟨m, hm⟩ := hVi h.2
      exact ⟨max n m, fun x hx ↦ ⟨hn (fun p hp ↦ by have := hx p hp; omega),
        hm (fun p hp ↦ by have := hx p hp; omega)⟩⟩
  isOpen_sUnion := by
    intro S hS
    constructor
    · intro p hp
      obtain ⟨U, hU, hpU⟩ := mem_sUnion.mp hp
      obtain ⟨a, b, hab, hs⟩ := (hS U hU).1 p hpU
      exact ⟨a, b, hab, hs.trans (subset_sUnion_of_mem hU)⟩
    · intro h
      obtain ⟨U, hU, hiU⟩ := mem_sUnion.mp h
      obtain ⟨n, hn⟩ := (hS U hU).2 hiU
      exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

/-- Open strips about ordinary points. -/
theorem isOpen_strip (i : ℕ) (a b : ℚ) : IsOpen (ordinary '' strip i a b) := by
  constructor
  · rintro p ⟨q, hq, hqp⟩
    have h : q = p := Option.some.inj hqp
    subst q
    exact ⟨a, b, hq.2, image_mono (fun r hr ↦ ⟨near_trans hq.1 hr.1, hr.2⟩)⟩
  · rintro ⟨q, _, hq⟩
    contradiction

/-- Open tails about the ideal point. -/
theorem isOpen_tail (n : ℕ) : IsOpen (tail n) := by
  constructor
  · intro p hp
    have h := (mem_tail n p).mp hp
    refine ⟨coord p - 1, coord p + 1, ⟨by linarith, by linarith⟩, ?_⟩
    rintro _ ⟨q, hq, rfl⟩
    apply (mem_tail n q).mpr
    have hn := hq.1
    unfold Near at hn
    omega
  · exact fun _ ↦ ⟨n, subset_rfl⟩

/-- The strips form a countably indexed neighbourhood base at ordinary points. -/
theorem hasBasis_ordinary (p : Point) :
    (𝓝 (ordinary p)).HasBasis (fun v : ℚ × ℚ ↦ coord p ∈ Ioo v.1 v.2)
      (fun v ↦ ordinary '' strip (idx p) v.1 v.2) := by
  constructor
  intro U
  constructor
  · rintro h
    obtain ⟨V, hVU, hV, hp⟩ := mem_nhds_iff.mp h
    obtain ⟨a, b, hab, hsub⟩ := hV.1 p hp
    exact ⟨(a,b), hab, hsub.trans hVU⟩
  · rintro ⟨v, hv, h⟩
    exact mem_of_superset ((isOpen_strip _ _ _).mem_nhds ⟨p, ⟨Or.inl rfl,hv⟩, rfl⟩) h

/-- The tails form a countable neighbourhood base at the ideal point. -/
theorem hasBasis_infinity : (𝓝 infinity).HasBasis (fun _ : ℕ ↦ True) tail := by
  constructor
  intro U
  constructor
  · intro h
    obtain ⟨V, hVU, hV, hp⟩ := mem_nhds_iff.mp h
    obtain ⟨n, hn⟩ := hV.2 hp
    exact ⟨n,trivial,hn.trans hVU⟩
  · rintro ⟨n, _, hn⟩
    exact mem_of_superset ((isOpen_tail n).mem_nhds (infinity_mem_tail n)) hn

instance : FirstCountableTopology Space := ⟨fun x ↦ by
  cases x with
  | none => exact hasBasis_infinity.isCountablyGenerated
  | some p => exact (hasBasis_ordinary p).isCountablyGenerated⟩

instance : Countable Point := inferInstanceAs (Countable {p : ℕ × ℚ // p.2 ∈ levels p.1})
instance : Countable Space := inferInstanceAs (Countable (Option Point))

instance : Nontrivial Point := by
  obtain ⟨r, hr, _⟩ := level_meets 0 (show (0 : ℚ) < 1 by norm_num)
  obtain ⟨s, hs, _⟩ := level_meets 1 (show (0 : ℚ) < 1 by norm_num)
  exact ⟨⟨⟨(0, r), hr⟩, ⟨(1, s), hs⟩, fun h ↦ Nat.zero_ne_one (congrArg idx h)⟩⟩

instance : Nontrivial Space := inferInstanceAs (Nontrivial (Option Point))

/-- Roy's lattice subspace carries the topology inherited from the full space. -/
instance : TopologicalSpace Point := .induced ordinary inferInstance

/-- Ordinary points are embedded with their subspace topology. -/
theorem isEmbedding_ordinary : IsEmbedding ordinary := ⟨⟨rfl⟩, Option.some_injective _⟩

instance : FirstCountableTopology Point := isEmbedding_ordinary.firstCountableTopology

/-- The ordinary lattice is the complement of the ideal point. -/
theorem range_ordinary : range ordinary = {infinity}ᶜ := by
  ext x
  cases x with
  | none => exact ⟨fun ⟨_, h⟩ ↦ (nomatch h), fun h ↦ (h rfl).elim⟩
  | some p => exact ⟨fun _ h ↦ (nomatch h), fun _ ↦ ⟨p, rfl⟩⟩

/-- The ordinary subspace is open. -/
theorem isOpenEmbedding_ordinary : IsOpenEmbedding ordinary := by
  refine ⟨isEmbedding_ordinary, ?_⟩
  constructor
  · intro p _
    exact ⟨coord p - 1, coord p + 1, ⟨by linarith, by linarith⟩, image_subset_range ..⟩
  · rintro ⟨p, h⟩
    contradiction

/-- Neighbourhood basis in the punctured lattice. -/
theorem hasBasis_point (p : Point) :
    (𝓝 p).HasBasis (fun v : ℚ × ℚ ↦ coord p ∈ Ioo v.1 v.2)
      (fun v ↦ strip (idx p) v.1 v.2) := by
  rw [isEmbedding_ordinary.toIsInducing.nhds_eq_comap]
  simpa only [preimage_image_eq _ isEmbedding_ordinary.injective] using
    (hasBasis_ordinary p).comap ordinary

/-- The horizontal coordinate is continuous on the ordinary lattice. -/
theorem continuous_coord : Continuous coord := by
  rw [continuous_iff_continuousAt]
  intro p
  apply ((hasBasis_point p).tendsto_iff (nhds_basis_Ioo (coord p))).mpr
  intro v hv
  exact ⟨v, hv, fun _ hq ↦ hq.2⟩

instance : TotallySeparatedSpace Point :=
  totallySeparatedSpace_of_injective continuous_coord coord_injective

/-- The punctured lattice has a coarser metrizable topology. -/
theorem submetrizable_point : SubmetrizableSpace Point :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_coord coord_injective

/-- Every strip has adherent points on all levels whose stars meet its own. -/
theorem mem_closure_strip {i : ℕ} {a b : ℚ} {p : Point} (hp : coord p ∈ Ioo a b)
    (j : ℕ) (hij : Near i j) (hpj : Near (idx p) j) :
    ordinary p ∈ closure (ordinary '' strip i a b) := by
  apply (mem_closure_iff_nhds_basis (hasBasis_ordinary p)).mpr
  intro v hv
  have hab : max a v.1 < min b v.2 := (max_lt hp.1 hv.1).trans (lt_min hp.2 hv.2)
  obtain ⟨r, hr, hrab⟩ := level_meets j hab
  let q : Point := ⟨(j, r), hr⟩
  exact ⟨ordinary q, ⟨q, ⟨hij, (max_lt_iff.mp hrab.1).1, (lt_min_iff.mp hrab.2).1⟩, rfl⟩,
    ⟨q, ⟨hpj, (max_lt_iff.mp hrab.1).2, (lt_min_iff.mp hrab.2).2⟩, rfl⟩⟩

private theorem hit_successor {U : Set Space} (hU : IsClopen U)
    {i : ℕ} (h : ∃ p, idx p = i ∧ ordinary p ∈ U) :
    ∃ q, idx q = i+1 ∧ ordinary q ∈ U := by
  obtain ⟨p, rfl, hp⟩ := h
  obtain ⟨a, b, hab, hsub⟩ := hU.isOpen.1 p hp
  obtain ⟨r, hr, hrab⟩ := level_meets (idx p + 1) (hab.1.trans hab.2)
  let q : Point := ⟨(idx p + 1, r), hr⟩
  refine ⟨q, rfl, (hU.isClosed.closure_subset_iff.mpr hsub) ?_⟩
  have hq : idx q = idx p + 1 := rfl
  by_cases he : idx p % 2 = 0
  · apply mem_closure_strip hrab (idx q) _ (Or.inl rfl)
    unfold Near
    omega
  · apply mem_closure_strip hrab (idx p) (Or.inl rfl)
    unfold Near
    omega

private theorem empty_of_misses_infinity {U : Set Space} (hU : IsClopen U)
    (hi : infinity ∉ U) : U = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  rintro (_ | p) hp
  · exact hi hp
  · obtain ⟨n, hn⟩ := hU.compl.isOpen.2 hi
    have hh : ∀ k : ℕ, ∃ q, idx q = idx p + k ∧ ordinary q ∈ U := by
      intro k
      induction k with
      | zero => exact ⟨p, by omega, hp⟩
      | succ k h => exact hit_successor hU h
    obtain ⟨q, hq, hqU⟩ := hh (2*n+1)
    exact hn ((mem_tail n q).mpr (by omega)) hqU

instance : PreconnectedSpace Space := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  by_cases hi : infinity ∈ U
  · exact Or.inr (compl_empty_iff.mp (empty_of_misses_infinity hU.compl (by simpa)))
  · exact Or.inl (empty_of_misses_infinity hU hi)

/-- The ideal point is a dispersion point of Roy's full lattice. -/
theorem hasDispersionPoint : HasDispersionPoint Space where
  exists_point := ⟨infinity, range_ordinary ▸
    isEmbedding_ordinary.isTotallyDisconnected_range.mpr inferInstance⟩

/-- The portion strictly below index `2n`, bounded away from infinity. -/
def initial (n : ℕ) : Set Space := ordinary '' {p | idx p < 2*n}

private theorem mem_initial (p : Point) (n : ℕ) : ordinary p ∈ initial n ↔ idx p < 2*n :=
  isEmbedding_ordinary.injective.mem_set_image

private theorem isOpen_initial (n : ℕ) : IsOpen (initial n) := by
  constructor
  · intro p hp
    have h := (mem_initial p n).mp hp
    refine ⟨coord p - 1, coord p + 1, ⟨by linarith, by linarith⟩, ?_⟩
    rintro _ ⟨q, hq, rfl⟩
    apply (mem_initial q n).mpr
    have hn := hq.1
    unfold Near at hn
    omega
  · rintro ⟨q, _, h⟩
    contradiction

private theorem closure_initial_subset (n : ℕ) : closure (initial n) ⊆ (tail n)ᶜ := by
  apply (isOpen_tail n).isClosed_compl.closure_subset_iff.mpr
  rintro x ⟨p, hp, rfl⟩ h
  have := (mem_tail n p).mp h
  change idx p < 2*n at hp
  omega

private theorem separate_infinity (p : Point) :
    ∃ s ∈ 𝓝 (ordinary p), ∃ t ∈ 𝓝 infinity, Disjoint (closure s) (closure t) := by
  let n := idx p + 1
  refine ⟨initial n, (isOpen_initial _).mem_nhds ((mem_initial _ _).mpr (by dsimp [n]; omega)),
    tail (n+1), (isOpen_tail _).mem_nhds (infinity_mem_tail _), ?_⟩
  have hT : closure (tail (n+1)) ⊆ (initial (n+1))ᶜ := by
    apply (isOpen_initial _).isClosed_compl.closure_subset_iff.mpr
    rintro _ hT ⟨p, hp, rfl⟩
    have := (mem_tail _ _).mp hT
    change idx p < 2*(n+1) at hp
    omega
  apply Set.disjoint_left.mpr
  intro x hx ht
  have hp := closure_initial_subset n hx
  cases x with
  | none => exact hp (infinity_mem_tail _)
  | some q =>
    exact hT ht ((mem_initial _ _).mpr (by
      have := mt (mem_tail n q).mpr hp
      omega))

private theorem lift_separation (p q : Point) (hne : p ≠ q) :
    ∃ s ∈ 𝓝 (ordinary p), ∃ t ∈ 𝓝 (ordinary q), Disjoint (closure s) (closure t) := by
  obtain ⟨S, hS, T, hT, hd⟩ := exists_nhds_disjoint_closure hne
  let n := idx p + 1
  let A := (ordinary '' S) ∩ initial n
  have ha : A ∈ 𝓝 (ordinary p) := inter_mem (isOpenEmbedding_ordinary.image_mem_nhds.mpr hS)
    ((isOpen_initial n).mem_nhds ((mem_initial p n).mpr (by dsimp [n]; omega)))
  refine ⟨A, ha, ordinary '' T, isOpenEmbedding_ordinary.image_mem_nhds.mpr hT, ?_⟩
  apply Set.disjoint_left.mpr
  intro x hx ht
  cases x with
  | none =>
    exact closure_initial_subset n (closure_mono inter_subset_right hx) (infinity_mem_tail _)
  | some z =>
    refine Set.disjoint_left.mp hd (show z ∈ closure S from ?_) ?_
    · rw [isEmbedding_ordinary.closure_eq_preimage_closure_image]
      exact closure_mono inter_subset_left hx
    · rw [isEmbedding_ordinary.closure_eq_preimage_closure_image]
      exact ht

instance : T25Space Space := by
  apply t25Space_of_exists_nhds_disjoint_closure
  rintro (_ | p) (_ | q) h
  · exact (h rfl).elim
  · obtain ⟨s, hs, t, ht, hd⟩ := separate_infinity q
    exact ⟨t, ht, s, hs, hd.symm⟩
  · exact separate_infinity p
  · exact lift_separation p q (fun he ↦ h (congrArg ordinary he))

/-- Every ordinary point has other points of its own line in its neighbourhoods. -/
theorem not_hasIsolatedPoint_point : ¬ HasIsolatedPoint Point := by
  rintro ⟨p, hp⟩
  obtain ⟨v, hv, hs⟩ := (hasBasis_point p).mem_iff.mp (hp.mem_nhds rfl)
  obtain ⟨r, hr, hrab⟩ := level_meets (idx p) hv.2
  let q : Point := ⟨(idx p, r), hr⟩
  have he : q = p := hs (show q ∈ strip (idx p) v.1 v.2 from
    ⟨Or.inl rfl, hv.1.trans hrab.1, hrab.2⟩)
  exact hrab.1.ne ((congrArg coord he).symm)

/-- The full lattice has no isolated point. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  rintro ⟨(_ | p), hp⟩
  · obtain ⟨n, _, hn⟩ := hasBasis_infinity.mem_iff.mp (hp.mem_nhds rfl)
    obtain ⟨r, hr, _⟩ := level_meets (2*n+1) (show (0:ℚ) < 1 by norm_num)
    let q : Point := ⟨(2*n+1,r),hr⟩
    have he : ordinary q = infinity := hn ((mem_tail _ _).mpr le_rfl)
    cases he
  · apply not_hasIsolatedPoint_point
    refine ⟨p, ?_⟩
    have he : ordinary ⁻¹' ({ordinary p} : Set Space) = {p} := by
      ext q
      exact isEmbedding_ordinary.injective.eq_iff
    rw [← he]
    exact hp.preimage isEmbedding_ordinary.continuous

/-- The horizontal coordinate is an unbounded continuous real-valued function. -/
theorem not_pseudocompactSpace_point : ¬ PseudocompactSpace Point := by
  intro h
  let f : C(Point, ℝ) := ⟨fun p ↦ (coord p : ℝ), Rat.continuous_coe_real.comp continuous_coord⟩
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  obtain ⟨r, hr, hn'⟩ := level_meets 0 (show (n:ℚ) < n+1 by linarith)
  let p : Point := ⟨(0,r), hr⟩
  have hle : (r : ℝ) ≤ M := hM (mem_range_self p)
  have hlt : (n : ℝ) < r := by exact_mod_cast hn'.1
  linarith

/-- An interval on line two witnesses failure of semiregularity in the punctured lattice. -/
theorem not_semiregular_point : ¬ SemiregularSpace Point := by
  intro h
  obtain ⟨r, hr, hrab⟩ := level_meets 1 (show (0:ℚ) < 1 by norm_num)
  let p : Point := ⟨(1,r),hr⟩
  have ho : IsOpen (strip 1 0 1) := by
    simpa only [preimage_image_eq _ isEmbedding_ordinary.injective] using
      (isOpen_strip 1 0 1).preimage isEmbedding_ordinary.continuous
  obtain ⟨U, hreg, hp, hU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show p ∈ strip 1 0 1 from ⟨Or.inl rfl,hrab⟩) ho
  obtain ⟨v, hv, hs⟩ :=
    (hasBasis_point p).mem_iff.mp ((h.isTopologicalBasis.isOpen hreg).mem_nhds hp)
  obtain ⟨t, ht, htv⟩ := level_meets 0 (hv.1.trans hv.2)
  let q : Point := ⟨(0,t),ht⟩
  have hi : q ∈ interior (closure U) := by
    apply mem_interior_iff_mem_nhds.mpr
    apply (hasBasis_point q).mem_of_superset (i := v) htv
    intro z hz
    apply closure_mono hs
    rw [isEmbedding_ordinary.closure_eq_preimage_closure_image]
    apply mem_closure_strip hz.2 1 (Or.inl rfl)
    have hqz : Near 0 (idx z) := hz.1
    unfold Near at *
    omega
  have hqU : q ∈ U := (show interior (closure U) = U from hreg) ▸ hi
  have hn : Near 1 0 := (hU hqU).1
  norm_num [Near] at hn

/-- The open ordinary subspace prevents semiregularity of the full lattice. -/
theorem not_semiregular : ¬ SemiregularSpace Space := fun _ ↦
  not_semiregular_point (SemiregularSpace.of_isOpenEmbedding isOpenEmbedding_ordinary)

end TopologyByExample.RoyLattice

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.SecondRoot
section _Consolidated_011

/-!
# A rigid totally disconnected space with a nonclosed compact subset

Add a second root to the rigid tree. A neighbourhood of the new point contains
all but finitely many first-level branches. The new point is distinguished by
being a limit of a countable set missing it. Thus every homeomorphism fixes it
and restricts to a homeomorphism of the original rigid tree.

A nonroot vertex belongs to a clopen subtree missing the new point. Hence a
connected set meeting such a vertex is contained in the original tree. Any
other connected set lies in the discrete pair of roots.

The first-level vertices together with the new point form a compact set.
The original root is in its closure but does not belong to it.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Spaces.SecondRoot

open BranchCard

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

/-- The original tree with a second root. -/
inductive X where
  /-- The original vertices. -/
  | old : Branch.X k → X
  /-- A point whose neighbourhoods contain cofinitely many entire branches. -/
  | added : X

open X

instance : TopologicalSpace X where
  IsOpen U := IsOpen (old ⁻¹' U) ∧
    (added ∈ U → ∃ S : Set I, S.Finite ∧
      ∀ i ∉ S, ∀ z, [i] <:+ Branch.val k z → old z ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨∅, finite_empty, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    obtain ⟨S, hs, hS⟩ := hu.2 h.1
    obtain ⟨T, ht, hT⟩ := hv.2 h.2
    exact ⟨S ∪ T, hs.union ht, fun i hi z hz ↦
      ⟨hS i (fun h ↦ hi (.inl h)) z hz, hT i (fun h ↦ hi (.inr h)) z hz⟩⟩
  isOpen_sUnion F hf := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hf U hu).1
    rintro ⟨U, hu, hp⟩
    obtain ⟨S, hs, hS⟩ := (hf U hu).2 hp
    exact ⟨S, hs, fun i hi z hz ↦ mem_sUnion.mpr ⟨U, hu, hS i hi z hz⟩⟩

private theorem open_iff {U : Set X} : IsOpen U ↔ IsOpen (old ⁻¹' U) ∧
    (added ∈ U → ∃ S : Set I, S.Finite ∧
      ∀ i ∉ S, ∀ z, [i] <:+ Branch.val k z → old z ∈ U) := Iff.rfl

private theorem old_inj : Function.Injective old := fun _ _ h ↦ old.inj h

theorem old_open : IsOpenEmbedding old := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ (open_iff.mp h).1) old_inj ?_
  intro U hu
  rw [open_iff, preimage_image_eq _ old_inj]
  exact ⟨hu, by rintro ⟨_, _, h⟩; cases h⟩

private theorem towards (x : Branch.X k) : {i | [i] <:+ Branch.val k x}.Finite := by
  apply Set.Subsingleton.finite
  intro i hi j hj
  have h := List.suffix_of_suffix_length_le hi hj le_rfl
  exact (List.cons.inj (h.eq_of_length rfl)).1

instance : T1Space X where
  t1 x := by
    rw [← isOpen_compl_iff, open_iff]
    cases x with
    | added =>
      have he : old ⁻¹' ({added} : Set X)ᶜ = Set.univ := by ext; simp
      exact ⟨he.symm ▸ isOpen_univ, fun h ↦ (h rfl).elim⟩
    | old x =>
      have he : old ⁻¹' ({old x} : Set X)ᶜ = {x}ᶜ := by ext; simp
      refine ⟨he.symm ▸ isClosed_singleton.isOpen_compl, fun _ ↦
        ⟨_, towards x, fun i hi z hz h ↦ ?_⟩⟩
      exact hi (old.inj (show old z = old x from h) ▸ hz)

theorem subtree_clopen (x : Branch.X k) (hx : Branch.val k x ≠ []) :
    IsClopen (old '' Branch.basic k x ∅) := by
  have hu := Branch.basic_clopen k x ∅ (Branch.empty_lt k x)
  refine ⟨?_, old_open.isOpenMap _ hu.isOpen⟩
  rw [← isOpen_compl_iff, open_iff, preimage_compl, preimage_image_eq _ old_inj]
  refine ⟨hu.isClosed.isOpen_compl, fun _ ↦ ⟨_, towards x, fun i hi z hz ↦ ?_⟩⟩
  rintro ⟨y, hy, he⟩
  obtain rfl := old.inj he
  exact hi (List.suffix_of_suffix_length_le hz (Branch.basic_suffix k hy)
    (List.length_pos_of_ne_nil hx))

instance : TotallyDisconnectedSpace X where
  isTotallyDisconnected_univ := by
    intro A _ ha
    by_cases h : ∃ x, old x ∈ A ∧ Branch.val k x ≠ []
    · obtain ⟨x, hx, hne⟩ := h
      have hsub := ha.subset_isClopen (subtree_clopen x hne)
        ⟨old x, hx, x, Branch.mem_basic _ _ _, rfl⟩
      exact (old_open.toIsEmbedding.isTotallyDisconnected_range.mpr inferInstance)
        A (hsub.trans (image_subset_range _ _)) ha
    have hf : A.Finite := by
      refine ((finite_singleton (old (Branch.pt k []))).insert added).subset ?_
      rintro (x | _) hx
      · have he : Branch.val k x = [] := by_contra fun hn ↦ h ⟨x, hx, hn⟩
        exact Or.inr (congrArg old (show x = Branch.pt k [] from he))
      exact Or.inl rfl
    exact ha.isDiscrete_iff_subsingleton.mp hf.isDiscrete

/-- A vertex immediately above the original root. -/
noncomputable def child (i : I) := old (Branch.pt k [i])

private theorem fixed_added (e : X ≃ₜ X) : e added = added := by
  let f := Infinite.natEmbedding I
  let A := range (child ∘ f)
  have ha : added ∉ A := by
    rintro ⟨n, h⟩
    cases h
  have hc : added ∈ closure A := by
    rw [mem_closure_iff]
    intro U hu hp
    obtain ⟨S, hs, hS⟩ := (open_iff.mp hu).2 hp
    obtain ⟨n, hn⟩ := (hs.preimage f.injective.injOn).exists_notMem
    exact ⟨child (f n), hS _ hn _ (List.suffix_refl _), n, rfl⟩
  have hcl := image_closure_subset_closure_image e.continuous (mem_image_of_mem e hc)
  cases he : e added with
  | added => rfl
  | old x =>
    rw [he] at hcl
    have hcount : A.Countable := countable_range _
    have hclosed := Branch.closed_countable k _ ((hcount.image e).preimage old_inj)
    have hx := old_open.isOpenMap.preimage_closure_subset_closure_preimage
      (show x ∈ old ⁻¹' closure (e '' A) from hcl)
    rw [hclosed.closure_eq] at hx
    obtain ⟨w, hw, hwx⟩ := hx
    exact (ha (e.injective (hwx.trans he.symm) ▸ hw)).elim

instance : RigidSpace X where
  out e := by
    have he : e '' range old = range old := by
      have h : range old = ({added} : Set X)ᶜ := by
        ext y
        cases y <;> simp
      rw [h, e.image_compl, image_singleton, fixed_added]
    let a := old_open.toIsEmbedding.toHomeomorph
    let b := (e.image (range old)).trans (Homeomorph.setCongr he)
    let g := a.trans (b.trans a.symm)
    have hg : g = Homeomorph.refl _ :=
      (Branch.rigid k BranchCard.bound BranchCard.inj).out g
    apply Homeomorph.ext
    rintro (x | _)
    · have hx : a.symm (b (a x)) = x := DFunLike.congr_fun hg x
      exact congrArg Subtype.val (a.symm_apply_eq.mp hx)
    exact fixed_added e

private theorem compact_children : IsCompact (insert added (range child)) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hcover
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (mem_insert _ _))
  obtain ⟨S, hs, hS⟩ := (open_iff.mp (ho i)).2 hi
  have hsub : child '' S ⊆ ⋃ j, U j :=
    (image_subset_range child S).trans ((subset_insert _ _).trans hcover)
  obtain ⟨F, hF⟩ := (hs.image child).isCompact.elim_finite_subcover U ho hsub
  refine ⟨insert i F, ?_⟩
  rintro y (rfl | ⟨j, rfl⟩)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  by_cases hj : j ∈ S
  · obtain ⟨l, hl, hy⟩ := mem_iUnion₂.mp (hF (mem_image_of_mem _ hj))
    exact mem_iUnion₂.mpr ⟨l, Finset.mem_insert_of_mem hl, hy⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hS j hj _ (List.suffix_refl _)⟩

/-- The original root is missing from the compact set consisting of the second
root and every first-level vertex, although it belongs to its closure. -/
theorem notKC : ¬ KCSpace X := by
  intro hk
  let r := Branch.pt k []
  have hr : old r ∉ insert added (range child) := by
    rintro (h | ⟨i, h⟩)
    · cases h
    · exact List.cons_ne_nil i [] (old.inj h)
  have hc := hk.isClosed_of_isCompact _ compact_children
  have ho := (open_iff.mp hc.isOpen_compl).1
  obtain ⟨S, hs, hsub⟩ := (Branch.nhds k r _).mp (ho.mem_nhds hr)
  have hn : ¬ (Set.univ : Set I) ⊆ S := by
    intro h
    have : #I ≤ #S := by simpa using mk_le_mk_of_subset h
    exact hs.not_ge ((BranchCard.bound _).trans this)
  obtain ⟨i, _, hi⟩ := not_subset.mp hn
  have hx : Branch.pt k [i] ∈ Branch.basic k r S :=
    Or.inr ⟨i, hi, List.suffix_refl _⟩
  exact hsub hx (Or.inr (mem_range_self i))

open Filter

private theorem unique_old_limit {u : ℕ → X} {x : Branch.X k} {b : X}
    (hx : Tendsto u atTop (𝓝 (old x))) (hb : Tendsto u atTop (𝓝 b)) : old x = b := by
  by_contra hn
  let A := range u \ {old x}
  have hf : (old ⁻¹' A).Countable :=
    ((countable_range u).mono (sdiff_subset (s := range u) (t := {old x}))).preimage old_inj
  have ho := old_open.isOpenMap _ (Branch.closed_countable k _ hf).isOpen_compl
  have hm : old x ∈ old '' (old ⁻¹' A)ᶜ := ⟨x, fun h ↦ h.2 rfl, rfl⟩
  have hh : b ∈ ({old x} : Set X)ᶜ := fun h ↦ hn (Eq.symm h)
  obtain ⟨n, ⟨z, hz, he⟩, hu⟩ :=
    ((hx.eventually (ho.eventually_mem hm)).and
      (hb.eventually (isClosed_singleton.isOpen_compl.eventually_mem hh))).exists
  exact hz (show old z ∈ A from he.symm ▸
    (show u n ∈ A from ⟨mem_range_self n, hu⟩))

instance : UniqueSequentialLimitsSpace X where
  eq_of_tendsto := by
    intro u a b ha hb
    cases a with
    | old x => exact unique_old_limit ha hb
    | added =>
      cases b with
      | old y => exact (unique_old_limit hb ha).symm
      | added => rfl

/-- The first-level vertices have distinct indices. -/
theorem child_injective : Function.Injective child := by
  intro i j h
  exact (List.cons.inj (old.inj h)).1

/-- Any injective sequence of first-level vertices tends to the added point. -/
theorem child_tendsto {f : ℕ → I} (hf : Function.Injective f) :
    Tendsto (child ∘ f) atTop (𝓝 added) := by
  apply tendsto_nhds.mpr
  intro U ho hu
  obtain ⟨S, hs, hS⟩ := (open_iff.mp ho).2 hu
  rw [← Nat.cofinite_eq_atTop, mem_cofinite]
  exact (hs.preimage hf.injOn).subset fun n hn ↦ by_contra fun hn' ↦
    hn (hS _ hn' _ (List.suffix_refl _))

/-- Disjoint families of first-level vertices can be separated by an open set. -/
theorem separate_children {f g : ℕ → I} (hd : ∀ n m, f n ≠ g m) :
    ∃ U : Set X, IsOpen U ∧ (∀ n, child (f n) ∈ U) ∧ ∀ m, child (g m) ∉ U := by
  let B (n : ℕ) := Branch.basic k (Branch.pt k [f n]) ∅
  refine ⟨old '' (⋃ n, B n), old_open.isOpenMap _
    (isOpen_iUnion fun n ↦ Branch.basic_open k _ _ (Branch.empty_lt k _)),
    fun n ↦ ⟨_, mem_iUnion.mpr ⟨n, Branch.mem_basic _ _ _⟩, rfl⟩, ?_⟩
  rintro m ⟨x, hx, he⟩
  have hx' : x = Branch.pt k [g m] := old.inj he
  subst x
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact hd n m (List.cons.inj ((Branch.basic_suffix k hn).eq_of_length rfl)).1

instance : HasNontrivialConvergentSequence X where
  out := by
    let f := Infinite.natEmbedding I
    exact ⟨child ∘ f, added, child_injective.comp f.injective, child_tendsto f.injective⟩

/-- A sequence of distinct children cannot be eventually constant. -/
theorem notSeqDiscrete : ¬ SequentiallyDiscreteSpace X := by
  intro h
  obtain ⟨u, x, hu, ht⟩ := HasNontrivialConvergentSequence.out (X := X)
  obtain ⟨n, hn⟩ := eventually_atTop.1 (h.eventually_eq_of_tendsto u x ht)
  exact Nat.ne_of_lt (Nat.lt_succ_self n)
    (hu ((hn n le_rfl).trans (hn _ (Nat.le_succ n)).symm))

/-- The compact set of children together with the added root is infinite. -/
theorem notAnticompact : ¬ AnticompactSpace X := by
  intro h
  exact (infinite_range_of_injective child_injective)
    ((h.finite_of_isCompact _ compact_children).subset (subset_insert _ _))

instance : Uncountable X := by
  have : Uncountable I := aleph0_lt_mk_iff.mp ((large []).trans_le (BranchCard.bound []))
  exact child_injective.uncountable

/-- The first level already has uncountably many vertices. -/
theorem notCountable : ¬ Countable X := not_countable

end TopologyByExample.Spaces.SecondRoot

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.ShrinkingBouquet
section _Consolidated_012

/-!
# A locally arc connected space with a countable dispersion set that is not well-filtered

The witness `Bouquet` consists of countably many origins `origin m` and countably many disjoint
open intervals `arc n s`, `0 < s < 1`, carrying their usual topology. A neighbourhood of an origin
contains all but finitely many origins, all of the intervals from some index on, and a collar
`s < δ` or `1 - δ < s` at both ends of every interval. Thus both ends of every interval converge
to every origin.

* The space is $T_1$, and the tails `{origin k | k ≥ j}` are compact, decreasing and have empty
  intersection, so it is not well-filtered.
* Removing the origins and the rational points of the intervals leaves a set mapped injectively
  and continuously into the irrational numbers by `arc n s ↦ n + s`, so it is totally disconnected.
* Two origins are joined by an arc running through an interval from one end to the other, and a
  point of an interval is joined to an origin through the nearer end of its interval. This makes
  small intervals and the basic neighbourhoods of the origins arc connected.

The declarations are in the namespace `TopologyByExample.ShrinkingBouquet`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.ShrinkingBouquet

/-- Origins and points of open intervals. -/
inductive Bouquet : Type
  | origin (m : ℕ)
  | arc (n : ℕ) (s : Ioo (0 : ℝ) 1)

namespace Bouquet

/-- The collar condition: all points of the interval `n` within `δ` of either end. -/
def Collar (U : Set Bouquet) (n : ℕ) (δ : ℝ) : Prop :=
  ∀ s : Ioo (0 : ℝ) 1, ((s : ℝ) < δ ∨ 1 - δ < s) → arc n s ∈ U

/-- The open sets. -/
instance : TopologicalSpace Bouquet where
  IsOpen U := (∀ n, IsOpen {s : Ioo (0 : ℝ) 1 | arc n s ∈ U}) ∧
    ∀ m, origin m ∈ U → {k | origin k ∉ U}.Finite ∧ (∃ N, ∀ n ≥ N, ∀ s, arc n s ∈ U) ∧
      ∀ n, ∃ δ > 0, Collar U n δ
  isOpen_univ := ⟨fun _ ↦ by simp, fun _ _ ↦ ⟨by simp, ⟨0, fun _ _ _ ↦ mem_univ _⟩,
    fun _ ↦ ⟨1, one_pos, fun _ _ ↦ mem_univ _⟩⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n ↦ (hU.1 n).inter (hV.1 n), fun m hm ↦ ?_⟩
    obtain ⟨hU1, ⟨N₁, hN₁⟩, hU3⟩ := hU.2 m hm.1
    obtain ⟨hV1, ⟨N₂, hN₂⟩, hV3⟩ := hV.2 m hm.2
    refine ⟨(hU1.union hV1).subset fun k hk ↦ ?_, ⟨max N₁ N₂, fun n hn s ↦
      ⟨hN₁ n ((le_max_left _ _).trans hn) s, hN₂ n ((le_max_right _ _).trans hn) s⟩⟩,
      fun n ↦ ?_⟩
    · by_contra h
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
      exact hk ⟨h.1, h.2⟩
    · obtain ⟨δ₁, hδ₁, h₁⟩ := hU3 n
      obtain ⟨δ₂, hδ₂, h₂⟩ := hV3 n
      refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun s hs ↦ ⟨h₁ s ?_, h₂ s ?_⟩⟩
      · rcases hs with hs | hs
        · exact Or.inl (hs.trans_le (min_le_left _ _))
        · exact Or.inr (lt_of_le_of_lt (by linarith [min_le_left δ₁ δ₂]) hs)
      · rcases hs with hs | hs
        · exact Or.inl (hs.trans_le (min_le_right _ _))
        · exact Or.inr (lt_of_le_of_lt (by linarith [min_le_right δ₁ δ₂]) hs)
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, fun m hm ↦ ?_⟩
    · have : {s : Ioo (0 : ℝ) 1 | arc n s ∈ ⋃₀ S} = ⋃ U ∈ S, {s | arc n s ∈ U} := by
        ext s; simp
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 n
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 hm
      obtain ⟨h1, ⟨N, hN⟩, h3⟩ := (hS U hUS).2 m hU
      refine ⟨h1.subset fun k hk hkU ↦ hk (mem_sUnion_of_mem hkU hUS),
        ⟨N, fun n hn s ↦ mem_sUnion_of_mem (hN n hn s) hUS⟩, fun n ↦ ?_⟩
      obtain ⟨δ, hδ, hc⟩ := h3 n
      exact ⟨δ, hδ, fun s hs ↦ mem_sUnion_of_mem (hc s hs) hUS⟩

/-- The defining description of the open sets. -/
theorem isOpenIff {U : Set Bouquet} : IsOpen U ↔ (∀ n, IsOpen {s : Ioo (0 : ℝ) 1 | arc n s ∈ U}) ∧
    ∀ m, origin m ∈ U → {k | origin k ∉ U}.Finite ∧ (∃ N, ∀ n ≥ N, ∀ s, arc n s ∈ U) ∧
      ∀ n, ∃ δ > 0, Collar U n δ :=
  Iff.rfl

/-- The path map through the interval `n`, from origin `a` to origin `b`. -/
noncomputable def phi (n a b : ℕ) (t : I) : Bouquet :=
  if h0 : (t : ℝ) = 0 then origin a else if h1 : (t : ℝ) = 1 then origin b else
    arc n ⟨t, lt_of_le_of_ne t.property.1 (Ne.symm h0), lt_of_le_of_ne t.property.2 h1⟩

/-- The path map starts at origin `a`. -/
theorem phiZero (n a b : ℕ) : phi n a b 0 = origin a := by simp [phi]

/-- The path map ends at origin `b`. -/
theorem phiOne (n a b : ℕ) : phi n a b 1 = origin b := by simp [phi]

/-- In the interior, the path map runs along the interval `n`. -/
theorem phiMid (n a b : ℕ) (t : I) (h : (t : ℝ) ∈ Ioo (0 : ℝ) 1) :
    phi n a b t = arc n ⟨t, h⟩ := by
  simp [phi, h.1.ne', h.2.ne]

/-- The path map is continuous: the collars of the interval `n` lie in every
neighbourhood of an origin. -/
theorem continuousPhi (n a b : ℕ) : Continuous (phi n a b) := by
  refine continuous_def.2 fun U hU ↦ Metric.isOpen_iff.2 fun t ht ↦ ?_
  by_cases h0 : (t : ℝ) = 0
  · have hmem : origin a ∈ U := by simpa [phi, h0] using ht
    obtain ⟨δ, hδ, hc⟩ := (hU.2 a hmem).2.2 n
    refine ⟨min δ (1 / 2), lt_min hδ (by norm_num), fun t' ht' ↦ ?_⟩
    have hd : |(t' : ℝ) - t| < min δ (1 / 2) := ht'
    rw [h0, sub_zero, abs_of_nonneg t'.property.1] at hd
    by_cases h0' : (t' : ℝ) = 0
    · simpa [phi, h0'] using hmem
    · have hmid : (t' : ℝ) ∈ Ioo (0 : ℝ) 1 :=
        ⟨lt_of_le_of_ne t'.property.1 (Ne.symm h0'), by linarith [min_le_right δ (1 / 2)]⟩
      change phi n a b t' ∈ U
      rw [phiMid n a b t' hmid]
      exact hc _ (Or.inl (hd.trans_le (min_le_left _ _)))
  by_cases h1 : (t : ℝ) = 1
  · have hmem : origin b ∈ U := by simpa [phi, h1] using ht
    obtain ⟨δ, hδ, hc⟩ := (hU.2 b hmem).2.2 n
    refine ⟨min δ (1 / 2), lt_min hδ (by norm_num), fun t' ht' ↦ ?_⟩
    have hd : |(t' : ℝ) - t| < min δ (1 / 2) := ht'
    rw [h1, abs_sub_comm, abs_of_nonneg (by linarith [t'.property.2])] at hd
    by_cases h1' : (t' : ℝ) = 1
    · simpa [phi, h1'] using hmem
    · have hmid : (t' : ℝ) ∈ Ioo (0 : ℝ) 1 :=
        ⟨by linarith [min_le_right δ (1 / 2)], lt_of_le_of_ne t'.property.2 h1'⟩
      change phi n a b t' ∈ U
      rw [phiMid n a b t' hmid]
      exact hc _ (Or.inr (by linarith [min_le_left δ (1 / 2)]))
  · have hmid : (t : ℝ) ∈ Ioo (0 : ℝ) 1 :=
      ⟨lt_of_le_of_ne t.property.1 (Ne.symm h0), lt_of_le_of_ne t.property.2 h1⟩
    have hmem : arc n ⟨t, hmid⟩ ∈ U := by rw [← phiMid n a b t hmid]; exact ht
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.1 n) ⟨t, hmid⟩ hmem
    refine ⟨min ε (min t (1 - t)), lt_min hε (lt_min hmid.1 (by linarith [hmid.2])),
      fun t' ht' ↦ ?_⟩
    have hd : |(t' : ℝ) - t| < min ε (min t (1 - t)) := ht'
    have hd' := abs_lt.1 hd
    have hmid' : (t' : ℝ) ∈ Ioo (0 : ℝ) 1 :=
      ⟨by linarith [min_le_right ε (min t (1 - t)), min_le_left (t : ℝ) (1 - t)],
        by linarith [min_le_right ε (min t (1 - t)), min_le_right (t : ℝ) (1 - t)]⟩
    change phi n a b t' ∈ U
    rw [phiMid n a b t' hmid']
    exact hball (show |(t' : ℝ) - t| < ε from hd.trans_le (min_le_left _ _))

/-- Points are closed. -/
instance : T1Space Bouquet := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  cases x with
  | origin m₀ =>
    refine ⟨fun n ↦ ?_, fun m _ ↦ ⟨(finite_singleton m₀).subset fun k hk ↦ ?_,
      ⟨0, fun n _ s h ↦ by cases h⟩, fun n ↦ ⟨1, one_pos, fun s _ h ↦ by cases h⟩⟩⟩
    · convert isOpen_univ
      simp
    · simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hk
      cases hk
      rfl
  | arc n₀ s₀ =>
    refine ⟨fun n ↦ ?_, fun m _ ↦ ⟨finite_empty.subset fun k hk ↦ hk (fun h ↦ by cases h),
      ⟨n₀ + 1, fun n hn s h ↦ by cases h; omega⟩, fun n ↦ ⟨min (s₀ : ℝ) (1 - s₀),
        lt_min s₀.property.1 (by linarith [s₀.property.2]), fun s hs h ↦ ?_⟩⟩⟩
    · by_cases hn : n = n₀
      · subst hn
        convert (isClosed_singleton (x := s₀)).isOpen_compl
        simp
      · convert isOpen_univ
        simp [hn]
    · cases h
      rcases hs with hs | hs
      · linarith [min_le_left (s₀ : ℝ) (1 - s₀)]
      · linarith [min_le_right (s₀ : ℝ) (1 - s₀)]

/-- The origins with index at least `j`. -/
def tailSet (j : ℕ) : Set Bouquet := {x | ∃ k ≥ j, x = origin k}

/-- Every neighbourhood of an origin contains all but finitely many origins, so the tails of
the origins are compact. -/
theorem isCompactTailSet (j : ℕ) : IsCompact (tailSet j) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov ⟨j, le_rfl, rfl⟩)
  have hfin := ((hU i₀).2 j hi₀).1
  have : ∀ k, ∃ i, j ≤ k → origin k ∈ U i := fun k ↦
    if hk : j ≤ k then (mem_iUnion.1 (hcov ⟨k, hk, rfl⟩)).imp fun _ h _ ↦ h
    else ⟨i₀, fun h ↦ (hk h).elim⟩
  choose g hg using this
  refine ⟨insert i₀ (hfin.toFinset.image g), ?_⟩
  rintro _ ⟨k, hk, rfl⟩
  by_cases hkU : origin k ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hkU⟩
  · exact mem_iUnion₂.2 ⟨g k, Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem g (hfin.mem_toFinset.2 hkU)), hg k hk⟩

/-- Every subset of the $T_1$ space `Bouquet` is saturated. -/
theorem isSaturatedOfT1 (S : Set Bouquet) : IsSaturated S :=
  isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
    have hEq : a = b := by simpa [SpecLE] using hab
    exact hEq ▸ ha

/-- The tails of the origins are a decreasing family of nonempty compact saturated sets with empty
intersection, so the space is not well-filtered. -/
theorem notWellFilteredSpace : ¬ WellFilteredSpace Bouquet := by
  intro h
  have hdir : DirectedOn (· ⊇ ·) (range tailSet) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨tailSet (max i j), ⟨max i j, rfl⟩,
      fun _ ⟨k, hk, hx⟩ ↦ ⟨k, (le_max_left _ _).trans hk, hx⟩,
      fun _ ⟨k, hk, hx⟩ ↦ ⟨k, (le_max_right _ _).trans hk, hx⟩⟩
  have hsub : ⋂₀ range tailSet ⊆ ∅ := by
    intro x hx
    cases x with
    | origin k =>
      obtain ⟨k', hk', hkk⟩ := hx _ ⟨k + 1, rfl⟩
      cases hkk
      omega
    | arc n s =>
      obtain ⟨k', -, hkk⟩ := hx _ ⟨0, rfl⟩
      cases hkk
  obtain ⟨_, ⟨j, rfl⟩, hK⟩ := h.exists_subset_of_sInter_subset (range tailSet)
    (range_nonempty _) hdir (fun _ ⟨j, hj⟩ ↦ hj ▸ ⟨isCompactTailSet j, isSaturatedOfT1 _⟩)
    ∅ isOpen_empty hsub
  exact hK ⟨j, le_rfl, rfl⟩

/-- The real coordinate `n + s` of the point `s` of the interval `n` (origins go to `0`). -/
noncomputable def coord : Bouquet → ℝ
  | origin _ => 0
  | arc n s => n + s

/-- The inclusion of an interval is an open map. -/
theorem isOpenMapArc (n : ℕ) : IsOpenMap (arc n) := by
  intro W hW
  refine ⟨fun m ↦ ?_, fun m hm ↦ ?_⟩
  · by_cases hmn : m = n
    · subst hmn
      convert hW
      simp only [mem_image]
      exact ⟨fun ⟨s', hs', h⟩ ↦ by cases h; exact hs', fun h ↦ ⟨_, h, rfl⟩⟩
    · convert isOpen_empty
      refine iff_of_false ?_ (notMem_empty _)
      rintro ⟨s', -, h⟩
      cases h
      exact hmn rfl
  · obtain ⟨s', -, h⟩ := hm
    cases h

/-- The inclusion of an interval is continuous. -/
theorem continuousArc (n : ℕ) : Continuous (arc n) :=
  continuous_def.2 fun _ hU ↦ hU.1 n

/-- The real coordinate is continuous at the points of the intervals. -/
theorem continuousAtCoord (n : ℕ) (s : Ioo (0 : ℝ) 1) : ContinuousAt coord (arc n s) := by
  have he : IsOpenEmbedding (arc n) :=
    .of_continuous_injective_isOpenMap (continuousArc n) (fun a b h ↦ by cases h; rfl)
      (isOpenMapArc n)
  rw [← he.continuousAt_iff]
  exact (continuous_const.add continuous_subtypeVal).continuousAt

/-- The countable dispersion set: origins and rational points of the intervals. -/
def dispersionSet : Set Bouquet :=
  range origin ∪ ⋃ n, arc n '' {s | (s : ℝ) ∈ range ((↑) : ℚ → ℝ)}

/-- The dispersion set is countable. -/
theorem countableDispersionSet : dispersionSet.Countable :=
  (countable_range _).union (countable_iUnion fun _ ↦
    ((countable_range _).preimage Subtype.val_injective).image _)

/-- Removing the origins and the rational points of the intervals leaves a totally disconnected
set. -/
instance : HasCountableDispersionSet Bouquet := by
  refine ⟨⟨dispersionSet, countableDispersionSet, fun S hSD hS ↦ ?_⟩⟩
  have harc : ∀ x ∈ S, ∃ n s, x = arc n s ∧ (s : ℝ) ∉ range ((↑) : ℚ → ℝ) := by
    intro x hx
    cases x with
    | origin m => exact (hSD hx (Or.inl ⟨m, rfl⟩)).elim
    | arc n s => exact ⟨n, s, rfl, fun h ↦ hSD hx (Or.inr (mem_iUnion.2 ⟨n, s, h, rfl⟩))⟩
  have hcont : ContinuousOn coord S := fun x hx ↦ by
    obtain ⟨n, s, rfl, -⟩ := harc x hx
    exact (continuousAtCoord n s).continuousWithinAt
  have himg := hS.image coord hcont
  have hirr : ∀ y ∈ coord '' S, y ∉ range ((↑) : ℚ → ℝ) := by
    rintro _ ⟨x, hx, rfl⟩ ⟨q, hq⟩
    obtain ⟨n, s, rfl, hs⟩ := harc x hx
    exact hs ⟨q - n, by push_cast; simp only [coord] at hq; linarith⟩
  have hsub : (coord '' S).Subsingleton := by
    intro a ha b hb
    by_contra hab
    rcases lt_or_gt_of_ne hab with h | h
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
      exact hirr q (himg.Icc_subset ha hb ⟨hq1.le, hq2.le⟩) ⟨q, rfl⟩
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
      exact hirr q (himg.Icc_subset hb ha ⟨hq1.le, hq2.le⟩) ⟨q, rfl⟩
  intro x hx y hy
  obtain ⟨n, s, rfl, -⟩ := harc x hx
  obtain ⟨n', s', rfl, -⟩ := harc y hy
  have he : (n : ℝ) + s = n' + s' := hsub ⟨_, hx, rfl⟩ ⟨_, hy, rfl⟩
  have hnn : n = n' := by
    have h1 := s.property.1
    have h2 := s.property.2
    have h3 := s'.property.1
    have h4 := s'.property.2
    rcases lt_trichotomy n n' with h | h | h
    · have : (n : ℝ) + 1 ≤ n' := by exact_mod_cast h
      linarith
    · exact h
    · have : (n' : ℝ) + 1 ≤ n := by exact_mod_cast h
      linarith
  subst hnn
  have : s = s' := Subtype.ext (by linarith)
  rw [this]

/-- The three kinds of values of the path map. -/
theorem phiCases (n a b : ℕ) (t : I) : (phi n a b t = origin a ∧ (t : ℝ) = 0) ∨
    (phi n a b t = origin b ∧ (t : ℝ) = 1) ∨
    ∃ h : (t : ℝ) ∈ Ioo (0 : ℝ) 1, phi n a b t = arc n ⟨t, h⟩ := by
  by_cases h0 : (t : ℝ) = 0
  · exact Or.inl ⟨by simp [phi, h0], h0⟩
  by_cases h1 : (t : ℝ) = 1
  · exact Or.inr (Or.inl ⟨by simp [phi, h1], h1⟩)
  have hmid : (t : ℝ) ∈ Ioo (0 : ℝ) 1 :=
    ⟨lt_of_le_of_ne t.property.1 (Ne.symm h0), lt_of_le_of_ne t.property.2 h1⟩
  exact Or.inr (Or.inr ⟨hmid, phiMid n a b t hmid⟩)

/-- The path map between distinct origins is injective. -/
theorem phiInjective {n a b : ℕ} (hab : a ≠ b) : Function.Injective (phi n a b) := by
  intro t t' h
  apply Subtype.ext
  rcases phiCases n a b t with ⟨h1, e1⟩ | ⟨h1, e1⟩ | ⟨m1, h1⟩ <;>
    rcases phiCases n a b t' with ⟨h2, e2⟩ | ⟨h2, e2⟩ | ⟨m2, h2⟩ <;>
    rw [h1, h2] at h <;> first
      | exact e1.trans e2.symm
      | (cases h; exact (hab rfl).elim)
      | cases h
      | exact congrArg (fun z : Ioo (0 : ℝ) 1 ↦ (z : ℝ)) (Bouquet.arc.inj h).2

/-- Affine reparametrisation of the unit interval. -/
noncomputable def affI (c d : ℝ) (t : I) : I := projIcc 0 1 zero_le_one (c + t * (d - c))

/-- The affine reparametrisation is continuous. -/
theorem continuousAffI (c d : ℝ) : Continuous (affI c d) :=
  continuous_projIcc.comp (continuous_const.add (continuous_subtypeVal.mul continuous_const))

/-- The value of the affine reparametrisation between parameters in `[0, 1]`. -/
theorem affIVal {c d : ℝ} (hc : c ∈ Icc (0 : ℝ) 1) (hd : d ∈ Icc (0 : ℝ) 1) (t : I) :
    ((affI c d t : I) : ℝ) = c + t * (d - c) := by
  have ht0 := t.property.1
  have ht1 := t.property.2
  rw [affI, projIcc_of_mem]
  constructor <;> nlinarith [hc.1, hc.2, hd.1, hd.2]

/-- The path through the interval `n` between the parameters `c` and `d`. -/
noncomputable def segPath (n a b : ℕ) (c d : ℝ) : C(I, Bouquet) :=
  ⟨fun t ↦ phi n a b (affI c d t), (continuousPhi n a b).comp (continuousAffI c d)⟩

/-- The path `segPath` between distinct parameters and distinct origins is injective. -/
theorem segPathInjective {n a b : ℕ} (hab : a ≠ b) {c d : ℝ} (hc : c ∈ Icc (0 : ℝ) 1)
    (hd : d ∈ Icc (0 : ℝ) 1) (hcd : c ≠ d) : Function.Injective (segPath n a b c d) := by
  intro t t' h
  have h' := congrArg Subtype.val (phiInjective hab h)
  rw [affIVal hc hd, affIVal hc hd] at h'
  exact Subtype.ext (mul_right_cancel₀ (sub_ne_zero.2 (Ne.symm hcd)) (by linarith))

/-- The values of `segPath`. -/
theorem segPathCases {n a b : ℕ} {c d : ℝ} (hc : c ∈ Icc (0 : ℝ) 1) (hd : d ∈ Icc (0 : ℝ) 1)
    (t : I) : (segPath n a b c d t = origin a ∧ c + t * (d - c) = 0) ∨
      (segPath n a b c d t = origin b ∧ c + t * (d - c) = 1) ∨
      ∃ v : Ioo (0 : ℝ) 1, segPath n a b c d t = arc n v ∧ (v : ℝ) = c + t * (d - c) := by
  rcases phiCases n a b (affI c d t) with ⟨h1, e1⟩ | ⟨h1, e1⟩ | ⟨m1, h1⟩
  · exact Or.inl ⟨h1, (affIVal hc hd t).symm.trans e1⟩
  · exact Or.inr (Or.inl ⟨h1, (affIVal hc hd t).symm.trans e1⟩)
  · exact Or.inr (Or.inr ⟨_, h1, affIVal hc hd t⟩)

/-- The starting point of `segPath`. -/
theorem segPathZero {n a b : ℕ} {c d : ℝ} (hc : c ∈ Icc (0 : ℝ) 1) (hd : d ∈ Icc (0 : ℝ) 1) :
    segPath n a b c d 0 = phi n a b ⟨c, hc⟩ := by
  change phi n a b (affI c d 0) = _
  congr 1
  exact Subtype.ext (by rw [affIVal hc hd]; simp)

/-- The end point of `segPath`. -/
theorem segPathOne {n a b : ℕ} {c d : ℝ} (hc : c ∈ Icc (0 : ℝ) 1) (hd : d ∈ Icc (0 : ℝ) 1) :
    segPath n a b c d 1 = phi n a b ⟨d, hd⟩ := by
  change phi n a b (affI c d 1) = _
  congr 1
  exact Subtype.ext (by rw [affIVal hc hd]; simp)

/-- The path map at the parameter `0`. -/
theorem phiZero' (n a b : ℕ) : phi n a b ⟨0, by simp⟩ = origin a := by simp [phi]

/-- The path map at the parameter `1`. -/
theorem phiOne' (n a b : ℕ) : phi n a b ⟨1, by simp⟩ = origin b := by simp [phi]

/-- The path map at an interior parameter. -/
theorem phiMid' (n a b : ℕ) (s : Ioo (0 : ℝ) 1) :
    phi n a b ⟨s, s.property.1.le, s.property.2.le⟩ = arc n s :=
  phiMid n a b _ s.property

/-- A spoke: an injective path from an origin to a point of an interval, through the nearer
end. -/
theorem spoke (k n : ℕ) (s : Ioo (0 : ℝ) 1) : ∃ p : Path (origin k) (arc n s),
    Function.Injective p ∧ ∀ t, p t = origin k ∨ ∃ v : Ioo (0 : ℝ) 1, p t = arc n v ∧
      ((s : ℝ) ≤ 1 / 2 → (v : ℝ) ≤ s) ∧ (1 / 2 < (s : ℝ) → (s : ℝ) ≤ v) := by
  have hs : (s : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨s.property.1.le, s.property.2.le⟩
  by_cases hhalf : (s : ℝ) ≤ 1 / 2
  · have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := by simp
    refine ⟨⟨segPath n k (k + 1) 0 s, (segPathZero h0 hs).trans (phiZero' _ _ _),
      (segPathOne h0 hs).trans (phiMid' _ _ _ _)⟩,
      segPathInjective (by omega) h0 hs s.property.1.ne,
      fun t ↦ ?_⟩
    rcases segPathCases (n := n) (a := k) (b := k + 1) h0 hs t with ⟨h, -⟩ | ⟨-, e⟩ | ⟨v, h, e⟩
    · exact Or.inl h
    · nlinarith [t.property.2, s.property.2, t.property.1]
    · refine Or.inr ⟨v, h, fun _ ↦ ?_, fun h' ↦ (not_lt.2 hhalf h').elim⟩
      rw [e]; nlinarith [t.property.2, s.property.1, t.property.1]
  · have h1 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := by simp
    refine ⟨⟨segPath n (k + 1) k 1 s, (segPathZero h1 hs).trans (phiOne' _ _ _),
      (segPathOne h1 hs).trans (phiMid' _ _ _ _)⟩,
      segPathInjective (by omega) h1 hs s.property.2.ne',
      fun t ↦ ?_⟩
    rcases segPathCases (n := n) (a := k + 1) (b := k) h1 hs t with ⟨-, e⟩ | ⟨h, -⟩ | ⟨v, h, e⟩
    · nlinarith [t.property.2, s.property.2, t.property.1]
    · exact Or.inl h
    · refine Or.inr ⟨v, h, fun h' ↦ (hhalf h').elim, fun _ ↦ ?_⟩
      rw [e]; nlinarith [t.property.2, s.property.2, t.property.1]

/-- An injective path between two origins through the interval `n`. -/
theorem originPath (n : ℕ) {k k' : ℕ} (hkk : k ≠ k') : ∃ p : Path (origin k) (origin k'),
    Function.Injective p ∧ ∀ t, p t = origin k ∨ p t = origin k' ∨
      ∃ v : Ioo (0 : ℝ) 1, p t = arc n v := by
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := by simp
  have h1 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := by simp
  refine ⟨⟨segPath n k k' 0 1, (segPathZero h0 h1).trans (phiZero' _ _ _),
    (segPathOne h0 h1).trans (phiOne' _ _ _)⟩, segPathInjective hkk h0 h1 zero_ne_one, fun t ↦ ?_⟩
  rcases segPathCases (n := n) (a := k) (b := k') h0 h1 t with ⟨h, -⟩ | ⟨h, -⟩ | ⟨v, h, -⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr ⟨v, h⟩)

/-- An injective path inside the interval `n`. -/
theorem intervalPath (n : ℕ) {s₁ s₂ : Ioo (0 : ℝ) 1} (hne : s₁ ≠ s₂) :
    ∃ p : Path (arc n s₁) (arc n s₂), Function.Injective p ∧ ∀ t, ∃ v : Ioo (0 : ℝ) 1,
      p t = arc n v ∧ min (s₁ : ℝ) s₂ ≤ v ∧ (v : ℝ) ≤ max (s₁ : ℝ) s₂ := by
  have hs₁ : (s₁ : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨s₁.property.1.le, s₁.property.2.le⟩
  have hs₂ : (s₂ : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨s₂.property.1.le, s₂.property.2.le⟩
  have hne' : (s₁ : ℝ) ≠ s₂ := fun h ↦ hne (Subtype.ext h)
  refine ⟨⟨segPath n 0 1 s₁ s₂, (segPathZero hs₁ hs₂).trans (phiMid' _ _ _ _),
    (segPathOne hs₁ hs₂).trans (phiMid' _ _ _ _)⟩, segPathInjective zero_ne_one hs₁ hs₂ hne',
    fun t ↦ ?_⟩
  have ht0 := t.property.1
  have ht1 := t.property.2
  have hmin : min (s₁ : ℝ) s₂ ≤ s₁ + t * (s₂ - s₁) := by
    rcases le_total (s₁ : ℝ) s₂ with h | h
    · rw [min_eq_left h]; nlinarith
    · rw [min_eq_right h]; nlinarith
  have hmax : (s₁ : ℝ) + t * (s₂ - s₁) ≤ max (s₁ : ℝ) s₂ := by
    rcases le_total (s₁ : ℝ) s₂ with h | h
    · rw [max_eq_right h]; nlinarith
    · rw [max_eq_left h]; nlinarith
  have hpos : 0 < min (s₁ : ℝ) s₂ := lt_min s₁.property.1 s₂.property.1
  have hlt : max (s₁ : ℝ) s₂ < 1 := max_lt s₁.property.2 s₂.property.2
  rcases segPathCases (n := n) (a := 0) (b := 1) hs₁ hs₂ t with ⟨-, e⟩ | ⟨-, e⟩ | ⟨v, h, e⟩
  · linarith
  · linarith
  · exact ⟨v, h, e ▸ hmin, e ▸ hmax⟩

/-- A set is arc connected if any two distinct points are joined by an injective path in it. -/
theorem injectivelyPathConnectedSpaceOfPaths {X : Type*} [TopologicalSpace X] (V : Set X)
    (h : ∀ x ∈ V, ∀ y ∈ V, x ≠ y → ∃ p : Path x y, Function.Injective p ∧ ∀ t, p t ∈ V) :
    InjectivelyPathConnectedSpace V := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpV⟩ := h x x.property y y.property fun e ↦ hxy (Subtype.ext e)
  exact ⟨⟨⟨fun t ↦ ⟨p t, hpV t⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source,
    Subtype.ext p.target⟩, fun s t e ↦ hp (congrArg Subtype.val e)⟩

/-- The reverse of an injective path is injective. -/
theorem symmInjective {X : Type*} [TopologicalSpace X] {x y : X} {p : Path x y}
    (hp : Function.Injective p) : Function.Injective p.symm := fun s t h ↦ by
  simp only [Path.symm_apply] at h
  exact unitInterval.symm_involutive.injective (hp h)

/-- The point `origin k` is reached by an injective spoke only at time `0`. -/
theorem spokeOrigin {k : ℕ} {y : Bouquet} {p : Path (origin k) y} (hp : Function.Injective p)
    {t : I} (h : p t = origin k) : t = 0 :=
  hp (h.trans p.source.symm)

/-- Small intervals and the basic neighbourhoods of the origins are arc connected. -/
instance : LocallyInjectivelyPathConnectedSpace Bouquet := by
  refine ⟨fun x U hU hxU ↦ ?_⟩
  cases x with
  | arc n s =>
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.1 n) s hxU
    refine ⟨arc n '' Metric.ball s ε, isOpenMapArc n _ Metric.isOpen_ball,
      ⟨s, Metric.mem_ball_self hε, rfl⟩, fun _ ⟨s', hs', h⟩ ↦ h ▸ hball hs',
      injectivelyPathConnectedSpaceOfPaths _ ?_⟩
    rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
    have hne' : s₁ ≠ s₂ := fun h ↦ hne (h ▸ rfl)
    obtain ⟨p, hp, hpv⟩ := intervalPath n hne'
    refine ⟨p, hp, fun t ↦ ?_⟩
    obtain ⟨v, hv, h1, h2⟩ := hpv t
    refine ⟨v, ?_, hv.symm⟩
    have d1 : |(s₁ : ℝ) - s| < ε := hs₁
    have d2 : |(s₂ : ℝ) - s| < ε := hs₂
    have a1 := abs_lt.1 d1
    have a2 := abs_lt.1 d2
    change |(v : ℝ) - s| < ε
    rw [abs_lt]
    constructor
    · rcases le_total (s₁ : ℝ) s₂ with h | h
      · rw [min_eq_left h] at h1; linarith
      · rw [min_eq_right h] at h1; linarith
    · rcases le_total (s₁ : ℝ) s₂ with h | h
      · rw [max_eq_right h] at h2; linarith
      · rw [max_eq_left h] at h2; linarith
  | origin m =>
    obtain ⟨hfin, ⟨N, hN⟩, hcol⟩ := hU.2 m hxU
    choose δ hδ hc using hcol
    set δ' : ℕ → ℝ := fun n ↦ min (δ n) (1 / 2) with hδ'
    have hδ'pos : ∀ n, 0 < δ' n := fun n ↦ lt_min (hδ n) (by norm_num)
    have hδ'half : ∀ n, δ' n ≤ 1 / 2 := fun n ↦ min_le_right _ _
    have hδ'le : ∀ n, δ' n ≤ δ n := fun n ↦ min_le_left _ _
    let good : ℕ → Ioo (0 : ℝ) 1 → Prop := fun n s ↦ N ≤ n ∨ (s : ℝ) < δ' n ∨ 1 - δ' n < s
    let V : Set Bouquet := {y | match y with
      | origin k => origin k ∈ U
      | arc n s => good n s}
    have hVo : ∀ k, origin k ∈ V ↔ origin k ∈ U := fun _ ↦ Iff.rfl
    have hVa : ∀ n s, arc n s ∈ V ↔ good n s := fun _ _ ↦ Iff.rfl
    have hVU : V ⊆ U := by
      intro y hy
      cases y with
      | origin k => exact hy
      | arc n s =>
        rcases hy with h | h | h
        · exact hN n h s
        · exact hc n s (Or.inl (h.trans_le (hδ'le n)))
        · exact hc n s (Or.inr (lt_of_le_of_lt (by linarith [hδ'le n]) h))
    have hVopen : IsOpen V := by
      refine ⟨fun n ↦ ?_, fun k _ ↦ ⟨hfin, ⟨N, fun n hn s ↦ Or.inl hn⟩,
        fun n ↦ ⟨δ' n, hδ'pos n, fun s hs ↦ Or.inr hs⟩⟩⟩
      by_cases hn : N ≤ n
      · convert isOpen_univ
        exact iff_of_true (Or.inl hn) trivial
      · have : {s : Ioo (0 : ℝ) 1 | arc n s ∈ V} =
            {s : Ioo (0 : ℝ) 1 | (s : ℝ) < δ' n} ∪ {s : Ioo (0 : ℝ) 1 | 1 - δ' n < s} := by
          ext s
          change good n s ↔ _
          simp [good, hn]
        rw [this]
        exact (isOpen_lt continuous_subtypeVal continuous_const).union
          (isOpen_lt continuous_const continuous_subtypeVal)
    -- spokes from an origin of `V` to a point `arc n s` of `V` stay in `V`
    have hspokeV : ∀ {k n} {s : Ioo (0 : ℝ) 1}, origin k ∈ V → arc n s ∈ V →
        ∀ (v : Ioo (0 : ℝ) 1), ((s : ℝ) ≤ 1 / 2 → (v : ℝ) ≤ s) →
          (1 / 2 < (s : ℝ) → (s : ℝ) ≤ v) → arc n v ∈ V := by
      intro k n s _ hs v h1 h2
      rcases hs with h | h | h
      · exact Or.inl h
      · have : (s : ℝ) ≤ 1 / 2 := by linarith [hδ'half n]
        exact Or.inr (Or.inl ((h1 this).trans_lt h))
      · have : 1 / 2 < (s : ℝ) := by linarith [hδ'half n]
        exact Or.inr (Or.inr (h.trans_le (h2 this)))
    have hspoke : ∀ {k n} {s : Ioo (0 : ℝ) 1}, origin k ∈ V → arc n s ∈ V →
        ∃ p : Path (origin k) (arc n s), Function.Injective p ∧ (∀ t, p t ∈ V) ∧
          ∀ t, p t = origin k ∨ ∃ v : Ioo (0 : ℝ) 1, p t = arc n v ∧
            ((s : ℝ) ≤ 1 / 2 → (v : ℝ) ≤ s) ∧ (1 / 2 < (s : ℝ) → (s : ℝ) ≤ v) := by
      intro k n s hk hs
      obtain ⟨p, hp, hpv⟩ := spoke k n s
      refine ⟨p, hp, fun t ↦ ?_, hpv⟩
      rcases hpv t with h | ⟨v, h, h1, h2⟩
      · rw [h]; exact hk
      · rw [h]; exact hspokeV hk hs v h1 h2
    refine ⟨V, hVopen, hxU, hVU, injectivelyPathConnectedSpaceOfPaths V ?_⟩
    intro x hx y hy hxy
    cases x with
    | origin k =>
      cases y with
      | origin k' =>
        have hkk : k ≠ k' := fun h ↦ hxy (h ▸ rfl)
        obtain ⟨p, hp, hpv⟩ := originPath N hkk
        refine ⟨p, hp, fun t ↦ ?_⟩
        rcases hpv t with h | h | ⟨v, h⟩ <;> rw [h]
        · exact hx
        · exact hy
        · exact Or.inl le_rfl
      | arc n s =>
        obtain ⟨p, hp, hpV, -⟩ := hspoke hx hy
        exact ⟨p, hp, hpV⟩
    | arc n s =>
      cases y with
      | origin k =>
        obtain ⟨p, hp, hpV, -⟩ := hspoke hy hx
        exact ⟨p.symm, symmInjective hp, fun t ↦ hpV _⟩
      | arc n' s' =>
        by_cases hsame : n = n' ∧ ((s : ℝ) ≤ 1 / 2 ↔ (s' : ℝ) ≤ 1 / 2)
        · obtain ⟨rfl, hside⟩ := hsame
          have hne : s ≠ s' := fun h ↦ hxy (h ▸ rfl)
          obtain ⟨p, hp, hpv⟩ := intervalPath n hne
          refine ⟨p, hp, fun t ↦ ?_⟩
          obtain ⟨v, hv, h1, h2⟩ := hpv t
          rw [hv]
          rcases hx with hx | hx | hx
          · exact Or.inl hx
          · have hsl : (s : ℝ) ≤ 1 / 2 := by linarith [hδ'half n]
            have hs'l := hside.1 hsl
            rcases hy with hy | hy | hy
            · exact Or.inl hy
            · exact Or.inr (Or.inl (h2.trans_lt (max_lt hx hy)))
            · linarith [hδ'half n]
          · have hsr : ¬ (s : ℝ) ≤ 1 / 2 := by linarith [hδ'half n]
            have hs'r : ¬ (s' : ℝ) ≤ 1 / 2 := fun h ↦ hsr (hside.2 h)
            rcases hy with hy | hy | hy
            · exact Or.inl hy
            · exact (hs'r (by linarith [hδ'half n])).elim
            · exact Or.inr (Or.inr ((lt_min hx hy).trans_le h1))
        · have hm : origin m ∈ V := hxU
          obtain ⟨p, hp, hpV, hpv⟩ := hspoke hm hx
          obtain ⟨q, hq, hqV, hqv⟩ := hspoke hm hy
          refine ⟨p.symm.trans q, injective_path_trans _ _ (symmInjective hp) hq ?_,
            fun t ↦ ?_⟩
          · intro a b hab
            change p (σ a) = q b at hab
            rcases hpv (σ a) with ha | ⟨v, ha, ha1, ha2⟩
            · refine ⟨?_, spokeOrigin hq (hab.symm.trans ha)⟩
              have := spokeOrigin hp ha
              rw [← unitInterval.symm_symm a, this, unitInterval.symm_zero]
            · rcases hqv b with hb | ⟨w, hb, hb1, hb2⟩
              · rw [ha, hb] at hab; cases hab
              · rw [ha, hb] at hab
                obtain ⟨rfl, rfl⟩ := Bouquet.arc.inj hab
                refine (hsame ⟨rfl, ?_⟩).elim
                constructor
                · intro h1
                  by_contra h2
                  have := hb2 (not_le.1 h2)
                  linarith [ha1 h1, (not_le.1 h2)]
                · intro h1
                  by_contra h2
                  have := ha2 (not_le.1 h2)
                  linarith [hb1 h1, (not_le.1 h2)]
          · rw [Path.trans_apply]
            split_ifs
            · exact hpV _
            · exact hqV _

end Bouquet

end TopologyByExample.ShrinkingBouquet

end

end _Consolidated_012
