/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum

/-!
# A compact scattered graph with odd-cycle approximations

Two discrete rays converge to a common end. Taking their product with a bit and alternating
that bit gives the horizontal base graph. A second pair of rays indexes its layers.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Function Filter Topology
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3680

/-- Two discrete rays with a common compactification point. -/
abbrev Ends := OnePoint (Bool × ℕ)

/-- The vertices of the horizontal base graph. -/
abbrev Base := Ends × Bool

/-- The space of vertices, including the isolated apex. -/
abbrev Vertex := (Ends × Base) ⊕ Unit

/-- The point of a given depth on a ray. -/
@[expose] def level (side : Bool) (n : ℕ) : Ends := (↑(side, n) : Ends)

/-- The simultaneous successor on the two rays, fixing infinity. -/
def nextLevel : Ends → Ends := OnePoint.map (fun p : Bool × ℕ => (p.1, p.2 + 1))

private theorem continuous_next : Continuous nextLevel := by
  apply OnePoint.continuous_map continuous_of_discreteTopology
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
  apply Injective.tendsto_cofinite
  rintro ⟨a, n⟩ ⟨b, m⟩ h
  simpa using h

/-- The alternating bit starting at false. -/
@[expose] def bit : ℕ → Bool
  | 0 => false
  | n + 1 => !(bit n)

/-- The alternating ray used in the finite odd walk. -/
@[expose] def ray (side : Bool) (n : ℕ) : Base := (level side n, bit n)

private def nextBase (b : Base) : Base := (nextLevel b.1, !b.2)

private theorem cb : Continuous nextBase :=
  (continuous_next.comp continuous_fst).prodMk (continuous_of_discreteTopology.comp continuous_snd)

/-- The base edges in one orientation. The two special origins are joined. -/
def baseEdges : Set (Base × Base) :=
  range (fun b => (b, nextBase b)) ∪ {(ray false 0, ray true 0)}

private theorem compact_base : IsCompact baseEdges :=
  (isCompact_range (continuous_id.prodMk cb)).union isCompact_singleton

/-- Each alternating ray follows base edges. -/
theorem ray_edge (s : Bool) (n : ℕ) : (ray s n, ray s (n + 1)) ∈ baseEdges :=
  Or.inl ⟨ray s n, rfl⟩

/-- The edge between the two initial points of the rays. -/
theorem bridge_edge : (ray false 0, ray true 0) ∈ baseEdges := Or.inr rfl

/-- A base vertex at a specified level of the graph. -/
@[expose] def layer (l : Ends) (b : Base) : Vertex := .inl (l, b)

/-- The vertex joined to the entire top level. -/
def apex : Vertex := .inr ()

private def diagonalMap (p : Ends × (Base × Base)) : Vertex × Vertex :=
  (layer p.1 p.2.1, layer (nextLevel p.1) p.2.2)

private def floorMap (p : Base × Base) : Vertex × Vertex :=
  (layer (level false 0) p.1, layer (level false 0) p.2)

private def capMap (b : Base) : Vertex × Vertex := (layer (level true 0) b, apex)

