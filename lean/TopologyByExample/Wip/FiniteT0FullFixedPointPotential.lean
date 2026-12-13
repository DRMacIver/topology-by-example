/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.SimpleGraph.Acyclic

/-!
# Edge labellings of forests are coboundaries

Let `G` be an acyclic simple graph and `t` a labelling of its oriented edges by elements of a
group `H`, with `t v u = (t u v)⁻¹`. Then there is a function `g` on the vertices with
`g v = g u * t u v` for every edge `u v`: take `g v` to be the product of the labels along the
unique path to `v` from a chosen vertex of its component.

## Main results

* `SimpleGraph.Walk.labelProd`: the product of the labels along a walk.
* `SimpleGraph.IsAcyclic.exists_potential`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace SimpleGraph

variable {V : Type*} {G : SimpleGraph V} {H : Type*} [Group H]

namespace Walk

/-- The product of the labels `t u v` along the darts of a walk. -/
def labelProd (t : V → V → H) {u v : V} (p : G.Walk u v) : H :=
  (p.darts.map fun d ↦ t d.fst d.snd).prod

@[simp]
theorem labelProd_append (t : V → V → H) {u v w : V} (p : G.Walk u v) (q : G.Walk v w) :
    (p.append q).labelProd t = p.labelProd t * q.labelProd t := by
  simp [labelProd]

@[simp]
theorem labelProd_concat (t : V → V → H) {u v w : V} (p : G.Walk u v) (h : G.Adj v w) :
    (p.concat h).labelProd t = p.labelProd t * t v w := by
  simp [labelProd, List.concat_eq_append]

@[simp]
theorem labelProd_singleton (t : V → V → H) {u v : V} (h : G.Adj u v) :
    (cons h nil : G.Walk u v).labelProd t = t u v := by
  simp [labelProd]

end Walk

/-- In an acyclic graph, the label products along the paths from a common vertex to the two
ends of an edge differ by the label of that edge. -/
theorem IsAcyclic.labelProd_path_adj (hG : G.IsAcyclic) (t : V → V → H)
    (ht : ∀ u v, G.Adj u v → t v u = (t u v)⁻¹) {r m n : V} (h : G.Adj m n)
    (p : G.Path r m) (q : G.Path r n) :
    q.val.labelProd t = p.val.labelProd t * t m n := by
  classical
  by_cases hn : n ∈ p.val.support
  · have hq : q = ⟨_, p.property.takeUntil hn⟩ :=
      (isAcyclic_iff_subsingleton_path.mp hG _ _).elim _ _
    have hd : (⟨_, p.property.dropUntil hn⟩ : G.Path n m) = Path.singleton h.symm :=
      (isAcyclic_iff_subsingleton_path.mp hG _ _).elim _ _
    have hp := congrArg (Walk.labelProd t) (p.val.take_spec hn)
    rw [Walk.labelProd_append] at hp
    have hd' := congrArg (fun p : G.Path n m ↦ p.val.labelProd t) hd
    simp only [Path.singleton_coe, Walk.labelProd_singleton] at hd'
    rw [hq, ← hp, hd', ht _ _ h.symm, mul_inv_cancel_right]
  · have hq : q = ⟨_, p.property.concat hn h⟩ :=
      (isAcyclic_iff_subsingleton_path.mp hG _ _).elim _ _
    rw [hq, Walk.labelProd_concat]

/-- **Labellings of forests are coboundaries.** -/
theorem IsAcyclic.exists_potential (hG : G.IsAcyclic) (t : V → V → H)
    (ht : ∀ u v, G.Adj u v → t v u = (t u v)⁻¹) :
    ∃ g : V → H, ∀ u v, G.Adj u v → g v = g u * t u v := by
  classical
  let r (v : V) : V := Quot.out (G.connectedComponentMk v)
  have hr (v : V) : G.Reachable (r v) v :=
    ConnectedComponent.exact (Quot.out_eq _)
  refine ⟨fun v ↦ (hr v).some.toPath.val.labelProd t, fun u v h ↦ ?_⟩
  have hruv : r u = r v := congrArg Quot.out (ConnectedComponent.sound h.reachable)
  have key {a b : V} (hab : a = b) (p : G.Path a u) (q : G.Path b v) :
      q.val.labelProd t = p.val.labelProd t * t u v := by
    subst hab
    exact hG.labelProd_path_adj t ht h p q
  exact key hruv _ _

end SimpleGraph
