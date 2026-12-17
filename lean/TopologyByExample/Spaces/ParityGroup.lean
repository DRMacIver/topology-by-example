/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.Topology.Defs.Sequences
public import Mathlib.Topology.Separation.Regular
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Data.ZMod.Basic

/-!
# A Fréchet–Urysohn group of even finitely supported functions that is not normal

Take coordinates `K`: a marker `m`, rows `row i` (`i : ℝ`), columns `col n` (`n : ℕ`) and cells
`cell i n`. Let `E` be the group of finitely supported `x : K → ZMod 2` whose coordinate sum is
`0`, with the product topology of discrete factors.

* `E` is a topological group, and it is Fréchet–Urysohn (hence radial): a point in the closure of
  a set is the limit of points of the set chosen to agree with it on the supports of all earlier
  choices.
* The sets `A = {e_m + e_row i}` and `B = {e_m + e_col n}` are closed and disjoint in `E`; the only
  other candidate limit point `e_m` has odd coordinate sum.
* They cannot be separated: points `e_m + e_row i + e_col n + e_cell i n` lie near `A` for large
  `n`, and near `B` for all but finitely many `i`, and uncountably many rows share a bound.

The declarations are in the namespace `TopologyByExample.ParityGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ParityGroup

/-- The coordinates. -/
inductive K : Type where
  /-- The marker. -/
  | m : K
  /-- A row. -/
  | row (i : ℝ) : K
  /-- A column. -/
  | col (n : ℕ) : K
  /-- A cell. -/
  | cell (i : ℝ) (n : ℕ) : K

noncomputable instance : DecidableEq K := Classical.decEq K

/-- Finitely supported vectors with coordinate sum zero. -/
def E : AddSubgroup (K → ZMod 2) where
  carrier := {x | ∃ s : Finset K, (∀ k ∉ s, x k = 0) ∧ ∑ k ∈ s, x k = 0}
  zero_mem' := ⟨∅, fun _ _ ↦ rfl, by simp⟩
  add_mem' := by
    rintro x y ⟨s, hs, hs0⟩ ⟨t, ht, ht0⟩
    refine ⟨s ∪ t, fun k hk ↦ ?_, ?_⟩
    · simp only [Finset.mem_union, not_or] at hk
      simp [hs k hk.1, ht k hk.2]
    · rw [show ∑ k ∈ s ∪ t, (x + y) k = ∑ k ∈ s ∪ t, (x k + y k) from rfl, Finset.sum_add_distrib,
        ← Finset.sum_subset Finset.subset_union_left fun k _ hk ↦ hs k hk,
        ← Finset.sum_subset Finset.subset_union_right fun k _ hk ↦ ht k hk, hs0, ht0, add_zero]
  neg_mem' := by
    rintro x ⟨s, hs, hs0⟩
    exact ⟨s, fun k hk ↦ by simp [hs k hk], by simp [hs0]⟩

theorem memE {x : K → ZMod 2} :
    x ∈ E ↔ ∃ s : Finset K, (∀ k ∉ s, x k = 0) ∧ ∑ k ∈ s, x k = 0 := Iff.rfl

/-- A support of an element of `E`. -/
noncomputable def supp (y : E) : Finset K := (memE.1 y.property).choose

theorem eqZeroOfNotMemSupp (y : E) {k : K} (hk : k ∉ supp y) : (y : K → ZMod 2) k = 0 :=
  (memE.1 y.property).choose_spec.1 k hk

/-- Agreement with `y` on a finite set of coordinates. -/
def agree (y : E) (F : Finset K) : Set E :=
  ⋂ k ∈ F, (fun z : E ↦ (z : K → ZMod 2) k) ⁻¹' {(y : K → ZMod 2) k}

theorem memAgree {y z : E} {F : Finset K} :
    z ∈ agree y F ↔ ∀ k ∈ F, (z : K → ZMod 2) k = (y : K → ZMod 2) k := by
  simp [agree]

/-- Agreement with `y` on a finite set of coordinates is a neighbourhood. -/
theorem isOpenAgree (y : E) (F : Finset K) : IsOpen (agree y F) :=
  isOpen_biInter_finset fun k _ ↦ (isOpen_discrete _).preimage
    (show Continuous fun z : E ↦ (z : K → ZMod 2) k from
      (continuous_apply k).comp continuous_subtypeVal)

/-- Every open set contains an agreement neighbourhood of each of its points. -/
theorem existsAgree {U : Set E} (hU : IsOpen U) {y : E} (hy : y ∈ U) :
    ∃ F : Finset K, ∀ z : E, (∀ k ∈ F, (z : K → ZMod 2) k = (y : K → ZMod 2) k) → z ∈ U := by
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU' _ hy
  refine ⟨I, fun z hz ↦ hsub fun k hk ↦ ?_⟩
  rw [hz k hk]
  exact (hu k hk).2

instance : FrechetUrysohnSpace E := by
  classical
  refine ⟨fun s x hx ↦ ?_⟩
  have hstep : ∀ T : Finset K, ∃ a ∈ s, ∀ k ∈ T, (a : K → ZMod 2) k = (x : K → ZMod 2) k :=
    fun T ↦ by
      obtain ⟨a, ha, has⟩ := mem_closure_iff.1 hx _ (isOpenAgree x T) (memAgree.2 fun _ _ ↦ rfl)
      exact ⟨a, has, memAgree.1 ha⟩
  choose step hsteps hagree using hstep
  let T : ℕ → Finset K := fun n ↦ Nat.rec (supp x) (fun _ t ↦ t ∪ supp (step t)) n
  have hTsucc : ∀ n, T (n + 1) = T n ∪ supp (step (T n)) := fun _ ↦ rfl
  have hmono : Monotone T :=
    monotone_nat_of_le_succ fun n ↦ by rw [hTsucc]; exact Finset.subset_union_left
  refine ⟨fun n ↦ step (T n), fun n ↦ hsteps _, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro k
  rw [nhds_discrete, tendsto_pure]
  rcases em (∃ n, k ∈ T n) with h | h
  · obtain ⟨n₀, hn₀⟩ := h
    filter_upwards [eventually_ge_atTop n₀] with n hn
    exact hagree _ k (hmono hn hn₀)
  · push Not at h
    refine Eventually.of_forall fun n ↦ ?_
    have h1 : k ∉ supp (step (T n)) := fun hk ↦ h (n + 1) (by
      rw [hTsucc]; exact Finset.mem_union_right _ hk)
    rw [eqZeroOfNotMemSupp _ h1, eqZeroOfNotMemSupp x (h 0)]

/-- The indicator vector of a finite set of coordinates. -/
noncomputable def vec (s : Finset K) : K → ZMod 2 := fun k ↦ if k ∈ s then 1 else 0

theorem vecMem {s : Finset K} (h : (s.card : ZMod 2) = 0) : vec s ∈ E :=
  ⟨s, fun k hk ↦ by simp [vec, hk], by
    have : ∀ k ∈ s, vec s k = 1 := fun k hk ↦ by simp [vec, hk]
    rw [Finset.sum_congr rfl this, Finset.sum_const, nsmul_one, h]⟩

theorem zmodTwo : ∀ z : ZMod 2, z ≠ 0 → z = 1 := by decide

/-- A line of points `e_m + e_(L i)`. -/
def line {ι : Type} (L : ι → K) : Set E :=
  {y | ∃ i, (y : K → ZMod 2) = vec {K.m, L i}}

theorem vecPair {k : K} (hk : k ≠ K.m) : ({K.m, k} : Finset K).card = 2 :=
  Finset.card_pair hk.symm

theorem isClosedLine {ι : Type} {L : ι → K} (hL : Function.Injective L) (hm : ∀ i, L i ≠ K.m) :
    IsClosed (line L) := by
  refine closure_subset_iff_isClosed.1 fun g hg ↦ ?_
  -- any agreement neighbourhood of `g` meets the line
  have hmeet : ∀ F : Finset K, ∃ i, ∀ k ∈ F, vec {K.m, L i} k = (g : K → ZMod 2) k := by
    intro F
    obtain ⟨y, hyF, i, hi⟩ := mem_closure_iff.1 hg _ (isOpenAgree g F) (memAgree.2 fun _ _ ↦ rfl)
    exact ⟨i, fun k hk ↦ by rw [← hi]; exact memAgree.1 hyF k hk⟩
  have hgm : (g : K → ZMod 2) K.m = 1 := by
    obtain ⟨i, hi⟩ := hmeet {K.m}
    rw [← hi K.m (by simp)]
    simp [vec]
  by_cases hrow : ∃ i, (g : K → ZMod 2) (L i) ≠ 0
  · obtain ⟨i, hi⟩ := hrow
    refine ⟨i, funext fun k ↦ ?_⟩
    obtain ⟨j, hj⟩ := hmeet {L i, k}
    have hji : j = i := by
      have := hj (L i) (by simp)
      rw [zmodTwo _ hi] at this
      by_contra hne
      have h1 : L i ≠ L j := fun h ↦ hne (hL h).symm
      simp [vec, h1, hm i] at this
    subst hji
    exact (hj k (by simp)).symm
  · push Not at hrow
    exfalso
    obtain ⟨s, hs, hs0⟩ := g.property
    have hzero : ∀ k ≠ K.m, (g : K → ZMod 2) k = 0 := by
      intro k hk
      by_contra hne
      obtain ⟨i, hi⟩ := hmeet {k}
      have := hi k (by simp)
      rw [zmodTwo _ hne] at this
      by_cases hki : ∃ j, k = L j
      · obtain ⟨j, rfl⟩ := hki
        exact hne (hrow j)
      · push Not at hki
        exact hki i (by simpa [vec, hk] using this)
    have hms : K.m ∈ s := by
      by_contra h
      rw [hs _ h] at hgm
      exact zero_ne_one hgm
    rw [Finset.sum_eq_single K.m (fun k _ hk ↦ hzero k hk) (fun h ↦ absurd hms h), hgm] at hs0
    exact one_ne_zero hs0

/-- The row points `e_m + e_row i`. -/
def rows : Set E := line K.row

/-- The column points `e_m + e_col n`. -/
def cols : Set E := line K.col

/-- The cell points. -/
noncomputable def cellPt (i : ℝ) (n : ℕ) : E :=
  ⟨vec {K.m, K.row i, K.col n, K.cell i n}, vecMem (by
    rw [Finset.card_insert_of_notMem (by simp), Finset.card_insert_of_notMem (by simp),
      Finset.card_pair (by simp)]
    decide)⟩

/-- A bound beyond which no column or cell coordinate of `F` lies. -/
def bound (F : Finset K) : ℕ :=
  F.sup fun k ↦ match k with
    | K.col n => n + 1
    | K.cell _ n => n + 1
    | _ => 0

theorem colNotMem {F : Finset K} {n : ℕ} (hn : bound F ≤ n) : K.col n ∉ F := fun h ↦ by
  have := Finset.le_sup (f := fun k ↦ match k with
    | K.col n => n + 1
    | K.cell _ n => n + 1
    | _ => 0) h
  simp only at this
  exact absurd (this.trans hn) (by omega)

theorem cellNotMem {F : Finset K} {i : ℝ} {n : ℕ} (hn : bound F ≤ n) : K.cell i n ∉ F :=
  fun h ↦ by
    have := Finset.le_sup (f := fun k ↦ match k with
      | K.col n => n + 1
      | K.cell _ n => n + 1
      | _ => 0) h
    simp only at this
    exact absurd (this.trans hn) (by omega)

theorem notNormalSpace : ¬ NormalSpace E := by
  intro _
  have hrows : IsClosed rows := isClosedLine (fun _ _ h ↦ K.row.inj h) fun _ ↦ K.noConfusion
  have hcols : IsClosed cols := isClosedLine (fun _ _ h ↦ K.col.inj h) fun _ ↦ K.noConfusion
  have hdisj : Disjoint rows cols := by
    rw [Set.disjoint_left]
    rintro y ⟨i, hi⟩ ⟨n, hn⟩
    have := congrFun (hi.symm.trans hn) (K.row i)
    simp [vec] at this
  obtain ⟨U, V, hU, hV, hrU, hcV, hUV⟩ := normal_separation hrows hcols hdisj
  have hrowMem : ∀ i, (⟨vec {K.m, K.row i}, vecMem (by
      rw [vecPair K.noConfusion]; decide)⟩ : E) ∈ rows := fun i ↦ ⟨i, rfl⟩
  have hF : ∀ i : ℝ, ∃ F : Finset K, ∀ z : E,
      (∀ k ∈ F, (z : K → ZMod 2) k = vec {K.m, K.row i} k) → z ∈ U :=
    fun i ↦ existsAgree hU (hrU (hrowMem i))
  choose F hF using hF
  have hcellU : ∀ i n, bound (F i) ≤ n → cellPt i n ∈ U := by
    intro i n hn
    refine hF i _ fun k hk ↦ ?_
    have h1 : k ≠ K.col n := fun h ↦ colNotMem hn (h ▸ hk)
    have h2 : k ≠ K.cell i n := fun h ↦ cellNotMem hn (h ▸ hk)
    simp [cellPt, vec, h1, h2]
  -- some bound is shared by infinitely many rows
  obtain ⟨N, hN⟩ : ∃ N, {i : ℝ | bound (F i) ≤ N}.Infinite := by
    by_contra h
    push Not at h
    have : (univ : Set ℝ).Countable := by
      have : (univ : Set ℝ) = ⋃ N, {i : ℝ | bound (F i) ≤ N} :=
        (eq_univ_of_forall fun i ↦ mem_iUnion.2 ⟨bound (F i), by simp⟩).symm
      rw [this]
      exact countable_iUnion fun N ↦ (h N).countable
    exact Cardinal.not_countable_real this
  have hcolMem : (⟨vec {K.m, K.col N}, vecMem (by
      rw [vecPair K.noConfusion]; decide)⟩ : E) ∈ cols := ⟨N, rfl⟩
  obtain ⟨G, hG⟩ := existsAgree hV (hcV hcolMem)
  have hbad : {i : ℝ | K.row i ∈ G ∨ K.cell i N ∈ G}.Finite := by
    have h1 : {i : ℝ | K.row i ∈ G}.Finite :=
      (G.finite_toSet.preimage fun _ _ _ _ h ↦ K.row.inj h)
    have h2 : {i : ℝ | K.cell i N ∈ G}.Finite :=
      (G.finite_toSet.preimage (f := fun i ↦ K.cell i N) fun _ _ _ _ h ↦ (K.cell.inj h).1)
    exact (h1.union h2).subset fun i hi ↦ hi
  obtain ⟨i, hiN, hig⟩ := (hN.sdiff hbad).nonempty
  simp only [mem_ofPred_eq, not_or] at hig
  have hV' : cellPt i N ∈ V := by
    refine hG _ fun k hk ↦ ?_
    have h1 : k ≠ K.row i := fun h ↦ hig.1 (h ▸ hk)
    have h2 : k ≠ K.cell i N := fun h ↦ hig.2 (h ▸ hk)
    simp [cellPt, vec, h1, h2]
  exact Set.disjoint_left.1 hUV (hcellU i N hiN) hV'

end TopologyByExample.ParityGroup
