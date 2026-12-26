/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Basic.Finite.Prod
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Order.Preorder.Finite

/-!
# Finite graphs for a homogeneous curve

We work with finite reflexive graphs. The next graph of `G` has the vertices `(v, w, i)`, where
`v` and `w` are equal or adjacent in `G` and `i < 4`. The vertices over `v` form a complete graph,
and over an edge between `v` and `w` there are the four edges from `(v, w, i)` to `(w, v, i)`.

A set of vertices is connected if it has no proper nonempty subset that is closed under adjacency
in the set. We prove that connected sets lift to the next graph, and that a connected set that is
divided into at least two connected pieces has a piece with connected complement.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.GraphCurve

/-- A finite reflexive graph. -/
structure Graph where
  /-- The vertices. -/
  V : Type
  /-- There are finitely many vertices. -/
  finite : Finite V
  /-- Two vertices are equal or adjacent. -/
  E : V → V → Prop
  /-- Each vertex is related to itself. -/
  refl : ∀ v, E v v
  /-- The relation is symmetric. -/
  symm : ∀ v w, E v w → E w v

instance (G : Graph) : Finite G.V := G.finite

namespace Graph

/-- Replace each vertex by a complete graph and each edge by four edges. -/
@[expose] def next (G : Graph) : Graph where
  V := {p : G.V × G.V × Fin 4 // G.E p.1 p.2.1}
  finite := inferInstance
  E x y := x.val.1 = y.val.1 ∨ (y.val.1 = x.val.2.1 ∧ y.val.2.1 = x.val.1 ∧ x.val.2.2 = y.val.2.2)
  refl _ := Or.inl rfl
  symm _ _ h := h.elim (fun h ↦ Or.inl h.symm) fun h ↦ Or.inr ⟨h.2.1.symm, h.1.symm, h.2.2.symm⟩

variable {G : Graph}

/-- The vertex below a vertex of the next graph. -/
@[expose] def down (x : G.next.V) : G.V := x.val.1

/-- The other end of the edge that is assigned to a vertex of the next graph. -/
@[expose] def other (x : G.next.V) : G.V := x.val.2.1

/-- The index of a vertex of the next graph. -/
@[expose] def idx (x : G.next.V) : Fin 4 := x.val.2.2

/-- The vertex with given data. -/
@[expose] def up (v w : G.V) (i : Fin 4) (h : G.E v w) : G.next.V := ⟨(v, w, i), h⟩

theorem E_other (x : G.next.V) : G.E (down x) (other x) := x.property

theorem E_iff {x y : G.next.V} : G.next.E x y ↔
    down x = down y ∨ (down y = other x ∧ other y = down x ∧ idx x = idx y) := Iff.rfl

theorem E_of_down_eq {x y : G.next.V} (h : down x = down y) : G.next.E x y := Or.inl h

theorem E_up {v w : G.V} (i : Fin 4) (h : G.E v w) :
    G.next.E (up v w i h) (up w v i (G.symm _ _ h)) := Or.inr ⟨rfl, rfl, rfl⟩

theorem E_down {x y : G.next.V} (h : G.next.E x y) : G.E (down x) (down y) := by
  rcases h with h | ⟨h, -, -⟩
  · change G.E x.val.1 y.val.1
    rw [h]
    exact G.refl _
  · change G.E x.val.1 y.val.1
    rw [h]
    exact x.property

/-- Two consecutive edges lie over one edge. -/
theorem E_down_trans {x y z : G.next.V} (h : G.next.E x y) (h' : G.next.E y z) :
    G.E (down x) (down z) := by
  rcases E_iff.mp h with h1 | ⟨h1, h2, -⟩
  · rw [h1]
    exact E_down h'
  · rcases E_iff.mp h' with h3 | ⟨h3, -, -⟩
    · rw [← h3]
      exact E_down h
    · rw [h3, h2]
      exact G.refl _

/-- A set of vertices without a proper nonempty part that is closed under adjacency. -/
@[expose] def Conn (G : Graph) (A : Set G.V) : Prop :=
  ∀ B ⊆ A, B.Nonempty → (∀ x ∈ B, ∀ y ∈ A, G.E x y → y ∈ B) → B = A

theorem Conn.exists_edge {A : Set G.V} (hA : G.Conn A) {B : Set G.V} (hB : B ⊆ A)
    (hne : B.Nonempty) (h : B ≠ A) : ∃ x ∈ B, ∃ y ∈ A, y ∉ B ∧ G.E x y := by
  by_contra! hcon
  exact h (hA B hB hne fun x hx y hy hxy ↦ by_contra fun h ↦ hcon x hx y hy h hxy)

theorem Conn.union {A B : Set G.V} (hA : G.Conn A) (hB : G.Conn B) {x y : G.V} (hx : x ∈ A)
    (hy : y ∈ B) (hxy : G.E x y) : G.Conn (A ∪ B) := by
  intro C hC hne hcl
  have h1 (h : (C ∩ A).Nonempty) : A ⊆ C := by
    have := hA (C ∩ A) inter_subset_right h fun u hu v hv huv ↦
      ⟨hcl u hu.1 v (Or.inl hv) huv, hv⟩
    exact this.symm.subset.trans inter_subset_left
  have h2 (h : (C ∩ B).Nonempty) : B ⊆ C := by
    have := hB (C ∩ B) inter_subset_right h fun u hu v hv huv ↦
      ⟨hcl u hu.1 v (Or.inr hv) huv, hv⟩
    exact this.symm.subset.trans inter_subset_left
  obtain ⟨z, hz⟩ := hne
  refine hC.antisymm ?_
  rcases hC hz with hzA | hzB
  · have h3 := h1 ⟨z, hz, hzA⟩
    exact union_subset h3 (h2 ⟨y, hcl x (h3 hx) y (Or.inr hy) hxy, hy⟩)
  · have h3 := h2 ⟨z, hz, hzB⟩
    exact union_subset (h1 ⟨x, hcl y (h3 hy) x (Or.inl hx) (G.symm _ _ hxy), hx⟩) h3

/-- Connected sets lift to the next graph. -/
theorem Conn.lift {A : Set G.V} (hA : G.Conn A) {C : Set G.next.V} (hC : ∀ x ∈ C, down x ∈ A)
    (i : Fin 4) (hi : ∀ v w (h : G.E v w), v ∈ A → w ∈ A → up v w i h ∈ C) : G.next.Conn C := by
  intro B hB hne hcl
  have hfib {x y : G.next.V} (hx : x ∈ B) (hy : y ∈ C) (h : down x = down y) : y ∈ B :=
    hcl x hx y hy (E_of_down_eq h)
  have h1 : down '' B = A := by
    refine hA _ (image_subset_iff.mpr fun x hx ↦ hC x (hB hx)) (hne.image _) ?_
    rintro _ ⟨x, hx, rfl⟩ w hw h
    have hv := hC x (hB hx)
    have h2 : up (down x) w i h ∈ B := hfib hx (hi _ _ h hv hw) rfl
    exact ⟨_, hcl _ h2 _ (hi _ _ (G.symm _ _ h) hw hv) (E_up i h), rfl⟩
  refine hB.antisymm fun y hy ↦ ?_
  obtain ⟨x, hx, hxy⟩ := h1.symm.subset (hC y hy)
  exact hfib hx hy hxy

theorem Conn.preimage {A : Set G.V} (hA : G.Conn A) : G.next.Conn (down ⁻¹' A) :=
  hA.lift (fun _ h ↦ h) 0 fun _ _ _ h _ ↦ h

/-- If a connected set is divided into at least two connected pieces, then we can remove a piece
such that a connected set remains. -/
theorem Conn.exists_piece {A : Set G.V} (hA : G.Conn A) (f : G.V → ℕ)
    (hf : ∀ v ∈ A, G.Conn {w | f w = f v}) (hfA : ∀ v ∈ A, ∀ w, f w = f v → w ∈ A)
    {v₀ w₀ : G.V} (hv₀ : v₀ ∈ A) (hw₀ : w₀ ∈ A) (hne : f v₀ ≠ f w₀) :
    ∃ v ∈ A, (∃ w ∈ A, f w ≠ f v) ∧ G.Conn {w | w ∈ A ∧ f w ≠ f v} := by
  let 𝒦 : Set (Set G.V) := {K | K ⊆ A ∧ K ≠ A ∧ K.Nonempty ∧ G.Conn K ∧
    ∀ v ∈ K, ∀ w, f w = f v → w ∈ K}
  have h0 : {w | f w = f v₀} ∈ 𝒦 := by
    refine ⟨fun w hw ↦ hfA v₀ hv₀ w hw, fun h ↦ hne (h.symm.subset hw₀).symm, ⟨v₀, rfl⟩,
      hf v₀ hv₀, fun v hv w hw ↦ hw.trans hv⟩
  obtain ⟨K, hK⟩ := (toFinite 𝒦).exists_maximal ⟨_, h0⟩
  obtain ⟨⟨hKA, hKne, hKn, hKc, hKs⟩, hmax⟩ := hK
  obtain ⟨x, hx, y, hy, hyK, hxy⟩ := hA.exists_edge hKA hKn hKne
  have h1 : K ∪ {w | f w = f y} = A := by
    by_contra hcon
    have h2 : K ∪ {w | f w = f y} ∈ 𝒦 := by
      refine ⟨union_subset hKA fun w hw ↦ hfA y hy w hw, hcon, hKn.mono subset_union_left,
        hKc.union (hf y hy) hx (show f y = f y from rfl) hxy, ?_⟩
      rintro v (hv | hv) w hw
      · exact Or.inl (hKs v hv w hw)
      · exact Or.inr (hw.trans hv)
    exact hyK (hmax h2 subset_union_left (Or.inr rfl))
  have h3 : {w | w ∈ A ∧ f w ≠ f y} = K := by
    ext w
    constructor
    · rintro ⟨hw, hwy⟩
      exact (h1.symm.subset hw).resolve_right hwy
    · exact fun hw ↦ ⟨hKA hw, fun h ↦ hyK (hKs w hw y h.symm)⟩
  refine ⟨y, hy, ⟨x, hKA hx, fun h ↦ hyK (hKs x hx y h.symm)⟩, ?_⟩
  rw [h3]
  exact hKc

end Graph

/-- The graph with one vertex. -/
@[expose] def point : Graph where
  V := Unit
  finite := inferInstance
  E _ _ := True
  refl _ := trivial
  symm _ _ _ := trivial

/-- The sequence of graphs. -/
@[expose] def graph : ℕ → Graph
  | 0 => point
  | n + 1 => (graph n).next

open Graph

theorem conn_univ : ∀ n, (graph n).Conn univ
  | 0 => fun _ _ ⟨x, hx⟩ _ ↦ eq_univ_of_forall fun y ↦ (show x = y from rfl) ▸ hx
  | n + 1 => (conn_univ n).preimage

end TopologyByExample.OpenProblems.Resolved.GraphCurve
