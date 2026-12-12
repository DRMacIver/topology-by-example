/-
Copyright (c) 2026 Guillaume Baud and the Left to Solve contributors, 2026 David R. MacIver.
All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: UlteriorAI, jeremyfo, David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Separation.Regular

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
