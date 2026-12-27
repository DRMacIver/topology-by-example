/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Order.Preorder.Finite

/-!
# Connected projections of finite graphs

Reflexive graphs allow edge contractions. Projections lift every edge and have connected
fibres. A useful consequence for finite covers is that their composites have connected fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.GraphInvolutions

/-- A finite undirected graph with loops. The motivating example is the nerve of a finite
cover, with two cells adjacent when they meet. -/
structure Graph where
  /-- The vertices. -/
  V : Type
  /-- There are finitely many vertices. -/
  finite : Finite V
  /-- Adjacency, including loops. -/
  edge : V → V → Prop
  /-- Every vertex has a loop. -/
  loop : ∀ x, edge x x
  /-- Adjacency is symmetric. -/
  flip : ∀ {x y}, edge x y → edge y x

attribute [instance] Graph.finite

namespace Graph

variable {G H K : Graph}

/-- A property that propagates across edges within the set propagates to the whole set.
The empty set is allowed. -/
def Linked (G : Graph) (s : Set G.V) : Prop :=
  ∀ p : G.V → Prop, (∀ x ∈ s, ∀ y ∈ s, G.edge x y → p x → p y) →
    ∀ x ∈ s, ∀ y ∈ s, p x → p y

/-- A complete subgraph is connected. -/
theorem linked_of_complete {s : Set G.V} (h : ∀ x ∈ s, ∀ y ∈ s, G.edge x y) :
    G.Linked s :=
  fun _ hp x hx y hy ↦ hp x hx y hy (h x hx y hy)

/-- A single vertex is connected. -/
theorem linked_singleton (G : Graph) (x : G.V) : G.Linked {x} := by
  apply linked_of_complete
  rintro _ rfl _ rfl
  exact G.loop _

/-- A nontrivial cut of a connected set is crossed by some edge. -/
theorem Linked.cross {s : Set G.V} (hs : G.Linked s) (u : Set G.V)
    (hi : (s ∩ u).Nonempty) (ho : (s \ u).Nonempty) :
    ∃ x ∈ s ∩ u, ∃ y ∈ s \ u, G.edge x y := by
  obtain ⟨x, hxs, hxu⟩ := hi
  obtain ⟨y, hys, hyu⟩ := ho
  by_contra hn
  refine hyu (hs (· ∈ u) ?_ x hxs y hys hxu)
  intro a has b hbs hab hau
  exact by_contra fun hbu ↦ hn ⟨a, ⟨has, hau⟩, b, ⟨hbs, hbu⟩, hab⟩

