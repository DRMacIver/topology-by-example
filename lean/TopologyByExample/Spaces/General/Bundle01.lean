/-
Copyright (c) 2026 UlteriorAI et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: UlteriorAI, jeremyfo, David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Data.ENat.Lattice
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.FixedPoints
public import Mathlib.Order.Hom.Basic
public import Mathlib.Order.WellFounded
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.SetTheory.Ordinal.FixedPoint
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.General.Bundle01`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BellLadderBoundedSpace
section _Consolidated_001

/-!
# The bounded part of Bell's ladder space

We build, in ZFC, a normal, first countable, countably compact space that satisfies the countable
chain condition and is not compact.

Fix an `ω₁`-ladder of functions `ℕ → ℕ` (`ladder`), each eventually strictly above every earlier
one, and let the domain at a level `a < ω₁` be the set of pairs `(n, m)` with `m < ladder a n`.
The coordinates of the Cantor cube `Cube = 2 ^ Index` are the points of `ℕ × ℕ` together with the
pairs `(a, s)` of a level and a finite subset of `ℕ × ℕ`. A finite set `s` gives the point
`graph s`: its `ℕ × ℕ` coordinates are those of the indicator of the complement of `s`, and its
coordinate `(a, t)` records whether that indicator is zero exactly on `t` within the domain at
level `a`. The closure `K` of the graphs is compact. The space `BoundedSpace` is the subspace of
the points of `K` all of whose coordinates at some countable level and above are zero.

These finite-zero patterns come from M. G. Bell's construction of a space of total ideals of
partial functions.

## Main statements

* `TopologyByExample.BellLadder.BoundedSpace`: the space.
* `TopologyByExample.BellLadder.instNormalSpace`: it is normal.
* `TopologyByExample.BellLadder.instT2Space`: it is Hausdorff.
* `TopologyByExample.BellLadder.zeroDimensionalSpace`: it is zero-dimensional.
* `TopologyByExample.BellLadder.instFirstCountableTopology`: it is first countable.
* `TopologyByExample.BellLadder.instCountablyCompactSpace`: it is countably compact.
* `TopologyByExample.BellLadder.countableChainCondition`: it satisfies the countable chain
  condition.
* `TopologyByExample.BellLadder.not_compactSpace`: it is not compact.
* `TopologyByExample.BellLadder.not_separableSpace`: it is not separable.
* `TopologyByExample.BellLadder.exists_normal_ccc_countablyCompact_firstCountable_not_compact`:
  the answer to MathOverflow question 124458, in the form of the upstream statement.

## Provenance

Adapted from the Left to Solve repository (https://lefttosolve.com), file
`proofs/mo-124458.lean` as merged by pull request #248867
(https://github.com/lefttosolve2/open-math-agents/pull/248867, merge commit
`3c48a9f21b9d3218d8aa15e9bcb33ebc8461d2f3`, 2026-12-11), released under the Apache License 2.0
(Copyright 2026 Guillaume Baud and the Left to Solve contributors). That file is identical, apart
from its attribution header and line endings, to the file at commit
`fdaa95dc943a050293b675e63b90bb3f0da850c2` of pull request #193514
(https://github.com/lefttosolve2/open-math-agents/blob/fdaa95dc943a050293b675e63b90bb3f0da850c2/proofs/mo-124458.lean).
The formal statement is by the GitHub user jeremyfo (upstream commit
`72c929e304680ad99e2bec8814ffb7e7b051ae69`, file `statements/`, module
`OMAStatements.S_mo_124458`); the proof is by the GitHub user UlteriorAI (upstream pull request
#193514), resubmitted in pull request #248867 by the GitHub user deetilya.
Changes: namespace `OMA.S_mo_124458` moved to `TopologyByExample.BellLadder`; declarations made
public (no longer `private`) and every definition documented; the set `space` renamed
`boundedSet`, and several lemmas renamed to Mathlib style; the space exposed as the named type
`BoundedSpace` with instances; the statement's own definitions `CCC` and `CountablyCompact` kept
in `TopologyByExample.BellLadder.Upstream` and connected to the project's countable chain condition
and to Mathlib's `CountablyCompactSpace`; added (our own): `T2Space`, zero-dimensionality,
non-separability and nonemptiness. The mathematics of the proof is unchanged.

The proof was produced by Codex (OpenAI's AI model, gpt-6.2-sol): UlteriorAI's pull request
#193514 and deetilya's pull request #248867 both disclose that agent and model. This adaptation
was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.

## References

* M. G. Bell, *Spaces of ideals of partial functions*, in *Set Theory and its Applications*
  (J. Steprāns and S. Watson, eds.), Lecture Notes in Mathematics 1401, Springer, 1989, pp. 1–4,
  Example 1.
* M. Baillif, MathOverflow question 124458, https://mathoverflow.net/questions/124458.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BellLadder

noncomputable section
open Function

/-- The countable ordinals, as the elements of `ω₁`. -/
abbrev Level := (Ordinal.omega 1 : Ordinal.{0}).ToType
/-- The countable set `ℕ × ℕ` on which the partial functions of the construction live. -/
abbrev D := ℕ × ℕ

/-- The countable ordinal named by a level. -/
abbrev ordinalVal (a : Level) : Ordinal.{0} := a.toOrd.val

theorem countable_lt_level (a : Level) : (Iio a).Countable := by
  have h : Cardinal.mk (Iio (ordinalVal a)) ≤ ℵ₀ := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.lift_le_aleph0, ← Cardinal.lt_aleph_one_iff]
    have h := a.toOrd.property
    change ordinalVal a < Ordinal.omega 1 at h
    rwa [← Cardinal.ord_aleph, Cardinal.lt_ord] at h
  change Countable (Iio a)
  have : Countable (Iio (ordinalVal a)) := Cardinal.mk_le_aleph0_iff.mp h
  exact Function.Injective.countable
    (f := fun b : Iio a ↦ (⟨ordinalVal b.val, Ordinal.ToType.mk.symm.strictMono b.property⟩ :
      Iio (ordinalVal a)))
    (fun _ _ e ↦ Subtype.ext (Ordinal.ToType.mk.symm.injective
      (Subtype.ext (congrArg (fun x : Iio (ordinalVal a) ↦ x.val) e))))

/-- The supremum of a sequence of levels, again a countable ordinal. -/
def supLevel (f : ℕ → Level) : Level :=
  Ordinal.ToType.mk ⟨⨆ n, ordinalVal (f n), Ordinal.iSup_lt_omega_one fun n ↦ (f n).toOrd.property⟩

theorem le_supLevel (f : ℕ → Level) (n : ℕ) : f n ≤ supLevel f := by
  apply Ordinal.ToType.mk.symm.le_iff_le.mp
  change ordinalVal (f n) ≤ ordinalVal (supLevel f)
  unfold supLevel
  simp only [ordinalVal, OrderIso.symm_apply_apply]
  exact Ordinal.le_iSup (fun n ↦ ordinalVal (f n)) n

/-- The successor of a level. -/
def nextLevel (a : Level) : Level :=
  Ordinal.ToType.mk ⟨Order.succ (ordinalVal a), by
    change Order.succ (ordinalVal a) < Ordinal.omega 1
    exact (Cardinal.isSuccLimit_omega 1).succ_lt
      (show ordinalVal a < Ordinal.omega 1 from a.toOrd.property)⟩

theorem lt_nextLevel (a : Level) : a < nextLevel a := by
  apply Ordinal.ToType.mk.symm.lt_iff_lt.mp
  change ordinalVal a < ordinalVal (nextLevel a)
  unfold nextLevel
  simp only [ordinalVal, OrderIso.symm_apply_apply]
  exact Order.lt_succ_of_not_isMax (not_isMax (ordinalVal a))

open Classical in
/-- A countable list of earlier functions gives a function eventually strictly above each. -/
def ladderStep (a : Level) (prev : ∀ b : Level, b < a → ℕ → ℕ) : ℕ → ℕ :=
  letI : Countable (Iio a) := countable_lt_level a
  let e := Classical.choose (exists_injective_nat (Iio a))
  fun n ↦ (Finset.range (n + 1)).sup (fun k ↦
    if h : ∃ b : Iio a, e b = k then prev (Classical.choose h).val (Classical.choose h).property n
    else 0) + 1

/-- The `ω₁`-ladder: functions `ℕ → ℕ`, each eventually strictly above every earlier one. -/
def ladder : Level → ℕ → ℕ :=
  wellFounded_lt.fix ladderStep

open Classical in
theorem ladder_lt_eventually {a b : Level} (hab : a < b) :
    ∃ k : ℕ, ∀ n ≥ k, ladder a n < ladder b n := by
  let : Countable (Iio b) := countable_lt_level b
  let e := Classical.choose (exists_injective_nat (Iio b))
  have he : Function.Injective e := Classical.choose_spec (exists_injective_nat (Iio b))
  let x : Iio b := ⟨a, hab⟩
  refine ⟨e x, fun n hn ↦ ?_⟩
  conv_rhs => rw [ladder, WellFounded.fix_eq]
  unfold ladderStep
  change ladder a n < (Finset.range (n + 1)).sup (fun k ↦
    if h : ∃ z : Iio b, e z = k then ladder (Classical.choose h).val n else 0) + 1
  have hex : ∃ z : Iio b, e z = e x := ⟨x, rfl⟩
  have hchoice : Classical.choose hex = x := he (Classical.choose_spec hex)
  have hsup := Finset.le_sup (f := fun k ↦
    if h : ∃ z : Iio b, e z = k then ladder (Classical.choose h).val n else 0)
    (b := e x) (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))
  rw [dite_eq_left hex, hchoice] at hsup
  exact Nat.lt_succ_of_le hsup

/-- The domain at level `a`: the pairs `(n, m)` with `m < ladder a n`. -/
def domainAt (a : Level) : Set D := {d | d.2 < ladder a d.1}

theorem domain_diff_finite {a b : Level} (h : a < b) :
    (domainAt a \ domainAt b).Finite := by
  obtain ⟨k, hk⟩ := ladder_lt_eventually h
  refine ((finite_lt_nat k).prod
      (finite_lt_nat ((Finset.range k).sup (ladder a)))).subset ?_
  rintro ⟨n, m⟩ ⟨hm, hm'⟩
  change m < ladder a n at hm
  change ¬ m < ladder b n at hm'
  have hn : n < k := lt_of_not_ge fun hn ↦ hm' (hm.trans (hk n hn))
  exact ⟨hn, hm.trans_le (Finset.le_sup (Finset.mem_range.mpr hn))⟩

theorem domain_diff_infinite {a b : Level} (h : a < b) :
    (domainAt b \ domainAt a).Infinite := by
  obtain ⟨k, hk⟩ := ladder_lt_eventually h
  let g : ℕ → D := fun n ↦ (k + n, ladder a (k + n))
  have hg : Function.Injective g := fun n m e ↦ Nat.add_left_cancel (congrArg Prod.fst e)
  refine (Set.infinite_range_of_injective hg).mono ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨hk _ (Nat.le_add_right _ _), (show ¬ ladder a (k + n) < ladder a (k + n) from lt_irrefl _)⟩

/-- The coordinates of the ambient Cantor cube: a point of `D`, or a level with a finite
subset of `D` (a finite-zero pattern). -/
abbrev Index := D ⊕ (Level × Finset D)
/-- The ambient Cantor cube `2 ^ Index`. -/
abbrev Cube := Index → Bool

/-- The projection of the cube onto its `D` coordinates, the countable Cantor cube `2 ^ D`. -/
def projection (y : Cube) : D → Bool := fun d ↦ y (.inl d)

/-- The coordinate of `y` at level `a` and pattern `s` is `true`. -/
def positive (y : Cube) (a : Level) (s : Finset D) : Prop :=
  y (.inr (a, s)) = true

/-- On the domain at level `a`, the function `f` is zero exactly on `s`. -/
def agreesPattern (f : D → Bool) (a : Level) (s : Finset D) : Prop :=
  ∀ d ∈ domainAt a, f d = decide (d ∉ s)

open Classical in
/-- Encode a cofinite binary sequence with every level active. -/
def graph (s : Finset D) : Cube
  | .inl d => decide (d ∉ s)
  | .inr (a, t) => decide (agreesPattern (fun d ↦ decide (d ∉ s)) a t)

/-- The compact space: the closure of the graphs in the cube. -/
def K : Set Cube := closure (range graph)

/-- No coordinate of `y` at level `a` or above is `true`. -/
def bounded (y : Cube) (a : Level) : Prop :=
  ∀ b ≥ a, ∀ s : Finset D, ¬ positive y b s

/-- The points of `K` that are bounded at some countable level. As a subspace of the cube this is
the space `BoundedSpace`. -/
def boundedSet : Set Cube := K ∩ {y | ∃ a, bounded y a}

/-- The basic open set of the points that agree with `x` on the finite set `F` of coordinates. -/
def cylinder {ι : Type*} (x : ι → Bool) (F : Finset ι) : Set (ι → Bool) :=
  {y | ∀ i ∈ F, y i = x i}

theorem isOpen_cylinder {ι : Type*} (x : ι → Bool) (F : Finset ι) :
    IsOpen (cylinder x F) := by
  unfold cylinder
  have e : {y | ∀ i ∈ F, y i = x i} = ⋂ i ∈ F, (fun y : ι → Bool ↦ y i) ⁻¹' {x i} := by
    ext y
    simp
  rw [e]
  exact F.finite_toSet.isOpen_biInter fun i _ ↦
    (isOpen_discrete _).preimage (continuous_apply i)

theorem mem_cylinder_nhds {ι : Type*} (x : ι → Bool) (F : Finset ι) :
    cylinder x F ∈ 𝓝 x :=
  (isOpen_cylinder x F).mem_nhds (fun _ _ ↦ rfl)

theorem exists_cylinder_subset {ι : Type*} {x : ι → Bool} {U : Set (ι → Bool)}
    (hU : U ∈ 𝓝 x) : ∃ F : Finset ι, cylinder x F ⊆ U := by
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨F, V, hV, hVU⟩ := hU
  exact ⟨F, fun y hy ↦ hVU fun i hi ↦ by
    rw [hy i hi]
    exact mem_of_mem_nhds (hV i)⟩

theorem mem_closure_iff_agree {ι : Type*} {S : Set (ι → Bool)} {x : ι → Bool} :
    x ∈ closure S ↔ ∀ F : Finset ι, ∃ y ∈ S, ∀ i ∈ F, y i = x i := by
  rw [mem_closure_iff_nhds]
  constructor
  · intro h F
    obtain ⟨y, hy, hyS⟩ := h (cylinder x F) (mem_cylinder_nhds x F)
    exact ⟨y, hyS, hy⟩
  · intro h U hU
    obtain ⟨F, hF⟩ := exists_cylinder_subset hU
    obtain ⟨y, hy, he⟩ := h F
    exact ⟨y, hF he, hy⟩

theorem agree_graph {y : Cube} (hy : y ∈ K) (F : Finset Index) :
    ∃ s : Finset D, ∀ i ∈ F, graph s i = y i := by
  obtain ⟨_, ⟨s, rfl⟩, hs⟩ := mem_closure_iff_agree.mp hy F
  exact ⟨s, hs⟩

theorem graph_positive (s : Finset D) (a : Level) (t : Finset D) :
    positive (graph s) a t ↔ agreesPattern (fun d ↦ decide (d ∉ s)) a t := by
  simp [positive, graph]

theorem agreesPattern_of_positive {y : Cube} (hy : y ∈ K) {a : Level} {s : Finset D}
    (hp : positive y a s) : agreesPattern (projection y) a s := by
  intro d hd
  obtain ⟨t, h⟩ := agree_graph hy {.inl d, .inr (a, s)}
  have ht : positive (graph t) a s := (h _ (by simp)).trans hp
  exact (h (.inl d) (by simp)).symm.trans ((graph_positive t a s).mp ht d hd)

theorem positive_of_lower_pattern {y : Cube} (hy : y ∈ K) {a b : Level}
    {s t : Finset D} (hab : a ≤ b) (hb : positive y b t)
    (ha : agreesPattern (projection y) a s) : positive y a s := by
  have hfin : (domainAt a \ domainAt b).Finite := by
    rcases hab.lt_or_eq with h | rfl
    · exact domain_diff_finite h
    · simp
  let F : Finset Index := insert (.inr (a, s)) (insert (.inr (b, t)) (hfin.toFinset.image Sum.inl))
  obtain ⟨u, he⟩ := agree_graph hy F
  have hu : positive (graph u) b t := (he _ (by simp [F])).trans hb
  have hv := agreesPattern_of_positive hy hb
  have hm : agreesPattern (fun d ↦ decide (d ∉ u)) a s := by
    intro d hd
    by_cases hd' : d ∈ domainAt b
    · exact ((graph_positive u b t).mp hu d hd').trans ((hv d hd').symm.trans (ha d hd))
    · have hh := he (.inl d) (by simp [F, hfin.mem_toFinset, hd, hd'])
      exact hh.trans (ha d hd)
  exact (he _ (by simp [F])).symm.trans ((graph_positive u a s).mpr hm)

theorem agreesPattern_at_lower {f : D → Bool} {a b : Level} {t : Finset D}
    (hab : a ≤ b) (hb : agreesPattern f b t) : ∃ s : Finset D, agreesPattern f a s := by
  have hfin : (domainAt a \ domainAt b).Finite := by
    rcases hab.lt_or_eq with h | rfl
    · exact domain_diff_finite h
    · simp
  let s := t ∪ hfin.toFinset
  let v := s.filter (fun d ↦ f d = false)
  refine ⟨v, fun d hd ↦ ?_⟩
  have hds : f d = false → d ∈ s := by
    intro h
    by_cases hdb : d ∈ domainAt b
    · have ht := hb d hdb
      rw [h, eq_comm, decide_eq_false_iff_not, not_not] at ht
      exact Finset.mem_union_left _ ht
    · exact Finset.mem_union_right _ (hfin.mem_toFinset.mpr ⟨hd, hdb⟩)
  cases hf : f d <;> simp [v, hf, hds]

theorem domain_infinite (a : Level) : (domainAt a).Infinite := by
  have hpos (n : ℕ) : 0 < ladder a n := by
    unfold ladder
    rw [WellFounded.fix_eq]
    exact Nat.zero_lt_succ _
  let g : ℕ → D := fun n ↦ (n, 0)
  exact (Set.infinite_range_of_injective (f := g) (fun _ _ h ↦ congrArg Prod.fst h)).mono
    (by rintro _ ⟨n, rfl⟩; exact hpos n)

theorem domain_avoids {a : Level} (R : Finset Level) (hR : ∀ r ∈ R, r < a)
    (T : Finset D) : ∃ d ∈ domainAt a, d ∉ T ∧ ∀ r ∈ R, d ∉ domainAt r := by
  by_cases hne : R.Nonempty
  · let m := R.max' hne
    have hm : m ∈ R := R.max'_mem hne
    have hfin : (⋃ r ∈ R, domainAt r \ domainAt m).Finite := by
      apply R.finite_toSet.biUnion
      intro r hr
      have hle : r ≤ m := R.le_max' r hr
      rcases hle.lt_or_eq with h | h
      · exact domain_diff_finite h
      · rw [h, sdiff_self]; exact finite_empty
    obtain ⟨d, hd, hn⟩ := ((domain_diff_infinite (hR m hm)).sdiff
      (T.finite_toSet.union hfin)).nonempty
    refine ⟨d, hd.1, fun ht ↦ hn (Or.inl ht), fun r hr hdr ↦ ?_⟩
    exact hn (Or.inr (mem_iUnion₂.mpr ⟨r, hr, hdr, hd.2⟩))
  · obtain ⟨d, hd, ht⟩ := ((domain_infinite a).sdiff T.finite_toSet).nonempty
    exact ⟨d, hd, ht, by simp [Finset.not_nonempty_iff_eq_empty.mp hne]⟩

/-- The truncation of `y` at level `a`: its coordinates at levels `a` and above are set to
`false`. -/
def cut (y : Cube) (a : Level) : Cube
  | .inl d => y (.inl d)
  | .inr (b, s) => if b < a then y (.inr (b, s)) else false

open Classical in
/-- A truncation can be approximated by adding finitely many zeros to a graph point.
Each tested coordinate above the cut has a fresh position outside the lower domains. -/
theorem cut_mem_K {y : Cube} (hy : y ∈ K) (a : Level) : cut y a ∈ K := by
  apply mem_closure_iff_agree.mpr
  intro F
  let R := F.biUnion (fun
    | .inl _ => ∅
    | .inr (b, _) => if b < a then {b} else ∅)
  let T := F.biUnion (fun
    | .inl d => {d}
    | .inr (_, s) => s)
  have hR : ∀ b ∈ R, b < a := by
    intro b hb
    obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.mp hb
    cases i with
    | inl => simp at hi
    | inr p =>
      obtain ⟨c, t⟩ := p
      by_cases hc : c < a
      · have hbc : b = c := by simpa [hc] using hi
        exact hbc.symm ▸ hc
      · simp [hc] at hi
  obtain ⟨s, hs⟩ := agree_graph hy F
  have hnew : ∀ i : {i // i ∈ F}, ∃ d : D,
      (∀ b t, i.val = .inr (b, t) → a ≤ b → d ∈ domainAt b) ∧
      d ∉ T ∧ (∀ b ∈ R, d ∉ domainAt b) := by
    rintro ⟨i, hi⟩
    cases i with
    | inl d =>
      obtain ⟨e, _, he, he'⟩ := domain_avoids R hR T
      exact ⟨e, by simp, he, he'⟩
    | inr p =>
      obtain ⟨b, t⟩ := p
      by_cases hb : a ≤ b
      · obtain ⟨e, he, he', he''⟩ := domain_avoids R (fun r hr ↦ (hR r hr).trans_le hb) T
        exact ⟨e, by simpa [hb] using he, he', he''⟩
      · obtain ⟨e, _, he, he'⟩ := domain_avoids R hR T
        exact ⟨e, by simp [hb], he, he'⟩
  choose new hnew using hnew
  let E := F.attach.image new
  let s' := s ∪ E
  have hET : Disjoint E T := by
    apply Finset.disjoint_left.mpr
    intro d hd
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hd
    exact (hnew i).2.1
  have hER : ∀ b ∈ R, ∀ d ∈ E, d ∉ domainAt b := by
    intro b hb d hd
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hd
    exact (hnew i).2.2 b hb
  refine ⟨graph s', mem_range_self _, fun i hi ↦ ?_⟩
  cases i with
  | inl d =>
    have hd : d ∈ T := Finset.mem_biUnion.mpr ⟨_, hi, by simp⟩
    have hn : d ∉ E := fun h ↦ Finset.disjoint_left.mp hET h hd
    change decide (d ∉ s') = y (.inl d)
    simpa [s', hn, graph] using hs (.inl d) hi
  | inr p =>
    obtain ⟨b, t⟩ := p
    by_cases hb : b < a
    · have hbR : b ∈ R := Finset.mem_biUnion.mpr ⟨.inr (b, t), hi, by simp [hb]⟩
      have heq : ∀ d ∈ domainAt b, decide (d ∉ s') = decide (d ∉ s) := by
        intro d hd
        have hn : d ∉ E := fun h ↦ hER b hbR d h hd
        simp [s', hn]
      have hiff : agreesPattern (fun d ↦ decide (d ∉ s')) b t ↔
          agreesPattern (fun d ↦ decide (d ∉ s)) b t := by
        unfold agreesPattern
        exact forall_congr' fun d ↦ forall_congr' fun hd ↦ by simp only [heq d hd]
      rw [cut, ite_eq_left hb, ← hs (.inr (b, t)) hi]
      exact congrArg (fun P : Prop ↦ @decide P (Classical.propDecidable P)) (propext hiff)
    · let i : {i // i ∈ F} := ⟨.inr (b, t), hi⟩
      have hd : new i ∈ domainAt b := (hnew i).1 b t rfl (le_of_not_gt hb)
      have hd' : new i ∉ t := fun ht ↦
        (hnew i).2.1 (Finset.mem_biUnion.mpr ⟨.inr (b, t), hi, ht⟩)
      have he : new i ∈ s' := Finset.mem_union_right _ (Finset.mem_image.mpr ⟨i, by simp [i], rfl⟩)
      have hn : ¬ agreesPattern (fun d ↦ decide (d ∉ s')) b t := by
        intro h
        simpa [he, hd'] using h (new i) hd
      rw [cut, ite_eq_right hb]
      change decide (agreesPattern (fun d ↦ decide (d ∉ s')) b t) = false
      exact decide_eq_false hn

theorem cut_mem_boundedSet {y : Cube} (hy : y ∈ K) (a : Level) : cut y a ∈ boundedSet :=
  ⟨cut_mem_K hy a, a, fun b hb s ↦ by simp [positive, cut, not_lt_of_ge hb]⟩

theorem closure_boundedSet : closure boundedSet = K := by
  apply le_antisymm (closure_minimal inter_subset_left isClosed_closure)
  intro y hy
  apply mem_closure_iff_agree.mpr
  intro F
  let R := F.biUnion (fun
    | .inl _ => ∅
    | .inr (b, _) => {b})
  by_cases he : R.Nonempty
  · let a := nextLevel (R.max' he)
    refine ⟨cut y a, cut_mem_boundedSet hy a, ?_⟩
    rintro (d | ⟨b,s⟩) h
    · rfl
    · have hb : b ∈ R := Finset.mem_biUnion.mpr ⟨.inr (b, s), h, by simp⟩
      have hlt : b < a := (R.le_max' b hb).trans_lt (lt_nextLevel _)
      simp [cut, hlt]
  · let a : Level := Ordinal.ToType.mk ⟨0, (Ordinal.omega_pos 1)⟩
    refine ⟨cut y a, cut_mem_boundedSet hy a, ?_⟩
    rintro (d | ⟨b,s⟩) h
    · rfl
    · have hb : b ∈ R := Finset.mem_biUnion.mpr ⟨.inr (b, s), h, by simp⟩
      exact (he ⟨b, hb⟩).elim

/-- The least level, the ordinal `0`. -/
def zeroLevel : Level := Ordinal.ToType.mk ⟨0, Ordinal.omega_pos 1⟩

theorem isClosed_bounded (a : Level) : IsClosed {y : Cube | bounded y a} := by
  have heq : {y : Cube | bounded y a} =
      ⋂ (b : Ici a) (s : Finset D), (fun y : Cube ↦ y (.inr (b, s))) ⁻¹' {false} := by
    ext y
    simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff, Subtype.forall]
    exact ⟨fun h b hb s ↦ Bool.eq_false_iff.mpr (h b hb s),
      fun h b hb s ↦ Bool.eq_false_iff.mp (h b hb s)⟩
  rw [heq]
  exact isClosed_iInter fun b ↦ isClosed_iInter fun s ↦
    isClosed_singleton.preimage (continuous_apply (Sum.inr (b.val, s) : Index))

theorem isCountablyCompact_boundedSet : IsCountablyCompact boundedSet := by
  apply IsCountablyCompact.of_seq_clusterPt
  intro f hf
  have h (n : ℕ) : ∃ a, f n ∈ boundedSet → bounded (f n) a := by
    by_cases hn : f n ∈ boundedSet
    · obtain ⟨a, ha⟩ := hn.2
      exact ⟨a, fun _ ↦ ha⟩
    · exact ⟨zeroLevel, fun hh ↦ (hn hh).elim⟩
  choose a ha using h
  let c := supLevel a
  have hc : IsCompact (K ∩ {y | bounded y c}) :=
    (isClosed_closure.inter (isClosed_bounded c)).isCompact
  have he : ∀ᶠ n in atTop, f n ∈ K ∩ {y | bounded y c} := hf.mono fun n hn ↦
    ⟨hn.1, fun b hb ↦ ha n hn b ((le_supLevel a n).trans hb)⟩
  obtain ⟨y, hy, hfy⟩ := hc.isCountablyCompact.seq_clusterPt f he
  exact ⟨y, ⟨hy.1, c, hy.2⟩, hfy⟩

theorem not_compactSpace_boundedSet : ¬ CompactSpace boundedSet := by
  intro h
  have heq : K = boundedSet :=
    closure_boundedSet ▸ (isCompact_iff_compactSpace.mpr h).isClosed.closure_eq
  have hg : graph ∅ ∈ K := subset_closure (mem_range_self _)
  rw [heq] at hg
  obtain ⟨a, ha⟩ := hg.2
  apply ha a le_rfl ∅
  exact (graph_positive ∅ a ∅).mpr fun _ _ ↦ rfl

theorem separableSpace_K : SeparableSpace K := by
  let g : Finset D → K := fun s ↦ ⟨graph s, subset_closure (mem_range_self s)⟩
  have hg : DenseRange g := by
    intro y
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    change y.val ∈ closure ((Subtype.val : K → Cube) '' range g)
    rw [← range_comp]
    exact y.property
  exact SeparableSpace.of_denseRange g hg

theorem ccc_boundedSet : ∀ 𝒰 : Set (Set boundedSet), (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) →
    𝒰.PairwiseDisjoint id → 𝒰.Countable := by
  let := separableSpace_K
  let incl : boundedSet → K := fun x ↦ ⟨x.val, x.property.1⟩
  have hi : DenseRange incl := by
    intro y
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    change y.val ∈ closure ((Subtype.val : K → Cube) '' range incl)
    rw [← range_comp]
    change y.val ∈ closure (range (Subtype.val : boundedSet → Cube))
    rw [Subtype.range_coe, closure_boundedSet]
    exact y.property
  intro U hU hd
  have hex (u : U) : ∃ V : Set K, IsOpen V ∧ incl ⁻¹' V = u.val := by
    obtain ⟨W, hW, he⟩ := isOpen_induced_iff.mp (hU u.val u.property).1
    exact ⟨Subtype.val ⁻¹' W, hW.preimage continuous_subtypeVal, he⟩
  choose V ho he using hex
  have hV (u : U) : (V u).Nonempty := by
    obtain ⟨x, hx⟩ := (hU u.val u.property).2
    exact ⟨incl x, by change x ∈ incl ⁻¹' V u; rwa [he]⟩
  have hD : Pairwise (Disjoint on V) := by
    intro u v huv
    apply Set.disjoint_left.mpr
    intro y hy hy'
    have hDense : Dense (range incl) := hi
    obtain ⟨_, ⟨x, rfl⟩, hx, hx'⟩ := hDense.exists_mem_open
      ((ho u).inter (ho v)) ⟨y, hy, hy'⟩
    have hxu : x ∈ incl ⁻¹' V u := hx
    have hxv : x ∈ incl ⁻¹' V v := hx'
    rw [he u] at hxu
    rw [he v] at hxv
    exact Set.disjoint_left.mp (hd u.property v.property (fun h ↦ huv (Subtype.ext h))) hxu hxv
  exact hD.countable_of_isOpen_disjoint ho hV

/-- The countably many coordinates at levels at most `a`, together with those of `D`. -/
def lowIndices (a : Level) : Set Index := Sum.inl '' univ ∪
  Sum.inr '' (Iic a ×ˢ (univ : Set (Finset D)))

theorem countable_lowIndices (a : Level) : (lowIndices a).Countable := by
  have h : (Iic a).Countable := (countable_lt_level (nextLevel a)).mono fun x hx ↦
    hx.trans_lt (lt_nextLevel a)
  exact (countable_univ.image _).union ((h.prod countable_univ).image _)

theorem low_inl (a : Level) (d : D) : Sum.inl d ∈ lowIndices a :=
  Or.inl ⟨d, mem_univ _, rfl⟩

theorem low_inr (a b : Level) (s : Finset D) (h : b ≤ a) :
    Sum.inr (b, s) ∈ lowIndices a :=
  Or.inr ⟨(b, s), ⟨h, mem_univ _⟩, rfl⟩

open Classical in
theorem high_bit_control {y : Cube} {a b : Level} (ha : bounded y a)
    (hab : a < b) (t : Finset D) :
    ∃ F : Finset (lowIndices a), ∀ z ∈ boundedSet,
      (∀ j ∈ F, z j.val = y j.val) → z (.inr (b, t)) = y (.inr (b, t)) := by
  have hfin := domain_diff_finite hab
  let f : D → Bool := fun d ↦ if d ∈ domainAt b then decide (d ∉ t) else projection y d
  have hf : agreesPattern f b t := fun d hd ↦ ite_eq_left hd
  obtain ⟨s, hs⟩ := agreesPattern_at_lower hab.le hf
  let e : D ↪ lowIndices a := ⟨fun d ↦ ⟨.inl d, low_inl a d⟩,
    fun _ _ h ↦ Sum.inl.inj (congrArg Subtype.val h)⟩
  let i : lowIndices a := ⟨.inr (a, s), low_inr a a s le_rfl⟩
  let F : Finset (lowIndices a) := insert i (hfin.toFinset.map e)
  refine ⟨F, fun z hz he ↦ ?_⟩
  have hyb : y (.inr (b, t)) = false := Bool.eq_false_iff.mpr (ha b hab.le t)
  rw [hyb]
  apply Bool.eq_false_iff.mpr
  intro hp
  have hzmatch := agreesPattern_of_positive hz.1 (show positive z b t from hp)
  have hza : agreesPattern (projection z) a s := by
    intro d hd
    have heq : projection z d = f d := by
      by_cases hdb : d ∈ domainAt b
      · exact (hzmatch d hdb).trans (ite_eq_left hdb).symm
      · exact (he (e d) (Finset.mem_insert_of_mem (Finset.mem_map.mpr
          ⟨d, hfin.mem_toFinset.mpr ⟨hd, hdb⟩, rfl⟩))).trans (ite_eq_right hdb).symm
    exact heq.trans (hs d hd)
  exact ha a le_rfl s ((he i (Finset.mem_insert_self _ _)).symm.trans
    (positive_of_lower_pattern hz.1 hab.le hp hza))

/-- The binary sequence and the coordinates through a bound on the height
determine a countable neighborhood basis. -/
theorem firstCountableTopology_boundedSet : FirstCountableTopology boundedSet := by
  constructor
  intro y
  obtain ⟨a, ha⟩ := y.property.2
  have : Countable (lowIndices a) := countable_lowIndices a
  let V (F : Finset (lowIndices a)) : Set boundedSet := {z | ∀ i ∈ F, z.val i.val = y.val i.val}
  have hV : ∀ F, V F ∈ 𝓝 y := by
    intro F
    have h := (continuous_subtypeVal (p := fun y : Cube ↦ y ∈ boundedSet)).continuousAt
      (x := y)
    have he : (Subtype.val : boundedSet → Cube) ⁻¹' cylinder y.val (F.image Subtype.val) = V F := by
      ext z
      simp [V, cylinder]
    rw [← he]
    exact h (mem_cylinder_nhds y.val (F.image Subtype.val))
  refine Filter.HasBasis.isCountablyGenerated (p := fun _ : Finset (lowIndices a) ↦ True)
    (s := V) ⟨fun U ↦ ⟨?_, ?_⟩⟩
  · intro hU
    rw [nhds_subtype, Filter.mem_comap] at hU
    obtain ⟨W, hW, hWU⟩ := hU
    obtain ⟨F, hF⟩ := exists_cylinder_subset hW
    have hcoord (j : Index) : ∃ E : Finset (lowIndices a), ∀ z : boundedSet,
        z ∈ V E → z.val j = y.val j := by
      have single (hj : j ∈ lowIndices a) : ∃ E : Finset (lowIndices a), ∀ z : boundedSet,
          z ∈ V E → z.val j = y.val j :=
        ⟨{⟨j, hj⟩}, fun z hz ↦ hz ⟨j, hj⟩ (Finset.mem_singleton_self _)⟩
      cases j with
      | inl d => exact single (low_inl a d)
      | inr p =>
        obtain ⟨b,s⟩ := p
        rcases le_or_gt b a with h | h
        · exact single (low_inr a b s h)
        · obtain ⟨E, hE⟩ := high_bit_control ha h s
          exact ⟨E, fun z hz ↦ hE z.val z.property hz⟩
    choose E hE using hcoord
    refine ⟨F.biUnion E, trivial, fun z hz ↦ hWU (hF ?_)⟩
    intro i hi
    exact hE i z fun j hj ↦ hz j (Finset.mem_biUnion.mpr ⟨i, hi, hj⟩)
  · rintro ⟨F, _, hFU⟩
    exact mem_of_superset (hV F) hFU

/-- Some coordinate of `y` at level `a` is `true`. -/
def active (y : Cube) (a : Level) : Prop :=
  ∃ s, positive y a s

theorem active_of_le {y : Cube} (hy : y ∈ K) {a b : Level}
    (hab : a ≤ b) (hb : active y b) : active y a := by
  obtain ⟨t, ht⟩ := hb
  obtain ⟨s, hs⟩ := agreesPattern_at_lower hab (agreesPattern_of_positive hy ht)
  exact ⟨s, positive_of_lower_pattern hy hab ht hs⟩

theorem active_of_outside {y : Cube} (hy : y ∈ K) (ho : y ∉ boundedSet) :
    ∀ a, active y a := by
  intro a
  by_contra h
  exact ho ⟨hy, a, fun b hb s hs ↦ h (active_of_le hy hb ⟨s, hs⟩)⟩

theorem eq_cut_of_same_projection {y z : Cube} (hy : y ∈ K) (ho : y ∉ boundedSet)
    (hz : z ∈ boundedSet) (he : projection z = projection y) :
    ∃ a, z = cut y a := by
  obtain ⟨b, hb⟩ := hz.2
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min {a | ¬ active z a}
    ⟨b, fun ⟨s, hs⟩ ↦ hb b le_rfl s hs⟩
  refine ⟨a, ?_⟩
  funext i
  cases i with
  | inl d => exact congrFun he d
  | inr p =>
    obtain ⟨b,s⟩ := p
    by_cases hba : b < a
    · rw [cut, ite_eq_left hba]
      have hza : active z b := by
        by_contra h
        exact hmin b h hba
      apply Bool.eq_iff_iff.mpr
      change positive z b s ↔ positive y b s
      constructor
      · intro hp
        exact positive_of_lower_pattern hy le_rfl (active_of_outside hy ho b).choose_spec
          (he ▸ agreesPattern_of_positive hz.1 hp)
      · intro hp
        exact positive_of_lower_pattern hz.1 le_rfl hza.choose_spec
          (he.symm ▸ agreesPattern_of_positive hy hp)
    · rw [cut, ite_eq_right hba]
      exact Bool.eq_false_iff.mpr fun hp ↦ ha (active_of_le hz.1 (le_of_not_gt hba) ⟨s, hp⟩)

theorem continuous_projection : Continuous projection :=
  continuous_pi fun d ↦ continuous_apply (Sum.inl d : Index)

theorem closed_image_description {F : Set boundedSet} (hF : IsClosed F) :
    (Subtype.val : boundedSet → Cube) '' F =
      boundedSet ∩ closure ((Subtype.val : boundedSet → Cube) '' F) := by
  have he := IsEmbedding.subtypeVal.closure_eq_preimage_closure_image F
  rw [hF.closure_eq] at he
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x.property, subset_closure ⟨x, hx, rfl⟩⟩
  · rintro ⟨hy, hc⟩
    refine ⟨⟨y, hy⟩, ?_, rfl⟩
    rw [he]
    exact hc

theorem isClosed_positive (a : Level) (s : Finset D) :
    IsClosed {y | positive y a s} :=
  isClosed_singleton.preimage (continuous_apply (Sum.inr (a,s) : Index))

theorem isOpen_positive (a : Level) (s : Finset D) :
    IsOpen {y | positive y a s} := by
  change IsOpen ((fun y : Cube ↦ y (.inr (a, s))) ⁻¹' ({true} : Set Bool))
  exact (isOpen_discrete _).preimage (continuous_apply (Sum.inr (a, s) : Index))

/-- The closed set reaches arbitrarily high in the fiber of any removed point
in its ambient closure. Use closedness of the Cantor projection after restricting
to a clopen pattern at the prescribed level. -/
theorem exists_cut_in_closed {y : Cube} (hy : y ∈ K) (ho : y ∉ boundedSet)
    {F : Set boundedSet} (hF : IsClosed F)
    (hyF : y ∈ closure ((Subtype.val : boundedSet → Cube) '' F))
    (b : Level) : ∃ a > b, cut y a ∈ (Subtype.val : boundedSet → Cube) '' F := by
  obtain ⟨s, hs⟩ := active_of_outside hy ho b
  let C := (Subtype.val : boundedSet → Cube) '' F ∩ {z | positive z b s}
  have hcc : IsCountablyCompact C := by
    have := isCountablyCompact_iff_countablyCompactSpace.mp isCountablyCompact_boundedSet
    have hclosed : IsClosed (F ∩ (Subtype.val : boundedSet → Cube) ⁻¹' {z | positive z b s}) :=
      hF.inter ((isClosed_positive b s).preimage continuous_subtypeVal)
    unfold C
    rw [← image_inter_preimage]
    exact hclosed.isCountablyCompact.image continuous_subtypeVal
  have hcl : IsClosed (projection '' C) :=
    ((hcc.image continuous_projection).isSeqCompact.isCompact).isClosed
  have hyC : y ∈ closure C := by
    apply mem_closure_iff_nhds.mpr
    intro U hU
    obtain ⟨z, hz, hzF⟩ :=
      mem_closure_iff_nhds.mp hyF (U ∩ {z | positive z b s})
        (inter_mem hU ((isOpen_positive b s).mem_nhds hs))
    exact ⟨z, hz.1, hzF, hz.2⟩
  have hpr : projection y ∈ projection '' C :=
    hcl.closure_eq ▸ mem_closure_image continuous_projection.continuousAt hyC
  obtain ⟨z, ⟨hzF, hzpos⟩, hzpr⟩ := hpr
  have hz : z ∈ boundedSet := (closed_image_description hF ▸ hzF).1
  obtain ⟨a, ha⟩ := eq_cut_of_same_projection hy ho hz hzpr
  rw [ha] at hzF hzpos
  have hba : b < a := by
    by_contra h
    simp [positive, cut, h] at hzpos
  exact ⟨a, hba, hzF⟩

theorem supLevel_le {f : ℕ → Level} {a : Level} (h : ∀ n, f n ≤ a) :
    supLevel f ≤ a := by
  apply Ordinal.ToType.mk.symm.le_iff_le.mp
  change ordinalVal (supLevel f) ≤ ordinalVal a
  unfold supLevel
  simp only [ordinalVal, OrderIso.symm_apply_apply]
  exact ciSup_le fun n ↦ Ordinal.ToType.mk.symm.monotone (h n)

theorem tendsto_cut (y : Cube) {a : ℕ → Level} (ha : Monotone a) :
    Tendsto (fun n ↦ cut y (a n)) atTop (𝓝 (cut y (supLevel a))) := by
  apply tendsto_pi_nhds.mpr
  rintro (d | ⟨b,s⟩)
  · exact tendsto_const_nhds
  · apply tendsto_nhds_of_eventually_eq
    by_cases h : b < supLevel a
    · obtain ⟨n, hn⟩ : ∃ n, b < a n := by
        by_contra! hn
        exact (not_lt_of_ge (supLevel_le hn)) h
      exact eventually_atTop.mpr ⟨n, fun k hk ↦ by simp [cut, h, hn.trans_le (ha hk)]⟩
    · exact Eventually.of_forall fun n ↦ by
        have hn : ¬ b < a n := fun hn ↦ h (hn.trans_le (le_supLevel a n))
        simp [cut, h, hn]

/-- If both sets approach the same removed point, alternating cuts in its fiber
gives a common limit at a countable ordinal. -/
theorem disjoint_closure_images {F G : Set boundedSet} (hF : IsClosed F) (hG : IsClosed G)
    (hd : Disjoint F G) : Disjoint (closure ((Subtype.val : boundedSet → Cube) '' F))
      (closure ((Subtype.val : boundedSet → Cube) '' G)) := by
  let val : boundedSet → Cube := Subtype.val
  have hd' : Disjoint (val '' F) (val '' G) := by
    apply Set.disjoint_left.mpr
    rintro y ⟨x, hx, hxy⟩ ⟨z, hz, hzy⟩
    have he : x = z := Subtype.val_injective (hxy.trans hzy.symm)
    exact Set.disjoint_left.mp hd hx (he.symm ▸ hz)
  apply Set.disjoint_left.mpr
  intro y hyF hyG
  have no_common (z : Cube) (hz : z ∈ boundedSet) (hF' : z ∈ closure (val '' F))
      (hG' : z ∈ closure (val '' G)) : False := by
    apply Set.disjoint_left.mp hd'
    · rw [closed_image_description hF]
      exact ⟨hz, hF'⟩
    · rw [closed_image_description hG]
      exact ⟨hz, hG'⟩
  have hyK : y ∈ K := closure_minimal (by rintro _ ⟨x, _, rfl⟩; exact x.property.1)
    isClosed_closure hyF
  have hyo : y ∉ boundedSet := fun h ↦ no_common y h hyF hyG
  choose f hf hfF using exists_cut_in_closed hyK hyo hF hyF
  choose g hg hgG using exists_cut_in_closed hyK hyo hG hyG
  let a : ℕ → Level := fun n ↦ Nat.rec (f zeroLevel) (fun _ b ↦ f (g b)) n
  let b : ℕ → Level := fun n ↦ g (a n)
  have hab (n : ℕ) : a n < b n := hg _
  have hba (n : ℕ) : b n < a (n+1) := hf _
  have ha : Monotone a := monotone_nat_of_le_succ fun n ↦ ((hab n).trans (hba n)).le
  have hb : Monotone b := monotone_nat_of_le_succ fun n ↦ ((hba n).trans (hab (n+1))).le
  have heq : supLevel a = supLevel b := le_antisymm
    (supLevel_le fun n ↦ (hab n).le.trans (le_supLevel b n))
    (supLevel_le fun n ↦ (hba n).le.trans (le_supLevel a (n+1)))
  have ham (n : ℕ) : cut y (a n) ∈ val '' F := by
    cases n with
    | zero => exact hfF _
    | succ n => exact hfF _
  have hbm (n : ℕ) : cut y (b n) ∈ val '' G := hgG _
  apply no_common (cut y (supLevel a)) (cut_mem_boundedSet hyK _)
  · exact isClosed_closure.mem_of_tendsto (tendsto_cut y ha)
      (Eventually.of_forall fun n ↦ subset_closure (ham n))
  · rw [heq]
    exact isClosed_closure.mem_of_tendsto (tendsto_cut y hb)
      (Eventually.of_forall fun n ↦ subset_closure (hbm n))

theorem normalSpace_boundedSet : NormalSpace boundedSet := by
  constructor
  intro F G hF hG hd
  obtain ⟨U, V, hU, hV, hFU, hGV, hUV⟩ := normal_separation
    (X := Cube) isClosed_closure isClosed_closure (disjoint_closure_images hF hG hd)
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtypeVal,
    hV.preimage continuous_subtypeVal, ?_, ?_, hUV.preimage _⟩
  · exact fun x hx ↦ hFU (subset_closure ⟨x, hx, rfl⟩)
  · exact fun x hx ↦ hGV (subset_closure ⟨x, hx, rfl⟩)

theorem nonempty_boundedSet : boundedSet.Nonempty :=
  ⟨cut (graph ∅) zeroLevel, cut_mem_boundedSet (subset_closure (mem_range_self _)) _⟩

/-- Every countable subset of the bounded part is bounded at a single countable level. -/
theorem exists_bounded_of_countable (f : ℕ → boundedSet) :
    ∃ c, ∀ n, bounded (f n).val c := by
  have h (n : ℕ) : ∃ a, bounded (f n).val a := (f n).property.2
  choose a ha using h
  exact ⟨supLevel a, fun n b hb ↦ ha n b ((le_supLevel a n).trans hb)⟩

theorem not_separableSpace_boundedSet : ¬ SeparableSpace boundedSet := by
  intro hs
  have : Nonempty boundedSet := nonempty_boundedSet.to_subtype
  obtain ⟨f, hf⟩ := exists_dense_seq boundedSet
  obtain ⟨c, hc⟩ := exists_bounded_of_countable f
  have hcl : IsClosed {y : boundedSet | bounded y.val c} :=
    (isClosed_bounded c).preimage continuous_subtypeVal
  have hall : ∀ y : boundedSet, bounded y.val c := by
    intro y
    have hsub : range f ⊆ {y : boundedSet | bounded y.val c} := by
      rintro _ ⟨n, rfl⟩
      exact hc n
    exact hcl.closure_subset_iff.mpr hsub (hf.closure_eq.symm ▸ mem_univ y)
  have hg : graph ∅ ∈ K := subset_closure (mem_range_self _)
  apply hall ⟨cut (graph ∅) (nextLevel c), cut_mem_boundedSet hg _⟩ c le_rfl ∅
  simp only [positive, cut, ite_eq_left (lt_nextLevel c)]
  exact (graph_positive ∅ c ∅).mpr fun _ _ ↦ rfl

theorem isClosed_cylinder {ι : Type*} (x : ι → Bool) (F : Finset ι) :
    IsClosed (cylinder x F) := by
  have e : cylinder x F = ⋂ i ∈ F, (fun y : ι → Bool ↦ y i) ⁻¹' {x i} := by
    ext y
    simp [cylinder]
  rw [e]
  exact isClosed_biInter fun i _ ↦ isClosed_singleton.preimage (continuous_apply i)

theorem zeroDimensionalSpace_boundedSet : ZeroDimensionalSpace boundedSet := by
  refine ZeroDimensionalSpace.of_hasBasis fun y ↦ ⟨Finset Index, fun _ ↦ True,
    fun F ↦ Subtype.val ⁻¹' cylinder y.val F, fun F _ ↦ ⟨(isClosed_cylinder y.val F).preimage
      continuous_subtypeVal, (isOpen_cylinder y.val F).preimage continuous_subtypeVal⟩, ?_⟩
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩
  · rw [nhds_subtype, Filter.mem_comap] at hU
    obtain ⟨W, hW, hWU⟩ := hU
    obtain ⟨F, hF⟩ := exists_cylinder_subset hW
    exact ⟨F, trivial, fun z hz ↦ hWU (hF hz)⟩
  · rintro ⟨F, _, hFU⟩
    exact Filter.mem_of_superset (continuous_subtypeVal.continuousAt
      (mem_cylinder_nhds y.val F)) hFU

/-! ### The space as a named type -/

/-- The bounded part of Bell's ladder space: the points of the closure `K` of the graphs that are
bounded at some countable level, with the subspace topology of the Cantor cube `2 ^ Index`. -/
def BoundedSpace : Type := boundedSet

instance : TopologicalSpace BoundedSpace := inferInstanceAs (TopologicalSpace boundedSet)

instance instNormalSpace : NormalSpace BoundedSpace := normalSpace_boundedSet

instance instT2Space : T2Space BoundedSpace := inferInstanceAs (T2Space boundedSet)

instance instFirstCountableTopology : FirstCountableTopology BoundedSpace :=
  firstCountableTopology_boundedSet

instance instCountablyCompactSpace : CountablyCompactSpace BoundedSpace :=
  isCountablyCompact_iff_countablyCompactSpace.mp isCountablyCompact_boundedSet

instance instNonempty : Nonempty BoundedSpace := nonempty_boundedSet.to_subtype

theorem zeroDimensionalSpace : ZeroDimensionalSpace BoundedSpace :=
  zeroDimensionalSpace_boundedSet

/-- The bounded part of Bell's ladder space satisfies the countable chain condition. -/
theorem countableChainCondition : ∀ S : Set (Set BoundedSpace),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_boundedSet

theorem not_compactSpace : ¬ CompactSpace BoundedSpace := not_compactSpace_boundedSet

theorem not_separableSpace : ¬ SeparableSpace BoundedSpace := not_separableSpace_boundedSet

/-! ### The upstream statement -/

namespace Upstream

/-- The upstream statement's countable chain condition: every family of pairwise disjoint
nonempty open sets is countable. -/
def CCC (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) → 𝒰.PairwiseDisjoint id → 𝒰.Countable

/-- The upstream statement's countable compactness: every countable open cover has a finite
subcover. -/
def CountablyCompact (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), 𝒰.Countable → (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
    ∃ 𝒱 : Set (Set X), 𝒱 ⊆ 𝒰 ∧ 𝒱.Finite ∧ ⋃₀ 𝒱 = Set.univ

/-- The upstream `CCC` is the countable chain condition, word for word. -/
theorem ccc_iff (X : Type) [TopologicalSpace X] :
    CCC X ↔ ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  Iff.rfl

/-- The upstream `CountablyCompact` is Mathlib's `CountablyCompactSpace`. -/
theorem countablyCompact_iff (X : Type) [TopologicalSpace X] :
    CountablyCompact X ↔ CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_countable_open_cover]
  constructor
  · intro h U hU hcov
    obtain ⟨V, hVU, hV, hVcov⟩ := h (range U) (countable_range U) (by
      rintro _ ⟨i, rfl⟩; exact hU i) (eq_univ_of_univ_subset (by rwa [sUnion_range]))
    have hsel (v : V) : ∃ i, U i = v.val := hVU v.property
    choose g hg using hsel
    have : Finite V := hV.to_subtype
    refine ⟨(Set.range g).toFinite.toFinset, fun x _ ↦ ?_⟩
    have hx : x ∈ ⋃₀ V := by rw [hVcov]; exact mem_univ x
    obtain ⟨v, hv, hxv⟩ := hx
    exact mem_iUnion₂.mpr ⟨g ⟨v, hv⟩, by simp, (hg ⟨v, hv⟩).symm ▸ hxv⟩
  · intro h 𝒰 hc ho hcov
    rcases 𝒰.eq_empty_or_nonempty with rfl | hne
    · exact ⟨∅, subset_rfl, finite_empty, by simpa using hcov⟩
    obtain ⟨f, rfl⟩ := hc.exists_eq_range hne
    obtain ⟨t, ht⟩ := h f (fun i ↦ ho _ (mem_range_self i)) (by rw [← sUnion_range, hcov])
    refine ⟨f '' t, by rintro _ ⟨i, _, rfl⟩; exact mem_range_self i, t.finite_toSet.image _,
      eq_univ_of_univ_subset fun x hx ↦ ?_⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx)
    exact ⟨f i, mem_image_of_mem f hi, hxi⟩

end Upstream

/-- The answer to MathOverflow question 124458, stated as in the upstream file: there is, in ZFC,
a normal Hausdorff space that satisfies the countable chain condition and is countably compact,
first countable and not compact. -/
theorem exists_normal_ccc_countablyCompact_firstCountable_not_compact :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T4Space X ∧ Upstream.CCC X ∧ Upstream.CountablyCompact X ∧ FirstCountableTopology X ∧
        ¬ CompactSpace X :=
  ⟨BoundedSpace, inferInstance, inferInstance, countableChainCondition,
    (Upstream.countablyCompact_iff _).mpr inferInstance, inferInstance, not_compactSpace⟩

end

end TopologyByExample.BellLadder

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.Branch
section _Consolidated_002

/-!
# A tree topology with prescribed local cardinal bounds

A node is a finite list. Adding an entry at the front moves to a child.
A basic neighbourhood keeps the node and all descendants except those in
branches beginning with a prescribed small set of children. The bound on the
size of this exceptional set may vary from node to node.

Each basic neighbourhood is clopen. From another node, at most one child
can lead toward the centre of the neighbourhood. Removing that branch suffices
to stay in the complement.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Spaces.Branch

variable {I : Type}

/-- Nodes of the tree with local bounds given by k. -/
def X (_k : List I → Cardinal.{0}) := List I

variable (k : List I → Cardinal.{0})

/-- Regard a list as a point. -/
abbrev pt (l : List I) : X k := l

/-- Read the list underlying a point. -/
abbrev val (x : X k) : List I := x

/-- The subtree rooted at x with branches in S deleted. -/
def basic (x : X k) (S : Set I) : Set (X k) :=
  {y | y = x ∨ ∃ i ∉ S, (i :: val k x) <:+ val k y}

/-- The centre is kept regardless of the deleted branches. -/
theorem mem_basic (x : X k) (S : Set I) : x ∈ basic k x S := Or.inl rfl

/-- Every point of a basic set extends its centre. -/
theorem basic_suffix {x y : X k} {S : Set I} (hy : y ∈ basic k x S) :
    val k x <:+ val k y := by
  rcases hy with rfl | ⟨i, _, hi⟩
  · exact List.suffix_refl _
  exact (List.suffix_cons i _).trans hi

/-- Deleting more branches produces a smaller set. -/
theorem basic_anti (x : X k) {S T : Set I} (h : S ⊆ T) : basic k x T ⊆ basic k x S := by
  rintro y (rfl | ⟨i, hi, hs⟩)
  · exact mem_basic _ _ _
  exact Or.inr ⟨i, fun h' ↦ hi (h h'), hs⟩

variable [Fact (∀ x, ℵ₀ < k x)]

/-- The local deletion bound is uncountable. -/
theorem bound (x : X k) : ℵ₀ < k (val k x) :=
  (Fact.out : ∀ t, ℵ₀ < k t) _

/-- The whole subtree is always an allowed neighbourhood. -/
theorem empty_lt (x : X k) : #(∅ : Set I) < k (val k x) := by
  simpa using aleph0_pos.trans (bound k x)

instance : TopologicalSpace (X k) where
  IsOpen U := ∀ x ∈ U, ∃ S : Set I, #S < k (val k x) ∧ basic k x S ⊆ U
  isOpen_univ := fun x _ ↦ ⟨∅, empty_lt k x, subset_univ _⟩
  isOpen_inter U V hU hV := by
    rintro x ⟨hx, hy⟩
    obtain ⟨S, hs, hS⟩ := hU x hx
    obtain ⟨T, ht, hT⟩ := hV x hy
    refine ⟨S ∪ T, (mk_union_le _ _).trans_lt (add_lt_of_lt (bound k x).le hs ht), ?_⟩
    exact subset_inter ((basic_anti k x subset_union_left).trans hS)
      ((basic_anti k x subset_union_right).trans hT)
  isOpen_sUnion F hF := by
    rintro x ⟨U, hu, hx⟩
    obtain ⟨S, hs, hS⟩ := hF U hu x hx
    exact ⟨S, hs, hS.trans (subset_sUnion_of_mem hu)⟩

/-- Away from the centre a basic open set contains whole subtrees. -/
theorem basic_open (x : X k) (S : Set I) (hS : #S < k (val k x)) :
    IsOpen (basic k x S) := by
  rintro y (rfl | ⟨i, hi, hiy⟩)
  · exact ⟨S, hS, Subset.rfl⟩
  exact ⟨∅, empty_lt k y, fun z hz ↦ Or.inr ⟨i, hi, hiy.trans (basic_suffix k hz)⟩⟩

/-- From y at most one child leads toward x. -/
private theorem toward_lt (y x : X k) :
    #{i | (i :: val k y) <:+ val k x} < k (val k y) := by
  refine lt_of_le_of_lt (mk_le_one_iff_set_subsingleton.mpr ?_)
    (one_lt_aleph0.trans (bound k y))
  intro i hi j hj
  have he := List.suffix_of_suffix_length_le hi hj (by simp)
  exact (List.cons.inj (he.eq_of_length (by simp))).1

/-- A pruned subtree is closed even for arbitrarily many deleted branches. -/
theorem basic_closed (x : X k) (S : Set I) : IsClosed (basic k x S) := by
  rw [← isOpen_compl_iff]
  intro y hy
  refine ⟨_, toward_lt k y x, ?_⟩
  rintro z (rfl | ⟨i, hi, hiz⟩)
  · exact hy
  intro hz
  have hxz := basic_suffix k hz
  have hyz := (List.suffix_cons i _).trans hiz
  have hle : (val k x).length ≤ (val k y).length := by
    by_contra! h
    exact hi (List.suffix_of_suffix_length_le hiz hxz h)
  have hxy := List.suffix_of_suffix_length_le hxz hyz hle
  apply hy
  rcases hle.eq_or_lt with he | he
  · exact Or.inl (hxy.eq_of_length he).symm
  rcases hz with rfl | ⟨j, hj, hjz⟩
  · exact (he.not_ge hyz.length_le).elim
  exact Or.inr ⟨j, hj, List.suffix_of_suffix_length_le hjz hyz he⟩

/-- Every permitted deletion gives a clopen set. -/
theorem basic_clopen (x : X k) (S : Set I) (hS : #S < k (val k x)) :
    IsClopen (basic k x S) :=
  ⟨basic_closed k x S, basic_open k x S hS⟩

/-- Neighbourhoods are exactly the sets containing a basic neighbourhood. -/
theorem nhds (x : X k) (U : Set (X k)) :
    U ∈ 𝓝 x ↔ ∃ S : Set I, #S < k (val k x) ∧ basic k x S ⊆ U := by
  constructor
  · intro h
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
    obtain ⟨S, hs, hS⟩ := ho x hx
    exact ⟨S, hs, hS.trans hv⟩
  rintro ⟨S, hs, hS⟩
  exact Filter.mem_of_superset ((basic_open k x S hs).mem_nhds (mem_basic _ _ _)) hS

instance : T1Space (X k) where
  t1 x := by
    rw [← isOpen_compl_iff]
    intro y hy
    refine ⟨_, toward_lt k y x, ?_⟩
    rintro z (rfl | ⟨i, hi, hiz⟩)
    · exact hy
    rintro (rfl : z = x)
    exact hi hiz

instance : ZeroDimensionalSpace (X k) := by
  apply ZeroDimensionalSpace.of_hasBasis
  exact fun x ↦ ⟨Set I, fun S ↦ #S < k (val k x), basic k x, basic_clopen k x,
    ⟨fun {U} ↦ nhds k x U⟩⟩

/-- The clopen basis separates every pair of distinct nodes. -/
theorem totallySeparated : TotallySeparatedSpace (X k) := inferInstance

end TopologyByExample.Spaces.Branch

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.BranchCard
section _Consolidated_003

/-!
# Distinct uncountable labels for the vertices of a tree

At a fixed point of the ordinal omega function, the corresponding initial ordinal
has cardinality equal to its own aleph. Thus we can label finite lists of elements
of this ordinal by distinct uncountable cardinals bounded by its cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Cardinal Ordinal Order

noncomputable section

namespace TopologyByExample.Spaces.BranchCard

private def θ : Ordinal.{0} := nfp Ordinal.omega (succ (2 ^ 𝔠 : Cardinal.{0}).ord)

/-- The set of possible entries of a vertex. -/
def I : Type := θ.ToType

private theorem size : #I = aleph θ := by
  rw [I, mk_toType, ← card_omega]
  exact congrArg Ordinal.card (nfp_fp isNormal_omega _).symm

/-- The alphabet can be taken larger than the power set of the continuum. -/
theorem huge : 2 ^ 𝔠 < #I := by
  rw [size]
  exact (le_aleph_ord _).trans_lt (aleph_lt_aleph.mpr
    ((lt_succ _).trans_le (le_nfp Ordinal.omega _)))

instance : Infinite I := Cardinal.infinite_iff.mpr (size.symm ▸ aleph0_le_aleph θ)

private def code : List I ≃ I := Classical.choice (Cardinal.eq.mp (mk_list_eq_mk I))

private def index (x : List I) : Ordinal.{0} :=
  typein (α := θ.ToType) (· < ·) (code x)

/-- Give each vertex the successor aleph at its index. -/
def k (x : List I) : Cardinal.{0} := aleph (succ (index x))

theorem large (x : List I) : ℵ₀ < k x :=
  aleph0_lt_aleph.mpr (bot_le.trans_lt (lt_succ _))

theorem bound (x : List I) : k x ≤ #I := by
  rw [size]
  exact aleph_le_aleph.mpr (succ_le_of_lt (typein_lt_self (o := θ) (code x)))

theorem inj : Function.Injective k := by
  intro x y h
  exact code.injective (typein_injective (α := θ.ToType) (· < ·)
    (succ_injective (aleph.injective h)))

/-- Each label is the successor of an infinite cardinal. -/
theorem successor (x : List I) : ∃ c : Cardinal.{0}, ℵ₀ ≤ c ∧ k x = succ c := by
  refine ⟨aleph (index x), aleph0_le_aleph _, ?_⟩
  rw [k, succ_aleph, succ_eq_add_one]

end TopologyByExample.Spaces.BranchCard

end
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ButterflySpace
section _Consolidated_004

/-!
# The butterfly space

In this file we define `TopologyByExample.Butterfly`, the butterfly (or bow-tie) space: the closed
upper half-plane `{(x, y) | 0 ≤ y}`, in which a point with `y > 0` has its Euclidean
neighbourhoods and a point `(x, 0)` of the `x`-axis has the neighbourhoods `{(x, 0)} ∪ W`, where
`W = Butterfly.wings x ε` is the set of points `(a, b)` with `|a - x| < ε` and `b < ε |a - x|`: the
two open triangles of a bow-tie centred at `(x, 0)`, each with one side on the `x`-axis (the side
lying in the set, except for the vertex `(x, 0)`, which the bow-tie adds back).

The type is a synonym of `{p : ℝ × ℝ // 0 ≤ p.2}` (`Butterfly.toPlane` is the underlying point of
the plane), and the topology is `TopologicalSpace.mkOfNhds` of the filters `Butterfly.nhdsFilter`.

