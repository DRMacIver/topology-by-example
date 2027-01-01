/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.OpenProblems.Resolved.BorelLifting
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Ambient.Poset
import TopologyByExample.Forcing.Ambient.Tree
import TopologyByExample.Forcing.Model.Countable
import TopologyByExample.Forcing.Poset.Superset
import TopologyByExample.Cardinals.SpacesCore

/-!
# A model without a Borel lifting of the measure algebra

It is consistent with ZFC that the algebra of Borel sets of reals modulo null sets has no lifting
with Borel values. This is a theorem of S. Shelah, *Lifting problem of the measure algebra*, Israel
J. Math. 45 (1983), 90–96, who iterates forcings which satisfy an oracle chain condition. The proof
here uses a single partial order of finite conditions.

`Hypothesis` speaks of points `x i` and labels `y i` in the Cantor set. If `S` is a set of levels,
let `O(i, S)` be the open set of all points which split from `x i` at a level in `S`. The labels
divide the levels at `i` into two sides. The hypothesis says that for every choice `c` of one side
at each point there are sets `A₀, A₁ ⊆ A` of indices and sets `S i` of levels such that

* `S i` contains the chosen side at `i` up to finitely many levels, for `i` in `A₀` or `A₁`;
* `O(i, S i)` and `O(k, S k)` are disjoint for `i ∈ A₀` and `k ∈ A₁`;
* the points of `A₀`, and also those of `A₁`, are nowhere meagre in the closure of the points of
  `A`, and remain so without any countable set of points.

A condition fixes finitely many finite pieces of the points and labels, and finitely many promises.
A promise puts an index into the sets `A` of one column and fixes a side and a sign for it. The
index sets of different columns are almost disjoint and there are more columns than indices, so
the partial order has the countable chain condition and for every name of a choice some column is
not involved in deciding it. The combinatorial content is stated as one first-order property of the
partial order, which passes to a countable transitive model.

To exclude a lifting `L`, take a Cantor set in the line at whose points `L` respects open sets; it
exists inside a compact set of positive measure. Take also a Borel map `p` from the line to the
Cantor space which reads off the points of this set and is continuous at them. For each point
`x i` the lifting puts one side of `i` into the filter at the corresponding real, which gives the
choice `c`. Let `V` be the union of the sets `O(k, S k)` for `k ∈ A₁`. The Borel set `L (p ⁻¹' V)`
then separates the points of `A₁` from the points of `A₀`, apart from a countable set, which
contradicts the Baire property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0994

/-! ## Finite conditions -/

/-- The levels from `m` on at which the label is `e`. -/
private def Side (m : ℕ) (a : ℕ → Bool) (e : Bool) (n : ℕ) : Prop := m ≤ n ∧ a n = e

/-- Two promises in the same column. The points separate before height `h`, at a level which
belongs to neither side, and sides with different signs have no common earlier level. -/
private def Apart (h : ℕ) (x y a b : ℕ → Bool) (e f v w : Bool) (m k : ℕ) : Prop :=
  ∃ n < h, (∀ l < n, x l = y l) ∧ x n ≠ y n ∧ ¬ Side m a e n ∧ ¬ Side k b f n ∧
    (v ≠ w → ∀ l < n, ¬ (Side m a e l ∧ Side k b f l))

private theorem Apart.symm {h : ℕ} {x y a b : ℕ → Bool} {e f v w : Bool} {m k : ℕ}
    (H : Apart h x y a b e f v w m k) : Apart h y x b a f e w v k m := by
  obtain ⟨n, hn, h1, h2, h3, h4, h5⟩ := H
  exact ⟨n, hn, fun l hl ↦ (h1 l hl).symm, h2.symm, h4, h3, fun g l hl s ↦ h5 g.symm l hl s.symm⟩

/-- A condition gives binary strings `x i` and `a i` of length `h` for finitely many points `i`, and
finitely many promises. The promise of `i` in the column `j` has a side `e j i`, a sign `v j i` and
a first level `m j i`. -/
private structure Cond {I J : Type} (D : J → Set I) where
  s : Finset I
  h : ℕ
  x : I → ℕ → Bool
  a : I → ℕ → Bool
  d : Finset (J × I)
  e : J → I → Bool
  v : J → I → Bool
  m : J → I → ℕ
  mem : ∀ j i, (j, i) ∈ d → i ∈ s ∧ i ∈ D j
  ok : ∀ j i k, (j, i) ∈ d → (j, k) ∈ d → i ≠ k →
    Apart h (x i) (x k) (a i) (a k) (e j i) (e j k) (v j i) (v j k) (m j i) (m j k)

/-- The condition `q` extends `p`. -/
private structure Ext {I J : Type} {D : J → Set I} (p q : Cond D) : Prop where
  s : p.s ⊆ q.s
  h : p.h ≤ q.h
  x : ∀ i ∈ p.s, ∀ l < p.h, q.x i l = p.x i l
  a : ∀ i ∈ p.s, ∀ l < p.h, q.a i l = p.a i l
  d : p.d ⊆ q.d
  c : ∀ j i, (j, i) ∈ p.d → q.e j i = p.e j i ∧ q.v j i = p.v j i ∧ q.m j i = p.m j i

section Finite

variable {I J : Type} {D : J → Set I} {p q r u : Cond D}

private theorem Ext.refl (p : Cond D) : Ext p p :=
  ⟨subset_rfl, le_rfl, fun _ _ _ _ ↦ rfl, fun _ _ _ _ ↦ rfl, subset_rfl,
    fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩⟩

private theorem Ext.trans (f : Ext p q) (g : Ext q r) : Ext p r where
  s := f.s.trans g.s
  h := f.h.trans g.h
  x i hi l hl := (g.x i (f.s hi) l (hl.trans_le f.h)).trans (f.x i hi l hl)
  a i hi l hl := (g.a i (f.s hi) l (hl.trans_le f.h)).trans (f.a i hi l hl)
  d := f.d.trans g.d
  c j i hi := by
    obtain ⟨a, b, c⟩ := f.c j i hi
    obtain ⟨a', b', c'⟩ := g.c j i (f.d hi)
    exact ⟨a'.trans a, b'.trans b, c'.trans c⟩

/-- The condition mentions the column. -/
private def Cond.Has (p : Cond D) (j : J) : Prop := ∃ i, (j, i) ∈ p.d

