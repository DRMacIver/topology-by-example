/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphInvolutions.Lifting
public import TopologyByExample.Theorems.GraphInvolutions.Resolution

/-!
# Finite approximations to involutions with prescribed fixed sets

Use symmetric closed relations given by pairs of cells of a finite cover. A graph lift
followed by geometric realization makes both the fibres of the relation and its excess
fixed points uniformly small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.GraphInvolutions

variable {X : Type} [MetricSpace X] {G : Graph}

/-- A vertex belongs to the star of a set if its cell has a neighbour meeting that set. -/
def Cover.star (C : Cover X G) (A : Set X) : Set G.V :=
  {i | ∃ j, G.edge i j ∧ (C.cell j ∩ A).Nonempty}

/-- Every point of a cell in the star is within twice the mesh of the set. -/
theorem Cover.Fine.star {C : Cover X G} {A : Set X} {ε : ℝ}
    (hf : C.Fine ε) {i : G.V} (hi : i ∈ C.star A) {x : X} (hx : x ∈ C.cell i) :
    ∃ y ∈ A, dist x y ≤ ε + ε := by
  obtain ⟨j, he, y, hy, hy'⟩ := hi
  exact ⟨y, hy', hf.neighbours he hx hy⟩

namespace Resolution

/-- A finite cover with an involution on its nerve that fixes every vertex in the star of
the designated set. No moved vertex is adjacent to its image. -/
structure Approximation (T : Resolution X) (A : Set X) where
  /-- The nerve of the cover. -/
  graph : Graph
  /-- The cells on which the involution acts. -/
  cover : Cover X graph
  /-- The cover comes from the resolution. -/
  realized : T.Realizes cover
  /-- An involution of the nerve. -/
  flip : graph.Flip
  /-- Each moved cell is disjoint from its mate. -/
  separated : flip.Separated
  /-- The stars of all cells meeting the set are fixed. -/
  fixed : ∀ i, (cover.cell i ∩ A).Nonempty → flip.FixedStar i

namespace Approximation

variable {T : Resolution X} {A : Set X}

private def terminal : Graph where
  V := Unit
  finite := inferInstance
  edge _ _ := True
  loop _ := trivial
  flip _ := trivial

/-- The single-cell cover with the identity involution starts the construction. -/
theorem nonempty [ConnectedSpace X] (T : Resolution X) (A : Set X) :
    Nonempty (T.Approximation A) := by
  let π : (T.graph 0).Proj terminal :=
    { toFun := fun _ ↦ ()
      map := fun _ ↦ trivial
      lift := by
        intro i j _
        obtain ⟨x⟩ := ‹ConnectedSpace X›.toNonempty
        obtain ⟨k, _⟩ := (T.cover 0).covers x
        exact ⟨k, k, rfl, rfl, (T.graph 0).loop k⟩
      fibre := by
        intro i
        convert (T.cover 0).linked_univ using 1
        exact eq_univ_of_forall fun _ ↦ rfl }
  exact ⟨⟨terminal, _, (T.realizes_level 0).group π, Graph.Flip.identity _, fun _ _ ↦ rfl,
    fun _ _ _ _ ↦ rfl⟩⟩

variable (P : T.Approximation A)

/-- The symmetric relation pairing cells with their images. -/
def relation : Set (X × X) :=
  ⋃ i, P.cover.cell i ×ˢ P.cover.cell (P.flip i)

/-- The relation has an existential description. -/
theorem mem_relation {x y : X} :
    (x, y) ∈ P.relation ↔ ∃ i, x ∈ P.cover.cell i ∧ y ∈ P.cover.cell (P.flip i) :=
  mem_iUnion

/-- The approximating relation is closed. -/
theorem closed : IsClosed P.relation :=
  isClosed_iUnion_of_finite fun _ ↦ (P.cover.closed _).prod (P.cover.closed _)

/-- Every point has at least one partner. -/
theorem total (x : X) : ∃ y, (x, y) ∈ P.relation := by
  obtain ⟨i, hi⟩ := P.cover.covers x
  obtain ⟨y, hy⟩ := (P.cover.connected (P.flip i)).nonempty
  exact ⟨y, P.mem_relation.mpr ⟨i, hi, hy⟩⟩

/-- The approximating relation is symmetric. -/
theorem symm {x y : X} (h : (x, y) ∈ P.relation) : (y, x) ∈ P.relation := by
  obtain ⟨i, hx, hy⟩ := P.mem_relation.mp h
  exact P.mem_relation.mpr ⟨_, hy, by rw [P.flip.twice]; exact hx⟩

/-- Each point of the designated set is related to itself. -/
theorem diag {x : X} (hx : x ∈ A) : (x, x) ∈ P.relation := by
  obtain ⟨i, hi⟩ := P.cover.covers x
  exact P.mem_relation.mpr ⟨i, hi, by rw [(P.fixed i ⟨x, hi, hx⟩).self]; exact hi⟩