/-- Adding a neighbour to a connected set preserves connectedness. -/
theorem Linked.insert_of_edge {s : Set G.V} (hs : G.Linked s) {x y : G.V} (hx : x ∈ s)
    (he : G.edge x y) : G.Linked (insert y s) := by
  intro p hp
  have h : ∀ a ∈ s, ∀ b ∈ s, p a → p b :=
    hs p fun a ha b hb ↦ hp a (Or.inr ha) b (Or.inr hb)
  have h₁ := hp y (Or.inl rfl) x (Or.inr hx) (G.flip he)
  have h₂ := hp x (Or.inr hx) y (Or.inl rfl) he
  rintro a (rfl | ha) b (rfl | hb) ha'
  · exact ha'
  · exact h x hx b hb (h₁ ha')
  · exact h₂ (h a ha x hx ha')
  · exact h a ha b hb ha'

/-- In a finite connected graph two disjoint connected cores extend to a partition
into connected parts. -/
theorem Linked.bisect {s a b : Set G.V} (hs : G.Linked s)
    (ha : G.Linked a) (hb : G.Linked b) (hne : a.Nonempty) (has : a ⊆ s) (hbs : b ⊆ s)
    (hd : Disjoint a b) :
    ∃ c d : Set G.V, a ⊆ c ∧ b ⊆ d ∧ G.Linked c ∧ G.Linked d ∧ Disjoint c d ∧ c ∪ d = s := by
  let good : Set (Set G.V × Set G.V) := {p | a ⊆ p.1 ∧ b ⊆ p.2 ∧ G.Linked p.1 ∧
    G.Linked p.2 ∧ Disjoint p.1 p.2 ∧ p.1 ∪ p.2 ⊆ s}
  have hw : good.Nonempty := ⟨(a, b), Subset.rfl, Subset.rfl, ha, hb, hd, union_subset has hbs⟩
  obtain ⟨⟨c, d⟩, ⟨hac, hbd, hc, hd', hcd, hsub⟩, hmax⟩ :=
    good.toFinite.exists_maximalFor (fun p ↦ p.1 ∪ p.2) good hw
  refine ⟨c, d, hac, hbd, hc, hd', hcd, hsub.antisymm ?_⟩
  intro y hy
  by_contra hn
  obtain ⟨x, hx⟩ := hne
  obtain ⟨u, ⟨_, hu⟩, v, ⟨hvs, hv⟩, huv⟩ :=
    hs.cross (c ∪ d) ⟨x, has hx, Or.inl (hac hx)⟩ ⟨y, hy, hn⟩
  rcases hu with hu | hu
  · have hgood : (insert v c, d) ∈ good :=
      ⟨hac.trans (subset_insert _ _), hbd, hc.insert_of_edge hu huv, hd',
        disjoint_insert_left.mpr ⟨fun h ↦ hv (Or.inr h), hcd⟩,
        union_subset (insert_subset hvs (subset_union_left.trans hsub))
          (subset_union_right.trans hsub)⟩
    exact hv (hmax hgood (union_subset_union (subset_insert _ _) Subset.rfl)
      (Or.inl (mem_insert v c)))
  · have hgood : (c, insert v d) ∈ good :=
      ⟨hac, hbd.trans (subset_insert _ _), hc, hd'.insert_of_edge hu huv,
        disjoint_insert_right.mpr ⟨fun h ↦ hv (Or.inl h), hcd⟩,
        union_subset (subset_union_left.trans hsub)
          (insert_subset hvs (subset_union_right.trans hsub))⟩
    exact hv (hmax hgood (union_subset_union Subset.rfl (subset_insert _ _))
      (Or.inr (mem_insert v d)))

/-- A map of finite graphs preserving and lifting edges, with connected fibres. -/
structure Proj (G H : Graph) where
  /-- The underlying map of vertices. -/
  toFun : G.V → H.V
  /-- Edges map to edges. -/
  map : ∀ {x y}, G.edge x y → H.edge (toFun x) (toFun y)
  /-- Every edge is covered. -/
  lift : ∀ {u v}, H.edge u v → ∃ x y, toFun x = u ∧ toFun y = v ∧ G.edge x y
  /-- Fibres are connected. -/
  fibre : ∀ u, G.Linked {x | toFun x = u}

namespace Proj

instance : CoeFun (Proj G H) (fun _ ↦ G.V → H.V) := ⟨toFun⟩

/-- Edge lifting for loops gives surjectivity on vertices. -/
theorem onto (π : Proj G H) : Surjective π := by
  intro u
  obtain ⟨x, _, hx, _⟩ := π.lift (H.loop u)
  exact ⟨x, hx⟩

/-- The inverse image of a connected set is connected. -/
theorem preimage (π : Proj G H) {s : Set H.V} (hs : H.Linked s) :
    G.Linked (π ⁻¹' s) := by
  intro p hp x hx y hy hpx
  let q (u : H.V) := ∀ z, π z = u → p z
  have hq {a b : G.V} (ha : π a ∈ s) (hab : π a = π b) (hpa : p a) : p b := by
    refine π.fibre (π a) p ?_ a rfl b hab.symm hpa
    intro u hu v hv
    have hu' : π u = π a := hu
    have hv' : π v = π a := hv
    exact hp u (show π u ∈ s from hu'.symm ▸ ha) v (show π v ∈ s from hv'.symm ▸ ha)
  refine hs q ?_ (π x) hx (π y) hy (fun z hz ↦ hq hx hz.symm hpx) y rfl
  intro a ha b hb he hqa
  obtain ⟨u, v, hu, hv, huv⟩ := π.lift he
  have hu' : π u ∈ s := hu.symm ▸ ha
  have hv' : π v ∈ s := hv.symm ▸ hb
  intro z hz
  exact hq hv' (hv.trans hz.symm) (hp u hu' v hv' huv (hqa u hu))

/-- Composing projections gives a projection. -/
def comp (f : Proj H K) (g : Proj G H) : Proj G K where
  toFun x := f (g x)
  map he := f.map (g.map he)
  lift he := by
    obtain ⟨x, y, hx, hy, hxy⟩ := f.lift he
    obtain ⟨u, v, hu, hv, huv⟩ := g.lift hxy
    exact ⟨u, v, (congrArg f hu).trans hx, (congrArg f hv).trans hy, huv⟩
  fibre u := g.preimage (f.fibre u)

/-- A projection maps connected sets to connected sets. -/
theorem image (π : Proj G H) {s : Set G.V} (hs : G.Linked s) :
    H.Linked (π '' s) := by
  rintro p hp _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  exact hs (fun z ↦ p (π z)) (fun u hu v hv he ↦
    hp _ (mem_image_of_mem _ hu) _ (mem_image_of_mem _ hv) (π.map he)) x hx y hy

/-- The identity projection. -/
def identity (G : Graph) : Proj G G where
  toFun := id
  map he := he
  lift {x y} he := ⟨x, y, rfl, rfl, he⟩
  fibre := G.linked_singleton

end Proj

end Graph

end TopologyByExample.GraphInvolutions