/-- The points of `q` which are new for `r` are copied by `σ` to points of `r`. They can be placed
next to any points `ρ i` which agree with these copies on the height of `q`. -/
private theorem amalgam (r q : Cond D) (σ ρ : I → I) (k : ℕ) (hh : q.h ≤ r.h)
    (σx : ∀ i ∈ q.s, ∀ l < q.h, q.x i l = r.x (σ i) l)
    (σa : ∀ i ∈ q.s, ∀ l < q.h, q.a i l = r.a (σ i) l)
    (σd : ∀ j i, (j, i) ∈ q.d → r.Has j →
      (j, σ i) ∈ r.d ∧ q.e j i = r.e j (σ i) ∧ q.v j i = r.v j (σ i) ∧ q.m j i = r.m j (σ i))
    (σr : ∀ i ∈ q.s, i ∈ r.s → σ i = i)
    (uniq : ∀ i ∈ q.s, i ∉ r.s → ∀ j j', (j, i) ∈ q.d → (j', i) ∈ q.d → r.Has j → r.Has j' →
      j = j')
    (ρs : ∀ i ∈ q.s, ρ i ∈ r.s)
    (ρd : ∀ i ∈ q.s, i ∉ r.s → ∀ j, (j, i) ∈ q.d → r.Has j → (j, ρ i) ∈ r.d)
    (ρx : ∀ i ∈ q.s, i ∉ r.s → ∀ l < q.h, r.x (ρ i) l = r.x (σ i) l) :
    ∃ u, Ext r u ∧ Ext q u ∧ ∀ i ∈ q.s, i ∉ r.s →
      ∃ n < u.h, k ≤ n ∧ (∀ l < n, u.x i l = u.x (ρ i) l) ∧ u.x i n ≠ u.x (ρ i) n := by
  classical
  obtain ⟨E, hE⟩ : ∃ E : I → Bool, ∀ i ∈ q.s, i ∉ r.s → ∀ j, (j, i) ∈ q.d → r.Has j →
      q.e j i = E i := by
    refine ⟨fun i ↦ if h : ∃ j, (j, i) ∈ q.d ∧ r.Has j then q.e h.choose i else false,
      fun i hi hr j hj hc ↦ ?_⟩
    have h : ∃ j, (j, i) ∈ q.d ∧ r.Has j := ⟨j, hj, hc⟩
    simp only [h, dite_true]
    rw [← uniq i hi hr _ _ hj h.choose_spec.1 hc h.choose_spec.2]
  obtain ⟨E', hE'⟩ : ∃ E : I → Bool, ∀ i ∈ q.s, i ∉ r.s → ∀ j, (j, i) ∈ q.d → r.Has j →
      r.e j (ρ i) = E i := by
    refine ⟨fun i ↦ if h : ∃ j, (j, i) ∈ q.d ∧ r.Has j then r.e h.choose (ρ i) else false,
      fun i hi hr j hj hc ↦ ?_⟩
    have h : ∃ j, (j, i) ∈ q.d ∧ r.Has j := ⟨j, hj, hc⟩
    simp only [h, dite_true]
    rw [← uniq i hi hr _ _ hj h.choose_spec.1 hc h.choose_spec.2]
  obtain ⟨g, gi, gb⟩ : ∃ g : I → ℕ, Set.InjOn g q.s ∧ ∀ i ∈ q.s, g i < q.s.card := by
    refine ⟨fun i ↦ if h : i ∈ q.s then q.s.equivFin ⟨i, h⟩ else 0, fun i hi k hk e ↦ ?_,
      fun i hi ↦ ?_⟩
    · have hi' : i ∈ q.s := hi
      have hk' : k ∈ q.s := hk
      simp only [hi', hk', dite_true] at e
      exact congrArg Subtype.val (q.s.equivFin.injective (Fin.ext e))
    · simp only [hi, dite_true]
      exact (q.s.equivFin ⟨i, hi⟩).isLt
  let N := max r.h k
  obtain ⟨w, hw⟩ : ∃ w : ℕ → Bool, ∀ i ∈ q.s, w (N + g i) = !E' i := by
    refine ⟨fun l ↦ if h : ∃ i ∈ q.s, N + g i = l then !E' h.choose else false, fun i hi ↦ ?_⟩
    have h : ∃ i' ∈ q.s, N + g i' = N + g i := ⟨i, hi, rfl⟩
    simp only [h, dite_true]
    rw [gi h.choose_spec.1 hi (Nat.add_left_cancel h.choose_spec.2)]
  have hN : r.h ≤ N := le_max_left _ _
  let x (i : I) (l : ℕ) : Bool :=
    if i ∈ r.s then r.x i l else if l = N + g i then !r.x (ρ i) l else r.x (ρ i) l
  let a (i : I) (l : ℕ) : Bool :=
    if i ∈ r.s then if l < r.h then r.a i l else w l
    else if l < q.h then q.a i l else !E i
  let e (j : J) (i : I) := if (j, i) ∈ r.d then r.e j i else q.e j i
  let v (j : J) (i : I) := if (j, i) ∈ r.d then r.v j i else q.v j i
  let m (j : J) (i : I) := if (j, i) ∈ r.d then r.m j i else q.m j i
  have xr {i} (hi : i ∈ r.s) (l) : x i l = r.x i l := ite_eq_left hi
  have ar {i} (hi : i ∈ r.s) {l} (hl : l < r.h) : a i l = r.a i l := by
    simp only [a, hi, hl, ite_true]
  have aw {i} (hi : i ∈ r.s) {l} (hl : r.h ≤ l) : a i l = w l := by
    simp only [a, hi, hl.not_gt, ite_true, ite_false]
  have xn {i} (hi : i ∉ r.s) {l} (hl : l ≠ N + g i) : x i l = r.x (ρ i) l := by
    simp only [x, hi, hl, ite_false]
  have xs {i} (hi : i ∉ r.s) : x i (N + g i) = !r.x (ρ i) (N + g i) := by
    simp only [x, hi, ite_false, ite_true]
  have aq {i} (hi : i ∉ r.s) {l} (hl : l < q.h) : a i l = q.a i l := by
    simp only [a, hi, hl, ite_false, ite_true]
  have an {i} (hi : i ∉ r.s) {l} (hl : q.h ≤ l) : a i l = !E i := by
    simp only [a, hi, hl.not_gt, ite_false]
  have xq {i} (hi : i ∈ q.s) {l} (hl : l < q.h) : x i l = q.x i l := by
    by_cases h : i ∈ r.s
    · rw [xr h, σx i hi l hl, σr i hi h]
    · rw [xn h (by omega), ρx i hi h l hl, σx i hi l hl]
  have aq' {i} (hi : i ∈ q.s) {l} (hl : l < q.h) : a i l = q.a i l := by
    by_cases h : i ∈ r.s
    · rw [ar h (hl.trans_le hh), σa i hi l hl, σr i hi h]
    · exact aq h hl
  have split {i} (hi : i ∉ r.s) (hq : i ∈ q.s) :
      (∀ l < N + g i, x i l = x (ρ i) l) ∧ x i (N + g i) ≠ x (ρ i) (N + g i) := by
    refine ⟨fun l hl ↦ ?_, ?_⟩
    · rw [xn hi hl.ne, xr (ρs i hq)]
    · rw [xs hi, xr (ρs i hq)]
      cases r.x (ρ i) (N + g i) <;> decide
  -- A new point and an old point.
  have key (j i y) (hi : (j, i) ∈ q.d) (hi' : (j, i) ∉ r.d) (hy : (j, y) ∈ r.d) :
      Apart (N + q.s.card) (x i) (x y) (a i) (a y) (q.e j i) (r.e j y) (q.v j i) (r.v j y)
        (q.m j i) (r.m j y) := by
    have hc : r.Has j := ⟨y, hy⟩
    have iq := (q.mem j i hi).1
    have ys := (r.mem j y hy).1
    obtain ⟨sd, se, sv, sm⟩ := σd j i hi hc
    have ir : i ∉ r.s := fun h ↦ hi' (by rwa [σr i iq h] at sd)
    have rd := ρd i iq ir j hi hc
    have off {l} (hl : q.h ≤ l) : ¬ Side (q.m j i) (a i) (q.e j i) l := by
      rintro ⟨-, h⟩
      rw [an ir hl, hE i iq ir j hi hc] at h
      cases E i <;> simp at h
    have side {l} (hl : l < q.h) : Side (q.m j i) (a i) (q.e j i) l ↔
        Side (r.m j (σ i)) (r.a (σ i)) (r.e j (σ i)) l := by
      rw [Side, Side, aq ir hl, σa i iq l hl, se, sm]
    have sidey {l} (hl : l < r.h) : Side (r.m j y) (a y) (r.e j y) l ↔
        Side (r.m j y) (r.a y) (r.e j y) l := by
      rw [Side, Side, ar ys hl]
    have hg := gb i iq
    obtain ⟨s1, s2⟩ := split ir iq
    -- Disjointness of sides with opposite signs below any common initial part.
    have opp {n} (hs : ∀ l < n, l < q.h → r.x (σ i) l = r.x y l) (hv : q.v j i ≠ r.v j y) :
        ∀ l < n, ¬ (Side (q.m j i) (a i) (q.e j i) l ∧ Side (r.m j y) (a y) (r.e j y) l) := by
      rintro l hl ⟨h1, h2⟩
      by_cases hq : l < q.h
      · have ne : σ i ≠ y := fun h ↦ hv (by rw [sv, h])
        obtain ⟨n', hn', t1, t2, -, -, t5⟩ := r.ok j _ _ sd hy ne
        have : l < n' := by
          by_contra! h
          exact t2 (hs n' (h.trans_lt hl) (h.trans_lt hq))
        exact t5 (by rwa [← sv]) l this ⟨(side hq).mp h1, (sidey (hq.trans_le hh)).mp h2⟩
      · exact off (not_lt.mp hq) h1
    by_cases hy0 : y = ρ i
    · subst hy0
      refine ⟨N + g i, by omega, s1, s2, off (by omega), ?_, fun hv ↦ opp ?_ hv⟩
      · rintro ⟨-, h⟩
        rw [aw ys (by omega), hw i iq, hE' i iq ir j hi hc] at h
        cases E' i <;> simp at h
      · exact fun l _ hl ↦ (ρx i iq ir l hl).symm
    · obtain ⟨n, hn, t1, t2, -, t4, -⟩ := r.ok j _ _ rd hy (Ne.symm hy0)
      have xi {l} (hl : l < r.h) : x i l = r.x (ρ i) l := xn ir (by omega)
      refine ⟨n, by omega, fun l hl ↦ ?_, ?_, fun h ↦ ?_, fun h ↦ t4 ((sidey hn).mp h),
        fun hv ↦ opp (fun l hl hq ↦ ?_) hv⟩
      · rw [xi (hl.trans hn), xr ys, t1 l hl]
      · rwa [xi hn, xr ys]
      · by_cases hq : n < q.h
        · have ne : σ i ≠ y := by
            rintro rfl
            exact t2 (ρx i iq ir n hq)
          obtain ⟨n', hn', z1, z2, z3, -, -⟩ := r.ok j _ _ sd hy ne
          have : n' = n := by
            rcases lt_trichotomy n' n with h | h | h
            · exact (z2 (by rw [← ρx i iq ir n' (h.trans hq), t1 n' h])).elim
            · exact h
            · exact (t2 (by rw [ρx i iq ir n hq, z1 n h])).elim
          exact z3 (this ▸ (side hq).mp h)
        · exact off (not_lt.mp hq) h
      · rw [← ρx i iq ir l hq, t1 l hl]
  refine ⟨⟨r.s ∪ q.s, N + q.s.card, x, a, r.d ∪ q.d, e, v, m, fun j i h ↦ ?_,
    fun j i y hi hy ne ↦ ?_⟩, ⟨Finset.subset_union_left, by dsimp only; omega,
      fun i hi l _ ↦ xr hi l, fun i hi l hl ↦ ar hi hl, Finset.subset_union_left, fun j i h ↦ ?_⟩,
    ⟨Finset.subset_union_right, by dsimp only; omega, fun i hi l hl ↦ xq hi hl,
      fun i hi l hl ↦ aq' hi hl, Finset.subset_union_right, fun j i h ↦ ?_⟩, fun i hi hr ↦ ?_⟩
  · rcases Finset.mem_union.mp h with h | h
    · exact ⟨Finset.mem_union_left _ (r.mem j i h).1, (r.mem j i h).2⟩
    · exact ⟨Finset.mem_union_right _ (q.mem j i h).1, (q.mem j i h).2⟩
  · by_cases hi' : (j, i) ∈ r.d <;> by_cases hy' : (j, y) ∈ r.d
    · simp only [e, v, m, hi', hy', ite_true]
      obtain ⟨n, hn, t1, t2, t3, t4, t5⟩ := r.ok j i y hi' hy' ne
      have is := (r.mem j i hi').1
      have ys := (r.mem j y hy').1
      refine ⟨n, by omega, fun l hl ↦ ?_, ?_, ?_, ?_, fun hv l hl ↦ ?_⟩
      · rw [xr is, xr ys, t1 l hl]
      · rwa [xr is, xr ys]
      · rwa [Side, ar is hn]
      · rwa [Side, ar ys hn]
      · rw [Side, Side, ar is (hl.trans hn), ar ys (hl.trans hn)]
        exact t5 hv l hl
    · simp only [e, v, m, hi', hy', ite_true, ite_false]
      exact (key j y i ((Finset.mem_union.mp hy).resolve_left hy') hy' hi').symm
    · simp only [e, v, m, hi', hy', ite_true, ite_false]
      exact key j i y ((Finset.mem_union.mp hi).resolve_left hi') hi' hy'
    · simp only [e, v, m, hi', hy', ite_false]
      have hi := (Finset.mem_union.mp hi).resolve_left hi'
      have hy := (Finset.mem_union.mp hy).resolve_left hy'
      obtain ⟨n, hn, t1, t2, t3, t4, t5⟩ := q.ok j i y hi hy ne
      have is := (q.mem j i hi).1
      have ys := (q.mem j y hy).1
      refine ⟨n, by omega, fun l hl ↦ ?_, ?_, ?_, ?_, fun hv l hl ↦ ?_⟩
      · rw [xq is (hl.trans hn), xq ys (hl.trans hn), t1 l hl]
      · rwa [xq is hn, xq ys hn]
      · rwa [Side, aq' is hn]
      · rwa [Side, aq' ys hn]
      · rw [Side, Side, aq' is (hl.trans hn), aq' ys (hl.trans hn)]
        exact t5 hv l hl
  · simp only [e, v, m, h, ite_true, and_self]
  · by_cases h' : (j, i) ∈ r.d
    · obtain ⟨-, h2, h3, h4⟩ := σd j i h ⟨i, h'⟩
      rw [σr i (q.mem j i h).1 (r.mem j i h').1] at h2 h3 h4
      simp only [e, v, m, h', ite_true, h2, h3, h4, and_self]
    · simp only [e, v, m, h', ite_false, and_self]
  · have := gb i hi
    exact ⟨N + g i, by dsimp only; omega, by omega, split hr hi⟩

/-! ### Uncountable families of conditions -/

private theorem exists_uncountable_fibre {ι τ : Type} [Countable τ] {T : Set ι}
    (hT : ¬ T.Countable) (f : ι → τ) : ∃ t, ¬ {i ∈ T | f i = t}.Countable := by
  by_contra! h
  refine hT ((countable_iUnion h).mono fun i hi ↦ mem_iUnion.mpr ⟨f i, ?_⟩)
  exact mem_ofPred_eq ▸ ⟨hi, rfl⟩

/-- What is recorded about a point of a condition. Here `R` is the common part of the supports. -/
private noncomputable def record {ι : Type} (R : Finset (ι ⊕ I ⊕ J)) (p : Cond D) (o : Option I)
    (i : I) : List Bool × List Bool × (R → Bool) × (R → Option (Bool × Bool × ℕ)) × Bool := by
  classical
  exact ((List.range p.h).map (p.x i), (List.range p.h).map (p.a i),
    fun z ↦ decide (z.val = .inr (.inl i)),
    fun z ↦ match z.val with
      | .inr (.inr j) => if (j, i) ∈ p.d then some (p.e j i, p.v j i, p.m j i) else none
      | _ => none,
    decide (some i = o))

/-- In an uncountable family some condition is copied, below each of its extensions, by
uncountably many other members. -/
private theorem exists_copies (hD : ∀ j j', j ≠ j' → (D j ∩ D j').Countable)
    {ι : Type} (q : ι → Cond D) (o : ι → Option I) {T : Set ι} (hT : ¬ T.Countable) :
    ∃ i ∈ T, ∀ r, Ext (q i) r → ∀ Z : Set ι, Z.Countable → ∃ i' ∈ T, i' ∉ Z ∧ ∃ σ : I → I,
      (q i').h ≤ r.h ∧
      (∀ y ∈ (q i').s, ∀ l < (q i').h, (q i').x y l = r.x (σ y) l) ∧
      (∀ y ∈ (q i').s, ∀ l < (q i').h, (q i').a y l = r.a (σ y) l) ∧
      (∀ j y, (j, y) ∈ (q i').d → r.Has j → (j, σ y) ∈ r.d ∧ (q i').e j y = r.e j (σ y) ∧
        (q i').v j y = r.v j (σ y) ∧ (q i').m j y = r.m j (σ y)) ∧
      (∀ y ∈ (q i').s, y ∈ r.s → σ y = y) ∧
      (∀ y ∈ (q i').s, y ∉ r.s → ∀ j j', (j, y) ∈ (q i').d → (j', y) ∈ (q i').d → r.Has j →
        r.Has j' → j = j') ∧
      (∀ y ∈ (q i').s, σ y ∈ r.s) ∧ (q i').h = (q i).h ∧
      ∀ y ∈ (q i').s, o i' = some y → o i = some (σ y) := by
  classical
  let supp (i : ι) : Finset (ι ⊕ I ⊕ J) :=
    {.inl i} ∪ ((q i).s.image fun y ↦ .inr (.inl y)) ∪ ((q i).d.image fun z ↦ .inr (.inr z.1))
  have si (i) : Sum.inl i ∈ supp i := by simp [supp]
  have si' {i k} (h : Sum.inl k ∈ supp i) : k = i := by simpa [supp] using h
  have ss {i y} : Sum.inr (.inl y) ∈ supp i ↔ y ∈ (q i).s := by simp [supp]
  have sc {i j y} (h : (j, y) ∈ (q i).d) : Sum.inr (.inr j) ∈ supp i := by
    simp only [supp, Finset.mem_union, Finset.mem_image]
    exact .inr ⟨_, h, rfl⟩
  have inj : Function.Injective supp := fun i k h ↦ si' (h ▸ si i)
  obtain ⟨R, U, hU, hUc, hR⟩ := Cardinals.exists_uncountable_delta_system (S := supp '' T)
    fun h ↦ hT (countable_of_injective_of_countable_image inj.injOn h)
  let V := {i ∈ T | supp i ∈ U}
  have hV : ¬ V.Countable := fun h ↦ hUc ((h.image supp).mono fun F hF ↦ by
    obtain ⟨i, hi, rfl⟩ := hU hF
    exact ⟨i, ⟨hi, hF⟩, rfl⟩)
  obtain ⟨t, ht⟩ := exists_uncountable_fibre hV
    fun i ↦ ((q i).h, (q i).s.image (record R (q i) (o i)))
  obtain ⟨i, hi⟩ : {i ∈ V | ((q i).h, (q i).s.image (record R (q i) (o i))) = t}.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    exact fun h ↦ ht (h ▸ countable_empty)
  refine ⟨i, hi.1.1, fun r hr Z hZ ↦ ?_⟩
  -- The new parts of the supports are disjoint, so all but countably many avoid a countable set.
  let W : Set (ι ⊕ I ⊕ J) := ((fun y ↦ .inr (.inl y)) '' (r.s : Set I)) ∪
    ((fun z ↦ .inr (.inr z.1)) '' (r.d : Set (J × I))) ∪
    ⋃ z ∈ (r.d ×ˢ r.d : Finset _), (fun y ↦ .inr (.inl y)) ''
      (if z.1.1 = z.2.1 then ∅ else D z.1.1 ∩ D z.2.1)
  have hW : W.Countable := by
    refine ((r.s.countable_toSet.image _).union (r.d.countable_toSet.image _)).union
      (Finset.countable_toSet _ |>.biUnion fun z _ ↦ Countable.image ?_ _)
    split_ifs with h
    · exact countable_empty
    · exact hD _ _ h
  have hbad : {k ∈ V | ∃ w ∈ W, w ∉ R ∧ w ∈ supp k}.Countable := by
    have : ∀ k ∈ {k ∈ V | ∃ w ∈ W, w ∉ R ∧ w ∈ supp k}, ∃ w ∈ W, w ∉ R ∧ w ∈ supp k :=
      fun k hk ↦ hk.2
    choose! f hf using this
    refine countable_of_injective_of_countable_image (f := f) (fun k hk l hl e ↦ ?_)
      (hW.mono (by rintro _ ⟨k, hk, rfl⟩; exact (hf k hk).1))
    by_contra ne
    exact (hf k hk).2.1 (hR _ hk.1.2 _ hl.1.2 (inj.ne ne) ▸
      Finset.mem_inter.mpr ⟨(hf k hk).2.2, e ▸ (hf l hl).2.2⟩)
  obtain ⟨i', hi', hn⟩ : ∃ i' ∈ {i ∈ V | ((q i).h, (q i).s.image (record R (q i) (o i))) = t},
      i' ∉ {k ∈ V | ∃ w ∈ W, w ∉ R ∧ w ∈ supp k} ∪ Z ∪ {i} := by
    by_contra! h
    exact ht (((hbad.union hZ).union (countable_singleton i)).mono h)
  have hn1 : ∀ w ∈ W, w ∈ supp i' → w ∈ R := fun w hw h ↦ by
    by_contra h'
    exact hn (.inl (.inl ⟨hi'.1, w, hw, h', h⟩))
  have ne : i' ≠ i := fun h ↦ hn (.inr h)
  have hRi : R ⊆ supp i := by
    rw [← hR _ hi'.1.2 _ hi.1.2 (inj.ne ne)]
    exact Finset.inter_subset_right
  have heq := hi'.2.trans hi.2.symm
  have hh : (q i').h = (q i).h := congrArg Prod.fst heq
  have him : (q i').s.image (record R (q i') (o i')) = (q i).s.image (record R (q i) (o i)) :=
    congrArg Prod.snd heq
  have ex : ∀ y ∈ (q i').s, ∃ z ∈ (q i).s, record R (q i) (o i) z = record R (q i') (o i') y :=
    fun y hy ↦ Finset.mem_image.mp (him.subset (Finset.mem_image_of_mem _ hy))
  choose! σ hσ hσ' using ex
  have cols {j y} (hy : (j, y) ∈ (q i').d) (hj : r.Has j) : Sum.inr (.inr j) ∈ R := by
    obtain ⟨z, hz⟩ := hj
    exact hn1 _ (.inl (.inr ⟨_, hz, rfl⟩)) (sc hy)
  refine ⟨i', hi'.1.1, fun h ↦ hn (.inl (.inr h)), σ, hh.trans_le hr.h, fun y hy l hl ↦ ?_,
    fun y hy l hl ↦ ?_, fun j y hy hj ↦ ?_, fun y hy hy' ↦ ?_, fun y hy hy' j j' h h' c c' ↦ ?_,
    fun y hy ↦ hr.s (hσ y hy), hh, fun y hy h ↦ ?_⟩
  · have := congrArg Prod.fst (hσ' y hy)
    rw [record, record, hh] at this
    rw [hr.x _ (hσ y hy) _ (hh ▸ hl)]
    exact (List.map_inj_left.mp this l (List.mem_range.mpr (hh ▸ hl))).symm
  · have := congrArg (·.2.1) (hσ' y hy)
    simp only [record, hh] at this
    rw [hr.a _ (hσ y hy) _ (hh ▸ hl)]
    exact (List.map_inj_left.mp this l (List.mem_range.mpr (hh ▸ hl))).symm
  · have := congrFun (congrArg (·.2.2.2.1) (hσ' y ((q i').mem j y hy).1)) ⟨_, cols hy hj⟩
    simp only [record, hy, ite_true] at this
    split_ifs at this with h
    simp only [Option.some.injEq, Prod.mk.injEq] at this
    obtain ⟨c1, c2, c3⟩ := hr.c _ _ h
    exact ⟨hr.d h, by rw [c1, this.1], by rw [c2, this.2.1], by rw [c3, this.2.2]⟩
  · have hyR : Sum.inr (.inl y) ∈ R := hn1 _ (.inl (.inl ⟨y, hy', rfl⟩)) (ss.mpr hy)
    have := congrFun (congrArg (·.2.2.1) (hσ' y hy)) ⟨_, hyR⟩
    simp only [record, decide_true, decide_eq_true_eq] at this
    exact (Sum.inl.inj (Sum.inr.inj this)).symm
  · by_contra nj
    obtain ⟨z, hz⟩ := c
    obtain ⟨z', hz'⟩ := c'
    refine hy' (hr.s (ss.mp (hRi (hn1 _ (.inr (mem_iUnion₂.mpr ⟨((j, z), (j', z')),
      Finset.mem_product.mpr ⟨hz, hz'⟩, y, ?_, rfl⟩)) (ss.mpr hy)))))
    simp only [nj, ite_false]
    exact ⟨((q i').mem _ _ h).2, ((q i').mem _ _ h').2⟩
  · have := congrArg (·.2.2.2.2) (hσ' y hy)
    simp only [record, h, decide_true, decide_eq_true_eq] at this
    exact this.symm

/-- The conditions satisfy the countable chain condition. -/
private theorem chain_condition (hD : ∀ j j', j ≠ j' → (D j ∩ D j').Countable) (A : Set (Cond D))
    (hA : ∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ ∃ u, Ext p u ∧ Ext q u) : A.Countable := by
  by_contra h
  obtain ⟨p, hp, H⟩ := exists_copies hD (id : Cond D → Cond D) (fun _ ↦ none) h
  obtain ⟨q, hq, ne, σ, h1, h2, h3, h4, h5, h6, h7, -⟩ :=
    H p (Ext.refl p) {p} (countable_singleton p)
  obtain ⟨u, hu, hu', -⟩ := amalgam p q σ σ 0 h1 h2 h3 h4 h5 h6 h7
    (fun _ _ _ j hj hc ↦ (h4 j _ hj hc).1) fun _ _ _ _ _ ↦ rfl
  exact hA p hp q hq (fun e ↦ ne e.symm) ⟨u, hu, hu'⟩

/-! ### Simple extensions -/

private theorem Apart.mono {h h' : ℕ} {x y a b : ℕ → Bool} {e f v w : Bool} {m k : ℕ}
    (H : Apart h x y a b e f v w m k) (hh : h ≤ h') : Apart h' x y a b e f v w m k := by
  obtain ⟨n, hn, H⟩ := H
  exact ⟨n, hn.trans_le hh, H⟩

/-- Conditions can be made higher. -/
private theorem exists_high (p : Cond D) (N : ℕ) :
    ∃ q, Ext p q ∧ N ≤ q.h ∧ q.d = p.d ∧ q.s = p.s :=
  ⟨{ p with
    h := max p.h N
    ok := fun j i k hi hk ne ↦ (p.ok j i k hi hk ne).mono (le_max_left _ _) },
    ⟨subset_rfl, le_max_left _ _, fun _ _ _ _ ↦ rfl, fun _ _ _ _ ↦ rfl, subset_rfl,
      fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩⟩, le_max_right _ _, rfl, rfl⟩

/-- The promises of a column are not violated by a further promise at `i` with a high first
level. -/
private def Off (q : Cond D) (j : J) (i : I) : Prop :=
  ∀ z, (j, z) ∈ q.d → ∃ n < q.h, (∀ l < n, q.x i l = q.x z l) ∧ q.x i n ≠ q.x z n ∧
    ¬ Side (q.m j z) (q.a z) (q.e j z) n

private theorem Off.ext {j : J} {i : I} (H : Off q j i) (h : Ext q u) (hi : i ∈ q.s)
    (hd : ∀ z, (j, z) ∈ u.d → (j, z) ∈ q.d) : Off u j i := by
  intro z hz
  have hz := hd z hz
  obtain ⟨n, hn, h1, h2, h3⟩ := H z hz
  have zs := (q.mem j z hz).1
  obtain ⟨c1, -, c3⟩ := h.c j z hz
  refine ⟨n, hn.trans_le h.h, fun l hl ↦ ?_, ?_, ?_⟩
  · rw [h.x i hi l (hl.trans hn), h.x z zs l (hl.trans hn), h1 l hl]
  · rwa [h.x i hi n hn, h.x z zs n hn]
  · rwa [Side, h.a z zs n hn, c1, c3]

/-- Adding a promise. -/
private theorem exists_promise {j : J} {i : I} (H : Off q j i) (hi : i ∈ q.s) (hD : i ∈ D j)
    (hn : (j, i) ∉ q.d) (e v : Bool) :
    ∃ u, Ext q u ∧ (j, i) ∈ u.d ∧ u.e j i = e ∧ u.v j i = v := by
  classical
  have old {j' i'} (h : (j', i') ∈ q.d) : ¬ (j' = j ∧ i' = i) := by
    rintro ⟨rfl, rfl⟩
    exact hn h
  have key (z) (hz : (j, z) ∈ q.d) : Apart q.h (q.x i) (q.x z) (q.a i) (q.a z) e (q.e j z) v
      (q.v j z) q.h (q.m j z) := by
    obtain ⟨n, h, h1, h2, h3⟩ := H z hz
    exact ⟨n, h, h1, h2, fun s ↦ h.not_ge s.1, h3, fun _ l hl s ↦ (hl.trans h).not_ge s.1.1⟩
  refine ⟨{ q with
    d := insert (j, i) q.d
    e := fun j' i' ↦ if j' = j ∧ i' = i then e else q.e j' i'
    v := fun j' i' ↦ if j' = j ∧ i' = i then v else q.v j' i'
    m := fun j' i' ↦ if j' = j ∧ i' = i then q.h else q.m j' i'
    mem := fun j' i' h ↦ ?_
    ok := fun j' y z hy hz ne ↦ ?_ }, ⟨subset_rfl, le_rfl, fun _ _ _ _ ↦ rfl, fun _ _ _ _ ↦ rfl,
      Finset.subset_insert _ _, fun j' i' h ↦ ?_⟩, Finset.mem_insert_self _ _, ?_, ?_⟩
  · rcases Finset.mem_insert.mp h with h | h
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      exact ⟨hi, hD⟩
    · exact q.mem _ _ h
  · rcases Finset.mem_insert.mp hy with g | g <;> rcases Finset.mem_insert.mp hz with g' | g'
    · exact (ne ((Prod.mk.inj g).2.trans (Prod.mk.inj g').2.symm)).elim
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj g
      simp only [ne.symm, and_self, and_false, ite_true, ite_false]
      exact key z g'
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj g'
      simp only [ne, and_self, and_false, ite_true, ite_false]
      exact (key y g).symm
    · simp only [old g, old g', ite_false]
      exact q.ok _ _ _ g g' ne
  · simp only [old h, ite_false, and_self]
  · simp
  · simp

/-- A new point can be placed as near as we like to a point of a column. -/
private theorem exists_near {j : J} {y i : I} (hy : (j, y) ∈ p.d) (hi : i ∉ p.s) (k : ℕ) :
    ∃ q, Ext p q ∧ q.d = p.d ∧ i ∈ q.s ∧ Off q j i ∧ k ≤ q.h ∧ ∀ l < k, q.x y l = q.x i l := by
  classical
  let N := max p.h k
  have hN : p.h ≤ N := le_max_left _ _
  have hk : k ≤ N := le_max_right _ _
  have ys := (p.mem j y hy).1
  have yi : y ≠ i := fun h ↦ hi (h ▸ ys)
  let x (i' : I) (l : ℕ) : Bool := if i' = i then if l = N then !p.x y l else p.x y l else p.x i' l
  let a (i' : I) (l : ℕ) : Bool := if i' = y ∧ p.h ≤ l then !p.e j y else p.a i' l
  have xo {z} (hz : z ∈ p.s) (l) : x z l = p.x z l :=
    ite_eq_right fun (h : z = i) ↦ hi (h ▸ hz)
  have xi {l} (hl : l < N) : x i l = p.x y l := by simp only [x, ite_true, hl.ne, ite_false]
  have ao {z l} (hl : l < p.h) : a z l = p.a z l := ite_eq_right fun h ↦ hl.not_ge h.2
  refine ⟨{ p with
    s := insert i p.s
    h := N + 1
    x := x
    a := a
    mem := fun j' z hz ↦ ⟨Finset.mem_insert_of_mem (p.mem j' z hz).1, (p.mem j' z hz).2⟩
    ok := fun j' z z' hz hz' ne ↦ ?_ }, ⟨Finset.subset_insert _ _, by dsimp only; omega,
      fun z hz l _ ↦ xo hz l, fun z _ l hl ↦ ao hl, subset_rfl, fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩⟩, rfl,
    Finset.mem_insert_self _ _, fun z hz ↦ ?_, by dsimp only; omega, fun l hl ↦ ?_⟩
  · obtain ⟨n, hn, t1, t2, t3, t4, t5⟩ := p.ok j' z z' hz hz' ne
    have zs := (p.mem j' z hz).1
    have zs' := (p.mem j' z' hz').1
    refine ⟨n, by omega, fun l hl ↦ ?_, ?_, ?_, ?_, fun hv l hl ↦ ?_⟩
    · rw [xo zs, xo zs', t1 l hl]
    · rwa [xo zs, xo zs']
    · rwa [Side, ao hn]
    · rwa [Side, ao hn]
    · rw [Side, Side, ao (hl.trans hn), ao (hl.trans hn)]
      exact t5 hv l hl
  · dsimp only at hz ⊢
    by_cases h : z = y
    · subst h
      refine ⟨N, by omega, fun l hl ↦ by rw [xi hl, xo ys], ?_, ?_⟩
      · rw [xo ys]
        simp only [x, ite_true]
        cases p.x z N <;> decide
      · rintro ⟨-, h⟩
        simp only [a, hN, and_self, ite_true] at h
        cases h' : p.e j z <;> simp [h'] at h
    · obtain ⟨n, hn, t1, t2, -, t4, -⟩ := p.ok j y z hy hz (Ne.symm h)
      have zs := (p.mem j z hz).1
      refine ⟨n, by omega, fun l hl ↦ ?_, ?_, ?_⟩
      · rw [xi (by omega), xo zs, t1 l hl]
      · rwa [xi (by omega), xo zs]
      · rwa [Side, ao hn]
  · dsimp only
    rw [xi (hl.trans_le hk), xo ys]

/-- Forgetting the new promises in one column. -/
private theorem exists_strip (h : Ext p u) (h' : Ext q u) (j : J) (hq : ¬ q.Has j) :
    ∃ r, Ext p r ∧ Ext q r ∧ ∀ i, (j, i) ∈ r.d → (j, i) ∈ p.d := by
  classical
  refine ⟨{ u with
    d := u.d.filter fun z ↦ z.1 ≠ j ∨ z ∈ p.d
    mem := fun j i hi ↦ u.mem j i (Finset.mem_filter.mp hi).1
    ok := fun j i k hi hk ↦ u.ok j i k (Finset.mem_filter.mp hi).1 (Finset.mem_filter.mp hk).1 },
    ⟨h.s, h.h, h.x, h.a, fun z hz ↦ Finset.mem_filter.mpr ⟨h.d hz, .inr hz⟩, h.c⟩,
    ⟨h'.s, h'.h, h'.x, h'.a, fun z hz ↦ Finset.mem_filter.mpr ⟨h'.d hz, .inl ?_⟩, h'.c⟩,
    fun i hi ↦ (Finset.mem_filter.mp hi).2.resolve_left fun h ↦ h rfl⟩
  rintro rfl
  exact hq ⟨z.2, hz⟩

/-- Every column can be used. -/
private theorem exists_has (hD : ∀ j, (D j).Nonempty) (p : Cond D) (j : J) :
    ∃ q, Ext p q ∧ q.Has j := by
  classical
  by_cases h : p.Has j
  · exact ⟨p, Ext.refl p, h⟩
  obtain ⟨i, hi⟩ := hD j
  let p' : Cond D := { p with
    s := insert i p.s
    mem := fun j' z hz ↦ ⟨Finset.mem_insert_of_mem (p.mem j' z hz).1, (p.mem j' z hz).2⟩ }
  have hp : Ext p p' := ⟨Finset.subset_insert _ _, le_rfl, fun _ _ _ _ ↦ rfl, fun _ _ _ _ ↦ rfl,
    subset_rfl, fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩⟩
  obtain ⟨u, hu, hm, -⟩ := exists_promise (q := p') (fun z hz ↦ (h ⟨z, hz⟩).elim)
    (Finset.mem_insert_self _ _) hi (fun hz ↦ h ⟨i, hz⟩) false false
  exact ⟨u, hp.trans hu, i, hm⟩

/-! ### The main density argument -/

/-- The strings of two points have been compared below `k` and agree. -/
private def Agree (q : Cond D) (y z : I) (k : ℕ) : Prop :=
  k ≤ q.h ∧ y ∈ q.s ∧ z ∈ q.s ∧ ∀ l < k, q.x y l = q.x z l

private theorem Agree.ext {y z : I} {k : ℕ} (H : Agree p y z k) (h : Ext p q) : Agree q y z k :=
  ⟨H.1.trans h.h, h.s H.2.1, h.s H.2.2.1, fun l hl ↦ by
    rw [h.x _ H.2.1 l (hl.trans_le H.1), h.x _ H.2.2.1 l (hl.trans_le H.1), H.2.2.2 l hl]⟩

/-- Let `C` be read as a name for a set of points and `F` as a name for a function from the points
to the natural numbers. In some column `j` which does not depend on `F`, near every point there are
a string and a number `n`, such that the points of the column with sign `v`, the side given by `C`
and value `n` are dense in the column above this string. -/
private theorem density (hD : ∀ j j', j ≠ j' → (D j ∩ D j').Countable)
    (hDu : ∀ j, ¬ (D j).Countable)
    (hJ : ∀ S : I → Set J, (∀ i, (S i).Countable) → ∃ j, ∀ i, j ∉ S i)
    (C : Cond D → I → Bool → Prop) (Cd : ∀ p i, ∃ q, Ext p q ∧ ∃ e, C q i e)
    (Cm : ∀ p q i e, Ext p q → C p i e → C q i e) :
    ∃ j, ∀ F : Cond D → I → ℕ → Prop, (∀ p q i n, Ext p q → F p i n → F q i n) →
      ∀ v p, (∀ q, Ext p q → ∀ i, ∃ r, Ext q r ∧ ∃ n, F r i n) → ∀ y, (j, y) ∈ p.d → ∀ k,
      ∃ q, Ext p q ∧ ∃ i, (j, i) ∈ q.d ∧ Agree q y i k ∧ ∃ k₁ n, ∀ r, Ext q r →
        ∀ z, (j, z) ∈ r.d → Agree r i z k₁ → ∀ k₂, ∃ s, Ext r s ∧ ∃ w, (j, w) ∈ s.d ∧
          s.v j w = v ∧ C s w (s.e j w) ∧ F s w n ∧ Agree s z w k₂ ∧
          ∃ l < s.h, s.x w l ≠ s.x z l := by
  classical
  -- Choose maximal antichains deciding `C`, and a column which they do not mention.
  have anti (i : I) : ∃ A : Set (Cond D), A.Countable ∧ (∀ p ∈ A, ∃ e, C p i e) ∧
      ∀ p, ∃ b ∈ A, ∃ u, Ext p u ∧ Ext b u := by
    obtain ⟨A, hA⟩ := zorn_subset {A : Set (Cond D) | (∀ p ∈ A, ∃ e, C p i e) ∧
        ∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ ∃ u, Ext p u ∧ Ext q u} fun c hc ch ↦ by
      refine ⟨⋃₀ c, ⟨fun p ⟨a, ha, hp⟩ ↦ (hc ha).1 p hp, ?_⟩, fun a ha ↦ subset_sUnion_of_mem ha⟩
      rintro p ⟨a, ha, hp⟩ q ⟨b, hb, hq⟩
      rcases ch.total ha hb with h | h
      · exact (hc hb).2 p (h hp) q hq
      · exact (hc ha).2 p hp q (h hq)
    refine ⟨A, chain_condition hD A hA.prop.2, hA.prop.1, fun p ↦ ?_⟩
    obtain ⟨q, hq, e, he⟩ := Cd p i
    by_contra! H
    have no : ∀ b ∈ A, ¬ ∃ u, Ext q u ∧ Ext b u :=
      fun b hb ⟨u, hu, hu'⟩ ↦ H b hb u (hq.trans hu) hu'
    have qA : q ∈ A := by
      refine hA.le_of_ge (y := insert q A) ⟨?_, ?_⟩ (subset_insert _ _) (mem_insert _ _)
      · rintro p (rfl | hp)
        · exact ⟨e, he⟩
        · exact hA.prop.1 p hp
      · rintro a (rfl | ha) b (rfl | hb) ne
        · exact (ne rfl).elim
        · exact no b hb
        · exact fun ⟨u, h, h'⟩ ↦ no a ha ⟨u, h', h⟩
        · exact hA.prop.2 a ha b hb ne
    exact no q qA ⟨q, Ext.refl q, Ext.refl q⟩
  choose A hAc hAC hA using anti
  obtain ⟨j, hj⟩ := hJ (fun i ↦ ⋃ b ∈ A i, Prod.fst '' (b.d : Set (J × I))) fun i ↦
    (hAc i).biUnion fun b _ ↦ b.d.countable_toSet.image _
  have hj' : ∀ i, ∀ b ∈ A i, ¬ b.Has j := fun i b hb ⟨z, hz⟩ ↦
    hj i (mem_iUnion₂.mpr ⟨b, hb, _, hz, rfl⟩)
  refine ⟨j, fun F Fm v p Fd y hy k ↦ ?_⟩
  by_contra! H
  -- Add a promise at every further point of the column.
  have step (i : I) (hi : i ∈ D j) (hp : i ∉ p.s) : ∃ q n, Ext p q ∧ (j, i) ∈ q.d ∧
      Agree q y i k ∧ q.v j i = v ∧ C q i (q.e j i) ∧ F q i n := by
    obtain ⟨q, h1, h2, h3, h4, h5, h6⟩ := exists_near hy hp k
    obtain ⟨b, hb, u, hu, hbu⟩ := hA i q
    obtain ⟨e, he⟩ := hAC i b hb
    obtain ⟨r, hr, hbr, hd⟩ := exists_strip hu hbu j (hj' i b hb)
    obtain ⟨s, hs, s1, s2, s3⟩ := exists_promise (h4.ext hr h3 hd) (hr.s h3) hi
      (fun h ↦ hp (p.mem _ _ (h2 ▸ hd i h)).1) e v
    obtain ⟨t, ht, n, hn⟩ := Fd s (h1.trans (hr.trans hs)) i
    obtain ⟨c1, c2, -⟩ := ht.c _ _ s1
    refine ⟨t, n, h1.trans (hr.trans (hs.trans ht)), ht.d s1,
      Agree.ext ⟨h5, h1.s (p.mem _ _ hy).1, h3, h6⟩ (hr.trans (hs.trans ht)), c2.trans s3, ?_, hn⟩
    rw [c1, s2]
    exact Cm _ _ _ _ (hbr.trans (hs.trans ht)) he
  have hu : ¬ (D j \ p.s).Countable := fun h ↦
    hDu j ((h.union p.s.countable_toSet).mono fun i hi ↦ by
      by_cases h : i ∈ p.s
      · exact .inr h
      · exact .inl ⟨hi, h⟩)
  have : ∀ i, ∃ q n, i ∈ D j \ p.s → Ext p q ∧ (j, i) ∈ q.d ∧
      Agree q y i k ∧ q.v j i = v ∧ C q i (q.e j i) ∧ F q i n := fun i ↦ by
    by_cases hi : i ∈ D j \ p.s
    · obtain ⟨q, n, h⟩ := step i hi.1 hi.2
      exact ⟨q, n, fun _ ↦ h⟩
    · exact ⟨p, 0, fun h ↦ (hi h).elim⟩
  choose q n hq using this
  obtain ⟨t, ht⟩ := exists_uncountable_fibre hu n
  obtain ⟨i, hi, copy⟩ := exists_copies hD q some ht
  obtain ⟨e1, e2, e3, -⟩ := hq i hi.1
  obtain ⟨r, hr, z, hz, hiz, k₂, bad⟩ := H (q i) e1 i e2 e3 (q i).h t
  obtain ⟨i', hi', hZ, σ, a1, a2, a3, a4, a5, a6, a7, a8, a9⟩ :=
    copy r hr r.s r.s.countable_toSet
  obtain ⟨f1, f2, f3, f4, f5, f6⟩ := hq i' hi'.1
  have is' := ((q i').mem _ _ f2).1
  have hσ : σ i' = i := (Option.some.inj (a9 i' is' rfl)).symm
  have hjr : r.Has j := ⟨z, hz⟩
  let ρ (y : I) : I := if y = i' then z else σ y
  obtain ⟨u, u1, u2, u3⟩ := amalgam r (q i') σ ρ k₂ a1 a2 a3 a4 a5 a6
    (fun y hy ↦ by
      by_cases h : y = i'
      · simp only [ρ, h, ite_true]
        exact (r.mem _ _ hz).1
      · simp only [ρ, h, ite_false]
        exact a7 y hy)
    (fun y hy hy' j' h' hc ↦ by
      by_cases h : y = i'
      · subst h
        simp only [ρ, ite_true]
        rwa [a6 _ hy hy' j' j h' f2 hc hjr]
      · simp only [ρ, h, ite_false]
        exact (a4 _ _ h' hc).1)
    (fun y hy hy' l hl ↦ by
      by_cases h : y = i'
      · subst h
        simp only [ρ, ite_true, hσ]
        exact (hiz.2.2.2 l (a8 ▸ hl)).symm
      · simp only [ρ, h, ite_false])
  obtain ⟨m, m1, m2, m3, m4⟩ := u3 i' is' hZ
  simp only [ρ, ite_true] at m3 m4
  obtain ⟨c1, c2, -⟩ := u2.c _ _ f2
  have ht' : n i' = t := hi'.2
  refine m4 (bad u u1 i' (u2.d f2) (c2.trans f4) (c1 ▸ Cm _ _ _ _ u2 f5) (Fm _ _ _ _ u2 (ht' ▸ f6))
    ⟨by omega, u1.s (r.mem _ _ hz).1, u2.s is', fun l hl ↦ (m3 l (hl.trans_le m2)).symm⟩ m m1)

end Finite

/-! ## An almost disjoint family of columns -/

/-- There are more than `ℵ₁` uncountable subsets of a set of size `ℵ₁` with countable pairwise
intersections. They are the graphs of a maximal family of eventually different functions. -/
private theorem exists_columns : ∃ (I J : Type) (D : J → Set I),
    (∀ j j', j ≠ j' → (D j ∩ D j').Countable) ∧ (∀ j, ¬ (D j).Countable) ∧
      ∀ S : I → Set J, (∀ i, (S i).Countable) → ∃ j, ∀ i, j ∉ S i := by
  have mk : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by simp [OmegaOne]
  have hu : ¬ (univ : Set OmegaOne).Countable := by
    rw [countable_univ_iff, ← Cardinal.mk_le_aleph0_iff, mk, not_le]
    exact Cardinal.aleph0_lt_aleph_one
  obtain ⟨T, hT⟩ := zorn_subset {T : Set (OmegaOne → OmegaOne) | ∀ f ∈ T, ∀ g ∈ T, f ≠ g →
      {a | f a = g a}.Countable} fun c hc ch ↦ by
    refine ⟨⋃₀ c, ?_, fun a ha ↦ subset_sUnion_of_mem ha⟩
    rintro f ⟨a, ha, hf⟩ g ⟨b, hb, hg⟩
    rcases ch.total ha hb with h | h
    · exact hc hb f (h hf) g hg
    · exact hc ha f hf g (h hg)
  refine ⟨OmegaOne × OmegaOne, T, fun f ↦ {z | f.val z.1 = z.2}, fun f g ne ↦ ?_, fun f h ↦ ?_,
    fun S hS ↦ ?_⟩
  · refine ((hT.prop _ f.property _ g.property (fun h ↦ ne (Subtype.ext h))).image
      fun a ↦ (a, f.val a)).mono ?_
    rintro ⟨a, b⟩ ⟨h, h'⟩
    have h : f.val a = b := h
    have h' : g.val a = b := h'
    exact ⟨a, h.trans h'.symm, Prod.ext rfl h⟩
  · refine hu ((h.preimage (f := fun a ↦ (a, f.val a)) fun a b h ↦ congrArg Prod.fst h).mono ?_)
    exact fun a _ ↦ rfl
  by_contra! H
  choose i hi using H
  have : ∀ z, ∃ e : T → ℕ, InjOn e (S z) := fun z ↦ countable_iff_exists_injOn.mp (hS z)
  choose e he using this
  have inj : Function.Injective fun j ↦ (i j, e (i j) j) := fun j k h ↦ by
    obtain ⟨h1, h2⟩ := Prod.mk.inj h
    rw [← h1] at h2
    exact he (i j) (hi j) (h1 ▸ hi k) h2
  obtain ⟨c⟩ : Nonempty ((OmegaOne × OmegaOne) × ℕ ↪ OmegaOne) := by
    rw [← Cardinal.le_def]
    simp [Cardinal.mk_prod, mk]
  let r (j : T) : OmegaOne := c (i j, e (i j) j)
  have hr : Function.Injective r := c.injective.comp inj
  have next (a : OmegaOne) : ∃ b, ∀ j, r j ≤ a → j.val a ≠ b := by
    by_contra! H
    have hc : {j | r j ≤ a}.Countable := by
      refine (Countable.preimage ?_ hr : (r ⁻¹' Iic a).Countable)
      rw [← Iio_union_right]
      exact (OmegaOne.countable_Iio a).union (countable_singleton a)
    exact hu ((hc.image fun j ↦ j.val a).mono fun b _ ↦ H b)
  choose f hf using next
  have fT : f ∈ T := by
    refine hT.le_of_ge (y := insert f T) ?_ (subset_insert _ _) (mem_insert _ _)
    have key (g) (hg : g ∈ T) : {a | f a = g a}.Countable :=
      (OmegaOne.countable_Iio (r ⟨g, hg⟩)).mono fun a ha ↦ by
        by_contra h
        exact hf a ⟨g, hg⟩ (not_lt.mp h) (Eq.symm ha)
    rintro g (rfl | hg) k (rfl | hk) ne
    · exact (ne rfl).elim
    · exact key k hk
    · exact (key g hg).mono fun a ha ↦ Eq.symm ha
    · exact hT.prop g hg k hk ne
  exact hf (r ⟨f, fT⟩) ⟨f, fT⟩ le_rfl rfl

/-! ## The two sentences -/

section Sentences

open Forcing FormulaMeta TransitiveModel TreePoset CaptureFormula

private abbrev Z := ZFSet.{0}
local notation "Ω" => ZFSet.omega
local notation "P₂" => ZFSet.pair
local notation "Bits" => zfNat 2

/-- The value at `n` of the point (`t = 0`) or of the label function (`t = 1`) of `i` is `b`. -/
private def bit (t i n b : Z) : Z := P₂ (P₂ t i) (P₂ n b)

/-- The promise of `i` in the column `j` has the side `e`, the sign `v` and the first level `m`. -/
private def prom (j i e v m : Z) : Z := P₂ (P₂ (zfNat 2) j) (P₂ (P₂ i m) (P₂ e v))

private def InCol (p j i : Z) : Prop := ∃ e ∈ Bits, ∃ v ∈ Bits, ∃ m ∈ Ω, prom j i e v m ∈ p

private def Same (p i z k : Z) : Prop :=
  ∀ l ∈ k, ∃ b ∈ Bits, bit (zfNat 0) i l b ∈ p ∧ bit (zfNat 0) z l b ∈ p

private def OnSide (p i e m n : Z) : Prop := n ∉ m ∧ bit (zfNat 1) i n e ∈ p

private def Legal (P I J : Z) : Prop :=
  ∀ p ∈ P, ∀ j ∈ J, ∀ i ∈ I, ∀ k ∈ I, ∀ e ∈ Bits, ∀ f ∈ Bits, ∀ m ∈ Ω, ∀ m' ∈ Ω,
    prom j i e (zfNat 0) m ∈ p → prom j k f (zfNat 1) m' ∈ p → ∀ n ∈ Ω, ∀ b ∈ Bits, ∀ b' ∈ Bits,
      bit (zfNat 0) i n b ∈ p → bit (zfNat 0) k n b' ∈ p → Same p i k n →
        ¬ (OnSide p i e m n ∧ OnSide p k f m' n) ∧
        (b ≠ b' → ¬ OnSide p i e m n ∧ ¬ OnSide p k f m' n)

private def Frame (P I J : Z) : Prop :=
  ∅ ∈ P ∧
  (∀ p ∈ P, ∀ t ∈ Bits, ∀ i ∈ I, ∀ n ∈ Ω, ∀ b ∈ Bits, ∀ b' ∈ Bits, bit t i n b ∈ p →
    bit t i n b' ∈ p → b = b') ∧
  (∀ p ∈ P, ∀ i ∈ I, ∀ n ∈ Ω, ∃ q ∈ P, p ⊆ q ∧ ∀ l ∈ n, ∀ t ∈ Bits, ∃ b ∈ Bits,
    bit t i l b ∈ q) ∧
  (∀ p ∈ P, ∀ j ∈ J, ∀ i ∈ I, ∀ e ∈ Bits, ∀ v ∈ Bits, ∀ m ∈ Ω, ∀ e' ∈ Bits, ∀ v' ∈ Bits,
    ∀ m' ∈ Ω, prom j i e v m ∈ p → prom j i e' v' m' ∈ p → e = e' ∧ v = v' ∧ m = m') ∧
  Legal P I J ∧
  ∀ p ∈ P, ∀ j ∈ J, ∃ q ∈ P, p ⊆ q ∧ ∃ i ∈ I, InCol q j i

/-- The relation `C` between conditions and pairs of an index and a number
passes to stronger conditions. -/
private def Upward (P I C : Z) : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, p ⊆ q → ∀ i ∈ I, ∀ e ∈ Ω, P₂ p (P₂ i e) ∈ C → P₂ q (P₂ i e) ∈ C

private def Late (P I C F j v z s n k : Z) : Prop :=
  s ∈ P ∧ ∃ w ∈ I, ∃ e ∈ Bits, ∃ m ∈ Ω, prom j w e v m ∈ s ∧ P₂ s (P₂ w e) ∈ C ∧
    P₂ s (P₂ w n) ∈ F ∧ Same s z w k ∧ ∃ l ∈ Ω, ∃ b ∈ Bits, ∃ b' ∈ Bits, b ≠ b' ∧
      bit (zfNat 0) w l b ∈ s ∧ bit (zfNat 0) z l b' ∈ s

private def Good (P I C F j v y k q : Z) : Prop :=
  ∃ i ∈ I, InCol q j i ∧ Same q y i k ∧ ∃ k₁ ∈ Ω, ∃ n ∈ Ω, ∀ r ∈ P, q ⊆ r → ∀ z ∈ I,
    InCol r j z → Same r i z k₁ → ∀ k₂ ∈ Ω, ∃ s ∈ P, r ⊆ s ∧ Late P I C F j v z s n k₂

/-- The property of the finite conditions which we transfer to a countable model. -/
private def Ground (M : Set Z) : Prop :=
  ∃ P ∈ M, ∃ I ∈ M, ∃ J ∈ M, Frame P I J ∧ ∀ C ∈ M, Upward P I C →
    (∀ p ∈ P, ∀ i ∈ I, ∃ q ∈ P, p ⊆ q ∧ ∃ e ∈ Bits, P₂ q (P₂ i e) ∈ C) →
    ∃ j ∈ J, ∀ F ∈ M, Upward P I F → ∀ v ∈ Bits, ∀ p ∈ P,
      (∀ q ∈ P, p ⊆ q → ∀ i ∈ I, ∃ r ∈ P, q ⊆ r ∧ ∃ n ∈ Ω, P₂ r (P₂ i n) ∈ F) →
      ∀ y ∈ I, InCol p j y → ∀ k ∈ Ω, ∃ q ∈ P, p ⊆ q ∧ Good P I C F j v y k q

/-- The points coded by `X` with indices `i` and `z` agree below `k`. -/
private def Near (X i z k : Z) : Prop := ∀ l ∈ k, P₂ i l ∈ X ↔ P₂ z l ∈ X

/-- If the points of `B` are divided into countably many parts, then near each point of `A` some
part is dense in an open part of `A`. -/
private def Thick (I X A B F : Z) : Prop :=
  (∀ i ∈ I, ∃ n ∈ Ω, P₂ i n ∈ F) → ∀ y ∈ A, ∀ k ∈ Ω, ∃ i ∈ A, Near X y i k ∧
    ∃ k₁ ∈ Ω, ∃ n ∈ Ω, ∀ z ∈ A, Near X i z k₁ → ∀ k₂ ∈ Ω, ∃ w ∈ B, P₂ w n ∈ F ∧ Near X z w k₂ ∧
      ∃ l ∈ Ω, ¬ (P₂ w l ∈ X ↔ P₂ z l ∈ X)

/-- The levels in `S` contain a tail of the side given by `c`. -/
private def Tail (Y B c S : Z) : Prop :=
  ∀ i ∈ B, ∃ m ∈ Ω, ∀ n ∈ Ω, n ∉ m → (P₂ i n ∈ Y ↔ i ∈ c) → P₂ i n ∈ S

private def Split (X A B S : Z) : Prop :=
  ∀ i ∈ A, ∀ k ∈ B, ∀ n ∈ Ω, Near X i k n → ¬ (P₂ i n ∈ S ∧ P₂ k n ∈ S) ∧
    (¬ (P₂ i n ∈ X ↔ P₂ k n ∈ X) → P₂ i n ∉ S ∧ P₂ k n ∉ S)

/-- There are points and labels such that every choice of sides is met by two sets of points
which are nowhere meagre in their common closure and whose sides are disjoint. -/
private def Claim (M : Set Z) : Prop :=
  ∃ I ∈ M, ∃ X ∈ M, ∃ Y ∈ M, ∀ c ∈ M, ∃ A ∈ M, ∃ A₀ ∈ M, ∃ A₁ ∈ M, ∃ S ∈ M,
    (∃ i ∈ I, i ∈ A) ∧ A ⊆ I ∧ A₀ ⊆ A ∧ A₁ ⊆ A ∧ Tail Y A₀ c S ∧ Tail Y A₁ c S ∧
    Split X A₀ A₁ S ∧ ∀ F ∈ M, Thick I X A A₀ F ∧ Thick I X A A₁ F

/-! ### These properties are first order -/

private theorem prom_u (j i e v m : ℕ) :
    Term.{0} fun _ _ ρ ↦ prom (ρ j) (ρ i) (ρ e) (ρ v) (ρ m) := by unfold prom; uform_auto

private theorem inCol_u (p j i : ℕ) : Uniform.{0} fun _ _ ρ ↦ InCol (ρ p) (ρ j) (ρ i) := by
  unfold InCol; uform_auto [prom_u]

private theorem same_u (p i z k : ℕ) :
    Uniform.{0} fun _ _ ρ ↦ Same (ρ p) (ρ i) (ρ z) (ρ k) := by
  unfold Same bit; uform_auto

private theorem onSide_u (p i e m n : ℕ) :
    Uniform.{0} fun _ _ ρ ↦ OnSide (ρ p) (ρ i) (ρ e) (ρ m) (ρ n) := by
  unfold OnSide bit; uform_auto

private theorem legal_u (P I J : ℕ) : Uniform.{0} fun _ _ ρ ↦ Legal (ρ P) (ρ I) (ρ J) := by
  unfold Legal bit prom; uform_auto [same_u, onSide_u]

private theorem frame_u (P I J : ℕ) : Uniform.{0} fun _ _ ρ ↦ Frame (ρ P) (ρ I) (ρ J) := by
  unfold Frame bit prom; uform_auto [legal_u, inCol_u]

private theorem upward_u (P I C : ℕ) :
    Uniform.{0} fun _ _ ρ ↦ Upward (ρ P) (ρ I) (ρ C) := by
  unfold Upward; uform_auto

private theorem late_u (P I C F j v z s n k : ℕ) : Uniform.{0} fun _ _ ρ ↦
    Late (ρ P) (ρ I) (ρ C) (ρ F) (ρ j) (ρ v) (ρ z) (ρ s) (ρ n) (ρ k) := by
  unfold Late bit prom; uform_auto [same_u]

private theorem good_u (P I C F j v y k q : ℕ) : Uniform.{0} fun _ _ ρ ↦
    Good (ρ P) (ρ I) (ρ C) (ρ F) (ρ j) (ρ v) (ρ y) (ρ k) (ρ q) := by
  unfold Good; uform_auto [same_u, inCol_u, late_u]

private theorem ground_sentence : HasSentence fun M _ ↦ Ground M := by
  have : ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (M : Set Z) [TransitiveModel M]
      (ρ : ℕ → Z), (∀ i, ρ i ∈ M) → (Realize M φ ρ ↔ Ground M) := by
    unfold Ground
    zf_sentence [frame_u, upward_u, inCol_u, good_u]
  obtain ⟨φ, hs, h⟩ := this
  exact ⟨φ, hs, fun K _ ↦ h K (fun _ ↦ ∅) fun _ ↦ TransitiveModel.empty_mem K⟩

private theorem near_u (X i z k : ℕ) :
    Uniform.{0} fun _ _ ρ ↦ Near (ρ X) (ρ i) (ρ z) (ρ k) := by unfold Near; uform_auto

private theorem thick_u (I X A B F : ℕ) :
    Uniform.{0} fun _ _ ρ ↦ Thick (ρ I) (ρ X) (ρ A) (ρ B) (ρ F) := by
  unfold Thick; uform_auto [near_u]

private theorem claim_sentence : HasSentence fun M _ ↦ Claim M := by
  have : ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (M : Set Z) [TransitiveModel M]
      (ρ : ℕ → Z), (∀ i, ρ i ∈ M) → (Realize M φ ρ ↔ Claim M) := by
    unfold Claim Tail Split
    zf_sentence [near_u, thick_u]
  obtain ⟨φ, hs, h⟩ := this
  exact ⟨φ, hs, fun K _ ↦ h K (fun _ ↦ ∅) fun _ ↦ TransitiveModel.empty_mem K⟩

/-! ### The conditions as sets -/

section Codes

variable {I J : Type} {D : J → Set I}

/-- A code of the elements of a type. -/
private noncomputable def codes (α : Type) : UniverseCode α (preorderConditions α) :=
  ⟨preorderCode, preorderCode_injective, fun _ ↦ mem_preorderConditions⟩

private def bb (b : Bool) : Z := zfNat (if b then 1 else 0)

private theorem bb_inj {b c : Bool} : bb b = bb c ↔ b = c := by
  cases b <;> cases c <;> simp [bb, zfNat_injective.eq_iff]

private theorem all_bits {Q : Z → Prop} : (∀ b ∈ Bits, Q b) ↔ ∀ b, Q (bb b) := by
  constructor
  · intro h b
    refine h _ (zfNat_mem_iff.mpr ?_)
    cases b <;> decide
  · intro h b hb
    rcases mem_zfNat_two.mp hb with rfl | rfl
    · exact h false
    · exact h true

private theorem ex_bits {Q : Z → Prop} : (∃ b ∈ Bits, Q b) ↔ ∃ b, Q (bb b) := by
  have := (all_bits (Q := fun b ↦ ¬ Q b)).not
  push Not at this
  exact this

/-- The single pieces of information in a condition. -/
private inductive Fact (I J : Type)
  | point (i : I)
  | level (n : ℕ)
  | value (t : Bool) (i : I) (n : ℕ) (b : Bool)
  | promise (j : J) (i : I) (e v : Bool) (m : ℕ)

private noncomputable def Fact.enc : Fact I J → Z
  | point i => P₂ (P₂ (zfNat 3) ((codes I).enc i)) ∅
  | level n => P₂ (P₂ (zfNat 4) (zfNat n)) ∅
  | value t i n b => bit (bb t) ((codes I).enc i) (zfNat n) (bb b)
  | promise j i e v m => prom ((codes J).enc j) ((codes I).enc i) (bb e) (bb v) (zfNat m)

private theorem Fact.enc_inj : Function.Injective (Fact.enc (I := I) (J := J)) := by
  have nb (k : ℕ) (hk : 2 ≤ k) (t : Bool) : zfNat.{0} k ≠ bb t := fun h ↦ by
    have := zfNat_injective h
    split_ifs at this <;> omega
  have n3 := nb 3 (by decide)
  have n4 := nb 4 (by decide)
  have n2 := nb 2 le_rfl
  rintro (i | n | ⟨t, i, n, b⟩ | ⟨j, i, e, v, m⟩)
    (i' | n' | ⟨t', i', n', b'⟩ | ⟨j', i', e', v', m'⟩) h
    <;> simp only [Fact.enc, bit, prom, ZFSet.pair_inj, bb_inj, zfNat_injective.eq_iff,
      (codes I).inj.eq_iff, (codes J).inj.eq_iff, n3, n4, n2, (n3 _).symm, (n4 _).symm,
      (n2 _).symm, false_and, and_true, true_and, Nat.reduceEqDiff] at h
  · rw [h]
  · rw [h]
  · obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := h
    rfl
  · obtain ⟨rfl, ⟨rfl, rfl⟩, rfl, rfl⟩ := h
    rfl

private def Holds (p : Cond D) : Fact I J → Prop
  | .point i => i ∈ p.s
  | .level n => n < p.h
  | .value t i n b => i ∈ p.s ∧ n < p.h ∧ (if t then p.a i n else p.x i n) = b
  | .promise j i e v m => (j, i) ∈ p.d ∧ p.e j i = e ∧ p.v j i = v ∧ p.m j i = m

private noncomputable def code (p : Cond D) : Z :=
  ZFSet.range fun f : {f : Fact I J // Holds p f} ↦ f.val.enc

private theorem mem_code {p : Cond D} {f : Fact I J} : f.enc ∈ code p ↔ Holds p f := by
  rw [code, ZFSet.mem_range]
  exact ⟨fun ⟨g, h⟩ ↦ Fact.enc_inj h ▸ g.property, fun h ↦ ⟨⟨f, h⟩, rfl⟩⟩

private theorem code_subset {p q : Cond D} : code p ⊆ code q ↔ Ext p q := by
  have : code p ⊆ code q ↔ ∀ f, Holds p f → Holds q f := by
    constructor
    · exact fun h f hf ↦ mem_code.mp (h (mem_code.mpr hf))
    · intro h z hz
      obtain ⟨⟨f, hf⟩, rfl⟩ := ZFSet.mem_range.mp hz
      exact mem_code.mpr (h f hf)
  rw [this]
  constructor
  · intro h
    refine ⟨fun i hi ↦ h (.point i) hi, ?_,
      fun i hi l hl ↦ (h (.value false i l _) ⟨hi, hl, rfl⟩).2.2,
      fun i hi l hl ↦ (h (.value true i l _) ⟨hi, hl, rfl⟩).2.2,
      fun z hz ↦ (h (.promise z.1 z.2 _ _ _) ⟨hz, rfl, rfl, rfl⟩).1,
      fun j i hi ↦ (h (.promise j i _ _ _) ⟨hi, rfl, rfl, rfl⟩).2⟩
    by_contra! hh
    exact lt_irrefl _ (h (.level q.h) hh)
  · rintro h (i | n | ⟨t, i, n, b⟩ | ⟨j, i, e, v, m⟩) hf
    · exact h.s hf
    · exact lt_of_lt_of_le hf h.h
    · obtain ⟨h1, h2, h3⟩ := hf
      refine ⟨h.s h1, h2.trans_le h.h, ?_⟩
      rw [h.a i h1 n h2, h.x i h1 n h2, h3]
    · obtain ⟨h1, h2, h3, h4⟩ := hf
      obtain ⟨c1, c2, c3⟩ := h.c j i h1
      exact ⟨h.d h1, c1.trans h2, c2.trans h3, c3.trans h4⟩

private theorem bit_mem {p : Cond D} {t : Bool} {i : I} {n : ℕ} {b : Bool} :
    bit (bb t) ((codes I).enc i) (zfNat n) (bb b) ∈ code p ↔
      i ∈ p.s ∧ n < p.h ∧ (if t then p.a i n else p.x i n) = b :=
  mem_code (f := .value t i n b)

private theorem prom_mem {p : Cond D} {j : J} {i : I} {e v : Bool} {m : ℕ} :
    prom ((codes J).enc j) ((codes I).enc i) (bb e) (bb v) (zfNat m) ∈ code p ↔
      (j, i) ∈ p.d ∧ p.e j i = e ∧ p.v j i = v ∧ p.m j i = m :=
  mem_code (f := .promise j i e v m)

private theorem inCol_code {p : Cond D} {j : J} {i : I} :
    InCol (code p) ((codes J).enc j) ((codes I).enc i) ↔ (j, i) ∈ p.d := by
  simp only [InCol, ex_bits, UniverseCode.nat.ex_iff]
  exact ⟨fun ⟨_, _, _, h⟩ ↦ (prom_mem.mp h).1, fun h ↦ ⟨_, _, _, prom_mem.mpr ⟨h, rfl, rfl, rfl⟩⟩⟩

private theorem same_code {p : Cond D} {i z : I} {k : ℕ} :
    Same (code p) ((codes I).enc i) ((codes I).enc z) (zfNat k) ↔
      ∀ l < k, i ∈ p.s ∧ z ∈ p.s ∧ l < p.h ∧ p.x i l = p.x z l := by
  have : Same (code p) ((codes I).enc i) ((codes I).enc z) (zfNat k) ↔ ∀ l < k, ∃ b,
      bit (bb false) ((codes I).enc i) (zfNat l) (bb b) ∈ code p ∧
      bit (bb false) ((codes I).enc z) (zfNat l) (bb b) ∈ code p := by
    simp only [Same, ex_bits]
    exact UniverseCode.all_mem_nat (P := fun l ↦ ∃ b,
      bit (bb false) ((codes I).enc i) l (bb b) ∈ code p ∧
      bit (bb false) ((codes I).enc z) l (bb b) ∈ code p)
  rw [this]
  refine forall₂_congr fun l _ ↦ ⟨fun ⟨b, h, h'⟩ ↦ ?_, fun ⟨h1, h2, h3, h4⟩ ↦
    ⟨_, bit_mem.mpr ⟨h1, h3, rfl⟩, bit_mem.mpr ⟨h2, h3, h4.symm⟩⟩⟩
  obtain ⟨h1, h2, h3⟩ := bit_mem.mp h
  obtain ⟨h4, -, h5⟩ := bit_mem.mp h'
  exact ⟨h1, h4, h2, h3.trans h5.symm⟩

private theorem same_agree {p : Cond D} {i z : I} {k : ℕ} (hi : i ∈ p.s) (hz : z ∈ p.s) :
    Same (code p) ((codes I).enc i) ((codes I).enc z) (zfNat k) ↔ Agree p i z k := by
  rw [same_code]
  refine ⟨fun h ↦ ⟨?_, hi, hz, fun l hl ↦ (h l hl).2.2.2⟩,
    fun h l hl ↦ ⟨hi, hz, hl.trans_le h.1, h.2.2.2 l hl⟩⟩
  by_contra! hk
  exact lt_irrefl _ (h _ hk).2.2.1

private theorem onSide_code {p : Cond D} {i : I} {e : Bool} {m n : ℕ} :
    OnSide (code p) ((codes I).enc i) (bb e) (zfNat m) (zfNat n) ↔
      i ∈ p.s ∧ n < p.h ∧ Side m (p.a i) e n := by
  have : bit (zfNat 1) ((codes I).enc i) (zfNat n) (bb e) ∈ code p ↔ _ := bit_mem (t := true)
  rw [OnSide, this, zfNat_mem_iff, not_lt, Side]
  simp only [ite_true]
  tauto

/-- The set of all codes of conditions. -/
private noncomputable def conds (D : J → Set I) : Z := ZFSet.range (code (D := D))

private theorem all_conds {Q : Z → Prop} : (∀ p ∈ conds D, Q p) ↔ ∀ p : Cond D, Q (code p) :=
  ⟨fun h p ↦ h _ (ZFSet.mem_range.mpr ⟨p, rfl⟩), fun h z hz ↦ by
    obtain ⟨p, rfl⟩ := ZFSet.mem_range.mp hz
    exact h p⟩

private theorem ex_conds {Q : Z → Prop} : (∃ p ∈ conds D, Q p) ↔ ∃ p : Cond D, Q (code p) :=
  ⟨fun ⟨z, hz, h⟩ ↦ by
    obtain ⟨p, rfl⟩ := ZFSet.mem_range.mp hz
    exact ⟨p, h⟩, fun ⟨p, h⟩ ↦ ⟨_, ZFSet.mem_range.mpr ⟨p, rfl⟩, h⟩⟩

private theorem legal_conds : Legal (conds D) (preorderConditions I) (preorderConditions J) := by
  simp only [Legal, all_conds, all_bits, (codes I).all_iff, (codes J).all_iff,
    UniverseCode.nat.all_iff]
  intro p j i k e f m m' hi hk n b b' hb hb' hs
  change prom _ _ _ (bb false) _ ∈ _ at hi
  change prom _ _ _ (bb true) _ ∈ _ at hk
  change bit (bb false) _ _ _ ∈ _ at hb hb'
  obtain ⟨hi', rfl, hv, rfl⟩ := prom_mem.mp hi
  obtain ⟨hk', rfl, hv', rfl⟩ := prom_mem.mp hk
  obtain ⟨is, hn, rfl⟩ := bit_mem.mp hb
  obtain ⟨ks, -, rfl⟩ := bit_mem.mp hb'
  have hs := same_code.mp hs
  have ne : p.v j i ≠ p.v j k := by rw [hv, hv']; decide
  obtain ⟨n', hn', t1, t2, t3, t4, t5⟩ := p.ok j i k hi' hk' fun h ↦ ne (h ▸ rfl)
  have le : n ≤ n' := by
    by_contra! h
    exact t2 (hs n' h).2.2.2
  have e1 := onSide_code (p := p) (i := i) (e := p.e j i) (m := p.m j i) (n := n)
  have e2 := onSide_code (p := p) (i := k) (e := p.e j k) (m := p.m j k) (n := n)
  refine ⟨fun ⟨h1, h2⟩ ↦ ?_, fun hb ↦ ?_⟩
  · rcases le.lt_or_eq with h | rfl
    · exact t5 ne n h ⟨(e1.mp h1).2.2, (e2.mp h2).2.2⟩
    · exact t3 (e1.mp h1).2.2
  · have : n = n' := le.eq_of_not_lt fun h ↦ hb <| by
      simp only [Bool.false_eq_true, ite_false, t1 n h]
    subst this
    exact ⟨fun h ↦ t3 (e1.mp h).2.2, fun h ↦ t4 (e2.mp h).2.2⟩

private theorem frame_conds (hD : ∀ j, (D j).Nonempty) :
    Frame (conds D) (preorderConditions I) (preorderConditions J) := by
  classical
  refine ⟨?_, ?_, ?_, ?_, legal_conds, ?_⟩
  · refine ZFSet.mem_range.mpr ⟨⟨∅, 0, fun _ _ ↦ false, fun _ _ ↦ false, ∅, fun _ _ ↦ false,
      fun _ _ ↦ false, fun _ _ ↦ 0, by simp, by simp⟩, ?_⟩
    refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
    obtain ⟨⟨f, hf⟩, -⟩ := ZFSet.mem_range.mp hz
    rcases f with i | n | ⟨t, i, n, b⟩ | ⟨j, i, e, v, m⟩ <;> simp [Holds] at hf
  · simp only [all_conds, all_bits, (codes I).all_iff, UniverseCode.nat.all_iff]
    exact fun p t i n b b' h h' ↦ bb_inj.mpr ((bit_mem.mp h).2.2.symm.trans (bit_mem.mp h').2.2)
  · simp only [all_conds, ex_conds, all_bits, ex_bits, (codes I).all_iff,
      UniverseCode.nat.all_iff, code_subset]
    intro p i n
    let p' : Cond D := { p with
      s := insert i p.s
      mem := fun j' z hz ↦ ⟨Finset.mem_insert_of_mem (p.mem j' z hz).1, (p.mem j' z hz).2⟩ }
    have hp : Ext p p' := ⟨Finset.subset_insert _ _, le_rfl, fun _ _ _ _ ↦ rfl, fun _ _ _ _ ↦ rfl,
      subset_rfl, fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩⟩
    obtain ⟨q, hq, hn, -, hs⟩ := exists_high p' n
    refine ⟨q, hp.trans hq, UniverseCode.all_mem_nat.mpr fun l hl t ↦
      ⟨_, bit_mem.mpr ⟨hs ▸ Finset.mem_insert_self _ _, hl.trans_le hn, rfl⟩⟩⟩
  · simp only [all_conds, all_bits, (codes I).all_iff, (codes J).all_iff,
      UniverseCode.nat.all_iff]
    intro p j i e v m e' v' m' h h'
    obtain ⟨-, rfl, rfl, rfl⟩ := prom_mem.mp h
    obtain ⟨-, rfl, rfl, rfl⟩ := prom_mem.mp h'
    exact ⟨rfl, rfl, rfl⟩
  · simp only [all_conds, ex_conds, (codes I).ex_iff, (codes J).all_iff, code_subset, inCol_code]
    exact exists_has hD

private theorem ground_univ : Ground univ := by
  obtain ⟨I, J, D, h1, h2, h3⟩ := exists_columns
  have hD : ∀ j, (D j).Nonempty := fun j ↦ ne_empty_iff_nonempty.mp fun h ↦
    h2 j (h ▸ countable_empty)
  refine ⟨conds D, mem_univ _, _, mem_univ (preorderConditions I), _,
    mem_univ (preorderConditions J), frame_conds hD, fun C _ hC hC' ↦ ?_⟩
  simp only [Upward, all_conds, ex_conds, ex_bits, (codes I).all_iff, code_subset] at hC hC'
  obtain ⟨j, hj⟩ := density h1 h2 h3 (fun q i e ↦ P₂ (code q) (P₂ ((codes I).enc i) (bb e)) ∈ C)
    hC' fun p q i e h ↦ hC p q h i _ (zfNat_mem_omega _)
  refine ⟨_, (codes J).mem j, fun F _ hF ↦ ?_⟩
  simp only [Upward, all_conds, ex_conds, all_bits, (codes I).all_iff, code_subset,
    UniverseCode.nat.all_iff, UniverseCode.nat.ex_iff] at hF ⊢
  intro v p hp y hy k
  obtain ⟨q, hq, i, hi, hyi, k₁, n, H⟩ :=
    hj (fun q i n ↦ P₂ (code q) (P₂ ((codes I).enc i) (zfNat n)) ∈ F)
      (fun p q i n h ↦ hF p q h i n) v p hp y (inCol_code.mp hy) k
  have ys := hyi.2.1
  refine ⟨q, hq, _, (codes I).mem i, inCol_code.mpr hi, (same_agree ys hyi.2.2.1).mpr hyi,
    _, zfNat_mem_omega k₁, _, zfNat_mem_omega n, ?_⟩
  simp only [all_conds, ex_conds, (codes I).all_iff, UniverseCode.nat.all_iff, code_subset,
    inCol_code]
  intro r hr z hz hs k₂
  have is := (r.mem _ _ (hr.d hi)).1
  have zs := (r.mem _ _ hz).1
  obtain ⟨s, hs', w, hw, rfl, hC, hF, hzw, l, hl, hne⟩ := H r hr z hz ((same_agree is zs).mp hs) k₂
  have ws := (s.mem _ _ hw).1
  refine ⟨s, hs', ZFSet.mem_range.mpr ⟨s, rfl⟩, _, (codes I).mem w, _, ?_, _, zfNat_mem_omega _,
    prom_mem.mpr ⟨hw, rfl, rfl, rfl⟩, hC, hF, (same_agree hzw.2.1 ws).mpr hzw, _, zfNat_mem_omega l,
    _, ?_, _, ?_, fun h ↦ hne (bb_inj.mp h), bit_mem (t := false).mpr ⟨ws, hl, rfl⟩,
    bit_mem (t := false).mpr ⟨hzw.2.1, hl, rfl⟩⟩
  all_goals exact (all_bits (Q := (· ∈ Bits))).mp (fun _ h ↦ h) _

end Codes

/-! ### Reading a generic filter -/

section Reading

variable {P I J : Z} {G : Set Z}

private theorem zero_bits : zfNat 0 ∈ Bits := zfNat_mem_iff.mpr (by decide)
private theorem one_bits : zfNat 1 ∈ Bits := zfNat_mem_iff.mpr (by decide)

private theorem bits_iff {b b' : Z} (hb : b ∈ Bits) (hb' : b' ∈ Bits) :
    (b = zfNat 1 ↔ b' = zfNat 1) ↔ b = b' := by
  have : zfNat.{0} 0 ≠ zfNat 1 := fun h ↦ absurd (zfNat_injective h) (by decide)
  rcases mem_zfNat_two.mp hb with rfl | rfl <;> rcases mem_zfNat_two.mp hb' with rfl | rfl <;>
    simp [this, this.symm]

/-- A filter of conditions which decides all bits. -/
private structure Gen (P I J : Z) (G : Set Z) : Prop where
  sub : G ⊆ {p | p ∈ P}
  dir : ∀ l : List Z, (∀ p ∈ l, p ∈ G) → ∃ r ∈ G, ∀ p ∈ l, p ⊆ r
  frame : Frame P I J
  bits : ∀ i ∈ I, ∀ n ∈ Ω, ∃ p ∈ G, ∀ l ∈ n, ∀ t ∈ Bits, ∃ b ∈ Bits, bit t i l b ∈ p

/-- The set of pairs with the bit one. -/
private def Reads (I : Z) (G : Set Z) (t X : Z) : Prop :=
  ∀ i ∈ I, ∀ n ∈ Ω, P₂ i n ∈ X ↔ ∃ p ∈ G, bit t i n (zfNat 1) ∈ p

private theorem Gen.bit_at (g : Gen P I J G) {i n : Z} (hi : i ∈ I) (hn : n ∈ Ω) :
    ∃ p ∈ G, ∀ t ∈ Bits, ∃ b ∈ Bits, bit t i n b ∈ p := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨p, hp, h⟩ := g.bits i hi _ (zfNat_mem_omega (k + 1))
  exact ⟨p, hp, h _ (zfNat_mem_iff.mpr k.lt_succ_self)⟩

private theorem Gen.read (g : Gen P I J G) {t X : Z} (hX : Reads I G t X) (ht : t ∈ Bits)
    {i n b p : Z} (hi : i ∈ I) (hn : n ∈ Ω) (hb : b ∈ Bits) (hp : p ∈ G) (h : bit t i n b ∈ p) :
    P₂ i n ∈ X ↔ b = zfNat 1 := by
  rw [hX i hi n hn]
  refine ⟨fun ⟨q, hq, h'⟩ ↦ ?_, fun e ↦ ⟨p, hp, e ▸ h⟩⟩
  obtain ⟨r, hr, hs⟩ := g.dir [p, q] (by simp [hp, hq])
  exact g.frame.2.1 r (g.sub hr) t ht i hi n hn b hb _ one_bits (hs p (by simp) h)
    (hs q (by simp) h')

private theorem Gen.near_of_same (g : Gen P I J G) {X i z k p : Z}
    (hX : Reads I G (zfNat 0) X) (hi : i ∈ I) (hz : z ∈ I) (hk : k ∈ Ω) (hp : p ∈ G)
    (h : Same p i z k) : Near X i z k := by
  intro l hl
  obtain ⟨b, hb, h1, h2⟩ := h l hl
  have hl := isOrdinal_omega.isTransitive _ hk hl
  rw [g.read hX zero_bits hi hl hb hp h1, g.read hX zero_bits hz hl hb hp h2]

private theorem Gen.same_of_near (g : Gen P I J G) {X i z k : Z}
    (hX : Reads I G (zfNat 0) X) (hi : i ∈ I) (hz : z ∈ I) (hk : k ∈ Ω)
    (h : Near X i z k) : ∃ p ∈ G, Same p i z k := by
  obtain ⟨p, hp, h1⟩ := g.bits i hi k hk
  obtain ⟨q, hq, h2⟩ := g.bits z hz k hk
  obtain ⟨r, hr, hs⟩ := g.dir [p, q] (by simp [hp, hq])
  refine ⟨r, hr, fun l hl ↦ ?_⟩
  obtain ⟨b, hb, h1⟩ := h1 l hl _ zero_bits
  obtain ⟨b', hb', h2⟩ := h2 l hl _ zero_bits
  have ho := isOrdinal_omega.isTransitive _ hk hl
  have := h l hl
  rw [g.read hX zero_bits hi ho hb hp h1, g.read hX zero_bits hz ho hb' hq h2,
    bits_iff hb hb'] at this
  subst this
  exact ⟨b, hb, hs p (by simp) h1, hs q (by simp) h2⟩

private theorem Same.mono {p q i z k : Z} (h : Same p i z k) (s : p ⊆ q) : Same q i z k :=
  fun l hl ↦ let ⟨b, hb, h1, h2⟩ := h l hl
  ⟨b, hb, s h1, s h2⟩

private theorem InCol.mono {p q j i : Z} (h : InCol p j i) (s : p ⊆ q) : InCol q j i :=
  let ⟨e, he, v, hv, m, hm, h⟩ := h
  ⟨e, he, v, hv, m, hm, s h⟩

private theorem OnSide.mono {p q i e m n : Z} (h : OnSide p i e m n) (s : p ⊆ q) :
    OnSide q i e m n := ⟨h.1, s h.2⟩

/-- The levels in the sides of the promises in the column `j`. -/
private def Sides (I : Z) (G : Set Z) (j S : Z) : Prop :=
  ∀ i ∈ I, ∀ n ∈ Ω, P₂ i n ∈ S ↔ ∃ p ∈ G, ∃ e ∈ Bits, ∃ v ∈ Bits, ∃ m ∈ Ω,
    prom j i e v m ∈ p ∧ OnSide p i e m n

private theorem Gen.side (g : Gen P I J G) {j S i n e v m p : Z} (hS : Sides I G j S)
    (hj : j ∈ J) (hi : i ∈ I) (hn : n ∈ Ω) (he : e ∈ Bits) (hv : v ∈ Bits) (hm : m ∈ Ω)
    (hp : p ∈ G) (h : prom j i e v m ∈ p) (hs : P₂ i n ∈ S) : ∃ q ∈ G, OnSide q i e m n := by
  obtain ⟨q, hq, e', he', v', hv', m', hm', h', ho⟩ := (hS i hi n hn).mp hs
  obtain ⟨r, hr, hs⟩ := g.dir [p, q] (by simp [hp, hq])
  obtain ⟨rfl, rfl, rfl⟩ := g.frame.2.2.2.1 r (g.sub hr) j hj i hi e he v hv m hm e' he' v' hv' m'
    hm' (hs p (by simp) h) (hs q (by simp) h')
  exact ⟨q, hq, ho⟩

private theorem Gen.split (g : Gen P I J G) {j S X i k n e m f m' p q : Z} (hS : Sides I G j S)
    (hX : Reads I G (zfNat 0) X) (hj : j ∈ J) (hi : i ∈ I) (hk : k ∈ I) (hn : n ∈ Ω)
    (he : e ∈ Bits) (hf : f ∈ Bits) (hm : m ∈ Ω) (hm' : m' ∈ Ω) (hp : p ∈ G) (hq : q ∈ G)
    (h : prom j i e (zfNat 0) m ∈ p) (h' : prom j k f (zfNat 1) m' ∈ q) (hN : Near X i k n) :
    ¬ (P₂ i n ∈ S ∧ P₂ k n ∈ S) ∧
      (¬ (P₂ i n ∈ X ↔ P₂ k n ∈ X) → P₂ i n ∉ S ∧ P₂ k n ∉ S) := by
  obtain ⟨u, hu, hN⟩ := g.same_of_near hX hi hk hn hN
  obtain ⟨p₁, hp₁, h₁⟩ := g.bit_at hi hn
  obtain ⟨p₂, hp₂, h₂⟩ := g.bit_at hk hn
  obtain ⟨b, hb, h₁⟩ := h₁ _ zero_bits
  obtain ⟨b', hb', h₂⟩ := h₂ _ zero_bits
  have key (l : List Z) (hl : ∀ p ∈ l, p ∈ G) : ∃ r ∈ G, (∀ p ∈ l, p ⊆ r) ∧
      ¬ (OnSide r i e m n ∧ OnSide r k f m' n) ∧
        (b ≠ b' → ¬ OnSide r i e m n ∧ ¬ OnSide r k f m' n) := by
    obtain ⟨r, hr, hs⟩ := g.dir ([p, q, u, p₁, p₂] ++ l) (by
      simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false]
      rintro _ ((rfl | rfl | rfl | rfl | rfl) | h) <;> first | assumption | exact hl _ h)
    exact ⟨r, hr, fun p hp ↦ hs p (by simp [hp]), g.frame.2.2.2.2.1 r (g.sub hr) j hj i hi k hk e he
      f hf m hm m' hm' (hs p (by simp) h) (hs q (by simp) h') n hn b hb b' hb'
      (hs p₁ (by simp) h₁) (hs p₂ (by simp) h₂) (hN.mono (hs u (by simp)))⟩
  have si := g.side hS hj hi hn he zero_bits hm hp h
  have sk := g.side hS hj hk hn hf one_bits hm' hq h'
  rw [g.read hX zero_bits hi hn hb hp₁ h₁, g.read hX zero_bits hk hn hb' hp₂ h₂, bits_iff hb hb']
  refine ⟨fun ⟨hi, hk⟩ ↦ ?_, fun hb ↦ ⟨fun hi ↦ ?_, fun hk ↦ ?_⟩⟩
  · obtain ⟨u, hu, ho⟩ := si hi
    obtain ⟨w, hw, ho'⟩ := sk hk
    obtain ⟨r, -, hs, h, -⟩ := key [u, w] (by simp [hu, hw])
    exact h ⟨ho.mono (hs u (by simp)), ho'.mono (hs w (by simp))⟩
  · obtain ⟨u, hu, ho⟩ := si hi
    obtain ⟨r, -, hs, -, h⟩ := key [u] (by simp [hu])
    exact (h hb).1 (ho.mono (hs u (by simp)))
  · obtain ⟨u, hu, ho⟩ := sk hk
    obtain ⟨r, -, hs, -, h⟩ := key [u] (by simp [hu])
    exact (h hb).2 (ho.mono (hs u (by simp)))

end Reading

/-! ### The generic extension -/

section Extension

variable {K : CTM.{0}} {P I J : Z}

/-- The conditions ordered by reverse inclusion. -/
private noncomputable abbrev pos (hP : P ∈ K.carrier) (h : ∅ ∈ P) : ForcingPoset K.carrier :=
  supersetPoset hP h fun _ _ ↦ ZFSet.empty_subset _

variable {hP : P ∈ K.carrier} {h0 : ∅ ∈ P} {G : Set Z}

private theorem meets (hg : IsGeneric (pos hP h0) G) {p : Z} (hp : p ∈ G) {Q : Z → Prop}
    (hQ : Definable1 K.carrier Q) (h : ∀ q ∈ P, p ⊆ q → ∃ r ∈ P, q ⊆ r ∧ Q r) :
    ∃ q ∈ G, p ⊆ q ∧ Q q := by
  obtain ⟨q, hq, h1, h2⟩ := hg.meets_definable_denseBelow hp hQ fun q hq h' ↦ by
    obtain ⟨r, hr, s, hr'⟩ := h q hq (supersetPoset_le.mp h').2.2
    exact ⟨r, hr, supersetPoset_le.mpr ⟨hr, hq, s⟩, hr'⟩
  exact ⟨q, hq, (supersetPoset_le.mp h2).2.2, h1⟩

private theorem gen (hg : IsGeneric (pos hP h0) G) (hI : I ∈ K.carrier) (hf : Frame P I J) :
    Gen P I J G where
  sub := hg.subset
  dir l := by
    induction l with
    | nil => exact fun _ ↦ ⟨∅, hg.one_mem, by simp⟩
    | cons p l ih =>
      intro h
      obtain ⟨r, hr, hs⟩ := ih fun q hq ↦ h q (List.mem_cons_of_mem _ hq)
      obtain ⟨u, hu, h1, h2⟩ := hg.directed (h p List.mem_cons_self) hr
      refine ⟨u, hu, fun q hq ↦ ?_⟩
      rcases List.mem_cons.mp hq with rfl | hq
      · exact (supersetPoset_le.mp h1).2.2
      · exact (hs q hq).trans (supersetPoset_le.mp h2).2.2
  frame := hf
  bits i hi n hn := by
    have hiM := TransitiveModel.trans hI hi
    have hnM := TransitiveModel.trans (omega_mem (M := K.carrier)) hn
    have h2 := TransitiveModel.trans (omega_mem (M := K.carrier)) (zfNat_mem_omega 2)
    obtain ⟨q, hq, -, h⟩ := meets hg hg.one_mem
      (Q := fun p ↦ ∀ l ∈ n, ∀ t ∈ Bits, ∃ b ∈ Bits, bit t i l b ∈ p) (by unfold bit; zfdef)
      fun q hq _ ↦ hf.2.2.1 q hq i hi n hn
    exact ⟨q, hq, h⟩

/-- The relation deciding which indices belong to `c`. -/
private def Dec (P I E C : Z) : Prop :=
  ∀ p ∈ P, ∀ i ∈ I, ∀ e, P₂ p (P₂ i e) ∈ C ↔ (e = zfNat 1 ∧ P₂ p i ∈ E) ∨
    (e = zfNat 0 ∧ ∀ q ∈ P, p ⊆ q → P₂ q i ∉ E)

private theorem exists_dec (hP : P ∈ K.carrier) (hI : I ∈ K.carrier) {E : Z}
    (hE : E ∈ K.carrier) : ∃ C ∈ K.carrier, Dec P I E C := by
  have h2 := TransitiveModel.trans (omega_mem (M := K.carrier)) (zfNat_mem_omega 2)
  have h1 := TransitiveModel.trans (omega_mem (M := K.carrier)) (zfNat_mem_omega 1)
  have h0 := TransitiveModel.trans (omega_mem (M := K.carrier)) (zfNat_mem_omega 0)
  refine ⟨ZFSet.pairSep (fun p z ↦ ∃ i ∈ I, ∃ e ∈ Bits, z = P₂ i e ∧
    ((e = zfNat 1 ∧ P₂ p i ∈ E) ∨ (e = zfNat 0 ∧ ∀ q ∈ P, p ⊆ q → P₂ q i ∉ E)))
    P (ZFSet.prod I Bits), pairSep_mem (by zfdef) hP (prod_mem hI h2), fun p hp i hi e ↦ ?_⟩
  rw [pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, i', -, e', -, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact h'
  · intro h
    have he : e ∈ Bits := by
      rcases h with ⟨rfl, -⟩ | ⟨rfl, -⟩
      exacts [one_bits, zero_bits]
    exact ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hi, he⟩, i, hi, e, he, rfl, h⟩

private theorem thick (hg : IsGeneric (pos hP h0) G) (hI : I ∈ K.carrier)
    {C F E j v X A B : Z}
    (hC : C ∈ K.carrier) (hE : E ∈ K.carrier) (hj : j ∈ K.carrier) (g : Gen P I J G)
    (hX : Reads I G (zfNat 0) X) (hv : v ∈ Bits)
    (hA : ∀ i, i ∈ A ↔ i ∈ I ∧ ∃ p ∈ G, InCol p j i)
    (hB : ∀ i, i ∈ B ↔ i ∈ I ∧ ∃ p ∈ G, ∃ e ∈ Bits, ∃ m ∈ Ω, prom j i e v m ∈ p ∧
      P₂ p (P₂ i e) ∈ C)
    (hu : Upward P I E)
    (hF : ∀ i ∈ I, ∀ n ∈ Ω, P₂ i n ∈ F ↔ ∃ p ∈ G, P₂ p (P₂ i n) ∈ E)
    (H : ∀ p ∈ P, (∀ q ∈ P, p ⊆ q → ∀ i ∈ I, ∃ r ∈ P, q ⊆ r ∧ ∃ n ∈ Ω, P₂ r (P₂ i n) ∈ E) →
      ∀ y ∈ I, InCol p j y → ∀ k ∈ Ω, ∃ q ∈ P, p ⊆ q ∧ Good P I C E j v y k q) :
    Thick I X A B F := by
  intro hT y hy k hk
  obtain ⟨hyI, p₁, hp₁, hy⟩ := (hA y).mp hy
  have h2 := TransitiveModel.trans (omega_mem (M := K.carrier)) (zfNat_mem_omega 2)
  have h0 := TransitiveModel.trans (omega_mem (M := K.carrier)) (zfNat_mem_omega 0)
  have hvM := TransitiveModel.trans h2 hv
  have hyM := TransitiveModel.trans hI hyI
  have hkM := TransitiveModel.trans (omega_mem (M := K.carrier)) hk
  have hO := omega_mem (M := K.carrier)
  obtain ⟨p₀, hp₀, -, hd⟩ := hg.exists_decides hg.one_mem
    (Q := fun p ↦ ∃ i ∈ I, ∀ r ∈ P, p ⊆ r → ∀ n ∈ Ω, P₂ r (P₂ i n) ∉ E) (by zfdef)
  have hd : ∀ q ∈ P, p₀ ⊆ q → ∀ i ∈ I, ∃ r ∈ P, q ⊆ r ∧ ∃ n ∈ Ω, P₂ r (P₂ i n) ∈ E := by
    rcases hd with ⟨i, hi, hd⟩ | hd
    · obtain ⟨n, hn, h⟩ := hT i hi
      obtain ⟨p, hp, h⟩ := (hF i hi n hn).mp h
      obtain ⟨r, hr, hs⟩ := g.dir [p₀, p] (by simp [hp, hp₀])
      exact (hd r (g.sub hr) (hs p₀ (by simp)) n hn
        (hu p (g.sub hp) r (g.sub hr) (hs p (by simp)) i hi n hn h)).elim
    · intro q hq h i hi
      have := hd q hq (supersetPoset_le.mpr ⟨hq, g.sub hp₀, h⟩)
      push Not at this
      obtain ⟨r, hr, h1, n, hn, h2⟩ := this i hi
      exact ⟨r, hr, h1, n, hn, h2⟩
  obtain ⟨p, hp, hs⟩ := g.dir [p₀, p₁] (by simp [hp₀, hp₁])
  obtain ⟨q, hq, -, i, hi, hqi, hyi, k₁, hk₁, n, hn, hz⟩ := meets hg hp
    (Q := Good P I C E j v y k) (by unfold Good Late InCol Same prom bit; zfdef)
    fun q hq hpq ↦ H q hq (fun r hr h ↦ hd r hr ((hs p₀ (by simp)).trans (hpq.trans h))) y hyI
      (hy.mono ((hs p₁ (by simp)).trans hpq)) k hk
  refine ⟨i, (hA i).mpr ⟨hi, q, hq, hqi⟩, g.near_of_same hX hyI hi hk hq hyi, k₁, hk₁, n, hn,
    fun z hzA hzi k₂ hk₂ ↦ ?_⟩
  obtain ⟨hzI, u, hu, hzA⟩ := (hA z).mp hzA
  obtain ⟨u', hu', hzi⟩ := g.same_of_near hX hi hzI hk₁ hzi
  obtain ⟨r, hr, hs⟩ := g.dir [q, u, u'] (by simp [hq, hu, hu'])
  have hzM := TransitiveModel.trans hI hzI
  have hnM := TransitiveModel.trans (omega_mem (M := K.carrier)) hn
  have hk₂M := TransitiveModel.trans (omega_mem (M := K.carrier)) hk₂
  obtain ⟨s, hs', -, -, w, hw, e, he, m, hm, h1, h2, h3, h4, l, hl, b, hb, b', hb', hne, h5, h6⟩ :=
    meets hg hr (Q := fun s ↦ Late P I C E j v z s n k₂) (by unfold Late Same prom bit; zfdef)
      fun r' hr' h ↦ hz r' hr' ((hs q (by simp)).trans h) z hzI
        (hzA.mono ((hs u (by simp)).trans h)) (hzi.mono ((hs u' (by simp)).trans h)) k₂ hk₂
  refine ⟨w, (hB w).mpr ⟨hw, s, hs', e, he, m, hm, h1, h2⟩, (hF w hw n hn).mpr ⟨s, hs', h3⟩,
    g.near_of_same hX hzI hw hk₂ hs' h4, l, hl, ?_⟩
  rw [g.read hX zero_bits hw hl hb hs' h5, g.read hX zero_bits hzI hl hb' hs' h6,
    bits_iff hb hb']
  exact hne

private theorem exists_claim (h : Ground K.carrier) : ∃ M : CTM.{0}, Claim M.carrier := by
  obtain ⟨P, hP, I, hI, J, hJ, hf, H⟩ := h
  have h0 : ∅ ∈ P := hf.1
  obtain ⟨G, hg, -⟩ := exists_generic K (pos hP h0) h0
  have g := gen hg hI hf
  let N := K.extend (pos hP h0) hg
  let Γ := genericSet (pos hP h0) G
  have hΓ : Γ ∈ N.carrier := genericSet_mem_genericExtension _ hg.toIsFilter
  have mΓ (p : Z) : p ∈ Γ ↔ p ∈ G := mem_genericSet hg.subset
  have sub : K.carrier ⊆ N.carrier := subset_genericExtension _ hg.one_mem
  have hIN := sub hI
  have hO := omega_mem (M := N.carrier)
  have h2 := TransitiveModel.trans hO (zfNat_mem_omega 2)
  have h1 := TransitiveModel.trans hO (zfNat_mem_omega 1)
  have h0N := TransitiveModel.trans hO (zfNat_mem_omega 0)
  have reads (t : Z) (ht : t ∈ N.carrier) : ∃ X ∈ N.carrier, Reads I G t X := by
    refine ⟨ZFSet.pairSep (fun i n ↦ ∃ p ∈ Γ, bit t i n (zfNat 1) ∈ p) I Ω,
      pairSep_mem (by unfold bit; zfdef) hIN hO, fun i hi n hn ↦ ?_⟩
    simp only [pair_mem_pairSep, hi, hn, true_and, mΓ]
  obtain ⟨X, hXN, hX⟩ := reads _ h0N
  obtain ⟨Y, hYN, hY⟩ := reads _ h1
  refine ⟨N, I, hIN, X, hXN, Y, hYN, fun c hc ↦ ?_⟩
  obtain ⟨E, hE, hEu, hEc⟩ := exists_decisions K (pos hP h0) hg hc hI
  obtain ⟨C, hC, hCE⟩ := exists_dec hP hI hE
  have ne : zfNat.{0} 0 ≠ zfNat 1 := fun h ↦ absurd (zfNat_injective h) (by decide)
  have hCu : Upward P I C := by
    intro p hp q hq hpq i hi e _ h
    refine (hCE q hq i hi e).mpr
      (((hCE p hp i hi e).mp h).imp (fun h ↦ ⟨h.1, ?_⟩) fun h ↦ ⟨h.1, ?_⟩)
    · exact hEu p q i (supersetPoset_le.mpr ⟨hq, hp, hpq⟩) h.2
    · exact fun r hr hqr ↦ h.2 r hr (hpq.trans hqr)
  have hCd : ∀ p ∈ P, ∀ i ∈ I, ∃ q ∈ P, p ⊆ q ∧ ∃ e ∈ Bits, P₂ q (P₂ i e) ∈ C := by
    intro p hp i hi
    by_cases h : ∃ q ∈ P, p ⊆ q ∧ P₂ q i ∈ E
    · obtain ⟨q, hq, hpq, h⟩ := h
      exact ⟨q, hq, hpq, _, one_bits, (hCE q hq i hi _).mpr (.inl ⟨rfl, h⟩)⟩
    · push Not at h
      exact ⟨p, hp, fun _ h ↦ h, _, zero_bits, (hCE p hp i hi _).mpr (.inr ⟨rfl, h⟩)⟩
  have hCc {p i e : Z} (hp : p ∈ G) (hi : i ∈ I) (h : P₂ p (P₂ i e) ∈ C) :
      i ∈ c ↔ e = zfNat 1 := by
    rcases (hCE p (g.sub hp) i hi e).mp h with ⟨rfl, h''⟩ | ⟨rfl, h''⟩
    · exact iff_of_true ((hEc i hi).mpr ⟨p, hp, h''⟩) rfl
    · refine iff_of_false (fun hic ↦ ?_) ne
      obtain ⟨q, hq, h'⟩ := (hEc i hi).mp hic
      obtain ⟨r, hr, hs⟩ := g.dir [p, q] (by simp [hp, hq])
      exact h'' r (g.sub hr) (hs p (by simp))
        (hEu q r i (supersetPoset_le.mpr ⟨g.sub hr, g.sub hq, hs q (by simp)⟩) h')
  obtain ⟨j, hj, H⟩ := H C hC hCu hCd
  have hjK := TransitiveModel.trans hJ hj
  have hjN := sub hjK
  have hCN := sub hC
  let A := ZFSet.sep (fun i ↦ ∃ p ∈ Γ, InCol p j i) I
  have hAN : A ∈ N.carrier := sep_mem_of_definable (by unfold InCol prom; zfdef) hIN
  have hA (i : Z) : i ∈ A ↔ i ∈ I ∧ ∃ p ∈ G, InCol p j i := by
    simp only [A, ZFSet.mem_sep, mΓ]
  let B (v : Z) := ZFSet.sep (fun i ↦ ∃ p ∈ Γ, ∃ e ∈ Bits, ∃ m ∈ Ω, prom j i e v m ∈ p ∧
    P₂ p (P₂ i e) ∈ C) I
  have hBN (v : Z) (hv : v ∈ N.carrier) : B v ∈ N.carrier :=
    sep_mem_of_definable (by unfold prom; zfdef) hIN
  have hB (v i : Z) : i ∈ B v ↔ i ∈ I ∧ ∃ p ∈ G, ∃ e ∈ Bits, ∃ m ∈ Ω, prom j i e v m ∈ p ∧
      P₂ p (P₂ i e) ∈ C := by
    simp only [B, ZFSet.mem_sep, mΓ]
  have hBA (v : Z) (hv : v ∈ Bits) : B v ⊆ A := by
    intro i hi
    obtain ⟨hi, p, hp, e, he, m, hm, h, -⟩ := (hB v i).mp hi
    exact (hA i).mpr ⟨hi, p, hp, e, he, v, hv, m, hm, h⟩
  let S := ZFSet.pairSep (fun i n ↦ ∃ p ∈ Γ, ∃ e ∈ Bits, ∃ v ∈ Bits, ∃ m ∈ Ω,
    prom j i e v m ∈ p ∧ OnSide p i e m n) I Ω
  have hSN : S ∈ N.carrier := pairSep_mem (by unfold OnSide prom bit; zfdef) hIN hO
  have hS : Sides I G j S := fun i hi n hn ↦ by
    simp only [S, pair_mem_pairSep, hi, hn, true_and, mΓ]
  have tail (v : Z) (hv : v ∈ Bits) : Tail Y (B v) c S := by
    intro i hi
    obtain ⟨hi, p, hp, e, he, m, hm, h, h'⟩ := (hB v i).mp hi
    refine ⟨m, hm, fun n hn hnm hs ↦ ?_⟩
    obtain ⟨q, hq, hb⟩ := g.bit_at hi hn
    obtain ⟨b, hb, hb'⟩ := hb _ one_bits
    rw [g.read hY one_bits hi hn hb hq hb', hCc hp hi h', bits_iff hb he] at hs
    subst hs
    obtain ⟨r, hr, hs⟩ := g.dir [p, q] (by simp [hp, hq])
    exact (hS i hi n hn).mpr ⟨r, hr, b, hb, v, hv, m, hm, hs p (by simp) h, hnm,
      hs q (by simp) hb'⟩
  refine ⟨A, hAN, B (zfNat 0), hBN _ h0N, B (zfNat 1), hBN _ h1, S, hSN, ?_, ZFSet.sep_subset,
    hBA _ zero_bits, hBA _ one_bits, tail _ zero_bits, tail _ one_bits, ?_, fun F hF ↦ ?_⟩
  · have h2K := TransitiveModel.trans (omega_mem (M := K.carrier)) (zfNat_mem_omega 2)
    obtain ⟨p, hp, -, i, hi, h⟩ := meets hg hg.one_mem (Q := fun p ↦ ∃ i ∈ I, InCol p j i)
      (by unfold InCol prom; have := omega_mem (M := K.carrier); zfdef)
      fun q hq _ ↦ hf.2.2.2.2.2 q hq j hj
    exact ⟨i, hi, (hA i).mpr ⟨hi, p, hp, h⟩⟩
  · intro i hi k hk n hn hN
    obtain ⟨hi, p, hp, e, he, m, hm, h, -⟩ := (hB _ i).mp hi
    obtain ⟨hk, q, hq, f, hf, m', hm', h', -⟩ := (hB _ k).mp hk
    exact g.split hS hX hj hi hk hn he hf hm hm' hp hq h h' hN
  · obtain ⟨F', hF', hu, hr⟩ := exists_decisions K (pos hP h0) hg hF
      (prod_mem hI (omega_mem (M := K.carrier)))
    have hu' : Upward P I F' := fun p hp q hq hpq i _ e _ h ↦
      hu p q _ (supersetPoset_le.mpr ⟨hq, hp, hpq⟩) h
    have hr' : ∀ i ∈ I, ∀ n ∈ Ω, P₂ i n ∈ F ↔ ∃ p ∈ G, P₂ p (P₂ i n) ∈ F' :=
      fun i hi n hn ↦ hr _ (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)
    exact ⟨thick hg hI hC hF' hjK g hX zero_bits hA (hB _) hu' hr'
        (H F' hF' hu' _ zero_bits),
      thick hg hI hC hF' hjK g hX one_bits hA (hB _) hu' hr' (H F' hF' hu' _ one_bits)⟩

end Extension

private theorem exists_model : ∃ M : CTM.{0}, Claim M.carrier := by
  obtain ⟨φ, hs, hφ⟩ := ground_sentence
  obtain ⟨M, hM⟩ := exists_ctm_equiv (univ : Set Z)
  exact exists_claim ((hφ _).mp ((hM φ hs).mpr ((hφ _).mpr ground_univ)))

/-- There are points and labels in the Cantor set such that every choice of one side of each point
is met by two families of points with disjoint sides, both nowhere meagre in one closed set. -/
public def Hypothesis : Prop := Claim univ

/-- The poset of finite conditions gives the points and labels in a generic extension. -/
public noncomputable def consistent : ConsistentWithZFC Hypothesis :=
  (claim_sentence.consistent Iff.rfl exists_model).some

/-! ### Points of the Cantor set -/

section Decoding

/-- The points and labels of `Hypothesis` as elements of the Cantor set. -/
private theorem decode (h : Hypothesis) :
    ∃ (ι : Type 1) (x y : ι → ℕ → Bool), ∀ c : Set ι, ∃ A A₀ A₁ : Set ι, ∃ S : ι → Set ℕ,
      A.Nonempty ∧ A₀ ⊆ A ∧ A₁ ⊆ A ∧
      (∀ i, i ∈ A₀ ∨ i ∈ A₁ → ∃ m, ∀ n, m ≤ n → (y i n = true ↔ i ∈ c) → n ∈ S i) ∧
      (∀ i ∈ A₀, ∀ k ∈ A₁, ∀ n, (∀ l < n, x i l = x k l) →
        ¬ (n ∈ S i ∧ n ∈ S k) ∧ (x i n ≠ x k n → n ∉ S i ∧ n ∉ S k)) ∧
      ∀ F : ι → ℕ → Prop, (∀ i, ∃ n, F i n) → ∀ B, B = A₀ ∨ B = A₁ → ∀ y ∈ A, ∀ k,
        ∃ i ∈ A, (∀ l < k, x y l = x i l) ∧ ∃ k₁ n, ∀ z ∈ A, (∀ l < k₁, x i l = x z l) →
          ∀ k₂, ∃ w ∈ B, F w n ∧ (∀ l < k₂, x z l = x w l) ∧ x w ≠ x z := by
  classical
  obtain ⟨I, -, X, -, Y, -, h⟩ := h
  let b (T : Z) (i : {i // i ∈ I}) (n : ℕ) : Bool := decide (P₂ i.val (zfNat n) ∈ T)
  have hb (T : Z) (i k : {i // i ∈ I}) (n : ℕ) :
      b T i n = b T k n ↔ (P₂ i.val (zfNat n) ∈ T ↔ P₂ k.val (zfNat n) ∈ T) := by
    simp [b]
  have near (i k : {i // i ∈ I}) (n : ℕ) :
      Near X i.val k.val (zfNat n) ↔ ∀ l < n, b X i l = b X k l := by
    simp only [hb]
    exact UniverseCode.all_mem_nat (P := fun l ↦ P₂ i.val l ∈ X ↔ P₂ k.val l ∈ X)
  refine ⟨{i // i ∈ I}, b X, b Y, fun c ↦ ?_⟩
  let c' := ZFSet.sep (fun z ↦ ∃ i ∈ c, i.val = z) I
  have hc (i : {i // i ∈ I}) : i.val ∈ c' ↔ i ∈ c := by
    simp only [c', ZFSet.mem_sep, i.property, true_and]
    exact ⟨fun ⟨k, hk, e⟩ ↦ Subtype.ext e ▸ hk, fun h ↦ ⟨i, h, rfl⟩⟩
  obtain ⟨A, -, A₀, -, A₁, -, S, -, ⟨i₀, hi₀, hA⟩, hAI, h0, h1, t0, t1, hs, H⟩ := h c' (mem_univ _)
  have tail (B : Z) (t : Tail Y B c' S) (i : {i // i ∈ I}) (hi : i.val ∈ B) :
      ∃ m, ∀ n, m ≤ n → (b Y i n = true ↔ i ∈ c) → P₂ i.val (zfNat n) ∈ S := by
    obtain ⟨m, hm, h⟩ := t i.val hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨m, fun n hn h' ↦ h _ (zfNat_mem_omega n) ?_ ?_⟩
    · rw [zfNat_mem_iff]
      exact hn.not_gt
    · rw [hc, ← h', decide_eq_true_eq]
  refine ⟨{i | i.val ∈ A}, {i | i.val ∈ A₀}, {i | i.val ∈ A₁}, fun i ↦ {n | P₂ i.val (zfNat n) ∈ S},
    ⟨⟨i₀, hi₀⟩, hA⟩, fun i hi ↦ h0 hi, fun i hi ↦ h1 hi, ?_, ?_, ?_⟩
  · rintro i (hi | hi)
    exacts [tail _ t0 i hi, tail _ t1 i hi]
  · intro i hi k hk n hn
    have := hs i.val hi k.val hk _ (zfNat_mem_omega n) ((near i k n).mpr hn)
    rw [← hb] at this
    exact this
  · intro F hF B hB
    let F' := ZFSet.sep (fun z ↦ ∃ i n, F i n ∧ z = P₂ i.val (zfNat n)) (ZFSet.prod I Ω)
    have hF' (i : {i // i ∈ I}) (n : ℕ) : P₂ i.val (zfNat n) ∈ F' ↔ F i n := by
      simp only [F', ZFSet.mem_sep, ZFSet.pair_mem_prod, i.property, zfNat_mem_omega, true_and]
      refine ⟨fun ⟨k, m, h, e⟩ ↦ ?_, fun h ↦ ⟨i, n, h, rfl⟩⟩
      obtain ⟨e, e'⟩ := ZFSet.pair_inj.mp e
      rwa [Subtype.ext e, zfNat_injective e']
    have ht : ∀ i ∈ I, ∃ n ∈ Ω, P₂ i n ∈ F' := fun i hi ↦ by
      obtain ⟨n, h⟩ := hF ⟨i, hi⟩
      exact ⟨_, zfNat_mem_omega n, (hF' ⟨i, hi⟩ n).mpr h⟩
    have key (B : Z) (hBI : B ⊆ I) (hT : Thick I X A B F') : ∀ y : {i // i ∈ I}, y.val ∈ A → ∀ k,
        ∃ i : {i // i ∈ I}, i.val ∈ A ∧ (∀ l < k, b X y l = b X i l) ∧ ∃ k₁ n,
          ∀ z : {i // i ∈ I}, z.val ∈ A → (∀ l < k₁, b X i l = b X z l) → ∀ k₂,
            ∃ w : {i // i ∈ I}, w.val ∈ B ∧ F w n ∧ (∀ l < k₂, b X z l = b X w l) ∧
              b X w ≠ b X z := by
      intro y hy k
      obtain ⟨i, hi, hyi, k₁, hk₁, n, hn, h⟩ := hT ht y.val hy _ (zfNat_mem_omega k)
      obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hk₁
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨⟨i, hAI hi⟩, hi, (near y ⟨i, hAI hi⟩ k).mp hyi, k₁, n, fun z hz hiz k₂ ↦ ?_⟩
      obtain ⟨w, hw, hwF, hzw, l, hl, hne⟩ :=
        h z.val hz ((near ⟨i, hAI hi⟩ z k₁).mpr hiz) _ (zfNat_mem_omega k₂)
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      refine ⟨⟨w, hBI hw⟩, hw, (hF' ⟨w, hBI hw⟩ n).mp hwF, (near z ⟨w, hBI hw⟩ k₂).mp hzw,
        fun e ↦ hne ((hb X ⟨w, hBI hw⟩ z l).mp (congrFun e l))⟩
    obtain ⟨T0, T1⟩ := H F' (mem_univ _)
    rcases hB with rfl | rfl
    · exact key A₀ (h0.trans hAI) T0
    · exact key A₁ (h1.trans hAI) T1

end Decoding

/-! ### Category -/

section Category

open Filter Topology

variable {ι : Type 1} {x : ι → ℕ → Bool} {A B : Set ι}

/-- The property of `B` in `Hypothesis`: when `B` is divided into countably many parts, near each
point of `A` one of the parts is dense in an open part of `A`. -/
private def Full (x : ι → ℕ → Bool) (A B : Set ι) : Prop :=
  ∀ F : ι → ℕ → Prop, (∀ i, ∃ n, F i n) → ∀ y ∈ A, ∀ k,
    ∃ i ∈ A, (∀ l < k, x y l = x i l) ∧ ∃ k₁ n, ∀ z ∈ A, (∀ l < k₁, x i l = x z l) →
      ∀ k₂, ∃ w ∈ B, F w n ∧ (∀ l < k₂, x z l = x w l) ∧ x w ≠ x z

/-- An open set contains all points which agree with a given one far enough. -/
private theorem exists_agree {W : Set (ℕ → Bool)} (hW : IsOpen W) {a : ℕ → Bool} (ha : a ∈ W) :
    ∃ k, ∀ b, (∀ l < k, a l = b l) → b ∈ W := by
  obtain ⟨_, ⟨z, k, rfl⟩, haz, hs⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ ↦ Bool).exists_subset_of_mem_open ha hW
  exact ⟨k, fun b h ↦ hs (PiNat.mem_cylinder_iff.mpr fun l hl ↦
    (h l hl).symm.trans (PiNat.mem_cylinder_iff.mp haz l hl))⟩

private theorem isOpen_agree (a : ℕ → Bool) (k : ℕ) :
    IsOpen {b : ℕ → Bool | ∀ l < k, a l = b l} := by
  convert PiNat.isOpen_cylinder (fun _ ↦ Bool) a k using 1
  ext b
  exact forall₂_congr fun _ _ ↦ eq_comm

/-- The points of `B` are not covered in an open set meeting `A` by countably many points and
countably many sets which are nowhere dense in `A`. -/
private theorem Full.exists_mem (hB : Full x A B) (hBA : B ⊆ A) {W : Set (ℕ → Bool)} (hW : IsOpen W)
    {y : ι} (hy : y ∈ A) (hyW : x y ∈ W) {Q : Set (ℕ → Bool)} (hQ : Q.Countable)
    {D : ℕ → Set (ℕ → Bool)} (hD : ∀ m, IsOpen (D m))
    (hd : ∀ m, ∀ V, IsOpen V → (∃ i ∈ A, x i ∈ V) → ∃ i ∈ A, x i ∈ V ∧ x i ∈ D m) :
    ∃ i ∈ B, x i ∈ W ∧ x i ∉ Q ∧ ∀ m, x i ∈ D m := by
  by_contra! H
  obtain ⟨q, hq⟩ : ∃ q : ℕ → ℕ → Bool, Q ⊆ range q := by
    obtain ⟨q, hq⟩ := (hQ.insert (x y)).exists_eq_range (insert_nonempty _ _)
    exact ⟨q, hq ▸ subset_insert _ _⟩
  let F (i : ι) (n : ℕ) : Prop := (n = 0 ∧ (i ∈ B → x i ∉ W)) ∨
    (∃ m, n = 2 * m + 1 ∧ x i = q m) ∨ ∃ m, n = 2 * m + 2 ∧ x i ∉ D m
  have hF (i : ι) : ∃ n, F i n := by
    by_cases h : i ∈ B ∧ x i ∈ W
    · by_cases h' : x i ∈ Q
      · obtain ⟨m, hm⟩ := hq h'
        exact ⟨_, .inr (.inl ⟨m, rfl, hm.symm⟩)⟩
      · obtain ⟨m, hm⟩ := H i h.1 h.2 h'
        exact ⟨_, .inr (.inr ⟨m, rfl, hm⟩)⟩
    · exact ⟨0, .inl ⟨rfl, fun h1 h2 ↦ h ⟨h1, h2⟩⟩⟩
  obtain ⟨k, hk⟩ := exists_agree hW hyW
  obtain ⟨i, hi, hyi, k₁, n, h⟩ := hB F hF y hy k
  obtain ⟨w, hw, hwF, hiw, -⟩ := h i hi (fun _ _ ↦ rfl) (max k k₁)
  rcases hwF with ⟨-, hwF⟩ | ⟨m, rfl, hwm⟩ | ⟨m, rfl, -⟩
  · exact hwF hw (hk _ fun l hl ↦ (hyi l hl).trans (hiw l (hl.trans_le (le_max_left _ _))))
  · obtain ⟨w', -, hF', -, hne⟩ :=
      h w (hBA hw) (fun l hl ↦ hiw l (hl.trans_le (le_max_right _ _))) 0
    rcases hF' with ⟨h, -⟩ | ⟨m', h, hm⟩ | ⟨m', h, -⟩
    · omega
    · obtain rfl : m = m' := by omega
      exact hne (hm.trans hwm.symm)
    · omega
  · obtain ⟨z, hz, hiz, hzD⟩ := hd m _ (isOpen_agree (x i) k₁) ⟨i, hi, fun _ _ ↦ rfl⟩
    obtain ⟨k₂, hk₂⟩ := exists_agree (hD m) hzD
    obtain ⟨u, -, hu, hzu, -⟩ := h z hz hiz k₂
    rcases hu with ⟨h, -⟩ | ⟨m', h, -⟩ | ⟨m', h, hm⟩
    · omega
    · omega
    · obtain rfl : m = m' := by omega
      exact hm (hk₂ _ hzu)

/-- No Borel set separates two full families outside a countable set. -/
private theorem not_separated {A₀ A₁ : Set ι} (hA : A.Nonempty) (h0 : A₀ ⊆ A) (h1 : A₁ ⊆ A)
    (f0 : Full x A A₀) (f1 : Full x A A₁) {Q E : Set (ℕ → Bool)} (hQ : Q.Countable)
    (hE : MeasurableSet E) (e0 : ∀ i ∈ A₀, x i ∉ Q → x i ∉ E) (e1 : ∀ i ∈ A₁, x i ∉ Q → x i ∈ E) :
    False := by
  let T := closure (x '' A)
  have hE' : MeasurableSet ((↑) ⁻¹' E : Set T) := measurable_subtypeVal hE
  obtain ⟨_, hU', hEU⟩ := hE'.residualEq_isOpen
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.mp hU'
  obtain ⟨S, hS, hd, hc, hs⟩ := mem_residual_iff.mp (eventuallyEqSet_iff.mp hEU)
  have mem (i : ι) (hi : i ∈ A) : x i ∈ T := subset_closure ⟨i, hi, rfl⟩
  obtain ⟨g, hg⟩ : ∃ g : ℕ → Set T, insert univ S = range g :=
    (hc.insert _).exists_eq_range (insert_nonempty _ _)
  have hgo (m : ℕ) : IsOpen (g m) ∧ Dense (g m) := by
    have : g m ∈ insert univ S := hg ▸ mem_range_self m
    rcases this with h | h
    · exact h ▸ ⟨isOpen_univ, dense_univ⟩
    · exact ⟨hS _ h, hd _ h⟩
  choose D hDo hD using fun m ↦ isOpen_induced_iff.mp (hgo m).1
  have hDd (m : ℕ) (V : Set (ℕ → Bool)) (hV : IsOpen V) (h : ∃ i ∈ A, x i ∈ V) :
      ∃ i ∈ A, x i ∈ V ∧ x i ∈ D m := by
    obtain ⟨i, hi, hiV⟩ := h
    obtain ⟨z, hz, hzg⟩ := (hgo m).2.inter_open_nonempty (Subtype.val ⁻¹' V)
      (hV.preimage continuous_subtypeVal) ⟨⟨x i, mem i hi⟩, hiV⟩
    rw [← hD m] at hzg
    obtain ⟨-, ⟨h1, h2⟩, k, hk, rfl⟩ := mem_closure_iff.mp z.property _ (hV.inter (hDo m)) ⟨hz, hzg⟩
    exact ⟨k, hk, h1, h2⟩
  have key (i : ι) (hi : i ∈ A) (h : ∀ m, x i ∈ D m) : x i ∈ E ↔ x i ∈ U := by
    refine hs (a := (⟨x i, mem i hi⟩ : T)) fun t ht ↦ ?_
    obtain ⟨m, rfl⟩ : t ∈ range g := hg ▸ mem_insert_of_mem _ ht
    rw [← hD m]
    exact h m
  by_cases h : ∃ i ∈ A, x i ∈ U
  · obtain ⟨y, hy, hyU⟩ := h
    obtain ⟨i, hi, hiU, hiQ, hiD⟩ := f0.exists_mem h0 hU hy hyU hQ hDo hDd
    exact e0 i hi hiQ ((key i (h0 hi) hiD).mpr hiU)
  · obtain ⟨y, hy⟩ := hA
    obtain ⟨i, hi, -, hiQ, hiD⟩ := f1.exists_mem h1 isOpen_univ hy (mem_univ _) hQ hDo hDd
    exact h ⟨i, h1 hi, (key i (h1 hi) hiD).mp (e1 i hi hiQ)⟩

end Category

/-! ### Liftings -/

section Lifting

open MeasureTheory Filter

/-- The sequences which leave `a` at a level in `S`. -/
private def Leaves (a : ℕ → Bool) (S : Set ℕ) : Set (ℕ → Bool) :=
  {z | ∃ n ∈ S, (∀ l < n, a l = z l) ∧ a n ≠ z n}

private theorem isOpen_leaves (a : ℕ → Bool) (S : Set ℕ) : IsOpen (Leaves a S) := by
  have : Leaves a S = ⋃ n ∈ S, {z | ∀ l < n, a l = z l} ∩ {z | a n ≠ z n} := by
    ext z
    simp only [Leaves, mem_iUnion₂, mem_inter_iff, mem_ofPred_eq, exists_prop]
  rw [this]
  exact isOpen_biUnion fun n _ ↦ (isOpen_agree a n).inter
    (isOpen_ne_fun continuous_const (continuous_apply n))

private theorem exists_leaves {a z : ℕ → Bool} (h : a ≠ z) :
    ∃ n, (∀ l < n, a l = z l) ∧ a n ≠ z n := by
  classical
  have h := Function.ne_iff.mp h
  exact ⟨Nat.find h, fun l hl ↦ not_not.mp (Nat.find_min h hl), Nat.find_spec h⟩

private theorem disjoint_leaves {a b : ℕ → Bool} {S T : Set ℕ}
    (h : ∀ n, (∀ l < n, a l = b l) → ¬ (n ∈ S ∧ n ∈ T) ∧ (a n ≠ b n → n ∉ S ∧ n ∉ T)) :
    Leaves a S ∩ Leaves b T = ∅ := by
  refine eq_empty_of_forall_notMem ?_
  rintro z ⟨⟨n, hn, h1, h2⟩, k, hk, h3, h4⟩
  rcases lt_trichotomy n k with hlt | rfl | hlt
  · exact ((h n fun l hl ↦ (h1 l hl).trans (h3 l (hl.trans hlt)).symm).2
      (h3 n hlt ▸ h2)).1 hn
  · exact (h n fun l hl ↦ (h1 l hl).trans (h3 l hl).symm).1 ⟨hn, hk⟩
  · exact ((h k fun l hl ↦ (h1 l (hl.trans hlt)).trans (h3 l hl).symm).2
      (h1 k hlt ▸ h4.symm)).2 hk

/-- A Borel lifting of the measure algebra of the line. -/
private structure Lift (L : Set ℝ → Set ℝ) : Prop where
  meas : ∀ A, MeasurableSet A → MeasurableSet (L A)
  null : ∀ A, MeasurableSet A → volume (A \ L A) = 0
  zero : ∀ A, MeasurableSet A → volume A = 0 → L A = ∅
  compl : ∀ A, MeasurableSet A → L Aᶜ = (L A)ᶜ
  inter : ∀ A B, MeasurableSet A → MeasurableSet B → L (A ∩ B) = L A ∩ L B

variable {L : Set ℝ → Set ℝ}

private theorem Lift.mono (h : Lift L) {A B : Set ℝ} (hA : MeasurableSet A) (hB : MeasurableSet B)
    (hAB : A ⊆ B) : L A ⊆ L B := by
  rw [← inter_eq_left.mpr hAB, h.inter A B hA hB]
  exact inter_subset_right

/-- There is a Cantor set in the line at whose points the lifting respects all open sets. -/
private theorem Lift.exists_cantor (h : Lift L) : ∃ f : (ℕ → Bool) → ℝ, Continuous f ∧
    Function.Injective f ∧ ∀ a W, IsOpen W → f a ∈ W → f a ∈ L W := by
  let b := TopologicalSpace.countableBasis ℝ
  have hb := TopologicalSpace.isBasis_countableBasis ℝ
  have hbo (U) (hU : U ∈ b) : IsOpen U := hb.isOpen hU
  let N := ⋃ U ∈ b, U \ L U
  have hc : b.Countable := TopologicalSpace.countable_countableBasis ℝ
  have hN : MeasurableSet N := .biUnion hc fun U hU ↦
    (hbo U hU).measurableSet.diff (h.meas U (hbo U hU).measurableSet)
  have hN0 : volume N = 0 := (measure_biUnion_null_iff hc).mpr fun U hU ↦
    h.null U (hbo U hU).measurableSet
  have hpos : 0 < volume Nᶜ := by
    rw [measure_compl hN (by simp [hN0]), hN0]
    simp
  obtain ⟨K, hKN, hK, hKp⟩ := hN.compl.exists_lt_isCompact hpos
  obtain ⟨f, hfK, hf, hi⟩ := hK.isClosed.exists_nat_bool_injection_of_not_countable
    fun h ↦ hKp.ne' (h.measure_zero volume)
  refine ⟨f, hf, hi, fun a W hW ha ↦ ?_⟩
  obtain ⟨U, hU, haU, hUW⟩ := hb.exists_subset_of_mem_open ha hW
  refine h.mono (hbo U hU).measurableSet hW.measurableSet hUW ?_
  by_contra h'
  exact hKN (hfK (mem_range_self a)) (mem_biUnion hU ⟨haU, h'⟩)

/-- The sequence read off from a point of the line near a Cantor set. -/
private theorem exists_reading {f : (ℕ → Bool) → ℝ} (hf : Continuous f)
    (hi : Function.Injective f) :
    ∃ p : ℝ → ℕ → Bool, Measurable p ∧ (∀ a, p (f a) = a) ∧
      ∀ a k, ∃ W, IsOpen W ∧ f a ∈ W ∧ ∀ z ∈ W, ∀ l < k, a l = p z l := by
  classical
  let T (n : ℕ) (e : Bool) : Set ℝ := f '' {a | a n = e}
  have hT (n : ℕ) (e : Bool) : IsClosed (T n e) :=
    ((isClosed_eq (continuous_apply n) continuous_const).isCompact.image hf).isClosed
  have hne (n : ℕ) (e : Bool) : (T n e).Nonempty := ⟨_, fun _ ↦ e, rfl, rfl⟩
  let W (n : ℕ) (e : Bool) : Set ℝ := {z | Metric.infDist z (T n e) < Metric.infDist z (T n !e)}
  have hW (n : ℕ) (e : Bool) : IsOpen (W n e) :=
    isOpen_lt (Metric.continuous_infDist_pt _) (Metric.continuous_infDist_pt _)
  have hfW (a : ℕ → Bool) (n : ℕ) : f a ∈ W n (a n) := by
    change Metric.infDist _ _ < Metric.infDist _ _
    rw [Metric.infDist_zero_of_mem (mem_image_of_mem f (by rfl : a ∈ {b | b n = a n}))]
    refine ((hT n _).notMem_iff_infDist_pos (hne n _)).mp ?_
    rintro ⟨a', h, h'⟩
    rw [hi h'] at h
    simp at h
  let p (z : ℝ) (n : ℕ) : Bool := decide (z ∈ W n true)
  have hp (z : ℝ) (n : ℕ) (e : Bool) (h : z ∈ W n e) : e = p z n := by
    cases e
    · exact (decide_eq_false fun h' : z ∈ W n true ↦
        lt_asymm (show Metric.infDist z _ < Metric.infDist z _ from h) h').symm
    · exact (decide_eq_true h).symm
  refine ⟨p, measurable_pi_iff.mpr fun n ↦ measurable_to_bool (by
    convert (hW n true).measurableSet using 1
    ext z
    simp [p]), fun a ↦ ?_,
    fun a k ↦ ⟨⋂ l ∈ Iio k, W l (a l), (finite_Iio k).isOpen_biInter fun l _ ↦ hW l _,
      mem_iInter₂.mpr fun l _ ↦ hfW a l, fun z hz l hl ↦ hp z l _ (mem_iInter₂.mp hz l hl)⟩⟩
  exact funext fun n ↦ (hp _ n _ (hfW a n)).symm

private theorem no_lift (H : Hypothesis) (h : Lift L) : False := by
  obtain ⟨f, hf, hi, hfL⟩ := h.exists_cantor
  obtain ⟨p, hp, hpf, hpW⟩ := exists_reading hf hi
  obtain ⟨ι, x, y, H⟩ := decode H
  have mo (V : Set (ℕ → Bool)) (hV : MeasurableSet V) : MeasurableSet (p ⁻¹' V) := hp hV
  have ml (a : ℕ → Bool) (S : Set ℕ) : MeasurableSet (p ⁻¹' Leaves a S) :=
    mo _ (isOpen_leaves a S).measurableSet
  have cyl (a : ℕ → Bool) (k : ℕ) :
      f a ∈ L (p ⁻¹' {b : ℕ → Bool | ∀ l < k, a l = b l}) := by
    obtain ⟨W, hW, haW, h'⟩ := hpW a k
    exact h.mono hW.measurableSet (mo _ (isOpen_agree a k).measurableSet) h' (hfL a W hW haW)
  let Q : Set (ℕ → Bool) := {a | 0 < volume {z | p z = a}}
  have hQ : Q.Countable := Measure.countable_meas_level_set_pos hp
  obtain ⟨A, A₀, A₁, S, hA, h0, h1, tail, split, thick⟩ :=
    H {i | f (x i) ∈ L (p ⁻¹' Leaves (x i) {k | y i k = true})}
  have side (i : ι) (hi : i ∈ A₀ ∨ i ∈ A₁) (hq : x i ∉ Q) :
      f (x i) ∈ L (p ⁻¹' Leaves (x i) (S i)) := by
    obtain ⟨m, hm⟩ := tail i hi
    by_cases hc : f (x i) ∈ L (p ⁻¹' Leaves (x i) {k | y i k = true})
    · refine h.mono ((ml _ _).inter (mo _ (isOpen_agree (x i) m).measurableSet)) (ml _ _) ?_
        ((h.inter _ _ (ml _ _) (mo _ (isOpen_agree (x i) m).measurableSet)).ge ⟨hc, cyl _ m⟩)
      rintro z ⟨⟨n, hn, h2, h3⟩, h4⟩
      exact ⟨n, hm n (not_lt.mp fun hlt ↦ h3 (h4 n hlt)) (iff_of_true hn hc), h2, h3⟩
    · have hs : MeasurableSet (p ⁻¹' {x i}) := mo _ (measurableSet_singleton _)
      have hc' : f (x i) ∈ L (p ⁻¹' Leaves (x i) {k | y i k = true})ᶜ := by
        rw [h.compl _ (ml _ _)]
        exact hc
      have hq' : f (x i) ∈ L (p ⁻¹' {x i})ᶜ := by
        rw [h.compl _ hs, h.zero _ hs (not_not.mp fun h ↦ hq (pos_iff_ne_zero.mpr h))]
        exact notMem_empty _
      have mc := (mo _ (isOpen_agree (x i) m).measurableSet)
      refine h.mono (((ml _ _).compl.inter hs.compl).inter mc) (ml _ _) ?_
        ((h.inter _ _ ((ml _ _).compl.inter hs.compl) mc).ge
          ⟨(h.inter _ _ (ml _ _).compl hs.compl).ge ⟨hc', hq'⟩, cyl _ m⟩)
      rintro z ⟨⟨h2, h3⟩, h4⟩
      obtain ⟨n, h5, h6⟩ := exists_leaves (a := x i) (z := p z) fun e ↦ h3 e.symm
      exact ⟨n, hm n (not_lt.mp fun hlt ↦ h6 (h4 n hlt))
        (iff_of_false (fun hy ↦ h2 ⟨n, hy, h5, h6⟩) hc), h5, h6⟩
  let V := ⋃ i ∈ A₁, Leaves (x i) (S i)
  have hV : MeasurableSet (p ⁻¹' V) :=
    mo _ (isOpen_biUnion fun i _ ↦ isOpen_leaves _ _).measurableSet
  refine not_separated hA h0 h1 (fun F hF ↦ thick F hF A₀ (.inl rfl))
    (fun F hF ↦ thick F hF A₁ (.inr rfl)) hQ (E := f ⁻¹' L (p ⁻¹' V))
    (hf.measurable (h.meas _ hV)) (fun i hi hq hE ↦ ?_) fun i hi hq ↦ ?_
  · have : f (x i) ∈ L (p ⁻¹' V ∩ p ⁻¹' Leaves (x i) (S i)) :=
      (h.inter _ _ hV (ml _ _)).ge ⟨hE, side i (.inl hi) hq⟩
    rw [← preimage_inter] at this
    have e : V ∩ Leaves (x i) (S i) = ∅ := by
      refine eq_empty_of_forall_notMem fun z ⟨hz, hz'⟩ ↦ ?_
      obtain ⟨k, hk, hz⟩ := mem_iUnion₂.mp hz
      exact (disjoint_leaves (split i hi k hk)).le ⟨hz', hz⟩
    rw [e, preimage_empty, h.zero ∅ .empty measure_empty] at this
    exact this
  · exact h.mono (ml _ _) hV (preimage_mono (subset_biUnion_of_mem (u := fun i ↦
      Leaves (x i) (S i)) hi)) (side i (.inr hi) hq)

end Lifting

/-- The points and labels of `Hypothesis` exclude every Borel lifting of the measure algebra. -/
public theorem proved (H : Hypothesis) :
    PearlTopologyProceedings2.OxfordHart3OcaImpliesNoBorelLiftingMeasureAlgebra := by
  rintro ⟨L, h1, h2, h3, h4, -, h5, h6⟩
  simp only [BorelLifting.mem_realBorelSets_iff, BorelLifting.isLebesgueNull_iff]
    at h1 h2 h3 h5 h6
  refine no_lift H (L := L) ⟨h1,
    fun A hA ↦ MeasureTheory.measure_mono_null subset_union_right (h2 A hA),
    fun A hA h ↦ ?_, h5, fun A B hA hB ↦ h6 A hA B hB⟩
  rw [h3 A hA ∅ .empty (by simpa using h), h4]

end Sentences

end TopologyByExample.OpenProblems.Resolved.TbeOp0994
