/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.n_star_paths: paths in complete graphs and n*

The item asserts that n* is a count of simple routes between two vertices of a complete graph with
n + 2 vertices, where the route may not revisit a vertex. The Lean statement reads "path" as a walk with
no repeated vertex (Mathlib's `SimpleGraph.Walk.IsPath`), and quantifies over every ordered pair of
distinct endpoints, which is the reading the item's wording admits; the count is the same for every such
pair. The graph is Mathlib's `SimpleGraph.completeGraph` on `Fin (n + 2)`, and the count is stated as a
cardinal via `Cardinal.mk`, with `nStar` the glossary's value of n*. The Chapter 5 glossary has no graph
notion, so Mathlib's `SimpleGraph` is used directly.

The proof has two parts. A path from `a` to `b` is determined by its intermediate vertices, which form a
repetition-free list over the remaining `n` vertices; conversely every such list is the list of
intermediate vertices of exactly one path, namely the walk through `a`, the list and `b`. Each direction
gives an injection, so the two cardinals agree, and the list count over the remaining vertices is `n*`.

Not formalized: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

open SimpleGraph

/-- The walk in the complete graph that runs through `x :: l ++ [y]` in order. Its vertices are
distinct, so consecutive ones are adjacent. -/
private def pathThrough {V : Type} : (x : V) → (l : List V) → (y : V) →
    (x :: l ++ [y]).Nodup → (completeGraph V).Walk x y
  | x, [], y, h =>
      SimpleGraph.Walk.cons ((top_adj _ _).2 (fun e => by
        subst e
        simp at h)) SimpleGraph.Walk.nil
  | x, v :: l, y, h =>
      have h1 : x ∉ v :: (l ++ [y]) ∧ (v :: (l ++ [y])).Nodup :=
        List.nodup_cons.1 (by simpa using h)
      SimpleGraph.Walk.cons ((top_adj _ _).2 (fun e => h1.1 (by simp [e])))
        (pathThrough v l y h1.2)

/-- The support of `pathThrough` is the list of its vertices. -/
private lemma support_pathThrough {V : Type} :
    ∀ (x : V) (l : List V) (y : V) (h : (x :: l ++ [y]).Nodup),
      (pathThrough x l y h).support = x :: l ++ [y]
  | x, [], y, h => by simp [pathThrough]
  | x, v :: l, y, h => by simp [pathThrough, support_pathThrough v l y]

/-- The walk `pathThrough` is a path, since its support is repetition-free. -/
private lemma isPath_pathThrough {V : Type} (x : V) (l : List V) (y : V)
    (h : (x :: l ++ [y]).Nodup) : (pathThrough x l y h).IsPath := by
  rw [SimpleGraph.Walk.isPath_def, support_pathThrough]
  exact h

/-- The vertices of a walk strictly between its two endpoints. -/
private def pathMid {V : Type} {a b : V} (p : (completeGraph V).Walk a b) : List V :=
  p.support.tail.dropLast

/-- The support of a walk between distinct endpoints is the start, then the middle, then the end. -/
private lemma support_eq_pathMid {V : Type} {a b : V} (hab : a ≠ b)
    (p : (completeGraph V).Walk a b) : p.support = a :: (pathMid p ++ [b]) := by
  cases p with
  | nil => exact absurd rfl hab
  | cons h q =>
    have hne : q.support ≠ [] := by simp
    have h2 := List.dropLast_append_getLast hne
    simp only [pathMid, SimpleGraph.Walk.support_cons, List.tail_cons]
    congr 1
    simp

/-- The middle of a path has no repetitions. -/
private lemma nodup_pathMid {V : Type} {a b : V} (hab : a ≠ b)
    (p : {p : (completeGraph V).Walk a b // p.IsPath}) : (pathMid p.1).Nodup := by
  have h : (a :: (pathMid p.1 ++ [b])).Nodup := by
    rw [← support_eq_pathMid hab p.1]
    exact (SimpleGraph.Walk.isPath_def p.1).1 p.2
  exact (List.nodup_append.1 (List.nodup_cons.1 h).2).1

/-- The middle of a path avoids both endpoints. -/
private lemma mem_pathMid_ne {V : Type} {a b : V} (hab : a ≠ b)
    (p : {p : (completeGraph V).Walk a b // p.IsPath}) :
    ∀ x ∈ pathMid p.1, x ≠ a ∧ x ≠ b := by
  intro x hx
  have h : (a :: (pathMid p.1 ++ [b])).Nodup := by
    rw [← support_eq_pathMid hab p.1]
    exact (SimpleGraph.Walk.isPath_def p.1).1 p.2
  have h1 := (List.nodup_cons.1 h).1
  have h3 := List.nodup_append.1 (List.nodup_cons.1 h).2
  constructor
  · intro e
    exact h1 (List.mem_append_left _ (e ▸ hx))
  · exact h3.2.2 x hx b (by simp)

/-- Mapping a list through `Subtype.mk` and then projecting back gives the list. -/
private lemma map_val_pmap' {V : Type} {P : V → Prop} : ∀ (l : List V) (H : ∀ x ∈ l, P x),
    (l.pmap (fun v hv => (⟨v, hv⟩ : {v // P v})) H).map Subtype.val = l
  | [], _ => rfl
  | x :: l, H => by simp [map_val_pmap' l]

/-- The intermediate vertices of a path, as a repetition-free list over the other vertices. -/
private def pathToList {V : Type} {a b : V} (hab : a ≠ b)
    (p : {p : (completeGraph V).Walk a b // p.IsPath}) :
    {l : List {v : V // v ≠ a ∧ v ≠ b} // l.Nodup} :=
  ⟨(pathMid p.1).pmap (fun v hv => (⟨v, hv⟩ : {v : V // v ≠ a ∧ v ≠ b}))
      (mem_pathMid_ne hab p),
    List.Nodup.of_map Subtype.val (by
      rw [map_val_pmap']
      exact nodup_pathMid hab p)⟩

/-- A repetition-free list over the other vertices gives a path through `a`, the list, and `b`. -/
private lemma nodup_listOfPath {V : Type} {a b : V} (hab : a ≠ b)
    (l : {l : List {v : V // v ≠ a ∧ v ≠ b} // l.Nodup}) :
    (a :: (l.1.map Subtype.val ++ [b])).Nodup := by
  have hmap : (l.1.map Subtype.val).Nodup := l.2.map Subtype.val_injective
  have hmem : ∀ x ∈ l.1.map Subtype.val, x ≠ a ∧ x ≠ b := by
    intro x hx
    obtain ⟨y, _, rfl⟩ := List.mem_map.1 hx
    exact y.2
  refine List.nodup_cons.2 ⟨fun h => ?_,
    List.nodup_append.2 ⟨hmap, List.nodup_singleton b, fun x hx y hy => ?_⟩⟩
  · rcases List.mem_append.1 h with h' | h'
    · exact (hmem a h').1 rfl
    · exact hab (List.mem_singleton.1 h')
  · rw [List.mem_singleton.1 hy]
    exact (hmem x hx).2

/-- Halbeisen 5.S.n_star_paths. For `n ∈ ω`, and any two distinct vertices `a` and `b` of the complete
graph on `n + 2` vertices, the number of paths (walks with no repeated vertex) from `a` to `b` is `n*`. -/
theorem completeGraph_card_isPath_walk_eq_nStar (n : ℕ) (a b : Fin (n + 2)) (hab : a ≠ b) :
    Cardinal.mk {p : (SimpleGraph.completeGraph (Fin (n + 2))).Walk a b // p.IsPath} =
      (nStar n : Cardinal.{0}) := by
  -- The vertices other than `a` and `b`: there are `n` of them.
  have hW : Fintype.card {v : Fin (n + 2) // v ≠ a ∧ v ≠ b} = n := by
    rw [Fintype.card_subtype]
    have hset : (Finset.univ.filter fun v : Fin (n + 2) => v ≠ a ∧ v ≠ b) =
        Finset.univ \ {a, b} := by
      ext v
      simp
    rw [hset, Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
      Fintype.card_fin, Finset.card_pair hab]
    omega
  let e : Fin n ≃ {v : Fin (n + 2) // v ≠ a ∧ v ≠ b} := (Fintype.equivFinOfCardEq hW).symm
  -- Lists without repetitions over equivalent types are equinumerous.
  let nodupEquiv : {l : List (Fin n) // l.Nodup} ≃
      {l : List {v : Fin (n + 2) // v ≠ a ∧ v ≠ b} // l.Nodup} :=
    { toFun := fun l => ⟨l.1.map e, List.Nodup.map e.injective l.2⟩
      invFun := fun l => ⟨l.1.map e.symm, List.Nodup.map e.symm.injective l.2⟩
      left_inv := fun l => Subtype.ext (by simp)
      right_inv := fun l => Subtype.ext (by simp) }
  have hInj : Function.Injective
      (pathToList hab : {p : (completeGraph (Fin (n + 2))).Walk a b // p.IsPath} → _) := by
    intro p q h
    have hm : pathMid p.1 = pathMid q.1 := by
      have h1 := congrArg (fun l => l.1.map Subtype.val) h
      simp only [pathToList] at h1
      rw [map_val_pmap', map_val_pmap'] at h1
      exact h1
    apply Subtype.ext
    apply SimpleGraph.Walk.ext_support
    rw [support_eq_pathMid hab p.1, support_eq_pathMid hab q.1, hm]
  have hInj' : Function.Injective
      (fun l : {l : List {v : Fin (n + 2) // v ≠ a ∧ v ≠ b} // l.Nodup} =>
        (⟨pathThrough a (l.1.map Subtype.val) b (nodup_listOfPath hab l),
          isPath_pathThrough _ _ _ _⟩ :
          {p : (completeGraph (Fin (n + 2))).Walk a b // p.IsPath})) := by
    intro l₁ l₂ h
    have hs := congrArg (fun p : {p : (completeGraph (Fin (n + 2))).Walk a b // p.IsPath} =>
      p.1.support) h
    simp only [support_pathThrough, List.cons.injEq, true_and, List.append_cancel_right_eq] at hs
    exact Subtype.ext (List.map_injective_iff.2 Subtype.val_injective hs)
  have hcard : Cardinal.mk {p : (completeGraph (Fin (n + 2))).Walk a b // p.IsPath} =
      Cardinal.mk {l : List {v : Fin (n + 2) // v ≠ a ∧ v ≠ b} // l.Nodup} :=
    le_antisymm (Cardinal.mk_le_of_injective hInj) (Cardinal.mk_le_of_injective hInj')
  rw [natCast_nStar, hcard]
  exact Cardinal.mk_congr nodupEquiv.symm

end Halbeisen
