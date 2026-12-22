/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, UlteriorAI, jeremyfo, Lucas Wiman, Deklan Webster, Juliane Trianon Fraga,
  Vinicius de Oliveira Rodrigues
-/
module

public import Mathlib.Analysis.Normed.Group.Quotient
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.Logic.Encodable.Pi
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.TransfiniteIteration
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.Topology
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Tactic.Linter.HaveILetI
import Batteries.Linter.Basic
import Batteries.Linter.Misc
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.SparseTwin012`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.BaireMetricC
section _Consolidated_001

/-!
# The Baire space of weight continuum

The countable power `ℕ → WithDiscreteTopology ℝ` of the real numbers with the discrete topology.
Its row of properties follows from the transfer theorems of the countable power; this file proves
the results about its metric shown on its page:

* `TopologyByExample.BaireMetricC.exists_metricSpace_baireDist`: the Baire metric `baireDist`
  (distance `(1/2)^n` between distinct sequences, `n` the first index at which they differ) is a
  metric inducing the product topology;
* `TopologyByExample.BaireMetricC.baireDist_le_max`: it is an ultrametric.

Both come from Mathlib's `PiNat` metric on countable products of discrete spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology

namespace TopologyByExample

namespace BaireMetricC

/-- The space: sequences of reals, each coordinate carrying the discrete topology. -/
abbrev Space : Type := ℕ → WithDiscreteTopology ℝ

open scoped Classical in
/-- The Baire metric: the distance between distinct sequences is `(1/2)^n`, where `n` is the first
index at which they differ, and the distance from a sequence to itself is `0`. -/
noncomputable def baireDist (x y : Space) : ℝ :=
  if x = y then 0 else (1 / 2 : ℝ) ^ PiNat.firstDiff x y

attribute [local instance] PiNat.dist in
/-- `baireDist` is the distance `PiNat.dist` of Mathlib's metric on countable products of discrete
spaces. -/
theorem baireDist_eq_dist (x y : Space) : baireDist x y = dist x y := by
  by_cases h : x = y
  · subst h
    simp only [baireDist, ↓reduceIte, PiNat.dist_self]
  · simp only [baireDist, h, ↓reduceIte, one_div, inv_pow, PiNat.dist_eq_of_ne h]

/-- The Baire metric is a metric whose open sets are exactly those of the product topology: there
is a metric space structure on the sequences whose distance is `baireDist` and whose topology is
the product topology. -/
theorem exists_metricSpace_baireDist :
    ∃ m : MetricSpace Space, (∀ x y, m.dist x y = baireDist x y) ∧
      m.toUniformSpace.toTopologicalSpace = (inferInstance : TopologicalSpace Space) :=
  ⟨PiNat.metricSpace, fun x y ↦ (baireDist_eq_dist x y).symm, rfl⟩

/-- The Baire metric is an ultrametric: `d(x, z) ≤ max (d(x, y)) (d(y, z))`. -/
theorem baireDist_le_max (x y z : Space) :
    baireDist x z ≤ max (baireDist x y) (baireDist y z) := by
  simp only [baireDist_eq_dist]
  exact PiNat.dist_triangle_nonarch x y z

end BaireMetricC

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.BellLadderBoundedSpace
section _Consolidated_002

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
    simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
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
  simp only [positive, graph, decide_not, decide_eq_true_eq]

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
    · simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]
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
    · simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]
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
    | inl => simp only [Finset.notMem_empty] at hi
    | inr p =>
      obtain ⟨c, t⟩ := p
      by_cases hc : c < a
      · have hbc : b = c := by simpa only [hc, ↓reduceIte, Finset.mem_singleton] using hi
        exact hbc.symm ▸ hc
      · simp only [hc, ↓reduceIte, Finset.notMem_empty] at hi
  obtain ⟨s, hs⟩ := agree_graph hy F
  have hnew : ∀ i : {i // i ∈ F}, ∃ d : D,
      (∀ b t, i.val = .inr (b, t) → a ≤ b → d ∈ domainAt b) ∧
      d ∉ T ∧ (∀ b ∈ R, d ∉ domainAt b) := by
    rintro ⟨i, hi⟩
    cases i with
    | inl d =>
      obtain ⟨e, _, he, he'⟩ := domain_avoids R hR T
      exact ⟨e, by simp only [reduceCtorEq, IsEmpty.forall_iff, implies_true], he, he'⟩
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
    have hd : d ∈ T := Finset.mem_biUnion.mpr ⟨_, hi, by simp only [Finset.mem_singleton]⟩
    have hn : d ∉ E := fun h ↦ Finset.disjoint_left.mp hET h hd
    change decide (d ∉ s') = y (.inl d)
    simpa only [Finset.mem_union, hn, or_false, decide_not, Bool.not_eq_eq_eq_not, graph,
        s'] using hs (.inl d) hi
  | inr p =>
    obtain ⟨b, t⟩ := p
    by_cases hb : b < a
    · have hbR : b ∈ R := Finset.mem_biUnion.mpr ⟨.inr (b, t), hi, by simp [hb]⟩
      have heq : ∀ d ∈ domainAt b, decide (d ∉ s') = decide (d ∉ s) := by
        intro d hd
        have hn : d ∉ E := fun h ↦ hER b hbR d h hd
        simp only [Finset.mem_union, hn, or_false, decide_not, s']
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
        simpa only [he, not_true_eq_false, decide_false, hd', not_false_eq_true, decide_true,
            Bool.false_eq_true] using h (new i) hd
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
      simp only [cut, hlt, ↓reduceIte]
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
      simp only [cylinder, Finset.mem_image, Subtype.exists, exists_and_right, exists_eq_right,
          forall_exists_index, Sum.forall, Prod.forall, preimage_ofPred_eq, mem_ofPred_eq,
          Subtype.forall, V]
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
    simp only [positive, mem_ofPred_eq, cut, h, ↓reduceIte, Bool.false_eq_true] at hzpos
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
        simp only [cut, hn, ↓reduceIte, h]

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
    simp only [cylinder, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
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
    · exact ⟨∅, subset_rfl, finite_empty, by simpa only [sUnion_empty] using hcov⟩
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
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CosetTopologyGroup.Setup
section _Consolidated_003

/-!
# Coset topology Boolean group: the coset-generated topology `τ` on `ι → A`

Generic setup. A *generator family* is a family of continuous surjective-in-pairs homomorphisms
`ell X : (ι → A) →+ A` with `A` discrete. The `ρ`-closed sets are intersections of finite unions of
cosets of the kernels. The `τ`-closed sets are `F ∪ N` with `F` `ρ`-closed and `N` nowhere dense
for the product topology `σ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set
open scoped Pointwise

variable {ι A Gen : Type} [AddCommGroup A] [TopologicalSpace A]