The topology is finer than the Euclidean one, so the space is submetrizable. Each bow-tie
contains the Euclidean closure of a smaller one, so the space is regular. The `x`-axis carries the
Euclidean topology of the line, and its complement is the Euclidean open half-plane, so the space
is the union of two continuous images of second countable spaces: it is hereditarily Lindelöf and
σ-compact. The open half-plane is dense, so the space is separable and a Baire space; the bow-ties
of size `1 / (n + 1)` show that it is first countable; and the parabolic arcs
`t ↦ (x + t (a - x), t ^ 2 b)`, which enter every bow-tie at `(x, 0)`, show that it is path
connected and locally path connected. It is not second countable: a countable base would contain,
for uncountably many `x`, the same set below the bow-tie of size `1` at `(x, 0)`, and such a set
cannot contain a bow-tie at a limit point of those `x`. No point of the `x`-axis has a compact
neighbourhood, because the vertical half-line above any point of the axis is closed.

## Main definitions

* `TopologyByExample.Butterfly`: the butterfly space.
* `TopologyByExample.Butterfly.wings`: the bow-tie at a point of the `x`-axis, without its centre.
* `TopologyByExample.Butterfly.axisPt`: the points of the `x`-axis.

## Main statements

* `TopologyByExample.Butterfly.hasBasis_nhds_axisPt`, `TopologyByExample.Butterfly.nhds_of_pos`:
  the neighbourhoods.