private theorem cdiag : Continuous diagonalMap := by
  unfold diagonalMap layer
  exact (continuous_inl.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
    (continuous_inl.comp ((continuous_next.comp continuous_fst).prodMk
      (continuous_snd.comp continuous_snd)))

private theorem cfloor : Continuous floorMap := by unfold floorMap layer; fun_prop

private theorem ccap : Continuous capMap := by unfold capMap layer; fun_prop

private def bands : Set (Vertex × Vertex) :=
  diagonalMap '' (univ ×ˢ baseEdges) ∪ diagonalMap '' (univ ×ˢ (Prod.swap '' baseEdges))

private def core : Set (Vertex × Vertex) :=
  (bands ∪ floorMap '' baseEdges) ∪ range capMap

/-- The closed undirected graph of two stacks of layers and an isolated apex vertex. -/
def graph : Set (Vertex × Vertex) := core ∪ Prod.swap '' core

/-- The edge relation is closed, since its defining families are compact. -/
theorem closed_graph : IsClosed graph := by
  have h₁ : IsCompact bands := ((isCompact_univ.prod compact_base).image cdiag).union
    ((isCompact_univ.prod (compact_base.image continuous_swap)).image cdiag)
  have h₂ : IsCompact core := (h₁.union (compact_base.image cfloor)).union (isCompact_range ccap)
  exact (h₂.union (h₂.image continuous_swap)).isClosed

/-- Each base edge lies in the bottom level. -/
theorem floor_edge {a b : Base} (h : (a, b) ∈ baseEdges) :
    (layer (level false 0) a, layer (level false 0) b) ∈ graph :=
  Or.inl (Or.inl (Or.inr ⟨(a, b), h, rfl⟩))

/-- The two cross edges above each base edge. -/
theorem band_edges {a b : Base} (h : (a, b) ∈ baseEdges) (s : Bool) (n : ℕ) :
    (layer (level s n) a, layer (level s (n + 1)) b) ∈ graph ∧
    (layer (level s n) b, layer (level s (n + 1)) a) ∈ graph :=
  ⟨Or.inl (Or.inl (Or.inl (Or.inl ⟨(level s n, a, b), ⟨mem_univ _, h⟩, rfl⟩))),
   Or.inl (Or.inl (Or.inl (Or.inr
     ⟨(level s n, b, a), ⟨mem_univ _, ⟨(a, b), h, rfl⟩⟩, rfl⟩)))⟩

/-- All vertices of the final level are adjacent to the apex. -/
theorem apex_edge (b : Base) : (layer (level true 0) b, apex) ∈ graph :=
  Or.inl (Or.inr ⟨b, rfl⟩)

private def baseColor (b : Base) : Bool := b.1.elim b.2 fun p => if p.1 then !b.2 else b.2

private theorem base_proper {a b : Base} (h : (a, b) ∈ baseEdges) : baseColor a ≠ baseColor b := by
  have hn (c : Base) : baseColor c ≠ baseColor (nextBase c) := by
    rcases c with ⟨l, d⟩
    induction l using OnePoint.rec with
    | infty => cases d <;> decide
    | coe l =>
      rcases l with ⟨s, n⟩
      cases s <;> cases d <;> first | exact Bool.false_ne_true | exact Bool.false_ne_true.symm
  rcases h with ⟨c, hc⟩ | hc
  · exact (Prod.mk.inj hc).1 ▸ (Prod.mk.inj hc).2 ▸ hn c
  · change (a, b) = (ray false 0, ray true 0) at hc
    rw [(Prod.mk.inj hc).1, (Prod.mk.inj hc).2]
    decide

private def rawColor (l : Ends) (b : Base) : Bool :=
  l.elim (baseColor b) fun p => if p.1 then bit p.2 else baseColor b

private def coloring : Vertex → Bool := Sum.elim (fun p => rawColor p.1 p.2) (fun _ => true)

private theorem diagonal_proper {a b : Base} (h : baseColor a ≠ baseColor b) (l : Ends) :
    rawColor l a ≠ rawColor (nextLevel l) b := by
  induction l using OnePoint.rec with
  | infty => exact h
  | coe l =>
    rcases l with ⟨s, n⟩
    cases s
    · exact h
    · change bit n ≠ !(bit n)
      cases bit n <;> decide

/-- There is an abstract bipartition of the vertex set. -/
theorem graph_bipartite : ∃ c : Vertex → Bool, ∀ x y, (x, y) ∈ graph → c x ≠ c y := by
  have hcore {z} (hz : z ∈ core) : coloring z.1 ≠ coloring z.2 := by
    rcases hz with ((h | h) | h) | h
    · obtain ⟨⟨l, a, b⟩, ⟨_, h⟩, rfl⟩ := h
      exact diagonal_proper (base_proper h) l
    · obtain ⟨⟨l, _, _⟩, ⟨_, ⟨⟨a, b⟩, h, he⟩⟩, rfl⟩ := h
      cases he
      exact diagonal_proper (base_proper h).symm l
    · obtain ⟨⟨a, b⟩, h, rfl⟩ := h
      exact base_proper h
    · obtain ⟨b, rfl⟩ := h
      exact Bool.false_ne_true
  refine ⟨coloring, fun x y h => ?_⟩
  rcases h with h | ⟨z, h, he⟩
  · exact hcore h
  · cases he
    exact (hcore h).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp3680