/-- A generator family: homomorphisms `(ι → A) →+ A`, continuous for the product topology `σ`,
any two distinct ones jointly onto `A × A`. -/
structure Setup (ι A Gen : Type) [AddCommGroup A] [TopologicalSpace A] where
  /-- The generator functionals. -/
  ell : Gen → ((ι → A) →+ A)
  cont : ∀ X, Continuous (ell X)
  joint : ∀ X Y, X ≠ Y → Function.Surjective (fun v : ι → A => (ell X v, ell Y v))

/-- The underlying type of the space `X = (G, τ)`; the topology `τ` is the instance. -/
def Tau (_S : Setup ι A Gen) : Type := ι → A

namespace Setup

variable (S : Setup ι A Gen)

instance : AddCommGroup (Tau S) := inferInstanceAs (AddCommGroup (ι → A))

/-- The coset `c + ker (ell X)`, as a set in `ι → A`. -/
def coset (X : Gen) (c : ι → A) : Set (ι → A) := {v | S.ell X (v + c) = 0}

/-- Basic ρ-closed sets: finite unions of cosets of generators. -/
def IsBasic (s : Set (ι → A)) : Prop :=
  ∃ T : Finset (Gen × (ι → A)), s = ⋃ p ∈ T, S.coset p.1 p.2

/-- ρ-closed sets: intersections of (possibly empty) families of basic ρ-closed sets. -/
def IsRho (s : Set (ι → A)) : Prop :=
  ∃ B : Set (Set (ι → A)), (∀ b ∈ B, S.IsBasic b) ∧ s = ⋂₀ B

/-- τ-closed sets: `F ∪ N` with `F` ρ-closed and `N` σ-nowhere dense (σ = product topology). -/
def IsTauClosed (s : Set (ι → A)) : Prop :=
  ∃ F N : Set (ι → A), S.IsRho F ∧ IsNowhereDense N ∧ s = F ∪ N

theorem IsBasic.union {s t : Set (ι → A)} (hs : S.IsBasic s) (ht : S.IsBasic t) :
    S.IsBasic (s ∪ t) := by
  classical
  obtain ⟨T, rfl⟩ := hs
  obtain ⟨T', rfl⟩ := ht
  exact ⟨T ∪ T', by rw [Finset.set_biUnion_union]⟩

/-- A set is ρ-closed iff it is the intersection of its basic ρ-closed supersets. -/
theorem isRho_iff {s : Set (ι → A)} : S.IsRho s ↔ s = ⋂₀ {b | S.IsBasic b ∧ s ⊆ b} := by
  constructor
  · rintro ⟨B, hB, rfl⟩
    refine Subset.antisymm (fun x hx b hb => hb.2 hx) (fun x hx b hb => ?_)
    exact hx b ⟨hB b hb, sInter_subset_of_mem hb⟩
  · intro h
    exact ⟨{b | S.IsBasic b ∧ s ⊆ b}, fun _ hb => hb.1, h⟩

theorem IsRho.empty : S.IsRho ∅ :=
  ⟨{∅}, fun b hb => ⟨∅, by rw [mem_singleton_iff.1 hb]; simp⟩, by simp⟩

theorem IsRho.univ : S.IsRho univ := ⟨∅, by simp, by simp⟩

theorem IsRho.union {s t : Set (ι → A)} (hs : S.IsRho s) (ht : S.IsRho t) :
    S.IsRho (s ∪ t) := by
  obtain ⟨B, hB, rfl⟩ := hs
  obtain ⟨B', hB', rfl⟩ := ht
  refine ⟨(fun p => p.1 ∪ p.2) '' (B ×ˢ B'), ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact (hB _ hp.1).union S (hB' _ hp.2)
  · rw [sInter_union_sInter, sInter_image]

theorem IsRho.sInter {C : Set (Set (ι → A))} (h : ∀ s ∈ C, S.IsRho s) : S.IsRho (⋂₀ C) := by
  refine ⟨{b | S.IsBasic b ∧ ∃ s ∈ C, s ⊆ b}, fun b hb => hb.1, ?_⟩
  refine Subset.antisymm ?_ ?_
  · rintro x hx b ⟨-, s, hs, hsb⟩
    exact hsb (hx s hs)
  · intro x hx s hs
    rw [(S.isRho_iff).1 (h s hs)]
    exact fun b hb => hx b ⟨hb.1, s, hs, hb.2⟩

omit [AddCommGroup A] in
/-- Lemma 3.1: nowhere density is local for the product topology. -/
theorem nwd_local {M : Set (ι → A)} {J : Type} (U : J → Set (ι → A))
    (hU : ∀ j, IsOpen (U j)) (hcov : M ⊆ ⋃ j, U j) (h : ∀ j, IsNowhereDense (M ∩ U j)) :
    IsNowhereDense M := by
  rw [IsNowhereDense, eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨m, hmW, hmM⟩ : (interior (closure M) ∩ M).Nonempty :=
    mem_closure_iff.1 (interior_subset hx) _ isOpen_interior hx
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov hmM)
  have hsub : interior (closure M) ∩ U j ⊆ closure (M ∩ U j) := by
    intro y hy
    have := (hU j).inter_closure ⟨hy.2, interior_subset hy.1⟩
    rwa [inter_comm] at this
  have hm : m ∈ interior (closure (M ∩ U j)) :=
    interior_maximal hsub (isOpen_interior.inter (hU j)) ⟨hmW, hj⟩
  rw [h j] at hm
  exact hm

theorem IsTauClosed.empty : S.IsTauClosed ∅ :=
  ⟨∅, ∅, IsRho.empty S, isNowhereDense_empty, by simp only [Std.le_refl, sup_of_le_left]⟩
theorem IsTauClosed.univ : S.IsTauClosed univ :=
  ⟨Set.univ, ∅, IsRho.univ S, isNowhereDense_empty, by simp only [subset_univ, sup_of_le_left]⟩
theorem IsTauClosed.union {s t : Set (ι → A)} (hs : S.IsTauClosed s) (ht : S.IsTauClosed t) :
    S.IsTauClosed (s ∪ t) := by
  obtain ⟨F, N, hF, hN, rfl⟩ := hs
  obtain ⟨F', N', hF', hN', rfl⟩ := ht
  exact ⟨F ∪ F', N ∪ N', hF.union S hF', hN.union hN', union_union_union_comm _ _ _ _⟩
theorem coset_preimage_add (g : ι → A) (X : Gen) (c : ι → A) :
    (· + g) ⁻¹' S.coset X c = S.coset X (g + c) := by
  ext v
  simp only [coset, map_add, preimage_ofPred_eq, add_assoc, mem_ofPred_eq]

