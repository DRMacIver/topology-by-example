/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.konig_lemma: König's Lemma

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
