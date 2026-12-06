/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# `Halbeisen.Ch01`

This module consolidates 14 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch01.S_konig_lemma`: Halbeisen 1.S.konig_lemma: König's Lemma
* `Halbeisen.Ch01.S_pigeon_hole_principle`: Halbeisen 1.S.pigeon_hole_principle: the finite Pigeon-Hole Principle
* `Halbeisen.Ch01.S_infinite_pigeon_hole_principle`: Halbeisen 1.S.infinite_pigeon_hole_principle: the infinite pigeon-hole principle
* `Halbeisen.Ch01.S_all_infinite_subsets_reaping`: Halbeisen 1.S.all_infinite_subsets_reaping: the infinite subsets of ω form a reaping family
* `Halbeisen.Ch01.S_reaping_uncountable`: Halbeisen 1.S.reaping_uncountable: reaping families are never countable
* `Halbeisen.Ch01.S_ch_reaping_cardinality`: Halbeisen 1.S.ch_reaping_cardinality: reaping families under the Continuum Hypothesis
* `Halbeisen.Ch01.S_ma_reaping_cardinality`: Halbeisen 1.S.ma_reaping_cardinality: reaping families under CH and under Martin's Axiom
* `Halbeisen.Ch01.S_party_six`: Halbeisen 1.S.party_six: the party problem needs at least six guests
* `Halbeisen.Ch01.S_plane_rationals_colouring`: Halbeisen 1.S.plane_rationals_colouring: a colouring of the plane without monochromatic copies of the rationals
* `Halbeisen.Ch01.S_hom_uncountable`: Halbeisen 1.S.hom_uncountable: the homogeneous number is uncountable
* `Halbeisen.Ch01.S_ramsey_ultrafilter_existence`: Halbeisen 1.S.ramsey_ultrafilter_existence: Ramsey ultrafilters under the Continuum Hypothesis
* `Halbeisen.Ch01.S_par_uncountable`: Halbeisen 1.S.par_uncountable: the partition number is uncountable
* `Halbeisen.Ch01.S_de_la_vallee_poussin_covering`: Halbeisen 1.S.de_la_vallee_poussin_covering: de la Vallée Poussin's covering theorem
* `Halbeisen.Ch01.S_konig_van_der_waerden_equivalence`: Halbeisen 1.S.konig_van_der_waerden_equivalence: Van der Waerden's Theorem and infinite colourings

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_konig_lemma

/-!
## Halbeisen 1.S.konig_lemma: König's Lemma

This item states König's Lemma: an infinite rooted tree in which every vertex has only finitely many
neighbours has a branch from its root that is infinite. The tree is a `Halbeisen.RootedTree` on a vertex
type `V`, "infinite" is Mathlib's `Infinite V`, and "finitely branching" is `RootedTree.IsFinitelyBranching`.
The branch is `Halbeisen.IsInfiniteBranch`, a sequence of vertices starting at the root whose consecutive
vertices are adjacent and in which no edge occurs twice. The vertex type is arbitrary, so the statement is
universe-polymorphic.

The proof follows the usual route through descendant sets. Fix the root `r`. For a vertex `v`, its
descendants are the vertices `w` such that `v` lies on a shortest path from `r` to `w`, which is
expressed by distances alone. Every vertex has finitely many children (neighbours one step further from
the root), and the descendants of a vertex are the vertex itself together with the descendants of its
children. So if the descendants of `v` are infinite, some child has infinitely many descendants. Choosing
such a child at each step gives a sequence of vertices whose distances from the root are its indices, and
which is therefore an infinite branch. The item's discussion of the naive construction of the branch, and of
the infinite pigeonhole principle and the choice principle needed for it, is commentary and is not a
separate claim, so nothing from it is stated.
-/

namespace Halbeisen

universe u

/-- The descendants of `v` in the graph `G` rooted at `r`: the vertices `w` such that `v` lies on a
shortest path from `r` to `w`, expressed as `dist r v + dist v w = dist r w`. -/
private def konigDesc {V : Type u} (G : SimpleGraph V) (r v : V) : Set V :=
  {w | G.dist r v + G.dist v w = G.dist r w}

/-- The children of `v` in the graph `G` rooted at `r`: the neighbours of `v` one step further from `r`. -/
private def konigChild {V : Type u} (G : SimpleGraph V) (r v : V) : Set V :=
  {c | G.Adj v c ∧ G.dist r c = G.dist r v + 1}

/-- Splitting a walk from `v` to `w` of positive length at its first step. -/
private theorem konig_walk_split {V : Type u} {G : SimpleGraph V} {v w : V} (p : G.Walk v w)
    (hne : v ≠ w) : ∃ c, ∃ (_h : G.Adj v c) (q : G.Walk c w), q.length + 1 = p.length := by
  cases p with
  | nil => exact absurd rfl hne
  | cons h q => exact ⟨_, h, q, rfl⟩

/-- In a connected graph, a vertex distinct from `w` has a neighbour one step closer to `w`. -/
private theorem konig_walk_step {V : Type u} {G : SimpleGraph V} (hconn : G.Connected) {v w : V}
    (hne : v ≠ w) : ∃ c, G.Adj v c ∧ G.dist c w + 1 = G.dist v w := by
  obtain ⟨p, hp⟩ := hconn.exists_walk_length_eq_dist v w
  obtain ⟨c, h, q, hq⟩ := konig_walk_split p hne
  refine ⟨c, h, ?_⟩
  have h1 : G.dist c w ≤ q.length := SimpleGraph.dist_le q
  have h2 : G.dist v w ≤ G.dist v c + G.dist c w := hconn.dist_triangle
  have h3 : G.dist v c = 1 := SimpleGraph.dist_eq_one_iff_adj.mpr h
  omega

/-- The descendants of `v` are `v` together with the descendants of its children. -/
private theorem konigDesc_subset {V : Type u} {G : SimpleGraph V} (hconn : G.Connected) (r v : V) :
    konigDesc G r v ⊆ {v} ∪ ⋃ c ∈ konigChild G r v, konigDesc G r c := by
  intro w hw
  by_cases hwv : w = v
  · exact Or.inl hwv
  right
  have hw' : G.dist r v + G.dist v w = G.dist r w := hw
  obtain ⟨c, hc, hcw⟩ := konig_walk_step hconn (Ne.symm hwv)
  have hrc : G.dist r c = G.dist r v + 1 := by
    have h1 : G.dist r c ≤ G.dist r v + G.dist v c := hconn.dist_triangle
    have h2 : G.dist r w ≤ G.dist r c + G.dist c w := hconn.dist_triangle
    have h3 : G.dist v c = 1 := SimpleGraph.dist_eq_one_iff_adj.mpr hc
    omega
  refine Set.mem_iUnion₂.mpr ⟨c, ⟨hc, hrc⟩, ?_⟩
  show G.dist r c + G.dist c w = G.dist r w
  omega

/-- If `v` has infinitely many descendants, one of its children does too: the descendants of `v` lie in
`{v}` together with the finitely many sets of descendants of the children. -/
private theorem konigDesc_exists_child {V : Type u} {G : SimpleGraph V} (hconn : G.Connected)
    (hfin : ∀ v : V, (G.neighborSet v).Finite) (r v : V) (hinf : (konigDesc G r v).Infinite) :
    ∃ c, c ∈ konigChild G r v ∧ (konigDesc G r c).Infinite := by
  by_contra hcon
  have hfinite : ∀ c ∈ konigChild G r v, (konigDesc G r c).Finite := by
    intro c hc
    by_contra hc'
    exact hcon ⟨c, hc, hc'⟩
  have hchild : (konigChild G r v).Finite :=
    (hfin v).subset fun c hc => (G.mem_neighborSet v c).2 hc.1
  exact hinf (((Set.finite_singleton v).union (hchild.biUnion hfinite)).subset
    (konigDesc_subset hconn r v))

/-- Halbeisen 1.S.konig_lemma. If the vertex type of a rooted tree is infinite and every vertex has
finitely many neighbours, then some infinite branch of the tree starts at the root. -/
theorem konig_lemma {V : Type u} [Infinite V] (T : RootedTree V)
    (hT : T.IsFinitelyBranching) :
    ∃ b : ℕ → V, IsInfiniteBranch T.graph T.root b := by
  have hconn : T.graph.Connected := T.isTree.connected
  have hfin : ∀ v : V, (T.graph.neighborSet v).Finite := hT
  have hroot : (konigDesc T.graph T.root T.root).Infinite := by
    have huniv : konigDesc T.graph T.root T.root = Set.univ := by
      ext w
      simp [konigDesc]
    rw [huniv]
    exact Set.infinite_univ
  have key : ∀ v, (konigDesc T.graph T.root v).Infinite →
      ∃ c, c ∈ konigChild T.graph T.root v ∧ (konigDesc T.graph T.root c).Infinite :=
    fun v hv => konigDesc_exists_child hconn hfin T.root v hv
  choose! nxt hnxt using key
  let b : ℕ → V := fun n => nxt^[n] T.root
  have hb : ∀ n, (konigDesc T.graph T.root (b n)).Infinite ∧ T.graph.dist T.root (b n) = n := by
    intro n
    induction n with
    | zero => exact ⟨hroot, by simp [b]⟩
    | succ n ih =>
      have hs : b (n + 1) = nxt (b n) := Function.iterate_succ_apply' nxt n T.root
      have hc : nxt (b n) ∈ konigChild T.graph T.root (b n) ∧
          (konigDesc T.graph T.root (nxt (b n))).Infinite := hnxt (b n) ih.1
      have hc' : T.graph.Adj (b n) (nxt (b n)) ∧
          T.graph.dist T.root (nxt (b n)) = T.graph.dist T.root (b n) + 1 := hc.1
      rw [hs]
      refine ⟨hc.2, ?_⟩
      rw [hc'.2, ih.2]
  have hstep : ∀ n, T.graph.Adj (b n) (b (n + 1)) := by
    intro n
    have hs : b (n + 1) = nxt (b n) := Function.iterate_succ_apply' nxt n T.root
    have hc : nxt (b n) ∈ konigChild T.graph T.root (b n) := (hnxt (b n) (hb n).1).1
    have hc' : T.graph.Adj (b n) (nxt (b n)) := hc.1
    rw [hs]
    exact hc'
  refine ⟨b, ?_⟩
  unfold IsInfiniteBranch
  refine ⟨?_, hstep, ?_⟩
  · simp [b]
  · intro m n h
    have hdi : ∀ k l : ℕ, b k = b l → k = l := by
      intro k l e
      have e' := congrArg (T.graph.dist T.root) e
      rw [(hb k).2, (hb l).2] at e'
      exact e'
    -- `Sym2.mk` is curried in Mathlib, so the function `fun n => Sym2.mk (b n, b (n + 1))` is compared
    -- pointwise; evaluating the equality at the pair `(b m, b (m + 1))` and using `Sym2.congr_left`
    -- gives equal pairs.
    have hf := congrFun h (b m, b (m + 1))
    have hp : (b m, b (m + 1)) = (b n, b (n + 1)) := Sym2.congr_left.mp hf
    exact hdi _ _ (Prod.mk.inj hp).1

end Halbeisen

end S_konig_lemma

section S_pigeon_hole_principle

/-!
## Halbeisen 1.S.pigeon_hole_principle: the finite Pigeon-Hole Principle

The item states the finite pigeon-hole principle in two forms. The first is stated for a finite set `S` of
objects of an arbitrary type, coloured by a total function into `Fin n`, and asserts that more than `n`
members of `S` force two distinct members to share a colour. The second is the same fact with pigeons
`Fin (n + 1)` and holes `Fin n`; it is the special case of the first with `S` the whole of `Fin (n + 1)`, and is
stated separately as the book's opening form. Colourings are total, and only their values on `S` matter.
No glossary notion is used beyond the chapter's conventions; the statements use Mathlib's `Finset.card`
and `Fin`. The item's infinite form, which is not part of this item, is not stated here.

Degenerate cases: the statements need no added hypothesis. For `n = 0` both claims are vacuous, since no
function into `Fin 0` exists from a nonempty domain.

Mathlib counterpart: `Finset.exists_ne_map_eq_of_card_lt_of_maps_to`, and its `Fintype` version
`Fintype.exists_ne_map_eq_of_card_lt`.
-/

namespace Halbeisen

universe u

/-- Halbeisen 1.S.pigeon_hole_principle. If a finite set `S` has more than `n` members and each member
receives one of `n` colours, then two distinct members of `S` receive the same colour. -/
theorem pigeon_hole_colouring {α : Type u} (S : Finset α) (n : ℕ) (c : α → Fin n)
    (hmn : n < S.card) :
    ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ c x = c y :=
  Finset.exists_ne_map_eq_of_card_lt_of_maps_to (t := Finset.univ) (by simpa using hmn)
    (fun _ _ => Finset.mem_univ _)

/-- Halbeisen 1.S.pigeon_hole_principle. If `n + 1` pigeons each occupy one of `n` holes, then two distinct
pigeons occupy the same hole. -/
theorem pigeon_hole_pigeons (n : ℕ) (f : Fin (n + 1) → Fin n) :
    ∃ i j : Fin (n + 1), i ≠ j ∧ f i = f j :=
  Fintype.exists_ne_map_eq_of_card_lt f (by simp)

end Halbeisen

end S_pigeon_hole_principle

section S_infinite_pigeon_hole_principle

/-!
## Halbeisen 1.S.infinite_pigeon_hole_principle: the infinite pigeon-hole principle

The item states the infinite form of the pigeon-hole principle: given an infinite collection of
objects that receives a colouring from a finite palette, some colour is shared by infinitely many of them. The objects
form an infinite set `S` in an arbitrary type, the colouring is a total function into `Fin r`, and
the conclusion is that some colour class meets `S` in an infinite set. No glossary notion is needed,
and the statement is a plain Lean fact about `Set.Infinite`.

The degenerate case `r = 0` needs no extra hypothesis: an infinite `S` is nonempty, so no total
function into `Fin 0` exists, and the hypotheses are then contradictory.

Not formalized: the item has no deferred parts.
-/

namespace Halbeisen

open Set

universe u

/-- Halbeisen 1.S.infinite_pigeon_hole_principle. If an infinite set of objects is coloured with
finitely many colours, then some colour is given to infinitely many of the objects. -/
theorem infinite_pigeon_hole_principle {α : Type u} (S : Set α) (hS : S.Infinite) (r : ℕ)
    (f : α → Fin r) : ∃ i : Fin r, (S ∩ f ⁻¹' {i}).Infinite := by
  by_contra h
  push Not at h
  apply hS
  have hcover : S = ⋃ i : Fin r, (S ∩ f ⁻¹' {i}) := by
    ext x
    simp only [mem_iUnion, mem_inter_iff, mem_preimage, mem_singleton_iff]
    exact ⟨fun hx => ⟨f x, hx, rfl⟩, fun ⟨_, hx, _⟩ => hx⟩
  rw [hcover]
  exact Set.finite_iUnion h

end Halbeisen

end S_infinite_pigeon_hole_principle

section S_all_infinite_subsets_reaping

/-!
## Halbeisen 1.S.all_infinite_subsets_reaping: the infinite subsets of ω form a reaping family

The item says that the family of all infinite subsets of ω is a reaping family in the chapter's
monochromatic sense: every two-colouring of ω has a monochromatic member of the family. The statement
uses Chapter 1's `IsMonochromaticReapingFamily` with the family written out as the set of infinite
subsets of ℕ. Membership in that family is infiniteness, so the family's members are infinite as the
definition requires. The book omits the argument as obvious. It is the infinite pigeonhole principle for a
two-colouring: one of the two colour classes of ω is infinite, and that class is the monochromatic member.

Not formalized: none.
-/

namespace Halbeisen

/-- Halbeisen 1.S.all_infinite_subsets_reaping. The family of all infinite subsets of ω is a reaping
family: for every two-colouring of ω some member of the family is monochromatic. -/
theorem all_infinite_subsets_isMonochromaticReapingFamily :
    IsMonochromaticReapingFamily {x : Set ℕ | x.Infinite} := by
  refine ⟨fun x hx => hx, fun c => ?_⟩
  obtain ⟨i, hi⟩ := Finite.exists_infinite_fiber c
  exact ⟨c ⁻¹' {i}, Set.infinite_coe_iff.1 hi, i, fun n hn => by simpa using hn⟩

end Halbeisen

end S_all_infinite_subsets_reaping

section S_reaping_uncountable

/-!
## Halbeisen 1.S.reaping_uncountable: reaping families are never countable

The item states that a reaping family cannot be countable. The reaping families of Chapter 1 are the
monochromatic ones, `IsMonochromaticReapingFamily`: families of infinite subsets of `ℕ` such that every
two-colouring of `ℕ` leaves some member monochromatic. "Countable" is `Set.Countable`, which includes the
finite families, so the statement covers every family that is not countable in that sense. No hypothesis
is added.

The proof goes as follows. A countable family is either empty, which is excluded at once by a constant
colouring, or the range of a sequence `f` of infinite sets. From `f` we build a strictly increasing
sequence `t` with `t k` in `f (k / 2)`, so each set contributes two points, one at an even index and one at
an odd index. Colour the points at even indices with one colour and every other point with the other colour.
Then every set of the family contains points of both colours, so none is monochromatic.
-/

namespace Halbeisen

/-- Given a sequence of infinite sets, some two-colouring of `ℕ` meets each of them in both colours. The
colouring gives colour `0` to the points at even positions of a strictly increasing choice sequence and
colour `1` to all other points. -/
private theorem exists_colouring_meets_both (f : ℕ → Set ℕ) (hf : ∀ i, (f i).Infinite) :
    ∃ c : ℕ → Fin 2, ∀ i, ∀ j : Fin 2, ∃ n ∈ f i, c n ≠ j := by
  classical
  -- For each position `k` and bound `N`, pick a point of `f (k / 2)` above `N`.
  have H : ∀ k N : ℕ, ∃ m, m ∈ f (k / 2) ∧ N < m := fun k N => by
    obtain ⟨m, hm, hlt⟩ := (hf (k / 2)).exists_gt N
    exact ⟨m, hm, hlt⟩
  choose g hgm hgN using H
  -- The choice sequence, defined by recursion on the position.
  obtain ⟨t, ht0, htS⟩ : ∃ t : ℕ → ℕ, t 0 = g 0 0 ∧ ∀ k, t (k + 1) = g (k + 1) (t k) :=
    ⟨fun k => Nat.rec (motive := fun _ => ℕ) (g 0 0) (fun k tk => g (k + 1) tk) k, rfl, fun k => rfl⟩
  have hmem : ∀ k, t k ∈ f (k / 2) := by
    intro k
    cases k with
    | zero => rw [ht0]; exact hgm 0 0
    | succ k => rw [htS]; exact hgm _ _
  have hmono : StrictMono t := by
    refine strictMono_nat_of_lt_succ fun k => ?_
    rw [htS]
    exact hgN _ _
  refine ⟨fun n => if n ∈ Set.range (fun j => t (2 * j)) then 0 else 1, fun i j => ?_⟩
  by_contra hcon
  have hall : ∀ n ∈ f i, (if n ∈ Set.range (fun j => t (2 * j)) then 0 else 1 : Fin 2) = j :=
    fun n hn => by_contra fun h => hcon ⟨n, hn, h⟩
  have hA : t (2 * i) ∈ f i := by
    have := hmem (2 * i)
    rwa [show 2 * i / 2 = i by omega] at this
  have hB : t (2 * i + 1) ∈ f i := by
    have := hmem (2 * i + 1)
    rwa [show (2 * i + 1) / 2 = i by omega] at this
  have hin : t (2 * i) ∈ Set.range (fun j => t (2 * j)) := ⟨i, rfl⟩
  have hout : t (2 * i + 1) ∉ Set.range (fun j => t (2 * j)) := by
    rintro ⟨k, hk⟩
    have := hmono.injective hk
    omega
  have h0 := hall _ hA
  have h1 := hall _ hB
  simp only [hin, hout, ↓reduceIte] at h0 h1
  exact absurd (h0.trans h1.symm) (by decide)

/-- Halbeisen 1.S.reaping_uncountable. No monochromatic reaping family of infinite subsets of `ℕ` is
countable. -/
theorem not_countable_of_isMonochromaticReapingFamily {R : Set (Set ℕ)}
    (hR : IsMonochromaticReapingFamily R) : ¬ R.Countable := by
  intro hcount
  by_cases hne : R.Nonempty
  · obtain ⟨f, hf⟩ := hcount.exists_eq_range hne
    have hfinf : ∀ i, (f i).Infinite := fun i =>
      hR.1 (f i) (by rw [hf]; exact Set.mem_range_self i)
    obtain ⟨c, hc⟩ := exists_colouring_meets_both f hfinf
    obtain ⟨y, hy, i, hi⟩ := hR.2 c
    rw [hf] at hy
    obtain ⟨k, rfl⟩ := hy
    obtain ⟨n, hn, hne'⟩ := hc k i
    exact hne' (hi n hn)
  · rw [Set.not_nonempty_iff_eq_empty] at hne
    subst hne
    obtain ⟨y, hy, _⟩ := hR.2 (fun _ => 0)
    simp at hy

end Halbeisen

end S_reaping_uncountable

section S_ch_reaping_cardinality

/-!
## Halbeisen 1.S.ch_reaping_cardinality: reaping families under the Continuum Hypothesis

Under the Continuum Hypothesis, every monochromatic reaping family (Chapter 1's notion, with infinite members)
has cardinality `𝔠`. The book derives this from its observation that a reaping family is never countable,
together with the form of the Continuum Hypothesis that every subset of the reals is countable or of
cardinality `𝔠`; the Lean statement takes the Continuum Hypothesis in the glossary form `ℵ₁ = 𝔠`.
The companion sentence of the book, which concludes the same for Martin's Axiom,
is a separate item (1.S.ma_reaping_cardinality, which depends on Chapter 14) and is not formalized here.
The fact that reaping families are uncountable is proved below by a diagonal construction, in a private
lemma, so that this file does not depend on the separate item 1.S.reaping_uncountable.
-/

namespace Halbeisen

open scoped Cardinal

/-- A recursively built finite set: at stage `k + 1` it adds the two points chosen at stage `k` by the
choice functions `a` and `b`. -/
private def greedySeq (a b : Finset ℕ → ℕ → ℕ) : ℕ → Finset ℕ
  | 0 => ∅
  | k + 1 => greedySeq a b k ∪ {a (greedySeq a b k) k, b (greedySeq a b k) k}

private lemma greedySeq_mono (a b : Finset ℕ → ℕ → ℕ) {k m : ℕ} (h : k ≤ m) :
    greedySeq a b k ⊆ greedySeq a b m := by
  induction m, h using Nat.le_induction with
  | base => exact le_refl _
  | succ m _ ih => exact ih.trans Finset.subset_union_left

/-- A monochromatic reaping family is never countable: given a countable family of infinite sets, a
diagonal construction picks two points of each set, one given colour `0` and one given colour `1`, so that
the colouring has no monochromatic member. -/
private lemma not_countable_aux {R : Set (Set ℕ)} (hR : IsMonochromaticReapingFamily R) : ¬ R.Countable := by
  classical
  intro hc
  obtain ⟨g, hg⟩ := Set.countable_iff_exists_subset_range.1 hc
  -- Replace each `g k` by an infinite set, so that every member has infinite enumeration entries.
  let f : ℕ → Set ℕ := fun k => if h : (g k).Infinite then g k else Set.univ
  have hfin : ∀ k, (f k).Infinite := by
    intro k
    by_cases h : (g k).Infinite
    · simp [f, h]
    · simp [f, h, Set.infinite_univ]
  have hfR : ∀ y ∈ R, ∃ k, y = f k := by
    intro y hy
    obtain ⟨k, rfl⟩ := hg hy
    have hinf : (g k).Infinite := hR.1 _ hy
    exact ⟨k, by simp [f, hinf]⟩
  have key : ∀ (S : Finset ℕ) (k : ℕ), ∃ a b : ℕ, a ∈ f k ∧ b ∈ f k ∧ a ∉ S ∧ b ∉ S ∧ a ≠ b := by
    intro S k
    obtain ⟨a, ha, haS⟩ := (hfin k).exists_notMem_finset S
    obtain ⟨b, hb, hbS⟩ := (hfin k).exists_notMem_finset (insert a S)
    have hba : b ≠ a := fun h => hbS (h ▸ Finset.mem_insert_self a S)
    exact ⟨a, b, ha, hb, haS, fun h => hbS (Finset.mem_insert_of_mem h), Ne.symm hba⟩
  choose a b ha hb haS hbS hab using key
  have hAmem : ∀ k, a (greedySeq a b k) k ∈ greedySeq a b (k + 1) := fun k =>
    Finset.mem_union_right _ (by simp)
  have hBmem : ∀ k, b (greedySeq a b k) k ∈ greedySeq a b (k + 1) := fun k =>
    Finset.mem_union_right _ (by simp)
  have hA_notin : ∀ k, a (greedySeq a b k) k ∉ greedySeq a b k := fun k => haS _ _
  have hB_notin : ∀ k, b (greedySeq a b k) k ∉ greedySeq a b k := fun k => hbS _ _
  have hAB : ∀ k, a (greedySeq a b k) k ≠ b (greedySeq a b k) k := fun k => hab _ _
  -- No chosen point of stage `k` is a chosen point of any stage.
  have hA_ne_B : ∀ j k, a (greedySeq a b k) k ≠ b (greedySeq a b j) j := by
    intro j k
    rcases lt_trichotomy j k with h | rfl | h
    · have hBj : b (greedySeq a b j) j ∈ greedySeq a b k :=
        greedySeq_mono a b (Nat.succ_le_of_lt h) (hBmem j)
      intro e
      apply hA_notin k
      rw [e]
      exact hBj
    · exact hAB j
    · have hAj : a (greedySeq a b k) k ∈ greedySeq a b j :=
        greedySeq_mono a b (Nat.succ_le_of_lt h) (hAmem k)
      intro e
      apply hB_notin j
      rw [← e]
      exact hAj
  let c : ℕ → Fin 2 := fun n => if ∃ j, b (greedySeq a b j) j = n then 1 else 0
  obtain ⟨y, hy, i, hi⟩ := hR.2 c
  obtain ⟨k, rfl⟩ := hfR y hy
  have h0 : c (a (greedySeq a b k) k) = 0 := by
    simp only [c]
    split_ifs with hex
    · obtain ⟨j, hj⟩ := hex
      exact (hA_ne_B j k hj.symm).elim
    · rfl
  have h1 : c (b (greedySeq a b k) k) = 1 := by
    simp only [c]
    split_ifs with hex
    · rfl
    · exact (hex ⟨k, rfl⟩).elim
  have e1 : c (a (greedySeq a b k) k) = i := hi _ (ha _ _)
  have e2 : c (b (greedySeq a b k) k) = i := hi _ (hb _ _)
  rw [h0] at e1
  rw [h1] at e2
  exact absurd (e1.trans e2.symm) (by decide)

/-- Halbeisen 1.S.ch_reaping_cardinality. Assuming the Continuum Hypothesis, every monochromatic reaping
family of infinite subsets of `ω` has cardinality `𝔠`. -/
theorem reaping_family_card_of_ch (hCH : CH) {R : Set (Set ℕ)} (hR : IsMonochromaticReapingFamily R) :
    Cardinal.mk R = Cardinal.continuum := by
  have hle : Cardinal.mk R ≤ Cardinal.continuum := by
    rw [← Cardinal.mk_set_nat]
    exact Cardinal.mk_set_le R
  have hgt : Cardinal.aleph0 < Cardinal.mk R :=
    not_le.mp fun h => not_countable_aux hR (Cardinal.le_aleph0_iff_set_countable.1 h)
  have hge : Cardinal.aleph 1 ≤ Cardinal.mk R := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt hgt
  unfold CH at hCH
  rw [hCH] at hge
  exact le_antisymm hle hge

end Halbeisen

end S_ch_reaping_cardinality

section S_ma_reaping_cardinality

/-!
## Halbeisen 1.S.ma_reaping_cardinality: reaping families under CH and under Martin's Axiom

This unnumbered item of Chapter 1 records two consequences of the set-theoretic hypotheses, stated in the text just
after the argument that a reaping family is never countable. Under the Continuum Hypothesis, and under the
hypothesis MA, every reaping family of subsets of `ω` has cardinality `𝔠`. The reaping families are the chapter's
monochromatic notion `IsMonochromaticReapingFamily` (not the splitting notion of Chapter 9), and `CH` and `MA` are
the glossary propositions. Both statements are about an arbitrary family of subsets of `ω`, so no extra condition
is added.

The Continuum Hypothesis case combines the uncountability of reaping families with the bound `𝔠` on the number of
subsets of `ω`. The book obtains the second case from a theorem of Chapter 14; here it is instead proved directly
from MA for the countable poset of finite partial two-colourings of `ω`. If a family of fewer than `𝔠` sets were
reaping, the density of the splitting conditions for its members and of the domain conditions for the points of
`ω` would give a generic filter, and the colouring it determines would leave no member monochromatic.

Deferred parts: none. No hypothesis is added beyond those of the book, and no reading choice is needed.
-/

namespace Halbeisen

open Set

/-- Auxiliary sequence: `seqOf g` is built from a choice function `g` by alternately choosing points. -/
private def seqOf_S_ma_reaping_cardinality (g : ℕ → ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | i + 1 => g i (g i (seqOf_S_ma_reaping_cardinality g i))

private lemma seqOf_succ (g : ℕ → ℕ → ℕ) (i : ℕ) :
    seqOf_S_ma_reaping_cardinality g (i + 1) = g i (g i (seqOf_S_ma_reaping_cardinality g i)) := rfl

/-- Any countable family of infinite subsets of `ω` admits a two-colouring that is non-constant on each member. -/
private lemma exists_colouring_splitting (A : ℕ → Set ℕ) (hA : ∀ i, (A i).Infinite) :
    ∃ c : ℕ → Fin 2, ∀ i, ∃ a ∈ A i, ∃ b ∈ A i, c a = 0 ∧ c b = 1 := by
  classical
  have key : ∀ i b, ∃ x, x ∈ A i ∧ b < x := fun i b => by
    obtain ⟨x, hx, hb⟩ := (hA i).exists_gt b
    exact ⟨x, hx, hb⟩
  choose g hgA hgb using key
  have hlt : ∀ i, seqOf_S_ma_reaping_cardinality g i < seqOf_S_ma_reaping_cardinality g (i + 1) := by
    intro i
    have h1 := hgb i (seqOf_S_ma_reaping_cardinality g i)
    have h2 := hgb i (g i (seqOf_S_ma_reaping_cardinality g i))
    rw [seqOf_succ]
    omega
  have hmono : StrictMono (seqOf_S_ma_reaping_cardinality g) := strictMono_nat_of_lt_succ hlt
  have hn : ∀ i, seqOf_S_ma_reaping_cardinality g i < g i (seqOf_S_ma_reaping_cardinality g i) ∧ g i (seqOf_S_ma_reaping_cardinality g i) < seqOf_S_ma_reaping_cardinality g (i + 1) := by
    intro i
    refine ⟨hgb i _, ?_⟩
    rw [seqOf_succ]
    exact hgb i _
  have hnot : ∀ i, ¬ ∃ j, seqOf_S_ma_reaping_cardinality g (j + 1) = g i (seqOf_S_ma_reaping_cardinality g i) := by
    rintro i ⟨j, hj⟩
    rcases Nat.lt_or_ge j i with h | h
    · have hm := hmono.monotone (show j + 1 ≤ i by omega)
      have h4 := (hn i).1
      omega
    · have hm := hmono.monotone (show i + 1 ≤ j + 1 by omega)
      have h3 := (hn i).2
      omega
  refine ⟨fun x => if ∃ j, seqOf_S_ma_reaping_cardinality g (j + 1) = x then 1 else 0, fun i => ?_⟩
  refine ⟨g i (seqOf_S_ma_reaping_cardinality g i), hgA i _, g i (g i (seqOf_S_ma_reaping_cardinality g i)), hgA i _, ?_, ?_⟩
  · dsimp only
    simp [hnot i]
  · dsimp only
    have hpos : ∃ j, seqOf_S_ma_reaping_cardinality g (j + 1) = g i (g i (seqOf_S_ma_reaping_cardinality g i)) := ⟨i, rfl⟩
    simp [hpos]

/-- Under the hypothesis that `IsMonochromaticReapingFamily R`, the family is not countable: any countable family
of infinite sets is split by some two-colouring, so it cannot be reaping. -/
private lemma not_countable_of_reaping {R : Set (Set ℕ)} (hR : IsMonochromaticReapingFamily R) :
    ¬ R.Countable := by
  intro hc
  have hne : R.Nonempty := by
    obtain ⟨y, hy, -⟩ := hR.2 (fun _ => 0)
    exact ⟨y, hy⟩
  obtain ⟨f, hf⟩ := hc.exists_eq_range hne
  have hmem : ∀ i, f i ∈ R := fun i => by
    rw [hf]
    exact mem_range_self i
  obtain ⟨c, hc'⟩ := exists_colouring_splitting f (fun i => hR.1 _ (hmem i))
  obtain ⟨y, hy, i, hmono⟩ := hR.2 c
  rw [hf] at hy
  obtain ⟨j, rfl⟩ := hy
  obtain ⟨a, ha, b, hb, h0, h1⟩ := hc' j
  have e0 := hmono a ha
  have e1 := hmono b hb
  rw [h0] at e0
  rw [h1] at e1
  exact absurd (e0.trans e1.symm) (by decide)

/-- A family of subsets of `ω` has cardinality at most `𝔠`. -/
private lemma card_le_continuum (R : Set (Set ℕ)) : Cardinal.mk R ≤ Cardinal.continuum.{0} := by
  rw [← Cardinal.mk_set_nat]
  exact (Cardinal.mk_le_mk_of_subset (subset_univ R)).trans_eq Cardinal.mk_univ

/-- Halbeisen 1.S.ma_reaping_cardinality. Under the Continuum Hypothesis, every reaping family of subsets of `ω`
has cardinality `𝔠`. -/
theorem reaping_family_cardinality_of_ch (hCH : CH) (R : Set (Set ℕ))
    (hR : IsMonochromaticReapingFamily R) :
    Cardinal.mk R = Cardinal.continuum.{0} := by
  have hgt : Cardinal.aleph0 < Cardinal.mk R :=
    not_le.mp (fun h => not_countable_of_reaping hR (Cardinal.le_aleph0_iff_set_countable.mp h))
  have hle : Cardinal.aleph 1 ≤ Cardinal.mk R := by
    have := Order.succ_le_of_lt hgt
    rwa [Cardinal.succ_aleph0] at this
  have hCH' : Cardinal.aleph.{0} 1 = Cardinal.continuum.{0} := hCH
  have hub : Cardinal.mk R ≤ Cardinal.continuum.{0} := card_le_continuum R
  refine le_antisymm hub ?_
  rw [← hCH']
  exact hle

/-- The finite partial functions from `ω` to `2` form a countable type. -/
private lemma fn_countable_S_ma_reaping_cardinality : Countable (FnPoset ℕ (Fin 2)) := by
  let Φ : (Σ N : ℕ, Fin N → Option (Fin 2)) → FnPoset ℕ (Fin 2) := fun x =>
    ⟨fun i => if h : i < x.1 then x.2 ⟨i, h⟩ else none, by
      refine (Set.finite_Iio x.1).subset ?_
      intro i hi
      by_contra hlt
      have hlt' : ¬ i < x.1 := fun h => hlt (Set.mem_Iio.mpr h)
      simp [hlt'] at hi⟩
  have hsurj : Function.Surjective Φ := by
    intro p
    obtain ⟨N, hN⟩ := p.2.bddAbove
    refine ⟨⟨N + 1, fun k => p.1 k⟩, Subtype.ext (funext fun i => ?_)⟩
    show (if h : i < N + 1 then p.1 i else none) = p.1 i
    by_cases h : i < N + 1
    · simp [h]
    · have hnone : p.1 i = none := by
        by_contra hne
        have := hN (show i ∈ {j | (p.1 j).isSome} from Option.isSome_iff_ne_none.mpr hne)
        omega
      simp [h, hnone]
  exact hsurj.countable

/-- The forcing order on finite partial functions satisfies the countable chain condition, since the poset is
countable. -/
private lemma fn_ccc_S_ma_reaping_cardinality : CCC (FnPoset ℕ (Fin 2)) := by
  have : Countable (FnPoset ℕ (Fin 2)) := fn_countable_S_ma_reaping_cardinality
  exact fun A _ => A.to_countable

/-- One new point can be added to a finite partial function, with a prescribed value. -/
private lemma ext_one (p : FnPoset ℕ (Fin 2)) (a : ℕ) (ha : p.1 a = none) :
    ∃ q : FnPoset ℕ (Fin 2), p ≤ q ∧ q.1 a = some 0 := by
  refine ⟨⟨Function.update p.1 a (some 0), ?_⟩, ?_, ?_⟩
  · refine (p.2.union (Set.finite_singleton a)).subset ?_
    intro i hi
    by_cases hia : i = a
    · subst hia
      simp
    · left
      change (Function.update p.1 a (some 0) i).isSome = true at hi
      rw [Function.update_of_ne hia] at hi
      exact hi
  · show ∀ i, p.1 i ≠ none → Function.update p.1 a (some 0) i = p.1 i
    intro i hi
    have hia : i ≠ a := by
      rintro rfl
      exact hi ha
    rw [Function.update_of_ne hia]
  · show Function.update p.1 a (some 0) a = some 0
    simp

/-- Two new points, distinct from each other, can be added to a finite partial function with values `0` and `1`. -/
private lemma ext_two (p : FnPoset ℕ (Fin 2)) (a b : ℕ) (hab : a ≠ b) (ha : p.1 a = none) (hb : p.1 b = none) :
    ∃ q : FnPoset ℕ (Fin 2), p ≤ q ∧ q.1 a = some 0 ∧ q.1 b = some 1 := by
  refine ⟨⟨Function.update (Function.update p.1 a (some 0)) b (some 1), ?_⟩, ?_, ?_, ?_⟩
  · refine (p.2.union ((Set.finite_singleton b).insert a)).subset ?_
    intro i hi
    by_cases hib : i = b
    · subst hib
      simp
    · by_cases hia : i = a
      · subst hia
        simp
      · left
        change (Function.update (Function.update p.1 a (some 0)) b (some 1) i).isSome = true at hi
        rw [Function.update_of_ne hib, Function.update_of_ne hia] at hi
        exact hi
  · show ∀ i, p.1 i ≠ none → Function.update (Function.update p.1 a (some 0)) b (some 1) i = p.1 i
    intro i hi
    have hia : i ≠ a := by
      rintro rfl
      exact hi ha
    have hib : i ≠ b := by
      rintro rfl
      exact hi hb
    rw [Function.update_of_ne hib, Function.update_of_ne hia]
  · show Function.update (Function.update p.1 a (some 0)) b (some 1) a = some 0
    simp [hab]
  · show Function.update (Function.update p.1 a (some 0)) b (some 1) b = some 1
    simp

/-- The set of finite partial functions taking the value `0` at some point of `A` and the value `1` at another
point of `A`. -/
private def dA (A : Set ℕ) : Set (FnPoset ℕ (Fin 2)) :=
  {p | ∃ a ∈ A, ∃ b ∈ A, p.1 a = some 0 ∧ p.1 b = some 1}

/-- The set of finite partial functions defined at a given point of `ω`. -/
private def dN (n : ℕ) : Set (FnPoset ℕ (Fin 2)) :=
  {p | p.1 n ≠ none}

private lemma dA_upper (A : Set ℕ) : IsUpperSet (dA A) := by
  rintro p q hpq ⟨a, ha, b, hb, h0, h1⟩
  have hpq' : ∀ i, p.1 i ≠ none → q.1 i = p.1 i := hpq
  exact ⟨a, ha, b, hb, (hpq' a (by rw [h0]; simp)).trans h0, (hpq' b (by rw [h1]; simp)).trans h1⟩

private lemma dA_cofinal (A : Set ℕ) (hA : A.Infinite) : IsCofinal (dA A) := by
  intro p
  obtain ⟨N, hN⟩ := p.2.bddAbove
  obtain ⟨a, haA, hNa⟩ := hA.exists_gt N
  obtain ⟨b, hbA, hab⟩ := hA.exists_gt a
  have ha : p.1 a = none := by
    by_contra h
    have := hN (show a ∈ {i | (p.1 i).isSome} from Option.isSome_iff_ne_none.mpr h)
    omega
  have hb : p.1 b = none := by
    by_contra h
    have := hN (show b ∈ {i | (p.1 i).isSome} from Option.isSome_iff_ne_none.mpr h)
    omega
  obtain ⟨q, hpq, h0, h1⟩ := ext_two p a b hab.ne ha hb
  exact ⟨q, ⟨a, haA, b, hbA, h0, h1⟩, hpq⟩

private lemma dN_upper (n : ℕ) : IsUpperSet (dN n) := by
  rintro p q hpq hp
  have hpq' : ∀ i, p.1 i ≠ none → q.1 i = p.1 i := hpq
  show q.1 n ≠ none
  rw [hpq' n hp]
  exact hp

private lemma dN_cofinal (n : ℕ) : IsCofinal (dN n) := by
  intro p
  by_cases h : p.1 n = none
  · obtain ⟨q, hpq, hq⟩ := ext_one p n h
    exact ⟨q, (show q.1 n ≠ none by rw [hq]; exact Option.some_ne_none 0), hpq⟩
  · exact ⟨p, h, le_rfl⟩

/-- Under MA, a reaping family of subsets of `ω` has cardinality at least `𝔠`. If it had fewer members, the
family of the sets `dA A` for `A ∈ R` and `dN n` for `n ∈ ω` would consist of fewer than `𝔠` dense open sets, and a
generic filter would give a two-colouring of `ω` that splits every member of `R`. -/
private lemma continuum_le_card_of_ma (hMA : MA) {R : Set (Set ℕ)} (hR : IsMonochromaticReapingFamily R) :
    Cardinal.continuum.{0} ≤ Cardinal.mk R := by
  by_contra hlt
  replace hlt := not_le.mp hlt
  let Fam : R ⊕ ℕ → Set (FnPoset ℕ (Fin 2)) := Sum.elim (fun A : R => dA A.1) dN
  have hup : ∀ x, IsUpperSet (Fam x) ∧ IsCofinal (Fam x) := by
    rintro (A | n)
    · exact ⟨dA_upper A.1, dA_cofinal A.1 (hR.1 A.1 A.2)⟩
    · exact ⟨dN_upper n, dN_cofinal n⟩
  have hcard : Cardinal.mk (Set.range Fam) < Cardinal.continuum.{0} := by
    calc Cardinal.mk (Set.range Fam) ≤ Cardinal.mk (R ⊕ ℕ) := Cardinal.mk_range_le
      _ = Cardinal.mk R + Cardinal.aleph0 := by simp [Cardinal.mk_sum]
      _ < Cardinal.continuum.{0} :=
        Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hlt Cardinal.aleph0_lt_continuum
  obtain ⟨G, hGp, hmeet⟩ := hMA (FnPoset ℕ (Fin 2)) fn_ccc_S_ma_reaping_cardinality (Set.range Fam)
    (by rintro d ⟨x, rfl⟩; exact hup x) hcard
  obtain ⟨-, hdir, -⟩ := hGp
  have hmeetA : ∀ A ∈ R, ∃ p ∈ G, ∃ a ∈ A, ∃ b ∈ A, p.1 a = some 0 ∧ p.1 b = some 1 := by
    intro A hA
    obtain ⟨p, hpG, hpA⟩ := hmeet (Fam (Sum.inl ⟨A, hA⟩)) (mem_range_self _)
    obtain ⟨a, ha, b, hb, h0, h1⟩ := hpA
    exact ⟨p, hpG, a, ha, b, hb, h0, h1⟩
  have hpoint : ∀ n, ∃ p ∈ G, p.1 n ≠ none := fun n => by
    obtain ⟨p, hpG, hpn⟩ := hmeet (Fam (Sum.inr n)) (mem_range_self _)
    exact ⟨p, hpG, hpn⟩
  choose s hsG hsn using hpoint
  have hcons : ∀ n t, t ∈ G → t.1 n ≠ none → t.1 n = (s n).1 n := by
    intro n t htG htn
    obtain ⟨r, -, htr, hsr⟩ := hdir t htG (s n) (hsG n)
    have htr' : ∀ i, t.1 i ≠ none → r.1 i = t.1 i := htr
    have hsr' : ∀ i, (s n).1 i ≠ none → r.1 i = (s n).1 i := hsr
    exact (htr' n htn).symm.trans (hsr' n (hsn n))
  let c : ℕ → Fin 2 := fun n => ((s n).1 n).getD 0
  have hc : ∀ A ∈ R, ∃ a ∈ A, ∃ b ∈ A, c a = 0 ∧ c b = 1 := by
    intro A hA
    obtain ⟨p, hpG, a, ha, b, hb, h0, h1⟩ := hmeetA A hA
    refine ⟨a, ha, b, hb, ?_, ?_⟩
    · have h' : (s a).1 a = some 0 := ((hcons a p hpG (by rw [h0]; simp)).symm).trans h0
      show ((s a).1 a).getD 0 = 0
      rw [h']
      rfl
    · have h' : (s b).1 b = some 1 := ((hcons b p hpG (by rw [h1]; simp)).symm).trans h1
      show ((s b).1 b).getD 0 = 1
      rw [h']
      rfl
  obtain ⟨y, hy, i, hm⟩ := hR.2 c
  obtain ⟨a, ha, b, hb, h0, h1⟩ := hc y hy
  rw [hm a ha] at h0
  rw [hm b hb] at h1
  exact absurd (h0.symm.trans h1) (by decide)

/-- Halbeisen 1.S.ma_reaping_cardinality. Under Martin's Axiom, every reaping family of subsets of `ω` has
cardinality `𝔠`. -/
theorem reaping_family_cardinality_of_ma (hMA : MA) (R : Set (Set ℕ))
    (hR : IsMonochromaticReapingFamily R) :
    Cardinal.mk R = Cardinal.continuum.{0} :=
  le_antisymm (card_le_continuum R) (continuum_le_card_of_ma hMA hR)

end Halbeisen

end S_ma_reaping_cardinality

section S_party_six

/-!
## Halbeisen 1.S.party_six: the party problem needs at least six guests

The unnumbered claim in the setting of Chapter 1 that the guest list of a party must have at least six
members for the following to be forced: some three guests mutually shook hands on an earlier occasion, or
some three mutually did not. A party of `m` guests is
modelled by `Finset (Fin m)`, and a handshake pattern by a total two-colouring of the pairs of guests (colour
`1` for having shaken hands, colour `0` for not), so that "three mutually" means a three-element set whose pairs
all receive one colour, which is `IsHomogeneous π 2` (Chapter 4's notion, with the infiniteness clause
irrelevant for a finite set). The statement says that no party of fewer than six guests has the property.

The book's remark on the companion question, a five-person version whose exact threshold is unknown and
conjectured to be 43 guests, is an open problem; it is not formalized here (deferred part of class
`NO_FORMAL_CONTENT`).

Proof: for `m < 6` the colouring that gives colour `1` to a pair of guests exactly when their numbers differ by
`1` modulo `5` has no monochromatic triple. Its colour classes are the edges and the non-edges of a five-cycle,
and a triangle in a five-cycle is impossible, while three pairwise non-adjacent vertices of a five-cycle do not
exist.
-/

namespace Halbeisen

/-- The handshake colouring used for the lower bound: a pair of guests has colour `1` exactly when their
numbers differ by `1` modulo `5`, in either order, and colour `0` otherwise. -/
private def pentColour {m : ℕ} (s : Finset (Fin m)) : Fin 2 :=
  if ∃ x ∈ s, ∃ y ∈ s, (x.val + 1) % 5 = y.val % 5 then 1 else 0

private lemma pair_mem_finSubsets_S_party_six {m : ℕ} (H : Finset (Fin m)) {x y : Fin m} (hx : x ∈ H) (hy : y ∈ H)
    (hxy : x ≠ y) : ({x, y} : Finset (Fin m)) ∈ finSubsets (H : Set (Fin m)) 2 := by
  rw [mem_finSubsets_coe]
  simp [Finset.mem_powersetCard, Finset.insert_subset_iff, Finset.card_pair hxy, hx, hy]

/-- No three guests (with fewer than six guests in total) are monochromatic for `pentColour`. -/
private lemma pentColour_no_mono {m : ℕ} (hm : m < 6) (H : Finset (Fin m)) (hH : H.card = 3) :
    ¬ IsHomogeneous pentColour 2 (H : Set (Fin m)) := by
  rintro ⟨c, hc⟩
  obtain ⟨a, b, d, hab, had, hbd, rfl⟩ := Finset.card_eq_three.mp hH
  have h1 := hc _ (pair_mem_finSubsets_S_party_six _ (by simp) (by simp) hab)
  have h2 := hc _ (pair_mem_finSubsets_S_party_six _ (by simp) (by simp) had)
  have h3 := hc _ (pair_mem_finSubsets_S_party_six _ (by simp) (by simp) hbd)
  have ha : a.val < 5 := by have := a.isLt; omega
  have hb : b.val < 5 := by have := b.isLt; omega
  have hd : d.val < 5 := by have := d.isLt; omega
  have hab' : a.val ≠ b.val := fun h => hab (Fin.ext h)
  have had' : a.val ≠ d.val := fun h => had (Fin.ext h)
  have hbd' : b.val ≠ d.val := fun h => hbd (Fin.ext h)
  unfold pentColour at h1 h2 h3
  simp only [Finset.mem_insert, Finset.mem_singleton, or_and_right, exists_or, exists_eq_left] at h1 h2 h3
  split_ifs at h1 h2 h3 <;> simp_all <;> omega

/-- Halbeisen 1.S.party_six. For every party of fewer than six guests there is a two-colouring of the pairs of
guests with no three guests whose pairs all share one colour; so at least six guests must be invited. -/
theorem party_size_at_least_six :
    ∀ m : ℕ, m < 6 → ¬ ∀ π : Finset (Fin m) → Fin 2,
      ∃ H : Finset (Fin m), H.card = 3 ∧ IsHomogeneous π 2 (H : Set (Fin m)) := by
  intro m hm h
  obtain ⟨H, hH, hhom⟩ := h pentColour
  exact pentColour_no_mono hm H hH hhom

end Halbeisen

end S_party_six

section S_plane_rationals_colouring

/-!
## Halbeisen 1.S.plane_rationals_colouring: a colouring of the plane without monochromatic copies of the rationals

The item asserts, as an example of an anti-Ramsey phenomenon, that the Euclidean plane admits a colouring
with countably many colours in which two distinct points of any copy of the rationals receive different
colours. The book gives no proof and points to a related result in its Chapter 4, so the claim is
formalized as a cited proposition, `Halbeisen.Cited.plane_rationals_colouring`, and not as a theorem.
Colours are taken to be natural numbers, which is equivalent to countably many colours. Copies of the
rationals are the glossary's `IsCopyOfRationals`, the images of the rational points of the horizontal
axis under isometries of the plane.

Nothing in the item is deferred.
-/

namespace Halbeisen

/-- Halbeisen 1.S.plane_rationals_colouring (cited, not proved in the book). There is a colouring of the
Euclidean plane with countably many colours (natural numbers here) such that any two distinct points of a
copy of the rationals receive different colours. -/
def Cited.plane_rationals_colouring : Prop :=
  ∃ c : EuclideanSpace ℝ (Fin 2) → ℕ, ∀ A : Set (EuclideanSpace ℝ (Fin 2)), IsCopyOfRationals A →
    ∀ x ∈ A, ∀ y ∈ A, x ≠ y → c x ≠ c y

end Halbeisen

end S_plane_rationals_colouring

section S_hom_uncountable

/-!
## Halbeisen 1.S.hom_uncountable: the homogeneous number is uncountable

The item records that the homogeneous number `𝔥𝔬𝔪`, the least cardinality of a family of infinite subsets of
the naturals that contains an infinite homogeneous set for every two-colouring of the pairs, is uncountable. The
statement is about the glossary's named object `Halbeisen.homogeneityNumber` (Chapter 9), and uncountable means
strictly above `Cardinal.aleph0`. The glossary definition already requires the members of the family to be infinite
and each homogeneous set to be a member, so the infiniteness clause the book attaches to "homogeneous" is carried
by the object itself and no extra hypothesis is added.

The item also asserts an independence result: that the axioms of set theory (ZFC) do not settle
whether `𝔥𝔬𝔪` equals `𝔠`, with a pointer to Chapter 18. That is an independence claim about models
and provability, so it is not formalized here (deferred, class `DEFERRED_META`). The item's
comparison with the reaping number is an analogy and carries no claim of its own.

The book leaves the proof to the reader. The argument formalized here has two parts. First, the family of all
infinite subsets of the naturals has the homogeneity property, by Ramsey's theorem for pairs, which is proved
below by a recursive selection of infinite sets; so the family in the definition is nonempty and the least
cardinality is attained. Second, a family that is countable cannot have the property: enumerate it, and build a
two-colouring of pairs step by step, so that the pairs chosen for the `n`-th member are fresh and receive both
colours. Every member of the enumeration then fails to be homogeneous.
-/

namespace Halbeisen

/-- Two distinct two-element sets inside an infinite set `T`, avoiding a given finite family `S`. Take three
points of `T` outside the finitely many points that occur in `S`; the pairs they form are not in `S`. -/
private theorem exists_pairs_avoiding {T : Set ℕ} (hT : T.Infinite) (S : Finset (Finset ℕ)) :
    ∃ p q : Finset ℕ, p ≠ q ∧ (p : Set ℕ) ⊆ T ∧ (q : Set ℕ) ⊆ T ∧ p.card = 2 ∧ q.card = 2 ∧
      p ∉ S ∧ q ∉ S := by
  classical
  set U : Finset ℕ := S.biUnion id with hU
  obtain ⟨t, ht, htc⟩ := (hT.sdiff U.finite_toSet).exists_subset_card_eq 3
  obtain ⟨x, y, z, hxy, hxz, hyz, rfl⟩ := Finset.card_eq_three.1 htc
  have hx : x ∈ T \ (U : Set ℕ) := ht (by simp)
  have hy : y ∈ T \ (U : Set ℕ) := ht (by simp)
  have hz : z ∈ T \ (U : Set ℕ) := ht (by simp)
  have hnot : ∀ s ∈ S, ∀ w ∈ s, w ∈ (U : Set ℕ) := fun s hs w hw =>
    Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨s, hs, hw⟩)
  refine ⟨{x, y}, {x, z}, ?_, ?_, ?_, Finset.card_pair hxy, Finset.card_pair hxz, ?_, ?_⟩
  · intro h
    have hy' : y ∈ ({x, z} : Finset ℕ) := by rw [← h]; simp
    simp only [Finset.mem_insert, Finset.mem_singleton] at hy'
    rcases hy' with h1 | h1
    · exact hxy h1.symm
    · exact hyz h1
  · intro w hw
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff, Set.mem_singleton_iff] at hw
    rcases hw with h | h
    · rw [h]; exact hx.1
    · rw [h]; exact hy.1
  · intro w hw
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff, Set.mem_singleton_iff] at hw
    rcases hw with h | h
    · rw [h]; exact hx.1
    · rw [h]; exact hz.1
  · intro hp
    exact hx.2 (hnot _ hp x (by simp))
  · intro hq
    exact hx.2 (hnot _ hq x (by simp))

/-- One selection step for Ramsey's theorem for pairs: from an infinite set `A` pick a point `a` of `A` and
an infinite subset `B` of `A` not containing `a`, such that all pairs `{a, b}` with `b ∈ B` have one colour. -/
private theorem ramsey_step_S_hom_uncountable (c : Finset ℕ → Fin 2) :
    ∀ A : Set ℕ, ∃ a : ℕ, ∃ i : Fin 2, ∃ B : Set ℕ, A.Infinite →
      (a ∈ A ∧ B ⊆ A ∧ B.Infinite ∧ a ∉ B ∧ ∀ b ∈ B, c {a, b} = i) := by
  intro A
  by_cases hA : A.Infinite
  · obtain ⟨a, ha⟩ := hA.nonempty
    have hR : (A \ {a}).Infinite := hA.sdiff (Set.finite_singleton a)
    have hsplit : ((A \ {a}) ∩ {b | c {a, b} = 0}).Infinite ∨
        ((A \ {a}) ∩ {b | c {a, b} = 1}).Infinite := by
      by_contra hcon
      rw [not_or, Set.not_infinite, Set.not_infinite] at hcon
      refine hR ((hcon.1.union hcon.2).subset ?_)
      intro b hb
      rw [Set.mem_union]
      have hk : ∀ k : Fin 2, k = 0 ∨ k = 1 := by decide
      rcases hk (c {a, b}) with h | h
      · exact Or.inl ⟨hb, h⟩
      · exact Or.inr ⟨hb, h⟩
    rcases hsplit with h0 | h1
    · exact ⟨a, 0, (A \ {a}) ∩ {b | c {a, b} = 0}, fun _ =>
        ⟨ha, fun b hb => hb.1.1, h0, fun hm => hm.1.2 (Set.mem_singleton a), fun b hb => hb.2⟩⟩
    · exact ⟨a, 1, (A \ {a}) ∩ {b | c {a, b} = 1}, fun _ =>
        ⟨ha, fun b hb => hb.1.1, h1, fun hm => hm.1.2 (Set.mem_singleton a), fun b hb => hb.2⟩⟩
  · exact ⟨0, 0, ∅, fun h => absurd h hA⟩

/-- The recursion producing the sets of Ramsey's construction: start from `ℕ` and repeatedly apply `B`. -/
private def ramseySeq (B : Set ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => Set.univ
  | n + 1 => B (ramseySeq B n)

/-- Ramsey's theorem for pairs over `ℕ`: every two-colouring of the pairs has an infinite homogeneous set. -/
private theorem ramsey_pairs_S_hom_uncountable (π : Finset ℕ → Fin 2) : ∃ H : Set ℕ, H.Infinite ∧ IsHomogeneous π 2 H := by
  classical
  choose a i B hstep using ramsey_step_S_hom_uncountable π
  have hAinf : ∀ n, (ramseySeq B n).Infinite := by
    intro n
    induction n with
    | zero => exact Set.infinite_univ
    | succ n ih =>
      show (B (ramseySeq B n)).Infinite
      exact (hstep _ ih).2.2.1
  have hsub : ∀ n, ramseySeq B (n + 1) ⊆ ramseySeq B n := fun n => (hstep _ (hAinf n)).2.1
  have hanti : Antitone (ramseySeq B) := antitone_nat_of_succ_le (fun n => hsub n)
  have ham : ∀ n, a (ramseySeq B n) ∈ ramseySeq B n := fun n => (hstep _ (hAinf n)).1
  have hanot : ∀ n, a (ramseySeq B n) ∉ ramseySeq B (n + 1) := fun n => (hstep _ (hAinf n)).2.2.2.1
  have hcol : ∀ n, ∀ b ∈ ramseySeq B (n + 1), π {a (ramseySeq B n), b} = i (ramseySeq B n) :=
    fun n => (hstep _ (hAinf n)).2.2.2.2
  have hdist : ∀ n m, n < m → a (ramseySeq B n) ≠ a (ramseySeq B m) := by
    intro n m hlt heq
    have hm : a (ramseySeq B m) ∈ ramseySeq B (n + 1) := hanti (Nat.succ_le_of_lt hlt) (ham m)
    rw [← heq] at hm
    exact hanot n hm
  have hinj : Function.Injective (fun n => a (ramseySeq B n)) := by
    intro n m h
    rcases lt_trichotomy n m with hl | he | hg
    · exact absurd h (hdist n m hl)
    · exact he
    · exact absurd h.symm (hdist m n hg)
  obtain ⟨j, hj⟩ := Finite.exists_infinite_fiber (fun n => i (ramseySeq B n))
  have hN : ((fun n => i (ramseySeq B n)) ⁻¹' {j} : Set ℕ).Infinite := Set.infinite_coe_iff.1 hj
  refine ⟨(fun n => a (ramseySeq B n)) '' ((fun n => i (ramseySeq B n)) ⁻¹' {j}),
    (Set.infinite_image_iff hinj.injOn).2 hN, ?_⟩
  unfold IsHomogeneous IsMonochromatic
  refine ⟨j, ?_⟩
  intro x hx
  obtain ⟨hxH, hxc⟩ := hx
  obtain ⟨u, v, huv, rfl⟩ := Finset.card_eq_two.1 hxc
  have hu := hxH (show u ∈ ({u, v} : Finset ℕ) by simp)
  have hv := hxH (show v ∈ ({u, v} : Finset ℕ) by simp)
  obtain ⟨n, hn, rfl⟩ := hu
  obtain ⟨m, hm, rfl⟩ := hv
  have hn' : i (ramseySeq B n) = j := hn
  have hm' : i (ramseySeq B m) = j := hm
  rcases lt_trichotomy n m with hl | rfl | hl
  · rw [hcol n (a (ramseySeq B m)) (hanti (Nat.succ_le_of_lt hl) (ham m)), hn']
  · exact absurd rfl huv
  · rw [Finset.pair_comm, hcol m (a (ramseySeq B n)) (hanti (Nat.succ_le_of_lt hl) (ham n)), hm']

/-- The stages of the diagonal construction: the finite set of pairs fixed before stage `n`. -/
private def diagStages (p q : ℕ → Finset (Finset ℕ) → Finset ℕ) : ℕ → Finset (Finset ℕ)
  | 0 => ∅
  | n + 1 => insert (p n (diagStages p q n)) (insert (q n (diagStages p q n)) (diagStages p q n))

private theorem diagStages_succ_subset (p q : ℕ → Finset (Finset ℕ) → Finset ℕ) (n : ℕ) :
    diagStages p q n ⊆ diagStages p q (n + 1) :=
  (Finset.subset_insert _ _).trans (Finset.subset_insert _ _)

/-- Diagonal construction: for any sequence of infinite sets, some two-colouring of the pairs has no
homogeneous member of the sequence. -/
private theorem diagonal_colouring (f : ℕ → Set ℕ) (hf : ∀ n, (f n).Infinite) :
    ∃ π : Finset ℕ → Fin 2, ∀ n, ¬ IsHomogeneous π 2 (f n) := by
  classical
  choose p q hpq using fun (n : ℕ) (S : Finset (Finset ℕ)) => exists_pairs_avoiding (hf n) S
  have hmono : Monotone (diagStages p q) :=
    monotone_nat_of_le_succ (fun n => diagStages_succ_subset p q n)
  have hp_mem : ∀ n, p n (diagStages p q n) ∈ diagStages p q (n + 1) :=
    fun n => Finset.mem_insert_self _ _
  have hq_mem : ∀ n, q n (diagStages p q n) ∈ diagStages p q (n + 1) :=
    fun n => Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
  have hne : ∀ n, p n (diagStages p q n) ≠ q n (diagStages p q n) := fun n => (hpq n _).1
  have hpT : ∀ n, (p n (diagStages p q n) : Set ℕ) ⊆ f n := fun n => (hpq n _).2.1
  have hqT : ∀ n, (q n (diagStages p q n) : Set ℕ) ⊆ f n := fun n => (hpq n _).2.2.1
  have hpc : ∀ n, (p n (diagStages p q n)).card = 2 := fun n => (hpq n _).2.2.2.1
  have hqc : ∀ n, (q n (diagStages p q n)).card = 2 := fun n => (hpq n _).2.2.2.2.1
  have hpS : ∀ n, p n (diagStages p q n) ∉ diagStages p q n := fun n => (hpq n _).2.2.2.2.2.1
  have hqS : ∀ n, q n (diagStages p q n) ∉ diagStages p q n := fun n => (hpq n _).2.2.2.2.2.2
  have hdisj : ∀ n m, p n (diagStages p q n) ≠ q m (diagStages p q m) := by
    intro n m heq
    rcases lt_trichotomy n m with hl | rfl | hl
    · apply hqS m
      rw [← heq]
      exact hmono (Nat.succ_le_of_lt hl) (hp_mem n)
    · exact hne n heq
    · apply hpS n
      rw [heq]
      exact hmono (Nat.succ_le_of_lt hl) (hq_mem m)
  refine ⟨fun s => if ∃ m, s = q m (diagStages p q m) then 1 else 0, fun n hhom => ?_⟩
  obtain ⟨c, hc⟩ := hhom
  have h1 : p n (diagStages p q n) ∈ finSubsets (f n) 2 := ⟨hpT n, hpc n⟩
  have h2 : q n (diagStages p q n) ∈ finSubsets (f n) 2 := ⟨hqT n, hqc n⟩
  have e1 : (if ∃ m, p n (diagStages p q n) = q m (diagStages p q m) then (1 : Fin 2) else 0) = c :=
    hc _ h1
  have e2 : (if ∃ m, q n (diagStages p q n) = q m (diagStages p q m) then (1 : Fin 2) else 0) = c :=
    hc _ h2
  have hnex : ¬ ∃ m, p n (diagStages p q n) = q m (diagStages p q m) := by
    rintro ⟨m, hm⟩
    exact hdisj n m hm
  have hex : ∃ m, q n (diagStages p q n) = q m (diagStages p q m) := ⟨n, rfl⟩
  have f1 : (if ∃ m, p n (diagStages p q n) = q m (diagStages p q m) then (1 : Fin 2) else 0) = 0 := by
    simp [hnex]
  have f2 : (if ∃ m, q n (diagStages p q n) = q m (diagStages p q m) then (1 : Fin 2) else 0) = 1 := by
    simp [hex]
  exact absurd (f1.symm.trans (e1.trans (e2.symm.trans f2))) (by decide)

/-- A countable family of infinite sets is not homogeneous for every two-colouring of pairs. -/
private theorem exists_colouring_avoiding (F : Set (Set ℕ)) (hinf : ∀ x ∈ F, x.Infinite)
    (hc : F.Countable) : ∃ π : Finset ℕ → Fin 2, ∀ x ∈ F, ¬ IsHomogeneous π 2 x := by
  rcases F.eq_empty_or_nonempty with hF | hF
  · exact ⟨fun _ => 0, fun x hx => by simp [hF] at hx⟩
  · obtain ⟨f, hf⟩ := hc.exists_eq_range hF
    have hfin : ∀ n, (f n).Infinite := fun n => hinf (f n) (by rw [hf]; exact ⟨n, rfl⟩)
    obtain ⟨π, hπ⟩ := diagonal_colouring f hfin
    refine ⟨π, fun x hx => ?_⟩
    rw [hf] at hx
    obtain ⟨n, rfl⟩ := hx
    exact hπ n

/-- Halbeisen 1.S.hom_uncountable. The homogeneous number is uncountable, that is, strictly larger than
`ℵ₀`. -/
theorem homogeneityNumber_uncountable : Cardinal.aleph0 < homogeneityNumber := by
  have hS : Set.Nonempty {κ : Cardinal.{0} | ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧
      (∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) ∧ Cardinal.mk F = κ} := by
    refine ⟨_, infSubsets (Set.univ : Set ℕ), subset_rfl, fun π => ?_, rfl⟩
    obtain ⟨H, hHinf, hH⟩ := ramsey_pairs_S_hom_uncountable π
    exact ⟨H, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hHinf⟩, hH⟩
  unfold homogeneityNumber
  obtain ⟨F, hFsub, hFhom, hFcard⟩ := csInf_mem hS
  rw [← hFcard]
  by_contra hle
  have hle' : Cardinal.mk F ≤ Cardinal.aleph0 := not_lt.1 hle
  have hcount : F.Countable := by
    have : Countable F := Cardinal.mk_le_aleph0_iff.1 hle'
    exact Set.countable_coe_iff.1 this
  obtain ⟨π, hπ⟩ := exists_colouring_avoiding F
    (fun x hx => ((mem_infSubsets_nat _ _).1 (hFsub hx)).2) hcount
  obtain ⟨x, hx, hhom⟩ := hFhom π
  exact hπ x hx hhom

end Halbeisen

end S_hom_uncountable

section S_ramsey_ultrafilter_existence

/-!
## Halbeisen 1.S.ramsey_ultrafilter_existence: Ramsey ultrafilters under the Continuum Hypothesis

This item states that Ramsey ultrafilters exist under the Continuum Hypothesis. The Lean statement assumes
`Halbeisen.CH` (the form `ℵ₁ = 𝔠`) and concludes that some ultrafilter on `ℕ` is a Ramsey ultrafilter in the
general sense of Chapter 1, `Halbeisen.IsRamseyUltrafilterGeneral`: it is free, and for every number `n` and every
finite colouring of the `n`-element subsets of `ℕ` some member of the ultrafilter is homogeneous. The
Chapter 11 notion, which uses two colours of pairs, is related to it by the glossary bridge
`Halbeisen.isRamseyUltrafilter_of_general`; the item sits in Chapter 1 and so uses the general notion.

The second clause of the item, that the axioms of Set Theory alone do not prove the existence of Ramsey
ultrafilters, is a statement about provability (an independence result), so it is not formalized here.

The proof follows the usual construction under the Continuum Hypothesis. First, Ramsey's theorem for infinite
sets is proved for `n`-element subsets and finitely many colours by a diagonal argument on `n`. Under the
Continuum Hypothesis the colourings can be listed along the ordinals below `ω₁`. Going along this list, each
task picks an infinite homogeneous subset of the set chosen so far. At limit stages, a countable chain of
infinite sets, decreasing modulo finite sets, is replaced by an infinite pseudo-intersection, which exists by
a diagonal argument. The sets so obtained, with the cofinite sets, have the finite intersection property, and
any ultrafilter extending their filter is a free ultrafilter containing a homogeneous set for every task. The
item only points to the Chapter 11 argument, so nothing else is stated.
-/

namespace Halbeisen

open Set

/-- The successor step of Ramsey's theorem for infinite sets: a diagonal construction. -/
private lemma ramsey_nat_succ (r n : ℕ)
    (ih : ∀ (A : Set ℕ), A.Infinite → ∀ π : Finset ℕ → Fin r, ∃ H ⊆ A, H.Infinite ∧ IsHomogeneous π n H)
    (A : Set ℕ) (hA : A.Infinite) (π : Finset ℕ → Fin r) :
    ∃ H ⊆ A, H.Infinite ∧ IsHomogeneous π (n + 1) H := by
  have hstep : ∀ B : Set ℕ, ∃ C : Set ℕ, ∃ c : Fin r, B.Infinite →
      C ⊆ B ∧ C.Infinite ∧ sInf B ∉ C ∧
        ∀ s : Finset ℕ, (s : Set ℕ) ⊆ C → s.card = n → π (insert (sInf B) s) = c := by
    intro B
    by_cases hB : B.Infinite
    · have hB' : (B \ {sInf B}).Infinite := hB.sdiff (Set.finite_singleton _)
      obtain ⟨H, hHB, hHinf, c, hc⟩ := ih (B \ {sInf B}) hB' (fun s => π (insert (sInf B) s))
      refine ⟨H, c, fun _ => ⟨fun x hx => (hHB hx).1, hHinf, fun h => (hHB h).2 rfl, ?_⟩⟩
      intro s hs hcard
      exact hc s ⟨hs, hcard⟩
    · exact ⟨B, π ∅, fun h => absurd h hB⟩
  choose C c hC using hstep
  let seq : ℕ → Set ℕ := fun k => Nat.rec (motive := fun _ => Set ℕ) A (fun _ B => C B) k
  have hseq_succ : ∀ k, seq (k + 1) = C (seq k) := fun k => rfl
  have hseq_inf : ∀ k, (seq k).Infinite := by
    intro k
    induction k with
    | zero => exact hA
    | succ k ihk => rw [hseq_succ]; exact (hC (seq k) ihk).2.1
  have hseq_sub : ∀ k, seq (k + 1) ⊆ seq k := fun k => by
    rw [hseq_succ]; exact (hC (seq k) (hseq_inf k)).1
  have hseq_nin : ∀ k, sInf (seq k) ∉ seq (k + 1) := fun k => by
    rw [hseq_succ]; exact (hC (seq k) (hseq_inf k)).2.2.1
  have hanti : Antitone seq := antitone_nat_of_succ_le (fun k => hseq_sub k)
  have hmem : ∀ k, sInf (seq k) ∈ seq k := fun k => Nat.sInf_mem (hseq_inf k).nonempty
  have hlt : ∀ k, sInf (seq k) < sInf (seq (k + 1)) := by
    intro k
    have h1 : sInf (seq k) ≤ sInf (seq (k + 1)) := Nat.sInf_le (hanti (Nat.le_succ k) (hmem (k + 1)))
    refine lt_of_le_of_ne h1 ?_
    intro heq
    exact hseq_nin k (by rw [heq]; exact hmem (k + 1))
  have hstrict : StrictMono (fun k => sInf (seq k)) := strictMono_nat_of_lt_succ hlt
  obtain ⟨c0, hc0⟩ := Finite.exists_infinite_fiber (fun k => c (seq k))
  have hKinf : ((fun k => c (seq k)) ⁻¹' {c0}).Infinite := Set.infinite_coe_iff.1 hc0
  refine ⟨(fun k => sInf (seq k)) '' ((fun k => c (seq k)) ⁻¹' {c0}), ?_, ?_, ?_⟩
  · rintro _ ⟨k, -, rfl⟩
    exact hanti (Nat.zero_le k) (hmem k)
  · exact (Set.infinite_image_iff hstrict.injective.injOn).2 hKinf
  refine ⟨c0, fun x hx => ?_⟩
  obtain ⟨hxH, hxc⟩ : (x : Set ℕ) ⊆ (fun k => sInf (seq k)) '' ((fun k => c (seq k)) ⁻¹' {c0}) ∧
      x.card = n + 1 := hx
  have hxne : x.Nonempty := by
    rw [← Finset.card_pos, hxc]
    omega
  obtain ⟨m, hmx, hmin⟩ : ∃ m ∈ x, ∀ y ∈ x, m ≤ y :=
    ⟨x.min' hxne, Finset.min'_mem _ _, fun y hy => Finset.min'_le _ _ hy⟩
  obtain ⟨k, hkK, hkm⟩ := hxH (Finset.mem_coe.2 hmx)
  have hkm' : sInf (seq k) = m := hkm
  have hkc : c (seq k) = c0 := Set.mem_singleton_iff.1 hkK
  have hs_card : (x.erase m).card = n := by
    rw [Finset.card_erase_of_mem hmx, hxc]
    rfl
  have hs_sub : ((x.erase m : Finset ℕ) : Set ℕ) ⊆ seq (k + 1) := by
    intro y hy
    have hyx : y ∈ x := Finset.mem_of_mem_erase (Finset.mem_coe.1 hy)
    have hyne : y ≠ m := Finset.ne_of_mem_erase (Finset.mem_coe.1 hy)
    obtain ⟨j, hjK, hjy⟩ := hxH (Finset.mem_coe.2 hyx)
    have hjy' : sInf (seq j) = y := hjy
    have h1 : sInf (seq k) < sInf (seq j) := by
      rw [hkm', hjy']
      exact lt_of_le_of_ne (hmin y hyx) (Ne.symm hyne)
    have hkj : k < j := hstrict.lt_iff_lt.1 h1
    have h2 := hanti (Nat.succ_le_of_lt hkj) (hmem j)
    rw [hjy'] at h2
    exact h2
  have key := (hC (seq k) (hseq_inf k)).2.2.2 (x.erase m) hs_sub hs_card
  have hxeq : insert m (x.erase m) = x := Finset.insert_erase hmx
  calc π x = π (insert m (x.erase m)) := by rw [hxeq]
    _ = π (insert (sInf (seq k)) (x.erase m)) := by rw [hkm']
    _ = c (seq k) := key
    _ = c0 := hkc

/-! ### Almost inclusion and countable chains -/

/-- Almost inclusion of sets of natural numbers: the difference is finite. -/
private def aSub (x y : Set ℕ) : Prop := (x \ y).Finite

private lemma aSub_trans {x y z : Set ℕ} (h1 : aSub x y) (h2 : aSub y z) : aSub x z := by
  unfold aSub at *
  refine Set.Finite.subset (Set.Finite.union h1 h2) ?_
  intro a ha
  by_cases hay : a ∈ y
  · exact Or.inr ⟨hay, ha.2⟩
  · exact Or.inl ⟨ha.1, hay⟩

private lemma aSub_of_subset {x y : Set ℕ} (h : x ⊆ y) : aSub x y := by
  unfold aSub
  rw [Set.sdiff_eq_empty.2 h]
  exact Set.finite_empty

/-- Finite subfamilies of a chain of infinite sets (under almost inclusion) have an almost-included
infinite member below their intersection. -/
private lemma exists_aSub_inter {R : Set (Set ℕ)} (hinf : ∀ x ∈ R, x.Infinite)
    (hchain : ∀ x ∈ R, ∀ y ∈ R, aSub x y ∨ aSub y x) (G : Finset (Set ℕ)) :
    (G : Set (Set ℕ)) ⊆ R → ∃ z : Set ℕ, (z = univ ∨ z ∈ R) ∧ z.Infinite ∧ aSub z (⋂ x ∈ G, x) := by
  induction G using Finset.induction_on with
  | empty =>
    intro _
    exact ⟨univ, Or.inl rfl, Set.infinite_univ, by unfold aSub; simp⟩
  | @insert a G haG ih =>
    intro hG
    have hG' : (G : Set (Set ℕ)) ⊆ R := fun x hx => hG (by simp [hx])
    obtain ⟨z, hz, hzi, hzG⟩ := ih hG'
    have ha : a ∈ R := hG (by simp)
    have hainf : a.Infinite := hinf a ha
    rw [Finset.set_biInter_insert]
    rcases hz with rfl | hzR
    · refine ⟨a, Or.inr ha, hainf, ?_⟩
      unfold aSub at *
      refine Set.Finite.subset hzG ?_
      intro n hn
      exact ⟨mem_univ _, fun hI => hn.2 ⟨hn.1, hI⟩⟩
    · rcases hchain a ha z hzR with h | h
      · refine ⟨a, Or.inr ha, hainf, ?_⟩
        unfold aSub at *
        refine Set.Finite.subset (Set.Finite.union h hzG) ?_
        intro n hn
        by_cases hnz : n ∈ z
        · exact Or.inr ⟨hnz, fun hI => hn.2 ⟨hn.1, hI⟩⟩
        · exact Or.inl ⟨hn.1, hnz⟩
      · refine ⟨z, Or.inr hzR, hzi, ?_⟩
        unfold aSub at *
        refine Set.Finite.subset (Set.Finite.union h hzG) ?_
        intro n hn
        by_cases hna : n ∈ a
        · exact Or.inr ⟨hn.1, fun hI => hn.2 ⟨hna, hI⟩⟩
        · exact Or.inl ⟨hn.1, hna⟩

/-- A finite intersection of members of a chain of infinite sets is infinite. -/
private lemma inter_infinite {R : Set (Set ℕ)} (hinf : ∀ x ∈ R, x.Infinite)
    (hchain : ∀ x ∈ R, ∀ y ∈ R, aSub x y ∨ aSub y x) (G : Finset (Set ℕ))
    (hG : (G : Set (Set ℕ)) ⊆ R) : (⋂ x ∈ G, x).Infinite := by
  obtain ⟨z, -, hzi, hzG⟩ := exists_aSub_inter hinf hchain G hG
  by_contra hfin
  have hIf : (⋂ x ∈ G, x).Finite := Set.not_infinite.1 hfin
  apply hzi
  refine Set.Finite.subset (Set.Finite.union hzG hIf) ?_
  intro n hn
  by_cases h : n ∈ ⋂ x ∈ G, x
  · exact Or.inr h
  · exact Or.inl ⟨hn, h⟩

/-- A countable chain of infinite sets (under almost inclusion) has an infinite pseudo-intersection. -/
private lemma exists_pseudo_of_countable {R : Set (Set ℕ)} (hC : R.Countable)
    (hinf : ∀ x ∈ R, x.Infinite) (hchain : ∀ x ∈ R, ∀ y ∈ R, aSub x y ∨ aSub y x) :
    ∃ y : Set ℕ, y.Infinite ∧ ∀ x ∈ R, aSub y x := by
  rcases R.eq_empty_or_nonempty with hR | hR
  · exact ⟨univ, Set.infinite_univ, by simp [hR]⟩
  obtain ⟨f, hf⟩ := hC.exists_eq_range hR
  have hmemR : ∀ i, f i ∈ R := fun i => by rw [hf]; exact ⟨i, rfl⟩
  have hDinf : ∀ k, (⋂ x ∈ (Finset.range (k + 1)).image f, x).Infinite := by
    intro k
    apply inter_infinite hinf hchain
    intro x hx
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
    exact hmemR i
  choose e heD hek using fun k => (hDinf k).exists_gt k
  refine ⟨Set.range e, Set.infinite_of_not_bddAbove ?_, ?_⟩
  · rintro ⟨M, hM⟩
    have h1 : e (M + 1) ≤ M := hM (Set.mem_range_self (M + 1))
    have h2 := hek (M + 1)
    omega
  · rw [hf]
    rintro _ ⟨i, rfl⟩
    apply Set.Finite.subset ((Set.finite_Iio i).image e)
    rintro z ⟨⟨k, rfl⟩, hzf⟩
    by_cases hki : i ≤ k
    · exfalso
      apply hzf
      have hmem : f i ∈ (Finset.range (k + 1)).image f :=
        Finset.mem_image.2 ⟨i, Finset.mem_range.2 (by omega), rfl⟩
      exact Set.mem_iInter₂.1 (heD k) (f i) hmem
    · exact ⟨k, Set.mem_Iio.2 (by omega), rfl⟩

/-- Ramsey's theorem for infinite sets, with `n`-element subsets and finitely many colours. -/
private lemma ramsey_nat (r n : ℕ) : ∀ (A : Set ℕ), A.Infinite → ∀ π : Finset ℕ → Fin r,
    ∃ H ⊆ A, H.Infinite ∧ IsHomogeneous π n H := by
  induction n with
  | zero =>
    intro A hA π
    refine ⟨A, subset_refl A, hA, π ∅, fun x hx => ?_⟩
    rw [Finset.card_eq_zero.1 hx.2]
  | succ n ih => exact fun A hA π => ramsey_nat_succ r n ih A hA π

/-! ### The enumeration under CH -/

/-- The ordinal `ω₁`, the length of the recursion under the continuum hypothesis. -/
private noncomputable abbrev omegaOne_S_ramsey_ultrafilter_existence : Ordinal.{0} := (Cardinal.aleph.{0} 1).ord

private lemma countable_Iio_of_lt_S_ramsey_ultrafilter_existence {α : Ordinal.{0}} (h : α < omegaOne_S_ramsey_ultrafilter_existence) : (Set.Iio α).Countable := by
  have hα : α.card ≤ Cardinal.aleph0 := by
    have h1 : α.card < Cardinal.aleph.{0} 1 := Cardinal.lt_ord.1 h
    rw [← Cardinal.succ_aleph0] at h1
    exact Order.lt_succ_iff.1 h1
  have h2 : Cardinal.mk (Set.Iio α) ≤ Cardinal.aleph0 := by
    rw [Ordinal.cardinalMk_Iio]
    calc Cardinal.lift.{1} α.card ≤ Cardinal.lift.{1} Cardinal.aleph0 := Cardinal.lift_le.2 hα
      _ = Cardinal.aleph0 := Cardinal.lift_aleph0
  exact Cardinal.le_aleph0_iff_set_countable.1 h2

/-- A task of the recursion: a number `n`, a number `r`, and a colouring of the `n`-element sets with `r`
colours. -/
private abbrev Task := Σ p : ℕ × ℕ, (Finset ℕ → Fin p.2)

open Classical in
/-- A chosen infinite homogeneous subset of `S` for the task `t`, when `S` is infinite. -/
private noncomputable def homogSel_S_ramsey_ultrafilter_existence (S : Set ℕ) (t : Task) : Set ℕ :=
  if h : S.Infinite then Classical.choose (ramsey_nat t.1.2 t.1.1 S h t.2) else S

private lemma homogSel_spec_S_ramsey_ultrafilter_existence {S : Set ℕ} (hS : S.Infinite) (t : Task) :
    homogSel_S_ramsey_ultrafilter_existence S t ⊆ S ∧ (homogSel_S_ramsey_ultrafilter_existence S t).Infinite ∧ IsHomogeneous t.2 t.1.1 (homogSel_S_ramsey_ultrafilter_existence S t) := by
  unfold homogSel_S_ramsey_ultrafilter_existence
  simp only [hS, ↓reduceDIte]
  exact Classical.choose_spec (ramsey_nat t.1.2 t.1.1 S hS t.2)

open Classical in
/-- A chosen infinite pseudo-intersection of a family, when one exists. -/
private noncomputable def pseudoSel_S_ramsey_ultrafilter_existence (F : Set (Set ℕ)) : Set ℕ :=
  if h : ∃ y : Set ℕ, y.Infinite ∧ ∀ x ∈ F, aSub y x then Classical.choose h else univ

private lemma pseudoSel_spec_S_ramsey_ultrafilter_existence {F : Set (Set ℕ)} (h : ∃ y : Set ℕ, y.Infinite ∧ ∀ x ∈ F, aSub y x) :
    (pseudoSel_S_ramsey_ultrafilter_existence F).Infinite ∧ ∀ x ∈ F, aSub (pseudoSel_S_ramsey_ultrafilter_existence F) x := by
  unfold pseudoSel_S_ramsey_ultrafilter_existence
  simp only [h, ↓reduceDIte]
  exact Classical.choose_spec h

open Classical in
/-- One step of the recursion: at a successor `succ β`, a homogeneous subset of the set at `β` for the task
`τ β`; otherwise a pseudo-intersection of the sets at the smaller ordinals. -/
private noncomputable def seqStep_S_ramsey_ultrafilter_existence (τ : Ordinal.{0} → Task) (α : Ordinal.{0})
    (prev : (γ : Ordinal.{0}) → γ < α → Set ℕ) : Set ℕ :=
  if h : ∃ β, Order.succ β = α then
    homogSel_S_ramsey_ultrafilter_existence (prev (Classical.choose h) ((Order.lt_succ (Classical.choose h)).trans_eq (Classical.choose_spec h)))
      (τ (Classical.choose h))
  else pseudoSel_S_ramsey_ultrafilter_existence (Set.range fun γ : Set.Iio α => prev γ.1 γ.2)

private noncomputable def seqG_S_ramsey_ultrafilter_existence (τ : Ordinal.{0} → Task) (α : Ordinal.{0}) : Set ℕ :=
  WellFounded.fix (wellFounded_lt) (seqStep_S_ramsey_ultrafilter_existence τ) α

private lemma seqG_eq_S_ramsey_ultrafilter_existence (τ : Ordinal.{0} → Task) (α : Ordinal.{0}) :
    seqG_S_ramsey_ultrafilter_existence τ α = seqStep_S_ramsey_ultrafilter_existence τ α (fun γ _ => seqG_S_ramsey_ultrafilter_existence τ γ) := by
  unfold seqG_S_ramsey_ultrafilter_existence
  exact WellFounded.fix_eq _ _ _

private lemma succ_injective_ord_S_ramsey_ultrafilter_existence {a b : Ordinal.{0}} (h : Order.succ a = Order.succ b) : a = b := by
  rcases lt_trichotomy a b with hab | hab | hab
  · have h1 : Order.succ a ≤ b := Order.succ_le_of_lt hab
    rw [h] at h1
    exact absurd h1 (not_le.2 (Order.lt_succ b))
  · exact hab
  · have h1 : Order.succ b ≤ a := Order.succ_le_of_lt hab
    rw [← h] at h1
    exact absurd h1 (not_le.2 (Order.lt_succ a))

private lemma seqG_succ_S_ramsey_ultrafilter_existence (τ : Ordinal.{0} → Task) (β : Ordinal.{0}) :
    seqG_S_ramsey_ultrafilter_existence τ (Order.succ β) = homogSel_S_ramsey_ultrafilter_existence (seqG_S_ramsey_ultrafilter_existence τ β) (τ β) := by
  rw [seqG_eq_S_ramsey_ultrafilter_existence]
  unfold seqStep_S_ramsey_ultrafilter_existence
  have h : ∃ γ, Order.succ γ = Order.succ β := ⟨β, rfl⟩
  simp only [h, ↓reduceDIte]
  have hc : Classical.choose h = β := succ_injective_ord_S_ramsey_ultrafilter_existence (Classical.choose_spec h)
  rw [hc]

private lemma seqG_limit_S_ramsey_ultrafilter_existence (τ : Ordinal.{0} → Task) (α : Ordinal.{0})
    (hα : ¬ ∃ β, Order.succ β = α) :
    seqG_S_ramsey_ultrafilter_existence τ α = pseudoSel_S_ramsey_ultrafilter_existence (Set.range fun γ : Set.Iio α => seqG_S_ramsey_ultrafilter_existence τ γ.1) := by
  rw [seqG_eq_S_ramsey_ultrafilter_existence]
  unfold seqStep_S_ramsey_ultrafilter_existence
  simp only [hα, ↓reduceDIte]

/-- The sets of the recursion, for ordinals below `ω₁`, form a decreasing family of infinite sets. -/
private lemma seqG_good_S_ramsey_ultrafilter_existence (τ : Ordinal.{0} → Task) :
    ∀ α : Ordinal.{0}, α < omegaOne_S_ramsey_ultrafilter_existence →
      (seqG_S_ramsey_ultrafilter_existence τ α).Infinite ∧ ∀ γ, γ ≤ α → aSub (seqG_S_ramsey_ultrafilter_existence τ α) (seqG_S_ramsey_ultrafilter_existence τ γ) := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro hα
    by_cases hs : ∃ β, Order.succ β = α
    · obtain ⟨β, rfl⟩ := hs
      have hβo : β < omegaOne_S_ramsey_ultrafilter_existence := (Order.lt_succ β).trans hα
      obtain ⟨hβinf, hβle⟩ := ih β (Order.lt_succ β) hβo
      obtain ⟨hsub, hinf, -⟩ := homogSel_spec_S_ramsey_ultrafilter_existence hβinf (τ β)
      rw [seqG_succ_S_ramsey_ultrafilter_existence]
      refine ⟨hinf, fun γ hγ => ?_⟩
      rcases lt_or_eq_of_le hγ with h | h
      · exact aSub_trans (aSub_of_subset hsub) (hβle γ (Order.lt_succ_iff.1 h))
      · subst h
        rw [seqG_succ_S_ramsey_ultrafilter_existence]
        exact aSub_of_subset (subset_refl _)
    · have hmem : ∀ x ∈ Set.range (fun γ : Set.Iio α => seqG_S_ramsey_ultrafilter_existence τ γ.1), x.Infinite := by
        rintro x ⟨⟨γ, hγ⟩, rfl⟩
        exact (ih γ hγ (hγ.trans hα)).1
      have hchain : ∀ x ∈ Set.range (fun γ : Set.Iio α => seqG_S_ramsey_ultrafilter_existence τ γ.1),
          ∀ y ∈ Set.range (fun γ : Set.Iio α => seqG_S_ramsey_ultrafilter_existence τ γ.1), aSub x y ∨ aSub y x := by
        rintro x ⟨⟨γ, hγ⟩, rfl⟩ y ⟨⟨δ, hδ⟩, rfl⟩
        rcases le_total γ δ with h | h
        · exact Or.inr ((ih δ hδ (hδ.trans hα)).2 γ h)
        · exact Or.inl ((ih γ hγ (hγ.trans hα)).2 δ h)
      have hcount : (Set.range (fun γ : Set.Iio α => seqG_S_ramsey_ultrafilter_existence τ γ.1)).Countable := by
        have : Countable (Set.Iio α) := (countable_Iio_of_lt_S_ramsey_ultrafilter_existence hα).to_subtype
        exact Set.countable_range _
      obtain ⟨y, hy⟩ := exists_pseudo_of_countable hcount hmem hchain
      obtain ⟨hinf, hsub⟩ := pseudoSel_spec_S_ramsey_ultrafilter_existence ⟨y, hy⟩
      have hα' : seqG_S_ramsey_ultrafilter_existence τ α = pseudoSel_S_ramsey_ultrafilter_existence (Set.range fun γ : Set.Iio α => seqG_S_ramsey_ultrafilter_existence τ γ.1) :=
        seqG_limit_S_ramsey_ultrafilter_existence τ α hs
      refine ⟨by rw [hα']; exact hinf, fun γ hγ => ?_⟩
      rw [hα']
      rcases lt_or_eq_of_le hγ with h | h
      · exact hsub _ ⟨⟨γ, h⟩, rfl⟩
      · rw [h, hα']
        exact aSub_of_subset (subset_refl _)

/-- The cardinality of the tasks is at most the continuum. -/
private lemma task_card_le : Cardinal.mk Task ≤ Cardinal.continuum.{0} := by
  have hinj : Function.Injective
      (fun t : Task => ((fun s => (t.2 s).val), t.1) : Task → (Finset ℕ → ℕ) × (ℕ × ℕ)) := by
    rintro ⟨⟨n, r⟩, π⟩ ⟨⟨n', r'⟩, π'⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨hf, rfl, rfl⟩ := h
    have hπ : π = π' := funext fun s => Fin.ext (congrFun hf s)
    subst hπ
    rfl
  refine (Cardinal.mk_le_of_injective hinj).trans ?_
  have hA : Cardinal.mk (Finset ℕ → ℕ) = Cardinal.continuum.{0} := by
    have h1 : Cardinal.mk (Finset ℕ → ℕ) = Cardinal.mk ℕ ^ Cardinal.mk (Finset ℕ) :=
      (Cardinal.power_def ℕ (Finset ℕ)).symm
    rw [h1]
    simp [Cardinal.aleph0_power_aleph0]
  rw [Cardinal.mk_prod, hA]
  simp

/-- Under the continuum hypothesis the tasks are enumerated by the ordinals below `ω₁`. -/
private lemma exists_enum_S_ramsey_ultrafilter_existence (hCH : CH) : ∃ τ : Ordinal.{0} → Task, ∀ t : Task, ∃ α, α < omegaOne_S_ramsey_ultrafilter_existence ∧ τ α = t := by
  have : Nonempty Task := ⟨⟨(0, 1), fun _ => 0⟩⟩
  have hT : Cardinal.mk Task ≤ Cardinal.aleph.{0} 1 := by
    rw [show Cardinal.aleph.{0} 1 = Cardinal.continuum.{0} from hCH]
    exact task_card_le
  have hI : Cardinal.mk (Set.Iio omegaOne_S_ramsey_ultrafilter_existence) = Cardinal.lift.{1} (Cardinal.aleph.{0} 1) := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord]
  have hle : Cardinal.lift.{1} (Cardinal.mk Task) ≤ Cardinal.lift.{0} (Cardinal.mk (Set.Iio omegaOne_S_ramsey_ultrafilter_existence)) := by
    rw [hI]
    simpa using Cardinal.lift_le.2 hT
  obtain ⟨g⟩ := Cardinal.lift_mk_le'.1 hle
  let f : Set.Iio omegaOne_S_ramsey_ultrafilter_existence → Task := Function.invFun g
  have hf : ∀ t, f (g t) = t := Function.leftInverse_invFun g.injective
  refine ⟨fun α => if h : α < omegaOne_S_ramsey_ultrafilter_existence then f ⟨α, h⟩ else ⟨(0, 1), fun _ => 0⟩, fun t => ?_⟩
  have hg : (g t).1 < omegaOne_S_ramsey_ultrafilter_existence := (g t).2
  refine ⟨(g t).1, hg, ?_⟩
  simp only [hg, ↓reduceDIte]
  exact hf t

/-! ### The ultrafilter -/

/-- Given the recursion over an enumeration of all tasks, the filter generated by its sets and the cofinite
sets extends to a free ultrafilter containing a homogeneous set for every task. -/
private lemma exists_ramsey_of_seq_S_ramsey_ultrafilter_existence (τ : Ordinal.{0} → Task)
    (hsurj : ∀ t : Task, ∃ α, α < omegaOne_S_ramsey_ultrafilter_existence ∧ τ α = t)
    (hgood : ∀ α : Ordinal.{0}, α < omegaOne_S_ramsey_ultrafilter_existence →
      (seqG_S_ramsey_ultrafilter_existence τ α).Infinite ∧ ∀ γ, γ ≤ α → aSub (seqG_S_ramsey_ultrafilter_existence τ α) (seqG_S_ramsey_ultrafilter_existence τ γ)) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilterGeneral U := by
  let S : Set (Set ℕ) := {x | ∃ α, α < omegaOne_S_ramsey_ultrafilter_existence ∧ x = seqG_S_ramsey_ultrafilter_existence τ α}
  have hSinf : ∀ x ∈ S, x.Infinite := by
    rintro x ⟨α, hα, rfl⟩
    exact (hgood α hα).1
  have hSchain : ∀ x ∈ S, ∀ y ∈ S, aSub x y ∨ aSub y x := by
    rintro x ⟨α, hα, rfl⟩ y ⟨β, hβ, rfl⟩
    rcases le_total α β with h | h
    · exact Or.inr ((hgood β hβ).2 α h)
    · exact Or.inl ((hgood α hα).2 β h)
  have hfin : ∀ t ⊆ S, t.Finite → (⋂₀ t).Infinite := by
    intro t ht htf
    have h := inter_infinite hSinf hSchain htf.toFinset (by simpa using ht)
    convert h using 1
    ext x
    simp
  let F : Filter ℕ := Filter.generate S ⊓ Filter.cofinite
  have hF : F.NeBot := by
    rw [Filter.inf_neBot_iff]
    intro s hs t ht
    obtain ⟨T, hTS, hTfin, hTs⟩ := Filter.mem_generate_iff.1 hs
    have hsinf : s.Infinite := Set.Infinite.mono hTs (hfin T hTS hTfin)
    have h2 := hsinf.sdiff (Filter.mem_cofinite.1 ht)
    rw [Set.sdiff_compl] at h2
    exact h2.nonempty
  have := hF
  let U : Ultrafilter ℕ := Ultrafilter.of F
  have hUF : ∀ s ∈ F, s ∈ (U : Filter ℕ) := fun s hs => Filter.le_def.1 (Ultrafilter.of_le F) s hs
  have hmemS : ∀ s ∈ S, s ∈ (U : Filter ℕ) := fun s hs =>
    hUF s (Filter.mem_inf_of_left (Filter.mem_generate_of_mem hs))
  refine ⟨U, ?_, ?_⟩
  · refine ⟨?_, ?_⟩
    · intro x hx
      by_contra hxi
      have hxf : x.Finite := Set.not_infinite.1 hxi
      have h1 : xᶜ ∈ (U : Filter ℕ) :=
        hUF _ (Filter.mem_inf_of_right (Filter.mem_cofinite.2 (by rwa [compl_compl])))
      have h3 := Filter.inter_mem hx h1
      rw [Set.inter_compl_self] at h3
      exact Set.not_nonempty_empty (Filter.nonempty_of_mem h3)
    · intro s hs
      exact hUF s (Filter.mem_inf_of_right (Filter.mem_cofinite.2 hs))
  · intro n r π
    obtain ⟨α, hα, hτ⟩ := hsurj ⟨(n, r), π⟩
    have hlim : Order.IsSuccLimit omegaOne_S_ramsey_ultrafilter_existence := Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)
    have hsucc : Order.succ α < omegaOne_S_ramsey_ultrafilter_existence := hlim.succ_lt hα
    have hxS : seqG_S_ramsey_ultrafilter_existence τ (Order.succ α) ∈ S := ⟨Order.succ α, hsucc, rfl⟩
    refine ⟨seqG_S_ramsey_ultrafilter_existence τ (Order.succ α), hmemS _ hxS, ?_⟩
    rw [seqG_succ_S_ramsey_ultrafilter_existence, hτ]
    exact (homogSel_spec_S_ramsey_ultrafilter_existence (hgood α hα).1 ⟨(n, r), π⟩).2.2


/-- Halbeisen 1.S.ramsey_ultrafilter_existence. If the Continuum Hypothesis holds, then there is an
ultrafilter on `ℕ` which is a Ramsey ultrafilter in the general sense of Chapter 1. -/
theorem ramsey_ultrafilter_exists_under_ch (hCH : CH) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilterGeneral U := by
  obtain ⟨τ, hτ⟩ := exists_enum_S_ramsey_ultrafilter_existence hCH
  exact exists_ramsey_of_seq_S_ramsey_ultrafilter_existence τ hτ (seqG_good_S_ramsey_ultrafilter_existence τ)

end Halbeisen

end S_ramsey_ultrafilter_existence

section S_par_uncountable

/-!
## Halbeisen 1.S.par_uncountable: the partition number is uncountable

The item restates, for the partition number `𝔭𝔞𝔯`, that this cardinal is uncountable. The glossary's
`partitionNumber` is used unchanged, and "uncountable" for a cardinal is rendered as `Cardinal.aleph0 < 𝔭𝔞𝔯`,
that is, strictly greater than `ℵ₀` (a convention, the same as in Chapter 9). The claim is stated with no
hypotheses, and no Cited, Related Result or Unproved proposition is used. No degenerate-case hypothesis is added.

Deferred, not formalized: the second clause of the item, an independence claim about the relation between
`𝔭𝔞𝔯` and `𝔠` over ZFC (a meta-level statement about provability and models, class `DEFERRED_META`; the
book points to Chapter 18 for it).

The proof is self-contained in this file. Suppose a countable family of two-colourings of pairs were a witness
for `𝔭𝔞𝔯`, enumerated as `f 0, f 1, …`. Infinite Ramsey for pairs is proved for each colouring, and a
diagonal sequence of infinite sets, each homogeneous for the next colouring after removing its least element,
gives the set of least elements. That set is almost homogeneous for every colouring in the enumeration, which
contradicts the witness property. The Ramsey step is a private argument for two colours of pairs, and the
diagonal step is a private argument for countably many colourings.
-/

namespace Halbeisen

/-- The sequence of sets obtained by iterating `nxt` from `S`. -/
private noncomputable def iterSeq (S : Set ℕ) (nxt : Set ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => S
  | k + 1 => nxt (iterSeq S nxt k)

/-- The diagonal sequence: `diagSeq hom 0 = univ` and `diagSeq hom (k + 1)` is `hom k` applied to the
`k`-th set with its least element removed. -/
private noncomputable def diagSeq_S_par_uncountable (hom : ℕ → Set ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => Set.univ
  | k + 1 => hom k (diagSeq_S_par_uncountable hom k \ {sInf (diagSeq_S_par_uncountable hom k)})

/-- Pair step: for an infinite set `T`, with `a = sInf T`, one colour class of the pairs `{a, x}` with
`x ∈ T \ {a}` is infinite, and it lies in `T \ {a}`. -/
private theorem exists_colour_step (π : Finset ℕ → Fin 2) (T : Set ℕ) (hT : T.Infinite) :
    ∃ c : Fin 2, ∃ T' ⊆ T \ {sInf T}, T'.Infinite ∧ ∀ x ∈ T', π {sInf T, x} = c := by
  have hRinf : (T \ {sInf T}).Infinite := hT.sdiff (Set.finite_singleton _)
  have hcover : T \ {sInf T} ⊆ {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 0} ∪
      {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 1} := by
    intro x hx
    have hv : ∀ v : Fin 2, v = 0 ∨ v = 1 := by decide
    rcases hv (π {sInf T, x}) with e | e
    · exact Set.mem_union_left _ ⟨hx, e⟩
    · exact Set.mem_union_right _ ⟨hx, e⟩
  have hA : {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 0}.Infinite ∨
      {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 1}.Infinite := by
    by_contra h
    rw [not_or, Set.not_infinite, Set.not_infinite] at h
    exact hRinf ((h.1.union h.2).subset hcover)
  rcases hA with h | h
  · exact ⟨0, {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 0}, fun x hx => hx.1, h, fun x hx => hx.2⟩
  · exact ⟨1, {x | x ∈ T \ {sInf T} ∧ π {sInf T, x} = 1}, fun x hx => hx.1, h, fun x hx => hx.2⟩

/-- Infinite Ramsey theorem for pairs with two colours: an infinite `S` contains an infinite set that is
homogeneous for the colouring of pairs. The argument builds `a 0 < a 1 < …`, each `a k` the least point of an
infinite set `T k`, with all pairs `{a k, x}` for `x` in `T (k + 1)` of one colour `col (T k)`. An infinite
set of indices with a common colour then gives the homogeneous set. -/
private theorem ramsey_pairs_S_par_uncountable (π : Finset ℕ → Fin 2) (S : Set ℕ) (hS : S.Infinite) :
    ∃ H ⊆ S, H.Infinite ∧ IsHomogeneous π 2 H := by
  choose! col nxt hsub hinf hcol using exists_colour_step π
  obtain ⟨T, hT0, hTs⟩ : ∃ T : ℕ → Set ℕ, T 0 = S ∧ ∀ k, T (k + 1) = nxt (T k) :=
    ⟨iterSeq S nxt, rfl, fun k => rfl⟩
  have hTinf : ∀ k, (T k).Infinite := by
    intro k
    induction k with
    | zero => rw [hT0]; exact hS
    | succ k ih => rw [hTs]; exact hinf _ ih
  have hTsub : ∀ k, T (k + 1) ⊆ T k := fun k => by
    rw [hTs]
    exact (hsub _ (hTinf k)).trans Set.sdiff_subset
  have hanti : Antitone T := antitone_nat_of_succ_le fun k => hTsub k
  have ha_mem : ∀ k, sInf (T k) ∈ T k := fun k => Nat.sInf_mem (hTinf k).nonempty
  have hpair : ∀ i j, i < j → π {sInf (T i), sInf (T j)} = col (T i) := by
    intro i j hij
    have hj : sInf (T j) ∈ T (i + 1) := (hanti (Nat.succ_le_of_lt hij) : T j ⊆ T (i + 1)) (ha_mem j)
    rw [hTs] at hj
    exact hcol (T i) (hTinf i) _ hj
  have hlt : ∀ i j, i < j → sInf (T i) < sInf (T j) := by
    intro i j hij
    have hj : sInf (T j) ∈ T (i + 1) := (hanti (Nat.succ_le_of_lt hij) : T j ⊆ T (i + 1)) (ha_mem j)
    rw [hTs] at hj
    have hm := hsub _ (hTinf i) hj
    exact lt_of_le_of_ne (Nat.sInf_le hm.1) (fun h => hm.2 (Set.mem_singleton_iff.2 h.symm))
  have hmono : StrictMono (fun k => sInf (T k)) :=
    strictMono_nat_of_lt_succ (fun k => hlt k (k + 1) (Nat.lt_succ_self k))
  obtain ⟨c, hc⟩ : ∃ c : Fin 2, {k | col (T k) = c}.Infinite := by
    by_contra h
    have h' : ∀ c : Fin 2, {k | col (T k) = c}.Finite := fun c => by
      by_contra hc
      exact h ⟨c, hc⟩
    have h0 := h' 0
    have h1 := h' 1
    refine (Set.infinite_univ (α := ℕ)) ((h0.union h1).subset fun k _ => ?_)
    have hv : ∀ v : Fin 2, v = 0 ∨ v = 1 := by decide
    rcases hv (col (T k)) with e | e
    · exact Or.inl e
    · exact Or.inr e
  refine ⟨(fun k => sInf (T k)) '' {k | col (T k) = c}, ?_, hc.image hmono.injective.injOn, ?_⟩
  · rintro _ ⟨k, -, rfl⟩
    have hk : sInf (T k) ∈ T 0 := (hanti (Nat.zero_le k) : T k ⊆ T 0) (ha_mem k)
    rw [hT0] at hk
    exact hk
  · unfold IsHomogeneous IsMonochromatic
    refine ⟨c, fun x hx => ?_⟩
    simp only [finSubsets, Set.mem_ofPred_eq] at hx
    obtain ⟨hxH, hxcard⟩ := hx
    obtain ⟨u, v, huv, rfl⟩ := Finset.card_eq_two.1 hxcard
    have hu := hxH (show u ∈ (({u, v} : Finset ℕ) : Set ℕ) by simp)
    have hv := hxH (show v ∈ (({u, v} : Finset ℕ) : Set ℕ) by simp)
    obtain ⟨i, hi, rfl⟩ := hu
    obtain ⟨j, hj, rfl⟩ := hv
    have hi' : col (T i) = c := hi
    have hj' : col (T j) = c := hj
    have hij : i ≠ j := by
      rintro rfl
      exact huv rfl
    rcases Nat.lt_or_gt_of_ne hij with h | h
    · exact (hpair i j h).trans hi'
    · rw [Finset.pair_comm]
      exact (hpair j i h).trans hj'

/-- Set-theoretic subset transfer of homogeneity: a subset of a homogeneous set is homogeneous. -/
private theorem isHomogeneous_subset_of {κ : Type*} {π : Finset ℕ → κ} {n : ℕ} {H H' : Set ℕ}
    (hsub : H' ⊆ H) (h : IsHomogeneous π n H) : IsHomogeneous π n H' := by
  obtain ⟨c, hc⟩ := h
  refine ⟨c, fun x hx => hc x ?_⟩
  simp only [finSubsets, Set.mem_ofPred_eq] at hx ⊢
  exact ⟨hx.1.trans hsub, hx.2⟩

/-- Diagonal step: given, for each `k`, a way to pass from an infinite set to an infinite set homogeneous for
`f k`, the diagonal sequence yields an infinite set that is almost homogeneous for every `f k`. -/
private theorem diag_of_seq (f : ℕ → Finset ℕ → Fin 2) (hom : ℕ → Set ℕ → Set ℕ)
    (hsub : ∀ k S, S.Infinite → hom k S ⊆ S) (hinf : ∀ k S, S.Infinite → (hom k S).Infinite)
    (hhom : ∀ k S, S.Infinite → IsHomogeneous (f k) 2 (hom k S)) (T : ℕ → Set ℕ)
    (hT0 : T 0 = Set.univ) (hTs : ∀ k, T (k + 1) = hom k (T k \ {sInf (T k)})) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ k, IsAlmostHomogeneous (f k) 2 H := by
  have hTinf : ∀ k, (T k).Infinite := by
    intro k
    induction k with
    | zero => rw [hT0]; exact Set.infinite_univ
    | succ k ih => rw [hTs]; exact hinf _ _ (ih.sdiff (Set.finite_singleton _))
  have hTsub : ∀ k, T (k + 1) ⊆ T k \ {sInf (T k)} := fun k => by
    rw [hTs]
    exact hsub _ _ ((hTinf k).sdiff (Set.finite_singleton _))
  have hanti : Antitone T := antitone_nat_of_succ_le fun k => (hTsub k).trans Set.sdiff_subset
  have ha_mem : ∀ k, sInf (T k) ∈ T k := fun k => Nat.sInf_mem (hTinf k).nonempty
  have hlt : ∀ k, sInf (T k) < sInf (T (k + 1)) := by
    intro k
    have hm := hTsub k (ha_mem (k + 1))
    exact lt_of_le_of_ne (Nat.sInf_le hm.1) (fun h => hm.2 (Set.mem_singleton_iff.2 h.symm))
  have hmono : StrictMono (fun k => sInf (T k)) := strictMono_nat_of_lt_succ hlt
  have hHinf : (Set.range (fun k => sInf (T k))).Infinite :=
    Set.infinite_range_of_injective hmono.injective
  refine ⟨Set.range (fun k => sInf (T k)), hHinf, fun k => ?_⟩
  have hThom : IsHomogeneous (f k) 2 (T (k + 1)) := by
    rw [hTs]
    exact hhom _ _ ((hTinf k).sdiff (Set.finite_singleton _))
  unfold IsAlmostHomogeneous
  refine ⟨hHinf, (fun j => sInf (T j)) '' Set.Iio (k + 1), (Set.finite_Iio (k + 1)).image _, ?_⟩
  refine isHomogeneous_subset_of ?_ hThom
  rintro x ⟨⟨j, rfl⟩, hj⟩
  rcases le_or_gt (k + 1) j with hkj | hjk
  · exact (hanti hkj : T j ⊆ T (k + 1)) (ha_mem j)
  · exact (hj ⟨j, hjk, rfl⟩).elim

/-- Countably many two-colourings of pairs are not a witness for `𝔭𝔞𝔯`: there is an infinite set that is
almost homogeneous for every colouring in the enumeration `f`. -/
private theorem exists_almost_homogeneous_countable (f : ℕ → Finset ℕ → Fin 2) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ k, IsAlmostHomogeneous (f k) 2 H := by
  have key : ∀ k (S : Set ℕ), S.Infinite → ∃ H ⊆ S, H.Infinite ∧ IsHomogeneous (f k) 2 H :=
    fun k S hS => ramsey_pairs_S_par_uncountable (f k) S hS
  choose! hom hsub hinf hhom using key
  exact diag_of_seq f hom hsub hinf hhom (diagSeq_S_par_uncountable hom) rfl (fun k => rfl)

/-- Halbeisen 1.S.par_uncountable. The partition number `𝔭𝔞𝔯` is uncountable, that is, `ℵ₀` is strictly
smaller than `𝔭𝔞𝔯`. -/
theorem partitionNumber_uncountable : Cardinal.aleph0 < partitionNumber := by
  by_contra hle
  rw [not_lt] at hle
  obtain ⟨P, hP, hPc⟩ := partitionNumber_exists_witness
  have hcount : P.Countable := Cardinal.le_aleph0_iff_set_countable.1 (by rw [hPc]; exact hle)
  have hne : P.Nonempty := by
    obtain ⟨π, hπ, -⟩ := hP Set.univ ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, Set.infinite_univ⟩)
    exact ⟨π, hπ⟩
  obtain ⟨f, hf⟩ := hcount.exists_eq_range hne
  obtain ⟨H, hHinf, hHall⟩ := exists_almost_homogeneous_countable f
  obtain ⟨π, hπP, hnot⟩ := hP H ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hHinf⟩)
  rw [hf] at hπP
  obtain ⟨k, rfl⟩ := hπP
  exact hnot (hHall k)

end Halbeisen

end S_par_uncountable

section S_de_la_vallee_poussin_covering

/-!
## Halbeisen 1.S.de_la_vallee_poussin_covering: de la Vallée Poussin's covering theorem

This item states a covering theorem attributed to de la Vallée Poussin. Let `E` be a subset of the open
unit interval that is closed in `ℝ`, and let `I` be a family of open intervals covering `E`. Then at some
dyadic level `n` every piece of the partition of the unit interval into `2 ^ n` pieces of length `2 ^ (-n)`
that meets `E` lies inside a single member of `I`. The pieces are the half-open intervals
`[k / 2 ^ n, (k + 1) / 2 ^ n)` for `k < 2 ^ n`, indexed by `k : ℕ`; open intervals are the sets `(a, b)` with
`a < b`; "closed in `ℝ`" is Mathlib's `IsClosed`. The book leaves the endpoint convention of the pieces
unspecified, and the half-open convention is chosen here. The statement is universe-free, as it concerns
only real numbers.

The book states this theorem without proof and attributes it to the literature, so it is formalized as a
cited proposition, `Halbeisen.Cited.vallee_poussin_covering`, and is not a theorem of this file. The book's
remark that the theorem is an application of the Unendlichkeitslemma is commentary and is not stated.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The piece of the dyadic partition of the unit interval at level `n` with index `k`: the half-open
interval `[k / 2 ^ n, (k + 1) / 2 ^ n)`. -/
noncomputable def dyadicPiece (n k : ℕ) : Set ℝ :=
  Set.Ico ((k : ℝ) / 2 ^ n) (((k : ℝ) + 1) / 2 ^ n)

/-- Halbeisen 1.S.de_la_vallee_poussin_covering (cited, not proved in the book). For a closed subset `E`
of the open unit interval and a cover of `E` by open intervals, some dyadic level `n` has the property
that every dyadic piece of that level meeting `E` lies inside one member of the cover. -/
def Cited.vallee_poussin_covering : Prop :=
  ∀ E : Set ℝ, E ⊆ Set.Ioo 0 1 → IsClosed E →
    ∀ I : Set (Set ℝ), (∀ J ∈ I, ∃ a b : ℝ, a < b ∧ J = Set.Ioo a b) → E ⊆ ⋃₀ I →
      ∃ n : ℕ, ∀ k : ℕ, k < 2 ^ n → (∃ x ∈ E, x ∈ dyadicPiece n k) →
        ∃ J ∈ I, dyadicPiece n k ⊆ J

end Halbeisen

end S_de_la_vallee_poussin_covering

section S_konig_van_der_waerden_equivalence

/-!
## Halbeisen 1.S.konig_van_der_waerden_equivalence: Van der Waerden's Theorem and infinite colourings

This item records, without proof, a claim attributed to König: that the finite Van der Waerden statement is
logically equivalent to a statement about finite colourings of the positive integers and monochromatic progressions
of every finite length. The book gives no proof and cites the literature, so the claim is a `Cited` proposition,
not a theorem.

Two local notions are needed, since the glossary has no entry for either. `IsVanDerWaerdenTheorem` is the finite
statement: for every number of colours and every length there is a bound `N` such that every colouring of the
integers from `1` to `N` has a monochromatic arithmetic progression of that length inside them. The progressions
are the glossary's `IsArithmeticProgression`, which are non-constant. `HasArbitrarilyLongMonochromaticProgressions`
is the infinite statement: every finite colouring of the positive integers has a monochromatic progression of
each length, all of whose terms are positive integers. Colourings are total functions `ℕ → Fin r`, and only their
values on the positive integers matter. Every finite number of colours is quantified over, and a colouring with
zero colours does not exist, so no degenerate-case hypothesis is needed.

The claim itself is `Cited.van_der_waerden_iff_arbitrarily_long_monochromatic`. The book's reference to the
Unendlichkeitslemma is a pointer to the proof method only and is not a separate claim here. Nothing in this file
is proved.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 1.S.konig_van_der_waerden_equivalence (local notion). Van der Waerden's Theorem: for every number
`r` of colours and every length `n` there is a bound `N` such that every colouring of the natural numbers with
colours in `Fin r` has a monochromatic arithmetic progression of length `n` whose terms all lie between `1` and
`N`. -/
def IsVanDerWaerdenTheorem : Prop :=
  ∀ r n : ℕ, ∃ N : ℕ, ∀ c : ℕ → Fin r,
    ∃ A : Set ℕ, IsArithmeticProgression n A ∧ A ⊆ Set.Icc 1 N ∧ ∃ i : Fin r, ∀ x ∈ A, c x = i

-- LOCAL DEF
/-- Halbeisen 1.S.konig_van_der_waerden_equivalence (local notion). Arbitrarily long monochromatic progressions
in the positive integers: for every finite colouring of the positive integers and every length `n` there is a
monochromatic arithmetic progression of length `n` all of whose terms are positive integers. -/
def HasArbitrarilyLongMonochromaticProgressions : Prop :=
  ∀ r : ℕ, ∀ c : ℕ → Fin r, ∀ n : ℕ,
    ∃ A : Set ℕ, IsArithmeticProgression n A ∧ A ⊆ Set.Ici 1 ∧ ∃ i : Fin r, ∀ x ∈ A, c x = i

/-- Halbeisen 1.S.konig_van_der_waerden_equivalence (cited, not proved in the book). Van der Waerden's Theorem
holds exactly when every finite colouring of the positive integers admits arbitrarily long monochromatic
arithmetic progressions. -/
def Cited.van_der_waerden_iff_arbitrarily_long_monochromatic : Prop :=
  IsVanDerWaerdenTheorem ↔ HasArbitrarilyLongMonochromaticProgressions

end Halbeisen

end S_konig_van_der_waerden_equivalence