theorem IsBasic.preimage_add (g : ι → A) {s : Set (ι → A)} (h : S.IsBasic s) :
    S.IsBasic ((· + g) ⁻¹' s) := by
  classical
  obtain ⟨T, rfl⟩ := h
  refine ⟨T.image (fun p => (p.1, g + p.2)), ?_⟩
  simp only [preimage_iUnion, coset_preimage_add, Finset.set_biUnion_finset_image]

theorem IsRho.preimage_add (g : ι → A) {s : Set (ι → A)} (h : S.IsRho s) :
    S.IsRho ((· + g) ⁻¹' s) := by
  obtain ⟨B, hB, rfl⟩ := h
  refine ⟨(fun b => (· + g) ⁻¹' b) '' B, ?_, ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact (hB b hb).preimage_add S g
  · rw [preimage_sInter, sInter_image]

theorem ell_surjective [Nontrivial Gen] (X : Gen) : Function.Surjective (S.ell X) := by
  obtain ⟨Y, hY⟩ := exists_ne X
  intro a
  obtain ⟨v, hv⟩ := S.joint X Y hY.symm (a, 0)
  exact ⟨v, congrArg Prod.fst hv⟩

theorem coset_eq_vadd (X : Gen) (c : ι → A) :
    S.coset X c = (-c) +ᵥ ((S.ell X).ker : Set (ι → A)) := by
  ext v
  rw [mem_leftAddCoset_iff, neg_neg]
  simp only [coset, add_comm, map_add, mem_ofPred_eq, SetLike.mem_coe, AddMonoidHom.mem_ker]

/-- Lemma 3.3(a): every subset of a nowhere dense set is τ-closed. -/
theorem isTauClosed_of_subset_nwd {N M : Set (ι → A)} (hN : IsNowhereDense N) (h : M ⊆ N) :
    S.IsTauClosed M :=
  ⟨∅, M, IsRho.empty S, hN.mono h, by simp only [empty_subset, sup_of_le_right]⟩

variable [DiscreteTopology A]

theorem isClosed_coset (X : Gen) (c : ι → A) : IsClosed (S.coset X c) :=
  (isClosed_discrete ({0} : Set A)).preimage ((S.cont X).comp (continuous_id.add continuous_const))

theorem IsBasic.isClosed {s : Set (ι → A)} (h : S.IsBasic s) : IsClosed s := by
  obtain ⟨T, rfl⟩ := h
  exact isClosed_biUnion_finset fun p _ => S.isClosed_coset p.1 p.2

theorem IsRho.isClosed {s : Set (ι → A)} (h : S.IsRho s) : IsClosed s := by
  obtain ⟨B, hB, rfl⟩ := h
  exact isClosed_sInter fun b hb => (hB b hb).isClosed S

theorem IsTauClosed.sInter {C : Set (Set (ι → A))} (h : ∀ s ∈ C, S.IsTauClosed s) :
    S.IsTauClosed (⋂₀ C) := by
  choose! F N hF hN hs using h
  have hF' : S.IsRho (⋂₀ (F '' C)) := IsRho.sInter S (by
    rintro _ ⟨s, hs, rfl⟩
    exact hF s hs)
  have hsub : ⋂₀ (F '' C) ⊆ ⋂₀ C := fun x hx s hsC => by
    rw [hs s hsC]
    exact Or.inl (hx _ ⟨s, hsC, rfl⟩)
  refine ⟨_, ⋂₀ C \ ⋂₀ (F '' C), hF', ?_, (union_sdiff_cancel hsub).symm⟩
  refine nwd_local (J := C) (fun s => (F s)ᶜ) (fun s => ((hF s s.property).isClosed S).isOpen_compl)
    ?_ ?_
  · rintro x ⟨hxC, hxF⟩
    simp only [sInter_image, mem_iInter, not_forall] at hxF
    obtain ⟨s, hsC, hxs⟩ := hxF
    exact mem_iUnion.2 ⟨⟨s, hsC⟩, hxs⟩
  · rintro ⟨s, hsC⟩
    refine (hN s hsC).mono ?_
    rintro x ⟨⟨hxC, -⟩, hxF⟩
    have hx := hxC s hsC
    rw [hs s hsC] at hx
    exact hx.resolve_left hxF

/-- The topology `τ`. -/
@[instance_reducible]
def tauTopology : TopologicalSpace (ι → A) :=
  TopologicalSpace.ofClosed {s | S.IsTauClosed s} (IsTauClosed.empty S)
    (fun _ hC => IsTauClosed.sInter S hC) (fun _ hs _ ht => IsTauClosed.union S hs ht)

instance : TopologicalSpace (Tau S) := S.tauTopology

theorem isClosed_tau_iff {s : Set (Tau S)} : IsClosed s ↔ S.IsTauClosed (s : Set (ι → A)) := by
  rw [← isOpen_compl_iff]
  exact iff_of_eq (congrArg S.IsTauClosed (compl_compl (s : Set (ι → A))))

theorem IsTauClosed.preimage_add (g : ι → A) {s : Set (ι → A)} (h : S.IsTauClosed s) :
    S.IsTauClosed ((· + g) ⁻¹' s) := by
  obtain ⟨F, N, hF, hN, rfl⟩ := h
  refine ⟨_, _, hF.preimage_add S g, ?_, preimage_union⟩
  have := (Homeomorph.addRight (-g)).isInducing.isNowhereDense_image hN
  rwa [Homeomorph.coe_addRight, image_add_right, neg_neg] at this

theorem continuous_add_right_tau (g : Tau S) : Continuous (fun v : Tau S => v + g) :=
  continuous_iff_isClosed.2 fun _ hs =>
    (S.isClosed_tau_iff).2 (IsTauClosed.preimage_add S (g : ι → A) ((S.isClosed_tau_iff).1 hs))

/-- Translation by `g` is a homeomorphism of `(G, τ)`. -/
def translate (g : Tau S) : Tau S ≃ₜ Tau S where
  toEquiv := Equiv.addRight g
  continuous_toFun := S.continuous_add_right_tau g
  continuous_invFun := by
    simpa only [Equiv.invFun_as_coe, Equiv.addRight_symm,
        Equiv.coe_addRight] using S.continuous_add_right_tau (-g)

theorem translate_apply (g : Tau S) (v : Tau S) : S.translate g v = v + g := rfl

omit [AddCommGroup A] [DiscreteTopology A] in
/-- In `ι → A` with `ι` infinite and `A` nontrivial discrete, no singleton is open. -/
theorem not_isOpen_singleton [Infinite ι] [Nontrivial A] (d : ι → A) :
    ¬ IsOpen ({d} : Set (ι → A)) := by
  classical
  intro h
  have hd : ({d} : Set (ι → A)) ∈ nhds d := h.mem_nhds rfl
  rw [nhds_pi, Filter.mem_pi'] at hd
  obtain ⟨I, t, ht, hsub⟩ := hd
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset I
  obtain ⟨a, ha⟩ := exists_ne (d i)
  have hmem : Function.update d i a ∈ ({d} : Set (ι → A)) := by
    refine hsub fun j hj => ?_
    have hji : j ≠ i := fun e => hi (e ▸ hj)
    rw [Function.update_of_ne hji]
    exact mem_of_mem_nhds (ht j)
  have := congrFun (mem_singleton_iff.1 hmem) i
  rw [Function.update_self] at this
  exact ha this

omit [AddCommGroup A] in
/-- Lemma 3.3(b): σ-discrete sets are nowhere dense (needs no isolated points). -/
theorem nwd_of_discrete [Infinite ι] [Nontrivial A] {D : Set (ι → A)}
    (hD : DiscreteTopology D) : IsNowhereDense D := by
  rw [IsNowhereDense, eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨d, hdW, hdD⟩ : (interior (closure D) ∩ D).Nonempty :=
    mem_closure_iff.1 (interior_subset hx) _ isOpen_interior hx
  obtain ⟨U, hU, hUD⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨d, hdD⟩} : Set D))
  have hdU : d ∈ U := by
    have : (⟨d, hdD⟩ : D) ∈ Subtype.val ⁻¹' U := by rw [hUD]; rfl
    exact this
  have hDU : D ∩ U ⊆ {d} := by
    rintro y ⟨hyD, hyU⟩
    have : (⟨y, hyD⟩ : D) ∈ Subtype.val ⁻¹' U := hyU
    rw [hUD] at this
    exact congrArg Subtype.val this
  have hW : interior (closure D) ∩ U = {d} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.2 ⟨hdW, hdU⟩)
    intro y hy
    have := hU.inter_closure ⟨hy.2, interior_subset hy.1⟩
    rw [inter_comm] at this
    exact (closure_mono hDU).trans (closure_singleton).subset this
  exact not_isOpen_singleton d (hW ▸ isOpen_interior.inter hU)

omit [DiscreteTopology A] in
/-- Lemma 3.3(d) (Neumann): no finite union of generator cosets is everything. Needs ≥ 2 generators
and `A` infinite. -/
theorem finite_union_coset_ne_univ [Infinite A] [Nontrivial Gen] (T : Finset (Gen × (ι → A))) :
    (⋃ p ∈ T, S.coset p.1 p.2) ≠ univ := by
  intro h
  simp only [coset_eq_vadd] at h
  obtain ⟨p, -, hp⟩ := AddSubgroup.exists_finiteIndex_of_leftCoset_cover
    (H := fun p : Gen × (ι → A) => (S.ell p.1).ker) (g := fun p => -p.2) h
  apply hp.index_ne_zero
  rw [AddSubgroup.index_ker, AddMonoidHom.range_eq_top.2 (S.ell_surjective p.1)]
  simp [Nat.card_eq_zero_of_infinite]

end Setup

end TopologyByExample.CosetTopologyGroup

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.CountableCofinalityOrdinals
section _Consolidated_004

/-!
# The ordinals up to `ω₁ · ω` of countable cofinality

Let `X` be the subspace of the ordinal space consisting of the ordinals `α ≤ ω₁ · ω` of countable
cofinality: it is obtained from `ω₁ · ω + 1` by deleting the points `ω₁ · (n + 1)`, which have
cofinality `ω₁`. Then `X` is a Hausdorff, completely normal space (a subspace of a linearly
ordered space), it is sequentially compact, and it is not weakly locally compact.

* Every sequence of ordinals has a subsequence that is either nonincreasing, hence converging to
  its least value, or strictly increasing, hence converging to its supremum, which has countable
  cofinality and so lies in `X`.
* A compact neighbourhood of the top point `ω₁ · ω` would contain all points of `X` in some
  interval `(l, ω₁ · ω]`; being compact it is closed in the ordinals, so it would contain a
  deleted point `ω₁ · (n + 1) > l`, which is a limit of successor ordinals in that interval.

The space is defined in `Type 1` and then transported to a homeomorphic copy in `Type`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Ordinal Cardinal Order

namespace TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals

/-- The ordinals `α ≤ ω₁ · ω` of countable cofinality, as a set of ordinals. -/
def carrierSet : Set Ordinal.{0} := {α | α ≤ ω₁ * ω ∧ α.cof ≤ ℵ₀}

/-- Membership in `carrierSet`. -/
theorem mem_carrierSet {α : Ordinal.{0}} : α ∈ carrierSet ↔ α ≤ ω₁ * ω ∧ α.cof ≤ ℵ₀ := Iff.rfl

/-- The ordinals `α ≤ ω₁ · ω` of countable cofinality, with the subspace topology. -/
abbrev Big : Type 1 := carrierSet

/-- The ordinal `ω₁ · ω` has countable cofinality. -/
theorem cof_omega_one_mul_omega0 : (ω₁ * ω : Ordinal.{0}).cof = ℵ₀ := by
  rw [cof_mul (omega_pos 1).ne' isSuccLimit_omega0.isSuccPrelimit, cof_omega0]

/-- The top point `ω₁ · ω` of `Big`. -/
def top : Big := ⟨ω₁ * ω, le_rfl, cof_omega_one_mul_omega0.le⟩

/-- The points `ω₁ · (n + 1)` have uncountable cofinality. -/
theorem aleph0_lt_cof_omega_one_mul (n : ℕ) : ℵ₀ < (ω₁ * ((n : Ordinal.{0}) + 1)).cof := by
  rw [mul_add_one, cof_add _ (omega_pos 1).ne', cof_omega_one]
  exact aleph0_lt_aleph_one

/-- `Big` is sequentially compact. -/
theorem big_seqCompactSpace : SeqCompactSpace Big := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·)
    (fun n ↦ (x n : Ordinal.{0}))
  · -- a strictly increasing subsequence converges to its supremum
    set f : ℕ → Ordinal.{0} := fun n ↦ (x (g n) : Ordinal.{0})
    have hf : StrictMono f := fun m n h ↦ hg m n h
    have hmem : (⨆ n, f n) ∈ carrierSet :=
      ⟨Ordinal.iSup_le fun n ↦ (mem_carrierSet.mp (x (g n)).property).1,
        by rw [cof_iSup hf, cof_nat]⟩
    refine ⟨⟨_, hmem⟩, mem_univ _, g, g.strictMono, ?_⟩
    rw [tendsto_subtype_rng]
    exact tendsto_atTop_ciSup hf.monotone bddAbove_of_small
  · -- a nonincreasing subsequence is antitone and converges to its least value
    set f : ℕ → Ordinal.{0} := fun n ↦ (x (g n) : Ordinal.{0})
    have hf : Antitone f := fun m n h ↦ by
      rcases h.lt_or_eq with h | h
      · exact not_lt.mp (hg m n h)
      · rw [h]
    obtain ⟨k, hk⟩ : (⨅ n, f n) ∈ range f := csInf_mem (range_nonempty f)
    refine ⟨x (g k), mem_univ _, g, g.strictMono, ?_⟩
    rw [tendsto_subtype_rng]
    have := tendsto_atTop_ciInf hf (OrderBot.bddBelow _)
    rwa [← hk] at this

/-- The point `ω₁ · ω` has no compact neighbourhood in `Big`. -/
theorem big_not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Big := by
  intro h
  obtain ⟨K, hK, hKn⟩ := h.exists_compact_mem_nhds top
  obtain ⟨U, hU, hUK⟩ := (mem_nhds_subtype _ _ _).mp hKn
  obtain ⟨l, hl, hlU⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨0, mul_pos (omega_pos 1) omega0_pos⟩
  -- a deleted point `β = ω₁ · (n + 1)` above `l`
  have hω : (ω₁ : Ordinal.{0}) ≠ 0 := (omega_pos 1).ne'
  have hq : l / ω₁ < ω := (lt_mul_iff_div_lt hω).mp hl
  obtain ⟨n, hn⟩ := lt_omega0.mp hq
  set β : Ordinal.{0} := ω₁ * ((n : Ordinal.{0}) + 1) with hβ
  have hlβ : l < β := by
    have := lt_mul_succ_div l hω
    rwa [hn, succ_eq_add_one] at this
  have hβc : β < ω₁ * ω := by
    rw [hβ, mul_lt_mul_iff_right₀ (omega_pos 1)]
    exact_mod_cast natCast_lt_omega0 (n + 1)
  have hcof := aleph0_lt_cof_omega_one_mul n
  have hlim : IsSuccLimit β := one_lt_cof_iff.mp (one_lt_aleph0.trans hcof)
  -- `β` lies in the closure of the image of `K`
  have hcl : β ∈ closure (Subtype.val '' K) := by
    rw [mem_closure_iff_nhds]
    intro V hV
    obtain ⟨m, hm, hmV⟩ := exists_Ioc_subset_of_mem_nhds hV ⟨l, hlβ⟩
    set γ := max l m + 1
    have hγβ : γ < β := hlim.add_one_lt (max_lt hlβ hm)
    have hγl : l < γ := (le_max_left l m).trans_lt (lt_add_one _)
    have hγm : m < γ := (le_max_right l m).trans_lt (lt_add_one _)
    have hγX : γ ∈ carrierSet := ⟨(hγβ.trans hβc).le, by rw [cof_add_one]; exact one_le_aleph0⟩
    refine ⟨γ, hmV ⟨hγm, hγβ.le⟩, ⟨γ, hγX⟩, hUK ?_, rfl⟩
    exact hlU ⟨hγl, (hγβ.trans hβc).le⟩
  have hcomp : IsCompact (Subtype.val '' K) := hK.image continuous_subtypeVal
  obtain ⟨y, _, hy⟩ := hcomp.isClosed.closure_subset hcl
  have hy2 : (y : Ordinal.{0}) ∈ carrierSet := y.property
  have : β.cof ≤ ℵ₀ := hy ▸ (mem_carrierSet.mp hy2).2
  exact absurd hcof (not_lt.mpr this)

/-- `Big` is small, being a set of ordinals bounded by `ω₁ · ω`. -/
instance : Small.{0} Big :=
  small_subset (s := Iic (ω₁ * ω)) (t := carrierSet) fun _ h ↦ (mem_carrierSet.mp h).1

/-- A homeomorphic copy of `Big` in `Type`. -/
def Space : Type := Shrink.{0} Big

/-- The topology of `Space`, transported from `Big`. -/
instance : TopologicalSpace Space := TopologicalSpace.induced (equivShrink Big).symm inferInstance

/-- `Space` is homeomorphic to `Big`. -/
def homeomorph : Space ≃ₜ Big :=
  Equiv.toHomeomorphOfIsInducing (X := Space) (equivShrink Big).symm
    (Topology.IsInducing.induced _)

/-- `Space` is Hausdorff and completely normal, being a subspace of the ordinals. -/
instance : T5Space Space := homeomorph.isEmbedding.t5Space

/-- `Space` is sequentially compact. -/
instance : SeqCompactSpace Space := by
  have := big_seqCompactSpace
  refine ⟨?_⟩
  rw [homeomorph.isInducing.isSeqCompact_iff, image_univ, homeomorph.range_coe]
  exact isSeqCompact_univ

/-- `Space` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Space := fun _ ↦
  big_not_weaklyLocallyCompactSpace homeomorph.symm.isClosedEmbedding.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.GadgetPoset
section _Consolidated_005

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
  simpa only [le_def, le] using hx (show n a b h ≤ m a b h from ⟨rfl, rfl⟩)

/-- An order automorphism sends the point `m a b` to a point `m c d`. -/
theorem exists_m (e : GadgetPoset W ≃o GadgetPoset W) {a b : W} (h : a < b) :
    ∃ c d h', e (m a b h) = m c d h' := by
  have h1 : ¬IsMax (e (m a b h)) := by
    rw [e.isMax_apply, isMax_iff]; simp only [reduceCtorEq, exists_false, not_false_eq_true]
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
    rw [e.isMax_apply, isMax_iff]; simp only [reduceCtorEq, exists_false, not_false_eq_true]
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
    rw [hσ a, le_antisymm (by simpa only [hτσ] using hτm.le_apply (x := σ a)) hσm.le_apply]
  ext x
  cases x with
  | v a => exact hfix a
  | m a b h => exact (image_pair e h (hfix a) (hfix b)).2.1
  | n a b h => exact (image_pair e h (hfix a) (hfix b)).2.2

end GadgetPoset

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.Wallace.MathlibFoundations
section _Consolidated_006

/-!
# ZFC foundations used by the Wallace construction

This file records the parts of the set-theoretic and topological construction that can be
checked directly against mathlib.  In particular, it proves the ultrafilter extension step and
the basic facts about the initial topology generated by a family of circle-valued characters.

No declaration in this file is an axiom and no proof is omitted.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/MathlibFoundations.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; proofs repaired
for Mathlib API changes (`isTopologicalAddGroup_induced`, `supTransfiniteIterate_monotone`, `letI`
replaced by `let` in proofs); the statement of `transfiniteIterate_mono` now names
`supTransfiniteIterate`, Mathlib's new name for `transfiniteIterate`; upstream's `import Mathlib`
replaced by specific Mathlib imports; no other statement changed. For this repository's linters, the
`@[simp]` attribute was removed from `finsuppAddHomOfBasis_single_one` (`simp` now proves it) and
`transfiniteIterate_mono` marked `@[nolint unusedArguments]` (its `[OrderBot J]` and `[SuccOrder J]`
arguments are no longer used after Mathlib's change but are kept).

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology
open scoped Cardinal

universe u v w

namespace TopologyByExample.Wallace

noncomputable section

/-! ## Families with the finite-intersection property -/

/-- A family of sets has the finite-intersection property when every finite subfamily has
nonempty intersection.  The empty finite subfamily is included, so this also records that the
underlying type is nonempty whenever the property holds. -/
def HasFiniteIntersectionProperty {α : Type u} (𝒜 : Set (Set α)) : Prop :=
  ∀ T : Finset (Set α), (↑T : Set (Set α)) ⊆ 𝒜 →
    (⋂₀ (↑T : Set (Set α))).Nonempty

/-- The ultrafilter lemma in the exact finite-intersection form needed in the construction. -/
theorem exists_ultrafilter_extending_fip {α : Type u} {𝒜 : Set (Set α)}
    (h𝒜 : HasFiniteIntersectionProperty 𝒜) :
    ∃ p : Ultrafilter α, 𝒜 ⊆ (p : Filter α).sets :=
  Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty 𝒜 h𝒜

/-- If a finite-intersection family contains every cofinite set, its ultrafilter extension is
free (expressed by lying below the cofinite filter in the filter order). -/
theorem exists_free_ultrafilter_extending_fip {α : Type u} {𝒜 : Set (Set α)}
    (h𝒜 : HasFiniteIntersectionProperty 𝒜)
    (hcofinite : (cofinite : Filter α).sets ⊆ 𝒜) :
    ∃ p : Ultrafilter α,
      𝒜 ⊆ (p : Filter α).sets ∧ (p : Filter α) ≤ cofinite := by
  obtain ⟨p, hp⟩ := exists_ultrafilter_extending_fip h𝒜
  refine ⟨p, hp, ?_⟩
  intro s hs
  exact hp (hcofinite hs)

/-- Any proper filter extending the cofinite filter admits a free ultrafilter refinement. -/
theorem exists_free_ultrafilter_le_filter {α : Type u} (l : Filter α) [l.NeBot]
    (hl : l ≤ cofinite) :
    ∃ p : Ultrafilter α,
      (p : Filter α) ≤ l ∧ (p : Filter α) ≤ cofinite := by
  refine ⟨Ultrafilter.of l, Ultrafilter.of_le l, ?_⟩
  exact (Ultrafilter.of_le l).trans hl

/-- A filter below the cofinite filter contains no finite set. -/
theorem finite_not_mem_of_le_cofinite {α : Type u} {l : Filter α}
    [l.NeBot] (hl : l ≤ cofinite) {s : Set α} (hs : s.Finite) : s ∉ l := by
  intro hsl
  exact compl_notMem hsl (hl hs.compl_mem_cofinite)

/-! ## Characters of a free Abelian group -/

/-- The homomorphism out of a free Abelian group determined by its values on the standard
basis. -/
def finsuppAddHomOfBasis {ι : Type u} {A : Type v} [AddCommGroup A]
    (z : ι → A) : (ι →₀ ℤ) →+ A :=
  Finsupp.liftAddHom fun i => (zmultiplesHom A) (z i)

@[simp]
theorem finsuppAddHomOfBasis_single {ι : Type u} {A : Type v} [AddCommGroup A]
    (z : ι → A) (i : ι) (n : ℤ) :
    finsuppAddHomOfBasis z (Finsupp.single i n) = n • z i := by
  simp only [finsuppAddHomOfBasis, Finsupp.liftAddHom_apply, zmultiplesHom_apply, zero_smul,
      Finsupp.sum_single_index]

theorem finsuppAddHomOfBasis_single_one {ι : Type u} {A : Type v} [AddCommGroup A]
    (z : ι → A) (i : ι) :
    finsuppAddHomOfBasis z (Finsupp.single i 1) = z i := by
  simp only [finsuppAddHomOfBasis_single, one_smul]

/-! ## The initial topology generated by circle-valued characters -/

/-- The diagonal homomorphism associated to a family of characters. -/
def characterDiagonal {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) : G →+ (I → UnitAddCircle) where
  toFun x i := χ i x
  map_zero' := by ext i; simp only [map_zero, Pi.zero_apply]
  map_add' x y := by ext i; simp only [map_add, Pi.add_apply]

@[simp]
theorem characterDiagonal_apply {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) (x : G) (i : I) :
    characterDiagonal χ x i = χ i x :=
  rfl

/-- Point-separation stated at zero, the natural form for additive characters. -/
def CharactersSeparatePoints {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) : Prop :=
  ∀ x : G, (∀ i, χ i x = 0) → x = 0

theorem characterDiagonal_injective {G : Type u} {I : Type v} [AddGroup G]
    {χ : I → G →+ UnitAddCircle} (hχ : CharactersSeparatePoints χ) :
    Function.Injective (characterDiagonal χ) := by
  intro x y hxy
  apply sub_eq_zero.mp
  apply hχ (x - y)
  intro i
  have hi : χ i x = χ i y := by
    simpa only [characterDiagonal_apply] using congrFun hxy i
  rw [map_sub, hi, sub_self]

/-- The initial topology generated by all members of `χ`.  Equivalently, this is the topology
induced by the diagonal map into the corresponding power of the circle. -/
@[reducible]
def characterTopology {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) : TopologicalSpace G :=
  TopologicalSpace.induced (characterDiagonal χ) inferInstance

/-- The uniformity induced by the same diagonal map. -/
@[reducible]
def characterUniformSpace {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) : UniformSpace G :=
  UniformSpace.comap (characterDiagonal χ) inferInstance

theorem characterUniformSpace_toTopology {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) :
    (characterUniformSpace χ).toTopologicalSpace = characterTopology χ :=
  rfl

/-- The diagonal description really is the infimum of the topologies induced by the individual
characters. -/
theorem characterTopology_eq_iInf {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) :
    characterTopology χ =
      ⨅ i, TopologicalSpace.induced (χ i : G → UnitAddCircle) inferInstance := by
  change TopologicalSpace.induced (fun x i => χ i x) Pi.topologicalSpace = _
  exact induced_to_pi fun x i => χ i x

/-- Universal property of the initial character topology. -/
theorem le_characterTopology_iff {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) (t : TopologicalSpace G) :
    t ≤ characterTopology χ ↔
      ∀ i, @Continuous G UnitAddCircle t inferInstance (χ i) := by
  change t ≤ TopologicalSpace.induced (characterDiagonal χ) inferInstance ↔ _
  rw [← continuous_iff_le_induced]
  exact continuous_pi_iff

/-- Every generating character is continuous for the initial topology. -/
theorem continuous_character {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) (i : I) :
    @Continuous G UnitAddCircle (characterTopology χ) inferInstance (χ i) := by
  exact (le_characterTopology_iff χ (characterTopology χ)).1 le_rfl i

/-- The initial character topology is a topological group topology. -/
theorem characterTopology_isTopologicalAddGroup
    {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) :
    @IsTopologicalAddGroup G (characterTopology χ) _ := by
  exact isTopologicalAddGroup_induced (characterDiagonal χ)

/-- A point-separating family of characters makes its initial topology Hausdorff. -/
theorem characterTopology_t2Space
    {G : Type u} {I : Type v} [AddGroup G]
    {χ : I → G →+ UnitAddCircle} (hχ : CharactersSeparatePoints χ) :
    @T2Space G (characterTopology χ) := by
  let _ : TopologicalSpace G := characterTopology χ
  exact (characterDiagonal_injective hχ).isEmbedding_induced.t2Space

/-- The diagonal map is uniformly inducing for the pulled-back uniformity. -/
theorem characterDiagonal_isUniformInducing
    {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) :
    @IsUniformInducing G (I → UnitAddCircle)
      (characterUniformSpace χ) inferInstance (characterDiagonal χ) :=
  by
    let _ : UniformSpace G := characterUniformSpace χ
    exact ⟨rfl⟩

/-- The pulled-back character uniformity is totally bounded: it is induced from a compact
power of the circle.  This is the precise uniform-space content of precompactness here. -/
theorem characterUniformSpace_totallyBounded
    {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) :
    @TotallyBounded G (characterUniformSpace χ) Set.univ := by
  let _ : UniformSpace G := characterUniformSpace χ
  have htarget : TotallyBounded (Set.univ : Set (I → UnitAddCircle)) :=
    isCompact_univ.totallyBounded
  simpa only [
      preimage_univ] using totallyBounded_preimage (characterDiagonal_isUniformInducing χ) htarget

/-! ## Cardinal bookkeeping for the continuum-indexed free group -/

/-- The free Abelian group on `ℝ` has cardinality continuum. -/
theorem mk_continuumFreeAbelianGroup : #(ℝ →₀ ℤ) = 𝔠 := by
  rw [Cardinal.mk_finsupp_of_infinite, Cardinal.mk_real, Cardinal.mk_int]
  exact max_eq_left Cardinal.aleph0_le_continuum

/-- The collection of all sequences in the continuum-indexed free group still has cardinality
continuum. -/
theorem mk_continuumFreeAbelianGroup_sequences : #(ℕ → (ℝ →₀ ℤ)) = 𝔠 := by
  rw [Cardinal.mk_arrow, mk_continuumFreeAbelianGroup, Cardinal.mk_nat]
  simpa only [Cardinal.lift_id] using Cardinal.continuum_power_aleph0

/-- König's theorem gives the strict uncountable cofinality of the continuum.  This is the
precise fact used to bound a countable union of supports below the initial ordinal of `𝔠`. -/
theorem aleph0_lt_cof_continuum : ℵ₀ < (𝔠 : Cardinal).ord.cof := by
  rw [← Cardinal.two_power_aleph0]
  exact Cardinal.lt_cof_ord_power le_rfl (by simp only [Nat.one_lt_ofNat])

/-- A countable supremum of cardinals strictly below the continuum remains below the
continuum. -/
theorem iSup_nat_lt_continuum {f : ℕ → Cardinal.{0}}
    (hf : ∀ n, f n < 𝔠) : ⨆ n, f n < 𝔠 := by
  apply Cardinal.iSup_lt_of_lt_cof_ord
  · simpa only [Cardinal.mk_nat] using aleph0_lt_cof_continuum
  · exact hf

/-- Ordinal form of the same boundedness fact: countably many ordinals below the initial
ordinal of the continuum have supremum below it. -/
theorem iSup_nat_ordinal_lt_continuum {f : ℕ → Ordinal.{0}}
    (hf : ∀ n, f n < (𝔠 : Cardinal).ord) :
    ⨆ n, f n < (𝔠 : Cardinal).ord := by
  apply Ordinal.iSup_lt_of_lt_cof
  · simpa only [Cardinal.mk_nat] using aleph0_lt_cof_continuum
  · exact hf

/-- An explicit injective sequence in the free group, supported on one basis vector. -/
def basisRaySequence (r : ℝ) (n : ℕ) : ℝ →₀ ℤ :=
  Finsupp.single r (n : ℤ)

theorem basisRaySequence_injective (r : ℝ) :
    Function.Injective (basisRaySequence r) := by
  intro m n hmn
  have := congrArg (fun z : ℝ →₀ ℤ => z r) hmn
  simpa only [basisRaySequence, Finsupp.single_eq_same, Nat.cast_inj] using this

/-- Distinct basis vectors give distinct injective sequences. -/
theorem basisRaySequence_family_injective :
    Function.Injective (fun r : ℝ =>
      (⟨basisRaySequence r, basisRaySequence_injective r⟩ :
        {s : ℕ → (ℝ →₀ ℤ) // Function.Injective s})) := by
  intro r s hrs
  have hfun : basisRaySequence r = basisRaySequence s :=
    congrArg Subtype.val hrs
  have hzero := congrArg (fun q : ℕ → (ℝ →₀ ℤ) => q 1 r) hfun
  by_contra hrs'
  simp only [basisRaySequence, Nat.cast_one, Finsupp.single_eq_same, ne_eq, hrs',
      not_false_eq_true, Finsupp.single_eq_of_ne, one_ne_zero] at hzero

/-- Hence every subtype of sequences, in particular the injective sequences used by the paper,
has cardinality at most continuum. -/
theorem mk_injective_continuumFreeAbelianGroup_sequences_le :
    #({s : ℕ → (ℝ →₀ ℤ) // Function.Injective s}) ≤ 𝔠 := by
  exact (Cardinal.mk_subtype_le _).trans_eq mk_continuumFreeAbelianGroup_sequences

/-- The injective sequences in the continuum-indexed free group have cardinality exactly
continuum. -/
theorem mk_injective_continuumFreeAbelianGroup_sequences :
    #({s : ℕ → (ℝ →₀ ℤ) // Function.Injective s}) = 𝔠 := by
  apply le_antisymm mk_injective_continuumFreeAbelianGroup_sequences_le
  rw [← Cardinal.mk_real]
  exact Cardinal.mk_le_of_injective basisRaySequence_family_injective

/-- A genuine enumeration (equivalence), not merely a cardinal upper bound, of the injective
sequences by a continuum-sized index type. -/
def injectiveSequenceEnumeration :
    ℝ ≃ {s : ℕ → (ℝ →₀ ℤ) // Function.Injective s} :=
  Classical.choice <| Cardinal.eq.mp <|
    Cardinal.mk_real.trans mk_injective_continuumFreeAbelianGroup_sequences.symm

/-! ## A continuum-sized almost-disjoint family -/

/-- A concrete node on the binary tree: a level and the values below that level. -/
abbrev BinaryTreeNode := Σ n : ℕ, Fin n → Bool

/-- The length-`n` initial segment of a binary stream. -/
def binaryPrefix (x : ℕ → Bool) (n : ℕ) : BinaryTreeNode :=
  ⟨n, fun i => x i⟩

/-- The branch through the binary tree associated to a stream. -/
def binaryBranch (x : ℕ → Bool) : Set BinaryTreeNode :=
  Set.range (binaryPrefix x)

theorem binaryPrefix_injective (x : ℕ → Bool) :
    Function.Injective (binaryPrefix x) := by
  intro m n h
  exact congrArg Sigma.fst h

/-- Every branch is infinite. -/
theorem binaryBranch_infinite (x : ℕ → Bool) : (binaryBranch x).Infinite := by
  exact Set.infinite_range_of_injective (binaryPrefix_injective x)

/-- If two branches share a node at level `n`, then their streams agree below `n`. -/
theorem eq_on_Iio_of_binaryPrefix_eq {x y : ℕ → Bool} {m n : ℕ}
    (h : binaryPrefix x m = binaryPrefix y n) :
    m = n ∧ ∀ k < m, x k = y k := by
  have hmn : m = n := congrArg Sigma.fst h
  subst n
  refine ⟨rfl, ?_⟩
  have hfun : (fun i : Fin m => x i) = fun i : Fin m => y i :=
    eq_of_heq (Sigma.mk.inj_iff.mp h).2
  intro k hk
  exact congrFun hfun ⟨k, hk⟩

/-- Distinct binary streams define branches with finite intersection. -/
theorem binaryBranch_inter_finite {x y : ℕ → Bool} (hxy : x ≠ y) :
    (binaryBranch x ∩ binaryBranch y).Finite := by
  obtain ⟨k, hk⟩ : ∃ k, x k ≠ y k := by
    simpa only [Function.ne_iff] using hxy
  refine (Set.finite_Iic k).image (binaryPrefix x) |>.subset ?_
  intro z hz
  rcases hz.1 with ⟨m, rfl⟩
  rcases hz.2 with ⟨n, hmn⟩
  have hmn' := (eq_on_Iio_of_binaryPrefix_eq hmn).1
  subst n
  refine ⟨m, ?_, rfl⟩
  by_contra hmk
  have hkm : k < m := Nat.lt_of_not_ge hmk
  exact hk ((eq_on_Iio_of_binaryPrefix_eq hmn).2 k hkm).symm

/-- The branch assignment is injective. -/
theorem binaryBranch_injective : Function.Injective binaryBranch := by
  intro x y hxy
  by_contra hne
  have hfinite := binaryBranch_inter_finite hne
  rw [hxy, inter_self] at hfinite
  exact (binaryBranch_infinite y) hfinite

/-- The concrete almost-disjoint family of binary-tree branches has cardinality continuum. -/
theorem mk_binaryBranch_family : #(Set.range binaryBranch) = 𝔠 := by
  rw [Cardinal.mk_range_eq binaryBranch binaryBranch_injective, Cardinal.mk_arrow,
    Cardinal.mk_bool, Cardinal.mk_nat]
  simp only [Cardinal.lift_id, Cardinal.two_power_aleph0]

/-- A packaged continuum-sized almost-disjoint family: every member is infinite, distinct
members have finite intersection, and the family itself has cardinality continuum. -/
theorem binaryBranch_family_spec :
    (∀ A ∈ Set.range binaryBranch, A.Infinite) ∧
    ((Set.range binaryBranch).Pairwise fun A B => (A ∩ B).Finite) ∧
    #(Set.range binaryBranch) = 𝔠 := by
  refine ⟨?_, ?_, mk_binaryBranch_family⟩
  · rintro A ⟨x, rfl⟩
    exact binaryBranch_infinite x
  · rintro A ⟨x, rfl⟩ B ⟨y, rfl⟩ hAB
    apply binaryBranch_inter_finite
    intro hxy
    exact hAB (congrArg binaryBranch hxy)

/-- The binary-tree node type used above is countable. -/
theorem binaryTreeNode_countable : Countable BinaryTreeNode :=
  inferInstance

/-- The binary-tree node type is infinite. -/
theorem binaryTreeNode_infinite : Infinite BinaryTreeNode :=
  Infinite.of_injective (binaryPrefix fun _ => false)
    (binaryPrefix_injective fun _ => false)

/-- A fixed identification of the countably infinite binary tree with `ℕ`. -/
def binaryTreeNodeEquivNat : BinaryTreeNode ≃ ℕ := by
  letI : Infinite BinaryTreeNode := binaryTreeNode_infinite
  letI : Denumerable BinaryTreeNode :=
    Denumerable.ofEncodableOfInfinite BinaryTreeNode
  exact Denumerable.eqv BinaryTreeNode

/-- The same branch family, transported to an almost-disjoint family literally on `ℕ`. -/
def binaryBranchOnNat (x : ℕ → Bool) : Set ℕ :=
  binaryTreeNodeEquivNat '' binaryBranch x

theorem binaryBranchOnNat_infinite (x : ℕ → Bool) :
    (binaryBranchOnNat x).Infinite := by
  exact (binaryBranch_infinite x).image binaryTreeNodeEquivNat.injective.injOn

theorem binaryBranchOnNat_inter_finite {x y : ℕ → Bool} (hxy : x ≠ y) :
    (binaryBranchOnNat x ∩ binaryBranchOnNat y).Finite := by
  change (binaryTreeNodeEquivNat '' binaryBranch x ∩
    binaryTreeNodeEquivNat '' binaryBranch y).Finite
  rw [← Set.image_inter binaryTreeNodeEquivNat.injective]
  exact (binaryBranch_inter_finite hxy).image binaryTreeNodeEquivNat

theorem binaryBranchOnNat_injective : Function.Injective binaryBranchOnNat :=
  binaryTreeNodeEquivNat.injective.image_injective.comp binaryBranch_injective

/-- Standard ZFC form: there is an explicit almost-disjoint family on `ℕ` of cardinality
continuum. -/
theorem binaryBranchOnNat_family_spec :
    (∀ A ∈ Set.range binaryBranchOnNat, A.Infinite) ∧
    ((Set.range binaryBranchOnNat).Pairwise fun A B => (A ∩ B).Finite) ∧
    #(Set.range binaryBranchOnNat) = 𝔠 := by
  refine ⟨?_, ?_, ?_⟩
  · rintro A ⟨x, rfl⟩
    exact binaryBranchOnNat_infinite x
  · rintro A ⟨x, rfl⟩ B ⟨y, rfl⟩ hAB
    apply binaryBranchOnNat_inter_finite
    intro hxy
    exact hAB (congrArg binaryBranchOnNat hxy)
  · rw [Cardinal.mk_range_eq binaryBranchOnNat binaryBranchOnNat_injective,
      Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
    simp only [Cardinal.lift_id, Cardinal.two_power_aleph0]

/-! ## A reusable transfinite-iteration fact -/

/-- Inflationary transfinite iteration is monotone in the ordinal-like index.  This records the
mathlib recursion principle used for monotone bookkeeping constructions. -/
@[nolint unusedArguments]
theorem transfiniteIterate_mono
    {L : Type u} [CompleteLattice L]
    {J : Type v} [LinearOrder J] [OrderBot J] [SuccOrder J] [WellFoundedLT J]
    (φ : L → L) (x : L) (hφ : ∀ y, y ≤ φ y) :
    Monotone (fun j : J => supTransfiniteIterate φ j x) :=
  supTransfiniteIterate_monotone (φ := φ) (i₀ := x) hφ

end

end TopologyByExample.Wallace

end
end _Consolidated_006