* `TopologyByExample.Butterfly.continuous_toPlane`: the topology is finer than the Euclidean one.
* `TopologyByExample.Butterfly.isOpenEmbedding_ofUpper`,
  `TopologyByExample.Butterfly.isClosedEmbedding_axisPt`: the open upper half-plane is an open
  subspace, and the `x`-axis a closed subspace, each with its Euclidean topology.
* Instances: `T2Space`, `RegularSpace`, `HereditarilyLindelofSpace`, `SeparableSpace`,
  `FirstCountableTopology`, `SigmaCompactSpace`, `PathPreconnectedSpace`,
  `LocallyPathConnectedSpace`, `SubmetrizableSpace`.
* `TopologyByExample.Butterfly.baireSpace`.
* `TopologyByExample.Butterfly.not_secondCountableTopology`,
  `TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace`.

## References

* E. Michael, *ℵ₀-spaces*, J. Math. Mech. 15 (1966), Example 12.1.
* R. Engelking, *General Topology*, Exercise 3.1.I (a variant with curved bow-ties).

## Tags

butterfly space, bow-tie space, perfectly normal space, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample

/-- The butterfly space: the closed upper half-plane `{(x, y) | 0 ≤ y}`, in which a point with
`y > 0` has its Euclidean neighbourhoods, and a point `(x, 0)` has the neighbourhoods
`{(x, 0)} ∪ {(a, b) | |a - x| < ε, b < ε |a - x|}`, `ε > 0`. -/
def Butterfly : Type := {p : ℝ × ℝ // 0 ≤ p.2}

namespace Butterfly

/-! ### Points -/

/-- The point of the plane `ℝ × ℝ` underlying a point of the butterfly space. -/
def toPlane (p : Butterfly) : ℝ × ℝ := Subtype.val p

/-- Distinct points of the butterfly space lie over distinct points of the plane. -/
theorem toPlane_injective : Injective toPlane := Subtype.val_injective

/-- Every point of the butterfly space has nonnegative second coordinate. -/
theorem snd_nonneg (p : Butterfly) : 0 ≤ p.toPlane.2 := Subtype.property p

/-- The point of the butterfly space over `(q.1, max q.2 0)`. -/
def ofPlane (q : ℝ × ℝ) : Butterfly := ⟨(q.1, max q.2 0), le_max_right _ _⟩

/-- `ofPlane` is a right inverse of `toPlane` on the closed upper half-plane. -/
theorem toPlane_ofPlane {q : ℝ × ℝ} (hq : 0 ≤ q.2) : toPlane (ofPlane q) = q := by
  simp [toPlane, ofPlane, max_eq_left hq]

/-- `ofPlane` is a left inverse of `toPlane`. -/
@[simp]
theorem ofPlane_toPlane (p : Butterfly) : ofPlane (toPlane p) = p :=
  toPlane_injective (toPlane_ofPlane p.snd_nonneg)

/-- The point `(x, 0)` of the `x`-axis. -/
def axisPt (x : ℝ) : Butterfly := ofPlane (x, 0)

/-- The point `(x, 0)` lies over `(x, 0)`. -/
@[simp]
theorem toPlane_axisPt (x : ℝ) : toPlane (axisPt x) = (x, 0) := toPlane_ofPlane le_rfl

/-- The butterfly space is nonempty. -/
instance : Nonempty Butterfly := ⟨axisPt 0⟩

/-- A point on the `x`-axis is `axisPt` of its first coordinate. -/
theorem eq_axisPt {p : Butterfly} (hp : p.toPlane.2 = 0) : p = axisPt p.toPlane.1 :=
  toPlane_injective (by rw [toPlane_axisPt]; exact Prod.ext rfl hp)

/-- The open bow-tie of size `ε` at `(x, 0)`, without its centre: the points `(a, b)` with
`|a - x| < ε` and `b < ε |a - x|`. -/
def wings (x ε : ℝ) : Set Butterfly :=
  {p | |p.toPlane.1 - x| < ε ∧ p.toPlane.2 < ε * |p.toPlane.1 - x|}

/-- The same set as a subset of the plane `ℝ × ℝ`. -/
def planeWings (x ε : ℝ) : Set (ℝ × ℝ) := {q | |q.1 - x| < ε ∧ q.2 < ε * |q.1 - x|}

/-- The bow-tie is the preimage of the corresponding set of the plane. -/
theorem wings_eq_preimage (x ε : ℝ) : wings x ε = toPlane ⁻¹' planeWings x ε := rfl

/-- The bow-tie in the plane is open. -/
theorem isOpen_planeWings (x ε : ℝ) : IsOpen (planeWings x ε) :=
  (isOpen_lt (continuous_fst.sub continuous_const).abs continuous_const).inter
    (isOpen_lt continuous_snd (continuous_const.mul (continuous_fst.sub continuous_const).abs))

/-- The centre `(x, 0)` is not in the bow-tie at `(x, 0)`. -/
theorem axisPt_notMem_wings (x ε : ℝ) : axisPt x ∉ wings x ε := by
  simp [wings]

/-- A point of the bow-tie at `(x, 0)` has first coordinate different from `x`. -/
theorem fst_ne_of_mem_wings {x ε : ℝ} {p : Butterfly} (hp : p ∈ wings x ε) :
    0 < |p.toPlane.1 - x| := by
  obtain ⟨h1, h2⟩ := hp
  have := p.snd_nonneg
  have hε : 0 < ε := (abs_nonneg _).trans_lt h1
  by_contra! h
  nlinarith [abs_nonneg (p.toPlane.1 - x)]

/-- Bow-ties at the same point increase with their size. -/
theorem wings_mono {x ε δ : ℝ} (h : ε ≤ δ) : wings x ε ⊆ wings x δ := fun p hp ↦ by
  have := fst_ne_of_mem_wings hp
  obtain ⟨h1, h2⟩ := hp
  exact ⟨h1.trans_le h, h2.trans_le (by nlinarith)⟩

/-! ### The topology -/

/-- The neighbourhood filter of a point of the butterfly space: the Euclidean neighbourhoods for a
point off the `x`-axis, and the sets containing `{p} ∪ wings x ε` for some `ε > 0` for a point
`p = (x, 0)` of the `x`-axis. -/
def nhdsFilter (p : Butterfly) : Filter Butterfly :=
  if p.toPlane.2 = 0 then ⨅ ε ∈ Ioi (0 : ℝ), 𝓟 (insert p (wings p.toPlane.1 ε))
  else comap toPlane (𝓝 p.toPlane)

/-- The neighbourhood basis at a point of the `x`-axis. -/
theorem hasBasis_nhdsFilter_axis {p : Butterfly} (hp : p.toPlane.2 = 0) :
    (nhdsFilter p).HasBasis (fun ε : ℝ ↦ 0 < ε) fun ε ↦ insert p (wings p.toPlane.1 ε) := by
  simp only [nhdsFilter, hp, ↓reduceIte]
  refine hasBasis_biInf_principal ?_ ⟨1, one_pos⟩
  intro r hr s hs
  refine ⟨min r s, lt_min hr hs, ?_, ?_⟩ <;>
    exact insert_subset_insert (wings_mono (by simp))

/-- If `V` is an open set of the plane contained in the open upper half-plane, its preimage is a
neighbourhood (in `nhdsFilter`) of each of its points. -/
theorem preimage_mem_nhdsFilter {V : Set (ℝ × ℝ)} (hV : IsOpen V) (hVpos : ∀ q ∈ V, 0 < q.2)
    {p : Butterfly} (hp : p.toPlane ∈ V) : toPlane ⁻¹' V ∈ nhdsFilter p := by
  simp only [nhdsFilter, (hVpos _ hp).ne', ↓reduceIte]
  exact preimage_mem_comap (hV.mem_nhds hp)

/-- The inequalities behind the openness of bow-ties: if `d = |a - x|` satisfies `0 < d < ε`,
then a bow-tie at `(a, 0)` of size `min (ε - d) (min (d / 2) (ε / 2))` lies in the bow-tie of
size `ε` at `(x, 0)`. -/
theorem mem_planeWings_of_mem_planeWings {x a ε : ℝ} (hd0 : 0 < |a - x|) (hdε : |a - x| < ε)
    {q : ℝ × ℝ} (hq : q ∈ planeWings a (min (ε - |a - x|) (min (|a - x| / 2)
      (ε / 2)))) : q ∈ planeWings x ε := by
  set d := |a - x|
  set δ := min (ε - d) (min (d / 2) (ε / 2))
  have hδ1 : δ ≤ ε - d := min_le_left _ _
  have hδ2 : δ ≤ d / 2 := (min_le_right _ _).trans (min_le_left _ _)
  have hδ3 : δ ≤ ε / 2 := (min_le_right _ _).trans (min_le_right _ _)
  obtain ⟨h1, h2⟩ := hq
  have hδ : 0 < δ := (abs_nonneg _).trans_lt h1
  have htri1 : |q.1 - x| ≤ |q.1 - a| + d := by
    have := abs_sub_le q.1 a x
    linarith
  have htri2 : d ≤ |q.1 - a| + |q.1 - x| := by
    have := abs_sub_le a q.1 x
    rw [abs_sub_comm a q.1] at this
    linarith
  have hε : 0 < ε := hd0.trans hdε
  refine ⟨by linarith, ?_⟩
  have hb : q.2 < δ * δ := h2.trans_le (mul_le_mul_of_nonneg_left h1.le hδ.le)
  have hdd : δ * δ ≤ (ε / 2) * (d / 2) := mul_le_mul hδ3 hδ2 hδ.le (by linarith)
  have hlow : d / 2 ≤ |q.1 - x| := by linarith
  nlinarith

/-- A bow-tie is a neighbourhood (in `nhdsFilter`) of each of its points. -/
theorem wings_mem_nhdsFilter {x ε : ℝ} {p : Butterfly} (hp : p ∈ wings x ε) :
    wings x ε ∈ nhdsFilter p := by
  by_cases h : p.toPlane.2 = 0
  · have hd0 := fst_ne_of_mem_wings hp
    have hdε := hp.1
    set d := |p.toPlane.1 - x|
    refine (hasBasis_nhdsFilter_axis h).mem_iff.2
      ⟨min (ε - d) (min (d / 2) (ε / 2)), lt_min (by linarith) (lt_min (by linarith)
        (by linarith)), fun q hq ↦ ?_⟩
    rcases hq with rfl | hq
    · exact hp
    · exact mem_planeWings_of_mem_planeWings hd0 hdε hq
  · simp only [nhdsFilter, h, ↓reduceIte]
    exact preimage_mem_comap ((isOpen_planeWings x ε).mem_nhds hp)

/-- The butterfly space: its topology is given by the neighbourhood filters `nhdsFilter`. -/
instance instTopologicalSpace : TopologicalSpace Butterfly := .mkOfNhds nhdsFilter

/-- The neighbourhood filters of the butterfly space are the filters `nhdsFilter`. -/
theorem nhds_eq (p : Butterfly) : 𝓝 p = nhdsFilter p := by
  refine nhds_mkOfNhds _ _ (fun a ↦ ?_) fun a s hs ↦ ?_
  · by_cases ha : a.toPlane.2 = 0
    · exact (hasBasis_nhdsFilter_axis ha).ge_iff.2 fun _ _ ↦ mem_insert _ _
    · simp only [nhdsFilter, ha, ↓reduceIte]
      exact pure_le_iff.2 fun s hs ↦ by
        obtain ⟨t, ht, hts⟩ := mem_comap.1 hs
        exact hts (show a.toPlane ∈ t from mem_of_mem_nhds ht)
  · by_cases ha : a.toPlane.2 = 0
    · obtain ⟨r, hr, hrs⟩ := (hasBasis_nhdsFilter_axis ha).mem_iff.1 hs
      refine mem_of_superset ((hasBasis_nhdsFilter_axis ha).mem_of_mem hr) fun y hy ↦ ?_
      rcases hy with rfl | hy
      · exact hs
      · exact mem_of_superset (wings_mem_nhdsFilter hy) fun z hz ↦ hrs (Or.inr hz)
    · have hpos : 0 < a.toPlane.2 := lt_of_le_of_ne a.snd_nonneg (Ne.symm ha)
      simp only [nhdsFilter, ha, ↓reduceIte] at hs ⊢
      obtain ⟨t, ht, hts⟩ := mem_comap.1 hs
      set V := interior t ∩ {q : ℝ × ℝ | 0 < q.2}
      have hV : IsOpen V := isOpen_interior.inter (isOpen_lt continuous_const continuous_snd)
      have haV : a.toPlane ∈ V := ⟨mem_interior_iff_mem_nhds.2 ht, hpos⟩
      filter_upwards [preimage_mem_comap (hV.mem_nhds haV)] with y hy
      exact mem_of_superset (preimage_mem_nhdsFilter hV (fun q hq ↦ hq.2) hy)
        fun z hz ↦ hts (show z.toPlane ∈ t from interior_subset hz.1)

/-- At a point off the `x`-axis the neighbourhoods are the Euclidean ones. -/
theorem nhds_of_ne_zero {p : Butterfly} (hp : p.toPlane.2 ≠ 0) :
    𝓝 p = comap toPlane (𝓝 p.toPlane) := by
  simp only [nhds_eq, nhdsFilter, hp, ↓reduceIte]

/-- At a point off the `x`-axis the neighbourhoods are the Euclidean ones. -/
theorem nhds_of_pos {p : Butterfly} (hp : 0 < p.toPlane.2) :
    𝓝 p = comap toPlane (𝓝 p.toPlane) :=
  nhds_of_ne_zero hp.ne'

/-- The neighbourhood basis at a point `(x, 0)` of the `x`-axis: the bow-ties
`{(x, 0)} ∪ wings x ε`, `ε > 0`. -/
theorem hasBasis_nhds_axisPt (x : ℝ) :
    (𝓝 (axisPt x)).HasBasis (fun ε : ℝ ↦ 0 < ε) fun ε ↦ insert (axisPt x) (wings x ε) := by
  rw [nhds_eq]
  simpa using hasBasis_nhdsFilter_axis (p := axisPt x) (by simp)

/-- The preimage of an open set of the plane contained in the open upper half-plane is open. -/
theorem isOpen_preimage_toPlane {V : Set (ℝ × ℝ)} (hV : IsOpen V) (hVpos : ∀ q ∈ V, 0 < q.2) :
    IsOpen (toPlane ⁻¹' V) :=
  isOpen_iff_mem_nhds.2 fun _ hp ↦ (nhds_eq _).symm ▸ preimage_mem_nhdsFilter hV hVpos hp

/-- Every bow-tie (without its centre) is open. -/
theorem isOpen_wings (x ε : ℝ) : IsOpen (wings x ε) :=
  isOpen_iff_mem_nhds.2 fun _ hp ↦ (nhds_eq _).symm ▸ wings_mem_nhdsFilter hp

/-- A bow-tie of positive size together with its centre is open. -/
theorem isOpen_insert_wings (x : ℝ) {ε : ℝ} (hε : 0 < ε) :
    IsOpen (insert (axisPt x) (wings x ε)) := by
  refine isOpen_iff_mem_nhds.2 fun p hp ↦ ?_
  rcases hp with rfl | hp
  · exact (hasBasis_nhds_axisPt x).mem_of_mem hε
  · exact mem_of_superset ((isOpen_wings x ε).mem_nhds hp) (subset_insert _ _)

/-- The map to the plane is continuous: the topology of the butterfly space is finer than the
Euclidean one. -/
theorem continuous_toPlane : Continuous toPlane := by
  refine continuous_iff_continuousAt.2 fun p ↦ ?_
  by_cases hp : p.toPlane.2 = 0
  · rw [eq_axisPt hp]
    refine ((hasBasis_nhds_axisPt _).tendsto_iff Metric.nhds_basis_ball).2 fun r hr ↦
      ⟨min r 1, lt_min hr one_pos, fun q hq ↦ ?_⟩
    rcases hq with rfl | ⟨h1, h2⟩
    · exact Metric.mem_ball_self hr
    · have h0 := q.snd_nonneg
      have hm1 : min r 1 ≤ r := min_le_left _ _
      have hm2 : min r 1 ≤ 1 := min_le_right _ _
      rw [Metric.mem_ball, toPlane_axisPt, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero,
        abs_of_nonneg h0]
      refine max_lt (by linarith) ?_
      have : min r 1 * |q.toPlane.1 - p.toPlane.1| ≤ 1 * |q.toPlane.1 - p.toPlane.1| :=
        mul_le_mul_of_nonneg_right hm2 (abs_nonneg _)
      linarith
  · rw [ContinuousAt, nhds_of_ne_zero hp]
    exact tendsto_comap

/-- The butterfly space is Hausdorff, since its topology is finer than the Euclidean one. -/
instance t2Space : T2Space Butterfly :=
  .of_injective_continuous toPlane_injective continuous_toPlane

/-- **The butterfly space is submetrizable**: its topology is finer than the topology induced by
the injective map to the Euclidean plane, which is metrizable. -/
instance submetrizableSpace : SubmetrizableSpace Butterfly := by
  refine ⟨⟨TopologicalSpace.induced toPlane inferInstance,
    continuous_iff_le_induced.1 continuous_toPlane, ?_⟩⟩
  exact @IsEmbedding.metrizableSpace Butterfly (ℝ × ℝ) (TopologicalSpace.induced toPlane
    inferInstance) _ _ toPlane (@IsEmbedding.mk Butterfly (ℝ × ℝ) (TopologicalSpace.induced toPlane
      inferInstance) _ toPlane (@IsInducing.induced Butterfly (ℝ × ℝ) _ toPlane) toPlane_injective)

/-- `ofPlane` is continuous at every point of the open upper half-plane. -/
theorem continuousAt_ofPlane {q : ℝ × ℝ} (hq : 0 < q.2) : ContinuousAt ofPlane q := by
  have h : (ofPlane q).toPlane.2 ≠ 0 := by rw [toPlane_ofPlane hq.le]; exact hq.ne'
  rw [ContinuousAt, nhds_of_ne_zero h, tendsto_comap_iff, toPlane_ofPlane hq.le]
  have hc : Continuous fun q : ℝ × ℝ ↦ (q.1, max q.2 0) := by fun_prop
  simpa [Function.comp_def, toPlane, ofPlane, max_eq_left hq.le] using hc.tendsto q

/-- `ofPlane` is continuous on the open upper half-plane. -/
theorem continuousOn_ofPlane {V : Set (ℝ × ℝ)} (hV : ∀ q ∈ V, 0 < q.2) : ContinuousOn ofPlane V :=
  fun q hq ↦ (continuousAt_ofPlane (hV q hq)).continuousWithinAt

/-- **The `x`-axis carries the Euclidean topology**: the map `x ↦ (x, 0)` is continuous, since a
bow-tie at `(x, 0)` contains the points `(a, 0)` with `|a - x| < ε`. -/
theorem continuous_axisPt : Continuous axisPt := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  refine ((hasBasis_nhds_axisPt x).tendsto_right_iff).2 fun ε hε ↦ ?_
  filter_upwards [Metric.ball_mem_nhds x hε] with a ha
  rcases eq_or_ne a x with rfl | hax
  · exact mem_insert _ _
  · refine Or.inr ⟨?_, ?_⟩
    · simpa [Real.dist_eq] using ha
    · simpa using mul_pos hε (abs_pos.2 (sub_ne_zero.2 hax))

/-! ### The open upper half-plane -/

/-- The inclusion of the open upper half-plane `{q : ℝ × ℝ | 0 < q.2}`, with its Euclidean
topology, into the butterfly space. -/
def ofUpper (q : {q : ℝ × ℝ // 0 < q.2}) : Butterfly := ofPlane q.val

/-- The inclusion of the open upper half-plane lies over the identity. -/
@[simp]
theorem toPlane_ofUpper (q : {q : ℝ × ℝ // 0 < q.2}) : toPlane (ofUpper q) = q.val :=
  toPlane_ofPlane q.property.le

/-- The inclusion of the open upper half-plane is continuous. -/
theorem continuous_ofUpper : Continuous ofUpper :=
  continuous_iff_continuousAt.2 fun q ↦
    (continuousAt_ofPlane q.property).comp continuous_subtypeVal.continuousAt

/-- Every point is on the `x`-axis or in the open upper half-plane. -/
theorem range_axisPt_union_range_ofUpper : range axisPt ∪ range ofUpper = univ := by
  refine eq_univ_of_forall fun p ↦ ?_
  by_cases hp : p.toPlane.2 = 0
  · exact Or.inl ⟨_, (eq_axisPt hp).symm⟩
  · exact Or.inr ⟨⟨p.toPlane, lt_of_le_of_ne p.snd_nonneg (Ne.symm hp)⟩, by simp [ofUpper]⟩

/-- The point `(x + ε / 2, ε ^ 2 / 4)` of the open upper half-plane lies in the bow-tie of size
`ε` at `(x, 0)`. -/
theorem ofPlane_mem_wings (x : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ofPlane (x + ε / 2, ε ^ 2 / 4) ∈ wings x ε := by
  have h0 : (0 : ℝ) ≤ (x + ε / 2, ε ^ 2 / 4).2 := by positivity
  simp only [wings, mem_ofPred_eq, toPlane_ofPlane h0, add_sub_cancel_left,
    abs_of_pos (half_pos hε)]
  constructor <;> nlinarith

/-- The open upper half-plane is dense. -/
theorem denseRange_ofUpper : DenseRange ofUpper := by
  refine fun p ↦ ?_
  by_cases hp : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt hp⟩
    refine (mem_closure_iff_nhds_basis' (hasBasis_nhds_axisPt x)).2 fun ε hε ↦ ?_
    have hpos : (0 : ℝ) < (x + ε / 2, ε ^ 2 / 4).2 := by positivity
    exact ⟨_, Or.inr (ofPlane_mem_wings x hε), ⟨⟨_, hpos⟩, rfl⟩⟩
  · exact subset_closure ⟨⟨p.toPlane, lt_of_le_of_ne p.snd_nonneg (Ne.symm hp)⟩, by
      simp [ofUpper]⟩

/-- **The open upper half-plane is an open Euclidean subspace**: the inclusion of the open upper
half-plane, with its Euclidean topology, is an open embedding. -/
theorem isOpenEmbedding_ofUpper : IsOpenEmbedding ofUpper := by
  refine .of_continuous_injective_isOpenMap continuous_ofUpper ?_ ?_
  · intro a b h
    exact Subtype.ext (by simpa using congrArg toPlane h)
  · intro U hU
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    convert isOpen_preimage_toPlane (hV.inter (isOpen_lt continuous_const continuous_snd))
      fun q hq ↦ hq.2 using 1
    ext p
    constructor
    · rintro ⟨q, hq, rfl⟩
      exact ⟨by simpa using hq, by simp⟩
    · rintro ⟨h1, h2⟩
      exact ⟨⟨p.toPlane, h2⟩, h1, by simp [ofUpper]⟩

/-- **The `x`-axis is a closed copy of the real line**: the map `x ↦ (x, 0)` is a closed
embedding, with the first coordinate as a continuous left inverse. -/
theorem isClosedEmbedding_axisPt : IsClosedEmbedding axisPt :=
  Function.LeftInverse.isClosedEmbedding (f := fun p : Butterfly ↦ p.toPlane.1)
    (fun x ↦ by simp) (continuous_fst.comp continuous_toPlane) continuous_axisPt

/-! ### Countability properties -/

/-- **The butterfly space is separable**: the open upper half-plane is dense, and separable. -/
instance separableSpace : SeparableSpace Butterfly :=
  denseRange_ofUpper.separableSpace continuous_ofUpper

/-- **The butterfly space is first countable**: the bow-ties of size `1 / (n + 1)` form a
neighbourhood basis at a point of the `x`-axis. -/
instance firstCountableTopology : FirstCountableTopology Butterfly := by
  refine ⟨fun p ↦ ?_⟩
  by_cases hp : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt hp⟩
    refine ((hasBasis_nhds_axisPt x).to_hasBasis (p' := fun _ : ℕ ↦ True)
      (s' := fun n ↦ insert (axisPt x) (wings x (1 / (n + 1)))) ?_ ?_).isCountablyGenerated
    · intro r hr
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      exact ⟨n, trivial, insert_subset_insert (wings_mono hn.le)⟩
    · exact fun n _ ↦ ⟨1 / (n + 1), Nat.one_div_pos_of_nat, subset_rfl⟩
  · rw [nhds_of_ne_zero hp]
    infer_instance

/-- **The butterfly space is hereditarily Lindelöf**: every subset is the union of its part on the
`x`-axis and its part in the open upper half-plane, each the image under a continuous map of a
subset of a second countable space, hence Lindelöf. -/
instance hereditarilyLindelofSpace : HereditarilyLindelofSpace Butterfly := by
  refine ⟨fun s _ ↦ ?_⟩
  have h1 : IsLindelof (axisPt '' (axisPt ⁻¹' s)) :=
    (HereditarilyLindelofSpace.isLindelof _).image continuous_axisPt
  have h2 : IsLindelof (ofUpper '' (ofUpper ⁻¹' s)) :=
    (HereditarilyLindelofSpace.isLindelof _).image continuous_ofUpper
  convert h1.union h2 using 1
  rw [image_preimage_eq_inter_range, image_preimage_eq_inter_range, ← inter_union_distrib_left,
    range_axisPt_union_range_ofUpper, inter_univ]

/-- **The butterfly space is σ-compact**: it is the union of the `x`-axis, a continuous image of
the real line, and the open upper half-plane, a locally compact second countable space. -/
instance sigmaCompactSpace : SigmaCompactSpace Butterfly := by
  have : LocallyCompactSpace {q : ℝ × ℝ // 0 < q.2} :=
    (isOpen_lt continuous_const continuous_snd : IsOpen {q : ℝ × ℝ | 0 < q.2}).locallyCompactSpace
  have h1 := isSigmaCompact_range continuous_axisPt
  have h2 := isSigmaCompact_range continuous_ofUpper
  rw [← isSigmaCompact_univ_iff, ← range_axisPt_union_range_ofUpper, union_eq_iUnion]
  exact isSigmaCompact_iUnion _ fun b ↦ by cases b <;> assumption

/-! ### Regularity -/

/-- The bow-tie of size `ε / 2` at `(x, 0)`, with its centre, lies in the closed set of points
`(a, b)` with `|a - x| ≤ ε / 2` and `b ≤ (ε / 2) |a - x|`, which in turn lies in the bow-tie of
size `ε` with its centre. -/
theorem closedBowTie_subset (x : ℝ) {ε : ℝ} (hε : 0 < ε) :
    toPlane ⁻¹' {q : ℝ × ℝ | |q.1 - x| ≤ ε / 2 ∧ q.2 ≤ ε / 2 * |q.1 - x|} ⊆
      insert (axisPt x) (wings x ε) := by
  intro p ⟨h1, h2⟩
  have h0 := p.snd_nonneg
  rcases (abs_nonneg (p.toPlane.1 - x)).eq_or_lt with h | h
  · left
    have hx : p.toPlane.1 = x := sub_eq_zero.1 (abs_eq_zero.1 h.symm)
    rw [← h, mul_zero] at h2
    exact toPlane_injective (Prod.ext (by simp [hx]) (by simp; linarith))
  · exact Or.inr ⟨by linarith, by nlinarith⟩

/-- **The butterfly space is regular**: every bow-tie contains a smaller bow-tie together with its
Euclidean closure, and at a point off the `x`-axis the Euclidean closed balls are closed
neighbourhoods. -/
instance regularSpace : RegularSpace Butterfly := by
  refine .of_exists_mem_nhds_isClosed_subset fun p s hs ↦ ?_
  by_cases hp : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt hp⟩
    obtain ⟨ε, hε, hεs⟩ := (hasBasis_nhds_axisPt x).mem_iff.1 hs
    refine ⟨_, ?_, IsClosed.preimage continuous_toPlane ?_,
      (closedBowTie_subset x hε).trans hεs⟩
    · refine mem_of_superset ((hasBasis_nhds_axisPt x).mem_of_mem (half_pos hε)) ?_
      rintro q (rfl | ⟨h1, h2⟩)
      · simpa using (half_pos hε).le
      · exact ⟨h1.le, h2.le⟩
    · exact (isClosed_le (continuous_fst.sub continuous_const).abs continuous_const).inter
        (isClosed_le continuous_snd
          (continuous_const.mul (continuous_fst.sub continuous_const).abs))
  · have hs' : s ∈ comap toPlane (𝓝 p.toPlane) := nhds_of_ne_zero hp ▸ hs
    obtain ⟨t, ht, hts⟩ := mem_comap.1 hs'
    obtain ⟨r, hr, hrt⟩ := Metric.nhds_basis_closedBall.mem_iff.1 ht
    refine ⟨toPlane ⁻¹' Metric.closedBall p.toPlane r, ?_,
      Metric.isClosed_closedBall.preimage continuous_toPlane, fun q hq ↦ hts (hrt hq)⟩
    rw [nhds_of_ne_zero hp]
    exact preimage_mem_comap (Metric.closedBall_mem_nhds _ hr)

/-! ### Path connectedness -/

/-- The parabolic arc from `(x, 0)` towards `(a, b)`: `t ↦ (x + t (a - x), t ^ 2 b)`. For
`0 ≤ t ≤ 1` and `b > 0` it runs below the segment from `(x, 0)` to `(a, b)` and is tangent to the
`x`-axis at `(x, 0)`, so it enters every bow-tie there. -/
def arc (x a b t : ℝ) : Butterfly := ofPlane (x + t * (a - x), t ^ 2 * b)

/-- The arc starts at `(x, 0)`. -/
theorem arc_zero (x a b : ℝ) : arc x a b 0 = axisPt x := by simp [arc, axisPt]

/-- The arc ends at `(a, b)`. -/
theorem arc_one (x : ℝ) (p : Butterfly) : arc x p.toPlane.1 p.toPlane.2 1 = p := by
  simp [arc]

/-- The arc is continuous when it lies on the `x`-axis (`b = 0`) or leaves `(x, 0)` obliquely
(`a ≠ x`). -/
theorem continuous_arc {x a b : ℝ} (hb : 0 ≤ b) (hab : b = 0 ∨ a ≠ x) :
    Continuous (arc x a b) := by
  rcases hab with rfl | hax
  · have : arc x a 0 = fun t ↦ axisPt (x + t * (a - x)) := by
      ext t
      simp [arc, axisPt]
    rw [this]
    exact continuous_axisPt.comp (by fun_prop)
  rcases hb.eq_or_lt with rfl | hb
  · have : arc x a 0 = fun t ↦ axisPt (x + t * (a - x)) := by
      ext t
      simp [arc, axisPt]
    rw [this]
    exact continuous_axisPt.comp (by fun_prop)
  refine continuous_iff_continuousAt.2 fun t ↦ ?_
  rcases eq_or_ne t 0 with rfl | ht
  · rw [ContinuousAt, arc_zero]
    refine ((hasBasis_nhds_axisPt x).tendsto_right_iff).2 fun ε hε ↦ ?_
    set d := |a - x|
    have hd : 0 < d := abs_pos.2 (sub_ne_zero.2 hax)
    filter_upwards [Metric.ball_mem_nhds (0 : ℝ) (lt_min (div_pos hε hd)
      (div_pos (mul_pos hε hd) hb))] with s hs
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, lt_min_iff, lt_div_iff₀ hd,
      lt_div_iff₀ hb] at hs
    rcases eq_or_ne s 0 with rfl | hs0
    · exact Or.inl (arc_zero x a b)
    · right
      have hsp : 0 < |s| := abs_pos.2 hs0
      have h0 : (0 : ℝ) ≤ (x + s * (a - x), s ^ 2 * b).2 := by positivity
      simp only [arc, wings, mem_ofPred_eq, toPlane_ofPlane h0, add_sub_cancel_left, abs_mul]
      refine ⟨hs.1, ?_⟩
      rw [← sq_abs s]
      nlinarith
  · have hpos : (0 : ℝ) < (x + t * (a - x), t ^ 2 * b).2 := by
      have := pow_pos (abs_pos.2 ht) 2
      rw [sq_abs] at this
      exact mul_pos this hb
    exact ContinuousAt.comp (g := ofPlane) (f := fun s : ℝ ↦ (x + s * (a - x), s ^ 2 * b))
      (continuousAt_ofPlane hpos) (by fun_prop)

/-- The arc from the centre of a bow-tie to a point of it stays in the bow-tie for
`0 ≤ t ≤ 1`. -/
theorem arc_mem {x ε : ℝ} {p : Butterfly} (hp : p ∈ insert (axisPt x) (wings x ε)) {t : ℝ}
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    arc x p.toPlane.1 p.toPlane.2 t ∈ insert (axisPt x) (wings x ε) := by
  rcases hp with rfl | hp
  · left
    rw [toPlane_axisPt]
    simp [arc, axisPt]
  rcases ht0.eq_or_lt with rfl | ht
  · exact Or.inl (arc_zero _ _ _)
  right
  have hd := fst_ne_of_mem_wings hp
  obtain ⟨h1, h2⟩ := hp
  have hb := p.snd_nonneg
  have h0 : (0 : ℝ) ≤ (x + t * (p.toPlane.1 - x), t ^ 2 * p.toPlane.2).2 := by positivity
  simp only [arc, wings, mem_ofPred_eq, toPlane_ofPlane h0, add_sub_cancel_left, abs_mul,
    abs_of_pos ht]
  constructor
  · nlinarith
  · have : t * p.toPlane.2 ≤ p.toPlane.2 := by nlinarith
    nlinarith

/-- A bow-tie of positive size together with its centre is path connected: the parabolic arcs
join its centre to each of its points. -/
theorem isPathConnected_insert_wings (x ε : ℝ) :
    IsPathConnected (insert (axisPt x) (wings x ε)) := by
  refine ⟨axisPt x, mem_insert _ _, fun {p} hp ↦ ?_⟩
  have hab : p.toPlane.2 = 0 ∨ p.toPlane.1 ≠ x := by
    rcases hp with rfl | hp
    · simp
    · exact Or.inr fun h ↦ (fst_ne_of_mem_wings hp).ne' (by simp [h])
  let γ : Path (axisPt x) p :=
    { toFun := fun t ↦ arc x p.toPlane.1 p.toPlane.2 t
      continuous_toFun := (continuous_arc p.snd_nonneg hab).comp continuous_subtypeVal
      source' := arc_zero _ _ _
      target' := arc_one x p }
  exact ⟨γ, fun t ↦ arc_mem hp (unitInterval.nonneg t) (unitInterval.le_one t)⟩

/-- The open upper half-plane is path connected. -/
theorem isPathConnected_upper : IsPathConnected (ofPlane '' {q : ℝ × ℝ | 0 < q.2}) := by
  have hconv : Convex ℝ {q : ℝ × ℝ | 0 < q.2} := by
    intro a ha b hb s t hs ht hst
    simp only [mem_ofPred_eq, Prod.snd_add, Prod.smul_snd, smul_eq_mul] at ha hb ⊢
    rcases hs.eq_or_lt with rfl | hs
    · simp only [zero_add] at hst
      simp [hst, hb]
    · positivity
  exact (hconv.isPathConnected ⟨(0, 1), by simp⟩).image' (continuousOn_ofPlane fun _ h ↦ h)

/-- **The butterfly space is path connected.** -/
instance pathPreconnectedSpace : PathPreconnectedSpace Butterfly := by
  have key : ∀ p : Butterfly, Joined p (ofPlane (0, 1)) := by
    have h01 : ofPlane (0, 1) ∈ ofPlane '' {q : ℝ × ℝ | 0 < q.2} := ⟨(0, 1), by simp, rfl⟩
    have hup : ∀ q : ℝ × ℝ, 0 < q.2 → Joined (ofPlane q) (ofPlane (0, 1)) := fun q hq ↦
      (isPathConnected_upper.joinedIn _ ⟨q, hq, rfl⟩ _ h01).joined
    intro p
    by_cases hp : p.toPlane.2 = 0
    · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt hp⟩
      have hmem : ofPlane (x + 1, 1) ∈ wings x 2 := by
        simp only [wings, mem_ofPred_eq, toPlane_ofPlane (show (0 : ℝ) ≤ (x + 1, 1).2 by simp),
          add_sub_cancel_left, abs_one]
        norm_num
      exact ((isPathConnected_insert_wings x 2).joinedIn _ (mem_insert _ _) _
        (mem_insert_of_mem _ hmem)).joined.trans (hup (x + 1, 1) one_pos)
    · rw [← ofPlane_toPlane p]
      exact hup _ (lt_of_le_of_ne p.snd_nonneg (Ne.symm hp))
  exact ⟨fun p q ↦ (key p).trans (key q).symm⟩

/-- **The butterfly space is locally path connected**: the bow-ties with their centres at a point
of the `x`-axis, and small Euclidean balls elsewhere, are path connected. -/
instance locallyPathConnectedSpace : LocallyPathConnectedSpace Butterfly := by
  refine ⟨fun p ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨t, ⟨ht, _⟩, hts⟩ ↦ mem_of_superset ht hts⟩⟩⟩
  by_cases hp : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt hp⟩
    obtain ⟨r, hr, hrs⟩ := (hasBasis_nhds_axisPt x).mem_iff.1 hs
    exact ⟨_, ⟨(hasBasis_nhds_axisPt x).mem_of_mem hr, isPathConnected_insert_wings x r⟩, hrs⟩
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm hp)
    have hs' : s ∈ comap toPlane (𝓝 p.toPlane) := nhds_of_ne_zero hp ▸ hs
    obtain ⟨t, ht, hts⟩ := mem_comap.1 hs'
    obtain ⟨ε, hε, hεt⟩ := Metric.mem_nhds_iff.1 ht
    set δ := min ε p.toPlane.2
    have hδ : 0 < δ := lt_min hε hpos
    have hBpos : ∀ q ∈ Metric.ball p.toPlane δ, 0 < q.2 := fun q hq ↦ by
      rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hq
      have := abs_sub_lt_iff.1 ((le_max_right _ _).trans_lt hq)
      linarith [min_le_right ε p.toPlane.2]
    refine ⟨ofPlane '' Metric.ball p.toPlane δ, ⟨?_, ?_⟩, ?_⟩
    · rw [nhds_of_ne_zero hp]
      exact mem_of_superset (preimage_mem_comap (Metric.ball_mem_nhds _ hδ))
        fun z hz ↦ ⟨z.toPlane, hz, ofPlane_toPlane z⟩
    · exact ((convex_ball _ _).isPathConnected ⟨_, Metric.mem_ball_self hδ⟩).image'
        (continuousOn_ofPlane hBpos)
    · rintro _ ⟨q, hq, rfl⟩
      refine hts (show toPlane (ofPlane q) ∈ t from ?_)
      rw [toPlane_ofPlane (hBpos q hq).le]
      exact hεt (Metric.ball_subset_ball (min_le_left _ _) hq)

/-! ### The Baire property -/

/-- The closed upper half-plane, with its Euclidean topology, is a Baire space: it is a closed
subset of the complete metric space `ℝ × ℝ`. -/
theorem baireSpace_closedHalfPlane : BaireSpace {q : ℝ × ℝ // 0 ≤ q.2} := by
  have : CompleteSpace {q : ℝ × ℝ // 0 ≤ q.2} :=
    (isClosed_le continuous_const continuous_snd : IsClosed {q : ℝ × ℝ | 0 ≤ q.2}).completeSpace_coe
  infer_instance

/-- **The butterfly space is a Baire space**: the identity onto the closed upper half-plane with
its Euclidean topology is continuous, and every nonempty open set contains a nonempty Euclidean
open set. -/
theorem baireSpace : BaireSpace Butterfly := by
  have := baireSpace_closedHalfPlane
  refine baireSpace_of_continuous_of_surjective
    (f := fun p : Butterfly ↦ (⟨p.toPlane, p.snd_nonneg⟩ : {q : ℝ × ℝ // 0 ≤ q.2}))
    (continuous_toPlane.subtype_mk _) (fun q ↦ ⟨show Butterfly from q, rfl⟩) fun U hU hne ↦ ?_
  obtain ⟨v, hvU, hv⟩ : ∃ v ∈ U, 0 < v.toPlane.2 := by
    obtain ⟨u, hu⟩ := hne
    by_cases h : u.toPlane.2 = 0
    · obtain ⟨x, rfl⟩ : ∃ x, u = axisPt x := ⟨_, eq_axisPt h⟩
      obtain ⟨r, hr, hrU⟩ := (hasBasis_nhds_axisPt x).mem_iff.1 (hU.mem_nhds hu)
      refine ⟨_, hrU (Or.inr (ofPlane_mem_wings x hr)), ?_⟩
      rw [toPlane_ofPlane (show (0 : ℝ) ≤ (x + r / 2, r ^ 2 / 4).2 by positivity)]
      positivity
    · exact ⟨u, hu, lt_of_le_of_ne u.snd_nonneg (Ne.symm h)⟩
  have hU' : U ∈ comap toPlane (𝓝 v.toPlane) := nhds_of_pos hv ▸ hU.mem_nhds hvU
  obtain ⟨t, ht, hts⟩ := mem_comap.1 hU'
  refine ⟨Subtype.val ⁻¹' interior t, isOpen_interior.preimage continuous_subtypeVal,
    ⟨⟨v.toPlane, v.snd_nonneg⟩, mem_interior_iff_mem_nhds.2 ht⟩, fun p hp ↦ hts ?_⟩
  exact interior_subset (s := t) hp

/-! ### Negative properties -/

/-- **The butterfly space is not second countable.** Choose, for each real `x`, a member of a
countable base containing `(x, 0)` and contained in the bow-tie of size `1` at `(x, 0)`. Some
member `B` is chosen for uncountably many `x`, and some such `x` is a limit from the right of the
others. `B` contains a bow-tie of some size `δ` at `(x, 0)`; for a chosen `y` with
`x < y < x + δ` it then contains the points just above `(y, 0)`, which no bow-tie at `(y, 0)`
contains. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology Butterfly := by
  intro h
  have hB := isBasis_countableBasis Butterfly
  have hBc := countable_countableBasis Butterfly
  have hex : ∀ x : ℝ, ∃ b ∈ countableBasis Butterfly, axisPt x ∈ b ∧ b ⊆ insert (axisPt x)
      (wings x 1) := fun x ↦
    hB.exists_subset_of_mem_open (mem_insert _ _) (isOpen_insert_wings x one_pos)
  choose B hBmem hxB hBsub using hex
  obtain ⟨b, hb⟩ : ∃ b, ¬(B ⁻¹' {b}).Countable := by
    by_contra! hc
    have : (univ : Set ℝ) ⊆ ⋃ b ∈ countableBasis Butterfly, B ⁻¹' {b} := fun x _ ↦
      mem_biUnion (hBmem x) rfl
    exact not_countable_univ ((hBc.biUnion fun b _ ↦ hc b).mono this)
  set S := B ⁻¹' {b}
  obtain ⟨x, hxS, hx⟩ : ∃ x ∈ S, 𝓝[S ∩ Ioi x] x ≠ ⊥ := by
    by_contra! hc
    have hcount : {x ∈ S | 𝓝[S ∩ Ioi x] x = ⊥}.Countable :=
      countable_setOfPred_isolated_right_within
    refine hb (hcount.mono ?_)
    intro y hy
    exact ⟨hy, hc y hy⟩
  have hBx : B x = b := hxS
  obtain ⟨δ, hδ, hδb⟩ := (hasBasis_nhds_axisPt x).mem_iff.1
    ((hB.isOpen (hBmem x)).mem_nhds (hxB x))
  have : (𝓝[S ∩ Ioi x] x).NeBot := ⟨hx⟩
  obtain ⟨y, hy⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin (S ∩ Ioi x)
    (Iio_mem_nhds (show x < x + δ by linarith)))
  have hyS : y ∈ S := hy.1.1
  have hxy : x < y := hy.1.2
  replace hy : y < x + δ := hy.2
  have hBy : B y = b := hyS
  have hxy' : 0 < y - x := sub_pos.2 hxy
  have hprod : 0 < δ * (y - x) := mul_pos hδ hxy'
  set t := δ * (y - x) / 2 with ht_def
  have ht : 0 < t := by positivity
  have htlt : t < δ * (y - x) := by linarith
  have h0 : (0 : ℝ) ≤ (y, t).2 := ht.le
  have hmem : ofPlane (y, t) ∈ B y := by
    rw [hBy, ← hBx]
    refine hδb (Or.inr ?_)
    simp only [wings, mem_ofPred_eq, toPlane_ofPlane h0, abs_of_pos hxy']
    exact ⟨by linarith, htlt⟩
  rcases hBsub y hmem with h | ⟨-, h⟩
  · have := congrArg (fun p ↦ p.toPlane.2) h
    simp only [toPlane_ofPlane h0, toPlane_axisPt] at this
    linarith
  · simp only [toPlane_ofPlane h0, sub_self, abs_zero, mul_zero] at h
    linarith

/-- The vertical half-line `{(c, y) | y > 0}` is closed: a bow-tie at `(c, 0)` contains no point
directly above `(c, 0)`, a small bow-tie at another point of the `x`-axis misses the line
`{(c, y)}`, and off the `x`-axis the topology is Euclidean. -/
theorem isClosed_verticalRay (c : ℝ) :
    IsClosed {p : Butterfly | p.toPlane.1 = c ∧ 0 < p.toPlane.2} := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun p hp ↦ ?_)
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    have key : ∀ ε, 0 < ε → (x = c ∨ ε ≤ |c - x|) →
        insert (axisPt x) (wings x ε) ⊆ {p : Butterfly | p.toPlane.1 = c ∧ 0 < p.toPlane.2}ᶜ := by
      rintro ε - hε q (rfl | ⟨h1, h2⟩) ⟨hq1, hq2⟩
      · simp at hq2
      · rw [hq1] at h1 h2
        rcases hε with rfl | hε
        · simp only [sub_self, abs_zero, mul_zero] at h2
          linarith
        · linarith
    rcases eq_or_ne x c with rfl | hxc
    · exact mem_of_superset ((hasBasis_nhds_axisPt x).mem_of_mem one_pos) (key 1 one_pos
        (Or.inl rfl))
    · have hd : 0 < |c - x| := abs_pos.2 (sub_ne_zero.2 (Ne.symm hxc))
      exact mem_of_superset ((hasBasis_nhds_axisPt x).mem_of_mem hd) (key _ hd (Or.inr le_rfl))
  · have hc : p.toPlane.1 ≠ c := fun h1 ↦
      hp ⟨h1, lt_of_le_of_ne p.snd_nonneg (Ne.symm h)⟩
    rw [nhds_of_ne_zero h]
    refine mem_of_superset (preimage_mem_comap
      ((isOpen_ne_fun continuous_fst continuous_const).mem_nhds (show p.toPlane.1 ≠ c from hc)))
      fun q hq ⟨hq1, _⟩ ↦ hq hq1

/-- **The butterfly space is not weakly locally compact**: no point of the `x`-axis has a compact
neighbourhood. If `K` were one at `(x, 0)`, containing the bow-tie of size `ε`, then its
intersection with the closed vertical half-line above `(x + ε / 2, 0)` would be compact, hence
its image compact and closed in the Euclidean plane; but that image contains the points
`(x + ε / 2, t)`, `0 < t < ε ^ 2 / 2`, which converge to `(x + ε / 2, 0)`. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Butterfly := by
  intro h
  obtain ⟨K, hK, hKn⟩ := h.exists_compact_mem_nhds (axisPt 0)
  obtain ⟨ε, hε, hεK⟩ := (hasBasis_nhds_axisPt 0).mem_iff.1 hKn
  set c := ε / 2
  set L := {p : Butterfly | p.toPlane.1 = c ∧ 0 < p.toPlane.2}
  have hcl : IsClosed (toPlane '' (K ∩ L)) :=
    ((hK.inter_right (isClosed_verticalRay c)).image continuous_toPlane).isClosed
  have hmem : (c, (0 : ℝ)) ∈ closure (toPlane '' (K ∩ L)) := by
    refine Metric.mem_closure_iff.2 fun r hr ↦ ?_
    set t := min (r / 2) (ε ^ 2 / 4)
    have ht : 0 < t := lt_min (half_pos hr) (by positivity)
    have htr : t ≤ r / 2 := min_le_left _ _
    have htε : t ≤ ε ^ 2 / 4 := min_le_right _ _
    have h0 : (0 : ℝ) ≤ (c, t).2 := ht.le
    refine ⟨(c, t), ⟨ofPlane (c, t), ⟨hεK (Or.inr ?_), ?_⟩, toPlane_ofPlane h0⟩, ?_⟩
    · simp only [wings, mem_ofPred_eq, toPlane_ofPlane h0, sub_zero, c,
        abs_of_pos (half_pos hε)]
      constructor <;> nlinarith
    · change (ofPlane (c, t)).toPlane.1 = c ∧ 0 < (ofPlane (c, t)).toPlane.2
      rw [toPlane_ofPlane h0]
      exact ⟨rfl, ht⟩
    · rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [sub_self, abs_zero, zero_sub, abs_neg, abs_of_pos ht]
      exact max_lt hr (by linarith)
  rw [hcl.closure_eq] at hmem
  obtain ⟨p, ⟨-, -, hpL⟩, hp⟩ := hmem
  rw [hp] at hpL
  exact lt_irrefl _ hpL

end Butterfly

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CocompactRat
section _Consolidated_005

/-!
# A homogeneous compact space that is not core-compact

The space `TopologyByExample.CocompactRat`.

Topologise the rationals by declaring open the empty set and the complements of the sets that are
compact for the usual topology of `ℚ`. Every open set is open for the usual topology.

* Translations preserve usual compactness, so they are homeomorphisms and the space is
  homogeneous.
* The space is compact: an open cover has a nonempty member whose complement is usually compact,
  and that complement is covered by finitely many of the (usually open) members.
* It is not core-compact. Take `U = ℚ \ {0}` and `1 ∈ V ⊆ U` open. The complement of `V` is
  usually compact, hence has empty usual interior, so `V` contains a sequence `vₘ → 0`. The open
  sets `Wₙ = ℚ \ ({0} ∪ {vₘ : m ≥ n})` cover `U`, but finitely many of them miss some `vₘ ∈ V`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The rationals, to be given the topology whose nonempty open sets are the complements of the
usually compact sets. -/
def CocompactRat : Type := ℚ

namespace CocompactRat

/-- A rational number as a point of `CocompactRat`. -/
def ofRat : ℚ → CocompactRat := id

/-- A point of `CocompactRat` as a rational number. -/
def toRat : CocompactRat → ℚ := id

/-- Nonempty open sets are complements of sets compact in the usual topology of `ℚ`. -/
instance instTopologicalSpace : TopologicalSpace CocompactRat where
  IsOpen U := U = ∅ ∨ IsCompact (ofRat ⁻¹' U)ᶜ
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter V)
    rcases hV with rfl | hV
    · exact Or.inl (inter_empty U)
    exact Or.inr (by rw [preimage_inter, compl_inter]; exact hU.union hV)
  isOpen_sUnion S hS := by
    by_cases h : ∀ U ∈ S, U = ∅
    · exact Or.inl (sUnion_eq_empty.mpr h)
    push Not at h
    obtain ⟨U, hUS, hne⟩ := h
    have hU : IsCompact (ofRat ⁻¹' U)ᶜ := (hS U hUS).resolve_left hne.ne_empty
    refine Or.inr (hU.of_isClosed_subset ?_
      (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hUS))))
    rw [preimage_sUnion, compl_iUnion₂]
    refine isClosed_biInter fun W hW ↦ ?_
    rcases hS W hW with rfl | hW
    · simp
    · exact hW.isClosed

/-- Open sets of `CocompactRat` are open in the usual topology of `ℚ`. -/
theorem isOpen_rat {U : Set CocompactRat} (hU : IsOpen U) : IsOpen (ofRat ⁻¹' U) := by
  rcases hU with rfl | hU
  · simp
  · simpa using hU.isClosed.isOpen_compl

/-- A homeomorphism of `ℚ` is continuous for the cocompact-complement topology. -/
theorem continuous_of_homeomorph (e : ℚ ≃ₜ ℚ) : Continuous (ofRat ∘ e ∘ toRat) := by
  refine continuous_def.mpr fun U hU ↦ ?_
  rcases hU with rfl | hU
  · exact Or.inl preimage_empty
  · refine Or.inr ?_
    change IsCompact (e ⁻¹' (ofRat ⁻¹' U))ᶜ
    rw [← preimage_compl]
    exact e.isCompact_preimage.mpr hU

/-- A homeomorphism of `ℚ` as a homeomorphism of `CocompactRat`. -/
def lift (e : ℚ ≃ₜ ℚ) : CocompactRat ≃ₜ CocompactRat where
  toFun := ofRat ∘ e ∘ toRat
  invFun := ofRat ∘ e.symm ∘ toRat
  left_inv x := e.symm_apply_apply (toRat x)
  right_inv x := e.apply_symm_apply (toRat x)
  continuous_toFun := continuous_of_homeomorph e
  continuous_invFun := continuous_of_homeomorph e.symm

theorem homogeneousSpace : TopologyByExample.HomogeneousSpace CocompactRat :=
  ⟨fun x y ↦ ⟨lift (Homeomorph.addRight (toRat y - toRat x)), by
    change ofRat (toRat x + (toRat y - toRat x)) = y
    rw [add_sub_cancel]
    rfl⟩⟩

instance : CompactSpace CocompactRat := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ (ofRat 0)))
  have hK : IsCompact (ofRat ⁻¹' U i₀)ᶜ := (hU i₀).resolve_left (Set.nonempty_of_mem hi₀).ne_empty
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun i ↦ ofRat ⁻¹' U i)
    (fun i ↦ isOpen_rat (hU i)) (fun x _ ↦ by simpa using hcov (mem_univ (ofRat x)))
  refine ⟨insert i₀ t, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U i₀
  · exact mem_biUnion (Finset.mem_insert_self _ _) hx
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht (show toRat x ∈ (ofRat ⁻¹' U i₀)ᶜ from hx))
    exact mem_biUnion (Finset.mem_insert_of_mem hi) hxi

theorem not_coreCompactSpace : ¬ TopologyByExample.CoreCompactSpace CocompactRat := by
  intro hcc
  let U : Set CocompactRat := toRat ⁻¹' {(0 : ℚ)}ᶜ
  have hUo : IsOpen U := Or.inr (by
    change IsCompact ({(0 : ℚ)}ᶜ)ᶜ
    rw [compl_compl]
    exact isCompact_singleton)
  obtain ⟨V, hVo, h1V, hVU, hway⟩ := hcc.exists_wayBelowOpen U hUo (ofRat 1)
    (show (1 : ℚ) ∈ ({(0 : ℚ)}ᶜ : Set ℚ) by simp)
  have hK : IsCompact (ofRat ⁻¹' V)ᶜ := hVo.resolve_left (Set.nonempty_of_mem h1V).ne_empty
  have hd : Dense (ofRat ⁻¹' V) := by simpa using Rat.dense_compl_compact hK
  obtain ⟨v, hvV, hv⟩ := mem_closure_iff_seq_limit.mp (hd.closure_eq ▸ mem_univ (0 : ℚ))
  let W : ℕ → Set CocompactRat := fun n ↦ toRat ⁻¹' (insert (0 : ℚ) (range fun m ↦ v (m + n)))ᶜ
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ Or.inr (by
    change IsCompact ((insert (0 : ℚ) (range fun m ↦ v (m + n)))ᶜᶜ)
    rw [compl_compl]
    exact (hv.comp (tendsto_add_atTop_nat n)).isCompact_insert_range)
  have hcov : U ⊆ ⋃₀ range W := by
    intro x hx
    have hx0 : toRat x ≠ 0 := hx
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      (hv.eventually (isOpen_compl_singleton.mem_nhds (Ne.symm hx0)))
    refine ⟨W N, mem_range_self N, ?_⟩
    change toRat x ∉ insert (0 : ℚ) (range fun m ↦ v (m + N))
    rintro (h | ⟨m, hm⟩)
    · exact hx0 h
    · exact hN (m + N) (Nat.le_add_left N m) hm
  obtain ⟨ℱ, hℱW, hℱ, hVℱ⟩ := hway (range W) (by rintro _ ⟨n, rfl⟩; exact hWo n) hcov
  have hev : ∀ W' ∈ ℱ, ∀ᶠ m in atTop, ofRat (v m) ∉ W' := by
    intro W' hW'
    obtain ⟨n, rfl⟩ := hℱW hW'
    refine eventually_atTop.mpr ⟨n, fun m hm h ↦ h (Or.inr ⟨m - n, ?_⟩)⟩
    change v (m - n + n) = v m
    rw [Nat.sub_add_cancel hm]
  obtain ⟨m, hm⟩ := ((eventually_all_finite hℱ).mpr hev).exists
  obtain ⟨W', hW'ℱ, hvW'⟩ := hVℱ (hvV m)
  exact hm W' hW'ℱ hvW'

end CocompactRat

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.CompactComplement
section _Consolidated_006

/-!
# The compact complement topology

The *compact complement topology* on `ℝ` has as open sets `∅` and the complements of the sets
that are compact in the Euclidean topology. Its closed sets are `ℝ` and the Euclidean compact sets.
It is coarser than the Euclidean topology.

A filter on which the real coordinate tends to infinity (leaves every Euclidean compact set)
converges to every point. This makes every nonempty open set `U` path connected: a point `x ∈ U`
is joined to a large real number `N` by the path that is `x` at time `0` and `N - 1 + 1 / t` at
times `t > 0`; all these numbers lie outside the bounded complement of `U`.

## Main definitions

* `TopologyByExample.CompactComplement`: a type synonym for `ℝ`, carrying the compact complement
  topology.
* `TopologyByExample.CompactComplement.toReal`, `.ofReal`: the identity maps to and from `ℝ`.

## Main statements

* `TopologyByExample.CompactComplement.isOpen_iff`, `.isClosed_iff`: the open and closed sets.
* `TopologyByExample.CompactComplement.continuous_ofReal`: the topology is coarser than the
  Euclidean one.
* `TopologyByExample.CompactComplement.tendsto_nhds_of_tendsto_cocompact`,
  `.tendsto_atTop_nhds_of_tendsto_cocompact`: a filter (a sequence) leaving every Euclidean compact
  set converges to every point.
* `TopologyByExample.CompactComplement.instT1Space`, `.instCompactSpace`,
  `.instPreirreducibleSpace`, `.instSecondCountableTopology`, `.instLocallyPathConnectedSpace`,
  `.not_ultraconnectedSpace`, `.not_not_isMeagre_univ`.

## Tags

compact complement topology, hyperconnected, T₁, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace
open scoped Topology unitInterval

namespace TopologyByExample

/-- The real line with the *compact complement topology*, whose open sets are `∅` and the
complements of the Euclidean compact sets. -/
def CompactComplement : Type := ℝ

namespace CompactComplement

/-- The identity map from the compact complement topology to `ℝ`. -/
def toReal : CompactComplement ≃ ℝ := Equiv.refl ℝ

/-- The point of the compact complement topology with real coordinate `r`. -/
def ofReal (r : ℝ) : CompactComplement := toReal.symm r

/-- The real coordinate of `ofReal r` is `r`. -/
@[simp] theorem toReal_ofReal (r : ℝ) : toReal (ofReal r) = r := rfl

/-- The point with the real coordinate of `x` is `x`. -/
@[simp] theorem ofReal_toReal (x : CompactComplement) : ofReal (toReal x) = x := rfl

/-- Every point has a real coordinate. -/
theorem ofReal_surjective : Function.Surjective ofReal := fun x ↦ ⟨toReal x, rfl⟩

/-- The compact complement topology is nonempty. -/
instance : Nonempty CompactComplement := ⟨ofReal 0⟩

/-- The compact complement topology: a set is open if it is empty or its complement is compact in
the Euclidean topology. -/
instance : TopologicalSpace CompactComplement where
  IsOpen s := s = ∅ ∨ IsCompact (ofReal ⁻¹' sᶜ)
  isOpen_univ := Or.inr (by simp)
  isOpen_inter s t hs ht := by
    rcases hs with rfl | hs
    · exact Or.inl (empty_inter t)
    rcases ht with rfl | ht
    · exact Or.inl (inter_empty s)
    refine Or.inr ?_
    rw [compl_inter, preimage_union]
    exact hs.union ht
  isOpen_sUnion S hS := by
    by_cases h : ∀ s ∈ S, s = ∅
    · exact Or.inl (sUnion_eq_empty.2 h)
    obtain ⟨s, hsS, hs⟩ := not_forall₂.1 h
    refine Or.inr ?_
    have hsc : IsCompact (ofReal ⁻¹' sᶜ) := (hS s hsS).resolve_left hs
    refine hsc.of_isClosed_subset ?_
      (preimage_mono (compl_subset_compl.2 (subset_sUnion_of_mem hsS)))
    rw [preimage_compl, isClosed_compl_iff, preimage_sUnion]
    refine isOpen_biUnion fun t ht ↦ ?_
    rcases hS t ht with rfl | htc
    · simp
    · have := htc.isClosed.isOpen_compl
      rwa [← preimage_compl, compl_compl] at this

/-- A set is open in the compact complement topology if and only if it is empty or its complement
is compact in the Euclidean topology. -/
theorem isOpen_iff {s : Set CompactComplement} : IsOpen s ↔ s = ∅ ∨ IsCompact (ofReal ⁻¹' sᶜ) :=
  Iff.rfl

/-- A set is closed in the compact complement topology if and only if it is the whole space or it
is compact in the Euclidean topology. -/
theorem isClosed_iff {s : Set CompactComplement} :
    IsClosed s ↔ s = univ ∨ IsCompact (ofReal ⁻¹' s) := by
  rw [← isOpen_compl_iff, isOpen_iff, compl_compl, compl_empty_iff]

/-- The compact complement topology is coarser than the Euclidean topology. -/
theorem continuous_ofReal : Continuous ofReal := by
  refine continuous_def.2 fun s hs ↦ ?_
  rcases isOpen_iff.1 hs with rfl | hs
  · simp
  · have := hs.isClosed.isOpen_compl
    rwa [← preimage_compl, compl_compl] at this

/-- The complement of a nonempty open set is compact in the Euclidean topology. -/
theorem isCompact_compl_of_isOpen {s : Set CompactComplement} (hs : IsOpen s) (hne : s.Nonempty) :
    IsCompact (ofReal ⁻¹' sᶜ) :=
  (isOpen_iff.1 hs).resolve_left hne.ne_empty

/-- The compact complement topology is T₁: a point is compact in the Euclidean topology. -/
instance instT1Space : T1Space CompactComplement :=
  ⟨fun x ↦ isClosed_iff.2 (Or.inr (show IsCompact ({toReal x} : Set ℝ) from isCompact_singleton))⟩

/-- The compact complement topology is compact: the member of an open cover containing `0` misses
only a Euclidean compact set, which is compact in the coarser topology too, so finitely many
members cover it. -/
instance instCompactSpace : CompactSpace CompactComplement := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U hU hcover ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover (mem_univ (ofReal 0)))
  have hK : IsCompact (U i)ᶜ := by
    have := (isCompact_compl_of_isOpen (hU i) ⟨_, hi⟩).image continuous_ofReal
    rwa [image_preimage_eq _ ofReal_surjective] at this
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hU fun x _ ↦ hcover (mem_univ x)
  refine ⟨insert i t, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self i t, hx⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht hx)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

/-- The compact complement topology is hyperconnected: the complements of two nonempty open sets
are Euclidean compact, so their union is not all of `ℝ`. -/
instance instPreirreducibleSpace : PreirreducibleSpace CompactComplement :=
  ⟨fun u v hu hv ⟨x, _, hxu⟩ ⟨y, _, hyv⟩ ↦ by
    have hK := (isCompact_compl_of_isOpen hu ⟨x, hxu⟩).union
      (isCompact_compl_of_isOpen hv ⟨y, hyv⟩)
    obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).1 hK.ne_univ
    simp only [mem_union, mem_preimage, mem_compl_iff, not_or, not_not] at hr
    exact ⟨ofReal r, trivial, hr.1, hr.2⟩⟩

/-- The basic open set `ℝ \ ([-n, p] ∪ [q, n])`. -/
def basicSet (p q : ℚ) (n : ℕ) : Set CompactComplement :=
  {x | toReal x ∉ Icc (-n : ℝ) p ∪ Icc (q : ℝ) n}

/-- The basic sets are open: their complements are compact intervals. -/
theorem isOpen_basicSet (p q : ℚ) (n : ℕ) : IsOpen (basicSet p q n) := by
  refine isOpen_iff.2 (Or.inr ?_)
  have : ofReal ⁻¹' (basicSet p q n)ᶜ = Icc (-n : ℝ) p ∪ Icc (q : ℝ) n := by
    ext r
    simp only [basicSet, mem_preimage, mem_compl_iff, mem_ofPred_eq, not_not, toReal_ofReal]
  rw [this]
  exact isCompact_Icc.union isCompact_Icc

/-- The sets `ℝ \ ([-n, p] ∪ [q, n])`, with `p` and `q` rational, form a base of the compact
complement topology. -/
theorem isTopologicalBasis_basicSet :
    IsTopologicalBasis (range fun a : ℚ × ℚ × ℕ ↦ basicSet a.1 a.2.1 a.2.2) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x u hxu hu ↦ ?_
  · rintro _ ⟨a, rfl⟩
    exact isOpen_basicSet _ _ _
  set K := ofReal ⁻¹' uᶜ with hKdef
  have hK : IsCompact K := isCompact_compl_of_isOpen hu ⟨x, hxu⟩
  have hxK : toReal x ∈ Kᶜ := by simpa [hKdef] using hxu
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hK.isClosed.isOpen_compl (toReal x) hxK
  obtain ⟨lo, hlo⟩ := hK.bddBelow
  obtain ⟨hi, hhi⟩ := hK.bddAbove
  obtain ⟨n, hn⟩ := exists_nat_ge (max (-lo) hi)
  obtain ⟨p, hp₁, hp₂⟩ := exists_rat_btwn (show toReal x - ε < toReal x by linarith)
  obtain ⟨q, hq₁, hq₂⟩ := exists_rat_btwn (show toReal x < toReal x + ε by linarith)
  refine ⟨basicSet p q n, ⟨(p, q, n), rfl⟩, ?_, fun y hy ↦ ?_⟩
  · simp only [basicSet, mem_ofPred_eq, mem_union, mem_Icc, not_or, not_and, not_le]
    exact ⟨fun _ ↦ hp₂, fun h ↦ absurd h (not_le.2 hq₁)⟩
  · by_contra hyu
    have hyK : toReal y ∈ K := by simpa [hKdef] using hyu
    have hyb : toReal y ∉ Metric.ball (toReal x) ε := fun h ↦ hball h hyK
    rw [Metric.mem_ball, Real.dist_eq, not_lt] at hyb
    have h₁ := hlo hyK
    have h₂ := hhi hyK
    have hn₁ : -lo ≤ n := (le_max_left _ _).trans hn
    have hn₂ : hi ≤ n := (le_max_right _ _).trans hn
    apply hy
    rcases le_or_gt (toReal y) (toReal x) with h | h
    · rw [abs_of_nonpos (by linarith)] at hyb
      exact Or.inl ⟨by linarith, by linarith⟩
    · rw [abs_of_pos (by linarith)] at hyb
      exact Or.inr ⟨by linarith, by linarith⟩

/-- The compact complement topology is second countable. -/
instance instSecondCountableTopology : SecondCountableTopology CompactComplement :=
  isTopologicalBasis_basicSet.secondCountableTopology (countable_range _)

/-- In the compact complement topology, a filter along which the real coordinate leaves every
Euclidean compact set converges to every point. -/
theorem tendsto_nhds_of_tendsto_cocompact {α : Type*} {l : Filter α} {f : α → CompactComplement}
    (h : Tendsto (fun a ↦ toReal (f a)) l (cocompact ℝ)) (x : CompactComplement) :
    Tendsto f l (𝓝 x) := by
  refine tendsto_nhds.2 fun s hs hxs ↦ ?_
  filter_upwards [h (isCompact_compl_of_isOpen hs ⟨x, hxs⟩).compl_mem_cocompact] with a ha
  simpa using ha

/-- In the compact complement topology, a sequence that eventually leaves every Euclidean compact
set converges to every point. -/
theorem tendsto_atTop_nhds_of_tendsto_cocompact {u : ℕ → CompactComplement}
    (h : Tendsto (fun n ↦ toReal (u n)) atTop (cocompact ℝ)) (x : CompactComplement) :
    Tendsto u atTop (𝓝 x) :=
  tendsto_nhds_of_tendsto_cocompact h x

/-- In the compact complement topology, a point `x` of a set `U` containing every real number
`r ≥ N` is joined to `N` by a path in `U`: the path is `x` at time `0` and `N - 1 + 1 / t` at
times `t > 0`. -/
theorem joinedIn_of_forall_ge {U : Set CompactComplement} {x : CompactComplement} (hx : x ∈ U)
    {N : ℝ} (hN : ∀ r, N ≤ r → ofReal r ∈ U) : JoinedIn U x (ofReal N) := by
  let g : ℝ → CompactComplement := fun s ↦ if s ≤ 0 then x else ofReal (N - 1 + s⁻¹)
  have hg : Continuous g := by
    refine continuous_iff_continuousAt.2 fun s ↦ ?_
    rcases lt_trichotomy s 0 with hs | rfl | hs
    · have : g =ᶠ[𝓝 s] fun _ ↦ x := by
        filter_upwards [Iio_mem_nhds hs] with r hr
        simp [g, (mem_Iio.1 hr).le]
      exact continuousAt_const.congr this.symm
    · change Tendsto g (𝓝 0) (𝓝 (g 0))
      rw [← nhdsLE_sup_nhdsGT, tendsto_sup]
      have hg0 : g 0 = x := by simp [g]
      rw [hg0]
      constructor
      · have : g =ᶠ[𝓝[≤] 0] fun _ ↦ x := by
          filter_upwards [self_mem_nhdsWithin] with r hr
          simp [g, mem_Iic.1 hr]
        exact tendsto_const_nhds.congr' this.symm
      · refine tendsto_nhds_of_tendsto_cocompact ?_ x
        refine Tendsto.mono_right ?_ atTop_le_cocompact
        refine (tendsto_atTop_add_const_left _ (N - 1) tendsto_inv_nhdsGT_zero).congr' ?_
        filter_upwards [self_mem_nhdsWithin] with r hr
        simp [g, not_le.2 (mem_Ioi.1 hr)]
    · have : (fun r ↦ ofReal (N - 1 + r⁻¹)) =ᶠ[𝓝 s] g := by
        filter_upwards [Ioi_mem_nhds hs] with r hr
        simp [g, not_le.2 (mem_Ioi.1 hr)]
      refine ContinuousAt.congr ?_ this
      exact continuous_ofReal.continuousAt.comp
        (continuousAt_const.add (continuousAt_inv₀ hs.ne'))
  refine ⟨⟨⟨fun t ↦ g t, hg.comp continuous_subtypeVal⟩, by simp [g], by simp [g]⟩,
    fun t ↦ ?_⟩
  change g t ∈ U
  by_cases ht : (t : ℝ) ≤ 0
  · simpa [g, ht] using hx
  · have hgt : g t = ofReal (N - 1 + (t : ℝ)⁻¹) := by simp [g, ht]
    rw [hgt]
    refine hN _ ?_
    have : 1 ≤ (t : ℝ)⁻¹ := (one_le_inv₀ (lt_of_not_ge ht)).2 t.property.2
    linarith

/-- In the compact complement topology every nonempty open set is path connected: its points are
all joined to a large real number. -/
theorem isPathConnected_of_isOpen {U : Set CompactComplement} (hU : IsOpen U) (hne : U.Nonempty) :
    IsPathConnected U := by
  obtain ⟨b, hb⟩ := (isCompact_compl_of_isOpen hU hne).bddAbove
  have hN (r : ℝ) (hr : b + 1 ≤ r) : ofReal r ∈ U := by
    by_contra h
    have := hb (show r ∈ ofReal ⁻¹' Uᶜ from h)
    linarith
  exact ⟨ofReal (b + 1), hN _ le_rfl, fun {_} hy ↦ (joinedIn_of_forall_ge hy hN).symm⟩

/-- The compact complement topology is locally path connected: its open sets are path
connected. -/
instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace CompactComplement :=
  .of_bases (fun x ↦ nhds_basis_opens x) fun _ _ h ↦ isPathConnected_of_isOpen h.2 ⟨_, h.1⟩

/-- The compact complement topology is not ultraconnected: the closures of the points `0` and `1`
are the singletons themselves. -/
theorem not_ultraconnectedSpace : ¬UltraconnectedSpace CompactComplement := fun h ↦ by
  obtain ⟨z, hz₀, hz₁⟩ := h.closure_inter_closure_nonempty (ofReal 0) (ofReal 1)
  rw [closure_singleton, mem_singleton_iff] at hz₀ hz₁
  have := congrArg toReal (hz₀.symm.trans hz₁)
  simp at this

/-- The compact complement topology is meagre in itself: it is the union of the closed sets
`[-n, n]`, which have empty interior since a nonempty open set contains all large numbers. -/
theorem isMeagre_univ : IsMeagre (univ : Set CompactComplement) := by
  have hcover : (univ : Set CompactComplement) ⊆ ⋃ n : ℕ, toReal ⁻¹' Icc (-n : ℝ) n := by
    intro x _
    obtain ⟨n, hn⟩ := exists_nat_ge |toReal x|
    exact mem_iUnion.2 ⟨n, abs_le.1 hn⟩
  refine (isMeagre_iUnion fun n ↦ ?_).mono hcover
  refine IsNowhereDense.isMeagre ?_
  have hC : IsClosed (toReal ⁻¹' Icc (-n : ℝ) n) :=
    isClosed_iff.2 (Or.inr (show IsCompact (Icc (-n : ℝ) n) from isCompact_Icc))
  rw [hC.isNowhereDense_iff]
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨b, hb⟩ := (isCompact_compl_of_isOpen isOpen_interior ⟨x, hx⟩).bddAbove
  have hr : ofReal (max b n + 1) ∉ interior (toReal ⁻¹' Icc (-n : ℝ) n) := fun h ↦ by
    have := (interior_subset h).2
    simp only [toReal_ofReal] at this
    linarith [le_max_right b (n : ℝ)]
  have := hb (show max b n + 1 ∈ ofReal ⁻¹' (interior (toReal ⁻¹' Icc (-n : ℝ) n))ᶜ from hr)
  linarith [le_max_left b (n : ℝ)]

/-- The compact complement topology is not of second category. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (univ : Set CompactComplement) :=
  fun h ↦ h isMeagre_univ

end CompactComplement

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.ConcentricCircles
section _Consolidated_007

/-!
# Concentric circles

Two concentric circles in the plane: the points of the outer circle are isolated, and a basic
neighbourhood of a point `p` of the inner circle is an open arc `J` of the inner circle centred at
`p`, together with the radial projection onto the outer circle of `J ∖ {p}`.

We build it as an instance of a general construction,
`TopologyByExample.AlexandroffDuplicate Y`:
the set `Y × Bool`, whose points `(y, false)` form the *inner copy* and `(y, true)` the *outer
copy* of `Y`, with the topology generated by the sets `Prod.fst ⁻¹' U` for `U` open in `Y`, the
singletons `{(y, true)}` and their complements. For a T₁ space `Y` the neighbourhoods of
`(y, false)`
are the sets containing `(U × Bool) ∖ {(y, true)}` for a neighbourhood `U` of `y`
(`mem_nhds_inner_iff`); the outer points are isolated. The concentric circles are
`TopologyByExample.ConcentricCircles = AlexandroffDuplicate Circle`, the inner circle being the
inner copy and the radial projection `(y, false) ↦ (y, true)`.

## Main statements

* `TopologyByExample.AlexandroffDuplicate.mem_nhds_inner_iff`, `isOpen_singleton_outer`: the
  neighbourhoods.
* `TopologyByExample.AlexandroffDuplicate.isEmbedding_inner`: the inner copy is a copy of `Y`.
* The values of `ConcentricCircles`: `t2Space`, `compactSpace`, `firstCountableTopology`,
  `completelyNormalSpace`, `not_preconnectedSpace`, `not_locallyConnectedSpace`,
  `not_countableChainCondition`, `not_totallyPathDisconnectedSpace`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 97.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- The Alexandroff duplicate of a space `Y`: the set `Y × Bool` with the topology
`TopologyByExample.AlexandroffDuplicate.instTopologicalSpace`, in which the outer points
`(y, true)` are isolated and the inner points `(y, false)` have the neighbourhoods
`(U × Bool) ∖ {(y, true)}`, `U` a neighbourhood of `y`. -/
def AlexandroffDuplicate (Y : Type*) : Type _ := Y × Bool

namespace AlexandroffDuplicate

variable {Y : Type*}

/-- The generating open sets: the preimages of open sets of `Y` under the first coordinate, the
outer singletons and their complements. -/
def generators (Y : Type*) [TopologicalSpace Y] : Set (Set (Y × Bool)) :=
  {s | ∃ U : Set Y, IsOpen U ∧ s = Prod.fst ⁻¹' U} ∪ {s | ∃ y, s = {(y, true)}} ∪
    {s | ∃ y, s = {(y, true)}ᶜ}

/-- The topology of the Alexandroff duplicate. -/
instance instTopologicalSpace [TopologicalSpace Y] : TopologicalSpace (AlexandroffDuplicate Y) :=
  generateFrom (generators Y)

/-- The inner point `(y, false)`. -/
def inner (y : Y) : AlexandroffDuplicate Y := (y, false)

/-- The outer point `(y, true)`. -/
def outer (y : Y) : AlexandroffDuplicate Y := (y, true)

/-- The first coordinate. -/
def fst (p : AlexandroffDuplicate Y) : Y := Prod.fst (α := Y) (β := Bool) p

@[simp] theorem fst_inner (y : Y) : fst (inner y) = y := rfl
@[simp] theorem fst_outer (y : Y) : fst (outer y) = y := rfl

@[simp] theorem inner_ne_outer (y z : Y) : inner y ≠ outer z := fun h ↦
  Bool.false_ne_true (congrArg (Prod.snd : Y × Bool → Bool) h)
@[simp] theorem outer_ne_inner (y z : Y) : outer y ≠ inner z := fun h ↦
  Bool.false_ne_true (congrArg (Prod.snd : Y × Bool → Bool) h).symm
@[simp] theorem inner_inj {y z : Y} : inner y = inner z ↔ y = z :=
  ⟨fun h ↦ congrArg (Prod.fst : Y × Bool → Y) h, fun h ↦ h ▸ rfl⟩
@[simp] theorem outer_inj {y z : Y} : outer y = outer z ↔ y = z :=
  ⟨fun h ↦ congrArg (Prod.fst : Y × Bool → Y) h, fun h ↦ h ▸ rfl⟩

/-- Every point is inner or outer. -/
@[elab_as_elim]
theorem induction {motive : AlexandroffDuplicate Y → Prop} (inner : ∀ y, motive (inner y))
    (outer : ∀ y, motive (outer y)) (p : AlexandroffDuplicate Y) : motive p := by
  obtain ⟨y, b⟩ := p
  cases b
  · exact inner y
  · exact outer y

variable [TopologicalSpace Y]

theorem isOpen_fst_preimage {U : Set Y} (hU : IsOpen U) : IsOpen (fst ⁻¹' U) :=
  isOpen_generateFrom_of_mem (.inl (.inl ⟨U, hU, rfl⟩))

/-- The outer points are isolated. -/
theorem isOpen_singleton_outer (y : Y) : IsOpen ({outer y} : Set (AlexandroffDuplicate Y)) :=
  isOpen_generateFrom_of_mem (.inl (.inr ⟨y, rfl⟩))

theorem isOpen_compl_singleton_outer (y : Y) :
    IsOpen ({outer y}ᶜ : Set (AlexandroffDuplicate Y)) :=
  isOpen_generateFrom_of_mem (.inr ⟨y, rfl⟩)

/-- Each outer singleton is open and closed. -/
theorem isClopen_singleton_outer (y : Y) : IsClopen ({outer y} : Set (AlexandroffDuplicate Y)) :=
  ⟨isOpen_compl_iff.1 (isOpen_compl_singleton_outer y), isOpen_singleton_outer y⟩

theorem continuous_fst : Continuous (fst : AlexandroffDuplicate Y → Y) :=
  continuous_def.2 fun _ hU ↦ isOpen_fst_preimage hU

/-- The inclusion of the inner copy is continuous. -/
theorem continuous_inner : Continuous (inner : Y → AlexandroffDuplicate Y) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro s ((⟨U, hU, rfl⟩ | ⟨y, rfl⟩) | ⟨y, rfl⟩)
  · exact hU
  · rw [show inner ⁻¹' ({(y, true)} : Set (Y × Bool)) = ∅ from
      eq_empty_of_forall_notMem fun z h ↦ inner_ne_outer z y h]
    exact isOpen_empty
  · rw [show inner ⁻¹' ({(y, true)}ᶜ : Set (Y × Bool)) = univ from
      eq_univ_of_forall fun z h ↦ inner_ne_outer z y h]
    exact isOpen_univ

/-- Every set containing the points other than `(y, true)` over a neighbourhood of `y` is a
neighbourhood of `(y, false)`, for `Y` a T₁ space. -/
theorem le_nhds_inner [T1Space Y] (y : Y) :
    comap fst (𝓝 y) ⊓ 𝓟 {outer y}ᶜ ≤ 𝓝 (inner y) := by
  change _ ≤ @nhds (Y × Bool) (generateFrom (generators Y)) (y, false)
  rw [nhds_generateFrom]
  refine le_iInf₂ fun g ⟨hyg, hg⟩ ↦ le_principal_iff.2 ?_
  rcases hg with (⟨U, hU, rfl⟩ | ⟨z, rfl⟩) | ⟨z, rfl⟩
  · exact mem_inf_of_left (preimage_mem_comap (hU.mem_nhds hyg))
  · simp at hyg
  · by_cases hzy : z = y
    · subst hzy
      exact mem_inf_of_right (mem_principal_self _)
    · refine mem_inf_of_left (mem_comap.2 ⟨{z}ᶜ, isOpen_compl_singleton.mem_nhds (Ne.symm hzy),
        fun q hq hqz ↦ hq ?_⟩)
      rw [show q = outer z from hqz]
      exact mem_singleton z

/-- The neighbourhoods of an inner point of the duplicate of a T₁ space: a set is a neighbourhood of
`(y, false)` iff it contains every point other than `(y, true)` whose first coordinate lies in some
neighbourhood `W` of `y`. -/
theorem mem_nhds_inner_iff [T1Space Y] {y : Y} {s : Set (AlexandroffDuplicate Y)} :
    s ∈ 𝓝 (inner y) ↔ ∃ W ∈ 𝓝 y, ∀ q, fst q ∈ W → q ≠ outer y → q ∈ s := by
  constructor
  · intro hs
    have hs := le_nhds_inner y hs
    obtain ⟨t₁, ht₁, t₂, ht₂, rfl⟩ := mem_inf_iff.1 hs
    obtain ⟨W, hW, hWt⟩ := mem_comap.1 ht₁
    exact ⟨W, hW, fun q hqW hq ↦ ⟨hWt hqW, mem_principal.1 ht₂ hq⟩⟩
  · rintro ⟨W, hW, hWs⟩
    obtain ⟨U, hUW, hU, hyU⟩ := mem_nhds_iff.1 hW
    refine mem_of_superset (inter_mem ((isOpen_fst_preimage hU).mem_nhds hyU)
      ((isOpen_compl_singleton_outer y).mem_nhds (inner_ne_outer y y))) fun q hq ↦
      hWs q (hUW hq.1) hq.2

/-- The neighbourhood filter of an inner point: the preimage of the neighbourhoods of `y`, with
`(y, true)` removed. -/
theorem nhds_inner [T1Space Y] (y : Y) :
    𝓝 (inner y) = comap fst (𝓝 y) ⊓ 𝓟 {outer y}ᶜ :=
  le_antisymm (le_inf (continuous_fst.tendsto (inner y)).le_comap
    (le_principal_iff.2 ((isOpen_compl_singleton_outer y).mem_nhds (inner_ne_outer y y))))
    (le_nhds_inner y)

/-- The neighbourhood filter of an outer point is principal. -/
theorem nhds_outer (y : Y) : 𝓝 (outer y) = pure (outer y) :=
  isOpen_singleton_iff_nhds_eq_pure _ |>.1 (isOpen_singleton_outer y)

/-- The neighbourhoods of the points, for `Y` a T₁ space: the outer points are isolated, and a set
is a neighbourhood of `(y, false)` iff it contains every point other than `(y, true)` whose first
coordinate lies in some neighbourhood of `y`. -/
theorem isOpen_singleton_outer_and_mem_nhds_inner_iff [T1Space Y] :
    (∀ y : Y, IsOpen ({outer y} : Set (AlexandroffDuplicate Y))) ∧
    ∀ (y : Y) (s : Set (AlexandroffDuplicate Y)),
      s ∈ 𝓝 (inner y) ↔ ∃ W ∈ 𝓝 y, ∀ q, fst q ∈ W → q ≠ outer y → q ∈ s :=
  ⟨isOpen_singleton_outer, fun _ _ ↦ mem_nhds_inner_iff⟩

/-- The duplicate of a Hausdorff space is Hausdorff: an outer point is separated from anything by
its singleton and the complement; two inner points by the preimages of disjoint open sets. -/
instance t2Space [T2Space Y] : T2Space (AlexandroffDuplicate Y) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  induction p using induction with
  | outer y =>
    exact ⟨{outer y}, {outer y}ᶜ, isOpen_singleton_outer y, isOpen_compl_singleton_outer y, rfl,
      fun h ↦ hpq h.symm, disjoint_compl_right⟩
  | inner y =>
    induction q using induction with
    | outer z =>
      exact ⟨{outer z}ᶜ, {outer z}, isOpen_compl_singleton_outer z, isOpen_singleton_outer z,
        fun h ↦ hpq h, rfl, disjoint_compl_left⟩
    | inner z =>
      have hyz : y ≠ z := fun h ↦ hpq (h ▸ rfl)
      obtain ⟨U, V, hU, hV, hyU, hzV, hUV⟩ := t2_separation hyz
      exact ⟨fst ⁻¹' U, fst ⁻¹' V, isOpen_fst_preimage hU, isOpen_fst_preimage hV, hyU, hzV,
        hUV.preimage fst⟩

/-- The duplicate of a compact T₁ space is compact: an ultrafilter containing no singleton
converges to `(y, false)`, where `y` is a limit of its image in `Y`. -/
instance compactSpace [CompactSpace Y] [T1Space Y] : CompactSpace (AlexandroffDuplicate Y) := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds.2 fun 𝒰 _ ↦ ?_⟩
  by_cases h : ∃ p, {p} ∈ 𝒰
  · obtain ⟨p, hp⟩ := h
    exact ⟨p, mem_univ _, (le_pure_iff.2 hp).trans (pure_le_nhds p)⟩
  · push Not at h
    obtain ⟨y, -, hy⟩ := isCompact_univ.ultrafilter_le_nhds (𝒰.map fst) (by simp)
    refine ⟨inner y, mem_univ _, (le_inf ?_ ?_).trans (le_nhds_inner y)⟩
    · exact map_le_iff_le_comap.1 hy
    · exact le_principal_iff.2 (Ultrafilter.compl_mem_iff_notMem.2 (h _))

/-- The duplicate of a first countable T₁ space is first countable. -/
instance firstCountableTopology [FirstCountableTopology Y] [T1Space Y] :
    FirstCountableTopology (AlexandroffDuplicate Y) := ⟨fun p ↦ by
  induction p using induction with
  | inner y =>
    rw [nhds_inner]
    infer_instance
  | outer y =>
    rw [nhds_outer]
    infer_instance⟩

/-- The duplicate of a completely normal T₁ space is completely normal.

Let `s` and `t` be separated. Their inner parts are separated in `Y`, so they have disjoint
neighbourhoods `U₀` and `V₀`. Each inner point `(y, false)` of `s` has a neighbourhood `W_y` of `y`
such that no point other than `(y, true)` over `W_y` lies in `t`; the outer points of `s` together
with the points other than `(y, true)` over `W_y ∩ U₀`, for `(y, false) ∈ s`, form a neighbourhood
of `s`. Likewise for `t`, and the two are disjoint. -/
instance completelyNormalSpace [CompletelyNormalSpace Y] [T1Space Y] :
    CompletelyNormalSpace (AlexandroffDuplicate Y) := by
  refine ⟨fun s t hst hts ↦ ?_⟩
  have h₀ : Disjoint (closure (inner ⁻¹' s)) (inner ⁻¹' t) :=
    (hst.preimage inner).mono_left (continuous_inner.closure_preimage_subset s)
  have h₁ : Disjoint (inner ⁻¹' s) (closure (inner ⁻¹' t)) :=
    (hts.preimage inner).mono_right (continuous_inner.closure_preimage_subset t)
  obtain ⟨U₀, hU₀, V₀, hV₀, hUV⟩ :=
    Filter.disjoint_iff.1 (CompletelyNormalSpace.completely_normal h₀ h₁)
  -- neighbourhoods of the inner points of `s` avoiding `t`, and conversely
  have hs : ∀ y ∈ inner ⁻¹' s, ∃ W ∈ 𝓝 y, ∀ q, fst q ∈ W → q ≠ outer y → q ∉ t := fun y hy ↦
    mem_nhds_inner_iff.1 (isClosed_closure.isOpen_compl.mem_nhds
      (disjoint_left.1 hts hy)) |>.imp fun W ⟨hW, hWt⟩ ↦
        ⟨hW, fun q hq hqy hqt ↦ hWt q hq hqy (subset_closure hqt)⟩
  have ht : ∀ y ∈ inner ⁻¹' t, ∃ W ∈ 𝓝 y, ∀ q, fst q ∈ W → q ≠ outer y → q ∉ s := fun y hy ↦
    mem_nhds_inner_iff.1 (isClosed_closure.isOpen_compl.mem_nhds
      (disjoint_right.1 hst hy)) |>.imp fun W ⟨hW, hWs⟩ ↦
        ⟨hW, fun q hq hqy hqs ↦ hWs q hq hqy (subset_closure hqs)⟩
  choose! Ws hWs hWst using hs
  choose! Wt hWt hWts using ht
  have hst' : Disjoint s t := hts.mono_right subset_closure
  let Os : Set (AlexandroffDuplicate Y) := {q | q ∈ s ∧ q.2 = true} ∪
    {q | ∃ y ∈ inner ⁻¹' s, fst q ∈ Ws y ∩ U₀ ∧ q ≠ outer y}
  let Ot : Set (AlexandroffDuplicate Y) := {q | q ∈ t ∧ q.2 = true} ∪
    {q | ∃ y ∈ inner ⁻¹' t, fst q ∈ Wt y ∩ V₀ ∧ q ≠ outer y}
  have key : ∀ (u : Set (AlexandroffDuplicate Y)) (W : Y → Set Y) (U : Set Y),
      U ∈ 𝓝ˢ (inner ⁻¹' u) → (∀ y ∈ inner ⁻¹' u, W y ∈ 𝓝 y) →
      ({q | q ∈ u ∧ q.2 = true} ∪ {q | ∃ y ∈ inner ⁻¹' u, fst q ∈ W y ∩ U ∧ q ≠ outer y}) ∈
        𝓝ˢ u := by
    intro u W U hU hW
    refine mem_nhdsSet_iff_forall.2 fun p hp ↦ ?_
    induction p using induction with
    | outer y =>
      rw [nhds_outer]
      exact mem_pure.2 (.inl ⟨hp, rfl⟩)
    | inner y =>
      exact mem_nhds_inner_iff.2 ⟨W y ∩ U, inter_mem (hW y hp)
        (mem_nhdsSet_iff_forall.1 hU y hp), fun q hq hqy ↦ .inr ⟨y, hp, hq, hqy⟩⟩
  refine Filter.disjoint_iff.2 ⟨Os, key s Ws U₀ hU₀ hWs, Ot, key t Wt V₀ hV₀ hWt, ?_⟩
  refine disjoint_left.2 fun q hqs hqt ↦ ?_
  rcases hqs with ⟨hqs, -⟩ | ⟨y, hy, ⟨hqy, hqU⟩, hqne⟩ <;>
    rcases hqt with ⟨hqt, -⟩ | ⟨z, hz, ⟨hqz, hqV⟩, hqne'⟩
  · exact disjoint_left.1 hst' hqs hqt
  · exact hWts z hz q hqz hqne' hqs
  · exact hWst y hy q hqy hqne hqt
  · exact disjoint_left.1 hUV hqU hqV

/-- The duplicate of a nonempty space is not connected: an outer singleton is open and closed. -/
theorem not_preconnectedSpace [Nonempty Y] : ¬PreconnectedSpace (AlexandroffDuplicate Y) := by
  intro _
  obtain ⟨y⟩ := ‹Nonempty Y›
  rcases isClopen_iff.1 (isClopen_singleton_outer y) with h | h
  · exact (singleton_nonempty _).ne_empty h
  · have hm : inner y ∈ ({outer y} : Set (AlexandroffDuplicate Y)) := by
      rw [h]
      exact mem_univ _
    exact inner_ne_outer y y hm

/-- The duplicate of a nonempty T₁ space without isolated points is not locally connected: the
component of an inner point lies in the complement of every outer singleton, but every
neighbourhood of the point contains outer points. -/
theorem not_locallyConnectedSpace [Nonempty Y] [T1Space Y] [∀ y : Y, (𝓝[≠] y).NeBot] :
    ¬LocallyConnectedSpace (AlexandroffDuplicate Y) := by
  intro _
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨W, hW, hWC⟩ := mem_nhds_inner_iff.1
    (isOpen_connectedComponent.mem_nhds (mem_connectedComponent (x := inner y)))
  have hmem : W ∩ {y}ᶜ ∈ 𝓝[≠] y := inter_mem (mem_nhdsWithin_of_mem_nhds hW) self_mem_nhdsWithin
  obtain ⟨z, hzW, hzy⟩ := Filter.nonempty_of_mem hmem
  have h := hWC (outer z) hzW fun h ↦ hzy (outer_inj.1 h)
  exact (isClopen_singleton_outer z).compl.connectedComponent_subset
    (fun h ↦ inner_ne_outer y z h) h (mem_singleton _)

/-- The duplicate of an uncountable space does not satisfy the countable chain condition: the outer
singletons are uncountably many pairwise disjoint nonempty open sets. -/
theorem not_countableChainCondition (hY : ¬Countable Y) :
    ¬∀ S : Set (Set (AlexandroffDuplicate Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hS := h (range fun y ↦ {outer y})
    (by rintro _ ⟨y, rfl⟩; exact ⟨isOpen_singleton_outer y, singleton_nonempty _⟩)
    (by
      rintro _ ⟨y, rfl⟩ _ ⟨z, rfl⟩ hne
      exact disjoint_singleton.2 fun h ↦ hne (by simp only [h]))
  refine hY (countable_univ_iff.1 ((hS.preimage fun y z h ↦ ?_).mono fun y _ ↦
    mem_range_self (f := fun y ↦ ({outer y} : Set (AlexandroffDuplicate Y))) y))
  exact outer_inj.1 (singleton_eq_singleton_iff.1 h)

end AlexandroffDuplicate

/-- Two concentric circles: the Alexandroff duplicate of the circle, the inner copy being the inner
circle and `(y, false) ↦ (y, true)` the radial projection onto the outer circle. -/
abbrev ConcentricCircles : Type := AlexandroffDuplicate Circle

/-- The space is nonempty. -/
instance : Nonempty ConcentricCircles := ⟨AlexandroffDuplicate.inner 1⟩

namespace ConcentricCircles

open AlexandroffDuplicate

/-- The circle is uncountable: the exponential map is injective on `[0, 1]`. -/
theorem not_countable_circle : ¬Countable Circle := by
  intro _
  have hI : (Icc (0 : ℝ) 1).Countable :=
    MapsTo.countable_of_injOn (mapsTo_univ Circle.exp _)
      (Circle.exp_injOn_Icc (by linarith [Real.two_le_pi])) countable_univ
  have := Cardinal.mk_le_aleph0_iff.2 hI.to_subtype
  rw [Cardinal.mk_Icc_real zero_lt_one] at this
  exact Cardinal.aleph0_lt_continuum.not_ge this

/-- The concentric circles are Hausdorff. -/
theorem t2Space : T2Space ConcentricCircles := inferInstance

/-- The concentric circles are compact. -/
theorem compactSpace : CompactSpace ConcentricCircles := inferInstance

/-- The concentric circles are first countable. -/
theorem firstCountableTopology : FirstCountableTopology ConcentricCircles := inferInstance

/-- The concentric circles are completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace ConcentricCircles := inferInstance

/-- The concentric circles are not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace ConcentricCircles :=
  AlexandroffDuplicate.not_preconnectedSpace

/-- The concentric circles are not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ConcentricCircles :=
  have := Circle.nontrivial
  AlexandroffDuplicate.not_locallyConnectedSpace

/-- The concentric circles do not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  AlexandroffDuplicate.not_countableChainCondition not_countable_circle

/-- The concentric circles are not totally path disconnected: a path in the circle from `1` to `-1`
gives one in the inner circle. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace ConcentricCircles := by
  intro h
  have := h.eq_of_joined _ _ ((PathConnectedSpace.joined (1 : Circle) (-1)).map continuous_inner)
  exact Circle.one_ne_neg_one (inner_inj.1 this)

end ConcentricCircles

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.ConeSeq
section _Consolidated_008

/-!
# Sequences in the cone over the Cantor set

Let `K ⊆ ℝ × ℝ^ℕ` be the cone `{s • (1, c) : s ≥ 0, c ∈ {0,1}^ℕ}` over the Cantor set, with apex
`0`. Positive scalings and the maps flipping chosen coordinates `v n ↦ s - v n` are linear
homeomorphisms of `K` fixing the apex, and they move any point other than the apex to any other.

Let `X ⊆ K^ℕ` be the set of sequences with infinitely many apex coordinates and infinitely many
other coordinates.

* `X` is homogeneous: a permutation of the coordinates matches the two apex patterns, and then
  coordinatewise homeomorphisms of `K` fixing the apex finish the job.
* `X` is contractible: during the time interval `[1 - 2⁻ⁿ, 1 - 2⁻ⁿ⁻¹]` move coordinate `n`
  linearly to the apex and then out to its target. Before time `1` only finitely many
  coordinates have moved, so the path stays in `X`.
* `X` is not locally path-connected: near a sequence whose first coordinate is `(1, 0)`, every
  neighbourhood contains sequences whose first coordinate is `(1, eₘ)` for large `m`, while
  along a path keeping the first coordinate off the apex the `m`-th Cantor digit cannot change.

The declarations are in the namespace `TopologyByExample.ConeSeq`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology unitInterval

namespace TopologyByExample.ConeSeq

/-- The ambient space of the cone. -/
abbrev E := ℝ × (ℕ → ℝ)

/-- The cone over the Cantor set with apex at the origin. -/
def K : Set E := {p | 0 ≤ p.1 ∧ ∀ n, p.2 n = 0 ∨ p.2 n = p.1}

/-- Points of the cone. -/
abbrev Pt := ↥K

/-- The apex lies in the cone. -/
theorem zero_mem : (0 : E) ∈ K := ⟨le_rfl, fun _ ↦ Or.inl rfl⟩

/-- The apex of the cone. -/
def apex : Pt := ⟨0, zero_mem⟩

/-- The cone is closed under nonnegative scalings. -/
theorem smul_mem {c : ℝ} (hc : 0 ≤ c) {p : E} (hp : p ∈ K) : c • p ∈ K := by
  refine ⟨by simpa using mul_nonneg hc hp.1, fun n ↦ ?_⟩
  rcases hp.2 n with h | h
  · left
    simp [h]
  · right
    simp [h]

/-- A point of the cone is the apex exactly when its height is zero. -/
theorem eq_apex_iff (p : Pt) : p = apex ↔ (p : E).1 = 0 := by
  constructor
  · rintro rfl
    rfl
  · intro h
    refine Subtype.ext (Prod.ext h (funext fun n ↦ ?_))
    rcases p.property.2 n with h' | h'
    · exact h'
    · exact h'.trans h

/-- Points other than the apex have positive height. -/
theorem pos_of_ne {p : Pt} (hp : p ≠ apex) : 0 < (p : E).1 :=
  lt_of_le_of_ne p.property.1 fun h ↦ hp ((eq_apex_iff p).mpr h.symm)

/-- A homeomorphism of the cone from mutually inverse continuous self-maps of the ambient space
preserving the cone. -/
def homeo (f g : E → E) (hf : Continuous f) (hg : Continuous g) (hfK : ∀ p ∈ K, f p ∈ K)
    (hgK : ∀ p ∈ K, g p ∈ K) (hgf : ∀ p, g (f p) = p) (hfg : ∀ p, f (g p) = p) :
    Pt ≃ₜ Pt where
  toFun p := ⟨f p, hfK p p.property⟩
  invFun p := ⟨g p, hgK p p.property⟩
  left_inv p := Subtype.ext (hgf p)
  right_inv p := Subtype.ext (hfg p)
  continuous_toFun := (hf.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (hg.comp continuous_subtypeVal).subtype_mk _

/-- Flip the coordinates selected by `d`. -/
def flip (d : ℕ → Bool) (p : E) : E := (p.1, fun n ↦ bif d n then p.1 - p.2 n else p.2 n)

/-- Flipping is continuous. -/
theorem continuous_flip (d : ℕ → Bool) : Continuous (flip d) := by
  refine continuous_fst.prodMk (continuous_pi fun n ↦ ?_)
  rcases Bool.eq_false_or_eq_true (d n) with h | h <;>
    simp only [h, Bool.cond_true, Bool.cond_false]
  · exact continuous_fst.sub ((continuous_apply n).comp continuous_snd)
  · exact (continuous_apply n).comp continuous_snd

/-- Flipping twice is the identity. -/
theorem flip_flip (d : ℕ → Bool) (p : E) : flip d (flip d p) = p := by
  refine Prod.ext rfl (funext fun n ↦ ?_)
  simp only [flip]
  rcases Bool.eq_false_or_eq_true (d n) with h | h <;> simp [h]

/-- Flipping preserves the cone. -/
theorem flip_mem (d : ℕ → Bool) {p : E} (hp : p ∈ K) : flip d p ∈ K := by
  refine ⟨hp.1, fun n ↦ ?_⟩
  simp only [flip]
  rcases Bool.eq_false_or_eq_true (d n) with h | h <;>
    simp only [h, Bool.cond_true, Bool.cond_false]
  · rcases hp.2 n with h' | h' <;> simp [h']
  · exact hp.2 n

/-- Any point other than the apex can be moved to any other by a homeomorphism fixing the
apex. -/
theorem exists_move {p q : Pt} (hp : p ≠ apex) (hq : q ≠ apex) :
    ∃ h : Pt ≃ₜ Pt, h p = q ∧ h apex = apex := by
  have hp0 := pos_of_ne hp
  have hq0 := pos_of_ne hq
  set l := (q : E).1 / (p : E).1 with hl
  have hl0 : 0 < l := div_pos hq0 hp0
  let d : ℕ → Bool := fun n ↦ decide (l * (p : E).2 n ≠ (q : E).2 n)
  refine ⟨homeo (fun x ↦ flip d (l • x)) (fun x ↦ l⁻¹ • flip d x)
    ((continuous_flip d).comp (continuous_const_smul l))
    ((continuous_flip d).const_smul l⁻¹)
    (fun x hx ↦ flip_mem d (smul_mem hl0.le hx))
    (fun x hx ↦ smul_mem (inv_nonneg.mpr hl0.le) (flip_mem d hx))
    (fun x ↦ by simp only [flip_flip, inv_smul_smul₀ hl0.ne'])
    (fun x ↦ by simp only [smul_inv_smul₀ hl0.ne', flip_flip]), ?_, ?_⟩
  · have hlp : l * (p : E).1 = (q : E).1 := by rw [hl]; field_simp
    refine Subtype.ext (Prod.ext ?_ (funext fun n ↦ ?_))
    · change (l • (p : E)).1 = _
      simpa using hlp
    · change (bif d n then (l • (p : E)).1 - (l • (p : E)).2 n else (l • (p : E)).2 n) = _
      simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul, hlp]
      by_cases hd : l * (p : E).2 n = (q : E).2 n
      · simp [d, hd]
      · simp only [d, ne_eq, hd, not_false_eq_true, decide_true, Bool.cond_true]
        rcases p.property.2 n with h1 | h1 <;> rcases q.property.2 n with h2 | h2 <;>
          simp only [h1, h2, mul_zero, hlp] at hd ⊢ <;> simp_all
  · refine Subtype.ext ?_
    change flip d (l • (0 : E)) = 0
    refine Prod.ext (by simp [flip]) (funext fun n ↦ ?_)
    simp [flip]

/-- Sequences with infinitely many apex and infinitely many other coordinates. -/
def X : Set (ℕ → Pt) := {z | {n | z n = apex}.Infinite ∧ {n | z n ≠ apex}.Infinite}

/-- The space of the example. -/
abbrev Space := ↥X

/-- Coordinatewise homeomorphisms fixing the apex match two sequences with the same apex
pattern. -/
theorem exists_coord {z w : ℕ → Pt} (hzw : ∀ n, z n = apex ↔ w n = apex) :
    ∃ e : (ℕ → Pt) ≃ₜ (ℕ → Pt), e z = w ∧ ∀ y n, (e y n = apex ↔ y n = apex) := by
  have hmove : ∀ n, ∃ h : Pt ≃ₜ Pt, h (z n) = w n ∧ h apex = apex := fun n ↦ by
    by_cases hz : z n = apex
    · exact ⟨Homeomorph.refl _, by rw [hz, ((hzw n).mp hz)]; rfl, rfl⟩
    · exact exists_move hz fun hw ↦ hz ((hzw n).mpr hw)
  choose h hh using hmove
  refine ⟨Homeomorph.piCongrRight h, funext fun n ↦ (hh n).1, fun y n ↦ ?_⟩
  change h n (y n) = apex ↔ _
  constructor
  · intro e
    exact (h n).injective (e.trans (hh n).2.symm)
  · intro e
    rw [e, (hh n).2]

/-- A permutation of the coordinates. -/
def permHomeo (π : ℕ ≃ ℕ) : (ℕ → Pt) ≃ₜ (ℕ → Pt) where
  toFun z := z ∘ π
  invFun z := z ∘ π.symm
  left_inv z := funext fun n ↦ by simp
  right_inv z := funext fun n ↦ by simp
  continuous_toFun := continuous_pi fun n ↦ continuous_apply (π n)
  continuous_invFun := continuous_pi fun n ↦ continuous_apply (π.symm n)

/-- Two infinite coinfinite sets of naturals are matched by a permutation. -/
theorem exists_perm {A A' : Set ℕ} (hA : A.Infinite) (hAc : Aᶜ.Infinite) (hA' : A'.Infinite)
    (hA'c : A'ᶜ.Infinite) : ∃ π : ℕ ≃ ℕ, ∀ n, π n ∈ A ↔ n ∈ A' := by
  classical
  have := hA.to_subtype
  have := hAc.to_subtype
  have := hA'.to_subtype
  have := hA'c.to_subtype
  obtain ⟨e₁⟩ : Nonempty (A' ≃ A) :=
    Cardinal.eq.mp ((Cardinal.mk_eq_aleph0 _).trans (Cardinal.mk_eq_aleph0 _).symm)
  obtain ⟨e₂⟩ : Nonempty (↥A'ᶜ ≃ ↥Aᶜ) :=
    Cardinal.eq.mp ((Cardinal.mk_eq_aleph0 _).trans (Cardinal.mk_eq_aleph0 _).symm)
  refine ⟨((Equiv.sumCompl (· ∈ A')).symm.trans (Equiv.sumCongr e₁ e₂)).trans
    (Equiv.sumCompl (· ∈ A)), fun n ↦ ?_⟩
  by_cases hn : n ∈ A'
  · simp only [Equiv.trans_apply, Equiv.sumCompl_symm_apply_of_pos hn, Equiv.sumCongr_apply,
      Sum.map_inl, hn, iff_true]
    exact (e₁ ⟨n, hn⟩).property
  · simp only [Equiv.trans_apply, Equiv.sumCompl_symm_apply_of_neg hn, Equiv.sumCongr_apply,
      Sum.map_inr, hn, iff_false]
    exact (e₂ ⟨n, hn⟩).property

/-- Preimages under a permutation keep infiniteness. -/
theorem infinite_preimage (π : ℕ ≃ ℕ) (S : Set ℕ) : (π ⁻¹' S).Infinite ↔ S.Infinite := by
  rw [← Equiv.image_symm_eq_preimage]
  exact infinite_image_iff π.symm.injective.injOn

/-- The space is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace Space := by
  refine ⟨fun z w ↦ ?_⟩
  have hcz : {n | z.val n = apex}ᶜ = {n | z.val n ≠ apex} := rfl
  have hcw : {n | w.val n = apex}ᶜ = {n | w.val n ≠ apex} := rfl
  obtain ⟨π, hπ⟩ := exists_perm z.property.1 (hcz ▸ z.property.2) w.property.1 (hcw ▸ w.property.2)
  obtain ⟨e, he, hpat⟩ := exists_coord (z := z.val ∘ π) (w := w.val) fun n ↦ hπ n
  let F := (permHomeo π).trans e
  have hF : ∀ y n, (F y n = apex ↔ y (π n) = apex) := fun y n ↦ hpat _ n
  have hiff : ∀ y, y ∈ X ↔ F y ∈ X := by
    intro y
    have h1 : {n | F y n = apex} = π ⁻¹' {n | y n = apex} := by
      ext n
      exact hF y n
    have h2 : {n | F y n ≠ apex} = π ⁻¹' {n | y n ≠ apex} := by
      ext n
      exact not_congr (hF y n)
    simp only [X, mem_ofPred_eq, h1, h2, infinite_preimage]
  exact ⟨F.subtype hiff, Subtype.ext he⟩

/-- The point of height one at the origin of the Cantor set. -/
def one : Pt := ⟨(1, 0), ⟨zero_le_one, fun _ ↦ Or.inl rfl⟩⟩

/-- The point of height one at the `m`-th unit vector of the Cantor set. -/
def oneAt (m : ℕ) : Pt :=
  ⟨(1, fun n ↦ if n = m then 1 else 0), ⟨zero_le_one, fun n ↦ by by_cases h : n = m <;> simp [h]⟩⟩

/-- The points of height one differ from the apex. -/
theorem ne_apex_of_fst {p : Pt} (h : (p : E).1 = 1) : p ≠ apex := fun he ↦ by
  rw [eq_apex_iff] at he
  rw [he] at h
  exact zero_ne_one h

/-- The sequence alternating between `p` and the apex. -/
def alt (p : Pt) : ℕ → Pt := fun n ↦ if n % 2 = 0 then p else apex

/-- Alternating sequences lie in `X`. -/
theorem alt_mem {p : Pt} (hp : p ≠ apex) : alt p ∈ X := by
  refine ⟨(infinite_range_of_injective (f := fun k : ℕ ↦ 2 * k + 1)
    fun a b h ↦ by simpa using h).mono ?_,
    (infinite_range_of_injective (f := fun k : ℕ ↦ 2 * k) fun a b h ↦ by simpa using h).mono ?_⟩
  · rintro _ ⟨k, rfl⟩
    simp [alt, Nat.add_mod]
  · rintro _ ⟨k, rfl⟩
    simpa [alt] using hp

/-- The base point of the space. -/
def base : Space := ⟨alt one, alt_mem (ne_apex_of_fst rfl)⟩

/-- The space is nonempty. -/
instance : Nonempty Space := ⟨base⟩

/-- The local time of coordinate `n`. -/
def u (n : ℕ) (τ : ℝ) : ℝ := max 0 (min 1 ((τ - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1)))

/-- Local times are continuous. -/
theorem continuous_u (n : ℕ) : Continuous (u n) := by
  unfold u
  fun_prop

/-- At time zero nothing has moved. -/
theorem u_zero (n : ℕ) : u n 0 = 0 := by
  have h : (1 / 2 : ℝ) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have h2 : (0 : ℝ) < 2 ^ (n + 1) := by positivity
  have : (0 - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) h2.le
  simp only [u]
  rw [min_eq_right (this.trans zero_le_one), max_eq_left this]

/-- At time one every coordinate has finished. -/
theorem u_one (n : ℕ) : u n 1 = 1 := by
  have : (1 - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1) = 2 := by
    rw [sub_sub_cancel, pow_succ, ← mul_assoc, ← mul_pow]
    norm_num
  simp only [u, this]
  norm_num

/-- Before time one only finitely many coordinates have started to move. -/
theorem u_eventually {τ : ℝ} (hτ : τ < 1) : ∃ N, ∀ n ≥ N, u n τ = 0 := by
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (show 0 < 1 - τ by linarith)
    (show (1 / 2 : ℝ) < 1 by norm_num)
  refine ⟨N, fun n hn ↦ ?_⟩
  have hp : (1 / 2 : ℝ) ^ n ≤ (1 / 2) ^ N := pow_le_pow_of_le_one (by norm_num) (by norm_num) hn
  have h2 : (0 : ℝ) < 2 ^ (n + 1) := by positivity
  have : (τ - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) h2.le
  simp only [u]
  rw [min_eq_right (this.trans zero_le_one), max_eq_left this]

/-- Move linearly to the apex and then out to the target. -/
def γ (t : ℝ) (p q : E) : E := max 0 (1 - 2 * t) • p + max 0 (2 * t - 1) • q

/-- The motion stays in the cone. -/
theorem γ_mem (t : ℝ) {p q : E} (hp : p ∈ K) (hq : q ∈ K) : γ t p q ∈ K := by
  rcases le_total t (1 / 2) with h | h
  · have h0 : max 0 (2 * t - 1) = 0 := max_eq_left (by linarith)
    simp only [γ, h0, zero_smul, add_zero]
    exact smul_mem (le_max_left _ _) hp
  · have h0 : max 0 (1 - 2 * t) = 0 := max_eq_left (by linarith)
    simp only [γ, h0, zero_smul, zero_add]
    exact smul_mem (le_max_left _ _) hq

/-- The motion starts at the source. -/
theorem γ_zero (p q : E) : γ 0 p q = p := by
  norm_num [γ]

/-- The motion ends at the target. -/
theorem γ_one (p q : E) : γ 1 p q = q := by
  norm_num [γ]

/-- The motion is continuous. -/
theorem continuous_γ : Continuous fun x : ℝ × E × E ↦ γ x.1 x.2.1 x.2.2 := by
  unfold γ
  fun_prop

/-- The contraction at time `τ`. -/
def contr (τ : ℝ) (z w : ℕ → Pt) : ℕ → Pt :=
  fun n ↦ ⟨γ (u n τ) (z n) (w n), γ_mem _ (z n).property (w n).property⟩

/-- The contraction keeps sequences in `X`. -/
theorem contr_mem {τ : ℝ} (hτ : τ ≤ 1) {z w : ℕ → Pt} (hz : z ∈ X) (hw : w ∈ X) :
    contr τ z w ∈ X := by
  rcases hτ.lt_or_eq with hτ | rfl
  · obtain ⟨N, hN⟩ := u_eventually hτ
    have he : ∀ n ≥ N, contr τ z w n = z n := fun n hn ↦ by
      refine Subtype.ext ?_
      change γ (u n τ) _ _ = _
      rw [hN n hn, γ_zero]
    refine ⟨(hz.1.sdiff (finite_lt_nat N)).mono fun n hn ↦ ?_,
      (hz.2.sdiff (finite_lt_nat N)).mono fun n hn ↦ ?_⟩
    · have : N ≤ n := not_lt.mp hn.2
      exact (he n this).trans hn.1
    · have : N ≤ n := not_lt.mp hn.2
      exact fun h ↦ hn.1 ((he n this).symm.trans h)
  · have he : contr 1 z w = w := funext fun n ↦ Subtype.ext (by
      change γ (u n 1) _ _ = _
      rw [u_one, γ_one])
    rw [he]
    exact hw

/-- The contraction of the space to the base point. -/
def contraction : ContinuousMap.Homotopy (ContinuousMap.id Space) (ContinuousMap.const Space base)
    where
  toFun x := ⟨contr x.1 x.2.val base.val, contr_mem x.1.property.2 x.2.property base.property⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun n ↦ Continuous.subtype_mk ?_ _) _
    exact continuous_γ.comp (((continuous_u n).comp (continuous_subtypeVal.comp
      continuous_fst)).prodMk ((continuous_subtypeVal.comp ((continuous_apply n).comp
      (continuous_subtypeVal.comp continuous_snd))).prodMk continuous_const))
  map_zero_left z := by
    refine Subtype.ext (funext fun n ↦ Subtype.ext ?_)
    change γ (u n 0) _ _ = _
    rw [u_zero, γ_zero]
    rfl
  map_one_left z := by
    refine Subtype.ext (funext fun n ↦ Subtype.ext ?_)
    change γ (u n 1) _ _ = _
    rw [u_one, γ_one]
    rfl

/-- The space is contractible. -/
theorem contractibleSpace : ContractibleSpace Space := by
  rw [contractible_iff_id_nullhomotopic]
  exact ⟨base, ⟨contraction⟩⟩

/-- The sequences alternating between `oneAt m` and the apex converge to `base`. -/
theorem tendsto_alt : Tendsto (fun m ↦ (⟨alt (oneAt m), alt_mem (ne_apex_of_fst rfl)⟩ : Space))
    atTop (𝓝 base) := by
  refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun n ↦ ?_)
  by_cases hn : n % 2 = 0
  · simp only [alt, hn, ↓reduceIte, base]
    refine tendsto_subtype_rng.mpr (Prod.tendsto_iff _ _ |>.mpr ⟨tendsto_const_nhds,
      tendsto_pi_nhds.mpr fun k ↦ ?_⟩)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with m hm
    simp [one, oneAt, hm.ne]
  · simp only [alt, hn, ↓reduceIte, base]
    exact tendsto_const_nhds

/-- The space is not locally path-connected. -/
theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace Space := by
  intro hlpc
  let W : Set Space := {y | 0 < ((y.val 0 : Pt) : E).1}
  have hWo : IsOpen W := isOpen_lt continuous_const
    (continuous_fst.comp (continuous_subtypeVal.comp ((continuous_apply 0).comp
      continuous_subtypeVal)))
  have hbW : base ∈ W := by
    change (0 : ℝ) < ((alt one 0 : Pt) : E).1
    simp [alt, one]
  obtain ⟨V, ⟨hVn, hVpc⟩, hVW⟩ := (hlpc.path_connected_basis base).mem_iff.mp
    (hWo.mem_nhds hbW)
  obtain ⟨m, hm⟩ := (tendsto_alt.eventually hVn).exists
  obtain ⟨γp, hγp⟩ := hVpc.joinedIn base (mem_of_mem_nhds hVn) _ hm
  let f : I → ℝ := fun t ↦ ((γp t).val 0 : E).2 m - ((γp t).val 0 : E).1 / 2
  have hf : Continuous f := by
    have hc : Continuous fun t ↦ ((γp t).val 0 : E) :=
      continuous_subtypeVal.comp ((continuous_apply 0).comp
        (continuous_subtypeVal.comp γp.continuous))
    exact ((continuous_apply m).comp (continuous_snd.comp hc)).sub
      ((continuous_fst.comp hc).div_const 2)
  have hf0 : f 0 < 0 := by
    simp only [f, Path.source]
    simp [base, alt, one]
  have hf1 : 0 < f 1 := by
    simp only [f, Path.target]
    norm_num [alt, oneAt]
  obtain ⟨t, ht⟩ := intermediate_value_univ 0 1 hf ⟨hf0.le, hf1.le⟩
  have htW : γp t ∈ W := hVW (hγp t)
  have hs : 0 < ((γp t).val 0 : E).1 := htW
  simp only [f] at ht
  rcases ((γp t).val 0).property.2 m with h | h <;> rw [h] at ht <;> linarith

end TopologyByExample.ConeSeq

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.DiscreteNat
section _Consolidated_009

/-!
# The countably infinite discrete space

Mathlib's `ℕ` carries the discrete topology. Most of its properties are Mathlib instances; this
file records two negative facts.

## Main statements

* `TopologyByExample.DiscreteNat.not_preconnectedSpace`: the space is not connected (it is
  nontrivial and totally disconnected).
* `TopologyByExample.DiscreteNat.not_countablyCompactSpace`: the space is not countably compact
  (it is Lindelöf and not compact).

## Tags

discrete space, natural numbers

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.DiscreteNat

/-- The discrete space `ℕ` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace ℕ := not_preconnectedSpace_of_nontrivial

/-- The discrete natural numbers are not countably compact: they are Lindelöf and not
compact. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace ℕ := fun _ ↦
  not_compactSpace_iff.2 (inferInstance : NoncompactSpace ℕ) LindelofSpace.compactSpace

end TopologyByExample.DiscreteNat

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.Earring
section _Consolidated_010

/-!
# The Hawaiian earring

For `n : ℕ` let `Cₙ` be the circle in the plane with centre `(1 / (n + 1), 0)` and radius
`1 / (n + 1)`. All of them pass through the origin. The *Hawaiian earring* is their union, with
the subspace topology of the plane.

Writing a point of `Cₙ` as `(x, ±√(2 r x - x²))` with `r = 1 / (n + 1)` and `0 ≤ x ≤ 2 r` shows that
the earring is the image of a compact set, hence compact, and that each point is joined to the
origin along a half of its circle on which `x` only decreases. So the earring is path connected, and
the sets of its points with `x < δ` form a base of path connected neighbourhoods of the origin. Away
from the origin, the inversion `q ↦ q / ‖q‖²` (for the Euclidean norm) carries `Cₙ` minus the origin
onto the vertical line `x = (n + 1) / 2`, and these lines are at distance at least `1 / 2` from one
another; so near any other point the earring is an arc. Hence the earring is locally path connected.

## Main definitions

* `TopologyByExample.Earring.circle`: the circle `Cₙ`.
* `TopologyByExample.Earring.earring`, `TopologyByExample.HawaiianEarring`: the earring.

## Main statements

* `TopologyByExample.Earring.isCompact_earring`: the earring is a compact subset of the plane.
* `TopologyByExample.Earring.eventually_circle_subset`: the circles converge to the origin.
* `TopologyByExample.HawaiianEarring.instCompactSpace`,
  `TopologyByExample.HawaiianEarring.pathPreconnectedSpace`,
  `TopologyByExample.HawaiianEarring.instLocallyPathConnectedSpace`,
  `TopologyByExample.HawaiianEarring.not_finite`.

## Tags

Hawaiian earring, shrinking wedge of circles, locally path connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace Metric

namespace TopologyByExample

namespace Earring

/-- The radius `1 / (n + 1)` of the `n`-th circle. -/
noncomputable def radius (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The radii are positive. -/
theorem radius_pos (n : ℕ) : 0 < radius n := by unfold radius; positivity

/-- The radii are at most `1`. -/
theorem radius_le_one (n : ℕ) : radius n ≤ 1 :=
  (div_le_one (by positivity)).2 (by linarith [n.cast_nonneg' (α := ℝ)])

/-- The radius lies in the set `{0} ∪ {1 / (n + 1)}` of abscissae of the teeth of the comb. -/
theorem radius_mem_teeth (n : ℕ) : radius n ∈ CombSpace.teeth := CombSpace.one_div_succ_mem_teeth n

/-- The `n`-th circle: centre `(radius n, 0)` and radius `radius n`. -/
def circle (n : ℕ) : Set (ℝ × ℝ) := {p | (p.1 - radius n) ^ 2 + p.2 ^ 2 = radius n ^ 2}

/-- The Hawaiian earring: the union of the circles. -/
def earring : Set (ℝ × ℝ) := ⋃ n, circle n

/-- A point lies on the `n`-th circle if and only if `x² + y² = 2 r x`. -/
theorem mem_circle_iff {n : ℕ} {p : ℝ × ℝ} :
    p ∈ circle n ↔ p.1 ^ 2 + p.2 ^ 2 = 2 * radius n * p.1 := by
  simp only [circle, mem_ofPred_eq]
  constructor <;> intro h <;> linarith

/-- The origin lies on every circle. -/
theorem zero_mem_circle (n : ℕ) : ((0 : ℝ), (0 : ℝ)) ∈ circle n := by
  simp [circle]

/-- The origin lies on the earring. -/
theorem zero_mem_earring : ((0 : ℝ), (0 : ℝ)) ∈ earring := mem_iUnion.2 ⟨0, zero_mem_circle 0⟩

/-- The abscissa of a point of the `n`-th circle lies in `[0, 2 r]`. -/
theorem fst_mem_Icc {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ circle n) : p.1 ∈ Icc 0 (2 * radius n) := by
  rw [mem_circle_iff] at hp
  have hr := radius_pos n
  constructor <;> nlinarith [sq_nonneg p.2, sq_nonneg p.1]

/-- The point of abscissa `x` on the upper (`σ = 1`) or lower (`σ = -1`) half of the circle of
radius `s` through the origin centred on the horizontal axis. -/
noncomputable def arc (s σ x : ℝ) : ℝ × ℝ := (x, σ * √(2 * s * x - x ^ 2))

/-- The half-circle map is continuous in `x`. -/
theorem continuous_arc (s σ : ℝ) : Continuous (arc s σ) := by
  unfold arc
  fun_prop

/-- The half-circle map is jointly continuous in the radius and the abscissa. -/
theorem continuous_arc_uncurry (σ : ℝ) : Continuous fun q : ℝ × ℝ ↦ arc q.2 σ q.1 := by
  unfold arc
  fun_prop

/-- At abscissa `0` both half-circles are at the origin. -/
theorem arc_zero (s σ : ℝ) : arc s σ 0 = (0, 0) := by simp [arc]

/-- For `x ∈ [0, 2 r]` and `σ = ±1`, the point `arc r σ x` lies on the circle of radius `r`. -/
theorem arc_mem_circle {n : ℕ} {σ x : ℝ} (hσ : σ = 1 ∨ σ = -1) (hx : x ∈ Icc 0 (2 * radius n)) :
    arc (radius n) σ x ∈ circle n := by
  have h0 : 0 ≤ 2 * radius n * x - x ^ 2 := by nlinarith [hx.1, hx.2]
  have hσ2 : σ ^ 2 = 1 := by rcases hσ with rfl | rfl <;> norm_num
  simp only [circle, arc, mem_ofPred_eq, mul_pow, Real.sq_sqrt h0, hσ2]
  ring

/-- Every point of the `n`-th circle lies on its upper or lower half. -/
theorem exists_arc {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ circle n) :
    ∃ σ : ℝ, (σ = 1 ∨ σ = -1) ∧ p = arc (radius n) σ p.1 := by
  have h : 2 * radius n * p.1 - p.1 ^ 2 = p.2 ^ 2 := by rw [mem_circle_iff] at hp; linarith
  rcases le_total 0 p.2 with h2 | h2
  · refine ⟨1, Or.inl rfl, Prod.ext rfl ?_⟩
    simp [arc, h, Real.sqrt_sq h2]
  · refine ⟨-1, Or.inr rfl, Prod.ext rfl ?_⟩
    simp [arc, h, Real.sqrt_sq_eq_abs, abs_of_nonpos h2]

/-- A point of the `n`-th circle is joined to the origin, inside the part of the earring to the
left of any line `x = δ` that the point lies to the left of, along a half of its circle. -/
theorem joinedIn_zero {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ circle n) {δ : ℝ} (hδ : p.1 < δ) :
    JoinedIn (earring ∩ {q | q.1 < δ}) p (0, 0) := by
  obtain ⟨σ, hσ, hpσ⟩ := exists_arc hp
  have hx := fst_mem_Icc hp
  have hA : IsPathConnected (arc (radius n) σ '' Icc 0 p.1) :=
    ((convex_Icc 0 p.1).isPathConnected (nonempty_Icc.2 hx.1)).image (continuous_arc _ _)
  refine (hA.joinedIn p ⟨p.1, ⟨hx.1, le_rfl⟩, hpσ.symm⟩ _ ⟨0, ⟨le_rfl, hx.1⟩, arc_zero _ _⟩).mono ?_
  rintro _ ⟨x, hx', rfl⟩
  exact ⟨mem_iUnion.2 ⟨n, arc_mem_circle hσ ⟨hx'.1, hx'.2.trans hx.2⟩⟩, hx'.2.trans_lt hδ⟩

/-- The part of the earring to the left of the line `x = δ`, for `δ > 0`, is path connected. -/
theorem isPathConnected_inter_lt {δ : ℝ} (hδ : 0 < δ) :
    IsPathConnected (earring ∩ {q | q.1 < δ}) := by
  have key : ∀ p ∈ earring ∩ {q | q.1 < δ}, JoinedIn (earring ∩ {q | q.1 < δ}) p (0, 0) := by
    rintro p ⟨hp, hpδ⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    exact joinedIn_zero hn hpδ
  exact isPathConnected_iff.2 ⟨⟨_, zero_mem_earring, hδ⟩,
    fun x hx y hy ↦ (key x hx).trans (key y hy).symm⟩

/-- The earring is path connected: every point is joined to the origin along half of its
circle. -/
theorem isPathConnected_earring : IsPathConnected earring := by
  have key : ∀ p ∈ earring, JoinedIn earring p (0, 0) := by
    intro p hp
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    exact (joinedIn_zero hn (lt_add_one p.1)).mono inter_subset_left
  exact isPathConnected_iff.2 ⟨⟨_, zero_mem_earring⟩,
    fun x hx y hy ↦ (key x hx).trans (key y hy).symm⟩

/-- The set of pairs `(x, s)` with `s` a radius or `0` and `0 ≤ x ≤ 2 s`. -/
def params : Set (ℝ × ℝ) := {q | q.2 ∈ CombSpace.teeth ∧ 0 ≤ q.1 ∧ q.1 ≤ 2 * q.2}

/-- The parameter set is compact. -/
theorem isCompact_params : IsCompact params := by
  refine ((isCompact_Icc (a := (0 : ℝ)) (b := 2)).prod CombSpace.isCompact_teeth).of_isClosed_subset
    ?_ ?_
  · exact (CombSpace.isCompact_teeth.isClosed.preimage continuous_snd).inter
      ((isClosed_le continuous_const continuous_fst).inter
        (isClosed_le continuous_fst (continuous_const.mul continuous_snd)))
  · rintro q ⟨hq2, hq0, hq1⟩
    have := CombSpace.teeth_subset_Icc hq2
    exact ⟨⟨hq0, by linarith [this.2]⟩, hq2⟩

/-- The earring is the union of the images of the parameter set under the two half-circle maps. -/
theorem earring_eq : earring = (fun q : ℝ × ℝ ↦ arc q.2 1 q.1) '' params ∪
    (fun q : ℝ × ℝ ↦ arc q.2 (-1) q.1) '' params := by
  apply Subset.antisymm
  · intro p hp
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    obtain ⟨σ, hσ, hpσ⟩ := exists_arc hn
    have hq : (p.1, radius n) ∈ params :=
      ⟨radius_mem_teeth n, (fst_mem_Icc hn).1, (fst_mem_Icc hn).2⟩
    rcases hσ with rfl | rfl
    · exact Or.inl ⟨_, hq, hpσ.symm⟩
    · exact Or.inr ⟨_, hq, hpσ.symm⟩
  · have h : ∀ σ : ℝ, (σ = 1 ∨ σ = -1) → ∀ q ∈ params, arc q.2 σ q.1 ∈ earring := by
      rintro σ hσ ⟨x, s⟩ ⟨hs, hx0, hx1⟩
      rcases hs with rfl | ⟨n, rfl⟩
      · have hx : x = 0 := le_antisymm (by simpa using hx1) hx0
        subst hx
        rw [arc_zero]
        exact zero_mem_earring
      · exact mem_iUnion.2 ⟨n, arc_mem_circle hσ ⟨hx0, hx1⟩⟩
    rintro _ (⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩)
    · exact h 1 (Or.inl rfl) q hq
    · exact h (-1) (Or.inr rfl) q hq

/-- The earring is a compact subset of the plane. -/
theorem isCompact_earring : IsCompact earring :=
  earring_eq ▸ (isCompact_params.image (continuous_arc_uncurry 1)).union
    (isCompact_params.image (continuous_arc_uncurry (-1)))

/-- A point of the earring to the left of `x = δ`, where `δ ≤ ε` and `2 δ ≤ ε²`, lies within
distance `ε` of the origin. -/
theorem dist_zero_lt {p : ℝ × ℝ} (hp : p ∈ earring) {δ ε : ℝ} (hε : 0 < ε) (hδε : δ ≤ ε)
    (hδε' : 2 * δ ≤ ε ^ 2) (hpδ : p.1 < δ) : dist p (0, 0) < ε := by
  obtain ⟨n, hn⟩ := mem_iUnion.1 hp
  have hx := fst_mem_Icc hn
  have hc := mem_circle_iff.1 hn
  have hr := radius_le_one n
  have hr0 := radius_pos n
  have hy : p.2 ^ 2 < ε ^ 2 := by nlinarith [sq_nonneg p.1]
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero]
  exact max_lt (by rw [abs_of_nonneg hx.1]; linarith) (abs_lt_of_sq_lt_sq hy hε.le)

/-- The circles converge to the origin: every neighbourhood of the origin in the plane contains all
but finitely many of them. -/
theorem eventually_circle_subset {u : Set (ℝ × ℝ)} (hu : u ∈ 𝓝 ((0 : ℝ), (0 : ℝ))) :
    ∀ᶠ n in atTop, circle n ⊆ u := by
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hε)
  refine eventually_atTop.2 ⟨N, fun n hn p hp ↦ hball ?_⟩
  have hrN : radius n ≤ 1 / ((N : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
  have hx := fst_mem_Icc hp
  have hr0 := radius_pos n
  have hr : radius n < ε / 2 := by linarith
  have hy2 : p.2 ^ 2 ≤ radius n ^ 2 := by
    have := hp
    simp only [circle, mem_ofPred_eq] at this
    nlinarith [sq_nonneg (p.1 - radius n)]
  have hy : p.2 ^ 2 < ε ^ 2 := by nlinarith
  rw [mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero]
  exact max_lt (by rw [abs_of_nonneg hx.1]; linarith [hx.2]) (abs_lt_of_sq_lt_sq hy hε.le)

/-- Inversion in the unit circle, `q ↦ q / ‖q‖²` for the Euclidean norm (and `0 ↦ 0`). -/
noncomputable def inversion (q : ℝ × ℝ) : ℝ × ℝ :=
  (q.1 / (q.1 ^ 2 + q.2 ^ 2), q.2 / (q.1 ^ 2 + q.2 ^ 2))

/-- A nonzero point has nonzero squared Euclidean norm. -/
theorem normSq_ne_zero {q : ℝ × ℝ} (hq : q ≠ (0, 0)) : q.1 ^ 2 + q.2 ^ 2 ≠ 0 := by
  intro h
  have h1 : q.1 = 0 := by nlinarith [sq_nonneg q.1, sq_nonneg q.2]
  have h2 : q.2 = 0 := by nlinarith [sq_nonneg q.1, sq_nonneg q.2]
  exact hq (Prod.ext h1 h2)

/-- Inversion is continuous away from the origin. -/
theorem continuousAt_inversion {q : ℝ × ℝ} (hq : q ≠ (0, 0)) : ContinuousAt inversion q := by
  have h := normSq_ne_zero hq
  unfold inversion
  exact (continuous_fst.continuousAt.div (by fun_prop) h).prodMk
    (continuous_snd.continuousAt.div (by fun_prop) h)

/-- Inversion is an involution away from the origin. -/
theorem inversion_inversion {q : ℝ × ℝ} (hq : q ≠ (0, 0)) : inversion (inversion q) = q := by
  have h := normSq_ne_zero hq
  simp only [inversion]
  ext <;> field_simp

/-- Inversion carries a nonzero point of the `n`-th circle to the line `x = (n + 1) / 2`. -/
theorem inversion_fst {n : ℕ} {q : ℝ × ℝ} (hq : q ∈ circle n) (hq0 : q ≠ (0, 0)) :
    (inversion q).1 = ((n : ℝ) + 1) / 2 := by
  have h := normSq_ne_zero hq0
  have hc := mem_circle_iff.1 hq
  have h1 : q.1 ≠ 0 := by
    intro h1
    exact h (by rw [hc, h1, mul_zero])
  simp only [inversion, hc, radius]
  field_simp

/-- The point of the `n`-th circle corresponding under inversion to the point `((n + 1) / 2, y)`
of the line `x = (n + 1) / 2`. -/
noncomputable def lineMap (n : ℕ) (y : ℝ) : ℝ × ℝ := inversion (((n : ℝ) + 1) / 2, y)

/-- The map `lineMap n` is continuous. -/
theorem continuous_lineMap (n : ℕ) : Continuous (lineMap n) := by
  have h : ∀ y : ℝ, (((n : ℝ) + 1) / 2) ^ 2 + y ^ 2 ≠ 0 := fun y ↦ by positivity
  unfold lineMap inversion
  exact (continuous_const.div (by fun_prop) h).prodMk (continuous_id.div (by fun_prop) h)

/-- The map `lineMap n` takes values in the `n`-th circle. -/
theorem lineMap_mem_circle (n : ℕ) (y : ℝ) : lineMap n y ∈ circle n := by
  have h : (((n : ℝ) + 1) / 2) ^ 2 + y ^ 2 ≠ 0 := by positivity
  rw [mem_circle_iff]
  simp only [lineMap, inversion, radius]
  field_simp

/-- A nonzero point of the `n`-th circle is the image under `lineMap n` of the second coordinate
of its inversion. -/
theorem eq_lineMap {n : ℕ} {q : ℝ × ℝ} (hq : q ∈ circle n) (hq0 : q ≠ (0, 0)) :
    q = lineMap n (inversion q).2 := by
  rw [lineMap, ← inversion_fst hq hq0, ← inversion_inversion hq0]
  simp only [inversion_inversion hq0]

end Earring

open Earring

/-- The Hawaiian earring: the subspace `Earring.earring` of the plane. -/
abbrev HawaiianEarring : Type := Earring.earring

namespace HawaiianEarring

/-- The origin, the common point of the circles. -/
def origin : HawaiianEarring := ⟨(0, 0), zero_mem_earring⟩

/-- The earring is nonempty. -/
instance : Nonempty HawaiianEarring := ⟨origin⟩

/-- The earring is compact. -/
instance instCompactSpace : CompactSpace HawaiianEarring :=
  isCompact_iff_compactSpace.1 isCompact_earring

/-- The earring is metrizable. -/
theorem metrizableSpace : MetrizableSpace HawaiianEarring := inferInstance

/-- The earring is path connected (in Mathlib's sense, which includes nonemptiness). -/
instance instPathConnectedSpace : PathConnectedSpace HawaiianEarring :=
  isPathConnected_iff_pathConnectedSpace.1 isPathConnected_earring

/-- Any two points of the earring are joined by a path. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace HawaiianEarring := inferInstance

/-- The earring is locally path connected. At the origin, the points with `x < δ` form a path
connected neighbourhood inside any given ball when `δ` is small. At any other point `p`, on the
`n`-th circle, inversion carries the earring near `p` onto the line `x = (n + 1) / 2` near the
inverse of `p`, since the other lines are at distance at least `1 / 2`; the images of small
intervals of that line are path connected neighbourhoods of `p`. -/
instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace HawaiianEarring := by
  refine ⟨fun x ↦ hasBasis_self.2 fun t ht ↦ ?_⟩
  obtain ⟨u, hu, hut⟩ := (mem_nhds_subtype _ _ _).1 ht
  by_cases hx : (x : ℝ × ℝ) = (0, 0)
  · rw [hx] at hu
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
    set δ := min ε (ε ^ 2 / 2)
    have hδ : 0 < δ := lt_min hε (by positivity)
    refine ⟨((↑) : HawaiianEarring → ℝ × ℝ) ⁻¹' (earring ∩ {q | q.1 < δ}), ?_, ?_, ?_⟩
    · refine (mem_nhds_subtype _ _ _).2 ⟨{q | q.1 < δ}, ?_, fun y hy ↦ ⟨y.property, hy⟩⟩
      exact (isOpen_lt continuous_fst continuous_const).mem_nhds (by simp [hx, hδ])
    · exact (isPathConnected_inter_lt hδ).preimage_coe inter_subset_left
    · rintro y ⟨hy, hyδ⟩
      have h2δ : 2 * δ ≤ ε ^ 2 := by
        have := min_le_right ε (ε ^ 2 / 2)
        linarith
      exact hut (hball (dist_zero_lt hy hε (min_le_left _ _) h2δ hyδ))
  · obtain ⟨n, hn⟩ := mem_iUnion.1 x.property
    set w := inversion x
    obtain ⟨η, hη, hηu⟩ := Metric.mem_nhds_iff.1
      ((continuous_lineMap n).continuousAt.preimage_mem_nhds
        (show u ∈ 𝓝 (lineMap n w.2) from (eq_lineMap hn hx) ▸ hu))
    have hS : lineMap n '' ball w.2 η ⊆ earring := by
      rintro _ ⟨y, -, rfl⟩
      exact mem_iUnion.2 ⟨n, lineMap_mem_circle n y⟩
    refine ⟨((↑) : HawaiianEarring → ℝ × ℝ) ⁻¹' (lineMap n '' ball w.2 η), ?_, ?_, ?_⟩
    · refine (mem_nhds_subtype _ _ _).2 ⟨{q | q ≠ (0, 0)} ∩ inversion ⁻¹' ball w (min η (1 / 4)),
        inter_mem (isOpen_ne.mem_nhds hx)
          ((continuousAt_inversion hx).preimage_mem_nhds
            (ball_mem_nhds _ (lt_min hη (by norm_num)))),
        ?_⟩
      rintro y ⟨hy0, hyw⟩
      obtain ⟨m, hm⟩ := mem_iUnion.1 y.property
      rw [mem_preimage, mem_ball, Prod.dist_eq] at hyw
      have h1 : dist (inversion y).1 w.1 < 1 / 4 := (le_max_left _ _).trans_lt
        (hyw.trans_le (min_le_right _ _))
      have h2 : dist (inversion y).2 w.2 < η := (le_max_right _ _).trans_lt
        (hyw.trans_le (min_le_left _ _))
      rw [inversion_fst hm hy0, show w.1 = ((n : ℝ) + 1) / 2 from inversion_fst hn hx,
        Real.dist_eq, abs_lt] at h1
      have hmn : m = n := by
        have ha : (m : ℝ) < n + 1 := by linarith
        have hb : (n : ℝ) < m + 1 := by linarith
        have ha' : m < n + 1 := by exact_mod_cast ha
        have hb' : n < m + 1 := by exact_mod_cast hb
        omega
      subst hmn
      exact ⟨_, h2, (eq_lineMap hm hy0).symm⟩
    · exact (((convex_ball w.2 η).isPathConnected (nonempty_ball.2 hη)).image
        (continuous_lineMap n)).preimage_coe hS
    · rintro y ⟨z, hz, hzy⟩
      exact hut (show (y : ℝ × ℝ) ∈ u from hzy ▸ hηu hz)

/-- The earring is infinite: the points `(2 / (n + 1), 0)`, the points of the circles farthest
from the origin, are distinct. -/
theorem not_finite : ¬Finite HawaiianEarring := by
  intro h
  have hmem : ∀ n : ℕ, (2 * radius n, (0 : ℝ)) ∈ earring := fun n ↦
    mem_iUnion.2 ⟨n, by rw [mem_circle_iff]; ring⟩
  have hinj : Function.Injective fun n : ℕ ↦ (⟨_, hmem n⟩ : HawaiianEarring) := by
    intro a b hab
    have := congrArg (fun p : HawaiianEarring ↦ (p : ℝ × ℝ).1) hab
    simp only [radius] at this
    have h' : ((a : ℝ) + 1) = (b : ℝ) + 1 := by
      field_simp at this
      linarith
    exact_mod_cast add_right_cancel h'
  exact not_finite_iff_infinite.2 (Infinite.of_injective _ hinj) h

end HawaiianEarring

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.FiberApex
section _Consolidated_011

/-!
# A meagre space with the fixed-point property that is not a d-space

The space `TopologyByExample.FiberApex`.

Take `ℚ × ℕ∞`, where a neighbourhood of `(x, a)` contains all `(y, b)` with `y` near `x` and
`b ≥ a`, and adjoin an apex whose neighbourhoods contain all but finitely many fibres
`{y} × ℕ∞`. The fibres and the apex are closed nowhere dense sets, so the space is meagre and
not a Baire space. In a fibre the specialisation order is the order of `ℕ∞`: the finite levels
of a fibre form a directed set whose only upper bound is the top of the fibre, which is not in
their closure, so the space is not a d-space. Every neighbourhood of the apex meets every
nonempty open set, so the space is connected. A continuous self-map not fixing the apex sends
it into some fibre; points cannot be sent to other fibres (separate the two fibres by disjoint
strips), so the preimage of the fibre is clopen and the map sends everything into that fibre.
There it is monotone for the order of the complete lattice `ℕ∞`, and the Knaster–Tarski
theorem gives a fixed point.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- `ℚ × ℕ∞` with an apex. -/
def FiberApex : Type := Option (ℚ × ℕ∞)

namespace FiberApex

/-- The points of the fibres. -/
def e : ℚ × ℕ∞ → FiberApex := Option.some

/-- The apex. -/
def p : FiberApex := Option.none

theorem e_injective : Function.Injective e := Option.some_injective _

theorem e_ne_p (z : ℚ × ℕ∞) : e z ≠ p := Option.some_ne_none z

theorem eq_p_or_exists (w : FiberApex) : w = p ∨ ∃ x a, w = e (x, a) := by
  cases w with
  | none => exact .inl rfl
  | some z => exact .inr ⟨z.1, z.2, rfl⟩

instance : TopologicalSpace FiberApex where
  IsOpen O := (p ∈ O → ∃ F : Finset ℚ, ∀ x ∉ F, ∀ a, e (x, a) ∈ O) ∧
    ∀ x a, e (x, a) ∈ O → ∃ ε > (0 : ℚ), ∀ y, |y - x| < ε → ∀ b, a ≤ b → e (y, b) ∈ O
  isOpen_univ := ⟨fun _ ↦ ⟨∅, fun _ _ _ ↦ mem_univ _⟩,
    fun _ _ _ ↦ ⟨1, one_pos, fun _ _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter O W hO hW := by
    refine ⟨fun hp ↦ ?_, fun x a hx ↦ ?_⟩
    · obtain ⟨F, hF⟩ := hO.1 hp.1
      obtain ⟨G, hG⟩ := hW.1 hp.2
      exact ⟨F ∪ G, fun x hx a ↦ ⟨hF x (fun h ↦ hx (Finset.mem_union_left _ h)) a,
        hG x (fun h ↦ hx (Finset.mem_union_right _ h)) a⟩⟩
    · obtain ⟨ε, hε, hO'⟩ := hO.2 x a hx.1
      obtain ⟨δ, hδ, hW'⟩ := hW.2 x a hx.2
      exact ⟨min ε δ, lt_min hε hδ, fun y hy b hab ↦
        ⟨hO' y (hy.trans_le (min_le_left _ _)) b hab,
          hW' y (hy.trans_le (min_le_right _ _)) b hab⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨O, hO, hp⟩ ↦ ?_, fun x a ⟨O, hO, hx⟩ ↦ ?_⟩
    · obtain ⟨F, hF⟩ := (hS O hO).1 hp
      exact ⟨F, fun x hx a ↦ ⟨O, hO, hF x hx a⟩⟩
    · obtain ⟨ε, hε, hO'⟩ := (hS O hO).2 x a hx
      exact ⟨ε, hε, fun y hy b hab ↦ ⟨O, hO, hO' y hy b hab⟩⟩

/-- A strip around `x` above level `a`. -/
def strip (x δ : ℚ) (a : ℕ∞) : Set FiberApex := {w | ∃ y b, w = e (y, b) ∧ |y - x| < δ ∧ a ≤ b}

theorem isOpen_strip (x δ : ℚ) (a : ℕ∞) : IsOpen (strip x δ a) := by
  refine ⟨fun ⟨y, b, h, _⟩ ↦ (e_ne_p _ h.symm).elim, fun y b ⟨y', b', h, hy, hb⟩ ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 (e_injective h)
  refine ⟨δ - |y - x|, by linarith, fun z hz c hc ↦ ⟨z, c, rfl, ?_, hb.trans hc⟩⟩
  calc |z - x| = |(z - y) + (y - x)| := by ring_nf
    _ ≤ |z - y| + |y - x| := abs_add_le _ _
    _ < δ := by linarith

theorem mem_strip {x δ : ℚ} {a : ℕ∞} {y : ℚ} {b : ℕ∞} :
    e (y, b) ∈ strip x δ a ↔ |y - x| < δ ∧ a ≤ b := by
  constructor
  · rintro ⟨y', b', h, hy, hb⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 (e_injective h)
    exact ⟨hy, hb⟩
  · exact fun h ↦ ⟨y, b, rfl, h⟩

theorem p_notMem_strip (x δ : ℚ) (a : ℕ∞) : p ∉ strip x δ a :=
  fun ⟨_, _, h, _⟩ ↦ e_ne_p _ h.symm

/-- Every open set containing a fibre point contains top points of fibres outside any finite
set. -/
theorem exists_top_mem {O : Set FiberApex} (hO : IsOpen O) {x : ℚ} {a : ℕ∞}
    (hx : e (x, a) ∈ O) (F : Finset ℚ) : ∃ y ∉ F, e (y, ⊤) ∈ O := by
  obtain ⟨ε, hε, hO'⟩ := hO.2 x a hx
  let g : ℕ → ℚ := fun k ↦ x + ε / (k + 2)
  have hg : Function.Injective g := by
    intro k l h
    have h' : ε / ((k : ℚ) + 2) = ε / ((l : ℚ) + 2) := by simpa [g] using h
    rw [div_eq_div_iff (by positivity) (by positivity)] at h'
    have : (k : ℚ) = l := by nlinarith
    exact_mod_cast this
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ :=
    ((infinite_range_of_injective hg).sdiff F.finite_toSet).nonempty
  refine ⟨g k, hk, hO' _ ?_ ⊤ le_top⟩
  have hpos : 0 < ε / ((k : ℚ) + 2) := by positivity
  have hlt : ε / ((k : ℚ) + 2) < ε := div_lt_self hε (by linarith [k.cast_nonneg (α := ℚ)])
  simp only [g, add_sub_cancel_left, abs_of_pos hpos]
  exact hlt

theorem preconnectedSpace : PreconnectedSpace FiberApex := by
  have key : ∀ C : Set FiberApex, IsClopen C → p ∈ C → C = univ := by
    intro C hC hpC
    obtain ⟨F, hF⟩ := hC.isOpen.1 hpC
    rw [eq_univ_iff_forall]
    intro w
    rcases eq_p_or_exists w with rfl | ⟨x, a, rfl⟩
    · exact hpC
    · by_contra hw
      obtain ⟨y, hy, hyC⟩ := exists_top_mem hC.compl.isOpen (show e (x, a) ∈ Cᶜ from hw) F
      exact hyC (hF y hy ⊤)
  rw [preconnectedSpace_iff_clopen]
  intro C hC
  by_cases hpC : p ∈ C
  · exact Or.inr (key C hC hpC)
  · left
    simpa using key Cᶜ hC.compl hpC

/-- The fibre over `q`. -/
def fiber (q : ℚ) : Set FiberApex := range fun a ↦ e (q, a)

theorem isClosed_fiber (q : ℚ) : IsClosed (fiber q) := by
  refine ⟨fun _ ↦ ⟨{q}, fun x hx a ⟨b, hb⟩ ↦ ?_⟩, fun x a hx ↦ ?_⟩
  · exact hx (Finset.mem_singleton.2 (Prod.ext_iff.1 (e_injective hb)).1.symm)
  · have hxq : x ≠ q := fun h ↦ hx ⟨a, by rw [h]⟩
    refine ⟨|x - q|, abs_pos.2 (sub_ne_zero.2 hxq), fun y hy b _ ⟨c, hc⟩ ↦ ?_⟩
    have := (Prod.ext_iff.1 (e_injective hc)).1
    simp only at this
    subst this
    rw [abs_sub_comm] at hy
    exact lt_irrefl _ hy

theorem isClosed_p : IsClosed ({p} : Set FiberApex) :=
  ⟨fun h ↦ (h rfl).elim, fun _ _ _ ↦ ⟨1, one_pos, fun _ _ _ _ h ↦ e_ne_p _ h⟩⟩

theorem isMeagre_univ : IsMeagre (univ : Set FiberApex) := by
  have hcover : (univ : Set FiberApex) ⊆ {p} ∪ ⋃ q, fiber q := by
    intro w _
    rcases eq_p_or_exists w with rfl | ⟨x, a, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr (mem_iUnion.2 ⟨x, a, rfl⟩)
  refine IsMeagre.mono hcover (IsMeagre.union ?_ (isMeagre_iUnion fun q ↦ ?_))
  · refine IsNowhereDense.isMeagre (isClosed_p.isNowhereDense_iff.2 ?_)
    rw [interior_eq_empty_iff_dense_compl, dense_iff_inter_open]
    intro O hO ⟨w, hw⟩
    rcases eq_p_or_exists w with rfl | ⟨x, a, rfl⟩
    · obtain ⟨F, hF⟩ := hO.1 hw
      obtain ⟨x, hx⟩ := Infinite.exists_notMem_finset F
      exact ⟨e (x, 0), hF x hx 0, e_ne_p _⟩
    · exact ⟨e (x, a), hw, e_ne_p _⟩
  · refine IsNowhereDense.isMeagre ((isClosed_fiber q).isNowhereDense_iff.2 ?_)
    rw [interior_eq_empty_iff_dense_compl, dense_iff_inter_open]
    intro O hO ⟨w, hw⟩
    rcases eq_p_or_exists w with rfl | ⟨x, a, rfl⟩
    · exact ⟨p, hw, fun ⟨a, ha⟩ ↦ e_ne_p _ ha⟩
    · obtain ⟨y, hy, hyO⟩ := exists_top_mem hO hw {q}
      refine ⟨e (y, ⊤), hyO, fun ⟨b, hb⟩ ↦ hy ?_⟩
      exact Finset.mem_singleton.2 (Prod.ext_iff.1 (e_injective hb)).1.symm

theorem not_baireSpace : ¬ BaireSpace FiberApex := fun _ ↦
  not_isMeagre_of_isOpen isOpen_univ ⟨p, mem_univ _⟩ isMeagre_univ

theorem specLE_e {x y : ℚ} {a b : ℕ∞} (h : SpecLE (e (x, a)) (e (y, b))) : x = y ∧ a ≤ b := by
  rw [specLE_iff_forall_isOpen] at h
  by_cases hxy : x = y
  · refine ⟨hxy, ?_⟩
    have := h _ (isOpen_strip x 1 a) (mem_strip.2 ⟨by simp, le_rfl⟩)
    exact (mem_strip.1 this).2
  · exfalso
    have := h _ (isOpen_strip x |y - x| a)
      (mem_strip.2 ⟨by simpa using sub_ne_zero.2 (Ne.symm hxy), le_rfl⟩)
    exact lt_irrefl _ (mem_strip.1 this).1

theorem specLE_e_of_le {x : ℚ} {a b : ℕ∞} (h : a ≤ b) : SpecLE (e (x, a)) (e (x, b)) := by
  rw [specLE_iff_forall_isOpen]
  intro O hO hx
  obtain ⟨ε, hε, hO'⟩ := hO.2 x a hx
  exact hO' x (by simpa using hε) b h

theorem not_dSpace : ¬ DSpace FiberApex := by
  intro h
  let D : Set FiberApex := range fun n : ℕ ↦ e (0, (n : ℕ∞))
  obtain ⟨s, ⟨hub, -⟩, hs⟩ := h.exists_lub_and_mem_closure D ⟨_, ⟨0, rfl⟩⟩ (by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    refine ⟨e (0, ((max m n : ℕ) : ℕ∞)), ⟨max m n, rfl⟩, specLE_e_of_le ?_, specLE_e_of_le ?_⟩
    · exact_mod_cast le_max_left m n
    · exact_mod_cast le_max_right m n)
  rcases eq_p_or_exists s with rfl | ⟨y, b, rfl⟩
  · have := (specLE_iff_forall_isOpen.1 (hub _ ⟨0, rfl⟩)) _ (isOpen_strip 0 1 0)
      (mem_strip.2 ⟨by simp, le_rfl⟩)
    exact p_notMem_strip _ _ _ this
  · have hb : ∀ n : ℕ, (n : ℕ∞) ≤ b := fun n ↦ (specLE_e (hub _ ⟨n, rfl⟩)).2
    have hy : (0 : ℚ) = y := (specLE_e (hub _ ⟨0, rfl⟩)).1
    subst hy
    have hbtop : b = ⊤ := by
      by_contra hne
      obtain ⟨m, rfl⟩ := ENat.ne_top_iff_exists.1 hne
      have := hb (m + 1)
      norm_cast at this
      omega
    subst hbtop
    obtain ⟨_, hn, ⟨n, rfl⟩⟩ := mem_closure_iff.1 hs _ (isOpen_strip 0 1 ⊤)
      (mem_strip.2 ⟨by simp, le_rfl⟩)
    exact ENat.natCast_ne_top n (top_le_iff.1 (mem_strip.1 hn).2)

theorem fixedPointProperty : FixedPointProperty FiberApex := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases eq_p_or_exists (f p) with hfp | ⟨q, α, hq⟩
  · exact ⟨p, hfp⟩
  have himage : ∀ w, f w = p ∨ f w ∈ fiber q := by
    intro w
    rcases eq_p_or_exists (f w) with h | ⟨y, b, hy⟩
    · exact Or.inl h
    by_cases hyq : y = q
    · exact Or.inr ⟨b, by rw [hy, hyq]⟩
    exfalso
    set δ := |y - q| / 2
    have hδ : 0 < δ := by positivity
    have hpU : p ∈ f ⁻¹' strip q δ 0 := by
      change f p ∈ strip q δ 0
      rw [hq]
      exact mem_strip.2 ⟨by simpa using hδ, zero_le⟩
    obtain ⟨F, hF⟩ := ((isOpen_strip q δ 0).preimage hf).1 hpU
    have hwV : f w ∈ strip y δ 0 := hy ▸ mem_strip.2 ⟨by simpa using hδ, zero_le⟩
    rcases eq_p_or_exists w with rfl | ⟨x, a, rfl⟩
    · rw [hq] at hy
      exact hyq (Prod.ext_iff.1 (e_injective hy)).1.symm
    obtain ⟨z, hz, hzV⟩ := exists_top_mem ((isOpen_strip y δ 0).preimage hf) hwV F
    have hzU := hF z hz ⊤
    obtain ⟨⟨z₁, c₁⟩, hzeq⟩ : ∃ zc, f (e (z, ⊤)) = e zc := by
      rcases eq_p_or_exists (f (e (z, ⊤))) with h | ⟨z₁, c₁, h⟩
      · exact (p_notMem_strip q δ 0 (h ▸ hzU)).elim
      · exact ⟨(z₁, c₁), h⟩
    have h₁ := (mem_strip.1 (show e (z₁, c₁) ∈ strip q δ 0 from hzeq ▸ hzU)).1
    have h₂ := (mem_strip.1 (show e (z₁, c₁) ∈ strip y δ 0 from hzeq ▸ hzV)).1
    have : |y - q| ≤ |z₁ - q| + |z₁ - y| := by
      calc |y - q| = |(z₁ - q) - (z₁ - y)| := by ring_nf
        _ ≤ |z₁ - q| + |z₁ - y| := abs_sub _ _
    have hδdef : δ = |y - q| / 2 := rfl
    linarith
  have hclopen : IsClopen (f ⁻¹' fiber q) := by
    refine ⟨(isClosed_fiber q).preimage hf, ?_⟩
    have : f ⁻¹' fiber q = (f ⁻¹' {p})ᶜ := by
      ext w
      simp only [mem_preimage, mem_singleton_iff, mem_compl_iff]
      rcases himage w with h | h
      · rw [h]
        exact ⟨fun ⟨a, ha⟩ ↦ (e_ne_p _ ha).elim, fun h' ↦ (h' rfl).elim⟩
      · obtain ⟨a, ha⟩ := h
        rw [← ha]
        exact ⟨fun _ ↦ e_ne_p _, fun _ ↦ ⟨a, rfl⟩⟩
    rw [this]
    exact (isClosed_p.preimage hf).isOpen_compl
  have := preconnectedSpace
  have huniv := hclopen.eq_univ ⟨p, α, hq.symm⟩
  have hfib : ∀ a : ℕ∞, f (e (q, a)) ∈ fiber q := by
    intro a
    have : e (q, a) ∈ f ⁻¹' fiber q := by
      rw [huniv]
      exact mem_univ _
    exact this
  choose g hg using hfib
  have hmono : Monotone g := by
    intro a b hab
    have := (specLE_e_of_le (x := q) hab)
    rw [specLE_iff_specializes] at this
    have h' := this.map hf
    rw [← specLE_iff_specializes, ← hg a, ← hg b] at h'
    exact (specLE_e h').2
  let G : ℕ∞ →o ℕ∞ := ⟨g, hmono⟩
  refine ⟨e (q, OrderHom.lfp G), ?_⟩
  rw [← hg]
  congr 2
  exact OrderHom.map_lfp G

end FiberApex

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.GadgetPoset
section _Consolidated_012

/-!
# A rigid poset over a well-order

Let `W` be a linearly ordered set. The poset `TopologyByExample.GadgetPoset W` has a point `v a`
for each `a : W` and, for each pair `a < b`, two points `m a b < v b` and `n a b < m a b`, with
also `n a b < v a`.

* Every point has finitely many points above it (`TopologyByExample.GadgetPoset.finite_Ici`).
* An order automorphism preserves the maximal points `v a`, the points `n a b` (minimal, not
  maximal) and the points `m a b` (neither). The gadget over a pair `a < b` records which of
  `v a`, `v b` is the larger, so when `W` is well-ordered the induced permutation of `W` is
  strictly monotone in both directions, hence the identity, and then the automorphism is the
  identity (`TopologyByExample.GadgetPoset.eq_refl`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- The points of the poset: a vertex `v a` for each `a`, and two points `m a b`, `n a b` for each
pair `a < b`. -/
inductive GadgetPoset (W : Type) [LT W] : Type
  /-- The vertex attached to `a`. -/
  | v (a : W) : GadgetPoset W
  /-- The middle point of the pair `a < b`, below `v b`. -/
  | m (a b : W) (h : a < b) : GadgetPoset W
  /-- The bottom point of the pair `a < b`, below `m a b` and `v a`. -/
  | n (a b : W) (h : a < b) : GadgetPoset W

namespace GadgetPoset

variable {W : Type} [LinearOrder W]

/-- The order relation of `GadgetPoset W`. -/
def le : GadgetPoset W → GadgetPoset W → Prop
  | .v a, .v b => a = b
  | .m _ b _, .v c => b = c
  | .m a b _, .m c d _ => a = c ∧ b = d
  | .n a b _, .v c => a = c ∨ b = c
  | .n a b _, .m c d _ => a = c ∧ b = d
  | .n a b _, .n c d _ => a = c ∧ b = d
  | _, _ => False

instance : PartialOrder (GadgetPoset W) where
  le := le
  le_refl x := by cases x <;> simp [le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp only [le, false_imp_iff] <;> grind
  le_antisymm x y := by
    cases x <;> cases y <;> simp only [le, false_imp_iff] <;> grind

theorem le_def {x y : GadgetPoset W} : x ≤ y ↔ le x y := Iff.rfl

/-- The indices involved in a point. -/
def support : GadgetPoset W → Set W
  | .v a => {a}
  | .m _ b _ => {b}
  | .n a b _ => {a, b}

theorem support_finite (x : GadgetPoset W) : x.support.Finite := by
  cases x <;> simp [support]

theorem finite_Ici (x : GadgetPoset W) : (Ici x).Finite := by
  cases x with
  | v a =>
    refine (Set.finite_singleton (v a)).subset fun y hy ↦ ?_
    cases y <;> simp_all [le_def, le]
  | m a b h =>
    refine (Set.toFinite {m a b h, v b}).subset fun y hy ↦ ?_
    cases y <;> simp_all [le_def, le]
  | n a b h =>
    refine (Set.toFinite {n a b h, m a b h, v a, v b}).subset fun y hy ↦ ?_
    cases y <;> simp_all [le_def, le, eq_comm]

theorem isMax_iff (x : GadgetPoset W) : IsMax x ↔ ∃ a, x = v a := by
  constructor
  · intro hx
    cases x with
    | v a => exact ⟨a, rfl⟩
    | m a b h => exact absurd (hx (show m a b h ≤ v b from rfl)) (by simp [le_def, le])
    | n a b h => exact absurd (hx (show n a b h ≤ v a from Or.inl rfl)) (by simp [le_def, le])
  · rintro ⟨a, rfl⟩ y hy
    cases y <;> simp_all [le_def, le]

theorem isMin_n {a b : W} (h : a < b) : IsMin (n a b h) := by
  intro y hy
  cases y <;> simp_all [le_def, le]

theorem not_isMin_m {a b : W} (h : a < b) : ¬IsMin (m a b h) := fun hx ↦ by
  simpa [le_def, le] using hx (show n a b h ≤ m a b h from ⟨rfl, rfl⟩)

/-- An order automorphism sends the point `m a b` to a point `m c d`. -/
theorem exists_m (e : GadgetPoset W ≃o GadgetPoset W) {a b : W} (h : a < b) :
    ∃ c d h', e (m a b h) = m c d h' := by
  have h1 : ¬IsMax (e (m a b h)) := by
    rw [e.isMax_apply, isMax_iff]; simp
  have h2 : ¬IsMin (e (m a b h)) := by
    rw [e.isMin_apply]; exact not_isMin_m h
  generalize e (m a b h) = y at h1 h2
  cases y with
  | v c => exact absurd ((isMax_iff _).2 ⟨c, rfl⟩) h1
  | m c d h' => exact ⟨c, d, h', rfl⟩
  | n c d h' => exact absurd (isMin_n h') h2

/-- An order automorphism sends the point `n a b` to a point `n c d`. -/
theorem exists_n (e : GadgetPoset W ≃o GadgetPoset W) {a b : W} (h : a < b) :
    ∃ c d h', e (n a b h) = n c d h' := by
  have h1 : ¬IsMax (e (n a b h)) := by
    rw [e.isMax_apply, isMax_iff]; simp
  have h2 : IsMin (e (n a b h)) := by
    rw [e.isMin_apply]; exact isMin_n h
  generalize e (n a b h) = y at h1 h2
  cases y with
  | v c => exact absurd ((isMax_iff _).2 ⟨c, rfl⟩) h1
  | m c d h' => exact absurd h2 (not_isMin_m h')
  | n c d h' => exact ⟨c, d, h', rfl⟩

/-- An order automorphism sends each vertex to a vertex. -/
theorem exists_v (e : GadgetPoset W ≃o GadgetPoset W) (a : W) : ∃ c, e (v a) = v c :=
  (isMax_iff _).1 ((e.isMax_apply).2 ((isMax_iff _).2 ⟨a, rfl⟩))

/-- If `e` fixes the vertices `v a` and `v b`, it fixes `m a b` and `n a b`. Otherwise it still
respects the order of the indices of vertices. -/
theorem image_pair (e : GadgetPoset W ≃o GadgetPoset W) {a b c d : W} (h : a < b)
    (hc : e (v a) = v c) (hd : e (v b) = v d) :
    ∃ h' : c < d, e (m a b h) = m c d h' ∧ e (n a b h) = n c d h' := by
  obtain ⟨c₁, d₁, h₁, hm⟩ := exists_m e h
  obtain ⟨c₂, d₂, h₂, hn⟩ := exists_n e h
  have hnm : e (n a b h) ≤ e (m a b h) := e.monotone (show n a b h ≤ m a b h from ⟨rfl, rfl⟩)
  have hmv : e (m a b h) ≤ e (v b) := e.monotone (show m a b h ≤ v b from rfl)
  have hnv : e (n a b h) ≤ e (v a) := e.monotone (show n a b h ≤ v a from Or.inl rfl)
  rw [hm, hn] at hnm
  rw [hm, hd] at hmv
  rw [hn, hc] at hnv
  obtain ⟨hc₁, hd₁⟩ : c₂ = c₁ ∧ d₂ = d₁ := hnm
  have hd' : d₁ = d := hmv
  rcases (hnv : c₂ = c ∨ d₂ = c) with hc' | hc'
  · have e₁ : c₁ = c := hc₁ ▸ hc'
    have e₂ : d₂ = d := hd₁.trans hd'
    refine ⟨by subst e₁ hd'; exact h₁, by subst e₁ hd'; exact hm, by subst hc' e₂; exact hn⟩
  · have hcd : c = d := hc'.symm.trans (hd₁.trans hd')
    exact absurd (v.inj <| e.injective (hc.trans ((congrArg v hcd).trans hd.symm))) h.ne

variable [WellFoundedLT W]

/-- The only order automorphism of `GadgetPoset W` is the identity. -/
theorem eq_refl (e : GadgetPoset W ≃o GadgetPoset W) : e = OrderIso.refl _ := by
  choose σ hσ using exists_v e
  choose τ hτ using exists_v e.symm
  have hσm : StrictMono σ := fun a b h ↦ (image_pair e h (hσ a) (hσ b)).1
  have hτm : StrictMono τ := fun a b h ↦ (image_pair e.symm h (hτ a) (hτ b)).1
  have hτσ : ∀ a, τ (σ a) = a := fun a ↦ by
    have := hτ (σ a)
    rw [← hσ a, OrderIso.symm_apply_apply] at this
    exact (v.inj this).symm
  have hfix : ∀ a, e (v a) = v a := fun a ↦ by
    rw [hσ a, le_antisymm (by simpa [hτσ] using hτm.le_apply (x := σ a)) hσm.le_apply]
  ext x
  cases x with
  | v a => exact hfix a
  | m a b h => exact (image_pair e h (hfix a) (hfix b)).2.1
  | n a b h => exact (image_pair e h (hfix a) (hfix b)).2.2

end GadgetPoset

end TopologyByExample

end

end _Consolidated_012