/-- The fibres of the relation have diameter at most twice the mesh of the cover. -/
theorem width {ε : ℝ} (hf : P.cover.Fine ε) {x y z : X}
    (hy : (x, y) ∈ P.relation) (hz : (x, z) ∈ P.relation) : dist y z ≤ ε + ε := by
  obtain ⟨i, hx, hy⟩ := P.mem_relation.mp hy
  obtain ⟨j, hx', hz⟩ := P.mem_relation.mp hz
  exact hf.neighbours (P.flip.map (P.cover.nerve.mpr ⟨x, hx, hx'⟩)) hy hz

/-- An approximation is accurate to within `ε` if each fibre has diameter at most `ε`
and every diagonal point is within `ε` of the designated set. -/
def Accurate (ε : ℝ) : Prop :=
  (∀ x y z, (x, y) ∈ P.relation → (x, z) ∈ P.relation → dist y z ≤ ε) ∧
    ∀ x, (x, x) ∈ P.relation → ∃ y ∈ A, dist x y ≤ ε

variable [CompactSpace X]

private theorem protects (hA : IsClosed A) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (G : Graph) (C : Cover X G) (π : G.Proj P.graph) (ε : ℝ),
      C.Refines P.cover π → C.Fine ε → ε + ε < δ →
      ∀ i ∈ C.star A, P.flip.FixedStar (π i) := by
  let s := {i | ¬(P.cover.cell i ∩ A).Nonempty}
  have hd : Disjoint (P.cover.region s) A := by
    rw [disjoint_left]
    intro x hx hx'
    obtain ⟨i, hi, hxi⟩ := P.cover.mem_region.mp hx
    exact hi ⟨x, hxi, hx'⟩
  obtain ⟨δ, hδ, h⟩ := separation (P.cover.closed_region s) hA hd
  refine ⟨δ, hδ, ?_⟩
  intro G C π ε hr hf he i hi
  apply P.fixed
  by_contra hn
  obtain ⟨x, hx⟩ := (C.connected i).nonempty
  obtain ⟨y, hy, hd'⟩ := hf.star hi hx
  exact he.not_ge ((h x (P.cover.mem_region.mpr ⟨π i, hn, hr.subset i hx⟩) y hy).trans hd')

/-- Every approximation can be improved to arbitrary accuracy while shrinking the
corresponding relation. -/
theorem improve (hA : IsClosed A) {ε : ℝ} (hε : 0 < ε) :
    ∃ Q : T.Approximation A, Q.relation ⊆ P.relation ∧ Q.Accurate ε := by
  obtain ⟨δ, hδ, h⟩ := P.protects hA
  let η := min ε (δ / 2) / 2
  have hη : 0 < η := half_pos (lt_min hε (half_pos hδ))
  have hη' : η + η = min ε (δ / 2) := add_halves _
  have hηδ : η + η < δ := hη'.trans_lt ((min_le_right _ _).trans_lt (half_lt_self hδ))
  have hηε : η + η ≤ ε := hη'.trans_le (min_le_left _ _)
  obtain ⟨m, π, hr, hf⟩ := P.realized.refine hη
  obtain ⟨K, q, F, hF, he, hi⟩ :=
    Graph.Flip.lift π P.flip _ (h _ _ π _ hr hf hηδ)
  obtain ⟨C, hc, hq⟩ := (T.realizes_level m).lift q
  have hfix (i) (hci : (C.cell i ∩ A).Nonempty) : F.FixedStar i := by
    intro j hij
    obtain ⟨x, hx, hx'⟩ := hci
    exact (hi j).mpr ⟨q i, q.map (K.flip hij), x, hq.subset i hx, hx'⟩
  let Q : T.Approximation A := ⟨K, C, hc, F, hF, hfix⟩
  refine ⟨Q, ?_, ?_, ?_⟩
  · rintro ⟨x, y⟩ hxy
    obtain ⟨i, hx, hy⟩ := Q.mem_relation.mp hxy
    refine P.mem_relation.mpr ⟨π (q i), hr.subset _ (hq.subset _ hx), ?_⟩
    rw [← he]
    exact hr.subset _ (hq.subset _ hy)
  · exact fun _ _ _ hy hz ↦ (Q.width (hf.refine hq) hy hz).trans hηε
  · intro x hx
    obtain ⟨i, hxi, hx'⟩ := Q.mem_relation.mp hx
    have hfi := hF i (C.nerve.mpr ⟨x, hxi, hx'⟩)
    obtain ⟨y, hy, hd⟩ := hf.star ((hi i).mp hfi) (hq.subset _ hxi)
    exact ⟨y, hy, hd.trans hηε⟩

end Approximation

end Resolution

end TopologyByExample.GraphInvolutions
